require 'test_helper'

class OutputDescriptionTest < Whenever::TestCase
  test "single line description" do
    output = Whenever.cron \
    <<-file
      every "weekday", :description => "A description" do
        command "blahblah"
      end
    file

    assert_match "# A description\n0 0 * * 1-5 /bin/bash -l -c 'blahblah'\n\n", output
  end

  test "multi line description" do
    output = Whenever.cron \
    <<-file
      every "weekday", :description => "A description\nhas mulitple lines" do
        command "blahblah"
      end
    file

    assert_match "# A description\n# has mulitple lines\n0 0 * * 1-5 /bin/bash -l -c 'blahblah'\n\n", output
  end

  test "description on a job that runs at several times" do
    output = Whenever.cron \
    <<-file
      set :job_template, nil
      every 1.day, :at => ['4:30 am', '4:45 am'], :description => "Nightly\nbackup" do
        command "blahblah"
      end
    file

    assert_equal "# Nightly\n# backup\n30,45 4 * * * blahblah\n\n", output
  end

  test "different descriptions on jobs that run at several times" do
    output = Whenever.cron \
    <<-file
      set :job_template, nil
      every 1.day, :at => ['4:30 am', '4:45 am'] do
        command "blahblah", :description => "First"
        command "blahblah", :description => "Second"
      end
    file

    assert_equal "# First\n30,45 4 * * * blahblah\n\n# Second\n30,45 4 * * * blahblah\n\n", output
  end

  test "description on several jobs that run at the same shortcut" do
    output = Whenever.cron \
    <<-file
      every :daily, :description => "Nightly scripts" do
        command "blahblah"
        command "foofoo"
      end
    file

    assert_equal "# Nightly scripts\n@daily /bin/bash -l -c 'blahblah'\n\n" \
                 "# Nightly scripts\n@daily /bin/bash -l -c 'foofoo'\n\n", output
  end

  test "description on a job that runs at several shortcuts" do
    output = Whenever.cron \
    <<-file
      every [:reboot, :daily], :description => "Refresh the cache of all pages" do
        command "blahblah"
      end
    file

    assert_equal "# Refresh the cache of all pages\n@reboot /bin/bash -l -c 'blahblah'\n\n" \
                 "# Refresh the cache of all pages\n@daily /bin/bash -l -c 'blahblah'\n\n", output
  end
end
