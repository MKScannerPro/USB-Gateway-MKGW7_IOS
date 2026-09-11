//
//  MKCOCreatScannerProDeviceModel.h
//  MKGatewayUsbSeven_Example
//
//  Created by aa on 2026/9/11.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKCOCreatScannerProDeviceModel : NSObject

@property (nonatomic, copy)NSString *macAddress;

/// 设备在本地存储的名字
@property (nonatomic, copy)NSString *macName;

/// 设备的遗言主题
@property (nonatomic, copy)NSString *lastWillTopic;

/// 设备的发布主题
@property (nonatomic, copy)NSString *publishTopic;

/// 设备的订阅主题
@property (nonatomic, copy)NSString *subscribeTopic;

- (NSDictionary *)params;

@end

NS_ASSUME_NONNULL_END
