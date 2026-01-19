import { CustomDialog } from "../dialog/CustomDialog";
import { ICustomContentOptions } from "../../model/ICustomContentOptions";
import { IBuilderProxy } from "./IBuilderProxy";
import { BaseCustomBuilderProxy } from "./BaseCustomBuilderProxy";
import { CustomButtonOptions } from "../../model/CustomButtonOptions";
import { Orientation } from "../../utils/Constraint";
import { IModalDialogStyle } from "../../model/style/IModalDialogStyle";

export class CustomContentBuilderProxy extends BaseCustomBuilderProxy<ICustomContentOptions, CustomDialog,IModalDialogStyle> implements IBuilderProxy {
  constructor(uiContext?: UIContext) {
    super(uiContext)
    //不传不使用默认“温馨提示”
    if (this.builderOptions.title === undefined) {
      this.builderOptions.title = ''
    }
  }

  create(options: ICustomContentOptions) {
    return new CustomDialog(options);
  }

  /**
   * 自定义内容弹窗按钮【定制按钮样式（非系统按钮）】
   * @description ⚠️注意：当前不是CustomContentDialog内的非系统按钮，为当前组件高度自定义样式按钮
   * @description1 ⚠️注意：只有输入框类型buttons为空时，会默认提供“取消+确认”按钮（系统样式）
   */
  buttons(buttons: Array<CustomButtonOptions>) {
    this.builderOptions.buttons = buttons;
    return this;
  }

  /**
   * 多个按钮的容器对齐方式
   * @description 请根据Orientation设置对应值
   * @param buttonFlexAlign
   * @returns
   */
  buttonFlexAlign(buttonFlexAlign: FlexAlign) {
    this.builderOptions.buttonFlexAlign = buttonFlexAlign;
    return this;
  }

  /**
   * Orientation为VERTICAL时，垂直排列，使用HorizontalAlign;
   * Orientation为HORIZONTAL时，垂直排列，使用VerticalAlign
   * @description 请根据Orientation设置对应值
   */
  buttonAlignItems(buttonAlignItems: HorizontalAlign | VerticalAlign) {
    this.builderOptions.buttonAlignItems = buttonAlignItems;
    return this;
  }

  /**
   * 按钮排列方式
   * @default 默认 水平排列
   */
  buttonOrientation(buttonOrientation: Orientation) {
    this.builderOptions.buttonOrientation = buttonOrientation;
    return this;
  }

  /**
   * 自定义内容弹窗内padding（可选）
   * @default 为空时，系统默认{ top:24vp, bottom:24vp, right:24vp, left:24vp }
   */
  localizedContentAreaPadding(localizedContentAreaPadding: LocalizedPadding) {
    this.builderOptions.localizedContentAreaPadding = localizedContentAreaPadding;
    return this;
  }

  /**
   * 自定义内容弹窗内padding（可选）
   */
  contentAreaPadding(contentAreaPadding: Padding) {
    this.builderOptions.contentAreaPadding = contentAreaPadding;
    return this;
  }

}