# 依次调用注册在 #djzc444_pd:stratagem/match 里的战备匹配器。
# 匹配成功时，入口 call 会把 seq_len/seq_code 清零。
function #djzc444_pd:stratagem/match

# 6 位仍未匹配：判定为错误序列并清空。
execute if score @s djzc444_pd.seq_len matches 6.. run function djzc444_pd:stratagem/input/fail
