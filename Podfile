# 原工程直接集成五个本地 Pod，JobsSwiftModules 的 Package.swift 供单包使用。
require 'xcodeproj'

platform :osx, '13.0'
install! 'cocoapods', :share_schemes_for_development_pods => true
use_frameworks! :linkage => :static

project 'JobsMacOSSwiftBaseConfigDemo.xcodeproj'
workspace 'JobsMacOSSwiftBaseConfigDemo'

deps = File.join(__dir__, 'Podfile.deps')
if File.file?(deps)
  instance_eval(File.read(deps), deps, 1)
  target 'JobsMacOSSwift' do
    byJobs
  end
else
  Pod::UI.warn '工程根目录中缺少 Podfile.deps，已跳过本地依赖加载。'
end

# 只调整导航器中的两份 Ruby 引用，不将依赖清单编译或复制到 App。
post_integrate do |installer|
  path = installer.pods_project.path
  file = path.join('project.pbxproj')
  original = File.binread(file)
  pods = Xcodeproj::Project.open(path)
  root_uuid = pods.root_object.uuid
  group = pods.main_group
  names = %w[Podfile Podfile.deps]
  names.each_with_index do |name, index|
    relative_path = "../#{name}"
    refs = pods.files.select { |ref| ref.path == relative_path || ref.name == name }
    raise "#{name} 存在多个引用" if refs.size > 1
    ref = refs.first || group.new_file(relative_path)
    ref.name = name
    ref.path = relative_path
    ref.source_tree = 'SOURCE_ROOT'
    ref.include_in_index = '1'
    ref.explicit_file_type = 'text.script.ruby'
    ref.xc_language_specification_identifier = 'xcode.lang.ruby'
    ref.tab_width = '2'
    ref.indent_width = '2'
    group.children.delete(ref)
    group.children.insert(index, ref)
  end
  pods.save

  check = Xcodeproj::Project.open(path)
  unless check.root_object.isa == 'PBXProject' && check.root_object.uuid == root_uuid
    raise 'Pods 工程根对象验证失败'
  end
  names.each_with_index do |name, index|
    refs = check.files.select { |ref| ref.path == "../#{name}" }
    ref = refs.first
    unless refs.one? && ref == check.main_group.children[index] &&
        ref.explicit_file_type == 'text.script.ruby' && ref.build_files.empty? &&
        ref.real_path.expand_path == Pathname.new(File.join(__dir__, name)).expand_path
      raise "#{name} 引用验证失败"
    end
  end
rescue StandardError => error
  begin
    File.binwrite(file, original) if original
  rescue StandardError => recovery_error
    Pod::UI.warn "Pods 工程恢复失败。#{recovery_error.message}"
  end
  Pod::UI.warn "已跳过 Pods 工程的依赖清单展示调整。#{error.message}"
end
