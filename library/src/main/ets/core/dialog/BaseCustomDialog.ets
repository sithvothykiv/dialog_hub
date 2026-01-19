import { IBaseDialogOptions } from "../../model/base/IBaseDialogOptions";
import { ObjectUtil } from "../../utils/ObjectUtil";
import { DialogHub } from "../DialogHub";
import { BaseModalDialog } from "./BaseModalDialog";
import { IBaseInputOptions } from "../../model/base/IBaseInputOptions";
import { ButtonOptions } from '../../model/system/ButtonOptions';
import { IBaseContentOptions } from "../../model/system/IBaseContentOptions";

export abstract class BaseCustomDialog extends BaseModalDialog {
  protected abstract getIsInput(): boolean

  protected initModalOptions(options: IBaseContentOptions): IBaseDialogOptions | undefined {
    this.initAlertTitle(options)
    return this.initCustomContent(options)
  }

  /*-------------------------  保护、私有方法 protected | private methods -------------------------*/
  /**
   * Alert标题,初始化参数
   * @param options
   */
  private initAlertTitle(options: IBaseContentOptions | IBaseInputOptions) {
    if ((options.primaryTitle || options.title) && !options.style?.customHeader) {
      options.primaryTitle = options.primaryTitle ?? options.title; //弹框一级标题。
    }
  }

  /**
   * 自定义弹框，按钮，初始化参数
   */
  private initCustomContent(options: IBaseContentOptions | IBaseInputOptions) {
    if (!options.contentBuilder && !options.backgroundImage && !options.title && !options.buttons &&
      !options.primaryTitle && !options.secondaryTitle) {
      console.error('【CustomDialog】contentBuilder is null 请设置自定义内容builder 或标题、或按钮、或背景图')
      return
    }
    options.transitionType = options.transitionType ?? this.getTransitionTypeFromAlignment(options.alignment);
    //自定义内容 内边距
    if (options.localizedContentAreaPadding || DialogHub.config.customContentPadding) {
      options.localizedContentAreaPadding =
        options.localizedContentAreaPadding ?? DialogHub.config.customContentPadding;
    }

    if (options.backgroundImage || DialogHub.config.backgroundImage) {
      options.backgroundImage =
        options.backgroundImage ?? DialogHub.config.backgroundImage;
    }

    if (options.backgroundImageSize || DialogHub.config.backgroundImageSize) {
      options.backgroundImageSize =
        options.backgroundImageSize ?? DialogHub.config.backgroundImageSize;
    }

    if (!options.buttons && this.getIsInput()) { //只有输入框类型弹窗，buttons为空时会赋值默认按钮
      //secondaryButton 目前，设置初始值为ButtonOptions对象。所以需要深拷贝，防止action事件重复绑定
      options.buttons = [DialogHub.config.primaryButton, typeof DialogHub.config.secondaryButton === 'object' ?
      ObjectUtil.deepCopy(DialogHub.config.secondaryButton) : DialogHub.config.secondaryButton]
    }

    if (options.buttons && options.buttons.length > 0) {
      let buttons = new Array<ButtonOptions>();
      for (let index = 0; index < options.buttons.length; index++) {
        if (!options.buttons[index]) {
          continue;
        }

        const btn =
          this.initButton(options, options.buttons[index] as ButtonOptions, this.getIsInput(), index) as ButtonOptions
        buttons.push(btn);
      }
      options.buttons = buttons;
    }

    return options
  }

  private getTransitionTypeFromAlignment(alignment: DialogAlignment | undefined) {
    switch (alignment) {
      case DialogAlignment.CenterEnd:
        return NavigationSystemTransitionType.SLIDE_RIGHT;
      case DialogAlignment.Bottom:
      case DialogAlignment.BottomStart:
      case DialogAlignment.BottomEnd:
        return NavigationSystemTransitionType.SLIDE_BOTTOM;
      case DialogAlignment.Center:
      default:
        return undefined
    }
  }
}