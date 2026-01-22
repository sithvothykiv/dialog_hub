import { IImageDialogOptions } from '../model/IImageDialogOptions';

/**
 * 图片弹窗组件
 * @author pll
 * @create 2025-05-20
 * @modify 2025-05-28
 */
@ComponentV2
export struct ImageDialogView {
  @Require @Param options: IImageDialogOptions;

  build() {
    this.buildContent()
  }

  @Builder
  buildContent() {
    Image(this.options.imageURI)
      .width(this.options.style?.width ?? '100%')
      .height(this.options.style?.height ?? 'auto')
      .draggable(false)
      .onError(this.options.onError)
      .onComplete(this.options.onComplete)
      .onClick(() => {
        this.options.onAction?.(0, this.options.dialogId ?? '')
      })
  }
}