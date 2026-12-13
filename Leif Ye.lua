--[[ This file is protected by ylw ]]
local _OHR={}
_OHR[1],_OHR[2],_OHR[3]=string.byte,string.char,table.concat
_OHR[4]=(function()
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
_OHR[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_OHR[1](s,i))%0x100000000 end
return h%0x100000000
end
_OHR[5]={}
do local t="AVcGWXtbzqDefYsR" for i=1,#t do _OHR[5][_OHR[1](t,i)]=i-1 end end
_OHR[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_OHR[2](_OHR[4](_OHR[5][_OHR[1](s,i*2-1)]*16+_OHR[5][_OHR[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_OHR[2]((_OHR[5][_OHR[1](s,i*2-1)]*16+_OHR[5][_OHR[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_OHR[4](_OHR[5][_OHR[1](s,i*2-1)]*16+_OHR[5][_OHR[1](s,i*2)],(k*j)%256) o[j]=_OHR[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_OHR[2]((_OHR[5][_OHR[1](s,i*2-1)]*16+_OHR[5][_OHR[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_OHR[2](_OHR[4](_OHR[5][_OHR[1](s,i*2-1)]*16+_OHR[5][_OHR[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_OHR[5][_OHR[1](s,i*2-1)]*16+_OHR[5][_OHR[1](s,i*2)] o[j]=_OHR[2]((255-((e-(k+j*9)%256))%256)) end
end
return _OHR[3](o)
end
_OHR[9]=function(_p9,cy,...)
local Qz={}
local j1=0
local gX={...}
local Cn=1
while Cn<=#_p9 do
local _aj5=_p9[Cn]
if _aj5==16 then Cn=Cn+1 j1=j1+1 Qz[j1]=cy[_p9[Cn]]
elseif _aj5==5 then Cn=Cn+1 j1=j1+1 Qz[j1]=gX[_p9[Cn]]
elseif _aj5==6 then j1=j1-1 Qz[j1]=Qz[j1]+Qz[j1+1]
elseif _aj5==17 then j1=j1-1 Qz[j1]=Qz[j1]-Qz[j1+1]
elseif _aj5==19 then j1=j1-1 Qz[j1]=Qz[j1]*Qz[j1+1]
elseif _aj5==4 then j1=j1-1 Qz[j1]=Qz[j1]/Qz[j1+1]
elseif _aj5==15 then j1=j1-1 Qz[j1]=Qz[j1]%Qz[j1+1]
elseif _aj5==18 then j1=j1-1 Qz[j1]=Qz[j1]//Qz[j1+1]
elseif _aj5==1 then j1=j1-1 Qz[j1]=Qz[j1]^Qz[j1+1]
elseif _aj5==8 then j1=j1-1 Qz[j1]=Qz[j1]..Qz[j1+1]
elseif _aj5==11 then j1=j1-1 Qz[j1]=Qz[j1]==Qz[j1+1]
elseif _aj5==10 then j1=j1-1 Qz[j1]=Qz[j1]~=Qz[j1+1]
elseif _aj5==3 then j1=j1-1 Qz[j1]=Qz[j1]<Qz[j1+1]
elseif _aj5==7 then j1=j1-1 Qz[j1]=Qz[j1]<=Qz[j1+1]
elseif _aj5==14 then j1=j1-1 Qz[j1]=Qz[j1]>Qz[j1+1]
elseif _aj5==9 then j1=j1-1 Qz[j1]=Qz[j1]>=Qz[j1+1]
elseif _aj5==2 then Qz[j1]=-Qz[j1]
elseif _aj5==12 then Qz[j1]=not Qz[j1]
elseif _aj5==13 then Qz[j1]=#Qz[j1]
end
Cn=Cn+1
end
return Qz[j1]
end
do
local ok3,b=pcall(function() return _OHR[1]("A",1)==65 and _OHR[2](66)=="B" and _OHR[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xf494) end
end
_OHR[10]={"40c587fc1de3d6ff2df3","cdcce7373c40ebf47d616b8cd46d","d714c1fe56f3fb48e9a2","8904cfd5c238c57d","a37858d5225d2df8d1a7b617b2","27534cef2fe10bd98b0ccfee"}
if _OHR[6](_OHR[10][1])~=3935930688 or _OHR[6](_OHR[10][2])~=2390300871 or _OHR[6](_OHR[10][3])~=700560794 or _OHR[6](_OHR[10][4])~=1087614560 or _OHR[6](_OHR[10][5])~=1188437367 or _OHR[6](_OHR[10][6])~=4100778686 then error(0xf304) end
_OHR[11]=loadstring or load
local uSq9,zXuV,VGxy
do
local swfdi,j2LpU,FcNS,_cOKf,AHEXX,_jZX,ghXB4,_jyg,bvk,ddX,_c03Ik,X36k,_JRb,_iGZVH,kr7,_Ydvr,mEo8Z,R3XgP,I3c,_m5e27,_VB5M,uGl,DldOx,_i68WJ,k9FU,_O2ohp,KZi,Xwq,I5E2,h4H3j,R7d,_gOp,zza,_RtbTw,RPPh,_tbq41,_BQTo,_xSD1D,Jqa,_h9mbU,zwn4Z,OqQ,JOztU,Eac,wiC,dr4x,Y2Of,nFp,Dker,Odbhy,oDUje,_QEb,_i0YEf,_W2r,A1mu,abzC,uyX,MkIQd,_Z5DHa,_nqr,_uAk3,A46K,jDNae,IDa,E4NQN,_MKs,Y0GS,nfWEz,mSR,Boox0,_Ut1tS,_hMY,_LoS,_pCv,usTTf,PlgH,Z9txp,G7i,_uOdo,oEdR,Amw,_tb7,Ta8,ZJby,gVrvk,_vXW4,Xxe,dFJ16,_Sfl,mcOX,lBY,_dkIyd,_BWX,k6h,Tycc8,Oicj,_PIwXx,QP1oV,UL5hX,aApV,_tM5x,_KZUm,dBsq,_liX,_JxNZ,ypEV,_cp2X
uSq9=(_OHR[11])(game:HttpGet(((_OHR[7]("bAeeDWbRfqYcVYcteVYDYWVDGqecYYDcXWXRtXDReqVGcf",(0xaa),3)) .. (_OHR[7]("tVtscAeDzYsbXqYbGAYeRWtYefbcAfttWWeeeWRseqecXf",(0xaa),3)) .. (_OHR[7]("AVVeeXDDbztcXfbtAWDDGWssqzXtfYVteADDYWXDfqGcRf",(0xaa),3)))))()
if(((3865*1133+2)%66)==0x23)then end

zXuV=uSq9:CreateWindow({
Title=((_OHR[7]("YfYRARfAeWDReR",(0x3),6))),
Icon=((_OHR[7]("XXWsGeWG",(0x1b),4))),
Author=((_OHR[7]("XDGfbcctAAAs",(0x2b),1))),
Folder=((_OHR[7]("bqcbctGDWqcRst",(0x28),1))),
Background=((_OHR[7]("qzzqbstbXbAeVVtWGRAfAtVbRqRezzYADRDARXesqVbz",(0xe3),1)) .. (_OHR[7]("qfzDGectVXVsXWccGqADXYAYsYsszqfVDXDeDqfzqftW",(0xe3),1)) .. (_OHR[7]("qVqqbqGzWqXAXbcXbbAfVRVsseRfRqYbDReDeWzeqetA",(0xe3),1)) .. (_OHR[7]("qWDcGecAVYAbAsbstVXYWtWDeRDeqRqYeADGeY",(0xe3),1))),
Transparent=((0x0==0x0)),
Size=UDim2.fromOffset((0x5c*0x2+0x18c),(0x22b-0x5f)),
Transparency=(0.0*1.0),
Theme=((_OHR[7]("tYWYXYXq",(0x93),5))),
SideBarWidth=(0x16a8-0x15e0),
ScrollBarEnabled=((1<2)),
})
if _OHR[6](_OHR[10][1])~=3935930688 then error(0x1be0) end

swfdi=zXuV.UIElements.Main
if(((2747*1528+2)%40)==0xf)then end
if swfdi then
local mleob=Instance.new(((_OHR[7]("GccGGsAWAVVqVcVq",(0x32),5))))
if(((3081*2433+1)%28)==0x19)then end
mleob.Name=((_OHR[7]("zfzezzzWbRXbtcteXecD",(0xe1),2)))
if(((3902*3000+1)%96)==0x52)then end
mleob.Thickness=(1.5*1.0)
mleob.Color=Color3.fromRGB((0x4ec-0x4b0),((150+0x4f)-0x4f),(0x1fe-0xff))
if _OHR[6](_OHR[10][2])~=2390300871 then error(0xcd61) end
mleob.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local dF8Me=Instance.new(((_OHR[7]("YtYqYDYzYtDAezeezXzf",(0x76),1))))
dF8Me.Name=((_OHR[7]("teWAXDXbbcWDXDXDczcVcqGs",(0x13),5)))
if _OHR[6](_OHR[10][3])~=700560794 then error(0x5138) end
dF8Me.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x197-0x197),Color3.fromRGB((0x2f*0x2+0x6a),((235+0x226)-0x226),((255+0x18d)-0x18d))),
ColorSequenceKeypoint.new((0.3+0x0),Color3.fromRGB(((120+0x120)-0x120),(0x1702-0x1644),(0x138-0x39))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x14*0x2+0x0),(0x1d0-0x14e),(0x77*0x2+0x11))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x265-0x251),(0x229-0x1e3),((200+0x1b7)-0x1b7))),
ColorSequenceKeypoint.new((0xf-0xe),Color3.fromRGB((0x2*0x2+0x4),((20+0x209)-0x209),(0x23*0x1+0x19)))
})
dF8Me.Enabled=((1<2))
dF8Me.Offset=Vector2.new((0x0-0x0),(0x18-0x18))
if(((2166*829+4)%15)==0xb)then end
mleob.Parent=swfdi
if _OHR[6](_OHR[10][4])~=1087614560 then error(0xab04) end
dF8Me.Parent=mleob
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x2553) end
task.spawn(function()
local kv5k=(0x1c3-0x19b)
while swfdi and swfdi.Parent do
task.wait((0.01*1.0))
dF8Me.Rotation=(dF8Me.Rotation+kv5k*(0.1+0x0))%(0x3570-0x3408)
end
end)
end
zXuV:EditOpenButton({
Title=((_OHR[7]("tVWsAsWYWqGsVs",(0xcb),2))),
Icon="",
CornerRadius=UDim.new(((0+0x225)-0x225),(0x6*0x2+0x4)),
StrokeThickness=((2+0x2fa)-0x2fa),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0xf9-0xf9),Color3.fromRGB((0x21*0x6+0x2),(0x133-0x48),(0x3c0-0x2c1))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0x195-0x13b),(0x74e-0x6a4),(0xe*0x12+0x3))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB(((30+0x25)-0x25),((110+0x2d2)-0x2d2),(0x15ea-0x14eb))),
ColorSequenceKeypoint.new((0x21-0x20),Color3.fromRGB((0x9*0x1+0x1),(0x22b-0x20d),(0x7*0xb+0x3)))
}),
Draggable=((1<2)),
})
if(((471*1430+3)%69)>=0x45)then end

zXuV:Tag({
Title=((_OHR[7]("YsqYYYsRzW",(0x62),6)) .. (_OHR[7]("DqYsYzzsfz",(0x62),6)) .. (_OHR[7]("YtfYqteYef",(0x62),6)) .. (_OHR[7]("YGsXzG",(0x62),6))),
Color=Color3.fromHex(((_OHR[7]("XqzAsYRfcVczVW",(0x26),3))))
})
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x7529) end

zXuV:Tag({
Title=((_OHR[7]("zstWXfXqXcWRWzWs",(0xc3),4))),
Color=Color3.fromHex(((_OHR[7]("GGXVWfWbWccbcc",(0xeb),4))))
})
if(((3297*3953+5)%82)>=0x52)then end

zXuV:Tag({
Title=((_OHR[7]("VYezzVRDDXeWDAfWYtzWsYGGDszV",(0xeb),1)))..os.date(((_OHR[7]("beGcXXDARReczqYY",(0x51),1)))),
Color=Color3.fromHex(((_OHR[7]("GRGeGWceVzVcRt",(0xcc),2))))
})
j2LpU=zXuV:Tab({
Title=((_OHR[7]("cWcWbVGVAGXfcARRWzARsRGG",(0x46),2))),
Icon=((_OHR[7]("qbqYqbqc",(0xf9),5))),
})
FcNS=j2LpU:Section({Title=((_OHR[7]("bXtqtWbW",(0xb8),6)) .. (_OHR[7]("eetYbADA",(0xb8),6)) .. (_OHR[7]("DeDWqztD",(0xb8),6)) .. (_OHR[7]("DcDWqqqc",(0xb8),6))),Opened=((not(0x1==0x0)))})
if _OHR[6](_OHR[10][1])~=3935930688 then error(0x81d2) end

FcNS:Paragraph({
Title=((_OHR[7]("sXfqftYW",(0x53),5)) .. (_OHR[7]("zqRXfDqc",(0x53),5)) .. (_OHR[7]("RRqYzVzc",(0x53),5)) .. (_OHR[7]("zbqfzVze",(0x53),5))),
Desc=((_OHR[7]("RRqGXVVRtWbVAAGXGXsttzqVXzzDVtRYDbYffXqAseDDbXqqftXqYzAVfz",(0x1b),6)) .. (_OHR[7]("RWeesYDbGstRAVWVWYsqcXGcfssRsDecADfzqzVqscDtbcetfbXXYzAVfz",(0x1b),6)) .. (_OHR[7]("tXbcctbWtfAfcRXqRccfAYYWcDRVeYRssVDVYGsYzGGGeVeftADWeXWGft",(0x1b),6))),
Image=((_OHR[7]("zqqeqqqY",(0x76),5))),
ImageSize=(0x168-0x140),
})
if(((2557*1291+5)%53)==0x30)then end

_cOKf=j2LpU:Section({Title=((_OHR[7]("XsbcbVtqVsXc",(0xe9),4)) .. (_OHR[7]("bbcYXsGWcfcq",(0xe9),4)) .. (_OHR[7]("WAGYGtGe",(0xe9),4))),Opened=((not(0x0==0x0)))})
_cOKf:Paragraph({
Title=((_OHR[7]("ReDVezez",(0xaa),1)) .. (_OHR[7]("qbqYeWRs",(0xaa),1)) .. (_OHR[7]("sVRXRRss",(0xaa),1)) .. (_OHR[7]("qqRWRRst",(0xaa),1))),
Desc=((_OHR[7]("ceRtcGDbXfGsqqXDttzfGRWsbeVYGGtDcsGVXsVzRcWRAqsRbzDsbqDtcDYtYDVsfqeeqzqA",(0x2b),4)) .. (_OHR[7]("GcWAGssVVbscARqVtbXVzGGYcVbWctcztXcAVeXDRGRGXVVqsAGDYfRqcqYescVDeRYDAYeX",(0x2b),4)) .. (_OHR[7]("bzeDzcWDVbscARRWsDfGRqfWRVbzADVRtbARVsXtRtAbWDVDVXzcqDDsDYDXXDzsqXXY",(0x2b),4))),
Image=((_OHR[7]("YGfGeYeb",(0x15),6))),
ImageSize=(0x18*0x1+0x10),
})
if(((754*1328+4)%42)==0x23)then end

AHEXX=j2LpU:Section({Title=((_OHR[7]("YzAzeqDYDzez",(0xfc),6)) .. (_OHR[7]("AVRDssfAsYqR",(0xfc),6)) .. (_OHR[7]("szszYYYt",(0xfc),6))),Opened=((2<1))})
AHEXX:Paragraph({
Title=((_OHR[7]("XRbGbctD",(0xe8),4)) .. (_OHR[7]("GGtbtscW",(0xe8),4)) .. (_OHR[7]("tqGRGbGW",(0xe8),4)) .. (_OHR[7]("WVGsGbGe",(0xe8),4))),
Desc=((_OHR[7]("qYtzqXVfDsDeAYDWDbRfDWfAsszXzYYsqYqfAzGsAqGteeXYbGDDtsbVsXqzcstAzbcWXGbbWDcq",(0xb9),4)) .. (_OHR[7]("ceeYeqVzsXfsAqDWYVGXteGttGstDqzbYDDfDXfbqDbVeqXetAsXVestVGqXttWzzbcsXXbfAscz",(0xb9),4)) .. (_OHR[7]("ceeYfDXGzqXWzVAtDsfDRzzRqbszDbDtYetYtDfftGtteDXzWDDeXfWWqYWfXDzfcecDbscRVets",(0xb9),4)) .. (_OHR[7]("ffYsVYffYtVVDzeqAAeVefcetVcfXqYRbsbAfYbsqcAzefXtbWDDtsXXqDtDGXzRcscAbYcsWc",(0xb9),4))),
Image=((_OHR[7]("qAtDbfbz",(0xe9),1))),
ImageSize=(0x1dc-0x1b4),
})
_jZX=j2LpU:Section({Title=((_OHR[7]("VGfbtcYXYWAX",(0xc1),3)) .. (_OHR[7]("zXcbVbctzAqb",(0xc1),3)) .. (_OHR[7]("tbDVzVcG",(0xc1),3))),Opened=(((0x1-0x1)==0x2))})
if(((308*3131+6)%59)>=0x3b)then end

_jZX:Paragraph({
Title=((_OHR[7]("VRAXAWVf",(0x46),1)) .. (_OHR[7]("bGGqAzXD",(0x46),1)) .. (_OHR[7]("AXXVWGWD",(0x46),1)) .. (_OHR[7]("bYXAWGWf",(0x46),1))),
Desc=((_OHR[7]("zVftbeXYeVXcXDqYAYYWRY",(0x9b),2)) .. (_OHR[7]("tYtVefbVtDDGXDWfzsWD",(0x9b),2))),
Image=((_OHR[7]("YWYWfDfA",(0x53),2))),
ImageSize=(0x2f2-0x2ca),
})
if _OHR[6](_OHR[10][2])~=2390300871 then error(0x6cec) end

ghXB4=j2LpU:Section({Title=((_OHR[7]("bzcDcYXYAsAcRYAY",(0x51),6)) .. (_OHR[7]("tGtVXtWRWWGYGVAG",(0x51),6))),Opened=(((0x1-0x1)==0x2))})
if(((2424*554+5)%71)==0x38)then end

ghXB4:Paragraph({
Title=((_OHR[7]("zcqtqXzY",(0xc5),4)) .. (_OHR[7]("XtzDqVWb",(0xc5),4)) .. (_OHR[7]("zftcXDXb",(0xc5),4)) .. (_OHR[7]("tWtVXDXf",(0xc5),4))),
Desc=((_OHR[7]("sbVbVsfeAsVeDsRbRzqtYDDYbfRDcGsD",(0x3d),6)) .. (_OHR[7]("GWYYccRcfARARsDbRseszsDDeRtsDYez",(0x3d),6)) .. (_OHR[7]("ceGtYXccRzeDYYAeqYReeDzXYbeetzqt",(0x3d),6)) .. (_OHR[7]("WWcsYWRzVRezsYAWqYfVezzXAGcfRGcX",(0x3d),6))),
Image=((_OHR[7]("sYsbRYRV",(0x44),5))),
ImageSize=(0xa*0x4+0x0),
})
if _OHR[6](_OHR[10][3])~=700560794 then error(0x9592) end

_jyg=j2LpU:Section({Title=((_OHR[7]("qXDqDzDAXXzq",(0xb2),4)) .. (_OHR[7]("DstWqXtetGtA",(0xb2),4)) .. (_OHR[7]("bbbWtYts",(0xb2),4))),Opened=(((1+1)==0x1))})
if(((3407*1099+1)%40)==0x27)then end

_jyg:Paragraph({
Title=((_OHR[7]("bcXWAVcWYsYfzDDD",(0x6e),3)) .. (_OHR[7]("GGsAqbfWeeDzfRAe",(0x6e),3))),
Desc=((_OHR[7]("bfVRVfDeYVfzqYGRGcbqGAVscDWbbGAGXXqfGVWXAAtXDAYRRszqYtAAbDADcVXctzXXfVeXYA",(0x1a),1)) .. (_OHR[7]("bDYARssAesffRztWVGVVWfGftcGXWWWcVczeqeRbDeDcDcftRbzqRGctbeVYVAXGXAbDAzWftG",(0x1a),1)) .. (_OHR[7]("AbtRtDVGesRXsXtWcRVeWYADtGGqXYteVczszsRtDzzXtXAqbWGVqfAfGeWbGqAVccXztW",(0x1a),1))),
Image=((_OHR[7]("tYbVWqXb",(0xfe),1))),
ImageSize=((40+0xd3)-0xd3),
})
bvk=j2LpU:Section({Title=((_OHR[7]("XRVRXsXDWRcR",(0xdc),2)) .. (_OHR[7]("GtcYcqWbADWz",(0xdc),2)) .. (_OHR[7]("ceVRVDVV",(0xdc),2))),Opened=(((0x1-0x1)==0x2))})
bvk:Paragraph({
Title=((_OHR[7]("YbRefzfc",(0x4c),5)) .. (_OHR[7]("eefbfWzW",(0x4c),5)) .. (_OHR[7]("fYDRzRqW",(0x4c),5)) .. (_OHR[7]("eXDszRqb",(0x4c),5))),
Desc=((_OHR[7]("sDeXsctXAXVtXqcqcWWbRtAAfzebcYAAYbVRfVftWezVWfbqRR",(0x6c),4)) .. (_OHR[7]("VeAYtDVecRqtffqbfWWbADszGeAYAttWqDtXqcVWsbftADqfqz",(0x6c),4))),
Image=((_OHR[7]("GececXVR",(0x7d),6))),
ImageSize=(0x2ca-0x2a2),
})
if(((1291*1325+5)%79)==0x45)then end

ddX=j2LpU:Section({Title=((_OHR[7]("YDsssYsX",(0x6d),4)) .. (_OHR[7]("DsscsqqR",(0x6d),4)) .. (_OHR[7]("sWeDecDR",(0x6d),4)) .. (_OHR[7]("efeqeceV",(0x6d),4))),Opened=((not(0x0==0x0)))})
ddX:Paragraph({
Title=((_OHR[7]("DqeYefeWtqqYDWXD",(0x9e),4)) .. (_OHR[7]("eGzqzVbsbbbWtYtf",(0x9e),4))),
Desc=((_OHR[7]("sXtfWVtXDDfVqqezVtfDctXtfYRWsqRYccsqcAVAYRWctscWRsVVVecbVseWXecfqcXqGAcADsqcAszWqssVRcVWADGqWeesbcqqXGtAAtVzbGqsztzffcbXRDXGDzAzqWteVttfztcqczVftcGzsGXARsGAXsXYcbefYDcfDbfcsDRzqtXqftctbfsWezDYVcWAYDbYDcXYttsADDYXDRsqYtqfztDAzesbqDtffbeGGDGzfRfVWDYfAbDVbzWzRWeqztYtsYDWbDWYRcGVDDbfebYczzRzbXVqYtebWfDWeqqfzcWDtGbARtAzRGVRVbGfGcGbRDzAGzYzDWeeAtzestRRWcefeXbffGYXzDRAXzezAqtAbYefYsbVcsbRetVfeVeXqDGVeDVzDtYDXtfeDteR",(0xa),3)) .. (_OHR[7]("AebzeceAVcYYYccWzRqVXcGtsDcAXeAztszAbetYzYbAtsqszbXffcYbDDeGfqezfscADezYzYqcAsbRbWsfeGWbADXAsebzcsfAVecYcsWGDsRsctXfqAetGDXcbqfzfbzzAttfztfqWGeRbXWfVAVtzDDAXztzzbezztffctGqDGcfAXffbVftVDbAsDGzRbGDttVXqfbWVcsWzRsVtVXteDeAzDsztWWDRtfXRRcWbczWGRWVfcDbtDYGqzbzVtzzqtGbAszWzqRYYceAWDfYzbeVtDczzbbDctcXAfWWqDXsqcVAsDeYsbGAXqzzYbtDGtbtssRWWzRfAcbAzDtYWbWVzqtzWXfzbteXXfDWRcAWRRfVYVbWfDWAWefzfWceAtXbqYGWDqAsXcGAfDAYAbbG",(0xa),3)) .. (_OHR[7]("qcczVAzAfRqVesYsXXYfYVWtfDzztccXXRsezcVAeYbGWsefXtWfVeRYsbVcGDDzWtAeYtDfWtYqDGYRYbGfqGDbcDWzDcAXVRWqRcXAVRWczsRRtXDffDXfqbqqcDzRYczDRGcAYRVVGseRbXWfAAqXWDXctebzttceztffctDqzGqscbsfXcqWRDXctqczRtXDWtcfftVqcGzftXDfXGDtzDXVszfzeWcqftqbRfsWbczWfRbVsGRbtDcczzbzsXezzttXsRzWzeRssceAWDVYebbVceAzXbRqAtWXzYtWsDqRWcAqDAbARtAzqGRXYtcqstzXcYAWqctWVRXVfGqbADfGfzXzzbsqWtAtfYqWRcAWzRRVVActsDeGDqfzYtXzVtttsRVWDzefXcGAfDXYGbRf",(0xa),3)) .. (_OHR[7]("eAsXeDRVtqezesXAYeYYsYXGYssYAXAfXVeXfDeVDebzetqqWtRtbRDWfDXYWcfAXDfYsbGVXqYzRXRDAtWteYcWfzzYXccARDXYWbbAXeDzDtqzqteWRRYWqzfsYczAqDcYcbYAReAzWtbzbtbtWYXWAzeRbcVDtGeADstVGsbYzbRfzDqfWbcqqzcsYcReqAbAGbDzDebsDctqfADAfsAADsWsXtffqDtfDbGqGbRAAebXcfGfeGYfstGcAssAseDYtsWGzsGRAWYfecVWRDfczeczbXqDAtqWDsWWzDGstcVAsDRYebRGtzezbbzeftDfWtAqDGbAsDRWqsXfetfqbGtRRbbfeGWWbDAARqezYsGAeezYGsAVsssfftYfDARtADVVADVzGsYAWecYzsqG",(0xa),3))),
Image=((_OHR[7]("WYGYGbGV",(0x8f),6))),
ImageSize=(0x1b8-0x190),
})
_c03Ik=j2LpU:Section({Title=((_OHR[7]("bsAWXDWc",(0x86),3)) .. (_OHR[7]("VDfWqqzW",(0x86),3)) .. (_OHR[7]("VebAVRsG",(0x86),3)) .. (_OHR[7]("VebAARtW",(0x86),3))),Opened=((2<1))})
if(((1435*3612+1)%19)>=0x13)then end

_c03Ik:Paragraph({
Title=((_OHR[7]("bYXVXsXfVYVqcttt",(0x97),5)) .. (_OHR[7]("tbAXVqADVGbAtYbb",(0x97),5))),
Desc=((_OHR[7]("RtfVsssVYAtqGeAt",(0x60),4)) .. (_OHR[7]("zAcccbDfscDYYDXY",(0x60),4)) .. (_OHR[7]("cAWcbtVYVVtzVYRR",(0x60),4)) .. (_OHR[7]("zcWGWRbXczGb",(0x60),4))),
Image=((_OHR[7]("cececVVb",(0xaa),2))),
ImageSize=(0x230-0x208),
})
X36k=j2LpU:Section({Title=((_OHR[7]("YqRYRcRz",(0x49),5)) .. (_OHR[7]("eXfVRses",(0x49),5)) .. (_OHR[7]("fGDqeXDs",(0x49),5)) .. (_OHR[7]("eeDzeXDs",(0x49),5))),Opened=((2<1))})
if(((3524*1623+5)%20)==0x4)then end

X36k:Paragraph({
Title=((_OHR[7]("feAqRtetRXRVstft",(0x73),2)) .. (_OHR[7]("YeYcfYfWeRetecYA",(0x73),2))),
Desc=((_OHR[7]("YYbWzXffbYzzeYbRbA",(0x6),4)) .. (_OHR[7]("YDDfbDfebAtYefzDXA",(0x6),4)) .. (_OHR[7]("VXYtqbzzfqqetXebbV",(0x6),4)) .. (_OHR[7]("qfYXqqqfYAqzXz",(0x6),4))),
Image=((_OHR[7]("tGbebGWq",(0xf8),1))),
ImageSize=(0xb*0x3+0x7),
})
_JRb=zXuV:Tab({
Title=((_OHR[7]("cXbVbDAsbWDY",(0xb4),1))),
Icon=((_OHR[7]("czczVDAD",(0x47),4))),
})
if(((2066*2825+4)%45)==0xd)then end

_iGZVH=_JRb:Section({Title=((_OHR[7]("AeDtfRReffqesffcqRYRbXqs",(0xd5),4))),Opened=(((0x1+0x0)==0x1))})
if _OHR[6](_OHR[10][4])~=1087614560 then error(0xb138) end

_iGZVH:Paragraph({
Title=((_OHR[7]("ssztDbRADDztRXDADtAtXAWAXz",(0x84),5))),
Desc=((_OHR[7]("RWsGzXsfsDYRfW",(0x98),1)) .. (_OHR[7]("qfzGzsRfsAYVfG",(0x98),1)) .. (_OHR[7]("zXqcqRsfGsXzXb",(0x98),1)) .. (_OHR[7]("qRqczsRYsqYRft",(0x98),1)) .. (_OHR[7]("qXzDzfRRsV",(0x98),1))),
Image=((_OHR[7]("AsVcReRA",(0x5d),6))),
ImageSize=(0x438-0x410),
})
if(((3720*3656+5)%79)>=0x4f)then end

_iGZVH:Paragraph({
Title=((_OHR[7]("AesqbsXeRqesRzszqscqeess",(0xb0),3))),
Desc=os.date(((_OHR[7]("AAteVctqGWWeXtsW",(0x18),1)))),
Image=((_OHR[7]("tGXftcXtXDWeWGWR",(0xfb),4))),
ImageSize=(0x36b-0x34d),
})
if(((1371*2510+1)%43)==0x6)then end

_iGZVH:Button({
Title=((_OHR[7]("tAcfAtteVqccbAcWGqWXcfVV",(0x41),5))),
Desc=((_OHR[7]("qcAVDfDY",(0xf3),3)) .. (_OHR[7]("WWzbzYbe",(0xf3),3)) .. (_OHR[7]("ttWVezRz",(0xf3),3)) .. (_OHR[7]("DcqcDYbY",(0xf3),3)) .. (_OHR[7]("VYcD",(0xf3),3))),
Callback=function()
setclipboard(((_OHR[7]("RVbsVezAYYsDAbtfXqGt",(0x25),3))))
uSq9:Notify({
Title=((_OHR[7]("tAGRGqteGXVqbcVcce",(0x41),5))),
Content=((_OHR[7]("AtYzeqRXqDeYRA",(0xdc),4)) .. (_OHR[7]("YeeWWtWVGeGRGt",(0xdc),4)) .. (_OHR[7]("WRXcWzWGWG",(0xdc),4))),
Icon=((_OHR[7]("ececDDDY",(0x8),6))),
Duration=(0x3*0x1+0x0),
})
end,
})
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x6f0a) end

_iGZVH:Button({
Title=((_OHR[7]("DDtRGAtG",(0x3d),3)) .. (_OHR[7]("cRRqVVeX",(0x3d),3)) .. (_OHR[7]("DfeRRWRW",(0x3d),3)) .. (_OHR[7]("AfsqtRcz",(0x3d),3)) .. (_OHR[7]("Wt",(0x3d),3))),
Desc=((_OHR[7]("tbYcRVzfGY",(0x63),3)) .. (_OHR[7]("eVzbDVqzAz",(0x63),3)) .. (_OHR[7]("DWfbDbtfRe",(0x63),3)) .. (_OHR[7]("YcVRAY",(0x63),3))),
Callback=function()
setclipboard(((_OHR[7]("qWqXzszebsbqbGbbbAtW",(0x9a),4))))
uSq9:Notify({
Title=((_OHR[7]("YWRqqGscfcbzDcqWXY",(0x3a),6))),
Content=((_OHR[7]("XDXRccfzzYsX",(0xab),3)) .. (_OHR[7]("fqDqYbRqAzes",(0xab),3)) .. (_OHR[7]("VVfWYRqctXAc",(0xab),3)) .. (_OHR[7]("XWYRqcXXez",(0xab),3))),
Icon=((_OHR[7]("GeWcGsWc",(0x23),4))),
Duration=(0x2a-0x27),
})
end,
})
if _OHR[6](_OHR[10][6])~=4100778686 then error(0xb511) end

_iGZVH:Keybind({
Title=((_OHR[7]("beWVVqtX",(0x77),2)) .. (_OHR[7]("WRbVVtAc",(0x77),2)) .. (_OHR[7]("WtVVtDRs",(0x77),2)) .. (_OHR[7]("bzcGcRtX",(0x77),2)) .. (_OHR[7]("czAY",(0x77),2))),
Desc=((_OHR[7]("RfYcDReYqtefqWtAbAXb",(0xa1),1))),
Value=((_OHR[7]("YqsbRtRfsGfqRXfqfXYc",(0xc4),5))),
Callback=function(_QhR0W)
zXuV:Toggle()
end,
})
if(((2863*2108+2)%27)==0x1)then end

kr7=zXuV:Tab({
Title=((_OHR[7]("cDXAWbAYtGDfRWqWzeYARzsR",(0xb6),1))),
Icon=((_OHR[7]("XGfVzYzD",(0xdd),3))),
})
if(((3387*768+5)%30)>=0x1e)then end

kr7:Button({
Title=((_OHR[7]("VzzAebffzfzGAbGY",(0xf0),1)) .. (_OHR[7]("qWtfGbbYXWYbfefc",(0xf0),1)) .. (_OHR[7]("VDqseRfAzeec",(0xf0),1))),
Desc=((_OHR[7]("zDRcfDqGRsfbqDVcAetYGfczbqcDcsbfGYcbWWAeVbWXAsAbXAAtGeXDbqWscVbV",(0xb5),5)) .. (_OHR[7]("RfqzRAfeqssARWtbAYGztscDAebVVAcAbeGYAtWVGGczWqVcGcXRVtAAcztXbc",(0xb5),5))),
Callback=function()
(_OHR[11])(game:HttpGet(((_OHR[7]("qRzszqbAbAGfctcGbYbGtcGtbfbbXXWfXcWzXzWG",(0xfa),5)) .. (_OHR[7]("qczzqstRtYbctftcbeGfbtbbbtGVbzWVXsWtXDAV",(0xfa),5)) .. (_OHR[7]("ftfeYctDtDtbttcGbYbbbGteGWbtWWWXWGXqAcXY",(0xfa),5)) .. (_OHR[7]("qtqGqGcRWRtGtAtDcDcAcXWVbscfARWzXcWe",(0xfa),5)))))()
uSq9:Notify({
Title=((_OHR[7]("seqzzGRGqGzGRDDzzXfAqtqG",(0x5),5))),
Content=((_OHR[7]("cGsXszVceVDfAGezqDRXetfcszqeDDYXDqttfXqWtVezzzXqDeWVbtqeWeGXzDczWesc",(0xc0),4)) .. (_OHR[7]("DAqRqbWfzAzbAtqzDYRXqYDfsGeWzVYbzXtDftttbteDXAzXDztcXGqqGttWzeGYWA",(0xc0),4))),
Icon=((_OHR[7]("fYfsYtDGDeDRDbDeRfeXeeeRDRqW",(0x5b),5))),
Duration=(0x275-0x272),
})
end,
})
_Ydvr=zXuV:Tab({
Title=((_OHR[7]("VqeXVcDGfstY",(0x13),3))),
Icon=((_OHR[7]("RzsGRtsW",(0xc5),5))),
})
mEo8Z=game:GetService(((_OHR[7]("eWRqtRAGRqzfDA",(0xa5),3))))
if _OHR[6](_OHR[10][1])~=3935930688 then error(0x1f1f) end

R3XgP=game:GetService(((_OHR[7]("VAAqDsXtAYbXcqRGXqcc",(0x7),3))))
I3c=mEo8Z.LocalPlayer
_m5e27=(0x2d-0x2b)
_VB5M=nil
uGl=nil
DldOx=nil
if(((2590*536+2)%54)==0x30)then end

_i68WJ=(0xa8-0xa8)
_Ydvr:Toggle({
Title=((_OHR[7]("fADtbcfteVXqzYDWGYtVXzcX",(0x1),6))),
Desc="",
Value=((0x0==0x1)),
Callback=function(_k9w1h)
if _k9w1h then
local _PKWE=I3c.Character
if not _PKWE then return end
local KZl=_PKWE:FindFirstChild(((_OHR[7]("GVAqVcsG",(0x3b),5)) .. (_OHR[7]("VbVGVtst",(0x3b),5)) .. (_OHR[7]("ceVGVARt",(0x3b),5)) .. (_OHR[7]("cqVYAYRt",(0x3b),5))))
local uP8fC=_PKWE:FindFirstChild(((_OHR[7]("WeWqWzWAcfGVGcRs",(0xaf),2))))
if not KZl or not uP8fC then return end
uP8fC.AutoRotate=((0x0==0x1))
uGl=uP8fC
DldOx=KZl
_i68WJ=(0x17b-0x17b)
if _VB5M then
_VB5M:Disconnect()
_VB5M=nil
end
_VB5M=R3XgP.Heartbeat:Connect(function(_PR73A)
if not DldOx or not DldOx.Parent then
_VB5M:Disconnect()
_VB5M=nil
return
end
_i68WJ=(_OHR[9])({5,1,5,2,5,3,19,6},{},_i68WJ,_m5e27,_PR73A)
DldOx.CFrame=CFrame.new(DldOx.Position)*CFrame.Angles((0x334-0x334),_i68WJ,(0x195-0x195))
end)
else
if _VB5M then
_VB5M:Disconnect()
_VB5M=nil
end
if uGl then
uGl.AutoRotate=(((0x1+0x0)==0x1))
uGl=nil
end
DldOx=nil
end
end
})
if(((2988*3647+3)%18)==0x1)then end

_Ydvr:Slider({
Title=((_OHR[7]("DtVARWtAzAsqDfzsfDzeXebR",(0x11),3))),
Desc="",
Value={
Min=(0x2aa-0x2aa),
Max=(0x44c-0x3e8),
Default=(0x33a-0x338),
Step=(0.1*1.0),
},
Callback=function(_mjfA)
_m5e27=_mjfA
end
})
if _OHR[6](_OHR[10][2])~=2390300871 then error(0x2b7c) end

k9FU={}
_O2ohp=nil
if(((1937*3957+6)%26)==0x19)then end

KZi=((2<1))
if _OHR[6](_OHR[10][3])~=700560794 then error(0x7639) end

_Ydvr:Toggle({
Title=((_OHR[7]("fWDezXYVqsDsYeRzYbDYfVst",(0x95),5))),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_Cqh)
if _Cqh then
if KZi then return end
KZi=(((2-1)==0x1))
for _DO1Zj,Fbf in ipairs(workspace:GetDescendants())do
if Fbf:IsA(((_OHR[7]("cGAWVtAWVtsRsfRfRcYssGReRDsDsq",(0xb8),5))))and not k9FU[Fbf]then
k9FU[Fbf]=Fbf.HoldDuration
Fbf.HoldDuration=(0x342-0x342)
end
end
_O2ohp=workspace.DescendantAdded:Connect(function(_xWccv)
if KZi and _xWccv:IsA(((_OHR[7]("zVbttftbtGGDXfXAGsGeGAGzczcWRe",(0xa4),2))))and not k9FU[_xWccv]then
k9FU[_xWccv]=_xWccv.HoldDuration
_xWccv.HoldDuration=(0xe3-0xe3)
end
end)
else
if not KZi then return end
KZi=((0x0==0x1))
for _Ip92,jDt in pairs(k9FU)do
if _Ip92 and _Ip92.Parent then
_Ip92.HoldDuration=jDt
end
end
for Nr7LU in pairs(k9FU)do
k9FU[Nr7LU]=nil
end
if _O2ohp then
_O2ohp:Disconnect()
_O2ohp=nil
end
end
end
})
if(((2584*2404+3)%27)==0xe)then end

_Ydvr:Button({
Title=((_OHR[7]("ffYDVDfqfbAtbetzcztbtGXzGz",(0xe5),2))),
Desc="",
Icon=((_OHR[7]("tYtctRXWXVtfGs",(0xf3),1)) .. (_OHR[7]("tRtWbWXGXVGGtG",(0xf3),1)) .. (_OHR[7]("tGtVbGWWXR",(0xf3),1))),
Callback=function()
local BBR=game.Players.LocalPlayer.PlayerGui:FindFirstChild(((_OHR[7]("AsADAqRW",(0x59),6))))
if BBR then BBR:Destroy()end
local tKe=Instance.new(((_OHR[7]("fReDYRDRDRDtqAqtqY",(0xe8),6))))
local _B7f=(0x168-0x167)
local _NJa=((0x0==0x1))
local iaLZL=(((1+1)==0x1))
local _s2eu=Instance.new(((_OHR[7]("AbRtRqYRAc",(0x40),6))))
local _edN=Instance.new(((_OHR[7]("RfRcsWYeYVRefAeGeYfX",(0x11),6))))
local Cd8g6=Instance.new(((_OHR[7]("csWcsbfecRWAVbeebsXV",(0x14),3))))
local PgACB=Instance.new(((_OHR[7]("RXfVYRYssRfXfbfcYtYc",(0x4f),5))))
local zSBt=Instance.new(((_OHR[7]("zzbDbAtzWftYtDXAGz",(0xdd),2))))
local _DM7=Instance.new(((_OHR[7]("AYAGRXsfscAfYVfWfsYt",(0x22),6))))
local _pQMo=Instance.new(((_OHR[7]("zbzXqXzsWebXWGWeXb",(0xc6),1))))
local _MvtL=Instance.new(((_OHR[7]("eqqXzezceezqzebttDtt",(0xf5),5))))
local w833=Instance.new(((_OHR[7]("WAGDGzGVceRVVfVqRRsb",(0x8c),2))))
local Rqy=Instance.new(((_OHR[7]("AGARVYVWYYAeAXAARtRA",(0x4c),4))))
local fKYN=Instance.new(((_OHR[7]("qfYbzRczWVqqcGzfsWVf",(0x59),3))))
tKe.Name=((_OHR[7]("DeeczqzG",(0xb9),1)))
tKe.Parent=game.Players.LocalPlayer:WaitForChild(((_OHR[7]("bDbRWDtsXDtbWzWfcq",(0xd2),2))))
tKe.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
tKe.ResetOnSpawn=(((0x1-0x1)==0x2))
_s2eu.Parent=tKe
_s2eu.BackgroundColor3=Color3.fromRGB((0x475-0x3d2),(0x21de-0x20df),(0x6*0x16+0x5))
_s2eu.BorderColor3=Color3.fromRGB((0x1e*0x3+0xd),(0xe*0x2+0xc1),(0x1aa-0xd5))
_s2eu.Position=UDim2.new((0.100320168+0x0),((0+0x282)-0x282),(0.379746825*1.0),((0+0x288)-0x288))
_s2eu.Size=UDim2.new((0x27b-0x27b),(0x27*0x2+0x70),(0xdb-0xdb),((57+0x271)-0x271))
_edN.Name=((_OHR[7]("XzWA",(0x95),5)))
_edN.Parent=_s2eu
_edN.BackgroundColor3=Color3.fromRGB((0x26*0x2+0x3),(0x14*0xc+0xf),(0x1e*0x5+0x2))
_edN.Size=UDim2.new((0x0-0x0),(0x6*0x2+0x20),(0x7c-0x7c),((28+0x108)-0x108))
_edN.Font=Enum.Font.SourceSans
_edN.Text=((_OHR[7]("tXzfeV",(0xc6),2)))
_edN.TextColor3=Color3.fromRGB((0x51-0x51),(0x11e-0x11e),(0x0-0x0))
_edN.TextSize=(14.0*1.0)
Cd8g6.Name=((_OHR[7]("ctcAceAb",(0x35),1)))
Cd8g6.Parent=_s2eu
Cd8g6.BackgroundColor3=Color3.fromRGB(((215+0x7c)-0x7c),(0x2ba-0x1bb),((121+0x19e)-0x19e))
Cd8g6.Position=UDim2.new((0x0-0x0),(0x2ca-0x2ca),(0.491228074*1.0),(0x1ae-0x1ae))
Cd8g6.Size=UDim2.new((0x0-0x0),(0x10*0x2+0xc),(0x116-0x116),(0x3f0-0x3d4))
Cd8g6.Font=Enum.Font.SourceSans
Cd8g6.Text=((_OHR[7]("YfAccb",(0x3c),2)))
Cd8g6.TextColor3=Color3.fromRGB((0x0-0x0),(0xcd-0xcd),(0x0-0x0))
Cd8g6.TextSize=(14.0*1.0)
PgACB.Name=((_OHR[7]("sDRfRAfD",(0x78),1)))
PgACB.Parent=_s2eu
PgACB.BackgroundColor3=Color3.fromRGB((0x21de-0x20df),(0x33*0x2+0x93),((74+0x3d)-0x3d))
PgACB.Position=UDim2.new((0.702823281*1.0),(0x31f-0x31f),(0.491228074*1.0),(0x170-0x170))
PgACB.Size=UDim2.new((0x1da-0x1da),(0x2e9-0x2b1),(0x343-0x343),(0x1a9-0x18d))
PgACB.Font=Enum.Font.SourceSans
PgACB.Text=((_OHR[7]("YYeRtReADcXG",(0x34),6)))
PgACB.TextColor3=Color3.fromRGB((0x219-0x219),((0+0x4)-0x4),(0x20b-0x20b))
PgACB.TextSize=(14.0*1.0)
zSBt.Parent=_s2eu
zSBt.BackgroundColor3=Color3.fromRGB((0x222-0x130),(0x870-0x834),(0x15ea-0x14eb))
zSBt.Position=UDim2.new((0.469327301+0x0),(0x0-0x0),((0+0x62)-0x62),((0+0x1d)-0x1d))
zSBt.Size=UDim2.new(((0+0x8e)-0x8e),((100+0x276)-0x276),(0x135-0x135),(0x460-0x444))
zSBt.Font=Enum.Font.SourceSans
zSBt.Text=((_OHR[7]("btzDzqzVGttDbVRADXqesAqWbD",(0xd1),4)))
zSBt.TextColor3=Color3.fromRGB((0x12c-0x12c),(0x35e-0x35e),((0+0x207)-0x207))
zSBt.TextScaled=((not(0x1==0x0)))
zSBt.TextSize=(14.0+0x0)
zSBt.TextWrapped=((not(0x1==0x0)))
_DM7.Name=((_OHR[7]("XqWsWsWV",(0xa9),6)))
_DM7.Parent=_s2eu
_DM7.BackgroundColor3=Color3.fromRGB((0x11*0x7+0xe),(0x6cc-0x63b),(0x3*0x2+0xf9))
_DM7.Position=UDim2.new((0.231578946+0x0),(0x373-0x373),(0x119-0x119),(0x10e-0x10e))
_DM7.Size=UDim2.new(((0+0x122)-0x122),(0x382-0x355),((0+0x269)-0x269),(0x214-0x1f8))
_DM7.Font=Enum.Font.SourceSans
_DM7.Text=((_OHR[7]("DV",(0x85),4)))
_DM7.TextColor3=Color3.fromRGB((0x0-0x0),(0x2e-0x2e),(0x8f-0x8f))
_DM7.TextScaled=((not(0x1==0x0)))
_DM7.TextSize=(14.0+0x0)
_DM7.TextWrapped=(((2-1)==0x1))
_pQMo.Name=((_OHR[7]("eWDsDbDeDb",(0x2d),2)))
_pQMo.Parent=_s2eu
_pQMo.BackgroundColor3=Color3.fromRGB((0x1b6-0xb7),(0x158-0x103),(0x0-0x0))
_pQMo.Position=UDim2.new((0.468421042+0x0),((0+0x204)-0x204),(0.491228074*1.0),(0x26a-0x26a))
_pQMo.Size=UDim2.new((0x1b8-0x1b8),((44+0x2f5)-0x2f5),(0xf2-0xf2),(0x117-0xfb))
_pQMo.Font=Enum.Font.SourceSans
_pQMo.Text=((_OHR[7]("eA",(0xd9),6)))
_pQMo.TextColor3=Color3.fromRGB((0x0-0x0),(0x43-0x43),(0x119-0x119))
_pQMo.TextScaled=((0x0==0x0))
_pQMo.TextSize=(14.0*1.0)
_pQMo.TextWrapped=(((0x1+0x0)==0x1))
_MvtL.Name=((_OHR[7]("eszqzGqR",(0xc6),1)))
_MvtL.Parent=_s2eu
_MvtL.BackgroundColor3=Color3.fromRGB((0x11*0x2+0x59),(0x9f6-0x8f7),(0x2a*0x2+0xa3))
_MvtL.Position=UDim2.new((0.231578946*1.0),(0x2d1-0x2d1),(0.491228074+0x0),(0x11f-0x11f))
_MvtL.Size=UDim2.new((0xf4-0xf4),((45+0x27f)-0x27f),(0x1b5-0x1b5),((29+0x361)-0x361))
_MvtL.Font=Enum.Font.SourceSans
_MvtL.Text=((_OHR[7]("zX",(0xa3),4)))
_MvtL.TextColor3=Color3.fromRGB((0x190-0x190),(0x32c-0x32c),(0x0-0x0))
_MvtL.TextScaled=((1<2))
_MvtL.TextSize=(14.0*1.0)
_MvtL.TextWrapped=((1<2))
w833.Name=((_OHR[7]("bYzeeeVzXe",(0x6f),3)))
w833.Parent=_s2eu
w833.BackgroundColor3=Color3.fromRGB((0x1fa4-0x1ec3),(0x3b6-0x39d),(0x1c6-0x1c6))
w833.Font=Enum.Font.SourceSans
w833.Size=UDim2.new((0xcb-0xcb),((45+0x241)-0x241),(0x1e2-0x1e2),(0xd*0x2+0x2))
w833.Text=((_OHR[7]("cAeesWVXesfR",(0xc0),4)))
w833.TextSize=(0x4*0x7+0x2)
w833.Position=UDim2.new((0x327-0x327),(0x3f-0x3f),-((1+0x1f5)-0x1f5),(0x51-0x36))
Rqy.Name=((_OHR[7]("eAqcqDzYzzbDbttq",(0xce),6)))
Rqy.Parent=_s2eu
Rqy.BackgroundColor3=Color3.fromRGB(((192+0x1b4)-0x1b4),(0x2ee-0x258),(0x3aa-0x2c4))
Rqy.Font=Enum.Font.SourceSans
Rqy.Size=UDim2.new((0x2b-0x2b),(0x331-0x304),(0x33-0x33),(0x47-0x2b))
Rqy.Text=((_OHR[7]("ecsDXccffbcq",(0xb7),3)))
Rqy.TextSize=(0x5*0x2+0x1e)
Rqy.Position=UDim2.new(((0+0xa9)-0xa9),(0x688-0x65c),-(0x1de-0x1dd),(0x2a1-0x286))
fKYN.Name=((_OHR[7]("zfzYzqzGzAqqzqqGfe",(0xef),5)))
fKYN.Parent=_s2eu
fKYN.BackgroundColor3=Color3.fromRGB((0x2c*0x2+0x68),(0x12c-0x96),((230+0x1b2)-0x1b2))
fKYN.Font=Enum.Font.SourceSans
fKYN.Size=UDim2.new(((0+0x29c)-0x29c),(0x708-0x6db),((0+0x3c)-0x3c),((28+0xb8)-0xb8))
fKYN.Text=((_OHR[7]("sR",(0x5d),3)))
fKYN.TextSize=(0x618-0x5f0)
fKYN.Position=UDim2.new((0x14b-0x14b),((44+0x2e5)-0x2e5),-((1+0x33)-0x33),(0x9*0x6+0x3))
fKYN.Visible=((2<1))
_B7f=(0x207-0x206)
local _cGX=game:GetService(((_OHR[7]("YDYcesfeDfeAzY",(0x36),2)))).LocalPlayer
local gOWl=game.Players.LocalPlayer.Character
local vPaI3=gOWl and gOWl:FindFirstChildWhichIsA(((_OHR[7]("RAeAeReszcqttRbb",(0xab),1))))
_NJa=((2<1))
game:GetService(((_OHR[7]("eYfczYeVqYDXqfzWqAtz",(0xe),2)))):SetCore(((_OHR[7]("tbcWcAGRctVD",(0x27),1)) .. (_OHR[7]("WAczczGcAeVW",(0x27),1)) .. (_OHR[7]("WAczcVGX",(0x27),1))),{
Title=((_OHR[7]("qfbscstRtVVczYqAfAbVtXtAbA",(0xb4),6))),
Text=((_OHR[7]("eVDDbDfbzYXeqzzXWc",(0x20),6)) .. (_OHR[7]("VbWbRzsfsbRbqcqYWV",(0x20),6)) .. (_OHR[7]("zzWbYceWtWDXqbWzfG",(0x20),6)) .. (_OHR[7]("sVfseRtXDDqGXczRbz",(0x20),6))),
Icon=((_OHR[7]("fYssRcRWszqfqXqqeDeseRDeeADYqAqq",(0x20),2)) .. (_OHR[7]("fcfVeGecDWqsqeqfefeDbAebDVDzDVtz",(0x20),2)) .. (_OHR[7]("eqebDfeVYXzfzRzYzczbeDtctqXRXz",(0x20),2))),
Duration=(0xc8-0xc3)
})
_s2eu.Active=((0x0==0x0))
_s2eu.Draggable=(((0x1+0x0)==0x1))
PgACB.MouseButton1Down:connect(function()
if _NJa==((0x0==0x0))then
_NJa=((2<1))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,((1<2)))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,(((2-1)==0x1)))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,((0x0==0x0)))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,(((0x1+0x0)==0x1)))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,((not(0x1==0x0))))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,((not(0x1==0x0))))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,(((2-1)==0x1)))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,((not(0x1==0x0))))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,((0x0==0x0)))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,(((2-1)==0x1)))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,((1<2)))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,((0x0==0x0)))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,((not(0x1==0x0))))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,((not(0x1==0x0))))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,(((2-1)==0x1)))
_cGX.Character.Humanoid:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
else
_NJa=(((2-1)==0x1))
for tgzl=(0x153-0x152),_B7f do
spawn(function()
local J0WdW=game:GetService(((_OHR[7]("bfbGbcbztYXqWAXWXWcD",(0xd1),2)))).Heartbeat
iaLZL=(((0x1+0x0)==0x1))
local fKU4=game.Players.LocalPlayer.Character
local GDJWc=fKU4 and fKU4:FindFirstChildWhichIsA(((_OHR[7]("DsXYXzbbtczVtYqq",(0x1d),3))))
while iaLZL and J0WdW:Wait()and fKU4 and GDJWc and GDJWc.Parent do
if GDJWc.MoveDirection.Magnitude>(0x210-0x210)then
fKU4:TranslateBy(GDJWc.MoveDirection)
end
end
end)
end
game.Players.LocalPlayer.Character.Animate.Disabled=((0x0==0x0))
local kwD=game.Players.LocalPlayer.Character
local _xZLvm=kwD:FindFirstChildOfClass(((_OHR[7]("fYRYstsRRRReRsRs",(0xc1),5))))or kwD:FindFirstChildOfClass(((_OHR[7]("RGYVDXeWzbzbtq",(0xa5),1)) .. (_OHR[7]("YYYVzRetzzzbbc",(0xa5),1)) .. (_OHR[7]("YYYGDAefqW",(0xa5),1))))
for Fot,_wG4 in next,_xZLvm:GetPlayingAnimationTracks()do
_wG4:AdjustSpeed(((0+0x13)-0x13))
end
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,((2<1)))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,(((1+1)==0x1)))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,((not(0x0==0x0))))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,((0x0==0x1)))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,((not(0x0==0x0))))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,((0x0==0x1)))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,(((1+1)==0x1)))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,(((1+1)==0x1)))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,((2<1)))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,((2<1)))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,(((0x1-0x1)==0x2)))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,(((1+1)==0x1)))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,((0x0==0x1)))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,((0x0==0x1)))
_cGX.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,(((1+1)==0x1)))
_cGX.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Swimming)
end
if game:GetService(((_OHR[7]("WRqbesebWsXtfY",(0xc8),3)))).LocalPlayer.Character:FindFirstChildOfClass(((_OHR[7]("GRARVAsVsYsqsAsz",(0xba),5)))).RigType==Enum.HumanoidRigType.R6 then
local _JZqX=game.Players.LocalPlayer
local YipFU=_JZqX.Character.Torso
local m6vm0=((not(0x1==0x0)))
local xEBil=((1<2))
local _LIWd={f=(0x0-0x0),b=(0x0-0x0),l=(0x60-0x60),r=(0x2e3-0x2e3)}
local _xipcG={f=(0x0-0x0),b=(0x5f-0x5f),l=(0xe5-0xe5),r=(0x28-0x28)}
local Q8T=((50+0x43)-0x43)
local LAjUS=(0x15f-0x15f)
local TBL0=Instance.new(((_OHR[7]("ReYGYeeezceVeqDV",(0xdb),5))),YipFU)
TBL0.P=(90000.0+0x0)
TBL0.maxTorque=Vector3.new((9000000000.0*1.0),(9000000000.0*1.0),(9000000000.0+0x0))
TBL0.cframe=YipFU.CFrame
local fkh=Instance.new(((_OHR[7]("VeARRYRARXseYYfbsGfbfeqb",(0x4e),2))),YipFU)
fkh.velocity=Vector3.new((0x2a5-0x2a5),(0.1*1.0),((0+0x301)-0x301))
fkh.maxForce=Vector3.new((9000000000.0*1.0),(9000000000.0*1.0),(9000000000.0*1.0))
if _NJa==(((2-1)==0x1))then
_JZqX.Character.Humanoid.PlatformStand=((not(0x1==0x0)))
end
while _NJa==((0x0==0x0))or game:GetService(((_OHR[7]("AbfbftYbstttXX",(0x50),3)))).LocalPlayer.Character.Humanoid.Health==((0+0x2d2)-0x2d2)do
game:GetService(((_OHR[7]("ztbYbfzcbbtGWDXsXsGW",(0xdb),2)))).RenderStepped:Wait()
if _LIWd.l+_LIWd.r~=((0+0x24e)-0x24e)or _LIWd.f+_LIWd.b~=(0x2a1-0x2a1)then
LAjUS=(_OHR[9])({5,1,16,1,6,5,1,5,2,4,6},{(0.5+0x0)},LAjUS,Q8T)
if LAjUS>Q8T then
LAjUS=Q8T
end
elseif not(_LIWd.l+_LIWd.r~=(0x228-0x228)or _LIWd.f+_LIWd.b~=(0x34f-0x34f))and LAjUS~=(0x0-0x0)then
LAjUS=(_OHR[9])({5,1,16,1,17},{(0x2bc-0x2bb)},LAjUS)
if LAjUS<((0+0x2e9)-0x2e9)then
LAjUS=(0x0-0x0)
end
end
if(_LIWd.l+_LIWd.r)~=(0xe2-0xe2)or(_LIWd.f+_LIWd.b)~=(0x310-0x310)then
fkh.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(_LIWd.f+_LIWd.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(_LIWd.l+_LIWd.r,(_LIWd.f+_LIWd.b)*(0.2*1.0),(0xcd-0xcd)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*LAjUS
_xipcG={f=_LIWd.f,b=_LIWd.b,l=_LIWd.l,r=_LIWd.r}
elseif(_LIWd.l+_LIWd.r)==(0x0-0x0)and(_LIWd.f+_LIWd.b)==(0x2e8-0x2e8)and LAjUS~=(0x0-0x0)then
fkh.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(_xipcG.f+_xipcG.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(_xipcG.l+_xipcG.r,(_xipcG.f+_xipcG.b)*(0.2*1.0),(0x1ce-0x1ce)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*LAjUS
else
fkh.velocity=Vector3.new(((0+0x35c)-0x35c),((0+0x6d)-0x6d),(0x375-0x375))
end
TBL0.cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((_LIWd.f+_LIWd.b)*(0x25d-0x22b)*LAjUS/Q8T),(0x2f-0x2f),((0+0x27b)-0x27b))
end
_LIWd={f=(0xf6-0xf6),b=((0+0x13)-0x13),l=(0x239-0x239),r=((0+0x1a0)-0x1a0)}
_xipcG={f=((0+0x1ec)-0x1ec),b=((0+0x289)-0x289),l=((0+0x188)-0x188),r=(0x0-0x0)}
LAjUS=(0x21a-0x21a)
TBL0:Destroy()
fkh:Destroy()
_JZqX.Character.Humanoid.PlatformStand=((2<1))
game.Players.LocalPlayer.Character.Animate.Disabled=((2<1))
iaLZL=((not(0x0==0x0)))
else
local _GeN=game.Players.LocalPlayer
local _mkAL=_GeN.Character.UpperTorso
local jyPB=((0x0==0x0))
local m5kt=(((2-1)==0x1))
local BnM3h={f=(0x0-0x0),b=((0+0x8e)-0x8e),l=(0x18b-0x18b),r=(0x0-0x0)}
local aQw={f=(0x0-0x0),b=((0+0x316)-0x316),l=(0x32d-0x32d),r=((0+0x5f)-0x5f)}
local esic=(0x15e-0x12c)
local MuBux=((0+0xf2)-0xf2)
local Xp61=Instance.new(((_OHR[7]("eqqVtXbYWAbGbRbR",(0x7c),5))),_mkAL)
Xp61.P=(90000.0*1.0)
Xp61.maxTorque=Vector3.new((9000000000.0*1.0),(9000000000.0+0x0),(9000000000.0+0x0))
Xp61.cframe=_mkAL.CFrame
local uDCNk=Instance.new(((_OHR[7]("XAWfWsWeGtGAcsGWAzVWAAcW",(0x5e),6))),_mkAL)
uDCNk.velocity=Vector3.new((0x0-0x0),(0.1*1.0),(0x3e-0x3e))
uDCNk.maxForce=Vector3.new((9000000000.0+0x0),(9000000000.0*1.0),(9000000000.0*1.0))
if _NJa==((0x0==0x0))then
_GeN.Character.Humanoid.PlatformStand=((0x0==0x0))
end
while _NJa==((not(0x1==0x0)))or game:GetService(((_OHR[7]("VDGVcVGWVecGVR",(0x31),4)))).LocalPlayer.Character.Humanoid.Health==(0x170-0x170)do
wait()
if BnM3h.l+BnM3h.r~=(0x0-0x0)or BnM3h.f+BnM3h.b~=(0x216-0x216)then
MuBux=(_OHR[9])({5,1,16,1,6,5,1,5,2,4,6},{(0.5*1.0)},MuBux,esic)
if MuBux>esic then
MuBux=esic
end
elseif not(BnM3h.l+BnM3h.r~=(0xf7-0xf7)or BnM3h.f+BnM3h.b~=(0x15b-0x15b))and MuBux~=(0x141-0x141)then
MuBux=(_OHR[9])({5,1,16,1,17},{(0x307-0x306)},MuBux)
if MuBux<(0x70-0x70)then
MuBux=(0xe7-0xe7)
end
end
if(BnM3h.l+BnM3h.r)~=(0x1cd-0x1cd)or(BnM3h.f+BnM3h.b)~=(0x2f2-0x2f2)then
uDCNk.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(BnM3h.f+BnM3h.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(BnM3h.l+BnM3h.r,(BnM3h.f+BnM3h.b)*(0.2*1.0),(0x190-0x190)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*MuBux
aQw={f=BnM3h.f,b=BnM3h.b,l=BnM3h.l,r=BnM3h.r}
elseif(BnM3h.l+BnM3h.r)==(0x193-0x193)and(BnM3h.f+BnM3h.b)==((0+0x30d)-0x30d)and MuBux~=(0x137-0x137)then
uDCNk.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(aQw.f+aQw.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(aQw.l+aQw.r,(aQw.f+aQw.b)*(0.2+0x0),((0+0x1f7)-0x1f7)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*MuBux
else
uDCNk.velocity=Vector3.new((0x23e-0x23e),(0x23-0x23),((0+0x23a)-0x23a))
end
Xp61.cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((BnM3h.f+BnM3h.b)*(0xb*0x4+0x6)*MuBux/esic),(0x1dd-0x1dd),(0x253-0x253))
end
BnM3h={f=(0x1e3-0x1e3),b=(0x228-0x228),l=((0+0x156)-0x156),r=(0x34d-0x34d)}
aQw={f=((0+0x32c)-0x32c),b=(0x0-0x0),l=(0x103-0x103),r=(0x0-0x0)}
MuBux=(0x0-0x0)
Xp61:Destroy()
uDCNk:Destroy()
_GeN.Character.Humanoid.PlatformStand=((2<1))
game.Players.LocalPlayer.Character.Animate.Disabled=(((1+1)==0x1))
iaLZL=((2<1))
end
end)
local MmooZ
_edN.MouseButton1Down:connect(function()
MmooZ=_edN.MouseEnter:connect(function()
while MmooZ do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new((0x0-0x0),(0x153-0x152),(0x7a-0x7a))
end
end)
end)
_edN.MouseLeave:connect(function()
if MmooZ then
MmooZ:Disconnect()
MmooZ=nil
end
end)
local _KsJ
Cd8g6.MouseButton1Down:connect(function()
_KsJ=Cd8g6.MouseEnter:connect(function()
while _KsJ do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new(((0+0x216)-0x216),-(0xc-0xb),(0x0-0x0))
end
end)
end)
Cd8g6.MouseLeave:connect(function()
if _KsJ then
_KsJ:Disconnect()
_KsJ=nil
end
end)
game:GetService(((_OHR[7]("XtcYsXfeVGtzXc",(0x57),3)))).LocalPlayer.CharacterAdded:Connect(function(OcFxv)
wait((0.7*1.0))
game.Players.LocalPlayer.Character.Humanoid.PlatformStand=((not(0x0==0x0)))
game.Players.LocalPlayer.Character.Animate.Disabled=((2<1))
end)
_DM7.MouseButton1Down:connect(function()
_B7f=(_OHR[9])({5,1,16,1,6},{(0x1a-0x19)},_B7f)
_pQMo.Text=_B7f
if _NJa==(((0x1+0x0)==0x1))then
iaLZL=((not(0x0==0x0)))
for _gXx=(0x172-0x171),_B7f do
spawn(function()
local _eyD=game:GetService(((_OHR[7]("VzGtcDADVbVRVsAfAVRs",(0x35),4)))).Heartbeat
iaLZL=((not(0x1==0x0)))
local Ip5C=game.Players.LocalPlayer.Character
local o81hJ=Ip5C and Ip5C:FindFirstChildWhichIsA(((_OHR[7]("bYGbccGYAbVqsDRW",(0x28),1))))
while iaLZL and _eyD:Wait()and Ip5C and o81hJ and o81hJ.Parent do
if o81hJ.MoveDirection.Magnitude>(0xb5-0xb5)then
Ip5C:TranslateBy(o81hJ.MoveDirection)
end
end
end)
end
end
end)
_MvtL.MouseButton1Down:connect(function()
if _B7f==(0x2c8-0x2c7)then
_pQMo.Text=((_OHR[7]("DcsXqbqVfDtYtqtVXzXfXV",(0xac),6)) .. (_OHR[7]("YWYfzXzqbqtWDRXGWDWR",(0xac),6)))
wait((0x3-0x2))
_pQMo.Text=_B7f
else
_B7f=(_OHR[9])({5,1,16,1,17},{(0x2c2-0x2c1)},_B7f)
_pQMo.Text=_B7f
if _NJa==((not(0x1==0x0)))then
iaLZL=((not(0x0==0x0)))
for eDW=(0x15e-0x15d),_B7f do
spawn(function()
local _o4lb=game:GetService(((_OHR[7]("YtsWRARzYYebDWetzRqf",(0x77),1)))).Heartbeat
iaLZL=((1<2))
local _TkrY=game.Players.LocalPlayer.Character
local Zxrlt=_TkrY and _TkrY:FindFirstChildWhichIsA(((_OHR[7]("fbsRscYVYqYXfDfA",(0x7c),4))))
while iaLZL and _o4lb:Wait()and _TkrY and Zxrlt and Zxrlt.Parent do
if Zxrlt.MoveDirection.Magnitude>(0x30f-0x30f)then
_TkrY:TranslateBy(Zxrlt.MoveDirection)
end
end
end)
end
end
end
end)
w833.MouseButton1Click:Connect(function()
tKe:Destroy()
end)
Rqy.MouseButton1Click:Connect(function()
_edN.Visible=(((1+1)==0x1))
Cd8g6.Visible=(((0x1-0x1)==0x2))
PgACB.Visible=((2<1))
_DM7.Visible=((not(0x0==0x0)))
_pQMo.Visible=((not(0x0==0x0)))
_MvtL.Visible=(((0x1-0x1)==0x2))
Rqy.Visible=((not(0x0==0x0)))
fKYN.Visible=((0x0==0x0))
tKe.Frame.BackgroundTransparency=(0x2d8-0x2d7)
w833.Position=UDim2.new(((0+0x39)-0x39),((0+0xb1)-0xb1),-(0x14e-0x14d),(0xc*0x4+0x9))
end)
fKYN.MouseButton1Click:Connect(function()
_edN.Visible=((1<2))
Cd8g6.Visible=(((2-1)==0x1))
PgACB.Visible=(((0x1+0x0)==0x1))
_DM7.Visible=(((2-1)==0x1))
_pQMo.Visible=((0x0==0x0))
_MvtL.Visible=(((0x1+0x0)==0x1))
Rqy.Visible=(((0x1+0x0)==0x1))
fKYN.Visible=(((0x1-0x1)==0x2))
tKe.Frame.BackgroundTransparency=((0+0x160)-0x160)
w833.Position=UDim2.new((0x20d-0x20d),(0x126-0x126),-(0x25-0x24),(0x5*0x2+0x11))
end)
end
})
Xwq=((0x0==0x1))
I5E2=((16+0x1a3)-0x1a3)
h4H3j=nil
if _OHR[6](_OHR[10][4])~=1087614560 then error(0x215e) end

R7d=nil
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x5a81) end

_Ydvr:Toggle({
Title=((_OHR[7]("DAWttAqGGeWDzWGRWs",(0x40),4)) .. (_OHR[7]("DWGtXAqAttXAzGcfWf",(0x40),4))),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(AGyp)
Xwq=AGyp
if AGyp then
local KVs2r=game.Players.LocalPlayer.Character
local _eBoCT=KVs2r and KVs2r:FindFirstChild(((_OHR[7]("sqVVAWRGReRbsfsc",(0x5a),4))))
if _eBoCT then
if R7d==nil then
R7d=_eBoCT.WalkSpeed
end
_eBoCT.WalkSpeed=I5E2
end
h4H3j=game:GetService(((_OHR[7]("qfXRqsfAtVeGeVfXqXWW",(0x61),3)))).Heartbeat:Connect(function()
local UfLyo=game.Players.LocalPlayer.Character
local _W4b=UfLyo and UfLyo:FindFirstChild(((_OHR[7]("tqXVWDWeWGXRXDXc",(0x8f),5))))
if _W4b and _W4b.WalkSpeed~=I5E2 then
_W4b.WalkSpeed=I5E2
end
end)
print(((_OHR[7]("fDqbzzYReqDGYeRYseDsYRRbeW",(0x95),5)) .. (_OHR[7]("qDzcYtDtqtYeDesDDDRWfbDqfD",(0x95),5)) .. (_OHR[7]("zGYtqGeVYAefDADbRRssbV",(0x95),5))),I5E2)
else
if h4H3j then
h4H3j:Disconnect()
h4H3j=nil
end
local _CPC0=game.Players.LocalPlayer.Character
local LbsD2=_CPC0 and _CPC0:FindFirstChild(((_OHR[7]("RVfqYcDGDeDbDcDD",(0x5b),5))))
if LbsD2 then
if R7d then
LbsD2.WalkSpeed=R7d
R7d=nil
end
end
print(((_OHR[7]("AVVRYGDYARYDeRRz",(0xa),2)) .. (_OHR[7]("cbsYseVcYReGRseR",(0xa),2)) .. (_OHR[7]("fsRbcGYDeYAzfeqt",(0xa),2)) .. (_OHR[7]("RqcAYDsbAeesqzRD",(0xa),2)) .. (_OHR[7]("fzYzVcfzDARsfG",(0xa),2))))
end
end
})
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x3c38) end

_Ydvr:Slider({
Title=((_OHR[7]("VtRqfXAcVzDtYsRGzReAeebc",(0x51),6))),
Desc="",
Step=(0x28c-0x28b),
Value={
Default=(0x170-0x160),
Min=(0xd0-0xc0),
Max=(0x14*0x19+0x0)
},
Callback=function(_h9zjt)
I5E2=_h9zjt
if Xwq then
local _vQ7b=game.Players.LocalPlayer.Character
local n5fI=_vQ7b and _vQ7b:FindFirstChild(((_OHR[7]("VXVRVDsXRRRVfcYf",(0x50),1))))
if n5fI then
n5fI.WalkSpeed=_h9zjt
end
end
end
})
_Ydvr:Toggle({
Title=((_OHR[7]("AbWWWXscetez",(0xd3),1))),
Desc="",
Value=((0x0==0x1)),
Callback=function(CG1)
local v90FD=game:GetService(((_OHR[7]("ebqztAbbbsXDWt",(0xda),1)))).LocalPlayer
local EHqN=game:GetService(((_OHR[7]("WXtGXbGbWWWfWeGqcsce",(0x8),4))))
local aMHVU=v90FD.Character
if CG1 then
if _G.NoclipConnection then _G.NoclipConnection:Disconnect()end
if _G.CharacterAddedConnection then _G.CharacterAddedConnection:Disconnect()end
if aMHVU then
for _sVVD,karGq in ipairs(aMHVU:GetDescendants())do
if karGq:IsA(((_OHR[7]("GeXXtcWRGXWVWYWD",(0x2),4))))then
karGq.CanCollide=((0x0==0x1))
end
end
end
_G.NoclipConnection=EHqN.Stepped:Connect(function()
local IiIQk=v90FD.Character
if IiIQk then
for DVmX8,sFOF in ipairs(IiIQk:GetDescendants())do
if sFOF:IsA(((_OHR[7]("qeqcbDtcbAbbXsGz",(0xef),2))))then
sFOF.CanCollide=((0x0==0x1))
end
end
end
end)
_G.CharacterAddedConnection=v90FD.CharacterAdded:Connect(function(_O9d)
task.wait((0.5*1.0))
if CG1 then
for ptV,_V3oV in ipairs(_O9d:GetDescendants())do
if _V3oV:IsA(((_OHR[7]("VccfGqctAfVzcWcV",(0x2b),4))))then
_V3oV.CanCollide=((not(0x0==0x0)))
end
end
end
end)
else
if _G.NoclipConnection then
_G.NoclipConnection:Disconnect()
_G.NoclipConnection=nil
end
if _G.CharacterAddedConnection then
_G.CharacterAddedConnection:Disconnect()
_G.CharacterAddedConnection=nil
end
if aMHVU then
for jv22Z,_urH5 in ipairs(aMHVU:GetDescendants())do
if _urH5:IsA(((_OHR[7]("tcXetGteWYGtGRXX",(0x8f),6))))then
_urH5.CanCollide=(((2-1)==0x1))
end
end
end
end
end
})
if(((269*3142+3)%31)==0x14)then end

_Ydvr:Toggle({
Title=((_OHR[7]("cYXqbVGYWsWDGXXbXA",(0x64),5))),
Desc="",
Value=((2<1)),
Callback=function(cohF)
if cohF then
if _G.JumpConnection then
_G.JumpConnection:Disconnect()
_G.JumpConnection=nil
end
_G.JumpConnection=game:GetService(((_OHR[7]("VGcAAXVRGGsq",(0x39),1)) .. (_OHR[7]("GtctVWGsVRRX",(0x39),1)) .. (_OHR[7]("GAGDAGAz",(0x39),1)))).JumpRequest:Connect(function()
local _ewf6V=game:GetService(((_OHR[7]("DbzbstXbftctRX",(0xf0),3)))).LocalPlayer
local Aid6=_ewf6V.Character
if Aid6 then
local _PFKT=Aid6:FindFirstChildOfClass(((_OHR[7]("YGYVYAfzeWeqeDzt",(0x37),2))))
if _PFKT then
_PFKT:ChangeState(Enum.HumanoidStateType.Jumping)
end
end
end)
else
if _G.JumpConnection then
_G.JumpConnection:Disconnect()
_G.JumpConnection=nil
end
end
end
})
if _OHR[6](_OHR[10][1])~=3935930688 then error(0xd788) end

_gOp=game:GetService(((_OHR[7]("eDecetqqDzqWDb",(0xef),6))))
zza=_gOp.LocalPlayer
if _OHR[6](_OHR[10][2])~=2390300871 then error(0x20ac) end

_RtbTw=game:GetService(((_OHR[7]("AYceVRRRAfVWVGAVRtRG",(0x40),4))))
RPPh=(0x28*0x1+0x1e)
_tbq41=((2<1))
_BQTo=RPPh
if(((1474*594+4)%27)>=0x1b)then end

_xSD1D=nil
if(((2107*1708+6)%29)==0x0)then end

Jqa=function(_O9gGm)
local frkeI=workspace.CurrentCamera
if frkeI then
frkeI.FieldOfView=_O9gGm
end
end
_h9mbU=function()
if _OHR[6](_OHR[10][3])~=700560794 then error(0xfbfe) end
if _tbq41 then
Jqa(_BQTo)
else
Jqa(RPPh)
end
end
_Ydvr:Toggle({
Title=((_OHR[7]("VbVeAV",(0xa7),5))),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(Zos)
_tbq41=Zos
if Zos then
Jqa(_BQTo)
if not _xSD1D then
_xSD1D=zza.CharacterAdded:Connect(_h9mbU)
end
else
Jqa(RPPh)
if _xSD1D then
_xSD1D:Disconnect()
_xSD1D=nil
end
end
end
})
_Ydvr:Slider({
Title=((_OHR[7]("XetRbXAtffzzzzYbzXeb",(0x8d),5))),
Desc="",
Step=((1+0x319)-0x319),
Value={
Default=RPPh,
Min=(0x762-0x71c),
Max=(0x9*0xd+0x3)
},
Callback=function(_W7e)
_BQTo=_W7e
if _tbq41 then
Jqa(_W7e)
end
end
})
_Ydvr:Toggle({
Title=((_OHR[7]("esDbtDccezDb",(0xf9),3))),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(_f4HTC)
if _f4HTC then
game.Lighting.Ambient=Color3.new((0x28-0x27),(0x201-0x200),(0x14b-0x14a))
else
game.Lighting.Ambient=Color3.new((0.3*1.0),(0.3*1.0),(0.3*1.0))
end
end
})
_Ydvr:Button({
Title=((_OHR[7]("ccADYGccAReb",(0x98),6))),
Desc="",
Callback=function()
local _tnb=game:GetService(((_OHR[7]("VbtbGtVbetAtsX",(0xe0),3))))
local bZYK=game:GetService(((_OHR[7]("cqcAVRcXVDAtsYAVAVYb",(0x7e),2))))
local _qRzks=_tnb.LocalPlayer
local function eqtqs()
local DEOB=_qRzks.Character
if not DEOB or not DEOB.Parent then
DEOB=_qRzks.CharacterAdded:Wait()
end
return DEOB
end
local zy9jS=eqtqs()
local _HaOG=zy9jS:WaitForChild(((_OHR[7]("eceADRDbqGqzqqtX",(0x16),2))))
local _RV1=zy9jS:WaitForChild(((_OHR[7]("WtDDRRXA",(0xd4),3)) .. (_OHR[7]("VtsDXsGc",(0xd4),3)) .. (_OHR[7]("VbzDXsRV",(0xd4),3)) .. (_OHR[7]("VbXeesYV",(0xd4),3))))
local _HCn3=_qRzks:WaitForChild(((_OHR[7]("XAtbXbtDXVXqcqXcWV",(0xfb),4))))
for heOO,_PRI0D in pairs(_HCn3:GetChildren())do
if _PRI0D.Name==((_OHR[7]("tAzAzGbV",(0xe4),4)) .. (_OHR[7]("zDbetRbW",(0xe4),4)) .. (_OHR[7]("bfXRbftf",(0xe4),4)) .. (_OHR[7]("bfXqtcXV",(0xe4),4)))then
_PRI0D:Destroy()
end
end
local M66Mg=Instance.new(((_OHR[7]("bsXGWVXGXfXcbzGbcf",(0x95),5))))
M66Mg.Name=((_OHR[7]("eqYqYffDfRfA",(0x8b),4)) .. (_OHR[7]("YcYbfeDsfeee",(0x8b),4)) .. (_OHR[7]("YXeceeDD",(0x8b),4)))
M66Mg.Parent=_HCn3
local _paw2g=Instance.new(((_OHR[7]("YRYqYbYAfDqAeeezqszt",(0x2b),2))))
_paw2g.Size=UDim2.new((0x0-0x0),(0x311-0x2ad),(0x0-0x0),(0x60e-0x5dc))
_paw2g.Position=UDim2.new((0.5*1.0),-(0xd*0x3+0xb),(0.1*1.0),(0x25c-0x25c))
_paw2g.Text=((_OHR[7]("VzAzeDGtWAfWDADVRqGfcfYDsezqRR",(0xa1),3)))
_paw2g.BackgroundColor3=Color3.fromRGB((0x14eb-0x13ec),(0x18-0x18),(0x10e-0x10e))
_paw2g.Parent=M66Mg
local ep0eT=((2<1))
local _QRsMs=nil
local TSlQ={}
local function Az3()
TSlQ={}
for p2qyr,_HBpdQ in ipairs(zy9jS:GetDescendants())do
if _HBpdQ:IsA(((_OHR[7]("qYzGqtzYeezRzGzA",(0xee),5))))then
table.insert(TSlQ,{_HBpdQ,_HBpdQ.Transparency})
_HBpdQ.Transparency=(0.5+0x0)
end
end
end
local function q6Rv()
for _pe4L,sxSFV in ipairs(TSlQ)do
local pA6=sxSFV[((1+0x15c)-0x15c)]
local kM3=sxSFV[(0x32d-0x32b)]
if pA6 and pA6.Parent then
pA6.Transparency=kM3
end
end
TSlQ={}
end
local function BfxW()
if _QRsMs then return end
Az3()
_QRsMs=bZYK.Heartbeat:Connect(function()
if not _RV1 or not _RV1.Parent then
return
end
local LqYt9=_RV1.CFrame
local QFcg3=LqYt9*CFrame.new((0x16e-0x16e),-(0x4630c0-0x432380),(0x0-0x0))
_RV1.CFrame=QFcg3
_HaOG.CameraOffset=QFcg3:ToObjectSpace(CFrame.new(LqYt9.Position)).Position
bZYK.RenderStepped:Wait()
_RV1.CFrame=LqYt9
_HaOG.CameraOffset=Vector3.new((0x375-0x375),(0x204-0x204),(0x17f-0x17f))
end)
end
local function _mAnW()
if _QRsMs then
_QRsMs:Disconnect()
_QRsMs=nil
end
q6Rv()
if _RV1 and _RV1.Parent then
_RV1.CFrame=_RV1.CFrame
end
if _HaOG then
_HaOG.CameraOffset=Vector3.new((0x2e-0x2e),((0+0x12f)-0x12f),(0x31c-0x31c))
end
end
local function g65()
ep0eT=(_OHR[9])({5,1,12},{},ep0eT)
if ep0eT then
BfxW()
_paw2g.Text=((_OHR[7]("cWVAfsttRWtftfWVRXGWAztDWfDccG",(0x7d),3)))
_paw2g.BackgroundColor3=Color3.fromRGB(((0+0x25)-0x25),(0x18e7-0x17e8),(0x2d8-0x2d8))
else
_mAnW()
_paw2g.Text=((_OHR[7]("sDffsAXsRDGAccGVqezzYtVceVsYfY",(0x93),3)))
_paw2g.BackgroundColor3=Color3.fromRGB(((255+0xca)-0xca),(0x10b-0x10b),((0+0x227)-0x227))
end
end
_paw2g.MouseButton1Click:Connect(g65)
_qRzks.CharacterAdded:Connect(function(kAY99)
zy9jS=kAY99
_HaOG=zy9jS:WaitForChild(((_OHR[7]("XXWbGzGAGWVRAsGc",(0x72),6))))
_RV1=zy9jS:WaitForChild(((_OHR[7]("AeRtsXAq",(0x49),6)) .. (_OHR[7]("AzRDsesG",(0x49),6)) .. (_OHR[7]("RzRWseRR",(0x49),6)) .. (_OHR[7]("RzRVRqAV",(0x49),6))))
if ep0eT then
_mAnW()
BfxW()
end
end)
end
})
if(((3405*125+4)%79)>=0x4f)then end

_Ydvr:Button({
Title=((_OHR[7]("bqcscWtqGqVY",(0x6b),4))),
Callback=function()
local Qgn=Instance.new(((_OHR[7]("DVDtbVqVzVbDzAtDXG",(0xf9),2))))
local _QN0Df=Instance.new(((_OHR[7]("XXWWWbcYXA",(0x8e),6))))
local pS16U=Instance.new(((_OHR[7]("cbWsGzGRGc",(0x1a),4))))
local _Ydbe5=Instance.new(((_OHR[7]("zGzRqYqWXYzezXzAbtbA",(0xcc),4))))
local _Ly6=Instance.new(((_OHR[7]("AfYzRXGGqAsfVz",(0x5d),3))))
local kcQ=Instance.new(((_OHR[7]("YtzszbWRAbefDbDRctRY",(0xb8),3))))
local _Ii6=Instance.new(((_OHR[7]("zGbXtetGWbtztXWeGG",(0xd8),2))))
local LjN=Instance.new(((_OHR[7]("DYDeDXqYDqbztebXbY",(0xc9),6))))
local _wRdw=Instance.new(((_OHR[7]("tzXDXAWzcfWYWDGAVz",(0xbd),2))))
local aAkpx=Instance.new(((_OHR[7]("fGRRsXYWsVYGYYYzfAYf",(0x4a),5))))
local _j1X3=Instance.new(((_OHR[7]("zAstGfqccDVRWXbDYG",(0x96),3))))
local rr5A=Instance.new(((_OHR[7]("DbqGzVzzeYbbbVbftWtA",(0xf8),5))))
local WERm=Instance.new(((_OHR[7]("sWWGcRXfqqDXbGtAffAz",(0x4d),3))))
local rO7=Instance.new(((_OHR[7]("bqtzteXVbW",(0xb2),6))))
local ENOhO=Instance.new(((_OHR[7]("cesbRYRffqResXsARzRW",(0x3e),5))))
local ZLMy=Instance.new(((_OHR[7]("qAzDzzzVbeWVtftqWRGb",(0xdc),2))))
Qgn.Name=((_OHR[7]("bbXzWsXbVYcbGtcRtqGDbY",(0x17),5)))
Qgn.Parent=game.CoreGui
Qgn.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
_QN0Df.Name=((_OHR[7]("DezstzbV",(0xe2),1)))
_QN0Df.Parent=Qgn
_QN0Df.Active=(((0x1+0x0)==0x1))
_QN0Df.BackgroundColor3=Color3.fromRGB(((0+0x24c)-0x24c),(0x4b*0x2+0x0),((191+0x2e9)-0x2e9))
_QN0Df.BorderSizePixel=(0x94-0x94)
_QN0Df.Draggable=((0x0==0x0))
_QN0Df.Position=UDim2.new((0.482438415+0x0),(0x217-0x217),(0.454874992*1.0),(0x326-0x326))
_QN0Df.Size=UDim2.new((0x18d-0x18d),(0x241b-0x232e),(0x29d-0x29d),(0x12*0x1+0x9))
pS16U.Name=((_OHR[7]("RbYcecqsqbqGqctq",(0xa4),1)))
pS16U.Parent=_QN0Df
pS16U.BackgroundColor3=Color3.fromRGB(((80+0xef)-0xef),(0x27*0x2+0x2),(0x690-0x640))
pS16U.BorderSizePixel=(0x0-0x0)
pS16U.Draggable=((1<2))
pS16U.Position=UDim2.new(-(0.00200000009+0x0),(0x64-0x64),(0.989000022*1.0),(0x348-0x348))
pS16U.Size=UDim2.new((0x0-0x0),(0xb1c-0xa2f),(0x151-0x151),(0x213-0x188))
_Ydbe5.Name=((_OHR[7]("bsAtfsDbXsGbVsqtzsVbesYtzs",(0xc8),3)))
_Ydbe5.Parent=pS16U
_Ydbe5.BackgroundColor3=Color3.fromRGB((0x29b-0x29b),((150+0x13a)-0x13a),(0x32f-0x270))
_Ydbe5.BorderSizePixel=(0x374-0x374)
_Ydbe5.Position=UDim2.new(-(0.000210968778*1.0),(0x30c-0x30c),-(0.00395679474*1.0),(0x67-0x67))
_Ydbe5.Size=UDim2.new(((0+0x239)-0x239),(0x1d*0x8+0x5),(0x369-0x369),(0x5a-0x3f))
_Ydbe5.Font=Enum.Font.SourceSans
_Ydbe5.Text=((_OHR[7]("YbfXfeteeYbR",(0x36),2)))
_Ydbe5.TextColor3=Color3.fromRGB((0x1f*0x2+0xc1),((255+0xbf)-0xbf),(0x29*0x2+0xad))
_Ydbe5.TextScaled=((not(0x1==0x0)))
_Ydbe5.TextSize=(14.0*1.0)
_Ydbe5.TextWrapped=((0x0==0x0))
_Ly6.Name=((_OHR[7]("tRVGGRWzAAtV",(0x79),1)))
_Ly6.Parent=pS16U
_Ly6.BackgroundColor3=Color3.fromRGB((0x21*0x1+0x1e),(0x91-0x52),((63+0x34a)-0x34a))
_Ly6.BorderColor3=Color3.fromRGB((0x90-0x90),(0x31f-0x31f),(0x10b-0x4c))
_Ly6.BorderSizePixel=(0x0-0x0)
_Ly6.Position=UDim2.new((0.445025861*1.0),((0+0x1e4)-0x1e4),(0.402877688*1.0),((0+0x33f)-0x33f))
_Ly6.Size=UDim2.new((0x0-0x0),(0x36d-0x2fe),(0x251-0x251),(0x39c-0x37b))
_Ly6.Font=Enum.Font.SourceSans
_Ly6.PlaceholderColor3=Color3.fromRGB((0x19*0xa+0x5),(0x1bc-0xbd),(0x8f7-0x7f8))
_Ly6.Text=((_OHR[7]("YYef",(0xef),3)))
_Ly6.TextColor3=Color3.fromRGB((0x1d*0x8+0x17),((255+0x316)-0x316),(0x28*0x6+0xf))
_Ly6.TextScaled=(((0x1+0x0)==0x1))
_Ly6.TextSize=(14.0*1.0)
_Ly6.TextWrapped=((1<2))
kcQ.Name=((_OHR[7]("zqeAqA",(0xc2),1)))
kcQ.Parent=pS16U
kcQ.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0x36*0x2+0x2a),((191+0x190)-0x190))
kcQ.BorderSizePixel=(0x178-0x178)
kcQ.Position=UDim2.new((0.0759493634+0x0),((0+0xb)-0xb),(0.705797076*1.0),(0x203-0x203))
kcQ.Size=UDim2.new(((0+0x17f)-0x17f),(0x63*0x2+0x1),((0+0x2f8)-0x2f8),(0x1f*0x1+0x1))
kcQ.Font=Enum.Font.SourceSans
kcQ.Text=((_OHR[7]("seYXDqebzszD",(0xa1),1)))
kcQ.TextColor3=Color3.fromRGB((0x2ba-0x1bb),(0x2*0x7f+0x1),((255+0xef)-0xef))
kcQ.TextScaled=((not(0x1==0x0)))
kcQ.TextSize=(14.0*1.0)
kcQ.TextWrapped=(((0x1+0x0)==0x1))
kcQ.MouseButton1Click:Connect(function()
local qf2U=game.Players.LocalPlayer.Character.HumanoidRootPart
kcQ.Visible=((not(0x0==0x0)))
_wRdw.Text=((_OHR[7]("ffRs",(0x76),1)))
_wRdw.TextColor3=Color3.fromRGB((0x1bc-0x1bc),(0x2e*0x2+0xa3),(0x1d3-0x1d3))
aAkpx.Visible=((1<2))
rO7.Visible=((not(0x1==0x0)))
local IeV=Instance.new(((_OHR[7]("DeeAcWXeYscXfzGfzGzqbftV",(0x45),3))),qf2U)
local hpX=Instance.new(((_OHR[7]("tsAccXWeXeVRVAXb",(0x73),3))),qf2U)
IeV.MaxForce=Vector3.new(math.huge,math.huge,math.huge)
game:GetService(((_OHR[7]("WeWWGXVRVDVscbAGRGAY",(0x57),6)))).RenderStepped:connect(function()
hpX.MaxTorque=Vector3.new(math.huge,math.huge,math.huge)
hpX.D=(0x9*0x22b+0x5)
hpX.P=(0x10*0x186a+0x0)
hpX.CFrame=game.Workspace.CurrentCamera.CFrame
end)
end)
_Ii6.Name=((_OHR[7]("RcsfsXYssces",(0x64),2)))
_Ii6.Parent=pS16U
_Ii6.BackgroundColor3=Color3.fromRGB((0xa50-0xa00),(0x193-0x143),((80+0x96)-0x96))
_Ii6.BorderSizePixel=(0x192-0x192)
_Ii6.Position=UDim2.new((0.0759493634*1.0),(0xc8-0xc8),(0.402877688*1.0),(0x94-0x94))
_Ii6.Size=UDim2.new(((0+0x224)-0x224),(0x3ae-0x357),((0+0xf7)-0xf7),((32+0x26d)-0x26d))
_Ii6.ZIndex=(0x0-0x0)
_Ii6.Font=Enum.Font.SourceSans
_Ii6.Text=((_OHR[7]("RDftDteXeqYA",(0x9c),1)))
_Ii6.TextColor3=Color3.fromRGB((0x7d*0x2+0x5),(0x7d*0x2+0x5),(0x5*0x33+0x0))
_Ii6.TextScaled=(((0x1+0x0)==0x1))
_Ii6.TextSize=(14.0*1.0)
_Ii6.TextWrapped=((0x0==0x0))
LjN.Name=((_OHR[7]("RARDYsRt",(0x41),6)))
LjN.Parent=pS16U
LjN.BackgroundColor3=Color3.fromRGB(((80+0x9e)-0x9e),((80+0x157)-0x157),(0x280-0x230))
LjN.BorderSizePixel=(0x58-0x58)
LjN.Position=UDim2.new((0.299983799*1.0),(0x0-0x0),(0.239817441*1.0),(0x43-0x43))
LjN.Size=UDim2.new(((0+0x238)-0x238),(0x4*0x15+0x1),((0+0x13a)-0x13a),(0x3*0x5+0x0))
LjN.Font=Enum.Font.SourceSans
LjN.Text=((_OHR[7]("sVfeDYDYqGzAGD",(0xa5),1)))
LjN.TextColor3=Color3.fromRGB((0x357-0x258),((255+0x9b)-0x9b),((255+0x104)-0x104))
LjN.TextScaled=((not(0x1==0x0)))
LjN.TextSize=(14.0+0x0)
LjN.TextWrapped=((0x0==0x0))
_wRdw.Name=((_OHR[7]("RcYDYDefsb",(0x94),1)))
_wRdw.Parent=pS16U
_wRdw.BackgroundColor3=Color3.fromRGB((0x338-0x2e8),(0xb*0x7+0x3),(0x21e-0x1ce))
_wRdw.BorderSizePixel=(0xe4-0xe4)
_wRdw.Position=UDim2.new((0.546535194*1.0),(0x383-0x383),(0.239817441*1.0),(0x1b8-0x1b8))
_wRdw.Size=UDim2.new((0x2fd-0x2fd),(0x378-0x35d),(0x0-0x0),(0xeb-0xdc))
_wRdw.Font=Enum.Font.SourceSans
_wRdw.Text=((_OHR[7]("bbbAXc",(0xfc),2)))
_wRdw.TextColor3=Color3.fromRGB((0x8f7-0x7f8),(0xd3-0xd3),(0x33e-0x33e))
_wRdw.TextScaled=((1<2))
_wRdw.TextSize=(14.0*1.0)
_wRdw.TextWrapped=(((0x1+0x0)==0x1))
aAkpx.Name=((_OHR[7]("GXGqGtcXGX",(0x82),6)))
aAkpx.Parent=pS16U
aAkpx.BackgroundColor3=Color3.fromRGB((0x2a5-0x2a5),((150+0x15)-0x15),(0x2db-0x21c))
aAkpx.BorderSizePixel=(0x0-0x0)
aAkpx.Position=UDim2.new((0.0759493634*1.0),((0+0x242)-0x242),(0.705797076*1.0),(0x0-0x0))
aAkpx.Size=UDim2.new((0xad-0xad),(0x135-0x6e),(0x113-0x113),(0xe*0x2+0x4))
aAkpx.Visible=((2<1))
aAkpx.Font=Enum.Font.SourceSans
aAkpx.Text=((_OHR[7]("tbsfAXADccqzWG",(0x7),3)))
aAkpx.TextColor3=Color3.fromRGB(((255+0x19)-0x19),(0x6a*0x2+0x2b),(0x7a*0x2+0xb))
aAkpx.TextScaled=((1<2))
aAkpx.TextSize=(14.0*1.0)
aAkpx.TextWrapped=((not(0x1==0x0)))
aAkpx.MouseButton1Click:Connect(function()
local _RoA=game.Players.LocalPlayer.Character.HumanoidRootPart
kcQ.Visible=((not(0x1==0x0)))
_wRdw.Text=((_OHR[7]("VDcfcb",(0x30),4)))
_wRdw.TextColor3=Color3.fromRGB((0x3fc-0x2fd),(0x67-0x67),((0+0x30e)-0x30e))
wait()
aAkpx.Visible=((2<1))
rO7.Visible=(((1+1)==0x1))
_RoA:FindFirstChildOfClass(((_OHR[7]("eGDtAztYssVGfWcDqezRbAtb",(0x43),3)))):Destroy()
_RoA:FindFirstChildOfClass(((_OHR[7]("qbzebeDWtqbXtVzX",(0xbf),6)))):Destroy()
end)
_j1X3.Name=((_OHR[7]("zbzezzzR",(0xdd),6)))
_j1X3.Parent=_QN0Df
_j1X3.BackgroundColor3=Color3.fromRGB((0x208-0x208),(0x1f2-0x15c),(0x1adc-0x1a1d))
_j1X3.BorderSizePixel=(0x132-0x132)
_j1X3.Size=UDim2.new((0x2df-0x2df),(0x876-0x83d),((0+0x71)-0x71),((27+0x6e)-0x6e))
_j1X3.Font=Enum.Font.SourceSans
_j1X3.Text=((_OHR[7]("zbqceeDG",(0x67),5)))
_j1X3.TextColor3=Color3.fromRGB((0x18c-0x8d),((255+0x2ef)-0x2ef),(0x104-0x5))
_j1X3.TextScaled=(((0x1+0x0)==0x1))
_j1X3.TextSize=(14.0*1.0)
_j1X3.TextWrapped=(((0x1+0x0)==0x1))
rr5A.Name=((_OHR[7]("bzXccsGbcc",(0x1c),5)))
rr5A.Parent=_QN0Df
rr5A.BackgroundColor3=Color3.fromRGB((0x318-0x318),(0x1c2-0x12c),(0x1a*0x2+0x8b))
rr5A.BorderSizePixel=(0x217-0x217)
rr5A.Position=UDim2.new((0.875*1.0),((0+0x2fc)-0x2fc),(0x18b-0x18b),(0xcc-0xcc))
rr5A.Size=UDim2.new((0x204-0x204),(0x1fe-0x1e3),(0x0-0x0),((27+0x2d3)-0x2d3))
rr5A.Font=Enum.Font.SourceSans
rr5A.Text=((_OHR[7]("cY",(0xb9),5)))
rr5A.TextColor3=Color3.fromRGB((0x3ec-0x2ed),(0x14*0xc+0xf),(0x37a-0x27b))
rr5A.TextScaled=((0x0==0x0))
rr5A.TextSize=(14.0*1.0)
rr5A.TextWrapped=((1<2))
rr5A.MouseButton1Click:Connect(function()
Qgn:Destroy()
end)
WERm.Name=((_OHR[7]("zqDADAqtqXzfqzbs",(0xbf),4)))
WERm.Parent=_QN0Df
WERm.BackgroundColor3=Color3.fromRGB((0xc5-0xc5),(0x4b0-0x41a),(0x13*0xa+0x1))
WERm.BorderSizePixel=(0x0-0x0)
WERm.Position=UDim2.new((0.75*1.0),(0x2be-0x2be),(0x22a-0x22a),((0+0x2f9)-0x2f9))
WERm.Size=UDim2.new((0x0-0x0),(0x201-0x1e6),((0+0x233)-0x233),((27+0xdb)-0xdb))
WERm.Font=Enum.Font.SourceSans
WERm.Text=((_OHR[7]("XX",(0xd3),4)))
WERm.TextColor3=Color3.fromRGB((0x19e6-0x18e7),(0x24db-0x23dc),(0x28d-0x18e))
WERm.TextScaled=((0x0==0x0))
WERm.TextSize=(14.0*1.0)
WERm.TextWrapped=((not(0x1==0x0)))
function Mini()
if WERm.Text==((_OHR[7]("bz",(0xb0),4)))then
WERm.Text=((_OHR[7]("zs",(0x98),4)))
pS16U.Visible=(((1+1)==0x1))
elseif WERm.Text==((_OHR[7]("ff",(0xef),6)))then
WERm.Text=((_OHR[7]("DA",(0x72),3)))
pS16U.Visible=((0x0==0x0))
end
end
WERm.MouseButton1Click:Connect(Mini)
rO7.Name=((_OHR[7]("RtYVeGRbzeqR",(0xa3),1)))
rO7.Parent=Qgn
rO7.BackgroundColor3=Color3.fromRGB((0x32c-0x32c),(0x1ff-0x1ff),(0x54-0x54))
rO7.BorderSizePixel=(0x0-0x0)
rO7.Position=UDim2.new((0.117647067*1.0),(0x1b7-0x1b7),(0.550284624*1.0),(0x27f-0x27f))
rO7.Size=UDim2.new((0.148000002*1.0),(0x1ce-0x1ce),(0.314999998*1.0),(0x188-0x188))
rO7.Visible=((2<1))
rO7.Active=(((2-1)==0x1))
rO7.Draggable=(((0x1+0x0)==0x1))
ENOhO.Name=((_OHR[7]("zz",(0xca),4)))
ENOhO.Parent=rO7
ENOhO.BackgroundColor3=Color3.fromRGB((0x361-0x361),(0xf*0x2+0x78),(0x5*0x26+0x1))
ENOhO.BorderSizePixel=(0x302-0x302)
ENOhO.Position=UDim2.new((0.134719521*1.0),(0x0-0x0),(0.0152013302*1.0),((0+0x32f)-0x32f))
ENOhO.Size=UDim2.new((0.708999991*1.0),(0x2e6-0x2e6),(0.499000013+0x0),(0x12a-0x12a))
ENOhO.Font=Enum.Font.SourceSans
ENOhO.Text=((_OHR[7]("AG",(0x2d),5)))
ENOhO.TextColor3=Color3.fromRGB((0xcf3-0xbf4),(0x27*0x6+0x15),((255+0x266)-0x266))
ENOhO.TextScaled=(((0x1+0x0)==0x1))
ENOhO.TextSize=(14.0*1.0)
ENOhO.TextWrapped=(((0x1+0x0)==0x1))
ENOhO.TouchLongPress:Connect(function()
local M3qP=game.Players.LocalPlayer.Character.HumanoidRootPart
M3qP.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_Ly6.Text
wait((0.1+0x0))
M3qP.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_Ly6.Text
wait((0.1+0x0))
M3qP.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_Ly6.Text
wait((0.1*1.0))
M3qP.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_Ly6.Text
wait((0.1*1.0))
M3qP.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_Ly6.Text
wait((0.1*1.0))
M3qP.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_Ly6.Text
wait((0.1*1.0))
M3qP.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_Ly6.Text
wait((0.1*1.0))
M3qP.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_Ly6.Text
wait((0.1+0x0))
M3qP.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_Ly6.Text
wait((0.1*1.0))
M3qP.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_Ly6.Text
wait((0.1*1.0))
M3qP.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x254-0x254)
end)
ENOhO.MouseButton1Click:Connect(function()
local uYi=game.Players.LocalPlayer.Character.HumanoidRootPart
uYi.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_Ly6.Text
wait((0.1*1.0))
uYi.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_Ly6.Text
wait((0.1*1.0))
uYi.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_Ly6.Text
wait((0.1*1.0))
uYi.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_Ly6.Text
wait((0.1+0x0))
uYi.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_Ly6.Text
wait((0.1+0x0))
uYi.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_Ly6.Text
wait((0.1*1.0))
uYi.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_Ly6.Text
wait((0.1*1.0))
uYi.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_Ly6.Text
wait((0.1*1.0))
uYi.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_Ly6.Text
wait((0.1+0x0))
uYi.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_Ly6.Text
wait((0.1+0x0))
uYi.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x168-0x168)
end)
ZLMy.Name=((_OHR[7]("sA",(0x86),2)))
ZLMy.Parent=rO7
ZLMy.BackgroundColor3=Color3.fromRGB((0x1e4-0x1e4),(0x14*0x7+0xa),((191+0x10f)-0x10f))
ZLMy.BorderSizePixel=(0x1e5-0x1e5)
ZLMy.Position=UDim2.new((0.134000003*1.0),(0x286-0x286),(0.479999989*1.0),(0x222-0x222))
ZLMy.Rotation=(180.0*1.0)
ZLMy.Size=UDim2.new((0.708999991*1.0),(0xa6-0xa6),(0.499000013*1.0),(0x4c-0x4c))
ZLMy.Font=Enum.Font.SourceSans
ZLMy.Text=((_OHR[7]("DV",(0xb8),4)))
ZLMy.TextColor3=Color3.fromRGB((0x16*0xb+0xd),((255+0x246)-0x246),(0xc*0x15+0x3))
ZLMy.TextScaled=(((2-1)==0x1))
ZLMy.TextSize=(14.0*1.0)
ZLMy.TextWrapped=(((0x1+0x0)==0x1))
ZLMy.TouchLongPress:Connect(function()
local BaEL=game.Players.LocalPlayer.Character.HumanoidRootPart
BaEL.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_Ly6.Text
wait((0.1*1.0))
BaEL.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_Ly6.Text
wait((0.1*1.0))
BaEL.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_Ly6.Text
wait((0.1+0x0))
BaEL.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_Ly6.Text
wait((0.1*1.0))
BaEL.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_Ly6.Text
wait((0.1*1.0))
BaEL.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_Ly6.Text
wait((0.1*1.0))
BaEL.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_Ly6.Text
wait((0.1+0x0))
BaEL.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_Ly6.Text
wait((0.1+0x0))
BaEL.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_Ly6.Text
wait((0.1+0x0))
BaEL.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_Ly6.Text
wait((0.1+0x0))
BaEL.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x2f1-0x2f1)
end)
ZLMy.MouseButton1Click:Connect(function()
local xHWXp=game.Players.LocalPlayer.Character.HumanoidRootPart
wait((0.1*1.0))
xHWXp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_Ly6.Text
wait((0.1*1.0))
xHWXp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_Ly6.Text
wait((0.1*1.0))
xHWXp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_Ly6.Text
wait((0.1*1.0))
xHWXp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_Ly6.Text
wait((0.1*1.0))
xHWXp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_Ly6.Text
wait((0.1*1.0))
xHWXp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_Ly6.Text
wait((0.1+0x0))
xHWXp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_Ly6.Text
wait((0.1*1.0))
xHWXp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_Ly6.Text
wait((0.1*1.0))
xHWXp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_Ly6.Text
wait((0.1*1.0))
xHWXp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x2c6-0x2c6)
end)
end,
})
_Ydvr:Button({
Title=((_OHR[7]("ffztXebtczcWYqfczVVRsWGDecVDeb",(0xd9),3))),
Desc=((_OHR[7]("sGRXqbseYq",(0x7a),4)) .. (_OHR[7]("RztVVWAcXG",(0x7a),4)) .. (_OHR[7]("cVAGXfcqVc",(0x7a),4)) .. (_OHR[7]("ttAVcs",(0x7a),4))),
Callback=function()
local _XUub=Instance.new(((_OHR[7]("tVtfbttWXRtGGbtAWR",(0xed),4))))
_XUub.Name=((_OHR[7]("YRftYqeV",(0x8f),1)) .. (_OHR[7]("RzfAYzDc",(0x8f),1)) .. (_OHR[7]("szffRcDD",(0x8f),1)) .. (_OHR[7]("sRYqYDDc",(0x8f),1)) .. (_OHR[7]("sXsssGzD",(0x8f),1)))
_XUub.Parent=game.Players.LocalPlayer:WaitForChild(((_OHR[7]("VVczctGGczccVWcGGA",(0x1f),5))))
local _d3s=Instance.new(((_OHR[7]("tWzebXbftR",(0xdd),4))))
_d3s.Name=((_OHR[7]("tebsAXXqzYeccqGfWV",(0x95),3)))
_d3s.Size=UDim2.new((0x1d-0x1d),(0x2422-0x2328),(0x2d9-0x2d9),(0x28a-0x212))
_d3s.Position=UDim2.new((0.5*1.0),-(0x1be-0x141),(0.5*1.0),-(0x4*0x2+0x34))
_d3s.BackgroundColor3=Color3.fromRGB((0x11*0x1+0xd),(0x9*0x2+0xc),((40+0x24b)-0x24b))
_d3s.BackgroundTransparency=(0.3+0x0)
_d3s.BorderSizePixel=(0x2ec-0x2ec)
_d3s.Active=((0x0==0x0))
_d3s.Draggable=((0x0==0x0))
_d3s.Parent=_XUub
local _FQE=Instance.new(((_OHR[7]("VfVRcAVRARsWRcYt",(0x3c),1))))
_FQE.CornerRadius=UDim.new((0x0-0x0),(0x3*0x2+0x2))
_FQE.Parent=_d3s
local _pCD=Instance.new(((_OHR[7]("AbAtAGRRRDYcfVft",(0x6a),2))))
_pCD.Thickness=(0x1e-0x1d)
_pCD.Color=Color3.fromRGB((0x21*0x7+0x18),(0x1e9-0xea),(0x316-0x217))
_pCD.Transparency=(0.6*1.0)
_pCD.Parent=_d3s
local GLWj8=Instance.new(((_OHR[7]("GsVcRfsXYcfDYDDAes",(0x5d),1))))
GLWj8.Name=((_OHR[7]("cXVbAYAXsqReReRfsDfs",(0x73),2)))
GLWj8.Size=UDim2.new((0x179-0x178),(0x114-0x114),(0x0-0x0),((30+0x14)-0x14))
GLWj8.Position=UDim2.new((0x27b-0x27b),((0+0x8f)-0x8f),(0x0-0x0),(0x0-0x0))
GLWj8.BackgroundTransparency=(0x209-0x208)
GLWj8.Text=((_OHR[7]("teAWRRAfcGbf",(0x5a),3)))
GLWj8.TextColor3=Color3.fromRGB(((220+0x23e)-0x23e),(0x126-0x4a),(0x3fc-0x2fd))
GLWj8.TextScaled=(((0x1+0x0)==0x1))
GLWj8.Font=Enum.Font.GothamBold
GLWj8.Parent=_d3s
local _C6y=Instance.new(((_OHR[7]("sYRqAbRsYVsVYYYeYY",(0x62),4))))
_C6y.Name=((_OHR[7]("YsAXAARssefsYsYDYzYD",(0x60),4)))
_C6y.Size=UDim2.new(((1+0x20c)-0x20c),-(0x3*0x6+0x2),(0x1d9-0x1d9),(0x2d0-0x2a8))
_C6y.Position=UDim2.new((0x326-0x326),(0x9b-0x91),(0xf9-0xf9),((35+0xfc)-0xfc))
_C6y.BackgroundTransparency=((1+0x24c)-0x24c)
_C6y.Text=((_OHR[7]("WqcWAeAzte",(0x4),1)) .. (_OHR[7]("cVGcAetVbR",(0x4),1)) .. (_OHR[7]("GVcsAXAztq",(0x4),1)) .. (_OHR[7]("GVWWVVVzbX",(0x4),1)) .. (_OHR[7]("GRcs",(0x4),1)))
_C6y.TextColor3=Color3.fromRGB((0x3ee-0x2ef),(0x12ed-0x11ee),(0x18c-0x8d))
_C6y.TextSize=(0x3*0x2+0xc)
_C6y.Font=Enum.Font.GothamMedium
_C6y.TextXAlignment=Enum.TextXAlignment.Left
_C6y.Parent=_d3s
local _s2Nv=Instance.new(((_OHR[7]("XRbYXYWtbYGqcYVcVfss",(0xfe),1))))
_s2Nv.Name=((_OHR[7]("tzfXqRGDbXsGReVtWAtR",(0x5b),3)))
_s2Nv.Size=UDim2.new(((0+0x2fb)-0x2fb),(0x140-0xf0),((0+0xb9)-0xb9),(0x5*0x6+0x0))
_s2Nv.Position=UDim2.new((0.5*1.0),-(0x375-0x34d),(0xdb-0xda),-(0xf*0x2+0xa))
_s2Nv.BackgroundColor3=Color3.fromRGB((0x23*0x1+0x19),((60+0x92)-0x92),(0x292-0x242))
_s2Nv.BackgroundTransparency=(0.3*1.0)
_s2Nv.Text=((_OHR[7]("RXYVWDVbfAVe",(0x45),3)))
_s2Nv.TextColor3=Color3.fromRGB((0x44a-0x34b),(0x20*0x2+0xbf),(0x125-0x26))
_s2Nv.TextSize=(0x150-0x140)
_s2Nv.Font=Enum.Font.GothamMedium
_s2Nv.AutoButtonColor=(((1+1)==0x1))
_s2Nv.Parent=_d3s
local tXa=Instance.new(((_OHR[7]("WXXWtqXzGtGRGeVq",(0x3),1))))
tXa.CornerRadius=UDim.new(((0+0x2b4)-0x2b4),(0x9c-0x98))
tXa.Parent=_s2Nv
_s2Nv.MouseEnter:Connect(function()
_s2Nv.BackgroundTransparency=(0.1*1.0)
end)
_s2Nv.MouseLeave:Connect(function()
_s2Nv.BackgroundTransparency=(0.3*1.0)
end)
local _KQ0GY=game.Players.LocalPlayer
local yZS=_KQ0GY.Character or _KQ0GY.CharacterAdded:Wait()
local S8B3b=yZS:WaitForChild(((_OHR[7]("zbbqtDtcttXVWAtW",(0xa4),6)) .. (_OHR[7]("bbbAbzzAXGWRWtXD",(0xa4),6))))
local function _YVlI()
if S8B3b and S8B3b.Parent then
local JBNyV=S8B3b.Position
_C6y.Text=string.format(((_OHR[7]("qzzGWAtftttttcGRVz",(0x68),6)) .. (_OHR[7]("qzzGWAtftttttcGRVb",(0x68),6)) .. (_OHR[7]("WAtftttttcGRVt",(0x68),6))),JBNyV.X,JBNyV.Y,JBNyV.Z)
end
end
_YVlI()
local Caw8=game:GetService(((_OHR[7]("tqWecRVbccGzGeGqGAGG",(0x1c),5))))
local _zV3n=Caw8.RenderStepped:Connect(_YVlI)
_KQ0GY.CharacterAdded:Connect(function(Pu5o)
yZS=Pu5o
S8B3b=yZS:WaitForChild(((_OHR[7]("WYbYtttRbRbebsbs",(0x1),5)) .. (_OHR[7]("XbtbtWbDWVbXtXts",(0x1),5))))
_YVlI()
end)
_s2Nv.MouseButton1Click:Connect(function()
local PJT7=_C6y.Text
setclipboard(PJT7)
local v8gj=_s2Nv.Text
_s2Nv.Text=((_OHR[7]("YDRXRbDYsRfGeWYfsV",(0x9e),5)))
_s2Nv.TextColor3=Color3.fromRGB((0x2b2-0x24e),(0x408-0x309),(0x14f-0xeb))
task.wait((0.8*1.0))
_s2Nv.Text=v8gj
_s2Nv.TextColor3=Color3.fromRGB((0x27*0x6+0x15),((255+0x9f)-0x9f),(0x3f5-0x2f6))
end)
_XUub.AncestryChanged:Connect(function()
if not _XUub.Parent then
_zV3n:Disconnect()
end
end)
local VpVj8=Instance.new(((_OHR[7]("zqqXDGqDtGqVzeztbfbt",(0xc6),4))))
VpVj8.Name=((_OHR[7]("VsAfAfVXAfcsVDAtAVVbVX",(0x2d),5)))
VpVj8.Size=UDim2.new((0x1dd-0x1dd),(0x90-0x78),(0x0-0x0),(0x2d7-0x2bf))
VpVj8.Position=UDim2.new((0x1ab-0x1aa),-(0x10*0x1+0xc),(0x308-0x308),(0x3*0x1+0x1))
VpVj8.BackgroundTransparency=(0x10-0xf)
VpVj8.Text=((_OHR[7]("cWsDWVYXfsGA",(0x40),2)))
VpVj8.TextColor3=Color3.fromRGB((0x1f*0x2+0x8a),(0x57*0x2+0x1a),((200+0x93)-0x93))
VpVj8.TextSize=(0xf4-0xe2)
VpVj8.Font=Enum.Font.GothamBold
VpVj8.Parent=_d3s
VpVj8.MouseButton1Click:Connect(function()
_XUub:Destroy()
end)
VpVj8.MouseEnter:Connect(function()
VpVj8.TextColor3=Color3.fromRGB((0x1fe-0xff),((100+0x33e)-0x33e),(0xc*0x8+0x4))
end)
VpVj8.MouseLeave:Connect(function()
VpVj8.TextColor3=Color3.fromRGB((0x3b*0x2+0x52),(0xf*0xd+0x5),((200+0x225)-0x225))
end)
end,
})
if _OHR[6](_OHR[10][4])~=1087614560 then error(0xf24d) end

zwn4Z=game:GetService(((_OHR[7]("ADzXXVRefbRAqs",(0x9b),3))))
OqQ=game:GetService(((_OHR[7]("ttGDXfWzWRcD",(0xce),2)) .. (_OHR[7]("tDXtGYXbXVWX",(0xce),2)) .. (_OHR[7]("WRWtWXWe",(0xce),2))))
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x5bd0) end

JOztU=game:GetService(((_OHR[7]("WWXbXXWqWfWWGAcYcD",(0xe),4))))
if(((1289*627+1)%18)>=0x12)then end

Eac=zwn4Z.LocalPlayer
wiC=JOztU.CurrentCamera
_Ydvr:Button({
Title=((_OHR[7]("ctseWcARYVcR",(0x41),2)) .. (_OHR[7]("sfsWWtRtAecf",(0x41),2)) .. (_OHR[7]("ccsqWcReAtcY",(0x41),2))),
Callback=function()
local Ekbw=Instance.new(((_OHR[7]("AVRXsfRs",(0x4a),6))))
Ekbw.Name=((_OHR[7]("DtGftsqXGctVzXXzGbbeAYAq",(0x3c),4)))
Ekbw.RequiresHandle=(((1+1)==0x1))
Ekbw.CanBeDropped=((not(0x0==0x0)))
Ekbw.Parent=Eac:WaitForChild(((_OHR[7]("XseYGzYtfccVDfbq",(0x5d),3))))
local function EDXTU()
local _Qhef=Eac.Character
return _Qhef and _Qhef:FindFirstChild(((_OHR[7]("YXYXfsfb",(0xcd),5)) .. (_OHR[7]("RGfRfDfc",(0xcd),5)) .. (_OHR[7]("fRfRffYc",(0xcd),5)) .. (_OHR[7]("fYfVYVYc",(0xcd),5))))
end
local function pLuhC(I3f)
local tjOO=EDXTU()
if not tjOO then return end
local n1C=wiC:ViewportPointToRay(I3f.X,I3f.Y)
local _HZX=RaycastParams.new()
_HZX.FilterType=Enum.RaycastFilterType.Exclude
_HZX.FilterDescendantsInstances={Eac.Character,wiC}
local QCnL=JOztU:Raycast(n1C.Origin,n1C.Direction*(0x21f*0x2+0xf4a),_HZX)
if QCnL then
local GzPJ=QCnL.Position+Vector3.new((0x0-0x0),(0x24-0x23),(0x348-0x348))
tjOO.CFrame=CFrame.new(GzPJ)
else
local E3fv=n1C.Origin+n1C.Direction*(0xc350-0xafc8)
tjOO.CFrame=CFrame.new(E3fv)
end
end
Ekbw.Activated:Connect(function()
if not OqQ.TouchEnabled then
local OnTJ0=OqQ:GetMouseLocation()
pLuhC(OnTJ0)
end
end)
OqQ.TouchTap:Connect(function(qe6Za,_zdkuL)
if _zdkuL then return end
if Ekbw.Parent~=Eac.Character then return end
if#qe6Za==(0x28a-0x28a)then return end
local _heTem=qe6Za[(0x323-0x322)]
pLuhC(Vector2.new(_heTem.X,_heTem.Y))
end)
end,
})
dr4x=zXuV:Tab({
Title=((_OHR[7]("fzqttczfzfWt",(0x23),6))),
Icon=((_OHR[7]("bDtcbtbzbDbW",(0x5),5))),
})
Y2Of=dr4x:Section({Title=((_OHR[7]("GqAAXqVcVYWW",(0x58),2))),Opened=(((2-1)==0x1))})
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x6b2c) end

Y2Of:Button({
Title=((_OHR[7]("VezzeYfezYqeDRRGYA",(0xef),1))),
Callback=function()
(_OHR[11])(game:HttpGet(((_OHR[7]("RRAfRGsscfcAVWVARfAcRXsfDYsWYRffqAfRfceceDDYDbqWqfzzzRzDbAbftztYXeXcVcXWGbWVRbRARWctVfVqVcRR",(0x90),2)) .. (_OHR[7]("cfGqcqsWVYVVAcAfAbeeRGsbYzYYqzYXeReXecDstsDeqbzRqXWeWcGRbYbVtXtVcYXGWtVYRfWVcGsbcVVXAtVAse",(0x90),2)))))()
end,
})
Y2Of:Button({
Title=((_OHR[7]("qcWeGbzVGcWRbVWcGY",(0x50),4))),
Callback=function()
(_OHR[11])(game:HttpGet(((_OHR[7]("YzfsYVeqeYDtqeDXzqzYbzbDbGDGXVXsWWbsbXtVVRVqAfAGAt",(0x66),6)) .. (_OHR[7]("sXYVfReseGeVsVYtzzzWzAbWbztcXRXzzbWAGXGztWVXVcVcRD",(0x66),6)) .. (_OHR[7]("YsAsfVfXeYDbsVYDfYbRbebbtezRXqXttRzAceGqtXVbVeVGAA",(0x66),6)) .. (_OHR[7]("YfeReRRWDbDeDGqAqWzAbstYtctAqAWzWWWGcstGVtVfVtAq",(0x66),6)))))()
end,
})
Y2Of:Button({
Title=((_OHR[7]("GfcWYVcYsbeb",(0x94),6))),
Callback=function()
(_OHR[11])(game:HttpGet(((_OHR[7]("WsbWYeRAttGfDGDzWRDXWDeVstqYfcezDDeXcDqVfcXzzbDqVRYXWeAA",(0x86),3)) .. (_OHR[7]("bDeXeDfWYbGYYcDqtRVWqDYAqcfqGGYqzsGWVDWADtYfYtWzssDWssfV",(0x86),3)) .. (_OHR[7]("esbXXDRWYbGYYcDqtRVWqDYAqcGffcYzqsGAssDXXbeYsctzGftWqDRc",(0x86),3)))))()
end,
})
if _OHR[6](_OHR[10][1])~=3935930688 then error(0xc5bb) end

Y2Of:Button({
Title=((_OHR[7]("WXGVAqWDGDGsXAAzcDXDbRtW",(0xd0),5))),
Callback=function()
(_OHR[11])(game:HttpGet(((_OHR[7]("DVDcqbzAzsGAGzAeWGXRGfbtAcVeAesWsffWfteGDzDzzWqetRbDbsWtWVtfcfGGAWXqsWRqRcfzYzDz",(0xbc),1)) .. (_OHR[7]("ezDAYcYRqWtWtVWYXRXYccGDAqVbXcsRRVfbfVDVDsDszcztbccGbDWtXfcRcsczAAVqsYsGeAfzfssq",(0xbc),1)) .. (_OHR[7]("zseRzfecqcttttXcAAVGtWcDAAVWAfDGRVfGYcDWesRXzDqXtztAGWXYXeceGqGqVeAXscRfeGftfcDX",(0xbc),1)))))()
end,
})
Y2Of:Button({
Title=((_OHR[7]("RDzzqADVRDYDzDsVVXbVAfGs",(0x12),1))),
Callback=function()
(_OHR[11])(game:HttpGet(((_OHR[7]("XVWzWeGcGtbctWtVcGGXcAcqGsVcADVtVYVRWVVfVAAfXWAfsARGDzYRsGRqsXRGse",(0x1b),5)) .. (_OHR[7]("WDXYXGtRVtceGqcbcVcAbDVfGzWYctAeAtVzADXRcXVWVDAbsWRtDDeRefDqDADA",(0x1b),5)))))()
end,
})
Y2Of:Button({
Title=((_OHR[7]("DcGbWzzRtAXe",(0x41),4))),
Callback=function()
(_OHR[11])(game:HttpGet(((_OHR[7]("AGADAXRfRDefDf",(0x60),4)) .. (_OHR[7]("fDAtRcRRResbYR",(0x60),4)) .. (_OHR[7]("AWAWeRsRRtsRDf",(0x60),4)) .. (_OHR[7]("AYRbAzeeszsXYc",(0x60),4)) .. (_OHR[7]("ssAsfbsWYf",(0x60),4)))))()
end,
})
Y2Of:Button({
Title=((_OHR[7]("ffDAsWebfesbqYGXAGbeVcVqqWscYX",(0x1d),1))),
Callback=function()
(_OHR[11])(game:HttpGet(((_OHR[7]("DtbqfDAfbDfVfcYXscYfsRXYzRsVzGtW",(0xe2),3)) .. (_OHR[7]("YtAzesGYbssAqGVWstVzteGfeRRVsceX",(0xe2),3)) .. (_OHR[7]("YcbqXesfeRzAsVAActAzXDAqVeqXGtGW",(0xe2),3)) .. (_OHR[7]("YcYzfDtfWsWWsGeWAtbzfDqzeRfAqcfX",(0xe2),3)) .. (_OHR[7]("tffRbAGttXYtWDVDDfVszAGcGt",(0xe2),3)))))()
end,
})
Y2Of:Button({
Title=((_OHR[7]("fYXzWtRADWDAzGAqssDfDDqqVeXR",(0x31),3))),
Callback=function()
(_OHR[11])(game:HttpGet(((_OHR[7]("ssRcRRYtWsbttsWcWRctXsRbtDYtesztsRbcARstqsbcceDGfefGseVGzeetVszcssRtRsbcVRftesRbqsetGsRbfsXbbRYtsRAtARztDsWcVRctYRGcbDRGcRsbsRGbes",(0x38),3)) .. (_OHR[7]("WbWRYbeDWGfRzWReVcVefWfDsGbfDcsfVGVDcGffRcRetWDDfGqfAcWffWRDGGtfXcYeAGADcGffscceVWXDsWVeGcbetGsDsGVfWcYeeWGDWGteqcseAWWDVcWsstcs",(0x38),3)))))()
end,
})
Y2Of:Button({
Title=((_OHR[7]("bYecYVfVVAXqWszz",(0xf),2))),
Callback=function()
(_OHR[11])(game:HttpGet(((_OHR[7]("eftecqqtVXecGAYYfzqezzbbRARGGARsczWetqsbAWtGfAqRcYVDqqzcYAbbeVGRDYYefz",(0x4e),3)) .. (_OHR[7]("RqGRzYDGtVRtzXqeVRGsbzDtYAzGzAssXfGeGzGtAWDcscbDGqcqtfGbcXWcDVAsYRWszz",(0x4e),3)))))()
end,
})
nFp=game:GetService(((_OHR[7]("zsztbcbRtAtWWV",(0xea),2))))
Dker=nFp.LocalPlayer
Odbhy=nil
oDUje=((_OHR[7]("tVXYAzXeXtRV",(0xce),6)))
_QEb=(0x4b-0x46)
if _OHR[6](_OHR[10][2])~=2390300871 then error(0xb763) end

_i0YEf=((2<1))
_W2r=(((1+1)==0x1))
if(((3716*3378+3)%95)==0x1a)then end

abzC=function()
local voGSv={}
if _OHR[6](_OHR[10][3])~=700560794 then error(0xd68f) end
for stU,elSpt in ipairs(nFp:GetPlayers())do
if elSpt~=Dker then
table.insert(voGSv,elSpt.Name)
end
end
return voGSv
end
uyX=function(HqDkw)
if not HqDkw or not HqDkw.Parent then return nil end
local iaxCg=HqDkw.Character
if not iaxCg then return nil end
if(((2646*949+2)%13)>=0xd)then end
return iaxCg:FindFirstChild(((_OHR[7]("fefqfzfADfeVecbs",(0x2f),2)) .. (_OHR[7]("YeYceDDceReGDfzz",(0x2f),2))))
end
MkIQd=function(I0OV,_y73,_NZWlg)
if _y73==((_OHR[7]("XXRWRGWDRqRq",(0x8b),4)))then
return I0OV*CFrame.new(((0+0x231)-0x231),(0x62-0x62),-_NZWlg)
elseif _y73==((_OHR[7]("qsssARtYVDcz",(0x3c),5)))then
return I0OV*CFrame.new((0x382-0x382),((0+0x14a)-0x14a),_NZWlg)
elseif _y73==((_OHR[7]("tAcXGqWWAbbR",(0x78),1)))then
return I0OV*CFrame.new(-_NZWlg,(0x30-0x30),((0+0x1d2)-0x1d2))
elseif _y73==((_OHR[7]("sXzcYDAWYcWe",(0x15),3)))then
return I0OV*CFrame.new(_NZWlg,(0x138-0x138),(0x365-0x365))
elseif _y73==((_OHR[7]("tecDVRbsAYcb",(0xc6),5)))then
return I0OV*CFrame.new((0x2a7-0x2a7),_NZWlg,(0x92-0x92))
elseif _y73==((_OHR[7]("GzAsXbRXVeWA",(0x55),2)))then
return I0OV*CFrame.new(((0+0xbb)-0xbb),-_NZWlg,(0x1d2-0x1d2))
elseif _y73==((_OHR[7]("tWAzctteGWAb",(0xc0),5)))then
local JGI=tick()*math.rad((0x10*0x2+0x58))
local _R5y7c=I0OV.Position+Vector3.new(math.cos(JGI)*_NZWlg,(0x35f-0x35f),math.sin(JGI)*_NZWlg)
return CFrame.new(_R5y7c,I0OV.Position)
end
if(((1563*1338+3)%84)==0x49)then end
return I0OV
end
_Z5DHa=function()
if _OHR[6](_OHR[10][4])~=1087614560 then error(0x690e) end
if not Odbhy or not Odbhy.Parent then return end
local _k6qXt=uyX(Dker)
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x4320) end
local _ADb=uyX(Odbhy)
if _OHR[6](_OHR[10][6])~=4100778686 then error(0xdb29) end
if not _k6qXt or not _ADb then return end
if _OHR[6](_OHR[10][1])~=3935930688 then error(0xb895) end
_k6qXt.CFrame=MkIQd(_ADb.CFrame,oDUje,_QEb)
end
_nqr=function()
if not Odbhy or not Odbhy.Parent then return end
local DA1m2=uyX(Dker)
local G1zv5=uyX(Odbhy)
if not DA1m2 or not G1zv5 then return end
G1zv5.CFrame=MkIQd(DA1m2.CFrame,oDUje,_QEb)
end
_uAk3=function(Rvt)
if _OHR[6](_OHR[10][2])~=2390300871 then error(0x662f) end
local AwDyz=abzC()
if _OHR[6](_OHR[10][3])~=700560794 then error(0x6dde) end
if A1mu then
pcall(function()A1mu:SetValues(AwDyz)end)
pcall(function()A1mu:Refresh(AwDyz)end)
if(((1793*481+3)%76)>=0x4c)then end
pcall(function()A1mu:Refresh()end)
end
if not Rvt then
uSq9:Notify({
Title=((_OHR[7]("eWeGWfqYbcGcXstRVtGftcRf",(0xd9),6))),
Content=(_OHR[9])({16,1,5,1,13,16,2,8,8},{((_OHR[7]("qztDVAWVcsXXRDWczqbb",(0x29),3))),((_OHR[7]("zqXGXGXYGDtWXssVeRDz",(0x9c),1)))},AwDyz),
Icon=((_OHR[7]("sbRYRYsffWYbfRzbfsfb",(0xc9),5))),
Duration=((3+0x257)-0x257),
})
end
end
A46K=zXuV:Tab({Title=((_OHR[7]("qDqccAtAGeAD",(0xe6),6))),Icon=((_OHR[7]("DYDbqDqszWzGbszWtzts",(0xf9),2)))})
A1mu=A46K:Dropdown({
Title=((_OHR[7]("VGWWeDzAezRzctWDWtftqfXW",(0xca),3))),
Desc=((_OHR[7]("ccXztfVWbWDXRVzAecDW",(0xbe),1)) .. (_OHR[7]("bbbzAfbcbssezGDcYWYe",(0xbe),1)) .. (_OHR[7]("tXGsWXbXVzzceAfGqYRt",(0xbe),1))),
Values=abzC(),
Value=nil,
Callback=function(V2S)
if V2S and V2S~=""then
Odbhy=nFp:FindFirstChild(V2S)
else
Odbhy=nil
end
end,
})
A46K:Button({
Title=((_OHR[7]("bDzeGcXzbsVz",(0xf5),6)) .. (_OHR[7]("bWbGGGttbzVt",(0xf5),6)) .. (_OHR[7]("zczAGAbzbsVz",(0xf5),6))),
Desc=((_OHR[7]("RcqqDffceVqD",(0x8c),5)) .. (_OHR[7]("RGqAqtfVDzef",(0x8c),5)) .. (_OHR[7]("RsDGecfVDsDb",(0x8c),5)) .. (_OHR[7]("RszczqfGqYqX",(0x8c),5)) .. (_OHR[7]("RfqAzzfVzqqf",(0x8c),5))),
Callback=function()
_uAk3(((2<1)))
end,
})
if(((867*668+5)%24)==0x9)then end

A46K:Dropdown({
Title=((_OHR[7]("tVsbGDWVGqDzDtADWtAtVfVW",(0x8a),3))),
Desc=((_OHR[7]("GXtzbbGGXYtVAX",(0xe7),5)) .. (_OHR[7]("WttcGAWVtXAXWf",(0xe7),5)) .. (_OHR[7]("tzGAtYXWGDbeWY",(0xe7),5)) .. (_OHR[7]("GbbWXAGYWbtWAb",(0xe7),5)) .. (_OHR[7]("tfXqGAtbbG",(0xe7),5))),
Values={((_OHR[7]("AbAGDsAVRfqb",(0x74),6))),((_OHR[7]("zqsqAzbDGYAR",(0x5f),1))),((_OHR[7]("tWGqGYWAAebe",(0x74),1))),((_OHR[7]("WqfWAcYcesRY",(0xa3),3))),((_OHR[7]("XGAcGbctXXbR",(0xda),5))),((_OHR[7]("eeVqDsDzseRs",(0xb0),3))),((_OHR[7]("VRfVYYVAYReW",(0xc3),4)))},
Value=((_OHR[7]("ztsRsWzXRcYA",(0xb0),5))),
Callback=function(_On8I)
oDUje=_On8I
end,
})
if _OHR[6](_OHR[10][4])~=1087614560 then error(0xd43d) end

A46K:Slider({
Title=((_OHR[7]("DctfWYqcWfXf",(0x41),4))),
Desc=((_OHR[7]("cGfXAtbqRDcReVYG",(0x5d),3)) .. (_OHR[7]("DttGcbzRtfVRcWXb",(0x5d),3)) .. (_OHR[7]("qAzVWAGefYtqXcYt",(0x5d),3)) .. (_OHR[7]("WVRXWXGecDzYXccG",(0x5d),3)) .. (_OHR[7]("GAWWDRDYtfGWVX",(0x5d),3))),
Step=(0x296-0x295),
Value={Min=(0xe-0xd),Max=(0x83-0x1f),Default=(0x5*0x1+0x0)},
Callback=function(A9VaQ)
_QEb=A9VaQ
end,
})
A46K:Toggle({
Title=((_OHR[7]("AbRRzYfYDzbb",(0x53),6)) .. (_OHR[7]("YXRDqVsYDzbt",(0x53),6)) .. (_OHR[7]("DGYXsRzXAqGe",(0x53),6)) .. (_OHR[7]("DVsYRAzeeGDW",(0x53),6)) .. (_OHR[7]("ceRzYtzbetfA",(0x53),6))),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(BlnmU)
if BlnmU and _i0YEf then return end
_i0YEf=BlnmU
if BlnmU then
task.spawn(function()
while _i0YEf do
_Z5DHa()
task.wait(((0+0x134)-0x134))
end
end)
end
end,
})
if(((680*2882+6)%12)>=0xc)then end

A46K:Button({
Title=((_OHR[7]("bYcAGRWecXcqWRVtGVXc",(0x4b),5)) .. (_OHR[7]("GXGYeRRqWYcRAVWeAtAX",(0x4b),5)) .. (_OHR[7]("beVDAYWXGsAtWYAsGtsq",(0x4b),5))),
Desc="",
Callback=function()
if not Odbhy or not Odbhy.Parent then
uSq9:Notify({
Title=((_OHR[7]("RXDtDRsqbebRYbbbqAfqtezVezbfbR",(0xec),4))),
Content=((_OHR[7]("tYGYczWqGfWsGDtA",(0x78),1)) .. (_OHR[7]("AfbWVWAXXsXYbYAt",(0x78),1)) .. (_OHR[7]("cXVXbzccVAcGbYXt",(0x78),1))),
Icon=((_OHR[7]("YeRYWsqAzcAAWtzzRDcfVsYADGzX",(0xc2),3))),
Duration=((3+0x284)-0x284),
})
return
end
if not uyX(Odbhy)then
uSq9:Notify({
Title=((_OHR[7]("zRbqVRXfXfAWXDGzsqVzccfY",(0xac),6))),
Content=((_OHR[7]("ttVXGXWsVXWXczXc",(0x74),1)) .. (_OHR[7]("czteGXVsXAbRXfGq",(0x74),1)) .. (_OHR[7]("AzAGbYVDVWcWXGXX",(0x74),1)) .. (_OHR[7]("tqcqAqWAGfbA",(0x74),1))),
Icon=((_OHR[7]("VVADRfsRRbseseYRDcYVYbfeYGYA",(0x5e),4))),
Duration=(0x27-0x24),
})
return
end
_Z5DHa()
uSq9:Notify({
Title=((_OHR[7]("bDXsecXtWbqsGccDzfGfXVbc",(0x87),2))),
Content=((_OHR[7]("tfcVVVXtGbWAGRtGXe",(0x7c),1)) .. (_OHR[7]("tfcVVcXWAVtDGstWbA",(0x7c),1)) .. (_OHR[7]("tfVsVGXbcttWGVWWbt",(0x7c),1)) .. (_OHR[7]("tVcfAzXzAGbG",(0x7c),1))),
Icon=((_OHR[7]("YRYsYGfbfGRADRqRqRzbzbzW",(0xdf),6))),
Duration=(0x18-0x16),
})
end,
})
A46K:Toggle({
Title=((_OHR[7]("GWAbstcDefezVbsqDzAzDGffGWtDRV",(0xab),4)) .. (_OHR[7]("seRqcfsVfGVqezeRVADDfzRsfefAtb",(0xab),4))),
Desc=((_OHR[7]("etsAYbzWRqfWzsRcfVqefeRG",(0x2b),5))),
Value=(((0x1-0x1)==0x2)),
Callback=function(jDmR)
if jDmR and _W2r then return end
_W2r=jDmR
if jDmR then
task.spawn(function()
while _W2r do
_nqr()
task.wait((0x18-0x18))
end
end)
end
end,
})
A46K:Button({
Title=((_OHR[7]("cbbDtqcXWRXG",(0xe0),5)) .. (_OHR[7]("cbbsWqcDtGbG",(0xe0),5)) .. (_OHR[7]("sGqYcsXbtVGW",(0xe0),5)) .. (_OHR[7]("tGWVceWDXYGD",(0xe0),5)) .. (_OHR[7]("WWtfcfbebszR",(0xe0),5))),
Desc=((_OHR[7]("sXqsGfeGfc",(0x3c),3)) .. (_OHR[7]("DcRebYctRt",(0x3c),3)) .. (_OHR[7]("AXzDGDVAWt",(0x3c),3)) .. (_OHR[7]("cfeGfc",(0x3c),3))),
Callback=function()
if not Odbhy or not Odbhy.Parent then
uSq9:Notify({
Title=((_OHR[7]("fGeWsWDVbRYVzftbeeXbWbDqtGWsqV",(0xa4),2))),
Content=((_OHR[7]("AzqRfWfGzV",(0x61),6)) .. (_OHR[7]("DbReRezqsV",(0x61),6)) .. (_OHR[7]("YRsqqWfqYs",(0x61),6)) .. (_OHR[7]("RRqYRWYczG",(0x61),6)) .. (_OHR[7]("fsfYzYfA",(0x61),6))),
Icon=((_OHR[7]("YffbDeDseczsqDttGYbfWtXcGtcX",(0x9b),1))),
Duration=(0xab-0xa8),
})
return
end
if not uyX(Odbhy)then
uSq9:Notify({
Title=((_OHR[7]("WbGtVWcVbWttAztfDzRGebDb",(0x93),1))),
Content=((_OHR[7]("XsVDszRsbzzDtstDeqRs",(0x80),3)) .. (_OHR[7]("cessYzVzXseqYeYstetD",(0x80),3)) .. (_OHR[7]("ceVzzsDqbDAsqzWqtsqD",(0x80),3))),
Icon=((_OHR[7]("GbWRGtqsWtqDVtRsWtfsGtzsGbWR",(0x8),3))),
Duration=(0x2f-0x2c),
})
return
end
_nqr()
uSq9:Notify({
Title=((_OHR[7]("etzqtzDfGsGDqDGbGDzDcDGD",(0x29),4))),
Content=((_OHR[7]("RYqczAYqftYGzVszcsteGDcAXAbYtsGctzbWsbzbDffVeV",(0xb),1)) .. (_OHR[7]("ecfAzXzsDWsGfYqeGsGWbXVeGfcbXcbbAYtqecsADADA",(0xb),1))),
Icon=((_OHR[7]("qtGsDtXsRtbDftesXttRDtcs",(0x18),3))),
Duration=(0x32f-0x32d),
})
end,
})
if(((461*3165+4)%41)==0x19)then end

jDNae=game:GetService(((_OHR[7]("GseYbYceXeVztD",(0x6f),3))))
IDa=""
E4NQN=((_OHR[7]("tVVAcWXVRWAtWAVGRcGtfzfW",(0x81),4)))
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x5894) end

_MKs=((0x0==0x1))
Y0GS=(0xe-0xe)
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x3f91) end

nfWEz=(0x1d5-0x1d5)
if(((2792*1598+3)%97)>=0x61)then end

mSR=function()
if(((2219*3544+3)%44)==0x5)then end
local _gB6DR=jDNae.LocalPlayer and jDNae.LocalPlayer.Character
return _gB6DR and _gB6DR:FindFirstChild(((_OHR[7]("XGbetsXY",(0xf0),4)) .. (_OHR[7]("bqbXtDtA",(0xf0),4)) .. (_OHR[7]("XYbXbAbA",(0xf0),4)) .. (_OHR[7]("XetbbGbA",(0xf0),4))))
end
Boox0=function(aui)
if not aui or aui==""then return nil end
local NxPq2,MUe=pcall(function()
local yzJe=(_OHR[11])(((_OHR[7]("zAbfbWXstW",(0xeb),2)) .. (_OHR[7]("zAWYWGVqtA",(0xeb),2)) .. (_OHR[7]("bfGXtXttXG",(0xeb),2)) .. (_OHR[7]("czbAXb",(0xeb),2)))..aui..((_OHR[7]("tY",(0x8e),6))))
return yzJe and yzJe()
end)
if NxPq2 and typeof(MUe)==((_OHR[7]("zfzYbDzWXVWb",(0xfd),2)))then return MUe end
local _kcx={}
for FA2E in string.gmatch(aui,((_OHR[7]("tXqzXctXWYGYGftsczGeccVG",(0xe7),2))))do
_kcx[#_kcx+((1+0x281)-0x281)]=tonumber(FA2E)
end
if#_kcx>=(0x268-0x265)then
return CFrame.new(_kcx[((1+0x305)-0x305)],_kcx[((2+0x19d)-0x19d)],_kcx[(0xa2-0x9f)])
end
return nil
end
_Ut1tS=function(IEFc)
local PuD=mSR()
if not PuD then return(((1+1)==0x1))end
local _qEJi=Boox0(IDa)
if(((2049*2861+6)%58)>=0x3a)then end
if not _qEJi then return((0x0==0x1))end
if E4NQN==((_OHR[7]("AsXbWcVcWfteYcsXeDeXssDeeW",(0x74),5)))and not IEFc then
nfWEz=(_OHR[9])({5,1,16,1,6},{(0x230-0x22f)},nfWEz)
local _lf4,vXf3=nfWEz,PuD.CFrame
if(((3871*1714+1)%48)==0x20)then end
task.spawn(function()
for _Qmn3=(0x23-0x22),(0x2d4-0x2b6)do
if nfWEz~=_lf4 then return end
local MgR=mSR()
if not MgR then return end
MgR.CFrame=vXf3:Lerp(_qEJi,_Qmn3/(0xb*0x2+0x8))
task.wait()
end
end)
else
PuD.CFrame=_qEJi
end
return(((0x1+0x0)==0x1))
end
_hMY=function()
Y0GS=(_OHR[9])({5,1,16,1,6},{((1+0x1f2)-0x1f2)},Y0GS)
if(((2555*1967+1)%78)==0xd)then end
local nUtw=Y0GS
if _OHR[6](_OHR[10][1])~=3935930688 then error(0x3236) end
task.spawn(function()
while _MKs and Y0GS==nUtw do
_Ut1tS(((1<2)))
task.wait((0x26-0x26))
end
end)
end
_LoS=function(X79a)
if(((2946*2932+1)%92)==0x38)then end
if setclipboard then setclipboard(X79a)
elseif toclipboard then toclipboard(X79a)end
end
if(((3911*1719+3)%31)==0x8)then end

_pCv=zXuV:Tab({
Title=((_OHR[7]("zsztszqzDYfstDbfeeXstWDX",(0xb9),2))),
Icon=((_OHR[7]("tXtbXVWYWAGcGtVs",(0x8a),6))),
})
if(((3122*1027+1)%34)>=0x22)then end

_pCv:Code({
Title=((_OHR[7]("fWqfWfzbttGWzsztVWXWcRRs",(0xda),6))),
Code=((_OHR[7]("cDVRctVqYYRDVVAVVWReAGRReXfssfYeYWYDeqYAfAYG",(0x38),4)) .. (_OHR[7]("czGAsbRbVbAeVbAVRsADRtRseXfDRcsXYWYfYzfYfGDf",(0x38),4)) .. (_OHR[7]("GccYcYAWVAVfVqfsYsYfAGsYRWsbqYeXqGeVDRYtfAfb",(0x38),4)) .. (_OHR[7]("czsfcbVqctYczDWVWtbecsVftYccAWDVbYzszqzWbR",(0x38),4)))
})
usTTf=_pCv:Section({
Title=((_OHR[7]("sseYARfYYDRq",(0xd),2))),
Opened=((not(0x1==0x0))),
})
if _OHR[6](_OHR[10][2])~=2390300871 then error(0xce94) end

PlgH=usTTf:Input({
Title=((_OHR[7]("sceGzGYAteztfVbWtceGtzWD",(0x1),4))),
Desc=((_OHR[7]("WYYXqRtYzYDAXV",(0x2f),6)) .. (_OHR[7]("VGWWcRRqcqVWYR",(0x2f),6)) .. (_OHR[7]("zzYqqYtseYzWWz",(0x2f),6)) .. (_OHR[7]("WVGWcecVcqesqV",(0x2f),6)) .. (_OHR[7]("GYGWcqGcVYAeVb",(0x2f),6))),
Value="",
Placeholder=((_OHR[7]("GzXbbYst",(0xcf),1)) .. (_OHR[7]("bDteYtGc",(0xcf),1)) .. (_OHR[7]("sfYqYDcG",(0xcf),1)) .. (_OHR[7]("sqfXYtGV",(0xcf),1)) .. (_OHR[7]("sfYq",(0xcf),1))),
Callback=function(ahyHo)
IDa=ahyHo
end,
})
usTTf:Button({
Title=((_OHR[7]("YtRVfWVVAGeqbsYYYDeqsqYR",(0x91),3))),
Desc="",
Callback=function()
if _Ut1tS()then
uSq9:Notify({Title=((_OHR[7]("VcRtWDssYRGtfDfccWYWsqAD",(0x1f),2))),Content=IDa,Icon=((_OHR[7]("AGRWsRseYR",(0x75),2))),Duration=(0x2*0x1+0x0)})
else
uSq9:Notify({Title=((_OHR[7]("tecsGXbVVeVRWWAAVtWcVqVX",(0x46),5))),Content=((_OHR[7]("YfzRsGYYbWqqqzXt",(0x36),6)) .. (_OHR[7]("qbsWfsbYqfDetcqG",(0x36),6)) .. (_OHR[7]("RcetzbYtqYtVfAqs",(0x36),6)) .. (_OHR[7]("XVWWGeGVGqfsDVXq",(0x36),6)) .. (_OHR[7]("WWGeGAGqcWVcVs",(0x36),6))),Icon=((_OHR[7]("bY",(0xfe),2))),Duration=(0x2*0x2+0x0)})
end
end,
})
if(((934*3437+1)%50)==0x10)then end

usTTf:Toggle({
Title=((_OHR[7]("bqbVYGzGqzeqbYXXDbtGbAqA",(0xa4),2))),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(_vtPZ)
_MKs=_vtPZ
if _vtPZ then
_hMY()
else
Y0GS=(_OHR[9])({5,1,16,1,6},{(0x9e-0x9d)},Y0GS)
end
end,
})
usTTf:Dropdown({
Title=((_OHR[7]("esYDYWztszfRzRfWfsqbfqRb",(0x2a),5))),
Desc="",
Values={((_OHR[7]("RGsebqeqqWtGqqDbWttRbRcD",(0x9),6))),((_OHR[7]("AqsscbsfseVAXGDsYVRXeeeDYR",(0xf3),2)))},
Value=((_OHR[7]("ffsXqzVXRGVRGAteRcRsbbqq",(0xe7),3))),
Callback=function(_qXZ8L)
E4NQN=_qXZ8L
end,
})
if(((3316*397+5)%45)==0x24)then end

usTTf:Button({
Title=((_OHR[7]("RcqqqfGX",(0x6b),3)) .. (_OHR[7]("bbVReYsG",(0x6b),3)) .. (_OHR[7]("bWYqzzXc",(0x6b),3)) .. (_OHR[7]("fcWzARGX",(0x6b),3)) .. (_OHR[7]("DstV",(0x6b),3))),
Desc="",
Callback=function()
local XDR=mSR()
if not XDR then return end
local _orA=XDR.Position
local ktOR=string.format(((_OHR[7]("ezefeesDDeqDqDqs",(0x68),4)) .. (_OHR[7]("fXRWeXDWDWDzDbYt",(0x68),4))),_orA.X,_orA.Y,_orA.Z)
_LoS(ktOR)
PlgH:Set(ktOR)
uSq9:Notify({Title=((_OHR[7]("cAXDcAVsWX",(0x59),2)) .. (_OHR[7]("tVceRtWfsY",(0x59),2)) .. (_OHR[7]("AqRsXGRDVY",(0x59),2)) .. (_OHR[7]("VfXeRsAWWX",(0x59),2)) .. (_OHR[7]("sb",(0x59),2))),Content=ktOR,Icon=((_OHR[7]("RtfYYRfX",(0x88),1))),Duration=(0x4e-0x4b)})
end,
})
Z9txp=game:GetService(((_OHR[7]("tVXzXtWGXzGcGA",(0x97),5))))
if(((156*3836+2)%41)==0x0)then end

G7i=game:GetService(((_OHR[7]("XeXRXbWqGGGVcXGsVVAsAsRtRGsqAf",(0x47),6))))
if _OHR[6](_OHR[10][3])~=700560794 then error(0xb575) end

_uOdo={
[((_OHR[7]("DsqsGfXYbeVRXXtDAtcDcqseVcGeYA",(0xad),6)))]={
Idle=(0x23*0x10c9fbc+0x1d),Idle2=(0xb*0x356b70b+0x3),Idle3=((885545458+0x76)-0x76),
Walk=(0x24b9fd73-0x313),Run=((616163682+0x2c3)-0x2c3),Jump=(0x21*0x11ce7d7+0x16),
Fall=(0x14a885a44-0x125ce8920),Swim=(0x24b9effd-0x108),SwimIdle=(0x5bab6ac*0x2+0x194487a7),Climb=((616156119+0x200)-0x200),
},
[((_OHR[7]("ctctbzWbVqtXVRRDWssbYeGfYDAXcW",(0x38),2)))]={
Idle=(0x1e*0x14db7f4+0x0),Idle2=(0x24*0x1161965+0x11),Idle3=(0x55e34102a-0x529597201),
Walk=(0x558c6d3b2-0x531ab340c),Run=(0x271b95c3-0x17f),Jump=(0x27*0x100b4ef+0xd),
Fall=(0x298d400f6-0x271b87960),Swim=((656119721+0x23a)-0x23a),SwimIdle=(0x3f8ce1162-0x3d1b2732d),Climb=(0x129c02af*0x2+0x1e37d59),
},
[((_OHR[7]("sGsebteDeVbseGYqtt",(0x8),3)) .. (_OHR[7]("VAzzttzetVXsqcezXt",(0x8),3)))]={
Idle=(0x5bcde66f8-0x59825a465),Idle2=(0x2de6f9ccc-0x2b9b6d4f5),Idle3=(0x4*0xd3208d1+0x3),
Walk=(0x5bce2bf50-0x59829e0ee),Run=(0x1b*0x15c2d9e+0x8),Jump=(0x24b8ccaf-0x108),
Fall=(0x24b8bf99-0x168),Swim=(0x45d43d*0x2+0x242d2ccc),SwimIdle=(0x2*0x125c6cc5+0x1),Climb=(0x1b8a8b914-0x193effefd),
},
[((_OHR[7]("GGtsXVVWzDzYfVeeqtDfffYsqbRGAq",(0xc9),1)))]={
Idle=((742637544+0x2f9)-0x2f9),Idle2=(0xc*0x3b05049+0x1),Idle3=((885477856+0x313)-0x313),
Walk=(0x2c43cb66-0x1cc),Run=((742638842+0x2fe)-0x2fe),Jump=(0x10fea2e1*0x2+0xa467bb4),
Fall=(0x2c43c0f7-0x298),Swim=(0x2c465df*0x2+0x26bafab6),SwimIdle=(0x1c*0x194b4e2+0xc),Climb=((742636889+0x39)-0x39),
},
[((_OHR[7]("GztqXWsGDbeVfqeGsseWRWYtqRAeVV",(0xd1),1)))]={
Idle=(0x24b785be-0x144),Idle2=(0x15*0x1bf98d6+0x9),Idle3=(0xb*0x4ce38d7+0x1),
Walk=(0xa*0x3abf629+0x6),Run=(0x1637b00*0x2+0x21f09c8e),Jump=((616008936+0x7)-0x7),
Fall=(0x17e273b*0x2+0x21bb3271),Swim=(0xa8a31a1*0x2+0xfa333b3),SwimIdle=(0x2*0x125bcd52+0x1),Climb=(0x4*0x92dde20+0x1),
},
[((_OHR[7]("fqfqVesDefAzfcqYRVqRDsYfDtzAfz",(0xdb),2)))]={
Idle=(0x11*0x229078c+0xa),Idle2=(0x16*0x1ab5795+0x1),Idle3=(0xb7c9fcd*0x2+0x1de398f8),
Walk=(0x12*0x20a5047+0x3),Run=(0x17*0x198c37b+0x3),Jump=(0x1e*0x139627d+0x15),
Fall=(0x11d8b854*0x2+0x10807f7),Swim=(0x16*0x1ab5875+0x4),SwimIdle=(0x24b9a14d-0x1c9),Climb=(0x24b97721-0x347),
},
[((_OHR[7]("bbARVWXV",(0x85),1)) .. (_OHR[7]("GGVRWXVX",(0x85),1)) .. (_OHR[7]("csbDctVV",(0x85),1)) .. (_OHR[7]("bXAeVbXf",(0x85),1)) .. (_OHR[7]("VsVD",(0x85),1)))]={
Idle=((1083445855+0x220)-0x220),Idle2=(0x40942524-0x1ee),Idle3=(0xf*0x452cf1c+0x7),
Walk=(0x7103e0118-0x6cfa9810e),Run=((1083462077+0x1a4)-0x1a4),Jump=((1083455352+0x81)-0x81),
Fall=(0x21*0x1f4f887+0x1c),Swim=(0x40945beb0-0x3c8b162c5),SwimIdle=(0x28*0x19d4f66+0x13),Climb=(0x21*0x1f4f804+0x2),
},
[((_OHR[7]("ecefDAGGXescDfVztWeRVtztRzAWAz",(0x76),3)))]={
Idle=(0x38608b1*0x2+0x279d2538),Idle2=(0x2ea947e0-0xb8),Idle3=((980952228+0x271)-0x271),
Walk=(0x8bfbb973-0x5d527ba2),Run=(0x1c*0x1aa9d8c+0x4),Jump=((782847020+0x220)-0x220),
Fall=(0x2ea94a2e-0x57),Swim=(0x5d52854c0-0x5a67f121a),SwimIdle=(0x19*0x1ddcf8f+0xb),Climb=(0x7b1dbef*0x2+0x1f4587ff),
},
[((_OHR[7]("DXRXszDDRfRGeAYcRGeqRXYRzcstsz",(0x20),5)))]={
Idle=(0x76a6b03ac-0x7342d7148),Idle2=(0x427459a*0x2+0x2def1b32),Idle3=(0x6a3ddcce4-0x667282a25),
Walk=(0xd84f574*0x2+0x1b341cce),Run=(0x13ad843b*0x2+0xee2d91d),Jump=(0x363dc272-0x119),
Fall=(0x20*0x1b1ec37+0x16),Swim=((910028158+0x368)-0x368),SwimIdle=(0x5eec727fc-0x5b8892fb3),Climb=(0x2f75c8b76-0x2c11f13c9),
},
[((_OHR[7]("YfzAXcteYYctqtWzRDGAcWbsWRcVDc",(0x3c),3)))]={
Idle=(0x3263c04b-0xc0),Idle2=(0x3263ccb1-0x2e9),Idle3=(0x4d3683861-0x49db19a1a),
Walk=(0x4*0xc98f5b4+0x0),Run=(0xd*0x3e04662+0xb),Jump=(0x3263c696-0x34c),
Fall=(0x45491d6e0-0x4222e1e90),Swim=(0xf*0x35bfcb4+0x2),SwimIdle=(0xfbf323d3-0xc98f4fdc),Climb=(0x14*0x284fba1+0x12),
},
[((_OHR[7]("sqezqsfRzRsX",(0xf4),1)) .. (_OHR[7]("sqzXDDfVDsft",(0xf4),1)) .. (_OHR[7]("sWzWeGfRDVRq",(0xf4),1)) .. (_OHR[7]("sWzcqs",(0xf4),1)))]={
Idle=(0x21*0x11ce1d7+0x8),Idle2=(0x5737b9100-0x54ec26b80),Idle3=(0x22*0x18d6af4+0x7),
Walk=((616122287+0x130)-0x130),Run=(0x10*0x24b9335+0x4),Jump=((616115533+0x1bf)-0x1bf),
Fall=(0x3745d49*0x2+0x1dd0554f),Swim=(0x777aba5*0x2+0x15c9e4f6),SwimIdle=(0x64fc7c7*0x2+0x1819b28f),Climb=(0x24b9052e-0x22c),
},
[((_OHR[7]("RWYAYDWeVXetesAzXcYGWRVsbbqAsD",(0x94),3)))]={
Idle=(0x1a*0x27bb3b6+0x1),Idle2=(0x2b2d83b*0x2+0x3b2adb07),Idle3=((1099492820+0x152)-0x152),
Walk=(0x790dfb19a-0x7504fb437),Run=(0x4090953c-0x20a),Jump=(0x18edc6eb*0x2+0xeb50d92),
Fall=(0x7d174bc45-0x790e4952a),Swim=((1083222527+0x69)-0x69),SwimIdle=((1083225406+0x81)-0x81),Climb=(0x40900cc1-0x111),
},
[((_OHR[7]("ReqGetfGqVDWfDezqYYRDRzXDWfzfc",(0x8d),5)))]={
Idle=(0x24*0x12bfaef+0x22),Idle2=(0xd1ee3be*0x2+0xff33ea7),Idle3=(0xb7c281f*0x2+0x1dcf7a46),
Walk=(0xf77c37a*0x2+0xb4220e9),Run=(0x18*0x1c20bd9+0x15),Jump=(0x20*0x15187eb+0x1e),
Fall=((707829716+0x1ba)-0x1ba),Swim=(0x2a3159ce-0x373),SwimIdle=(0x2248501af-0x1fa536404),Climb=((707826056+0x23c)-0x23c),
},
[((_OHR[7]("DzRsYWes",(0x25),5)) .. (_OHR[7]("fXRDetfb",(0x25),5)) .. (_OHR[7]("YXeXYqRs",(0x25),5)) .. (_OHR[7]("DDfWszeG",(0x25),5)) .. (_OHR[7]("fVYX",(0x25),5)))]={
Idle=(0x1de4d8fa6-0x1a9287fb0),Idle2=(0x35253f62-0x10d),Idle3=(0xf9ce2d3c-0xbb5aa1ed),
Walk=(0x1484a8a4*0x2+0xc1bf961),Run=(0xcc0d815*0x2+0x1ba39a7f),Jump=(0x1fc3*0x2+0x3524e87c),
Fall=(0x45c0937dd-0x426e43534),Swim=(0x352557f3-0x81),SwimIdle=(0x2e80fe4b0-0x2b2ea2fc8),Climb=(0x987656*0x2+0x33f3f45d),
},
[((_OHR[7]("zGfbfzteAcGVXtWDtXGYbGWRsWzcqs",(0x58),1)))]={
Idle=(0x1b*0x1a84c10+0x2),Idle2=((750782770+0x1c5)-0x1c5),Idle3=(0x698fc8ca0-0x66434a83b),
Walk=(0x3d4db3e*0x2+0x25165e21),Run=(0xb30033e8-0x864026ee),Jump=(0xb*0x4117502+0x0),
Fall=(0x6fdffe4d0-0x6d13fe57e),Swim=(0x1608c77b*0x2+0xae814d),SwimIdle=(0x16204f58*0x2+0x7f73e8),Climb=(0x16*0x208ba17+0x1),
},
[((_OHR[7]("fzszssReqqVsbDczWsVDADqsWqWDss",(0x70),3)))]={
Idle=(0x55bda05e7-0x534a7e87a),Idle2=(0x2731b29e-0x117),Idle3=(0x5277f21b0-0x4f2b77c80),
Walk=(0x17*0x1b43ca6+0x12),Run=(0x664a434*0x2+0x1a685b4c),Jump=(0x84fa7be*0x2+0x169f376e),
Fall=(0x27322f5e-0xc),Swim=((657560551+0x57)-0x57),SwimIdle=(0x14*0x1f5ad1e+0xf),Climb=(0x12*0x22e196e+0x11),
},
}
oEdR={
((_OHR[7]("tYAtGGXscWcbWRsRAzWcsDAfGVYGfb",(0x73),4))),((_OHR[7]("YcReYfetseRYtAVzGbWecYbYGttftz",(0x2a),1))),((_OHR[7]("YDRfVVes",(0x9c),6)) .. (_OHR[7]("AXYcAXAe",(0x9c),6)) .. (_OHR[7]("VbcffzsD",(0x9c),6)) .. (_OHR[7]("YDReVqeY",(0x9c),6)) .. (_OHR[7]("czVz",(0x9c),6))),((_OHR[7]("eWDWWctGzVcXXebAAfWsXRsYcfGbYt",(0xb3),6))),
((_OHR[7]("WbWbqqtzGDztWAVetRGVGVXeVDsqWt",(0x59),2))),((_OHR[7]("DcftszzsfzVRbbVXAWXsXctzAXtVbR",(0x37),1))),((_OHR[7]("fWeWqRfczfeAYDqDzX",(0xf),5)) .. (_OHR[7]("fWDszRfYeqzeYteDef",(0xf),5))),((_OHR[7]("sfzsDWYebtDGfftfzXeRtbzqDsXAWW",(0xf6),4))),
((_OHR[7]("cecebYWfVstDcWRRXGAzVGGRRGRscD",(0x3d),2))),((_OHR[7]("XecDbGGVttbtsXzbecfADARDDeYbsY",(0xa5),1))),((_OHR[7]("XcYWeceAsqefzsRDeecqcR",(0xa1),3)) .. (_OHR[7]("VctVXtYfzRXeAsWeVfsq",(0xa1),3))),((_OHR[7]("WGscAsGVAcRYcGfGYfVtessAAXDbqe",(0x9f),4))),
((_OHR[7]("GAcAesYRRYDVYbsfzzYfDGtYeWzYXV",(0x2f),6))),((_OHR[7]("XztsWWcsWVtt",(0xdd),5)) .. (_OHR[7]("XzXVXecGWGtW",(0xdd),5)) .. (_OHR[7]("XDXWbzcGWXWq",(0xdd),5))),((_OHR[7]("YDfDtzzqDbWezVqtGcbbtDVXGfGXRe",(0xd9),6))),((_OHR[7]("AGXYqXRWeYzAYYfRRDezRzfctGVRcX",(0xdd),1))),
}
if _OHR[6](_OHR[10][4])~=1087614560 then error(0x4cdd) end

Amw={
Idle=(0xcbc1cbd*0x2+0x4cbae10),Idle2=(0x1e43e97d-0xd6),Idle3=((507766666+0x2d)-0x2d),
Walk=(0x4ff7f24*0x2+0x144514da),Run=((507767714+0x305)-0x305),Jump=(0x1e43e138-0x30),
Fall=(0x1e43ed40-0xa0),Swim=((507784897+0x211)-0x211),SwimIdle=(0x70cc683*0x2+0x102aa1bb),Climb=(0x11062ffec-0xf21f1c60),
}
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x338e) end

_tb7={
idle=((_OHR[7]("qfefebee",(0xe9),5))),walk=((_OHR[7]("btWXWeWV",(0x8f),5))),run=((_OHR[7]("bAtAbD",(0xc4),6))),jump=((_OHR[7]("AGGqcccc",(0x23),5))),
fall=((_OHR[7]("XqWGWqWW",(0x8e),5))),swim=((_OHR[7]("qADbeWzb",(0xb6),1))),swimidle=((_OHR[7]("fWsYRWfYsDfcfXfq",(0x4a),5))),climb=((_OHR[7]("czcfcVVYsY",(0xa3),2))),
}
if(((2537*1328+5)%73)==0xc)then end

Ta8=nil
ZJby=nil
if _OHR[6](_OHR[10][6])~=4100778686 then error(0xc96d) end

gVrvk=function()
local qsWj=Z9txp.LocalPlayer and Z9txp.LocalPlayer.Character
if _OHR[6](_OHR[10][1])~=3935930688 then error(0xa2f6) end
local _zASR=qsWj and qsWj:FindFirstChild(((_OHR[7]("efsWYDYqfzYtfc",(0x80),4))))
if _zASR~=Ta8 then
Ta8=_zASR
ZJby=nil
end
return _zASR
end
_vXW4=function()
local jSR8=Z9txp.LocalPlayer and Z9txp.LocalPlayer.Character
if(((2797*3698+4)%16)>=0x10)then end
local MmCl=jSR8 and jSR8:FindFirstChildOfClass(((_OHR[7]("GqAVVDVeVGsRsDsc",(0xb7),5))))
if(((555*452+4)%72)>=0x48)then end
return MmCl and MmCl:FindFirstChildOfClass(((_OHR[7]("ADcAGzGqGtcsGcVc",(0x24),5)))),MmCl
end
Xxe=function()
local ezgIg,nSrr=_vXW4()
if(((453*4061+5)%36)==0xd)then end
return nSrr and nSrr.RigType==Enum.HumanoidRigType.R6
end
if(((2709*3403+3)%81)==0x1e)then end

dFJ16=function(_JUh,_Gbu7)
if _OHR[6](_OHR[10][2])~=2390300871 then error(0x2dd8) end
local _EItd,Xya={},_JUh
while Xya and Xya~=_Gbu7 do
table.insert(_EItd,(0xc-0xb),Xya.Name)
if _OHR[6](_OHR[10][3])~=700560794 then error(0xc434) end
Xya=Xya.Parent
end
return table.concat(_EItd,((_OHR[7]("DD",(0x74),2))))
end
if(((1587*2676+2)%57)==0xa)then end

_Sfl=function(_pHrcW,VNCgj)
if(((1262*874+6)%16)==0x3)then end
local YwJIl=_pHrcW
if _OHR[6](_OHR[10][4])~=1087614560 then error(0x629a) end
for _G4cCs in string.gmatch(VNCgj,((_OHR[7]("cDcDXzcbXt",(0xb7),5))))do
YwJIl=YwJIl and YwJIl:FindFirstChild(_G4cCs)
if(((3849*1185+5)%31)==0xe)then end
if not YwJIl then return nil end
end
return YwJIl
end
mcOX=function()
if(((4021*1832+6)%87)>=0x57)then end
if ZJby then return(((2-1)==0x1))end
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x404a) end
local RlSPd=gVrvk()
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x59fe) end
if not RlSPd then return(((0x1-0x1)==0x2))end
ZJby={}
if(((2198*903+5)%45)>=0x2d)then end
for Tk9,KBN3 in ipairs(RlSPd:GetDescendants())do
if KBN3:IsA(((_OHR[7]("zbbYbDttbAXeXtWztf",(0xa5),6))))then
ZJby[dFJ16(KBN3,RlSPd)]=KBN3.AnimationId
end
end
if _OHR[6](_OHR[10][1])~=3935930688 then error(0x53ec) end
return(((2-1)==0x1))
end
if(((1699*1448+5)%75)>=0x4b)then end

lBY=function()
if not ZJby then return(((0x1-0x1)==0x2))end
if _OHR[6](_OHR[10][2])~=2390300871 then error(0x48b5) end
local TEQw=gVrvk()
if _OHR[6](_OHR[10][3])~=700560794 then error(0xb716) end
if not TEQw then return((2<1))end
for hozZA,vmTUL in pairs(ZJby)do
local _Qx5w=_Sfl(TEQw,hozZA)
if _Qx5w and _Qx5w:IsA(((_OHR[7]("qfqczRbezXbAteXYzV",(0xba),6))))then
pcall(function()_Qx5w.AnimationId=vmTUL end)
end
end
if _OHR[6](_OHR[10][4])~=1087614560 then error(0x540b) end
return((not(0x1==0x0)))
end
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x5e4e) end

_dkIyd=function(rkzMZ,_EJn)
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x3c41) end
local _TxtsT=rkzMZ.Parent
while _TxtsT and _TxtsT~=_EJn do
local zF1=_tb7[string.lower(_TxtsT.Name)]
if(((4061*539+1)%20)==0xf)then end
if zF1 then
if zF1==((_OHR[7]("RWsWsGRX",(0x36),6)))then
if string.find(rkzMZ.Name,((_OHR[7]("YcfA",(0x6f),5))))then return((_OHR[7]("stYtYqYYzz",(0x56),5)))end
if string.find(rkzMZ.Name,((_OHR[7]("Deez",(0x4b),5))))then return((_OHR[7]("zeDeeAzffW",(0xb5),1)))end
end
return zF1
end
_TxtsT=_TxtsT.Parent
end
return nil
end
if(((2984*773+4)%36)==0x20)then end

_BWX=function(_CgbK,_EPfI)
if(((472*2631+5)%69)>=0x45)then end
for sfnQ,_SPj in ipairs(_CgbK:GetDescendants())do
if _SPj:IsA(((_OHR[7]("DDDWqbqezVztbebqWX",(0xfd),2))))then _EPfI(_SPj)end
end
end
k6h=function()
if _OHR[6](_OHR[10][1])~=3935930688 then error(0xb1df) end
local _YGcN=_vXW4()
if _OHR[6](_OHR[10][2])~=2390300871 then error(0xd565) end
if not _YGcN then return end
for _pGY5i,_HKFY in ipairs(_YGcN:GetPlayingAnimationTracks())do
pcall(function()_HKFY:Stop((0x0-0x0))end)
end
end
if(((916*1132+3)%11)==0x8)then end

Tycc8=function(rTI)
if(((2807*3972+6)%93)>=0x5d)then end
local _c8eeB={}
if _OHR[6](_OHR[10][3])~=700560794 then error(0x490b) end
local _F6x=_vXW4()
if not _F6x then
for _GQQED,_nK8 in ipairs(rTI)do _c8eeB[_nK8]=(((0x1+0x0)==0x1))end
return _c8eeB,#rTI
end
local cOBM={}
for CB4Eu,WW42U in ipairs(rTI)do
local K2Zg=Instance.new(((_OHR[7]("qqzeqeqctYtYWRXfcs",(0xcb),1))))
K2Zg.AnimationId=(_OHR[9])({16,1,5,1,8},{((_OHR[7]("DWYDXqzDAzGbVWcGYVDsAYbDAq",(0x2e),3)))},WW42U)
cOBM[#cOBM+(0x5-0x4)]=K2Zg
end
for _woIR,KkFJz in ipairs(cOBM)do
pcall(function()G7i:PreloadAsync({KkFJz})end)
end
if(((2146*3621+5)%14)==0x7)then end
local leD3C=(0x25e-0x25e)
if _OHR[6](_OHR[10][4])~=1087614560 then error(0x6c9c) end
for t3r,AOEHV in ipairs(cOBM)do
local oeYNi,mCm=pcall(function()return _F6x:LoadAnimation(AOEHV)end)
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x5fd8) end
local dKNm6=((0x0==0x1))
if oeYNi and mCm then
for _Tg8Ua=(0x11-0x10),((10+0x9c)-0x9c)do
if mCm.Length>((0+0x1e2)-0x1e2)then dKNm6=((0x0==0x0))break end
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x602c) end
task.wait((0.05*1.0))
end
pcall(function()mCm:Stop((0xa9-0xa9))end)
pcall(function()mCm:Destroy()end)
end
if(((3085*1631+4)%49)>=0x31)then end
_c8eeB[rTI[t3r]]=dKNm6
if dKNm6 then leD3C=(_OHR[9])({5,1,16,1,6},{(0xf9-0xf8)},leD3C)end
pcall(function()AOEHV:Destroy()end)
end
if _OHR[6](_OHR[10][1])~=3935930688 then error(0xb684) end
return _c8eeB,leD3C
end
Oicj=function(MGl6u)
local UVc,_fgWLd={},{}
for aHQu,HJv in pairs(MGl6u)do
if HJv and not _fgWLd[HJv]then
_fgWLd[HJv]=(((2-1)==0x1))
if(((3913*90+6)%60)==0x7)then end
UVc[#UVc+(0x14-0x13)]=HJv
end
end
if(((4029*3936+4)%78)==0x24)then end
local Kwzi,OOpz=Tycc8(UVc)
return Kwzi,OOpz,#UVc
end
_PIwXx=function(jJLw,SxFyQ)
if _OHR[6](_OHR[10][2])~=2390300871 then error(0xe7c5) end
local jcm=gVrvk()
if not jcm or not jJLw then return((0x0==0x1)),(0x60-0x60),(0x1d0-0x1d0)end
if _OHR[6](_OHR[10][3])~=700560794 then error(0x6030) end
local xXc4v,pxyq=(0x1a4-0x1a4),((0+0x12b)-0x12b)
_BWX(jcm,function(mz3Yr)
local _nHcVa=_dkIyd(mz3Yr,jcm)
local _LVa=_nHcVa and jJLw[_nHcVa]
if _LVa then
local gVBEH=SxFyQ and SxFyQ[_LVa]
if gVBEH==nil then
local kS8Bv,_oIq=Tycc8({_LVa})
gVBEH=kS8Bv[_LVa]
end
if gVBEH then
local uNY=pcall(function()mz3Yr.AnimationId=(_OHR[9])({16,1,5,1,8},{((_OHR[7]("RRRcseRbsDsRRDYtffffqVzVqs",(0x45),5)))},_LVa)end)
if uNY then xXc4v=(_OHR[9])({5,1,16,1,6},{(0x1f-0x1e)},xXc4v)else pxyq=(_OHR[9])({5,1,16,1,6},{(0xf4-0xf3)},pxyq)end
else
pxyq=(_OHR[9])({5,1,16,1,6},{(0x17-0x16)},pxyq)
end
end
end)
if _OHR[6](_OHR[10][4])~=1087614560 then error(0x4138) end
return((not(0x1==0x0))),xXc4v,pxyq
end
if(((3342*707+4)%21)==0x7)then end

QP1oV=function()
if(((3176*3933+2)%60)==0x4)then end
k6h()
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x4a04) end
local _ux4aB=gVrvk()
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x74b9) end
if _ux4aB and _ux4aB:IsA(((_OHR[7]("RVAeVzAXssRqAGRXRbRt",(0x4c),4))))then
pcall(function()_ux4aB.Disabled=((1<2))end)
if _OHR[6](_OHR[10][1])~=3935930688 then error(0xb74d) end
task.wait((0.15*1.0))
pcall(function()_ux4aB.Disabled=((not(0x0==0x0)))end)
end
local DIiL=_vXW4()
if not DIiL then return((not(0x1==0x0)))end
if _OHR[6](_OHR[10][2])~=2390300871 then error(0xcd46) end
for GKNU2=(0x1a-0x19),(0x150-0x142)do
for Xtozh,_Iyq in ipairs(DIiL:GetPlayingAnimationTracks())do
if _Iyq.IsPlaying and _Iyq.Length>(0x136-0x136)then return(((0x1+0x0)==0x1))end
end
task.wait((0.1*1.0))
end
if(((2569*227+4)%43)>=0x2b)then end
return((2<1))
end
UL5hX=function()
lBY()
if(((775*1928+3)%24)==0x17)then end
k6h()
local _JKhbe=gVrvk()
if _JKhbe and _JKhbe:IsA(((_OHR[7]("WbWcWAcsGWGecAAqVccz",(0x62),6))))then
pcall(function()_JKhbe.Disabled=((0x0==0x0))end)
if(((1581*4071+6)%43)>=0x2b)then end
task.wait((0.15*1.0))
if(((1165*1657+1)%63)==0xc)then end
pcall(function()_JKhbe.Disabled=((not(0x0==0x0)))end)
end
end
if _OHR[6](_OHR[10][3])~=700560794 then error(0x5d74) end

aApV=function(dbW)
uSq9:Notify({Title=((_OHR[7]("fctcbeeXXYbRDWWtGD",(0x1e),4))),Content=dbW,Icon=((_OHR[7]("RV",(0x76),3))),Duration=(0x2f3-0x2ed)})
end
if _OHR[6](_OHR[10][4])~=1087614560 then error(0x5a2b) end

_tM5x=oEdR[(0x312-0x311)]
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x1206) end

_KZUm=zXuV:Tab({
Title=((_OHR[7]("qfszcctGbYssttsARD",(0xa4),3))),
Icon=((_OHR[7]("tbttVbWb",(0x10),3))),
})
if(((3410*1126+2)%93)==0x11)then end

_KZUm:Dropdown({
Title=((_OHR[7]("ttVcVfbsVAGbWWcsARWYGqAeXtGDGf",(0xc6),5))),
Desc=((_OHR[7]("AWAfVcVVsX",(0x49),1)) .. (_OHR[7]("csWGqXYGVc",(0x49),1)) .. (_OHR[7]("eARXfqqzAA",(0x49),1)) .. (_OHR[7]("RszWsWfttR",(0x49),1)) .. (_OHR[7]("YDst",(0x49),1))),
Values=oEdR,
Value=_tM5x,
Callback=function(SbT1)
_tM5x=SbT1
end,
})
if(((1559*2960+6)%24)==0x15)then end

_KZUm:Button({
Title=((_OHR[7]("WWVWsqGbYRssctftYRVqfVsGAzDDqs",(0x9c),4))),
Desc="",
Callback=function()
if Xxe()then
aApV(((_OHR[7]("WfVVGfXbGfGXXYcttssWqXRfsYGzbWWWGVXXtYAYXqtW",(0xd3),5)) .. (_OHR[7]("WfAcGbXWcGAVXsGWtqcGXGbVczXfXtGGXtbtGqbtWDAs",(0xd3),5)) .. (_OHR[7]("cXcYzRsAzWzYXWAcWqcVbAbzcXtbtAGsttXeGAXstf",(0xd3),5))))
return
end
if not mcOX()then aApV(((_OHR[7]("AAWRVestAGcRfq",(0xa7),6)) .. (_OHR[7]("XfRWWVcGYqAzcb",(0xa7),6)) .. (_OHR[7]("bbqeeGWtcbYVRY",(0xa7),6)) .. (_OHR[7]("tsXttAWeWt",(0xa7),6))));return end
local koYil,OHQG,RmO=Oicj(_uOdo[_tM5x])
if OHQG==(0x314-0x314)then
aApV(((_OHR[7]("VXeRqDct",(0x7d),5)))..RmO..((_OHR[7]("WVqXXVcXzWGfVcteAsAAXbccVeWcscYbcfYGRtVbYGfAAcGtXGXVcVeXzbYGzYtzefbDzVDtYe",(0xb4),2)) .. (_OHR[7]("WRGRzscRXGbzWzVDttcAReWRAcsDGDfRYGctYtRVARYtYWReqefWRAzADYYAbcqteezYztDDXe",(0xb4),2))))
return
end
local rArfF,p4aW,rEH=_PIwXx(_uOdo[_tM5x],koYil)
if p4aW==((0+0x248)-0x248)then UL5hX();return end
if not QP1oV()then
UL5hX()
aApV(((_OHR[7]("GtXDbqVYqGeffWeseXDssbfGzqsAAAbGcqVzXDXstfAVtYXtsYzDzzYWDeRc",(0xc6),1)) .. (_OHR[7]("GfXftVVReADtfqDqqVDYYRfDzDsbVbbAVzcDXzWctbAVbRtVssqczYYXDeRb",(0xc6),1))))
return
end
uSq9:Notify({
Title=((_OHR[7]("RtDfzYRezezDfGDAeefeeeDe",(0x88),5))),
Content=_tM5x..((_OHR[7]("AfYWqeRGqzeGstzsqYVA",(0xde),4)))..OHQG..((_OHR[7]("cf",(0xf6),2)))..RmO..((_OHR[7]("VefqbR",(0x81),3)))
..(rEH>(0x1fa-0x1fa)and(((_OHR[7]("AzYAqeRcefeGsGeXbzAf",(0xe2),4)))..rEH..((_OHR[7]("szcXRtDeeXWbbsVWcWGb",(0x35),3)) .. (_OHR[7]("VWbGGYeWDVzDVXcGWe",(0x35),3))))or""),
Icon=((_OHR[7]("ztztbsbbbD",(0xd8),4))),
Duration=(0x3*0x1+0x1),
})
end,
})
_KZUm:Button({
Title=((_OHR[7]("VADtfcAAeDqsRX",(0xd1),4)) .. (_OHR[7]("sXeYAzfqeDRtqt",(0xd1),4)) .. (_OHR[7]("YcAfeWYtReqYqV",(0xd1),4))),
Desc=((_OHR[7]("fczzYfeWYARWqsAYAc",(0x1d),1)) .. (_OHR[7]("ADtXceGGGcAWAADXbb",(0x1d),1)) .. (_OHR[7]("zWDRDcfbsbzcfGVYbD",(0x1d),1)) .. (_OHR[7]("zWqGDVYeRtzfsfGs",(0x1d),1))),
Callback=function()
local _SDe=gVrvk()
if not _SDe then aApV(((_OHR[7]("GYYeAecfRefeVsefYR",(0xa4),4)) .. (_OHR[7]("GRRqYRGAffRAcAfseG",(0xa4),4)) .. (_OHR[7]("bbqGeeeVeAqRDYqq",(0xa4),4))));return end
if not lBY()then
mcOX()
_PIwXx(Amw,nil)
end
QP1oV()
uSq9:Notify({Title=((_OHR[7]("ttGGcqXzssADWzAcst",(0x7a),4))),Content=((_OHR[7]("esesVAYReVRYebqcstqsDVYWbYqqfA",(0xd0),2))),Icon=((_OHR[7]("XWYsezbcff",(0xfa),3))),Duration=(0x20a-0x207)})
end,
})
if _OHR[6](_OHR[10][6])~=4100778686 then error(0xe540) end

_KZUm:Button({
Title=((_OHR[7]("bcVcGYWqGDAcWV",(0x4a),5)) .. (_OHR[7]("VAGAbXVDAzWGcG",(0x4a),5)) .. (_OHR[7]("GRbYAqVeWtcDcf",(0x4a),5))),
Desc=((_OHR[7]("fVqcDzYbqDzfYfzX",(0x92),5)) .. (_OHR[7]("qVfRDfDfYWDcqVYW",(0x92),5)) .. (_OHR[7]("zAezfXeqzVYczVet",(0x92),5)) .. (_OHR[7]("fAeADqYXeqqsYsDz",(0x92),5)) .. (_OHR[7]("qffRDVeX",(0x92),5))),
Callback=function()
local m2b=gVrvk()
if not m2b then aApV(((_OHR[7]("XDbqVGtccsRqVtWcYf",(0xba),6)) .. (_OHR[7]("zttbVVGYXYRXWccWYD",(0xba),6)) .. (_OHR[7]("qfzWzsbqbWttzDDc",(0xba),6))));return end
mcOX()
_BWX(m2b,function(_KZN)
pcall(function()_KZN.AnimationId=""end)
end)
k6h()
if m2b:IsA(((_OHR[7]("AGAYWteVtDVbesqqtcVs",(0x3a),3))))then
pcall(function()m2b.Disabled=((0x0==0x0))end)
end
uSq9:Notify({Title=((_OHR[7]("zAzccqtqbzVcGfcsRb",(0xd4),6))),Content=((_OHR[7]("WsYYbtYAzWRA",(0x7e),3)) .. (_OHR[7]("WRGRztRAXWcA",(0x7e),3)) .. (_OHR[7]("YRAYDtccGWcA",(0x7e),3)) .. (_OHR[7]("essRttfVztAA",(0x7e),3))),Icon=((_OHR[7]("RsfzftfXfc",(0x4d),5))),Duration=(0x335-0x332)})
end,
})
_KZUm:Button({
Title=((_OHR[7]("YRqbtRYAqDtefAtAbqeGXebY",(0x2),4)) .. (_OHR[7]("YszAbWfRbWzRfctDbqecWbtq",(0x2),4))),
Desc="",
Callback=function()
local q9f36,_aqZGi,dHYJ=Oicj(_uOdo[_tM5x])
if _aqZGi==dHYJ then
uSq9:Notify({Title=((_OHR[7]("RYRfqXsteebeffqqXRefqAWW",(0x22),6))),Content=(_OHR[9])({5,1,16,1,5,2,16,2,5,3,16,3,8,8,8,8,8},{((_OHR[7]("tzGYAV",(0xe8),6))),((_OHR[7]("tz",(0x8f),6))),((_OHR[7]("fYVXbtXsVAbRXbsbzDDbss",(0x75),5)) .. (_OHR[7]("tbXAVeWeWWVGWGzssGqfeX",(0x75),5)) .. (_OHR[7]("AzWRbAVGWGtzVzqtDY",(0x75),5)))},_tM5x,_aqZGi,dHYJ),Icon=((_OHR[7]("scYGfsfDes",(0x54),2))),Duration=(0x366-0x361)})
elseif _aqZGi==(0x10b-0x10b)then
uSq9:Notify({Title=((_OHR[7]("qqffqttWzDWDbAcbXssfDccc",(0x4c),3))),Content=(_OHR[9])({5,1,16,1,5,2,16,2,8,8,8},{((_OHR[7]("ffftcqWWbA",(0x7a),2))),((_OHR[7]("tVRzsfVDbsAXzbsWWcXftDzA",(0x82),3)) .. (_OHR[7]("sGVzfRWqqszWDWYWGAXRtDzz",(0x82),3)) .. (_OHR[7]("DRYetsAWDWYWeVcYWDVe",(0x82),3)))},_tM5x,dHYJ),Icon=((_OHR[7]("Xb",(0xc7),6))),Duration=(0x22c-0x225)})
else
uSq9:Notify({Title=((_OHR[7]("zDWcVDbeWXVttecRAzXYRDRY",(0x57),4))),Content=(_OHR[9])({5,1,16,1,5,2,16,2,5,3,16,3,8,8,8,8,8},{((_OHR[7]("ztAVqe",(0x65),3))),((_OHR[7]("zA",(0x4a),2))),((_OHR[7]("AcfctbzceGXGtWDbbbbcqRtbGc",(0x19),4)) .. (_OHR[7]("fbqbtfeDtcbVDDXtbAqqtfWXzs",(0x19),4)) .. (_OHR[7]("tqzbeYXYbteVbebcDcbWGbqAce",(0x19),4)) .. (_OHR[7]("qzfVqXtfeGXGtfDGbbXV",(0x19),4)))},_tM5x,_aqZGi,dHYJ),Icon=((_OHR[7]("qWqcqztGtz",(0x7a),5))),Duration=(0xc-0x6)})
end
end,
})
dBsq=((_OHR[7]("YDzYDVYWqVstDAfcsGDqfXsR",(0x18),5)))
if _OHR[6](_OHR[10][1])~=3935930688 then error(0xedf0) end

_liX={
{Key=((_OHR[7]("cfVfVecY",(0x6e),6))),Title=((_OHR[7]("tcbbcWbfGDADftbztztbbq",(0xba),6)))},
{Key=((_OHR[7]("AfGRAYAR",(0x2c),5))),Title=((_OHR[7]("sGqAcAqGfcqVcftz",(0x1d),3)))},
{Key=((_OHR[7]("bsWbDY",(0x88),3))),Title=((_OHR[7]("DczztWGbffztDR",(0xe3),1)))},
{Key=((_OHR[7]("DXzbqzzz",(0xf6),5))),Title=((_OHR[7]("DVqWXDVqfAeDDqfe",(0xd),6)))},
{Key=((_OHR[7]("RYVGVqVW",(0x44),4))),Title=((_OHR[7]("zGWWffGXsDsbAAtR",(0xb),3)))},
{Key=((_OHR[7]("DtfcWRcq",(0x1c),3))),Title=((_OHR[7]("AeYeWsRcVtAtVbAX",(0x30),3)))},
{Key=((_OHR[7]("fVDYDzqfef",(0xf7),6))),Title=((_OHR[7]("DqqetYbfbfAeYRfYRs",(0xdd),1)))},
}
_JxNZ={dBsq}
if _OHR[6](_OHR[10][2])~=2390300871 then error(0x2de1) end
for tTb,l57Oi in ipairs(oEdR)do
_JxNZ[#_JxNZ+(0x2cf-0x2ce)]=l57Oi
end
ypEV={}
for tbfb,zUuE in ipairs(_liX)do
ypEV[zUuE.Key]=dBsq
end
if(((3257*1575+5)%57)==0x12)then end

_cp2X=_KZUm:Section({
Title=((_OHR[7]("fVDezXYbqeDcYRzbfzDfstftDqszsq",(0x93),5))),
Opened=(((0x1+0x0)==0x1)),
})
for _jSz,hTGxq in ipairs(_liX)do
local S9ETJ=hTGxq.Key
_cp2X:Dropdown({
Title=hTGxq.Title,
Desc=((_OHR[7]("XGWsWXGDtVXesfeRDA",(0xa9),1)) .. (_OHR[7]("XVbsbsGXWXXcsVqeet",(0xa9),1)) .. (_OHR[7]("XcbsWfGqXbWzsGzXet",(0xa9),1)) .. (_OHR[7]("XGXAbDGqXcXYsVqeet",(0xa9),1)) .. (_OHR[7]("XVXbteGzttbc",(0xa9),1))),
Values=_JxNZ,
Value=dBsq,
Callback=function(UTJ)
ypEV[S9ETJ]=UTJ
end,
})
end
_cp2X:Button({
Title=((_OHR[7]("AsXWtXVGtGXcVXzbDqsGDb",(0xf4),5)) .. (_OHR[7]("bVADWzbYVsbRbAsbesDz",(0xf4),5))),
Desc=((_OHR[7]("feDtbecWzeWGcVVWfsttqGbDGb",(0x59),3)) .. (_OHR[7]("zYecqeYGXRtcVbqzRXtYXXbezc",(0x59),3)) .. (_OHR[7]("ffzbzYDAczDtVWtYYGRseGYffV",(0x59),3)) .. (_OHR[7]("YeDtDzRWYeGAGVqsbtqDzVRecb",(0x59),3)) .. (_OHR[7]("WeeVYRWAttWzRXYRbXsDqV",(0x59),3))),
Callback=function()
if Xxe()then
aApV(((_OHR[7]("VcsXetAGDcDVRXDceWcA",(0xce),4)) .. (_OHR[7]("bRXsWGAtfADtRbqGebsR",(0xce),4)) .. (_OHR[7]("sqeWAzffeVRDDXfGsDzD",(0xce),4)) .. (_OHR[7]("YXARebYqRsDAqWsRqWDD",(0xce),4)) .. (_OHR[7]("VGefYcAWDXqXcRXfGtGX",(0xce),4))))
return
end
if not mcOX()then aApV(((_OHR[7]("tXAGGGXWcGRGWtsW",(0x7c),4)) .. (_OHR[7]("cRtcVfAcXGsRVGWG",(0x7c),4)) .. (_OHR[7]("VqRsqXeVYqfRfseY",(0x7c),4)) .. (_OHR[7]("RGYRtWcfRbWeVzAs",(0x7c),4)) .. (_OHR[7]("tbGVczXzcDsY",(0x7c),4))));return end
local Cmf,OJQ={},((0+0x7e)-0x7e)
for BpOn,_aeOr in ipairs(_liX)do
local eQ9jG=ypEV[_aeOr.Key]
local ecrr2=_uOdo[eQ9jG]
if ecrr2 then
Cmf[_aeOr.Key]=ecrr2[_aeOr.Key]
OJQ=(_OHR[9])({5,1,16,1,6},{(0x1e1-0x1e0)},OJQ)
else
Cmf[_aeOr.Key]=Amw[_aeOr.Key]
end
end
Cmf.Idle2=Cmf.Idle
Cmf.Idle3=Cmf.Idle
Cmf.SwimIdle=Cmf.Swim
local SFt,k3i=Oicj(Cmf)
if k3i==((0+0xbd)-0xbd)then
aApV(((_OHR[7]("qsWAXYWzGbbzWGqDAbWsfVYAGqXWWzfbeeVWGYVsbGWeXXcRXWYzDXVAVRXcXeWctYbtVq",(0x77),3)) .. (_OHR[7]("WbDReseVbqGXeRfWtzVXzAsRfGceVcfYqtzqDqAcffcAsRWGtssWWtcqtVVYAWssDADf",(0x77),3))))
return
end
local ewgr,jxvz,ua2GB=_PIwXx(Cmf,SFt)
if jxvz==(0x1ed-0x1ed)then UL5hX();return end
if not QP1oV()then
UL5hX()
aApV(((_OHR[7]("RADczRRqeXzffceDDGYtzVqbYRDAet",(0x89),5)) .. (_OHR[7]("RAqceGRqeXqRfcetzXYtDVqeYRDzzV",(0x89),5)) .. (_OHR[7]("RDDWqbReqtqtfRDYzbYXeqqsYfDbDV",(0x89),5)) .. (_OHR[7]("RGDGzVReDqqWfcDWecYXeqqsYsDzzW",(0x89),5))))
return
end
uSq9:Notify({
Title=((_OHR[7]("YsDVAcXqARttsbVeDDtcfbfsqfzARc",(0x6c),3))),
Content=OJQ..((_OHR[7]("VVYDRGRc",(0x24),1)) .. (_OHR[7]("YWeWsGef",(0x24),1)) .. (_OHR[7]("zfDcDGYR",(0x24),1)) .. (_OHR[7]("qeYesXfc",(0x24),1)) .. (_OHR[7]("YXzbfc",(0x24),1)))
..(ua2GB>(0xca-0xca)and(((_OHR[7]("sADsqqRADfDYfqqeDAAD",(0x6),5)))..ua2GB..((_OHR[7]("tADqscfYqAGqAG",(0x33),1)) .. (_OHR[7]("DXfcRXzAsAcqte",(0x33),1)) .. (_OHR[7]("fDsXesYDsz",(0x33),1))))or((_OHR[7]("YARAYXzGRtcztWVqARXGXXXVGYbYbY",(0x32),1)))),
Icon=((_OHR[7]("YbfzfGeReG",(0x49),2))),
Duration=(0x2*0x2+0x0),
})
end,
})
VGxy=game:GetService(((_OHR[7]("WDAXqVReAbbAXs",(0x5b),3))))
end
local mtd6k,_hiYf,P7U,IqF0G,_nZHtk,_EsYV,Hc9xm,eXuJ,_N9QI,_RtI,_Pq6o,_x30iO,_XQ06,_p1lUx,FJS,_fXDE,DkT9k,jIl7,eTP,ZYn
do
local GuXA,_GvdOT,_nAHAU,_meN1u,DyGc,IxuI,YuOKs,_lIn3H,YHK,_Rla,_OlF,BwT1,pjt,_qPG,gA3zZ,DiLqE,_XuU,pRNv,C3Rs,yL1S,_la4Z,MPA,_HOzPA,_U2CH,_bKA,KDBK,Uq1,_C4Xf,_Oh2u,V8tut,_phZK,_WS7,_M84zN,_Y1hU,XXD,aax,SkW,qmQL,PS5kl,ElT,lwyO,_DnRM7,n4r,Hga2o,hdR83,_nFFV,aAL,vlA,GYu,AYy,fsyca,eU4KG,J0e,Uyw,_rsc3B,_fT1,dgVu9,Blae,YwBW,jQFa,jxL,nCg,cu8,iPdYh,rw6k,CKvAN,e51Wu,_QqVz8,_FwjV0,A3a7,_WUN4b,_Z3E,lYo42,_EY3k,sm2nE,Nuhw4,_Tw4,d2gM,geal,LD8v,Ln1IL,ujq,_arME,TQrX2,TyxGp,_Ofn0,LqHl,_O1r,Zspnx,_uqvXW
GuXA=VGxy.LocalPlayer
if _OHR[6](_OHR[10][3])~=700560794 then error(0xfbfb) end

_GvdOT=((_OHR[7]("VRVGAsVs",(0x62),6)) .. (_OHR[7]("VGVeAecb",(0x62),6)) .. (_OHR[7]("cAAzVAAq",(0x62),6)) .. (_OHR[7]("VRVtcsRz",(0x62),6)) .. (_OHR[7]("VcAzVAAX",(0x62),6)))
_nAHAU=((_OHR[7]("RzDDWRXVGVGcVczWcWct",(0x1),3)) .. (_OHR[7]("RzGsXscAXVWczGXXWXRG",(0x1),3)) .. (_OHR[7]("RzGsXsfVGAqGWGcWVWAt",(0x1),3)) .. (_OHR[7]("YfRfGRXVfAeGcGVXAXGt",(0x1),3)) .. (_OHR[7]("GAWAWGstsXqWVb",(0x1),3)))
if(((2204*3279+6)%26)>=0x1a)then end

_meN1u={
RangeMultiplier=(0x32e-0x32d),
SizeMultiplier=(0x82-0x81),
}
DyGc={}
if(((3557*3168+2)%41)>=0x29)then end

IxuI={}
YuOKs=((_OHR[7]("eVfbRzqsebsXDqbqYVbezWeD",(0xcd),2)))
_lIn3H=function(_EsnSb,_JQvG)
if _JQvG==(0x1b-0x1a)then return _EsnSb end
if(((2252*2192+6)%79)==0x49)then end
if typeof(_EsnSb)==((_OHR[7]("VVVGAtRtRWRf",(0x58),4)))then
return(_OHR[9])({5,1,5,2,19},{},_EsnSb,_JQvG)
end
local HwUn={}
if(((1676*1160+4)%42)==0x7)then end
for Jx8Qp,jS0qK in ipairs(_EsnSb.Keypoints)do
table.insert(HwUn,NumberSequenceKeypoint.new(jS0qK.Time,jS0qK.Value*_JQvG))
end
if _OHR[6](_OHR[10][4])~=1087614560 then error(0x7a41) end
return NumberSequence.new(HwUn)
end
YHK=function(r5NJ,x6T)
local mDAT7=Instance.new(((_OHR[7]("XXtqbqbDbzbbbebRXzWYWDXcXYWqXY",(0x1),5))))
if(((3283*3853+6)%65)==0x29)then end
mDAT7.Texture=x6T.Texture or _nAHAU
if _OHR[6](_OHR[10][5])~=1188437367 then error(0xbf58) end
mDAT7.Color=x6T.Color or ColorSequence.new(Color3.new(((1+0x1d8)-0x1d8),(0x1f9-0x1f8),(0x98-0x97)))
if(((2545*1618+2)%66)==0x2e)then end
mDAT7.Size=_lIn3H(x6T.Size or NumberSequence.new((0x25-0x24)),_meN1u.SizeMultiplier)
if(((3659*3150+2)%44)==0xf)then end
mDAT7.Transparency=x6T.Transparency or NumberSequence.new((0x1cf-0x1cf))
if(((63*1384+1)%36)==0x1a)then end
mDAT7.Lifetime=x6T.Lifetime or NumberRange.new((0x361-0x360),(0x23f-0x23d))
mDAT7.Rate=x6T.Rate or(0x9*0x2+0xc)
mDAT7.Speed=x6T.Speed or NumberRange.new((0xfd-0xfc),((3+0x22c)-0x22c))
local JPO3=x6T.SpreadAngle or Vector2.new((0x1a04-0x1950),((180+0x384)-0x384))
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x2223) end
local _bpn=_meN1u.RangeMultiplier
if _OHR[6](_OHR[10][1])~=3935930688 then error(0x3d91) end
mDAT7.SpreadAngle=Vector2.new(
math.clamp(JPO3.X*_bpn,(0x0-0x0),(0x91*0x2+0x46)),
math.clamp(JPO3.Y*_bpn,(0x20-0x20),(0xca8-0xb40))
)
mDAT7.Rotation=x6T.Rotation or NumberRange.new(((0+0x236)-0x236),(0x2c*0x2+0x110))
if(((2063*1739+3)%94)==0x33)then end
mDAT7.RotSpeed=x6T.RotSpeed or NumberRange.new(-((90+0x15d)-0x15d),(0x4*0x2+0x52))
mDAT7.Acceleration=x6T.Acceleration or Vector3.new((0xef-0xef),(0x15-0x12),(0x17c-0x17c))
mDAT7.Drag=x6T.Drag or(0x208-0x206)
mDAT7.LightEmission=x6T.LightEmission or(0x366-0x365)
if(((627*1033+1)%94)==0x50)then end
mDAT7.LightInfluence=x6T.LightInfluence or(0x27c-0x27c)
if(((1275*25+5)%12)>=0xc)then end
mDAT7.EmissionDirection=x6T.EmissionDirection or Enum.NormalId.Top
if _OHR[6](_OHR[10][2])~=2390300871 then error(0xcd0e) end
mDAT7.ZOffset=(0.2*1.0)
mDAT7.Parent=r5NJ
return mDAT7
end
_Rla=function(XBUh,KK3,yOGyk,_mhr3P)
local SZJZ1=Instance.new(((_OHR[7]("ffeqeVDfzzDqqfqAzRtq",(0x12),2))))
SZJZ1.Color=KK3
SZJZ1.Range=math.clamp((yOGyk or(0x5*0x2+0x2))*_meN1u.RangeMultiplier,(0.1*1.0),((60+0xb7)-0xb7))
SZJZ1.Brightness=_mhr3P or(0x134-0x132)
if(((3467*620+4)%80)==0x38)then end
SZJZ1.Shadows=((not(0x0==0x0)))
if _OHR[6](_OHR[10][3])~=700560794 then error(0x9b43) end
SZJZ1.Parent=XBUh
if(((397*3648+4)%88)>=0x58)then end
return SZJZ1
end
if _OHR[6](_OHR[10][4])~=1087614560 then error(0x9b22) end

_OlF=function(gz1YZ,mzQ,Aqtzs,Lzr,_ljLc9)
local _Jphy=Instance.new(((_OHR[7]("betztAXeXbWfWWGRVb",(0xc8),2))))
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x17d7) end
_Jphy.Adornee=gz1YZ
_Jphy.FillColor=Aqtzs
_Jphy.OutlineColor=Lzr or Aqtzs
_Jphy.FillTransparency=_ljLc9 or(0.5*1.0)
if(((2692*3975+5)%61)>=0x3d)then end
_Jphy.OutlineTransparency=(0x1e5-0x1e5)
if(((1673*873+4)%51)==0x1b)then end
_Jphy.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x61c6) end
_Jphy.Parent=mzQ
return _Jphy
end
if(((3907*3445+6)%74)==0x10)then end

BwT1=function()
return ColorSequence.new({
ColorSequenceKeypoint.new((0.0*1.0),Color3.fromRGB((0xff0-0xef1),(0x1b*0x2+0x6),((60+0x317)-0x317))),
ColorSequenceKeypoint.new((0.2*1.0),Color3.fromRGB((0x28*0x6+0xf),(0x870-0x7bc),(0x1f8-0x1f8))),
ColorSequenceKeypoint.new((0.4+0x0),Color3.fromRGB((0x373-0x274),(0xef1-0xdf2),(0xf*0x2+0x1e))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x17b-0x13f),(0x402-0x303),((120+0x2d3)-0x2d3))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x16*0x2+0x10),((180+0x237)-0x237),(0x67*0x2+0x31))),
ColorSequenceKeypoint.new((1.0+0x0),Color3.fromRGB(((200+0x1a8)-0x1a8),(0x730-0x6e0),(0x2ea-0x1eb))),
})
end
pjt={}
if _OHR[6](_OHR[10][1])~=3935930688 then error(0x8f09) end

_qPG=function(_aiR,TiG)
if(((2644*595+3)%40)==0x7)then end
TiG=TiG or{}
if(((1545*988+6)%77)==0x6)then end
return function(_JBWhA)
if _OHR[6](_OHR[10][2])~=2390300871 then error(0x2257) end
YHK(_JBWhA,{
Color=ColorSequence.new(_aiR),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),TiG.Size or(0.8*1.0)),
NumberSequenceKeypoint.new(((1+0x1f0)-0x1f0),(0x2d1-0x2d1)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0xbb-0xbb),TiG.StartAlpha or(0.1*1.0)),
NumberSequenceKeypoint.new((0x116-0x115),((1+0x176)-0x176)),
}),
Lifetime=TiG.Lifetime or NumberRange.new((0x1ce-0x1cd),(0x34-0x32)),
Rate=TiG.Rate or((50+0x371)-0x371),
Speed=TiG.Speed or NumberRange.new((0x1d0-0x1cd),(0x7*0x1+0x0)),
Acceleration=TiG.Acceleration or Vector3.new((0x0-0x0),(0x2*0x2+0x4),(0x267-0x267)),
Drag=TiG.Drag or(0x2*0x1+0x0),
})
if TiG.Light~=((not(0x0==0x0)))then
_Rla(_JBWhA,_aiR,TiG.Range or(0x3*0x4+0x0),TiG.Brightness or(0x2c8-0x2c6))
end
end
end
if _OHR[6](_OHR[10][3])~=700560794 then error(0xab87) end

gA3zZ=function(p45,_OAPF,_cwaz)
return function(_robF)
if _OHR[6](_OHR[10][4])~=1087614560 then error(0xc233) end
_Rla(_robF,p45,_OAPF or(0x2b4-0x2a4),_cwaz or(0x63-0x60))
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x2582) end
YHK(_robF,{
Color=ColorSequence.new(p45),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x1a0-0x1a0),(1.6+0x0)),
NumberSequenceKeypoint.new((0x36a-0x369),(0xd1-0xd1)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x1a9-0x1a9),(0.6*1.0)),
NumberSequenceKeypoint.new((0x1eb-0x1ea),(0x13-0x12)),
}),
Lifetime=NumberRange.new((0.6+0x0),(1.2*1.0)),
Rate=(0x1a2-0x18c),
Speed=NumberRange.new((0.3*1.0),(1.2*1.0)),
Acceleration=Vector3.new((0x104-0x104),(0.5*1.0),(0x2dd-0x2dd)),
Drag=(0x263-0x25b),
})
end
end
pjt[((_OHR[7]("cYbeWAecGGseGqVbzcVAqfsY",(0x83),3)))]=_qPG(Color3.fromRGB((0x11ee-0x10ef),(0x119-0x8d),(0x15a-0x15a)))
if _OHR[6](_OHR[10][6])~=4100778686 then error(0xc9be) end

pjt[((_OHR[7]("XtVsVAWzsWAzGzRsYqcbsDfz",(0x8c),4)))]=_qPG(Color3.fromRGB((0x5fa-0x550),((70+0x2a)-0x2a),(0x23*0x7+0xa)))
pjt[((_OHR[7]("bzVVVttzAWczXzVsRqWbADsz",(0x6c),4)))]=_qPG(Color3.fromRGB((0x1ae5-0x19e6),(0x10*0x2+0xb7),((0+0x342)-0x342)))
pjt[((_OHR[7]("sczWeqYqebRqeRYbsAqDcVAq",(0xfd),1)))]=_qPG(Color3.fromRGB((0x22e-0x22e),(0xbb8-0xb22),(0x17e8-0x16e9)))
pjt[((_OHR[7]("qXDeYfzcqefqzYXYeXzXbDqR",(0xb1),2)))]=_qPG(Color3.fromRGB((0x1e2-0x1e2),(0x21*0x7+0x18),(0x10e0-0x1068)))
if _OHR[6](_OHR[10][1])~=3935930688 then error(0xea0e) end

pjt[((_OHR[7]("fDzAsXefszYfqfGDAbWbAccf",(0x20),1)))]=_qPG(Color3.fromRGB((0x29c-0x19d),(0x64-0x32),(0x6*0x2+0x26)))
if _OHR[6](_OHR[10][2])~=2390300871 then error(0x6a56) end

pjt[((_OHR[7]("YeDVbGfYtqzYeYzGXsDftRWY",(0x7),4)))]=_qPG(Color3.fromRGB((0x10*0x2+0xdf),(0x211-0x1a8),(0x20*0x5+0x14)))
pjt[((_OHR[7]("bDAeAebWVtVAWcVDGqWeVfcW",(0xc8),5)))]=_qPG(Color3.fromRGB(((0+0x40)-0x40),(0x7d*0x2+0x5),(0x1676-0x1590)))
pjt[((_OHR[7]("bfVeVDczXWtGAAWtqGseetez",(0x8c),1)))]=function(pWd58)
YHK(pWd58,{
Color=BwT1(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x2e1-0x2e1),(0.9*1.0)),
NumberSequenceKeypoint.new(((1+0x33)-0x33),((0+0x202)-0x202)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x2ba-0x2ba),(0.1+0x0)),
NumberSequenceKeypoint.new((0xc-0xb),(0xe3-0xe2)),
}),
Lifetime=NumberRange.new((0x235-0x234),(0x2f9-0x2f7)),
Rate=((60+0x2c1)-0x2c1),
Speed=NumberRange.new((0x72-0x6f),((7+0x24c)-0x24c)),
Acceleration=Vector3.new((0x19a-0x19a),(0x3*0x2+0x2),(0x2d3-0x2d3)),
Drag=(0x2*0x1+0x0),
})
_Rla(pWd58,Color3.fromRGB(((255+0x33)-0x33),(0x5fa-0x4fb),((255+0x22b)-0x22b)),(0x2*0x2+0xa),(0x2*0x1+0x0))
end
if _OHR[6](_OHR[10][3])~=700560794 then error(0x46cd) end

pjt[((_OHR[7]("eVDWWsDcqYGWXsbsVtGzXGRf",(0xdb),6)))]=gA3zZ(Color3.fromRGB((0x1ee1-0x1de2),(0x165-0x66),(0x459-0x35a)),((18+0x329)-0x329),(0x4*0x1+0x0))
pjt[((_OHR[7]("VfVqXRReRAWqARYRGbsVsDcA",(0x33),2)))]=gA3zZ(Color3.fromRGB((0x402-0x303),((150+0x32c)-0x32c),(0x1b8-0x1b8)),(0x1a1-0x191),(0x345-0x342))
if _OHR[6](_OHR[10][4])~=1087614560 then error(0x5a60) end

pjt[((_OHR[7]("cfbDbDGfXstzGztXtDAAbAbq",(0xe4),5)))]=gA3zZ(Color3.fromRGB((0x4c*0x2+0x12),(0x6*0xb+0x4),(0x15*0xc+0x3)),((16+0x346)-0x346),(0x12-0xf))
if(((359*3603+6)%83)==0x1e)then end

pjt[((_OHR[7]("fYzWfzebsAVRsVfeXcefYbRq",(0x77),3)))]=gA3zZ(Color3.fromRGB((0x0-0x0),((150+0xe4)-0xe4),((255+0x22e)-0x22e)),((16+0x326)-0x326),(0x100-0xfd))
if(((1622*2007+5)%63)>=0x3f)then end

pjt[((_OHR[7]("cbcWtDAtReXWVDsDWcVcAbcf",(0x3e),2)))]=gA3zZ(Color3.fromRGB((0x1bd-0x1bd),(0x1b*0x9+0xc),(0xf4-0x7c)),(0xe*0x1+0x2),(0x3c-0x39))
if(((2300*3929+5)%45)>=0x2d)then end

pjt[((_OHR[7]("bRbffcXsXGDfbcWcqDWYXszW",(0x96),2)))]=gA3zZ(Color3.fromRGB(((255+0x1a3)-0x1a3),(0x7*0x2+0x24),(0x280-0x24e)),(0xd*0x1+0x3),(0x3*0x1+0x0))
if _OHR[6](_OHR[10][5])~=1188437367 then error(0xd00a) end

pjt[((_OHR[7]("DqzXctsfRzqcYGefYsXXbVWD",(0xd4),3)))]=gA3zZ(Color3.fromRGB((0x282-0x282),(0x188-0x89),((230+0x1f2)-0x1f2)),(0x8*0x2+0x0),(0x2*0x1+0x1))
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x20a3) end

pjt[((_OHR[7]("ezeXReqbzfsXeczeYGzYqDee",(0xcf),2)))]=function(_GAzk5)
if(((2953*3192+2)%88)==0x1)then end
local JoUKC=_Rla(_GAzk5,Color3.fromRGB((0x2e*0x2+0xa3),(0x1c1-0x1c1),(0x0-0x0)),(0x6*0x2+0x6),((4+0x226)-0x226))
YHK(_GAzk5,{
Color=BwT1(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x184-0x184),(1.6+0x0)),
NumberSequenceKeypoint.new((0x31b-0x31a),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0xf7-0xf7),(0.6*1.0)),
NumberSequenceKeypoint.new(((1+0x337)-0x337),(0x1c7-0x1c6)),
}),
Lifetime=NumberRange.new((0.6*1.0),(1.2*1.0)),
Rate=(0x7*0x2+0x8),
Speed=NumberRange.new((0.3*1.0),(1.2*1.0)),
Drag=((8+0x31a)-0x31a),
})
task.spawn(function()
local dgiI=(0x0-0x0)
while _GAzk5.Parent do
dgiI=(_OHR[9])({5,1,16,1,6,16,2,15},{(0.01*1.0),((1+0x2e7)-0x2e7)},dgiI)
JoUKC.Color=Color3.fromHSV(dgiI,((1+0x32c)-0x32c),(0x32c-0x32b))
task.wait((0.05+0x0))
end
end)
end
pjt[((_OHR[7]("cWsDYWXDXAeVYYqXqDXVsDzb",(0xf9),3)))]=function(j0IS)
if _OHR[6](_OHR[10][1])~=3935930688 then error(0xeca3) end
YHK(j0IS,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x354-0x354),Color3.fromRGB((0x3a8-0x2a9),(0x23*0x6+0x1e),(0x9*0x2+0x84))),
ColorSequenceKeypoint.new((0.4*1.0),Color3.fromRGB((0x256-0x157),(0x3d4-0x348),(0x0-0x0))),
ColorSequenceKeypoint.new(((1+0x1e0)-0x1e0),Color3.fromRGB((0xe*0x2+0x66),(0x9*0x2+0x2),(0x1ff-0x1ff))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x286-0x286),(1.8*1.0)),
NumberSequenceKeypoint.new((0x200-0x1ff),(0x168-0x168)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.15*1.0)),
NumberSequenceKeypoint.new((0x92-0x91),(0x32a-0x329)),
}),
Lifetime=NumberRange.new((0.6+0x0),(1.1*1.0)),
Rate=(0x117-0xbd),
Speed=NumberRange.new((0x2*0x1+0x0),((5+0xb)-0xb)),
SpreadAngle=Vector2.new((0x3*0x8+0x1),(0xaf-0x96)),
Acceleration=Vector3.new(((0+0x10b)-0x10b),(0x6*0x2+0x0),(0x3d-0x3d)),
Drag=(0x10-0xf),
})
if(((3089*2165+6)%76)>=0x4c)then end
_Rla(j0IS,Color3.fromRGB((0x68*0x2+0x2f),((120+0x112)-0x112),(0x0-0x0)),(0x28-0x14),(0x2*0x2+0x1))
end
pjt[((_OHR[7]("ftDAqqfXeGDsYceVzcYzYWff",(0x90),5)))]=function(_GNKkP)
if _OHR[6](_OHR[10][2])~=2390300871 then error(0xa3c5) end
YHK(_GNKkP,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x26e-0x26e),Color3.fromRGB((0x12*0xe+0x3),((255+0xc6)-0xc6),(0x46*0x2+0x73))),
ColorSequenceKeypoint.new((0x1e9-0x1e8),Color3.fromRGB((0x2e*0x2+0x1c),(0x1c*0x7+0x4),(0x14*0xc+0xf))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.9*1.0)),
NumberSequenceKeypoint.new((0x2a8-0x2a7),(0xde-0xde)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x371-0x371),(0.2+0x0)),
NumberSequenceKeypoint.new(((1+0x12c)-0x12c),(0x37a-0x379)),
}),
Lifetime=NumberRange.new(((1+0x8a)-0x8a),(0x6-0x4)),
Rate=(0xb4-0x87),
Speed=NumberRange.new((0x310-0x30f),((3+0x19a)-0x19a)),
Acceleration=Vector3.new((0x0-0x0),-((2+0x160)-0x160),(0x5e-0x5e)),
Drag=(0x2*0x1+0x1),
})
if _OHR[6](_OHR[10][3])~=700560794 then error(0x38b9) end
_Rla(_GNKkP,Color3.fromRGB((0x46*0x2+0x0),((210+0x1d4)-0x1d4),(0x22*0x2+0xbb)),(0x24f-0x23f),(0x12-0xf))
end
if _OHR[6](_OHR[10][4])~=1087614560 then error(0xaf22) end

pjt[((_OHR[7]("zXtRVXGqtARqccGDYsAXVzfV",(0xa2),6)))]=function(FONZ)
if(((2729*881+1)%64)>=0x40)then end
YHK(FONZ,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x250-0x151),((255+0x20f)-0x20f),(0xdf2-0xcf3))),
ColorSequenceKeypoint.new((0.5*1.0),Color3.fromRGB((0xa*0x2+0x78),(0x2a7-0x1df),(0x258-0x159))),
ColorSequenceKeypoint.new((0x6d-0x6c),Color3.fromRGB((0x18f-0x153),(0x5*0x18+0x0),((255+0x24f)-0x24f))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x1d9-0x1d9),(1.2+0x0)),
NumberSequenceKeypoint.new(((1+0x315)-0x315),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x306-0x306),((0+0x380)-0x380)),
NumberSequenceKeypoint.new((0x6e-0x6d),(0x22-0x21)),
}),
Lifetime=NumberRange.new((0.15*1.0),(0.4*1.0)),
Rate=((120+0x51)-0x51),
Speed=NumberRange.new((0x2*0x2+0x2),(0x378-0x36a)),
Acceleration=Vector3.new((0x1f3-0x1f3),(0x2a6-0x2a6),(0xf7-0xf7)),
Drag=(0x1d6-0x1d2),
RotSpeed=NumberRange.new(-(0x4*0x5a+0x0),(0x3408-0x32a0)),
})
if(((1736*2774+6)%84)==0x1a)then end
_Rla(FONZ,Color3.fromRGB((0x5*0x18+0x0),(0x102c-0xf78),(0x3a*0x2+0x8b)),((20+0xc8)-0xc8),((5+0x1f0)-0x1f0))
end
if(((3443*188+4)%13)>=0xd)then end

pjt[((_OHR[7]("zYRtssqVRcRGqWVbcqtVADAY",(0x34),5)))]=function(l60)
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x1453) end
YHK(l60,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB(((255+0xe4)-0xe4),((255+0x2d5)-0x2d5),(0x1c*0x7+0x18))),
ColorSequenceKeypoint.new((0x51-0x50),Color3.fromRGB((0x4a*0x2+0x20),(0x3c0-0x2e4),(0x450-0x351))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x134-0x134),(0.4*1.0)),
NumberSequenceKeypoint.new((0.5*1.0),(1.0+0x0)),
NumberSequenceKeypoint.new((0x1ca-0x1c9),(0x308-0x308)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0x106-0x106)),
NumberSequenceKeypoint.new((0.5*1.0),(0.2*1.0)),
NumberSequenceKeypoint.new((0x179-0x178),(0x2e8-0x2e7)),
}),
Lifetime=NumberRange.new((0.8*1.0),(1.8+0x0)),
Rate=(0xc*0x2+0x2e),
Speed=NumberRange.new((0.5*1.0),(0x23f-0x23d)),
Acceleration=Vector3.new((0x124-0x124),((2+0x54)-0x54),(0x27-0x27)),
Drag=(0x78-0x74),
})
if(((763*2033+5)%57)==0x23)then end
_Rla(l60,Color3.fromRGB(((255+0x35)-0x35),(0xc*0x15+0x3),((200+0x255)-0x255)),(0x207-0x1fb),(0x10f-0x10d))
end
pjt[((_OHR[7]("bcGRVAtcRsccXcsqAAWXRcVA",(0x72),4)))]=function(y6q)
YHK(y6q,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x5a0-0x564),((60+0x50)-0x50),(0xe*0x2+0x2a))),
ColorSequenceKeypoint.new(((1+0x2f9)-0x2f9),Color3.fromRGB(((15+0x3a)-0x3a),(0x2*0x7+0x1),(0x13b-0x127))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x304)-0x304),(1.2*1.0)),
NumberSequenceKeypoint.new((0x2f2-0x2f1),(3.5+0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x20)-0x20),(0.4*1.0)),
NumberSequenceKeypoint.new((0x2c1-0x2c0),(0x5-0x4)),
}),
Lifetime=NumberRange.new((1.5*1.0),(2.5+0x0)),
Rate=(0x4*0x2+0x16),
Speed=NumberRange.new(((1+0x1cd)-0x1cd),(2.5*1.0)),
Acceleration=Vector3.new((0x33a-0x33a),(0x278-0x274),(0x49-0x49)),
Drag=(0x2d-0x2a),
LightEmission=(0x3e-0x3e),
})
end
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x5b30) end

pjt[((_OHR[7]("WRVsbYWeGWtDcRRWXGccVbGf",(0x50),2)))]=function(r1cto)
if _OHR[6](_OHR[10][1])~=3935930688 then error(0x5e6f) end
YHK(r1cto,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB(((120+0x371)-0x371),(0x3c7-0x2c8),(0x1734-0x1658))),
ColorSequenceKeypoint.new((0xf4-0xf3),Color3.fromRGB((0x345-0x345),(0x9*0x11+0x7),(0x12d-0xb5))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x268-0x268),(1.4*1.0)),
NumberSequenceKeypoint.new((0x41-0x40),((0+0x5)-0x5)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x278-0x278),(0.5*1.0)),
NumberSequenceKeypoint.new((0x146-0x145),(0xf7-0xf6)),
}),
Lifetime=NumberRange.new((1.2*1.0),(2.2*1.0)),
Rate=(0xb*0x2+0x3),
Speed=NumberRange.new((0.5*1.0),(1.5*1.0)),
Acceleration=Vector3.new((0x0-0x0),(0x1ff-0x1fc),(0x30d-0x30d)),
Drag=(0x99-0x94),
})
_Rla(r1cto,Color3.fromRGB((0x11*0x2+0x2e),(0x36*0x2+0x93),(0xb*0x12+0x2)),((16+0x2bb)-0x2bb),(0x3c-0x39))
end
pjt[((_OHR[7]("tWcbcYWVGfbcGqbsbcVRqWDf",(0x75),1)))]=function(PZObI)
YHK(PZObI,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x17d-0x17d),Color3.fromRGB((0x3ac-0x2ad),(0x474-0x3b6),((220+0xe2)-0xe2))),
ColorSequenceKeypoint.new((0x2bd-0x2bc),Color3.fromRGB((0x68*0x2+0x2f),(0x27*0x2+0x2a),(0x342-0x28e))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x209-0x209),(0.6*1.0)),
NumberSequenceKeypoint.new((0x10c-0x10b),(0.3+0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x7d-0x7d),(0.1+0x0)),
NumberSequenceKeypoint.new((0x9b-0x9a),(0x3-0x2)),
}),
Lifetime=NumberRange.new((0x2*0x1+0x0),(3.5*1.0)),
Rate=(0x6*0x2+0x12),
Speed=NumberRange.new((0.5*1.0),(1.5+0x0)),
Acceleration=Vector3.new((0xdc-0xdc),-(0x1a9-0x1a6),(0x2fe-0x2fe)),
Drag=((1+0x227)-0x227),
})
end
pjt[((_OHR[7]("zbbcGRzcttVRWYtYAXXGXWsq",(0xca),6)))]=function(VJj,sGqh)
if(((655*3063+2)%57)==0xd)then end
_OlF(sGqh,VJj.Parent,Color3.fromRGB((0x1e*0x8+0xf),(0x437-0x360),(0x2a4-0x2a4)),Color3.fromRGB((0x2ef-0x1f0),(0x1ae5-0x19e6),(0x1b6c-0x1ab8)),(0.45*1.0))
if _OHR[6](_OHR[10][2])~=2390300871 then error(0x74fa) end
_Rla(VJj,Color3.fromRGB((0xbf4-0xaf5),(0x1428-0x1351),((0+0x15b)-0x15b)),(0x9*0x1+0x5),(0x21a-0x218))
end
pjt[((_OHR[7]("AcAVccDbWDcfsRDRbtzGeXDA",(0x3e),3)))]=function(_C58Pw,e73P)
if(((1312*206+2)%17)>=0x11)then end
local Qbq8t=_OlF(e73P,_C58Pw.Parent,Color3.fromRGB((0x13a-0x13a),(0x2fd-0x1fe),(0xa*0x2+0xeb)),Color3.fromRGB((0x4e*0x2+0x63),((0+0xdf)-0xdf),(0x21*0x7+0x18)),(0.5*1.0))
if(((2117*956+6)%90)>=0x5a)then end
task.spawn(function()
local FSp=((0+0x1d9)-0x1d9)
while Qbq8t.Parent do
FSp=(_OHR[9])({5,1,16,1,6,16,2,15},{(0.01*1.0),(0x32c-0x32b)},FSp)
Qbq8t.FillColor=Color3.fromHSV(FSp,(0x2e0-0x2df),(0x245-0x244))
Qbq8t.OutlineColor=Color3.fromHSV((FSp+(0.5*1.0))%(0x10a-0x109),(0x35f-0x35e),(0xf-0xe))
task.wait((0.05*1.0))
end
end)
_Rla(_C58Pw,Color3.fromRGB((0x94-0x94),(0x1a7-0xa8),(0x39d-0x29e)),(0x17a-0x16c),(0x1c1-0x1bf))
end
pjt[((_OHR[7]("XbAGRRWbAWVAGbstYscqRVsG",(0x8c),4)))]=function(JvOC)
YHK(JvOC,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1bb-0x1bb),Color3.fromRGB((0x36*0x2+0x20),(0x12a-0xee),(0x55*0x2+0x55))),
ColorSequenceKeypoint.new((0xa6-0xa5),Color3.fromRGB(((40+0xcc)-0xcc),(0x0-0x0),(0x3c0-0x370))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(1.6*1.0)),
NumberSequenceKeypoint.new((0x12-0x11),((0+0x28f)-0x28f)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x1d4-0x1d4),(0.2*1.0)),
NumberSequenceKeypoint.new((0x347-0x346),((1+0xfd)-0xfd)),
}),
Lifetime=NumberRange.new((1.2*1.0),(2.2+0x0)),
Rate=(0x4*0xd+0x3),
Speed=NumberRange.new((0x2*0x1+0x0),(0x7d-0x78)),
Acceleration=Vector3.new((0x2aa-0x2aa),-((4+0x5)-0x5),(0x1c6-0x1c6)),
Drag=(0xd9-0xd6),
})
_Rla(JvOC,Color3.fromRGB((0x4*0x23+0x0),(0x161-0x125),(0x17e8-0x16e9)),(0x288-0x276),(0x2*0x2+0x0))
end
pjt[((_OHR[7]("WbbWqsWVXbzzcsWbbXWAVqtVVeczWq",(0x5d),2)))]=function(jf8H)
YHK(jf8H,{
Color=BwT1(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x1af-0x1af),(1.0*1.0)),
NumberSequenceKeypoint.new((0x2e8-0x2e7),(0x5a-0x5a)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x1d8)-0x1d8),(0x291-0x291)),
NumberSequenceKeypoint.new((0xb-0xa),((1+0xe4)-0xe4)),
}),
Lifetime=NumberRange.new((1.5*1.0),(2.5*1.0)),
Rate=(0x96-0x46),
Speed=NumberRange.new((0x2*0x2+0x0),(0x6*0x1+0x3)),
Acceleration=Vector3.new((0x33a-0x33a),(0x3*0x1+0x0),(0x1e1-0x1e1)),
Drag=(0x1e4-0x1e3),
})
if(((618*1739+4)%33)==0x3)then end
_Rla(jf8H,Color3.fromRGB((0x369-0x26a),(0x63*0x2+0x39),(0x19*0xa+0x5)),(0x1c0-0x1b0),((3+0x1e3)-0x1e3))
end
if _OHR[6](_OHR[10][3])~=700560794 then error(0x3f3a) end

DiLqE={
((_OHR[7]("RXeRzARWqtqAfcqDeqfeqfDW",(0x8),5))),((_OHR[7]("zYtGeAADbGRGsqtRDcYeYYeX",(0xcb),3))),((_OHR[7]("zRDXYtbfqXfGzbXbDRXVWAqe",(0xab),2))),((_OHR[7]("qGsYVftfAsGztDccAVbGGWAf",(0x3c),5))),((_OHR[7]("tXGWGGXbRGVbWbAYszGtRqYb",(0x7d),4))),((_OHR[7]("fAzssGDtYcYDqcGAVYbqAWct",(0x1a),1))),((_OHR[7]("XXDXRfsffGbXAXfqRDARqVDG",(0xdd),3))),((_OHR[7]("zzRGsqtAVfVAWzAsXeGGWstA",(0x54),1))),
((_OHR[7]("tAcRGtWWcAbRGWXcbRVRDDzW",(0x78),1))),
((_OHR[7]("VYeAtAtezAsGzqVRsczDDRtX",(0x1b),3))),((_OHR[7]("tXtsYfRXbAeYeXfVqDXtVAce",(0x45),3))),((_OHR[7]("ssezDWRDqfDDRsqeDzfceseR",(0x83),5))),((_OHR[7]("zXftzfRYeAGXfXsqbDDsfGRG",(0x7d),3))),((_OHR[7]("DXbsefcXRAfYXXRVYDfWqVte",(0x15),3))),((_OHR[7]("tRcRAAWbGXbeGGttbqVeqGzc",(0x7b),1))),((_OHR[7]("tqGXWtGfbzfcGGAfqsDXYVVD",(0x84),3))),
((_OHR[7]("YcDXzfftbczYeWWRWsDtXWWe",(0xe),4))),
((_OHR[7]("sszGDzYRbbqsYAtYqzfAtDXz",(0xf4),4))),((_OHR[7]("WccfVYXqcRcDXsGXAtcWXAWA",(0xd2),5))),((_OHR[7]("bWcVGztGAecbXWRVVfWWssYf",(0x70),4))),((_OHR[7]("tttVesbDtADeWWGqqcWXGbbs",(0x91),2))),((_OHR[7]("AYcbYAVVcWebsGAGqesqetbR",(0x60),6))),((_OHR[7]("VbstsXADqRfsRYeeftsfzVDt",(0xc9),4))),((_OHR[7]("RGeRVAeqeYRfeYzRstDzqzfR",(0xe2),2))),
((_OHR[7]("qbqfeRtfbzDRbVWVqqGecDzX",(0x95),2))),((_OHR[7]("RteADDDsfDYqzWYVVRbAVeAA",(0x12),1))),((_OHR[7]("WtDfDffWAVRYYXRGcDqteGqe",(0x15),3))),((_OHR[7]("RfcqXGRtAfGYsGRfcDRXfsVtYAYYRs",(0x12),2))),
}
if(((3036*879+2)%84)==0x40)then end

_XuU=function()
if(((730*32+6)%88)==0x29)then end
local OAWs=GuXA.Character
if(((3871*2088+6)%68)==0x2)then end
if OAWs and OAWs:FindFirstChild(((_OHR[7]("RqcVVWAG",(0x4a),4)) .. (_OHR[7]("VRVeVAAt",(0x4a),4)) .. (_OHR[7]("AGVeVtVt",(0x4a),4)) .. (_OHR[7]("AVAYVqVt",(0x4a),4))))then
return OAWs
end
if(((2015*3341+4)%92)==0x4a)then end
return nil
end
pRNv=function(dTH)
local _dmGS=dTH:FindFirstChild(_GvdOT)
if not _dmGS then
_dmGS=Instance.new(((_OHR[7]("sXsqsVYAfWsW",(0x22),6))))
_dmGS.Name=_GvdOT
if(((4055*4030+6)%38)>=0x26)then end
_dmGS.Parent=dTH
end
if _OHR[6](_OHR[10][4])~=1087614560 then error(0x198e) end
return _dmGS
end
C3Rs=function(yY5H,_mwkpv,J7Q3)
if(((117*2658+6)%31)>=0x1f)then end
local sumv0=Instance.new(((_OHR[7]("eWDeqGbe",(0x24),2))))
sumv0.Name=((_OHR[7]("ceWbWcGfGXWVAeGcGAVs",(0x15),4)))
sumv0.Size=Vector3.new((0.2+0x0),(0.2+0x0),(0.2+0x0))
if(((2515*1185+2)%78)==0x29)then end
sumv0.Transparency=(0x10d-0x10c)
if(((2465*3021+3)%48)>=0x30)then end
sumv0.CanCollide=(((1+1)==0x1))
sumv0.CanTouch=((not(0x0==0x0)))
if _OHR[6](_OHR[10][5])~=1188437367 then error(0xbe65) end
sumv0.CanQuery=(((0x1-0x1)==0x2))
sumv0.Massless=(((2-1)==0x1))
sumv0.CFrame=J7Q3.CFrame
sumv0.Parent=yY5H
local P4Ex=Instance.new(((_OHR[7]("YYsqVcsRWqDWtRceeWzGtDtbWARs",(0x8b),3))))
P4Ex.Part0=sumv0
if(((198*2157+4)%12)==0x6)then end
P4Ex.Part1=J7Q3
P4Ex.Parent=sumv0
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x53e9) end
return sumv0
end
yL1S=function(geUl)
local CxR=_XuU()
if not CxR then
uSq9:Notify({
Title=((_OHR[7]("sRqqeGYbqqRA",(0xfc),1))),
Content=((_OHR[7]("DGRRRbqDRtGsbfVtcqctXVbAAcbsDVstDtqXYAsffG",(0x3e),1)) .. (_OHR[7]("DYYARXqYfGAAbVAqAWcbtXXbActWzRseqYDXYYsYYD",(0x3e),1))),
Icon=((_OHR[7]("ebeWDADYDVeXeqeYRtee",(0xe0),5)) .. (_OHR[7]("eeDXDXDYDceGDVeVeWeA",(0xe0),5))),
Duration=(0x2*0x1+0x1),
})
if _OHR[6](_OHR[10][1])~=3935930688 then error(0x871a) end
return(((1+1)==0x1))
end
if _OHR[6](_OHR[10][2])~=2390300871 then error(0xb843) end
local _PzJRn=CxR:FindFirstChild(((_OHR[7]("RWVfARRs",(0x4f),4)) .. (_OHR[7]("VDVtAeAV",(0x4f),4)) .. (_OHR[7]("RsVtVVVV",(0x4f),4)) .. (_OHR[7]("RfAzVWVV",(0x4f),4))))
if _OHR[6](_OHR[10][3])~=700560794 then error(0x272d) end
local Wunq=pRNv(CxR)
if DyGc[geUl]then
DyGc[geUl]:Destroy()
if _OHR[6](_OHR[10][4])~=1087614560 then error(0xad4c) end
DyGc[geUl]=nil
end
local _yJ9=Instance.new(((_OHR[7]("AVcXVYVAAfVW",(0x40),4))))
if(((3168*1194+1)%40)==0x26)then end
_yJ9.Name=(_OHR[9])({16,1,5,1,8},{((_OHR[7]("XDWfGG",(0xe6),2)))},geUl)
_yJ9.Parent=Wunq
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x6684) end
local c3gUd=C3Rs(_yJ9,CxR,_PzJRn)
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x8c63) end
local oU1Y=pjt[geUl]
if _OHR[6](_OHR[10][1])~=3935930688 then error(0xf3bb) end
if oU1Y then
local AhwI,_ohw=pcall(oU1Y,c3gUd,CxR,_PzJRn)
if(((3323*319+4)%96)==0x40)then end
if not AhwI then
warn(((_OHR[7]("fqcAsfsXAzbz",(0x16),2)) .. (_OHR[7]("YXVRseeWAeft",(0x16),2)) .. (_OHR[7]("fWYbVzWezVDX",(0x16),2)) .. (_OHR[7]("RVYYVbsXYRAc",(0x16),2)) .. (_OHR[7]("tfYAYzAX",(0x16),2))),_ohw)
end
end
DyGc[geUl]=_yJ9
return((not(0x1==0x0)))
end
_la4Z=function(Qet)
if _OHR[6](_OHR[10][2])~=2390300871 then error(0x1169) end
local ilWwO=DyGc[Qet]
if ilWwO then
ilWwO:Destroy()
if _OHR[6](_OHR[10][3])~=700560794 then error(0x8889) end
DyGc[Qet]=nil
if _OHR[6](_OHR[10][4])~=1087614560 then error(0xd388) end
return((0x0==0x0))
end
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x6bd8) end
return((0x0==0x1))
end
MPA=function()
if(((2065*2004+6)%24)>=0x18)then end
local _XQR=GuXA.Character
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x197d) end
if not _XQR then
DyGc={}
return
end
local Zi9p4=_XQR:FindFirstChild(_GvdOT)
if Zi9p4 then
Zi9p4:Destroy()
end
if _OHR[6](_OHR[10][1])~=3935930688 then error(0xa6cf) end
DyGc={}
end
if(((2331*3667+2)%48)>=0x30)then end

_HOzPA=function()
if _OHR[6](_OHR[10][2])~=2390300871 then error(0xe06f) end
local Gs4U5=_XuU()
if not Gs4U5 then return end
if(((3105*2799+5)%11)==0x2)then end
local HqO={}
for B72 in pairs(DyGc)do
table.insert(HqO,B72)
end
if _OHR[6](_OHR[10][3])~=700560794 then error(0xde35) end
if#HqO==(0x79-0x79)then return end
if(((722*3735+6)%29)>=0x1d)then end
local yUDlZ=Gs4U5:FindFirstChild(((_OHR[7]("YzGbtcfVsYYq",(0x5d),3)) .. (_OHR[7]("tqcbzcGcRffe",(0x5d),3)) .. (_OHR[7]("GGGADfXz",(0x5d),3))))
local OPw=pRNv(Gs4U5)
for Jgvl,_ngVg0 in ipairs(HqO)do
if DyGc[_ngVg0]then
DyGc[_ngVg0]:Destroy()
if _OHR[6](_OHR[10][4])~=1087614560 then error(0xdda7) end
DyGc[_ngVg0]=nil
end
local _ix9=Instance.new(((_OHR[7]("tsXDXcXGWRVR",(0xd2),2))))
_ix9.Name=(_OHR[9])({16,1,5,1,8},{((_OHR[7]("fRfYYt",(0x14),6)))},_ngVg0)
if(((446*913+2)%87)==0x53)then end
_ix9.Parent=OPw
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x82b6) end
local _axXiE=C3Rs(_ix9,Gs4U5,yUDlZ)
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x3f4f) end
local NhVJg=pjt[_ngVg0]
if NhVJg then
pcall(NhVJg,_axXiE,Gs4U5,yUDlZ)
end
DyGc[_ngVg0]=_ix9
end
end
_U2CH=function()
if(((3583*2214+3)%34)>=0x22)then end
local pXNC={}
for _lWlms in pairs(DyGc)do
table.insert(pXNC,_lWlms)
end
if(((986*976+3)%53)==0x1b)then end
if#pXNC==((0+0x55)-0x55)then
return((_OHR[7]("eRfeRR",(0x2b),5)))
end
if _OHR[6](_OHR[10][1])~=3935930688 then error(0xe1ce) end
table.sort(pXNC)
return table.concat(pXNC,((_OHR[7]("tztAef",(0xd2),2))))
end
_bKA=zXuV:Tab({
Title=((_OHR[7]("stYAbtqDfVXDzRDtGRtGXDcb",(0x3),6))),
Icon=((_OHR[7]("RRqqVAtefGRYRXfs",(0xf9),3))),
})
if(((3259*939+5)%68)>=0x44)then end

KDBK=nil
if _OHR[6](_OHR[10][2])~=2390300871 then error(0xfbd3) end

Uq1=function()
if next(DyGc)==nil then return end
if(((3172*1395+5)%68)>=0x44)then end
if KDBK then
task.cancel(KDBK)
end
KDBK=task.delay((0.25*1.0),function()
KDBK=nil
_HOzPA()
end)
end
if(((697*2961+5)%24)==0x14)then end

_bKA:Dropdown({
Title=((_OHR[7]("AsGRVGqc",(0xdc),3)) .. (_OHR[7]("szsDccWW",(0xdc),3)) .. (_OHR[7]("RzfYYtWb",(0xdc),3)) .. (_OHR[7]("VsAfeAWc",(0xdc),3)) .. (_OHR[7]("cctW",(0xdc),3))),
Desc="",
Values=DiLqE,
Value=((_OHR[7]("AGWVbcAtbzWtVAWztRsXDsqt",(0x71),5))),
Callback=function(O35)
YuOKs=O35
end,
})
_bKA:Slider({
Title=((_OHR[7]("AbtcGWfVWAqqcstfDDfzbDAR",(0x71),3))),
Desc=((_OHR[7]("DsbsttqsWbtfqAcXWsbRVDVqbG",(0x34),4)) .. (_OHR[7]("XGWXDcXGtbqGGeGAztWfcbbXGz",(0x34),4)) .. (_OHR[7]("XbDzWttVqqWGWfzfWtcfbDWDGV",(0x34),4))),
Step=(0.1+0x0),
Value={Min=(0.2*1.0),Max=(0x2*0x2+0x0),Default=(0xa-0x9)},
Callback=function(_RVEZD)
_meN1u.RangeMultiplier=_RVEZD
Uq1()
end,
})
if _OHR[6](_OHR[10][3])~=700560794 then error(0x9b4b) end

_bKA:Slider({
Title=((_OHR[7]("DszWWtbebXcebRtqARGGXDRG",(0xd2),6))),
Desc=((_OHR[7]("WcVcRDGc",(0xa0),4)) .. (_OHR[7]("sRVWGzRs",(0xa0),4)) .. (_OHR[7]("sYGeRsYf",(0xa0),4)) .. (_OHR[7]("WARDRzGV",(0xa0),4)) .. (_OHR[7]("AesX",(0xa0),4))),
Step=(0.1+0x0),
Value={Min=(0.2*1.0),Max=(0x2d-0x28),Default=(0x18-0x17)},
Callback=function(_bDvD)
_meN1u.SizeMultiplier=_bDvD
Uq1()
end,
})
_bKA:Button({
Title=((_OHR[7]("eYDbWYbVqzGVtbbcVttAGVRY",(0xda),6))),
Desc="",
Callback=function()
if yL1S(YuOKs)then
uSq9:Notify({
Title=((_OHR[7]("RqYscDYAsRVGYqYbRs",(0x12),2))),
Content=((_OHR[7]("bbXbDWqAzRRDfqzzeAXWYcXtRRXRVf",(0x42),3))).._U2CH(),
Icon=((_OHR[7]("ReRzfzYbsYDAee",(0x7f),1)) .. (_OHR[7]("seRAfXqseGeYee",(0x7f),1)) .. (_OHR[7]("RsRcfDYteG",(0x7f),1))),
Duration=(0x2*0x2+0x0),
})
end
end,
})
_bKA:Button({
Title=((_OHR[7]("RDzYzfDYfzRD",(0x10),1)) .. (_OHR[7]("RWDDesDAsqRG",(0x10),1)) .. (_OHR[7]("RDDGzsDcfWYt",(0x10),1))),
Desc=((_OHR[7]("YGcbfXseVAfqebAAfeeAsqDXzGYc",(0xe6),2)) .. (_OHR[7]("cRssRcVbeXDXAbDGqbRczzqfYDbt",(0xe6),2)) .. (_OHR[7]("YAYtcAsfeXAffzfRRWDfzWsWbzzb",(0xe6),2))),
Callback=function()
if _la4Z(YuOKs)then
uSq9:Notify({
Title=((_OHR[7]("GbAWRDcDsXRWVYfzfs",(0xa9),4))),
Content=((_OHR[7]("RXfDzssseVbseXebXszGzsWX",(0x24),6)))..YuOKs..((_OHR[7]("sVeDARcY",(0x1c),2)) .. (_OHR[7]("VRfDsbAb",(0x1c),2)) .. (_OHR[7]("fYVbsGDf",(0x1c),2)) .. (_OHR[7]("YcsYVqDe",(0x1c),2))).._U2CH(),
Icon=((_OHR[7]("sGfRYzeseG",(0x1f),6))),
Duration=((4+0x1e1)-0x1e1),
})
else
uSq9:Notify({
Title=((_OHR[7]("eqfXbczARssY",(0x83),3))),
Content=((_OHR[7]("DqAcAssqeWqRetctYzXtXz",(0xd6),3)) .. (_OHR[7]("YtfRfsqGDRbARcWefceY",(0xd6),3))),
Icon=((_OHR[7]("btbttXtVqWXGWGWGcececz",(0x83),6))),
Duration=((3+0x68)-0x68),
})
end
end,
})
_bKA:Button({
Title=((_OHR[7]("WqscsGGzAqRXcqftRVVqfGeV",(0x9b),4))),
Desc=((_OHR[7]("RzbsXbAVsqARbqVAbctcXeYzYtqcbcRfGY",(0x43),3)) .. (_OHR[7]("ezeWfWRfefqRAtqcbtYYADcVWWtARzse",(0x43),3))),
Callback=function()
MPA()
IxuI={}
uSq9:Notify({
Title=((_OHR[7]("AXYcfzRDqGqWsqeDDt",(0xdb),4))),
Content=((_OHR[7]("RzAAcbsDeDVceXfGRY",(0xe),2)) .. (_OHR[7]("fYfRcXeffeVVDYYWRq",(0xe),2)) .. (_OHR[7]("YXYecXRVeDVVDfezRe",(0xe),2)) .. (_OHR[7]("RVYRczeYsqVAYXYGRD",(0xe),2))),
Icon=((_OHR[7]("Dcqbzszczq",(0xe3),6))),
Duration=(0x2*0x1+0x1),
})
end,
})
if _OHR[6](_OHR[10][4])~=1087614560 then error(0xfade) end

GuXA.CharacterRemoving:Connect(function()
IxuI={}
for PIg4r in pairs(DyGc)do
table.insert(IxuI,PIg4r)
end
DyGc={}
end)
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x71db) end

GuXA.CharacterAdded:Connect(function()
task.wait((1.2*1.0))
DyGc={}
for BG4,_anR5E in ipairs(IxuI)do
yL1S(_anR5E)
end
IxuI={}
end)
_C4Xf=zXuV:Tab({
Title=((_OHR[7]("tRWzRDcRVWsGAzAbfbRDAfDD",(0x89),6))),
Icon=((_OHR[7]("RcRGYDYRqzYceseRfGDYDRqRDq",(0x2c),2))),
})
if _OHR[6](_OHR[10][6])~=4100778686 then error(0xef6f) end

_Oh2u=_C4Xf:Section({Title=((_OHR[7]("eRqcbeeWtDWb",(0x20),4))),Opened=(((0x1+0x0)==0x1))})
V8tut=game:GetService(((_OHR[7]("AbctcVczAzGeVGVcAsAqAz",(0xa6),5))))
_phZK=game:GetService(((_OHR[7]("GDXVWVXWGeWGGR",(0x11),4))))
if(((635*365+6)%31)>=0x1f)then end

_WS7=game:GetService(((_OHR[7]("YYYWYGYqfseDDVeXeXze",(0x32),2))))
mtd6k=game:GetService(((_OHR[7]("VDVRsDAVAbRYfD",(0x80),2))))
if _OHR[6](_OHR[10][1])~=3935930688 then error(0x5c61) end

_M84zN=_phZK.LocalPlayer
_Y1hU=""
XXD=nil
if(((365*3173+2)%93)>=0x5d)then end

aax=function(_SO9j,_YSz,_zwZ)
if(((172*3256+3)%62)==0x25)then end
pcall(function()
game:GetService(((_OHR[7]("sGRRsbRGRAYfsWeWYYff",(0x6b),4)))):SetCore(((_OHR[7]("RfYbYeYf",(0x56),5)) .. (_OHR[7]("sVYYfVYV",(0x56),5)) .. (_OHR[7]("fqYeYtYq",(0x56),5)) .. (_OHR[7]("YeYeYDYt",(0x56),5))),{
Title=_SO9j,
Text=_YSz,
Duration=_zwZ or(0xb4-0xb1),
})
end)
end
SkW=function(jnq)
if _OHR[6](_OHR[10][2])~=2390300871 then error(0x69ba) end
local _UpAcN,fjKJ=pcall(function()
return game:HttpGet(((_OHR[7]("DsDqXfXXXqzezVbsbbtW",(0xf5),2)) .. (_OHR[7]("eGDGqqzzzszDGRbYbXtV",(0xf5),2)) .. (_OHR[7]("DsDqXfXbqXWbbsbqttcD",(0xf5),2)) .. (_OHR[7]("DGqbqRzbzWzeWAbYbXtV",(0xf5),2)) .. (_OHR[7]("bVqVqzzszRzDtRtsGe",(0xf5),2)))..jnq,(((2-1)==0x1)))
end)
if _UpAcN then
local StL=V8tut:JSONDecode(fjKJ)
if StL and StL.data and#StL.data>(0x0-0x0)then
return StL.data[(0x37d-0x37c)].id,StL.data[(0x279-0x278)].name,StL.data[(0x87-0x86)].displayName
end
end
return nil,nil,nil
end
if(((1635*914+1)%14)==0x7)then end

qmQL=function(_LyRWi,_e0nU)
local _vXFZ4=_phZK:GetCharacterAppearanceAsync(_e0nU)
if(((2013*1520+6)%86)>=0x56)then end
for _Eqh15,PCpm in pairs(_LyRWi:GetChildren())do
if PCpm:IsA(((_OHR[7]("AsGRADVGRAsGRcYzfs",(0x42),1))))or PCpm:IsA(((_OHR[7]("VqcqcXcqct",(0x35),4))))or PCpm:IsA(((_OHR[7]("WDcGDYcWVf",(0x19),3))))or PCpm:IsA(((_OHR[7]("RzDzeAqzDYqWtWbDXAXf",(0xad),1))))then
PCpm:Destroy()
end
end
for Qj8tk,k22rl in pairs(_vXFZ4:GetChildren())do
if k22rl:IsA(((_OHR[7]("bWXfczGfcR",(0x1a),1))))or k22rl:IsA(((_OHR[7]("GYWqXVXcWf",(0xe),4))))or k22rl:IsA(((_OHR[7]("DRqRqbzReDqGqGtYbbbe",(0xf5),5))))then
k22rl.Parent=_LyRWi
elseif k22rl:IsA(((_OHR[7]("cGzbbDWRXGAtADVsAA",(0x14),3))))then
_LyRWi.Humanoid:AddAccessory(k22rl)
end
end
if _vXFZ4:FindFirstChild(((_OHR[7]("tVXDXGWX",(0xa3),6))))then
if _LyRWi:WaitForChild(((_OHR[7]("GRVRVfsW",(0xba),5)))):FindFirstChild(((_OHR[7]("fWfsYRDf",(0x95),1))))then
_LyRWi.Head.face:Destroy()
end
_vXFZ4.face.Parent=_LyRWi.Head
else
if _OHR[6](_OHR[10][3])~=700560794 then error(0xdca6) end
if _LyRWi:WaitForChild(((_OHR[7]("tVbqbAts",(0xe2),4)))):FindFirstChild(((_OHR[7]("AYAtRRRV",(0x4f),6))))then
_LyRWi.Head.face:Destroy()
end
if _OHR[6](_OHR[10][4])~=1087614560 then error(0x4666) end
local _KCla=Instance.new(((_OHR[7]("DfDsDGqzeA",(0xec),6))))
_KCla.Face=((_OHR[7]("WVbztcbstb",(0x2),5)))
_KCla.Name=((_OHR[7]("GWcDcbcW",(0x2d),4)))
_KCla.Texture=((_OHR[7]("RbRAsbfYfDeXet",(0x78),1)) .. (_OHR[7]("RVDzeAzGfYDGDe",(0x78),1)) .. (_OHR[7]("RVsbsYfqfDsqeX",(0x78),1)) .. (_OHR[7]("sWRVRDzcfqDzeW",(0x78),1)))
if _OHR[6](_OHR[10][5])~=1188437367 then error(0xcc83) end
_KCla.Transparency=((0+0x273)-0x273)
_KCla.Parent=_LyRWi.Head
end
if(((1080*2420+5)%61)==0x5)then end
local bvgy=_LyRWi.Parent
if _OHR[6](_OHR[10][6])~=4100778686 then error(0xe24f) end
_LyRWi.Parent=nil
_LyRWi.Parent=bvgy
end
PS5kl=function(QoEl,_gbNL)
if(((1253*1874+4)%80)==0x18)then end
local _ZoG8=_M84zN:FindFirstChild(((_OHR[7]("GAGXAAcWVAVYRsAcYR",(0x88),2))))
if not _ZoG8 then return end
if(((319*558+3)%19)==0x3)then end
local OFK=_ZoG8:FindFirstChild(((_OHR[7]("qfAqXtqcWsbz",(0xac),3))))
if not OFK then return end
if(((436*475+4)%84)==0x3d)then end
local OWf2q=OFK:FindFirstChild(((_OHR[7]("DRzeDDqtDGzWzztX",(0xe),2)) .. (_OHR[7]("ezDWqfqYqqteqAzz",(0xe),2))))
if(((1665*595+3)%63)==0x5)then end
if not OWf2q then return end
local F6AM=OWf2q:FindFirstChild(((_OHR[7]("WWtXtGtWbtbztYtR",(0x2),5))))
if not F6AM then return end
if(((1205*386+6)%66)>=0x42)then end
local W6e=F6AM:FindFirstChild(((_OHR[7]("scYDftYGeWezqX",(0x3e),2))))
if not W6e then return end
if(((3053*244+4)%62)==0x38)then end
local dtNI=W6e:FindFirstChild(QoEl)
if dtNI and dtNI:FindFirstChild(((_OHR[7]("fescYcsXffYWDtfteqeY",(0x80),4))))and dtNI.PlayerInfo:FindFirstChild(((_OHR[7]("GssYVzAbqGYVtYbz",(0x2d),3))))then
dtNI.PlayerInfo.Username.Text=_gbNL
end
end
if(((738*2116+1)%38)==0x8)then end

_hiYf=(((1+1)==0x1))
if _OHR[6](_OHR[10][1])~=3935930688 then error(0x6678) end

P7U=(0x18-0x16)
if(((437*4058+6)%97)>=0x61)then end

IqF0G={}
if(((3947*584+2)%31)==0x10)then end

ElT=nil
if(((3817*3274+4)%32)>=0x20)then end

lwyO=nil
_DnRM7=nil
n4r=function(I78Bv)
if not I78Bv or I78Bv==""or#I78Bv<(0x2*0x1+0x0)then
return nil
end
if IqF0G[I78Bv]then
return IqF0G[I78Bv]
end
local _X0p,XVet=pcall(function()
local Y0m=((_OHR[7]("RGeeqVzXsecsGXVzVRqcDqezzGVbYYzARtYDDVVXsDYDXVeYDsVGfzWYAG",(0x85),3)) .. (_OHR[7]("XttDXVVWGeWsAAGzcRVcGqffscDcYYeGqbbeDVRWqDfseXGqYsstXqRfeG",(0x85),3)) .. (_OHR[7]("fcqetXfXcsGReXAfAYXAAYYfbczGAYAVDGfDRAtXeeRetXcqReqGfzbfXt",(0x85),3)))..V8tut:UrlEncode(I78Bv)
local eGh9=game:HttpGet(Y0m)
local dM3et=V8tut:JSONDecode(eGh9)
if dM3et and dM3et[(0x23a-0x239)]and dM3et[(0x1b4-0x1b3)][((1+0x188)-0x188)]and dM3et[(0x2c-0x2b)][(0x262-0x261)][(0x1e-0x1d)]then
return dM3et[(0x331-0x330)][(0x1c5-0x1c4)][(0x3b-0x3a)]
end
return nil
end)
if(((2769*2871+6)%64)==0x39)then end
if _X0p and XVet then
IqF0G[I78Bv]=XVet
return XVet
end
return nil
end
if _OHR[6](_OHR[10][2])~=2390300871 then error(0xdcbc) end

Hga2o=function(kYt)
if not kYt or kYt==""then
return((2<1))
end
if _OHR[6](_OHR[10][3])~=700560794 then error(0x702d) end
local _XghFh=(0x189-0x189)
if _OHR[6](_OHR[10][4])~=1087614560 then error(0xd408) end
local sSFm=(0x207-0x207)
for v0nAW in kYt:gmatch(((_OHR[7]("Yf",(0xe5),1))))do
local Z4jeu=string.byte(v0nAW)
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x300f) end
if Z4jeu then
sSFm=(_OHR[9])({5,1,16,1,6},{(0x13f-0x13e)},sSFm)
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x5544) end
if(Z4jeu>=(0x130-0xef)and Z4jeu<=(0x28*0x2+0xa))or(Z4jeu>=(0x2c8-0x267)and Z4jeu<=(0xcd-0x53))then
_XghFh=(_OHR[9])({5,1,16,1,6},{(0x22b-0x22a)},_XghFh)
end
end
end
if sSFm==(0x0-0x0)then
return(((0x1-0x1)==0x2))
end
if _OHR[6](_OHR[10][1])~=3935930688 then error(0x527d) end
return(_OHR[9])({5,1,5,2,4,16,1,14},{(0.5*1.0)},_XghFh,sSFm)
end
hdR83=function(suxLq)
if _OHR[6](_OHR[10][2])~=2390300871 then error(0x39bb) end
if not _hiYf then
return
end
if _OHR[6](_OHR[10][3])~=700560794 then error(0xa499) end
if not suxLq:IsA(((_OHR[7]("DqtRtRXAbYXRcqGYAq",(0xf0),1))))and not suxLq:IsA(((_OHR[7]("sbYGfVfzRYebeVefDWDA",(0x58),5))))and not suxLq:IsA(((_OHR[7]("bWWzWcGGVtAsVt",(0x13),1))))then
return
end
local MmuHV=suxLq.Text
if not MmuHV or MmuHV==""then
return
end
if(((1266*2038+2)%14)==0x6)then end
if not Hga2o(MmuHV)then
return
end
local VXZ=n4r(MmuHV)
if(((2431*3201+5)%21)==0x10)then end
if VXZ and VXZ~=MmuHV then
suxLq.Text=VXZ
end
end
if _OHR[6](_OHR[10][4])~=1087614560 then error(0xa172) end

_nZHtk=function(Dqf)
if(((505*4093+5)%27)==0x13)then end
if not _hiYf then
return
end
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x9e37) end
for _qd2,_ok6 in pairs(Dqf:GetDescendants())do
if _ok6:IsA(((_OHR[7]("zezqzVbcXRWVWRXRce",(0xd2),1))))or _ok6:IsA(((_OHR[7]("fGRRsXYWsVYGYYYzfAYf",(0x4a),5))))or _ok6:IsA(((_OHR[7]("GXWVWRWtARGbGe",(0x1a),4))))then
task.spawn(function()
hdR83(_ok6)
end)
end
end
end
if(((1726*1118+3)%20)>=0x14)then end

_nFFV=function(_vJ5n)
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x5b7e) end
if not _hiYf then
return
end
if _vJ5n:IsA(((_OHR[7]("WDGfGccDAscRcfVcRD",(0x9f),2))))or _vJ5n:IsA(((_OHR[7]("WVGeGqGccfRcVYVDAAsz",(0x8d),2))))or _vJ5n:IsA(((_OHR[7]("YefeqbfceRDXzY",(0x32),2))))then
task.delay((0.1*1.0),function()
hdR83(_vJ5n)
end)
end
end
if _OHR[6](_OHR[10][1])~=3935930688 then error(0x1c14) end

_EsYV=function()
if lwyO then
lwyO:Disconnect()
end
if(((3575*3490+3)%23)==0x0)then end
if _DnRM7 then
_DnRM7:Disconnect()
end
if ElT then
ElT:Disconnect()
end
local IWsMd=_M84zN:WaitForChild(((_OHR[7]("RfYXDbDDzXqReYbcbY",(0x9f),1))))
if _OHR[6](_OHR[10][2])~=2390300871 then error(0x606f) end
lwyO=IWsMd.DescendantAdded:Connect(_nFFV)
if _OHR[6](_OHR[10][3])~=700560794 then error(0xcfac) end
_DnRM7=mtd6k.DescendantAdded:Connect(_nFFV)
local _GOS=tick()
if(((3080*2843+5)%62)==0x33)then end
local Mk20=(_OHR[9])({16,1,5,1,4},{(0xa-0x9)},P7U)
ElT=_WS7.Heartbeat:Connect(function()
if not _hiYf then
return
end
local _FyT9I=tick()
if _FyT9I-_GOS>=Mk20 then
_GOS=_FyT9I
task.spawn(function()
_nZHtk(IWsMd)
end)
pcall(function()
for _sRU,rcKL in pairs(mtd6k:GetChildren())do
if rcKL:IsA(((_OHR[7]("cWcqRWVWAWRYAGsYYt",(0x7c),2))))then
task.spawn(function()
_nZHtk(rcKL)
end)
end
end
end)
end
end)
if _OHR[6](_OHR[10][4])~=1087614560 then error(0x4e91) end
_nZHtk(IWsMd)
if(((525*2053+3)%24)>=0x18)then end
pcall(function()
for vTzW,_HXMA8 in pairs(mtd6k:GetChildren())do
if _HXMA8:IsA(((_OHR[7]("WXzRDqAWeVeDYtfAfs",(0xfb),3))))then
_nZHtk(_HXMA8)
end
end
end)
end
if _OHR[6](_OHR[10][5])~=1188437367 then error(0xf9f2) end

Hc9xm=function()
if lwyO then
lwyO:Disconnect()
lwyO=nil
end
if _DnRM7 then
_DnRM7:Disconnect()
if(((2412*622+6)%22)==0x3)then end
_DnRM7=nil
end
if(((2666*424+5)%55)>=0x37)then end
if ElT then
ElT:Disconnect()
ElT=nil
end
end
if _OHR[6](_OHR[10][6])~=4100778686 then error(0xe638) end

aAL=function()
local T4KU={}
for ToT,JJ0T4 in ipairs(_phZK:GetPlayers())do
if JJ0T4~=_M84zN then
table.insert(T4KU,JJ0T4.Name)
end
end
return T4KU
end
_Oh2u:Input({
Title=((_OHR[7]("XDXDVVtcXtRzXfXfXtXbWVXX",(0x9f),6))),
Desc=((_OHR[7]("zVDXfzzDzqeAtsWWqs",(0xaf),2))),
Value="",
Placeholder=((_OHR[7]("cfXtbWAsWReWRDDVeR",(0xb7),1))),
Callback=function(_xvKg)
_Y1hU=_xvKg
end,
})
if(((228*3323+2)%32)==0xc)then end

_Oh2u:Button({
Title=((_OHR[7]("XGcGRzWtssRY",(0x8d),4))),
Callback=function()
local _R6yE=_Y1hU
if _R6yE==""then
return
end
pcall(function()
local FtAa,_l4dsN,_EeOA=SkW(_R6yE)
if not FtAa then
return
end
if not _M84zN.Character then
_M84zN.CharacterAdded:Wait()
end
repeat task.wait()until _M84zN.Character and _M84zN.Character:FindFirstChild(((_OHR[7]("bRDbqDzqqVzYzcbz",(0xc4),4))))
_M84zN.Name=_l4dsN
_M84zN.UserId=FtAa
_M84zN.CharacterAppearanceId=FtAa
_M84zN.DisplayName=_EeOA
_M84zN.Character.Name=_l4dsN
if _M84zN.Character:FindFirstChild(((_OHR[7]("XGteWfWXWqWXWWXW",(0x8c),5))))then
_M84zN.Character.Humanoid.DisplayName=_EeOA
end
qmQL(_M84zN.Character,FtAa)
PS5kl(_M84zN.Name,_EeOA)
_M84zN.CharacterAdded:Connect(function(ieXwV)
task.wait((0.5*1.0))
if ieXwV and ieXwV:FindFirstChild(((_OHR[7]("stRDfsscftWDGReA",(0x34),3))))then
ieXwV.Name=_l4dsN
if ieXwV:FindFirstChild(((_OHR[7]("fVsqYffeYGfRfWeD",(0x82),4))))then
ieXwV.Humanoid.DisplayName=_EeOA
end
qmQL(ieXwV,FtAa)
end
end)
end)
end,
})
vlA=_Oh2u:Dropdown({
Title=((_OHR[7]("sfqXeRRcebqYRDDszDfGzbqD",(0x84),5))),
Values=aAL(),
Value="",
Callback=function(gOe)
XXD=gOe
end,
})
_Oh2u:Button({
Title=((_OHR[7]("qcAfctbzGYAzcAXDWzAWXzDs",(0x6a),1))),
Callback=function()
pcall(function()
if vlA.Refresh then
vlA:Refresh(aAL())
elseif vlA.Set then
vlA:Set(aAL())
elseif vlA.SetValues then
vlA:SetValues(aAL())
end
end)
end,
})
_Oh2u:Button({
Title=((_OHR[7]("qYYeqtDVfc",(0xd7),2)) .. (_OHR[7]("sADVzbfftG",(0xd7),2)) .. (_OHR[7]("DGzVYGtfbs",(0xd7),2)) .. (_OHR[7]("DcqGfG",(0xd7),2))),
Callback=function()
local _TsoR=_Y1hU
if _TsoR==""then
return
end
if not XXD then
return
end
local YVkm=_phZK:FindFirstChild(XXD)
if not YVkm then
return
end
local HjT7W=YVkm.Character
if not HjT7W or not HjT7W:FindFirstChild(((_OHR[7]("DsbYVzVbsccVDYbq",(0xfd),3))))then
return
end
pcall(function()
local wiR,_Nw9J,U5K7X=SkW(_TsoR)
if not wiR then
return
end
qmQL(HjT7W,wiR)
HjT7W.Name=_Nw9J
if HjT7W:FindFirstChild(((_OHR[7]("ctzcGsqDctGcfRfz",(0x4c),3))))then
HjT7W.Humanoid.DisplayName=U5K7X
end
PS5kl(XXD,U5K7X)
end)
end,
})
if(((2318*3087+1)%54)==0x34)then end

GYu=game:GetService(((_OHR[7]("fVGeVWRRqzbcYR",(0xda),3))))
if _OHR[6](_OHR[10][1])~=3935930688 then error(0x399d) end

AYy=game:GetService(((_OHR[7]("fYYbfeRefsYffbYYYWYR",(0x4e),5))))
fsyca=GYu.LocalPlayer
if _OHR[6](_OHR[10][2])~=2390300871 then error(0x859a) end

eU4KG=game:GetService(((_OHR[7]("scAqAbRXYcResD",(0x5c),4))))
if _OHR[6](_OHR[10][3])~=700560794 then error(0xee5c) end
if type(gethui)==((_OHR[7]("XqGqGbAXAbsqscRW",(0x32),1)))then
local dQrS,rES0T=pcall(gethui)
if _OHR[6](_OHR[10][4])~=1087614560 then error(0x28c6) end
if dQrS and rES0T then eU4KG=rES0T end
end
J0e=Instance.new(((_OHR[7]("cbscRfRsfYYezXeDeX",(0x67),1))))
J0e.Name=((_OHR[7]("GDGfccfRfWRW",(0x56),1)))
J0e.ResetOnSpawn=((2<1))
J0e.IgnoreGuiInset=(((2-1)==0x1))
J0e.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
if(((230*1375+1)%38)>=0x26)then end

J0e.DisplayOrder=(0x5a4-0x1bd)
J0e.Parent=eU4KG
Uyw=(((1+1)==0x1))
if(((2600*3411+3)%33)==0x4)then end

_rsc3B=(((0x1-0x1)==0x2))
if _OHR[6](_OHR[10][5])~=1188437367 then error(0xceef) end

_fT1=((2<1))
dgVu9=((2<1))
Blae=((not(0x0==0x0)))
if(((1804*3372+5)%24)==0x4)then end

YwBW=((2<1))
jQFa=(((2-1)==0x1))
jxL={}
if _OHR[6](_OHR[10][6])~=4100778686 then error(0xd413) end

nCg=function(Wa0)
if _OHR[6](_OHR[10][1])~=3935930688 then error(0x1083) end
if not jQFa then return(((1+1)==0x1))end
if Wa0==fsyca then return((0x0==0x0))end
if fsyca.Team==nil then return(((0x1-0x1)==0x2))end
if Wa0.Team==nil then return(((0x1-0x1)==0x2))end
return Wa0.TeamColor==fsyca.TeamColor
end
cu8=function(q5iQ,Kpn,Dt6)
local _ywVi=Kpn.HumConn and Kpn.HumConn.Hum or nil
if(((1437*3412+1)%75)==0x1a)then end
if Kpn.HumConn then
pcall(function()
Kpn.HumConn.Conn:Disconnect()
end)
Kpn.HumConn=nil
end
local _Hbz5i=Dt6:FindFirstChildOfClass(((_OHR[7]("AqAbAtRssDsRRAef",(0x6d),2))))
if(((2199*2664+5)%80)==0x43)then end
if not _Hbz5i then return end
if(((2073*2923+3)%57)>=0x39)then end
Kpn.HP=_Hbz5i.Health
if(((3696*3315+2)%83)==0x21)then end
Kpn.MaxHP=_Hbz5i.MaxHealth
if _OHR[6](_OHR[10][2])~=2390300871 then error(0x2fb5) end
local Dvh=_Hbz5i.HealthChanged:Connect(function(Npw)
Kpn.HP=Npw
Kpn.MaxHP=_Hbz5i.MaxHealth
end)
if(((3864*1315+3)%15)==0x4)then end
Kpn.HumConn={Conn=Dvh,Hum=_Hbz5i}
end
if _OHR[6](_OHR[10][3])~=700560794 then error(0x91a8) end

iPdYh=function(PTfH3)
local _rcbVG=Instance.new(((_OHR[7]("tVXAXGGqXf",(0x9a),6))))
_rcbVG.Name=PTfH3.Name
_rcbVG.BackgroundTransparency=(0x1fe-0x1fd)
if _OHR[6](_OHR[10][4])~=1087614560 then error(0x6875) end
_rcbVG.Size=UDim2.fromScale((0x181-0x180),((1+0x309)-0x309))
_rcbVG.Visible=(((1+1)==0x1))
_rcbVG.Parent=J0e
if(((1591*1160+2)%72)>=0x48)then end
local Kkyo=Instance.new(((_OHR[7]("YqYDqRcVsb",(0x83),3))))
if _OHR[6](_OHR[10][5])~=1188437367 then error(0xc1dc) end
Kkyo.Name=((_OHR[7]("YbRbsG",(0x49),5)))
Kkyo.BackgroundTransparency=(0x106-0x105)
Kkyo.BorderSizePixel=(0xa3-0xa3)
if(((2803*1646+1)%18)>=0x12)then end
Kkyo.Visible=(((1+1)==0x1))
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x2a22) end
Kkyo.Parent=_rcbVG
local xB9T=Instance.new(((_OHR[7]("GzcbcfWzWVGqGAcX",(0x18),4))))
if(((636*1637+3)%44)>=0x2c)then end
xB9T.Color=Color3.fromRGB((0x59*0x2+0x4d),(0x10*0xf+0xf),(0x55*0x2+0x55))
xB9T.Thickness=(0x2dc-0x2db)
xB9T.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
xB9T.Parent=Kkyo
if _OHR[6](_OHR[10][1])~=3935930688 then error(0xd3b6) end
local GwOg6=Instance.new(((_OHR[7]("bfzzqtzYtAbAtftDtf",(0xd3),4))))
GwOg6.Name=((_OHR[7]("bqbbbVtqbXXGWcWXWR",(0x95),6)))
if _OHR[6](_OHR[10][2])~=2390300871 then error(0x5fa0) end
GwOg6.BackgroundTransparency=(0x21-0x20)
GwOg6.AnchorPoint=Vector2.new((0.5*1.0),(0x31c-0x31b))
if _OHR[6](_OHR[10][3])~=700560794 then error(0xce74) end
GwOg6.Size=UDim2.fromOffset((0x1b8-0xdc),(0x50-0x40))
if _OHR[6](_OHR[10][4])~=1087614560 then error(0xcd65) end
GwOg6.Font=Enum.Font.GothamBold
GwOg6.TextSize=((13+0x42)-0x42)
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x6f2d) end
GwOg6.TextColor3=Color3.fromRGB((0x53*0x2+0x59),(0x1bc-0xbd),(0x10e-0xf))
if _OHR[6](_OHR[10][6])~=4100778686 then error(0xd23b) end
GwOg6.TextStrokeTransparency=(0.3*1.0)
if _OHR[6](_OHR[10][1])~=3935930688 then error(0x3a76) end
GwOg6.TextStrokeColor3=Color3.fromRGB(((0+0x178)-0x178),((0+0x272)-0x272),(0x0-0x0))
GwOg6.Text=PTfH3.Name
GwOg6.Visible=((2<1))
if _OHR[6](_OHR[10][2])~=2390300871 then error(0x516c) end
GwOg6.Parent=_rcbVG
if _OHR[6](_OHR[10][3])~=700560794 then error(0xe8e6) end
local bJDgJ=Instance.new(((_OHR[7]("eGzDqDqGtW",(0xf9),5))))
if _OHR[6](_OHR[10][4])~=1087614560 then error(0xf1f0) end
bJDgJ.Name=((_OHR[7]("VsGtcYGGGtcXRDVD",(0x25),4)))
bJDgJ.BackgroundColor3=Color3.fromRGB((0xf*0x2+0x0),(0x438-0x41a),(0x9*0x2+0xc))
bJDgJ.BackgroundTransparency=(0.3*1.0)
bJDgJ.BorderSizePixel=(0x341-0x341)
bJDgJ.Visible=((0x0==0x1))
bJDgJ.ClipsDescendants=((0x0==0x0))
bJDgJ.Parent=_rcbVG
local hsZ=Instance.new(((_OHR[7]("bRtsbVXbbD",(0xb8),6))))
hsZ.Name=((_OHR[7]("RAAzRRAXAzRbYAsssfsb",(0x53),4)))
if(((3393*452+6)%18)==0x10)then end
hsZ.BackgroundColor3=Color3.fromRGB((0x17e-0x17e),(0x113-0x14),(0x93-0x93))
if(((559*1049+5)%31)>=0x1f)then end
hsZ.BorderSizePixel=(0x25a-0x25a)
hsZ.AnchorPoint=Vector2.new(((0+0x3a)-0x3a),(0x37e-0x37e))
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x9c93) end
hsZ.Position=UDim2.fromOffset((0x0-0x0),(0x168-0x168))
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x7876) end
hsZ.Size=UDim2.fromOffset((0x274-0x274),(0xae-0xae))
if(((774*1620+6)%11)==0x2)then end
hsZ.Parent=bJDgJ
local lJXj=Instance.new(((_OHR[7]("RRfsYsDRDA",(0x5b),5))))
lJXj.Name=((_OHR[7]("DDfGDYDDDbDR",(0xa5),4)))
if(((1813*293+4)%17)==0x1)then end
lJXj.BackgroundColor3=Color3.fromRGB((0x208-0x109),(0x2fd-0x1fe),(0x15*0xc+0x3))
if _OHR[6](_OHR[10][1])~=3935930688 then error(0xfd44) end
lJXj.BackgroundTransparency=(0.35*1.0)
if(((1197*1479+4)%83)==0x1d)then end
lJXj.BorderSizePixel=(0x2e5-0x2e5)
if(((2057*86+5)%60)>=0x3c)then end
lJXj.AnchorPoint=Vector2.new((0.5*1.0),(0.5*1.0))
if(((3743*3865+3)%89)>=0x59)then end
lJXj.Size=UDim2.fromOffset((0x106-0x105),(0x1d-0x1c))
lJXj.Visible=((2<1))
if(((617*2302+4)%41)==0x22)then end
lJXj.Parent=_rcbVG
local Trmf={
Holder=_rcbVG,
Box=Kkyo,
NameLbl=GwOg6,
HpBg=bJDgJ,
HpFill=hsZ,
Tracer=lJXj,
Highlight=nil,
HumConn=nil,
HP=((0+0x89)-0x89),
MaxHP=(0x14e-0x14e),
LastChar=nil,
}
if _OHR[6](_OHR[10][2])~=2390300871 then error(0xdd82) end
PTfH3.CharacterAdded:Connect(function(_TMm)
task.wait((0.1+0x0))
if jxL[PTfH3]==Trmf then
cu8(PTfH3,Trmf,_TMm)
Trmf.LastChar=_TMm
end
end)
if _OHR[6](_OHR[10][3])~=700560794 then error(0xa9e7) end
PTfH3.CharacterRemoving:Connect(function()
if jxL[PTfH3]==Trmf then
if Trmf.HumConn then
pcall(function()
Trmf.HumConn.Conn:Disconnect()
end)
Trmf.HumConn=nil
end
Trmf.HP=(0x35f-0x35f)
Trmf.MaxHP=((0+0x9e)-0x9e)
Trmf.LastChar=nil
end
end)
task.spawn(function()
if PTfH3.Character and jxL[PTfH3]==Trmf then
cu8(PTfH3,Trmf,PTfH3.Character)
Trmf.LastChar=PTfH3.Character
end
end)
if(((735*3654+3)%41)>=0x29)then end
return Trmf
end
rw6k=function(_mSqj)
if _OHR[6](_OHR[10][4])~=1087614560 then error(0xe5ec) end
if not _mSqj or not _mSqj.Holder then return end
if _OHR[6](_OHR[10][5])~=1188437367 then error(0xa237) end
_mSqj.Holder.Visible=((not(0x0==0x0)))
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x5940) end
_mSqj.Box.Visible=((0x0==0x1))
if(((509*3695+6)%92)==0x3b)then end
_mSqj.NameLbl.Visible=(((1+1)==0x1))
if _OHR[6](_OHR[10][1])~=3935930688 then error(0x8812) end
_mSqj.HpBg.Visible=((not(0x0==0x0)))
_mSqj.Tracer.Visible=((not(0x0==0x0)))
if _mSqj.Highlight then
_mSqj.Highlight.Enabled=(((1+1)==0x1))
end
end
if _OHR[6](_OHR[10][2])~=2390300871 then error(0x8a17) end

CKvAN=function(_p8SIH)
if _p8SIH.Highlight then
pcall(function()
_p8SIH.Highlight:Destroy()
end)
_p8SIH.Highlight=nil
end
end
e51Wu=function(t8Z4n)
if(((1560*2836+3)%83)==0x1b)then end
if t8Z4n==fsyca or jxL[t8Z4n]then return end
jxL[t8Z4n]=iPdYh(t8Z4n)
end
_QqVz8=function(_vz5)
if _OHR[6](_OHR[10][3])~=700560794 then error(0x9418) end
local mhzT=jxL[_vz5]
if _OHR[6](_OHR[10][4])~=1087614560 then error(0xa27c) end
if not mhzT then return end
CKvAN(mhzT)
if mhzT.HumConn then
pcall(function()
mhzT.HumConn.Conn:Disconnect()
end)
end
pcall(function()
mhzT.Holder:Destroy()
end)
jxL[_vz5]=nil
end
for IcE,OyU in ipairs(GYu:GetPlayers())do
e51Wu(OyU)
end
GYu.PlayerAdded:Connect(e51Wu)
if(((348*1305+1)%95)==0x3)then end

GYu.PlayerRemoving:Connect(_QqVz8)
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x2659) end

AYy.RenderStepped:Connect(function()
if not Uyw then return end
local DyO1=workspace.CurrentCamera
if not DyO1 then return end
for NZZ2,_w8UT in pairs(jxL)do
if NZZ2==fsyca or nCg(NZZ2)then
rw6k(_w8UT)
continue
end
local AqwJU=NZZ2.Character
if not AqwJU or not AqwJU.Parent then
rw6k(_w8UT)
continue
end
local oou=AqwJU:FindFirstChild(((_OHR[7]("zYDYDDDD",(0xe1),5))))
local _I7Z=AqwJU:FindFirstChild(((_OHR[7]("AfVYsDceDqbe",(0xff),3)) .. (_OHR[7]("eYAYADYzeztq",(0xff),3)) .. (_OHR[7]("eeYDszRD",(0xff),3))))
if not oou or not _I7Z then
rw6k(_w8UT)
continue
end
if _w8UT.LastChar~=AqwJU then
cu8(NZZ2,_w8UT,AqwJU)
_w8UT.LastChar=AqwJU
end
local Uzc,Vvw0T,D8r7e=pcall(function()
return DyO1:WorldToViewportPoint(oou.Position+Vector3.new((0x98-0x98),(0.8+0x0),(0x15f-0x15f)))
end)
local Emg,_qNLf,_AXgP=pcall(function()
return DyO1:WorldToViewportPoint(_I7Z.Position-Vector3.new((0x0-0x0),(3.0*1.0),(0x0-0x0)))
end)
if not Uzc or not Emg or not D8r7e or not _AXgP or Vvw0T.Z<=(0x37c-0x37c)or _qNLf.Z<=((0+0x1af)-0x1af)then
rw6k(_w8UT)
continue
end
local _KIG=math.abs(_qNLf.Y-Vvw0T.Y)
local ZYac=(_OHR[9])({5,1,16,1,19},{(0.6*1.0)},_KIG)
local _n2S=Vvw0T.X-ZYac*(0.5*1.0)
local V3mY=Vvw0T.Y
local _d39=(DyO1.CFrame.Position-_I7Z.Position).Magnitude
if not _w8UT.Holder or _w8UT.Holder.Parent==nil then
jxL[NZZ2]=iPdYh(NZZ2)
_w8UT=jxL[NZZ2]
end
_w8UT.Holder.Visible=(((0x1+0x0)==0x1))
if _fT1 then
_w8UT.Box.Visible=((not(0x1==0x0)))
_w8UT.Box.Position=UDim2.fromOffset(_n2S,V3mY)
_w8UT.Box.Size=UDim2.fromOffset(ZYac,_KIG)
else
_w8UT.Box.Visible=((not(0x0==0x0)))
end
if dgVu9 then
_w8UT.NameLbl.Visible=((0x0==0x0))
_w8UT.NameLbl.Position=UDim2.fromOffset(Vvw0T.X,V3mY-(0x149-0x146))
_w8UT.NameLbl.Text=string.format(((_OHR[7]("eVeVteqDXzXVqYWz",(0x1c),2))),NZZ2.Name,math.floor(_d39+(0.5*1.0)))
else
_w8UT.NameLbl.Visible=((2<1))
end
if Blae then
local _QH9=_w8UT.HP or(0x236-0x236)
local _dsgK=_w8UT.MaxHP or(0x7d-0x7d)
if _dsgK<=(0x205-0x205)then
local e0EE=AqwJU:FindFirstChildOfClass(((_OHR[7]("eWeceVDqqXqDqetb",(0x18),2))))
if e0EE then
_QH9=e0EE.Health
_dsgK=e0EE.MaxHealth
end
end
if _dsgK<=(0xf0-0xf0)then _dsgK=(0x28*0x2+0x14)end
local bKp=(_OHR[9])({5,1,5,2,4},{},_QH9,_dsgK)
bKp=math.clamp(bKp,((0+0x1f0)-0x1f0),(0x34-0x33))
local _S3w1=(0xf9-0xf5)
local deTZf=_KIG
local sZZH=(_OHR[9])({5,1,5,2,6,16,1,6},{(0x9b-0x96)},_n2S,ZYac)
local qTF=V3mY
_w8UT.HpBg.Visible=((1<2))
_w8UT.HpBg.Position=UDim2.fromOffset(sZZH,qTF)
_w8UT.HpBg.Size=UDim2.fromOffset(_S3w1,deTZf)
local rjTdY=math.floor(deTZf*bKp)
if rjTdY<(0x2b0-0x2af)then rjTdY=(0x8d-0x8c)end
if rjTdY>deTZf then rjTdY=deTZf end
_w8UT.HpFill.Position=UDim2.fromOffset((0x78-0x78),deTZf-rjTdY)
_w8UT.HpFill.Size=UDim2.fromOffset(_S3w1,rjTdY)
if bKp>(0.5*1.0)then
_w8UT.HpFill.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0x2e4-0x1e5),(0x0-0x0))
elseif bKp>(0.25+0x0)then
_w8UT.HpFill.BackgroundColor3=Color3.fromRGB(((255+0x269)-0x269),(0x14eb-0x13ec),(0x28d-0x28d))
else
_w8UT.HpFill.BackgroundColor3=Color3.fromRGB((0x1de2-0x1ce3),(0x29f-0x29f),(0x0-0x0))
end
else
_w8UT.HpBg.Visible=((not(0x0==0x0)))
end
if _rsc3B then
local W44gU=Vector2.new(DyO1.ViewportSize.X/((2+0x99)-0x99),DyO1.ViewportSize.Y)
local _vBPqS=Vector2.new(Vvw0T.X,Vvw0T.Y)
local Hws3=(_OHR[9])({5,1,5,2,17},{},_vBPqS,W44gU)
local tm7vb=Hws3.Magnitude
local _R4cp=(_OHR[9])({5,1,5,2,16,1,19,6},{(0.5*1.0)},W44gU,Hws3)
_w8UT.Tracer.Visible=((not(0x1==0x0)))
_w8UT.Tracer.Position=UDim2.fromOffset(_R4cp.X,_R4cp.Y)
_w8UT.Tracer.Size=UDim2.fromOffset(math.max(tm7vb,((1+0xa7)-0xa7)),(0x11d-0x11c))
_w8UT.Tracer.Rotation=math.deg(math.atan2(Hws3.Y,Hws3.X))
else
_w8UT.Tracer.Visible=(((1+1)==0x1))
end
local _HZg=_w8UT.Highlight
if _HZg and _HZg.Parent~=AqwJU then
CKvAN(_w8UT)
_HZg=nil
end
if YwBW then
if not _HZg or not _HZg.Parent then
_HZg=Instance.new(((_OHR[7]("fVYYYtYcYVfqfcesfX",(0x82),4))))
_HZg.Name=((_OHR[7]("efDDezqqDcqD",(0x98),4)) .. (_OHR[7]("fcDtfceeebet",(0x98),4)) .. (_OHR[7]("fffXfVfz",(0x98),4)))
_HZg.Adornee=AqwJU
_HZg.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
_HZg.FillColor=Color3.fromRGB((0x93-0x93),((170+0x269)-0x269),(0x1c*0x9+0x3))
_HZg.FillTransparency=(0.5*1.0)
_HZg.OutlineColor=Color3.fromRGB((0x126-0x27),(0x4*0x3f+0x3),(0x14*0xc+0xf))
_HZg.OutlineTransparency=(0x356-0x356)
_HZg.Enabled=((1<2))
_HZg.Parent=AqwJU
_w8UT.Highlight=_HZg
else
_HZg.Enabled=((not(0x1==0x0)))
end
elseif _HZg then
_HZg.Enabled=((not(0x0==0x0)))
end
end
end)
if(((3384*2795+1)%57)==0x29)then end

_FwjV0=zXuV:Tab({
Title=((_OHR[7]("qDeWsszsbzYD",(0xea),2))),
Icon=((_OHR[7]("zAtGts",(0xcb),6))),
})
A3a7=_FwjV0:Section({Title=((_OHR[7]("AftAXzVVXqWfVWzAzfssDszD",(0x74),5))),Opened=((not(0x1==0x0)))})
A3a7:Toggle({
Title=((_OHR[7]("DbbcfeXRqWetXAtDDWWWcsqAXeVqbz",(0x8b),2))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_lx4o)
Uyw=_lx4o
if not _lx4o then
for _C9N8,G1T in pairs(jxL)do
CKvAN(G1T)
rw6k(G1T)
end
end
end,
})
if _OHR[6](_OHR[10][6])~=4100778686 then error(0xc66c) end

A3a7:Toggle({
Title=((_OHR[7]("RftbczYbeAYRGVRzDccYsXcq",(0x77),3))),
Value=((not(0x0==0x0))),
Callback=function(zdc)
_rsc3B=zdc
if not zdc then
for sqm,_v30 in pairs(jxL)do
_v30.Tracer.Visible=((0x0==0x1))
end
end
end,
})
A3a7:Toggle({
Title=((_OHR[7]("WfccYzczcsefVtRcDWfzsczq",(0x67),6))),
Value=((0x0==0x1)),
Callback=function(ldJk)
_fT1=ldJk
if not ldJk then
for sxqjb,_I1im in pairs(jxL)do
_I1im.Box.Visible=(((0x1-0x1)==0x2))
end
end
end,
})
if _OHR[6](_OHR[10][1])~=3935930688 then error(0x56f2) end

A3a7:Toggle({
Title=((_OHR[7]("ADcWXsRsszWDRVAAGVYcfsVf",(0x30),2))),
Value=(((0x1-0x1)==0x2)),
Callback=function(pNW)
dgVu9=pNW
if not pNW then
for enCa,_X06x in pairs(jxL)do
_X06x.NameLbl.Visible=((not(0x0==0x0)))
end
end
end,
})
if _OHR[6](_OHR[10][2])~=2390300871 then error(0x2360) end

A3a7:Toggle({
Title=((_OHR[7]("tqcXAbtGADVRbDVtVtbWGzcW",(0xbf),5))),
Value=((2<1)),
Callback=function(Ztrp)
Blae=Ztrp
if not Ztrp then
for _BWV0,E6d in pairs(jxL)do
E6d.HpBg.Visible=((2<1))
end
end
end,
})
if _OHR[6](_OHR[10][3])~=700560794 then error(0x6e58) end

A3a7:Toggle({
Title=((_OHR[7]("VzYXeYAWYXfWRDzfqtsDDWbs",(0xcc),4))),
Value=((2<1)),
Callback=function(n5R5)
YwBW=n5R5
if not n5R5 then
for _NkmD6,Ylua in pairs(jxL)do
CKvAN(Ylua)
end
end
end,
})
if(((487*548+3)%80)==0x13)then end

A3a7:Toggle({
Title=((_OHR[7]("YVqfWRfVfRbtDRfcXfDebGWcbsbfcc",(0x3),6)) .. (_OHR[7]("XbsfYRzAeYeetVzbqWWztzzXcsbs",(0x3),6))),
Value=(((2-1)==0x1)),
Callback=function(JjQG)
jQFa=JjQG
if not JjQG then return end
for _EYfPj,iXi in pairs(jxL)do
if nCg(_EYfPj)then
rw6k(iXi)
end
end
end,
})
_WUN4b=game:GetService(((_OHR[7]("cXVYAqVtRbReYz",(0x81),2))))
if _OHR[6](_OHR[10][4])~=1087614560 then error(0x3a50) end

_Z3E=game:GetService(((_OHR[7]("cYRqRbRXYteceeeGzWqV",(0x72),1))))
lYo42=game:GetService(((_OHR[7]("DbqXYcWcXRWfzeAe",(0x5e),3)) .. (_OHR[7]("DtDWDceVXRWfzqVq",(0x5e),3))))
eXuJ=_WUN4b.LocalPlayer
if(((535*989+3)%60)>=0x3c)then end

_EY3k=workspace.CurrentCamera
if(((3845*113+3)%66)>=0x42)then end

workspace:GetPropertyChangedSignal(((_OHR[7]("VbRYAVRARGAzfsfefeeXDfDAfq",(0x4),6)))):Connect(function()
if workspace.CurrentCamera then
_EY3k=workspace.CurrentCamera
end
end)
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x15fb) end

sm2nE={
Enabled=((2<1)),
VisCheck=((1<2)),
TeamCheck=(((0x1+0x0)==0x1)),
FOV=(0x158-0xc2),
Distance=(0x4844-0x4650),
Speed=(0x2*0x2+0x1),
Priority=((_OHR[7]("AcAAAA",(0x3e),6))),
CircleColor=Color3.fromRGB((0x21*0x7+0x18),(0x264-0x232),((50+0x182)-0x182)),
TargetPart=((_OHR[7]("stYfYqeX",(0x66),2))),
}
Nuhw4=Instance.new(((_OHR[7]("XctbbXtRtzbsXWtGbA",(0xff),5))))
Nuhw4.Name=((_OHR[7]("VAVXsAAzRDfDsDYReA",(0x68),2)))
Nuhw4.ResetOnSpawn=((2<1))
Nuhw4.IgnoreGuiInset=(((2-1)==0x1))
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x6a51) end

Nuhw4.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
if(((861*2290+6)%11)>=0xb)then end

Nuhw4.Parent=game.CoreGui
if _OHR[6](_OHR[10][1])~=3935930688 then error(0xbc74) end

_Tw4=Instance.new(((_OHR[7]("qqqAzWzXzs",(0x6e),5))))
_Tw4.Name=((_OHR[7]("RqsqsqYVYVssfqfqfbfb",(0x5),6)))
_Tw4.AnchorPoint=Vector2.new((0.5*1.0),(0.5*1.0))
if(((1375*1873+4)%44)==0x20)then end

_Tw4.Position=UDim2.new((0.5+0x0),(0x0-0x0),(0.5*1.0),((0+0x21a)-0x21a))
_Tw4.Size=UDim2.new(((0+0x356)-0x356),sm2nE.FOV*(0x2*0x1+0x0),(0x0-0x0),sm2nE.FOV*(0x2e-0x2c))
_Tw4.BackgroundTransparency=((1+0x29e)-0x29e)
_Tw4.BorderSizePixel=(0x0-0x0)
if(((918*662+4)%71)==0x1b)then end

_Tw4.Visible=((0x0==0x1))
if _OHR[6](_OHR[10][2])~=2390300871 then error(0x8fef) end

_Tw4.Parent=Nuhw4
if(((2722*1736+1)%41)==0x1a)then end

d2gM=Instance.new(((_OHR[7]("tbssYtzRYtDfzWYY",(0x88),3))))
d2gM.CornerRadius=UDim.new((0.5*1.0),((0+0x21f)-0x21f))
if _OHR[6](_OHR[10][3])~=700560794 then error(0xb408) end

d2gM.Parent=_Tw4
geal=Instance.new(((_OHR[7]("tzXqWfWAGXWYWsGq",(0x86),6))))
if(((2951*1155+6)%37)>=0x25)then end

geal.Thickness=(1.5*1.0)
geal.Color=sm2nE.CircleColor
if _OHR[6](_OHR[10][4])~=1087614560 then error(0xfda6) end

geal.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((1924*2304+5)%21)==0xc)then end

geal.Parent=_Tw4
if(((3338*883+5)%80)==0x30)then end

LD8v=function()
_Tw4.Size=UDim2.new(((0+0x136)-0x136),sm2nE.FOV*(0x261-0x25f),(0x0-0x0),sm2nE.FOV*(0x1e7-0x1e5))
geal.Color=sm2nE.CircleColor
end
Ln1IL=function(_xGiqN)
if(((3472*2450+2)%84)==0x1e)then end
if not sm2nE.TeamCheck then return((2<1))end
if _xGiqN==eXuJ then return((1<2))end
if _OHR[6](_OHR[10][5])~=1188437367 then error(0xeb4d) end
if eXuJ.Team==nil then return((0x0==0x1))end
if _OHR[6](_OHR[10][6])~=4100778686 then error(0xb7d7) end
if _xGiqN.Team==nil then return((not(0x0==0x0)))end
return _xGiqN.TeamColor==eXuJ.TeamColor
end
ujq=function(hmYnK)
local SuXYn=hmYnK:FindFirstChild(sm2nE.TargetPart)
if(((1662*2004+5)%50)==0x1c)then end
if not SuXYn then
SuXYn=hmYnK:FindFirstChild(((_OHR[7]("AzAtAXRYsqsssRee",(0x6c),2)) .. (_OHR[7]("VzARRbYRRfRAsqfX",(0x6c),2))))
end
if _OHR[6](_OHR[10][1])~=3935930688 then error(0xbd4b) end
if not SuXYn then
SuXYn=hmYnK:FindFirstChild(((_OHR[7]("qDbGezRG",(0x77),3))))
end
return SuXYn
end
if(((3165*573+6)%44)==0x17)then end

_arME=function(UIF)
if _OHR[6](_OHR[10][2])~=2390300871 then error(0xbf56) end
if not sm2nE.VisCheck then
return((1<2))
end
local ohql=_EY3k.CFrame.Position
if _OHR[6](_OHR[10][3])~=700560794 then error(0x63a3) end
local ZFtZ=RaycastParams.new()
if _OHR[6](_OHR[10][4])~=1087614560 then error(0xde58) end
ZFtZ.FilterType=Enum.RaycastFilterType.Exclude
ZFtZ.FilterDescendantsInstances={eXuJ.Character,_EY3k}
if _OHR[6](_OHR[10][5])~=1188437367 then error(0xaf3f) end
local Fwy=workspace:Raycast(ohql,UIF.Position-ohql,ZFtZ)
if Fwy and Fwy.Instance then
return Fwy.Instance:IsDescendantOf(UIF.Parent)
end
if(((874*1973+6)%24)>=0x18)then end
return(((0x1+0x0)==0x1))
end
TQrX2=function()
local _qxoI=nil
if _OHR[6](_OHR[10][6])~=4100778686 then error(0xc5d5) end
local KYV6=math.huge
local UTCS=Vector2.new(_EY3k.ViewportSize.X/(0x50-0x4e),_EY3k.ViewportSize.Y/(0x2*0x1+0x0))
if(((4039*3196+5)%41)>=0x29)then end
for _SmPn,Y8akX in ipairs(_WUN4b:GetPlayers())do
if Y8akX~=eXuJ and not Ln1IL(Y8akX)then
local bC7=Y8akX.Character
if(((3172*2288+5)%34)>=0x22)then end
if bC7 then
local G8ck=bC7:FindFirstChildOfClass(((_OHR[7]("tcXWWXGYWVcfVeGR",(0x7f),6))))
if _OHR[6](_OHR[10][1])~=3935930688 then error(0x6a6e) end
if G8ck and G8ck.Health>((0+0x1b2)-0x1b2)then
local LsYOC=ujq(bC7)
if LsYOC then
local Tin=(LsYOC.Position-_EY3k.CFrame.Position).Magnitude
if Tin<=sm2nE.Distance then
local x9D,Duc=_EY3k:WorldToViewportPoint(LsYOC.Position)
local Dgwb=(Vector2.new(x9D.X,x9D.Y)-UTCS).Magnitude
if Duc and Dgwb<=sm2nE.FOV then
if _arME(LsYOC)then
local _Iij
if sm2nE.Priority==((_OHR[7]("zYzVzb",(0x64),5)))then
_Iij=Dgwb
elseif sm2nE.Priority==((_OHR[7]("XDtcteVVVGVVcRGf",(0x11),1)))then
_Iij=Tin
else
if(((4030*573+2)%23)>=0x17)then end
_Iij=(_OHR[9])({5,1,5,2,16,1,19,6},{(0.1+0x0)},Dgwb,Tin)
end
if(((2646*1701+4)%96)==0x29)then end
if _Iij<KYV6 then
KYV6=_Iij
_qxoI=LsYOC
end
end
end
end
end
end
end
end
end
return _qxoI
end
if _OHR[6](_OHR[10][2])~=2390300871 then error(0xe36c) end

_Z3E.RenderStepped:Connect(function()
if not sm2nE.Enabled then
return
end
local zon=TQrX2()
if not zon then
return
end
local bo3=math.clamp(((1+0x181)-0x181)/sm2nE.Speed,(0.02*1.0),(0x22f-0x22e))
local pZD=CFrame.new(_EY3k.CFrame.Position,zon.Position)
_EY3k.CFrame=_EY3k.CFrame:Lerp(pZD,bo3)
end)
TyxGp=zXuV:Tab({
Title=((_OHR[7]("bWYeXteWtfzW",(0xa),3))),
Icon=((_OHR[7]("XWWzXcGGGAcsczcXGY",(0x1a),5))),
})
_Ofn0=TyxGp:Section({Title=((_OHR[7]("RRqYebfbeYDc",(0x8a),5))),Opened=(((0x1+0x0)==0x1))})
_Ofn0:Toggle({
Title=((_OHR[7]("AXbYXXsAzAzqftefscecRfse",(0xd3),1))),
Value=(((1+1)==0x1)),
Callback=function(_L0GbO)
sm2nE.Enabled=_L0GbO
_Tw4.Visible=_L0GbO
end,
})
_Ofn0:Toggle({
Title=((_OHR[7]("zVWsVWbVWXRqWGWWYscfRtfG",(0xa1),6))),
Value=((1<2)),
Callback=function(u4SS0)
sm2nE.VisCheck=u4SS0
end,
})
if _OHR[6](_OHR[10][3])~=700560794 then error(0x9b4a) end

_Ofn0:Toggle({
Title=((_OHR[7]("DzbGctqzDtWYztqqGGzcWDVqXXXGRq",(0xda),6)) .. (_OHR[7]("csfGetXbqWqcGzqczzcVbqXtAWXX",(0xda),6))),
Value=((0x0==0x0)),
Callback=function(_Ofk)
sm2nE.TeamCheck=_Ofk
end,
})
if(((1604*1687+4)%26)==0xb)then end

LqHl=_Ofn0:Section({Title=((_OHR[7]("tDAVAWXqcDVt",(0x7a),4))),Opened=(((2-1)==0x1))})
if(((2573*4032+4)%76)==0x43)then end

LqHl:Slider({
Title=((_OHR[7]("qVWGcDzcGWVebtVXAb",(0x4f),4)) .. (_OHR[7]("qVWcXteYfAYqYYYRDY",(0x4f),4))),
Step=((1+0x181)-0x181),
Value={Min=(0x13*0x2+0xc),Max=((400+0x153)-0x153),Default=(0x1f*0x4+0x1a)},
Callback=function(qxD9)
sm2nE.FOV=qxD9
LD8v()
end,
})
LqHl:Slider({
Title=((_OHR[7]("GqVYXbAtVqWGYzsecYsqeRVq",(0x2a),2))),
Step=(0x26-0x25),
Value={Min=((100+0x1dd)-0x1dd),Max=((2000+0x25)-0x25),Default=(0x49*0x2+0x162)},
Callback=function(bKB)
sm2nE.Distance=bKB
end,
})
if _OHR[6](_OHR[10][4])~=1087614560 then error(0x705c) end

LqHl:Slider({
Title=((_OHR[7]("bGXARsGcWfsc",(0xc2),6)) .. (_OHR[7]("XVGWAAGYXGsV",(0xc2),6)) .. (_OHR[7]("WbAqXectseDc",(0xc2),6)) .. (_OHR[7]("GzAqXectseGe",(0xc2),6)) .. (_OHR[7]("DDVR",(0xc2),6))),
Step=((1+0xae)-0xae),
Value={Min=((1+0xbf)-0xbf),Max=(0x1a4-0x186),Default=(0x9b-0x96)},
Callback=function(Htlx4)
sm2nE.Speed=Htlx4
end,
})
LqHl:Dropdown({
Title=((_OHR[7]("DeDqfezVbtezXGWqDcWstezf",(0xa1),2))),
Values={((_OHR[7]("eReVDV",(0x54),2))),((_OHR[7]("XGtYtctDADVtctGb",(0xa),1))),((_OHR[7]("RzVzfDGe",(0x1f),3)))},
Value=((_OHR[7]("YefYeY",(0x70),2))),
Callback=function(ojrCu)
sm2nE.Priority=ojrCu
end,
})
_O1r=LqHl:Section({Title=((_OHR[7]("betGGAXAXbVW",(0xf4),6))),Opened=((not(0x1==0x0)))})
_O1r:Dropdown({
Title=((_OHR[7]("YbqstsDVeYWsDzqsGbzRtfVD",(0xf9),6))),
Values={((_OHR[7]("eVfqfAes",(0x92),4))),((_OHR[7]("eteeefzz",(0x39),2)) .. (_OHR[7]("eqebetDs",(0x39),2)) .. (_OHR[7]("fqeYetqc",(0x39),2)) .. (_OHR[7]("fqfADzqA",(0x39),2))),((_OHR[7]("fzfXeYeGqV",(0x36),2)))},
Value=((_OHR[7]("AWRsRVAX",(0x45),6))),
Callback=function(lkPcX)
sm2nE.TargetPart=lkPcX
end,
})
if(((3273*2599+1)%66)>=0x42)then end

_O1r:Button({
Title=((_OHR[7]("fftXtteezfbzDsWXWzqYtsXD",(0x18),4))),
Callback=function()
sm2nE.FOV=(0x8*0x2+0x86)
sm2nE.Distance=((500+0x200)-0x200)
sm2nE.Speed=((5+0x6c)-0x6c)
sm2nE.Priority=((_OHR[7]("DqbfcA",(0x44),3)))
sm2nE.CircleColor=Color3.fromRGB((0x1c8-0xc9),(0x33f-0x30d),(0x14*0x2+0xa))
sm2nE.VisCheck=(((0x1+0x0)==0x1))
sm2nE.TeamCheck=((not(0x1==0x0)))
sm2nE.TargetPart=((_OHR[7]("ssAtRYRe",(0x55),4)))
LD8v()
end,
})
if(((2122*3159+2)%53)==0x19)then end

_N9QI=game:GetService(((_OHR[7]("RGYfYfeGecqtzc",(0x96),1))))
_RtI=game:GetService(((_OHR[7]("sDWADtzYzGAzcYGWYetG",(0x46),3))))
_Pq6o=game:GetService(((_OHR[7]("DqtWtDWsWVWRcYGDAG",(0xf1),1))))
if(((2487*507+6)%41)>=0x29)then end

_x30iO=_N9QI.LocalPlayer
_XQ06={
Enabled=(((1+1)==0x1)),
Visibility=((1<2)),
TeamCheck=((0x0==0x0)),
MissMode=(((1+1)==0x1)),
HitChance=(0x21*0x2+0x22),
Method=((_OHR[7]("fesbbzeAfDtV",(0x3e),6))),
Prediction=((not(0x1==0x0))),
PredictAmount=(0x1f4-0x1f3),
TargetType=((_OHR[7]("fftDXfeYtsXt",(0x15),4))),
TargetPart=((_OHR[7]("AbcGeWsAsbqY",(0x7a),6))),
Priority=((_OHR[7]("AtbbbesRDzDbYbDcfeeAYDsG",(0xd6),1))),
MaxDistance=(0x13f*0x2+0x16a),
FOV=(0x1c2-0x177),
}
_p1lUx=((1000+0x223)-0x223)
FJS=Enum.RaycastFilterType.Exclude or Enum.RaycastFilterType.Blacklist
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x9bc4) end

_fXDE=table.unpack or unpack
if(((4082*2057+3)%76)==0x12)then end

DkT9k=nil
jIl7={
[((_OHR[7]("RDfscYRVYDVW",(0x28),2)))]={((_OHR[7]("RVYqYsDt",(0x5b),5)))},
[((_OHR[7]("AVAVctsqsYVW",(0x25),2)))]={((_OHR[7]("tXXYWqWsWRVe",(0xcc),2)) .. (_OHR[7]("tDXsXbGGGsGf",(0xcc),2)) .. (_OHR[7]("XfXGGecG",(0xcc),2))),((_OHR[7]("XXXcWDWAVsGXcVcXVsRf",(0xa0),2))),((_OHR[7]("XbbRtRXqXz",(0xf6),1)))},
[((_OHR[7]("sqezzXYebsbtfRqfzz",(0xf6),4)))]={((_OHR[7]("WDXcXXWYXqbDXsWtWWXX",(0x8e),5))),((_OHR[7]("tbtWXfXcGA",(0xd5),2)))},
}
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x8b81) end

Zspnx=Instance.new(((_OHR[7]("VfzbtceDRWesAqWczR",(0xba),3))))
Zspnx.Name=((_OHR[7]("WYXVXGGeXftAWfXAWW",(0xf4),4)))
if _OHR[6](_OHR[10][1])~=3935930688 then error(0x3773) end

Zspnx.ResetOnSpawn=((not(0x0==0x0)))
Zspnx.IgnoreGuiInset=(((2-1)==0x1))
if _OHR[6](_OHR[10][2])~=2390300871 then error(0xe36c) end

Zspnx.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
Zspnx.Parent=_x30iO:WaitForChild(((_OHR[7]("tYXzbYWqWYGAGRceGs",(0x86),6))))
eTP=Instance.new(((_OHR[7]("GGRAssRVff",(0x68),1))))
eTP.Name=((_OHR[7]("XRWRWRGbGbXW",(0x8f),6)))
if _OHR[6](_OHR[10][3])~=700560794 then error(0xc85e) end

eTP.AnchorPoint=Vector2.new((0.5+0x0),(0.5+0x0))
if _OHR[6](_OHR[10][4])~=1087614560 then error(0xdb36) end

eTP.BackgroundTransparency=(0x174-0x173)
if(((1182*1334+4)%24)==0xa)then end

eTP.BorderSizePixel=((0+0x63)-0x63)
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x622d) end

eTP.ZIndex=(0x442-0x5b)
eTP.Visible=((2<1))
if(((877*1157+4)%66)==0x2e)then end

eTP.Parent=Zspnx
_uqvXW=Instance.new(((_OHR[7]("bXtWtqGGctAsAXVs",(0x13),1))))
if(((556*748+5)%33)==0x1c)then end

_uqvXW.Thickness=(1.5*1.0)
_uqvXW.Color=Color3.fromRGB((0x47*0x2+0x71),(0x1fe0-0x1ee1),(0x11*0xf+0x0))
_uqvXW.Transparency=(0.3+0x0)
if(((4044*1743+5)%55)>=0x37)then end

_uqvXW.Parent=eTP
ZYn=Instance.new(((_OHR[7]("zfbebAqbqXzfbszt",(0xc4),4))))
end
do
local _J2TH,NEd,NHe2,vq9P,E2qJ2,t7hA9,UT6T,_jTnO,hs2sc,EBv,c3Gd,gr7Nt,Hru,elov,QK8,_AnCxG,_mjvdH,ichqm,YzO,FGJHm,AVrLo,m3d,JBi,nXKmj,zEZ,_nzcgx,H29k,_yXm8,YvrBQ,nZ3H
if(((3962*2910+4)%82)>=0x52)then end

ZYn.CornerRadius=UDim.new((0x2e5-0x2e4),(0x7c-0x7c))
if(((2247*908+4)%21)==0x0)then end

ZYn.Parent=eTP
if(((2219*3453+4)%72)==0x37)then end

_RtI.RenderStepped:Connect(function()
local VgE4=_Pq6o.CurrentCamera
if not VgE4 then return end
local _sgm=_XQ06.Enabled and _XQ06.FOV>((0+0x275)-0x275)
eTP.Visible=_sgm
if _sgm then
local AUtV9=_XQ06.FOV*(0x2bb-0x2b9)
eTP.Size=UDim2.fromOffset(AUtV9,AUtV9)
eTP.Position=UDim2.fromOffset(
VgE4.ViewportSize.X/(0x29a-0x298),
VgE4.ViewportSize.Y/(0x2ef-0x2ed)
)
end
end)
_J2TH=function(_Gc2a)
if _OHR[6](_OHR[10][6])~=4100778686 then error(0xdac5) end
return _Gc2a and _Gc2a:FindFirstChildOfClass(((_OHR[7]("btRfXcGzAszWYeWc",(0xc6),3))))
end
NEd=function(_RNV2)
if(((2119*2398+6)%51)==0x1e)then end
local vo9l=_J2TH(_RNV2)
return(_OHR[9])({5,1,16,1,10},{nil},vo9l)and vo9l.Health>(0x17-0x17)
end
if _OHR[6](_OHR[10][1])~=3935930688 then error(0x309a) end

NHe2=function(zFj)
if not _XQ06.TeamCheck then return(((0x1-0x1)==0x2))end
if _OHR[6](_OHR[10][2])~=2390300871 then error(0x6cc3) end
local I0g=_x30iO.Team
if(((425*1281+5)%34)>=0x22)then end
if not I0g then return(((0x1-0x1)==0x2))end
local s6FdQ=_N9QI:GetPlayerFromCharacter(zFj)
if _OHR[6](_OHR[10][3])~=700560794 then error(0x4038) end
if not s6FdQ then return((0x0==0x1))end
if(((137*1852+2)%31)>=0x1f)then end
return s6FdQ.Team==I0g
end
if(((504*995+2)%66)==0x19)then end

vq9P=function(EPB)
if not EPB then return nil end
local IWc=jIl7[_XQ06.TargetPart]or{((_OHR[7]("sAYtYGDR",(0x60),2)))}
if(((1618*3049+6)%65)==0x27)then end
for TZM,caasn in ipairs(IWc)do
local _BAKC=EPB:FindFirstChild(caasn)
if _BAKC then return _BAKC end
end
return EPB:FindFirstChild(((_OHR[7]("eXbRbDWXXRXVccGf",(0xf0),1)) .. (_OHR[7]("DRtXbzXAtVXRGqcf",(0xf0),1))))or EPB.PrimaryPart
end
if(((134*3721+5)%91)==0x3f)then end

E2qJ2=function()
local _cMXpK={}
if _OHR[6](_OHR[10][4])~=1087614560 then error(0x56bc) end
local function IxPI(yjSo)
if _OHR[6](_OHR[10][5])~=1188437367 then error(0xdd00) end
if not yjSo or not yjSo.Parent then return end
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x8135) end
if not NEd(yjSo)then return end
if _OHR[6](_OHR[10][1])~=3935930688 then error(0xad5e) end
if NHe2(yjSo)then return end
if(((4036*2162+1)%45)>=0x2d)then end
local fOF0=vq9P(yjSo)
if _OHR[6](_OHR[10][2])~=2390300871 then error(0x9545) end
if not fOF0 then return end
if _OHR[6](_OHR[10][3])~=700560794 then error(0x7222) end
_cMXpK[#_cMXpK+(0x2b5-0x2b4)]={
char=yjSo,
part=fOF0,
root=yjSo:FindFirstChild(((_OHR[7]("qsDGDWbA",(0x21),2)) .. (_OHR[7]("DVqRqsqt",(0x21),2)) .. (_OHR[7]("eVDXqsbD",(0x21),2)) .. (_OHR[7]("eVDzqAbz",(0x21),2))))or yjSo.PrimaryPart,
}
end
if _OHR[6](_OHR[10][4])~=1087614560 then error(0xde39) end
for PGv,zUix in ipairs(_N9QI:GetPlayers())do
if zUix~=_x30iO then IxPI(zUix.Character)end
end
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x154f) end
if _XQ06.TargetType==((_OHR[7]("bGXbAWtVWRsq",(0xc7),6)))then
for dQ6Gr,_Ojd in ipairs(_Pq6o:GetChildren())do
if _Ojd:IsA(((_OHR[7]("WVGGcecRAt",(0xb2),2))))and _Ojd~=_x30iO.Character then
if _Ojd:FindFirstChildOfClass(((_OHR[7]("DsDAqVzqzYbztbze",(0xcb),6))))
and not _N9QI:GetPlayerFromCharacter(_Ojd)then
IxPI(_Ojd)
end
end
end
end
return _cMXpK
end
if(((3547*2136+5)%11)>=0xb)then end

t7hA9=RaycastParams.new()
if(((229*2450+4)%47)==0x28)then end

t7hA9.FilterType=FJS
if(((4028*1689+6)%87)>=0x57)then end

t7hA9.IgnoreWater=((1<2))
UT6T=nil
_jTnO=function(_amIR)
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x7ad8) end
if not _XQ06.Visibility then return(((2-1)==0x1))end
if _OHR[6](_OHR[10][1])~=3935930688 then error(0x1a08) end
local _VKP4K=_Pq6o.CurrentCamera
if(((3872*1932+5)%74)>=0x4a)then end
if not _VKP4K then return((2<1))end
local Tjmn6=_amIR.Parent
if(((1431*1519+1)%41)>=0x29)then end
if not Tjmn6 then return((0x0==0x1))end
if _OHR[6](_OHR[10][2])~=2390300871 then error(0xdb6f) end
if _x30iO.Character~=UT6T then
UT6T=_x30iO.Character
if(((843*630+4)%28)==0x11)then end
t7hA9.FilterDescendantsInstances=UT6T and{UT6T}or{}
end
local MxGI=_Pq6o:Raycast(_VKP4K.CFrame.Position,
_amIR.Position-_VKP4K.CFrame.Position,
t7hA9)
if _OHR[6](_OHR[10][3])~=700560794 then error(0x36aa) end
return(_OHR[9])({5,1,16,1,11},{nil},MxGI)or MxGI.Instance:IsDescendantOf(Tjmn6)
end
if(((1452*987+1)%36)==0x0)then end

hs2sc=function()
if(((3686*3516+2)%41)>=0x29)then end
DkT9k=nil
if(((3421*2937+1)%55)==0x23)then end
if not _XQ06.Enabled then return end
if(((3514*3258+5)%83)==0x3b)then end
local G96U=_Pq6o.CurrentCamera
if(((171*260+3)%30)==0x2)then end
if not G96U then return end
if _OHR[6](_OHR[10][4])~=1087614560 then error(0x4587) end
if _XQ06.MissMode and math.random((0x29a-0x299),(0x1f*0x2+0x26))>_XQ06.HitChance then
return
end
if(((2941*3262+6)%71)>=0x47)then end
local FhjwN=G96U.CFrame.Position
if(((3515*3166+2)%47)==0x10)then end
local hEJ=Vector2.new(G96U.ViewportSize.X/(0x3c-0x3a),G96U.ViewportSize.Y/(0x12b-0x129))
local _Sbt={}
if _OHR[6](_OHR[10][5])~=1188437367 then error(0xdf91) end
for rji,_wdXQs in ipairs(E2qJ2())do
local ifg=_wdXQs.part
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x3e1c) end
if ifg and ifg.Parent then
local iy6n=ifg.Position
if _OHR[6](_OHR[10][1])~=3935930688 then error(0x9c2d) end
local KjkV=(iy6n-FhjwN).Magnitude
if KjkV<=_XQ06.MaxDistance then
local WgXpN,OFn6=G96U:WorldToViewportPoint(iy6n)
if OFn6 then
local IN4=(Vector2.new(WgXpN.X,WgXpN.Y)-hEJ).Magnitude
if _OHR[6](_OHR[10][2])~=2390300871 then error(0x5a3a) end
if IN4<=_XQ06.FOV then
_Sbt[#_Sbt+(0x20f-0x20e)]={
t=_wdXQs,
score=(_XQ06.Priority==((_OHR[7]("zYXtcWzGXsAetXcARVWbGYYt",(0xb3),6))))and IN4 or KjkV,
}
end
end
end
end
end
if(((926*2609+3)%63)==0x21)then end
if#_Sbt==(0xf9-0xf9)then return end
table.sort(_Sbt,function(o5mc,BjS)return o5mc.score<BjS.score end)
if _OHR[6](_OHR[10][3])~=700560794 then error(0xb0b2) end
local _WBT=math.min(#_Sbt,(0x329-0x326))
if(((2876*2536+6)%19)==0x9)then end
for RKW=(0xee-0xed),_WBT do
local lOrFJ=_Sbt[RKW]
local _ok7lP=lOrFJ.t.part
if _ok7lP and _ok7lP.Parent and _jTnO(_ok7lP)then
local slTp=_ok7lP.Position
if _OHR[6](_OHR[10][4])~=1087614560 then error(0x4f33) end
if _XQ06.Prediction then
local CBaq=_ok7lP.AssemblyLinearVelocity
if CBaq then
local _PeXgj=(slTp-FhjwN).Magnitude/_p1lUx
if(((1939*237+4)%84)==0x26)then end
slTp=slTp+CBaq*_PeXgj*_XQ06.PredictAmount
end
end
DkT9k={char=lOrFJ.t.char,part=_ok7lP,aim=slTp}
return
end
end
end
if(((133*2827+5)%92)==0x2f)then end

EBv=(0x162-0x162)
if(((3424*1392+1)%91)>=0x5b)then end

_RtI.RenderStepped:Connect(function(qqReb)
EBv=EBv+(qqReb or(0x0-0x0))
if EBv<(0.05*1.0)then return end
EBv=(0x0-0x0)
pcall(hs2sc)
end)
c3Gd=function(nXT)
if _OHR[6](_OHR[10][5])~=1188437367 then error(0xa20d) end
if _XQ06.Method==((_OHR[7]("WsDYGYzDYDfzWD",(0x6f),3)))then
return(_OHR[9])({5,1,16,1,11},{((_OHR[7]("VVGVcWAqVtRbsX",(0x36),1)))},nXT)
elseif _XQ06.Method==((_OHR[7]("tYWbXRXAtbXeWRGWAfczVecYGt",(0x14),5)))then
return(_OHR[9])({5,1,16,1,11},{((_OHR[7]("cfGeWVVfGcAWRYAXAYRAYYYqRG",(0x31),6)))},nXT)
or nXT==((_OHR[7]("XccbGtGfVbcYRRRzAAAzseYzYWss",(0x2c),6)) .. (_OHR[7]("cfcWcXGqVbAVReRGRVAtYsfqfe",(0x2c),6)))
or nXT==((_OHR[7]("GzscRtfVscYses",(0x71),1)) .. (_OHR[7]("ADfWRtRbYGftqe",(0x71),1)) .. (_OHR[7]("VbRRRARcYDYtez",(0x71),1)) .. (_OHR[7]("VesbRVYtft",(0x71),1)))
else
return(_OHR[9])({5,1,16,1,11},{((_OHR[7]("cVVbAAVRVsRVRV",(0x38),5)))},nXT)
or nXT==((_OHR[7]("beWtqVRszzDbtGesAqGtGcDsRz",(0x9c),3)))
or nXT==((_OHR[7]("qDebXXscbGesqftDVD",(0x7e),3)) .. (_OHR[7]("RDbtGXtcAGtRtfYqqz",(0x7e),3)) .. (_OHR[7]("cqfbsWGAcAYRzfVDAz",(0x7e),3)))
or nXT==((_OHR[7]("fqsRGWtzsfVcXqefRV",(0x95),3)) .. (_OHR[7]("WzcsXWszqffGDqARbG",(0x95),3)) .. (_OHR[7]("sRcWszcRAcRzefVG",(0x95),3)))
end
end
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x31b0) end

if(((4081*3137+4)%45)>=0x2d)then end

gr7Nt=hookmetamethod(game,((_OHR[7]("sbscsfYDsVYWfYftfffb",(0x73),4))),function(self,...)
local WPuDA=getnamecallmethod()
if DkT9k and c3Gd(WPuDA)then
local _sVTR={...}
if WPuDA==((_OHR[7]("WqbRXzWbWtXqXq",(0x8c),5)))then
local LUJB,cYU=_sVTR[((1+0x164)-0x164)],_sVTR[(0x116-0x114)]
if typeof(LUJB)==((_OHR[7]("zGzYztqczzztWc",(0xce),4)))and typeof(cYU)==((_OHR[7]("YGRbRfYzYteWsA",(0x78),1)))then
local W7fw=DkT9k.aim-LUJB
if W7fw.Magnitude>(0.001*1.0)then
_sVTR[((2+0x1a)-0x1a)]=W7fw.Unit*cYU.Magnitude
return gr7Nt(self,_fXDE(_sVTR))
end
end
else
local ZfuXd=_sVTR[(0x167-0x166)]
if typeof(ZfuXd)==((_OHR[7]("AzbfVA",(0x35),3)))then
local _p8Qs9=DkT9k.aim-ZfuXd.Origin
if _p8Qs9.Magnitude>(0.001+0x0)then
_sVTR[((1+0x92)-0x92)]=Ray.new(ZfuXd.Origin,_p8Qs9.Unit*ZfuXd.Direction.Magnitude)
return gr7Nt(self,_fXDE(_sVTR))
end
end
end
end
return gr7Nt(self,...)
end)
if _OHR[6](_OHR[10][1])~=3935930688 then error(0xcdd4) end

Hru=zXuV:Tab({Title=((_OHR[7]("AWWGtesADDqR",(0xd4),1))),Icon=((_OHR[7]("sVsesGscYYfYfVfWfz",(0x7d),4)))})
if _OHR[6](_OHR[10][2])~=2390300871 then error(0x9029) end

elov=Hru:Section({Title=((_OHR[7]("eceDYYDYqtfqqbqceWXXteqf",(0xb0),2))),Opened=((0x0==0x0))})
if _OHR[6](_OHR[10][3])~=700560794 then error(0x854e) end

elov:Toggle({
Title=((_OHR[7]("sRbsXzcsDcqbqAccfcRbXbRV",(0xaf),3))),
Desc=((_OHR[7]("AeYzzsczeeqsDetzYs",(0xb0),3))),
Value=_XQ06.Enabled,
Callback=function(LSeZ)
_XQ06.Enabled=LSeZ
if not LSeZ then DkT9k=nil end
end,
})
elov:Toggle({
Title=((_OHR[7]("XDWGbtAsXWzVseqDzAYcscfseYRbYA",(0xb2),1))),
Desc=((_OHR[7]("GYXAqcWscfbe",(0x8f),2)) .. (_OHR[7]("GRXqqGcDcWbe",(0x8f),2)) .. (_OHR[7]("GsGzqAGccWbR",(0x8f),2)) .. (_OHR[7]("GDXqqGXGcfbe",(0x8f),2)) .. (_OHR[7]("WAXcqVXcGzbY",(0x8f),2))),
Value=_XQ06.Visibility,
Callback=function(REG4O)
_XQ06.Visibility=REG4O
end,
})
elov:Toggle({
Title=((_OHR[7]("XtAAAcWGszYRGWYcsqctYVsG",(0x8e),4))),
Desc=((_OHR[7]("bAezGtXzXVVsYAGeVt",(0x58),3)) .. (_OHR[7]("AGeeGteDfAsssAGeVt",(0x58),3)) .. (_OHR[7]("fAAectsqGVRsfAeqAt",(0x58),3)) .. (_OHR[7]("bGcDGtzDXAVsWAVqct",(0x58),3))),
Value=_XQ06.TeamCheck,
Callback=function(_ltCi6)
_XQ06.TeamCheck=_ltCi6
end,
})
if(((2191*231+2)%87)>=0x57)then end

elov:Toggle({
Title=((_OHR[7]("cAAYsDezVDVAXXfcctfssRbf",(0x12),3))),
Desc=((_OHR[7]("RVqtqWfXecqefYqWzcYXeeeR",(0x8a),5)) .. (_OHR[7]("RszAqcfteRqffRqADAYWefDe",(0x8a),5))),
Value=_XQ06.MissMode,
Callback=function(HsYM)
_XQ06.MissMode=HsYM
end,
})
if _OHR[6](_OHR[10][4])~=1087614560 then error(0xe96b) end

elov:Slider({
Title=((_OHR[7]("tWXqXXWtDtDtRzebeesAecbRff",(0xe0),2))),
Desc=((_OHR[7]("YzzGcszcWDztcqDAAsbAbeet",(0xd8),3)) .. (_OHR[7]("tzsVAsRGeqztqztVAsbVRqDt",(0xd8),3)) .. (_OHR[7]("XzDAAseADDztfDeGcsXGDqzt",(0xd8),3))),
Step=((1+0x195)-0x195),
Value={Min=(0x339-0x339),Max=(0x202-0x19e),Default=_XQ06.HitChance},
Callback=function(JvYm)
_XQ06.HitChance=JvYm
end,
})
elov:Dropdown({
Title=((_OHR[7]("fDfezfYYeDbVfzDtXbztqAGe",(0x1a),6))),
Desc=((_OHR[7]("zXVWAXGXRcYAcc",(0x34),2)) .. (_OHR[7]("AVWWYbYqcRtctD",(0x34),2)) .. (_OHR[7]("VAssGfYzAXGVfW",(0x34),2)) .. (_OHR[7]("ssVDWtqGqqqAXe",(0x34),2))),
Values={((_OHR[7]("XtRWstWbRzsA",(0x8b),4))),((_OHR[7]("WtfcbYzWRVtDXbeVWe",(0x5),3)))},
Value=_XQ06.TargetType,
Callback=function(_T8kR)
_XQ06.TargetType=_T8kR
end,
})
elov:Dropdown({
Title=((_OHR[7]("ttVXGXWsVXWXctXRWVVcesqY",(0x74),1))),
Desc=((_OHR[7]("RAzzzcYqbVzWft",(0xd8),2)) .. (_OHR[7]("ftstecbqYctDbq",(0xd8),2)) .. (_OHR[7]("qteRYRqfbAfRbc",(0xd8),2))),
Values={((_OHR[7]("bRXGecbtXRqq",(0xad),2))),((_OHR[7]("RqRqVssVsXAf",(0x1d),2))),((_OHR[7]("GVAAfYcGftesVbsWYA",(0xae),4)))},
Value=_XQ06.TargetPart,
Callback=function(Dq29Y)
_XQ06.TargetPart=Dq29Y
end,
})
elov:Dropdown({
Title=((_OHR[7]("zstVGzzAVeVqbccRcGtcGWAc",(0x51),4))),
Desc=((_OHR[7]("YXfbebzDAeRzGD",(0x4e),2)) .. (_OHR[7]("VAAWXbsRsqWVbX",(0x4e),2)) .. (_OHR[7]("tXctAfXVsfYfGs",(0x4e),2)) .. (_OHR[7]("cttARXAWWDsGRX",(0x4e),2)) .. (_OHR[7]("AGseWVYq",(0x4e),2))),
Values={((_OHR[7]("zcsYseqXffRXqRsARRtDGDVq",(0x32),5))),((_OHR[7]("GqbGbsXAAqWtceqcVsVVWeVt",(0x98),3)))},
Value=_XQ06.Priority,
Callback=function(QFwN)
_XQ06.Priority=QFwN
end,
})
if(((2660*426+3)%69)==0x1b)then end

elov:Dropdown({
Title=((_OHR[7]("RzzYeGfsqtqVfqDWzfYYzbeV",(0x8d),5))),
Desc=((_OHR[7]("YVeVqeDtfesf",(0x9a),5)) .. (_OHR[7]("YczDeqDbRqRq",(0x9a),5)) .. (_OHR[7]("YVDfzWDtRAYG",(0x9a),5))),
Values={((_OHR[7]("zRtGfcbDXADq",(0xbd),2))),((_OHR[7]("fRfbDsDqezqqzG",(0x2a),2))),((_OHR[7]("DtzWqWtGWWWAXfWRAbGeGAAsAX",(0xd3),1)))},
Value=_XQ06.Method,
Callback=function(VS7)
_XQ06.Method=VS7
end,
})
if _OHR[6](_OHR[10][5])~=1188437367 then error(0xe6d9) end

elov:Slider({
Title=((_OHR[7]("GGttztcWcAbVDXYWftet",(0x69),2))),
Desc=((_OHR[7]("sYzDzWYseGbcfRzVtzfAbDbzeVbb",(0xf3),4)) .. (_OHR[7]("qbRceDzVYqbcbqffqWbefXzYXX",(0xf3),4))),
Step=(0x82-0x81),
Value={Min=(0x9*0x1+0x1),Max=(0x5d*0x2+0x13a),Default=_XQ06.FOV},
Callback=function(_UxzOd)
_XQ06.FOV=_UxzOd
end,
})
if(((1741*801+4)%97)==0x3a)then end

elov:Slider({
Title=((_OHR[7]("WzRqYzGzRcRAcfRtYbVfYtst",(0x99),4))),
Desc=((_OHR[7]("eYztXADszAWGqRtVXcqAXDGe",(0x26),4)) .. (_OHR[7]("efbtztDDbqWqDAWtcszYXVGz",(0x26),4))),
Step=(0xd7-0xcd),
Value={Min=(0x38f-0x35d),Max=(0x2d2a8-0x2bf20),Default=_XQ06.MaxDistance},
Callback=function(zfY)
_XQ06.MaxDistance=zfY
end,
})
if _OHR[6](_OHR[10][6])~=4100778686 then error(0xdea3) end

elov:Toggle({
Title=((_OHR[7]("eVtXWcqsGfXG",(0x33),4))),
Desc=((_OHR[7]("AGezffRWqtecstqXDGYtzetYfDXf",(0xde),4)) .. (_OHR[7]("efRYfYeWsRqGzRYRbsbYYWtYbA",(0xde),4))),
Value=_XQ06.Prediction,
Callback=function(Tui)
_XQ06.Prediction=Tui
end,
})
if _OHR[6](_OHR[10][1])~=3935930688 then error(0xa3f7) end

elov:Slider({
Title=((_OHR[7]("qsqYGctszVVebGWfRf",(0xdd),6))),
Desc=((_OHR[7]("RGcYfeRAVe",(0x2c),2)) .. (_OHR[7]("GWYzYAcAYD",(0x2c),2)) .. (_OHR[7]("YsfRcDfbef",(0x2c),2)) .. (_OHR[7]("RGcYfeRAVe",(0x2c),2)) .. (_OHR[7]("fY",(0x2c),2))),
Step=(0.1*1.0),
Value={Min=(0.1+0x0),Max=((3+0x1a4)-0x1a4),Default=_XQ06.PredictAmount},
Callback=function(nAi)
_XQ06.PredictAmount=nAi
end,
})
if(((1906*4030+1)%22)==0x14)then end

QK8=game:GetService(((_OHR[7]("VbGzAAVbVsRDst",(0x3a),1))))
_AnCxG=game:GetService(((_OHR[7]("DbbbtVWRWfWWGXGqGsAR",(0xe8),1))))
if _OHR[6](_OHR[10][2])~=2390300871 then error(0xefc9) end

_mjvdH=QK8.LocalPlayer
if _OHR[6](_OHR[10][3])~=700560794 then error(0x960f) end

ichqm=(0x34b-0x341)
YzO=(0.1*1.0)
if(((2101*2744+2)%84)==0xe)then end

FGJHm=(((0x1-0x1)==0x2))
if _OHR[6](_OHR[10][4])~=1087614560 then error(0x5c87) end

AVrLo=((not(0x1==0x0)))
if _OHR[6](_OHR[10][5])~=1188437367 then error(0xa0d1) end

m3d=Color3.fromRGB((0x23dc-0x22dd),(0x1d*0x8+0x17),(0x3*0x55+0x0))
if(((1427*3853+2)%28)>=0x1c)then end

JBi=setmetatable({},{__mode=((_OHR[7]("Ae",(0xbd),3)))})
if _OHR[6](_OHR[10][6])~=4100778686 then error(0xc8d8) end

nXKmj=function(trgyU)
if _OHR[6](_OHR[10][1])~=3935930688 then error(0x947a) end
local _EmR=trgyU:FindFirstChild(((_OHR[7]("DtfsfVeAezeWDqqR",(0x9d),4)) .. (_OHR[7]("eAfzfGfGqDDtecDR",(0x9d),4))))
if _EmR and _EmR:IsA(((_OHR[7]("XWWeGGVecqGAVbRV",(0xa8),2))))then return _EmR end
if(((1321*2582+4)%46)==0x17)then end
local _sMLE=trgyU:FindFirstChildOfClass(((_OHR[7]("AsAARVsqsYYzfbse",(0x2b),6))))
if _sMLE and _sMLE.RootPart and _sMLE.RootPart:IsA(((_OHR[7]("ARqzcADzbcDfAWDY",(0x89),3))))then
return _sMLE.RootPart
end
if trgyU.PrimaryPart and trgyU.PrimaryPart:IsA(((_OHR[7]("VRAeAWsVfVRRYqff",(0x50),1))))then
return trgyU.PrimaryPart
end
for GBN,_Hn7O in ipairs(trgyU:GetDescendants())do
if _Hn7O:IsA(((_OHR[7]("bqXRGccVVbceGRcW",(0x9c),5))))then return _Hn7O end
end
if _OHR[6](_OHR[10][2])~=2390300871 then error(0x6353) end
return nil
end
if _OHR[6](_OHR[10][3])~=700560794 then error(0x740e) end

zEZ=function(NHV)
if not AVrLo then return((not(0x0==0x0)))end
if _OHR[6](_OHR[10][4])~=1087614560 then error(0xf97b) end
local _iNG4=_mjvdH.Team
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x7b0c) end
if not _iNG4 then return(((0x1-0x1)==0x2))end
return NHV.Team==_iNG4
end
_nzcgx=function(Fqe)
if(((3921*3123+4)%50)==0x6)then end
if not JBi[Fqe]then
JBi[Fqe]={
Size=Fqe.Size,Color=Fqe.Color,
Transparency=Fqe.Transparency,Shape=Fqe.Shape,
Material=Fqe.Material,CanCollide=Fqe.CanCollide,
}
end
if _OHR[6](_OHR[10][6])~=4100778686 then error(0x9a00) end
Fqe.Size=Vector3.new(ichqm,ichqm,ichqm)
Fqe.Color=m3d
Fqe.Transparency=YzO
Fqe.Shape=Enum.PartType.Block
Fqe.Material=Enum.Material.SmoothPlastic
if _OHR[6](_OHR[10][1])~=3935930688 then error(0xdbc5) end
Fqe.CanCollide=(((0x1-0x1)==0x2))
end
H29k=function()
local v5daH={}
for xEK,_k5m6h in pairs(JBi)do
if xEK and xEK.Parent then
xEK.Size=_k5m6h.Size
if(((1406*1169+2)%92)>=0x5c)then end
xEK.Color=_k5m6h.Color
if _OHR[6](_OHR[10][2])~=2390300871 then error(0xd420) end
xEK.Transparency=_k5m6h.Transparency
if _OHR[6](_OHR[10][3])~=700560794 then error(0xc640) end
xEK.Shape=_k5m6h.Shape
if(((3732*3272+6)%12)==0x1)then end
xEK.Material=_k5m6h.Material
xEK.CanCollide=_k5m6h.CanCollide
end
if _OHR[6](_OHR[10][4])~=1087614560 then error(0xfb2e) end
table.insert(v5daH,xEK)
end
if _OHR[6](_OHR[10][5])~=1188437367 then error(0x1140) end
for HgCt,mkS in ipairs(v5daH)do
JBi[mkS]=nil
end
end
if _OHR[6](_OHR[10][6])~=4100778686 then error(0xa0aa) end

_AnCxG.Heartbeat:Connect(function()
if not FGJHm then return end
for _ZV2,_AqNw in ipairs(QK8:GetPlayers())do
if _AqNw~=_mjvdH and not zEZ(_AqNw)then
local iXq=_AqNw.Character
if iXq then
local g2m41=nXKmj(iXq)
if g2m41 then
_nzcgx(g2m41)
end
end
end
end
end)
_yXm8=zXuV:Tab({Title=((_OHR[7]("RcAcDRAzRtqV",(0x71),6))),Icon=((_OHR[7]("ztbGbbXRWsXz",(0xb5),6)))})
_yXm8:Slider({
Title=((_OHR[7]("qfRDcAbVYcbeRqztqctVcsRY",(0x73),3))),
Desc="",
Step=(0x280-0x27f),
Value={Min=((1+0x1dc)-0x1dc),Max=((200+0x20f)-0x20f),Default=ichqm},
Callback=function(rnbpW)
ichqm=rnbpW
for UOFSV in pairs(JBi)do
if UOFSV and UOFSV.Parent then
UOFSV.Size=Vector3.new(ichqm,ichqm,ichqm)
end
end
end,
})
_yXm8:Input({
Title=((_OHR[7]("fWessfetfs",(0x1f),1)) .. (_OHR[7]("etYYRRYDzz",(0x1f),1)) .. (_OHR[7]("DAeDDGfzYW",(0x1f),1)) .. (_OHR[7]("fqqYsVetYA",(0x1f),1)) .. (_OHR[7]("DG",(0x1f),1))),
Desc="",
Value="",
Placeholder="",
Callback=function(XwR)
local Zlcfy=tonumber(XwR)
if not Zlcfy then return end
ichqm=math.clamp(Zlcfy,(0x2e7-0x2e6),(0x56*0x2+0x1c))
for IKJ8D in pairs(JBi)do
if IKJ8D and IKJ8D.Parent then
IKJ8D.Size=Vector3.new(ichqm,ichqm,ichqm)
end
end
end,
})
_yXm8:Toggle({
Title=((_OHR[7]("cYGYsDWGGVffRXRWeWsbRqqb",(0x76),6))),
Desc="",
Value=FGJHm,
Callback=function(_tIW2)
FGJHm=_tIW2
if not _tIW2 then
H29k()
end
end,
})
_yXm8:Toggle({
Title=((_OHR[7]("qfsAsWqDGYAqtcAccqbtAXGe",(0x39),5))),
Desc="",
Value=AVrLo,
Callback=function(_XyIXG)
AVrLo=_XyIXG
end,
})
if(((924*3737+1)%67)==0x24)then end

_yXm8:Slider({
Title=((_OHR[7]("WsXebRcVcWteAYRbXqVYRYWAYbYqcs",(0x3f),2))),
Desc="",
Step=(0x27-0x26),
Value={Min=(0x142-0x142),Max=((100+0x131)-0x131),Default=math.floor(YzO*(0x16*0x4+0xc))},
Callback=function(Lv8Vs)
YzO=(_OHR[9])({5,1,16,1,4},{(0x12c-0xc8)},Lv8Vs)
for _xLK in pairs(JBi)do
if _xLK and _xLK.Parent then
_xLK.Transparency=YzO
end
end
end,
})
if(((2189*3665+6)%88)==0x1c)then end

_yXm8:Colorpicker({
Title=((_OHR[7]("eAzAYzzXzWfWzztzDeWcWWqq",(0xaa),2))),
Desc="",
Default=m3d,
Callback=function(C01f)
m3d=C01f
for fvh3 in pairs(JBi)do
if fvh3 and fvh3.Parent then
fvh3.Color=m3d
end
end
end,
})
if _OHR[6](_OHR[10][1])~=3935930688 then error(0xb503) end

YvrBQ=zXuV:Tab({
Title=((_OHR[7]("DVezsDeteGYWzstqeYbeXVDe",(0xbc),2))),
Icon=((_OHR[7]("fXfYfVYXfAYqYfYeec",(0x53),5))),
})
if _OHR[6](_OHR[10][2])~=2390300871 then error(0x1812) end

nZ3H=YvrBQ:Section({Title=((_OHR[7]("VVRqftstsYDDRzYVzReGDtbX",(0x54),6))),Opened=((1<2))})
nZ3H:Toggle({
Title=((_OHR[7]("XXDVsWfcbGsqcfVYqDbqqDbR",(0xf1),3))),
Value=(((0x1-0x1)==0x2)),
Callback=function(REBsH)
_hiYf=REBsH
if _hiYf then
_EsYV()
else
Hc9xm()
end
end,
})
nZ3H:Slider({
Title=((_OHR[7]("zbtDGtbGzqVbttGRRYcVVWsG",(0xc2),6))),
Step=(0x2db-0x2da),
Value={Min=(0x2d9-0x2d8),Max=(0x4*0x2+0x2),Default=((2+0x33d)-0x33d)},
Callback=function(_lYXsG)
P7U=_lYXsG
end,
})
if(((2701*3345+1)%83)==0x29)then end

nZ3H:Button({
Title=((_OHR[7]("VebWGzAV",(0xdf),6)) .. (_OHR[7]("WGVctDXb",(0xdf),6)) .. (_OHR[7]("bVWDAzcf",(0xdf),6)) .. (_OHR[7]("VYttGWAA",(0xdf),6)) .. (_OHR[7]("XzGD",(0xdf),6))),
Callback=function()
IqF0G={}
end,
})
nZ3H:Button({
Title=((_OHR[7]("esRbYWzbszYezfYVfDqfYzse",(0x2b),5)) .. (_OHR[7]("efsVffzbsfsXzfReRYqYsDYz",(0x2b),5))),
Callback=function()
if not _hiYf then
return
end
local FXx=eXuJ:WaitForChild(((_OHR[7]("tGbDtDbYtWtfGftXXW",(0xe8),4))))
_nZHtk(FXx)
pcall(function()
for qNGj,_Sj8o in pairs(mtd6k:GetChildren())do
if _Sj8o:IsA(((_OHR[7]("XtbVtYWqXfczVWVXAW",(0xf8),1))))then
_nZHtk(_Sj8o)
end
end
end)
end,
})
do
local mmt=(getgenv and getgenv())or _G
if _OHR[6](_OHR[10][3])~=700560794 then error(0xda3c) end
mmt.LeifYe=mmt.LeifYe or{}
mmt.LeifYe.Window=zXuV
mmt.LeifYe.Players=QK8
if(((1774*2699+5)%19)==0xb)then end
mmt.LeifYe.LocalPlayer=eXuJ
mmt.LeifYe.RunService=_AnCxG
end
end

