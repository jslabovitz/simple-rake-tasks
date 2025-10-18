require 'rake/clean'
require 'rake/testtask'

# Read the gemspec
spec = Gem::Specification.load(Dir['*.gemspec'].first)

CLEAN.include('pkg')

desc "Build #{spec.name}-#{spec.version}.gem into the pkg directory"
task :build do
  mkdir_p 'pkg'
  sh "gem build #{spec.name}.gemspec"
  mv "#{spec.name}-#{spec.version}.gem", 'pkg/'
end

desc "Build and install #{spec.name}-#{spec.version}.gem into system gems"
task :install => :build do
  sh "gem install pkg/#{spec.name}-#{spec.version}.gem"
end

desc "Build, tag, and push #{spec.name}-#{spec.version}.gem to rubygems.org"
task :release => :build do
  sh "git tag -a v#{spec.version} -m 'Release v#{spec.version}'"
  sh "git push origin v#{spec.version}"
  sh "gem push pkg/#{spec.name}-#{spec.version}.gem"
end

Rake::TestTask.new(:test) do |t|
  t.libs << 'test'
  t.test_files = FileList['test/**/*_test.rb']
end

task :default => :test