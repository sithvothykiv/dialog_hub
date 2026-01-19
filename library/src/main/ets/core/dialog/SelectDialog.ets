import { IBaseDialogOptions } from "../../model/base/IBaseDialogOptions";
import { SelectDialogBuilder } from "../DialogBuilder";
import { ButtonOptions } from '../../model/system/ButtonOptions';
import { BaseModalDialog } from "./BaseModalDialog";
import { IDialog } from "../../model/base/IDialog";
import { ISelectDialogOptions } from "../../model/system/ISelectDialogOptions";

/**
 * 【系统】SelectDialog单选系统弹框
 * @description 该弹窗采用系统SelectDialog单选系统弹框view，所以样式和内容构建参照系统参数设置。（ISelectDialogOptions 即 SelectDialog 的参数）
 */
export class SelectDialog extends BaseModalDialog implements IDialog {
  protected getBuilder(): WrappedBuilder<[IBaseDialogOptions]> {
    return wrapBuilder(SelectDialogBuilder) as WrappedBuilder<[IBaseDialogOptions]>
  }

  protected initModalOptions(options: ISelectDialogOptions): IBaseDialogOptions {
    return this.initBase(options)
  }

  /*-------------------------  保护、私有方法 protected | private methods  -------------------------*/
  private initBase(options: ISelectDialogOptions): ISelectDialogOptions {
    if (options.confirm) {
      options.confirm = this.initButton(options, options.confirm, false, 0) as ButtonOptions
    }
    if (options.radioContent?.length && options.actionCancel) {
      options.radioContent = options.radioContent.map(item => {
        return this.initButton(options, item, false, 0) as SheetInfo
      })
    }
    return options
  }
}