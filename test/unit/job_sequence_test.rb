require 'test_helper'

class JobSequenceTest < Whenever::TestCase
  should "default roles to the primary job's roles" do
    job = new_job(:template => ':task', :task => 'blahblah', :roles => [:app, :db])
    sequence = Whenever::JobSequence.new([job])

    assert_equal [:app, :db], sequence.roles
    assert sequence.has_role?(:app)
    assert_equal false, sequence.has_role?(:web)
  end

  should "override primary job roles when :roles option is given" do
    job = new_job(:template => ':task', :task => 'blahblah', :roles => [:app])
    sequence = Whenever::JobSequence.new([job], :roles => :db)

    assert_equal [:db], sequence.roles
    assert sequence.has_role?(:db)
    assert_equal false, sequence.has_role?(:app)
  end

  should "clear roles when :roles option is explicitly nil" do
    job = new_job(:template => ':task', :task => 'blahblah', :roles => [:app])
    sequence = Whenever::JobSequence.new([job], :roles => nil)

    assert_equal [], sequence.roles
    assert sequence.has_role?(:web)
  end
end
