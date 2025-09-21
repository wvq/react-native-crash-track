#import <Foundation/Foundation.h>
#import <KSCrash/KSCrash.h>

@interface KSCrashHandler : NSObject

+ (instancetype)sharedInstance;

- (NSDictionary *)enable: (BOOL) autoRestart;

- (void)deleteAllReports;

- (void)deleteReportWithID:(NSNumber *)reportId;

- (NSArray<NSDictionary *> *)getAllReports;

@end
