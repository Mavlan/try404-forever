-- Original role notes. Diagram steps are mechanics, not a fixed cast order.
local _, FLT = ...
FLT.RaidTactics = {
  -- https://talentsforever.com/raids/barrow-deeps/khalith-the-dreadspinner
  ["barrow:Khalith the Dreadspinner"] = {
    preview=false, order={2, 1, 1, 3},
    ids={1292328, 1308207, 1292327}, shapes={"spread", "kite", "front"},
    zhCN={"恐惧织网者卡利斯", "毁灭疫毒", "毒伤前抬满，第一跳后继续团刷。", "先是全团受创，接着持续掉血。治疗不要把所有技能交在第一下。", "追猎", "小蜘蛛盯谁谁跑，别穿人群。", "小蜘蛛不吃常规仇恨。沿无蛛网的外圈移动，队友帮忙减速。", "恐怖穿刺", "大蜘蛛穿刺前开减伤，治疗看坦。", "两只蜘蛛各有血条。大蜘蛛的穿刺有读条，别因追小蜘蛛丢了坦克。", "拉稳大蜘蛛，远离风筝路线。穿刺读条时开减伤。", "别追着小蜘蛛穿网。被盯立刻停手，向外带。", "给小蜘蛛补减速。留出外圈，不要把追猎带进治疗组。", "毒伤前安排团减。穿刺与毒伤重叠时留一人专看坦克。"},
    zhTW={"恐懼織網者卡利斯", "毀滅疫毒", "毒傷前抬滿，第一跳後繼續團刷。", "先是全團受創，接着持續掉血。治療不要把所有技能交在第一下。", "追獵", "小蜘蛛盯誰誰跑，別穿人羣。", "小蜘蛛不喫常規仇恨。沿無蛛網的外圈移動，隊友幫忙減速。", "恐怖穿刺", "大蜘蛛穿刺前開減傷，治療看坦。", "兩隻蜘蛛各有血條。大蜘蛛的穿刺有讀條，別因追小蜘蛛丟了坦克。", "拉穩大蜘蛛，遠離風箏路線。穿刺讀條時開減傷。", "別追着小蜘蛛穿網。被盯立刻停手，向外帶。", "給小蜘蛛補減速。留出外圈，不要把追獵帶進治療組。", "毒傷前安排團減。穿刺與毒傷重疊時留一人專看坦克。"},
    enUS={"Khalith the Dreadspinner", "Ruinous Blight", "Top everyone before Blight and keep healing through the ticks.", "The opening hit is followed by poison ticks. Stagger healing rather than spending every cooldown at impact.", "Fixate", "Kite the small spider away from the group.", "Threat will not pull Khalith off its target. Slow it and leave a clear route around the webs.", "Dreadful Pierce", "Cover Arrax's Pierce with a defensive and a tank heal.", "Both spiders need to die. Watch the large spider's cast even when the raid is chasing Khalith.", "Hold Arrax off the kite lane. Use mitigation during Pierce.", "Do not chase through webs. If fixated, disengage and run wide.", "Keep Khalith slowed. Leave the perimeter open and kite away from healers.", "Rotate raid cooldowns for Blight. Assign a tank healer for Pierce overlaps."},
  },
  -- https://talentsforever.com/raids/barrow-deeps/elder-tangleclaw
  ["barrow:Elder Tangleclaw"] = {
    preview=false, order={1, 3, 1, 2},
    ids={1298920, 1302131, 1299020}, shapes={"adds", "spread", "adds"},
    zhCN={"乱爪长者", "火焰新星", "图腾成对出现，按标记逐个集火。", "注意火焰图腾的新星。先确认本轮是哪两个图腾，别让输出分散。", "闪电链", "转火图腾也要分散，别连成一串。", "闪电会跳向附近队友。近战从不同方向靠近，远程留在原来的扇区。", "大地召唤", "副坦接土元素，输出拆图腾。", "大地图腾还在就要注意新出现的元素。别让它们追治疗。", "主坦稳住长者，副坦接元素。图腾出现时别把首领拖进远程组。", "就近拆标记图腾，救出被气泡困住的人。别全挤在图腾正面。", "优先打远处图腾，补近战够不到的目标。换目标时别靠拢。", "留人持续照顾主坦。闪电链后先救低血量队友，别漏掉下一次普攻。"},
    zhTW={"亂爪長者", "火焰新星", "圖騰成對出現，按標記逐個集火。", "注意火焰圖騰的新星。先確認本輪是哪兩個圖騰，別讓輸出分散。", "閃電鏈", "轉火圖騰也要分散，別連成一串。", "閃電會跳向附近隊友。近戰從不同方向靠近，遠程留在原來的扇區。", "大地召喚", "副坦接土元素，輸出拆圖騰。", "大地圖騰還在就要注意新出現的元素。別讓它們追治療。", "主坦穩住長者，副坦接元素。圖騰出現時別把首領拖進遠程組。", "就近拆標記圖騰，救出被氣泡困住的人。別全擠在圖騰正面。", "優先打遠處圖騰，補近戰夠不到的目標。換目標時別靠攏。", "留人持續照顧主坦。閃電鏈後先救低血量隊友，別漏掉下一次普攻。"},
    enUS={"Elder Tangleclaw", "Flame Nova", "Two totems at a time. Focus the marked one first.", "Identify the pair before committing damage. A fire totem adds nova damage while it stands.", "Chain Lightning", "Stay spread even when switching to totems.", "The bolt jumps to nearby allies. Approach from different angles and keep ranged lanes open.", "Call of the Earth", "Off-tank grab the adds. DPS burn the earth totem.", "Watch for fresh adds while the earth totem survives. Intercept them before they reach healers.", "Keep the elder steady. Pick up elementals without dragging him into ranged.", "Switch to marked totems and break bubbles. Approach from separate sides.", "Cover distant totems first. Maintain spacing when swapping targets.", "Keep one healer on the tank. Stabilize lightning victims without missing the next swing."},
  },
  -- https://talentsforever.com/raids/barrow-deeps/well-of-sorrow
  ["barrow:Well of Sorrow"] = {
    preview=false, order={3, 1, 2, 1},
    ids={1293537, 1293401, 1293599}, shapes={"out", "adds", "focus"},
    zhCN={"悲伤之井", "压倒性能量", "带层数的人离队友至少8码。", "伤害来自带效果的玩家。先找到空地再移动，不要横穿近战组去找水池。", "腐化泪滴", "先杀泪滴，把绿水留在方便踩的位置。", "泪滴死亡后留下可清层的绿水。提前安排击杀点，不要让水池全落在角落。", "水压重击", "水压重击只打当前坦克，不用换坦。", "坦克血量低时提前减伤。绿水清的是压倒性能量，与重击无关。", "主坦拉井。单坦兼接泪滴，有副坦就由副坦接。", "身上开始伤人就离开近战堆。清层后再回去，不要硬打。", "优先帮忙杀泪滴。给带层数的人让出通往绿水的路。", "盯住离队清层的人。分配一人留在射程内照顾主坦。"},
    zhTW={"悲傷之井", "壓倒性能量", "帶層數的人離隊友至少8碼。", "傷害來自帶效果的玩家。先找到空地再移動，不要橫穿近戰組去找水池。", "腐化淚滴", "先殺淚滴，把綠水留在方便踩的位置。", "淚滴死亡後留下可清層的綠水。提前安排擊殺點，不要讓水池全落在角落。", "水壓重擊", "水壓重擊只打當前坦克，不用換坦。", "坦克血量低時提前減傷。綠水清的是壓倒性能量，與重擊無關。", "主坦拉井。單坦兼接淚滴，有副坦就由副坦接。", "身上開始傷人就離開近戰堆。清層後再回去，不要硬打。", "優先幫忙殺淚滴。給帶層數的人讓出通往綠水的路。", "盯住離隊清層的人。分配一人留在射程內照顧主坦。"},
    enUS={"Well of Sorrow", "Power Overwhelming", "Carriers move at least 8 yards from others.", "Carriers pulse damage around themselves. Choose a clear route before heading for a pool.", "Corrupted Tears", "Kill Tears where the group can reach their pools.", "A dead Tear leaves a cleansing pool. Pick accessible kill spots instead of leaving all pools in corners.", "Hydraulic Press", "Hydraulic Press hits the active tank. No swap needed.", "Mitigate if low. Pools clear Power Overwhelming, not this hit.", "Hold the Well and intercept Tears. Set their kill positions before DPS switches.", "Leave melee when you start pulsing. Reset before returning.", "Help finish Tears. Leave a lane to the green pools for carriers.", "Cover isolated carriers. Keep a healer in range of the Well tank."},
  },
  -- https://talentsforever.com/raids/barrow-deeps/amethrax
  ["barrow:Amethrax"] = {
    preview=false, order={2, 1, 2, 1},
    ids={1322304, 1305867, 1306262}, shapes={"front", "spread", "focus"},
    zhCN={"阿梅萨克斯", "水晶重击", "正面留给当前坦克，重击后换坦。", "锥形重击会击退并留下易伤。副坦等这一击结束再接，不要两人同时吃。", "晶簇脉冲", "脉冲之后仍会掉血，持续团刷。", "第一下后还有约5秒持续伤害。不要等血线见底才开始补。", "不稳定紫晶", "注意紫晶伤害，保持输出，别抢正面。", "战斗拖长会增加治疗负担。先确保换坦稳定，再集中爆发缩短战斗。", "两坦错开站位。重击落地后接手并稳住朝向，防止转头扫团。", "站侧后方。换坦时先看朝向再跟，不要穿过首领正面。", "分散在安全侧持续施法。转向时让开新坦克的位置。", "脉冲和重击重叠时分工。指定一人补接手坦克，其余稳住全团。"},
    zhTW={"阿梅薩克斯", "水晶重擊", "正面留給當前坦克，重擊後換坦。", "錐形重擊會擊退並留下易傷。副坦等這一擊結束再接，不要兩人同時喫。", "晶簇脈衝", "脈衝之後仍會掉血，持續團刷。", "第一下後還有約5秒持續傷害。不要等血線見底纔開始補。", "不穩定紫晶", "注意紫晶傷害，保持輸出，別搶正面。", "戰鬥拖長會增加治療負擔。先確保換坦穩定，再集中爆發縮短戰鬥。", "兩坦錯開站位。重擊落地後接手並穩住朝向，防止轉頭掃團。", "站側後方。換坦時先看朝向再跟，不要穿過首領正面。", "分散在安全側持續施法。轉向時讓開新坦克的位置。", "脈衝和重擊重疊時分工。指定一人補接手坦克，其餘穩住全團。"},
    enUS={"Amethrax", "Crystal Breaker", "Clear the frontal. Swap after Crystal Breaker.", "The cone knocks back and leaves vulnerability. Keep the next tank clear until impact.", "Geode Pulse", "Keep healing after the initial pulse.", "Expect about five more seconds of damage. Plan healing across the entire pulse.", "Unstable Amethyst", "Watch amethyst damage. Keep attacking from safe angles.", "Longer fights add healing pressure. Stabilize tank swaps and then commit damage cooldowns.", "Stagger tank positions. Taunt after impact and keep the cone facing away.", "Stay behind the flank. Check facing after each swap before moving.", "Cast from a safe flank. Leave room for the incoming tank.", "Split healing on overlaps. Cover the incoming tank while others heal the pulse."},
  },
  -- https://talentsforever.com/raids/barrow-deeps/dellynar-songwood
  -- https://talentsforever.com/raids/barrow-deeps/ravus-and-darlissa
  -- https://talentsforever.com/raids/barrow-deeps/sonya-darkhallow
  -- https://talentsforever.com/raids/hyjal-summit/bandalar
  ["hyjal:Bandalar"] = {
    preview=false, order={2, 3, 1, 3},
    ids={1250387, 1250316, 1330887}, shapes={"out", "adds", "focus"},
    zhCN={"班达拉尔", "天怒", "点名立刻出人群，爆炸后再回。", "同时有多人点名，约5秒后爆炸。各走不同方向，不要在外围重叠。", "自然之力", "副坦接树人，带到首领旁一起打。", "主坦保持正面朝外。树人靠近后从侧面处理，别穿过首领正面。", "荆棘光环", "近战注意反伤，残血先停手。", "攻击首领会让近战持续受伤。点名将爆炸时尤其要看血量。", "主坦把挥砍朝外，副坦接树人。点名离队时别转头。", "有树人优先顺劈。低血量别继续打荆棘。", "承担首领持续输出。被点名向外跑，别经过树人路线。", "提前给近战铺治疗，点名出圈时保持射程。"},
    zhTW={"班達拉爾", "天怒", "點名立刻出人羣，爆炸後再回。", "同時有多人點名，約5秒後爆炸。各走不同方向，不要在外圍重疊。", "自然之力", "副坦接樹人，帶到首領旁一起打。", "主坦保持正面朝外。樹人靠近後從側面處理，別穿過首領正面。", "荊棘光環", "近戰注意反傷，殘血先停手。", "攻擊首領會讓近戰持續受傷。點名將爆炸時尤其要看血量。", "主坦把揮砍朝外，副坦接樹人。點名離隊時別轉頭。", "有樹人優先順劈。低血量別繼續打荊棘。", "承擔首領持續輸出。被點名向外跑，別經過樹人路線。", "提前給近戰鋪治療，點名出圈時保持射程。"},
    enUS={"Bandalar", "Heaven's Wrath", "Take marks out and return after the blast.", "Several marks explode after about five seconds. Choose separate exits.", "Force of Nature", "Off-tank bring Treants in for cleave.", "Keep the boss facing out. Cleave from the flank as the adds arrive.", "Thorns Aura", "Melee watch reflected damage. Stop if low.", "Repeated melee hits cost health. Check your health before a mark explodes.", "Face the slash away. Collect Treants without turning the boss toward marks.", "Cleave Treants and pause boss swings when Thorns puts you at risk.", "Maintain boss damage. Take marks away from the add lane.", "Sustain melee through Thorns and keep marked players in range."},
  },
  -- https://talentsforever.com/raids/hyjal-summit/ancient-of-decay
  ["hyjal:Ancient of Decay"] = {
    preview=false, order={2, 3, 1, 1},
    ids={1258971, 1258572, 1315458}, shapes={"spread", "front", "out"},
    zhCN={"腐朽古树", "真菌病", "疾病尽快驱散，感染者先离队。", "会在靠近的玩家间传播。不要为找驱散跑进人堆。", "腐烂吐息", "正面只留坦克，吐息后加强单补。", "吐息会降低受到的治疗。移动躲孢子时保持朝向稳定。", "孢子爆炸", "先离开孢子区域，再继续施法。", "脚下空间会变小。向空地移动，不要把疾病带给队友。", "沿场边调整位置，吐息后用减伤覆盖治疗削弱。", "贴侧后方，脚下出孢子就横移，别绕进龙头方向。", "扇形分散，感染后留在治疗射程内等驱散。", "安排解疾病顺序，另一人照顾吐息后的坦克。"},
    zhTW={"腐朽古樹", "真菌病", "疾病儘快驅散，感染者先離隊。", "會在靠近的玩家間傳播。不要爲找驅散跑進人堆。", "腐爛吐息", "正面只留坦克，吐息後加強單補。", "吐息會降低受到的治療。移動躲孢子時保持朝向穩定。", "孢子爆炸", "先離開孢子區域，再繼續施法。", "腳下空間會變小。向空地移動，不要把疾病帶給隊友。", "沿場邊調整位置，吐息後用減傷覆蓋治療削弱。", "貼側後方，腳下出孢子就橫移，別繞進龍頭方向。", "扇形分散，感染後留在治療射程內等驅散。", "安排解疾病順序，另一人照顧吐息後的坦克。"},
    enUS={"Ancient of Decay", "Mycosis", "Cure disease quickly. Infected players spread out.", "The disease spreads between nearby players. Stay isolated while waiting for a cure.", "Rotting Breath", "Only the tank in front. Cover reduced healing after breath.", "Breath reduces healing received. Keep facing stable while sidestepping spores.", "Spore Explosion", "Clear spore patches before resuming casts.", "Move toward open ground without carrying disease through others.", "Move along the edge and mitigate while healing is reduced.", "Sidestep spores along the flank without crossing the breath.", "Fan out and stay in cure range when infected.", "Assign disease cures and a separate healer for the breath target."},
  },
  -- https://talentsforever.com/raids/hyjal-summit/time-lost-battalion
  ["hyjal:Time-Lost Battalion"] = {
    preview=false, order={3, 1, 2, 3},
    ids={1291088, 1290729, 1291107}, shapes={"spread", "out", "spread"},
    zhCN={"迷时营队", "投掷巨石", "开怪分散，给击退留出落点。", "三个目标同时在场。注意巨石击退后别落进邻近队友的位置。", "邪能引火", "带火离队，尽快驱散。", "火焰伤害会波及身边的人。被点名后先避开队友，别挤向治疗。", "雪崩冲击", "看到冲击读条就准备团刷。", "约4秒读条后全团受伤。提前补好刚被巨石击中的人。", "先分清三个目标归属，击退后立即检查各自目标。", "围绕当前集火目标分开，混乱攻击时不要贴队友。", "远程保持间距，击退后先重新找空位。", "提前分配驱散，冲击前补满带火目标。"},
    zhTW={"迷時營隊", "投擲巨石", "開怪分散，給擊退留出落點。", "三個目標同時在場。注意巨石擊退後別落進鄰近隊友的位置。", "邪能引火", "帶火離隊，儘快驅散。", "火焰傷害會波及身邊的人。被點名後先避開隊友，別擠向治療。", "雪崩衝擊", "看到衝擊讀條就準備團刷。", "約4秒讀條後全團受傷。提前補好剛被巨石擊中的人。", "先分清三個目標歸屬，擊退後立即檢查各自目標。", "圍繞當前集火目標分開，混亂攻擊時不要貼隊友。", "遠程保持間距，擊退後先重新找空位。", "提前分配驅散，衝擊前補滿帶火目標。"},
    enUS={"Time-Lost Battalion", "Boulder Toss", "Spread on pull and leave room behind you.", "Three enemies are active. Leave space so a knockback does not put you on another player.", "Fel Kindling", "Move fire away and dispel it quickly.", "Nearby players also burn. Give the target space rather than chasing a dispel.", "Avalanche Wave", "Prepare raid heals during the wave cast.", "The raid hit follows a roughly four-second cast. Prioritize anyone already hurt by a boulder.", "Assign all three enemies. Recheck assignments after knockbacks.", "Spread around the focus target to limit Chaotic Attack.", "Keep separate lanes and recover spacing after each knockback.", "Assign dispels and stabilize burning targets before the wave."},
  },
  -- https://talentsforever.com/raids/hyjal-summit/sylvestris-dusksong
  ["hyjal:Sylvestris Dusksong"] = {
    preview=false, order={2, 1, 2, 3},
    ids={1272758, 1272606, 1272973}, shapes={"spread", "out", "focus"},
    zhCN={"西尔维丝翠·暮歌", "弹射", "人与人拉开，别让箭连续弹射。", "骑手和坐骑共享血量。换目标时不必全团跟着靠拢。", "箭雨", "箭雨一落立即离开，别站着读条。", "箭雨持续造成伤害，离开后不要撞进其他人或雷跃目标。", "毁灭诅咒", "解咒职业优先处理毁灭诅咒。", "诅咒约10秒后造成高额暗影伤害。漏解时立即提醒治疗。", "蓄力射击读条时提前减伤，躲箭雨时保持治疗视线。", "分站两侧输出，雷跃点名附近不要扎堆。", "保持扇形站位。可以解咒的人帮忙清除毁灭诅咒。", "关注漏解目标，箭雨移动中及时补低血量队友。"},
    zhTW={"西爾維絲翠·暮歌", "彈射", "人與人拉開，別讓箭連續彈射。", "騎手和坐騎共享血量。換目標時不必全團跟着靠攏。", "箭雨", "箭雨一落立即離開，別站着讀條。", "箭雨持續造成傷害，離開後不要撞進其他人或雷躍目標。", "毀滅詛咒", "解咒職業優先處理毀滅詛咒。", "詛咒約10秒後造成高額暗影傷害。漏解時立即提醒治療。", "蓄力射擊讀條時提前減傷，躲箭雨時保持治療視線。", "分站兩側輸出，雷躍點名附近不要扎堆。", "保持扇形站位。可以解咒的人幫忙清除毀滅詛咒。", "關注漏解目標，箭雨移動中及時補低血量隊友。"},
    enUS={"Sylvestris Dusksong", "Ricochet", "Spread out to break Ricochet chains.", "Rider and mount share health. Stay in separate lanes when switching.", "Rain of Arrows", "Leave Rain of Arrows immediately.", "Every extra second costs health. Avoid regrouping on a leap target.", "Ruination", "Decurse Ruination before it expires.", "A heavy shadow hit follows after about ten seconds. Call for healing if a curse remains.", "Mitigate Charged Shot and stay in sight of healers while moving.", "Split across the flanks and give leap targets room.", "Fan out and help remove Ruination if you can decurse.", "Track missed curses and heal injured players moving out of arrows."},
  },
  -- https://talentsforever.com/raids/hyjal-summit/old-gloomlurker
  ["hyjal:Old Gloomlurker"] = {
    preview=false, order={3, 2, 1, 1},
    ids={1315307, 1289927, 1306438}, shapes={"adds", "split", "swap"},
    zhCN={"老幽潜者", "迷雾召唤", "雾里找恐魔，看到就标记转火。", "迷雾限制视野，远处看不到时分区搜索。恐魔存活越久，团队持续承伤越久。", "复苏迷雾", "把恐魔与首领拉开再杀。", "恐魔靠近首领会回血。让近战去找恐魔，不要为了顺劈把它带回来。", "哀恸重击", "重击清仇恨，副坦马上接手。", "当前坦克会被击退并失去仇恨。接手前不要让首领冲向治疗。", "接手坦克靠近首领待命。击退后一人接手，一人重新就位。", "直接去恐魔位置输出。别把它拉回首领身旁。", "分区找恐魔，发现后先标记再集火。", "恐魔出现就安排团刷，重击时切换坦克治疗目标。"},
    zhTW={"老幽潛者", "迷霧召喚", "霧裏找恐魔，看到就標記轉火。", "迷霧限制視野，遠處看不到時分區搜索。恐魔存活越久，團隊持續承傷越久。", "復甦迷霧", "把恐魔與首領拉開再殺。", "恐魔靠近首領會回血。讓近戰去找恐魔，不要爲了順劈把它帶回來。", "哀慟重擊", "重擊清仇恨，副坦馬上接手。", "當前坦克會被擊退並失去仇恨。接手前不要讓首領衝向治療。", "接手坦克靠近首領待命。擊退後一人接手，一人重新就位。", "直接去恐魔位置輸出。別把它拉回首領身旁。", "分區找恐魔，發現後先標記再集火。", "恐魔出現就安排團刷，重擊時切換坦克治療目標。"},
    enUS={"Old Gloomlurker", "Beseech the Mists", "Find and mark the Horror in the fog. Switch immediately.", "Fog limits visibility. Search assigned sectors to shorten the time the Horror drains the raid.", "Renewing Fog", "Separate the Horror from the boss before killing it.", "The Horror heals near the boss. Move to the add instead of dragging it in for cleave.", "Mournful Blow", "Threat drops on Mournful Blow. Second tank take over.", "The active tank is knocked back and loses threat. Be ready before the boss turns.", "Keep the next tank close. Pick up immediately while the displaced tank returns.", "Move to the Horror and finish it away from the boss.", "Search separate sectors and mark the Horror before bursting.", "Start raid healing when the Horror appears and follow the tank swap."},
  },
  -- https://talentsforever.com/raids/hyjal-summit/gharalis-the-abyssal
  ["hyjal:Gharalis the Abyssal"] = {
    preview=false, order={3, 2, 1, 1},
    ids={1263086, 1298627, 1287735}, shapes={"spread", "out", "dual"},
    zhCN={"深渊之主加拉利斯", "沸腾尖啸", "尖啸后还有长时间流血，持续团刷。", "第一击后流血可持续约30秒。别把所有团减同时用掉。", "恶臭瘴气", "带瘴气离队，清掉效果再回来。", "周围队友也会受伤。先拉开距离，清理时避开喷吐留下的酸液。", "穿刺哀嚎", "副坦接卡瑟里斯，哀嚎前抬满团血。", "卡瑟里斯加入后，哀嚎可能让治疗也昏迷约8秒。提前准备持续治疗。", "副坦留接怪技能给卡瑟里斯，主坦防好凶猛撕咬。", "避开喷吐酸液，带瘴气从侧面离开人群。", "分散避开喷吐。看见卡瑟里斯出现先让副坦接稳。", "哀嚎前先救流血者，再铺持续治疗覆盖昏迷。"},
    zhTW={"深淵之主加拉利斯", "沸騰尖嘯", "尖嘯後還有長時間流血，持續團刷。", "第一擊後流血可持續約30秒。別把所有團減同時用掉。", "惡臭瘴氣", "帶瘴氣離隊，清掉效果再回來。", "周圍隊友也會受傷。先拉開距離，清理時避開噴吐留下的酸液。", "穿刺哀嚎", "副坦接卡瑟里斯，哀嚎前抬滿團血。", "卡瑟里斯加入後，哀嚎可能讓治療也昏迷約8秒。提前準備持續治療。", "副坦留接怪技能給卡瑟里斯，主坦防好凶猛撕咬。", "避開噴吐酸液，帶瘴氣從側面離開人羣。", "分散避開噴吐。看見卡瑟里斯出現先讓副坦接穩。", "哀嚎前先救流血者，再鋪持續治療覆蓋昏迷。"},
    enUS={"Gharalis the Abyssal", "Boiling Scream", "Keep healing the raid after the scream. The bleed persists.", "Bleeding can last about 30 seconds after impact. Stagger raid cooldowns.", "Reeking Miasma", "Move Miasma away. Cleanse it before returning.", "Nearby allies also take damage. Isolate first and avoid spit pools while clearing the effect.", "Piercing Wail", "Pick up Kathris and top everyone before the stun.", "Once Kathris joins, healers can also be stunned for about eight seconds. Prepare healing in advance.", "Save a pickup for Kathris. Mitigate Vicious Bite on the main tank.", "Dodge acid and take Miasma out through a clear flank.", "Spread for spit. Give the second tank time to secure Kathris.", "Stabilize bleeding players and apply HoTs before the stun."},
  },
  -- https://talentsforever.com/raids/hyjal-summit/kathris-the-haunted
  ["hyjal:Kathris the Haunted"] = {
    preview=false, order={1, 3, 1, 2},
    ids={1269557, 1270427, 1269872}, shapes={"adds", "focus", "spread"},
    zhCN={"受诅者卡瑟里斯", "灵魂碎裂", "全团转火灵魂，别让它靠近首领！", "看清灵魂和首领之间的距离。先打即将抵达的目标，再打远处的。", "疫病", "灵魂漏进去了，立刻补全团。", "每个抵达的灵魂都会让全团承受疫病。不要为追本体伤害放过残血灵魂。", "萦绕", "萦绕持续掉血，分配团刷和解咒。", "约5秒内连续暗影伤害。法师和德鲁伊同时留意受折磨的心智。", "稳住首领，避免主动靠近正在回收的灵魂。", "守住首领附近，优先补掉漏进来的残血灵魂。", "远处灵魂一出现就转火。能解咒就帮忙处理心智诅咒。", "灵魂被撕出的玩家先补一口。萦绕和疫病重叠时交团减。"},
    zhTW={"受詛者卡瑟里斯", "靈魂碎裂", "全團轉火靈魂，別讓它靠近首領！", "看清靈魂和首領之間的距離。先打即將抵達的目標，再打遠處的。", "疫病", "靈魂漏進去了，立刻補全團。", "每個抵達的靈魂都會讓全團承受疫病。不要爲追本體傷害放過殘血靈魂。", "縈繞", "縈繞持續掉血，分配團刷和解咒。", "約5秒內連續暗影傷害。法師和德魯伊同時留意受折磨的心智。", "穩住首領，避免主動靠近正在回收的靈魂。", "守住首領附近，優先補掉漏進來的殘血靈魂。", "遠處靈魂一出現就轉火。能解咒就幫忙處理心智詛咒。", "靈魂被撕出的玩家先補一口。縈繞和疫病重疊時交團減。"},
    enUS={"Kathris the Haunted", "Fractured Soul", "Switch to souls before they reach Kathris!", "Watch the gap to the boss. Prioritize souls closest to reaching her.", "Malady", "A soul got through. Recover the raid now.", "Each arrival inflicts Malady on the group. Finish weakened souls before returning to boss damage.", "Haunt", "Sustain raid healing through Haunt and assign decurses.", "Shadow damage repeats for about five seconds. Mages and druids should watch Tortured Mind.", "Hold the boss steady and avoid closing the gap to souls.", "Guard the last few yards and finish any weakened souls.", "Target distant souls early. Help decurse Tortured Mind if able.", "Spot heal soul targets. Use cooldowns if Haunt overlaps Malady."},
  },
  -- https://talentsforever.com/raids/hyjal-summit/elder-minderel
  ["hyjal:Elder Minderel"] = {
    preview=false, order={2, 1, 3, 1},
    ids={1331079, 1288471, 1293889}, shapes={"spread", "spread", "focus"},
    zhCN={"明德雷尔长者", "月火术", "月火持续掉血，保持全团血线。", "有多个敌人在场，治疗需要兼顾月火目标和承受近战攻击的坦克。", "月刃", "猎手附近保持间距，别让月刃连跳。", "坦克控制卫兵，其他人分开站。移动时不要从队友中间穿过。", "结晶", "结晶时火焰职业开爆发！", "冻结约10秒，火焰伤害提高25%。这是火焰输出窗口，不是全系易伤。", "分配长者与卫兵，开怪先把小怪从治疗身边带走。", "熊狂暴时先退开，回来后别和其他近战重叠。", "预留火焰爆发给结晶，平时分散应对月刃。", "分人看坦克和月火，优先救同时被月刃击中的玩家。"},
    zhTW={"明德雷爾長者", "月火術", "月火持續掉血，保持全團血線。", "有多個敵人在場，治療需要兼顧月火目標和承受近戰攻擊的坦克。", "月刃", "獵手附近保持間距，別讓月刃連跳。", "坦克控制衛兵，其他人分開站。移動時不要從隊友中間穿過。", "結晶", "結晶時火焰職業開爆發！", "凍結約10秒，火焰傷害提高25%。這是火焰輸出窗口，不是全系易傷。", "分配長者與衛兵，開怪先把小怪從治療身邊帶走。", "熊狂暴時先退開，回來後別和其他近戰重疊。", "預留火焰爆發給結晶，平時分散應對月刃。", "分人看坦克和月火，優先救同時被月刃擊中的玩家。"},
    enUS={"Elder Minderel", "Moonfire", "Keep the raid healthy through Moonfire.", "Multiple enemies pressure the tanks while Moonfire wears down other players.", "Glaive", "Spread near the Huntresses to limit Glaive bounces.", "Hold the Sentinels and keep gaps between players, especially when moving.", "Crystallize", "Use fire damage during Crystallize!", "The freeze lasts about ten seconds and increases fire damage by 25%. Other schools do not share that bonus.", "Assign the elder and Sentinels. Pull loose adds away from healers.", "Step out during bear rage. Return to separate melee positions.", "Save fire cooldowns for the freeze. Spread for Glaive.", "Split tank and Moonfire healing. Prioritize overlaps with Glaive."},
  },
  -- https://talentsforever.com/raids/hyjal-summit/anara-chillwind
  ["hyjal:Anara Chillwind"] = {
    preview=false, order={3, 3, 2, 2},
    ids={1286114, 1271351, 1293989}, shapes={"out", "kite", "out"},
    zhCN={"安娜拉·寒风", "星辰坠落", "脚下落星立刻走，别把星带给队友。", "落星针对玩家站位。尽量走向空地，不要沿同一条线撤退。", "月光印记", "印记先出人群，站好再驱散。", "印记移除会留下星体或虚空区域。驱散者与目标先沟通，别把效果放进人群。", "奇点", "奇点读条就离开首领脚下。", "在首领位置发生，近战要提前找退路。远程别站在队友撤离线上。", "首领周围留足撤离空间，别把奇点带到印记落点。", "站攻击范围外沿，奇点一开始就撤。", "分散躲星，远离月火爆炸区域，别堵近战退路。", "确认目标离队后再驱散。击退后重新检查治疗距离。"},
    zhTW={"安娜拉·寒風", "星辰墜落", "腳下落星立刻走，別把星帶給隊友。", "落星針對玩家站位。儘量走向空地，不要沿同一條線撤退。", "月光印記", "印記先出人羣，站好再驅散。", "印記移除會留下星體或虛空區域。驅散者與目標先溝通，別把效果放進人羣。", "奇點", "奇點讀條就離開首領腳下。", "在首領位置發生，近戰要提前找退路。遠程別站在隊友撤離線上。", "首領周圍留足撤離空間，別把奇點帶到印記落點。", "站攻擊範圍外沿，奇點一開始就撤。", "分散躲星，遠離月火爆炸區域，別堵近戰退路。", "確認目標離隊後再驅散。擊退後重新檢查治療距離。"},
    enUS={"Anara Chillwind", "Starfall", "Move off falling stars without crossing teammates.", "Stars land on player positions. Move into empty lanes instead of following another player.", "Lunar Mark", "Move marks clear before calling for dispels.", "Removing marks can leave a star or void. Coordinate removal so hazards land away from the group.", "Singularity", "Run away from Anara as Singularity begins.", "The danger centers on Anara. Leave melee an open exit and avoid existing voids.", "Leave room around Anara. Keep the boss clear of dropped marks.", "Fight at maximum melee reach and run on Singularity.", "Spread for stars and stay clear of Lunar Fire and melee exits.", "Wait for marks to move before dispelling. Recheck range after knockback."},
  },
  -- https://talentsforever.com/raids/hyjal-summit/tracker-stillwind
  ["hyjal:Tracker Stillwind"] = {
    preview=false, order={3, 1, 2, 2},
    ids={1288850, 1288961, 1288908}, shapes={"out", "front", "swap"},
    zhCN={"追踪者静风", "冰冻箭", "冰箭落地后3秒内走开，别踩旧陷阱。", "陷阱延迟生效。先离开标记点，再检查附近是否已有陷阱。", "多重射击", "看清扇形方向，横移出去。", "射击持续数秒。横移通常比沿射击方向后退更快，结束前不要穿回去。", "穿刺护甲", "破甲马上换坦，原坦避开后续攻击。", "护甲会大幅下降约15秒。下一位坦克先确认脚下没有陷阱。", "两坦轮换，接手时别把扇形扫过团队。", "躲扇形前先看陷阱，宁可绕路也别被冻结。", "冰箭点名就挪位，给下一次扇形留退路。", "持续补寒冷伤害，优先照顾倒刺目标和破甲坦克。"},
    zhTW={"追蹤者靜風", "冰凍箭", "冰箭落地後3秒內走開，別踩舊陷阱。", "陷阱延遲生效。先離開標記點，再檢查附近是否已有陷阱。", "多重射擊", "看清扇形方向，橫移出去。", "射擊持續數秒。橫移通常比沿射擊方向後退更快，結束前不要穿回去。", "穿刺護甲", "破甲馬上換坦，原坦避開後續攻擊。", "護甲會大幅下降約15秒。下一位坦克先確認腳下沒有陷阱。", "兩坦輪換，接手時別把扇形掃過團隊。", "躲扇形前先看陷阱，寧可繞路也別被凍結。", "冰箭點名就挪位，給下一次扇形留退路。", "持續補寒冷傷害，優先照顧倒刺目標和破甲坦克。"},
    enUS={"Tracker Stillwind", "Freezing Arrow", "Move within three seconds of arrow impact. Avoid old traps.", "The trap arms after a delay. Check your next step before leaving the target area.", "Multi-Shot", "Sidestep the Multi-Shot cone.", "The volley lasts several seconds. Cross the nearest edge and wait for the channel to finish.", "Pierce Armor", "Swap on Pierce Armor. Keep hits off the affected tank.", "Armor drops sharply for about 15 seconds. Check for traps before taking over.", "Trade the boss while keeping the cone away from the raid.", "Check for traps before sidestepping the cone.", "Move on Freezing Arrow. Save an escape lane for the next volley.", "Cover Biting Chill and prioritize barbed players and exposed tanks."},
  },
  -- https://talentsforever.com/raids/hyjal-summit/council-of-thorns
  ["hyjal:Council of Thorns"] = {
    preview=false, order={1, 2, 2, 3},
    ids={1289144, 1289130, 1289133}, shapes={"adds", "out", "spread"},
    zhCN={"荆棘议会", "重殴", "分好四名议员，树人出现坦克接住。", "多个目标的近战攻击容易集中打在一个人身上。提前明确谁接漏怪。", "飓风", "飓风出现立即出圈，别站里面读条。", "区域会持续减速，越晚移动越难脱离。先走最近的边缘。", "群体虫群", "尽快解毒，虫群还会降低命中。", "持续掉血和命中下降会拖慢转火。解毒职业提前分组。", "控制议员同时接树人。被多只怪围住时主动开减伤。", "当前目标开树皮术就转火其他议员，别站飓风。", "优先打没有树皮术的目标，留意治疗附近的树人。", "预读重殴，分配解毒。飓风迫使移动时提醒另一名治疗接手。"},
    zhTW={"荊棘議會", "重毆", "分好四名議員，樹人出現坦克接住。", "多個目標的近戰攻擊容易集中打在一個人身上。提前明確誰接漏怪。", "颶風", "颶風出現立即出圈，別站裏面讀條。", "區域會持續減速，越晚移動越難脫離。先走最近的邊緣。", "羣體蟲羣", "儘快解毒，蟲羣還會降低命中。", "持續掉血和命中下降會拖慢轉火。解毒職業提前分組。", "控制議員同時接樹人。被多隻怪圍住時主動開減傷。", "當前目標開樹皮術就轉火其他議員，別站颶風。", "優先打沒有樹皮術的目標，留意治療附近的樹人。", "預讀重毆，分配解毒。颶風迫使移動時提醒另一名治療接手。"},
    enUS={"Council of Thorns", "Maul", "Assign all four druids and intercept Treants.", "Several enemies can strike one tank together. Assign coverage for loose adds.", "Hurricane", "Leave Hurricane immediately. Do not finish a cast inside.", "The persistent slow makes late exits costly. Move toward the nearest edge.", "Mass Insect Swarm", "Cure the poison quickly to restore hit chance.", "Damage and reduced accuracy delay target swaps. Assign poison cures by group.", "Secure council members and Treants. Mitigate overlapping swings.", "Switch off Barkskin targets and leave Hurricane.", "Focus exposed druids and watch for Treants near healers.", "Precast for Maul and assign poison cures. Call for cover when moving."},
  },
  -- https://talentsforever.com/raids/hyjal-summit/the-wild-king
  ["hyjal:The Wild King"] = {
    preview=false, order={2, 3, 1, 1},
    ids={1269045, 1269603, 1269047}, shapes={"spread", "swap", "adds"},
    zhCN={"荒野之王", "梦陨", "全团持续掉血，治疗轮流交技能。", "约每2秒一轮团队伤害。提前安排轮次，给形态变化留出应急技能。", "凶暴撕裂", "撕裂目标受到的治疗减半，给坦减伤。", "流血和治疗削弱持续约30秒。主坦喊出技能，治疗安排外部减伤。", "召唤精魂", "留意接近的精魂，离开吸收水池。", "精魂爆发时全团仍在掉血。站在吸收区域还会为首领回血。", "撕裂前说清本轮减伤，换形后确认首领朝向。", "水池一出就撤，避开会击晕的猛击。", "分散防闪电链，看到精魂靠近及时提醒。", "安排团刷轮次，撕裂期间指定一人持续看坦。"},
    zhTW={"荒野之王", "夢隕", "全團持續掉血，治療輪流交技能。", "約每2秒一輪團隊傷害。提前安排輪次，給形態變化留出應急技能。", "兇暴撕裂", "撕裂目標受到的治療減半，給坦減傷。", "流血和治療削弱持續約30秒。主坦喊出技能，治療安排外部減傷。", "召喚精魂", "留意接近的精魂，離開吸收水池。", "精魂爆發時全團仍在掉血。站在吸收區域還會爲首領回血。", "撕裂前說清本輪減傷，換形後確認首領朝向。", "水池一出就撤，避開會擊暈的猛擊。", "分散防閃電鏈，看到精魂靠近及時提醒。", "安排團刷輪次，撕裂期間指定一人持續看坦。"},
    enUS={"The Wild King", "Dreamfall", "Rotate healing cooldowns through Dreamfall.", "Raid damage repeats roughly every two seconds. Reserve emergency healing for form changes.", "Dire Laceration", "Laceration halves healing received. Cover the tank.", "Bleeding and reduced healing last about 30 seconds. Coordinate tank and external cooldowns.", "Convoke the Spirits", "Watch approaching spirits and leave Assimilation pools.", "Spirit bursts overlap raid damage. Remaining in Assimilation also heals the boss.", "Call mitigation before Laceration and check facing after shapeshifts.", "Leave pools immediately and avoid the stunning slam.", "Spread for Chain Lightning and call approaching spirits.", "Rotate raid heals and assign dedicated tank coverage during Laceration."},
  },
  -- https://talentsforever.com/raids/hyjal-summit/nythus-the-dreambound
  ["hyjal:Nythus the Dreambound"] = {
    preview=false, order={3, 2, 1, 2},
    ids={1270257, 1271000, 1270648}, shapes={"spread", "focus", "focus"},
    zhCN={"缚梦者尼瑟斯", "缠根之苦", "持续团伤，分散防翡翠闪电。", "全程约每2秒一次团队伤害。闪电连跳会让多人同时进入危险血线。", "粉碎荆棘", "荆棘困人立即点名，治疗优先救。", "被困者无法正常走位。其他人保持间距，不要为了靠近目标连吃闪电。", "无梦苏醒", "首领昏迷易伤，开爆发！", "约10秒内受到双倍伤害。提前留好爆发，但不要放弃抢救被困玩家。", "腐朽吐息后自然易伤，提前开减伤覆盖后续团伤。", "在侧面输出，留爆发给无梦苏醒。", "拉开避免闪电连跳，易伤开始立即爆发。", "优先救荆棘目标，吐息后同时盯住坦克血线。"},
    zhTW={"縛夢者尼瑟斯", "纏根之苦", "持續團傷，分散防翡翠閃電。", "全程約每2秒一次團隊傷害。閃電連跳會讓多人同時進入危險血線。", "粉碎荊棘", "荊棘困人立即點名，治療優先救。", "被困者無法正常走位。其他人保持間距，不要爲了靠近目標連喫閃電。", "無夢甦醒", "首領昏迷易傷，開爆發！", "約10秒內受到雙倍傷害。提前留好爆發，但不要放棄搶救被困玩家。", "腐朽吐息後自然易傷，提前開減傷覆蓋後續團傷。", "在側面輸出，留爆發給無夢甦醒。", "拉開避免閃電連跳，易傷開始立即爆發。", "優先救荊棘目標，吐息後同時盯住坦克血線。"},
    enUS={"Nythus the Dreambound", "Rootbound Agony", "Sustain raid healing and spread for Emerald Lightning.", "Damage repeats about every two seconds. Lightning jumps can put multiple players at risk together.", "Crushing Brambles", "Call trapped players and prioritize healing them.", "Trapped players lose mobility. Heal them without stacking nearby and chaining lightning.", "Dreamless Waking", "Boss stunned and vulnerable. Burst now!", "The boss takes double damage for about ten seconds. Save cooldowns without neglecting trapped players.", "Mitigate after Breath of Decay to survive increased Nature damage.", "Attack from the flank and bank cooldowns for Dreamless Waking.", "Avoid chaining lightning. Burst as the vulnerability begins.", "Prioritize trapped players and watch the tank after breath."},
  },
  -- https://www.method.gg/wow-forever/raids/onyxias-lair/onyxia
  ["onyxia:Onyxia"] = {
    preview=false, order={1, 1, 2, 3},
    ids={18500, 18392, 445498}, shapes={"flank", "spread", "flank"},
    zhCN={"奥妮克希亚", "地面阶段", "主坦背靠墙，其他人站两侧，避开龙头龙尾。", "主坦稳住朝向，副坦保持第二仇恨。击退时不要让龙头扫向团队。", "空中阶段", "起飞后分散，深呼吸横向跑出路径。", "约65%起飞，尽量间隔8至10码。看清龙的位置和朝向，等残火消失再穿过。", "落地阶段", "落地先让坦克接稳，安排反恐，再恢复输出。", "约40%落地，恢复地面站位。提前安排防恐结界或战栗图腾，恐惧后避开裂缝。", "主坦靠墙，副坦维持第二仇恨。空中接雏龙，落地立即确认目标。", "从侧腹输出。起飞帮清雏龙，不要追进龙蛋区。", "起飞持续打龙，深呼吸优先躲。落地前检查仇恨。", "空中补火球目标。落地前安排主坦防恐，恐惧后先恢复坦克治疗。"},
    zhTW={"奧妮克希亞", "地面階段", "主坦背靠牆，其他人站兩側，避開龍頭龍尾。", "主坦穩住朝向，副坦保持第二仇恨。擊退時不要讓龍頭掃向團隊。", "空中階段", "起飛後分散，深呼吸橫向跑出路徑。", "約65%起飛，儘量間隔8至10碼。看清龍的位置和朝向，等殘火消失再穿過。", "落地階段", "落地先讓坦克接穩，安排反恐，再恢復輸出。", "約40%落地，恢復地面站位。提前安排防恐結界或戰慄圖騰，恐懼後避開裂縫。", "主坦靠牆，副坦維持第二仇恨。空中接雛龍，落地立即確認目標。", "從側腹輸出。起飛幫清雛龍，不要追進龍蛋區。", "起飛持續打龍，深呼吸優先躲。落地前檢查仇恨。", "空中補火球目標。落地前安排主坦防恐，恐懼後先恢復坦克治療。"},
    enUS={"Onyxia", "Ground phase", "Tank against the wall. Everyone else use the flanks, away from head and tail.", "Keep the head fixed and a second tank next on threat. Avoid turning the dragon after knockbacks.", "Air phase", "Spread on takeoff. Move sideways out of Deep Breath.", "Around 65%, spread 8–10 yards where possible. Find the dragon, leave the breath lane and wait for fire to fade.", "Landing", "Let the tank secure the landing. Cover fear before resuming damage.", "Around 40%, return to the flanks. Plan Fear Ward or Tremor Totem and avoid fissures after fears.", "Tank at the wall and maintain a threat backup. Collect whelps and secure the landing.", "Attack the flanks. Clear whelps during flight without entering the eggs.", "Keep damage on the airborne boss. Dodge breath first and check threat before landing.", "Heal fireball targets. Protect the tank from fear and recover tank healing first."},
  },
}

-- Tank brief: suggested assignments, handoff triggers and recovery. Same sources as above.
FLT.RaidTankBrief = {
  ["Chillhowl"]={icons={6,5,3},
    zhCN={"双坦轮换 · 看承伤", "双坦轮流扛，尽量平衡刺骨严寒层数。", "换坦不会清层，每层使下一次霜冻重击多造成2%伤害。", "下一击有危险就喊换，副坦提前接。", "看血量和减伤余量，不要硬等固定层数。接手后报一声，让治疗转目标。", "两坦都要跑出20码，猛击后再接回。", "沿场边移动，把残冰留在身后，给下一轮留出空地。"},
    zhTW={"雙坦輪換 · 看承傷", "雙坦輪流扛，儘量平衡刺骨嚴寒層數。", "換坦不會清層，每層使下一次霜凍重擊多造成2%傷害。", "下一擊有危險就喊換，副坦提前接。", "看血量和減傷餘量，不要硬等固定層數。接手後報一聲，讓治療轉目標。", "兩坦都要跑出20碼，猛擊後再接回。", "沿場邊移動，把殘冰留在身後，給下一輪留出空地。"},
    enUS={"Two tanks · swap on damage", "Two tanks alternate to balance Bitter Cold.", "Stacks persist. Each stack adds 2% to the next Rime Slam.", "Call a swap before the next slam becomes lethal.", "Use health and cooldowns, not a fixed count. Confirm the swap so healers switch.", "Both tanks run beyond 20 yards. Re-engage after the smash.", "Move along the edge so the next pull has a clear escape lane."},
  },
  ["Khalith the Dreadspinner"]={icons={3,2,1},
    zhCN={"一坦拉大蜘蛛 · 不轮换", "主坦拉大蜘蛛，小蜘蛛点谁谁跑。", "小蜘蛛不按常规仇恨追人，副坦不用反复嘲讽它。", "大蜘蛛别挡风筝路线，给被追的人让路。", "有人被追时稳住大蜘蛛，不跟着小蜘蛛全场跑。", "恐怖穿刺读条开减伤，提醒治疗补坦。", "毒伤快到时先抬满血，避免穿刺和全团毒伤连续命中。"},
    zhTW={"一坦拉大蜘蛛 · 不輪換", "主坦拉大蜘蛛，小蜘蛛點誰誰跑。", "小蜘蛛不按常規仇恨追人，副坦不用反覆嘲諷它。", "大蜘蛛別擋風箏路線，給被追的人讓路。", "有人被追時穩住大蜘蛛，不跟着小蜘蛛全場跑。", "恐怖穿刺讀條開減傷，提醒治療補坦。", "毒傷快到時先抬滿血，避免穿刺和全團毒傷連續命中。"},
    enUS={"One tank · no rotation", "Tank Arrax. Whoever Khalith fixates must kite.", "Khalith follows its fixate. Do not waste taunts trying to force a swap.", "Keep Arrax clear of the kite lane.", "Hold the large spider steady instead of chasing the small one.", "Mitigate Dreadful Pierce and call for a tank heal.", "Top off before Blight overlaps the tank hit."},
  },
  ["Elder Tangleclaw"]={icons={3,2,3},
    zhCN={"一坦可打 · 副坦接怪", "主坦全程拉长者，图腾出现不用换坦。", "有副坦就分担元素，单坦则提前预留群体仇恨技能。", "大地图腾出元素，先把它们从治疗身边接走。", "把元素带到输出方便转火的位置，不要让远程为了打怪挤在一起。", "风图腾还在时注意连续普攻，提前开减伤。", "主坦掉血变快时喊集火风图腾，别等残血才交技能。"},
    zhTW={"一坦可打 · 副坦接怪", "主坦全程拉長者，圖騰出現不用換坦。", "有副坦就分擔元素，單坦則提前預留羣體仇恨技能。", "大地圖騰出元素，先把它們從治療身邊接走。", "把元素帶到輸出方便轉火的位置，不要讓遠程爲了打怪擠在一起。", "風圖騰還在時注意連續普攻，提前開減傷。", "主坦掉血變快時喊集火風圖騰，別等殘血才交技能。"},
    enUS={"One tank viable · adds", "Stay on the elder. Totems do not trigger a swap.", "With a second tank, split off the adds. Solo tanks should save area threat.", "Pick up earth adds before they reach healers.", "Bring them into reach without forcing ranged players to stack.", "Use mitigation as wind boosts attack speed.", "Call focus on the wind totem if swings start overwhelming heals."},
  },
  ["Well of Sorrow"]={icons={3,2,1},
    zhCN={"单坦可打 · 无固定换坦", "主坦全程拉悲伤之井，水压重击不用换坦。", "重击直接打当前坦克，不是叠层换坦技能。血量低时提前开减伤。", "有副坦就让副坦接泪滴；单坦自己兼接。", "泪滴出现先接住，别让它们追治疗。拉到队友方便踩绿水的位置再击杀。", "绿水只清压倒性能量，不清水压重击。", "谁带层数谁离队友至少8码，再踩泪滴死后留下的绿水。没有层数不用为清层离开首领。"},
    zhTW={"單坦可打 · 無固定換坦", "主坦全程拉悲傷之井，水壓重擊不用換坦。", "重擊直接打當前坦克，不是疊層換坦技能。血量低時提前開減傷。", "有副坦就讓副坦接淚滴；單坦自己兼接。", "淚滴出現先接住，別讓它們追治療。拉到隊友方便踩綠水的位置再擊殺。", "綠水只清壓倒性能量，不清水壓重擊。", "誰帶層數誰離隊友至少8碼，再踩淚滴死後留下的綠水。沒有層數不用爲清層離開首領。"},
    enUS={"One tank viable · no swap", "Stay on the Well. No swap for Hydraulic Press.", "Press is a direct tank hit, not a stacking swap mechanic. Mitigate if low.", "Off-tank take Tears. Solo tank picks up both.", "Intercept Tears before they hit healers. Kill them where the raid can reach their pools.", "Green pools clear Power Overwhelming, not Hydraulic Press.", "Carriers move 8 yards clear and use a dead Tear's pool. Without stacks, stay on the boss."},
  },
  ["Amethrax"]={icons={1,1,1},
    zhCN={"双坦 · 每次重击后换", "双坦轮换，当前坦背靠墙，副坦避开正面。", "正面重击会击退。先约好接手位置，避免两坦一起吃。", "水晶重击命中后，副坦立即嘲讽。", "别在读条中抢嘲。原坦确认首领转目标后离开正面，下次重击后再接回来。", "重击前开减伤，接手后保持首领背对团队。", "若副坦没有就位，立刻喊外部减伤，别默默硬吃第二击。"},
    zhTW={"雙坦 · 每次重擊後換", "雙坦輪換，當前坦背靠牆，副坦避開正面。", "正面重擊會擊退。先約好接手位置，避免兩坦一起喫。", "水晶重擊命中後，副坦立即嘲諷。", "別在讀條中搶嘲。原坦確認首領轉目標後離開正面，下次重擊後再接回來。", "重擊前開減傷，接手後保持首領背對團隊。", "若副坦沒有就位，立刻喊外部減傷，別默默硬喫第二擊。"},
    enUS={"Two tanks · swap every hit", "Two tanks. Active tank against the wall, backup clear of the cone.", "Agree on a pickup point so the knockback does not hit both tanks.", "Taunt immediately after each Crystal Breaker lands.", "Do not taunt mid-cast. Once the target changes, step aside until the next impact.", "Mitigate before impact. Keep the cone away from the raid.", "If the backup is late, call for external help before another hit."},
  },
  ["Bandalar"]={icons={3,2,1},
    zhCN={"双坦分工 · 不轮换", "主坦拉首领，副坦专接树人。", "没有固定换坦要求。主坦让正面挥砍始终朝外。", "副坦每波接齐树人，带到首领侧面。", "从侧面靠近，别穿过正面挥砍，也别挡天怒撤离路线。", "天怒点名的人出队，主坦别跟着转头。", "副坦接怪时先保护治疗，再把树人集中起来。"},
    zhTW={"雙坦分工 · 不輪換", "主坦拉首領，副坦專接樹人。", "沒有固定換坦要求。主坦讓正面揮砍始終朝外。", "副坦每波接齊樹人，帶到首領側面。", "從側面靠近，別穿過正面揮砍，也別擋天怒撤離路線。", "天怒點名的人出隊，主坦別跟着轉頭。", "副坦接怪時先保護治療，再把樹人集中起來。"},
    enUS={"Two tanks · split duties", "Main tank on Bandalar. Off-tank take Treants.", "No scheduled swap. Face Wild Slash away.", "Gather each wave on the boss's flank.", "Avoid the frontal and leave exits for marked players.", "Hold facing while marks move out.", "Secure loose adds on healers before grouping the wave."},
  },
  ["Ancient of Decay"]={icons={2,2,1},
    zhCN={"建议双坦 · 吐息后换", "建议双坦，正面朝外，副坦先避开吐息。", "吐息会降低受到的治疗，别让两坦同时带上减疗。", "建议每次腐烂吐息结束后换坦。", "这是实战打法，不是固定层数。新坦接住后保持原朝向，原坦检查减疗剩余时间。", "带减疗时补减伤，躲孢子别转头扫团。", "下一次接手时若减疗还在，提前告知治疗。"},
    zhTW={"建議雙坦 · 吐息後換", "建議雙坦，正面朝外，副坦先避開吐息。", "吐息會降低受到的治療，別讓兩坦同時帶上減療。", "建議每次腐爛吐息結束後換坦。", "這是實戰打法，不是固定層數。新坦接住後保持原朝向，原坦檢查減療剩餘時間。", "帶減療時補減傷，躲孢子別轉頭掃團。", "下一次接手時若減療還在，提前告知治療。"},
    enUS={"Two tanks suggested · breath", "Use two tanks. Face out and keep the backup clear.", "Avoid sharing the healing penalty.", "Suggested swap after each Rotting Breath.", "This is a strategy, not a stack rule. Hold facing and check the outgoing tank's debuff.", "Mitigate through reduced healing. Sidestep spores.", "Warn healers if the penalty persists into your next turn."},
  },
  ["Time-Lost Battalion"]={icons={1,2,3},
    zhCN={"多目标 · 分配三只", "开怪前给三只首领逐一分配坦克。", "没有核实固定人数。双坦开荒时明确谁兼拉两只，扛不住就拆开。", "巨石击退后各自确认目标，不按层数换。", "提前约好哪个目标由谁兜底，别两人抢同一只。", "雪崩前先稳住血量，兼拉两只的坦克开减伤。", "同时有近战和团伤时提前喊外部减伤。"},
    zhTW={"多目標 · 分配三隻", "開怪前給三隻首領逐一分配坦克。", "沒有核實固定人數。雙坦開荒時明確誰兼拉兩隻，扛不住就拆開。", "巨石擊退後各自確認目標，不按層數換。", "提前約好哪個目標由誰兜底，別兩人搶同一只。", "雪崩前先穩住血量，兼拉兩隻的坦克開減傷。", "同時有近戰和團傷時提前喊外部減傷。"},
    enUS={"Assign all three enemies", "Assign a tank to each of the three targets.", "No fixed count verified. With two tanks, name who doubles up and split if necessary.", "Recheck your assigned target after knockback.", "Agree on backup coverage to avoid double taunts.", "Cover the double tank during Avalanche Wave.", "Call for help before melee overlaps the raid hit."},
  },
  ["Sylvestris Dusksong"]={icons={1,2,3},
    zhCN={"双目标 · 无固定轮换", "建议双坦分别照看骑手和坐骑。", "共享血量不代表共享仇恨，开怪先看两个目标都在打谁。", "箭雨横移躲避，不用因为换位置互嘲。", "两坦事先约好移动方向，避免把弹射带到人群。", "蓄力射击点到谁，谁提前开减伤。", "读条期间提醒治疗，流血重叠时再要外部减伤。"},
    zhTW={"雙目標 · 無固定輪換", "建議雙坦分別照看騎手和坐騎。", "共享血量不代表共享仇恨，開怪先看兩個目標都在打誰。", "箭雨橫移躲避，不用因爲換位置互嘲。", "兩坦事先約好移動方向，避免把彈射帶到人羣。", "蓄力射擊點到誰，誰提前開減傷。", "讀條期間提醒治療，流血重疊時再要外部減傷。"},
    enUS={"Two targets · no fixed swap", "Assign coverage for rider and mount.", "Shared health does not guarantee shared threat. Check both targets.", "Sidestep arrows without trading targets.", "Plan movement so Ricochet does not chain through the group.", "Mitigate Charged Shot on its current target.", "Call the cast early and request help for bleed overlaps."},
  },
  ["Old Gloomlurker"]={icons={3,2,1},
    zhCN={"双坦 · 清仇恨立即接", "两坦都要能接首领，副坦留在嘲讽范围内。", "恐魔需要拉远，提前分好拉怪和接首领的人，必要时另派一坦。", "哀恸重击击退并清仇恨，另一坦马上接！", "看重击命中，不看层数。原坦回来后转为下一轮接手。", "恐魔拉离首领，别带回来一起打。", "靠近首领会回血，负责接首领的人别追进雾里。"},
    zhTW={"雙坦 · 清仇恨立即接", "兩坦都要能接首領，副坦留在嘲諷範圍內。", "恐魔需要拉遠，提前分好拉怪和接首領的人，必要時另派一坦。", "哀慟重擊擊退並清仇恨，另一坦馬上接！", "看重擊命中，不看層數。原坦回來後轉爲下一輪接手。", "恐魔拉離首領，別帶回來一起打。", "靠近首領會回血，負責接首領的人別追進霧裏。"},
    enUS={"Two tanks · threat reset", "Keep a second tank within pickup range.", "Arrange separate add coverage if distance prevents a timely pickup.", "Pick up the boss immediately after Mournful Blow wipes threat!", "Swap on impact, not stacks. The displaced tank returns as backup.", "Keep the Horror away from the boss.", "Proximity heals the add. The backup tank must stay near the boss."},
  },
  ["Gharalis the Abyssal"]={icons={3,1,2},
    zhCN={"双坦分拉 · 卡瑟里斯登场", "主坦拉加拉利斯，副坦预留接怪技能。", "副坦的主要任务是接第二个首领，不是看到流血就嘲主坦的怪。", "卡瑟里斯出现，副坦直接接住她。", "主坦继续稳住原目标。确认两只都有人拉，再调整位置。", "主坦撕咬前开减伤，哀嚎前抬满血。", "撕咬后还有流血，治疗被控前提前要保护。"},
    zhTW={"雙坦分拉 · 卡瑟里斯登場", "主坦拉加拉利斯，副坦預留接怪技能。", "副坦的主要任務是接第二個首領，不是看到流血就嘲主坦的怪。", "卡瑟里斯出現，副坦直接接住她。", "主坦繼續穩住原目標。確認兩隻都有人拉，再調整位置。", "主坦撕咬前開減傷，哀嚎前抬滿血。", "撕咬後還有流血，治療被控前提前要保護。"},
    enUS={"Two tanks · split bosses", "Hold Gharalis and reserve a pickup for Kathris.", "Cover the second boss rather than automatically swapping on a bleed.", "Off-tank take Kathris as soon as she appears.", "Keep Gharalis steady until both targets are secured.", "Mitigate Vicious Bite and top off before the stun.", "The bite leaves a bleed. Ask for coverage before healers are stunned."},
  },
  ["Kathris the Haunted"]={icons={1,3,2},
    zhCN={"主坦稳位 · 无固定轮换", "这一战主坦单独拉卡瑟里斯，别追灵魂。", "这里是她的独立战斗。先让输出有足够距离拦截回归的灵魂。", "恐惧前安排解控，失位后先稳住首领。", "没有确认固定换坦点。副坦可在主坦失控且首领转目标时兜底。", "灵魂快靠近时别把首领往它们身边拉。", "若灵魂漏进来，留意团队掉血和自身血线，减少治疗压力。"},
    zhTW={"主坦穩位 · 無固定輪換", "這一戰主坦單獨拉卡瑟里斯，別追靈魂。", "這裏是她的獨立戰鬥。先讓輸出有足夠距離攔截迴歸的靈魂。", "恐懼前安排解控，失位後先穩住首領。", "沒有確認固定換坦點。副坦可在主坦失控且首領轉目標時兜底。", "靈魂快靠近時別把首領往它們身邊拉。", "若靈魂漏進來，留意團隊掉血和自身血線，減少治療壓力。"},
    enUS={"Hold position · no set swap", "Hold Kathris still. Do not chase souls.", "In her own encounter, leave room for DPS to intercept returning souls.", "Prepare fear protection and recover positioning.", "No scheduled swap. Back up a feared tank if the boss changes targets.", "Keep the boss away from incoming souls.", "If one gets through, mitigate while healers recover the raid."},
  },
  ["Elder Minderel"]={icons={1,2,3},
    zhCN={"多目标 · 主副坦分工", "建议主坦拉长者，副坦接卫兵。", "开怪标记猎手，点名谁负责剩余目标，别漏怪打治疗。", "熊狂暴先控或风筝，不是换坦信号。", "能减速或击晕就先控，别把熊带过远程人群。", "结晶时稳住卫兵，给火焰输出留窗口。", "不要为了追首领伤害把卫兵拖到治疗身边。"},
    zhTW={"多目標 · 主副坦分工", "建議主坦拉長者，副坦接衛兵。", "開怪標記獵手，點名誰負責剩餘目標，別漏怪打治療。", "熊狂暴先控或風箏，不是換坦信號。", "能減速或擊暈就先控，別把熊帶過遠程人羣。", "結晶時穩住衛兵，給火焰輸出留窗口。", "不要爲了追首領傷害把衛兵拖到治療身邊。"},
    enUS={"Split boss and guards", "Main tank on Minderel. Off-tank take Sentinels.", "Assign Huntresses as well. Cover loose mobs before they reach healers.", "Control or kite the enraged bear. No automatic swap.", "Slow or stun if possible. Keep the kite path clear of ranged.", "Keep guards controlled during Crystallize.", "Keep guards away from healers during the damage window."},
  },
  ["Anara Chillwind"]={icons={3,1,2},
    zhCN={"主坦带位 · 无固定换坦", "主坦把首领放在四周能跑开的位置。", "暂未见固定换坦要求。副坦如在场，留意击退后的临时接手。", "奇点读条就撤，别等另一坦来嘲。", "以首领脚下为危险中心。结束后确认空地，再把首领稳住。", "击退前看背后，远离已放下的印记。", "不要把下一轮撤离路线堵在星体和虚空之间。"},
    zhTW={"主坦帶位 · 無固定換坦", "主坦把首領放在四周能跑開的位置。", "暫未見固定換坦要求。副坦如在場，留意擊退後的臨時接手。", "奇點讀條就撤，別等另一坦來嘲。", "以首領腳下爲危險中心。結束後確認空地，再把首領穩住。", "擊退前看背後，遠離已放下的印記。", "不要把下一輪撤離路線堵在星體和虛空之間。"},
    enUS={"One lead tank · movement", "Tank Anara with exits on every side.", "No fixed swap identified. A backup can cover displacements.", "Run on Singularity. Do not wait for a taunt.", "Move clear of the boss's position. Reset on safe ground afterward.", "Keep dropped hazards out of your knockback path.", "Keep the next escape lane clear of stars and voids."},
  },
  ["Tracker Stillwind"]={icons={3,3,2},
    zhCN={"双坦轮换 · 看破甲", "两坦轮换，首领侧朝团队外。", "先约好接手点，副坦避开陷阱，随时能嘲到首领。", "穿刺护甲生效，未破甲的坦克准备接手。", "先确认自己减益已消。不要把单次录像的层数当硬要求，两人都有破甲就喊减伤。", "接手后保持朝向，别把多重射击扫向团队。", "原坦退出扇形时先看脚下，别为了躲箭踩陷阱。"},
    zhTW={"雙坦輪換 · 看破甲", "兩坦輪換，首領側朝團隊外。", "先約好接手點，副坦避開陷阱，隨時能嘲到首領。", "穿刺護甲生效，未破甲的坦克準備接手。", "先確認自己減益已消。不要把單次錄像的層數當硬要求，兩人都有破甲就喊減傷。", "接手後保持朝向，別把多重射擊掃向團隊。", "原坦退出扇形時先看腳下，別爲了躲箭踩陷阱。"},
    enUS={"Two tanks · armor debuff", "Rotate two tanks and face the cone away.", "Pick a trap-free swap point within taunt range.", "Clean tank take over on Pierce Armor.", "Check your own debuff first. No universal stack count. Call mitigation if both are exposed.", "Preserve facing after the swap. Keep the volley away.", "Check traps before leaving the cone."},
  },
  ["Council of Thorns"]={icons={1,1,2},
    zhCN={"多坦分怪 · 不按层换", "四名议员逐一分配，重击高的分开拉。", "先确认各坦负责谁，再按承伤调整人数，别让一人同时吃多次重殴。", "树人出现由指定坦克接走，不要全团互嘲。", "没有固定换坦顺序。只在某坦压力过大时，点名接走其中一只。", "飓风先走出范围，移动时开减伤。", "多只怪同时跟过来时别背对它们直跑，确认治疗能跟上。"},
    zhTW={"多坦分怪 · 不按層換", "四名議員逐一分配，重擊高的分開拉。", "先確認各坦負責誰，再按承傷調整人數，別讓一人同時喫多次重毆。", "樹人出現由指定坦克接走，不要全團互嘲。", "沒有固定換坦順序。只在某坦壓力過大時，點名接走其中一隻。", "颶風先走出範圍，移動時開減傷。", "多隻怪同時跟過來時別背對它們直跑，確認治療能跟上。"},
    enUS={"Split targets · no stack rule", "Assign all four druids. Split the hardest hitters.", "Size tank coverage to incoming damage. Avoid overlapping heavy swings on one tank.", "Assigned add tank pick up Treants.", "No timed swap. Name the specific target to peel if a tank is overloaded.", "Leave Hurricane and mitigate while moving.", "Keep enemies in front while moving and stay in healer range."},
  },
  ["The Wild King"]={icons={2,1,2},
    zhCN={"撕裂减疗 · 预排减伤", "主坦拉王，开怪前排好每轮撕裂减伤。", "撕裂会流血并降低治疗效果。未确认强制换坦层数。", "撕裂前喊保护，减伤空档由副坦准备接。", "这是应急交接，嘲讽不会清掉原坦流血。换后治疗仍要照顾原坦。", "变形先看朝向，避开吸收水池。", "梦陨期间治疗忙于团刷，提前通报自己是否还有减伤。"},
    zhTW={"撕裂減療 · 預排減傷", "主坦拉王，開怪前排好每輪撕裂減傷。", "撕裂會流血並降低治療效果。未確認強制換坦層數。", "撕裂前喊保護，減傷空檔由副坦準備接。", "這是應急交接，嘲諷不會清掉原坦流血。換後治療仍要照顧原坦。", "變形先看朝向，避開吸收水池。", "夢隕期間治療忙於團刷，提前通報自己是否還有減傷。"},
    enUS={"Laceration · plan cooldowns", "Assign a tank cooldown for each Dire Laceration.", "The bleed reduces healing. No mandatory stack threshold is verified.", "Call for an external before the hit. Backup ready if needed.", "A handoff does not clear the bleed. Keep healing the previous tank.", "Check facing on form changes and leave pools.", "Call remaining cooldowns while healers cover Dreamfall."},
  },
  ["Nythus the Dreambound"]={icons={1,2,3},
    zhCN={"吐息后易伤 · 看承伤", "主坦稳住龙头，吐息朝外。", "没有核实必须几层换坦。安排副坦时提前约定谁接下一轮。", "吐息后自然易伤，立刻覆盖减伤。", "持续团伤也会打到原坦。即使交接，原坦仍需治疗，不能靠嘲讽清易伤。", "昏迷易伤结束前回到坦位。", "爆发期间别挤到远程组，恢复攻击前确认朝向和治疗距离。"},
    zhTW={"吐息後易傷 · 看承傷", "主坦穩住龍頭，吐息朝外。", "沒有核實必須幾層換坦。安排副坦時提前約定誰接下一輪。", "吐息後自然易傷，立刻覆蓋減傷。", "持續團傷也會打到原坦。即使交接，原坦仍需治療，不能靠嘲諷清易傷。", "昏迷易傷結束前回到坦位。", "爆發期間別擠到遠程組，恢復攻擊前確認朝向和治療距離。"},
    enUS={"Breath · cover vulnerability", "Face the breath away from the raid.", "No verified stack rule. If rotating, agree on the next pickup.", "Cover the Nature vulnerability after breath.", "Raid damage still hits the former tank. Swapping does not remove vulnerability.", "Get back in position before the stun ends.", "Check facing and healing range before the boss resumes attacking."},
  },
  ["Onyxia"]={icons={1,2,3},
    zhCN={"主坦稳龙头 · 副坦保仇恨", "主坦背靠墙，副坦保持第二仇恨。", "地面阶段不按层数换坦。主坦吃击退掉仇恨时，由副坦稳住龙头。", "起飞后分边接雏龙，别进龙蛋区。", "约65%起飞。先保护治疗，深呼吸来时带着雏龙离开路径。", "约40%落地，主坦重新接龙，副坦收尾。", "先确认仇恨再让输出开打。提前安排防恐，恐惧结束后立即检查龙头方向。"},
    zhTW={"主坦穩龍頭 · 副坦保仇恨", "主坦背靠牆，副坦保持第二仇恨。", "地面階段不按層數換坦。主坦喫擊退掉仇恨時，由副坦穩住龍頭。", "起飛後分邊接雛龍，別進龍蛋區。", "約65%起飛。先保護治療，深呼吸來時帶着雛龍離開路徑。", "約40%落地，主坦重新接龍，副坦收尾。", "先確認仇恨再讓輸出開打。提前安排防恐，恐懼結束後立即檢查龍頭方向。"},
    enUS={"Lead tank + threat backup", "Main tank back to wall. Off-tank stay second on threat.", "No stack swap. Cover threat loss after Wing Buffet without turning the dragon.", "Split whelp pickups on takeoff. Stay out of the eggs.", "At roughly 65%, cover healers and move adds out of the breath lane.", "Main tank secure the landing around 40%. Backup finish adds.", "Confirm threat before DPS resumes. Plan fear protection and check facing after fears."},
  },
}

-- https://www.method.gg/wow-forever/raids/the-barrow-deeps/dellynar-songwood
FLT.RaidTactics["barrow:Del'lynar Songwood"] = {source="Method", reviewed="2026-12-18", preview=false, ids={1297881, 1297898, 1295641}, shapes={"intercept", "out", "spread"}, order={1, 3, 2, 1},
  zhCN={"德琳娜·歌木", "奥术宝珠", "两组轮流分摊，每次接球后换坦。", "当前坦后退，本组至少三人站在首领和坦克之间拦球。易伤持续30秒，别连续接球。", "无情推进", "提前回中场，看清方向再穿到对面。", "跑位前让出通道，别在场边被逼进死角。", "奥术瀑流", "镜像闪现后马上离开落点。", "坦克将首领拉离镜像，等范围伤害结束再回去。", "每颗球后换坦，接手的人带自己那组分摊。", "跟组接球，镜像贴脸就撤，等坦克带开再打。", "留出横穿场地的路线，符文风暴点名开自保。", "分组预抬接球组，符文风暴点名优先单补。"},
  zhTW={"德琳娜·歌木", "奧術寶珠", "兩組輪流分攤，每次接球後換坦。", "當前坦後退，本組至少三人站在首領和坦克之間攔球。易傷持續30秒，別連續接球。", "無情推進", "提前回中場，看清方向再穿到對面。", "跑位前讓出通道，別在場邊被逼進死角。", "奧術瀑流", "映象閃現後馬上離開落點。", "坦克將首領拉離映象，等範圍傷害結束再回去。", "每顆球後換坦，接手的人帶自己那組分攤。", "跟組接球，映象貼臉就撤，等坦克帶開再打。", "留出橫穿場地的路線，符文風暴點名開自保。", "分組預抬接球組，符文風暴點名優先單補。"},
  enUS={"Del'lynar Songwood", "Arcane Orb", "Alternate soak teams. Swap tanks after every Orb.", "The tank steps back. At least three teammates intercept between boss and tank. Avoid repeat hits during the 30s debuff.", "Inexorable Advance", "Start near center and cross to the safe side.", "Leave a lane open so the push cannot trap you at the wall.", "Arcane Cascade", "Move off the images as soon as they blink in.", "Drag the boss clear and return after the area damage ends.", "Swap after each Orb and bring your own team to soak.", "Soak with your team. Back off images until the tank moves the boss.", "Keep the crossing lane clear. Use a defensive for Runic Tempest.", "Top the next soak team and spot heal Runic Tempest."},
}
FLT.RaidTankBrief["Del'lynar Songwood"] = {icons={1, 1, 3},
  zhCN={"双坦轮换 · 每球一换", "两坦各带一组，先定第一组。", "当前坦后退拉开直线，让本组至少三人在球到达坦克前拦截。", "宝珠伤害结算后副坦嘲讽。", "下一颗由接手坦和他的组分摊，上一组退出。", "镜像落地就把首领带开。", "推进前回中场，穿场后重新确认下一组。"},
  zhTW={"雙坦輪換 · 每球一換", "兩坦各帶一組，先定第一組。", "當前坦後退拉開直線，讓本組至少三人在球到達坦克前攔截。", "寶珠傷害結算後副坦嘲諷。", "下一顆由接手坦和他的組分攤，上一組退出。", "映象落地就把首領帶開。", "推進前回中場，穿場後重新確認下一組。"},
  enUS={"Two tanks · swap every Orb", "Assign a team to each tank and call the first soak.", "Step back so at least three assigned players intercept the Orb before it reaches you.", "Taunt after Orb damage lands.", "The new tank and team take the next Orb. Never soak twice in a row.", "Move the boss away from blinking images.", "Reset near center for Advance and call the next team after crossing."},
}

-- https://www.method.gg/wow-forever/raids/the-barrow-deeps/ravus-and-darlissa
FLT.RaidTactics["barrow:Ravus and Darlissa"] = {source="Method", reviewed="2026-12-18", preview=false, ids={1309016, 1292375, 1292406}, shapes={"dual", "split", "kite"}, order={1, 2, 2, 1},
  zhCN={"拉弗斯与达莉莎", "疯狂之爱", "一坦一只，分别拉到房间两端。", "两边各留治疗。首领靠近会强化，躲地面效果也要保持间距。", "原始吸引", "先晕或减速被控队友，打到半血立刻停手。", "两只首领各控制一名远处的非坦克玩家。让他走到首领身边就会死亡。", "爆裂终曲", "点名去边缘放圈，躲开地面残留的电圈。", "沿墙紧挨旧圈放，给中间留出救人的路线。", "各守一端，重击前开减伤，别追被控玩家。", "站在首领外侧，优先控制身边被魅惑的人。", "两边都要有人能转火，先救离首领最近的队友。", "每侧盯一坦，新星前抬团血，解控后迅速补血。"},
  zhTW={"拉弗斯與達莉莎", "瘋狂之愛", "一坦一隻，分別拉到房間兩端。", "兩邊各留治療。首領靠近會強化，躲地面效果也要保持間距。", "原始吸引", "先暈或減速被控隊友，打到半血立刻停手。", "兩隻首領各控制一名遠處的非坦克玩家。讓他走到首領身邊就會死亡。", "爆裂終曲", "點名去邊緣放圈，躲開地面殘留的電圈。", "沿牆緊挨舊圈放，給中間留出救人的路線。", "各守一端，重擊前開減傷，別追被控玩家。", "站在首領外側，優先控制身邊被魅惑的人。", "兩邊都要有人能轉火，先救離首領最近的隊友。", "每側盯一坦，新星前抬團血，解控後迅速補血。"},
  enUS={"Ravus and Darlissa", "Love Crazed", "One tank per boss. Hold opposite ends of the room.", "Keep a healer on each side. Never bring the bosses together while dodging pools.", "Primal Attraction", "Stun or slow controlled allies and stop damage at half health.", "Each boss charms a distant non-tank. Reaching the boss kills the player and empowers the boss.", "Out With a Bang", "Drop pools at the edge and step clear.", "Place them beside older pools to keep the rescue lane open.", "Hold your end and use mitigation for Ravish. Do not chase charmed players.", "Stand on the outside and stun nearby charmed allies.", "Cover both lanes and rescue whoever is nearest a boss first.", "Cover one tank each. Top up before Nova and heal allies after charm breaks."},
}
FLT.RaidTankBrief["Ravus and Darlissa"] = {icons={1, 2, 3},
  zhCN={"双坦分拉 · 各守一端", "一人拉一只，先约好各自的墙边。", "近战站在外侧，给对面首领点名的人留足行走距离。", "保持分拉，救人时也别把首领拉到一起。", "被控者靠近时帮忙晕住，交给输出打到半血解除。", "重击前轮流用自己的减伤。", "躲地面残留时沿同侧墙移动，别往另一坦靠。"},
  zhTW={"雙坦分拉 · 各守一端", "一人拉一隻，先約好各自的牆邊。", "近戰站在外側，給對面首領點名的人留足行走距離。", "保持分拉，救人時也別把首領拉到一起。", "被控者靠近時幫忙暈住，交給輸出打到半血解除。", "重擊前輪流用自己的減傷。", "躲地面殘留時沿同側牆移動，別往另一坦靠。"},
  enUS={"Two tanks · hold opposite ends", "Assign one boss and one wall per tank.", "Keep melee behind their boss on the outside to lengthen the charm path.", "Keep both bosses apart during rescues.", "Stun a charmed player approaching you while DPS breaks the charm at half health.", "Use defensives before Ravish.", "Shift along your own wall when pools force movement."},
}

-- https://www.method.gg/wow-forever/raids/the-barrow-deeps/sonya-darkhallow
FLT.RaidTactics["barrow:Sonya Darkhallow"] = {source="Method", reviewed="2026-12-18", preview=false, ids={1292387, 1305053, 1285610}, shapes={"swap", "kite", "dual"}, order={1, 3, 2, 1},
  zhCN={"索妮娅·暗谷", "暗影打击", "当前坦背靠墙吃踢，暗影打击命中后换坦。", "踢击紧接暗影打击，接手坦等伤害结算。乌鸦光束点名沿空地跑，别扫人群。", "暗影弹幕", "转阶段外圈集合，首领闪现就一起移动。", "血量降到75%、50%、25%时转阶段。每轮弹幕后避开暗影池，在下一处空地集合。", "复仇化身", "末阶段副坦接化身，输出优先击杀。", "化身存活时两坦在暗影打击后互换目标。击败索妮娅后先别复活她，复活会开启隐藏战。", "背靠墙防击退，打击后换坦，末阶段各拉一只。", "躲完弹幕回集合点，化身出现等接稳再转火。", "光束点名向外带，别横穿队伍。化身优先。", "踢击后预读坦克，弹幕移动时用瞬发，末阶段分看两坦。"},
  zhTW={"索妮婭·暗谷", "暗影打擊", "當前坦背靠牆吃踢，暗影打擊命中後換坦。", "踢擊緊接暗影打擊，接手坦等傷害結算。烏鴉光束點名沿空地跑，別掃人群。", "暗影彈幕", "轉階段外圈集合，首領閃現就一起移動。", "血量降到75%、50%、25%時轉階段。每輪彈幕後避開暗影池，在下一處空地集合。", "復仇化身", "末階段副坦接化身，輸出優先擊殺。", "化身存活時兩坦在暗影打擊後互換目標。擊敗索妮婭後先別復活她，復活會開啟隱藏戰。", "背靠牆防擊退，打擊後換坦，末階段各拉一隻。", "躲完彈幕回集合點，化身出現等接穩再轉火。", "光束點名向外帶，別橫穿隊伍。化身優先。", "踢擊後預讀坦克，彈幕移動時用瞬發，末階段分看兩坦。"},
  enUS={"Sonya Darkhallow", "Shadow Strike", "Back to the wall for Kick. Swap after Shadow Strike hits.", "Wait for the follow-up strike. Kite raven beams through empty space away from allies.", "Shadow Barrage", "Stack on the outer ring and move together on Blink.", "Intermissions occur at 75%, 50% and 25%. Regroup beyond each new shadow pool.", "Avatar of Vengeance", "Off-tank picks up the Avatar. Kill it first.", "Swap both targets after Strike while the Avatar lives. Resurrecting Sonya after the kill starts the secret fight.", "Tank against a wall and swap after Strike. Split targets in the last phase.", "Regroup after Barrage and switch to the Avatar once secured.", "Kite beams away from the stack and burn the Avatar first.", "Precast after Kick, use instants on the move and cover both tanks at the end."},
}
FLT.RaidTankBrief["Sonya Darkhallow"] = {icons={1, 2, 3},
  zhCN={"双坦轮换 · 末段互换", "主坦背靠墙，副坦站到能立即接手的位置。", "击退后别追着坦克跑，等紧接的暗影打击结算。", "每次暗影打击命中后另一坦嘲讽。", "转阶段一起走外圈，闪现就移动，弹幕结束重新集合。", "最后一轮转阶段后副坦接化身。", "化身还在时，打击后两坦同时互嘲目标。化身死后恢复常规换坦。"},
  zhTW={"雙坦輪換 · 末段互換", "主坦背靠牆，副坦站到能立即接手的位置。", "擊退後別追著坦克跑，等緊接的暗影打擊結算。", "每次暗影打擊命中後另一坦嘲諷。", "轉階段一起走外圈，閃現就移動，彈幕結束重新集合。", "最後一輪轉階段後副坦接化身。", "化身還在時，打擊後兩坦同時互嘲目標。化身死後恢復常規換坦。"},
  enUS={"Swap on Strike · trade targets late", "Tank against a wall with the other tank in taunt range.", "Expect a strike immediately after the knockback.", "Taunt after Shadow Strike lands.", "Move together along the edge on Blink. Regroup after each Barrage.", "Off-tank takes the Avatar after the last intermission.", "Trade both targets after Strike until the Avatar dies. Then resume normal swaps."},
}

-- https://www.icy-veins.com/wow-forever/umbrinoth-boss-guide
-- https://www.hotspawn.com/world-of-warcraft/news/barrow-deeps-secret-boss-umbrinoth-wow-forever
FLT.RaidTactics["barrow:Umbrinoth"] = {source="Icy Veins / Hotspawn", reviewed="2026-12-18", preview=false, ids={1295687, 1295704, 1295767}, shapes={"soak", "spread", "kite"}, order={1, 2, 3, 2},
  zhCN={"乌姆布里诺斯", "地狱斩击", "正面集合分摊，别让坦克单吃。", "隐藏战由复活索妮娅触发，先标集合点再复活。每次命中都会提高后续斩击伤害，提前安排减伤。", "末日印记", "点名离队超过3码，确认周围无人立即驱散，限时10秒。", "过期会直接死亡，驱散会炸伤身边队友。指定一名驱散和一名替补，别在人群里群驱。", "混乱印记", "沿外圈放火，远离集合点，留意地狱火。", "印记结束时注意落点。躲开混乱之雨，虚空裂隙开启后及时处理小鬼。", "主坦固定朝向，副坦注意小鬼和地狱火，分摊前报减伤。", "站正面参与分摊，末日点名走侧面，驱散后归队。", "火放外圈，优先清小鬼，避开火雨后回分摊点。", "末日先确认距离再驱散，绝不能过期。斩击前抬满分摊组。"},
  zhTW={"烏姆布里諾斯", "地獄斬擊", "正面集合分攤，別讓坦克單吃。", "隱藏戰由復活索妮婭觸發，先標集合點再復活。每次命中都會提高後續斬擊傷害，提前安排減傷。", "末日印記", "點名離隊超過3碼，確認周圍無人立即驅散，限時10秒。", "過期會直接死亡，驅散會炸傷身邊隊友。指定一名驅散和一名替補，別在人群裡群驅。", "混亂印記", "沿外圈放火，遠離集合點，留意地獄火。", "印記結束時注意落點。躲開混亂之雨，虛空裂隙開啟後及時處理小鬼。", "主坦固定朝向，副坦注意小鬼和地獄火，分攤前報減傷。", "站正面參與分攤，末日點名走側面，驅散後歸隊。", "火放外圈，優先清小鬼，避開火雨後回分攤點。", "末日先確認距離再驅散，絕不能過期。斬擊前抬滿分攤組。"},
  enUS={"Umbrinoth", "Infernal Slash", "Stack in front to share Slash. Never leave the tank alone.", "Regroup before resurrecting Sonya to summon this optional boss. Each hit increases later Slash damage. Plan cooldowns.", "Mark of Doom", "Move beyond 3 yards from allies. Dispel once clear, within 10 seconds.", "Expiry kills the target. Dispelling blasts nearby allies. Assign a dispeller and backup. Avoid mass dispels in the stack.", "Mark of Chaos", "Trail fire along the edge and watch for an Infernal.", "Keep the drop clear of the group. Dodge Rain of Chaos and kill imps from Nether Tear.", "Face the soak team. Off-tank watches adds. Call defensives before Slash.", "Share the frontal. Take Doom out sideways and return after the dispel.", "Trail fire outside, kill imps and regroup after Rain.", "Dispel Doom once isolated, before expiry. Top the soak team before Slash."},
}
FLT.RaidTankBrief["Umbrinoth"] = {icons={1, 1, 3},
  zhCN={"正面分摊 · 副坦照看增援", "集合好再复活索妮娅，主坦让首领面向分摊点。", "先分好末日离队方向和混乱放火路线，保持两条路线分开。", "斩击靠分摊，换坦无法替代分摊。", "注意分摊组的易伤和人数，缺人时提前开减伤并提醒治疗。", "副坦看传送门和场边地狱火。", "小怪靠近治疗时优先接住。主坦别转头追小怪，火雨后重新对准集合点。"},
  zhTW={"正面分攤 · 副坦照看增援", "集合好再復活索妮婭，主坦讓首領面向分攤點。", "先分好末日離隊方向和混亂放火路線，保持兩條路線分開。", "斬擊靠分攤，換坦無法替代分攤。", "注意分攤組的易傷和人數，缺人時提前開減傷並提醒治療。", "副坦看傳送門和場邊地獄火。", "小怪靠近治療時優先接住。主坦別轉頭追小怪，火雨後重新對準集合點。"},
  enUS={"Frontal soak · cover adds", "Regroup before reviving Sonya. Face the boss toward the soak marker.", "Set separate routes for Doom and Chaos before pulling.", "A taunt cannot replace the frontal soak.", "Check vulnerability and soak numbers. Call mitigation early if players are missing.", "Off-tank watches portals and Infernals.", "Pick up adds near healers. Keep the boss facing the stack and reset after Rain."},
}
