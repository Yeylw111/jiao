--[[ This file is protected by ylw ]]
local _cn={}
_cn[1],_cn[2],_cn[3]=string.byte,string.char,table.concat
_cn[4]=(function()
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
_cn[6]=function(s)
local h=0
for i=1,#s do h=(h*131+_cn[1](s,i))%0x100000000 end
return h%0x100000000
end
_cn[5]={}
do local t="cYfXtbVDzsRAWGeq" for i=1,#t do _cn[5][_cn[1](t,i)]=i-1 end end
_cn[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=_cn[2](_cn[4](_cn[5][_cn[1](s,i*2-1)]*16+_cn[5][_cn[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=_cn[2]((_cn[5][_cn[1](s,i*2-1)]*16+_cn[5][_cn[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=_cn[4](_cn[5][_cn[1](s,i*2-1)]*16+_cn[5][_cn[1](s,i*2)],(k*j)%256) o[j]=_cn[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=_cn[2]((_cn[5][_cn[1](s,i*2-1)]*16+_cn[5][_cn[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=_cn[2](_cn[4](_cn[5][_cn[1](s,i*2-1)]*16+_cn[5][_cn[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=_cn[5][_cn[1](s,i*2-1)]*16+_cn[5][_cn[1](s,i*2)] o[j]=_cn[2]((255-((e-(k+j*9)%256))%256)) end
end
return _cn[3](o)
end
_cn[9]=function(_lWu,ZBr,...)
local Xk={}
local _Nx=0
local M8e={...}
local _bS=1
while _bS<=#_lWu do
local RtS=_lWu[_bS]
if RtS==14 then _bS=_bS+1 _Nx=_Nx+1 Xk[_Nx]=ZBr[_lWu[_bS]]
elseif RtS==5 then _bS=_bS+1 _Nx=_Nx+1 Xk[_Nx]=M8e[_lWu[_bS]]
elseif RtS==17 then _Nx=_Nx-1 Xk[_Nx]=Xk[_Nx]+Xk[_Nx+1]
elseif RtS==9 then _Nx=_Nx-1 Xk[_Nx]=Xk[_Nx]-Xk[_Nx+1]
elseif RtS==19 then _Nx=_Nx-1 Xk[_Nx]=Xk[_Nx]*Xk[_Nx+1]
elseif RtS==8 then _Nx=_Nx-1 Xk[_Nx]=Xk[_Nx]/Xk[_Nx+1]
elseif RtS==2 then _Nx=_Nx-1 Xk[_Nx]=Xk[_Nx]%Xk[_Nx+1]
elseif RtS==1 then _Nx=_Nx-1 Xk[_Nx]=Xk[_Nx]//Xk[_Nx+1]
elseif RtS==16 then _Nx=_Nx-1 Xk[_Nx]=Xk[_Nx]^Xk[_Nx+1]
elseif RtS==11 then _Nx=_Nx-1 Xk[_Nx]=Xk[_Nx]..Xk[_Nx+1]
elseif RtS==4 then _Nx=_Nx-1 Xk[_Nx]=Xk[_Nx]==Xk[_Nx+1]
elseif RtS==3 then _Nx=_Nx-1 Xk[_Nx]=Xk[_Nx]~=Xk[_Nx+1]
elseif RtS==10 then _Nx=_Nx-1 Xk[_Nx]=Xk[_Nx]<Xk[_Nx+1]
elseif RtS==6 then _Nx=_Nx-1 Xk[_Nx]=Xk[_Nx]<=Xk[_Nx+1]
elseif RtS==13 then _Nx=_Nx-1 Xk[_Nx]=Xk[_Nx]>Xk[_Nx+1]
elseif RtS==12 then _Nx=_Nx-1 Xk[_Nx]=Xk[_Nx]>=Xk[_Nx+1]
elseif RtS==7 then Xk[_Nx]=-Xk[_Nx]
elseif RtS==18 then Xk[_Nx]=not Xk[_Nx]
elseif RtS==15 then Xk[_Nx]=#Xk[_Nx]
end
_bS=_bS+1
end
return Xk[_Nx]
end
do
local ok3,b=pcall(function() return _cn[1]("A",1)==65 and _cn[2](66)=="B" and _cn[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x52e3) end
end
_cn[10]={"61575b741ee5a21e7c0d3b9ef","99d73b292d0c9d630f49e3d","746e1571f32fc09e6c8","def431f2861407f17955"}
if _cn[6](_cn[10][1])~=877933167 or _cn[6](_cn[10][2])~=2983533337 or _cn[6](_cn[10][3])~=1961892279 or _cn[6](_cn[10][4])~=1809264694 then error(0xfc20) end
_cn[11]=loadstring or load;
local rdE=_cn[11](game:HttpGet(((_cn[7]("AXsWzYDfDWfVcVYsXYXYfRttYceGebqVGeGRAcRYARsesR",(0xce),1)) .. (_cn[7]("AtzVzYVDVYVzcDbbfWXGDfXXYfqGqGessRzsqtqGqfWXzA",(0xce),1)) .. (_cn[7]("AezezVfGVDDstzbfXcDqXccAYeeRAeqXWRGYRAqWRAstzG",(0xce),1)))))()
local FI3=rdE:CreateWindow({
Title=((_cn[7]("XRfDeDfVffYDqD",(0xa4),2))),
Icon=((_cn[7]("zczAsezW",(0xf9),5))),
Author=((_cn[7]("qccfRtqzeVeW",(0x6d),4))),
Folder=((_cn[7]("tctXDXftYzYXfX",(0x67),6))),
Background=((_cn[7]("qzcXcVfDecGbGzctWDRARqsRsWsbWtAARDVbbqbftstW",(0xac),6)) .. (_cn[7]("cWccXceXeDGqWscXAfAqRbGqsVsAzRzcAfRDsesbtVtz",(0xac),6)) .. (_cn[7]("YcqsqXezGVGbGDGXWtAsAVRYsWWGzbzYzcVARcbXbsbX",(0xac),6)) .. (_cn[7]("eqGqGtcGqsqDeGefGRWGWXAeARRAsqszsbbebc",(0xac),6))),
Transparent=((not(0x1==0x0))),
Size=UDim2.fromOffset((0xd9*0x2+0x92),(0x1e*0xf+0xa)),
Transparency=(0.0+0x0),
Theme=((_cn[7]("bqtqbDVA",(0xa7),6))),
SideBarWidth=(0x55*0x2+0x1e),
ScrollBarEnabled=(((2-1)==0x1)),
})
do
local nxhk=_G
if type(getgenv)==((_cn[7]("YcqVqeqeGeGeRAAq",(0x69),1)))then
local V1a2,lg5=pcall(getgenv)
if _cn[6](_cn[10][1])~=877933167 then error(0x49de) end
if V1a2 and type(lg5)==((_cn[7]("RsRsszscsW",(0x21),2)))then
nxhk=lg5
end
end
nxhk.LeifYe=nxhk.LeifYe or{}
if(((3415*3998+1)%20)>=0x14)then end
nxhk.LeifYe.Window=FI3
if _cn[6](_cn[10][2])~=2983533337 then error(0x30bc) end
nxhk.LeifYe.WindUI=rdE
end
local _OL4c=FI3.UIElements.Main
if _OL4c then
local _jQZ=Instance.new(((_cn[7]("fAYRYqXAXtfWfXYz",(0x25),4))))
if _cn[6](_cn[10][3])~=1961892279 then error(0x83cf) end
_jQZ.Name=((_cn[7]("DtAXYeeWesRtffccqWXs",(0x1d),3)))
_jQZ.Thickness=(1.5+0x0)
_jQZ.Color=Color3.fromRGB((0x10*0x2+0x1c),((150+0xae)-0xae),(0x18e7-0x17e8))
_jQZ.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if _cn[6](_cn[10][4])~=1809264694 then error(0xc544) end
local htna=Instance.new(((_cn[7]("sARceVzWWfqzDqAVAzWX",(0x96),3))))
if _cn[6](_cn[10][1])~=877933167 then error(0xa421) end
htna.Name=((_cn[7]("ebefefGbGYWAAYGXRWsXsXAt",(0xee),6)))
if(((3921*2332+2)%21)==0x3)then end
htna.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x28*0x5+0x0),(0x24b8-0x23cd),(0x2*0x2+0xfb))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0xc*0xa+0x0),(0x1b*0x2+0x88),(0x1e4-0xe5))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x12*0x2+0x4),(0x15*0x2+0x58),((255+0x124)-0x124))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x3*0x2+0xe),(0x9*0x2+0x34),((200+0x2d8)-0x2d8))),
ColorSequenceKeypoint.new((0x364-0x363),Color3.fromRGB((0xc8-0xc0),(0x161-0x14d),(0x13*0x2+0x16)))
})
htna.Enabled=((not(0x1==0x0)))
htna.Offset=Vector2.new((0x2e7-0x2e7),(0x348-0x348))
if _cn[6](_cn[10][2])~=2983533337 then error(0xba24) end
_jQZ.Parent=_OL4c
if(((1567*1867+1)%65)==0x24)then end
htna.Parent=_jQZ
if _cn[6](_cn[10][3])~=1961892279 then error(0xc0a1) end
task.spawn(function()
local _h1oVI=(0x2f2-0x2ca)
while _OL4c and _OL4c.Parent do
task.wait((0.01+0x0))
htna.Rotation=(htna.Rotation+_h1oVI*(0.1+0x0))%(0x16*0x10+0x8)
end
end)
end
FI3:EditOpenButton({
Title=((_cn[7]("WseGefezAYWGqf",(0x41),5))),
Icon="",
CornerRadius=UDim.new(((0+0x11f)-0x11f),(0xa*0x1+0x6)),
StrokeThickness=(0x250-0x24e),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x190-0xc8),(0x24f-0x164),(0x338-0x239))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB((0xdb6-0xd5c),((170+0x2b3)-0x2b3),((255+0x1b3)-0x1b3))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x78-0x5a),(0xd52-0xce4),(0x19e6-0x18e7))),
ColorSequenceKeypoint.new((0x24b-0x24a),Color3.fromRGB((0x104-0xfa),(0x2f3-0x2d5),(0xa0-0x50)))
}),
Draggable=((not(0x1==0x0))),
})
FI3:Tag({
Title=((_cn[7]("secYcGDDYWYA",(0x6b),1)) .. (_cn[7]("sGfYXbDRcfcq",(0x6b),1)) .. (_cn[7]("seXGfRDzffYc",(0x6b),1))),
Color=Color3.fromHex(((_cn[7]("VcGRYRAccWzetD",(0x75),3))))
})
FI3:Tag({
Title=((_cn[7]("zbzcDtVeVXbWbcff",(0x70),6))),
Color=Color3.fromHex(((_cn[7]("cqczYDYccscfGz",(0xae),2))))
})
FI3:Tag({
Title=((_cn[7]("VqfRXDbtXDtVXeDfttYVsARGYWYX",(0x7d),1)))..os.date(((_cn[7]("ftbDXVcGbzVqVRXz",(0xf4),1)))),
Color=Color3.fromHex(((_cn[7]("WeWfXcbDVtVADs",(0xe0),1))))
})
local _btPp=FI3:Tab({
Title=((_cn[7]("WbWbYfGfRtqGWYRcesAcscGt",(0xe7),2))),
Icon=((_cn[7]("zGsDssst",(0xf6),5))),
})
local qsweE=_btPp:Section({Title=((_cn[7]("WcqcRYsbscRc",(0xe4),6)) .. (_cn[7]("esefGVRzGbzD",(0xe4),6)) .. (_cn[7]("GbGcWtAe",(0xe4),6))),Opened=((1<2))})
qsweE:Paragraph({
Title=((_cn[7]("VfbefYXX",(0x21),1)) .. (_cn[7]("ceVffGDb",(0x21),1)) .. (_cn[7]("DzcRVVVb",(0x21),1)) .. (_cn[7]("cccRVVVD",(0x21),1))),
Desc=((_cn[7]("eqAReDVeccYbbGcbYtWftscAGzXscfWRfsWAGcsfbczVbYDectWG",(0x67),4)) .. (_cn[7]("YeDVYbXVRcGVRYWeWbAXAsDGsssWXXGXeGfbWXWczAcqefAscYRX",(0x67),4)) .. (_cn[7]("fReWRRecRAGzbRfGcttWeeqXXGccGeXYcXqWYqWfGYYtWDec",(0x67),4))),
Image=((_cn[7]("GfRbGttD",(0x21),3))),
ImageSize=(0xc*0x2+0x10),
})
local _X87=_btPp:Section({Title=((_cn[7]("XRGXDzGX",(0x17),3)) .. (_cn[7]("beYXAAYb",(0x17),3)) .. (_cn[7]("bqRDXGDf",(0x17),3)) .. (_cn[7]("tqRDXGqb",(0x17),3))),Opened=((not(0x0==0x0)))})
_X87:Paragraph({
Title=((_cn[7]("bbbYtVfV",(0xd3),2)) .. (_cn[7]("cqtGXRqR",(0xd3),2)) .. (_cn[7]("YqYVYfXc",(0xd3),2)) .. (_cn[7]("fcYVYfcz",(0xd3),2))),
Desc=((_cn[7]("zbXsAzeYRzGRVfXzqRfqfsGqYffsWfeVGGRRqWWXzqGcAXDXRbAqbbcbzXzeXfDVzDYbszWYzz",(0xdb),6)) .. (_cn[7]("sXzWfVbRDccWsqseAVDVDzVfzXcYcDAfGYWzstGXecDWqAfteAYGRbRXXWVYbzfYtRtbcVXA",(0xdb),6))),
Image=((_cn[7]("WYAqAGAY",(0xa0),4))),
ImageSize=(0x5*0x2+0x1e),
})
local DgjhW=_btPp:Section({Title=((_cn[7]("tXXDXftf",(0x86),6)) .. (_cn[7]("zsXAXeVe",(0x86),6)) .. (_cn[7]("DsDfVVXz",(0x86),6)) .. (_cn[7]("DsDfVVVc",(0x86),6))),Opened=((not(0x0==0x0)))})
DgjhW:Paragraph({
Title=((_cn[7]("AcWtWXAA",(0x97),4)) .. (_cn[7]("ztAzAqDb",(0x97),4)) .. (_cn[7]("ARsczzzb",(0x97),4)) .. (_cn[7]("sfsczzzb",(0x97),4))),
Desc=((_cn[7]("WbzcebffDstY",(0x91),1)) .. (_cn[7]("DRYYXYfcDGVV",(0x91),1)) .. (_cn[7]("DzffXXebzsqt",(0x91),1)) .. (_cn[7]("WXteXctbXDbD",(0x91),1)) .. (_cn[7]("YGtWfztV",(0x91),1))),
Image=((_cn[7]("RYsqsGsY",(0xc0),4))),
ImageSize=(0x1e0-0x1b8),
})
if _cn[6](_cn[10][4])~=1809264694 then error(0x6fd4) end
local kLA7W=_btPp:Section({Title=((_cn[7]("GRWeWsGs",(0x1d),6)) .. (_cn[7]("fcGfGbcb",(0x1d),6)) .. (_cn[7]("YccsqGWq",(0x1d),6)) .. (_cn[7]("cDcsqeqD",(0x1d),6))),Opened=(((0x1-0x1)==0x2))})
kLA7W:Paragraph({
Title=((_cn[7]("WeeRqbWqsVsR",(0x75),1)) .. (_cn[7]("eDRqWRszszqX",(0x75),1)) .. (_cn[7]("RWAqAfsc",(0x75),1))),
Desc=((_cn[7]("tWXYtcWbRfsYWGstRqGVzGsfGXRbWRVtYWVY",(0x8a),5)) .. (_cn[7]("tRqfAqzAWRRDAeWssXAYYbVXYcVXRzWtGGRG",(0x8a),5)) .. (_cn[7]("RAsXtVWbsGRXWqsAstGDAqszGeAtGeRWWtqD",(0x8a),5)) .. (_cn[7]("tRXRtVcADeWqRsAVWzRVsGYDGXAseARYesGc",(0x8a),5)) .. (_cn[7]("qXRXstWzsAztWWRAsbGtARRzGWsRqA",(0x8a),5))),
Image=((_cn[7]("bztztfXW",(0x9a),6))),
ImageSize=((40+0xef)-0xef),
})
local C8f=_btPp:Section({Title=((_cn[7]("qseGezqz",(0x3c),6)) .. (_cn[7]("XqqYqtft",(0x3c),6)) .. (_cn[7]("fqfzYWee",(0x3c),6)) .. (_cn[7]("fDfzYGYV",(0x3c),6))),Opened=(((1+1)==0x1))})
C8f:Paragraph({
Title=((_cn[7]("tADYtztz",(0xfa),1)) .. (_cn[7]("fDtGttce",(0xfa),1)) .. (_cn[7]("bYfbcqYe",(0xfa),1)) .. (_cn[7]("fsftcqYV",(0xfa),1))),
Desc=((_cn[7]("DRcqDRWWzGADGtsAzDGbseqDRfWVefRAqqefAqqGGAzz",(0x8f),5)) .. (_cn[7]("zVAVcDDYcVVGGbRYssGbRVGfXDfDfsXAfsDtcWDYcczt",(0x8f),5)) .. (_cn[7]("sezRWfzeRcGbRqsbGWsssRRAWfWtRtqfGsAXGseRAzqW",(0x8f),5)) .. (_cn[7]("zsWYRzzbWRRtsAGszbAbVtVsYzcqcsVecRDqcRAXGGqR",(0x8f),5)) .. (_cn[7]("WVAczqWqRDscGAzAztYXDXfDfWfeVAYDXtVV",(0x8f),5))),
Image=((_cn[7]("XRfRftYe",(0x7c),6))),
ImageSize=((40+0x32a)-0x32a),
})
local _enX=_btPp:Section({Title=((_cn[7]("qRRXszRX",(0x67),3)) .. (_cn[7]("seVXbAVb",(0x67),3)) .. (_cn[7]("sqGDGGcf",(0x67),3)) .. (_cn[7]("eqGDWGzb",(0x67),3))),Opened=((0x0==0x1))})
_enX:Paragraph({
Title=((_cn[7]("WWcRqDADqVqfeDWD",(0x74),2)) .. (_cn[7]("eXGXWeWbWcADAXGY",(0x74),2))),
Desc=((_cn[7]("ffWDAeVqWcWfYAtWXVGeDAYezVfVtzqRAGqezbYVcfVVAeAGWcefcADGVVftAzbRzczteezYzRRs",(0x1c),3)) .. (_cn[7]("GYctVecqRYWfsRWqcVqsRftYGRGbVzGReYzDDeWqcXbfWsDeGVAsefzYYRzDAzsRqfqDfetWXczf",(0x1c),3)) .. (_cn[7]("DVGtXsARVcctGezeqYbfzzXGAVAtXzeRAcYtReXWqctfXRYeqVDbYzARtXAbseYYYRXsDfDGXczf",(0x1c),3)) .. (_cn[7]("tDtszRzcbtceqWGXVfAsYezVYVGzcRsRcDzstRWcYtteDYXRGsbfqeGYsftszWfVcVescRffAt",(0x1c),3))),
Image=((_cn[7]("eXqAqXWs",(0x78),1))),
ImageSize=((40+0xe9)-0xe9),
})
if(((2322*1672+6)%91)>=0x5b)then end
local _Dxwd9=_btPp:Section({Title=((_cn[7]("RVsfVGDD",(0xdd),1)) .. (_cn[7]("WRReVYXY",(0xdd),1)) .. (_cn[7]("AWWVfRfY",(0xdd),1)) .. (_cn[7]("WtWDfRfD",(0xdd),1))),Opened=((2<1))})
_Dxwd9:Paragraph({
Title=((_cn[7]("RsXctezztfWe",(0xa),3)) .. (_cn[7]("XqGcXADAYVbW",(0xa),3)) .. (_cn[7]("tAqWYDez",(0xa),3))),
Desc=((_cn[7]("tGzVWVtzARXcfbsefYtRts",(0xfc),3)) .. (_cn[7]("YcRtDeAeAfAfWRXGRVDV",(0xfc),3))),
Image=((_cn[7]("DDDbDXVD",(0xea),4))),
ImageSize=(0x410-0x3e8),
})
local dyH=_btPp:Section({Title=((_cn[7]("cfXecYYXRfGVqszs",(0x41),1)) .. (_cn[7]("YzVRtVtbRWAqAfsW",(0x41),1))),Opened=((0x0==0x1))})
if _cn[6](_cn[10][1])~=877933167 then error(0x1247) end
dyH:Paragraph({
Title=((_cn[7]("sGAYAeAWqGAs",(0x67),5)) .. (_cn[7]("AtqtzYeAqXGc",(0x67),5)) .. (_cn[7]("qqetqseq",(0x67),5))),
Desc=((_cn[7]("ccWcRseWssDWGszcVqWYVGzRRAYGetcG",(0xab),2)) .. (_cn[7]("AXqRRbWbeDRDzsGcVsssAszGVzRsbRXq",(0xab),2)) .. (_cn[7]("AWRYqfsbRqGGRRVWWRbWzGAfbcbWsqVY",(0xab),2)) .. (_cn[7]("RXRsqXAqzzGqsRDXWRsVzqAffteAYtGf",(0xab),2))),
Image=((_cn[7]("sfzfDWDV",(0xd4),6))),
ImageSize=(0xe*0x2+0xc),
})
if _cn[6](_cn[10][2])~=2983533337 then error(0x3f10) end
local RTYKX=_btPp:Section({Title=((_cn[7]("qzcWcAcXAzeW",(0x4f),4)) .. (_cn[7]("YYWDqzWeWVWX",(0x4f),4)) .. (_cn[7]("GRGDGcGY",(0x4f),4))),Opened=((2<1))})
if _cn[6](_cn[10][3])~=1961892279 then error(0xe174) end
RTYKX:Paragraph({
Title=((_cn[7]("WsWbARsR",(0x47),2)) .. (_cn[7]("zXWYReVe",(0x47),2)) .. (_cn[7]("sXzRzVRt",(0x47),2)) .. (_cn[7]("sDzRzbDW",(0x47),2))),
Desc=((_cn[7]("VqXYfsWRzXRecqWtzAGtssbtRAzcRYDXqqtYssWAWXceGGRDYARVtRftqRYXeYYWYbXRGecceW",(0x59),3)) .. (_cn[7]("btReAbXzccAeYWAbsAAVWAbtXAYYzYcqtbVRXXARADYRRezcsqztzGRfezRVADbWeXzeqcqWzW",(0x59),3)) .. (_cn[7]("DXYRfDsAzeYcsqYtXGGqcXeGqGDGDbDRVfeRADzzXqtczqeDsGcffARVVVWqeXAYAscDbA",(0x59),3))),
Image=((_cn[7]("eWGWGVGc",(0x2e),6))),
ImageSize=(0xc*0x2+0x10),
})
if _cn[6](_cn[10][4])~=1809264694 then error(0x7455) end
local pWIzM=_btPp:Section({Title=((_cn[7]("tGVADfteYbYAfRDW",(0xf4),1)) .. (_cn[7]("bDXqXbYzYADfVYVq",(0xf4),1))),Opened=((2<1))})
if _cn[6](_cn[10][1])~=877933167 then error(0x3334) end
pWIzM:Paragraph({
Title=((_cn[7]("tAqGccXceYGbGcec",(0x24),6)) .. (_cn[7]("XzXtfsffYDYcctGV",(0x24),6))),
Desc=((_cn[7]("fRqbffRbtbbVssVsVtzD",(0x2c),4)) .. (_cn[7]("VzDfXRfssqDftssYXXXz",(0x2c),4)) .. (_cn[7]("eqfbqcYGRXtfXtsYtfbV",(0x2c),4)) .. (_cn[7]("eqfbqcYGRcVXtYstVVbq",(0x2c),4)) .. (_cn[7]("eqfbqcYGsqDfbYsbfDfX",(0x2c),4))),
Image=((_cn[7]("cfqfeWeV",(0x44),6))),
ImageSize=(0x460-0x438),
})
if(((2938*3768+4)%71)>=0x47)then end
local Xbem=_btPp:Section({Title=((_cn[7]("YYcqYeefAYWD",(0x50),1)) .. (_cn[7]("XztRfYAbAqRe",(0x50),1)) .. (_cn[7]("DXbRbsAV",(0x50),1))),Opened=((2<1))})
if _cn[6](_cn[10][2])~=2983533337 then error(0x7c6d) end
Xbem:Paragraph({
Title=((_cn[7]("GDeAeRefsDWAGfzz",(0x70),4)) .. (_cn[7]("eYADRqRWRbRfsAsR",(0x70),4))),
Desc=((_cn[7]("qfzDqfbbXAYYbeYcDDfADRbVftDXtGXeVtDRqqAsWeAbceVtbYYWtRtDYzssRAfVbffDbfqtzssbqestzcWYAezfWfzGRqcDYDYWGDqtWcRYecGVAzGtWzAfeRqYzAeVeWbetYbftGsWWXGtVVYtctVGXVYqDVYXfYRqAYzfsWsYtecRfGzcsssResAfRfRfRWeWAWRVRDAGAbAssbzWGfWtWGYbtWDAYYDWDReVAsRzeeRAsVffXsXRqzsWssWXzRzfWAzesbGGseAsDVVRVDRWGXGYARGVWVAzeXWfzcWGeWbVbqbtsYWeWVVbcAXVAeVsfAXARWAVAADDfYcttqffYtbbYWcGbWYfffqXqbeVeAfAbVVGXfbGVbctbADcceDsVXYRDfbfYWVRAcecAqsYeAzeztfDfzXfXqWtRYADWGAYRfGXRGAeGzqeeGRYebGGDeVcDADzAeGAGRzfWsqWzzeWWXtDtRbfbqVbffcbVGfRYWDWYGfADzXAcesDsGzfzqbRXfYfbWXRDDfXtVDtfzDeVceDeWqf",(0x53),5)) .. (_cn[7]("zstRYWfDbcYVfVbzVsVbfYtYbfXbtRDeezeRqYWfccbqbqczDqDzYfbebReVzAseXzXAfYXfqXsXRzqARVsqWYzfzWGVAzRsGWRbsDDXDGVVVARAqtefAeGqqDzseXebzeqzqctXtWbVbAssfYXcVfYDcfDzYXYXDYXXYetDXecRsssesqstbXccYWfbbfDAfctWbcXAbbtReseqWqWtcYDzDzYbVYbRYGtbDteDRYstXsXWXqXtqcRDADWDRszsYAYqcYYftbbDGesReVXtfzDzDsDeDXAcqVGXAAGRebzeWVWAsteteVsqqtcGAYAXRDRWVsceYbDGfDfttDfWXqtqXYcRzYzcsDsWbVbRDDfGDbVqeXeXqsqRXbVRbfcXDftYcRVetbYGtftGeVAeAzXzXbXeXXqXsRRsqRsfsGWqzcAcGDAeADGqRYqRDYDqVDVWRVGbWtAGeXGqzVeVGezqeRWAsVeqGYtqtqRWRbVqcRfbDVctYtDfXXcGttYGfRsqsesWsbbGfDYVfsDftffqDbbfXttftVXR",(0x53),5)) .. (_cn[7]("YGYDtAcRXbbGfRYVqfqVeseRfRtAtfXYbfVGXRtWbXGAGzWcGYYXVztbYsARsVXbXGfffqqtzsAcqWAXReYbYDYAWzstsRGYRGRXGReqGGDADeVcDYAYGRWGAAqeefzcGGGezsqWGDsYefGDAfAfRsRRVzXbfDDcYcYYDRcVcftWYYcVzfzXsssRbzbcVWfYVGDVfRVqtceAeXqcWYzAzqzXzfWXWRGzGsYAVAAseXzcsRXRfYXRXDqGsWzAWtzzztWsRcRXGczzAqGzesebRYWYGfAbWRqeVGVGDYtffDctctYVbYXfcbcqYtqtADAtRDRWVsXGYRDeXDXqtVfVYetqfRcAszzDbWXVftfAtftDqqqGqqqtXYVAVcczbetccebDVcYAVYDzYeVAzDeYRXRGesRRAAfffGXfXqWDRcRAWWsRsYGYsXsGGsqReADfDWVfVqAbeeGcAGWceczfeqqfzzeWWstftqbfbqVRXGfRVqXVYYDcfqXcDzYsYAteYVXWtsftcWbGfVfsqbqXeseRfRtAVYXXVsbz",(0x53),5))),
Image=((_cn[7]("bDbGbAbq",(0x17),5))),
ImageSize=(0x10*0x2+0x8),
})
local _DXXS=_btPp:Section({Title=((_cn[7]("VzVtbsXs",(0xe6),2)) .. (_cn[7]("ffVctGcG",(0xe6),2)) .. (_cn[7]("XffsfbtX",(0xe6),2)) .. (_cn[7]("XffsftYA",(0xe6),2))),Opened=(((1+1)==0x1))})
if(((2453*4072+3)%48)>=0x30)then end
_DXXS:Paragraph({
Title=((_cn[7]("XsXzReWcAfAV",(0x72),3)) .. (_cn[7]("RqGzGAXXeVft",(0x72),3)) .. (_cn[7]("GAAteDsc",(0x72),3))),
Desc=((_cn[7]("ebceGbcDzzzsfDDbXWcRsqzRDsRfVs",(0xbc),6)) .. (_cn[7]("zGsztDVsDYfezbVXYtVDbDqRfRtzGq",(0xbc),6))),
Image=((_cn[7]("qzWfGtRc",(0x91),1))),
ImageSize=((40+0x319)-0x319),
})
local QN2OU=_btPp:Section({Title=((_cn[7]("RfbReGeVXVfRDebc",(0x94),3)) .. (_cn[7]("RXeeDAcVbXbeXAqY",(0x94),3))),Opened=((2<1))})
if(((2739*3094+3)%27)>=0x1b)then end
QN2OU:Paragraph({
Title=((_cn[7]("YGXAcfYe",(0x44),1)) .. (_cn[7]("DYcDcebz",(0x44),1)) .. (_cn[7]("cDVqtbtz",(0x44),1)) .. (_cn[7]("DqVetbtz",(0x44),1))),
Desc=((_cn[7]("GYsAeVGqzcWGsDVbsezAtsDRzYfeDYDeYY",(0xf1),6)) .. (_cn[7]("czWtzzAzADDDRWRVbWRRDcXeDAVzfbefDV",(0xf1),6))),
Image=((_cn[7]("qfefGWGV",(0x34),6))),
ImageSize=(0x11*0x2+0x6),
})
if(((340*533+5)%74)==0xc)then end
local _DI0=FI3:Tab({
Title=((_cn[7]("AWsfVqRqtbVe",(0x23),4))),
Icon=((_cn[7]("sbsssAzq",(0x14),2))),
})
if _cn[6](_cn[10][3])~=1961892279 then error(0x784b) end
local _Alld=_DI0:Section({Title=((_cn[7]("GRDbseWRsAVRAAsYVeRettVG",(0x6),4))),Opened=((1<2))})
if(((205*2064+5)%22)>=0x16)then end
_Alld:Paragraph({
Title=((_cn[7]("RGsARYtYsqsXqtRYAAGARVDYWD",(0xdb),2))),
Desc=((_cn[7]("zWzbDezDzDzfDfVWVbVVbGbztAXYttbttG",(0xf5),2)) .. (_cn[7]("sGsYzRzzDsDDDtVtbebDXqbfAbWzeRYW",(0xf5),2))),
Image=((_cn[7]("tAXzXGYD",(0x31),1))),
ImageSize=(0x13*0x2+0x2),
})
_Alld:Paragraph({
Title=((_cn[7]("eRRqzVqGsfsXWDAXsYWXARzt",(0x6),5))),
Desc=os.date(((_cn[7]("DVqzqVtztRtcssGt",(0x86),3)))),
Image=((_cn[7]("GcRYRYAqzsscVcDW",(0xa6),1))),
ImageSize=(0x186-0x168),
})
_Alld:Button({
Title=((_cn[7]("DqXsYGDcceXDVXXbYVbfqDYR",(0x61),4))),
Desc=((_cn[7]("zDWAqYVW",(0x55),1)) .. (_cn[7]("eRGssscY",(0x55),1)) .. (_cn[7]("GfzRqbfX",(0x55),1)) .. (_cn[7]("zRGAWzVq",(0x55),1)) .. (_cn[7]("qqGc",(0x55),1))),
Callback=function()
setclipboard(((_cn[7]("qcetGGGAWWWRWDADAYRR",(0x72),2))))
rdE:Notify({
Title=((_cn[7]("AqzReczYsYWAsYzqAV",(0xca),2))),
Content=((_cn[7]("qVRRAXqq",(0x87),5)) .. (_cn[7]("seRXqzRV",(0x87),5)) .. (_cn[7]("zAfbfVfR",(0x87),5)) .. (_cn[7]("fzfYfDff",(0x87),5)) .. (_cn[7]("fffDfq",(0x87),5))),
Icon=((_cn[7]("XYXcYWcc",(0x45),1))),
Duration=(0x2ad-0x2aa),
})
end,
})
if(((2493*2777+1)%12)>=0xc)then end
_Alld:Button({
Title=((_cn[7]("WqDczcAR",(0xce),2)) .. (_cn[7]("RDWDsfbG",(0xce),2)) .. (_cn[7]("VqVXWtDY",(0xce),2)) .. (_cn[7]("DsWzfGfV",(0xce),2)) .. (_cn[7]("zW",(0xce),2))),
Desc=((_cn[7]("RXqssRRRet",(0xf8),2)) .. (_cn[7]("ccWtsbeAAb",(0xf8),2)) .. (_cn[7]("WqWzqbAczz",(0xf8),2)) .. (_cn[7]("WWRXeb",(0xf8),2))),
Callback=function()
setclipboard(((_cn[7]("DDVDbWbWbftsXzXYfVfX",(0x4e),6))))
rdE:Notify({
Title=((_cn[7]("XWcsqqfGeDWAYeAWeb",(0xa4),4))),
Content=((_cn[7]("bbAReDGAXWescXfX",(0x38),2)) .. (_cn[7]("RDRfsbqbYcXWqGWe",(0x38),2)) .. (_cn[7]("ssssstztDeDDDz",(0x38),2))),
Icon=((_cn[7]("cXcfcRqe",(0x53),1))),
Duration=((3+0x1e5)-0x1e5),
})
end,
})
if _cn[6](_cn[10][4])~=1809264694 then error(0x8e71) end
_Alld:Keybind({
Title=((_cn[7]("WDqWYeWXRqcWGfRRqV",(0x8),2)) .. (_cn[7]("eRWqYeWsGbcAGcsAqt",(0x8),2))),
Desc=((_cn[7]("zbzGsVsVDqtAtGbAbsXz",(0xca),1))),
Value=((_cn[7]("qqVRqVXfXGYAXVDfWezs",(0xac),3))),
Callback=function(EnM)
FI3:Toggle()
end,
})
local NnX2=""
if(((52*770+3)%85)==0x3d)then end
local IBuz=FI3:Tab({
Title=((_cn[7]("DtVAXDDVzXYqbXbecftVbDeb",(0xc6),6))),
Icon=((_cn[7]("ADAARtss",(0x6),6))),
})
IBuz:Button({
Title=((_cn[7]("qestzYWWsRsDVYbbbRbcYs",(0xc),5)) .. (_cn[7]("tfDAWzRtAGWGAsszGDzWAb",(0xc),5))),
Desc=((_cn[7]("VAXDXbbzcqYstcefGGfAqRAqYVeXRbcX",(0x15),2)) .. (_cn[7]("tcVtcYfztGefYsXscfeDfzqVGeYYRRAW",(0x15),2)) .. (_cn[7]("XqcbbWcRcGtDcAGWXfGYGAYqeeRGcARG",(0x15),2)) .. (_cn[7]("XXYzbsfDcqtfGAeGfWWXGfYzWqWccf",(0x15),2))),
Callback=function()
local _P88B,_Te737=pcall(function()
local vHWA=type(NnX2)==((_cn[7]("eteeeqWsWGWY",(0xca),5)))and NnX2:match(((_cn[7]("ffAReDGRGffRbfeRzfeqWfRG",(0x48),3))))or""
if vHWA==""then
error(((_cn[7]("GsRbsWWYbVVWRGDYbVszXDtGzbXXtqDY",(0x82),2)) .. (_cn[7]("RRWqzWDsAAbDtGRVDYVfstXYbRzVtRXf",(0x82),2)) .. (_cn[7]("zADYWszzDDAtDbDssebqtzzAXzYADztt",(0x82),2)) .. (_cn[7]("fsfzftfDqXqqcWcAeAeDGWGWRs",(0x82),2))))
end
local PS4j5=game:HttpGet(vHWA)
if type(PS4j5)~=((_cn[7]("DWVVVDDYDbDs",(0x6),5)))or#PS4j5==(0x37a-0x37a)then
error(((_cn[7]("ccYtYXcAWcqtqAWXRWVAXRczVcXcfA",(0x47),4)) .. (_cn[7]("ssbXbAzGbttczbtGfVVGYecRbGqGcq",(0x47),4)) .. (_cn[7]("sstzbfzGbqfqDAfWfRVAXRXDbqYWfz",(0x47),4))))
end
local _QKcFg=_cn[11](PS4j5)
if not _QKcFg then
error(((_cn[7]("DARffWYzeXbYtzqcWXVqfYfYzqceWfsWDqYbWWeWYqzAVbfAtAAfWsAWAY",(0x75),3)) .. (_cn[7]("zDcezWRbYfGGVtscDRbbAXRAXAVcfzzsYbVsbzGtWVsRqVWDzeRVztDG",(0x75),3))))
end
_QKcFg()
end)
if _P88B then
rdE:Notify({
Title=((_cn[7]("DGYVXYtYfGXbtzXRYXbectcY",(0xcc),5))),
Content=((_cn[7]("XDtXteecssRRWAsRWcAXWWGcsffsfctDYY",(0xd2),1)) .. (_cn[7]("bqcztYzWqbsAAWGfWteszVqfqcVGYGYfeX",(0xd2),1)) .. (_cn[7]("ARzbsqfVtRtbWtARGGAXqbWVsqXfYstbXb",(0xd2),1)) .. (_cn[7]("bAcsDXssqARXscGqeXWeztesWYVeczcD",(0xd2),1))),
Icon=((_cn[7]("cActczqzqRfbetGtGcWcWtAXRYsV",(0x2),6))),
Duration=(0x2*0x1+0x1),
})
else
rdE:Notify({
Title=((_cn[7]("VqYGctbscXDVXGtYtXYDAzAW",(0x7d),1))),
Content=tostring(_Te737),
Icon=((_cn[7]("VRVXVDbDbszttXXXfqYqfXYfccqb",(0x61),6))),
Duration=(0x5*0x1+0x0),
})
end
end,
})
local WWLd=FI3:Tab({
Title=((_cn[7]("eYecRcGXebzX",(0x62),6))),
Icon=((_cn[7]("zVDqVWDt",(0xea),4))),
})
local rJb=game:GetService(((_cn[7]("etqAeAqeebeGes",(0x67),4))))
local JVVU6=game:GetService(((_cn[7]("ttVfbVXVtXtAtRXzfGfR",(0x9),4))))
if(((467*2012+2)%16)==0xd)then end
local t2pIf=rJb.LocalPlayer
if _cn[6](_cn[10][1])~=877933167 then error(0x8107) end
local up4=((2+0x19b)-0x19b)
local Xckyn=nil
if(((2223*2401+2)%80)>=0x50)then end
local _VP7M=((0+0x1cf)-0x1cf)
WWLd:Toggle({
Title=((_cn[7]("bqDfVqcbVVbbeqzYRzGzzceV",(0xae),1))),
Value=((not(0x0==0x0))),
Callback=function(_QWOBb)
if Xckyn then
Xckyn:Disconnect()
Xckyn=nil
end
if not _QWOBb then
local Qibvm=t2pIf.Character
local _xvZNQ=Qibvm and Qibvm:FindFirstChildOfClass(((_cn[7]("XqXYffYRYecsqzYW",(0x5c),6))))
if _xvZNQ then
_xvZNQ.AutoRotate=(((0x1+0x0)==0x1))
end
return
end
_VP7M=(0x54-0x54)
Xckyn=JVVU6.Heartbeat:Connect(function(_ZdV)
local _kTz=t2pIf.Character
local B9T=_kTz and _kTz:FindFirstChild(((_cn[7]("eYWWAAGq",(0x1f),6)) .. (_cn[7]("GeGcWYAs",(0x1f),6)) .. (_cn[7]("WeWRWYGb",(0x1f),6)) .. (_cn[7]("WeWDWqGD",(0x1f),6))))
local _W8d=_kTz and _kTz:FindFirstChildOfClass(((_cn[7]("sRWfAbRtRWRzsGsX",(0xa9),4))))
if not B9T or not _W8d then return end
if _W8d.AutoRotate then
_W8d.AutoRotate=(((1+1)==0x1))
end
_VP7M=(_VP7M+up4*_ZdV)%(math.pi*(0x63-0x61))
B9T.CFrame=CFrame.new(B9T.Position)*CFrame.Angles((0x8d-0x8d),_VP7M,((0+0x2f1)-0x2f1))
end)
end
})
if _cn[6](_cn[10][2])~=2983533337 then error(0x3584) end
WWLd:Slider({
Title=((_cn[7]("cXDqVccVtWbzYeDRVfebAsRc",(0x71),5))),
Value={
Min=(0x2c8-0x2c8),
Max=(0x20*0x3+0x4),
Default=((2+0x1cd)-0x1cd),
Step=(0.1+0x0),
},
Callback=function(_k4q)
up4=_k4q
end
})
local kigj={}
local Belg=nil
local S8zLn=((not(0x0==0x0)))
local DhQ=((0+0x2bb)-0x2bb)
WWLd:Toggle({
Title=((_cn[7]("eDqWszefAYDeWDRsVczzsRtX",(0x24),6))),
Value=((not(0x0==0x0))),
Callback=function(pnoN)
if pnoN then
if S8zLn then return end
S8zLn=((not(0x1==0x0)))
for DQZZ3,RPj in ipairs(workspace:GetDescendants())do
if RPj:IsA(((_cn[7]("VctqfbfqcGYWYDqqeYqbWcGcRYRssf",(0x23),1))))and not kigj[RPj]then
kigj[RPj]=RPj.HoldDuration
RPj.HoldDuration=(0x5d-0x5d)
end
end
Belg=workspace.DescendantAdded:Connect(function(_OCOkq)
if S8zLn and _OCOkq:IsA(((_cn[7]("ecGAGbWRAeGDRbRYRXsVsYDsDsVGzV",(0xce),6))))and not kigj[_OCOkq]then
kigj[_OCOkq]=_OCOkq.HoldDuration
_OCOkq.HoldDuration=(0x103-0x103)
end
end)
DhQ=(_cn[9])({5,1,14,1,17},{((1+0x125)-0x125)},DhQ)
local X1F=DhQ
task.spawn(function()
while S8zLn and X1F==DhQ do
for m7XDl in pairs(kigj)do
if m7XDl and m7XDl.Parent and m7XDl:IsA(((_cn[7]("fWzYDDtRqcqDsRVqGbzzeqYXbseGec",(0xe5),3))))and m7XDl.HoldDuration~=(0x1d6-0x1d6)then
m7XDl.HoldDuration=((0+0x2cb)-0x2cb)
end
end
task.wait((0.5+0x0))
end
end)
else
if not S8zLn then return end
S8zLn=((0x0==0x1))
DhQ=(_cn[9])({5,1,14,1,17},{(0x2b7-0x2b6)},DhQ)
for DMPO,I3ce in pairs(kigj)do
if DMPO and DMPO.Parent then
DMPO.HoldDuration=I3ce
end
end
for YfB in pairs(kigj)do
kigj[YfB]=nil
end
if Belg then
Belg:Disconnect()
Belg=nil
end
end
end
})
if _cn[6](_cn[10][3])~=1961892279 then error(0xd57e) end
WWLd:Button({
Title=((_cn[7]("XWtRzRXsXDDVeAGzszGDGXWzRz",(0x55),2))),
Icon=((_cn[7]("DYDzDXVVbG",(0xe9),2)) .. (_cn[7]("DRVeVGVDYG",(0xe9),2)) .. (_cn[7]("VqXfDcbWVt",(0xe9),2)) .. (_cn[7]("DcVYVcbW",(0xe9),2))),
Callback=function()
local _RJRij=game.Players.LocalPlayer.PlayerGui:FindFirstChild(((_cn[7]("fAfDfVYY",(0x76),6))))
if _RJRij then _RJRij:Destroy()end
local HjO8U=Instance.new(((_cn[7]("zGszRfsczAzqVXzWDA",(0xc1),4))))
local _Vhmx=(0xb-0xa)
local N3EB=((not(0x0==0x0)))
local TevKc=((2<1))
local s54=Instance.new(((_cn[7]("fXYRcRcXYt",(0x31),5))))
local VLm=Instance.new(((_cn[7]("zWszRVsGVVstzezsDqDs",(0xc3),4))))
local _j0zy=Instance.new(((_cn[7]("AtWcWeWbzeAWAVAYRDRY",(0x9b),4))))
local vU2=Instance.new(((_cn[7]("YAXDfGfWYsfAYbYcczct",(0x26),5))))
local WO4d=Instance.new(((_cn[7]("WqGAesecAXWXAqAGAq",(0x80),4))))
local _nDb=Instance.new(((_cn[7]("YAYbYXcWcVWWqDqtGRWf",(0x67),2))))
local Qqxq=Instance.new(((_cn[7]("tYfetqtWzqDARRtztR",(0xf),3))))
local wgbLU=Instance.new(((_cn[7]("esRbAAAfzAAsAARVARAV",(0x5d),5))))
local tQusJ=Instance.new(((_cn[7]("qbWYGqGeeqWbWDWfGVGf",(0xcf),5))))
local FP16F=Instance.new(((_cn[7]("zXDsVAVfbzzftDXRtttW",(0x98),6))))
local _a7NeD=Instance.new(((_cn[7]("sqRAAsAcDsRDRYsWsfzW",(0xb0),4))))
HjO8U.Name=((_cn[7]("bbtttDtD",(0x13),4)))
HjO8U.Parent=game.Players.LocalPlayer:WaitForChild(((_cn[7]("qAWfGcWGGfWzqRAbRR",(0x54),5))))
HjO8U.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
HjO8U.ResetOnSpawn=((2<1))
s54.Parent=HjO8U
s54.BackgroundColor3=Color3.fromRGB((0xfeb-0xf48),((255+0x22b)-0x22b),(0x8*0x11+0x1))
s54.BorderColor3=Color3.fromRGB((0x16*0x4+0xf),((221+0x1a9)-0x1a9),(0x12*0xb+0xf))
s54.Position=UDim2.new((0.100320168*1.0),(0x21-0x21),(0.379746825*1.0),(0x44-0x44))
s54.Size=UDim2.new((0x12b-0x12b),((190+0x142)-0x142),((0+0x8a)-0x8a),(0x6e7-0x6ae))
VLm.Name=((_cn[7]("Yscs",(0x5f),1)))
VLm.Parent=s54
VLm.BackgroundColor3=Color3.fromRGB((0x1d*0x2+0x15),(0xe*0x12+0x3),((152+0x51)-0x51))
VLm.Size=UDim2.new((0x31d-0x31d),(0xa*0x4+0x4),(0x364-0x364),((28+0x89)-0x89))
VLm.Font=Enum.Font.SourceSans
VLm.Text=((_cn[7]("eWAbzc",(0x5c),6)))
VLm.TextColor3=Color3.fromRGB((0x0-0x0),(0x2fc-0x2fc),(0x53-0x53))
VLm.TextSize=(14.0+0x0)
_j0zy.Name=((_cn[7]("zWsfsbzD",(0xd3),4)))
_j0zy.Parent=s54
_j0zy.BackgroundColor3=Color3.fromRGB((0x47*0x2+0x49),(0x1b*0x9+0xc),(0x27*0x2+0x2b))
_j0zy.Position=UDim2.new(((0+0x319)-0x319),((0+0x34e)-0x34e),(0.491228074+0x0),((0+0x234)-0x234))
_j0zy.Size=UDim2.new((0x55-0x55),(0x52-0x26),(0x0-0x0),(0xa*0x2+0x8))
_j0zy.Font=Enum.Font.SourceSans
_j0zy.Text=((_cn[7]("AGetGt",(0x2b),5)))
_j0zy.TextColor3=Color3.fromRGB((0x40-0x40),(0x12b-0x12b),((0+0x267)-0x267))
_j0zy.TextSize=(14.0+0x0)
vU2.Name=((_cn[7]("DDVbbGbX",(0xba),6)))
vU2.Parent=s54
vU2.BackgroundColor3=Color3.fromRGB(((255+0x14c)-0x14c),(0x9ba-0x8c1),((74+0x2a7)-0x2a7))
vU2.Position=UDim2.new((0.702823281*1.0),(0x261-0x261),(0.491228074*1.0),(0x212-0x212))
vU2.Size=UDim2.new((0x0-0x0),(0xab-0x73),((0+0x1be)-0x1be),((28+0x81)-0x81))
vU2.Font=Enum.Font.SourceSans
vU2.Text=((_cn[7]("AfWAeAVRfeYc",(0x4e),1)))
vU2.TextColor3=Color3.fromRGB((0x21d-0x21d),(0x10f-0x10f),((0+0x1fb)-0x1fb))
vU2.TextSize=(14.0*1.0)
WO4d.Parent=s54
WO4d.BackgroundColor3=Color3.fromRGB(((242+0x253)-0x253),(0x21*0x1+0x1b),(0x1b7-0xb8))
WO4d.Position=UDim2.new((0.469327301*1.0),(0x304-0x304),(0x1ce-0x1ce),(0x0-0x0))
WO4d.Size=UDim2.new((0x364-0x364),(0x258-0x1f4),(0x0-0x0),((28+0x2a)-0x2a))
WO4d.Font=Enum.Font.SourceSans
WO4d.Text=((_cn[7]("DWbecetqtYqfVGDcRcbYtbtcbc",(0x94),6)))
WO4d.TextColor3=Color3.fromRGB((0x316-0x316),(0x33a-0x33a),(0x0-0x0))
WO4d.TextScaled=((1<2))
WO4d.TextSize=(14.0+0x0)
WO4d.TextWrapped=((0x0==0x0))
_nDb.Name=((_cn[7]("GcWDWAWt",(0x9b),4)))
_nDb.Parent=s54
_nDb.BackgroundColor3=Color3.fromRGB((0x313-0x28e),(0x1f*0x4+0x15),(0x27*0x2+0xb1))
_nDb.Position=UDim2.new((0.231578946*1.0),((0+0x195)-0x195),(0x0-0x0),(0x0-0x0))
_nDb.Size=UDim2.new((0x2ed-0x2ed),(0x1bb-0x18e),((0+0x215)-0x215),(0xa*0x2+0x8))
_nDb.Font=Enum.Font.SourceSans
_nDb.Text=((_cn[7]("Gz",(0x6a),3)))
_nDb.TextColor3=Color3.fromRGB((0x24e-0x24e),((0+0x263)-0x263),(0x8c-0x8c))
_nDb.TextScaled=(((0x1+0x0)==0x1))
_nDb.TextSize=(14.0+0x0)
_nDb.TextWrapped=(((0x1+0x0)==0x1))
Qqxq.Name=((_cn[7]("ccqzezeXGG",(0x6e),4)))
Qqxq.Parent=s54
Qqxq.BackgroundColor3=Color3.fromRGB((0x15*0xc+0x3),(0x74e-0x6f9),(0x11f-0x11f))
Qqxq.Position=UDim2.new((0.468421042*1.0),(0x6c-0x6c),(0.491228074+0x0),(0x49-0x49))
Qqxq.Size=UDim2.new(((0+0xae)-0xae),(0xe*0x3+0x2),((0+0x345)-0x345),(0x2ee-0x2d2))
Qqxq.Font=Enum.Font.SourceSans
Qqxq.Text=((_cn[7]("qc",(0xe3),3)))
Qqxq.TextColor3=Color3.fromRGB((0x0-0x0),(0x0-0x0),(0x2d4-0x2d4))
Qqxq.TextScaled=((1<2))
Qqxq.TextSize=(14.0+0x0)
Qqxq.TextWrapped=((not(0x1==0x0)))
wgbLU.Name=((_cn[7]("YtcfqeqY",(0x56),6)))
wgbLU.Parent=s54
wgbLU.BackgroundColor3=Color3.fromRGB(((123+0xf9)-0xf9),(0x1ae5-0x19e6),((247+0xab)-0xab))
wgbLU.Position=UDim2.new((0.231578946*1.0),(0xaa-0xaa),(0.491228074+0x0),(0x0-0x0))
wgbLU.Size=UDim2.new((0x2ab-0x2ab),((45+0x326)-0x326),(0x24f-0x24f),(0x105-0xe8))
wgbLU.Font=Enum.Font.SourceSans
wgbLU.Text=((_cn[7]("RG",(0x7f),3)))
wgbLU.TextColor3=Color3.fromRGB((0x2ee-0x2ee),(0x156-0x156),(0x23f-0x23f))
wgbLU.TextScaled=((1<2))
wgbLU.TextSize=(14.0*1.0)
wgbLU.TextWrapped=((1<2))
tQusJ.Name=((_cn[7]("XcbtbfbYXe",(0xe),4)))
tQusJ.Parent=s54
tQusJ.BackgroundColor3=Color3.fromRGB((0x70*0x2+0x1),(0x6*0x4+0x1),(0xfe-0xfe))
tQusJ.Font=Enum.Font.SourceSans
tQusJ.Size=UDim2.new((0x0-0x0),(0x336-0x309),(0x28f-0x28f),(0x27c-0x260))
tQusJ.Text=((_cn[7]("qfqqRtGYqVzG",(0x6a),6)))
tQusJ.TextSize=(0x1e0-0x1c2)
tQusJ.Position=UDim2.new((0x0-0x0),(0x132-0x132),-(0x22-0x21),(0x237-0x21c))
FP16F.Name=((_cn[7]("WtGfARADRWRRsesA",(0x27),2)))
FP16F.Parent=s54
FP16F.BackgroundColor3=Color3.fromRGB((0x3f*0x2+0x42),((150+0x196)-0x196),((230+0x338)-0x338))
FP16F.Font=Enum.Font.SourceSans
FP16F.Size=UDim2.new((0x296-0x296),(0x681-0x654),(0x1f1-0x1f1),(0x364-0x348))
FP16F.Text=((_cn[7]("efGYDDWVAXbA",(0x3c),6)))
FP16F.TextSize=(0x21*0x1+0x7)
FP16F.Position=UDim2.new((0x35d-0x35d),(0x14*0x2+0x4),-(0xb2-0xb1),((27+0x2ed)-0x2ed))
_a7NeD.Name=((_cn[7]("czqqqqqbqteAqDGGRb",(0x60),4)))
_a7NeD.Parent=s54
_a7NeD.BackgroundColor3=Color3.fromRGB(((192+0x90)-0x90),(0xdb-0x45),(0x25e-0x178))
_a7NeD.Font=Enum.Font.SourceSans
_a7NeD.Size=UDim2.new((0x76-0x76),((45+0x91)-0x91),(0xc6-0xc6),((28+0x1cf)-0x1cf))
_a7NeD.Text=((_cn[7]("cq",(0x17),1)))
_a7NeD.TextSize=(0x2*0x14+0x0)
_a7NeD.Position=UDim2.new((0x231-0x231),(0x30-0x4),-(0x255-0x254),(0x110-0xd7))
_a7NeD.Visible=((0x0==0x1))
_Vhmx=(0x323-0x322)
local _TBPFm=game:GetService(((_cn[7]("GqGDWXGcAYAbsf",(0x3b),2)))).LocalPlayer
local _OBRXN=game.Players.LocalPlayer.Character
local _AQ8m=_OBRXN and _OBRXN:FindFirstChildWhichIsA(((_cn[7]("bAzXDVVbVGVsbebt",(0xe8),4))))
N3EB=(((0x1-0x1)==0x2))
game:GetService(((_cn[7]("GVqWeRqWebqYebGGezWs",(0x41),5)))):SetCore(((_cn[7]("eeRbRGRf",(0x5d),5)) .. (_cn[7]("qXRqADRq",(0x5d),5)) .. (_cn[7]("GARsRcRD",(0x5d),5)) .. (_cn[7]("WsRsRWRz",(0x5d),5))),{
Title=((_cn[7]("XetWzWXAXsDzeGGRsRGsGbWRRR",(0x57),2))),
Text=((_cn[7]("DVbARDDzVqzqXfbWDeXYXtVD",(0x7a),2)) .. (_cn[7]("VqRqbebWsAYcqGAGqWqzeGWG",(0x7a),2)) .. (_cn[7]("bGVcbqRsbtbAzWXqtVDDRzcG",(0x7a),2))),
Icon=((_cn[7]("WAAVWDAeRGAbRzszVAbA",(0xa2),4)) .. (_cn[7]("zzWzWzARRRDGDWRsRtsY",(0xa2),4)) .. (_cn[7]("WGDRAzRezfDbVWVVVzbG",(0xa2),4)) .. (_cn[7]("sYzVzcDADsVVAfDXVfVY",(0xa2),4)) .. (_cn[7]("zsDRADzDDVDbVA",(0xa2),4))),
Duration=((5+0x34a)-0x34a)
})
s54.Active=(((0x1+0x0)==0x1))
s54.Draggable=(((2-1)==0x1))
vU2.MouseButton1Down:connect(function()
if N3EB==((not(0x1==0x0)))then
N3EB=(((0x1-0x1)==0x2))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,(((2-1)==0x1)))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,(((0x1+0x0)==0x1)))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,(((2-1)==0x1)))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,(((2-1)==0x1)))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,(((2-1)==0x1)))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,((1<2)))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,(((2-1)==0x1)))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,(((2-1)==0x1)))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,(((0x1+0x0)==0x1)))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,((0x0==0x0)))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,((1<2)))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,((1<2)))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,(((0x1+0x0)==0x1)))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,((not(0x1==0x0))))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,(((0x1+0x0)==0x1)))
_TBPFm.Character.Humanoid:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
else
N3EB=(((0x1+0x0)==0x1))
for HJs=(0x370-0x36f),_Vhmx do
spawn(function()
local _rNOn=game:GetService(((_cn[7]("AqAVAbAAAcsWzXsDsDVG",(0x14),2)))).Heartbeat
TevKc=(((0x1+0x0)==0x1))
local Ztt5=game.Players.LocalPlayer.Character
local fNccC=Ztt5 and Ztt5:FindFirstChildWhichIsA(((_cn[7]("sAsbzcsAVsDAtztR",(0xc6),1))))
while TevKc and _rNOn:Wait()and Ztt5 and fNccC and fNccC.Parent do
if fNccC.MoveDirection.Magnitude>(0x0-0x0)then
Ztt5:TranslateBy(fNccC.MoveDirection)
end
end
end)
end
game.Players.LocalPlayer.Character.Animate.Disabled=((not(0x1==0x0)))
local _x2mQF=game.Players.LocalPlayer.Character
local Nyt=_x2mQF:FindFirstChildOfClass(((_cn[7]("AGzGsVsqVqVAVeVe",(0x79),5))))or _x2mQF:FindFirstChildOfClass(((_cn[7]("sbzcDAVGsY",(0xca),6)) .. (_cn[7]("AXDqDbDfbe",(0xca),6)) .. (_cn[7]("zDDADcVGVX",(0xca),6)) .. (_cn[7]("DADqVqVV",(0xca),6))))
for Fel,_XJXdE in next,Nyt:GetPlayingAnimationTracks()do
_XJXdE:AdjustSpeed((0x2a8-0x2a8))
end
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,(((1+1)==0x1)))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,((2<1)))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,((0x0==0x1)))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,(((1+1)==0x1)))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,((not(0x0==0x0))))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,(((1+1)==0x1)))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,(((0x1-0x1)==0x2)))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,((0x0==0x1)))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,(((1+1)==0x1)))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,((not(0x0==0x0))))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,((2<1)))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,((2<1)))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,((not(0x0==0x0))))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,((0x0==0x1)))
_TBPFm.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,((not(0x0==0x0))))
_TBPFm.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Swimming)
end
if game:GetService(((_cn[7]("tttGtqtffGfDYY",(0x7),1)))).LocalPlayer.Character:FindFirstChildOfClass(((_cn[7]("YqYGYWYtcccbcVGf",(0x83),2)))).RigType==Enum.HumanoidRigType.R6 then
local JZV=game.Players.LocalPlayer
local dZh9=JZV.Character.Torso
local MiU=((0x0==0x0))
local pai=(((0x1+0x0)==0x1))
local IcD={f=(0x2c7-0x2c7),b=(0xbb-0xbb),l=(0x9c-0x9c),r=(0x247-0x247)}
local _yF89={f=(0x221-0x221),b=(0x18d-0x18d),l=(0x2ee-0x2ee),r=((0+0x1a7)-0x1a7)}
local _GY1=((50+0x1bf)-0x1bf)
local mw1w=(0x1bb-0x1bb)
local E5e=Instance.new(((_cn[7]("qeqRqRWYeWGcGtRc",(0x57),2))),dZh9)
E5e.P=(90000.0*1.0)
E5e.maxTorque=Vector3.new((9000000000.0*1.0),(9000000000.0*1.0),(9000000000.0+0x0))
E5e.cframe=dZh9.CFrame
local _zTfI=Instance.new(((_cn[7]("XeXffcYXYzcecceRcVeReeAR",(0x71),2))),dZh9)
_zTfI.velocity=Vector3.new((0x2ed-0x2ed),(0.1*1.0),(0xed-0xed))
_zTfI.maxForce=Vector3.new((9000000000.0*1.0),(9000000000.0*1.0),(9000000000.0+0x0))
if N3EB==(((2-1)==0x1))then
JZV.Character.Humanoid.PlatformStand=((0x0==0x0))
end
while N3EB==((not(0x1==0x0)))or game:GetService(((_cn[7]("WfARAeRYAcsWRq",(0xf7),6)))).LocalPlayer.Character.Humanoid.Health==(0x0-0x0)do
game:GetService(((_cn[7]("fDcGYbfGetqVqYeXeeqb",(0x39),5)))).RenderStepped:Wait()
if IcD.l+IcD.r~=(0xb0-0xb0)or IcD.f+IcD.b~=((0+0x2de)-0x2de)then
mw1w=(_cn[9])({5,1,14,1,17,5,1,5,2,8,17},{(0.5*1.0)},mw1w,_GY1)
if mw1w>_GY1 then
mw1w=_GY1
end
elseif not(IcD.l+IcD.r~=((0+0x33c)-0x33c)or IcD.f+IcD.b~=((0+0x146)-0x146))and mw1w~=(0x0-0x0)then
mw1w=(_cn[9])({5,1,14,1,9},{(0x31d-0x31c)},mw1w)
if mw1w<(0x0-0x0)then
mw1w=(0x0-0x0)
end
end
if(IcD.l+IcD.r)~=(0x0-0x0)or(IcD.f+IcD.b)~=((0+0x33e)-0x33e)then
_zTfI.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(IcD.f+IcD.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(IcD.l+IcD.r,(IcD.f+IcD.b)*(0.2+0x0),(0xc2-0xc2)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*mw1w
_yF89={f=IcD.f,b=IcD.b,l=IcD.l,r=IcD.r}
elseif(IcD.l+IcD.r)==(0x38-0x38)and(IcD.f+IcD.b)==(0x91-0x91)and mw1w~=(0xdd-0xdd)then
_zTfI.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(_yF89.f+_yF89.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(_yF89.l+_yF89.r,(_yF89.f+_yF89.b)*(0.2*1.0),(0x311-0x311)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*mw1w
else
_zTfI.velocity=Vector3.new((0xca-0xca),(0x6a-0x6a),((0+0xa3)-0xa3))
end
E5e.cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((IcD.f+IcD.b)*(0x5dc-0x5aa)*mw1w/_GY1),(0x0-0x0),((0+0x195)-0x195))
end
IcD={f=(0x0-0x0),b=((0+0x37b)-0x37b),l=(0x285-0x285),r=(0x2ce-0x2ce)}
_yF89={f=(0x8d-0x8d),b=(0x0-0x0),l=(0x2ff-0x2ff),r=((0+0x261)-0x261)}
mw1w=(0x33f-0x33f)
E5e:Destroy()
_zTfI:Destroy()
JZV.Character.Humanoid.PlatformStand=(((1+1)==0x1))
game.Players.LocalPlayer.Character.Animate.Disabled=((not(0x0==0x0)))
TevKc=((0x0==0x1))
else
local _yD0g=game.Players.LocalPlayer
local nl2NL=_yD0g.Character.UpperTorso
local yfy=((0x0==0x0))
local ViF=((1<2))
local _fxSu={f=((0+0x22a)-0x22a),b=(0x27f-0x27f),l=(0x2f0-0x2f0),r=(0x2ca-0x2ca)}
local Ka46L={f=(0x155-0x155),b=(0x0-0x0),l=(0x0-0x0),r=(0x1e0-0x1e0)}
local _Z38=(0x6*0x2+0x26)
local oiW=(0x13-0x13)
local _cy5H7=Instance.new(((_cn[7]("qYYscsYsefcqcXqA",(0x4c),4))),nl2NL)
_cy5H7.P=(90000.0+0x0)
_cy5H7.maxTorque=Vector3.new((9000000000.0*1.0),(9000000000.0*1.0),(9000000000.0+0x0))
_cy5H7.cframe=nl2NL.CFrame
local YIho=Instance.new(((_cn[7]("AeVVDfbRVVbzfVXzcDYzcRqf",(0xef),1))),nl2NL)
YIho.velocity=Vector3.new((0x213-0x213),(0.1+0x0),(0x23-0x23))
YIho.maxForce=Vector3.new((9000000000.0*1.0),(9000000000.0+0x0),(9000000000.0*1.0))
if N3EB==((1<2))then
_yD0g.Character.Humanoid.PlatformStand=(((0x1+0x0)==0x1))
end
while N3EB==((1<2))or game:GetService(((_cn[7]("qXGWGWAXAfsVzf",(0x96),1)))).LocalPlayer.Character.Humanoid.Health==((0+0x59)-0x59)do
wait()
if _fxSu.l+_fxSu.r~=(0x15-0x15)or _fxSu.f+_fxSu.b~=(0x244-0x244)then
oiW=(_cn[9])({5,1,14,1,17,5,1,5,2,8,17},{(0.5*1.0)},oiW,_Z38)
if oiW>_Z38 then
oiW=_Z38
end
elseif not(_fxSu.l+_fxSu.r~=(0x12c-0x12c)or _fxSu.f+_fxSu.b~=(0x371-0x371))and oiW~=(0x2ca-0x2ca)then
oiW=(_cn[9])({5,1,14,1,9},{(0x11-0x10)},oiW)
if oiW<(0x55-0x55)then
oiW=(0x20b-0x20b)
end
end
if(_fxSu.l+_fxSu.r)~=(0x0-0x0)or(_fxSu.f+_fxSu.b)~=((0+0x29e)-0x29e)then
YIho.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(_fxSu.f+_fxSu.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(_fxSu.l+_fxSu.r,(_fxSu.f+_fxSu.b)*(0.2*1.0),((0+0x5b)-0x5b)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*oiW
Ka46L={f=_fxSu.f,b=_fxSu.b,l=_fxSu.l,r=_fxSu.r}
elseif(_fxSu.l+_fxSu.r)==(0x207-0x207)and(_fxSu.f+_fxSu.b)==(0x12f-0x12f)and oiW~=(0x0-0x0)then
YIho.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(Ka46L.f+Ka46L.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(Ka46L.l+Ka46L.r,(Ka46L.f+Ka46L.b)*(0.2*1.0),(0x0-0x0)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*oiW
else
YIho.velocity=Vector3.new((0x307-0x307),(0x0-0x0),(0x0-0x0))
end
_cy5H7.cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((_fxSu.f+_fxSu.b)*(0x79e-0x76c)*oiW/_Z38),(0x205-0x205),(0x2c6-0x2c6))
end
_fxSu={f=(0x0-0x0),b=(0x2af-0x2af),l=((0+0x1d1)-0x1d1),r=(0x80-0x80)}
Ka46L={f=(0x8b-0x8b),b=(0x0-0x0),l=(0xd3-0xd3),r=(0xf4-0xf4)}
oiW=(0x246-0x246)
_cy5H7:Destroy()
YIho:Destroy()
_yD0g.Character.Humanoid.PlatformStand=((0x0==0x1))
game.Players.LocalPlayer.Character.Animate.Disabled=(((0x1-0x1)==0x2))
TevKc=(((0x1-0x1)==0x2))
end
end)
local VJSGH
VLm.MouseButton1Down:connect(function()
VJSGH=VLm.MouseEnter:connect(function()
while VJSGH do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new((0x0-0x0),(0x1b-0x1a),(0x0-0x0))
end
end)
end)
VLm.MouseLeave:connect(function()
if VJSGH then
VJSGH:Disconnect()
VJSGH=nil
end
end)
local _rgrr
_j0zy.MouseButton1Down:connect(function()
_rgrr=_j0zy.MouseEnter:connect(function()
while _rgrr do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new((0x1aa-0x1aa),-(0x25f-0x25e),((0+0xe5)-0xe5))
end
end)
end)
_j0zy.MouseLeave:connect(function()
if _rgrr then
_rgrr:Disconnect()
_rgrr=nil
end
end)
game:GetService(((_cn[7]("AGAbRYRezqsXDc",(0x19),2)))).LocalPlayer.CharacterAdded:Connect(function(_WAmv)
wait((0.7*1.0))
game.Players.LocalPlayer.Character.Humanoid.PlatformStand=(((1+1)==0x1))
game.Players.LocalPlayer.Character.Animate.Disabled=(((0x1-0x1)==0x2))
end)
_nDb.MouseButton1Down:connect(function()
_Vhmx=(_cn[9])({5,1,14,1,17},{((1+0x1ab)-0x1ab)},_Vhmx)
Qqxq.Text=_Vhmx
if N3EB==((0x0==0x0))then
TevKc=(((1+1)==0x1))
for _ya29U=(0xd-0xc),_Vhmx do
spawn(function()
local xKaj=game:GetService(((_cn[7]("bDbctYfAfVfRXXcqqqYs",(0x63),6)))).Heartbeat
TevKc=((0x0==0x0))
local Bync=game.Players.LocalPlayer.Character
local RvJ4t=Bync and Bync:FindFirstChildWhichIsA(((_cn[7]("XeqqRWRGfRqAtszA",(0xf),3))))
while TevKc and xKaj:Wait()and Bync and RvJ4t and RvJ4t.Parent do
if RvJ4t.MoveDirection.Magnitude>(0x244-0x244)then
Bync:TranslateBy(RvJ4t.MoveDirection)
end
end
end)
end
end
end)
wgbLU.MouseButton1Down:connect(function()
if _Vhmx==(0x1f4-0x1f3)then
Qqxq.Text=((_cn[7]("fYVtYVYctseWezecGDGAGc",(0x2b),6)) .. (_cn[7]("bXbActczqzeXfeGfWsWe",(0x2b),6)))
wait((0xd8-0xd7))
Qqxq.Text=_Vhmx
else
_Vhmx=(_cn[9])({5,1,14,1,9},{(0x2c6-0x2c5)},_Vhmx)
Qqxq.Text=_Vhmx
if N3EB==(((0x1+0x0)==0x1))then
TevKc=((2<1))
for _ukyx=(0x143-0x142),_Vhmx do
spawn(function()
local ekaUi=game:GetService(((_cn[7]("tzbfbRYffAfsYeYWeYeR",(0xd),1)))).Heartbeat
TevKc=((0x0==0x0))
local CjP=game.Players.LocalPlayer.Character
local hrg=CjP and CjP:FindFirstChildWhichIsA(((_cn[7]("qfYRcGqWctccqbeA",(0x51),4))))
while TevKc and ekaUi:Wait()and CjP and hrg and hrg.Parent do
if hrg.MoveDirection.Magnitude>(0x37f-0x37f)then
CjP:TranslateBy(hrg.MoveDirection)
end
end
end)
end
end
end
end)
tQusJ.MouseButton1Click:Connect(function()
HjO8U:Destroy()
end)
FP16F.MouseButton1Click:Connect(function()
VLm.Visible=(((0x1-0x1)==0x2))
_j0zy.Visible=((not(0x0==0x0)))
vU2.Visible=((0x0==0x1))
_nDb.Visible=((0x0==0x1))
Qqxq.Visible=((not(0x0==0x0)))
wgbLU.Visible=((0x0==0x1))
FP16F.Visible=((not(0x0==0x0)))
_a7NeD.Visible=(((2-1)==0x1))
HjO8U.Frame.BackgroundTransparency=((1+0x135)-0x135)
tQusJ.Position=UDim2.new((0x1e7-0x1e7),(0xe5-0xe5),-(0x1a0-0x19f),(0x29d-0x264))
end)
_a7NeD.MouseButton1Click:Connect(function()
VLm.Visible=(((0x1+0x0)==0x1))
_j0zy.Visible=((0x0==0x0))
vU2.Visible=(((2-1)==0x1))
_nDb.Visible=((0x0==0x0))
Qqxq.Visible=((1<2))
wgbLU.Visible=((1<2))
FP16F.Visible=(((0x1+0x0)==0x1))
_a7NeD.Visible=((0x0==0x1))
HjO8U.Frame.BackgroundTransparency=((0+0xbb)-0xbb)
tQusJ.Position=UDim2.new((0x32c-0x32c),(0x0-0x0),-((1+0x2a8)-0x2a8),(0x26d-0x252))
end)
end
})
if _cn[6](_cn[10][4])~=1809264694 then error(0xa053) end
local _kzT=((0x0==0x1))
if(((2961*1432+2)%21)>=0x15)then end
local aCIPG=(0x1dc-0x1cc)
if _cn[6](_cn[10][1])~=877933167 then error(0xe239) end
local YoO8=nil
local _Tzk=nil
if _cn[6](_cn[10][2])~=2983533337 then error(0x1b54) end
WWLd:Toggle({
Title=((_cn[7]("fDWGeDYR",(0xb9),4)) .. (_cn[7]("GVebYqGR",(0xb9),4)) .. (_cn[7]("qGfVAzGf",(0xb9),4)) .. (_cn[7]("fVqWeVYs",(0xb9),4)) .. (_cn[7]("GVqV",(0xb9),4))),
Value=((2<1)),
Callback=function(_Ewu)
_kzT=_Ewu
if _Ewu then
local UBPso=game.Players.LocalPlayer.Character
local FwDX=UBPso and UBPso:FindFirstChild(((_cn[7]("tVYVqVVVYVbVbDct",(0x80),3))))
if FwDX then
if _Tzk==nil then
_Tzk=FwDX.WalkSpeed
end
FwDX.WalkSpeed=aCIPG
end
YoO8=game:GetService(((_cn[7]("RzDfDRDftAtsXeXWcYcR",(0xed),1)))).Heartbeat:Connect(function()
local _f3L=game.Players.LocalPlayer.Character
local _nhml=_f3L and _f3L:FindFirstChild(((_cn[7]("fqbDtRXstYXGXffz",(0x14),4))))
if _nhml and _nhml.WalkSpeed~=aCIPG then
_nhml.WalkSpeed=aCIPG
end
end)
print(((_cn[7]("AszAWDGGVAscsAbf",(0x31),6)) .. (_cn[7]("sXAGRqDzsAADbWzA",(0x31),6)) .. (_cn[7]("eWAXDDAbWcVtsXRs",(0x31),6)) .. (_cn[7]("qzzVGqAGVesGRDbf",(0x31),6)) .. (_cn[7]("fXResYbGsR",(0x31),6))),aCIPG)
else
if YoO8 then
YoO8:Disconnect()
YoO8=nil
end
local cwl=game.Players.LocalPlayer.Character
local sUWJv=cwl and cwl:FindFirstChild(((_cn[7]("RAzbscVADstAbzbR",(0xd6),1))))
if sUWJv then
if _Tzk then
sUWJv.WalkSpeed=_Tzk
_Tzk=nil
end
end
print(((_cn[7]("qbzqXtzzRbtXVqDXqAWfDebtes",(0x97),3)) .. (_cn[7]("RXzRAbfGAYVfbzYtWzctsAcbeW",(0x97),3)) .. (_cn[7]("DXbefXWWbDGVcRqYRGXVVeDcVe",(0x97),3))))
end
end
})
WWLd:Slider({
Title=((_cn[7]("YsfVtRqGGDXsqYWWfceqGtcG",(0x1f),2))),
Step=(0x2d9-0x2d8),
Value={
Default=(0x2*0x2+0xc),
Min=(0x5*0x3+0x1),
Max=(0x3*0x2+0x1ee)
},
Callback=function(RK9R)
aCIPG=RK9R
if _kzT then
local aqy=game.Players.LocalPlayer.Character
local rT5l=aqy and aqy:FindFirstChild(((_cn[7]("fbYDczcccteqGecf",(0x42),6))))
if rT5l then
rT5l.WalkSpeed=RK9R
end
end
end
})
WWLd:Toggle({
Title=((_cn[7]("YcbXtfebRYsq",(0x7a),5))),
Value=((0x0==0x1)),
Callback=function(Qzg7)
local _seH3=game:GetService(((_cn[7]("fDzDVVbDtVfVDb",(0x70),3)))).LocalPlayer
local _B6j=game:GetService(((_cn[7]("zXDRDsDqDtVctDbAbAXY",(0xd8),2))))
local bd4VV=_seH3.Character
if Qzg7 then
if _G.NoclipConnection then _G.NoclipConnection:Disconnect()end
if _G.CharacterAddedConnection then _G.CharacterAddedConnection:Disconnect()end
if bd4VV then
for g6Iak,_M0p in ipairs(bd4VV:GetDescendants())do
if _M0p:IsA(((_cn[7]("scAesqsWbVDfbfbs",(0xc5),1))))then
_M0p.CanCollide=(((0x1-0x1)==0x2))
end
end
end
_G.NoclipConnection=_B6j.Stepped:Connect(function()
local exj=_seH3.Character
if exj then
for _waWj,i2x9 in ipairs(exj:GetDescendants())do
if i2x9:IsA(((_cn[7]("cXqRefWRGzGqWVRc",(0x57),2))))then
i2x9.CanCollide=(((1+1)==0x1))
end
end
end
end)
_G.CharacterAddedConnection=_seH3.CharacterAdded:Connect(function(mGZGI)
task.wait((0.5*1.0))
if Qzg7 then
for G3v4b,z0L in ipairs(mGZGI:GetDescendants())do
if z0L:IsA(((_cn[7]("GDAsARAqseeYqfGV",(0xf2),3))))then
z0L.CanCollide=(((0x1-0x1)==0x2))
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
if bd4VV then
for nRO08,jejPw in ipairs(bd4VV:GetDescendants())do
if jejPw:IsA(((_cn[7]("DqDVbetVbtbAtfYW",(0xd3),2))))then
jejPw.CanCollide=((0x0==0x0))
end
end
end
end
end
})
if _cn[6](_cn[10][3])~=1961892279 then error(0x146b) end
WWLd:Toggle({
Title=((_cn[7]("ctqDAGcWqRRYeYeYzs",(0x67),6))),
Value=(((1+1)==0x1)),
Callback=function(_Z0K)
if _Z0K then
if _G.JumpConnection then
_G.JumpConnection:Disconnect()
_G.JumpConnection=nil
end
_G.JumpConnection=game:GetService(((_cn[7]("zYsRzDzq",(0xcf),4)) .. (_cn[7]("Dbsbsfsf",(0xcf),4)) .. (_cn[7]("RcDRzDzq",(0xcf),4)) .. (_cn[7]("Rfsczbzf",(0xcf),4)))).JumpRequest:Connect(function()
local _Aog=game:GetService(((_cn[7]("eXGAWDGtAbAssV",(0x3f),2)))).LocalPlayer
local VP1=_Aog.Character
if VP1 then
local TuZmu=VP1:FindFirstChildOfClass(((_cn[7]("cbcXcfqReVeAeWAz",(0x69),2))))
if TuZmu then
TuZmu:ChangeState(Enum.HumanoidStateType.Jumping)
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
local Okl=game:GetService(((_cn[7]("AszczezAsczRzz",(0x73),5))))
local mb8=Okl.LocalPlayer
if(((4011*1216+3)%61)==0x23)then end
local RwRq=game:GetService(((_cn[7]("ceRRDVtXtqqRWbGffqss",(0xbc),3))))
if _cn[6](_cn[10][4])~=1809264694 then error(0x61c3) end
local ZBz=(0x1d*0x2+0xc)
if(((2748*1986+6)%11)==0x3)then end
local BoTwH=(((1+1)==0x1))
if _cn[6](_cn[10][1])~=877933167 then error(0xb51a) end
local wr96=ZBz
if(((399*2523+4)%71)==0x1a)then end
local ODKWu=nil
local function _AHv(T6U)
if(((2184*1857+5)%95)==0x36)then end
local IvG=workspace.CurrentCamera
if _cn[6](_cn[10][2])~=2983533337 then error(0xe52d) end
if IvG then
IvG.FieldOfView=T6U
end
end
WWLd:Toggle({
Title=((_cn[7]("ztDVVV",(0x19),2))),
Value=((2<1)),
Callback=function(teF)
BoTwH=teF
if ODKWu then
ODKWu:Disconnect()
ODKWu=nil
end
if teF then
_AHv(wr96)
ODKWu=RwRq.Heartbeat:Connect(function()
local _EioNY=workspace.CurrentCamera
if _EioNY and _EioNY.FieldOfView~=wr96 then
_EioNY.FieldOfView=wr96
end
end)
else
_AHv(ZBz)
end
end
})
WWLd:Slider({
Title=((_cn[7]("zcsRWzzXDsAXeDYVczqz",(0xab),2))),
Step=(0xf-0xe),
Value={
Default=ZBz,
Min=(0x23*0x2+0x0),
Max=(0xf0-0x78)
},
Callback=function(_J4ydL)
wr96=_J4ydL
if BoTwH then
_AHv(_J4ydL)
end
end
})
if(((3553*1730+4)%68)==0x13)then end
local _Mpzx=nil
if _cn[6](_cn[10][3])~=1961892279 then error(0x133d) end
local zjb=nil
if _cn[6](_cn[10][4])~=1809264694 then error(0xa016) end
local _J35R=Color3.new((0x340-0x33f),((1+0xac)-0xac),(0xa7-0xa6))
if(((2150*2341+5)%84)>=0x54)then end
WWLd:Toggle({
Title=((_cn[7]("VzXeXAbWVVtz",(0x80),1))),
Value=((not(0x0==0x0))),
Callback=function(c9l)
if _Mpzx then
_Mpzx:Disconnect()
_Mpzx=nil
end
if c9l then
if zjb==nil then
zjb=game.Lighting.Ambient
end
game.Lighting.Ambient=_J35R
_Mpzx=RwRq.Heartbeat:Connect(function()
if game.Lighting.Ambient~=_J35R then
game.Lighting.Ambient=_J35R
end
end)
else
game.Lighting.Ambient=zjb or Color3.new((0.3*1.0),(0.3*1.0),(0.3+0x0))
zjb=nil
end
end
})
WWLd:Button({
Title=((_cn[7]("YcWzsfGWfDGs",(0x47),3))),
Callback=function()
local zfC=game:GetService(((_cn[7]("DWbbfDfRcbYqcs",(0x1f),1))))
local _WEXf=game:GetService(((_cn[7]("qWYRceeeqAcXcfqcebef",(0x51),4))))
local _yakN=zfC.LocalPlayer
local function bmzGu()
local _pp0=_yakN.Character
if not _pp0 or not _pp0.Parent then
_pp0=_yakN.CharacterAdded:Wait()
end
return _pp0
end
local _NkyNI=bmzGu()
local _uliN=_NkyNI:WaitForChild(((_cn[7]("qVYeYYccczctqseq",(0x4d),4))))
local KBRkB=_NkyNI:WaitForChild(((_cn[7]("WGqGeVeqqqqAqeqe",(0xc1),5)) .. (_cn[7]("GDeDetqRWYqbebee",(0xc1),5))))
local K0l=_yakN:WaitForChild(((_cn[7]("XzYseXqVqsGAqYAVAs",(0x5b),1))))
for syl9g,JnzH in pairs(K0l:GetChildren())do
if JnzH.Name==((_cn[7]("Xteeqbeq",(0xbd),5)) .. (_cn[7]("ceeseYeR",(0xbd),5)) .. (_cn[7]("YzWGeWef",(0xbd),5)) .. (_cn[7]("YzWDGVWq",(0xbd),5)))then
JnzH:Destroy()
end
end
local oQY=Instance.new(((_cn[7]("AbWcWRAzAXADzAAtRX",(0x99),4))))
oQY.Name=((_cn[7]("XteteYWG",(0x70),1)) .. (_cn[7]("ceeXqbWz",(0x70),1)) .. (_cn[7]("YzWDqzWc",(0x70),1)) .. (_cn[7]("YzWGWfeG",(0x70),1)))
oQY.Parent=K0l
local s74L=Instance.new(((_cn[7]("sXAYsssRAsDGVYbVtcbf",(0xba),1))))
s74L.Size=UDim2.new((0x153-0x153),(0x204-0x1a0),(0x0-0x0),(0x4*0xc+0x2))
s74L.Position=UDim2.new((0.5*1.0),-(0x1c2-0x190),(0.1*1.0),((0+0x219)-0x219))
s74L.Text=((_cn[7]("zqAVDqGRDXGeWYesfVWRRYDescGAGV",(0x88),3)))
s74L.BackgroundColor3=Color3.fromRGB((0x274-0x175),((0+0x10e)-0x10e),(0x2eb-0x2eb))
s74L.Parent=oQY
local _UyHL=((2<1))
local z62H=nil
local _uCyic={}
local function _zahA()
_uCyic={}
for Nt6x,WVq in ipairs(_NkyNI:GetDescendants())do
if WVq:IsA(((_cn[7]("eXWbGtWqqGGYWYWf",(0x4f),5))))then
table.insert(_uCyic,{WVq,WVq.Transparency})
WVq.Transparency=(0.5*1.0)
end
end
end
local function _EkQwd()
for hsik2,_csZF in ipairs(_uCyic)do
local WqJ6g=_csZF[(0x252-0x251)]
local KoBK=_csZF[(0x2*0x1+0x0)]
if WqJ6g and WqJ6g.Parent then
WqJ6g.Transparency=KoBK
end
end
_uCyic={}
end
local function _TmJ()
if z62H then return end
_zahA()
z62H=_WEXf.Heartbeat:Connect(function()
if not KBRkB or not KBRkB.Parent then
return
end
local MeAL=KBRkB.CFrame
local PtU4=MeAL*CFrame.new((0x29d-0x29d),-(0xd*0x3c18+0x8),(0x0-0x0))
KBRkB.CFrame=PtU4
_uliN.CameraOffset=PtU4:ToObjectSpace(CFrame.new(MeAL.Position)).Position
_WEXf.RenderStepped:Wait()
KBRkB.CFrame=MeAL
_uliN.CameraOffset=Vector3.new((0x0-0x0),(0x4f-0x4f),(0x28b-0x28b))
end)
end
local function _KLFrd()
if z62H then
z62H:Disconnect()
z62H=nil
end
_EkQwd()
if KBRkB and KBRkB.Parent then
KBRkB.CFrame=KBRkB.CFrame
end
if _uliN then
_uliN.CameraOffset=Vector3.new((0x0-0x0),(0x1f7-0x1f7),(0x0-0x0))
end
end
local function FwZr2()
_UyHL=(_cn[9])({5,1,18},{},_UyHL)
if _UyHL then
_TmJ()
s74L.Text=((_cn[7]("ccsAWtqbseRqeVsfzXGVRXzqbztVtW",(0xe0),4)))
s74L.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0x30b-0x20c),(0xa5-0xa5))
else
_KLFrd()
s74L.Text=((_cn[7]("eGRsRfWRRWeVAqqsecsbXcXWGGGGWs",(0xfb),1)))
s74L.BackgroundColor3=Color3.fromRGB(((255+0x34c)-0x34c),(0x5b-0x5b),((0+0x3a)-0x3a))
end
end
s74L.MouseButton1Click:Connect(FwZr2)
_yakN.CharacterAdded:Connect(function(YBJ)
_NkyNI=YBJ
_uliN=_NkyNI:WaitForChild(((_cn[7]("RAsXztzGzYsGsWsW",(0xf0),5))))
KBRkB=_NkyNI:WaitForChild(((_cn[7]("VVRRResfzVDRsqVc",(0xe4),3)) .. (_cn[7]("VDYAteDYGDbRXeWY",(0xe4),3))))
if _UyHL then
_KLFrd()
_TmJ()
end
end)
end
})
WWLd:Button({
Title=((_cn[7]("WesDGqRVeVWe",(0x1a),1))),
Callback=function()
local n3d1=Instance.new(((_cn[7]("zcAbRAAsARzWRfsGzf",(0xe8),5))))
local _SifN4=Instance.new(((_cn[7]("RDsVzVzDzz",(0x6f),5))))
local _DIU=Instance.new(((_cn[7]("cfcXqcqRWD",(0x7a),2))))
local _aqD=Instance.new(((_cn[7]("eXGqWbAtzYAXAGAzRcAW",(0xda),5))))
local cdw=Instance.new(((_cn[7]("AtWcWeWbzeAVAR",(0x9b),4))))
local _yPjrn=Instance.new(((_cn[7]("cqcscDccqRWceAezWeAV",(0x5b),2))))
local _c6F=Instance.new(((_cn[7]("sqsYzDDqVXztzYVDtq",(0xf4),2))))
local r6Jz=Instance.new(((_cn[7]("RDsXzYzzAXVXVDVGVD",(0xf8),5))))
local yA3x=Instance.new(((_cn[7]("XzXVXcfzXtcXqVcccz",(0x54),6))))
local Wnny1=Instance.new(((_cn[7]("ftVXfqDWbsWbqXcccWVz",(0x2d),3))))
local RGc=Instance.new(((_cn[7]("RzAtWfAszWsWszsVsz",(0xa7),4))))
local _Fvdy=Instance.new(((_cn[7]("VDVYbqbzbfYztXtcfVce",(0xb3),2))))
local OAqVU=Instance.new(((_cn[7]("qqGGAGRVsGsszGDfDWte",(0x9e),1))))
local M2DVI=Instance.new(((_cn[7]("RDsVzVzDzz",(0x6f),5))))
local _g9hm=Instance.new(((_cn[7]("AAWDGbWWsbWXAGAzReRz",(0x94),4))))
local F4lR=Instance.new(((_cn[7]("WzXbYqRRGbXXeAWVzcfe",(0x6b),3))))
n3d1.Name=((_cn[7]("DfRqbfstssztXVDWzYVGtc",(0xf3),2)))
n3d1.Parent=game.CoreGui
n3d1.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
_SifN4.Name=((_cn[7]("WbqWqRWq",(0x74),1)))
_SifN4.Parent=n3d1
_SifN4.Active=((not(0x1==0x0)))
_SifN4.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0x2ab-0x215),((191+0x1d4)-0x1d4))
_SifN4.BorderSizePixel=(0x15f-0x15f)
_SifN4.Draggable=(((2-1)==0x1))
_SifN4.Position=UDim2.new((0.482438415*1.0),(0x329-0x329),(0.454874992*1.0),((0+0x180)-0x180))
_SifN4.Size=UDim2.new((0x364-0x364),(0x3ac-0x2bf),(0x0-0x0),(0x2*0x2+0x17))
_DIU.Name=((_cn[7]("sbztzDVGscbtbzDb",(0xb3),6)))
_DIU.Parent=_SifN4
_DIU.BackgroundColor3=Color3.fromRGB((0x21*0x2+0xe),((80+0x1cc)-0x1cc),(0xbe0-0xb90))
_DIU.BorderSizePixel=(0x101-0x101)
_DIU.Draggable=((1<2))
_DIU.Position=UDim2.new(-(0.00200000009*1.0),(0x0-0x0),(0.989000022+0x0),(0x11b-0x11b))
_DIU.Size=UDim2.new((0x0-0x0),(0x284-0x197),(0x299-0x299),(0x116-0x8b))
_aqD.Name=((_cn[7]("VtGeVzAXYWRDXcqRctGqzzAfXW",(0x7a),3)))
_aqD.Parent=_DIU
_aqD.BackgroundColor3=Color3.fromRGB((0x36c-0x36c),((150+0x4b)-0x4b),((191+0x1d7)-0x1d7))
_aqD.BorderSizePixel=(0xe8-0xe8)
_aqD.Position=UDim2.new(-(0.000210968778+0x0),(0x75-0x75),-(0.00395679474*1.0),(0x223-0x223))
_aqD.Size=UDim2.new((0xb2-0xb2),(0x5f*0x2+0x2f),(0x0-0x0),(0x7*0x3+0x6))
_aqD.Font=Enum.Font.SourceSans
_aqD.Text=((_cn[7]("eGWbesRqzqzD",(0xa2),1)))
_aqD.TextColor3=Color3.fromRGB((0x38*0x2+0x8f),((255+0x31d)-0x31d),(0x10f-0x10))
_aqD.TextScaled=((1<2))
_aqD.TextSize=(14.0*1.0)
_aqD.TextWrapped=(((0x1+0x0)==0x1))
cdw.Name=((_cn[7]("XWWeezfsqsec",(0xa8),4)))
cdw.Parent=_DIU
cdw.BackgroundColor3=Color3.fromRGB(((63+0x352)-0x352),(0x26*0x1+0x19),((63+0xd5)-0xd5))
cdw.BorderColor3=Color3.fromRGB(((0+0x1a8)-0x1a8),(0xf4-0xf4),(0x1d*0x6+0x11))
cdw.BorderSizePixel=(0x2f9-0x2f9)
cdw.Position=UDim2.new((0.445025861+0x0),(0x28-0x28),(0.402877688+0x0),((0+0xdc)-0xdc))
cdw.Size=UDim2.new((0x1b9-0x1b9),(0x389-0x31a),(0x12e-0x12e),(0x2b8-0x297))
cdw.Font=Enum.Font.SourceSans
cdw.PlaceholderColor3=Color3.fromRGB(((255+0x369)-0x369),((255+0x328)-0x328),(0x16*0x2+0xd3))
cdw.Text=((_cn[7]("GbAz",(0xeb),3)))
cdw.TextColor3=Color3.fromRGB((0x78*0x2+0xf),((255+0xcf)-0xcf),(0x1c*0x9+0x3))
cdw.TextScaled=((0x0==0x0))
cdw.TextSize=(14.0*1.0)
cdw.TextWrapped=((not(0x1==0x0)))
_yPjrn.Name=((_cn[7]("WeARzG",(0x40),2)))
_yPjrn.Parent=_DIU
_yPjrn.BackgroundColor3=Color3.fromRGB(((0+0x2c4)-0x2c4),((150+0x24e)-0x24e),(0x32e-0x26f))
_yPjrn.BorderSizePixel=(0x1af-0x1af)
_yPjrn.Position=UDim2.new((0.0759493634*1.0),(0x226-0x226),(0.705797076+0x0),(0xf-0xf))
_yPjrn.Size=UDim2.new((0x0-0x0),(0x358-0x291),(0x132-0x132),(0x2e0-0x2c0))
_yPjrn.Font=Enum.Font.SourceSans
_yPjrn.Text=((_cn[7]("GeGeWGWbWAsA",(0x4f),2)))
_yPjrn.TextColor3=Color3.fromRGB((0x2fe-0x1ff),(0x23*0x7+0xa),(0x6*0x2+0xf3))
_yPjrn.TextScaled=(((0x1+0x0)==0x1))
_yPjrn.TextSize=(14.0*1.0)
_yPjrn.TextWrapped=((1<2))
_yPjrn.MouseButton1Click:Connect(function()
local _gaLK=game.Players.LocalPlayer.Character.HumanoidRootPart
_yPjrn.Visible=(((0x1-0x1)==0x2))
yA3x.Text=((_cn[7]("efGe",(0xd5),5)))
yA3x.TextColor3=Color3.fromRGB((0x31a-0x31a),(0x1a*0x9+0x15),(0x223-0x223))
Wnny1.Visible=((not(0x1==0x0)))
M2DVI.Visible=(((0x1+0x0)==0x1))
local _FYY=Instance.new(((_cn[7]("zXqRqcXsteRDbWGVWAtXbzDX",(0x57),3))),_gaLK)
local _bs8Jh=Instance.new(((_cn[7]("eAWXWAWAqfWYWsGY",(0xd3),5))),_gaLK)
_FYY.MaxForce=Vector3.new(math.huge,math.huge,math.huge)
game:GetService(((_cn[7]("ftYAYRfcYbcYezqWqWGf",(0x79),2)))).RenderStepped:connect(function()
_bs8Jh.MaxTorque=Vector3.new(math.huge,math.huge,math.huge)
_bs8Jh.D=(0x25d78-0x249f0)
_bs8Jh.P=(0xc*0x208d+0x4)
_bs8Jh.CFrame=game.Workspace.CurrentCamera.CFrame
end)
end)
_c6F.Name=((_cn[7]("XtcsYRVqfYfV",(0x13),3)))
_c6F.Parent=_DIU
_c6F.BackgroundColor3=Color3.fromRGB((0xc*0x2+0x38),(0x370-0x320),(0xd*0x6+0x2))
_c6F.BorderSizePixel=(0x59-0x59)
_c6F.Position=UDim2.new((0.0759493634+0x0),((0+0xf1)-0xf1),(0.402877688+0x0),((0+0xa7)-0xa7))
_c6F.Size=UDim2.new((0x1ad-0x1ad),((87+0x13d)-0x13d),(0x253-0x253),(0xe0-0xc0))
_c6F.ZIndex=((0+0x6d)-0x6d)
_c6F.Font=Enum.Font.SourceSans
_c6F.Text=((_cn[7]("YVffXRcsYGAW",(0x38),1)))
_c6F.TextColor3=Color3.fromRGB((0xd*0x2+0xe5),(0x6b*0x2+0x29),((255+0x124)-0x124))
_c6F.TextScaled=((1<2))
_c6F.TextSize=(14.0*1.0)
_c6F.TextWrapped=(((0x1+0x0)==0x1))
r6Jz.Name=((_cn[7]("zGDXDqbD",(0xfd),2)))
r6Jz.Parent=_DIU
r6Jz.BackgroundColor3=Color3.fromRGB(((80+0xa)-0xa),((80+0x234)-0x234),((80+0x109)-0x109))
r6Jz.BorderSizePixel=((0+0xe3)-0xe3)
r6Jz.Position=UDim2.new((0.299983799*1.0),(0x134-0x134),(0.239817441*1.0),(0x0-0x0))
r6Jz.Size=UDim2.new((0x10a-0x10a),(0xcf3-0xc9e),(0x321-0x321),((15+0x189)-0x189))
r6Jz.Font=Enum.Font.SourceSans
r6Jz.Text=((_cn[7]("zAtsXeXVtcftXW",(0x87),6)))
r6Jz.TextColor3=Color3.fromRGB((0x9f6-0x8f7),(0x3*0x55+0x0),(0x1b7-0xb8))
r6Jz.TextScaled=((1<2))
r6Jz.TextSize=(14.0+0x0)
r6Jz.TextWrapped=((0x0==0x0))
yA3x.Name=((_cn[7]("tWbVttbWYs",(0x8e),5)))
yA3x.Parent=_DIU
yA3x.BackgroundColor3=Color3.fromRGB((0x4*0x2+0x48),((80+0xa1)-0xa1),((80+0x28d)-0x28d))
yA3x.BorderSizePixel=(0x132-0x132)
yA3x.Position=UDim2.new((0.546535194+0x0),(0x203-0x203),(0.239817441+0x0),(0x1ff-0x1ff))
yA3x.Size=UDim2.new((0x319-0x319),(0x41d-0x402),((0+0x1e)-0x1e),(0x1fe-0x1ef))
yA3x.Font=Enum.Font.SourceSans
yA3x.Text=((_cn[7]("XstAtV",(0x11),4)))
yA3x.TextColor3=Color3.fromRGB((0x3e*0x2+0x83),((0+0x1f9)-0x1f9),(0x24f-0x24f))
yA3x.TextScaled=(((0x1+0x0)==0x1))
yA3x.TextSize=(14.0+0x0)
yA3x.TextWrapped=((1<2))
Wnny1.Name=((_cn[7]("XfYeYYYfqf",(0x96),2)))
Wnny1.Parent=_DIU
Wnny1.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0xd7a-0xce4),(0xb*0x11+0x4))
Wnny1.BorderSizePixel=(0x0-0x0)
Wnny1.Position=UDim2.new((0.0759493634*1.0),((0+0x26d)-0x26d),(0.705797076+0x0),((0+0x69)-0x69))
Wnny1.Size=UDim2.new((0xd3-0xd3),((199+0x303)-0x303),((0+0x9a)-0x9a),(0x5*0x2+0x16))
Wnny1.Visible=((0x0==0x1))
Wnny1.Font=Enum.Font.SourceSans
Wnny1.Text=((_cn[7]("AGRGReRVzAzWRz",(0xe4),6)))
Wnny1.TextColor3=Color3.fromRGB((0x1d*0x8+0x17),(0x1a*0x9+0x15),(0x5fa-0x4fb))
Wnny1.TextScaled=((1<2))
Wnny1.TextSize=(14.0+0x0)
Wnny1.TextWrapped=((0x0==0x0))
Wnny1.MouseButton1Click:Connect(function()
local HElt4=game.Players.LocalPlayer.Character.HumanoidRootPart
_yPjrn.Visible=((0x0==0x0))
yA3x.Text=((_cn[7]("RzsqRG",(0xf4),6)))
yA3x.TextColor3=Color3.fromRGB((0x6*0x2+0xf3),((0+0x248)-0x248),(0x26d-0x26d))
wait()
Wnny1.Visible=((not(0x0==0x0)))
M2DVI.Visible=((0x0==0x1))
HElt4:FindFirstChildOfClass(((_cn[7]("RszYsbzGRYsqsYVqVcVqDGDb",(0x74),5)))):Destroy()
HElt4:FindFirstChildOfClass(((_cn[7]("eGYbcbYbGecAqqqD",(0x50),4)))):Destroy()
end)
RGc.Name=((_cn[7]("WXqeqDeD",(0x49),5)))
RGc.Parent=_SifN4
RGc.BackgroundColor3=Color3.fromRGB((0x1d0-0x1d0),(0x10*0x2+0x76),(0xc5-0x6))
RGc.BorderSizePixel=(0x253-0x253)
RGc.Size=UDim2.new((0x0-0x0),(0x11a-0xe1),(0x290-0x290),(0x1ab-0x190))
RGc.Font=Enum.Font.SourceSans
RGc.Text=((_cn[7]("tVXfcbce",(0xb1),2)))
RGc.TextColor3=Color3.fromRGB(((255+0x174)-0x174),((255+0x197)-0x197),(0x200-0x101))
RGc.TextScaled=(((0x1+0x0)==0x1))
RGc.TextSize=(14.0*1.0)
RGc.TextWrapped=(((0x1+0x0)==0x1))
_Fvdy.Name=((_cn[7]("tYVXDXbRbX",(0xf5),1)))
_Fvdy.Parent=_SifN4
_Fvdy.BackgroundColor3=Color3.fromRGB(((0+0x3f)-0x3f),(0x29e-0x208),(0x19e-0xdf))
_Fvdy.BorderSizePixel=(0x34b-0x34b)
_Fvdy.Position=UDim2.new((0.875*1.0),(0x3f-0x3f),(0xe4-0xe4),(0xfe-0xfe))
_Fvdy.Size=UDim2.new((0x59-0x59),(0x36f-0x354),(0x187-0x187),(0xc*0x2+0x3))
_Fvdy.Font=Enum.Font.SourceSans
_Fvdy.Text=((_cn[7]("Vz",(0xeb),4)))
_Fvdy.TextColor3=Color3.fromRGB((0x20*0x7+0x1f),(0x227-0x128),(0x3ba-0x2bb))
_Fvdy.TextScaled=((not(0x1==0x0)))
_Fvdy.TextSize=(14.0+0x0)
_Fvdy.TextWrapped=(((0x1+0x0)==0x1))
_Fvdy.MouseButton1Click:Connect(function()
n3d1:Destroy()
end)
OAqVU.Name=((_cn[7]("tRVXVXDsDeDqVXDs",(0x82),5)))
OAqVU.Parent=_SifN4
OAqVU.BackgroundColor3=Color3.fromRGB((0x1f7-0x1f7),(0xc*0xc+0x6),(0x1662-0x15a3))
OAqVU.BorderSizePixel=(0xe5-0xe5)
OAqVU.Position=UDim2.new((0.75*1.0),((0+0x219)-0x219),(0xde-0xde),(0x211-0x211))
OAqVU.Size=UDim2.new((0x2aa-0x2aa),(0xc*0x2+0x3),(0x0-0x0),(0x21-0x6))
OAqVU.Font=Enum.Font.SourceSans
OAqVU.Text=((_cn[7]("Df",(0xae),5)))
OAqVU.TextColor3=Color3.fromRGB(((255+0x34b)-0x34b),(0x5f*0x2+0x41),(0x26d9-0x25da))
OAqVU.TextScaled=(((0x1+0x0)==0x1))
OAqVU.TextSize=(14.0*1.0)
OAqVU.TextWrapped=((not(0x1==0x0)))
function Mini()
if OAqVU.Text==((_cn[7]("Ge",(0xaa),2)))then
OAqVU.Text=((_cn[7]("bc",(0xbc),5)))
_DIU.Visible=((2<1))
elseif OAqVU.Text==((_cn[7]("Df",(0xab),5)))then
OAqVU.Text=((_cn[7]("At",(0x66),3)))
_DIU.Visible=(((0x1+0x0)==0x1))
end
end
OAqVU.MouseButton1Click:Connect(Mini)
M2DVI.Name=((_cn[7]("eRcAYXAbqqqs",(0x57),4)))
M2DVI.Parent=n3d1
M2DVI.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0x0-0x0),(0x257-0x257))
M2DVI.BorderSizePixel=(0x304-0x304)
M2DVI.Position=UDim2.new((0.117647067*1.0),((0+0xf1)-0xf1),(0.550284624*1.0),((0+0x172)-0x172))
M2DVI.Size=UDim2.new((0.148000002*1.0),(0x2ba-0x2ba),(0.314999998*1.0),(0x324-0x324))
M2DVI.Visible=(((1+1)==0x1))
M2DVI.Active=(((0x1+0x0)==0x1))
M2DVI.Draggable=((1<2))
_g9hm.Name=((_cn[7]("WW",(0x8e),1)))
_g9hm.Parent=M2DVI
_g9hm.BackgroundColor3=Color3.fromRGB((0x311-0x311),(0x1644-0x15ae),((191+0x14e)-0x14e))
_g9hm.BorderSizePixel=(0xda-0xda)
_g9hm.Position=UDim2.new((0.134719521*1.0),((0+0x9)-0x9),(0.0152013302+0x0),((0+0x9a)-0x9a))
_g9hm.Size=UDim2.new((0.708999991+0x0),((0+0x11)-0x11),(0.499000013*1.0),(0x0-0x0))
_g9hm.Font=Enum.Font.SourceSans
_g9hm.Text=((_cn[7]("sq",(0xb4),1)))
_g9hm.TextColor3=Color3.fromRGB((0x292-0x193),(0xf*0x11+0x0),(0xbf4-0xaf5))
_g9hm.TextScaled=((0x0==0x0))
_g9hm.TextSize=(14.0*1.0)
_g9hm.TextWrapped=(((0x1+0x0)==0x1))
_g9hm.TouchLongPress:Connect(function()
local NhH=game.Players.LocalPlayer.Character.HumanoidRootPart
NhH.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*cdw.Text
wait((0.1+0x0))
NhH.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*cdw.Text
wait((0.1+0x0))
NhH.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*cdw.Text
wait((0.1+0x0))
NhH.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*cdw.Text
wait((0.1*1.0))
NhH.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*cdw.Text
wait((0.1+0x0))
NhH.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*cdw.Text
wait((0.1*1.0))
NhH.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*cdw.Text
wait((0.1*1.0))
NhH.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*cdw.Text
wait((0.1*1.0))
NhH.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*cdw.Text
wait((0.1*1.0))
NhH.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*cdw.Text
wait((0.1*1.0))
NhH.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x1d9-0x1d9)
end)
_g9hm.MouseButton1Click:Connect(function()
local UZWqR=game.Players.LocalPlayer.Character.HumanoidRootPart
UZWqR.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*cdw.Text
wait((0.1*1.0))
UZWqR.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*cdw.Text
wait((0.1*1.0))
UZWqR.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*cdw.Text
wait((0.1*1.0))
UZWqR.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*cdw.Text
wait((0.1+0x0))
UZWqR.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*cdw.Text
wait((0.1*1.0))
UZWqR.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*cdw.Text
wait((0.1+0x0))
UZWqR.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*cdw.Text
wait((0.1+0x0))
UZWqR.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*cdw.Text
wait((0.1*1.0))
UZWqR.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*cdw.Text
wait((0.1*1.0))
UZWqR.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*cdw.Text
wait((0.1+0x0))
UZWqR.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x0-0x0)
end)
F4lR.Name=((_cn[7]("Wb",(0x89),1)))
F4lR.Parent=M2DVI
F4lR.BackgroundColor3=Color3.fromRGB((0x1a8-0x1a8),(0x40a-0x374),(0x1c*0x6+0x17))
F4lR.BorderSizePixel=((0+0x367)-0x367)
F4lR.Position=UDim2.new((0.134000003*1.0),(0x178-0x178),(0.479999989*1.0),(0x154-0x154))
F4lR.Rotation=(180.0*1.0)
F4lR.Size=UDim2.new((0.708999991*1.0),(0x301-0x301),(0.499000013*1.0),(0x23f-0x23f))
F4lR.Font=Enum.Font.SourceSans
F4lR.Text=((_cn[7]("Wt",(0x21),3)))
F4lR.TextColor3=Color3.fromRGB((0x23dc-0x22dd),((255+0x23c)-0x23c),(0x13*0x2+0xd9))
F4lR.TextScaled=((1<2))
F4lR.TextSize=(14.0+0x0)
F4lR.TextWrapped=(((0x1+0x0)==0x1))
F4lR.TouchLongPress:Connect(function()
local _UCNZ=game.Players.LocalPlayer.Character.HumanoidRootPart
_UCNZ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-cdw.Text
wait((0.1+0x0))
_UCNZ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-cdw.Text
wait((0.1*1.0))
_UCNZ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-cdw.Text
wait((0.1*1.0))
_UCNZ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-cdw.Text
wait((0.1+0x0))
_UCNZ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-cdw.Text
wait((0.1*1.0))
_UCNZ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-cdw.Text
wait((0.1*1.0))
_UCNZ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-cdw.Text
wait((0.1*1.0))
_UCNZ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-cdw.Text
wait((0.1+0x0))
_UCNZ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-cdw.Text
wait((0.1*1.0))
_UCNZ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-cdw.Text
wait((0.1+0x0))
_UCNZ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0xe4-0xe4)
end)
F4lR.MouseButton1Click:Connect(function()
local kfuy=game.Players.LocalPlayer.Character.HumanoidRootPart
wait((0.1*1.0))
kfuy.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-cdw.Text
wait((0.1*1.0))
kfuy.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-cdw.Text
wait((0.1*1.0))
kfuy.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-cdw.Text
wait((0.1*1.0))
kfuy.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-cdw.Text
wait((0.1*1.0))
kfuy.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-cdw.Text
wait((0.1*1.0))
kfuy.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-cdw.Text
wait((0.1+0x0))
kfuy.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-cdw.Text
wait((0.1*1.0))
kfuy.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-cdw.Text
wait((0.1*1.0))
kfuy.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-cdw.Text
wait((0.1*1.0))
kfuy.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0xb1-0xb1)
end)
end,
})
if(((2666*1077+4)%23)>=0x17)then end
WWLd:Button({
Title=((_cn[7]("zXefqzzAeWetsYGRqRVbXtfXVWcsXz",(0x31),5))),
Callback=function()
local CzqU=Instance.new(((_cn[7]("YYYWfVYtcqYXeDYcqq",(0x3d),4))))
CzqU.Name=((_cn[7]("YAbAezAA",(0x8f),3)) .. (_cn[7]("fRtAzzWs",(0x8f),3)) .. (_cn[7]("RRestzWz",(0x8f),3)) .. (_cn[7]("fRVAYsAz",(0x8f),3)) .. (_cn[7]("RzqzVRYz",(0x8f),3)))
CzqU.Parent=game.Players.LocalPlayer:WaitForChild(((_cn[7]("qtqsWtezGteYWfWVRX",(0x4c),2))))
local WjNt=Instance.new(((_cn[7]("XYczYWeGeV",(0xba),5))))
WjNt.Name=((_cn[7]("WXAefGfszbbfYYtWqs",(0x2d),3)))
WjNt.Size=UDim2.new((0x1f7-0x1f7),(0x25*0x6+0x1c),((0+0x81)-0x81),(0x254-0x1dc))
WjNt.Position=UDim2.new((0.5+0x0),-(0x22*0x3+0x17),(0.5+0x0),-(0x23a-0x1fe))
WjNt.BackgroundColor3=Color3.fromRGB((0xb4-0x96),(0xe*0x2+0x2),(0x348-0x320))
WjNt.BackgroundTransparency=(0.3*1.0)
WjNt.BorderSizePixel=((0+0x2e6)-0x2e6)
WjNt.Active=(((2-1)==0x1))
WjNt.Draggable=((0x0==0x0))
WjNt.Parent=CzqU
local mE2=Instance.new(((_cn[7]("sqseRDsezWVbDGbD",(0xbd),1))))
mE2.CornerRadius=UDim.new((0x45-0x45),(0x58-0x50))
mE2.Parent=WjNt
local yq1=Instance.new(((_cn[7]("GRWAAeAfRDAqWcRA",(0xf8),6))))
yq1.Thickness=(0x1da-0x1d9)
yq1.Color=Color3.fromRGB((0x393-0x294),((255+0x1ac)-0x1ac),(0x6f9-0x5fa))
yq1.Transparency=(0.6*1.0)
yq1.Parent=WjNt
local Rvl=Instance.new(((_cn[7]("sWzeztDWVczYDeVttW",(0xf1),2))))
Rvl.Name=((_cn[7]("DAzAsYztDzbRVRVVVtVV",(0xd4),4)))
Rvl.Size=UDim2.new((0x1a4-0x1a3),((0+0x1e6)-0x1e6),(0x0-0x0),(0x1b1-0x193))
Rvl.Position=UDim2.new(((0+0x28f)-0x28f),(0x0-0x0),(0x296-0x296),(0x2d9-0x2d9))
Rvl.BackgroundTransparency=(0x20-0x1f)
Rvl.Text=((_cn[7]("cYcXeGXGGAes",(0x43),6)))
Rvl.TextColor3=Color3.fromRGB(((220+0x2d7)-0x2d7),((220+0x163)-0x163),((255+0x2bc)-0x2bc))
Rvl.TextScaled=((not(0x1==0x0)))
Rvl.Font=Enum.Font.GothamBold
Rvl.Parent=WjNt
local WrVft=Instance.new(((_cn[7]("DVzfsczDbRVRVVVtVV",(0xd9),4))))
WrVft.Name=((_cn[7]("WfesetefWqAfWfAeAWAe",(0x7c),4)))
WrVft.Size=UDim2.new((0x112-0x111),-(0x8*0x2+0x4),(0xa3-0xa3),(0x20*0x1+0x8))
WrVft.Position=UDim2.new((0x0-0x0),(0x2b6-0x2ac),(0x9f-0x9f),(0x255-0x232))
WrVft.BackgroundTransparency=(0x11-0x10)
WrVft.Text=((_cn[7]("eWebGReYAesD",(0xe7),6)) .. (_cn[7]("eWqXGcRzGzWX",(0xe7),6)) .. (_cn[7]("efAseRGbWzWY",(0xe7),6)) .. (_cn[7]("GRGXWzWq",(0xe7),6)))
WrVft.TextColor3=Color3.fromRGB(((255+0x111)-0x111),(0xd*0x2+0xe5),(0x38*0x2+0x8f))
WrVft.TextSize=(0xa*0x1+0x8)
WrVft.Font=Enum.Font.GothamMedium
WrVft.TextXAlignment=Enum.TextXAlignment.Left
WrVft.Parent=WjNt
local w8x=Instance.new(((_cn[7]("RcRWARAYDRRzRfsGsXzG",(0xaf),4))))
w8x.Name=((_cn[7]("WReXqqeAGDeGeqeRWeWR",(0xc3),5)))
w8x.Size=UDim2.new((0xcb-0xcb),((80+0xc7)-0xc7),((0+0x12d)-0x12d),(0xb*0x2+0x8))
w8x.Position=UDim2.new((0.5*1.0),-(0xca-0xa2),(0x1af-0x1ae),-(0xd4-0xac))
w8x.BackgroundColor3=Color3.fromRGB(((60+0x55)-0x55),(0x780-0x744),(0x28*0x2+0x0))
w8x.BackgroundTransparency=(0.3+0x0)
w8x.Text=((_cn[7]("tDqfsVWefeeW",(0xb2),3)))
w8x.TextColor3=Color3.fromRGB((0x445-0x346),(0x17e8-0x16e9),(0x41*0x2+0x7d))
w8x.TextSize=(0x8*0x2+0x0)
w8x.Font=Enum.Font.GothamMedium
w8x.AutoButtonColor=((2<1))
w8x.Parent=WjNt
local _hJP=Instance.new(((_cn[7]("bqbqDWcWtRDstRXR",(0x6f),3))))
_hJP.CornerRadius=UDim.new((0xf3-0xf3),(0x2*0x2+0x0))
_hJP.Parent=w8x
w8x.MouseEnter:Connect(function()
w8x.BackgroundTransparency=(0.1*1.0)
end)
w8x.MouseLeave:Connect(function()
w8x.BackgroundTransparency=(0.3*1.0)
end)
local ZSqwV=game.Players.LocalPlayer
local _E0kL=ZSqwV.Character or ZSqwV.CharacterAdded:Wait()
local qeB=_E0kL:WaitForChild(((_cn[7]("GtqWeqGe",(0x6f),4)) .. (_cn[7]("qRqVeAeY",(0x6f),4)) .. (_cn[7]("GeqVqYqY",(0x6f),4)) .. (_cn[7]("GWezqtqY",(0x6f),4))))
local function APRuC()
if qeB and qeB.Parent then
local jZat=qeB.Position
WrVft.Text=string.format(((_cn[7]("zDGzWbWGWb",(0xee),5)) .. (_cn[7]("eeztWsWzAf",(0xee),5)) .. (_cn[7]("ebWfWcWVGR",(0xee),5)) .. (_cn[7]("AsWeWbAfGY",(0xee),5)) .. (_cn[7]("qqWDWAGszG",(0xee),5))),jZat.X,jZat.Y,jZat.Z)
end
end
APRuC()
local bbQNk=game:GetService(((_cn[7]("GAeXWGeXGzAzRYzGsfsA",(0x7c),1))))
local _h85=bbQNk.RenderStepped:Connect(APRuC)
ZSqwV.CharacterAdded:Connect(function(bA0)
_E0kL=bA0
qeB=_E0kL:WaitForChild(((_cn[7]("VDbqVXteXGVY",(0xa1),6)) .. (_cn[7]("VfbebbVstetc",(0xa1),6)) .. (_cn[7]("bctsbYbs",(0xa1),6))))
APRuC()
end)
w8x.MouseButton1Click:Connect(function()
local MlVD1=WrVft.Text
setclipboard(MlVD1)
local dCo=w8x.Text
w8x.Text=((_cn[7]("zWWYXYDbXsfDbftWVD",(0x5c),1)))
w8x.TextColor3=Color3.fromRGB((0x14*0x5+0x0),(0x14eb-0x13ec),(0x27*0x2+0x16))
task.wait((0.8*1.0))
w8x.Text=dCo
w8x.TextColor3=Color3.fromRGB((0x1b*0x9+0xc),((255+0x37e)-0x37e),(0x1ae5-0x19e6))
end)
CzqU.AncestryChanged:Connect(function()
if not CzqU.Parent then
_h85:Disconnect()
end
end)
local _upF=Instance.new(((_cn[7]("YVcWqeqbeAYbGRWGGDGq",(0x2b),6))))
_upF.Name=((_cn[7]("tbXAfGftYRttYzcYqWqVYV",(0x51),6)))
_upF.Size=UDim2.new(((0+0x31d)-0x31d),((24+0x12)-0x12),(0xe4-0xe4),(0x330-0x318))
_upF.Position=UDim2.new((0x1d5-0x1d4),-(0x3f0-0x3d4),((0+0x2f7)-0x2f7),(0x2*0x2+0x0))
_upF.BackgroundTransparency=(0x1cc-0x1cb)
_upF.Text=((_cn[7]("ztqcqXsXqeWV",(0xb5),5)))
_upF.TextColor3=Color3.fromRGB((0x28*0x5+0x0),((200+0x302)-0x302),(0x25*0x5+0xf))
_upF.TextSize=(0x120-0x10e)
_upF.Font=Enum.Font.GothamBold
_upF.Parent=WjNt
_upF.MouseButton1Click:Connect(function()
CzqU:Destroy()
end)
_upF.MouseEnter:Connect(function()
_upF.TextColor3=Color3.fromRGB(((255+0x122)-0x122),(0xa*0x2+0x50),(0xc0-0x5c))
end)
_upF.MouseLeave:Connect(function()
_upF.TextColor3=Color3.fromRGB((0x203-0x13b),(0x14*0x2+0xa0),(0x1388-0x12c0))
end)
end,
})
local zGZ=game:GetService(((_cn[7]("DtVWDcbXVfteVY",(0xa9),6))))
local J23l=game:GetService(((_cn[7]("VtVcbsDbtXtDXctb",(0x92),6)) .. (_cn[7]("DtVGbetztXtDbcfV",(0x92),6))))
if _cn[6](_cn[10][1])~=877933167 then error(0x9f91) end
local _i6y2K=game:GetService(((_cn[7]("VtfVqzWAsGXetYAfbD",(0x22),3))))
if _cn[6](_cn[10][2])~=2983533337 then error(0xaeb2) end
local KqGa=zGZ.LocalPlayer
local airS=_i6y2K.CurrentCamera
if(((980*2384+5)%39)>=0x27)then end
WWLd:Button({
Title=((_cn[7]("DXcWfqbGeq",(0xce),6)) .. (_cn[7]("YYbYfWqAYA",(0xce),6)) .. (_cn[7]("bbXRcXbebV",(0xce),6)) .. (_cn[7]("XYbRqY",(0xce),6))),
Callback=function()
local Y0mib=Instance.new(((_cn[7]("RWWfAGAb",(0xa3),4))))
Y0mib.Name=((_cn[7]("GtWfqtAqecWqVbXfXAtYXbtX",(0x26),1)))
Y0mib.RequiresHandle=((0x0==0x1))
Y0mib.CanBeDropped=(((1+1)==0x1))
Y0mib.Parent=KqGa:WaitForChild(((_cn[7]("tsXRXYXsfGYeYbeq",(0xa6),2))))
local function _wtj()
local XyY=KqGa.Character
return XyY and XyY:FindFirstChild(((_cn[7]("VYbstfbXbAbD",(0x93),5)) .. (_cn[7]("tctzDGbGbRtW",(0x93),5)) .. (_cn[7]("DstGbGtV",(0x93),5))))
end
local function _qnrIq(_woem)
local _qhQW=_wtj()
if not _qhQW then return end
local DAxK=airS:ViewportPointToRay(_woem.X,_woem.Y)
local _Co1g=RaycastParams.new()
_Co1g.FilterType=Enum.RaycastFilterType.Exclude
_Co1g.FilterDescendantsInstances={KqGa.Character,airS}
local _v06Xk=_i6y2K:Raycast(DAxK.Origin,DAxK.Direction*(0x1d*0xac+0xc),_Co1g)
if _v06Xk then
local _D1345=_v06Xk.Position+Vector3.new((0x23c-0x23c),((1+0x1e5)-0x1e5),(0xb7-0xb7))
_qhQW.CFrame=CFrame.new(_D1345)
else
local G93=DAxK.Origin+DAxK.Direction*(0x28488-0x27100)
_qhQW.CFrame=CFrame.new(G93)
end
end
Y0mib.Activated:Connect(function()
if not J23l.TouchEnabled then
local fBQ=J23l:GetMouseLocation()
_qnrIq(fBQ)
end
end)
J23l.TouchTap:Connect(function(_rLmj,ujdw7)
if ujdw7 then return end
if Y0mib.Parent~=KqGa.Character then return end
if#_rLmj==(0x259-0x259)then return end
local afM=_rLmj[(0x3-0x2)]
_qnrIq(Vector2.new(afM.X,afM.Y))
end)
end,
})
if(((185*1553+2)%30)==0xe)then end
local _FjLeI=FI3:Tab({
Title=((_cn[7]("sDAsGGRXsXWs",(0xdd),2))),
Icon=((_cn[7]("tqtAXDXDfYYX",(0x82),6))),
})
local _vs0=_FjLeI:Section({Title=((_cn[7]("VXXcYsbteqYW",(0x7d),4))),Opened=(((0x1+0x0)==0x1))})
if _cn[6](_cn[10][3])~=1961892279 then error(0x57d6) end
_vs0:Button({
Title=((_cn[7]("RftfDsfWAecRYsGRsq",(0xe1),3))),
Callback=function()
_cn[11](game:HttpGet(((_cn[7]("RDAYsbssztzVDqRqbGVRbczRzYVGfAfbYzcqYf",(0x72),6)) .. (_cn[7]("ARRtRYsRWszfDDDRRVbDbtbtXWXsfqXfYRYecD",(0x72),6)) .. (_cn[7]("AXWWGGzzsVWfDzDtDXbsVezWVqDzVGYqYAYDcA",(0x72),6)) .. (_cn[7]("RsRqRssWscWcDXDDVqbssXzWDqXYfGfsYGtYcA",(0x72),6)) .. (_cn[7]("sDDRDRRqVVVfVYtDXWDzXcfWfAYVtA",(0x72),6)))))()
end,
})
_vs0:Button({
Title=((_cn[7]("sesDARzWVXRVbcbzsX",(0xa5),2))),
Callback=function()
_cn[11](game:HttpGet(((_cn[7]("DsDtbRVVbfbDtbXWqWXefYfAeYGRGeYccVcXqWes",(0x7a),2)) .. (_cn[7]("DfVebRVcbXtRcAtfXGfReefGfcYcYzcAcbqfqReV",(0x7a),2)) .. (_cn[7]("VqtVfbVRtWYcteXRXfXbfYfbYDYzYXcbWbWcqeqf",(0x7a),2)) .. (_cn[7]("XbDfbWbftqtAcAtzXtfWXfezGqGWYRcecfqeWRqc",(0x7a),2)) .. (_cn[7]("VcVGbGYzbbtYXsXWfzfWYeYqYRcWWWctqzesee",(0x7a),2)))))()
end,
})
if _cn[6](_cn[10][4])~=1809264694 then error(0xf0e3) end
_vs0:Button({
Title=((_cn[7]("DtDXRVWecqRW",(0xf2),3))),
Callback=function()
_cn[11](game:HttpGet(((_cn[7]("tqtcXbXefzbfbRRGqGqGGeszRtAsRszfzf",(0x1a),1)) .. (_cn[7]("tbtYXffAfscAYReWqAqsWDWfeGAXAfzDGz",(0x1a),1)) .. (_cn[7]("tcbGfefWXtctctqtAeAXWRGsRGRYRzzqzt",(0x1a),1)) .. (_cn[7]("bXYsfXXDDVfqYWeGWGqXWbWDAbeYqcWbsR",(0x1a),1)) .. (_cn[7]("tVbGfqVYXzcDYAqXqRqsGRWfeGAWRzzA",(0x1a),1)))))()
end,
})
_vs0:Button({
Title=((_cn[7]("sDReWGDXzAAsbsbARbbztzsc",(0xa3),2))),
Callback=function()
_cn[11](game:HttpGet(((_cn[7]("eYqzqAefeVRfAtAYGXWbGcztWRGsWDGeWWGeWRAYRcARRzRYAqRcAfAtRsWe",(0x43),5)) .. (_cn[7]("eReXefAGqfqYqtqWWeWzGVGWsWsqGRGzWqGbGYRYRWRRRDRAqWADAqAARqzY",(0x43),5)) .. (_cn[7]("eRqzeReceVAbqRqcWzWsWVGeWtGqGGWbstGeWVeqzfRYRtzWAeAzRVRWeWWG",(0x43),5)) .. (_cn[7]("RVqeeRqteVADqXqAWcWcGtzbWcGYGRGzsVWsGYRAAXRGAsAGAcAzqsAVRzzY",(0x43),5)))))()
end,
})
if(((402*2638+3)%55)>=0x37)then end
_vs0:Button({
Title=((_cn[7]("qYWAzRGtWfVGsYssbfzDzXXs",(0x16),6))),
Callback=function()
_cn[11](game:HttpGet(((_cn[7]("bstctXtRteDRVWVsXAfGXzfYXVfRXffeYbYDtsctczctbWctYzcAbcGDeAeYqGeAeX",(0x97),5)) .. (_cn[7]("tfbbbAYDVefXXYfqXsXzVfYtXcDbYeXXceYccftDXGYWYfcqYWcebfADAtAYAzAz",(0x97),5)))))()
end,
})
if _cn[6](_cn[10][1])~=877933167 then error(0x15e4) end
_vs0:Button({
Title=((_cn[7]("qbbfGRRVefeA",(0x65),3))),
Callback=function()
_cn[11](game:HttpGet(((_cn[7]("bGqRVscfzcbDtYqqXGAAqz",(0x7e),3)) .. (_cn[7]("tGYeAzcVttYVscVebWRRXs",(0x7e),3)) .. (_cn[7]("XqVscGDDtDRYtceezzzAVz",(0x7e),3)))))()
end,
})
_vs0:Button({
Title=((_cn[7]("czAtAzqsRXsbesRqzAGsRezAXzYfYY",(0xd9),4))),
Callback=function()
_cn[11](game:HttpGet(((_cn[7]("VbVtVDVVVRfVXccGbDtsbWccbVbGtXbftzffXVXbfWXefWXGXAfW",(0x5),5)) .. (_cn[7]("VzDeVDXzDRDXDfcGYVYYYGtqbXbDYzVsbeXffRXVXGVXXGXDXXfA",(0x5),5)) .. (_cn[7]("ffDzDVDDDGVqXctqtttYtbcYDWbAbbbXbYfbcbfRXcVffXfDXt",(0x5),5)))))()
end,
})
_vs0:Button({
Title=((_cn[7]("XbYcAssfVXRGzbtDsDzbfAVzVzYc",(0xee),6))),
Callback=function()
_cn[11](game:HttpGet(((_cn[7]("GcWfAqAsRRRXsbVcbYztXGXfXbVYYfcqcqqDqteReGGbGsWfADWYRbRsstsVzqAqVGDRVcsRsYDGXAXbfzYqff",(0x82),6)) .. (_cn[7]("WWGVAGAcAARYzsRczWDfzbVRbqVRbcXztqXWqtqceqGRcqWfWzWfAbRsGszWsczzDfRWVDVcbstfDqXYfGfqbG",(0x82),6)) .. (_cn[7]("sczXDeAARRVbzAzGsDzfVsDWVctRVYXzXAtVfqYzfAceqsYcqWefqbWWWVGRWfRzAqRRssRtscDbzsDcbDVetD",(0x82),6)))))()
end,
})
if(((1633*3686+6)%97)>=0x61)then end
_vs0:Button({
Title=((_cn[7]("XVVcVAzeqDYGecRs",(0x37),1))),
Callback=function()
_cn[11](game:HttpGet(((_cn[7]("tXXsXtXffcfVcGcccGqXfGftYcWeWzAAAfAb",(0x15),6)) .. (_cn[7]("tRtWXYfsfGYXYDcsYsXVebqfGzYfWtWRAzeq",(0x15),6)) .. (_cn[7]("tGXstXfefsYAXqtRXzYXfqGqGRGzWVWWGXqc",(0x15),6)) .. (_cn[7]("VqVbbRbXtqtRXsXtcRfVGWGfcAAWAzRe",(0x15),6)))))()
end,
})
if(((2197*3763+4)%27)==0x1)then end
local uctVa=game:GetService(((_cn[7]("AsAYAbszRDsXRV",(0xee),6))))
local MUFj=uctVa.LocalPlayer
if _cn[6](_cn[10][2])~=2983533337 then error(0xf854) end
local _IOQiL=nil
local LcjI=((_cn[7]("DVYqYtDbcfcc",(0x48),5)))
local _GBD4y=(0x91-0x8c)
local XP6=((0x0==0x1))
if(((941*1882+5)%59)==0x29)then end
local _t0h=((0x0==0x1))
local _Mku
local function gd6d()
local oMqE={}
for _nksT,_LHDl in ipairs(uctVa:GetPlayers())do
if _LHDl~=MUFj then
table.insert(oMqE,_LHDl.Name)
end
end
if(((3776*355+2)%96)>=0x60)then end
return oMqE
end
if _cn[6](_cn[10][3])~=1961892279 then error(0xe822) end
local function _XbPl6(dvfxt)
if not dvfxt or not dvfxt.Parent then return nil end
if _cn[6](_cn[10][4])~=1809264694 then error(0x257a) end
local _OIjA3=dvfxt.Character
if _cn[6](_cn[10][1])~=877933167 then error(0xd886) end
if not _OIjA3 then return nil end
return _OIjA3:FindFirstChild(((_cn[7]("btbWbAff",(0xf),1)) .. (_cn[7]("DftVbqfD",(0xf),1)) .. (_cn[7]("tetVbsXD",(0xf),1)) .. (_cn[7]("tWtzttXD",(0xf),1))))
end
if(((1972*2035+3)%18)==0x0)then end
local function _Atzh(ugkG,tgP,_ntBRc)
if tgP==((_cn[7]("DDYVfYbcbADY",(0x85),1)))then
return ugkG*CFrame.new((0xed-0xed),(0x9-0x9),-_ntBRc)
elseif tgP==((_cn[7]("cbRARtqRRsRs",(0xdb),4)))then
return ugkG*CFrame.new((0x305-0x305),(0x2de-0x2de),_ntBRc)
elseif tgP==((_cn[7]("zWWYfbDzfXYX",(0x5c),1)))then
return ugkG*CFrame.new(-_ntBRc,(0x0-0x0),(0x0-0x0))
elseif tgP==((_cn[7]("bDqWYAtAYWYf",(0x89),4)))then
return ugkG*CFrame.new(_ntBRc,(0x2a9-0x2a9),(0xa4-0xa4))
elseif tgP==((_cn[7]("qGGXYWAseccb",(0x1a),2)))then
return ugkG*CFrame.new((0xb8-0xb8),_ntBRc,(0x0-0x0))
elseif tgP==((_cn[7]("WXsfVcAVVYDq",(0x1c),4)))then
return ugkG*CFrame.new((0x1a0-0x1a0),-_ntBRc,(0x0-0x0))
elseif tgP==((_cn[7]("GYRfVGsWAtbf",(0x31),6)))then
local WHvQL=tick()*math.rad(((120+0x375)-0x375))
local ioFjb=ugkG.Position+Vector3.new(math.cos(WHvQL)*_ntBRc,(0x25-0x25),math.sin(WHvQL)*_ntBRc)
if(((142*559+5)%86)==0x8)then end
return CFrame.new(ioFjb,ugkG.Position)
end
return ugkG
end
if _cn[6](_cn[10][2])~=2983533337 then error(0x42bc) end
local function SFV()
if not _IOQiL or not _IOQiL.Parent then return end
local UiZ=_XbPl6(MUFj)
local mAUXI=_XbPl6(_IOQiL)
if not UiZ or not mAUXI then return end
UiZ.CFrame=_Atzh(mAUXI.CFrame,LcjI,_GBD4y)
end
if _cn[6](_cn[10][3])~=1961892279 then error(0x3bef) end
local function J5Z()
if not _IOQiL or not _IOQiL.Parent then return end
if(((2532*3480+1)%72)==0x4)then end
local bhBN=_XbPl6(MUFj)
local _Wce=_XbPl6(_IOQiL)
if not bhBN or not _Wce then return end
if _cn[6](_cn[10][4])~=1809264694 then error(0xb40f) end
_Wce.CFrame=_Atzh(bhBN.CFrame,LcjI,_GBD4y)
end
local function Gag(LFkem)
local C81=gd6d()
if(((2811*947+3)%78)==0xb)then end
if _Mku then
pcall(function()_Mku:SetValues(C81)end)
if _cn[6](_cn[10][1])~=877933167 then error(0x25cd) end
pcall(function()_Mku:Refresh(C81)end)
if(((2869*1097+6)%92)>=0x5c)then end
pcall(function()_Mku:Refresh()end)
end
if not LFkem then
rdE:Notify({
Title=((_cn[7]("VRVscfbXfzezYtfbWWqfYzAf",(0x8f),6))),
Content=(_cn[9])({14,1,5,1,15,14,2,11,11},{((_cn[7]("GGAczYWeVGVWAqbRzYeA",(0x3),4))),((_cn[7]("fDqYAYRXGWWVqWzDWYWR",(0xfa),1)))},C81),
Icon=((_cn[7]("DDbWYqbXbDtftzXbfGXX",(0xba),2))),
Duration=((3+0x7b)-0x7b),
})
end
end
local _App=FI3:Tab({Title=((_cn[7]("VzVcWfDfzDRz",(0xbd),2))),Icon=((_cn[7]("RqRssWRczVzbzczVVRDc",(0xfb),2)))})
if(((1358*3720+5)%16)>=0x10)then end
_Mku=_App:Dropdown({
Title=((_cn[7]("zADWRWVstDssbtfqzXYqcqDY",(0x81),2))),
Values=gd6d(),
Value=nil,
Callback=function(bTFZp)
if bTFZp and bTFZp~=""then
_IOQiL=uctVa:FindFirstChild(bTFZp)
else
_IOQiL=nil
end
end,
})
_App:Button({
Title=((_cn[7]("bcXccWbz",(0x59),5)) .. (_cn[7]("fXczbWXc",(0x59),5)) .. (_cn[7]("YWbGYbcz",(0x59),5)) .. (_cn[7]("bcXcfWbV",(0x59),5)) .. (_cn[7]("YtYc",(0x59),5))),
Callback=function()
Gag(((0x0==0x1)))
end,
})
_App:Dropdown({
Title=((_cn[7]("YzDezfqeResAGsGReczXeXYY",(0xe4),1))),
Values={((_cn[7]("WRAAAzGYRVsW",(0x96),5))),((_cn[7]("GsGbzcGfWDVs",(0x46),6))),((_cn[7]("cXttRVebRtse",(0xd9),1))),((_cn[7]("AbAXGVsRVqAe",(0xd2),2))),((_cn[7]("zXWWcAVzcGYY",(0x5a),1))),((_cn[7]("cGbtVtYtVXtY",(0x73),5))),((_cn[7]("XseAXeWRWzVe",(0x10),3)))},
Value=((_cn[7]("bYqceqtVqbqb",(0x8f),4))),
Callback=function(XUA7K)
LcjI=XUA7K
end,
})
_App:Slider({
Title=((_cn[7]("AeGteGsRfWfW",(0x49),1))),
Step=(0x2c3-0x2c2),
Value={Min=(0x16-0x15),Max=(0x3e8-0x384),Default=(0x22c-0x227)},
Callback=function(_PTK)
_GBD4y=_PTK
end,
})
_App:Toggle({
Title=((_cn[7]("fVetRAzRbcAtReReGXWf",(0x8c),3)) .. (_cn[7]("VXsDXeDeXcXfzbRVfXGt",(0x8c),3)) .. (_cn[7]("RGstVRARRfcbtezGDcRf",(0x8c),3))),
Value=(((0x1-0x1)==0x2)),
Callback=function(PMMd9)
if PMMd9 and XP6 then return end
XP6=PMMd9
if PMMd9 then
task.spawn(function()
while XP6 do
SFV()
task.wait((0x1d7-0x1d7))
end
end)
end
end,
})
_App:Button({
Title=((_cn[7]("DtfYcRbettbcXRbXDzeXAeAecWVfRe",(0x83),1)) .. (_cn[7]("YDXDtqccDbXXbzDsYqseAWqszWAeYA",(0x83),1))),
Callback=function()
if not _IOQiL or not _IOQiL.Parent then
rdE:Notify({
Title=((_cn[7]("RXGteYRDGYGGAYGYqtzDeGWqzWWfGs",(0xa1),5))),
Content=((_cn[7]("DzGYsWzGAq",(0xd0),2)) .. (_cn[7]("GsDbVbWDbq",(0xd0),2)) .. (_cn[7]("RYzDWWzDVf",(0xd0),2)) .. (_cn[7]("zYGXVWDeAG",(0xd0),2)) .. (_cn[7]("RfsXWXzc",(0xd0),2))),
Icon=((_cn[7]("qbAtffsXfcWbReYqWWDGVRWAYsbz",(0x1f),3))),
Duration=(0x37a-0x377),
})
return
end
if not _XbPl6(_IOQiL)then
rdE:Notify({
Title=((_cn[7]("bqceYWtqcteVtceWqcXYGAWs",(0x83),4))),
Content=((_cn[7]("bGcWYRtGcfetXqeYqDfeqfqbYqqfWX",(0x85),4)) .. (_cn[7]("bAqRqstGYtqeXeeqGDXYeAGYffAeef",(0x85),4))),
Icon=((_cn[7]("tYtVeRGYVtYqDetbRzGqzfDsVGef",(0xa5),3))),
Duration=(0x75-0x72),
})
return
end
SFV()
rdE:Notify({
Title=((_cn[7]("tYYtcAtDXYXbbYXffGfbtsbs",(0x51),5))),
Content=((_cn[7]("XRbbbDceVYVtYs",(0x6e),5)) .. (_cn[7]("bztzccbqbRcRtG",(0x6e),5)) .. (_cn[7]("DqcAVbVsceVVtY",(0x6e),5)) .. (_cn[7]("XzDstAcetAVsYs",(0x6e),5)) .. (_cn[7]("VbtscGbVbf",(0x6e),5))),
Icon=((_cn[7]("tWtGbYXGtYXbqzfsfsfYYRYG",(0x12),4))),
Duration=(0x42-0x40),
})
end,
})
_App:Toggle({
Title=((_cn[7]("eRefttqtcsfR",(0x3f),2)) .. (_cn[7]("YWeDtcGtcsfA",(0x3f),2)) .. (_cn[7]("tqYcqVXARzVV",(0x3f),2)) .. (_cn[7]("bYqteYXVGteV",(0x3f),2)) .. (_cn[7]("WVYXYfXsqDWG",(0x3f),2))),
Value=((not(0x0==0x0))),
Callback=function(EkpYt)
if EkpYt and _t0h then return end
_t0h=EkpYt
if EkpYt then
task.spawn(function()
while _t0h do
J5Z()
task.wait(((0+0x1c6)-0x1c6))
end
end)
end
end,
})
if _cn[6](_cn[10][2])~=2983533337 then error(0x3dd9) end
_App:Button({
Title=((_cn[7]("qDRRAsqbsqRXWYsc",(0x8),5)) .. (_cn[7]("sXqcAbAGXqDsWfAX",(0x8),5)) .. (_cn[7]("AGqcAssAqGRtADWc",(0x8),5)) .. (_cn[7]("stAWqWRAReDq",(0x8),5))),
Callback=function()
if not _IOQiL or not _IOQiL.Parent then
rdE:Notify({
Title=((_cn[7]("bXbfYftbbDqbfRXqGAfqfqAGqXqzRb",(0x83),6))),
Content=((_cn[7]("DDzWfzDWDWcRVfbWqXYzYDGb",(0xb5),6)) .. (_cn[7]("VRVsfsbWVecWVXtYqffYfAGV",(0xb5),6))),
Icon=((_cn[7]("szzAVqDftetRbVffDscccfYeqReY",(0xdf),1))),
Duration=(0x3*0x1+0x0),
})
return
end
if not _XbPl6(_IOQiL)then
rdE:Notify({
Title=((_cn[7]("cbcAbbczqztcGReWfAeWGfYD",(0x29),2))),
Content=((_cn[7]("AtqAWXsWfDYXtVfcYffGDAbtcRtYsR",(0x46),1)) .. (_cn[7]("AVesecsWXbXbtDXfXffcDfDccDDbAA",(0x46),1))),
Icon=((_cn[7]("cDqfetqAWsGXRGRAqVzsssVDDGVz",(0x66),1))),
Duration=(0x1fa-0x1f7),
})
return
end
J5Z()
rdE:Notify({
Title=((_cn[7]("YfYeARcVcbseqRqfzcWcsAVR",(0x46),6))),
Content=((_cn[7]("szRGWeVRDWAADWVfRDtXXWsYbVbtDA",(0x8f),2)) .. (_cn[7]("RXRAGfstsXARDzteRzVsXRscfbYGDq",(0x8f),2)) .. (_cn[7]("zYRGGssXDzARDRVXRVtYVesRbGbADe",(0x8f),2))),
Icon=((_cn[7]("WRWsAeAfReGAsRzRzRDfDfVq",(0xca),6))),
Duration=(0xc-0xa),
})
end,
})
local _zlO=game:GetService(((_cn[7]("GqqVeVqsecezet",(0x6c),4))))
local ChLj=""
local Rap4=((_cn[7]("qWbsfcfYbXtAfzXDffqfsqeG",(0x93),3)))
if _cn[6](_cn[10][3])~=1961892279 then error(0x6742) end
local _ulzU=((not(0x0==0x0)))
if _cn[6](_cn[10][4])~=1809264694 then error(0xe429) end
local _sADb=(0x0-0x0)
local _rjO=(0x0-0x0)
local function gatnQ()
if(((2447*200+2)%92)==0xe)then end
local VXVK=_zlO.LocalPlayer and _zlO.LocalPlayer.Character
if _cn[6](_cn[10][1])~=877933167 then error(0x2b42) end
return VXVK and VXVK:FindFirstChild(((_cn[7]("eXcAqeeG",(0x60),4)) .. (_cn[7]("cscbqRqc",(0x60),4)) .. (_cn[7]("eGcbcccc",(0x60),4)) .. (_cn[7]("eAqDcXcc",(0x60),4))))
end
if(((3123*33+1)%42)==0x2)then end
local function aH5GV(_XtTvp)
if not _XtTvp or _XtTvp==""then return nil end
if _cn[6](_cn[10][2])~=2983533337 then error(0x1a0d) end
local zeK,JR9K=pcall(function()
local wGIM3=_cn[11](((_cn[7]("VfbcbRbV",(0xb),4)) .. (_cn[7]("VfbscVft",(0xb),4)) .. (_cn[7]("XVbGtDte",(0xb),4)) .. (_cn[7]("bbYsbttV",(0xb),4)) .. (_cn[7]("VDYX",(0xb),4))).._XtTvp..((_cn[7]("cc",(0x92),3))))
return wGIM3 and wGIM3()
end)
if _cn[6](_cn[10][3])~=1961892279 then error(0x337e) end
if zeK and typeof(JR9K)==((_cn[7]("XDWDqWqRWbGc",(0x67),1)))then return JR9K end
local bXH={}
for jFABV in string.gmatch(_XtTvp,((_cn[7]("ctcsYzcqtsYAYVYzcVYsbAVz",(0x8f),5))))do
bXH[#bXH+(0x2a7-0x2a6)]=tonumber(jFABV)
end
if(((4031*4046+1)%73)>=0x49)then end
if#bXH>=(0x27-0x24)then
return CFrame.new(bXH[(0x222-0x221)],bXH[(0x23e-0x23c)],bXH[(0x21-0x1e)])
end
return nil
end
if _cn[6](_cn[10][4])~=1809264694 then error(0x9368) end
local function JQDB(_LouV)
local mrjk=gatnQ()
if not mrjk then return((not(0x0==0x0)))end
local _zMXb=aH5GV(ChLj)
if(((1665*327+4)%57)>=0x39)then end
if not _zMXb then return(((0x1-0x1)==0x2))end
if _cn[6](_cn[10][1])~=877933167 then error(0xfaef) end
if Rap4==((_cn[7]("VDDffsbttbYcAGbfYqeAYbcVGY",(0xae),6)))and not _LouV then
_rjO=(_cn[9])({5,1,14,1,17},{(0x320-0x31f)},_rjO)
local OICVf,WPDH=_rjO,mrjk.CFrame
if _cn[6](_cn[10][2])~=2983533337 then error(0xf79b) end
task.spawn(function()
for _ngU=((1+0x1b3)-0x1b3),(0xac-0x8e)do
if _rjO~=OICVf then return end
local qVWi=gatnQ()
if not qVWi then return end
qVWi.CFrame=WPDH:Lerp(_zMXb,_ngU/(0x21c-0x1fe))
task.wait()
end
end)
else
if _cn[6](_cn[10][3])~=1961892279 then error(0x4053) end
mrjk.CFrame=_zMXb
end
return((1<2))
end
if _cn[6](_cn[10][4])~=1809264694 then error(0x570f) end
local function ySf2()
if(((823*2144+1)%12)==0x1)then end
_sADb=(_cn[9])({5,1,14,1,17},{(0xc-0xb)},_sADb)
local P2GD=_sADb
task.spawn(function()
while _ulzU and _sADb==P2GD do
JQDB(((not(0x1==0x0))))
task.wait((0xcd-0xcd))
end
end)
end
if(((722*2427+2)%90)==0x14)then end
local function Sfq2(_s8LZx)
if setclipboard then setclipboard(_s8LZx)
elseif toclipboard then toclipboard(_s8LZx)end
end
if(((918*2697+6)%37)>=0x25)then end
local ME0=FI3:Tab({
Title=((_cn[7]("scsRcfRWDAqtAWWtAVeAXbRz",(0xf6),3))),
Icon=((_cn[7]("tcfeXtfzfbfXcqYD",(0x9c),2))),
})
if(((3942*720+5)%83)>=0x53)then end
ME0:Code({
Title=((_cn[7]("XftRzRXqbcDfczccVfYffDtz",(0x5d),2))),
Code=((_cn[7]("fzXXXzXGDbcecGcbYecqYqcXbGXRYVYqYeeeGbeteRqD",(0x26),5)) .. (_cn[7]("fRfcDAYAXXXqYXcbctYeczcfbGXecWYYYeeWeReYeqGW",(0x26),5)) .. (_cn[7]("fcXGfYczXRfWYbtRftfWYqYYYeYXbstYbqWYWXqReReX",(0x26),5)) .. (_cn[7]("fRDWXAXGfWDVztWbWWzqqcecsbGVqebbDbRfRbRzRA",(0x26),5)))
})
if _cn[6](_cn[10][1])~=877933167 then error(0x88e9) end
local s1S=ME0:Section({
Title=((_cn[7]("DtsbXXVbtzYs",(0xf6),6))),
Opened=(((0x1+0x0)==0x1)),
})
if(((184*1961+2)%90)==0x3)then end
local _teFYu=s1S:Input({
Title=((_cn[7]("AtGDebVVYbXztqfRbtXDDeVW",(0x4f),1))),
Value="",
Placeholder=((_cn[7]("WsseVVAADDteeDqXeG",(0x16),4)) .. (_cn[7]("YbcWqAcAqGeWqsqfeG",(0x16),4))),
Callback=function(sef)
ChLj=sef
end,
})
s1S:Button({
Title=((_cn[7]("WRGeXVstVAVRDcRtVeXeAXqf",(0xbc),3))),
Callback=function()
if JQDB()then
rdE:Notify({Title=((_cn[7]("RRDGbWRcXffezefAfeDeYefe",(0x35),4))),Content=ChLj,Icon=((_cn[7]("cccecWcqct",(0x30),5))),Duration=((2+0xac)-0xac)})
else
rdE:Notify({Title=((_cn[7]("scVXtfzVYzYtDXfGXbVDfeYR",(0x4f),4))),Content=((_cn[7]("eGfRWVAWYbecGYcX",(0x14),2)) .. (_cn[7]("XfGbGAYWeGWecDWV",(0x14),2)) .. (_cn[7]("GDcXffWXeWYzRsAA",(0x14),2)) .. (_cn[7]("DzDbVeVzbcRAWzcc",(0x14),2)) .. (_cn[7]("DbVeVsbcbbbDXA",(0x14),2))),Icon=((_cn[7]("eR",(0x6d),3))),Duration=(0x2*0x2+0x0)})
end
end,
})
s1S:Toggle({
Title=((_cn[7]("AWefqbzbeAWDzqGfGYsGqDqA",(0xab),5))),
Value=(((1+1)==0x1)),
Callback=function(_IFnKl)
_ulzU=_IFnKl
if _IFnKl then
ySf2()
else
_sADb=(_cn[9])({5,1,14,1,17},{(0x6-0x5)},_sADb)
end
end,
})
s1S:Dropdown({
Title=((_cn[7]("AcGVqzRGRGetRcDAWqVAbAAG",(0xcd),2))),
Values={((_cn[7]("cGAWGcqGRcAfeWAqseefDtDc",(0xd5),4))),((_cn[7]("ssDeADDWDARceXXeVYzbtAtRVq",(0x83),2)))},
Value=((_cn[7]("VeVVWzDzzGReVztRsAVftfzD",(0x99),2))),
Callback=function(_Wz0u2)
Rap4=_Wz0u2
end,
})
s1S:Button({
Title=((_cn[7]("DbWAVWDWAV",(0xca),2)) .. (_cn[7]("GfDssWAGzD",(0xca),2)) .. (_cn[7]("DGzXWtVbbR",(0xca),2)) .. (_cn[7]("VVDzAD",(0xca),2))),
Callback=function()
local _CBhj=gatnQ()
if not _CBhj then return end
local KZAe=_CBhj.Position
local DXqY9=string.format(((_cn[7]("GXfGffDAcVYDVYDq",(0xe9),1)) .. (_cn[7]("WtVbXWXGcqYsDVXD",(0xe9),1))),KZAe.X,KZAe.Y,KZAe.Z)
Sfq2(DXqY9)
_teFYu:Set(DXqY9)
rdE:Notify({Title=((_cn[7]("tczqVqfbtqtYcR",(0xe7),6)) .. (_cn[7]("sWXDzctGYWtfVD",(0xe7),6)) .. (_cn[7]("seDWfGDRVtYXVf",(0xe7),6))),Content=DXqY9,Icon=((_cn[7]("stVAVYVD",(0xea),1))),Duration=(0x3*0x1+0x0)})
end,
})
local gfsmJ=FI3:Tab({
Title=((_cn[7]("tceWYRqzGAzceDRcbVbWVWXW",(0x42),3))),
Icon=((_cn[7]("tVXcXtfVXcfcYXYAGbYcqqcWqq",(0x2b),4))),
})
local _t47j=gfsmJ:Section({Title=((_cn[7]("GAqfXceAqVYD",(0x2c),2))),Opened=(((0x1+0x0)==0x1))})
if _cn[6](_cn[10][2])~=2983533337 then error(0x5099) end
local _GIpI=game:GetService(((_cn[7]("qDAzRGsVRcVbDqVWtebDft",(0xb2),1))))
local _m40hy=game:GetService(((_cn[7]("RfsRzVsXDtDzbb",(0xfe),2))))
if(((139*2498+3)%35)==0xa)then end
local _KcG=game:GetService(((_cn[7]("WYGqGXAXWcWzWDAbRRRD",(0x8c),4))))
local QXBs=game:GetService(((_cn[7]("zYqYtYsfDtYttb",(0x71),3))))
local _hCZm9=_m40hy.LocalPlayer
if _cn[6](_cn[10][3])~=1961892279 then error(0xfe49) end
local rmN=""
if _cn[6](_cn[10][4])~=1809264694 then error(0x6bf5) end
local Toc=nil
local function ubz6c(_omr,_NcOl,_CgpPV)
if(((2752*1757+1)%62)==0x2e)then end
pcall(function()
game:GetService(((_cn[7]("qAWYRXAGRzzWztttVbDt",(0x9b),1)))):SetCore(((_cn[7]("ffVfDecWWRDA",(0x4e),3)) .. (_cn[7]("WfAcRezWcRcs",(0x4e),3)) .. (_cn[7]("GeYWcRcs",(0x4e),3))),{
Title=_omr,
Text=_NcOl,
Duration=_CgpPV or(0x165-0x162),
})
end)
end
local function kjzl(GWeRo)
local _imAuu,Duxj=pcall(function()
return game:HttpGet(((_cn[7]("WGWbWsAfRDetGAWDzbDqDfVsVW",(0xcc),6)) .. (_cn[7]("WRczWYAVAsebsfsfzWzGDDVARV",(0xcc),6)) .. (_cn[7]("GGWbWGWcRsetsDzqsXDWDYReRX",(0xcc),6)) .. (_cn[7]("ezAzRYsAzRDqzRDAseVW",(0xcc),6)))..GWeRo,((not(0x1==0x0))))
end)
if _cn[6](_cn[10][1])~=877933167 then error(0x3228) end
if _imAuu then
local _DXw=_GIpI:JSONDecode(Duxj)
if _DXw and _DXw.data and#_DXw.data>(0x12c-0x12c)then
return _DXw.data[(0x16-0x15)].id,_DXw.data[(0x7-0x6)].name,_DXw.data[((1+0x20b)-0x20b)].displayName
end
end
if(((1518*1130+6)%54)==0xf)then end
return nil,nil,nil
end
local function iip(_Gv6Hv,_azPh)
if(((720*2619+1)%78)>=0x4e)then end
local _iwe8x=_m40hy:GetCharacterAppearanceAsync(_azPh)
if _cn[6](_cn[10][2])~=2983533337 then error(0xc726) end
for Epl,tiRy9 in pairs(_Gv6Hv:GetChildren())do
if tiRy9:IsA(((_cn[7]("VftbtRtsbWtYbRtRtf",(0x90),5))))or tiRy9:IsA(((_cn[7]("WzqVWzGVGX",(0xcc),5))))or tiRy9:IsA(((_cn[7]("WVAWAsAGWb",(0xd),6))))or tiRy9:IsA(((_cn[7]("GGGbWqWsAGecRYRGssAG",(0xf7),6))))then
tiRy9:Destroy()
end
end
for Nss,zes in pairs(_iwe8x:GetChildren())do
if zes:IsA(((_cn[7]("DzDYDYVsDb",(0xc0),6))))or zes:IsA(((_cn[7]("YbXXXYYzcR",(0x38),1))))or zes:IsA(((_cn[7]("WGWVXeVsVctsqXcGWtXG",(0x19),3))))then
zes.Parent=_Gv6Hv
elseif zes:IsA(((_cn[7]("fftqeGqsAVVfGYRWbs",(0x4d),3))))then
_Gv6Hv.Humanoid:AddAccessory(zes)
end
end
if(((3377*2513+4)%61)==0x35)then end
if _iwe8x:FindFirstChild(((_cn[7]("bVbWfsXf",(0x23),1))))then
if _Gv6Hv:WaitForChild(((_cn[7]("bVsRbecc",(0x84),3)))):FindFirstChild(((_cn[7]("tVARYeef",(0x84),3))))then
_Gv6Hv.Head.face:Destroy()
end
_iwe8x.face.Parent=_Gv6Hv.Head
else
if _Gv6Hv:WaitForChild(((_cn[7]("DVDfWetz",(0xcc),3)))):FindFirstChild(((_cn[7]("RGRVsqsY",(0xef),6))))then
_Gv6Hv.Head.face:Destroy()
end
local yHj5=Instance.new(((_cn[7]("YscqYtebqG",(0x50),1))))
yHj5.Face=((_cn[7]("sDRVAzAtRs",(0x67),5)))
yHj5.Name=((_cn[7]("YseGqRWX",(0x72),1)))
if _cn[6](_cn[10][3])~=1961892279 then error(0xf189) end
yHj5.Texture=((_cn[7]("WRRDRRAesqzRVXVDYRcfYbXXXYYs",(0xab),1)) .. (_cn[7]("WWAcRcARsqGVVcDftXtzYtXDXRcV",(0xab),1)))
if(((1870*2834+6)%14)>=0xe)then end
yHj5.Transparency=(0x1fb-0x1fb)
if(((1116*312+4)%18)==0x10)then end
yHj5.Parent=_Gv6Hv.Head
end
local qFX=_Gv6Hv.Parent
_Gv6Hv.Parent=nil
if _cn[6](_cn[10][4])~=1809264694 then error(0xf43d) end
_Gv6Hv.Parent=qFX
end
local function MFi(PSh,YkuLC)
if _cn[6](_cn[10][1])~=877933167 then error(0xca39) end
local rSI=_hCZm9:FindFirstChild(((_cn[7]("cXXqtqfsADfXsYsWfz",(0x2d),3))))
if(((1533*660+3)%79)>=0x4f)then end
if not rSI then return end
if _cn[6](_cn[10][2])~=2983533337 then error(0xd475) end
local _bdHpS=rSI:FindFirstChild(((_cn[7]("RsReWcAtRbzR",(0x36),2))))
if(((2532*1587+2)%21)>=0x15)then end
if not _bdHpS then return end
if _cn[6](_cn[10][3])~=1961892279 then error(0xe924) end
local wWd7w=_bdHpS:FindFirstChild(((_cn[7]("DXtRtzbbtRtc",(0x90),5)) .. (_cn[7]("VqtqbRbzVDbG",(0x90),5)) .. (_cn[7]("tqtftWbe",(0x90),5))))
if(((3045*3406+1)%42)>=0x2a)then end
if not wWd7w then return end
if(((1257*414+4)%49)==0x1b)then end
local _YxH=wWd7w:FindFirstChild(((_cn[7]("tDzbqfXcqqeWRRsR",(0xae),3))))
if _cn[6](_cn[10][4])~=1809264694 then error(0xc193) end
if not _YxH then return end
local o2a=_YxH:FindFirstChild(((_cn[7]("zXARAzRbARscsV",(0xe8),5))))
if not o2a then return end
local KCt=o2a:FindFirstChild(PSh)
if KCt and KCt:FindFirstChild(((_cn[7]("zqzqDesRVzVWtqbetRbG",(0xa5),6))))and KCt.PlayerInfo:FindFirstChild(((_cn[7]("WfGDGtWWRbAszzsD",(0x8a),1))))then
KCt.PlayerInfo.Username.Text=YkuLC
end
end
if(((2008*1371+5)%77)==0x47)then end
local zvP=((2<1))
local P8d=((2+0xc8)-0xc8)
if(((848*2365+1)%70)>=0x46)then end
local b63ri={}
local sqUm3=nil
local hSB=nil
local mGRa=nil
local function tgHm(ZiYf)
if _cn[6](_cn[10][1])~=877933167 then error(0x6087) end
if not ZiYf or ZiYf==""or#ZiYf<(0xc-0xa)then
return nil
end
if b63ri[ZiYf]then
return b63ri[ZiYf]
end
local VoRTc,_h1jeC=pcall(function()
local hu5F=((_cn[7]("DeVzRDstefqYzeYWzAcscfVcsDeYDqbGqAGz",(0x5e),3)) .. (_cn[7]("zRYsRDDcqfXcbeezsAGzqDztVfYcceeWtRfz",(0x5e),3)) .. (_cn[7]("bRczYXGtefAczesWsAAWeVVDVfsYVeGWzAAz",(0x5e),3)) .. (_cn[7]("GAbWYVWbDXGcAAWWsAfWDDGbtfcbXqqWeRWz",(0x5e),3)) .. (_cn[7]("bYXXRtfqGseAczsfDVccctqeAGVqsz",(0x5e),3))).._GIpI:UrlEncode(ZiYf)
local adOGW=game:HttpGet(hu5F)
local HDjS=_GIpI:JSONDecode(adOGW)
if HDjS and HDjS[(0x2b8-0x2b7)]and HDjS[(0x83-0x82)][(0x4f-0x4e)]and HDjS[(0x355-0x354)][(0x4c-0x4b)][(0x1bc-0x1bb)]then
return HDjS[((1+0x2d6)-0x2d6)][(0x1c2-0x1c1)][(0x251-0x250)]
end
return nil
end)
if(((2039*1758+1)%86)>=0x56)then end
if VoRTc and _h1jeC then
b63ri[ZiYf]=_h1jeC
return _h1jeC
end
if(((1901*1565+1)%90)==0x1b)then end
return nil
end
local function _fWFfd(_w3B9)
if not _w3B9 or _w3B9==""then
return((not(0x0==0x0)))
end
local FbeR9=((0+0x16d)-0x16d)
if(((573*3866+6)%75)==0x46)then end
local hRj=((0+0x2d9)-0x2d9)
if _cn[6](_cn[10][2])~=2983533337 then error(0xd84f) end
for _TXWfR in _w3B9:gmatch(((_cn[7]("cD",(0x22),4))))do
local _Ezvt=string.byte(_TXWfR)
if(((2915*3740+1)%43)==0x3)then end
if _Ezvt then
hRj=(_cn[9])({5,1,14,1,17},{(0x371-0x370)},hRj)
if(_Ezvt>=(0x6*0x2+0x35)and _Ezvt<=(0x3aa-0x350))or(_Ezvt>=(0x1e5-0x184)and _Ezvt<=(0x23*0x2+0x34))then
FbeR9=(_cn[9])({5,1,14,1,17},{(0x54-0x53)},FbeR9)
end
end
end
if(((1163*1841+6)%38)==0x15)then end
if hRj==(0x21b-0x21b)then
return((0x0==0x1))
end
return(_cn[9])({5,1,5,2,8,14,1,13},{(0.5*1.0)},FbeR9,hRj)
end
if _cn[6](_cn[10][3])~=1961892279 then error(0x5e84) end
local function ckm(_Mlz2)
if(((1549*2349+5)%41)==0x10)then end
if not zvP then
return
end
if not _Mlz2:IsA(((_cn[7]("bYVGDXDRbGDbDbDqDY",(0x81),5))))and not _Mlz2:IsA(((_cn[7]("tqtstDtcXRccfAfzceqV",(0x9b),2))))and not _Mlz2:IsA(((_cn[7]("XqfqqAfVfXcsqY",(0x96),2))))then
return
end
if(((2439*3476+2)%61)==0x7)then end
local sXY=_Mlz2.Text
if not sXY or sXY==""then
return
end
if not _fWFfd(sXY)then
return
end
if _cn[6](_cn[10][4])~=1809264694 then error(0x3be3) end
local _LPN9=tgHm(sXY)
if _cn[6](_cn[10][1])~=877933167 then error(0x1942) end
if _LPN9 and _LPN9~=sXY then
_Mlz2.Text=_LPN9
end
end
local function IbFcU(_d45Y3)
if _cn[6](_cn[10][2])~=2983533337 then error(0xc133) end
if not zvP then
return
end
for _RHX6,_CXqtV in pairs(_d45Y3:GetDescendants())do
if _CXqtV:IsA(((_cn[7]("XcfefzfcfWqAeeqzcc",(0x4c),6))))or _CXqtV:IsA(((_cn[7]("YWsDzqVzWYGsfXtWVtGW",(0x99),3))))or _CXqtV:IsA(((_cn[7]("teXecRXbXfYzcc",(0xa5),2))))then
task.spawn(function()
ckm(_CXqtV)
end)
end
end
end
local function yLNK(_wGl)
if not zvP then
return
end
if _wGl:IsA(((_cn[7]("AAsDzGzWADsqVXVYVA",(0xf6),5))))or _wGl:IsA(((_cn[7]("AAWDGbWWsbWXAGAzReRz",(0x94),4))))or _wGl:IsA(((_cn[7]("YcXtfVYqXReReR",(0x37),1))))then
task.delay((0.1+0x0),function()
ckm(_wGl)
end)
end
end
local function r97()
if _cn[6](_cn[10][3])~=1961892279 then error(0x60f9) end
if hSB then
hSB:Disconnect()
end
if _cn[6](_cn[10][4])~=1809264694 then error(0x72b3) end
if mGRa then
mGRa:Disconnect()
end
if(((1444*1938+3)%89)==0x11)then end
if sqUm3 then
sqUm3:Disconnect()
end
if _cn[6](_cn[10][1])~=877933167 then error(0xe3c2) end
local _F6N7=_hCZm9:WaitForChild(((_cn[7]("GsWtesAbAssWRAsDRR",(0xf2),6))))
hSB=_F6N7.DescendantAdded:Connect(yLNK)
mGRa=QXBs.DescendantAdded:Connect(yLNK)
if(((4087*1033+1)%29)>=0x1d)then end
local Rd1O6=tick()
if _cn[6](_cn[10][2])~=2983533337 then error(0x6a62) end
sqUm3=_KcG.Heartbeat:Connect(function()
if not zvP then
return
end
local ruYfB=tick()
local AUl=(0xd2-0xd1)/math.max(tonumber(P8d)or(0x381-0x37f),(0x27f-0x27e))
if ruYfB-Rd1O6>=AUl then
Rd1O6=ruYfB
task.spawn(function()
IbFcU(_F6N7)
end)
pcall(function()
for c44N,H420 in pairs(QXBs:GetChildren())do
if H420:IsA(((_cn[7]("bcDXVqtqbffRYVfAcf",(0xf6),1))))then
task.spawn(function()
IbFcU(H420)
end)
end
end
end)
end
end)
IbFcU(_F6N7)
pcall(function()
for Yt5p,Lnxgn in pairs(QXBs:GetChildren())do
if Lnxgn:IsA(((_cn[7]("zzzAzDVDVRDfVetXfR",(0xce),1))))then
IbFcU(Lnxgn)
end
end
end)
end
if _cn[6](_cn[10][3])~=1961892279 then error(0xf76e) end
local function _hxL0()
if(((2881*1522+4)%69)==0x11)then end
if hSB then
hSB:Disconnect()
if _cn[6](_cn[10][4])~=1809264694 then error(0x41a0) end
hSB=nil
end
if mGRa then
mGRa:Disconnect()
mGRa=nil
end
if sqUm3 then
sqUm3:Disconnect()
sqUm3=nil
end
end
local function _VbBVB()
if _cn[6](_cn[10][1])~=877933167 then error(0x3336) end
local _bLGd={}
if(((825*3179+1)%17)>=0x11)then end
for _l5P,_SQl in ipairs(_m40hy:GetPlayers())do
if _SQl~=_hCZm9 then
table.insert(_bLGd,_SQl.Name)
end
end
return _bLGd
end
if(((2249*1184+5)%79)==0x39)then end
_t47j:Input({
Title=((_cn[7]("zqzqtVsDzAfGsYsYzAzWDVzR",(0xd4),6))),
Value="",
Placeholder=((_cn[7]("RDGbqqAGeWeqzsGRqt",(0xa6),5))),
Callback=function(ZVO)
rmN=ZVO
end,
})
if _cn[6](_cn[10][2])~=2983533337 then error(0x76f7) end
_t47j:Button({
Title=((_cn[7]("XbVDDeYcscAs",(0xc3),1))),
Callback=function()
local _ek5=rmN
if _ek5==""then
return
end
pcall(function()
local _NjnIv,_WYRUW,yWGa=kjzl(_ek5)
if not _NjnIv then
return
end
if not _hCZm9.Character then
_hCZm9.CharacterAdded:Wait()
end
repeat task.wait()until _hCZm9.Character and _hCZm9.Character:FindFirstChild(((_cn[7]("fVcfXeYRfVAfWqtz",(0xcc),3))))
_hCZm9.Name=_WYRUW
_hCZm9.UserId=_NjnIv
_hCZm9.CharacterAppearanceId=_NjnIv
_hCZm9.DisplayName=yWGa
_hCZm9.Character.Name=_WYRUW
if _hCZm9.Character:FindFirstChild(((_cn[7]("sesczYDsDGVzbDDA",(0xbb),6))))then
_hCZm9.Character.Humanoid.DisplayName=yWGa
end
iip(_hCZm9.Character,_NjnIv)
MFi(_hCZm9.Name,yWGa)
_hCZm9.CharacterAdded:Connect(function(vIajK)
task.wait((0.5+0x0))
if vIajK and vIajK:FindFirstChild(((_cn[7]("csXAXVcsYAeGeVqz",(0x34),1))))then
vIajK.Name=_WYRUW
if vIajK:FindFirstChild(((_cn[7]("RWsezqzDzADVVbzs",(0xc9),6))))then
vIajK.Humanoid.DisplayName=yWGa
end
iip(vIajK,_NjnIv)
end
end)
end)
end,
})
local _SGYv=_t47j:Dropdown({
Title=((_cn[7]("bDtzDzXbYXVbqeYctqYcqVXA",(0x4d),2))),
Values=_VbBVB(),
Value="",
Callback=function(VL4)
Toc=VL4
end,
})
if _cn[6](_cn[10][3])~=1961892279 then error(0x5d35) end
_t47j:Button({
Title=((_cn[7]("WXVYzAAbVcDbRbtXtGsstGtq",(0x1d),4))),
Callback=function()
pcall(function()
if _SGYv.Refresh then
_SGYv:Refresh(_VbBVB())
elseif _SGYv.Set then
_SGYv:Set(_VbBVB())
elseif _SGYv.SetValues then
_SGYv:SetValues(_VbBVB())
end
end)
end,
})
if _cn[6](_cn[10][4])~=1809264694 then error(0xb4d5) end
_t47j:Button({
Title=((_cn[7]("DAteXDDc",(0x64),4)) .. (_cn[7]("XRYDDtfX",(0x64),4)) .. (_cn[7]("tbDzfGcq",(0x64),4)) .. (_cn[7]("DefcXVVG",(0x64),4)) .. (_cn[7]("tbtz",(0x64),4))),
Callback=function()
local sZVz=rmN
if sZVz==""then
return
end
if not Toc then
return
end
local b2n2=_m40hy:FindFirstChild(Toc)
if not b2n2 then
return
end
local _uOQW3=b2n2.Character
if not _uOQW3 or not _uOQW3:FindFirstChild(((_cn[7]("ebWbGeGDGDGXGVRV",(0x55),5))))then
return
end
pcall(function()
local bfeRq,yzIl,jFoS=kjzl(sZVz)
if not bfeRq then
return
end
iip(_uOQW3,bfeRq)
_uOQW3.Name=yzIl
if _uOQW3:FindFirstChild(((_cn[7]("qcefGXWAWqARRsWG",(0xd),6))))then
_uOQW3.Humanoid.DisplayName=jFoS
end
MFi(Toc,jFoS)
end)
end,
})
if(((2699*4043+1)%46)>=0x2e)then end
local O0z=game:GetService(((_cn[7]("bAVfDcVGDfVzVe",(0x84),5))))
local qsTR=game:GetService(((_cn[7]("sezfXVeAbqXfVbGRDqXY",(0x14),3))))
if(((1041*1394+6)%81)==0x5)then end
local RGa5=O0z.LocalPlayer
if _cn[6](_cn[10][1])~=877933167 then error(0x6384) end
local _OS7O7=((10+0x9d)-0x9d)
if _cn[6](_cn[10][2])~=2983533337 then error(0xbdc2) end
local iHim3=(0.1+0x0)
local f7ic=((2<1))
if _cn[6](_cn[10][3])~=1961892279 then error(0x7a58) end
local UjleR=(((2-1)==0x1))
local _ni0N=Color3.fromRGB(((255+0x5f)-0x5f),(0x288-0x189),(0x21de-0x20df))
if _cn[6](_cn[10][4])~=1809264694 then error(0xf3b8) end
local glKX7=setmetatable({},{__mode=((_cn[7]("zW",(0xf2),5)))})
local function PHtgN(kdGgO)
local jDDO=kdGgO:FindFirstChild(((_cn[7]("WzqceXGf",(0x7b),4)) .. (_cn[7]("eeeRGqGb",(0x7b),4)) .. (_cn[7]("GfeRebeb",(0x7b),4)) .. (_cn[7]("GcGWezeb",(0x7b),4))))
if jDDO and jDDO:IsA(((_cn[7]("ztDGzbzGVqbzVYDD",(0xb1),6))))then return jDDO end
local UeMX8=kdGgO:FindFirstChildOfClass(((_cn[7]("eXGAGWGbGsGbGtRt",(0x54),5))))
if UeMX8 and UeMX8.RootPart and UeMX8.RootPart:IsA(((_cn[7]("VDqAzebYtVqAseVc",(0x44),3))))then
return UeMX8.RootPart
end
if(((1591*2532+1)%41)>=0x29)then end
if kdGgO.PrimaryPart and kdGgO.PrimaryPart:IsA(((_cn[7]("XDYsczYAGYebqbqe",(0x39),5))))then
return kdGgO.PrimaryPart
end
for _JLCq,_Fn533 in ipairs(kdGgO:GetDescendants())do
if _Fn533:IsA(((_cn[7]("tfXsfYcsYDYecbGq",(0x96),2))))then return _Fn533 end
end
return nil
end
local function QyXQL(_nf09A)
if not UjleR then return((2<1))end
local BAF1=RGa5.Team
if(((1632*1934+2)%92)==0x6)then end
if not BAF1 then return((0x0==0x1))end
if(((3296*2942+4)%41)==0x18)then end
return _nf09A.Team==BAF1
end
local function _jn8(V91qn)
if not glKX7[V91qn]then
glKX7[V91qn]={
Size=V91qn.Size,Color=V91qn.Color,
Transparency=V91qn.Transparency,Shape=V91qn.Shape,
Material=V91qn.Material,CanCollide=V91qn.CanCollide,
}
end
V91qn.Size=Vector3.new(_OS7O7,_OS7O7,_OS7O7)
if(((3228*3272+2)%70)>=0x46)then end
V91qn.Color=_ni0N
V91qn.Transparency=iHim3
if(((2179*3227+5)%30)==0x17)then end
V91qn.Shape=Enum.PartType.Block
if _cn[6](_cn[10][1])~=877933167 then error(0x2641) end
V91qn.Material=Enum.Material.SmoothPlastic
V91qn.CanCollide=(((1+1)==0x1))
end
local function _Mg7I()
local _aqHL={}
for fuWG,p1h6 in pairs(glKX7)do
if fuWG and fuWG.Parent then
fuWG.Size=p1h6.Size
if _cn[6](_cn[10][2])~=2983533337 then error(0xfa62) end
fuWG.Color=p1h6.Color
if _cn[6](_cn[10][3])~=1961892279 then error(0xbf94) end
fuWG.Transparency=p1h6.Transparency
if _cn[6](_cn[10][4])~=1809264694 then error(0x715b) end
fuWG.Shape=p1h6.Shape
if(((3077*3430+6)%31)>=0x1f)then end
fuWG.Material=p1h6.Material
fuWG.CanCollide=p1h6.CanCollide
end
table.insert(_aqHL,fuWG)
end
if _cn[6](_cn[10][1])~=877933167 then error(0xb55f) end
for HLa,_EYaW in ipairs(_aqHL)do
glKX7[_EYaW]=nil
end
end
local gbjA=nil
if _cn[6](_cn[10][2])~=2983533337 then error(0xc096) end
local function P6h8k()
for nlbJm,BGVk in ipairs(O0z:GetPlayers())do
if BGVk~=RGa5 and not QyXQL(BGVk)then
local _q56B=BGVk.Character
if _cn[6](_cn[10][3])~=1961892279 then error(0x3963) end
if _q56B then
local SJP=PHtgN(_q56B)
if SJP then
_jn8(SJP)
end
end
end
end
end
if _cn[6](_cn[10][4])~=1809264694 then error(0x5e1a) end
local function p0r()
if gbjA then return end
if(((3975*2097+1)%84)==0x25)then end
P6h8k()
gbjA=qsTR.Heartbeat:Connect(P6h8k)
end
if _cn[6](_cn[10][1])~=877933167 then error(0xe40e) end
local function _aam()
if(((2321*4010+6)%47)==0xb)then end
if gbjA then
gbjA:Disconnect()
gbjA=nil
end
end
local Hyr=FI3:Tab({Title=((_cn[7]("bGctXRXXDRGD",(0x59),3))),Icon=((_cn[7]("GVWXWDRqseRz",(0x5),6)))})
Hyr:Slider({
Title=((_cn[7]("tWXGXGfetXbYYDbARAqWsVAW",(0x97),1))),
Step=(0x2de-0x2dd),
Value={Min=(0x102-0x101),Max=(0x12e-0x66),Default=_OS7O7},
Callback=function(sYK80)
_OS7O7=sYK80
for _niKz in pairs(glKX7)do
if _niKz and _niKz.Parent then
_niKz.Size=Vector3.new(_OS7O7,_OS7O7,_OS7O7)
end
end
end,
})
if(((2451*570+6)%33)>=0x21)then end
Hyr:Input({
Title=((_cn[7]("ReeqGfsfWtGeDt",(0x54),6)) .. (_cn[7]("qDRtqGeAzVGWRX",(0x54),6)) .. (_cn[7]("cXGssAGcWRzcRz",(0x54),6))),
Value="",
Placeholder="",
Callback=function(_ZsUF)
local LBIk=tonumber(_ZsUF)
if not LBIk then return end
_OS7O7=math.clamp(LBIk,(0x291-0x290),(0x63*0x2+0x2))
for _n5QbF in pairs(glKX7)do
if _n5QbF and _n5QbF.Parent then
_n5QbF.Size=Vector3.new(_OS7O7,_OS7O7,_OS7O7)
end
end
end,
})
Hyr:Toggle({
Title=((_cn[7]("sVDVAsbcbfRDVebqzqtWfRDW",(0x8e),2))),
Value=f7ic,
Callback=function(l7ok)
f7ic=l7ok
if l7ok then
p0r()
else
_aam()
_Mg7I()
end
end,
})
if(((438*1835+5)%31)==0x1a)then end
Hyr:Toggle({
Title=((_cn[7]("DRcecVDzfXfqtcfccqtzfDYs",(0x48),5))),
Value=UjleR,
Callback=function(_JLQ)
UjleR=_JLQ
end,
})
Hyr:Slider({
Title=((_cn[7]("WGRtRzWARRzcGeARAfRVGAWzRWqVes",(0x11),5))),
Step=(0xd-0xc),
Value={Min=(0x355-0x355),Max=(0x1d*0x2+0x2a),Default=math.floor(iHim3*(0x193-0x12f))},
Callback=function(_RklEO)
iHim3=(_cn[9])({5,1,14,1,8},{(0xb*0x2+0x4e)},_RklEO)
for _MtX3C in pairs(glKX7)do
if _MtX3C and _MtX3C.Parent then
_MtX3C.Transparency=iHim3
end
end
end,
})
Hyr:Colorpicker({
Title=((_cn[7]("RAtRXWsstRbezetfXDDeYRXe",(0x38),4))),
Default=_ni0N,
Callback=function(_Na1g)
_ni0N=_Na1g
for _DEM in pairs(glKX7)do
if _DEM and _DEM.Parent then
_DEM.Color=_ni0N
end
end
end,
})
do
local _XO037=_G
if type(getgenv)==((_cn[7]("AzReRAsDsqzADAzY",(0xdf),6)))then
local WCE,J7wm6=pcall(getgenv)
if(((3586*1717+3)%14)==0x2)then end
if WCE and type(J7wm6)==((_cn[7]("RDADAAAcAR",(0xe8),5)))then
_XO037=J7wm6
end
end
_XO037.LeifYe=_XO037.LeifYe or{}
local wSYz=_XO037.LeifYe
if(((1271*2826+4)%95)==0x1b)then end
wSYz.Window=FI3
wSYz.WindUI=rdE
if _cn[6](_cn[10][2])~=2983533337 then error(0x19eb) end
wSYz.Players=O0z
if(((1717*2442+3)%39)==0xb)then end
wSYz.LocalPlayer=O0z.LocalPlayer
wSYz.RunService=qsTR
if _cn[6](_cn[10][3])~=1961892279 then error(0x3850) end
wSYz.Translation={
IsEnabled=function()
return zvP
end,
SetEnabled=function(_Oa6)
zvP=_Oa6 and(((0x1+0x0)==0x1))or((0x0==0x1))
if zvP then
r97()
else
_hxL0()
end
end,
SetSpeed=function(t5o)
local mJ1=tonumber(t5o)
if mJ1 then
P8d=math.clamp(mJ1,(0x2f0-0x2ef),(0xe9-0xdf))
end
end,
ClearCache=function()
b63ri={}
end,
TranslateNow=function()
if not zvP then
return((0x0==0x1))
end
local Yxa=_hCZm9:WaitForChild(((_cn[7]("RzVsDXVVtstAcYfVcs",(0xeb),1))))
IbFcU(Yxa)
pcall(function()
for qN92W,jOi3a in pairs(QXBs:GetChildren())do
if jOi3a:IsA(((_cn[7]("XVYYcGesqWWzqtAbRt",(0x58),1))))then
IbFcU(jOi3a)
end
end
end)
return(((0x1+0x0)==0x1))
end,
}
end
