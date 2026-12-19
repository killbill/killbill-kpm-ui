# frozen_string_literal: true

$LOAD_PATH.push File.expand_path('lib', __dir__)

# Maintain your gem's version:
require 'kpm/version'

# Describe your gem and declare its dependencies:
Gem::Specification.new do |s|
  s.name        = 'killbill-kpm-ui'
  s.version     = KPM::VERSION
  s.author      = 'Kill Bill core team'
  s.email       = 'killbilling-users@googlegroups.com'
  s.homepage    = 'https://killbill.io'
  s.summary     = 'Kill Bill KPM UI mountable engine'
  s.description = 'Rails UI plugin for the KPM plugin.'
  s.license     = 'MIT'

  s.files = Dir['{app,config,db,lib}/**/*'] + %w[MIT-LICENSE Rakefile README.md]

  s.metadata['rubygems_mfa_required'] = 'true'
  s.add_dependency 'killbill-assets-ui', '>= 1.1.0'
  s.add_dependency 'killbill-client'
  # Keep 1.x: ld-eventsource 2.x pulls in http -> llhttp-ffi, whose native library is
  # compiled at install time for the installing machine only, so a JRuby war built on
  # Linux no longer boots on Windows (killbill/killbill-admin-ui-standalone#147).
  # 1.x only depends on socketry/http_tools; hitimes ships a pure-Java gem for JRuby.
  s.add_dependency 'ld-eventsource', '~> 1.0.1'
  s.required_ruby_version = '>= 3.1.0'
  s.add_dependency 'rails', '~> 7.2'
end
