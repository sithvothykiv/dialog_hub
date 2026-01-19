import { common } from '@kit.AbilityKit';
import { display, window } from '@kit.ArkUI';
import { resourceManager } from '@kit.LocalizationKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { DialogHub } from '../core/DialogHub';
import { ActionSheetItemOptions } from '../model/IBottomSheetOptions';

/**
 * 系统样式、系统资源等帮助类
 */
export class SysUtil {

  /**
   * 获取提供访问应用资源的能力
   * @returns
   */
  static getResourceManager(): resourceManager.ResourceManager {
    return getContext().resourceManager;
  }


  /**
   * 获取指定资源对应的integer数值或者float数值
   * @param res
   * @returns
   */
  static getNumber(res: Resource): number {
    return SysUtil.getResourceManager().getNumber(res);
  }


  /**
   * 获取指定资源对应的字符串
   * @param res
   */
  static getString(res: Resource): string {
    return SysUtil.getResourceManager().getStringSync(res);
  }


  /**
   * 获取按钮的字符串
   * @param resource
   * @returns
   */
  static getResourceStr(resource: ResourceStr | ButtonOptions|ActionSheetItemOptions|ResourceStr | SheetInfo): string | null {
    try {
      if (typeof resource === 'string') {
        return resource;
      } else {
        return SysUtil.getString(resource as Resource);
      }
    } catch (e) {
      return null
    }
  }


  /**
   * 获取状态栏的高度，单位为px。
   * TODO 改造，此方法放入DialogHub？ 或换个方式获取getUIAbilityContext
   * @returns
   */
  static getStatusBarHeight(uiContext?: common.UIAbilityContext): number {
    try {
      if (!uiContext) {
        uiContext = DialogHub.getUIAbilityContext();
      }
      let height = uiContext.windowStage.getMainWindowSync()
        .getWindowAvoidArea(window.AvoidAreaType.TYPE_SYSTEM)
        .topRect.height;
      if (height > 0) {
        return px2vp(height);
      }
      return 32;
    } catch (err) {
      return 32;
    }
  }


  /**
   * 获取底部导航条的高度，单位为vp。
   * @returns
   */
  static getIndicatorHeight(uiContext?: common.UIAbilityContext): number {
    try {
      if (!uiContext) {
        uiContext = DialogHub.getUIAbilityContext();
      }
      let height = uiContext.windowStage.getMainWindowSync()
        .getWindowAvoidArea(window.AvoidAreaType.TYPE_NAVIGATION_INDICATOR)
        .topRect.height;
      if (height > 0) {
        return px2vp(height);
      }
      return 28;
    } catch (err) {
      return 28;
    }
  }


  /**
   * 获取设备的屏幕宽度，单位为VP。
   * @returns
   */
  static getDisplayWidth(): number {
    return px2vp(display.getDefaultDisplaySync().width);
  }


  /**
   * 是否是大屏，大于手机屏幕宽度500vp
   */
  static isLargeScreen(): boolean {
    return SysUtil.getDisplayWidth() > 500;
  }


  /**
   * 获取底部类弹框的最大宽度
   * @param maxWidth 默认360vp
   * @returns 单位vp
   */
  static getMaxWidth(maxWidth: Length = 360): number {
    if (SysUtil.isLargeScreen()) {
      let oldWidth = 360;
      try {
        if (typeof maxWidth === 'number') { //number
          oldWidth = maxWidth;
        } else if (typeof maxWidth === 'string') { //string
          oldWidth = SysUtil.getVpByStr(maxWidth);
        } else {
          try { //number资源
            oldWidth = SysUtil.getNumber(maxWidth);
          } catch (e) { //string资源
            let strWidth = SysUtil.getString(maxWidth);
            oldWidth = SysUtil.getVpByStr(strWidth);
          }
        }
      } catch (e) {
        // let error = e as BusinessError;
        // LogUtil.debug(`getMaxWidth-Error ~ code: ${error.code} -·- message: ${error.message}`);
      }
      const width = SysUtil.getDisplayWidth();
      if (width < oldWidth + 40) { //当宽度大于屏幕宽度，默认为宽度。
        return width;
      }
      return oldWidth + 40;
    } else { //小屏幕直接获取屏幕宽度。
      return SysUtil.getDisplayWidth();
    }
  }


  /**
   * 获取vp数据
   * @param str
   * @returns
   */
  static getVpByStr(str: string): number {
    if (str.toLowerCase().endsWith('vp')) {
      str = str.replaceAll('vp', '');
      return parseInt(str);
    } else if (str.toLowerCase().endsWith('px')) {
      str = str.replaceAll('px', '');
      return px2vp(parseInt(str));
    } else if (str.toLowerCase().endsWith('lpx')) {
      str = str.replaceAll('lpx', '');
      return lpx2px(px2vp(parseInt(str)));
    } else if (str.toLowerCase().endsWith('fp')) {
      str = str.replaceAll('fp', '');
      return fp2px(px2vp(parseInt(str)));
    } else {
      return parseInt(str);
    }
  }


  /**
   * 将DialogAlignment值转化为Alignment值
   */
  static getAlignment(dialogAlignment: DialogAlignment): Alignment | undefined {
    switch (dialogAlignment) {
      case DialogAlignment.Top:
        return Alignment.Top;
      case DialogAlignment.Center:
        return Alignment.Center;
      case DialogAlignment.Bottom:
        return Alignment.Bottom;
      case DialogAlignment.TopStart:
        return Alignment.TopStart;
      case DialogAlignment.TopEnd:
        return Alignment.TopEnd;
      case DialogAlignment.CenterStart:
        return Alignment.Start;
      case DialogAlignment.CenterEnd:
        return Alignment.End;
      case DialogAlignment.BottomStart:
        return Alignment.BottomStart;
      case DialogAlignment.BottomEnd:
        return Alignment.BottomEnd;
      case DialogAlignment.Default:
        return undefined;
    }
    return undefined;
  }


}
