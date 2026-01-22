import { DialogHub } from "../DialogHub";
import { CommonDialog } from "./CommonDialog";
import { dialogCoreHandler } from "../DialogCoreHandler";
import { IBaseDialogOptions } from "../../model/base/IBaseDialogOptions";
import { IToastIconOptions, IToastIconStyle } from "../../model/IToastIconOptions";
import { ToastIconBuilder } from "../DialogBuilder";
import { CloseReason } from "../../model/base/CloseReason";

export class ToastIconDialog extends CommonDialog<IToastIconOptions, boolean> {
  protected getBuilder<T extends IBaseDialogOptions>(): WrappedBuilder<[T]> {
    return wrapBuilder(ToastIconBuilder) as WrappedBuilder<[IBaseDialogOptions]>
  }

  constructor(options: IToastIconOptions) {
    super(options, false, true);
  }

  protected initOptions(options: IToastIconOptions): IToastIconOptions | undefined {
    return this.initToastIconDefault(options)
  }

  public show(): boolean {
    if (!this.builderOptions) {
      return false
    }
    if (this.isShown) {
      return true;
    }

    if (!this.builderOptions.dialogId) {
      this.builderOptions.dialogId = this.dialogId
    }
    const duration = this.builderOptions.duration ?? DialogHub.config.toastSpecifyOptions.style.duration;
    const id =
      dialogCoreHandler.openCustomDialog(this.getBaseView(this.getBuilder<IToastIconOptions>()), this.builderOptions);
    if (!id) {
      return false;
    }
    let timeID = setTimeout(() => {
      this.builderOptions && DialogHub.closeDialog(this.builderOptions.dialogId, CloseReason.TOUCH_OUTSIDE);
      clearTimeout(timeID);
    }, duration);
    return true
  }

  /*-------------------------  保护、私有方法 protected | private methods -------------------------*/
  /**
   * 初始化ToastIconOptions参数
   * @param options
   */
  private initToastIconDefault(options: IToastIconOptions) {
    // dialogCoreHandler.initRouter(DialogHub.config.navigationId)
    options.isHideMask = options.isHideMask ?? true
    options.maskColor = Color.Transparent; //弹框自定义蒙层颜色。
    options.autoCancel = false; //点击遮障层时，是否关闭弹窗。
    options.isModal = false; //弹窗是否为模态窗口。
    options._dialogType = 'toast'
    // options.backCancel =
    //   options.backCancel ?? DialogHub.config.backCancel; //点击返回键或手势返回时，是否关闭弹窗；实现onWillDismiss函数时，该参数不起作用。
    if (options.alignment || DialogHub.config.alignment) {
      options.alignment = options.alignment ?? DialogHub.config.alignment; //吐司的对齐方式。
    }
    let dy = options.offset?.dy; //dy-垂直方向上
    if (options.alignment == DialogAlignment.Top || options.alignment == DialogAlignment.TopStart ||
      options.alignment == DialogAlignment.TopEnd) {
      options.alignment = DialogAlignment.Top;
      options.offset = { dx: 0, dy: dy ?? 60 };
    } else if (options.alignment == DialogAlignment.Bottom || options.alignment == DialogAlignment.BottomStart ||
      options.alignment == DialogAlignment.BottomEnd) {
      options.alignment = DialogAlignment.Bottom;
      options.offset = { dx: 0, dy: dy ?? -60 };
    } else {
      options.alignment = DialogAlignment.Center;
      options.offset = { dx: 0, dy: dy ?? 0 };
    }

    options.style = CommonDialog.makeStyle(options) as IToastIconStyle

    if (options.style?.fontSize || DialogHub.config.toastSpecifyOptions.style.fontSize) {
      options.style.fontSize =
        options.style?.fontSize ?? DialogHub.config.toastSpecifyOptions.style.fontSize; //文字大小。
    }
    if (options.style?.fontColor || DialogHub.config.toastSpecifyOptions.style.fontColor) {
      options.style.fontColor =
        options.style?.fontColor ?? DialogHub.config.toastSpecifyOptions.style.fontColor; //文字颜色。
    }
    if (options.style?.backgroundColor || DialogHub.config.toastSpecifyOptions.style.backgroundColor) {
      options.style.backgroundColor =
        options.style?.backgroundColor ??
        DialogHub.config.toastSpecifyOptions.style.backgroundColor; //背景颜色，建议八位色值前两位为透明度。
    }
    if (options.style?.borderRadius || DialogHub.config.toastSpecifyOptions.style.borderRadius) {
      options.style.borderRadius =
        options.style?.borderRadius ?? DialogHub.config.toastSpecifyOptions.style.borderRadius; //背景圆角。
    }
    if (options.style?.padding || DialogHub.config.toastSpecifyOptions.style.padding) {
      options.style.padding =
        options.style?.padding ?? DialogHub.config.toastSpecifyOptions.style.padding; //Padding。
    }

    if (options.orientation || DialogHub.config.toastSpecifyOptions.style.orientation !== undefined) {
      options.orientation =
        options.orientation ?? DialogHub.config.toastSpecifyOptions.style.orientation; //吐司的布局方向。
    }

    if (options.iconSize || DialogHub.config.toastSpecifyOptions.style.iconSize) {
      options.iconSize =
        options.iconSize ?? DialogHub.config.toastSpecifyOptions.style.iconSize; //imageSize。
    }

    return options
  }
}