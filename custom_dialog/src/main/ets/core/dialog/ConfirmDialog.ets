import { IBaseDialogOptions } from "../../model/base/IBaseDialogOptions";
import { IConfirmDialogOptions } from '../../model/system/IConfirmDialogOptions';
import { ConfirmDialogBuilder } from "../DialogBuilder";
import { BaseModalDialog } from "./BaseModalDialog";
import { ButtonOptions } from '../../model/system/ButtonOptions';

/**
 * 【系统】确认弹框
 * @description 该弹窗采用系统确认弹窗view，所以样式和内容构建参照系统参数设置。（IConfirmDialogOptions 即 ConfirmDialog 的参数）
 */
export class ConfirmDialog extends BaseModalDialog {
  protected getBuilder(): WrappedBuilder<[IBaseDialogOptions]> {
    return wrapBuilder(ConfirmDialogBuilder) as WrappedBuilder<[IBaseDialogOptions]>
  }

  protected initModalOptions(options: IConfirmDialogOptions): IBaseDialogOptions {
    return this.initConfirm(options)
  }

  /*-------------------------  保护、私有方法 protected | private methods  -------------------------*/

  private initConfirm(options: IConfirmDialogOptions): IConfirmDialogOptions {
    if (options.primaryButton) {
      options.primaryButton = this.initButton(options, options.primaryButton, false, 0) as ButtonOptions
    }
    if (options.secondaryButton) {
      options.secondaryButton = this.initButton(options, options.secondaryButton, false, 0) as ButtonOptions
    }

    return options
  }
}