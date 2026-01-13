Gem::Specification.new do |s|
  s.name          = 'simple-rake-tasks'
  s.version       = '0.1'
  s.summary       = 'A set of simple Rake tasks'
  s.author        = 'John Labovitz'
  s.email         = 'johnl@johnlabovitz.com'
  s.description   = %q{
    A set of simple Rake tasks: build, install, release, test, clean, clobber.
  }.strip
  s.license       = 'MIT'
  s.homepage      = 'http://github.com/jslabovitz/simple-rake-tasks'
  s.files         = `git ls-files`.split("\n")
  s.test_files    = `git ls-files -- {test,spec,features}/*`.split("\n")
  s.executables   = `git ls-files -- bin/*`.split("\n").map { |f| File.basename(f) }
  s.require_path  = 'lib'

  s.add_dependency 'rake', '~> 13.3'
end