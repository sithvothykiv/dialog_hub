import { AlignBottomCenter, AlignTopRight } from "../style/AlignRuleOptions";
import { PresetAttach } from "./PresetAttach";

export type AttachType = IPresetAttachImage | PresetAttach | string

/**
 * 预设挂件配置
 */
export class PresetAttachHelper {
  /**
   * 预设挂件配置
   * TODO: 后续支持其他类型
   */
  static readonly configs: Map<PresetAttach | string, IPresetAttachImage> = new Map<PresetAttach, IPresetAttachImage>([
    [
      PresetAttach.insideTopRightClose, {
      alignRules: AlignTopRight,
      image: $r('app.media.base_close_btn_light'), //后续支持 深色模式
      width: 16,
      height: 16,
      markAnchor: {
        x: 8,
        y: -8
      }
    }],
    [
      PresetAttach.outsideBottomCenterClose, {
      alignRules: AlignBottomCenter,
      image: $r('app.media.base_close_btn_circle'), //后续支持 深色模式
      width: 28,
      height: 28,
      markAnchor: {
        y: -28 - 14
      }
    }]
  ])

  static getConfig(attach: PresetAttach | string): IPresetAttachImage | undefined {
    return PresetAttachHelper.configs.get(attach)
  }

  static getConfigs(attaches: AttachType[]): IPresetAttachImage[] {
    return attaches.map((attach: AttachType) => {
      if (typeof attach === 'string') {
        return PresetAttachHelper.getConfig(attach) as IPresetAttachImage
      }

      return attach as IPresetAttachImage
    })
  }

  static isInit: boolean = false

  static addAttaches(attaches: Map<string, IPresetAttachImage>) {
    if (PresetAttachHelper.isInit) {
      return
    }

    if (!attaches) {
      return
    }
    PresetAttachHelper.isInit = true
    attaches.forEach((value, key) => {
      PresetAttachHelper.configs.set(key, value)
    })
  }
}

/**
 * 图片挂件
 * @description 可自定义挂件，继承IPresetAttachImage接口即可
 */
export interface IPresetAttachImage {
  width?: Length
  height?: Length
  image: ResourceStr
  margin?: Margin
  padding?: Padding
  markAnchor?: Position | LocalizedPosition
  alignRules?: AlignRuleOption
  // position?: Position | Edges | LocalizedEdges
}

