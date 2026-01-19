import { AlignTopRight, DialogHub, IPresetAttachImage } from "@pll/dialog_hub"
import { LengthMetrics } from "@kit.ArkUI"

/**
 * 自定义预设样式
 */
export enum DialogPresetStyle {
  /**
   * 确认按钮样式
   * 黑底、白字
   */
  confirmBtn = 'confirmBtnStyle',

  /**
   * 确认按钮 黄色渐变样式
   */
  confirmYellowLinearGradient1Btn = 'confirmYellowLinearGradient1Btn',
  /**
   * 确认按钮 黄色渐变样式2
   */
  confirmYellowLinearGradient2Btn = 'confirmYellowLinearGradient2Btn',
  /**
   * 通用标题样式
   * 纯文本标题，居中等
   */
  commonHeader = 'commonHeaderStyle',
  /**
   * 自定义样式的 弹窗内顶部关闭 挂件样式
   */
  insideTopRightYellowCloseAttach = 'insideTopRightYellowCloseAttach',
}

/**
 * 设置组件 navigation模式弹窗 全局样式
 */
export class DialogStyle {
  /**
   * 初始化全局样式
   */
  static init() {
    DialogHub.init((config) => {
      // ------------ 弹窗通用样式  ------------
      config.maxWidth = 280 //弹窗最大宽度
      config.borderRadius = 20 //弹窗 圆角
      config.maskColor = 'rgba(0, 0, 0, 0.7)' //背景遮罩颜色覆盖

      // ------------ 组件样式  ------------
      //设置文本选择器样式
      config.pickerSpecifyOptions.canLoop = false
      config.pickerSpecifyOptions.style.buttonFontColorPrimary = '#FF191F25'

      //自定义内容组件 会内置 24vp宽度，这边覆盖样式
      config.customContentPadding = {
        top: LengthMetrics.vp(20),
        bottom: LengthMetrics.vp(20),
        start: LengthMetrics.vp(20),
        end: LengthMetrics.vp(20),
      }

      config.loadingSpecifyOptions.style.padding = { left: 12, right: 12 }

      // 添加自定义预设挂件
      config.attaches = new Map([[DialogPresetStyle.insideTopRightYellowCloseAttach,
        {
          alignRules: AlignTopRight,
          image: $r('app.media.base_close_btn_yellow'),
          width: 16,
          height: 16,
          markAnchor: {
            x: 8,
            y: -8
          }
        } as IPresetAttachImage]
      ])

      // 自定义预设样式
      config.customStyles = [
        {
          customStyleId: DialogPresetStyle.confirmBtn, //设置 样式 ID
          background: Color.Black,
          borderRadius: 20,
          fontColor: Color.White,
          fontSize: 15,
          fontWeight: FontWeight.Medium,
          height: 36,
          layoutWeight: 1,
        },
        {
          customStyleId: DialogPresetStyle.confirmYellowLinearGradient1Btn, //设置 样式 ID
          linearGradient: {
            angle: 90,
            colors: [
              ['#FFA61D', 0],
              ['#FF803F', 1],
            ],
          },
          height: 36,
          width: 200,
          borderRadius: 18,
          fontColor: Color.White,
          fontSize: 15,
          fontWeight: FontWeight.Medium,
        },
        {
          customStyleId: DialogPresetStyle.commonHeader,
          fontSize: 17,
          lineHeight: 21,
          fontWeight: FontWeight.Medium,
          fontColor: '#FF191F25',
          height: 30,
          padding: { bottom: 8 }
        }
      ]
    })
  }
}