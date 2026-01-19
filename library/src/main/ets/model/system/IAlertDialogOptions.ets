import { IBaseConfirmOrAlertDialogOptions } from "./IBaseConfirmOrAlertDialogOptions";

/**
 * 【系统】确认alert弹窗配置
 */
export interface IAlertDialogOptions extends IBaseConfirmOrAlertDialogOptions {

  /**
   * Sets the ConfirmDialog title.
   * @type { ResourceStr }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @since 10
   */
  /**
   * Sets the ConfirmDialog title.
   * @type { ResourceStr }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @atomicservice
   * @since 11
   */
  primaryTitle?: ResourceStr;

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
  secondaryTitle?: ResourceStr;

}