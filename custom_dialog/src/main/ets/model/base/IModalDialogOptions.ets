import { ActionCallback, ActionStrCallback } from '../../utils/Constraint';
import { IBaseDialogOptions } from './IBaseDialogOptions';
import { IModalDialogStyle } from '../style/IModalDialogStyle';

/**
 * 弹窗基础参数
 */
export interface IModalDialogOptions extends IBaseDialogOptions {
  /**
   * 弹窗样式
   */
  style?: IModalDialogStyle
  /**
   * 弹窗标题
   */
  title?: ResourceStr; //弹框标题

  // /**
  //  * 操作回调˝
  //  */
  // onAction?: ActionCallback | ActionStrCallback | ActionValueCallback | ActionDateCallback; //按钮的Callback事件。

  /**
   * 【【【【仅系统弹窗支持】】】】
   * Custom Theme.
   *
   * @type { ?(Theme | CustomTheme) }
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @crossplatform
   * @atomicservice
   * @since 12
   */
  theme?: Theme | CustomTheme;

  /**
   * 【【【【仅系统弹窗支持】】】】
   * Sets the TipsDialog dark or light Mode.
   *
   * @type { ?ThemeColorMode }
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @crossplatform
   * @atomicservice
   * @since 12
   */
  themeColorMode?: ThemeColorMode;

  /**
   * 弹窗背板背景图片。
   * @description 注意⚠️：（仅支持自定义内容弹窗CustomDialog、文本输入TextInput、多行文本输入TextArea）
   *
   */
  backgroundImage?: ResourceStr
  /**
   * 弹窗背板背景图片铺展模式
   * @default 默认ImageSize.FILL
   */
  backgroundImageSize?: ImageSize
}
