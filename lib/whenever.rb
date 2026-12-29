require "whenever/version"
require 'whenever/numeric'
require 'whenever/numeric_seconds'
require 'whenever/job_list'
require 'whenever/job_sequence'
require 'whenever/job'
require 'whenever/command_line'
require 'whenever/cron'
require 'whenever/output_redirection'
require 'whenever/os'

module Whenever
  def self.cron(options)
    Whenever::JobList.new(options).generate_cron_output
  end

  def self.seconds(number, units)
    Whenever::NumericSeconds.seconds(number, units)
  end

  def self.path
    Dir.pwd
  end

  def self.bin_rails?
    File.exist?(File.join(path, 'bin', 'rails'))
  end

  def self.script_rails?
    File.exist?(File.join(path, 'script', 'rails'))
  end

  def self.bundler?
    return true if File.file?(File.join(path, 'Gemfile'))

    gemfile = ENV['BUNDLE_GEMFILE']
    return false if gemfile.nil? || gemfile.empty?

    File.file?(File.absolute_path(gemfile, path))
  end

  def self.update_cron options
    o = { 'update' => true, 'console' => false}
    o.merge! options if options
    Whenever::CommandLine.execute o
  end

end
