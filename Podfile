# CocoaPods 和 SwiftPM 使用同一套宿主源码，各自独立解析 JobsModules。
require 'xcodeproj'
require 'digest'
require 'fileutils'

platform :osx, '13.0'
install! 'cocoapods', :share_schemes_for_development_pods => true
use_frameworks! :linkage => :static

# 从受版本控制的工程派生 Pods 宿主。只替换 JobsModules，本地新增的其他包保持不变。
def jobs_pods_host(name, scheme)
  original = File.join(__dir__, "#{name}.xcodeproj")
  derived = File.join(__dir__, "#{name}Pods.xcodeproj")
  shared = "xcshareddata/xcschemes/#{scheme}.xcscheme"
  stamp = File.join(derived, '.jobs-pods-host')
  if File.symlink?(derived) || (File.exist?(derived) && !File.file?(stamp))
    raise Pod::Informative, "为保护已有工程，无法写入 #{derived}。请先检查同名目录。"
  end

  # 相同输入复用 CocoaPods 已集成的工程，避免读取 Podfile 时覆盖已有 xcconfig。
  source = File.read(File.join(original, shared))
  signature = Digest::SHA256.hexdigest(File.read(File.join(original, 'project.pbxproj')) + source + File.read(__FILE__))
  if File.file?(stamp) && File.read(stamp) == signature &&
      File.file?(File.join(derived, 'project.pbxproj')) && File.file?(File.join(derived, shared))
    return File.basename(derived)
  end

  host = Xcodeproj::Project.open(original)
  modules = host.root_object.package_references.select do |ref|
    ref.respond_to?(:relative_path) && ref.relative_path.to_s.start_with?('JobsModules/')
  end
  host.targets.each do |app|
    dependencies = app.package_product_dependencies.select { |product| modules.include?(product.package) }
    links = app.frameworks_build_phase.files.select { |file| dependencies.include?(file.product_ref) }
    links.each(&:remove_from_project)
    dependencies.each(&:remove_from_project)
  end
  modules.each(&:remove_from_project)
  host.save(derived)
  FileUtils.mkdir_p(File.dirname(File.join(derived, shared)))
  File.write(File.join(derived, shared), source.gsub("container:#{File.basename(original)}", "container:#{File.basename(derived)}"))
  File.write(stamp, signature)
  File.basename(derived)
end

deps = File.join(__dir__, 'Podfile.deps')
if File.file?(deps)
  instance_eval(File.read(deps), deps, 1)
  scheme = 'JobsMacOSSwift'
  project jobs_pods_host('JobsMacOSSwiftBaseConfigDemo', scheme)
  workspace 'JobsMacOSSwiftBaseConfigDemoPods'
  target scheme do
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
