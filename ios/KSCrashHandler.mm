#import "KSCrashHandler.h"
#import <KSCrash/KSCrash.h>
#import <KSCrash/KSCrashConfiguration.h>
#import <KScrash/KSCrashReport.h>

@implementation KSCrashHandler

+ (instancetype)sharedInstance {
  static KSCrashHandler *sharedInstance = nil;

  static dispatch_once_t onceToken;
  dispatch_once(&onceToken, ^{
    sharedInstance = [[KSCrashHandler alloc] init];
  });

  return sharedInstance;
}

- (NSDictionary *)enable:(BOOL)autoRestart {
  KSCrashConfiguration *config = [[KSCrashConfiguration alloc] init];

  config.monitors = KSCrashMonitorTypeAll;

  KSCrash *instance = [KSCrash sharedInstance];

  NSError *error;

  BOOL success = [instance installWithConfiguration:config error:&error];

  NSString *message = @"";
  NSNumber *code = @0;

  if (!success) {
    if (error == nil) {
      message = @"unknown exception";
      code = @(-1);
    } else {
      message = error.localizedDescription;
      code = @(error.code);
    }
  }

  return @{@"success" : @(success), @"code" : code, @"message" : message};
}

- (void)deleteAllReports {
  [[[KSCrash sharedInstance] reportStore] deleteAllReports];
}

- (NSArray<NSDictionary *> *)getAllReports {
  KSCrashReportStore *store = [[KSCrash sharedInstance] reportStore];

  NSArray<NSNumber *> *reportIds = store.reportIDs;

  NSMutableArray *reports = [NSMutableArray array];

  for (NSNumber *reportID in reportIds) {
    KSCrashReportDictionary *report = [store reportForID:reportID.longValue];

    NSMutableDictionary *dict = [report.value mutableCopy];
    [dict setObject:reportID.stringValue forKey:@"id"];

    [reports addObject:dict];
  }

  return reports;
}

- (void)deleteReportWithID:(NSNumber *)reportId {
  KSCrashReportStore *store = [[KSCrash sharedInstance] reportStore];
  [store deleteReportWithID:reportId.longLongValue];
}

@end
