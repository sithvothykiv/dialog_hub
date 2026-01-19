import { MeasureText } from "@kit.ArkUI"
import { ITextPickerOptions } from "../../model/ITextPickerOptions";
import { SysUtil } from "../../utils/SysUtil";

/**
 * picker选择器组件
 */
@ComponentV2
export struct TextPickerComponent {
  // 文本数据
  @Require @Param options: ITextPickerOptions;
  @Require @Param onChange?: (value: string | string[], index: number | number[]) => void;
  @Local value: string | string[] = '';
  private longestLeftWidthVp: number = 0
  private longestRightWidthVp?: number

  calculateLength(str: string): number {
    let length = 0;
    for (const char of str) {
      // 汉字按两个长度计算，其他字符按一个长度计算
      length += char.charCodeAt(0) > 255 ? 2 : 1;
    }
    return length;
  }

  findLongestStrings(list: string[] | string[][]): string | string[] {
    if (Array.isArray(list[0])) { // 判断是否为二维数组
      return (list as string[][]).map(subList =>
      subList.reduce((a: string, b: string) => {
        const lengthA = this.calculateLength(a);
        const lengthB = this.calculateLength(b);
        return lengthA > lengthB ? a : b;
      })
      );
    } else {
      return (list as string[]).reduce((a: string,
        b: string) => {
        const lengthA = this.calculateLength(a);
        const lengthB = this.calculateLength(b);
        return lengthA > lengthB ? a : b;
      });
    }
  }

  private getTextWidth(str: string | undefined): number {
    if (!str) {
      return 0
    }
    const titleWidthPx2 = MeasureText.measureText({
      textContent: str,
      fontSize: px2fp(vp2px(this.options.style?.selectedTextStyle?.fontSize ??
        16)),
      maxLines: 1,
    })
    return px2vp(titleWidthPx2)
  }

  private isMulti: boolean = false

  aboutToAppear(): void {
    if (this.options.selectedLeftText) {

      const fixTitleLeftWidthVp = this.getTextWidth(this.options.selectedLeftText)
      const fixTitleRightWidthVp = this.getTextWidth(this.options.selectedRightText)

      if (this.options.range && this.options.range.length > 0 &&
        (typeof this.options.range[0] === 'string' || typeof this.options.range[0][0] === 'string')) {
        const longest: string | string[] = this.findLongestStrings(this.options.range as string[] | string[][])
        const margin = this.options.style?.selectedFixTextStyle?.marginText ?? 15
        this.isMulti = Array.isArray(longest) && longest.length > 1
        if (this.isMulti) {
          this.longestLeftWidthVp = this.getTextWidth(longest[0]) / 2 + fixTitleLeftWidthVp / 2 + margin
          this.longestRightWidthVp = -(this.getTextWidth(longest[1]) / 2 + fixTitleRightWidthVp / 2 + margin)
        } else {
          const w = this.getTextWidth(longest as string) / 2
          this.longestLeftWidthVp = w + fixTitleLeftWidthVp / 2 + margin
          this.longestRightWidthVp = w + fixTitleRightWidthVp / 2 + margin
        }
      }
    }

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
    Stack() {
      if (this.options.style?.selectedStyle) {
        Row()
          .borderRadius(this.options.style?.selectedStyle.borderRadius !==
            undefined &&
            this.options.style?.selectedStyle.borderRadius > 0 ?
          this.options.style?.selectedStyle.borderRadius : undefined)
          .width(this.options.style?.selectedStyle.backgroundWidth ?? '100%')
          .height(this.options.style?.defaultPickerItemHeight ?? 56)
          .backgroundColor(this.options.style?.selectedStyle.backgroundColor) //居中背景色
      }

      Row() {
        if (this.options.selectedLeftText) {
          Text(this.options.selectedLeftText)
            .fontSize(this.options.style?.selectedFixTextStyle?.fontSize ?? 15)
            .fontColor(this.options.style?.selectedFixTextStyle?.color ?? '#FF191F25')
            .fontWeight(this.options.style?.selectedFixTextStyle?.fontWeight)
            .markAnchor({ x: this.longestLeftWidthVp })
        }

        if (this.options.selectedRightText) {
          Text(this.options.selectedRightText)
            .fontSize(this.options.style?.selectedFixTextStyle?.fontSize ?? 15)
            .fontColor(this.options.style?.selectedFixTextStyle?.color ?? '#FF191F25')
            .fontWeight(this.options.style?.selectedFixTextStyle?.fontWeight)
            .markAnchor({ x: (this.longestRightWidthVp != undefined ? -this.longestRightWidthVp : 0) })
        }
      }
      .justifyContent(this.isMulti ? FlexAlign.SpaceAround :
      FlexAlign.Center) //this.options.selectedRightText ? FlexAlign.SpaceAround :
      .width('100%')
      .height(this.options.style?.defaultPickerItemHeight ?? 56)

      TextPicker({ range: this.options.range, value: this.value })
        .textStyle({
          color: this.options.style?.textStyle?.color ?? '#FF191F25',
          font: {
            size: this.options.style?.textStyle?.fontSize ?? 15,
            weight: this.options.style?.textStyle?.fontWeight
          }
        })
        .selectedTextStyle({
          color: this.options.style?.selectedTextStyle?.color ?? '#FF191F25',
          font: {
            size: this.options.style?.selectedTextStyle?.fontSize ?? 15,
            weight: this.options.style?.selectedTextStyle?.fontWeight
          }
        })
        .disappearTextStyle({
          color: this.options.style?.disappearTextStyle?.color ?? '#47191F25',
          font: {
            size: this.options.style?.disappearTextStyle?.fontSize ?? 15,
            weight: this.options.style?.disappearTextStyle?.fontWeight
          }
        })
        .divider(this.options.style?.divider)//通用分割线是否需要影响此处
        .defaultPickerItemHeight(this.options.style?.defaultPickerItemHeight)
        .canLoop(this.options.canLoop)
        .width('100%')
        .height(this.options.style?.height ? '100%' : undefined)
        .onChange((value: string | string[], index: number | number[]) => {
          this.options.onChange?.(value, index)
          this.onChange?.(value, index)
        })
    }
    .width('100%')
  }
}