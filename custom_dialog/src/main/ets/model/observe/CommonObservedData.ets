import { IObservedData } from "./IObservedData";

@ObservedV2
export class CommonObservedData implements IObservedData {
  // TODO： 后续可新增 通用弹窗 需要实时变更的参数
  // /**
  //  * 弹窗主题（目前：有弹窗深色/浅色模式切换）
  //  * 具有@ObserveV2实时变更能力
  //  */
  // @Trace
  // dialogTheme: BaseDialogTheme = new BaseDialogTheme();
  dialogId?: string
  /**
   * 内部监听弹窗是否显示
   */
  @Trace
  _isShowing: boolean = false;

  // TODO: 适配 多尺寸
  @Trace
  breakpoint?: 'xs' | 'md' | 'lg'
}