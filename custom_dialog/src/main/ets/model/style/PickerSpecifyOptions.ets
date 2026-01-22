import { PickerStyle } from "./PickerStyle"

/**
 * picker 特殊配置
 */
export class PickerSpecifyOptions {
  /**
   * 设置是否可循环滚动
   * @default true
   */
  canLoop: boolean = true
  /**
   * 设置Picker样式
   */
  style: PickerStyle = new PickerStyle()
}