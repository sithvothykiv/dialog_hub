import { LengthMetrics, promptAction, Router } from "@kit.ArkUI"
import {
  DialogHub,
  LoadingObserved,
  LoadingProgressObserved,
  DateType,
  DialogAction,
  Orientation,
  IGuideTarget,
  PresetAttach,
  IGuideContentParams,
  IObservedData,
  InputObserved,
  CloseReason,
} from "@pll/dialog_hub"
import { AreaHelper } from "./area/AreaHelper"
import { CustomContentDemoContentBuilder } from "./demos/customContent/CustomContentBuilder"
import { GuideDemoContentBuilder, GuideImageDemoContentBuilder,
  HistoryContentBuilder } from "./demos/guide/GuideBuilder"
import { DialogPresetStyle } from "../dialog/DialogStyle"

interface IDialogDemo {
  id?: string
  title: string
  icon?: Resource
  showAction: () => void
}

@ObservedV2
export class ObservedV2Data implements IObservedData {
  dialogId?: string | undefined
  flag: number = 0
}

@Entry
@ComponentV2
struct Index {
  build() {
    Column() {
      Text('弹窗demo')
        .fontSize(20)
        .fontWeight(FontWeight.Medium)
        .height(30)
        .margin({ bottom: 5 })
      Text(`Input观察：${(this.observeData as InputObserved)?.text}`)
        .fontSize(15)
        .height(20)
        .fontColor(Color.Orange)
        .margin({ bottom: 10 })
      Scroll() {
        GridRow({ columns: 2 }) {
          ForEach(this.dialogs, (item: IDialogDemo, index) => {
            GridCol() {
              Column({ space: 10 }) {
                Image(item.icon || $r('sys.media.ohos_ic_public_email'))
                  .width(35)
                  .height(35)
                  .draggable(false)
                Text(item.title)
                  .fontColor(Color.Black)
                  .textAlign(TextAlign.Center)
              }
              .width('100%')
              .aspectRatio(1)
              .justifyContent(FlexAlign.Center)
              .alignItems(HorizontalAlign.Center)
              .padding(10)
              .borderRadius(10)
              .margin(5)
              .linearGradient({
                angle: 235,
                colors: [['#2a005cf3', 0.0], ['#2a005cf3', 0.5], ['#F6F6F6', 1.0]]
              })
              .id(item.id)
            }
            .hoverEffect(HoverEffect.Highlight)
            .onClick(() => {
              item.showAction?.()
            })
          })

          GridCol({ span: 2 }) {
            Text('- 到底了 -')
              .width('100%')
              .margin({ bottom: 35, top: 25 })
              .textAlign(TextAlign.Center)
              .fontColor('#CCC')
          }
        }
      }
      .width('100%')
      .layoutWeight(1)
      .edgeEffect(EdgeEffect.Spring)
      .friction(0.6)

    }
    .padding({ top: 50 })
    .constraintSize({ minHeight: '100%' })
    .width('100%')
    .backgroundColor('#fff')
    .onClick(()=>{
      console.log('clickkkkkk')
      DialogHub.closeDialog('guide1')
    })
  }

  //自定义文本
  @Builder
  customTextBuilder(content: string) {
    Column() {
      Text(content)
        .fontSize(16)
        .padding(5)
        .textShadow({
          color: Color.Brown,
          type: ShadowType.COLOR,
          radius: 3,
          offsetX: 4,
          offsetY: 4,
          fill: false
        })
    }.padding({ top: 30, bottom: 30 })
    .onClick(() => {
      DialogHub.closeDialog()
      this.toast('点击了自定义文本')
    })
  }

  //引导
  @Builder
  customGuideBuilder(targetPositionOptions: IGuideTarget | undefined) {
    Column() {
      Text(`⬆️这是引导功能\n（点击我也能关闭）\n pisition-w:${targetPositionOptions?.targetAreaWidth}`)
        .fontSize(16)
        .padding(5)
    }
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
    .height(120)
    .width(220)
    .borderRadius(20)
    .backgroundColor(Color.White)
    .onClick(() => {
      console.debug('点击自定义内容（关闭）')
      DialogHub.closeDialog()
    })
  }

  @Builder
  customContent1111Builder(isGrow: boolean = false) {
    Column() {
      Text('1. 自定义内容\n2. 自定义预设挂件（黄色关闭，覆盖内置挂件）\n3. 自定义按钮\n4.点击按钮跳新页面')
        .textAlign(TextAlign.Start)
        .fontSize(14)
        .fontColor('#8F191F25')
        .margin({ bottom: '13vp' })
    }
    .alignItems(HorizontalAlign.Start)
    .width('100%')
    .layoutWeight(isGrow ? 1 : undefined)
    .margin({ bottom: '16vp', top: '12vp' })
    .padding({ left: '16vp', right: '16vp' })
  }

  @Builder
  customContentDemo1Builder(isGrow: boolean = false) {
    Column() {
      Text('自定义内容,支持点击弹窗跳新页面（不关闭弹窗、不覆盖新页面）')
        .textAlign(TextAlign.Center)
        .fontSize(14)
        .fontColor('#8F191F25')
        .margin({ bottom: '13vp' })

      Image($r('sys.media.textformat_size_square_fill')).width('130vp').height('130vp')
      TextArea({
        placeholder: '试试软键盘消除安全区域，Build设置',
      })
        .backgroundColor('#F6F6F6')
        .borderRadius(10)
        .placeholderFont({ size: 13 })
        .fontSize(13)
        .lineHeight(18)
        .padding(0)
        .maxLength(200)
        .width('100%')
        .height(150)
    }
    .width('100%')
    .layoutWeight(isGrow ? 1 : undefined)
    .margin({ bottom: '16vp', top: '12vp' })
    .padding({ left: '16vp', right: '16vp' })
  }

  @Builder
  customContentDemoBuilder() {
    Column() {
      Text('右上有内置关闭挂件')
        .textAlign(TextAlign.Center)
        .fontSize(14)
        .fontColor('#8F191F25')
        .margin({ bottom: '13vp' })

      Image($r('sys.media.textformat_size_square_fill')).width('130vp').height('130vp')

      Text('底部有预设关闭挂件')
        .textAlign(TextAlign.Center)
        .fontColor('#8F191F25')
        .margin({ top: '13vp' })
    }
    .width('100%')
    .margin({ bottom: '16vp', top: '12vp' })
  }

  @Local observeData?: IObservedData
  private fruits1: string[] = ['pineapple1', 'pineapple2', 'pineapple3', 'pineapple4']
  private fruits2: string[] = ['banana1', 'banana2', 'banana3', 'banana4']
  private composeArray: string[][] = [this.fruits1, this.fruits2,]

  private toast(msg: string) {
    promptAction.showToast({
      message: msg
    })
  }

  private dialogs: IDialogDemo[] = [
    {
      title: '【Guide】新功能引导',
      id: 'guideComponent',
      icon: $r('sys.media.person_shield'),
      showAction: () => {
        // this.toast('guideComponent')

        DialogHub.getGuide()
          .dialogId('guide1')

          .onWillDismiss((action)=>{
            this.toast('onWillDismiss，reason:' + action.reason.toString())
          })
          .target({
            id: 'guideComponent', //指定ID 能自动识别区域高亮
          }, 10)
          .customContent({
            // 方式1、使用全局WrappedBuilder（推荐）
            contentBuilder: GuideDemoContentBuilder.getBuilder() as WrappedBuilder<[IGuideContentParams]>,
            // 方式2、使用内置自定义组件方式（须消除内置样式，builder非全局；好处是无需构造WrappedBuilder）
            // contentBuilder: {
            //   localizedContentAreaPadding: {
            //     //⚠️注意：内置样式 - 自定义内容组件会自带内边距24vp，这边须覆盖系统预设样式
            //     top: LengthMetrics.vp(20),
            //     bottom: LengthMetrics.vp(0),
            //     start: LengthMetrics.vp(20),
            //     end: LengthMetrics.vp(0),
            //   },
            //   contentBuilder: () => {
            //     this.customGuideBuilder(guide.getOptions().targetPositionOptions as IGuideTarget) // 获取高亮区域信息
            //   }
            // },
          })
          .onAction(() => {
            this.toast('点击了引导区域')
          })
          .build()
          .show()
      }
    },
    {
      title: '【Guide】无组件ID\n自定义定位',
      id: 'guideComponent1',
      icon: $r('sys.media.person_shield'),
      showAction: () => {

        DialogHub.getGuide()
          /*
          .target({
            id: 'guideComponent1',
          }, 10)
          */
          .customContent({
            contentBuilder: HistoryContentBuilder.getBuilder() as WrappedBuilder<[IGuideContentParams]>,
          })
          .onAction(() => {
            this.toast('onAction')
          })
          .build()
          .show()


        /*
        DialogHub.getGuide()
          .customContent({
            contentBuilder: GuideImageDemoContentBuilder.getBuilder() as WrappedBuilder<[object]>,
          })
          .build()
          .show()*/
      }
    },
    {
      title: '【CustomContent】WrappedBuilder',
      icon: $r('sys.media.ohos_ic_public_text'),
      showAction: () => {
        DialogHub.getCustom()
          .customContent(CustomContentDemoContentBuilder.getBuilder() as WrappedBuilder<[object]>)
          .style({
            borderRadius: 20,
            customHeader: {
              customStyleId: 'commonTitleStyle'
            }
          })
          .build()
          .show()
      }
    },
    {
      title: '【CustomContent】当前页Builder',
      icon: $r('sys.media.ohos_ic_public_text'),
      showAction: () => {
        DialogHub.getCustom()
          .autoCancel(false)
          .customContent(() => {
            this.customTextBuilder("我是一个自定义文本内的弹框！\n\n  点击我关闭")
          })
          .build()
          .show()
      }
    },
    {
      title: '【CustomContent】自定义内容&按钮&挂件',
      icon: $r('sys.media.ohos_ic_public_text'),
      showAction: () => {
        DialogHub.getCustom()
          .dialogId('custom1111')
          .onWillDismiss((action) => {
            this.toast('使用onWillDismiss拦截关闭，reason:' + action.reason.toString())
          })
          .customContent(() => {
            this.customContent1111Builder()
          })
          .style({
            borderRadius: 20,
            customHeader: {
              customStyleId: 'commonTitleStyle'
            },
            padding: 20,
          })
          .title('自定义')
          .attaches([DialogPresetStyle.insideTopRightYellowCloseAttach], (i) => {
            DialogHub.closeDialog('custom1111')
          })
          .buttons([
            {
              customStyleId: "confirmBtnStyle",
              fontColor: Color.White,
              value: '跳转新页面',
              action: () => {
                new Router().pushUrl({
                  url: 'pages/Page1',
                })
              },
              width: 200
            }
          ])
          .build()
          .show()
      }
    },
    {
      title: '【CustomContent】自定义内容-底部滑出',
      icon: $r('sys.media.ohos_ic_public_text'),
      showAction: () => {
        DialogHub.getCustom()
          .alignment(DialogAlignment.Bottom)
          .customContent(() => {
            this.customContentDemo1Builder()
          })
          // .attaches([PresetAttach.insideTopRightClose], (i) => { //可设置挂件
          //   this.toast(`点击了第${i}个挂件`)
          // })
          .style({
            borderRadius: { topLeft: 20, topRight: 20 },
            width: '100%',
            padding: 0
          })
          .buttons([
            {
              fontColor: '#FF191F25',
              fontSize: 17,
              value: '取消',
            },
            {
              fontColor: '#50AB00',
              fontSize: 17,
              value: '确认',
            }
          ])
          .onAction((index: number) => {
            this.toast(`点击了第${index}个按钮`)
          })
          .build({
            keyboardAvoidDistance: LengthMetrics.vp(0)// 消除软键盘把弹窗顶起中间的空白区域
          })
          .show()
      }
    },
    {
      title: '【CustomContent】自定义内容-右侧滑出',
      icon: $r('sys.media.ohos_ic_public_text'),
      showAction: () => {
        DialogHub.getCustom()
          .alignment(DialogAlignment.CenterEnd)
          .customContent(() => {
            this.customContentDemo1Builder(true)
          })
          .style({
            borderRadius: { topLeft: 20, bottomLeft: 20 },
            height: '100%',
            width: '300lpx', //注意⚠️：已在main_pages.json设置基准 designWidth:375
            padding: {
              top: 50,
              bottom: 20,
              right: 20,
              left: 20
            },
          })
          .buttons([
            {
              fontColor: '#FF191F25',
              fontSize: 17,
              value: '取消',
            },
            {
              fontColor: '#50AB00',
              fontSize: 17,
              value: '确认',
            }
          ])
          .onAction((index: number) => {
            this.toast(`点击了第${index}个按钮`)
          })
          .build()
          .show()
      }
    },
    {
      title: '【attach挂件】\n预设挂件\n(内部、外部关闭挂件)',
      icon: $r('sys.media.ohos_ic_public_share'),
      showAction: () => {
        DialogHub.getCustom()
          .autoCancel(false)
          .title('支持弹窗预设挂件')
          .customContent(() => {
            this.customContentDemoBuilder()
          })
          .attaches([PresetAttach.outsideBottomCenterClose, PresetAttach.insideTopRightClose], (i) => {
            this.toast(`点击了第${i}个挂件`)
          })
          .build()
          .show()
      }
    },
    {
      title: '【attach挂件】弹窗背景图',
      icon: $r('sys.media.ohos_ic_public_share'),
      showAction: () => {
        DialogHub.getCustom()
          .style({
            width: 280,
            height: 310,
            padding: { top: 100 },
            customHeader: {
              fontColor: Color.Orange,
              margin: { bottom: 100 },
            }
          })
          .autoCancel(false)
          .title('支持弹窗背景')
          .buttons([{
            customStyleId: "confirmYellowLinearGradient1Btn",
            value: '领取奖品'
          }])
          .backgroundImage($r("app.media.dialog_bg"))
          .attaches([PresetAttach.outsideBottomCenterClose], (i) => {
            this.toast(`点击了第${i}个挂件`)
          })
          .build()
          .show()
      }
    },
    {
      title: '【ActionSheet】动作面板',
      showAction: () => {
        DialogHub.getActionSheet(["相机", "相册", "文件管理器"])
          .isSeparateBottom(true)
          .onAction((index) => {
            this.toast(`点击了第${index}个按钮`)
          })
          .build()
          .show()
      }
    },
    {
      title: '【ActionSheet】动作面板（连接）',
      showAction: () => {
        DialogHub.getActionSheet(["拍照", "从相册选择照片", "文件管理器"])
          .isSeparateBottom(false)
          .isFullWidth(true)
          .style({
            cancelFontColor: '#191F25',
            cancelFontWeight: FontWeight.Regular
          })
          .onAction((index) => {
            this.toast(`点击了第${index}个按钮`)
          })
          .onDidDisappear((reason) => {
            if (reason === CloseReason.ACTION) {
              console.log('点击action')
            } else {
              console.log('点击取消、遮罩等')
            }
          })
          .build()
          .show()
      }
    },
    {
      title: '【ActionSheet】选项自定义（点击选项不自动关闭）',
      showAction: () => {
        DialogHub.getActionSheet([{
          value: "文本操作选项一",
          fontColor: Color.Red,
          fontSize: 18
        }, {
          value: "文本操作选项二（点击关闭）",
          fontColor: Color.Blue,
          fontSize: 18
        }, {
          value: "文本操作选项三",
          fontColor: Color.Brown,
          fontSize: 18
        }, {
          value: "文本操作选项4",
          fontColor: Color.Green,
          fontSize: 18
        }])
          .actionCancel(false)
          .title('请选择操作方式')
          .isSeparateBottom(false)
          .onAction((index) => {
            this.toast(`点击了第${index}个按钮`)

            if (index === 1) {
              DialogHub.closeDialog()
            }
          })
          .build()
          .show()
      }
    },
    {
      title: '【Input】文本输入&observe',
      showAction: () => {
        const inputObservedData = new InputObserved()
        this.observeData = inputObservedData //绑定到页面Local
        DialogHub.getTextInput()
          .observedData(inputObservedData)
          .placeholder('默认placeholder')
          .onAction((action: number, dialogId: string, value: string) => {
            this.toast(`输入：${value}`)
          })
          .buttons(["取消 1", { value: '确定 2', fontColor: Color.Red }])
          .build()
          .show()
      }
    },
    {
      title: '【Input】InputArea输入',
      showAction: () => {
        DialogHub.getTextArea()
          .title('InputArea标题')
          .placeholder('默认文本Area')
          .onAction((action: number, dialogId: string, value: string) => {
            this.toast(`输入：${value}`)
          })
          .build()
          .show()
      }
    },
    {
      title: '【Picker】日期选择',
      showAction: () => {
        DialogHub.getDatePicker()
          .style({
            pickerPadding: 20
          })
          .dateType(DateType.YmdHms)
          .onAction((action: number, dialogId: string, date: Date) => {
            this.toast(`点击${date.toDateString()}`)
          })
          .build()
          .show()
      }
    },
    {
      title: '【Picker】文本单选',
      showAction: () => {
        DialogHub.getTextPicker()
          .range(['乒乓球', '鸿蒙手机', 'ArkTS', 'Mate70Pro', '三折叠手机',])
          .style({
            pickerPadding: 20
          })
          .buttons({
            value: '取消',
            fontColor: '#FF191F25',
            fontSize: 17,
          }, {
            value: "确定",
            fontColor: '#50AB00',
            fontSize: 17,
          })
          .canLoop(true)
          .onAction((action: number, dialogId: string, value: string | string[]) => {
            if (action == DialogAction.SURE) {
              this.toast(`点击${value as string}`)
            }
          })
          .build()
          .show()
      }
    },
    {
      title: '【Picker】多选-省市区\n（包含复选框）',
      showAction: () => {
        let areas = AreaHelper.getAreaSync();
        DialogHub.getTextPicker()
          .range(areas)
          .style({
            pickerMargin: {
              // 前后间距
              top: 20,
              bottom: 20
            },
          })
          .title('请选择省市区')
          .check({
            isChecked: true,
            checkTips: '是否包邮',
            onCheckedChange: (checked: boolean) => {
              this.toast(`勾选：${checked}`
              )
            },
            // style: {
            //   fontColor: Color.Orange,
            //   // selectedColor: Color.Green,
            //   shape: CheckBoxShape.ROUNDED_SQUARE,
            //   size: 30
            // }
          })
          .onAction((action: number, dialogId: string, value: string | string[], checked?: boolean) => {
            if (action == DialogAction.SURE) {
              this.toast(`点击${value as string}-checked:${checked}`)
            }
          })
          .build()
          .show()
      }
    },
    {
      title: '【Picker】自定义已选中样式',
      showAction: () => {
        DialogHub.getTextPicker()
          .range(['乒乓球', '鸿蒙手机', 'ArkTS', 'Mate70Pro', '三折叠手机',])
          .style({
            backgroundColor: '#FFFFFF',
            selectedFixTextStyle: {
              color: '#50AB00',
              marginText: 50, //与右侧选项间距，以最长选项为准
            },
            selectedStyle: {
              backgroundColor: '#3350ab00'
            },
            divider: {
              color: Color.Orange//$r('app.color.border_line2')
            },
            textStyle: {
              color: '#191F25',
              fontSize: 15
            },
            selectedTextStyle: {
              color: '#191F25',
              fontSize: 15
            },
            disappearTextStyle: {
              color: '#47191F25',
              fontSize: 15
            },
            borderRadius: 12
          })
          .buttons({
            value: '取消',
            fontColor: '#FF191F25',
            fontSize: 17,
          }, {
            value: "确定",
            fontColor: '#50AB00',
            fontSize: 17,
          })
          .selectedLeftText('设备')//固定左侧标题
          // .selectedRightText('- 设备右')//可把固定放于右侧
          .canLoop(true)
          .onAction((action: number, dialogId: string, value: string | string[]) => {
            if (action == DialogAction.SURE) {
              this.toast(`点击${value as string}`)
            }
          })
          .build()
          .show()
      }
    },
    {
      title: '【Picker】多列固定标题',
      showAction: () => {
        DialogHub.getTextPicker()
          .range(this.composeArray)
          .style({
            selectedFixTextStyle: {
              marginText: 5
            },
          })
          .buttons({
            value: '取消',
            fontColor: '#FF191F25',
            fontSize: 17,
          }, {
            value: "确定",
            fontColor: '#50AB00',
            fontSize: 17,
          })
          .selectedLeftText('苹果：')
          .selectedRightText('橘子：')
          .canLoop(true)
          .onAction((action: number, dialogId: string, value: string | string[]) => {
            if (action == DialogAction.SURE) {
              this.toast(`点击${value as string}`)
            }
          })
          .build()
          .show()
      }
    },
    {
      title: '【Image】图片弹窗',
      icon: $r('sys.media.ohos_ic_normal_white_grid_image'),
      showAction: () => {
        // DialogHub.getImage($r('sys.media.ohos_ic_normal_white_grid_image')) //本地图片
        DialogHub.getImage('https://educate-res.babybus.com/Educate/PepInfoPic/20240625/ced477ad3c944cf981e32e04bdafba1f.gif')//网络图片
          .onAction(() => {
            this.toast('点击图片')
          })// .isShowClose(false)//默认显示关闭按钮，可隐藏
          .build()
          .show()
      }
    },
    {
      title: '【Loading】自动关闭',
      icon: $r('sys.media.figure_running'),
      showAction: () => {
        //指定弹窗ID 关闭弹窗
        const customId = 'closeLoadingDemo'
        DialogHub.getLoading()
          .dialogId(customId)
          .content('2s后关闭')
          .build()
          .show()

        setTimeout(() => {
          DialogHub.closeDialog(customId)
          // DialogHub.closeDialog()
        }, 2000)
      }
    },
    {
      title: '【Loading】静态方法调用',
      icon: $r('sys.media.figure_running'),
      showAction: () => {
        DialogHub.showLoading('静态2s关闭', 'staticLoading') // 方式 1
        //DialogHub.showLoading({ content: '静态2s关闭', dialogId:'xxx' }) // 方式 2
        setTimeout(() => {
          DialogHub.closeDialog('staticLoading') //⚠️注意：同时多个弹窗，建议带上弹窗ID。否则，将互相影响
        }, 2000)
      }
    },
    {
      title: '【Loading】内容更新\n(自定义样式)',
      icon: $r('sys.media.figure_running'),
      showAction: () => {
        const observedData = new LoadingObserved()
        observedData.content = '初始文本'
        DialogHub.getLoading()
          .dialogId('changeContent')
          .style({
            backgroundColor: '#CCC',
            textMarginTop: 20,
            padding: {
              left: 15,
              right: 15,
              top: 15,
            }
          })
          .observedData(observedData)
          .build()
          .show()

        setTimeout(() => {
          observedData.content = '变化后文本'
          setTimeout(() => {
            DialogHub.closeDialog('changeContent')
          }, 1000)
        }, 2000)
      }
    },
    {
      title: '【Loading】进度更新',
      icon: $r('sys.media.figure_running'),
      showAction: () => {
        const progress = new LoadingProgressObserved()
        progress.progress = 2

        DialogHub.getLoadingProgress()
          .dialogId('downloading')
          .observedData(progress)
          .content('下载中...')
          .style({
            progressFontSize: 14,
            // progressColor: Color.Orange,
            // progressStyle: {
            //   enableSmoothEffect: false,
            //   // strokeWidth: 15
            // }
          })
          .build()
          .show()

        //延迟更新进度
        setTimeout(() => {
          progress.progress = 50
          setTimeout(() => {
            progress.progress = 100
            progress.content = '下载完成！'

            setTimeout(() => {
              DialogHub.closeDialog('downloading')
            }, 1000)
          }, 1000)
        }, 1000)
      }
    },
    {
      title: '【Toast】吐司+ 下侧图标',
      icon: $r('sys.media.textformat_size_square_fill'),
      showAction: () => {
        DialogHub.getToastIcon()
          .icon($r('sys.media.figure_running'))
          .message('吐司内容')
          .build()
          .show()
      }
    },
    {
      title: '【Toast】吐司+ 右侧图标',
      icon: $r('sys.media.textformat_size_square_fill'),
      showAction: () => {
        DialogHub.getToastIcon()
          .icon($r('sys.media.figure_running'))
          .message('吐司内容')
          .orientation(Orientation.HORIZONTAL)
          .build()
          .show()
      }
    },
    {
      title: '【系统-Toast】吐司',
      icon: $r('sys.media.textformat_size_square_fill'),
      showAction: () => {
        // 方式 1 默认样式
        DialogHub.showToast('吐司内容')
      }
    },
    {
      title: '【系统-Toast】定制样式',
      icon: $r('sys.media.textformat_size_square_fill'),
      showAction: () => {
        // 方式 2
        DialogHub.getToast('吐司内容1')
          .build({
            backgroundColor: '#CCC',
            duration: 2000,
          })
          .show()
      }
    },
    {
      title: '【系统】Confirm确认弹窗',
      icon: $r('sys.media.ohos_ic_public_more'),
      showAction: () => {
        DialogHub.getConfirm()
          .autoCancel(false)
          .alignment(DialogAlignment.Bottom)
          .buttons({
            value: '允许',
            action: () => {
              this.toast('允许')
            },
          }, {
            value: '禁止',
            role: ButtonRole.ERROR,
            action: () => {
              this.toast('操作成功')
            }
          })
          .check(true, (checked: boolean) => {
            this.toast('勾选：' + checked)
          }, '禁止后不再提示')
          .title('【系统】Confirm确认弹窗')
          .content('是否要禁用这个选项?')
          .build({
            markAnchor: { y: 30 }, // 弹窗底部弹出，设置底部安全区域偏移
          })
          .show()
      }
    },
    {
      title: '【系统】TipsDialog',
      icon: $r('sys.media.ohos_ic_public_more'),
      showAction: () => {
        DialogHub.getTips()
          .title('【系统】tips弹窗')
          .content('想要卸载这个APP嘛?')
          .imageRes($r('sys.media.thermometer_fill'))
          .buttons(
            {
              value: '取消',
              action: () => {
                this.toast('取消')
              },
            },
            {
              value: '确定',
              role: ButtonRole.ERROR,
              action: () => {
                this.toast('确定')
              },
            })
          .build()
          .show()
      }
    },
    {
      title: '【系统】SelectDialog',
      icon: $r('sys.media.ohos_ic_public_more'),
      showAction: () => {
        DialogHub.getSelect('【系统】单选弹窗',
          {
            value: '确定',
            action: () => {
              DialogHub.closeDialog()
            }
          },
          [
            {
              title: '选项 1',
              icon: $r('sys.media.ohos_ic_public_edit'),
              action: () => {
                this.toast('选项 1')
              }
            },
            {
              title: '选项 2',
              action: () => {
                this.toast('选项 2')
              }
            },
            {
              title: '选项 3',
              action: () => {
                this.toast('选项 3')
              }
            },
          ])
          .content('【系统】单选弹窗')
          .selectedIndex(1)
          .themeColorMode(ThemeColorMode.DARK)//仅系统弹窗支持设置
          .build()
          .show()
      }
    },
    {
      title: '【完全自定义】使用builder可配置完整参数',
      icon: $r('sys.media.ohos_ic_public_more'),
      showAction: () => {
        DialogHub.getCustom()
          .build({
            style: {
              backgroundColor: Color.Yellow,
            },
            primaryTitle: '完全自定义options',
            secondaryTitle: '通过完整参数可自由定制任意弹窗\n可自行封装',
          })
          .show()
      }
    },
  ]
}