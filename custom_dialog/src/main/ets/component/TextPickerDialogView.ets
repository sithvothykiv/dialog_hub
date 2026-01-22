import { ITextPickerOptions } from '../model/ITextPickerOptions';
import { ButtonOptions } from '../model/system/ButtonOptions';
import { SysUtil } from '../utils/SysUtil';
import { DialogAction } from '../utils/Constraint';
import { TextPickerComponent } from './partView/TextPickerComponent';
import { DialogHeaderBuilder } from './partView/DialogHeaderBuilder';
import { DialogHub } from '../core/DialogHub';
import { CustomButtonOptions } from '../model/CustomButtonOptions';

/**
 * 日期选择组件
 */
@Preview
@ComponentV2
export struct TextPickerDialogView {
  @Require @Param options: ITextPickerOptions;
  // @Local themeColorMode: ThemeColorMode = DialogHub.getThemeColorMode();
  @Local selectValue: string | string[] = '';
  @Local value: string | string[] = '';
  @Local range: string[] | string[][] | Resource | TextPickerRangeContent[] | TextCascadePickerRangeContent[] = [];
  @Local isBottomCheck: boolean = false // 是否选择底部复选框
  @Local indicatorHeight: number = 0; //底部导航条的高度

  aboutToAppear(): void {
    //设置默认值
    this.setDefaultValue()
    this.isBottomCheck = !!this.options.bottomCheck?.isChecked
    this.indicatorHeight = SysUtil.getIndicatorHeight();
  }

  private setDefaultValue() {
    if (this.options.value) {
      this.value = this.options.value;
    } else {
      if (this.options.range instanceof Array) {
        let pickerItem = this.options.range[0];
        if (typeof pickerItem == 'string') { ///string[]
          this.value = pickerItem;
        } else if (pickerItem instanceof Array) { //string[][]
          let selected: string[] = [];
          let range = this.options.range as string[][];
          for (let index = 0; index < range.length; index++) {
            selected.push(range[index][0]);
          }
          this.value = selected;
        } else if ((pickerItem as TextPickerRangeContent).icon) { //TextPickerRangeContent
          this.value = SysUtil.getResourceStr(pickerItem.text ?? "") ?? ""
        } else {
          this.value = [];
          this.recursionPickerRange(this.options.range as TextCascadePickerRangeContent[])
        }
      } else { //Resource
        let array = getContext().resourceManager.getStringArrayValueSync(this.options.range);
        if (array && array.length > 0) {
          this.value = array[0];
        }
      }
    }

    this.selectValue = this.value;
  }

  /**
   * 递归获取默认值
   */
  recursionPickerRange(pickerRange: TextCascadePickerRangeContent[]) {
    if (pickerRange && pickerRange.length > 0) {
      let range = pickerRange[0];
      (this.value as string[]).push(SysUtil.getResourceStr(range.text ?? "") ?? "");
      this.recursionPickerRange(range.children ?? []);
    }
  }

  build() {
    // WithTheme({ colorMode: this.themeColorMode }) {//@ComponentV2不支持WithTheme
    Column() {
      DialogHeaderBuilder(this.options.title, this.options.style?.customHeader,
        this.options.primaryButton as CustomButtonOptions,
        this.options.secondaryButton as CustomButtonOptions,
        (isPrimary) => {
          this.options.onAction?.(isPrimary ? DialogAction.ONE : DialogAction.TWO, this.options.dialogId ?? "",
            this.selectValue, this.isBottomCheck);
        })

      TextPickerComponent({
        options: this.options,
        onChange: ((value: string | string[], index: number | number[]) => {
          this.selectValue = value;
        })
      }).margin(this.options.style?.pickerMargin)
        .padding(this.options.style?.pickerPadding)
        .layoutWeight(this.options.style?.height ? 1 : undefined)

      //复选框
      this.buildCheck()
    }
    .height(this.options.style?.height)
    .backgroundColor(this.options.style?.backgroundColor)
    .backgroundBlurStyle(this.options.style?.backgroundBlurStyle)
    .borderRadius(this.options.style?.borderRadius)
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
    .width(this.options.style?.width)
    .constraintSize({ maxWidth: this.options.style?.maxWidth })
    .padding(this.options?.style?.padding ?? { bottom: this.indicatorHeight })
    .clip(true)
    .onClick(() => {
      //用于阻止点击冒泡，让点击mask遮罩事件能正常
    })
  }

  @Builder
  buildCheck() {
    if (this.options.bottomCheck) {
      Row() {
        Checkbox({ name: 'checkboxPicker', group: 'checkboxGroup' })
          .select(this.isBottomCheck)
          .selectedColor(this.options?.bottomCheck?.style?.selectedColor)
          .shape(this.options.bottomCheck?.style?.shape)
          .width(this.options.bottomCheck?.style?.size ?? 16)
          .aspectRatio(1)
          .onChange((value: boolean) => {
            this.isBottomCheck = value
            this.options?.bottomCheck?.onCheckedChange?.(this.isBottomCheck)
          })

        Text(this.options.bottomCheck?.checkTips)
          .fontSize(this.options.bottomCheck?.style?.fontSize ?? 14)
          .fontWeight(this.options.bottomCheck?.style?.fontWeight)
          .fontColor(this.options.bottomCheck?.style?.fontColor)
          .margin({ left: 4 })
          .onClick(() => {
            this.isBottomCheck = !this.isBottomCheck
            this.options?.bottomCheck?.onCheckedChange?.(this.isBottomCheck)
          })
      }
      .justifyContent(this.options.bottomCheck?.style?.flexAlign ?? FlexAlign.Center)
      .width('100%')
      .padding(this.options.bottomCheck?.style?.padding ?? { top: 25 })
      .margin(this.options.bottomCheck?.style?.margin)
    }
  }
}