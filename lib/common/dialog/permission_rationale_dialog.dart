// ============================================================================
// 文件：common/dialog/permission_rationale_dialog.dart
// 模块：公共 · 权限前置说明框
//
// 职责：
//   在系统授权框出现之前，先用 App 内对话框解释「为什么需要这个权限」，
//   由用户显式选择「继续 / 暂不」。只有点「继续」返回 true，调用方才去
//   触发系统授权框；点「暂不」或关闭弹框返回 false，调用方不申请权限、
//   也不跳转到系统设置页。
//
// 背景（App Store Guideline 5.1.1(iv) - Data Collection and Storage）：
//   Apple 明确反对「用户拒绝权限后被自动重定向到系统设置」。审核信的
//   Next Steps 建议：在授权请求出现之前，先提供更多信息说明用途；若功能
//   必须依赖该权限，则给出说明并提供一个指向设置的入口。
//   本组件即该建议的落地——说明在先、系统框在后、是否申请由用户决定。
//
// 交互约定（四个权限申请点统一口径）：
//   1. 只在「权限状态为 denied、即将申请」时调用；
//   2. 点「继续」→ 返回 true，调用方随后 request() 弹系统授权框；
//   3. 点「暂不」/ 点遮罩 / 按返回键 → 返回 false，调用方什么都不做；
//   4. 本组件**不**打开系统设置——即使后续用户拒绝，也只在页面内说明原因，
//      是否前往设置完全由用户之后主动点击引导条 / 按钮决定。
//
// 为什么不把「打开设置」也放进本框：
//   弹这个框时权限尚未被拒绝，用户只是还没决定是否授权。此时给「打开设置」
//   等于在用户拒绝之前就引导绕开授权框，与 5.1.1(iv) 的初衷相悖。
// ============================================================================

import 'package:flutter/material.dart';
import 'package:tool_box/l10n/app_localizations.dart';

/// 权限种类，决定说明框里展示哪一段用途说明。
///
/// 把枚举放在这里而不是复用 permission_handler 的 Permission：
/// 本组件只关心「文案」，不关心底层插件类型，避免公共层依赖具体权限库。
enum PermissionRationaleKind {
  /// 定位（指南针 / 世界时钟）。
  location,

  /// 麦克风（噪音检测）。
  microphone,

  /// 相机（手电筒走的是相机闪光灯通道）。
  camera,
}

/// 弹出权限前置说明框。
///
/// 返回值语义：
/// - `true`：用户点了「继续」，调用方**才可以**触发系统授权框；
/// - `false`：用户点了「暂不」、点遮罩或按返回键，调用方不得申请权限、
///   也不得跳转系统设置。
///
/// 用法示例：
/// ```dart
/// if (perm == LocationPermission.denied) {
///   final bool proceed = await showPermissionRationaleDialog(
///     context,
///     kind: PermissionRationaleKind.location,
///   );
///   if (!mounted || !proceed) return;
///   perm = await Geolocator.requestPermission();
/// }
/// ```
///
/// 注意：调用方在 `await` 之后必须自行检查 `mounted`（StatefulWidget）
/// 或 `context.mounted`，本函数不替调用方保证页面仍然存活。
Future<bool> showPermissionRationaleDialog(
  BuildContext context, {
  required PermissionRationaleKind kind,
}) async {
  // 跨 await 前先把 context 派生的对象捕获到本地：
  // await 之后不再触碰 context，规避 use_build_context_synchronously。
  final AppLocalizations l10n = AppLocalizations.of(context)!;

  // 标题统一用一个中性文案，正文按权限种类取对应的用途说明。
  final String title = l10n.permissionRationaleTitle;
  final String body = switch (kind) {
    PermissionRationaleKind.location => l10n.permissionRationaleLocationBody,
    PermissionRationaleKind.microphone => l10n.permissionRationaleMicrophoneBody,
    PermissionRationaleKind.camera => l10n.permissionRationaleCameraBody,
  };

  // 返回 true=继续申请，false / null=暂不（或关闭弹框）。
  final bool? confirmed = await showDialog<bool>(
    context: context,
    builder: (BuildContext dialogContext) {
      return AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: <Widget>[
          // 暂不：只关弹框，不申请权限、不跳设置（返回 false）。
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.permissionRationaleNotNow),
          ),
          // 继续：关弹框后由调用方触发系统授权框（返回 true）。
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.permissionRationaleContinue),
          ),
        ],
      );
    },
  );

  return confirmed == true;
}
