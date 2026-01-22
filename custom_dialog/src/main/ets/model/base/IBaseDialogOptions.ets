import { promptAction } from '@kit.ArkUI';
import { NumberCallback } from '../../utils/Constraint';
import { PresetAttach } from '../attach/PresetAttach';
import { AttachType, IPresetAttachImage } from '../attach/PresetAttachHelper';
import { IObservedData } from '../observe/IObservedData';
import { IDialogStyle } from '../style/IDialogStyle';
import { CloseReason } from './CloseReason';

export interface IDialogCore {
  /**
   * //弹框id，具有唯一性
   */
  dialogId?: string;

  // /**
  //  * 是否支持系统自带的 弹窗动画
  //  * 注意：目前版本使用如：.systemTransition(NavigationSystemTransitionType.FADE)
  //  */
  // isNavTransitionMaskUseDefaultAnimate?: boolean
}

export interface IDialogBehavior extends IDialogCore, promptAction.BaseDialogOptions {
  /**
   * 是否隐藏遮罩默认 false
   */
  isHideMask?: boolean;

  /**
   * 弹窗转场  默认  NavigationSystemTransitionType.Default
   */
  transitionType?: NavigationSystemTransitionType
}

/**
 * 弹窗基本配置（继承支持promptAction.BaseDialogOptions所有配置）
 */
export interface IBaseDialogOptions extends IDialogBehavior {
  /**
   * 样式配置
   */
  style?: IDialogStyle
  /**
   * 观察的数据(支持弹窗数据实时变更)
   * @description 即经过@ObservedV2修饰过的实例
   */
  observedData?: IObservedData
  // /**
  //  * 弹窗数据实时变更后回调
  //  */
  // afterBuildObservedData?:(observedData: IObservedData)=>void
  /**
   * 弹窗类型 'loading' | 'toast' | 'modal'
   */
  _dialogType?: 'loading' | 'toast' | 'modal' | 'guide'
  // /**
  //  * 点击返回键或手势返回时，是否关闭弹窗；
  //  * 实现onWillDismiss函数时，该参数不起作用。true表示关闭弹窗。false表示不关闭弹窗。
  //  * @default 默认值：true。
  //  */
  // backCancel?: boolean;

  /**
   * 弹窗挂件（可选） （类型为PresetAttach枚举时，使用预设的挂件；IPresetAttachImage时，为自定义挂件）
   * @description 目前预设挂件：1. 弹窗内部关闭按钮，如右上角；2. 弹窗外关闭按钮，如弹窗底部中间
   * @description1 可自定义挂件，继承IPresetAttachImage接口即可
   */
  attaches?: AttachType[]
  /**
   * 挂件点击回调
   * @NumberCallback (index:number)=>void （index为attaches数组顺序）
   */
  attachAction?: NumberCallback
  /**
   * 按钮的Callback事件。
   */
  onAction?: ESObject;

  /**
   * 点击操作按钮时，是否关闭弹窗。false-表示不关闭弹窗。
   * @default 默认值：true。
   */
  actionCancel?: boolean;

  /**
   * UIContext上下文
   */
  uiContext?: UIContext;

  /**
   * 弹窗层级模式设为levelMode.Embedded时，需要设置当前弹窗页面某个组件id（不设置则Embedded模式不生效）
   * @description 设置该值，可无需赋值levelUniqueId，内部自动设置
   */
  levelModeEmbeddedTargetId?: string;
  _targetBuilder?: WrappedBuilder<[IBaseDialogOptions]>
  /**
   * 覆盖弹窗消失事件（额外返回关闭理由）
   * @param reason
   */
  onDidDisappear?: (reason?: CloseReason) => void;
}
