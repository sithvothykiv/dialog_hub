/**
 * 按钮配置选项类。系统样式
 */
export class ButtonOptions {
  /**
   * 按钮显示文本内容
   * @default ''
   */
  value: ResourceStr = '';
  /**
   * 按钮点击事件回调函数（可选）
   */
  action?: (index?: number) => void;
  /**
   * 按钮背景颜色（可选）
   */
  background?: ResourceColor;
  /**
   * 按钮文本颜色（可选）
   */
  fontColor?: ResourceColor;
  /**
   * 按钮样式模式（可选）
   */
  buttonStyle?: ButtonStyleMode;
  /**
   * 按钮角色类型（可选）
   * @default ButtonRole.NORMAL
   */
  role?: ButtonRole;
}