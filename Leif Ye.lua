--[[ This file is protected by ylw ]]
local xM={}
xM[1],xM[2],xM[3]=string.byte,string.char,table.concat
xM[4]=(function()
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
xM[6]=function(s)
local h=0
for i=1,#s do h=(h*131+xM[1](s,i))%0x100000000 end
return h%0x100000000
end
xM[5]={}
do local t="RDztfcAqVXYseGbW" for i=1,#t do xM[5][xM[1](t,i)]=i-1 end end
xM[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=xM[2](xM[4](xM[5][xM[1](s,i*2-1)]*16+xM[5][xM[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=xM[2]((xM[5][xM[1](s,i*2-1)]*16+xM[5][xM[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=xM[4](xM[5][xM[1](s,i*2-1)]*16+xM[5][xM[1](s,i*2)],(k*j)%256) o[j]=xM[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=xM[2]((xM[5][xM[1](s,i*2-1)]*16+xM[5][xM[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=xM[2](xM[4](xM[5][xM[1](s,i*2-1)]*16+xM[5][xM[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=xM[5][xM[1](s,i*2-1)]*16+xM[5][xM[1](s,i*2)] o[j]=xM[2]((255-((e-(k+j*9)%256))%256)) end
end
return xM[3](o)
end
xM[9]=function(_Ya,Vo,...)
local _Pt={}
local _EL=0
local PV={...}
local cBm=1
while cBm<=#_Ya do
local _XI=_Ya[cBm]
if _XI==1 then cBm=cBm+1 _EL=_EL+1 _Pt[_EL]=Vo[_Ya[cBm]]
elseif _XI==9 then cBm=cBm+1 _EL=_EL+1 _Pt[_EL]=PV[_Ya[cBm]]
elseif _XI==7 then _EL=_EL-1 _Pt[_EL]=_Pt[_EL]+_Pt[_EL+1]
elseif _XI==3 then _EL=_EL-1 _Pt[_EL]=_Pt[_EL]-_Pt[_EL+1]
elseif _XI==19 then _EL=_EL-1 _Pt[_EL]=_Pt[_EL]*_Pt[_EL+1]
elseif _XI==6 then _EL=_EL-1 _Pt[_EL]=_Pt[_EL]/_Pt[_EL+1]
elseif _XI==14 then _EL=_EL-1 _Pt[_EL]=_Pt[_EL]%_Pt[_EL+1]
elseif _XI==5 then _EL=_EL-1 _Pt[_EL]=_Pt[_EL]//_Pt[_EL+1]
elseif _XI==17 then _EL=_EL-1 _Pt[_EL]=_Pt[_EL]^_Pt[_EL+1]
elseif _XI==11 then _EL=_EL-1 _Pt[_EL]=_Pt[_EL].._Pt[_EL+1]
elseif _XI==2 then _EL=_EL-1 _Pt[_EL]=_Pt[_EL]==_Pt[_EL+1]
elseif _XI==15 then _EL=_EL-1 _Pt[_EL]=_Pt[_EL]~=_Pt[_EL+1]
elseif _XI==16 then _EL=_EL-1 _Pt[_EL]=_Pt[_EL]<_Pt[_EL+1]
elseif _XI==8 then _EL=_EL-1 _Pt[_EL]=_Pt[_EL]<=_Pt[_EL+1]
elseif _XI==12 then _EL=_EL-1 _Pt[_EL]=_Pt[_EL]>_Pt[_EL+1]
elseif _XI==13 then _EL=_EL-1 _Pt[_EL]=_Pt[_EL]>=_Pt[_EL+1]
elseif _XI==18 then _Pt[_EL]=-_Pt[_EL]
elseif _XI==10 then _Pt[_EL]=not _Pt[_EL]
elseif _XI==4 then _Pt[_EL]=#_Pt[_EL]
end
cBm=cBm+1
end
return _Pt[_EL]
end
do
local ok3,b=pcall(function() return xM[1]("A",1)==65 and xM[2](66)=="B" and xM[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xd08a) end
end
xM[10]={"bc7a7a98ba1ba","9b5844d4342f160c11d51","9b6f1bbd6640d14e06b7e52e5","5052b17599360ebfb"}
if xM[6](xM[10][1])~=684620509 or xM[6](xM[10][2])~=3873487027 or xM[6](xM[10][3])~=25149845 or xM[6](xM[10][4])~=3305151113 then error(0x2ae4) end
xM[11]=loadstring or load
local f9uJx,Fs3,IIN5K
do
local Ta7,uXSo,_XyCQJ,QQR,ltm6z,_lvhw,_KT78,d1Ae,_pj6fQ,Roan,o2k,lNs,_Hhlr,jTO,LpU,Lnkc,_jhU,_BWKs,vOKpn,_VdG,_h98,_HZxc8,_Fwkve,_FdkS,h8E3u,_jUJ,Pwm,uFCe,Ifp,_qyF,_e4f,XOHq,Pqf3,_gabzB,bwR67,hnJX,Dgsp8,BQQ3O,vNV0,_PIK,N5b,efSS,d9fa,zyH,_PBgDK,_qP89,_wsQA,_VOm,_gcB,_yYj,p9xTC,gXBP,wdA,QB1,Yueqr,bFpyi,IrMX,_YpjM2,cSI,yP55Y,OZ6,OOWQ,ohbFg,_DwBH,Siy3,lUWK,O6pB,_vZPv,Pr5NF,zfp,Gw5,_b6gTX,bQEu,rKsrP,_hD2w1,d2v,_vzr,_MtAdN,NNr0r,_rYS,_Ii7,_CaOv4,wX5,Qvqe,H4BV9,_TifAY,rW2xg,a0p8v,pAJ,Dgu,_Z1d,ucE7W,VNt,Ecm5,_ivI,YZb,_CUT,uyI,OKP,ROq,SAkjD,ebKNo,mfQ,_cX7Io,WzrLR,KWPid,WkO9D
f9uJx=(xM[11])(game:HttpGet(((xM[7]("zczezqDbDeGbebeXRqWDRzsfbVbc",(0x3e),4)) .. (xM[7]("tDzRzVDRDbDqRfReWVWWWXWYbAbY",(0x3e),4)) .. (xM[7]("tDbADADGDAGtWVWWRbWeRzsqszYG",(0x3e),4)) .. (xM[7]("bebcbzzRRbRYDzeXWGWcbebYWfYs",(0x3e),4)) .. (xM[7]("zYDXDeDeGVDDRRRtRtsbWWWbWc",(0x3e),4)))))()
if(((1156*4025+3)%56)>=0x38)then end

Fs3=f9uJx:CreateWindow({
Title=((xM[7]("zWRtRRRYfWzsDR",(0xb0),5))),
Icon=((xM[7]("zezWtYDR",(0xab),5))),
Author=((xM[7]("fqcDRscqcGft",(0x11),5))),
Folder=((xM[7]("bDGcGYGRXXbcGY",(0x55),5))),
Background=((xM[7]("tAtGtVzWzGbWGWGYRGRYDRWWRqbWsAbAbGbAYteVeWGbeeGzVqVzqGqAYe",(0x2d),4)) .. (xM[7]("tqzYttbbzeDAzqGYDVRARzRYeDWcbGbfbzbeYtGeesebebVYsWsbYGYbYq",(0x2d),4)) .. (xM[7]("zGzGtttAzVzDDWReRYRReGebesetsVsVsqsDYVYfXGXqXXVXeAsWst",(0x2d),4))),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset(((580+0xf7)-0xf7),(0x13*0x2+0x1a6)),
Transparency=(0.0*1.0),
Theme=((xM[7]("YYszDVet",(0x87),3))),
SideBarWidth=(0x7*0x2+0xba),
ScrollBarEnabled=(((0x1+0x0)==0x1)),
})
if xM[6](xM[10][1])~=684620509 then error(0x22a9) end

Ta7=Fs3.UIElements.Main
if(((3951*2331+4)%85)==0x17)then end
if Ta7 then
local Dmg=Instance.new(((xM[7]("eYbsWAGeGXeDGYGD",(0x4e),5))))
Dmg.Name=((xM[7]("qAbAqAXqYqzcDAzqAAWf",(0xd0),3)))
Dmg.Thickness=(1.5*1.0)
Dmg.Color=Color3.fromRGB((0xa*0x2+0x28),(0xb*0x2+0x80),((255+0x19f)-0x19f))
Dmg.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if xM[6](xM[10][2])~=3873487027 then error(0x5cc0) end
local _Ry1jw=Instance.new(((xM[7]("tfztDefzzezYzYzDzczA",(0x1c),4))))
_Ry1jw.Name=((xM[7]("qGzRzeRttfWzbeWbebGDYWsY",(0x32),1)))
if(((491*1066+6)%77)==0x18)then end
_Ry1jw.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2d0-0x2d0),Color3.fromRGB((0x293-0x1cb),(0x34*0x2+0x83),((255+0x16)-0x16))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x145-0xcd),(0xe*0x2+0xa2),(0x62*0x2+0x3b))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x6*0x2+0x1c),(0xd34-0xcb2),((255+0x30c)-0x30c))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x168-0x154),(0x21*0x2+0x4),(0x11*0xb+0xd))),
ColorSequenceKeypoint.new((0x2e9-0x2e8),Color3.fromRGB((0x4*0x2+0x0),(0x5*0x2+0xa),(0x11*0x2+0x1a)))
})
_Ry1jw.Enabled=((0x0==0x0))
_Ry1jw.Offset=Vector2.new((0xa4-0xa4),(0x1f8-0x1f8))
Dmg.Parent=Ta7
_Ry1jw.Parent=Dmg
task.spawn(function()
local _WM0yY=(0x460-0x438)
while Ta7 and Ta7.Parent do
task.wait((0.01+0x0))
_Ry1jw.Rotation=(_Ry1jw.Rotation+_WM0yY*(0.1*1.0))%(0x3138-0x2fd0)
end
end)
end
Fs3:EditOpenButton({
Title=((xM[7]("VfVqsqAVcecqAq",(0xab),6))),
Icon="",
CornerRadius=UDim.new((0x0-0x0),(0x6*0x2+0x4)),
StrokeThickness=(0x2b8-0x2b6),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0xac-0xac),Color3.fromRGB((0x1db0-0x1ce8),(0x1c75-0x1b8a),(0x15*0xc+0x3))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x28*0x2+0xa),(0x2a8-0x1fe),(0x26d9-0x25da))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x8*0x2+0xe),(0x17*0x4+0x12),(0x20df-0x1fe0))),
ColorSequenceKeypoint.new((0x224-0x223),Color3.fromRGB((0x27-0x1d),(0x2ee-0x2d0),(0x820-0x7d0)))
}),
Draggable=((not(0x1==0x0))),
})
Fs3:Tag({
Title=((xM[7]("DbXcRRfY",(0x24),3)) .. (xM[7]("GYtzAzzW",(0x24),3)) .. (xM[7]("WsVADAcb",(0x24),3)) .. (xM[7]("bbbqetfY",(0x24),3)) .. (xM[7]("Gzee",(0x24),3))),
Color=Color3.fromHex(((xM[7]("fzVbXRWVzAzYDc",(0x27),3))))
})
Fs3:Tag({
Title=((xM[7]("qqDcRXDYRtRRDGRb",(0xf),5))),
Color=Color3.fromHex(((xM[7]("qtAttfzfcfffzz",(0x10),3))))
})
Fs3:Tag({
Title=((xM[7]("DbWDezRWYbYGRDYGeqWcXbsAtqDV",(0xc2),4)))..os.date(((xM[7]("WezsWYbGtRbsGbDV",(0x24),4)))),
Color=Color3.fromHex(((xM[7]("ffcffbccczfGfc",(0xda),4))))
})
if xM[6](xM[10][3])~=25149845 then error(0xd910) end

uXSo=Fs3:Tab({
Title=((xM[7]("eDYWWcYVeGGVXRRqztqXtVte",(0x1a),1))),
Icon=((xM[7]("bfGGeWec",(0x5c),2))),
})
_XyCQJ=uXSo:Section({Title=((xM[7]("ttfqfAtb",(0x14),4)) .. (xM[7]("RqtsfzWV",(0x14),4)) .. (xM[7]("tGDtRsRV",(0x14),4)) .. (xM[7]("DcDzRsDR",(0x14),4))),Opened=((0x0==0x0))})
if(((2560*3088+1)%82)==0x1c)then end

_XyCQJ:Paragraph({
Title=((xM[7]("tzGeqDteWbAfDYAz",(0xa6),3)) .. (xM[7]("stAVbqGeXsDRcWet",(0xa6),3))),
Desc=((xM[7]("sGDAsebRGWDYeqRVGRtYAVsfWYXYAAqGccfYzzfqRbqbztRsGcGDWWztGGRDRstfAstADssceGzbztbYtceWeqsVVfAzqWtzXXszWRGeRz",(0xb7),3)) .. (xM[7]("eRqYbRseADeAeWzAGXYWAAVVfctRsWYRtYezYefARXtcXseqsXzRtXftAGXGbXqDWGeAGeYRGGVVbqVVVzeYGAebDDtReYsfcsYfsstfbG",(0xb7),3))),
Image=((xM[7]("qcqcAsAD",(0xf4),2))),
ImageSize=(0x1e3-0x1bb),
})
QQR=uXSo:Section({Title=((xM[7]("sVWAbtYtbzGbGtst",(0x60),2)) .. (xM[7]("eWsWsYsDYeYtXWsG",(0x60),2))),Opened=((not(0x0==0x0)))})
if(((2771*1574+6)%39)==0x4)then end

QQR:Paragraph({
Title=((xM[7]("fcfDtADA",(0xc3),2)) .. (xM[7]("WWtGzYbY",(0xc3),2)) .. (xM[7]("RWRARzzR",(0xc3),2)) .. (xM[7]("DARARDWV",(0xc3),2))),
Desc=((xM[7]("eqXzsWfAGVGctqebGDzAebbYDVYWsqRVeqeAtzAVttARbcVqXGGfXVXsRWezcV",(0x8f),4)) .. (xM[7]("zcfebXDVteRWbbtzefeRDWbeGcDRYsGVteqztGAYbGsRVbbDstYeebYDqVeRAz",(0x8f),4)) .. (xM[7]("RzVqsGVVsctqRVbYzXGRWqDbsReYRWYDYbtqAGtVAcbYXzYbGeqtqseeVsVYsW",(0x8f),4)) .. (xM[7]("bebXfsbzbctXGqeXzYGsetDeesGXRsYYYXWGYbXYbGVGXWGbVGXqGzAXqYeDqz",(0x8f),4)) .. (xM[7]("DVVqsGVVsctsGYeezXGYbbAfDVszGRRAeYsDWAeAXDbsVYqeGXVYXb",(0x8f),4))),
Image=((xM[7]("zYXsYVqX",(0x1f),3))),
ImageSize=(0x2*0x2+0x24),
})
ltm6z=uXSo:Section({Title=((xM[7]("RsDWDbDAesWW",(0x3c),4)) .. (xM[7]("zfGYRsbDGXGA",(0x3c),4)) .. (xM[7]("bGbYbtbA",(0x3c),4))),Opened=((not(0x0==0x0)))})
ltm6z:Paragraph({
Title=((xM[7]("zAYAqAGf",(0x10),3)) .. (xM[7]("fzAAscDz",(0x10),3)) .. (xM[7]("ftGzttqc",(0x10),3)) .. (xM[7]("ztGzztWz",(0x10),3))),
Desc=((xM[7]("fzbGzVtAGzzDRXsAtAcWzA",(0x79),6)) .. (xM[7]("fAfzGqDzRXeRWXWqYcGX",(0x79),6))),
Image=((xM[7]("WqWqbGbt",(0x76),2))),
ImageSize=(0x39e-0x376),
})
_lvhw=uXSo:Section({Title=((xM[7]("ADcccYcRDXAc",(0x95),5)) .. (xM[7]("fVDRAcRqDqRe",(0x95),5)) .. (xM[7]("RtRRDGRt",(0x95),5))),Opened=(((1+1)==0x1))})
_lvhw:Paragraph({
Title=((xM[7]("bfGRYsYX",(0x9b),1)) .. (xM[7]("VVbeYqbW",(0x9b),1)) .. (xM[7]("WbVfbeWW",(0x9b),1)) .. (xM[7]("VAVcbeWY",(0x9b),1))),
Desc=((xM[7]("bXDtDtfecYRsVqfczRsbeeAfYAfqbeesAbVqYtbXRGVXcRXzGRAsGsYfezqeqfcA",(0xe3),3)) .. (xM[7]("bVzfWfzefeVWXfsttAebzXGDAXAsftDDzYXctfqWYWXWfcGtAAtGGXzDDfARYVDX",(0xe3),3))),
Image=((xM[7]("GqGcGteq",(0x8a),4))),
ImageSize=(0x390-0x368),
})
_KT78=uXSo:Section({Title=((xM[7]("bDGWYbsz",(0xa0),1)) .. (xM[7]("VGbtYzWf",(0xa0),1)) .. (xM[7]("WsVsbXbf",(0xa0),1)) .. (xM[7]("VtVYbXbR",(0xa0),1))),Opened=(((1+1)==0x1))})
if(((1263*185+5)%83)==0x32)then end

_KT78:Paragraph({
Title=((xM[7]("WRYzYcGcVAqYqcVc",(0xc9),6)) .. (xM[7]("GeGXebeqsescYXqs",(0xc9),6))),
Desc=((xM[7]("XAbcYDVsGRVcAqssceAfYqfqcqXDctcGqsbGsfGGXsWcDefbbsRztYGRWzzDGAssReqGffAGzsXeXWGWXGqWeYVzAesDVzqsXWcRttVqWVsWbV",(0x86),2)) .. (xM[7]("VcVcGqYAqVefqbcXYGDbbcRbeeAzzDqWzWDtAqWeWfcARADsteGVbYzXeeGzDtVffsqftzYtYAbAYfVAGDXbXqssAefWYtcWffXRteDsqGDq",(0x86),2))),
Image=((xM[7]("eAefezsA",(0x9b),4))),
ImageSize=((40+0x358)-0x358),
})
if(((932*1256+1)%16)==0xc)then end

d1Ae=uXSo:Section({Title=((xM[7]("DGtDtbteqGtXRAfA",(0x27),5)) .. (xM[7]("RqAcqXAYqtcRfGcc",(0x27),5))),Opened=((0x0==0x1))})
d1Ae:Paragraph({
Title=((xM[7]("XAeAqqAsAAqA",(0xba),6)) .. (xM[7]("sWsVYeqbYscG",(0xba),6)) .. (xM[7]("YYYAXsXf",(0xba),6))),
Desc=((xM[7]("qDWtDebtDcXAXqtcqXfeDsVGqVtefzbGReRteWRbDssqtAcWzA",(0x79),6)) .. (xM[7]("GVGRcbXbqXfVeAbWsAbVfztqRccfzbbGAeXcceVbWDRDYbRqWc",(0x79),6))),
Image=((xM[7]("fbcfXYbR",(0x86),3))),
ImageSize=(0x3e8-0x3c0),
})
if xM[6](xM[10][4])~=3305151113 then error(0xed42) end

_pj6fQ=uXSo:Section({Title=((xM[7]("AXGRebbVRzbb",(0x2a),3)) .. (xM[7]("WWtRssDscAqe",(0x2a),3)) .. (xM[7]("VsXecqeV",(0x2a),3))),Opened=((2<1))})
_pj6fQ:Paragraph({
Title=((xM[7]("fDqcqYqRtXfc",(0x5),5)) .. (xM[7]("AVtRfczqtqze",(0x5),5)) .. (xM[7]("ztzRtGzf",(0x5),5))),
Desc=((xM[7]("YYGWYYDGqtYXbAYVsWbtszVbWessVcWAXeVzRqqDRAAGGAseXXGfVzWWYRGDbtAbRYqWRYseeDbGVAbeeVVXWAGYXYecbqfWYWYfAWteRVqXtVRbqRDeRRfYDztXftzbtfVAXXXYVczfqsAezbcefetcAbcqtbcscXGqeXeYGfeXDAczAceVGDzzcDqYAYAYqftfAfAbAWfcfGfDcGffDYDeDcGGVfstYXefezYbWDWRsAWtGbAYqDfzVRGfGDVsGzGYXteAGGAczARDsbYzYWqfRsDXqzDbtbfRDsRYfVDctfVbXqXecXqAqbzGftqbbAtDqtqtbfebetRWAXfeRqqYfeDGcffcbfYYXYtstGtbttWtXbYcWYYcXGeeXtsVGAYDssGzsYbYYfGzWVYVWqeXsteAeeAWcRfYfqVebXbWXcbXbYXsbcRAARtAzcAXtGRcYAYVstVRfAztDzfYRDzfcRzfRsVWWzbYbqzGAYcGtcqzcftfccctRRqtfAGWecGYGqDzqYYYbfVzsWbsVbYeWRsAYVzWDfRYRqeeXbYcGAXVYfGYXqbtYtetGfYseVWeAAAeqtfRVAGDGGVYbDWbXRGeGeXVRXDesAsGYtsRqcDGzYqXDVDXftRRRYfVtYzsczztDcWDWsbVbXzXAYAftecGqDtqADAqRRqbqzeDeYGVGXDscWsAbRXcVfbAXDXDWWscXeecsVVfDsDeRDDzGDVzXYGsGRWXYbeYGzsXGtefAsAGqDfzVtWYWbVsbtGVXtetWAAczqDYsssbYDszqzzctDqXzsRsXcXXVtXRetGXceDVDV",(0x77),5)) .. (xM[7]("VDXsecebGtzRbcYXVAbVsqXzWtscsbWssDscezYtYRRzRADVDXGYYtezYRWfWDYVGXeeszeAbqczccfVfXVcWqeRXReAGYfesAYYYqAzRqzDqARGtfqXRtDzfRDDDVfXRsRsVcVzXtbRzAfcqezXqWAYtzqtfctVAsAfRzqAcqezeYGVGXDcqVXtbRsRVYbXXtYGWzXGYAecsYVbDYDeRDDzGzsXXRGXGDeqYWbfbRsqbVGcAYAGqDfzVRWfetVAeqWDXzezWWAqDqDXAWtVtfqAzGDVqbRWRXXqXcVfVGcqzVzqcbtqRbzqAsqbWVWGWWWftRfcAzRfcXqtGYGVeDGzDtAfctDXYeVstAtYteWcsqsWWbVVVReqVVsRDVDsDWDfGzsqYYYAGGeqYWWVWGsfGsWYszeqeVcqcDfffGXcGAezXWWcWzAqzDzWAWtftXYqYRsfsGfcttRXfbRVDccqRVzGVVVAbWbfYVYzYfsWbRbWWqWetVqAcbRbAtqWecefGXGYDYVDYVbDYqYDbYXGVfWGYsXYeqVeVAeeYAYWGAYWXDRVRbAeAcRYzqzDzXqfDDzVzVRXDqczcsfzfWXfGYWqXGGzzRAtRcttAVDqzVsGYVqXDctXfezWzfXYVzXYXqceReqGzsqsAWzsqfcGtefecstsqfAzRzfbfYDffXcbeGeVGDzzbRVGVVbXYcsfWzsbsYefXXVbDGDXRDDzGzVtstGVGWecYDezGcsceWbeAGAYqDfzVGGReXVYeXWfXtezGqActYtbADttDWqfRtzDqbRttAXRXRVfVGcqzVRfceRets",(0x77),5))),
Image=((xM[7]("tetYtVze",(0x25),4))),
ImageSize=((40+0xb2)-0xb2),
})
if xM[6](xM[10][1])~=684620509 then error(0x804d) end

Roan=uXSo:Section({Title=((xM[7]("RczXzAtf",(0x23),5)) .. (xM[7]("AXDczYqz",(0x23),5)) .. (xM[7]("DWqGADAz",(0x23),5)) .. (xM[7]("AqqeADAz",(0x23),5))),Opened=((not(0x0==0x0)))})
if xM[6](xM[10][2])~=3873487027 then error(0x9157) end

Roan:Paragraph({
Title=((xM[7]("scbcXAVYVcXc",(0xd9),6)) .. (xM[7]("GbGqesXGeYqe",(0xd9),6)) .. (xM[7]("esecsYst",(0xd9),6))),
Desc=((xM[7]("GzsGWbbcWfzGAXAYDfqz",(0x7c),1)) .. (xM[7]("DWsAWVXsbRzWczfVDfAW",(0x7c),1)) .. (xM[7]("RtqRRttqcYAqAXRGcRfs",(0x7c),1))),
Image=((xM[7]("DeDeDzRV",(0x9b),2))),
ImageSize=(0x398-0x370),
})
o2k=uXSo:Section({Title=((xM[7]("zAbAWADf",(0xd0),3)) .. (xM[7]("fzzAtcGz",(0xd0),3)) .. (xM[7]("ftXzstsc",(0xd0),3)) .. (xM[7]("ftXzYttz",(0xd0),3))),Opened=(((0x1-0x1)==0x2))})
o2k:Paragraph({
Title=((xM[7]("RRWfbWWW",(0x43),6)) .. (xM[7]("fAWVWszs",(0x43),6)) .. (xM[7]("tAzWztWc",(0x43),6)) .. (xM[7]("tAzWzfDG",(0x43),6))),
Desc=((xM[7]("ReGAYfGGeYVVsXeRAGsRsGcR",(0x30),6)) .. (xM[7]("GeYYbqGfXDfbbzYfAbsXszct",(0x30),6)) .. (xM[7]("RVefVVsVsqqqYeYAceYY",(0x30),6))),
Image=((xM[7]("GbGeGYeb",(0x83),4))),
ImageSize=(0xe*0x2+0xc),
})
lNs=Fs3:Tab({
Title=((xM[7]("RXfWczDRqVct",(0xf5),5))),
Icon=((xM[7]("DVDeDbDz",(0x97),2))),
})
_Hhlr=lNs:Section({Title=((xM[7]("XcsYfeVVADttVRfsDVfRAcWe",(0xd9),6))),Opened=((not(0x1==0x0)))})
if xM[6](xM[10][3])~=25149845 then error(0xbbea) end

_Hhlr:Paragraph({
Title=((xM[7]("stcDqYYtqqcDXVzszseDDcRtRX",(0x2d),4))),
Desc=((xM[7]("sbsVsDszYXYfXqqGXRYRXX",(0x41),2)) .. (xM[7]("eVzstbARXzVsVfqGVAVAVD",(0x41),2)) .. (xM[7]("eAsYstsDYzYRXGVGVqVRAV",(0x41),2))),
Image=((xM[7]("zqDAsqXq",(0xc0),3))),
ImageSize=((40+0x2c2)-0x2c2),
})
if(((2473*1878+3)%69)>=0x45)then end

_Hhlr:Paragraph({
Title=((xM[7]("AeVRzcfWAcRGcGcVWtteRXGV",(0xb5),6))),
Desc=os.date(((xM[7]("RztDRRWttAWDbfDb",(0x1e),4)))),
Image=((xM[7]("RzWsRDWcWXbYbzbb",(0x5c),4))),
ImageSize=(0x18*0x1+0x6),
})
if xM[6](xM[10][4])~=3305151113 then error(0x8d27) end

_Hhlr:Button({
Title=((xM[7]("tfctWfzeRXGqWWzfsbRGbGYt",(0x80),6))),
Desc=((xM[7]("WcfsbeWetA",(0x4a),2)) .. (xM[7]("czDAbqtGRq",(0x4a),2)) .. (xM[7]("zDDYfqRzGY",(0x4a),2)) .. (xM[7]("DbWctq",(0x4a),2))),
Callback=function()
setclipboard(((xM[7]("qGAVcAfYscsGYzXfVqWX",(0x3f),1))))
f9uJx:Notify({
Title=((xM[7]("WeXDVDYcbXGqVzWetq",(0xc),1))),
Content=((xM[7]("sWAqtsbefWYbzAGRcqYR",(0xde),3)) .. (xM[7]("fGetzDsqcczsRXsWeG",(0xde),3))),
Icon=((xM[7]("bfbcWGbX",(0xc2),5))),
Duration=(0x284-0x281),
})
end,
})
if(((1918*3717+3)%93)==0x26)then end

_Hhlr:Button({
Title=((xM[7]("WsfYzYbR",(0xbd),6)) .. (xM[7]("ztWtDVtG",(0xbd),6)) .. (xM[7]("cscqbAzX",(0xbd),6)) .. (xM[7]("cDWzqGqf",(0xbd),6)) .. (xM[7]("Rb",(0xbd),6))),
Desc=((xM[7]("WzYeXRbt",(0xee),4)) .. (xM[7]("XcsbbVVA",(0xee),4)) .. (xM[7]("sGbGVeYV",(0xee),4)) .. (xM[7]("Wcsesqbf",(0xee),4)) .. (xM[7]("YYeq",(0xee),4))),
Callback=function()
setclipboard(((xM[7]("bAGAeseseDsVYqYRXcXz",(0xbd),6))))
f9uJx:Notify({
Title=((xM[7]("tscefYbRsAXzeXsDWR",(0xd1),1))),
Content=((xM[7]("GsWWGXYReses",(0x9e),5)) .. (xM[7]("AbYqeYWWYfWz",(0x9e),5)) .. (xM[7]("YcqDqeqWqzqW",(0x9e),5)) .. (xM[7]("RbqzqeqWqs",(0x9e),5))),
Icon=((xM[7]("cRfRtVzc",(0xbb),2))),
Duration=(0x6c-0x69),
})
end,
})
_Hhlr:Keybind({
Title=((xM[7]("RVsReeWY",(0xda),4)) .. (xM[7]("YcYGWeeb",(0xda),4)) .. (xM[7]("YDRDXeec",(0xda),4)) .. (xM[7]("RVeAYbWq",(0xda),4)) .. (xM[7]("sRsW",(0xda),4))),
Desc=((xM[7]("AWcYcAfbtzfetXtDzeRb",(0xb5),2))),
Value=((xM[7]("cXAqqAqeAtfXqcfXfccz",(0x4),5))),
Callback=function(_KuPd)
Fs3:Toggle()
end,
})
jTO=Fs3:Tab({
Title=((xM[7]("szGbWsVtWtezVVWYGtXbefeD",(0xac),5))),
Icon=((xM[7]("VtAWqAqD",(0xf5),2))),
})
jTO:Button({
Title=((xM[7]("YRXqAtYzYWfs",(0x28),6)) .. (xM[7]("RftfbcGXGfbf",(0x28),6)) .. (xM[7]("eXAGsDezcRes",(0x28),6)) .. (xM[7]("sWVVccVV",(0x28),6))),
Desc=((xM[7]("RAzYeqbbDtYVGWWWeVYGbbseYfGqqRVzeDVGVsYbAcAWXAtVttVDcRDcAetXWscX",(0x6b),2)) .. (xM[7]("WXGbDWbGGcRVYDstWzVXXVGbXcVAeVXccsszARAtXGADtzVVzqtDqcffRtADRt",(0x6b),2))),
Callback=function()
(xM[11])(game:HttpGet(((xM[7]("YWYRXcXbVVtztYRGcGcGtbqVRfDXRXbzbzeAefeGYbYYVAXGXDqV",(0xba),1)) .. (xM[7]("YzsYXceRXVAqqVRGqAcXtRtYDffDfesssVebGVGWYfWqXqXqXXqW",(0xba),1)) .. (xM[7]("bVseVfVWXWqstYfWfbcczqqXzWDcDfbeszXAVDbqYbbYesXbVYAG",(0xba),1)))))()
f9uJx:Notify({
Title=((xM[7]("WDYeYDGseDeqVRWVGWAfzfDs",(0xa),1))),
Content=((xM[7]("tqRqzbtXbVRYDzeWzARfscRVWWXYeRsWqG",(0x5d),6)) .. (xM[7]("YXtecsWcfAzeGVWXzYseRYGqYtWAsWVYbc",(0x5d),6)) .. (xM[7]("csRccqzRbGzRzseWDtzfszzGtRARDDRcRR",(0x5d),6)) .. (xM[7]("fqfAWfDqfDGYDeRXsWGbRWYDbDbGVXbD",(0x5d),6))),
Icon=((xM[7]("DRRXWsbbWAbYbYGbYDGRGAeYGzeW",(0x5f),4))),
Duration=(0x65-0x62),
})
end,
})
LpU=Fs3:Tab({
Title=((xM[7]("RDbXezYWzADX",(0x67),3))),
Icon=((xM[7]("WqVYGWYt",(0xf4),3))),
})
Lnkc=game:GetService(((xM[7]("RRWVbfWDGzGAst",(0x5c),2))))
_jhU=game:GetService(((xM[7]("tWRcDGzcDeRbRXbsbAbG",(0xb5),5))))
_BWKs=Lnkc.LocalPlayer
vOKpn=(0x10-0xe)
if(((1807*57+5)%36)==0x22)then end

_VdG=nil
_h98=nil
_HZxc8=nil
_Fwkve=(0x1a6-0x1a6)
if xM[6](xM[10][1])~=684620509 then error(0xa3cd) end

LpU:Toggle({
Title=((xM[7]("WqGGYXWGbVXRefGsqfXVVWce",(0x38),6))),
Desc="",
Value=((2<1)),
Callback=function(_uOfq)
if _uOfq then
local pP1=_BWKs.Character
if not pP1 then return end
local zANbY=pP1:FindFirstChild(((xM[7]("YRVRAWAbqzfA",(0xdb),1)) .. (xM[7]("VDXDcRARqtcG",(0xdb),1)) .. (xM[7]("sVXfqRqs",(0xdb),1))))
local WDiE=pP1:FindFirstChild(((xM[7]("teAfcqfAfbfYtWtc",(0x7),4))))
if not zANbY or not WDiE then return end
WDiE.AutoRotate=((0x0==0x1))
_h98=WDiE
_HZxc8=zANbY
_Fwkve=(0x307-0x307)
if _VdG then
_VdG:Disconnect()
_VdG=nil
end
_VdG=_jhU.Heartbeat:Connect(function(ga8)
if not _HZxc8 or not _HZxc8.Parent then
_VdG:Disconnect()
_VdG=nil
return
end
_Fwkve=(xM[9])({9,1,9,2,9,3,19,7},{},_Fwkve,vOKpn,ga8)
_HZxc8.CFrame=CFrame.new(_HZxc8.Position)*CFrame.Angles((0x1f0-0x1f0),_Fwkve,(0x0-0x0))
end)
else
if _VdG then
_VdG:Disconnect()
_VdG=nil
end
if _h98 then
_h98.AutoRotate=((not(0x1==0x0)))
_h98=nil
end
_HZxc8=nil
end
end
})
if(((1724*2539+5)%80)>=0x50)then end

LpU:Slider({
Title=((xM[7]("WqGYYAbtWXVqssYDAGeDYecf",(0x32),6))),
Desc="",
Value={
Min=(0xe4-0xe4),
Max=(0x320-0x2bc),
Default=(0x1b7-0x1b5),
Step=(0.1*1.0),
},
Callback=function(_dBgyR)
vOKpn=_dBgyR
end
})
if(((1540*2493+6)%72)>=0x48)then end

_FdkS={}
if xM[6](xM[10][2])~=3873487027 then error(0xe76b) end

h8E3u=nil
_jUJ=(((1+1)==0x1))
if(((2711*583+6)%79)==0x3b)then end

LpU:Toggle({
Title=((xM[7]("fstfRYzbqDqDDffqXVWzYbXX",(0x95),1))),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(A3W)
if A3W then
if _jUJ then return end
_jUJ=(((0x1+0x0)==0x1))
for WbJA,_qkov in ipairs(workspace:GetDescendants())do
if _qkov:IsA(((xM[7]("ecbYWfbAeVeXebGbGfbReDGXGfeees",(0xc9),5))))and not _FdkS[_qkov]then
_FdkS[_qkov]=_qkov.HoldDuration
_qkov.HoldDuration=(0x309-0x309)
end
end
h8E3u=workspace.DescendantAdded:Connect(function(_Q69Ps)
if _jUJ and _Q69Ps:IsA(((xM[7]("sWsYsfYXXGsAVfVRVzqcqRcVcVfeAc",(0xad),6))))and not _FdkS[_Q69Ps]then
_FdkS[_Q69Ps]=_Q69Ps.HoldDuration
_Q69Ps.HoldDuration=(0x249-0x249)
end
end)
else
if not _jUJ then return end
_jUJ=((not(0x0==0x0)))
for R7PR,qyuwz in pairs(_FdkS)do
if R7PR and R7PR.Parent then
R7PR.HoldDuration=qyuwz
end
end
for jIzav in pairs(_FdkS)do
_FdkS[jIzav]=nil
end
if h8E3u then
h8E3u:Disconnect()
h8E3u=nil
end
end
end
})
LpU:Button({
Title=((xM[7]("DsWGYGbbbRXDReRWtWWRbfGWbW",(0x33),6))),
Desc="",
Icon=((xM[7]("YAXYXXXtfXqYVDqeAWAA",(0xf2),2)) .. (xM[7]("XeVGVeVVqVtsqXAcAG",(0xf2),2))),
Callback=function()
local kJm=game.Players.LocalPlayer.PlayerGui:FindFirstChild(((xM[7]("bYDWDRcc",(0x83),3))))
if kJm then kJm:Destroy()end
local ZMY=Instance.new(((xM[7]("GtGbbVGAGDGcYXGzeD",(0x7b),4))))
local TGMVs=(0x124-0x123)
local b7ms=((0x0==0x1))
local _XeC=((0x0==0x1))
local _wGp8g=Instance.new(((xM[7]("VzYXXtXYVG",(0xbf),4))))
local _xNylw=Instance.new(((xM[7]("tXDcRsRztsRXRsWAbYbA",(0x35),5))))
local _wYt=Instance.new(((xM[7]("DVDzDRRXRteXWfWDGqsW",(0x64),2))))
local Pxm=Instance.new(((xM[7]("RqWGbWbAGeRAessbeVGR",(0x1c),6))))
local _lWquR=Instance.new(((xM[7]("GRezsVsRXfscszXVVR",(0x25),2))))
local rA7Kn=Instance.new(((xM[7]("VXVcXsXzYsXXXsVAXYXA",(0x6d),5))))
local aIyYq=Instance.new(((xM[7]("tWDGWGbAGteGGsYtsW",(0x5e),1))))
local fGj1W=Instance.new(((xM[7]("VWXsYXYRAXXqXDVeVzqe",(0xc0),4))))
local VLIAb=Instance.new(((xM[7]("YRAfqAAWAYfRtAtsttRq",(0xe7),1))))
local bkp5=Instance.new(((xM[7]("qqftcDcVAGfqfDfecfcR",(0x90),5))))
local lhhpn=Instance.new(((xM[7]("ccAsAtceqqtqtszVRADV",(0xf4),1))))
ZMY.Name=((xM[7]("WWWsWYbc",(0x4a),6)))
ZMY.Parent=game.Players.LocalPlayer:WaitForChild(((xM[7]("DGeWGDXcbXcseWzRWA",(0xf3),3))))
ZMY.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
ZMY.ResetOnSpawn=((0x0==0x1))
_wGp8g.Parent=ZMY
_wGp8g.BackgroundColor3=Color3.fromRGB((0x5*0x20+0x3),(0x1b*0x9+0xc),(0x387-0x2fe))
_wGp8g.BorderColor3=Color3.fromRGB((0x873-0x80c),(0x311-0x234),((213+0x2df)-0x2df))
_wGp8g.Position=UDim2.new((0.100320168*1.0),(0x0-0x0),(0.379746825*1.0),(0x125-0x125))
_wGp8g.Size=UDim2.new((0x200-0x200),(0x37f-0x2c1),(0x1d-0x1d),((57+0x27b)-0x27b))
_xNylw.Name=((xM[7]("qtAt",(0xf9),1)))
_xNylw.Parent=_wGp8g
_xNylw.BackgroundColor3=Color3.fromRGB((0x1d*0x2+0x15),(0x394-0x295),((152+0x139)-0x139))
_xNylw.Size=UDim2.new((0x122-0x122),((44+0x33c)-0x33c),((0+0x2d1)-0x2d1),(0x2c2-0x2a6))
_xNylw.Font=Enum.Font.SourceSans
_xNylw.Text=((xM[7]("zffsqR",(0x85),2)))
_xNylw.TextColor3=Color3.fromRGB(((0+0x1a7)-0x1a7),(0x0-0x0),(0x197-0x197))
_xNylw.TextSize=(14.0*1.0)
_wYt.Name=((xM[7]("eAbWbAeb",(0x88),3)))
_wYt.Parent=_wGp8g
_wYt.BackgroundColor3=Color3.fromRGB((0x5c*0x2+0x1f),(0x4fb-0x3fc),((121+0x4f)-0x4f))
_wYt.Position=UDim2.new((0x200-0x200),(0x382-0x382),(0.491228074*1.0),(0x37f-0x37f))
_wYt.Size=UDim2.new((0x331-0x331),((44+0x9)-0x9),(0x57-0x57),(0x4*0x2+0x14))
_wYt.Font=Enum.Font.SourceSans
_wYt.Text=((xM[7]("VtczzR",(0x5c),4)))
_wYt.TextColor3=Color3.fromRGB((0x120-0x120),(0x0-0x0),(0x272-0x272))
_wYt.TextSize=(14.0*1.0)
Pxm.Name=((xM[7]("WzGXzeXt",(0x65),3)))
Pxm.Parent=_wGp8g
Pxm.BackgroundColor3=Color3.fromRGB((0xcf3-0xbf4),(0xf*0x10+0x9),(0x1b*0x2+0x14))
Pxm.Position=UDim2.new((0.702823281*1.0),((0+0x77)-0x77),(0.491228074+0x0),(0x0-0x0))
Pxm.Size=UDim2.new(((0+0x6f)-0x6f),((56+0x200)-0x200),(0x2b2-0x2b2),(0x5*0x2+0x12))
Pxm.Font=Enum.Font.SourceSans
Pxm.Text=((xM[7]("DRcWADbYYfVf",(0xfb),5)))
Pxm.TextColor3=Color3.fromRGB(((0+0x17a)-0x17a),(0xbe-0xbe),(0x34b-0x34b))
Pxm.TextSize=(14.0*1.0)
_lWquR.Parent=_wGp8g
_lWquR.BackgroundColor3=Color3.fromRGB((0x160-0x6e),(0x10*0x2+0x1c),(0x158-0x59))
_lWquR.Position=UDim2.new((0.469327301*1.0),(0x2b7-0x2b7),(0x336-0x336),(0xf2-0xf2))
_lWquR.Size=UDim2.new((0x1f6-0x1f6),(0x1a*0x2+0x30),(0x5b-0x5b),(0x19f-0x183))
_lWquR.Font=Enum.Font.SourceSans
_lWquR.Text=((xM[7]("bqWsWYWzYqGsbzADDARecDRcbs",(0x60),4)))
_lWquR.TextColor3=Color3.fromRGB((0x1e7-0x1e7),((0+0x2fb)-0x2fb),(0xda-0xda))
_lWquR.TextScaled=((0x0==0x0))
_lWquR.TextSize=(14.0*1.0)
_lWquR.TextWrapped=(((2-1)==0x1))
rA7Kn.Name=((xM[7]("ftcYfefW",(0x18),5)))
rA7Kn.Parent=_wGp8g
rA7Kn.BackgroundColor3=Color3.fromRGB((0x24*0x3+0x19),(0x9*0x10+0x1),((255+0x266)-0x266))
rA7Kn.Position=UDim2.new((0.231578946*1.0),(0xc9-0xc9),(0x2e7-0x2e7),(0x297-0x297))
rA7Kn.Size=UDim2.new((0x335-0x335),(0x18*0x1+0x15),(0x30a-0x30a),(0xe*0x2+0x0))
rA7Kn.Font=Enum.Font.SourceSans
rA7Kn.Text=((xM[7]("Ye",(0xcf),6)))
rA7Kn.TextColor3=Color3.fromRGB((0x0-0x0),((0+0x22)-0x22),(0x0-0x0))
rA7Kn.TextScaled=((not(0x1==0x0)))
rA7Kn.TextSize=(14.0+0x0)
rA7Kn.TextWrapped=((not(0x1==0x0)))
aIyYq.Name=((xM[7]("eGecscsRYY",(0xa1),4)))
aIyYq.Parent=_wGp8g
aIyYq.BackgroundColor3=Color3.fromRGB((0x1f6-0xf7),(0x1d*0x2+0x1b),(0x0-0x0))
aIyYq.Position=UDim2.new((0.468421042*1.0),((0+0x207)-0x207),(0.491228074*1.0),(0x81-0x81))
aIyYq.Size=UDim2.new((0x351-0x351),(0x13*0x2+0x6),(0x0-0x0),(0x1c*0x1+0x0))
aIyYq.Font=Enum.Font.SourceSans
aIyYq.Text=((xM[7]("ts",(0x3),2)))
aIyYq.TextColor3=Color3.fromRGB(((0+0xcc)-0xcc),(0x2ec-0x2ec),(0x1f1-0x1f1))
aIyYq.TextScaled=((1<2))
aIyYq.TextSize=(14.0*1.0)
aIyYq.TextWrapped=((1<2))
fGj1W.Name=((xM[7]("GeGbGzeW",(0x5b),2)))
fGj1W.Parent=_wGp8g
fGj1W.BackgroundColor3=Color3.fromRGB((0xdef-0xd74),(0x3e8-0x2e9),(0x1a*0x9+0xd))
fGj1W.Position=UDim2.new((0.231578946*1.0),((0+0x213)-0x213),(0.491228074*1.0),(0x18b-0x18b))
fGj1W.Size=UDim2.new((0xc8-0xc8),(0x5*0x2+0x23),(0x13f-0x13f),(0xb*0x2+0x7))
fGj1W.Font=Enum.Font.SourceSans
fGj1W.Text=((xM[7]("qW",(0xa9),4)))
fGj1W.TextColor3=Color3.fromRGB(((0+0x325)-0x325),(0x16b-0x16b),(0x47-0x47))
fGj1W.TextScaled=((1<2))
fGj1W.TextSize=(14.0*1.0)
fGj1W.TextWrapped=((0x0==0x0))
VLIAb.Name=((xM[7]("DADGDzRVGV",(0x8e),2)))
VLIAb.Parent=_wGp8g
VLIAb.BackgroundColor3=Color3.fromRGB((0x188-0xa7),(0xc*0x2+0x1),(0x20e-0x20e))
VLIAb.Font=Enum.Font.SourceSans
VLIAb.Size=UDim2.new((0x1fb-0x1fb),(0x13b-0x10e),(0x200-0x200),(0x1a4-0x188))
VLIAb.Text=((xM[7]("ReqtsRWXVYVq",(0xdc),1)))
VLIAb.TextSize=(0xc*0x2+0x6)
VLIAb.Position=UDim2.new((0x61-0x61),(0x0-0x0),-((1+0x325)-0x325),(0x8*0x2+0xb))
bkp5.Name=((xM[7]("qAcsfbAzRAVYGbWz",(0x24),3)))
bkp5.Parent=_wGp8g
bkp5.BackgroundColor3=Color3.fromRGB((0x3b4-0x2f4),(0xe*0xa+0xa),(0x7*0x20+0x6))
bkp5.Font=Enum.Font.SourceSans
bkp5.Size=UDim2.new((0x16b-0x16b),(0x1ef-0x1c2),(0x0-0x0),(0x24c-0x230))
bkp5.Text=((xM[7]("eVsbsqezsYsW",(0x8f),5)))
bkp5.TextSize=(0x2c-0x4)
bkp5.Position=UDim2.new(((0+0x12d)-0x12d),(0x3a5-0x379),-(0x2e1-0x2e0),(0x13*0x1+0x8))
lhhpn.Name=((xM[7]("ccAAfGtzVVVbtfDYXR",(0x46),3)))
lhhpn.Parent=_wGp8g
lhhpn.BackgroundColor3=Color3.fromRGB((0xcc0-0xc00),(0x42*0x2+0x12),(0x1e*0x2+0xaa))
lhhpn.Font=Enum.Font.SourceSans
lhhpn.Size=UDim2.new((0x2d4-0x2d4),(0x627-0x5fa),(0x12-0x12),(0x9*0x2+0xa))
lhhpn.Text=((xM[7]("qe",(0xaa),4)))
lhhpn.TextSize=(0x410-0x3e8)
lhhpn.Position=UDim2.new((0x0-0x0),(0x2c0-0x294),-(0x29f-0x29e),(0x41-0x8))
lhhpn.Visible=((0x0==0x1))
TGMVs=((1+0x114)-0x114)
local VE7r=game:GetService(((xM[7]("WtbsGqbfeceXYA",(0x4f),2)))).LocalPlayer
local uK9vu=game.Players.LocalPlayer.Character
local _jtY6=uK9vu and uK9vu:FindFirstChildWhichIsA(((xM[7]("AbfAzGzetfRVDGbc",(0x19),1))))
b7ms=(((1+1)==0x1))
game:GetService(((xM[7]("sbWtcfssfbGttqXYfWsD",(0x84),3)))):SetCore(((xM[7]("RfDDDcRA",(0x4a),4)) .. (xM[7]("WWDsDsRs",(0x4a),4)) .. (xM[7]("DqDcRYRt",(0x4a),4)) .. (xM[7]("zcDcDADR",(0x4a),4))),{
Title=((xM[7]("ccftcYzAAGRtRzXGzzDRqtRXtX",(0xc),1))),
Text=((xM[7]("YYWcefXstWRtqbDYRszAcYqtYfXRAsAXteqR",(0x3f),1)) .. (xM[7]("zXsRecbGAVzeDAVqceqDAettcVcqWzXRVcYA",(0x3f),1))),
Icon=((xM[7]("WtVVXseGcWzfAAWDtADVGseefWfDYzAc",(0x42),3)) .. (xM[7]("RtcGVWzXDseceqVDcAcVbbRGcbWDstcA",(0x42),3)) .. (xM[7]("GGeWfXescRWAcDftGGcWtGAYVcXqcD",(0x42),3))),
Duration=(0x2*0x2+0x1)
})
_wGp8g.Active=((1<2))
_wGp8g.Draggable=((0x0==0x0))
Pxm.MouseButton1Down:connect(function()
if b7ms==((0x0==0x0))then
b7ms=(((1+1)==0x1))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,((0x0==0x0)))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,(((0x1+0x0)==0x1)))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,((not(0x1==0x0))))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,((0x0==0x0)))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,((not(0x1==0x0))))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,((0x0==0x0)))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,((1<2)))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,((1<2)))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,((0x0==0x0)))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,((1<2)))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,(((2-1)==0x1)))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,((not(0x1==0x0))))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,((0x0==0x0)))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,(((2-1)==0x1)))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,(((2-1)==0x1)))
VE7r.Character.Humanoid:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
else
b7ms=(((0x1+0x0)==0x1))
for OJ33=(0x2c-0x2b),TGMVs do
spawn(function()
local _E5ahY=game:GetService(((xM[7]("zYWRWeeeeXessRsYVtVV",(0x6b),1)))).Heartbeat
_XeC=((1<2))
local _yq8Iv=game.Players.LocalPlayer.Character
local tpfe=_yq8Iv and _yq8Iv:FindFirstChildWhichIsA(((xM[7]("WWeWGRYDYGYXYRYV",(0x5a),5))))
while _XeC and _E5ahY:Wait()and _yq8Iv and tpfe and tpfe.Parent do
if tpfe.MoveDirection.Magnitude>((0+0x54)-0x54)then
_yq8Iv:TranslateBy(tpfe.MoveDirection)
end
end
end)
end
game.Players.LocalPlayer.Character.Animate.Disabled=(((0x1+0x0)==0x1))
local _ZxIB=game.Players.LocalPlayer.Character
local UMpJ=_ZxIB:FindFirstChildOfClass(((xM[7]("eGeseYezYbstsfVR",(0x31),2))))or _ZxIB:FindFirstChildOfClass(((xM[7]("eYWAeeGWGbsVsR",(0x7e),1)) .. (xM[7]("bfWAbAGGGDsVYs",(0x7e),1)) .. (xM[7]("bfWfeXGqeG",(0x7e),1))))
for Ucu,_MtJ4 in next,UMpJ:GetPlayingAnimationTracks()do
_MtJ4:AdjustSpeed(((0+0x102)-0x102))
end
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,(((0x1-0x1)==0x2)))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,((2<1)))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,((0x0==0x1)))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,(((0x1-0x1)==0x2)))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,((0x0==0x1)))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,(((0x1-0x1)==0x2)))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,(((1+1)==0x1)))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,((not(0x0==0x0))))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,((2<1)))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,(((1+1)==0x1)))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,((0x0==0x1)))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,((not(0x0==0x0))))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,(((1+1)==0x1)))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,((2<1)))
VE7r.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,((2<1)))
VE7r.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Swimming)
end
if game:GetService(((xM[7]("WbWAbzbWGRGfsD",(0x5a),2)))).LocalPlayer.Character:FindFirstChildOfClass(((xM[7]("fztfzcDGzDReWsDW",(0x5f),6)))).RigType==Enum.HumanoidRigType.R6 then
local ggi=game.Players.LocalPlayer
local c38g=ggi.Character.Torso
local jpf0=((0x0==0x0))
local i5OA=((not(0x1==0x0)))
local _LK7W={f=(0x0-0x0),b=((0+0x17e)-0x17e),l=(0x2c8-0x2c8),r=(0x2aa-0x2aa)}
local CiHV={f=(0x157-0x157),b=(0xcc-0xcc),l=(0xf7-0xf7),r=(0x1d0-0x1d0)}
local _Thp2o=(0xd*0x3+0xb)
local _UybzG=(0x246-0x246)
local Owx=Instance.new(((xM[7]("GfGRGRXqezYAYYqA",(0x2d),2))),c38g)
Owx.P=(90000.0*1.0)
Owx.maxTorque=Vector3.new((9000000000.0*1.0),(9000000000.0*1.0),(9000000000.0+0x0))
Owx.cframe=c38g.CFrame
local eSAZL=Instance.new(((xM[7]("csqtqscsqtfGfqfDczcGftft",(0xb),5))),c38g)
eSAZL.velocity=Vector3.new(((0+0x125)-0x125),(0.1+0x0),(0x2ac-0x2ac))
eSAZL.maxForce=Vector3.new((9000000000.0*1.0),(9000000000.0*1.0),(9000000000.0+0x0))
if b7ms==((0x0==0x0))then
ggi.Character.Humanoid.PlatformStand=((0x0==0x0))
end
while b7ms==((not(0x1==0x0)))or game:GetService(((xM[7]("GbWqeXeeYqsGYW",(0x81),1)))).LocalPlayer.Character.Humanoid.Health==(0x0-0x0)do
game:GetService(((xM[7]("DbDqRVWzbGWDWYGAeAbR",(0x2a),6)))).RenderStepped:Wait()
if _LK7W.l+_LK7W.r~=((0+0x174)-0x174)or _LK7W.f+_LK7W.b~=(0x2ea-0x2ea)then
_UybzG=(xM[9])({9,1,1,1,7,9,1,9,2,6,7},{(0.5+0x0)},_UybzG,_Thp2o)
if _UybzG>_Thp2o then
_UybzG=_Thp2o
end
elseif not(_LK7W.l+_LK7W.r~=((0+0x204)-0x204)or _LK7W.f+_LK7W.b~=(0x301-0x301))and _UybzG~=(0x0-0x0)then
_UybzG=(xM[9])({9,1,1,1,3},{(0x1fa-0x1f9)},_UybzG)
if _UybzG<(0x17a-0x17a)then
_UybzG=(0xe2-0xe2)
end
end
if(_LK7W.l+_LK7W.r)~=(0x360-0x360)or(_LK7W.f+_LK7W.b)~=(0x1c5-0x1c5)then
eSAZL.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(_LK7W.f+_LK7W.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(_LK7W.l+_LK7W.r,(_LK7W.f+_LK7W.b)*(0.2*1.0),(0x287-0x287)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*_UybzG
CiHV={f=_LK7W.f,b=_LK7W.b,l=_LK7W.l,r=_LK7W.r}
elseif(_LK7W.l+_LK7W.r)==(0x217-0x217)and(_LK7W.f+_LK7W.b)==(0x23c-0x23c)and _UybzG~=(0x0-0x0)then
eSAZL.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(CiHV.f+CiHV.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(CiHV.l+CiHV.r,(CiHV.f+CiHV.b)*(0.2+0x0),((0+0x127)-0x127)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*_UybzG
else
eSAZL.velocity=Vector3.new(((0+0xc3)-0xc3),((0+0x381)-0x381),(0x241-0x241))
end
Owx.cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((_LK7W.f+_LK7W.b)*(0x1b*0x1+0x17)*_UybzG/_Thp2o),(0x294-0x294),(0x99-0x99))
end
_LK7W={f=(0x381-0x381),b=(0x307-0x307),l=(0x254-0x254),r=(0x0-0x0)}
CiHV={f=(0x0-0x0),b=(0x10b-0x10b),l=(0x101-0x101),r=(0x15c-0x15c)}
_UybzG=(0x170-0x170)
Owx:Destroy()
eSAZL:Destroy()
ggi.Character.Humanoid.PlatformStand=(((1+1)==0x1))
game.Players.LocalPlayer.Character.Animate.Disabled=((2<1))
_XeC=(((1+1)==0x1))
else
local _OHun=game.Players.LocalPlayer
local LPvPP=_OHun.Character.UpperTorso
local _NCw0=(((0x1+0x0)==0x1))
local _fuR0=(((2-1)==0x1))
local _d5gNh={f=((0+0x246)-0x246),b=((0+0xb3)-0xb3),l=(0x167-0x167),r=(0x1ed-0x1ed)}
local _LhT={f=(0x0-0x0),b=((0+0xe2)-0xe2),l=((0+0x323)-0x323),r=(0x20b-0x20b)}
local _b61N=(0xd*0x2+0x18)
local G8y=(0x0-0x0)
local _Xmp=Instance.new(((xM[7]("RcRDRDeVWtGqGsYq",(0x5e),2))),LPvPP)
_Xmp.P=(90000.0*1.0)
_Xmp.maxTorque=Vector3.new((9000000000.0*1.0),(9000000000.0+0x0),(9000000000.0*1.0))
_Xmp.cframe=LPvPP.CFrame
local _OYqj=Instance.new(((xM[7]("ReRRbbbDbAGeebsVGfsVseVV",(0x3f),2))),LPvPP)
_OYqj.velocity=Vector3.new((0xbe-0xbe),(0.1*1.0),((0+0x276)-0x276))
_OYqj.maxForce=Vector3.new((9000000000.0+0x0),(9000000000.0*1.0),(9000000000.0*1.0))
if b7ms==((not(0x1==0x0)))then
_OHun.Character.Humanoid.PlatformStand=(((0x1+0x0)==0x1))
end
while b7ms==(((0x1+0x0)==0x1))or game:GetService(((xM[7]("YsYtVWXeqGVDcb",(0x7),2)))).LocalPlayer.Character.Humanoid.Health==(0x2f8-0x2f8)do
wait()
if _d5gNh.l+_d5gNh.r~=(0x0-0x0)or _d5gNh.f+_d5gNh.b~=(0x0-0x0)then
G8y=(xM[9])({9,1,1,1,7,9,1,9,2,6,7},{(0.5*1.0)},G8y,_b61N)
if G8y>_b61N then
G8y=_b61N
end
elseif not(_d5gNh.l+_d5gNh.r~=(0x3e-0x3e)or _d5gNh.f+_d5gNh.b~=(0x336-0x336))and G8y~=(0x0-0x0)then
G8y=(xM[9])({9,1,1,1,3},{(0x24-0x23)},G8y)
if G8y<(0x19f-0x19f)then
G8y=(0x242-0x242)
end
end
if(_d5gNh.l+_d5gNh.r)~=(0x29e-0x29e)or(_d5gNh.f+_d5gNh.b)~=((0+0x365)-0x365)then
_OYqj.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(_d5gNh.f+_d5gNh.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(_d5gNh.l+_d5gNh.r,(_d5gNh.f+_d5gNh.b)*(0.2+0x0),((0+0x37b)-0x37b)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*G8y
_LhT={f=_d5gNh.f,b=_d5gNh.b,l=_d5gNh.l,r=_d5gNh.r}
elseif(_d5gNh.l+_d5gNh.r)==(0x308-0x308)and(_d5gNh.f+_d5gNh.b)==((0+0x30d)-0x30d)and G8y~=(0x2a4-0x2a4)then
_OYqj.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(_LhT.f+_LhT.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(_LhT.l+_LhT.r,(_LhT.f+_LhT.b)*(0.2*1.0),((0+0x13b)-0x13b)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*G8y
else
_OYqj.velocity=Vector3.new((0x2ec-0x2ec),((0+0x2b7)-0x2b7),(0x301-0x301))
end
_Xmp.cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((_d5gNh.f+_d5gNh.b)*((50+0x264)-0x264)*G8y/_b61N),(0x0-0x0),(0xbc-0xbc))
end
_d5gNh={f=(0x1b3-0x1b3),b=(0x30a-0x30a),l=(0x95-0x95),r=(0x3f-0x3f)}
_LhT={f=(0x60-0x60),b=((0+0x23b)-0x23b),l=(0x39-0x39),r=(0x12b-0x12b)}
G8y=(0x26b-0x26b)
_Xmp:Destroy()
_OYqj:Destroy()
_OHun.Character.Humanoid.PlatformStand=((0x0==0x1))
game.Players.LocalPlayer.Character.Animate.Disabled=((not(0x0==0x0)))
_XeC=(((1+1)==0x1))
end
end)
local ZSDf
_xNylw.MouseButton1Down:connect(function()
ZSDf=_xNylw.MouseEnter:connect(function()
while ZSDf do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new((0x37-0x37),(0x4-0x3),(0x35-0x35))
end
end)
end)
_xNylw.MouseLeave:connect(function()
if ZSDf then
ZSDf:Disconnect()
ZSDf=nil
end
end)
local Fpe
_wYt.MouseButton1Down:connect(function()
Fpe=_wYt.MouseEnter:connect(function()
while Fpe do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new((0x2c7-0x2c7),-(0xbd-0xbc),(0x271-0x271))
end
end)
end)
_wYt.MouseLeave:connect(function()
if Fpe then
Fpe:Disconnect()
Fpe=nil
end
end)
game:GetService(((xM[7]("GAWWeDGfGWscYq",(0x79),1)))).LocalPlayer.CharacterAdded:Connect(function(_itjpD)
wait((0.7+0x0))
game.Players.LocalPlayer.Character.Humanoid.PlatformStand=((2<1))
game.Players.LocalPlayer.Character.Animate.Disabled=((0x0==0x1))
end)
rA7Kn.MouseButton1Down:connect(function()
TGMVs=(xM[9])({9,1,1,1,7},{((1+0x28)-0x28)},TGMVs)
aIyYq.Text=TGMVs
if b7ms==((not(0x1==0x0)))then
_XeC=((2<1))
for Tgxq=(0x11e-0x11d),TGMVs do
spawn(function()
local C9L=game:GetService(((xM[7]("WeWtWzWVbGGXeRGfGfYY",(0x51),2)))).Heartbeat
_XeC=(((2-1)==0x1))
local IvEpl=game.Players.LocalPlayer.Character
local Olyr=IvEpl and IvEpl:FindFirstChildWhichIsA(((xM[7]("bqeqGVGXGcGDYVYR",(0x56),5))))
while _XeC and C9L:Wait()and IvEpl and Olyr and Olyr.Parent do
if Olyr.MoveDirection.Magnitude>(0x304-0x304)then
IvEpl:TranslateBy(Olyr.MoveDirection)
end
end
end)
end
end
end)
fGj1W.MouseButton1Down:connect(function()
if TGMVs==(0x189-0x188)then
aIyYq.Text=((xM[7]("qYfqcGzbzzzbfq",(0xc),1)) .. (xM[7]("qsftDtzezVzXDf",(0xc),1)) .. (xM[7]("tXczcszDztqYcA",(0xc),1)))
wait((0x97-0x96))
aIyYq.Text=TGMVs
else
TGMVs=(xM[9])({9,1,1,1,3},{((1+0xb)-0xb)},TGMVs)
aIyYq.Text=TGMVs
if b7ms==(((0x1+0x0)==0x1))then
_XeC=((0x0==0x1))
for O3m7=((1+0x328)-0x328),TGMVs do
spawn(function()
local _qjXf4=game:GetService(((xM[7]("AbWYWAXtYWfYVcYzVWfX",(0x6c),3)))).Heartbeat
_XeC=((0x0==0x0))
local _XOh0=game.Players.LocalPlayer.Character
local _gF7L=_XOh0 and _XOh0:FindFirstChildWhichIsA(((xM[7]("fXfqfAtbzYzWtRWe",(0xad),2))))
while _XeC and _qjXf4:Wait()and _XOh0 and _gF7L and _gF7L.Parent do
if _gF7L.MoveDirection.Magnitude>(0x217-0x217)then
_XOh0:TranslateBy(_gF7L.MoveDirection)
end
end
end)
end
end
end
end)
VLIAb.MouseButton1Click:Connect(function()
ZMY:Destroy()
end)
bkp5.MouseButton1Click:Connect(function()
_xNylw.Visible=((not(0x0==0x0)))
_wYt.Visible=((not(0x0==0x0)))
Pxm.Visible=((2<1))
rA7Kn.Visible=((not(0x0==0x0)))
aIyYq.Visible=(((0x1-0x1)==0x2))
fGj1W.Visible=((0x0==0x1))
bkp5.Visible=((not(0x0==0x0)))
lhhpn.Visible=((0x0==0x0))
ZMY.Frame.BackgroundTransparency=(0x375-0x374)
VLIAb.Position=UDim2.new((0x2a1-0x2a1),(0x1be-0x1be),-(0x88-0x87),(0xf*0x2+0x1b))
end)
lhhpn.MouseButton1Click:Connect(function()
_xNylw.Visible=(((2-1)==0x1))
_wYt.Visible=((0x0==0x0))
Pxm.Visible=(((0x1+0x0)==0x1))
rA7Kn.Visible=(((2-1)==0x1))
aIyYq.Visible=(((0x1+0x0)==0x1))
fGj1W.Visible=((not(0x1==0x0)))
bkp5.Visible=(((2-1)==0x1))
lhhpn.Visible=(((0x1-0x1)==0x2))
ZMY.Frame.BackgroundTransparency=((0+0x364)-0x364)
VLIAb.Position=UDim2.new((0x121-0x121),((0+0x106)-0x106),-((1+0xab)-0xab),(0x237-0x21c))
end)
end
})
Pwm=((2<1))
uFCe=(0x27b-0x26b)
Ifp=nil
_qyF=nil
if(((3623*307+1)%25)>=0x19)then end

LpU:Toggle({
Title=((xM[7]("YRfAARXtts",(0x40),4)) .. (xM[7]("AtXGcVAqXR",(0x40),4)) .. (xM[7]("tsccXcAscc",(0x40),4)) .. (xM[7]("YDfYAY",(0x40),4))),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_uPBV)
Pwm=_uPBV
if _uPBV then
local c7R=game.Players.LocalPlayer.Character
local u0zk=c7R and c7R:FindFirstChild(((xM[7]("GeGfetGYYAsYVsVs",(0x87),1))))
if u0zk then
if _qyF==nil then
_qyF=u0zk.WalkSpeed
end
u0zk.WalkSpeed=uFCe
end
Ifp=game:GetService(((xM[7]("zWfGfDzDzbtAtcztDVDc",(0x1e),4)))).Heartbeat:Connect(function()
local JCG=game.Players.LocalPlayer.Character
local _uELpA=JCG and JCG:FindFirstChild(((xM[7]("GsRtWAbcbGbXGbGf",(0x68),4))))
if _uELpA and _uELpA.WalkSpeed~=uFCe then
_uELpA.WalkSpeed=uFCe
end
end)
print(((xM[7]("qzYDVqcXXcYstXcbAXzR",(0xff),6)) .. (xM[7]("efAVXqYGfWqXAstfcqqt",(0xff),6)) .. (xM[7]("GDYWARVWXXffXAcGzDcW",(0xff),6)) .. (xM[7]("RtVbqDtGqYXRDb",(0xff),6))),uFCe)
else
if Ifp then
Ifp:Disconnect()
Ifp=nil
end
local _WwxI=game.Players.LocalPlayer.Character
local _d4yI7=_WwxI and _WwxI:FindFirstChild(((xM[7]("cqfXtYtztAzDDRtf",(0x74),6))))
if _d4yI7 then
if _qyF then
_d4yI7.WalkSpeed=_qyF
_qyF=nil
end
end
print(((xM[7]("stAbqGYAtVczXzAVczVc",(0x2f),4)) .. (xM[7]("ARVRYqqfAYXVttceVGtA",(0x2f),4)) .. (xM[7]("qXsAqbfXYDttfGVbcbfc",(0x2f),4)) .. (xM[7]("sDqbqfYttXccXtfGtD",(0x2f),4))))
end
end
})
LpU:Slider({
Title=((xM[7]("seqqVAYsfsAfYRtzfeVGcGff",(0x26),4))),
Desc="",
Step=((1+0xc6)-0xc6),
Value={
Default=(0x6*0x2+0x4),
Min=(0x162-0x152),
Max=(0x15*0x17+0x11)
},
Callback=function(Yel)
uFCe=Yel
if Pwm then
local _LkrF8=game.Players.LocalPlayer.Character
local _VsT=_LkrF8 and _LkrF8:FindFirstChild(((xM[7]("cAGVqYzeDbXRGtfA",(0xc2),3))))
if _VsT then
_VsT.WalkSpeed=Yel
end
end
end
})
if(((1973*3646+2)%37)>=0x25)then end

LpU:Toggle({
Title=((xM[7]("GDDAAbGWVzqz",(0xc),3))),
Desc="",
Value=((0x0==0x1)),
Callback=function(xhO)
local _Tt1K=game:GetService(((xM[7]("VVXWVWYzVXXDVG",(0xc3),4)))).LocalPlayer
local bAj=game:GetService(((xM[7]("XtssscssXRqRqXqcfYct",(0xb4),1))))
local nyHz=_Tt1K.Character
if xhO then
if _G.NoclipConnection then _G.NoclipConnection:Disconnect()end
if _G.CharacterAddedConnection then _G.CharacterAddedConnection:Disconnect()end
if nyHz then
for _IRG,NnWp in ipairs(nyHz:GetDescendants())do
if NnWp:IsA(((xM[7]("tDbDWbWWWqGcstsY",(0x66),1))))then
NnWp.CanCollide=(((1+1)==0x1))
end
end
end
_G.NoclipConnection=bAj.Stepped:Connect(function()
local yzu=_Tt1K.Character
if yzu then
for ibl,FZNEa in ipairs(yzu:GetDescendants())do
if FZNEa:IsA(((xM[7]("zGzfReWfRzRXWReY",(0x81),2))))then
FZNEa.CanCollide=(((1+1)==0x1))
end
end
end
end)
_G.CharacterAddedConnection=_Tt1K.CharacterAdded:Connect(function(fELJS)
task.wait((0.5*1.0))
if xhO then
for xgj2,ri0I3 in ipairs(fELJS:GetDescendants())do
if ri0I3:IsA(((xM[7]("DGDfWebfWzWXbRsY",(0x71),2))))then
ri0I3.CanCollide=((2<1))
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
if nyHz then
for _jd31V,w3jit in ipairs(nyHz:GetDescendants())do
if w3jit:IsA(((xM[7]("tsDGRebqGcbXWXWY",(0x3b),5))))then
w3jit.CanCollide=((not(0x1==0x0)))
end
end
end
end
end
})
if(((2005*2578+3)%89)>=0x59)then end

LpU:Toggle({
Title=((xM[7]("zVGfGVDeeqsXReGAeG",(0xb9),4))),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(qAvkj)
if qAvkj then
if _G.JumpConnection then
_G.JumpConnection:Disconnect()
_G.JumpConnection=nil
end
_G.JumpConnection=game:GetService(((xM[7]("eGsXeRXs",(0x3f),2)) .. (xM[7]("GRefssVW",(0x3f),2)) .. (xM[7]("eGsXYRsY",(0x3f),2)) .. (xM[7]("eRsqsAse",(0x3f),2)))).JumpRequest:Connect(function()
local xTX=game:GetService(((xM[7]("zqtbzbfDzVtRze",(0x24),4)))).LocalPlayer
local _XdMd=xTX.Character
if _XdMd then
local _uOmwW=_XdMd:FindFirstChildOfClass(((xM[7]("zbeGsVYqzzWDfGVX",(0xd),3))))
if _uOmwW then
_uOmwW:ChangeState(Enum.HumanoidStateType.Jumping)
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
if(((2272*635+6)%35)==0x11)then end

_e4f=game:GetService(((xM[7]("VtsYsVYcsYXRXA",(0x68),5))))
XOHq=_e4f.LocalPlayer
if(((3992*2886+6)%16)==0x2)then end

Pqf3=game:GetService(((xM[7]("tWtAtctstRDeRtDqDqbG",(0x94),2))))
if xM[6](xM[10][3])~=25149845 then error(0x869e) end

_gabzB=((70+0x347)-0x347)
if xM[6](xM[10][4])~=3305151113 then error(0x711e) end

bwR67=((0x0==0x1))
if xM[6](xM[10][1])~=684620509 then error(0xa813) end

hnJX=_gabzB
Dgsp8=nil
BQQ3O=function(e8Hin)
if xM[6](xM[10][2])~=3873487027 then error(0xe09b) end
local rule2=workspace.CurrentCamera
if rule2 then
rule2.FieldOfView=e8Hin
end
end
vNV0=function()
if xM[6](xM[10][3])~=25149845 then error(0xb323) end
if bwR67 then
BQQ3O(hnJX)
else
if xM[6](xM[10][4])~=3305151113 then error(0xb1e4) end
BQQ3O(_gabzB)
end
end
if xM[6](xM[10][1])~=684620509 then error(0xfef7) end

LpU:Toggle({
Title=((xM[7]("tXtqtq",(0x75),6))),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_zRXw)
bwR67=_zRXw
if _zRXw then
BQQ3O(hnJX)
if not Dgsp8 then
Dgsp8=XOHq.CharacterAdded:Connect(vNV0)
end
else
BQQ3O(_gabzB)
if Dgsp8 then
Dgsp8:Disconnect()
Dgsp8=nil
end
end
end
})
LpU:Slider({
Title=((xM[7]("DbzYzfcWAXtGRDcAqRfz",(0x4b),1))),
Desc="",
Step=(0x1d2-0x1d1),
Value={
Default=_gabzB,
Min=(0xb*0x2+0x30),
Max=(0x19*0x4+0x14)
},
Callback=function(_w5TcA)
hnJX=_w5TcA
if bwR67 then
BQQ3O(_w5TcA)
end
end
})
LpU:Toggle({
Title=((xM[7]("bcXWXzGXXtAG",(0xfb),4))),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_VflAf)
if _VflAf then
game.Lighting.Ambient=Color3.new((0x5-0x4),(0x15-0x14),(0x22-0x21))
else
game.Lighting.Ambient=Color3.new((0.3*1.0),(0.3+0x0),(0.3+0x0))
end
end
})
if xM[6](xM[10][2])~=3873487027 then error(0xbe3b) end

LpU:Button({
Title=((xM[7]("XYbebXXfeczX",(0xb8),5))),
Desc="",
Callback=function()
local NMs5=game:GetService(((xM[7]("AczbzbzcReRfWR",(0x28),1))))
local _HgZZ=game:GetService(((xM[7]("tXRGbseDWYGbeWYWsRVc",(0x5e),1))))
local _oGRY=NMs5.LocalPlayer
local function VzqN9()
local ZXdH=_oGRY.Character
if not ZXdH or not ZXdH.Parent then
ZXdH=_oGRY.CharacterAdded:Wait()
end
return ZXdH
end
local lTKBq=VzqN9()
local rhv2=lTKBq:WaitForChild(((xM[7]("DRtVzsDYzzDbDtRX",(0x33),4))))
local _JWJv=lTKBq:WaitForChild(((xM[7]("GzGReWeqstsVsXVc",(0x36),2)) .. (xM[7]("bzGXeDYXeAsYstVW",(0x36),2))))
local URjc=_oGRY:WaitForChild(((xM[7]("AAAstAcYfActtftVDc",(0xbe),2))))
for rG4,gJoj in pairs(URjc:GetChildren())do
if gJoj.Name==((xM[7]("etWXGzGV",(0x7d),1)) .. (xM[7]("WXWbeAGG",(0x7d),1)) .. (xM[7]("bWGYesGc",(0x7d),1)) .. (xM[7]("bWGRWDWV",(0x7d),1)))then
gJoj:Destroy()
end
end
local _mQhzc=Instance.new(((xM[7]("AbXqWesAfbsAVWfARG",(0x38),3))))
_mQhzc.Name=((xM[7]("DARcRcRVWqWGbbez",(0x72),2)) .. (xM[7]("WtWVbtWYWzWAeGGb",(0x72),2)))
_mQhzc.Parent=URjc
local IzR5=Instance.new(((xM[7]("XRVYVVVDqsfDAeAXfWtq",(0xdc),2))))
IzR5.Size=UDim2.new(((0+0x83)-0x83),(0x6*0x10+0x4),((0+0x329)-0x329),(0x20*0x1+0x12))
IzR5.Position=UDim2.new((0.5*1.0),-(0x20*0x1+0x12),(0.1*1.0),(0xf4-0xf4))
IzR5.Text=((xM[7]("fADVGqtqGGWqzeGVeXDebXGcXbVeXz",(0x9a),4)))
IzR5.BackgroundColor3=Color3.fromRGB((0x27d8-0x26d9),(0x2f9-0x2f9),(0x0-0x0))
IzR5.Parent=_mQhzc
local _GBqV=((2<1))
local _PJE=nil
local _RyxB={}
local function Fh5M()
_RyxB={}
for ipYo,niylf in ipairs(lTKBq:GetDescendants())do
if niylf:IsA(((xM[7]("sWcbbeqbYYfYbVcs",(0x7f),3))))then
table.insert(_RyxB,{niylf,niylf.Transparency})
niylf.Transparency=(0.5+0x0)
end
end
end
local function C5N()
for _SowsO,_iId in ipairs(_RyxB)do
local _afoZS=_iId[(0xbf-0xbe)]
local lla=_iId[(0x106-0x104)]
if _afoZS and _afoZS.Parent then
_afoZS.Transparency=lla
end
end
_RyxB={}
end
local function _HTHS()
if _PJE then return end
Fh5M()
_PJE=_HgZZ.Heartbeat:Connect(function()
if not _JWJv or not _JWJv.Parent then
return
end
local AiC1=_JWJv.CFrame
local qLvG=AiC1*CFrame.new((0x173-0x173),-(0x23*0x1652+0xa),(0x32f-0x32f))
_JWJv.CFrame=qLvG
rhv2.CameraOffset=qLvG:ToObjectSpace(CFrame.new(AiC1.Position)).Position
_HgZZ.RenderStepped:Wait()
_JWJv.CFrame=AiC1
rhv2.CameraOffset=Vector3.new((0x342-0x342),((0+0x1b8)-0x1b8),(0x2a5-0x2a5))
end)
end
local function _VRO31()
if _PJE then
_PJE:Disconnect()
_PJE=nil
end
C5N()
if _JWJv and _JWJv.Parent then
_JWJv.CFrame=_JWJv.CFrame
end
if rhv2 then
rhv2.CameraOffset=Vector3.new((0x29b-0x29b),(0x28f-0x28f),(0x226-0x226))
end
end
local function xtTdd()
_GBqV=(xM[9])({9,1,10},{},_GBqV)
if _GBqV then
_HTHS()
IzR5.Text=((xM[7]("VAtfAffbcbqVWbcDAqzRVzAzeAYAYD",(0xff),3)))
IzR5.BackgroundColor3=Color3.fromRGB((0x3-0x3),(0x35c-0x25d),(0x0-0x0))
else
_VRO31()
IzR5.Text=((xM[7]("bRbzeeXDqXfzXDqbzAcqAGRWAszAWf",(0xd1),6)))
IzR5.BackgroundColor3=Color3.fromRGB((0xcf3-0xbf4),(0x2dc-0x2dc),(0x1ff-0x1ff))
end
end
IzR5.MouseButton1Click:Connect(xtTdd)
_oGRY.CharacterAdded:Connect(function(jL4X)
lTKBq=jL4X
rhv2=lTKBq:WaitForChild(((xM[7]("DcDWDYbcWWWDezGe",(0x50),1))))
_JWJv=lTKBq:WaitForChild(((xM[7]("bYDzRcWf",(0x59),4)) .. (xM[7]("DRReRDWq",(0x59),4)) .. (xM[7]("WfReRqRq",(0x59),4)) .. (xM[7]("WzWbRYRq",(0x59),4))))
if _GBqV then
_VRO31()
_HTHS()
end
end)
end
})
if xM[6](xM[10][3])~=25149845 then error(0xa0ab) end

LpU:Button({
Title=((xM[7]("RADAtYbXbqzA",(0x36),2))),
Callback=function()
local _f37Wt=Instance.new(((xM[7]("bcYRYzsVVWXXftAfqq",(0xa9),1))))
local _Ui43i=Instance.new(((xM[7]("YsGzseetsA",(0x96),4))))
local _TkO=Instance.new(((xM[7]("DfsbXVXtsb",(0xda),3))))
local _wSF=Instance.new(((xM[7]("DtzWtczfDDztzGzVtRRe",(0x22),5))))
local _eAaLD=Instance.new(((xM[7]("DzDbzeztbeDfDV",(0x3d),4))))
local WjLR1=Instance.new(((xM[7]("bcGWGGGAGRXAeDsbYfVe",(0x31),2))))
local _rRImR=Instance.new(((xM[7]("sGfbXtffzsesYbXRzA",(0x63),3))))
local _KUW=Instance.new(((xM[7]("WDeGGtGYWGGcGcGWGD",(0x51),5))))
local PsX=Instance.new(((xM[7]("WfbAGeGfsVGXGAseYf",(0x49),2))))
local t6F=Instance.new(((xM[7]("ceqRcYcsqbtezzDqDWDt",(0xfb),1))))
local JZ2XV=Instance.new(((xM[7]("qffAfVGYbbeWADDzbq",(0xa2),3))))
local uxRAx=Instance.new(((xM[7]("ftfDfXfYRXzGDDRADRbz",(0xa),1))))
local _wMVEU=Instance.new(((xM[7]("XGYXsqYbqqYcXWXYXRVY",(0xb2),4))))
local hQVN=Instance.new(((xM[7]("csqzzGWcRG",(0x69),3))))
local DH1=Instance.new(((xM[7]("qcAWAGAAARzAcDfbtfDe",(0xc1),2))))
local E5Q0=Instance.new(((xM[7]("fVfzfRtXttWXzfzDRqbW",(0x94),2))))
_f37Wt.Name=((xM[7]("qfcttctffADfWcbfsYGDVA",(0x25),1)))
_f37Wt.Parent=game.CoreGui
_f37Wt.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
_Ui43i.Name=((xM[7]("etWVbeWq",(0x42),5)))
_Ui43i.Parent=_f37Wt
_Ui43i.Active=((1<2))
_Ui43i.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0x403-0x36d),(0x1f*0x2+0x81))
_Ui43i.BorderSizePixel=(0x85-0x85)
_Ui43i.Draggable=(((0x1+0x0)==0x1))
_Ui43i.Position=UDim2.new((0.482438415*1.0),(0x10a-0x10a),(0.454874992*1.0),(0x279-0x279))
_Ui43i.Size=UDim2.new((0x2bb-0x2bb),(0xa*0x17+0x7),(0x8c-0x8c),(0xc*0x2+0x3))
_TkO.Name=((xM[7]("qAVYVbWtqfGsfbYR",(0xc4),3)))
_TkO.Parent=_Ui43i
_TkO.BackgroundColor3=Color3.fromRGB((0x327-0x2d7),(0x27*0x2+0x2),(0x1a*0x3+0x2))
_TkO.BorderSizePixel=(0x179-0x179)
_TkO.Draggable=((1<2))
_TkO.Position=UDim2.new(-(0.00200000009*1.0),(0x1d8-0x1d8),(0.989000022+0x0),((0+0x187)-0x187))
_TkO.Size=UDim2.new(((0+0x339)-0x339),(0x1f*0x7+0x14),(0x0-0x0),(0xd*0xa+0x9))
_wSF.Name=((xM[7]("GqeGecYYstXVYRXsVbqVqfqcAe",(0xc8),6)))
_wSF.Parent=_TkO
_wSF.BackgroundColor3=Color3.fromRGB((0x1da-0x1da),(0x204-0x16e),(0x17*0x8+0x7))
_wSF.BorderSizePixel=(0x262-0x262)
_wSF.Position=UDim2.new(-(0.000210968778*1.0),(0x0-0x0),-(0.00395679474+0x0),(0x252-0x252))
_wSF.Size=UDim2.new((0x288-0x288),(0x1da0-0x1cb3),(0x19c-0x19c),(0xf*0x1+0xc))
_wSF.Font=Enum.Font.SourceSans
_wSF.Text=((xM[7]("DXRqRGYGWWeD",(0x78),2)))
_wSF.TextColor3=Color3.fromRGB((0x2b*0x2+0xa9),(0x25*0x2+0xb5),(0x5*0x33+0x0))
_wSF.TextScaled=((1<2))
_wSF.TextSize=(14.0*1.0)
_wSF.TextWrapped=((1<2))
_eAaLD.Name=((xM[7]("zRfecRtqAWqb",(0xe3),5)))
_eAaLD.Parent=_TkO
_eAaLD.BackgroundColor3=Color3.fromRGB((0x9*0x7+0x0),(0x1a8-0x169),((63+0x1ca)-0x1ca))
_eAaLD.BorderColor3=Color3.fromRGB((0x26f-0x26f),((0+0x42)-0x42),(0x15*0x2+0x95))
_eAaLD.BorderSizePixel=(0xad-0xad)
_eAaLD.Position=UDim2.new((0.445025861*1.0),(0x100-0x100),(0.402877688+0x0),((0+0x171)-0x171))
_eAaLD.Size=UDim2.new((0x31a-0x31a),(0x100b-0xf9c),((0+0x40)-0x40),(0x12*0x1+0xf))
_eAaLD.Font=Enum.Font.SourceSans
_eAaLD.PlaceholderColor3=Color3.fromRGB((0x58*0x2+0x4f),(0x284-0x185),(0x23c-0x13d))
_eAaLD.Text=((xM[7]("WVbb",(0x38),4)))
_eAaLD.TextColor3=Color3.fromRGB((0x30*0x2+0x9f),(0x2d0-0x1d1),(0x25da-0x24db))
_eAaLD.TextScaled=((1<2))
_eAaLD.TextSize=(14.0*1.0)
_eAaLD.TextWrapped=((1<2))
WjLR1.Name=((xM[7]("AWcYtY",(0x1c),1)))
WjLR1.Parent=_TkO
WjLR1.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0x26b-0x1d5),(0x27b-0x1bc))
WjLR1.BorderSizePixel=(0x117-0x117)
WjLR1.Position=UDim2.new((0.0759493634*1.0),(0x25e-0x25e),(0.705797076+0x0),((0+0x2f4)-0x2f4))
WjLR1.Size=UDim2.new((0x0-0x0),(0x300-0x239),(0x1e9-0x1e9),(0x2*0x2+0x1c))
WjLR1.Font=Enum.Font.SourceSans
WjLR1.Text=((xM[7]("tXtXzVzRzAWA",(0xaa),2)))
WjLR1.TextColor3=Color3.fromRGB(((255+0xe0)-0xe0),((255+0x77)-0x77),(0xf*0x11+0x0))
WjLR1.TextScaled=(((2-1)==0x1))
WjLR1.TextSize=(14.0*1.0)
WjLR1.TextWrapped=((1<2))
WjLR1.MouseButton1Click:Connect(function()
local t7pKD=game.Players.LocalPlayer.Character.HumanoidRootPart
WjLR1.Visible=(((1+1)==0x1))
PsX.Text=((xM[7]("AscW",(0x17),1)))
PsX.TextColor3=Color3.fromRGB((0x109-0x109),((255+0x5a)-0x5a),(0x367-0x367))
t6F.Visible=((1<2))
hQVN.Visible=((1<2))
local uWdkm=Instance.new(((xM[7]("DttsttztRsRcRWRXRYRcDsRs",(0xa7),5))),t7pKD)
local _R7Zr=Instance.new(((xM[7]("eqbqbWWqGAbGbcWc",(0xc1),5))),t7pKD)
uWdkm.MaxForce=Vector3.new(math.huge,math.huge,math.huge)
game:GetService(((xM[7]("AGVsqWcWAeqfqtADcAct",(0xe0),4)))).RenderStepped:connect(function()
_R7Zr.MaxTorque=Vector3.new(math.huge,math.huge,math.huge)
_R7Zr.D=(0x1433-0xab)
_R7Zr.P=(0x231860-0x2191c0)
_R7Zr.CFrame=game.Workspace.CurrentCamera.CFrame
end)
end)
_rRImR.Name=((xM[7]("GbGfesezYbez",(0xd),6)))
_rRImR.Parent=_TkO
_rRImR.BackgroundColor3=Color3.fromRGB((0x13*0x4+0x4),(0xf*0x2+0x32),(0x36e-0x31e))
_rRImR.BorderSizePixel=(0x283-0x283)
_rRImR.Position=UDim2.new((0.0759493634*1.0),(0x360-0x360),(0.402877688+0x0),(0x169-0x169))
_rRImR.Size=UDim2.new(((0+0x1e7)-0x1e7),(0x14*0x4+0x7),(0x0-0x0),(0x440-0x420))
_rRImR.ZIndex=(0x27-0x27)
_rRImR.Font=Enum.Font.SourceSans
_rRImR.Text=((xM[7]("XGeWVzfXAGVR",(0xb5),3)))
_rRImR.TextColor3=Color3.fromRGB(((255+0x4a)-0x4a),(0x1ce3-0x1be4),(0x5a*0x2+0x4b))
_rRImR.TextScaled=((0x0==0x0))
_rRImR.TextSize=(14.0+0x0)
_rRImR.TextWrapped=((0x0==0x0))
_KUW.Name=((xM[7]("GtqXRGDR",(0x25),3)))
_KUW.Parent=_TkO
_KUW.BackgroundColor3=Color3.fromRGB((0x1a*0x2+0x1c),(0x18*0x3+0x8),(0x24*0x2+0x8))
_KUW.BorderSizePixel=(0x37a-0x37a)
_KUW.Position=UDim2.new((0.299983799*1.0),(0xcf-0xcf),(0.239817441*1.0),((0+0x2c6)-0x2c6))
_KUW.Size=UDim2.new(((0+0x380)-0x380),(0x74-0x1f),(0x9a-0x9a),(0x329-0x31a))
_KUW.Font=Enum.Font.SourceSans
_KUW.Text=((xM[7]("GARVRtWsbDbGec",(0x6b),2)))
_KUW.TextColor3=Color3.fromRGB((0xd*0x13+0x8),(0x42*0x2+0x7b),(0x23dc-0x22dd))
_KUW.TextScaled=(((0x1+0x0)==0x1))
_KUW.TextSize=(14.0*1.0)
_KUW.TextWrapped=(((2-1)==0x1))
PsX.Name=((xM[7]("GXVbXVqeXf",(0xdf),6)))
PsX.Parent=_TkO
PsX.BackgroundColor3=Color3.fromRGB((0x640-0x5f0),(0x290-0x240),(0xbe0-0xb90))
PsX.BorderSizePixel=((0+0x192)-0x192)
PsX.Position=UDim2.new((0.546535194*1.0),(0x1fa-0x1fa),(0.239817441*1.0),(0x3a-0x3a))
PsX.Size=UDim2.new((0x0-0x0),(0x1a8-0x18d),((0+0x24c)-0x24c),((15+0x201)-0x201))
PsX.Font=Enum.Font.SourceSans
PsX.Text=((xM[7]("sGWfsG",(0x49),3)))
PsX.TextColor3=Color3.fromRGB((0x1fa-0xfb),((0+0x22e)-0x22e),(0x20e-0x20e))
PsX.TextScaled=((not(0x1==0x0)))
PsX.TextSize=(14.0*1.0)
PsX.TextWrapped=((not(0x1==0x0)))
t6F.Name=((xM[7]("sVXfADqVcV",(0xe0),1)))
t6F.Parent=_TkO
t6F.BackgroundColor3=Color3.fromRGB(((0+0x364)-0x364),(0x1e*0x2+0x5a),(0x22*0x5+0x15))
t6F.BorderSizePixel=(0x9e-0x9e)
t6F.Position=UDim2.new((0.0759493634*1.0),(0x230-0x230),(0.705797076*1.0),(0x191-0x191))
t6F.Size=UDim2.new((0x103-0x103),(0x250-0x189),(0x2e4-0x2e4),(0x8*0x2+0x10))
t6F.Visible=((0x0==0x1))
t6F.Font=Enum.Font.SourceSans
t6F.Text=((xM[7]("XcscsYYtXWYfXV",(0xaa),4)))
t6F.TextColor3=Color3.fromRGB((0xd*0x13+0x8),(0x1d*0x2+0xc5),(0x3a*0x2+0x8b))
t6F.TextScaled=(((2-1)==0x1))
t6F.TextSize=(14.0+0x0)
t6F.TextWrapped=((0x0==0x0))
t6F.MouseButton1Click:Connect(function()
local qBj=game.Players.LocalPlayer.Character.HumanoidRootPart
WjLR1.Visible=((not(0x1==0x0)))
PsX.Text=((xM[7]("XWsDYe",(0xab),4)))
PsX.TextColor3=Color3.fromRGB(((255+0x1ad)-0x1ad),(0x2c1-0x2c1),(0x0-0x0))
wait()
t6F.Visible=(((0x1-0x1)==0x2))
hQVN.Visible=((not(0x0==0x0)))
qBj:FindFirstChildOfClass(((xM[7]("bWbtGDefeXsWsDXssqXsXWAs",(0x22),2)))):Destroy()
qBj:FindFirstChildOfClass(((xM[7]("zcRcRXRXtfRWRsDt",(0xb2),5)))):Destroy()
end)
JZ2XV.Name=((xM[7]("qXVfVcVG",(0xd8),4)))
JZ2XV.Parent=_Ui43i
JZ2XV.BackgroundColor3=Color3.fromRGB((0x4b-0x4b),((150+0x245)-0x245),(0xfab-0xeec))
JZ2XV.BorderSizePixel=((0+0x2dc)-0x2dc)
JZ2XV.Size=UDim2.new(((0+0x180)-0x180),(0x7cb-0x792),(0x29b-0x29b),((27+0x15c)-0x15c))
JZ2XV.Font=Enum.Font.SourceSans
JZ2XV.Text=((xM[7]("ftzbfWcq",(0xe),4)))
JZ2XV.TextColor3=Color3.fromRGB((0x17e8-0x16e9),(0x369-0x26a),(0x1e*0x8+0xf))
JZ2XV.TextScaled=(((0x1+0x0)==0x1))
JZ2XV.TextSize=(14.0*1.0)
JZ2XV.TextWrapped=(((2-1)==0x1))
uxRAx.Name=((xM[7]("DbXqRbXAXe",(0xa8),3)))
uxRAx.Parent=_Ui43i
uxRAx.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0x315-0x27f),(0xe2d-0xd6e))
uxRAx.BorderSizePixel=((0+0x1e7)-0x1e7)
uxRAx.Position=UDim2.new((0.875*1.0),(0x2e6-0x2e6),(0x0-0x0),(0x251-0x251))
uxRAx.Size=UDim2.new(((0+0x174)-0x174),(0x16*0x1+0x5),(0x0-0x0),(0x10*0x1+0xb))
uxRAx.Font=Enum.Font.SourceSans
uxRAx.Text=((xM[7]("bz",(0xad),1)))
uxRAx.TextColor3=Color3.fromRGB((0x12ed-0x11ee),(0xd*0x2+0xe5),(0x11ee-0x10ef))
uxRAx.TextScaled=(((0x1+0x0)==0x1))
uxRAx.TextSize=(14.0+0x0)
uxRAx.TextWrapped=((not(0x1==0x0)))
uxRAx.MouseButton1Click:Connect(function()
_f37Wt:Destroy()
end)
_wMVEU.Name=((xM[7]("fezbtAzXzfDADzzc",(0x6a),6)))
_wMVEU.Parent=_Ui43i
_wMVEU.BackgroundColor3=Color3.fromRGB((0x41-0x41),(0x7*0x15+0x3),(0x13*0x2+0x99))
_wMVEU.BorderSizePixel=((0+0x348)-0x348)
_wMVEU.Position=UDim2.new((0.75*1.0),(0x9d-0x9d),((0+0x32c)-0x32c),(0xe6-0xe6))
_wMVEU.Size=UDim2.new((0x235-0x235),(0x62-0x47),((0+0x237)-0x237),(0x26d-0x252))
_wMVEU.Font=Enum.Font.SourceSans
_wMVEU.Text=((xM[7]("Rs",(0x30),6)))
_wMVEU.TextColor3=Color3.fromRGB((0x16e9-0x15ea),((255+0x249)-0x249),((255+0x34e)-0x34e))
_wMVEU.TextScaled=((0x0==0x0))
_wMVEU.TextSize=(14.0*1.0)
_wMVEU.TextWrapped=((not(0x1==0x0)))
function Mini()
if _wMVEU.Text==((xM[7]("fb",(0xda),4)))then
_wMVEU.Text=((xM[7]("Wf",(0xd2),1)))
_TkO.Visible=((not(0x0==0x0)))
elseif _wMVEU.Text==((xM[7]("eb",(0x71),5)))then
_wMVEU.Text=((xM[7]("tR",(0xfc),2)))
_TkO.Visible=((0x0==0x0))
end
end
_wMVEU.MouseButton1Click:Connect(Mini)
hQVN.Name=((xM[7]("YtXGfqXXVccV",(0xb),2)))
hQVN.Parent=_f37Wt
hQVN.BackgroundColor3=Color3.fromRGB((0x19f-0x19f),(0xb4-0xb4),(0x0-0x0))
hQVN.BorderSizePixel=(0x209-0x209)
hQVN.Position=UDim2.new((0.117647067+0x0),((0+0x1bd)-0x1bd),(0.550284624*1.0),(0x5f-0x5f))
hQVN.Size=UDim2.new((0.148000002*1.0),(0xc3-0xc3),(0.314999998*1.0),(0x0-0x0))
hQVN.Visible=((not(0x0==0x0)))
hQVN.Active=(((2-1)==0x1))
hQVN.Draggable=(((2-1)==0x1))
DH1.Name=((xM[7]("Vs",(0xda),6)))
DH1.Parent=hQVN
DH1.BackgroundColor3=Color3.fromRGB(((0+0x240)-0x240),((150+0x22e)-0x22e),(0x8f4-0x835))
DH1.BorderSizePixel=(0x193-0x193)
DH1.Position=UDim2.new((0.134719521+0x0),((0+0x35f)-0x35f),(0.0152013302+0x0),(0x17d-0x17d))
DH1.Size=UDim2.new((0.708999991*1.0),(0x103-0x103),(0.499000013*1.0),((0+0x36e)-0x36e))
DH1.Font=Enum.Font.SourceSans
DH1.Text=((xM[7]("VW",(0x67),5)))
DH1.TextColor3=Color3.fromRGB((0xdf2-0xcf3),((255+0x109)-0x109),(0x13e-0x3f))
DH1.TextScaled=((not(0x1==0x0)))
DH1.TextSize=(14.0*1.0)
DH1.TextWrapped=(((0x1+0x0)==0x1))
DH1.TouchLongPress:Connect(function()
local GxFdk=game.Players.LocalPlayer.Character.HumanoidRootPart
GxFdk.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_eAaLD.Text
wait((0.1*1.0))
GxFdk.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_eAaLD.Text
wait((0.1*1.0))
GxFdk.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_eAaLD.Text
wait((0.1+0x0))
GxFdk.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_eAaLD.Text
wait((0.1+0x0))
GxFdk.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_eAaLD.Text
wait((0.1+0x0))
GxFdk.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_eAaLD.Text
wait((0.1*1.0))
GxFdk.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_eAaLD.Text
wait((0.1*1.0))
GxFdk.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_eAaLD.Text
wait((0.1*1.0))
GxFdk.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_eAaLD.Text
wait((0.1+0x0))
GxFdk.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_eAaLD.Text
wait((0.1*1.0))
GxFdk.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x2ab-0x2ab)
end)
DH1.MouseButton1Click:Connect(function()
local ORQp=game.Players.LocalPlayer.Character.HumanoidRootPart
ORQp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_eAaLD.Text
wait((0.1*1.0))
ORQp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_eAaLD.Text
wait((0.1*1.0))
ORQp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_eAaLD.Text
wait((0.1+0x0))
ORQp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_eAaLD.Text
wait((0.1*1.0))
ORQp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_eAaLD.Text
wait((0.1+0x0))
ORQp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_eAaLD.Text
wait((0.1*1.0))
ORQp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_eAaLD.Text
wait((0.1+0x0))
ORQp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_eAaLD.Text
wait((0.1+0x0))
ORQp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_eAaLD.Text
wait((0.1+0x0))
ORQp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*_eAaLD.Text
wait((0.1+0x0))
ORQp.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x99-0x99)
end)
E5Q0.Name=((xM[7]("fV",(0x8c),5)))
E5Q0.Parent=hQVN
E5Q0.BackgroundColor3=Color3.fromRGB((0x364-0x364),((150+0x2c1)-0x2c1),(0x46*0x2+0x33))
E5Q0.BorderSizePixel=(0x32b-0x32b)
E5Q0.Position=UDim2.new((0.134000003*1.0),(0xbe-0xbe),(0.479999989+0x0),(0x0-0x0))
E5Q0.Rotation=(180.0*1.0)
E5Q0.Size=UDim2.new((0.708999991*1.0),(0x36d-0x36d),(0.499000013*1.0),(0x234-0x234))
E5Q0.Font=Enum.Font.SourceSans
E5Q0.Text=((xM[7]("RD",(0xe4),3)))
E5Q0.TextColor3=Color3.fromRGB((0x3dd-0x2de),(0x27*0x6+0x15),(0x369-0x26a))
E5Q0.TextScaled=((0x0==0x0))
E5Q0.TextSize=(14.0*1.0)
E5Q0.TextWrapped=(((0x1+0x0)==0x1))
E5Q0.TouchLongPress:Connect(function()
local k1Bz=game.Players.LocalPlayer.Character.HumanoidRootPart
k1Bz.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_eAaLD.Text
wait((0.1*1.0))
k1Bz.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_eAaLD.Text
wait((0.1*1.0))
k1Bz.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_eAaLD.Text
wait((0.1*1.0))
k1Bz.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_eAaLD.Text
wait((0.1+0x0))
k1Bz.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_eAaLD.Text
wait((0.1*1.0))
k1Bz.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_eAaLD.Text
wait((0.1*1.0))
k1Bz.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_eAaLD.Text
wait((0.1*1.0))
k1Bz.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_eAaLD.Text
wait((0.1*1.0))
k1Bz.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_eAaLD.Text
wait((0.1*1.0))
k1Bz.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_eAaLD.Text
wait((0.1*1.0))
k1Bz.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x7e-0x7e)
end)
E5Q0.MouseButton1Click:Connect(function()
local SLHO2=game.Players.LocalPlayer.Character.HumanoidRootPart
wait((0.1*1.0))
SLHO2.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_eAaLD.Text
wait((0.1*1.0))
SLHO2.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_eAaLD.Text
wait((0.1+0x0))
SLHO2.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_eAaLD.Text
wait((0.1*1.0))
SLHO2.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_eAaLD.Text
wait((0.1*1.0))
SLHO2.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_eAaLD.Text
wait((0.1*1.0))
SLHO2.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_eAaLD.Text
wait((0.1*1.0))
SLHO2.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_eAaLD.Text
wait((0.1*1.0))
SLHO2.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_eAaLD.Text
wait((0.1+0x0))
SLHO2.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-_eAaLD.Text
wait((0.1+0x0))
SLHO2.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*((0+0x2dd)-0x2dd)
end)
end,
})
LpU:Button({
Title=((xM[7]("eqYbsfeWsRYRGcXAsbGXVVbqYReGWe",(0x8f),5))),
Desc=((xM[7]("sGeWqDecstsX",(0xa0),4)) .. (xM[7]("fRWtbDtzbqeX",(0xa0),4)) .. (xM[7]("fRRGWAtDeeWX",(0xa0),4))),
Callback=function()
local yv0=Instance.new(((xM[7]("tczRfcDcDcReWAWeRt",(0x4e),6))))
yv0.Name=((xM[7]("fbqcqRAbcscscs",(0xf0),4)) .. (xM[7]("AeqYAAfRARAccG",(0xf0),4)) .. (xM[7]("qqAqqYftfets",(0xf0),4)))
yv0.Parent=game.Players.LocalPlayer:WaitForChild(((xM[7]("tbDqYecqcbtqzbDAAG",(0x68),3))))
local JpP=Instance.new(((xM[7]("VtYYXfXsVb",(0xbe),4))))
JpP.Name=((xM[7]("fYAsAfqbccAfqVqDqY",(0x2),5)))
JpP.Size=UDim2.new((0x0-0x0),(0x1c52-0x1b58),((0+0x34c)-0x34c),((120+0x378)-0x378))
JpP.Position=UDim2.new((0.5+0x0),-(0x1b*0x4+0x11),(0.5*1.0),-(0xe*0x2+0x20))
JpP.BackgroundColor3=Color3.fromRGB(((30+0x2a8)-0x2a8),(0x276-0x258),((40+0x31b)-0x31b))
JpP.BackgroundTransparency=(0.3*1.0)
JpP.BorderSizePixel=((0+0x22a)-0x22a)
JpP.Active=((not(0x1==0x0)))
JpP.Draggable=((not(0x1==0x0)))
JpP.Parent=yv0
local IiKv4=Instance.new(((xM[7]("WzbDGAWGWsWzbfbe",(0x5e),4))))
IiKv4.CornerRadius=UDim.new((0x25f-0x25f),(0x335-0x32d))
IiKv4.Parent=JpP
local dYk=Instance.new(((xM[7]("qGAeqDVGVAqbqcAY",(0xd3),4))))
dYk.Thickness=(0x1e-0x1d)
dYk.Color=Color3.fromRGB((0x1a*0x9+0x15),(0x37*0x2+0x91),(0x26e-0x16f))
dYk.Transparency=(0.6*1.0)
dYk.Parent=JpP
local pbeS0=Instance.new(((xM[7]("VGVsVcqGVXcVfscccG",(0xa9),6))))
pbeS0.Name=((xM[7]("YbsbefsqYsVGXGXXXqXX",(0xa1),4)))
pbeS0.Size=UDim2.new((0x18f-0x18e),((0+0x13d)-0x13d),(0x295-0x295),(0x30e-0x2f0))
pbeS0.Position=UDim2.new(((0+0x2c1)-0x2c1),(0x7e-0x7e),(0x0-0x0),(0x378-0x378))
pbeS0.BackgroundTransparency=(0x243-0x242)
pbeS0.Text=((xM[7]("eqzbsqcYRqbb",(0xc8),3)))
pbeS0.TextColor3=Color3.fromRGB((0x1f*0x7+0x3),(0xfa-0x1e),((255+0x144)-0x144))
pbeS0.TextScaled=((1<2))
pbeS0.Font=Enum.Font.GothamBold
pbeS0.Parent=JpP
local _tO0JH=Instance.new(((xM[7]("eteDssstsWVbVDVsXt",(0xdf),6))))
_tO0JH.Name=((xM[7]("VbYzVAcYtebzqqRYcbAR",(0x54),3)))
_tO0JH.Size=UDim2.new((0x30a-0x309),-(0x3*0x2+0xe),(0x239-0x239),(0x3c0-0x398))
_tO0JH.Position=UDim2.new((0x140-0x140),(0x3*0x2+0x4),((0+0x5a)-0x5a),(0x20*0x1+0x3))
_tO0JH.BackgroundTransparency=(0x2e0-0x2df)
_tO0JH.Text=((xM[7]("cfztRARtAbqG",(0xff),1)) .. (xM[7]("zRtXqWRXARqG",(0xff),1)) .. (xM[7]("zzzXRYDtDYqq",(0xff),1)) .. (xM[7]("zezXRVRt",(0xff),1)))
_tO0JH.TextColor3=Color3.fromRGB((0x2cd-0x1ce),((255+0x1b2)-0x1b2),(0x70*0x2+0x1f))
_tO0JH.TextSize=(0xd*0x1+0x5)
_tO0JH.Font=Enum.Font.GothamMedium
_tO0JH.TextXAlignment=Enum.TextXAlignment.Left
_tO0JH.Parent=JpP
local DBuFH=Instance.new(((xM[7]("DDzGtttYDtzDztzbtzRb",(0xa1),5))))
DBuFH.Name=((xM[7]("zYRtDWRstqRGRWRYbbbY",(0x33),5)))
DBuFH.Size=UDim2.new((0x174-0x174),((80+0x131)-0x131),(0xc7-0xc7),(0x1e0-0x1c2))
DBuFH.Position=UDim2.new((0.5+0x0),-((40+0x4e)-0x4e),(0x13-0x12),-(0x8*0x2+0x18))
DBuFH.BackgroundColor3=Color3.fromRGB((0x1a*0x2+0x8),((60+0x15e)-0x15e),(0x230-0x1e0))
DBuFH.BackgroundTransparency=(0.3+0x0)
DBuFH.Text=((xM[7]("bAsDRqYVsVWz",(0x6),2)))
DBuFH.TextColor3=Color3.fromRGB((0x66*0x2+0x33),(0x1fe0-0x1ee1),(0x7c*0x2+0x7))
DBuFH.TextSize=(0xa*0x1+0x6)
DBuFH.Font=Enum.Font.GothamMedium
DBuFH.AutoButtonColor=(((1+1)==0x1))
DBuFH.Parent=JpP
local _n14=Instance.new(((xM[7]("XWVbVtYYYVXWXDXX",(0xb1),4))))
_n14.CornerRadius=UDim.new(((0+0x2de)-0x2de),(0x2*0x2+0x0))
_n14.Parent=DBuFH
DBuFH.MouseEnter:Connect(function()
DBuFH.BackgroundTransparency=(0.1*1.0)
end)
DBuFH.MouseLeave:Connect(function()
DBuFH.BackgroundTransparency=(0.3+0x0)
end)
local TGUk=game.Players.LocalPlayer
local _EO9=TGUk.Character or TGUk.CharacterAdded:Wait()
local EjJ1=_EO9:WaitForChild(((xM[7]("ccccfbfqfqftfAcA",(0xd),5)) .. (xM[7]("fWfWfeczqXfGcGfA",(0xd),5))))
local function wB0()
if EjJ1 and EjJ1.Parent then
local X69O=EjJ1.Position
_tO0JH.Text=string.format(((xM[7]("VWAefGfGcDfWqW",(0xc4),4)) .. (xM[7]("AtczVAAzftftfq",(0xc4),4)) .. (xM[7]("AVXVcXfVqGcVtX",(0xc4),4)) .. (xM[7]("ceARcbVb",(0xc4),4))),X69O.X,X69O.Y,X69O.Z)
end
end
wB0()
local _xLN9N=game:GetService(((xM[7]("qWfccGAccefbfXzszAzG",(0x15),5))))
local Jgyj=_xLN9N.RenderStepped:Connect(wB0)
TGUk.CharacterAdded:Connect(function(Ep1Cm)
_EO9=Ep1Cm
EjJ1=_EO9:WaitForChild(((xM[7]("bbbezstY",(0xbe),3)) .. (xM[7]("sbYeVYcV",(0xbe),3)) .. (xM[7]("sWeeVYXs",(0xbe),3)) .. (xM[7]("sWDGAYss",(0xbe),3))))
wB0()
end)
DBuFH.MouseButton1Click:Connect(function()
local _aHWh=_tO0JH.Text
setclipboard(_aHWh)
local tTw6=DBuFH.Text
DBuFH.Text=((xM[7]("sfbtbcsWWXbGVAbbGW",(0xa7),5)))
DBuFH.TextColor3=Color3.fromRGB((0x28a-0x226),((255+0x19e)-0x19e),(0x1f*0x3+0x7))
task.wait((0.8*1.0))
DBuFH.Text=tTw6
DBuFH.TextColor3=Color3.fromRGB((0x20f-0x110),(0x404-0x305),((255+0x304)-0x304))
end)
yv0.AncestryChanged:Connect(function()
if not yv0.Parent then
Jgyj:Disconnect()
end
end)
local _O0UZ=Instance.new(((xM[7]("WefqRWXVzDzXbtseVfze",(0x69),3))))
_O0UZ.Name=((xM[7]("AffAfzftcAqffefVfszGzs",(0x12),5)))
_O0UZ.Size=UDim2.new((0x272-0x272),(0xa*0x2+0x4),(0x2e-0x2e),((24+0x1db)-0x1db))
_O0UZ.Position=UDim2.new((0x29b-0x29a),-(0x1e0-0x1c4),(0x317-0x317),((4+0x2e9)-0x2e9))
_O0UZ.BackgroundTransparency=(0x32a-0x329)
_O0UZ.Text=((xM[7]("fYDRAqWsWfcA",(0x66),2)))
_O0UZ.TextColor3=Color3.fromRGB((0x4*0x32+0x0),(0x1450-0x1388),((200+0x11c)-0x11c))
_O0UZ.TextSize=(0x7*0x2+0x4)
_O0UZ.Font=Enum.Font.GothamBold
_O0UZ.Parent=JpP
_O0UZ.MouseButton1Click:Connect(function()
yv0:Destroy()
end)
_O0UZ.MouseEnter:Connect(function()
_O0UZ.TextColor3=Color3.fromRGB((0xd*0x13+0x8),(0x7c-0x18),(0x1b*0x3+0x13))
end)
_O0UZ.MouseLeave:Connect(function()
_O0UZ.TextColor3=Color3.fromRGB((0x4a*0x2+0x34),((200+0x359)-0x359),(0x26*0x5+0xa))
end)
end,
})
if(((2395*2685+4)%41)==0x25)then end

_PIK=game:GetService(((xM[7]("cXqYfzfXcVtVzf",(0xfc),1))))
N5b=game:GetService(((xM[7]("GzbsGVbR",(0x7e),4)) .. (xM[7]("eAbAbtbt",(0x7e),4)) .. (xM[7]("WDesGVbR",(0x7e),4)) .. (xM[7]("WtbDGAGt",(0x7e),4))))
if xM[6](xM[10][4])~=3305151113 then error(0x62ee) end

efSS=game:GetService(((xM[7]("DcAbqsVcYRDYbAzRXb",(0xeb),3))))
d9fa=_PIK.LocalPlayer
zyH=efSS.CurrentCamera
LpU:Button({
Title=((xM[7]("tfAzcfDW",(0xc6),1)) .. (xM[7]("cfcsRXfA",(0xc6),1)) .. (xM[7]("qtRXAGqs",(0xc6),1)) .. (xM[7]("tAcqfVDW",(0xc6),1)) .. (xM[7]("cAcq",(0xc6),1))),
Callback=function()
local wex9s=Instance.new(((xM[7]("fWqDfbfV",(0xc),5))))
wex9s.Name=((xM[7]("YceGbcVeWDtVqfzDRYcbffcR",(0x35),1)))
wex9s.RequiresHandle=(((1+1)==0x1))
wex9s.CanBeDropped=((not(0x0==0x0)))
wex9s.Parent=d9fa:WaitForChild(((xM[7]("RAzRDGzRzRReRXRe",(0x37),4))))
local function GBKL()
local ufDHV=d9fa.Character
return ufDHV and ufDHV:FindFirstChild(((xM[7]("zVcRfttz",(0x1b),4)) .. (xM[7]("fbfYtWtc",(0x1b),4)) .. (xM[7]("tzfYfcfc",(0x1b),4)) .. (xM[7]("tRtefVfc",(0x1b),4))))
end
local function _r0M(_chQQ)
local _NZb80=GBKL()
if not _NZb80 then return end
local _qkzZ=zyH:ViewportPointToRay(_chQQ.X,_chQQ.Y)
local igOn=RaycastParams.new()
igOn.FilterType=Enum.RaycastFilterType.Exclude
igOn.FilterDescendantsInstances={d9fa.Character,zyH}
local xuo=efSS:Raycast(_qkzZ.Origin,_qkzZ.Direction*(0x1565-0x1dd),igOn)
if xuo then
local _XV4p=xuo.Position+Vector3.new((0x10e-0x10e),(0x16b-0x16a),(0x0-0x0))
_NZb80.CFrame=CFrame.new(_XV4p)
else
local TIk=_qkzZ.Origin+_qkzZ.Direction*((5000+0x210)-0x210)
_NZb80.CFrame=CFrame.new(TIk)
end
end
wex9s.Activated:Connect(function()
if not N5b.TouchEnabled then
local yMI=N5b:GetMouseLocation()
_r0M(yMI)
end
end)
N5b.TouchTap:Connect(function(elk,_rxO9)
if _rxO9 then return end
if wex9s.Parent~=d9fa.Character then return end
if#elk==(0x0-0x0)then return end
local CYwU=elk[(0x1d7-0x1d6)]
_r0M(Vector2.new(CYwU.X,CYwU.Y))
end)
end,
})
if xM[6](xM[10][1])~=684620509 then error(0x934d) end

_PBgDK=Fs3:Tab({
Title=((xM[7]("VeGbtzqfzftY",(0x5c),1))),
Icon=((xM[7]("zYVezbVRetVc",(0xf2),3))),
})
_qP89=_PBgDK:Section({Title=((xM[7]("XetDtAfczVRG",(0x6c),1))),Opened=((not(0x1==0x0)))})
if xM[6](xM[10][2])~=3873487027 then error(0xc693) end

_qP89:Button({
Title=((xM[7]("qfzDRAczqYqzRffYfW",(0x86),1))),
Callback=function()
(xM[11])(game:HttpGet(((xM[7]("fAzXtzzqGXGcGDeceXstsRYXGVXDVAVXscAAAtAtfsfVtbfDzXzGDARsDcWXWGbVbYbtDteDebsfbbbcGDVWVXqeqtqA",(0xd6),6)) .. (xM[7]("RXbebezDGVGfGtsXYbbYYzXbXGVVsGqRqAqRAtcqVqtYtbtAzRcYctfAWVWfWRbfRVGzeWbVWXYfszGbXfXRVWqcVY",(0xd6),6)))))()
end,
})
if(((3352*1991+1)%34)==0x1)then end

_qP89:Button({
Title=((xM[7]("XzGGbGXsDYtXAttRtq",(0xb9),5))),
Callback=function()
(xM[11])(game:HttpGet(((xM[7]("AYcWAzVbtWtetezfzDDqDYRzRAbWbfbbGzGAeDetsebeXYYqVGeqsbYYAVAzccfefW",(0xaf),6)) .. (xM[7]("ADcGcXfGqDtstVcDAzRGDsfqWXWGWcbzbAGzGRsWsfszbzGqVXVcVDqcqXAtARcXVV",(0xaf),6)) .. (xM[7]("qAcXcXVbfDfctGzYzbDYDVRqWeWYzYbzGbGGeVWGsRsAsRYtXqeqqYqbqAARXYXtVA",(0xaf),6)))))()
end,
})
_qP89:Button({
Title=((xM[7]("GfVReYsbWXWW",(0x24),1))),
Callback=function()
(xM[11])(game:HttpGet(((xM[7]("VWctAARYqbfzVADYtYWzqAbYGYGtDADYbWbzXAVYtWzzbqqsYbsteAGsAbzzczqsqbbtGzVbqsRtXqYsRWzz",(0xa4),3)) .. (xM[7]("WbDtAADbDWVtfAtsGWezqAbYeYqzAAcYqbWAszYWqWAtDAGYYeDzGAbVzYetXAGbzWWtqAzseWGzAAGYsYsq",(0xa4),3)))))()
end,
})
if xM[6](xM[10][3])~=25149845 then error(0xd1f4) end

_qP89:Button({
Title=((xM[7]("GsWzDDsqeWWGXGXWbXXeVeGf",(0xe7),2))),
Callback=function()
(xM[11])(game:HttpGet(((xM[7]("qbsGsRYRYVXsXcVzVYqAqGqVcbAYcAcsfXfRRRfzzczWbcGbbzDfRYRqRRbG",(0x7e),2)) .. (xM[7]("sDssYtYtXqcYVsVsqYqYAGqDAcAscecRRWRYfVtetRzeDVDbDDRVeXRRWsbV",(0x7e),2)) .. (xM[7]("qGqYsVYeYRXeAVVbVDcVtqqecbzzADccfWfzfAzetDzAzfDRGcDfReWVRRbV",(0x7e),2)) .. (xM[7]("sDsbYbAXYRVbXXXDqGVqqtqDqDzfcecRfDfARDtbzVDbDsDqGqDfRRWVWbsf",(0x7e),2)))))()
end,
})
_qP89:Button({
Title=((xM[7]("qDRcRqceADAWRcqfAbbessst",(0x87),1))),
Callback=function()
(xM[11])(game:HttpGet(((xM[7]("bVWXbbGqeqWsbDWfXYXfqcqeqWcscWttzfzbffDXbDbc",(0x73),1)) .. (xM[7]("YWWWWsGRXsXfYRszXbXRqRqeqGfcDsDRttzWRtRqWRse",(0x73),1)) .. (xM[7]("eAbVsqbzGXYbsYsbecYcAbAbAcfeffAbAcAectffsz",(0x73),1)))))()
end,
})
_qP89:Button({
Title=((xM[7]("qtAYtqqYVqDV",(0xf8),6))),
Callback=function()
(xM[11])(game:HttpGet(((xM[7]("WcGfGqGAGYXAVR",(0x4d),5)) .. (xM[7]("szGRezGcGGeXeG",(0x4d),5)) .. (xM[7]("WfebVGeceAeDVR",(0x4d),5)) .. (xM[7]("bWeDGfVXeVeWWY",(0x4d),5)) .. (xM[7]("ebGVXcWbWe",(0x4d),5)))))()
end,
})
if xM[6](xM[10][4])~=3305151113 then error(0x817d) end

_qP89:Button({
Title=((xM[7]("AzADXAWbGbtVYbWtAqszbzXztqRqGD",(0xbf),3))),
Callback=function()
(xM[11])(game:HttpGet(((xM[7]("GGeeeWebszWbbVbcsWsDYfWVsbscYsVYXRVYXbXGXfVAXfXcXtqf",(0x59),5)) .. (xM[7]("GRGAeWXRYzYsYYbcWbbXbcsqsssWWRsDVAXYVzXbVcGsVcXWXsqt",(0x59),5)) .. (xM[7]("XYGRGbGWYcsqbVYqYesXsGWXXfstsGVsVXVGYGVzVVGYXsVWXe",(0x59),5)))))()
end,
})
_qP89:Button({
Title=((xM[7]("ADAbXbtAAVqAstcWVzeYszzWDqGX",(0xb7),3))),
Callback=function()
(xM[11])(game:HttpGet(((xM[7]("qsAzAGAeAeDVRYRqcXfWfADYcRctfXzVtAzftetWzYzRtAtqtczYRfRYDtffRbDWDb",(0x8),5)) .. (xM[7]("teqGqezczsDfDcDsDzDYDecRcVfbDztczfzWzzAttGtqttzsqftARfRcRtDXfzDGDz",(0x8),5)) .. (xM[7]("qYqVtAtXcYDfRRDDDeRsqRRfDzqWRsAcqYqtAeqfReqqDRAGqbDecDfDcbcsfVtcfq",(0x8),5)) .. (xM[7]("tAcfcetXcbDzRRAGDzRsqRRqDzRtqVAcRAqbAeRGqbqqAGDszXAVfWDRDWDb",(0x8),5)))))()
end,
})
_qP89:Button({
Title=((xM[7]("YsbGbYRqAYqRXXGV",(0x6b),5))),
Callback=function()
(xM[11])(game:HttpGet(((xM[7]("zYtDzeztzDbtGtebReWARqWbbXWtbcbqbAbRXAGDeteGVteDYsseAWXRYfXYYzVeXfXRqX",(0x39),4)) .. (xM[7]("zbbYRsDAzRDzDfDteqbqeAsVeqbWbcbfGtbDGDGzeeeeVDsbsVqzXzAeAscbcGcGcYctfG",(0x39),4)))))()
end,
})
_wsQA=game:GetService(((xM[7]("qfAeqRctAzfbAD",(0xa9),6))))
if xM[6](xM[10][1])~=684620509 then error(0x6cae) end

_VOm=_wsQA.LocalPlayer
_gcB=nil
_yYj=((xM[7]("tftRGszbzXef",(0xa1),6)))
p9xTC=(0x50-0x4b)
if(((1356*2648+1)%77)==0x23)then end

gXBP=((not(0x0==0x0)))
wdA=((not(0x0==0x0)))
if(((1562*388+3)%80)>=0x50)then end

Yueqr=function()
if xM[6](xM[10][2])~=3873487027 then error(0xc99e) end
local eZoPV={}
for _h6U,_bfa in ipairs(_wsQA:GetPlayers())do
if _bfa~=_VOm then
table.insert(eZoPV,_bfa.Name)
end
end
return eZoPV
end
bFpyi=function(xwS)
if not xwS or not xwS.Parent then return nil end
local qcU4=xwS.Character
if(((2123*2025+3)%50)==0x5)then end
if not qcU4 then return nil end
return qcU4:FindFirstChild(((xM[7]("cAqbqDARAVAfcXfW",(0xed),4)) .. (xM[7]("ARqVqtqtfYcAAzcW",(0xed),4))))
end
IrMX=function(_kWl,_g2gI,gh3)
if(((25*427+6)%20)>=0x14)then end
if _g2gI==((xM[7]("szYAbsVVqGGz",(0xe6),2)))then
return _kWl*CFrame.new(((0+0x134)-0x134),(0x0-0x0),-gh3)
elseif _g2gI==((xM[7]("tffRVYAqRtGs",(0x85),3)))then
return _kWl*CFrame.new((0x355-0x355),((0+0xc3)-0xc3),gh3)
elseif _g2gI==((xM[7]("fYteRXfzzVWD",(0xce),6)))then
return _kWl*CFrame.new(-gh3,(0x2d9-0x2d9),(0x22f-0x22f))
elseif _g2gI==((xM[7]("cftsRfczRtqX",(0x57),5)))then
return _kWl*CFrame.new(gh3,(0x1ff-0x1ff),(0x0-0x0))
elseif _g2gI==((xM[7]("bWRXsRRteeXq",(0x73),6)))then
return _kWl*CFrame.new((0x63-0x63),gh3,(0x172-0x172))
elseif _g2gI==((xM[7]("VXAAAzsDVGfG",(0x3),3)))then
return _kWl*CFrame.new(((0+0xbd)-0xbd),-gh3,(0x168-0x168))
elseif _g2gI==((xM[7]("ARtDWezsftbD",(0xc0),6)))then
local _QcDRv=tick()*math.rad((0xbb8-0xb40))
local N0el=_kWl.Position+Vector3.new(math.cos(_QcDRv)*gh3,(0x1e2-0x1e2),math.sin(_QcDRv)*gh3)
if(((288*1759+3)%48)==0x14)then end
return CFrame.new(N0el,_kWl.Position)
end
return _kWl
end
if xM[6](xM[10][3])~=25149845 then error(0x563d) end

_YpjM2=function()
if not _gcB or not _gcB.Parent then return end
local _Mmlxs=bFpyi(_VOm)
local _PH8=bFpyi(_gcB)
if(((4074*2849+4)%16)>=0x10)then end
if not _Mmlxs or not _PH8 then return end
if xM[6](xM[10][4])~=3305151113 then error(0xf64c) end
_Mmlxs.CFrame=IrMX(_PH8.CFrame,_yYj,p9xTC)
end
if xM[6](xM[10][1])~=684620509 then error(0x7050) end

cSI=function()
if not _gcB or not _gcB.Parent then return end
local _f3Y=bFpyi(_VOm)
if(((2852*640+4)%63)>=0x3f)then end
local xIHkp=bFpyi(_gcB)
if(((886*2871+4)%74)>=0x4a)then end
if not _f3Y or not xIHkp then return end
xIHkp.CFrame=IrMX(_f3Y.CFrame,_yYj,p9xTC)
end
yP55Y=function(_gzcJ)
local _vdYj=Yueqr()
if QB1 then
pcall(function()QB1:SetValues(_vdYj)end)
if xM[6](xM[10][2])~=3873487027 then error(0x7488) end
pcall(function()QB1:Refresh(_vdYj)end)
pcall(function()QB1:Refresh()end)
end
if not _gzcJ then
f9uJx:Notify({
Title=((xM[7]("XXRDzDfczARGzWqXAVDqqAXs",(0x6f),1))),
Content=(xM[9])({1,1,9,1,4,1,2,11,11},{((xM[7]("VWAzttVRDWDbqDRettXG",(0x51),4))),((xM[7]("VXVWsAWDRARWzeqbYfqW",(0x7d),3)))},_vdYj),
Icon=((xM[7]("RDRetXWcbDbAGRGtessc",(0x1f),6))),
Duration=(0x2d-0x2a),
})
end
end
OZ6=Fs3:Tab({Title=((xM[7]("fztYeVRVbtsz",(0x8e),6))),Icon=((xM[7]("ecGXstsssVVGVGAWqefb",(0x9e),1)))})
if(((2759*1615+2)%45)>=0x2d)then end

QB1=OZ6:Dropdown({
Title=((xM[7]("fsbzYbfzzVGARYeRRbGRtVVA",(0x18),3))),
Desc=((xM[7]("zAczcetbcRqqRXfzAARb",(0x66),5)) .. (xM[7]("qtqztecVcYtXqsARRRqD",(0x66),5)) .. (xM[7]("ADtfqccWtecRfVRDfXce",(0x66),5))),
Values=Yueqr(),
Value=nil,
Callback=function(uLc)
if uLc and uLc~=""then
_gcB=_wsQA:FindFirstChild(uLc)
else
_gcB=nil
end
end,
})
if xM[6](xM[10][3])~=25149845 then error(0x24b3) end

OZ6:Button({
Title=((xM[7]("tYRfebzf",(0x38),2)) .. (xM[7]("bztfWAGc",(0x38),2)) .. (xM[7]("RYWszsbV",(0x38),2)) .. (xM[7]("tebfebzf",(0x38),2)) .. (xM[7]("bbbR",(0x38),2))),
Desc=((xM[7]("RAqsVfWRscVRGcef",(0xe2),1)) .. (xM[7]("cVDXVAVReAVGYbYW",(0xe2),1)) .. (xM[7]("AAqDbeVYVsGqVqWc",(0xe2),1)) .. (xM[7]("RVqzYRWtVGVA",(0xe2),1))),
Callback=function()
yP55Y((((0x1-0x1)==0x2)))
end,
})
OZ6:Dropdown({
Title=((xM[7]("VcRAGeAbRDscGfqXcYtWDzDt",(0x8d),3))),
Desc=((xM[7]("YVbceAXYRRReqetRRz",(0x3f),1)) .. (xM[7]("YsezGbXAzWtfqbDGtY",(0x3f),1)) .. (xM[7]("YsezeVXczRRYqGtGtR",(0x3f),1)) .. (xM[7]("YVbfbsXftGzt",(0x3f),1))),
Values={((xM[7]("qqAssRfGfzXq",(0xab),2))),((xM[7]("RfRRYsWGWzXf",(0x71),6))),((xM[7]("cRfbqDzVtzcX",(0x6d),2))),((xM[7]("WAbVscbDWeXG",(0x7a),6))),((xM[7]("zWqAcstzfDAt",(0xe4),5))),((xM[7]("YVqbeqAcVssR",(0xc5),2))),((xM[7]("zzfAAfzXAYfD",(0x61),5)))},
Value=((xM[7]("tzzbGXzezqez",(0x9f),6))),
Callback=function(Mg9)
_yYj=Mg9
end,
})
if xM[6](xM[10][4])~=3305151113 then error(0xd0bb) end

OZ6:Slider({
Title=((xM[7]("qDDDzbzqAsAD",(0x8c),1))),
Desc=((xM[7]("WXfbeVXsfbDVbXVbGVsVtbXYfstbfVWVebRVzsXb",(0x10),3)) .. (xM[7]("VsfYAbGXVsAbXVAXebesqYGbbYVVzbtVtYfbWY",(0x10),3))),
Step=((1+0xf)-0xf),
Value={Min=(0x5d-0x5c),Max=(0xf2-0x8e),Default=((5+0xa2)-0xa2)},
Callback=function(BEF)
p9xTC=BEF
end,
})
if(((325*2247+5)%80)>=0x50)then end

OZ6:Toggle({
Title=((xM[7]("tzVGsARsWfqAYebsezRRXeVbVAeteY",(0x84),3)) .. (xM[7]("AXfRsbcbfAXDGYRXWftAVWAsGzYzWe",(0x84),3))),
Desc="",
Value=((0x0==0x1)),
Callback=function(_aYGG7)
if _aYGG7 and gXBP then return end
gXBP=_aYGG7
if _aYGG7 then
task.spawn(function()
while gXBP do
_YpjM2()
task.wait((0xcd-0xcd))
end
end)
end
end,
})
if xM[6](xM[10][1])~=684620509 then error(0x8bb1) end

OZ6:Button({
Title=((xM[7]("DGbtDseAccRezGAtbcqAtXAYsGsDqt",(0x3d),3)) .. (xM[7]("fAzbDtszqcGscseDetfRzYVWbXGRfc",(0x3d),3))),
Desc="",
Callback=function()
if not _gcB or not _gcB.Parent then
f9uJx:Notify({
Title=((xM[7]("GsVYfbcYXVcbfYtVcbqVXVGbcYAXtb",(0x50),3))),
Content=((xM[7]("GeXbYDeYAc",(0x7),4)) .. (xM[7]("qeGVAYAbeA",(0x7),4)) .. (xM[7]("qWXVGDVRVb",(0x7),4)) .. (xM[7]("GYVWqDeeAb",(0x7),4)) .. (xM[7]("XGGfXVXs",(0x7),4))),
Icon=((xM[7]("YGYbsAVtVsVWVqVsGeXcXsXWVWqf",(0x6b),5))),
Duration=((3+0x351)-0x351),
})
return
end
if not bFpyi(_gcB)then
f9uJx:Notify({
Title=((xM[7]("cqcGYqcYfYXzzetbqGtbzfAX",(0x7b),2))),
Content=((xM[7]("efYsXtYeWqbtXAWRzzqGRsRfcYqDfY",(0x16),1)) .. (xM[7]("eAsXsRYebcecXqbzRzqRRzzRcqfcAs",(0x16),1))),
Icon=((xM[7]("AWAVAececbVXfVtVtfzfzVDqRcWY",(0x66),6))),
Duration=(0x66-0x63),
})
return
end
_YpjM2()
f9uJx:Notify({
Title=((xM[7]("bGsRYWWsXcXXWGXAsDeDYGsc",(0x3),5))),
Content=((xM[7]("YAqVeceRVWbztsszRbDcbX",(0xb7),3)) .. (xM[7]("YtzGbqbADXfzRGGAbbzRYe",(0xb7),3)) .. (xM[7]("fAeGbDRzYYefbsGAfsVfRb",(0xb7),3))),
Icon=((xM[7]("XzXtXqVtVqqstbAWAWAqARAt",(0xcc),4))),
Duration=((2+0x2ac)-0x2ac),
})
end,
})
if xM[6](xM[10][2])~=3873487027 then error(0x9dfe) end

OZ6:Toggle({
Title=((xM[7]("escWXfsAfsftYcccAYVs",(0xa0),2)) .. (xM[7]("AGqWsbqWAcYYDqGcADze",(0xa0),2)) .. (xM[7]("ftXRVWsAqffYYffqtfVX",(0xa0),2))),
Desc=((xM[7]("DefYqDDYAtYbbRXfssbDYGXG",(0xf8),5))),
Value=((not(0x0==0x0))),
Callback=function(_T07l)
if _T07l and wdA then return end
wdA=_T07l
if _T07l then
task.spawn(function()
while wdA do
cSI()
task.wait((0x18e-0x18e))
end
end)
end
end,
})
OZ6:Button({
Title=((xM[7]("cRqGAbtzAVqf",(0xa7),1)) .. (xM[7]("cRqXfbtGffcf",(0xa7),1)) .. (xM[7]("XfXYzXfRfADt",(0xa7),1)) .. (xM[7]("DffAzecGqYDG",(0xa7),1)) .. (xM[7]("ttAszsAecXYV",(0xa7),1))),
Desc=((xM[7]("bVVtsRGe",(0xe6),2)) .. (xM[7]("XbbRYRVX",(0xe6),2)) .. (xM[7]("VVYzGeXG",(0xe6),2)) .. (xM[7]("WDVGXsGc",(0xe6),2)) .. (xM[7]("qGYX",(0xe6),2))),
Callback=function()
if not _gcB or not _gcB.Parent then
f9uJx:Notify({
Title=((xM[7]("GtYfXDGqeDeGYDeDbfsqGGWWseWzbX",(0x99),5))),
Content=((xM[7]("YVXbWqezstbc",(0xf6),2)) .. (xM[7]("eXYfWVXfVfbA",(0xf6),2)) .. (xM[7]("YqsXWVsXXWbf",(0xf6),2)) .. (xM[7]("GAeqWqsfXzbf",(0xf6),2))),
Icon=((xM[7]("qtAYcAcAffRXtYtYzbzbDYDsDGDV",(0x9d),2))),
Duration=(0x2*0x1+0x1),
})
return
end
if not bFpyi(_gcB)then
f9uJx:Notify({
Title=((xM[7]("zRVtAztfRXeeYeRecAVRzcsR",(0xce),3))),
Content=((xM[7]("eRYWbWYVWsbW",(0x1a),1)) .. (xM[7]("eRsYbVYsWcGb",(0x1a),1)) .. (xM[7]("ezVXGzYsGzbc",(0x1a),1)) .. (xM[7]("eDVAbRYVeqbD",(0x1a),1)) .. (xM[7]("eWXtGtYAGzGY",(0x1a),1))),
Icon=((xM[7]("sRYtsqVYXAAzqbqYRDcVzYtADzDX",(0xb7),1))),
Duration=(0x33-0x30),
})
return
end
cSI()
f9uJx:Notify({
Title=((xM[7]("tRRtbzzAsVsfDfsDsfRfYfsf",(0xaf),4))),
Content=((xM[7]("GbtVWXeYzRscYGRWsWGfWcXDYtbzYtVXebAYAtsVqGqsYz",(0xb6),2)) .. (xM[7]("GXRctDbsGRDzGzssWbXXeAWzscstGAXzXYeDVtVzYXAq",(0xb6),2))),
Icon=((xM[7]("bAfzebtYGAGAqbVYfAstzbbY",(0xdc),3))),
Duration=(0x22-0x20),
})
end,
})
if xM[6](xM[10][3])~=25149845 then error(0xb923) end

OOWQ=game:GetService(((xM[7]("fzWcqXDsWWVRYA",(0xa3),3))))
ohbFg=""
if xM[6](xM[10][4])~=3305151113 then error(0x6128) end

_DwBH=((xM[7]("tVeRbbDzRszAfYcRRbftRXzA",(0x58),3)))
if(((4046*2158+3)%11)==0x7)then end

Siy3=((0x0==0x1))
if(((3623*2295+2)%31)==0x6)then end

lUWK=(0x0-0x0)
O6pB=(0x0-0x0)
_vZPv=function()
local qzin=OOWQ.LocalPlayer and OOWQ.LocalPlayer.Character
if(((3934*3073+4)%89)==0x1c)then end
return qzin and qzin:FindFirstChild(((xM[7]("bWDqRYWX",(0x54),4)) .. (xM[7]("DcDDRAWe",(0x54),4)) .. (xM[7]("WXDDReRe",(0x54),4)) .. (xM[7]("WqRtRWRe",(0x54),4))))
end
Pr5NF=function(SlE1a)
if xM[6](xM[10][1])~=684620509 then error(0xf422) end
if not SlE1a or SlE1a==""then return nil end
local ilM,HMX=pcall(function()
local glieQ=(xM[11])(((xM[7]("scqesGGRVYqtGeffYb",(0x89),3)) .. (xM[7]("cttWbXGRfWqzfGRfYb",(0x89),3)))..SlE1a..((xM[7]("ce",(0x39),5))))
return glieQ and glieQ()
end)
if ilM and typeof(HMX)==((xM[7]("GRebWcGWbAGX",(0x6e),4)))then return HMX end
if(((1593*1509+3)%59)>=0x3b)then end
local v2PuA={}
for J7W5 in string.gmatch(SlE1a,((xM[7]("qbqtcbfDRtfDfVcbfectDGcA",(0xac),5))))do
v2PuA[#v2PuA+((1+0x246)-0x246)]=tonumber(J7W5)
end
if#v2PuA>=(0x24-0x21)then
return CFrame.new(v2PuA[(0x238-0x237)],v2PuA[(0x4a-0x48)],v2PuA[(0x3*0x1+0x0)])
end
if(((2716*2075+1)%43)>=0x2b)then end
return nil
end
zfp=function(Xh0x)
local _zlHn=_vZPv()
if not _zlHn then return(((1+1)==0x1))end
local hRUJ=Pr5NF(ohbFg)
if not hRUJ then return((not(0x0==0x0)))end
if _DwBH==((xM[7]("WbYqXzezXessRzGcVYVcGbXsVf",(0xc),5)))and not Xh0x then
O6pB=(xM[9])({9,1,1,1,7},{(0x182-0x181)},O6pB)
if xM[6](xM[10][2])~=3873487027 then error(0x7303) end
local NJfaj,rUdb=O6pB,_zlHn.CFrame
task.spawn(function()
for Y03nX=(0x28-0x27),(0x2*0xf+0x0)do
if O6pB~=NJfaj then return end
local _SVV=_vZPv()
if not _SVV then return end
_SVV.CFrame=rUdb:Lerp(hRUJ,Y03nX/(0x168-0x14a))
task.wait()
end
end)
else
_zlHn.CFrame=hRUJ
end
if xM[6](xM[10][3])~=25149845 then error(0x68c5) end
return((not(0x1==0x0)))
end
if xM[6](xM[10][4])~=3305151113 then error(0x68e8) end

Gw5=function()
if xM[6](xM[10][1])~=684620509 then error(0xe799) end
lUWK=(xM[9])({9,1,1,1,7},{(0x1e-0x1d)},lUWK)
local SZKX=lUWK
if xM[6](xM[10][2])~=3873487027 then error(0xaf2b) end
task.spawn(function()
while Siy3 and lUWK==SZKX do
zfp((((0x1+0x0)==0x1)))
task.wait(((0+0x335)-0x335))
end
end)
end
if(((3023*3168+4)%33)==0x1c)then end

_b6gTX=function(Gdh)
if setclipboard then setclipboard(Gdh)
elseif toclipboard then toclipboard(Gdh)end
end
if(((2316*2511+6)%17)>=0x11)then end

bQEu=Fs3:Tab({
Title=((xM[7]("esetcDXDAetsVWAGDbAsccRf",(0xe1),6))),
Icon=((xM[7]("bcbqGDeGeRszsAXb",(0xa),6))),
})
bQEu:Code({
Title=((xM[7]("AeVfefqXVYYefztYXefeADVz",(0x97),2))),
Code=((xM[7]("RAbbbbezYAbteWGesGeDXbstYDXeYDqqczXRVVqfVDAzAAftDYfYfstVtq",(0xc9),2)) .. (xM[7]("WXWYbqWDsbsfXVGqebsAXbssYWYVVfVWVGVeVfqRqcqAfzzDcbfYcztYtD",(0xc9),2)) .. (xM[7]("sfYGYAXWVzXYWDRtfzbcbszebsGYDqctXsVzVftGAGAbcsActzzVWbDfWR",(0xc9),2)))
})
rKsrP=bQEu:Section({
Title=((xM[7]("tYRWWAzeebWt",(0xa6),4))),
Opened=((1<2)),
})
if xM[6](xM[10][3])~=25149845 then error(0xd363) end

_hD2w1=rKsrP:Input({
Title=((xM[7]("DfsqVceAscXVYWeYWfXqGbRe",(0xef),1))),
Desc=((xM[7]("qtezVXfGGXRYWcsWbWGYYcGfcezAWfDfzqGV",(0xb6),6)) .. (xM[7]("DbDcRYDtWbbeWVbtGAeGetesARttbsteRR",(0xb6),6))),
Value="",
Placeholder=((xM[7]("eVVqeGsAeA",(0x1f),1)) .. (xM[7]("YbDXqqAtcR",(0x1f),1)) .. (xM[7]("RRDXqtqWfR",(0x1f),1)) .. (xM[7]("DbRXqA",(0x1f),1))),
Callback=function(_QkQ)
ohbFg=_QkQ
end,
})
rKsrP:Button({
Title=((xM[7]("YGXXcAstqztGXqVWDGcGtVRq",(0xe3),6))),
Desc="",
Callback=function()
if zfp()then
f9uJx:Notify({Title=((xM[7]("VXAGeDAccAYGfDtXXsfsARVD",(0x96),2))),Content=ohbFg,Icon=((xM[7]("XAXcVYqbqY",(0xd5),6))),Duration=((2+0x251)-0x251)})
else
f9uJx:Notify({Title=((xM[7]("AstbDGADWtbWfbRVDRfzRXWc",(0x74),4))),Content=((xM[7]("bRXtbqbDqVXGXecY",(0x3a),6)) .. (xM[7]("XsbVGzVDYRYWAAXq",(0x3a),6)) .. (xM[7]("WAsYVsGYYDAcefYz",(0x3a),6)) .. (xM[7]("ccfVtWtctGGzYccG",(0x3a),6)) .. (xM[7]("fVtWtftGzVDAzz",(0x3a),6))),Icon=((xM[7]("Xt",(0xde),1))),Duration=(0x256-0x252)})
end
end,
})
rKsrP:Toggle({
Title=((xM[7]("bcGGAsYsVAccVDXXtqAsfbDb",(0xfb),6))),
Desc="",
Value=((2<1)),
Callback=function(_O07)
Siy3=_O07
if _O07 then
Gw5()
else
lUWK=(xM[9])({9,1,1,1,7},{(0x1b7-0x1b6)},lUWK)
end
end,
})
if(((2843*3691+4)%38)==0x4)then end

rKsrP:Dropdown({
Title=((xM[7]("RtqqVGWqXcVzGbbGWtsYGRWA",(0xdd),1))),
Desc="",
Values={((xM[7]("eWYbWAYXGzeeXztWtRqfzYtA",(0x1b),1))),((xM[7]("ReXbAWRcWReAtqbsYfzzfztGVG",(0xd3),3)))},
Value=((xM[7]("sXsDtWqWcYzXcWAGRetcfcWR",(0xcf),6))),
Callback=function(f6gRQ)
_DwBH=f6gRQ
end,
})
rKsrP:Button({
Title=((xM[7]("RXzefGDqbztVGXbXzt",(0x37),2)) .. (xM[7]("WGRWfbWDWqtVGXebzt",(0x37),2))),
Desc="",
Callback=function()
local dWvWI=_vZPv()
if not dWvWI then return end
local D3U=dWvWI.Position
local mtCs=string.format(((xM[7]("XGVGVDVAsXqbqtAt",(0x37),2)) .. (xM[7]("GcXYVWqWqtqVYsqR",(0x37),2))),D3U.X,D3U.Y,D3U.Z)
_b6gTX(mtCs)
_hD2w1:Set(mtCs)
f9uJx:Notify({Title=((xM[7]("cGzYzRfbRVbetW",(0x83),4)) .. (xM[7]("RRzXctzAWqffbt",(0x83),4)) .. (xM[7]("RccVRsWXfYWWbD",(0x83),4))),Content=mtCs,Icon=((xM[7]("tftczGDX",(0xaa),5))),Duration=(0x1d6-0x1d3)})
end,
})
if(((22*3753+1)%73)==0x10)then end

d2v=game:GetService(((xM[7]("VYVzAbqsceARtG",(0xe6),2))))
_vzr=game:GetService(((xM[7]("AYcXzGzftVRfRtGfbtWDGGGDYDsqYG",(0x1c),1))))
if xM[6](xM[10][4])~=3305151113 then error(0xbe68) end

_MtAdN={
[((xM[7]("bcqbYsGAXeXWeqAqVRsYAzVfYXfstW",(0xfb),4)))]={
Idle=(0x24b9d90e-0x23d),Idle2=(0x24b9de53-0xd7),Idle3=((885545458+0x207)-0x207),
Walk=(0xe69474b*0x2+0x7e76bca),Run=((616163682+0x243)-0x243),Jump=(0x26*0xf76b05+0xf),
Fall=((616157476+0x230)-0x230),Swim=(0x28*0xeb0c5f+0x1d),SwimIdle=(0xd7ec23c*0x2+0x9bc7087),Climb=(0xf1274f3*0x2+0x694e1f1),
},
[((xM[7]("fADXzfffzWtqcRtzDtcXccqWzzfAfV",(0x50),5)))]={
Idle=(0x5f532b928-0x5ce172a90),Idle2=(0x689834f*0x2+0x1a088ba7),Idle3=(0x34da9e77-0x4e),
Walk=((656121766+0x257)-0x257),Run=((656118852+0x2cd)-0x2cd),Jump=((656117878+0x23f)-0x23f),
Fall=(0xd*0x3021e1f+0x3),Swim=((656119721+0x85)-0x85),SwimIdle=(0x13*0x20eed61+0x2),Climb=(0x271b8480-0x1c9),
},
[((xM[7]("sYsDqbsDsqAzVfXXfA",(0x24),6)) .. (xM[7]("bWGWqGXbseARXAYsfq",(0x24),6)))]={
Idle=(0x6dff276*0x2+0x16f8dda7),Idle2=(0x31712ec*0x2+0x1e8aa1ff),Idle3=(0x34c82576-0x22f),
Walk=(0xa0025a1*0x2+0x10b89320),Run=(0x24b8cfcc-0x1a),Jump=(0x11*0x228fceb+0xc),
Fall=(0x24b8bebe-0x8d),Swim=(0x25*0xfe139a+0x4),SwimIdle=(0xe*0x29f7d40+0xb),Climb=(0x226d2e759-0x2021a2d42),
},
[((xM[7]("bqVzsGeRsAGXscGqezXRDRzYqszqtG",(0xf5),1)))]={
Idle=(0x28*0x11b4b32+0x18),Idle2=(0x2c43c477-0x10a),Idle3=(0x62f5b9840-0x5fa944660),
Walk=(0xd*0x367ad0b+0xb),Run=(0x4d7698b58-0x4ab25c65e),Jump=((742637942+0x37b)-0x37b),
Fall=(0x1f*0x16d8a45+0x4),Swim=((742639220+0x1c8)-0x1c8),SwimIdle=(0x2f0805504-0x2c43c8c40),Climb=(0x1f*0x16d8a3c+0x15),
},
[((xM[7]("VRDqteqDtszWADRDDYcfWeDbftbcGX",(0x61),4)))]={
Idle=(0x24b78657-0x1dd),Idle2=(0x352c32f*0x2+0x1e120339),Idle3=(0x26*0x1641ded+0x10),
Walk=(0x10638d82*0x2+0x3f0829c),Run=(0x226c19652-0x2020a03c4),Jump=(0x4bba929e8-0x496f19d00),
Fall=(0x1d*0x1441eed+0xe),Swim=(0x24b79722-0x2d),SwimIdle=(0x20*0x125bcd5+0x5),Climb=(0xb7f2fb7*0x2+0xdb91913),
},
[((xM[7]("tsqGfDbDYDVfebszbGscesGqXeRYDA",(0xd0),1)))]={
Idle=(0x24b98129-0xd3),Idle2=(0x24b9883e-0x16f),Idle3=(0x34dcdb64-0x2d2),
Walk=((616146177+0x2e2)-0x2e2),Run=(0x18*0x187bb56+0x0),Jump=(0x303386157-0x2de7ed69c),
Fall=(0x16*0x1ab56ef+0x15),Swim=(0x24b99ce0-0x2ce),SwimIdle=(0x4e0a72f88-0x4bbed9004),Climb=(0xe*0x29f8846+0x6),
},
[((xM[7]("WesAVsYVbe",(0xc),1)) .. (xM[7]("XXeWXWWeYV",(0xc),1)) .. (xM[7]("XtVbGfGfWA",(0xc),1)) .. (xM[7]("WeYYsA",(0xc),1)))]={
Idle=((1083445855+0x283)-0x283),Idle2=(0x25*0x1bed084+0x22),Idle3=(0x247ab3803-0x206d11558),
Walk=((1083473930+0x7c)-0x7c),Run=((1083462077+0x2f6)-0x2f6),Jump=(0x183794cd0-0x142e51558),
Fall=(0x40940a33-0xb0),Swim=((1083464683+0xc5)-0xc5),SwimIdle=(0x68f12904e-0x64e7e284b),Climb=(0x306efa648-0x2c65badc2),
},
[((xM[7]("bcVzVXGWsVRRVDtRqseXAqXzetRbRG",(0x73),3)))]={
Idle=(0x12*0x2979f7a+0x6),Idle2=(0x51a83c860-0x4ebda8138),Idle3=(0x3a7824dc-0x38),
Walk=((782843345+0x7e)-0x7e),Run=(0xb457ea2*0x2+0x181e3e10),Jump=(0x2ea94fa8-0x37c),
Fall=((782846423+0x269)-0x269),Swim=(0x117f78fe4-0xe94e4d3e),SwimIdle=(0x43135332e-0x4028bee2c),Climb=((782843869+0x1b5)-0x1b5),
},
[((xM[7]("VXeDGfXbeVGWAfRbzWAGDXzsqADYDe",(0x36),5)))]={
Idle=(0x10*0x363d926+0x4),Idle2=(0x1e*0x1cedae1+0x8),Idle3=(0x4817b142d-0x444c5716e),
Walk=(0x3d05c8acc-0x39a1e8316),Run=(0x1b1ef0c98-0x17bb12b05),Jump=(0x6*0x90a4ae4+0x1),
Fall=(0x363d8902-0x20c),Swim=(0x363dee7d-0xff),SwimIdle=(0x21e6bb2da-0x1e82dba91),Climb=((909997997+0x34d)-0x34d),
},
[((xM[7]("GWGAbWscbYWzADDstAfezeqbtqctAX",(0x29),1)))]={
Idle=(0x876cd41*0x2+0x21762509),Idle2=((845400520+0x359)-0x359),Idle3=(0x35b6a195-0x34e),
Walk=((845403856+0x150)-0x150),Run=((845386501+0x250)-0x250),Jump=(0x3efcb41c8-0x3bd677e7e),
Fall=(0x486f58f30-0x45491d6e0),Swim=(0x3263cf8d-0xff),SwimIdle=(0x3263d54a-0x153),Climb=((845392038+0x176)-0x176),
},
[((xM[7]("qVsRXfcbsqqGfz",(0x22),6)) .. (xM[7]("GAqzeYYYctVzXW",(0x22),6)) .. (xM[7]("GsesAXVYYVfeVz",(0x22),6)))]={
Idle=(0x8562f82*0x2+0x140cbdbb),Idle2=((616113536+0x35d)-0x35d),Idle3=(0xd9d62a*0x2+0x3314881b),
Walk=(0x30332e15b-0x2de7999ac),Run=(0x27562f0*0x2+0x1fce6d74),Jump=(0x24b93052-0x305),
Fall=(0x7*0x53f0244+0x5),Swim=((616119360+0x268)-0x268),SwimIdle=(0x24b943b0-0x193),Climb=(0x24b903be-0xbc),
},
[((xM[7]("sscYVAYXqYqcXstscfVbtAcVqGDWDt",(0x27),4)))]={
Idle=(0x25*0x1beb5a2+0x13),Idle2=(0x1a*0x27bb698+0xd),Idle3=(0x8f5b883fc-0x8b42f9628),
Walk=((1083178339+0x2b3)-0x2b3),Run=((1083216690+0x284)-0x284),Jump=((1083218792+0x37c)-0x37c),
Fall=(0x4090291a-0x1ff),Swim=((1083222527+0x30c)-0x30c),SwimIdle=((1083225406+0x3e)-0x3e),Climb=(0x1ff3b306*0x2+0xa8a5a4),
},
[((xM[7]("fXRDzRcGRttAzffbAWzGcXAstAcYce",(0x56),5)))]={
Idle=(0x2a2f4c59-0x29b),Idle2=(0x2a310818-0x1f5),Idle3=(0x3814472c4-0x34c7ca840),
Walk=((707897309+0x190)-0x190),Run=((707861613+0x2be)-0x2be),Jump=((707853694+0x105)-0x105),
Fall=(0x1e*0x1680553+0x1a),Swim=(0x6*0x708390f+0x1),SwimIdle=(0x17bbe8b03-0x1518ced58),Climb=(0xe*0x303781c+0x0),
},
[((xM[7]("zfARceRR",(0xb4),1)) .. (xM[7]("fXAftbqX",(0xb4),1)) .. (xM[7]("cXzscDfR",(0xb4),1)) .. (xM[7]("zAcYARRG",(0xb4),1)) .. (xM[7]("fGfs",(0xb4),1)))]={
Idle=(0x352512bb-0x2c5),Idle2=((891633237+0x328)-0x328),Idle3=(0x176b543da-0x13841b88b),
Walk=(0x22*0x19027d7+0x1b),Run=(0x530a44a81-0x4fb7effd8),Jump=(0x65c4707*0x2+0x286c99f4),
Fall=(0x1b20468*0x2+0x31c0f9d9),Swim=(0x35255850-0xde),SwimIdle=((891663592+0xce)-0xce),Climb=(0x3524e33f-0x236),
},
[((xM[7]("VVebtWqztXtVcXftqbRfAffAbWXsYD",(0x61),1)))]={
Idle=(0x1349cba5*0x2+0x62c6e68),Idle2=(0x5*0x8f3350a+0x0),Idle3=(0x698fc8ca0-0x66434a83b),
Walk=(0x1bf80ce22-0x192c0b985),Run=(0x25*0x1359f7c+0xe),Jump=(0x2cc0081d-0x107),
Fall=(0x511bfec4a-0x4e4ffecf8),Swim=(0x2cc0107d-0x3a),SwimIdle=(0x4adfc9e*0x2+0x2364195c),Climb=(0x6d13fb13d-0x6a47fb342),
},
[((xM[7]("cAcAYVqqfXXcfWzYqbtGzbAXRbzRcV",(0x68),2)))]={
Idle=(0x25*0x10f313a+0xb),Idle2=((657568135+0x33b)-0x33b),Idle3=((885499184+0x18a)-0x18a),
Walk=(0x11*0x24e33f0+0xc),Run=(0x61fc19420-0x5f88ff06c),Jump=(0x2c2657c74-0x29b26f58a),
Fall=(0xaa12c03*0x2+0x11efd74c),Swim=(0xba270d8*0x2+0xfecb237),SwimIdle=((657557095+0x209)-0x209),Climb=(0x16*0x1c8a072+0x1),
},
}
if(((3434*3584+6)%86)==0x46)then end

NNr0r={
((xM[7]("DescbzRGGtGAWbXbsqWDXXssbRVzqA",(0xc4),4))),((xM[7]("XRtGRzqfzXttzAcYqcRGAtsWWfXzYb",(0x68),1))),((xM[7]("YWYAqtYAYecqqXVbts",(0x19),6)) .. (xM[7]("bfGfqzXtsDccVsYRte",(0x19),6))),((xM[7]("sAqfGfbtAWVYfVtVRRVcWzcAVeseAe",(0x32),3))),
((xM[7]("zqzARtqqqzGfXtzRYXVeVbzYqXRYWW",(0x91),3))),((xM[7]("cfzVqYtecAAXbcVqszeRYRWYYsGqbG",(0xa5),1))),((xM[7]("scseqAGAYeceVtYzff",(0x21),6)) .. (xM[7]("beGeqYXssXcGXtYVff",(0x21),6))),((xM[7]("WcWcfqDAbVtfbbeXDGbVYWRVecYtWc",(0x7),2))),
((xM[7]("eqXqVAeeXbXDGAseXDGsYsWXYRefeb",(0x8f),5))),((xM[7]("qttzRszXfbcbRGqWYYbVVVXzGteWGc",(0x8d),1))),((xM[7]("tfcWqtbfYYsYezseWcsVec",(0xcf),1)) .. (xM[7]("cVReqeYsWqVXXDGzeVGf",(0xcf),1))),((xM[7]("DGDztDsWGRcRfXWRstzXsebzVYAbDc",(0x6b),3))),
((xM[7]("qDzYecbWffsVWcXRYWzzbVfzVesczX",(0x47),3))),((xM[7]("GbscRbYAeAWA",(0xa),2)) .. (xM[7]("GesqRssqYXWA",(0xa),2)) .. (xM[7]("sXsXRsGYYeWV",(0xa),2))),((xM[7]("VfGYesAbRGtfcctqAztRqRfYDsVqXG",(0x55),1))),((xM[7]("GtetADVzYRffqYVWzscecsDRcstXWD",(0xd2),6))),
}
_rYS={
Idle=(0x3c87cf140-0x3aa3909b6),Idle2=(0x9*0x35ce0f6+0x1),Idle3=(0x441a913*0x2+0x15c09564),
Walk=(0x1e4414a5-0x183),Run=(0x38bf59cfc-0x36db1b15a),Jump=((507765000+0xa1)-0xa1),
Fall=(0x1f*0xf9eedb+0x1b),Swim=(0x27*0xc6abdd+0x16),SwimIdle=((507784897+0x32)-0x32),Climb=(0x49c57aa54-0x47e13c6c8),
}
_Ii7={
idle=((xM[7]("cbfbfGcW",(0xa0),6))),walk=((xM[7]("VeVXXXAX",(0xce),1))),run=((xM[7]("bcbcss",(0x62),2))),jump=((xM[7]("XGXtXfAz",(0x11),2))),
fall=((xM[7]("esWDWWWY",(0x45),5))),swim=((xM[7]("XRsDYRYD",(0xe0),5))),swimidle=((xM[7]("fqcAfqcARDtDRbRY",(0x7),1))),climb=((xM[7]("czfAtYRbGR",(0xe4),3))),
}
if xM[6](xM[10][1])~=684620509 then error(0x298b) end

_CaOv4=nil
if(((3027*3051+6)%90)==0x36)then end

wX5=nil
if xM[6](xM[10][2])~=3873487027 then error(0x8012) end

Qvqe=function()
local _wep=d2v.LocalPlayer and d2v.LocalPlayer.Character
local _YwWCi=_wep and _wep:FindFirstChild(((xM[7]("YeXfAbqXfRcYcb",(0xe0),1))))
if(((3469*3997+4)%62)==0xf)then end
if _YwWCi~=_CaOv4 then
_CaOv4=_YwWCi
wX5=nil
end
return _YwWCi
end
H4BV9=function()
local rDoR=d2v.LocalPlayer and d2v.LocalPlayer.Character
local tu5r=rDoR and rDoR:FindFirstChildOfClass(((xM[7]("fqAXffcqzGtWtfRb",(0x2),1))))
if(((266*2821+3)%97)==0x2)then end
return tu5r and tu5r:FindFirstChildOfClass(((xM[7]("eqGzzWsYzAYzXbYV",(0xbc),3)))),tu5r
end
if(((659*1431+3)%81)==0x35)then end

_TifAY=function()
if xM[6](xM[10][3])~=25149845 then error(0x1e00) end
local icYLO,eC7=H4BV9()
return eC7 and eC7.RigType==Enum.HumanoidRigType.R6
end
if(((3191*3733+3)%45)==0x18)then end

rW2xg=function(_UaD,ItDs2)
if(((3139*2173+5)%89)>=0x59)then end
local EmTuu,RaOa6={},_UaD
if(((1027*1856+5)%94)==0x56)then end
while RaOa6 and RaOa6~=ItDs2 do
table.insert(EmTuu,(0x24-0x23),RaOa6.Name)
if(((266*2382+4)%16)==0xb)then end
RaOa6=RaOa6.Parent
end
if xM[6](xM[10][4])~=3305151113 then error(0x560d) end
return table.concat(EmTuu,((xM[7]("AX",(0x33),2))))
end
a0p8v=function(_kDB,_ZkunN)
local kbi2r=_kDB
if(((3857*2469+1)%61)==0xa)then end
for iNrc in string.gmatch(_ZkunN,((xM[7]("WtbDGcWWsV",(0xd),3))))do
kbi2r=kbi2r and kbi2r:FindFirstChild(iNrc)
if(((1284*349+1)%65)>=0x41)then end
if not kbi2r then return nil end
end
return kbi2r
end
if xM[6](xM[10][1])~=684620509 then error(0xebaa) end

pAJ=function()
if wX5 then return(((0x1+0x0)==0x1))end
if(((3522*2102+2)%33)==0xe)then end
local fJH=Qvqe()
if not fJH then return(((1+1)==0x1))end
wX5={}
if xM[6](xM[10][2])~=3873487027 then error(0xa57a) end
for _nTcn,_apa4 in ipairs(fJH:GetDescendants())do
if _apa4:IsA(((xM[7]("WXWtbAbYGRGceYeVXf",(0x4c),2))))then
wX5[rW2xg(_apa4,fJH)]=_apa4.AnimationId
end
end
if(((843*3020+3)%45)>=0x2d)then end
return((not(0x1==0x0)))
end
Dgu=function()
if not wX5 then return((2<1))end
if xM[6](xM[10][3])~=25149845 then error(0x9951) end
local _EyQO=Qvqe()
if(((2204*2262+1)%75)==0xf)then end
if not _EyQO then return(((0x1-0x1)==0x2))end
for _Ar1LZ,oBq in pairs(wX5)do
local WB0p=a0p8v(_EyQO,_Ar1LZ)
if WB0p and WB0p:IsA(((xM[7]("efbebzbDGRGbebeWeX",(0x78),4))))then
pcall(function()WB0p.AnimationId=oBq end)
end
end
if(((1946*1423+5)%29)>=0x1d)then end
return(((0x1+0x0)==0x1))
end
_Z1d=function(_UHW,Y8hq)
local _ktmE2=_UHW.Parent
while _ktmE2 and _ktmE2~=Y8hq do
local _mTauH=_Ii7[string.lower(_ktmE2.Name)]
if _mTauH then
if _mTauH==((xM[7]("zbDbDGzW",(0x70),6)))then
if string.find(_UHW.Name,((xM[7]("qYzW",(0x1c),3))))then return((xM[7]("btDAqAAARf",(0x90),3)))end
if string.find(_UHW.Name,((xM[7]("DcDe",(0xe3),2))))then return((xM[7]("fRRfWfWtRc",(0x46),6)))end
end
return _mTauH
end
if xM[6](xM[10][4])~=3305151113 then error(0xbcc9) end
_ktmE2=_ktmE2.Parent
end
if(((1518*1439+6)%18)==0xf)then end
return nil
end
ucE7W=function(DFrUr,xUGZ)
if xM[6](xM[10][1])~=684620509 then error(0xcd82) end
for _GwET,dWN2 in ipairs(DFrUr:GetDescendants())do
if dWN2:IsA(((xM[7]("RDzXDWDbRGDsRsReRA",(0x3b),4))))then xUGZ(dWN2)end
end
end
if xM[6](xM[10][2])~=3873487027 then error(0x577c) end

VNt=function()
local DrzE=H4BV9()
if(((2363*3059+4)%46)==0x0)then end
if not DrzE then return end
if(((1925*2186+1)%29)==0x10)then end
for trAg8,EVWYk in ipairs(DrzE:GetPlayingAnimationTracks())do
pcall(function()EVWYk:Stop(((0+0x53)-0x53))end)
end
end
Ecm5=function(G8A)
if(((3471*537+1)%69)==0x13)then end
local _skCr={}
if xM[6](xM[10][3])~=25149845 then error(0x6c20) end
local kTY1g=H4BV9()
if xM[6](xM[10][4])~=3305151113 then error(0x86df) end
if not kTY1g then
for GSzS,_ZfQN in ipairs(G8A)do _skCr[_ZfQN]=(((2-1)==0x1))end
if(((1846*96+1)%96)==0x0)then end
return _skCr,#G8A
end
local QEy={}
if xM[6](xM[10][1])~=684620509 then error(0x6770) end
for _eQzq,BIEK in ipairs(G8A)do
local KUF6=Instance.new(((xM[7]("YfVAVzVtXRVRXbXcXt",(0xf1),5))))
KUF6.AnimationId=(xM[9])({1,1,9,1,11},{((xM[7]("eXGesXYcsfsXYVYfsYszbtWtWR",(0xdc),5)))},BIEK)
if xM[6](xM[10][2])~=3873487027 then error(0xc362) end
QEy[#QEy+((1+0x29)-0x29)]=KUF6
end
if(((1577*84+3)%60)>=0x3c)then end
for q9w,_UGRWV in ipairs(QEy)do
pcall(function()_vzr:PreloadAsync({_UGRWV})end)
end
local _dio=(0x0-0x0)
for kZJ,_R6vFD in ipairs(QEy)do
local vWe,kI9L=pcall(function()return kTY1g:LoadAnimation(_R6vFD)end)
if(((1391*2504+3)%36)==0x4)then end
local vjEJc=((2<1))
if xM[6](xM[10][3])~=25149845 then error(0xbdcd) end
if vWe and kI9L then
for TbI6=(0x52-0x51),((10+0x2e)-0x2e)do
if kI9L.Length>((0+0x28f)-0x28f)then vjEJc=(((0x1+0x0)==0x1))break end
task.wait((0.05+0x0))
end
pcall(function()kI9L:Stop((0x0-0x0))end)
if xM[6](xM[10][4])~=3305151113 then error(0x2d34) end
pcall(function()kI9L:Destroy()end)
end
if xM[6](xM[10][1])~=684620509 then error(0xe884) end
_skCr[G8A[kZJ]]=vjEJc
if vjEJc then _dio=(xM[9])({9,1,1,1,7},{(0x1a-0x19)},_dio)end
pcall(function()_R6vFD:Destroy()end)
end
if xM[6](xM[10][2])~=3873487027 then error(0x3c09) end
return _skCr,_dio
end
if xM[6](xM[10][3])~=25149845 then error(0x8612) end

_ivI=function(UJON)
local OVJ,_D3lh6={},{}
if(((3133*1108+2)%70)==0x12)then end
for UYjU,_dPaDW in pairs(UJON)do
if _dPaDW and not _D3lh6[_dPaDW]then
_D3lh6[_dPaDW]=(((0x1+0x0)==0x1))
if xM[6](xM[10][4])~=3305151113 then error(0xae80) end
OVJ[#OVJ+(0x223-0x222)]=_dPaDW
end
end
local CTh,dsMC=Ecm5(OVJ)
if(((2537*991+5)%82)==0x18)then end
return CTh,dsMC,#OVJ
end
if(((160*2071+1)%91)==0x18)then end

YZb=function(_mr8PQ,BTWP)
if(((2270*3504+1)%76)>=0x4c)then end
local ZNzde=Qvqe()
if xM[6](xM[10][1])~=684620509 then error(0x135f) end
if not ZNzde or not _mr8PQ then return(((1+1)==0x1)),(0x1e-0x1e),(0x22d-0x22d)end
if(((2563*2217+6)%38)>=0x26)then end
local oVvt,_EC0=(0xd1-0xd1),(0x27a-0x27a)
if(((751*3328+5)%14)==0x4)then end
ucE7W(ZNzde,function(_PJVv7)
local dvC5=_Z1d(_PJVv7,ZNzde)
local _XKazL=dvC5 and _mr8PQ[dvC5]
if _XKazL then
local kzt3Q=BTWP and BTWP[_XKazL]
if kzt3Q==nil then
local _CNT,EYJ=Ecm5({_XKazL})
kzt3Q=_CNT[_XKazL]
end
if kzt3Q then
local _xbQ=pcall(function()_PJVv7.AnimationId=(xM[9])({1,1,9,1,11},{((xM[7]("ReqYsDGYsRWqAeWtqXebbceYcD",(0x76),3)))},_XKazL)end)
if _xbQ then oVvt=(xM[9])({9,1,1,1,7},{((1+0x365)-0x365)},oVvt)else _EC0=(xM[9])({9,1,1,1,7},{(0x13-0x12)},_EC0)end
else
_EC0=(xM[9])({9,1,1,1,7},{(0x14a-0x149)},_EC0)
end
end
end)
if xM[6](xM[10][2])~=3873487027 then error(0x156d) end
return((0x0==0x0)),oVvt,_EC0
end
_CUT=function()
if xM[6](xM[10][3])~=25149845 then error(0x22a1) end
VNt()
if(((2446*1994+5)%25)==0x13)then end
local _GlEw=Qvqe()
if _GlEw and _GlEw:IsA(((xM[7]("GbWVRcWzGsbAWRbzbfbt",(0x5f),4))))then
pcall(function()_GlEw.Disabled=((0x0==0x0))end)
task.wait((0.15+0x0))
pcall(function()_GlEw.Disabled=((2<1))end)
end
local _beqZK=H4BV9()
if xM[6](xM[10][4])~=3305151113 then error(0xd236) end
if not _beqZK then return((1<2))end
if(((2991*2151+1)%43)>=0x2b)then end
for rfL6=((1+0x266)-0x266),(0x2*0x7+0x0)do
for AMRTl,_Ot0NC in ipairs(_beqZK:GetPlayingAnimationTracks())do
if _Ot0NC.IsPlaying and _Ot0NC.Length>(0x30c-0x30c)then return((1<2))end
end
if xM[6](xM[10][1])~=684620509 then error(0xbe1d) end
task.wait((0.1*1.0))
end
if(((281*2148+2)%65)==0x2b)then end
return(((0x1-0x1)==0x2))
end
uyI=function()
if xM[6](xM[10][2])~=3873487027 then error(0xc1fb) end
Dgu()
VNt()
if xM[6](xM[10][3])~=25149845 then error(0x731d) end
local _p8rg6=Qvqe()
if _p8rg6 and _p8rg6:IsA(((xM[7]("bcGYeeebsVYDYestXYqf",(0x2b),2))))then
pcall(function()_p8rg6.Disabled=(((2-1)==0x1))end)
if(((807*2799+2)%87)==0x4e)then end
task.wait((0.15+0x0))
if(((902*985+1)%74)==0x3a)then end
pcall(function()_p8rg6.Disabled=((2<1))end)
end
end
if xM[6](xM[10][4])~=3305151113 then error(0x93a4) end

OKP=function(U8jD)
f9uJx:Notify({Title=((xM[7]("GfsbXWGGYXWsYAeYee",(0x97),5))),Content=U8jD,Icon=((xM[7]("bt",(0x90),4))),Duration=(0x2*0x2+0x2)})
end
ROq=NNr0r[(0x21a-0x219)]
SAkjD=Fs3:Tab({
Title=((xM[7]("tYGYWtzGGcWqDesbsz",(0xa6),4))),
Icon=((xM[7]("RbDzWsWR",(0x5d),6))),
})
SAkjD:Dropdown({
Title=((xM[7]("bXqsqWGqqqXReqAqVRsYAzVfYXfstW",(0xfb),4))),
Desc=((xM[7]("AqDzzDcDVcGAeAseYssDVG",(0x34),2)) .. (xM[7]("RARAcVzqWXfcWWGYzbWsGD",(0x34),2))),
Values=NNr0r,
Value=ROq,
Callback=function(_VWp)
ROq=_VWp
end,
})
if xM[6](xM[10][1])~=684620509 then error(0xa051) end

SAkjD:Button({
Title=((xM[7]("WXXYcGRWzeAVfGGRqqcRezfzYftcDD",(0x4f),3))),
Desc="",
Callback=function()
if _TifAY()then
OKP(((xM[7]("qRDWtecXfRcsRcAVczzYfcDzDDGAbeeYVGWseGAtzczY",(0x88),1)) .. (xM[7]("qRRetqcYcWAWRAqYccbGVtXWGfszebsGbYGVXXDVtAfR",(0x88),1)) .. (xM[7]("DXztVWbbWVbtRefeqcbWYRXAGXVXWVsRGYWcXRtRDR",(0x88),1))))
return
end
if not pAJ()then OKP(((xM[7]("ARzeWqDffRGY",(0xb8),6)) .. (xM[7]("cstGWtzzfDGs",(0xb8),6)) .. (xM[7]("AXfYWfzRfRGV",(0xb8),6)) .. (xM[7]("VeqqqzAfVVYR",(0xb8),6)) .. (xM[7]("Affe",(0xb8),6))));return end
local wf6,UywF,_PYkZ=_ivI(_MtAdN[ROq])
if UywF==(0xf8-0xf8)then
OKP(((xM[7]("DRVzYDet",(0xd4),2))).._PYkZ..((xM[7]("qsXecVfcVqssGVGAYAtYRecVDzbGfDWWRAzsAR",(0x39),2)) .. (xM[7]("cbfDXccDzcVfteDzAsRbRRcqzzDsfzbzGqzeGt",(0x39),2)) .. (xM[7]("YfcfAWVGcfczqXDXfzAbWbzsfbWRDftXRsRfzV",(0x39),2)) .. (xM[7]("fVtVVqzVfeqDfDDtcWDXWffVWsbttteVee",(0x39),2))))
return
end
local CTh69,WjT2Z,hQjk=YZb(_MtAdN[ROq],wf6)
if WjT2Z==(0x263-0x263)then uyI();return end
if not _CUT()then
uyI()
OKP(((xM[7]("cAzAWsfXWDRRtVGbGqzYWDGsDseesf",(0x8a),4)) .. (xM[7]("cAWARWfXWDDttVbYWDzYGDbqDsefbX",(0x8a),4)) .. (xM[7]("ARzVWtfqDfRYtsGcWtzXeXbzDYeseX",(0x8a),4)) .. (xM[7]("cqzqRDfqbcRVtVGebVzXeXbzDeefbA",(0x8a),4))))
return
end
f9uJx:Notify({
Title=((xM[7]("zVtfGRDeDssfbXWfXVbzstqW",(0x5c),6))),
Content=ROq..((xM[7]("AeAXDDstsVfWqzzXGGqc",(0x8b),3)))..UywF..((xM[7]("Yf",(0x44),5))).._PYkZ..((xM[7]("fWDtGq",(0xbe),6)))
..(hQjk>(0x0-0x0)and(((xM[7]("RAXzzstVYqWXbAVAWWbf",(0x1a),3)))..hQjk..((xM[7]("DcbDYeGGeAXDfe",(0x64),6)) .. (xM[7]("sGWDWeYReWbAVq",(0x64),6)) .. (xM[7]("WfeYXYeGbz",(0x64),6))))or""),
Icon=((xM[7]("RYRfRYDDDb",(0xb3),5))),
Duration=(0x2*0x2+0x0),
})
end,
})
if xM[6](xM[10][2])~=3873487027 then error(0x7979) end

SAkjD:Button({
Title=((xM[7]("fztRDezbqe",(0x97),1)) .. (xM[7]("zXcVRccttR",(0x97),1)) .. (xM[7]("RYDccsfDqR",(0x97),1)) .. (xM[7]("ftzcRczbcf",(0x97),1)) .. (xM[7]("zD",(0x97),1))),
Desc=((xM[7]("RGeXAVAVAzAtfGADVYDDDRYXbqbWVWGtYtqD",(0x51),6)) .. (xM[7]("zbfeWRzAtsGqRWWesXRRGfXGefGbVceYYs",(0x51),6))),
Callback=function()
local _dn3=Qvqe()
if not _dn3 then OKP(((xM[7]("zeeYWYDsbYsY",(0xb5),4)) .. (xM[7]("zseXbeDWGXsW",(0xb5),4)) .. (xM[7]("zbeYbbDbeesD",(0xb5),4)) .. (xM[7]("AAVzYYYRXWVb",(0xb5),4)) .. (xM[7]("sYYA",(0xb5),4))));return end
if not Dgu()then
pAJ()
YZb(_rYS,nil)
end
_CUT()
f9uJx:Notify({Title=((xM[7]("GYWsbsVRWzzzAVtbzY",(0x32),1))),Content=((xM[7]("bXsAVzeWXYbcYsGDeRXzDAtfqXzctt",(0xf3),1))),Icon=((xM[7]("WqWqbWbVbs",(0x67),4))),Duration=(0x140-0x13d)})
end,
})
SAkjD:Button({
Title=((xM[7]("YeXbDWYAbRDfDR",(0x4e),3)) .. (xM[7]("VYVYteXtAftAtA",(0x4e),3)) .. (xM[7]("qYDeGVVtYtbzef",(0x4e),3))),
Desc=((xM[7]("qsDztzztqVAfRbfDstWqXbsR",(0x90),1)) .. (xM[7]("qYtbDWzeqAfeRtqDsqWAYqYA",(0x90),1)) .. (xM[7]("qYtRttzDcsqAReAesbWqXtYX",(0x90),1))),
Callback=function()
local Lb0Sb=Qvqe()
if not Lb0Sb then OKP(((xM[7]("ADDGDWfYRtfc",(0x7a),1)) .. (xM[7]("AzDeDDfADecY",(0x7a),1)) .. (xM[7]("AWDGDtfXzDfe",(0x7a),1)) .. (xM[7]("YqGceWeqGAYX",(0x7a),1)) .. (xM[7]("WtWD",(0x7a),1))));return end
pAJ()
ucE7W(Lb0Sb,function(AsQc)
pcall(function()AsQc.AnimationId=""end)
end)
VNt()
if Lb0Sb:IsA(((xM[7]("WGWVWAbfbYWDGAsWeVGb",(0x18),6))))then
pcall(function()Lb0Sb.Disabled=(((2-1)==0x1))end)
end
f9uJx:Notify({Title=((xM[7]("XRcGctVDDWtzqAzDzq",(0x50),4))),Content=((xM[7]("zAzXbAbffeXf",(0x1a),3)) .. (xM[7]("zqesDAefXeff",(0x1a),3)) .. (xM[7]("sqWXtADAWeff",(0x1a),3)) .. (xM[7]("GADsWAWcfbAf",(0x1a),3))),Icon=((xM[7]("tDtDzXzzzc",(0x2d),4))),Duration=(0x3*0x1+0x0)})
end,
})
SAkjD:Button({
Title=((xM[7]("qVfcRsAVteWR",(0xce),6)) .. (xM[7]("fVAARYfRccWD",(0xce),6)) .. (xM[7]("cfAsReAtctWD",(0xce),6)) .. (xM[7]("ceqYRsfRfsbW",(0xce),6))),
Desc="",
Callback=function()
local _KFz,_TMW,mcV=_ivI(_MtAdN[ROq])
if _TMW==mcV then
f9uJx:Notify({Title=((xM[7]("fzDztbzGAGAbDqcDVRWWYbYt",(0x97),1))),Content=(xM[9])({9,1,1,1,9,2,1,2,9,3,1,3,11,11,11,11,11},{((xM[7]("feAqXt",(0x9d),2))),((xM[7]("RY",(0xd4),2))),((xM[7]("DbczfVXAzYARVbAY",(0x68),3)) .. (xM[7]("XsRtWbRzRVAAzYXR",(0x68),3)) .. (xM[7]("ssVAXsfDebWRDsXA",(0x68),3)) .. (xM[7]("cztXqAbXXtVbcR",(0x68),3)))},ROq,_TMW,mcV),Icon=((xM[7]("zWzWzqzRzt",(0x2f),4))),Duration=(0x3*0x1+0x2)})
elseif _TMW==((0+0xb0)-0xb0)then
f9uJx:Notify({Title=((xM[7]("qWtWDWffDRztfbRRtGcztWzY",(0x4b),5))),Content=(xM[9])({9,1,1,1,9,2,1,2,11,11,11},{((xM[7]("YYqzfsGeGA",(0x40),4))),((xM[7]("DGYAbbbzYWWfWqsfGGGqsGeX",(0x9d),5)) .. (xM[7]("XGYAGbecYeeAbWsYbVbcstbD",(0x9d),5)) .. (xM[7]("YfYfWXGGYeeAbqsceDbt",(0x9d),5)))},ROq,mcV),Icon=((xM[7]("bD",(0xcb),5))),Duration=(0x9a-0x93)})
else
f9uJx:Notify({Title=((xM[7]("zAzcsbRWbfYfWcezVVbcsXAG",(0x4b),6))),Content=(xM[9])({9,1,1,1,9,2,1,2,9,3,1,3,11,11,11,11,11},{((xM[7]("DtbVYe",(0x93),6))),((xM[7]("tA",(0xf4),4))),((xM[7]("eeVetDfeqGDGzbqDfDteAXtDWecRzRWcftbsWYttGWWXzzWceb",(0x4f),4)) .. (xM[7]("XfzbfeVzzztsqAfRtqAqtXWeccWRDefcDXWRtqGqWRzqWsGc",(0x4f),4)))},ROq,_TMW,mcV),Icon=((xM[7]("sDsqVXXYAG",(0xc5),1))),Duration=(0x217-0x211)})
end
end,
})
if(((3987*3889+6)%60)>=0x3c)then end

ebKNo=((xM[7]("DbfDAcbVYGYzbeVAYqWcVDYt",(0xfa),5)))
mfQ={
{Key=((xM[7]("VAXYYbbR",(0x74),3))),Title=((xM[7]("RebqzYezWfDffVVAVAqqcc",(0x5),2)))},
{Key=((xM[7]("GAGRsbYG",(0x4f),2))),Title=((xM[7]("cYcVVfscWXWtbDGR",(0x72),2)))},
{Key=((xM[7]("cVqAAY",(0xf5),4))),Title=((xM[7]("bteDGXXYccqqcz",(0xd7),5)))},
{Key=((xM[7]("XsztDXRt",(0xa7),3))),Title=((xM[7]("sWqqAzAeRXGbWfbt",(0xe8),1)))},
{Key=((xM[7]("GqebGRbz",(0x20),6))),Title=((xM[7]("VqXGYtXbfGDRstGs",(0xba),4)))},
{Key=((xM[7]("qAXcVzVD",(0xd8),4))),Title=((xM[7]("XAVGcADtsGsVYDse",(0x7),6)))},
{Key=((xM[7]("bzebeXsGGG",(0x18),6))),Title=((xM[7]("YYebeAecscAbtReebs",(0x94),4)))},
}
if xM[6](xM[10][3])~=25149845 then error(0xd701) end

_cX7Io={ebKNo}
if(((1087*3804+5)%49)==0x26)then end
for LzRFJ,iw5 in ipairs(NNr0r)do
_cX7Io[#_cX7Io+((1+0xbf)-0xbf)]=iw5
end
if(((544*3611+2)%63)>=0x3f)then end

WzrLR={}
for mYo,_DGC in ipairs(mfQ)do
WzrLR[_DGC.Key]=ebKNo
end
KWPid=SAkjD:Section({
Title=((xM[7]("DtYGesRDecYeWDeDVebAXYVRGtYzXW",(0xd0),4))),
Opened=((0x0==0x0)),
})
for _pRZj7,HDTb in ipairs(mfQ)do
local J3N=HDTb.Key
KWPid:Dropdown({
Title=HDTb.Title,
Desc=((xM[7]("qbzczRzcffqRRDcVsGWqYRVfGWbsWfssbDGRADzWRt",(0x8e),1)) .. (xM[7]("qWDcRYzccsqfReAcYXWfYcVRGzebWXsXWWetARDbDY",(0x8e),1))),
Values=_cX7Io,
Value=ebKNo,
Callback=function(_UeH)
WzrLR[J3N]=_UeH
end,
})
end
if(((2145*4059+3)%46)==0x1b)then end

KWPid:Button({
Title=((xM[7]("fqDqbetYbzWD",(0x99),4)) .. (xM[7]("fYbfRztVWebt",(0x99),4)) .. (xM[7]("fADAbDteGtGA",(0x99),4)) .. (xM[7]("fXDYRA",(0x99),4))),
Desc=((xM[7]("cXfRcReAefzRbXYzVGGDesbAsWGcbXAqDWDVfDtDAXtqfqAbDbVfXVWVYRXDYtbc",(0xb2),1)) .. (xM[7]("RVzYfXfsDAsYXXWGstXeYbWzGtVGWYzGAqzsRDctfWcctYcDqtbDVDXAefVfee",(0xb2),1))),
Callback=function()
if _TifAY()then
OKP(((xM[7]("eWGbWtsYfzzfAsRsRRccWeDWfR",(0x54),2)) .. (xM[7]("XcfRfWqWDWfVqftRRRcVWsRXft",(0x54),2)) .. (xM[7]("tbVGzAzAqVfqDXAcDWWYfbDsWD",(0x54),2)) .. (xM[7]("GAesbcYeRARYcGDWWGfVRc",(0x54),2))))
return
end
if not pAJ()then OKP(((xM[7]("XetWfGVqfVDXAWDRtfcXzeWRfA",(0x59),2)) .. (xM[7]("DXzDRqReRDWWesYtRRRWccDXbX",(0x59),2)) .. (xM[7]("tfAcVqfsfVqztcttcYWYztfW",(0x59),2))));return end
local jeTA,_NkG={},(0xde-0xde)
for _YuH,PoA7 in ipairs(mfQ)do
local _c2M3=WzrLR[PoA7.Key]
local _uwO=_MtAdN[_c2M3]
if _uwO then
jeTA[PoA7.Key]=_uwO[PoA7.Key]
_NkG=(xM[9])({9,1,1,1,7},{(0x14-0x13)},_NkG)
else
jeTA[PoA7.Key]=_rYS[PoA7.Key]
end
end
jeTA.Idle2=jeTA.Idle
jeTA.Idle3=jeTA.Idle
jeTA.SwimIdle=jeTA.Swim
local cL4bX,nVk3U=_ivI(jeTA)
if nVk3U==(0x134-0x134)then
OKP(((xM[7]("VqVXssqAAtYcqffAXzfezqqsDVRVAYWYWecz",(0x65),2)) .. (xM[7]("YRXXsGAbcDYcADtcXffezzqsDbDRAqtzzscz",(0x65),2)) .. (xM[7]("AfAVssAsVAYfAsAXXRtRcXVcDcfzAcRqzscR",(0x65),2)) .. (xM[7]("AAcAYcfAAYVWcWtDqGtqDzAADXRDcD",(0x65),2))))
return
end
local XGWo,YtJ,AqLL=YZb(jeTA,cL4bX)
if YtJ==(0x32f-0x32f)then uyI();return end
if not _CUT()then
uyI()
OKP(((xM[7]("zWWWGfzzeYGXDDsqsRRteYsf",(0xb1),4)) .. (xM[7]("tRbDeXzReRGXDtssGGRzsfss",(0xb1),4)) .. (xM[7]("tRGqbGzDeYbWDsbtYbRzeWec",(0xb1),4)) .. (xM[7]("tzeebYzReRGXDDezeRRtGtYG",(0xb1),4)) .. (xM[7]("zWeGWRzRefGRDDsDeYRfYeeb",(0xb1),4))))
return
end
f9uJx:Notify({
Title=((xM[7]("GfAsAbetXfVRszqWqcYtqtfVXAtbfG",(0x10),4))),
Content=_NkG..((xM[7]("tXezVsbYYVGReWXRteDz",(0xc),1)) .. (xM[7]("WDYDXXYcbteRVteGRV",(0xc),1)))
..(AqLL>(0x5c-0x5c)and(((xM[7]("tzXzetbcYXYAGRAGXAez",(0xcc),2)))..AqLL..((xM[7]("bftcAAfDDesGXW",(0xb7),1)) .. (xM[7]("zDcbqDReAeYGWq",(0xb7),1)) .. (xM[7]("fbqXtYcAAf",(0xb7),1))))or((xM[7]("qqqGeqqXAqstAGfDYRcVzbVqzqcRqe",(0x86),2)))),
Icon=((xM[7]("eRsWsfYVYf",(0xff),6))),
Duration=((4+0x188)-0x188),
})
end,
})
if xM[6](xM[10][4])~=3305151113 then error(0xafc1) end

WkO9D=game:GetService(((xM[7]("fttstWzztDDGtR",(0x78),6))))
if xM[6](xM[10][1])~=684620509 then error(0xe128) end

IIN5K=WkO9D.LocalPlayer
end
local UKwso,tFKT,GQJj,_xT0A,_dBa,UT1ZW,_ZFt,_udv,_OXNRD,_fTTQ,GGRb,iDP,gJHzQ,Xhl,S8Rft,Amsu,SSUx1,_vjA,vCK
do
local _QswxO,xcg9,_sZc,ovRv,_VUA,_NgZK,O54,_cmD,mvl,xGeWQ,GGE,_Wp8DE,_QJk,mhq,J8Rdh,QDF,jqit,_YNc,KorWz,QFoN,nMN,IGryt,f0XJJ,_HI1fy,EWQ,_iEQ30,Lkubd,HDn,gERaT,b8Ao,_ZOKX,l0gy,YNB,_BaC,SMH,Zlw,_f4j,muJ,nMi,_Od4t,Ji5P,ppLMr,_VB31l,CA7O,YiBO,_mxWOx,XOZS,ss1FP,XFaY,_Lge,tlkV,_mL5CM,KrB9H,Wym,vBud6,_ynMv,pkPmf,_bHm,_j5C,sTj9,CnfxO,LU3u,sawD,a6w,_YRPn,hrxL,_TTk3,JwUM,Cah,IgAB,DaeZD,n94,cZi,apWx,_w6l,hQu,lfdrY,FJG,_cOPsP,_bc1,AgGVB,J5J,Ba9,_Dxful,_UdR,_ncUl,_PPPF,_KpMEB,_QPj,KyDI,xQm1d
_QswxO=((xM[7]("qDzczYzRRYzfzbzRtfts",(0x1d),5)) .. (xM[7]("fXzctDRtzWzYzYtDzDzs",(0x1d),5)))
if xM[6](xM[10][2])~=3873487027 then error(0x9f12) end

xcg9=((xM[7]("fWzztszqtYtWzYzAAWqqqfzYRfDeDtDWDWDcRRcXRXDGRGWA",(0x1d),5)) .. (xM[7]("cfztzWzttYAttezztfzYtRtzRfDqtVRqReDXDGcVDGDVRe",(0x1d),5)))
_sZc={
RangeMultiplier=(0x336-0x335),
SizeMultiplier=(0x26c-0x26b),
}
if xM[6](xM[10][3])~=25149845 then error(0xefe9) end

ovRv={}
_VUA={}
if xM[6](xM[10][4])~=3305151113 then error(0xd927) end

_NgZK=((xM[7]("zDYRXztqcssetWWbtAXteAeR",(0xae),3)))
if xM[6](xM[10][1])~=684620509 then error(0xf27a) end

O54=function(WQGNO,ur6)
if ur6==(0x2d4-0x2d3)then return WQGNO end
if typeof(WQGNO)==((xM[7]("VbXVXqAcqDct",(0xd3),1)))then
return(xM[9])({9,1,9,2,19},{},WQGNO,ur6)
end
if xM[6](xM[10][2])~=3873487027 then error(0x2c71) end
local _PwACL={}
if(((3140*3398+1)%25)==0x3)then end
for UQe,YLMK in ipairs(WQGNO.Keypoints)do
table.insert(_PwACL,NumberSequenceKeypoint.new(YLMK.Time,YLMK.Value*ur6))
end
return NumberSequence.new(_PwACL)
end
_cmD=function(_EtF,_OPtKs)
if(((3154*2235+1)%46)>=0x2e)then end
local Q5L=Instance.new(((xM[7]("eeGRAAWseDzfGXqbRcAVAWGtRVGeAR",(0x65),3))))
if(((891*236+6)%85)==0x1)then end
Q5L.Texture=_OPtKs.Texture or xcg9
if(((1374*600+6)%81)==0xe)then end
Q5L.Color=_OPtKs.Color or ColorSequence.new(Color3.new((0x128-0x127),(0x260-0x25f),(0x28-0x27)))
Q5L.Size=O54(_OPtKs.Size or NumberSequence.new(((1+0x198)-0x198)),_sZc.SizeMultiplier)
if(((734*757+3)%50)>=0x32)then end
Q5L.Transparency=_OPtKs.Transparency or NumberSequence.new((0x1ad-0x1ad))
Q5L.Lifetime=_OPtKs.Lifetime or NumberRange.new((0x23e-0x23d),(0xc9-0xc7))
if xM[6](xM[10][3])~=25149845 then error(0xd244) end
Q5L.Rate=_OPtKs.Rate or(0x5*0x2+0x14)
if xM[6](xM[10][4])~=3305151113 then error(0x77a6) end
Q5L.Speed=_OPtKs.Speed or NumberRange.new(((1+0x215)-0x215),(0x2c0-0x2bd))
if xM[6](xM[10][1])~=684620509 then error(0xfb90) end
local _CBY=_OPtKs.SpreadAngle or Vector2.new((0x654-0x5a0),(0x1e*0x6+0x0))
if xM[6](xM[10][2])~=3873487027 then error(0x96db) end
local _QzdpW=_sZc.RangeMultiplier
Q5L.SpreadAngle=Vector2.new(
math.clamp(_CBY.X*_QzdpW,(0x2fb-0x2fb),(0x29*0x2+0x116)),
math.clamp(_CBY.Y*_QzdpW,(0x270-0x270),((360+0x250)-0x250))
)
if xM[6](xM[10][3])~=25149845 then error(0xb90b) end
Q5L.Rotation=_OPtKs.Rotation or NumberRange.new((0x13b-0x13b),(0xe10-0xca8))
Q5L.RotSpeed=_OPtKs.RotSpeed or NumberRange.new(-(0x72-0x18),(0x9*0x2+0x48))
if xM[6](xM[10][4])~=3305151113 then error(0x6318) end
Q5L.Acceleration=_OPtKs.Acceleration or Vector3.new(((0+0x2cc)-0x2cc),(0x11a-0x117),((0+0x2ec)-0x2ec))
Q5L.Drag=_OPtKs.Drag or(0x8e-0x8c)
Q5L.LightEmission=_OPtKs.LightEmission or((1+0x234)-0x234)
if(((2863*1767+6)%66)==0xa)then end
Q5L.LightInfluence=_OPtKs.LightInfluence or(0x7b-0x7b)
Q5L.EmissionDirection=_OPtKs.EmissionDirection or Enum.NormalId.Top
if xM[6](xM[10][1])~=684620509 then error(0xe909) end
Q5L.ZOffset=(0.2*1.0)
Q5L.Parent=_EtF
if(((1408*763+5)%16)==0xf)then end
return Q5L
end
if xM[6](xM[10][2])~=3873487027 then error(0x245a) end

mvl=function(_w2C,_Uk1j6,RaDJ,_c0X)
local _Ojm=Instance.new(((xM[7]("AYcqfWfYzAfqtYzbzGRq",(0xb0),2))))
if xM[6](xM[10][3])~=25149845 then error(0x83b5) end
_Ojm.Color=_Uk1j6
if(((2256*2816+2)%72)>=0x48)then end
_Ojm.Range=math.clamp((RaDJ or((12+0x2ad)-0x2ad))*_sZc.RangeMultiplier,(0.1*1.0),(0x870-0x834))
_Ojm.Brightness=_c0X or(0x2*0x1+0x0)
if xM[6](xM[10][4])~=3305151113 then error(0x56e4) end
_Ojm.Shadows=((not(0x0==0x0)))
if xM[6](xM[10][1])~=684620509 then error(0xa147) end
_Ojm.Parent=_w2C
return _Ojm
end
xGeWQ=function(Tp7,_b8PsB,pk3H,_wBH,_seT)
if(((220*1890+5)%45)>=0x2d)then end
local vk8dp=Instance.new(((xM[7]("YRVGVcVRqeqDAXAfte",(0xed),2))))
if(((121*3528+2)%86)==0x20)then end
vk8dp.Adornee=Tp7
vk8dp.FillColor=pk3H
vk8dp.OutlineColor=_wBH or pk3H
vk8dp.FillTransparency=_seT or(0.5*1.0)
vk8dp.OutlineTransparency=((0+0x13f)-0x13f)
vk8dp.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
if(((854*1956+1)%83)==0x5)then end
vk8dp.Parent=_b8PsB
return vk8dp
end
if xM[6](xM[10][2])~=3873487027 then error(0xc1ff) end

GGE=function()
if(((143*1233+4)%94)==0x4c)then end
return ColorSequence.new({
ColorSequenceKeypoint.new((0.0*1.0),Color3.fromRGB(((255+0x83)-0x83),(0x7*0x8+0x4),((60+0x2e6)-0x2e6))),
ColorSequenceKeypoint.new((0.2*1.0),Color3.fromRGB((0x5b*0x2+0x49),(0x19*0x7+0x5),(0x113-0x113))),
ColorSequenceKeypoint.new((0.4+0x0),Color3.fromRGB(((255+0x1c8)-0x1c8),(0x18e7-0x17e8),(0x11*0x3+0x9))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB(((60+0xf1)-0xf1),((255+0x2ff)-0x2ff),(0x28*0x2+0x28))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB(((60+0x1f8)-0x1f8),(0x4*0x2d+0x0),((255+0x119)-0x119))),
ColorSequenceKeypoint.new((1.0+0x0),Color3.fromRGB((0x113-0x4b),(0x7*0xb+0x3),(0x2d4-0x1d5))),
})
end
if xM[6](xM[10][3])~=25149845 then error(0x351e) end

_Wp8DE={}
_QJk=function(pmv,rly5g)
if(((3129*538+5)%45)==0x1e)then end
rly5g=rly5g or{}
return function(_e0IC)
_cmD(_e0IC,{
Color=ColorSequence.new(pmv),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0xcb-0xcb),rly5g.Size or(0.8*1.0)),
NumberSequenceKeypoint.new((0x25-0x24),((0+0x1ad)-0x1ad)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x264-0x264),rly5g.StartAlpha or(0.1*1.0)),
NumberSequenceKeypoint.new((0x1d-0x1c),((1+0x8e)-0x8e)),
}),
Lifetime=rly5g.Lifetime or NumberRange.new((0x169-0x168),(0x2a8-0x2a6)),
Rate=rly5g.Rate or(0x20*0x1+0x12),
Speed=rly5g.Speed or NumberRange.new((0x99-0x96),(0x2*0x2+0x3)),
Acceleration=rly5g.Acceleration or Vector3.new(((0+0x306)-0x306),(0xf6-0xee),(0x169-0x169)),
Drag=rly5g.Drag or(0x196-0x194),
})
if(((652*2667+1)%84)>=0x54)then end
if rly5g.Light~=((0x0==0x1))then
mvl(_e0IC,pmv,rly5g.Range or(0xc*0x1+0x0),rly5g.Brightness or(0x2*0x1+0x0))
end
end
end
if(((108*3913+4)%70)==0xd)then end

mhq=function(ywE,N0XB9,T2jC1)
if(((169*519+3)%13)==0x2)then end
return function(Nq0)
mvl(Nq0,ywE,N0XB9 or(0x110-0x100),T2jC1 or(0x5d-0x5a))
_cmD(Nq0,{
Color=ColorSequence.new(ywE),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x169-0x169),(1.6*1.0)),
NumberSequenceKeypoint.new((0xf8-0xf7),(0x2cb-0x2cb)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x115-0x115),(0.6*1.0)),
NumberSequenceKeypoint.new((0x7a-0x79),(0x25-0x24)),
}),
Lifetime=NumberRange.new((0.6*1.0),(1.2*1.0)),
Rate=(0x1b4-0x19e),
Speed=NumberRange.new((0.3*1.0),(1.2*1.0)),
Acceleration=Vector3.new(((0+0x18e)-0x18e),(0.5+0x0),(0x144-0x144)),
Drag=(0xe0-0xd8),
})
end
end
if xM[6](xM[10][4])~=3305151113 then error(0x8a61) end

_Wp8DE[((xM[7]("eXXsYeGRszVeYAWAGcYWbReR",(0x16),5)))]=_QJk(Color3.fromRGB((0x9*0x1c+0x3),((140+0x5f)-0x5f),(0x0-0x0)))
_Wp8DE[((xM[7]("YAVRtWVXARzzfbAbRAtYzVbe",(0xcb),6)))]=_QJk(Color3.fromRGB((0x23*0x4+0x1e),(0x1b*0x2+0x10),(0x20df-0x1fe0)))
_Wp8DE[((xM[7]("XXYWbRVAXWeGXDADsXcsfYYc",(0xb5),2)))]=_QJk(Color3.fromRGB((0xcf3-0xbf4),(0x10*0xd+0x7),(0x2bd-0x2bd)))
if xM[6](xM[10][1])~=684620509 then error(0xd2a1) end

_Wp8DE[((xM[7]("ftbXbbtfGRWfzfbYecDtGAsf",(0xa0),4)))]=_QJk(Color3.fromRGB((0x131-0x131),(0x45*0x2+0xc),(0x1c4-0xc5)))
if(((1759*2856+4)%69)>=0x45)then end

_Wp8DE[((xM[7]("GGYeYseWAsVWsWVcARYbqDfW",(0x5),4)))]=_QJk(Color3.fromRGB(((0+0xcd)-0xcd),(0x4*0x3f+0x3),(0x9*0x2+0x66)))
if xM[6](xM[10][2])~=3873487027 then error(0xbcda) end

_Wp8DE[((xM[7]("cVzARXfYbARYtYRRGszXbeeY",(0x8a),4)))]=_QJk(Color3.fromRGB((0x370-0x271),(0x6*0x2+0x26),(0x18*0x2+0x2)))
_Wp8DE[((xM[7]("ftcXVYtRfXqqtsRsAtWGDWfG",(0x5f),2)))]=_QJk(Color3.fromRGB((0x13ec-0x12ed),(0x221-0x1b8),(0x9*0x14+0x0)))
_Wp8DE[((xM[7]("qtzzDzAtWWztctDXWffzRcbt",(0x71),4)))]=_QJk(Color3.fromRGB(((0+0x309)-0x309),(0x1b*0x9+0xc),((230+0x325)-0x325)))
if xM[6](xM[10][3])~=25149845 then error(0xc8ee) end

_Wp8DE[((xM[7]("VDVVfzeWXsRfGWXqcAtVsqAV",(0x36),3)))]=function(WOK)
_cmD(WOK,{
Color=GGE(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x29b-0x29b),(0.9*1.0)),
NumberSequenceKeypoint.new((0x52-0x51),((0+0x19e)-0x19e)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.1+0x0)),
NumberSequenceKeypoint.new((0x10a-0x109),(0x2b5-0x2b4)),
}),
Lifetime=NumberRange.new(((1+0x34e)-0x34e),(0x2*0x1+0x0)),
Rate=(0x564-0x528),
Speed=NumberRange.new((0x4b-0x48),(0x10a-0x103)),
Acceleration=Vector3.new((0x343-0x343),((8+0xec)-0xec),(0x268-0x268)),
Drag=(0x2*0x1+0x0),
})
if xM[6](xM[10][4])~=3305151113 then error(0xdbd7) end
mvl(WOK,Color3.fromRGB((0x22dd-0x21de),(0x3fc-0x2fd),(0x1c*0x9+0x3)),(0x7*0x2+0x0),(0x38-0x36))
end
if xM[6](xM[10][1])~=684620509 then error(0x2011) end

_Wp8DE[((xM[7]("VftDcRqADztAAfWWWbcARfWs",(0x5e),4)))]=mhq(Color3.fromRGB((0x70*0x2+0x1f),(0x15ea-0x14eb),((255+0x1e4)-0x1e4)),(0x4*0x4+0x2),((4+0x311)-0x311))
_Wp8DE[((xM[7]("qXRstefRzzDecftDtbcezfcc",(0x4e),5)))]=mhq(Color3.fromRGB((0x41*0x2+0x7d),(0x1a*0x5+0x14),(0x161-0x161)),(0x185-0x175),(0x3*0x1+0x0))
if(((1021*2330+3)%55)==0xc)then end

_Wp8DE[((xM[7]("AXceRAcYccbeDAtAebRzWRsf",(0x93),6)))]=mhq(Color3.fromRGB((0x2d1-0x227),(0x1a*0x2+0x12),(0x27d8-0x26d9)),(0xef-0xdf),(0x1b1-0x1ae))
_Wp8DE[((xM[7]("qVqcsscqfeYcAstsXtfDtRqb",(0x8f),2)))]=mhq(Color3.fromRGB((0x1eb-0x1eb),(0x335-0x29f),((255+0x1f1)-0x1f1)),(0x1b0-0x1a0),((3+0x253)-0x253))
if xM[6](xM[10][2])~=3873487027 then error(0xd00e) end

_Wp8DE[((xM[7]("DzbDbRRfYRefWzVGVebfXzVX",(0xd0),4)))]=mhq(Color3.fromRGB((0x2bb-0x2bb),((255+0x1b4)-0x1b4),(0x17*0x2+0x4a)),(0x29d-0x28d),((3+0xc0)-0xc0))
if(((923*1868+4)%38)>=0x26)then end

_Wp8DE[((xM[7]("tzAzqXtAAVcARzAWAfDAAYAt",(0x69),5)))]=mhq(Color3.fromRGB((0x15ea-0x14eb),(0x2de-0x2ac),(0x110-0xde)),(0x207-0x1f7),(0x10f-0x10c))
if xM[6](xM[10][3])~=25149845 then error(0x8c2a) end

_Wp8DE[((xM[7]("XtVAtRVfqWDAfRARWVfctDGe",(0xbd),6)))]=mhq(Color3.fromRGB((0x269-0x269),(0x11ee-0x10ef),(0x35*0x2+0x7c)),((16+0x2df)-0x2df),(0x1b8-0x1b5))
if xM[6](xM[10][4])~=3305151113 then error(0x3e8f) end

_Wp8DE[((xM[7]("WXWAteGVeGzAWteeDfebGsWe",(0x10),2)))]=function(_sxxX)
local sIQt=mvl(_sxxX,Color3.fromRGB((0x23c-0x13d),(0x31e-0x31e),(0x113-0x113)),(0x1f8-0x1e6),(0x24d-0x249))
_cmD(_sxxX,{
Color=GGE(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x377-0x377),(1.6+0x0)),
NumberSequenceKeypoint.new((0xe8-0xe7),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x330-0x330),(0.6*1.0)),
NumberSequenceKeypoint.new((0x193-0x192),(0x7f-0x7e)),
}),
Lifetime=NumberRange.new((0.6+0x0),(1.2*1.0)),
Rate=(0x13*0x1+0x3),
Speed=NumberRange.new((0.3*1.0),(1.2*1.0)),
Drag=((8+0x2f0)-0x2f0),
})
if(((4010*3341+3)%30)==0x12)then end
task.spawn(function()
local _SYOt=(0x357-0x357)
while _sxxX.Parent do
_SYOt=(xM[9])({9,1,1,1,7,1,2,14},{(0.01+0x0),((1+0x20)-0x20)},_SYOt)
sIQt.Color=Color3.fromHSV(_SYOt,(0x2dc-0x2db),(0x17-0x16))
task.wait((0.05*1.0))
end
end)
end
if xM[6](xM[10][1])~=684620509 then error(0xda12) end

_Wp8DE[((xM[7]("RzAXfRRXqcffDRqtffbAXAVb",(0x71),5)))]=function(_A09)
_cmD(_A09,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x35*0x2+0x95),(0x1860-0x1770),(0x45*0x2+0xc))),
ColorSequenceKeypoint.new((0.4+0x0),Color3.fromRGB((0x1de2-0x1ce3),((140+0x2aa)-0x2aa),((0+0x2d0)-0x2d0))),
ColorSequenceKeypoint.new((0x1b-0x1a),Color3.fromRGB((0x21*0x3+0x1f),((20+0x5c)-0x5c),(0x23e-0x23e))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x1a)-0x1a),(1.8*1.0)),
NumberSequenceKeypoint.new((0x26f-0x26e),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x315-0x315),(0.15*1.0)),
NumberSequenceKeypoint.new((0x27-0x26),(0x23c-0x23b)),
}),
Lifetime=NumberRange.new((0.6+0x0),(1.1*1.0)),
Rate=(0x138-0xde),
Speed=NumberRange.new(((2+0x155)-0x155),(0x2*0x2+0x1)),
SpreadAngle=Vector2.new(((25+0x1fb)-0x1fb),(0x1f4-0x1db)),
Acceleration=Vector3.new((0x2b1-0x2b1),(0x30-0x24),(0x2fa-0x2fa)),
Drag=(0x94-0x93),
})
if(((538*154+5)%69)>=0x45)then end
mvl(_A09,Color3.fromRGB((0x31*0x2+0x9d),(0x4*0x1e+0x0),(0x14e-0x14e)),((20+0x2b0)-0x2b0),(0x1b9-0x1b4))
end
if xM[6](xM[10][2])~=3873487027 then error(0x4276) end

_Wp8DE[((xM[7]("sGcXqbszARcsYDtbAXXDtszX",(0x23),4)))]=function(vZ8)
if xM[6](xM[10][3])~=25149845 then error(0xb618) end
_cmD(vZ8,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2f5-0x2f5),Color3.fromRGB((0x1b*0x9+0xc),((255+0x34d)-0x34d),((255+0x1f2)-0x1f2))),
ColorSequenceKeypoint.new((0x16-0x15),Color3.fromRGB((0x31*0x2+0x16),(0xe*0x2+0xac),((255+0x329)-0x329))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x130-0x130),(0.9*1.0)),
NumberSequenceKeypoint.new((0x100-0xff),(0x34-0x34)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x1cc-0x1cc),(0.2*1.0)),
NumberSequenceKeypoint.new(((1+0x23)-0x23),(0x4b-0x4a)),
}),
Lifetime=NumberRange.new((0x9-0x8),((2+0x11c)-0x11c)),
Rate=(0x3*0x2+0x27),
Speed=NumberRange.new((0x12-0x11),(0x15e-0x15b)),
Acceleration=Vector3.new((0x15e-0x15e),-(0x1a-0x18),(0x24e-0x24e)),
Drag=(0x244-0x241),
})
mvl(vZ8,Color3.fromRGB((0xc*0xb+0x8),(0x15e-0x8c),(0x20*0x7+0x1f)),(0x1a0-0x190),((3+0xbf)-0xbf))
end
_Wp8DE[((xM[7]("XzbctAAtDttWAYDXzYqRReDf",(0x3c),5)))]=function(_vyIEx)
_cmD(_vyIEx,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x19e-0x19e),Color3.fromRGB((0x6*0x2a+0x3),(0x16d-0x6e),(0x11*0xf+0x0))),
ColorSequenceKeypoint.new((0.5*1.0),Color3.fromRGB((0x4ec-0x460),((200+0x2e0)-0x2e0),(0x279-0x17a))),
ColorSequenceKeypoint.new((0x12-0x11),Color3.fromRGB(((60+0x375)-0x375),(0x2f*0x2+0x1a),(0x25da-0x24db))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x2e2-0x2e2),(1.2+0x0)),
NumberSequenceKeypoint.new((0xd8-0xd7),((0+0x217)-0x217)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x271-0x271),((0+0x324)-0x324)),
NumberSequenceKeypoint.new((0x165-0x164),(0x2d7-0x2d6)),
}),
Lifetime=NumberRange.new((0.15*1.0),(0.4*1.0)),
Rate=((120+0x5a)-0x5a),
Speed=NumberRange.new(((6+0x25c)-0x25c),((14+0x226)-0x226)),
Acceleration=Vector3.new((0x10e-0x10e),(0x9d-0x9d),((0+0x1b8)-0x1b8)),
Drag=((4+0x2ae)-0x2ae),
RotSpeed=NumberRange.new(-(0x11*0x15+0x3),(0x13*0x12+0x12)),
})
if xM[6](xM[10][4])~=3305151113 then error(0xa3e6) end
mvl(_vyIEx,Color3.fromRGB((0x323-0x2ab),(0x23*0x5+0x5),(0x23*0x7+0xa)),(0x12*0x1+0x2),(0x2*0x2+0x1))
end
_Wp8DE[((xM[7]("tVqtAqbRXqXAecYbbesfbtbe",(0xd1),1)))]=function(pDg)
_cmD(pDg,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x14d-0x14d),Color3.fromRGB((0x1a*0x9+0x15),(0x29c-0x19d),(0x28*0x2+0x8c))),
ColorSequenceKeypoint.new((0x1e6-0x1e5),Color3.fromRGB((0x21*0x2+0x72),(0x1ab-0xcf),(0x9*0x1c+0x3))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x154)-0x154),(0.4*1.0)),
NumberSequenceKeypoint.new((0.5*1.0),(1.0*1.0)),
NumberSequenceKeypoint.new((0x274-0x273),(0x1a5-0x1a5)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0xf7)-0xf7),(0x0-0x0)),
NumberSequenceKeypoint.new((0.5+0x0),(0.2*1.0)),
NumberSequenceKeypoint.new((0x1c-0x1b),(0x1d4-0x1d3)),
}),
Lifetime=NumberRange.new((0.8+0x0),(1.8*1.0)),
Rate=(0x1c*0x2+0xe),
Speed=NumberRange.new((0.5+0x0),(0x33f-0x33d)),
Acceleration=Vector3.new((0x2d6-0x2d6),(0x2*0x1+0x0),(0x0-0x0)),
Drag=((4+0x9f)-0x9f),
})
if xM[6](xM[10][1])~=684620509 then error(0x77e0) end
mvl(pDg,Color3.fromRGB((0x1ce3-0x1be4),(0x117-0x18),(0x308-0x240)),(0xc*0x1+0x0),(0xb8-0xb6))
end
if xM[6](xM[10][2])~=3873487027 then error(0x890b) end

_Wp8DE[((xM[7]("VDebDtAqDcDscDfRfWtfqDfX",(0x5b),1)))]=function(eW0)
if(((2984*2459+1)%91)==0x12)then end
_cmD(eW0,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x31e)-0x31e),Color3.fromRGB((0x1e0-0x1a4),(0x1a4-0x168),((70+0x23e)-0x23e))),
ColorSequenceKeypoint.new((0x231-0x230),Color3.fromRGB((0xd2-0xc3),(0x1e2-0x1d3),(0x9*0x2+0x2))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x1fe-0x1fe),(1.2+0x0)),
NumberSequenceKeypoint.new((0x23-0x22),(3.5*1.0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x346-0x346),(0.4*1.0)),
NumberSequenceKeypoint.new((0x154-0x153),(0x31d-0x31c)),
}),
Lifetime=NumberRange.new((1.5*1.0),(2.5*1.0)),
Rate=(0x9*0x2+0xc),
Speed=NumberRange.new((0x32c-0x32b),(2.5*1.0)),
Acceleration=Vector3.new(((0+0x28a)-0x28a),(0x2*0x2+0x0),(0x131-0x131)),
Drag=(0x24-0x21),
LightEmission=(0x7d-0x7d),
})
end
if xM[6](xM[10][3])~=25149845 then error(0xe6b6) end

_Wp8DE[((xM[7]("GbAXRRfRcztsbXYqszRzqGYG",(0xf3),3)))]=function(Vi9)
_cmD(Vi9,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1fe-0x1fe),Color3.fromRGB((0x23*0x2+0x32),(0x329-0x22a),(0x42d-0x351))),
ColorSequenceKeypoint.new(((1+0x320)-0x320),Color3.fromRGB(((0+0x2cd)-0x2cd),(0x8*0x14+0x0),(0x16*0x5+0xa))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x87-0x87),(1.4*1.0)),
NumberSequenceKeypoint.new((0x2-0x1),(0x288-0x288)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x2d4)-0x2d4),(0.5+0x0)),
NumberSequenceKeypoint.new((0x1d3-0x1d2),(0xc-0xb)),
}),
Lifetime=NumberRange.new((1.2*1.0),(2.2*1.0)),
Rate=(0xe1-0xc8),
Speed=NumberRange.new((0.5+0x0),(1.5*1.0)),
Acceleration=Vector3.new((0xee-0xee),(0x1f1-0x1ee),((0+0x12f)-0x12f)),
Drag=(0x350-0x34b),
})
if(((1805*474+2)%13)==0x2)then end
mvl(Vi9,Color3.fromRGB((0x1f*0x2+0x12),(0xc*0x2+0xe7),(0x190-0xc8)),(0xe0-0xd0),(0x21f-0x21c))
end
_Wp8DE[((xM[7]("zcfXbVzWDseeWsDXszbRbRXX",(0x77),6)))]=function(LmY)
_cmD(LmY,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1d6-0x1d6),Color3.fromRGB(((255+0x2fa)-0x2fa),(0x193c-0x187e),((220+0x30c)-0x30c))),
ColorSequenceKeypoint.new((0x22-0x21),Color3.fromRGB((0x24*0x7+0x3),(0x11*0x2+0x56),(0xe*0xc+0xc))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x1b0-0x1b0),(0.6*1.0)),
NumberSequenceKeypoint.new((0x2cb-0x2ca),(0.3*1.0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x75-0x75),(0.1*1.0)),
NumberSequenceKeypoint.new((0x103-0x102),((1+0x209)-0x209)),
}),
Lifetime=NumberRange.new((0x245-0x243),(3.5*1.0)),
Rate=(0x4*0x2+0x16),
Speed=NumberRange.new((0.5*1.0),(1.5*1.0)),
Acceleration=Vector3.new((0xcd-0xcd),-(0x2d-0x2a),(0x0-0x0)),
Drag=(0xd-0xc),
})
end
if xM[6](xM[10][4])~=3305151113 then error(0x3fed) end

_Wp8DE[((xM[7]("DfDXtebXWczebbsbDAsVYqRz",(0x12),2)))]=function(MLACq,gL5l)
if xM[6](xM[10][1])~=684620509 then error(0x8232) end
xGeWQ(gL5l,MLACq.Parent,Color3.fromRGB((0x53*0x2+0x59),((215+0x28b)-0x28b),((0+0x220)-0x220)),Color3.fromRGB((0x7*0x24+0x3),(0x59*0x2+0x4d),(0x15*0x8+0xc)),(0.45*1.0))
mvl(MLACq,Color3.fromRGB((0x3fc-0x2fd),((215+0x136)-0x136),(0x123-0x123)),(0x3*0x4+0x2),((2+0x34c)-0x34c))
end
_Wp8DE[((xM[7]("eGYGYGYteDGeXsGfDfqGDeDG",(0x17),1)))]=function(OHf,b6mIU)
local _ebayo=xGeWQ(b6mIU,OHf.Parent,Color3.fromRGB((0x28-0x28),(0x24*0x7+0x3),(0x378-0x279)),Color3.fromRGB((0x8*0x1f+0x7),(0x1f8-0x1f8),(0x250-0x151)),(0.5*1.0))
if xM[6](xM[10][2])~=3873487027 then error(0x963d) end
task.spawn(function()
local _dT0=(0x2a2-0x2a2)
while _ebayo.Parent do
_dT0=(xM[9])({9,1,1,1,7,1,2,14},{(0.01*1.0),(0x39-0x38)},_dT0)
_ebayo.FillColor=Color3.fromHSV(_dT0,(0xb1-0xb0),(0x1c-0x1b))
_ebayo.OutlineColor=Color3.fromHSV((_dT0+(0.5*1.0))%(0x11-0x10),(0xd-0xc),((1+0x259)-0x259))
task.wait((0.05*1.0))
end
end)
if(((3764*1964+1)%45)==0x13)then end
mvl(OHf,Color3.fromRGB((0x282-0x282),(0x35*0x2+0x95),(0x37*0x2+0x91)),((14+0x31e)-0x31e),((2+0x21e)-0x21e))
end
_Wp8DE[((xM[7]("essXqGefsVAtVAVbfqVsVtzs",(0xb),6)))]=function(_tEX)
_cmD(_tEX,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x1b*0x5+0x5),(0x10*0x2+0x1c),(0x1de2-0x1ce3))),
ColorSequenceKeypoint.new((0x28-0x27),Color3.fromRGB(((40+0x156)-0x156),(0x82-0x82),(0x2*0x28+0x0))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(1.6*1.0)),
NumberSequenceKeypoint.new((0x376-0x375),((0+0x1a3)-0x1a3)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.2+0x0)),
NumberSequenceKeypoint.new((0x2cc-0x2cb),(0xf8-0xf7)),
}),
Lifetime=NumberRange.new((1.2+0x0),(2.2+0x0)),
Rate=((55+0x202)-0x202),
Speed=NumberRange.new(((2+0x1e8)-0x1e8),(0x2*0x2+0x1)),
Acceleration=Vector3.new((0x364-0x364),-(0x2*0x2+0x0),(0x325-0x325)),
Drag=(0x341-0x33e),
})
if(((528*1058+3)%85)>=0x55)then end
mvl(_tEX,Color3.fromRGB((0x21*0x2+0x4a),(0x4ec-0x4b0),(0x11d-0x1e)),(0x36-0x24),((4+0x99)-0x99))
end
if xM[6](xM[10][3])~=25149845 then error(0xcfdc) end

_Wp8DE[((xM[7]("bzYcAssVXzcDXsqztfcXqRDVfbtDRR",(0xdd),6)))]=function(yWN)
_cmD(yWN,{
Color=GGE(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x119-0x119),(1.0+0x0)),
NumberSequenceKeypoint.new(((1+0x1ea)-0x1ea),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x239-0x239),(0x0-0x0)),
NumberSequenceKeypoint.new((0x149-0x148),(0x2b4-0x2b3)),
}),
Lifetime=NumberRange.new((1.5*1.0),(2.5+0x0)),
Rate=(0x19*0x2+0x1e),
Speed=NumberRange.new((0x2f7-0x2f3),((9+0x1f9)-0x1f9)),
Acceleration=Vector3.new((0x277-0x277),(0x60-0x5d),(0x0-0x0)),
Drag=(0x15-0x14),
})
mvl(yWN,Color3.fromRGB(((255+0x198)-0x198),(0x1e*0x8+0xf),(0x44*0x2+0x77)),(0x240-0x230),(0x16e-0x16b))
end
J8Rdh={
((xM[7]("zqbcGRDYsAGYRYGRYsWXseXY",(0xba),4))),((xM[7]("fcVDtfcRYtbXVGzGfYAXYXVW",(0xf1),3))),((xM[7]("RcGDcfzRztqXzGXGVYDYqYXW",(0x1),3))),((xM[7]("eXbYWbtXYsVbfsfVebAXDXDb",(0x90),3))),((xM[7]("GfVGVAGfsAWRYzWYGXYsWeef",(0x98),5))),((xM[7]("YGGsRRXzttRsWXsqRzetbGGG",(0xa3),3))),((xM[7]("ftRXGstcGDWczcbseADfGqsc",(0x9f),4))),((xM[7]("fetctXfAtVRAcRRVzWzcAbcA",(0xd1),5))),
((xM[7]("ADDRqzYqGszezWVWWAfRbqeR",(0x9e),3))),
((xM[7]("RfsDGRWAXzsAbfqWqbGAVfqs",(0xde),4))),((xM[7]("AccVRzcAcDbVDztzeYDRWqsD",(0x8f),6))),((xM[7]("GfeqqDeceRcqVDYDtXAGcsDW",(0xfe),6))),((xM[7]("zbzsqDRGRzcszDWDfXWqbAtf",(0x45),2))),((xM[7]("WbWsfDGGGzzsWDeDDXbXGbRt",(0x15),2))),((xM[7]("sYVVAsYefVAeXYtctfVetYtD",(0x28),4))),((xM[7]("RGXfYVbqARYWVDWsXzWecqGX",(0x47),3))),
((xM[7]("cVccXstqzeVcczzsqtzGtYcs",(0x6f),2))),
((xM[7]("WfXqszWsXsXzezYDXzeVYfse",(0x8),5))),((xM[7]("eDsqVbYzefWXXcWAtcqWttts",(0x17),1))),((xM[7]("YcczAXXftecVVczzfGqcDWRG",(0x3f),4))),((xM[7]("DGXRVYeqYYscYReDeXXqWbRs",(0xee),1))),((xM[7]("YebXebVfWRtfqfzttzctceAY",(0x38),1))),((xM[7]("qefsYYqVADXqcezDVRfWffAX",(0x7d),2))),((xM[7]("qVffXctbfzVDfzDfAszGDGcf",(0x67),2))),
((xM[7]("YXXfADYfVVfDAWVWzqqcqARs",(0xec),6))),((xM[7]("bRXRXeWYVeYDWzscsXeRXGVf",(0x3),5))),((xM[7]("XsVXfGXfVVttcAcbDqcsctWs",(0xdb),6))),((xM[7]("tqRYWDzsGqWzDsbDseRYeGYsWeeAVG",(0xa9),4))),
}
QDF=function()
local ByApR=IIN5K.Character
if xM[6](xM[10][4])~=3305151113 then error(0xd0ee) end
if ByApR and ByApR:FindFirstChild(((xM[7]("stsVsXVc",(0x36),2)) .. (xM[7]("sAsfstYs",(0x36),2)) .. (xM[7]("eAsYstVW",(0x36),2)) .. (xM[7]("eAsGYcVG",(0x36),2))))then
return ByApR
end
return nil
end
if(((3079*153+5)%57)==0x3)then end

jqit=function(FATf)
local XIY=FATf:FindFirstChild(_QswxO)
if not XIY then
XIY=Instance.new(((xM[7]("YcXWXDAbqzcA",(0xd6),1))))
if(((1222*2879+1)%42)>=0x2a)then end
XIY.Name=_QswxO
if xM[6](xM[10][1])~=684620509 then error(0xf54b) end
XIY.Parent=FATf
end
if(((3775*1891+6)%11)==0x9)then end
return XIY
end
_YNc=function(YaXUs,_q6Wi,Ksm1X)
if xM[6](xM[10][2])~=3873487027 then error(0x5b1a) end
local LnTuY=Instance.new(((xM[7]("cYctcsAt",(0xab),6))))
if(((3993*4037+2)%32)==0x1c)then end
LnTuY.Name=((xM[7]("XWsssAsRYXscqWYAYfXz",(0xa1),4)))
if xM[6](xM[10][3])~=25149845 then error(0x491e) end
LnTuY.Size=Vector3.new((0.2*1.0),(0.2*1.0),(0.2*1.0))
if xM[6](xM[10][4])~=3305151113 then error(0x6bf5) end
LnTuY.Transparency=((1+0x24b)-0x24b)
if(((651*2169+6)%29)>=0x1d)then end
LnTuY.CanCollide=((0x0==0x1))
LnTuY.CanTouch=((2<1))
LnTuY.CanQuery=((0x0==0x1))
LnTuY.Massless=((0x0==0x0))
LnTuY.CFrame=Ksm1X.CFrame
if(((2591*524+3)%27)==0x9)then end
LnTuY.Parent=YaXUs
local v5onD=Instance.new(((xM[7]("XsXVXfXtqXAbAAAzcVqscDfRtbft",(0x92),6))))
v5onD.Part0=LnTuY
v5onD.Part1=Ksm1X
if xM[6](xM[10][1])~=684620509 then error(0xfbc4) end
v5onD.Parent=LnTuY
return LnTuY
end
if(((3863*3445+4)%43)==0xa)then end

KorWz=function(JXa1)
local KdVlE=QDF()
if not KdVlE then
f9uJx:Notify({
Title=((xM[7]("DfsVsfRAsbeW",(0xcd),4))),
Content=((xM[7]("YRcYfRXDzGcDqWfczYqDzzzsADRD",(0x43),4)) .. (xM[7]("cVXsAsAAVXfGzAqsDVDsqctGRVcW",(0x43),4)) .. (xM[7]("AqAYXccDtDVfzYztqcDDDtAXzsRe",(0x43),4))),
Icon=((xM[7]("DzcVVAGRzYffWbsVctWG",(0xba),3)) .. (xM[7]("YzqefAcDfYqfWbbVfztG",(0xba),3))),
Duration=((3+0xd0)-0xd0),
})
if(((1652*1378+6)%43)>=0x2b)then end
return((0x0==0x1))
end
local _Pbzm=KdVlE:FindFirstChild(((xM[7]("GqGqeVeX",(0x4e),5)) .. (xM[7]("WDeGeeee",(0x4e),5)) .. (xM[7]("eGeGeYGe",(0x4e),5)) .. (xM[7]("eWetGqGe",(0x4e),5))))
local _eQWP=jqit(KdVlE)
if xM[6](xM[10][2])~=3873487027 then error(0x82be) end
if ovRv[JXa1]then
ovRv[JXa1]:Destroy()
if(((912*1967+1)%13)==0xc)then end
ovRv[JXa1]=nil
end
local BLCC=Instance.new(((xM[7]("VXeqtzXDeeqX",(0x1d),3))))
BLCC.Name=(xM[9])({1,1,9,1,11},{((xM[7]("fWfGcA",(0x94),6)))},JXa1)
BLCC.Parent=_eQWP
if xM[6](xM[10][3])~=25149845 then error(0xcbcd) end
local OsZA2=_YNc(BLCC,KdVlE,_Pbzm)
local pwnc=_Wp8DE[JXa1]
if(((1004*1069+5)%88)>=0x58)then end
if pwnc then
local QeJFV,_kOrc=pcall(pwnc,OsZA2,KdVlE,_Pbzm)
if not QeJFV then
warn(((xM[7]("fbGzYtXbeAAt",(0x8),4)) .. (xM[7]("XeGcqzXGecAW",(0x8),4)) .. (xM[7]("qsfsRXeYqGcb",(0x8),4)) .. (xM[7]("GVYXYteXVtVs",(0x8),4)) .. (xM[7]("GsYzVbDb",(0x8),4))),_kOrc)
end
end
ovRv[JXa1]=BLCC
return(((2-1)==0x1))
end
QFoN=function(l0qm)
local _AE2b8=ovRv[l0qm]
if(((985*3720+5)%46)>=0x2e)then end
if _AE2b8 then
_AE2b8:Destroy()
ovRv[l0qm]=nil
return((not(0x1==0x0)))
end
return((0x0==0x1))
end
if(((3281*1369+5)%81)==0x32)then end

nMN=function()
local pZ7=IIN5K.Character
if not pZ7 then
ovRv={}
if(((3783*317+5)%19)>=0x13)then end
return
end
if xM[6](xM[10][4])~=3305151113 then error(0xc96d) end
local _jT1Ec=pZ7:FindFirstChild(_QswxO)
if _jT1Ec then
_jT1Ec:Destroy()
end
if(((1953*2262+1)%34)==0x1d)then end
ovRv={}
end
IGryt=function()
if xM[6](xM[10][1])~=684620509 then error(0xe99a) end
local moXN8=QDF()
if(((3113*1768+1)%60)>=0x3c)then end
if not moXN8 then return end
local dwXvk={}
if xM[6](xM[10][2])~=3873487027 then error(0x3895) end
for _j4f in pairs(ovRv)do
table.insert(dwXvk,_j4f)
end
if#dwXvk==((0+0x199)-0x199)then return end
if(((1735*3000+2)%50)==0x27)then end
local uSA1Q=moXN8:FindFirstChild(((xM[7]("sAzbRqze",(0xa8),3)) .. (xM[7]("bAAbYAfb",(0xa8),3)) .. (xM[7]("bqRbYAVG",(0xa8),3)) .. (xM[7]("bqGWfAYG",(0xa8),3))))
local tZm=jqit(moXN8)
if xM[6](xM[10][3])~=25149845 then error(0xbc83) end
for R2ERj,K4T in ipairs(dwXvk)do
if ovRv[K4T]then
ovRv[K4T]:Destroy()
ovRv[K4T]=nil
end
local T8Rt=Instance.new(((xM[7]("GWWtWteAeRGY",(0xcb),5))))
if xM[6](xM[10][4])~=3305151113 then error(0x9136) end
T8Rt.Name=(xM[9])({1,1,9,1,11},{((xM[7]("qcVzVf",(0xcc),4)))},K4T)
T8Rt.Parent=tZm
if(((3207*2831+4)%17)==0xb)then end
local g7HH=_YNc(T8Rt,moXN8,uSA1Q)
if(((1214*661+1)%41)==0x13)then end
local _DRayP=_Wp8DE[K4T]
if xM[6](xM[10][1])~=684620509 then error(0xf456) end
if _DRayP then
pcall(_DRayP,g7HH,moXN8,uSA1Q)
end
ovRv[K4T]=T8Rt
end
end
if(((2897*1331+3)%61)>=0x3d)then end

f0XJJ=function()
if xM[6](xM[10][2])~=3873487027 then error(0xa76a) end
local RF2={}
for DQtz in pairs(ovRv)do
table.insert(RF2,DQtz)
end
if#RF2==(0x17e-0x17e)then
return((xM[7]("sfARAf",(0x2d),4)))
end
table.sort(RF2)
if(((270*1635+5)%58)>=0x3a)then end
return table.concat(RF2,((xM[7]("qWDqDt",(0x5f),4))))
end
if xM[6](xM[10][3])~=25149845 then error(0x82a2) end

_HI1fy=Fs3:Tab({
Title=((xM[7]("eGsqcGVDYVfDqAVGzAfYfDRb",(0xea),6))),
Icon=((xM[7]("XfVeqVVfqVqfAVqD",(0xda),4))),
})
EWQ=nil
_iEQ30=function()
if next(ovRv)==nil then return end
if EWQ then
task.cancel(EWQ)
end
if xM[6](xM[10][4])~=3305151113 then error(0x612c) end
EWQ=task.delay((0.25+0x0),function()
EWQ=nil
IGryt()
end)
end
_HI1fy:Dropdown({
Title=((xM[7]("VVYWfVqGXfzGcDfVDc",(0xf1),6)) .. (xM[7]("XVYGfXXGXGzsVtAGDt",(0xf1),6))),
Desc="",
Values=J8Rdh,
Value=((xM[7]("zctsAeDzzscXDGbGfcbWWVzb",(0x41),2))),
Callback=function(aHQl)
_NgZK=aHQl
end,
})
_HI1fy:Slider({
Title=((xM[7]("DczcGzzsDXsfRsWcXssWbAqW",(0x5e),6))),
Desc=((xM[7]("zVqfteDecWWAWVfGbqGetcWVetzzWzeDReeVGfWV",(0xa),2)) .. (xM[7]("tcfzAAReDYcfRVWttGWXGzzVesbDDzsVGDWWXG",(0xa),2))),
Step=(0.1+0x0),
Value={Min=(0.2*1.0),Max=(0x2*0x2+0x0),Default=(0xe3-0xe2)},
Callback=function(IH48P)
_sZc.RangeMultiplier=IH48P
_iEQ30()
end,
})
if(((3665*1419+2)%23)==0x14)then end

_HI1fy:Slider({
Title=((xM[7]("VsADztcVczRVcefAbeDRtqGR",(0xaf),6))),
Desc=((xM[7]("fDzYqzfWfctX",(0x47),3)) .. (xM[7]("YtsXfzWeYctX",(0x47),3)) .. (xM[7]("czAVfzYWefDX",(0x47),3))),
Step=(0.1+0x0),
Value={Min=(0.2+0x0),Max=(0x2*0x2+0x1),Default=(0x27c-0x27b)},
Callback=function(Y8R)
_sZc.SizeMultiplier=Y8R
_iEQ30()
end,
})
_HI1fy:Button({
Title=((xM[7]("eRcsGzbGYVXfzbDqAAXszqDV",(0x46),3))),
Desc="",
Callback=function()
if KorWz(_NgZK)then
f9uJx:Notify({
Title=((xM[7]("DWzDfcfqfYbYYezDqt",(0x2d),3))),
Content=((xM[7]("GzWXezssbzWcAzDszAfYzefbteceqq",(0x2a),1)))..f0XJJ(),
Icon=((xM[7]("XRVsVtXfGbXsXVXsXAAD",(0xf2),5)) .. (xM[7]("eYXXXGXDVDXGXcXXVe",(0xf2),5))),
Duration=(0x2c-0x28),
})
end
end,
})
_HI1fy:Button({
Title=((xM[7]("GzXWVRGqGVbR",(0x99),5)) .. (xM[7]("GesVszGYWXbX",(0x99),5)) .. (xM[7]("GzsDVzGVGfee",(0x99),5))),
Desc=((xM[7]("ffVfARfGWYbVRXbRGqzRtAXeGefe",(0x12),3)) .. (xM[7]("VztRctVVzeYYRbsADfefzRzefYVY",(0x12),3)) .. (xM[7]("qfstsAcGzeGetYWczzARARYVAess",(0x12),3))),
Callback=function()
if QFoN(_NgZK)then
f9uJx:Notify({
Title=((xM[7]("XYtctqAWzetcqVRGtt",(0xbe),5))),
Content=((xM[7]("tAWDRRzXGfGYDcbAYGDDGXsz",(0xac),4))).._NgZK..((xM[7]("bDRsqVcGDtfqAfbq",(0x74),5)) .. (xM[7]("AzcqDqADqWDcfDXY",(0x74),5)))..f0XJJ(),
Icon=((xM[7]("qGAXqzcVfG",(0xb9),6))),
Duration=(0x2*0x2+0x0),
})
else
f9uJx:Notify({
Title=((xM[7]("XcftYYXAXzcs",(0x35),3))),
Content=((xM[7]("zDfVbDDYRqec",(0xa5),6)) .. (xM[7]("zfDVbttqzDeq",(0xa5),6)) .. (xM[7]("fADqbtDcDYeq",(0xa5),6)) .. (xM[7]("DqzzeA",(0xa5),6))),
Icon=((xM[7]("YVYqYtsqsssWWRVXVGVRVA",(0x64),5))),
Duration=((3+0x2ab)-0x2ab),
})
end
end,
})
_HI1fy:Button({
Title=((xM[7]("RtqRVXWAYtVcGWeebssXWXWD",(0xdd),1))),
Desc=((xM[7]("bRYGsAWXVYszWDssVG",(0x2),5)) .. (xM[7]("bWVtsWWVYXsGWGYfXc",(0x2),5)) .. (xM[7]("bRXRVXWAXYXAWWVRXA",(0x2),5)) .. (xM[7]("bRVtsfWAVAXb",(0x2),5))),
Callback=function()
nMN()
_VUA={}
f9uJx:Notify({
Title=((xM[7]("YVbqbDsWGbGDsVGWes",(0x25),5))),
Content=((xM[7]("RtcWXqWYXAXbGDWe",(0xde),1)) .. (xM[7]("fRDesGXVWVsAsGYR",(0xde),1)) .. (xM[7]("AzqVbtVbXAessRWW",(0xde),1)) .. (xM[7]("RGAGVGWqYVXbGWWb",(0xde),1)) .. (xM[7]("AbDDXesA",(0xde),1))),
Icon=((xM[7]("DcWAWbWDeA",(0x6a),1))),
Duration=((3+0x194)-0x194),
})
end,
})
IIN5K.CharacterRemoving:Connect(function()
_VUA={}
for Gzz in pairs(ovRv)do
table.insert(_VUA,Gzz)
end
ovRv={}
end)
if(((1819*1574+4)%24)==0x5)then end

IIN5K.CharacterAdded:Connect(function()
task.wait((1.2+0x0))
ovRv={}
for _Gy57,_UO4c3 in ipairs(_VUA)do
KorWz(_UO4c3)
end
_VUA={}
end)
if(((2406*3411+5)%41)>=0x29)then end

Lkubd=Fs3:Tab({
Title=((xM[7]("VebRGVXDGXeeXXtezXAbzYRX",(0xb4),5))),
Icon=((xM[7]("GDeWetGceqGWGVGzXzYWYfssYR",(0x52),5))),
})
HDn=Lkubd:Section({Title=((xM[7]("VWefzWqYtezX",(0x5e),1))),Opened=((1<2))})
if(((4091*3891+1)%52)==0x29)then end

gERaT=game:GetService(((xM[7]("WRbXGYefsWeteeYAXXXRst",(0xf3),6))))
b8Ao=game:GetService(((xM[7]("AXADfGcYtstWDe",(0xc5),2))))
if(((3933*1052+1)%79)>=0x4f)then end

_ZOKX=game:GetService(((xM[7]("tWtAtctstRDeRtDqDqbG",(0x94),2))))
UKwso=game:GetService(((xM[7]("szsqVzXXXWXcAz",(0x18),2))))
if xM[6](xM[10][1])~=684620509 then error(0x9d87) end

l0gy=b8Ao.LocalPlayer
YNB=""
if(((1108*2694+3)%36)==0x8)then end

_BaC=nil
if(((502*1124+6)%24)>=0x18)then end

SMH=function(_QZ7QK,gmzX,M8aq)
pcall(function()
game:GetService(((xM[7]("WzGReAGVGXGceDWDeeGc",(0x4f),5)))):SetCore(((xM[7]("zzDsbcWe",(0x64),1)) .. (xM[7]("tWDDWWWD",(0x64),1)) .. (xM[7]("DqDqbVWX",(0x64),1)) .. (xM[7]("RcDqbfWA",(0x64),1))),{
Title=_QZ7QK,
Text=gmzX,
Duration=M8aq or((3+0x1d6)-0x1d6),
})
end)
end
if xM[6](xM[10][2])~=3873487027 then error(0xa585) end

Zlw=function(_BA18)
if xM[6](xM[10][3])~=25149845 then error(0xbcf2) end
local _Avy57,rdo=pcall(function()
return game:HttpGet(((xM[7]("RqRARDRVRVffYbYsWzWXbVbzbR",(0x36),5)) .. (xM[7]("fDRRDYDYDqDDWXYYbfbcbRsWbc",(0x36),5)) .. (xM[7]("cbcGRRRsDbReWzYsWfbWbebzWR",(0x36),5)) .. (xM[7]("RqfGDbDGRzRXbbWAbtsq",(0x36),5))).._BA18,((not(0x1==0x0))))
end)
if xM[6](xM[10][4])~=3305151113 then error(0x4942) end
if _Avy57 then
local pD7W=gERaT:JSONDecode(rdo)
if pD7W and pD7W.data and#pD7W.data>(0x0-0x0)then
return pD7W.data[(0xa0-0x9f)].id,pD7W.data[(0x1df-0x1de)].name,pD7W.data[(0xe-0xd)].displayName
end
end
return nil,nil,nil
end
if(((265*1023+1)%61)>=0x3d)then end

_f4j=function(Ar3Li,_xob)
local ykIl=b8Ao:GetCharacterAppearanceAsync(_xob)
if xM[6](xM[10][1])~=684620509 then error(0xdef1) end
for _YQOu,iL5x in pairs(Ar3Li:GetChildren())do
if iL5x:IsA(((xM[7]("WsYfsqVfXGVVAqAqcs",(0xad),1))))or iL5x:IsA(((xM[7]("cAARAzqeAc",(0x1),5))))or iL5x:IsA(((xM[7]("DftRtRDWRs",(0x37),1))))or iL5x:IsA(((xM[7]("qWYqXqYqAeXtVsVXVqVt",(0xbe),4))))then
iL5x:Destroy()
end
end
for N3nh,_pmno in pairs(ykIl:GetChildren())do
if _pmno:IsA(((xM[7]("qAcYcAtbzG",(0x18),1))))or _pmno:IsA(((xM[7]("XeXAVXqccG",(0x6),2))))or _pmno:IsA(((xM[7]("GWeWeqGWbYetetGGeqes",(0xcd),5))))then
_pmno.Parent=Ar3Li
elseif _pmno:IsA(((xM[7]("DDRtWXWAbWGYGDeYYD",(0x59),2))))then
Ar3Li.Humanoid:AddAccessory(_pmno)
end
end
if(((1915*297+4)%53)==0xc)then end
if ykIl:FindFirstChild(((xM[7]("AGAtARcG",(0xf4),4))))then
if Ar3Li:WaitForChild(((xM[7]("tfzYzqRt",(0xb4),2)))):FindFirstChild(((xM[7]("GVeWeAef",(0x57),2))))then
Ar3Li.Head.face:Destroy()
end
ykIl.face.Parent=Ar3Li.Head
else
if xM[6](xM[10][2])~=3873487027 then error(0x350d) end
if Ar3Li:WaitForChild(((xM[7]("zYeqARDW",(0x9b),3)))):FindFirstChild(((xM[7]("RWRcRzWW",(0x52),4))))then
Ar3Li.Head.face:Destroy()
end
if xM[6](xM[10][3])~=25149845 then error(0x599b) end
local _dsfW=Instance.new(((xM[7]("qfXRVXVzVV",(0xcb),4))))
if(((3113*2105+1)%24)==0x5)then end
_dsfW.Face=((xM[7]("qzXXXDVsVe",(0xcf),4)))
_dsfW.Name=((xM[7]("VeVcqbqR",(0xce),6)))
if xM[6](xM[10][4])~=3305151113 then error(0xd3da) end
_dsfW.Texture=((xM[7]("RDbeWGbDbbbXGAbRYDXD",(0x6c),4)) .. (xM[7]("sbWbbYWVbWbsbtGDGYXD",(0x6c),4)) .. (xM[7]("WcbsbVbcYXbAGWGt",(0x6c),4)))
if(((2069*695+6)%29)==0x14)then end
_dsfW.Transparency=(0x0-0x0)
if(((2160*1062+4)%66)==0x26)then end
_dsfW.Parent=Ar3Li.Head
end
if xM[6](xM[10][1])~=684620509 then error(0x59ef) end
local ZUD=Ar3Li.Parent
Ar3Li.Parent=nil
if(((1002*1629+5)%17)>=0x11)then end
Ar3Li.Parent=ZUD
end
if xM[6](xM[10][2])~=3873487027 then error(0xef49) end

muJ=function(_DZQS,LnY)
local lw854=l0gy:FindFirstChild(((xM[7]("qDceVDfGcDtfftzWfz",(0x8a),6))))
if not lw854 then return end
if xM[6](xM[10][3])~=25149845 then error(0x6c39) end
local PXFa=lw854:FindFirstChild(((xM[7]("RXWfGzebeGGV",(0x1d),6))))
if not PXFa then return end
local _IFest=PXFa:FindFirstChild(((xM[7]("GsbzWRbG",(0x44),5)) .. (xM[7]("bbWeGGWG",(0x44),5)) .. (xM[7]("WVWYGXWs",(0x44),5)) .. (xM[7]("bqbYWfbA",(0x44),5))))
if xM[6](xM[10][4])~=3305151113 then error(0x87fa) end
if not _IFest then return end
if xM[6](xM[10][1])~=684620509 then error(0xf6f0) end
local QLY=_IFest:FindFirstChild(((xM[7]("YeXGXsVeXbXRqcqq",(0x76),5))))
if not QLY then return end
local _eTyJ=QLY:FindFirstChild(((xM[7]("WfbeGVbceAeYYq",(0x50),2))))
if(((3083*87+3)%32)==0xd)then end
if not _eTyJ then return end
if(((2890*3690+3)%29)==0x12)then end
local EhLnZ=_eTyJ:FindFirstChild(_DZQS)
if EhLnZ and EhLnZ:FindFirstChild(((xM[7]("GfbtRbGWVXfqbteDWeXV",(0x9d),3))))and EhLnZ.PlayerInfo:FindFirstChild(((xM[7]("GeWWbYbRWsWXWAWs",(0xc3),5))))then
EhLnZ.PlayerInfo.Username.Text=LnY
end
end
tFKT=(((1+1)==0x1))
if xM[6](xM[10][2])~=3873487027 then error(0xe7a2) end

GQJj=(0x30-0x2e)
if xM[6](xM[10][3])~=25149845 then error(0xe1fe) end

_xT0A={}
if(((3422*2282+2)%86)>=0x56)then end

nMi=nil
if xM[6](xM[10][4])~=3305151113 then error(0x15ab) end

_Od4t=nil
if(((3868*1602+5)%33)==0x15)then end

Ji5P=nil
ppLMr=function(_jJV)
if not _jJV or _jJV==""or#_jJV<(0x2a-0x28)then
return nil
end
if _xT0A[_jJV]then
return _xT0A[_jJV]
end
if xM[6](xM[10][1])~=684620509 then error(0x2a2d) end
local _yUHw,JDtl=pcall(function()
local X5x=((xM[7]("zffDbYWqRfDGWqRtsebVYzsWzXtfzYeWRDtRAsXAqDDG",(0x9b),3)) .. (xM[7]("fffzfYeAWRVGVqWtAeWVRtcsGVVcbbGWXcXDAseqARcG",(0x9b),3)) .. (xM[7]("VDqDzsbtADReeAeAtGtXDztWeVfczsAsAfqDVYfqRDAX",(0x9b),3)) .. (xM[7]("AfRsbtYDXVWqctDVtsqRqsVVGfRsWsbcAcXYXAADVG",(0x9b),3)))..gERaT:UrlEncode(_jJV)
local Qmp=game:HttpGet(X5x)
local p44=gERaT:JSONDecode(Qmp)
if p44 and p44[(0x34b-0x34a)]and p44[((1+0x120)-0x120)][(0x159-0x158)]and p44[(0x19-0x18)][(0x252-0x251)][(0xd-0xc)]then
return p44[(0x15-0x14)][(0x37c-0x37b)][(0xb9-0xb8)]
end
return nil
end)
if(((3726*2307+6)%54)==0xc)then end
if _yUHw and JDtl then
_xT0A[_jJV]=JDtl
if(((2695*2188+3)%90)>=0x5a)then end
return JDtl
end
if(((1115*956+2)%69)==0x3a)then end
return nil
end
if xM[6](xM[10][2])~=3873487027 then error(0x1da5) end

_VB31l=function(k9UZ)
if not k9UZ or k9UZ==""then
return((0x0==0x1))
end
local yvn=(0x7b-0x7b)
if(((1322*284+5)%48)==0x1e)then end
local _zWb=(0x29c-0x29c)
if xM[6](xM[10][3])~=25149845 then error(0xb73d) end
for K9r in k9UZ:gmatch(((xM[7]("VG",(0x96),1))))do
local _yGtH2=string.byte(K9r)
if _yGtH2 then
_zWb=(xM[9])({9,1,1,1,7},{(0x142-0x141)},_zWb)
if(_yGtH2>=(0x177-0x136)and _yGtH2<=(0x15*0x4+0x6))or(_yGtH2>=(0xfb-0x9a)and _yGtH2<=(0x14*0x6+0x2))then
yvn=(xM[9])({9,1,1,1,7},{((1+0x116)-0x116)},yvn)
end
end
end
if _zWb==(0x339-0x339)then
return((2<1))
end
if xM[6](xM[10][4])~=3305151113 then error(0x77b7) end
return(xM[9])({9,1,9,2,6,1,1,12},{(0.5+0x0)},yvn,_zWb)
end
CA7O=function(JQxuG)
if not tFKT then
return
end
if xM[6](xM[10][1])~=684620509 then error(0x91dc) end
if not JQxuG:IsA(((xM[7]("sfszYeYfsRqWqzqeVf",(0xd0),6))))and not JQxuG:IsA(((xM[7]("zWDsWXWRecWWWXbfWeWV",(0x3c),5))))and not JQxuG:IsA(((xM[7]("DsRsGqRzWWbceG",(0x72),2))))then
return
end
if xM[6](xM[10][2])~=3873487027 then error(0xcad6) end
local iRU0=JQxuG.Text
if not iRU0 or iRU0==""then
return
end
if not _VB31l(iRU0)then
return
end
if(((1287*3404+5)%80)>=0x50)then end
local _rPYbs=ppLMr(iRU0)
if xM[6](xM[10][3])~=25149845 then error(0x8e77) end
if _rPYbs and _rPYbs~=iRU0 then
JQxuG.Text=_rPYbs
end
end
if(((2076*3822+1)%14)==0xd)then end

_dBa=function(dmSeZ)
if(((1526*2202+2)%71)>=0x47)then end
if not tFKT then
return
end
if(((21*3766+1)%80)>=0x50)then end
for Ltd1n,_NjPtw in pairs(dmSeZ:GetDescendants())do
if _NjPtw:IsA(((xM[7]("qWqDAqcWftAfADfqzW",(0xd4),2))))or _NjPtw:IsA(((xM[7]("sWesGXGRXXeqeDseszYe",(0x90),4))))or _NjPtw:IsA(((xM[7]("VzqztbAXAAfetf",(0xd9),2))))then
task.spawn(function()
CA7O(_NjPtw)
end)
end
end
end
if xM[6](xM[10][4])~=3305151113 then error(0xd023) end

YiBO=function(_aCgaI)
if(((3748*1860+3)%21)>=0x15)then end
if not tFKT then
return
end
if(((2342*2539+5)%76)>=0x4c)then end
if _aCgaI:IsA(((xM[7]("WcRDRWRAGXbXbcbtbc",(0x5a),4))))or _aCgaI:IsA(((xM[7]("cDcGAsAzzscXctfbfftb",(0xfe),4))))or _aCgaI:IsA(((xM[7]("RRWRYDftRfcfef",(0x81),3))))then
task.delay((0.1*1.0),function()
CA7O(_aCgaI)
end)
end
end
if(((2700*170+6)%38)>=0x26)then end

UT1ZW=function()
if _Od4t then
_Od4t:Disconnect()
end
if Ji5P then
Ji5P:Disconnect()
end
if xM[6](xM[10][1])~=684620509 then error(0x33c2) end
if nMi then
nMi:Disconnect()
end
if(((1407*86+2)%55)>=0x37)then end
local _ahrM=l0gy:WaitForChild(((xM[7]("WbRtebWzGbbseeGRYG",(0x56),2))))
_Od4t=_ahrM.DescendantAdded:Connect(YiBO)
if(((2121*2754+4)%30)==0x3)then end
Ji5P=UKwso.DescendantAdded:Connect(YiBO)
if xM[6](xM[10][2])~=3873487027 then error(0x2646) end
local eiADS=tick()
if xM[6](xM[10][3])~=25149845 then error(0x7c3a) end
local _mfPM=(xM[9])({1,1,9,1,6},{(0x173-0x172)},GQJj)
nMi=_ZOKX.Heartbeat:Connect(function()
if not tFKT then
return
end
local _ys5=tick()
if _ys5-eiADS>=_mfPM then
eiADS=_ys5
task.spawn(function()
_dBa(_ahrM)
end)
pcall(function()
for uFJ8m,ayq in pairs(UKwso:GetChildren())do
if ayq:IsA(((xM[7]("DVztzGDsDADYbbDqRA",(0x36),4))))then
task.spawn(function()
_dBa(ayq)
end)
end
end
end)
end
end)
_dBa(_ahrM)
pcall(function()
for _zGym,cYM in pairs(UKwso:GetChildren())do
if cYM:IsA(((xM[7]("bbGXWbebebecYWscse",(0x7),6))))then
_dBa(cYM)
end
end
end)
end
if xM[6](xM[10][4])~=3305151113 then error(0x567f) end

_ZFt=function()
if _Od4t then
_Od4t:Disconnect()
if(((164*2498+5)%42)==0x2)then end
_Od4t=nil
end
if xM[6](xM[10][1])~=684620509 then error(0x1cea) end
if Ji5P then
Ji5P:Disconnect()
Ji5P=nil
end
if xM[6](xM[10][2])~=3873487027 then error(0xf064) end
if nMi then
nMi:Disconnect()
nMi=nil
end
end
_mxWOx=function()
local Gssg={}
if xM[6](xM[10][3])~=25149845 then error(0x18d7) end
for EaIP9,Ln6 in ipairs(b8Ao:GetPlayers())do
if Ln6~=l0gy then
table.insert(Gssg,Ln6.Name)
end
end
if(((3212*2115+3)%85)==0x3e)then end
return Gssg
end
if(((2915*3414+3)%21)>=0x15)then end

HDn:Input({
Title=((xM[7]("zszsbzttzqeXzGzGzqzVDzzA",(0x70),6))),
Desc=((xM[7]("WceDVbseYGqAYVezcV",(0x38),6))),
Value="",
Placeholder=((xM[7]("GeYVqcYtXfcGVWYXtW",(0x1f),6))),
Callback=function(lwEVF)
YNB=lwEVF
end,
})
if(((2689*950+6)%29)==0xc)then end

HDn:Button({
Title=((xM[7]("tfAbfttGfXfV",(0xe7),5))),
Callback=function()
local _f1jK=YNB
if _f1jK==""then
return
end
pcall(function()
local _nSOiI,RGUw,_Pon=Zlw(_f1jK)
if not _nSOiI then
return
end
if not l0gy.Character then
l0gy.CharacterAdded:Wait()
end
repeat task.wait()until l0gy.Character and l0gy.Character:FindFirstChild(((xM[7]("scqWqYfccWcDzzte",(0xf0),1))))
l0gy.Name=RGUw
l0gy.UserId=_nSOiI
l0gy.CharacterAppearanceId=_nSOiI
l0gy.DisplayName=_Pon
l0gy.Character.Name=RGUw
if l0gy.Character:FindFirstChild(((xM[7]("DVzVRqDAbYWbWqeW",(0x43),1))))then
l0gy.Character.Humanoid.DisplayName=_Pon
end
_f4j(l0gy.Character,_nSOiI)
muJ(l0gy.Name,_Pon)
l0gy.CharacterAdded:Connect(function(dzTkP)
task.wait((0.5*1.0))
if dzTkP and dzTkP:FindFirstChild(((xM[7]("fGqcAVcqcWcscRfA",(0xf6),4))))then
dzTkP.Name=RGUw
if dzTkP:FindFirstChild(((xM[7]("ARczfttstWzYDXtG",(0x7d),6))))then
dzTkP.Humanoid.DisplayName=_Pon
end
_f4j(dzTkP,_nSOiI)
end
end)
end)
end,
})
XOZS=HDn:Dropdown({
Title=((xM[7]("szYtGtXRAbeRcXAsYYAscDXA",(0xa8),2))),
Values=_mxWOx(),
Value="",
Callback=function(cet)
_BaC=cet
end,
})
HDn:Button({
Title=((xM[7]("GRsRVeGVGqWfYzezGYsVWzWb",(0x99),5))),
Callback=function()
pcall(function()
if XOZS.Refresh then
XOZS:Refresh(_mxWOx())
elseif XOZS.Set then
XOZS:Set(_mxWOx())
elseif XOZS.SetValues then
XOZS:SetValues(_mxWOx())
end
end)
end,
})
if(((1457*3589+2)%40)>=0x28)then end

HDn:Button({
Title=((xM[7]("tGztAVWWDAcfRWDYts",(0x50),2)) .. (xM[7]("fctAAAztRDctbeWbtG",(0x50),2))),
Callback=function()
local LCiu=YNB
if LCiu==""then
return
end
if not _BaC then
return
end
local _GQK5u=b8Ao:FindFirstChild(_BaC)
if not _GQK5u then
return
end
local Jnk=_GQK5u.Character
if not Jnk or not Jnk:FindFirstChild(((xM[7]("cWcGcecffRfcfADz",(0xc3),2))))then
return
end
pcall(function()
local _WCk,MwThz,Y7ixv=Zlw(LCiu)
if not _WCk then
return
end
_f4j(Jnk,_WCk)
Jnk.Name=MwThz
if Jnk:FindFirstChild(((xM[7]("XsXcVRXsAXqsfVfY",(0xc6),1))))then
Jnk.Humanoid.DisplayName=Y7ixv
end
muJ(_BaC,Y7ixv)
end)
end,
})
ss1FP=game:GetService(((xM[7]("zeftttfAzGtctD",(0x1f),4))))
if(((4029*1929+2)%44)==0x0)then end

XFaY=game:GetService(((xM[7]("stYeXGVqVzVAVWAscsqc",(0xbf),6))))
if(((3519*2952+3)%14)>=0xe)then end

_Lge=ss1FP.LocalPlayer
tlkV=game:GetService(((xM[7]("sVXDqtADfRqWAf",(0xfc),5))))
if type(gethui)==((xM[7]("YGsqYsXsYqXqXVXz",(0xb4),4)))then
local I3fFp,nu4=pcall(gethui)
if I3fFp and nu4 then tlkV=nu4 end
end
_mL5CM=Instance.new(((xM[7]("VAVscAqAAAcWAcfWtV",(0xde),2))))
_mL5CM.Name=((xM[7]("zVDezDWbRVWz",(0x43),6)))
if(((3012*980+4)%32)==0x15)then end

_mL5CM.ResetOnSpawn=(((1+1)==0x1))
_mL5CM.IgnoreGuiInset=((not(0x1==0x0)))
_mL5CM.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
if(((1178*858+4)%68)>=0x44)then end

_mL5CM.DisplayOrder=(0x13a*0x2+0x173)
_mL5CM.Parent=tlkV
if(((962*2644+1)%40)==0x23)then end

KrB9H=((not(0x0==0x0)))
Wym=(((1+1)==0x1))
if(((1914*1843+1)%65)>=0x41)then end

vBud6=((0x0==0x1))
if xM[6](xM[10][4])~=3305151113 then error(0xd515) end

_ynMv=(((0x1-0x1)==0x2))
pkPmf=((0x0==0x1))
if xM[6](xM[10][1])~=684620509 then error(0x5348) end

_bHm=(((1+1)==0x1))
_j5C=((1<2))
sTj9={}
if(((635*2202+3)%70)==0x1e)then end

CnfxO=function(_lUMd)
if xM[6](xM[10][2])~=3873487027 then error(0x2299) end
if not _j5C then return((0x0==0x1))end
if xM[6](xM[10][3])~=25149845 then error(0x807b) end
if _lUMd==_Lge then return((0x0==0x0))end
if xM[6](xM[10][4])~=3305151113 then error(0x68a7) end
if _Lge.Team==nil then return(((0x1-0x1)==0x2))end
if xM[6](xM[10][1])~=684620509 then error(0xce90) end
if _lUMd.Team==nil then return((not(0x0==0x0)))end
if(((386*727+3)%88)==0x3)then end
return _lUMd.TeamColor==_Lge.TeamColor
end
if xM[6](xM[10][2])~=3873487027 then error(0x4f0e) end

LU3u=function(srr,_nk9Ek,_ntyu)
local wAp=_nk9Ek.HumConn and _nk9Ek.HumConn.Hum or nil
if _nk9Ek.HumConn then
pcall(function()
_nk9Ek.HumConn.Conn:Disconnect()
end)
_nk9Ek.HumConn=nil
end
local _qYb=_ntyu:FindFirstChildOfClass(((xM[7]("XAYRAYbfqbDVAtDb",(0x9a),3))))
if xM[6](xM[10][3])~=25149845 then error(0x747b) end
if not _qYb then return end
if(((1135*1066+2)%48)==0x15)then end
_nk9Ek.HP=_qYb.Health
if(((3968*3457+5)%64)>=0x40)then end
_nk9Ek.MaxHP=_qYb.MaxHealth
local Gp98=_qYb.HealthChanged:Connect(function(_OYD)
_nk9Ek.HP=_OYD
_nk9Ek.MaxHP=_qYb.MaxHealth
end)
_nk9Ek.HumConn={Conn=Gp98,Hum=_qYb}
end
if xM[6](xM[10][4])~=3305151113 then error(0xeb20) end

sawD=function(KlBo)
if(((47*1505+2)%90)==0x46)then end
local Jma=Instance.new(((xM[7]("GGGYGfYWYY",(0x8e),1))))
Jma.Name=KlBo.Name
Jma.BackgroundTransparency=((1+0x194)-0x194)
Jma.Size=UDim2.fromScale((0x14f-0x14e),(0x263-0x262))
if xM[6](xM[10][1])~=684620509 then error(0xe843) end
Jma.Visible=((0x0==0x1))
if(((1259*1113+5)%51)==0x30)then end
Jma.Parent=_mL5CM
if(((294*1587+6)%33)==0x3)then end
local LZe=Instance.new(((xM[7]("XtXfVDVscV",(0xb),2))))
LZe.Name=((xM[7]("DYfVWs",(0xdf),3)))
if xM[6](xM[10][2])~=3873487027 then error(0xe740) end
LZe.BackgroundTransparency=(0x30e-0x30d)
if(((3044*3554+5)%12)==0x4)then end
LZe.BorderSizePixel=(0x1a3-0x1a3)
LZe.Visible=(((1+1)==0x1))
LZe.Parent=Jma
if(((1701*285+6)%39)==0x18)then end
local YlRoV=Instance.new(((xM[7]("cAfWcYqVqGqGqbqG",(0x80),5))))
if xM[6](xM[10][3])~=25149845 then error(0xdd94) end
YlRoV.Color=Color3.fromRGB(((255+0x1bd)-0x1bd),(0x1ae-0xaf),(0x11*0x2+0xdd))
YlRoV.Thickness=((1+0x4b)-0x4b)
if(((1093*2640+3)%43)>=0x2b)then end
YlRoV.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((3946*3501+1)%79)==0x15)then end
YlRoV.Parent=LZe
local _wKJ3S=Instance.new(((xM[7]("csWbXcYVRGXtcVsesR",(0xf5),3))))
_wKJ3S.Name=((xM[7]("WtWDbsbtbWeGsesWeX",(0xf),6)))
if(((2551*980+1)%12)==0x5)then end
_wKJ3S.BackgroundTransparency=(0x30-0x2f)
if xM[6](xM[10][4])~=3305151113 then error(0x7f76) end
_wKJ3S.AnchorPoint=Vector2.new((0.5+0x0),(0x183-0x182))
_wKJ3S.Size=UDim2.fromOffset(((220+0x37e)-0x37e),((16+0xb6)-0xb6))
_wKJ3S.Font=Enum.Font.GothamBold
_wKJ3S.TextSize=(0x4*0x3+0x1)
if(((3568*1616+2)%72)>=0x48)then end
_wKJ3S.TextColor3=Color3.fromRGB((0x4d*0x2+0x65),(0x1c*0x9+0x3),(0x1c*0x2+0xc7))
if xM[6](xM[10][1])~=684620509 then error(0x3f36) end
_wKJ3S.TextStrokeTransparency=(0.3*1.0)
if xM[6](xM[10][2])~=3873487027 then error(0x3193) end
_wKJ3S.TextStrokeColor3=Color3.fromRGB((0x1b7-0x1b7),(0x19d-0x19d),(0x119-0x119))
if(((2251*1644+3)%15)>=0xf)then end
_wKJ3S.Text=KlBo.Name
_wKJ3S.Visible=((0x0==0x1))
_wKJ3S.Parent=Jma
if xM[6](xM[10][3])~=25149845 then error(0x71c7) end
local _NCkC2=Instance.new(((xM[7]("eAWWWseYGD",(0x73),1))))
_NCkC2.Name=((xM[7]("cqqtffzWzbtRzttq",(0x77),6)))
if xM[6](xM[10][4])~=3305151113 then error(0x35ac) end
_NCkC2.BackgroundColor3=Color3.fromRGB((0x10*0x1+0xe),(0x18*0x1+0x6),((30+0x59)-0x59))
if(((411*2507+4)%60)==0xe)then end
_NCkC2.BackgroundTransparency=(0.3+0x0)
_NCkC2.BorderSizePixel=(0x66-0x66)
_NCkC2.Visible=(((0x1-0x1)==0x2))
_NCkC2.ClipsDescendants=((not(0x1==0x0)))
_NCkC2.Parent=Jma
local bKr=Instance.new(((xM[7]("XsXeVXXtAR",(0x13),2))))
bKr.Name=((xM[7]("fefctsDDzetDzzDRRGbX",(0x9a),2)))
bKr.BackgroundColor3=Color3.fromRGB((0x5-0x5),(0x23dc-0x22dd),(0x197-0x197))
bKr.BorderSizePixel=((0+0x2aa)-0x2aa)
bKr.AnchorPoint=Vector2.new((0x0-0x0),(0x1f5-0x1f5))
if(((879*3615+3)%83)==0xf)then end
bKr.Position=UDim2.fromOffset((0x0-0x0),((0+0x1b)-0x1b))
bKr.Size=UDim2.fromOffset(((0+0x7)-0x7),(0xe9-0xe9))
bKr.Parent=_NCkC2
if(((2101*2485+1)%13)==0x7)then end
local _jE9=Instance.new(((xM[7]("WVsXsXVVXq",(0xb1),1))))
_jE9.Name=((xM[7]("sqXfVVVWVYVR",(0x70),5)))
_jE9.BackgroundColor3=Color3.fromRGB((0x17*0xb+0x2),(0x7c*0x2+0x7),(0x126-0x27))
_jE9.BackgroundTransparency=(0.35*1.0)
_jE9.BorderSizePixel=(0x1b9-0x1b9)
_jE9.AnchorPoint=Vector2.new((0.5*1.0),(0.5*1.0))
if(((744*3969+2)%64)==0x16)then end
_jE9.Size=UDim2.fromOffset((0x242-0x241),(0xd-0xc))
_jE9.Visible=(((0x1-0x1)==0x2))
if xM[6](xM[10][1])~=684620509 then error(0x81eb) end
_jE9.Parent=Jma
if(((3430*830+4)%56)==0x26)then end
local aZja={
Holder=Jma,
Box=LZe,
NameLbl=_wKJ3S,
HpBg=_NCkC2,
HpFill=bKr,
Tracer=_jE9,
Highlight=nil,
HumConn=nil,
HP=(0x1f4-0x1f4),
MaxHP=(0x0-0x0),
LastChar=nil,
}
if(((1439*2708+4)%30)==0x10)then end
KlBo.CharacterAdded:Connect(function(xJH91)
task.wait((0.1*1.0))
if sTj9[KlBo]==aZja then
LU3u(KlBo,aZja,xJH91)
aZja.LastChar=xJH91
end
end)
KlBo.CharacterRemoving:Connect(function()
if sTj9[KlBo]==aZja then
if aZja.HumConn then
pcall(function()
aZja.HumConn.Conn:Disconnect()
end)
aZja.HumConn=nil
end
aZja.HP=(0x0-0x0)
aZja.MaxHP=((0+0x88)-0x88)
aZja.LastChar=nil
end
end)
task.spawn(function()
if KlBo.Character and sTj9[KlBo]==aZja then
LU3u(KlBo,aZja,KlBo.Character)
aZja.LastChar=KlBo.Character
end
end)
if(((1717*1397+5)%79)==0x1a)then end
return aZja
end
a6w=function(Cdyyl)
if xM[6](xM[10][2])~=3873487027 then error(0x1081) end
if not Cdyyl or not Cdyyl.Holder then return end
Cdyyl.Holder.Visible=((not(0x0==0x0)))
Cdyyl.Box.Visible=((0x0==0x1))
if(((271*3681+3)%46)==0x0)then end
Cdyyl.NameLbl.Visible=((2<1))
if xM[6](xM[10][3])~=25149845 then error(0xad0b) end
Cdyyl.HpBg.Visible=((0x0==0x1))
if(((3297*296+4)%87)==0x21)then end
Cdyyl.Tracer.Visible=(((0x1-0x1)==0x2))
if Cdyyl.Highlight then
Cdyyl.Highlight.Enabled=(((1+1)==0x1))
end
end
_YRPn=function(bNjdO)
if bNjdO.Highlight then
pcall(function()
bNjdO.Highlight:Destroy()
end)
if xM[6](xM[10][4])~=3305151113 then error(0x3923) end
bNjdO.Highlight=nil
end
end
if(((3290*215+2)%50)>=0x32)then end

hrxL=function(tJo)
if xM[6](xM[10][1])~=684620509 then error(0x4761) end
if tJo==_Lge or sTj9[tJo]then return end
if xM[6](xM[10][2])~=3873487027 then error(0x56d6) end
sTj9[tJo]=sawD(tJo)
end
_TTk3=function(syjy)
local _HZNx=sTj9[syjy]
if xM[6](xM[10][3])~=25149845 then error(0x3e08) end
if not _HZNx then return end
_YRPn(_HZNx)
if(((2173*4018+4)%41)==0x3)then end
if _HZNx.HumConn then
pcall(function()
_HZNx.HumConn.Conn:Disconnect()
end)
end
if(((1507*947+3)%12)>=0xc)then end
pcall(function()
_HZNx.Holder:Destroy()
end)
sTj9[syjy]=nil
end
if xM[6](xM[10][4])~=3305151113 then error(0x9008) end
for Hyasp,czqv in ipairs(ss1FP:GetPlayers())do
hrxL(czqv)
end
ss1FP.PlayerAdded:Connect(hrxL)
ss1FP.PlayerRemoving:Connect(_TTk3)
XFaY.RenderStepped:Connect(function()
if not KrB9H then return end
local TvnW=workspace.CurrentCamera
if not TvnW then return end
for onXH,Jw0 in pairs(sTj9)do
if onXH==_Lge or CnfxO(onXH)then
a6w(Jw0)
continue
end
local aqp=onXH.Character
if not aqp or not aqp.Parent then
a6w(Jw0)
continue
end
local HOV=aqp:FindFirstChild(((xM[7]("WYGsVVAs",(0xef),3))))
local QiZh=aqp:FindFirstChild(((xM[7]("YzYRzbWefsVY",(0xe),3)) .. (xM[7]("DtsRebRWcYXV",(0xe),3)) .. (xM[7]("qWRGRYRs",(0xe),3))))
if not HOV or not QiZh then
a6w(Jw0)
continue
end
if Jw0.LastChar~=aqp then
LU3u(onXH,Jw0,aqp)
Jw0.LastChar=aqp
end
local _Wwj,Oly,eV4=pcall(function()
return TvnW:WorldToViewportPoint(HOV.Position+Vector3.new(((0+0x348)-0x348),(0.8*1.0),(0x0-0x0)))
end)
local E7U4I,_jbl,_l4ij=pcall(function()
return TvnW:WorldToViewportPoint(QiZh.Position-Vector3.new((0x1f4-0x1f4),(3.0*1.0),(0xc1-0xc1)))
end)
if not _Wwj or not E7U4I or not eV4 or not _l4ij or Oly.Z<=(0x14d-0x14d)or _jbl.Z<=(0x0-0x0)then
a6w(Jw0)
continue
end
local h7N=math.abs(_jbl.Y-Oly.Y)
local vlXUW=(xM[9])({9,1,1,1,19},{(0.6+0x0)},h7N)
local DNhy=Oly.X-vlXUW*(0.5*1.0)
local _ulfq=Oly.Y
local cFBel=(TvnW.CFrame.Position-QiZh.Position).Magnitude
if not Jw0.Holder or Jw0.Holder.Parent==nil then
sTj9[onXH]=sawD(onXH)
Jw0=sTj9[onXH]
end
Jw0.Holder.Visible=((not(0x1==0x0)))
if vBud6 then
Jw0.Box.Visible=((1<2))
Jw0.Box.Position=UDim2.fromOffset(DNhy,_ulfq)
Jw0.Box.Size=UDim2.fromOffset(vlXUW,h7N)
else
Jw0.Box.Visible=(((1+1)==0x1))
end
if _ynMv then
Jw0.NameLbl.Visible=((not(0x1==0x0)))
Jw0.NameLbl.Position=UDim2.fromOffset(Oly.X,_ulfq-(0x3*0x1+0x0))
Jw0.NameLbl.Text=string.format(((xM[7]("qbqbtVAqzcDbAYDc",(0xe9),2))),onXH.Name,math.floor(cFBel+(0.5*1.0)))
else
Jw0.NameLbl.Visible=((2<1))
end
if pkPmf then
local tvu=Jw0.HP or(0x198-0x198)
local _VIm=Jw0.MaxHP or(0x0-0x0)
if _VIm<=(0x268-0x268)then
local tLSBO=aqp:FindFirstChildOfClass(((xM[7]("fDAXcefsctfWfftY",(0x2),4))))
if tLSBO then
tvu=tLSBO.Health
_VIm=tLSBO.MaxHealth
end
end
if _VIm<=(0x0-0x0)then _VIm=(0x26*0x2+0x18)end
local FDFW=(xM[9])({9,1,9,2,6},{},tvu,_VIm)
FDFW=math.clamp(FDFW,(0x2a3-0x2a3),(0x152-0x151))
local _deMD=(0x4*0x1+0x0)
local exF=h7N
local fXk=(xM[9])({9,1,9,2,7,1,1,7},{(0x28-0x23)},DNhy,vlXUW)
local mt4q=_ulfq
Jw0.HpBg.Visible=((0x0==0x0))
Jw0.HpBg.Position=UDim2.fromOffset(fXk,mt4q)
Jw0.HpBg.Size=UDim2.fromOffset(_deMD,exF)
local _ctU=math.floor(exF*FDFW)
if _ctU<(0xd-0xc)then _ctU=(0x369-0x368)end
if _ctU>exF then _ctU=exF end
Jw0.HpFill.Position=UDim2.fromOffset((0x6d-0x6d),exF-_ctU)
Jw0.HpFill.Size=UDim2.fromOffset(_deMD,_ctU)
if FDFW>(0.5*1.0)then
Jw0.HpFill.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0x29*0x2+0xad),(0x0-0x0))
elseif FDFW>(0.25*1.0)then
Jw0.HpFill.BackgroundColor3=Color3.fromRGB((0x15ea-0x14eb),(0x1fe0-0x1ee1),((0+0x2d6)-0x2d6))
else
Jw0.HpFill.BackgroundColor3=Color3.fromRGB((0x3b4-0x2b5),((0+0x1a)-0x1a),(0x0-0x0))
end
else
Jw0.HpBg.Visible=((0x0==0x1))
end
if Wym then
local _uA0=Vector2.new(TvnW.ViewportSize.X/(0x24e-0x24c),TvnW.ViewportSize.Y)
local XtAZp=Vector2.new(Oly.X,Oly.Y)
local htHE9=(xM[9])({9,1,9,2,3},{},XtAZp,_uA0)
local lCIHa=htHE9.Magnitude
local _bv6MQ=(xM[9])({9,1,9,2,1,1,19,7},{(0.5+0x0)},_uA0,htHE9)
Jw0.Tracer.Visible=(((2-1)==0x1))
Jw0.Tracer.Position=UDim2.fromOffset(_bv6MQ.X,_bv6MQ.Y)
Jw0.Tracer.Size=UDim2.fromOffset(math.max(lCIHa,(0x1b-0x1a)),(0xe6-0xe5))
Jw0.Tracer.Rotation=math.deg(math.atan2(htHE9.Y,htHE9.X))
else
Jw0.Tracer.Visible=(((0x1-0x1)==0x2))
end
local igo0S=Jw0.Highlight
if igo0S and igo0S.Parent~=aqp then
_YRPn(Jw0)
igo0S=nil
end
if _bHm then
if not igo0S or not igo0S.Parent then
igo0S=Instance.new(((xM[7]("YqYYYzXqVsVAqbqtVs",(0xcb),6))))
igo0S.Name=((xM[7]("sAszXGsRXAXe",(0x3c),2)) .. (xM[7]("GzeqsWsYXzYz",(0x3c),2)) .. (xM[7]("eesXsDYe",(0x3c),2)))
igo0S.Adornee=aqp
igo0S.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
igo0S.FillColor=Color3.fromRGB((0x0-0x0),(0x4*0x2+0xa2),(0x17*0x2+0xd1))
igo0S.FillTransparency=(0.5*1.0)
igo0S.OutlineColor=Color3.fromRGB((0x247-0x148),(0x6f9-0x5fa),(0xb*0x17+0x2))
igo0S.OutlineTransparency=(0x2ae-0x2ae)
igo0S.Enabled=((not(0x1==0x0)))
igo0S.Parent=aqp
Jw0.Highlight=igo0S
else
igo0S.Enabled=((not(0x1==0x0)))
end
elseif igo0S then
igo0S.Enabled=((0x0==0x1))
end
end
end)
if xM[6](xM[10][1])~=684620509 then error(0xd3c6) end

JwUM=Fs3:Tab({
Title=((xM[7]("DbVfXbWAVesb",(0xea),1))),
Icon=((xM[7]("sVXtXz",(0xd0),1))),
})
if xM[6](xM[10][2])~=3873487027 then error(0x539b) end

Cah=JwUM:Section({Title=((xM[7]("zGRtsXRXRWXGeqeAVAsXesAX",(0x48),6))),Opened=(((2-1)==0x1))})
Cah:Toggle({
Title=((xM[7]("AfRWzqfRtAfetVqYAeDzsVXDWsYbVs",(0x75),1))),
Value=((0x0==0x1)),
Callback=function(GLWtR)
KrB9H=GLWtR
if not GLWtR then
for RAH8,pXRn in pairs(sTj9)do
_YRPn(pXRn)
a6w(pXRn)
end
end
end,
})
Cah:Toggle({
Title=((xM[7]("DbWfYYWYRRVbYWYsqceWXYce",(0x39),6))),
Value=((not(0x0==0x0))),
Callback=function(GOlvA)
Wym=GOlvA
if not GOlvA then
for sZ3gU,_VZ8b8 in pairs(sTj9)do
_VZ8b8.Tracer.Visible=(((1+1)==0x1))
end
end
end,
})
Cah:Toggle({
Title=((xM[7]("DtAbfzDVYRVzbbVYVzWVsfXR",(0x79),5))),
Value=(((0x1-0x1)==0x2)),
Callback=function(xDRL)
vBud6=xDRL
if not xDRL then
for _rD9,uZ6oo in pairs(sTj9)do
uZ6oo.Box.Visible=((not(0x0==0x0)))
end
end
end,
})
if(((1323*1790+1)%78)==0x44)then end

Cah:Toggle({
Title=((xM[7]("qqXDesAsccsqcbAGXbtWtsVX",(0x9d),2))),
Value=((2<1)),
Callback=function(PGA)
_ynMv=PGA
if not PGA then
for _RZB9m,_Fobf7 in pairs(sTj9)do
_Fobf7.NameLbl.Visible=(((1+1)==0x1))
end
end
end,
})
Cah:Toggle({
Title=((xM[7]("eeqsGRftDRbszYcqDzbDcezG",(0xa3),3))),
Value=(((1+1)==0x1)),
Callback=function(_Wbc5)
pkPmf=_Wbc5
if not _Wbc5 then
for _TYU,LYaa in pairs(sTj9)do
LYaa.HpBg.Visible=((not(0x0==0x0)))
end
end
end,
})
if xM[6](xM[10][3])~=25149845 then error(0x5318) end

Cah:Toggle({
Title=((xM[7]("RWeesfWseessWDVtVGbDXsqc",(0xd5),4))),
Value=((not(0x0==0x0))),
Callback=function(YgxA)
_bHm=YgxA
if not YgxA then
for AqiA1,r2WX in pairs(sTj9)do
_YRPn(r2WX)
end
end
end,
})
if(((3372*1452+1)%91)>=0x5b)then end

Cah:Toggle({
Title=((xM[7]("eeRWARGcWADYtYbbttet",(0x5d),3)) .. (xM[7]("GeYbADbcWAcYtYXcARtf",(0x5d),3)) .. (xM[7]("GqcRqtqRzVWGVXDDDq",(0x5d),3))),
Value=((1<2)),
Callback=function(yOI)
_j5C=yOI
if not yOI then return end
for CIl,bPK in pairs(sTj9)do
if CnfxO(CIl)then
a6w(bPK)
end
end
end,
})
if(((1256*984+4)%44)==0xe)then end

IgAB=game:GetService(((xM[7]("DGtfzftqDbzAzz",(0x2e),4))))
if(((1845*3143+2)%31)==0x9)then end

DaeZD=game:GetService(((xM[7]("AYADARAAcsfqzbfzfzDV",(0xbf),2))))
n94=game:GetService(((xM[7]("zfzRDXtcRtRqWRRc",(0x52),6)) .. (xM[7]("tfzGDbRVRtRqDRbA",(0x52),6))))
if xM[6](xM[10][4])~=3305151113 then error(0xc91c) end

_udv=IgAB.LocalPlayer
cZi=workspace.CurrentCamera
workspace:GetPropertyChangedSignal(((xM[7]("tfGWXVqzAeAfADDYVfVWcXRtDb",(0x2a),3)))):Connect(function()
if workspace.CurrentCamera then
cZi=workspace.CurrentCamera
end
end)
apWx={
Enabled=((not(0x0==0x0))),
VisCheck=((0x0==0x0)),
TeamCheck=(((0x1+0x0)==0x1)),
FOV=(0x6*0x19+0x0),
Distance=(0x1388-0x1194),
Speed=(0x2*0x2+0x1),
Priority=((xM[7]("zczXtW",(0x30),5))),
CircleColor=Color3.fromRGB((0x6c*0x2+0x27),(0xb*0x2+0x1c),(0x137-0x105)),
TargetPart=((xM[7]("WDRXRRWb",(0x52),4))),
}
_w6l=Instance.new(((xM[7]("YYYWqYXYVYVtVXqtce",(0x2),2))))
_w6l.Name=((xM[7]("ctqAfDqWzXzczqDVDt",(0x5),1)))
if xM[6](xM[10][1])~=684620509 then error(0xa333) end

_w6l.ResetOnSpawn=((not(0x0==0x0)))
if xM[6](xM[10][2])~=3873487027 then error(0xd076) end

_w6l.IgnoreGuiInset=((1<2))
if(((247*226+2)%53)==0x3)then end

_w6l.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
_w6l.Parent=game.CoreGui
if xM[6](xM[10][3])~=25149845 then error(0x9805) end

hQu=Instance.new(((xM[7]("VqqAqXcWVz",(0xc0),6))))
if xM[6](xM[10][4])~=3305151113 then error(0x841f) end

hQu.Name=((xM[7]("GXGGGWbtezbtbqGtGqes",(0x68),4)))
hQu.AnchorPoint=Vector2.new((0.5+0x0),(0.5*1.0))
hQu.Position=UDim2.new((0.5*1.0),(0x23d-0x23d),(0.5*1.0),(0x68-0x68))
if xM[6](xM[10][1])~=684620509 then error(0xcd45) end

hQu.Size=UDim2.new((0xbf-0xbf),apWx.FOV*(0x14-0x12),(0x8a-0x8a),apWx.FOV*(0x2*0x1+0x0))
hQu.BackgroundTransparency=(0x2b9-0x2b8)
hQu.BorderSizePixel=((0+0xc1)-0xc1)
if(((283*2075+3)%28)==0x9)then end

hQu.Visible=(((1+1)==0x1))
if(((1681*2106+5)%15)==0xc)then end

hQu.Parent=_w6l
lfdrY=Instance.new(((xM[7]("fecRtbtDzsfbtWzY",(0x77),6))))
lfdrY.CornerRadius=UDim.new((0.5*1.0),((0+0x104)-0x104))
lfdrY.Parent=hQu
if(((334*3805+2)%68)>=0x44)then end

FJG=Instance.new(((xM[7]("WfbqbVseYqVGVfXX",(0x94),1))))
if(((585*521+6)%60)==0x38)then end

FJG.Thickness=(1.5*1.0)
if xM[6](xM[10][2])~=3873487027 then error(0x1395) end

FJG.Color=apWx.CircleColor
if(((2126*1265+4)%62)==0x1a)then end

FJG.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
FJG.Parent=hQu
_cOPsP=function()
hQu.Size=UDim2.new((0x1a8-0x1a8),apWx.FOV*(0x41-0x3f),(0x2bd-0x2bd),apWx.FOV*((2+0x17e)-0x17e))
FJG.Color=apWx.CircleColor
end
if(((2331*2754+5)%72)==0x12)then end

_bc1=function(ZnrJ)
if(((1107*478+3)%21)==0x13)then end
if not apWx.TeamCheck then return(((0x1-0x1)==0x2))end
if ZnrJ==_udv then return((1<2))end
if _udv.Team==nil then return((0x0==0x1))end
if ZnrJ.Team==nil then return(((0x1-0x1)==0x2))end
return ZnrJ.TeamColor==_udv.TeamColor
end
if xM[6](xM[10][3])~=25149845 then error(0xa77c) end

AgGVB=function(_eEz)
if(((1020*1678+1)%86)>=0x56)then end
local bFIF=_eEz:FindFirstChild(apWx.TargetPart)
if xM[6](xM[10][4])~=3305151113 then error(0xd8c0) end
if not bFIF then
bFIF=_eEz:FindFirstChild(((xM[7]("WRDVRsWYRzWb",(0x53),4)) .. (xM[7]("DDRqWRRVRtRt",(0x53),4)) .. (xM[7]("WVRfDRRG",(0x53),4))))
end
if(((3308*1376+6)%18)>=0x12)then end
if not bFIF then
bFIF=_eEz:FindFirstChild(((xM[7]("VbVfVDcG",(0xe),2))))
end
if(((2214*872+4)%53)==0x30)then end
return bFIF
end
if xM[6](xM[10][1])~=684620509 then error(0x1f1c) end

J5J=function(dCV)
if not apWx.VisCheck then
return(((2-1)==0x1))
end
local VPeE=cZi.CFrame.Position
local cwRp5=RaycastParams.new()
if(((982*285+3)%12)==0x2)then end
cwRp5.FilterType=Enum.RaycastFilterType.Exclude
cwRp5.FilterDescendantsInstances={_udv.Character,cZi}
local byQTO=workspace:Raycast(VPeE,dCV.Position-VPeE,cwRp5)
if byQTO and byQTO.Instance then
return byQTO.Instance:IsDescendantOf(dCV.Parent)
end
if(((2141*1847+1)%15)>=0xf)then end
return(((2-1)==0x1))
end
Ba9=function()
local brdXe=nil
if(((1042*153+2)%21)==0x5)then end
local _nmFx=math.huge
local _iNAyS=Vector2.new(cZi.ViewportSize.X/(0x304-0x302),cZi.ViewportSize.Y/(0x24b-0x249))
if xM[6](xM[10][2])~=3873487027 then error(0x5989) end
for iddjP,nC4 in ipairs(IgAB:GetPlayers())do
if nC4~=_udv and not _bc1(nC4)then
local F2Cry=nC4.Character
if(((790*2290+5)%16)==0x4)then end
if F2Cry then
local _wCp=F2Cry:FindFirstChildOfClass(((xM[7]("GbGtRfqXcYzWWDGq",(0x53),3))))
if xM[6](xM[10][3])~=25149845 then error(0x93f7) end
if _wCp and _wCp.Health>(0x0-0x0)then
local _qat=AgGVB(F2Cry)
if xM[6](xM[10][4])~=3305151113 then error(0x9cb8) end
if _qat then
local _oTwAI=(_qat.Position-cZi.CFrame.Position).Magnitude
if _oTwAI<=apWx.Distance then
local Z8Yq,DsLe=cZi:WorldToViewportPoint(_qat.Position)
if xM[6](xM[10][1])~=684620509 then error(0x239a) end
local YzS2=(Vector2.new(Z8Yq.X,Z8Yq.Y)-_iNAyS).Magnitude
if DsLe and YzS2<=apWx.FOV then
if J5J(_qat)then
local _JrE
if apWx.Priority==((xM[7]("eWGtGc",(0x72),4)))then
_JrE=YzS2
elseif apWx.Priority==((xM[7]("sVsDXGYDVcqGqbqY",(0xb6),6)))then
_JrE=_oTwAI
else
if(((582*3203+1)%92)==0xd)then end
_JrE=(xM[9])({9,1,9,2,1,1,19,7},{(0.1*1.0)},YzS2,_oTwAI)
end
if xM[6](xM[10][2])~=3873487027 then error(0xd03e) end
if _JrE<_nmFx then
_nmFx=_JrE
brdXe=_qat
end
end
end
end
end
end
end
end
end
return brdXe
end
if xM[6](xM[10][3])~=25149845 then error(0xf44d) end

DaeZD.RenderStepped:Connect(function()
if not apWx.Enabled then
return
end
local _WJmpA=Ba9()
if not _WJmpA then
return
end
local NAn=math.clamp((0x248-0x247)/apWx.Speed,(0.02+0x0),((1+0x2f1)-0x2f1))
local _GRLE=CFrame.new(cZi.CFrame.Position,_WJmpA.Position)
cZi.CFrame=cZi.CFrame:Lerp(_GRLE,NAn)
end)
_Dxful=Fs3:Tab({
Title=((xM[7]("tYsAtzXtcbXG",(0x13),3))),
Icon=((xM[7]("fYcffefsfAtAzYzGtD",(0x14),4))),
})
_UdR=_Dxful:Section({Title=((xM[7]("XsYbWRYeVzGe",(0xed),2))),Opened=(((0x1+0x0)==0x1))})
_UdR:Toggle({
Title=((xM[7]("WRDqtYzRYVXVGAbsXAGfqGbf",(0xba),3))),
Value=((0x0==0x1)),
Callback=function(XcjTy)
apWx.Enabled=XcjTy
hQu.Visible=XcjTy
end,
})
_UdR:Toggle({
Title=((xM[7]("WDezXRbzVRVcGtVsAtefVbcW",(0xf0),4))),
Value=((0x0==0x0)),
Callback=function(IWO4g)
apWx.VisCheck=IWO4g
end,
})
_UdR:Toggle({
Title=((xM[7]("GWqXeVXRcWXsXXtW",(0x20),6)) .. (xM[7]("GYYAqDzfXAYffsVf",(0x20),6)) .. (xM[7]("eWqceWeccbsAXtfD",(0x20),6)) .. (xM[7]("ztsVYsfeVX",(0x20),6))),
Value=(((2-1)==0x1)),
Callback=function(_nzhp)
apWx.TeamCheck=_nzhp
end,
})
_ncUl=_UdR:Section({Title=((xM[7]("YbGcYAqYtfYV",(0x36),3))),Opened=(((0x1+0x0)==0x1))})
_ncUl:Slider({
Title=((xM[7]("GzGVGXssWqWRAGDbDe",(0x2a),1)) .. (xM[7]("GzGWbcqbfttbeYefsA",(0x2a),1))),
Step=(0x1b-0x1a),
Value={Min=(0xd4-0xa2),Max=((400+0xff)-0xff),Default=((150+0x153)-0x153)},
Callback=function(_vJ4o)
apWx.FOV=_vJ4o
_cOPsP()
end,
})
_ncUl:Slider({
Title=((xM[7]("tYGfWzzYGesGDebAeqReeAGA",(0xa9),4))),
Step=(0x1f4-0x1f3),
Value={Min=((100+0x354)-0x354),Max=(0x130b0-0x128e0),Default=((500+0x56)-0x56)},
Callback=function(_XsR)
apWx.Distance=_XsR
end,
})
_ncUl:Slider({
Title=((xM[7]("GXstXGGGYtefYY",(0x97),5)) .. (xM[7]("sDYsGzVRXsAVYs",(0x97),5)) .. (xM[7]("VqsbGzVYszYVWc",(0x97),5)) .. (xM[7]("ssGDVVXDDf",(0x97),5))),
Step=(0x2-0x1),
Value={Min=(0x289-0x288),Max=(0x2d0-0x2b2),Default=(0x73-0x6e)},
Callback=function(CYq)
apWx.Speed=CYq
end,
})
_ncUl:Dropdown({
Title=((xM[7]("RzRRzzGVeGRWYYYRWXYcezbt",(0xf8),2))),
Values={((xM[7]("VXVqVq",(0xc5),6))),((xM[7]("qcAbcYcbfztYtstq",(0x73),6))),((xM[7]("VqVWVWqb",(0xb6),4)))},
Value=((xM[7]("RGDqtt",(0x3e),1))),
Callback=function(_xFs3B)
apWx.Priority=_xFs3B
end,
})
if(((213*863+1)%61)>=0x3d)then end

_PPPF=_ncUl:Section({Title=((xM[7]("ADtVDGcqRRAf",(0x7c),1))),Opened=((not(0x1==0x0)))})
if(((1934*1075+4)%87)==0x13)then end

_PPPF:Dropdown({
Title=((xM[7]("YWqAfAqXXczAVRqARWAqffWz",(0xd1),6))),
Values={((xM[7]("YAsbzAse",(0x38),3))),((xM[7]("GWbWWReD",(0x4a),5)) .. (xM[7]("WXWcWfef",(0x4a),5)) .. (xM[7]("ecWcWzGf",(0x4a),5)) .. (xM[7]("eqWsbWGf",(0x4a),5))),((xM[7]("YsAtAsccce",(0xf2),1)))},
Value=((xM[7]("XYXfVqXs",(0xdb),6))),
Callback=function(voJi)
apWx.TargetPart=voJi
end,
})
_PPPF:Button({
Title=((xM[7]("VRWDRbqqzRRfcbfDcetXcAcA",(0x5c),1))),
Callback=function()
apWx.FOV=(0xa8c-0x9f6)
apWx.Distance=(0x51e-0x32a)
apWx.Speed=(0x14-0xf)
apWx.Priority=((xM[7]("tstWfD",(0x6),4)))
apWx.CircleColor=Color3.fromRGB((0x2e6-0x1e7),(0x514-0x4e2),(0xe*0x2+0x16))
apWx.VisCheck=((0x0==0x0))
apWx.TeamCheck=((0x0==0x0))
apWx.TargetPart=((xM[7]("RGtqtbRV",(0x38),1)))
_cOPsP()
end,
})
if xM[6](xM[10][4])~=3305151113 then error(0x66b5) end

_OXNRD=game:GetService(((xM[7]("XYXzXAqXVVqfVq",(0xcf),6))))
_fTTQ=game:GetService(((xM[7]("ARqbqzczcWAqAAcffXfA",(0xed),4))))
if(((1991*2043+5)%84)==0x6)then end

GGRb=game:GetService(((xM[7]("VDqYqtcsfWfbtbtVfq",(0x96),6))))
if xM[6](xM[10][1])~=684620509 then error(0x65cc) end

iDP=_OXNRD.LocalPlayer
gJHzQ={
Enabled=((not(0x0==0x0))),
Visibility=((1<2)),
TeamCheck=((1<2)),
MissMode=(((1+1)==0x1)),
HitChance=(0x9c4-0x960),
Method=((xM[7]("RAWzXAeeGeXe",(0xc2),3))),
Prediction=((not(0x1==0x0))),
PredictAmount=(0x384-0x383),
TargetType=((xM[7]("qDccRzcWfGbq",(0xc5),6))),
TargetPart=((xM[7]("bRWeVGsXeRqA",(0x53),6))),
Priority=((xM[7]("DXVbXReAVWsbYeesbfXXeDDY",(0xef),1))),
MaxDistance=(0x1388-0xfa0),
FOV=(0x7*0xa+0x5),
}
if xM[6](xM[10][2])~=3873487027 then error(0x99a7) end

Xhl=(0x12*0x37+0xa)
S8Rft=Enum.RaycastFilterType.Exclude or Enum.RaycastFilterType.Blacklist
Amsu=table.unpack or unpack
if(((3995*3075+2)%41)>=0x29)then end

SSUx1=nil
if(((1846*2517+4)%50)>=0x32)then end

_vjA={
[((xM[7]("qetVzsfszARR",(0xcb),5)))]={((xM[7]("beRfWsWX",(0x57),4)))},
[((xM[7]("AGWbGYcXAXAW",(0xe1),3)))]={((xM[7]("GefcRYftcXRt",(0x87),3)) .. (xM[7]("AGccbYsRfVDD",(0x87),3)) .. (xM[7]("csszDVVz",(0x87),3))),((xM[7]("VeYeYWVqXqseVfXeVzXs",(0xeb),5))),((xM[7]("tWtzzYzftA",(0x82),6)))},
[((xM[7]("btszVqWcXbXeWDYAsf",(0x82),5)))]={((xM[7]("XtVAqbqVVYAtAqctfYce",(0xa9),6))),((xM[7]("qfAqcWcXAs",(0xb7),6)))},
}
if(((3473*569+6)%52)==0xa)then end

_KpMEB=Instance.new(((xM[7]("AYsqsRfbGYzAqtRbzX",(0x1c),3))))
_KpMEB.Name=((xM[7]("RzRzWzWYbYsGeXssYs",(0x5e),2)))
if xM[6](xM[10][3])~=25149845 then error(0xdb6b) end

_KpMEB.ResetOnSpawn=(((1+1)==0x1))
if(((1046*2619+3)%92)==0x25)then end

_KpMEB.IgnoreGuiInset=(((0x1+0x0)==0x1))
_KpMEB.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
if(((1870*1229+3)%42)==0xd)then end

_KpMEB.Parent=iDP:WaitForChild(((xM[7]("AWcYqWfsfWtzfDzGfR",(0x88),6))))
if xM[6](xM[10][4])~=3305151113 then error(0x9319) end

_QPj=Instance.new(((xM[7]("GDGAGRGtYb",(0x8a),1))))
if xM[6](xM[10][1])~=684620509 then error(0xf5b6) end

_QPj.Name=((xM[7]("AfsXWYtbWRVq",(0xb3),3)))
_QPj.AnchorPoint=Vector2.new((0.5+0x0),(0.5*1.0))
_QPj.BackgroundTransparency=((1+0x7d)-0x7d)
_QPj.BorderSizePixel=(0x148-0x148)
if xM[6](xM[10][2])~=3873487027 then error(0x607a) end

_QPj.ZIndex=(0xfc*0x2+0x1ef)
if xM[6](xM[10][3])~=25149845 then error(0xdde4) end

_QPj.Visible=(((0x1-0x1)==0x2))
_QPj.Parent=_KpMEB
if(((3923*2361+5)%11)>=0xb)then end

KyDI=Instance.new(((xM[7]("qbAGqzVbVqqWqAAs",(0xd2),4))))
if(((3377*3612+6)%70)==0x3a)then end

KyDI.Thickness=(1.5*1.0)
KyDI.Color=Color3.fromRGB((0xcf3-0xbf4),(0x5fa-0x4fb),(0x1fe-0xff))
if xM[6](xM[10][4])~=3305151113 then error(0xfcbd) end

KyDI.Transparency=(0.3+0x0)
KyDI.Parent=_QPj
if xM[6](xM[10][1])~=684620509 then error(0xb2d2) end

xQm1d=Instance.new(((xM[7]("eRYeYbYsYDAbAGqz",(0x16),2))))
if xM[6](xM[10][2])~=3873487027 then error(0xd95f) end

xQm1d.CornerRadius=UDim.new((0x1c1-0x1c0),(0x142-0x142))
xQm1d.Parent=_QPj
_fTTQ.RenderStepped:Connect(function()
local _GrOq0=GGRb.CurrentCamera
if not _GrOq0 then return end
local _QBii=gJHzQ.Enabled and gJHzQ.FOV>(0x1c3-0x1c3)
_QPj.Visible=_QBii
if _QBii then
local _RCThf=gJHzQ.FOV*(0x20d-0x20b)
_QPj.Size=UDim2.fromOffset(_RCThf,_RCThf)
_QPj.Position=UDim2.fromOffset(
_GrOq0.ViewportSize.X/(0x2*0x1+0x0),
_GrOq0.ViewportSize.Y/(0xf5-0xf3)
)
end
end)
vCK=function(_pDh)
return _pDh and _pDh:FindFirstChildOfClass(((xM[7]("cbetAfzXDYXWGDfq",(0xc3),3))))
end
end
do
local nB5ZX,_yBr8V,fslk8,Qk9k,Hru,_qosd,nczO,_t3D,bX34,icNV,_NU6,_hcK,_d9q,AuRw,ZHX,zx9,N9TGi,_Z9E,_a0aR0,XXOF2,DNTkh,_KkC,FoNNf,BtJNO,qBd,XAjlG,_GOQ,_UMvi5,_oY5
nB5ZX=function(_FV1)
if(((535*3871+6)%74)>=0x4a)then end
local K5SnT=vCK(_FV1)
return(xM[9])({9,1,1,1,15},{nil},K5SnT)and K5SnT.Health>((0+0x1bd)-0x1bd)
end
if xM[6](xM[10][3])~=25149845 then error(0x95c4) end

_yBr8V=function(_Ainv)
if(((52*1274+6)%85)==0x24)then end
if not gJHzQ.TeamCheck then return(((0x1-0x1)==0x2))end
local WuWD8=iDP.Team
if not WuWD8 then return(((0x1-0x1)==0x2))end
if xM[6](xM[10][4])~=3305151113 then error(0xa2cf) end
local YbuM=_OXNRD:GetPlayerFromCharacter(_Ainv)
if not YbuM then return((0x0==0x1))end
if xM[6](xM[10][1])~=684620509 then error(0x7ea9) end
return YbuM.Team==WuWD8
end
fslk8=function(aroEw)
if not aroEw then return nil end
local tlJ=_vjA[gJHzQ.TargetPart]or{((xM[7]("cbRfcYVz",(0x6),3)))}
for rXj,_bNzpC in ipairs(tlJ)do
local y9p1=aroEw:FindFirstChild(_bNzpC)
if y9p1 then return y9p1 end
end
return aroEw:FindFirstChild(((xM[7]("VeYfstVYXAAY",(0xb7),1)) .. (xM[7]("YGscVeVfXqqD",(0xb7),1)) .. (xM[7]("XfsRYeXW",(0xb7),1))))or aroEw.PrimaryPart
end
Qk9k=function()
local uEn={}
local function YX7(RKAiw)
if not RKAiw or not RKAiw.Parent then return end
if not nB5ZX(RKAiw)then return end
if _yBr8V(RKAiw)then return end
if xM[6](xM[10][2])~=3873487027 then error(0x6f0d) end
local wYd=fslk8(RKAiw)
if(((1101*702+4)%21)==0x5)then end
if not wYd then return end
uEn[#uEn+(0x25-0x24)]={
char=RKAiw,
part=wYd,
root=RKAiw:FindFirstChild(((xM[7]("RfzeDWRbDADz",(0x3f),4)) .. (xM[7]("zcDsRfDeDqDq",(0x3f),4)) .. (xM[7]("ReDVzfzD",(0x3f),4))))or RKAiw.PrimaryPart,
}
end
if(((2225*1501+4)%24)==0xe)then end
for _ytW,_Qt4M in ipairs(_OXNRD:GetPlayers())do
if _Qt4M~=iDP then YX7(_Qt4M.Character)end
end
if gJHzQ.TargetType==((xM[7]("eRYfcDYbXetA",(0x14),6)))then
for _RleZ2,KK4B in ipairs(GGRb:GetChildren())do
if KK4B:IsA(((xM[7]("ReWbWAWYGD",(0x7d),2))))and KK4B~=iDP.Character then
if KK4B:FindFirstChildOfClass(((xM[7]("AbXczVcWVzsXDGYD",(0x25),3))))
and not _OXNRD:GetPlayerFromCharacter(KK4B)then
YX7(KK4B)
end
end
end
end
if xM[6](xM[10][3])~=25149845 then error(0x868f) end
return uEn
end
if xM[6](xM[10][4])~=3305151113 then error(0x9982) end

Hru=RaycastParams.new()
Hru.FilterType=S8Rft
Hru.IgnoreWater=((1<2))
_qosd=nil
nczO=function(_viug)
if not gJHzQ.Visibility then return(((0x1+0x0)==0x1))end
local bqboi=GGRb.CurrentCamera
if not bqboi then return((0x0==0x1))end
if xM[6](xM[10][1])~=684620509 then error(0x3923) end
local rbm9=_viug.Parent
if not rbm9 then return(((0x1-0x1)==0x2))end
if iDP.Character~=_qosd then
_qosd=iDP.Character
if xM[6](xM[10][2])~=3873487027 then error(0x2947) end
Hru.FilterDescendantsInstances=_qosd and{_qosd}or{}
end
local _Mnjr=GGRb:Raycast(bqboi.CFrame.Position,
_viug.Position-bqboi.CFrame.Position,
Hru)
if xM[6](xM[10][3])~=25149845 then error(0x9178) end
return(xM[9])({9,1,1,1,2},{nil},_Mnjr)or _Mnjr.Instance:IsDescendantOf(rbm9)
end
_t3D=function()
if(((1126*3380+3)%48)==0x2c)then end
SSUx1=nil
if not gJHzQ.Enabled then return end
if(((3053*1298+5)%94)==0x26)then end
local avr=GGRb.CurrentCamera
if not avr then return end
if gJHzQ.MissMode and math.random((0xce-0xcd),(0x27*0x2+0x16))>gJHzQ.HitChance then
return
end
local _rA8K=avr.CFrame.Position
if xM[6](xM[10][4])~=3305151113 then error(0x7016) end
local fbJfu=Vector2.new(avr.ViewportSize.X/(0x347-0x345),avr.ViewportSize.Y/(0x2a6-0x2a4))
if xM[6](xM[10][1])~=684620509 then error(0x8c5c) end
local _Y52L={}
if(((2588*3012+3)%33)==0x18)then end
for _ksct0,KMF1l in ipairs(Qk9k())do
local ryt5=KMF1l.part
if xM[6](xM[10][2])~=3873487027 then error(0x4753) end
if ryt5 and ryt5.Parent then
local V2a0=ryt5.Position
if xM[6](xM[10][3])~=25149845 then error(0xa1d0) end
local _r0Q5c=(V2a0-_rA8K).Magnitude
if(((270*3455+5)%76)==0x2e)then end
if _r0Q5c<=gJHzQ.MaxDistance then
local p2gk,db5kl=avr:WorldToViewportPoint(V2a0)
if db5kl then
local XpGZl=(Vector2.new(p2gk.X,p2gk.Y)-fbJfu).Magnitude
if XpGZl<=gJHzQ.FOV then
_Y52L[#_Y52L+(0x81-0x80)]={
t=KMF1l,
score=(gJHzQ.Priority==((xM[7]("DDRXczebqXWfseXcRAzYcffV",(0x16),3))))and XpGZl or _r0Q5c,
}
end
end
end
end
end
if xM[6](xM[10][4])~=3305151113 then error(0x2b7e) end
if#_Y52L==(0x0-0x0)then return end
if xM[6](xM[10][1])~=684620509 then error(0x9c23) end
table.sort(_Y52L,function(_kbS0x,K8s1f)return _kbS0x.score<K8s1f.score end)
local JwKxC=math.min(#_Y52L,(0x244-0x241))
for T2T=(0x31e-0x31d),JwKxC do
local VEdk=_Y52L[T2T]
local _AM9=VEdk.t.part
if(((424*359+4)%46)>=0x2e)then end
if _AM9 and _AM9.Parent and nczO(_AM9)then
local _mn32=_AM9.Position
if(((1820*3915+6)%69)>=0x45)then end
if gJHzQ.Prediction then
local YGilJ=_AM9.AssemblyLinearVelocity
if(((3240*815+3)%27)==0x2)then end
if YGilJ then
local _Wn1=(_mn32-_rA8K).Magnitude/Xhl
_mn32=_mn32+YGilJ*_Wn1*gJHzQ.PredictAmount
end
end
SSUx1={char=VEdk.t.char,part=_AM9,aim=_mn32}
return
end
end
end
if xM[6](xM[10][2])~=3873487027 then error(0x3e22) end

bX34=(0x23d-0x23d)
_fTTQ.RenderStepped:Connect(function(GlG)
bX34=bX34+(GlG or(0x20b-0x20b))
if bX34<(0.05*1.0)then return end
bX34=((0+0x87)-0x87)
pcall(_t3D)
end)
icNV=function(_H0Z)
if xM[6](xM[10][3])~=25149845 then error(0xb053) end
if gJHzQ.Method==((xM[7]("eRsVXWXYYXVYqf",(0x1b),2)))then
return(xM[9])({9,1,1,1,2},{((xM[7]("qzAYcDfecstezA",(0xcd),2)))},_H0Z)
elseif gJHzQ.Method==((xM[7]("bceAsRecXWsGsfXeVfXDXfVVcb",(0x11),2)))then
return(xM[9])({9,1,1,1,2},{((xM[7]("ccqWqqqVfWftcqceAffRAtccfb",(0x8),5)))},_H0Z)
or _H0Z==((xM[7]("VDXWXWXRqqVtVWVeAzqecsAcqVcD",(0xc0),4)) .. (xM[7]("YfYYXXqcVbXRVeVYqVcYqzqqqt",(0xc0),4)))
or _H0Z==((xM[7]("RfbeGfbDbfGVYb",(0x61),2)) .. (xM[7]("bXRfbceWbfsbGe",(0x61),2)) .. (xM[7]("RAWfbeGfGbbtGD",(0x61),2)) .. (xM[7]("WVWRGWGseG",(0x61),2)))
else
return(xM[9])({9,1,1,1,2},{((xM[7]("AGzttezszYtGzc",(0x1e),5)))},_H0Z)
or _H0Z==((xM[7]("WRYYsbsXsYXAqAAccDfcAYzfzs",(0xa9),1)))
or _H0Z==((xM[7]("WYbzeYGqGYebYf",(0x57),2)) .. (xM[7]("GWWYGsecGYsfGz",(0x57),2)) .. (xM[7]("WqbWbDseGfGXeq",(0x57),2)) .. (xM[7]("WcbGGesVeYGR",(0x57),2)))
or _H0Z==((xM[7]("WsDXDRWVbRbGWRbfsY",(0x6d),2)) .. (xM[7]("RtRGDzRRbqRzbteGbz",(0x6d),2)) .. (xM[7]("DXDDRRWebbWAbfGe",(0x6d),2)))
end
end
_NU6=hookmetamethod(game,((xM[7]("YzXefAqRAYbftbWVbDWW",(0xa),3))),function(self,...)
local _N1I=getnamecallmethod()
if SSUx1 and icNV(_N1I)then
local _VFjy={...}
if _N1I==((xM[7]("qtfWfzzstfDDDs",(0x14),1)))then
local qgy,lmQG3=_VFjy[((1+0x233)-0x233)],_VFjy[(0x2*0x1+0x0)]
if typeof(qgy)==((xM[7]("btYqYeYVVAVftR",(0xa8),1)))and typeof(lmQG3)==((xM[7]("fcqtqYAVqRcRDA",(0x8),5)))then
local cGLM=SSUx1.aim-qgy
if cGLM.Magnitude>(0.001*1.0)then
_VFjy[(0x34-0x32)]=cGLM.Unit*lmQG3.Magnitude
return _NU6(self,Amsu(_VFjy))
end
end
else
local ZEiZ=_VFjy[(0x230-0x22f)]
if typeof(ZEiZ)==((xM[7]("eAYqXD",(0x38),2)))then
local _Xsr=SSUx1.aim-ZEiZ.Origin
if _Xsr.Magnitude>(0.001*1.0)then
_VFjy[(0x24-0x23)]=Ray.new(ZEiZ.Origin,_Xsr.Unit*ZEiZ.Direction.Magnitude)
return _NU6(self,Amsu(_VFjy))
end
end
end
end
return _NU6(self,...)
end)
_hcK=Fs3:Tab({Title=((xM[7]("fXffAARqDGfb",(0x62),2))),Icon=((xM[7]("YGsqYWYbYXXXVGXRXf",(0xb1),4)))})
if xM[6](xM[10][4])~=3305151113 then error(0x56b9) end

_d9q=_hcK:Section({Title=((xM[7]("sXeDbfsfXGGRXbXXssceqzYt",(0xb7),2))),Opened=((1<2))})
if(((3707*2191+6)%38)==0x1f)then end

_d9q:Toggle({
Title=((xM[7]("VsRWDAtctYGYYzVcRbbbsDRz",(0x5c),3))),
Desc=((xM[7]("qWqVYzGRqWebGqfRfY",(0x24),3))),
Value=gJHzQ.Enabled,
Callback=function(KA3)
gJHzQ.Enabled=KA3
if not KA3 then SSUx1=nil end
end,
})
if xM[6](xM[10][1])~=684620509 then error(0x837d) end

_d9q:Toggle({
Title=((xM[7]("ezsWAWeeYRcfVYYVtXXcAADefeAtRf",(0xe1),6))),
Desc=((xM[7]("AzVAVVYeseDWVAcRRfYR",(0xfe),3)) .. (xM[7]("DfsRYVXYYYDbVRAfXfVf",(0xfe),3)) .. (xM[7]("XfbfXbDVfGVVbRVRqzRf",(0xfe),3))),
Value=gJHzQ.Visibility,
Callback=function(a9R)
gJHzQ.Visibility=a9R
end,
})
_d9q:Toggle({
Title=((xM[7]("zAffqADtVeXsWVYzXtYzeqWt",(0xc2),1))),
Desc=((xM[7]("efcVtffXsRtDcbcfDYGttXDq",(0x59),3)) .. (xM[7]("GccYbfbXeDtDRGeAtYYDeYGq",(0x59),3)) .. (xM[7]("fqtXzfsszRDDcbDfDYGtqXDq",(0x59),3))),
Value=gJHzQ.TeamCheck,
Callback=function(KFH)
gJHzQ.TeamCheck=KFH
end,
})
_d9q:Toggle({
Title=((xM[7]("bRYYqVstYtceYAYqfDVWcXzA",(0x4),6))),
Desc=((xM[7]("WfRttfqtVtzXDGteGYqsVYeW",(0xa1),3)) .. (xM[7]("scqtzfcDetRXAGbebYDsbstW",(0xa1),3))),
Value=gJHzQ.MissMode,
Callback=function(D341t)
gJHzQ.MissMode=D341t
end,
})
if xM[6](xM[10][2])~=3873487027 then error(0x6748) end

_d9q:Slider({
Title=((xM[7]("YtXVXfVcbcbctqWAWYDWWDsbRs",(0x1f),2))),
Desc=((xM[7]("VDeVRbAVDztsctAYAb",(0x5a),1)) .. (xM[7]("VzeVRbAXRWtqctcqfq",(0x5a),1)) .. (xM[7]("VDbttqAXRDzecRctqz",(0x5a),1)) .. (xM[7]("VteezeAVtGzYczfefV",(0x5a),1))),
Step=((1+0x198)-0x198),
Value={Min=(0x0-0x0),Max=(0x28*0x2+0x14),Default=gJHzQ.HitChance},
Callback=function(_FOi)
gJHzQ.HitChance=_FOi
end,
})
_d9q:Dropdown({
Title=((xM[7]("bfVssteeXqetsAWXbAXWtfzX",(0xf6),1))),
Desc=((xM[7]("eRYfVfGcXGVRDX",(0x92),5)) .. (xM[7]("RVRYessXstGRYc",(0x92),5)) .. (xM[7]("YbecXDsVGAYAXz",(0x92),5)) .. (xM[7]("RqAfqGqtGeVYsR",(0x92),5))),
Values={((xM[7]("GDeGGDsVWqWD",(0x2a),1))),((xM[7]("tWtRARDGWsfGbfDttc",(0x4a),2)))},
Value=gJHzQ.TargetType,
Callback=function(nI3q)
gJHzQ.TargetType=nI3q
end,
})
if(((2105*1059+5)%28)==0x17)then end

_d9q:Dropdown({
Title=((xM[7]("DVYsAbcYsVYbXVXYzbDYDXzb",(0x50),3))),
Desc=((xM[7]("qstqtzzAcqcs",(0x8f),1)) .. (xM[7]("qstttzzAccAY",(0x8f),1)) .. (xM[7]("qVDfzczYctqc",(0x8f),1)) .. (xM[7]("qVDfts",(0x8f),1))),
Values={((xM[7]("GRWtYzbAcfGD",(0x8f),3))),((xM[7]("feteRqtfzRbX",(0xc9),6))),((xM[7]("WWebXsWDXfVebcszXb",(0xe0),4)))},
Value=gJHzQ.TargetPart,
Callback=function(R72a)
gJHzQ.TargetPart=R72a
end,
})
_d9q:Dropdown({
Title=((xM[7]("GzWVDYeWeWRAYDXqWRXesXGY",(0xef),2))),
Desc=((xM[7]("DVDADAttYzYcct",(0x30),6)) .. (xM[7]("GGGXqAebefceDV",(0x30),6)) .. (xM[7]("VVsqeDAeeDeDfW",(0x30),6)) .. (xM[7]("eqqGGVsXAtsYXV",(0x30),6)) .. (xM[7]("sYezcesf",(0x30),6))),
Values={((xM[7]("bbVXXqWDYVXXWsseYtebXAsG",(0x4),5))),((xM[7]("XfssGGAbVteAXfqVszADqfXb",(0xaf),2)))},
Value=gJHzQ.Priority,
Callback=function(lzD0v)
gJHzQ.Priority=lzD0v
end,
})
if xM[6](xM[10][3])~=25149845 then error(0xa306) end

_d9q:Dropdown({
Title=((xM[7]("zXWteDbfWbYcecsYVVGqsDqR",(0x4d),6))),
Desc=((xM[7]("WqDRYXbRWzVb",(0x6c),6)) .. (xM[7]("bzGbYVRzeGVW",(0x6c),6)) .. (xM[7]("RebcYXeGbqVb",(0x6c),6))),
Values={((xM[7]("sRVfbtXsqDeY",(0xde),2))),((xM[7]("XDVXXzVqAVqqqG",(0xc7),6))),((xM[7]("AcYbcsYzWbXqsDfYzqYbfVbzcb",(0x3a),3)))},
Value=gJHzQ.Method,
Callback=function(MND)
gJHzQ.Method=MND
end,
})
if(((1378*3263+1)%22)>=0x16)then end

_d9q:Slider({
Title=((xM[7]("ffRDGDztDqsAqztttDtD",(0x6f),6))),
Desc=((xM[7]("seGsGXVqGYbsVb",(0x2b),5)) .. (xM[7]("ecGfsYeAezVGGs",(0x2b),5)) .. (xM[7]("GAstbtbYVRbsbf",(0x2b),5)) .. (xM[7]("sbbVWWVGGXbD",(0x2b),5))),
Step=(0x208-0x207),
Value={Min=((10+0x1fb)-0x1fb),Max=((500+0x238)-0x238),Default=gJHzQ.FOV},
Callback=function(jRne)
gJHzQ.FOV=jRne
end,
})
if(((133*3141+5)%25)>=0x19)then end

_d9q:Slider({
Title=((xM[7]("YDGAeGscWqWDsDbsezVcetGt",(0x22),5))),
Desc=((xM[7]("fYVffzfDRGtG",(0xb3),3)) .. (xM[7]("bsRffzftXetG",(0xb3),3)) .. (xM[7]("bYWfVzYzReeG",(0xb3),3)) .. (xM[7]("XsXcXzRDzWzG",(0xb3),3))),
Step=((10+0xc0)-0xc0),
Value={Min=(0x13*0x2+0xc),Max=((5000+0x155)-0x155),Default=gJHzQ.MaxDistance},
Callback=function(Ehs)
gJHzQ.MaxDistance=Ehs
end,
})
if xM[6](xM[10][4])~=3305151113 then error(0xd01b) end

_d9q:Toggle({
Title=((xM[7]("XRYttGXcAbDb",(0xff),6))),
Desc=((xM[7]("VtXstXcGAGDb",(0xfc),6)) .. (xM[7]("YYVVtXAVqzDG",(0xfc),6)) .. (xM[7]("VsAbtYqqVGDs",(0xfc),6)) .. (xM[7]("YfXWtYVAqbDb",(0xfc),6)) .. (xM[7]("VqVADs",(0xfc),6))),
Value=gJHzQ.Prediction,
Callback=function(Af2)
gJHzQ.Prediction=Af2
end,
})
_d9q:Slider({
Title=((xM[7]("cfctbVzftqGDzXRzsz",(0x93),6))),
Desc=((xM[7]("YWWeeqscWqWDsW",(0x22),5)) .. (xM[7]("eVGYYVGXGbsWGb",(0x22),5)) .. (xM[7]("eVYzWsGYsAWzet",(0x22),5))),
Step=(0.1*1.0),
Value={Min=(0.1*1.0),Max=(0x2a-0x27),Default=gJHzQ.PredictAmount},
Callback=function(ii3n)
gJHzQ.PredictAmount=ii3n
end,
})
AuRw=game:GetService(((xM[7]("YfXeYRVtXzqbXD",(0xd9),6))))
ZHX=game:GetService(((xM[7]("XtVeqGAqAzAAAWfstscc",(0x9f),6))))
zx9=AuRw.LocalPlayer
N9TGi=(0x1a2-0x198)
_Z9E=(0.1*1.0)
_a0aR0=((not(0x0==0x0)))
if xM[6](xM[10][1])~=684620509 then error(0xef9d) end

XXOF2=((not(0x1==0x0)))
DNTkh=Color3.fromRGB((0x37*0x2+0x91),(0x25*0x6+0x21),(0x22*0x7+0x11))
_KkC=setmetatable({},{__mode=((xM[7]("zA",(0xb4),2)))})
if(((2111*2059+4)%93)==0x25)then end

FoNNf=function(CPXc)
local LsX=CPXc:FindFirstChild(((xM[7]("cYbWqDXq",(0x13),3)) .. (xM[7]("RYYWGRWc",(0x13),3)) .. (xM[7]("RseWGRtA",(0x13),3)) .. (xM[7]("RsDbtRDA",(0x13),3))))
if LsX and LsX:IsA(((xM[7]("fcAsqbqcftqqAsAV",(0x82),5))))then return LsX end
if(((4056*3634+3)%64)==0x26)then end
local _YuD=CPXc:FindFirstChildOfClass(((xM[7]("XtYsVeVcVXVcVfXf",(0x6c),5))))
if _YuD and _YuD.RootPart and _YuD.RootPart:IsA(((xM[7]("WtRGDYRqbGWXRcRz",(0x4a),4))))then
return _YuD.RootPart
end
if(((255*3860+3)%27)==0xe)then end
if CPXc.PrimaryPart and CPXc.PrimaryPart:IsA(((xM[7]("tqAcRzbtbbsGfYRY",(0x2e),3))))then
return CPXc.PrimaryPart
end
if xM[6](xM[10][2])~=3873487027 then error(0x9012) end
for _KA69,Fopk in ipairs(CPXc:GetDescendants())do
if Fopk:IsA(((xM[7]("ctAGqYAqfGcXAcAz",(0xea),4))))then return Fopk end
end
return nil
end
if(((1486*4082+4)%65)==0x1b)then end

BtJNO=function(KnwE)
if xM[6](xM[10][3])~=25149845 then error(0x4040) end
if not XXOF2 then return(((1+1)==0x1))end
if xM[6](xM[10][4])~=3305151113 then error(0x8ff3) end
local blBd=zx9.Team
if not blBd then return((2<1))end
if xM[6](xM[10][1])~=684620509 then error(0xe800) end
return KnwE.Team==blBd
end
if(((2794*1447+5)%93)>=0x5d)then end

qBd=function(_VbP0)
if(((387*3315+4)%65)==0x35)then end
if not _KkC[_VbP0]then
_KkC[_VbP0]={
Size=_VbP0.Size,Color=_VbP0.Color,
Transparency=_VbP0.Transparency,Shape=_VbP0.Shape,
Material=_VbP0.Material,CanCollide=_VbP0.CanCollide,
}
end
if xM[6](xM[10][2])~=3873487027 then error(0x9d3b) end
_VbP0.Size=Vector3.new(N9TGi,N9TGi,N9TGi)
_VbP0.Color=DNTkh
if xM[6](xM[10][3])~=25149845 then error(0xb941) end
_VbP0.Transparency=_Z9E
_VbP0.Shape=Enum.PartType.Block
_VbP0.Material=Enum.Material.SmoothPlastic
if xM[6](xM[10][4])~=3305151113 then error(0xafa3) end
_VbP0.CanCollide=((not(0x0==0x0)))
end
XAjlG=function()
if xM[6](xM[10][1])~=684620509 then error(0x8ad4) end
local spZOv={}
for CDf,_JiKd3 in pairs(_KkC)do
if CDf and CDf.Parent then
CDf.Size=_JiKd3.Size
CDf.Color=_JiKd3.Color
CDf.Transparency=_JiKd3.Transparency
CDf.Shape=_JiKd3.Shape
CDf.Material=_JiKd3.Material
if xM[6](xM[10][2])~=3873487027 then error(0x1004) end
CDf.CanCollide=_JiKd3.CanCollide
end
if xM[6](xM[10][3])~=25149845 then error(0xf1d7) end
table.insert(spZOv,CDf)
end
for HPPln,Ya6 in ipairs(spZOv)do
_KkC[Ya6]=nil
end
end
ZHX.Heartbeat:Connect(function()
if not _a0aR0 then return end
for Pn3,L4eE in ipairs(AuRw:GetPlayers())do
if L4eE~=zx9 and not BtJNO(L4eE)then
local _WXM=L4eE.Character
if _WXM then
local _S19=FoNNf(_WXM)
if _S19 then
qBd(_S19)
end
end
end
end
end)
if xM[6](xM[10][4])~=3305151113 then error(0x3643) end

_GOQ=Fs3:Tab({Title=((xM[7]("WWGWzzsXssDR",(0x21),2))),Icon=((xM[7]("XVqVqtAqAqAV",(0x7d),5)))})
_GOQ:Slider({
Title=((xM[7]("zGeesbDseebRReeAefWGetXG",(0xb6),4))),
Desc="",
Step=(0x249-0x248),
Value={Min=((1+0x309)-0x309),Max=(0x62*0x2+0x4),Default=N9TGi},
Callback=function(_SCpP)
N9TGi=_SCpP
for B99 in pairs(_KkC)do
if B99 and B99.Parent then
B99.Size=Vector3.new(N9TGi,N9TGi,N9TGi)
end
end
end,
})
_GOQ:Input({
Title=((xM[7]("RDcAWRDXtGbeWXzXbqsGDq",(0x28),2)) .. (xM[7]("WGDqfcRRWAtRWVGVDssz",(0x28),2))),
Desc="",
Value="",
Placeholder="",
Callback=function(uutL)
local KciRM=tonumber(uutL)
if not KciRM then return end
N9TGi=math.clamp(KciRM,(0x22-0x21),((200+0x107)-0x107))
for kJKd in pairs(_KkC)do
if kJKd and kJKd.Parent then
kJKd.Size=Vector3.new(N9TGi,N9TGi,N9TGi)
end
end
end,
})
_GOQ:Toggle({
Title=((xM[7]("qqcqXYtDttVVfWfRqRzGRscG",(0x6f),2))),
Desc="",
Value=_a0aR0,
Callback=function(RS6)
_a0aR0=RS6
if not RS6 then
XAjlG()
end
end,
})
_GOQ:Toggle({
Title=((xM[7]("qAXYcfesfRcDVbcAYYGzWszq",(0xb9),3))),
Desc="",
Value=XXOF2,
Callback=function(e1z)
XXOF2=e1z
end,
})
_GOQ:Slider({
Title=((xM[7]("WcYeYRetszXVeAszsYGbYtsRYfWbbD",(0x8d),5))),
Desc="",
Step=(0x227-0x226),
Value={Min=(0x338-0x338),Max=((100+0x1fc)-0x1fc),Default=math.floor(_Z9E*(0x236-0x1d2))},
Callback=function(_mgoq)
_Z9E=(xM[9])({9,1,1,1,6},{(0x16*0x4+0xc)},_mgoq)
for m4jcR in pairs(_KkC)do
if m4jcR and m4jcR.Parent then
m4jcR.Transparency=_Z9E
end
end
end,
})
if(((1670*1546+3)%70)==0x32)then end

_GOQ:Colorpicker({
Title=((xM[7]("AsRYWecXRYDbfbRzWqtbGYWb",(0x78),4))),
Desc="",
Default=DNTkh,
Callback=function(WhcJ)
DNTkh=WhcJ
for EiTSu in pairs(_KkC)do
if EiTSu and EiTSu.Parent then
EiTSu.Color=DNTkh
end
end
end,
})
if(((3570*972+5)%31)==0x17)then end

_UMvi5=Fs3:Tab({
Title=((xM[7]("YGXWXVqeVtcqcRztAzfqbAeD",(0x4f),3))),
Icon=((xM[7]("cAXbcXVRYYDzzGzfcW",(0x99),3))),
})
_oY5=_UMvi5:Section({Title=((xM[7]("qqcWzefectDRcbtqWcDXReGs",(0xba),6))),Opened=((1<2))})
if(((3302*204+2)%45)>=0x2d)then end

_oY5:Toggle({
Title=((xM[7]("GcfDzfzzqtRXbeWGDYXXcYXW",(0x11),3))),
Value=((0x0==0x1)),
Callback=function(K4wSt)
tFKT=K4wSt
if tFKT then
UT1ZW()
else
_ZFt()
end
end,
})
if xM[6](xM[10][1])~=684620509 then error(0xcf7a) end

_oY5:Slider({
Title=((xM[7]("AYzscbqXRVDbDXqYVbtsWsWb",(0x80),3))),
Step=(0x2-0x1),
Value={Min=(0x230-0x22f),Max=((10+0x221)-0x221),Default=(0x1fd-0x1fb)},
Callback=function(FyAzl)
GQJj=FyAzl
end,
})
if xM[6](xM[10][2])~=3873487027 then error(0xedcd) end

_oY5:Button({
Title=((xM[7]("RYRGcGWfzRfq",(0x5a),2)) .. (xM[7]("DczecbzYzqfV",(0x5a),2)) .. (xM[7]("DezYcsRzzffV",(0x5a),2))),
Callback=function()
_xT0A={}
end,
})
if(((1865*2322+2)%84)>=0x54)then end

_oY5:Button({
Title=((xM[7]("fVDXtbcGtARGzAqs",(0xd6),5)) .. (xM[7]("DfcYDYzXcbRtczzD",(0xd6),5)) .. (xM[7]("zAtWczzGtqcqceAA",(0xd6),5))),
Callback=function()
if not tFKT then
return
end
local m0S3X=_udv:WaitForChild(((xM[7]("DftGtWDzDGWqGcbYec",(0x37),1))))
_dBa(m0S3X)
pcall(function()
for keBqk,_CIOk2 in pairs(UKwso:GetChildren())do
if _CIOk2:IsA(((xM[7]("bXbbsXGXeXezeVszXs",(0x41),2))))then
_dBa(_CIOk2)
end
end
end)
end,
})
do
local Kpto6=(getgenv and getgenv())or _G
if xM[6](xM[10][3])~=25149845 then error(0x4321) end
Kpto6.LeifYe=Kpto6.LeifYe or{}
if(((2449*453+6)%85)>=0x55)then end
Kpto6.LeifYe.Window=Fs3
if xM[6](xM[10][4])~=3305151113 then error(0xe277) end
Kpto6.LeifYe.Players=AuRw
Kpto6.LeifYe.LocalPlayer=_udv
if(((2428*3970+5)%16)==0x9)then end
Kpto6.LeifYe.RunService=ZHX
end
end

