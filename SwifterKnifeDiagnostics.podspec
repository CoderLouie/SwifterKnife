Pod::Spec.new do |s|
  s.name = 'SwifterKnifeDiagnostics'
  s.version = '0.1.0'
  s.summary = '屏幕日志、调试菜单和沙盒查看工具。'
  s.homepage = 'https://github.com/CoderLouie/SwifterKnife'
  s.license = { :type => 'MIT', :file => 'LICENSE' }
  s.author = { 'liyang' => '18616562401@163.com' }
  s.source = { :git => 'https://github.com/CoderLouie/SwifterKnife.git', :tag => "diagnostics-#{s.version}" }
  s.ios.deployment_target = '13.0'
  s.swift_version = '5.3'
  s.requires_arc = true

  s.source_files = 'SwifterKnife/Classes/Diagnostics/**/*.swift'
  s.dependency 'SwifterKnife/ScreenUtils'
  s.pod_target_xcconfig = {
    'SWIFT_ACTIVE_COMPILATION_CONDITIONS' => '$(inherited) SWIFTERKNIFE_STANDALONE_DIAGNOSTICS'
  }
end
