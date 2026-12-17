# 宏函数：注册表驱动的序列匹配。
# 参数：id（入口目录名） / code（数字编码） / len（位数）
# 匹配成功时调用对应入口的 call，由 call 自行清空输入。
$execute if score @s djzc444_pd.seq_len matches $(len) if score @s djzc444_pd.seq_code matches $(code) run function djzc444_pd:stratagem/entries/$(id)/call
