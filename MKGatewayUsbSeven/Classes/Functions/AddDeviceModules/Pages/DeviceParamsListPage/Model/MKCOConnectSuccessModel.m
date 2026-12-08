//
//  MKCOConnectSuccessModel.m
//  MKGatewayUsbSeven_Example
//
//  Created by aa on 2026/12/8.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKCOConnectSuccessModel.h"

#import "MKMacroDefines.h"

#import "MKCODeviceModel.h"

#import "MKScannerDeviceDatabaseManager.h"

@implementation MKCOConnectSuccessModel

#pragma mark - MKScannerConnectSuccessProtocol
- (NSString *)deviceName {
    return SafeStr(self.deviceModel.deviceName);
}

- (void)setDeviceName:(NSString *)deviceName {
    self.deviceModel.deviceName = SafeStr(deviceName);
}

- (void)saveDeviceWithSucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock {
    [MKScannerDeviceDatabaseManager insertDeviceList:@[self.deviceModel]
                                          config:[MKCODeviceModel dbConfig]
                                        sucBlock:sucBlock
                                     failedBlock:failedBlock];
}

- (NSString *)backViewControllerClassName {
    return @"MKCODeviceListController";
}

- (NSString *)addDeviceSuccessNotificationName {
    return @"mk_co_addNewDeviceSuccessNotification";
}

- (id)deviceModelForNotification {
    MKCODeviceModel *deviceModel = [[MKCODeviceModel alloc] init];
    deviceModel.deviceType = self.deviceModel.deviceType;
    deviceModel.clientID = self.deviceModel.clientID;
    deviceModel.deviceName = self.deviceModel.deviceName;
    deviceModel.subscribedTopic = self.deviceModel.subscribedTopic;
    deviceModel.publishedTopic = self.deviceModel.publishedTopic;
    deviceModel.macAddress = self.deviceModel.macAddress;
    deviceModel.lwtStatus = self.deviceModel.lwtStatus;
    deviceModel.lwtTopic = self.deviceModel.lwtTopic;
    deviceModel.onLineState = MKCODeviceModelStateOnline;
    return deviceModel;
}

@end
