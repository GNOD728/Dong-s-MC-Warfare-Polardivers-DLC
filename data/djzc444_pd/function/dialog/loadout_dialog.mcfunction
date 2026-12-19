$dialog show @s {\
 type:"multi_action",pause:false,columns:3,title:[{text:"▌ 极地潜兵 ",color:"gold",bold:true},{text:"作战整备 · Alpha 1.9",color:"dark_gray"}],\
 body:[{type:"plain_message",width:460,contents:[{text:"剩余时间：",color:"gray"},{text:"$(minute)分$(second)秒  ｜  ",color:"aqua"},{text:"护甲 ",color:"gold"},{text:"$(armor)  ｜  ",color:"yellow"},{text:"① ",color:"gray"},{text:"$(s1)  ",color:"$(c1)"},{text:"② ",color:"gray"},{text:"$(s2)  ",color:"$(c2)"},{text:"③ ",color:"gray"},{text:"$(s3)",color:"$(c3)"}]},\
 {type:"plain_message",width:460,contents:{text:"3 个战备槽完全自由搭配（可纯红、一蓝二绿等任意组合，点击顺次填入空槽）",color:"gray"}},\
 {type:"plain_message",width:460,contents:{text:"标配：AR-23 解放者 (400发·左键飞扑抗性II/2.5sCD) · 治疗针 ×4 (恢复X+吸收I) · 金胡萝卜 ×32",color:"yellow"}},\
 {type:"plain_message",width:460,contents:[{text:"红(进攻)：",color:"red"},{text:"飞鹰500kg ↑→↓↓↓ / 飞鹰空袭 ↑→↓→ / 轨道凝固汽油弹 →→↓←→↑",color:"red"}]},\
 {type:"plain_message",width:460,contents:[{text:"绿(防御)：",color:"green"},{text:"哨戒机枪 ↓↑→→↑ / 火箭哨戒炮 ↓↑→→← / 毒气地雷 ↓←←→",color:"green"}]},\
 {type:"plain_message",width:460,contents:[{text:"蓝(支援)：",color:"aqua"},{text:"爆裂铳 ↓←↓↑→↓ / 反器材步枪 ↓←→↑↓ / 解放者外骨骼 ←↓→↑←↓↓ / 机炮 ↓←↓↑↑→ / 矛枪 ↓→↓←↑→ / 堡垒 ←↓→↓←↓↑↓↑ / M-102侦察车 ←↓→↓→↓↑ / 鹈鹕二号 ←↑→↓←↑",color:"aqua"}]}],\
 actions:[\
 {label:{text:"轻甲 (+20%移速)",color:"gold"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 1"}},\
 {label:{text:"中甲 (常速)",color:"gold"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 2"}},\
 {label:{text:"重甲 (-15%移速)",color:"gold"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 3"}},\
 {label:{text:"飞鹰500kg",color:"red"},tooltip:{text:"↑→↓↓↓ · 10×10×4 范围 80 伤 · 2发/60s冷却",color:"red"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 11"}},\
 {label:{text:"哨戒机枪",color:"green"},tooltip:{text:"↓↑→→↑ · 120 RPM 直射 12 伤 · 60 HP / 90s冷却",color:"green"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 13"}},\
 {label:{text:"爆裂铳",color:"aqua"},tooltip:{text:"↓←↓↑→↓ · 12发母弹 60 伤 + 12破片 · 75s冷却",color:"aqua"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 15"}},\
 {label:{text:"飞鹰空袭",color:"red"},tooltip:{text:"↑→↓→ · 20×12×6 横扫连爆 45 伤 · 3发/45s冷却",color:"red"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 12"}},\
 {label:{text:"火箭哨戒炮",color:"green"},tooltip:{text:"↓↑→→← · 60 RPM 烟花火箭 30 伤 · 90 HP / 120s冷却",color:"green"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 14"}},\
 {label:{text:"反器材步枪",color:"aqua"},tooltip:{text:"↓←→↑↓ · 25发 400格穿盾 20伤(重甲护甲≥17/机甲炮台45伤) 下蹲开镜 · 75s冷却",color:"aqua"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 16"}},\
 {label:{text:"轨道凝固汽油弹",color:"red"},tooltip:{text:"→→↓←→↑ · 半径15格 15秒15发斜坠轰炸(40伤) + 10秒半径7格虚拟火海(12伤/0.5s) · 165s冷却",color:"red"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 17"}},\
 {label:{text:"解放者外骨骼",color:"aqua"},tooltip:{text:"←↓→↑←↓↓ · 鹈鹕空投双机炮机甲(左右各100发30伤烟花·2发/s) · 躯300(甲20韧8)/臂180(甲18韧6)/腿150(甲18韧6) · 践踏25伤 · 180sCD/限3次",color:"aqua"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 18"}},\
 {label:{text:"机炮",color:"aqua"},tooltip:{text:"↓←↓↑↑→ · 10+60发 · 左键切穿甲高爆(23+25/重甲+5)与高射空爆(22+16枚20伤破片箭) · 后坐力I · 蹲下桥夹换弹(+5发/1.2s) · 120sCD",color:"aqua"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 19"}},\
 {label:{text:"毒气地雷",color:"green"},tooltip:{text:"↓←←→ · 旋转布雷器辐射24枚毒雷(全攻击/碰撞可引爆·整局常驻) · 8s半径4.5格毒雾(15伤/s+恶心缓慢·载具炮台1伤/s·联动防化服) · 32sCD",color:"green"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 20"}},\
 {label:{text:"矛枪",color:"aqua"},tooltip:{text:"↓→↓←↑→ · 快速装填III弩(12发) · 直击35(重甲50)穿盾+1.5s缓慢IV · 落点6s半径4.5格浓毒雾(16伤/s·联动防化服) · 90sCD",color:"aqua"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 21"}},\
 {label:{text:"堡垒坦克歼击车",color:"aqua"},tooltip:{text:"←↓→↓←↓↑↓↑ · 3人重型坦克歼击车(800HP甲18韧9) · 左键120mm主炮/右键箭矢机枪/空格原版防空导弹(6发) · 双副驾空格探头作战 · 240sCD/限2次",color:"aqua"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 22"}},\
 {label:{text:"M-102快速侦察载具",color:"aqua"},tooltip:{text:"←↓→↓→↓↑ · 4人高速突击侦察车(320HP甲12韧4 · 1主驾+3车厢乘员40%减伤空格探头 · 车顶自动箭矢炮台300发/3发秒/16伤+重甲4伤/25格) · 150sCD/无限次数",color:"aqua"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 23"}},\
 {label:{text:"鹈鹕二号空中运输机",color:"aqua"},tooltip:{text:"←↑→↓←↑ · 运输直升机(400HP甲10韧3 · 1机长+4后舱乘员100%减伤 · 空格起飞+俯仰WS飞行10m/s·升3m/s · 自动干扰弹30s/1发 · 机鼻自动机炮50发/35m/3连发 · 空中下机缓降I · 380sCD/无限)",color:"aqua"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 24"}},\
 {label:{text:"轨道激光",color:"red"},tooltip:{text:"→↓↑→↓ · 1.5s后降下15s自动索敌激光柱 (60伤/s · 重甲+20/s · 点燃6伤秒 · 180sCD/无限次数)",color:"red"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 25"}},\
 {label:{text:"飞鹰扫射",color:"red"},tooltip:{text:"↑→→ · 0.8s超短前摇直线扫射26格 (25伤/重甲+10 · 5发充能/30sCD)",color:"red"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 26"}},\
 {label:{text:"火焰哨戒炮",color:"green"},tooltip:{text:"↓↑→↓ · 200HP · 18m近距火柱喷射(35DPS+点燃) · 被摧毁爆炸45伤 · 100sCD",color:"green"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 27"}},\
 {label:{text:"一键清空所有战备",color:"gray"},tooltip:{text:"一次性清空全部 3 个战备槽位",color:"gray"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 10"}},\
 {label:{text:"确认部署",color:"gold",bold:true},action:{type:"run_command",command:"trigger djzc444_pd.ui set 99"}}]}
