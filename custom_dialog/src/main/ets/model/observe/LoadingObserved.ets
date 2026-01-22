import { CommonObservedData } from "./CommonObservedData";

/**
 * 加载弹窗Observed数据（可实时变更文本）
 * 可无需再次弹窗时，变更加载中的文本
 */
@ObservedV2
export class LoadingObserved extends CommonObservedData {
  /**
   * 加载动画的提示文字（赋值后可实时变更）
   */
  @Trace
  content?: ResourceStr;
}
