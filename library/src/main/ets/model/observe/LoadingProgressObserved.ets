import { CommonObservedData } from "./CommonObservedData";

/**
 * 加载进度弹窗Observed数据（可实时变更 进度 文本）
 * 可无需再次弹窗时，变更加载中的文本
 */
@ObservedV2
export class LoadingProgressObserved extends CommonObservedData {
  /**
   * 加载动画的进度（赋值后可实时变更）
   */
  @Trace
  progress: number = 0;
  /**
   * 加载动画的提示文字（赋值后可实时变更）
   */
  @Trace
  content?: ResourceStr;
}
