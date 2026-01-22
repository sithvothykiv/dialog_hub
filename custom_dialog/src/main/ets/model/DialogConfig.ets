import { common } from '@kit.AbilityKit';
import { IDialogStyle } from './style/IDialogStyle';
import { BottomActionSheetSpecifyOptions } from './IBottomSheetOptions';
import { PickerSpecifyOptions } from './style/PickerSpecifyOptions';
import { LoadingSpecifyOptions } from './style/LoadingSpecifyOptions';
import { ToastSpecifyOptions } from './style/ToastSpecifyOptions';
import { ICustomButtonStyle } from './style/ICustomButtonStyle';
import { CustomButtonOptions } from './CustomButtonOptions';
import { ITextStyle } from './style/ITextStyle';
import { IPresetAttachImage } from './attach/PresetAttachHelper';
import { LevelMode } from '@kit.ArkUI';

/**
 * 弹窗配置（初始化默认值）
 */
export class DialogConfig implements IDialogStyle {
  //------------------------------------公共参数---promptAction.BaseDialogOptions----------------------------------------
  /**
   * 设置 UIAbilityContext（用于吐司类弹窗 需要）
   * 其他类型弹窗为 NavDestination.mode(NavDestinationMode.DIALOG) 无需设置
   */
  uiAbilityContext?: common.UIAbilityContext;
  /**
   * 点击遮障层时，是否关闭弹窗，true表示关闭弹窗。false表示不关闭弹窗。默认值：true
   */
  autoCancel: boolean = true;
  /**
   * 弹窗的对齐方式。
   */
  alignment: DialogAlignment = DialogAlignment.Default;
  /**
   * 弹窗层级模式。
   * @default 默认值：LevelMode.EMBEDDED页面级（即弹窗内跳新页面弹窗会隐藏，OVERLAY模式不隐藏）
   */
  levelMode: LevelMode = LevelMode.EMBEDDED;
  /**
   * 自定义蒙层颜色。默认值 0x33000000
   */
  maskColor: ResourceColor = '#B3000000';
  /**
   * 交互式关闭回调函数。
   */
  onWillDismiss?: Callback<DismissDialogAction>;
  /**
   * 弹窗消失时的事件回调。
   */
  onDidDisappear?: VoidCallback;
  //-----------------------------------公共参数---promptAction.BaseDialogOptions-----------------------------------------


  //---------------------------------------弹框Dialog--------------------------------------------------------------------

  /**
   * 通用分割线颜色 TODO 放入actionSheet里
   * @default 浅色模式 默认 #E8E8E8 （后续支持 深色模式切换后，默认值：#282828）
   */
  commonDividerColor: ResourceColor = $r('app.color.harmony_dialog_divider_color')
  /**
   * 弹框标题
   * @default 默认：'温馨提示'
   * @description 弹窗默认都有标题，可init时，统一设置空字符串
   */
  title: ResourceStr = '温馨提示';
  /**
   * 弹框左侧按钮。
   */
  primaryButton: ResourceStr = '取消';
  /**
   * 弹框右侧按钮。
   */
  secondaryButton: CustomButtonOptions = {
    fontColor: '#FF0A59F7',
    value: '确定',
    fontWeight: FontWeight.Medium
  };
  /**
   * 点击操作按钮时，是否关闭弹窗。false表示不关闭弹窗。默认值：true。
   */
  actionCancel: boolean = true;
  /**
   * 设置弹窗的宽度，弹窗宽度默认值：'calc(100% - 32vp)'、100%。
   */
  width: Dimension | Length = 'calc(100% - 90vp)';
  /**
   * 弹窗宽度默认最大值：360vp/400vp。
   * 仅生效：居中弹窗（如文本输入 、确认弹窗）、底部滑出菜单ActionSheet（仅分离弹窗）
   */
  maxWidth?: Length = 360;
  /**
   * 设置背板的圆角半径。可分别设置4个圆角的半径。
   */
  borderRadius: Length | BorderRadiuses = {
    topLeft: '16vp',
    topRight: '16vp',
    bottomLeft: '16vp',
    bottomRight: '16vp'
  };
  /**
   * 边框样式（可选）
   * @default 默认无边框
   */
  border?: BorderOptions
  /**
   * 弹窗背板颜色
   * @默认：Color.White
   */
  backgroundColor: ResourceColor = Color.White;
  /**
   * 弹窗背板模糊材质。默认值：无，
   */
  backgroundBlurStyle?: BlurStyle ;
  /**
   * 弹窗背板背景图片。（弹窗时设置将优先）
   * @description 注意⚠️：（仅支持自定义内容弹窗CustomDialog、文本输入TextInput、多行文本输入TextArea）
   *
   */
  backgroundImage?: ResourceStr
  /**
   * 弹窗背板背景图片铺展模式
   * @default 默认ImageSize.FILL
   */
  backgroundImageSize: ImageSize = ImageSize.FILL
  /**
   * 自定义内容弹窗内padding（可选）
   * @default 为空时，系统默认 { top:24vp, bottom:24vp, right:24vp, left:24vp }
   * @description 影响 自定义内容弹窗、TextInput弹窗、TextArea弹窗
   */
  customContentPadding?: LocalizedPadding;
  /**
   * 预设自定义按钮样式（可选）
   * 用于一次性初始化，后续弹窗可指定按钮 ID
   */
  customStyles?: (ICustomButtonStyle | ITextStyle)[]
  /**
   * 弹窗挂件（可选） 为自定义挂件设置
   * @description1 可自定义挂件，继承IPresetAttachImage接口即可
   */
  attaches?: Map<string, IPresetAttachImage>
  /**
   * 【底部菜单弹窗】 特殊配置选项（如是否分离）
   */
  bottomActionSheetSpecifyOptions: BottomActionSheetSpecifyOptions = new BottomActionSheetSpecifyOptions();
  /**
   * 【loading弹窗】 特殊配置选项
   */
  loadingSpecifyOptions: LoadingSpecifyOptions = new LoadingSpecifyOptions();
  /**
   * 【选择器弹窗】 特殊配置选项
   */
  pickerSpecifyOptions: PickerSpecifyOptions = new PickerSpecifyOptions();
  /**
   * 【吐司弹窗】 特殊配置选项
   */
  toastSpecifyOptions: ToastSpecifyOptions = new ToastSpecifyOptions();
}