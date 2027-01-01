Pod::Spec.new do |spec|
  spec.name             = 'JobsMacFiles'
  spec.version          = '1.0.0'
  spec.summary          = '提供选择、定位、读写及导出文件的 AppKit 接口。'
  spec.homepage         = 'https://github.com/JobsKits/JobsMacOSSwiftBaseConfigDemo'
  spec.license          = { :type => 'Proprietary', :text => 'Copyright © 2026 Jobs. All rights reserved.' }
  spec.author           = { 'Jobs' => 'lg295060456@gmail.com' }
  spec.platform         = :osx, '13.0'
  spec.swift_version    = '5.0'
  spec.requires_arc     = true
  spec.source           = { :git => 'https://github.com/JobsKits/JobsMacOSSwiftBaseConfigDemo.git', :branch => 'main' }
  spec.static_framework = true

  spec.source_files = 'Sources/JobsMacFiles/**/*.swift'
  spec.frameworks = ['AppKit', 'UniformTypeIdentifiers']
  spec.pod_target_xcconfig = {
    'DEFINES_MODULE' => 'YES',
    'HEADER_SEARCH_PATHS' => '$(inherited)',
    'CLANG_ALLOW_NON_MODULAR_INCLUDES_IN_FRAMEWORK_MODULES' => 'YES'
  }

  spec.test_spec 'Stability' do |tests|
    tests.source_files = 'Tests/JobsMacFilesTests/**/*.swift'
    tests.frameworks = ['XCTest', 'AppKit']
    tests.requires_app_host = false
  end
end
