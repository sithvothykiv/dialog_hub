import { DialogHub } from '../core/DialogHub';
import { CloseReason } from '../model/base/CloseReason';
import { IBottomSheetOptions, ActionSheetItemOptions } from '../model/IBottomSheetOptions';
import { SysUtil } from '../utils/SysUtil';
import { ActionSheetItemBuilder } from './partView/ActionSheetItemBuilder';

/**
 * ActionSheetDialog菜单组件
 */
@ComponentV2
export struct ActionSheetDialogView {
  @Require @Param options: IBottomSheetOptions;
  // @Local isClose: boolean = false
  @Local fontSize: number | string | Resource = 16; //按钮的文字大小，字体大小16。
  @Local length: number = 0; //ActionSheet选项长度

  // @Local themeColorMode: ThemeColorMode = DialogHub.getThemeColorMode();

  aboutToAppear(): void {
    if (this.options.sheets && this.options.sheets.length >= 1) {
      this.length = this.options.sheets.length;
      let fontSize = (this.options.sheets[0] as ActionSheetItemOptions).fontSize;
      if (fontSize) {
        this.fontSize = fontSize;
      }
    }
  }

  @Computed
  get indicatorHeight(): number {
    return SysUtil.getIndicatorHeight()
  }

  //状态栏高度
  @Computed
  get statusBarHeight(): number {
    return SysUtil.getStatusBarHeight()
  }

  get isFullWidth(): boolean {
    return this.options.style?.width === '100%'
  }

  build() {
    // WithTheme({ colorMode: this.themeColorMode }) {//@ComponentV2不支持WithTheme
    List() {
      ListItemGroup({
        header: this.headBuilder(),
        footer: this.footBuilder()
      }) {
        ListItem() {
          Column() {
            ForEach(this.options.sheets, (sheet: ActionSheetItemOptions, index: number) => {
              ActionSheetItemBuilder((index) => {
                this.options.onAction?.(index, this.options.dialogId ?? "")
              }, this.options.style, sheet, this.length, index)
            }, (sheet: ActionSheetItemOptions, index: number) => `${index}-${sheet.value}`)
            if (!this.options.style?.isSeparateBottom) {
              this.footConnectBuilder()
            }
          }
          .width('100%')
          .backgroundColor(this.options.style?.backgroundColor)
          .backgroundBlurStyle(this.options.style?.backgroundBlurStyle)
          .margin(this.options.style?.isSeparateBottom ? { bottom: 10 } : undefined)
          .borderRadius({
            bottomLeft: (this.options.style?.borderRadius as BorderRadiuses).bottomLeft ||
              (this.options.style?.borderRadius as Length),
            bottomRight: (this.options.style?.borderRadius as BorderRadiuses).bottomRight ||
              (this.options.style?.borderRadius as Length),
          })
          .clip(true)
        }
        .width('100%')
        .backgroundColor(Color.Transparent)
      }
      .width('100%')
      .borderRadius(this.options.style?.borderRadius)
      .backgroundColor(Color.Transparent)
    }
    .sticky(StickyStyle.Header | StickyStyle.Footer)
    .edgeEffect(EdgeEffect.None)
    .width(this.options.style?.width)
    .height(this.options.style?.height ?? "auto")
    .constraintSize({ maxWidth: this.options.style?.maxWidth, maxHeight: this.options.style?.maxHeight })
    .margin({ top: this.statusBarHeight, bottom: this.isFullWidth ? 0 : this.indicatorHeight })
    .padding(this.options?.style?.padding)
    .borderRadius(this.options.style?.borderRadius)
    .backgroundColor(Color.Transparent)
    .clip(true)
    .onClick(() => {
      //用于阻止点击冒泡，让点击mask遮罩事件能正常
    })
  }

  //标题
  @Builder
  headBuilder() {
    Column() {
      Text(this.options.title)
        .fontSize(this.options.style?.titleFontSize ?? 16)
        .fontColor(this.options.style?.titleFontColor ?? $r('app.color.harmony_dialog_title_color'))
        .align(Alignment.Center)
        .textAlign(TextAlign.Center)
        .padding(this.options.style?.titlePadding ?? {
          left: 10,
          right: 10,
          bottom: 15,
          top: 15
        })
        .width('100%')
        .backgroundColor(this.options.style?.backgroundColor)
        .backgroundBlurStyle(this.options.style?.backgroundBlurStyle)
      Divider()
        .width('100%')
        .strokeWidth(1)
        .color(this.dividerColor)
    }
    .width('100%')
    .backgroundColor(this.options.style?.backgroundColor)
    .backgroundBlurStyle(this.options.style?.backgroundBlurStyle)
    .visibility(this.options.title ? Visibility.Visible : Visibility.None)
  }

  private get dividerColor() {
    return this.options.style?.commonDividerColor ?? $r('app.color.harmony_dialog_divider_color')
  }

  @Builder
  footConnectBuilder() {
    Column() {
      Divider()
        .width('100%')
        .strokeWidth(1)
        .color(this.options.style?.commonDividerColor ?? $r('app.color.harmony_dialog_divider_color'))
      Text(this.options.cancelText)
        .fontSize(this.fontSize)
        .fontColor(this.options.style?.cancelFontColor ?? $r('sys.color.ohos_id_picker_button_text_color'))
        .fontWeight(this.options.style?.cancelFontWeight ?? FontWeight.Bold)
        .align(Alignment.Center)
        .textAlign(TextAlign.Center)
        .padding({
          top: 18,
          bottom: 18,
          left: 10,
          right: 10
        })
        .width('100%')
        .backgroundColor(this.options.style?.backgroundColor)
        .backgroundBlurStyle(this.options.style?.backgroundBlurStyle)
    }
    .width('100%')
    .padding(this.isFullWidth ? { bottom: this.indicatorHeight } : undefined)
    .border(this.isFullWidth ? { width: { top: 8 }, color: this.dividerColor } : undefined)
    .backgroundColor(this.options.style?.backgroundColor)
    .backgroundBlurStyle(this.options.style?.backgroundBlurStyle)
    .visibility(this.options.cancelText ? Visibility.Visible : Visibility.None)
    .onClick(() => {
      DialogHub.closeDialog(this.options.dialogId, CloseReason.CLOSE_BUTTON)
    })
  }

  //底部按钮
  @Builder
  footBuilder() {
    if (this.options.style?.isSeparateBottom) {
      Text(this.options.cancelText)
        .fontSize(this.fontSize)
        .fontColor(this.options.style?.cancelFontColor ?? $r('sys.color.ohos_id_picker_button_text_color'))
        .fontWeight(this.options.style?.cancelFontWeight ?? FontWeight.Bold)
        .align(Alignment.Center)
        .textAlign(TextAlign.Center)
        .padding({
          top: 18,
          bottom: 18,
          left: 10,
          right: 10
        })
        .width('100%')
        .backgroundColor(this.options.style?.backgroundColor)
        .backgroundBlurStyle(this.options.style?.backgroundBlurStyle)
        .borderRadius(this.options.style?.borderRadius)
        .shadow(ShadowStyle.OUTER_DEFAULT_XS)
        .clip(true)
        .onClick(() => {
          DialogHub.closeDialog(this.options.dialogId, CloseReason.CLOSE_BUTTON)
        })
    }
  }
}