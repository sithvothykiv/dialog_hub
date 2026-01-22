import { ILoadingProgressStyle } from "../ILoadingProgressOptions";
import { LoadingStyle } from "./LoadingStyle";

export class LoadingProgressStyle extends LoadingStyle implements ILoadingProgressStyle {
  /**
   * 加载进度动画和文字的颜色
   * @default Color.White
   */
  progressColor: ResourceColor = Color.White
  /**
   * 进度条样式
   * @default { strokeWidth: 5, enableSmoothEffect: true }
   */
  progressStyle: ProgressStyleOptions = { strokeWidth: 5, enableSmoothEffect: true }
  /**
   * 加载进度条中间，进度文本大小
   * @default 15vp
   */
  progressFontSize: Length = 15
  /**
   * 加载进度条的背景颜色
   * @default 'rgba(0, 0, 0, 0.4)'
   */
  progressBackgroundColor: ResourceColor = 'rgba(0, 0, 0, 0.4)';
}

export class LoadingSpecifyOptions {
  /**
   * loading、progress样式
   */
  style: LoadingProgressStyle = new LoadingProgressStyle()
  // /**
  //  * 进度条样式
  //  */
  // styleProgress: LoadingProgressStyle = new LoadingProgressStyle()
  /**
   * 加载动画的提示文字
   */
  content: ResourceStr = '';
}