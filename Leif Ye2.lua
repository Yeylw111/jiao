--[[ This file is protected by ylw ]]
local _req={}
_req[1],_req[2],_req[3]=string.byte,string.char,table.concat
_req[4]=(function()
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
_req[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_req[1](s,i))%0x100000000 end
return h%0x100000000
end
_req[5]={}
do local t="ceRAfYbqsDGVXtWz" for i=1,#t do _req[5][_req[1](t,i)]=i-1 end end
_req[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_req[2](_req[4](_req[5][_req[1](s,i*2-1)]*16+_req[5][_req[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_req[2]((_req[5][_req[1](s,i*2-1)]*16+_req[5][_req[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_req[4](_req[5][_req[1](s,i*2-1)]*16+_req[5][_req[1](s,i*2)],(k*j)%256) o[j]=_req[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_req[2]((_req[5][_req[1](s,i*2-1)]*16+_req[5][_req[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_req[2](_req[4](_req[5][_req[1](s,i*2-1)]*16+_req[5][_req[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_req[5][_req[1](s,i*2-1)]*16+_req[5][_req[1](s,i*2)] o[j]=_req[2]((255-((e-(k+j*9)%256))%256)) end
end
return _req[3](o)
end
_req[9]=function(H5V,_js,...)
local oA={}
local kn=0
local _HSA={...}
local _WBZ=1
while _WBZ<=#H5V do
local Kj=H5V[_WBZ]
if Kj==5 then _WBZ=_WBZ+1 kn=kn+1 oA[kn]=_js[H5V[_WBZ]]
elseif Kj==12 then _WBZ=_WBZ+1 kn=kn+1 oA[kn]=_HSA[H5V[_WBZ]]
elseif Kj==19 then kn=kn-1 oA[kn]=oA[kn]+oA[kn+1]
elseif Kj==1 then kn=kn-1 oA[kn]=oA[kn]-oA[kn+1]
elseif Kj==4 then kn=kn-1 oA[kn]=oA[kn]*oA[kn+1]
elseif Kj==9 then kn=kn-1 oA[kn]=oA[kn]/oA[kn+1]
elseif Kj==3 then kn=kn-1 oA[kn]=oA[kn]%oA[kn+1]
elseif Kj==6 then kn=kn-1 oA[kn]=oA[kn]//oA[kn+1]
elseif Kj==15 then kn=kn-1 oA[kn]=oA[kn]^oA[kn+1]
elseif Kj==10 then kn=kn-1 oA[kn]=oA[kn]..oA[kn+1]
elseif Kj==11 then kn=kn-1 oA[kn]=oA[kn]==oA[kn+1]
elseif Kj==2 then kn=kn-1 oA[kn]=oA[kn]~=oA[kn+1]
elseif Kj==14 then kn=kn-1 oA[kn]=oA[kn]<oA[kn+1]
elseif Kj==13 then kn=kn-1 oA[kn]=oA[kn]<=oA[kn+1]
elseif Kj==18 then kn=kn-1 oA[kn]=oA[kn]>oA[kn+1]
elseif Kj==7 then kn=kn-1 oA[kn]=oA[kn]>=oA[kn+1]
elseif Kj==16 then oA[kn]=-oA[kn]
elseif Kj==17 then oA[kn]=not oA[kn]
elseif Kj==8 then oA[kn]=#oA[kn]
end
_WBZ=_WBZ+1
end
return oA[kn]
end
do
local ok3,b=pcall(function() return _req[1]("A",1)==65 and _req[2](66)=="B" and _req[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x38bc) end
end
_req[10]={"8354424769e4e801b0b284a13e","fb79e05f667bf9bb120d113463fc","dc1fe4d362a883bbdbf74ab2061","bd18904a5e2d48d78c8f7ca7","bde3aac181b0"}
if _req[6](_req[10][1])~=3260828273 or _req[6](_req[10][2])~=2002513660 or _req[6](_req[10][3])~=1254512699 or _req[6](_req[10][4])~=1141213565 or _req[6](_req[10][5])~=3808698257 then error(0x68f4) end;
local qB8z=_G
if _req[6](_req[10][1])~=3260828273 then error(0xa431) end
if type(getgenv)==((_req[7]("cbzRVWcVfbqRWzVG",(0xdc),3)))then
local OKVQ,_KYLdI=pcall(getgenv)
if OKVQ and type(_KYLdI)==((_req[7]("qGqGbDbebt",(0xf2),2)))then
qB8z=_KYLdI
end
end
local GMZWQ=qB8z.LeifYe
local bhd=(GMZWQ and GMZWQ.Window)or qB8z.Window
if(((1887*1474+6)%29)>=0x1d)then end
if not bhd then
warn(((_req[7]("cqRYeAWGzbVtzAtRzbsXzWctfGGfzfDfDAtXXWWAsqXqWtbReVcRfecqYRAtftYseDsXDW",(0x4f),1)) .. (_req[7]("VGWctebVAeeesGzVGeVsVsXVGebcztGAGctXXctWsstRWGbzAYRtfsRqbfAtbbqYeGDYVG",(0x4f),1))))
if _req[6](_req[10][2])~=2002513660 then error(0x4ee3) end
return
end
local FepC4=(GMZWQ and GMZWQ.Players)or game:GetService(((_req[7]("ARcAetzczAteXA",(0x55),1))))
if(((3600*1714+1)%78)==0x39)then end
local JrA3e=(GMZWQ and GMZWQ.LocalPlayer)or FepC4.LocalPlayer
if _req[6](_req[10][3])~=1254512699 then error(0x132a) end
local A7YD=(GMZWQ and GMZWQ.RunService)or game:GetService(((_req[7]("AceGeRtGzAteXbtfGDVR",(0x55),1))))
if _req[6](_req[10][4])~=1141213565 then error(0x5e9d) end
local eXa=(GMZWQ and GMZWQ.WindUI)or qB8z.WindUI
if _req[6](_req[10][5])~=3808698257 then error(0xd903) end
local LeJ4=GMZWQ and GMZWQ.Translation
if(((803*3458+6)%90)==0x58)then end
local function _Pfjk(LMCN,...)
if(((1318*1175+3)%20)==0x3)then end
if not LeJ4 or type(LeJ4[LMCN])~=((_req[7]("tbtcXAXqGzVAVADt",(0x30),2)))then
warn(((_req[7]("RXAbesWDWYGbtcWDVtXzVYqXRARYfDRcAtfXAeeXYfcGcAYDczYARRqqqcRbqWfYAeYf",(0x3a),5)) .. (_req[7]("tRDzzRRAbXAGcYbfRcRYqAcARzqsAqefsqWbXstDtYDbWctDDzRbqtqARAfGfVARfVqb",(0x3a),5))))
if _req[6](_req[10][1])~=3260828273 then error(0xb89d) end
return nil
end
if(((2032*3618+1)%95)==0x12)then end
local _sT7g,_ALOt=pcall(LeJ4[LMCN],...)
if not _sT7g then
warn(((_req[7]("YcAXYcfzfqzXAc",(0x6),4)) .. (_req[7]("YGRRfscbXsDVDR",(0x6),4)) .. (_req[7]("ttDzqXXXbzseVX",(0x6),4)) .. (_req[7]("sfDAtcbtDVXYbV",(0x6),4)) .. (_req[7]("sWtzGqsc",(0x6),4)))..tostring(_ALOt))
return nil
end
return _ALOt
end
local _kKVje=((0x0==0x1))
if LeJ4 and type(LeJ4.IsEnabled)==((_req[7]("VGVcGtDDGestqtsA",(0xe1),6)))then
local _pWZw,fgwk=pcall(LeJ4.IsEnabled)
if _req[6](_req[10][2])~=2002513660 then error(0xeb47) end
if _pWZw then
_kKVje=(_req[9])({12,1,5,1,11},{((1<2))},fgwk)
end
end
(function()
local bf3=game:GetService(((_req[7]("eWebeGztcXzscV",(0x53),6))))
local T0g=game:GetService(((_req[7]("WqtbcbDbGqqbbqcYsqbbebfqRbqbqf",(0x40),3))))
local _wbfX={
[((_req[7]("cAGWRzXqXWWXeqccWtAYXRsGsftRGV",(0xf5),3)))]={
Idle=(0xc490cbe*0x2+0xc27bd55),Idle2=(0x1128dcfc*0x2+0x2682384),Idle3=(0x591217c86-0x55c592294),
Walk=((616168032+0x356)-0x356),Run=(0x24b9ec80-0x31e),Jump=(0x28*0xeb0c11+0x25),
Fall=(0xb7ef12a*0x2+0xdbbeed0),Swim=(0x2022b1166-0x1dd712271),SwimIdle=(0xa3b30d2*0x2+0x1043935b),Climb=(0x226e2f199-0x2022925c2),
},
[((_req[7]("qtYReVqecfcfYzzzesYRzGeXfeWAtq",(0x63),4)))]={
Idle=(0xfdf5971*0x2+0x75cdbb6),Idle2=(0x271b93ce-0x189),Idle3=(0x17*0x24c49a8+0x11),
Walk=(0xd972974*0x2+0xbed4cbe),Run=(0x16*0x1c71260+0x4),Jump=(0xd*0x3021ece+0x0),
Fall=(0x6*0x6849699+0x0),Swim=(0xc948931*0x2+0xdf28547),SwimIdle=(0x5*0x7d252d7+0x2),Climb=(0x271b8478-0x1c1),
},
[((_req[7]("ebXqWccbVYVzzbXqXR",(0xcb),4)) .. (_req[7]("eYVYXWcsVctRzqDDst",(0xcb),4)))]={
Idle=(0x529fb5cac-0x505429a19),Idle2=((616089559+0x325)-0x325),Idle3=(0x24*0x1775650+0x7),
Walk=(0x8*0x4971bcc+0x2),Run=(0x2de7039e8-0x2b9b76a36),Jump=(0x125c65d38-0x1010d9191),
Fall=(0x9370ebb*0x2+0x124aa0bb),Swim=(0x23*0x10c9861+0x3),SwimIdle=((616094091+0x14)-0x14),Climb=(0x1b8a8b914-0x193effefd),
},
[((_req[7]("DsfseWVVsDzWXGGsDWRDfsDWtGYseW",(0x40),3)))]={
Idle=(0x6*0x7609ffc+0x0),Idle2=(0xf*0x2f3736d+0xa),Idle3=((885477856+0x2ae)-0x2ae),
Walk=((742640026+0x1bc)-0x1bc),Run=(0x2c43c506-0xc),Jump=(0x2c43c2a3-0x12d),
Fall=(0xa*0x46d2ca3+0x1),Swim=(0x4265a9ae0-0x3fa16d46c),SwimIdle=((742639812+0xcd)-0xcd),Climb=((742636889+0x134)-0x134),
},
[((_req[7]("XbGzDbGeWeXzsVzeRcqRAbefYDfYYA",(0x13),1)))]={
Idle=(0x7527393*0x2+0x16129d54),Idle2=(0x24b789970-0x226c10fd9),Idle3=(0x2109c6c6c-0x1dbbffb2e),
Walk=((616013216+0x1ae)-0x1ae),Run=(0xbf569b5*0x2+0xcccbf24),Jump=(0xf626dbc*0x2+0x5f2b170),
Fall=(0x4ba0fa9*0x2+0x1b436195),Swim=(0xb*0x3568216+0x3),SwimIdle=(0x496f354a0-0x4723bb9fb),Climb=(0x24b77967-0xe6),
},
[((_req[7]("WRsbGsXWsstzVqtYXfDWeRRsfYReAz",(0xf7),1)))]={
Idle=(0xc*0x30f755c+0x6),Idle2=(0x1dd6bd883-0x1b8b251b4),Idle3=((886888594+0x94)-0x94),
Walk=(0x125b8058*0x2+0x2a451),Run=(0x22*0x114843c+0x18),Jump=(0xc7ab054*0x2+0xbc42a13),
Fall=((616134815+0x28e)-0x28e),Swim=(0x24b99a9e-0x8c),SwimIdle=(0xdda5aac*0x2+0x904ea2c),Climb=(0x28*0xeb094b+0x22),
},
[((_req[7]("RWtfzqRRtbVc",(0xb2),4)) .. (_req[7]("ARzczVezVzts",(0xb2),4)) .. (_req[7]("ActszGezXeVY",(0xb2),4)))]={
Idle=(0x16b360d9*0x2+0x132d50ad),Idle2=(0x17895105*0x2+0x1181812c),Idle3=(0x40da240e-0x163),
Walk=(0x108a4986*0x2+0x1f7fecfe),Run=(0x11cae9f9*0x2+0x1cfe7dcb),Jump=(0x40943914-0x19c),
Fall=(0x38818852a-0x347847ba7),Swim=(0x1058c0c2*0x2+0x1fe2da67),SwimIdle=(0x204a34018-0x1c40ed815),Climb=(0x4093fb53-0x2cd),
},
[((_req[7]("XVDWfqbqtbeXGzfczYeYbDGGRtDRfA",(0x3d),3)))]={
Idle=(0x13f4c1ed*0x2+0x6bfb2c0),Idle2=((782845736+0x15a)-0x15a),Idle3=(0x3a782805-0x361),
Walk=(0xe94e3515-0xbaa4f744),Run=(0x17549daa0-0x146a09f4c),Jump=((782847020+0x141)-0x141),
Fall=((782846423+0x4)-0x4),Swim=(0x2*0x1754a153+0x0),SwimIdle=(0x15*0x238d286+0x4),Climb=(0x8bfbbf97-0x5d527fba),
},
[((_req[7]("bGfXssDAAAVRDftsDXcWYttbecbqXc",(0xae),3)))]={
Idle=(0x363d9597-0x333),Idle2=(0x17*0x25bb952+0x8),Idle3=(0x22262b8b7-0x1e5ad15f8),
Walk=(0x1ab39b4a*0x2+0xd6d122),Run=(0x2a9c641*0x2+0x30ea5511),Jump=(0x363dc434-0x2db),
Fall=((910001910+0x1df)-0x1df),Swim=(0x13719d8d*0x2+0xf5ab264),SwimIdle=(0xc*0x4852a06+0x1),Climb=(0x10*0x363d77a+0xd),
},
[((_req[7]("cYGXtezYssssWAsADXtbqWGcXYbqYV",(0xdf),4)))]={
Idle=(0x5508533a9-0x51e21741e),Idle2=(0x5*0xa13f528+0x0),Idle3=((901160519+0x5a)-0x5a),
Walk=(0x7160a3540-0x6e3a65e70),Run=((845386501+0x374)-0x374),Jump=(0x1e*0x1adfdf9+0x1c),
Fall=(0x3263b8cd-0x7d),Swim=((845401742+0x2e3)-0x2e3),SwimIdle=((845403127+0xb9)-0xb9),Climb=(0x7df9259f0-0x7ad2eb14a),
},
[((_req[7]("tcDDbAXcsW",(0x13),4)) .. (_req[7]("szXVbDsGVt",(0x13),4)) .. (_req[7]("sAbqXAbAqX",(0x13),4)) .. (_req[7]("XzqqDDVWbc",(0x13),4)) .. (_req[7]("bt",(0x13),4)))]={
Idle=(0x3715ab1e8-0x34ca19529),Idle2=(0x6b61997*0x2+0x174cf252),Idle3=(0x34c836e8-0x279),
Walk=(0x11a0571b*0x2+0x1789979),Run=(0x2de780290-0x2b9becf3c),Jump=(0x101103d1b-0xdc570fce),
Fall=(0x295031dd2-0x2704a0df1),Swim=((616119360+0x55)-0x55),SwimIdle=(0x22*0x11481f1+0x1b),Climb=(0x11a67532*0x2+0x16c189e),
},
[((_req[7]("AtbXfsWYVfGeXtVzWGGsXstRDAczeY",(0xcd),1)))]={
Idle=((1083195517+0x13c)-0x13c),Idle2=(0x14*0x33a6d5f+0x11),Idle3=(0x9*0x7481a6c+0x8),
Walk=(0x790dfb19a-0x7504fb437),Run=(0x21*0x1f4ddac+0x6),Jump=((1083218792+0xfb)-0xfb),
Fall=(0x4090271b0-0x3c8724a95),Swim=(0xba7574c*0x2+0x2941fb67),SwimIdle=(0x142d38a36-0x10242d4f8),Climb=(0x3d36ef5*0x2+0x38e92dc6),
},
[((_req[7]("GYDYAAYfqRebfXbeztYeesWRRDcRXb",(0xa4),6)))]={
Idle=(0xe*0x30360b2+0x2),Idle2=(0x1e*0x16808bc+0x1b),Idle3=(0x4*0xd31f2a1+0x0),
Walk=(0x4c7a00409-0x49d6e5c2c),Run=(0x100c0203*0x2+0xa191867),Jump=(0xe*0x3037fd2+0x2),
Fall=(0x1fa477df0-0x1d016de1c),Swim=(0x63fdde6*0x2+0x1db19a8f),SwimIdle=(0x2a319db0-0x5),Climb=(0x14808ec4*0x2+0x12f7400),
},
[((_req[7]("esGfDcXX",(0xf0),1)) .. (_req[7]("qYGczRVY",(0xf0),1)) .. (_req[7]("bYWzDtsX",(0xf0),1)) .. (_req[7]("eGDWGXXe",(0xf0),1)) .. (_req[7]("qesz",(0xf0),1)))]={
Idle=(0x352510e0-0xea),Idle2=(0x3877923a5-0x35253e550),Idle3=(0x3e738d8d-0x23e),
Walk=(0x7e3891516-0x7ae63ca6d),Run=(0x35254bf3-0x14a),Jump=(0x352529eb-0x1e9),
Fall=(0xf*0x38b002d+0x6),Swim=((891639666+0xbc)-0xbc),SwimIdle=(0x17e4141a*0x2+0x55d8cb4),Climb=(0x23*0x184b5f8+0x21),
},
[((_req[7]("zVDYDfXeVRVVXGVsDttzGzsYGfXsXR",(0x8d),5)))]={
Idle=(0x2cc00902-0x350),Idle2=(0x14f36abc*0x2+0x2d933ba),Idle3=(0x1f*0x1b3de13+0x18),
Walk=(0x22*0x150f18c+0x5),Run=(0x1660067d0-0x139405ad6),Jump=(0x2cc008f6-0x1e0),
Fall=((750780242+0x28c)-0x28c),Swim=(0x2cc010fb-0xb8),SwimIdle=(0x2f8c13c18-0x2cc012980),Climb=(0x3523fd9a1-0x3257fdba6),
},
[((_req[7]("XVXVetWXVWcGXfDzzAVRGAtWsADYXt",(0xdd),2)))]={
Idle=(0x422491a7f-0x3fb16fd12),Idle2=(0x1d*0x159fd4b+0x8),Idle3=(0x2ae236370-0x2795bbe40),
Walk=(0xa*0x3eb584c+0x4),Run=((657564596+0xd3)-0xd3),Jump=(0x1afafcc0e-0x188714524),
Fall=((657600338+0x1fe)-0x1fe),Swim=(0x22*0x1271af0+0x7),SwimIdle=(0x4*0x9cc6199+0x3),Climb=(0x273dcc62-0x295),
},
}
local NhAi={
((_req[7]("XAYXsDVfqGqtGYfYYWDsfcbRsqRDet",(0x1d),4))),((_req[7]("GbqVffDGRtRtssRsfeqVRAfYbGcXcc",(0x3a),4))),((_req[7]("VbsfYzGR",(0xb5),2)) .. (_req[7]("sVGWbVYY",(0xb5),2)) .. (_req[7]("qDYfGsqb",(0xb5),2)) .. (_req[7]("VbsYYqGA",(0xb5),2)) .. (_req[7]("fsfs",(0xb5),2))),((_req[7]("XzVGWYVstWzeDtczAGqsAscRRAYzbY",(0x1d),1))),
((_req[7]("zeDsVeXbDbssXXGbsqtYGesAtWVRXf",(0xa),5))),((_req[7]("ezAbWVtqbGGfeVWcGeezbbqGVcWVRq",(0x49),3))),((_req[7]("zsAscetRRc",(0x34),2)) .. (_req[7]("AXcXzYRVVV",(0x34),2)) .. (_req[7]("eRWfAcWGXY",(0x34),2)) .. (_req[7]("XWXWRc",(0x34),2))),((_req[7]("GffbYXDARWYVsfRfAtqqezfebbcszX",(0x3e),4))),
((_req[7]("GVtWbqWqAbtXfzfcYYAfbGeGstseVA",(0xdd),3))),((_req[7]("fbtfffGAYzbGDsVsYcYfcRsbztYtDX",(0x2),3))),((_req[7]("DcVbftqqGR",(0xb3),2)) .. (_req[7]("VzscYAGDbe",(0xb3),2)) .. (_req[7]("qWYDGtfYYY",(0xb3),2)) .. (_req[7]("bRVfsAYYGe",(0xb3),2)) .. (_req[7]("Az",(0xb3),2))),((_req[7]("ececbRAecAfzcDWfAscbzzRRzAVVec",(0x22),2))),
((_req[7]("YVqAYbRAqeffRGYsqtAzfzbYcfbsbR",(0x5d),5))),((_req[7]("qAsXRAqVfVcV",(0xe8),6)) .. (_req[7]("qYsGRbbGbscV",(0xe8),6)) .. (_req[7]("DsssRbfqbYcD",(0xe8),6))),((_req[7]("WRGXGDtfsAqGXAbAqXVbYWscGYfqAV",(0xff),4))),((_req[7]("RXeXVGtVzDDttAWssfVYVfbDVfDRfG",(0x2b),6))),
}
local ZIiSS={
Idle=(0x3c87cf14-0x1e43e78a),Idle2=(0xb7d1bf1*0x2+0x749b0c5),Idle3=((507766666+0x1be)-0x1be),
Walk=(0x34f7217b8-0x3312e0496),Run=(0x85e8003*0x2+0xd86eb9c),Jump=(0x6131d0*0x2+0x1d817d68),
Fall=(0x1e43ed31-0x91),Swim=(0x5acc8c43-0x3c885d82),SwimIdle=(0x8*0x3c885d8+0x1),Climb=(0xed5b3bd*0x2+0x987c12),
}
local _HSD5v={
idle=((_req[7]("RscccVcz",(0x2f),5))),walk=((_req[7]("DRsssGsV",(0xda),6))),run=((_req[7]("DGDGqc",(0x17),2))),jump=((_req[7]("cWAfRqRY",(0x37),4))),
fall=((_req[7]("YefsfGYX",(0x9a),6))),swim=((_req[7]("ssGDsssD",(0x6c),5))),swimidle=((_req[7]("AccqefWqtWXctttV",(0x56),1))),climb=((_req[7]("WqcVcAcRzR",(0x57),4))),
}
local ylcZ=nil
local _uEMS=nil
local function fCbB()
local _Y0q=bf3.LocalPlayer and bf3.LocalPlayer.Character
local ZCeZn=_Y0q and _Y0q:FindFirstChild(((_req[7]("eDDefVARztefbt",(0x79),3))))
if ZCeZn~=ylcZ then
ylcZ=ZCeZn
_uEMS=nil
end
return ZCeZn
end
local function MPizn()
local S2LM=bf3.LocalPlayer and bf3.LocalPlayer.Character
local hry=S2LM and S2LM:FindFirstChildOfClass(((_req[7]("stVYGsDqDzDVDcsb",(0xb6),4))))
return hry and hry:FindFirstChildOfClass(((_req[7]("AVAYRqAeeXeqcDRt",(0x66),6)))),hry
end
local function a9jk()
local IvG,Fxk=MPizn()
return Fxk and Fxk.RigType==Enum.HumanoidRigType.R6
end
local function K9u(txvL,_NaIix)
local l4N6,_Uj6Is={},txvL
while _Uj6Is and _Uj6Is~=_NaIix do
table.insert(l4N6,(0x19f-0x19e),_Uj6Is.Name)
_Uj6Is=_Uj6Is.Parent
end
return table.concat(l4N6,((_req[7]("As",(0x2),2))))
end
local function IMFFA(DXz5,_HCw)
local imCHE=DXz5
for eXNPP in string.gmatch(_HCw,((_req[7]("XbfYYWRtYe",(0xe4),3))))do
imCHE=imCHE and imCHE:FindFirstChild(eXNPP)
if not imCHE then return nil end
end
return imCHE
end
local function LIE()
if _uEMS then return((0x0==0x0))end
local _DE7=fCbB()
if not _DE7 then return((2<1))end
_uEMS={}
for xSkYU,ibvb in ipairs(_DE7:GetDescendants())do
if ibvb:IsA(((_req[7]("GWDXDXDYDGsGbsbVbD",(0x76),5))))then
_uEMS[K9u(ibvb,_DE7)]=ibvb.AnimationId
end
end
return((not(0x1==0x0)))
end
local function _UNCQ()
if not _uEMS then return(((0x1-0x1)==0x2))end
local bHtf=fCbB()
if not bHtf then return((2<1))end
for WdWS,bEI in pairs(_uEMS)do
local w55=IMFFA(bHtf,WdWS)
if w55 and w55:IsA(((_req[7]("eDczcXzscRWtWstGzW",(0x37),6))))then
pcall(function()w55.AnimationId=bEI end)
end
end
return(((2-1)==0x1))
end
local function iRCx(lGE,_pyx)
local _t3Dn=lGE.Parent
while _t3Dn and _t3Dn~=_pyx do
local Ha3o=_HSD5v[string.lower(_t3Dn.Name)]
if Ha3o then
if Ha3o==((_req[7]("AbcWqbcX",(0x98),3)))then
if string.find(lGE.Name,((_req[7]("tbtW",(0xa4),2))))then return((_req[7]("YWqWqefYec",(0x8a),5)))end
if string.find(lGE.Name,((_req[7]("qsqz",(0x46),2))))then return((_req[7]("DsVGsqDtAq",(0xc4),1)))end
end
return Ha3o
end
_t3Dn=_t3Dn.Parent
end
return nil
end
local function _WY8(zWL,_e2X3)
for dFYz,Dum in ipairs(zWL:GetDescendants())do
if Dum:IsA(((_req[7]("fVqDftYXYzAzAecGeX",(0xfd),1))))then _e2X3(Dum)end
end
end
local function Hzr()
local YAB=MPizn()
if not YAB then return end
for _slBt,YzU6 in ipairs(YAB:GetPlayingAnimationTracks())do
pcall(function()YzU6:Stop((0x0-0x0))end)
end
end
local function _o2S(NElo)
local _QSDN={}
local _KUSjC=MPizn()
if not _KUSjC then
for qISE,_nyq in ipairs(NElo)do _QSDN[_nyq]=((1<2))end
return _QSDN,#NElo
end
local _Wd3G={}
for omOUi,_fUYof in ipairs(NElo)do
local Ce1A=Instance.new(((_req[7]("fVfeAWRGAfezeGcXAc",(0x69),6))))
Ce1A.AnimationId=(_req[9])({5,1,12,1,10},{((_req[7]("sYDssYbeqcqYbXqsbbqbRzAqAf",(0xfa),5)))},_fUYof)
_Wd3G[#_Wd3G+(0x79-0x78)]=Ce1A
end
for BRPdb,_V2zC in ipairs(_Wd3G)do
pcall(function()T0g:PreloadAsync({_V2zC})end)
end
local _URF=(0x2c5-0x2c5)
for w6xSU,O1r13 in ipairs(_Wd3G)do
local oDW5E,vHR=pcall(function()return _KUSjC:LoadAnimation(O1r13)end)
local tTph=(((0x1-0x1)==0x2))
if oDW5E and vHR then
for KVniG=((1+0x162)-0x162),(0x4*0x2+0x2)do
if vHR.Length>(0x329-0x329)then tTph=(((2-1)==0x1))break end
task.wait((0.05+0x0))
end
pcall(function()vHR:Stop((0x36d-0x36d))end)
pcall(function()vHR:Destroy()end)
end
_QSDN[NElo[w6xSU]]=tTph
if tTph then _URF=(_req[9])({12,1,5,1,19},{(0x22e-0x22d)},_URF)end
pcall(function()O1r13:Destroy()end)
end
return _QSDN,_URF
end
local function IuR(_vP7t)
local WwTu,_UiTih={},{}
for W6Qs,tWxi in pairs(_vP7t)do
if tWxi and not _UiTih[tWxi]then
_UiTih[tWxi]=(((0x1+0x0)==0x1))
WwTu[#WwTu+(0x1c2-0x1c1)]=tWxi
end
end
local _UIi,cfn=_o2S(WwTu)
return _UIi,cfn,#WwTu
end
local function FBl5A(Rcp,_qBaw)
local _H1M8=fCbB()
if not _H1M8 or not Rcp then return((2<1)),(0x167-0x167),((0+0x82)-0x82)end
local _ols,YCH=(0x8d-0x8d),(0x19-0x19)
_WY8(_H1M8,function(_rz2)
local _VhoAz=iRCx(_rz2,_H1M8)
local _TZD=_VhoAz and Rcp[_VhoAz]
if _TZD then
local _cDG=_qBaw and _qBaw[_TZD]
if _cDG==nil then
local _sitB,_urD=_o2S({_TZD})
_cDG=_sitB[_TZD]
end
if _cDG then
local JZiy=pcall(function()_rz2.AnimationId=(_req[9])({5,1,12,1,10},{((_req[7]("VXVADzbXYWfGYcADAcADeDRbct",(0x77),6)))},_TZD)end)
if JZiy then _ols=(_req[9])({12,1,5,1,19},{((1+0xaa)-0xaa)},_ols)else YCH=(_req[9])({12,1,5,1,19},{(0x311-0x310)},YCH)end
else
YCH=(_req[9])({12,1,5,1,19},{(0x18e-0x18d)},YCH)
end
end
end)
return((1<2)),_ols,YCH
end
local function _X1y6()
Hzr()
local _fkOK7=fCbB()
if _fkOK7 and _fkOK7:IsA(((_req[7]("DqcztbYzsbttqbbzsbWX",(0xc8),3))))then
pcall(function()_fkOK7.Disabled=((not(0x1==0x0)))end)
task.wait((0.15*1.0))
pcall(function()_fkOK7.Disabled=(((1+1)==0x1))end)
end
local _tWuG=MPizn()
if not _tWuG then return(((2-1)==0x1))end
for xhxsH=(0x290-0x28f),((14+0x175)-0x175)do
for H2em,_fdl in ipairs(_tWuG:GetPlayingAnimationTracks())do
if _fdl.IsPlaying and _fdl.Length>((0+0x337)-0x337)then return((0x0==0x0))end
end
task.wait((0.1*1.0))
end
return(((0x1-0x1)==0x2))
end
local function u3Xma()
_UNCQ()
Hzr()
local BM3o=fCbB()
if BM3o and BM3o:IsA(((_req[7]("sGqzqeqAYtfbYeYsAzeD",(0xd0),2))))then
pcall(function()BM3o.Disabled=(((0x1+0x0)==0x1))end)
task.wait((0.15*1.0))
pcall(function()BM3o.Disabled=((2<1))end)
end
end
local function D8k(wwhyO)
eXa:Notify({Title=((_req[7]("zzGtDXGbtGWcstzDcq",(0xd),1))),Content=wwhyO,Icon=((_req[7]("Re",(0xa6),3))),Duration=(0x36-0x30)})
end
local NHAr=NhAi[(0x377-0x376)]
local gvRLL=bhd:Tab({
Title=((_req[7]("DGsGRsfDbqcVfeYbzR",(0xcf),6))),
Icon=((_req[7]("AWfRRVRc",(0x8d),6))),
})
gvRLL:Dropdown({
Title=((_req[7]("eWcWGXXtWVszXYtGqbGDVWYGGWGWAX",(0x1d),6))),
Desc=((_req[7]("WzGYVYssDWsbRVztsVGGtD",(0xb0),1)) .. (_req[7]("RVqAARbWYDeDDzGAXcVWVG",(0xb0),1))),
Values=NhAi,
Value=NHAr,
Callback=function(PUad)
NHAr=PUad
end,
})
gvRLL:Button({
Title=((_req[7]("WtWtAzcWWcRXWbXeeYteVbcRGsXqWV",(0xff),2))),
Desc="",
Callback=function()
if a9jk()then
D8k(((_req[7]("eGbbRczVfzeXzRAVWbzYRYXYWWeGtbGbzWGeGzWDeGRDAWcYstbzVbYbfVGcfqbGsV",(0x9f),2)) .. (_req[7]("csAfbczeRRffcscYRzzRzceqVAWccXfVfcYGReqVqztRDfqRVtqGYsGqfcfcDRbe",(0x9f),2))))
return
end
if not LIE()then D8k(((_req[7]("WtDcDWtsDDbGXcbesYGGqtfeDq",(0xaa),2)) .. (_req[7]("bGqRYsYtYRYceXzfYebcGbbGAG",(0xaa),2))));return end
local y6q,Skq,_Db2r=IuR(_wbfX[NHAr])
if Skq==(0x352-0x352)then
D8k(((_req[7]("cbsfYYRA",(0x3),6))).._Db2r..((_req[7]("ttAfGtcsftVDzXebDebbtzDWbXtffz",(0x4d),3)) .. (_req[7]("ttXWbezRXfsDtVVcsADcVsWzVDecsf",(0x4d),3)) .. (_req[7]("XtWWbRtRDftDAVbRVADccVcXqDeceY",(0x4d),3)) .. (_req[7]("ttRWRezRDbzDzVfAbcDcfDzzeDzRWb",(0x4d),3)) .. (_req[7]("VzeeXRDqsDzVtAYRVccVDXVDbAGY",(0x4d),3))))
return
end
local YOp,brB,NqJK=FBl5A(_wbfX[NHAr],y6q)
if brB==((0+0x15d)-0x15d)then u3Xma();return end
if not _X1y6()then
u3Xma()
D8k(((_req[7]("YfRfzDfqWzzWAbtXtYRsWztDeDXGVR",(0x8c),4)) .. (_req[7]("YfzfctfqWzeeAbWsWzRsXzWYeDXRWq",(0x8c),4)) .. (_req[7]("YWRbzefYeRcsADtAzeRqXqWcesXDXq",(0x8c),4)) .. (_req[7]("YYRYzzfYWAcbAbtGWbRqXqWceGXRWf",(0x8c),4))))
return
end
eXa:Notify({
Title=((_req[7]("cRYcqDeqbqYWezqfbzWqszDq",(0xf2),5))),
Content=NHAr..((_req[7]("XzYcAYsefReVbGcbAAYz",(0x69),2)))..Skq..((_req[7]("VA",(0x77),4))).._Db2r..((_req[7]("tGcbAR",(0x3c),2)))
..(NqJK>(0x181-0x181)and(((_req[7]("YDqzYXAYYtffWXGWDDcV",(0xa9),1)))..NqJK..((_req[7]("bGDVRWVR",(0xb0),3)) .. (_req[7]("DWXsWVzW",(0xb0),3)) .. (_req[7]("sDbWDGfs",(0xb0),3)) .. (_req[7]("fGVsAWAG",(0xb0),3)) .. (_req[7]("tDVVzW",(0xb0),3))))or""),
Icon=((_req[7]("eetGbqzcst",(0xbb),3))),
Duration=(0x1bf-0x1bb),
})
end,
})
gvRLL:Button({
Title=((_req[7]("YXAXzRRXfftb",(0xb4),6)) .. (_req[7]("fYARWzAbcGtA",(0xb4),6)) .. (_req[7]("RWfXzcRbAVtq",(0xb4),6)) .. (_req[7]("fDADtq",(0xb4),6))),
Desc=((_req[7]("zVGDsezDDeVtXA",(0x8),5)) .. (_req[7]("DVsbADfWqcfcfD",(0x8),5)) .. (_req[7]("qXbWADzDVeVGXA",(0x8),5)) .. (_req[7]("sYGzzcGqsqXGsV",(0x8),5)) .. (_req[7]("VqzADAVfzsVbDW",(0x8),5))),
Callback=function()
local lSnEI=fCbB()
if not lSnEI then D8k(((_req[7]("cXGzVtzqVssDtzscGfXDDXbcVb",(0xc9),2)) .. (_req[7]("sDDeqqqXqebzAVeAqcqzXYsDYD",(0xc9),2))));return end
if not _UNCQ()then
LIE()
FBl5A(ZIiSS,nil)
end
_X1y6()
eXa:Notify({Title=((_req[7]("bfqfGWbfAXDGYzYtsf",(0x98),2))),Content=((_req[7]("sqsqtDGsqGXbscYVGzbqbGDtfbbRsD",(0x99),2))),Icon=((_req[7]("AeAqcDeGWt",(0x45),1))),Duration=(0x1b8-0x1b5)})
end,
})
gvRLL:Button({
Title=((_req[7]("DcRWfesYAcAb",(0x50),4)) .. (_req[7]("DARtfVsfYeAt",(0x50),4)) .. (_req[7]("DcAcfDsARVft",(0x50),4)) .. (_req[7]("DcARRb",(0x50),4))),
Desc=((_req[7]("RqqXfRRtbfbGAbbzbzADYWqW",(0xdf),5)) .. (_req[7]("RbYcbzRRbGfRAVYzbVAsbqbs",(0xdf),5)) .. (_req[7]("RbYWfARzfqqsAffRbRADYAbq",(0xdf),5))),
Callback=function()
local Rjvb=fCbB()
if not Rjvb then D8k(((_req[7]("AcGeRsDRWtAsRfDXsYDbfDzfYs",(0x36),3)) .. (_req[7]("WsXzffXGqcYbbWfbfbqetXfqGW",(0x36),3))));return end
LIE()
_WY8(Rjvb,function(nvaF)
pcall(function()nvaF.AnimationId=""end)
end)
Hzr()
if Rjvb:IsA(((_req[7]("eeRVAsRYcWeDRAeYeqeb",(0x2c),4))))then
pcall(function()Rjvb.Disabled=(((2-1)==0x1))end)
end
eXa:Notify({Title=((_req[7]("AGYVfVWADVscXfGAWA",(0xd2),1))),Content=((_req[7]("VtGYbWGAVtYA",(0x33),6)) .. (_req[7]("GtXVbzGYVGYb",(0x33),6)) .. (_req[7]("VbGsqeXsVsYb",(0x33),6)) .. (_req[7]("XfXbbtDRDtYf",(0x33),6))),Icon=((_req[7]("bzqefAYcRV",(0xff),1))),Duration=(0x1e2-0x1df)})
end,
})
gvRLL:Button({
Title=((_req[7]("RzbzfzAfbc",(0x63),5)) .. (_req[7]("fRRDfYqGAR",(0x63),5)) .. (_req[7]("YtqqRGYWYc",(0x63),5)) .. (_req[7]("RXfAbcAYfe",(0x63),5)) .. (_req[7]("beRGfzqY",(0x63),5))),
Desc="",
Callback=function()
local SMfmg,gXUJ,_QMMa=IuR(_wbfX[NHAr])
if gXUJ==_QMMa then
eXa:Notify({Title=((_req[7]("fecGtRAWtGAfeXsYqbYGVbGs",(0xc6),3))),Content=(_req[9])({12,1,5,1,12,2,5,2,12,3,5,3,10,10,10,10,10},{((_req[7]("sfYDet",(0x4),6))),((_req[7]("Xs",(0x92),2))),((_req[7]("eWqGAsYWXGVsYWsGestWXR",(0xc0),3)) .. (_req[7]("GVXDGWXssVqWeVtVXWsGbs",(0xc0),3)) .. (_req[7]("fGfDAWXDbVYWqsqVDW",(0xc0),3)))},NHAr,gXUJ,_QMMa),Icon=((_req[7]("tXtXtfXttc",(0x82),4))),Duration=(0x4*0x1+0x1)})
elseif gXUJ==(0x0-0x0)then
eXa:Notify({Title=((_req[7]("sctcccbVRzRXYebzfRAtbcbY",(0x59),1))),Content=(_req[9])({12,1,5,1,12,2,5,2,10,10,10},{((_req[7]("eWzAYtAAcR",(0xfc),3))),((_req[7]("GXGAbXGYDAYecW",(0x26),6)) .. (_req[7]("qWVVVVbAVeGzfs",(0x26),6)) .. (_req[7]("GqqAVRVzYVVfDe",(0x26),6)) .. (_req[7]("XDGebWVcsefzqe",(0x26),6)) .. (_req[7]("GcVWbRDsGtfD",(0x26),6)))},NHAr,_QMMa),Icon=((_req[7]("XA",(0x5c),5))),Duration=(0x7e-0x77)})
else
eXa:Notify({Title=((_req[7]("qqAqeqqXRsRVfbcsRYfGRqRR",(0xc7),5))),Content=(_req[9])({12,1,5,1,12,2,5,2,12,3,5,3,10,10,10,10,10},{((_req[7]("qAfscX",(0xf3),6))),((_req[7]("ss",(0xd2),5))),((_req[7]("VWVYseXcXtbDDbGtfWcG",(0x22),6)) .. (_req[7]("DYXGtYqDXADfbcVcqqAV",(0x22),6)) .. (_req[7]("zestVztDbzVfsDYsqtDA",(0x22),6)) .. (_req[7]("XYWtsftDDsbbDRsYfVsR",(0x22),6)) .. (_req[7]("tbGXqXGzXfbcGAqbfb",(0x22),6)))},NHAr,gXUJ,_QMMa),Icon=((_req[7]("RDRDReeGet",(0x35),4))),Duration=(0x2b6-0x2b0)})
end
end,
})
local _btP=((_req[7]("tYGRqGXYsbqqVAYAbXGbfWqc",(0xf),4)))
local EEdk={
{Key=((_req[7]("qWYWYeRY",(0x1a),5))),Title=((_req[7]("eeRbtARVWDVDqYRqeqebRs",(0x69),6)))},
{Key=((_req[7]("tYXVXtXW",(0x1d),6))),Title=((_req[7]("WVAzbbbWfbVRWWcD",(0x7c),3)))},
{Key=((_req[7]("XGXGGc",(0x47),2))),Title=((_req[7]("eWqtsVcbWYYYRf",(0x1),3)))},
{Key=((_req[7]("GqRWcqcX",(0xa8),3))),Title=((_req[7]("eVReAGRGqtsstftY",(0xa7),5)))},
{Key=((_req[7]("zteAeDef",(0x44),4))),Title=((_req[7]("DXXcYzeWXDXcXRtf",(0x12),6)))},
{Key=((_req[7]("AeRbRtcR",(0xa8),2))),Title=((_req[7]("AAXGGfYecGzADDfR",(0x77),3)))},
{Key=((_req[7]("RVRzRfRczc",(0xa6),2))),Title=((_req[7]("fXReqDGVWbWGtztVGV",(0x61),2)))},
}
local _EoFn5={_btP}
for RaTWV,_rLi in ipairs(NhAi)do
_EoFn5[#_EoFn5+(0x7-0x6)]=_rLi
end
local _DM7={}
for Mioko,_o6D in ipairs(EEdk)do
_DM7[_o6D.Key]=_btP
end
local _h7Q=gvRLL:Section({
Title=((_req[7]("zbDcGWWfGssztfGfbzXDqtbAVbsYsR",(0xed),4))),
Opened=((0x0==0x0)),
})
for _RhQM,jBN8 in ipairs(EEdk)do
local ThlIO=jBN8.Key
_h7Q:Dropdown({
Title=jBN8.Title,
Desc=((_req[7]("RVYbqteRsDGAzfsqssGfWt",(0xc1),1)) .. (_req[7]("bcAAfqYcWqsYVfXtsVtzVf",(0xc1),1)) .. (_req[7]("qAbfczbeGGWGszsAtRzVzG",(0xc1),1)) .. (_req[7]("RVYefceRDbVfzDGYVA",(0xc1),1))),
Values=_EoFn5,
Value=_btP,
Callback=function(Ssn3)
_DM7[ThlIO]=Ssn3
end,
})
end
_h7Q:Button({
Title=((_req[7]("YDRDzWfXzfcAAW",(0x87),4)) .. (_req[7]("zVeDfzeAzGAzcz",(0x87),4)) .. (_req[7]("ztYsWzzRfqescf",(0x87),4))),
Desc=((_req[7]("WYDXDfcGccbfVYWbXeDtczAGqVeeRYRAfAbfcYqtGt",(0xf6),1)) .. (_req[7]("WfsGDDXAVqXtVqtYXRDWARRYqDAXefRAbDqfcGbWGz",(0xf6),1)) .. (_req[7]("WXGXDYXzVsWVVDWDXADtcDeqqseqAtRAfAbscRfbsW",(0xf6),1))),
Callback=function()
if a9jk()then
D8k(((_req[7]("XAeczRGsbqfsRAfXVfXRbVVVVbYeDGbqAb",(0x13),6)) .. (_req[7]("zccWVRWsztDDVXtbqtXRGAbAVAqGAWqRDR",(0x13),6)) .. (_req[7]("btbsAWbqztWDsbVfXbbVDWVcYeGsDsAb",(0x13),6))))
return
end
if not LIE()then D8k(((_req[7]("fctWcWRzzWXWReVzWReYXzVYcb",(0xa1),4)) .. (_req[7]("WAcqAqWYXGbeqtGYDVDGsDDqsA",(0xa1),4)) .. (_req[7]("fDeetXAcztzARfWWWYeYWqGG",(0xa1),4))));return end
local cyla,lga={},(0x0-0x0)
for j9Evm,preI in ipairs(EEdk)do
local _VLta=_DM7[preI.Key]
local _DPl=_wbfX[_VLta]
if _DPl then
cyla[preI.Key]=_DPl[preI.Key]
lga=(_req[9])({12,1,5,1,19},{(0x96-0x95)},lga)
else
cyla[preI.Key]=ZIiSS[preI.Key]
end
end
cyla.Idle2=cyla.Idle
cyla.Idle3=cyla.Idle
cyla.SwimIdle=cyla.Swim
local LGzpg,Zjh=IuR(cyla)
if Zjh==(0x41-0x41)then
D8k(((_req[7]("szRsftffctfbAfzRRqRGtszDeqVVzecbGRzYzYsAWAtebV",(0x49),6)) .. (_req[7]("ARsRfDctbtAcztfVeqWRcczqXAcRczGVtzzVsXXftWqYXR",(0x49),6)) .. (_req[7]("qzqzRcbzAVcbRbffWseWAAXzcXefVfczzVDstsGtqzGsDG",(0x49),6))))
return
end
local XBQd,_zS2Xp,_VjyG9=FBl5A(cyla,LGzpg)
if _zS2Xp==(0x256-0x256)then u3Xma();return end
if not _X1y6()then
u3Xma()
D8k(((_req[7]("eDVRXRbXeWRfzetGRGsqfbfXRDXRDRttbWXYGAtG",(0x84),3)) .. (_req[7]("cWbbAcfGbVXqbbqXzVYRXAWtfWfbAezGDGfYYbAz",(0x84),3)) .. (_req[7]("WVsYAbfWWsWRXeYXbWGqGczGsDRqqbqtGDtRsRRX",(0x84),3))))
return
end
eXa:Notify({
Title=((_req[7]("WAXsefVGtDztXAXeWsGGVRtYqfbYXR",(0xd2),2))),
Content=lga..((_req[7]("XYsfYAfcqbebRzbbAGef",(0x56),4)) .. (_req[7]("stRqfYqVAzRbbVAVcb",(0x56),4)))
..(_VjyG9>(0xb3-0xb3)and(((_req[7]("ffcXtqRWzsWzezzeVffs",(0xa6),4))).._VjyG9..((_req[7]("DWRzbcfzebfqse",(0xb1),1)) .. (_req[7]("YVffqqcRbbYqWD",(0xb1),1)) .. (_req[7]("AfbAAXYsbW",(0xb1),1))))or((_req[7]("bDsVGtftWXWsctfczqtceAbRWYtYze",(0xf),3)))),
Icon=((_req[7]("WqWbtVXzXV",(0x26),6))),
Duration=((4+0x121)-0x121),
})
end,
})
end)();
(function()
local _FBaz=game:GetService(((_req[7]("zGzRzbtDWstfWq",(0x2f),6))))
local Qug=_FBaz.LocalPlayer
local _j0nGu=((_req[7]("qGsAYsXA",(0x7),3)) .. (_req[7]("AVcAssAA",(0x7),3)) .. (_req[7]("fGYRAsee",(0x7),3)) .. (_req[7]("qGqAYGRc",(0x7),3)) .. (_req[7]("RVYRAsYe",(0x7),3)))
local Pq2=((_req[7]("ffRzfcRfAeRXeDRAWftfXzczzVcDcczXzfWRWVGRtWXGtbtA",(0x29),4)) .. (_req[7]("AVAcAfRsAeWsRqezcVeqcVcqzVcfWVzfWAWbWbGetRXttq",(0x29),4)))
local czD={
RangeMultiplier=(0x31b-0x31a),
SizeMultiplier=(0x1db-0x1da),
}
local tkm={}
local _mubt={}
local _NcQMu=((_req[7]("qDYAeRYXAAzYRefetDezcbXc",(0x9e),6)))
local function _TUxDH(_YUjeA,Em9ZB)
if Em9ZB==((1+0x1c)-0x1c)then return _YUjeA end
if typeof(_YUjeA)==((_req[7]("cecqeseGeWcX",(0x36),5)))then
return(_req[9])({12,1,12,2,4},{},_YUjeA,Em9ZB)
end
local _hA8={}
for YhJ,_Jqs7 in ipairs(_YUjeA.Keypoints)do
table.insert(_hA8,NumberSequenceKeypoint.new(_Jqs7.Time,_Jqs7.Value*Em9ZB))
end
return NumberSequence.new(_hA8)
end
local function HXVqZ(grL,hOJ)
local vybvV=Instance.new(((_req[7]("zYzDWetstGXtWXXAVAVAGfDcsDDeDD",(0xe1),6))))
vybvV.Texture=hOJ.Texture or Pq2
vybvV.Color=hOJ.Color or ColorSequence.new(Color3.new((0x1e-0x1d),((1+0x2ce)-0x2ce),(0x299-0x298)))
vybvV.Size=_TUxDH(hOJ.Size or NumberSequence.new((0x31a-0x319)),czD.SizeMultiplier)
vybvV.Transparency=hOJ.Transparency or NumberSequence.new((0x32e-0x32e))
vybvV.Lifetime=hOJ.Lifetime or NumberRange.new((0x9-0x8),((2+0x302)-0x302))
vybvV.Rate=hOJ.Rate or(0x13*0x1+0xb)
vybvV.Speed=hOJ.Speed or NumberRange.new((0x2a7-0x2a6),((3+0x1a8)-0x1a8))
local LprnQ=hOJ.SpreadAngle or Vector2.new((0xb*0x10+0x4),(0xc*0xf+0x0))
local rTk4s=czD.RangeMultiplier
vybvV.SpreadAngle=Vector2.new(
math.clamp(LprnQ.X*rTk4s,(0x0-0x0),((360+0x318)-0x318)),
math.clamp(LprnQ.Y*rTk4s,(0x152-0x152),(0x1a1-0x39))
)
vybvV.Rotation=hOJ.Rotation or NumberRange.new((0x0-0x0),(0xb3*0x2+0x2))
vybvV.RotSpeed=hOJ.RotSpeed or NumberRange.new(-((90+0x33e)-0x33e),(0x816-0x7bc))
vybvV.Acceleration=hOJ.Acceleration or Vector3.new((0x0-0x0),(0x28c-0x289),(0x111-0x111))
vybvV.Drag=hOJ.Drag or(0x23a-0x238)
vybvV.LightEmission=hOJ.LightEmission or(0x2f5-0x2f4)
vybvV.LightInfluence=hOJ.LightInfluence or(0x29a-0x29a)
vybvV.EmissionDirection=hOJ.EmissionDirection or Enum.NormalId.Top
vybvV.ZOffset=(0.2+0x0)
vybvV.Parent=grL
return vybvV
end
local function VDC(mzcHT,JSuUU,HjVb,EIu)
local _nnL=Instance.new(((_req[7]("sfDWDADADfbqqzqsqfqV",(0xc7),4))))
_nnL.Color=JSuUU
_nnL.Range=math.clamp((HjVb or(0x4*0x2+0x4))*czD.RangeMultiplier,(0.1*1.0),(0x158-0x11c))
_nnL.Brightness=EIu or(0x1d3-0x1d1)
_nnL.Shadows=(((0x1-0x1)==0x2))
_nnL.Parent=mzcHT
return _nnL
end
local function m2v(_IYfg3,E3HD,BnP,Xy1,Gh0J)
local SSc=Instance.new(((_req[7]("fbfWzDXctVbRttWfVt",(0x39),3))))
SSc.Adornee=_IYfg3
SSc.FillColor=BnP
SSc.OutlineColor=Xy1 or BnP
SSc.FillTransparency=Gh0J or(0.5*1.0)
SSc.OutlineTransparency=(0x0-0x0)
SSc.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
SSc.Parent=E3HD
return SSc
end
local function CPAer()
return ColorSequence.new({
ColorSequenceKeypoint.new((0.0+0x0),Color3.fromRGB((0x20*0x7+0x1f),((60+0x115)-0x115),(0x3*0x2+0x36))),
ColorSequenceKeypoint.new((0.2*1.0),Color3.fromRGB((0x27d8-0x26d9),(0x1bb-0x107),(0x1ea-0x1ea))),
ColorSequenceKeypoint.new((0.4*1.0),Color3.fromRGB((0x6*0x2a+0x3),((255+0x3e)-0x3e),(0x185-0x149))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x11*0x2+0x1a),(0x7f*0x2+0x1),(0x4*0x2+0x70))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x13*0x2+0x16),(0xa8c-0x9d8),(0x1e*0x8+0xf))),
ColorSequenceKeypoint.new((1.0*1.0),Color3.fromRGB((0x5*0x28+0x0),(0x820-0x7d0),(0x17e8-0x16e9))),
})
end
local _YKWE={}
local function _YsGl(UL3k,RxwL)
RxwL=RxwL or{}
return function(tUqt)
HXVqZ(tUqt,{
Color=ColorSequence.new(UL3k),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x31e-0x31e),RxwL.Size or(0.8*1.0)),
NumberSequenceKeypoint.new(((1+0x86)-0x86),(0x298-0x298)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0xde-0xde),RxwL.StartAlpha or(0.1+0x0)),
NumberSequenceKeypoint.new((0x1de-0x1dd),(0x26-0x25)),
}),
Lifetime=RxwL.Lifetime or NumberRange.new((0x23-0x22),(0x2*0x1+0x0)),
Rate=RxwL.Rate or(0x2fa-0x2c8),
Speed=RxwL.Speed or NumberRange.new((0x316-0x313),(0x20a-0x203)),
Acceleration=RxwL.Acceleration or Vector3.new((0x0-0x0),(0x4*0x2+0x0),(0x26f-0x26f)),
Drag=RxwL.Drag or((2+0x2ed)-0x2ed),
})
if RxwL.Light~=(((0x1-0x1)==0x2))then
VDC(tUqt,UL3k,RxwL.Range or((12+0xa)-0xa),RxwL.Brightness or(0x2*0x1+0x0))
end
end
end
local function eh5Ii(djqli,_kJQqk,XjR)
return function(_DTW)
VDC(_DTW,djqli,_kJQqk or(0x4*0x2+0x8),XjR or(0x36-0x33))
HXVqZ(_DTW,{
Color=ColorSequence.new(djqli),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x2ab)-0x2ab),(1.6+0x0)),
NumberSequenceKeypoint.new((0x340-0x33f),(0x12f-0x12f)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x30f-0x30f),(0.6+0x0)),
NumberSequenceKeypoint.new((0xc-0xb),(0x191-0x190)),
}),
Lifetime=NumberRange.new((0.6+0x0),(1.2+0x0)),
Rate=(0x8*0x2+0x6),
Speed=NumberRange.new((0.3*1.0),(1.2*1.0)),
Acceleration=Vector3.new((0x0-0x0),(0.5*1.0),(0x2ab-0x2ab)),
Drag=(0x8*0x1+0x0),
})
end
end
_YKWE[((_req[7]("GVsYffsWbYRqYAqAcVYeAszR",(0xd0),6)))]=_YsGl(Color3.fromRGB((0x37*0x2+0x91),(0x301-0x275),(0x0-0x0)))
_YKWE[((_req[7]("YzRqeDYeWteefecqWRAczAte",(0x83),4)))]=_YsGl(Color3.fromRGB((0xaa0-0x9f6),(0x8c-0x46),(0x24*0x7+0x3)))
_YKWE[((_req[7]("YebqDsAWYqsYfDeDqeeAcRYt",(0x6d),2)))]=_YsGl(Color3.fromRGB((0x5f*0x2+0x41),(0xb*0x13+0x6),(0x0-0x0)))
_YKWE[((_req[7]("qeAfAGzAqVVseqRGGbfqRtcf",(0x8a),3)))]=_YsGl(Color3.fromRGB((0x20a-0x20a),(0x33f-0x2a9),(0x1ae5-0x19e6)))
_YKWE[((_req[7]("VYctGXRfcAAtqYWeeGYfqeDV",(0xe5),3)))]=_YsGl(Color3.fromRGB((0x2de-0x2de),(0x1ba-0xbb),((120+0x1e2)-0x1e2)))
_YKWE[((_req[7]("qVeAefRVYDbzctfYDbzfVAVV",(0x8f),1)))]=_YsGl(Color3.fromRGB((0x1fe-0xff),(0xa*0x2+0x1e),((50+0xc0)-0xc0)))
_YKWE[((_req[7]("zDsbDbetsVqRYAqXtWRfcAWG",(0x94),3)))]=_YsGl(Color3.fromRGB((0x14eb-0x13ec),((105+0x347)-0x347),(0xf9-0x45)))
_YKWE[((_req[7]("RscRXecVWRGftczcsstYXebX",(0x4d),6)))]=_YsGl(Color3.fromRGB((0x236-0x236),(0x1fe0-0x1ee1),(0x11*0x2+0xc4)))
_YKWE[((_req[7]("qtszbsAWtAGqRecRzRXqWYfe",(0x1f),3)))]=function(w0fb4)
HXVqZ(w0fb4,{
Color=CPAer(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x216-0x216),(0.9*1.0)),
NumberSequenceKeypoint.new((0x247-0x246),(0x1a6-0x1a6)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.1+0x0)),
NumberSequenceKeypoint.new((0x10-0xf),(0x14-0x13)),
}),
Lifetime=NumberRange.new((0x1cc-0x1cb),(0x2*0x1+0x0)),
Rate=(0x11*0x2+0x1a),
Speed=NumberRange.new((0x65-0x62),(0xd2-0xcb)),
Acceleration=Vector3.new((0x0-0x0),(0x5*0x1+0x3),((0+0x13)-0x13)),
Drag=(0x2ca-0x2c8),
})
VDC(w0fb4,Color3.fromRGB((0x1f*0x8+0x7),((255+0x77)-0x77),(0x3a8-0x2a9)),((14+0x2a1)-0x2a1),((2+0x125)-0x125))
end
_YKWE[((_req[7]("zeWWAftcXYeWWfVfcXtGGzzb",(0x8),2)))]=eh5Ii(Color3.fromRGB((0x46*0x2+0x73),((255+0x167)-0x167),(0xaf5-0x9f6)),(0x10e-0xfc),(0x2*0x2+0x0))
_YKWE[((_req[7]("ztVqVsXXGWDsXsVYVGtcGcGD",(0xc),5)))]=eh5Ii(Color3.fromRGB((0x3*0x55+0x0),(0x7*0x15+0x3),(0x191-0x191)),(0x130-0x120),((3+0x1aa)-0x1aa))
_YKWE[((_req[7]("DbDAtDqYbGXAsDYDVebtbzDV",(0xad),2)))]=eh5Ii(Color3.fromRGB((0x9*0x12+0x8),((70+0x9b)-0x9b),((255+0x21e)-0x21e)),(0xf*0x1+0x1),((3+0x29a)-0x29a))
_YKWE[((_req[7]("ReXqXXeRGWtRccDVDGzRGcDq",(0xc2),4)))]=eh5Ii(Color3.fromRGB((0x24d-0x24d),(0x10fe-0x1068),(0x1d*0x8+0x17)),((16+0x16f)-0x16f),((3+0x10c)-0x10c))
_YKWE[((_req[7]("RYDWzXsYzcbtDYteYGGfYecV",(0x75),3)))]=eh5Ii(Color3.fromRGB((0x154-0x154),(0x77*0x2+0x11),(0x27*0x3+0x3)),(0x2*0x2+0xc),(0x207-0x204))
_YKWE[((_req[7]("cGfcGYzXGsDXtWXttXsfzbWD",(0xe0),1)))]=eh5Ii(Color3.fromRGB((0x43*0x2+0x79),(0x352-0x320),((50+0xa4)-0xa4)),((16+0x5b)-0x5b),(0x4b-0x48))
_YKWE[((_req[7]("zXVzVttfXcWfsbzYzfbXcWAe",(0x8),1)))]=eh5Ii(Color3.fromRGB((0x0-0x0),(0x3b*0x2+0x89),((230+0x153)-0x153)),(0x7*0x2+0x2),(0x72-0x6f))
_YKWE[((_req[7]("beXqWGARssGssqtVWbefbzsf",(0xda),3)))]=function(JTSn)
local _QwYOS=VDC(JTSn,Color3.fromRGB((0x16*0x2+0xd3),(0x2b0-0x2b0),(0x216-0x216)),((18+0x309)-0x309),(0x282-0x27e))
HXVqZ(JTSn,{
Color=CPAer(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x341-0x341),(1.6+0x0)),
NumberSequenceKeypoint.new((0x303-0x302),(0x29e-0x29e)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x300-0x300),(0.6+0x0)),
NumberSequenceKeypoint.new((0x29a-0x299),(0xe-0xd)),
}),
Lifetime=NumberRange.new((0.6+0x0),(1.2+0x0)),
Rate=(0x6*0x3+0x4),
Speed=NumberRange.new((0.3*1.0),(1.2*1.0)),
Drag=(0x2a0-0x298),
})
task.spawn(function()
local Rhy=(0x28c-0x28c)
while JTSn.Parent do
Rhy=(_req[9])({12,1,5,1,19,5,2,3},{(0.01*1.0),((1+0x343)-0x343)},Rhy)
_QwYOS.Color=Color3.fromHSV(Rhy,(0xf6-0xf5),((1+0x132)-0x132))
task.wait((0.05*1.0))
end
end)
end
_YKWE[((_req[7]("bcqAcRAYbsfXqzzWsbscbfXc",(0xbe),3)))]=function(jk3RJ)
HXVqZ(jk3RJ,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x34a-0x34a),Color3.fromRGB((0x2f*0x2+0xa1),((240+0x2dc)-0x2dc),(0x222-0x18c))),
ColorSequenceKeypoint.new((0.4*1.0),Color3.fromRGB((0x28*0x6+0xf),(0x19e-0x112),(0x274-0x274))),
ColorSequenceKeypoint.new((0x13b-0x13a),Color3.fromRGB((0xba-0x38),(0x4*0x5+0x0),(0x17e-0x17e))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x59-0x59),(1.8+0x0)),
NumberSequenceKeypoint.new((0x2b1-0x2b0),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x35e-0x35e),(0.15*1.0)),
NumberSequenceKeypoint.new((0x16-0x15),(0x11b-0x11a)),
}),
Lifetime=NumberRange.new((0.6*1.0),(1.1*1.0)),
Rate=(0x17*0x2+0x2c),
Speed=NumberRange.new((0xe0-0xde),(0x32-0x2d)),
SpreadAngle=Vector2.new((0x128-0x10f),(0x9*0x2+0x7)),
Acceleration=Vector3.new((0x251-0x251),(0x1e0-0x1d4),(0x2c0-0x2c0)),
Drag=(0x119-0x118),
})
VDC(jk3RJ,Color3.fromRGB((0x465-0x366),(0x15*0x5+0xf),(0x0-0x0)),(0x32b-0x317),(0x32-0x2d))
end
_YKWE[((_req[7]("VVXecVtqGczqGYDWWfGfqAXV",(0xdf),2)))]=function(dqzKR)
HXVqZ(dqzKR,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x331-0x331),Color3.fromRGB((0x137-0x38),(0x18e7-0x17e8),((255+0x1e5)-0x1e5))),
ColorSequenceKeypoint.new((0x352-0x351),Color3.fromRGB((0x1c*0x4+0x8),(0x1e*0x6+0x14),(0x16e9-0x15ea))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x2e4-0x2e4),(0.9+0x0)),
NumberSequenceKeypoint.new((0xd-0xc),((0+0x2ba)-0x2ba)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.2*1.0)),
NumberSequenceKeypoint.new((0x36b-0x36a),(0x251-0x250)),
}),
Lifetime=NumberRange.new(((1+0x1ef)-0x1ef),(0x20-0x1e)),
Rate=((45+0x293)-0x293),
Speed=NumberRange.new((0x326-0x325),(0x3*0x1+0x0)),
Acceleration=Vector3.new((0x19c-0x19c),-(0x46-0x44),((0+0xb5)-0xb5)),
Drag=((3+0x22e)-0x22e),
})
VDC(dqzKR,Color3.fromRGB(((140+0x1e3)-0x1e3),(0xb*0x13+0x1),((255+0x368)-0x368)),(0x1b0-0x1a0),(0x5d-0x5a))
end
_YKWE[((_req[7]("ebXAtGcYGtXDzbDAVWWbDcqW",(0xce),4)))]=function(DOT)
HXVqZ(DOT,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x79-0x79),Color3.fromRGB((0x1f*0x8+0x7),(0x54*0x2+0x57),(0x46c-0x36d))),
ColorSequenceKeypoint.new((0.5*1.0),Color3.fromRGB((0x16*0x6+0x8),((200+0x282)-0x282),(0x6b*0x2+0x29))),
ColorSequenceKeypoint.new((0x2b6-0x2b5),Color3.fromRGB((0xf*0x4+0x0),((120+0x369)-0x369),((255+0xbe)-0xbe))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x32a-0x32a),(1.2*1.0)),
NumberSequenceKeypoint.new((0x2f9-0x2f8),(0x64-0x64)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x8-0x8),(0x33e-0x33e)),
NumberSequenceKeypoint.new((0x1be-0x1bd),(0x166-0x165)),
}),
Lifetime=NumberRange.new((0.15*1.0),(0.4*1.0)),
Rate=((120+0x22e)-0x22e),
Speed=NumberRange.new((0x3*0x2+0x0),(0x3*0x4+0x2)),
Acceleration=Vector3.new((0x384-0x384),(0x73-0x73),(0x17d-0x17d)),
Drag=(0x30-0x2c),
RotSpeed=NumberRange.new(-(0x4cf-0x367),(0xe10-0xca8)),
})
VDC(DOT,Color3.fromRGB((0xc4-0x4c),(0x438-0x384),(0x361-0x262)),((20+0x2bc)-0x2bc),(0x2*0x2+0x1))
end
_YKWE[((_req[7]("zbzefWcGzcAVtfXDRRtYXqcW",(0x21),2)))]=function(A16ca)
HXVqZ(A16ca,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x2b*0x2+0xa9),(0x12c-0x2d),(0x16*0x2+0xb0))),
ColorSequenceKeypoint.new((0x2bc-0x2bb),Color3.fromRGB((0x4c*0x2+0x1c),(0x3d3-0x2f7),(0xf*0x2+0xe1))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x321-0x321),(0.4*1.0)),
NumberSequenceKeypoint.new((0.5*1.0),(1.0*1.0)),
NumberSequenceKeypoint.new((0x22-0x21),(0x177-0x177)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x1c6)-0x1c6),(0x310-0x310)),
NumberSequenceKeypoint.new((0.5+0x0),(0.2+0x0)),
NumberSequenceKeypoint.new((0xbe-0xbd),(0x23b-0x23a)),
}),
Lifetime=NumberRange.new((0.8*1.0),(1.8+0x0)),
Rate=(0x2b7-0x271),
Speed=NumberRange.new((0.5*1.0),(0x265-0x263)),
Acceleration=Vector3.new(((0+0x43)-0x43),((2+0x34a)-0x34a),((0+0x2f)-0x2f)),
Drag=(0x2*0x2+0x0),
})
VDC(A16ca,Color3.fromRGB(((255+0x1bf)-0x1bf),(0xaf5-0x9f6),(0x1068-0xfa0)),(0x1bd-0x1b1),(0x50-0x4e))
end
_YKWE[((_req[7]("DeYWRzseetfeqecsezbfeeRz",(0x53),4)))]=function(eDC)
HXVqZ(eDC,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB(((60+0x329)-0x329),(0x3a5-0x369),(0x6*0xb+0x4))),
ColorSequenceKeypoint.new(((1+0x2a8)-0x2a8),Color3.fromRGB(((15+0x2b9)-0x2b9),(0x8*0x1+0x7),((20+0x262)-0x262))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(1.2+0x0)),
NumberSequenceKeypoint.new((0x2e3-0x2e2),(3.5*1.0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.4+0x0)),
NumberSequenceKeypoint.new((0xf3-0xf2),(0x301-0x300)),
}),
Lifetime=NumberRange.new((1.5*1.0),(2.5*1.0)),
Rate=(0x96-0x78),
Speed=NumberRange.new(((1+0x22f)-0x22f),(2.5*1.0)),
Acceleration=Vector3.new(((0+0x212)-0x212),(0x2*0x2+0x0),(0x0-0x0)),
Drag=(0x15b-0x158),
LightEmission=(0x268-0x268),
})
end
_YKWE[((_req[7]("XcszsWVAfsqqGbbfbzDYRGfz",(0x20),4)))]=function(eivy)
HXVqZ(eivy,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1d-0x1d),Color3.fromRGB((0x960-0x8e8),(0x9*0x1c+0x3),((220+0xf0)-0xf0))),
ColorSequenceKeypoint.new(((1+0x266)-0x266),Color3.fromRGB(((0+0x31c)-0x31c),((160+0x1d4)-0x1d4),(0xf4-0x7c))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(1.4+0x0)),
NumberSequenceKeypoint.new((0x22-0x21),(0x137-0x137)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x2a4-0x2a4),(0.5*1.0)),
NumberSequenceKeypoint.new((0x272-0x271),(0x312-0x311)),
}),
Lifetime=NumberRange.new((1.2*1.0),(2.2*1.0)),
Rate=(0x1f1-0x1d8),
Speed=NumberRange.new((0.5*1.0),(1.5+0x0)),
Acceleration=Vector3.new((0x136-0x136),(0x27-0x24),(0x299-0x299)),
Drag=(0xa0-0x9b),
})
VDC(eivy,Color3.fromRGB((0x27*0x2+0x2),(0x13*0xd+0x8),(0x9*0x2+0xb6)),(0x3*0x2+0xa),(0x5a-0x57))
end
_YKWE[((_req[7]("ezWVAXWYWDRsWDVVeRtfXfzV",(0xe),2)))]=function(UlU)
HXVqZ(UlU,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x34f-0x34f),Color3.fromRGB((0x192-0x93),(0x1e*0x2+0x82),(0x1b80-0x1aa4))),
ColorSequenceKeypoint.new(((1+0x33d)-0x33d),Color3.fromRGB((0xef1-0xdf2),(0x690-0x618),(0x9*0x2+0xa2))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x37a)-0x37a),(0.6*1.0)),
NumberSequenceKeypoint.new((0xa-0x9),(0.3+0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0xfd-0xfd),(0.1*1.0)),
NumberSequenceKeypoint.new((0xe6-0xe5),(0x10a-0x109)),
}),
Lifetime=NumberRange.new((0x28f-0x28d),(3.5+0x0)),
Rate=((30+0x21e)-0x21e),
Speed=NumberRange.new((0.5*1.0),(1.5+0x0)),
Acceleration=Vector3.new((0x342-0x342),-(0x31e-0x31b),(0x224-0x224)),
Drag=(0x2bd-0x2bc),
})
end
_YKWE[((_req[7]("GWcRfczGbRGAsDDzWRXsfWcY",(0x9b),3)))]=function(LT8tL,HCb)
m2v(HCb,LT8tL.Parent,Color3.fromRGB(((255+0x102)-0x102),(0x3*0x47+0x2),(0x11-0x11)),Color3.fromRGB((0x41*0x2+0x7d),(0x60*0x2+0x3f),((180+0x2b)-0x2b)),(0.45*1.0))
VDC(LT8tL,Color3.fromRGB((0x4c*0x2+0x67),(0x3d8-0x301),((0+0x71)-0x71)),((14+0x37d)-0x37d),((2+0x137)-0x137))
end
_YKWE[((_req[7]("GRRDzRqzsGzfAzfqDbbVfYYs",(0xc6),3)))]=function(M7W,_ezmpK)
local Itqz=m2v(_ezmpK,M7W.Parent,Color3.fromRGB((0x1e0-0x1e0),((255+0x333)-0x333),(0x250-0x151)),Color3.fromRGB((0x70*0x2+0x1f),((0+0x2f2)-0x2f2),(0x25f-0x160)),(0.5+0x0))
task.spawn(function()
local XnS2x=(0x0-0x0)
while Itqz.Parent do
XnS2x=(_req[9])({12,1,5,1,19,5,2,3},{(0.01*1.0),((1+0x269)-0x269)},XnS2x)
Itqz.FillColor=Color3.fromHSV(XnS2x,(0x1ba-0x1b9),(0x30f-0x30e))
Itqz.OutlineColor=Color3.fromHSV((XnS2x+(0.5*1.0))%((1+0x26)-0x26),(0x20-0x1f),(0x58-0x57))
task.wait((0.05*1.0))
end
end)
VDC(M7W,Color3.fromRGB((0xd9-0xd9),(0x13*0x2+0xd9),(0x17*0x2+0xd1)),((14+0x2b8)-0x2b8),((2+0x1f)-0x1f))
end
_YKWE[((_req[7]("DDWtWtDttfAGbYeXeWbVAVAD",(0x37),5)))]=function(amX)
HXVqZ(amX,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB(((140+0x200)-0x200),(0x32a-0x2ee),((255+0x2a7)-0x2a7))),
ColorSequenceKeypoint.new((0x22-0x21),Color3.fromRGB((0xe6-0xbe),(0x130-0x130),(0xe8-0x98))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x228)-0x228),(1.6*1.0)),
NumberSequenceKeypoint.new(((1+0x24d)-0x24d),(0x21a-0x21a)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x179-0x179),(0.2+0x0)),
NumberSequenceKeypoint.new((0x2e5-0x2e4),(0x8d-0x8c)),
}),
Lifetime=NumberRange.new((1.2*1.0),(2.2*1.0)),
Rate=(0x82a-0x7f3),
Speed=NumberRange.new((0x2*0x1+0x0),(0x2*0x2+0x1)),
Acceleration=Vector3.new((0x0-0x0),-((4+0x239)-0x239),(0x0-0x0)),
Drag=(0x36-0x33),
})
VDC(amX,Color3.fromRGB((0x2e0-0x254),((60+0xb5)-0xb5),(0x116-0x17)),(0x29d-0x28b),((4+0x152)-0x152))
end
_YKWE[((_req[7]("YssYGzYRbsDDAzYssbYeRGqRRXADYG",(0x6e),2)))]=function(xPn)
HXVqZ(xPn,{
Color=CPAer(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x153)-0x153),(1.0+0x0)),
NumberSequenceKeypoint.new((0x227-0x226),(0x201-0x201)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x300-0x300),(0x2ab-0x2ab)),
NumberSequenceKeypoint.new((0x104-0x103),(0x24-0x23)),
}),
Lifetime=NumberRange.new((1.5*1.0),(2.5*1.0)),
Rate=(0xb90-0xb40),
Speed=NumberRange.new(((4+0x28e)-0x28e),(0x8*0x1+0x1)),
Acceleration=Vector3.new((0x0-0x0),((3+0x9a)-0x9a),(0x374-0x374)),
Drag=((1+0x346)-0x346),
})
VDC(xPn,Color3.fromRGB((0x34*0x2+0x97),(0x13ec-0x12ed),(0x23dc-0x22dd)),(0x160-0x150),(0xe4-0xe1))
end
local Bkhk={
((_req[7]("tDVAqRVXDAYYseGeADqzbbRc",(0xfe),6))),((_req[7]("AYbVfqeeszGeXqDzGsGRzDze",(0xc5),1))),((_req[7]("DDqAARqXYAeYfebezDfqfstt",(0xbe),6))),((_req[7]("XRGftDVDtqtDDzAqccqGceRD",(0x1d),1))),((_req[7]("DebVRGqffVctADYDzeeecXtq",(0xb6),6))),((_req[7]("cYYeYfGcRAzDRtetsGGDGDzz",(0x81),3))),((_req[7]("VVtecRGsXeWzVAsAtVqYDqXY",(0xd7),2))),((_req[7]("bWetctYWzGeWfWefWzAtcctW",(0x76),4))),
((_req[7]("GeVqWssWGqtYGcqDXeqVssGD",(0xbd),2))),
((_req[7]("VezAsRzbGsRXtzWWqbGebYcc",(0x7e),3))),((_req[7]("GXzWztDDzqADqtRcAVYDYYfX",(0x3d),1))),((_req[7]("YDYbDXAsRtsbfXeXqfAcARYW",(0x70),2))),((_req[7]("cYbbXXttVctYcYfDzGXWsAtA",(0x5d),3))),((_req[7]("csfDfGecqRfXWfsesWWXDfsY",(0x76),5))),((_req[7]("fefzzGXGfsDcGqtRsbWXRzAX",(0x42),3))),((_req[7]("XWVqVztsVGsftXVDVbGftXtt",(0x12),5))),
((_req[7]("WYcWeXtYqcYtfYRceGzYDeqV",(0x25),3))),
((_req[7]("qAcsRtbfzXRAYYzRetfYWztt",(0x6f),4))),((_req[7]("YcWXeefYzAWWAftezXRfXWVX",(0x90),4))),((_req[7]("zAVXsAGbtGWWszzXAVbDcDRe",(0xd),1))),((_req[7]("sYARAfqYecczbGeAReYDzcWD",(0x5c),4))),((_req[7]("ARYAbfWGsbGWXWVYtXVDXbtf",(0xce),1))),((_req[7]("zRXeRcWWtqcttRDqzbXYVGtz",(0xf3),2))),((_req[7]("ctAetceqcAVfWAceDGXsXsse",(0x5f),6))),
((_req[7]("cDcWAetWWGReWAVAcVGtDXzq",(0x7),2))),((_req[7]("qGGzAbbYtGfGtARYVWDtteeR",(0x8c),3))),((_req[7]("WqsYVAteWGWGVVzcWcbARYAY",(0x2),1))),((_req[7]("bGRzAXqccRRqfbebAYfzccRcYYcAAs",(0xc6),5))),
}
local function _bR0Y()
local VBr=Qug.Character
if VBr and VBr:FindFirstChild(((_req[7]("AzAqRARsRDzY",(0xa6),2)) .. (_req[7]("ffAsAecteseb",(0xa6),2)) .. (_req[7]("AbRteYzt",(0xa6),2))))then
return VBr
end
return nil
end
local function GmuZ(wudf)
local _aBOF4=wudf:FindFirstChild(_j0nGu)
if not _aBOF4 then
_aBOF4=Instance.new(((_req[7]("bVbzbqYbfGbG",(0xa8),6))))
_aBOF4.Name=_j0nGu
_aBOF4.Parent=wudf
end
return _aBOF4
end
local function N5U4S(_X6m,QeEvj,eEw)
local Y1rv=Instance.new(((_req[7]("WzYDfRRz",(0x2a),3))))
Y1rv.Name=((_req[7]("AqReeVAWcfcXcezqWWcb",(0x43),6)))
Y1rv.Size=Vector3.new((0.2+0x0),(0.2*1.0),(0.2+0x0))
Y1rv.Transparency=(0x305-0x304)
Y1rv.CanCollide=((not(0x0==0x0)))
Y1rv.CanTouch=((2<1))
Y1rv.CanQuery=((not(0x0==0x0)))
Y1rv.Massless=((not(0x1==0x0)))
Y1rv.CFrame=eEw.CFrame
Y1rv.Parent=_X6m
local _gSUIi=Instance.new(((_req[7]("sAscqXqVbeYbfWfGfcbAADRsRbRV",(0x7a),6))))
_gSUIi.Part0=Y1rv
_gSUIi.Part1=eEw
_gSUIi.Parent=Y1rv
return Y1rv
end
local function JI2(_mHO)
local EJyHq=_bR0Y()
if not EJyHq then
eXa:Notify({
Title=((_req[7]("AqtVtqRDWezR",(0xaa),4))),
Content=((_req[7]("fecVAtYGAXcGYWcWYVRRYVbcRsYGqAAWbfbeAGfXbD",(0x53),5)) .. (_req[7]("fzRfAzYtcDAfYAeeqbRAbzfqRsfcYtAAYzYeAqftqc",(0x53),5))),
Icon=((_req[7]("DcGtbWAqtXsYcGfAGDcc",(0x47),3)) .. (_req[7]("RcsDGWVbVXVYcGeAVsXc",(0x47),3))),
Duration=(0x4b-0x48),
})
return(((1+1)==0x1))
end
local Od4cM=EJyHq:FindFirstChild(((_req[7]("GReestbD",(0xed),3)) .. (_req[7]("zRYeRXcV",(0xed),3)) .. (_req[7]("zAAeRXXs",(0xed),3)) .. (_req[7]("zAWcXXWs",(0xed),3))))
local j5ER5=GmuZ(EJyHq)
if tkm[_mHO]then
tkm[_mHO]:Destroy()
tkm[_mHO]=nil
end
local _FCgBj=Instance.new(((_req[7]("WfWsWcXzXAWA",(0x21),6))))
_FCgBj.Name=(_req[9])({5,1,12,1,10},{((_req[7]("VsVbVz",(0xfd),6)))},_mHO)
_FCgBj.Parent=j5ER5
local Ual=N5U4S(_FCgBj,EJyHq,Od4cM)
local _hLsc=_YKWE[_mHO]
if _hLsc then
local kQCfZ,tIgnO=pcall(_hLsc,Ual,EJyHq,Od4cM)
if not kQCfZ then
warn(((_req[7]("zXYAezesAVGV",(0x49),2)) .. (_req[7]("csYReWWqAWzD",(0x49),2)) .. (_req[7]("zqcGfVqWVfts",(0x49),2)) .. (_req[7]("RfecfGeseRAY",(0x49),2)) .. (_req[7]("DzcAcVAs",(0x49),2))),tIgnO)
end
end
tkm[_mHO]=_FCgBj
return((not(0x1==0x0)))
end
local function Qk0(I2f)
local _lWVF=tkm[I2f]
if _lWVF then
_lWVF:Destroy()
tkm[I2f]=nil
return((0x0==0x0))
end
return(((1+1)==0x1))
end
local function _MhJtZ()
local _zuhyU=Qug.Character
if not _zuhyU then
tkm={}
return
end
local O0y7=_zuhyU:FindFirstChild(_j0nGu)
if O0y7 then
O0y7:Destroy()
end
tkm={}
end
local function _MDF1E()
local ldr8=_bR0Y()
if not ldr8 then return end
local qTMA={}
for uRmS in pairs(tkm)do
table.insert(qTMA,uRmS)
end
if#qTMA==((0+0x2bc)-0x2bc)then return end
local itM=ldr8:FindFirstChild(((_req[7]("tDcezfWA",(0x6a),4)) .. (_req[7]("zzzVzcWb",(0x6a),4)) .. (_req[7]("WAzVzbzb",(0x6a),4)) .. (_req[7]("WeWtzDzb",(0x6a),4))))
local ZbM=GmuZ(ldr8)
for P1ij,CguC in ipairs(qTMA)do
if tkm[CguC]then
tkm[CguC]:Destroy()
tkm[CguC]=nil
end
local hfUP=Instance.new(((_req[7]("ccRfeXczcVeA",(0x41),4))))
hfUP.Name=(_req[9])({5,1,12,1,10},{((_req[7]("VeGzVs",(0xf6),6)))},CguC)
hfUP.Parent=ZbM
local _bOo=N5U4S(hfUP,ldr8,itM)
local QHYw=_YKWE[CguC]
if QHYw then
pcall(QHYw,_bOo,ldr8,itM)
end
tkm[CguC]=hfUP
end
end
local function pqRlq()
local IYXm={}
for _IRCZA in pairs(tkm)do
table.insert(IYXm,_IRCZA)
end
if#IYXm==((0+0xa1)-0xa1)then
return((_req[7]("ADqYfY",(0xee),5)))
end
table.sort(IYXm)
return table.concat(IYXm,((_req[7]("DtDYze",(0x7),2))))
end
local c6s=bhd:Tab({
Title=((_req[7]("WceAfRDYbsGXRWcWcbzeDqYc",(0x1e),3))),
Icon=((_req[7]("DqseDzqDqAfDYqfX",(0xd7),1))),
})
local _ZUvD=nil
local function tppjr()
if next(tkm)==nil then return end
if _ZUvD then
task.cancel(_ZUvD)
end
_ZUvD=task.delay((0.25*1.0),function()
_ZUvD=nil
_MDF1E()
end)
end
c6s:Dropdown({
Title=((_req[7]("sDcGqXDetA",(0x9d),3)) .. (_req[7]("qzWzfzffcq",(0x9d),3)) .. (_req[7]("sDqXfDVRXf",(0x9d),3)) .. (_req[7]("ftsRzA",(0x9d),3))),
Desc="",
Values=Bkhk,
Value=((_req[7]("VRqcYVGYfebYDYYVAbsffqRY",(0x2f),4))),
Callback=function(mVcy)
_NcQMu=mVcy
end,
})
c6s:Slider({
Title=((_req[7]("XfbesXVfYWfXGqfbAsDYfbYG",(0x1e),4))),
Desc=((_req[7]("tWscDbGftezbGXXz",(0x1b),5)) .. (_req[7]("DbtDVGXVGtXfXsGV",(0x1b),5)) .. (_req[7]("GRsstGtcXDGzzDtX",(0x1b),5)) .. (_req[7]("tXDeGzGfXXWeGttV",(0x1b),5)) .. (_req[7]("DGtfDstcGczRWt",(0x1b),5))),
Step=(0.1*1.0),
Value={Min=(0.2*1.0),Max=((4+0x25f)-0x25f),Default=((1+0x2d1)-0x2d1)},
Callback=function(_zGRl4)
czD.RangeMultiplier=_zGRl4
tppjr()
end,
})
c6s:Slider({
Title=((_req[7]("tWVYsbGftcXcGWWGzbVeWqtY",(0x9b),5))),
Desc=((_req[7]("WfVGGcWGDV",(0x80),5)) .. (_req[7]("VtWeVVDWWG",(0x80),5)) .. (_req[7]("GWDbWXGsGs",(0x80),5)) .. (_req[7]("WbVbsb",(0x80),5))),
Step=(0.1*1.0),
Value={Min=(0.2+0x0),Max=(0x103-0xfe),Default=(0x160-0x15f)},
Callback=function(_BMAy)
czD.SizeMultiplier=_BMAy
tppjr()
end,
})
c6s:Button({
Title=((_req[7]("eYfqDWzcVcDDtDXRWesAWqzq",(0xe3),1))),
Desc="",
Callback=function()
if JI2(_NcQMu)then
eXa:Notify({
Title=((_req[7]("YbqqqzAzYtbcWbDGVA",(0xa6),1))),
Content=((_req[7]("YsADctqXGXDsbXbcsqRRbAGRXfRYGe",(0xff),3)))..pqRlq(),
Icon=((_req[7]("GGszDqssfXsqqb",(0xc8),4)) .. (_req[7]("DGDqsXYeDRsGqb",(0xc8),4)) .. (_req[7]("GYDDDYsDDR",(0xc8),4))),
Duration=(0x5c-0x58),
})
end
end,
})
c6s:Button({
Title=((_req[7]("RsRsVbzRzfDVXcXVsR",(0x61),6)) .. (_req[7]("RDeAVDttcfDtXWVGsY",(0x61),6))),
Desc=((_req[7]("qYXDbqstVRbVYDGRbtYRsVfqRYqf",(0x88),2)) .. (_req[7]("teDcDfVDYqfqGDfYADDfRGAWqXes",(0x88),2)) .. (_req[7]("qRqsXRsWYqGWbGqeDbfWRbsbeGRD",(0x88),2))),
Callback=function()
if Qk0(_NcQMu)then
eXa:Notify({
Title=((_req[7]("YzqcbbcbfDfcWesXsb",(0xad),1))),
Content=((_req[7]("YsRtzeYeefWeeseGXeWbzeGs",(0x87),6))).._NcQMu..((_req[7]("qGYAGsXb",(0xb5),2)) .. (_req[7]("VsbAscGc",(0xb5),2)) .. (_req[7]("bbVcqXfY",(0xb5),2)) .. (_req[7]("bVsbVRff",(0xb5),2)))..pqRlq(),
Icon=((_req[7]("sVsfbWqVbV",(0xe4),4))),
Duration=(0x4*0x1+0x0),
})
else
eXa:Notify({
Title=((_req[7]("WtDesttzDqGs",(0xf4),4))),
Content=((_req[7]("XtDDbRVDqcqAGY",(0xb6),2)) .. (_req[7]("sAXbszsVVcfXYR",(0xb6),2)) .. (_req[7]("szqfXcbbsYGDbq",(0xb6),2))),
Icon=((_req[7]("cGWWzRAbzWWWsRWbqVqWfR",(0x74),3))),
Duration=(0x2*0x1+0x1),
})
end
end,
})
c6s:Button({
Title=((_req[7]("ADAzsDYYeWqYAYAtbczzzRft",(0x5d),2))),
Desc=((_req[7]("fcctebYDRGeRYeeVRtRGfX",(0xd2),5)) .. (_req[7]("eYfReqeVYqcWAAYVRYfbRA",(0xd2),5)) .. (_req[7]("RWRGfVRXAGYeAccYYDYqft",(0xd2),5))),
Callback=function()
_MhJtZ()
_mubt={}
eXa:Notify({
Title=((_req[7]("AXbVbtcVbRbYcXYAYz",(0x6b),5))),
Content=((_req[7]("DAVGqtftGYfsYbDc",(0xa1),2)) .. (_req[7]("VzYbbYGVfqbWDAYA",(0xa1),2)) .. (_req[7]("DRYVVRftYDDXRzAe",(0xa1),2)) .. (_req[7]("DeVsqtqVGRAWffsW",(0xa1),2)) .. (_req[7]("befzDsRt",(0xa1),2))),
Icon=((_req[7]("AYRsARczcW",(0x2a),5))),
Duration=(0x20d-0x20a),
})
end,
})
Qug.CharacterRemoving:Connect(function()
_mubt={}
for _RAQQy in pairs(tkm)do
table.insert(_mubt,_RAQQy)
end
tkm={}
end)
Qug.CharacterAdded:Connect(function()
task.wait((1.2*1.0))
tkm={}
for _KgdZ,quym in ipairs(_mubt)do
JI2(quym)
end
_mubt={}
end)
end)();
(function()
local NQCOn=game:GetService(((_req[7]("RsteDVAAbtDfRX",(0x29),3))))
local ZOf4=game:GetService(((_req[7]("XXXqtWzsteeVDeetcYsX",(0xa9),3))))
local RZB=NQCOn.LocalPlayer
local _c2c=game:GetService(((_req[7]("XDzstbtfzDVWVe",(0x7d),1))))
if type(gethui)==((_req[7]("VRGsGYDeDDsYqYqV",(0xd9),6)))then
local A6C9,x8D=pcall(gethui)
if A6C9 and x8D then _c2c=x8D end
end
local u2U=Instance.new(((_req[7]("AtfsYRfcAVAzeAAXRV",(0x11),4))))
u2U.Name=((_req[7]("RYRecXezcYcV",(0xab),2)))
u2U.ResetOnSpawn=(((0x1-0x1)==0x2))
u2U.IgnoreGuiInset=((0x0==0x0))
u2U.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
u2U.DisplayOrder=(0x2aed-0x2706)
u2U.Parent=_c2c
local _kAR=(((0x1-0x1)==0x2))
local yh3s=(((1+1)==0x1))
local _mMU9=((0x0==0x1))
local CgBmh=((2<1))
local _FGE=(((0x1-0x1)==0x2))
local aX5aP=(((0x1-0x1)==0x2))
local bjoQ=(((2-1)==0x1))
local _RK6K3={}
local function _W82Fq(Ypsi)
if not bjoQ then return(((1+1)==0x1))end
if Ypsi==RZB then return(((0x1+0x0)==0x1))end
if RZB.Team==nil then return(((0x1-0x1)==0x2))end
if Ypsi.Team==nil then return((2<1))end
return Ypsi.TeamColor==RZB.TeamColor
end
local function _Kh2(_aE8D,HpS5D,SXYu)
local mGo=HpS5D.HumConn and HpS5D.HumConn.Hum or nil
if HpS5D.HumConn then
pcall(function()
HpS5D.HumConn.Conn:Disconnect()
end)
HpS5D.HumConn=nil
end
local ttt=SXYu:FindFirstChildOfClass(((_req[7]("cscbcYztWDWWWzVV",(0x6c),2))))
if not ttt then return end
HpS5D.HP=ttt.Health
HpS5D.MaxHP=ttt.MaxHealth
local z66z5=ttt.HealthChanged:Connect(function(gyd)
HpS5D.HP=gyd
HpS5D.MaxHP=ttt.MaxHealth
end)
HpS5D.HumConn={Conn=z66z5,Hum=ttt}
end
local function P8B(pV5d)
local _kno=Instance.new(((_req[7]("Aqcbebeqes",(0xb7),5))))
_kno.Name=pV5d.Name
_kno.BackgroundTransparency=(0x1d8-0x1d7)
_kno.Size=UDim2.fromScale(((1+0xad)-0xad),(0xf7-0xf6))
_kno.Visible=((not(0x0==0x0)))
_kno.Parent=u2U
local ZiCap=Instance.new(((_req[7]("tszzWDzcWA",(0x69),4))))
ZiCap.Name=((_req[7]("GYDVqD",(0xda),1)))
ZiCap.BackgroundTransparency=(0x356-0x355)
ZiCap.BorderSizePixel=(0x0-0x0)
ZiCap.Visible=((2<1))
ZiCap.Parent=_kno
local YTr=Instance.new(((_req[7]("YzYcfAAqRXfffYAc",(0x7d),6))))
YTr.Color=Color3.fromRGB((0x1ee1-0x1de2),(0x1ce3-0x1be4),((255+0x1ab)-0x1ab))
YTr.Thickness=((1+0x284)-0x284)
YTr.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
YTr.Parent=ZiCap
local _piXbP=Instance.new(((_req[7]("szVVDDDcGVsVszDYDz",(0xec),5))))
_piXbP.Name=((_req[7]("DeszsDsestbVYGYtbq",(0xad),6)))
_piXbP.BackgroundTransparency=(0xc5-0xc4)
_piXbP.AnchorPoint=Vector2.new((0.5*1.0),(0x171-0x170))
_piXbP.Size=UDim2.fromOffset(((220+0x1c8)-0x1c8),(0x30-0x20))
_piXbP.Font=Enum.Font.GothamBold
_piXbP.TextSize=(0x2a7-0x29a)
_piXbP.TextColor3=Color3.fromRGB((0x1c3-0xc4),(0x40b-0x30c),(0x7f8-0x6f9))
_piXbP.TextStrokeTransparency=(0.3*1.0)
_piXbP.TextStrokeColor3=Color3.fromRGB(((0+0x316)-0x316),((0+0x11a)-0x11a),(0x0-0x0))
_piXbP.Text=pV5d.Name
_piXbP.Visible=((not(0x0==0x0)))
_piXbP.Parent=_kno
local _LBfTW=Instance.new(((_req[7]("AecseXWtWb",(0x3a),5))))
_LBfTW.Name=((_req[7]("RszXeVRceezzzXts",(0x89),2)))
_LBfTW.BackgroundColor3=Color3.fromRGB((0x6*0x2+0x12),(0x3c-0x1e),(0x4*0x7+0x2))
_LBfTW.BackgroundTransparency=(0.3*1.0)
_LBfTW.BorderSizePixel=(0x29e-0x29e)
_LBfTW.Visible=(((0x1-0x1)==0x2))
_LBfTW.ClipsDescendants=((1<2))
_LBfTW.Parent=_kno
local RVfs9=Instance.new(((_req[7]("bAYGfGfAYf",(0x11),5))))
RVfs9.Name=((_req[7]("eccqceeVzctVtGtXXzWA",(0x23),6)))
RVfs9.BackgroundColor3=Color3.fromRGB((0x0-0x0),((255+0x311)-0x311),((0+0x295)-0x295))
RVfs9.BorderSizePixel=(0x69-0x69)
RVfs9.AnchorPoint=Vector2.new((0x81-0x81),(0x34b-0x34b))
RVfs9.Position=UDim2.fromOffset((0x359-0x359),(0x1eb-0x1eb))
RVfs9.Size=UDim2.fromOffset(((0+0x6)-0x6),(0x0-0x0))
RVfs9.Parent=_LBfTW
local cTS=Instance.new(((_req[7]("WXtVtWXfWq",(0x25),6))))
cTS.Name=((_req[7]("YDVzbRGDcttc",(0x95),3)))
cTS.BackgroundColor3=Color3.fromRGB((0x20*0x7+0x1f),((255+0x147)-0x147),(0x4d*0x2+0x65))
cTS.BackgroundTransparency=(0.35*1.0)
cTS.BorderSizePixel=(0x2e2-0x2e2)
cTS.AnchorPoint=Vector2.new((0.5+0x0),(0.5*1.0))
cTS.Size=UDim2.fromOffset((0x31e-0x31d),(0xe-0xd))
cTS.Visible=(((1+1)==0x1))
cTS.Parent=_kno
local _TFy={
Holder=_kno,
Box=ZiCap,
NameLbl=_piXbP,
HpBg=_LBfTW,
HpFill=RVfs9,
Tracer=cTS,
Highlight=nil,
HumConn=nil,
HP=((0+0xce)-0xce),
MaxHP=((0+0xe)-0xe),
LastChar=nil,
}
pV5d.CharacterAdded:Connect(function(_eLCo3)
task.wait((0.1*1.0))
if _RK6K3[pV5d]==_TFy then
_Kh2(pV5d,_TFy,_eLCo3)
_TFy.LastChar=_eLCo3
end
end)
pV5d.CharacterRemoving:Connect(function()
if _RK6K3[pV5d]==_TFy then
if _TFy.HumConn then
pcall(function()
_TFy.HumConn.Conn:Disconnect()
end)
_TFy.HumConn=nil
end
_TFy.HP=(0x6-0x6)
_TFy.MaxHP=(0x206-0x206)
_TFy.LastChar=nil
end
end)
task.spawn(function()
if pV5d.Character and _RK6K3[pV5d]==_TFy then
_Kh2(pV5d,_TFy,pV5d.Character)
_TFy.LastChar=pV5d.Character
end
end)
return _TFy
end
local function f2L(WV7)
if not WV7 or not WV7.Holder then return end
WV7.Holder.Visible=(((0x1-0x1)==0x2))
WV7.Box.Visible=((not(0x0==0x0)))
WV7.NameLbl.Visible=((0x0==0x1))
WV7.HpBg.Visible=((0x0==0x1))
WV7.Tracer.Visible=((0x0==0x1))
if WV7.Highlight then
WV7.Highlight.Enabled=(((0x1-0x1)==0x2))
end
end
local function dfA(Caa)
if Caa.Highlight then
pcall(function()
Caa.Highlight:Destroy()
end)
Caa.Highlight=nil
end
end
local function As5(ZvZ6)
if ZvZ6==RZB or _RK6K3[ZvZ6]then return end
_RK6K3[ZvZ6]=P8B(ZvZ6)
end
local function Ft2Sg(pY9)
local _ul69A=_RK6K3[pY9]
if not _ul69A then return end
dfA(_ul69A)
if _ul69A.HumConn then
pcall(function()
_ul69A.HumConn.Conn:Disconnect()
end)
end
pcall(function()
_ul69A.Holder:Destroy()
end)
_RK6K3[pY9]=nil
end
for Cjd,WwG in ipairs(NQCOn:GetPlayers())do
As5(WwG)
end
NQCOn.PlayerAdded:Connect(As5)
NQCOn.PlayerRemoving:Connect(Ft2Sg)
ZOf4.RenderStepped:Connect(function()
if not _kAR then return end
local Z0dS2=workspace.CurrentCamera
if not Z0dS2 then return end
for yJqi,K6B in pairs(_RK6K3)do
if yJqi==RZB or _W82Fq(yJqi)then
f2L(K6B)
continue
end
local _aoa=yJqi.Character
if not _aoa or not _aoa.Parent then
f2L(K6B)
continue
end
local _C8f=_aoa:FindFirstChild(((_req[7]("qtqqbGqW",(0xbe),6))))
local xcZ=_aoa:FindFirstChild(((_req[7]("stsYsDqfbAsq",(0xc7),6)) .. (_req[7]("sssfqVszqfbb",(0xc7),6)) .. (_req[7]("qbbzqqqz",(0xc7),6))))
if not _C8f or not xcZ then
f2L(K6B)
continue
end
if K6B.LastChar~=_aoa then
_Kh2(yJqi,K6B,_aoa)
K6B.LastChar=_aoa
end
local yP2JY,_xFrmq,_ihH=pcall(function()
return Z0dS2:WorldToViewportPoint(_C8f.Position+Vector3.new(((0+0xe1)-0xe1),(0.8*1.0),((0+0x66)-0x66)))
end)
local _ur3,ptb,ji0ri=pcall(function()
return Z0dS2:WorldToViewportPoint(xcZ.Position-Vector3.new((0x86-0x86),(3.0*1.0),(0x67-0x67)))
end)
if not yP2JY or not _ur3 or not _ihH or not ji0ri or _xFrmq.Z<=(0x0-0x0)or ptb.Z<=(0x0-0x0)then
f2L(K6B)
continue
end
local vBovS=math.abs(ptb.Y-_xFrmq.Y)
local sus=(_req[9])({12,1,5,1,4},{(0.6*1.0)},vBovS)
local oD5=_xFrmq.X-sus*(0.5*1.0)
local sjA=_xFrmq.Y
local jEgez=(Z0dS2.CFrame.Position-xcZ.Position).Magnitude
if not K6B.Holder or K6B.Holder.Parent==nil then
_RK6K3[yJqi]=P8B(yJqi)
K6B=_RK6K3[yJqi]
end
K6B.Holder.Visible=(((0x1+0x0)==0x1))
if _mMU9 then
K6B.Box.Visible=((not(0x1==0x0)))
K6B.Box.Position=UDim2.fromOffset(oD5,sjA)
K6B.Box.Size=UDim2.fromOffset(sus,vBovS)
else
K6B.Box.Visible=(((1+1)==0x1))
end
if CgBmh then
K6B.NameLbl.Visible=((0x0==0x0))
K6B.NameLbl.Position=UDim2.fromOffset(_xFrmq.X,sjA-((3+0x112)-0x112))
K6B.NameLbl.Text=string.format(((_req[7]("sRXVqAbWGfbDGADq",(0x9e),4))),yJqi.Name,math.floor(jEgez+(0.5*1.0)))
else
K6B.NameLbl.Visible=((2<1))
end
if _FGE then
local VZZNV=K6B.HP or(0x179-0x179)
local Qk8=K6B.MaxHP or(0xa2-0xa2)
if Qk8<=(0x25b-0x25b)then
local _m7mtL=_aoa:FindFirstChildOfClass(((_req[7]("eVeYcceVWDzVXsXG",(0x46),1))))
if _m7mtL then
VZZNV=_m7mtL.Health
Qk8=_m7mtL.MaxHealth
end
end
if Qk8<=(0x28d-0x28d)then Qk8=((100+0x14f)-0x14f)end
local YtiB4=(_req[9])({12,1,12,2,9},{},VZZNV,Qk8)
YtiB4=math.clamp(YtiB4,(0x39-0x39),(0x1a1-0x1a0))
local eavNT=(0x2*0x2+0x0)
local XHIxt=vBovS
local _u1p=(_req[9])({12,1,12,2,19,5,1,19},{((5+0x2f7)-0x2f7)},oD5,sus)
local _HhjF=sjA
K6B.HpBg.Visible=(((2-1)==0x1))
K6B.HpBg.Position=UDim2.fromOffset(_u1p,_HhjF)
K6B.HpBg.Size=UDim2.fromOffset(eavNT,XHIxt)
local _pK1H=math.floor(XHIxt*YtiB4)
if _pK1H<((1+0xd6)-0xd6)then _pK1H=(0x4-0x3)end
if _pK1H>XHIxt then _pK1H=XHIxt end
K6B.HpFill.Position=UDim2.fromOffset((0x27f-0x27f),XHIxt-_pK1H)
K6B.HpFill.Size=UDim2.fromOffset(eavNT,_pK1H)
if YtiB4>(0.5*1.0)then
K6B.HpFill.BackgroundColor3=Color3.fromRGB((0x89-0x89),(0xa*0x19+0x5),(0x37c-0x37c))
elseif YtiB4>(0.25*1.0)then
K6B.HpFill.BackgroundColor3=Color3.fromRGB((0x1fe0-0x1ee1),((255+0xb6)-0xb6),(0xa6-0xa6))
else
K6B.HpFill.BackgroundColor3=Color3.fromRGB((0x34*0x2+0x97),(0x126-0x126),(0x3d-0x3d))
end
else
K6B.HpBg.Visible=((2<1))
end
if yh3s then
local THW=Vector2.new(Z0dS2.ViewportSize.X/((2+0xec)-0xec),Z0dS2.ViewportSize.Y)
local yhw=Vector2.new(_xFrmq.X,_xFrmq.Y)
local LPN=(_req[9])({12,1,12,2,1},{},yhw,THW)
local _EAvI=LPN.Magnitude
local CjxHV=(_req[9])({12,1,12,2,5,1,4,19},{(0.5*1.0)},THW,LPN)
K6B.Tracer.Visible=(((0x1+0x0)==0x1))
K6B.Tracer.Position=UDim2.fromOffset(CjxHV.X,CjxHV.Y)
K6B.Tracer.Size=UDim2.fromOffset(math.max(_EAvI,((1+0x29c)-0x29c)),(0x199-0x198))
K6B.Tracer.Rotation=math.deg(math.atan2(LPN.Y,LPN.X))
else
K6B.Tracer.Visible=((not(0x0==0x0)))
end
local _r8YO=K6B.Highlight
if _r8YO and _r8YO.Parent~=_aoa then
dfA(K6B)
_r8YO=nil
end
if aX5aP then
if not _r8YO or not _r8YO.Parent then
_r8YO=Instance.new(((_req[7]("fXADAeRXRseteYecWs",(0x99),2))))
_r8YO.Name=((_req[7]("AqfGAcAb",(0xd6),2)) .. (_req[7]("AGfGAfAc",(0xd6),2)) .. (_req[7]("YWYAfVfb",(0xd6),2)) .. (_req[7]("bbYAfVfb",(0xd6),2)))
_r8YO.Adornee=_aoa
_r8YO.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
_r8YO.FillColor=Color3.fromRGB((0x1ef-0x1ef),(0x21*0x2+0x68),(0x11ee-0x10ef))
_r8YO.FillTransparency=(0.5*1.0)
_r8YO.OutlineColor=Color3.fromRGB((0x13ec-0x12ed),(0x23dc-0x22dd),(0x116-0x17))
_r8YO.OutlineTransparency=(0x2a5-0x2a5)
_r8YO.Enabled=((1<2))
_r8YO.Parent=_aoa
K6B.Highlight=_r8YO
else
_r8YO.Enabled=((1<2))
end
elseif _r8YO then
_r8YO.Enabled=(((0x1-0x1)==0x2))
end
end
end)
local uMdn=bhd:Tab({
Title=((_req[7]("DRbseWbWqfcR",(0xe3),6))),
Icon=((_req[7]("GsGDVb",(0xe5),5))),
})
local _wikt6=uMdn:Section({Title=((_req[7]("qWeRAbfqcVeWfRRWAWYXecAX",(0xcb),5))),Opened=((0x0==0x0))})
_wikt6:Toggle({
Title=((_req[7]("etWsfetYcGRXXbWceGVGGfcbteszWW",(0x1),2))),
Value=((2<1)),
Callback=function(dSD)
_kAR=dSD
if not dSD then
for egVeH,_Zqxxe in pairs(_RK6K3)do
dfA(_Zqxxe)
f2L(_Zqxxe)
end
end
end,
})
_wikt6:Toggle({
Title=((_req[7]("GRWfWYsDXeAqqXRRRcYfbWYc",(0x3a),1))),
Value=((2<1)),
Callback=function(dLa)
yh3s=dLa
if not dLa then
for _nfo,BCX in pairs(_RK6K3)do
BCX.Tracer.Visible=(((0x1-0x1)==0x2))
end
end
end,
})
_wikt6:Toggle({
Title=((_req[7]("ccVcGRqbzsXXtXcXebfeYYzc",(0x9e),3))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_qDZ)
_mMU9=_qDZ
if not _qDZ then
for _t6ZQ0,_a2XTF in pairs(_RK6K3)do
_a2XTF.Box.Visible=((0x0==0x1))
end
end
end,
})
_wikt6:Toggle({
Title=((_req[7]("WbVXqRXRXsYbDzscAzsWsRRf",(0x1),6))),
Value=(((1+1)==0x1)),
Callback=function(_ULV)
CgBmh=_ULV
if not _ULV then
for _n2F,_HkZ0 in pairs(_RK6K3)do
_HkZ0.NameLbl.Visible=((not(0x0==0x0)))
end
end
end,
})
_wikt6:Toggle({
Title=((_req[7]("qAcDAYRVfsYAccqbsXzsVGGX",(0x8e),1))),
Value=(((1+1)==0x1)),
Callback=function(_ETur)
_FGE=_ETur
if not _ETur then
for _xP3,QeM in pairs(_RK6K3)do
QeM.HpBg.Visible=((2<1))
end
end
end,
})
_wikt6:Toggle({
Title=((_req[7]("YzAYWVAVfeXzceWXVDzXWcDD",(0x7a),6))),
Value=(((1+1)==0x1)),
Callback=function(hPG)
aX5aP=hPG
if not hPG then
for QED3,z81pn in pairs(_RK6K3)do
dfA(z81pn)
end
end
end,
})
_wikt6:Toggle({
Title=((_req[7]("ztVDVetzzftssqWq",(0x7),1)) .. (_req[7]("VcXqVsDbbcVetGWR",(0x7),1)) .. (_req[7]("zRVDDctXWXWzsVzq",(0x7),1)) .. (_req[7]("sVXfGeVcbe",(0x7),1))),
Value=((not(0x1==0x0))),
Callback=function(Iw7)
bjoQ=Iw7
if not Iw7 then return end
for _S5b,Y7A5 in pairs(_RK6K3)do
if _W82Fq(_S5b)then
f2L(Y7A5)
end
end
end,
})
end)();
(function()
local _H3giL=game:GetService(((_req[7]("fVfARzAXetRezW",(0xa7),2))))
local aU5WQ=game:GetService(((_req[7]("GcfebWeWttRtXDDVGDYG",(0x7f),3))))
local _I3dnO=game:GetService(((_req[7]("tXzzWGWc",(0x43),5)) .. (_req[7]("XcWRzzWq",(0x43),5)) .. (_req[7]("zttzWGWc",(0x43),5)) .. (_req[7]("zzWYWXzq",(0x43),5))))
local KuCw=_H3giL.LocalPlayer
local ZuyXL=workspace.CurrentCamera
workspace:GetPropertyChangedSignal(((_req[7]("DWGsDfDYsRYtsqqGbGqcbDbYRX",(0xe2),2)))):Connect(function()
if workspace.CurrentCamera then
ZuyXL=workspace.CurrentCamera
end
end)
local _IfOKk={
Enabled=(((1+1)==0x1)),
VisCheck=((not(0x1==0x0))),
TeamCheck=(((0x1+0x0)==0x1)),
FOV=(0x15*0x7+0x3),
Distance=((500+0x26a)-0x26a),
Speed=(0x4*0x1+0x1),
Priority=((_req[7]("RceWeW",(0x5c),6))),
CircleColor=Color3.fromRGB((0x51*0x2+0x5d),(0x7*0x7+0x1),((50+0x2a4)-0x2a4)),
TargetPart=((_req[7]("zReecXRD",(0xad),3))),
}
local wDMjd=Instance.new(((_req[7]("YfYDRfffAfRtAAetcb",(0xac),2))))
wDMjd.Name=((_req[7]("zzcfXzzqWDVDtDXWDz",(0x57),2)))
wDMjd.ResetOnSpawn=(((1+1)==0x1))
wDMjd.IgnoreGuiInset=((1<2))
wDMjd.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
wDMjd.Parent=game.CoreGui
local jtcNX=Instance.new(((_req[7]("YXfVfWAfYq",(0x95),6))))
jtcNX.Name=((_req[7]("GXVsYRfWYtfRfGRbAWAG",(0xdd),1)))
jtcNX.AnchorPoint=Vector2.new((0.5+0x0),(0.5+0x0))
jtcNX.Position=UDim2.new((0.5*1.0),(0xea-0xea),(0.5*1.0),(0x0-0x0))
jtcNX.Size=UDim2.new((0x272-0x272),_IfOKk.FOV*(0x38-0x36),(0x0-0x0),_IfOKk.FOV*(0x40-0x3e))
jtcNX.BackgroundTransparency=(0x26-0x25)
jtcNX.BorderSizePixel=(0x6-0x6)
jtcNX.Visible=((not(0x0==0x0)))
jtcNX.Parent=wDMjd
local ud3w=Instance.new(((_req[7]("fsAfAbAARDzbzYzG",(0x9e),2))))
ud3w.CornerRadius=UDim.new((0.5+0x0),(0x0-0x0))
ud3w.Parent=jtcNX
local szG0w=Instance.new(((_req[7]("tWXzXRVbGVXAXfGz",(0xfc),6))))
szG0w.Thickness=(1.5*1.0)
szG0w.Color=_IfOKk.CircleColor
szG0w.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
szG0w.Parent=jtcNX
local function pW2j()
jtcNX.Size=UDim2.new((0xb7-0xb7),_IfOKk.FOV*(0x34-0x32),((0+0xda)-0xda),_IfOKk.FOV*(0x2*0x1+0x0))
szG0w.Color=_IfOKk.CircleColor
end
local function Tes(oE7Qr)
if not _IfOKk.TeamCheck then return((2<1))end
if oE7Qr==KuCw then return(((2-1)==0x1))end
if KuCw.Team==nil then return((2<1))end
if oE7Qr.Team==nil then return(((1+1)==0x1))end
return oE7Qr.TeamColor==KuCw.TeamColor
end
local function _sQQ(kP9t7)
local _A04=kP9t7:FindFirstChild(_IfOKk.TargetPart)
if not _A04 then
_A04=kP9t7:FindFirstChild(((_req[7]("tbcbVqqf",(0xf0),3)) .. (_req[7]("sbfbebeb",(0xf0),3)) .. (_req[7]("sqRbebtY",(0xf0),3)) .. (_req[7]("sqzqzbzY",(0xf0),3))))
end
if not _A04 then
_A04=kP9t7:FindFirstChild(((_req[7]("qfRXAqcq",(0x2f),1))))
end
return _A04
end
local function mOTAC(naIvi)
if not _IfOKk.VisCheck then
return((1<2))
end
local NIPZ=ZuyXL.CFrame.Position
local eyy=RaycastParams.new()
eyy.FilterType=Enum.RaycastFilterType.Exclude
eyy.FilterDescendantsInstances={KuCw.Character,ZuyXL}
local zov=workspace:Raycast(NIPZ,naIvi.Position-NIPZ,eyy)
if zov and zov.Instance then
return zov.Instance:IsDescendantOf(naIvi.Parent)
end
return((0x0==0x0))
end
local function GXoIU()
local yQ4=nil
local fXcr=math.huge
local m4Iy=Vector2.new(ZuyXL.ViewportSize.X/((2+0x42)-0x42),ZuyXL.ViewportSize.Y/(0x344-0x342))
for ZklO3,xgP0q in ipairs(_H3giL:GetPlayers())do
if xgP0q~=KuCw and not Tes(xgP0q)then
local _GxR=xgP0q.Character
if _GxR then
local _XuWL=_GxR:FindFirstChildOfClass(((_req[7]("GWGcDesDstqsbqsV",(0xcb),6))))
if _XuWL and _XuWL.Health>((0+0x96)-0x96)then
local _KGt5=_sQQ(_GxR)
if _KGt5 then
local rr7K=(_KGt5.Position-ZuyXL.CFrame.Position).Magnitude
if rr7K<=_IfOKk.Distance then
local x5Xb,_yId=ZuyXL:WorldToViewportPoint(_KGt5.Position)
local Ron=(Vector2.new(x5Xb.X,x5Xb.Y)-m4Iy).Magnitude
if _yId and Ron<=_IfOKk.FOV then
if mOTAC(_KGt5)then
local MnB
if _IfOKk.Priority==((_req[7]("WtzezA",(0x54),4)))then
MnB=Ron
elseif _IfOKk.Priority==((_req[7]("sADtVRVGVGfbYbbq",(0xba),1)))then
MnB=rr7K
else
MnB=(_req[9])({12,1,12,2,5,1,4,19},{(0.1*1.0)},Ron,rr7K)
end
if MnB<fXcr then
fXcr=MnB
yQ4=_KGt5
end
end
end
end
end
end
end
end
end
return yQ4
end
aU5WQ.RenderStepped:Connect(function()
if not _IfOKk.Enabled then
return
end
local sc6Q=GXoIU()
if not sc6Q then
return
end
local AjlJM=math.clamp(((1+0x4a)-0x4a)/_IfOKk.Speed,(0.02+0x0),(0x100-0xff))
local ezpz=CFrame.new(ZuyXL.CFrame.Position,sc6Q.Position)
ZuyXL.CFrame=ZuyXL.CFrame:Lerp(ezpz,AjlJM)
end)
local i1gv=bhd:Tab({
Title=((_req[7]("fGAWtRRVRWGY",(0x2b),3))),
Icon=((_req[7]("WGtGXVXVXzXsVtVDGA",(0x39),2))),
})
local SEbQ=i1gv:Section({Title=((_req[7]("VXWbXfDXebee",(0x47),1))),Opened=(((2-1)==0x1))})
SEbQ:Toggle({
Title=((_req[7]("YczzbGVsbsscsbfAqbzXctYX",(0x2),3))),
Value=(((1+1)==0x1)),
Callback=function(_CVKQ)
_IfOKk.Enabled=_CVKQ
jtcNX.Visible=_CVKQ
end,
})
SEbQ:Toggle({
Title=((_req[7]("AzbRsXezAVqqetcXbRcfRGft",(0x60),2))),
Value=(((2-1)==0x1)),
Callback=function(K2P)
_IfOKk.VisCheck=K2P
end,
})
SEbQ:Toggle({
Title=((_req[7]("VtWYcbVGGXzb",(0x6),2)) .. (_req[7]("ttVzcsVzDXzR",(0x6),2)) .. (_req[7]("XWecGztAzsAY",(0x6),2)) .. (_req[7]("XseRGsGRzDDe",(0x6),2)) .. (_req[7]("YRGtGGzDGX",(0x6),2))),
Value=((0x0==0x0)),
Callback=function(diYlH)
_IfOKk.TeamCheck=diYlH
end,
})
local eIk=SEbQ:Section({Title=((_req[7]("sqzWcYqRezce",(0x61),1))),Opened=((1<2))})
eIk:Slider({
Title=((_req[7]("VXDzftGesfAR",(0xf),6)) .. (_req[7]("DcGcftGbDfRz",(0xf),6)) .. (_req[7]("eVWYWAWAzszq",(0xf),6))),
Step=(0x153-0x152),
Value={Min=(0x76c-0x73a),Max=(0x28a0-0x2710),Default=(0x3f6-0x360)},
Callback=function(_LrIU)
_IfOKk.FOV=_LrIU
pW2j()
end,
})
eIk:Slider({
Title=((_req[7]("cbWGRftAWbecGYVszGVbsXWb",(0xf7),2))),
Step=(0x70-0x6f),
Value={Min=(0x12*0x5+0xa),Max=((2000+0x185)-0x185),Default=(0x1f40-0x1d4c)},
Callback=function(aSmDL)
_IfOKk.Distance=aSmDL
end,
})
eIk:Slider({
Title=((_req[7]("RfYWfXefDWsDzAGqGVGfzfztfc",(0xbf),1)) .. (_req[7]("RfbzbXebVcsRzRDeVWGfzezcfe",(0xbf),1))),
Step=(0xd5-0xd4),
Value={Min=(0x374-0x373),Max=(0xa*0x3+0x0),Default=(0x3*0x1+0x2)},
Callback=function(U4f)
_IfOKk.Speed=U4f
end,
})
eIk:Dropdown({
Title=((_req[7]("beAfeAbVefeXqecqAXffesec",(0xc1),5))),
Values={((_req[7]("zzcAcY",(0x42),4))),((_req[7]("AXXzbGAYzeqRfWRD",(0x6d),3))),((_req[7]("sXqqqAqq",(0xb1),6)))},
Value=((_req[7]("bRbbbs",(0xdf),4))),
Callback=function(_nJw)
_IfOKk.Priority=_nJw
end,
})
local _UHri=eIk:Section({Title=((_req[7]("ReRDfXeXcYAs",(0x49),2))),Opened=((1<2))})
_UHri:Dropdown({
Title=((_req[7]("tGtWXqGAXWXGGbteztVXWbtA",(0x9d),5))),
Values={((_req[7]("ebcWeDWe",(0x51),1))),((_req[7]("sXqWbzbqbVYbfYbD",(0xa9),6)) .. (_req[7]("qXqYqtsYYsYffVYz",(0xa9),6))),((_req[7]("sbzqAqDbzY",(0xb0),3)))},
Value=((_req[7]("AVeAeses",(0x38),5))),
Callback=function(Ihy)
_IfOKk.TargetPart=Ihy
end,
})
_UHri:Button({
Title=((_req[7]("WssAsGWtVcVWzGDADfzVGRsX",(0xff),5))),
Callback=function()
_IfOKk.FOV=(0x14*0x7+0xa)
_IfOKk.Distance=(0xfa0-0xdac)
_IfOKk.Speed=(0x2*0x2+0x1)
_IfOKk.Priority=((_req[7]("bGbsbs",(0xa6),6)))
_IfOKk.CircleColor=Color3.fromRGB((0x3a*0x2+0x8b),(0x2bc-0x28a),(0x18*0x2+0x2))
_IfOKk.VisCheck=(((2-1)==0x1))
_IfOKk.TeamCheck=((1<2))
_IfOKk.TargetPart=((_req[7]("DXDbsDDt",(0xdd),6)))
pW2j()
end,
})
end)();
(function()
local _AHrH=game:GetService(((_req[7]("bcYsYXAzfWAGft",(0x95),6))))
local mBI=game:GetService(((_req[7]("tAXXVtGqGRGbGzsVqVDY",(0xdf),6))))
local uU1xw=game:GetService(((_req[7]("zscVcDztcczsWfWetW",(0x5a),4))))
local LtAA=_AHrH.LocalPlayer
local v06={
Enabled=((not(0x0==0x0))),
Visibility=((not(0x1==0x0))),
TeamCheck=((not(0x1==0x0))),
MissMode=(((1+1)==0x1)),
HitChance=(0xaf0-0xa8c),
Method=((_req[7]("VsXqYReAAWbt",(0x33),3))),
Prediction=(((2-1)==0x1)),
PredictAmount=(0x265-0x264),
TargetType=((_req[7]("VbXRcYDsDGzc",(0x3),2))),
TargetPart=((_req[7]("RWbGbYAtYfqR",(0xe4),5))),
Priority=((_req[7]("fbReRzfDecAeYARfAVYbqWYY",(0x50),5))),
MaxDistance=(0x2328-0x1f40),
FOV=((75+0x1e2)-0x1e2),
}
local T91=((1000+0x49)-0x49)
local HqB=Enum.RaycastFilterType.Exclude or Enum.RaycastFilterType.Blacklist
local QGDM=table.unpack or unpack
local _aNE5F=nil
local N4s={
[((_req[7]("AcRAWRDbqfXe",(0x9f),3)))]={((_req[7]("zbDRcWGs",(0x2c),3)))},
[((_req[7]("bYRGAXqARcRW",(0xc5),5)))]={((_req[7]("XtzYWstqtztVtcXb",(0x76),4)) .. (_req[7]("tqWzWGWGXeXttDtb",(0x76),4))),((_req[7]("RXGbbzcDzAfGqRtXDYeX",(0x49),3))),((_req[7]("ebVqcqAbRY",(0x60),3)))},
[((_req[7]("VAGAsDGWttYGGVsDfz",(0x1),3)))]={((_req[7]("qGfXADAAeeRfeRzsWfXV",(0x22),1))),((_req[7]("DAVVDADtDf",(0xba),1)))},
}
local yhCML=Instance.new(((_req[7]("XfXztDXqXRXbDGXAVR",(0x8a),4))))
yhCML.Name=((_req[7]("GtGtDtGYDYbsqfbbYb",(0x9),2)))
yhCML.ResetOnSpawn=((0x0==0x1))
yhCML.IgnoreGuiInset=(((0x1+0x0)==0x1))
yhCML.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
yhCML.Parent=LtAA:WaitForChild(((_req[7]("DYDGbYsDqYsRbAbqff",(0xed),2))))
local PI6=Instance.new(((_req[7]("sDVcDGGeDf",(0xb8),4))))
PI6.Name=((_req[7]("tGzYWtXeXDXt",(0xcb),5)))
PI6.AnchorPoint=Vector2.new((0.5*1.0),(0.5*1.0))
PI6.BackgroundTransparency=((1+0x17f)-0x17f)
PI6.BorderSizePixel=(0x2e8-0x2e8)
PI6.ZIndex=((999+0x1fe)-0x1fe)
PI6.Visible=((not(0x0==0x0)))
PI6.Parent=yhCML
local EatU=Instance.new(((_req[7]("cReAcWefeecDcRcD",(0xaa),5))))
EatU.Thickness=(1.5*1.0)
EatU.Color=Color3.fromRGB(((255+0x353)-0x353),((255+0x31f)-0x31f),(0x31*0x2+0x9d))
EatU.Transparency=(0.3*1.0)
EatU.Parent=PI6
local VzVnv=Instance.new(((_req[7]("szWYYsWWRRWVqWGc",(0xf5),3))))
VzVnv.CornerRadius=UDim.new((0x1e5-0x1e4),((0+0x2ba)-0x2ba))
VzVnv.Parent=PI6
mBI.RenderStepped:Connect(function()
local sa2h=uU1xw.CurrentCamera
if not sa2h then return end
local _zIMZs=v06.Enabled and v06.FOV>((0+0x269)-0x269)
PI6.Visible=_zIMZs
if _zIMZs then
local bjQmn=v06.FOV*(0x13d-0x13b)
PI6.Size=UDim2.fromOffset(bjQmn,bjQmn)
PI6.Position=UDim2.fromOffset(
sa2h.ViewportSize.X/(0x8-0x6),
sa2h.ViewportSize.Y/(0x378-0x376)
)
end
end)
local function _DnhOa(_ycRal)
return _ycRal and _ycRal:FindFirstChildOfClass(((_req[7]("RGeXctcYcDzfWAcq",(0x47),6))))
end
local function zw7(Byy)
local xSbe3=_DnhOa(Byy)
return(_req[9])({12,1,5,1,2},{nil},xSbe3)and xSbe3.Health>(0x1ab-0x1ab)
end
local function VdByY(_Y4WhO)
if not v06.TeamCheck then return(((0x1-0x1)==0x2))end
local hHp=LtAA.Team
if not hHp then return(((0x1-0x1)==0x2))end
local taPuQ=_AHrH:GetPlayerFromCharacter(_Y4WhO)
if not taPuQ then return(((0x1-0x1)==0x2))end
return taPuQ.Team==hHp
end
local function OuZX(IIIsM)
if not IIIsM then return nil end
local JmFr=N4s[v06.TargetPart]or{((_req[7]("WVcAzGzs",(0x58),4)))}
for _Gvi,mAU in ipairs(JmFr)do
local Wlee=IIIsM:FindFirstChild(mAU)
if Wlee then return Wlee end
end
return IIIsM:FindFirstChild(((_req[7]("RWctAsWqRRVeXtfD",(0xcd),3)) .. (_req[7]("RzVXtscfqADebXWs",(0xcd),3))))or IIIsM.PrimaryPart
end
local function _W7YD()
local _A54={}
local function rxn(_jv5)
if not _jv5 or not _jv5.Parent then return end
if not zw7(_jv5)then return end
if VdByY(_jv5)then return end
local _RDgk=OuZX(_jv5)
if not _RDgk then return end
_A54[#_A54+((1+0x72)-0x72)]={
char=_jv5,
part=_RDgk,
root=_jv5:FindFirstChild(((_req[7]("qtbzbcYsYXfqAbYG",(0x9a),6)) .. (_req[7]("btbbbWqbfDfYAXYc",(0x9a),6))))or _jv5.PrimaryPart,
}
end
for _rrSi,auX in ipairs(_AHrH:GetPlayers())do
if auX~=LtAA then rxn(auX.Character)end
end
if v06.TargetType==((_req[7]("RGAbqDcXcWbf",(0x77),2)))then
for U6IC,nuP in ipairs(uU1xw:GetChildren())do
if nuP:IsA(((_req[7]("cXzWzbzGte",(0x7d),2))))and nuP~=LtAA.Character then
if nuP:FindFirstChildOfClass(((_req[7]("fXbfqAfGYbRGAVAV",(0xf7),1))))
and not _AHrH:GetPlayerFromCharacter(nuP)then
rxn(nuP)
end
end
end
end
return _A54
end
local K4ZY=RaycastParams.new()
K4ZY.FilterType=HqB
K4ZY.IgnoreWater=((0x0==0x0))
local uEDAm=nil
local function Xpno(AKt)
if not v06.Visibility then return((not(0x1==0x0)))end
local F1S=uU1xw.CurrentCamera
if not F1S then return(((0x1-0x1)==0x2))end
local wc8s=AKt.Parent
if not wc8s then return(((1+1)==0x1))end
if LtAA.Character~=uEDAm then
uEDAm=LtAA.Character
K4ZY.FilterDescendantsInstances=uEDAm and{uEDAm}or{}
end
local _KqO=uU1xw:Raycast(F1S.CFrame.Position,
AKt.Position-F1S.CFrame.Position,
K4ZY)
return(_req[9])({12,1,5,1,11},{nil},_KqO)or _KqO.Instance:IsDescendantOf(wc8s)
end
local function Jq4()
_aNE5F=nil
if not v06.Enabled then return end
local Utt=uU1xw.CurrentCamera
if not Utt then return end
if v06.MissMode and math.random((0x2a9-0x2a8),(0x23*0x2+0x1e))>v06.HitChance then
return
end
local JZkrN=Utt.CFrame.Position
local _j1pf=Vector2.new(Utt.ViewportSize.X/(0x352-0x350),Utt.ViewportSize.Y/(0x32d-0x32b))
local SRY3={}
for LTIN,_mM2V in ipairs(_W7YD())do
local g2x=_mM2V.part
if g2x and g2x.Parent then
local FTrC=g2x.Position
local x8X=(FTrC-JZkrN).Magnitude
if x8X<=v06.MaxDistance then
local g0C,ISkV7=Utt:WorldToViewportPoint(FTrC)
if ISkV7 then
local _pTZI=(Vector2.new(g0C.X,g0C.Y)-_j1pf).Magnitude
if _pTZI<=v06.FOV then
SRY3[#SRY3+(0x32d-0x32c)]={
t=_mM2V,
score=(v06.Priority==((_req[7]("tWcYRqVsXtecGbtVzGDfsWWY",(0xf9),2))))and _pTZI or x8X,
}
end
end
end
end
end
if#SRY3==(0xfb-0xfb)then return end
table.sort(SRY3,function(QMg,MLW)return QMg.score<MLW.score end)
local _gKde=math.min(#SRY3,(0x24-0x21))
for _jc29M=(0x89-0x88),_gKde do
local _llr=SRY3[_jc29M]
local _quK4r=_llr.t.part
if _quK4r and _quK4r.Parent and Xpno(_quK4r)then
local _ydu=_quK4r.Position
if v06.Prediction then
local HxQ2=_quK4r.AssemblyLinearVelocity
if HxQ2 then
local _lkE=(_ydu-JZkrN).Magnitude/T91
_ydu=_ydu+HxQ2*_lkE*v06.PredictAmount
end
end
_aNE5F={char=_llr.t.char,part=_quK4r,aim=_ydu}
return
end
end
end
local ca6=(0x364-0x364)
mBI.RenderStepped:Connect(function(CrVv2)
ca6=ca6+(CrVv2 or((0+0x148)-0x148))
if ca6<(0.05*1.0)then return end
ca6=(0x1b4-0x1b4)
pcall(Jq4)
end)
local function ORPQ(_dYjwt)
if v06.Method==((_req[7]("AcRsAeRbcqebeX",(0x66),6)))then
return(_req[9])({12,1,5,1,11},{((_req[7]("AqcDeRcteccqcA",(0x31),5)))},_dYjwt)
elseif v06.Method==((_req[7]("VeXcXbGeVqsDsRsGDRqYbRYWqs",(0xb6),6)))then
return(_req[9])({12,1,5,1,11},{((_req[7]("qzqbztVbAXcqDzRbGtbbqWsbWX",(0x88),3)))},_dYjwt)
or _dYjwt==((_req[7]("AXRfcXeDeXecWb",(0x99),2)) .. (_req[7]("ReAXetcqeXzbef",(0x99),2)) .. (_req[7]("ADAeRAzWebeVcD",(0x99),2)) .. (_req[7]("AqRzeWzGcXeR",(0x99),2)))
or _dYjwt==((_req[7]("RXzWzqzzcqWGtqtAWt",(0x2b),6)) .. (_req[7]("RfcGzYzqcctYWfWGXY",(0x2b),6)) .. (_req[7]("zWzbzqWVWDtetAXV",(0x2b),6)))
else
return(_req[9])({12,1,5,1,11},{((_req[7]("bGRfRVAXctcGzR",(0x2b),1)))},_dYjwt)
or _dYjwt==((_req[7]("sDDsDWqDszbeYGbRbGftAGAbYc",(0x8e),6)))
or _dYjwt==((_req[7]("WVtAWcWAtqGt",(0x60),2)) .. (_req[7]("WVtYWGXfWRtD",(0x60),2)) .. (_req[7]("tAWVzctWXYWc",(0x60),2)) .. (_req[7]("tbWsWWWftXXW",(0x60),2)) .. (_req[7]("WDWetc",(0x60),2)))
or _dYjwt==((_req[7]("RXYWAGqVRsVV",(0xdf),3)) .. (_req[7]("RXqWDGbDzDzs",(0xdf),3)) .. (_req[7]("fzttAVcVXVfs",(0xdf),3)) .. (_req[7]("GXDtRGtGRsYD",(0xdf),3)) .. (_req[7]("zDWs",(0xdf),3)))
end
end
local Joe
Joe=hookmetamethod(game,((_req[7]("sGsAqebXbqbsYYYVfYAW",(0xd8),2))),function(self,...)
local jWV=getnamecallmethod()
if _aNE5F and ORPQ(jWV)then
local _ViPZN={...}
if jWV==((_req[7]("DesDqcbVqGYVfY",(0xec),2)))then
local CjbGq,a4Q=_ViPZN[(0x24a-0x249)],_ViPZN[(0x2*0x1+0x0)]
if typeof(CjbGq)==((_req[7]("GWWbtXtGXRVtGq",(0x4a),2)))and typeof(a4Q)==((_req[7]("DqGeDGGbDXDGYb",(0xba),4)))then
local Cz3G7=_aNE5F.aim-CjbGq
if Cz3G7.Magnitude>(0.001*1.0)then
_ViPZN[(0x29d-0x29b)]=Cz3G7.Unit*a4Q.Magnitude
return Joe(self,QGDM(_ViPZN))
end
end
else
local _Qmr=_ViPZN[((1+0x74)-0x74)]
if typeof(_Qmr)==((_req[7]("DXVGDe",(0xc1),1)))then
local HUXp=_aNE5F.aim-_Qmr.Origin
if HUXp.Magnitude>(0.001*1.0)then
_ViPZN[(0x120-0x11f)]=Ray.new(_Qmr.Origin,HUXp.Unit*_Qmr.Direction.Magnitude)
return Joe(self,QGDM(_ViPZN))
end
end
end
end
return Joe(self,...)
end)
local _SZI=bhd:Tab({Title=((_req[7]("WeGczRDfbfse",(0xdf),3))),Icon=((_req[7]("RfRWRbRYRceccfcqcV",(0x3a),4)))})
local dHwNk=_SZI:Section({Title=((_req[7]("ADffbbWVGzGcXRDDzGVbWAXY",(0xcf),1))),Opened=((0x0==0x0))})
dHwNk:Toggle({
Title=((_req[7]("fqAfsXAXVRXYfffsfGDtDADA",(0xcd),3))),
Desc=((_req[7]("qtRscWRqqAYXcXqAVc",(0x8e),1))),
Value=v06.Enabled,
Callback=function(CUVq)
v06.Enabled=CUVq
if not CUVq then _aNE5F=nil end
end,
})
dHwNk:Toggle({
Title=((_req[7]("bbcDRbbfRseAqAesAXqscRRffeAYcs",(0xc0),5))),
Desc=((_req[7]("VctqzeVDzzWcsRWtWVDs",(0xa9),5)) .. (_req[7]("zRtWVRtDWzseWeWzsszz",(0xa9),5)) .. (_req[7]("zGVczXtzsbzzXDsXXtzq",(0xa9),5))),
Value=v06.Visibility,
Callback=function(xEY)
v06.Visibility=xEY
end,
})
dHwNk:Toggle({
Title=((_req[7]("becVctfWzAWGAzttzfAetXWW",(0x83),4))),
Desc=((_req[7]("fsRAzWtcVsDbDsAeDWAcqVVb",(0xf8),3)) .. (_req[7]("YDReRWqcXDDbXVGAVWfRssqb",(0xf8),3)) .. (_req[7]("XVfRWWRRRsVbDsqeDWAcAVVb",(0xf8),3))),
Value=v06.TeamCheck,
Callback=function(f6g)
v06.TeamCheck=f6g
end,
})
dHwNk:Toggle({
Title=((_req[7]("tbseXYVeWtWRDsRAADfccWAc",(0x23),1))),
Desc=((_req[7]("GcGWXGzseVVcVqXAebRWWXzX",(0x92),3)) .. (_req[7]("WetWtGtGYVDcXqeARbfWstcX",(0x92),3))),
Value=v06.MissMode,
Callback=function(uUo)
v06.MissMode=uUo
end,
})
dHwNk:Slider({
Title=((_req[7]("WAsGVetAGRDRXqbDYtzezfWXWV",(0xfd),4))),
Desc=((_req[7]("fWezWtAzttWRAcWt",(0x93),4)) .. (_req[7]("cDfseGWsAVWAWDRV",(0x93),4)) .. (_req[7]("ztWVffzccGAbWfXD",(0x93),4)) .. (_req[7]("ftzfeVAtcXzXAcWV",(0x93),4)) .. (_req[7]("WGfGWXWc",(0x93),4))),
Step=((1+0x381)-0x381),
Value={Min=((0+0x16e)-0x16e),Max=((100+0x218)-0x218),Default=v06.HitChance},
Callback=function(_GTPHd)
v06.HitChance=_GTPHd
end,
})
dHwNk:Dropdown({
Title=((_req[7]("YfRteqYGezfYRRbzfbRDbcbz",(0x58),5))),
Desc=((_req[7]("sWzsRGqYAAeXDq",(0x5c),1)) .. (_req[7]("fbYbbYeDetfXRV",(0x5c),1)) .. (_req[7]("WcDDAzesqsAGeX",(0x5c),1)) .. (_req[7]("fDAstAtAqRebAW",(0x5c),1))),
Values={((_req[7]("efsAbbXWeXRX",(0x42),3))),((_req[7]("WGVXsetWscDbXtDeDf",(0xf5),4)))},
Value=v06.TargetType,
Callback=function(_yZg)
v06.TargetType=_yZg
end,
})
dHwNk:Dropdown({
Title=((_req[7]("DzfWYXszffRbsAesAsbzfAcW",(0x43),4))),
Desc=((_req[7]("qXAbAeRqfsYGcW",(0x8e),1)) .. (_req[7]("ceRXYcfqqsAsYf",(0x8e),1)) .. (_req[7]("csfeAbbGRVbebf",(0x8e),1))),
Values={((_req[7]("eRRWVzWVzRGs",(0x85),6))),((_req[7]("AYYcYsWeGsGX",(0xd0),1))),((_req[7]("GqcAVtebDesGzqbeAV",(0x75),3)))},
Value=v06.TargetPart,
Callback=function(NpE)
v06.TargetPart=NpE
end,
})
dHwNk:Dropdown({
Title=((_req[7]("fzeRRDYeARARYVbsbRRAqYfA",(0xd4),5))),
Desc=((_req[7]("YYRebRzqGRVWGs",(0xa3),1)) .. (_req[7]("DcYsfXYRcRqtbz",(0xa3),1)) .. (_req[7]("YDAtfAAcqzYzes",(0xa3),1)) .. (_req[7]("ecAGRtftbceDYD",(0xa3),1)) .. (_req[7]("AfYsfRfW",(0xa3),1))),
Values={((_req[7]("qYeRcXbbAVzGYscDWsfVetWG",(0x6b),4))),((_req[7]("fXcbRARXqWYWefbAsXzeDDGR",(0x97),1)))},
Value=v06.Priority,
Callback=function(_jhkX)
v06.Priority=_jhkX
end,
})
dHwNk:Dropdown({
Title=((_req[7]("GYbzAtbcqGRefeAbcfYARtWX",(0xc9),6))),
Desc=((_req[7]("qGfbAfRXGf",(0xca),3)) .. (_req[7]("sXbcYYXGbc",(0xca),3)) .. (_req[7]("bDfeAcbzbe",(0xca),3)) .. (_req[7]("cqGzGf",(0xca),3))),
Values={((_req[7]("DscYRVbzcGRf",(0x3d),5))),((_req[7]("zDXzXstqtbXDXD",(0xd4),5))),((_req[7]("bffYRzffeWAXAAeVcAeceAcqtt",(0x90),2)))},
Value=v06.Method,
Callback=function(_ZhD8)
v06.Method=_ZhD8
end,
})
dHwNk:Slider({
Title=((_req[7]("AVbWsWRXRsqDGttXXWVW",(0x71),2))),
Desc=((_req[7]("DVAsARsXbeRcqtRzebbWRsRbYzRY",(0x45),4)) .. (_req[7]("fYGcbsRzsqRcRqqGfRRDqAAVcA",(0x45),4))),
Step=(0x1f3-0x1f2),
Value={Min=(0x34f-0x345),Max=(0x1b58-0x1964),Default=v06.FOV},
Callback=function(Jhm)
v06.FOV=Jhm
end,
})
dHwNk:Slider({
Title=((_req[7]("GAtfXVGVzYzAVzWtXcsqXYtt",(0x21),5))),
Desc=((_req[7]("ADbRYRARbR",(0xe7),5)) .. (_req[7]("YbAXqsqzAY",(0xe7),5)) .. (_req[7]("bbfDAcqXbb",(0xe7),5)) .. (_req[7]("AYbXYGAAfD",(0xe7),5)) .. (_req[7]("YcAeqDfc",(0xe7),5))),
Step=(0x5*0x2+0x0),
Value={Min=(0x4*0xc+0x2),Max=((5000+0x233)-0x233),Default=v06.MaxDistance},
Callback=function(_ZnQt8)
v06.MaxDistance=_ZnQt8
end,
})
dHwNk:Toggle({
Title=((_req[7]("zbGGsqWAseDs",(0xee),4))),
Desc=((_req[7]("RGqDYzeYstGAztVXDGGqWWtXsezY",(0xbf),1)) .. (_req[7]("YAAXYXYYWbsRsGXRVtXXGqtXWq",(0xbf),1))),
Value=v06.Prediction,
Callback=function(YOI)
v06.Prediction=YOI
end,
})
dHwNk:Slider({
Title=((_req[7]("sXsVRcYXbzcDbeAGWG",(0xcb),6))),
Desc=((_req[7]("VVWctAVDzV",(0xa8),5)) .. (_req[7]("zfVctbXXVG",(0xa8),5)) .. (_req[7]("tGtVVctVtc",(0xa8),5)) .. (_req[7]("VVWctAVDzV",(0xa8),5)) .. (_req[7]("XD",(0xa8),5))),
Step=(0.1*1.0),
Value={Min=(0.1+0x0),Max=(0x1bd-0x1ba),Default=v06.PredictAmount},
Callback=function(Wozcw)
v06.PredictAmount=Wozcw
end,
})
end)();
local V3tn=bhd:Tab({
Title=((_req[7]("tXXbWfVWWRttbYAcRqfeeDYR",(0x27),1))),
Icon=((_req[7]("bsYAfWfefWADADRYRD",(0xb6),2))),
})
if(((695*2523+4)%26)==0xe)then end
local t3mf=V3tn:Section({Title=((_req[7]("bYfteGAGfezWfXRYWAcqzGXD",(0xa8),6))),Opened=((1<2))})
t3mf:Toggle({
Title=((_req[7]("WtDYVYXDVAWWVftztbDRRscY",(0xf8),1))),
Value=_kKVje,
Callback=function(RwF)
_kKVje=RwF and((not(0x1==0x0)))or((2<1))
_Pfjk(((_req[7]("ezAXeRAbWWWXzsXVteGY",(0x3f),1))),_kKVje)
end,
})
if(((74*1713+5)%46)==0xd)then end
t3mf:Slider({
Title=((_req[7]("cbYefcWcVGVAXbVXtbVAtDtb",(0xd4),1))),
Step=(0x77-0x76),
Value={Min=(0x2b1-0x2b0),Max=(0x2cd-0x2c3),Default=((2+0x2fe)-0x2fe)},
Callback=function(_g9mSa)
_Pfjk(((_req[7]("tYXzXsXXGsXRGXDA",(0x39),2))),_g9mSa)
end,
})
t3mf:Button({
Title=((_req[7]("XsRAfAXGcWeRsDVtzY",(0x9b),3)) .. (_req[7]("zGcRbADVXXeRXsXXeY",(0x9b),3))),
Callback=function()
_Pfjk(((_req[7]("zcWfWctDWWVbVWVeGeXe",(0xfc),6))))
end,
})
if(((1891*3531+5)%94)==0x1b)then end
t3mf:Button({
Title=((_req[7]("DDYGfWYVzVYWqVVstWesqGDW",(0xe0),3)) .. (_req[7]("GGqDYWRsYDYWDszstWDDeVVW",(0xe0),3))),
Callback=function()
if not _kKVje then
return
end
_Pfjk(((_req[7]("AAARfGRGeReXcszszfzstWzA",(0x3f),6))))
end,
})
if(((189*1064+3)%41)==0x6)then end
local _MzLj={
TargetName=nil,
TeamCheck=((0x0==0x1)),
MarkerColor=Color3.fromRGB(((0+0x15d)-0x15d),(0x361-0x262),(0x28*0x2+0x14)),
ViewMode=((_req[7]("RtWAGcGVRRbAeGDXWRsVeXeY",(0x6b),3))),
ViewEnabled=(((0x1-0x1)==0x2)),
SavedView=nil,
UnlockZoom=(((0x1-0x1)==0x2)),
SavedZoom=nil,
AimMode=((_req[7]("ccADWYeXqfcsAqfAAzbRXVcRVWXfRD",(0x57),3))),
AimEnabled=(((1+1)==0x1)),
AimContinuous=(((0x1-0x1)==0x2)),
AimRange=(0x11*0x2+0x10),
SelfMode=((_req[7]("YWeGcfRYfVbeRWbcbqARfVYGAYYzqR",(0x5b),5))),
SelfEnabled=(((1+1)==0x1)),
SelfContinuous=((2<1)),
SelfRange=(0x22*0x1+0x10),
}
if _req[6](_req[10][3])~=1254512699 then error(0xc4bd) end
local uqhH=((_req[7]("qDWstDGRtfWWsfAVAG",(0x52),6)))
if(((3500*2069+6)%31)>=0x1f)then end
local function qMTuH(bQUb)
if(((1885*618+4)%13)>=0xd)then end
if bQUb==JrA3e then
return bQUb.Name..uqhH
end
return bQUb.Name
end
local function _Kql6B(aEbxU)
if _req[6](_req[10][4])~=1141213565 then error(0xd258) end
if type(aEbxU)~=((_req[7]("WXWXWcWRtttY",(0x5b),2)))then
return nil
end
return(aEbxU:gsub(((_req[7]("cWcczVbbYqRcYRbXcRVDVAGYYADs",(0xb5),6))),""))
end
local function _TUg()
if _req[6](_req[10][5])~=3808698257 then error(0x3029) end
local IraB={}
if(((3265*2045+1)%72)==0xc)then end
for R0IA,ChRKi in ipairs(FepC4:GetPlayers())do
table.insert(IraB,qMTuH(ChRKi))
end
table.sort(IraB,function(nd4l,_aWrN4)
return string.lower(nd4l)<string.lower(_aWrN4)
end)
if _req[6](_req[10][1])~=3260828273 then error(0xb95c) end
return IraB
end
local function _bIT5(_fx3)
if not _fx3 then
return nil
end
if(((3467*3888+1)%88)==0x38)then end
for _tW1,BJSyU in ipairs(FepC4:GetPlayers())do
if BJSyU.Name==_fx3 then
return BJSyU
end
end
return nil
end
if _req[6](_req[10][2])~=2002513660 then error(0xfdc1) end
local function RC6(q30OS)
local Kx0kD=JrA3e.Team
if(((4017*4049+6)%56)==0x12)then end
return(_req[9])({12,1,5,1,2},{nil},Kx0kD)and q30OS~=JrA3e and q30OS.Team==Kx0kD
end
local function gow(_ACT)
local s4bx=_ACT and _ACT.Character
if not s4bx then
return nil
end
local _IpEX=s4bx:FindFirstChildOfClass(((_req[7]("cDzVWXWfWstAXRWb",(0x26),6))))
if _req[6](_req[10][3])~=1254512699 then error(0xea22) end
if not _IpEX or _IpEX.Health<=((0+0xe5)-0xe5)then
return nil
end
if(((3982*2054+3)%68)>=0x44)then end
local KIqU=s4bx:FindFirstChild(((_req[7]("scsYsbYR",(0x3),2)) .. (_req[7]("sAsescqs",(0x3),2)) .. (_req[7]("DAsqscYX",(0x3),2)) .. (_req[7]("DAsGqRYG",(0x3),2))))
if not KIqU then
KIqU=_IpEX.RootPart
end
return KIqU
end
local function _ZrUhe(_T42,x8QNf)
local _IOs2=gow(JrA3e)
local Jmz8f=workspace.CurrentCamera
if(((2570*3303+1)%48)==0x11)then end
if not _IOs2 or not Jmz8f then
return nil
end
local AUoB=_IOs2.Position
local _kHAOC=Jmz8f.CFrame.Position
if _req[6](_req[10][4])~=1141213565 then error(0x842c) end
local UXPjX=Jmz8f.CFrame.LookVector
if(((3968*2133+1)%16)>=0x10)then end
local _UYAg5=nil
if _req[6](_req[10][5])~=3808698257 then error(0xd54c) end
local knNYg=nil
for ezy,sM0t in ipairs(FepC4:GetPlayers())do
if sM0t~=JrA3e and not(_MzLj.TeamCheck and RC6(sM0t))then
local DxC1=gow(sM0t)
if DxC1 then
local _gBP1u=(DxC1.Position-AUoB).Magnitude
if _gBP1u<=x8QNf then
local imvhb
if _T42==((_req[7]("YceXcbRYfffcRXqAfXAffDYsAAbeqc",(0xda),5)))then
local caKL=DxC1.Position-_kHAOC
if(((1656*2642+4)%87)>=0x57)then end
imvhb=caKL.Magnitude>(0.001+0x0)and UXPjX:Dot(caKL.Unit)or-(0x2*0x1+0x0)
elseif _T42==((_req[7]("WDVtDAtRXXWbVDXqXcbYcXetfRcsYY",(0x1),1)))then
imvhb=(_req[9])({12,1,16},{},_gBP1u)
else
imvhb=_gBP1u
end
if not knNYg or imvhb>knNYg then
knNYg=imvhb
if _req[6](_req[10][1])~=3260828273 then error(0x2c15) end
_UYAg5=sM0t
end
end
end
end
end
if _req[6](_req[10][2])~=2002513660 then error(0x2520) end
return _UYAg5
end
local function kCFBP(_y9AB,UPQN,EAHB)
if _y9AB then
local qMPCU=_bIT5(_MzLj.TargetName)
if _req[6](_req[10][3])~=1254512699 then error(0xc3e8) end
if not qMPCU or qMPCU==JrA3e then
return nil
end
if _MzLj.TeamCheck and RC6(qMPCU)then
return nil
end
if(((620*1956+5)%84)>=0x54)then end
if gow(qMPCU)then
return qMPCU
end
return nil
end
return _ZrUhe(UPQN,EAHB)
end
local viorM=nil
if(((3361*406+5)%25)>=0x19)then end
local _NGK=nil
local kQ1d=nil
if _req[6](_req[10][4])~=1141213565 then error(0x7eba) end
local sXV=nil
if _req[6](_req[10][5])~=3808698257 then error(0x1692) end
local _kjQ9L=nil
local _zk8H=nil
if _req[6](_req[10][1])~=3260828273 then error(0xbe4b) end
local _pie=(0x0-0x0)
local function oW5()
if _req[6](_req[10][2])~=2002513660 then error(0xaab1) end
if viorM then
viorM:Destroy()
end
viorM=nil
if(((2724*301+3)%23)==0xb)then end
_NGK=nil
kQ1d=nil
if(((2437*3475+3)%40)>=0x28)then end
sXV=nil
if _req[6](_req[10][3])~=1254512699 then error(0x4d2e) end
_kjQ9L=nil
_zk8H=nil
if _req[6](_req[10][4])~=1141213565 then error(0x8877) end
_pie=(0x275-0x275)
end
if(((1412*975+6)%59)>=0x3b)then end
local function gi2Ox(JQDIj)
if(((3202*1484+5)%69)>=0x45)then end
if _kjQ9L then
_kjQ9L.Color=JQDIj
end
if _zk8H then
_zk8H.Color=JQDIj
end
if kQ1d then
kQ1d.BackgroundColor3=JQDIj
end
end
local function wU47L()
local _F1h=JrA3e:FindFirstChildOfClass(((_req[7]("cWRYeYRsczeqWqeczz",(0x3d),4))))
if not _F1h then
return nil
end
local _dnn1J=Instance.new(((_req[7]("sAGYGADWszDqsfDcqtYVsfqA",(0xba),4))))
if _req[6](_req[10][5])~=3808698257 then error(0x1a39) end
_dnn1J.Name=((_req[7]("RtcqtWYGeeqVVActtfcX",(0x9),3)) .. (_req[7]("qtcqzWesRczDDRRtWfXt",(0x9),3)))
_dnn1J.Size=UDim2.fromOffset((0x13d-0xe3),((90+0x234)-0x234))
if(((2077*1129+3)%66)==0x2b)then end
_dnn1J.AlwaysOnTop=(((0x1+0x0)==0x1))
if(((1138*2329+6)%90)==0x17)then end
_dnn1J.LightInfluence=(0x175-0x175)
_dnn1J.MaxDistance=(0x16*0x2d+0xa)
_dnn1J.StudsOffset=Vector3.new((0x0-0x0),(1.5*1.0),(0x245-0x245))
_dnn1J.ClipsDescendants=((0x0==0x1))
local eUmBu=Instance.new(((_req[7]("tDtcXfXYXW",(0x4e),5))))
if _req[6](_req[10][1])~=3260828273 then error(0x99eb) end
eUmBu.Name=((_req[7]("befVYAAbAefb",(0x91),6)))
if(((1020*1956+4)%73)>=0x49)then end
eUmBu.AnchorPoint=Vector2.new((0.5+0x0),(0.5*1.0))
eUmBu.Position=UDim2.fromScale((0.5*1.0),(0.5*1.0))
eUmBu.Size=UDim2.fromScale((0.6+0x0),(0.6*1.0))
if(((547*4068+2)%57)==0x4)then end
eUmBu.BackgroundColor3=_MzLj.MarkerColor
eUmBu.BackgroundTransparency=(0.85*1.0)
eUmBu.Rotation=(0x654-0x627)
if(((2640*3858+5)%36)==0x17)then end
eUmBu.Parent=_dnn1J
local _ZZNy6=Instance.new(((_req[7]("zeWRtYXDVWtbtqXR",(0xf),6))))
_ZZNy6.Thickness=((3+0x46)-0x46)
_ZZNy6.Color=_MzLj.MarkerColor
_ZZNy6.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
_ZZNy6.Parent=eUmBu
if(((3818*1652+6)%51)>=0x33)then end
local _QACF=Instance.new(((_req[7]("YzbWqWfzfc",(0xb),5))))
if(((3621*2687+2)%26)==0x5)then end
_QACF.Name=((_req[7]("RbeXeVetcDRtzczeWbzsWs",(0xb6),5)))
_QACF.AnchorPoint=Vector2.new((0.5*1.0),(0.5+0x0))
_QACF.Position=UDim2.fromScale((0.5*1.0),(0.5*1.0))
_QACF.Size=UDim2.fromScale((0.32+0x0),(0.32*1.0))
_QACF.BackgroundTransparency=(0xb6-0xb5)
_QACF.Rotation=((45+0x35f)-0x35f)
_QACF.Parent=_dnn1J
local keA=Instance.new(((_req[7]("XDVsVttDtRXGXeVb",(0x87),4))))
keA.Thickness=(0x10a-0x108)
if(((3093*3308+3)%32)==0xc)then end
keA.Color=_MzLj.MarkerColor
if _req[6](_req[10][2])~=2002513660 then error(0xaeb6) end
keA.Transparency=(0.25*1.0)
keA.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
keA.Parent=_QACF
_dnn1J.Parent=_F1h
if(((3676*3995+5)%35)==0x10)then end
viorM=_dnn1J
if(((832*3710+5)%78)>=0x4e)then end
kQ1d=eUmBu
sXV=_QACF
_kjQ9L=_ZZNy6
_zk8H=keA
_pie=(0x150-0x150)
return _dnn1J
end
if _req[6](_req[10][3])~=1254512699 then error(0x2847) end
local function UdmYm(_GnjH)
if not _GnjH then
oW5()
if _req[6](_req[10][4])~=1141213565 then error(0xf0c6) end
return
end
if viorM and not viorM.Parent then
oW5()
end
if(((2036*2309+1)%12)>=0xc)then end
local bD6F0=gow(_GnjH)
if(((1995*3005+6)%57)==0x35)then end
if not bD6F0 then
oW5()
return
end
if not viorM then
wU47L()
end
if(((60*508+2)%82)==0x44)then end
if viorM then
viorM.Adornee=bD6F0
_NGK=_GnjH
end
end
if _req[6](_req[10][5])~=3808698257 then error(0x2dfe) end
local FFFOi={
[((_req[7]("AcqbqecfYVbzcefVbDeGYRbG",(0xea),5)))]={mode=Enum.CameraMode.Classic,min=(0x130-0x128),max=(12.5+0x0),text=((_req[7]("GbWRzqsXXtcVbqAVRzYWbffR",(0x34),1)))},
[((_req[7]("YWfczbfzRYtVAGzDXfzAWGGb",(0x85),6)))]={mode=Enum.CameraMode.LockFirstPerson,min=(0.5+0x0),max=(0.5*1.0),text=((_req[7]("zGsXszXRDeGXXqDYVAtcDXGX",(0xd),5)))},
[((_req[7]("tXtbXWVDXqWXbVAqeVfRecYb",(0x28),1)))]={mode=Enum.CameraMode.Classic,min=(12.5+0x0),max=(12.5+0x0),text=((_req[7]("WGVcfYqcebWWWtXX",(0x52),3)) .. (_req[7]("eWVbRqbfbesXRGAG",(0x52),3)) .. (_req[7]("AVsqVRReRRssqtRD",(0x52),3)) .. (_req[7]("qfYeVbYzfWcX",(0x52),3)))},
}
local function Tc5y()
if(((3194*795+3)%57)>=0x39)then end
if not _MzLj.UnlockZoom then
return
end
if(((1713*89+1)%35)==0xc)then end
pcall(function()
JrA3e.CameraMinZoomDistance=(0.5+0x0)
JrA3e.CameraMaxZoomDistance=(0x15e0-0x1450)
end)
end
if _req[6](_req[10][1])~=3260828273 then error(0x79cd) end
local function KN5T()
if not _MzLj.ViewEnabled then
return
end
if(((200*1513+5)%55)>=0x37)then end
local NxqY=FFFOi[_MzLj.ViewMode]or FFFOi[((_req[7]("teAfRGDRRGRsbftDWbAfDWtf",(0xaa),3)))]
local Ptfg=NxqY.min
if _req[6](_req[10][2])~=2002513660 then error(0xe41b) end
local rVOj=NxqY.max
if _req[6](_req[10][3])~=1254512699 then error(0x1273) end
if _MzLj.UnlockZoom and _MzLj.ViewMode==((_req[7]("fYcAecRtbWbGesYGsXzzsAGA",(0x95),1)))then
Ptfg=(0.5+0x0)
rVOj=(0x63*0x2+0xca)
end
pcall(function()
JrA3e.CameraMaxZoomDistance=rVOj
JrA3e.CameraMinZoomDistance=Ptfg
JrA3e.CameraMode=NxqY.mode
local Rsa=workspace.CurrentCamera
if Rsa then
Rsa.CameraType=Enum.CameraType.Custom
end
end)
end
local function _iCXW(b1NN)
if b1NN then
if not _MzLj.SavedView then
_MzLj.SavedView={
mode=JrA3e.CameraMode,
min=JrA3e.CameraMinZoomDistance,
max=JrA3e.CameraMaxZoomDistance,
}
end
_MzLj.ViewEnabled=(((2-1)==0x1))
KN5T()
else
if(((1101*2260+3)%27)==0x5)then end
_MzLj.ViewEnabled=(((1+1)==0x1))
if _MzLj.UnlockZoom then
Tc5y()
elseif _MzLj.SavedView then
pcall(function()
JrA3e.CameraMode=_MzLj.SavedView.mode
JrA3e.CameraMaxZoomDistance=_MzLj.SavedView.max
JrA3e.CameraMinZoomDistance=_MzLj.SavedView.min
end)
if _req[6](_req[10][4])~=1141213565 then error(0xe243) end
_MzLj.SavedView=nil
end
end
end
if _req[6](_req[10][5])~=3808698257 then error(0x919e) end
local function _u5f00(eHl)
_MzLj.UnlockZoom=eHl
if(((1348*3772+4)%18)==0xc)then end
if eHl then
if not _MzLj.SavedZoom then
_MzLj.SavedZoom={
min=JrA3e.CameraMinZoomDistance,
max=JrA3e.CameraMaxZoomDistance,
}
end
if(((1613*946+3)%41)>=0x29)then end
if _MzLj.ViewEnabled then
KN5T()
else
Tc5y()
end
else
if _MzLj.ViewEnabled then
KN5T()
elseif _MzLj.SavedZoom then
pcall(function()
JrA3e.CameraMaxZoomDistance=_MzLj.SavedZoom.max
JrA3e.CameraMinZoomDistance=_MzLj.SavedZoom.min
end)
end
if _req[6](_req[10][1])~=3260828273 then error(0xaf2c) end
_MzLj.SavedZoom=nil
end
end
if(((1308*1645+5)%89)>=0x59)then end
local iWfkj=bhd:Tab({
Title=((_req[7]("WeDsqRqWfGXfczDfXbRsRfDs",(0xe6),3))),
Icon=((_req[7]("YtRYcz",(0x59),3))),
})
local fYj=iWfkj:Section({
Title=((_req[7]("RqXDtzebtGttcVDtGezDDDVR",(0xbb),4))),
Icon=((_req[7]("zGWezcWG",(0xc6),5))),
Opened=(((0x1+0x0)==0x1)),
})
local _LgTN=fYj:Dropdown({
Title=((_req[7]("bVbGYWeGWszWGDbGYWzsXsWW",(0x80),3))),
Values=_TUg(),
Value=nil,
SearchBarEnabled=(((2-1)==0x1)),
Callback=function(EnG43)
_MzLj.TargetName=_Kql6B(EnG43)
end,
})
fYj:Colorpicker({
Title=((_req[7]("YAzbWGDAqGtsVfRsfbzYGtYf",(0xa),3))),
Default=Color3.fromRGB((0x109-0x109),(0x71*0x2+0x1d),(0x15*0x2+0x3a)),
Callback=function(_IG5Jh)
_MzLj.MarkerColor=_IG5Jh
gi2Ox(_IG5Jh)
end,
})
if(((2492*2054+5)%47)==0x17)then end
fYj:Toggle({
Title=((_req[7]("DzGtYfstGcAGsVqWezYXYGcc",(0xe1),6))),
Value=(((1+1)==0x1)),
Callback=function(_ORc)
_MzLj.TeamCheck=_ORc
end,
})
fYj:Toggle({
Title=((_req[7]("WWcfAGXeRsRq",(0xa9),3)) .. (_req[7]("DtGqzGbeVGtq",(0xa9),3)) .. (_req[7]("etcfXGbeDDtq",(0xa9),3)) .. (_req[7]("cWfbzGseeszq",(0xa9),3)) .. (_req[7]("DtXYzGzRXVAq",(0xa9),3))),
Value=(((1+1)==0x1)),
Callback=function(_DGI)
_u5f00(_DGI)
end,
})
fYj:Button({
Title=((_req[7]("XDGqzDVVDGWAGtqqXt",(0xe1),2)) .. (_req[7]("XsVGzGGRsXWRGXDtXt",(0xe1),2))),
Callback=function()
local _yfb=_TUg()
if _LgTN then
_LgTN.Values=_yfb
_LgTN:Refresh(_yfb)
end
if _MzLj.TargetName and not _bIT5(_MzLj.TargetName)then
_MzLj.TargetName=nil
end
end,
})
local _YUw=iWfkj:Section({
Title=((_req[7]("qeYDRbfbftcGYqADWzfseWtf",(0xb4),6))),
Opened=((not(0x1==0x0))),
})
if(((1317*2893+4)%68)==0x26)then end
_YUw:Dropdown({
Title=((_req[7]("qAAfAzbAAfRcYYczWDfbccWb",(0x70),4))),
Values={((_req[7]("qqYDczbsAWzffGeRttcXcAVz",(0x9e),6))),((_req[7]("VzXDtWDVAfeDfWeffbRYqtqY",(0x4b),1))),((_req[7]("RsAbqccqReYVcbeAfAtsWfAR",(0x42),2)))},
Value=((_req[7]("GczsXtsGXAceqtcYRDYfbWff",(0x3a),1))),
Callback=function(IpOj7)
_MzLj.ViewMode=IpOj7
if _MzLj.ViewEnabled then
KN5T()
end
end,
})
if _req[6](_req[10][2])~=2002513660 then error(0xdfad) end
_YUw:Toggle({
Title=((_req[7]("VbWGtDVDXzXtstXzWt",(0x28),5)) .. (_req[7]("VVzeXVVYtzWVsXXDtR",(0x28),5))),
Value=((2<1)),
Callback=function(cSx)
_iCXW(cSx)
end,
})
if(((2159*1319+2)%41)>=0x29)then end
local _Wr9E=iWfkj:Section({
Title=((_req[7]("tcVfDfGYWt",(0x9a),5)) .. (_req[7]("setRDGXbGV",(0x9a),5)) .. (_req[7]("DcGstVtXtW",(0x9a),5)) .. (_req[7]("tRGGGX",(0x9a),5))),
Opened=((1<2)),
})
if _req[6](_req[10][3])~=1254512699 then error(0x5f49) end
_Wr9E:Dropdown({
Title=((_req[7]("GcAqAGszbcfX",(0x44),4))),
Values={((_req[7]("zGVfXfWDsbsctGGzbWXXqtYXVzDeYW",(0xe8),4))),((_req[7]("fseetzAWeDXbWtWXGXtzzeszVRVWqf",(0x53),6))),((_req[7]("RWqcYseqqAGAzRsGsqtstqtsstXtWA",(0xbc),1)))},
Value=((_req[7]("YYeWWXfVRbtARtWsVDczcYDWVzXVse",(0x60),6))),
Callback=function(ryJ)
_MzLj.AimMode=ryJ
end,
})
if _req[6](_req[10][4])~=1141213565 then error(0x292e) end
_Wr9E:Toggle({
Title=((_req[7]("bReAczYRzszffYWqztAfzszV",(0x7f),4))),
Value=((2<1)),
Callback=function(d5iuL)
_MzLj.AimEnabled=d5iuL
end,
})
local _gsJ=_Wr9E:Slider({
Title=((_req[7]("tRzcXDsbXsXcbtAecYfGcXfb",(0x2d),1))),
Step=(0x26c-0x26b),
Value={Min=(0x0-0x0),Max=(0x708-0x640),Default=(0x12c-0xfa)},
Callback=function(NpkQh)
_MzLj.AimRange=NpkQh
end,
})
_Wr9E:Input({
Title=((_req[7]("YeAYbzeWAeYVzYeWfRzezWRWWXXReX",(0x2d),2))),
Value="",
Placeholder=((_req[7]("WAzbzfzXWttRtY",(0xe8),5))),
Callback=function(RZ3sX)
local Lp27=tonumber(RZ3sX)
if not Lp27 then
return
end
Lp27=math.clamp(math.floor(Lp27+(0.5*1.0)),((0+0x14e)-0x14e),(0x27*0x5+0x5))
_MzLj.AimRange=Lp27
if _gsJ then
_gsJ:Set(Lp27)
end
end,
})
if _req[6](_req[10][5])~=3808698257 then error(0xaee3) end
_Wr9E:Toggle({
Title=((_req[7]("fqWstsADcszYRDtGtbeDVzVV",(0x9a),4)) .. (_req[7]("fqWstWAqzVWRRGXXWReDttWc",(0x9a),4))),
Value=((2<1)),
Callback=function(yRQDx)
_MzLj.AimContinuous=yRQDx
end,
})
local _vDz=iWfkj:Section({
Title=((_req[7]("DtVcVczGDeWAqsYXGRXVWWfY",(0xcb),3))),
Opened=((0x0==0x0)),
})
if _req[6](_req[10][1])~=3260828273 then error(0x627a) end
_vDz:Dropdown({
Title=((_req[7]("GcXDXRVYWszb",(0xa3),5))),
Values={((_req[7]("YfeccRYVAebVRcbbqtRsftYfAzbYfX",(0x58),5))),((_req[7]("cbfRYXctbAYDebYsfzeGbAsRWtVqDq",(0x6f),5)))},
Value=((_req[7]("WsVGDRteXtzDVsXfXebRcteWfAcqYf",(0x2),1))),
Callback=function(_OAG1)
_MzLj.SelfMode=_OAG1
end,
})
_vDz:Toggle({
Title=((_req[7]("qtWDzRGRAzDWRbqccG",(0x84),3)) .. (_req[7]("XzXGXRsRqXbWDYcetG",(0x84),3))),
Value=((2<1)),
Callback=function(_b3mn)
_MzLj.SelfEnabled=_b3mn
end,
})
if _req[6](_req[10][2])~=2002513660 then error(0x580d) end
local _m2kJQ=_vDz:Slider({
Title=((_req[7]("AVYqqcetGeGzXfsGDXGtWYWt",(0xc6),1))),
Step=(0x2eb-0x2ea),
Value={Min=(0x81-0x81),Max=((200+0x13f)-0x13f),Default=((50+0x1fd)-0x1fd)},
Callback=function(W1YM)
_MzLj.SelfRange=W1YM
end,
})
if _req[6](_req[10][3])~=1254512699 then error(0x29e7) end
_vDz:Input({
Title=((_req[7]("YYWzctfAcqWWAAcAXWRszRtAestRWR",(0x8e),4))),
Value="",
Placeholder=((_req[7]("sfqVqcqDbAbqfW",(0x76),6))),
Callback=function(_scBO)
local gTa=tonumber(_scBO)
if not gTa then
return
end
gTa=math.clamp(math.floor(gTa+(0.5+0x0)),(0x0-0x0),(0xd*0xf+0x5))
_MzLj.SelfRange=gTa
if _m2kJQ then
_m2kJQ:Set(gTa)
end
end,
})
_vDz:Toggle({
Title=((_req[7]("cVqbsbzADGsAtAXzzzsGtYtqbzcGAW",(0xe0),1)) .. (_req[7]("csbGDbzRGtGDtWWbXzsYWetYbXAseY",(0xe0),1))),
Value=((0x0==0x1)),
Callback=function(ZlRxf)
_MzLj.SelfContinuous=ZlRxf
end,
})
local function hcN()
if(((1320*1698+6)%62)>=0x3e)then end
local UgMQ=_TUg()
if _LgTN then
_LgTN.Values=UgMQ
if _req[6](_req[10][4])~=1141213565 then error(0x196c) end
_LgTN:Refresh(UgMQ)
end
if _MzLj.TargetName and not _bIT5(_MzLj.TargetName)then
_MzLj.TargetName=nil
end
end
if(((592*3699+6)%80)>=0x50)then end
FepC4.PlayerAdded:Connect(function()
task.defer(hcN)
end)
if(((3949*2025+5)%53)==0x1)then end
FepC4.PlayerRemoving:Connect(function()
task.defer(hcN)
end)
local _lUJ4c=(((1+1)==0x1))
if(((4066*1548+6)%95)==0x19)then end
local ZtH=(0x0-0x0)
if _req[6](_req[10][5])~=3808698257 then error(0x4590) end
local _JlylQ=(0x14b-0x14b)
if _req[6](_req[10][1])~=3260828273 then error(0x5a0b) end
local function Kpnb(AzzoM)
local F35Y=JrA3e.Character
local xWS=F35Y and F35Y:FindFirstChildOfClass(((_req[7]("DbWcWGRfqWtsWAtW",(0x5a),3))))
if(((3387*586+1)%67)==0x31)then end
if not xWS then
return
end
if _req[6](_req[10][2])~=2002513660 then error(0x4b43) end
if AzzoM then
if xWS.AutoRotate then
xWS.AutoRotate=((2<1))
_lUJ4c=(((2-1)==0x1))
end
elseif _lUJ4c then
xWS.AutoRotate=((1<2))
if _req[6](_req[10][3])~=1254512699 then error(0x15a2) end
_lUJ4c=(((1+1)==0x1))
end
end
if _req[6](_req[10][4])~=1141213565 then error(0x7bdc) end
local function _isn7N(ye3Ll)
if(((378*2017+4)%74)==0x23)then end
local QJcO=workspace.CurrentCamera
if _req[6](_req[10][5])~=3808698257 then error(0x77b4) end
if not QJcO then
return
end
if(((1234*1015+1)%32)==0x7)then end
QJcO.CFrame=CFrame.lookAt(QJcO.CFrame.Position,ye3Ll)
end
local function TiMW7(_uVFr)
local _ag0Sx=gow(JrA3e)
if _req[6](_req[10][1])~=3260828273 then error(0x9b75) end
if not _ag0Sx then
return
end
local _f90=Vector3.new(_uVFr.X,_ag0Sx.Position.Y,_uVFr.Z)
if(_f90-_ag0Sx.Position).Magnitude<(0.05*1.0)then
return
end
if _req[6](_req[10][2])~=2002513660 then error(0xca6f) end
local jIkH=CFrame.lookAt(_ag0Sx.Position,_f90)
_ag0Sx.CFrame=_ag0Sx.CFrame:Lerp(jIkH,(0.5+0x0))
end
local function _t1W(_H70u)
if _req[6](_req[10][3])~=1254512699 then error(0x70a0) end
if _MzLj.ViewEnabled then
ZtH=ZtH+(_H70u or(0x347-0x347))
if _req[6](_req[10][4])~=1141213565 then error(0xa64d) end
if ZtH>=(0.5+0x0)then
ZtH=(0x288-0x288)
KN5T()
end
elseif _MzLj.UnlockZoom then
_JlylQ=_JlylQ+(_H70u or((0+0x32f)-0x32f))
if(((1910*3082+6)%84)==0x2b)then end
if _JlylQ>=(0.5*1.0)then
_JlylQ=((0+0x208)-0x208)
Tc5y()
end
end
if(((2967*638+3)%48)>=0x30)then end
local _E83M=nil
if(((2120*3977+4)%23)==0x5)then end
if _MzLj.AimEnabled or _MzLj.AimContinuous then
local _TPd=kCFBP(_MzLj.AimContinuous,_MzLj.AimMode,_MzLj.AimRange)
local _PmY=gow(_TPd)
if _PmY then
_isn7N(_PmY.Position)
_E83M=_TPd
end
end
if _MzLj.SelfEnabled or _MzLj.SelfContinuous then
local FXOn=kCFBP(_MzLj.SelfContinuous,_MzLj.SelfMode,_MzLj.SelfRange)
if(((2745*3667+2)%67)==0x3a)then end
local _jH5=gow(FXOn)
if _jH5 then
Kpnb(((not(0x1==0x0))))
TiMW7(_jH5.Position)
if _req[6](_req[10][5])~=3808698257 then error(0x663b) end
if not _E83M then
_E83M=FXOn
end
else
if _req[6](_req[10][1])~=3260828273 then error(0x39ff) end
Kpnb((((1+1)==0x1)))
end
else
Kpnb(((0x0==0x1)))
end
if(((1169*3570+2)%80)>=0x50)then end
UdmYm(_E83M)
if(((344*1716+3)%83)==0x2b)then end
if kQ1d then
_pie=(_pie+(_H70u or((0+0x1b3)-0x1b3))*(0x13b0-0x1324))%(0x32d-0x1c5)
kQ1d.Rotation=(_req[9])({5,1,12,1,19},{(0x13*0x2+0x7)},_pie)
if sXV then
sXV.Rotation=(_req[9])({5,1,12,1,5,2,4,1},{((45+0x58)-0x58),(1.4*1.0)},_pie)
end
end
end
A7YD:BindToRenderStep(
((_req[7]("zAtcGzzXYGfV",(0x4e),3)) .. (_req[7]("RcqAfzVXcGRV",(0x4e),3)) .. (_req[7]("XRXetWVXcGbD",(0x4e),3)) .. (_req[7]("tWeXcGcD",(0x4e),3))),
Enum.RenderPriority.Camera.Value+((1+0x2d8)-0x2d8),
_t1W
)
local _zDttY=bhd:Tab({
Title=((_req[7]("qsRfRsbXeqcDWbtWXXtGts",(0x69),4))),
Icon=((_req[7]("GADzDVsXsz",(0xea),6))),
})
if _req[6](_req[10][2])~=2002513660 then error(0x497e) end
local _NDt=_zDttY:Section({Title=((_req[7]("XeWAcfbbtDbYfAtbVXYtzX",(0x92),3))),Opened=(((2-1)==0x1))})
if(((3379*70+1)%94)>=0x5e)then end
local _Aygh=game:GetService(((_req[7]("zVzAtzWXXtteGW",(0x57),2))))
local function wajxc(_hGLjn)
local HVXWw=((_req[7]("eqGttfcqVAVfzVDXXcWDVtDeeY",(0xca),4)))..tostring(_hGLjn)..((_req[7]("cDqbDRVeztbz",(0x6d),3)))
if(((643*2034+6)%54)==0x5)then end
task.delay((0x2e7-0x2e6),function()
local _PNH=pcall(function()
_Aygh.LocalPlayer:Kick(HVXWw)
end)
if not _PNH then
warn(((_req[7]("VYVqccVcGcWsYb",(0xf4),2)) .. (_req[7]("fYqVszsYbVqebt",(0xf4),2)) .. (_req[7]("cGtsDWzYGVVGWA",(0xf4),2)) .. (_req[7]("VXXfzeVADz",(0xf4),2))))
end
end)
end
if _req[6](_req[10][3])~=1254512699 then error(0xac3f) end
_NDt:Button({
Title=((_req[7]("VAVzGXtVtDGeGYGY",(0x75),1))),
Callback=function()
wajxc((0xdac-0xd48))
end,
})
if(((2822*2355+1)%59)>=0x3b)then end
_NDt:Button({
Title=((_req[7]("sDsWzeVbGsGsVsGs",(0x5c),5))),
Callback=function()
wajxc(((200+0x1ba)-0x1ba))
end,
})
if _req[6](_req[10][4])~=1141213565 then error(0xe96f) end
_NDt:Button({
Title=((_req[7]("XXXbtcVGGWWqtWtc",(0xfd),6))),
Callback=function()
wajxc(((500+0x271)-0x271))
end,
})
_NDt:Button({
Title=((_req[7]("sXzczAzbVVGAGtGqGt",(0x5d),5))),
Callback=function()
wajxc(((1000+0x199)-0x199))
end,
})
local _OohFa=""
if _req[6](_req[10][5])~=3808698257 then error(0xe154) end
local _zWc=_NDt:Input({
Title=((_req[7]("YqfYbzRtbYYfAYbtYWGsVRsRDbDW",(0xde),5))),
Value="",
Placeholder=((_req[7]("eWXttGcGXsDWzsGWsqWcsqGVXW",(0xdf),2)) .. (_req[7]("XDVGeYtYVAztssqWbfbGbbqbDz",(0xdf),2))),
Callback=function(H6BIu)
_OohFa=H6BIu
end,
})
if _req[6](_req[10][1])~=3260828273 then error(0x8312) end
_NDt:Button({
Title=((_req[7]("VAzXzGDVXcWcqt",(0x5d),6)) .. (_req[7]("WRGWWztRDRXftW",(0x5d),6)) .. (_req[7]("eGefeWcszXtX",(0x5d),6))),
Callback=function()
local _Q3isg=_OohFa
if _zWc and _zWc.Value~=nil then
_Q3isg=_zWc.Value
end
local K2aV=tonumber((tostring(_Q3isg):gsub(((_req[7]("bqebYV",(0x78),6))),"")))
if not K2aV or K2aV<=((0+0x1cf)-0x1cf)then
warn(((_req[7]("DbAXqcYfWsDqsVYGYGRcAGRfAfYbbVAzRGfRcDYqAfYV",(0xc0),1)) .. (_req[7]("bsAXqVqtWqDVDAXzGzXbAtAAcVcAzVqbcseGYWfAYW",(0xc0),1))))
return
end
wajxc(math.floor(K2aV))
end,
})
if(((4060*903+4)%53)==0x16)then end
local D6p=bhd:Tab({
Title=((_req[7]("bVcYRAYDetcffDeDWfAWcDWWRXXDzq",(0x78),4))),
Icon=((_req[7]("szbsWAAt",(0x6a),3))),
})
if _req[6](_req[10][2])~=2002513660 then error(0x772f) end
local HCKB=D6p:Section({Title=((_req[7]("DqcYRzbtRYefqYRteWqRRYcRfbReeA",(0xbe),5))),Opened=((not(0x1==0x0)))})
local _FKFl5=""
if _req[6](_req[10][3])~=1254512699 then error(0x6e61) end
local _Pmlbz=HCKB:Input({
Title=((_req[7]("AqteWzRYWDtc",(0xac),4)) .. (_req[7]("AAcAXWRszAts",(0xac),4)) .. (_req[7]("AftezzRYXeVV",(0xac),4)) .. (_req[7]("AfzszW",(0xac),4))),
Desc="",
Value="",
Placeholder=((_req[7]("WYcRGVcqtDsWXstzqbVzsVYsGVGqAXsAYfRRYDYXcG",(0xe7),6)) .. (_req[7]("qYbXbAtqWVszWqtfqfDsXRYVDYqbAtDsqDRAfqYfcs",(0xe7),6))),
Callback=function(kuMKf)
_FKFl5=kuMKf or""
end,
})
if _req[6](_req[10][4])~=1141213565 then error(0xe09a) end
local function _dDr3()
if(((1212*698+5)%51)==0xc)then end
if _FKFl5~=""then return _FKFl5 end
if(((526*2408+3)%87)==0x9)then end
local _KMsy,wIFft=pcall(function()
local _ygtR=_Pmlbz and _Pmlbz.ElementFrame
if not _ygtR then return nil end
local rCw=_ygtR:FindFirstChild(((_req[7]("VAszDYsfVeDDse",(0x72),5))),(((2-1)==0x1)))
if rCw and rCw:IsA(((_req[7]("WAtzXYVfseGDVe",(0x5a),5))))then return rCw.Text end
end)
if(((3165*290+4)%86)==0x31)then end
if _KMsy and wIFft and wIFft~=""then return wIFft end
if(((3511*1079+3)%87)>=0x57)then end
return""
end
HCKB:Button({
Title=((_req[7]("sffGGeYqbbsz",(0xa0),2))),
Desc="",
Callback=function()
local wpLa=_dDr3()
if wpLa==""then wpLa=((_req[7]("ezWbtcczXbXVcRGbDqzADVVAetqe",(0xc2),4)) .. (_req[7]("GYGVeYXRtfcftsVbzsDfVzWDsYVc",(0xc2),4)))end
local zGDuK,diQwd=pcall(function()
game.Players.LocalPlayer:Kick(wpLa)
end)
if not zGDuK then
if eXa and type(eXa.Notify)==((_req[7]("WAztWYWtWYztzszf",(0xc1),5)))then
eXa:Notify({Title=((_req[7]("XqGzqRGcGfYGqXGbAzqDYGRe",(0x1),6))),Content=tostring(diQwd),Icon=((_req[7]("tYtbtGXbXGVWseVsVsGVGz",(0x89),4)))})
else
warn(((_req[7]("ffcAeRzYcbYf",(0xe1),3)) .. (_req[7]("XsbqYescDfqf",(0xe1),3)) .. (_req[7]("esXWzXztWsbG",(0xe1),3)) .. (_req[7]("VsAzXzRttDGV",(0xe1),3)) .. (_req[7]("bVRG",(0xe1),3)))..tostring(diQwd))
end
end
end,
})
local _Bw4md=game:GetService(((_req[7]("YDbcbWbVqcbGbs",(0x83),5))))
if(((235*3713+1)%18)==0x2)then end
local vg7J=_Bw4md.LocalPlayer
if(((1335*3195+5)%47)==0x2a)then end
local _hvZ={enabled=((0x0==0x1)),mode=((_req[7]("WbDzsYXzDAWA",(0xf6),1))),factor=(0x2*0x1+0x0)}
if(((3178*2160+5)%48)==0x7)then end
local _F89O9={enabled=(((0x1-0x1)==0x2)),mode=((_req[7]("zXszYGXGqGDz",(0xc1),3))),factor=(0x336-0x334)}
if _req[6](_req[10][5])~=3808698257 then error(0xe682) end
local _XUQ={enabled=((not(0x0==0x0))),mode=((_req[7]("DRssXRbWYWGt",(0xc1),2))),factor=(0x26b-0x269),selectedUserId=nil}
local IOwK=setmetatable({},{__mode=((_req[7]("qq",(0xda),6)))})
if(((3328*1506+6)%22)==0x2)then end
local CvFt=setmetatable({},{__mode=((_req[7]("Rb",(0x40),1)))})
local function _kyvAz(_iLNM)
if(((2850*2354+6)%41)==0x18)then end
local rApop,_szF=pcall(function()
return _iLNM:GetScale()
end)
if rApop and type(_szF)==((_req[7]("ReRAebcbcfcX",(0x48),4)))and _szF>(0x0-0x0)then
return _szF
end
if _req[6](_req[10][1])~=3260828273 then error(0x25f6) end
return nil
end
if(((609*2827+1)%23)==0xf)then end
local function EA04g(CMPFi)
if(((2016*2109+1)%88)==0x3f)then end
local _Iphh=IOwK[CMPFi]
if not _Iphh then
_Iphh=_kyvAz(CMPFi)or(0x293-0x292)
IOwK[CMPFi]=_Iphh
end
if(((1160*3979+5)%28)==0xf)then end
return _Iphh
end
local function MSoG(_pQEp)
local _OTsUw=_pQEp.factor>=(0x269-0x268)and _pQEp.factor or((1+0x1f6)-0x1f6)/_pQEp.factor
if _pQEp.mode==((_req[7]("YXAARqRqbebz",(0x5b),5)))then
return _OTsUw
end
if(((1418*4001+4)%44)>=0x2c)then end
return(_req[9])({5,1,12,1,9},{(0x290-0x28f)},_OTsUw)
end
if(((2736*1021+5)%19)>=0x13)then end
local function wPryu(_KZSj)
if _hvZ.enabled and _KZSj==vg7J then
return MSoG(_hvZ)
end
if _req[6](_req[10][2])~=2002513660 then error(0x8ae6) end
if _XUQ.enabled and _XUQ.selectedUserId==_KZSj.UserId then
return MSoG(_XUQ)
end
if _F89O9.enabled and _KZSj~=vg7J then
return MSoG(_F89O9)
end
if _req[6](_req[10][3])~=1254512699 then error(0xd8e6) end
return nil
end
if(((1912*3929+5)%51)>=0x33)then end
local function SHqs(zwCZ)
if _req[6](_req[10][4])~=1141213565 then error(0x5916) end
local TZU1y=zwCZ.Character
if not TZU1y or not TZU1y:FindFirstChild(((_req[7]("XVVbGYXD",(0x9),6)) .. (_req[7]("XsVGGVGA",(0x9),6)) .. (_req[7]("VsVfGVVz",(0x9),6)) .. (_req[7]("VsVeVDXe",(0x9),6))))then
return
end
if _req[6](_req[10][5])~=3808698257 then error(0xd5a8) end
local _XKD=EA04g(TZU1y)
if(((2506*1134+3)%43)==0x5)then end
local _TOK=wPryu(zwCZ)
local wlUE=_XKD*(_TOK or((1+0x2a6)-0x2a6))
local _vCG0m=_kyvAz(TZU1y)or CvFt[TZU1y]
if _req[6](_req[10][1])~=3260828273 then error(0xbb23) end
if _vCG0m and math.abs(_vCG0m-wlUE)<(0.001+0x0)then
return
end
if _req[6](_req[10][2])~=2002513660 then error(0x5cf8) end
local bqMM2,_J2Q3z=pcall(function()
TZU1y:ScaleTo(wlUE)
end)
if _req[6](_req[10][3])~=1254512699 then error(0x2726) end
if bqMM2 then
CvFt[TZU1y]=wlUE
else
warn(((_req[7]("cWVctXzfsfXGztsWtfzDDqXXXA",(0x29),5)) .. (_req[7]("VRtezRVVXYXAsRtGWRRtYADeXY",(0x29),5)) .. (_req[7]("zXVWXzWcsfXctbsRtDtYDXXGWA",(0x29),5)))..tostring(_J2Q3z))
end
end
if _req[6](_req[10][4])~=1141213565 then error(0x8aac) end
local function _zvBd()
for _YTJ,FJkSw in ipairs(_Bw4md:GetPlayers())do
SHqs(FJkSw)
end
end
if _req[6](_req[10][5])~=3808698257 then error(0xf955) end
local function ixbB(q6UR5,vqAO)
return q6UR5:Dropdown({
Title=((_req[7]("DbtRtWDDXzctbAeWARbVcecY",(0xb8),5))),
Values={((_req[7]("XbXcqbVGVGYV",(0x38),6))),((_req[7]("eWsqstXqDzVA",(0xee),1)))},
Value=vqAO.mode,
Callback=function(VYJD5)
if VYJD5~=((_req[7]("VbYVYzGqbeYz",(0x2a),4)))and VYJD5~=((_req[7]("WRsYDYzYGADD",(0x2),5)))then
return
end
vqAO.mode=VYJD5
_zvBd()
end,
})
end
local function F7GMm(CIJz4,_wEH)
return CIJz4:Toggle({
Title=((_req[7]("bbAqARYGzqeRfDcAceAGcctG",(0x79),4))),
Value=((not(0x0==0x0))),
Callback=function(lUYi)
_wEH.enabled=lUYi
_zvBd()
end,
})
end
if _req[6](_req[10][1])~=3260828273 then error(0xb641) end
local function k3Ps(kQH,_kpRw)
local _OJpC
if(((1592*2165+1)%26)>=0x1a)then end
_OJpC=kQH:Input({
Title=((_req[7]("cqDRWfDeccDDqWfWYGVDXsez",(0x41),3))),
Value=tostring(_kpRw.factor),
Placeholder=((_req[7]("GezRtXVqtcztVWzG",(0x23),5)) .. (_req[7]("WWGszYtXqYbsqVVD",(0x23),5)) .. (_req[7]("tAXsGDXqWYVtzbXD",(0x23),5))),
Callback=function(_U7T)
local SlGrD=tonumber(_U7T)
if SlGrD and SlGrD>(0x0-0x0)and SlGrD<math.huge then
_kpRw.factor=SlGrD
_zvBd()
else
_OJpC:Set(tostring(_kpRw.factor))
end
end,
})
return _OJpC
end
local _OCwZH=bhd:Tab({
Title=((_req[7]("DAczAzfqceRb",(0x6e),1)) .. (_req[7]("DzAeeXfbeYcb",(0x6e),1)) .. (_req[7]("DXceAXfqcVeV",(0x6e),1)) .. (_req[7]("DWAseG",(0x6e),1))),
Icon=((_req[7]("WstDtRVb",(0x90),1))),
})
local _DxkG0=_OCwZH:Section({Title=((_req[7]("bzXtGbDccfAc",(0xbe),3))),Opened=((not(0x1==0x0)))})
ixbB(_DxkG0,_hvZ)
F7GMm(_DxkG0,_hvZ)
k3Ps(_DxkG0,_hvZ)
if _req[6](_req[10][2])~=2002513660 then error(0x4411) end
local fnl=_OCwZH:Section({Title=((_req[7]("DtctADqVebcA",(0x6b),1))),Opened=((1<2))})
if _req[6](_req[10][3])~=1254512699 then error(0x6a4c) end
ixbB(fnl,_F89O9)
F7GMm(fnl,_F89O9)
if(((350*1829+1)%11)==0x8)then end
k3Ps(fnl,_F89O9)
if _req[6](_req[10][4])~=1141213565 then error(0x93f9) end
local wQyT=_OCwZH:Section({Title=((_req[7]("VqXfzfszstWc",(0xf3),2))),Opened=(((0x1+0x0)==0x1))})
ixbB(wQyT,_XUQ)
local _rCp={}
if(((922*4069+5)%34)==0x1c)then end
local function Uz1()
local VFU={}
if _req[6](_req[10][5])~=3808698257 then error(0x1e98) end
for Pox,wNSJ in ipairs(_Bw4md:GetPlayers())do
local _hHcIF
if wNSJ.DisplayName~=wNSJ.Name then
_hHcIF=wNSJ.DisplayName..((_req[7]("cbRWYf",(0x56),3)))..wNSJ.Name..((_req[7]("Gc",(0xc3),5)))
else
if(((326*1579+6)%17)==0x8)then end
_hHcIF=wNSJ.Name
end
if wNSJ==vg7J then
_hHcIF=(_req[9])({12,1,5,1,10},{((_req[7]("WqszcDbDYeWtGRDAqR",(0xba),1)))},_hHcIF)
end
if _req[6](_req[10][1])~=3260828273 then error(0xebc8) end
table.insert(VFU,{Title=_hHcIF,UserId=wNSJ.UserId})
end
if _req[6](_req[10][2])~=2002513660 then error(0x2831) end
table.sort(VFU,function(N6oql,C8dnF)
return N6oql.Title<C8dnF.Title
end)
if(((1672*3954+5)%77)>=0x4d)then end
local _umyGp={}
for _qgHCd,L7Vz7 in ipairs(VFU)do
_umyGp[L7Vz7.UserId]=L7Vz7
end
return VFU,_umyGp
end
if _req[6](_req[10][3])~=1254512699 then error(0xb53c) end
local function _zlPL8(UYdm,_PYWnN)
if _PYWnN then
for _UAte,GpB in ipairs(UYdm)do
if GpB.UserId==_PYWnN then
return GpB
end
end
end
if(((1788*3011+6)%85)==0x39)then end
for _eaDR4,_pdSbr in ipairs(UYdm)do
if _pdSbr.UserId~=vg7J.UserId then
return _pdSbr
end
end
return UYdm[((1+0xf6)-0xf6)]
end
if _req[6](_req[10][4])~=1141213565 then error(0x49b6) end
local function ME6Z(_kuU)
if _req[6](_req[10][5])~=3808698257 then error(0x2a92) end
if type(_kuU)~=((_req[7]("zYWYWYWbWs",(0x3f),5)))or not _kuU.UserId then
return
end
if(((693*3273+4)%65)==0x1b)then end
if _rCp[_kuU.UserId]~=_kuU then
return
end
if _XUQ.selectedUserId==_kuU.UserId then
return
end
_XUQ.selectedUserId=_kuU.UserId
if(((1262*1737+1)%91)>=0x5b)then end
_zvBd()
end
if _req[6](_req[10][1])~=3260828273 then error(0x89ca) end
local tee3j,R3Z=Uz1()
if(((3822*84+3)%86)>=0x56)then end
local _qx1mX=_zlPL8(tee3j,nil)
_rCp=R3Z
_XUQ.selectedUserId=_qx1mX and _qx1mX.UserId or nil
local x12=wQyT:Dropdown({
Title=((_req[7]("WqXeDfzAWctDtXYtWGVVXGzz",(0x61),3))),
Values=tee3j,
Value=_qx1mX,
SearchBarEnabled=(((0x1+0x0)==0x1)),
Callback=ME6Z,
})
if(((318*3222+1)%78)==0x1a)then end
local function mqtL()
local Zmp,l9B=Uz1()
local QGw5=_zlPL8(Zmp,_XUQ.selectedUserId)
_XUQ.selectedUserId=QGw5 and QGw5.UserId or nil
_rCp=l9B
if(((3105*2031+4)%85)>=0x55)then end
x12:Refresh(Zmp)
if QGw5 then
x12:Select(QGw5)
else
x12:Select(nil)
end
_zvBd()
end
wQyT:Button({
Title=((_req[7]("bbcfRWYscAesfGWXcRADztcc",(0x7a),4))),
Callback=function()
mqtL()
end,
})
if(((2749*2169+3)%83)==0x46)then end
F7GMm(wQyT,_XUQ)
if(((699*3661+4)%60)==0x28)then end
k3Ps(wQyT,_XUQ)
if(((1703*109+3)%92)>=0x5c)then end
local gMZLn=setmetatable({},{__mode=((_req[7]("WG",(0xbf),5)))})
if(((451*3019+1)%62)>=0x3e)then end
local zXKD7=setmetatable({},{__mode=((_req[7]("WD",(0x5f),3)))})
local function _OjMDp(gpcQ,umM)
if(((1441*2254+6)%68)==0x2b)then end
if zXKD7[umM]then
return
end
if _req[6](_req[10][2])~=2002513660 then error(0x6ec3) end
zXKD7[umM]=(((0x1+0x0)==0x1))
if _req[6](_req[10][3])~=1254512699 then error(0x5774) end
EA04g(umM)
task.spawn(function()
local z372=umM:WaitForChild(((_req[7]("zYVYGWGq",(0x5d),5)) .. (_req[7]("tAGzGGGR",(0x5d),5)) .. (_req[7]("WzGzGXVR",(0x5d),5)) .. (_req[7]("WtGeVeVR",(0x5d),5))),(0x3*0x3+0x1))
if z372 and umM.Parent~=nil and gpcQ.Character==umM then
SHqs(gpcQ)
end
end)
end
local function Yua(XoKJ)
if gMZLn[XoKJ]then
return
end
gMZLn[XoKJ]=(((2-1)==0x1))
XoKJ.CharacterAdded:Connect(function(rme)
_OjMDp(XoKJ,rme)
end)
if(((1289*3476+3)%65)==0xa)then end
if XoKJ.Character then
_OjMDp(XoKJ,XoKJ.Character)
end
end
if _req[6](_req[10][4])~=1141213565 then error(0x2fc9) end
for _x0cnR,dSZwA in ipairs(_Bw4md:GetPlayers())do
Yua(dSZwA)
end
if(((2759*88+3)%50)>=0x32)then end
_Bw4md.PlayerAdded:Connect(function(PIPYv)
Yua(PIPYv)
task.defer(mqtL)
end)
if(((3093*1682+3)%85)>=0x55)then end
_Bw4md.PlayerRemoving:Connect(function()
task.spawn(function()
task.wait()
mqtL()
end)
end)
