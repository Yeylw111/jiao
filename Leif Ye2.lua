--[[ This file is protected by ylw ]]
local _XcE={}
_XcE[1],_XcE[2],_XcE[3]=string.byte,string.char,table.concat
_XcE[4]=(function()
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
_XcE[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_XcE[1](s,i))%0x100000000 end
return h%0x100000000
end
_XcE[5]={}
do local t="AfcYGWDeXtRqbVzs" for i=1,#t do _XcE[5][_XcE[1](t,i)]=i-1 end end
_XcE[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_XcE[2](_XcE[4](_XcE[5][_XcE[1](s,i*2-1)]*16+_XcE[5][_XcE[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_XcE[2]((_XcE[5][_XcE[1](s,i*2-1)]*16+_XcE[5][_XcE[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_XcE[4](_XcE[5][_XcE[1](s,i*2-1)]*16+_XcE[5][_XcE[1](s,i*2)],(k*j)%256) o[j]=_XcE[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_XcE[2]((_XcE[5][_XcE[1](s,i*2-1)]*16+_XcE[5][_XcE[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_XcE[2](_XcE[4](_XcE[5][_XcE[1](s,i*2-1)]*16+_XcE[5][_XcE[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_XcE[5][_XcE[1](s,i*2-1)]*16+_XcE[5][_XcE[1](s,i*2)] o[j]=_XcE[2]((255-((e-(k+j*9)%256))%256)) end
end
return _XcE[3](o)
end
_XcE[9]=function(xB2,IZc,...)
local kF3={}
local mgh=0
local _GR={...}
local Cxy=1
while Cxy<=#xB2 do
local _RY=xB2[Cxy]
if _RY==14 then Cxy=Cxy+1 mgh=mgh+1 kF3[mgh]=IZc[xB2[Cxy]]
elseif _RY==3 then Cxy=Cxy+1 mgh=mgh+1 kF3[mgh]=_GR[xB2[Cxy]]
elseif _RY==7 then mgh=mgh-1 kF3[mgh]=kF3[mgh]+kF3[mgh+1]
elseif _RY==9 then mgh=mgh-1 kF3[mgh]=kF3[mgh]-kF3[mgh+1]
elseif _RY==4 then mgh=mgh-1 kF3[mgh]=kF3[mgh]*kF3[mgh+1]
elseif _RY==19 then mgh=mgh-1 kF3[mgh]=kF3[mgh]/kF3[mgh+1]
elseif _RY==5 then mgh=mgh-1 kF3[mgh]=kF3[mgh]%kF3[mgh+1]
elseif _RY==15 then mgh=mgh-1 kF3[mgh]=kF3[mgh]//kF3[mgh+1]
elseif _RY==2 then mgh=mgh-1 kF3[mgh]=kF3[mgh]^kF3[mgh+1]
elseif _RY==12 then mgh=mgh-1 kF3[mgh]=kF3[mgh]..kF3[mgh+1]
elseif _RY==18 then mgh=mgh-1 kF3[mgh]=kF3[mgh]==kF3[mgh+1]
elseif _RY==6 then mgh=mgh-1 kF3[mgh]=kF3[mgh]~=kF3[mgh+1]
elseif _RY==1 then mgh=mgh-1 kF3[mgh]=kF3[mgh]<kF3[mgh+1]
elseif _RY==13 then mgh=mgh-1 kF3[mgh]=kF3[mgh]<=kF3[mgh+1]
elseif _RY==10 then mgh=mgh-1 kF3[mgh]=kF3[mgh]>kF3[mgh+1]
elseif _RY==8 then mgh=mgh-1 kF3[mgh]=kF3[mgh]>=kF3[mgh+1]
elseif _RY==16 then kF3[mgh]=-kF3[mgh]
elseif _RY==11 then kF3[mgh]=not kF3[mgh]
elseif _RY==17 then kF3[mgh]=#kF3[mgh]
end
Cxy=Cxy+1
end
return kF3[mgh]
end
do
local ok3,b=pcall(function() return _XcE[1]("A",1)==65 and _XcE[2](66)=="B" and _XcE[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x204a) end
end
_XcE[10]={"a3ff9a38297ee3084b1d97a67cb6","c36e0e8391b14219","739013de547a185ca5da58b24df","debaa198de0978dd0b3974ff7ed","5f45e37758c6bac"}
if _XcE[6](_XcE[10][1])~=632865658 or _XcE[6](_XcE[10][2])~=2543086104 or _XcE[6](_XcE[10][3])~=3053783178 or _XcE[6](_XcE[10][4])~=2051791931 or _XcE[6](_XcE[10][5])~=978884726 then error(0x3f94) end;
local FnN=_G
if _XcE[6](_XcE[10][1])~=632865658 then error(0xdc4e) end
if type(getgenv)==((_XcE[7]("GWWYGeGsWqWqWRWD",(0x10),5)))then
local crX,y6F=pcall(getgenv)
if(((1073*585+3)%14)==0x2)then end
if crX and type(y6F)==((_XcE[7]("tctcDcDfes",(0xd9),1)))then
FnN=y6F
end
end
local d6cGR=FnN.LeifYe
local BDX4V=(d6cGR and d6cGR.Window)or FnN.Window
if _XcE[6](_XcE[10][2])~=2543086104 then error(0x52d3) end
if not BDX4V then
warn(((_XcE[7]("DqWffGVfXqRVefeGRGWWGtGGWGYb",(0x8f),6)) .. (_XcE[7]("WAfGWeDcAYGXcbzDfGYYbVzRfWqf",(0x8f),6)) .. (_XcE[7]("zbeeWtAtGfWDsAGWYsVDsqsRqXsV",(0x8f),6)) .. (_XcE[7]("cGeDeGAbWbcYzeDXDqtqGbGAYqGq",(0x8f),6)) .. (_XcE[7]("DADefGWeDGsecRYfVzcsffbffAVX",(0x8f),6))))
if(((1292*2849+6)%36)==0x7)then end
return
end
local _GqfQ=(d6cGR and d6cGR.Players)or game:GetService(((_XcE[7]("zcqWfttqVsGAGD",(0x43),3))))
if(((3461*3278+2)%69)>=0x45)then end
local _EXQg=(d6cGR and d6cGR.LocalPlayer)or _GqfQ.LocalPlayer
local _qUNU=(d6cGR and d6cGR.RunService)or game:GetService(((_XcE[7]("qbAsfzqAAfcYsfsWYWtG",(0xb1),3))))
local Q9UI=(d6cGR and d6cGR.WindUI)or FnN.WindUI
local _a341B=d6cGR and d6cGR.Translation
local function _CsWu9(eF8,...)
if(((3098*3272+6)%34)>=0x22)then end
if not _a341B or type(_a341B[eF8])~=((_XcE[7]("ezqYDGVXeRfssfYW",(0x53),3)))then
warn(((_XcE[7]("cbfXtWWVYRYcGWbeszszzDYbDsGcbtRzXA",(0x35),3)) .. (_XcE[7]("DVYzAcfbYsbeqbDbbGRYcVtWbcRRWWRYWq",(0x35),3)) .. (_XcE[7]("XeWqecXXsRbWctDtcecDqqsWsezzDeYGDs",(0x35),3)) .. (_XcE[7]("GstteWGsstscsbtttYRRcWRqAqqcAtYbsf",(0x35),3))))
return nil
end
local ve805,Wlyb=pcall(_a341B[eF8],...)
if(((1559*1092+2)%59)>=0x3b)then end
if not ve805 then
warn(((_XcE[7]("XfDVXfXAeXcVDf",(0xd5),4)) .. (_XcE[7]("XqWYetYestbbbY",(0xd5),4)) .. (_XcE[7]("AzVARVsVRAqczV",(0xd5),4)) .. (_XcE[7]("qWbGAftzbbsDtb",(0xd5),4)) .. (_XcE[7]("qsfAVXqf",(0xd5),4)))..tostring(Wlyb))
if _XcE[6](_XcE[10][3])~=3053783178 then error(0xcf74) end
return nil
end
if(((1528*3750+2)%17)>=0x11)then end
return Wlyb
end
if _XcE[6](_XcE[10][4])~=2051791931 then error(0x7518) end
local _v7ABZ=((not(0x0==0x0)))
if _a341B and type(_a341B.IsEnabled)==((_XcE[7]("WGGzGfGWcVYfYffq",(0xae),2)))then
local ra2y3,_Y1wl=pcall(_a341B.IsEnabled)
if(((2569*1971+2)%30)==0x18)then end
if ra2y3 then
_v7ABZ=(_XcE[9])({3,1,14,1,18},{((1<2))},_Y1wl)
end
end
(function()
local hsG=game:GetService(((_XcE[7]("bGftVsGYAtRbqA",(0xb5),3))))
local day=game:GetService(((_XcE[7]("sqzeVsVVzYVWVfRXbWqXRXqARYtVDR",(0x20),2))))
local m5y4X={
[((_XcE[7]("fbAAfcDqfVRDVDGXYRDYDeRzcsbAcc",(0x7c),3)))]={
Idle=(0x24b9d731-0x60),Idle2=(0x24b9ddd5-0x59),Idle3=(0x34c85ad4-0xe2),
Walk=(0x15*0x1bfb696+0x12),Run=((616163682+0xc3)-0xc3),Jump=(0x5e2c0e0*0x2+0x18f4610d),
Fall=(0x24b9d429-0x305),Swim=(0x24b9f17f-0x28a),SwimIdle=(0xdc5bbdfa-0xb7a1c8fb),Climb=(0x1b8b58e14-0x193fbc23d),
},
[((_XcE[7]("VbXYqcRRbWbVRzbGstqYbYzfqXzbzD",(0x1b),5)))]={
Idle=((656117400+0xfe)-0xfe),Idle2=((656118341+0x1eb)-0x1eb),Idle3=(0x856094f*0x2+0x242e8b8b),
Walk=(0x1ae2fdc22-0x187143c7c),Run=(0xa*0x3e9286d+0x2),Jump=(0x10ff429*0x2+0x24fba824),
Fall=(0xb*0x38e2399+0x3),Swim=(0x271b9a4a-0x2a1),SwimIdle=(0x4d84451*0x2+0x1d6b1593),Climb=(0x2bfef30de-0x298d3ae27),
},
[((_XcE[7]("VDbVXVGb",(0x22),3)) .. (_XcE[7]("cYcXbzqq",(0x22),3)) .. (_XcE[7]("AcbzfRXt",(0x22),3)) .. (_XcE[7]("VDVVAVWb",(0x22),3)) .. (_XcE[7]("fbzR",(0x22),3)))]={
Idle=(0x19*0x17807c8+0xb),Idle2=(0xe5cb572*0x2+0x7ff5cf3),Idle3=(0x34c82627-0x2e0),
Walk=(0x24b8e017-0x1b5),Run=(0x1b8a9bc58-0x193f0eca6),Jump=(0xb38a57c*0x2+0xe4780af),
Fall=(0x6287d92*0x2+0x1867c30d),Swim=((616092998+0xb9)-0xb9),SwimIdle=(0x14*0x1d60ae0+0xb),Climb=(0x25*0xfe12de+0x1),
},
[((_XcE[7]("RsVRbWtXszffeVcsfRWXWXDcAYesXW",(0x3d),1)))]={
Idle=((742637544+0x15a)-0x15a),Idle2=(0x3754b4484-0x349078117),Idle3=(0x7a0ced560-0x76c078380),
Walk=(0x2c43cc7d-0x2e3),Run=(0x3cdd2ed7c-0x3a18f2882),Jump=(0x665caf60e-0x639873498),
Fall=(0x27*0x1228eba+0x9),Swim=(0x6ea970220-0x6be533bac),SwimIdle=(0x2c43c8ca-0x6),Climb=(0x5c20aa3*0x2+0x20bfa813),
},
[((_XcE[7]("czbWzRfsztVVAsRsbXAcRRbbsftYXe",(0xb3),4)))]={
Idle=((616006778+0x37)-0x37),Idle2=(0xc26673e*0x2+0xc6abb1b),Idle3=(0x1dbbffb2e-0x1a6e389f0),
Walk=(0x13*0x1eeb774+0x4),Run=(0x52ee0f5*0x2+0x1a59d0a4),Jump=(0x8474f09*0x2+0x1428eed6),
Fall=(0x28*0xeafcd2+0x17),Swim=(0x24b7974f-0x5a),SwimIdle=(0x12*0x20a3342+0x1),Climb=((616003713+0x51)-0x51),
},
[((_XcE[7]("RDWcDbtDWbGfXeceGAeRccGGDtAqss",(0x3b),4)))]={
Idle=((616136790+0x1b3)-0x1b3),Idle2=((616138447+0x160)-0x160),Idle3=(0xfd8a74e*0x2+0x152b89f6),
Walk=(0xe*0x29f8bc9+0x3),Run=(0x4bbeb9210-0x497320200),Jump=((616139451+0xd7)-0xd7),
Fall=(0x1d*0x144304c+0x3),Swim=(0xb7a0025a-0x92e66848),SwimIdle=((616144772+0x49)-0x49),Climb=(0x1e*0x13961ba+0xe),
},
[((_XcE[7]("XzYGWeXcYDfA",(0x52),4)) .. (_XcE[7]("tcWAWqesfsYX",(0x52),4)) .. (_XcE[7]("tAYXWRescffW",(0x52),4)))]={
Idle=(0x141d9804*0x2+0x1858e257),Idle2=(0x8531889f6-0x8128466c0),Idle3=(0xb8e0517*0x2+0x29be187d),
Walk=((1083473930+0x1b2)-0x1b2),Run=(0x17*0x2cecbe6+0x13),Jump=(0x25*0x1bed111+0x3),
Fall=(0x7*0x939b837+0x2),Swim=(0x4*0x102516fa+0x3),SwimIdle=((1083467779+0x189)-0x189),Climb=(0x4093f953-0xcd),
},
[((_XcE[7]("XYeYffYcWAsGcRYsVqAActbAsYAWRY",(0x82),6)))]={
Idle=((782841498+0x18f)-0x18f),Idle2=(0x1754a3940-0x146a0f218),Idle3=(0x74f049480-0x7148c6fdc),
Walk=((782843345+0x38)-0x38),Run=(0x2ea93d0d-0x1b9),Jump=((782847020+0x228)-0x228),
Fall=(0x2ea94b80-0x1a9),Swim=(0x6be76a1fe-0x68fcd5f58),SwimIdle=(0x15*0x238d286+0x4),Climb=(0x1a*0x1cb6ec3+0xf),
},
[((_XcE[7]("sVWcVfYsYAfAztsAfYWXAbGcYqcVDW",(0xb),3)))]={
Idle=(0x1f*0x1bfebf2+0x16),Idle2=(0x1e*0x1cedae1+0x8),Idle3=(0x13a219a3*0x2+0x15716f79),
Walk=((910034870+0x229)-0x229),Run=(0xe090bc*0x2+0x347cc01b),Jump=(0x363dc26e-0x115),
Fall=(0x6917357ca-0x65b35d0d4),Swim=(0x13*0x2dad69a+0x10),SwimIdle=(0x27*0x1640cee+0x7),Climb=(0x7a0a4d454-0x76a675ca7),
},
[((_XcE[7]("tbAAtcDqtVRDWDGXqRqAzGezAsRfDc",(0xfc),3)))]={
Idle=((845397899+0x37b)-0x37b),Idle2=(0x26*0x15377d6+0x4),Idle3=(0x1dec6a6*0x2+0x31f910fb),
Walk=(0x3263d850-0x180),Run=(0x5b547a791-0x582e4148c),Jump=(0x90fc705*0x2+0x20443540),
Fall=((845396048+0xb6)-0xb6),Swim=(0xa*0x509fb0e+0x2),SwimIdle=(0x3263d73b-0x344),Climb=(0x24*0x16652e8+0x6),
},
[((_XcE[7]("XfsDqzcscb",(0xa2),3)) .. (_XcE[7]("qGtYWzbRVX",(0xa2),3)) .. (_XcE[7]("RAcAqXAbfq",(0xa2),3)) .. (_XcE[7]("zcVDWVAVVb",(0xa2),3)) .. (_XcE[7]("sR",(0xa2),3)))]={
Idle=((616111295+0x288)-0x288),Idle2=(0xffdcfcb*0x2+0x4bd85ea),Idle3=((885535855+0x35b)-0x35b),
Walk=(0x295070a4e-0x2704dc29f),Run=(0x5bcf00520-0x59836d1cc),Jump=(0x24b92f53-0x206),
Fall=(0x49721fc20-0x47268ec3f),Swim=(0x24b93f3c-0x2fc),SwimIdle=(0x21*0x11ce2f9+0x4),Climb=(0x7*0x53f006e+0x0),
},
[((_XcE[7]("zzXeqYsDRsRcsztGXtbYqYtfbXqbqD",(0x3),5)))]={
Idle=(0x812080fa0-0x7d177cf23),Idle2=(0x40908e5a-0x2dd),Idle3=(0xc6facb2*0x2+0x28a99470),
Walk=((1083178339+0x140)-0x140),Run=((1083216690+0x270)-0x270),Jump=(0xdecefc4*0x2+0x24b6bbe0),
Fall=(0x40902958-0x23d),Swim=(0x4*0x10242a7f+0x3),SwimIdle=((1083225406+0xb0)-0xb0),Climb=(0x14*0x33a66fc+0x0),
},
[((_XcE[7]("tVDWGcXVWqcDezfzYeefftYqDAAcsD",(0x44),4)))]={
Idle=(0xd*0x33eb6e7+0x3),Idle2=(0x23*0x13499c6+0x11),Idle3=((885508740+0x300)-0x300),
Walk=(0x2a31aa44-0x267),Run=(0x2a311e8f-0x222),Jump=(0x2a30ff40-0x1c2),
Fall=(0x17bb59e74-0x15184fea0),Swim=((707876443+0x182)-0x182),SwimIdle=(0x9b8047*0x2+0x28fa9d1d),Climb=(0x2a3093ff-0x277),
},
[((_XcE[7]("zRqYVXbe",(0x99),3)) .. (_XcE[7]("eVtWtXff",(0x99),3)) .. (_XcE[7]("zzDYDbfA",(0x99),3)) .. (_XcE[7]("YReAeqze",(0x99),3)) .. (_XcE[7]("DRWf",(0x99),3)))]={
Idle=(0x1e*0x1c58088+0x6),Idle2=(0x1de4f30fd-0x1a929f2a8),Idle3=(0xc*0x5344b9b+0xb),
Walk=((891636393+0x7e)-0x7e),Run=((891636393+0xc6)-0xc6),Jump=(0x2b2e3081a-0x27dbde018),
Fall=((891617961+0x310)-0x310),Swim=(0x352558fe-0x18c),SwimIdle=(0x3525b60f-0x127),Climb=(0x18*0x236deb5+0x11),
},
[((_XcE[7]("fsGtGXzWtztszzXGqtsYXYRfsXRbRD",(0x7b),5)))]={
Idle=((750781874+0x8f)-0x8f),Idle2=(0x3*0xeeaadbb+0x1),Idle3=(0x3b60e0f1a-0x381462ab5),
Walk=(0x1b5670b*0x2+0x29554687),Run=(0x146edcc*0x2+0x2a323162),Jump=(0xadbfe4f*0x2+0x17080a78),
Fall=(0x8*0x597ffea+0x2),Swim=(0x2cc010f2-0xaf),SwimIdle=(0x1e*0x17dde7c+0x10),Climb=(0x4e4ffc774-0x4b83fc979),
},
[((_XcE[7]("DXczfDDsczYqeDfbYfeqAqftGAcGcz",(0x3f),5)))]={
Idle=(0x3acb2c238-0x38580a4cb),Idle2=(0x6e6cadc*0x2+0x19641bcf),Idle3=(0x13caddf20-0x107e639f0),
Walk=(0x2731742c-0x130),Run=((657564596+0x9)-0x9),Jump=(0x273e86f6-0xc),
Fall=((657600338+0x1b1)-0x1b1),Swim=(0xcef11fb*0x2+0xd536ff1),SwimIdle=((657557095+0x258)-0x258),Climb=(0x273dcc1c-0x24f),
},
}
local VPLc={
((_XcE[7]("cGGeeccseVDXYDWbefYqGqWtAADGDz",(0x5f),5))),((_XcE[7]("bbXtbzqXVVzstcAzYtetYsAYcAWzWR",(0x1c),1))),((_XcE[7]("WfAcfqGfsA",(0x90),4)) .. (_XcE[7]("fYGRfqfDYb",(0x90),4)) .. (_XcE[7]("sWAzGXsAfc",(0x90),4)) .. (_XcE[7]("WAsczD",(0x90),4))),((_XcE[7]("esesVfRAecqzeXWYReWWYGtDGecbeV",(0x91),2))),
((_XcE[7]("tDcVWcXeWfGWeefeYADRfcYGWtsqzs",(0x4b),4))),((_XcE[7]("VsXqRWbstWeRbADAetqYWqeVRcGGYX",(0x2),4))),((_XcE[7]("GDYDffGGAz",(0xd0),5)) .. (_XcE[7]("cYGsAWfAGR",(0xd0),5)) .. (_XcE[7]("ctAzGzYXfG",(0xd0),5)) .. (_XcE[7]("GDcRcb",(0xd0),5))),((_XcE[7]("scscGGfYzWYfzqbDfRzWRbAWbcRAsc",(0x4),2))),
((_XcE[7]("WcfRAYGYAqsGYYVYzbcDbzsAfWqeRq",(0x8f),4))),((_XcE[7]("eqqzteRecDqbtsbAzWWDDtYRsbAYYY",(0xad),3))),((_XcE[7]("sVDDqeVXtRqcVeGzqbsYbc",(0x4c),3)) .. (_XcE[7]("RADGYzRsXfAcqRGbbDAG",(0x4c),3))),((_XcE[7]("GcYtAYcXDYWbfDXRRWsVqYXsRGbcVz",(0x98),1))),
((_XcE[7]("bXbXfRztqqAebftbsAXbqWVqXGtqbe",(0xda),2))),((_XcE[7]("tRscbcXc",(0x5f),6)) .. (_XcE[7]("sftGbDVs",(0x5f),6)) .. (_XcE[7]("VRzsXqbs",(0x5f),6)) .. (_XcE[7]("tVqzVbXA",(0x5f),6)) .. (_XcE[7]("zqVq",(0x5f),6))),((_XcE[7]("tAXAfzYsWVAfYeGbzXcVcAbqsczqqf",(0x8f),6))),((_XcE[7]("YbbAsczqqVzDqDGXVRtcsDczAVfcbc",(0x5c),3))),
}
local eki1={
Idle=(0x3aa3909b6-0x38bf5222c),Idle2=(0x1e43ea77-0x1d0),Idle3=(0x20282602a-0x1e43e78a0),
Walk=((507777826+0x384)-0x384),Run=(0x77d87fc*0x2+0xf48dbaa),Jump=(0x11*0x1c7c1f1+0x7),
Fall=(0xc*0x285a90d+0x4),Swim=(0x1d*0x10b2dc0+0x1),SwimIdle=(0x1e44304a-0x189),Climb=(0x3c51010*0x2+0x16b9c36c),
}
local _dRzeu={
idle=((_XcE[7]("VzVzbsRV",(0x5d),2))),walk=((_XcE[7]("sRVfVsVV",(0xd5),5))),run=((_XcE[7]("fDADcA",(0x6a),6))),jump=((_XcE[7]("VtbsVAtz",(0x4d),2))),
fall=((_XcE[7]("tzbGqRYc",(0x56),3))),swim=((_XcE[7]("GcDYezee",(0x7),5))),swimidle=((_XcE[7]("tzztVADtqcWVGWRb",(0x99),3))),climb=((_XcE[7]("scVzVtbVzV",(0x28),6))),
}
local _M7a3p=nil
local rzNaG=nil
local function _FJzt()
local _drbVP=hsG.LocalPlayer and hsG.LocalPlayer.Character
local _BSjhh=_drbVP and _drbVP:FindFirstChild(((_XcE[7]("AGYbYDAffXscsD",(0x38),1))))
if _BSjhh~=_M7a3p then
_M7a3p=_BSjhh
rzNaG=nil
end
return _BSjhh
end
local function dDIi()
local gUcf4=hsG.LocalPlayer and hsG.LocalPlayer.Character
local mCYVd=gUcf4 and gUcf4:FindFirstChildOfClass(((_XcE[7]("RftYXGebXADqWRez",(0xbe),6))))
return mCYVd and mCYVd:FindFirstChildOfClass(((_XcE[7]("RAtRXbtDXfebDztc",(0xcb),6)))),mCYVd
end
local function jVv()
local gXw,_Rti=dDIi()
return _Rti and _Rti.RigType==Enum.HumanoidRigType.R6
end
local function VPp7(iCSO,Il4)
local Wmf0R,R6e={},iCSO
while R6e and R6e~=Il4 do
table.insert(Wmf0R,(0x33f-0x33e),R6e.Name)
R6e=R6e.Parent
end
return table.concat(Wmf0R,((_XcE[7]("AY",(0xf1),3))))
end
local function yQZ8y(_w5hro,IH9)
local ovNOC=_w5hro
for cvmVQ in string.gmatch(IH9,((_XcE[7]("YRsscGzbzD",(0x39),6))))do
ovNOC=ovNOC and ovNOC:FindFirstChild(cvmVQ)
if not ovNOC then return nil end
end
return ovNOC
end
local function rf4yB()
if rzNaG then return(((2-1)==0x1))end
local yzt5=_FJzt()
if not yzt5 then return((0x0==0x1))end
rzNaG={}
for PZCWn,_ZhqO in ipairs(yzt5:GetDescendants())do
if _ZhqO:IsA(((_XcE[7]("eqctYVAbAsAszfsRbb",(0x2d),1))))then
rzNaG[VPp7(_ZhqO,yzt5)]=_ZhqO.AnimationId
end
end
return((1<2))
end
local function SazpK()
if not rzNaG then return((0x0==0x1))end
local _o5IyQ=_FJzt()
if not _o5IyQ then return((2<1))end
for _jfW46,q2b46 in pairs(rzNaG)do
local _Mw9=yQZ8y(_o5IyQ,_jfW46)
if _Mw9 and _Mw9:IsA(((_XcE[7]("WDGRWXWYcRcbAbfVff",(0xa),1))))then
pcall(function()_Mw9.AnimationId=q2b46 end)
end
end
return((not(0x1==0x0)))
end
local function Cpe(H92,_xwOf)
local wbL=H92.Parent
while wbL and wbL~=_xwOf do
local RVk9=_dRzeu[string.lower(wbL.Name)]
if RVk9 then
if RVk9==((_XcE[7]("AXcAcqcs",(0x1f),5)))then
if string.find(H92.Name,((_XcE[7]("YcAq",(0x38),3))))then return((_XcE[7]("esRRRRtqet",(0x29),2)))end
if string.find(H92.Name,((_XcE[7]("tbRY",(0x6a),2))))then return((_XcE[7]("bDscsczYbf",(0x71),2)))end
end
return RVk9
end
wbL=wbL.Parent
end
return nil
end
local function _bOmAm(wYsu,dA1N)
for liJ,_YyeX in ipairs(wYsu:GetDescendants())do
if _YyeX:IsA(((_XcE[7]("YYWqWfWAYsGVYVYzYX",(0x9),4))))then dA1N(_YyeX)end
end
end
local function Ow4t()
local _qfO=dDIi()
if not _qfO then return end
for _VvNH,_Rb8 in ipairs(_qfO:GetPlayingAnimationTracks())do
pcall(function()_Rb8:Stop(((0+0xbc)-0xbc))end)
end
end
local function VYLl(eUUy)
local sRKwj={}
local yO5kr=dDIi()
if not yO5kr then
for _LKxd,snx in ipairs(eUUy)do sRKwj[snx]=((1<2))end
return sRKwj,#eUUy
end
local sZ5={}
for j3Bfi,_cGDiU in ipairs(eUUy)do
local _T7l=Instance.new(((_XcE[7]("GWRztqXWDfsReeeAWs",(0x4b),3))))
_T7l.AnimationId=(_XcE[9])({14,1,3,1,12},{((_XcE[7]("sqsGVqVfbzqtqctAtXtRYfYeAR",(0x7c),1)))},_cGDiU)
sZ5[#sZ5+(0xc9-0xc8)]=_T7l
end
for o5P,Evy3 in ipairs(sZ5)do
pcall(function()day:PreloadAsync({Evy3})end)
end
local _VwDky=(0x0-0x0)
for rmU8,_ix6 in ipairs(sZ5)do
local nru5e,YSZM=pcall(function()return yO5kr:LoadAnimation(_ix6)end)
local Nqamk=(((1+1)==0x1))
if nru5e and YSZM then
for _kEcB3=(0x13-0x12),(0x325-0x31b)do
if YSZM.Length>(0x27c-0x27c)then Nqamk=((0x0==0x0))break end
task.wait((0.05*1.0))
end
pcall(function()YSZM:Stop((0x23a-0x23a))end)
pcall(function()YSZM:Destroy()end)
end
sRKwj[eUUy[rmU8]]=Nqamk
if Nqamk then _VwDky=(_XcE[9])({3,1,14,1,7},{(0x280-0x27f)},_VwDky)end
pcall(function()_ix6:Destroy()end)
end
return sRKwj,_VwDky
end
local function Ozb(_NNFxI)
local _oBR,Wahzt={},{}
for cj1z,sLE in pairs(_NNFxI)do
if sLE and not Wahzt[sLE]then
Wahzt[sLE]=(((2-1)==0x1))
_oBR[#_oBR+(0x1da-0x1d9)]=sLE
end
end
local _n4s,_OrIt=VYLl(_oBR)
return _n4s,_OrIt,#_oBR
end
local function TCS(_Qhl,_lJ4j)
local _DPUC=_FJzt()
if not _DPUC or not _Qhl then return(((0x1-0x1)==0x2)),(0xd6-0xd6),(0x2e9-0x2e9)end
local ePy,_PEj=((0+0x13c)-0x13c),(0x0-0x0)
_bOmAm(_DPUC,function(_Dg2pi)
local zuGz=Cpe(_Dg2pi,_DPUC)
local _EX92Z=zuGz and _Qhl[zuGz]
if _EX92Z then
local rmEy=_lJ4j and _lJ4j[_EX92Z]
if rmEy==nil then
local IVMps,P6I=VYLl({_EX92Z})
rmEy=IVMps[_EX92Z]
end
if rmEy then
local orz=pcall(function()_Dg2pi.AnimationId=(_XcE[9])({14,1,3,1,12},{((_XcE[7]("cYfbcAGYGfGWcsYDcsfDcDAtfc",(0x99),2)))},_EX92Z)end)
if orz then ePy=(_XcE[9])({3,1,14,1,7},{(0x29d-0x29c)},ePy)else _PEj=(_XcE[9])({3,1,14,1,7},{(0x94-0x93)},_PEj)end
else
_PEj=(_XcE[9])({3,1,14,1,7},{((1+0x322)-0x322)},_PEj)
end
end
end)
return(((2-1)==0x1)),ePy,_PEj
end
local function _XNH()
Ow4t()
local EXR49=_FJzt()
if EXR49 and EXR49:IsA(((_XcE[7]("tbtfXYXWDsWXDYDRWfcq",(0xe2),2))))then
pcall(function()EXR49.Disabled=((not(0x1==0x0)))end)
task.wait((0.15+0x0))
pcall(function()EXR49.Disabled=((not(0x0==0x0)))end)
end
local o21bo=dDIi()
if not o21bo then return((0x0==0x0))end
for pLn=((1+0x60)-0x60),((14+0x2d4)-0x2d4)do
for _B30,e1CLU in ipairs(o21bo:GetPlayingAnimationTracks())do
if e1CLU.IsPlaying and e1CLU.Length>(0x0-0x0)then return(((0x1+0x0)==0x1))end
end
task.wait((0.1*1.0))
end
return((not(0x0==0x0)))
end
local function klX()
SazpK()
Ow4t()
local _AMe=_FJzt()
if _AMe and _AMe:IsA(((_XcE[7]("fRAsAfAYzVVDzfzXbsRt",(0x60),2))))then
pcall(function()_AMe.Disabled=((not(0x1==0x0)))end)
task.wait((0.15+0x0))
pcall(function()_AMe.Disabled=((0x0==0x1))end)
end
end
local function tkGDP(rrYSC)
Q9UI:Notify({Title=((_XcE[7]("zbXDResWXfRYsztcRG",(0x3),5))),Content=rrYSC,Icon=((_XcE[7]("qq",(0xb6),1))),Duration=(0x6f-0x69)})
end
local _eKuhk=VPLc[(0x293-0x292)]
local R5YoC=BDX4V:Tab({
Title=((_XcE[7]("sqtqqGzztDqXVVeseY",(0xe5),4))),
Icon=((_XcE[7]("qbRXRsRR",(0x2e),2))),
})
R5YoC:Dropdown({
Title=((_XcE[7]("sRsRGbfqzVYtsYbzccVsqRAzRRtRsb",(0xc),2))),
Values=VPLc,
Value=_eKuhk,
Callback=function(pGxVV)
_eKuhk=pGxVV
end,
})
R5YoC:Button({
Title=((_XcE[7]("WXWXRRetGqteWfcbXAYbcfDVfYYcWD",(0x6a),2))),
Callback=function()
if jVv()then
tkGDP(((_XcE[7]("bcVfzDRVYWfeWzszsYGXzsfcYY",(0x47),2)) .. (_XcE[7]("XXYYGcecfcYqDecYsYGqzzsbYD",(0x47),2)) .. (_XcE[7]("YfXAftftDqYRAbWXfczVGfAzzG",(0x47),2)) .. (_XcE[7]("WzXRbtqzVXtsstsVWAfcsAYqsX",(0x47),2)) .. (_XcE[7]("cqWeXYfGGWDecqcXWcfWfYYRVD",(0x47),2))))
return
end
if not rf4yB()then tkGDP(((_XcE[7]("sctAbAzfqAXAVYeftGbeXfDeqX",(0xef),4)) .. (_XcE[7]("tWqtztteebfYcsWeGVGbYqGtYW",(0xef),4))));return end
local CrgS,NPtcF,iH8Z=Ozb(m5y4X[_eKuhk])
if NPtcF==((0+0x24e)-0x24e)then
tkGDP(((_XcE[7]("RGeDGqbV",(0x3f),4)))..iH8Z..((_XcE[7]("zfYWsfbWcGVbqcAqRzRAsebcqqzcXceebbeYtDqeeYDARcVDsYsfbfWWceeYcVAXWbfRcfGDeq",(0x54),2)) .. (_XcE[7]("zsVsczbssYfXzXqRADbAtqzsRcXRVRDseYbDeDtfRseDeGtqYqDGtAcAGVeAfcYDWqcVcDGRsq",(0x54),2))))
return
end
local _pS6C,eaGYA,AoiM=TCS(m5y4X[_eKuhk],CrgS)
if eaGYA==((0+0xea)-0xea)then klX();return end
if not _XNH()then
klX()
tkGDP(((_XcE[7]("RsesWGRcGRWttfYeYAXYGRYGeGcWAVDGAGfVWesscfGDsXssYXVssWctVcse",(0x31),4)) .. (_XcE[7]("qtXfGbRADVDYtGczGbXcccYqeYcGccDWYWAsWWsYfDGDzRsDYeVesAcRVcsG",(0x31),4))))
return
end
Q9UI:Notify({
Title=((_XcE[7]("RzzcsftWzqcGesczcYcWGeGW",(0x3e),1))),
Content=_eKuhk..((_XcE[7]("bXzYGfVtqbfVVRRqAtts",(0x61),3)))..NPtcF..((_XcE[7]("zc",(0x9),6)))..iH8Z..((_XcE[7]("DttWbf",(0xcb),2)))
..(AoiM>(0x291-0x291)and(((_XcE[7]("XGcebYtsVfqXfcqVXWVt",(0x27),3)))..AoiM..((_XcE[7]("sWYbDYeGAWWbDR",(0xe9),5)) .. (_XcE[7]("YAWeeGYteWGbAc",(0xe9),5)) .. (_XcE[7]("WseAYsDYeV",(0xe9),5))))or""),
Icon=((_XcE[7]("VRbqbDbcqD",(0x4c),2))),
Duration=((4+0x194)-0x194),
})
end,
})
R5YoC:Button({
Title=((_XcE[7]("AqefWffYWVeffDqttVzARW",(0xf5),5)) .. (_XcE[7]("GtfWetWzfzDXGGzeXtXV",(0xf5),5))),
Callback=function()
local _mKf=_FJzt()
if not _mKf then tkGDP(((_XcE[7]("sYRqtfVXsfVqXDsXbVDcYAYDWt",(0x8),1)) .. (_XcE[7]("tbtAbXRDbVeDccfzfGzesDVAVG",(0x8),1))));return end
if not SazpK()then
rf4yB()
TCS(eki1,nil)
end
_XNH()
Q9UI:Notify({Title=((_XcE[7]("tcbVbsDDAccGDbcXAc",(0x3a),5))),Content=((_XcE[7]("bVtRecqVezDsRqGqDGtzGDDXXVcscY",(0x17),4))),Icon=((_XcE[7]("zXzXzAVtVb",(0x76),4))),Duration=(0x384-0x381)})
end,
})
R5YoC:Button({
Title=((_XcE[7]("GzYADWYqGD",(0x9e),1)) .. (_XcE[7]("AsWAGceXYe",(0x9e),1)) .. (_XcE[7]("fffYcAWXee",(0x9e),1)) .. (_XcE[7]("GbcbezYeWY",(0x9e),1)) .. (_XcE[7]("cz",(0x9e),1))),
Callback=function()
local dMchs=_FJzt()
if not dMchs then tkGDP(((_XcE[7]("etcqfqGbfYcYWGYbAeWcfRWccq",(0x4e),5)) .. (_XcE[7]("fDfAGcYccsXzsAVRVzVeVbqGRD",(0x4e),5))));return end
rf4yB()
_bOmAm(dMchs,function(_gSum)
pcall(function()_gSum.AnimationId=""end)
end)
Ow4t()
if dMchs:IsA(((_XcE[7]("qDVAVVbRqYqzbXqRqbqq",(0x87),4))))then
pcall(function()dMchs.Disabled=(((0x1+0x0)==0x1))end)
end
Q9UI:Notify({Title=((_XcE[7]("GAfsftGqYtfGWzcYft",(0xd1),5))),Content=((_XcE[7]("VsqVteRXstzVRbbDzeqWbfzY",(0x9a),5)) .. (_XcE[7]("VcqDqXRWsGsGRzzqsGqqbbsb",(0x9a),5))),Icon=((_XcE[7]("cGcccXYYYX",(0x22),5))),Duration=(0x60-0x5d)})
end,
})
R5YoC:Button({
Title=((_XcE[7]("XGcAefYzAGDfYWzt",(0xc7),6)) .. (_XcE[7]("ctXAeAAzcsGVsfce",(0xc7),6)) .. (_XcE[7]("DeXWfDGqWDsRctGA",(0xc7),6))),
Callback=function()
local ehW,_X5hlY,RBl4=Ozb(m5y4X[_eKuhk])
if _X5hlY==RBl4 then
Q9UI:Notify({Title=((_XcE[7]("XXXecAefGDADWecGzRGefqbs",(0xad),6))),Content=(_XcE[9])({3,1,14,1,3,2,14,2,3,3,14,3,12,12,12,12,12},{((_XcE[7]("qbVeAY",(0xd),2))),((_XcE[7]("WD",(0xbb),5))),((_XcE[7]("RzezcVfVcqGbeGAbetRbsW",(0x81),1)) .. (_XcE[7]("AGYqGAAXescADADWfAteRz",(0x81),1)) .. (_XcE[7]("DqcGcqWAeXWqYqeVWz",(0x81),1)))},_eKuhk,_X5hlY,RBl4),Icon=((_XcE[7]("szbXbDbWbc",(0x4d),5))),Duration=((5+0x1ca)-0x1ca)})
elseif _X5hlY==(0x96-0x96)then
Q9UI:Notify({Title=((_XcE[7]("cGcYqbAVzcRcsYbAXDzYqeDq",(0x49),6))),Content=(_XcE[9])({3,1,14,1,3,2,14,2,12,12,12},{((_XcE[7]("WRAGcfXzzz",(0xd9),5))),((_XcE[7]("XWAtcRqWbDtXsWXefzDWGGte",(0x95),3)) .. (_XcE[7]("AeztAtzDcDftVDqeDbDDGGts",(0x95),3)) .. (_XcE[7]("DteGVDttVDqezVfGDGAb",(0x95),3)))},_eKuhk,RBl4),Icon=((_XcE[7]("bV",(0xa8),1))),Duration=(0x54-0x4d)})
else
Q9UI:Notify({Title=((_XcE[7]("fGfYRbsVVctczYqAeDVYReWq",(0x39),6))),Content=(_XcE[9])({3,1,14,1,3,2,14,2,3,3,14,3,12,12,12,12,12},{((_XcE[7]("GXWVqW",(0x4b),3))),((_XcE[7]("AR",(0x31),6))),((_XcE[7]("sYqYWXeYRGGGWWtXDXDYtAWXcYeeGefbDR",(0x28),4)) .. (_XcE[7]("DeeDRsWqeWtzefGRtYcVGqXfcfYReWYsYD",(0x28),4)) .. (_XcE[7]("qqXVWARtGGeAttDVGGXqcqGGeqGsct",(0x28),4)))},_eKuhk,_X5hlY,RBl4),Icon=((_XcE[7]("qDXRXRtsDc",(0xc8),1))),Duration=((6+0x17a)-0x17a)})
end
end,
})
local Ypt=((_XcE[7]("AscVVfAefbqXsAVVtRzfqWez",(0x5f),6)))
local _XWZ={
{Key=((_XcE[7]("VtbtbXVR",(0x1b),6))),Title=((_XcE[7]("zAbXbYVetWWVAWYqceWXeV",(0xd3),5)))},
{Key=((_XcE[7]("VszGzRzG",(0x73),4))),Title=((_XcE[7]("AVADfXzRRzeYfVAW",(0x4d),1)))},
{Key=((_XcE[7]("DVzWsb",(0xd9),3))),Title=((_XcE[7]("VGsYfVGztWtWDq",(0x12),2)))},
{Key=((_XcE[7]("qqVqAtAq",(0xaf),3))),Title=((_XcE[7]("VqqscDXzeeXcDsqX",(0x1c),3)))},
{Key=((_XcE[7]("WeeWeqeD",(0x7),5))),Title=((_XcE[7]("fqRffzeRRDXzcDeb",(0x18),3)))},
{Key=((_XcE[7]("ADcsYcYY",(0x29),5))),Title=((_XcE[7]("ftYXcWcGVctYDAWq",(0x35),4)))},
{Key=((_XcE[7]("tqXttqtcDz",(0xcb),1))),Title=((_XcE[7]("cXsVWWXebcbDqqqeXe",(0x3d),2)))},
}
local yem={Ypt}
for gTe,z3PK1 in ipairs(VPLc)do
yem[#yem+(0x2be-0x2bd)]=z3PK1
end
local _oNfQS={}
for _wrd,LWCa in ipairs(_XWZ)do
_oNfQS[LWCa.Key]=Ypt
end
local RUAN=R5YoC:Section({
Title=((_XcE[7]("WqsWfYGtAVsGYtAtVGczzcbXfqzRze",(0x88),4))),
Opened=(((2-1)==0x1)),
})
for _A98lY,UgTf in ipairs(_XWZ)do
local _abNxy=UgTf.Key
RUAN:Dropdown({
Title=UgTf.Title,
Values=yem,
Value=Ypt,
Callback=function(iaWz)
_oNfQS[_abNxy]=iaWz
end,
})
end
RUAN:Button({
Title=((_XcE[7]("XcXVYfeqGbfX",(0xf5),6)) .. (_XcE[7]("tAeYYYDWesfW",(0xf5),6)) .. (_XcE[7]("tVtbcsXDGVft",(0xf5),6)) .. (_XcE[7]("DfGtfD",(0xf5),6))),
Callback=function()
if jVv()then
tkGDP(((_XcE[7]("VeqtqVeAYeAsXDVXzqbfffDzeWeRDcGtte",(0xc9),3)) .. (_XcE[7]("zcVtqteGtVYcYXqYesbftWzXcWzsRWqtWf",(0xc9),3)) .. (_XcE[7]("bYVGVqYeeGDqqGzqAffffbfWeRAYWRte",(0xc9),3))))
return
end
if not rf4yB()then tkGDP(((_XcE[7]("bGRDXcRVzzzztWsWYResAYcYWDGcDRAcDXeqcb",(0x15),1)) .. (_XcE[7]("DYGfWWcGYefefWtcYDfqGfADAbcYDsWDfRGAXq",(0x15),1))));return end
local qHlxr,EfPW={},(0xbd-0xbd)
for m049,N0GLB in ipairs(_XWZ)do
local _TYcQ=_oNfQS[N0GLB.Key]
local f6V5=m5y4X[_TYcQ]
if f6V5 then
qHlxr[N0GLB.Key]=f6V5[N0GLB.Key]
EfPW=(_XcE[9])({3,1,14,1,7},{(0xcf-0xce)},EfPW)
else
qHlxr[N0GLB.Key]=eki1[N0GLB.Key]
end
end
qHlxr.Idle2=qHlxr.Idle
qHlxr.Idle3=qHlxr.Idle
qHlxr.SwimIdle=qHlxr.Swim
local qC31o,_gbJCg=Ozb(qHlxr)
if _gbJCg==(0x159-0x159)then
tkGDP(((_XcE[7]("WYYfYqWeGfGVccGADWYeGeDVYbGAeeAGGXGb",(0xd9),5)) .. (_XcE[7]("WYAAAYWXGtGqccGsDWYtWAezYbWDesARWXWW",(0xd9),5)) .. (_XcE[7]("WfAAYDWReqGccXeDGfYWDGDGYVDYGcAGDtDt",(0xd9),5)) .. (_XcE[7]("WAYDcGWqGqDbcAWzeDYGDqWqYbWYGe",(0xd9),5))))
return
end
local Vat,jWem,BuD=TCS(qHlxr,qC31o)
if jWem==((0+0xe1)-0xe1)then klX();return end
if not _XNH()then
klX()
tkGDP(((_XcE[7]("ceGXzVfVcsVcAeARqXVtsetqVfzDXcVWqtDDRcXXGqtRXsYfDWeAfGWzcssq",(0xd8),6)) .. (_XcE[7]("cRGXzbccYeVYfAfXqXzGAYtVVsqWXfbAqRDetqqAGbeztXczWqGVfDDDcVsf",(0xd8),6))))
return
end
Q9UI:Notify({
Title=((_XcE[7]("qqYqbVqVtzcXtbXYDetADAXczWcDcf",(0xbf),3))),
Content=EfPW..((_XcE[7]("GfXRbYcceAcXAeWXeGGR",(0x54),1)) .. (_XcE[7]("XtztVfDVYqYXGqAWGA",(0x54),1)))
..(BuD>(0x339-0x339)and(((_XcE[7]("qYeqGDtVDeWzXzDAcYqe",(0x37),4)))..BuD..((_XcE[7]("YDAsWzsscYGXAeAzYYDX",(0x41),2)) .. (_XcE[7]("fbYDWDfYzzGcszzYcs",(0x41),2))))or((_XcE[7]("GDARGsYWWXGcfzXeqtstqsReRYbeVe",(0x9c),1)))),
Icon=((_XcE[7]("fefDAqsssq",(0x56),6))),
Duration=(0x64-0x60),
})
end,
})
end)();
(function()
local gzM=game:GetService(((_XcE[7]("ARAqfWsXzqztVq",(0x4d),1))))
local uyC=gzM.LocalPlayer
local _MZl=((_XcE[7]("DAWADbGAYGcsYs",(0x83),6)) .. (_XcE[7]("ebGDGRYcYRYYft",(0x83),6)) .. (_XcE[7]("GWYqGYYXczcW",(0x83),6)))
local XY40=((_XcE[7]("VDbfVcqDbYqzRqqWeDDD",(0x97),4)) .. (_XcE[7]("tYVYqsbVbGbAqXRDRsDD",(0x97),4)) .. (_XcE[7]("VGbAbbbtqtRzqcRDRsDD",(0x97),4)) .. (_XcE[7]("VebsqqbeqqqeRqqGtqRG",(0x97),4)) .. (_XcE[7]("bWbXbXXYqGRsqt",(0x97),4)))
local _bIj={
RangeMultiplier=(0x16c-0x16b),
SizeMultiplier=(0x189-0x188),
}
local _rMsOR={}
local _Gthhj={}
local XwRA=((_XcE[7]("beXWeAqRWDeRRReAGqttWbYR",(0x1a),4)))
local function GDymJ(HswPj,FFWI)
if FFWI==(0x2ec-0x2eb)then return HswPj end
if typeof(HswPj)==((_XcE[7]("zRzGsYbtVVqe",(0x77),1)))then
return(_XcE[9])({3,1,3,2,4},{},HswPj,FFWI)
end
local bgY2d={}
for UgQW,_gyMz in ipairs(HswPj.Keypoints)do
table.insert(bgY2d,NumberSequenceKeypoint.new(_gyMz.Time,_gyMz.Value*FFWI))
end
return NumberSequence.new(bgY2d)
end
local function nihE(Y7R,Bvrjq)
local _lEbJ=Instance.new(((_XcE[7]("XttWRftzXzXYXeeqWDeteAeDefWVDW",(0xc2),4))))
_lEbJ.Texture=Bvrjq.Texture or XY40
_lEbJ.Color=Bvrjq.Color or ColorSequence.new(Color3.new((0x2da-0x2d9),(0x75-0x74),(0xd-0xc)))
_lEbJ.Size=GDymJ(Bvrjq.Size or NumberSequence.new((0x2ea-0x2e9)),_bIj.SizeMultiplier)
_lEbJ.Transparency=Bvrjq.Transparency or NumberSequence.new(((0+0x5)-0x5))
_lEbJ.Lifetime=Bvrjq.Lifetime or NumberRange.new((0x15b-0x15a),(0x197-0x195))
_lEbJ.Rate=Bvrjq.Rate or(0x8*0x3+0x6)
_lEbJ.Speed=Bvrjq.Speed or NumberRange.new((0xdf-0xde),(0x34c-0x349))
local pho9=Bvrjq.SpreadAngle or Vector2.new((0x870-0x7bc),((180+0x1a8)-0x1a8))
local _q1gH=_bIj.RangeMultiplier
_lEbJ.SpreadAngle=Vector2.new(
math.clamp(pho9.X*_q1gH,((0+0x2f9)-0x2f9),(0x5a0-0x438)),
math.clamp(pho9.Y*_q1gH,(0x0-0x0),(0x1c0-0x58))
)
_lEbJ.Rotation=Bvrjq.Rotation or NumberRange.new((0x0-0x0),(0x8*0x2+0x158))
_lEbJ.RotSpeed=Bvrjq.RotSpeed or NumberRange.new(-(0x8e-0x34),(0xb9a-0xb40))
_lEbJ.Acceleration=Bvrjq.Acceleration or Vector3.new((0x1e6-0x1e6),(0x2a9-0x2a6),(0x302-0x302))
_lEbJ.Drag=Bvrjq.Drag or(0xc4-0xc2)
_lEbJ.LightEmission=Bvrjq.LightEmission or(0x1f0-0x1ef)
_lEbJ.LightInfluence=Bvrjq.LightInfluence or(0x9a-0x9a)
_lEbJ.EmissionDirection=Bvrjq.EmissionDirection or Enum.NormalId.Top
_lEbJ.ZOffset=(0.2*1.0)
_lEbJ.Parent=Y7R
return _lEbJ
end
local function _tRSz0(_Mih,xW2Z,_MDGU,qRF1i)
local _Wq3=Instance.new(((_XcE[7]("VAVYbqbAVGRYRAtbXVRY",(0xeb),6))))
_Wq3.Color=xW2Z
_Wq3.Range=math.clamp((_MDGU or((12+0x13d)-0x13d))*_bIj.RangeMultiplier,(0.1*1.0),(0x16*0x2+0x10))
_Wq3.Brightness=qRF1i or(0x1b9-0x1b7)
_Wq3.Shadows=(((0x1-0x1)==0x2))
_Wq3.Parent=_Mih
return _Wq3
end
local function jGIV0(EBpf,y2L,_kQQQA,Ohxx,PDO)
local _TdZbA=Instance.new(((_XcE[7]("sVAAsXzVzfVbVGbtzf",(0x21),6))))
_TdZbA.Adornee=EBpf
_TdZbA.FillColor=_kQQQA
_TdZbA.OutlineColor=Ohxx or _kQQQA
_TdZbA.FillTransparency=PDO or(0.5+0x0)
_TdZbA.OutlineTransparency=(0x13d-0x13d)
_TdZbA.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
_TdZbA.Parent=y2L
return _TdZbA
end
local function ljXpv()
return ColorSequence.new({
ColorSequenceKeypoint.new((0.0*1.0),Color3.fromRGB(((255+0x281)-0x281),(0x1b*0x2+0x6),((60+0x11a)-0x11a))),
ColorSequenceKeypoint.new((0.2+0x0),Color3.fromRGB((0x1c1-0xc2),((180+0xf1)-0xf1),(0x1b9-0x1b9))),
ColorSequenceKeypoint.new((0.4+0x0),Color3.fromRGB((0x339-0x23a),(0xf*0x11+0x0),(0x139-0xfd))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x21c-0x1e0),(0x14eb-0x13ec),(0xa1-0x29))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x341-0x305),(0x148-0x94),(0x49*0x2+0x6d))),
ColorSequenceKeypoint.new((1.0*1.0),Color3.fromRGB((0x4*0x32+0x0),(0x14*0x4+0x0),(0x3*0x55+0x0))),
})
end
local QRT={}
local function _weO(_NHz,Funv7)
Funv7=Funv7 or{}
return function(Hodg)
nihE(Hodg,{
Color=ColorSequence.new(_NHz),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x269-0x269),Funv7.Size or(0.8+0x0)),
NumberSequenceKeypoint.new((0xef-0xee),(0x95-0x95)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),Funv7.StartAlpha or(0.1*1.0)),
NumberSequenceKeypoint.new(((1+0xa1)-0xa1),(0x145-0x144)),
}),
Lifetime=Funv7.Lifetime or NumberRange.new((0x1fd-0x1fc),(0x147-0x145)),
Rate=Funv7.Rate or(0x38c-0x35a),
Speed=Funv7.Speed or NumberRange.new((0x2*0x1+0x1),(0x95-0x8e)),
Acceleration=Funv7.Acceleration or Vector3.new((0x145-0x145),((8+0x36)-0x36),(0x0-0x0)),
Drag=Funv7.Drag or(0x28f-0x28d),
})
if Funv7.Light~=(((0x1-0x1)==0x2))then
_tRSz0(Hodg,_NHz,Funv7.Range or(0x2*0x2+0x8),Funv7.Brightness or(0x2*0x1+0x0))
end
end
end
local function _KqW(NCD,rMAz,_zzq)
return function(lX4)
_tRSz0(lX4,NCD,rMAz or(0xd*0x1+0x3),_zzq or(0x27-0x24))
nihE(lX4,{
Color=ColorSequence.new(NCD),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x11e-0x11e),(1.6*1.0)),
NumberSequenceKeypoint.new(((1+0x143)-0x143),(0x285-0x285)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x243-0x243),(0.6*1.0)),
NumberSequenceKeypoint.new((0x181-0x180),(0x4-0x3)),
}),
Lifetime=NumberRange.new((0.6+0x0),(1.2+0x0)),
Rate=((22+0x123)-0x123),
Speed=NumberRange.new((0.3*1.0),(1.2*1.0)),
Acceleration=Vector3.new((0x251-0x251),(0.5+0x0),(0x13f-0x13f)),
Drag=((8+0x254)-0x254),
})
end
end
QRT[((_XcE[7]("tYVfzctDAXYDDAYXfseWYzAD",(0x39),5)))]=_weO(Color3.fromRGB((0x74*0x2+0x17),(0x302-0x276),(0xaa-0xaa)))
QRT[((_XcE[7]("fRqGRXzzXAqzzXRAXesVqDXz",(0xfd),5)))]=_weO(Color3.fromRGB(((170+0x19f)-0x19f),(0x532-0x4ec),(0x1a3-0xa4)))
QRT[((_XcE[7]("qqVfAcRXbfzsqYXYVqeVDbbe",(0xd7),2)))]=_weO(Color3.fromRGB((0x25da-0x24db),(0x24*0x5+0x23),(0x0-0x0)))
QRT[((_XcE[7]("GRcGzYcVAGbDscfcRRzbzVXs",(0x6f),6)))]=_weO(Color3.fromRGB((0x0-0x0),(0x24*0x2+0x4e),((255+0x2a0)-0x2a0)))
QRT[((_XcE[7]("AscWWDsbfWGYAeVecssssGft",(0x2b),2)))]=_weO(Color3.fromRGB((0x102-0x102),((255+0x20)-0x20),(0x30*0x2+0x18)))
QRT[((_XcE[7]("eGGccWDDAccDWDfbseGWAXzD",(0x6e),4)))]=_weO(Color3.fromRGB((0x15*0xc+0x3),(0x4*0xc+0x2),((50+0x285)-0x285)))
QRT[((_XcE[7]("YsWWXDcbGWeYYeAeWsstfqGt",(0x5b),2)))]=_weO(Color3.fromRGB((0x153-0x54),(0xd2-0x69),(0x16*0x8+0x4)))
QRT[((_XcE[7]("eWtVGbsGXYAVfWtfWRqDqYRq",(0x35),3)))]=_weO(Color3.fromRGB((0x217-0x217),(0x44*0x2+0x77),(0x2b0-0x1ca)))
QRT[((_XcE[7]("GtWstAYDGseVGXcfDtcYYAWf",(0x65),2)))]=function(pCuj)
nihE(pCuj,{
Color=ljXpv(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x81-0x81),(0.9*1.0)),
NumberSequenceKeypoint.new(((1+0x64)-0x64),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x324-0x324),(0.1*1.0)),
NumberSequenceKeypoint.new((0x2bb-0x2ba),(0xe9-0xe8)),
}),
Lifetime=NumberRange.new((0x376-0x375),(0x1d5-0x1d3)),
Rate=((60+0x8c)-0x8c),
Speed=NumberRange.new((0x2*0x1+0x1),(0xe0-0xd9)),
Acceleration=Vector3.new((0x0-0x0),(0xe8-0xe0),(0x0-0x0)),
Drag=(0x2*0x1+0x0),
})
_tRSz0(pCuj,Color3.fromRGB((0x24*0x7+0x3),(0x24*0x7+0x3),(0x68*0x2+0x2f)),(0xfc-0xee),(0x2*0x1+0x0))
end
QRT[((_XcE[7]("RfteGRRcAXYXWeARcDDWGVtG",(0xea),3)))]=_KqW(Color3.fromRGB((0x41*0x2+0x7d),((255+0x2ae)-0x2ae),((255+0xe0)-0xe0)),(0x5*0x3+0x3),(0x9c-0x98))
QRT[((_XcE[7]("cecGDRADsqWGfRzRGczbsWcq",(0x3e),2)))]=_KqW(Color3.fromRGB((0x7f8-0x6f9),(0x1d*0x5+0x5),(0x24f-0x24f)),((16+0x2e5)-0x2e5),(0x53-0x50))
QRT[((_XcE[7]("bAqYWVqfRbGYDVXVcWWtGeAq",(0xea),6)))]=_KqW(Color3.fromRGB((0x3e*0x2+0x2e),(0x1b*0x2+0x10),((255+0x353)-0x353)),(0x3*0x5+0x1),((3+0x294)-0x294))
QRT[((_XcE[7]("bfcsqRDRGXeADescADessVDb",(0xe2),3)))]=_KqW(Color3.fromRGB((0x1c0-0x1c0),(0x203-0x16d),(0x3fc-0x2fd)),((16+0x177)-0x177),(0x5a-0x57))
QRT[((_XcE[7]("YRcVVecqcDqVzeAetsqsqRXW",(0x64),6)))]=_KqW(Color3.fromRGB(((0+0x27c)-0x27c),(0x195-0x96),(0x14*0x2+0x50)),((16+0x15d)-0x15d),(0x2*0x1+0x1))
QRT[((_XcE[7]("fzffqqAsARRfbqzqXYbAtsDt",(0x48),6)))]=_KqW(Color3.fromRGB((0x26d9-0x25da),(0x672-0x640),(0x60e-0x5dc)),(0x1f0-0x1e0),((3+0x314)-0x314))
QRT[((_XcE[7]("AsAcRbAAsqtcqbVbeGbfRVWX",(0x39),6)))]=_KqW(Color3.fromRGB(((0+0xfa)-0xfa),(0x68*0x2+0x2f),(0xf*0xf+0x5)),(0x8*0x2+0x0),(0x3*0x1+0x0))
QRT[((_XcE[7]("sqbzqWzstqqDVVeXeebseVeG",(0xe5),4)))]=function(ml1)
local AyrMD=_tRSz0(ml1,Color3.fromRGB((0x15*0xc+0x3),(0x241-0x241),((0+0x17f)-0x17f)),(0xb*0x1+0x7),(0x50-0x4c))
nihE(ml1,{
Color=ljXpv(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x1e9-0x1e9),(1.6+0x0)),
NumberSequenceKeypoint.new((0x2c1-0x2c0),(0x2b-0x2b)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x272-0x272),(0.6*1.0)),
NumberSequenceKeypoint.new((0x12-0x11),(0xc9-0xc8)),
}),
Lifetime=NumberRange.new((0.6*1.0),(1.2*1.0)),
Rate=((22+0x79)-0x79),
Speed=NumberRange.new((0.3+0x0),(1.2+0x0)),
Drag=((8+0x87)-0x87),
})
task.spawn(function()
local Dy8=(0x0-0x0)
while ml1.Parent do
Dy8=(_XcE[9])({3,1,14,1,7,14,2,5},{(0.01*1.0),(0x10c-0x10b)},Dy8)
AyrMD.Color=Color3.fromHSV(Dy8,(0xab-0xaa),(0x2a2-0x2a1))
task.wait((0.05*1.0))
end
end)
end
QRT[((_XcE[7]("GGceAcGqcqAcWcYfAcWXWGGb",(0xd0),5)))]=function(Q3pka)
nihE(Q3pka,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x350)-0x350),Color3.fromRGB((0x15ea-0x14eb),((240+0x164)-0x164),(0x185-0xef))),
ColorSequenceKeypoint.new((0.4*1.0),Color3.fromRGB((0x1ae5-0x19e6),(0x14f-0xc3),(0xeb-0xeb))),
ColorSequenceKeypoint.new((0x12-0x11),Color3.fromRGB((0xf*0x2+0x64),(0x17c-0x168),(0x19b-0x19b))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x2c3-0x2c3),(1.8*1.0)),
NumberSequenceKeypoint.new(((1+0x2bb)-0x2bb),((0+0xde)-0xde)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0xc7)-0xc7),(0.15+0x0)),
NumberSequenceKeypoint.new((0x284-0x283),((1+0x1b9)-0x1b9)),
}),
Lifetime=NumberRange.new((0.6+0x0),(1.1*1.0)),
Rate=(0x26*0x2+0xe),
Speed=NumberRange.new((0x2*0x1+0x0),(0x175-0x170)),
SpreadAngle=Vector2.new((0x1c2-0x1a9),(0x6*0x2+0xd)),
Acceleration=Vector3.new((0x0-0x0),(0x5*0x2+0x2),(0x285-0x285)),
Drag=(0x83-0x82),
})
_tRSz0(Q3pka,Color3.fromRGB((0xef1-0xdf2),(0xd20-0xca8),(0x2b-0x2b)),(0x10*0x1+0x4),(0x1e3-0x1de))
end
QRT[((_XcE[7]("AssttsbYzRXYbWqbDDtDqeGs",(0x2c),6)))]=function(EaW)
nihE(EaW,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x153)-0x153),Color3.fromRGB(((255+0x22b)-0x22b),(0xb*0x17+0x2),((255+0x8f)-0x8f))),
ColorSequenceKeypoint.new((0xcc-0xcb),Color3.fromRGB((0x2cd-0x255),((200+0x2c9)-0x2c9),(0x1c*0x9+0x3))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x2f6-0x2f6),(0.9+0x0)),
NumberSequenceKeypoint.new((0x19-0x18),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x270-0x270),(0.2*1.0)),
NumberSequenceKeypoint.new((0xdd-0xdc),(0x24-0x23)),
}),
Lifetime=NumberRange.new((0x201-0x200),(0x1d6-0x1d4)),
Rate=((45+0x218)-0x218),
Speed=NumberRange.new((0x2fb-0x2fa),((3+0x1ad)-0x1ad)),
Acceleration=Vector3.new((0x0-0x0),-(0x1ea-0x1e8),(0xd1-0xd1)),
Drag=((3+0x35d)-0x35d),
})
_tRSz0(EaW,Color3.fromRGB((0x1180-0x10f4),(0x12*0x2+0xae),(0x2dd-0x1de)),(0x280-0x270),(0xae-0xab))
end
QRT[((_XcE[7]("eAtebRzfbXWXRetqVDAWzVqG",(0x2a),3)))]=function(u98)
nihE(u98,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x265)-0x265),Color3.fromRGB((0x26*0x6+0x1b),(0x5*0x33+0x0),(0x10ef-0xff0))),
ColorSequenceKeypoint.new((0.5*1.0),Color3.fromRGB((0x1a*0x5+0xa),((200+0x28b)-0x28b),(0xd*0x2+0xe5))),
ColorSequenceKeypoint.new(((1+0x2e)-0x2e),Color3.fromRGB(((60+0x144)-0x144),(0x6*0x14+0x0),(0xa*0x2+0xeb))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0xb8-0xb8),(1.2+0x0)),
NumberSequenceKeypoint.new((0x293-0x292),(0x23b-0x23b)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0x2c1-0x2c1)),
NumberSequenceKeypoint.new((0x302-0x301),(0x12e-0x12d)),
}),
Lifetime=NumberRange.new((0.15+0x0),(0.4+0x0)),
Rate=(0x1a*0x4+0x10),
Speed=NumberRange.new((0x2*0x2+0x2),((14+0x345)-0x345)),
Acceleration=Vector3.new((0x2aa-0x2aa),((0+0xa5)-0xa5),(0x22f-0x22f)),
Drag=((4+0x230)-0x230),
RotSpeed=NumberRange.new(-(0x1518-0x13b0),(0xd*0x1b+0x9)),
})
_tRSz0(u98,Color3.fromRGB((0x528-0x4b0),(0x1a*0x6+0x18),(0x33*0x2+0x99)),(0x13*0x1+0x1),(0x3*0x1+0x2))
end
QRT[((_XcE[7]("DWfcfGWWsAzsGRsYAfYtVAbt",(0x7c),4)))]=function(_abp)
nihE(_abp,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x2c3)-0x2c3),Color3.fromRGB((0x321-0x222),(0x38*0x2+0x8f),(0xf78-0xe9c))),
ColorSequenceKeypoint.new((0x13-0x12),Color3.fromRGB((0x1cb-0x117),(0x2*0x6e+0x0),(0x48*0x2+0x6f))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x1ec-0x1ec),(0.4*1.0)),
NumberSequenceKeypoint.new((0.5+0x0),(1.0+0x0)),
NumberSequenceKeypoint.new((0x35c-0x35b),(0xb9-0xb9)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x13f-0x13f),(0xe7-0xe7)),
NumberSequenceKeypoint.new((0.5+0x0),(0.2*1.0)),
NumberSequenceKeypoint.new(((1+0x80)-0x80),(0x20a-0x209)),
}),
Lifetime=NumberRange.new((0.8*1.0),(1.8*1.0)),
Rate=(0x7ee-0x7a8),
Speed=NumberRange.new((0.5*1.0),(0x2*0x1+0x0)),
Acceleration=Vector3.new(((0+0x233)-0x233),(0xe-0xc),(0x0-0x0)),
Drag=(0x2*0x2+0x0),
})
_tRSz0(_abp,Color3.fromRGB(((255+0xa9)-0xa9),(0xc*0x15+0x3),(0x5*0x2+0xbe)),((12+0x130)-0x130),((2+0x297)-0x297))
end
QRT[((_XcE[7]("zszAYAsRDAVYctbsccfXzVYW",(0xab),3)))]=function(_VK2OX)
nihE(_VK2OX,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1f1-0x1f1),Color3.fromRGB(((60+0x309)-0x309),(0xe*0x2+0x20),(0xf*0x2+0x28))),
ColorSequenceKeypoint.new((0x11-0x10),Color3.fromRGB((0x8*0x1+0x7),(0xb*0x1+0x4),(0x216-0x202))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x13-0x13),(1.2*1.0)),
NumberSequenceKeypoint.new((0x31d-0x31c),(3.5*1.0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x4b-0x4b),(0.4*1.0)),
NumberSequenceKeypoint.new((0x12-0x11),((1+0x284)-0x284)),
}),
Lifetime=NumberRange.new((1.5*1.0),(2.5*1.0)),
Rate=(0x10f-0xf1),
Speed=NumberRange.new((0x49-0x48),(2.5*1.0)),
Acceleration=Vector3.new((0x2a5-0x2a5),((4+0x20e)-0x20e),(0xda-0xda)),
Drag=(0x2*0x1+0x1),
LightEmission=(0x2b6-0x2b6),
})
end
QRT[((_XcE[7]("tGbVbRtVsbYWDRcRYWDqAzYt",(0x37),5)))]=function(KSC)
nihE(KSC,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x336-0x336),Color3.fromRGB((0x3e9-0x371),(0x17*0xb+0x2),(0x4d*0x2+0x42))),
ColorSequenceKeypoint.new((0x130-0x12f),Color3.fromRGB((0x37d-0x37d),(0x131-0x91),(0x27*0x3+0x3))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x2e5-0x2e5),(1.4+0x0)),
NumberSequenceKeypoint.new(((1+0xd1)-0xd1),((0+0x2c7)-0x2c7)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x3f-0x3f),(0.5*1.0)),
NumberSequenceKeypoint.new((0x20-0x1f),(0x298-0x297)),
}),
Lifetime=NumberRange.new((1.2*1.0),(2.2+0x0)),
Rate=(0x2b3-0x29a),
Speed=NumberRange.new((0.5*1.0),(1.5+0x0)),
Acceleration=Vector3.new((0x155-0x155),(0x51-0x4e),(0x33f-0x33f)),
Drag=(0x2*0x2+0x1),
})
_tRSz0(KSC,Color3.fromRGB((0xb40-0xaf0),(0xdf2-0xcf3),(0x15*0x9+0xb)),(0x7*0x2+0x2),((3+0x195)-0x195))
end
QRT[((_XcE[7]("ffWcGbzXXtqezARstesRXWRW",(0x7a),5)))]=function(_qQti)
nihE(_qQti,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x26b-0x26b),Color3.fromRGB((0x3a9-0x2aa),(0x32*0x2+0x5a),((220+0x1c1)-0x1c1))),
ColorSequenceKeypoint.new((0x370-0x36f),Color3.fromRGB((0x16*0x2+0xd3),(0x1d*0x2+0x3e),((180+0x39)-0x39))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x209-0x209),(0.6*1.0)),
NumberSequenceKeypoint.new((0x1fd-0x1fc),(0.3*1.0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.1*1.0)),
NumberSequenceKeypoint.new(((1+0x8f)-0x8f),(0x16-0x15)),
}),
Lifetime=NumberRange.new(((2+0x369)-0x369),(3.5*1.0)),
Rate=((30+0x242)-0x242),
Speed=NumberRange.new((0.5*1.0),(1.5+0x0)),
Acceleration=Vector3.new((0x0-0x0),-(0x48-0x45),(0x0-0x0)),
Drag=(0x370-0x36f),
})
end
QRT[((_XcE[7]("XRzfsXXGzDbAtbVYzYtRYqcR",(0x30),5)))]=function(ObYMy,p1Hx)
jGIV0(p1Hx,ObYMy.Parent,Color3.fromRGB((0x8*0x1f+0x7),(0x1d2-0xfb),(0x7c-0x7c)),Color3.fromRGB((0x16*0xb+0xd),(0x13ec-0x12ed),((180+0x182)-0x182)),(0.45*1.0))
_tRSz0(ObYMy,Color3.fromRGB(((255+0x2a7)-0x2a7),(0x207-0x130),(0x17b-0x17b)),(0x7*0x2+0x0),(0x12d-0x12b))
end
QRT[((_XcE[7]("tfftAfeeYWAAcseXeXAtGARt",(0x6b),1)))]=function(NJa,KgU64)
local Umd5=jGIV0(KgU64,NJa.Parent,Color3.fromRGB((0x2ae-0x2ae),(0x112-0x13),((255+0x1ba)-0x1ba)),Color3.fromRGB((0x4*0x3f+0x3),(0x1cd-0x1cd),(0x5b*0x2+0x49)),(0.5*1.0))
task.spawn(function()
local x6J=(0x286-0x286)
while Umd5.Parent do
x6J=(_XcE[9])({3,1,14,1,7,14,2,5},{(0.01*1.0),((1+0x9e)-0x9e)},x6J)
Umd5.FillColor=Color3.fromHSV(x6J,((1+0x27b)-0x27b),(0xa-0x9))
Umd5.OutlineColor=Color3.fromHSV((x6J+(0.5+0x0))%(0x1f-0x1e),(0x20-0x1f),(0x11-0x10))
task.wait((0.05+0x0))
end
end)
_tRSz0(NJa,Color3.fromRGB((0x14a-0x14a),(0x445-0x346),(0x21*0x7+0x18)),(0x62-0x54),(0x2*0x1+0x0))
end
QRT[((_XcE[7]("tGfAAbGGftAecbGVeYfDGRRA",(0x6f),1)))]=function(_NY5A)
nihE(_NY5A,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x23*0x2+0x46),((60+0x31d)-0x31d),(0x1b*0x2+0xc9))),
ColorSequenceKeypoint.new((0x314-0x313),Color3.fromRGB(((40+0x2fe)-0x2fe),(0x280-0x280),((80+0x190)-0x190))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(1.6+0x0)),
NumberSequenceKeypoint.new((0x24d-0x24c),(0x28e-0x28e)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.2*1.0)),
NumberSequenceKeypoint.new((0x89-0x88),((1+0x1ba)-0x1ba)),
}),
Lifetime=NumberRange.new((1.2*1.0),(2.2*1.0)),
Rate=(0x6e-0x37),
Speed=NumberRange.new((0x1c0-0x1be),(0x5*0x1+0x0)),
Acceleration=Vector3.new((0x206-0x206),-(0x3*0x1+0x1),(0x2ac-0x2ac)),
Drag=(0x3*0x1+0x0),
})
_tRSz0(_NY5A,Color3.fromRGB((0x3d*0x2+0x12),(0x1e*0x2+0x0),(0x4d*0x2+0x65)),(0x276-0x264),(0x38-0x34))
end
QRT[((_XcE[7]("eVRRVGeeXVqzDGeVRqeDGsteWfWzes",(0x93),2)))]=function(zfxi)
nihE(zfxi,{
Color=ljXpv(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x181)-0x181),(1.0*1.0)),
NumberSequenceKeypoint.new((0x32c-0x32b),(0xb0-0xb0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x1e3-0x1e3),(0x1c9-0x1c9)),
NumberSequenceKeypoint.new(((1+0x1a1)-0x1a1),(0x31-0x30)),
}),
Lifetime=NumberRange.new((1.5*1.0),(2.5*1.0)),
Rate=((80+0x1fc)-0x1fc),
Speed=NumberRange.new((0x2*0x2+0x0),(0x168-0x15f)),
Acceleration=Vector3.new((0x0-0x0),((3+0x21e)-0x21e),(0x21f-0x21f)),
Drag=(0x1c7-0x1c6),
})
_tRSz0(zfxi,Color3.fromRGB((0x25*0x6+0x21),(0x185-0x86),(0x18*0xa+0xf)),(0x54-0x44),((3+0x317)-0x317))
end
local g39E={
((_XcE[7]("teRVVzXGtVbqXsWsqeDfDRRA",(0xb3),2))),((_XcE[7]("tzeXYeXfWXfRGDDDszYccAzG",(0xc3),6))),((_XcE[7]("WfebRRDqqqRAAezcGDAsfbcb",(0xb2),3))),((_XcE[7]("btDseGqRWDeRRReAGqttWbYR",(0x1a),4))),((_XcE[7]("sVtbXqRtbeztXsbefADRYfYt",(0xd),1))),((_XcE[7]("ctAYbcAbzYRWVfsfXtbDRWDs",(0x4e),6))),((_XcE[7]("qRtGWYtVeGYDDcXcfReAYzAA",(0xdf),6))),((_XcE[7]("qRDtWtRRGDDRtRDAYqXtGbcR",(0x2a),4))),
((_XcE[7]("AsztRXscbtXqqAbeDsRWXXWe",(0x34),6))),
((_XcE[7]("RRRezVXtezVetVDVbWtYDXRs",(0xc1),2))),((_XcE[7]("VczXVeqYzfbeDeARfWGscsWD",(0x27),1))),((_XcE[7]("XzVXbGtRsbbRtzsqAXDcfzfs",(0xb3),5))),((_XcE[7]("GVcGAXtezAYscfcqVcVbteVt",(0x57),3))),((_XcE[7]("ebetqsWqWARtDsYsteDeWbXf",(0x93),2))),((_XcE[7]("DqDXRzGRYstXWzczXDYtGReA",(0x82),2))),((_XcE[7]("GWYXzcYDYfbXscfcRRsezYXz",(0x6f),6))),
((_XcE[7]("tttDVbeXDVbDtYDbqGDzeqtb",(0xb0),2))),
((_XcE[7]("WAfsVRqtAXXADetcYDAbYbzb",(0x92),3))),((_XcE[7]("sqzWXqRsVDDsqfRXWcXcRYYq",(0x18),6))),((_XcE[7]("sqRXqszRtcRzVqeXRYbqeWDY",(0xe9),4))),((_XcE[7]("AWezeDAtDReqfbDsWfftXcXW",(0x70),5))),((_XcE[7]("YAADGVsbVtYDsRbRccbGzeAz",(0x1e),2))),((_XcE[7]("ebGqRReXDfteWbcfXAGsGGDt",(0x7d),2))),((_XcE[7]("ectDYWebDXftGXDDsscVcVzD",(0xc4),6))),
((_XcE[7]("RqbXbVXfssYfetYDYcWYezes",(0x35),1))),((_XcE[7]("VYXfeYbYDsXRqWecWRRfecDf",(0x11),4))),((_XcE[7]("XYzffseWYDfDWsWbGGAeWtWf",(0x5e),1))),((_XcE[7]("cbsszDcAbbzefAVDqfssbcRAsfqqXc",(0xb4),4))),
}
local function MBC()
local cXm=uyC.Character
if cXm and cXm:FindFirstChild(((_XcE[7]("VVbXqeVq",(0x1b),6)) .. (_XcE[7]("VRbbqVqW",(0x1b),6)) .. (_XcE[7]("bRbDqVVf",(0x1b),6)) .. (_XcE[7]("bRbYbqVY",(0x1b),6))))then
return cXm
end
return nil
end
local function _zaUJa(_aZfZ)
local _P6Y1w=_aZfZ:FindFirstChild(_MZl)
if not _P6Y1w then
_P6Y1w=Instance.new(((_XcE[7]("qVDeetGDGRGz",(0xee),1))))
_P6Y1w.Name=_MZl
_P6Y1w.Parent=_aZfZ
end
return _P6Y1w
end
local function BnN(_vwVj1,_ggDe,_mAV5h)
local zGE=Instance.new(((_XcE[7]("tDRcRzRq",(0xb5),4))))
zGE.Name=((_XcE[7]("eVXYetGDeAWXWYGVGDfz",(0xd2),2)))
zGE.Size=Vector3.new((0.2*1.0),(0.2+0x0),(0.2+0x0))
zGE.Transparency=(0x7-0x6)
zGE.CanCollide=(((0x1-0x1)==0x2))
zGE.CanTouch=(((0x1-0x1)==0x2))
zGE.CanQuery=(((0x1-0x1)==0x2))
zGE.Massless=((0x0==0x0))
zGE.CFrame=_mAV5h.CFrame
zGE.Parent=_vwVj1
local DK8=Instance.new(((_XcE[7]("ReqAqcRWesRDRARAtbtWesXcXcXY",(0xab),4))))
DK8.Part0=zGE
DK8.Part1=_mAV5h
DK8.Parent=zGE
return zGE
end
local function NwQV4(uOdj)
local Ieq=MBC()
if not Ieq then
Q9UI:Notify({
Title=((_XcE[7]("tesqzetVVtYR",(0x37),5))),
Content=((_XcE[7]("ADRYzDWcXGtAXYXtAVzVGRYRfXYs",(0xb1),3)) .. (_XcE[7]("cAYWXeDWzYqfzDfsbbcqfsbXzbqq",(0xb1),3)) .. (_XcE[7]("seAebcGYXcDeDAVzeXRVGzDVftGq",(0xb1),3))),
Icon=((_XcE[7]("DAGsYVYc",(0x9e),6)) .. (_XcE[7]("WbGbGXYX",(0x9e),6)) .. (_XcE[7]("WzGAGRet",(0x9e),6)) .. (_XcE[7]("DAGqGzYR",(0x9e),6)) .. (_XcE[7]("WYGtGDYc",(0x9e),6))),
Duration=(0x71-0x6e),
})
return((not(0x0==0x0)))
end
local r7mfZ=Ieq:FindFirstChild(((_XcE[7]("bRsczWVGVbVXbVbY",(0x79),4)) .. (_XcE[7]("VGzbzezeqzbRVDVY",(0x79),4))))
local _U1qzY=_zaUJa(Ieq)
if _rMsOR[uOdj]then
_rMsOR[uOdj]:Destroy()
_rMsOR[uOdj]=nil
end
local Dky=Instance.new(((_XcE[7]("bfGYAcqWWGqW",(0xd1),3))))
Dky.Name=(_XcE[9])({14,1,3,1,12},{((_XcE[7]("VWbzbD",(0x48),5)))},uOdj)
Dky.Parent=_U1qzY
local clqGr=BnN(Dky,Ieq,r7mfZ)
local _wWda=QRT[uOdj]
if _wWda then
local Jkz,_UjUc=pcall(_wWda,clqGr,Ieq,r7mfZ)
if not Jkz then
warn(((_XcE[7]("GebVXbstqeVGbY",(0xf),1)) .. (_XcE[7]("sqRAXsRWbWVWYe",(0xf),1)) .. (_XcE[7]("YbbsRXbeqWzDVA",(0xf),1)) .. (_XcE[7]("stXVXeRqzGsXWA",(0xf),1))),_UjUc)
end
end
_rMsOR[uOdj]=Dky
return(((2-1)==0x1))
end
local function ZdxWr(bJWC)
local y39=_rMsOR[bJWC]
if y39 then
y39:Destroy()
_rMsOR[bJWC]=nil
return((not(0x1==0x0)))
end
return(((0x1-0x1)==0x2))
end
local function qnS()
local vLbll=uyC.Character
if not vLbll then
_rMsOR={}
return
end
local dmM=vLbll:FindFirstChild(_MZl)
if dmM then
dmM:Destroy()
end
_rMsOR={}
end
local function KDQI()
local _vOB=MBC()
if not _vOB then return end
local _QBJV3={}
for DPvl in pairs(_rMsOR)do
table.insert(_QBJV3,DPvl)
end
if#_QBJV3==(0x2a2-0x2a2)then return end
local _iIt=_vOB:FindFirstChild(((_XcE[7]("ActtVVGf",(0xc5),3)) .. (_XcE[7]("WcVtebcY",(0xc5),3)) .. (_XcE[7]("WYqtebzA",(0xc5),3)) .. (_XcE[7]("WYDXtbbA",(0xc5),3))))
local bV1j=_zaUJa(_vOB)
for v2zdQ,hL1 in ipairs(_QBJV3)do
if _rMsOR[hL1]then
_rMsOR[hL1]:Destroy()
_rMsOR[hL1]=nil
end
local idHz1=Instance.new(((_XcE[7]("GtYWcVczcRsR",(0xad),2))))
idHz1.Name=(_XcE[9])({14,1,3,1,12},{((_XcE[7]("zRsest",(0x57),4)))},hL1)
idHz1.Parent=bV1j
local x4m=BnN(idHz1,_vOB,_iIt)
local _cim=QRT[hL1]
if _cim then
pcall(_cim,x4m,_vOB,_iIt)
end
_rMsOR[hL1]=idHz1
end
end
local function LmpiP()
local fHk={}
for DDd in pairs(_rMsOR)do
table.insert(fHk,DDd)
end
if#fHk==(0x21d-0x21d)then
return((_XcE[7]("VVXtXV",(0x4),4)))
end
table.sort(fHk)
return table.concat(fHk,((_XcE[7]("GDtbsG",(0xca),3))))
end
local ZRo=BDX4V:Tab({
Title=((_XcE[7]("GAGDtAWbcWebYefADeYYcbGs",(0x64),2))),
Icon=((_XcE[7]("fRADzczcsDbDVcqe",(0x5c),1))),
})
local dpo=nil
local function _Z4Ac1()
if next(_rMsOR)==nil then return end
if dpo then
task.cancel(dpo)
end
dpo=task.delay((0.25*1.0),function()
dpo=nil
KDQI()
end)
end
ZRo:Dropdown({
Title=((_XcE[7]("XWWfGRDV",(0x82),2)) .. (_XcE[7]("ceezYtfc",(0x82),2)) .. (_XcE[7]("cDcbeDGc",(0x82),2)) .. (_XcE[7]("XGcAfAec",(0x82),2)) .. (_XcE[7]("YtfG",(0x82),2))),
Values=g39E,
Value=((_XcE[7]("cbADbWAszDRXVGsGXbVcqteY",(0x51),6))),
Callback=function(skZ)
XwRA=skZ
end,
})
ZRo:Slider({
Title=((_XcE[7]("VzbszRXDsXscDsfXccGqcAeb",(0x2c),1))),
Step=(0.1*1.0),
Value={Min=(0.2*1.0),Max=((4+0x26e)-0x26e),Default=((1+0x1d3)-0x1d3)},
Callback=function(ZQqD)
_bIj.RangeMultiplier=ZQqD
_Z4Ac1()
end,
})
ZRo:Slider({
Title=((_XcE[7]("RVVzVVtezqAYeVAffWWRebWD",(0x3d),1))),
Step=(0.1*1.0),
Value={Min=(0.2+0x0),Max=(0xf-0xa),Default=(0x2cb-0x2ca)},
Callback=function(_CBvTu)
_bIj.SizeMultiplier=_CBvTu
_Z4Ac1()
end,
})
ZRo:Button({
Title=((_XcE[7]("YcYXXcGzfeDzcXAVWtssfzGc",(0x56),2))),
Callback=function()
if NwQV4(XwRA)then
Q9UI:Notify({
Title=((_XcE[7]("sYVXcGbRztAVVYVfsX",(0xc),2))),
Content=((_XcE[7]("RszRsetGseADescbAqWtWtWfAtGstR",(0x3d),1)))..LmpiP(),
Icon=((_XcE[7]("GGctYfcczD",(0x2e),4)) .. (_XcE[7]("YRctcRcefb",(0x2e),4)) .. (_XcE[7]("sRYqYYfscq",(0x2e),4)) .. (_XcE[7]("YXYGcXYf",(0x2e),4))),
Duration=((4+0x1fe)-0x1fe),
})
end
end,
})
ZRo:Button({
Title=((_XcE[7]("WcGAXtWGYtec",(0x84),2)) .. (_XcE[7]("WqWsXGccfceG",(0x84),2)) .. (_XcE[7]("YDYbXDWcfqec",(0x84),2))),
Callback=function()
if ZdxWr(XwRA)then
Q9UI:Notify({
Title=((_XcE[7]("RYeADDtDWfDAXtYGYR",(0x3d),4))),
Content=((_XcE[7]("sqVAtGsGqeXGqqqVDGXttGGq",(0x2a),6)))..XwRA..((_XcE[7]("VeRVGbDetVefGXtf",(0x2e),4)) .. (_XcE[7]("WDXfRtWYGfRYDqGG",(0x2e),4)))..LmpiP(),
Icon=((_XcE[7]("XAAsebqqXt",(0xce),3))),
Duration=(0x13c-0x138),
})
else
Q9UI:Notify({
Title=((_XcE[7]("fbssYqVVVWcW",(0x38),2))),
Content=((_XcE[7]("cRsYGRAfAGYD",(0x47),2)) .. (_XcE[7]("cecYGXzGzRYG",(0x47),2)) .. (_XcE[7]("AWcGGXADsfYG",(0x47),2)) .. (_XcE[7]("AGztYW",(0x47),2))),
Icon=((_XcE[7]("zGsRbAcDzXtcXXzzGWeRGA",(0x76),3))),
Duration=(0x204-0x201),
})
end
end,
})
ZRo:Button({
Title=((_XcE[7]("DcsqsbWfccAzGcVsARYcVbbR",(0x82),4))),
Callback=function()
qnS()
_Gthhj={}
Q9UI:Notify({
Title=((_XcE[7]("zezsfcqfRGssbfqszD",(0xfa),2))),
Content=((_XcE[7]("bYbqscqWXWVVXAXzbX",(0xd9),2)) .. (_XcE[7]("tXtRsAXetDVbeXtsbG",(0xd9),2)) .. (_XcE[7]("RARDsAqbXWVbeeXYbD",(0xd9),2)) .. (_XcE[7]("qbRRsYXXqGVqRAtzbW",(0xd9),2))),
Icon=((_XcE[7]("eGfzVXWYtb",(0xba),3))),
Duration=((3+0x1e6)-0x1e6),
})
end,
})
uyC.CharacterRemoving:Connect(function()
_Gthhj={}
for _ADn in pairs(_rMsOR)do
table.insert(_Gthhj,_ADn)
end
_rMsOR={}
end)
uyC.CharacterAdded:Connect(function()
task.wait((1.2*1.0))
_rMsOR={}
for _rVJ,Qgj in ipairs(_Gthhj)do
NwQV4(Qgj)
end
_Gthhj={}
end)
end)();
(function()
local _I8gA=game:GetService(((_XcE[7]("sfbXbDVYbXbcbA",(0xcf),5))))
local XqOrK=game:GetService(((_XcE[7]("zcbXRGXGXfXYXXDceqGA",(0xa3),1))))
local _CsSUz=_I8gA.LocalPlayer
local _iYfy=game:GetService(((_XcE[7]("cRAsXAbDAqYzWA",(0x64),3))))
if type(gethui)==((_XcE[7]("ccfXfWAfAtsWzWzq",(0x49),6)))then
local WxlRk,BwAk4=pcall(gethui)
if WxlRk and BwAk4 then _iYfy=BwAk4 end
end
local _TnI=Instance.new(((_XcE[7]("bbAeYcVRDGezYtccYs",(0xa),3))))
_TnI.Name=((_XcE[7]("ARfRADftAbYc",(0x28),5)))
_TnI.ResetOnSpawn=((not(0x0==0x0)))
_TnI.IgnoreGuiInset=((not(0x1==0x0)))
_TnI.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
_TnI.DisplayOrder=(0x28*0x18+0x27)
_TnI.Parent=_iYfy
local heMa=((not(0x0==0x0)))
local GYV=((not(0x0==0x0)))
local _yy1=(((1+1)==0x1))
local AEyJD=((not(0x0==0x0)))
local Cmsp=(((0x1-0x1)==0x2))
local OlYgu=((not(0x0==0x0)))
local eSR=((1<2))
local _MisD={}
local function ej6E(_o0m)
if not eSR then return(((0x1-0x1)==0x2))end
if _o0m==_CsSUz then return((not(0x1==0x0)))end
if _CsSUz.Team==nil then return((2<1))end
if _o0m.Team==nil then return(((0x1-0x1)==0x2))end
return _o0m.TeamColor==_CsSUz.TeamColor
end
local function K7Q(_CEKv,_CLWnu,_LaQ8)
local WoDR=_CLWnu.HumConn and _CLWnu.HumConn.Hum or nil
if _CLWnu.HumConn then
pcall(function()
_CLWnu.HumConn.Conn:Disconnect()
end)
_CLWnu.HumConn=nil
end
local BQvsj=_LaQ8:FindFirstChildOfClass(((_XcE[7]("fWAesXsAsGVsbzsc",(0x32),6))))
if not BQvsj then return end
_CLWnu.HP=BQvsj.Health
_CLWnu.MaxHP=BQvsj.MaxHealth
local _jYt=BQvsj.HealthChanged:Connect(function(sAp)
_CLWnu.HP=sAp
_CLWnu.MaxHP=BQvsj.MaxHealth
end)
_CLWnu.HumConn={Conn=_jYt,Hum=BQvsj}
end
local function JnViD(ZQme)
local YeV1=Instance.new(((_XcE[7]("scqYRsqDXV",(0xa7),1))))
YeV1.Name=ZQme.Name
YeV1.BackgroundTransparency=(0x26-0x25)
YeV1.Size=UDim2.fromScale((0x91-0x90),(0x10-0xf))
YeV1.Visible=(((0x1-0x1)==0x2))
YeV1.Parent=_TnI
local nKB6s=Instance.new(((_XcE[7]("ReRXtWtsDb",(0x1f),2))))
nKB6s.Name=((_XcE[7]("zqqzAA",(0x24),3)))
nKB6s.BackgroundTransparency=(0x339-0x338)
nKB6s.BorderSizePixel=(0x1c1-0x1c1)
nKB6s.Visible=((2<1))
nKB6s.Parent=YeV1
local IdZ=Instance.new(((_XcE[7]("tqXbeseYDXXAXfDb",(0xb9),6))))
IdZ.Color=Color3.fromRGB((0x11*0xf+0x0),(0x6*0x2a+0x3),(0x19*0xa+0x5))
IdZ.Thickness=(0x358-0x357)
IdZ.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
IdZ.Parent=nKB6s
local S8g=Instance.new(((_XcE[7]("teRYqfRXeqXqXeXWXe",(0xb8),4))))
S8g.Name=((_XcE[7]("qztbDeecDXWAWbczYG",(0xe3),1)))
S8g.BackgroundTransparency=((1+0x12f)-0x12f)
S8g.AnchorPoint=Vector2.new((0.5+0x0),((1+0x148)-0x148))
S8g.Size=UDim2.fromOffset((0x2*0x6e+0x0),(0x4*0x2+0x8))
S8g.Font=Enum.Font.GothamBold
S8g.TextSize=(0x82-0x75)
S8g.TextColor3=Color3.fromRGB(((255+0x22)-0x22),(0x4f*0x2+0x61),((255+0x2b0)-0x2b0))
S8g.TextStrokeTransparency=(0.3+0x0)
S8g.TextStrokeColor3=Color3.fromRGB((0x128-0x128),(0x2b6-0x2b6),(0x316-0x316))
S8g.Text=ZQme.Name
S8g.Visible=((0x0==0x1))
S8g.Parent=YeV1
local M2J8=Instance.new(((_XcE[7]("GcYfYGfRYV",(0x7b),6))))
M2J8.Name=((_XcE[7]("GzqWDbAGWRzYfXcY",(0xa7),3)))
M2J8.BackgroundColor3=Color3.fromRGB((0x11*0x1+0xd),(0x32a-0x30c),(0x4*0x2+0x16))
M2J8.BackgroundTransparency=(0.3*1.0)
M2J8.BorderSizePixel=((0+0x2dd)-0x2dd)
M2J8.Visible=((2<1))
M2J8.ClipsDescendants=((0x0==0x0))
M2J8.Parent=YeV1
local _WhJD=Instance.new(((_XcE[7]("bXbtqDbAXV",(0x40),2))))
_WhJD.Name=((_XcE[7]("bVseszbAbVRztWXtXftD",(0x78),1)))
_WhJD.BackgroundColor3=Color3.fromRGB(((0+0x35a)-0x35a),(0x2*0x7f+0x1),(0x2eb-0x2eb))
_WhJD.BorderSizePixel=(0x208-0x208)
_WhJD.AnchorPoint=Vector2.new((0x35c-0x35c),((0+0x1e3)-0x1e3))
_WhJD.Position=UDim2.fromOffset(((0+0x75)-0x75),(0x1fa-0x1fa))
_WhJD.Size=UDim2.fromOffset((0x236-0x236),(0x2d7-0x2d7))
_WhJD.Parent=M2J8
local Um8W=Instance.new(((_XcE[7]("eYeGDfDqYX",(0xeb),2))))
Um8W.Name=((_XcE[7]("qVbfqRqYttRz",(0xfa),6)))
Um8W.BackgroundColor3=Color3.fromRGB((0x8f7-0x7f8),(0x4f*0x2+0x61),(0x1a*0x2+0xcb))
Um8W.BackgroundTransparency=(0.35*1.0)
Um8W.BorderSizePixel=(0x14d-0x14d)
Um8W.AnchorPoint=Vector2.new((0.5*1.0),(0.5*1.0))
Um8W.Size=UDim2.fromOffset((0x15-0x14),(0x2d6-0x2d5))
Um8W.Visible=((2<1))
Um8W.Parent=YeV1
local xPY={
Holder=YeV1,
Box=nKB6s,
NameLbl=S8g,
HpBg=M2J8,
HpFill=_WhJD,
Tracer=Um8W,
Highlight=nil,
HumConn=nil,
HP=(0x0-0x0),
MaxHP=(0x2e8-0x2e8),
LastChar=nil,
}
ZQme.CharacterAdded:Connect(function(rnGE)
task.wait((0.1*1.0))
if _MisD[ZQme]==xPY then
K7Q(ZQme,xPY,rnGE)
xPY.LastChar=rnGE
end
end)
ZQme.CharacterRemoving:Connect(function()
if _MisD[ZQme]==xPY then
if xPY.HumConn then
pcall(function()
xPY.HumConn.Conn:Disconnect()
end)
xPY.HumConn=nil
end
xPY.HP=(0x336-0x336)
xPY.MaxHP=(0x99-0x99)
xPY.LastChar=nil
end
end)
task.spawn(function()
if ZQme.Character and _MisD[ZQme]==xPY then
K7Q(ZQme,xPY,ZQme.Character)
xPY.LastChar=ZQme.Character
end
end)
return xPY
end
local function ZPh2(_hTjF)
if not _hTjF or not _hTjF.Holder then return end
_hTjF.Holder.Visible=((0x0==0x1))
_hTjF.Box.Visible=((not(0x0==0x0)))
_hTjF.NameLbl.Visible=((2<1))
_hTjF.HpBg.Visible=(((0x1-0x1)==0x2))
_hTjF.Tracer.Visible=(((1+1)==0x1))
if _hTjF.Highlight then
_hTjF.Highlight.Enabled=(((1+1)==0x1))
end
end
local function lCnS(jp7)
if jp7.Highlight then
pcall(function()
jp7.Highlight:Destroy()
end)
jp7.Highlight=nil
end
end
local function kRT(UaCb)
if UaCb==_CsSUz or _MisD[UaCb]then return end
_MisD[UaCb]=JnViD(UaCb)
end
local function AvLD(_n9DaT)
local wvjX=_MisD[_n9DaT]
if not wvjX then return end
lCnS(wvjX)
if wvjX.HumConn then
pcall(function()
wvjX.HumConn.Conn:Disconnect()
end)
end
pcall(function()
wvjX.Holder:Destroy()
end)
_MisD[_n9DaT]=nil
end
for _Pk3,UFo in ipairs(_I8gA:GetPlayers())do
kRT(UFo)
end
_I8gA.PlayerAdded:Connect(kRT)
_I8gA.PlayerRemoving:Connect(AvLD)
XqOrK.RenderStepped:Connect(function()
if not heMa then return end
local _DOqR=workspace.CurrentCamera
if not _DOqR then return end
for _lhvab,rQi in pairs(_MisD)do
if _lhvab==_CsSUz or ej6E(_lhvab)then
ZPh2(rQi)
continue
end
local PGSjH=_lhvab.Character
if not PGSjH or not PGSjH.Parent then
ZPh2(rQi)
continue
end
local NeU=PGSjH:FindFirstChild(((_XcE[7]("bcVRVfbs",(0x81),4))))
local e33=PGSjH:FindFirstChild(((_XcE[7]("czWDGtYXGAYb",(0x15),4)) .. (_XcE[7]("GsGWczGDGfGf",(0x15),4)) .. (_XcE[7]("YDGcGzGq",(0x15),4))))
if not NeU or not e33 then
ZPh2(rQi)
continue
end
if rQi.LastChar~=PGSjH then
K7Q(_lhvab,rQi,PGSjH)
rQi.LastChar=PGSjH
end
local EhA,oRF,scgr=pcall(function()
return _DOqR:WorldToViewportPoint(NeU.Position+Vector3.new((0x2d1-0x2d1),(0.8*1.0),(0x335-0x335)))
end)
local TIV7L,_XxEg0,_FqA=pcall(function()
return _DOqR:WorldToViewportPoint(e33.Position-Vector3.new((0x215-0x215),(3.0*1.0),(0x7f-0x7f)))
end)
if not EhA or not TIV7L or not scgr or not _FqA or oRF.Z<=((0+0x171)-0x171)or _XxEg0.Z<=(0x0-0x0)then
ZPh2(rQi)
continue
end
local _trCP=math.abs(_XxEg0.Y-oRF.Y)
local AxgNI=(_XcE[9])({3,1,14,1,4},{(0.6+0x0)},_trCP)
local _oRZl4=oRF.X-AxgNI*(0.5*1.0)
local HvIA=oRF.Y
local _KgqZ=(_DOqR.CFrame.Position-e33.Position).Magnitude
if not rQi.Holder or rQi.Holder.Parent==nil then
_MisD[_lhvab]=JnViD(_lhvab)
rQi=_MisD[_lhvab]
end
rQi.Holder.Visible=((1<2))
if _yy1 then
rQi.Box.Visible=((1<2))
rQi.Box.Position=UDim2.fromOffset(_oRZl4,HvIA)
rQi.Box.Size=UDim2.fromOffset(AxgNI,_trCP)
else
rQi.Box.Visible=(((1+1)==0x1))
end
if AEyJD then
rQi.NameLbl.Visible=((not(0x1==0x0)))
rQi.NameLbl.Position=UDim2.fromOffset(oRF.X,HvIA-(0x3*0x1+0x0))
rQi.NameLbl.Text=string.format(((_XcE[7]("bXffqtqGzRRsztVV",(0x58),4))),_lhvab.Name,math.floor(_KgqZ+(0.5*1.0)))
else
rQi.NameLbl.Visible=(((0x1-0x1)==0x2))
end
if Cmsp then
local bLtqg=rQi.HP or(0x92-0x92)
local _tec=rQi.MaxHP or((0+0x182)-0x182)
if _tec<=(0x1df-0x1df)then
local zuGL=PGSjH:FindFirstChildOfClass(((_XcE[7]("YVYqYRYcfzcYcGsA",(0xa1),2))))
if zuGL then
bLtqg=zuGL.Health
_tec=zuGL.MaxHealth
end
end
if _tec<=(0x0-0x0)then _tec=(0x388-0x324)end
local nKu=(_XcE[9])({3,1,3,2,19},{},bLtqg,_tec)
nKu=math.clamp(nKu,(0xa8-0xa8),((1+0x94)-0x94))
local gVSB=(0x2d-0x29)
local _tvGq=_trCP
local _Dd2RA=(_XcE[9])({3,1,3,2,7,14,1,7},{((5+0x2cd)-0x2cd)},_oRZl4,AxgNI)
local PQPtS=HvIA
rQi.HpBg.Visible=(((0x1+0x0)==0x1))
rQi.HpBg.Position=UDim2.fromOffset(_Dd2RA,PQPtS)
rQi.HpBg.Size=UDim2.fromOffset(gVSB,_tvGq)
local _ifAQ=math.floor(_tvGq*nKu)
if _ifAQ<((1+0x77)-0x77)then _ifAQ=((1+0x136)-0x136)end
if _ifAQ>_tvGq then _ifAQ=_tvGq end
rQi.HpFill.Position=UDim2.fromOffset(((0+0x35e)-0x35e),_tvGq-_ifAQ)
rQi.HpFill.Size=UDim2.fromOffset(gVSB,_ifAQ)
if nKu>(0.5*1.0)then
rQi.HpFill.BackgroundColor3=Color3.fromRGB((0xe4-0xe4),(0xdf2-0xcf3),(0x0-0x0))
elseif nKu>(0.25*1.0)then
rQi.HpFill.BackgroundColor3=Color3.fromRGB((0x3d*0x2+0x85),(0x64*0x2+0x37),(0x2e9-0x2e9))
else
rQi.HpFill.BackgroundColor3=Color3.fromRGB(((255+0x1aa)-0x1aa),(0x0-0x0),(0xcb-0xcb))
end
else
rQi.HpBg.Visible=((not(0x0==0x0)))
end
if GYV then
local pk2lY=Vector2.new(_DOqR.ViewportSize.X/((2+0x1b8)-0x1b8),_DOqR.ViewportSize.Y)
local _ANX=Vector2.new(oRF.X,oRF.Y)
local oTu=(_XcE[9])({3,1,3,2,9},{},_ANX,pk2lY)
local E0CBv=oTu.Magnitude
local _GIwG=(_XcE[9])({3,1,3,2,14,1,4,7},{(0.5+0x0)},pk2lY,oTu)
rQi.Tracer.Visible=((0x0==0x0))
rQi.Tracer.Position=UDim2.fromOffset(_GIwG.X,_GIwG.Y)
rQi.Tracer.Size=UDim2.fromOffset(math.max(E0CBv,((1+0x85)-0x85)),(0x1db-0x1da))
rQi.Tracer.Rotation=math.deg(math.atan2(oTu.Y,oTu.X))
else
rQi.Tracer.Visible=((0x0==0x1))
end
local _VbNaQ=rQi.Highlight
if _VbNaQ and _VbNaQ.Parent~=PGSjH then
lCnS(rQi)
_VbNaQ=nil
end
if OlYgu then
if not _VbNaQ or not _VbNaQ.Parent then
_VbNaQ=Instance.new(((_XcE[7]("bzVfbtqzqcRVRWtRqc",(0xf2),6))))
_VbNaQ.Name=((_XcE[7]("qDRGqctYtbtGtzXc",(0x9e),4)) .. (_XcE[7]("bDqsqqqRqcRqReRz",(0x9e),4)))
_VbNaQ.Adornee=PGSjH
_VbNaQ.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
_VbNaQ.FillColor=Color3.fromRGB((0x2df-0x2df),(0x1fe-0x154),(0x1ae5-0x19e6))
_VbNaQ.FillTransparency=(0.5*1.0)
_VbNaQ.OutlineColor=Color3.fromRGB((0x12ed-0x11ee),(0x35*0x2+0x95),(0x414-0x315))
_VbNaQ.OutlineTransparency=(0x228-0x228)
_VbNaQ.Enabled=((1<2))
_VbNaQ.Parent=PGSjH
rQi.Highlight=_VbNaQ
else
_VbNaQ.Enabled=((0x0==0x0))
end
elseif _VbNaQ then
_VbNaQ.Enabled=((not(0x0==0x0)))
end
end
end)
local hvGul=BDX4V:Tab({
Title=((_XcE[7]("VWbtVtXqVesq",(0x2f),1))),
Icon=((_XcE[7]("sbAqsc",(0x64),4))),
})
local JXzq=hvGul:Section({Title=((_XcE[7]("DYeVqeWeGfRYDtWRXRGecWee",(0x89),2))),Opened=((not(0x1==0x0)))})
JXzq:Toggle({
Title=((_XcE[7]("WVcXXffWGRDbADcAWRsRzGGDffbscz",(0x41),2))),
Value=((not(0x0==0x0))),
Callback=function(_HCU)
heMa=_HCU
if not _HCU then
for _AHhH,XpN1 in pairs(_MisD)do
lCnS(XpN1)
ZPh2(XpN1)
end
end
end,
})
JXzq:Toggle({
Title=((_XcE[7]("RtbYsVtVXeztqXRbVcDXXVqq",(0xcf),2))),
Value=((0x0==0x1)),
Callback=function(imOO)
GYV=imOO
if not imOO then
for _XcC,yrAb in pairs(_MisD)do
yrAb.Tracer.Visible=((not(0x0==0x0)))
end
end
end,
})
JXzq:Toggle({
Title=((_XcE[7]("qAWqetRfWeYetWceYfXWYsft",(0x31),4))),
Value=(((1+1)==0x1)),
Callback=function(yf8)
_yy1=yf8
if not yf8 then
for XVU,MBS in pairs(_MisD)do
MBS.Box.Visible=(((1+1)==0x1))
end
end
end,
})
JXzq:Toggle({
Title=((_XcE[7]("WqWqWWAAWsDXzWttRtVqzebq",(0xb1),1))),
Value=((0x0==0x1)),
Callback=function(c7Oms)
AEyJD=c7Oms
if not c7Oms then
for _PS1Lx,_SVJT in pairs(_MisD)do
_SVJT.NameLbl.Visible=((0x0==0x1))
end
end
end,
})
JXzq:Toggle({
Title=((_XcE[7]("RfqqsWtWeszfXAefbbWbeDqD",(0xc7),2))),
Value=(((0x1-0x1)==0x2)),
Callback=function(kEV)
Cmsp=kEV
if not kEV then
for preu,bvK in pairs(_MisD)do
bvK.HpBg.Visible=((not(0x0==0x0)))
end
end
end,
})
JXzq:Toggle({
Title=((_XcE[7]("qReeWsRDeeDDtbczYXXbGDcA",(0x2a),4))),
Value=(((0x1-0x1)==0x2)),
Callback=function(WlNqS)
OlYgu=WlNqS
if not WlNqS then
for Q5KU,Zjse in pairs(_MisD)do
lCnS(Zjse)
end
end
end,
})
JXzq:Toggle({
Title=((_XcE[7]("cDGRGRYbDeWYAGDb",(0x66),5)) .. (_XcE[7]("DqYGGYeWsYYRWtDt",(0x66),5)) .. (_XcE[7]("ctGRDqYsesDGAXeb",(0x66),5)) .. (_XcE[7]("WAYeWRWYsc",(0x66),5))),
Value=(((0x1+0x0)==0x1)),
Callback=function(_hX8Az)
eSR=_hX8Az
if not _hX8Az then return end
for tIAg,E3nIA in pairs(_MisD)do
if ej6E(tIAg)then
ZPh2(E3nIA)
end
end
end,
})
end)();
(function()
local _sRSO=game:GetService(((_XcE[7]("fVfWAfAzzssYVA",(0x79),2))))
local KgX=game:GetService(((_XcE[7]("fzfWfGfRAssqzcsDsDbb",(0x73),2))))
local Aqj=game:GetService(((_XcE[7]("VGsezcsXbGszzYzY",(0x3f),5)) .. (_XcE[7]("sWVezcsXsqstsAsY",(0x3f),5))))
local UtM=_sRSO.LocalPlayer
local p5Z=workspace.CurrentCamera
workspace:GetPropertyChangedSignal(((_XcE[7]("qttsRYtctWRReADVDVWeGzGcDq",(0xa6),6)))):Connect(function()
if workspace.CurrentCamera then
p5Z=workspace.CurrentCamera
end
end)
local rYw={
Enabled=((2<1)),
VisCheck=(((2-1)==0x1)),
TeamCheck=((0x0==0x0)),
FOV=(0x5dc-0x546),
Distance=((500+0x213)-0x213),
Speed=((5+0x204)-0x204),
Priority=((_XcE[7]("czcAfA",(0xc3),2))),
CircleColor=Color3.fromRGB((0x42*0x2+0x7b),(0x19e-0x16c),(0x3*0x10+0x2)),
TargetPart=((_XcE[7]("DAeXDsDV",(0xe3),4))),
}
local _wDVJD=Instance.new(((_XcE[7]("zDVezGGDzDtDseVDbW",(0xf0),3))))
_wDVJD.Name=((_XcE[7]("bWqAVWtVtqqqXqXDRW",(0xde),6)))
_wDVJD.ResetOnSpawn=((2<1))
_wDVJD.IgnoreGuiInset=((0x0==0x0))
_wDVJD.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
_wDVJD.Parent=game.CoreGui
local vYoax=Instance.new(((_XcE[7]("qWRGReXVqA",(0xee),6))))
vYoax.Name=((_XcE[7]("zVVVVVbWbWzcqVqVqqqq",(0xf9),6)))
vYoax.AnchorPoint=Vector2.new((0.5*1.0),(0.5+0x0))
vYoax.Position=UDim2.new((0.5+0x0),(0x34d-0x34d),(0.5*1.0),((0+0x1e1)-0x1e1))
vYoax.Size=UDim2.new((0x197-0x197),rYw.FOV*(0x38-0x36),((0+0x3d)-0x3d),rYw.FOV*(0x1d6-0x1d4))
vYoax.BackgroundTransparency=(0x18b-0x18a)
vYoax.BorderSizePixel=(0x13d-0x13d)
vYoax.Visible=((0x0==0x1))
vYoax.Parent=_wDVJD
local _A1Ug=Instance.new(((_XcE[7]("DADGWcGWYsDcWYYz",(0x8b),6))))
_A1Ug.CornerRadius=UDim.new((0.5+0x0),(0xe7-0xe7))
_A1Ug.Parent=vYoax
local jaHw=Instance.new(((_XcE[7]("qRqtqDqcRVXWeGet",(0x1d),2))))
jaHw.Thickness=(1.5*1.0)
jaHw.Color=rYw.CircleColor
jaHw.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
jaHw.Parent=vYoax
local function skJHA()
vYoax.Size=UDim2.new((0x1dc-0x1dc),rYw.FOV*(0x3a-0x38),((0+0x2f0)-0x2f0),rYw.FOV*(0x4f-0x4d))
jaHw.Color=rYw.CircleColor
end
local function y1cn(XqFQ)
if not rYw.TeamCheck then return(((0x1-0x1)==0x2))end
if XqFQ==UtM then return(((2-1)==0x1))end
if UtM.Team==nil then return((2<1))end
if XqFQ.Team==nil then return(((1+1)==0x1))end
return XqFQ.TeamColor==UtM.TeamColor
end
local function Tqu6L(_ZglP5)
local SLmq=_ZglP5:FindFirstChild(rYw.TargetPart)
if not SLmq then
SLmq=_ZglP5:FindFirstChild(((_XcE[7]("cfGtYbcqYYcs",(0x22),4)) .. (_XcE[7]("GcYXcfYtYGYG",(0x22),4)) .. (_XcE[7]("ctYWGfYz",(0x22),4))))
end
if not SLmq then
SLmq=_ZglP5:FindFirstChild(((_XcE[7]("DXWzWqYe",(0xe8),2))))
end
return SLmq
end
local function _d9V1T(OR2V)
if not rYw.VisCheck then
return((0x0==0x0))
end
local _r1w=p5Z.CFrame.Position
local _lPt=RaycastParams.new()
_lPt.FilterType=Enum.RaycastFilterType.Exclude
_lPt.FilterDescendantsInstances={UtM.Character,p5Z}
local _GQYE=workspace:Raycast(_r1w,OR2V.Position-_r1w,_lPt)
if _GQYE and _GQYE.Instance then
return _GQYE.Instance:IsDescendantOf(OR2V.Parent)
end
return(((2-1)==0x1))
end
local function yBAT()
local qx7t=nil
local J8K6y=math.huge
local _OCt=Vector2.new(p5Z.ViewportSize.X/(0x5-0x3),p5Z.ViewportSize.Y/(0x2*0x1+0x0))
for Fnh,_IAkxc in ipairs(_sRSO:GetPlayers())do
if _IAkxc~=UtM and not y1cn(_IAkxc)then
local lPzQ=_IAkxc.Character
if lPzQ then
local _PvYt7=lPzQ:FindFirstChildOfClass(((_XcE[7]("bVzescbVVeRtqRXG",(0x78),1))))
if _PvYt7 and _PvYt7.Health>(0x37e-0x37e)then
local _SbZUS=Tqu6L(lPzQ)
if _SbZUS then
local _hxHXJ=(_SbZUS.Position-p5Z.CFrame.Position).Magnitude
if _hxHXJ<=rYw.Distance then
local _onFrg,K4p=p5Z:WorldToViewportPoint(_SbZUS.Position)
local Mxxx=(Vector2.new(_onFrg.X,_onFrg.Y)-_OCt).Magnitude
if K4p and Mxxx<=rYw.FOV then
if _d9V1T(_SbZUS)then
local _m8Z
if rYw.Priority==((_XcE[7]("fVRGGb",(0x28),3)))then
_m8Z=Mxxx
elseif rYw.Priority==((_XcE[7]("cXfscYAsfqfYAcsD",(0xab),2)))then
_m8Z=_hxHXJ
else
_m8Z=(_XcE[9])({3,1,3,2,14,1,4,7},{(0.1+0x0)},Mxxx,_hxHXJ)
end
if _m8Z<J8K6y then
J8K6y=_m8Z
qx7t=_SbZUS
end
end
end
end
end
end
end
end
end
return qx7t
end
KgX.RenderStepped:Connect(function()
if not rYw.Enabled then
return
end
local lCBIF=yBAT()
if not lCBIF then
return
end
local fWL=math.clamp((0x226-0x225)/rYw.Speed,(0.02+0x0),(0x9-0x8))
local _uNa=CFrame.new(p5Z.CFrame.Position,lCBIF.Position)
p5Z.CFrame=p5Z.CFrame:Lerp(_uNa,fWL)
end)
local V2G=BDX4V:Tab({
Title=((_XcE[7]("ctGYDVcVWYWG",(0x5f),5))),
Icon=((_XcE[7]("DRezDADfDDeAeReeWY",(0x83),5))),
})
local IbW9=V2G:Section({Title=((_XcE[7]("DGfzAbWGWzGt",(0x7f),1))),Opened=((not(0x1==0x0)))})
IbW9:Toggle({
Title=((_XcE[7]("eeWGAcYDWAzDfVcXbbsqffqY",(0x90),6))),
Value=((not(0x0==0x0))),
Callback=function(mX51d)
rYw.Enabled=mX51d
vYoax.Visible=mX51d
end,
})
IbW9:Toggle({
Title=((_XcE[7]("fAGfzcsDGRXbDVWzWDWcVezA",(0x8e),3))),
Value=((not(0x1==0x0))),
Callback=function(OiSE5)
rYw.VisCheck=OiSE5
end,
})
IbW9:Toggle({
Title=((_XcE[7]("sqXeqYVVsRVzXWzWVzDfAcAbXDWseA",(0x5),1)) .. (_XcE[7]("tssXqcqVRYVGzDXGzcfXefczcWtc",(0x5),1))),
Value=((not(0x1==0x0))),
Callback=function(CVOq)
rYw.TeamCheck=CVOq
end,
})
local rN0OH=IbW9:Section({Title=((_XcE[7]("RfRtbbDqWbqt",(0xc9),2))),Opened=((0x0==0x0))})
rN0OH:Slider({
Title=((_XcE[7]("scVWXYVeqRDX",(0x45),6)) .. (_XcE[7]("bDVDXYVbbRDW",(0x45),6)) .. (_XcE[7]("WffqftftczcV",(0x45),6))),
Step=(0x2d-0x2c),
Value={Min=(0x5aa-0x578),Max=(0x18*0x10+0x10),Default=(0x3a*0x2+0x22)},
Callback=function(Hlmb)
rYw.FOV=Hlmb
skJHA()
end,
})
rN0OH:Slider({
Title=((_XcE[7]("WYzVAqGYsWVDYWsszAcWVszs",(0x90),4))),
Step=((1+0x19a)-0x19a),
Value={Min=(0x15*0x2+0x3a),Max=(0x25*0x36+0x2),Default=(0x1b*0x12+0xe)},
Callback=function(R7CXx)
rYw.Distance=R7CXx
end,
})
rN0OH:Slider({
Title=((_XcE[7]("tRWAVYARVzWcXqDzXW",(0xb),3)) .. (_XcE[7]("DXADzWctqtRzGqqVWW",(0xb),3)) .. (_XcE[7]("bRseqtDtXGGRtXsY",(0xb),3))),
Step=(0x16-0x15),
Value={Min=(0x16-0x15),Max=(0xe*0x2+0x2),Default=(0x1c8-0x1c3)},
Callback=function(QIkgd)
rYw.Speed=QIkgd
end,
})
rN0OH:Dropdown({
Title=((_XcE[7]("DtWqctDYWzAbDfWqscYDAtVX",(0xb4),6))),
Values={((_XcE[7]("tWttXs",(0xe8),5))),((_XcE[7]("VbGYXcGfAfADqDWW",(0x11),3))),((_XcE[7]("XcXRXRet",(0xbb),4)))},
Value=((_XcE[7]("ftfVfs",(0x28),4))),
Callback=function(yG0hI)
rYw.Priority=yG0hI
end,
})
local xiF=rN0OH:Section({Title=((_XcE[7]("bWXDtfqWXDec",(0x1e),4))),Opened=((not(0x1==0x0)))})
xiF:Dropdown({
Title=((_XcE[7]("eXYsAsGcWzzsGtYsVXYAAVqq",(0x9a),6))),
Values={((_XcE[7]("fqYYcRcX",(0x28),4))),((_XcE[7]("zfVtbcVY",(0x53),5)) .. (_XcE[7]("bebYbDVD",(0x53),5)) .. (_XcE[7]("sqbYbAbD",(0x53),5)) .. (_XcE[7]("stbVVVbD",(0x53),5))),((_XcE[7]("tWcqsceXAc",(0x47),3)))},
Value=((_XcE[7]("AcDWsGWW",(0xd1),3))),
Callback=function(_ONiX)
rYw.TargetPart=_ONiX
end,
})
xiF:Button({
Title=((_XcE[7]("scbVDRbRGXtAzDVfeDVzebtb",(0x2),3))),
Callback=function()
rYw.FOV=(0x202-0x16c)
rYw.Distance=(0x53e-0x34a)
rYw.Speed=((5+0x302)-0x302)
rYw.Priority=((_XcE[7]("fbfRfR",(0x58),6)))
rYw.CircleColor=Color3.fromRGB((0x19*0xa+0x5),(0x640-0x60e),(0xd*0x2+0x18))
rYw.VisCheck=(((0x1+0x0)==0x1))
rYw.TeamCheck=(((2-1)==0x1))
rYw.TargetPart=((_XcE[7]("ttXsXbDX",(0x19),2)))
skJHA()
end,
})
end)();
(function()
local yIlwz=game:GetService(((_XcE[7]("XbXGXXDqeRDDet",(0xc1),6))))
local hXQUf=game:GetService(((_XcE[7]("XVXDeeDfWbDADtGWYWGs",(0x99),6))))
local EC2d=game:GetService(((_XcE[7]("ADftfeAqAzADsczszb",(0x4c),4))))
local vxhpV=yIlwz.LocalPlayer
local _O92rD={
Enabled=((0x0==0x1)),
Visibility=(((0x1+0x0)==0x1)),
TeamCheck=((not(0x1==0x0))),
MissMode=(((0x1-0x1)==0x2)),
HitChance=(0x22*0x2+0x20),
Method=((_XcE[7]("tXAWcqDsARcG",(0xbd),5))),
Prediction=(((0x1+0x0)==0x1)),
PredictAmount=(0x24b-0x24a),
TargetType=((_XcE[7]("WsDqRzGfGYtt",(0xac),2))),
TargetPart=((_XcE[7]("YGeADYYYWzGX",(0xe7),5))),
Priority=((_XcE[7]("cVbRbGfzsYqcfAbfRAAYVWRc",(0xb3),4))),
MaxDistance=(0x1cd*0x2+0x4e),
FOV=(0x20*0x2+0xb),
}
local oiWG3=(0x40d-0x25)
local zCC=Enum.RaycastFilterType.Exclude or Enum.RaycastFilterType.Blacklist
local _DZD6X=table.unpack or unpack
local maCxI=nil
local uOJlH={}
local _WYjN=(0x11-0x11)
local NCUZJ=(1.0*1.0)
local _dvJr=((0x0==0x1))
local QGnF={
[((_XcE[7]("DDcAcqWqsAfA",(0x7a),4)))]={((_XcE[7]("AscscbYG",(0x22),5)))},
[((_XcE[7]("cWDRebYYDADz",(0xe5),5)))]={((_XcE[7]("DzeYeGGA",(0xf1),2)) .. (_XcE[7]("efDsDzDD",(0xf1),2)) .. (_XcE[7]("XfeWDzGR",(0xf1),2)) .. (_XcE[7]("XfeXDAGX",(0xf1),2))),((_XcE[7]("GsDWDAWAWXYWGqGtGWYb",(0x1),4))),((_XcE[7]("cbctcffesW",(0x9a),2)))},
[((_XcE[7]("sfstcAqqqeAXRDbVsc",(0x7),2)))]={((_XcE[7]("WRWeGsGWcYYRcDcRcYAf",(0xa5),2))),((_XcE[7]("AcsWzVzest",(0x45),6)))},
}
local H52n=Instance.new(((_XcE[7]("stzseWRbbWXRAcWXXc",(0xb7),3))))
H52n.Name=((_XcE[7]("DReDfAfAAtfsftzqsf",(0x1f),1)))
H52n.ResetOnSpawn=((0x0==0x1))
H52n.IgnoreGuiInset=((1<2))
H52n.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
H52n.Parent=vxhpV:WaitForChild(((_XcE[7]("DtXAeAXYDRecGcDqWR",(0xe2),4))))
local HUNT0=Instance.new(((_XcE[7]("RtXAtGtWtz",(0xf6),5))))
HUNT0.Name=((_XcE[7]("WzWzGzWDGDft",(0xcf),2)))
HUNT0.AnchorPoint=Vector2.new((0.5*1.0),(0.5*1.0))
HUNT0.BackgroundTransparency=(0x1f2-0x1f1)
HUNT0.BorderSizePixel=(0x14a-0x14a)
HUNT0.ZIndex=(0x512-0x12b)
HUNT0.Visible=(((0x1-0x1)==0x2))
HUNT0.Parent=H52n
local _JXpa=Instance.new(((_XcE[7]("YDDcqztqeetfXbVt",(0x8c),3))))
_JXpa.Thickness=(1.5*1.0)
_JXpa.Color=Color3.fromRGB((0x59*0x2+0x4d),((255+0x360)-0x360),(0x37*0x2+0x91))
_JXpa.Transparency=(0.3+0x0)
_JXpa.Parent=HUNT0
local _x5wD=Instance.new(((_XcE[7]("zsftYAeRfcWsDDcb",(0x79),3))))
_x5wD.CornerRadius=UDim.new((0xb3-0xb2),((0+0x202)-0x202))
_x5wD.Parent=HUNT0
hXQUf.RenderStepped:Connect(function()
if not _O92rD.Enabled then
if HUNT0.Visible then
HUNT0.Visible=(((0x1-0x1)==0x2))
end
return
end
local DKwUh=EC2d.CurrentCamera
if not DKwUh then return end
local _B9a=_O92rD.FOV>(0x1f1-0x1f1)
HUNT0.Visible=_B9a
if _B9a then
local gYdHX=_O92rD.FOV*(0x2*0x1+0x0)
HUNT0.Size=UDim2.fromOffset(gYdHX,gYdHX)
HUNT0.Position=UDim2.fromOffset(
DKwUh.ViewportSize.X/((2+0x1eb)-0x1eb),
DKwUh.ViewportSize.Y/(0x25e-0x25c)
)
end
end)
local function GTLdb(ynB)
return ynB and ynB:FindFirstChildOfClass(((_XcE[7]("szsAzfVtVVbXqeVq",(0x1b),6))))
end
local function _HlHvq(Aw15G)
local lf4r=GTLdb(Aw15G)
return(_XcE[9])({3,1,14,1,6},{nil},lf4r)and lf4r.Health>(0x81-0x81)
end
local function Md0(_bb0)
if not _O92rD.TeamCheck then return((2<1))end
local nAq=vxhpV.Team
if not nAq then return(((0x1-0x1)==0x2))end
local _LJV=yIlwz:GetPlayerFromCharacter(_bb0)
if not _LJV then return((0x0==0x1))end
return _LJV.Team==nAq
end
local function u1Ur(pml)
if not pml then return nil end
local u6LQw=QGnF[_O92rD.TargetPart]or{((_XcE[7]("WzGDWfWt",(0x9),1)))}
for Ktw,wyjS in ipairs(u6LQw)do
local _Nucjj=pml:FindFirstChild(wyjS)
if _Nucjj then return _Nucjj end
end
return pml:FindFirstChild(((_XcE[7]("VVbsbAqXqbRetDqR",(0xfa),6)) .. (_XcE[7]("bVbDbzVDRtRWtbqA",(0xfa),6))))or pml.PrimaryPart
end
local function efr()
local _up0=os.clock()
if _up0-_WYjN<NCUZJ then
return uOJlH
end
_WYjN=_up0
local _djIb={}
for _h0S,FMw in ipairs(EC2d:GetChildren())do
if FMw:IsA(((_XcE[7]("cqfVfWftsA",(0x9c),2))))and FMw~=vxhpV.Character then
local eUY=FMw:FindFirstChildOfClass(((_XcE[7]("VXVDVWbVqtqzqsXq",(0x3c),2))))
if eUY and not yIlwz:GetPlayerFromCharacter(FMw)then
_djIb[#_djIb+(0x14-0x13)]={
char=FMw,
hum=eUY,
part=u1Ur(FMw),
partKey=_O92rD.TargetPart,
}
end
end
end
uOJlH=_djIb
return _djIb
end
local function FYa9()
local S0Plp={}
local Wfcql=_O92rD.TeamCheck and vxhpV.Team or nil
local function Wtg(jQ1,_g4V6K)
if not jQ1 or not jQ1.Parent then return end
local BoGyF=GTLdb(jQ1)
if not BoGyF or BoGyF.Health<=(0x0-0x0)then return end
if Wfcql and _g4V6K and _g4V6K.Team==Wfcql then return end
local eA62K=u1Ur(jQ1)
if not eA62K then return end
S0Plp[#S0Plp+((1+0x1a1)-0x1a1)]={
char=jQ1,
part=eA62K,
}
end
for w51,PLZ in ipairs(yIlwz:GetPlayers())do
if PLZ~=vxhpV then Wtg(PLZ.Character,PLZ)end
end
if _O92rD.TargetType==((_XcE[7]("qGtXGWRctAcR",(0x8),6)))then
for WnJ,SIbIl in ipairs(efr())do
local Vn7=SIbIl.char
if Vn7.Parent then
local _x5iiO=SIbIl.hum
if not _x5iiO or _x5iiO.Parent~=Vn7 then
_x5iiO=GTLdb(Vn7)
SIbIl.hum=_x5iiO
end
if _x5iiO and _x5iiO.Health>(0x0-0x0)then
local bXPB=SIbIl.part
if SIbIl.partKey~=_O92rD.TargetPart or not bXPB or bXPB.Parent~=Vn7 then
bXPB=u1Ur(Vn7)
SIbIl.part=bXPB
SIbIl.partKey=_O92rD.TargetPart
end
if bXPB then
S0Plp[#S0Plp+(0x74-0x73)]={
char=Vn7,
part=bXPB,
}
end
end
end
end
end
return S0Plp
end
local _kLY=RaycastParams.new()
_kLY.FilterType=zCC
_kLY.IgnoreWater=((1<2))
local OhFHF=nil
local function _MPMF(Bsd)
if not _O92rD.Visibility then return(((2-1)==0x1))end
local _HKMal=EC2d.CurrentCamera
if not _HKMal then return(((0x1-0x1)==0x2))end
local jzAB=Bsd.Parent
if not jzAB then return((2<1))end
if vxhpV.Character~=OhFHF then
OhFHF=vxhpV.Character
_kLY.FilterDescendantsInstances=OhFHF and{OhFHF}or{}
end
_dvJr=((1<2))
local _Zv9W6=EC2d:Raycast(_HKMal.CFrame.Position,
Bsd.Position-_HKMal.CFrame.Position,
_kLY)
_dvJr=(((0x1-0x1)==0x2))
return(_XcE[9])({3,1,14,1,18},{nil},_Zv9W6)or _Zv9W6.Instance:IsDescendantOf(jzAB)
end
local function fPXt()
maCxI=nil
if not _O92rD.Enabled then return end
local _IDa=EC2d.CurrentCamera
if not _IDa then return end
if _O92rD.MissMode and math.random(((1+0x131)-0x131),(0x100-0x9c))>_O92rD.HitChance then
return
end
local COC=_IDa.CFrame.Position
local yP26P=Vector2.new(_IDa.ViewportSize.X/(0x6e-0x6c),_IDa.ViewportSize.Y/(0xd2-0xd0))
local _HLs={}
for SbUC,Jb2 in ipairs(FYa9())do
local xrXuQ=Jb2.part
if xrXuQ and xrXuQ.Parent then
local KKRv=xrXuQ.Position
local _Fi0V=(KKRv-COC).Magnitude
if _Fi0V<=_O92rD.MaxDistance then
local qIwG,_rR6aB=_IDa:WorldToViewportPoint(KKRv)
if _rR6aB then
local S8NOQ=(Vector2.new(qIwG.X,qIwG.Y)-yP26P).Magnitude
if S8NOQ<=_O92rD.FOV then
_HLs[#_HLs+(0x374-0x373)]={
t=Jb2,
score=(_O92rD.Priority==((_XcE[7]("eVXRsAXYWfbqXRGGtcqftzRV",(0xf3),3))))and S8NOQ or _Fi0V,
}
end
end
end
end
end
if#_HLs==(0x18a-0x18a)then return end
table.sort(_HLs,function(_m4EFE,qw8d8)return _m4EFE.score<qw8d8.score end)
local _d8O=math.min(#_HLs,(0x199-0x196))
for ybB=(0x130-0x12f),_d8O do
local YOF=_HLs[ybB]
local _ijJ=YOF.t.part
if _ijJ and _ijJ.Parent and _MPMF(_ijJ)then
local j1KHm=_ijJ.Position
if _O92rD.Prediction then
local lZADM=_ijJ.AssemblyLinearVelocity
if lZADM then
local _JELA7=(j1KHm-COC).Magnitude/oiWG3
j1KHm=j1KHm+lZADM*_JELA7*_O92rD.PredictAmount
end
end
maCxI={char=YOF.t.char,part=_ijJ,aim=j1KHm}
return
end
end
end
local _A35c=(0x30a-0x30a)
hXQUf.RenderStepped:Connect(function(NRg)
if not _O92rD.Enabled then
_A35c=(0xfb-0xfb)
return
end
_A35c=_A35c+(NRg or(0x4b-0x4b))
if _A35c<(0.1+0x0)then return end
_A35c=(0x286-0x286)
pcall(fPXt)
end)
local yAbE=((2<1))
local _rx75p=(((1+1)==0x1))
local function _qbL()
local jI1=_O92rD.Method
yAbE=(jI1==((_XcE[7]("XVcXGDXcfeYe",(0x53),4)))or jI1==((_XcE[7]("DeWsGDGfWAYffq",(0xc2),2))))
_rx75p=(jI1==((_XcE[7]("YWAtDXcAsDGs",(0x63),2)))or jI1==((_XcE[7]("qAbzbzqsRDqcqzqqtfRqXRtGRe",(0x91),4))))
end
_qbL()
local _Gbuh
_Gbuh=hookmetamethod(game,((_XcE[7]("DcqbGDfARRAGqztXRfVs",(0x2a),3))),function(self,...)
if maCxI and not _dvJr then
local CAGd=getnamecallmethod()
local e81Ic=(yAbE and CAGd==((_XcE[7]("GcebWYWGcWcccR",(0x3),1))))
or(_rx75p and(CAGd==((_XcE[7]("XqqtqVqcXtqVRVtDRRXDqtXsXX",(0xe5),5)))
or CAGd==((_XcE[7]("YVfezszAVezq",(0x3c),5)) .. (_XcE[7]("AtARbzzRVWzq",(0x3c),5)) .. (_XcE[7]("AcctzXsAzsbY",(0x3c),5)) .. (_XcE[7]("fbfAzzsDzcbD",(0x3c),5)) .. (_XcE[7]("fcAVsW",(0x3c),5)))
or CAGd==((_XcE[7]("sbfRfRAqscszARAeVVseVDzAsY",(0x45),4)) .. (_XcE[7]("AVfRcAAsstAWAfAesYsWzVsczz",(0x45),4)))))
if e81Ic then
local FHw={...}
if CAGd==((_XcE[7]("eVeWWbWeDDGeYf",(0xd8),2)))then
local yEAIu,_HIjlb=FHw[(0x33c-0x33b)],FHw[(0x279-0x277)]
if typeof(yEAIu)==((_XcE[7]("seXseRYeDcDzet",(0x1c),3)))and typeof(_HIjlb)==((_XcE[7]("WzfDfAAcARssAW",(0x53),6)))then
local _sYIxQ=maCxI.aim-yEAIu
if _sYIxQ.Magnitude>(0.001*1.0)then
FHw[(0x1a-0x18)]=_sYIxQ.Unit*_HIjlb.Magnitude
return _Gbuh(self,_DZD6X(FHw))
end
end
else
local _mij=FHw[(0x24-0x23)]
if typeof(_mij)==((_XcE[7]("YeAtfc",(0x31),5)))then
local _kvP1n=maCxI.aim-_mij.Origin
if _kvP1n.Magnitude>(0.001*1.0)then
FHw[(0x36b-0x36a)]=Ray.new(_mij.Origin,_kvP1n.Unit*_mij.Direction.Magnitude)
return _Gbuh(self,_DZD6X(FHw))
end
end
end
end
end
return _Gbuh(self,...)
end)
local _Yne=BDX4V:Tab({Title=((_XcE[7]("XWbAzRDscqfb",(0x53),1))),Icon=((_XcE[7]("fGGzDqRGsAWqzetfDV",(0x5b),3)))})
local xdruJ=_Yne:Section({Title=((_XcE[7]("DWcXADWtcqcGGRAqfDYRAqse",(0x7b),4))),Opened=(((0x1+0x0)==0x1))})
xdruJ:Toggle({
Title=((_XcE[7]("tzfXYRGWYqfGcbeqeYfXGcqe",(0x6e),1))),
Value=_O92rD.Enabled,
Callback=function(X0tsw)
_O92rD.Enabled=X0tsw
if not X0tsw then maCxI=nil end
end,
})
xdruJ:Toggle({
Title=((_XcE[7]("efczAfWYDsWGAGDsWqzsqWRYVDRczs",(0x87),1))),
Value=_O92rD.Visibility,
Callback=function(RFzJ)
_O92rD.Visibility=RFzJ
end,
})
xdruJ:Toggle({
Title=((_XcE[7]("zbsRRfVRzVXeVXbqDbRtReGV",(0x2e),6))),
Value=_O92rD.TeamCheck,
Callback=function(_UBeKl)
_O92rD.TeamCheck=_UBeKl
end,
})
xdruJ:Toggle({
Title=((_XcE[7]("VsRteeqcRcWqRWRDGAXzWXcW",(0x3),6))),
Value=_O92rD.MissMode,
Callback=function(lDO7b)
_O92rD.MissMode=lDO7b
end,
})
xdruJ:Slider({
Title=((_XcE[7]("tfYXWsXfWAGAeWfeAqtsRctRtt",(0x4f),4))),
Step=(0x1da-0x1d9),
Value={Min=(0x2e5-0x2e5),Max=(0x1a*0x3+0x16),Default=_O92rD.HitChance},
Callback=function(Rzb)
_O92rD.HitChance=Rzb
end,
})
xdruJ:Dropdown({
Title=((_XcE[7]("tRfqcVDActAqDXYWfXescRcW",(0x3d),5))),
Values={((_XcE[7]("DRVDccefYzqV",(0xd3),3))),((_XcE[7]("bzXbbfqDVAbctVcqcG",(0x1d),1)))},
Value=_O92rD.TargetType,
Callback=function(_wOtJ)
_O92rD.TargetType=_wOtJ
end,
})
xdruJ:Dropdown({
Title=((_XcE[7]("bAztAtbDtRsttARczfRcXXbV",(0xdf),2))),
Values={((_XcE[7]("ARVzYVAfzRcG",(0x38),2))),((_XcE[7]("AWAWcRzVsffX",(0x29),2))),((_XcE[7]("VDVzAWRAtbzVXqqcVe",(0xec),2)))},
Value=_O92rD.TargetPart,
Callback=function(DgFX)
_O92rD.TargetPart=DgFX
end,
})
xdruJ:Dropdown({
Title=((_XcE[7]("XXbWfzeDcWcWWbDseWAGWceG",(0x5f),1))),
Values={((_XcE[7]("WYsAzRGGftVXYDzebDctsqbX",(0x8d),4))),((_XcE[7]("AtWYeRAVGqGqfWDRetfGGAtY",(0x6f),5)))},
Value=_O92rD.Priority,
Callback=function(KQf6h)
_O92rD.Priority=KQf6h
end,
})
xdruJ:Dropdown({
Title=((_XcE[7]("DbcffseRcRcWeVAXfXGffqcW",(0x43),5))),
Values={((_XcE[7]("VXRbAqbYttsc",(0x6),2))),((_XcE[7]("eGDbWYGzWVYzcX",(0xcf),2))),((_XcE[7]("YRGtGscRGAfcAqfYfqszzqzeAf",(0x3f),6)))},
Value=_O92rD.Method,
Callback=function(zF6)
_O92rD.Method=zF6
_qbL()
end,
})
xdruJ:Slider({
Title=((_XcE[7]("GRGzWAfWVWeXeAbDtRWq",(0xf7),4))),
Step=(0x363-0x362),
Value={Min=(0xc8-0xbe),Max=(0xc*0x2+0x1dc),Default=_O92rD.FOV},
Callback=function(_gNQy)
_O92rD.FOV=_gNQy
end,
})
xdruJ:Slider({
Title=((_XcE[7]("DbWAXRYtGbeDczcGWzscAeGR",(0x5d),2))),
Step=((10+0x174)-0x174),
Value={Min=(0x10a-0xd8),Max=(0x147f-0xf7),Default=_O92rD.MaxDistance},
Callback=function(UBR)
_O92rD.MaxDistance=UBR
end,
})
xdruJ:Toggle({
Title=((_XcE[7]("zsbbccqRVfff",(0x21),2))),
Value=_O92rD.Prediction,
Callback=function(_l0dO)
_O92rD.Prediction=_l0dO
end,
})
xdruJ:Slider({
Title=((_XcE[7]("VDbeccVDqYAtRfqXsX",(0x8),2))),
Step=(0.1*1.0),
Value={Min=(0.1*1.0),Max=(0x4e-0x4b),Default=_O92rD.PredictAmount},
Callback=function(_ps4m)
_O92rD.PredictAmount=_ps4m
end,
})
end)();
local _djjn=BDX4V:Tab({
Title=((_XcE[7]("sbfYGWffAzcsztbGfXVDRbAD",(0x17),2))),
Icon=((_XcE[7]("tsXRXWeXXWeAeAWbDA",(0xed),2))),
})
if _XcE[6](_XcE[10][5])~=978884726 then error(0xb512) end
local eFr=_djjn:Section({Title=((_XcE[7]("eDWGsbtzXcVWWeqqqRtbzfeY",(0xd),3))),Opened=((not(0x1==0x0)))})
eFr:Toggle({
Title=((_XcE[7]("szVetWqtRbeqqfbDDctGRzGG",(0x24),6))),
Value=_v7ABZ,
Callback=function(EupK)
_v7ABZ=EupK and((0x0==0x0))or(((1+1)==0x1))
_CsWu9(((_XcE[7]("tsRbqDXcRDtGtAtWXtXY",(0xaf),4))),_v7ABZ)
end,
})
if _XcE[6](_XcE[10][1])~=632865658 then error(0x6d93) end
eFr:Slider({
Title=((_XcE[7]("ReXRWDtYRtYeXDWsfVGfYGAY",(0xe2),6))),
Step=((1+0x1bb)-0x1bb),
Value={Min=((1+0x2e6)-0x2e6),Max=((10+0x1ba)-0x1ba),Default=((2+0xad)-0xad)},
Callback=function(_IaA)
_CsWu9(((_XcE[7]("YzfWAecWAtftfRzD",(0xb5),5))),_IaA)
end,
})
eFr:Button({
Title=((_XcE[7]("VtetVctDWs",(0x3d),6)) .. (_XcE[7]("XfRWtXDeqs",(0x3d),6)) .. (_XcE[7]("VDRGeAqVtD",(0x3d),6)) .. (_XcE[7]("qsRfDA",(0x3d),6))),
Callback=function()
_CsWu9(((_XcE[7]("YYffzssDVDscVsRXqAXA",(0x63),1))))
end,
})
eFr:Button({
Title=((_XcE[7]("eAYsDRXecDeeGzAt",(0xe8),6)) .. (_XcE[7]("GRtYDAcseRWYffYW",(0xe8),6)) .. (_XcE[7]("XVXtYGXXeDfqDbDe",(0xe8),6))),
Callback=function()
if not _v7ABZ then
return
end
_CsWu9(((_XcE[7]("fVYzczYbcDYGYRcRAGcRAXfV",(0xa3),5))))
end,
})
if(((1216*3791+2)%65)==0x36)then end
local cNA5={
TargetName=nil,
TeamCheck=(((1+1)==0x1)),
MarkerColor=Color3.fromRGB((0x0-0x0),(0x6a*0x2+0x2b),(0x1f*0x3+0x7)),
ViewMode=((_XcE[7]("RWffbGGfecDtWzczbRRtXXWs",(0x21),3))),
ViewEnabled=(((1+1)==0x1)),
SavedView=nil,
UnlockZoom=(((0x1-0x1)==0x2)),
SavedZoom=nil,
AimMode=((_XcE[7]("zDRAqAVWecDbbDtqWRqXDtGXRqeVGR",(0xfc),4))),
AimEnabled=(((0x1-0x1)==0x2)),
AimContinuous=((not(0x0==0x0))),
AimRange=(0xc8-0x96),
SelfMode=((_XcE[7]("cssXbDcWAARVVGVYtYbDVXeDttRWWq",(0x3a),6))),
SelfEnabled=((2<1)),
SelfContinuous=(((1+1)==0x1)),
SelfRange=(0x15*0x2+0x8),
}
if(((2503*4046+5)%63)==0x3)then end
local euV21=((_XcE[7]("YcqYqcVtteDVbeAAsf",(0xca),2)))
local function _Vxu4(_whiuA)
if _XcE[6](_XcE[10][2])~=2543086104 then error(0xbf23) end
if _whiuA==_EXQg then
return _whiuA.Name..euV21
end
return _whiuA.Name
end
local function ViEax(_a0g)
if type(_a0g)~=((_XcE[7]("XWXfeRDbDbDA",(0xe9),4)))then
return nil
end
if(((157*2368+4)%91)==0x7)then end
return(_a0g:gsub(((_XcE[7]("bqXXccYAARbeqqzYqYVGbfWXRYqY",(0xe1),1))),""))
end
if _XcE[6](_XcE[10][3])~=3053783178 then error(0x36ff) end
local function _JAWP()
if _XcE[6](_XcE[10][4])~=2051791931 then error(0xb27e) end
local R11w={}
for _dWR87,eUY7 in ipairs(_GqfQ:GetPlayers())do
table.insert(R11w,_Vxu4(eUY7))
end
if _XcE[6](_XcE[10][5])~=978884726 then error(0x6053) end
table.sort(R11w,function(b5FfC,p48C)
return string.lower(b5FfC)<string.lower(p48C)
end)
return R11w
end
local function _OtFq(dnIJR)
if not dnIJR then
return nil
end
if(((534*1855+2)%60)==0x2e)then end
for bijil,Zaq2 in ipairs(_GqfQ:GetPlayers())do
if Zaq2.Name==dnIJR then
return Zaq2
end
end
if(((1412*2097+4)%38)==0x16)then end
return nil
end
local function _UkF(w49)
if(((62*2078+1)%30)==0x1a)then end
local pg3=_EXQg.Team
if _XcE[6](_XcE[10][1])~=632865658 then error(0x7ae0) end
return(_XcE[9])({3,1,14,1,6},{nil},pg3)and w49~=_EXQg and w49.Team==pg3
end
if _XcE[6](_XcE[10][2])~=2543086104 then error(0x6d8c) end
local function _udEon(ecs6F)
if(((3935*3349+3)%31)>=0x1f)then end
local fmAnt=ecs6F and ecs6F.Character
if _XcE[6](_XcE[10][3])~=3053783178 then error(0xd963) end
if not fmAnt then
return nil
end
local AG4=fmAnt:FindFirstChildOfClass(((_XcE[7]("tstfXceRezDtWXeb",(0xbc),6))))
if not AG4 or AG4.Health<=(0x74-0x74)then
return nil
end
if _XcE[6](_XcE[10][4])~=2051791931 then error(0x3c7b) end
local Iiw=fmAnt:FindFirstChild(((_XcE[7]("VqzAzfRV",(0x5e),2)) .. (_XcE[7]("VzVbVqVY",(0x5e),2)) .. (_XcE[7]("zzzcVqqe",(0x5e),2)) .. (_XcE[7]("zzzWbVqW",(0x5e),2))))
if not Iiw then
Iiw=AG4.RootPart
end
return Iiw
end
if(((3790*2771+4)%21)==0x14)then end
local function mce9(_U7Ua,zpGkD)
local kpZBM=_udEon(_EXQg)
local m4l9y=workspace.CurrentCamera
if not kpZBM or not m4l9y then
return nil
end
if(((3378*3238+3)%35)==0xf)then end
local I2z=kpZBM.Position
if _XcE[6](_XcE[10][5])~=978884726 then error(0x2aad) end
local bpK=m4l9y.CFrame.Position
local _sexK=m4l9y.CFrame.LookVector
local _LCE=nil
local _ZIZrX=nil
for ynwIU,VKsWA in ipairs(_GqfQ:GetPlayers())do
if VKsWA~=_EXQg and not(cNA5.TeamCheck and _UkF(VKsWA))then
local _xBub=_udEon(VKsWA)
if(((1516*20+6)%26)>=0x1a)then end
if _xBub then
local _Nzn=(_xBub.Position-I2z).Magnitude
if _Nzn<=zpGkD then
local Oy8X0
if _XcE[6](_XcE[10][1])~=632865658 then error(0x578e) end
if _U7Ua==((_XcE[7]("sYXseAXAVqscfzGqDGRbYDXDVtXDAX",(0x76),3)))then
local FqHg=_xBub.Position-bpK
Oy8X0=FqHg.Magnitude>(0.001+0x0)and _sexK:Dot(FqHg.Unit)or-(0x275-0x273)
elseif _U7Ua==((_XcE[7]("sYfRYbbVzccWzzVsAsbbRRsbbtRVze",(0xf9),2)))then
Oy8X0=(_XcE[9])({3,1,16},{},_Nzn)
else
Oy8X0=_Nzn
end
if _XcE[6](_XcE[10][2])~=2543086104 then error(0xfa0d) end
if not _ZIZrX or Oy8X0>_ZIZrX then
_ZIZrX=Oy8X0
_LCE=VKsWA
end
end
end
end
end
return _LCE
end
local function _P3o(_SANi,eVbE,_D4rA)
if _SANi then
local Sw4=_OtFq(cNA5.TargetName)
if(((2394*4024+3)%84)==0x51)then end
if not Sw4 or Sw4==_EXQg then
return nil
end
if cNA5.TeamCheck and _UkF(Sw4)then
return nil
end
if _udEon(Sw4)then
return Sw4
end
return nil
end
if(((2551*3244+1)%61)==0x8)then end
return mce9(eVbE,_D4rA)
end
local OL7Ra=nil
if(((3017*271+6)%16)==0x3)then end
local _UZI=nil
if(((3216*1620+2)%71)>=0x47)then end
local _GKt=nil
local Z9NXi=nil
if(((269*2139+6)%52)>=0x34)then end
local FAKUs=nil
local _VA9Ft=nil
if _XcE[6](_XcE[10][3])~=3053783178 then error(0x26c0) end
local xmdI9=((0+0xe9)-0xe9)
if _XcE[6](_XcE[10][4])~=2051791931 then error(0x49e6) end
local function L9F()
if(((2392*977+5)%86)==0x1e)then end
if OL7Ra then
OL7Ra:Destroy()
end
if(((2784*2371+3)%17)>=0x11)then end
OL7Ra=nil
_UZI=nil
_GKt=nil
if(((336*1253+6)%49)>=0x31)then end
Z9NXi=nil
if(((719*2567+4)%13)==0x8)then end
FAKUs=nil
if _XcE[6](_XcE[10][5])~=978884726 then error(0xfbba) end
_VA9Ft=nil
xmdI9=(0x2a-0x2a)
end
if _XcE[6](_XcE[10][1])~=632865658 then error(0xfef1) end
local function FQp(JiyB)
if FAKUs then
FAKUs.Color=JiyB
end
if _XcE[6](_XcE[10][2])~=2543086104 then error(0xae0d) end
if _VA9Ft then
_VA9Ft.Color=JiyB
end
if _GKt then
_GKt.BackgroundColor3=JiyB
end
end
local function wvMB()
local D5KxM=_EXQg:FindFirstChildOfClass(((_XcE[7]("YVfbfcAsfbAzYXsezb",(0x35),5))))
if not D5KxM then
return nil
end
if _XcE[6](_XcE[10][3])~=3053783178 then error(0x2bee) end
local kPFz=Instance.new(((_XcE[7]("WDGfDDGActYffRfzAqAcsbfR",(0x54),6))))
if(((565*2352+2)%69)==0x3c)then end
kPFz.Name=((_XcE[7]("stADzezqbX",(0x71),2)) .. (_XcE[7]("AqsczsVWzR",(0x71),2)) .. (_XcE[7]("zfsXztzzbG",(0x71),2)) .. (_XcE[7]("ADscsfsfVt",(0x71),2)))
if(((3154*312+5)%70)==0x1)then end
kPFz.Size=UDim2.fromOffset((0x9d8-0x97e),(0x38c-0x332))
kPFz.AlwaysOnTop=(((2-1)==0x1))
kPFz.LightInfluence=(0x25e-0x25e)
if _XcE[6](_XcE[10][4])~=2051791931 then error(0x3e3e) end
kPFz.MaxDistance=(0x9*0x6f+0x1)
kPFz.StudsOffset=Vector3.new((0x0-0x0),(1.5*1.0),(0xbb-0xbb))
if _XcE[6](_XcE[10][5])~=978884726 then error(0xe18f) end
kPFz.ClipsDescendants=(((0x1-0x1)==0x2))
if(((2840*140+6)%82)==0x26)then end
local _m3M2u=Instance.new(((_XcE[7]("stsRzesfqz",(0x71),2))))
if _XcE[6](_XcE[10][1])~=632865658 then error(0x20a9) end
_m3M2u.Name=((_XcE[7]("qDYeWDceqezW",(0xd0),3)))
_m3M2u.AnchorPoint=Vector2.new((0.5+0x0),(0.5*1.0))
if _XcE[6](_XcE[10][2])~=2543086104 then error(0xa02f) end
_m3M2u.Position=UDim2.fromScale((0.5*1.0),(0.5*1.0))
if _XcE[6](_XcE[10][3])~=3053783178 then error(0x3724) end
_m3M2u.Size=UDim2.fromScale((0.6+0x0),(0.6*1.0))
if(((1330*3885+2)%56)==0xd)then end
_m3M2u.BackgroundColor3=cNA5.MarkerColor
_m3M2u.BackgroundTransparency=(0.85+0x0)
_m3M2u.Rotation=(0x16*0x2+0x1)
_m3M2u.Parent=kPFz
local XbD=Instance.new(((_XcE[7]("VWVGVfbVbXRAXstG",(0x38),2))))
XbD.Thickness=((3+0x235)-0x235)
XbD.Color=cNA5.MarkerColor
XbD.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((72*3903+6)%45)>=0x2d)then end
XbD.Parent=_m3M2u
local rOyha=Instance.new(((_XcE[7]("GsWAYVGefG",(0xc7),2))))
rOyha.Name=((_XcE[7]("bGzGVsVfVtqWbzbVqGbARz",(0x80),4)))
if(((747*3817+1)%21)==0xe)then end
rOyha.AnchorPoint=Vector2.new((0.5*1.0),(0.5+0x0))
if(((3173*1318+3)%49)>=0x31)then end
rOyha.Position=UDim2.fromScale((0.5*1.0),(0.5*1.0))
if _XcE[6](_XcE[10][4])~=2051791931 then error(0xe226) end
rOyha.Size=UDim2.fromScale((0.32*1.0),(0.32*1.0))
rOyha.BackgroundTransparency=(0x2cb-0x2ca)
if _XcE[6](_XcE[10][5])~=978884726 then error(0x6521) end
rOyha.Rotation=((45+0x340)-0x340)
if _XcE[6](_XcE[10][1])~=632865658 then error(0xe9af) end
rOyha.Parent=kPFz
local NH9a=Instance.new(((_XcE[7]("ARcWcRsczfbsbDVs",(0x52),1))))
NH9a.Thickness=(0x2e-0x2c)
if(((2242*817+1)%45)==0x15)then end
NH9a.Color=cNA5.MarkerColor
if(((198*3878+6)%71)==0x2a)then end
NH9a.Transparency=(0.25*1.0)
NH9a.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
NH9a.Parent=rOyha
kPFz.Parent=D5KxM
if(((1462*1738+6)%75)>=0x4b)then end
OL7Ra=kPFz
if _XcE[6](_XcE[10][2])~=2543086104 then error(0xd724) end
_GKt=_m3M2u
if _XcE[6](_XcE[10][3])~=3053783178 then error(0xb740) end
Z9NXi=rOyha
if _XcE[6](_XcE[10][4])~=2051791931 then error(0x9e93) end
FAKUs=XbD
_VA9Ft=NH9a
if(((1513*2478+1)%55)==0x23)then end
xmdI9=(0x1b5-0x1b5)
if(((1828*1921+6)%13)==0x9)then end
return kPFz
end
local function _Akq7K(wFOi5)
if not wFOi5 then
L9F()
if(((1773*2545+6)%85)==0x4f)then end
return
end
if OL7Ra and not OL7Ra.Parent then
L9F()
end
if _XcE[6](_XcE[10][5])~=978884726 then error(0x8704) end
local NyL0=_udEon(wFOi5)
if(((227*1182+4)%83)>=0x53)then end
if not NyL0 then
L9F()
return
end
if(((1241*3528+3)%64)==0x39)then end
if not OL7Ra then
wvMB()
end
if OL7Ra then
OL7Ra.Adornee=NyL0
_UZI=wFOi5
end
end
if(((1268*3927+2)%89)>=0x59)then end
local MTAmY={
[((_XcE[7]("qVzecXbebcGsWcWXtccscGXt",(0xf7),3)))]={mode=Enum.CameraMode.Classic,min=(0x3*0x2+0x2),max=(12.5*1.0),text=((_XcE[7]("GcWAXRcfYqeWAsYeWbfVfDGR",(0x5c),2)))},
[((_XcE[7]("XtDqcfeRWAADDWcGzsfzfWVf",(0xb0),6)))]={mode=Enum.CameraMode.LockFirstPerson,min=(0.5*1.0),max=(0.5+0x0),text=((_XcE[7]("GRfbfsWcAfYbWeDWGYcADbWb",(0x55),5)))},
[((_XcE[7]("XYtfbqDcebqDDfDztzYYYsXV",(0x9d),2)))]={mode=Enum.CameraMode.Classic,min=(12.5*1.0),max=(12.5+0x0),text=((_XcE[7]("AWDVXesDXzqe",(0xdf),1)) .. (_XcE[7]("AGWzXAsqXeqs",(0xdf),1)) .. (_XcE[7]("AYGWXzsqteqA",(0xdf),1)) .. (_XcE[7]("AqWsqVsDqqte",(0xdf),1)) .. (_XcE[7]("AtWetbsbtbRG",(0xdf),1)))},
}
if(((399*1322+5)%19)==0x2)then end
local function tPsO()
if not cNA5.UnlockZoom then
return
end
if(((255*1999+4)%31)==0x1c)then end
pcall(function()
_EXQg.CameraMinZoomDistance=(0.5*1.0)
_EXQg.CameraMaxZoomDistance=(0x43d-0x2ad)
end)
end
if(((691*2249+4)%76)==0x25)then end
local function _hsa()
if not cNA5.ViewEnabled then
return
end
local _wy8=MTAmY[cNA5.ViewMode]or MTAmY[((_XcE[7]("VRzbzsRcsfbWResWVYqAsbbb",(0x9d),5)))]
if(((378*1335+2)%83)>=0x53)then end
local NgZV=_wy8.min
if _XcE[6](_XcE[10][1])~=632865658 then error(0x486e) end
local _j5hYo=_wy8.max
if cNA5.UnlockZoom and cNA5.ViewMode==((_XcE[7]("tYWYGzXfWAfbeDYAARDecfAe",(0x4f),4)))then
NgZV=(0.5+0x0)
if(((955*1701+6)%84)==0x29)then end
_j5hYo=(0x39d0-0x3840)
end
if(((836*3662+4)%51)>=0x33)then end
pcall(function()
_EXQg.CameraMaxZoomDistance=_j5hYo
_EXQg.CameraMinZoomDistance=NgZV
_EXQg.CameraMode=_wy8.mode
local _bxo=workspace.CurrentCamera
if _bxo then
_bxo.CameraType=Enum.CameraType.Custom
end
end)
end
local function faiNZ(_bCK)
if _bCK then
if not cNA5.SavedView then
cNA5.SavedView={
mode=_EXQg.CameraMode,
min=_EXQg.CameraMinZoomDistance,
max=_EXQg.CameraMaxZoomDistance,
}
end
if(((756*423+1)%55)==0x36)then end
cNA5.ViewEnabled=((1<2))
_hsa()
else
cNA5.ViewEnabled=((not(0x0==0x0)))
if(((2286*3973+1)%41)==0x6)then end
if cNA5.UnlockZoom then
tPsO()
elseif cNA5.SavedView then
pcall(function()
_EXQg.CameraMode=cNA5.SavedView.mode
_EXQg.CameraMaxZoomDistance=cNA5.SavedView.max
_EXQg.CameraMinZoomDistance=cNA5.SavedView.min
end)
cNA5.SavedView=nil
end
end
end
if _XcE[6](_XcE[10][2])~=2543086104 then error(0xd2ef) end
local function _PY4lv(_Wvp88)
if _XcE[6](_XcE[10][3])~=3053783178 then error(0x5600) end
cNA5.UnlockZoom=_Wvp88
if _Wvp88 then
if not cNA5.SavedZoom then
cNA5.SavedZoom={
min=_EXQg.CameraMinZoomDistance,
max=_EXQg.CameraMaxZoomDistance,
}
end
if(((470*1157+2)%32)==0x1e)then end
if cNA5.ViewEnabled then
_hsa()
else
tPsO()
end
else
if(((432*3751+5)%34)>=0x22)then end
if cNA5.ViewEnabled then
_hsa()
elseif cNA5.SavedZoom then
pcall(function()
_EXQg.CameraMaxZoomDistance=cNA5.SavedZoom.max
_EXQg.CameraMinZoomDistance=cNA5.SavedZoom.min
end)
end
cNA5.SavedZoom=nil
end
end
if(((1772*2451+6)%29)==0x9)then end
local _EFgt=BDX4V:Tab({
Title=((_XcE[7]("XczDbcXqVsbctsVVsqDXcGfG",(0x31),5))),
Icon=((_XcE[7]("tVebee",(0xeb),1))),
})
local bhAV=_EFgt:Section({
Title=((_XcE[7]("ccADRRWcVXGXqeAXqDeGfbXG",(0xfa),3))),
Icon=((_XcE[7]("RcXztWtA",(0x14),2))),
Opened=((0x0==0x0)),
})
local BwKR=bhAV:Dropdown({
Title=((_XcE[7]("bzDsDWqzXcDtqfWYDtRADGDe",(0x13),4))),
Values=_JAWP(),
Value=nil,
SearchBarEnabled=((1<2)),
Callback=function(C1BSA)
cNA5.TargetName=ViEax(C1BSA)
end,
})
bhAV:Colorpicker({
Title=((_XcE[7]("WqAbcRGVAYzWGfsWzRYfbVsf",(0x85),4))),
Default=Color3.fromRGB((0x2f6-0x2f6),(0x43*0x2+0x79),((100+0x4)-0x4)),
Callback=function(dB7wM)
cNA5.MarkerColor=dB7wM
FQp(dB7wM)
end,
})
if _XcE[6](_XcE[10][4])~=2051791931 then error(0x9b32) end
bhAV:Toggle({
Title=((_XcE[7]("AXeDDGzVtRRtbRqGzVqAsWVV",(0xd4),1))),
Value=((2<1)),
Callback=function(fHj)
cNA5.TeamCheck=fHj
end,
})
bhAV:Toggle({
Title=((_XcE[7]("qebWbDXfsszstDsRVzts",(0x2e),5)) .. (_XcE[7]("sfVGXcVGbcXXzWbRtcVz",(0x2e),5)) .. (_XcE[7]("sXXeVWzeXcsezftfssbb",(0x2e),5))),
Value=((2<1)),
Callback=function(_LScdl)
_PY4lv(_LScdl)
end,
})
bhAV:Button({
Title=((_XcE[7]("fXseGAARVGcR",(0x3e),2)) .. (_XcE[7]("fzAsYssbVRcb",(0x3e),2)) .. (_XcE[7]("fAAcGczRVGcR",(0x3e),2))),
Callback=function()
local _kqpnj=_JAWP()
if BwKR then
BwKR.Values=_kqpnj
BwKR:Refresh(_kqpnj)
end
if cNA5.TargetName and not _OtFq(cNA5.TargetName)then
cNA5.TargetName=nil
end
end,
})
if(((2948*1487+1)%61)==0x17)then end
local CXb=_EFgt:Section({
Title=((_XcE[7]("tsVVsqDXcGfGDfccYfeWcXYD",(0x3a),5))),
Opened=((0x0==0x0)),
})
CXb:Dropdown({
Title=((_XcE[7]("WzGAsDGscWVqAbsGbfzfzXRW",(0x85),6))),
Values={((_XcE[7]("DDGXszWecVzYYtAfbbsqscRz",(0x8d),6))),((_XcE[7]("GbWRtGcqGWesfAGfDDcecAWG",(0x66),2))),((_XcE[7]("GfzebsczscVtccVbqDfYbVqY",(0xa3),4)))},
Value=((_XcE[7]("cAeXGVARGYXfsVXWRtVGzzbG",(0xba),1))),
Callback=function(EfnAL)
cNA5.ViewMode=EfnAL
if cNA5.ViewEnabled then
_hsa()
end
end,
})
CXb:Toggle({
Title=((_XcE[7]("fzGcXfzfte",(0x7c),5)) .. (_XcE[7]("WGfDRDXczs",(0x7c),5)) .. (_XcE[7]("WbDbzXXGXz",(0x7c),5)) .. (_XcE[7]("fcWsqX",(0x7c),5))),
Value=((0x0==0x1)),
Callback=function(MjKZ)
faiNZ(MjKZ)
end,
})
local _xtGWP=_EFgt:Section({
Title=((_XcE[7]("XGqGefGsRf",(0xb3),2)) .. (_XcE[7]("qzWWDsRteA",(0xb3),2)) .. (_XcE[7]("eYDqRzWYDf",(0xb3),2)) .. (_XcE[7]("WtWfts",(0xb3),2))),
Opened=(((2-1)==0x1)),
})
_xtGWP:Dropdown({
Title=((_XcE[7]("cRYcWWsGzWGc",(0x52),2))),
Values={((_XcE[7]("bctVeseGbzsbcWWYDVVDYfXRzGXAAq",(0x75),3))),((_XcE[7]("RbeWGYRceVcRWfWAfAGYWWsYfDccVX",(0xb7),6))),((_XcE[7]("sfAqcDDXVfqzzYRRRDcRXAWzDYsRYD",(0x48),3)))},
Value=((_XcE[7]("fcYtWqzbAfGGVRAsczbXbcftzXbbAD",(0x18),2))),
Callback=function(HyS)
cNA5.AimMode=HyS
end,
})
if(((2930*3531+6)%57)>=0x39)then end
_xtGWP:Toggle({
Title=((_XcE[7]("eWYbYAWsWeGWADDAWczVqqtG",(0x86),1))),
Value=((2<1)),
Callback=function(ov7Ht)
cNA5.AimEnabled=ov7Ht
end,
})
local VRm=_xtGWP:Slider({
Title=((_XcE[7]("RGeRYbefDqcfGcGzAGGWcczX",(0xc8),6))),
Step=(0x155-0x154),
Value={Min=(0x228-0x228),Max=(0x7d0-0x708),Default=((50+0x1bf)-0x1bf)},
Callback=function(tv6vS)
cNA5.AimRange=tv6vS
end,
})
if _XcE[6](_XcE[10][5])~=978884726 then error(0xaaab) end
_xtGWP:Input({
Title=((_XcE[7]("tDAbYcGAfbcWcXDADsfqqetAsVXfXs",(0x71),1))),
Value="",
Placeholder=((_XcE[7]("WsWDGqWGYzGcct",(0x51),6))),
Callback=function(DoxUD)
local igQ4C=tonumber(DoxUD)
if not igQ4C then
return
end
igQ4C=math.clamp(math.floor(igQ4C+(0.5*1.0)),(0x334-0x334),(0x578-0x4b0))
cNA5.AimRange=igQ4C
if VRm then
VRm:Set(igQ4C)
end
end,
})
if(((1133*1175+6)%13)==0x7)then end
_xtGWP:Toggle({
Title=((_XcE[7]("YVWcDAAYWbGe",(0xec),5)) .. (_XcE[7]("YVGcebAfeeeq",(0xec),5)) .. (_XcE[7]("YVWcDDAfGteA",(0xec),5)) .. (_XcE[7]("YbWAGXAfGtWb",(0xec),5))),
Value=((0x0==0x1)),
Callback=function(_dhwl)
cNA5.AimContinuous=_dhwl
end,
})
local HNQFY=_EFgt:Section({
Title=((_XcE[7]("fteYWVfcGeRqzWtRtGzttsXY",(0xf7),5))),
Opened=((not(0x1==0x0))),
})
HNQFY:Dropdown({
Title=((_XcE[7]("fcesczcGsAbR",(0x54),3))),
Values={((_XcE[7]("WbcfzfAbWAGARXqcqYfXssVcsRqbfW",(0x6b),3))),((_XcE[7]("VGsAfcRYqXsqbGqWzWRcXAVctsXYqV",(0xcf),2)))},
Value=((_XcE[7]("sbcYGWVDzqczsezXfXVWqYAWVcqDsA",(0x2),2))),
Callback=function(bQW)
cNA5.SelfMode=bQW
end,
})
HNQFY:Toggle({
Title=((_XcE[7]("ARRGbcsqbXqGzRtqte",(0xd9),4)) .. (_XcE[7]("AeRVRtsRtbqcztRVqA",(0xd9),4))),
Value=(((1+1)==0x1)),
Callback=function(T1bVy)
cNA5.SelfEnabled=T1bVy
end,
})
if _XcE[6](_XcE[10][1])~=632865658 then error(0x5a59) end
local mnqZt=HNQFY:Slider({
Title=((_XcE[7]("AsWVeAfeWWGVfbWXWXzeqWXe",(0xf2),5))),
Step=(0x1cb-0x1ca),
Value={Min=((0+0x1e1)-0x1e1),Max=(0x446-0x37e),Default=(0x13*0x2+0xc)},
Callback=function(zD2q)
cNA5.SelfRange=zD2q
end,
})
HNQFY:Input({
Title=((_XcE[7]("DtAYcVDscYAReecsfAeGcXYsGcAzfA",(0x3f),5))),
Value="",
Placeholder=((_XcE[7]("VfbzVDcXcefcfs",(0xd4),1))),
Callback=function(UtexN)
local _q9s=tonumber(UtexN)
if not _q9s then
return
end
_q9s=math.clamp(math.floor(_q9s+(0.5*1.0)),(0xf7-0xf7),(0x7*0x1c+0x4))
cNA5.SelfRange=_q9s
if mnqZt then
mnqZt:Set(_q9s)
end
end,
})
if(((4033*94+4)%11)==0x3)then end
HNQFY:Toggle({
Title=((_XcE[7]("VAqVDGscRRGeccfq",(0x75),3)) .. (_XcE[7]("sDzReeceDzsGDGVs",(0x75),3)) .. (_XcE[7]("AfVtzAYffbYfsYeb",(0x75),3)) .. (_XcE[7]("VWRYXRbWAcAq",(0x75),3))),
Value=((0x0==0x1)),
Callback=function(_ZXn2n)
cNA5.SelfContinuous=_ZXn2n
end,
})
if(((2876*1180+1)%55)==0x7)then end
local function Fcx()
local _dEmnA=_JAWP()
if BwKR then
BwKR.Values=_dEmnA
if _XcE[6](_XcE[10][2])~=2543086104 then error(0x6e08) end
BwKR:Refresh(_dEmnA)
end
if cNA5.TargetName and not _OtFq(cNA5.TargetName)then
cNA5.TargetName=nil
end
end
_GqfQ.PlayerAdded:Connect(function()
task.defer(Fcx)
end)
if(((2591*1526+6)%64)==0x3b)then end
_GqfQ.PlayerRemoving:Connect(function()
task.defer(Fcx)
end)
local N1lZy=(((0x1-0x1)==0x2))
if _XcE[6](_XcE[10][3])~=3053783178 then error(0xb485) end
local _sQo9c=(0x0-0x0)
local fvOO=(0x218-0x218)
if _XcE[6](_XcE[10][4])~=2051791931 then error(0x865b) end
local function _PZI(tMu)
if(((3349*140+2)%73)==0x36)then end
local _MkqE=_EXQg.Character
if _XcE[6](_XcE[10][5])~=978884726 then error(0x313f) end
local _g7Y=_MkqE and _MkqE:FindFirstChildOfClass(((_XcE[7]("DDXzXfeAeXeGDtWs",(0xdd),4))))
if not _g7Y then
return
end
if tMu then
if _g7Y.AutoRotate then
_g7Y.AutoRotate=(((0x1-0x1)==0x2))
if _XcE[6](_XcE[10][1])~=632865658 then error(0xd8c8) end
N1lZy=(((0x1+0x0)==0x1))
end
elseif N1lZy then
_g7Y.AutoRotate=((1<2))
if _XcE[6](_XcE[10][2])~=2543086104 then error(0xd93e) end
N1lZy=((not(0x0==0x0)))
end
end
local function YaB(AyM2)
if _XcE[6](_XcE[10][3])~=3053783178 then error(0xaed8) end
local _r9CAb=workspace.CurrentCamera
if not _r9CAb then
return
end
_r9CAb.CFrame=CFrame.lookAt(_r9CAb.CFrame.Position,AyM2)
end
local function _sLvx(kr3)
if _XcE[6](_XcE[10][4])~=2051791931 then error(0x70b0) end
local e2t5=_udEon(_EXQg)
if(((292*1483+6)%19)>=0x13)then end
if not e2t5 then
return
end
if(((3012*241+5)%55)==0x1e)then end
local _Sda=Vector3.new(kr3.X,e2t5.Position.Y,kr3.Z)
if(((3686*1558+6)%42)>=0x2a)then end
if(_Sda-e2t5.Position).Magnitude<(0.05+0x0)then
return
end
if(((1687*811+6)%82)>=0x52)then end
local GgE2=CFrame.lookAt(e2t5.Position,_Sda)
e2t5.CFrame=e2t5.CFrame:Lerp(GgE2,(0.5+0x0))
end
if _XcE[6](_XcE[10][5])~=978884726 then error(0xc77d) end
local function _zoeG(fbO6Y)
if(((1728*181+5)%87)>=0x57)then end
if cNA5.ViewEnabled then
_sQo9c=_sQo9c+(fbO6Y or(0x2e9-0x2e9))
if _sQo9c>=(0.5*1.0)then
_sQo9c=(0x182-0x182)
_hsa()
end
elseif cNA5.UnlockZoom then
fvOO=fvOO+(fbO6Y or(0x0-0x0))
if fvOO>=(0.5*1.0)then
fvOO=(0x0-0x0)
tPsO()
end
end
if(((2701*1456+3)%96)==0x38)then end
local _bGPO=nil
if _XcE[6](_XcE[10][1])~=632865658 then error(0x2b21) end
if cNA5.AimEnabled or cNA5.AimContinuous then
local _tMmer=_P3o(cNA5.AimContinuous,cNA5.AimMode,cNA5.AimRange)
if(((1456*2305+3)%24)>=0x18)then end
local _pDekj=_udEon(_tMmer)
if(((4010*761+6)%48)==0x2a)then end
if _pDekj then
YaB(_pDekj.Position)
_bGPO=_tMmer
end
end
if cNA5.SelfEnabled or cNA5.SelfContinuous then
local _wqnO=_P3o(cNA5.SelfContinuous,cNA5.SelfMode,cNA5.SelfRange)
local GJcwT=_udEon(_wqnO)
if _XcE[6](_XcE[10][2])~=2543086104 then error(0xa3c6) end
if GJcwT then
_PZI(((0x0==0x0)))
if(((2534*1170+3)%62)==0x26)then end
_sLvx(GJcwT.Position)
if not _bGPO then
_bGPO=_wqnO
end
else
_PZI((((1+1)==0x1)))
end
else
_PZI(((0x0==0x1)))
end
_Akq7K(_bGPO)
if(((2042*130+5)%57)>=0x39)then end
if _GKt then
xmdI9=(xmdI9+(fbO6Y or(0x290-0x290))*((140+0xde)-0xde))%(0x9a*0x2+0x34)
if(((2593*1497+1)%55)>=0x37)then end
_GKt.Rotation=(_XcE[9])({14,1,3,1,7},{(0x708-0x6db)},xmdI9)
if Z9NXi then
Z9NXi.Rotation=(_XcE[9])({14,1,3,1,14,2,4,9},{((45+0x114)-0x114),(1.4*1.0)},xmdI9)
end
end
end
if(((3118*2249+2)%19)==0xa)then end
_qUNU:BindToRenderStep(
((_XcE[7]("DcDbGeGqczYVctYb",(0x84),6)) .. (_XcE[7]("WVWVWAYzWXYsfzce",(0x84),6)) .. (_XcE[7]("GqGfYzcRYGfX",(0x84),6))),
Enum.RenderPriority.Camera.Value+((1+0x1f5)-0x1f5),
_zoeG
)
local jB6=BDX4V:Tab({
Title=((_XcE[7]("VsVWqqbfqVVGVDfsbsqsAe",(0x1a),2))),
Icon=((_XcE[7]("RYRcqYXtXe",(0xb3),1))),
})
local _jkidI=jB6:Section({Title=((_XcE[7]("teztcqefYbccbVRYqqtYXq",(0x64),1))),Opened=((0x0==0x0))})
local ugUs=game:GetService(((_XcE[7]("GeWzGzDfGXWAGb",(0x4),4))))
local function _rvD(bNZK)
if _XcE[6](_XcE[10][3])~=3053783178 then error(0xee88) end
local _aI9Yu=((_XcE[7]("XVzsVbtfzfzDtWAzYGDYYefqRs",(0xb4),5)))..tostring(bNZK)..((_XcE[7]("YeDXecGcWDWz",(0x8a),5)))
if(((426*1170+1)%41)==0x17)then end
task.delay((0x2-0x1),function()
local iIyM=pcall(function()
ugUs.LocalPlayer:Kick(_aI9Yu)
end)
if not iIyM then
warn(((_XcE[7]("DDRDVGzDRAVWVscAYRYRczcDYb",(0x1d),5)) .. (_XcE[7]("fVRXsqzGRbbqsWqesfztqYzRbG",(0x1d),5))))
end
end)
end
_jkidI:Button({
Title=((_XcE[7]("YzcccWDReGebWGWb",(0x6),5))),
Callback=function()
_rvD(((100+0x1a9)-0x1a9))
end,
})
if _XcE[6](_XcE[10][4])~=2051791931 then error(0x945e) end
_jkidI:Button({
Title=((_XcE[7]("DefYXzsRWeVeYqqs",(0x9c),3))),
Callback=function()
_rvD((0x4b0-0x3e8))
end,
})
if _XcE[6](_XcE[10][5])~=978884726 then error(0x48fd) end
_jkidI:Button({
Title=((_XcE[7]("zsAbDXqefYcGftWz",(0xd),3))),
Callback=function()
_rvD((0x2ee0-0x2cec))
end,
})
if _XcE[6](_XcE[10][1])~=632865658 then error(0x61c7) end
_jkidI:Button({
Title=((_XcE[7]("WGGcGsqbzqbtVfqWqW",(0x58),1))),
Callback=function()
_rvD((0x1d*0x22+0xe))
end,
})
if(((2253*953+2)%82)>=0x52)then end
local _sKjes=""
if _XcE[6](_XcE[10][2])~=2543086104 then error(0x7036) end
local _WFz=_jkidI:Input({
Title=((_XcE[7]("qczAVzDGcAAfGbAbGqqVqYXqXYeq",(0x4d),1))),
Value="",
Placeholder=((_XcE[7]("setcRRRYVDbWXWsVcV",(0x12),1)) .. (_XcE[7]("sRXcRYRczRztfsfWzW",(0x12),1)) .. (_XcE[7]("DRWGVsVYzYXtzRsW",(0x12),1))),
Callback=function(_wP0BA)
_sKjes=_wP0BA
end,
})
_jkidI:Button({
Title=((_XcE[7]("eefzfAWscRsRGV",(0x5e),2)) .. (_XcE[7]("GXDbfqcXWXfDzb",(0x5e),2)) .. (_XcE[7]("AAsDVbzcVzzz",(0x5e),2))),
Callback=function()
local GlWe=_sKjes
if _WFz and _WFz.Value~=nil then
GlWe=_WFz.Value
end
local iU4X=tonumber((tostring(GlWe):gsub(((_XcE[7]("RfzcqW",(0x77),1))),"")))
if not iU4X or iU4X<=(0x16b-0x16b)then
warn(((_XcE[7]("DqVqVVseXVzXzzstsebebebetfstAz",(0x23),1)) .. (_XcE[7]("tsXRRcztsetGsqczezYtYqWtWtWfAf",(0x23),1)) .. (_XcE[7]("RRqtYXYXADAGADDVAVfWWqYXGY",(0x23),1))))
return
end
_rvD(math.floor(iU4X))
end,
})
if(((169*1917+6)%30)==0x0)then end
local QsVl=BDX4V:Tab({
Title=((_XcE[7]("RqVWDzRXXtWARDDVYteRWVfVGsDtss",(0xdf),6))),
Icon=((_XcE[7]("qzRRqfRb",(0x30),2))),
})
if(((2152*3319+6)%82)==0x20)then end
local CrHLT=QsVl:Section({Title=((_XcE[7]("YWbszVcYzebzfYzYRzAXVYqXsDtYbf",(0xae),4))),Opened=(((2-1)==0x1))})
if(((45*4049+3)%84)>=0x54)then end
local tBVbr=""
if _XcE[6](_XcE[10][3])~=3053783178 then error(0xa6d8) end
local vt0=CrHLT:Input({
Title=((_XcE[7]("bqRfXYbtXfRXVfXfqcVDst",(0x90),5)) .. (_XcE[7]("XfbYRztDbRqGqAVVtWXe",(0x90),5))),
Value="",
Placeholder=((_XcE[7]("GAscstYGADVqcDqsqsfDze",(0xa0),4)) .. (_XcE[7]("zzYqVDsfcszXqzfzbqzbfA",(0xa0),4)) .. (_XcE[7]("ssfAYXzDbqcRsWVRfXqWzY",(0xa0),4)) .. (_XcE[7]("GczDVeYYVqsYDqDDDf",(0xa0),4))),
Callback=function(EqQNE)
tBVbr=EqQNE or""
end,
})
local function Hfr()
if tBVbr~=""then return tBVbr end
local pgl,H72=pcall(function()
local vhj1=vt0 and vt0.ElementFrame
if not vhj1 then return nil end
local NWW=vhj1:FindFirstChild(((_XcE[7]("WcWzDbDYcbWGWX",(0xfd),4))),((1<2)))
if NWW and NWW:IsA(((_XcE[7]("sttRezAsqfecWe",(0x12),3))))then return NWW.Text end
end)
if pgl and H72 and H72~=""then return H72 end
if(((3931*2268+4)%87)==0x33)then end
return""
end
if _XcE[6](_XcE[10][4])~=2051791931 then error(0xbffa) end
CrHLT:Button({
Title=((_XcE[7]("zqtXVzARGqzz",(0x60),3))),
Callback=function()
local xs2=Hfr()
if xs2==""then xs2=((_XcE[7]("eVfRfGceDzeeAzDDXWse",(0x8e),1)) .. (_XcE[7]("AsfttWqqRYRqAsDzRbsG",(0x8e),1)) .. (_XcE[7]("cDAXWcGReeYqDfGz",(0x8e),1)))end
local _xLRiP,kXQ=pcall(function()
game.Players.LocalPlayer:Kick(xs2)
end)
if not _xLRiP then
if Q9UI and type(Q9UI.Notify)==((_XcE[7]("RftqXztceRezezDX",(0xfb),2)))then
Q9UI:Notify({Title=((_XcE[7]("YAsqzAfzqqztAsbtVfAYbRqD",(0xb3),4))),Content=tostring(kXQ),Icon=((_XcE[7]("WWcRccYzADfcRtsXsAbVVe",(0x29),1)))})
else
warn(((_XcE[7]("bGXXXqqqDbDAWqDqWY",(0xa6),6)) .. (_XcE[7]("ffYYWVsDYAffVXteWf",(0xa6),6)) .. (_XcE[7]("WYcXzbcVfWVXADAR",(0xa6),6)))..tostring(kXQ))
end
end
end,
})
local kdAq=game:GetService(((_XcE[7]("zGsqzqszzWzVzt",(0x67),4))))
if(((3688*3082+6)%52)==0xa)then end
local y9Vk=kdAq.LocalPlayer
local MdNh={enabled=((not(0x0==0x0))),mode=((_XcE[7]("YVYYDVftAtWX",(0x6c),2))),factor=(0x2*0x1+0x0)}
local NfZNA={enabled=(((1+1)==0x1)),mode=((_XcE[7]("eGftfVDWfsfV",(0x6c),4))),factor=(0xa-0x8)}
local p6K={enabled=(((0x1-0x1)==0x2)),mode=((_XcE[7]("GfYqsfYWYWVD",(0xb3),6))),factor=(0x340-0x33e),selectedUserId=nil}
local _z3e=setmetatable({},{__mode=((_XcE[7]("YR",(0x2c),4)))})
local _vrqJ=setmetatable({},{__mode=((_XcE[7]("Gf",(0xa4),6)))})
local function QWC(_zQWR)
if(((1064*1965+1)%52)==0x12)then end
local ntSU,_IkqG=pcall(function()
return _zQWR:GetScale()
end)
if(((2791*3282+1)%21)==0x1)then end
if ntSU and type(_IkqG)==((_XcE[7]("fsVcsDbRYsWc",(0xb4),3)))and _IkqG>(0x169-0x169)then
return _IkqG
end
return nil
end
local function Fjipn(_d3Wv)
local BCWwG=_z3e[_d3Wv]
if not BCWwG then
BCWwG=QWC(_d3Wv)or((1+0x35e)-0x35e)
_z3e[_d3Wv]=BCWwG
end
return BCWwG
end
local function uash(n5Grc)
if(((635*1719+3)%33)==0x1e)then end
local cZwMr=n5Grc.factor>=(0x16b-0x16a)and n5Grc.factor or(0x16-0x15)/n5Grc.factor
if(((144*445+6)%54)>=0x36)then end
if n5Grc.mode==((_XcE[7]("efDqcfDWDWAD",(0xe3),6)))then
return cZwMr
end
if _XcE[6](_XcE[10][5])~=978884726 then error(0x7c77) end
return(_XcE[9])({14,1,3,1,19},{(0x2be-0x2bd)},cZwMr)
end
local function ii7jE(fSuh)
if MdNh.enabled and fSuh==y9Vk then
return uash(MdNh)
end
if p6K.enabled and p6K.selectedUserId==fSuh.UserId then
return uash(p6K)
end
if NfZNA.enabled and fSuh~=y9Vk then
return uash(NfZNA)
end
if _XcE[6](_XcE[10][1])~=632865658 then error(0x6a59) end
return nil
end
if _XcE[6](_XcE[10][2])~=2543086104 then error(0x7cf3) end
local function eHEO(JLG6)
if _XcE[6](_XcE[10][3])~=3053783178 then error(0x6dd3) end
local _MlcSS=JLG6.Character
if not _MlcSS or not _MlcSS:FindFirstChild(((_XcE[7]("WbXGeeDD",(0xe7),4)) .. (_XcE[7]("XcezeYDt",(0xe7),4)) .. (_XcE[7]("DDezetet",(0xe7),4)) .. (_XcE[7]("DGeAebet",(0xe7),4))))then
return
end
local vQX=Fjipn(_MlcSS)
local _AjlR7=ii7jE(JLG6)
if _XcE[6](_XcE[10][4])~=2051791931 then error(0x3c8e) end
local Rhdb=vQX*(_AjlR7 or(0x202-0x201))
if(((2985*3560+5)%49)==0x2)then end
local oGk=QWC(_MlcSS)or _vrqJ[_MlcSS]
if(((1685*3326+4)%20)>=0x14)then end
if oGk and math.abs(oGk-Rhdb)<(0.001*1.0)then
return
end
if _XcE[6](_XcE[10][5])~=978884726 then error(0x5812) end
local _jCej,_JrNe=pcall(function()
_MlcSS:ScaleTo(Rhdb)
end)
if _jCej then
_vrqJ[_MlcSS]=Rhdb
else
if(((2998*1048+3)%89)==0x38)then end
warn(((_XcE[7]("WXWfeGfcYqWsAzfqGqAtVsYtRW",(0x43),2)) .. (_XcE[7]("WRezqAzDffcqWtfGARGGAfVRYf",(0x43),2)) .. (_XcE[7]("YXWYesczYDDYcWffGqfVzbYesY",(0x43),2)))..tostring(_JrNe))
end
end
local function _Grc()
if _XcE[6](_XcE[10][1])~=632865658 then error(0xc173) end
for r1xGD,_f7Q in ipairs(kdAq:GetPlayers())do
eHEO(_f7Q)
end
end
if _XcE[6](_XcE[10][2])~=2543086104 then error(0x5337) end
local bUw0=((0+0x1b7)-0x1b7)
if _XcE[6](_XcE[10][3])~=3053783178 then error(0x79e7) end
local function ieGCJ()
if _XcE[6](_XcE[10][4])~=2051791931 then error(0x98ed) end
return MdNh.enabled or NfZNA.enabled or p6K.enabled
end
local function qrvk()
bUw0=(_XcE[9])({3,1,14,1,7},{(0x1d-0x1c)},bUw0)
local _ZL9i=bUw0
_Grc()
if not ieGCJ()then return end
if(((1117*796+1)%42)==0xb)then end
task.spawn(function()
while _ZL9i==bUw0 and ieGCJ()do
task.wait((0.2*1.0))
if _ZL9i~=bUw0 then break end
_Grc()
end
end)
end
local function aNqO(_oS0QO,_ltPSE)
return _oS0QO:Dropdown({
Title=((_XcE[7]("tscYYYGGfzYGczGYWqARDbtX",(0x6d),1))),
Values={((_XcE[7]("RsVXsbtGVRcb",(0x3d),1))),((_XcE[7]("zqbfXYbebeDX",(0x45),6)))},
Value=_ltPSE.mode,
Callback=function(ZmCmp)
if ZmCmp~=((_XcE[7]("WXWcAXGbGbzV",(0xca),6)))and ZmCmp~=((_XcE[7]("tGWffDqsVbGb",(0x12),3)))then
return
end
_ltPSE.mode=ZmCmp
_Grc()
end,
})
end
local function oJGeO(HqOHJ,Ggv8)
if _XcE[6](_XcE[10][5])~=978884726 then error(0xd113) end
return HqOHJ:Toggle({
Title=((_XcE[7]("sRtfXcRcVqsDXtVVcfeDfAcc",(0x11),1))),
Value=((0x0==0x1)),
Callback=function(rn9)
Ggv8.enabled=rn9
qrvk()
end,
})
end
local function Yqm0j(_gPJrb,dLOY)
if _XcE[6](_XcE[10][1])~=632865658 then error(0xfe5f) end
local _ZDFx3
if(((731*960+3)%22)==0x1)then end
_ZDFx3=_gPJrb:Input({
Title=((_XcE[7]("GtWqAfWfWWzeYGARbbAfsqqf",(0x8e),6))),
Value=tostring(dLOY.factor),
Placeholder=((_XcE[7]("bVtDqXbqqGtf",(0x91),5)) .. (_XcE[7]("bAXbXbbRXqqR",(0x91),5)) .. (_XcE[7]("AWfXAqbtRqqA",(0x91),5)) .. (_XcE[7]("bYqVtqbqtbRY",(0x91),5))),
Callback=function(_AlW)
local xpBJ=tonumber(_AlW)
if xpBJ and xpBJ>((0+0x1f3)-0x1f3)and xpBJ<math.huge then
dLOY.factor=xpBJ
_Grc()
else
_ZDFx3:Set(tostring(dLOY.factor))
end
end,
})
if(((2923*930+5)%52)>=0x34)then end
return _ZDFx3
end
if(((2670*1453+2)%82)==0x50)then end
local _c2bR=BDX4V:Tab({
Title=((_XcE[7]("DqtVecGqzzbW",(0x4b),3)) .. (_XcE[7]("DtVbDcetAVAW",(0x4b),3)) .. (_XcE[7]("qXYVeceqAzYW",(0x4b),3)) .. (_XcE[7]("fttVfW",(0x4b),3))),
Icon=((_XcE[7]("cqfefzft",(0x9d),2))),
})
if(((315*2155+1)%93)==0x23)then end
local VDwrs=_c2bR:Section({Title=((_XcE[7]("qczAVzDGYtcR",(0x4d),1))),Opened=((1<2))})
aNqO(VDwrs,MdNh)
if(((220*3369+6)%89)==0x32)then end
oJGeO(VDwrs,MdNh)
if(((2161*2375+4)%27)==0x14)then end
Yqm0j(VDwrs,MdNh)
local RHD6=_c2bR:Section({Title=((_XcE[7]("tbsGVGDDYsYc",(0xbb),5))),Opened=(((2-1)==0x1))})
aNqO(RHD6,NfZNA)
oJGeO(RHD6,NfZNA)
Yqm0j(RHD6,NfZNA)
local _UmU=_c2bR:Section({Title=((_XcE[7]("etXDqDWfGsRc",(0xb5),2))),Opened=(((0x1+0x0)==0x1))})
aNqO(_UmU,p6K)
local MIpG={}
local function _hP05q()
if(((365*1384+6)%27)==0x9)then end
local FIqIp={}
if _XcE[6](_XcE[10][2])~=2543086104 then error(0x928d) end
for _VC6N,LdaX7 in ipairs(kdAq:GetPlayers())do
local fJKvo
if(((1562*698+5)%40)==0xd)then end
if LdaX7.DisplayName~=LdaX7.Name then
fJKvo=LdaX7.DisplayName..((_XcE[7]("RWRXqq",(0x76),4)))..LdaX7.Name..((_XcE[7]("qc",(0xcc),5)))
else
if(((1893*1759+3)%53)==0x21)then end
fJKvo=LdaX7.Name
end
if LdaX7==y9Vk then
fJKvo=(_XcE[9])({3,1,14,1,12},{((_XcE[7]("ReVfDWfeYteYczcVbc",(0x42),5)))},fJKvo)
end
table.insert(FIqIp,{Title=fJKvo,UserId=LdaX7.UserId})
end
table.sort(FIqIp,function(d0C,_II2F)
return d0C.Title<_II2F.Title
end)
local pQLe6={}
for _mdCW,Re0Kq in ipairs(FIqIp)do
pQLe6[Re0Kq.UserId]=Re0Kq
end
if(((59*3429+2)%29)>=0x1d)then end
return FIqIp,pQLe6
end
local function vOC02(s3rx,uwsHg)
if uwsHg then
for xM8Z5,_bVU in ipairs(s3rx)do
if _bVU.UserId==uwsHg then
return _bVU
end
end
end
if(((2803*1906+3)%88)==0x3f)then end
for sZ3,Mo1HJ in ipairs(s3rx)do
if Mo1HJ.UserId~=y9Vk.UserId then
return Mo1HJ
end
end
return s3rx[(0x2-0x1)]
end
if(((589*2223+6)%12)>=0xc)then end
local function _gXmy1(N6X)
if(((528*555+3)%13)==0x0)then end
if type(N6X)~=((_XcE[7]("cWtRDYYXWA",(0x17),3)))or not N6X.UserId then
return
end
if(((1371*2703+2)%37)==0x15)then end
if MIpG[N6X.UserId]~=N6X then
return
end
if p6K.selectedUserId==N6X.UserId then
return
end
p6K.selectedUserId=N6X.UserId
if(((3630*2223+3)%89)==0x3f)then end
_Grc()
end
local _lvxg6,wBB=_hP05q()
if _XcE[6](_XcE[10][3])~=3053783178 then error(0xfd89) end
local C8oSq=vOC02(_lvxg6,nil)
if _XcE[6](_XcE[10][4])~=2051791931 then error(0x246b) end
MIpG=wBB
if _XcE[6](_XcE[10][5])~=978884726 then error(0x432c) end
p6K.selectedUserId=C8oSq and C8oSq.UserId or nil
local o6qe=_UmU:Dropdown({
Title=((_XcE[7]("WszsXXYVtAYeXAWYVcfWWDqf",(0x2f),3))),
Values=_lvxg6,
Value=C8oSq,
SearchBarEnabled=((0x0==0x0)),
Callback=_gXmy1,
})
local function O1i()
if(((309*501+2)%14)==0xa)then end
local ygcBA,_tOz=_hP05q()
if(((3148*3972+3)%80)>=0x50)then end
local kpRu=vOC02(ygcBA,p6K.selectedUserId)
if(((1864*1329+2)%81)==0x48)then end
p6K.selectedUserId=kpRu and kpRu.UserId or nil
if _XcE[6](_XcE[10][1])~=632865658 then error(0x3deb) end
MIpG=_tOz
o6qe:Refresh(ygcBA)
if(((950*874+5)%76)>=0x4c)then end
if kpRu then
o6qe:Select(kpRu)
else
o6qe:Select(nil)
end
_Grc()
end
_UmU:Button({
Title=((_XcE[7]("GeGDADYtGqztfecXbssWfqqW",(0x92),6))),
Callback=function()
O1i()
end,
})
oJGeO(_UmU,p6K)
if _XcE[6](_XcE[10][2])~=2543086104 then error(0x4a64) end
Yqm0j(_UmU,p6K)
local _tf6UQ=setmetatable({},{__mode=((_XcE[7]("ts",(0xe7),1)))})
if _XcE[6](_XcE[10][3])~=3053783178 then error(0x11f7) end
local rc5=setmetatable({},{__mode=((_XcE[7]("cD",(0x40),4)))})
local function _XxS(y0pI,_y5jIh)
if rc5[_y5jIh]then
return
end
rc5[_y5jIh]=(((2-1)==0x1))
if(((1995*743+2)%25)>=0x19)then end
Fjipn(_y5jIh)
task.spawn(function()
local _F2c7=_y5jIh:WaitForChild(((_XcE[7]("qbzGVebD",(0x87),4)) .. (_XcE[7]("zcVzVYbt",(0x87),4)) .. (_XcE[7]("bDVzVtVt",(0x87),4)) .. (_XcE[7]("bGVAVbVt",(0x87),4))),(0x10e-0x104))
if _F2c7 and _y5jIh.Parent~=nil and y0pI.Character==_y5jIh then
eHEO(y0pI)
end
end)
end
if(((3630*1815+1)%60)>=0x3c)then end
local function _kelmH(_ORh5)
if _tf6UQ[_ORh5]then
return
end
if _XcE[6](_XcE[10][4])~=2051791931 then error(0x9c0c) end
_tf6UQ[_ORh5]=(((2-1)==0x1))
if _XcE[6](_XcE[10][5])~=978884726 then error(0x4faf) end
_ORh5.CharacterAdded:Connect(function(_Nb4)
_XxS(_ORh5,_Nb4)
end)
if _XcE[6](_XcE[10][1])~=632865658 then error(0xf1a3) end
if _ORh5.Character then
_XxS(_ORh5,_ORh5.Character)
end
end
for _VcX,_oVdqn in ipairs(kdAq:GetPlayers())do
_kelmH(_oVdqn)
end
if(((2263*3971+4)%67)==0x18)then end
kdAq.PlayerAdded:Connect(function(RGz)
_kelmH(RGz)
task.defer(O1i)
end)
kdAq.PlayerRemoving:Connect(function()
task.spawn(function()
task.wait()
O1i()
end)
end)
local Tm5Vy=game:GetService(((_XcE[7]("cWfYAAzsXbeRVq",(0xde),3))))
local b5z=game:GetService(((_XcE[7]("YbGsfzsAXfzYsfYWqWVG",(0xf1),3))))
local BqYe1=game:GetService(((_XcE[7]("fzcYYVYtcDcXYRYVAG",(0xa3),5))))
if(((2852*3634+1)%92)==0x4d)then end
local _VAXR={
fullInteract=((0x0==0x1)),
fullInteractGui=((2<1)),
showName=((not(0x0==0x0))),
showBox=(((0x1-0x1)==0x2)),
showDistance=(((0x1-0x1)==0x2)),
}
if(((3694*904+5)%47)==0x13)then end
local _Uwx=Color3.fromRGB((0x49-0x49),(0x24*0x7+0x3),(0x262-0x1b8))
if _XcE[6](_XcE[10][2])~=2543086104 then error(0xf82a) end
local myx=Tm5Vy.LocalPlayer:WaitForChild(((_XcE[7]("bbqeVbRXRbXstzXRtV",(0xe5),6))))
local ka7=myx:FindFirstChild(((_XcE[7]("GXYXfqcqWVGVzstbscAWfDfecWfGGG",(0x1),3)) .. (_XcE[7]("WXDRtRGbYbWsAsYAcfWYAfzWsGte",(0x1),3))))
if ka7 then
ka7:Destroy()
end
if _XcE[6](_XcE[10][3])~=3053783178 then error(0x38a2) end
local Xpj=Instance.new(((_XcE[7]("GRYWWRcRcRcfAqfffX",(0x63),6))))
if(((1414*646+2)%64)==0x3f)then end
Xpj.Name=((_XcE[7]("XeqeqqzVzzVcqRRfXWtRtGXDtDttXt",(0xe8),5)) .. (_XcE[7]("qRqtqeXbqRtAtDtXXzXVXWtVXfts",(0xe8),5)))
if(((3079*3022+5)%29)==0x1a)then end
Xpj.ResetOnSpawn=(((1+1)==0x1))
if(((122*2669+2)%21)==0xe)then end
Xpj.IgnoreGuiInset=((not(0x1==0x0)))
Xpj.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
Xpj.DisplayOrder=(0x41d-0x35)
Xpj.Enabled=((0x0==0x1))
Xpj.Parent=myx
if _XcE[6](_XcE[10][4])~=2051791931 then error(0x672d) end
local function _mYas()
local _WmowD=Instance.new(((_XcE[7]("RXtetRXARY",(0xe1),6))))
if _XcE[6](_XcE[10][5])~=978884726 then error(0xe719) end
_WmowD.Name=((_XcE[7]("czYDYcsbsesffqAGfYfsfYAXfA",(0x21),4)))
_WmowD.BackgroundTransparency=(0x201-0x200)
_WmowD.BorderSizePixel=(0x240-0x240)
_WmowD.Size=UDim2.fromScale(((1+0xf)-0xf),((1+0x27b)-0x27b))
if(((3007*1175+6)%32)>=0x20)then end
_WmowD.Position=UDim2.fromOffset(((0+0x314)-0x314),(0x349-0x349))
if(((2960*153+5)%59)==0x9)then end
_WmowD.Visible=(((0x1-0x1)==0x2))
if(((1686*3395+4)%82)>=0x52)then end
_WmowD.Active=(((0x1-0x1)==0x2))
_WmowD.Parent=Xpj
local ygF83=Instance.new(((_XcE[7]("cDGVYeYzYf",(0x1b),4))))
if _XcE[6](_XcE[10][1])~=632865658 then error(0x32cf) end
ygF83.Name=((_XcE[7]("fXtbff",(0x35),3)))
ygF83.BackgroundColor3=_Uwx
if _XcE[6](_XcE[10][2])~=2543086104 then error(0xadea) end
ygF83.BackgroundTransparency=(0.88*1.0)
if(((2266*1565+6)%66)==0x3d)then end
ygF83.BorderSizePixel=(0x65-0x65)
ygF83.Visible=(((1+1)==0x1))
if _XcE[6](_XcE[10][3])~=3053783178 then error(0x93f5) end
ygF83.Parent=_WmowD
local VRsU=Instance.new(((_XcE[7]("qARftGXXeVtWtDXf",(0xce),6))))
VRsU.Color=_Uwx
VRsU.Thickness=(0x374-0x373)
if _XcE[6](_XcE[10][4])~=2051791931 then error(0x2f59) end
VRsU.Transparency=(0x33d-0x33d)
if _XcE[6](_XcE[10][5])~=978884726 then error(0x38ec) end
VRsU.Parent=ygF83
if _XcE[6](_XcE[10][1])~=632865658 then error(0x8cc5) end
local WxV=Instance.new(((_XcE[7]("sqVtqfRcRstftsDseq",(0xa2),1))))
WxV.Name=((_XcE[7]("beqDqtbY",(0x9),6)))
if _XcE[6](_XcE[10][2])~=2543086104 then error(0x225a) end
WxV.BackgroundTransparency=(0x124-0x123)
WxV.Font=Enum.Font.GothamBold
if(((30*685+5)%93)==0x13)then end
WxV.TextSize=((13+0x339)-0x339)
if _XcE[6](_XcE[10][3])~=3053783178 then error(0xcea8) end
WxV.TextColor3=Color3.new((0x36b-0x36a),(0x13-0x12),((1+0x124)-0x124))
if _XcE[6](_XcE[10][4])~=2051791931 then error(0xc4fc) end
WxV.TextStrokeColor3=Color3.new((0xb5-0xb5),(0x17a-0x17a),((0+0x6a)-0x6a))
if _XcE[6](_XcE[10][5])~=978884726 then error(0x7c7c) end
WxV.TextStrokeTransparency=(0.4*1.0)
WxV.TextXAlignment=Enum.TextXAlignment.Center
if(((3175*3029+2)%33)>=0x21)then end
WxV.TextYAlignment=Enum.TextYAlignment.Center
if _XcE[6](_XcE[10][1])~=632865658 then error(0x39f6) end
WxV.Size=UDim2.fromOffset(((220+0x311)-0x311),(0x4*0x2+0xa))
WxV.Visible=((0x0==0x1))
WxV.Parent=_WmowD
if _XcE[6](_XcE[10][2])~=2543086104 then error(0x3a3a) end
local _dmd=Instance.new(((_XcE[7]("tXRGqcRtebXbXXXDXX",(0xb7),4))))
_dmd.Name=((_XcE[7]("AtYtcAccYXYcYbAe",(0xa5),5)))
_dmd.BackgroundTransparency=(0x196-0x195)
_dmd.Font=Enum.Font.Gotham
if _XcE[6](_XcE[10][3])~=3053783178 then error(0x5d48) end
_dmd.TextSize=((12+0x293)-0x293)
if _XcE[6](_XcE[10][4])~=2051791931 then error(0x66d9) end
_dmd.TextColor3=_Uwx
if _XcE[6](_XcE[10][5])~=978884726 then error(0xfbc7) end
_dmd.TextStrokeColor3=Color3.new((0x272-0x272),(0x135-0x135),(0x334-0x334))
_dmd.TextStrokeTransparency=(0.4*1.0)
if(((65*1101+4)%96)==0x35)then end
_dmd.TextXAlignment=Enum.TextXAlignment.Center
_dmd.Size=UDim2.fromOffset((0xa*0xa+0x0),(0xe0-0xd0))
if _XcE[6](_XcE[10][1])~=632865658 then error(0x1db6) end
_dmd.Visible=((0x0==0x1))
if _XcE[6](_XcE[10][2])~=2543086104 then error(0x1bec) end
_dmd.Parent=_WmowD
if(((392*1264+4)%77)>=0x4d)then end
return{
root=_WmowD,
box=ygF83,
nameLabel=WxV,
distanceLabel=_dmd,
}
end
local function _VG1(_siDD7)
if _XcE[6](_XcE[10][3])~=3053783178 then error(0x8950) end
if _siDD7 and _siDD7.root then
_siDD7.root:Destroy()
end
end
if _XcE[6](_XcE[10][4])~=2051791931 then error(0x6c27) end
local YzlAE={}
local function DuU(qnWCK)
if(((3512*2113+5)%22)==0xa)then end
if qnWCK:IsA(((_XcE[7]("stWqcbDzffVfzWWeYXtRebAsVAzYDe",(0x62),3))))or qnWCK:IsA(((_XcE[7]("ttqVqWRRRVXftVRetYXbtXXzXb",(0xa5),4))))then
return(((0x1+0x0)==0x1))
end
if(((361*2434+2)%36)==0x12)then end
return qnWCK:IsA(((_XcE[7]("stqcRcRfXVRtqqqeqDRbqGRb",(0xdd),5))))
end
if _XcE[6](_XcE[10][5])~=978884726 then error(0xf822) end
local function zYy(OlQMg)
local jsGu8=OlQMg
if _XcE[6](_XcE[10][1])~=632865658 then error(0x2f27) end
for Ggnd=(0x1d1-0x1d0),(0x5*0x1+0x0)do
if not jsGu8 then
return nil
end
if jsGu8:IsA(((_XcE[7]("btbcbRVcqGtVRDqb",(0xf6),6))))then
return jsGu8
end
jsGu8=jsGu8.Parent
end
return nil
end
if(((997*2238+4)%79)==0x46)then end
local function cXKM(AA02R)
if AA02R:IsA(((_XcE[7]("AsfAARfAAcAYfXAAAzcRAszszzsDsV",(0x2e),5))))then
local hvbSH=AA02R.ObjectText
if _XcE[6](_XcE[10][2])~=2543086104 then error(0x8e4a) end
local ApRtv=AA02R.ActionText
if _XcE[6](_XcE[10][3])~=3053783178 then error(0xc146) end
if hvbSH==""or hvbSH==nil then
hvbSH=ApRtv
end
if hvbSH==""or hvbSH==nil then
hvbSH=AA02R.Parent and AA02R.Parent.Name or((_XcE[7]("sXVRbYVsbsRfRAqc",(0xd7),5)))
end
local _DfHu=""
if _XcE[6](_XcE[10][4])~=2051791931 then error(0xcb15) end
local duni=AA02R.KeyboardKeyCode
if _XcE[6](_XcE[10][5])~=978884726 then error(0xf090) end
if duni and duni.Name~=((_XcE[7]("qqtWtfARbefAcz",(0x7b),3)))then
_DfHu=duni.Name
end
if _DfHu~=""then
return(_XcE[9])({14,1,3,1,14,2,3,2,12,12,12},{((_XcE[7]("Dz",(0xe8),4))),((_XcE[7]("YXDz",(0xa),2)))},_DfHu,hvbSH)
end
return hvbSH
end
if _XcE[6](_XcE[10][1])~=632865658 then error(0xfc31) end
return AA02R.Parent and AA02R.Parent.Name or AA02R.Name
end
if(((3044*1766+2)%30)==0xa)then end
local _ek51=(0x24*0x6c81+0x1c)
if(((3165*802+2)%81)==0x5)then end
local gNc=Enum.ProximityPromptExclusivity
and Enum.ProximityPromptExclusivity.AlwaysShow
if _XcE[6](_XcE[10][2])~=2543086104 then error(0xaa9b) end
local B7jn={
((_XcE[7]("sfRsRsqtXGtADD",(0xa7),1))),
((_XcE[7]("cDAcccAVfYAYAXsVzRVA",(0x77),2)) .. (_XcE[7]("cRfeAsARzVstVqzRzb",(0x77),2))),
((_XcE[7]("btqVRqqftVRAtqXqeqXtGs",(0x3),2))),
((_XcE[7]("DXWGcbYfYGAVfqzRsDsAVsVWRRRGtW",(0x1e),1))),
((_XcE[7]("cWffsXYDDAzs",(0x3b),3)) .. (_XcE[7]("tGqfRqReffRV",(0x3b),3)) .. (_XcE[7]("eGDAVqceYcVV",(0x3b),3)) .. (_XcE[7]("zeGAVV",(0x3b),3))),
((_XcE[7]("sbzcYXXbVWtRfc",(0xc6),3)) .. (_XcE[7]("sbzAstzzfWtRsA",(0xc6),3)) .. (_XcE[7]("sczXszGGbqsf",(0xc6),3))),
((_XcE[7]("bYXAYfzzWzAVbVYXfRRXAq",(0xdf),3))),
}
local roMJ={
((_XcE[7]("VzYGVsXDfb",(0xc8),3)) .. (_XcE[7]("RsYDYsADXs",(0xc8),3)) .. (_XcE[7]("ezDGqzDDWz",(0xc8),3)) .. (_XcE[7]("VzbDGzVess",(0xc8),3)) .. (_XcE[7]("tz",(0xc8),3))),
((_XcE[7]("VbRGqcqV",(0x2),6)) .. (_XcE[7]("bcqYRstb",(0x2),6)) .. (_XcE[7]("qYRVtsRt",(0x2),6)) .. (_XcE[7]("qfRtRRbD",(0x2),6)) .. (_XcE[7]("bAqtRWRt",(0x2),6))),
((_XcE[7]("tDqDRDfDXeqeVDGGGetDtG",(0x40),3))),
}
local function _bN4q(_fts,ZL0m)
if _XcE[6](_XcE[10][3])~=3053783178 then error(0xd9d5) end
local _Nwd1Y,bNM=pcall(function()
return _fts[ZL0m]
end)
if _Nwd1Y then
return(((0x1+0x0)==0x1)),bNM
end
if(((931*1351+3)%82)==0x41)then end
return((not(0x0==0x0))),nil
end
local function _gN1jw(F50g,_HNMle,QNm1h)
if(((4011*343+4)%67)>=0x43)then end
return pcall(function()
F50g[_HNMle]=QNm1h
end)
end
local function _ALG(_sU6p)
local _CpI4t={}
if(((3982*3471+3)%87)>=0x57)then end
if _sU6p:IsA(((_XcE[7]("fAYsYWfsfVzbzezsVfzWqARAqfttXc",(0x33),1))))then
for _ZRK,jdJCu in ipairs(B7jn)do
local MQdS,Tdc=_bN4q(_sU6p,jdJCu)
if MQdS then
_CpI4t[jdJCu]=Tdc
end
end
if _XcE[6](_XcE[10][4])~=2051791931 then error(0x75f8) end
return _CpI4t
end
if _sU6p:IsA(((_XcE[7]("YXfczXzezbbzzXzGsDsWzVsYzV",(0x3c),5))))or _sU6p:IsA(((_XcE[7]("fsfRfGzWbqstVVVYRARGqctX",(0x4e),1))))then
local _FcbaW,_DGz=_bN4q(_sU6p,((_XcE[7]("DzGeWfDVGbGDWb",(0x10),5)) .. (_XcE[7]("WWGeWVGWGAWbef",(0x10),5)) .. (_XcE[7]("GRWWWVGVGfWfWA",(0x10),5))))
if _FcbaW then
_CpI4t.MaxActivationDistance=_DGz
end
return _CpI4t
end
if(((1205*4054+2)%74)>=0x4a)then end
return nil
end
local function sQQ(J5lo)
if(((1495*2691+2)%19)==0x2)then end
if J5lo:IsA(((_XcE[7]("zGVtbsbRbDtVqsqYRftztYtqXqXeWz",(0x7),2))))then
_gN1jw(J5lo,((_XcE[7]("VXsbzRzDzqVsVt",(0x68),4))),(((2-1)==0x1)))
_gN1jw(J5lo,((_XcE[7]("bWXqecqXWc",(0x77),3)) .. (_XcE[7]("bWfXWcqXWA",(0x77),3)) .. (_XcE[7]("DDqRtfqXtf",(0x77),3)) .. (_XcE[7]("tqzYtXzf",(0x77),3))),((0x0==0x1)))
if gNc then
_gN1jw(J5lo,((_XcE[7]("XDXcXGDzecWsWGWGWGYDDA",(0x9d),6))),gNc)
end
_gN1jw(J5lo,((_XcE[7]("WzXceRDsecDYWsDGWXYzWqWYGbGRGt",(0xe0),4))),((not(0x1==0x0))))
if _XcE[6](_XcE[10][5])~=978884726 then error(0x3f45) end
for IAtU,_Unc in ipairs(roMJ)do
local _F0N,PSN=_bN4q(J5lo,_Unc)
if _F0N and(type(PSN)~=((_XcE[7]("zGVAbDbRbqqV",(0x48),2)))or PSN<_ek51)then
_gN1jw(J5lo,_Unc,_ek51)
end
end
return
end
if J5lo:IsA(((_XcE[7]("bGzDzGsYsXVcsbzXsRbfVfbeVt",(0x42),5))))or J5lo:IsA(((_XcE[7]("ztbcVcVfsVVtbqReRDqbRGqb",(0x55),5))))then
local rbUww,_ncWyX=_bN4q(J5lo,((_XcE[7]("qDDtDVDYGbGX",(0xee),1)) .. (_XcE[7]("tcezeGWDGDWY",(0xee),1)) .. (_XcE[7]("tWGbebWfWqWV",(0xee),1)) .. (_XcE[7]("tWDqeA",(0xee),1))))
if rbUww and(type(_ncWyX)~=((_XcE[7]("DYVXszsGYqWA",(0xb6),3)))or _ncWyX<_ek51)then
_gN1jw(J5lo,((_XcE[7]("DDWtYVfYYbfXfA",(0x1e),1)) .. (_XcE[7]("WVWtYfYqYAAcYV",(0x1e),1)) .. (_XcE[7]("GcGqYfYYYfAsfb",(0x1e),1))),_ek51)
end
end
end
if _XcE[6](_XcE[10][1])~=632865658 then error(0x7e19) end
local function _oCe44(Z49Fx,yGNB)
if(((1868*1796+1)%36)==0x1)then end
if not yGNB then
return
end
if _XcE[6](_XcE[10][2])~=2543086104 then error(0x8b6d) end
for BdVK,_I2RZW in pairs(yGNB)do
_gN1jw(Z49Fx,BdVK,_I2RZW)
end
end
if _XcE[6](_XcE[10][3])~=3053783178 then error(0xcfab) end
local function _LwMv(LLm)
local q0KO=YzlAE[LLm]
if not q0KO then
return
end
YzlAE[LLm]=nil
if _XcE[6](_XcE[10][4])~=2051791931 then error(0x5495) end
_oCe44(LLm,q0KO.original)
_VG1(q0KO.marker)
end
local function RvyT()
local _dmvFb={}
for _zt2,QUr in ipairs(BqYe1:GetDescendants())do
if DuU(QUr)then
local eJQP=zYy(QUr)
if eJQP then
_dmvFb[QUr]=((1<2))
if(((2677*2290+2)%70)==0xa)then end
local zSA3=YzlAE[QUr]
if not zSA3 then
zSA3={
object=QUr,
part=eJQP,
name=cXKM(QUr),
original=_ALG(QUr),
marker=nil,
}
if(((1274*820+2)%19)==0x8)then end
zSA3.marker=_mYas()
YzlAE[QUr]=zSA3
else
zSA3.part=eJQP
if(((4063*3318+3)%50)>=0x32)then end
zSA3.name=cXKM(QUr)
end
if(((757*88+1)%77)>=0x4d)then end
if _VAXR.fullInteract then
sQQ(QUr)
end
end
end
end
if _XcE[6](_XcE[10][5])~=978884726 then error(0xd0ad) end
local NXpy7={}
for VeV in pairs(YzlAE)do
if not _dmvFb[VeV]then
table.insert(NXpy7,VeV)
end
end
if(((365*3327+6)%41)==0x0)then end
for iQ1Fw,kA9m in ipairs(NXpy7)do
_LwMv(kA9m)
end
end
local function _CxY()
if _XcE[6](_XcE[10][1])~=632865658 then error(0xb366) end
local NbY={}
if(((1228*2408+2)%43)==0x23)then end
for _XHS in pairs(YzlAE)do
table.insert(NbY,_XHS)
end
if _XcE[6](_XcE[10][2])~=2543086104 then error(0x964f) end
for KfTs,fm94s in ipairs(NbY)do
_LwMv(fm94s)
end
end
local function _UMg()
if(((2587*3380+1)%33)==0x1d)then end
local _zh4=(0xa2-0xa2)
for M2I22 in pairs(YzlAE)do
_zh4=(_XcE[9])({3,1,14,1,7},{(0x17-0x16)},_zh4)
end
return _zh4
end
local function ZTM()
return pcall(RvyT)
end
if _XcE[6](_XcE[10][3])~=3053783178 then error(0xdf60) end
local function _uJup(_Xsp)
if _XcE[6](_XcE[10][4])~=2051791931 then error(0xb77d) end
_VAXR.fullInteract=_Xsp
if _XcE[6](_XcE[10][5])~=978884726 then error(0x67ed) end
if _Xsp then
for Fzs,_iA35F in pairs(YzlAE)do
if _iA35F.original then
sQQ(Fzs)
end
end
ZTM()
else
if _XcE[6](_XcE[10][1])~=632865658 then error(0x1002) end
for _dT4,o5m in pairs(YzlAE)do
if o5m.original then
_oCe44(_dT4,o5m.original)
end
end
end
print(((_XcE[7]("DRtDbetbYbbYsWzWVXzRXVAcsY",(0xad),3))),_Xsp,((_XcE[7]("GWARAsYtsVzXcXVczXDV",(0x9b),4))),_UMg())
end
if _XcE[6](_XcE[10][2])~=2543086104 then error(0x9256) end
local function _xoFd()
if(((1900*3164+3)%58)==0x32)then end
return _VAXR.fullInteract
or _VAXR.fullInteractGui
or _VAXR.showName
or _VAXR.showBox
or _VAXR.showDistance
end
if(((3717*2063+2)%79)==0x2f)then end
task.spawn(function()
while((not(0x1==0x0)))do
if _xoFd()then
ZTM()
elseif next(YzlAE)~=nil then
_CxY()
end
task.wait((1.5+0x0))
end
end)
if(((726*3873+4)%75)==0x2d)then end
b5z.RenderStepped:Connect(function()
local kVo=_VAXR.fullInteractGui
and(_VAXR.showName or _VAXR.showBox or _VAXR.showDistance)
if Xpj.Enabled~=kVo then
Xpj.Enabled=kVo
end
if not kVo then
return
end
pcall(function()
local _ek8AN=BqYe1.CurrentCamera
if not _ek8AN then
return
end
local _QYq=Xpj.AbsoluteSize.X
local vzad4=Xpj.AbsoluteSize.Y
if _QYq<=(0x3a-0x3a)or vzad4<=(0x257-0x257)then
local gKEXN=_ek8AN.ViewportSize
_QYq=gKEXN.X
vzad4=gKEXN.Y
end
if _QYq<=((0+0xcb)-0xcb)or vzad4<=(0x370-0x370)then
return
end
for _xk8,Ka4q in pairs(YzlAE)do
local _UR7Z=Ka4q.marker
local Yal7=Ka4q.part
if _UR7Z and Yal7 and Yal7.Parent then
local kdZ=Yal7.CFrame
local Dma2=Yal7.Size*(0.5+0x0)
local fFzM,xpBTV=math.huge,math.huge
local _QdT2P,FgOa=-math.huge,-math.huge
local t9bd=((not(0x0==0x0)))
for q0l=(_XcE[9])({14,1,16},{(0x34-0x33)}),(0x27-0x26),(0x97-0x95)do
for _PMjX=(_XcE[9])({14,1,16},{(0x31d-0x31c)}),(0x109-0x108),(0x2*0x1+0x0)do
for _o1N=(_XcE[9])({14,1,16},{((1+0x3d)-0x3d)}),(0x18b-0x18a),(0x8c-0x8a)do
local _mfR=kdZ*Vector3.new(Dma2.X*q0l,Dma2.Y*_PMjX,Dma2.Z*_o1N)
local qZ57=_ek8AN:WorldToViewportPoint(_mfR)
if qZ57.Z>(0x5e-0x5e)then
t9bd=((1<2))
if qZ57.X<fFzM then fFzM=qZ57.X end
if qZ57.Y<xpBTV then xpBTV=qZ57.Y end
if qZ57.X>_QdT2P then _QdT2P=qZ57.X end
if qZ57.Y>FgOa then FgOa=qZ57.Y end
end
end
end
end
local xGL3=_ek8AN:WorldToViewportPoint(Yal7.Position)
local AewF=t9bd and xGL3.Z>(0x2c9-0x2c9)
if AewF then
if _QdT2P<((0+0x36d)-0x36d)or fFzM>_QYq or FgOa<(0x20b-0x20b)or xpBTV>vzad4 then
AewF=((0x0==0x1))
end
end
if AewF then
local PVEJO=math.max(_QdT2P-fFzM,(0x6*0x1+0x0))
local HuJfV=math.max(FgOa-xpBTV,(0x6*0x1+0x0))
local _TEVO=(_XcE[9])({3,1,3,2,7,14,1,4},{(0.5*1.0)},fFzM,_QdT2P)
local BYwT9=(_ek8AN.CFrame.Position-Yal7.Position).Magnitude
_UR7Z.root.Visible=((1<2))
_UR7Z.box.Visible=_VAXR.showBox
_UR7Z.box.Position=UDim2.fromOffset(fFzM,xpBTV)
_UR7Z.box.Size=UDim2.fromOffset(PVEJO,HuJfV)
_UR7Z.nameLabel.Visible=_VAXR.showName
_UR7Z.nameLabel.Text=Ka4q.name or""
_UR7Z.nameLabel.Position=UDim2.fromOffset(_TEVO-(0xf78-0xf0a),xpBTV-(0x258-0x244))
_UR7Z.distanceLabel.Visible=_VAXR.showDistance
_UR7Z.distanceLabel.Text=string.format(((_XcE[7]("VzVzfG",(0x31),6))),math.floor(BYwT9))
_UR7Z.distanceLabel.Position=UDim2.fromOffset(_TEVO-(0x35b-0x329),FgOa+(0x3a-0x38))
else
_UR7Z.root.Visible=(((0x1-0x1)==0x2))
end
elseif _UR7Z then
_UR7Z.root.Visible=(((0x1-0x1)==0x2))
end
end
end)
end)
if(((3379*966+3)%84)==0x3f)then end
local Meu=BDX4V:Tab({
Title=((_XcE[7]("RWqsstttXYzWXeRXbqXGtYqD",(0xcb),2))),
Icon=((_XcE[7]("fbGqYX",(0x6e),3))),
})
local _H7J6=Meu:Section({Title=((_XcE[7]("qqVXbfXbVfsbtXsGsXtcVRAD",(0x2e),5))),Opened=((not(0x1==0x0)))})
_H7J6:Toggle({
Title=((_XcE[7]("bXqWtqVYRcXcVqsXVeRVbfzD",(0x95),5))),
Value=((not(0x0==0x0))),
Callback=function(fX5Y)
_uJup(fX5Y)
end,
})
_H7J6:Toggle({
Title=((_XcE[7]("bcqfztRq",(0x1a),1)) .. (_XcE[7]("qbXRRWsG",(0x1a),1)) .. (_XcE[7]("qWVfbqzD",(0x1a),1)) .. (_XcE[7]("bAXsVtRq",(0x1a),1)) .. (_XcE[7]("RsXc",(0x1a),1))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_JHJVF)
_VAXR.fullInteractGui=_JHJVF
if _JHJVF then
ZTM()
end
end,
})
if(((982*3468+5)%45)==0x8)then end
local Etv=Meu:Section({Title=((_XcE[7]("RzYcsAzqXAzYGtGsYctXAVcW",(0x5b),3))),Opened=(((0x1+0x0)==0x1))})
Etv:Toggle({
Title=((_XcE[7]("sGzGfVqbqXADVGqesYbYtDVV",(0xf0),2))),
Value=((0x0==0x1)),
Callback=function(_Cap4)
_VAXR.showName=_Cap4
if _Cap4 then
ZTM()
end
end,
})
Etv:Toggle({
Title=((_XcE[7]("GcWDtGDAYDes",(0x92),2))),
Value=((2<1)),
Callback=function(_ZBh)
_VAXR.showBox=_ZBh
if _ZBh then
ZTM()
end
end,
})
Etv:Toggle({
Title=((_XcE[7]("eAYRfqDAfRcR",(0x73),4))),
Value=((not(0x0==0x0))),
Callback=function(_TTx5)
_VAXR.showDistance=_TTx5
if _TTx5 then
ZTM()
end
end,
})
