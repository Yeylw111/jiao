--[[ This file is protected by ylw ]]
local lOn={}
lOn[1],lOn[2],lOn[3]=string.byte,string.char,table.concat
lOn[4]=(function()
local ok,f=pcall(function() return bit32.bxor end)
if ok and type(f)=="function" then return f end
return function(a,b)
local r,q=0,1
for i=1,8 do
local x,y=a%2,b%2
if x~=y then r=r+q end
a,b,q=(a-x)//2,(b-y)//2,q*2
end
return r
end
end)()
lOn[6]=function(s)
local h=0
for i=1,#s do h=(h*131+lOn[1](s,i))%0x100000000 end
return h%0x100000000
end
lOn[5]={}
do local t="DsfzeGWYXARctqVb" for i=1,#t do lOn[5][lOn[1](t,i)]=i-1 end end
lOn[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=lOn[2](lOn[4](lOn[5][lOn[1](s,i*2-1)]*16+lOn[5][lOn[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=lOn[2]((lOn[5][lOn[1](s,i*2-1)]*16+lOn[5][lOn[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=lOn[4](lOn[5][lOn[1](s,i*2-1)]*16+lOn[5][lOn[1](s,i*2)],(k*j)%256) o[j]=lOn[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=lOn[2]((lOn[5][lOn[1](s,i*2-1)]*16+lOn[5][lOn[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=lOn[2](lOn[4](lOn[5][lOn[1](s,i*2-1)]*16+lOn[5][lOn[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=lOn[5][lOn[1](s,i*2-1)]*16+lOn[5][lOn[1](s,i*2)] o[j]=lOn[2]((255-((e-(k+j*9)%256))%256)) end
end
return lOn[3](o)
end
lOn[9]=function(gJk,_JR,...)
local oO={}
local _ZT0=0
local ss={...}
local _XU=1
while _XU<=#gJk do
local Cli=gJk[_XU]
if Cli==18 then _XU=_XU+1 _ZT0=_ZT0+1 oO[_ZT0]=_JR[gJk[_XU]]
elseif Cli==5 then _XU=_XU+1 _ZT0=_ZT0+1 oO[_ZT0]=ss[gJk[_XU]]
elseif Cli==16 then _ZT0=_ZT0-1 oO[_ZT0]=oO[_ZT0]+oO[_ZT0+1]
elseif Cli==11 then _ZT0=_ZT0-1 oO[_ZT0]=oO[_ZT0]-oO[_ZT0+1]
elseif Cli==4 then _ZT0=_ZT0-1 oO[_ZT0]=oO[_ZT0]*oO[_ZT0+1]
elseif Cli==14 then _ZT0=_ZT0-1 oO[_ZT0]=oO[_ZT0]/oO[_ZT0+1]
elseif Cli==3 then _ZT0=_ZT0-1 oO[_ZT0]=oO[_ZT0]%oO[_ZT0+1]
elseif Cli==9 then _ZT0=_ZT0-1 oO[_ZT0]=oO[_ZT0]//oO[_ZT0+1]
elseif Cli==2 then _ZT0=_ZT0-1 oO[_ZT0]=oO[_ZT0]^oO[_ZT0+1]
elseif Cli==13 then _ZT0=_ZT0-1 oO[_ZT0]=oO[_ZT0]..oO[_ZT0+1]
elseif Cli==15 then _ZT0=_ZT0-1 oO[_ZT0]=oO[_ZT0]==oO[_ZT0+1]
elseif Cli==12 then _ZT0=_ZT0-1 oO[_ZT0]=oO[_ZT0]~=oO[_ZT0+1]
elseif Cli==10 then _ZT0=_ZT0-1 oO[_ZT0]=oO[_ZT0]<oO[_ZT0+1]
elseif Cli==1 then _ZT0=_ZT0-1 oO[_ZT0]=oO[_ZT0]<=oO[_ZT0+1]
elseif Cli==17 then _ZT0=_ZT0-1 oO[_ZT0]=oO[_ZT0]>oO[_ZT0+1]
elseif Cli==19 then _ZT0=_ZT0-1 oO[_ZT0]=oO[_ZT0]>=oO[_ZT0+1]
elseif Cli==6 then oO[_ZT0]=-oO[_ZT0]
elseif Cli==8 then oO[_ZT0]=not oO[_ZT0]
elseif Cli==7 then oO[_ZT0]=#oO[_ZT0]
end
_XU=_XU+1
end
return oO[_ZT0]
end
do
local ok3,b=pcall(function() return lOn[1]("A",1)==65 and lOn[2](66)=="B" and lOn[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xa4e1) end
end
lOn[10]={"952b368445ca2dc28c775fa7a88","deb83bbb31ea98ae8","b3bcf465697612a7d8","e59e405e054d43","07ec067d253533"}
if lOn[6](lOn[10][1])~=2872604188 or lOn[6](lOn[10][2])~=3394688741 or lOn[6](lOn[10][3])~=1711203600 or lOn[6](lOn[10][4])~=3551824136 or lOn[6](lOn[10][5])~=479877669 then error(0xc654) end;
local nGER=_G
if(((3295*3650+2)%92)>=0x5c)then end
if type(getgenv)==((lOn[7]("zqzYfRfVsWsRsRDe",(0x97),2)))then
local _wsca,mB69j=pcall(getgenv)
if _wsca and type(mB69j)==((lOn[7]("VtqeqDqGtA",(0x83),4)))then
nGER=mB69j
end
end
if lOn[6](lOn[10][1])~=2872604188 then error(0x1f49) end
local _gSpr=nGER.LeifYe
if(((1058*2301+6)%75)>=0x4b)then end
local _qA8O=(_gSpr and _gSpr.Window)or nGER.Window
if lOn[6](lOn[10][2])~=3394688741 then error(0x826f) end
if not _qA8O then
warn(((lOn[7]("XeYVsGzRzAbYztssqGsXfzteDAVqRYqGbeXVRcqWYfRVAeGYsetVbDcecYVYAXXtXYAYYb",(0xd2),6)) .. (lOn[7]("WDWYseGYWebYfRzsqVfbsstssDqXRWbXbWXVqVRGWAVRVqsqtVtfcqtqbDYcGqDqeGGRbe",(0xd2),6))))
return
end
if(((2022*3779+4)%43)>=0x2b)then end
local lpHhb=(_gSpr and _gSpr.Players)or game:GetService(((lOn[7]("YAGRfffAzXsXDe",(0x1c),1))))
if(((1988*3328+3)%77)>=0x4d)then end
local _ngHsq=(_gSpr and _gSpr.LocalPlayer)or lpHhb.LocalPlayer
local t3o=(_gSpr and _gSpr.RunService)or game:GetService(((lOn[7]("WYeqGGWqfezWzsfzfVzG",(0x99),5))))
local TBlOB=(_gSpr and _gSpr.WindUI)or nGER.WindUI
local v9AMU=_gSpr and _gSpr.Translation
local function SVDc(sScW,...)
if(((1973*46+1)%49)==0x13)then end
if not v9AMU or type(v9AMU[sScW])~=((lOn[7]("XqAcAbAYXzAzAfWV",(0xf4),5)))then
warn(((lOn[7]("qftDVRbcbzcXtfbcAzbAXYeVsGDc",(0xc3),5)) .. (lOn[7]("WsDXsGYeDAzeYtffscessYzceRDb",(0xc3),5)) .. (lOn[7]("zfWefDDzYzsWzVYcfVDYeXsWfsGX",(0xc3),5)) .. (lOn[7]("fWzcWADAfsYVDqfVXsVXtftztcAD",(0xc3),5)) .. (lOn[7]("qDVARbYWfqfzYzsRzcefzcDW",(0xc3),5))))
if(((2759*219+4)%74)==0x3c)then end
return nil
end
if lOn[6](lOn[10][3])~=1711203600 then error(0xbba6) end
local cRZ,e9q=pcall(v9AMU[sScW],...)
if(((1053*3135+3)%57)>=0x39)then end
if not cRZ then
warn(((lOn[7]("tsRqtstDcXWqRsRXYDAWGe",(0x95),4)) .. (lOn[7]("eqfDsYzbDsqVfVqsVzsVtz",(0x95),4)) .. (lOn[7]("DAeWVzsszcVsVszfbRqz",(0x95),4)))..tostring(e9q))
if lOn[6](lOn[10][4])~=3551824136 then error(0x8b5f) end
return nil
end
return e9q
end
local h4q67=(((1+1)==0x1))
if v9AMU and type(v9AMU.IsEnabled)==((lOn[7]("zAezzYfYzzfzfesV",(0x28),4)))then
local hed,zhuR=pcall(v9AMU.IsEnabled)
if(((2091*3282+1)%79)==0x1b)then end
if hed then
h4q67=(lOn[9])({5,1,18,1,15},{((1<2))},zhuR)
end
end
(function()
local YRBUu=game:GetService(((lOn[7]("qzVRVXbGVRVDVW",(0x40),5))))
local _ZH55Y=game:GetService(((lOn[7]("VAsDDRDcbYbcbtqzbDVXVRqXtVtRqf",(0x55),4))))
local BjG={
[((lOn[7]("bsVsYbRDcVWfAXRqeAWqWtfVGGYVsz",(0xf0),6)))]={
Idle=(0x24b9d803-0x132),Idle2=(0x92e775f0-0x6e2d9874),Idle3=(0x4be0014be-0x48937bacc),
Walk=(0x26*0xf76ba4+0x8),Run=(0x24b9ea30-0xce),Jump=(0x14*0x1d61823+0x11),
Fall=(0x26*0xf76a8e+0x10),Swim=((616165109+0x17)-0x17),SwimIdle=(0x21*0x11ce864+0x1b),Climb=(0x10*0x24b9cbd+0x7),
},
[((lOn[7]("WXfbsVYVsAsAYRfXDqebzbsGGezXzf",(0xc5),5)))]={
Idle=(0x1d*0x15939e1+0x1b),Idle2=(0x3d1b148bd-0x3aa95b678),Idle3=(0x34daa179-0x350),
Walk=((656121766+0x17f)-0x17f),Run=(0x20d75c3*0x2+0x2300a8be),Jump=(0x15*0x1dcbdbc+0xa),
Fall=(0x15ff7c446-0x138dc3cb0),Swim=(0x19*0x19076b4+0x15),SwimIdle=(0x17*0x1b349a9+0x6),Climb=((656114359+0x212)-0x212),
},
[((lOn[7]("DbcRqtbsAV",(0x7c),6)) .. (lOn[7]("tzVGqtRAqt",(0x7c),6)) .. (lOn[7]("VqDcRbVGbR",(0x7c),6)) .. (lOn[7]("ssDsAb",(0x7c),6)))]={
Idle=((616088211+0x27b)-0x27b),Idle2=(0x20*0x125c63e+0x17),Idle3=(0x1b*0x1f47315+0x10),
Walk=(0x24b8def0-0x8e),Run=(0x24b8cfc1-0xf),Jump=((616090535+0x375)-0x375),
Fall=(0x18*0x187b297+0x9),Swim=(0x7*0x53ef9e5+0x3),SwimIdle=(0x3bac6181e-0x3960d3e93),Climb=(0x92e2e85c-0x6e2a2e45),
},
[((lOn[7]("VzVVtbeYfVRtcYDDeqqYVstRRGbftc",(0x95),3)))]={
Idle=(0x18e61bf28-0x1621dff40),Idle2=(0x19*0x1c54541+0x14),Idle3=(0x10891ee0*0x2+0x13b51420),
Walk=(0x9*0x4eb1666+0x4),Run=(0x6920f3d1c-0x665cb7822),Jump=(0x1f*0x16d8a5e+0x14),
Fall=((742637151+0x1e2)-0x1e2),Swim=(0x2c43c848-0x1d4),SwimIdle=(0x3cdd340d8-0x3a18f7814),Climb=((742636889+0x29c)-0x29c),
},
[((lOn[7]("AbAbbstDAfqVAXYztYXAXAczYfesAV",(0xb1),2)))]={
Idle=((616006778+0x21d)-0x21d),Idle2=(0x24b78cf8-0x361),Idle3=(0x73a237b7a-0x705470a3c),
Walk=(0x9*0x41466d8+0x8),Run=(0x24b795b4-0x326),Jump=(0x28*0xeafd1f+0x10),
Fall=(0x1a7b3b2*0x2+0x21681983),Swim=(0x24b7983c-0x147),SwimIdle=((616012453+0x325)-0x325),Climb=((616003713+0x233)-0x233),
},
[((lOn[7]("qfYVAXtfXXWqczGzWtRWeVYDAGzYfc",(0xf),4)))]={
Idle=(0x2950b060c-0x2705185b6),Idle2=(0xb*0x356af2a+0x1),Idle3=(0x76f0e7488-0x73a319bf6),
Walk=((616146177+0x199)-0x199),Run=((616140816+0x1d5)-0x1d5),Jump=(0x24b98d36-0x27b),
Fall=(0x26*0xf7683a+0x3),Swim=(0x24b99c58-0x246),SwimIdle=((616144772+0x1f5)-0x1f5),Climb=((616133594+0x160)-0x160),
},
[((lOn[7]("qsVcfcbetGsz",(0x27),2)) .. (lOn[7]("bAqefXbXVssY",(0x27),2)) .. (lOn[7]("qWqWfXbYtAsG",(0x27),2)))]={
Idle=(0x54c2581cb-0x50b916f6c),Idle2=(0xb8ef912*0x2+0x29763112),Idle3=(0x1988c15c*0x2+0xdc89ff3),
Walk=(0x1b*0x2645098+0x2),Run=((1083462077+0x1c2)-0x1c2),Jump=((1083455352+0x21b)-0x21b),
Fall=(0x9d68d72f5-0x995f96972),Swim=(0x1ddd21ef*0x2+0x4da180d),SwimIdle=(0x40946a01-0x1fe),Climb=(0x4093fc00-0x37a),
},
[((lOn[7]("qWYXXVtGWDXqcWGWWbRAGsYzAXzRfV",(0xc),4)))]={
Idle=(0x2ea938d3-0x239),Idle2=(0x5d528e50-0x2ea94728),Idle3=(0x1a*0x23fb2a3+0x16),
Walk=(0x1330f171*0x2+0x8475aef),Run=(0xcf781e2*0x2+0x14ba3790),Jump=(0x28*0x12aa1e7+0x14),
Fall=(0x376907af5-0x347e7311e),Swim=((782844582+0x1fa)-0x1fa),SwimIdle=(0x74a72c850-0x71bc9834e),Climb=(0x5*0x9550cc5+0x4),
},
[((lOn[7]("qsWRVGWbReYXAGADDbYDcXbfRbbGXA",(0xe7),3)))]={
Idle=(0x1e82a2584-0x1b1ec9320),Idle2=(0x363da684-0x1e),Idle3=((1018536639+0x372)-0x372),
Walk=(0x1963898f*0x2+0x376f498),Run=(0x6c7bc3260-0x6917e50cd),Jump=(0x39a19d6e9-0x363dc1590),
Fall=(0x9*0x606d61b+0x3),Swim=(0x363df053-0x2d5),SwimIdle=(0x19f6af15*0x2+0x2509a1f),Climb=(0x21*0x1a4c590+0x1d),
},
[((lOn[7]("eWfYDRGDzczcfeeVWbfqGAWczWGRGt",(0xd6),5)))]={
Idle=(0x1b*0x1ddc4b9+0x8),Idle2=(0x27*0x14ac388+0x10),Idle3=(0xee4f8a*0x2+0x33d9ff33),
Walk=(0x3263d929-0x259),Run=(0x3589cc355-0x326393050),Jump=(0x3263c521-0x1d7),
Fall=(0xb2c4d61*0x2+0x1c0b1d8e),Swim=(0x45493c034-0x4222ff1a6),SwimIdle=(0x1534bc9a*0x2+0x7fa5ac3),Climb=(0x271db79*0x2+0x2d7ff1b4),
},
[((lOn[7]("RzbXqeczVqbqcG",(0x24),5)) .. (lOn[7]("tDbbcXtbqzcbqY",(0x24),5)) .. (lOn[7]("VzRAtGVbcfqWqX",(0x24),5)))]={
Idle=(0x24b91ce6-0x27),Idle2=(0x29504a300-0x2704b7d80),Idle3=(0x34c835db-0x16c),
Walk=(0x4bbe23d8f-0x49728f5e0),Run=(0xf94ce2b*0x2+0x58f96fe),Jump=(0x24b92dcb-0x7e),
Fall=((616108001+0x149)-0x149),Swim=((616119360+0x80)-0x80),SwimIdle=((616120861+0x2a0)-0x2a0),Climb=(0x24b9062c-0x32a),
},
[((lOn[7]("DWWbGcDVGYeRsWYtGsscWccAVDXeXV",(0x6f),5)))]={
Idle=(0x790e78ea6-0x750574e29),Idle2=(0x40908eec-0x36f),Idle3=(0x8311dba80-0x7ef94ccac),
Walk=(0x3848cab*0x2+0x3986e40d),Run=(0x16c2d100*0x2+0x130af132),Jump=(0x1bacb58f*0x2+0x937304a),
Fall=((1083189019+0x25c)-0x25c),Swim=(0x19*0x2952585+0x2),SwimIdle=(0x4090b682-0x144),Climb=(0x10bff459*0x2+0x1f1022fe),
},
[((lOn[7]("ftVDXffcDqXWfWtXeReDbYWVcqRzff",(0x4c),3)))]={
Idle=(0x2a2f4ad2-0x114),Idle2=(0x3760580df-0x34bd47abc),Idle3=(0x34c7cd0b-0x287),
Walk=(0x2*0x1518d3ee+0x1),Run=(0x132b545f*0x2+0x3da73af),Jump=(0x2a3100c4-0x346),
Fall=((707829716+0x29c)-0x29c),Swim=(0xc*0x3841c87+0x7),SwimIdle=((707894699+0x66)-0x66),Climb=(0x24*0x12c040a+0x20),
},
[((lOn[7]("qeADttcDVq",(0x24),1)) .. (lOn[7]("AcqcqRtDXD",(0x24),1)) .. (lOn[7]("ccAWRtttqV",(0x24),1)) .. (lOn[7]("qecftV",(0x24),1)))]={
Idle=(0x352510b1-0xbb),Idle2=(0xbe7e025*0x2+0x1d557e0b),Idle3=((1047759695+0x22c)-0x22c),
Walk=(0x18*0x236e31c+0x9),Run=(0x84dd3aa68-0x818ae5fbf),Jump=((891627522+0x22e)-0x22e),
Fall=((891617961+0x2c9)-0x2c9),Swim=(0x426ead4e8-0x3f1c57d76),SwimIdle=(0x23*0x184bc06+0x16),Climb=((891609353+0x294)-0x294),
},
[((lOn[7]("eGDGDRfqetYzseYeRzbbcsXAqRtDqt",(0x96),1)))]={
Idle=(0xf*0x2fbbc1c+0xe),Idle2=(0x245c0778a-0x219006e58),Idle3=(0x34c7e66b-0x206),
Walk=(0x9*0x4f8e5d8+0x5),Run=((750783738+0x5f)-0x5f),Jump=(0x2cc007c9-0xb3),
Fall=(0xa*0x4799988+0x2),Swim=(0x511c1d797-0x4e501c754),SwimIdle=(0x2cc012980-0x29f4116e8),Climb=((750779899+0x231)-0x231),
},
[((lOn[7]("ststWVzqDbGcsGbDeeDzbefbqeVWsV",(0x2e),2)))]={
Idle=(0x15*0x1ddd0a3+0xe),Idle2=(0xb70c063*0x2+0x105030c1),Idle3=(0x19*0x21c773f+0x9),
Walk=((657552124+0x2c)-0x2c),Run=(0x3fb0aa048-0x3d3d8fc94),Jump=(0x273e887d-0x193),
Fall=(0x27323209-0x2b7),Swim=((657560551+0x3)-0x3),SwimIdle=(0x160bdb99f-0x1398c3338),Climb=((658360781+0x2bc)-0x2bc),
},
}
local _l1fM={
((lOn[7]("tYtYsAVXcRDWtDAcVbccRtqRRzWRtG",(0xd9),2))),((lOn[7]("AWXWfeeGWzDYzqGfVVeGesqDffVYcX",(0x95),6))),((lOn[7]("tXcfbYtGRDVz",(0xf6),2)) .. (lOn[7]("tXRzbYtGcVVs",(0xf6),2)) .. (lOn[7]("RGRGbYtWAXVe",(0xf6),2))),((lOn[7]("zYqRVAftcVqzsAcAqfDtceqWbcAqAs",(0xa9),4))),
((lOn[7]("YfztVDzzscWfWtsXfeRVGGcWWXeeGX",(0x36),3))),((lOn[7]("AsVqtcWGzzstWtDWfYYGDsfzYVsffe",(0xba),5))),((lOn[7]("fRDDcDqYbWAX",(0x75),6)) .. (lOn[7]("DfsYczqzqRAe",(0x75),6)) .. (lOn[7]("fGsGczqebfAW",(0x75),6))),((lOn[7]("XDVeteAGbWtsAtbWqYWGsszzWVDfse",(0x32),5))),
((lOn[7]("bAtsRRVRcfAcqRYRAztqYGAYctGVGf",(0xe8),4))),((lOn[7]("XVbbqfAXbzbzAtbWqYWGsszzWVDfse",(0x32),5))),((lOn[7]("zXYbeDszWAfsfqGzVRsezb",(0x50),2)) .. (lOn[7]("scscWqztDVGRseVbezqc",(0x50),2))),((lOn[7]("cGqeqDAqztfAeGfYsffDeDGRDcYYXq",(0x45),1))),
((lOn[7]("zDfDcVqbbqRsqYVtXXqtRzWqceXqGs",(0x2f),6))),((lOn[7]("GXAYtfDsetXq",(0xd3),3)) .. (lOn[7]("YXcYsfbDcbXq",(0xd3),3)) .. (lOn[7]("RRqYsftfVbRq",(0xd3),3))),((lOn[7]("VYcscDVqAWXYbWAtcsbcXcAAtDReRV",(0x7f),5))),((lOn[7]("YVzDDteGDDDqetfWDYGGfsDzGVzfee",(0xca),5))),
}
local UhMH={
Idle=(0x1e43e96d-0x1e3),Idle2=(0x5acbb9f5-0x3c87d14e),Idle3=(0x4*0x790f9e2+0x2),
Walk=(0x13*0x197cb1c+0xe),Run=(0x4*0x790fae8+0x2),Jump=((507765000+0x13e)-0x13e),
Fall=(0x373a3fb*0x2+0x175ca4aa),Swim=(0x1e442fff-0x13e),SwimIdle=(0x83a965f*0x2+0xdcf0203),Climb=(0x3aa388df4-0x38bf4aa68),
}
local rM1A={
idle=((lOn[7]("RVztcRWR",(0xfe),3))),walk=((lOn[7]("WXGVWDWs",(0xb0),6))),run=((lOn[7]("fbeqes",(0x1e),4))),jump=((lOn[7]("zWbtbcqz",(0x6f),1))),
fall=((lOn[7]("bWVfDVWX",(0xc),3))),swim=((lOn[7]("cVXYARAc",(0x75),5))),swimidle=((lOn[7]("czRzRfceXYXfWcXW",(0xd1),6))),climb=((lOn[7]("fXDfsXsAsG",(0x34),5))),
}
local Svscw=nil
local VplG=nil
local function didE()
local _PPGb=YRBUu.LocalPlayer and YRBUu.LocalPlayer.Character
local wHP=_PPGb and _PPGb:FindFirstChild(((lOn[7]("eDWRWVWYWtWeYW",(0x7f),5))))
if wHP~=Svscw then
Svscw=wHP
VplG=nil
end
return wHP
end
local function R6d()
local FVTc=YRBUu.LocalPlayer and YRBUu.LocalPlayer.Character
local mMlSU=FVTc and FVTc:FindFirstChildOfClass(((lOn[7]("AeAfAsXAYGYRYceY",(0xf8),2))))
return mMlSU and mMlSU:FindFirstChildOfClass(((lOn[7]("qbtGqsRXczRcXzXc",(0x91),1)))),mMlSU
end
local function _AhM()
local _tvIfG,GIR=R6d()
return GIR and GIR.RigType==Enum.HumanoidRigType.R6
end
local function iPn(XbkZ,_PfSNb)
local txniw,m4En={},XbkZ
while m4En and m4En~=_PfSNb do
table.insert(txniw,(0x2-0x1),m4En.Name)
m4En=m4En.Parent
end
return table.concat(txniw,((lOn[7]("zq",(0x7),2))))
end
local function _M5m(aaRT,i6cV)
local H9uGi=aaRT
for HNFa in string.gmatch(i6cV,((lOn[7]("VbVqcAVfRc",(0x67),4))))do
H9uGi=H9uGi and H9uGi:FindFirstChild(HNFa)
if not H9uGi then return nil end
end
return H9uGi
end
local function mR5HE()
if VplG then return((1<2))end
local cwAk=didE()
if not cwAk then return(((1+1)==0x1))end
VplG={}
for _yGW,_qWm3z in ipairs(cwAk:GetDescendants())do
if _qWm3z:IsA(((lOn[7]("cWAeAeWqWfYfWDWzWs",(0x7a),5))))then
VplG[iPn(_qWm3z,cwAk)]=_qWm3z.AnimationId
end
end
return(((0x1+0x0)==0x1))
end
local function D26()
if not VplG then return(((0x1-0x1)==0x2))end
local dP1=didE()
if not dP1 then return((not(0x0==0x0)))end
for jwXv,GBF in pairs(VplG)do
local APX=_M5m(dP1,jwXv)
if APX and APX:IsA(((lOn[7]("fRfesYscDsDWbcbAtG",(0x7d),2))))then
pcall(function()APX.AnimationId=GBF end)
end
end
return(((0x1+0x0)==0x1))
end
local function _fPDi(VDXAP,_MF2zn)
local NlR=VDXAP.Parent
while NlR and NlR~=_MF2zn do
local swkEX=rM1A[string.lower(NlR.Name)]
if swkEX then
if swkEX==((lOn[7]("efeAetss",(0x85),3)))then
if string.find(VDXAP.Name,((lOn[7]("tVcR",(0x60),4))))then return((lOn[7]("eAWAYWefDY",(0xf3),1)))end
if string.find(VDXAP.Name,((lOn[7]("DYbD",(0x1a),6))))then return((lOn[7]("YRGfGGGADq",(0x98),5)))end
end
return swkEX
end
NlR=NlR.Parent
end
return nil
end
local function _zvQBu(CmrB,pmkB)
for hklQ,d7frm in ipairs(CmrB:GetDescendants())do
if d7frm:IsA(((lOn[7]("tzcAcWRfRtAYAfXeRX",(0xe1),6))))then pmkB(d7frm)end
end
end
local function _Yvv2d()
local CxS=R6d()
if not CxS then return end
for _s0V,gJ7 in ipairs(CxS:GetPlayingAnimationTracks())do
pcall(function()gJ7:Stop((0x256-0x256))end)
end
end
local function tR4iy(ZfAl)
local MCm={}
local sLy=R6d()
if not sLy then
for i66,OqSNv in ipairs(ZfAl)do MCm[OqSNv]=((not(0x1==0x0)))end
return MCm,#ZfAl
end
local UL1={}
for _OFP,hxx in ipairs(ZfAl)do
local _BbPf=Instance.new(((lOn[7]("zRsDVXVAVWbVVebbbq",(0x3c),5))))
_BbPf.AnimationId=(lOn[9])({18,1,5,1,13},{((lOn[7]("qcqeqXbcbAbqVYVVVYtVqVtstR",(0x51),2)))},hxx)
UL1[#UL1+(0x357-0x356)]=_BbPf
end
for _TnWn,BUMe9 in ipairs(UL1)do
pcall(function()_ZH55Y:PreloadAsync({BUMe9})end)
end
local brefU=(0x91-0x91)
for WJS,luEF in ipairs(UL1)do
local B4Js2,cntR=pcall(function()return sLy:LoadAnimation(luEF)end)
local _C828o=((not(0x0==0x0)))
if B4Js2 and cntR then
for _XRxZ=(0x7-0x6),(0x168-0x15e)do
if cntR.Length>((0+0x2be)-0x2be)then _C828o=((not(0x1==0x0)))break end
task.wait((0.05+0x0))
end
pcall(function()cntR:Stop((0x94-0x94))end)
pcall(function()cntR:Destroy()end)
end
MCm[ZfAl[WJS]]=_C828o
if _C828o then brefU=(lOn[9])({5,1,18,1,16},{(0x268-0x267)},brefU)end
pcall(function()luEF:Destroy()end)
end
return MCm,brefU
end
local function _WEkt(dc1)
local cvYTb,SKNRR={},{}
for XaBmO,xbyh in pairs(dc1)do
if xbyh and not SKNRR[xbyh]then
SKNRR[xbyh]=((0x0==0x0))
cvYTb[#cvYTb+(0x29b-0x29a)]=xbyh
end
end
local Euu,VpLDm=tR4iy(cvYTb)
return Euu,VpLDm,#cvYTb
end
local function _ArI(nRwCm,koIbC)
local M5TU=didE()
if not M5TU or not nRwCm then return((0x0==0x1)),(0x9-0x9),(0x18b-0x18b)end
local GZPsb,Reka=((0+0xa0)-0xa0),(0xa3-0xa3)
_zvQBu(M5TU,function(_wrHH)
local _egSwK=_fPDi(_wrHH,M5TU)
local x82i=_egSwK and nRwCm[_egSwK]
if x82i then
local _FZQ75=koIbC and koIbC[x82i]
if _FZQ75==nil then
local Mie8U,cCt=tR4iy({x82i})
_FZQ75=Mie8U[x82i]
end
if _FZQ75 then
local axby=pcall(function()_wrHH.AnimationId=(lOn[9])({18,1,5,1,13},{((lOn[7]("VcqWVYtcqXqztDtRcRcDXsYsWt",(0x82),4)))},x82i)end)
if axby then GZPsb=(lOn[9])({5,1,18,1,16},{(0xfa-0xf9)},GZPsb)else Reka=(lOn[9])({5,1,18,1,16},{((1+0x6e)-0x6e)},Reka)end
else
Reka=(lOn[9])({5,1,18,1,16},{((1+0x7)-0x7)},Reka)
end
end
end)
return((1<2)),GZPsb,Reka
end
local function _cmSs()
_Yvv2d()
local z9Gj0=didE()
if z9Gj0 and z9Gj0:IsA(((lOn[7]("zbVcbWbzYVXAWWAzDVRX",(0x8c),3))))then
pcall(function()z9Gj0.Disabled=((not(0x1==0x0)))end)
task.wait((0.15*1.0))
pcall(function()z9Gj0.Disabled=((not(0x0==0x0)))end)
end
local vNk1O=R6d()
if not vNk1O then return((1<2))end
for OPo=(0x1ae-0x1ad),((14+0x2ff)-0x2ff)do
for _SEJ,B6s in ipairs(vNk1O:GetPlayingAnimationTracks())do
if B6s.IsPlaying and B6s.Length>(0x2fb-0x2fb)then return((1<2))end
end
task.wait((0.1*1.0))
end
return(((1+1)==0x1))
end
local function twm()
D26()
_Yvv2d()
local wlQFY=didE()
if wlQFY and wlQFY:IsA(((lOn[7]("bAqbcfRsAeRAcbcARzRf",(0x5c),5))))then
pcall(function()wlQFY.Disabled=((not(0x1==0x0)))end)
task.wait((0.15*1.0))
pcall(function()wlQFY.Disabled=((not(0x0==0x0)))end)
end
end
local function AKDAY(VVv7h)
TBlOB:Notify({Title=((lOn[7]("YWsWfbWAsszzGXbRVV",(0x6a),4))),Content=VVv7h,Icon=((lOn[7]("bG",(0x80),1))),Duration=((6+0x25d)-0x25d)})
end
local HFRH=_l1fM[(0x34c-0x34b)]
local _aih=_qA8O:Tab({
Title=((lOn[7]("eGzGqzbesfcWVtDsAq",(0x7a),6))),
Icon=((lOn[7]("cbfeYcYs",(0x26),3))),
})
_aih:Dropdown({
Title=((lOn[7]("VzYGYAqsYsXRtsWsYRceGtYVRzeGzA",(0x1),4))),
Values=_l1fM,
Value=HFRH,
Callback=function(_lRt)
HFRH=_lRt
end,
})
_aih:Button({
Title=((lOn[7]("zXfXtWVYDGRAqbbeADtetbYzcqXVGR",(0x37),6))),
Callback=function()
if _AhM()then
AKDAY(((lOn[7]("fqYRGtsfqscfXqcWsVftqGfGfDccDeqsRD",(0x7d),6)) .. (lOn[7]("GRYXstGfWYDzfWeDVYftDqtqsqVeRXqtbt",(0x7d),6)) .. (lOn[7]("fWqYqfRXqsWYGzbDsVzDqGDXsRccsfDfRD",(0x7d),6)) .. (lOn[7]("YszGbAGXsYVGssDetRbYVAcfDWtA",(0x7d),6))))
return
end
if not mR5HE()then AKDAY(((lOn[7]("YfsDeDWszDDDGzbsse",(0x6f),4)) .. (lOn[7]("YefVseWGDsfGGGDzVX",(0x6f),4)) .. (lOn[7]("RttXbDVWVGqeVftV",(0x6f),4))));return end
local DYMS,_eD6,iSUm=_WEkt(BjG[HFRH])
if _eD6==(0xc1-0xc1)then
AKDAY(((lOn[7]("VWYfDAYY",(0xf9),3)))..iSUm..((lOn[7]("bbDWGqefDVWeGAszWzesqqeAeYfWVtADRYbYRX",(0x6e),5)) .. (lOn[7]("etDYWtWGDqGWeAsfYbYGsXXGRcVbXRReVRAXcG",(0x6e),5)) .. (lOn[7]("zYGbGXDtGzWzsGeVYssGesXtVWcsccVXcDXbbz",(0x6e),5)) .. (lOn[7]("GzWzDDWWYeDcYcGtsDWVeWVeccXcVtXzAY",(0x6e),5))))
return
end
local _BNb,_A3DX,_UvVCq=_ArI(BjG[HFRH],DYMS)
if _A3DX==(0x2d8-0x2d8)then twm();return end
if not _cmSs()then
twm()
AKDAY(((lOn[7]("GWzDXeGsXsDARtctcRqRtAWb",(0x31),3)) .. (lOn[7]("tWqfceDftsfARtGqARDcRcGb",(0x31),3)) .. (lOn[7]("WYWDceYsezRAtqctRReAecGb",(0x31),3)) .. (lOn[7]("VGRDXeGDzsDARtGqARzAsRcb",(0x31),3)) .. (lOn[7]("bYGfAezzfDDAqbsqARAXVRWb",(0x31),3))))
return
end
TBlOB:Notify({
Title=((lOn[7]("YGtzsefDXDXAetVtbRfRVAYb",(0x21),3))),
Content=HFRH..((lOn[7]("DbGsYfVfAcXVtARbVDYG",(0xd3),1))).._eD6..((lOn[7]("cA",(0x83),2)))..iSUm..((lOn[7]("DsRqtq",(0x33),3)))
..(_UvVCq>(0x229-0x229)and(((lOn[7]("sVefXYbDAfXsqYbzqVeW",(0xe4),1))).._UvVCq..((lOn[7]("tqAAWeAGYVeADe",(0x1c),6)) .. (lOn[7]("YGRAceGXXYAVzb",(0x1c),6)) .. (lOn[7]("RtXfGfXGAR",(0x1c),6))))or""),
Icon=((lOn[7]("VeVfVXbzbX",(0x42),5))),
Duration=(0x4*0x1+0x0),
})
end,
})
_aih:Button({
Title=((lOn[7]("ReqVAeWttR",(0xdd),2)) .. (lOn[7]("VXAsRqqeYs",(0xdd),2)) .. (lOn[7]("RXXzqYXbAf",(0xdd),2)) .. (lOn[7]("XtqVRqYbtc",(0xdd),2)) .. (lOn[7]("WA",(0xdd),2))),
Callback=function()
local NClj=didE()
if not NClj then AKDAY(((lOn[7]("qXReWbXtcXGf",(0x30),6)) .. (lOn[7]("qzcGWcARcAGz",(0x30),6)) .. (lOn[7]("VstfWtAXcXGD",(0x30),6)) .. (lOn[7]("DeVbVRqtDDsX",(0x30),6)) .. (lOn[7]("qtte",(0x30),6))));return end
if not D26()then
mR5HE()
_ArI(UhMH,nil)
end
_cmSs()
TBlOB:Notify({Title=((lOn[7]("zsesYczsDAWYftfRGs",(0x65),2))),Content=((lOn[7]("bARWcfqbVRbGccVsqDWfDWfeeAzGez",(0x3),1))),Icon=((lOn[7]("sAsXDqDsbq",(0x58),6))),Duration=(0x3*0x1+0x0)})
end,
})
_aih:Button({
Title=((lOn[7]("fbtqVDfetbqGseRVttDGqf",(0xb1),4)) .. (lOn[7]("bGfRtRVzsqtGVYDtRVRf",(0xb1),4))),
Callback=function()
local _xs6=didE()
if not _xs6 then AKDAY(((lOn[7]("tAccXcqtXzczRettbYRfVRtfcc",(0x96),5)) .. (lOn[7]("RWXDqfRfcbsVDDfRfVfYftfezW",(0x96),5))));return end
mR5HE()
_zvQBu(_xs6,function(x6Y)
pcall(function()x6Y.AnimationId=""end)
end)
_Yvv2d()
if _xs6:IsA(((lOn[7]("VGtcqVqGVDqGtcqGtbcW",(0x52),5))))then
pcall(function()_xs6.Disabled=(((2-1)==0x1))end)
end
TBlOB:Notify({Title=((lOn[7]("YVfAszesfbDReefAsY",(0x4c),5))),Content=((lOn[7]("teGVYtcGXfWVRzez",(0x1f),4)) .. (lOn[7]("XecVWWXXRqebezAV",(0x1f),4)) .. (lOn[7]("AzXAcAYeXzRtGYGq",(0x1f),4))),Icon=((lOn[7]("DtbVXDWfte",(0xf2),3))),Duration=((3+0x1e9)-0x1e9)})
end,
})
_aih:Button({
Title=((lOn[7]("XAessAYReesG",(0x58),4)) .. (lOn[7]("XXfXesYcfzeG",(0x58),4)) .. (lOn[7]("XXfRsVYAsVzA",(0x58),4)) .. (lOn[7]("XRzfesYRDbzs",(0x58),4))),
Callback=function()
local _dV96,WxSdu,_u7DS=_WEkt(BjG[HFRH])
if WxSdu==_u7DS then
TBlOB:Notify({Title=((lOn[7]("tftsGRRcXDeDAsGVfeXsGGDA",(0xe7),6))),Content=(lOn[9])({5,1,18,1,5,2,18,2,5,3,18,3,13,13,13,13,13},{((lOn[7]("ffWteA",(0x65),5))),((lOn[7]("YA",(0x43),2))),((lOn[7]("WsfsctqRsWRctcDz",(0xba),4)) .. (lOn[7]("qDVcstcttqsDVDqc",(0xba),4)) .. (lOn[7]("zDbXtzsXtsVWDXqq",(0xba),4)) .. (lOn[7]("tefsbstWsecttc",(0xba),4)))},HFRH,WxSdu,_u7DS),Icon=((lOn[7]("RRRAAVAfXV",(0xe9),6))),Duration=((5+0x148)-0x148)})
elseif WxSdu==((0+0x25c)-0x25c)then
TBlOB:Notify({Title=((lOn[7]("DqAseDXccfzzzRtttftAVtXG",(0xeb),3))),Content=(lOn[9])({5,1,18,1,5,2,18,2,13,13,13},{((lOn[7]("GRDefsXVVV",(0xd9),5))),((lOn[7]("qRYsXetWYAWAcsGzeGAtWYWDXYzVeDYfRG",(0x7e),2)) .. (lOn[7]("cDXftVXXWzcYWWYVRsebWVADGVGYYcftDb",(0x7e),2)))},HFRH,_u7DS),Icon=((lOn[7]("eW",(0xb6),6))),Duration=(0x70-0x69)})
else
TBlOB:Notify({Title=((lOn[7]("RVRqeWAYWtftYqeRsDWqesbG",(0xd3),6))),Content=(lOn[9])({5,1,18,1,5,2,18,2,5,3,18,3,13,13,13,13,13},{((lOn[7]("essWqR",(0xc1),6))),((lOn[7]("bD",(0xee),5))),((lOn[7]("tcDcYVGcsfYDGqVXcVccVWcDXzbYRbXtbt",(0x74),5)) .. (lOn[7]("YbeWsYWzessVesARVcXsRzVAXGcRbqRbRX",(0x74),5)) .. (lOn[7]("DzGsYWssYfetsAcqARVzXzReVcRbXA",(0x74),5)))},HFRH,WxSdu,_u7DS),Icon=((lOn[7]("zqDRccsXYA",(0x4f),3))),Duration=(0x3*0x2+0x0)})
end
end,
})
local Sef=((lOn[7]("cYefYeXzRDGAetVbXRXRcAAb",(0x1),3)))
local Hhb={
{Key=((lOn[7]("qRqRtcRA",(0x59),2))),Title=((lOn[7]("AVcVcsXGtzDzGYWADAWVeb",(0x6a),5)))},
{Key=((lOn[7]("tVtYqbRc",(0x8c),1))),Title=((lOn[7]("bXqzqAqzAcGWYeYe",(0xd6),5)))},
{Key=((lOn[7]("GXeXWf",(0xac),6))),Title=((lOn[7]("GzYcYGDXqqbGqV",(0xf4),1)))},
{Key=((lOn[7]("VcqcqWcX",(0x94),1))),Title=((lOn[7]("RzRDtRbceezRzcDA",(0xb8),2)))},
{Key=((lOn[7]("YVAeARAG",(0xc3),4))),Title=((lOn[7]("ccGqtWzVbWVfDVWX",(0xc),3)))},
{Key=((lOn[7]("DsfXDGse",(0x45),1))),Title=((lOn[7]("XAXfRAqtffsYsVbz",(0x99),2)))},
{Key=((lOn[7]("GYezzVzfGf",(0x8d),6))),Title=((lOn[7]("ARcDcWXbXYtXDtWWGq",(0x6b),5)))},
}
local t3R={Sef}
for f0yQ,_jV8 in ipairs(_l1fM)do
t3R[#t3R+(0x16-0x15)]=_jV8
end
local aygeE={}
for _sjN,vBy in ipairs(Hhb)do
aygeE[vBy.Key]=Sef
end
local JVT2=_aih:Section({
Title=((lOn[7]("AbfzGfGXsVbWYebcARVsGWWVDVWDDf",(0x8c),3))),
Opened=((not(0x1==0x0))),
})
for _bmi,_KO7d in ipairs(Hhb)do
local _IgP=_KO7d.Key
JVT2:Dropdown({
Title=_KO7d.Title,
Values=t3R,
Value=Sef,
Callback=function(m2dB)
aygeE[_IgP]=m2dB
end,
})
end
JVT2:Button({
Title=((lOn[7]("VRzWqtbcsb",(0x33),2)) .. (lOn[7]("zcbAtbfAVf",(0x33),2)) .. (lOn[7]("qbDXftqcVX",(0x33),2)) .. (lOn[7]("szzWqGtWfz",(0x33),2)) .. (lOn[7]("VX",(0x33),2))),
Callback=function()
if _AhM()then
AKDAY(((lOn[7]("GsYtGqzVWsYXVeAYczDAWeYGYDcGtqVGWt",(0xa7),1)) .. (lOn[7]("zqYzfsWYWesDRtAYbRcbXbRWqRbGXqVzzb",(0xa7),1)) .. (lOn[7]("GseqeczVWYGbVeAccztbcRtfYDDbGcef",(0xa7),1))))
return
end
if not mR5HE()then AKDAY(((lOn[7]("XbVGqsAWtqbGAVbWzsWt",(0xb3),5)) .. (lOn[7]("tVbVXYbctYAbVsbRRstG",(0xb3),5)) .. (lOn[7]("DYDGDfszDssqAetfDqWs",(0xb3),5)) .. (lOn[7]("qVqVXYtGtWADtebA",(0xb3),5))));return end
local AxKRy,rBAA={},(0x0-0x0)
for w4CF,wNd in ipairs(Hhb)do
local CuM=aygeE[wNd.Key]
local _D2u=BjG[CuM]
if _D2u then
AxKRy[wNd.Key]=_D2u[wNd.Key]
rBAA=(lOn[9])({5,1,18,1,16},{(0xf-0xe)},rBAA)
else
AxKRy[wNd.Key]=UhMH[wNd.Key]
end
end
AxKRy.Idle2=AxKRy.Idle
AxKRy.Idle3=AxKRy.Idle
AxKRy.SwimIdle=AxKRy.Swim
local OSJWy,_IIDZ=_WEkt(AxKRy)
if _IIDZ==(0x1a9-0x1a9)then
AKDAY(((lOn[7]("VGDAcRAqbsRqXsVDAXWVtYWRGtczYVYYAVGGGYXAeezsYzefseWDsRbGeAVWqWzXtXtRfD",(0x33),2)) .. (lOn[7]("cARAbXAAcqVfcfXeqDXRWGcAWtGeRezAzqADeDGcYAeDzVWGDGfVGRVRsYzRqtDDfGbY",(0x33),2))))
return
end
local _JEwtk,uTkk,PBQI=_ArI(AxKRy,OSJWy)
if uTkk==(0x20-0x20)then twm();return end
if not _cmSs()then
twm()
AKDAY(((lOn[7]("qeXVRzqqRAVXRWqWtYRRbqbzczteqf",(0x17),5)) .. (lOn[7]("qecVAbqqRAbcRWqRVsRRqqbbczttVG",(0x17),5)) .. (lOn[7]("qVXXccqbXRbfRctsVzRAtGbRcDtztG",(0x17),5)) .. (lOn[7]("qYXbRqqbcGbDRWtXqWRAtGbRcfttVD",(0x17),5))))
return
end
TBlOB:Notify({
Title=((lOn[7]("zXGcWWsbcXctbRAcXcRzVAbeXRVVfb",(0xc4),1))),
Content=rBAA..((lOn[7]("sARfVctRXXbDfb",(0x2c),1)) .. (lOn[7]("qqbctbXXVRqDWf",(0x2c),1)) .. (lOn[7]("AYqtcYqAVe",(0x2c),1)))
..(PBQI>(0x161-0x161)and(((lOn[7]("VXYXzYDGzsfeVRzqDetX",(0xaf),6)))..PBQI..((lOn[7]("bqctXcYX",(0x1e),4)) .. (lOn[7]("tsADWDcz",(0x1e),4)) .. (lOn[7]("WtXYcRWf",(0x1e),4)) .. (lOn[7]("XGcqGqYW",(0x1e),4)) .. (lOn[7]("tsAGWb",(0x1e),4))))or((lOn[7]("WfetbfzDzfqWDtfXcAbsDcRfbfcAYq",(0x64),6)))),
Icon=((lOn[7]("YXYXYDWAWt",(0xe6),4))),
Duration=((4+0x322)-0x322),
})
end,
})
end)();
(function()
local _dHn9=game:GetService(((lOn[7]("YRYfYWGAWXGeWY",(0xaf),6))))
local WLd=_dHn9.LocalPlayer
local BZPo=((lOn[7]("YsfGfRfDDRfefV",(0x1d),5)) .. (lOn[7]("ebfsfDzfftzVDR",(0x1d),5)) .. (lOn[7]("GcfWfWfGzqzb",(0x1d),5)))
local AOrP=((lOn[7]("ebARWefDfVRWsDqtVYffAqAAtztcstDDsbGcbGeDzRWWcDWt",(0x4b),3)) .. (lOn[7]("XRzeWszVYYqDVqWWADfqAAefXbtAcGGbzRzDeDYRfYRDqq",(0x4b),3)))
local _SjE={
RangeMultiplier=(0x9-0x8),
SizeMultiplier=(0xbe-0xbd),
}
local _hDtr={}
local U3rl={}
local _SRzzL=((lOn[7]("DcVGReVVtGXYczqzWccsAXGf",(0x30),6)))
local function UGhs(ZbG,_Kl8V3)
if _Kl8V3==(0x1e4-0x1e3)then return ZbG end
if typeof(ZbG)==((lOn[7]("AqeqGRDcWAYA",(0x9f),3)))then
return(lOn[9])({5,1,5,2,4},{},ZbG,_Kl8V3)
end
local _vhmI={}
for BQZE,khl in ipairs(ZbG.Keypoints)do
table.insert(_vhmI,NumberSequenceKeypoint.new(khl.Time,khl.Value*_Kl8V3))
end
return NumberSequence.new(_vhmI)
end
local function kDy(uLzjk,zBA)
local OAP=Instance.new(((lOn[7]("bzqbVYVDtVtcAtcGcGRGReRXAbXYWb",(0x18),2))))
OAP.Texture=zBA.Texture or AOrP
OAP.Color=zBA.Color or ColorSequence.new(Color3.new((0x63-0x62),(0x356-0x355),(0x7-0x6)))
OAP.Size=UGhs(zBA.Size or NumberSequence.new((0x370-0x36f)),_SjE.SizeMultiplier)
OAP.Transparency=zBA.Transparency or NumberSequence.new((0xa9-0xa9))
OAP.Lifetime=zBA.Lifetime or NumberRange.new((0x7-0x6),(0x210-0x20e))
OAP.Rate=zBA.Rate or((30+0xdb)-0xdb)
OAP.Speed=zBA.Speed or NumberRange.new((0x28-0x27),(0x2e2-0x2df))
local ICycp=zBA.SpreadAngle or Vector2.new(((180+0x297)-0x297),(0xec4-0xe10))
local _RE5=_SjE.RangeMultiplier
OAP.SpreadAngle=Vector2.new(
math.clamp(ICycp.X*_RE5,(0x384-0x384),(0x23*0xa+0xa)),
math.clamp(ICycp.Y*_RE5,((0+0x204)-0x204),(0x40e-0x2a6))
)
OAP.Rotation=zBA.Rotation or NumberRange.new((0x213-0x213),(0x285-0x11d))
OAP.RotSpeed=zBA.RotSpeed or NumberRange.new(-(0x11*0x2+0x38),((90+0x34c)-0x34c))
OAP.Acceleration=zBA.Acceleration or Vector3.new((0x0-0x0),((3+0x17b)-0x17b),(0x163-0x163))
OAP.Drag=zBA.Drag or(0x2*0x1+0x0)
OAP.LightEmission=zBA.LightEmission or((1+0xbb)-0xbb)
OAP.LightInfluence=zBA.LightInfluence or((0+0xcb)-0xcb)
OAP.EmissionDirection=zBA.EmissionDirection or Enum.NormalId.Top
OAP.ZOffset=(0.2+0x0)
OAP.Parent=uLzjk
return OAP
end
local function _ApH(XBo,ST8sm,_Hh1Ap,ybtq)
local y7i=Instance.new(((lOn[7]("cGRfARAGYsAfXGYAYXGf",(0xfb),2))))
y7i.Color=ST8sm
y7i.Range=math.clamp((_Hh1Ap or(0x2*0x2+0x8))*_SjE.RangeMultiplier,(0.1*1.0),(0x618-0x5dc))
y7i.Brightness=ybtq or(0x261-0x25f)
y7i.Shadows=((0x0==0x1))
y7i.Parent=XBo
return y7i
end
local function Vplee(_o859,PMy,tTtE9,CwjM,ul5Vu)
local tryV=Instance.new(((lOn[7]("RVAcAzXVXRYbYYYfeR",(0xfb),2))))
tryV.Adornee=_o859
tryV.FillColor=tTtE9
tryV.OutlineColor=CwjM or tTtE9
tryV.FillTransparency=ul5Vu or(0.5+0x0)
tryV.OutlineTransparency=(0x16c-0x16c)
tryV.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
tryV.Parent=PMy
return tryV
end
local function chPq()
return ColorSequence.new({
ColorSequenceKeypoint.new((0.0+0x0),Color3.fromRGB((0x27d8-0x26d9),(0x474-0x438),(0x5*0xc+0x0))),
ColorSequenceKeypoint.new((0.2*1.0),Color3.fromRGB((0x6f9-0x5fa),((180+0x1a0)-0x1a0),(0x12c-0x12c))),
ColorSequenceKeypoint.new((0.4+0x0),Color3.fromRGB((0x46*0x2+0x73),(0x407-0x308),((60+0x187)-0x187))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x113-0xd7),(0x1ee1-0x1de2),(0x15*0x2+0x4e))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x654-0x618),(0x1f*0x5+0x19),(0x203-0x104))),
ColorSequenceKeypoint.new((1.0*1.0),Color3.fromRGB(((200+0x21a)-0x21a),(0x7d0-0x780),(0x1a*0x9+0x15))),
})
end
local alJU={}
local function G7dZ(_l7S,_pjn)
_pjn=_pjn or{}
return function(CAVV)
kDy(CAVV,{
Color=ColorSequence.new(_l7S),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),_pjn.Size or(0.8*1.0)),
NumberSequenceKeypoint.new((0x262-0x261),(0x28a-0x28a)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x76-0x76),_pjn.StartAlpha or(0.1*1.0)),
NumberSequenceKeypoint.new((0x1c6-0x1c5),(0x2a9-0x2a8)),
}),
Lifetime=_pjn.Lifetime or NumberRange.new((0x334-0x333),(0x6-0x4)),
Rate=_pjn.Rate or(0x1e*0x1+0x14),
Speed=_pjn.Speed or NumberRange.new(((3+0x96)-0x96),(0xcb-0xc4)),
Acceleration=_pjn.Acceleration or Vector3.new((0x0-0x0),((8+0xa8)-0xa8),(0x1da-0x1da)),
Drag=_pjn.Drag or(0x2*0x1+0x0),
})
if _pjn.Light~=(((1+1)==0x1))then
_ApH(CAVV,_l7S,_pjn.Range or(0xb*0x1+0x1),_pjn.Brightness or(0x16-0x14))
end
end
end
local function JRyp(_Enq,_zV0,_uHdj)
return function(Voo)
_ApH(Voo,_Enq,_zV0 or(0x1f0-0x1e0),_uHdj or((3+0x25e)-0x25e))
kDy(Voo,{
Color=ColorSequence.new(_Enq),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x189-0x189),(1.6+0x0)),
NumberSequenceKeypoint.new((0x1f0-0x1ef),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.6+0x0)),
NumberSequenceKeypoint.new((0xe4-0xe3),((1+0xc7)-0xc7)),
}),
Lifetime=NumberRange.new((0.6*1.0),(1.2*1.0)),
Rate=(0x11a-0x104),
Speed=NumberRange.new((0.3*1.0),(1.2+0x0)),
Acceleration=Vector3.new((0x83-0x83),(0.5*1.0),(0x36f-0x36f)),
Drag=(0x4*0x2+0x0),
})
end
end
alJU[((lOn[7]("eADYbfztqXbtftbftqscqVct",(0x98),4)))]=G7dZ(Color3.fromRGB((0x26d9-0x25da),((140+0x80)-0x80),(0x250-0x250)))
alJU[((lOn[7]("bfDXzAqbbXfWVRcRsftVqDbt",(0xe),2)))]=G7dZ(Color3.fromRGB((0x3fc-0x352),(0x14*0x2+0x1e),(0x3c*0x2+0x87)))
alJU[((lOn[7]("WDDcsVYRstfRYtftzzesDRzR",(0x43),5)))]=G7dZ(Color3.fromRGB(((255+0x307)-0x307),(0x2*0x6b+0x1),((0+0x30c)-0x30c)))
alJU[((lOn[7]("scWGWeseYWcDVfcRAAVcctXe",(0x78),5)))]=G7dZ(Color3.fromRGB((0x310-0x310),(0xa8c-0x9f6),(0x26d9-0x25da)))
alJU[((lOn[7]("DVVXRYbstXXRcWqWWVXVXAGe",(0x33),6)))]=G7dZ(Color3.fromRGB((0x35f-0x35f),(0x1be4-0x1ae5),(0x348-0x2d0)))
alJU[((lOn[7]("qRceYzcqAeGWXfRfzRYYGWfD",(0xff),6)))]=G7dZ(Color3.fromRGB((0x52*0x2+0x5b),(0x28a-0x258),(0x4b0-0x47e)))
alJU[((lOn[7]("VsbYfXtVVYsGqARADsAccqVc",(0xfd),2)))]=G7dZ(Color3.fromRGB((0x4fb-0x3fc),(0x16*0x2+0x3d),((180+0x2d0)-0x2d0)))
alJU[((lOn[7]("tszXRfzbsczeebVWsWAcsGYX",(0xe6),3)))]=G7dZ(Color3.fromRGB((0x2b8-0x2b8),(0x66*0x2+0x33),(0x6a*0x2+0x12)))
alJU[((lOn[7]("bqqDcYbsAqcXVsRYXfqDAzYs",(0xe3),4)))]=function(AQDwz)
kDy(AQDwz,{
Color=chPq(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x32c-0x32c),(0.9*1.0)),
NumberSequenceKeypoint.new((0x33c-0x33b),((0+0x21)-0x21)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x2fa-0x2fa),(0.1*1.0)),
NumberSequenceKeypoint.new((0x67-0x66),(0x2a0-0x29f)),
}),
Lifetime=NumberRange.new((0x2a6-0x2a5),(0x2f6-0x2f4)),
Rate=(0x4*0x2+0x34),
Speed=NumberRange.new((0x3*0x1+0x0),(0x373-0x36c)),
Acceleration=Vector3.new((0x0-0x0),(0x2b9-0x2b1),(0x0-0x0)),
Drag=(0x209-0x207),
})
_ApH(AQDwz,Color3.fromRGB((0x1ce3-0x1be4),(0x216-0x117),(0x2*0x7f+0x1)),(0x4*0x3+0x2),(0x26-0x24))
end
alJU[((lOn[7]("qVXcRRqDWtADcVGAGXcDGVGG",(0x4),4)))]=JRyp(Color3.fromRGB((0x1d*0x8+0x17),(0x9f6-0x8f7),(0xb*0x17+0x2)),(0x9*0x2+0x0),(0x3*0x1+0x1))
alJU[((lOn[7]("GcGXAVzRfbXXeVsVYWfDfAGb",(0x72),2)))]=JRyp(Color3.fromRGB(((255+0xe2)-0xe2),(0x2*0x4b+0x0),(0x34d-0x34d)),(0x261-0x251),(0x97-0x94))
alJU[((lOn[7]("fARGWWetbXzfszAtGVfWfzeR",(0x34),3)))]=JRyp(Color3.fromRGB((0x1a*0x6+0xe),(0x1a*0x2+0x12),(0x3c2-0x2c3)),((16+0x10f)-0x10f),(0x3*0x1+0x0))
alJU[((lOn[7]("WAWWRteXzqAWGtftXezffsWb",(0x80),2)))]=JRyp(Color3.fromRGB((0x1d1-0x1d1),(0x28d-0x1f7),(0x69*0x2+0x2d)),(0x7*0x2+0x2),(0x3*0x1+0x0))
alJU[((lOn[7]("qDtqszRbRebqtzAzVccccDqG",(0xe7),2)))]=JRyp(Color3.fromRGB((0x0-0x0),(0x6f*0x2+0x21),((120+0x1d)-0x1d)),(0x237-0x227),(0x2*0x1+0x1))
alJU[((lOn[7]("ftYeYzztGVWXzXWGWRDDYDYA",(0x64),5)))]=JRyp(Color3.fromRGB((0x6f*0x2+0x21),(0x338-0x306),(0x12*0x2+0xe)),((16+0x325)-0x325),(0x2a6-0x2a3))
alJU[((lOn[7]("teRqRsqVcDXVqRtYttRVqfqc",(0x15),5)))]=JRyp(Color3.fromRGB((0x126-0x126),(0x1d*0x8+0x17),(0xe60-0xd7a)),((16+0x2e6)-0x2e6),(0x12-0xf))
alJU[((lOn[7]("GbYRYqDAYYefVqADRctARGqt",(0xad),1)))]=function(DUJq)
local _RNayV=_ApH(DUJq,Color3.fromRGB((0x4*0x3f+0x3),((0+0x270)-0x270),(0x1b5-0x1b5)),(0x7*0x2+0x4),(0x2*0x2+0x0))
kDy(DUJq,{
Color=chPq(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x12a-0x12a),(1.6+0x0)),
NumberSequenceKeypoint.new((0xc-0xb),(0x20c-0x20c)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x108-0x108),(0.6+0x0)),
NumberSequenceKeypoint.new((0x35c-0x35b),((1+0x148)-0x148)),
}),
Lifetime=NumberRange.new((0.6*1.0),(1.2*1.0)),
Rate=(0x42-0x2c),
Speed=NumberRange.new((0.3*1.0),(1.2+0x0)),
Drag=(0x5*0x1+0x3),
})
task.spawn(function()
local _U3uBN=(0x2ef-0x2ef)
while DUJq.Parent do
_U3uBN=(lOn[9])({5,1,18,1,16,18,2,3},{(0.01*1.0),(0x10-0xf)},_U3uBN)
_RNayV.Color=Color3.fromHSV(_U3uBN,((1+0xbd)-0xbd),((1+0xb4)-0xb4))
task.wait((0.05*1.0))
end
end)
end
alJU[((lOn[7]("bXVfXXRtqzWtARcqGsXeRGzW",(0x15),6)))]=function(rxK)
kDy(rxK,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB(((255+0x19e)-0x19e),(0xd*0x12+0x6),(0x18*0x6+0x6))),
ColorSequenceKeypoint.new((0.4*1.0),Color3.fromRGB(((255+0x91)-0x91),((140+0x364)-0x364),(0xf0-0xf0))),
ColorSequenceKeypoint.new((0x34a-0x349),Color3.fromRGB((0x29*0x2+0x30),(0x23a-0x226),((0+0x1c5)-0x1c5))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(1.8*1.0)),
NumberSequenceKeypoint.new(((1+0x372)-0x372),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x35d-0x35d),(0.15*1.0)),
NumberSequenceKeypoint.new(((1+0x324)-0x324),(0x377-0x376)),
}),
Lifetime=NumberRange.new((0.6+0x0),(1.1*1.0)),
Rate=(0x19b-0x141),
Speed=NumberRange.new((0x36d-0x36b),(0x2*0x2+0x1)),
SpreadAngle=Vector2.new(((25+0xdf)-0xdf),(0xe*0x1+0xb)),
Acceleration=Vector3.new((0x211-0x211),(0x6*0x2+0x0),(0x350-0x350)),
Drag=(0x80-0x7f),
})
_ApH(rxK,Color3.fromRGB(((255+0x3b)-0x3b),(0x1a*0x4+0x10),(0x22f-0x22f)),(0x28-0x14),(0x70-0x6b))
end
alJU[((lOn[7]("eWVfDYzcVAVefRtYbfsRtecf",(0x9a),4)))]=function(_vZrT)
kDy(_vZrT,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x25d-0x25d),Color3.fromRGB((0xa*0x19+0x5),(0x6*0x2a+0x3),(0x55*0x2+0x55))),
ColorSequenceKeypoint.new((0xf8-0xf7),Color3.fromRGB((0x286-0x20e),(0x20c-0x144),((255+0x308)-0x308))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x1e3-0x1e3),(0.9+0x0)),
NumberSequenceKeypoint.new((0x1f-0x1e),(0xf3-0xf3)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.2+0x0)),
NumberSequenceKeypoint.new(((1+0x34d)-0x34d),((1+0x1e5)-0x1e5)),
}),
Lifetime=NumberRange.new((0x1b0-0x1af),((2+0x29b)-0x29b)),
Rate=(0x39c-0x36f),
Speed=NumberRange.new(((1+0x2d7)-0x2d7),((3+0x1d)-0x1d)),
Acceleration=Vector3.new((0x11b-0x11b),-((2+0x292)-0x292),(0x0-0x0)),
Drag=(0xb7-0xb4),
})
_ApH(_vZrT,Color3.fromRGB((0xc*0xb+0x8),((210+0x59)-0x59),(0xbf4-0xaf5)),(0x2*0x2+0xc),(0x3c-0x39))
end
alJU[((lOn[7]("ReDRsezRGDAseqYesRbDDceY",(0xd9),3)))]=function(IZKR)
kDy(IZKR,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x34e-0x34e),Color3.fromRGB(((255+0x122)-0x122),(0x10ef-0xff0),(0x65*0x2+0x35))),
ColorSequenceKeypoint.new((0.5*1.0),Color3.fromRGB((0x5*0x1c+0x0),(0x12c0-0x11f8),(0x15ea-0x14eb))),
ColorSequenceKeypoint.new((0x26-0x25),Color3.fromRGB((0x744-0x708),((120+0x2a8)-0x2a8),(0xb*0x17+0x2))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x15c)-0x15c),(1.2*1.0)),
NumberSequenceKeypoint.new((0x20c-0x20b),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0xf2-0xf2),(0x220-0x220)),
NumberSequenceKeypoint.new((0x191-0x190),((1+0xb9)-0xb9)),
}),
Lifetime=NumberRange.new((0.15*1.0),(0.4*1.0)),
Rate=(0x33*0x2+0x12),
Speed=NumberRange.new((0xd8-0xd2),((14+0x126)-0x126)),
Acceleration=Vector3.new((0x0-0x0),(0x184-0x184),(0x0-0x0)),
Drag=((4+0x32e)-0x32e),
RotSpeed=NumberRange.new(-(0x25e-0xf6),(0x17*0xf+0xf)),
})
_ApH(IZKR,Color3.fromRGB((0x34f-0x2d7),(0x1680-0x15cc),(0x48*0x2+0x6f)),(0xa*0x2+0x0),(0x2*0x2+0x1))
end
alJU[((lOn[7]("fGqfqesGcDRbDRcztsbAADXA",(0xbc),4)))]=function(uX0Di)
kDy(uX0Di,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x341-0x341),Color3.fromRGB(((255+0xac)-0xac),(0x1ea-0xeb),((220+0xdd)-0xdd))),
ColorSequenceKeypoint.new((0x1b4-0x1b3),Color3.fromRGB(((180+0x1a8)-0x1a8),(0x456-0x37a),(0x6f*0x2+0x21))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0xcf-0xcf),(0.4+0x0)),
NumberSequenceKeypoint.new((0.5*1.0),(1.0*1.0)),
NumberSequenceKeypoint.new((0x15-0x14),(0x23-0x23)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x2c2-0x2c2),((0+0x238)-0x238)),
NumberSequenceKeypoint.new((0.5*1.0),(0.2*1.0)),
NumberSequenceKeypoint.new((0x25a-0x259),(0x7a-0x79)),
}),
Lifetime=NumberRange.new((0.8+0x0),(1.8+0x0)),
Rate=(0x94c-0x906),
Speed=NumberRange.new((0.5*1.0),(0x2*0x1+0x0)),
Acceleration=Vector3.new((0xc-0xc),(0x46-0x44),(0x27e-0x27e)),
Drag=(0x2*0x2+0x0),
})
_ApH(uX0Di,Color3.fromRGB((0x3bf-0x2c0),(0x20*0x2+0xbf),(0x24*0x5+0x14)),(0x138-0x12c),(0x4a-0x48))
end
alJU[((lOn[7]("XttAVVWesDseGeezGfzzYteR",(0x58),1)))]=function(Wgj6M)
kDy(Wgj6M,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0xe9)-0xe9),Color3.fromRGB((0xd*0x2+0x22),(0x16*0x2+0x10),(0x1a8-0x162))),
ColorSequenceKeypoint.new(((1+0x2f5)-0x2f5),Color3.fromRGB(((15+0x1f7)-0x1f7),(0xd*0x1+0x2),(0xf0-0xdc))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x112-0x112),(1.2*1.0)),
NumberSequenceKeypoint.new((0x14-0x13),(3.5*1.0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x248-0x248),(0.4*1.0)),
NumberSequenceKeypoint.new((0xc5-0xc4),(0x1cc-0x1cb)),
}),
Lifetime=NumberRange.new((1.5+0x0),(2.5*1.0)),
Rate=(0xb*0x2+0x8),
Speed=NumberRange.new((0x16e-0x16d),(2.5+0x0)),
Acceleration=Vector3.new((0x14c-0x14c),(0x2*0x2+0x0),((0+0xc5)-0xc5)),
Drag=(0xba-0xb7),
LightEmission=(0x0-0x0),
})
end
alJU[((lOn[7]("zeWYGWsbXeRYbWXDXGRsqftc",(0xc4),1)))]=function(Vo6)
kDy(Vo6,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x50)-0x50),Color3.fromRGB((0x1b*0x4+0xc),(0x160-0x61),((220+0x2b8)-0x2b8))),
ColorSequenceKeypoint.new((0x66-0x65),Color3.fromRGB((0x178-0x178),((160+0x26e)-0x26e),(0x13*0x6+0x6))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x8d-0x8d),(1.4+0x0)),
NumberSequenceKeypoint.new((0x27-0x26),((0+0x1e3)-0x1e3)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x237-0x237),(0.5*1.0)),
NumberSequenceKeypoint.new(((1+0x120)-0x120),(0x260-0x25f)),
}),
Lifetime=NumberRange.new((1.2*1.0),(2.2*1.0)),
Rate=(0x14*0x1+0x5),
Speed=NumberRange.new((0.5*1.0),(1.5+0x0)),
Acceleration=Vector3.new(((0+0x295)-0x295),(0x3*0x1+0x0),((0+0x159)-0x159)),
Drag=(0x4*0x1+0x1),
})
_ApH(Vo6,Color3.fromRGB((0x22*0x2+0xc),(0x27*0x2+0xb1),((200+0x155)-0x155)),(0x9*0x1+0x7),(0x18-0x15))
end
alJU[((lOn[7]("fDVtzqVWVRfAVRctszqGtGbt",(0xf),2)))]=function(UzM6U)
kDy(UzM6U,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB(((255+0x19d)-0x19d),((190+0x83)-0x83),((220+0xac)-0xac))),
ColorSequenceKeypoint.new(((1+0x1d7)-0x1d7),Color3.fromRGB((0x43*0x2+0x79),(0x1c*0x4+0x8),((180+0x21b)-0x21b))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x133-0x133),(0.6*1.0)),
NumberSequenceKeypoint.new((0x181-0x180),(0.3*1.0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x11c-0x11c),(0.1*1.0)),
NumberSequenceKeypoint.new(((1+0x3b)-0x3b),(0x21-0x20)),
}),
Lifetime=NumberRange.new((0x262-0x260),(3.5*1.0)),
Rate=(0x1c2-0x1a4),
Speed=NumberRange.new((0.5+0x0),(1.5+0x0)),
Acceleration=Vector3.new((0x383-0x383),-(0x2*0x1+0x1),(0x167-0x167)),
Drag=(0xb5-0xb4),
})
end
alJU[((lOn[7]("DzDXfcqXVescqqRqDGRYAWbs",(0x1),2)))]=function(_hUAU,_usY2)
Vplee(_usY2,_hUAU.Parent,Color3.fromRGB((0x232-0x133),((215+0x1b6)-0x1b6),(0x22e-0x22e)),Color3.fromRGB((0x13*0x2+0xd9),(0x24*0x2+0xb7),(0x207-0x153)),(0.45*1.0))
_ApH(_hUAU,Color3.fromRGB((0x19e6-0x18e7),(0x448-0x371),(0x0-0x0)),((14+0x1e8)-0x1e8),(0x4c-0x4a))
end
alJU[((lOn[7]("sGtzcGDGcsttbYceAtVzceRz",(0xcf),4)))]=function(eVC,cVP)
local muAs=Vplee(cVP,eVC.Parent,Color3.fromRGB((0x9d-0x9d),(0x26d9-0x25da),(0x16e9-0x15ea)),Color3.fromRGB(((255+0xe2)-0xe2),(0x0-0x0),(0x3db-0x2dc)),(0.5+0x0))
task.spawn(function()
local JwdG=(0x1a6-0x1a6)
while muAs.Parent do
JwdG=(lOn[9])({5,1,18,1,16,18,2,3},{(0.01+0x0),(0xd-0xc)},JwdG)
muAs.FillColor=Color3.fromHSV(JwdG,(0x177-0x176),(0x2e-0x2d))
muAs.OutlineColor=Color3.fromHSV((JwdG+(0.5*1.0))%(0x268-0x267),(0x21e-0x21d),(0x270-0x26f))
task.wait((0.05+0x0))
end
end)
_ApH(eVC,Color3.fromRGB((0x168-0x168),(0x2fd-0x1fe),((255+0xf0)-0xf0)),(0x12e-0x120),(0x6-0x4))
end
alJU[((lOn[7]("fRftGXDsbqefDbbYfVqRqfsR",(0x2b),2)))]=function(_Osk)
kDy(_Osk,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x33b-0x33b),Color3.fromRGB((0x1c*0x5+0x0),(0x438-0x3fc),(0x2fc-0x1fd))),
ColorSequenceKeypoint.new((0x104-0x103),Color3.fromRGB((0x5*0x2+0x1e),(0x1f1-0x1f1),((80+0xa3)-0xa3))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0xc-0xc),(1.6*1.0)),
NumberSequenceKeypoint.new((0xbe-0xbd),((0+0x120)-0x120)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.2+0x0)),
NumberSequenceKeypoint.new((0x20c-0x20b),(0x22d-0x22c)),
}),
Lifetime=NumberRange.new((1.2+0x0),(2.2+0x0)),
Rate=(0x181-0x14a),
Speed=NumberRange.new((0x12-0x10),(0x73-0x6e)),
Acceleration=Vector3.new((0x0-0x0),-(0x94-0x90),((0+0x179)-0x179)),
Drag=(0x199-0x196),
})
_ApH(_Osk,Color3.fromRGB((0x42*0x2+0x8),(0x2a8-0x26c),(0x41b-0x31c)),(0x22e-0x21c),(0x2*0x2+0x0))
end
alJU[((lOn[7]("bAXARqcqYbtXRVGzsYtsqfcfcYtGGs",(0xf),3)))]=function(_Cpj)
kDy(_Cpj,{
Color=chPq(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x102-0x102),(1.0*1.0)),
NumberSequenceKeypoint.new(((1+0x2a4)-0x2a4),((0+0xaa)-0xaa)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x31f-0x31f),((0+0x37c)-0x37c)),
NumberSequenceKeypoint.new((0x27d-0x27c),(0x2c6-0x2c5)),
}),
Lifetime=NumberRange.new((1.5*1.0),(2.5*1.0)),
Rate=(0x25b-0x20b),
Speed=NumberRange.new(((4+0x256)-0x256),(0x12b-0x122)),
Acceleration=Vector3.new((0x0-0x0),(0x2d5-0x2d2),(0x370-0x370)),
Drag=(0x13a-0x139),
})
_ApH(_Cpj,Color3.fromRGB((0x385-0x286),(0x4a*0x2+0x6b),(0x61*0x2+0x3d)),(0x2*0x2+0xc),(0x3*0x1+0x0))
end
local _SVi={
((lOn[7]("qeVRsctsqRDXttAtbeAVRYqq",(0xf0),2))),((lOn[7]("bDcXRRVfYVRfqfAXYztsXeWf",(0xf2),4))),((lOn[7]("tXRzcWtfReXfqeXeRcqAAfqf",(0x8f),5))),((lOn[7]("bsAebRqzYcqXqYtRfWfYWqfe",(0xaa),3))),((lOn[7]("qRbcbtRVtDbVRXVDtYcqbWtV",(0x1d),5))),((lOn[7]("RVbWVqcRqtVRctVtbzXstRbR",(0x23),5))),((lOn[7]("eAfzVfftDztGbsssRAbbtqXb",(0x6e),6))),((lOn[7]("cYbWVRWqscfqecDcGezWeqYq",(0x51),1))),
((lOn[7]("XDAWtYWqXWceYbGXRDGRWYXX",(0x9c),2))),
((lOn[7]("ftGYWtztGVWXzXWGWRDDYDYA",(0x64),5))),((lOn[7]("RtRAVbXcXDqAAbWbtYYsYRcD",(0xc3),2))),((lOn[7]("zzbcVqfGtsVGszRVRqDGczRR",(0xaf),4))),((lOn[7]("YGDRAebAADYscqWGVRsfDcsY",(0x99),3))),((lOn[7]("AAWXWYXcfYecYAseszWcsAsD",(0x49),4))),((lOn[7]("VqccAVqbYcAbtqWXWYcbWqWe",(0xf5),4))),((lOn[7]("VsWYfRsfXXeXYYzRWWDYRqfe",(0xba),3))),
((lOn[7]("qqqDYRtVtAWDXzARefYXGcfR",(0x7),6))),
((lOn[7]("RDfzRfXGVXctsbfVtWcDeeqD",(0xae),3))),((lOn[7]("XteDeDqXtDszecGVzftRcVcG",(0xeb),3))),((lOn[7]("YefszXWzDcfYGebssteeVVqt",(0x70),4))),((lOn[7]("XezszzYeDbDVWAsffDGXVbVX",(0x5d),4))),((lOn[7]("YbWecXAWXDYbWsDcGfztqGfA",(0xb7),3))),((lOn[7]("bGReAYqDtGVecYtYteWfszze",(0x3),1))),((lOn[7]("YGzfzWWXDGfYGRDbbbeRVqsG",(0x6c),4))),
((lOn[7]("fsDtqAstDDcAVYDYAbVqVVXz",(0x64),6))),((lOn[7]("AfVfsfWtsVzzWezcDcYffzzf",(0x3c),5))),((lOn[7]("YGzAzAesDDsWeAfXffGbDbsG",(0xcd),5))),((lOn[7]("qqcDAYqsYqAXtsXYWfcDYzGsRfWtzz",(0x3),4))),
}
local function _BdJuk()
local _iZ6=WLd.Character
if _iZ6 and _iZ6:FindFirstChild(((lOn[7]("WzGcGtGGGAGGGefe",(0x14),5)) .. (lOn[7]("YAesGVeDWYGcebze",(0x14),5))))then
return _iZ6
end
return nil
end
local function VwB(_kR6)
local RChke=_kR6:FindFirstChild(BZPo)
if not RChke then
RChke=Instance.new(((lOn[7]("ebGzeczRfVeV",(0x8c),6))))
RChke.Name=BZPo
RChke.Parent=_kR6
end
return RChke
end
local function _z58(mmOXl,Hu6,JrIi)
local _dI4e=Instance.new(((lOn[7]("DeDDstDb",(0x47),1))))
_dI4e.Name=((lOn[7]("zbeGzcDXzfsRsGDbDXVD",(0x94),2)))
_dI4e.Size=Vector3.new((0.2*1.0),(0.2*1.0),(0.2*1.0))
_dI4e.Transparency=(0x2c0-0x2bf)
_dI4e.CanCollide=(((1+1)==0x1))
_dI4e.CanTouch=(((1+1)==0x1))
_dI4e.CanQuery=(((0x1-0x1)==0x2))
_dI4e.Massless=((1<2))
_dI4e.CFrame=JrIi.CFrame
_dI4e.Parent=mmOXl
local ZLIcu=Instance.new(((lOn[7]("tWtbqsteAVtGcbcbccceAVRsRsRf",(0x8c),4))))
ZLIcu.Part0=_dI4e
ZLIcu.Part1=JrIi
ZLIcu.Parent=_dI4e
return _dI4e
end
local function mBvd(vh0)
local _conjk=_BdJuk()
if not _conjk then
TBlOB:Notify({
Title=((lOn[7]("ctVXVeWWfRfs",(0x4d),1))),
Content=((lOn[7]("RAbqccRWVAAWRGqzAAWAtsWeYfRt",(0xbd),2)) .. (lOn[7]("DYRetqbAAzXeqcYRAGtGAWXbczWe",(0xbd),2)) .. (lOn[7]("cetYbAAYXAVsXzYVttWqXscAXfYz",(0xbd),2))),
Icon=((lOn[7]("zffWfWsfszsGsD",(0x95),2)) .. (lOn[7]("fYfcscfADbqDDs",(0x95),2)) .. (lOn[7]("fqfYsRsVDeDA",(0x95),2))),
Duration=(0x136-0x133),
})
return((0x0==0x1))
end
local b6rz=_conjk:FindFirstChild(((lOn[7]("qYqtqqRA",(0x5a),2)) .. (lOn[7]("qRqXqYtb",(0x5a),2)) .. (lOn[7]("VRqVqYcz",(0x5a),2)) .. (lOn[7]("VRVstAcs",(0x5a),2))))
local _yiNw=VwB(_conjk)
if _hDtr[vh0]then
_hDtr[vh0]:Destroy()
_hDtr[vh0]=nil
end
local _kZF=Instance.new(((lOn[7]("VbbzVcqRtVVV",(0x2c),6))))
_kZF.Name=(lOn[9])({18,1,5,1,13},{((lOn[7]("VcVfAX",(0xa0),1)))},vh0)
_kZF.Parent=_yiNw
local Qq4gZ=_z58(_kZF,_conjk,b6rz)
local cdSR=alJU[vh0]
if cdSR then
local eeq,JhHP=pcall(cdSR,Qq4gZ,_conjk,b6rz)
if not eeq then
warn(((lOn[7]("cXseeYcDbDRqAXqAtfVsXzVYbYqs",(0xd6),1)) .. (lOn[7]("tzsWWzXVbfAbXcqcVbVAXqtWqRcW",(0xd6),1))),JhHP)
end
end
_hDtr[vh0]=_kZF
return(((0x1+0x0)==0x1))
end
local function M9K(fjD)
local aoKH=_hDtr[fjD]
if aoKH then
aoKH:Destroy()
_hDtr[fjD]=nil
return(((2-1)==0x1))
end
return((2<1))
end
local function pUU1()
local Fodb=WLd.Character
if not Fodb then
_hDtr={}
return
end
local nxCPO=Fodb:FindFirstChild(BZPo)
if nxCPO then
nxCPO:Destroy()
end
_hDtr={}
end
local function _zEH()
local lwyGJ=_BdJuk()
if not lwyGJ then return end
local NKjz={}
for _pHIZT in pairs(_hDtr)do
table.insert(NKjz,_pHIZT)
end
if#NKjz==(0x24a-0x24a)then return end
local _Jsh=lwyGJ:FindFirstChild(((lOn[7]("cYYAYeeY",(0xf2),1)) .. (lOn[7]("AsWzYDef",(0xf2),1)) .. (lOn[7]("RqWzYWGf",(0xf2),1)) .. (lOn[7]("RbWqWcGf",(0xf2),1))))
local j3Eni=VwB(lwyGJ)
for zdP,_ahsU in ipairs(NKjz)do
if _hDtr[_ahsU]then
_hDtr[_ahsU]:Destroy()
_hDtr[_ahsU]=nil
end
local ZqXEP=Instance.new(((lOn[7]("bARzcGXfAWYf",(0xb2),1))))
ZqXEP.Name=(lOn[9])({18,1,5,1,13},{((lOn[7]("bsbVDD",(0x50),4)))},_ahsU)
ZqXEP.Parent=j3Eni
local _E3fl=_z58(ZqXEP,lwyGJ,_Jsh)
local YCV5=alJU[_ahsU]
if YCV5 then
pcall(YCV5,_E3fl,lwyGJ,_Jsh)
end
_hDtr[_ahsU]=ZqXEP
end
end
local function Msr7R()
local JY8c={}
for _B2Sj in pairs(_hDtr)do
table.insert(JY8c,_B2Sj)
end
if#JY8c==(0x1cd-0x1cd)then
return((lOn[7]("qcqcXz",(0x61),6)))
end
table.sort(JY8c)
return table.concat(JY8c,((lOn[7]("AfbVDR",(0x64),1))))
end
local _Jf1O=_qA8O:Tab({
Title=((lOn[7]("WbffsbGGzWWGzVWbeRVWAXAf",(0x7e),1))),
Icon=((lOn[7]("fffYsYDbbbDYVbVz",(0x4e),6))),
})
local _pfr=nil
local function ySe()
if next(_hDtr)==nil then return end
if _pfr then
task.cancel(_pfr)
end
_pfr=task.delay((0.25*1.0),function()
_pfr=nil
_zEH()
end)
end
_Jf1O:Dropdown({
Title=((lOn[7]("WDVzXfqWGGzs",(0x7f),3)) .. (lOn[7]("YfffAfVWWWDs",(0x7f),3)) .. (lOn[7]("WDtzAfVGbWVs",(0x7f),3))),
Values=_SVi,
Value=((lOn[7]("XGGbsVWXzbDsfqeqVGfcsftt",(0xaa),6))),
Callback=function(Al5Rp)
_SRzzL=Al5Rp
end,
})
_Jf1O:Slider({
Title=((lOn[7]("zWGYGfsVADARbYRDcRRztXqe",(0xc4),1))),
Step=(0.1*1.0),
Value={Min=(0.2*1.0),Max=(0x4*0x1+0x0),Default=(0x1e-0x1d)},
Callback=function(piy)
_SjE.RangeMultiplier=piy
ySe()
end,
})
_Jf1O:Slider({
Title=((lOn[7]("RttYVXcftfqfcXteteXzqAVz",(0x24),5))),
Step=(0.1*1.0),
Value={Min=(0.2*1.0),Max=(0x2*0x2+0x1),Default=((1+0x2c3)-0x2c3)},
Callback=function(O1ZF)
_SjE.SizeMultiplier=O1ZF
ySe()
end,
})
_Jf1O:Button({
Title=((lOn[7]("YRsWfqfseYeXDRYzcVbfceRW",(0x92),1))),
Callback=function()
if mBvd(_SRzzL)then
TBlOB:Notify({
Title=((lOn[7]("zfzqVsfcbttXbfVeRq",(0x8a),6))),
Content=((lOn[7]("etssztGYztzGGtzYYXffGfefffWteA",(0x53),5)))..Msr7R(),
Icon=((lOn[7]("GzXzXWYfXs",(0x3),2)) .. (lOn[7]("XAXXYbYfYY",(0x3),2)) .. (lOn[7]("AXXDXXXezY",(0x3),2)) .. (lOn[7]("AfYqYqYG",(0x3),2))),
Duration=(0x198-0x194),
})
end
end,
})
_Jf1O:Button({
Title=((lOn[7]("YfzbfDYYzX",(0xc9),5)) .. (lOn[7]("zsYsscsYeG",(0xc9),5)) .. (lOn[7]("fqzGYtsYsX",(0xc9),5)) .. (lOn[7]("YzDqsz",(0xc9),5))),
Callback=function()
if M9K(_SRzzL)then
TBlOB:Notify({
Title=((lOn[7]("WXGWAbWRebXXeteRYs",(0x85),2))),
Content=((lOn[7]("WzsVfqGWDsDYefszqRzVDWqb",(0x7f),4))).._SRzzL..((lOn[7]("eYcGqRbbcqVstWXG",(0x25),5)) .. (lOn[7]("teVAcGtzqsczVzbX",(0x25),5)))..Msr7R(),
Icon=((lOn[7]("VGfctzRADD",(0x47),3))),
Duration=(0x189-0x185),
})
else
TBlOB:Notify({
Title=((lOn[7]("eeGsDGGzecVc",(0xc9),6))),
Content=((lOn[7]("eeDWbYzeqs",(0x9f),4)) .. (lOn[7]("sGzqVYqGfq",(0x9f),4)) .. (lOn[7]("sGDqzXVAbf",(0x9f),4)) .. (lOn[7]("esssVWzeqt",(0x9f),4)) .. (lOn[7]("De",(0x9f),4))),
Icon=((lOn[7]("tcccctcDWqAVAVXVAWXWYA",(0xf),2))),
Duration=(0x5a-0x57),
})
end
end,
})
_Jf1O:Button({
Title=((lOn[7]("DcssGcfYbDeYDYDbzfqstesb",(0x2f),2))),
Callback=function()
pUU1()
U3rl={}
TBlOB:Notify({
Title=((lOn[7]("tYAeXRctGGGWRcYtWX",(0x19),4))),
Content=((lOn[7]("RXVRtXXbbqzzWWfs",(0x33),1)) .. (lOn[7]("VcRAVfVqAzscDRYq",(0x33),1)) .. (lOn[7]("tAtqctbcbqWWDYff",(0x33),1)) .. (lOn[7]("RWqXqfXftzzzWXfz",(0x33),1)) .. (lOn[7]("tGRetztz",(0x33),1))),
Icon=((lOn[7]("zAsRsRVqVf",(0x4e),1))),
Duration=(0x57-0x54),
})
end,
})
WLd.CharacterRemoving:Connect(function()
U3rl={}
for gth in pairs(_hDtr)do
table.insert(U3rl,gth)
end
_hDtr={}
end)
WLd.CharacterAdded:Connect(function()
task.wait((1.2*1.0))
_hDtr={}
for omV,syb in ipairs(U3rl)do
mBvd(syb)
end
U3rl={}
end)
end)();
(function()
local _Y9hY9=game:GetService(((lOn[7]("XGcecRRYXeAWAe",(0xe9),5))))
local _mRRCy=game:GetService(((lOn[7]("ebeWeGeceDftszfYfYbq",(0xa4),2))))
local AXr=_Y9hY9.LocalPlayer
local x4Jzz=game:GetService(((lOn[7]("qsqscsGfWeYebG",(0xc1),3))))
if type(gethui)==((lOn[7]("AqAzADYtXeYDWDWW",(0xc4),6)))then
local IoGL,KnH2=pcall(gethui)
if IoGL and KnH2 then x4Jzz=KnH2 end
end
local eg1Sh=Instance.new(((lOn[7]("eXzzGXfXfXsbDADbsW",(0x61),6))))
eg1Sh.Name=((lOn[7]("AVXWAfAGXDXW",(0xe2),5)))
eg1Sh.ResetOnSpawn=((2<1))
eg1Sh.IgnoreGuiInset=(((0x1+0x0)==0x1))
eg1Sh.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
eg1Sh.DisplayOrder=(0xbb5-0x7ce)
eg1Sh.Parent=x4Jzz
local _mEXYX=((not(0x0==0x0)))
local SUr1X=(((1+1)==0x1))
local EZVsw=(((1+1)==0x1))
local cp3t=((0x0==0x1))
local OCY2=((not(0x0==0x0)))
local AR0M=((0x0==0x1))
local LpbRm=((1<2))
local u65vf={}
local function g2yU(PoSre)
if not LpbRm then return(((0x1-0x1)==0x2))end
if PoSre==AXr then return(((2-1)==0x1))end
if AXr.Team==nil then return((2<1))end
if PoSre.Team==nil then return((0x0==0x1))end
return PoSre.TeamColor==AXr.TeamColor
end
local function _j5Bzq(AYtA,C9W,OULZi)
local _syyk=C9W.HumConn and C9W.HumConn.Hum or nil
if C9W.HumConn then
pcall(function()
C9W.HumConn.Conn:Disconnect()
end)
C9W.HumConn=nil
end
local u9T=OULZi:FindFirstChildOfClass(((lOn[7]("ffseDGbqDsVtqcbb",(0x3f),6))))
if not u9T then return end
C9W.HP=u9T.Health
C9W.MaxHP=u9T.MaxHealth
local aRxJY=u9T.HealthChanged:Connect(function(nrUU)
C9W.HP=nrUU
C9W.MaxHP=u9T.MaxHealth
end)
C9W.HumConn={Conn=aRxJY,Hum=u9T}
end
local function Dk9(uFwh)
local _luo=Instance.new(((lOn[7]("AzqfGGRGRG",(0xc1),3))))
_luo.Name=uFwh.Name
_luo.BackgroundTransparency=(0x18c-0x18b)
_luo.Size=UDim2.fromScale(((1+0x1ae)-0x1ae),(0x24-0x23))
_luo.Visible=((0x0==0x1))
_luo.Parent=eg1Sh
local YImzp=Instance.new(((lOn[7]("XVcGAbRWAA",(0xb3),4))))
YImzp.Name=((lOn[7]("RXAXWe",(0x1b),2)))
YImzp.BackgroundTransparency=(0x223-0x222)
YImzp.BorderSizePixel=(0x0-0x0)
YImzp.Visible=((not(0x0==0x0)))
YImzp.Parent=_luo
local _DdI=Instance.new(((lOn[7]("sXDYDtfXfssAsDDG",(0x38),4))))
_DdI.Color=Color3.fromRGB((0x1c3-0xc4),(0xdf2-0xcf3),(0x4f*0x2+0x61))
_DdI.Thickness=((1+0x1f9)-0x1f9)
_DdI.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
_DdI.Parent=YImzp
local _fEd=Instance.new(((lOn[7]("qAbGVcVfqGbqbqtYtA",(0x45),5))))
_fEd.Name=((lOn[7]("sfDebRbfqWVXVAqWct",(0x67),2)))
_fEd.BackgroundTransparency=(0x2e0-0x2df)
_fEd.AnchorPoint=Vector2.new((0.5+0x0),(0x190-0x18f))
_fEd.Size=UDim2.fromOffset((0x23e-0x162),(0x4*0x2+0x8))
_fEd.Font=Enum.Font.GothamBold
_fEd.TextSize=(0x2*0x2+0x9)
_fEd.TextColor3=Color3.fromRGB((0x8f7-0x7f8),(0x6b*0x2+0x29),(0x3c1-0x2c2))
_fEd.TextStrokeTransparency=(0.3*1.0)
_fEd.TextStrokeColor3=Color3.fromRGB(((0+0x364)-0x364),(0x0-0x0),((0+0x7)-0x7))
_fEd.Text=uFwh.Name
_fEd.Visible=((0x0==0x1))
_fEd.Parent=_luo
local BZba=Instance.new(((lOn[7]("qYbVVXVbVf",(0x6a),4))))
BZba.Name=((lOn[7]("ftDDsbfesGDzDDqt",(0x8d),2)))
BZba.BackgroundColor3=Color3.fromRGB((0x8*0x3+0x6),(0xa*0x2+0xa),(0x128-0x10a))
BZba.BackgroundTransparency=(0.3+0x0)
BZba.BorderSizePixel=((0+0x57)-0x57)
BZba.Visible=((not(0x0==0x0)))
BZba.ClipsDescendants=(((2-1)==0x1))
BZba.Parent=_luo
local jOMB=Instance.new(((lOn[7]("teVcqGqttb",(0x7d),4))))
jOMB.Name=((lOn[7]("cftRtstYtRcAAfcDRVRA",(0x91),4)))
jOMB.BackgroundColor3=Color3.fromRGB((0x2f2-0x2f2),(0x29*0x2+0xad),(0x0-0x0))
jOMB.BorderSizePixel=(0x0-0x0)
jOMB.AnchorPoint=Vector2.new(((0+0x175)-0x175),(0x0-0x0))
jOMB.Position=UDim2.fromOffset((0x1ae-0x1ae),((0+0x22a)-0x22a))
jOMB.Size=UDim2.fromOffset((0x2f0-0x2f0),(0x0-0x0))
jOMB.Parent=BZba
local HWs=Instance.new(((lOn[7]("AVAYAzAfWA",(0xcb),1))))
HWs.Name=((lOn[7]("tzWXRVVeWcVz",(0xa6),3)))
HWs.BackgroundColor3=Color3.fromRGB((0x37a-0x27b),((255+0x9f)-0x9f),((255+0x28c)-0x28c))
HWs.BackgroundTransparency=(0.35*1.0)
HWs.BorderSizePixel=(0x322-0x322)
HWs.AnchorPoint=Vector2.new((0.5*1.0),(0.5+0x0))
HWs.Size=UDim2.fromOffset(((1+0x171)-0x171),(0x12-0x11))
HWs.Visible=((0x0==0x1))
HWs.Parent=_luo
local sTfS={
Holder=_luo,
Box=YImzp,
NameLbl=_fEd,
HpBg=BZba,
HpFill=jOMB,
Tracer=HWs,
Highlight=nil,
HumConn=nil,
HP=((0+0x2ee)-0x2ee),
MaxHP=(0x0-0x0),
LastChar=nil,
}
uFwh.CharacterAdded:Connect(function(jYBL)
task.wait((0.1*1.0))
if u65vf[uFwh]==sTfS then
_j5Bzq(uFwh,sTfS,jYBL)
sTfS.LastChar=jYBL
end
end)
uFwh.CharacterRemoving:Connect(function()
if u65vf[uFwh]==sTfS then
if sTfS.HumConn then
pcall(function()
sTfS.HumConn.Conn:Disconnect()
end)
sTfS.HumConn=nil
end
sTfS.HP=(0x27a-0x27a)
sTfS.MaxHP=(0x1b5-0x1b5)
sTfS.LastChar=nil
end
end)
task.spawn(function()
if uFwh.Character and u65vf[uFwh]==sTfS then
_j5Bzq(uFwh,sTfS,uFwh.Character)
sTfS.LastChar=uFwh.Character
end
end)
return sTfS
end
local function YIu(hzTI)
if not hzTI or not hzTI.Holder then return end
hzTI.Holder.Visible=((0x0==0x1))
hzTI.Box.Visible=(((0x1-0x1)==0x2))
hzTI.NameLbl.Visible=((2<1))
hzTI.HpBg.Visible=(((0x1-0x1)==0x2))
hzTI.Tracer.Visible=(((1+1)==0x1))
if hzTI.Highlight then
hzTI.Highlight.Enabled=((2<1))
end
end
local function NgON(t8APk)
if t8APk.Highlight then
pcall(function()
t8APk.Highlight:Destroy()
end)
t8APk.Highlight=nil
end
end
local function QS3vl(_uiwo)
if _uiwo==AXr or u65vf[_uiwo]then return end
u65vf[_uiwo]=Dk9(_uiwo)
end
local function dNX(_GOsA)
local oGg9=u65vf[_GOsA]
if not oGg9 then return end
NgON(oGg9)
if oGg9.HumConn then
pcall(function()
oGg9.HumConn.Conn:Disconnect()
end)
end
pcall(function()
oGg9.Holder:Destroy()
end)
u65vf[_GOsA]=nil
end
for _lOz,D5RLf in ipairs(_Y9hY9:GetPlayers())do
QS3vl(D5RLf)
end
_Y9hY9.PlayerAdded:Connect(QS3vl)
_Y9hY9.PlayerRemoving:Connect(dNX)
_mRRCy.RenderStepped:Connect(function()
if not _mEXYX then return end
local vEt=workspace.CurrentCamera
if not vEt then return end
for KMPm,_Wdmz in pairs(u65vf)do
if KMPm==AXr or g2yU(KMPm)then
YIu(_Wdmz)
continue
end
local _pMvI=KMPm.Character
if not _pMvI or not _pMvI.Parent then
YIu(_Wdmz)
continue
end
local _hDG=_pMvI:FindFirstChild(((lOn[7]("XqcYcVXX",(0xb8),1))))
local E9P=_pMvI:FindFirstChild(((lOn[7]("tYcbtzRVAqts",(0x1),6)) .. (lOn[7]("tfcVcGtARVRD",(0x1),6)) .. (lOn[7]("cDRAcscA",(0x1),6))))
if not _hDG or not E9P then
YIu(_Wdmz)
continue
end
if _Wdmz.LastChar~=_pMvI then
_j5Bzq(KMPm,_Wdmz,_pMvI)
_Wdmz.LastChar=_pMvI
end
local _XGGPV,a1m,RVA=pcall(function()
return vEt:WorldToViewportPoint(_hDG.Position+Vector3.new((0x1c8-0x1c8),(0.8+0x0),(0x133-0x133)))
end)
local _hCOb,_kZir,_g2u=pcall(function()
return vEt:WorldToViewportPoint(E9P.Position-Vector3.new((0x0-0x0),(3.0*1.0),(0x18c-0x18c)))
end)
if not _XGGPV or not _hCOb or not RVA or not _g2u or a1m.Z<=(0x18c-0x18c)or _kZir.Z<=(0x50-0x50)then
YIu(_Wdmz)
continue
end
local K6j=math.abs(_kZir.Y-a1m.Y)
local xHOpT=(lOn[9])({5,1,18,1,4},{(0.6+0x0)},K6j)
local Y0LS5=a1m.X-xHOpT*(0.5*1.0)
local _ReDuU=a1m.Y
local _SeB0=(vEt.CFrame.Position-E9P.Position).Magnitude
if not _Wdmz.Holder or _Wdmz.Holder.Parent==nil then
u65vf[KMPm]=Dk9(KMPm)
_Wdmz=u65vf[KMPm]
end
_Wdmz.Holder.Visible=((not(0x1==0x0)))
if EZVsw then
_Wdmz.Box.Visible=(((0x1+0x0)==0x1))
_Wdmz.Box.Position=UDim2.fromOffset(Y0LS5,_ReDuU)
_Wdmz.Box.Size=UDim2.fromOffset(xHOpT,K6j)
else
_Wdmz.Box.Visible=(((1+1)==0x1))
end
if cp3t then
_Wdmz.NameLbl.Visible=(((2-1)==0x1))
_Wdmz.NameLbl.Position=UDim2.fromOffset(a1m.X,_ReDuU-(0x104-0x101))
_Wdmz.NameLbl.Text=string.format(((lOn[7]("VRRsbGbXXDbcXGcA",(0xe6),5))),KMPm.Name,math.floor(_SeB0+(0.5*1.0)))
else
_Wdmz.NameLbl.Visible=((2<1))
end
if OCY2 then
local _scB=_Wdmz.HP or(0x23-0x23)
local vnix=_Wdmz.MaxHP or(0xa4-0xa4)
if vnix<=(0x1ae-0x1ae)then
local ShL=_pMvI:FindFirstChildOfClass(((lOn[7]("cDqXtccRtfcVczRA",(0x93),4))))
if ShL then
_scB=ShL.Health
vnix=ShL.MaxHealth
end
end
if vnix<=(0x203-0x203)then vnix=(0x190-0x12c)end
local _IB30w=(lOn[9])({5,1,5,2,14},{},_scB,vnix)
_IB30w=math.clamp(_IB30w,(0x175-0x175),(0x41-0x40))
local C9g=(0x7c-0x78)
local _Tcm=K6j
local KEFuQ=(lOn[9])({5,1,5,2,16,18,1,16},{(0x5*0x1+0x0)},Y0LS5,xHOpT)
local _rsf=_ReDuU
_Wdmz.HpBg.Visible=(((2-1)==0x1))
_Wdmz.HpBg.Position=UDim2.fromOffset(KEFuQ,_rsf)
_Wdmz.HpBg.Size=UDim2.fromOffset(C9g,_Tcm)
local BWog=math.floor(_Tcm*_IB30w)
if BWog<(0x366-0x365)then BWog=(0xc-0xb)end
if BWog>_Tcm then BWog=_Tcm end
_Wdmz.HpFill.Position=UDim2.fromOffset(((0+0x8a)-0x8a),_Tcm-BWog)
_Wdmz.HpFill.Size=UDim2.fromOffset(C9g,BWog)
if _IB30w>(0.5+0x0)then
_Wdmz.HpFill.BackgroundColor3=Color3.fromRGB((0x174-0x174),(0x5*0x33+0x0),((0+0x24c)-0x24c))
elseif _IB30w>(0.25*1.0)then
_Wdmz.HpFill.BackgroundColor3=Color3.fromRGB((0x47b-0x37c),(0x13ec-0x12ed),((0+0x240)-0x240))
else
_Wdmz.HpFill.BackgroundColor3=Color3.fromRGB((0x74*0x2+0x17),(0x0-0x0),(0x210-0x210))
end
else
_Wdmz.HpBg.Visible=((2<1))
end
if SUr1X then
local kTp=Vector2.new(vEt.ViewportSize.X/(0x4f-0x4d),vEt.ViewportSize.Y)
local F5yBK=Vector2.new(a1m.X,a1m.Y)
local fvQ=(lOn[9])({5,1,5,2,11},{},F5yBK,kTp)
local _GDy=fvQ.Magnitude
local _p6M=(lOn[9])({5,1,5,2,18,1,4,16},{(0.5*1.0)},kTp,fvQ)
_Wdmz.Tracer.Visible=((1<2))
_Wdmz.Tracer.Position=UDim2.fromOffset(_p6M.X,_p6M.Y)
_Wdmz.Tracer.Size=UDim2.fromOffset(math.max(_GDy,((1+0x277)-0x277)),(0x70-0x6f))
_Wdmz.Tracer.Rotation=math.deg(math.atan2(fvQ.Y,fvQ.X))
else
_Wdmz.Tracer.Visible=(((0x1-0x1)==0x2))
end
local kB57=_Wdmz.Highlight
if kB57 and kB57.Parent~=_pMvI then
NgON(_Wdmz)
kB57=nil
end
if AR0M then
if not kB57 or not kB57.Parent then
kB57=Instance.new(((lOn[7]("WqGRGfeqeAzVzWzsDA",(0xba),2))))
kB57.Name=((lOn[7]("qqcRteRV",(0xff),6)) .. (lOn[7]("qRcRtDce",(0xff),6)) .. (lOn[7]("cWcsRAAV",(0xff),6)) .. (lOn[7]("RVcsRAAV",(0xff),6)))
kB57.Adornee=_pMvI
kB57.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
kB57.FillColor=Color3.fromRGB(((0+0x1c2)-0x1c2),((170+0x2e4)-0x2e4),(0x1fe-0xff))
kB57.FillTransparency=(0.5*1.0)
kB57.OutlineColor=Color3.fromRGB(((255+0x2c4)-0x2c4),((255+0xbc)-0xbc),(0x67*0x2+0x31))
kB57.OutlineTransparency=(0x2f2-0x2f2)
kB57.Enabled=((0x0==0x0))
kB57.Parent=_pMvI
_Wdmz.Highlight=kB57
else
kB57.Enabled=((not(0x1==0x0)))
end
elseif kB57 then
kB57.Enabled=((not(0x0==0x0)))
end
end
end)
local _nGUTH=_qA8O:Tab({
Title=((lOn[7]("XVbeDVWWztfV",(0x5a),1))),
Icon=((lOn[7]("ADAbXW",(0xd0),4))),
})
local _w7d=_nGUTH:Section({Title=((lOn[7]("VqAAXqqeADbqcsVGbqAYfcsb",(0xfd),1))),Opened=((1<2))})
_w7d:Toggle({
Title=((lOn[7]("qfWYAqtWGXWfcWYDeRReYWzGAGzDGA",(0xf),4))),
Value=(((0x1-0x1)==0x2)),
Callback=function(HHldZ)
_mEXYX=HHldZ
if not HHldZ then
for _DKG,xThW5 in pairs(u65vf)do
NgON(xThW5)
YIu(xThW5)
end
end
end,
})
_w7d:Toggle({
Title=((lOn[7]("sAqbRVDtqRqRbbAsAcVbRAXz",(0xc7),4))),
Value=((not(0x0==0x0))),
Callback=function(_Sqvi)
SUr1X=_Sqvi
if not _Sqvi then
for hPyC,NPB in pairs(u65vf)do
NPB.Tracer.Visible=(((0x1-0x1)==0x2))
end
end
end,
})
_w7d:Toggle({
Title=((lOn[7]("cXVVqWVeVXzRDDzWAVfbssGf",(0x3c),3))),
Value=((0x0==0x1)),
Callback=function(D0g7)
EZVsw=D0g7
if not D0g7 then
for c7NZ,RXsLu in pairs(u65vf)do
RXsLu.Box.Visible=(((1+1)==0x1))
end
end
end,
})
_w7d:Toggle({
Title=((lOn[7]("ARsfDXWqfWsAYXsesXYfzRfW",(0x3e),5))),
Value=((2<1)),
Callback=function(l1UTJ)
cp3t=l1UTJ
if not l1UTJ then
for _qma0,ed5uU in pairs(u65vf)do
ed5uU.NameLbl.Visible=((not(0x0==0x0)))
end
end
end,
})
_w7d:Toggle({
Title=((lOn[7]("tAYqGYccGeGYRtzVeXAtGWzD",(0x1a),4))),
Value=((not(0x0==0x0))),
Callback=function(zNIX)
OCY2=zNIX
if not zNIX then
for ORMpp,_Q8IM in pairs(u65vf)do
_Q8IM.HpBg.Visible=(((1+1)==0x1))
end
end
end,
})
_w7d:Toggle({
Title=((lOn[7]("bDDtqRtRsXYDfWDstWVbbVct",(0x22),3))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_iT6nF)
AR0M=_iT6nF
if not _iT6nF then
for Pbwyw,UhPb in pairs(u65vf)do
NgON(UhPb)
end
end
end,
})
_w7d:Toggle({
Title=((lOn[7]("fRqeqWsWVAcGDXRWcqbRRGcYfqVecz",(0xba),4)) .. (lOn[7]("tVfftbbDsettqqDYcsczbeAAADfA",(0xba),4))),
Value=(((0x1+0x0)==0x1)),
Callback=function(VTmQH)
LpbRm=VTmQH
if not VTmQH then return end
for QXUUJ,_S3qX in pairs(u65vf)do
if g2yU(QXUUJ)then
YIu(_S3qX)
end
end
end,
})
end)();
(function()
local _U6HH=game:GetService(((lOn[7]("sXcsRcbzqqbeAt",(0x99),3))))
local _uayOc=game:GetService(((lOn[7]("VDtRRfXRXzXsYWWeYAef",(0xa5),1))))
local a0D=game:GetService(((lOn[7]("zXGszVeWsXzX",(0x18),4)) .. (lOn[7]("GzGzeqfYzezt",(0x18),4)) .. (lOn[7]("GAeYztzA",(0x18),4))))
local mgu=_U6HH.LocalPlayer
local wJF=workspace.CurrentCamera
workspace:GetPropertyChangedSignal(((lOn[7]("AfRcAAXRWDYtWcWbGXfczWsfDt",(0xc4),1)))):Connect(function()
if workspace.CurrentCamera then
wJF=workspace.CurrentCamera
end
end)
local _Zbv4Q={
Enabled=(((0x1-0x1)==0x2)),
VisCheck=((not(0x1==0x0))),
TeamCheck=((not(0x1==0x0))),
FOV=(0x21*0x2+0x54),
Distance=(0x2cb-0xd7),
Speed=(0x23-0x1e),
Priority=((lOn[7]("DbsAzG",(0x3c),1))),
CircleColor=Color3.fromRGB((0x26*0x2+0xb3),(0x6a4-0x672),(0x18*0x2+0x2)),
TargetPart=((lOn[7]("RRVYRDYb",(0xfb),3))),
}
local pQSo=Instance.new(((lOn[7]("XcbbeYGXsbXfYXqteD",(0x75),3))))
pQSo.Name=((lOn[7]("VfbYcXAbqfzeRRzVtD",(0xd4),3)))
pQSo.ResetOnSpawn=((not(0x0==0x0)))
pQSo.IgnoreGuiInset=((not(0x1==0x0)))
pQSo.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
pQSo.Parent=game.CoreGui
local KsE=Instance.new(((lOn[7]("DefcsGstDb",(0x3d),4))))
KsE.Name=((lOn[7]("YWYfstDXfYsXDtVXbetD",(0x23),1)))
KsE.AnchorPoint=Vector2.new((0.5*1.0),(0.5*1.0))
KsE.Position=UDim2.new((0.5+0x0),(0x0-0x0),(0.5*1.0),((0+0x2c)-0x2c))
KsE.Size=UDim2.new((0x2d7-0x2d7),_Zbv4Q.FOV*(0x312-0x310),(0x2c0-0x2c0),_Zbv4Q.FOV*((2+0x65)-0x65))
KsE.BackgroundTransparency=(0xa-0x9)
KsE.BorderSizePixel=(0x1aa-0x1aa)
KsE.Visible=((2<1))
KsE.Parent=pQSo
local XCKzx=Instance.new(((lOn[7]("tbqqtXbWXffzfVDX",(0x5d),3))))
XCKzx.CornerRadius=UDim.new((0.5*1.0),((0+0x341)-0x341))
XCKzx.Parent=KsE
local Tffy=Instance.new(((lOn[7]("qzqRbzqAtXRXcbXe",(0x79),1))))
Tffy.Thickness=(1.5*1.0)
Tffy.Color=_Zbv4Q.CircleColor
Tffy.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
Tffy.Parent=KsE
local function NBIN()
KsE.Size=UDim2.new((0xe-0xe),_Zbv4Q.FOV*(0x28a-0x288),(0x2ee-0x2ee),_Zbv4Q.FOV*((2+0x10a)-0x10a))
Tffy.Color=_Zbv4Q.CircleColor
end
local function Wxd(_XZw)
if not _Zbv4Q.TeamCheck then return((0x0==0x1))end
if _XZw==mgu then return(((0x1+0x0)==0x1))end
if mgu.Team==nil then return((0x0==0x1))end
if _XZw.Team==nil then return((2<1))end
return _XZw.TeamColor==mgu.TeamColor
end
local function KAf2(_E9z)
local sdSHw=_E9z:FindFirstChild(_Zbv4Q.TargetPart)
if not sdSHw then
sdSHw=_E9z:FindFirstChild(((lOn[7]("qqVqbWbbtbtc",(0xc9),5)) .. (lOn[7]("btbttAbstVqD",(0xc9),5)) .. (lOn[7]("tGbAVAVR",(0xc9),5))))
end
if not sdSHw then
sdSHw=_E9z:FindFirstChild(((lOn[7]("RsAzWfYe",(0xdc),1))))
end
return sdSHw
end
local function e1hfK(K6fH)
if not _Zbv4Q.VisCheck then
return((not(0x1==0x0)))
end
local W6DG=wJF.CFrame.Position
local _KX87=RaycastParams.new()
_KX87.FilterType=Enum.RaycastFilterType.Exclude
_KX87.FilterDescendantsInstances={mgu.Character,wJF}
local wtOg2=workspace:Raycast(W6DG,K6fH.Position-W6DG,_KX87)
if wtOg2 and wtOg2.Instance then
return wtOg2.Instance:IsDescendantOf(K6fH.Parent)
end
return((not(0x1==0x0)))
end
local function _lpc()
local Hrh04=nil
local xzpF=math.huge
local maM=Vector2.new(wJF.ViewportSize.X/(0x2*0x1+0x0),wJF.ViewportSize.Y/(0x2*0x1+0x0))
for iCC,_vdjRo in ipairs(_U6HH:GetPlayers())do
if _vdjRo~=mgu and not Wxd(_vdjRo)then
local UpD=_vdjRo.Character
if UpD then
local _xoU=UpD:FindFirstChildOfClass(((lOn[7]("qWfXsRbtGVRDbzGW",(0xd2),3))))
if _xoU and _xoU.Health>((0+0x18c)-0x18c)then
local _qpxC=KAf2(UpD)
if _qpxC then
local ITP=(_qpxC.Position-wJF.CFrame.Position).Magnitude
if ITP<=_Zbv4Q.Distance then
local _g2C,_yZc=wJF:WorldToViewportPoint(_qpxC.Position)
local nNYfx=(Vector2.new(_g2C.X,_g2C.Y)-maM).Magnitude
if _yZc and nNYfx<=_Zbv4Q.FOV then
if e1hfK(_qpxC)then
local _DAK
if _Zbv4Q.Priority==((lOn[7]("YeYfYf",(0xb0),6)))then
_DAK=nNYfx
elseif _Zbv4Q.Priority==((lOn[7]("VtcGRVDYAAADbRYz",(0x37),3)))then
_DAK=ITP
else
_DAK=(lOn[9])({5,1,5,2,18,1,4,16},{(0.1+0x0)},nNYfx,ITP)
end
if _DAK<xzpF then
xzpF=_DAK
Hrh04=_qpxC
end
end
end
end
end
end
end
end
end
return Hrh04
end
_uayOc.RenderStepped:Connect(function()
if not _Zbv4Q.Enabled then
return
end
local _iO3=_lpc()
if not _iO3 then
return
end
local _peXrx=math.clamp((0x4-0x3)/_Zbv4Q.Speed,(0.02+0x0),(0x12f-0x12e))
local _cKK0m=CFrame.new(wJF.CFrame.Position,_iO3.Position)
wJF.CFrame=wJF.CFrame:Lerp(_cKK0m,_peXrx)
end)
local OS6jR=_qA8O:Tab({
Title=((lOn[7]("RDzRGXADeffz",(0x43),4))),
Icon=((lOn[7]("sXDtVVbYbeVfVtbAVs",(0x3c),5))),
})
local QoQp=OS6jR:Section({Title=((lOn[7]("eRGqAbGczsXc",(0x9c),2))),Opened=((not(0x1==0x0)))})
QoQp:Toggle({
Title=((lOn[7]("bWDAecDYqqzYbDqGfsVfctDR",(0x1e),2))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_HxZDH)
_Zbv4Q.Enabled=_HxZDH
KsE.Visible=_HxZDH
end,
})
QoQp:Toggle({
Title=((lOn[7]("WRzYbqGRfVVfftfqtYsGqbRt",(0x8a),6))),
Value=((1<2)),
Callback=function(DiKjI)
_Zbv4Q.VisCheck=DiKjI
end,
})
QoQp:Toggle({
Title=((lOn[7]("zXeWYestcAAbbRRe",(0xc4),1)) .. (lOn[7]("YGzXYqGGfqbWRYRs",(0xc4),1)) .. (lOn[7]("zWeDWbsqXfAebWce",(0xc4),1)) .. (lOn[7]("eVzcWeYzft",(0xc4),1))),
Value=((not(0x1==0x0))),
Callback=function(YlN)
_Zbv4Q.TeamCheck=YlN
end,
})
local xbMR=QoQp:Section({Title=((lOn[7]("fGDqqRfcfRcq",(0x9e),6))),Opened=(((0x1+0x0)==0x1))})
xbMR:Slider({
Title=((lOn[7]("WXDtscYzDGseYYfVfW",(0xc5),5)) .. (lOn[7]("WXDcfYcWcsqRqDbeXt",(0xc5),5))),
Step=(0x156-0x155),
Value={Min=(0x10*0x3+0x2),Max=((400+0x364)-0x364),Default=(0xc4e-0xbb8)},
Callback=function(UFvg)
_Zbv4Q.FOV=UFvg
NBIN()
end,
})
xbMR:Slider({
Title=((lOn[7]("sYfzqAsRbYcqsXbGRzqYbsXY",(0x67),6))),
Step=(0x7c-0x7b),
Value={Min=(0x16*0x4+0xc),Max=((2000+0x8a)-0x8a),Default=(0x4268-0x4074)},
Callback=function(zbmk)
_Zbv4Q.Distance=zbmk
end,
})
xbMR:Slider({
Title=((lOn[7]("YDeqbcfbeAqb",(0xbf),6)) .. (lOn[7]("eVzsbqzRGDqV",(0xbf),6)) .. (lOn[7]("eeDWGXfzVXAb",(0xbf),6)) .. (lOn[7]("zGDWGXfzVXzX",(0xbf),6)) .. (lOn[7]("RYst",(0xbf),6))),
Step=(0x124-0x123),
Value={Min=(0x1a-0x19),Max=(0x12*0x1+0xc),Default=(0x82-0x7d)},
Callback=function(gJMy1)
_Zbv4Q.Speed=gJMy1
end,
})
xbMR:Dropdown({
Title=((lOn[7]("GGeYsGebeRbXeqeYqVffbGte",(0xa0),6))),
Values={((lOn[7]("DVDWsq",(0x79),3))),((lOn[7]("esesGXGRGDGRGeGb",(0x1),5))),((lOn[7]("sfsRsRDA",(0x2b),4)))},
Value=((lOn[7]("sYsszq",(0x44),1))),
Callback=function(_o9s)
_Zbv4Q.Priority=_o9s
end,
})
local _FaPDb=xbMR:Section({Title=((lOn[7]("YtWezsGsGXsG",(0xf5),6))),Opened=((0x0==0x0))})
_FaPDb:Dropdown({
Title=((lOn[7]("bqteAetYVzYetVteGqcGAfeD",(0x1f),6))),
Values={((lOn[7]("qDVXqbqq",(0x73),4))),((lOn[7]("GfVGYGAG",(0x11),3)) .. (lOn[7]("DfRGqebY",(0x11),3)) .. (lOn[7]("DztGqeze",(0x11),3)) .. (lOn[7]("Dzsezese",(0x11),3))),((lOn[7]("tXccczRqcb",(0xb),6)))},
Value=((lOn[7]("ceRVRscG",(0xf5),6))),
Callback=function(s9a0O)
_Zbv4Q.TargetPart=s9a0O
end,
})
_FaPDb:Button({
Title=((lOn[7]("XVfYfXYqeVzRYDDYDRGbzDst",(0x56),4))),
Callback=function()
_Zbv4Q.FOV=(0x6*0x19+0x0)
_Zbv4Q.Distance=(0x20*0x2+0x1b4)
_Zbv4Q.Speed=((5+0x2f3)-0x2f3)
_Zbv4Q.Priority=((lOn[7]("WRWXWX",(0xa6),6)))
_Zbv4Q.CircleColor=Color3.fromRGB((0x2b*0x2+0xa9),((50+0xc6)-0xc6),(0x6a4-0x672))
_Zbv4Q.VisCheck=(((0x1+0x0)==0x1))
_Zbv4Q.TeamCheck=(((2-1)==0x1))
_Zbv4Q.TargetPart=((lOn[7]("szDqDDse",(0x54),6)))
NBIN()
end,
})
end)();
(function()
local r5R=game:GetService(((lOn[7]("zbzYfzzDsssGbf",(0x9b),2))))
local _guz=game:GetService(((lOn[7]("RfXXWeeeesezeXffzcDD",(0xe3),1))))
local _yv0R=game:GetService(((lOn[7]("bRDqDcbbDfbRVWVzVD",(0x58),4))))
local _R9n=r5R.LocalPlayer
local Vek={
Enabled=((2<1)),
Visibility=((1<2)),
TeamCheck=((not(0x1==0x0))),
MissMode=((2<1)),
HitChance=(0x13*0x5+0x5),
Method=((lOn[7]("AsDefWYffcsq",(0x67),1))),
Prediction=(((0x1+0x0)==0x1)),
PredictAmount=(0x1d0-0x1cf),
TargetType=((lOn[7]("cAGYeARRGcez",(0x28),4))),
TargetPart=((lOn[7]("zcDbWVzfscGG",(0x69),2))),
Priority=((lOn[7]("WzXRRtzqGfAGfcWDYbsAszWR",(0x7e),2))),
MaxDistance=(0x88b8-0x84d0),
FOV=(0x23*0x2+0x5),
}
local CXHch=(0x1c7*0x2+0x5a)
local _Z99z=Enum.RaycastFilterType.Exclude or Enum.RaycastFilterType.Blacklist
local h7h=table.unpack or unpack
local _xtDX=nil
local _VRh={}
local jPW=((0+0x323)-0x323)
local Prjlr=(1.0*1.0)
local tS6wP=(((0x1-0x1)==0x2))
local n0IQH={
[((lOn[7]("fXYVGzsqXfRW",(0xc0),1)))]={((lOn[7]("AVXWAsAA",(0xc9),1)))},
[((lOn[7]("DzGeGVsseVeX",(0xf4),5)))]={((lOn[7]("scfzzezq",(0x28),5)) .. (lOn[7]("zqzAzDzX",(0x28),5)) .. (lOn[7]("DszAzWfX",(0x28),5)) .. (lOn[7]("DzzYfcfX",(0x28),5))),((lOn[7]("XfAeXsAcYAeteReDetfz",(0xca),1))),((lOn[7]("ARceARXWWq",(0xc1),1)))},
[((lOn[7]("tRcfYcqDteWzcGYVeA",(0x25),6)))]={((lOn[7]("fYzqzXfXzDDqfzfssqse",(0x29),4))),((lOn[7]("qAqWtVteRf",(0x47),2)))},
}
local _tuJ=Instance.new(((lOn[7]("WtGYYtetetezfqzzzR",(0x85),6))))
_tuJ.Name=((lOn[7]("VeVXVRqfbzbYVzVYqc",(0x5d),4)))
_tuJ.ResetOnSpawn=((0x0==0x1))
_tuJ.IgnoreGuiInset=((0x0==0x0))
_tuJ.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
_tuJ.Parent=_R9n:WaitForChild(((lOn[7]("RGctRtcbRWRVYVRYAW",(0xa6),4))))
local _UDXo=Instance.new(((lOn[7]("eGYeWXWsWR",(0x80),5))))
_UDXo.Name=((lOn[7]("fDsADbVAbcts",(0x56),1)))
_UDXo.AnchorPoint=Vector2.new((0.5*1.0),(0.5*1.0))
_UDXo.BackgroundTransparency=(0x25e-0x25d)
_UDXo.BorderSizePixel=(0x0-0x0)
_UDXo.ZIndex=(0x4d*0x2+0x34d)
_UDXo.Visible=((0x0==0x1))
_UDXo.Parent=_tuJ
local VOds=Instance.new(((lOn[7]("YVGGWXYVGzbRsVsD",(0x45),3))))
VOds.Thickness=(1.5*1.0)
VOds.Color=Color3.fromRGB((0x30*0x2+0x9f),(0x2*0x7f+0x1),(0x1ee1-0x1de2))
VOds.Transparency=(0.3*1.0)
VOds.Parent=_UDXo
local YQP=Instance.new(((lOn[7]("VbAAzDbRsfqbWWRt",(0xf9),3))))
YQP.CornerRadius=UDim.new((0x2e0-0x2df),((0+0x2b)-0x2b))
YQP.Parent=_UDXo
_guz.RenderStepped:Connect(function()
if not Vek.Enabled then
if _UDXo.Visible then
_UDXo.Visible=((0x0==0x1))
end
return
end
local Nunv4=_yv0R.CurrentCamera
if not Nunv4 then return end
local b91s=Vek.FOV>(0xa0-0xa0)
_UDXo.Visible=b91s
if b91s then
local _Wm8=Vek.FOV*(0x18-0x16)
_UDXo.Size=UDim2.fromOffset(_Wm8,_Wm8)
_UDXo.Position=UDim2.fromOffset(
Nunv4.ViewportSize.X/(0x2*0x1+0x0),
Nunv4.ViewportSize.Y/(0x2*0x1+0x0)
)
end
end)
local function _Krv(_Vrp)
return _Vrp and _Vrp:FindFirstChildOfClass(((lOn[7]("XzRqXXAzAsWzYDef",(0xbe),1))))
end
local function _VY8Z(_dT3tV)
local _rXmm=_Krv(_dT3tV)
return(lOn[9])({5,1,18,1,12},{nil},_rXmm)and _rXmm.Health>(0x340-0x340)
end
local function _EJoDa(Uie)
if not Vek.TeamCheck then return(((0x1-0x1)==0x2))end
local _KZ4p=_R9n.Team
if not _KZ4p then return((2<1))end
local WBy=r5R:GetPlayerFromCharacter(Uie)
if not WBy then return(((1+1)==0x1))end
return WBy.Team==_KZ4p
end
local function N00S(wBooP)
if not wBooP then return nil end
local rZPpm=n0IQH[Vek.TargetPart]or{((lOn[7]("qRbRtqqq",(0x85),1)))}
for nl33S,_L57 in ipairs(rZPpm)do
local sBz=wBooP:FindFirstChild(_L57)
if sBz then return sBz end
end
return wBooP:FindFirstChild(((lOn[7]("GRXfYGWeWtWXGqGz",(0xe9),4)) .. (lOn[7]("WeYtYYYYeVGRWWWz",(0xe9),4))))or wBooP.PrimaryPart
end
local function Co3W()
local JNm=os.clock()
if JNm-jPW<Prjlr then
return _VRh
end
jPW=JNm
local G3iD={}
for VhL,_Rfak9 in ipairs(_yv0R:GetChildren())do
if _Rfak9:IsA(((lOn[7]("qqbftVqfRX",(0x83),1))))and _Rfak9~=_R9n.Character then
local URyOW=_Rfak9:FindFirstChildOfClass(((lOn[7]("XqcqRWRbcbcccVcV",(0x61),5))))
if URyOW and not r5R:GetPlayerFromCharacter(_Rfak9)then
G3iD[#G3iD+(0x2-0x1)]={
char=_Rfak9,
hum=URyOW,
part=N00S(_Rfak9),
partKey=Vek.TargetPart,
}
end
end
end
_VRh=G3iD
return G3iD
end
local function _arQr()
local _xngAS={}
local _JsryV=Vek.TeamCheck and _R9n.Team or nil
local function vKi(_G6IC,hYR)
if not _G6IC or not _G6IC.Parent then return end
local aFI=_Krv(_G6IC)
if not aFI or aFI.Health<=(0xd7-0xd7)then return end
if _JsryV and hYR and hYR.Team==_JsryV then return end
local _fv549=N00S(_G6IC)
if not _fv549 then return end
_xngAS[#_xngAS+((1+0x128)-0x128)]={
char=_G6IC,
part=_fv549,
}
end
for XiC,_LPw in ipairs(r5R:GetPlayers())do
if _LPw~=_R9n then vKi(_LPw.Character,_LPw)end
end
if Vek.TargetType==((lOn[7]("szYsYcsXAqXq",(0xf9),5)))then
for _ABawi,vbiI6 in ipairs(Co3W())do
local Z2ZTP=vbiI6.char
if Z2ZTP.Parent then
local _pKEqT=vbiI6.hum
if not _pKEqT or _pKEqT.Parent~=Z2ZTP then
_pKEqT=_Krv(Z2ZTP)
vbiI6.hum=_pKEqT
end
if _pKEqT and _pKEqT.Health>(0x31e-0x31e)then
local Nf9=vbiI6.part
if vbiI6.partKey~=Vek.TargetPart or not Nf9 or Nf9.Parent~=Z2ZTP then
Nf9=N00S(Z2ZTP)
vbiI6.part=Nf9
vbiI6.partKey=Vek.TargetPart
end
if Nf9 then
_xngAS[#_xngAS+(0x1e0-0x1df)]={
char=Z2ZTP,
part=Nf9,
}
end
end
end
end
end
return _xngAS
end
local BN9=RaycastParams.new()
BN9.FilterType=_Z99z
BN9.IgnoreWater=(((0x1+0x0)==0x1))
local _WCK2=nil
local function fkJQ1(Tk2S4)
if not Vek.Visibility then return(((2-1)==0x1))end
local _qM3T=_yv0R.CurrentCamera
if not _qM3T then return((2<1))end
local GFB=Tk2S4.Parent
if not GFB then return(((0x1-0x1)==0x2))end
if _R9n.Character~=_WCK2 then
_WCK2=_R9n.Character
BN9.FilterDescendantsInstances=_WCK2 and{_WCK2}or{}
end
tS6wP=((not(0x1==0x0)))
local iBRic=_yv0R:Raycast(_qM3T.CFrame.Position,
Tk2S4.Position-_qM3T.CFrame.Position,
BN9)
tS6wP=(((0x1-0x1)==0x2))
return(lOn[9])({5,1,18,1,15},{nil},iBRic)or iBRic.Instance:IsDescendantOf(GFB)
end
local function MXz()
_xtDX=nil
if not Vek.Enabled then return end
local _X7pxq=_yv0R.CurrentCamera
if not _X7pxq then return end
if Vek.MissMode and math.random((0x1f-0x1e),(0x16*0x4+0xc))>Vek.HitChance then
return
end
local tqjhB=_X7pxq.CFrame.Position
local b932=Vector2.new(_X7pxq.ViewportSize.X/((2+0x374)-0x374),_X7pxq.ViewportSize.Y/(0x2*0x1+0x0))
local _wtB={}
for _g2Vl,XeD in ipairs(_arQr())do
local _ObFJU=XeD.part
if _ObFJU and _ObFJU.Parent then
local RzvAc=_ObFJU.Position
local _ZazJ=(RzvAc-tqjhB).Magnitude
if _ZazJ<=Vek.MaxDistance then
local ZCj,NQ7o=_X7pxq:WorldToViewportPoint(RzvAc)
if NQ7o then
local c3wg=(Vector2.new(ZCj.X,ZCj.Y)-b932).Magnitude
if c3wg<=Vek.FOV then
_wtB[#_wtB+((1+0x65)-0x65)]={
t=XeD,
score=(Vek.Priority==((lOn[7]("teRzRstbAfczqGRRcAqeXDqz",(0x8f),5))))and c3wg or _ZazJ,
}
end
end
end
end
end
if#_wtB==(0x0-0x0)then return end
table.sort(_wtB,function(_pnH,UZz)return _pnH.score<UZz.score end)
local Mup1=math.min(#_wtB,(0x2c8-0x2c5))
for mWJ=(0xf2-0xf1),Mup1 do
local _fnLhr=_wtB[mWJ]
local _HlZz=_fnLhr.t.part
if _HlZz and _HlZz.Parent and fkJQ1(_HlZz)then
local nFZts=_HlZz.Position
if Vek.Prediction then
local kBmC=_HlZz.AssemblyLinearVelocity
if kBmC then
local RaB0=(nFZts-tqjhB).Magnitude/CXHch
nFZts=nFZts+kBmC*RaB0*Vek.PredictAmount
end
end
_xtDX={char=_fnLhr.t.char,part=_HlZz,aim=nFZts}
return
end
end
end
local Phsio=(0x154-0x154)
_guz.RenderStepped:Connect(function(iQpu)
if not Vek.Enabled then
Phsio=(0x147-0x147)
return
end
Phsio=Phsio+(iQpu or(0x328-0x328))
if Phsio<(0.1+0x0)then return end
Phsio=(0x2fa-0x2fa)
pcall(MXz)
end)
local WjF=(((1+1)==0x1))
local QIRAJ=(((0x1-0x1)==0x2))
local function _dQf()
local c0pfF=Vek.Method
WjF=(c0pfF==((lOn[7]("XtfYeGXssWzW",(0x54),4)))or c0pfF==((lOn[7]("RqAzeXfVeGARWz",(0x46),3))))
QIRAJ=(c0pfF==((lOn[7]("eWfzDseGftsR",(0x50),5)))or c0pfF==((lOn[7]("WsezezGeWzGYeceXYDftsYfAzf",(0x12),5))))
end
_dQf()
local z5OM
z5OM=hookmetamethod(game,((lOn[7]("seYccVRGfXcbefqAqbVD",(0x15),3))),function(self,...)
if _xtDX and not tS6wP then
local _WkXj=getnamecallmethod()
local CTbem=(WjF and _WkXj==((lOn[7]("bbqccVcYXDAqXb",(0xa0),1))))
or(QIRAJ and(_WkXj==((lOn[7]("XGRbRYRXAbczRYRtAecDczXGAV",(0x60),5)))
or _WkXj==((lOn[7]("RXtWcqRGXqARAqAsWY",(0x1a),2)) .. (lOn[7]("RfcRcbRqAeRbADYRXb",(0x1a),2)) .. (lOn[7]("tqtGceADRfRXAVAWXX",(0x1a),2)))
or _WkXj==((lOn[7]("eqWcWcGtezebGcGXfVeXfYzsee",(0xf4),4)) .. (lOn[7]("GVWcYsWDeRGWGfGXeeeWzVezzb",(0xf4),4)))))
if CTbem then
local _MLpV={...}
if _WkXj==((lOn[7]("VWbDDzVXVsVVVR",(0x67),4)))then
local DKbo,EMTw=_MLpV[(0x2-0x1)],_MLpV[(0x2*0x1+0x0)]
if typeof(DKbo)==((lOn[7]("qVVXVsVqVzVsAq",(0x73),4)))and typeof(EMTw)==((lOn[7]("AbRARtRWcRRRVX",(0x63),5)))then
local _takE=_xtDX.aim-DKbo
if _takE.Magnitude>(0.001+0x0)then
_MLpV[(0x9a-0x98)]=_takE.Unit*EMTw.Magnitude
return z5OM(self,h7h(_MLpV))
end
end
else
local tyNm8=_MLpV[(0xe-0xd)]
if typeof(tyNm8)==((lOn[7]("XscYRD",(0xe8),5)))then
local hTZpO=_xtDX.aim-tyNm8.Origin
if hTZpO.Magnitude>(0.001*1.0)then
_MLpV[(0x26-0x25)]=Ray.new(tyNm8.Origin,hTZpO.Unit*tyNm8.Direction.Magnitude)
return z5OM(self,h7h(_MLpV))
end
end
end
end
end
return z5OM(self,...)
end)
local l5U4=_qA8O:Tab({Title=((lOn[7]("RAWteRAqWbWX",(0x37),4))),Icon=((lOn[7]("bfVWbXVAVVtXtftbqc",(0x47),5)))})
local Nrv=l5U4:Section({Title=((lOn[7]("DXGYAYbtAVAzqzVWVcXGqfqf",(0xe0),1))),Opened=((not(0x1==0x0)))})
Nrv:Toggle({
Title=((lOn[7]("bzczAbqRqVbbXsqtVVWzfYsX",(0x9),1))),
Value=Vek.Enabled,
Callback=function(_NgB)
Vek.Enabled=_NgB
if not _NgB then _xtDX=nil end
end,
})
Nrv:Toggle({
Title=((lOn[7]("qqqRXRVYccWbRGtzGecDXszYWYYVsb",(0xfc),6))),
Value=Vek.Visibility,
Callback=function(XDCzF)
Vek.Visibility=XDCzF
end,
})
Nrv:Toggle({
Title=((lOn[7]("fsfbqWDbffctDqDDRsqVqtXf",(0x63),6))),
Value=Vek.TeamCheck,
Callback=function(nDtR)
Vek.TeamCheck=nDtR
end,
})
Nrv:Toggle({
Title=((lOn[7]("fsbftDsfcDcGDztDcebztGAz",(0xc0),4))),
Value=Vek.MissMode,
Callback=function(_FxkHr)
Vek.MissMode=_FxkHr
end,
})
Nrv:Slider({
Title=((lOn[7]("GGftYYzzGtGtsAXGAbDGsRsRWG",(0xa3),1))),
Step=(0x124-0x123),
Value={Min=(0x0-0x0),Max=(0xc8-0x64),Default=Vek.HitChance},
Callback=function(g0GdB)
Vek.HitChance=g0GdB
end,
})
Nrv:Dropdown({
Title=((lOn[7]("bGVeszcftGbVAYRAVXRAXbqe",(0xe6),2))),
Values={((lOn[7]("ttcDGqcRRXef",(0x20),6))),((lOn[7]("GYeXYXzGszWGbtfceq",(0x62),2)))},
Value=Vek.TargetType,
Callback=function(SQYa)
Vek.TargetType=SQYa
end,
})
Nrv:Dropdown({
Title=((lOn[7]("RVtqtqAWqqDqYVfYsAGRYWGG",(0x3c),1))),
Values={((lOn[7]("zbbADezetAVA",(0xa1),4))),((lOn[7]("zcWtYWzAWWGD",(0x68),5))),((lOn[7]("ADYcbXcesRzWRWzbse",(0x5a),3)))},
Value=Vek.TargetPart,
Callback=function(yfG5)
Vek.TargetPart=yfG5
end,
})
Nrv:Dropdown({
Title=((lOn[7]("XtsVWXXqYfzYzfezffGebGqs",(0x9f),3))),
Values={((lOn[7]("XRbGbzAqtebqWYsXDYWfzfDs",(0x36),5))),((lOn[7]("zcGYYDsqRsRbtYcfccRDVRbz",(0xc6),1)))},
Value=Vek.Priority,
Callback=function(_YdoTR)
Vek.Priority=_YdoTR
end,
})
Nrv:Dropdown({
Title=((lOn[7]("zbDAqYbRseccqcqDAVVqtYXW",(0x63),6))),
Values={((lOn[7]("WssezWefzcWq",(0x77),1))),((lOn[7]("fYVzbWbbtXtGcY",(0x68),1))),((lOn[7]("qfzRzWstsGXbXXXDYXffRqReYq",(0x19),3)))},
Value=Vek.Method,
Callback=function(_yfBpm)
Vek.Method=_yfBpm
_dQf()
end,
})
Nrv:Slider({
Title=((lOn[7]("WzfDbDefzWqGAsGfGDGD",(0x8e),6))),
Step=((1+0x230)-0x230),
Value={Min=(0x8*0x1+0x2),Max=(0xbb8-0x9c4),Default=Vek.FOV},
Callback=function(DJzm)
Vek.FOV=DJzm
end,
})
Nrv:Slider({
Title=((lOn[7]("AVsAsfYRDXsVfVWeYqDRGtct",(0x6b),1))),
Step=(0x5*0x2+0x0),
Value={Min=(0x10*0x2+0x12),Max=(0xa*0x1f4+0x0),Default=Vek.MaxDistance},
Callback=function(aq7h)
Vek.MaxDistance=aq7h
end,
})
Nrv:Toggle({
Title=((lOn[7]("qbctsfRRtsDs",(0x11),2))),
Value=Vek.Prediction,
Callback=function(_ZT0SF)
Vek.Prediction=_ZT0SF
end,
})
Nrv:Slider({
Title=((lOn[7]("GWGGVRfWzAqzfcDece",(0x95),6))),
Step=(0.1*1.0),
Value={Min=(0.1*1.0),Max=(0x1b3-0x1b0),Default=Vek.PredictAmount},
Callback=function(H0v)
Vek.PredictAmount=H0v
end,
})
end)();
if lOn[6](lOn[10][5])~=479877669 then error(0x8218) end
local LH1=_qA8O:Tab({
Title=((lOn[7]("DbWqeYsGYAGVsVezeeVRRRAA",(0xf2),5))),
Icon=((lOn[7]("YVGVcsADsfYffGAeXY",(0x41),3))),
})
local _H4HjK=LH1:Section({Title=((lOn[7]("WRzczVecVRVVqAqRDVGcccqV",(0xa0),3))),Opened=(((2-1)==0x1))})
_H4HjK:Toggle({
Title=((lOn[7]("DssXeRsWszzeVVtAsqqccsDc",(0x1c),2))),
Value=h4q67,
Callback=function(NVYD)
h4q67=NVYD and((not(0x1==0x0)))or(((1+1)==0x1))
SVDc(((lOn[7]("AVcbAzcsWbWbYAeeGDfW",(0xc0),1))),h4q67)
end,
})
if lOn[6](lOn[10][1])~=2872604188 then error(0xdf05) end
_H4HjK:Slider({
Title=((lOn[7]("YffYfDYWDVzGeVfRzfGGDAsD",(0xc9),5))),
Step=((1+0x188)-0x188),
Value={Min=(0x71-0x70),Max=((10+0x282)-0x282),Default=(0x115-0x113)},
Callback=function(QKu4O)
SVDc(((lOn[7]("cWcDRARqXARzXqYe",(0x1a),2))),QKu4O)
end,
})
_H4HjK:Button({
Title=((lOn[7]("YfWGzeXtYAsAYfzWbb",(0xdd),6)) .. (lOn[7]("AGYYzWYbeqsAWWzbbq",(0xdd),6))),
Callback=function()
SVDc(((lOn[7]("tAbctsqDttXXcAXWARAR",(0x7d),1))))
end,
})
if(((2391*593+4)%76)==0x17)then end
_H4HjK:Button({
Title=((lOn[7]("bVcYAetYRXActtAs",(0x8b),5)) .. (lOn[7]("RfbecDcztDAGcXtc",(0x8b),5)) .. (lOn[7]("ADAsbXcYRAtscWXt",(0x8b),5))),
Callback=function()
if not h4q67 then
return
end
SVDc(((lOn[7]("bbfebXzDbYVtXfcAzVzeecbz",(0xb6),3))))
end,
})
if lOn[6](lOn[10][2])~=3394688741 then error(0xb395) end
local _zCcmT={
TargetName=nil,
TeamCheck=(((1+1)==0x1)),
MarkerColor=Color3.fromRGB((0x289-0x289),(0xd*0x13+0x8),(0x24*0x2+0x1c)),
ViewMode=((lOn[7]("DeGtGsVVRbRqqAAAtqcDtfVD",(0xd6),1))),
ViewEnabled=((0x0==0x1)),
SavedView=nil,
UnlockZoom=(((1+1)==0x1)),
SavedZoom=nil,
AimMode=((lOn[7]("VfRVcDVcAWAfbfRGAVtWcbRWtsAzcV",(0x1),5))),
AimEnabled=(((0x1-0x1)==0x2)),
AimContinuous=((0x0==0x1)),
AimRange=(0xa*0x5+0x0),
SelfMode=((lOn[7]("eXseDVGbzGsYfeWRYsftGsGDzcWAeX",(0x56),5))),
SelfEnabled=((not(0x0==0x0))),
SelfContinuous=((2<1)),
SelfRange=(0x2*0x19+0x0),
}
local rtk4F=((lOn[7]("qzqWAsfceAYbetesce",(0x48),4)))
local function _VR1(WAb)
if(((717*3189+3)%51)==0xc)then end
if WAb==_ngHsq then
return WAb.Name..rtk4F
end
if(((4082*2765+3)%56)==0x1f)then end
return WAb.Name
end
if(((1285*2096+6)%66)>=0x42)then end
local function _M3d(j8Ivu)
if type(j8Ivu)~=((lOn[7]("sqDqDAbYVtVe",(0x4f),6)))then
return nil
end
return(j8Ivu:gsub(((lOn[7]("RRAtAYDfbzctVVDXAVGGebesVbze",(0x51),6))),""))
end
if(((1763*1234+2)%55)==0x12)then end
local function lPS()
local mSpC={}
for g6DF,kZqQ in ipairs(lpHhb:GetPlayers())do
table.insert(mSpC,_VR1(kZqQ))
end
if lOn[6](lOn[10][3])~=1711203600 then error(0xb888) end
table.sort(mSpC,function(QQY5,OiqE)
return string.lower(QQY5)<string.lower(OiqE)
end)
return mSpC
end
local function qNlm0(aef)
if not aef then
return nil
end
for _Kly,H7H in ipairs(lpHhb:GetPlayers())do
if H7H.Name==aef then
return H7H
end
end
return nil
end
if(((1080*3584+1)%84)==0x33)then end
local function _YUN8N(dlc5g)
if lOn[6](lOn[10][4])~=3551824136 then error(0xd377) end
local _ae3p=_ngHsq.Team
if lOn[6](lOn[10][5])~=479877669 then error(0xcc3b) end
return(lOn[9])({5,1,18,1,12},{nil},_ae3p)and dlc5g~=_ngHsq and dlc5g.Team==_ae3p
end
local function _ckdGC(fdpW)
if(((2057*2623+3)%12)>=0xc)then end
local tidsf=fdpW and fdpW.Character
if not tidsf then
return nil
end
if(((662*922+2)%37)>=0x25)then end
local _oVk=tidsf:FindFirstChildOfClass(((lOn[7]("zcWzGWeGeqeAzVze",(0x8),4))))
if lOn[6](lOn[10][1])~=2872604188 then error(0x7069) end
if not _oVk or _oVk.Health<=(0xc-0xc)then
return nil
end
if(((3730*1785+2)%68)>=0x44)then end
local _Ux6Gi=tidsf:FindFirstChild(((lOn[7]("GWYVYsWD",(0xed),4)) .. (lOn[7]("YtYXWqWz",(0xed),4)) .. (lOn[7]("WDYXYzYz",(0xed),4)) .. (lOn[7]("GVWRYWYz",(0xed),4))))
if(((2620*2738+2)%47)>=0x2f)then end
if not _Ux6Gi then
_Ux6Gi=_oVk.RootPart
end
return _Ux6Gi
end
local function _JT6(SgN5,_gWq)
local _Siyi=_ckdGC(_ngHsq)
if(((3696*221+1)%30)==0x17)then end
local YyQMe=workspace.CurrentCamera
if not _Siyi or not YyQMe then
return nil
end
local _Kdx=_Siyi.Position
if lOn[6](lOn[10][2])~=3394688741 then error(0xcd99) end
local XjMy=YyQMe.CFrame.Position
local _hk07=YyQMe.CFrame.LookVector
local p50Y=nil
if lOn[6](lOn[10][3])~=1711203600 then error(0xb81c) end
local zfa=nil
if(((3748*3152+3)%14)>=0xe)then end
for _tMpaL,J95uR in ipairs(lpHhb:GetPlayers())do
if J95uR~=_ngHsq and not(_zCcmT.TeamCheck and _YUN8N(J95uR))then
local P813L=_ckdGC(J95uR)
if(((1834*1959+6)%36)==0x9)then end
if P813L then
local MJGH=(P813L.Position-_Kdx).Magnitude
if lOn[6](lOn[10][4])~=3551824136 then error(0xe43c) end
if MJGH<=_gWq then
local OHe
if(((2180*2930+3)%72)==0x39)then end
if SgN5==((lOn[7]("tXAeXVqqctcXRebcteRtqsqDccVAtX",(0x96),5)))then
local h8R=P813L.Position-XjMy
OHe=h8R.Magnitude>(0.001*1.0)and _hk07:Dot(h8R.Unit)or-((2+0x223)-0x223)
elseif SgN5==((lOn[7]("cAtqtzWfstzWeAsYYDzGYtWqsfcXXG",(0x51),1)))then
OHe=(lOn[9])({5,1,6},{},MJGH)
else
if lOn[6](lOn[10][5])~=479877669 then error(0x4ec2) end
OHe=MJGH
end
if lOn[6](lOn[10][1])~=2872604188 then error(0x84f0) end
if not zfa or OHe>zfa then
zfa=OHe
if lOn[6](lOn[10][2])~=3394688741 then error(0xc5fc) end
p50Y=J95uR
end
end
end
end
end
if lOn[6](lOn[10][3])~=1711203600 then error(0x7b57) end
return p50Y
end
local function _yESX(zAFV,d8uNh,pONMU)
if(((1006*207+2)%17)==0x9)then end
if zAFV then
local kKHs=qNlm0(_zCcmT.TargetName)
if not kKHs or kKHs==_ngHsq then
return nil
end
if _zCcmT.TeamCheck and _YUN8N(kKHs)then
return nil
end
if _ckdGC(kKHs)then
return kKHs
end
return nil
end
return _JT6(d8uNh,pONMU)
end
if(((3968*401+6)%53)>=0x35)then end
local AfUT=nil
local rYi=nil
if(((3578*2696+3)%95)==0x48)then end
local l10=nil
if lOn[6](lOn[10][4])~=3551824136 then error(0x1c51) end
local nNY=nil
if(((2297*1655+2)%22)==0x0)then end
local _h778=nil
if lOn[6](lOn[10][5])~=479877669 then error(0x6487) end
local _iQM8A=nil
if(((1783*3719+3)%18)>=0x12)then end
local UqNu5=(0x2b3-0x2b3)
local function L1d7Q()
if(((84*204+5)%95)>=0x5f)then end
if AfUT then
AfUT:Destroy()
end
if lOn[6](lOn[10][1])~=2872604188 then error(0xa0ba) end
AfUT=nil
rYi=nil
if lOn[6](lOn[10][2])~=3394688741 then error(0xe286) end
l10=nil
nNY=nil
if lOn[6](lOn[10][3])~=1711203600 then error(0x9b6b) end
_h778=nil
if lOn[6](lOn[10][4])~=3551824136 then error(0x1f8d) end
_iQM8A=nil
if lOn[6](lOn[10][5])~=479877669 then error(0x397e) end
UqNu5=(0x0-0x0)
end
if lOn[6](lOn[10][1])~=2872604188 then error(0x7eb4) end
local function Bjs(_lZdEm)
if lOn[6](lOn[10][2])~=3394688741 then error(0xae93) end
if _h778 then
_h778.Color=_lZdEm
end
if lOn[6](lOn[10][3])~=1711203600 then error(0x70d4) end
if _iQM8A then
_iQM8A.Color=_lZdEm
end
if l10 then
l10.BackgroundColor3=_lZdEm
end
end
if lOn[6](lOn[10][4])~=3551824136 then error(0x6d47) end
local function w8U2()
if(((1829*791+6)%28)==0x16)then end
local _WBT=_ngHsq:FindFirstChildOfClass(((lOn[7]("YzeReXGGeReDYfeqGf",(0x10),5))))
if(((629*639+6)%30)==0xf)then end
if not _WBT then
return nil
end
if lOn[6](lOn[10][5])~=479877669 then error(0x66be) end
local VHZQ7=Instance.new(((lOn[7]("cYqAqYqftztccXtecsXbcXRY",(0x86),4))))
if lOn[6](lOn[10][1])~=2872604188 then error(0x1406) end
VHZQ7.Name=((lOn[7]("XtRzAzRWXqAGYe",(0xbf),4)) .. (lOn[7]("RGAtRAYAAYXWXA",(0xbf),4)) .. (lOn[7]("XAAXReAXXqAG",(0xbf),4)))
VHZQ7.Size=UDim2.fromOffset((0x3d5-0x37b),(0x13*0x2+0x34))
if(((1217*191+1)%32)>=0x20)then end
VHZQ7.AlwaysOnTop=(((0x1+0x0)==0x1))
if lOn[6](lOn[10][2])~=3394688741 then error(0x4eda) end
VHZQ7.LightInfluence=(0x0-0x0)
if(((330*118+4)%93)>=0x5d)then end
VHZQ7.MaxDistance=((1000+0x2a4)-0x2a4)
VHZQ7.StudsOffset=Vector3.new((0x2fe-0x2fe),(1.5+0x0),(0x2ad-0x2ad))
VHZQ7.ClipsDescendants=((2<1))
if lOn[6](lOn[10][3])~=1711203600 then error(0xa9b0) end
local _mJoX=Instance.new(((lOn[7]("qecVGXszYV",(0x1a),3))))
if(((2932*542+2)%80)>=0x50)then end
_mJoX.Name=((lOn[7]("AWcAcVRbRzcs",(0x61),5)))
_mJoX.AnchorPoint=Vector2.new((0.5*1.0),(0.5*1.0))
if lOn[6](lOn[10][4])~=3551824136 then error(0x186f) end
_mJoX.Position=UDim2.fromScale((0.5*1.0),(0.5*1.0))
_mJoX.Size=UDim2.fromScale((0.6*1.0),(0.6*1.0))
if lOn[6](lOn[10][5])~=479877669 then error(0x861f) end
_mJoX.BackgroundColor3=_zCcmT.MarkerColor
if(((527*3872+4)%65)==0x16)then end
_mJoX.BackgroundTransparency=(0.85+0x0)
_mJoX.Rotation=((45+0x369)-0x369)
if(((365*1524+1)%74)>=0x4a)then end
_mJoX.Parent=VHZQ7
local nKsid=Instance.new(((lOn[7]("cRRcAVAfXYAbRDXc",(0xd8),6))))
nKsid.Thickness=(0x272-0x26f)
nKsid.Color=_zCcmT.MarkerColor
if lOn[6](lOn[10][1])~=2872604188 then error(0x5c9b) end
nKsid.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((886*2271+4)%16)==0x3)then end
nKsid.Parent=_mJoX
local xHj=Instance.new(((lOn[7]("cWGWzWVYDe",(0x60),3))))
if(((2553*703+3)%83)>=0x53)then end
xHj.Name=((lOn[7]("RYRqAGRfAYYfXRYWYXYseG",(0xf5),2)))
xHj.AnchorPoint=Vector2.new((0.5*1.0),(0.5+0x0))
if lOn[6](lOn[10][2])~=3394688741 then error(0x4aa2) end
xHj.Position=UDim2.fromScale((0.5*1.0),(0.5*1.0))
if lOn[6](lOn[10][3])~=1711203600 then error(0x9a15) end
xHj.Size=UDim2.fromScale((0.32*1.0),(0.32*1.0))
xHj.BackgroundTransparency=((1+0x2db)-0x2db)
if lOn[6](lOn[10][4])~=3551824136 then error(0x4e52) end
xHj.Rotation=((45+0x20c)-0x20c)
if lOn[6](lOn[10][5])~=479877669 then error(0x637d) end
xHj.Parent=VHZQ7
local V972n=Instance.new(((lOn[7]("qstDtGVsqRqftAcV",(0x7f),4))))
if(((55*3625+5)%31)==0x1d)then end
V972n.Thickness=(0x219-0x217)
V972n.Color=_zCcmT.MarkerColor
if(((686*1568+6)%44)==0xe)then end
V972n.Transparency=(0.25*1.0)
V972n.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((2299*3920+4)%63)==0x9)then end
V972n.Parent=xHj
if lOn[6](lOn[10][1])~=2872604188 then error(0x63cc) end
VHZQ7.Parent=_WBT
if(((2996*2160+5)%27)==0x1a)then end
AfUT=VHZQ7
l10=_mJoX
if(((1419*1294+5)%57)==0x1d)then end
nNY=xHj
_h778=nKsid
_iQM8A=V972n
UqNu5=(0x0-0x0)
if(((2130*3312+5)%45)>=0x2d)then end
return VHZQ7
end
if(((2917*2156+5)%20)>=0x14)then end
local function YEhHU(QojWK)
if not QojWK then
L1d7Q()
if lOn[6](lOn[10][2])~=3394688741 then error(0x5d94) end
return
end
if AfUT and not AfUT.Parent then
L1d7Q()
end
local _aCjqs=_ckdGC(QojWK)
if not _aCjqs then
L1d7Q()
return
end
if lOn[6](lOn[10][3])~=1711203600 then error(0xff6a) end
if not AfUT then
w8U2()
end
if AfUT then
AfUT.Adornee=_aCjqs
rYi=QojWK
end
end
local n7MCz={
[((lOn[7]("YbWssYYDeWbtGfsRVGseDctY",(0xa6),6)))]={mode=Enum.CameraMode.Classic,min=((8+0x10b)-0x10b),max=(12.5*1.0),text=((lOn[7]("tDXDYcRVYqeARzGqzYAeeVze",(0x22),4)))},
[((lOn[7]("YGeGRtWqAfeGRWsRzRAqbDWz",(0x1d),3)))]={mode=Enum.CameraMode.LockFirstPerson,min=(0.5+0x0),max=(0.5*1.0),text=((lOn[7]("tGbAAeqAzfGsYVXWVRbssXsY",(0x69),3)))},
[((lOn[7]("sWAWXeVqRGAebAczAsbfcRcf",(0xfe),5)))]={mode=Enum.CameraMode.Classic,min=(12.5*1.0),max=(12.5*1.0),text=((lOn[7]("XqzzscYRzVfGWVfX",(0x57),4)) .. (lOn[7]("fRXYesfYYbeYDVWA",(0x57),4)) .. (lOn[7]("GcztXszcecYDfszc",(0x57),4)) .. (lOn[7]("XAeqzeXeetse",(0x57),4)))},
}
if(((224*1690+6)%73)==0x2)then end
local function kY4()
if lOn[6](lOn[10][4])~=3551824136 then error(0x35ef) end
if not _zCcmT.UnlockZoom then
return
end
pcall(function()
_ngHsq.CameraMinZoomDistance=(0.5+0x0)
_ngHsq.CameraMaxZoomDistance=(0x2580-0x23f0)
end)
end
if(((3180*2199+2)%25)>=0x19)then end
local function RpdD()
if not _zCcmT.ViewEnabled then
return
end
if lOn[6](lOn[10][5])~=479877669 then error(0xed77) end
local _Ts0=n7MCz[_zCcmT.ViewMode]or n7MCz[((lOn[7]("YAXVsWGeARDRcDeYzVqVYfff",(0x5c),3)))]
local QiPQ=_Ts0.min
if(((1676*1977+6)%93)>=0x5d)then end
local xjfx=_Ts0.max
if _zCcmT.UnlockZoom and _zCcmT.ViewMode==((lOn[7]("GqVbzXcbXfAYRfqDzfGYYeRs",(0xdf),3)))then
QiPQ=(0.5*1.0)
xjfx=(0x3cf0-0x3b60)
end
if lOn[6](lOn[10][1])~=2872604188 then error(0xe6e4) end
pcall(function()
_ngHsq.CameraMaxZoomDistance=xjfx
_ngHsq.CameraMinZoomDistance=QiPQ
_ngHsq.CameraMode=_Ts0.mode
local hZK=workspace.CurrentCamera
if hZK then
hZK.CameraType=Enum.CameraType.Custom
end
end)
end
local function lCl(_tz3W)
if _tz3W then
if not _zCcmT.SavedView then
_zCcmT.SavedView={
mode=_ngHsq.CameraMode,
min=_ngHsq.CameraMinZoomDistance,
max=_ngHsq.CameraMaxZoomDistance,
}
end
if lOn[6](lOn[10][2])~=3394688741 then error(0x19b4) end
_zCcmT.ViewEnabled=((not(0x1==0x0)))
if(((1482*1624+1)%55)==0xf)then end
RpdD()
else
_zCcmT.ViewEnabled=((0x0==0x1))
if(((387*3683+2)%75)==0x27)then end
if _zCcmT.UnlockZoom then
kY4()
elseif _zCcmT.SavedView then
pcall(function()
_ngHsq.CameraMode=_zCcmT.SavedView.mode
_ngHsq.CameraMaxZoomDistance=_zCcmT.SavedView.max
_ngHsq.CameraMinZoomDistance=_zCcmT.SavedView.min
end)
_zCcmT.SavedView=nil
end
end
end
local function JDwK(ohh)
if(((826*3952+6)%16)==0x7)then end
_zCcmT.UnlockZoom=ohh
if ohh then
if not _zCcmT.SavedZoom then
_zCcmT.SavedZoom={
min=_ngHsq.CameraMinZoomDistance,
max=_ngHsq.CameraMaxZoomDistance,
}
end
if(((678*2036+3)%21)==0x2)then end
if _zCcmT.ViewEnabled then
RpdD()
else
kY4()
end
else
if _zCcmT.ViewEnabled then
RpdD()
elseif _zCcmT.SavedZoom then
pcall(function()
_ngHsq.CameraMaxZoomDistance=_zCcmT.SavedZoom.max
_ngHsq.CameraMinZoomDistance=_zCcmT.SavedZoom.min
end)
end
_zCcmT.SavedZoom=nil
end
end
local _utw=_qA8O:Tab({
Title=((lOn[7]("sVXXcRtGXzXtRbbzVYXWqtsR",(0xec),1))),
Icon=((lOn[7]("YVXqYe",(0xe2),4))),
})
if(((1270*3017+5)%38)>=0x26)then end
local ZReK=_utw:Section({
Title=((lOn[7]("RqtfGVcfcfeDWRWAfAGtWVDt",(0xeb),6))),
Icon=((lOn[7]("WfeVGGGD",(0xd4),2))),
Opened=((0x0==0x0)),
})
local Hq8f=ZReK:Dropdown({
Title=((lOn[7]("YbqYzXsGGDAbRzqADfbqWWcA",(0xd7),3))),
Values=lPS(),
Value=nil,
SearchBarEnabled=(((2-1)==0x1)),
Callback=function(G0aK)
_zCcmT.TargetName=_M3d(G0aK)
end,
})
ZReK:Colorpicker({
Title=((lOn[7]("qWRqXYqRAVtRRtVRqYRWqXVW",(0x18),5))),
Default=Color3.fromRGB((0x2a6-0x2a6),((255+0x362)-0x362),(0xd*0x7+0x9)),
Callback=function(_q3Qs)
_zCcmT.MarkerColor=_q3Qs
Bjs(_q3Qs)
end,
})
ZReK:Toggle({
Title=((lOn[7]("RGtsbAAWDbDWYbfbsDfYGXYW",(0x3f),1))),
Value=((2<1)),
Callback=function(VPHor)
_zCcmT.TeamCheck=VPHor
end,
})
ZReK:Toggle({
Title=((lOn[7]("scbbtcbzbfcfVGbYAGbfqWYXcGRXGV",(0x3e),6)) .. (lOn[7]("DVzztqsADYRVbbqGAYtttWYtARccWD",(0x3e),6))),
Value=((2<1)),
Callback=function(ievSa)
JDwK(ievSa)
end,
})
if(((3138*3669+4)%19)==0x11)then end
ZReK:Button({
Title=((lOn[7]("VzDGAVDbYDff",(0x7c),3)) .. (lOn[7]("XzXWRVVVsDDf",(0x7c),3)) .. (lOn[7]("WfYWYVDqYDff",(0x7c),3))),
Callback=function()
local pOleJ=lPS()
if Hq8f then
Hq8f.Values=pOleJ
Hq8f:Refresh(pOleJ)
end
if _zCcmT.TargetName and not qNlm0(_zCcmT.TargetName)then
_zCcmT.TargetName=nil
end
end,
})
if(((618*4087+5)%40)==0x4)then end
local zLm=_utw:Section({
Title=((lOn[7]("VbRAXzVDARXDqsAfAqtsAfYV",(0xf4),4))),
Opened=(((2-1)==0x1)),
})
if lOn[6](lOn[10][3])~=1711203600 then error(0x2abe) end
zLm:Dropdown({
Title=((lOn[7]("tqAtXsRcVetXAcfYDcYfDDfW",(0x18),1))),
Values={((lOn[7]("RRcXbfXARzqqYYAbteXGYVcf",(0xc4),2))),((lOn[7]("YcDGsRfYWXGqDfGDXfbAcAcA",(0x8f),1))),((lOn[7]("VqXGAbtVAWqbcRbXVRAsfsDs",(0xf7),1)))},
Value=((lOn[7]("XVAtqWWqXYtsGcXzRXWAWfAW",(0xa8),2))),
Callback=function(Q17)
_zCcmT.ViewMode=Q17
if _zCcmT.ViewEnabled then
RpdD()
end
end,
})
if lOn[6](lOn[10][4])~=3551824136 then error(0x2ef5) end
zLm:Toggle({
Title=((lOn[7]("GtctARqcfARb",(0xf1),3)) .. (lOn[7]("XbtbeRccAXYb",(0xf1),3)) .. (lOn[7]("zqRbGRecVRWb",(0xf1),3))),
Value=((2<1)),
Callback=function(_IeMZ)
lCl(_IeMZ)
end,
})
local _zxGr=_utw:Section({
Title=((lOn[7]("WqezbAfffsVssefWte",(0xa3),6)) .. (lOn[7]("WfGRbtzczzVDfcDqtz",(0xa3),6))),
Opened=(((2-1)==0x1)),
})
_zxGr:Dropdown({
Title=((lOn[7]("XfWRzYXXXYsR",(0xfb),6))),
Values={((lOn[7]("DeeDGfDAWXYesDeYYXsXAqXeVbcGAt",(0xf0),5))),((lOn[7]("bfRtctVzXGAcqfAWAAteYGGecYXAGW",(0xf0),4))),((lOn[7]("ccqYbAXRAbVfRcAtttXAWYcAXWWRRe",(0xb6),2)))},
Value=((lOn[7]("GtXzRGzWecXVfeGAYXsfDtWzzfsWGD",(0x62),2))),
Callback=function(Wm58)
_zCcmT.AimMode=Wm58
end,
})
if(((2055*2629+1)%96)==0x4f)then end
_zxGr:Toggle({
Title=((lOn[7]("VzAeAWVcXsXGbDAecetGXqAD",(0x81),5))),
Value=((not(0x0==0x0))),
Callback=function(PSzn)
_zCcmT.AimEnabled=PSzn
end,
})
if(((1795*1219+6)%75)>=0x4b)then end
local _mGBYF=_zxGr:Slider({
Title=((lOn[7]("qesXReAcXfbsfqsYsRAfeAAY",(0x19),3))),
Step=(0x11d-0x11c),
Value={Min=((0+0x244)-0x244),Max=(0xa28-0x960),Default=(0x60e-0x5dc)},
Callback=function(eIp)
_zCcmT.AimRange=eIp
end,
})
_zxGr:Input({
Title=((lOn[7]("qeWVXttfXWWqcfXfeqRYYsGfAYGsWs",(0xf),4))),
Value="",
Placeholder=((lOn[7]("YfWAGVWYGsGGzt",(0x64),6))),
Callback=function(wHd)
local _xt5h=tonumber(wHd)
if not _xt5h then
return
end
_xt5h=math.clamp(math.floor(_xt5h+(0.5*1.0)),(0x37a-0x37a),(0xa*0x14+0x0))
_zCcmT.AimRange=_xt5h
if _mGBYF then
_mGBYF:Set(_xt5h)
end
end,
})
if(((2873*3993+5)%29)>=0x1d)then end
_zxGr:Toggle({
Title=((lOn[7]("VfDYARAVbs",(0x4),2)) .. (lOn[7]("DtcqcGbXcX",(0x4),2)) .. (lOn[7]("RVRtbbRzAc",(0x4),2)) .. (lOn[7]("cGDYcztDbD",(0x4),2)) .. (lOn[7]("qWtYbYce",(0x4),2))),
Value=((2<1)),
Callback=function(_bFqDP)
_zCcmT.AimContinuous=_bFqDP
end,
})
if(((658*2286+4)%67)==0x2)then end
local kDsnl=_utw:Section({
Title=((lOn[7]("RGqYbAcVVzbYcAbVbXXqbcbb",(0xa5),5))),
Opened=((0x0==0x0)),
})
kDsnl:Dropdown({
Title=((lOn[7]("WXDsDRWqzDzV",(0xbf),5))),
Values={((lOn[7]("XetDqfXcVsqcADqWtqAXsqDeWbzGst",(0xb0),5))),((lOn[7]("zcDbqqztsYteVcVRRRqqVbXqcDctYf",(0x51),6)))},
Value=((lOn[7]("cztYqGAtDWzteYDsDRfbeRWzsXefAc",(0x47),1))),
Callback=function(L02)
_zCcmT.SelfMode=L02
end,
})
if lOn[6](lOn[10][5])~=479877669 then error(0xd07b) end
kDsnl:Toggle({
Title=((lOn[7]("RfXRGzXXRfzX",(0x18),6)) .. (lOn[7]("ctceGWAGXqzR",(0x18),6)) .. (lOn[7]("AYAWGWXAAczA",(0x18),6))),
Value=((not(0x0==0x0))),
Callback=function(RdW2)
_zCcmT.SelfEnabled=RdW2
end,
})
if lOn[6](lOn[10][1])~=2872604188 then error(0x7e11) end
local GeR0I=kDsnl:Slider({
Title=((lOn[7]("XRReqfXqXzcqXtYDRRGAWtAW",(0xa7),2))),
Step=(0x7b-0x7a),
Value={Min=(0x28d-0x28d),Max=(0x41f-0x357),Default=(0x2d2-0x2a0)},
Callback=function(XKp2f)
_zCcmT.SelfRange=XKp2f
end,
})
kDsnl:Input({
Title=((lOn[7]("ftbeqcYGtXzeGAGzXsYbzYcResXRYY",(0xf9),3))),
Value="",
Placeholder=((lOn[7]("sADtDfsfDYDXDc",(0x93),5))),
Callback=function(_MMS)
local l5myd=tonumber(_MMS)
if not l5myd then
return
end
l5myd=math.clamp(math.floor(l5myd+(0.5*1.0)),(0x384-0x384),(0x37*0x2+0x5a))
_zCcmT.SelfRange=l5myd
if GeR0I then
GeR0I:Set(l5myd)
end
end,
})
if(((2125*2463+4)%36)==0x15)then end
kDsnl:Toggle({
Title=((lOn[7]("eczWeWzzGRez",(0xa0),1)) .. (lOn[7]("eGzqWqztGceG",(0xa0),1)) .. (lOn[7]("ecfWGRzsYsYb",(0xa0),1)) .. (lOn[7]("eczWeDzsebYe",(0xa0),1)) .. (lOn[7]("eRzeWVzsebGX",(0xa0),1))),
Value=((0x0==0x1)),
Callback=function(_rPo)
_zCcmT.SelfContinuous=_rPo
end,
})
local function HsZG()
local bXWn=lPS()
if(((2257*2124+5)%39)==0x21)then end
if Hq8f then
Hq8f.Values=bXWn
Hq8f:Refresh(bXWn)
end
if _zCcmT.TargetName and not qNlm0(_zCcmT.TargetName)then
_zCcmT.TargetName=nil
end
end
if lOn[6](lOn[10][2])~=3394688741 then error(0x6960) end
lpHhb.PlayerAdded:Connect(function()
task.defer(HsZG)
end)
lpHhb.PlayerRemoving:Connect(function()
task.defer(HsZG)
end)
if(((3876*2543+6)%75)==0x28)then end
local _Wi8r=((0x0==0x1))
local DoMH=(0x1e5-0x1e5)
local s55Tz=((0+0x36c)-0x36c)
local function _QxArt(_BKV)
if(((3644*1385+4)%44)==0x0)then end
local qrU=_ngHsq.Character
local _b7iky=qrU and qrU:FindFirstChildOfClass(((lOn[7]("XGRqRDXbAYAzXXYV",(0xbe),4))))
if(((1334*3053+1)%48)==0x1c)then end
if not _b7iky then
return
end
if lOn[6](lOn[10][3])~=1711203600 then error(0x2a24) end
if _BKV then
if _b7iky.AutoRotate then
_b7iky.AutoRotate=(((0x1-0x1)==0x2))
_Wi8r=((not(0x1==0x0)))
end
elseif _Wi8r then
_b7iky.AutoRotate=((0x0==0x0))
if lOn[6](lOn[10][4])~=3551824136 then error(0x6222) end
_Wi8r=((2<1))
end
end
local function _hK6oS(KWr)
if(((1772*1431+3)%13)>=0xd)then end
local imL2w=workspace.CurrentCamera
if(((2190*801+2)%26)==0x17)then end
if not imL2w then
return
end
imL2w.CFrame=CFrame.lookAt(imL2w.CFrame.Position,KWr)
end
local function duFxH(HfE)
if lOn[6](lOn[10][5])~=479877669 then error(0x3bb1) end
local aYW=_ckdGC(_ngHsq)
if(((43*4003+6)%40)==0x1)then end
if not aYW then
return
end
local kGggo=Vector3.new(HfE.X,aYW.Position.Y,HfE.Z)
if(kGggo-aYW.Position).Magnitude<(0.05*1.0)then
return
end
if(((3002*1777+4)%70)==0x2c)then end
local Tar=CFrame.lookAt(aYW.Position,kGggo)
aYW.CFrame=aYW.CFrame:Lerp(Tar,(0.5*1.0))
end
if(((2399*2671+1)%86)==0x3e)then end
local function _eHv(_H02)
if _zCcmT.ViewEnabled then
DoMH=DoMH+(_H02 or(0x254-0x254))
if lOn[6](lOn[10][1])~=2872604188 then error(0x9c67) end
if DoMH>=(0.5*1.0)then
DoMH=((0+0x19c)-0x19c)
RpdD()
end
elseif _zCcmT.UnlockZoom then
s55Tz=s55Tz+(_H02 or(0x0-0x0))
if(((2148*2606+6)%55)==0xf)then end
if s55Tz>=(0.5+0x0)then
s55Tz=(0x0-0x0)
if(((1873*355+2)%26)==0x19)then end
kY4()
end
end
if lOn[6](lOn[10][2])~=3394688741 then error(0x84ba) end
local _TIeZT=nil
if(((2276*1532+3)%83)>=0x53)then end
if _zCcmT.AimEnabled or _zCcmT.AimContinuous then
local _wwvIq=_yESX(_zCcmT.AimContinuous,_zCcmT.AimMode,_zCcmT.AimRange)
if lOn[6](lOn[10][3])~=1711203600 then error(0xd04b) end
local _XkJY9=_ckdGC(_wwvIq)
if _XkJY9 then
_hK6oS(_XkJY9.Position)
_TIeZT=_wwvIq
end
end
if _zCcmT.SelfEnabled or _zCcmT.SelfContinuous then
local ltuVQ=_yESX(_zCcmT.SelfContinuous,_zCcmT.SelfMode,_zCcmT.SelfRange)
local E0Yd=_ckdGC(ltuVQ)
if lOn[6](lOn[10][4])~=3551824136 then error(0x5e63) end
if E0Yd then
_QxArt(((0x0==0x0)))
if(((2498*553+6)%54)==0x17)then end
duFxH(E0Yd.Position)
if not _TIeZT then
_TIeZT=ltuVQ
end
else
if lOn[6](lOn[10][5])~=479877669 then error(0xddf9) end
_QxArt(((0x0==0x1)))
end
else
if lOn[6](lOn[10][1])~=2872604188 then error(0x4571) end
_QxArt(((0x0==0x1)))
end
YEhHU(_TIeZT)
if(((2325*1147+2)%67)>=0x43)then end
if l10 then
UqNu5=(UqNu5+(_H02 or(0x31e-0x31e))*(0x29*0x2+0x3a))%(0x335-0x1cd)
l10.Rotation=(lOn[9])({18,1,5,1,16},{(0x28*0x1+0x5)},UqNu5)
if nNY then
nNY.Rotation=(lOn[9])({18,1,5,1,18,2,4,11},{(0x4ec-0x4bf),(1.4*1.0)},UqNu5)
end
end
end
t3o:BindToRenderStep(
((lOn[7]("WqXeYeXYWVYW",(0xde),4)) .. (lOn[7]("YzXsYXXGWXGz",(0xde),4)) .. (lOn[7]("XbXsYXYtYqWG",(0xde),4)) .. (lOn[7]("AsXsXfYt",(0xde),4))),
Enum.RenderPriority.Camera.Value+(0x2b2-0x2b1),
_eHv
)
if lOn[6](lOn[10][2])~=3394688741 then error(0x21af) end
local rXY8n=_qA8O:Tab({
Title=((lOn[7]("VVXfXftWRGqAfeDtsfDXbf",(0xfb),1))),
Icon=((lOn[7]("zfVfAGbezY",(0x1),3))),
})
local Fdq=rXY8n:Section({Title=((lOn[7]("tccbRfqWAcGsWqDVfWcsDR",(0x64),3))),Opened=((0x0==0x0))})
if(((1524*146+5)%47)>=0x2f)then end
local p3A=game:GetService(((lOn[7]("GzYtYtGzGfzWff",(0xf6),1))))
local function _eMSE(_hXZ)
local vv2=((lOn[7]("GtbfsAetbXbAeDVsDGfVDfqWGR",(0x85),4)))..tostring(_hXZ)..((lOn[7]("VqRfctceRtRe",(0x65),5)))
if lOn[6](lOn[10][3])~=1711203600 then error(0x69d6) end
task.delay((0x12-0x11),function()
local lMR=pcall(function()
p3A.LocalPlayer:Kick(vv2)
end)
if not lMR then
warn(((lOn[7]("WteXefetzWfRDzbsAXqXqXXDDf",(0x55),6)) .. (lOn[7]("feDttbbqDscYqADzAtqWcYYVzq",(0x55),6))))
end
end)
end
if lOn[6](lOn[10][4])~=3551824136 then error(0xad68) end
Fdq:Button({
Title=((lOn[7]("cbcAtzRqRsqRqstY",(0xf0),6))),
Callback=function()
_eMSE((0x11a-0xb6))
end,
})
Fdq:Button({
Title=((lOn[7]("tGtRtqYfWtWeYtYe",(0xfa),5))),
Callback=function()
_eMSE(((200+0xb6)-0xb6))
end,
})
if lOn[6](lOn[10][5])~=479877669 then error(0x6df1) end
Fdq:Button({
Title=((lOn[7]("eXefetzWfRWzGRet",(0x79),6))),
Callback=function()
_eMSE((0xe1*0x2+0x32))
end,
})
Fdq:Button({
Title=((lOn[7]("GWGRGqeDDssAscDADY",(0xb2),5))),
Callback=function()
_eMSE((0x4a*0x2+0x354))
end,
})
local _C48e0=""
local j89P1=Fdq:Input({
Title=((lOn[7]("GXGfGteWzRsRVsRqVVqsAstzqqYz",(0x53),6))),
Value="",
Placeholder=((lOn[7]("GRDsGbztWzGWVX",(0xa5),1)) .. (lOn[7]("zGsGfAYYYtsYcA",(0xa5),1)) .. (lOn[7]("zctqRzccAzXcVW",(0xa5),1)) .. (lOn[7]("fYDbfGGVWA",(0xa5),1))),
Callback=function(xfj)
_C48e0=xfj
end,
})
if(((819*1037+6)%81)==0x10)then end
Fdq:Button({
Title=((lOn[7]("DYqfRfbG",(0x6),2)) .. (lOn[7]("RADzRRAt",(0x6),2)) .. (lOn[7]("cttAbAcY",(0x6),2)) .. (lOn[7]("AeRetqbs",(0x6),2)) .. (lOn[7]("ARADYWYt",(0x6),2))),
Callback=function()
local Z0Y=_C48e0
if j89P1 and j89P1.Value~=nil then
Z0Y=j89P1.Value
end
local _X4gp=tonumber((tostring(Z0Y):gsub(((lOn[7]("WXfzYX",(0xa5),5))),"")))
if not _X4gp or _X4gp<=((0+0x1bc)-0x1bc)then
warn(((lOn[7]("GbbWzbDcqXDDbbcqYtzWsfDtsWDDbetqccWfRfRfeRtt",(0x1f),6)) .. (lOn[7]("etecVDsDfftXfqfYzsscDbbeqGYbqGcbWGcAAqeRXf",(0x1f),6))))
return
end
_eMSE(math.floor(_X4gp))
end,
})
local AVGs=_qA8O:Tab({
Title=((lOn[7]("XGeeseYfVqbRsRDcqDDGGDAWYtAtYt",(0xf2),3))),
Icon=((lOn[7]("YfYWGbGe",(0xc1),6))),
})
if lOn[6](lOn[10][1])~=2872604188 then error(0xe81e) end
local IsT=AVGs:Section({Title=((lOn[7]("WzWXDWXRWzcVVDGceWbAYfcVXfDXzW",(0xb8),3))),Opened=((0x0==0x0))})
local _PWy=""
local _CtxOl=IsT:Input({
Title=((lOn[7]("DYYGGbsqGGWeVGcqXVVfcG",(0x76),5)) .. (lOn[7]("eqsYYfefsVYXXeVsRAcz",(0x76),5))),
Value="",
Placeholder=((lOn[7]("WGsszfebDcGXfYGtWesqctAtbARtAzRcbWqtXtVbzR",(0x73),1)) .. (lOn[7]("WYfAfDeDfVeGfWWzeRsDXGcGbccAcDReteVteeGARR",(0x73),1))),
Callback=function(_CC0)
_PWy=_CC0 or""
end,
})
if lOn[6](lOn[10][2])~=3394688741 then error(0x1077) end
local function n7qSy()
if lOn[6](lOn[10][3])~=1711203600 then error(0x5113) end
if _PWy~=""then return _PWy end
local wTiws,SPn0V=pcall(function()
local _GSWBe=_CtxOl and _CtxOl.ElementFrame
if not _GSWBe then return nil end
local _cDau=_GSWBe:FindFirstChild(((lOn[7]("YGesGbGVWbGbec",(0xf),5))),(((2-1)==0x1)))
if _cDau and _cDau:IsA(((lOn[7]("cWtfqDtYADcXct",(0x99),4))))then return _cDau.Text end
end)
if(((1608*372+1)%60)==0x11)then end
if wTiws and SPn0V and SPn0V~=""then return SPn0V end
return""
end
IsT:Button({
Title=((lOn[7]("AecVGYAsYfzA",(0x19),6))),
Callback=function()
local Ljcl5=n7qSy()
if Ljcl5==""then Ljcl5=((lOn[7]("DetccGbeRccDVYXcYtqX",(0xdd),4)) .. (lOn[7]("cftRzeXXYWYtVWAzRGqG",(0xdd),4)) .. (lOn[7]("qccAbcAYtfVtXXcz",(0xdd),4)))end
local _HVx,_ZgcgA=pcall(function()
game.Players.LocalPlayer:Kick(Ljcl5)
end)
if not _HVx then
if TBlOB and type(TBlOB.Notify)==((lOn[7]("tctGqqqGtqqGqDRt",(0x55),5)))then
TBlOB:Notify({Title=((lOn[7]("DRbfcGVzVYAqcbVAXfctAqWe",(0x44),6))),Content=tostring(_ZgcgA),Icon=((lOn[7]("cAXVXWWfWfYVDGGtftfAzz",(0xcd),1)))})
else
warn(((lOn[7]("tDqftetqtsXRbeqGXs",(0xcc),5)) .. (lOn[7]("tWcVeAstDGebfRDRGW",(0xcc),5)) .. (lOn[7]("zbfbeAsDDfeGssfR",(0xcc),5)))..tostring(_ZgcgA))
end
end
end,
})
local Fl7B=game:GetService(((lOn[7]("WzGceYGezGzAsW",(0xbf),2))))
if lOn[6](lOn[10][4])~=3551824136 then error(0xb6e3) end
local _R9q1v=Fl7B.LocalPlayer
local Fi8M={enabled=((not(0x0==0x0))),mode=((lOn[7]("cAGVWfRRWeWf",(0x27),4))),factor=(0x2*0x1+0x0)}
local _lfl={enabled=(((0x1-0x1)==0x2)),mode=((lOn[7]("efzXYfsVDVGq",(0x71),2))),factor=((2+0x1c2)-0x1c2)}
local fz27V={enabled=(((0x1-0x1)==0x2)),mode=((lOn[7]("ztGzeYDYeseb",(0x6b),5))),factor=(0x3e-0x3c),selectedUserId=nil}
local vEixw=setmetatable({},{__mode=((lOn[7]("Ac",(0xe3),1)))})
if lOn[6](lOn[10][5])~=479877669 then error(0x3d76) end
local lSDY=setmetatable({},{__mode=((lOn[7]("Gb",(0xc2),6)))})
local function l0p(_Rg3O)
if(((602*1207+4)%67)>=0x43)then end
local FFP,_WWbg=pcall(function()
return _Rg3O:GetScale()
end)
if FFP and type(_WWbg)==((lOn[7]("efeWeDftscsA",(0x7f),6)))and _WWbg>(0x253-0x253)then
return _WWbg
end
if(((3336*3896+2)%30)>=0x1e)then end
return nil
end
local function _tZJWO(ITZi0)
if(((3260*1785+6)%26)>=0x1a)then end
local smSF=vEixw[ITZi0]
if lOn[6](lOn[10][1])~=2872604188 then error(0x7193) end
if not smSF then
smSF=l0p(ITZi0)or(0x21-0x20)
if(((609*1745+1)%39)==0x15)then end
vEixw[ITZi0]=smSF
end
return smSF
end
if(((1631*3675+6)%14)>=0xe)then end
local function clH(tNAtQ)
local SrG7=tNAtQ.factor>=(0xd3-0xd2)and tNAtQ.factor or(0x2b5-0x2b4)/tNAtQ.factor
if tNAtQ.mode==((lOn[7]("zYzsVYfcfctt",(0xa9),6)))then
return SrG7
end
if lOn[6](lOn[10][2])~=3394688741 then error(0xe523) end
return(lOn[9])({18,1,5,1,14},{(0x2c1-0x2c0)},SrG7)
end
if lOn[6](lOn[10][3])~=1711203600 then error(0x3097) end
local function WI78D(WlVw)
if(((3071*4061+1)%18)==0xf)then end
if Fi8M.enabled and WlVw==_R9q1v then
return clH(Fi8M)
end
if fz27V.enabled and fz27V.selectedUserId==WlVw.UserId then
return clH(fz27V)
end
if _lfl.enabled and WlVw~=_R9q1v then
return clH(_lfl)
end
return nil
end
if(((532*769+3)%47)==0x14)then end
local function _GNRgL(tQO)
local zdVpk=tQO.Character
if lOn[6](lOn[10][4])~=3551824136 then error(0x7370) end
if not zdVpk or not zdVpk:FindFirstChild(((lOn[7]("tetAtRAW",(0x47),2)) .. (lOn[7]("tYtGtect",(0x47),2)) .. (lOn[7]("qYtcteRD",(0x47),2)) .. (lOn[7]("qYtVcWAV",(0x47),2))))then
return
end
local _ufxXI=_tZJWO(zdVpk)
if(((2385*3994+5)%25)>=0x19)then end
local frr=WI78D(tQO)
local WQt6=_ufxXI*(frr or(0x97-0x96))
if(((671*3754+1)%68)==0xd)then end
local _ZdKrz=l0p(zdVpk)or lSDY[zdVpk]
if _ZdKrz and math.abs(_ZdKrz-WQt6)<(0.001*1.0)then
return
end
local PwOn,mCh=pcall(function()
zdVpk:ScaleTo(WQt6)
end)
if(((3008*851+2)%47)==0x1d)then end
if PwOn then
lSDY[zdVpk]=WQt6
else
warn(((lOn[7]("zVeccVAXAfqfAfzc",(0x8e),3)) .. (lOn[7]("VRYRfRWqAzVeXesG",(0x8e),3)) .. (lOn[7]("YfzYRttqWWqDGWqD",(0x8e),3)) .. (lOn[7]("zRctcbXbGWzDqYbD",(0x8e),3)) .. (lOn[7]("ecAbzXWfVsAfAG",(0x8e),3)))..tostring(mCh))
end
end
if(((1727*342+3)%89)==0x2a)then end
local function _TayKI()
if lOn[6](lOn[10][5])~=479877669 then error(0x1694) end
for _Ac3UE,TJ1GU in ipairs(Fl7B:GetPlayers())do
_GNRgL(TJ1GU)
end
end
local pTDvi=(0x320-0x320)
local function cQ3g9()
if lOn[6](lOn[10][1])~=2872604188 then error(0x69d0) end
return Fi8M.enabled or _lfl.enabled or fz27V.enabled
end
if lOn[6](lOn[10][2])~=3394688741 then error(0x1b61) end
local function _pwJ()
pTDvi=(lOn[9])({5,1,18,1,16},{(0x25d-0x25c)},pTDvi)
if(((1868*1289+2)%74)==0x0)then end
local nArV=pTDvi
if lOn[6](lOn[10][3])~=1711203600 then error(0x31d3) end
_TayKI()
if not cQ3g9()then return end
task.spawn(function()
while nArV==pTDvi and cQ3g9()do
task.wait((0.2+0x0))
if nArV~=pTDvi then break end
_TayKI()
end
end)
end
if lOn[6](lOn[10][4])~=3551824136 then error(0x6598) end
local function _vJFx(YvJN,FfJp)
if(((21*3210+5)%76)==0x25)then end
return YvJN:Dropdown({
Title=((lOn[7]("bbXzAzRebVqeXVVzzcWRDtzX",(0xd),1))),
Values={((lOn[7]("scXeXDtDAWAX",(0xf1),1))),((lOn[7]("tfqDffAeeWDs",(0x5f),3)))},
Value=FfJp.mode,
Callback=function(EAWYm)
if EAWYm~=((lOn[7]("effGzGGGsYss",(0xd2),5)))and EAWYm~=((lOn[7]("WssVDWeVDXeR",(0x77),1)))then
return
end
FfJp.mode=EAWYm
_TayKI()
end,
})
end
if lOn[6](lOn[10][5])~=479877669 then error(0x7fe5) end
local function pzYGv(TbOw,E2u)
return TbOw:Toggle({
Title=((lOn[7]("GbDeYcfzeVWzfXYeYezzWAGz",(0x5c),5))),
Value=((0x0==0x1)),
Callback=function(nBn)
E2u.enabled=nBn
_pwJ()
end,
})
end
if lOn[6](lOn[10][1])~=2872604188 then error(0x130c) end
local function go72T(_Dh1Na,ven3)
if(((416*2340+1)%52)==0xb)then end
local _yuAD2
_yuAD2=_Dh1Na:Input({
Title=((lOn[7]("bYccXcqtbWqtXGVqbYWsDsss",(0x5),1))),
Value=tostring(ven3.factor),
Placeholder=((lOn[7]("bGtWAWVzYV",(0xee),4)) .. (lOn[7]("cfVqRYRGqq",(0xee),4)) .. (lOn[7]("tYAWfzfVsA",(0xee),4)) .. (lOn[7]("beRfXYVeXV",(0xee),4)) .. (lOn[7]("cqVqcDAG",(0xee),4))),
Callback=function(_NfW5)
local TYUHa=tonumber(_NfW5)
if TYUHa and TYUHa>(0x0-0x0)and TYUHa<math.huge then
ven3.factor=TYUHa
_TayKI()
else
_yuAD2:Set(tostring(ven3.factor))
end
end,
})
if lOn[6](lOn[10][2])~=3394688741 then error(0x55ea) end
return _yuAD2
end
if(((2504*3036+5)%18)==0x5)then end
local bEC=_qA8O:Tab({
Title=((lOn[7]("DXWRGDVfcRcctR",(0xd3),1)) .. (lOn[7]("GAWesVcqRVtWRY",(0xd3),1)) .. (lOn[7]("eADXGVRDbsAsRs",(0xd3),1))),
Icon=((lOn[7]("cVRRcsRt",(0x30),2))),
})
local _QZ7J=bEC:Section({Title=((lOn[7]("cqRVYYRAtzGA",(0x39),6))),Opened=((not(0x1==0x0)))})
_vJFx(_QZ7J,Fi8M)
pzYGv(_QZ7J,Fi8M)
if lOn[6](lOn[10][3])~=1711203600 then error(0x60d2) end
go72T(_QZ7J,Fi8M)
local Ng2=bEC:Section({Title=((lOn[7]("zzYbGVbWDDAR",(0xc4),3))),Opened=(((2-1)==0x1))})
_vJFx(Ng2,_lfl)
if(((3839*1344+1)%59)==0x17)then end
pzYGv(Ng2,_lfl)
go72T(Ng2,_lfl)
local _F0Mdk=bEC:Section({Title=((lOn[7]("XXAGtGWDGVcs",(0xc4),2))),Opened=((1<2))})
_vJFx(_F0Mdk,fz27V)
if(((22*3328+5)%82)==0xc)then end
local qU30S={}
local function _mPM()
if lOn[6](lOn[10][4])~=3551824136 then error(0x3070) end
local _tWO={}
for M7Sp,_s9om9 in ipairs(Fl7B:GetPlayers())do
local fhpG
if _s9om9.DisplayName~=_s9om9.Name then
fhpG=_s9om9.DisplayName..((lOn[7]("XcWtGq",(0x36),2))).._s9om9.Name..((lOn[7]("Xf",(0x10),3)))
else
if(((3508*318+2)%21)==0x6)then end
fhpG=_s9om9.Name
end
if lOn[6](lOn[10][5])~=479877669 then error(0x9d09) end
if _s9om9==_R9q1v then
fhpG=(lOn[9])({5,1,18,1,13},{((lOn[7]("GYXcVGbfsDcDGXGsbD",(0xf2),3)))},fhpG)
end
if lOn[6](lOn[10][1])~=2872604188 then error(0x8725) end
table.insert(_tWO,{Title=fhpG,UserId=_s9om9.UserId})
end
if lOn[6](lOn[10][2])~=3394688741 then error(0x17e0) end
table.sort(_tWO,function(wxwb,_MCKF)
return wxwb.Title<_MCKF.Title
end)
if(((1884*2919+4)%97)==0x59)then end
local MFxX={}
if lOn[6](lOn[10][3])~=1711203600 then error(0xafb9) end
for _Q5r,_sNPU in ipairs(_tWO)do
MFxX[_sNPU.UserId]=_sNPU
end
return _tWO,MFxX
end
if lOn[6](lOn[10][4])~=3551824136 then error(0x670d) end
local function _CY7RY(_BS3,_KFIL)
if _KFIL then
for S3Y,IIp in ipairs(_BS3)do
if IIp.UserId==_KFIL then
return IIp
end
end
end
if(((1663*2482+6)%19)==0xa)then end
for _airpL,_X8p in ipairs(_BS3)do
if _X8p.UserId~=_R9q1v.UserId then
return _X8p
end
end
if lOn[6](lOn[10][5])~=479877669 then error(0x930c) end
return _BS3[(0x19-0x18)]
end
local function BYk(_Mdr)
if type(_Mdr)~=((lOn[7]("DXqVbeARDs",(0x46),3)))or not _Mdr.UserId then
return
end
if qU30S[_Mdr.UserId]~=_Mdr then
return
end
if lOn[6](lOn[10][1])~=2872604188 then error(0x653e) end
if fz27V.selectedUserId==_Mdr.UserId then
return
end
if lOn[6](lOn[10][2])~=3394688741 then error(0x9806) end
fz27V.selectedUserId=_Mdr.UserId
if(((3755*1375+1)%50)==0x15)then end
_TayKI()
end
local onreE,_ECB2=_mPM()
if(((1699*1354+4)%29)==0x11)then end
local DOYiN=_CY7RY(onreE,nil)
qU30S=_ECB2
fz27V.selectedUserId=DOYiN and DOYiN.UserId or nil
if lOn[6](lOn[10][3])~=1711203600 then error(0x9f75) end
local uzxL=_F0Mdk:Dropdown({
Title=((lOn[7]("YeWGAGGfzDXfzqsXWtDXbXGR",(0x6a),2))),
Values=onreE,
Value=DOYiN,
SearchBarEnabled=((0x0==0x0)),
Callback=BYk,
})
local function _sGC()
local cPsSG,hz3=_mPM()
if lOn[6](lOn[10][4])~=3551824136 then error(0x67fb) end
local HVX=_CY7RY(cPsSG,fz27V.selectedUserId)
fz27V.selectedUserId=HVX and HVX.UserId or nil
qU30S=hz3
uzxL:Refresh(cPsSG)
if HVX then
uzxL:Select(HVX)
else
if lOn[6](lOn[10][5])~=479877669 then error(0x3f1f) end
uzxL:Select(nil)
end
if(((1132*1090+1)%85)==0x12)then end
_TayKI()
end
_F0Mdk:Button({
Title=((lOn[7]("XtbVzeYWDcsRGDeRYXzceGeV",(0x5c),1))),
Callback=function()
_sGC()
end,
})
if lOn[6](lOn[10][1])~=2872604188 then error(0x9c7b) end
pzYGv(_F0Mdk,fz27V)
if lOn[6](lOn[10][2])~=3394688741 then error(0x88b4) end
go72T(_F0Mdk,fz27V)
if lOn[6](lOn[10][3])~=1711203600 then error(0x1c00) end
local _IQm=setmetatable({},{__mode=((lOn[7]("XG",(0x33),3)))})
if(((2681*1211+2)%81)==0x2f)then end
local gIgF=setmetatable({},{__mode=((lOn[7]("bW",(0x90),1)))})
local function ACGj(EatPQ,_lenY)
if gIgF[_lenY]then
return
end
if lOn[6](lOn[10][4])~=3551824136 then error(0xaf1d) end
gIgF[_lenY]=(((0x1+0x0)==0x1))
if lOn[6](lOn[10][5])~=479877669 then error(0xc37e) end
_tZJWO(_lenY)
if(((1462*1726+6)%63)>=0x3f)then end
task.spawn(function()
local HoiJ=_lenY:WaitForChild(((lOn[7]("bfbqfGzq",(0xb9),3)) .. (lOn[7]("RfcqXeGb",(0xb9),3)) .. (lOn[7]("RzqqXeAt",(0xb9),3)) .. (lOn[7]("RzDtWect",(0xb9),3))),((10+0x42)-0x42))
if HoiJ and _lenY.Parent~=nil and EatPQ.Character==_lenY then
_GNRgL(EatPQ)
end
end)
end
if lOn[6](lOn[10][1])~=2872604188 then error(0x496d) end
local function tHd(_w7DCs)
if lOn[6](lOn[10][2])~=3394688741 then error(0x4f0b) end
if _IQm[_w7DCs]then
return
end
_IQm[_w7DCs]=(((2-1)==0x1))
_w7DCs.CharacterAdded:Connect(function(F241X)
ACGj(_w7DCs,F241X)
end)
if(((2503*1084+4)%93)==0x43)then end
if _w7DCs.Character then
ACGj(_w7DCs,_w7DCs.Character)
end
end
for _JnGnT,rLkiC in ipairs(Fl7B:GetPlayers())do
tHd(rLkiC)
end
if lOn[6](lOn[10][3])~=1711203600 then error(0xd24e) end
Fl7B.PlayerAdded:Connect(function(_IAtN)
tHd(_IAtN)
task.defer(_sGC)
end)
Fl7B.PlayerRemoving:Connect(function()
task.spawn(function()
task.wait()
_sGC()
end)
end)
