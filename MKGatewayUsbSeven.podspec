Pod::Spec.new do |s|
  s.name             = 'MKGatewayUsbSeven'
  s.version          = '0.1.0'
  s.summary          = 'A short description of MKGatewayUsbSeven.'
  s.description      = <<-DESC
TODO: Add long description of the pod here.
                       DESC
  s.homepage         = 'https://github.com/lovexiaoxia/MKGatewayUsbSeven'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'lovexiaoxia' => 'aadyx2007@163.com' }
  s.source           = { :git => 'https://github.com/lovexiaoxia/MKGatewayUsbSeven.git', :tag => s.version.to_s }
  s.ios.deployment_target = '14.0'
  
  # ========== 资源文件 ==========
  s.resource_bundles = {
    'MKGatewayUsbSeven' => ['MKGatewayUsbSeven/Assets/*.png']
  }
  
  # ========== 公共依赖 ==========
  s.dependency 'MLInputDodger'
  s.dependency 'MKBaseModuleLibrary'
  s.dependency 'MKCustomUIModule'
  
  # ========== Target 层 ==========
  s.subspec 'Target' do |ss|
    ss.source_files = 'MKGatewayUsbSeven/Classes/Target/**/*.{h,m}'
    ss.dependency 'MKGatewayUsbSeven/Functions'
  end
  
  # ========== CTMediator 路由层 ==========
  s.subspec 'CTMediator' do |ss|
    ss.source_files = 'MKGatewayUsbSeven/Classes/CTMediator/**/*.{h,m}'
    ss.dependency 'CTMediator'
  end
  
  # ========== DeviceModel 层 ==========
  s.subspec 'DeviceModel' do |ss|
    ss.source_files = 'MKGatewayUsbSeven/Classes/DeviceModel/**/*.{h,m}'
    ss.dependency 'MKGatewayUsbSeven/SDK'
  end
  
  # ========== Expand 层 ==========
  s.subspec 'Expand' do |ss|
    ss.source_files = 'MKGatewayUsbSeven/Classes/Expand/**/*.{h,m}'
    ss.dependency 'MKGatewayUsbSeven/SDK'
    ss.dependency 'MKGatewayUsbSeven/DeviceModel'
    ss.dependency 'FMDB'
    ss.dependency 'libxlsxwriter'
    ss.dependency 'SSZipArchive'
  end
  
  # ========== SDK 层（保留 BLE 和 MQTT 子模块）==========
  s.subspec 'SDK' do |ss|
    
    ss.subspec 'BLE' do |sss|
      sss.source_files = 'MKGatewayUsbSeven/Classes/SDK/BLE/**/*.{h,m}'
      sss.dependency 'MKBaseBleModule'
    end
    
    ss.subspec 'MQTT' do |sss|
      sss.source_files = 'MKGatewayUsbSeven/Classes/SDK/MQTT/**/*.{h,m}'
      sss.dependency 'MKBaseModuleLibrary'
      sss.dependency 'MKBaseMQTTModule'
    end
    
  end
  
  # ========== 登录管理 ==========
  s.subspec 'LoginManager' do |ss|
    ss.source_files = 'MKGatewayUsbSeven/Classes/LoginManager/**/*.{h,m}'
    ss.dependency 'MKIotCloudManager'
  end
  
  # ========== 完整功能层（包含所有页面）==========
  s.subspec 'Functions' do |ss|
    ss.source_files = 'MKGatewayUsbSeven/Classes/Functions/**/*.{h,m}'
    
    ss.dependency 'MKGatewayUsbSeven/SDK'
    ss.dependency 'MKGatewayUsbSeven/Expand'
    ss.dependency 'MKGatewayUsbSeven/CTMediator'
    ss.dependency 'MKGatewayUsbSeven/DeviceModel'
    ss.dependency 'MKGatewayUsbSeven/LoginManager'
  end
  
end
