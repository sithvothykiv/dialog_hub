import { LoadingProgressObserved } from '../model/observe/LoadingProgressObserved';
import { ILoadingProgressOptions } from '../model/ILoadingProgressOptions';

/**
 * 带进度条 - 加载中loading
 */
@ComponentV2
export struct LoadingProgressView {
  @Require @Param options: ILoadingProgressOptions;
  // @Require @Param observedData: LoadingProgressObserved
  @Local progressLocal: LoadingProgressObserved = new LoadingProgressObserved();

  aboutToAppear(): void {
    this.progressLocal = this.options?.observedData as LoadingProgressObserved//this.observedData;
  }

  @Computed
  private get hasContent() {
    return this.progressLocal?.content || this.options.content
  }

  build() {
    Column() {
      Stack() {
        Progress({ value: this.progressLocal.progress, total: 100, type: ProgressType.Ring })
          .width('100%')
          .height('100%')
          .color(this.options.style?.progressColor || this.options.style?.loadColor)
          .backgroundColor(this.options.style?.progressBackgroundColor)
          .style(this.options.style?.progressStyle)
        Text(`${this.progressLocal.progress > 100 ? 100 : this.progressLocal.progress}%`)
          .width('100%')
          .height('100%')
          .fontSize(this.options.style?.progressFontSize ?? 15)
          .fontWeight(FontWeight.Bold)
          .fontColor(this.options.style?.progressColor || this.options.style?.loadColor)
          .textAlign(TextAlign.Center)
      }
      .height((this.options.style?.loadSize))
      .width((this.options.style?.loadSize))

      Text(this.progressLocal?.content || this.options.content)
        .textAlign(TextAlign.Center)
        .fontSize(this.options.style?.fontSize)
        .fontColor(this.options.style?.fontColor)
        .margin({ top: this.options.style?.textMarginTop })
        .visibility(this.hasContent ? Visibility.Visible : Visibility.None)
    }
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
    .margin(5)
    .padding(this.options?.style?.padding)
    .backgroundColor(this.options.style?.backgroundColor)
    .borderRadius(this.options.style?.borderRadius)
    .shadow(this.options.style?.shadow)
    .constraintSize({
      minWidth: (this.hasContent ? 116 : 96),
      minHeight: (this.hasContent ? 116 : 96)
    })
    .onClick(() => {
      //用于阻止点击冒泡，让点击mask遮罩事件能正常
    })
  }
}