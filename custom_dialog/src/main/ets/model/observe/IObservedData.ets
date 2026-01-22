/**
 * 弹窗Observed数据 基础接口定义
 */
export interface IObservedData {
  // dialogTheme: BaseDialogTheme
  dialogId?: string
  /**
   * 内部监听弹窗是否显示
   */
  _isShowing?: boolean;

  //TODO: 这边添加 尺寸变化？？
  /**
   * 尺寸变化
   */
  breakpoint?: 'xs' | 'md' | 'lg'
}