import { SpinKit } from '@pura/spinkit';
import { LoadingObserved } from '../model/observe/LoadingObserved';
import { ILoadingOptions } from '../model/ILoadingOptions';

/**
 * loading加载中组件
 */
@ComponentV2
export struct LoadingView {
  @Require @Param options: ILoadingOptions;
  @Local progressLocal?: LoadingObserved | undefined = undefined

  aboutToAppear(): void {
    this.progressLocal = this.options?.observedData as LoadingObserved;

    // 改版hub后注释了 该缓存
    // LRUCacheHelper.put(`${LRUCacheHelper.PRE_KEY}${this.options.dialogId ?? ""}`, this.options); //缓存加载框options
  }

  private getContent() {
    return this.progressLocal?.content || this.options.content
  }

  build() {
    Column() {
      SpinKit({
        //TODO 后续改为非 @pura/spinkit
        spinType: this.options.style?.loadType,
        spinSize: this.options.style?.loadSize,
        spinColor: this.options.style?.loadColor
      })
      Text(this.getContent())
        .textAlign(TextAlign.Center)
        .margin({ top: this.options.style?.textMarginTop })
        .fontSize(this.options.style?.fontSize)
        .fontColor(this.options.style?.fontColor ?? Color.White)
        .visibility(this.getContent() ? Visibility.Visible : Visibility.None)
        .maxLines(this.options.style?.maxLine)
        .textOverflow(this.options.style?.maxLine ? { overflow: TextOverflow.Ellipsis } : undefined)
    }
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
    .margin(5)
    .padding(this.options.style?.padding)
    .backgroundColor(this.options.style?.backgroundColor)
    .borderRadius(this.options.style?.borderRadius)
    .shadow(this.options.style?.shadow)
    .constraintSize({
      minWidth: (this.getContent() ? 116 : 80),
      minHeight: (this.getContent() ? 116 : 80),
      maxWidth: this.options.style?.maxWidth,
    })
    .height(this.getContent() ? 116 : 80)
    .onClick(() => {
      //用于阻止点击冒泡，让点击mask遮罩事件能正常
    })
  }
}