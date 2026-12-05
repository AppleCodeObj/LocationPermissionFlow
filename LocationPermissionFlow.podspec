Pod::Spec.new do |s|
  s.name = 'LocationPermissionFlow'
  s.version = '1.0.0'
  s.summary = 'Location permissions and coordinate callbacks.'
  s.homepage = 'https://github.com/AppleCodeObj/LocationPermissionFlow'
  s.authors = { 'SDK Maintainers' => 'sdk@example.com' }
  s.license = { :type => 'Proprietary' }
  s.source = { :git => 'https://github.com/AppleCodeObj/LocationPermissionFlow.git', :tag => s.version.to_s }
  s.ios.deployment_target = '16.0'
  s.swift_version = '5.9'
  s.static_framework = true
  s.source_files = 'Sources/LocationPermissionFlow/**/*.swift'
  s.frameworks = 'CoreLocation'
end
