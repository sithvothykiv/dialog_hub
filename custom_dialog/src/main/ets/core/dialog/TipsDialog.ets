import { IBaseDialogOptions } from "../../model/base/IBaseDialogOptions";
import { ITipsDialogOptions } from '../../model/system/ITipsDialogOptions';
import { TipsDialogBuilder } from "../DialogBuilder";
import { ButtonOptions } from '../../model/system/ButtonOptions';
import { BaseModalDialog } from "./BaseModalDialog";
import { IDialog } from "../../model/base/IDialog";

/**
 * 【系统】Tips 吐司弹框
 * @description 该弹窗采用系统Tips弹窗view，所以样式和内容构建参照系统参数设置。（ITipsDialogOptions 即 TipsDialog 的参数）
 */
export class TipsDialog extends BaseModalDialog implements IDialog {
  protected getBuilder(): WrappedBuilder<[IBaseDialogOptions]> {
    return wrapBuilder(TipsDialogBuilder) as WrappedBuilder<[IBaseDialogOptions]>
  }

  protected initModalOptions(options: ITipsDialogOptions): IBaseDialogOptions {
    return this.initConfirm(options)
  }

  /*-------------------------  保护、私有方法 protected | private methods  -------------------------*/
  private initConfirm(options: ITipsDialogOptions): ITipsDialogOptions {
    if (options.primaryButton) {
      options.primaryButton = this.initButton(options, options.primaryButton, false, 0) as ButtonOptions
    }
    if (options.secondaryButton) {
      options.secondaryButton = this.initButton(options, options.secondaryButton, false, 0) as ButtonOptions
    }

    return options
  }
}