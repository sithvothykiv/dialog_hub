import { IDateTimePickerOptions } from '../model/IDateTimePickerOptions';
import { DateHelper } from '../utils/DateHelper';
import { SysUtil } from '../utils/SysUtil';
import { DateType, DialogAction } from '../utils/Constraint';
import { DialogHeaderBuilder } from './partView/DialogHeaderBuilder';
import { DialogHub } from '../core/DialogHub';
import { CustomButtonOptions } from '../model/CustomButtonOptions';

/**
 * DatePickerDialog组件
 */
@Preview
@ComponentV2
export struct DatePickerDialogView {
  @Require @Param options: IDateTimePickerOptions;
  // @Local isClose: boolean = false
  @Local dateType: DateType = DateType.YmdHm; //选择的日期类型
  @Local startDate: Date = new Date("1900-01-01 00:00:00"); //开始日期（1900-01-01 00:00:00）
  @Local endDate: Date = new Date("2199-12-31 23:59:59"); //结束日期（2199-12-31 23:59:59）
  @Local selectDate: Date = new Date(); // 选中日期
  @Local containYear: boolean = true; //是否包含年
  @Local containMonth: boolean = true; //是否包含月
  @Local containDay: boolean = true; //是否包含日
  @Local containHour: boolean = true; //是否包含时
  @Local containMinute: boolean = true; //是否包含秒
  @Local containSecond: boolean = true; //是否包含年
  @Local year: string = ""; //选中日期的年
  @Local month: string = ""; //选中日期的月
  @Local day: string = ""; //选中日期的日
  @Local hour: string = ""; //选中日期的时
  @Local minute: string = ""; //选中日期的分
  @Local second: string = ""; //选中日期的秒
  @Local years: string[] = []; //年的可选范围
  @Local months: string[] = []; //月的可选范围
  @Local days: string[] = []; //日的可选范围
  @Local hours: string[] = []; //时的可选范围
  @Local minutes: string[] = []; //分的可选范围
  @Local seconds: string[] = []; //秒的可选范围
  @Local indicatorHeight: number = 0; //底部导航条的高度

  aboutToAppear(): void {
    this.initPickerData();

    this.indicatorHeight = SysUtil.getIndicatorHeight();
  }

  aboutToDisappear(): void {
  }

  /**
   * 初始化选择器参数
   */
  initPickerData() {
    this.dateType = this.options.dateType;
    this.selectDate = this.options.selected ?? new Date();
    this.startDate = this.options.start ?? new Date('1900-01-01 00:00:00');
    this.endDate = this.options.end ?? new Date('2199-12-31 23:59:59');
    if (this.startDate.getTime() > this.endDate.getTime()) {
      throw new Error('end 必须是 start 之后的日期！');
    }
    if (this.startDate.getTime() > this.selectDate.getTime()) {
      this.selectDate = this.startDate; //选中日期小于开始日期时，选中日期为开始日期。
    }
    if (this.endDate.getTime() < this.selectDate.getTime()) {
      this.selectDate = this.endDate; //选中日期大于结束日期时，选中日期为结束日期。
    }
    this.containYear = DateHelper.hasYear(this.dateType);
    this.containMonth = DateHelper.hasMonth(this.dateType);
    this.containDay = DateHelper.hasDay(this.dateType);
    this.containHour = DateHelper.hasHour(this.dateType);
    this.containMinute = DateHelper.hasMinute(this.dateType);
    this.containSecond = DateHelper.hasSecond(this.dateType);
    this.years = DateHelper.getRanges(this.containYear, 1, this.startDate, this.endDate, this.selectDate);
    this.months = DateHelper.getRanges(this.containMonth, 2, this.startDate, this.endDate, this.selectDate);
    this.days = DateHelper.getRanges(this.containDay, 3, this.startDate, this.endDate, this.selectDate);
    this.hours = DateHelper.getRanges(this.containHour, 4, this.startDate, this.endDate, this.selectDate);
    this.minutes = DateHelper.getRanges(this.containMinute, 5, this.startDate, this.endDate, this.selectDate);
    this.seconds = DateHelper.getRanges(this.containSecond, 6, this.startDate, this.endDate, this.selectDate);
    this.year = DateHelper.getSelectStr(this.containYear, 1, this.selectDate);
    this.month = DateHelper.getSelectStr(this.containMonth, 2, this.selectDate);
    this.day = DateHelper.getSelectStr(this.containDay, 3, this.selectDate);
    this.hour = DateHelper.getSelectStr(this.containHour, 4, this.selectDate);
    this.minute = DateHelper.getSelectStr(this.containMinute, 5, this.selectDate);
    this.second = DateHelper.getSelectStr(this.containSecond, 6, this.selectDate);
  }

  /**
   * 更新数据源
   * @param type 1-年、2-月、3-日、4-时、5-分、6-秒
   */
  onChangeData(type: number) {
    if (type <= 2 && this.containMonth) {
      this.day = DateHelper.getResetDay(this.year, this.month, this.day);
    }
    this.selectDate = DateHelper.getDateByStr(this.containYear, this.containMonth, this.containDay, this.containHour,
      this.containMinute, this.containSecond, this.year, this.month, this.day, this.hour, this.minute, this.second);
    if (type <= 1 && this.containYear) {
      let temp1 = DateHelper.getRanges(this.containMonth, 2, this.startDate, this.endDate, this.selectDate);
      if (temp1.toString() !== this.months.toString()) {
        this.months = temp1;
      }
      this.month = DateHelper.getSelectValue(this.months, this.month);
    }
    if (type <= 2 && this.containMonth) {
      let temp2 = DateHelper.getRanges(this.containDay, 3, this.startDate, this.endDate, this.selectDate);
      if (temp2.toString() !== this.days.toString()) {
        this.days = temp2;
      }
      this.day = DateHelper.getSelectValue(this.days, this.day);
    }
    if (type <= 3 && this.containDay) {
      let temp3 = DateHelper.getRanges(this.containHour, 4, this.startDate, this.endDate, this.selectDate);
      if (temp3.toString() !== this.hours.toString()) {
        this.hours = temp3;
      }
      this.hour = DateHelper.getSelectValue(this.hours, this.hour);
    }
    if (type <= 4 && this.containHour) {
      let temp4 = DateHelper.getRanges(this.containMinute, 5, this.startDate, this.endDate, this.selectDate);
      if (temp4.toString() !== this.minutes.toString()) {
        this.minutes = temp4;
      }
      this.minute = DateHelper.getSelectValue(this.minutes, this.minute);
    }
    if (type <= 5 && this.containMinute) {
      let temp5 = DateHelper.getRanges(this.containSecond, 6, this.startDate, this.endDate, this.selectDate);
      if (temp5.toString() !== this.seconds.toString()) {
        this.seconds = temp5;
      }
      this.second = DateHelper.getSelectValue(this.seconds, this.second);
    }
  }

  build() {
    // WithTheme({ colorMode: this.themeColorMode }) {//@ComponentV2不支持WithTheme
    Column() {
      DialogHeaderBuilder(this.options.title, this.options.style?.headerStyle, this.options.primaryButton as CustomButtonOptions,
        this.options.secondaryButton as CustomButtonOptions,
        (isPrimary) => {
          this.selectDate =
            DateHelper.getDateByStr(this.containYear, this.containMonth, this.containDay, this.containHour,
              this.containMinute, this.containSecond, this.year, this.month, this.day, this.hour, this.minute,
              this.second);
          this.options.onAction(isPrimary ? DialogAction.ONE : DialogAction.TWO, this.options.dialogId ?? "",
            this.selectDate);
        })

      Row() {
        TextPicker({ range: this.years, value: $$this.year })
          .TextPickerStyle(this.options, this.containYear, 10)
          .onChange(() => {
            this.onChangeData(1);
          })
        TextPicker({ range: this.months, value: $$this.month })
          .TextPickerStyle(this.options, this.containMonth, 9)
          .onChange(() => {
            this.onChangeData(2);
          })
        TextPicker({ range: this.days, value: $$this.day })
          .TextPickerStyle(this.options, this.containDay, 9)
          .onChange(() => {
            this.onChangeData(3);
          })
        TextPicker({ range: this.hours, value: $$this.hour })
          .TextPickerStyle(this.options, this.containHour, 9)
          .onChange(() => {
            this.onChangeData(4);
          })
        TextPicker({ range: this.minutes, value: $$this.minute })
          .TextPickerStyle(this.options, this.containMinute, 9)
          .onChange(() => {
            this.onChangeData(5);
          })
        TextPicker({ range: this.seconds, value: $$this.second })
          .TextPickerStyle(this.options, this.containSecond, 9)
          .onChange(() => {
            this.onChangeData(6);
          })
      }
      .alignItems(VerticalAlign.Center)
      .justifyContent(FlexAlign.Center)
      .margin(this.options.style?.pickerMargin)
      .padding(this.options.style?.pickerPadding)
      .width('100%')
    }
    .height(this.options.style?.height)
    .backgroundColor(this.options.style?.backgroundColor)
    .backgroundBlurStyle(this.options.style?.backgroundBlurStyle)
    .borderRadius(this.options.style?.borderRadius)
    .clip(true)
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
    .width(this.options.style?.width)
    .constraintSize({ maxWidth: this.options.style?.maxWidth })
    .padding(this.options?.style?.padding ?? { bottom: this.indicatorHeight })
    // .margin({ bottom: this.isLargeScreen ? 30 : 0 })
    .onClick(() => {
      //用于阻止点击冒泡，让点击mask遮罩事件能正常
    })
  }
}


//TextPicker统一样式
@Extend(TextPicker)
function TextPickerStyle(options: IDateTimePickerOptions, contain: boolean, layoutWeight: number) {
  .visibility(contain ? Visibility.Visible : Visibility.None)
  .layoutWeight(layoutWeight)
  .textStyle(options.style?.textStyle)
  .selectedTextStyle(options.style?.selectedTextStyle)
  .disappearTextStyle(options.style?.disappearTextStyle)
  .divider(options.style?.divider)
  .canLoop(options.canLoop)
}
