# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "apiverve_marineweather"
  spec.version       = "1.2.7"
  spec.authors       = ["APIVerve"]
  spec.email         = ["hello@apiverve.com"]

  spec.summary       = "Marine Weather API - Ruby Client"
  spec.description   = "Marine Weather fetches offshore weather conditions for any marine coordinates by latitude and longitude. Each response details significant wave height, swell, water temperature and gusts alongside high and low temperatures, maximum wind speeds, precipitation totals, humidity, UV index, and sunrise and sunset times."
  spec.homepage      = "https://apiverve.com/marketplace/marineweather?utm_source=ruby&utm_medium=referral&utm_content=homepage"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/apiverve/marineweather-API/tree/main/ruby"
  spec.metadata["changelog_uri"] = "https://apiverve.com/changelog"
  spec.metadata["documentation_uri"] = "https://docs.apiverve.com/ref/marineweather"

  spec.files = Dir.glob("{lib}/**/*") + %w[README.md LICENSE]
  spec.require_paths = ["lib"]

  spec.add_dependency "faraday", ">= 1.0", "< 3.0"
  spec.add_dependency "faraday-multipart", "~> 1.0"
  spec.add_dependency "json", "~> 2.0"
end
