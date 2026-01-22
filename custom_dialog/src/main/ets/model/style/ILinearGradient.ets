/**
 * 【系统】渐变参数定义
 * @author pll
 * @create 2025-06-04 14:25
 */
export interface ILinearGradient {
 angle?: number | string;
 direction?: GradientDirection;
 colors: Array<[
  ResourceColor,
  number
 ]>;
 repeating?: boolean;
}
