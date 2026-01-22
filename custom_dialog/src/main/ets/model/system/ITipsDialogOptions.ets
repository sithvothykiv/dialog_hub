import { IModalDialogOptions } from "../base/IModalDialogOptions";
import { ButtonOptions } from "./ButtonOptions";


/**
 * 系统tips弹窗
 */
export interface ITipsDialogOptions extends IModalDialogOptions {
  /**
   * Sets the TipsDialog Controller.
   * @type { CustomDialogController }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @since 10
   */
  /**
   * Sets the TipsDialog Controller.
   * @type { CustomDialogController }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @atomicservice
   * @since 11
   */
  controller?: CustomDialogController;
  /**
   * Sets the TipsDialog imageRes.
   * @type { Resource }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @since 10
   */
  /**
   * Sets the TipsDialog imageRes.
   * @type { Resource }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @atomicservice
   * @since 11
   */
  /**
   * Sets the TipsDialog imageRes.
   * @type { ResourceStr | PixelMap }
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @atomicservice
   * @since 12
   */
  imageRes: ResourceStr | PixelMap;

  /**
   * Sets the TipsDialog image size.
   * @type { SizeOptions }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @since 10
   */
  /**
   * Sets the TipsDialog image size.
   * @type { SizeOptions }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @atomicservice
   * @since 11
   */
  /**
   * Sets the TipsDialog image size.
   * @type { ?SizeOptions }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @atomicservice
   * @since 12
   */
  imageSize?: SizeOptions;

  /**
   * Sets the TipsDialog title.
   * @type { ResourceStr }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @since 10
   */
  /**
   * Sets the TipsDialog title.
   * @type { ResourceStr }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @atomicservice
   * @since 11
   */
  /**
   * Sets the TipsDialog title.
   * @type { ?ResourceStr }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @atomicservice
   * @since 12
   */
  title?: ResourceStr;

  /**
   * Sets the TipsDialog content.
   * @type { ?ResourceStr }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @since 10
   */
  /**
   * Sets the TipsDialog content.
   * @type { ?ResourceStr }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @atomicservice
   * @since 11
   */
  content?: ResourceStr;

  /**
   * Sets the TipsDialog checkbox tips.
   * @type { ?ResourceStr }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @since 10
   */
  /**
   * Sets the TipsDialog checkbox tips.
   * @type { ?ResourceStr }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @atomicservice
   * @since 11
   */
  checkTips?: ResourceStr;

  /**
   * Sets the TipsDialog checkbox check state.
   * @type { ?boolean }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @since 10
   */
  /**
   * Sets the TipsDialog checkbox check state.
   * @type { ?boolean }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @atomicservice
   * @since 11
   */
  isChecked?: boolean;

  /**
   * Sets the TipsDialog CheckBox Callback.
   * @type { ?(isChecked: boolean) => void }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @atomicservice
   * @since 12
   */
  checkAction?: (isChecked: boolean) => void;

  /**
   * Sets the TipsDialog primary button.
   * @type { ?ButtonOptions }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @since 10
   */
  /**
   * Sets the TipsDialog primary button.
   * @type { ?ButtonOptions }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @atomicservice
   * @since 11
   */
  primaryButton?: ButtonOptions;

  /**
   * Sets the TipsDialog secondary button.
   * @type { ?ButtonOptions }.
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @since 10
   */
  /**
   * Sets the TipsDialog secondary button.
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
   * Sets the TipsDialog CheckBox Callback.
   * @type { ?Callback<boolean> }
   * @syscap SystemCapability.ArkUI.ArkUI.Full
   * @atomicservice
   * @since 12
   */
  onCheckedChange?: Callback<boolean>;
}