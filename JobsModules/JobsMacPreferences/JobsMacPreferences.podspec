Pod::Spec.new do |spec|
  spec.name             = 'JobsMacPreferences'
  spec.version          = '1.0.0'
  spec.summary          = '管理主题、语言、外观偏好及 AppKit 选择控件。'
  spec.homepage         = 'https://github.com/JobsKits/JobsMacOSSwiftBaseConfigDemo'
  spec.license          = { :type => 'Proprietary', :text => 'Copyright © 2026 Jobs. All rights reserved.' }
  spec.author           = { 'Jobs' => 'lg295060456@gmail.com' }
  spec.platform         = :osx, '13.0'
  spec.swift_version    = '5.0'
  spec.requires_arc     = true
  spec.source           = { :git => 'https://github.com/JobsKits/JobsMacOSSwiftBaseConfigDemo.git', :branch => 'main' }
  spec.static_framework = true

  spec.source_files = 'Sources/JobsMacPreferences/**/*.swift'
  spec.frameworks = ['AppKit', 'Combine']
  spec.pod_target_xcconfig = {
    'DEFINES_MODULE' => 'YES',
    'HEADER_SEARCH_PATHS' => '$(inherited)',
    'CLANG_ALLOW_NON_MODULAR_INCLUDES_IN_FRAMEWORK_MODULES' => 'YES'
  }

  spec.test_spec 'Stability' do |tests|
    tests.source_files = 'Tests/JobsMacPreferencesTests/**/*.swift'
    tests.frameworks = ['XCTest', 'AppKit']
    tests.requires_app_host = false
  end
end
