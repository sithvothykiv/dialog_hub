import { IBaseDialogOptions } from './base/IBaseDialogOptions';
import { LoadingObserved } from './observe/LoadingObserved';
import { ILoadingDialogStyle } from './style/ILoadingDialogStyle';

/**
 * Loading参数
 */
export interface ILoadingOptions extends IBaseDialogOptions {
  /**
   * 观察数据，支持随时更新loading的content
   */
  observedData?: LoadingObserved
  /**
   * 样式配置
   */
  style?: ILoadingDialogStyle
  /**
   * 加载中文字（非动态变化）
   * @tip：如果需要动态变化，这里不传。改为传参ObservedData进行变化
   */
  content?: ResourceStr;
}

