import CrashTrack, {
  type CrashTrackConfig,
  type GetReportOptions,
  type CrashReport,
} from './NativeCrashTrack';

export type { CrashReport, CrashTrackConfig, GetReportOptions };

export function enableCrashTrack() {
  return CrashTrack.enableCrashTrack({ restart: false });
}

export function deleteCrashReports(reportId?: string | string[]) {
  return CrashTrack.deleteCrashReport(
    reportId === undefined ? [] : [reportId].flat()
  );
}

export function getCrashReports(options?: Partial<GetReportOptions>) {
  return CrashTrack.getCrashReports({
    crash: options?.crash ?? true,
    system: options?.system ?? true,
    report: options?.report ?? true,
    binary_images: options?.binary_images ?? false,
    debug: options?.debug ?? false,
    process: options?.process ?? false,
    user: options?.user ?? false,
  });
}

export function triggerCustomException() {
  CrashTrack.triggerCustomException();
}
