"""Rebuild DLC machine roster, balance and standalone JE 1.21.11 resource pack."""
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
from PIL import Image
import io,json,math,random
root=Path(__file__).resolve().parents[1]
base=root/'data/djzc444_pd/function/pve/bot'
base.mkdir(parents=True,exist_ok=True)
def write(name,lines):
    if isinstance(lines,list):lines='\n'.join(lines)
    (base/(name+'.mcfunction')).write_text(lines.strip()+'\n',encoding='utf8',newline='\n')
# id / designation / unlock / weight / HP / armor / damage / speed / scale / perks
rows="""trooper 装甲兵 1 58 17 2 5 25 100 rifle
brawler 斗殴者 1 12 18 2 10 32 100 melee
commissar 机械统帅 3 4 26 4 7 27 106 rifle,deploy
rocket_raider 火箭袭掠者 2 10 19 2 4 23 100 rocket
assault_raider 突击袭掠者 2 7 18 2 9 34 100 rifle
marauder 掠夺机兵 1 22 17 1 6 26 98 rifle
mg_raider 机枪袭掠者 2 12 19 2 5 22 102 rapid
berserker 狂战士 3 6 39 4 12 35 128 melee
devastator 蹂躏者 3 8 46 5 8 20 138 rifle
rocket_devastator 火箭蹂躏者 4 4 48 6 8 18 142 rocket
heavy_devastator 重装蹂躏者 5 4 64 9 9 17 144 rapid
hulk_obliterator 巨型抹杀者 6 2 125 17 14 15 167 rocket,ground
hulk_scorcher 巨型焚烧者 5 2 118 17 16 18 170 flame,ground
hulk_bruiser 巨型碾压者 4 2 130 17 18 19 170 rifle,ground
scout_strider 侦察纵步者 4 4 52 6 8 29 178 rifle
reinforced_strider 强化侦察纵步者 6 2 78 9 10 24 182 rocket
war_strider 战争纵步者 8 1 175 18 15 15 220 rocket,ground
annihilator_tank 歼灭坦克 7 1 205 18 15 12 155 rocket,ground
shredder_tank 撕碎坦克 7 1 175 17 14 14 160 rapid,ground
barrager_tank 弹幕坦克 8 1 188 17 13 11 170 rocket,ground
gunship 炮艇 6 2 65 7 4 15 165 rocket,air
dropship 运输舰 5 1 105 6 4 13 195 deploy,air
factory_strider 移动工厂 9 1 390 19 18 10 680 rapid,deploy,ground"""
units=[]
for row in rows.splitlines():
    ident,name,*nums,perks=row.split()
    units.append((ident,name,*map(int,nums),perks.split(',')))
def ehp(h,a,t=0):
    return h/(1-max(a/5,a-12/(2+t/4))/25)
def raiders(d,m):
    table=[(16,0,0),(20,2,0),(18,2,0),(22,0,0),(30,2,0),(100,18,4),(40,8,2)]
    def index(r):
        if d>=8 and r>=95 or d>=4 and r>=98:return 5
        if d>=6 and 92<=r<=94:return 6
        if d>=6 and 90<=r<=91:return 4
        if d>=3 and 86<=r<=89:return 3
        if d>=2 and 78<=r<=85:return 1
        return 2 if r>=48 else 0
    return sum(ehp(h*m//100,a,t) for h,a,t in (table[index(r)] for r in range(100)))/100
balance=['# 机械军团 · 配平记录','','固定每击 12 点伤害。等效生命 = 实际生命 ÷ (1 − max(护甲 ÷ 5, 护甲 − 12 ÷ (2 + 韧性 ÷ 4)) ÷ 25)。按出场概率加权，机器人使用独立基础值和原难度生命倍率。表中单兵承伤未乘以 分档增援预算，也未计同场限制。仅估算承伤，不包含射程、火力、绕甲和玩家命中率。','','|N|劫掠者|机器人|增幅|校准百分比|','|---|---|---|---|---|']
roll=['scoreboard players set #spawn_ok djzc444_pd.pve_calc 0']
stats=[]
for d,m in enumerate((80,85,90,95,100,100,100,105,105,110),1):
    pool=[u for u in units if u[2]<=d]
    total=sum(u[3] for u in pool)
    goal=raiders(d,m)
    def avg(p):
        return sum(w*ehp(h*p//100*m//100,a,4 if 'ground' in perks else 0) for _,_,_,w,h,a,*rest,perks in pool)/total
    pct=100
    balance.append(f'|{d}|{goal:.2f}|{avg(pct):.2f}|{avg(pct)/goal-1:+.1%}|{pct}|')
    stats.append(f'execute if score #diff djzc444_pd.pve matches {d} run scoreboard players set #cal djzc444_pd.pve_calc {pct}')
    roll.append(f'execute if score #diff djzc444_pd.pve matches {d} run return run function djzc444_pd:pve/bot/n{d}')
    lines=[f'execute store result score #pick djzc444_pd.pve_calc run random value 1..{total}']
    end=0
    for ident,_,_,w,*rest in pool:
        end+=w
        if ident.endswith('_tank') or ident=='factory_strider':ident='wave_'+ident
        lines.append(f'execute if score #pick djzc444_pd.pve_calc matches {end-w+1}..{end} run return run function djzc444_pd:pve/bot/{ident}')
    write(f'n{d}',lines)
write('roll',roll)
balance+=['','|ID|兵种|最低难度|权重|基础生命|护甲|近战|速度|比例 %|技能|','|---|---|---|---|---|---|---|---|---|---|']
rigs={}
menu=[]
setup=[]
for i,(ident,name,d,w,h,a,damage,speed,scale,perks) in enumerate(units):
    balance.append('|'+ '|'.join(map(str,units[i][:-1]))+'|'+','.join(perks)+'|')
    heavy='ground' in perks
    air='air' in perks
    mob='ravager' if heavy else 'vindicator'
    tags=['pd_bot_fresh','pd_pve_mob','pd_pve_new','pd_bot','pd_bot_'+ident]+['pd_bot_'+k for k in perks]
    if heavy:tags+=['GF','pd_pve_heavy']
    if air:tags+=['AF']

    if 17<=i<=19:tags.append('pd_bot_tank')
    if i==22:tags.append('pd_bot_giant')
    rigs[ident]=(mob,tags,scale,air,heavy)
    test=f'execute if entity @s[tag=pd_bot_{ident}] run '
    stats.extend([test+f'scoreboard players set #base_hp djzc444_pd.pve_calc {h}',test+f'attribute @s minecraft:armor base set {a}'])
    setup.extend([test+f'attribute @s minecraft:{k} base set {v}' for k,v in [('scale',scale/100),('movement_speed',speed/100),('attack_damage',damage)]])
    menu.append(dict(label={'text':name},action={'type':'run_command','command':'function djzc444_pd:pve/bot/test {unit:"'+ident+'"}'}))
write('stats',['scoreboard players set #cal djzc444_pd.pve_calc 100']+stats+['scoreboard players operation #base_hp djzc444_pd.pve_calc *= #cal djzc444_pd.pve_calc','scoreboard players operation #base_hp djzc444_pd.pve_calc /= #100 djzc444_pd.const'])
write('setup',setup+['attribute @s minecraft:step_height base set 1.05','execute if entity @s[tag=pd_bot_ground] run attribute @s minecraft:step_height base set 1.6','execute unless entity @s[tag=pd_bot_melee] run attribute @s minecraft:follow_range base set 8','execute if entity @s[tag=pd_bot_melee] run attribute @s minecraft:follow_range base set 28','tag @s remove pd_bot_fresh','effect give @s minecraft:invisibility infinite 0 true','execute store result score @s djzc444_pd.pve_fire run random value 1..4'])
write('menu','dialog show @s '+json.dumps(dict(type='multi_action',title={'text':'机器人测试部署 · OP'},pause=False,columns=3,actions=menu),ensure_ascii=False,separators=(',',':')))
(root/'docs/机器人配平.md').write_text('\n'.join(balance)+'\n',encoding='utf8',newline='\n')

# Procedural pixel atlas and rigid models. No imported meshes or game textures.
out=root/'build'
out.mkdir(exist_ok=True)
pack=ZipFile(out/'Polardivers-Machines-1.21.11.zip','w',ZIP_DEFLATED)
def js(path,obj):
    pack.writestr(path,json.dumps(obj,ensure_ascii=False,separators=(',',':')))
js('pack.mcmeta',{'pack':{'description':'极地潜兵 · 机械军团 | 1.21.11','min_format':[75,0],'max_format':[75,0]}})
rng=random.Random(771)
im=Image.new('RGB',(64,64))
for i,c in enumerate(['242932','505963','899296','b32d23','ff422b','ffc55c','17191f','d5d1b7','624c40']):
    rgb=bytes.fromhex(c)
    for x in range(16):
        for y in range(16):
            v=rng.randint(-7,7)+(20 if y==0 or x==0 else -16 if x==15 or y==15 else 0)
            im.putpixel(((i%4)*16+x,(i//4)*16+y),tuple(max(0,min(255,j+v)) for j in rgb))
buf=io.BytesIO()
im.save(buf,'PNG')
pack.writestr('assets/djzc444_pd/textures/item/bot.png',buf.getvalue())
cases={}
for i,(ident,name,*_,perks) in enumerate(units):
    parts=[]
    def box(x,y,z,w,h,l,c):
        # Coordinates in 1/16 blocks, positive Z faces the target.
        lo=[8+x-w/2,8+y,8+z-l/2]
        hi=[8+x+w/2,8+y+h,8+z+l/2]
        assert min(lo)>=-16 and max(hi)<=32,(ident,lo,hi)
        u,v=c%4*4,c//4*4
        if i==22:
            group=('foot'+str(int(x>0))+str(int(z>0)) if y<11 else 'gun' if y>=19 or z>=14 and y==11 else 'eye' if c==4 else 'body')
        elif i in (17,18,19):
            group='gun' if y>=8 else 'eye' if c==4 else 'track' if abs(x)>5 else 'body'
        elif i in (20,21):
            group='gun' if z==6 and y==1 else 'eye' if c==4 else 'wing'+str(int(x>0)) if abs(x)>4 else 'body'
        else:
            group='leg'+str(int(x>0)) if y<hip and abs(x)<body_w/2+1 else 'eye' if c==4 and y==hip+7 else 'gun' if abs(x)>body_w/2 and y>=hip-1 and z>=0 and y<hip+6 else 'body'
        if group=='track':group+=str(int(x>0))
        if group=='body' and i<17 and y>=hip+6 and abs(x)<2.3:group='head'
        if group=='gun' and i<17:group+=str(int(x>0))
        parts.append({'group':group,'from':lo,'to':hi,'shade':c not in (4,5),'faces':{side:{'texture':'#0','uv':[u,v,u+4,v+4]} for side in ('up','down','north','south','east','west')}})
    # Coordinates use half scale to preserve space for heavy chassis.
    if i in (17,18,19):
        for s in (-1,1):
            box(s*6,0,0,4,4,19,6)
            for j in range(-8,10,3):box(s*7.8,.5,j,1,3,2,1)
            box(s*6,4,0,4,1,18,2)
        box(0,1,0,11,5,17,1);box(0,6,-1,11,4,10,0);box(0,7,4,6,1,1,4)
        for j in range([1,4,6][i-17]):
            box((j-([0,1.5,2.5][i-17]))*1.6,8+(j%2 if i==18 else 0),8,[2,1,1.5][i-17],2,[16,12,8][i-17],2)
        if i==19:box(0,10,-1,12,3,8,3)
    elif i in (20,21):
        box(0,2,0,7,4,18,1);box(0,3,9,5,2,2,4);box(0,6,-1,5,1,10,2)
        for s in (-1,1):
            box(s*7,4,0,9,2,6,0);box(s*8,6,0,6,1,2,3)
            for z in ([-6,6] if i==21 else [0]):
                box(s*11,2,z,5,5,8,1);box(s*11,1,z,4,1,5,5)
            box(s*3,1,6,1,1,11,6)
        if i==21:box(0,0,-1,9,3,12,8)
    elif i==22:
        box(0,11,0,14,8,24,1);box(0,12,13,10,6,6,0);box(0,15,16,7,1,1,4)
        box(0,19,-4,8,3,7,0);box(0,20,5,2,2,16,2)
        for s in (-1,1):
            for z in (-8,8):
                box(s*6,0,z,4,2,5,0);box(s*6,2,z,3,10,3,2);box(s*6,6,z,4,3,4,3)
            for z in range(-9,10,3):box(s*7,13,z,1,4,2,6)
            box(s*4,11,14,1,1,9,2)
    else:
        big=11<=i<=13 or i==16
        walker=i in (14,15,16)
        wide=big or 7<=i<=10
        hip=11 if walker else 6 if big else 7
        body_w=w=12 if big else 8 if wide or walker else 5
        for s in (-1,1):
            x=s*w*.29
            box(x,0,.4,2.6 if wide else 1.9,1.4,3,0)
            box(x,1,0,1.6,hip,1.8,2);box(x,hip*.46,.6,2.4,2,2.3,1)
            box(x,hip*.46,1.8,1,.5,.3,3)
        box(0,hip,0,w*.75,2,3,6);box(0,hip+2,0,w,4.5,5 if wide else 3,1)
        box(0,hip+5,0,w+1,1,5 if wide else 4,2)
        box(0,hip+3,2.5,2,1,.6,3)
        box(0,hip+6,0,4,3,3,0);box(0,hip+7,1.6,3,.65,.45,4)
        box(0,hip+8,0,4.5,1.2,3.7,3 if i==2 else 2)
        for s in (-1,1):
            x=s*(w/2+1.25)
            box(x,hip+3,0,2.6,3,4,1);box(x,hip+5,0,3,.7,4.4,3 if s==1 else 2)
            box(x,hip+.5,1,1.6,3,2,0)
            if i==10 and s==-1:
                box(x,hip-2,3,5,10,1.5,1);box(x,hip+4,4,5,1,.3,3)
            elif i in (1,4,7,13) or (i==2 and s==-1):
                box(x,hip-1,3,1,5,1.6,2);box(x,hip-1,4,.45,5,.45,4 if i==7 else 5)
            else:
                box(x,hip+1,3,2,2,6+i%3,6);box(x,hip+1.4,6.2+i%3*.5,1,1,.5,5 if i==12 else 4)
            if 'rocket' in perks or i==15:
                box(x,hip+6,0,3,3,4,0)
                for r in (-.7,.7):box(x+r,hip+7,2,.7,.8,.4,3)
        if i in (4,12):box(0,hip+1,-3,5,6,3,8)
        if i in (2,6,8):box(-2,hip+6,-1,.4,5,1,6)
        box(0,hip+3,-2.7,3,1,1,5)
    # Additional layered plating and vents.
    if i==22:
        for x in (-7,7):
            for z in (-8,0,8):box(x,16,z,1.4,3.5,6,2)
        for x in range(-4,5,2):box(x,14,-12,.9,3,1,3)
        box(0,20,14,2.6,2.5,4,0)
    elif i in (17,18,19):
        for x in (-4,4):
            for z in range(-6,2,2):box(x,6,z,2,.6,1,6)
        box(0,3,8,8,1,2,3)
    elif i<17:
        for x in (-1,1):
            box(x*body_w*.3,hip+3,2,body_w*.33,2,1.4,2)
            for z in (0,1,2):box(x,hip+2+z,-2.4,1,.38,1,3)
        if i==10:box(-body_w/2-1,hip+1,4,4,.5,1,5)
    mob,tags,scale,air,heavy=rigs[ident]
    height=[1.95,2,2.1,2,2,1.95,2,2.6,2.9,3,3,3.8,3.8,3.8,4,4.2,5.6,3.6,3.7,4,3.6,4,16][i]
    factor=height/max(e['to'][1]-8 for e in parts)
    mount=(2.2625 if heavy else 2)*scale/100
    displays=[]
    for group in sorted(set(e['group'] for e in parts)):
        elements=[e for e in parts if e.get('group')==group]
        lo=[min(e['from'][k] for e in elements) for k in range(3)]
        hi=[max(e['to'][k] for e in elements) for k in range(3)]
        size=[round((b-a)*factor,4) for a,b in zip(lo,hi)]
        pos=[round(((a+b)/2-8)*factor,4) for a,b in zip(lo,hi)]
        if group=='eye' and i<17:pos[2]=round(2.2*factor,4)
        if group=='eye' and 17<=i<=19:pos[2]=round(9.3*factor,4)
        pos[1]=round(pos[1]-mount,4)
        material='redstone_block' if group=='eye' else 'iron_block' if group in ('body','head') else 'polished_blackstone' if group.startswith('gun') else 'deepslate_tiles'
        # Separate the gun arms so vanilla fallback doesn't obscure the torso.
        key=ident+'_'+group
        for e in elements:
            del e['group']
            for k in range(3):
                low,high=[round((e[v][k]-lo[k])*16/(hi[k]-lo[k]),4) for v in ('from','to')]
                if k!=1:low,high=16-high,16-low
                e['from'][k],e['to'][k]=low,high
        js('assets/djzc444_pd/models/item/bot/'+key+'.json',{'textures':{'0':'djzc444_pd:item/bot','particle':'#0'},'elements':elements})
        cases.setdefault(material,[]).append({'when':'pd_'+key,'model':{'type':'minecraft:model','model':'djzc444_pd:item/bot/'+key}})
        labels=['pd_bot_skin','pd_joint_'+group]
        if group.startswith(('leg','foot','wing')):
            labels.append('pd_stride_'+str(sum(int(a) for a in group if a.isdigit())%2))
        if group.startswith('gun'):labels.append('pd_recoil')
        trans={'translation':pos,'scale':size,'left_rotation':[0.0,0.0,0.0,1.0],'right_rotation':[0.0,0.0,0.0,1.0]}
        displays.append(dict(id='minecraft:item_display',Tags=labels,item_display='none',item={'id':'minecraft:'+material,'count':1,'components':{'minecraft:custom_model_data':{'strings':['pd_'+key]}}},transformation=trans,teleport_duration=4,interpolation_duration=4,view_range=2.0))
        if group.startswith(('leg','foot','wing','gun','track')):
            poses={'idle':trans}
            for sign,label in [(1,'ahead'),(-1,'back')]:
                angle=sign*(.26 if i<17 else .16)
                x,y,z=pos
                if group.startswith('gun'):
                    angle=-.14
                    z-=min(.8,height*.07)
                elif group.startswith('track'):
                    angle=0
                    y+=sign*.035
                elif group.startswith('wing'):
                    y+=sign*.16
                else:
                    y+=(1-math.cos(angle))*size[1]/2 + (.045*height if sign>0 else 0)
                    z-=math.sin(angle)*size[1]/2
                poses[label]=dict(trans,translation=[round(v,4) for v in (x,y,z)],left_rotation=[round(math.sin(angle/2),5),0.0,0.0,round(math.cos(angle/2),5)])
            displays[-1]['item']['components']['minecraft:custom_data']=poses
            if group.startswith('track'):labels.append('pd_stride_'+group[-1])
    nbt={'Tags':tags,'Team':'T','CustomName':{'text':name,'color':'red'},'Passengers':displays,'PersistenceRequired':True,'Silent':True}
    if air or i==22:nbt.update(NoAI=True,NoGravity=True)
    offset='~12' if air else '~0.5'
    limit=[]
    if 17<=i<=19:limit=['execute store result score #tanks djzc444_pd.pve_calc if entity @e[tag=pd_bot_tank]','execute if score #tanks djzc444_pd.pve_calc matches 2.. run return run function djzc444_pd:pve/bot/trooper']
    if i==22:limit=['execute if entity @e[tag=pd_bot_giant] run return run function djzc444_pd:pve/bot/trooper']
    if limit:
        write('wave_'+ident,limit+['function djzc444_pd:pve/bot/'+ident])
    write(ident,[f'execute store success score #spawn_ok djzc444_pd.pve_calc run summon {mob} ~ {offset} ~ '+json.dumps(nbt,ensure_ascii=False,separators=(',',':')),
        f'execute if score #spawn_ok djzc444_pd.pve_calc matches 1 positioned ~ {offset} ~ as @e[tag=pd_bot_{ident},tag=pd_bot_fresh,tag=pd_pve_new,sort=nearest,distance=..1,limit=1] at @s run function djzc444_pd:pve/mob_init'])
for mat,items in cases.items():
    js('assets/minecraft/items/'+mat+'.json',{'model':{'type':'minecraft:select','property':'minecraft:custom_model_data','index':0,'cases':items,'fallback':{'type':'minecraft:model','model':'minecraft:block/'+mat}}})
pack.close()
