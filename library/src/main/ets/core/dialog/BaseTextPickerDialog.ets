import { DialogHub } from "../DialogHub";
import { CommonDialog } from "./CommonDialog";
import { IPickerDialogStyle } from "../../model/style/IPickerDialogStyle";
import { SysUtil } from "../../utils/SysUtil";
import { ButtonOptions } from '../../model/system/ButtonOptions';
import { CustomButtonOptions } from "../../model/CustomButtonOptions";
import { ITextStyle } from "../../model/style/ITextStyle";
import { IBasePickerOptions } from "../../model/base/IBasePickerOptions";

export abstract class BaseTextPickerDialog<T extends IBasePickerOptions> extends CommonDialog<T, boolean> {
  constructor(options: T) {
    super(options, true);
  }

  protected initOptions(options: T): T | undefined {
    return this.initTextPickerDefault(options)
  }

  /*-------------------------  保护、私有方法 protected | private methods -------------------------*/
  /**
   * TextPicker弹框默认值
   * @param options
   */
  private initTextPickerDefault(options: T) {
    options.transitionType = options.transitionType ?? NavigationSystemTransitionType.SLIDE_BOTTOM;
    options.alignment = DialogAlignment.Bottom; //弹窗的对齐方式。
    options.offset = { dx: 0, dy: 0 }; //弹窗相对alignment所在位置的偏移量。
    options.actionCancel =
      options.actionCancel ?? DialogHub.config.actionCancel; //点击操作按钮时，是否关闭弹窗。false表示不关闭弹窗。默认值：true。

    options.style = CommonDialog.makeStyle(options) as IPickerDialogStyle

    options._dialogType = 'modal'
    options.style.width =
      options.style?.width ?? SysUtil.isLargeScreen() ? DialogHub.config.width : "100%"; //设置弹窗的宽度。

    if (options?.style?.maxWidth || DialogHub.config.maxWidth) {
      options.style.maxWidth =
        options?.style?.maxWidth ?? SysUtil.isLargeScreen() ? DialogHub.config.maxWidth : '100%'; //弹窗的高度最大宽度。
    }

    if (options.style.borderRadius) { //initBase已经赋值了基础DialogHub.config.borderRadius
      if (options.style?.borderRadius &&
        ((options.style?.borderRadius as BorderRadiuses).topLeft
          || (options.style?.borderRadius as BorderRadiuses).topRight
          || (options.style?.borderRadius as BorderRadiuses).bottomLeft
          || (options.style?.borderRadius as BorderRadiuses).bottomRight)) {
        options.style.borderRadius = options.style?.borderRadius;
      } else {
        options.style.borderRadius = options.style?.borderRadius ? // picker弹窗仅设置数值时，仅设置topLeft和topRight。
          {
            topLeft: options.style?.borderRadius as Length,
            topRight: options.style?.borderRadius as Length
          } as BorderRadiuses :
        DialogHub.config.borderRadius;
      }
    }
    if (options.style.textStyle || DialogHub.config.pickerSpecifyOptions.style.textStyle) {
      options.style.textStyle =
        options.style.textStyle ??
        DialogHub.config.pickerSpecifyOptions.style.textStyle; //设置所有选项中除了最上、最下及选中项以外的文本颜色、字号、字体粗细。
    }
    if (options.style.selectedTextStyle || DialogHub.config.pickerSpecifyOptions.style.selectedTextStyle) {
      options.style.selectedTextStyle =
        options.style.selectedTextStyle ??
        DialogHub.config.pickerSpecifyOptions.style.selectedTextStyle; //设置选中项的文本颜色、字号、字体粗细。
    }
    if (options.style.disappearTextStyle || DialogHub.config.pickerSpecifyOptions.style.disappearTextStyle) {
      options.style.disappearTextStyle =
        options.style.disappearTextStyle ??
        DialogHub.config.pickerSpecifyOptions.style.disappearTextStyle; //设置所有选项中最上和最下两个选项的文本颜色、字号、字体粗细。
    }
    if (options.style.divider || DialogHub.config.pickerSpecifyOptions.style.divider) {
      options.style.divider =
        options.style?.divider ??
        DialogHub.config.pickerSpecifyOptions.style.divider; //设置所有选项中最上和最下两个选项的文本颜色、字号、字体粗细。
    }
    options.canLoop = options.canLoop ?? DialogHub.config.pickerSpecifyOptions.canLoop; //设置是否可循环滚动
    if (!options.primaryButton && !options.secondaryButton) {
      options.primaryButton = DialogHub.config.primaryButton
      options.secondaryButton = DialogHub.config.secondaryButton
    }
    if (options.primaryButton) { //取消按钮
      const primaryValue = SysUtil.getResourceStr(options.primaryButton);
      if (primaryValue) {
        let primaryButton = new ButtonOptions();
        primaryButton.value = primaryValue;
        primaryButton.fontColor = DialogHub.config.pickerSpecifyOptions.style.buttonFontColorPrimary;
        (primaryButton as CustomButtonOptions).fontSize = DialogHub.config.pickerSpecifyOptions.style.buttonFontSize;
        primaryButton.buttonStyle = ButtonStyleMode.TEXTUAL;
        primaryButton.role = ButtonRole.NORMAL;
        primaryButton.background = Color.Transparent
        options.primaryButton = primaryButton;
      } else {
        if (!(options.primaryButton as ButtonOptions).fontColor) {
          (options.primaryButton as ButtonOptions).fontColor =
            DialogHub.config.pickerSpecifyOptions.style.buttonFontColorPrimary;
        }
        if (!(options.primaryButton as ButtonOptions).buttonStyle) {
          (options.primaryButton as ButtonOptions).buttonStyle = ButtonStyleMode.TEXTUAL;
        }
        if (!(options.primaryButton as ButtonOptions).role) {
          (options.primaryButton as ButtonOptions).role = ButtonRole.NORMAL;
        }
        if (!(options.primaryButton as ButtonOptions).background) {
          (options.primaryButton as ButtonOptions).background = Color.Transparent;
        }
        if (!(options.primaryButton as CustomButtonOptions).fontSize) {
          (options.primaryButton as CustomButtonOptions).fontSize = DialogHub.config.pickerSpecifyOptions.style.buttonFontSize;
        }
      }
    }

    if (options.secondaryButton) { //确定按钮
      const secondaryValue = SysUtil.getResourceStr(options.secondaryButton);
      if (secondaryValue) {
        let secondaryButton = new ButtonOptions();
        secondaryButton.value = secondaryValue;
        secondaryButton.fontColor = DialogHub.config.pickerSpecifyOptions.style.buttonFontColorSecondary;
        (secondaryButton as CustomButtonOptions).fontSize = DialogHub.config.pickerSpecifyOptions.style.buttonFontSize;
        secondaryButton.buttonStyle = ButtonStyleMode.TEXTUAL;
        secondaryButton.role = ButtonRole.NORMAL;
        secondaryButton.background = Color.Transparent
        options.secondaryButton = secondaryButton;
      } else {
        if (!(options.secondaryButton as ButtonOptions).fontColor) {
          (options.secondaryButton as ButtonOptions).fontColor =
            DialogHub.config.pickerSpecifyOptions.style.buttonFontColorSecondary;
        }
        if (!(options.secondaryButton as ButtonOptions).buttonStyle) {
          (options.secondaryButton as ButtonOptions).buttonStyle = ButtonStyleMode.TEXTUAL;
        }
        if (!(options.secondaryButton as ButtonOptions).role) {
          (options.secondaryButton as ButtonOptions).role = ButtonRole.NORMAL;
        }
        if (!(options.secondaryButton as ButtonOptions).background) {
          (options.secondaryButton as ButtonOptions).background = Color.Transparent;
        }
        if (!(options.secondaryButton as CustomButtonOptions).fontWeight) {
          (options.secondaryButton as CustomButtonOptions).fontWeight = FontWeight.Medium;
        }
        if (!(options.secondaryButton as CustomButtonOptions).fontSize) {
          (options.secondaryButton as CustomButtonOptions).fontSize = DialogHub.config.pickerSpecifyOptions.style.buttonFontSize;
        }
      }
    }

    if (!options.style.headerStyle) {
      options.style.headerStyle = {} as ITextStyle;
    }

    if (!options.style?.headerStyle?.fontColor) {
      options.style.headerStyle.fontColor = DialogHub.config.pickerSpecifyOptions.style.headerStyle.fontColor;
    }

    if (!options.style?.headerStyle?.background) {
      options.style.headerStyle!.background = DialogHub.config.pickerSpecifyOptions.style.headerStyle.background;
    }

    return options
  }
}