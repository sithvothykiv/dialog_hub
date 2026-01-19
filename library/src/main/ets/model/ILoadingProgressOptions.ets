import { ILoadingOptions } from './ILoadingOptions';
import { LoadingProgressObserved } from './observe/LoadingProgressObserved';
import { ILoadingDialogStyle } from './style/ILoadingDialogStyle';

export interface ILoadingProgressStyle extends ILoadingDialogStyle {
  /**
   * 加载进度条中间，进度文本大小
   * @default 15vp
   */
  progressFontSize?: Length;

  /**
   * 加载进度动画和文字的颜色
   * @default Color.White
   */
  progressColor?: ResourceColor;

  /**
   * 加载进度条的背景颜色
   * @default 'rgba(0, 0, 0, 0.4)'
   */
  progressBackgroundColor?: ResourceColor;

  /**
   * 进度条样式
   * @default { strokeWidth: 5, enableSmoothEffect: true }
   */
  progressStyle?: ProgressStyleOptions
}

export interface ILoadingProgressOptions extends ILoadingOptions {
  observedData: LoadingProgressObserved
  /**
   * 样式配置
   */
  style?: ILoadingProgressStyle
  /**
   * 初始进度
   * @default 默认 0
   */
  progress?: number
}


