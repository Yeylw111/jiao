--[[ This file is protected by ylw ]]
local _h1={}
_h1[1],_h1[2],_h1[3]=string.byte,string.char,table.concat
_h1[4]=(function()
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
_h1[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_h1[1](s,i))%0x100000000 end
return h%0x100000000
end
_h1[5]={}
do local t="DAYbXeVGfRsqWctz" for i=1,#t do _h1[5][_h1[1](t,i)]=i-1 end end
_h1[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_h1[2](_h1[4](_h1[5][_h1[1](s,i*2-1)]*16+_h1[5][_h1[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_h1[2]((_h1[5][_h1[1](s,i*2-1)]*16+_h1[5][_h1[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_h1[4](_h1[5][_h1[1](s,i*2-1)]*16+_h1[5][_h1[1](s,i*2)],(k*j)%256) o[j]=_h1[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_h1[2]((_h1[5][_h1[1](s,i*2-1)]*16+_h1[5][_h1[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_h1[2](_h1[4](_h1[5][_h1[1](s,i*2-1)]*16+_h1[5][_h1[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_h1[5][_h1[1](s,i*2-1)]*16+_h1[5][_h1[1](s,i*2)] o[j]=_h1[2]((255-((e-(k+j*9)%256))%256)) end
end
return _h1[3](o)
end
_h1[9]=function(RC,rRc,...)
local _GV={}
local RbF=0
local nIX={...}
local FkZ=1
while FkZ<=#RC do
local ZA=RC[FkZ]
if ZA==3 then FkZ=FkZ+1 RbF=RbF+1 _GV[RbF]=rRc[RC[FkZ]]
elseif ZA==17 then FkZ=FkZ+1 RbF=RbF+1 _GV[RbF]=nIX[RC[FkZ]]
elseif ZA==18 then RbF=RbF-1 _GV[RbF]=_GV[RbF]+_GV[RbF+1]
elseif ZA==7 then RbF=RbF-1 _GV[RbF]=_GV[RbF]-_GV[RbF+1]
elseif ZA==10 then RbF=RbF-1 _GV[RbF]=_GV[RbF]*_GV[RbF+1]
elseif ZA==12 then RbF=RbF-1 _GV[RbF]=_GV[RbF]/_GV[RbF+1]
elseif ZA==14 then RbF=RbF-1 _GV[RbF]=_GV[RbF]%_GV[RbF+1]
elseif ZA==2 then RbF=RbF-1 _GV[RbF]=_GV[RbF]//_GV[RbF+1]
elseif ZA==8 then RbF=RbF-1 _GV[RbF]=_GV[RbF]^_GV[RbF+1]
elseif ZA==5 then RbF=RbF-1 _GV[RbF]=_GV[RbF].._GV[RbF+1]
elseif ZA==9 then RbF=RbF-1 _GV[RbF]=_GV[RbF]==_GV[RbF+1]
elseif ZA==13 then RbF=RbF-1 _GV[RbF]=_GV[RbF]~=_GV[RbF+1]
elseif ZA==4 then RbF=RbF-1 _GV[RbF]=_GV[RbF]<_GV[RbF+1]
elseif ZA==15 then RbF=RbF-1 _GV[RbF]=_GV[RbF]<=_GV[RbF+1]
elseif ZA==1 then RbF=RbF-1 _GV[RbF]=_GV[RbF]>_GV[RbF+1]
elseif ZA==19 then RbF=RbF-1 _GV[RbF]=_GV[RbF]>=_GV[RbF+1]
elseif ZA==16 then _GV[RbF]=-_GV[RbF]
elseif ZA==6 then _GV[RbF]=not _GV[RbF]
elseif ZA==11 then _GV[RbF]=#_GV[RbF]
end
FkZ=FkZ+1
end
return _GV[RbF]
end
do
local ok3,b=pcall(function() return _h1[1]("A",1)==65 and _h1[2](66)=="B" and _h1[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xb377) end
end
_h1[10]={"2f7b48b34d90f9c300db74911","4e899db57c6050a1d4f992af","cc54304739ca4","1a6d75ae1975","00914d06d277","be4dfea7c8c86b0755a75ed"}
if _h1[6](_h1[10][1])~=2714391184 or _h1[6](_h1[10][2])~=1828850026 or _h1[6](_h1[10][3])~=1593556417 or _h1[6](_h1[10][4])~=628522546 or _h1[6](_h1[10][5])~=3307625452 or _h1[6](_h1[10][6])~=310982437 then error(0x3ab9) end;
if not game:IsLoaded()then game.Loaded:Wait()end
local ODs=game:GetService(((_h1[7]("XzVDeeetVfYcYGAXDVAztW",(0xfa),1))))
if(((1845*1864+6)%18)==0x1)then end
local _XGMbD=game:GetService(((_h1[7]("GbeWeWbbbYAVDY",(0x16),1))))
if(((2855*1361+6)%54)>=0x36)then end
local _Mfr=game:GetService(((_h1[7]("fbRARGftfVGq",(0xca),4)) .. (_h1[7]("RYsDfWfVGDfW",(0xca),4)) .. (_h1[7]("sDRtfffRfY",(0xca),4))))
if _h1[6](_h1[10][1])~=2714391184 then error(0xd08d) end
local YJquh=game:GetService(((_h1[7]("sYGXDVqRDqYWzcVDRYGV",(0xb2),3))))
local g3YDw=game:GetService(((_h1[7]("ARDfDVtXWRttWA",(0x4d),1))))
local _SMd5s=((_h1[7]("ecRzGefqtD",(0x66),3)) .. (_h1[7]("fcqqYAbtRX",(0x66),3)) .. (_h1[7]("AWRqcDWzfX",(0x66),3)) .. (_h1[7]("RcAqXAVzGe",(0x66),3)) .. (_h1[7]("fqeebtee",(0x66),3)))
if(((41*1627+1)%29)==0x1c)then end
local ht0=(_h1[9])({17,1,3,1,5},{((_h1[7]("WVGffYGYVtRR",(0xc0),6)) .. (_h1[7]("RDfDGbVcVYVe",(0xc0),6)) .. (_h1[7]("GRGeVqVfeX",(0xc0),6)))},_SMd5s)
if(((1467*2950+6)%69)>=0x45)then end
local LTM=((_h1[7]("bVbDctWRWDczcbsWqtfbczRXGfGGXq",(0x62),1)))
if _h1[6](_h1[10][2])~=1828850026 then error(0x7c08) end
local _CPCwG=((_h1[7]("qDXbDYcDXXtG",(0xd1),3)) .. (_h1[7]("bXsbAYYeRecV",(0xd1),3)) .. (_h1[7]("fDWGeGRAtAqV",(0xd1),3)) .. (_h1[7]("WYXXqXAG",(0xd1),3)))
if(((2893*1131+5)%12)==0x5)then end
local ytfp=((_h1[7]("GRRsbWVDfeeXXYGX",(0x85),2)) .. (_h1[7]("AtXWbtfcefYfGqYV",(0x85),2)) .. (_h1[7]("secVYfDcDWqszWzW",(0x85),2)) .. (_h1[7]("zVtRYDVVYsfDXsbq",(0x85),2)) .. (_h1[7]("tctctfcfcYWqWWWb",(0x85),2)))
if _h1[6](_h1[10][3])~=1593556417 then error(0x7e37) end
local _zUNm=((_h1[7]("XsXeXfqqqXqRqqqGsVsX",(0x3b),5)))
if(((569*1288+1)%48)>=0x30)then end
local oaQR=table.unpack or unpack
if(((769*2401+6)%35)>=0x23)then end
local _wNDU={
apiKey="",
model=_CPCwG,
effort=((_h1[7]("bAYRAtAV",(0x76),6))),
maxTokens=(0x222f-0x22f),
temperature=(0.3*1.0),
showThinking=(((0x1-0x1)==0x2)),
busy=(((0x1-0x1)==0x2)),
busyAt=(0xdc-0xdc),
history={},
convs={},
curConvId="",
snapshot="",
toolsOn=((1<2)),
bgImage="",
bgTransparency=(0.1*1.0),
uiW=(0x2a0-0xc),
uiH=(0x83*0x2+0x116),
panelTransparency=(0.1*1.0),
toolCalls=(0x0-0x0),
jailSource="",
jailContent="",
jailName="",
jailFormat="",
jailTruncated=(((0x1-0x1)==0x2)),
jailLoadedSource="",
jailBusy=((not(0x0==0x0))),
jailLoadSeq=((0+0x2be)-0x2be),
}
local function NEK(uMdU)
if(((4010*1165+3)%11)==0x1)then end
return{
id=tostring(os.time())..((_h1[7]("XV",(0xc),1)))..tostring(math.random((0x48*0x2+0x358),(0x12*0x22b+0x9))),
title=uMdU or((_h1[7]("RztsWzVGYsbAVbYADW",(0x3b),5))),
history={},
createdAt=os.time(),
}
end
local function _TGWHY(PB1)
if(((2210*172+4)%80)>=0x50)then end
for _rlGKk,_OHIqT in ipairs(_wNDU.convs)do
if _OHIqT.id==PB1 then
return _OHIqT
end
end
if _h1[6](_h1[10][4])~=628522546 then error(0x2eed) end
return nil
end
local function _MJs()
local QPRmS=_TGWHY(_wNDU.curConvId)
if not QPRmS then
QPRmS=_wNDU.convs[(0x2fa-0x2f9)]
if not QPRmS then
QPRmS=NEK()
_wNDU.convs[(0x23-0x22)]=QPRmS
end
_wNDU.curConvId=QPRmS.id
end
if _h1[6](_h1[10][5])~=3307625452 then error(0xe7d1) end
return QPRmS
end
if(((3103*499+2)%21)==0xa)then end
local function XkS(_YxS)
return(tostring(_YxS or""):gsub(((_h1[7]("ftRsXWVs",(0x8f),3))),""):gsub(((_h1[7]("WYAYzGqY",(0xe0),3))),""))
end
if(((2490*156+4)%28)>=0x1c)then end
local function Zx0W3(_SVC89)
if(((2623*1513+5)%34)==0x1e)then end
local _JKvm2=tostring(_SVC89 or"")
local _OvxK=_JKvm2:gsub(((_h1[7]("VzAcVYYD",(0x76),6)) .. (_h1[7]("btbDYGAt",(0x76),6)) .. (_h1[7]("GXbAADeR",(0x76),6)) .. (_h1[7]("fzVVYseA",(0x76),6))),""):gsub(((_h1[7]("bDYAWzAXcDWGqttqRRctqqtG",(0xe9),6))),"")
local MQR={}
if _h1[6](_h1[10][6])~=310982437 then error(0xe060) end
for rcBU in(_OvxK..((_h1[7]("DW",(0xac),3)))):gmatch(((_h1[7]("XcXVXVXGGq",(0xb1),5))))do
MQR[#MQR+(0x377-0x376)]=rcBU
end
local _P5j5x,_lHn=((0+0xb4)-0xb4),(0x285-0x285)
if(((51*1686+4)%14)>=0xe)then end
for LOFO,tVix in ipairs(MQR)do
if#XkS(tVix)>(0x1a1-0x1a1)then
_lHn=(_h1[9])({17,1,3,1,18},{(0x17a-0x179)},_lHn)
if(((619*1404+6)%66)==0x40)then end
if tVix:match(((_h1[7]("RYqRGGscRzXcRYeD",(0xa6),6)) .. (_h1[7]("RDVbeqtzsXRGfRfR",(0xa6),6))))then
_P5j5x=(_h1[9])({17,1,3,1,18},{(0x31a-0x319)},_P5j5x)
end
end
end
if _h1[6](_h1[10][1])~=2714391184 then error(0xfc06) end
if _lHn>((0+0x337)-0x337)and _P5j5x==_lHn then
for RqH6,_oYe in ipairs(MQR)do
local dCOMF=_oYe
dCOMF=dCOMF:gsub(((_h1[7]("tcszzfsssDcsRWRAReqcGcVAqDGf",(0x6c),4))),"")
if(((982*2587+5)%82)==0x7)then end
dCOMF=dCOMF:gsub(((_h1[7]("AYbttbzbYGtttbtYAXWtWWDtqRtq",(0x86),2))),"")
if(((408*2038+1)%80)>=0x50)then end
dCOMF=dCOMF:gsub(((_h1[7]("csqXtcfARcsAzRbWVWGfecbbYRGDAD",(0x77),1))),"")
MQR[RqH6]=dCOMF
end
end
if(((1677*3032+1)%33)==0x14)then end
return table.concat(MQR,((_h1[7]("eW",(0xfc),3))))
end
local rNja=_G
do
local f5AB,DG03=pcall(function()
if type(getgenv)==((_h1[7]("RtAzWWfWDsXqXRtR",(0x8f),3)))then
return getgenv()
end
return nil
end)
if f5AB and type(DG03)==((_h1[7]("bqtYzcfXDt",(0x49),3)))then
rNja=DG03
end
end
local function hQvDd(AnK7o)
if(((2907*3807+4)%74)==0x33)then end
if type(rNja[AnK7o])==((_h1[7]("DfDttVzVcVWVcbsG",(0x61),1)))then
return rNja[AnK7o]
end
if _h1[6](_h1[10][2])~=1828850026 then error(0xf2a9) end
local nA4X,onAM=pcall(function()
return _G[AnK7o]
end)
if(((4004*531+3)%18)==0xf)then end
if nA4X and type(onAM)==((_h1[7]("RbfRfVGYGsVVeVeW",(0xba),6)))then
return onAM
end
return nil
end
if _h1[6](_h1[10][3])~=1593556417 then error(0x9047) end
local function _c75o(J8fp)
if(((3889*1160+3)%45)==0x2c)then end
local hKd1Y=hQvDd(((_h1[7]("cDceWRsRqqfcfARWVXGReGeV",(0x96),1))))or hQvDd(((_h1[7]("fGRRRsRDRVGYVGVGVsGWGe",(0xf8),5))))or hQvDd(((_h1[7]("ftbGXteVWtbGttDVbtcGqtWGVzYVfz",(0xb8),3))))
if(((365*4082+3)%83)==0x29)then end
if hKd1Y then
local rRp=pcall(hKd1Y,J8fp)
if _h1[6](_h1[10][4])~=628522546 then error(0x8952) end
if rRp then
return((not(0x1==0x0)))
end
end
return(((1+1)==0x1))
end
local function _JjM()
if(((1731*3813+2)%25)==0x11)then end
local LZ3=(getgenv and getgenv())or _G
if _h1[6](_h1[10][5])~=3307625452 then error(0x2a2e) end
LZ3.YLWStatus={
tools=tonumber(_wNDU.toolCalls)or((0+0x34a)-0x34a),
}
end
if(((2355*3555+4)%47)>=0x2f)then end
local function _b5v()
if _h1[6](_h1[10][6])~=310982437 then error(0xd5b1) end
local GIq,hQB1=pcall(readfile,LTM)
if not GIq or type(hQB1)~=((_h1[7]("qWqWqDqYscse",(0x2b),2)))or#hQB1==(0x18b-0x18b)then
for t4g,DJgWq in ipairs({((_h1[7]("sVqXqsGzfY",(0xae),4)) .. (_h1[7]("sWsqqYsWRz",(0xae),4)) .. (_h1[7]("qVszGAsfsW",(0xae),4)) .. (_h1[7]("qWqV",(0xae),4))),((_h1[7]("bAYYXRXAbqAY",(0xbe),2)) .. (_h1[7]("eAXGXfXYYzYX",(0xbe),2)) .. (_h1[7]("eVeDXcbczsYW",(0xbe),2)))})do
local a1L,L1c=pcall(readfile,DJgWq)
if a1L and type(L1c)==((_h1[7]("zztccXcsstss",(0x7f),1)))and#L1c>(0x8a-0x8a)then
hQB1=L1c
if _h1[6](_h1[10][1])~=2714391184 then error(0xd173) end
pcall(writefile,LTM,hQB1)
if _h1[6](_h1[10][2])~=1828850026 then error(0xec10) end
GIq=((1<2))
if _h1[6](_h1[10][3])~=1593556417 then error(0x8a8f) end
break
end
end
if not GIq or type(hQB1)~=((_h1[7]("VWeVeGXAXeXR",(0xe),5)))or#hQB1==(0x297-0x297)then return end
end
if(((2381*3405+2)%19)>=0x13)then end
local tRso,_mAC=pcall(function()return ODs:JSONDecode(hQB1)end)
if not tRso or type(_mAC)~=((_h1[7]("scbscqtfqf",(0xff),3)))then return end
if _h1[6](_h1[10][4])~=628522546 then error(0x58f7) end
if type(_mAC.apiKey)==((_h1[7]("bfbsYbbcbRbc",(0x24),5)))and _mAC.apiKey~=""then
if not _mAC.apiKey:match(((_h1[7]("VGVVADDsXbXYzbtYtt",(0x44),6))))then _wNDU.apiKey=_mAC.apiKey end
end
if(((911*2248+4)%51)==0x30)then end
if type(_mAC.model)==((_h1[7]("zYzYtVtftbcq",(0x61),2)))and _mAC.model:match(((_h1[7]("WXfGfRfe",(0xdb),6))))then
_wNDU.model=_mAC.model
end
if _h1[6](_h1[10][5])~=3307625452 then error(0xbc10) end
if type(_mAC.effort)==((_h1[7]("XbbzbfYsYsAt",(0x2b),4)))then _wNDU.effort=_mAC.effort end
if _h1[6](_h1[10][6])~=310982437 then error(0x7f23) end
if type(_mAC.maxTokens)==((_h1[7]("RtsYRWffGGGe",(0xdb),6)))then _wNDU.maxTokens=_mAC.maxTokens end
if type(_mAC.temperature)==((_h1[7]("eVXYbfbWbcYz",(0xba),2)))then _wNDU.temperature=_mAC.temperature end
if _h1[6](_h1[10][1])~=2714391184 then error(0xc21a) end
if type(_mAC.showThinking)==((_h1[7]("AqAzAYDYzVtczA",(0x4b),6)))then _wNDU.showThinking=_mAC.showThinking end
if(((2645*2572+5)%38)>=0x26)then end
if type(_mAC.toolsOn)==((_h1[7]("DqzGzXzXzDtRce",(0x6c),2)))then _wNDU.toolsOn=_mAC.toolsOn end
if type(_mAC.bgImage)==((_h1[7]("tccccRWGqWqX",(0x1f),6)))then _wNDU.bgImage=_mAC.bgImage end
if type(_mAC.bgTransparency)==((_h1[7]("DVDfzqtqtRzA",(0x63),4)))then _wNDU.bgTransparency=_mAC.bgTransparency end
if type(_mAC.uiW)==((_h1[7]("fbffbtfXcqYD",(0xc6),3)))then _wNDU.uiW=_mAC.uiW end
if _h1[6](_h1[10][2])~=1828850026 then error(0x3ff4) end
if type(_mAC.uiH)==((_h1[7]("tbteztzXzWtt",(0xc5),5)))then _wNDU.uiH=_mAC.uiH end
if type(_mAC.panelTransparency)==((_h1[7]("tqzWstqDAbWX",(0x22),3)))then _wNDU.panelTransparency=_mAC.panelTransparency end
if type(_mAC.jailSource)==((_h1[7]("DDDYDqAeAAte",(0xb8),5)))then _wNDU.jailSource=_mAC.jailSource end
if type(_mAC.convs)==((_h1[7]("zfzfWXczse",(0x7f),1)))then
_wNDU.convs={}
for XNTY,lgTRj in ipairs(_mAC.convs)do
if type(lgTRj)==((_h1[7]("YtDVAVtctq",(0x4d),1)))and type(lgTRj.id)==((_h1[7]("AeDeDAtztXcW",(0x47),6)))then
_wNDU.convs[#_wNDU.convs+(0x1f-0x1e)]={
id=lgTRj.id,
title=type(lgTRj.title)==((_h1[7]("fWfffAGbGbVG",(0xe2),4)))and lgTRj.title or((_h1[7]("YccftcActYtGAAcbqW",(0xb4),4))),
history=type(lgTRj.history)==((_h1[7]("ttctczcGqq",(0x27),6)))and lgTRj.history or{},
createdAt=tonumber(lgTRj.createdAt)or os.time(),
}
end
end
end
if _h1[6](_h1[10][3])~=1593556417 then error(0x1b9a) end
if type(_mAC.curConvId)==((_h1[7]("YVYWYRbGDzDb",(0xa9),5)))then _wNDU.curConvId=_mAC.curConvId end
if(((3821*2676+1)%95)>=0x5f)then end
if(#_wNDU.convs==(0x0-0x0))then
_wNDU.convs[(0x1dd-0x1dc)]=NEK()
if(((3766*1144+6)%24)==0x3)then end
_wNDU.curConvId=_wNDU.convs[(0x8-0x7)].id
end
if _TGWHY(_wNDU.curConvId)==nil then _wNDU.curConvId=_wNDU.convs[(0x33d-0x33c)].id end
_wNDU.history=_MJs().history
if _h1[6](_h1[10][4])~=628522546 then error(0xc9ac) end
_JjM()
end
local function FhkU()
local _sVKBN,OxZH8=pcall(function()
local PVhY={}
for _biHdj,tUshF in ipairs(_wNDU.convs)do
PVhY[#PVhY+((1+0xa4)-0xa4)]={
id=tUshF.id,
title=tUshF.title,
history=tUshF.history,
createdAt=tUshF.createdAt,
}
end
return ODs:JSONEncode({
apiKey=_wNDU.apiKey,
model=_wNDU.model,
effort=_wNDU.effort,
maxTokens=_wNDU.maxTokens,
temperature=_wNDU.temperature,
showThinking=_wNDU.showThinking,
toolsOn=_wNDU.toolsOn,
bgImage=_wNDU.bgImage,
bgTransparency=_wNDU.bgTransparency,
uiW=_wNDU.uiW,
uiH=_wNDU.uiH,
panelTransparency=_wNDU.panelTransparency,
jailSource=_wNDU.jailSource,
convs=PVhY,
curConvId=_wNDU.curConvId,
})
end)
if(((662*3232+4)%15)>=0xf)then end
if _sVKBN then pcall(writefile,LTM,OxZH8)end
end
local lP1Ow={}
local function KrK(mPSB,za9C)
lP1Ow[#lP1Ow+(0xa9-0xa8)]=string.format(((_h1[7]("GGcYWYceGGcYGe",(0xc0),3))),tostring(mPSB),tostring(za9C))
if#lP1Ow>((400+0x228)-0x228)then table.remove(lP1Ow,(0x21b-0x21a))end
end
if _h1[6](_h1[10][5])~=3307625452 then error(0x2571) end
local function jeO()
pcall(function()
YJquh.MessageOut:Connect(function(f8d,bp5Hd)
local _bsbmG=((_h1[7]("YDAtAA",(0x27),4)))
if bp5Hd==Enum.MessageType.MessageError then _bsbmG=((_h1[7]("zDtstRzARb",(0x59),5)))
elseif bp5Hd==Enum.MessageType.MessageWarning then _bsbmG=((_h1[7]("eDbeXAbf",(0x2),4)))end
KrK(_bsbmG,f8d)
end)
end)
end
local _ewM={}
if _h1[6](_h1[10][6])~=310982437 then error(0x4863) end
local _Od9={}
local KrNeg=((not(0x0==0x0)))
local function Xv3Z7(QH4)
if(((2666*3746+1)%24)==0x7)then end
local YEH=typeof(QH4)
if YEH==((_h1[7]("zVGsAtqYAGWqXtWD",(0x54),3)))then
local H2Jx,l2mZ=pcall(function()return QH4:GetFullName()end)
if _h1[6](_h1[10][1])~=2714391184 then error(0xa04d) end
return tostring(QH4.ClassName)..((_h1[7]("fR",(0xa6),1)))..(H2Jx and l2mZ or tostring(QH4.Name))
elseif YEH==((_h1[7]("stRXRAfzfGfq",(0xed),5)))then
local _ai1n8=string.format(((_h1[7]("GWqz",(0xdc),6))),QH4)
if(((3602*770+4)%24)>=0x18)then end
if#_ai1n8>(0x7a-0x34)then _ai1n8=string.sub(_ai1n8,(0xa1-0xa0),(0x41a-0x3d4))..((_h1[7]("WVqzqf",(0x83),2)))end
return _ai1n8
elseif YEH==((_h1[7]("tctztYcYcDcf",(0x7c),4)))or YEH==((_h1[7]("bcDcDsDXDtDzAz",(0xae),5)))or YEH==((_h1[7]("YGDDsc",(0x4b),3)))then
return tostring(QH4)
elseif YEH==((_h1[7]("bAbAYDAfYX",(0xa9),2)))then
local lEEa=(0xbc-0xbc)
for _EC2 in pairs(QH4)do
lEEa=(_h1[9])({17,1,3,1,18},{(0x195-0x194)},lEEa)
if(((3558*576+3)%45)==0x2b)then end
if lEEa>(0x1b5-0x1a1)then return((_h1[7]("fbRYfYfbGqezssesXzXcYq",(0x9e),6)))end
end
local NHD,vW5=pcall(function()return ODs:JSONEncode(QH4)end)
if(((3733*2959+2)%68)==0x31)then end
if NHD then
if#vW5>(0x3b*0x2+0x2)then vW5=string.sub(vW5,(0x289-0x288),(0x291-0x219))..((_h1[7]("GVesbt",(0xdc),3)))end
return vW5
end
return((_h1[7]("VsetXVXYXGbqXt",(0xc),4)))
elseif YEH==((_h1[7]("qAqbeDzzzWfsfq",(0xee),3)))then
return string.format(((_h1[7]("seRcsARzWzRDfXff",(0x7e),4)) .. (_h1[7]("stctRzRbRGReWefb",(0x7e),4))),QH4.X,QH4.Y,QH4.Z)
elseif YEH==((_h1[7]("cbcAzftYtRcW",(0x6b),4)))then
local _dqUR,xwY=pcall(function()return QH4.Position end)
if _dqUR then return string.format(((_h1[7]("GfVGVseDGbVc",(0xa8),6)) .. (_h1[7]("qAVtRsRXRXff",(0xa8),6)) .. (_h1[7]("qfsfVeRAfqfq",(0xa8),6)) .. (_h1[7]("sYeWfffY",(0xa8),6))),xwY.X,xwY.Y,xwY.Z)end
if(((3715*2848+5)%60)==0x2)then end
return((_h1[7]("sVRtqVczbXRW",(0xa8),3)))
elseif YEH==((_h1[7]("AczVfYcAXWVR",(0x5d),3)))then
return string.format(((_h1[7]("qqtYcscfcVRY",(0x83),4)) .. (_h1[7]("sDRfcYRefRWb",(0x83),4)) .. (_h1[7]("sXRfcYRY",(0x83),4))),math.floor(QH4.R*((255+0x35c)-0x35c)),math.floor(QH4.G*(0x5fa-0x4fb)),math.floor(QH4.B*(0x1d*0x2+0xc5)))
end
return tostring(QH4)
end
local _WEp6V=(0x0-0x0)
if _h1[6](_h1[10][2])~=1828850026 then error(0xa604) end
local cDv6q=(0x0-0x0)
if(((1049*975+1)%88)==0x27)then end
local function P9SMI(hUAq,EFfU,...)
local _x7Z=(tick and tick())or os.time()
if _x7Z-_WEp6V>((1+0xb2)-0xb2)then
_WEp6V=_x7Z
if _h1[6](_h1[10][3])~=1593556417 then error(0xdd68) end
cDv6q=(0x0-0x0)
end
cDv6q=(_h1[9])({17,1,3,1,18},{(0x1d8-0x1d7)},cDv6q)
if(((1394*796+2)%50)>=0x32)then end
if cDv6q>(0x19c-0x174)then return end
if(((3414*2160+2)%93)>=0x5d)then end
local nplSo=select(((_h1[7]("Gz",(0x55),2))),...)
local XX3TZ={}
if(((2462*1388+1)%89)==0x32)then end
for LeWL2=(0x284-0x283),math.min(nplSo,(0x2*0x4+0x0))do XX3TZ[LeWL2]=Xv3Z7(select(LeWL2,...))end
local V61=((_h1[7]("RV",(0xa4),4)))
if typeof(EFfU)==((_h1[7]("cYzDcYcDWVWXWtce",(0x4c),5)))then
local _aaA,jsP=pcall(function()return EFfU:GetFullName()end)
V61=_aaA and jsP or tostring(EFfU.Name)
end
_ewM[#_ewM+(0x2af-0x2ae)]=string.format(((_h1[7]("XffqbVbYYbVzAsDtesDe",(0xd9),2))),hUAq,V61,table.concat(XX3TZ,((_h1[7]("RVff",(0x4a),3)))))
if(((4015*3871+6)%52)==0x1d)then end
if#_ewM>(0x29*0x2+0x76)then table.remove(_ewM,((1+0x239)-0x239))end
end
local function Auri()
local Agz=hQvDd(((_h1[7]("zAzbzDWRWfWcczWzcWcAWbcYcYsX",(0x4b),5))))
local _gHO=hQvDd(((_h1[7]("YVYAbbYX",(0x9f),5)) .. (_h1[7]("YDYRYYYR",(0x9f),5)) .. (_h1[7]("YDYfYqYG",(0x9f),5)) .. (_h1[7]("YXbDYzYe",(0x9f),5)) .. (_h1[7]("Ye",(0x9f),5))))
if _h1[6](_h1[10][4])~=628522546 then error(0x909a) end
if not Agz or not _gHO then
KrK(((_h1[7]("XGYWbfYz",(0xb),4))),((_h1[7]("qcszVDWstYADctcRzc",(0xf),2)) .. (_h1[7]("WYsWscRssVRDRAfffe",(0xf),2)) .. (_h1[7]("qeVGcVWAAfXqfffWGt",(0xf),2)) .. (_h1[7]("qssfsbRtRzfWRYRAGq",(0xf),2)) .. (_h1[7]("sXsfRsRzfRfsfY",(0xf),2))))
return(((0x1-0x1)==0x2))
end
local Qwf=pcall(function()
local s6g
s6g=Agz(game,((_h1[7]("tztszXtYtRcWceWtcXWz",(0x6b),4))),function(self,...)
local Tz0D2=_gHO()
if not KrNeg and typeof(self)==((_h1[7]("GYVRVceRVeeceAYe",(0xd5),2)))then
if Tz0D2==((_h1[7]("ezGeVcXGGVXceRefeXXV",(0x8b),5)))or Tz0D2==((_h1[7]("ztcXWqszsfsbRssRqcsXqDss",(0xda),5)))then
local hqL=_Od9[self.Name]
if hqL then
if hqL.mode==((_h1[7]("fzRVVfGGXs",(0xe0),1)))then return end
if hqL.mode==((_h1[7]("XcXVbzYqAtYDDs",(0x74),6)))then
KrNeg=((0x0==0x0))
pcall(P9SMI,((_h1[7]("fVRRRq",(0xe3),5))),self,...)
KrNeg=((0x0==0x1))
if hqL.args then return s6g(self,oaQR(hqL.args))end
return s6g(self,...)
end
end
KrNeg=(((0x1+0x0)==0x1))
pcall(P9SMI,((_h1[7]("sRsbRV",(0x40),2))),self,...)
KrNeg=((not(0x0==0x0)))
elseif Tz0D2==((_h1[7]("eVeDXbbbbDYWzWAtAGteDYDfzfWt",(0x81),2)))then
KrNeg=((0x0==0x0))
pcall(P9SMI,((_h1[7]("YfbzbR",(0x32),5))),self,...)
KrNeg=((not(0x0==0x0)))
end
end
return s6g(self,...)
end)
end)
if(((3465*772+2)%24)>=0x18)then end
return Qwf
end
if(((3449*2570+3)%45)>=0x2d)then end
local ZWt=setmetatable({},{__mode=((_h1[7]("zq",(0x4d),3)))})
local function YMT()
if _h1[6](_h1[10][5])~=3307625452 then error(0x6c44) end
local KMw=_XGMbD.LocalPlayer
local JhR={_Mfr}
if _h1[6](_h1[10][6])~=310982437 then error(0xdc31) end
if KMw then
table.insert(JhR,KMw:FindFirstChild(((_h1[7]("tcDXzXDGttzVWVtzct",(0x5e),4)))))
table.insert(JhR,KMw:FindFirstChild(((_h1[7]("tYcWcAWbWeszRfqDRWsRfsftVq",(0x14),2)))))
end
if(((2406*1190+4)%67)>=0x43)then end
for KXk7J,tZ4 in ipairs(JhR)do
if tZ4 then
local GO8N8,ZXY0=pcall(function()return tZ4:GetDescendants()end)
if GO8N8 and type(ZXY0)==((_h1[7]("cqcbcGcXct",(0xd6),5)))then
for IFR3G=(0xd-0xc),math.min(#ZXY0,((4000+0x138)-0x138))do
local Q1irR=ZXY0[IFR3G]
local J7G=Q1irR.ClassName
if(J7G==((_h1[7]("qWWsWcWsWsqVRAqcsGsqsW",(0x91),4)))or J7G==((_h1[7]("GVetXzYzbq",(0x16),1)) .. (_h1[7]("XseAezYVbY",(0x16),1)) .. (_h1[7]("GAeeeDYeYb",(0x16),1)) .. (_h1[7]("XVGeXqYzbR",(0x16),1)) .. (_h1[7]("eG",(0x16),1))))and not ZWt[Q1irR]then
ZWt[Q1irR]=(((0x1+0x0)==0x1))
if(((1588*1668+6)%50)==0x2a)then end
pcall(function()
Q1irR.OnClientEvent:Connect(function(...)
if KrNeg then return end
KrNeg=(((2-1)==0x1))
pcall(P9SMI,((_h1[7]("WVcW",(0x46),5))),Q1irR,...)
KrNeg=((not(0x0==0x0)))
end)
end)
end
if IFR3G%(0x7*0x2a+0x6)==(0x12d-0x12d)then task.wait()end
end
end
end
end
end
local qFE=setmetatable({},{__mode=((_h1[7]("tz",(0x7d),2)))})
local function F38(QcOd5)
if(((4044*3683+2)%33)==0x12)then end
if qFE[QcOd5]~=nil then return qFE[QcOd5]end
local GvrA=""
local rplR1=hQvDd(((_h1[7]("cVcsszqVfqfbVRVAGz",(0xa5),1))))
if _h1[6](_h1[10][1])~=2714391184 then error(0x5a81) end
if rplR1 then
local _Ypi,Dq1=pcall(rplR1,QcOd5)
if _h1[6](_h1[10][2])~=1828850026 then error(0x7b95) end
if _Ypi and type(Dq1)==((_h1[7]("RcRRRYfXfXGf",(0xd1),4)))and#Dq1>(0x47-0x47)then GvrA=Dq1 end
end
if(((2611*161+1)%52)==0x33)then end
if GvrA==""then
local u9j,_Zdm=pcall(function()return QcOd5.Source end)
if u9j and type(_Zdm)==((_h1[7]("qtAssVXbczzq",(0xcc),3)))and#_Zdm>((0+0x35c)-0x35c)then GvrA=_Zdm end
end
qFE[QcOd5]=GvrA
return GvrA
end
if(((55*2736+4)%29)==0x11)then end
local JwIZ={
((_h1[7]("XsXYYcbVYqAfAt",(0xa5),2))),((_h1[7]("VGezVXXqXVXRbbbcYbAVDcAD",(0x70),6))),((_h1[7]("Wsqzqc",(0xac),1))),((_h1[7]("eYeReXXq",(0x11),4))),((_h1[7]("XVAteVszAGYzsVqtfVzt",(0x38),3))),((_h1[7]("qzqtqtqbRcsbRf",(0xf7),6))),((_h1[7]("DbzWDVzztczAzX",(0x5f),4))),
((_h1[7]("zDcWcsWeWqqsqcsAsGRVfzfYGRGG",(0xd7),6))),((_h1[7]("VXGbVtDWzfWGWYYAWWAq",(0x9d),3))),((_h1[7]("sqqAscsXRRfzGzGffeVWVt",(0xf9),2))),((_h1[7]("DAzsDXzRtGtt",(0x61),4)) .. (_h1[7]("zzzfzAzGzYtt",(0x61),4)) .. (_h1[7]("zzDRzfzsts",(0x61),4))),((_h1[7]("tWtttRtDcVtDcXWXcDWDWAqq",(0x77),4))),
((_h1[7]("zDzztRcbWVWfcz",(0xca),5))),((_h1[7]("zXzbtctzzWcD",(0xc8),5)) .. (_h1[7]("zstVtczttVcV",(0xc8),5)) .. (_h1[7]("zVzezVzfzs",(0xc8),5))),((_h1[7]("ctGAzDVbfYqXzXYG",(0x51),3)) .. (_h1[7]("qzVAYDWYDYDeGXAG",(0x51),3))),((_h1[7]("WzWfcYqWWbqcqfsssbszRzsDRsRs",(0x93),4))),((_h1[7]("czceWcsGqVsAsWsDqDqf",(0xdb),5))),
((_h1[7]("sbRbftRXfXGs",(0xd),2)) .. (_h1[7]("sqRefcfcGtGc",(0xd),2)) .. (_h1[7]("sYRfRVGtGR",(0xd),2))),((_h1[7]("GbecVbebXR",(0xdc),2)) .. (_h1[7]("VfVDeXezeY",(0xdc),2)) .. (_h1[7]("VXVseVeteA",(0xdc),2)) .. (_h1[7]("eteV",(0xdc),2))),((_h1[7]("zAtctVtctVtXcfcVWs",(0x6e),4))),((_h1[7]("qtqGWAsqqfqAscsbRWfqRfRbfDfs",(0xa4),4))),((_h1[7]("XfeqbeYGYqYbbcbYbWbGYqbf",(0x9c),5))),
((_h1[7]("XAXfbDbGYbYsAWAfDfDcDq",(0x90),2))),((_h1[7]("zczczbtRtAtRcGcRcG",(0x59),2))),((_h1[7]("WeqeszsRsYRWfzGR",(0xe3),6))),((_h1[7]("cXcRWGWeWbqG",(0x90),4))),((_h1[7]("DGXsetcYtVVsbzRY",(0x4),3))),((_h1[7]("zYWbWtWcWcWAcccDcYWf",(0xce),5))),((_h1[7]("fsRsGbGRGWXtefYXbc",(0xd9),1))),
((_h1[7]("tezcWbccqXsXqWRt",(0x7f),1)) .. (_h1[7]("tRtAWbcDqeqRqeRe",(0x7f),1))),((_h1[7]("qeqsRfRWGtGVXbefXtYfYVDzDzAVtc",(0xc5),1))),((_h1[7]("tfzRccctqXqRqR",(0x82),1))),((_h1[7]("WsqGWAstqbqARWReRz",(0xa4),4))),((_h1[7]("GzGtVzVbVbfWXzbfYcYsYb",(0x88),6))),((_h1[7]("RGVfVAeYXqeVYGYbDGAcARte",(0xed),1))),
((_h1[7]("fAfVfDVqGWVDecVReRVAXq",(0xe3),4))),((_h1[7]("DcDVzDtq",(0x7d),2)) .. (_h1[7]("zszGzctW",(0x7d),2)) .. (_h1[7]("ztzVzXtf",(0x7d),2)) .. (_h1[7]("DczqzzzY",(0x7d),2)) .. (_h1[7]("zc",(0x7d),2))),((_h1[7]("teczcYqWqcsfRzseft",(0xf9),6)) .. (_h1[7]("WGWbWeqAststsVRf",(0xf9),6))),((_h1[7]("csWcsDsG",(0x9e),1)) .. (_h1[7]("WttGssqW",(0x9e),1)) .. (_h1[7]("zXWWsDqt",(0x9e),1)) .. (_h1[7]("WtWfsssD",(0x9e),1)) .. (_h1[7]("cz",(0x9e),1))),((_h1[7]("WYWYcXsVqDRDfsRs",(0x94),1))),
((_h1[7]("XceYbDbzbGDGAAtqtAtqWccGseqVRb",(0x1d),1))),((_h1[7]("VAVVezXqXzbbYqYGYbDzAeDs",(0x69),6))),((_h1[7]("WtcbqGqAqAfVfbVWVbGqXseWbV",(0x9c),1))),((_h1[7]("AfRbfqDeAWRGtzsRsDAqzbzWDeDz",(0x99),3))),((_h1[7]("XXYzbeAt",(0x89),6)) .. (_h1[7]("XGbzbVYf",(0x89),6)) .. (_h1[7]("bcbAYsYb",(0x89),6)) .. (_h1[7]("bfbAbeYA",(0x89),6)) .. (_h1[7]("Af",(0x89),6))),
((_h1[7]("AVDtAbzczf",(0x8a),2)) .. (_h1[7]("AcAXDXzWze",(0x8a),2)) .. (_h1[7]("AzDqDzDGDb",(0x8a),2)) .. (_h1[7]("AADe",(0x8a),2))),((_h1[7]("DsARDqzDtDtRtztAzzzftt",(0xbb),5))),((_h1[7]("WzWDstsfstRDRqGbVeGXezeqYGbc",(0x99),1))),((_h1[7]("zXzttftb",(0x75),2)) .. (_h1[7]("zbzVtzcc",(0x75),2)) .. (_h1[7]("DGzetVcc",(0x75),2)) .. (_h1[7]("zVzztzcc",(0x75),2))),((_h1[7]("zcztcWWGsDqGqzfeRzGbGYGYXqXeYD",(0x81),1))),
}
local function _RDp(_RXn,_fZOzK,_t9pCt)
local _BLu={}
if(((2087*1787+3)%89)==0x34)then end
local _LbJsF=(0x0-0x0)
local function _RfYo(KucOS,_NUOD,nCJ0)
if _LbJsF>=_t9pCt then return end
if _h1[6](_h1[10][3])~=1593556417 then error(0x14da) end
_LbJsF=(_h1[9])({17,1,3,1,18},{((1+0x2ec)-0x2ec)},_LbJsF)
if _h1[6](_h1[10][4])~=628522546 then error(0xbe7c) end
local _ZVw=""
if(((3519*2619+3)%36)==0x3)then end
if KucOS:IsA(((_h1[7]("DAztAAzscczc",(0x41),6)) .. (_h1[7]("DfztYAzVtzcG",(0x41),6)) .. (_h1[7]("DXDfzVzYzAce",(0x41),6))))then _ZVw=((_h1[7]("WGcVRtRbfARzfRffWA",(0xf2),5)))
elseif KucOS:IsA(((_h1[7]("cXWYWbcfRsqVRVfe",(0x89),1))))then _ZVw=((_h1[7]("qqbGszqVqzAbts",(0xe8),3)))
elseif KucOS:IsA(((_h1[7]("zVcXcbsXsWfDqGfRVRGGeY",(0x97),1))))or KucOS:IsA(((_h1[7]("eqGbXtezXRYzAAAAAzAczzzAWscW",(0xfc),1))))then _ZVw=((_h1[7]("GRXRbAYcYVYeDzbWXz",(0x67),6)))end
if _h1[6](_h1[10][5])~=3307625452 then error(0xdb7f) end
_BLu[#_BLu+(0xf-0xe)]=nCJ0..KucOS.Name..((_h1[7]("qGWA",(0x4a),5)))..KucOS.ClassName..((_h1[7]("Xt",(0x9b),3))).._ZVw
if(((2122*2121+1)%28)==0x10)then end
if _NUOD<_fZOzK then
local _v0ufB=KucOS:GetChildren()
for Q5Eh=(0x23b-0x23a),math.min(#_v0ufB,(0x2ca-0x2b2))do
_RfYo(_v0ufB[Q5Eh],_NUOD+((1+0x165)-0x165),nCJ0..((_h1[7]("sfcG",(0xd5),3))))
end
end
end
if(((1199*555+1)%57)==0x17)then end
_RfYo(_RXn,((1+0x359)-0x359),"")
return table.concat(_BLu,((_h1[7]("sX",(0x61),4))))
end
if _h1[6](_h1[10][6])~=310982437 then error(0xc8fa) end
local function MfF()
local acdl8={}
local _TlR6={}
local _C5OE=_XGMbD.LocalPlayer
if(((3932*2893+3)%59)==0x2b)then end
local Yavg={_Mfr,workspace}
if _h1[6](_h1[10][1])~=2714391184 then error(0x1630) end
if _C5OE then
table.insert(Yavg,_C5OE:FindFirstChild(((_h1[7]("qfRRVbGVGReqVeYDYYbXAsDbzG",(0xdb),1)))))
if(((894*2987+3)%94)>=0x5e)then end
table.insert(Yavg,_C5OE:FindFirstChild(((_h1[7]("fDRGfGRsfAfReRfYGA",(0xcb),4)))))
end
if _h1[6](_h1[10][2])~=1828850026 then error(0x5a43) end
for X82z,_A38QI in ipairs(Yavg)do
if _A38QI then
local WOi,s90=pcall(function()return _A38QI:GetDescendants()end)
if WOi then
for ah7,jiyg in ipairs(s90)do
if jiyg:IsA(((_h1[7]("bzbVbtbsYcDsAAAttt",(0x9b),2)) .. (_h1[7]("XWbfbsYtAzYqAtAfte",(0x9b),2))))and not _TlR6[jiyg]then
_TlR6[jiyg]=((not(0x1==0x0)))
acdl8[#acdl8+(0x34a-0x349)]=jiyg
end
end
end
end
end
if _h1[6](_h1[10][3])~=1593556417 then error(0xa903) end
return acdl8
end
if(((2664*3087+1)%84)>=0x54)then end
local function UE1nZ()
if _h1[6](_h1[10][4])~=628522546 then error(0x18ee) end
local _ooyl={}
local _QZJkA={}
local WSAoy=_XGMbD.LocalPlayer
local aDZCd={_Mfr,workspace}
if _h1[6](_h1[10][5])~=3307625452 then error(0xc4f7) end
if WSAoy then
table.insert(aDZCd,WSAoy:FindFirstChild(((_h1[7]("XbGsGfVeGseDVYecXY",(0x88),5)))))
if(((1870*1068+2)%53)==0x15)then end
table.insert(aDZCd,WSAoy:FindFirstChild(((_h1[7]("qqRXVXVqGsetVsYeYADRAcDtzX",(0xde),1)))))
end
for eY9R,qC1 in ipairs(aDZCd)do
if qC1 then
local emc,NHX=pcall(function()return qC1:GetDescendants()end)
if emc then
for L6JKM,PP7 in ipairs(NHX)do
local _tJ5rU=PP7.ClassName
if(((756*1739+1)%72)>=0x48)then end
if(_tJ5rU==((_h1[7]("GfVqeqVeYcXVXtXYbRYsAD",(0xb7),2)))or _tJ5rU==((_h1[7]("zczGtsttcVcscssXqWWXqfszsDfV",(0x2d),2)))or _tJ5rU==((_h1[7]("WstXqtfRRYVz",(0x3a),3)) .. (_h1[7]("DsDGqtVfeYYW",(0x3a),3)) .. (_h1[7]("bqGVqttRfYtW",(0x3a),3)) .. (_h1[7]("tRRYVW",(0x3a),3)))or _tJ5rU==((_h1[7]("GbcVGsXzGDGVcsbtDYeVtsRtYD",(0x4),3))))and not _QZJkA[PP7]then
_QZJkA[PP7]=(((0x1+0x0)==0x1))
_ooyl[#_ooyl+(0x20-0x1f)]=PP7
end
end
end
end
end
if _h1[6](_h1[10][6])~=310982437 then error(0x2e23) end
return _ooyl
end
local function ueG()
local P1o52={}
if _h1[6](_h1[10][1])~=2714391184 then error(0x5244) end
local p0Y=(0x2cc-0x2cc)
if(((1494*1979+1)%81)==0x2)then end
local function DFB(tlv4)
if _h1[6](_h1[10][2])~=1828850026 then error(0x290d) end
P1o52[#P1o52+(0xc8-0xc7)]=tostring(tlv4)
if _h1[6](_h1[10][3])~=1593556417 then error(0x178f) end
p0Y=(_h1[9])({17,1,3,1,18},{(0x125-0x124)},p0Y)
if _h1[6](_h1[10][4])~=628522546 then error(0xdecb) end
if p0Y%(0x564-0x528)==(0xa3-0xa3)then task.wait()end
end
DFB(((_h1[7]("tGbYzWVtDX",(0x36),3)) .. (_h1[7]("feRVWRAeef",(0x36),3)) .. (_h1[7]("VDVDYRYYRt",(0x36),3)) .. (_h1[7]("qXYbzWAXez",(0x36),3)) .. (_h1[7]("cfbXXf",(0x36),3))))
DFB("")
if _h1[6](_h1[10][5])~=3307625452 then error(0xb24d) end
DFB(((_h1[7]("XVbffzesebGsscsRsY",(0x78),2))))
if(((1875*584+4)%21)==0xc)then end
DFB(((_h1[7]("YbDDWWqqqtWf",(0xe),6)))..tostring(game.Name))
if(((3310*1275+5)%12)>=0xc)then end
DFB(((_h1[7]("qVWRtWWsczcVWccAst",(0x57),2)))..tostring(game.PlaceId))
if _h1[6](_h1[10][6])~=310982437 then error(0x3965) end
DFB(((_h1[7]("XztAGAqfDGtDsz",(0xb),3)))..tostring(game.JobId))
local qqYn=_XGMbD.LocalPlayer
if qqYn then
DFB(((_h1[7]("scfARfVRGRGYXbecbDbbAAXsec",(0xd4),1)))..qqYn.Name..((_h1[7]("VGbVVcDeYDbbYqAebqXY",(0xa2),5)))..tostring(qqYn.UserId)..((_h1[7]("YeGWAqbGeXXzeVeGXqXWAXbeYttX",(0xf6),4)))..tostring(qqYn.AccountAge)..((_h1[7]("YsYVcW",(0xb9),6))))
end
local jNIC=_XGMbD:GetPlayers()
if(((1974*3781+2)%38)==0x1a)then end
DFB("")
DFB(((_h1[7]("efVDsbcVcYWq",(0xa1),2)) .. (_h1[7]("GbecsYeGbRfc",(0xa1),2)) .. (_h1[7]("fAGYsYezbcfz",(0xa1),2)) .. (_h1[7]("VRGYsYbtVqRG",(0xa1),2)) .. (_h1[7]("ccVWXVft",(0xa1),2)))..#jNIC..((_h1[7]("DqqeRGzzRXVXAG",(0x15),3))))
for VpaF,mCKS in ipairs(jNIC)do
local _PrAey={mCKS.Name,((_h1[7]("GtVcVbbG",(0xf2),4)))..tostring(mCKS.UserId)}
if mCKS.DisplayName and mCKS.DisplayName~=mCKS.Name then _PrAey[#_PrAey+(0x2c2-0x2c1)]=((_h1[7]("cYsssbscfVRVGcYW",(0xa9),1)))..mCKS.DisplayName end
if mCKS.Team then _PrAey[#_PrAey+(0x28-0x27)]=((_h1[7]("sRGDGbVVXt",(0xba),6)))..mCKS.Team.Name end
local _B3lf=mCKS.Character
if(((2956*1908+1)%66)>=0x42)then end
if _B3lf then
local vueLU=_B3lf:FindFirstChildOfClass(((_h1[7]("VeVbVYesXVXqXWAf",(0xc9),2))))
if vueLU then _PrAey[#_PrAey+(0x182-0x181)]=string.format(((_h1[7]("XAVtVGVGeXAXXAbsbsARcccW",(0x3c),6))),vueLU.Health,vueLU.MaxHealth)end
if _h1[6](_h1[10][1])~=2714391184 then error(0xd98b) end
local _E9wWz=_B3lf:FindFirstChild(((_h1[7]("zGtYcAze",(0x35),6)) .. (_h1[7]("zXtVcGWz",(0x35),6)) .. (_h1[7]("tXtDcGtq",(0x35),6)) .. (_h1[7]("tXcctetc",(0x35),6))))
if _E9wWz then _PrAey[#_PrAey+(0xd6-0xd5)]=string.format(((_h1[7]("YqYqDsWqWVqW",(0x24),6)) .. (_h1[7]("YRYYYYAYWzzW",(0x24),6)) .. (_h1[7]("zbYDARARDRWV",(0x24),6))),_E9wWz.Position.X,_E9wWz.Position.Y,_E9wWz.Position.Z)end
end
if(((2477*952+4)%61)>=0x3d)then end
DFB(string.format(((_h1[7]("DXXDDRDsDfXb",(0x8f),5))),VpaF,table.concat(_PrAey,((_h1[7]("sVXARX",(0xac),6))))))
end
if qqYn and qqYn.Character then
local _aIU=qqYn.Character:FindFirstChildOfClass(((_h1[7]("DfbDYbAYAsAVDqDA",(0x3b),4))))
if(((1468*1294+2)%68)==0x2)then end
if _aIU then
DFB(string.format(((_h1[7]("zAfVqAWVqzRWWAfqqccsqWfsDAAtAVYeYqYAAtYDbVbbbcVAGsAAXe",(0xa),5)) .. (_h1[7]("ecVzGDeDGbXRetXRecDzADXqAqGXbXYRbGDYYfbRbXbtYcVAGsAAXe",(0xa),5)) .. (_h1[7]("XYVRGfVseVXqeRGWXDXeeDXsDVAqbYVXDzYzYWbWYGbtVXGRGAebDb",(0xa),5))),
tostring(_aIU.WalkSpeed),tostring(_aIU.JumpPower),tostring(_aIU.JumpHeight),tostring(_aIU.UseJumpPower),_aIU.Health))
end
end
DFB("")
if _h1[6](_h1[10][2])~=1828850026 then error(0xbe8b) end
DFB(((_h1[7]("AGVYfqbXqA",(0x83),3)) .. (_h1[7]("cAWXRbffzR",(0x83),3)) .. (_h1[7]("GezXcGfWAs",(0x83),3)) .. (_h1[7]("zGeYDbXzzc",(0x83),3)) .. (_h1[7]("DGcDVfef",(0x83),3))))
local O0Ab={}
local Qhj={}
for ZICzR,XMN in ipairs(JwIZ)do
if rNja[XMN]~=nil then O0Ab[#O0Ab+((1+0x180)-0x180)]=XMN else Qhj[#Qhj+(0x2c3-0x2c2)]=XMN end
end
DFB(((_h1[7]("fbYfXbGVAtYcqsRq",(0x5d),4)))..table.concat(O0Ab,((_h1[7]("fsDV",(0xc4),3)))))
DFB(((_h1[7]("RAsXAXDDbsDfDbYG",(0x39),2)))..table.concat(Qhj,((_h1[7]("qGqt",(0xcc),5)))))
if(((2672*2247+6)%29)==0xe)then end
local ywE5=MfF()
if(((868*1571+5)%22)>=0x16)then end
for R8m,_iIyR in ipairs(ywE5)do F38(_iIyR)end
if(((107*1854+5)%93)==0x58)then end
local JYJax=UE1nZ()
DFB("")
DFB(((_h1[7]("zAtDDzstWXzWssWVtfARAeDt",(0xe4),2)) .. (_h1[7]("tzqRADWeWszsRVWbtzRssbcb",(0xe4),2)) .. (_h1[7]("XssXWbzcqcRVtesfRccY",(0xe4),2)))..#JYJax..((_h1[7]("VVsGYXtYbcVsRD",(0x92),3))))
for eTwpG=(0x1b7-0x1b6),math.min(#JYJax,(0x5a0-0x528))do
local uShDI=JYJax[eTwpG]
if _h1[6](_h1[10][3])~=1593556417 then error(0xfe58) end
local HL3G={}
for _JYq,oIlv8 in ipairs(ywE5)do
local CBY=qFE[oIlv8]or""
if#CBY>(0x0-0x0)and string.find(CBY,uShDI.Name,(0x19b-0x19a),((1<2)))then
HL3G[#HL3G+(0x231-0x230)]=oIlv8:GetFullName()
if#HL3G>=(0x4f-0x4b)then break end
end
end
if _h1[6](_h1[10][4])~=628522546 then error(0xdcf0) end
local AQyI=(_h1[9])({17,1,11,3,1,1},{(0x202-0x202)},HL3G)and(((_h1[7]("GtfXfWVR",(0x42),2)))..table.concat(HL3G,((_h1[7]("sfRb",(0xb7),6)))))or""
DFB(string.format(((_h1[7]("qeVDsGeYXVGWfqbVVeYbYR",(0xf5),2))),uShDI.ClassName,uShDI:GetFullName(),AQyI))
end
if _h1[6](_h1[10][5])~=3307625452 then error(0x6945) end
DFB("")
if(((296*1165+4)%90)==0x40)then end
DFB(((_h1[7]("eReXXWDWczqDzc",(0xc5),4)) .. (_h1[7]("qzqtAXtVqtDXWD",(0xc5),4)) .. (_h1[7]("WAAsqtcDDGWssf",(0xc5),4))))
if _h1[6](_h1[10][6])~=310982437 then error(0x2369) end
local aDu4h={}
if _h1[6](_h1[10][1])~=2714391184 then error(0x55c0) end
for lg6,oduC in pairs(_Od9)do aDu4h[#aDu4h+(0x24-0x23)]=lg6..((_h1[7]("Rb",(0x30),3)))..tostring(oduC.mode)end
if _h1[6](_h1[10][2])~=1828850026 then error(0xdc08) end
DFB(#aDu4h>(0xfe-0xfe)and table.concat(aDu4h,((_h1[7]("qzst",(0x68),4))))or((_h1[7]("eGVXAYYfsY",(0xbe),5))))
DFB("")
if(((4029*1953+2)%52)==0x28)then end
DFB(((_h1[7]("XWfXbYXtGDAYbReqtWDAXXGGGbVW",(0x42),2)) .. (_h1[7]("YWAcGfDRbVVDYRYGXRtRAAbXcX",(0x42),2))))
if#_ewM==(0x1d7-0x1d7)then
DFB(((_h1[7]("AsGcAzbqVWRsXWRb",(0x11),3))))
else
if(((2699*3691+5)%88)==0x23)then end
for l7S1=math.max((0x1f-0x1e),#_ewM-(0x33a-0x2ff)),#_ewM do DFB(_ewM[l7S1])end
end
if(((3987*1411+5)%58)==0x30)then end
DFB("")
DFB(((_h1[7]("XVYzGYAzDYezRDfWfe",(0x5b),2)) .. (_h1[7]("YYXzGqDVAtetDDYbXf",(0x5b),2)) .. (_h1[7]("XRbtGbbWDVecAYAGXG",(0x5b),2)) .. (_h1[7]("sWDVYeezAzzfXG",(0x5b),2)))..#ywE5..((_h1[7]("GVbsztbsYbttsR",(0xc1),6))))
local _mKcqH=(0x20*0x520+0x10)
for _LfMg,_ixPJ in ipairs(ywE5)do
local AvHZ=qFE[_ixPJ]or""
if(((1372*24+6)%92)==0x47)then end
DFB(string.format(((_h1[7]("zcsYWsVYRs",(0xa8),3)) .. (_h1[7]("AssYYcVGzs",(0xa8),3)) .. (_h1[7]("DtzYGseYRz",(0xa8),3)) .. (_h1[7]("bVcRYYDtss",(0xa8),3)) .. (_h1[7]("VsbsVY",(0xa8),3))),_ixPJ.ClassName,_ixPJ:GetFullName(),#AvHZ))
if _h1[6](_h1[10][3])~=1593556417 then error(0x47ec) end
if#AvHZ>(0x2a5-0x2a5)and _mKcqH>(0x127-0x127)then
local PFZc=string.sub(AvHZ,(0x15-0x14),math.min(#AvHZ,(0x2c6*0x2+0xa14)))
DFB(PFZc)
if _h1[6](_h1[10][4])~=628522546 then error(0xbdf6) end
_mKcqH=(_h1[9])({17,1,17,2,11,7},{},_mKcqH,PFZc)
end
if(((2069*4086+6)%37)==0x15)then end
if _mKcqH<=((0+0x6f)-0x6f)then
DFB(((_h1[7]("WcetGVqVefGqsDcq",(0xac),2)) .. (_h1[7]("RVRXqqVVGVsfbtee",(0xac),2)) .. (_h1[7]("DVRbGzscVRXtRs",(0xac),2))))
if _h1[6](_h1[10][5])~=3307625452 then error(0x3d47) end
break
end
end
if _h1[6](_h1[10][6])~=310982437 then error(0x1e93) end
DFB("")
DFB(((_h1[7]("qYRfezWRcAADcWRtzWRDRAtfARAeDt",(0xe4),2)) .. (_h1[7]("qYscsDsssDRtGVfDGsfYVfVbVYeteq",(0xe4),2))))
DFB(_RDp(_Mfr,(0x2*0x1+0x0),(0x3e0-0x250)))
if(((1146*288+5)%44)>=0x2c)then end
DFB("")
DFB(((_h1[7]("fzRstVbqVsVzAcfescWGft",(0x9f),1)) .. (_h1[7]("bcRRRAqWRYfVfRGGGeXYXq",(0x9f),1))))
DFB(_RDp(workspace,(0x44-0x42),(0x1a*0xf+0xa)))
if(((3436*2972+1)%13)==0x6)then end
DFB("")
DFB(((_h1[7]("WebYWcYXtAzssczfcG",(0xe5),3)) .. (_h1[7]("WXzbDcDXDYWsYeebqq",(0xe5),3)) .. (_h1[7]("VVRbDcYVADzsDXDYqq",(0xe5),3))))
local KDuca=hQvDd(((_h1[7]("RbfqRDfWGRGGGeVRGY",(0xd4),4))))
if KDuca then
local wTV9,RJHID=pcall(KDuca,((_h1[7]("qX",(0x75),4))))
if(((844*1160+5)%43)>=0x2b)then end
if wTV9 and type(RJHID)==((_h1[7]("YYeVfsctsb",(0xe4),3)))then
for _BzKwg=(0xf-0xe),math.min(#RJHID,((60+0x2f7)-0x2f7))do DFB(tostring(RJHID[_BzKwg]))end
end
else
DFB(((_h1[7]("AqRetcAYGqVDefDzWGsWfARVWWsDVe",(0xe7),3))))
end
DFB("")
DFB(((_h1[7]("WqRsVqsYsGXzRqVXbYRAVWARcVWsWA",(0xdc),6))))
if(((2539*2438+2)%90)>=0x5a)then end
if#lP1Ow==(0x2fc-0x2fc)then
DFB(((_h1[7]("beWWscWVqGWRWqeA",(0x10),1))))
else
if(((2693*3861+4)%45)==0x29)then end
for UY5E5=math.max((0x19-0x18),#lP1Ow-((29+0x9d)-0x9d)),#lP1Ow do DFB(lP1Ow[UY5E5])end
end
local GfcaH=table.concat(P1o52,((_h1[7]("DA",(0x84),5))))
if#GfcaH>(0x1a*0x903+0x12)then
GfcaH=string.sub(GfcaH,(0x21d-0x21c),(0xc*0x1388+0x0))..((_h1[7]("tXDbztzRttsVGqVYRRbYXzfqecYD",(0x21),4)) .. (_h1[7]("WbVsfzqDGcGbsYbzeWRbbteDWG",(0x21),4)))
end
return GfcaH
end
if(((710*463+1)%94)==0x3b)then end
local function qXwy(jQSd)
if _h1[6](_h1[10][1])~=2714391184 then error(0x409f) end
local iO5gd=hQvDd(((_h1[7]("YbbqAsDctDtAtq",(0x44),1))))or hQvDd(((_h1[7]("GbGYDDbDVzczqcetqqfsRRVR",(0xef),3))))
if not iO5gd then
local c2ld=rNja.syn
if type(c2ld)==((_h1[7]("WXsWsfscsA",(0xab),4)))and type(c2ld.request)==((_h1[7]("AGDAARARDRtRtWtf",(0x37),5)))then iO5gd=c2ld.request end
end
if(((1377*2469+1)%67)==0x5)then end
if not iO5gd then return nil,((_h1[7]("AAszWfDXqfRtzYsAsqtXsqRe",(0xd0),4)) .. (_h1[7]("AAWYssbWfRGGGtGcVfGAVcYb",(0xd0),4)) .. (_h1[7]("RbRsRefWGVfXGYGRGfVbVWVf",(0xd0),4)))end
if(((2370*2161+6)%42)>=0x2a)then end
local _Pvvm,_b31M=pcall(iO5gd,jQSd)
if(((272*823+4)%64)>=0x40)then end
if not _Pvvm then return nil,tostring(_b31M)end
if _h1[6](_h1[10][2])~=1828850026 then error(0xec3b) end
if type(_b31M)~=((_h1[7]("WsqsqqqbRG",(0x3),6)))then return nil,((_h1[7]("tfzttfAYtbfYqVGqbWqcccsVsYWeYD",(0x7e),3)))end
return _b31M,nil
end
if(((3123*1394+6)%77)==0x12)then end
local qJls=""
local qrbOn=((_h1[7]("RVWzWqscqGsRsWsqztqA",(0x5b),5)) .. (_h1[7]("cXWRcbsbqAscsztAtAzq",(0x5b),5)) .. (_h1[7]("zccRcbqVsXtGRWsAsbqz",(0x5b),5)) .. (_h1[7]("WsWWctsAsDtGRYfYfVzq",(0x5b),5)))
local kfTId=(0x13b3c-0x2bc)
if _h1[6](_h1[10][3])~=1593556417 then error(0xe939) end
local HTt=(_h1[9])({3,1,3,2,10,3,3,10},{(0xc*0x1+0x0),(0x9400-0x9000),(0x1b*0x2+0x3ca)})
local tafY=(_h1[9])({3,1,3,2,10,3,3,10},{(0x4*0x1+0x0),(0x4400-0x4000),(0x127*0x2+0x1b2)})
local _hA8v=(_h1[9])({3,1,3,2,10,3,3,10},{(0x3*0x1+0x1),(0x122*0x2+0x1bc),(0x132*0x2+0x19c)})
if _h1[6](_h1[10][4])~=628522546 then error(0xc4fd) end
local function _On8x(Ruggn,_NUU2A)
Ruggn=tostring(Ruggn or"")
if _NUU2A<=(0x374-0x374)then return""end
if(((3057*571+4)%18)>=0x12)then end
if#Ruggn<=_NUU2A then return Ruggn end
if _h1[6](_h1[10][5])~=3307625452 then error(0x64cd) end
local _yJO2=_NUU2A
if(((956*2003+6)%35)>=0x23)then end
while _yJO2>(0x1c0-0x1c0)do
local m6lp=string.byte(Ruggn,_yJO2+((1+0x1b4)-0x1b4))
if _h1[6](_h1[10][6])~=310982437 then error(0xab13) end
if not m6lp or m6lp<(0x3f*0x2+0x2)or m6lp>(0x3bb-0x2fc)then break end
_yJO2=(_h1[9])({17,1,3,1,7},{((1+0x15c)-0x15c)},_yJO2)
end
return string.sub(Ruggn,(0x15c-0x15b),_yJO2)
end
if(((4055*127+2)%13)==0x3)then end
local function hfmj(_b3U4,W1d)
if _h1[6](_h1[10][1])~=2714391184 then error(0x501e) end
local _HDJ,_VqH=string.byte(_b3U4,W1d,W1d+(0xe-0xd))
if not _HDJ or not _VqH then return nil end
return(_h1[9])({17,1,17,2,3,1,10,18},{((256+0x250)-0x250)},_HDJ,_VqH)
end
local function K0dC(LYO,VvVu4)
local Cuk0n,_tTs,c5m18,X83=string.byte(LYO,VvVu4,VvVu4+(0x66-0x63))
if(((3825*272+1)%25)>=0x19)then end
if not Cuk0n or not _tTs or not c5m18 or not X83 then return nil end
return(_h1[9])({17,1,17,2,3,1,10,18,17,3,3,2,10,18,17,4,3,3,10,18},{((256+0x27)-0x27),(0x1c0000-0x1b0000),(0x1000078-0x78)},Cuk0n,_tTs,c5m18,X83)
end
local ekS4O={
(0x1e-0x1b),((4+0x241)-0x241),(0x3*0x1+0x2),(0x2*0x2+0x2),(0x239-0x232),(0x7*0x1+0x1),((9+0x159)-0x159),((10+0x1f4)-0x1f4),(0x7*0x1+0x4),(0xc*0x1+0x1),(0x2*0x2+0xb),((17+0x2bb)-0x2bb),((19+0x177)-0x177),((23+0x154)-0x154),(0x3*0x9+0x0),((31+0x1a4)-0x1a4),
(0x7*0x5+0x0),(0x370-0x345),(0x18*0x2+0x3),(0x25e-0x223),(0x17*0x2+0x15),(0xb06-0xab3),(0x3*0x2+0x5d),(0x102c-0xfb9),(0x9*0xe+0x5),((163+0x8e)-0x8e),(0x9*0x2+0xb1),(0x71*0x2+0x1),(0x306-0x204),
}
local fY17={
(0x305-0x305),(0x0-0x0),((0+0xf1)-0xf1),(0x0-0x0),(0x3f-0x3f),((0+0x341)-0x341),(0x346-0x346),(0x41-0x41),(0x3-0x2),((1+0x1cc)-0x1cc),(0x6-0x5),(0x20-0x1f),(0x1e-0x1c),(0x243-0x241),(0x2*0x1+0x0),(0x190-0x18e),
(0x3a-0x37),(0x2*0x1+0x1),(0x3*0x1+0x0),(0xcf-0xcc),(0x122-0x11e),((4+0x2e6)-0x2e6),(0x2*0x2+0x0),(0x286-0x282),(0x22c-0x227),(0xa-0x5),(0x5*0x1+0x0),(0x5*0x1+0x0),(0x0-0x0),
}
if _h1[6](_h1[10][2])~=1828850026 then error(0x2ee0) end
local tblr={
(0x154-0x153),(0x20-0x1e),(0x2c8-0x2c5),((4+0xc0)-0xc0),(0x2*0x2+0x1),(0x15-0xe),((9+0xcc)-0xcc),(0x3*0x4+0x1),(0xf*0x1+0x2),(0x7*0x2+0xb),(0x7*0x2+0x13),((49+0x367)-0x367),(0xd*0x5+0x0),(0x42b-0x3ca),(0x35f-0x2de),(0x1d*0x2+0x87),
(0x3f5-0x2f4),((385+0x192)-0x192),(0x337-0x136),(0xe1*0x2+0x13f),((1025+0x3b)-0x3b),((1537+0x2ca)-0x2ca),((2049+0x227)-0x227),(0x5f*0x2+0xb43),(0xb*0x174+0x5),(0x18010-0x1680f),((8193+0xe)-0xe),(0x4b019-0x48018),((16385+0x210)-0x210),(0xc96*0x2+0x46d5),
}
if(((2190*3486+3)%42)==0x5)then end
local o5V={
((0+0xbc)-0xbc),(0x30d-0x30d),((0+0x383)-0x383),(0x0-0x0),(0x10-0xf),(0x1b6-0x1b5),(0x37f-0x37d),(0x33e-0x33c),(0xc-0x9),(0x1c7-0x1c4),(0x12b-0x127),(0x2a5-0x2a1),((5+0x336)-0x336),((5+0x1f8)-0x1f8),(0x6*0x1+0x0),(0x2*0x2+0x2),
(0x352-0x34b),(0x5*0x1+0x2),(0x2*0x2+0x4),(0x6*0x1+0x2),((9+0x2cf)-0x2cf),((9+0x197)-0x197),(0x5*0x2+0x0),(0x263-0x259),((11+0x213)-0x213),(0x4*0x2+0x3),((12+0x338)-0x338),(0x175-0x169),(0xf9-0xec),((13+0x21a)-0x21a),
}
local ub5eB={
(0xd0-0xc0),(0x7*0x2+0x3),(0x3*0x6+0x0),((0+0x320)-0x320),(0x20-0x18),(0x1f8-0x1f1),(0xbd-0xb4),((6+0x382)-0x382),(0x160-0x156),(0x71-0x6c),(0x2*0x2+0x7),((4+0x35c)-0x35c),(0x3*0x2+0x6),((3+0x206)-0x206),(0x1ad-0x1a0),(0x18-0x16),(0x150-0x142),(0x8-0x7),(0x2dc-0x2cd),
}
local function _vIE1(e7yGy,oTxj3)
if oTxj3==(0x5f-0x5f)then return(0x1bf-0x1bf)end
while e7yGy.cnt<oTxj3 do
if e7yGy.pos>e7yGy.len then error(((_h1[7]("DGtczAtXcWcX",(0x69),2)) .. (_h1[7]("GRbWAsVXRGce",(0x69),2)) .. (_h1[7]("GfARbcVYYezc",(0x69),2)) .. (_h1[7]("XDAsVXDbAt",(0x69),2))))end
if _h1[6](_h1[10][3])~=1593556417 then error(0x1683) end
local dL8DT=string.byte(e7yGy.data,e7yGy.pos)
if(((885*159+1)%54)>=0x36)then end
e7yGy.pos=e7yGy.pos+(0x22-0x21)
if _h1[6](_h1[10][4])~=628522546 then error(0x7873) end
e7yGy.buf=e7yGy.buf+bit32.lshift(dL8DT,e7yGy.cnt)
e7yGy.cnt=e7yGy.cnt+(0xc0-0xb8)
end
if _h1[6](_h1[10][5])~=3307625452 then error(0xfd31) end
local _tmQx=bit32.lshift((0x28-0x27),oTxj3)-(0x1a7-0x1a6)
if(((3843*837+4)%29)==0x16)then end
local F364=bit32.band(e7yGy.buf,_tmQx)
e7yGy.buf=bit32.rshift(e7yGy.buf,oTxj3)
if _h1[6](_h1[10][6])~=310982437 then error(0x8124) end
e7yGy.cnt=e7yGy.cnt-oTxj3
return F364
end
local function _MLfyk(_eJA7,_Gpm)
if(((3118*2370+1)%37)==0x1)then end
local fCwF={}
for _qFk=((0+0xfa)-0xfa),_Gpm do fCwF[_qFk]=(0x0-0x0)end
for Xn0=(0x1b-0x1a),#_eJA7 do
local kCLQl=_eJA7[Xn0]
if type(kCLQl)~=((_h1[7]("qbqGqARcfWfs",(0xf0),6)))or kCLQl<(0x24b-0x24b)or kCLQl>_Gpm then
return nil,((_h1[7]("VqeVeXXqbbeG",(0x97),6)) .. (_h1[7]("tGDXYeWfffbA",(0x97),6)) .. (_h1[7]("tVAqARWRDYte",(0x97),6)) .. (_h1[7]("bXAcWWDRAY",(0x97),6)))
end
if(((797*1616+2)%12)>=0xc)then end
fCwF[kCLQl]=fCwF[kCLQl]+(0x2ba-0x2b9)
end
if(((3489*378+5)%33)==0x11)then end
fCwF[(0x1a9-0x1a9)]=(0x36e-0x36e)
local KXNIP={}
if _h1[6](_h1[10][1])~=2714391184 then error(0xf9fe) end
local lrlAa=(0x0-0x0)
if(((3819*533+5)%93)==0x35)then end
for _fxm5I=((1+0x271)-0x271),_Gpm do
lrlAa=(lrlAa+fCwF[_fxm5I-((1+0x23)-0x23)])*(0x2*0x1+0x0)
KXNIP[_fxm5I]=lrlAa
end
if(((1007*233+5)%36)>=0x24)then end
local _ZVr={}
if(((346*1571+3)%81)>=0x51)then end
for szW1q=(0x1f-0x1e),_Gpm do _ZVr[szW1q]={}end
for C1wdE=(0x303-0x303),#_eJA7-(0x25-0x24)do
local _MZpL=_eJA7[C1wdE+(0x18d-0x18c)]
if _MZpL>(0x2ad-0x2ad)then
local CcgO=KXNIP[_MZpL]
if CcgO>=(0xea-0xe8)^_MZpL then return nil,((_h1[7]("beecXRXXXV",(0xe),4)) .. (_h1[7]("XteVDbWeGR",(0xe),4)) .. (_h1[7]("VtcDfXfVqz",(0xe),4)) .. (_h1[7]("sGfsWfVeRb",(0xe),4)))end
if(((892*3968+3)%15)>=0xf)then end
_ZVr[_MZpL][CcgO]=C1wdE
KXNIP[_MZpL]=(_h1[9])({17,1,3,1,18},{((1+0x2a)-0x2a)},CcgO)
end
end
return{byLen=_ZVr,maxBits=_Gpm}
end
if(((1678*1770+6)%80)==0x4a)then end
local function rDUK6(PPR,uGumS)
if(((2345*2520+4)%75)==0x12)then end
local Jog8Y=(0x1d6-0x1d6)
for Dgu=((1+0x6a)-0x6a),PPR.maxBits do
Jog8Y=Jog8Y*(0x16-0x14)+_vIE1(uGumS,((1+0xcf)-0xcf))
if(((2092*1394+3)%60)==0x7)then end
local _QWC=PPR.byLen[Dgu][Jog8Y]
if(((539*2561+1)%11)>=0xb)then end
if _QWC~=nil then return _QWC end
end
if _h1[6](_h1[10][2])~=1828850026 then error(0xe271) end
error(((_h1[7]("VGsfYsVWfRVYRDXcGtDVGAVs",(0x4),3)) .. (_h1[7]("YfYVeVXctqVYAszYDVcsVtVY",(0x4),3))))
end
local function _F6e()
local D6i={}
if _h1[6](_h1[10][3])~=1593556417 then error(0x26b7) end
for y6X=(0x5c-0x5b),(0x3ff-0x2df)do
if y6X<=(0x240-0x1b0)then D6i[y6X]=(0x253-0x24b)
elseif y6X<=(0x42c-0x32c)then D6i[y6X]=(0x63-0x5a)
elseif y6X<=(0x1068-0xf50)then D6i[y6X]=(0x3*0x2+0x1)
else D6i[y6X]=(0x2a9-0x2a1)end
end
local _Kc4={}
if(((1476*4072+5)%46)>=0x2e)then end
for _dxNB=((1+0x37f)-0x37f),(0xb*0x2+0xa)do _Kc4[_dxNB]=(0x19-0x14)end
if _h1[6](_h1[10][4])~=628522546 then error(0xa7a0) end
return _MLfyk(D6i,(0x8*0x1+0x1)),_MLfyk(_Kc4,(0x28-0x23))
end
local _RooXe,n7Y=_F6e()
local function jqxWG(BPip,O59,_t8crg,APuL,AIbYE)
if _h1[6](_h1[10][5])~=3307625452 then error(0xadcd) end
local _ChY=APuL.n
if(((2306*3671+1)%97)==0x55)then end
local z5MQ=APuL.data
if(((3589*962+6)%39)==0x1b)then end
while((0x0==0x0))do
local c2b7=rDUK6(O59,BPip)
if _h1[6](_h1[10][6])~=310982437 then error(0xd5b5) end
if c2b7<(0x13a-0x3a)then
_ChY=(_h1[9])({17,1,3,1,18},{(0x26-0x25)},_ChY)
if _h1[6](_h1[10][1])~=2714391184 then error(0x5555) end
if _ChY>AIbYE then error(((_h1[7]("sWVVecRsbt",(0x37),4)) .. (_h1[7]("XzsXXsXbRe",(0x37),4)) .. (_h1[7]("XsXXRzVbVR",(0x37),4)) .. (_h1[7]("sWGtXARseX",(0x37),4)) .. (_h1[7]("Vq",(0x37),4))))end
z5MQ[_ChY]=string.char(c2b7)
elseif c2b7==(0x23*0x2+0xba)then
APuL.n=_ChY
return
elseif c2b7<=((285+0x354)-0x354)then
local _lpo=(_h1[9])({17,1,3,1,7},{(0x18*0x2+0xd0)},c2b7)
local SLT=ekS4O[_lpo]+_vIE1(BPip,fY17[_lpo])
if(((3997*813+6)%48)==0x26)then end
local _iJ5sq=rDUK6(_t8crg,BPip)
if _iJ5sq>((29+0x65)-0x65)then error(((_h1[7]("sRWezeqtWtcV",(0xa6),5)) .. (_h1[7]("sfWfcAqDtWWb",(0xa6),5)) .. (_h1[7]("sfzXttqztGWf",(0xa6),5)) .. (_h1[7]("sfzYcX",(0xa6),5))))end
local AOb9B=(_h1[9])({17,1,3,1,18},{(0x1f-0x1e)},_iJ5sq)
if(((821*703+2)%67)==0x25)then end
local RNNy=tblr[AOb9B]+_vIE1(BPip,o5V[AOb9B])
if RNNy>_ChY then error(((_h1[7]("bqVezteeAqtDDXADWVDGtXss",(0x8a),6)) .. (_h1[7]("XAeAzteGXetDDeYzWfAAccss",(0x8a),6))))end
if _ChY+SLT>AIbYE then error(((_h1[7]("WsAscAWtDf",(0x19),2)) .. (_h1[7]("YAWbqtDWsq",(0x19),2)) .. (_h1[7]("zetbAbsWsV",(0x19),2)) .. (_h1[7]("tDAsqetVDf",(0x19),2)) .. (_h1[7]("WG",(0x19),2))))end
for B9db=(0x21a-0x219),SLT do
_ChY=(_h1[9])({17,1,3,1,18},{(0xba-0xb9)},_ChY)
if _h1[6](_h1[10][2])~=1828850026 then error(0x1fd9) end
z5MQ[_ChY]=z5MQ[_ChY-RNNy]
end
else
if(((2615*2822+4)%53)==0x24)then end
error(((_h1[7]("qRzeWeftzttV",(0xae),5)) .. (_h1[7]("qfzftAfAztcA",(0xae),5)) .. (_h1[7]("qscfWbfzcGzf",(0xae),5)) .. (_h1[7]("qfWYtX",(0xae),5))))
end
end
end
local function kWKw(sNA1d,_uFu)
if(((3310*3775+6)%29)>=0x1d)then end
_uFu=_uFu or tafY
if(((2390*2132+6)%12)==0x8)then end
local _aqD={data=sNA1d,pos=(0x21-0x20),len=(_h1[9])({17,1,11},{},sNA1d),buf=(0x371-0x371),cnt=(0x0-0x0)}
local dKi={data={},n=(0x18f-0x18f)}
if(((3378*1905+5)%61)>=0x3d)then end
local JkiK=(0xa0-0xa0)
repeat
JkiK=_vIE1(_aqD,(0x11-0x10))
local btype=_vIE1(_aqD,(0x2c-0x2a))
if(((2883*1513+2)%53)==0x2c)then end
if btype==((0+0x355)-0x355)then
local _ciVj=_aqD.cnt%(0x2*0x4+0x0)
if _ciVj>(0x48-0x48)then _vIE1(_aqD,_ciVj)end
if(((3142*2772+2)%17)==0x7)then end
local _gbS=_vIE1(_aqD,((8+0x31f)-0x31f))+_vIE1(_aqD,((8+0x137)-0x137))*((256+0xae)-0xae)
if(((3453*32+2)%86)==0x3c)then end
local d3I0=_vIE1(_aqD,(0x327-0x31f))+_vIE1(_aqD,((8+0x1e0)-0x1e0))*(0x19*0xa+0x6)
if d3I0~=((65535+0x2fa)-0x2fa)-_gbS then error(((_h1[7]("stAeRYsssYAsqzqYRVRsztAY",(0x54),3)) .. (_h1[7]("RtzVtbsseqAeVVccfRsYYYGW",(0x54),3)) .. (_h1[7]("WVDbGsqqDVsVVWzsVYqYet",(0x54),3))))end
if dKi.n+_gbS>_uFu then error(((_h1[7]("ccVVcAWscebDYq",(0xa5),3)) .. (_h1[7]("VRfDVAzWqAsYsW",(0xa5),3)) .. (_h1[7]("zRRXVGtWAXWXbt",(0xa5),3))))end
for svwL=(0x103-0x102),_gbS do
local ElJK=dKi.n+((1+0x72)-0x72)
if(((2225*883+3)%32)==0x8)then end
dKi.n=ElJK
dKi.data[ElJK]=string.char(_vIE1(_aqD,(0xb0-0xa8)))
end
elseif btype==(0x331-0x330)then
jqxWG(_aqD,_RooXe,n7Y,dKi,_uFu)
elseif btype==(0x2*0x1+0x0)then
local _pkbXP=_vIE1(_aqD,(0x4*0x1+0x1))+(0x64*0x2+0x39)
local RaKqr=_vIE1(_aqD,(0x4*0x1+0x1))+(0x357-0x356)
local _YmjTk=_vIE1(_aqD,(0x2c-0x28))+(0x3*0x1+0x1)
local kK7={}
for Z7UwR=(0x1b-0x1a),(0x161-0x14e)do kK7[Z7UwR]=(0x1fc-0x1fc)end
if _h1[6](_h1[10][3])~=1593556417 then error(0xfa53) end
for ZbvB0=(0xe4-0xe3),_YmjTk do
kK7[ub5eB[ZbvB0]+(0xb4-0xb3)]=_vIE1(_aqD,(0x12-0xf))
end
if(((2555*3415+2)%60)==0xb)then end
local nEN,Ubh6e=_MLfyk(kK7,(0xd2-0xcb))
if not nEN then error(Ubh6e)end
local oe6I={}
local XCi=(_h1[9])({17,1,17,2,18},{},_pkbXP,RaKqr)
while#oe6I<XCi do
local mlAY3=rDUK6(nEN,_aqD)
if mlAY3<=(0x13b-0x12c)then
oe6I[#oe6I+((1+0x299)-0x299)]=mlAY3
elseif mlAY3==(0x211-0x201)then
local tUCYS=oe6I[#oe6I]
if(((2936*2810+2)%11)>=0xb)then end
if tUCYS==nil then error(((_h1[7]("GVReYqYbqXtRztRs",(0x77),6)) .. (_h1[7]("ceRebtXYYcYqYYDs",(0x77),6)) .. (_h1[7]("zzYDWbAVzVsWzqzf",(0x77),6)) .. (_h1[7]("DtcDzYtGqbtqWtRs",(0x77),6)) .. (_h1[7]("zRYWqtDcDfsbtt",(0x77),6))))end
if _h1[6](_h1[10][4])~=628522546 then error(0xe46e) end
local _xCHvv=(0xe5-0xe2)+_vIE1(_aqD,((2+0xd5)-0xd5))
if _h1[6](_h1[10][5])~=3307625452 then error(0xda81) end
for rdBA=(0x260-0x25f),_xCHvv do
if#oe6I>=XCi then error(((_h1[7]("qDRfqWcqGAVRzsYzXXtD",(0xbd),6)) .. (_h1[7]("eWYfXeVVDRWRGYGVVAez",(0xbd),6)) .. (_h1[7]("fsGfAcGAbWDAbfbVtVAz",(0xbd),6))))end
if(((896*2245+5)%54)==0x12)then end
oe6I[#oe6I+(0xe2-0xe1)]=tUCYS
end
elseif mlAY3==(0x275-0x264)then
local _MpXS=(0x2b6-0x2b3)+_vIE1(_aqD,(0x186-0x183))
if _h1[6](_h1[10][6])~=310982437 then error(0x6cd8) end
for _IrpWA=(0x21a-0x219),_MpXS do
if#oe6I>=XCi then error(((_h1[7]("VecfDbbssezWYVWWActtWeWszAzsGG",(0x29),3)) .. (_h1[7]("szVGVqXXsfAXzqeYRARWVVzsfDDqqG",(0x29),3))))end
if(((2942*2182+6)%30)>=0x1e)then end
oe6I[#oe6I+(0x19-0x18)]=(0x84-0x84)
end
elseif mlAY3==(0x168-0x156)then
local _TGRNR=(0x5*0x2+0x1)+_vIE1(_aqD,((7+0xd)-0xd))
for dxq4=((1+0xf2)-0xf2),_TGRNR do
if#oe6I>=XCi then error(((_h1[7]("AffssqtDfRfc",(0xfd),5)) .. (_h1[7]("ccXfGVVDVzVA",(0xfd),5)) .. (_h1[7]("RWVtYbtzRWqb",(0xfd),5)) .. (_h1[7]("AfqssettsfsX",(0xfd),5)) .. (_h1[7]("AeqVfRtARWfD",(0xfd),5))))end
oe6I[#oe6I+(0x40-0x3f)]=(0x13d-0x13d)
end
else
error(((_h1[7]("RbAeYzGsbWbtYX",(0x68),1)) .. (_h1[7]("tzDVVfbWYfezeV",(0x68),1)) .. (_h1[7]("WsVeYbbsXWbRGX",(0x68),1))))
end
end
if(((2638*1324+6)%29)>=0x1d)then end
local _H3s,_FRjr9={},{}
for zFC=(0x7e-0x7d),_pkbXP do _H3s[zFC]=oe6I[zFC]end
if(((607*3765+3)%53)==0x28)then end
for g9xZ8=((1+0x14e)-0x14e),RaKqr do _FRjr9[g9xZ8]=oe6I[_pkbXP+g9xZ8]end
if _h1[6](_h1[10][1])~=2714391184 then error(0x8f59) end
local rUvG,nxQ=_MLfyk(_H3s,(0x359-0x34a))
if _h1[6](_h1[10][2])~=1828850026 then error(0x6fc0) end
if not rUvG then error(nxQ)end
if(((1520*2414+4)%12)>=0xc)then end
local kRt02,_YFoun=_MLfyk(_FRjr9,(0x1e0-0x1d1))
if _h1[6](_h1[10][3])~=1593556417 then error(0x25e6) end
if not kRt02 then error(_YFoun)end
jqxWG(_aqD,rUvG,kRt02,dKi,_uFu)
else
if(((3826*3200+3)%43)==0x2a)then end
error(((_h1[7]("fRtqYRGDbVbfes",(0x62),1)) .. (_h1[7]("zezfsRzYWVcVcA",(0x62),1)) .. (_h1[7]("DtDftWqVXVYcYs",(0x62),1)) .. (_h1[7]("ffWcbYGbbcbq",(0x62),1))))
end
until JkiK==(0x29e-0x29d)
if(((116*1840+2)%62)>=0x3e)then end
return table.concat(dKi.data)
end
if _h1[6](_h1[10][4])~=628522546 then error(0xda66) end
local function Y92(_k7j)
if(((2454*3347+3)%81)==0x13)then end
local NWW=(_h1[9])({17,1,11},{},_k7j)
if NWW<(0x210-0x1fa)then return nil,((_h1[7]("RbfeRzzYbb",(0x63),5)) .. (_h1[7]("ezXqYqVRVb",(0x63),5)) .. (_h1[7]("YcGXXYbGGq",(0x63),5)) .. (_h1[7]("XeYsesVV",(0x63),5)))end
local DUu=nil
if(((562*1348+1)%61)>=0x3d)then end
local e8hEU=math.max((0x202-0x201),NWW-(0x261-0x24c)-(0x27*0x690+0xf))
for KAW=(_h1[9])({17,1,3,1,7},{(0x9*0x2+0x3)},NWW),e8hEU,-((1+0x383)-0x383)do
if string.sub(_k7j,KAW,KAW+(0x2ed-0x2ea))==((_h1[7]("tDGDGXVe",(0x60),3)))then
local Ynw=hfmj(_k7j,KAW+((20+0x1e5)-0x1e5))
if Ynw and KAW+(0xb*0x1+0xa)+Ynw==NWW then
DUu=KAW
if _h1[6](_h1[10][5])~=3307625452 then error(0xb57c) end
break
end
end
end
if(((737*1467+3)%44)==0x20)then end
if not DUu then return nil,((_h1[7]("DzYtWfAGtbstWqzGRA",(0x6f),6)) .. (_h1[7]("csDRzeWDGqXYXDYVeG",(0x6f),6)) .. (_h1[7]("YAzDqztczGsYcYcb",(0x6f),6)))end
if(((2524*1494+3)%35)==0xa)then end
local nAXnV=hfmj(_k7j,DUu+(0x94-0x90))
local _IjR=hfmj(_k7j,DUu+((6+0x2f0)-0x2f0))
if(((1292*3301+3)%66)>=0x42)then end
local pLpW=hfmj(_k7j,DUu+(0x130-0x128))
local _nvqbK=hfmj(_k7j,DUu+((10+0x224)-0x224))
if _h1[6](_h1[10][6])~=310982437 then error(0xaf22) end
local Z9JU=K0dC(_k7j,DUu+(0x1e0-0x1d4))
local ncJVq=K0dC(_k7j,DUu+(0xdd-0xcd))
if _h1[6](_h1[10][1])~=2714391184 then error(0x48bb) end
if not _nvqbK or not ncJVq or not Z9JU then return nil,((_h1[7]("sYtGARXYbXbt",(0xdd),2)) .. (_h1[7]("RXtVftszcDRY",(0xdd),2)) .. (_h1[7]("fffzcDfb",(0xdd),2)))end
if nAXnV~=(0xf7-0xf7)or _IjR~=(0x2dc-0x2dc)or pLpW~=_nvqbK then
return nil,((_h1[7]("DXXRfDeAWWVXXsWbRRXG",(0x9),3)) .. (_h1[7]("eXcWRsbXeVzWXeGsfA",(0x9),3)))
end
if(((622*664+1)%67)>=0x43)then end
if ncJVq==(0x2*0x2+0xfffffffb)or Z9JU==((4294967295+0xe1)-0xe1)then
return nil,((_h1[7]("DbVfGctfsAsqcecXtY",(0xd8),1)) .. (_h1[7]("DbGtGtYWXbVzVbGVGR",(0xd8),1)))
end
if _h1[6](_h1[10][2])~=1828850026 then error(0x39a9) end
if ncJVq+Z9JU>NWW then return nil,((_h1[7]("XtVfGtAqsWtcWzfscfYGGAbfAtef",(0x7),1)) .. (_h1[7]("sRqXWVfcWcqDteceRsAzAAXGDqDq",(0x7),1)))end
local em1={}
if _nvqbK==((0+0x164)-0x164)then return em1 end
if(((2918*373+6)%77)>=0x4d)then end
local Mup=(_h1[9])({17,1,3,1,18},{(0xe-0xd)},ncJVq)
for _LW8k=(0xa-0x9),_nvqbK do
if Mup+(0x5a-0x2d)>NWW then return nil,((_h1[7]("YsAXAVtAsDVzezRYXW",(0x2b),4)) .. (_h1[7]("GtqYVAVzsAGXXGRAVD",(0x2b),4)) .. (_h1[7]("ecqDGXXcsYXWVV",(0x2b),4)))end
if string.sub(_k7j,Mup,Mup+(0x194-0x191))~=((_h1[7]("DVztsqRc",(0xe5),6)))then
return nil,((_h1[7]("XVbDbYzcqWfqGqstVfVcsAeDetRD",(0xf),4)) .. (_h1[7]("sRGWWRfsRVqfeteVscebebRcezes",(0xf),4)))
end
local CpifX=hfmj(_k7j,Mup+(0x2*0x2+0x4))
if _h1[6](_h1[10][3])~=1593556417 then error(0xf1f3) end
local RW00W=hfmj(_k7j,Mup+(0x2fc-0x2f2))
if(((1116*2991+2)%19)>=0x13)then end
local _Go8=K0dC(_k7j,Mup+(0x9*0x2+0x2))
local n5I=K0dC(_k7j,Mup+(0x5*0x2+0xe))
local OSWX=hfmj(_k7j,Mup+(0x13a-0x11e))
if _h1[6](_h1[10][4])~=628522546 then error(0x570e) end
local adXc=hfmj(_k7j,Mup+(0x3c0-0x3a2))
local vzi=hfmj(_k7j,Mup+(0x4*0x2+0x18))
local _GEq0=hfmj(_k7j,Mup+(0x215-0x1f3))
if(((2139*784+5)%49)==0x2f)then end
local GGy=K0dC(_k7j,Mup+(0x9*0x2+0x18))
if not(CpifX and RW00W and _Go8 and n5I and OSWX and adXc and vzi and _GEq0 and GGy)then
return nil,((_h1[7]("XfzqzDbYVeftfDfs",(0x29),2)) .. (_h1[7]("zDzGbftqcYYXteWq",(0x29),2)))
end
if(((1488*3508+6)%23)==0xc)then end
if _Go8==(0x2*0x2+0xfffffffb)or n5I==(0x11*0xf0f0f0f+0x0)or GGy==((4294967295+0x31a)-0x31a)then
return nil,((_h1[7]("GADDAzXX",(0xca),5)) .. (_h1[7]("YzAGGqbX",(0xca),5)) .. (_h1[7]("bfGWAAYA",(0xca),5)) .. (_h1[7]("qGWDcXzD",(0xca),5)) .. (_h1[7]("sAst",(0xca),5)))
end
if(((314*3836+1)%73)>=0x49)then end
if _GEq0~=(0x368-0x368)then return nil,((_h1[7]("zDReteqAGW",(0x58),6)) .. (_h1[7]("RzzstVfbqA",(0x58),6)) .. (_h1[7]("Wcttfctbcf",(0x58),6)) .. (_h1[7]("YqYRDzXD",(0x58),6)))end
local VEg0=(_h1[9])({17,1,3,1,18,17,2,18},{(0x26*0x1+0x7)},Mup,OSWX)
if VEg0>NWW then return nil,((_h1[7]("zYcWctsRVsAeDA",(0x63),4)) .. (_h1[7]("GWXtXXVtAXDWVY",(0x63),4)) .. (_h1[7]("XtAfGbADbtVeAD",(0x63),4)) .. (_h1[7]("AzGGXRbz",(0x63),4)))end
if(((1583*1930+3)%67)>=0x43)then end
em1[#em1+(0x6d-0x6c)]={
name=string.sub(_k7j,Mup+(0x192-0x164),VEg0),
flags=CpifX,
method=RW00W,
compSize=_Go8,
uncompSize=n5I,
offset=GGy,
}
Mup=(_h1[9])({17,1,17,2,18,17,3,18,3,1,18},{(0x1b-0x1a)},VEg0,adXc,vzi)
end
return em1
end
local function sDzKF(Oor,Iv3P,zYG)
if bit32.band(Iv3P.flags or((0+0x382)-0x382),(0x1b-0x1a))==(0x4d-0x4c)then return nil,((_h1[7]("zAzqsVtbctfWWXqAVz",(0x4f),6)) .. (_h1[7]("ARtGsftXzAfcqGsRGY",(0x4f),6)))end
local _cjXf=Iv3P.offset+(0x2fa-0x2f9)
if _cjXf+(0xc0-0xa3)>#Oor then return nil,((_h1[7]("fcWzfzGfqqttAGDRAb",(0xb2),2)) .. (_h1[7]("ReWzRRRGqReeecsVVR",(0xb2),2)) .. (_h1[7]("VzGAqWefGcsfVc",(0xb2),2)))end
if string.sub(Oor,_cjXf,_cjXf+(0x1ae-0x1ab))~=((_h1[7]("tttXRGRb",(0x5d),4)))then return nil,((_h1[7]("qeqqsecfAcVYsctARq",(0xf6),5)) .. (_h1[7]("ezAXVbGzAzXeqGtAsb",(0xf6),5)) .. (_h1[7]("eqAXGfVGAtVbft",(0xf6),5)))end
if(((1622*1419+5)%45)==0x9)then end
local _xZR=hfmj(Oor,_cjXf+(0x3*0x2+0x2))
if _h1[6](_h1[10][5])~=3307625452 then error(0x58f7) end
if _xZR~=Iv3P.method then return nil,((_h1[7]("XWXfRfWWzetGzA",(0x90),2)) .. (_h1[7]("sVGbXRRYXtesGt",(0x90),2)) .. (_h1[7]("GRRtXDVXfRYceb",(0x90),2)) .. (_h1[7]("VDYWfVAG",(0x90),2)))end
if _h1[6](_h1[10][6])~=310982437 then error(0x2807) end
local G4Z=hfmj(Oor,_cjXf+(0x8e-0x74))
if(((919*1872+1)%25)==0xe)then end
local bJio=hfmj(Oor,_cjXf+(0x6*0x2+0x10))
if not G4Z or not bJio then return nil,((_h1[7]("ezeqXzDWczcszz",(0xf8),1)) .. (_h1[7]("tDftszWsszWAqG",(0xf8),1)) .. (_h1[7]("qtsXzsfffcsDct",(0xf8),1)) .. (_h1[7]("RszGfYsb",(0xf8),1)))end
if(((607*2462+5)%57)==0x2)then end
local YHq=(_h1[9])({17,1,3,1,18,17,2,18,17,3,18},{(0x250-0x232)},_cjXf,G4Z,bJio)
local eU3i4=YHq+Iv3P.compSize-(0x2-0x1)
if Iv3P.compSize<(0x0-0x0)or eU3i4>#Oor then return nil,((_h1[7]("qDftcfDqbXYVbD",(0xcf),2)) .. (_h1[7]("tefVssWzRYVsqW",(0xcf),2)) .. (_h1[7]("sVfDWsVRfX",(0xcf),2)))end
local Xz5d=Iv3P.compSize>(0x8b-0x8b)and string.sub(Oor,YHq,eU3i4)or""
local _ud4
if _h1[6](_h1[10][1])~=2714391184 then error(0xb801) end
if Iv3P.method==(0x69-0x69)then
if Iv3P.uncompSize~=#Xz5d then return nil,((_h1[7]("DYtWttqRGRbWYYVsDY",(0x53),4)) .. (_h1[7]("eDffXYXDGRbzARVRbf",(0x53),4)) .. (_h1[7]("befGeVARGWAVbt",(0x53),4)))end
if _h1[6](_h1[10][2])~=1828850026 then error(0xd395) end
if#Xz5d>zYG then return nil,((_h1[7]("zsDXsztWtGRe",(0x73),6)) .. (_h1[7]("AcAAqAtsccRb",(0x73),6)) .. (_h1[7]("YAtDstzzzXRV",(0x73),6)) .. (_h1[7]("tVtDRV",(0x73),6)))end
if _h1[6](_h1[10][3])~=1593556417 then error(0x28e8) end
_ud4=Xz5d
elseif Iv3P.method==(0x2*0x2+0x4)then
if Iv3P.uncompSize>zYG then return nil,((_h1[7]("GRYqYsVqAs",(0x68),4)) .. (_h1[7]("XAGVbDYGVX",(0x68),4)) .. (_h1[7]("YAARVtAXDc",(0x68),4)) .. (_h1[7]("GqXcADVRYb",(0x68),4)) .. (_h1[7]("bs",(0x68),4)))end
if(((3838*1811+1)%88)>=0x58)then end
local _mCf,_CMs2=pcall(kWKw,Xz5d,zYG)
if not _mCf then return nil,((_h1[7]("YWRAcAetRYYDRfAYGbqsbzzYqqYWse",(0x2b),3)))..tostring(_CMs2)end
if _h1[6](_h1[10][4])~=628522546 then error(0x6cab) end
if Iv3P.uncompSize~=#_CMs2 then return nil,((_h1[7]("WRqbqefDXbzczXbAce",(0x8c),4)) .. (_h1[7]("zsXzDRDGXDDVtDbDzz",(0x8c),4)) .. (_h1[7]("zWXtActDXbccDe",(0x8c),4)))end
if _h1[6](_h1[10][5])~=3307625452 then error(0xbfb3) end
_ud4=_CMs2
else
return nil,((_h1[7]("tGqVfVcsfbRRWqVWeWqc",(0xf8),4)) .. (_h1[7]("RcfYARXtbfbsDeWeVRVA",(0xf8),4)) .. (_h1[7]("tsqssYcsfesbWsRWVszV",(0xf8),4)))..tostring(Iv3P.method)
end
if _h1[6](_h1[10][6])~=310982437 then error(0xb4bb) end
return _ud4
end
local function gwd(bE4U)
bE4U=tostring(bE4U or"")
if _h1[6](_h1[10][1])~=2714391184 then error(0xe73b) end
if string.sub(bE4U,(0x16d-0x16c),(0x377-0x374))==((_h1[7]("YWGcGV",(0x60),5)))then bE4U=string.sub(bE4U,(0x2a2-0x29e))end
return bE4U
end
local function E5SFL(_Cc7)
local _teIpe=tostring(_Cc7 or""):gsub(((_h1[7]("YYDAtDAetAcfWc",(0x34),4))),""):gsub(((_h1[7]("WR",(0x88),1))),((_h1[7]("Vs",(0x98),3))))
local fjp=_teIpe:match(((_h1[7]("DGzRttqbcfsDRsWX",(0xe4),6))))or _teIpe
if _h1[6](_h1[10][2])~=1828850026 then error(0x1590) end
if#fjp>(0x2d0-0x294)then fjp=_On8x(fjp,(0x144-0x108))..((_h1[7]("bVtDes",(0x74),3)))end
if(((4074*3841+4)%13)>=0xd)then end
return fjp
end
if(((2269*1075+6)%82)==0x1f)then end
local function _NEHgx(FrE)
if _h1[6](_h1[10][3])~=1593556417 then error(0xeffe) end
local STPV=XkS(FrE)
if#STPV>=(0xd7-0xd5)then
local _EDTD=string.sub(STPV,(0x177-0x176),(0x2a2-0x2a1))
if(_EDTD==((_h1[7]("zs",(0xd1),2)))or _EDTD==((_h1[7]("Wz",(0xbd),3))))and string.sub(STPV,-((1+0xbb)-0xbb))==_EDTD then
STPV=XkS(string.sub(STPV,(0x107-0x105),-((2+0x14c)-0x14c)))
end
end
if STPV:match(((_h1[7]("RcWVRWteXc",(0xa8),3)) .. (_h1[7]("zcGeVtWXAc",(0xa8),3)) .. (_h1[7]("AWAeYcRVVW",(0xa8),3)) .. (_h1[7]("qseYeqfezt",(0xa8),3))))then
STPV=STPV:gsub(((_h1[7]("sVzXcece",(0x30),3)) .. (_h1[7]("eVDXcete",(0x30),3)) .. (_h1[7]("DVeXcete",(0x30),3)) .. (_h1[7]("RVWXcete",(0x30),3)) .. (_h1[7]("bYVYWbte",(0x30),3))),"",(0x4d-0x4c))
if STPV:match(((_h1[7]("stcRqGDYVsXetbWt",(0x2b),3)) .. (_h1[7]("XtbRqGDYRsqetbzt",(0x2b),3)) .. (_h1[7]("ctsRqGDYVsXetbzt",(0x2b),3)) .. (_h1[7]("VzAfqGDYesGetbzt",(0x2b),3)) .. (_h1[7]("zDDYtqWXtbzt",(0x2b),3))))then
STPV=STPV:gsub(((_h1[7]("fcsXfzfXVWfbVqez",(0xb5),6)) .. (_h1[7]("RqqYfzfXGefWVqVD",(0xb5),6)) .. (_h1[7]("RXsqfzfXVWfbVqVD",(0xb5),6)) .. (_h1[7]("fRsDfzfXVRfDVqVD",(0xb5),6)) .. (_h1[7]("fXVXGqVqVD",(0xb5),6))),"",(0x13f-0x13e))
end
if _h1[6](_h1[10][4])~=628522546 then error(0x1a0d) end
STPV=STPV:gsub(((_h1[7]("YVDWtDqsztWAqztbWVsbWcqcfe",(0xdb),6))),((_h1[7]("AqcV",(0x84),3))),(0x15-0x14))
end
if(((237*667+2)%55)>=0x37)then end
return STPV
end
if _h1[6](_h1[10][5])~=3307625452 then error(0xa6fc) end
local function s9Y(_rZ3n)
if _h1[6](_h1[10][6])~=310982437 then error(0x28ac) end
local _izI=tostring(_rZ3n or""):gsub(((_h1[7]("Wc",(0x47),5))),((_h1[7]("RG",(0x61),2)))):lower()
return string.sub(_izI,-(0x30-0x2d))==((_h1[7]("YYADXV",(0x6c),6)))or string.sub(_izI,-(0x3*0x3+0x0))==((_h1[7]("WGRqVYVYGVXtefbbbz",(0xdc),1)))
end
if _h1[6](_h1[10][1])~=2714391184 then error(0x6523) end
local function _AuFsN(QrI)
if(((2791*1543+1)%27)>=0x1b)then end
local _afe=tostring(QrI or""):gsub(((_h1[7]("DD",(0x4f),1))),((_h1[7]("fb",(0x4d),2)))):lower()
return string.sub(_afe,-((4+0x27c)-0x27c))==((_h1[7]("fVGRGXqA",(0xd7),6)))
end
local function j6u(A86fd)
local KTr,wCf=Y92(A86fd)
if _h1[6](_h1[10][2])~=1828850026 then error(0x8598) end
if not KTr then return nil,wCf end
local _cj3H={}
if _h1[6](_h1[10][3])~=1593556417 then error(0x3838) end
for _zVgZX,pIFjb in ipairs(KTr)do
local YQXQp=pIFjb.name:gsub(((_h1[7]("tb",(0x80),2))),((_h1[7]("Af",(0xea),3))))
if(((860*3750+3)%11)>=0xb)then end
local jx2=YQXQp:lower()
if(((3750*624+6)%57)>=0x39)then end
local _kwo=(string.sub(jx2,-(0x1a-0x19))==((_h1[7]("Gs",(0xa1),6))))
or jx2:find(((_h1[7]("bctqtGtYtectWRWtWe",(0x1c),6))),((1+0xa1)-0xa1),((1<2)))~=nil
or jx2:find(((_h1[7]("XVXDVW",(0xe4),4))),(0x11-0x10),(((0x1+0x0)==0x1)))~=nil
or jx2:sub((0x27-0x26),(0x1e1-0x1df))==((_h1[7]("qRtA",(0x7),6)))
if not _kwo then
if s9Y(YQXQp)then
_cj3H[#_cj3H+(0x8-0x7)]=pIFjb
elseif _AuFsN(YQXQp)then
_cj3H[#_cj3H+(0x1eb-0x1ea)]=pIFjb
end
end
end
if _h1[6](_h1[10][4])~=628522546 then error(0x116c) end
if#_cj3H==(0xd0-0xd0)then
return nil,((_h1[7]("cRYVsbRDGqzctqWWDWAVDAVYzeqtDfWsDs",(0xaf),3)) .. (_h1[7]("RqzscWRqectqcXVDzzftzfVRcefebDsc",(0xaf),3)))
end
table.sort(_cj3H,function(_Ojqh,HXVl)
return _Ojqh.name:lower()<HXVl.name:lower()
end)
local _kTQ,SbWq,FACxW,gLaRP,ACk={},((0+0x315)-0x315),(0xaf-0xaf),{},nil
if(((364*183+6)%82)==0x48)then end
for qUAa9,_b9nh in ipairs(_cj3H)do
if _b9nh.uncompSize>tafY then
gLaRP[#gLaRP+(0x21-0x20)]=_b9nh.name..((_h1[7]("zWzYYWWGzfAsXq",(0x24),2)))
else
local _vSuDj,SvMR=sDzKF(A86fd,_b9nh,tafY)
if not _vSuDj then
gLaRP[#gLaRP+(0x1e-0x1d)]=_b9nh.name..((_h1[7]("zcDYefqz",(0xd0),1)) .. (_h1[7]("bfVeVAtA",(0xd0),1)) .. (_h1[7]("GReqAzqD",(0xd0),1)) .. (_h1[7]("GfDeXqRt",(0xd0),1)))..tostring(SvMR)
else
if(((1958*3316+6)%25)>=0x19)then end
local A1j=gwd(_vSuDj)
if(((1615*2506+1)%91)==0x22)then end
if A1j:find(((_h1[7]("RD",(0x83),1))),(0x25d-0x25c),((1<2)))then
gLaRP[#gLaRP+(0x353-0x352)]=_b9nh.name..((_h1[7]("VqGeqRfsVXXVqRcGAGXWYXfXtG",(0xe5),3)))
elseif XkS(A1j)~=""then
local _fZh=A1j
if#_cj3H>(0x1a0-0x19f)then
_fZh=((_h1[7]("WsWzWWcY",(0xf3),5))).._b9nh.name:gsub(((_h1[7]("YG",(0x6e),1))),((_h1[7]("zq",(0x9),3))))..((_h1[7]("sbRt",(0x62),4)))..A1j
end
if _h1[6](_h1[10][5])~=3307625452 then error(0xfaaf) end
local rJ9=(_h1[9])({17,1,17,2,7},{},_hA8v,SbWq)
if(((69*21+6)%13)==0x9)then end
if rJ9<=((0+0x93)-0x93)then break end
if(((130*329+4)%22)>=0x16)then end
if#_fZh>rJ9 then
_fZh=_On8x(_fZh,rJ9)
gLaRP[#gLaRP+((1+0x2fc)-0x2fc)]=((_h1[7]("RAfqtbAGXDbYbW",(0xdb),2)) .. (_h1[7]("zAfWqcczsRRGWG",(0xdb),2)) .. (_h1[7]("WbtsfsqbczfbfV",(0xdb),2)) .. (_h1[7]("qRRqtXsAGfWzRX",(0xdb),2)))
end
if(((3693*2758+5)%65)>=0x41)then end
if _fZh~=""then
_kTQ[#_kTQ+(0x5-0x4)]=_fZh
if(((2815*990+1)%61)==0x17)then end
SbWq=(_h1[9])({17,1,17,2,11,18},{},SbWq,_fZh)
if(((2049*2625+1)%24)==0x12)then end
FACxW=(_h1[9])({17,1,3,1,18},{(0xfb-0xfa)},FACxW)
if _h1[6](_h1[10][6])~=310982437 then error(0xe536) end
if not ACk then ACk=_b9nh.name end
end
if SbWq>=_hA8v then break end
end
end
end
end
if FACxW==(0x0-0x0)then
local Q7D=((_h1[7]("tDfAcXqfVesAfGXsRqRGYWtWqbqARG",(0xe9),6)) .. (_h1[7]("XzDYzDYVYqqtRzXRRAfzbDeAeXAYXY",(0xe9),6)) .. (_h1[7]("sXsVVVqcqbXqDGssRcRfcecsWY",(0xe9),6)))
if#gLaRP>(0x0-0x0)then Q7D=Q7D..((_h1[7]("RAscXc",(0xb3),3)))..table.concat(gLaRP,((_h1[7]("GGXcAA",(0xf8),6))))..((_h1[7]("bVVDeV",(0x6b),5)))end
return nil,Q7D
end
local vtH
if FACxW==(0x22-0x21)then
vtH=ACk or((_h1[7]("GqVcGG",(0x16),2)))
else
vtH=tostring(FACxW)..((_h1[7]("fqXsARDVbctfcXYWztzX",(0x90),4)))
end
return{
content=table.concat(_kTQ,((_h1[7]("ADzf",(0x58),3)))),
name=vtH,
used=FACxW,
note=(_h1[9])({17,1,11,3,1,1},{(0x0-0x0)},gLaRP)and table.concat(gLaRP,((_h1[7]("zzXzbW",(0xc2),3))))or"",
}
end
local function jHMb(nBX35,_p219)
if _h1[6](_h1[10][1])~=2714391184 then error(0xed19) end
local _bYYG=string.sub(_p219,(0x28-0x27),(0x4*0x1+0x0))
if _h1[6](_h1[10][2])~=1828850026 then error(0x4818) end
if _bYYG==((_h1[7]("DVztscRz",(0xe7),6)))or _bYYG==((_h1[7]("GfGDYAAb",(0x5b),6)))or _bYYG==((_h1[7]("YAbzGDGY",(0xb7),5)))then
return((_h1[7]("cbWeWz",(0x4e),2)))
end
local EsPl=tostring(nBX35 or""):gsub(((_h1[7]("qqefARYRWzDcXs",(0xff),3))),"")
local _oNKXD=EsPl:match(((_h1[7]("sYsYbYDeeGYYGeRYfYtY",(0xb0),3))))
if(((3744*2367+3)%49)>=0x31)then end
_oNKXD=_oNKXD and _oNKXD:lower()or""
if(((3682*3635+2)%58)==0x1f)then end
if _oNKXD==((_h1[7]("qGqeRq",(0xd),6)))then return((_h1[7]("zWzstD",(0x52),6)))end
if _oNKXD==((_h1[7]("AAADDG",(0x5e),4)))then return((_h1[7]("ttczWD",(0x8d),1)))end
if(((77*2288+6)%67)>=0x43)then end
if _oNKXD==""or _oNKXD==((_h1[7]("WtcD",(0x5c),2)))or _oNKXD==((_h1[7]("XtfXWfWzVYbfGWVb",(0xb5),3)))then return((_h1[7]("VWVs",(0xf4),1)))end
return nil,((_h1[7]("zDRGqAzfqefqWAsVsWAD",(0x89),5)) .. (_h1[7]("bqGeGzzcsAseDReteeXX",(0x89),5)) .. (_h1[7]("beztRbffDADsecXbeccz",(0x89),5)) .. (_h1[7]("sRRDztsbqYWAstsGDcAt",(0x89),5))).._oNKXD..((_h1[7]("szqAXb",(0xbd),3)))
end
if(((740*1309+2)%19)==0x5)then end
local function _W1H(M4rig)
local Uk4lZ=tostring(M4rig):match(((_h1[7]("ebefezeseAXzAVDWzWzG",(0x6),4))))~=nil
if(((1835*3211+2)%68)>=0x44)then end
if Uk4lZ then
local K5Wl,Lyrx=qXwy({
Url=M4rig,
Method=((_h1[7]("btDVec",(0x29),3))),
Headers={
[((_h1[7]("DRDVDVzqAfYbcecRWYcG",(0x24),6)))]=((_h1[7]("AbDsDVzcAtDWAY",(0xb2),2))),
[((_h1[7]("VsezXcXXbcAX",(0xcc),2)))]=((_h1[7]("RfRVfs",(0x59),2))),
},
})
if not K5Wl then return nil,((_h1[7]("eGAGXXWYbccsYResqDAGGADVctWzVW",(0x22),3)))..tostring(Lyrx)end
if(((249*1400+1)%48)==0x1e)then end
local _kYL=tonumber(K5Wl.StatusCode)or(0x0-0x0)
if _kYL<((200+0x18b)-0x18b)or _kYL>=(0xb*0x2+0x116)then
return nil,((_h1[7]("XWYYGRecse",(0xeb),3)) .. (_h1[7]("ARqGfqffbD",(0xeb),3)) .. (_h1[7]("btVGbzfWsD",(0xeb),3)) .. (_h1[7]("ResRfXRbVz",(0xeb),3)))..tostring(_kYL)
end
local _Ec67Y=K5Wl.Body
if type(_Ec67Y)~=((_h1[7]("ftGtGsVfecee",(0xc0),6)))or#_Ec67Y==(0xf6-0xf6)then return nil,((_h1[7]("bYWWtqtYstDYWWRG",(0x73),6)) .. (_h1[7]("ceYWYYqsAYzbRcWq",(0x73),6)) .. (_h1[7]("DDDfWAtectsRWqWc",(0x73),6)))end
if(((1238*1159+3)%16)==0x8)then end
if#_Ec67Y>HTt then return nil,((_h1[7]("GcDVYsGbcqbG",(0x59),3)) .. (_h1[7]("VWzGbsGbXRcG",(0x59),3)) .. (_h1[7]("qtbVYsfbGRsG",(0x59),3)) .. (_h1[7]("bestVVDYYqWG",(0x59),3)) .. (_h1[7]("ftGVRsYzVVeq",(0x59),3)))end
if(((2075*1407+6)%12)==0x7)then end
return _Ec67Y,(((2-1)==0x1))
end
local CUOio=readfile or hQvDd(((_h1[7]("eceRYfbYDeARAAtz",(0x22),1))))
if(((3741*3743+3)%64)==0x1)then end
if not CUOio then return nil,((_h1[7]("ADstAtAVcDXs",(0x24),3)) .. (_h1[7]("WYRzzttVcAGs",(0x24),3)) .. (_h1[7]("ftRbRYzXfAXs",(0x24),3)) .. (_h1[7]("ftGYDVDsDtbY",(0x24),3)))end
if(((814*1602+3)%60)==0x16)then end
local glFpl=isfolder or hQvDd(((_h1[7]("RbGXGYXtXYezYcYG",(0xed),1))))
if _h1[6](_h1[10][3])~=1593556417 then error(0x8349) end
local FsXk=qrbOn
local PIQZg=FsXk:gsub(((_h1[7]("ARDe",(0x2c),6))),"")
local Q0CPZ=PIQZg
if string.sub(Q0CPZ,(0x1f-0x1e),(0x4*0x5+0x0))==((_h1[7]("sRVWRqRVfRRbfRfGGzbX",(0xfe),2)) .. (_h1[7]("GbVcVeRbfcReGqGzfAGY",(0xfe),2)))then
Q0CPZ=((_h1[7]("DteGXbXRXWXYeGAR",(0x8f),5)))..string.sub(Q0CPZ,(0x3*0x2+0xf))
end
local function nyFaM(_Q6y,_uDx)
if _h1[6](_h1[10][4])~=628522546 then error(0xd860) end
if string.sub(_Q6y,(0x28-0x27),#_uDx+(0x215-0x214))==_uDx..((_h1[7]("fs",(0xd1),5)))then
return string.sub(_Q6y,#_uDx+((2+0x1b4)-0x1b4))
end
return nil
end
local _NMFgh=tostring(M4rig):gsub(((_h1[7]("bbezsRqq",(0x60),1))),"")
local _rpAd={}
local Vsn={}
local function _eeW(Z3Rx)
if _h1[6](_h1[10][5])~=3307625452 then error(0x7152) end
if Z3Rx and Z3Rx~=""and not Vsn[Z3Rx]then
Vsn[Z3Rx]=((not(0x1==0x0)))
if(((1315*3975+6)%66)==0x35)then end
_rpAd[#_rpAd+(0xc3-0xc2)]=Z3Rx
end
end
if _h1[6](_h1[10][6])~=310982437 then error(0x94ff) end
local lxKu=nyFaM(_NMFgh,PIQZg)
local Qnao=nyFaM(_NMFgh,Q0CPZ)
if lxKu then
_eeW(FsXk..lxKu)
_eeW(((_h1[7]("GYceDXGe",(0xe0),3)))..lxKu)
if(((475*2909+6)%84)==0x18)then end
_eeW(lxKu)
_eeW(Q0CPZ..((_h1[7]("XR",(0x70),6)))..lxKu)
elseif Qnao then
_eeW(FsXk..Qnao)
_eeW(Q0CPZ..((_h1[7]("zD",(0xba),2)))..Qnao)
if(((676*1685+2)%75)==0xb)then end
_eeW(((_h1[7]("RVfXfsec",(0xbe),4)))..Qnao)
if(((1656*256+3)%59)==0x1c)then end
_eeW(Qnao)
elseif string.sub(_NMFgh,(0x14-0x13),(0xf9-0xf8))==((_h1[7]("WW",(0xd6),1)))then
_eeW(_NMFgh)
if _h1[6](_h1[10][1])~=2714391184 then error(0x622a) end
if string.sub(_NMFgh,(0xf9-0xf8),(0xc0-0xb8))==((_h1[7]("WGzezWtXczcRtARV",(0x60),2)))then
_eeW(((_h1[7]("DqDAzzzGsW",(0x76),2)) .. (_h1[7]("ztWAzDtqct",(0x76),2)) .. (_h1[7]("DczbzGzRts",(0x76),2)) .. (_h1[7]("WfWYqstftY",(0x76),2)))..string.sub(_NMFgh,(0x2*0x2+0x5)))
elseif string.sub(_NMFgh,((1+0x2e4)-0x2e4),(0x5*0x4+0x0))==((_h1[7]("VtRqeWeAXtbXYtYDAfeb",(0x7a),6)) .. (_h1[7]("sXRsRYeXXsbYbWYfAVAe",(0x7a),6)))then
_eeW(((_h1[7]("tYWfYqRWbtWDbbGD",(0x82),3)))..string.sub(_NMFgh,(0x18d-0x178)))
end
else
if _h1[6](_h1[10][2])~=1828850026 then error(0xba71) end
_eeW(FsXk.._NMFgh)
_eeW(((_h1[7]("XGAVAfDY",(0x53),6))).._NMFgh)
if(((3454*1091+6)%70)>=0x46)then end
_eeW(_NMFgh)
_eeW(Q0CPZ..((_h1[7]("tX",(0xb),6))).._NMFgh)
end
local qoOu,Y1U9,fLa=((_h1[7]("YDARXqzetRbGtWczYDcWWGDs",(0x1d),2))),((not(0x0==0x0))),(((0x1-0x1)==0x2))
if(((1020*2500+1)%48)>=0x30)then end
for AjC,nbWjj in ipairs(_rpAd)do
local zYGf=(((0x1-0x1)==0x2))
if glFpl then
local wS8l,ctyY=pcall(glFpl,nbWjj)
zYGf=wS8l and ctyY==(((0x1+0x0)==0x1))
end
if zYGf then
fLa=(((0x1+0x0)==0x1))
else
local KyGY,_Hpm=pcall(CUOio,nbWjj)
if KyGY and type(_Hpm)==((_h1[7]("zfzstbzczRzc",(0x44),5)))and#_Hpm>((0+0x26b)-0x26b)then
if#_Hpm>HTt then return nil,((_h1[7]("XVzAccbeDGzcYszWqzAf",(0x9b),4)) .. (_h1[7]("DXDYXeDccXYqzsWGYAWW",(0x9b),4)) .. (_h1[7]("zDGqfGfbVWRXfXYWzXqW",(0x9b),4)))end
if(((1557*2527+1)%61)==0x19)then end
return _Hpm,((not(0x0==0x0)))
end
if KyGY then
qoOu,Y1U9=((_h1[7]("YfGGXVbbVe",(0x76),2)) .. (_h1[7]("fDXYAbVRAb",(0x76),2)) .. (_h1[7]("AtAfGDDfAG",(0x76),2)) .. (_h1[7]("eAGVXXbYVY",(0x76),2)) .. (_h1[7]("XWbXVqbG",(0x76),2))),((1<2))
else
qoOu,Y1U9=tostring(_Hpm),((2<1))
end
end
end
if fLa then return nil,((_h1[7]("cffYcbqAzWctRfAcAzXADRDRYRGcezAWqWfAzYfffbsXtzzDfczbAqVVAqYeezet",(0x23),1)) .. (_h1[7]("RYcscDcbXXezAbtzGqYebbRAqfsARYcbtVfefWDGAsbqYGYqXfRbAXDfGfAYDD",(0x23),1)))end
if(((650*1210+3)%41)==0xd)then end
if Y1U9 then return nil,((_h1[7]("GDGzWefGefstefXsRRVfeefG",(0x98),2)) .. (_h1[7]("sVftWeRAffscGqVRRRbYYWfX",(0x98),2)))end
return nil,((_h1[7]("qGeWDtRYRefVVsVsActAWb",(0x4d),3)) .. (_h1[7]("AAfsGtRVXAfeDzYzscWXYX",(0x4d),3)) .. (_h1[7]("tVWRXqWbcbRDXftzsRWDbV",(0x4d),3)))..FsXk..((_h1[7]("GeYRAVGVbzDX",(0xfa),3)))..tostring(qoOu)
end
if _h1[6](_h1[10][3])~=1593556417 then error(0xb25e) end
local function hj87(majnQ)
if _h1[6](_h1[10][4])~=628522546 then error(0x18ff) end
majnQ=_NEHgx(majnQ)
if _h1[6](_h1[10][5])~=3307625452 then error(0xdcbe) end
if majnQ==""then return nil,((_h1[7]("cYtftbfXtqzb",(0x2d),1)) .. (_h1[7]("cztVzzfXtftY",(0x2d),1)) .. (_h1[7]("cbcXtsfGtDct",(0x2d),1)) .. (_h1[7]("cWWzWYfRcRcX",(0x2d),1)) .. (_h1[7]("czzRcD",(0x2d),1)))end
local xOj6r,cfcHl=_W1H(majnQ)
if(((133*2491+4)%58)==0x26)then end
if not xOj6r then return nil,cfcHl end
if(((2841*1657+1)%29)>=0x1d)then end
local _sOOD,eWFW3=jHMb(majnQ,xOj6r)
if _h1[6](_h1[10][6])~=310982437 then error(0x4ac1) end
if not _sOOD then return nil,eWFW3 end
if _h1[6](_h1[10][1])~=2714391184 then error(0xd969) end
local ouP,YLr,tsCE
if _h1[6](_h1[10][2])~=1828850026 then error(0xb707) end
if _sOOD==((_h1[7]("VfVVXW",(0xbe),6)))then
local _L5q,_ps1=j6u(xOj6r)
if _h1[6](_h1[10][3])~=1593556417 then error(0xcc99) end
if not _L5q then return nil,_ps1 end
ouP,YLr,tsCE=_L5q.content,_L5q.name,_L5q.note
if _L5q.used>(0x20c-0x20b)then YLr=tostring(_L5q.used)..((_h1[7]("WWcbzfYc",(0x6),2)) .. (_h1[7]("DfsYsszb",(0x6),2)) .. (_h1[7]("qfDAWDsR",(0x6),2)) .. (_h1[7]("cfcVzfRX",(0x6),2)))end
else
ouP=gwd(xOj6r)
if _h1[6](_h1[10][4])~=628522546 then error(0xf544) end
YLr=E5SFL(majnQ)
if(((1517*1229+5)%57)==0x11)then end
if cfcHl then
local rN6B=ouP:sub((0x67-0x66),(0x1b5-0x89)):lower()
if _h1[6](_h1[10][5])~=3307625452 then error(0xbf58) end
if rN6B:match(((_h1[7]("AeVqYYGtVqGq",(0x24),5)) .. (_h1[7]("YzYAbYYDYtYs",(0x24),5)) .. (_h1[7]("YtVtbRYDbsbV",(0x24),5))))or rN6B:match(((_h1[7]("XDbVYVYRXWeeDbXfDV",(0x5c),6))))then
return nil,((_h1[7]("szqtDXqXsstcReqRcqRAGbWXReVbqY",(0xc2),2)) .. (_h1[7]("qfcWDAsYWqzGqVRqcWGcsYWefVVfsz",(0xc2),2)) .. (_h1[7]("XqRfRefsbcYfbDAseGeRAbztfVVfsz",(0xc2),2)) .. (_h1[7]("tXqfDbWcqtzDfcqVtYGbGqWXGVetst",(0xc2),2)) .. (_h1[7]("tYqDzzWbsbtfAsVsXceGztGzVXqD",(0xc2),2)))
end
end
end
if _h1[6](_h1[10][6])~=310982437 then error(0xc14e) end
if ouP:find(((_h1[7]("Ac",(0xd),5))),(0x6c-0x6b),((0x0==0x0)))then return nil,((_h1[7]("tcqfccWzRczAcRfD",(0x5e),6)) .. (_h1[7]("qzAezcsXcYtDfRcR",(0x5e),6)) .. (_h1[7]("tWttstDezqRbWbWs",(0x5e),6)))end
ouP=XkS(ouP)
if ouP==""then return nil,((_h1[7]("tWstqecsGz",(0xf7),4)) .. (_h1[7]("RstXfYsecG",(0xf7),4)) .. (_h1[7]("RtfbczGqGe",(0xf7),4)) .. (_h1[7]("tRscqbcRsf",(0xf7),4)) .. (_h1[7]("qttVsbsz",(0xf7),4)))end
local _d53=((not(0x0==0x0)))
if(((1205*2993+2)%44)==0x2a)then end
if#ouP>kfTId then
ouP=_On8x(ouP,kfTId)
_d53=(((2-1)==0x1))
end
if(((1933*3517+5)%95)==0x2d)then end
return{
content=ouP,
name=YLr or((_h1[7]("XebsDbXRbtDzeDYfbV",(0xd0),5))),
format=_sOOD,
truncated=_d53,
note=tsCE or"",
}
end
if(((109*3783+2)%75)>=0x4b)then end
local function _tzG0X(oB7uP)
local LfyNy={}
local _OCUYJ=(0x201-0x200)
if(((3953*2964+6)%50)==0xd)then end
local PGmeL=(_h1[9])({17,1,11},{},oB7uP)
if(((2267*3923+4)%54)==0x19)then end
while _OCUYJ<=PGmeL do
local _nSiHI,lZqA=string.find(oB7uP,((_h1[7]("eRYVbb",(0x2c),1))),_OCUYJ,((0x0==0x0)))
if _h1[6](_h1[10][1])~=2714391184 then error(0x88b6) end
if not _nSiHI then
LfyNy[#LfyNy+(0x309-0x308)]={kind=((_h1[7]("zGzetect",(0x76),1))),value=string.sub(oB7uP,_OCUYJ)}
break
end
if(((843*3480+5)%13)==0xb)then end
if _nSiHI>_OCUYJ then
LfyNy[#LfyNy+(0x25c-0x25b)]={kind=((_h1[7]("VGRzXVXz",(0x8),3))),value=string.sub(oB7uP,_OCUYJ,_nSiHI-(0x17e-0x17d))}
end
local w06h=string.find(oB7uP,((_h1[7]("RV",(0x36),3))),lZqA,(((2-1)==0x1)))
local _Ju3,vhm
if _h1[6](_h1[10][2])~=1828850026 then error(0x11b5) end
if w06h then
_Ju3=string.sub(oB7uP,lZqA+(0x1a-0x19),w06h-(0x62-0x61))
if(((706*3694+1)%16)==0x1)then end
vhm=(_h1[9])({17,1,3,1,18},{((1+0x104)-0x104)},w06h)
else
_Ju3=string.sub(oB7uP,lZqA+(0x2c3-0x2c2))
vhm=(_h1[9])({17,1,3,1,18},{((1+0x24)-0x24)},PGmeL)
end
local _KMIAM,XtEM=string.find(oB7uP,((_h1[7]("fefDGq",(0xd6),4))),vhm,(((2-1)==0x1)))
if(((960*3677+2)%80)>=0x50)then end
if not _KMIAM then
LfyNy[#LfyNy+(0x149-0x148)]={kind=((_h1[7]("GRfDGDVW",(0xe5),4))),lang=XkS(_Ju3),value=string.sub(oB7uP,vhm)}
if _h1[6](_h1[10][3])~=1593556417 then error(0x4c57) end
break
end
LfyNy[#LfyNy+(0x185-0x184)]={kind=((_h1[7]("fXfefRRe",(0x72),5))),lang=XkS(_Ju3),value=string.sub(oB7uP,vhm,_KMIAM-(0xf5-0xf4))}
if(((89*354+2)%57)>=0x39)then end
_OCUYJ=(_h1[9])({17,1,3,1,18},{((1+0x18d)-0x18d)},XtEM)
end
return LfyNy
end
local _wu4
local _yXIB
if(((1236*2060+6)%19)==0xc)then end
local kKsM={
bg=Color3.fromHex(((_h1[7]("qcqfszsVffReRR",(0xb4),6)))),
panel=Color3.fromHex(((_h1[7]("sWqeqXsqscsAqD",(0x72),4)))),
panel2=Color3.fromHex(((_h1[7]("AWAbDqDbeWDbbs",(0x8),3)))),
surface=Color3.fromHex(((_h1[7]("XWefXfXVbsbXbR",(0x54),6)))),
surface2=Color3.fromHex(((_h1[7]("fXGVVcVfGAeRXX",(0x1a),2)))),
border=Color3.fromHex(((_h1[7]("VfebXRXeXWbVYD",(0xf6),2)))),
borderSoft=Color3.fromHex(((_h1[7]("tGRcRszGcWWRWG",(0xf5),3)))),
accent=Color3.fromHex(((_h1[7]("sfsWtVfszqfsRz",(0x7e),1)))),
accent2=Color3.fromHex(((_h1[7]("sbtYWVADRGtAGb",(0x41),3)))),
accent3=Color3.fromHex(((_h1[7]("DqGXGqDWVfYzbD",(0x1b),1)))),
text=Color3.fromHex(((_h1[7]("zztRzYcGtbWecz",(0xfa),6)))),
muted=Color3.fromHex(((_h1[7]("qXsYsXRRRDtGRq",(0x4a),5)))),
dim=Color3.fromHex(((_h1[7]("XDebYWesefXeXD",(0xb0),5)))),
success=Color3.fromHex(((_h1[7]("DcfzetXWAYXGbD",(0x2),3)))),
danger=Color3.fromHex(((_h1[7]("cRWsWGqfstRGqA",(0xcc),6)))),
userBubble=Color3.fromHex(((_h1[7]("AbqbRbYbGXRbzY",(0xc0),3)))),
aiBubble=Color3.fromHex(((_h1[7]("ezefVAXRXfbqYV",(0xfc),2)))),
codeBg=Color3.fromHex(((_h1[7]("XXesYzXDbVXGXs",(0xb2),5)))),
white=Color3.fromHex(((_h1[7]("VtAWYAbYWGWfcc",(0x40),1)))),
}
if(((2137*257+6)%87)==0x45)then end
_b5v()
do
local JDGT=kKsM
local nSTn=game:GetService(((_h1[7]("VcfVGbGq",(0xe3),4)) .. (_h1[7]("VAfAGtGt",(0xe3),4)) .. (_h1[7]("fWVVGbGq",(0xe3),4)) .. (_h1[7]("ftGWGAVt",(0xe3),4))))
if(((3654*2879+6)%30)==0x1)then end
local function A89(jfV,bdQc)
local _cyXSv=Instance.new(((_h1[7]("DfzXzVzbtRqVqeqs",(0x5e),2))))
if(((1943*2877+3)%97)==0x39)then end
_cyXSv.CornerRadius=UDim.new((0x1f8-0x1f8),bdQc or((8+0x12)-0x12))
_cyXSv.Parent=jfV
return _cyXSv
end
if _h1[6](_h1[10][4])~=628522546 then error(0x4fef) end
local function OMQc(comrH,_wQ0h2,_LzKaY,_bOH)
local _pt8=Instance.new(((_h1[7]("zVtzzscfccccctcc",(0xd0),5))))
_pt8.Color=_wQ0h2 or JDGT.border
_pt8.Thickness=_bOH or(0x1d-0x1c)
if(((3243*2455+1)%88)==0x19)then end
_pt8.Transparency=_LzKaY or(0x7a-0x7a)
_pt8.Parent=comrH
if(((325*1152+1)%35)>=0x23)then end
return _pt8
end
local function AND(_YxYcN,l2r,_b2n,_mnd,AEF,bQEX)
local h3IK=Instance.new(((_h1[7]("YstfbGfeXbXYzzfcDstq",(0xae),3))))
if(((908*355+5)%60)>=0x3c)then end
h3IK.AutoButtonColor=((2<1))
h3IK.BorderSizePixel=(0x18e-0x18e)
h3IK.BackgroundColor3=_mnd or JDGT.panel2
if(((2959*674+1)%50)==0x12)then end
h3IK.Text=l2r
h3IK.TextColor3=AEF or JDGT.text
h3IK.Font=Enum.Font.GothamBold
if _h1[6](_h1[10][5])~=3307625452 then error(0xc691) end
h3IK.TextSize=(0x168-0x15c)
h3IK.Size=_b2n
if(((3462*3493+2)%61)==0x34)then end
h3IK.Parent=_YxYcN
if(((3603*3526+4)%69)>=0x45)then end
A89(h3IK,(0x80-0x78))
if _h1[6](_h1[10][6])~=310982437 then error(0x47dc) end
if bQEX then
h3IK.MouseButton1Click:Connect(bQEX)
end
if _h1[6](_h1[10][1])~=2714391184 then error(0xede9) end
return h3IK
end
if(((254*3205+4)%70)>=0x46)then end
local _AwF,_luW=pcall(function()
local Qh1A=Instance.new(((_h1[7]("RYscsRfcRDVWXfVRXD",(0xb4),1))))
Qh1A.Name=((_h1[7]("bYsRYVecfqRDbz",(0xaa),3)))
Qh1A.ResetOnSpawn=((not(0x0==0x0)))
Qh1A.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
Qh1A.DisplayOrder=(0x3567bd-0x33e11e)
Qh1A.IgnoreGuiInset=((0x0==0x0))
local _TzL=pcall(function()Qh1A.Parent=g3YDw end)
if not _TzL or not Qh1A.Parent then
local _XIt=_XGMbD.LocalPlayer
if _XIt then
local U13x=_XIt:FindFirstChildOfClass(((_h1[7]("zDcqDDWWcDqbWYstWA",(0x9),6))))
if not U13x then
local _vFI,xUc7M=pcall(function()return _XIt:WaitForChild(((_h1[7]("bAXfbfXqbYbsDsbbYY",(0x1a),4))),(0x32-0x2d))end)
if _vFI then U13x=xUc7M end
end
if U13x then pcall(function()Qh1A.Parent=U13x end)end
end
end
if not Qh1A.Parent then error(((_h1[7]("WtGsGtqzfGVXqDeA",(0x13),4)) .. (_h1[7]("VsWqRqRVzXYYYcbG",(0x13),4)) .. (_h1[7]("XcXfXWYDXRbf",(0x13),4))))end
return Qh1A
end)
if(((3676*1334+2)%51)==0x13)then end
if not(_AwF and _luW)then
warn(((_h1[7]("DDcVbDVARGfsGfGtGR",(0x17),2)) .. (_h1[7]("bqVzRARVfAebWXtDDe",(0x17),2)) .. (_h1[7]("bqtecXYVWecsAAWYsV",(0x17),2)) .. (_h1[7]("VfGqcztGAXcVWY",(0x17),2)))..tostring(_luW))
_yXIB={Tabs={}}
if _h1[6](_h1[10][2])~=1828850026 then error(0xb178) end
_wu4={Notify=function()end}
if(((701*3037+6)%97)==0x9)then end
return
end
if _h1[6](_h1[10][3])~=1593556417 then error(0xed36) end
_yXIB={Tabs={}}
local _kMv=Vector2.new((0xc300-0xbe00),(0x423-0x153))
pcall(function()
local o7JzP=workspace.CurrentCamera
if o7JzP and o7JzP.ViewportSize and o7JzP.ViewportSize.X>(0x253-0x253)and o7JzP.ViewportSize.Y>((0+0x1d)-0x1d)then
_kMv=o7JzP.ViewportSize
end
end)
if _h1[6](_h1[10][4])~=628522546 then error(0x9980) end
local NTs=math.min(math.max((0x2a1-0x14d),tonumber(_wNDU.uiW)or((660+0x115)-0x115)),math.max((0x1b*0xc+0x10),_kMv.X-(0xb0-0xa0)))
local l8SU=math.min(math.max((0x2800-0x26c0),tonumber(_wNDU.uiH)or(0x23c-0x20)),math.max(((320+0x30a)-0x30a),_kMv.Y-(0x230-0x220)))
if(((1702*1351+1)%21)==0xc)then end
local pLu=Instance.new(((_h1[7]("ebXYXeYqXt",(0x8c),6))))
if _h1[6](_h1[10][5])~=3307625452 then error(0x7cb7) end
pLu.Name=((_h1[7]("WYWqWAcfsVsA",(0x88),1)))
pLu.Size=UDim2.fromOffset(NTs,l8SU)
pLu.Position=UDim2.fromOffset(math.floor((_kMv.X-NTs)/(0x2*0x1+0x0)),math.floor((_kMv.Y-l8SU)/(0x2*0x1+0x0)))
if(((2599*2097+4)%89)>=0x59)then end
pLu.BackgroundColor3=JDGT.bg
pLu.BackgroundTransparency=math.clamp(tonumber(_wNDU.panelTransparency)or(0.1+0x0),((0+0x195)-0x195),(0.9*1.0))
pLu.BorderSizePixel=(0x15c-0x15c)
pLu.Active=(((0x1+0x0)==0x1))
pLu.ClipsDescendants=(((2-1)==0x1))
if _h1[6](_h1[10][6])~=310982437 then error(0x1a47) end
pLu.Parent=_luW
A89(pLu,(0x16a-0x160))
OMQc(pLu,JDGT.border,(0.15*1.0))
local BWspw=Instance.new(((_h1[7]("AcYWDDDRDY",(0x2c),5))))
BWspw.Name=((_h1[7]("qGfzRcfDfsqDRXfs",(0x70),5)))
BWspw.Size=UDim2.new(((1+0x2c6)-0x2c6),(0x0-0x0),(0x0-0x0),(0x9*0x2+0x1c))
BWspw.BackgroundColor3=JDGT.panel
BWspw.BackgroundTransparency=(0.05*1.0)
BWspw.BorderSizePixel=((0+0x42)-0x42)
if _h1[6](_h1[10][1])~=2714391184 then error(0xf2ce) end
BWspw.Active=((1<2))
BWspw.Parent=pLu
if _h1[6](_h1[10][2])~=1828850026 then error(0xb7b4) end
local l6w=Instance.new(((_h1[7]("XqVYGYGqGW",(0x5),5))))
if(((1312*2262+2)%46)==0x2)then end
l6w.Position=UDim2.new((0xcf-0xcf),(0x12b-0x12b),(0x1dd-0x1dd),(0x21c-0x1ef))
l6w.Size=UDim2.new((0x2b-0x2a),(0x1c0-0x1c0),((0+0x1ea)-0x1ea),(0x28-0x27))
if(((1578*1940+5)%86)>=0x56)then end
l6w.BackgroundColor3=JDGT.borderSoft
l6w.BorderSizePixel=(0x25a-0x25a)
if(((522*3245+1)%58)==0x1f)then end
l6w.Parent=pLu
local cgQpY=Instance.new(((_h1[7]("fAGsRGGAXz",(0x2b),3))))
if(((3966*2612+4)%85)==0x3d)then end
cgQpY.Size=UDim2.fromOffset(((3+0x1a8)-0x1a8),(0x8*0x2+0x2))
if _h1[6](_h1[10][3])~=1593556417 then error(0x9ba7) end
cgQpY.Position=UDim2.fromOffset((0x230-0x222),(0x1c-0xe))
cgQpY.BackgroundColor3=JDGT.accent
if(((1127*2832+1)%52)==0x31)then end
cgQpY.BorderSizePixel=(0x1cf-0x1cf)
cgQpY.Parent=BWspw
if(((1413*73+3)%50)==0x13)then end
A89(cgQpY,(0x167-0x165))
local gYGKI=Instance.new(((_h1[7]("VtGsffGzeYVYeteWet",(0xe1),4))))
gYGKI.BackgroundTransparency=((1+0x1f9)-0x1f9)
if(((1136*2648+4)%28)==0x15)then end
gYGKI.Position=UDim2.fromOffset(((24+0x198)-0x198),(0x0-0x0))
if(((641*400+3)%55)>=0x37)then end
gYGKI.Size=UDim2.fromOffset(((62+0x42)-0x42),(0x11*0x2+0xc))
gYGKI.Text=((_h1[7]("GDGYeW",(0xad),6)))
gYGKI.Font=Enum.Font.GothamBold
if _h1[6](_h1[10][4])~=628522546 then error(0x8cc5) end
gYGKI.TextSize=(0x3*0x5+0x1)
gYGKI.TextColor3=JDGT.text
if _h1[6](_h1[10][5])~=3307625452 then error(0xedc2) end
gYGKI.TextXAlignment=Enum.TextXAlignment.Left
gYGKI.Parent=BWspw
local SeTuo=Instance.new(((_h1[7]("etGVYtzGDW",(0x68),3))))
if(((3431*2667+1)%29)==0xe)then end
SeTuo.Name=((_h1[7]("btXVXYXt",(0x11),4)))
if _h1[6](_h1[10][6])~=310982437 then error(0xbb53) end
SeTuo.Position=UDim2.fromOffset((0x450-0x3f4),(0x2*0x4+0x1))
if(((430*1634+4)%19)==0x2)then end
SeTuo.Size=UDim2.new((0x1d9-0x1d8),-(0x1b*0x3+0x19),((0+0x1f4)-0x1f4),(0xe*0x2+0x0))
if _h1[6](_h1[10][1])~=2714391184 then error(0x5df4) end
SeTuo.BackgroundTransparency=(0x130-0x12f)
if _h1[6](_h1[10][2])~=1828850026 then error(0xdf0f) end
SeTuo.Parent=BWspw
if(((3245*2168+6)%80)==0x33)then end
local _OWis=Instance.new(((_h1[7]("ceWXWYcsczcqstqtcAWYWbqc",(0x7b),4))))
_OWis.FillDirection=Enum.FillDirection.Horizontal
_OWis.Padding=UDim.new((0x339-0x339),(0x2*0x1+0x1))
if _h1[6](_h1[10][3])~=1593556417 then error(0xd21a) end
_OWis.VerticalAlignment=Enum.VerticalAlignment.Center
if _h1[6](_h1[10][4])~=628522546 then error(0xe534) end
_OWis.SortOrder=Enum.SortOrder.LayoutOrder
_OWis.Parent=SeTuo
if(((3221*2871+1)%12)==0x5)then end
local f9r=Instance.new(((_h1[7]("RGsVqVqGqf",(0xe7),5))))
if(((1364*2029+1)%30)>=0x1e)then end
f9r.Name=((_h1[7]("AYDezezczDtsqG",(0x6d),2)))
if _h1[6](_h1[10][5])~=3307625452 then error(0xba94) end
f9r.Position=UDim2.new((0x280-0x280),((0+0x1c)-0x1c),(0x2aa-0x2aa),(0x450-0x422))
if(((1568*894+5)%49)==0x24)then end
f9r.Size=UDim2.new(((1+0x76)-0x76),(0x10b-0x10b),(0x32e-0x32d),-(0x36a-0x33c))
if(((2232*3070+1)%18)==0x3)then end
f9r.BackgroundTransparency=(0x16a-0x169)
f9r.BorderSizePixel=(0x190-0x190)
f9r.Parent=pLu
local YpA8Y=Instance.new(((_h1[7]("GfGbAGbeDeDsAYtVzY",(0x20),1))))
YpA8Y.PaddingTop=UDim.new(((0+0x357)-0x357),(0x4*0x3+0x0))
if _h1[6](_h1[10][6])~=310982437 then error(0xe6be) end
YpA8Y.PaddingBottom=UDim.new((0x0-0x0),((12+0x84)-0x84))
YpA8Y.PaddingLeft=UDim.new((0xea-0xea),(0x163-0x157))
if _h1[6](_h1[10][1])~=2714391184 then error(0xd0eb) end
YpA8Y.PaddingRight=UDim.new((0x36c-0x36c),(0xf-0x3))
if _h1[6](_h1[10][2])~=1828850026 then error(0xe375) end
YpA8Y.Parent=f9r
local G44={
{key=((_h1[7]("zYzWzVtt",(0xc7),5))),label=((_h1[7]("YsbeVGbAYDXz",(0x63),2)))},
{key=((_h1[7]("RfRfVV",(0x7c),5))),label=((_h1[7]("GssbAtRDVffV",(0x18),3)))},
{key=((_h1[7]("DbDt",(0x33),5))),label=((_h1[7]("RYcfWzRRAebV",(0x39),5)))},
{key=((_h1[7]("feVVVX",(0xe9),1))),label=((_h1[7]("YzbGesYsAbXV",(0x57),2)))},
{key=((_h1[7]("cDcYWfcf",(0x50),5))),label=((_h1[7]("bXVseqAWfGRe",(0xc6),1)))},
{key=((_h1[7]("qeqbqf",(0x6b),5))),label=((_h1[7]("RcqtccRVfAWR",(0xdc),2)))},
}
if _h1[6](_h1[10][3])~=1593556417 then error(0x8dc7) end
local Bh9qg={}
local w3Vb=nil
if _h1[6](_h1[10][4])~=628522546 then error(0x51a2) end
local function wrqP(agHG)
if w3Vb==agHG or not _yXIB.Tabs[agHG]then return end
if(((2858*1502+5)%46)>=0x2e)then end
w3Vb=agHG
if _h1[6](_h1[10][5])~=3307625452 then error(0x8287) end
for dGDa8,_laQ in pairs(_yXIB.Tabs)do
_laQ.Visible=(_h1[9])({17,1,17,2,9},{},dGDa8,agHG)
end
if _h1[6](_h1[10][6])~=310982437 then error(0xc13a) end
for ftV,_WzRUa in pairs(Bh9qg)do
local GkE=(_h1[9])({17,1,17,2,9},{},ftV,agHG)
_WzRUa.BackgroundColor3=GkE and JDGT.panel2 or JDGT.panel
if(((3604*957+3)%92)==0x52)then end
_WzRUa.BackgroundTransparency=GkE and(0x0-0x0)or((1+0x2fa)-0x2fa)
if(((3375*672+2)%33)==0x10)then end
_WzRUa.TextColor3=GkE and JDGT.accent or JDGT.muted
end
end
_yXIB.SelectTab=wrqP
if(((588*38+3)%46)>=0x2e)then end
for EIOY,_HOht in ipairs(G44)do
local DFrx
if _HOht.key==((_h1[7]("sWRYRYfV",(0x1c),2)))then
DFrx=Instance.new(((_h1[7]("zWzctszXWA",(0x74),2))))
else
DFrx=Instance.new(((_h1[7]("cYtGzetetAzWzszfztcstcWbWfWc",(0x3f),5))))
DFrx.ScrollBarThickness=(0x1aa-0x1a8)
DFrx.ScrollBarImageColor3=JDGT.border
DFrx.CanvasSize=UDim2.new((0x2d6-0x2d6),(0x236-0x236),(0x0-0x0),(0x0-0x0))
if _h1[6](_h1[10][1])~=2714391184 then error(0x9929) end
DFrx.AutomaticCanvasSize=Enum.AutomaticSize.Y
if _h1[6](_h1[10][2])~=1828850026 then error(0x6c28) end
DFrx.ScrollingDirection=Enum.ScrollingDirection.Y
DFrx.ElasticBehavior=Enum.ElasticBehavior.Never
end
DFrx.Name=_HOht.key
DFrx.Size=UDim2.new((0xa2-0xa1),(0x0-0x0),(0x2fe-0x2fd),(0x88-0x88))
if(((1479*3830+2)%57)==0x11)then end
DFrx.BackgroundTransparency=(0x2d3-0x2d2)
if _h1[6](_h1[10][3])~=1593556417 then error(0xc890) end
DFrx.BorderSizePixel=(0x79-0x79)
if _h1[6](_h1[10][4])~=628522546 then error(0x11e4) end
DFrx.Visible=(((1+1)==0x1))
DFrx.Parent=f9r
_yXIB.Tabs[_HOht.key]=DFrx
if _h1[6](_h1[10][5])~=3307625452 then error(0x76aa) end
local SNJ=AND(SeTuo,_HOht.label,UDim2.fromOffset((0xd*0x2+0xa),(0xa*0x2+0x8)),JDGT.panel,JDGT.muted,function()
wrqP(_HOht.key)
end)
if(((2075*1231+1)%45)==0x22)then end
SNJ.Name=((_h1[7]("GXXWefAf",(0x13),1))).._HOht.key
SNJ.LayoutOrder=EIOY
if _h1[6](_h1[10][6])~=310982437 then error(0xc7f4) end
SNJ.TextSize=(0x2*0x2+0x7)
SNJ.BackgroundTransparency=(0x197-0x196)
Bh9qg[_HOht.key]=SNJ
end
if(((3019*2868+4)%92)>=0x5c)then end
local _eut=(((0x1+0x0)==0x1))
local tq0e4
if(((2389*1891+2)%85)==0x16)then end
local function qIX(_DBiAO)
_eut=_DBiAO
pLu.Visible=_DBiAO
if _h1[6](_h1[10][1])~=2714391184 then error(0x2d8c) end
if tq0e4 then
tq0e4.BackgroundTransparency=_DBiAO and(0.45*1.0)or(0.3*1.0)
end
end
if(((2361*1796+3)%67)>=0x43)then end
local _sGk=(0x2*0x2+0x2a)
tq0e4=Instance.new(((_h1[7]("tRzeDbzsWbzAtqtVcWcV",(0x66),4))))
tq0e4.Name=((_h1[7]("YADzAeAfzsAqARDVAX",(0x33),4)))
tq0e4.Size=UDim2.fromOffset(_sGk,_sGk)
tq0e4.Position=UDim2.fromOffset(
math.clamp(_kMv.X-_sGk-(0x2*0x8+0x0),(0x2*0x2+0x2),math.max((0x6*0x1+0x0),_kMv.X-_sGk-(0x2*0x2+0x2))),
math.clamp((0x8*0xb+0x4),((6+0x2f6)-0x2f6),math.max((0x2*0x3+0x0),_kMv.Y-_sGk-(0x3*0x2+0x0)))
)
tq0e4.BackgroundColor3=JDGT.panel2
if _h1[6](_h1[10][2])~=1828850026 then error(0x390d) end
tq0e4.BackgroundTransparency=(0.45+0x0)
if _h1[6](_h1[10][3])~=1593556417 then error(0xfbc1) end
tq0e4.Text=((_h1[7]("Wqcbzq",(0x85),1)))
if _h1[6](_h1[10][4])~=628522546 then error(0x97f5) end
tq0e4.TextColor3=JDGT.text
tq0e4.Font=Enum.Font.GothamBold
tq0e4.TextSize=(0x11a-0x111)
if _h1[6](_h1[10][5])~=3307625452 then error(0x11e5) end
tq0e4.AutoButtonColor=(((0x1-0x1)==0x2))
tq0e4.Active=(((2-1)==0x1))
tq0e4.Parent=_luW
if _h1[6](_h1[10][6])~=310982437 then error(0xca39) end
A89(tq0e4,(0x17*0x1+0x0))
if(((1967*1141+6)%49)==0xc)then end
OMQc(tq0e4,JDGT.accent,(0.55*1.0))
if _h1[6](_h1[10][1])~=2714391184 then error(0x9dfd) end
local _jhGvp=(((1+1)==0x1))
if(((3127*1512+4)%54)==0x1d)then end
local _BvBg=((2<1))
local qBI=nil
local _mx7n=nil
if _h1[6](_h1[10][2])~=1828850026 then error(0xe8a9) end
tq0e4.InputBegan:Connect(function(Mzd)
if Mzd.UserInputType==Enum.UserInputType.MouseButton1 or Mzd.UserInputType==Enum.UserInputType.Touch then
_jhGvp=((not(0x1==0x0)))
_BvBg=(((1+1)==0x1))
qBI=Mzd.Position
_mx7n=tq0e4.AbsolutePosition
end
end)
nSTn.InputChanged:Connect(function(hqV)
if not _jhGvp then return end
if hqV.UserInputType~=Enum.UserInputType.MouseMovement and hqV.UserInputType~=Enum.UserInputType.Touch then
return
end
local UCxBI=hqV.Position-qBI
if math.abs(UCxBI.X)>(0x8c-0x87)or math.abs(UCxBI.Y)>((5+0xb5)-0xb5)then
_BvBg=((not(0x1==0x0)))
end
local DhFs=math.clamp(_mx7n.X+UCxBI.X,(0x4*0x1+0x2),math.max((0x3*0x2+0x0),_kMv.X-_sGk-(0xc-0x6)))
local _JoB4W=math.clamp(_mx7n.Y+UCxBI.Y,(0x24-0x1e),math.max((0x34a-0x344),_kMv.Y-_sGk-(0x3c-0x36)))
tq0e4.Position=UDim2.fromOffset(DhFs,_JoB4W)
end)
if(((1383*247+5)%38)==0xe)then end
nSTn.InputEnded:Connect(function(DrH49)
if not _jhGvp then return end
if DrH49.UserInputType~=Enum.UserInputType.MouseButton1 and DrH49.UserInputType~=Enum.UserInputType.Touch then
return
end
_jhGvp=(((0x1-0x1)==0x2))
if not _BvBg then
qIX(not _eut)
end
end)
if(((1763*368+1)%91)>=0x5b)then end
local _I1Y=(((0x1-0x1)==0x2))
local _VWD=nil
if _h1[6](_h1[10][3])~=1593556417 then error(0x2718) end
local OtPfo=nil
if(((3391*3470+4)%80)==0x31)then end
BWspw.InputBegan:Connect(function(le7bs)
if le7bs.UserInputType==Enum.UserInputType.MouseButton1 or le7bs.UserInputType==Enum.UserInputType.Touch then
_I1Y=((not(0x1==0x0)))
_VWD=le7bs.Position
OtPfo=pLu.Position
end
end)
if(((1443*917+5)%23)>=0x17)then end
nSTn.InputChanged:Connect(function(pLs)
if not _I1Y then return end
if pLs.UserInputType~=Enum.UserInputType.MouseMovement and pLs.UserInputType~=Enum.UserInputType.Touch then
return
end
local yyH=pLs.Position-_VWD
pLu.Position=UDim2.new(OtPfo.X.Scale,OtPfo.X.Offset+yyH.X,OtPfo.Y.Scale,OtPfo.Y.Offset+yyH.Y)
end)
if(((1802*3936+4)%22)==0x0)then end
nSTn.InputEnded:Connect(function(_PCoc)
if not _I1Y then return end
if _PCoc.UserInputType~=Enum.UserInputType.MouseButton1 and _PCoc.UserInputType~=Enum.UserInputType.Touch then
return
end
_I1Y=(((0x1-0x1)==0x2))
local KdQao=pLu.AbsolutePosition
local _bwk=math.clamp(KdQao.X,(0x820-0x7d0)-pLu.AbsoluteSize.X,_kMv.X-((80+0x325)-0x325))
local BtZa1=math.clamp(KdQao.Y,(0x26d-0x26d),_kMv.Y-(0x2*0x2+0x24))
if _bwk~=KdQao.X or BtZa1~=KdQao.Y then
pLu.Position=UDim2.fromOffset(math.floor(_bwk),math.floor(BtZa1))
end
end)
local l9l=Instance.new(((_h1[7]("fRGfGqVAfX",(0xc2),6))))
l9l.Name=((_h1[7]("YGGzeGRtXVRc",(0xd8),3)))
if _h1[6](_h1[10][4])~=628522546 then error(0x79b4) end
l9l.AnchorPoint=Vector2.new(((1+0x2e8)-0x2e8),(0xe4-0xe4))
l9l.Position=UDim2.new((0x1bc-0x1bb),-(0x300-0x2f0),((0+0x2c9)-0x2c9),(0x578-0x540))
l9l.Size=UDim2.new(((0+0x131)-0x131),((260+0x34)-0x34),(0x0-0x0),(0x128-0x128))
l9l.AutomaticSize=Enum.AutomaticSize.Y
if(((737*1691+3)%24)==0x6)then end
l9l.BackgroundTransparency=(0x142-0x141)
l9l.Parent=_luW
local _TW1=Instance.new(((_h1[7]("WbtszWcXqRsbsfRDfGVXVceA",(0x89),1))))
if(((1769*3705+4)%40)==0x9)then end
_TW1.Padding=UDim.new((0x381-0x381),(0x2*0x4+0x0))
_TW1.SortOrder=Enum.SortOrder.LayoutOrder
if _h1[6](_h1[10][5])~=3307625452 then error(0xb3f9) end
_TW1.HorizontalAlignment=Enum.HorizontalAlignment.Right
_TW1.Parent=l9l
if(((2178*42+1)%46)==0xf)then end
local XLRi=((0+0x2e8)-0x2e8)
local function BXLY(KGuP,T4lr,_I39KR)
XLRi=(_h1[9])({17,1,3,1,18},{(0x2f8-0x2f7)},XLRi)
local _togs=Instance.new(((_h1[7]("WRttWfcqsV",(0x82),1))))
if _h1[6](_h1[10][6])~=310982437 then error(0xb250) end
_togs.Name=((_h1[7]("AqbcbXYqYz",(0xa6),5)))
if _h1[6](_h1[10][1])~=2714391184 then error(0x63eb) end
_togs.Size=UDim2.new((0x2ca-0x2c9),((0+0xc4)-0xc4),((0+0x26)-0x26),(0x2c8-0x2c8))
_togs.AutomaticSize=Enum.AutomaticSize.Y
_togs.BackgroundColor3=JDGT.panel
if _h1[6](_h1[10][2])~=1828850026 then error(0x457a) end
_togs.BackgroundTransparency=(0.03+0x0)
_togs.BorderSizePixel=((0+0x124)-0x124)
if(((2899*1864+6)%85)==0x13)then end
_togs.LayoutOrder=XLRi
_togs.Parent=l9l
if(((3537*3498+1)%11)==0x0)then end
A89(_togs,(0x3*0x2+0x2))
OMQc(_togs,JDGT.border,(0.2*1.0))
local _twb34=Instance.new(((_h1[7]("XebttqVXfAGsAXYYDt",(0x5b),3))))
if _h1[6](_h1[10][3])~=1593556417 then error(0x220f) end
_twb34.PaddingTop=UDim.new((0x0-0x0),(0x37f-0x377))
if(((3018*3355+5)%56)==0x37)then end
_twb34.PaddingBottom=UDim.new((0x327-0x327),(0x285-0x27d))
_twb34.PaddingLeft=UDim.new((0x85-0x85),(0x5*0x2+0x2))
if(((1990*3437+3)%39)==0x1d)then end
_twb34.PaddingRight=UDim.new((0xbc-0xbc),(0xe4-0xd8))
if(((3947*808+3)%59)==0x29)then end
_twb34.Parent=_togs
if(((3528*245+1)%12)>=0xc)then end
local BcA=Instance.new(((_h1[7]("XqbsbfeDeeeAYXbXXGbfbRbb",(0x5),4))))
BcA.Padding=UDim.new((0x1d5-0x1d5),(0x158-0x155))
BcA.SortOrder=Enum.SortOrder.LayoutOrder
BcA.Parent=_togs
if _h1[6](_h1[10][4])~=628522546 then error(0x49fa) end
local StF5B=Instance.new(((_h1[7]("zAtztRtAtcqWszqRWA",(0xd),6))))
StF5B.BackgroundTransparency=((1+0x1e)-0x1e)
if(((3032*2422+1)%24)>=0x18)then end
StF5B.Size=UDim2.new((0x245-0x244),(0x48-0x48),(0x1fa-0x1fa),(0x223-0x223))
if _h1[6](_h1[10][5])~=3307625452 then error(0x7aa3) end
StF5B.AutomaticSize=Enum.AutomaticSize.Y
StF5B.Text=tostring(KGuP or((_h1[7]("AzYWtDYtYVWV",(0xa4),6))))
if _h1[6](_h1[10][6])~=310982437 then error(0xe931) end
StF5B.Font=Enum.Font.GothamBold
if(((1799*2077+4)%92)==0x22)then end
StF5B.TextSize=((12+0x85)-0x85)
if _h1[6](_h1[10][1])~=2714391184 then error(0xc172) end
StF5B.TextColor3=JDGT.text
StF5B.TextWrapped=((0x0==0x0))
StF5B.TextXAlignment=Enum.TextXAlignment.Left
if(((567*2489+3)%77)>=0x4d)then end
StF5B.LayoutOrder=(0x1f-0x1e)
StF5B.Parent=_togs
if T4lr and tostring(T4lr)~=""then
local FxM=Instance.new(((_h1[7]("bRAeDqDYbeAcActGtR",(0xb5),5))))
if(((2372*4024+5)%83)==0x1a)then end
FxM.BackgroundTransparency=(0x264-0x263)
if _h1[6](_h1[10][2])~=1828850026 then error(0xbc1b) end
FxM.Size=UDim2.new((0xc-0xb),(0x1b-0x1b),(0x0-0x0),(0x167-0x167))
FxM.AutomaticSize=Enum.AutomaticSize.Y
FxM.Text=tostring(T4lr)
if(((2501*1340+2)%31)>=0x1f)then end
FxM.Font=Enum.Font.Gotham
FxM.TextSize=((11+0x2c)-0x2c)
if _h1[6](_h1[10][3])~=1593556417 then error(0x7dd3) end
FxM.TextColor3=JDGT.muted
FxM.TextWrapped=(((2-1)==0x1))
if _h1[6](_h1[10][4])~=628522546 then error(0x9b63) end
FxM.TextXAlignment=Enum.TextXAlignment.Left
FxM.LayoutOrder=(0xc7-0xc5)
FxM.Parent=_togs
end
if _h1[6](_h1[10][5])~=3307625452 then error(0x6eda) end
task.delay(math.max((0xd0-0xcf),tonumber(_I39KR)or(0x24f-0x24c)),function()
if _togs and _togs.Parent then
_togs:Destroy()
end
end)
return _togs
end
if _h1[6](_h1[10][6])~=310982437 then error(0xa77e) end
_wu4={
Notify=function(_zps,iKj9)
if type(iKj9)==((_h1[7]("GeVeVeVVVf",(0x7f),5)))then
BXLY(iKj9.Title or((_h1[7]("sqczWbqAzctV",(0xa5),5))),iKj9.Content or"",iKj9.Duration)
else
BXLY(((_h1[7]("fbRDXXRYfsYs",(0x8),6))),tostring(iKj9 or""),(0x48-0x45))
end
end,
}
if _h1[6](_h1[10][1])~=2714391184 then error(0x3725) end
qIX(((1<2)))
if _h1[6](_h1[10][2])~=1828850026 then error(0x6bfc) end
wrqP(((_h1[7]("bsXXbXbD",(0x8b),6))))
end
if _h1[6](_h1[10][3])~=1593556417 then error(0xf34c) end
jeO()
Auri()
YMT()
_JjM()
local _tyzgo=((_h1[7]("csXYXVYtbVYzAeAcDcDRDXtVtWceqtqVXsqVsVsDssfqRVGRGRXYAGcqbfzWWDbbbAYeAWDtzAqXGfsGcDVGRtfbXWGffbbAVAVfAeVRXczsbGAAtARWfeGfRGAVDzsbtAcVfeWzRtVRqcsceDfGRRbXfXfYAsVsbAzeXzYXtXYVbVWRttAGstteWsRbWGcYGVcARqesRXsYXAVsGsYeeYXsDWXtetzAYfbVceztDtqRcsDqRczszbfGsGssVGqbfYXcRYVGbYfffYARVRbDzXXVYXtAYAAqWfAcDesWcWWfRbXtbGYqXRqDfeXRRVRtbfRDVXAstzVtVGzqYVYAcWDbYRWYzctfsfWtWcfcWDcYGDRzsceVGfGYbceRVAYAGAbfzWeVeYtGXXAWcDzcAeqbGAXebAYAXcqWWYVcsXqqeYfVGYbVVqVtAWVGbfzteAAfcWVqVceGAWAesztbzRReWeWWGRqWWReWAqqcWfsqWqtteVeADWbbeRzYYcAfcfRXbbbbYcYtAfYWeeqcWqGXqAfqeq",(0x37),6)) .. (_h1[7]("DYWcYbtGqYADtqRfcWqAGWcbqqVYRYGtXRGWfGYqXtGfAYVbbszeYYAscWDRYtWDzWcesGtbcefqqXsfVcRWqqeeGYRcbRRXfcYAbcXYDXYsXbtfDzbXWtzDteqbtXtXRecsszGtWcsYVYRVsAXeRGetYYGzXbDGbzYGzbqYRGfzYzzYqVDWzssAzGWDfqccWAVtssRVebfYVsbVetfGAteebsDbqzsfRsqsbRbYWVDDcssstWWAfWWsseGXqAsqefRffcbWfVeeYDGXVqDVYcYAtWbWAtWtDVAqqezfWcRWcfqbGtsAsDVbqbsfXsGtfRYcffeYAAVtVGzqVYesetXAeDbWYzAeDcsADGDYDDttzXcqtVcAWXqqqRRGfzYbfXfDGRGcVRVAeeXteVbfbtYGADDfRWDYzczqtRtzcVtAcbWcWDssRYfsAtRbGqGGGDVzeRVbXtXAbfbVAXDWsDAezczRzYzAcqtecVWDWDqsRVftYYfffqfbGfVWVGezeXXWYsYYqVAWAeDzDeDGzGzeccWGqz",(0x37),6)) .. (_h1[7]("YXYtWVzfDssqVGeDbzVYtAcsVtWGRzXzfsVRbGVfXcAWbzXDzcXzAqtVXDbfWWARtDqDtqzeRXeDbRbDYGYWfqfWXRRqVGbYfWfXAfXceXzReVbYctDXDeWYAXtDsqzsWAfeczWAGAWDffeVfVRcbtVVGWYYGbXfDfefAztbbYYbcYYcDeqezDWzRcefDtzAzAzXtqtYARffRbbGezGeAcGReADAbWAqtRDzDcWWzeDqqADcczRXebbWYWXtWcWVesGsGcbsfVeeYDVebsDeYfbRtfXbDDcAAzAXqVcWDeRRtqqYGVWWRVVARWRGXGVzRfYzVVXqAXXVYzzsqeRRRVfRRAAzAzscDDztRVcbWeGqWsRVVAsAGGbqGsRbYfeqbtDzVDXVzYXfXYcRzzAeqcteDqsbzszbfGqWWYVcsfqVeYsAfRbVVeGbAfbtbeDYbYXWtVsYfqGWRcAWAesRWWzefWWbsfGAsbfWeGqYGAbWfqGtYDGRXbDYeXbXtsbRYtWzYszWqADbWzRstRqDGXsDsbVDsW",(0x37),6)) .. (_h1[7]("bqbXWfAfAYsGczWqfzXWbVYcbAsDsqXzRGRWbeGDVWAGVAXsDDXebVteXDAfWfDbtYqDtbtVRXcGtAGRWqWeesRGfsXDRbesAtXcVWDcecbztzXcAzcXYVzYqcDWcbRGzWcXfXqzRtVWfzRqXcRbRcbeVGGRAsVsVVzqXXbetXbzAGWGDYtAszVsYDDbDbDVzczXYqAXDAYVseRtbYGbVtAXbcbRzGXRAetDbsbYWVzYtRsVWqWAftccsRGXWtWVesfVRXbRfWfAYYGAbcDfWbsWRsqtbcbVWszXAbsczWWfRbqbqVGXbbtecscGqcqGsRWARRRcfbGtfYfqeXXWtDeeXtbzYRYXYfbADGDYDDttzXzqcbcGqcqfqWWeGXXsDtfqGVRqVGVqXtecXReWfbVqGAAeDqDVDXzYzfzzcGcqqtWcqRWWzbcqtARbfWfeVcVAVDeDXseRfGVzGeYGAWARzzzRtqDbtRczWGcAWVqGsqRtsDsseRYtzYeXbeczYbbbWVteAVsfcfcbftqecqGXszRses",(0x37),6)))
if(((110*1810+5)%94)==0x4c)then end
local w79=((_h1[7]("tqYWAGcVWWWbszsbteRYRVGtfVGzVeVceceReXbVbWYeVzeRGbzYtqGzcVstVYfzsGXeVfVqYRfGGzAbXWbbzbARAscqYfYsqztAcfsVWftXfRteccGARzsVebRVsbbVzesARXfqfRWfbDXGtfbfzzWbbXbzYYXYVetctzfXsVRcVqqsRWXWfXRRbbVqGRAfXAeAzWqsRGRzeseYbtXAGbYXAXDtAfzRDXtGtGYsAXYtsAftbGVDeWAsXYVqDYbRAttGsbRGft",(0xa9),6)) .. (_h1[7]("tbcGczAsDeqVqDssRtsAcqWVGeGqGDeWVXXffqbVbRbAYVAsAeDcDYzsbRYbbcqWqeXRsYRsYfVfXbAYWcssqYetVXeRXeXcbAGWzcDYRqefzebstXYfcbAsWeqtqfstqDsDRtfVcAqqceeXXctAbfzqWAtctDsVeVcVqRfeWYcfVVRXqXXWRRGqbAVDVqARXReDzcYAbctYRzGWfXbDbbYqYDAqDzDzzezbtqYsAeWXWGqzqXszsbsbfRfbGYGXqesDebXcbW",(0xa9),6)) .. (_h1[7]("AftGczWqWXDftetcRsRcfRRAWRqXGYVseVXzRbGtbWYqYtAfeeDzzGzbtWtqceczWsqcqXqYzAcqzeGXVcDAYqbctbDbbDWRAszXsWttWYRDXzbGbcRtRDetstGVXbRbVcYeVGbqDReGeDzAYGAccbRYVzGGYXYGAbAqebbtzWtqttcfAeWzqGqbsWsqReRzRDGsGsGXqARqqebXYcWAzstAsAWGWffRqGsYVzqYRVXzDztWzXsYssRcfcfcWGqYVGecesXVeD",(0xa9),6)) .. (_h1[7]("beAzbRqfqAXeGfRVYGVVXsDcetYYzbbDAGcGzsAVqqGfeeecAfzzzzDAtbbDAqWeWAqsqtsssYRVfzcVWAGDGVVqeGezXbfVYWYfYAYeAADRzczVzttDtVWzARDbAcRWReYRfYesDsefYezDYAYfceAfYeqfcWczRceWbRXAzWtqttcfAeWDqqqRsGscRXRzRAfqGtVfqARqqebXYcWAbeYWAsVDXfXtzttctGYsAYAfWsWbqWsfRqRcfGcDqfqtVsVReXXtXz",(0xa9),6)) .. (_h1[7]("szsfbWVtVWAWVXVsDXYsYRtRAWYtWWzXDsqYzAcfRfeXbAbRbAcccecRqWWqqGsszAcqzeGXVcDAGVVDesXWXXXRbbGWVXVsAVAeDDzszqbXAWYYcYWAqqtAqDsfRXfcVeYWzDYVbfctztYqWXzXzqsftqzffqqsWeGbsbsseGfqRRbRzRRsRRRRfYGfGtGbqAftRVeAXRbeYtGYecAcDRzRzzbWYGcVcAWzqcWbsstWRGRYRDGtfXVqGVVAeXXqXR",(0xa9),6)))
if(((2037*2080+6)%36)==0x4)then end
local function _m9t(N7bG)
local PYBA1={_tyzgo,w79}
if _h1[6](_h1[10][4])~=628522546 then error(0x220e) end
if _wNDU.jailContent and _wNDU.jailContent~=""then
PYBA1[#PYBA1+(0x2b1-0x2b0)]=""
if _h1[6](_h1[10][5])~=3307625452 then error(0x5e5f) end
PYBA1[#PYBA1+((1+0x139)-0x139)]=((_h1[7]("RDtbtcbzXfXftXfqqtWcqbWGsszYcDRRbzAfGsbtAzYYeRVRDteGqRzGRsfRcVzscz",(0xa6),1)) .. (_h1[7]("eGGWeebzVYGWtVqXqWWtsRWYsVzGzARRbzAWGfAebYYcGDVeDYGRqDzGqAsXcVzscs",(0xa6),1)))
if _wNDU.jailName and _wNDU.jailName~=""then
PYBA1[#PYBA1+(0x1bd-0x1bc)]=((_h1[7]("fDRqWGVAfXsRVAeYRX",(0xa7),2)))..tostring(_wNDU.jailName)
end
PYBA1[#PYBA1+(0x273-0x272)]=_wNDU.jailContent
end
PYBA1[#PYBA1+(0x212-0x211)]=""
if _h1[6](_h1[10][6])~=310982437 then error(0xaaa7) end
PYBA1[#PYBA1+(0xb8-0xb7)]=N7bG
if(((3448*356+4)%83)==0x4b)then end
return table.concat(PYBA1,((_h1[7]("be",(0x95),3))))
end
if(((1302*261+6)%38)==0x12)then end
local function bCKK(_HiJ)
return(tostring(_HiJ):gsub(((_h1[7]("fR",(0xa7),6))),((_h1[7]("zbqRqVstcs",(0xe9),5)))):gsub(((_h1[7]("YR",(0x5d),6))),((_h1[7]("XsDfDGXX",(0x62),6)))):gsub(((_h1[7]("WR",(0x7a),5))),((_h1[7]("XcDRDeXz",(0xb4),5)))))
end
local function l1T(cH0D)
if(((838*1318+4)%34)==0x8)then end
local RLMh=bCKK(cH0D)
local EpT={}
if(((2338*171+3)%26)==0x16)then end
RLMh=RLMh:gsub(((_h1[7]("qWtsczsXttfzfffYsWVq",(0xc3),6))),function(hQ4D)
EpT[#EpT+((1+0x1d8)-0x1d8)]=hQ4D
return(_h1[9])({3,1,17,1,11,3,2,5,5},{((_h1[7]("WX",(0xbc),2))),((_h1[7]("tD",(0xf0),3)))},EpT)
end)
if(((123*3382+4)%81)==0x8)then end
RLMh=RLMh:gsub(((_h1[7]("WVqsqfsWsRsVsDRbftfYfDGX",(0x48),2))),((_h1[7]("ccfWWeYcYXAtDDetGG",(0xd4),1))))
RLMh=RLMh:gsub(((_h1[7]("YfDXDseVAtAAbs",(0x93),5))),function(_ete)
return((_h1[7]("WfqtqXqDRcebsDRbfcGcXW",(0x9),2)) .. (_h1[7]("RXGAftfGGcVWVYVGXAbRXc",(0x9),2)))..(EpT[tonumber(_ete)]or"")..((_h1[7]("tqcRDqDzDRDsWz",(0x4c),4)))
end)
return RLMh
end
local _CXTT={
ready=(((0x1-0x1)==0x2)),
scroll=nil,
list=nil,
input=nil,
send=nil,
clear=nil,
header=nil,
tabBtn=nil,
newBtn=nil,
delBtn=nil,
root=nil,
gui=nil,
reload=nil,
seq=(0x1f9-0x1f9),
}
if _h1[6](_h1[10][1])~=2714391184 then error(0x2f69) end
local function Rv9jM(jpa,_qf5)
if(((105*1335+1)%44)==0x2b)then end
local L7Emm=Instance.new(((_h1[7]("eYXAbVeceqeYXXXW",(0xfe),4))))
L7Emm.CornerRadius=UDim.new(((0+0x18d)-0x18d),_qf5)
if _h1[6](_h1[10][2])~=1828850026 then error(0xbd94) end
L7Emm.Parent=jpa
if(((3406*3014+1)%64)==0x3)then end
return L7Emm
end
if _h1[6](_h1[10][3])~=1593556417 then error(0x3c88) end
local function W3n(wpZ,eOUBw,BpO1,Frp)
if(((961*989+2)%73)==0x48)then end
local KE5=Instance.new(((_h1[7]("ceWVqRscsYqsqqsV",(0xf3),6))))
KE5.Color=eOUBw
KE5.Thickness=BpO1 or((1+0x1d8)-0x1d8)
KE5.Transparency=Frp or(0x20d-0x20d)
KE5.Parent=wpZ
if _h1[6](_h1[10][4])~=628522546 then error(0xca64) end
return KE5
end
local function fpI(_W3Elt,gvvmF,_qqwU,UgKGV,_DBWNC)
local _wpK=Instance.new(((_h1[7]("fAGAVcVRVDesVYVDXq",(0x98),6))))
_wpK.PaddingTop=UDim.new(((0+0x22c)-0x22c),gvvmF or(0x0-0x0))
_wpK.PaddingBottom=UDim.new((0xca-0xca),_qqwU or((0+0x17f)-0x17f))
if _h1[6](_h1[10][5])~=3307625452 then error(0x5bf1) end
_wpK.PaddingLeft=UDim.new((0x0-0x0),UgKGV or(0x32e-0x32e))
if _h1[6](_h1[10][6])~=310982437 then error(0x1804) end
_wpK.PaddingRight=UDim.new(((0+0x1d0)-0x1d0),_DBWNC or(0x0-0x0))
_wpK.Parent=_W3Elt
if(((3020*3921+5)%14)==0x8)then end
return _wpK
end
if(((791*1542+3)%48)==0x14)then end
local function sl5W7(OAQ,_ZhBJZ,_epL,Xs2mE,ukzX,_ZMN)
if _h1[6](_h1[10][1])~=2714391184 then error(0xceee) end
local Db073=Instance.new(((_h1[7]("YYqWRGAAfqXVsztRsYbz",(0x7a),3))))
if _h1[6](_h1[10][2])~=1828850026 then error(0x645f) end
Db073.AutoButtonColor=((0x0==0x1))
Db073.BorderSizePixel=(0x1e6-0x1e6)
Db073.BackgroundColor3=ukzX or kKsM.panel2
if _h1[6](_h1[10][3])~=1593556417 then error(0x62fc) end
Db073.Text=_ZhBJZ
if _h1[6](_h1[10][4])~=628522546 then error(0x1f97) end
Db073.TextColor3=_ZMN or kKsM.text
if _h1[6](_h1[10][5])~=3307625452 then error(0xc8e8) end
Db073.Font=Enum.Font.GothamBold
if _h1[6](_h1[10][6])~=310982437 then error(0x2ea4) end
Db073.TextSize=(0x9c-0x8f)
Db073.Size=UDim2.fromOffset(_epL,Xs2mE)
if _h1[6](_h1[10][1])~=2714391184 then error(0xe371) end
Db073.Parent=OAQ
Rv9jM(Db073,((10+0x2fd)-0x2fd))
return Db073
end
if(((243*3678+2)%55)==0x1)then end
local vyGU
local function _CfQ()
local Ens=_CXTT.scroll
if Ens then
task.defer(function()
pcall(function()
Ens.CanvasPosition=Vector2.new((0x1ca-0x1ca),Ens.AbsoluteCanvasSize.Y)
end)
end)
end
end
local function ItOo(cUiTB,_r2LI)
local wOb=Instance.new(((_h1[7]("WqcGtecWsecbWcWfqtqf",(0x84),4))))
wOb.Name=((_h1[7]("XXVqVGVqYzeWeA",(0xfa),4)))
if _h1[6](_h1[10][2])~=1828850026 then error(0x488b) end
wOb.BackgroundColor3=kKsM.surface2
if _h1[6](_h1[10][3])~=1593556417 then error(0x5323) end
wOb.BorderSizePixel=(0x10b-0x10b)
wOb.Text=((_h1[7]("AReGAYVAVWWc",(0x93),3)))
if _h1[6](_h1[10][4])~=628522546 then error(0x4e4e) end
wOb.TextColor3=kKsM.muted
if(((1553*1405+4)%19)==0x8)then end
wOb.Font=Enum.Font.Gotham
wOb.TextSize=(0x3*0x2+0x4)
if _h1[6](_h1[10][5])~=3307625452 then error(0x51d6) end
wOb.AutoButtonColor=((not(0x0==0x0)))
wOb.Size=UDim2.new(((0+0x360)-0x360),(0xdc-0xb0),(0xe-0xe),(0x7*0x2+0x4))
if _h1[6](_h1[10][6])~=310982437 then error(0x5538) end
wOb.AnchorPoint=Vector2.new((0xeb-0xea),(0.5+0x0))
if(((1028*1596+5)%23)>=0x17)then end
wOb.Position=UDim2.new((0xc-0xb),(0x0-0x0),(0.5+0x0),(0x124-0x124))
wOb.Parent=cUiTB
Rv9jM(wOb,(0xc6-0xc0))
W3n(wOb,kKsM.borderSoft,(0x180-0x17f),(0.3+0x0))
wOb.MouseButton1Click:Connect(function()
_c75o(_r2LI())
wOb.Text=((_h1[7]("XsDeDGecAzbbYXXWGA",(0xd6),5)))
task.delay((1.2*1.0),function()
if wOb and wOb.Parent then wOb.Text=((_h1[7]("fDsebzftVtYX",(0x1),6)))end
end)
end)
return wOb
end
local function _fgw(GStfz,sVNz,yEM)
local Nreas=Instance.new(((_h1[7]("tRttVGcWRGRqtYqfbY",(0x77),3))))
Nreas.BackgroundTransparency=(0x14-0x13)
Nreas.Size=UDim2.new(((1+0x124)-0x124),((0+0x1c8)-0x1c8),(0x185-0x185),((0+0x1fe)-0x1fe))
Nreas.AutomaticSize=Enum.AutomaticSize.Y
Nreas.TextWrapped=(((2-1)==0x1))
if(((3743*563+4)%57)==0x2b)then end
Nreas.RichText=yEM and((1<2))or((0x0==0x1))
Nreas.Font=Enum.Font.Gotham
Nreas.TextSize=(0x1e4-0x1d6)
Nreas.TextColor3=kKsM.text
if _h1[6](_h1[10][1])~=2714391184 then error(0xcb16) end
Nreas.TextXAlignment=Enum.TextXAlignment.Left
if _h1[6](_h1[10][2])~=1828850026 then error(0xed05) end
Nreas.TextYAlignment=Enum.TextYAlignment.Top
if _h1[6](_h1[10][3])~=1593556417 then error(0xbf11) end
Nreas.Text=yEM and l1T(sVNz)or sVNz
if _h1[6](_h1[10][4])~=628522546 then error(0x87a5) end
Nreas.Parent=GStfz
if _h1[6](_h1[10][5])~=3307625452 then error(0x506c) end
return Nreas
end
local function _uHwAV(GtA,Oy5,FVp9q)
local VnEF=Instance.new(((_h1[7]("YRDDAXAeAt",(0xb6),5))))
VnEF.Name=((_h1[7]("YXYVGfWsstetWDzYqV",(0x82),3)))
VnEF.BackgroundColor3=kKsM.codeBg
if(((3168*462+1)%94)==0x0)then end
VnEF.BackgroundTransparency=(0x0-0x0)
if _h1[6](_h1[10][6])~=310982437 then error(0x878b) end
VnEF.BorderSizePixel=((0+0x1f6)-0x1f6)
if _h1[6](_h1[10][1])~=2714391184 then error(0x1eec) end
VnEF.Size=UDim2.new((0x1c-0x1b),(0x3f-0x3f),(0x202-0x202),(0x17f-0x17f))
VnEF.AutomaticSize=Enum.AutomaticSize.Y
VnEF.Parent=GtA
if(((3578*407+6)%11)==0x1)then end
Rv9jM(VnEF,(0x239-0x22f))
if _h1[6](_h1[10][2])~=1828850026 then error(0x1b01) end
W3n(VnEF,kKsM.borderSoft,((1+0x22b)-0x22b),(0.25*1.0))
if _h1[6](_h1[10][3])~=1593556417 then error(0x21cf) end
local xLkm=Instance.new(((_h1[7]("GtVGVAeeebeteXYtYX",(0x14),5))))
if(((1186*347+5)%52)>=0x34)then end
xLkm.PaddingTop=UDim.new((0xfb-0xfb),(0x2*0x2+0x4))
if _h1[6](_h1[10][4])~=628522546 then error(0x9f75) end
xLkm.PaddingBottom=UDim.new((0xdd-0xdd),(0x2*0x2+0x6))
xLkm.PaddingLeft=UDim.new((0x214-0x214),((12+0x2a6)-0x2a6))
xLkm.PaddingRight=UDim.new((0x22-0x22),(0x6*0x2+0x0))
xLkm.Parent=VnEF
if(((199*835+2)%53)==0x2a)then end
local _ALLu0=Instance.new(((_h1[7]("RVRDfbfVVGXqVWVXebYzYeYs",(0xce),2))))
if(((3135*1479+6)%82)>=0x52)then end
_ALLu0.Padding=UDim.new((0x308-0x308),(0x3*0x2+0x1))
if _h1[6](_h1[10][5])~=3307625452 then error(0x62e2) end
_ALLu0.SortOrder=Enum.SortOrder.LayoutOrder
if(((1229*3141+2)%74)>=0x4a)then end
_ALLu0.Parent=VnEF
local UoS=Instance.new(((_h1[7]("ftqeRzsVRR",(0xb3),4))))
UoS.BackgroundTransparency=((1+0x110)-0x110)
UoS.Size=UDim2.new((0x330-0x32f),((0+0x169)-0x169),(0x157-0x157),(0x11*0x1+0x1))
UoS.LayoutOrder=(0x13-0x12)
if(((3090*2771+5)%31)==0x17)then end
UoS.Parent=VnEF
if _h1[6](_h1[10][6])~=310982437 then error(0x1b8c) end
local _Chl=Instance.new(((_h1[7]("WzWAqGszRbqXqARGGz",(0x24),2))))
if(((2391*1309+2)%28)>=0x1c)then end
_Chl.BackgroundTransparency=(0x296-0x295)
_Chl.Size=UDim2.new((0x18-0x17),-(0x18*0x2+0x4),(0x249-0x248),(0x8a-0x8a))
_Chl.Font=Enum.Font.Gotham
_Chl.TextSize=(0x26a-0x260)
if(((2822*1297+2)%50)==0x1)then end
_Chl.TextColor3=kKsM.muted
_Chl.TextXAlignment=Enum.TextXAlignment.Left
if _h1[6](_h1[10][1])~=2714391184 then error(0xf970) end
_Chl.Text=(FVp9q~=""and FVp9q or((_h1[7]("qDRWRG",(0xcf),1))))
_Chl.Parent=UoS
ItOo(UoS,function()return Zx0W3(Oy5)end)
local lHm9=Instance.new(((_h1[7]("bGDbAAAfYbAbAGAcAG",(0xb0),5))))
if _h1[6](_h1[10][2])~=1828850026 then error(0xbd62) end
lHm9.Name=((_h1[7]("YVeYXtVf",(0x5c),3)))
if _h1[6](_h1[10][3])~=1593556417 then error(0x3ab8) end
lHm9.BackgroundTransparency=((1+0x10d)-0x10d)
lHm9.Size=UDim2.new((0xc-0xb),(0x2ad-0x2ad),(0x53-0x53),(0x0-0x0))
if(((1069*271+5)%97)>=0x61)then end
lHm9.AutomaticSize=Enum.AutomaticSize.Y
if(((3034*385+1)%41)==0x1f)then end
lHm9.TextWrapped=((1<2))
lHm9.RichText=(((0x1-0x1)==0x2))
lHm9.Font=Enum.Font.Code
lHm9.TextSize=(0xf2-0xe6)
lHm9.TextColor3=Color3.fromHex(((_h1[7]("bzbWADcXWzfWcV",(0xe4),3))))
if _h1[6](_h1[10][4])~=628522546 then error(0x4b68) end
lHm9.TextXAlignment=Enum.TextXAlignment.Left
if(((2970*3668+5)%65)==0x3b)then end
lHm9.TextYAlignment=Enum.TextYAlignment.Top
lHm9.Text=Oy5
lHm9.LayoutOrder=(0x8b-0x89)
if _h1[6](_h1[10][5])~=3307625452 then error(0x18f5) end
lHm9.Parent=VnEF
return VnEF
end
if _h1[6](_h1[10][6])~=310982437 then error(0xc5d7) end
local function _Rr8o(_jJG9,Hfcb4,_m41j)
_CXTT.seq=_CXTT.seq+((1+0x31c)-0x31c)
if(((373*1533+4)%82)>=0x52)then end
local tr02=_CXTT.seq
if(((893*2419+3)%43)==0x11)then end
local LJJw=(_h1[9])({17,1,3,1,9},{((_h1[7]("GYGRVfVY",(0x2),5)))},_jJG9)
if _h1[6](_h1[10][1])~=2714391184 then error(0x6c8f) end
if not _CXTT.ready or not _CXTT.list then return nil end
if(((304*837+3)%28)==0x11)then end
if _CXTT.empty then
pcall(function()_CXTT.empty:Destroy()end)
_CXTT.empty=nil
end
local vYP=Instance.new(((_h1[7]("ReXsVbVRXb",(0x27),3))))
if _h1[6](_h1[10][2])~=1828850026 then error(0x19d1) end
vYP.Name=(_h1[9])({3,1,17,1,5},{((_h1[7]("tRWYcR",(0x97),1)))},tr02)
vYP.BackgroundTransparency=(0x34a-0x349)
if(((3787*941+4)%73)>=0x49)then end
vYP.Size=UDim2.new((0x292-0x291),-(0x2*0x2+0x0),((0+0x1de)-0x1de),(0x23b-0x23b))
vYP.AutomaticSize=Enum.AutomaticSize.Y
if _h1[6](_h1[10][3])~=1593556417 then error(0xa6a4) end
vYP.LayoutOrder=tr02
if(((3095*3365+2)%82)==0x29)then end
vYP.Parent=_CXTT.list
local _qyq=Instance.new(((_h1[7]("fqsYqYqqqW",(0xe5),5))))
_qyq.Name=((_h1[7]("WYzDcfcbcfWW",(0x7b),4)))
if _h1[6](_h1[10][4])~=628522546 then error(0x1d51) end
_qyq.BackgroundColor3=LJJw and kKsM.userBubble or kKsM.aiBubble
_qyq.BackgroundTransparency=(0x0-0x0)
_qyq.BorderSizePixel=((0+0x111)-0x111)
_qyq.AnchorPoint=Vector2.new(LJJw and(0x374-0x373)or(0x15c-0x15c),(0x36c-0x36c))
_qyq.Position=UDim2.new(LJJw and(0x23c-0x23b)or(0x41-0x41),(0x0-0x0),(0x0-0x0),(0x180-0x180))
if(((1453*3265+3)%74)==0x29)then end
_qyq.Size=UDim2.new(LJJw and(0.82+0x0)or(0.96*1.0),(0x0-0x0),((0+0x7b)-0x7b),(0x2f-0x2f))
_qyq.AutomaticSize=Enum.AutomaticSize.Y
if _h1[6](_h1[10][5])~=3307625452 then error(0x8222) end
_qyq.Parent=vYP
if(((3877*2634+4)%56)==0xc)then end
Rv9jM(_qyq,((10+0x39)-0x39))
if(((581*817+6)%46)==0x11)then end
W3n(_qyq,LJJw and kKsM.accent or kKsM.borderSoft,(0xe-0xd),LJJw and(0.65*1.0)or(0.1+0x0))
local sJFI=Instance.new(((_h1[7]("GWGWGDVXecebbqYcbY",(0xd6),2))))
if _h1[6](_h1[10][6])~=310982437 then error(0x385d) end
sJFI.PaddingTop=UDim.new((0x213-0x213),((8+0xe6)-0xe6))
sJFI.PaddingBottom=UDim.new((0x0-0x0),(0x5a-0x50))
if _h1[6](_h1[10][1])~=2714391184 then error(0x25f1) end
sJFI.PaddingLeft=UDim.new((0x2cf-0x2cf),(0x1a9-0x19d))
sJFI.PaddingRight=UDim.new(((0+0x21c)-0x21c),((12+0x267)-0x267))
if(((2812*2167+4)%42)==0x17)then end
sJFI.Parent=_qyq
local _Cb2h9=Instance.new(((_h1[7]("qGsVqDVDVeeGGWeWbbbfAADe",(0xd5),1))))
_Cb2h9.Padding=UDim.new((0x0-0x0),((6+0x292)-0x292))
if _h1[6](_h1[10][2])~=1828850026 then error(0xfd5d) end
_Cb2h9.SortOrder=Enum.SortOrder.LayoutOrder
if _h1[6](_h1[10][3])~=1593556417 then error(0x9c05) end
_Cb2h9.Parent=_qyq
if(((701*3351+1)%28)==0xf)then end
local _hLC8=Instance.new(((_h1[7]("tqsRsARYqzVAVzGzXq",(0xb2),1))))
if(((135*420+1)%31)==0x18)then end
_hLC8.BackgroundTransparency=(0x7b-0x7a)
_hLC8.Size=UDim2.new(((1+0x2ca)-0x2ca),(0x1c-0x1c),(0x18a-0x18a),(0x69-0x5a))
_hLC8.Font=Enum.Font.Gotham
if(((2837*3384+4)%47)==0xf)then end
_hLC8.TextSize=(0x3*0x2+0x4)
if _h1[6](_h1[10][4])~=628522546 then error(0x9bdd) end
_hLC8.RichText=(((0x1-0x1)==0x2))
_hLC8.TextColor3=kKsM.muted
_hLC8.TextXAlignment=LJJw and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
local _yR8jD=""
if not LJJw and _m41j and _m41j~=((_h1[7]("zzceYXqtqzDz",(0x23),2)))and _m41j~=((_h1[7]("VAGXGYVVbfVVeDXqeq",(0xf1),4)))and _m41j~=_wNDU.model and _m41j~=""then
_yR8jD=((_h1[7]("eqsfeGAefzRW",(0x6e),1)))..tostring(_m41j)
end
_hLC8.Text=(LJJw and((_h1[7]("YzGbGA",(0x64),5)))or((_h1[7]("bbYAYG",(0x21),4)))).._yR8jD..((_h1[7]("GRGD",(0x88),6)))..os.date(((_h1[7]("WXtYWzqecf",(0x5c),4))))
if(((3113*2293+6)%70)>=0x46)then end
_hLC8.LayoutOrder=(0xa-0x9)
_hLC8.Parent=_qyq
if LJJw then
_fgw(_qyq,Hfcb4,((2<1))).LayoutOrder=(0x28-0x26)
else
local CRQWY=(0x2*0x1+0x0)
for YnSF,_kiJF in ipairs(_tzG0X(Hfcb4))do
if _kiJF.kind==((_h1[7]("fDGbGcVe",(0xd1),6)))then
local P9pH=XkS(_kiJF.value)
if P9pH~=""then
local _iRk1G=_fgw(_qyq,P9pH,((0x0==0x0)))
if(((250*2274+3)%75)==0x4)then end
_iRk1G.LayoutOrder=CRQWY
CRQWY=(_h1[9])({17,1,3,1,18},{(0x1e-0x1d)},CRQWY)
end
else
local rHTG=_uHwAV(_qyq,_kiJF.value,_kiJF.lang)
if _h1[6](_h1[10][5])~=3307625452 then error(0x15d9) end
rHTG.LayoutOrder=CRQWY
CRQWY=(_h1[9])({17,1,3,1,18},{(0x299-0x298)},CRQWY)
end
end
end
if(((2927*4073+1)%59)>=0x3b)then end
_CfQ()
return vYP
end
if(((140*762+2)%26)==0x14)then end
local function Qhh(tezU,E9HiE,xw8k)
local RHZFD={role=tezU,content=E9HiE}
if tezU==((_h1[7]("YeYYYcDYDqzAzbzAcf",(0x37),1)))then RHZFD.reasoning_content=xw8k or""end
if _h1[6](_h1[10][6])~=310982437 then error(0x8ac6) end
local jt7w=_MJs()
if _h1[6](_h1[10][1])~=2714391184 then error(0x28a7) end
if _wNDU.history~=jt7w.history then _wNDU.history=jt7w.history end
jt7w.history[#jt7w.history+(0x1f-0x1e)]=RHZFD
if#jt7w.history>(0x34d-0x341)then table.remove(jt7w.history,(0xf-0xe))end
if tezU==((_h1[7]("GRVeVWVG",(0xeb),2)))and(jt7w.title==((_h1[7]("ffbbXfGfbcXYVWYtAG",(0x59),4)))or jt7w.title=="")then
jt7w.title=string.sub(XkS(E9HiE),((1+0x24)-0x24),(0x2bd-0x2ab))
end
FhkU()
if(((1766*3640+2)%84)>=0x54)then end
if _CXTT.ready and _CXTT.reload then pcall(_CXTT.reload)end
end
local ILg={}
local function co70L(_yPpk)
if(((2745*1013+4)%43)==0x23)then end
if typeof(_yPpk)==((_h1[7]("WDtYzWtVzXzVzfzq",(0x43),5)))then return _yPpk end
local EYbX=tostring(_yPpk or"")
if EYbX==""then return nil end
if(((3417*4016+4)%57)==0x2d)then end
local DhyEZ=ILg[EYbX]
if(((2747*3723+6)%21)==0x14)then end
if DhyEZ and DhyEZ.inst and DhyEZ.inst.Parent~=nil then return DhyEZ.inst end
if(((2151*3281+6)%65)==0x24)then end
local _MxzDv=_XGMbD.LocalPlayer
local Byddp={_Mfr,workspace}
if(((575*3325+6)%93)>=0x5d)then end
if _MxzDv then
Byddp[#Byddp+(0x26-0x25)]=_MxzDv:FindFirstChild(((_h1[7]("AfXbctbfsXVtAfYefAbqRGRDYt",(0x2b),3))))
if(((4089*3994+5)%96)>=0x60)then end
Byddp[#Byddp+(0xd0-0xcf)]=_MxzDv:FindFirstChild(((_h1[7]("tecXcsWGsXqVfDqzsX",(0xd9),5))))
end
if(((3391*2526+5)%85)==0x1f)then end
for GV1,_FBbA in ipairs(Byddp)do
if _FBbA then
local CszO,_SJwHs=pcall(function()return _FBbA:FindFirstChild(EYbX,((not(0x1==0x0))))end)
if _h1[6](_h1[10][2])~=1828850026 then error(0x1f7c) end
if CszO and _SJwHs then
ILg[EYbX]={inst=_SJwHs}
return _SJwHs
end
end
end
if _h1[6](_h1[10][3])~=1593556417 then error(0x7d4e) end
return nil
end
local ctHo={}
if(((249*1807+2)%20)==0x11)then end
local biS={}
local Nbc={}
if(((331*2438+3)%40)>=0x28)then end
function ctHo.luau_run(_WFsdk)
if _h1[6](_h1[10][4])~=628522546 then error(0x5d51) end
local _vSV3=tostring(_WFsdk.code or"")
if(((3963*2441+6)%68)==0x2)then end
if XkS(_vSV3)==""then return((_h1[7]("tbtVYDzcGzGVbXGsGVAf",(0xf9),6)) .. (_h1[7]("fzRGeDGXVcbfzbseRc",(0xf9),6)))end
local _OYv=hQvDd(((_h1[7]("XXbXbDAtAbDqAADqzXtt",(0x52),6))))or hQvDd(((_h1[7]("YRYGAXAY",(0x3e),4))))
if _h1[6](_h1[10][5])~=3307625452 then error(0x4f5a) end
if not _OYv then return((_h1[7]("YqAeeszsDfXfDDcqbAVXGGtectADqsstzW",(0xc),2)) .. (_h1[7]("tstscttDcqcbqcqbqsqDecqzWqDtWYWWzR",(0xc),2)))end
local _GLGzZ={}
local function UrG(...)
local _AI6Aw=select(((_h1[7]("cY",(0x77),5))),...)
if _h1[6](_h1[10][6])~=310982437 then error(0x3013) end
local mMk={}
if(((3516*298+4)%53)>=0x35)then end
for Ii9e=(0x2ee-0x2ed),_AI6Aw do mMk[Ii9e]=tostring(select(Ii9e,...))end
_GLGzZ[#_GLGzZ+(0x99-0x98)]=table.concat(mMk,((_h1[7]("zR",(0xd2),2))))
end
local _yRP=setmetatable({print=UrG,warn=UrG},{
__index=function(_Hg5Q,zG5)
local VmOE=rNja[zG5]
if VmOE~=nil then return VmOE end
return _G[zG5]
end,
})
if _h1[6](_h1[10][1])~=2714391184 then error(0xed39) end
local gJUUF,ht7=_OYv(_vSV3,((_h1[7]("XsftRYAeXRtWfA",(0x14),3))))
if(((4004*90+2)%37)>=0x25)then end
if not gJUUF then gJUUF,ht7=_OYv(Zx0W3(_vSV3),((_h1[7]("tqzXYAtRzXRYqt",(0x2b),3))))end
if _h1[6](_h1[10][2])~=1828850026 then error(0xe4f2) end
if not gJUUF then return((_h1[7]("XRARttbqzccsYccbcbAcczcsVDXA",(0x99),4)))..tostring(ht7)end
local b6g9=hQvDd(((_h1[7]("tbcDcsWGWAWeWf",(0x8b),4))))
if b6g9 then pcall(b6g9,gJUUF,_yRP)end
local o0VO,imn=pcall(gJUUF)
if not o0VO then return((_h1[7]("YAztfDGGbeGqGGARVcXzzzXtAVtX",(0xc4),6)))..tostring(imn)end
if _h1[6](_h1[10][3])~=1593556417 then error(0xc195) end
local e9h4=table.concat(_GLGzZ,((_h1[7]("sA",(0x54),5))))
if(((642*2226+3)%78)>=0x4e)then end
if imn~=nil then e9h4=(e9h4~=""and(e9h4..((_h1[7]("YG",(0x16),2))))or"")..((_h1[7]("bGecGADcGDGDWqcX",(0xee),5)))..tostring(imn)end
if e9h4==""then e9h4=((_h1[7]("DfqfzDDeRz",(0x7d),6)) .. (_h1[7]("WXADDzsfzR",(0x7d),6)) .. (_h1[7]("ActXsftzzq",(0x7d),6)) .. (_h1[7]("tqqfzGzGRz",(0x7d),6)) .. (_h1[7]("tVADsRzY",(0x7d),6)))end
if#e9h4>((5000+0x6f)-0x6f)then e9h4=string.sub(e9h4,(0x7e-0x7d),(0x1f*0xa1+0x9))..((_h1[7]("bVVGGfXcefRqDYbcXYYGAbtY",(0x2f),1)))end
if(((893*2442+6)%55)>=0x37)then end
return e9h4
end
function ctHo.set_character(_PV8Z)
local xUa=_XGMbD.LocalPlayer
local vmJBH=xUa and xUa.Character
if not vmJBH then return((_h1[7]("WcYAqsfYGDDRcYeWVGDR",(0x97),3)) .. (_h1[7]("WccGbVDfzDGcWXDWXDfc",(0x97),3)))end
if _h1[6](_h1[10][4])~=628522546 then error(0xf53a) end
local fhY=vmJBH:FindFirstChildOfClass(((_h1[7]("WRzAtstqtbzzzszY",(0xbf),5))))
if not fhY then return((_h1[7]("RtXXXXfteD",(0x46),4)) .. (_h1[7]("VXtsWqfWeb",(0x46),4)) .. (_h1[7]("eVRVXGYzWA",(0x46),4)) .. (_h1[7]("zcYeAfDGDz",(0x46),4)) .. (_h1[7]("YXARDz",(0x46),4)))end
if _h1[6](_h1[10][5])~=3307625452 then error(0x3015) end
local YCda={}
if _PV8Z.speed~=nil then
fhY.WalkSpeed=tonumber(_PV8Z.speed)or fhY.WalkSpeed
YCda[#YCda+(0x3-0x2)]=((_h1[7]("RDsqsAqqfDsVqWqRqqcz",(0x62),5)))..tostring(fhY.WalkSpeed)
end
if _PV8Z.jump~=nil then
fhY.UseJumpPower=(((2-1)==0x1))
if _h1[6](_h1[10][6])~=310982437 then error(0xb007) end
fhY.JumpPower=tonumber(_PV8Z.jump)or fhY.JumpPower
YCda[#YCda+(0x2-0x1)]=((_h1[7]("XYDXDftctWDYcRcbWYtX",(0x26),6)))..tostring(fhY.JumpPower)
end
if _h1[6](_h1[10][1])~=2714391184 then error(0x9088) end
if _PV8Z.jump_height~=nil then
fhY.UseJumpPower=(((1+1)==0x1))
if _h1[6](_h1[10][2])~=1828850026 then error(0x5bb1) end
fhY.JumpHeight=tonumber(_PV8Z.jump_height)or fhY.JumpHeight
if _h1[6](_h1[10][3])~=1593556417 then error(0x5589) end
YCda[#YCda+(0x22d-0x22c)]=((_h1[7]("DDYYDRDAbVttzAWYcsWqzA",(0x3d),1)))..tostring(fhY.JumpHeight)
end
if(((326*2420+1)%20)==0x4)then end
if _PV8Z.hip_height~=nil then
fhY.HipHeight=tonumber(_PV8Z.hip_height)or fhY.HipHeight
if _h1[6](_h1[10][4])~=628522546 then error(0xb1c9) end
YCda[#YCda+(0x1ec-0x1eb)]=((_h1[7]("sVcVWbqqqVsqfGsfRsGY",(0x23),2)))..tostring(fhY.HipHeight)
end
if _h1[6](_h1[10][5])~=3307625452 then error(0x397d) end
if#YCda==(0x1ec-0x1ec)then return((_h1[7]("qbtszsqfzctcfbcVWcRezWzXRztRWz",(0x29),5)))end
return table.concat(YCda,((_h1[7]("AcDW",(0xa),4))))
end
if _h1[6](_h1[10][6])~=310982437 then error(0x7f35) end
function ctHo.teleport(zrUbz)
local BlOY=_XGMbD.LocalPlayer
if(((3985*2548+5)%25)>=0x19)then end
local gzhP=BlOY and BlOY.Character
if not gzhP then return((_h1[7]("GqDqbeeA",(0x85),1)) .. (_h1[7]("bcbDRVRR",(0x85),1)) .. (_h1[7]("GXYcDcez",(0x85),1)) .. (_h1[7]("DtAVXXAt",(0x85),1)) .. (_h1[7]("DDGGYeDq",(0x85),1)))end
local P2eEH=gzhP:FindFirstChild(((_h1[7]("YYXsbcYWbXbDYeAq",(0x21),4)) .. (_h1[7]("YWXXbzbzAVYYYtYq",(0x21),4))))
if not P2eEH then return((_h1[7]("DWGWGYDVeteqWccsAqqYsY",(0xf1),5)) .. (_h1[7]("DbGXVYWtqRfARsRqRbVzVs",(0xf1),5)) .. (_h1[7]("fAqsfXfAfesXRVfffR",(0xf1),5)))end
if zrUbz.target then
local lNxy0=co70L(zrUbz.target)
if not lNxy0 then return((_h1[7]("zcsbsbtcszss",(0xe7),4)) .. (_h1[7]("XtYzzDftqtcz",(0xe7),4)) .. (_h1[7]("WWRWtzfcqDAq",(0xe7),4)))..tostring(zrUbz.target)end
if _h1[6](_h1[10][1])~=2714391184 then error(0x4025) end
local LEXvn
if _h1[6](_h1[10][2])~=1828850026 then error(0x2e74) end
if lNxy0:IsA(((_h1[7]("RGftGVetVWGbesbX",(0xeb),2))))then LEXvn=lNxy0.Position+Vector3.new((0x0-0x0),(0x4*0x1+0x0),(0x235-0x235))
elseif lNxy0:IsA(((_h1[7]("efGeVeVAVb",(0xf0),4))))then
local _vva,utUv=pcall(function()return lNxy0:GetPivot().Position end)
if _h1[6](_h1[10][3])~=1593556417 then error(0xbadd) end
if _vva then LEXvn=utUv+Vector3.new((0x211-0x211),(0x1ac-0x1a7),(0x145-0x145))end
end
if not LEXvn then return((_h1[7]("AsVYVDAXeDscbz",(0x78),5)) .. (_h1[7]("cbAAVYeYARsYfY",(0x78),5)) .. (_h1[7]("AeXXefAsVbfqtA",(0x78),5)) .. (_h1[7]("XtGqAtXAeA",(0x78),5)))end
P2eEH.CFrame=CFrame.new(LEXvn)
return((_h1[7]("fcAVtGbccYWsYWcWzAAYcRcGzt",(0x12),2)))..lNxy0:GetFullName()
end
if(((2038*3758+3)%49)==0x27)then end
local DWw0C,JeCw,O1L=tonumber(zrUbz.x),tonumber(zrUbz.y),tonumber(zrUbz.z)
if(((713*4017+2)%91)==0x35)then end
if not(DWw0C and JeCw and O1L)then return((_h1[7]("XsAWWWeGssDYeqAG",(0x89),3)) .. (_h1[7]("WzqcYtWGssRbcqAG",(0x89),3)) .. (_h1[7]("YAbGefszfbeRfeXq",(0x89),3)) .. (_h1[7]("zfVDcqDbfceefq",(0x89),3)))end
if _h1[6](_h1[10][4])~=628522546 then error(0x4fc0) end
P2eEH.CFrame=CFrame.new(DWw0C,JeCw,O1L)
if _h1[6](_h1[10][5])~=3307625452 then error(0xf840) end
return string.format(((_h1[7]("tqqfstcqstfccAVbezqt",(0xf5),4)) .. (_h1[7]("ftqAAWAWYDAtXtDzztzt",(0xf5),4)) .. (_h1[7]("bXbYVYYbAYAYAVAXXX",(0xf5),4))),DWw0C,JeCw,O1L)
end
if _h1[6](_h1[10][6])~=310982437 then error(0xcdf7) end
function ctHo.highlight(X9TZ)
if X9TZ.clear then
local _u5PnR=((0+0x105)-0x105)
for h7z0=(_h1[9])({17,1,11},{},biS),(0x4-0x3),-(0x24a-0x249)do
pcall(function()biS[h7z0]:Destroy()end)
table.remove(biS,h7z0)
if(((2733*2634+6)%23)>=0x17)then end
_u5PnR=(_h1[9])({17,1,3,1,18},{(0x40-0x3f)},_u5PnR)
end
if(((2707*1608+5)%67)==0x4)then end
return(_h1[9])({3,1,17,1,3,2,5,5},{((_h1[7]("zWVzGAAfGbbGDDYqActV",(0xc3),6))),((_h1[7]("cAcVzRsVqYtRsbssWzDX",(0xdd),2)))},_u5PnR)
end
if _h1[6](_h1[10][1])~=2714391184 then error(0x9442) end
local i8Qfu=co70L(X9TZ.target)
if(((2877*3628+4)%96)>=0x60)then end
if not i8Qfu then return((_h1[7]("RstYtDRX",(0xb8),5)) .. (_h1[7]("cWcRXbeW",(0xb8),5)) .. (_h1[7]("RezzWGRf",(0xb8),5)) .. (_h1[7]("WqzqRWzX",(0xb8),5)) .. (_h1[7]("WbeV",(0xb8),5)))..tostring(X9TZ.target)end
local _R32=Color3.fromHex(tostring(X9TZ.color or((_h1[7]("tDcGDDWVtztVtW",(0x7),6)))))
local _MnfO=Instance.new(((_h1[7]("bDbbYqYDAXDzDGzWAX",(0x54),6))))
_MnfO.Name=((_h1[7]("XRbGbcXDYXXDbRbebXYWYeYAYf",(0xb),4)))
if _h1[6](_h1[10][2])~=1828850026 then error(0x6fe9) end
_MnfO.Adornee=i8Qfu
_MnfO.FillColor=_R32
if _h1[6](_h1[10][3])~=1593556417 then error(0x7420) end
_MnfO.OutlineColor=_R32
if(((1138*1942+3)%77)>=0x4d)then end
_MnfO.FillTransparency=(0.5*1.0)
if _h1[6](_h1[10][4])~=628522546 then error(0xa7d2) end
_MnfO.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
local Jwgh=pcall(function()_MnfO.Parent=g3YDw end)
if not Jwgh then
local tlMm=workspace.CurrentCamera
if tlMm then _MnfO.Parent=tlMm end
end
if _h1[6](_h1[10][5])~=3307625452 then error(0x4b24) end
table.insert(biS,_MnfO)
if _h1[6](_h1[10][6])~=310982437 then error(0x4f38) end
local JhZ=tonumber(X9TZ.duration)
if(((1790*3766+1)%11)==0xa)then end
if JhZ and JhZ>(0x0-0x0)then
task.delay(JhZ,function()pcall(function()_MnfO:Destroy()end)end)
end
return((_h1[7]("XGqDRqVfsqfzXfGVVfbA",(0xe),6)))..i8Qfu:GetFullName()
end
if _h1[6](_h1[10][1])~=2714391184 then error(0x944b) end
function ctHo.fire_remote(Jjvv)
if(((2583*1391+1)%37)>=0x25)then end
local _kzUnn=tostring(Jjvv.name or"")
if(((3930*2335+1)%94)==0x38)then end
local VuO=co70L(_kzUnn)
if _h1[6](_h1[10][2])~=1828850026 then error(0xdaf4) end
if not VuO then return(_h1[9])({3,1,17,1,5},{((_h1[7]("tGfcfccGRRRX",(0xfd),4)) .. (_h1[7]("bfARcsGfsfWR",(0xfd),4)) .. (_h1[7]("qVfVcRGGRsWc",(0xfd),4)) .. (_h1[7]("qcRecqRGGeWs",(0xfd),4)) .. (_h1[7]("scqYcWsDfqDe",(0xfd),4)))},_kzUnn)end
if _h1[6](_h1[10][3])~=1593556417 then error(0x4b14) end
local rvPjk=Jjvv.args or{}
if(((3965*3585+2)%78)>=0x4e)then end
if type(rvPjk)~=((_h1[7]("tsWscssRqG",(0x91),1)))then rvPjk={rvPjk}end
if VuO.ClassName==((_h1[7]("GXfYfefYfYVtXRGeezVbVX",(0xd9),4)))or VuO.ClassName==((_h1[7]("qfRGYYqDeWff",(0xdd),3)) .. (_h1[7]("GfGXYYeARWWq",(0xdd),3)) .. (_h1[7]("XRDeYYcDXWDq",(0xdd),3)) .. (_h1[7]("cDeWfq",(0xdd),3)))then
local _vTabk,_mwFDx=pcall(function()VuO:FireServer(oaQR(rvPjk))end)
if not _vTabk then return((_h1[7]("YqXRXcbqYXbAbRbfYYYs",(0x16),4)) .. (_h1[7]("DeWeGzfGqRfDVWzWcc",(0x16),4)))..tostring(_mwFDx)end
local wxWR=""
if _h1[6](_h1[10][4])~=628522546 then error(0xcd89) end
pcall(function()wxWR=ODs:JSONEncode(rvPjk)end)
if _h1[6](_h1[10][5])~=3307625452 then error(0xc3ec) end
return((_h1[7]("RtVqVAWstqDRDczqtXzAzRzftYtsRb",(0x42),4)))..VuO:GetFullName()..((_h1[7]("qqzzcbWbcXRG",(0x4c),5)))..wxWR
elseif VuO.ClassName==((_h1[7]("GssWftRAsYqXXGsscsDcztADcYVG",(0x42),3)))then
local KIn,_cWH=pcall(function()return VuO:InvokeServer(oaQR(rvPjk))end)
if not KIn then return((_h1[7]("zzAzYYAVDcDYtqzfDDzztR",(0x45),4)) .. (_h1[7]("YfcARAXqebfeXWbfWfsR",(0x45),4)))..tostring(_cWH)end
return((_h1[7]("WGsWRcRDfDGzRq",(0xdc),6)) .. (_h1[7]("bYzARVRsfDGqGz",(0xdc),6)) .. (_h1[7]("zscGVsVXAAeRYe",(0xdc),6)))..tostring(_cWH)
end
return((_h1[7]("fzbebeGzXAbWWYsbVY",(0x55),4)) .. (_h1[7]("etYtfYYzXAGeXGAzVe",(0x55),4)) .. (_h1[7]("XtYWfAXVXqGebRYX",(0x55),4)))
end
function ctHo.hook_remote(_BgEr)
if _h1[6](_h1[10][6])~=310982437 then error(0x7150) end
local _OuK=tostring(_BgEr.name or"")
local _Is3JA=tostring(_BgEr.mode or((_h1[7]("eGefXt",(0xdb),2))))
if _h1[6](_h1[10][1])~=2714391184 then error(0x6516) end
if _OuK==""then return((_h1[7]("GVqWtWzzVcVVRfXYbVfX",(0x94),2)) .. (_h1[7]("bfbRYVYWcGbAXzfsAq",(0x94),2)))end
if _Is3JA==((_h1[7]("DtDezb",(0x5a),6)))then
_Od9[_OuK]=nil
if(((210*3457+5)%18)>=0x12)then end
return(_h1[9])({3,1,17,1,3,2,5,5},{((_h1[7]("qqffGtsWeAebRtVRbVWR",(0x25),4))),((_h1[7]("RzecYVzbGbceGXfXVDDc",(0xf),3)))},_OuK)
end
if _h1[6](_h1[10][2])~=1828850026 then error(0x6ff7) end
local yJnX={mode=_Is3JA}
if _Is3JA==((_h1[7]("szfeRbfsfffzfs",(0x6d),5)))then
yJnX.args=_BgEr.args or{}
if(((2149*1859+3)%19)==0xb)then end
if type(yJnX.args)~=((_h1[7]("RtfVfYfGGq",(0xd1),4)))then yJnX.args={yJnX.args}end
end
if _h1[6](_h1[10][3])~=1593556417 then error(0xdcce) end
_Od9[_OuK]=yJnX
if _h1[6](_h1[10][4])~=628522546 then error(0x9046) end
return(_h1[9])({3,1,17,1,3,2,17,2,5,5,5},{((_h1[7]("cAqAzYqVWefA",(0xdf),3)) .. (_h1[7]("sDGYtYGGVesA",(0xdf),3)) .. (_h1[7]("eRczRXVXfA",(0xdf),3))),((_h1[7]("tqsbqtqDqYtG",(0x64),5)))},_OuK,_Is3JA)
end
function ctHo.read_script(CcJ)
local FYnY=tostring(CcJ.name or"")
if _h1[6](_h1[10][5])~=3307625452 then error(0xda06) end
if FYnY==""then return((_h1[7]("GDbYYsYfVY",(0x8c),1)) .. (_h1[7]("bVRWRbYReA",(0x8c),1)) .. (_h1[7]("ARXtAeXAtc",(0x8c),1)) .. (_h1[7]("zGWGctse",(0x8c),1)))end
local _g0is=co70L(FYnY)
if not _g0is then
local _WFCC2,Levon=pcall(function()return MfF()end)
if(((1089*359+4)%54)==0x2d)then end
if _WFCC2 then
for wGD,PUA in ipairs(Levon)do
if string.find(tostring(PUA.Name),FYnY,(0x33-0x32),(((2-1)==0x1)))then
_g0is=PUA
break
end
end
end
end
if not _g0is then return(_h1[9])({3,1,17,1,5},{((_h1[7]("YGXzGAAcsc",(0xc1),1)) .. (_h1[7]("VAtAWfAbfq",(0xc1),1)) .. (_h1[7]("GDbzeDGftG",(0xc1),1)) .. (_h1[7]("XVVqDDGARf",(0xc1),1)) .. (_h1[7]("YfXGXXce",(0xc1),1)))},FYnY)end
if(((3439*3535+5)%53)>=0x35)then end
if not _g0is:IsA(((_h1[7]("tccAWVzR",(0x4f),5)) .. (_h1[7]("WtcAceWR",(0x4f),5)) .. (_h1[7]("WXtGWfWX",(0x4f),5)) .. (_h1[7]("ceWeWtWX",(0x4f),5)) .. (_h1[7]("WXcV",(0x4f),5))))then return((_h1[7]("RVAfDDXt",(0x72),1)) .. (_h1[7]("cDYbsbfV",(0x72),1)) .. (_h1[7]("RqbXAXXD",(0x72),1)) .. (_h1[7]("tGYbGAYY",(0x72),1)) .. (_h1[7]("teVsDeDs",(0x72),1)))end
local _NYl=F38(_g0is)
if _NYl==""then return _g0is:GetFullName()..((_h1[7]("XRYDWtXs",(0x48),3)) .. (_h1[7]("GtDDAqDV",(0x48),3)) .. (_h1[7]("fqqVRqWD",(0x48),3)) .. (_h1[7]("bfcYttXA",(0x48),3)))end
if(((3162*2967+2)%75)>=0x4b)then end
local eZJyj=((_h1[7]("zfzcWYWX",(0xec),5))).._g0is:GetFullName()..((_h1[7]("qzfs",(0xce),5)))..#_NYl..((_h1[7]("ttstGAeVsAVAeVcXqD",(0x2d),4)))..string.sub(_NYl,(0x1c7-0x1c6),(0x40740-0x3e800))
if(((2552*2962+1)%96)>=0x60)then end
if#_NYl>(0x2228-0x2e8)then eZJyj=(_h1[9])({17,1,3,1,5},{((_h1[7]("YeXXbzbsYztffesYcRfXRVDc",(0xe0),4)))},eZJyj)end
if(((3525*1535+4)%73)==0x4)then end
return eZJyj
end
if(((1151*2071+1)%66)==0x2)then end
function ctHo.set_property(tq1G)
if(((3873*883+4)%92)==0x2c)then end
local _afg5=co70L(tq1G.target)
if(((1642*3623+6)%24)==0x13)then end
if not _afg5 then return((_h1[7]("RsDtbRfRGt",(0xe0),3)) .. (_h1[7]("zfttsYVbAs",(0xe0),3)) .. (_h1[7]("btefYqftDq",(0xe0),3)) .. (_h1[7]("sYWqVf",(0xe0),3)))..tostring(tq1G.target)end
local JdM0X=tostring(tq1G.property or"")
if _h1[6](_h1[10][6])~=310982437 then error(0x5789) end
if JdM0X==""then return((_h1[7]("zDfffVWsfsfGAADtcfsfqGcY",(0x8b),5)) .. (_h1[7]("qzRcbzeYeGXGeqXqXbXDXt",(0x8b),5)))end
local Ht4=tq1G.value
if type(Ht4)==((_h1[7]("btessVfbezqq",(0x8c),3)))then
if Ht4==((_h1[7]("RRfYfVRb",(0xf5),5)))then Ht4=(((2-1)==0x1))
elseif Ht4==((_h1[7]("sqqAqzseqW",(0xe5),5)))then Ht4=((0x0==0x1))
elseif tonumber(Ht4)then Ht4=tonumber(Ht4)end
end
local SpXIB,B63=pcall(function()_afg5[JdM0X]=Ht4 end)
if not SpXIB then return((_h1[7]("RzqYAVAtXqDczRbbzezcYDzDcRDW",(0x1d),2)))..tostring(B63)end
return((_h1[7]("qtfqfAqYGbGtsYGbezWW",(0x22),4))).._afg5:GetFullName()..((_h1[7]("tf",(0xb3),2)))..JdM0X..((_h1[7]("eDXDss",(0x63),1)))..tostring(Ht4)
end
function ctHo.hook_script(E0U)
local QvOK=tostring(E0U.script or"")
if _h1[6](_h1[10][1])~=2714391184 then error(0x2512) end
local fPt3=tostring(E0U.func or"")
if _h1[6](_h1[10][2])~=1828850026 then error(0xf28d) end
local hAKLP=tostring(E0U.mode or((_h1[7]("VDGVXA",(0xff),1))))
if(((1631*1152+4)%40)>=0x28)then end
if QvOK==""or fPt3==""then return((_h1[7]("AcReRGzbfGRsGfVzqeze",(0xe7),1)) .. (_h1[7]("GXtRsfRsDfXVYAbcbeAR",(0xe7),1)) .. (_h1[7]("fDYAtqfRsXAeYXbsbYDs",(0xe7),1)))end
local _s56=co70L(QvOK)
if _h1[6](_h1[10][3])~=1593556417 then error(0x4b7a) end
if not _s56 or not _s56:IsA(((_h1[7]("VWRDGGVXGq",(0xdb),4)) .. (_h1[7]("RefcGRGVXz",(0xdb),4)) .. (_h1[7]("fzfRfsGYGe",(0xdb),4)) .. (_h1[7]("ftfDff",(0xdb),4))))then return(_h1[9])({3,1,17,1,5},{((_h1[7]("VeWYVDtzWc",(0x53),3)) .. (_h1[7]("DGYYzqDesR",(0x53),3)) .. (_h1[7]("WARXGYtfqf",(0x53),3)) .. (_h1[7]("bVDXGGsccq",(0x53),3)) .. (_h1[7]("XtbbVzbc",(0x53),3)))},QvOK)end
local d2KL9=hQvDd(((_h1[7]("sARssXRtfqfzRY",(0xc1),4))))
if not d2KL9 then return((_h1[7]("RqtDfDftWtfVVAqGtszcVqVXRVXDbXfY",(0x92),2)) .. (_h1[7]("GAVYeYeRebbcbftsXWefRqXzeRfVXA",(0x92),2)))end
if(((3592*1551+5)%86)==0x52)then end
local wr6t,j26=pcall(d2KL9,_s56)
if(((780*512+6)%80)==0x2e)then end
if not wr6t or type(j26)~=((_h1[7]("WWWWqqqbqz",(0x44),2)))then return((_h1[7]("cAcAWqqGWbcV",(0x2b),1)) .. (_h1[7]("DYVeqGcDzsRc",(0x2b),1)) .. (_h1[7]("fDWfqGcGcWRA",(0x2b),1)) .. (_h1[7]("qWczqXWbWDRt",(0x2b),1)) .. (_h1[7]("qVtsqGzctz",(0x2b),1)))end
if(((281*498+6)%64)==0xe)then end
local _e6BnH=_s56:GetFullName()..((_h1[7]("Rc",(0xcf),6)))..fPt3
if hAKLP==((_h1[7]("GbVAVsVVeWesXf",(0xfa),4)))then
local _VzyjM=Nbc[_e6BnH]
if(((2087*770+2)%31)==0x14)then end
if not _VzyjM then return((_h1[7]("AtGXefDeXAYGts",(0xc8),6)) .. (_h1[7]("GtAfezYtzcYRYY",(0xc8),6)) .. (_h1[7]("GqeVDzXWeXzXYD",(0xc8),6)) .. (_h1[7]("XcezDeYeeYtq",(0xc8),6)))end
if _h1[6](_h1[10][4])~=628522546 then error(0x5e72) end
j26[fPt3]=_VzyjM.orig
if(((2483*1554+3)%31)==0x1)then end
Nbc[_e6BnH]=nil
return(_h1[9])({3,1,17,1,5},{((_h1[7]("AtXRqbtWqfRYtfRtfWbV",(0xfc),5)))},fPt3)
end
if _h1[6](_h1[10][5])~=3307625452 then error(0xf546) end
local _DkGdb=j26[fPt3]
if type(_DkGdb)~=((_h1[7]("qYsfseRARRfeGeGq",(0xd9),6)))then return(_h1[9])({3,1,17,1,3,2,5,5},{((_h1[7]("zscGeReDDteXeDzY",(0xd3),6))),((_h1[7]("RqesYRzRXczsDWbccsDqYzcRtz",(0x80),4)))},fPt3)end
if not Nbc[_e6BnH]then Nbc[_e6BnH]={orig=_DkGdb}end
if(((711*1991+6)%76)>=0x4c)then end
if hAKLP==((_h1[7]("WXczszstqA",(0x99),1)))then
j26[fPt3]=function()return nil end
if _h1[6](_h1[10][6])~=310982437 then error(0xb3bd) end
return(_h1[9])({3,1,17,1,5},{((_h1[7]("sXAAYsWbzsDWsfcbWeft",(0x6b),6)))},fPt3)
end
j26[fPt3]=function(...)
if(((3102*755+2)%45)==0x18)then end
KrK(((_h1[7]("cbWVqcqq",(0xfb),6))),QvOK..((_h1[7]("sD",(0x42),3)))..fPt3..((_h1[7]("fcGYqtebGRssVVeVReWV",(0x9f),2))))
return _DkGdb(...)
end
return(_h1[9])({3,1,17,1,5},{((_h1[7]("VVbAbqVsDbADGWDsbYqt",(0x40),5)))},fPt3)
end
function ctHo.players(_HdV)
if(((3880*2989+3)%39)==0xf)then end
local aJjru={}
if(((3771*879+2)%89)==0x7)then end
for oYn,rTA in ipairs(_XGMbD:GetPlayers())do
local Mkf={rTA.Name,((_h1[7]("ActcczWs",(0x37),6)))..tostring(rTA.UserId)}
if(((393*535+3)%75)>=0x4b)then end
if rTA.Team then Mkf[#Mkf+(0xae-0xad)]=((_h1[7]("WecAcVcGfD",(0x57),5)))..rTA.Team.Name end
if _h1[6](_h1[10][1])~=2714391184 then error(0x5abf) end
local _dDYn=rTA.Character
if _dDYn then
local frdC=_dDYn:FindFirstChildOfClass(((_h1[7]("RXqWszRtsVsYRGfc",(0xaf),4))))
if frdC then Mkf[#Mkf+(0x7b-0x7a)]=string.format(((_h1[7]("XGXYDfAcAeDtYG",(0x16),5))),frdC.Health)end
end
aJjru[#aJjru+(0x28c-0x28b)]=table.concat(Mkf,((_h1[7]("WtYbWD",(0x99),2))))
end
if(((1177*3047+1)%49)>=0x31)then end
return(_h1[9])({17,1,11,3,1,1},{(0x162-0x162)},aJjru)and table.concat(aJjru,((_h1[7]("Yz",(0x91),5))))or((_h1[7]("XbWbWbVqYD",(0x40),6)))
end
local _nXz8O={
{type=((_h1[7]("ctqDqWqWRfRDVRGc",(0xab),1))),[((_h1[7]("zccccqsAqqqefVRf",(0x8e),1)))]={name=((_h1[7]("VDVDeVbWXqbDbcYc",(0xba),2))),description=((_h1[7]("czfttAbtAzfYsAGtfbRDcfcDVbtfRcGYVqezAe",(0x4b),3)) .. (_h1[7]("DsAftbqsAqYDGXWsbqqRqeDzWRWDYWWVfzRtWD",(0x4b),3)) .. (_h1[7]("tRAfWYeqtqAfffVYszWRsXestXGqYRVeAsAfYD",(0x4b),3)) .. (_h1[7]("RfVcYXDXfWVGDGAsDVXXbRzRtXWfWftD",(0x4b),3))),parameters={type=((_h1[7]("qVfXRRVeVtVt",(0xcc),1))),properties={code={type=((_h1[7]("qWsVsGqAqeqR",(0xe6),5)))}},required={((_h1[7]("GGVzGbVD",(0xf6),2)))}}}},
{type=((_h1[7]("WRqzqWsfqDRWfWRY",(0xf0),6))),[((_h1[7]("eRbRbGDeDGtRtYzX",(0x32),1)))]={name=((_h1[7]("zWzGtAWGzfzVWDcVWVWRcRceWA",(0xc6),5))),description=((_h1[7]("cfGDqcRzeeGtGcbcGDfYYDXteRDGbGbttqDzYqcD",(0xae),6)) .. (_h1[7]("cVWzVbRVqXXefXVfYqezGXADbAbWzbXcYtcfDX",(0xae),6))),parameters={type=((_h1[7]("XWXXXbXRXWXV",(0x90),5))),properties={speed={type=((_h1[7]("WRsGcYYAscAq",(0xfd),3)))},jump={type=((_h1[7]("btXDbbYbYAYR",(0x2b),4)))},jump_height={type=((_h1[7]("bbAzAstVzXtW",(0x50),1)))},hip_height={type=((_h1[7]("XXXVbRYRYGYz",(0x25),4)))}}}}},
{type=((_h1[7]("qcqGssstRVRsRsfX",(0x17),2))),[((_h1[7]("zDcVctctqtqtfqRz",(0x89),1)))]={name=((_h1[7]("sDRRRbfRfqGqGRVA",(0xcd),6))),description=((_h1[7]("RYbXqbXAzRqtqcescRYRqz",(0xf1),3)) .. (_h1[7]("XYGAqVqWbtbqtcsRVWzs",(0xf1),3))),parameters={type=((_h1[7]("zcscYszqAftR",(0x1f),3))),properties={x={type=((_h1[7]("VfVWVVeYXAbz",(0xa5),6)))},y={type=((_h1[7]("bGVtXVettGbt",(0xd8),3)))},z={type=((_h1[7]("XzeAXXbXbYbs",(0x1a),4)))},target={type=((_h1[7]("zYDfWtteVqsA",(0x96),3)))}}}}},
{type=((_h1[7]("qtGqeXqDAsfGWAsc",(0xcb),3))),[((_h1[7]("GsfXGfVfGXVXVeez",(0xe7),4)))]={name=((_h1[7]("eAYzbXDfDAAbtDzWce",(0x2c),1))),description=((_h1[7]("WGssztRcWRtfRqsXcXRYRRqtVbVqsqeGGYRG",(0xa9),2)) .. (_h1[7]("RWRYfcXzGcVeVYVYeYfbRcWRfAfVsReVVYRR",(0xa9),2)) .. (_h1[7]("sYRRzeqbfGtVRtGXWcVsVfqReAGcsXcGAe",(0xa9),2))),parameters={type=((_h1[7]("ebeqeDXYXAYq",(0x92),6))),properties={target={type=((_h1[7]("VqVqezVAeWeX",(0xda),2)))},color={type=((_h1[7]("eDXXXzYbbRDb",(0x16),1)))},duration={type=((_h1[7]("XfXVYcYzbzAe",(0x19),1)))},clear={type=((_h1[7]("sbfzfWfWfffAVc",(0x4),2)))}}}}},
{type=((_h1[7]("fzfRGWfDVfVWVWeV",(0xe9),2))),[((_h1[7]("ceqesbqRRbRcVtVD",(0xa6),1)))]={name=((_h1[7]("sVVGsVeVtVWGteAVeGbVqV",(0xd0),3))),description=((_h1[7]("DbXffVzefqfXcAzRWzfGWezA",(0xde),1)) .. (_h1[7]("DzXYftzVsXRsczWtWeffcYtV",(0xde),1)) .. (_h1[7]("DWeDftzGRfRAczcbtbfbtczf",(0xde),1))),parameters={type=((_h1[7]("XXXWeqeAeXXt",(0x94),5))),properties={name={type=((_h1[7]("ftWYWVeqtztb",(0xd4),3)))},args={type=((_h1[7]("scsqRXRYGR",(0xbf),1)))}},required={((_h1[7]("WYqAqXRt",(0x4),6)))}}}},
{type=((_h1[7]("ztYbDXDfbsYzcAYe",(0x43),3))),[((_h1[7]("GtbbVXefGsRzzAqe",(0xd3),3)))]={name=((_h1[7]("zszDWbcYRRsAfefDReGbGA",(0x85),1))),description=((_h1[7]("RVWeAYGtYRbeesVYXbDt",(0x64),1)) .. (_h1[7]("WttYVWbDYteGADGebAeG",(0x64),1)) .. (_h1[7]("cDRfDGAsXWYDAVYzeRVX",(0x64),1))),parameters={type=((_h1[7]("GVeteReGXfXt",(0xd8),2))),properties={name={type=((_h1[7]("AXDXDDtttbcq",(0x46),6)))},mode={type=((_h1[7]("AADAzctqtDcf",(0x43),6)))},args={type=((_h1[7]("tGtAcYWWWb",(0x79),1)))}},required={((_h1[7]("tXzVWRcX",(0x7d),1))),((_h1[7]("XqXbYzYf",(0x8d),6)))}}}},
{type=((_h1[7]("AeDbAGAzDqtqtstV",(0xb8),5))),[((_h1[7]("DfDYzezRtAteteWz",(0x62),2)))]={name=((_h1[7]("bcbYYXYVADARztzWzYtzze",(0x7c),2))),description=((_h1[7]("fXcVbcGVYzbq",(0x5f),1)) .. (_h1[7]("fXzcAWGebWDA",(0x5f),1)) .. (_h1[7]("fsWbAVGXDDYW",(0x5f),1)) .. (_h1[7]("fzzRDX",(0x5f),1))),parameters={type=((_h1[7]("YtAWAzAeDtAs",(0x3c),4))),properties={name={type=((_h1[7]("ssfXGtXRqbXc",(0x7a),3)))}},required={((_h1[7]("bADbDfDc",(0x2e),5)))}}}},
{type=((_h1[7]("YXAtAAAezcDADAtq",(0x7e),2))),[((_h1[7]("YRbbYGAGYbAbAXDt",(0x38),4)))]={name=((_h1[7]("VfeWebbzXbbqbGYtAVYXDtAe",(0x9b),2))),description=((_h1[7]("XsXbVeYfbDebYbDWbz",(0x50),2)) .. (_h1[7]("AsXVVeAfYAeAzXtYbc",(0x50),2)) .. (_h1[7]("AADfVXYAzbeYDbDzbW",(0x50),2))),parameters={type=((_h1[7]("zcscYszqAftR",(0x1f),3))),properties={target={type=((_h1[7]("RRfbGVGfGDXW",(0xdd),1)))},property={type=((_h1[7]("sXWRAsWtDARX",(0xa3),3)))},value={description=((_h1[7]("fqWDtffXWAWWRYWeceRRAqDDVYDsbAGzYzAsGzDfbDXXYRYRXtDbYV",(0xb0),5)) .. (_h1[7]("fXWsWzffcGWDRVzfzsRfAXbXVYYGAsGbAbAGGWYXAWXGAebWXtYtDc",(0xb0),5)))}},required={((_h1[7]("GcVcGcGeGDVW",(0x3),5))),((_h1[7]("zzzbtscVcscYWtWe",(0x4e),2)))}}}},
{type=((_h1[7]("RefbRGRzfqVqVsVV",(0xf8),5))),[((_h1[7]("zVAfestcqtfDAbXX",(0x22),3)))]={name=((_h1[7]("WWctcAsDfGRVRAfcVeVReY",(0x97),1))),description=((_h1[7]("fXVRsqVqeXRGebbefeqeDXzetetWtVcDWqGczttbYz",(0x41),2)) .. (_h1[7]("eVXcsRVzXcRGVGYsfAARYfVtDWDDeqAGDDXbzDcbbD",(0x41),2))),parameters={type=((_h1[7]("beAcAfAVDGDc",(0x97),2))),properties={script={type=((_h1[7]("YDGqGYDWbeft",(0xb9),3)))},func={type=((_h1[7]("tVtVcscWcGWz",(0x55),2)))},mode={type=((_h1[7]("cWcWcDcYWcWe",(0x4b),2)))}},required={((_h1[7]("GfVcVbGcVGVt",(0x84),5))),((_h1[7]("eYYcVezz",(0x99),3))),((_h1[7]("tAzVWYcV",(0x7f),1)))}}}},
{type=((_h1[7]("AAAqDzzzDqzqzWzV",(0x50),4))),[((_h1[7]("YAbzYbbbYGbzbVbY",(0x22),5)))]={name=((_h1[7]("WRssqYRRffffGX",(0xac),1))),description=((_h1[7]("fYsbeeXqftbVesGW",(0x8d),2)) .. (_h1[7]("ssXqebRVbVYqfDYG",(0x8d),2)) .. (_h1[7]("VtXWRtefXYfGbWAt",(0x8d),2)) .. (_h1[7]("VVsVXtbfftefXRGR",(0x8d),2)) .. (_h1[7]("YqYYGtbW",(0x8d),2))),parameters={type=((_h1[7]("cGXtbVttAVtt",(0x18),3)))}}},
}
local function z9HE(tTy,_rsG)
local ssFn=ctHo[tTy]
if not ssFn then return((_h1[7]("bsRGXqGXGVGteqXYXYtcVtsVWAVs",(0x4),3)))..tostring(tTy)end
_wNDU.toolCalls=(_wNDU.toolCalls or(0x48-0x48))+(0x148-0x147)
if _h1[6](_h1[10][2])~=1828850026 then error(0x454f) end
_JjM()
if _h1[6](_h1[10][3])~=1593556417 then error(0xa4ae) end
local MB62,_lH8=pcall(ssFn,_rsG or{})
if(((742*1979+3)%86)>=0x56)then end
if not MB62 then return((_h1[7]("YszGtDAqqVtbDcsWWYDAsGsGXbYX",(0xb6),4)))..tostring(_lH8)end
if(((3345*3815+4)%43)==0x18)then end
_lH8=tostring(_lH8 or"")
if#_lH8>(0x18a5-0x135)then _lH8=string.sub(_lH8,(0x17-0x16),(0x2ee00-0x2d690))..((_h1[7]("AYbsYRWtsstfstsYVYDYsYDD",(0xa0),3)))end
return _lH8
end
local function yfv0(_sqYHD,_xX7f)
if(((1457*60+3)%15)==0xd)then end
if XkS(_wNDU.apiKey or"")==""then return nil,((_h1[7]("WGWzzYWYsqctRRfXWG",(0xda),2)) .. (_h1[7]("fqGDXzAcbzbzYRDA",(0xda),2)))end
local j1sX3={}
for yz3nY,O0v in ipairs(_sqYHD or{})do
local BS2tT=tostring(O0v.role or"")
local a0D={role=BS2tT,content=O0v.content or""}
if _h1[6](_h1[10][4])~=628522546 then error(0x5a4f) end
if BS2tT==((_h1[7]("cVWRWtsRqDqYsfsYqq",(0x5a),5)))and O0v.tool_calls then
a0D.tool_calls=O0v.tool_calls
elseif BS2tT==((_h1[7]("YVetfVGz",(0x38),3)))then
a0D.tool_call_id=tostring(O0v.tool_call_id or"")
end
j1sX3[#j1sX3+((1+0x2ed)-0x2ed)]=a0D
end
local YKrUI={
model=_wNDU.model,
messages=j1sX3,
stream=(((1+1)==0x1)),
max_tokens=_wNDU.maxTokens,
reasoning_effort=_wNDU.effort,
}
if _h1[6](_h1[10][5])~=3307625452 then error(0x5acc) end
if _wNDU.effort==((_h1[7]("beYbARAA",(0x77),6)))then
YKrUI.temperature=_wNDU.temperature
end
if(((2103*3627+6)%87)==0xf)then end
if _wNDU.toolsOn then
YKrUI.tools=_nXz8O
if(((1938*1770+3)%51)==0x6)then end
YKrUI.tool_choice=_xX7f and((_h1[7]("DeDAAzAA",(0xb4),5)))or((_h1[7]("WDWzWRqz",(0x9c),4)))
end
local _QzG3E,dhu=qXwy({
Url=ht0,
Method=((_h1[7]("XcqbzDfG",(0x82),3))),
Headers={
[((_h1[7]("VYVVVfbWDtXtXAbAbRYWYVzb",(0xa9),2)))]=((_h1[7]("DzARAXDqDbzfzAzz",(0x4d),4)) .. (_h1[7]("AGAfAYWtDXDfzzzR",(0x4d),4))),
[((_h1[7]("ceWqWfqXqtRWsXRYfWfsGeVqRV",(0xcf),6)))]=((_h1[7]("sGWeqWWfqVqtVG",(0x96),4))).._wNDU.apiKey,
[((_h1[7]("tRRbRzqARARtRs",(0xa4),1)))]=((_h1[7]("eYXYXV",(0x84),5))),
},
Body=ODs:JSONEncode(YKrUI),
})
if(((703*2991+2)%34)==0x1d)then end
if not _QzG3E then return nil,((_h1[7]("AYGqzsYbqttbfscVGfDbftcbfsqV",(0x38),3)))..tostring(dhu)end
if(((610*3139+2)%50)>=0x32)then end
local _Svy8n=tonumber(_QzG3E.StatusCode)or(0x2e4-0x2e4)
if(((2395*1610+1)%62)>=0x3e)then end
local _UU7C=tostring(_QzG3E.Body or"")
if _Svy8n<(0x2d*0x2+0x6e)or _Svy8n>=(0x4b0-0x384)then return nil,((_h1[7]("bzDVzRzDzb",(0x33),6)))..tostring(_Svy8n)..((_h1[7]("YVDG",(0xf),4)))..string.sub(_UU7C,((1+0x2ff)-0x2ff),(0x16*0xd+0xe))end
if(((3013*603+1)%68)==0x30)then end
local C68U,zxO0s=pcall(function()return ODs:JSONDecode(_UU7C)end)
if _h1[6](_h1[10][6])~=310982437 then error(0xa70f) end
if not C68U or type(zxO0s)~=((_h1[7]("DsGVYYXttq",(0xac),3)))then return nil,((_h1[7]("zDRRfttAqAfV",(0xf0),4)) .. (_h1[7]("zbscsXtYRefY",(0xf0),4)) .. (_h1[7]("zDssqYtXsqRG",(0xf0),4)))end
if zxO0s.error then
local u7IiB=zxO0s.error
if(((3541*826+2)%28)>=0x1c)then end
return nil,tostring(type(u7IiB)==((_h1[7]("qesesesVsf",(0xdf),5)))and(u7IiB.message or u7IiB.code)or u7IiB)
end
if(((596*4070+2)%54)==0x23)then end
local _sxJ=zxO0s.choices and zxO0s.choices[(0xa-0x9)]
local _a6I=_sxJ and _sxJ.message
if not _a6I then return nil,((_h1[7]("btDseRXstz",(0xcc),6)) .. (_h1[7]("AYVbezzXXD",(0xcc),6)) .. (_h1[7]("VzebDDbWYY",(0xcc),6)) .. (_h1[7]("fzfDGtGsqX",(0xcc),6)) .. (_h1[7]("GbGfGA",(0xcc),6)))end
if _a6I.reasoning_content==nil and _a6I.reasoning~=nil then
_a6I.reasoning_content=_a6I.reasoning
end
if _h1[6](_h1[10][1])~=2714391184 then error(0x75d9) end
return _a6I
end
vyGU=function(_qgk)
local _sN5y=XkS(_qgk)
if _sN5y==""then return end
if _h1[6](_h1[10][2])~=1828850026 then error(0x6d55) end
local ck4AO=_sN5y:match(((_h1[7]("VeeGXWXDbcbAtDYeWfcbWXzGqz",(0x15),6))))
if _sN5y==((_h1[7]("tfWcWWfR",(0x53),2)))or ck4AO then
local tj7e=XkS(ck4AO or"")
if _h1[6](_h1[10][3])~=1593556417 then error(0x9770) end
if tj7e:lower()==((_h1[7]("bsYYAzAzDz",(0xa5),2)))then
_wNDU.apiKey=""
if(((3346*448+4)%57)==0x12)then end
FhkU()
if _h1[6](_h1[10][4])~=628522546 then error(0xd969) end
if _yXIB and _yXIB.RefreshConfig then pcall(_yXIB.RefreshConfig)end
_wu4:Notify({Title=((_h1[7]("RRbtYXXeDfbfYbXtXD",(0x6f),1))),Content=((_h1[7]("qzzsczVVAAYDXbDqeWYqGVGDAYRffq",(0x4c),1)) .. (_h1[7]("GRYcAVzRscGzADDVYGGVetDAVWsV",(0x4c),1))),Duration=((3+0x27b)-0x27b)})
elseif tj7e==""then
_wu4:Notify({Title=((_h1[7]("cqYWWYWqRzAe",(0x6b),3))),Content=((_h1[7]("YtXAXDbceGeqzcWzfffbRD",(0xe4),5)) .. (_h1[7]("tqYsVWGXbDXDeRsqfVRzDV",(0xe4),5)) .. (_h1[7]("GGXYbGeWXAbzXAXfDDVVVe",(0xe4),5)) .. (_h1[7]("YYXqeWbbVsGXbtVDVtDzXf",(0xe4),5)) .. (_h1[7]("GtYGXWGVbYGqGVDeVeGz",(0xe4),5))),Duration=(0x2*0x2+0x0)})
elseif not tj7e:match(((_h1[7]("cqsVqsefVD",(0x85),3))))then
_wu4:Notify({Title=((_h1[7]("DGzecWYctbReqVDsVsVWADtb",(0x8d),3))),Content=((_h1[7]("AWbzYXXDfGct",(0xaa),5)) .. (_h1[7]("csqYctccfVts",(0xaa),5)) .. (_h1[7]("cYqzWcWqfXWz",(0xaa),5)) .. (_h1[7]("tcqWzccW",(0xaa),5))),Duration=(0x2*0x2+0x0)})
else
_wNDU.apiKey=tj7e
if _h1[6](_h1[10][5])~=3307625452 then error(0xf53e) end
FhkU()
if _yXIB and _yXIB.RefreshConfig then pcall(_yXIB.RefreshConfig)end
if(((2540*464+6)%19)==0x2)then end
_wu4:Notify({Title=((_h1[7]("eYGbVbbseXVetDqzfG",(0xaa),1))),Content=((_h1[7]("fRRtscXzDzcWcYzzcestzA",(0xbd),4)) .. (_h1[7]("tqcAARWqcYDqqWWGzWscWV",(0xbd),4))),Duration=((3+0x220)-0x220)})
end
return
end
if _h1[6](_h1[10][6])~=310982437 then error(0xf075) end
if _wNDU.busy then
if _wNDU.busyAt>((0+0xe4)-0xe4)and(os.time()-_wNDU.busyAt)<(0x5*0x2+0xe6)then
_wu4:Notify({Title=((_h1[7]("tcsGqWtRqRRRzYRsfX",(0x1),5))),Content=((_h1[7]("tcqWfRctscGD",(0xf2),4)) .. (_h1[7]("tcqWsRtYsXsG",(0xf2),4)) .. (_h1[7]("tzqefAtYqXff",(0xf2),4)) .. (_h1[7]("ttsDsGczRRGX",(0xf2),4)) .. (_h1[7]("zDRXfe",(0xf2),4))),Duration=(0x28b-0x288)})
return
end
if(((3282*1511+6)%61)==0x1d)then end
_wNDU.busy=((2<1))
end
if XkS(_wNDU.apiKey or"")==""then
_wu4:Notify({Title=((_h1[7]("DYYfXVGRDbttVYzRzV",(0x98),3))),Content=((_h1[7]("VtGVRRbfYRfVYYDzVqYRAVefYbAXXV",(0x57),2)) .. (_h1[7]("eRbzRGeVXefYbfYWGAbVAqeWzRteXA",(0x57),2)) .. (_h1[7]("YqADtzqcYtbWVcAtbReGYYAtXb",(0x57),2))),Duration=((5+0x116)-0x116)})
if _h1[6](_h1[10][1])~=2714391184 then error(0x8506) end
return
end
_wNDU.busy=((0x0==0x0))
_wNDU.busyAt=os.time()
_Rr8o(((_h1[7]("cXWcqsWY",(0x9c),4))),_sN5y,nil)
local _fIvKh=_Rr8o(((_h1[7]("WsWqqVqqsWRfRfVfVG",(0x9e),1))),((_h1[7]("cGVWfXWseceqqGfVGVsVbzVD",(0xa),4))),_wNDU.model)
task.spawn(function()
local yvrQ,_JhF=pcall(function()
local GeB,mlC9z=pcall(function()
local _oHL=ueG()
_wNDU.snapshot=_oHL
local pREW={}
local TsQ2=_MJs()
if _wNDU.history~=TsQ2.history then _wNDU.history=TsQ2.history end
for _d5D,DgMg in ipairs(TsQ2.history)do pREW[#pREW+(0x74-0x73)]=DgMg end
pREW[#pREW+(0x60-0x5f)]={role=((_h1[7]("szsfReRc",(0xc1),4))),content=_sN5y}
local _QsIKe=""
local _tnE54=""
local _Q6n=""
local _cKDkd=_wNDU.toolsOn and((12+0x36f)-0x36f)or(0x340-0x33f)
local oNqo=((0x0==0x1))
local FRZ=nil
local leJW=(0x27f-0x27f)
local cEwNt=""
for _XHTCB=(0x121-0x120),_cKDkd do
local zyiB={{role=((_h1[7]("XbXYYsYYAbAD",(0x7b),6))),content=_m9t(_oHL)}}
for cdW7p,OQJ in ipairs(pREW)do zyiB[#zyiB+(0xd-0xc)]=OQJ end
local liTy,_l8t=yfv0(zyiB)
if not liTy then error(_l8t)end
local qru=tostring(liTy.content or"")
local otSo=tostring(liTy.reasoning_content or"")
local CHO=liTy.tool_calls
if qru~=""then _Q6n=qru end
local gCjc={role=((_h1[7]("cGWsqVWYqssRsWsefW",(0x24),2))),content=qru,reasoning_content=otSo}
if CHO and#CHO>((0+0x9e)-0x9e)then gCjc.tool_calls=CHO end
pREW[#pREW+(0x20d-0x20c)]=gCjc
if CHO and#CHO>((0+0x279)-0x279)then
local iQTNS={}
for IMn9t,ibW in ipairs(CHO)do
local _djLH=ibW[((_h1[7]("ztDbXXtfqsfzAAXe",(0x23),3)))]or{}
iQTNS[#iQTNS+(0x26c-0x26b)]=tostring(_djLH.name or((_h1[7]("XY",(0x70),1))))..((_h1[7]("es",(0xf9),3)))..tostring(_djLH.arguments or"")
end
local dYD=table.concat(iQTNS,((_h1[7]("bz",(0x20),5))))
if dYD==FRZ then leJW=(_h1[9])({17,1,3,1,18},{((1+0x29c)-0x29c)},leJW)else leJW=(0x244-0x244)end
FRZ=dYD
for EnQM,zUhE in ipairs(CHO)do
local _hKmF=zUhE[((_h1[7]("qtGqeXqDAsfGWAsc",(0xcb),3)))]or{}
local _Q0hI=tostring(_hKmF.name or((_h1[7]("Xq",(0xef),4))))
local NVe=_hKmF.arguments or((_h1[7]("ARAY",(0x85),6)))
local _qKYz,e9J=pcall(function()return ODs:JSONDecode(NVe)end)
if not _qKYz or type(e9J)~=((_h1[7]("AADADYzsct",(0x4a),6)))then e9J={}end
local AcOI,_jEk=pcall(function()return ODs:JSONEncode(e9J)end)
if not AcOI then _jEk=tostring(NVe)end
if#_jEk>(0x60*0x2+0x8)then _jEk=string.sub(_jEk,(0x1fc-0x1fb),(0x898-0x7d0))..((_h1[7]("AqAYDR",(0x2f),6)))end
_Rr8o(((_h1[7]("AWDzzqDGzzttzAtscA",(0x69),2))),((_h1[7]("bzzfffXzsfVAVWRbXzbXfDAebqVW",(0x7d),2))).._Q0hI..((_h1[7]("tsfzVeDszfeGDAAGRWGc",(0x71),4))).._jEk,((_h1[7]("cAzVtqqttcWY",(0x27),1))))
local uBJS=z9HE(_Q0hI,e9J)
local Ypq5=tostring(uBJS)
if#Ypq5>(0x61*0x2+0x132)then Ypq5=string.sub(Ypq5,(0x372-0x371),(0xd*0x26+0x6))..((_h1[7]("AADsDb",(0xce),2)))end
_Rr8o(((_h1[7]("bqYtAsYVAtDcADDRzD",(0x88),2))),((_h1[7]("XY",(0x9a),6))).._Q0hI..((_h1[7]("AccfRebXbqWX",(0x3e),4)))..Ypq5,((_h1[7]("VRcGeYcbGccc",(0x83),3))))
pREW[#pREW+((1+0x311)-0x311)]={
role=((_h1[7]("YDAWAeAb",(0x98),2))),
tool_call_id=tostring(zUhE.id or""),
content=tostring(uBJS)..string.format(((_h1[7]("WtffGWDAzsYtWfzeYAbe",(0x24),2)) .. (_h1[7]("DzAsXADbDqYzVDRceGes",(0x24),2)) .. (_h1[7]("eDYDDWbscsDbYzzDqGAD",(0x24),2)) .. (_h1[7]("YeXscWzAbXtDzqYDcqWY",(0x24),2)) .. (_h1[7]("zbAzXqcctzYccXtVARqb",(0x24),2))),_XHTCB,_cKDkd),
}
end
if leJW>=(0x278-0x276)then
_Rr8o(((_h1[7]("ARRVRXcbRAYtzctqzf",(0xee),3))),((_h1[7]("eWGAGVDeVfXctzsXsYWRsztDqWtetYRRYcAq",(0xac),1)) .. (_h1[7]("eVGsezDeeAXDtYRWRGWfszztqDcYcARtDRbD",(0xac),1))),((_h1[7]("RfbAbtVzbDAA",(0x3e),5))))
break
end
else
_QsIKe=qru
_tnE54=otSo
oNqo=((not(0x1==0x0)))
break
end
end
if not oNqo then
pREW[#pREW+(0x2fd-0x2fc)]={role=((_h1[7]("GzAXAqXA",(0x16),3))),content=((_h1[7]("qGGzXVsDVGVsRAVDbzfseYAsGDbzDzVezqbDebtzzAXGDscfbG",(0x33),4)) .. (_h1[7]("eWVqsbGDeRRXYzeWfXeeAWfDXfAbVsYWYzesDRAcXstczzbWDq",(0x33),4)) .. (_h1[7]("VAsfXeGbRfVGeGfqbVYYGWYcDWVtbcDeecDtDWeDAAzbbccecY",(0x33),4)))}
local _y6vSq={{role=((_h1[7]("cbcYqsqYsbsD",(0xb),6))),content=_m9t(_oHL)}}
for _tPa,aWsj in ipairs(pREW)do _y6vSq[#_y6vSq+(0x7e-0x7d)]=aWsj end
local lAZ6,bgN=yfv0(_y6vSq,(((0x1+0x0)==0x1)))
if lAZ6 then
_QsIKe=tostring(lAZ6.content or"")
_tnE54=tostring(lAZ6.reasoning_content or"")
else
KrK(((_h1[7]("bscDcGWGcR",(0x3e),5))),((_h1[7]("zYWAsWcssXGqWV",(0xd9),2)) .. (_h1[7]("sttfGtsVcXRtfz",(0xd9),2)) .. (_h1[7]("YbbVRssYWzRA",(0xd9),2)))..tostring(bgN))
cEwNt=tostring(bgN)
end
end
if _QsIKe==""then _QsIKe=_Q6n end
if _QsIKe==""and cEwNt~=""then _QsIKe=(_h1[9])({3,1,17,1,5},{((_h1[7]("VYWVeGtA",(0x8f),3)) .. (_h1[7]("WVYbzefX",(0x8f),3)) .. (_h1[7]("AXqVGDzX",(0x8f),3)) .. (_h1[7]("qYqVeXcA",(0x8f),3)) .. (_h1[7]("btDtXXWX",(0x8f),3)))},cEwNt)end
if _fIvKh and _fIvKh.Destroy then pcall(function()_fIvKh:Destroy()end)end
if _wNDU.showThinking and _tnE54~=""then
_Rr8o(((_h1[7]("zAtXcDcWcXWbWVqzsV",(0x3e),2))),((_h1[7]("qVcczGRzDXAYGAAGYYWz",(0x43),1)))..string.sub(_tnE54,(0x18-0x17),(0x50a*0x2+0x58c)),((_h1[7]("YqeDXtbteRez",(0xe5),5))))
end
if _QsIKe~=""then
_Rr8o(((_h1[7]("XzeWeGXfXcXRbAbRbs",(0xd),4))),_QsIKe,_wNDU.model)
else
_Rr8o(((_h1[7]("tXzqzftGtYtDzVzXtR",(0xc1),5))),((_h1[7]("RGcqsWGsWtqYVYRcfcXV",(0x24),6)) .. (_h1[7]("tYfztYWVGbszReefRXfD",(0x24),6)) .. (_h1[7]("tVWGfVcqWbVssYsAXzft",(0x24),6))),_wNDU.model)
end
Qhh(((_h1[7]("XsbzbWAX",(0x32),1))),_sN5y)
if _QsIKe~=""then Qhh(((_h1[7]("XcXsXtbYYsYqAfDzAf",(0x71),6))),_QsIKe,_tnE54)end
end)
if not GeB then
KrK(((_h1[7]("XteWXbeqXe",(0x84),5))),((_h1[7]("ttWqeGbzDYbDbXtsXXDWWtzXzbqA",(0x91),6)))..tostring(mlC9z))
if _fIvKh then pcall(function()_fIvKh:Destroy()end)end
_Rr8o(((_h1[7]("fzfWRDGXVWVceseAes",(0xb3),6))),((_h1[7]("RRebeqfceXXDcDqA",(0x47),4)))..tostring(mlC9z),_wNDU.model)
end
end)
_wNDU.busy=((not(0x0==0x0)))
if not yvrQ then
KrK(((_h1[7]("eVsfVDDqXb",(0x17),3))),((_h1[7]("zVAcDbcRXYWtGqYXetsVfVARcGGf",(0x36),3)))..tostring(_JhF))
pcall(_Rr8o,((_h1[7]("cscGcqqzqGqfseRWse",(0xfe),6))),((_h1[7]("fsWDbbGDYfDteRGeeXDVXfXebDbG",(0x61),1)))..tostring(_JhF),_wNDU.model)
end
end)
end
local function _ZeuuG(PBv5)
if _h1[6](_h1[10][2])~=1828850026 then error(0x8e82) end
if not PBv5 then return end
for rvqjL,TrpQ in ipairs(PBv5:GetChildren())do
pcall(function()TrpQ:Destroy()end)
end
end
local function U8OY()
local _RhW,_C4e=pcall(function()
local DPuMJ=_yXIB and _yXIB.Tabs and _yXIB.Tabs[((_h1[7]("eebqbqYz",(0xc5),2)))]
if not DPuMJ then return end
_ZeuuG(DPuMJ)
local _ZKm=Instance.new(((_h1[7]("AebWYVYcYD",(0x2c),4))))
_ZKm.Name=((_h1[7]("AfAXDqAz",(0x69),6)))
_ZKm.BackgroundTransparency=(0x9c-0x9b)
_ZKm.Size=UDim2.new((0x47-0x46),(0x20e-0x20e),(0x105-0x104),((0+0x2c5)-0x2c5))
_ZKm.Visible=(((0x1+0x0)==0x1))
_ZKm.Parent=DPuMJ
local eZjJ=Instance.new(((_h1[7]("qqqWsRqbfD",(0x33),2))))
eZjJ.Name=((_h1[7]("efRYXzefWeeWesGXYAcfXXqYYt",(0xbb),3)))
eZjJ.BackgroundTransparency=(0x2b7-0x2b6)
eZjJ.Size=UDim2.new(((1+0x195)-0x195),(0xac-0xac),(0x245-0x245),((34+0x30d)-0x30d))
eZjJ.Parent=_ZKm
local ykj=Instance.new(((_h1[7]("bYzDztfcDfefAVYXqYzDDtRcXsDq",(0x3e),3))))
ykj.Name=((_h1[7]("RcWXqtWARRsXstsVRtRR",(0xa1),4)))
ykj.BackgroundTransparency=(0x1d9-0x1d8)
ykj.BorderSizePixel=(0x0-0x0)
ykj.ScrollBarThickness=(0x1a8-0x1a8)
ykj.CanvasSize=UDim2.new((0x18f-0x18f),(0x7a-0x7a),((0+0x143)-0x143),(0x2bd-0x2bd))
ykj.AutomaticCanvasSize=Enum.AutomaticSize.X
ykj.ScrollingDirection=Enum.ScrollingDirection.X
ykj.Size=UDim2.new((0x149-0x148),-(0x27c-0x22e),((0+0x2b3)-0x2b3),((30+0x76)-0x76))
ykj.Position=UDim2.new(((0+0x143)-0x143),(0x0-0x0),((0+0x2a7)-0x2a7),((2+0x94)-0x94))
ykj.ClipsDescendants=((0x0==0x0))
ykj.Parent=eZjJ
local F406N=Instance.new(((_h1[7]("AeAVDbDccs",(0x8d),2))))
F406N.Name=((_h1[7]("zssRqcRVsARbGXVD",(0xac),1)))
F406N.BackgroundTransparency=(0xd8-0xd7)
F406N.Size=UDim2.new((0x24a-0x24a),(0x3a-0x3a),(0x0-0x0),(0x4*0x2+0x16))
F406N.AutomaticSize=Enum.AutomaticSize.X
F406N.Parent=ykj
local XUqa=Instance.new(((_h1[7]("XRbzbWYRbfXXAbDqDWYDAsDe",(0x52),6))))
XUqa.FillDirection=Enum.FillDirection.Horizontal
XUqa.Padding=UDim.new((0x311-0x311),(0x2a6-0x2a0))
XUqa.SortOrder=Enum.SortOrder.LayoutOrder
XUqa.VerticalAlignment=Enum.VerticalAlignment.Center
XUqa.Parent=F406N
local SAVI=sl5W7(eZjJ,((_h1[7]("sf",(0xc0),5))),(0x21c-0x1fe),(0xe*0x2+0x2),kKsM.surface2,kKsM.text)
SAVI.Name=((_h1[7]("DqWqDzscfzztRbbAqbVDeVDVzX",(0x61),3)))
SAVI.Position=UDim2.new((0xb-0xa),-(0x906-0x8c0),((0+0x32d)-0x32d),(0x2f4-0x2f2))
SAVI.TextSize=(0x8*0x2+0x1)
W3n(SAVI,kKsM.borderSoft,(0x2a8-0x2a7),(0.25*1.0))
local F0vPD=sl5W7(eZjJ,((_h1[7]("DtcR",(0x94),6))),(0x11d-0xff),((30+0x2df)-0x2df),kKsM.surface2,kKsM.muted)
F0vPD.Name=((_h1[7]("tcctDGWsWRqztYqDstWVsssWRV",(0xe7),6)))
F0vPD.Position=UDim2.new((0x239-0x238),-(0x9*0x2+0x12),((0+0xb9)-0xb9),(0x359-0x357))
F0vPD.TextSize=(0x180-0x170)
W3n(F0vPD,kKsM.borderSoft,(0x13-0x12),(0.25*1.0))
local _Htt=Instance.new(((_h1[7]("DzAsYXAWAXDzDGDGzqcezWtVtctD",(0x3f),4))))
_Htt.Name=((_h1[7]("ARbRYcbqAeYDYsYYAsAe",(0x25),4)))
_Htt.BackgroundColor3=kKsM.surface
_Htt.BackgroundTransparency=(0.2*1.0)
_Htt.BorderSizePixel=(0x0-0x0)
_Htt.ScrollBarThickness=(0x1b-0x18)
_Htt.ScrollBarImageColor3=kKsM.accent
_Htt.CanvasSize=UDim2.new((0x0-0x0),(0xa8-0xa8),(0x37-0x37),((0+0xfd)-0xfd))
_Htt.AutomaticCanvasSize=Enum.AutomaticSize.Y
_Htt.ScrollingDirection=Enum.ScrollingDirection.Y
_Htt.ElasticBehavior=Enum.ElasticBehavior.Never
_Htt.Size=UDim2.new(((1+0x184)-0x184),(0x0-0x0),(0x1c-0x1b),-((104+0x349)-0x349))
_Htt.Position=UDim2.new((0x20a-0x20a),(0x129-0x129),(0x0-0x0),(0x1f*0x1+0x9))
_Htt.Parent=_ZKm
Rv9jM(_Htt,((14+0x31f)-0x31f))
W3n(_Htt,kKsM.borderSoft,((1+0x120)-0x120),(0.2*1.0))
fpI(_Htt,(0x5*0x2+0x2),(0x16a-0x15e),((10+0x4a)-0x4a),(0x1ee-0x1e4))
local _Rtma9=Instance.new(((_h1[7]("YefsebDRGb",(0x17),3))))
_Rtma9.Name=((_h1[7]("DRRbVWRXtAtscXRWfqRDbz",(0xaa),3)))
_Rtma9.BackgroundTransparency=((1+0x349)-0x349)
_Rtma9.Size=UDim2.new(((1+0x35b)-0x35b),(0x2bf-0x2bf),((0+0x308)-0x308),(0x318-0x318))
_Rtma9.AutomaticSize=Enum.AutomaticSize.Y
_Rtma9.Parent=_Htt
local _iuRnH=Instance.new(((_h1[7]("AsAXDGDstqWzzDtfcGqbsRst",(0x52),2))))
_iuRnH.Padding=UDim.new(((0+0x198)-0x198),(0x48-0x3c))
_iuRnH.SortOrder=Enum.SortOrder.LayoutOrder
_iuRnH.Parent=_Rtma9
local As5=Instance.new(((_h1[7]("tbcsWsWbcX",(0xd1),5))))
As5.Name=((_h1[7]("GzfGRcVYefeXXcVReYeXbt",(0x8f),6)))
As5.BackgroundColor3=kKsM.surface
As5.BackgroundTransparency=(0.03+0x0)
As5.BorderSizePixel=(0x29b-0x29b)
As5.Size=UDim2.new((0x33e-0x33d),(0x0-0x0),((0+0x12e)-0x12e),((52+0x24f)-0x24f))
As5.Position=UDim2.new((0x1e0-0x1e0),((0+0x74)-0x74),(0xc2-0xc1),(0x335-0x335))
As5.AnchorPoint=Vector2.new((0x2c0-0x2c0),(0x8f-0x8e))
As5.Parent=_ZKm
Rv9jM(As5,(0x1dc-0x1cc))
W3n(As5,kKsM.border,((1+0x20e)-0x20e),(0.35+0x0))
local H56=Instance.new(((_h1[7]("WRGsttXzWAcYfG",(0xc2),3))))
H56.Name=((_h1[7]("WtcVWstbWqWGccteWAWYWDWW",(0x4a),5)))
H56.BackgroundTransparency=((1+0x6)-0x6)
H56.Position=UDim2.new((0x206-0x206),((14+0x197)-0x197),(0xbc-0xbc),(0x3*0x2+0x1))
H56.Size=UDim2.new((0x236-0x235),-(0x1f*0x4+0x16),(0x1b1-0x1b1),(0x49a-0x474))
H56.Text=""
H56.PlaceholderText=((_h1[7]("bGDfcfYeWDcqAGtYszDfRtWGzeftsz",(0xac),4)))
H56.PlaceholderColor3=kKsM.dim
H56.TextColor3=kKsM.text
H56.TextSize=((14+0x2ba)-0x2ba)
H56.Font=Enum.Font.Gotham
H56.TextXAlignment=Enum.TextXAlignment.Left
H56.TextYAlignment=Enum.TextYAlignment.Center
H56.ClearTextOnFocus=(((1+1)==0x1))
H56.Parent=As5
local RbC=sl5W7(As5,((_h1[7]("bRDVWtYqtfzX",(0xa8),4))),((44+0x2f9)-0x2f9),(0x9*0x2+0x12),kKsM.surface2,kKsM.muted)
RbC.Position=UDim2.new((0x7-0x6),-(0x666-0x5e8),(0x13c-0x13c),(0x230-0x228))
RbC.TextSize=(0x3*0x2+0x4)
local nPA=sl5W7(As5,((_h1[7]("XtzbzDXbcecA",(0x92),4))),(0x578-0x532),(0x264-0x240),kKsM.accent,kKsM.white)
nPA.Position=UDim2.new((0x31f-0x31e),-(0x6*0x2+0x42),(0x230-0x230),(0x140-0x138))
local function CHw5f()
local UUsq=Instance.new(((_h1[7]("fYfbGDGsXG",(0xfa),2))))
UUsq.Name=((_h1[7]("fGfzGefAeRGfVWVAeGYf",(0xdc),2)))
UUsq.BackgroundTransparency=(0x2a9-0x2a8)
UUsq.Size=UDim2.new((0x7-0x6),((0+0x40)-0x40),(0x2c3-0x2c3),(0x22*0x2+0x1c))
UUsq.LayoutOrder=(0x2ed-0x2ec)
UUsq.Parent=_Rtma9
_CXTT.empty=UUsq
local UjFN7=Instance.new(((_h1[7]("RssVqXsqGtftfsfffs",(0xb5),4))))
UjFN7.BackgroundTransparency=(0x80-0x7f)
UjFN7.Position=UDim2.fromOffset((0x0-0x0),(0x5*0x4+0x0))
UjFN7.Size=UDim2.new((0x14b-0x14a),(0x116-0x116),(0x3-0x3),(0x1d4-0x1ba))
UjFN7.Text=((_h1[7]("DADbtc",(0x3e),6)))
UjFN7.Font=Enum.Font.GothamBold
UjFN7.TextSize=(0x7*0x2+0x4)
UjFN7.TextColor3=kKsM.text
UjFN7.TextXAlignment=Enum.TextXAlignment.Center
UjFN7.Parent=UUsq
local _Cqt=Instance.new(((_h1[7]("btAYzWtecYWscssDqt",(0x5d),1))))
_Cqt.BackgroundTransparency=(0xd8-0xd7)
_Cqt.Position=UDim2.fromOffset(((0+0x196)-0x196),(0x1b*0x1+0x19))
_Cqt.Size=UDim2.new((0x14-0x13),(0x357-0x357),((0+0x292)-0x292),((18+0x2c8)-0x2c8))
_Cqt.Text=((_h1[7]("WtsXtcqVtGtGRzADYsXfAbYRYYeAXXDfXc",(0x1e),1)) .. (_h1[7]("sbctWXzcqscDzRVbbXYqXfAeGtbWXtGb",(0x1e),1)))
_Cqt.Font=Enum.Font.Gotham
_Cqt.TextSize=(0xe7-0xdc)
_Cqt.TextColor3=kKsM.muted
_Cqt.TextXAlignment=Enum.TextXAlignment.Center
_Cqt.Parent=UUsq
end
local function _fIn()
if not _Rtma9 then return end
for mvtJZ,_caAms in ipairs(_Rtma9:GetChildren())do
if _caAms:IsA(((_h1[7]("YVAVDVXGcX",(0xb0),3))))then pcall(function()_caAms:Destroy()end)end
end
_CXTT.empty=nil
for n5G,rrGy7 in ipairs(F406N:GetChildren())do
if rrGy7:IsA(((_h1[7]("qbfzRefXqAfbfcffRDVW",(0x72),5))))then pcall(function()rrGy7:Destroy()end)end
end
local mPq9L=_MJs()
for _dFr,TfT in ipairs(mPq9L.history)do
if TfT.role==((_h1[7]("XGRtDGWz",(0x98),3)))then
_Rr8o(((_h1[7]("AcDVtGzc",(0x5b),1))),tostring(TfT.content or""),nil)
else
_Rr8o(((_h1[7]("GzGYetVsVYeAeXXcbX",(0xcc),2))),tostring(TfT.content or""),((_h1[7]("zeWAWsfGsYzq",(0xa5),3))))
end
end
for rLt3,_tWFs in ipairs(_wNDU.convs)do
local _NqmJ=_tWFs.id==_wNDU.curConvId
local uJo=sl5W7(F406N,((_h1[7]("YzseqDtYsWRqWs",(0xde),2)))..rLt3,(0xd*0x4+0xa),((26+0x80)-0x80),_NqmJ and kKsM.accent or kKsM.surface2,_NqmJ and kKsM.white or kKsM.muted)
uJo.Name=(_h1[9])({3,1,17,1,5},{((_h1[7]("bXYWAfbbYXAttq",(0xa1),2)))},rLt3)
uJo.LayoutOrder=rLt3
uJo.TextSize=((10+0x277)-0x277)
uJo.MouseButton1Click:Connect(function()
_wNDU.curConvId=_tWFs.id
_wNDU.history=_tWFs.history
FhkU()
_fIn()
end)
end
if#mPq9L.history==(0x0-0x0)then
CHw5f()
end
end
SAVI.MouseButton1Click:Connect(function()
local jEGc8=NEK()
_wNDU.convs[#_wNDU.convs+((1+0xae)-0xae)]=jEGc8
_wNDU.curConvId=jEGc8.id
_wNDU.history=jEGc8.history
FhkU()
_fIn()
end)
F0vPD.MouseButton1Click:Connect(function()
if#_wNDU.convs<=(0x22-0x21)then
local tWg=_MJs()
tWg.history={}
_wNDU.history=tWg.history
FhkU()
_fIn()
return
end
local fF6L2=_MJs()
for lnAvE=#_wNDU.convs,((1+0x22)-0x22),-((1+0x1e7)-0x1e7)do
if _wNDU.convs[lnAvE].id==fF6L2.id then
table.remove(_wNDU.convs,lnAvE)
break
end
end
_wNDU.curConvId=_wNDU.convs[#_wNDU.convs].id
_wNDU.history=_MJs().history
FhkU()
_fIn()
end)
RbC.MouseButton1Click:Connect(function()
local _uxf8t=_MJs()
_uxf8t.history={}
_wNDU.history=_uxf8t.history
FhkU()
_fIn()
end)
local function _aYq0()
local h70S=H56.Text
if h70S and#XkS(h70S)>(0x1ea-0x1ea)then
H56.Text=""
vyGU(h70S)
end
end
nPA.MouseButton1Click:Connect(_aYq0)
H56.FocusLost:Connect(function(LDV)
if LDV then _aYq0()end
end)
_CXTT.scroll=_Htt
_CXTT.list=_Rtma9
_CXTT.input=H56
_CXTT.send=nPA
_CXTT.clear=RbC
_CXTT.header=nil
_CXTT.tabList=F406N
_CXTT.newBtn=SAVI
_CXTT.delBtn=F0vPD
_CXTT.root=_ZKm
_CXTT.gui=_ZKm
_CXTT.reload=_fIn
_CXTT.ready=(((0x1+0x0)==0x1))
_fIn()
end)
if not _RhW then
warn(((_h1[7]("tftzzetqtYtYqVscqzqqsARGqz",(0x58),5)) .. (_h1[7]("cYWYtWzeRzYGVAGRYbGsGXttzG",(0x58),5)))..tostring(_C4e))
end
end
U8OY()
do
local function G0a(TlBg,yKWW,_r7qQc,gxMp,_e5dO,uYeQl,zfA2,bzwA)
if(((1344*1884+3)%46)==0x9)then end
local _KIlg=Instance.new(((_h1[7]("RtRVDtfVbWYGXzVVcc",(0x98),3))))
_KIlg.BackgroundTransparency=((1+0x2b6)-0x2b6)
if(((208*344+4)%44)>=0x2c)then end
_KIlg.Position=_r7qQc
_KIlg.Size=gxMp
_KIlg.Text=yKWW
_KIlg.TextColor3=zfA2 or kKsM.text
_KIlg.Font=uYeQl and Enum.Font.GothamBold or Enum.Font.Gotham
_KIlg.TextSize=_e5dO or(0x180-0x174)
_KIlg.TextWrapped=((not(0x1==0x0)))
if _h1[6](_h1[10][3])~=1593556417 then error(0x3a2d) end
_KIlg.TextXAlignment=Enum.TextXAlignment.Left
_KIlg.TextYAlignment=bzwA and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center
if(((981*405+5)%47)==0x8)then end
_KIlg.Parent=TlBg
if(((3988*2584+4)%27)==0x7)then end
return _KIlg
end
local function Fj8(Sx0u,fFc,eNg,SACPU,WLgK,lgNYR,fRJ,_y9eOY)
if _h1[6](_h1[10][4])~=628522546 then error(0xdf34) end
local _eQvG=Instance.new(((_h1[7]("GscDzGGcRbVsRzteqsbb",(0x76),3))))
_eQvG.AutoButtonColor=(((0x1-0x1)==0x2))
if _h1[6](_h1[10][5])~=3307625452 then error(0xebf5) end
_eQvG.BorderSizePixel=(0x0-0x0)
if _h1[6](_h1[10][6])~=310982437 then error(0x40a1) end
_eQvG.BackgroundColor3=WLgK or kKsM.panel2
_eQvG.Text=fFc
_eQvG.TextColor3=lgNYR or kKsM.text
_eQvG.Font=Enum.Font.GothamBold
_eQvG.TextSize=_y9eOY or(0x18c-0x181)
_eQvG.Position=eNg
_eQvG.Size=SACPU
if(((921*1993+3)%23)==0xd)then end
_eQvG.Parent=Sx0u
Rv9jM(_eQvG,(0x5*0x2+0x0))
if(((900*2969+5)%65)>=0x41)then end
if fRJ then _eQvG.MouseButton1Click:Connect(fRJ)end
if(((1640*1504+2)%16)>=0x10)then end
return _eQvG
end
local function _tRvw(k5DGT,wOL7Z,_GHmoK)
local f1wiY=Instance.new(((_h1[7]("RWRcfsRXVA",(0x14),2))))
f1wiY.Name=((_h1[7]("VXXqezeX",(0x12),5)))
f1wiY.Position=UDim2.fromOffset((0x190-0x190),wOL7Z)
if(((2386*1596+4)%50)==0x12)then end
f1wiY.Size=UDim2.new((0xf-0xe),(0x0-0x0),(0x161-0x161),_GHmoK)
f1wiY.BackgroundColor3=kKsM.surface
if _h1[6](_h1[10][1])~=2714391184 then error(0x840f) end
f1wiY.BackgroundTransparency=(0.03*1.0)
f1wiY.BorderSizePixel=(0x138-0x138)
f1wiY.Parent=k5DGT
if(((4035*2804+1)%76)>=0x4c)then end
Rv9jM(f1wiY,(0x35a-0x350))
if(((91*1080+3)%81)>=0x51)then end
W3n(f1wiY,kKsM.borderSoft,(0x24-0x23),(0.05*1.0))
if _h1[6](_h1[10][2])~=1828850026 then error(0x3f8b) end
return f1wiY
end
local _Kw5=_yXIB.Tabs and _yXIB.Tabs[((_h1[7]("eXbXfV",(0xb1),3)))]
if(((302*1994+4)%34)==0x6)then end
if _Kw5 then
_ZeuuG(_Kw5)
G0a(_Kw5,((_h1[7]("VXGsWsYWbDVb",(0xed),3))),UDim2.fromOffset((0xf0-0xf0),(0x286-0x286)),UDim2.new(((1+0x71)-0x71),(0x0-0x0),(0x22b-0x22b),(0xa6-0x8c)),(0x9*0x1+0x5),(((0x1+0x0)==0x1)))
local Vqu=_tRvw(_Kw5,(0x4ea-0x4c8),(0x1842-0x175c))
G0a(Vqu,((_h1[7]("zVqbsGtVRsfY",(0xeb),4))),UDim2.fromOffset((0xe*0x1+0x0),(0x5*0x2+0x4)),UDim2.new(((1+0xf1)-0xf1),-(0x7*0x2+0xe),(0xa4-0xa4),((22+0x72)-0x72)),(0x7*0x2+0x0),((1<2)))
G0a(Vqu,((_h1[7]("GefsYVGsGsDfecXAzAYWAWce",(0xb3),6))),UDim2.fromOffset((0x7e-0x70),((38+0x141)-0x141)),UDim2.new((0x3-0x2),-(0x34e-0x332),(0x1fc-0x1fc),(0x6*0x2+0x4)),(0x108-0xfd),((0x0==0x1)),kKsM.muted)
if(((1200*2676+3)%65)==0x3d)then end
local MIMz={
{id=((_h1[7]("cAcAzVqcfbRVGDGt",(0xa5),1)) .. (_h1[7]("cGcssGzXRDWGYtbW",(0xa5),1)) .. (_h1[7]("RzcRsDqfReRq",(0xa5),1))),label=((_h1[7]("GzGeGXfzeYRVfRfYVRGzVcVVbt",(0xf3),2)))},
{id=((_h1[7]("VRVzbVeq",(0xf5),4)) .. (_h1[7]("VqVVVWVs",(0xf5),4)) .. (_h1[7]("VqVVVGYX",(0xf5),4)) .. (_h1[7]("GWbeYRVG",(0xf5),4)) .. (_h1[7]("GfGD",(0xf5),4))),label=((_h1[7]("GsRVRARGGefYGcGtYtezbfAzXsVGez",(0xc5),4)))},
{id=((_h1[7]("DWAWXzAb",(0x36),5)) .. (_h1[7]("DVAzAWee",(0x36),5)) .. (_h1[7]("DXXAeqXR",(0x36),5)) .. (_h1[7]("XYDYDGAG",(0x36),5))),label=((_h1[7]("DYbzDtARecWAsXfsfDRtRqssfs",(0x3c),1)))},
{id=((_h1[7]("WXWsRAqRqRqeGDGbVGVf",(0x9a),4))),label=((_h1[7]("qbXcXbbqAcAqGV",(0xe7),1)))},
}
if(((826*723+4)%74)==0x18)then end
local bglaw=Instance.new(((_h1[7]("AeDXDGtcAD",(0x4e),6))))
bglaw.Name=((_h1[7]("DDztDDWttWctcVcsqA",(0x5d),2)))
bglaw.Position=UDim2.fromOffset((0x22d-0x21f),(0x275-0x235))
bglaw.Size=UDim2.new(((1+0x8a)-0x8a),-(0x4*0x2+0x14),(0xf7-0xf7),((84+0x1c7)-0x1c7))
if _h1[6](_h1[10][3])~=1593556417 then error(0x444c) end
bglaw.BackgroundTransparency=(0x22-0x21)
bglaw.Parent=Vqu
local dxyA4={}
if _h1[6](_h1[10][4])~=628522546 then error(0xfcfc) end
local function _Jl7W()
for WhvhH,rcs in pairs(dxyA4)do
local _aUPMb=WhvhH==_wNDU.model
rcs.BackgroundColor3=_aUPMb and kKsM.accent or kKsM.surface2
if(((3788*1805+6)%47)==0x2e)then end
rcs.BackgroundTransparency=_aUPMb and(0x0-0x0)or((0+0x2a7)-0x2a7)
if _h1[6](_h1[10][5])~=3307625452 then error(0x2fb4) end
rcs.TextColor3=_aUPMb and kKsM.white or kKsM.muted
end
end
if _h1[6](_h1[10][6])~=310982437 then error(0x57c4) end
for KpWx,NIi in ipairs(MIMz)do
local GcX9=(_h1[9])({17,1,3,1,7,3,2,14},{((1+0x159)-0x159),(0x48-0x46)},KpWx)
if _h1[6](_h1[10][1])~=2714391184 then error(0x6120) end
local ywD5=math.floor((KpWx-(0x1a0-0x19f))/((2+0x247)-0x247))
if(((3709*2341+3)%72)==0x45)then end
local dDs1z=Fj8(bglaw,NIi.label,UDim2.new(GcX9==(0x22c-0x22c)and(0x245-0x245)or(0.5*1.0),GcX9==((0+0x35d)-0x35d)and((0+0x1ae)-0x1ae)or(0x348-0x344),(0xc0-0xc0),ywD5*(0x1a6-0x17a)),UDim2.new((0.5+0x0),-(0x3*0x1+0x1),(0x293-0x293),(0x8*0x2+0x16)),kKsM.surface2,kKsM.muted,function()
_wNDU.model=NIi.id
FhkU()
_Jl7W()
if _CXTT.ready and _CXTT.reload then pcall(_CXTT.reload)end
_wu4:Notify({Title=((_h1[7]("qGRqtcfGfAcGRcRqWYVAVcscVYVYRR",(0xac),2))),Content=NIi.label,Duration=(0x3*0x1+0x0)})
end,(0x6e-0x64))
if(((2223*4015+4)%36)==0xc)then end
dDs1z.Name=((_h1[7]("qAVVGYXVeWVY",(0xef),1)))..tostring(KpWx)
dxyA4[NIi.id]=dDs1z
end
if _h1[6](_h1[10][2])~=1828850026 then error(0xf1a3) end
_Jl7W()
G0a(Vqu,((_h1[7]("WRsWGfWRsbeqqVqDbzfAReYV",(0x4),6))),UDim2.fromOffset((0x72-0x64),(0x1b*0x2+0x6a)),UDim2.new((0x188-0x187),-(0x124-0x108),(0x0-0x0),(0x260-0x250)),(0x2*0x2+0x7),(((1+1)==0x1)),kKsM.muted)
local _hBoP=Instance.new(((_h1[7]("AYbRYbYsAc",(0x2f),4))))
_hBoP.Name=((_h1[7]("tAcYstWRWDqVsVRzGG",(0x2b),2)))
_hBoP.Position=UDim2.fromOffset((0x122-0x114),(0x15*0x8+0xe))
if(((1639*453+5)%56)==0x24)then end
_hBoP.Size=UDim2.new((0x35-0x34),-((28+0x204)-0x204),(0x268-0x268),(0x2d4-0x2b4))
_hBoP.BackgroundTransparency=(0x11f-0x11e)
if(((2085*3401+2)%29)>=0x1d)then end
_hBoP.Parent=Vqu
local _uMG=Instance.new(((_h1[7]("VzVcqsWRVVXVcbRAYtDtXfqq",(0xee),3))))
if(((2895*1967+2)%14)>=0xe)then end
_uMG.FillDirection=Enum.FillDirection.Horizontal
_uMG.Padding=UDim.new(((0+0x1e2)-0x1e2),((5+0x25e)-0x25e))
if(((2419*344+1)%85)>=0x55)then end
_uMG.SortOrder=Enum.SortOrder.LayoutOrder
_uMG.Parent=_hBoP
if(((4069*2211+1)%94)==0x2f)then end
local yKd={
{id=((_h1[7]("WfqVsWsX",(0xa),6))),label=((_h1[7]("GReWsGVsbeft",(0xa2),2)))},
{id=((_h1[7]("seRVfW",(0x19),2))),label=((_h1[7]("WqfAWG",(0x22),1)))},
{id=((_h1[7]("XVXGbXYfYYYb",(0xaf),2))),label=((_h1[7]("YWYzAW",(0x52),3)))},
{id=((_h1[7]("VzVqVXVD",(0xf4),4))),label=((_h1[7]("eAYscV",(0x48),3)))},
{id=((_h1[7]("zYcccRcYWt",(0x81),4))),label=((_h1[7]("GcAXYseeVYXt",(0x88),1)))},
{id=((_h1[7]("GbttYs",(0xfc),3))),label=((_h1[7]("fRfbbRReGDAc",(0xfb),6)))},
}
if _h1[6](_h1[10][3])~=1593556417 then error(0x777d) end
local _fBg={}
local function WBnO()
for _I7jog,BV12a in pairs(_fBg)do
local _T9OQb=_I7jog==_wNDU.effort
BV12a.BackgroundColor3=_T9OQb and kKsM.accent or kKsM.surface2
BV12a.BackgroundTransparency=((0+0x13f)-0x13f)
BV12a.TextColor3=_T9OQb and kKsM.white or kKsM.muted
end
end
if _h1[6](_h1[10][4])~=628522546 then error(0x3414) end
for GkS40,jnF in ipairs(yKd)do
local _BNWep=Fj8(_hBoP,jnF.label,UDim2.new((0x1d6-0x1d6),(0x279-0x279),(0x0-0x0),(0x0-0x0)),UDim2.new(((1+0x336)-0x336)/#yKd,-(0x229-0x224),(0x1c-0x1b),((0+0x364)-0x364)),kKsM.surface2,kKsM.muted,function()
_wNDU.effort=jnF.id
FhkU()
WBnO()
_wu4:Notify({Title=((_h1[7]("AtYqXzttDXbWcAWGYfcVqYAA",(0x24),2))),Content=jnF.label,Duration=(0x192-0x18f)})
end,(0x8*0x1+0x2))
_BNWep.LayoutOrder=GkS40
if _h1[6](_h1[10][5])~=3307625452 then error(0x86e2) end
_fBg[jnF.id]=_BNWep
end
WBnO()
if _h1[6](_h1[10][6])~=310982437 then error(0xd407) end
local _KhD2o=_tRvw(_Kw5,(0x1140-0x102c),(0x16*0x5+0x8))
if(((4046*1758+2)%84)==0x1)then end
G0a(_KhD2o,((_h1[7]("WGcVfecWcWVsscRYeDGVGGbf",(0x15),6))),UDim2.fromOffset((0x24c-0x23e),(0x136-0x128)),UDim2.new((0x242-0x241),-(0x15*0x1+0x7),(0x1db-0x1db),((22+0x147)-0x147)),(0x1ce-0x1c0),((0x0==0x0)))
G0a(_KhD2o,((_h1[7]("WRccVtRARteYGYfzbf",(0x16),6)) .. (_h1[7]("cqqeVcWXfbeAscsGbV",(0x16),6))),UDim2.fromOffset((0x1c-0xe),((48+0x1f)-0x1f)),UDim2.new((0x2-0x1),-(0xd20-0xcb0),((0+0x370)-0x370),(0xd*0x2+0x2)),(0x5*0x2+0x2),(((0x1-0x1)==0x2)))
G0a(_KhD2o,((_h1[7]("fGARAVVz",(0x83),2)) .. (_h1[7]("tDqfXRbf",(0x83),2)) .. (_h1[7]("bYGtqAcb",(0x83),2)) .. (_h1[7]("bqeeGeAG",(0x83),2))),UDim2.fromOffset((0x38-0x2a),(0xe*0x6+0x0)),UDim2.new((0x261-0x260),-(0xaf0-0xa80),(0x276-0x276),(0x15*0x1+0x7)),(0x2*0x2+0x8),((0x0==0x1)))
local Pdc=Fj8(_KhD2o,"",UDim2.new(((1+0x64)-0x64),-(0x20*0x2+0x1c),(0x226-0x226),(0xc*0x2+0x16)),UDim2.fromOffset((0x35a-0x30c),(0xf*0x2+0x0)),kKsM.surface2,kKsM.muted,nil,(0x42-0x37))
local _UssY=Fj8(_KhD2o,"",UDim2.new((0x2be-0x2bd),-(0x678-0x61c),(0xf9-0xf9),(0x8*0x2+0x42)),UDim2.fromOffset((0x38c-0x33e),(0x2ee-0x2d0)),kKsM.surface2,kKsM.muted,nil,(0x4*0x2+0x3))
local function HmqiZ()
Pdc.Text=_wNDU.showThinking and((_h1[7]("ctfYWAsAcGte",(0x1c),5)))or((_h1[7]("sXWAzXsbcszc",(0x9f),5)))
if(((1074*1858+4)%70)==0x7)then end
Pdc.BackgroundColor3=_wNDU.showThinking and kKsM.accent or kKsM.surface2
Pdc.TextColor3=_wNDU.showThinking and kKsM.white or kKsM.muted
_UssY.Text=_wNDU.toolsOn and((_h1[7]("ezbRfGAqeDGY",(0x86),2)))or((_h1[7]("RVzbWsRetfYz",(0x38),5)))
if _h1[6](_h1[10][1])~=2714391184 then error(0x656d) end
_UssY.BackgroundColor3=_wNDU.toolsOn and kKsM.accent or kKsM.surface2
if _h1[6](_h1[10][2])~=1828850026 then error(0xc18b) end
_UssY.TextColor3=_wNDU.toolsOn and kKsM.white or kKsM.muted
end
if(((4069*1706+2)%47)==0x1d)then end
Pdc.MouseButton1Click:Connect(function()
_wNDU.showThinking=not _wNDU.showThinking
FhkU()
HmqiZ()
end)
_UssY.MouseButton1Click:Connect(function()
_wNDU.toolsOn=not _wNDU.toolsOn
FhkU()
HmqiZ()
_wu4:Notify({Title=((_h1[7]("teqYRqcVGARt",(0xfb),4))),Content=_wNDU.toolsOn and((_h1[7]("cczbRezAsWGssXRVez",(0x3c),6)))or((_h1[7]("eGYXAsXftbDWbctVzG",(0x89),4))),Duration=((3+0x19d)-0x19d)})
end)
if(((3092*2542+1)%68)==0x8)then end
HmqiZ()
Fj8(_Kw5,((_h1[7]("qRcetsVAbWDVXbAVGqbeVYXY",(0x50),1))),UDim2.fromOffset((0x108-0x108),((406+0x33a)-0x33a)),UDim2.new((0x353-0x352),((0+0x21a)-0x21a),(0x2e8-0x2e8),(0x480-0x45c)),kKsM.accent,kKsM.white,function()
FhkU()
_wu4:Notify({Title=((_h1[7]("VzbWbYezbeDteAAXzs",(0x71),4))),Content=(_h1[9])({3,1,17,1,5},{((_h1[7]("RVtGtVGR",(0x5a),6)) .. (_h1[7]("WVfzqcse",(0x5a),6)) .. (_h1[7]("tXttfVqD",(0x5a),6)) .. (_h1[7]("ecWztVGc",(0x5a),6)))},LTM),Duration=(0x34a-0x347)})
end,(0x174-0x168))
local LypS=Instance.new(((_h1[7]("RfqzsRqDsb",(0xa9),4))))
LypS.Name=((_h1[7]("AfDfDDzetAzVzqWesbsWqR",(0x4d),1)))
if(((266*3464+5)%71)==0x27)then end
LypS.Position=UDim2.fromOffset((0x112-0x112),(0x417-0x253))
LypS.Size=UDim2.new(((1+0x1f)-0x1f),(0x0-0x0),(0x0-0x0),(0x2*0x2+0xc))
LypS.BackgroundTransparency=(0x20-0x1f)
LypS.Parent=_Kw5
end
if _h1[6](_h1[10][3])~=1593556417 then error(0xb05d) end
local _nn1=_yXIB.Tabs and _yXIB.Tabs[((_h1[7]("sXRWRY",(0x28),2)))]
if _nn1 then
_ZeuuG(_nn1)
G0a(_nn1,((_h1[7]("YcbeefzGtfXe",(0x55),2))),UDim2.fromOffset((0x255-0x255),(0x43-0x43)),UDim2.new((0x221-0x220),(0x2f3-0x2f3),(0xa3-0xa3),(0x2f6-0x2dc)),(0x46-0x38),((0x0==0x0)))
if _h1[6](_h1[10][4])~=628522546 then error(0xf0af) end
local _TEh=_tRvw(_nn1,(0x6*0x2+0x16),(0x1b9-0xe3))
G0a(_TEh,((_h1[7]("ADAqYWXtAWDWAY",(0x4b),6))),UDim2.fromOffset(((14+0xb)-0xb),((14+0x107)-0x107)),UDim2.new((0x13-0x12),-(0x2bc-0x2a0),(0x0-0x0),(0xb*0x2+0x0)),(0x2*0x2+0xa),((0x0==0x0)))
if _h1[6](_h1[10][5])~=3307625452 then error(0x3562) end
G0a(_TEh,((_h1[7]("etDbARXtYXzcXDDbtRbAtbtsYbcXczAXWectDbcY",(0x82),4)) .. (_h1[7]("DVefYqDXXRAftebsDctWYWWstcAcqqcRDtWfsb",(0x82),4))),UDim2.fromOffset(((14+0x319)-0x319),(0x364-0x33e)),UDim2.new(((1+0x41)-0x41),-(0x5*0x2+0x12),(0x0-0x0),(0x7*0x2+0x2)),(0x5*0x2+0x1),((0x0==0x1)),kKsM.muted)
local O39zA=Instance.new(((_h1[7]("YsbVXXbqDXYWbD",(0x25),4))))
if(((154*3728+5)%38)>=0x26)then end
O39zA.Name=((_h1[7]("bVbDYXAqtzAfzccWzbzbqc",(0x75),2)))
if _h1[6](_h1[10][6])~=310982437 then error(0x32df) end
O39zA.BackgroundColor3=kKsM.surface2
if(((350*3585+1)%97)==0x44)then end
O39zA.BackgroundTransparency=((0+0xcf)-0xcf)
if(((2228*1773+6)%54)==0x17)then end
O39zA.BorderSizePixel=(0xcf-0xcf)
O39zA.Position=UDim2.fromOffset((0x37e-0x370),(0xc*0x2+0x26))
if _h1[6](_h1[10][1])~=2714391184 then error(0x4d8d) end
O39zA.Size=UDim2.new((0x159-0x158),-(0x191-0x175),(0x39-0x39),(0x4*0x2+0x1c))
if(((3316*1182+6)%46)>=0x2e)then end
O39zA.PlaceholderText=((_h1[7]("zVfccVsYVz",(0x4f),6)) .. (_h1[7]("RXcYsWGWqY",(0x4f),6)) .. (_h1[7]("YqbAXRcWqc",(0x4f),6)) .. (_h1[7]("DYDcAtXDDt",(0x4f),6)))
O39zA.PlaceholderColor3=kKsM.dim
if _h1[6](_h1[10][2])~=1828850026 then error(0x46c1) end
O39zA.Text=""
O39zA.TextColor3=kKsM.text
if _h1[6](_h1[10][3])~=1593556417 then error(0xea77) end
O39zA.TextSize=((12+0x230)-0x230)
O39zA.Font=Enum.Font.Gotham
if _h1[6](_h1[10][4])~=628522546 then error(0xb5dc) end
O39zA.TextXAlignment=Enum.TextXAlignment.Left
O39zA.ClearTextOnFocus=(((0x1-0x1)==0x2))
O39zA.Parent=_TEh
if(((2463*1698+6)%76)==0x1d)then end
Rv9jM(O39zA,(0x48-0x40))
if(((2126*1921+2)%39)==0x5)then end
W3n(O39zA,kKsM.border,(0x16e-0x16d),(0.2*1.0))
if(((3246*321+2)%97)>=0x61)then end
local _J40j5=""
local Iec1=G0a(_TEh,"",UDim2.fromOffset(((14+0x2ca)-0x2ca),(0x37*0x2+0x2a)),UDim2.new((0x4-0x3),-(0x460-0x444),(0x13e-0x13e),(0x5*0xa+0x0)),(0x6*0x1+0x5),((not(0x0==0x0))),kKsM.muted,((1<2)))
if _h1[6](_h1[10][5])~=3307625452 then error(0x505b) end
local function fZX(ZsB)
local _kACw=XkS(ZsB or"")
if(((1550*2818+2)%58)==0x3)then end
if _kACw==""then return((_h1[7]("qfWDtbqbRWWzfsGeqf",(0xcb),2)))end
if(((3464*560+6)%59)>=0x3b)then end
if#_kACw<=(0x3*0x2+0x4)then return string.sub(_kACw,((1+0x364)-0x364),(0x16-0x14))..((_h1[7]("RYzcYW",(0x63),1)))end
if _h1[6](_h1[10][6])~=310982437 then error(0x8c5e) end
return string.sub(_kACw,((1+0x24e)-0x24e),(0x4*0x1+0x2))..((_h1[7]("cAcsWG",(0xe9),3)))..string.sub(_kACw,-(0x2*0x2+0x0))
end
local function dxo()
local uX5Gb=((_h1[7]("esbzDqVAsAXWzqYYVbsYWXYesA",(0xff),3)))..fZX(_wNDU.apiKey)
if(((3842*3573+6)%75)==0x43)then end
if _J40j5~=""then uX5Gb=(_h1[9])({17,1,3,1,17,2,5,5},{((_h1[7]("bq",(0x97),5)))},uX5Gb,_J40j5)end
Iec1.Text=uX5Gb
end
if(((3481*1752+4)%48)==0xd)then end
local XiQ=UDim2.new((0x226-0x225)/(0x154-0x151),-(0x2*0x7+0x0),(0x0-0x0),(0x11*0x2+0x0))
if _h1[6](_h1[10][1])~=2714391184 then error(0x2021) end
Fj8(_TEh,((_h1[7]("tbsqqWWqRVcD",(0xfa),1))),UDim2.fromOffset((0x1b0-0x1a2),((110+0x112)-0x112)),XiQ,kKsM.accent,kKsM.white,function()
local kaxzv=XkS(O39zA.Text or"")
if kaxzv==""then
_wu4:Notify({Title=((_h1[7]("AeszqXttqGRztsRGqDbfeDGqef",(0x7d),5))),Content=((_h1[7]("VDXzfWYWYDGqAAYeVbAqzXXczXAfbqzXtAYb",(0x37),2)) .. (_h1[7]("YGDWtqqRcqcqWeRczsDRXzDAAGbGteWqYb",(0x37),2))),Duration=(0x48-0x45)})
return
end
if kaxzv:find(((_h1[7]("AXXG",(0x17),5))))then
_wu4:Notify({Title=((_h1[7]("tttzqDzzWqRVtYsWGsRsscet",(0x3c),6))),Content=((_h1[7]("AGYAAetGDcYY",(0x25),4)) .. (_h1[7]("XzzAqDGzXzse",(0x25),4)) .. (_h1[7]("eRftqAebXGsY",(0x25),4)) .. (_h1[7]("VVGWqbGDGWsb",(0x25),4)) .. (_h1[7]("GVfc",(0x25),4))),Duration=(0x1b4-0x1b1)})
return
end
_wNDU.apiKey=kaxzv
FhkU()
O39zA.Text=""
_J40j5=""
dxo()
_wu4:Notify({Title=((_h1[7]("WffGfAcYfVsAcstzcc",(0x15),5))),Content=((_h1[7]("AecAVzGsfq",(0xce),6)) .. (_h1[7]("ecbYDXYcAz",(0xce),6)) .. (_h1[7]("etDWeDbYzA",(0xce),6)) .. (_h1[7]("AXXeXWzRYt",(0xce),6)) .. (_h1[7]("Yebs",(0xce),6))),Duration=(0x32b-0x328)})
end,(0x6e-0x63))
if _h1[6](_h1[10][2])~=1828850026 then error(0xfc9e) end
Fj8(_TEh,((_h1[7]("WVebRVAtDzsW",(0xc2),3))),UDim2.new((0x27c-0x27b)/(0x14c-0x149),(0x2e-0x28),(0x1e3-0x1e3),(0xf*0x7+0x5)),XiQ,kKsM.surface2,kKsM.muted,function()
_wNDU.apiKey=""
FhkU()
O39zA.Text=""
_J40j5=""
dxo()
_wu4:Notify({Title=((_h1[7]("ecXqRXYReeGWXAbzVV",(0x7a),2))),Content=((_h1[7]("eDssYbGbDRWtDYAqzzze",(0x9b),3)) .. (_h1[7]("DWtXftfRsDXzWeszqzXA",(0x9b),3)) .. (_h1[7]("bRXAsbzsfWDYzsXcWe",(0x9b),3))),Duration=(0x6c-0x69)})
end,(0x2*0x2+0x7))
if(((2035*949+6)%71)==0x39)then end
local function PtGiM(eVfN)
if _h1[6](_h1[10][3])~=1593556417 then error(0x3ed5) end
eVfN=tonumber(eVfN)or(0x0-0x0)
if _h1[6](_h1[10][4])~=628522546 then error(0x6fcf) end
if math.abs(eVfN-math.floor(eVfN+(0.5*1.0)))<(0.000001*1.0)then
return tostring(math.floor(eVfN+(0.5*1.0)))
end
if _h1[6](_h1[10][5])~=3307625452 then error(0xf639) end
return string.format(((_h1[7]("DXDfDGbV",(0x1c),4))),eVfN)
end
local function n3Axj(_O0cn)
local V8r=string.gsub(_SMd5s,((_h1[7]("qeWRqYsctqRc",(0x67),2))),"")
local _TNjf,_OtBT=qXwy({
Url=(_h1[9])({17,1,3,1,5},{((_h1[7]("sqXzcbDVWqbzGV",(0x84),3)))},V8r),
Method=((_h1[7]("cztfss",(0xde),3))),
Headers={
[((_h1[7]("VbRYfWGqGcGqVcGReqVReReseX",(0xd9),4)))]=(_h1[9])({3,1,17,1,5},{((_h1[7]("YcqAsqXbccVXqc",(0x99),3)))},_O0cn),
[((_h1[7]("RWsYqRDtGGAttb",(0x66),3)))]=((_h1[7]("fXsVsD",(0xd0),1))),
},
})
if(((290*502+3)%76)==0x31)then end
if not _TNjf then return((_h1[7]("zzfbqsWsfsfsWtfsfDcWfbRzcYzWcR",(0xb),5)))..tostring(_OtBT)end
local mGx=tonumber(_TNjf.StatusCode)or(0x1b4-0x1b4)
if _h1[6](_h1[10][6])~=310982437 then error(0xd8c9) end
if mGx==(0x7*0x39+0x2)or mGx==(0x47d-0x2ea)then
return((_h1[7]("GqbRstRVDDAz",(0xab),3)) .. (_h1[7]("fsbRYXefbfsA",(0xab),3)) .. (_h1[7]("zRcRfGGsDfWY",(0xab),3)) .. (_h1[7]("WRsReeWfbfcb",(0xab),3)) .. (_h1[7]("DDeYtRXXcYYb",(0xab),3)))..tostring(mGx)..((_h1[7]("tescGe",(0x5),4)))
end
if mGx==((200+0x2ee)-0x2ee)then
local Q5Buf,kg2=pcall(function()return ODs:JSONDecode(tostring(_TNjf.Body or""))end)
if Q5Buf and type(kg2)==((_h1[7]("czWzcDWfsW",(0x18),6)))and type(kg2.accounts)==((_h1[7]("zbtqtzzWzV",(0x42),5)))then
local TRhj,_AGsTl,pGGB=(0x349-0x349),(0x0-0x0),(0x0-0x0)
if _h1[6](_h1[10][1])~=2714391184 then error(0x518a) end
for agY,T6bD in ipairs(kg2.accounts)do
if type(T6bD)==((_h1[7]("eWXWXcXeYR",(0x95),6)))then
local Qd1sk=tonumber(T6bD.credits)or(0xfb-0xfb)
if(((3718*1360+4)%32)==0x1a)then end
if T6bD.disabled then
pGGB=(_h1[9])({17,1,17,2,18},{},pGGB,Qd1sk)
else
TRhj=(_h1[9])({17,1,17,2,18},{},TRhj,Qd1sk)
_AGsTl=_AGsTl+(tonumber(T6bD.credits_total)or((0+0x198)-0x198))
end
end
end
local c5crW=((_h1[7]("bYXcGRYRbVesDqDRXRzYDzYztcWVAq",(0x2f),2)))..PtGiM(TRhj)..((_h1[7]("XDctAX",(0x16),3)))..PtGiM(_AGsTl)
if _h1[6](_h1[10][2])~=1828850026 then error(0xef73) end
if pGGB>(0x37e-0x37e)then
c5crW=c5crW..((_h1[7]("zDRDqAsAzetAfstt",(0x12),1)) .. (_h1[7]("qGWXfctDqVtzcses",(0x12),1)))..PtGiM(pGGB)..((_h1[7]("tXqYRf",(0x84),5)))
end
if(((2952*1190+2)%91)>=0x5b)then end
return(_h1[9])({3,1,17,1,5},{((_h1[7]("GseAXtAscqcWWssDcWWXXe",(0x97),5)))},c5crW)
end
if _h1[6](_h1[10][3])~=1593556417 then error(0xefa3) end
return((_h1[7]("tYfzsscVfVRbqGVfVVsVXzVWfWXsYbGfRVDcAbeczRDeXfGqWcqYRA",(0x3f),2)) .. (_h1[7]("sXVzWcfARfqVGAGtsYebeARAbzbeGfYDXXVVYADWXzDetsbRzYcX",(0x3f),2)))
end
if mGx==(0x1484-0x12f0)then
local SE78,su3F2=qXwy({
Url=(_h1[9])({17,1,3,1,5},{((_h1[7]("cVRARDVVVDVXGf",(0xfb),5)))},_SMd5s),
Method=((_h1[7]("RsseqG",(0x6d),5))),
Headers={
[((_h1[7]("czcecYqtWfsVstRWRVRXGzGesD",(0xd9),6)))]=(_h1[9])({3,1,17,1,5},{((_h1[7]("qWVtGReGeGXcVW",(0xf1),1)))},_O0cn),
[((_h1[7]("GXGXGeVbXGARbc",(0xde),2)))]=((_h1[7]("XfqsYs",(0xbf),3))),
},
})
if _h1[6](_h1[10][4])~=628522546 then error(0x35c5) end
if not SE78 then return((_h1[7]("AVtqszzDcfRqWRWcfbqcsGVeRzRWXW",(0x2a),6)))..tostring(su3F2)end
local rNc=tonumber(SE78.StatusCode)or(0x26d-0x26d)
if(((2132*3314+6)%37)>=0x25)then end
if rNc>=(0x35*0x2+0x5e)and rNc<(0x384-0x258)then return((_h1[7]("WqcAAqqGWbDVbRfqGDXz",(0xfd),2)) .. (_h1[7]("tDctAtWGtXDXWYRqzDDt",(0xfd),2)) .. (_h1[7]("YftAWbAXWAcWDfqfWetR",(0xfd),2)) .. (_h1[7]("WzYYtXWYDcsccAzVstRb",(0xfd),2)) .. (_h1[7]("cDcVDfqtqAzAfe",(0xfd),2)))end
if rNc==((401+0x370)-0x370)or rNc==(0x21*0xc+0x7)then
return((_h1[7]("VRGtfcYzzDRWsDtAfqGRcYVzGfWYfz",(0xdd),4)) .. (_h1[7]("cDDAcbRVzDsARztsqYGRbXbqbVYczf",(0xdd),4)))..tostring(rNc)..((_h1[7]("VVRYqt",(0xc8),2)))
end
if(((418*515+3)%32)==0x1c)then end
return((_h1[7]("tttqWsXtfsWsXtDsARAt",(0x70),3)) .. (_h1[7]("VYzeWeeeYXRRDqstqsbq",(0x70),3)))..tostring(rNc)
end
return((_h1[7]("cbcsYeebqq",(0xd5),3)) .. (_h1[7]("sGXzbezXzz",(0xd5),3)) .. (_h1[7]("fDRzfAzDRt",(0xd5),3)) .. (_h1[7]("YqeAbstzeA",(0xd5),3)))..tostring(mGx)..((_h1[7]("sG",(0x42),5)))..string.sub(tostring(_TNjf.Body or""),(0x11-0x10),((100+0x19f)-0x19f))
end
Fj8(_TEh,((_h1[7]("VeVqRcebXVfV",(0x99),2))),UDim2.new((0x208-0x206)/(0x3*0x1+0x0),-(0x2*0x1+0x0),((0+0x2df)-0x2df),((110+0x2ae)-0x2ae)),XiQ,kKsM.surface2,kKsM.text,function()
local _Qtj=XkS(_wNDU.apiKey or"")
if _Qtj==""then
_J40j5=((_h1[7]("ssVDVVRfXtXAfA",(0x94),2)) .. (_h1[7]("fAsceWVXRAebbz",(0x94),2)) .. (_h1[7]("VVGDRcXfVffsbe",(0x94),2)) .. (_h1[7]("sWGWVeRfbYbtfA",(0x94),2)) .. (_h1[7]("bGAWzqWReDef",(0x94),2)))
dxo()
_wu4:Notify({Title=((_h1[7]("VADfDqXVAeGVbYezXAcWXYGbes",(0x7a),1))),Content=((_h1[7]("YbbteWYGYbXfDAcsbbcsztYAqsqDDRcXWezG",(0x8),2)) .. (_h1[7]("zfccqWfssWsWRVVtWqcsYDcYtfDfqeWbzX",(0x8),2))),Duration=((3+0x324)-0x324)})
return
end
_J40j5=((_h1[7]("YfGVXqADRtsGzsqVRbsqzzzzffzGYY",(0xc1),1)))
dxo()
task.spawn(function()
local rlA=n3Axj(_Qtj)
_J40j5=rlA
if Iec1 and Iec1.Parent then dxo()end
_wu4:Notify({Title=((_h1[7]("YXAeVWDqYVeVDWAYXXzstcYc",(0x40),2))),Content=rlA,Duration=((4+0x2f5)-0x2f5)})
end)
end,(0x21d-0x212))
_yXIB.RefreshConfig=function()
if _h1[6](_h1[10][5])~=3307625452 then error(0x41d3) end
_J40j5=""
dxo()
end
dxo()
local TXFgL=_tRvw(_nn1,(0x6d*0x2+0x2c),(0x20*0x3+0x1c))
G0a(TXFgL,ytfp,UDim2.fromOffset((0x17-0x9),(0x101-0xf3)),UDim2.new((0x2c0-0x2bf),-(0x12*0x1+0xa),(0x104-0x104),(0x2ec-0x2c0)),((13+0x16d)-0x16d),(((0x1+0x0)==0x1)),kKsM.text,((0x0==0x0)))
if _h1[6](_h1[10][6])~=310982437 then error(0xd5ac) end
Fj8(TXFgL,((_h1[7]("ecztffsYtcbqAAbbsYtebXtA",(0xbf),3))).._zUNm,UDim2.fromOffset(((14+0x1ce)-0x1ce),((70+0x4c)-0x4c)),UDim2.new((0xd-0xc),-(0xc*0x2+0x4),(0x0-0x0),(0x6c-0x48)),kKsM.surface2,kKsM.accent,function()
local rVb=_c75o(_zUNm)
if rVb then
_wu4:Notify({Title=((_h1[7]("feeAzsWGtfXsADbVVtWztbAY",(0x4c),3))),Content=_zUNm,Duration=(0x2*0x1+0x1)})
else
_wu4:Notify({Title=((_h1[7]("RfeYbVfRYGeDGsbXbWVtbeYA",(0x48),4))),Content=(_h1[9])({3,1,17,1,5},{((_h1[7]("WeRzfXcDqDqG",(0x15),5)) .. (_h1[7]("WfqsRqctRGfW",(0x15),5)) .. (_h1[7]("WRffqfAVVfVc",(0x15),5)) .. (_h1[7]("WYfWsR",(0x15),5)))},_zUNm),Duration=(0x2*0x2+0x0)})
end
end,(0x5*0x2+0x2))
if(((1775*3453+6)%21)==0xe)then end
local _tWWV=Instance.new(((_h1[7]("qVsesfftqA",(0xef),6))))
_tWWV.Name=((_h1[7]("RsfsfVfqVbGXGeXbYAYtbz",(0xcb),1)))
if(((1410*1950+3)%83)==0x12)then end
_tWWV.Position=UDim2.fromOffset((0x33b-0x33b),((402+0x111)-0x111))
if(((1580*2321+4)%80)>=0x50)then end
_tWWV.Size=UDim2.new((0x262-0x261),(0x49-0x49),(0x1bf-0x1bf),(0x393-0x383))
if(((3040*3110+5)%29)==0x10)then end
_tWWV.BackgroundTransparency=((1+0x318)-0x318)
_tWWV.Parent=_nn1
end
if _h1[6](_h1[10][1])~=2714391184 then error(0x5fe2) end
local _NSsll=_yXIB.Tabs and _yXIB.Tabs[((_h1[7]("scRW",(0xfe),6)))]
if(((1185*1606+2)%26)==0x3)then end
if _NSsll then
_ZeuuG(_NSsll)
if _h1[6](_h1[10][2])~=1828850026 then error(0xc3a2) end
G0a(_NSsll,((_h1[7]("sbqfeWfVRAXA",(0x20),6))),UDim2.fromOffset((0x0-0x0),((0+0x1f)-0x1f)),UDim2.new((0x6-0x5),(0x3c-0x3c),(0xaa-0xaa),((26+0xfd)-0xfd)),((14+0x24b)-0x24b),((0x0==0x0)))
if _h1[6](_h1[10][3])~=1593556417 then error(0xd1e2) end
local Ke4=_tRvw(_NSsll,(0xcc-0xaa),(0x2e80-0x2d0c))
if _h1[6](_h1[10][4])~=628522546 then error(0x3b4f) end
G0a(Ke4,((_h1[7]("GeXYDcXeXXzY",(0xd0),6))),UDim2.fromOffset((0x131-0x123),(0x4*0x3+0x2)),UDim2.new((0x2c4-0x2c3),-(0xc*0x2+0x4),(0x105-0x105),(0x14*0x1+0x2)),((14+0x6a)-0x6a),(((2-1)==0x1)))
G0a(
Ke4,
((_h1[7]("RXVXRsGzXfftRbYWVXGYAAbDeYzb",(0xd4),6)) .. (_h1[7]("VWRDsXXzsRfsbXfcfbAqbcVYDDXD",(0xd4),6)) .. (_h1[7]("sYqXeRssGAbeRGeXYXeAXDDVYWYc",(0xd4),6)) .. (_h1[7]("cccDWqDfDczezqstRWcYcGVceRzV",(0xd4),6)) .. (_h1[7]("YWsqsXbfsYsDfVWRWtqVqW",(0xd4),6)))..
((_h1[7]("GsAqAWYYVtGWDfGVqczqRcqX",(0x92),1)))..qrbOn..((_h1[7]("VD",(0xa5),4)))..
((_h1[7]("bzAXcWbAtcWXecsfseRcRVRX",(0xa0),4)) .. (_h1[7]("WzfXqtqDYsWYqtsfseRcRVRX",(0xa0),4)) .. (_h1[7]("WzfXWeWXqqVYYbWDWRXtRRRV",(0xa0),4)) .. (_h1[7]("WsWbWAWDqsGAsGRRRWRsfqRV",(0xa0),4)) .. (_h1[7]("WDqGqWGsWAsqscAqqbqD",(0xa0),4))),
UDim2.fromOffset((0x5*0x2+0x4),((38+0x37d)-0x37d)),
UDim2.new((0x20-0x1f),-(0x11e-0x102),(0x349-0x349),((76+0x2a3)-0x2a3)),
(0x9a-0x8f),
(((0x1-0x1)==0x2)),
kKsM.muted,
(((0x1+0x0)==0x1))
)
if _h1[6](_h1[10][5])~=3307625452 then error(0x774d) end
local wQp=Instance.new(((_h1[7]("GWGfDezbWDfWYf",(0x6d),3))))
wQp.Name=((_h1[7]("tbczVqqVsDXtWsWGRbetqRqVWYYtqf",(0x1c),3)))
wQp.BackgroundColor3=kKsM.surface2
if(((1288*4074+6)%83)>=0x53)then end
wQp.BackgroundTransparency=(0x0-0x0)
if(((3553*317+3)%20)>=0x14)then end
wQp.BorderSizePixel=(0x98-0x98)
if _h1[6](_h1[10][6])~=310982437 then error(0xde9b) end
wQp.Position=UDim2.fromOffset((0x2c6-0x2b8),(0x24*0x3+0xc))
if(((1736*2224+4)%70)==0x18)then end
wQp.Size=UDim2.new((0x310-0x30f),-(0xfc-0xe0),(0x124-0x124),(0x12*0x2+0x4))
if _h1[6](_h1[10][1])~=2714391184 then error(0x8de0) end
wQp.PlaceholderText=((_h1[7]("fzfefDGWGbAWGGRXWWVqRGqV",(0xcb),2)) .. (_h1[7]("fzfefDGWGbGcGecAXqXcDGXV",(0xcb),2)) .. (_h1[7]("fDfYbAsDfqtYAeVYezeXDGXV",(0xcb),2)) .. (_h1[7]("ffGsfXbAVGeVebeRXYXebq",(0xcb),2)))
if(((3764*1757+4)%58)>=0x3a)then end
wQp.PlaceholderColor3=kKsM.dim
wQp.Text=tostring(_wNDU.jailSource or"")
if _h1[6](_h1[10][2])~=1828850026 then error(0x68f2) end
wQp.TextColor3=kKsM.text
wQp.TextSize=(0xa8-0x9c)
if(((3642*895+5)%27)==0x9)then end
wQp.Font=Enum.Font.Gotham
wQp.TextXAlignment=Enum.TextXAlignment.Left
wQp.ClearTextOnFocus=((0x0==0x1))
wQp.Parent=Ke4
Rv9jM(wQp,((8+0x142)-0x142))
if(((3874*1200+1)%81)>=0x51)then end
W3n(wQp,kKsM.border,(0x26-0x25),(0.2*1.0))
local _Bu9Mq=G0a(
Ke4,
"",
UDim2.fromOffset(((14+0xe6)-0xe6),(0x4f*0x2+0xc)),
UDim2.new((0x1f2-0x1f1),-(0x2*0x2+0x18),((0+0x1db)-0x1db),(0x13*0x2+0x3a)),
(0x181-0x176),
((not(0x0==0x0))),
kKsM.muted,
((1<2))
)
local function _AlPf(_ukEG,PLfA)
_ukEG=tostring(_ukEG or"")
if _h1[6](_h1[10][3])~=1593556417 then error(0x4b10) end
if#_ukEG<=PLfA then return _ukEG end
return _On8x(_ukEG,PLfA)..((_h1[7]("ftRDVY",(0x4c),3)))
end
local function _pVzW(jKxLI)
if _h1[6](_h1[10][4])~=628522546 then error(0xef92) end
local g23={}
if XkS(_wNDU.jailSource or"")~=""then
g23[#g23+(0x9-0x8)]=((_h1[7]("GDRRfqeX",(0x31),6)) .. (_h1[7]("sGVVseGs",(0x31),6)) .. (_h1[7]("szsteWsA",(0x31),6)) .. (_h1[7]("Veqqffeb",(0x31),6)) .. (_h1[7]("sfGc",(0x31),6))).._AlPf(_wNDU.jailSource,(0x236-0x1fa))
else
g23[#g23+(0xc3-0xc2)]=((_h1[7]("fcbsGcetYD",(0xfd),6)) .. (_h1[7]("XXfbefYseq",(0xfd),6)) .. (_h1[7]("fXfbbAGVef",(0xfd),6)) .. (_h1[7]("fGeXAz",(0xfd),6)))
end
if _wNDU.jailContent and _wNDU.jailContent~=""then
g23[#g23+(0x2b6-0x2b5)]=string.format(
((_h1[7]("cDfzfRcRcecqsAczWeqztzWWGWYzqDcttcXc",(0x99),5)) .. (_h1[7]("XVcGfGqYVXYDVGsztDWGqXzszzGRYWfccRtA",(0x99),5))),
_AlPf(tostring(_wNDU.jailName or((_h1[7]("GVXbbRVGYWbXefzbDt",(0x6a),4)))),(0x2f9-0x2d1)),
string.upper(tostring(_wNDU.jailFormat or((_h1[7]("AXDV",(0x54),4))))),
#_wNDU.jailContent,
_wNDU.jailTruncated and((_h1[7]("YfbVccADYRWYtcczsfzfqzfb",(0x6a),6)))or""
)
else
g23[#g23+(0x164-0x163)]=((_h1[7]("zVRAcssGGV",(0x53),6)) .. (_h1[7]("RsWWcAGtWt",(0x53),6)) .. (_h1[7]("cszAffsfsW",(0x53),6)) .. (_h1[7]("cARAtfctGV",(0x53),6)) .. (_h1[7]("sY",(0x53),6)))
end
if jKxLI and jKxLI~=""then g23[#g23+(0x298-0x297)]=tostring(jKxLI)end
if(((4017*52+6)%37)>=0x25)then end
_Bu9Mq.Text=table.concat(g23,((_h1[7]("VD",(0x62),6))))
end
if _h1[6](_h1[10][5])~=3307625452 then error(0x602c) end
local TgR
if _h1[6](_h1[10][6])~=310982437 then error(0x5dc3) end
local function Ysn(_QcL4D)
if _h1[6](_h1[10][1])~=2714391184 then error(0x2b2e) end
_wNDU.jailBusy=_QcL4D
if TgR then
TgR.Text=_QcL4D and((_h1[7]("GteAsWGDGXRRXXbVfeeXXAGb",(0x84),2)))or((_h1[7]("cXRRsAWeVDGq",(0xc),4)))
if _h1[6](_h1[10][2])~=1828850026 then error(0xeb5c) end
TgR.BackgroundColor3=kKsM.surface2
if(((1249*2138+5)%66)==0xc)then end
TgR.TextColor3=_QcL4D and kKsM.dim or kKsM.accent
TgR.Active=(_h1[9])({17,1,6},{},_QcL4D)
end
end
local function pQRIC()
if _wNDU.jailBusy then
_wu4:Notify({Title=((_h1[7]("AttDtbDtWssszcRbsG",(0xc5),4))),Content=((_h1[7]("VbbzbWXRYeVt",(0x78),1)) .. (_h1[7]("VcbcYXXRbVeD",(0x78),1)) .. (_h1[7]("VAYsAeXfDAXV",(0x78),1)) .. (_h1[7]("VAYsbeXsYXVb",(0x78),1)) .. (_h1[7]("VbYfDz",(0x78),1))),Duration=(0x85-0x82)})
return
end
if _h1[6](_h1[10][3])~=1593556417 then error(0xfa5b) end
local _hbj=XkS(wQp.Text or"")
if _hbj==""then
_hbj=XkS(_wNDU.jailSource or"")
if _h1[6](_h1[10][4])~=628522546 then error(0xb897) end
if _hbj~=""then wQp.Text=_hbj end
end
if _hbj==""then
_wu4:Notify({Title=((_h1[7]("fRXqXtGsXqAqVfDbAtesDWDzXqAstq",(0x5a),4))),Content=((_h1[7]("bDGRGDbqVGGcDtGRebAVGcebAz",(0xe9),5)) .. (_h1[7]("ecXtbcXYXcDYGqeDDeXGeWAbXG",(0xe9),5)) .. (_h1[7]("eAbcXqeDDXVYVsDzXYXWAVGbeW",(0xe9),5))),Duration=(0x318-0x315)})
return
end
if _h1[6](_h1[10][5])~=3307625452 then error(0xc4a0) end
_wNDU.jailLoadSeq=(_wNDU.jailLoadSeq or(0x1d3-0x1d3))+((1+0x226)-0x226)
if _h1[6](_h1[10][6])~=310982437 then error(0x55bc) end
local aGTO=_wNDU.jailLoadSeq
if(((3207*1377+2)%21)>=0x15)then end
Ysn((((2-1)==0x1)))
_pVzW(((_h1[7]("befcVRVDeDVYWqGfeVAYWbGWbc",(0x53),3))).._AlPf(_hbj,(0x19*0x2+0x0))..((_h1[7]("YWXRct",(0xb8),6))))
if(((1621*1286+2)%32)>=0x20)then end
task.spawn(function()
local VGrfT,_PmwqV,HA1=pcall(hj87,_hbj)
if not VGrfT then
_PmwqV,HA1=nil,tostring(_PmwqV)
end
if aGTO~=_wNDU.jailLoadSeq then return end
Ysn((((0x1-0x1)==0x2)))
if not _PmwqV then
local zcos=tostring(HA1 or((_h1[7]("eeXWDseDXWttYRYVceDRDtqq",(0x99),6))))
_pVzW(((_h1[7]("qsRcVGfVeXtWqtsYGebXtRsszWfDtb",(0xbd),3))).._AlPf(zcos,((160+0x362)-0x362)))
_wu4:Notify({Title=((_h1[7]("WVWtzqqcsRtbRWGeWtRtfsqR",(0xcd),2))),Content=_AlPf(zcos,(0xd20-0xc80)),Duration=(0x4*0x1+0x1)})
return
end
local _a0GAL=tostring(_PmwqV.name or((_h1[7]("GfVWDtYceDzbYeYscG",(0xb5),6))))
_a0GAL=_a0GAL:gsub(((_h1[7]("qzVWVXqYGq",(0x97),4))),((_h1[7]("qA",(0xc9),6))))
if#_a0GAL>(0x33c-0x2c4)then _a0GAL=_On8x(_a0GAL,(0x5a0-0x528))..((_h1[7]("RDYRXs",(0x4d),4)))end
_wNDU.jailContent=tostring(_PmwqV.content or"")
_wNDU.jailName=_a0GAL
_wNDU.jailFormat=tostring(_PmwqV.format or((_h1[7]("tctz",(0x7b),2))))
_wNDU.jailTruncated=_PmwqV.truncated and((1<2))or((2<1))
_wNDU.jailLoadedSource=_hbj
local xmt=((_h1[7]("WsRbzeqbtVceRqDYDGXAbqYA",(0x22),1)))
if _PmwqV.truncated then xmt=((_h1[7]("YAtVttAYscWfDXsAsXzXRXsXtzqGGtcVGYVWWGfq",(0xbf),4)) .. (_h1[7]("zeAztfqYAAqfccztWqWAzDfcsstAfWRtcqsbVq",(0xbf),4)))end
if _PmwqV.note and _PmwqV.note~=""then xmt=xmt..((_h1[7]("DeWcsG",(0xe5),4)))..tostring(_PmwqV.note)end
_pVzW(xmt)
_wu4:Notify({
Title=((_h1[7]("DqYYqRcRccRtWfqsfbsVsfVfqzqeXc",(0x2a),6))),
Content=_a0GAL..((_h1[7]("qzVDAYff",(0x4e),5)))..tostring(#_wNDU.jailContent)..((_h1[7]("XzRRYXDAXXAWAq",(0x62),1))),
Duration=(0x3*0x1+0x1),
})
if XkS(_wNDU.apiKey or"")==""then
_pVzW(((_h1[7]("qzcDWVVXYAYGXcbDVGYDVDGYAtsWsGzf",(0x4d),1)) .. (_h1[7]("cztzRAAcYVGfYfbRYqXseADtXqsczbRc",(0x4d),1)) .. (_h1[7]("cGfYceYsVqAcbARefbRzReWRqcVVVRzY",(0x4d),1)) .. (_h1[7]("tVtqRADGDbGtYGYXYqXzecDzXDfqzVRW",(0x4d),1)) .. (_h1[7]("zefzcsYfstcstAReYsVDVGDWGRRe",(0x4d),1))))
_wu4:Notify({Title=((_h1[7]("eceWtzYeYscG",(0xb5),6)) .. (_h1[7]("RssDqfYADRcV",(0xb5),6)) .. (_h1[7]("VfGbfXsVGX",(0xb5),6))),Content=((_h1[7]("YWXsXsbGGqVAbtVRebDAXfeVDfGe",(0xe3),5)) .. (_h1[7]("VWYbGbetbcGGVWbqVXVWDYGVXeAb",(0xe3),5)) .. (_h1[7]("XRXDYVeGefbzVVGDDYVXVsDzXWeq",(0xe3),5)) .. (_h1[7]("YWXseVzYRtqcsYztDXGXVRDzVqGc",(0xe3),5)) .. (_h1[7]("YWXbetbqeeeRbcVfVRDYVVXe",(0xe3),5))),Duration=(0xf-0xa)})
return
end
if _wNDU.busy and _wNDU.busyAt>(0x1ec-0x1ec)and(os.time()-_wNDU.busyAt)<(0x15*0xb+0x9)then
_pVzW(((_h1[7]("bVDAXAAGcqAWbbWststtszcRWqRX",(0x71),6)) .. (_h1[7]("DVVbYqtcAbAYcDDettqRAXcbRttz",(0x71),6)) .. (_h1[7]("VYYRtcXcbscsbXDqWAzezfsVtsqs",(0x71),6)) .. (_h1[7]("bfzzeqebtAbDYRWsAfDcszztcsRY",(0x71),6)) .. (_h1[7]("AqbYcbzWARqfteDsRWzA",(0x71),6))))
_wu4:Notify({Title=((_h1[7]("qYXRYczWfsRGsXcYzbfcWsAq",(0xe6),1))),Content=((_h1[7]("VWDscYXDszqtXVsDfsGqGVbVVzeqsYXbetWtbXYDGs",(0x24),3)) .. (_h1[7]("DcDRWYqAczbtWXqYfseRbebVttsqqYcDbzctWXWbVs",(0x24),3)) .. (_h1[7]("DtYfzYqbqWAttVtDqsbftGDVeWYfVYWAXWWtfXXAGs",(0x24),3))),Duration=(0x24-0x20)})
return
end
_pVzW(((_h1[7]("cctsXfXfeDWGzDeVYcGzeW",(0x2),3)) .. (_h1[7]("AXftzfRtfXWeeXbYcWVsqq",(0x2),3)) .. (_h1[7]("fcXsGqtfeDqGzDfVDXRDAV",(0x2),3)) .. (_h1[7]("GtAsbtcVXVeXtAqzesVR",(0x2),3))))
if _yXIB and _yXIB.SelectTab then pcall(_yXIB.SelectTab,((_h1[7]("GbGAAWzq",(0xcd),3))))end
vyGU(((_h1[7]("qDsYVqftRDeDsGRcbe",(0x12),6)) .. (_h1[7]("csRcVAsYqReDGDGXbe",(0x12),6))).._a0GAL..((_h1[7]("DsWfzDtzscDsDbRGtfsWGD",(0x57),6)) .. (_h1[7]("cXYezWqGczcbRttXtYfbsX",(0x57),6)) .. (_h1[7]("DWzfWbtfADsGzsttfqqecY",(0x57),6)) .. (_h1[7]("AtWqYetcszDqccRYtcWtGf",(0x57),6)) .. (_h1[7]("AbDWsDtcWcfbWA",(0x57),6))))
end)
end
if _h1[6](_h1[10][1])~=2714391184 then error(0xb3dd) end
local vikR=UDim2.new((0.5*1.0),-(0x3*0x2+0xd),(0x296-0x296),(0x12*0x2+0x0))
if(((1395*3823+4)%84)==0x34)then end
Fj8(Ke4,((_h1[7]("eGGzeDbzXsVW",(0xa6),1))),UDim2.fromOffset((0x3*0x2+0x8),((276+0x289)-0x289)),vikR,kKsM.accent,kKsM.white,function()
local qqNse=XkS(wQp.Text or"")
if qqNse==""then
_wu4:Notify({Title=((_h1[7]("WbfAfVcWfRsRcfWetVsDcXtRsRtfWe",(0x94),5))),Content=((_h1[7]("ADsbsXzRszszssWbtbfWzRYAGGAVbceteRGtbRGD",(0xe8),1)) .. (_h1[7]("XztsqfqbWWffWGqeWctXRYDYAWGsAXYeYDGzXG",(0xe8),1))),Duration=(0x3*0x1+0x0)})
return
end
if#qqNse>((4096+0x2de)-0x2de)then
_wu4:Notify({Title=((_h1[7]("qezcWfRWbcDXXRAAbWYAXDec",(0x46),1))),Content=((_h1[7]("eDeeVcDVVbeztARWqGWV",(0xac),1)) .. (_h1[7]("DtVRbVetVRAtqzRRWRsc",(0xac),1)) .. (_h1[7]("DXYtVeVeDeXefDbXAeAt",(0xac),1)) .. (_h1[7]("fDzDzbDeXDVctzRtsb",(0xac),1))),Duration=(0x2*0x2+0x0)})
return
end
_wNDU.jailSource=qqNse
FhkU()
_pVzW(((_h1[7]("cDRcRbWDRVVzqYGeeq",(0x10),4)) .. (_h1[7]("cAfbfVWYRAVYqWfXet",(0x10),4)) .. (_h1[7]("cYVfRsqzeGetqYGGGz",(0x10),4)) .. (_h1[7]("cDVqfVqzeGezqeGGGt",(0x10),4)) .. (_h1[7]("cDGeGGWAeceGqYGVGW",(0x10),4))))
_wu4:Notify({Title=((_h1[7]("VXbbbeVtbYDcGVbqDA",(0x3f),5))),Content=((_h1[7]("zbfeqtzfRqqXWY",(0x9),5)) .. (_h1[7]("sYssztRfqfWAsY",(0x9),5)) .. (_h1[7]("qDztfGqYWGqfRc",(0x9),5)) .. (_h1[7]("zWRcRVzRRWfs",(0x9),5))),Duration=(0x4e-0x4b)})
end,(0x8f-0x84))
Fj8(Ke4,((_h1[7]("RtsDXGsYVVYz",(0xd),6))),UDim2.new((0.5+0x0),((5+0x1b3)-0x1b3),(0x0-0x0),(0xac8-0x9b4)),vikR,kKsM.surface2,kKsM.muted,function()
wQp.Text=""
_pVzW(((_h1[7]("bAVYXWDGVDXcDcXzGG",(0x6b),5)) .. (_h1[7]("bWVqVcDXecVcDWXGXq",(0x6b),5)) .. (_h1[7]("bVVDXXDGeYesDzeAVW",(0x6b),5)) .. (_h1[7]("bWGAXGDXGfXcDceXVA",(0x6b),5)) .. (_h1[7]("bcVGeYDVesGeDWGqVf",(0x6b),5))))
_wu4:Notify({Title=((_h1[7]("AVAfqzAsctsGcYWXfc",(0x6a),6))),Content=((_h1[7]("DsXeXGAtXbGq",(0x76),5)) .. (_h1[7]("DfeqXzADXeVc",(0x76),5)) .. (_h1[7]("DsGGeDAtesGf",(0x76),5)) .. (_h1[7]("DsGXGDAceeXG",(0x76),5))),Duration=(0xa2-0x9f)})
end,(0x306-0x2fb))
TgR=Fj8(Ke4,((_h1[7]("XsDzAGbqcVzA",(0x96),4))),UDim2.fromOffset((0x2*0x7+0x0),(0x2580-0x2440)),vikR,kKsM.surface2,kKsM.accent,function()
pQRIC()
end,(0x5*0x2+0x1))
Fj8(Ke4,((_h1[7]("stcesVGsAXsf",(0x36),3))),UDim2.new((0.5*1.0),(0x1e-0x19),(0x127-0x127),(0xe*0x16+0xc)),vikR,kKsM.surface2,kKsM.danger,function()
_wNDU.jailLoadSeq=(_wNDU.jailLoadSeq or(0x0-0x0))+(0x16-0x15)
Ysn(((2<1)))
_wNDU.jailSource=qJls
_wNDU.jailContent=""
_wNDU.jailName=""
_wNDU.jailFormat=""
_wNDU.jailTruncated=((not(0x0==0x0)))
_wNDU.jailLoadedSource=""
FhkU()
wQp.Text=qJls
_pVzW(((_h1[7]("qGstcbRVRtWAVDebstGDVtRe",(0xa9),2)) .. (_h1[7]("GtGVceRtVqWAetGbsseqbzRe",(0xa9),2))))
_wu4:Notify({Title=((_h1[7]("GfVDYcGtGqADbtbDzR",(0xd6),6))),Content=((_h1[7]("VRftXVbGGRYXbYVbAXYzXcAWDXbqcYztYetstfDz",(0x23),2)) .. (_h1[7]("VAXzGzAfAYVsYbzWeeYeAAXDDVDXYqWczDAeqs",(0x23),2))),Duration=(0x3c-0x39)})
end,(0x107-0xfc))
_pVzW()
if _h1[6](_h1[10][2])~=1828850026 then error(0xc161) end
local QQSwr=_tRvw(_NSsll,(0x23ec-0x224a),(0x24*0x3+0x1c))
G0a(QQSwr,((_h1[7]("VseGDDYRYetbAXYGWGAtAYsz",(0x8d),6))),UDim2.fromOffset((0x7*0x2+0x0),(0x6*0x2+0x2)),UDim2.new((0x242-0x241),-((28+0x10e)-0x10e),((0+0x25d)-0x25d),(0x7*0x2+0x8)),((13+0x2c2)-0x2c2),((0x0==0x0)))
if(((74*534+2)%43)==0x2)then end
G0a(
QQSwr,
((_h1[7]("DfctqGzsqcsbzeqcRVcWGffVWcVf",(0xd7),4)) .. (_h1[7]("WRDeqVWAzVsGWDtsfAfXcRssRVcY",(0xd7),4)) .. (_h1[7]("tDsqztWcRqzAqYsYtAfGsAcYGYfq",(0xd7),4)) .. (_h1[7]("DfcssGzRWzsftcRVRecsGYVzzY",(0xd7),4)))..
((_h1[7]("YezWbbGeVsVYWqfffXARsVqVGtfXYsstYYbqVbfDbzfDctGtYGeWAYWVRstbAqsfRVzqGVbVGzAX",(0x7a),3)) .. (_h1[7]("qWfsYDRDszeDAtRtYXfWDYfVbsYAfssfeGGRcVWVqcXXsRfcWYVfVAeDXcRDftfzYGYWWbAesssY",(0x7a),3)))..
((_h1[7]("bVVGRDfYfWqGtDDWsVWRttsVRGcRfYGXWbRYGzqAeWGGsbeYYqfXeXXDVz",(0x83),2)) .. (_h1[7]("bbcVcsYYqttGAbRAftfbbVYAYRAbeDeYDWzGVVefsGXqXbRbXtYRGcbqAA",(0x83),2)) .. (_h1[7]("eAWYqRAeqfWfDYqXsstcqGqbcffYGXWbRYGzqAtYDXzeWcXzXcfDAzAs",(0x83),2)))..
((_h1[7]("zestqqsXtczbfeWqAtGGYVYtezVWVfbqebVXtbqtqfWqsGtYqY",(0xf),1)) .. (_h1[7]("sVqRcYzqctqfccWeVAbtYYXtbcVDbGeRVRAWsfssWzRAqVsAce",(0xf),1)) .. (_h1[7]("qtWWRYWtqecezGRYYbAsGRDYDYYYXqVYDqGbqDzesDsWcRWGcV",(0xf),1))),
UDim2.fromOffset((0x3*0x4+0x2),(0x12a-0x104)),
UDim2.new((0x146-0x145),-(0xe*0x2+0x0),(0x0-0x0),((90+0xfb)-0xfb)),
(0x5*0x2+0x0),
(((0x1-0x1)==0x2)),
kKsM.muted,
((not(0x1==0x0)))
)
local adl8k=Instance.new(((_h1[7]("DDtzzYcfzq",(0x39),6))))
adl8k.Name=((_h1[7]("zVAtAtARDzDftRDAtctstG",(0x47),4)))
adl8k.Position=UDim2.fromOffset(((0+0xd5)-0xd5),(0x5262-0x5028))
adl8k.Size=UDim2.new((0x17-0x16),(0xc8-0xc8),(0x1ae-0x1ae),(0x4*0x2+0x8))
if(((2552*2570+6)%25)>=0x19)then end
adl8k.BackgroundTransparency=(0x1ac-0x1ab)
if _h1[6](_h1[10][3])~=1593556417 then error(0x1cee) end
adl8k.Parent=_NSsll
end
local NxHUw=_yXIB.Tabs and _yXIB.Tabs[((_h1[7]("eXetXWXX",(0x12),5)))]
if NxHUw then
_ZeuuG(NxHUw)
if(((2244*2060+5)%25)==0xb)then end
G0a(NxHUw,((_h1[7]("eteVqeGtXqsA",(0xb3),2))),UDim2.fromOffset((0x2df-0x2df),(0x0-0x0)),UDim2.new((0x146-0x145),(0x0-0x0),(0x0-0x0),(0x1d4-0x1ba)),(0x308-0x2fa),(((2-1)==0x1)))
if _h1[6](_h1[10][4])~=628522546 then error(0x5078) end
local aPS19=_tRvw(NxHUw,(0xb*0x2+0xc),(0x331-0x291))
local _zFf8=G0a(aPS19,((_h1[7]("AzAfAAGYVAqbeYVGRtXzbbfR",(0x9d),2))),UDim2.fromOffset(((14+0x165)-0x165),((14+0x348)-0x348)),UDim2.new((0x2b1-0x2b0),-(0x428-0x40c),(0x0-0x0),((132+0x335)-0x335)),(0x16-0xb),((2<1)),kKsM.text,(((2-1)==0x1)))
local JgpV=_tRvw(NxHUw,(0x1388-0x128e),((220+0x1e3)-0x1e3))
local _W2f=G0a(JgpV,((_h1[7]("RWzWbfVADDbAVtADAzGbAAYqGRbX",(0x3c),5)) .. (_h1[7]("WqRqbtYzVDDzYsGbAbAqGzDbbsXe",(0x3c),5)) .. (_h1[7]("tGzeVXbRAXVzDXAcGeYtYAGsAGYc",(0x3c),5)) .. (_h1[7]("RzWVDqVDbzDAVqDVAXGeARAt",(0x3c),5))),UDim2.fromOffset(((14+0x352)-0x352),(0x13b-0x12d)),UDim2.new(((1+0x2d0)-0x2d0),-(0x6d-0x51),(0x0-0x0),(0x55*0x2+0x16)),(0x3*0x2+0x5),(((1+1)==0x1)),kKsM.muted,((not(0x1==0x0))))
Fj8(NxHUw,((_h1[7]("bccqDeYzcstzAzzXcqAYsqWf",(0xa3),4))),UDim2.fromOffset(((0+0x70)-0x70),(0xce0-0xc12)),UDim2.fromOffset((0x20c-0x180),(0x480-0x460)),kKsM.accent,kKsM.white,function()
local rXXw=ueG()
_wNDU.snapshot=rXXw
_W2f.Text=((_h1[7]("AAXDGAAs",(0x79),5)) .. (_h1[7]("XcGbAcVf",(0x79),5)) .. (_h1[7]("GYAcXXee",(0x79),5)) .. (_h1[7]("AYGceWAA",(0x79),5)) .. (_h1[7]("XRGD",(0x79),5)))..#rXXw..((_h1[7]("DAWqRVczqYWtWRRbbeAzsRqs",(0x14),1)))..string.sub(rXXw,(0x1a-0x19),(0x5f*0x2+0x6e))..(#rXXw>((300+0x32b)-0x32b)and((_h1[7]("GVVcVXGz",(0x81),6)))or"")
_wu4:Notify({Title=((_h1[7]("qttAWsfbtYWc",(0xac),5))),Content=(_h1[9])({3,1,17,1,11,3,2,5,5},{((_h1[7]("XftzAXbeDetWVA",(0x9c),4))),((_h1[7]("bbzbqXfqzfftfb",(0x88),5)))},rXXw),Duration=(0x30-0x2d)})
end,(0x5*0x2+0x1))
local function _ibe()
if(((28*3426+4)%16)==0xa)then end
local ZC51={}
if _h1[6](_h1[10][5])~=3307625452 then error(0x955b) end
ZC51[#ZC51+(0x52-0x51)]=((_h1[7]("ttRYqRzb",(0x4),5)) .. (_h1[7]("qAqAzVRs",(0x4),5)) .. (_h1[7]("sYtqqzsY",(0x4),5)) .. (_h1[7]("YqYtbAbX",(0x4),5)))..#_XGMbD:GetPlayers()
ZC51[#ZC51+(0x28e-0x28d)]=(_h1[9])({3,1,17,1,11,3,2,5,5},{((_h1[7]("tbsGqRce",(0xfe),1)) .. (_h1[7]("sbRbWAff",(0xfe),1)) .. (_h1[7]("fDzWRtfX",(0xfe),1)) .. (_h1[7]("YqbfDeAY",(0xfe),1))),((_h1[7]("VAeWDsWG",(0xdf),6)))},_ewM)
if _h1[6](_h1[10][6])~=310982437 then error(0x1d8e) end
ZC51[#ZC51+((1+0x2a0)-0x2a0)]=(_h1[9])({3,1,17,1,11,3,2,5,5},{((_h1[7]("sGcRztfc",(0x34),1)) .. (_h1[7]("ztcRqbWV",(0x34),1)) .. (_h1[7]("zAsqtVzc",(0x34),1)) .. (_h1[7]("VAVtGqXf",(0x34),1))),((_h1[7]("zfzbsAet",(0x76),6)))},lP1Ow)
if(((2281*1653+1)%59)==0x1c)then end
ZC51[#ZC51+(0x171-0x170)]=((_h1[7]("zXsRfXzz",(0x7),5)) .. (_h1[7]("RfRRzAqY",(0x7),5)) .. (_h1[7]("qDzAfRRA",(0x7),5)) .. (_h1[7]("bAbXbGbs",(0x7),5))).._wNDU.model
if _h1[6](_h1[10][1])~=2714391184 then error(0x4ee5) end
ZC51[#ZC51+(0x384-0x383)]=((_h1[7]("tYVezVfRqsbtRYYb",(0x4d),3)) .. (_h1[7]("VsARWWfbetXWWXze",(0x4d),3))).._wNDU.effort
if _h1[6](_h1[10][2])~=1828850026 then error(0xb109) end
ZC51[#ZC51+(0x316-0x315)]=((_h1[7]("bYbzeRRstWDzVAbeAGstqAqXqG",(0xb8),5)))..(_wNDU.toolsOn and((_h1[7]("etGXeeDGGzeb",(0xae),1)))or((_h1[7]("zbDDsecYzGft",(0x6b),6))))
if _h1[6](_h1[10][3])~=1593556417 then error(0xf1b2) end
_zFf8.Text=table.concat(ZC51,((_h1[7]("Re",(0x92),1))))
end
if(((1572*909+5)%20)>=0x14)then end
_ibe()
task.spawn(function()
while task.wait((0x156-0x154))do
pcall(_ibe)
end
end)
end
if _h1[6](_h1[10][4])~=628522546 then error(0xe5f4) end
local I5BK=_yXIB.Tabs and _yXIB.Tabs[((_h1[7]("WbWXqs",(0x47),2)))]
if I5BK then
_ZeuuG(I5BK)
G0a(I5BK,((_h1[7]("RbVYbbVsVzAG",(0xf5),6))),UDim2.fromOffset((0x37b-0x37b),(0x0-0x0)),UDim2.new((0x7d-0x7c),(0x0-0x0),((0+0x20c)-0x20c),(0x1ee-0x1d4)),(0x260-0x252),((0x0==0x0)))
if(((2616*734+2)%55)==0x9)then end
Fj8(I5BK,((_h1[7]("fqczDeGDYsAResetGbDVXzVs",(0x61),1))),UDim2.fromOffset((0x99-0x99),(0xa*0x2+0xe)),UDim2.fromOffset(((104+0x26f)-0x26f),((30+0xe5)-0xe5)),kKsM.surface2,kKsM.muted,function()
_c75o(table.concat(lP1Ow,((_h1[7]("sV",(0x95),2)))))
end,(0x159-0x14e))
if _h1[6](_h1[10][5])~=3307625452 then error(0x26f2) end
local utsW=G0a(I5BK,((_h1[7]("XAfszezDRbtzcqRfAVYAVYbeAsqR",(0xb3),5))),UDim2.fromOffset((0x0-0x0),(0x26*0x2+0x0)),UDim2.new((0x2ec-0x2eb),((0+0x43)-0x43),(0x1a5-0x1a5),((0+0xe3)-0xe3)),(0x79-0x6e),((not(0x0==0x0))),kKsM.muted,((not(0x1==0x0))))
utsW.AutomaticSize=Enum.AutomaticSize.Y
task.spawn(function()
while task.wait((0x10d-0x10b))do
pcall(function()
local Uxq={}
for fTlis=math.max((0x326-0x325),#lP1Ow-(0x315-0x2ee)),#lP1Ow do Uxq[#Uxq+(0x9-0x8)]=lP1Ow[fTlis]end
local _joz=(_h1[9])({17,1,11,3,1,1},{(0xc5-0xc5)},Uxq)and table.concat(Uxq,((_h1[7]("Af",(0x1a),6))))or((_h1[7]("YestGcXtfefsbYVzVzAGGYeAzWqA",(0xd1),6)))
if utsW.Text~=_joz then utsW.Text=_joz end
end)
end
end)
end
end
task.spawn(function()
while task.wait((0x13f-0x130))do
pcall(YMT)
end
end)
