import { IDialog } from "../../model/base/IDialog";
import { IModalDialogOptions } from "../../model/base/IModalDialogOptions";
import { IModalDialogStyle } from "../../model/style/IModalDialogStyle";
import { ActionCallback, ActionStrCallback } from "../../utils/Constraint";
import { BaseBuilderProxy } from "./BaseBuilderProxy";

export abstract class BaseModalBuilderProxy<T extends IModalDialogOptions, D extends IDialog> extends BaseBuilderProxy<T, D, IModalDialogStyle> {
  /**
   * 弹窗标题
   * @param title
   * @returns
   */
  title(title: ResourceStr) {
    this.builderOptions.title = title
    return this;
  }

  /**
   * 设置弹窗背景图片
   * @param backgroundImage 图片
   * @param backgroundImageSize
   * @returns
   */
  backgroundImage(backgroundImage: ResourceStr, backgroundImageSize: ImageSize = ImageSize.FILL) {
    this.builderOptions.backgroundImage = backgroundImage;
    this.builderOptions.backgroundImageSize = backgroundImageSize;
    return this;
  }

  /**
   * 点击操作按钮时，是否关闭弹窗。false表示不关闭弹窗。
   * @default 默认值：true。
   * @param actionCancel 默认值：true。
   * @returns
   */
  actionCancel(actionCancel: boolean) {
    this.builderOptions.actionCancel = actionCancel;
    return this;
  }

  onAction(callback: ActionCallback | ActionStrCallback) {
    this.builderOptions.onAction = callback;
    return this;
  }

  /**
   * 设置主题【【仅系统弹窗支持】】
   * @param theme
   * @returns
   */
  theme(theme?: Theme | CustomTheme) {
    this.builderOptions.theme = theme;
    return this;
  }

  /**
   * 设置主题颜色模式【【仅系统弹窗支持】】
   * @param themeColorMode
   * @returns
   */
  themeColorMode(themeColorMode?: ThemeColorMode) {
    this.builderOptions.themeColorMode = themeColorMode;
    return this;
  }
}