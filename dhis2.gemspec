# coding: utf-8
# frozen_string_literal: true
lib = File.expand_path("../lib", __FILE__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require "dhis2/version"

Gem::Specification.new do |spec|
  spec.name          = "dhis2"
  spec.version       = Dhis2::VERSION
  spec.authors       = ["Martin Van Aken"]
  spec.email         = ["mvanaken@bluesquare.org"]

  spec.summary       = "Simple Ruby wrapper on DHIS2 API."
  spec.description   = 'Allows to retreive items from a DHIS2 server in a more "Ruby way".'
  spec.homepage      = "http://github.com/blsq/dhis2"
  spec.license       = "MIT"

  # no `git ls-files`: bundler evaluates the gemspec at runtime for path/git sources, git may be missing there
  spec.files         = Dir["lib/**/*.rb", "*.md", "LICENSE.txt", "dhis2.gemspec"]
  spec.bindir        = "exe"
  spec.executables   = spec.files.grep(%r{^exe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  spec.add_dependency "rest-client"
  spec.add_dependency "ostruct" # bundled gem from ruby 4.0 (lib/dhis2.rb requires it)
  spec.add_dependency "dry-schema", ">= 1.11", "< 2" # 1.13 last for ruby 2.7

  spec.add_development_dependency "bundler"
  spec.add_development_dependency "rake"
  spec.add_development_dependency "minitest", "~> 5.0"
  spec.add_development_dependency "minitest-reporters"
  spec.add_development_dependency "faker", "~> 1.6", ">= 1.6.3"
  spec.add_development_dependency "byebug"
  spec.add_development_dependency "guard"
  spec.add_development_dependency "guard-rspec"

  spec.add_development_dependency "rspec"
  spec.add_development_dependency "webmock", "3.1.0"
  spec.add_development_dependency "simplecov", "~> 0.22" # 0.9 uses Fixnum (removed in ruby 3.2)
  spec.add_development_dependency "rest-client-logger"
end
