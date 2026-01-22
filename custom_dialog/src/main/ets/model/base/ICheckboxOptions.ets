import { ICheckboxStyle } from "../style/ICheckboxStyle"

export interface ICheckboxOptions {
  /**
   * 复选框右侧文本
   */
  checkTips?: string
  /**
   * 是否默认选中
   */
  isChecked?: boolean
  /**
   * 当有配置底部复选框时，点击复选框触发
   * @param isChecked
   */
  onCheckedChange?: (isChecked: boolean) => void
  /**
   * 样式
   */
  style?: ICheckboxStyle
}