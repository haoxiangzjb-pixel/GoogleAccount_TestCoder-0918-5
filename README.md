# 日志分析脚本

这个Perl脚本用于解析日志文件并统计错误次数。

## 功能
- 解析日志文件中的错误信息
- 统计错误总数
- 提取包含错误的行
- 将结果保存到随机命名的.pl文件中

## 使用方法

```bash
perl log_parser.pl <日志文件路径> [错误模式]
```

例如：
```bash
perl log_parser.pl /var/log/app.log
perl log_parser.pl /var/log/app.log 'ERROR'
```

## 参数说明
- `<日志文件路径>`: 要分析的日志文件路径（必需）
- `[错误模式]`: 要搜索的错误模式（可选，默认为 'error|ERROR|Error|failed|Failed|FAILED|exception|Exception|EXCEPTION'）

## 输出
脚本会生成一个随机命名的.pl文件，格式为 `log_stats_[随机数]_[时间戳].pl`，该文件包含：
- 错误总数
- 包含错误的详细行
- 可以独立运行来显示结果