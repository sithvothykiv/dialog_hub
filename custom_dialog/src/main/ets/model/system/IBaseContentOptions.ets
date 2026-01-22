import { IModalDialogOptions } from '../base/IModalDialogOptions';
import { ButtonOptions } from './ButtonOptions'

/**
 * 自定义内容区弹窗参数接口（该参数用于系统组件：CustomContentDialog）
 * @extends DialogOptions
 */
export interface IBaseContentOptions extends IModalDialogOptions {
  /**
   * 自定义内容弹窗按钮【系统自定义弹窗CustomContentDialog的按钮样式】
   * 最多支持4个按钮。
   * @description1 ⚠️注意：只有输入框类型buttons为空时，会默认提供“取消+确认”按钮（系统样式）
   */
  buttons?: Array<ResourceStr | ButtonOptions> //ButtonOptions[];  | ResourceStr

  /**
   * Sets the CustomContentDialog Controller.
   * @type { CustomDialogController }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @crossplatform
   * @atomicservice
   * @since 12
   */
  controller?: CustomDialogController
  /**
   * 弹窗主标题（可选）
   * @description 弹窗主标题 用于CustomContent、TextInput、TextArea等弹窗，为系统弹窗标题，不可定制样式
   */
  primaryTitle?: ResourceStr;

  /**
   * 弹窗副标题/辅助文本（可选）
   * @description 弹窗副标题 用于CustomContent、TextInput、TextArea等弹窗，为系统弹窗标题，不可定制样式
   */
  secondaryTitle?: ResourceStr;

  /**
   * 自定义内容组件 弹窗内容区本地化内边距（可选）
   * @description ⚠️注意：自定义内容组件会自带内边距24vp，这边重新设置
   */
  localizedContentAreaPadding?: LocalizedPadding;

  /**
   * 弹窗内容区内边距（可选）
   * @remarks 当设置了 localizedContentAreaPadding 属性时，此属性不生效
   */
  contentAreaPadding?: Padding;

  /**
   * 自定义内容构建builder（可选）
   */
  contentBuilder?: VoidCallback | WrappedBuilder<[object]>;
  /**
   * 用于contentBuilder为WrappedBuilder时，传递参数
   */
  contentParam?: object;
  /**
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
   * Sets the CustomContentDialog dark or light Mode.
   *
   * @type { ?ThemeColorMode }
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @crossplatform
   * @atomicservice
   * @since 12
   */
  themeColorMode?: ThemeColorMode;

  // /**
  //  * 按钮动作回调函数（可选）
  //  */
  // onAction?: ActionStrCallback;
}