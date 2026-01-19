import { DialogHub } from "../DialogHub";
import { CommonDialog } from "./CommonDialog";
import { ActionSheetDialogBuilder } from "../DialogBuilder";
import { IBaseDialogOptions } from "../../model/base/IBaseDialogOptions";
import { ActionSheetItemOptions, IBottomSheetOptions } from "../../model/IBottomSheetOptions";
import { IBottomActionSheetDialogStyle } from "../../model/style/IBottomActionSheetDialogStyle";

export class ActionSheetDialog extends CommonDialog<IBottomSheetOptions, boolean> {
  protected initOptions(options: IBottomSheetOptions): IBottomSheetOptions | undefined {
    return this.initBottomSheetDefault(options)
  }

  protected getBuilder(): WrappedBuilder<[IBaseDialogOptions]> {
    return wrapBuilder(ActionSheetDialogBuilder) as WrappedBuilder<[IBaseDialogOptions]>
  }

  /*-------------------------  保护、私有方法 protected | private methods -------------------------*/
  /**
   * 初始化BottomSheetOptions参数
   * @param options
   */
  private initBottomSheetDefault(options: IBottomSheetOptions) {
    options.transitionType = options.transitionType ?? NavigationSystemTransitionType.SLIDE_BOTTOM;
    options.alignment = DialogAlignment.Bottom; //弹窗的对齐方式。
    options.offset = { dx: 0, dy: 0 }; //弹窗相对alignment所在位置的偏移量。
    options.cancelText = options.cancelText ?? DialogHub.config.primaryButton;
    options.actionCancel =
      options.actionCancel ?? DialogHub.config.actionCancel; //点击操作按钮时，是否关闭弹窗。false表示不关闭弹窗。默认值：true。

    options._dialogType = 'modal'
    options.style = CommonDialog.makeStyle(options) as IBottomActionSheetDialogStyle

    let isFullWidth = false
    if (options?.style?.width || DialogHub.config.width) {
      options.style.width = options?.style?.width ?? DialogHub.config.width; //设置弹窗的宽度。
      if (options.style.width === '100%') {
        isFullWidth = true
      }
    }
    if (options?.style?.maxWidth || DialogHub.config.maxWidth) {
      if (isFullWidth) {
        options.style.maxWidth = '100%'; //弹窗的高度最大宽度。
      } else {
        options.style.maxWidth = options?.style?.maxWidth ?? DialogHub.config.maxWidth; //弹窗的高度最大宽度。
      }
    }
    if (options?.style?.backgroundColor || DialogHub.config.backgroundColor) {
      options.style.backgroundColor = options?.style?.backgroundColor ?? DialogHub.config.backgroundColor; //弹窗背板颜色。
    }
    if (options?.style?.backgroundBlurStyle || DialogHub.config.backgroundBlurStyle) {
      options.style.backgroundBlurStyle =
        options?.style?.backgroundBlurStyle ?? DialogHub.config.backgroundBlurStyle; //弹窗背板模糊材质。
    }
    if (options?.style?.borderRadius || DialogHub.config.borderRadius) {
      options.style.borderRadius = options?.style?.borderRadius ?? 12; //弹框圆角半径，默认12。
    }

    if (options?.style?.isSeparateBottom || DialogHub.config.bottomActionSheetSpecifyOptions.style.isSeparateBottom) {
      options.style.isSeparateBottom =
        options.style?.isSeparateBottom ?? DialogHub.config.bottomActionSheetSpecifyOptions.style.isSeparateBottom;
    }

    if (options.sheets && options.sheets.length > 0) {
      if (typeof options.sheets[0] == 'string') {
        let sheets = new Array<ActionSheetItemOptions>();
        for (let index = 0; index < options.sheets.length; index++) {
          let sheet: ActionSheetItemOptions = { value: options.sheets[index] as ResourceStr };
          sheets.push(sheet);
        }
        options.sheets = sheets;
      }
    }

    return options
  }
}