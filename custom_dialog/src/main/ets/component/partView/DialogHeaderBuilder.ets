import { CustomButtonOptions } from '../../model/CustomButtonOptions';
import { ITextStyle } from '../../model/style/ITextStyle';

/**
 * 弹窗标题+按钮（如用在picker顶部，标题+按钮）
 * @param title 中间标题
 * @param primaryButton 左侧按钮
 * @param secondaryButton 右侧按钮
 * @param headerStyle 样式
 * @param onBtnClick 点击事件
 */
@Builder
export function DialogHeaderBuilder(title: ResourceStr | undefined, headerStyle: ITextStyle | undefined,
  primaryButton?: CustomButtonOptions,
  secondaryButton?: CustomButtonOptions,
  onBtnClick?: (isPrimary: boolean) => void) {
  Row() {
    if (primaryButton?.value) {
      Button(primaryButton?.value)
        .buttonStyle(primaryButton?.buttonStyle ?? ButtonStyleMode.TEXTUAL)
        .role(primaryButton?.role ?? ButtonRole.NORMAL)
        .fontColor(primaryButton?.fontColor)
        .fontSize(primaryButton?.fontSize ?? 16)
        .fontWeight(primaryButton?.fontWeight)
        .backgroundColor(primaryButton?.background ?? Color.Transparent)
        .linearGradient(primaryButton?.linearGradient)
        .margin({ top: 10, bottom: 10, left: 10 })
        .onClick(() => {
          onBtnClick?.(true)
        })
    }

    if (title) {
      Text(title)
        .textAlign(headerStyle?.textAlign ?? TextAlign.Center)
        .fontColor(headerStyle?.fontColor)
        .fontSize(headerStyle?.fontSize ?? 18)
        .lineHeight(headerStyle?.lineHeight ?? 20)
        .fontWeight(headerStyle?.fontWeight ?? FontWeight.Medium)
        .textOverflow(headerStyle?.textOverflow ? { overflow: headerStyle?.textOverflow } : undefined)
        .maxLines(headerStyle?.maxLines ?? 1)
        .ellipsisMode(EllipsisMode.END)
        .layoutWeight(1)
        .constraintSize({ minHeight: headerStyle?.lineHeight ?? 20 })
    } else {
      Blank().layoutWeight(1)
        .height(headerStyle?.lineHeight ?? 20)
    }

    if (secondaryButton?.value) {
      Button(secondaryButton?.value)
        .buttonStyle(secondaryButton?.buttonStyle ?? ButtonStyleMode.TEXTUAL)
        .role(secondaryButton?.role ?? ButtonRole.NORMAL)
        .fontSize(secondaryButton?.fontSize ?? 16)
        .fontColor(secondaryButton?.fontColor)
        .fontWeight(secondaryButton?.fontWeight)
        .backgroundColor(secondaryButton?.background ?? Color.Transparent)
        .linearGradient(primaryButton?.linearGradient)
        .margin({ top: 10, bottom: 10, right: 10 })
        .onClick(() => {
          onBtnClick?.(false)
        })
    }
  }
  // .height(headerStyle?.height || (headerStyle?.lineHeight ?? 20))
  .height(headerStyle?.height)
  .padding(headerStyle?.padding)
  .margin(headerStyle?.margin)
  .border(headerStyle?.border)
  .width(headerStyle?.width)
  .borderRadius(headerStyle?.borderRadius)
  .backgroundColor(headerStyle?.background)
  .width('100%')
}