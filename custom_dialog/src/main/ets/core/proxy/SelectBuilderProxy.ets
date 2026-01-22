import { ButtonOptions } from "../../model/system/ButtonOptions";
import { ISelectDialogOptions } from "../../model/system/ISelectDialogOptions";
import { SelectDialog } from "../dialog/SelectDialog";
import { BaseModalBuilderProxy } from "./BaseModalBuilderProxy";

/**
 * 【系统】单选弹窗代理
 */
export class SelectBuilderProxy extends BaseModalBuilderProxy<ISelectDialogOptions, SelectDialog> {
  constructor(title: ResourceStr, confirm: ButtonOptions, radioContent: Array<SheetInfo>, uiContext?: UIContext) {
    super(uiContext)
    this.builderOptions.title = title;
    this.builderOptions.confirm = confirm;
    this.builderOptions.radioContent = radioContent;
  }

  create(options: ISelectDialogOptions) {
    return new SelectDialog(options);
  }

  /**
   * 弹窗内容
   * @param content
   * @returns
   */
  content(content: ResourceStr) {
    this.builderOptions.content = content
    return this;
  }

  /**
   * 默认选中索引
   * @param selectedIndex
   * @returns
   */
  selectedIndex(selectedIndex: number) {
    this.builderOptions.selectedIndex = selectedIndex
    return this;
  }

  /**
   * 确认按钮
   * @param confirm
   * @returns
   */
  confirm(confirm: ButtonOptions) {
    this.builderOptions.confirm = confirm
    return this;
  }

  /**
   * Radio集合
   * @param radioContent
   * @returns
   */
  radioContent(radioContent: Array<SheetInfo>) {
    this.builderOptions.radioContent = radioContent
    return this;
  }
}