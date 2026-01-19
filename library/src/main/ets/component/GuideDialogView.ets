import { DialogHub } from '../core/DialogHub';
import { IGuideDialogOptions } from '../model/IGuideDialogOptions';
import { CustomContentDialog } from '@kit.ArkUI';
import { IGuideTarget } from '../model/base/IGuideTarget';
import { IBaseContentOptions } from '../model/system/IBaseContentOptions';

/**
 * 引导弹窗view
 */
@ComponentV2
export struct GuideDialogView {
  @Require @Param options: IGuideDialogOptions;
  private canvasContext?: CanvasRenderingContext2D
  private _resultTargetPositionOptions: IGuideTarget | undefined

  // @Local themeColorMode: ThemeColorMode = DialogHub.getThemeColorMode();

  aboutToAppear(): void {
    const settings: RenderingContextSettings = new RenderingContextSettings(true);
    const context: CanvasRenderingContext2D = new CanvasRenderingContext2D(settings);
    this.canvasContext = context
    this._resultTargetPositionOptions = this.options.targetPositionOptions as IGuideTarget
  }

  build() {
    Column() {
      // 使用Canvas绘制遮罩覆盖在图片、相机等上面
      if (this.canvasContext && this._resultTargetPositionOptions) {
        Canvas(this.canvasContext)
          .width('100%')
          .height('100%')
          // .backgroundColor(Color.Yellow)
          .onReady(() => {
            if (!this.canvasContext || !this._resultTargetPositionOptions) {
              return
            }

            this.canvasContext.fillStyle = this.options.guidMaskColor as string || this.options.maskColor as string;
            this.canvasContext.beginPath();
            this.canvasContext.moveTo(0, 0);
            this.canvasContext.lineTo(0, this.canvasContext.height);
            this.canvasContext.lineTo(this.canvasContext.width, this.canvasContext.height);
            this.canvasContext.lineTo(this.canvasContext.width, 0);
            this.canvasContext.lineTo(0, 0);

            //目标绘制镂空区域
            if (!this.options.targetBorderRadius) {
              this.canvasContext.rect(this._resultTargetPositionOptions.targetAreaX,
                this._resultTargetPositionOptions.targetAreaY,
                this._resultTargetPositionOptions.targetAreaWidth,
                this._resultTargetPositionOptions.targetAreaWidth);
            } else {
              const x = this._resultTargetPositionOptions.targetAreaX;
              const y = this._resultTargetPositionOptions.targetAreaY;
              const width = this._resultTargetPositionOptions.targetAreaWidth;
              const height = this._resultTargetPositionOptions.targetAreaHeight;
              const radius = this.options.targetBorderRadius;

              // 左上角
              this.canvasContext.moveTo(x + radius, y);
              // 上边
              this.canvasContext.lineTo(x + width - radius, y);
              // 右上角
              this.canvasContext.arcTo(x + width, y, x + width, y + radius, radius);
              // 右边
              this.canvasContext.lineTo(x + width, y + height - radius);
              // 右下角
              this.canvasContext.arcTo(x + width, y + height, x + width - radius, y + height, radius);
              // 下边
              this.canvasContext.lineTo(x + radius, y + height);
              // 左下角
              this.canvasContext.arcTo(x, y + height, x, y + height - radius, radius);
              // 左边
              this.canvasContext.lineTo(x, y + radius);
              // 左上角
              this.canvasContext.arcTo(x, y, x + radius, y, radius);
            }
            this.canvasContext.fill();
            this.canvasContext.closePath();
          })
          .onClick(()=>{
            this.options.onAction?.(0, this.options.dialogId ?? '')
          })
          .zIndex(9997)

        Row()
          .width(this._resultTargetPositionOptions.targetAreaWidth)
          .height(this._resultTargetPositionOptions.targetAreaHeight)
          .position({
            x: this._resultTargetPositionOptions.targetAreaX,
            y: this._resultTargetPositionOptions.targetAreaY
          })
          .zIndex(9999)
          .onClick(() => {
            this.options.onAction?.(0, this.options.dialogId ?? '')
          })
      }

      // 自定义view模块
      if (this.options?.customContent?.contentBuilder) { //&& this._resultTargetPositionOptions
        Row() {
          if (this.options?.customContent?.contentBuilder instanceof WrappedBuilder) {
            this.options?.customContent?.contentBuilder.builder(this.options.customContent?.contentParams)
          } else if ((this.options?.customContent?.contentBuilder as IBaseContentOptions).contentBuilder) {
            CustomContentDialog(this.options?.customContent?.contentBuilder as ESObject)
          } else if ((this.options?.customContent?.contentBuilder as Resource)?.bundleName ||
            typeof this.options?.customContent?.contentBuilder === 'string') {
            Image(this.options?.customContent?.contentBuilder as ResourceStr)
              .width(this.options?.customContent.contentWidth)
              .height(this.options?.customContent.contentHeight)
              .draggable(false)
              .onClick(()=>{
                this.options.onAction?.(1, this.options.dialogId ?? '')
              })
          }
        }
        .width(this.options?.customContent.contentWidth)
        .height(this.options?.customContent.contentHeight)
        .position(this.options?.customContent.contentPosition ??
          {
            x: 0,
            y: (this._resultTargetPositionOptions?.targetAreaY ?? 0) +
              (this._resultTargetPositionOptions?.targetAreaHeight ?? 0)
          })
        .zIndex(9998)
      }
    }
  }
}