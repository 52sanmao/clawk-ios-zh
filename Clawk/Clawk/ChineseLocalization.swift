import Foundation
import ObjectiveC.runtime

private final class ClawkChineseBundle: Bundle {
    override func localizedString(forKey key: String, value: String?, table tableName: String?) -> String {
        if let translated = clawkChineseTranslations[key] {
            return translated
        }
        return super.localizedString(forKey: key, value: value, table: tableName)
    }
}

private let clawkChineseTranslations: [String: String] = [
    "Home": "首页",
    "Chat": "聊天",
    "Cron": "定时任务",
    "Memory": "记忆",
    "Gateway Debug Log": "网关调试日志",
    "Clear": "清空",
    "Done": "完成",
    "Retry": "重试",
    "No pending approvals": "暂无待处理审批",
    "Approve": "批准",
    "Deny": "拒绝",
    "No conversations yet": "暂无会话",
    "Start a new chat to begin": "发起新的聊天开始使用",
    "Connecting...": "连接中...",
    "Live": "在线",
    "Offline": "离线",
    "No messages yet": "暂无消息",
    "Pull down to refresh or wait for new messages": "下拉刷新，或等待新消息到来",
    "Connecting to server...": "正在连接服务器...",
    "Make sure Config.swift has the correct URL": "请确认 Config.swift 中的地址正确",
    "Debug Logs": "调试日志",
    "Daily Costs": "每日成本",
    "Token Usage": "Token 用量",
    "Run": "运行",
    "Last Status": "最近状态",
    "No run history": "暂无运行历史",
    "Name": "名称",
    "Creature": "角色",
    "Vibe": "风格",
    "Emoji": "表情",
    "No identity synced yet": "尚未同步身份信息",
    "Dashboard": "仪表盘",
    "See all": "查看全部",
    "No recent sessions": "暂无最近会话",
    "Enabled": "已启用",
    "Disabled": "已禁用",
    "Heartbeats": "心跳任务",
    "More": "更多",
    "Agents": "智能体",
    "Approvals": "审批",
    "Not connected": "未连接",
    "Gateway (OpenClaw)": "网关（OpenClaw）",
    "Dashboard": "仪表盘",
    "Relay Server (Optional)": "中继服务器（可选）",
    "Setup": "配置",
    "Unknown Agent": "未知智能体"
]

enum ChineseLocalization {
    static func install() {
        guard object_getClass(Bundle.main) != ClawkChineseBundle.self else { return }
        object_setClass(Bundle.main, ClawkChineseBundle.self)
    }
}
