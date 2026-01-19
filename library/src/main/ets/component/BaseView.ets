import { IBaseDialogOptions } from '../model/base/IBaseDialogOptions';
import { DialogAttachBuilder } from '../core/DialogBuilder';

const ANI_DUR = 240

/**
 * 基础view
 * 用于嵌套统一构建（支持挂件）
 */
@ComponentV2
export struct BaseView {
  @Require @Param options: IBaseDialogOptions;
  @Local contentWidth: Length = 0
  @Local contentHeight: Length = 0
  @Local isStartSlide: boolean = false
  private timerId: number = -1

  aboutToAppear(): void {
    this.aniOptions = this.getCustomAnimate()
    if (this.aniOptions && (this.options.transitionType === NavigationSystemTransitionType.SLIDE_RIGHT ||
      this.options.transitionType === NavigationSystemTransitionType.SLIDE_BOTTOM ||
      this.options.alignment === DialogAlignment.Bottom || this.options.alignment === DialogAlignment.BottomEnd ||
      this.options.alignment === DialogAlignment.BottomStart)) {
      this.isStartSlide = true
      this.timerId = setTimeout(() => {
        // TransitionEffect.OPACITY.animation 内的onFinish动画不起作用，暂时，先用setTimeout
        this.isStartSlide = false
      }, ANI_DUR)
    }
  }

  aboutToDisappear(): void {
    if (this.timerId) {
      clearTimeout(this.timerId)
    }
  }

  build() {
    Column() {
      if (!this.aniOptions || this.isStartSlide ||
        this.aniOptions && this.options.observedData?._isShowing === true) {
        this.buildWrapped(this.options._targetBuilder, this.options)
      }
    }
    .transition(!this.aniOptions ? undefined : this.aniOptions) // 底部、右侧，需要设置位移动画
    .onAreaChange(this.options.attaches?.length ? (oldVal, newVal) => {
      this.contentWidth = newVal.width;
      this.contentHeight = newVal.height;
    } : undefined)
    .overlay(this.options.attaches?.length &&
      (this.options.style?.height || (this.contentWidth && this.contentHeight)) ?
    DialogAttachBuilder(this.options.dialogId, this.contentWidth, this.contentHeight, this.options.attaches,
      this.options.attachAction) :
      undefined, //挂件
      { align: Alignment.Center })
  }

  @Builder
  buildWrapped(wrappedBuilder?: WrappedBuilder<[IBaseDialogOptions]>, param?: IBaseDialogOptions) {
    wrappedBuilder?.builder(param)
  }

  private getTranslateParam(): TranslateOptions | undefined {
    switch (this.options.alignment) {
      case DialogAlignment.CenterEnd:
        return { x: "100%" } as TranslateOptions
      case DialogAlignment.Bottom:
        return { y: "100%" } as TranslateOptions
      default:
        return
    }
  }

  private getCustomAnimate(): TransitionEffect<"asymmetric"> | undefined {
    switch (this.options.transitionType) {
      case NavigationSystemTransitionType.SLIDE_RIGHT:
      case NavigationSystemTransitionType.SLIDE_BOTTOM:
        return TransitionEffect.asymmetric(
          TransitionEffect.OPACITY.animation({
            duration: ANI_DUR, curve: Curve.LinearOutSlowIn
          }).combine(
            TransitionEffect.translate(this.getTranslateParam())
          ),
          //消失
          TransitionEffect.OPACITY.animation({
            duration: 10, curve: Curve.FastOutLinearIn
          })
        )
      case NavigationSystemTransitionType.FADE:
        return TransitionEffect.asymmetric(
          TransitionEffect.OPACITY.animation({
            duration: ANI_DUR * 1.5, curve: Curve.Linear
          }),
          //消失
          TransitionEffect.OPACITY.animation({
            duration: ANI_DUR, curve: Curve.EaseOut
          })
        )
      default:
        return
    }
  }

  private aniOptions: TransitionEffect<"asymmetric"> | undefined = undefined
}