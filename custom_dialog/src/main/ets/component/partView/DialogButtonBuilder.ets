import { CustomButtonOptions } from '../../model/CustomButtonOptions';
import { ICustomContentOptions } from '../../model/ICustomContentOptions';
import { Orientation } from '../../utils/Constraint';

/**
 * 按钮builder
 */
@Builder
export function DialogButtonBuilder(options: ICustomContentOptions) {
  if (options?.buttons?.length) {
    if (options.buttonOrientation === Orientation.VERTICAL) {
      Column() {
        buttonBuilder(options.buttons as (CustomButtonOptions | ResourceStr)[])
      }
      .justifyContent(options.buttonFlexAlign)
      .alignItems(options.buttonAlignItems as HorizontalAlign)
      .width('100%')
    } else {
      Row() {
        buttonBuilder(options.buttons as (CustomButtonOptions | ResourceStr)[])
      }
      .justifyContent(options.buttonFlexAlign ?? options.buttons.length === 1 ? FlexAlign.Center :
      FlexAlign.SpaceBetween)
      .alignItems(options.buttonAlignItems as VerticalAlign)
      .width('100%')
    }
  }
}

@Builder
function buttonBuilder(buttons: (CustomButtonOptions | ResourceStr)[]) {
  ForEach(buttons, (btn: CustomButtonOptions, index) => {
    Button(btn?.value)
      .buttonStyle(btn?.buttonStyle ?? ButtonStyleMode.TEXTUAL)
      .role(btn?.role ?? ButtonRole.NORMAL)
      .fontColor(btn?.fontColor)
      .fontSize(btn?.fontSize ?? 16)
      .fontWeight(btn?.fontWeight)
      .border(btn?.border)
      .backgroundColor(btn?.background ?? Color.Transparent)
      .linearGradient(btn.linearGradient)
      .width(btn?.width)
      .margin(btn?.margin)
      .height(btn?.height)
      .borderRadius(btn?.borderRadius ?? 0)
      .constraintSize(btn?.constraintSizeOptions)
      .layoutWeight(btn?.layoutWeight)
      .clip(true)// .enabled(true) //TODO: 按钮可用状态
      .onClick(() => {
        btn.action?.(index)
      })
  })
}