import { Orientation } from '../../../../Index';
import { IToastIconOptions } from '../model/IToastIconOptions';

/**
 * 支持带图标的toast提示
 */
@ComponentV2
export struct ToastIconView {
  @Require @Param options: IToastIconOptions;

  @Builder
  buildContent() {
    Image(this.options.icon)
      .size(this.options.iconSize)
      .fillColor(this.options.style?.fontColor)
      .margin(this.options.orientation == Orientation.VERTICAL ? 2 : { right: 2 })
    Text(this.options.message)
      .fontColor(this.options.style?.fontColor)
      .fontSize(this.options.style?.fontSize)
  }

  build() {
    if (this.options.orientation == Orientation.VERTICAL) {
      Column({ space: this.options.style?.margin ?? 10 }) {
        this.buildContent()
      }
      .margin(12)
      .padding(20)
      .justifyContent(FlexAlign.Center)
      .align(Alignment.Center)
      .alignSelf(ItemAlign.Center)
      .constraintSize({ minWidth: 120 })
      .backgroundColor(this.options.style?.backgroundColor)
      .borderRadius(this.options.style?.borderRadius)
      .shadow(ShadowStyle.OUTER_DEFAULT_SM)
      .alignItems(HorizontalAlign.Center)
      .padding(this.options?.style?.padding)
      .onClick(() => {
        //用于阻止点击冒泡，让点击mask遮罩事件能正常
      })
    } else {
      Row({ space: this.options.style?.margin ?? 10 }) {
        this.buildContent()
      }
      .margin(12)
      .padding(20)
      .justifyContent(FlexAlign.Center)
      .align(Alignment.Center)
      .alignSelf(ItemAlign.Center)
      .constraintSize({ minWidth: 120 })
      .backgroundColor(this.options.style?.backgroundColor)
      .borderRadius(this.options.style?.borderRadius)
      .shadow(ShadowStyle.OUTER_DEFAULT_SM)
      .alignItems(VerticalAlign.Center)
      .padding(this.options?.style?.padding)
      .onClick(() => {
        //用于阻止点击冒泡，让点击mask遮罩事件能正常
      })
    }
  }
}
