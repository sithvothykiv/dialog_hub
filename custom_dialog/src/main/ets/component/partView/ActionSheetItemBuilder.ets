import { ActionSheetItemOptions } from "../../model/IBottomSheetOptions"
import { IBottomActionSheetDialogStyle } from "../../model/style/IBottomActionSheetDialogStyle"

//列表Item
@Builder
export function ActionSheetItemBuilder(click: (i:number)=>void, style: IBottomActionSheetDialogStyle|undefined, sheet: ActionSheetItemOptions,
  length: number, index: number) {
  Column() {
    Text(sheet.value)
      .fontSize(sheet.fontSize ?? 16)
      .fontColor(sheet.fontColor ?? $r('app.color.harmony_dialog_text_color'),)
      .align(Alignment.Center)
      .textAlign(TextAlign.Center)
      .padding({
        top: 18,
        bottom: 18,
        left: 10,
        right: 10
      })
      .width('100%')
      .backgroundColor(style?.backgroundColor)
      .backgroundBlurStyle(style?.backgroundBlurStyle)
      .onClick(() => {
        // if (this.options.actionCancel) { //已统一在 DialogHub actionCancel 地方处理了
        //   this.close()
        // }
        //this.options.onAction?.(index, this.options.dialogId ?? "");
        // sheet.action?.(index, dialogId)
        click(index)
      })
    Divider()
      .width('100%')
      .strokeWidth(length - 1 > index ? 1 : 0)
      .color(style?.commonDividerColor ?? $r('app.color.harmony_dialog_divider_color'))
  }
  .width('100%')
}