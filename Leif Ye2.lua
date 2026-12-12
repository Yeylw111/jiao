--[[ This file is protected by ylw ]]
local _l1h={}
_l1h[1],_l1h[2],_l1h[3]=string.byte,string.char,table.concat
_l1h[4]=(function()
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
_l1h[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_l1h[1](s,i))%0x100000000 end
return h%0x100000000
end
_l1h[5]={}
do local t="bDXGzcYqRfAVWste" for i=1,#t do _l1h[5][_l1h[1](t,i)]=i-1 end end
_l1h[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_l1h[2](_l1h[4](_l1h[5][_l1h[1](s,i*2-1)]*16+_l1h[5][_l1h[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_l1h[2]((_l1h[5][_l1h[1](s,i*2-1)]*16+_l1h[5][_l1h[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_l1h[4](_l1h[5][_l1h[1](s,i*2-1)]*16+_l1h[5][_l1h[1](s,i*2)],(k*j)%256) o[j]=_l1h[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_l1h[2]((_l1h[5][_l1h[1](s,i*2-1)]*16+_l1h[5][_l1h[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_l1h[2](_l1h[4](_l1h[5][_l1h[1](s,i*2-1)]*16+_l1h[5][_l1h[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_l1h[5][_l1h[1](s,i*2-1)]*16+_l1h[5][_l1h[1](s,i*2)] o[j]=_l1h[2]((255-((e-(k+j*9)%256))%256)) end
end
return _l1h[3](o)
end
_l1h[8]={((_l1h[7]("RRfAVWVcVfWXVWRssfVGsDDXzccVDVRVVWtGRDVWtRVRRXes",(0xe8),5)) .. (_l1h[7]("cWqcGYYbzcbAzAcebtYVqfDXqtcsDcADReXYzcYfYYqzGczD",(0xe8),5)) .. (_l1h[7]("VYGfYccbGAYzYRbbczqtDfccqVDWYDAWtVRXfGtAfGVt",(0xe8),5))),((_l1h[7]("qAfDRDfzqVRGqe",(0xd1),4))),((_l1h[7]("XeXRDfbGetbXbVtqsqeD",(0x3b),6))),((_l1h[7]("bXctcGtRADAesVtqWVVXWbtY",(0xd8),1))),((_l1h[7]("AXWftVqWfDszYAfeVtcRcXAfqRcWfY",(0xa8),2))),((_l1h[7]("eYVRfbseWVeVVAWXWeYbbeXbzcbccY",(0x4),1))),((_l1h[7]("fzfqcXtWbAzbbsbXqc",(0x87),4))),((_l1h[7]("sYsYcYqqAqzq",(0x70),3))),((_l1h[7]("cWcAzeszsGeAVRRttRXDDqDccqbX",(0xd6),2))),((_l1h[7]("AfsDWzVGVVVqAWAX",(0x9a),4))),((_l1h[7]("RsfXfGce",(0x10),2)) .. (_l1h[7]("fbRtRsRc",(0x10),2)) .. (_l1h[7]("AbfzRsYf",(0x10),2)) .. (_l1h[7]("AbfqqeYq",(0x10),2))),((_l1h[7]("bVceVseYAqAVseeRsqRqeXeVYbXAGG",(0xdf),1))),((_l1h[7]("tYbsXeWbscDRtDsXbXVefsteVWAbsA",(0xec),2))),((_l1h[7]("WcsWWWseWYWtftWqVY",(0x86),4))),((_l1h[7]("VeWzReAcAWfzfVRqRARGqfzV",(0x2),2))),((_l1h[7]("DtXsDfXW",(0x74),6)) .. (_l1h[7]("XtGRDGDq",(0x74),6)) .. (_l1h[7]("XRzXbtDq",(0x74),6)) .. (_l1h[7]("GYzDDADf",(0x74),6)) .. (_l1h[7]("XcXfDAbA",(0x74),6))),((_l1h[7]("GbYtDWqVWA",(0xae),3))),((_l1h[7]("sAYsDtfDfGqq",(0x42),3))),((_l1h[7]("XsWWWDtVstsYAsVY",(0x6b),1))),((_l1h[7]("YbzDXDXbGe",(0x19),1))),((_l1h[7]("bcGqbRDYeXsttVsXscVGAV",(0x3f),1))),((_l1h[7]("DzDGDbbWbqseWtsG",(0x77),2))),((_l1h[7]("cXGztAzGDfWeXctsVRtqstfA",(0x79),6))),((_l1h[7]("bfeXqtGbVAAYbRqGXtbXeAtY",(0x98),3))),((_l1h[7]("DGsGWtbDsbfGeYVbRAtqADRq",(0xcf),4))),((_l1h[7]("fDbzWAYXAADRczAfAYYzVtzz",(0x3a),3))),((_l1h[7]("YYbYDzqsGcbzzfbGXDzXbAXX",(0xc6),5))),((_l1h[7]("zYtWszGGeqstXqtD",(0x9e),4)) .. (_l1h[7]("tGzbeAtbGRbbWqXX",(0x9e),4)) .. (_l1h[7]("DzecGAezbzXfsAez",(0x9e),4)) .. (_l1h[7]("zXbYtsGsbcWs",(0x9e),4))),((_l1h[7]("qqGDbYcGqWcRGYzWqttsVcRs",(0x83),1))),((_l1h[7]("AcVGtsRzftsRqXfAVeRbqfAs",(0xbf),2))),((_l1h[7]("WVYsRGVAqtRDAtYRzXfecfGe",(0x17),4))),((_l1h[7]("zVcRGs",(0xd1),2))),((_l1h[7]("VXzXAXbYqRsWqebWtYDbVzcb",(0x2e),3))),((_l1h[7]("sfsXVeWq",(0x97),4))),((_l1h[7]("DGqzqWDVAefttbRzAzecVsAb",(0x79),5))),((_l1h[7]("tWVWDzWDWbbbfRAAtRVfResX",(0xe6),2))),((_l1h[7]("qARRXeYRqVDcYYcfeAGqGcsV",(0xbc),6))),((_l1h[7]("fcXsGzzsXcGe",(0x70),1)) .. (_l1h[7]("fAbzGtzDDebR",(0x70),1)) .. (_l1h[7]("fAGYGtzXXcbb",(0x70),1)) .. (_l1h[7]("fRXtGbzDbDGD",(0x70),1)) .. (_l1h[7]("fzDGbqzDGfbR",(0x70),1))),((_l1h[7]("qXttRYsf",(0x87),3)) .. (_l1h[7]("eztVbctt",(0x87),3)) .. (_l1h[7]("qqqecbDs",(0x87),3)) .. (_l1h[7]("fXtWRYsf",(0x87),3)) .. (_l1h[7]("Rzfs",(0x87),3))),((_l1h[7]("fbXXDzqqbVXVXtqsctbAzqAf",(0x6b),1))),((_l1h[7]("DbDtcRtebfzGbXbAXsestYDf",(0x2a),2))),((_l1h[7]("esVsVRtVVARYtbfAqzsDRVqD",(0xe5),4))),((_l1h[7]("cfzYRYVWsAtXGbReftcYAXzA",(0x34),3))),((_l1h[7]("RefssqYtRRWXYsqAAAGezVff",(0xa9),2))),((_l1h[7]("fYsXXqqWDsGVcqYVcebtczfX",(0x64),1))),((_l1h[7]("cGYXqVXRAYsXYDRsqs",(0x23),3)) .. (_l1h[7]("AbbXYVzAAqDXzbGWAs",(0x23),3))),((_l1h[7]("eWfbRRWDRf",(0x8c),5)) .. (_l1h[7]("AseYRYAXWe",(0x8c),5)) .. (_l1h[7]("VWRWWqVRVA",(0x8c),5)) .. (_l1h[7]("etRtVb",(0x8c),5))),((_l1h[7]("VYzscbAcqYYX",(0x2e),4))),((_l1h[7]("sttbtRRctAeWYXXVXXzRXqzRGscsqt",(0x2c),1))),((_l1h[7]("fVccYcRWXtzzqVGezXYsDtesYbGXee",(0x47),4))),((_l1h[7]("AbqzzXADqWXfcbzebezXczeXDcXDsq",(0xb6),6))),((_l1h[7]("eWWcfGeXWsqAszReYbVYAWzcYYqXXR",(0x7),6))),((_l1h[7]("zVtXAtzXXRsYRfqDGtfDefqY",(0x18),3))),((_l1h[7]("DtVzRseARWRWADecefRtWRbA",(0xe9),1))),((_l1h[7]("tDGtGbfDGfVXAtAVYzRsezzYVRqzRR",(0x6),3))),((_l1h[7]("VcAWADAAfzfRqe",(0xa7),6))),((_l1h[7]("RWcqVzAbGs",(0x1b),6)) .. (_l1h[7]("YXADffzYqY",(0x1b),6)) .. (_l1h[7]("WbVXzefVfG",(0x1b),6)) .. (_l1h[7]("VfcqfVqtGt",(0x1b),6)) .. (_l1h[7]("RRRqzqqA",(0x1b),6))),((_l1h[7]("YssWYRztGDGqbbVbeXqqzYDD",(0x9f),3))),((_l1h[7]("qWRzAqzYGqfz",(0xa4),2))),((_l1h[7]("tcbWXtVeszDqtbsDbDVtfWttVVfesf",(0xeb),2))),((_l1h[7]("qsbDbeXYzbqXbscVVztfRbAfsteWWW",(0x8d),1))),((_l1h[7]("bsWqsqetAbVYtsVDVzsefbYesXAzqD",(0xd5),4))),((_l1h[7]("qWRzAVYYGWfY",(0xa7),2)) .. (_l1h[7]("YXcAARcfcDfz",(0xa7),2)) .. (_l1h[7]("RqqRARYczGfc",(0xa7),2))),((_l1h[7]("zzctRWzqGsqqzYXAYzDGXYcb",(0x61),2))),((_l1h[7]("RVtDWGRfWDtRfDWDeXfYGYDfYbXWGY",(0x30),5))),((_l1h[7]("WAVcVsAVVRVDAW",(0x61),4))),((_l1h[7]("DWRVfcWYfcfYAbsXWRRqWYXXqbGeXs",(0xed),1)) .. (_l1h[7]("DefqRcWqAXVWAseVeRRReXXbqGbsbY",(0xed),1))),((_l1h[7]("qYfWDXcRRtAzDVAX",(0x26),3))),((_l1h[7]("RsRWRXfeRWftVffVfbReAz",(0x6d),5)) .. (_l1h[7]("fXfXRARGRqfRRtRYfWfqfc",(0x6d),5))),((_l1h[7]("czbbbzzReGtcWXVAARVYVz",(0x8d),4))),((_l1h[7]("VcVDAsftAD",(0xfc),6))),((_l1h[7]("fsfGqfqeqVfXfzssRsqsWc",(0xd8),2))),((_l1h[7]("GsWGtRbeYzRAXG",(0x26),3))),((_l1h[7]("GbWYtsXbWWWsDzVcsfbXsYAAXt",(0xb1),4))),((_l1h[7]("zezfcGGsGDqA",(0x92),6))),((_l1h[7]("AeRVRcReqfYszYGzsVDVDVWGzc",(0x98),6)) .. (_l1h[7]("YqzeDXzbzzeADWzYseDfeAWDRb",(0x98),6))),((_l1h[7]("qDYVYYAGfVRffqfc",(0xbb),4))),((_l1h[7]("XeWzcRfeqGGWXfGY",(0x15),3))),((_l1h[7]("YfcezczVzqeteqec",(0xb9),2))),((_l1h[7]("AGfsAqfDRcVtVcAWAX",(0xcb),6))),((_l1h[7]("XbDYeWbXetbtGqcVbADqzqbcsVGc",(0x46),2))),((_l1h[7]("sseWsWVftWsGYVDqGqzeDfctGc",(0x28),1)) .. (_l1h[7]("RWWVGsGGbVbGeVqYbRDActzGct",(0x28),1))),((_l1h[7]("DGVzsRbDAYARec",(0xd0),4)) .. (_l1h[7]("VXsbbYWAVDeYWY",(0xd0),4)) .. (_l1h[7]("VzfRfbqtRWRA",(0xd0),4))),((_l1h[7]("eGfbsV",(0xc9),1))),((_l1h[7]("bDRqGGGqqVXYDRectssVtftqWqRczR",(0x55),4)) .. (_l1h[7]("cccRRzccXcqXbsXRYzDcescceetszq",(0x55),4)) .. (_l1h[7]("zbXcbtbYezbXbbYfDGXfcseYef",(0x55),4)))}
_l1h[9]=function(_eA,_CB,...)
local _n5={}
local hd7=0
local acw={...}
local _aG=1
while _aG<=#_eA do
local aJr=_eA[_aG]
if aJr==16 then _aG=_aG+1 hd7=hd7+1 _n5[hd7]=_CB[_eA[_aG]]
elseif aJr==13 then _aG=_aG+1 hd7=hd7+1 _n5[hd7]=acw[_eA[_aG]]
elseif aJr==19 then hd7=hd7-1 _n5[hd7]=_n5[hd7]+_n5[hd7+1]
elseif aJr==6 then hd7=hd7-1 _n5[hd7]=_n5[hd7]-_n5[hd7+1]
elseif aJr==3 then hd7=hd7-1 _n5[hd7]=_n5[hd7]*_n5[hd7+1]
elseif aJr==1 then hd7=hd7-1 _n5[hd7]=_n5[hd7]/_n5[hd7+1]
elseif aJr==18 then hd7=hd7-1 _n5[hd7]=_n5[hd7]%_n5[hd7+1]
elseif aJr==7 then hd7=hd7-1 _n5[hd7]=_n5[hd7]//_n5[hd7+1]
elseif aJr==2 then hd7=hd7-1 _n5[hd7]=_n5[hd7]^_n5[hd7+1]
elseif aJr==9 then hd7=hd7-1 _n5[hd7]=_n5[hd7].._n5[hd7+1]
elseif aJr==14 then hd7=hd7-1 _n5[hd7]=_n5[hd7]==_n5[hd7+1]
elseif aJr==11 then hd7=hd7-1 _n5[hd7]=_n5[hd7]~=_n5[hd7+1]
elseif aJr==12 then hd7=hd7-1 _n5[hd7]=_n5[hd7]<_n5[hd7+1]
elseif aJr==17 then hd7=hd7-1 _n5[hd7]=_n5[hd7]<=_n5[hd7+1]
elseif aJr==10 then hd7=hd7-1 _n5[hd7]=_n5[hd7]>_n5[hd7+1]
elseif aJr==15 then hd7=hd7-1 _n5[hd7]=_n5[hd7]>=_n5[hd7+1]
elseif aJr==5 then _n5[hd7]=-_n5[hd7]
elseif aJr==4 then _n5[hd7]=not _n5[hd7]
elseif aJr==8 then _n5[hd7]=#_n5[hd7]
end
_aG=_aG+1
end
return _n5[hd7]
end
do
local ok3,b=pcall(function() return _l1h[1]("A",1)==65 and _l1h[2](66)=="B" and _l1h[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x3d02) end
end
_l1h[10]={"c6c5a2085fddd9bd12","6af589f24b426d","a739c511f426","4b7b27b80a9a1","e9e5aa49b88b19f14587f660e","688c5b2c753f572b09347f"}
if _l1h[6](_l1h[10][1])~=3615338723 or _l1h[6](_l1h[10][2])~=3976149433 or _l1h[6](_l1h[10][3])~=767947920 or _l1h[6](_l1h[10][4])~=792033544 or _l1h[6](_l1h[10][5])~=553967583 or _l1h[6](_l1h[10][6])~=920408519 then error(0x146c) end
local E7Hn=((getgenv and getgenv())or _G).LeifYe
if not E7Hn or not E7Hn.Window then
warn((_l1h[8][1]))
if _l1h[6](_l1h[10][1])~=3615338723 then error(0xc7e2) end
return
end
if(((1658*223+6)%27)==0x1a)then end
local Ss45=E7Hn.Window
if _l1h[6](_l1h[10][2])~=3976149433 then error(0xf420) end
local _ZEvlt=E7Hn.Players or game:GetService((_l1h[8][2]))
if(((2527*3065+5)%17)>=0x11)then end
local oLUfo=E7Hn.LocalPlayer or _ZEvlt.LocalPlayer
if _l1h[6](_l1h[10][3])~=767947920 then error(0x82d2) end
local cl2H=E7Hn.RunService or game:GetService((_l1h[8][3]))
if _l1h[6](_l1h[10][4])~=792033544 then error(0x6db8) end
local _jkLu={
TargetName=nil,
TeamCheck=((0x0==0x1)),
MarkerColor=Color3.fromRGB((0x0-0x0),(0x1a0-0xa1),(0x17*0x2+0x36)),
ViewMode=(_l1h[8][4]),
ViewEnabled=((0x0==0x1)),
SavedView=nil,
UnlockZoom=((2<1)),
SavedZoom=nil,
AimMode=(_l1h[8][5]),
AimEnabled=(((0x1-0x1)==0x2)),
AimContinuous=(((1+1)==0x1)),
AimRange=((50+0x53)-0x53),
SelfMode=(_l1h[8][6]),
SelfEnabled=((0x0==0x1)),
SelfContinuous=(((0x1-0x1)==0x2)),
SelfRange=((50+0x2a0)-0x2a0),
}
local cBS=(_l1h[8][7])
local function xCS(_wZP2k)
if(((3190*962+2)%13)==0x5)then end
if _wZP2k==oLUfo then
return _wZP2k.Name..cBS
end
if _l1h[6](_l1h[10][5])~=553967583 then error(0xc7e5) end
return _wZP2k.Name
end
local function k1zpI(_D5t)
if type(_D5t)~=(_l1h[8][8])then
return nil
end
if(((3757*1654+5)%31)==0x11)then end
return(_D5t:gsub((_l1h[8][9]),""))
end
if _l1h[6](_l1h[10][6])~=920408519 then error(0x36d3) end
local function D4u()
local VWg={}
for _wFSi9,_RpUh in ipairs(_ZEvlt:GetPlayers())do
table.insert(VWg,xCS(_RpUh))
end
table.sort(VWg,function(_lhS,pnpJ6)
return string.lower(_lhS)<string.lower(pnpJ6)
end)
return VWg
end
local function _SIy(_kz6)
if _l1h[6](_l1h[10][1])~=3615338723 then error(0x81e5) end
if not _kz6 then
return nil
end
if(((1473*662+6)%52)>=0x34)then end
for jtO,_btlA in ipairs(_ZEvlt:GetPlayers())do
if _btlA.Name==_kz6 then
return _btlA
end
end
if(((1677*991+6)%40)==0x6)then end
return nil
end
if(((3772*3912+6)%56)>=0x38)then end
local function BtO(i4r4)
if _l1h[6](_l1h[10][2])~=3976149433 then error(0xf760) end
local _N6klU=oLUfo.Team
return(_l1h[9])({13,1,16,1,11},{nil},_N6klU)and i4r4~=oLUfo and i4r4.Team==_N6klU
end
if _l1h[6](_l1h[10][3])~=767947920 then error(0x9937) end
local function shk(rWs)
if _l1h[6](_l1h[10][4])~=792033544 then error(0xd4f2) end
local DiyN=rWs and rWs.Character
if not DiyN then
return nil
end
local TaXhN=DiyN:FindFirstChildOfClass((_l1h[8][10]))
if not TaXhN or TaXhN.Health<=((0+0x2e)-0x2e)then
return nil
end
local _Sqw6=DiyN:FindFirstChild((_l1h[8][11]))
if(((474*2028+4)%59)==0x2d)then end
if not _Sqw6 then
_Sqw6=TaXhN.RootPart
end
if _l1h[6](_l1h[10][5])~=553967583 then error(0xfae4) end
return _Sqw6
end
if _l1h[6](_l1h[10][6])~=920408519 then error(0xd079) end
local function Qcrb(G9jNJ,aQS)
if(((185*3158+1)%16)==0x1)then end
local NaB=shk(oLUfo)
if _l1h[6](_l1h[10][1])~=3615338723 then error(0xd6d3) end
local cxP3=Workspace.CurrentCamera
if(((1438*1645+3)%68)>=0x44)then end
if not NaB or not cxP3 then
return nil
end
local _XtT8=NaB.Position
if(((2182*2968+4)%56)==0xe)then end
local _FMCrs=cxP3.CFrame.Position
if(((3644*541+1)%68)==0x20)then end
local _kZMIm=cxP3.CFrame.LookVector
if _l1h[6](_l1h[10][2])~=3976149433 then error(0xe758) end
local FXg1H=nil
if(((3704*384+5)%48)==0xf)then end
local Vjo=nil
for Us4Ne,_Iit in ipairs(_ZEvlt:GetPlayers())do
if _Iit~=oLUfo and not(_jkLu.TeamCheck and BtO(_Iit))then
local _hpS=shk(_Iit)
if _l1h[6](_l1h[10][3])~=767947920 then error(0xf75c) end
if _hpS then
local _eSkJ1=(_hpS.Position-_XtT8).Magnitude
if _eSkJ1<=aQS then
local _pfiaN
if(((4047*614+1)%24)==0xf)then end
if G9jNJ==(_l1h[8][12])then
local _xNOpD=_hpS.Position-_FMCrs
_pfiaN=_xNOpD.Magnitude>(0.001+0x0)and _kZMIm:Dot(_xNOpD.Unit)or-((2+0xa8)-0xa8)
elseif G9jNJ==(_l1h[8][13])then
_pfiaN=(_l1h[9])({13,1,5},{},_eSkJ1)
else
if(((2812*953+3)%63)==0x26)then end
_pfiaN=_eSkJ1
end
if _l1h[6](_l1h[10][4])~=792033544 then error(0x83e9) end
if not Vjo or _pfiaN>Vjo then
Vjo=_pfiaN
FXg1H=_Iit
end
end
end
end
end
if(((205*1275+3)%14)==0x9)then end
return FXg1H
end
local function J38g(_SOHe,_VLSl,sDrlu)
if _SOHe then
local J5AG=_SIy(_jkLu.TargetName)
if _l1h[6](_l1h[10][5])~=553967583 then error(0x1622) end
if not J5AG or J5AG==oLUfo then
return nil
end
if _jkLu.TeamCheck and BtO(J5AG)then
return nil
end
if shk(J5AG)then
return J5AG
end
return nil
end
return Qcrb(_VLSl,sDrlu)
end
local chje=nil
local _c0kBS=nil
if _l1h[6](_l1h[10][6])~=920408519 then error(0xdeb0) end
local GtaFg=nil
local iHDdD=nil
local h7aF=nil
if(((3043*129+2)%38)==0x1d)then end
local maU=nil
local XxOM7=((0+0xed)-0xed)
if _l1h[6](_l1h[10][1])~=3615338723 then error(0x95ae) end
local function xMDgx()
if(((1265*791+3)%38)==0xe)then end
if chje then
chje:Destroy()
end
chje=nil
_c0kBS=nil
GtaFg=nil
if(((3826*400+6)%95)>=0x5f)then end
iHDdD=nil
h7aF=nil
maU=nil
XxOM7=(0x17f-0x17f)
end
if(((874*369+4)%38)>=0x26)then end
local function _EzIab(UF13y)
if(((291*3126+1)%90)>=0x5a)then end
if h7aF then
h7aF.Color=UF13y
end
if _l1h[6](_l1h[10][2])~=3976149433 then error(0x6961) end
if maU then
maU.Color=UF13y
end
if GtaFg then
GtaFg.BackgroundColor3=UF13y
end
end
if _l1h[6](_l1h[10][3])~=767947920 then error(0x90e1) end
local function xMMus()
if(((192*1038+2)%77)>=0x4d)then end
local qaH=oLUfo:FindFirstChildOfClass((_l1h[8][14]))
if not qaH then
return nil
end
local jVn=Instance.new((_l1h[8][15]))
jVn.Name=(_l1h[8][16])
if _l1h[6](_l1h[10][4])~=792033544 then error(0x55fd) end
jVn.Size=UDim2.fromOffset((0x2*0x2d+0x0),(0x20c-0x1b2))
jVn.AlwaysOnTop=((not(0x1==0x0)))
if _l1h[6](_l1h[10][5])~=553967583 then error(0xfe6b) end
jVn.LightInfluence=(0x13-0x13)
jVn.MaxDistance=(0x1b*0x25+0x1)
if(((1158*2083+3)%66)>=0x42)then end
jVn.StudsOffset=Vector3.new((0x0-0x0),(1.5*1.0),(0x1c-0x1c))
jVn.ClipsDescendants=((not(0x0==0x0)))
if _l1h[6](_l1h[10][6])~=920408519 then error(0x6cf2) end
local sB1s=Instance.new((_l1h[8][17]))
sB1s.Name=(_l1h[8][18])
if(((2977*263+4)%72)==0x10)then end
sB1s.AnchorPoint=Vector2.new((0.5*1.0),(0.5*1.0))
sB1s.Position=UDim2.fromScale((0.5*1.0),(0.5+0x0))
sB1s.Size=UDim2.fromScale((0.6*1.0),(0.6*1.0))
sB1s.BackgroundColor3=_jkLu.MarkerColor
sB1s.BackgroundTransparency=(0.85*1.0)
sB1s.Rotation=((45+0x9)-0x9)
if(((3306*1582+4)%77)==0x3b)then end
sB1s.Parent=jVn
if(((4067*2942+4)%30)==0x1)then end
local _dYs4h=Instance.new((_l1h[8][19]))
if _l1h[6](_l1h[10][1])~=3615338723 then error(0xb421) end
_dYs4h.Thickness=(0x13c-0x139)
_dYs4h.Color=_jkLu.MarkerColor
_dYs4h.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if _l1h[6](_l1h[10][2])~=3976149433 then error(0x6398) end
_dYs4h.Parent=sB1s
local hfh=Instance.new((_l1h[8][20]))
if _l1h[6](_l1h[10][3])~=767947920 then error(0xb83b) end
hfh.Name=(_l1h[8][21])
if(((3409*1428+2)%65)==0x18)then end
hfh.AnchorPoint=Vector2.new((0.5+0x0),(0.5*1.0))
hfh.Position=UDim2.fromScale((0.5*1.0),(0.5*1.0))
hfh.Size=UDim2.fromScale((0.32*1.0),(0.32+0x0))
hfh.BackgroundTransparency=((1+0x2d4)-0x2d4)
if _l1h[6](_l1h[10][4])~=792033544 then error(0xa254) end
hfh.Rotation=(0x177-0x14a)
if(((1878*3277+6)%41)==0x13)then end
hfh.Parent=jVn
local K2q=Instance.new((_l1h[8][22]))
K2q.Thickness=(0x2*0x1+0x0)
K2q.Color=_jkLu.MarkerColor
if _l1h[6](_l1h[10][5])~=553967583 then error(0x868a) end
K2q.Transparency=(0.25*1.0)
K2q.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
K2q.Parent=hfh
if(((2952*2648+4)%82)==0x4b)then end
jVn.Parent=qaH
chje=jVn
if _l1h[6](_l1h[10][6])~=920408519 then error(0xa2cf) end
GtaFg=sB1s
iHDdD=hfh
if _l1h[6](_l1h[10][1])~=3615338723 then error(0xda19) end
h7aF=_dYs4h
if _l1h[6](_l1h[10][2])~=3976149433 then error(0x4632) end
maU=K2q
XxOM7=(0x342-0x342)
return jVn
end
local function _YyD(zy5V)
if(((3883*2522+3)%25)==0x6)then end
if not zy5V then
xMDgx()
if(((2969*853+2)%77)==0x16)then end
return
end
if chje and not chje.Parent then
xMDgx()
end
local bKP=shk(zy5V)
if not bKP then
xMDgx()
return
end
if not chje then
xMMus()
end
if chje then
chje.Adornee=bKP
if _l1h[6](_l1h[10][3])~=767947920 then error(0x6583) end
_c0kBS=zy5V
end
end
if _l1h[6](_l1h[10][4])~=792033544 then error(0x37a0) end
local RTTT={
[(_l1h[8][23])]={mode=Enum.CameraMode.Classic,min=(0x238-0x230),max=(12.5+0x0),text=(_l1h[8][24])},
[(_l1h[8][25])]={mode=Enum.CameraMode.LockFirstPerson,min=(0.5*1.0),max=(0.5*1.0),text=(_l1h[8][26])},
[(_l1h[8][27])]={mode=Enum.CameraMode.Classic,min=(12.5*1.0),max=(12.5*1.0),text=(_l1h[8][28])},
}
if _l1h[6](_l1h[10][5])~=553967583 then error(0x75ab) end
local function fgtw6()
if not _jkLu.UnlockZoom then
return
end
if _l1h[6](_l1h[10][6])~=920408519 then error(0x7461) end
pcall(function()
oLUfo.CameraMinZoomDistance=(0.5*1.0)
oLUfo.CameraMaxZoomDistance=(0x8*0x32+0x0)
end)
end
local function w7pe()
if not _jkLu.ViewEnabled then
return
end
local ODZz=RTTT[_jkLu.ViewMode]or RTTT[(_l1h[8][29])]
local hB6=ODZz.min
local ltXta=ODZz.max
if _jkLu.UnlockZoom and _jkLu.ViewMode==(_l1h[8][30])then
hB6=(0.5*1.0)
ltXta=((400+0xde)-0xde)
end
if(((1193*3398+1)%39)>=0x27)then end
pcall(function()
oLUfo.CameraMaxZoomDistance=ltXta
oLUfo.CameraMinZoomDistance=hB6
oLUfo.CameraMode=ODZz.mode
local i3hH=Workspace.CurrentCamera
if i3hH then
i3hH.CameraType=Enum.CameraType.Custom
end
end)
end
local function d4z(BKV)
if BKV then
if not _jkLu.SavedView then
_jkLu.SavedView={
mode=oLUfo.CameraMode,
min=oLUfo.CameraMinZoomDistance,
max=oLUfo.CameraMaxZoomDistance,
}
end
if(((1358*3762+2)%92)==0x21)then end
_jkLu.ViewEnabled=(((2-1)==0x1))
w7pe()
else
_jkLu.ViewEnabled=(((1+1)==0x1))
if _jkLu.UnlockZoom then
fgtw6()
elseif _jkLu.SavedView then
pcall(function()
oLUfo.CameraMode=_jkLu.SavedView.mode
oLUfo.CameraMaxZoomDistance=_jkLu.SavedView.max
oLUfo.CameraMinZoomDistance=_jkLu.SavedView.min
end)
_jkLu.SavedView=nil
end
end
end
local function hFvN(_YHTyH)
_jkLu.UnlockZoom=_YHTyH
if _YHTyH then
if not _jkLu.SavedZoom then
_jkLu.SavedZoom={
min=oLUfo.CameraMinZoomDistance,
max=oLUfo.CameraMaxZoomDistance,
}
end
if(((764*3840+5)%54)==0x17)then end
if _jkLu.ViewEnabled then
w7pe()
else
fgtw6()
end
else
if _jkLu.ViewEnabled then
w7pe()
elseif _jkLu.SavedZoom then
pcall(function()
oLUfo.CameraMaxZoomDistance=_jkLu.SavedZoom.max
oLUfo.CameraMinZoomDistance=_jkLu.SavedZoom.min
end)
end
if _l1h[6](_l1h[10][1])~=3615338723 then error(0x3ae1) end
_jkLu.SavedZoom=nil
end
end
local _f3Uhm=Ss45:Tab({
Title=(_l1h[8][31]),
Icon=(_l1h[8][32]),
})
local HhI=_f3Uhm:Section({
Title=(_l1h[8][33]),
Icon=(_l1h[8][34]),
Opened=(((2-1)==0x1)),
})
if(((704*3601+5)%76)==0x2)then end
local uu81q=HhI:Dropdown({
Title=(_l1h[8][35]),
Values=D4u(),
Value=nil,
SearchBarEnabled=((0x0==0x0)),
Callback=function(JOlE)
_jkLu.TargetName=k1zpI(JOlE)
end,
})
if(((2466*214+5)%12)==0x7)then end
HhI:Colorpicker({
Title=(_l1h[8][36]),
Default=Color3.fromRGB((0x0-0x0),(0x3ae-0x2af),(0x21*0x2+0x22)),
Callback=function(dRC)
_jkLu.MarkerColor=dRC
_EzIab(dRC)
end,
})
HhI:Toggle({
Title=(_l1h[8][37]),
Value=(((0x1-0x1)==0x2)),
Callback=function(UvZJ4)
_jkLu.TeamCheck=UvZJ4
end,
})
HhI:Toggle({
Title=(_l1h[8][38]),
Value=((2<1)),
Callback=function(BdQM)
hFvN(BdQM)
end,
})
HhI:Button({
Title=(_l1h[8][39]),
Callback=function()
local Kl0=D4u()
if uu81q then
uu81q.Values=Kl0
uu81q:Refresh(Kl0)
end
if _jkLu.TargetName and not _SIy(_jkLu.TargetName)then
_jkLu.TargetName=nil
end
end,
})
if(((2923*100+3)%59)==0x24)then end
local rZ5=_f3Uhm:Section({
Title=(_l1h[8][40]),
Opened=(((0x1+0x0)==0x1)),
})
if _l1h[6](_l1h[10][2])~=3976149433 then error(0x1af0) end
rZ5:Dropdown({
Title=(_l1h[8][41]),
Values={(_l1h[8][42]),(_l1h[8][43]),(_l1h[8][44])},
Value=(_l1h[8][45]),
Callback=function(_jna)
_jkLu.ViewMode=_jna
if _jkLu.ViewEnabled then
w7pe()
end
end,
})
if _l1h[6](_l1h[10][3])~=767947920 then error(0xf522) end
rZ5:Toggle({
Title=(_l1h[8][46]),
Value=((2<1)),
Callback=function(_vy8Ai)
d4z(_vy8Ai)
end,
})
if(((872*2243+1)%80)>=0x50)then end
local hKGrS=_f3Uhm:Section({
Title=(_l1h[8][47]),
Opened=((0x0==0x0)),
})
if(((1544*281+5)%76)==0x35)then end
hKGrS:Dropdown({
Title=(_l1h[8][48]),
Values={(_l1h[8][49]),(_l1h[8][50]),(_l1h[8][51])},
Value=(_l1h[8][52]),
Callback=function(_qFjsF)
_jkLu.AimMode=_qFjsF
end,
})
if(((3667*2509+6)%51)==0x21)then end
hKGrS:Toggle({
Title=(_l1h[8][53]),
Value=((not(0x0==0x0))),
Callback=function(Ic3)
_jkLu.AimEnabled=Ic3
end,
})
local _TEn=hKGrS:Slider({
Title=(_l1h[8][54]),
Step=((1+0x36)-0x36),
Value={Min=(0xf2-0xf2),Max=(0x16a8-0x15e0),Default=((50+0x23b)-0x23b)},
Callback=function(vPVBI)
_jkLu.AimRange=vPVBI
end,
})
if _l1h[6](_l1h[10][4])~=792033544 then error(0xcd83) end
hKGrS:Input({
Title=(_l1h[8][55]),
Value="",
Placeholder=(_l1h[8][56]),
Callback=function(rt4yQ)
local _KrYW=tonumber(rt4yQ)
if not _KrYW then
return
end
_KrYW=math.clamp(math.floor(_KrYW+(0.5*1.0)),(0x9e-0x9e),(0x3*0x42+0x2))
_jkLu.AimRange=_KrYW
if _TEn then
_TEn:Set(_KrYW)
end
end,
})
if _l1h[6](_l1h[10][5])~=553967583 then error(0xb7b8) end
hKGrS:Toggle({
Title=(_l1h[8][57]),
Value=(((1+1)==0x1)),
Callback=function(_bdY9U)
_jkLu.AimContinuous=_bdY9U
end,
})
local NIM=_f3Uhm:Section({
Title=(_l1h[8][58]),
Opened=((0x0==0x0)),
})
NIM:Dropdown({
Title=(_l1h[8][59]),
Values={(_l1h[8][60]),(_l1h[8][61])},
Value=(_l1h[8][62]),
Callback=function(wmDO)
_jkLu.SelfMode=wmDO
end,
})
NIM:Toggle({
Title=(_l1h[8][63]),
Value=((not(0x0==0x0))),
Callback=function(vtUxg)
_jkLu.SelfEnabled=vtUxg
end,
})
local JXPPK=NIM:Slider({
Title=(_l1h[8][64]),
Step=(0xb-0xa),
Value={Min=(0x5c-0x5c),Max=(0x3c8-0x300),Default=(0x14*0x2+0xa)},
Callback=function(_YdqGv)
_jkLu.SelfRange=_YdqGv
end,
})
if(((3998*3020+4)%94)==0x11)then end
NIM:Input({
Title=(_l1h[8][65]),
Value="",
Placeholder=(_l1h[8][66]),
Callback=function(aIf8n)
local _GEKnO=tonumber(aIf8n)
if not _GEKnO then
return
end
_GEKnO=math.clamp(math.floor(_GEKnO+(0.5*1.0)),(0x0-0x0),(0x2bc-0x1f4))
_jkLu.SelfRange=_GEKnO
if JXPPK then
JXPPK:Set(_GEKnO)
end
end,
})
NIM:Toggle({
Title=(_l1h[8][67]),
Value=((2<1)),
Callback=function(_heAVS)
_jkLu.SelfContinuous=_heAVS
end,
})
local function aSgYB()
local wZM7=D4u()
if uu81q then
uu81q.Values=wZM7
uu81q:Refresh(wZM7)
end
if(((3087*549+6)%25)>=0x19)then end
if _jkLu.TargetName and not _SIy(_jkLu.TargetName)then
_jkLu.TargetName=nil
end
end
if _l1h[6](_l1h[10][6])~=920408519 then error(0xae4a) end
_ZEvlt.PlayerAdded:Connect(function()
task.defer(aSgYB)
end)
_ZEvlt.PlayerRemoving:Connect(function()
task.defer(aSgYB)
end)
if _l1h[6](_l1h[10][1])~=3615338723 then error(0xa8e9) end
local f2HQV=((2<1))
local PRYif=((0+0x150)-0x150)
if(((1250*121+3)%34)==0x1f)then end
local bkc=(0xcf-0xcf)
local function _lv7(_rCsuT)
if(((3721*1893+4)%87)==0x45)then end
local qhJBS=oLUfo.Character
local k41M=qhJBS and qhJBS:FindFirstChildOfClass((_l1h[8][68]))
if not k41M then
return
end
if _l1h[6](_l1h[10][2])~=3976149433 then error(0xf69b) end
if _rCsuT then
if k41M.AutoRotate then
k41M.AutoRotate=((not(0x0==0x0)))
f2HQV=((1<2))
end
elseif f2HQV then
k41M.AutoRotate=((1<2))
if _l1h[6](_l1h[10][3])~=767947920 then error(0x83d5) end
f2HQV=((not(0x0==0x0)))
end
end
local function MyL6L(_K2Y)
local he9dN=Workspace.CurrentCamera
if _l1h[6](_l1h[10][4])~=792033544 then error(0x12ea) end
if not he9dN then
return
end
if(((2413*1543+3)%31)>=0x1f)then end
he9dN.CFrame=CFrame.lookAt(he9dN.CFrame.Position,_K2Y)
end
local function eZR(JP5)
local _tJTj8=shk(oLUfo)
if not _tJTj8 then
return
end
if(((1131*3533+6)%46)>=0x2e)then end
local gHGH=Vector3.new(JP5.X,_tJTj8.Position.Y,JP5.Z)
if(((2252*3064+2)%35)==0x1d)then end
if(gHGH-_tJTj8.Position).Magnitude<(0.05*1.0)then
return
end
local XyntV=CFrame.lookAt(_tJTj8.Position,gHGH)
if(((844*3276+4)%75)>=0x4b)then end
_tJTj8.CFrame=_tJTj8.CFrame:Lerp(XyntV,(0.5+0x0))
end
local function BKR(_QuJ)
if _jkLu.ViewEnabled then
PRYif=PRYif+(_QuJ or(0x30e-0x30e))
if _l1h[6](_l1h[10][5])~=553967583 then error(0x890e) end
if PRYif>=(0.5*1.0)then
PRYif=(0x191-0x191)
if(((2054*1049+3)%80)>=0x50)then end
w7pe()
end
elseif _jkLu.UnlockZoom then
bkc=bkc+(_QuJ or(0x162-0x162))
if(((721*1264+3)%57)>=0x39)then end
if bkc>=(0.5*1.0)then
bkc=(0x11f-0x11f)
if(((792*3012+6)%83)>=0x53)then end
fgtw6()
end
end
if(((754*2137+2)%19)==0x3)then end
local ZP36g=nil
if(((3151*2816+4)%74)==0x14)then end
if _jkLu.AimEnabled or _jkLu.AimContinuous then
local JQsw=J38g(_jkLu.AimContinuous,_jkLu.AimMode,_jkLu.AimRange)
if _l1h[6](_l1h[10][6])~=920408519 then error(0xf6ca) end
local _WrT0=shk(JQsw)
if _WrT0 then
MyL6L(_WrT0.Position)
if(((3655*3288+2)%42)>=0x2a)then end
ZP36g=JQsw
end
end
if _jkLu.SelfEnabled or _jkLu.SelfContinuous then
local vGzQQ=J38g(_jkLu.SelfContinuous,_jkLu.SelfMode,_jkLu.SelfRange)
if _l1h[6](_l1h[10][1])~=3615338723 then error(0xdee4) end
local A9dF=shk(vGzQQ)
if A9dF then
_lv7(((0x0==0x0)))
eZR(A9dF.Position)
if not ZP36g then
ZP36g=vGzQQ
end
else
if(((3557*1895+5)%85)==0x15)then end
_lv7(((0x0==0x1)))
end
else
_lv7((((0x1-0x1)==0x2)))
end
_YyD(ZP36g)
if GtaFg then
XxOM7=(XxOM7+(_QuJ or(0x2fb-0x2fb))*((140+0x330)-0x330))%(0x5*0x48+0x0)
GtaFg.Rotation=(_l1h[9])({16,1,13,1,19},{(0x1c*0x1+0x11)},XxOM7)
if _l1h[6](_l1h[10][2])~=3976149433 then error(0xdcc3) end
if iHDdD then
iHDdD.Rotation=(_l1h[9])({16,1,13,1,16,2,3,6},{(0x2*0x2+0x29),(1.4*1.0)},XxOM7)
end
end
end
cl2H:BindToRenderStep(
(_l1h[8][69]),
Enum.RenderPriority.Camera.Value+(0x5e-0x5d),
BKR
)
local p0LpA=Ss45:Tab({
Title=(_l1h[8][70]),
Icon=(_l1h[8][71]),
})
if(((2951*2923+5)%40)==0x1c)then end
local _Iu47=p0LpA:Section({Title=(_l1h[8][72]),Opened=(((2-1)==0x1))})
local _kTdK=game:GetService((_l1h[8][73]))
if _l1h[6](_l1h[10][3])~=767947920 then error(0x41b4) end
local function IxG(sO4c)
local msE=(_l1h[8][74])..tostring(sO4c)..(_l1h[8][75])
task.delay(((1+0x11)-0x11),function()
local _AM03K=pcall(function()
_kTdK.LocalPlayer:Kick(msE)
end)
if not _AM03K then
warn((_l1h[8][76]))
end
end)
end
if(((3533*3953+3)%31)==0xd)then end
_Iu47:Button({
Title=(_l1h[8][77]),
Callback=function()
IxG(((100+0x23)-0x23))
end,
})
_Iu47:Button({
Title=(_l1h[8][78]),
Callback=function()
IxG((0x1838-0x1770))
end,
})
if(((625*3702+5)%31)==0x11)then end
_Iu47:Button({
Title=(_l1h[8][79]),
Callback=function()
IxG((0x5dc-0x3e8))
end,
})
_Iu47:Button({
Title=(_l1h[8][80]),
Callback=function()
IxG((0x626-0x23e))
end,
})
local tc7=""
local _iX2tJ=_Iu47:Input({
Title=(_l1h[8][81]),
Value="",
Placeholder=(_l1h[8][82]),
Callback=function(nJHNw)
tc7=nJHNw
end,
})
_Iu47:Button({
Title=(_l1h[8][83]),
Callback=function()
local nMT0R=tc7
if _iX2tJ and _iX2tJ.Value~=nil then
nMT0R=_iX2tJ.Value
end
local IAzR=tonumber((tostring(nMT0R):gsub((_l1h[8][84]),"")))
if not IAzR or IAzR<=(0x117-0x117)then
warn((_l1h[8][85]))
return
end
IxG(math.floor(IAzR))
end,
})
