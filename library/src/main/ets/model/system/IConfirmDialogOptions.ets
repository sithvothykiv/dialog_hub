import { IBaseConfirmOrAlertDialogOptions } from "./IBaseConfirmOrAlertDialogOptions";

/**
 * 【系统】确认弹窗配置
 */
export interface IConfirmDialogOptions extends IBaseConfirmOrAlertDialogOptions {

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
  title?: ResourceStr;


  /**
   * Sets the ConfirmDialog checkbox tips.
   * @type { ?ResourceStr }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @since 10
   */
  /**
   * Sets the ConfirmDialog checkbox tips.
   * @type { ?ResourceStr }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @atomicservice
   * @since 11
   */
  checkTips?: ResourceStr;

  /**
   * Sets the ConfirmDialog checkbox state.
   * @type { ?boolean }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @since 10
   */
  /**
   * Sets the ConfirmDialog checkbox state.
   * @type { ?boolean }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @atomicservice
   * @since 11
   */
  isChecked?: boolean;

  /**
   * Sets the ConfirmDialog CheckBox Callback.
   * @type { ?Callback<boolean> }
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @atomicservice
   * @since 12
   */
  onCheckedChange?: Callback<boolean>;
}