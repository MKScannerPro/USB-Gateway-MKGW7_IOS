//
//  MKCOCreatScannerProDeviceModel.m
//  MKGatewayUsbSeven_Example
//
//  Created by aa on 2026/9/11.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import "MKCOCreatScannerProDeviceModel.h"

#import "MKMacroDefines.h"
#import "NSString+MKAdd.h"

@implementation MKCOCreatScannerProDeviceModel

- (NSString *)valid {
    self.macAddress = [self.macAddress stringByReplacingOccurrencesOfString:@":" withString:@""];
    if (![self.macAddress regularExpressions:isHexadecimal] || self.macAddress.length != 12) {
        return @"Mac error";
    }
    self.macAddress = [self.macAddress lowercaseString];
    
    if (!ValidStr(self.macName)) {
        return @"Mac name cannot be empty";
    }
    
    if (!ValidStr(self.publishTopic)) {
        return @"PublishTopic cannot be empty";
    }
    
    if (!ValidStr(self.subscribeTopic)) {
        return @"SubscribeTopic cannot be empty";
    }
    
    if (!ValidStr(self.lastWillTopic)) {
        return @"LastWillTopic cannot be empty";
    }
    
    return @"";
}

- (NSDictionary *)params {
    NSString *valid = [self valid];
    if (ValidStr(valid)) {
        return @{
            @"error":valid
        };
    }
    
    return @{
        @"lastWill":self.lastWillTopic,
        @"mac":self.macAddress,
        @"macName":self.macName,
        @"model":@"85",
        @"publishTopic":self.publishTopic,
        @"subscribeTopic":self.subscribeTopic
    };
}

@end
