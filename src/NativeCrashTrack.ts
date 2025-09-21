import { TurboModuleRegistry, type TurboModule } from 'react-native';

export interface Spec extends TurboModule {
  enableCrashTrack(config: CrashTrackConfig): Promise<boolean>;

  disableCrashTrack(): Promise<void>;

  /**
   *
   * get crash reports.
   *
   * @param options filter options
   */
  getCrashReports(options: GetReportOptions): Promise<CrashReport[]>;

  /**
   * delete crash report by reportId, if reportId is empty, delete all crash reports
   * @param reportId
   */
  deleteCrashReport(reportIds: string[]): Promise<void>;

  triggerCustomException(): void;
}

export default TurboModuleRegistry.getEnforcing<Spec>('CrashTrack');

export interface CrashTrackConfig {
  /**
   *
   * TODO, refresh
   *
   * Whether to restart the app after crash
   *
   * @default true
   */
  restart: boolean;
}

export interface GetReportOptions {
  /**
   * @default true
   */
  crash: boolean;
  /**
   * @default true
   */
  system: boolean;
  /**
   * @default true
   */
  report: boolean;
  /**
   * @default false
   */
  binary_images: boolean;
  /**
   * @default false
   */
  debug: boolean;
  /**
   * @default false
   */
  process: boolean;
  /**
   * @default false
   */
  user: boolean;
}

export interface CrashReport {
  id: string;
}
