import { CustomContentDialog, LengthMetrics } from '@kit.ArkUI';
import { ICustomContentOptions } from '../model/ICustomContentOptions';
import { DialogButtonBuilder } from './partView/DialogButtonBuilder';
import { CustomButtonOptions } from '../model/CustomButtonOptions';
import { DialogHeaderBuilder } from './partView/DialogHeaderBuilder';
import { IObservedData } from '../model/observe/IObservedData';
import { DialogAction } from '../utils/Constraint';

/**
 * 自定义内容组件
 * @author pll
 * @create 2025-05-20
 * @modify 2025-05-28
 */
@ComponentV2
export struct CustomContentAndButtonView {
  @Require @Param options: ICustomContentOptions;
  @Local buttons?: Array<CustomButtonOptions>
  @Local observeData?: IObservedData
  // @Local themeColorMode: ThemeColorMode = DialogHub.getThemeColorMode();//@ComponentV2不支持WithTheme
  private title: ResourceStr | undefined
  private isAllCustom: boolean = false

  aboutToAppear(): void {
    if (this.options.buttons?.length) {
      this.buttons = this.options.buttons.filter(o => o).map(item => {
        return CustomButtonOptions.create(item)
      }) as Array<CustomButtonOptions>
    }

    const isCenterDialog =
      (this.options.alignment === DialogAlignment.Center || this.options.alignment === DialogAlignment.Default ||
        this.options.alignment === DialogAlignment.CenterStart ||
        this.options.alignment === DialogAlignment.CenterEnd)
    this.observeData = this.options.observedData
    this.options.buttons = [] //置空CustomContentDialog才不会显示系统按钮

    const builder = this.options.contentBuilder

    // 自定义标题栏样式，需清除 系统自定义标题
    if (this.options?.style?.customHeader && this.options.title || !isCenterDialog) {
      this.title = this.options.title //|| this.options.primaryTitle
      this.options.title = '' // 置空标题，以免 系统自定义内容组件，显示额外一个标题
      this.options.primaryTitle = ''
    } else {
      this.title = this.options.title
    }

    const hasHeader = this.options?.style?.customHeader || this.title || (!isCenterDialog && this.buttons?.length)
    const hasFooter = isCenterDialog ? this.buttons?.length : false
    this.isAllCustom = builder instanceof WrappedBuilder && !hasHeader && !hasFooter
    if (!this.isAllCustom) {
      if (hasHeader || hasFooter) {
        this.options.localizedContentAreaPadding = {
          top: LengthMetrics.vp(0),
          bottom: LengthMetrics.vp(0),
          start: LengthMetrics.vp(0),
          end: LengthMetrics.vp(0),
        }
      }

      this.options.contentBuilder = () => {
        if (hasHeader) {
          this.buildHeader(!!hasFooter)
        }

        if (builder instanceof WrappedBuilder) {
          this.buildWrapped(builder, this.options.contentParam)
        } else if (builder) {
          builder()
        }

        if (hasFooter) {
          this.buildFooter()
        }
      }
    }
  }

  build() {
    Column() {
      if (this.isAllCustom) {
        if (this.options.contentBuilder instanceof WrappedBuilder) {
          this.buildWrapped(this.options.contentBuilder, this.options.contentParam)
        }
      } else {
        this.buildContent()
      }
    }
    .height(this.options.style?.height)
    .width(this.options.style?.width)
    .backgroundColor(this.options.backgroundImage ? undefined : this.options.style?.backgroundColor)
    .backgroundBlurStyle(this.options.backgroundImage ? undefined : this.options.style?.backgroundBlurStyle)
    .border(this.options.style?.border)
    .borderRadius(this.options.backgroundImage ? undefined : this.options.style?.borderRadius)
    .clip(!this.options.style?.borderRadius || this.options.backgroundImage ? undefined : true)
    .padding(this.options?.style?.padding)
    .hitTestBehavior(HitTestMode.None)
    .constraintSize({ maxWidth: this.options.style?.maxWidth, maxHeight: this.options.style?.maxHeight })
    .backgroundImage(this.options.backgroundImage)
    .backgroundImageSize(this.options.backgroundImage ? (this.options.backgroundImageSize ?? ImageSize.FILL) :
      undefined)
  }

  @Builder
  buildWrapped(wrappedBuilder?: WrappedBuilder<[object]>, param?: object) {
    wrappedBuilder?.builder(param)
  }

  @Builder
  buildHeader(hasFooter: boolean) {
    if (hasFooter || !this.buttons?.length) {
      DialogHeaderBuilder(this.title, this.options.style?.customHeader)
    } else {
      DialogHeaderBuilder(this.title, this.options.style?.customHeader, this.buttons[0],
        this.buttons[1], (isPrimary) => {
          this.options.onAction?.(isPrimary ? DialogAction.ONE : DialogAction.TWO, this.options.dialogId ?? "");
        })
    }
  }

  @Builder
  buildFooter() {
    DialogButtonBuilder({
      buttons: this.buttons,
      buttonOrientation: this.options.buttonOrientation,
      buttonFlexAlign: this.options.buttonFlexAlign,
      buttonAlignItems: this.options.buttonAlignItems
    })
  }

  @Builder
  buildContent() {
    CustomContentDialog(this.options as ESObject)
  }
}