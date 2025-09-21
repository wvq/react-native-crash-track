#import "CrashTrack.h"
#import "KSCrashHandler.h"

@implementation CrashTrack
RCT_EXPORT_MODULE()

- (std::shared_ptr<facebook::react::TurboModule>)getTurboModule:
    (const facebook::react::ObjCTurboModule::InitParams &)params {
  return std::make_shared<facebook::react::NativeCrashTrackSpecJSI>(params);
}

#pragma mark - api
- (void)deleteCrashReport:(nonnull NSArray *)reportIds
                  resolve:(nonnull RCTPromiseResolveBlock)resolve
                   reject:(nonnull RCTPromiseRejectBlock)reject {
  KSCrashHandler *handler = [KSCrashHandler sharedInstance];
  if (reportIds.count == 0) {
    [handler deleteAllReports];
  } else {
    for (NSString *reportId in reportIds) {
      [handler deleteReportWithID:@(reportId.longLongValue)];
    }
  }
  resolve(@(YES));
}

- (void)disableCrashTrack:(nonnull RCTPromiseResolveBlock)resolve
                   reject:(nonnull RCTPromiseRejectBlock)reject {
  reject(@"Unsupported", @"disableCrashTrack is not support on Apple device",
         nil);
}

- (void)enableCrashTrack:(JS::NativeCrashTrack::CrashTrackConfig &)config
                 resolve:(nonnull RCTPromiseResolveBlock)resolve
                  reject:(nonnull RCTPromiseRejectBlock)reject {
  NSDictionary *result = [[KSCrashHandler sharedInstance] enable:YES];
  resolve(result);
}

- (void)getCrashReports:(JS::NativeCrashTrack::GetReportOptions &)options
                resolve:(nonnull RCTPromiseResolveBlock)resolve
                 reject:(nonnull RCTPromiseRejectBlock)reject {
  NSArray *reports = [[KSCrashHandler sharedInstance] getAllReports];

  if (reports.count == 0) {
    resolve(reports);
    return;
  }

  NSArray *keyMappings = @[
    @{@"option" : @(true), @"key" : @"id"},
    @{@"option" : @(options.crash()), @"key" : @"crash"},
    @{@"option" : @(options.system()), @"key" : @"system"},
    @{@"option" : @(options.report()), @"key" : @"report"},
    @{@"option" : @(options.binary_images()), @"key" : @"binary_images"},
    @{@"option" : @(options.debug()), @"key" : @"debug"},
    @{@"option" : @(options.process()), @"key" : @"process"},
    @{@"option" : @(options.user()), @"key" : @"user"}
  ];

  NSMutableArray *filteredReports = [NSMutableArray arrayWithCapacity:reports.count];

  for (NSDictionary *report in reports) {
    NSMutableDictionary *filteredReport = [NSMutableDictionary dictionary];

    for (NSDictionary *mapping in keyMappings) {
      BOOL shouldInclude = [mapping[@"option"] boolValue];
      NSString *key = mapping[@"key"];

      if (shouldInclude && report[key] != nil) {
        filteredReport[key] = report[key];
      }
    }

    [filteredReports addObject:filteredReport];
  }

  resolve(filteredReports);
}

- (void)triggerCustomException {
  @throw [NSException exceptionWithName:@"CustomException"
                                 reason:@"this is a custom exception"
                               userInfo:nil];
}

@end
