import { IBaseDialogOptions } from '../model/base/IBaseDialogOptions';

/**
 * 底部滑出弹窗组件 TODO
 * @author pll
 * @create 2025-05-20
 * @modify 2025-05-28
 */
@ComponentV2
export struct BottomDialogView {
  @Require @Param options: IBaseDialogOptions;

  @Local primaryButton?: ButtonOptions = undefined; //弹框左侧按钮。
  @Local secondaryButton?: ButtonOptions = undefined; //弹框右侧按钮。

  aboutToAppear(): void {

  }

  aboutToDisappear(): void {
  }

  build() {
    List() {

    }
    .sticky(StickyStyle.Header | StickyStyle.Footer)
    .edgeEffect(EdgeEffect.None)
    .width(this.options.style?.width)
    .height(this.options.style?.height ?? "auto")
    .constraintSize({ maxWidth: this.options.style?.maxWidth, maxHeight: this.options.style?.maxHeight })
    // .margin({ top: this.statusBarHeight, bottom: this.isLargeScreen ? this.indicatorHeight : 0 }) //TODO
    .backgroundColor(this.options.style?.backgroundColor)
    .backgroundBlurStyle(this.options.style?.backgroundBlurStyle)
    .borderRadius(this.options.style?.borderRadius)
    .clip(true)
    .onClick(() => {
      //用于阻止点击冒泡，让点击mask遮罩事件能正常
    })
  }

  //标题
  @Builder
  headBuilder() {
  }

  //底部按钮
  @Builder
  footBuilder() {
  }
}