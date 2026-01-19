# 版本记录

## 1.0.6
1. fix：清理ImageDialog使用正确沙箱路径
2. feat：支持配置ImageDialog关闭时自动清理图片缓存

## 1.0.5
1. fix：ImageDialog容错，加载下载本地图片失败时，不展示该弹窗，并提示错误信息

## 1.0.4
1. feat：onWillDismiss 设置回调支持系统reasonAction: DismissDialogAction
2. feat：当设置onWillDismiss时，autoCancel将不判断由onWillDismiss自行关闭

## 1.0.3
feat：IDialog.Close支持dialogId参数

## 1.0.2
1. feat：guide点击区分，点击高亮（action=0）、点击自定义builder（action=1）；

## 1.0.1
1. 更新git地址
2. 更新readme

## 1.0.0
1. 第一个版本
2. 支持弹窗：ConfirmDialog、TipsDialog、SelectDialog、Toast、ToastIcon、TextInputDialog、TextAreaDialog、CustomContentDialog、ActionSheetDialog、TextPickerDialog、DatePickerDialog、GuideDialog、LoadingDialog、LoadingProgressDialog
3. 支持预设模板样式
4. 支持预设挂件、自定义挂件
