import { IBuilderProxy } from "./IBuilderProxy";
import { BaseBuilderProxy } from "./BaseBuilderProxy";
import { IBaseContentOptions } from "../../model/system/IBaseContentOptions";
import { ActionCallback, ActionStrCallback } from "../../utils/Constraint";
import { ButtonOptions } from '../../model/system/ButtonOptions'
import { IDialog } from "../../model/base/IDialog";
import { CustomButtonOptions } from "../../model/CustomButtonOptions";
import { IDialogStyle } from "../../model/style/IDialogStyle";

export abstract class BaseCustomBuilderProxy<T extends IBaseContentOptions, D extends IDialog,S extends IDialogStyle> extends BaseBuilderProxy<T, D,S> implements IBuilderProxy {
  /**
   * 【非系统】自定标题
   * @param title
   * @returns
   */
  title(title: string) {
    this.builderOptions.title = title
    return this;
  }

  /**
   * 【系统】系统内置标题（系统自定义内容弹窗，内置标题）
   * @param primaryTitle
   * @returns
   */
  primaryTitle(primaryTitle: string) {
    this.builderOptions.primaryTitle = primaryTitle
    return this;
  }

  /**
   * 【系统】系统内置副标题（系统自定义内容弹窗，内置副标题）
   * @param primaryTitle
   * @returns
   */
  secondaryTitle(secondaryTitle: ResourceStr) {
    this.builderOptions.secondaryTitle = secondaryTitle;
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
   * 自定义内容
   * @param customContent
   * @returns
   */
  customContent<T extends Object>(customContent: VoidCallback | WrappedBuilder<[param: T]>, customParam?: T) {
    this.builderOptions.contentBuilder = customContent as VoidCallback | WrappedBuilder<[object]>;
    this.builderOptions.contentParam = customParam;
    return this;
  }

  /**
   * 自定义按钮
   * @param buttons
   * @returns
   */
  buttons(buttons: Array<ResourceStr | ButtonOptions | CustomButtonOptions>) {
    this.builderOptions.buttons = buttons;
    return this;
  }

  onAction(callback: ActionCallback | ActionStrCallback) {
    this.builderOptions.onAction = callback;
    return this;
  }
}