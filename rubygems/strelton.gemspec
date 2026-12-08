require_relative "lib/strelton/version"

Gem::Specification.new do |spec|
  spec.name = "strelton"
  spec.version = Strelton::VERSION
  spec.authors = ["Strelton"]
  spec.summary = "Placeholder release. Error tracking and application monitoring."
  spec.description = "Error tracking and application monitoring."
  spec.homepage = "https://strelton.com"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 2.7"

  spec.files = Dir["lib/**/*.rb", "README.md", "LICENSE"]
  spec.require_paths = ["lib"]

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/strelton/core"
  spec.metadata["allowed_push_host"] = "https://rubygems.org"
end
