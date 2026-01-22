import { IBaseDialogOptions } from './base/IBaseDialogOptions';
import { ActionCallback } from '../utils/Constraint';
import { IBottomActionSheetDialogStyle } from './style/IBottomActionSheetDialogStyle';

/**
 * BottomSheetDialog菜单选项参数
 */
export class ActionSheetItemOptions {
  value: ResourceStr = ''; //按钮的内容。
  fontColor?: ResourceColor; //按钮的字体颜色。
  fontSize?: number | string | Resource; //按钮的文字大小，，默认16。

  // /**
  //  * 菜单点击事件回调函数（可选）
  //  */
  // action?: ActionCallback;
}

/**
 * BottomSheet弹框参数
 */
export interface IBottomSheetOptions extends IBaseDialogOptions {
  style?: IBottomActionSheetDialogStyle
  title?: ResourceStr; //弹框标题
  cancelText?: ResourceStr; //取消按钮
  sheets: Array<ActionSheetItemOptions> | Array<ResourceStr>; //BottomSheet弹出框操作区按钮。

  // actionCancel?: boolean; //点击操作按钮时，是否关闭弹窗。false表示不关闭弹窗。默认值：true。

  // themeColorMode?: ThemeColorMode; //设置深色浅色。
  // /**
  //  * 底部取消按钮是否 分离样式，默认true。否则连接
  //  */
  // isSeparateBottom?: boolean
}

export class BottomActionSheetStyle implements IBottomActionSheetDialogStyle {
  /**
   * 底部取消按钮是否 分离样式
   * @default true-分离
   */
  isSeparateBottom: boolean = true
}

export class BottomActionSheetSpecifyOptions {
  style: BottomActionSheetStyle = new BottomActionSheetStyle()
}