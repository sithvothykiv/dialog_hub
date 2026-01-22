import { IModalDialogOptions } from "../base/IModalDialogOptions";
import { ButtonOptions } from "./ButtonOptions";

/**
 * 【系统】确认弹窗配置
 */
export interface IBaseConfirmOrAlertDialogOptions extends IModalDialogOptions {
  /**
   * 弹窗偏移（可选）
   * @description 用于当弹窗alignment设置为DialogAlignment.Bottom时，设置弹窗偏移量，默认为0
   */
  markAnchor?: Position | LocalizedPosition
  /**
   * Sets the ConfirmDialog Controller.
   * @type { CustomDialogController }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @since 10
   */
  /**
   * Sets the ConfirmDialog Controller.
   * @type { CustomDialogController }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @atomicservice
   * @since 11
   */
  controller?: CustomDialogController;


  /**
   * Sets the ConfirmDialog content.
   * @type { ?ResourceStr }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @since 10
   */
  /**
   * Sets the ConfirmDialog content.
   * @type { ?ResourceStr }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @atomicservice
   * @since 11
   */
  content?: ResourceStr;


  /**
   * Sets the ConfirmDialog primary button.
   * @type { ?ButtonOptions }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @since 10
   */
  /**
   * Sets the ConfirmDialog primary button.
   * @type { ?ButtonOptions }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @atomicservice
   * @since 11
   */
  primaryButton?: ButtonOptions;

  /**
   * Sets the ConfirmDialog secondary button.
   * @type { ?ButtonOptions }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @since 10
   */
  /**
   * Sets the ConfirmDialog secondary button.
   * @type { ?ButtonOptions }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @atomicservice
   * @since 11
   */
  secondaryButton?: ButtonOptions;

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
   * Sets the ConfirmDialog dark or light Mode.
   *
   * @type { ?ThemeColorMode }
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @crossplatform
   * @atomicservice
   * @since 12
   */
  themeColorMode?: ThemeColorMode;

}