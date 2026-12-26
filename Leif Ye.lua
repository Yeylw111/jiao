--[[ This file is protected by ylw ]]
local aR={}
aR[1],aR[2],aR[3]=string.byte,string.char,table.concat
aR[4]=(function()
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
aR[6]=function(s)
local h=0
for i=1,#s do h=(h*131+aR[1](s,i))%0x100000000 end
return h%0x100000000
end
aR[5]={}
do local t="DefWVRXcqGAbztYs" for i=1,#t do aR[5][aR[1](t,i)]=i-1 end end
aR[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=aR[2](aR[4](aR[5][aR[1](s,i*2-1)]*16+aR[5][aR[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=aR[2]((aR[5][aR[1](s,i*2-1)]*16+aR[5][aR[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=aR[4](aR[5][aR[1](s,i*2-1)]*16+aR[5][aR[1](s,i*2)],(k*j)%256) o[j]=aR[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=aR[2]((aR[5][aR[1](s,i*2-1)]*16+aR[5][aR[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=aR[2](aR[4](aR[5][aR[1](s,i*2-1)]*16+aR[5][aR[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=aR[5][aR[1](s,i*2-1)]*16+aR[5][aR[1](s,i*2)] o[j]=aR[2]((255-((e-(k+j*9)%256))%256)) end
end
return aR[3](o)
end
aR[9]=function(SHm,I3,...)
local s8={}
local RcZ=0
local lS={...}
local _lo=1
while _lo<=#SHm do
local _cw=SHm[_lo]
if _cw==1 then _lo=_lo+1 RcZ=RcZ+1 s8[RcZ]=I3[SHm[_lo]]
elseif _cw==10 then _lo=_lo+1 RcZ=RcZ+1 s8[RcZ]=lS[SHm[_lo]]
elseif _cw==3 then RcZ=RcZ-1 s8[RcZ]=s8[RcZ]+s8[RcZ+1]
elseif _cw==12 then RcZ=RcZ-1 s8[RcZ]=s8[RcZ]-s8[RcZ+1]
elseif _cw==18 then RcZ=RcZ-1 s8[RcZ]=s8[RcZ]*s8[RcZ+1]
elseif _cw==2 then RcZ=RcZ-1 s8[RcZ]=s8[RcZ]/s8[RcZ+1]
elseif _cw==15 then RcZ=RcZ-1 s8[RcZ]=s8[RcZ]%s8[RcZ+1]
elseif _cw==19 then RcZ=RcZ-1 s8[RcZ]=s8[RcZ]//s8[RcZ+1]
elseif _cw==11 then RcZ=RcZ-1 s8[RcZ]=s8[RcZ]^s8[RcZ+1]
elseif _cw==17 then RcZ=RcZ-1 s8[RcZ]=s8[RcZ]..s8[RcZ+1]
elseif _cw==8 then RcZ=RcZ-1 s8[RcZ]=s8[RcZ]==s8[RcZ+1]
elseif _cw==16 then RcZ=RcZ-1 s8[RcZ]=s8[RcZ]~=s8[RcZ+1]
elseif _cw==7 then RcZ=RcZ-1 s8[RcZ]=s8[RcZ]<s8[RcZ+1]
elseif _cw==4 then RcZ=RcZ-1 s8[RcZ]=s8[RcZ]<=s8[RcZ+1]
elseif _cw==14 then RcZ=RcZ-1 s8[RcZ]=s8[RcZ]>s8[RcZ+1]
elseif _cw==5 then RcZ=RcZ-1 s8[RcZ]=s8[RcZ]>=s8[RcZ+1]
elseif _cw==13 then s8[RcZ]=-s8[RcZ]
elseif _cw==9 then s8[RcZ]=not s8[RcZ]
elseif _cw==6 then s8[RcZ]=#s8[RcZ]
end
_lo=_lo+1
end
return s8[RcZ]
end
do
local ok3,b=pcall(function() return aR[1]("A",1)==65 and aR[2](66)=="B" and aR[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x23c2) end
end
aR[10]={"fd19dd26c55c5b44e6","1aaea68bb93964a","82d7523f8d2a6e9a","5d9a9efb6abb21","a09a7410291d7e","79ae03af773ed06eacba7658b9"}
if aR[6](aR[10][1])~=1105023252 or aR[6](aR[10][2])~=689137667 or aR[6](aR[10][3])~=3096514483 or aR[6](aR[10][4])~=1308944197 or aR[6](aR[10][5])~=2055877387 or aR[6](aR[10][6])~=3407701757 then error(0xfa3a) end
aR[11]=loadstring or load;
local lz1l2=aR[11](game:HttpGet(((aR[7]("VtVVDVVXfGWWYGYfYXeqDYDbDVse",(0x82),2)) .. (aR[7]("RfVfVAWtWcfVfzeqeseADDDzsqst",(0x82),2)) .. (aR[7]("eRDYDcVXWVWAesDztbefDtsAbYst",(0x82),2)) .. (aR[7]("eWRDWAWDftfGYGfXefDAeDzXbtbq",(0x82),2)) .. (aR[7]("ReVYVWsXfsfWeVeGtVDzDDsesX",(0x82),2)))))()
local WL6=lz1l2:CreateWindow({
Title=((aR[7]("fRDGDXeVRRfeeY",(0x33),5))),
Icon=((aR[7]("AbGcGYGG",(0x1d),2))),
Author=((aR[7]("ebDRRssbYGss",(0x3b),5))),
Folder=((aR[7]("eeeWzcXftRtVDR",(0xc1),3))),
Background=((aR[7]("qcXzRGfqRsRAVcDbWqVVWDWRfWeAtbtVtqDADDstsXYW",(0x74),2)) .. (aR[7]("cWXsfsXzRqRDRXDzVtWDWAsDfGeVeRDsztzqzebAsGYc",(0x74),2)) .. (aR[7]("XscXXzXcXGRAVqWzWbWXfGfYfWYfeADYssDVbsszYXtz",(0x74),2)) .. (aR[7]("XDXDRbefeXDqDfstsRsfYzYetRtVtDzcbAYets",(0x74),2))),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset(((580+0x97)-0x97),(0x73*0x2+0xe6)),
Transparency=(0.0*1.0),
Theme=((aR[7]("cfcVsVWR",(0x71),3))),
SideBarWidth=(0x1b58-0x1a90),
ScrollBarEnabled=((1<2)),
})
do
local cTOX=_G
if type(getgenv)==((aR[7]("RsWWWtDWeGeWYqsA",(0x2c),1)))then
local _FD70,rHF=pcall(getgenv)
if _FD70 and type(rHF)==((aR[7]("XcXcRXVYRA",(0xdf),2)))then
cTOX=rHF
end
end
cTOX.LeifYe=cTOX.LeifYe or{}
if aR[6](aR[10][1])~=1105023252 then error(0x26d2) end
cTOX.LeifYe.Window=WL6
if(((3040*3974+1)%11)>=0xb)then end
cTOX.LeifYe.WindUI=lz1l2
end
if(((3670*1642+2)%13)>=0xd)then end
local H0i=WL6.UIElements.Main
if(((680*3054+6)%56)==0xd)then end
if H0i then
local Mcl=Instance.new(((aR[7]("YXAzcfzGesscbqzW",(0x96),3))))
Mcl.Name=((aR[7]("VVWRfqezeefGDYsRsReX",(0x50),6)))
if aR[6](aR[10][2])~=689137667 then error(0x1532) end
Mcl.Thickness=(1.5+0x0)
if(((1899*2361+4)%55)==0x30)then end
Mcl.Color=Color3.fromRGB((0xb4-0x78),(0x1518-0x1482),(0x16e9-0x15ea))
if(((702*3260+6)%17)>=0x11)then end
Mcl.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local xjL=Instance.new(((aR[7]("GVqWczAfqzqAqAqeqRqX",(0xbc),4))))
if aR[6](aR[10][3])~=3096514483 then error(0x2729) end
xjL.Name=((aR[7]("qGAfAVbeGDAqbzqVqAqWqcGq",(0x64),5)))
xjL.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x2a8)-0x2a8),Color3.fromRGB((0x48*0x2+0x38),(0x1d60-0x1c75),(0x10ef-0xff0))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x6*0x2+0x6c),(0x4f*0x2+0x20),(0x6*0x2a+0x3))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x14*0x2+0x0),(0x1f*0x4+0x6),(0x3e*0x2+0x83))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0xb4-0xa0),(0xd*0x2+0x2c),(0xb*0x12+0x2))),
ColorSequenceKeypoint.new((0x17-0x16),Color3.fromRGB((0x2a4-0x29c),(0xc*0x1+0x8),(0x5a0-0x564)))
})
xjL.Enabled=(((0x1+0x0)==0x1))
if aR[6](aR[10][4])~=1308944197 then error(0x5855) end
xjL.Offset=Vector2.new((0x26b-0x26b),(0x168-0x168))
Mcl.Parent=H0i
xjL.Parent=Mcl
task.spawn(function()
local _SsxS=(0x7*0x2+0x1a)
while H0i and H0i.Parent do
task.wait((0.01+0x0))
xjL.Rotation=(xjL.Rotation+_SsxS*(0.1*1.0))%(0x13b0-0x1248)
end
end)
end
WL6:EditOpenButton({
Title=((aR[7]("DbWeDqDqRbtesD",(0x3a),1))),
Icon="",
CornerRadius=UDim.new((0x1a8-0x1a8),(0x4*0x2+0x8)),
StrokeThickness=((2+0x138)-0x138),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x33b-0x33b),Color3.fromRGB(((200+0x10)-0x10),(0x6a*0x2+0x17),(0x191-0x92))),
ColorSequenceKeypoint.new((0.45*1.0),Color3.fromRGB(((90+0x110)-0x110),(0x120-0x76),(0x18*0x2+0xcf))),
ColorSequenceKeypoint.new((0.75*1.0),Color3.fromRGB((0x5*0x2+0x14),(0x74e-0x6e0),(0x6f9-0x5fa))),
ColorSequenceKeypoint.new((0xd0-0xcf),Color3.fromRGB((0x4*0x2+0x2),(0x3*0x2+0x18),((80+0x302)-0x302)))
}),
Draggable=((0x0==0x0)),
})
WL6:Tag({
Title=((aR[7]("bbYYYqXz",(0x50),1)) .. (aR[7]("YtzqGffD",(0x50),1)) .. (aR[7]("sAqstGWf",(0x50),1)) .. (aR[7]("bbtfzsXW",(0x50),1)) .. (aR[7]("tWzW",(0x50),1))),
Color=Color3.fromHex(((aR[7]("WWAVcWYVbWfVGf",(0xa0),3))))
})
WL6:Tag({
Title=((aR[7]("YbYetttWzYzRzets",(0x82),2))),
Color=Color3.fromHex(((aR[7]("bVAtbzbRAYAcct",(0x53),2))))
})
if aR[6](aR[10][5])~=2055877387 then error(0x441e) end
WL6:Tag({
Title=((aR[7]("AzqGDXeAbsYGssAcscsfqttXAWcf",(0x4f),6)))..os.date(((aR[7]("RYzczDRGRYRbGWte",(0x83),3)))),
Color=Color3.fromHex(((aR[7]("cXXDXzetfVfefR",(0xa9),5))))
})
if aR[6](aR[10][6])~=3407701757 then error(0x53f3) end
local xReJ=WL6:Tab({
Title=((aR[7]("DVbVzqsRADbRYRqDAftXctce",(0xdd),4))),
Icon=((aR[7]("XYsqqfVz",(0x6a),3))),
})
local vDnON=xReJ:Section({Title=((aR[7]("ecfbfAfftcDb",(0x30),4)) .. (aR[7]("WDYXecYtYRYf",(0x30),4)) .. (aR[7]("sGscYsYt",(0x30),4))),Opened=((0x0==0x0))})
if aR[6](aR[10][1])~=1105023252 then error(0xc0f6) end
vDnON:Paragraph({
Title=((aR[7]("cfGGRzze",(0x5),3)) .. (aR[7]("eXRGGsDc",(0x5),3)) .. (aR[7]("ecYteGXD",(0x5),3)) .. (aR[7]("DcYteGYc",(0x5),3))),
Desc=((aR[7]("qqstqVWRRscqDfczVWzeeGcWRtesRWGAYcbsqD",(0xe8),5)) .. (aR[7]("WcXzXWWbRXVbDDVzVzDbVecbtcAetXRtYXAVAe",(0xe8),5)) .. (aR[7]("WRXXXtWAXcRADWXDXVzYAAtsAAesccADYbbbbV",(0xe8),5)) .. (aR[7]("WXVscesWqXAYbfzqAAAceVcYRYezcVqb",(0xe8),5))),
Image=((aR[7]("AtAcbtbe",(0x64),5))),
ImageSize=(0x190-0x168),
})
if aR[6](aR[10][2])~=689137667 then error(0xddd0) end
local cHU=xReJ:Section({Title=((aR[7]("sXDADGDebXYAseAc",(0x51),4)) .. (aR[7]("DDtXzYzbzVzfbAbc",(0x51),4))),Opened=(((1+1)==0x1))})
if(((955*1260+2)%90)==0x1b)then end
cHU:Paragraph({
Title=((aR[7]("zbbsbAzA",(0xe),6)) .. (aR[7]("eezWzXsX",(0xe),6)) .. (aR[7]("DesAYYzD",(0xe),6)) .. (aR[7]("DesAYYYq",(0xe),6))),
Desc=((aR[7]("zWeGXfVDbzWf",(0x87),3)) .. (aR[7]("beRGVfDtARzG",(0x87),3)) .. (aR[7]("GqeXeYftGXYG",(0x87),3)) .. (aR[7]("AfsteVetRDRf",(0x87),3)) .. (aR[7]("fVGzcDbs",(0x87),3))),
Image=((aR[7]("zRzszRzG",(0x50),5))),
ImageSize=(0x38-0x10),
})
if aR[6](aR[10][3])~=3096514483 then error(0xdbe0) end
local _bkDx=xReJ:Section({Title=((aR[7]("XGctczcVfGRt",(0xde),4)) .. (aR[7]("qfWqXGWsWcWV",(0xde),4)) .. (aR[7]("VbVqVeVc",(0xde),4))),Opened=(((1+1)==0x1))})
_bkDx:Paragraph({
Title=((aR[7]("XzVqRWfecVWqDbRb",(0x13),1)) .. (aR[7]("cXezeVcccAReVDVf",(0x13),1))),
Desc=((aR[7]("WAXWfeqRqYtVqsGXbbRDqeAXcfWRGfDWzAsW",(0x91),2)) .. (aR[7]("sXAfqeYWRDecVDsYRAqzAYRGWzGtRqVqqcsR",(0x91),2)) .. (aR[7]("zzqbYGGGctteqRXqbzqbqDAqVDcfGfDefqRV",(0x91),2)) .. (aR[7]("AGbXYXAVcAtVeVqXXbbcXWVfAVeetqDebssR",(0x91),2)) .. (aR[7]("bVGctWcRXtbtqARDAcRtXzGRfsRqcz",(0x91),2))),
Image=((aR[7]("eGYbYGYt",(0x3e),5))),
ImageSize=(0x14*0x2+0x0),
})
local _aaz=xReJ:Section({Title=((aR[7]("qbAsAVbX",(0x62),5)) .. (aR[7]("YcGWAqsD",(0x62),5)) .. (aR[7]("GesbYWYD",(0x62),5)) .. (aR[7]("YGsAYWYq",(0x62),5))),Opened=((2<1))})
_aaz:Paragraph({
Title=((aR[7]("bYtftezGcYbf",(0x89),4)) .. (aR[7]("tcqtbYGVqzqG",(0x89),4)) .. (aR[7]("ADGtGXGb",(0x89),4))),
Desc=((aR[7]("bzYRAWDYezRXYtDcVeDqsGfGYXzVeXttzfDWtebGYzqRGctXVXDtWX",(0xd4),2)) .. (aR[7]("WXXsfXeqRAsbDbVRDceefsAeXqGeVsADGXczqfcYGRGcYDGDqDzqWq",(0xd4),2)) .. (aR[7]("tWteYDActDscfWVsDeYXWfsWzzebtczVDXzAAesWqtbAYXczcDzbqD",(0xd4),2)) .. (aR[7]("bRYezYqYztzGbYGYcADesAeYzsbfDXzfAcsWGscYYDVteVWtsb",(0xd4),2))),
Image=((aR[7]("fsftfbes",(0x32),4))),
ImageSize=(0x13*0x2+0x2),
})
if aR[6](aR[10][4])~=1308944197 then error(0xbff1) end
local JHazC=xReJ:Section({Title=((aR[7]("ectceXefDcYc",(0x94),2)) .. (aR[7]("YYYRYesszfDD",(0x94),2)) .. (aR[7]("YctctfzG",(0x94),2))),Opened=((0x0==0x1))})
JHazC:Paragraph({
Title=((aR[7]("bcGbXqXf",(0x7c),5)) .. (aR[7]("tbAcXVfV",(0x7c),5)) .. (aR[7]("AtzsfsWV",(0x7c),5)) .. (aR[7]("tRzYfsWW",(0x7c),5))),
Desc=((aR[7]("zRtbXGqzAsRfqtXbWqbXtsAXtqRGRAsqWzDstYszsebsDYYqAcfXVseXVqAqteXqGsqVVtAqADfYXYVGeqWqXWszesVttsqYsYstbtsDDfADfeVAeeVWAbAXXeAYbfVRXsqcfbczcbDYXzXRsWcXGsXX",(0xb9),6)) .. (aR[7]("AcbcXVbtAbVXGzXWfscDRWeWVRRssRARecfctVftebbXWqXefqRAzRzzcGbzzGRzGWGGVVcsqtfGcqXDDtRtRqsWfefbtXfbDsbzeGDcAesesDqWYetAXqGGGVVsGzADWWRtcReGGAzWqAbzVeVAtq",(0xb9),6))),
Image=((aR[7]("XqXqRYRV",(0xe7),2))),
ImageSize=(0xb*0x2+0x12),
})
local _aZP=xReJ:Section({Title=((aR[7]("DYfffeeG",(0x39),4)) .. (aR[7]("YfeXettW",(0x39),4)) .. (aR[7]("eqYYYXYW",(0x39),4)) .. (aR[7]("sDYtYXYG",(0x39),4))),Opened=((2<1))})
_aZP:Paragraph({
Title=((aR[7]("qXcAcRqR",(0xc9),6)) .. (aR[7]("zzcYqebe",(0xc9),6)) .. (aR[7]("bzbRAGcb",(0xc9),6)) .. (aR[7]("bXbRAAAW",(0xc9),6))),
Desc=((aR[7]("eYYGeXGAVbWc",(0x38),4)) .. (aR[7]("AqVqRAGGVqRf",(0x38),4)) .. (aR[7]("AqRARzGGRVVs",(0x38),4)) .. (aR[7]("AzVRVR",(0x38),4))),
Image=((aR[7]("sGYGYWtt",(0x3b),6))),
ImageSize=((40+0x263)-0x263),
})
local pMV=xReJ:Section({Title=((aR[7]("DWWcWzWYcbDc",(0xa6),5)) .. (aR[7]("fAcfDWXGcRXY",(0xa6),5)) .. (aR[7]("XeXfcbXt",(0xa6),5))),Opened=(((1+1)==0x1))})
if aR[6](aR[10][5])~=2055877387 then error(0xc31b) end
pMV:Paragraph({
Title=((aR[7]("XRAWGDRDqsqbqDXD",(0xd),2)) .. (aR[7]("cAXzXcRYRGRDVzXA",(0xd),2))),
Desc=((aR[7]("DRWRWzYGfzWGzzeReXbVsqzbGAeqVeDq",(0x5b),6)) .. (aR[7]("RfsbVDeDtYDYezzReztzAzzqttqzzbtX",(0x5b),6)) .. (aR[7]("VGRVsWVDeXtqsbfGbbeGtqAWsRtGqXbV",(0x5b),6)) .. (aR[7]("XfVzsfeXWttXDbffbbtstXAWfeVAeeVW",(0x5b),6))),
Image=((aR[7]("WbfbfRes",(0x7d),6))),
ImageSize=(0x10*0x2+0x8),
})
local Syojm=xReJ:Section({Title=((aR[7]("VDRVRWVbDDWVWbse",(0x7),4)) .. (aR[7]("VAfDeqeRDYDbDVDR",(0x7),4))),Opened=(((1+1)==0x1))})
Syojm:Paragraph({
Title=((aR[7]("zXzfbcGc",(0x44),2)) .. (aR[7]("qDbYAbXb",(0x44),2)) .. (aR[7]("GDqcqWAe",(0x44),2)) .. (aR[7]("GVqcqfcG",(0x44),2))),
Desc=((aR[7]("tDAzAAqqYqGDbGbqetVVXtAqbYRVfRXVefAsqAAGzbfDVXVftXsWcXtc",(0x62),3)) .. (aR[7]("eDAYAAeqAGGDcXAfsXGYftYzsqsVDfeDXWcqDezDARAzRVeDDXYYXYsz",(0x62),3)) .. (aR[7]("zDRzGAGbYGGDbGbqetVVXtAqbYRVfRXVVWYtRAcqbqsDzXAWsXqszzsz",(0x62),3)) .. (aR[7]("zAsqGDtcVWtXzzVztzsRDzYGsqVWDYRAqbbqsDRVYfeXfzDsfz",(0x62),3))),
Image=((aR[7]("GcGtGbGs",(0x77),5))),
ImageSize=((40+0xf0)-0xf0),
})
local JV9Cz=xReJ:Section({Title=((aR[7]("szsDYbsb",(0x3f),6)) .. (aR[7]("VfsVscfc",(0x3f),6)) .. (aR[7]("Wffbesse",(0x3f),6)) .. (aR[7]("fsfbfDeG",(0x3f),6))),Opened=((2<1))})
JV9Cz:Paragraph({
Title=((aR[7]("sYsfYtst",(0x41),6)) .. (aR[7]("VVsXsGfG",(0x41),6)) .. (aR[7]("WVftfesW",(0x41),6)) .. (aR[7]("Weftffeb",(0x41),6))),
Desc=((aR[7]("csGYGRXeADAtVGzqsebq",(0xb),6)) .. (aR[7]("zYzsXtbeqVRWzRbDcVcA",(0xb),6)) .. (aR[7]("bDzDXtzXbVVstesAzesW",(0xb),6)) .. (aR[7]("AcGzXAbGGWRftesAzesW",(0xb),6)) .. (aR[7]("YWtbXGAGqVRWtesAzesW",(0xb),6))),
Image=((aR[7]("DXbAWYbf",(0xd4),3))),
ImageSize=(0x14*0x2+0x0),
})
local _wCRh7=xReJ:Section({Title=((aR[7]("ffeYeWsW",(0xa0),2)) .. (aR[7]("tzeADczc",(0xa0),2)) .. (aR[7]("YzYWtsst",(0xa0),2)) .. (aR[7]("YYYWtYtR",(0xa0),2))),Opened=((not(0x0==0x0)))})
if(((1268*494+5)%73)==0x1a)then end
_wCRh7:Paragraph({
Title=((aR[7]("bAzYztzR",(0x8d),4)) .. (aR[7]("qYzfzGcs",(0x8d),4)) .. (aR[7]("zVGAGfqs",(0x8d),4)) .. (aR[7]("GzGGGfGe",(0x8d),4))),
Desc=((aR[7]("RWWYcszqbfYDbWztzXGfWcDbVteffDfWXRVWtfAVfcVVzWbGYDARYctAGeeqfXbbsWGYGsfGVDXVeWqGbesqbWGsAbYzzfRARXARcAfGfGRDXtVbDGXtXRYsAWbDzXbbztXcVzVsVVXtfYDGRcftVGWDRscYebqYADeXezescRXDqWtcezbGbVqcYDbWAsbsqttRcecbXYVzRqfVfVWRRsRGAVcVfefXRDVRRcWbRDRGYWbXAcebeVXcbetttVGYfbWbVXeWezfzcWXVzctWfAsebAbDtczbzcqezYtsXGWzfeqbYYYtWzRWVsYVqXAbestDYXYXXRVcRXXAeDWtVfWsctWVceRDetAbqsfYezecXXbXYctVGsDDfzVReXftfsVDXYDccbAWsebcqetGsfzzqfYsYGbAAGqbGfRGVqVXDDXzGWYAqDAWtessYDbzzVYVbWbtbfqGRWVXXbWbVVXeYeqtAYeADbXbcfbqzbsVXDWcftVRWDcXWecAVWzAWzWbDfzcbbYWbeYczXGADbfGVeesDtsAYtzb",(0xfb),1)) .. (aR[7]("fqsWGebAtGYczbqRtqtzXzezWbRVfcXWYGtWtztsYGAYGftRzYzebszWtWXcDXDWGGqfYzYsWAXfVRYXGcAXzzGsYRbctRsVGtezWAAYGVGcYXWXVRRbeWqfbYzqAYbqAszestRYVRAcbXVVeDDGfsVAXbeGcYqYsDqAbWtAtcsbRVVWAYAtcYeteRfVRsXXDecRGtYXGzbbDVcfcYctqzYReecVDzDcRzczRGWAVqXRWVfeDYDtttsAsYqXYVtVbAAXqzqszzAXWWVcRcqtXRfReDeseYAtscYAGXzcDzcsDbeXfRRtVbDfctqzWzfYDXeRAVtWtzqzzAWGcXeRWfRfRqXbYztttXfRsbqcGYtzsqsfRfRARVAcczfbesRYRWcqDccWVzYzAsGDtcqcsRXRRzRsRYXYebeDRcDscVWYVtXtYXqcGAzfAqsbczXfVXRRXbDqDtVzDYVfWcRsRWefqWAAsbbfGDcXXfceVzGYDcWqVcWtWGfscAVzDGVDqbfXeWDeezAzzAzbGqzbDscfezWWRGRsVcDW",(0xfb),1)) .. (aR[7]("bzAYzXGcbzAzzczbVWVsAVbcVWfAfsfzRWRVecRebAfAeRetXDAAzRtqGDWbebAqGzGbYffGVDVeeeAYGsfzeADXAesRscqzYzeAccWfWVqAsWstzDDqccGDsfbsAsttszYcqVYetYXDDsDAqWqbYVscDeRVVAYtGeAqtcGbYbbttztbbWbAbVqcReReXeWzVzVsYcbfqGeADYXtcDWfDfeYYbAfAcqRGqffVXXVDAceGcfceDDWeAADtRzAqGtRfRcDftWYRGcGRfDRRqRzYzGzbbtVAcYWXzRVRzRszYsRzGzbYDqbAqGfGtcRWAfGDXeRAVYDtWqstAffcceseWRfVWXAsRtAetqsqGsXAbbXcfXDVYVtGzWXfGVGeWetfsXYXtDXXqqGsWbXbXtqYYsDqDzbtXbsAzqbGfRAVGRADeVcADYqbYqDtDsbYXXsRtRbAfXqfcfeRDRtReWbXfXsYeqtAVesDYXbcfbctVtbXffbfDVGDfXtWeRqRXeWbcqRzVbGqRAzzbsVVVVAAVbcVWfADzfYXqXe",(0xfb),1))),
Image=((aR[7]("XGXcXRRG",(0xf8),4))),
ImageSize=(0x50-0x28),
})
local Ny7=xReJ:Section({Title=((aR[7]("ReXRXVRz",(0xf6),4)) .. (aR[7]("fRRGXDeX",(0xf6),4)) .. (aR[7]("RbWefGfX",(0xf6),4)) .. (aR[7]("WWWDfGfX",(0xf6),4))),Opened=((not(0x0==0x0)))})
Ny7:Paragraph({
Title=((aR[7]("qzWYVeceffeXeefe",(0x65),6)) .. (aR[7]("cbcRXAXWRqReVRec",(0x65),6))),
Desc=((aR[7]("zYbWzXzbYqVWeGfVVqWzfRGXYfGcYf",(0xc9),5)) .. (aR[7]("cDetWccbWDfYVeDAfARceYDqRDetDA",(0xc9),5))),
Image=((aR[7]("zezebcAt",(0x40),2))),
ImageSize=(0x50-0x28),
})
if aR[6](aR[10][6])~=3407701757 then error(0x4896) end
local sYMt=xReJ:Section({Title=((aR[7]("tqtVzGAG",(0x56),2)) .. (aR[7]("GftDbtct",(0x56),2)) .. (aR[7]("AfGGGRbW",(0x56),2)) .. (aR[7]("AfGGGVqb",(0x56),2))),Opened=((2<1))})
sYMt:Paragraph({
Title=((aR[7]("etWbDfeYARzbsAqz",(0x44),1)) .. (aR[7]("DcXsVRVqAbAfbeGz",(0x44),1))),
Desc=((aR[7]("escYXcYXGsAAYs",(0x7a),5)) .. (aR[7]("RARGeqbzqzYWqX",(0x7a),5)) .. (aR[7]("XXesVRqWfWYDAR",(0x7a),5)) .. (aR[7]("RRefVfqYYXAfAY",(0x7a),5)) .. (aR[7]("efRVVbYsbsqc",(0x7a),5))),
Image=((aR[7]("VYeVeAfD",(0x46),3))),
ImageSize=((40+0x12e)-0x12e),
})
local _DmUo1=WL6:Tab({
Title=((aR[7]("YtbqeXzAYess",(0x14),2))),
Icon=((aR[7]("qGcRXWRs",(0xcb),6))),
})
local VpZy6=_DmUo1:Section({Title=((aR[7]("XffYbAXqYbYDAVVezXetGzWz",(0x62),3))),Opened=((1<2))})
VpZy6:Paragraph({
Title=((aR[7]("qzYVtGGXzqYVGWsYDVAVsYYXsA",(0xb3),5))),
Desc=((aR[7]("tzzeAGbXAAARAq",(0xc5),5)) .. (aR[7]("bVAeAfAXADAbAs",(0xc5),5)) .. (aR[7]("AtbDbWbXcYffWb",(0xc5),5)) .. (aR[7]("bcbDAfAcAGARAA",(0xc5),5)) .. (aR[7]("btAqADARAe",(0xc5),5))),
Image=((aR[7]("zstWbzbe",(0x1e),6))),
ImageSize=(0x82-0x5a),
})
if(((3490*808+5)%64)==0x0)then end
VpZy6:Paragraph({
Title=((aR[7]("YAsYAWztYWqbtbtXcebAqcRX",(0x33),6))),
Desc=os.date(((aR[7]("AWtGzqcsbYAtcqAW",(0xc0),6)))),
Image=((aR[7]("zVzbzetRtttftqzY",(0xd2),5))),
ImageSize=(0x1b*0x1+0x3),
})
if(((1807*274+3)%79)>=0x4f)then end
VpZy6:Button({
Title=((aR[7]("ectebRDqAXzssbztAYYAqsbf",(0xc9),4))),
Desc=((aR[7]("XAfVDqRbsG",(0x76),4)) .. (aR[7]("WbXRDWfXRX",(0x76),4)) .. (aR[7]("DYfAXWfAfR",(0x76),4)) .. (aR[7]("XbetWA",(0x76),4))),
Callback=function()
setclipboard(((aR[7]("qecRXYXzRtRbRqVqVfWb",(0x3),2))))
lz1l2:Notify({
Title=((aR[7]("tesXGDtsbscRGsGeRA",(0x37),6))),
Content=((aR[7]("zDDszctAsz",(0xe),2)) .. (aR[7]("XfzVtsDbzz",(0xe),2)) .. (aR[7]("XeRsRzVzVX",(0xe),2)) .. (aR[7]("XfRXVsVt",(0xe),2))),
Icon=((aR[7]("AsXtXAsq",(0xce),3))),
Duration=(0xda-0xd7),
})
end,
})
VpZy6:Button({
Title=((aR[7]("WbXDsAVGfGts",(0xbc),6)) .. (aR[7]("XzXqscWAeDYD",(0xbc),6)) .. (aR[7]("WeRDseczcW",(0xbc),6))),
Desc=((aR[7]("AqsVtYbWteYA",(0xa5),5)) .. (aR[7]("AqtqYWbWtDsX",(0xa5),5)) .. (aR[7]("ARYVYcbDzVYW",(0xa5),5))),
Callback=function()
setclipboard(((aR[7]("efDfscscYtYVtWzzzebY",(0xe9),6))))
lz1l2:Notify({
Title=((aR[7]("bsYVcYztAtXWqtcsVq",(0x25),6))),
Content=((aR[7]("fesRzseXAGAGcDss",(0xbe),4)) .. (aR[7]("zzYsffYAzWRcRqRe",(0xbe),4)) .. (aR[7]("cXXGXVRYXfRbVs",(0xbe),4))),
Icon=((aR[7]("fDfGWGWR",(0xa0),5))),
Duration=(0x2*0x1+0x1),
})
end,
})
if(((3723*3623+2)%67)==0x2e)then end
VpZy6:Keybind({
Title=((aR[7]("GtfXtXeGXRXq",(0x16),3)) .. (aR[7]("bsWXDXVAYcVq",(0x16),3)) .. (aR[7]("bYGXDXWbqXXq",(0x16),3))),
Desc=((aR[7]("DeeWDzDqDsYGsGsRYtsX",(0x4c),4))),
Value=((aR[7]("cRXDRzRVWqRfWsWcWfeV",(0xbb),2))),
Callback=function(_bkmp)
WL6:Toggle()
end,
})
if aR[6](aR[10][1])~=1105023252 then error(0x958e) end
local CnR8a=WL6:Tab({
Title=((aR[7]("zDRfXcAsRcXXGYWYVsGfXfRt",(0x24),4))),
Icon=((aR[7]("GbebYGWq",(0x6f),3))),
})
CnR8a:Button({
Title=((aR[7]("DGXzGsRYzWtttYqADGAARs",(0x1),3)) .. (aR[7]("zWAeVcqfVYcqAzDzGtRVGV",(0x1),3))),
Desc=((aR[7]("YGDtAAtesXqbzfYfAbGDteGsqcbARWXRAVcDXYGeVqRfcGebeXXVWWsqVseztYWz",(0x4e),2)) .. (aR[7]("tzzeDftDbqYbqVGXtRXzcbzecqXGAbcqWYGRVWVXqDVVeRXbDAeVRqfcYXVVYX",(0x4e),2))),
Callback=function()
local iDyoo=((aR[7]("XsXARDRzVqVtWbWfsfWVecfetctDtVDXszsGsfts",(0x70),2)) .. (aR[7]("ftXzRAXDVRWfDeWqWWfDYVfWeXDXDYDesbYqsDtz",(0x70),2)) .. (aR[7]("XGfVXeVbVeWYWAsAWcfWebfetceDsbszsXbVAsAq",(0x70),2)) .. (aR[7]("VsRzVzDcDVWDetYtYqtVDYDAsstsbbsWYctq",(0x70),2)))
local _Yj4gn,dZD=pcall(function()
local _m1g7=game:HttpGet(iDyoo)
if type(_m1g7)~=((aR[7]("DDDfDbeReeYR",(0x38),5)))or#_m1g7==(0x133-0x133)then
error(((aR[7]("bDWGefDVGWDzGeAzWYGVsAGf",(0x56),3)) .. (aR[7]("AecGAfRzsbtVesYVDXtGcctq",(0x56),3)) .. (aR[7]("VeVGtfqzfGDVeYDXDXtAXRWq",(0x56),3)) .. (aR[7]("AtfAfVAsfReXYbeRDq",(0x56),3))))
end
local _E738B=aR[11](_m1g7)
if not _E738B then
error(((aR[7]("fqeVecYtbqsztcqtYzWYRAXRYqAfqb",(0x57),1)) .. (aR[7]("qetRzsXWfzDDRtDWRXWeVGVVYXAYGA",(0x57),1)) .. (aR[7]("qfYYtbXWezWsRVfWXDWscDcVYVbXAz",(0x57),1)) .. (aR[7]("qfYGteXYDqDWRceeVDWscWVc",(0x57),1))))
end
_E738B()
end)
if _Yj4gn then
lz1l2:Notify({
Title=((aR[7]("zYzcYbGzcstWqXXAbYXfRWAA",(0xbd),2))),
Content=((aR[7]("eesYetsXDztWDVsARftAeqbVXADXcRVYtV",(0x5a),3)) .. (aR[7]("WYAbzYbffAseADRsefRYXsAcAzzDqRsARf",(0x5a),3)) .. (aR[7]("RWtYqYVctzbfGcsAqWtqYqVARcXAXqffDz",(0x5a),3)) .. (aR[7]("sAGsqfWGVDqDftXDqYAtfVVzGeAXYAef",(0x5a),3))),
Icon=((aR[7]("RRRXVYVbVWRcRsRWeVRtRWfcWcWz",(0xf),5))),
Duration=(0x361-0x35e),
})
else
lz1l2:Notify({
Title=((aR[7]("tbzesqqtzszfXGWtecRbcVXq",(0x31),1))),
Content=tostring(dZD),
Icon=((aR[7]("AtAXGqqbGWqcqccbWYXtcWXcXsXz",(0xc2),4))),
Duration=(0x7d-0x78),
})
end
end,
})
local _t0i7=WL6:Tab({
Title=((aR[7]("zczXqXbGzbXG",(0x48),6))),
Icon=((aR[7]("AYbfGbGD",(0xfd),6))),
})
if aR[6](aR[10][2])~=689137667 then error(0x832a) end
local fpJav=game:GetService(((aR[7]("tqWeXbsWGtcVtz",(0xd9),3))))
if aR[6](aR[10][3])~=3096514483 then error(0x3bda) end
local eVm=game:GetService(((aR[7]("GRAeqsbtGYcAXWVbVzRG",(0xba),1))))
if(((1937*175+1)%11)>=0xb)then end
local _Ecq=fpJav.LocalPlayer
if aR[6](aR[10][4])~=1308944197 then error(0x9ed7) end
local wLtE=((2+0x3d)-0x3d)
if(((694*264+1)%62)>=0x3e)then end
local _yO5K=nil
if aR[6](aR[10][5])~=2055877387 then error(0x13e6) end
local _B08=nil
if(((3062*100+5)%16)>=0x10)then end
local _PE5=nil
if aR[6](aR[10][6])~=3407701757 then error(0x4b7b) end
local _b8U=(0x2d7-0x2d7)
_t0i7:Toggle({
Title=((aR[7]("DYeqWztqttfRYebAeetttXsG",(0xe),2))),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(YrHn)
if YrHn then
local XW97=_Ecq.Character
if not XW97 then return end
local VEs=XW97:FindFirstChild(((aR[7]("eeDGsRsAsbzc",(0x78),2)) .. (aR[7]("eXDADWtsYAYq",(0x78),2)) .. (aR[7]("DqssYczs",(0x78),2))))
local Neo=XW97:FindFirstChild(((aR[7]("RXeqsAXzeYRDRWDX",(0x82),3))))
if not VEs or not Neo then return end
Neo.AutoRotate=(((0x1-0x1)==0x2))
_B08=Neo
_PE5=VEs
_b8U=(0x6c-0x6c)
if _yO5K then
_yO5K:Disconnect()
_yO5K=nil
end
_yO5K=eVm.Heartbeat:Connect(function(cCVN2)
if not _PE5 or not _PE5.Parent then
_yO5K:Disconnect()
_yO5K=nil
return
end
_b8U=(aR[9])({10,1,10,2,10,3,18,3},{},_b8U,wLtE,cCVN2)
_PE5.CFrame=CFrame.new(_PE5.Position)*CFrame.Angles((0x100-0x100),_b8U,((0+0x34e)-0x34e))
end)
else
if _yO5K then
_yO5K:Disconnect()
_yO5K=nil
end
if _B08 then
_B08.AutoRotate=((1<2))
_B08=nil
end
_PE5=nil
end
end
})
if aR[6](aR[10][1])~=1105023252 then error(0xa05e) end
_t0i7:Slider({
Title=((aR[7]("fstbzAffsftzeVAXzDDetebq",(0xb2),4))),
Desc="",
Value={
Min=(0x0-0x0),
Max=(0x2b5-0x251),
Default=((2+0x328)-0x328),
Step=(0.1*1.0),
},
Callback=function(_JvVb)
wLtE=_JvVb
end
})
local _vMqBP={}
if(((1688*93+3)%58)==0x2c)then end
local X9J=nil
if(((3033*1096+3)%29)==0xc)then end
local mDGHj=(((1+1)==0x1))
if(((1124*3608+6)%31)>=0x1f)then end
_t0i7:Toggle({
Title=((aR[7]("RqDRebVcDfYqWRDXtGfczcYD",(0x8c),4))),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_i4nt)
if _i4nt then
if mDGHj then return end
mDGHj=((0x0==0x0))
for jnVV,A9VC7 in ipairs(workspace:GetDescendants())do
if A9VC7:IsA(((aR[7]("DefzDVDDYzsssXtqzDGXAeqsqDqAcW",(0x44),1))))and not _vMqBP[A9VC7]then
_vMqBP[A9VC7]=A9VC7.HoldDuration
A9VC7.HoldDuration=(0x329-0x329)
end
end
X9J=workspace.DescendantAdded:Connect(function(a2Ez)
if mDGHj and a2Ez:IsA(((aR[7]("feDXeqDfeVYtYAsfsDtzststsqYqYs",(0x37),5))))and not _vMqBP[a2Ez]then
_vMqBP[a2Ez]=a2Ez.HoldDuration
a2Ez.HoldDuration=(0x186-0x186)
end
end)
else
if not mDGHj then return end
mDGHj=(((1+1)==0x1))
for _ges,_m9U1 in pairs(_vMqBP)do
if _ges and _ges.Parent then
_ges.HoldDuration=_m9U1
end
end
for oAx in pairs(_vMqBP)do
_vMqBP[oAx]=nil
end
if X9J then
X9J:Disconnect()
X9J=nil
end
end
end
})
_t0i7:Button({
Title=((aR[7]("XcRtfzWVcsWRezXsWDWYVRebVb",(0x1e),1))),
Desc="",
Icon=((aR[7]("sXYbYqYe",(0x46),6)) .. (aR[7]("sAsDfAYG",(0x46),6)) .. (aR[7]("DVYzYGYR",(0x46),6)) .. (aR[7]("ststfAtz",(0x46),6)) .. (aR[7]("sRsVYR",(0x46),6))),
Callback=function()
local _xKFFi=game.Players.LocalPlayer.PlayerGui:FindFirstChild(((aR[7]("VVVtVXRz",(0x93),5))))
if _xKFFi then _xKFFi:Destroy()end
local _cw2N=Instance.new(((aR[7]("RbXDfbVbWbWVWAfVDt",(0xb3),2))))
local Vw7T=(0x1b3-0x1b2)
local TnPa=(((0x1-0x1)==0x2))
local mWru=(((0x1-0x1)==0x2))
local Puq=Instance.new(((aR[7]("eVWbfRfzes",(0x2d),4))))
local tdH=Instance.new(((aR[7]("qGGRAWGAXWGeqbqXczcX",(0xc6),4))))
local C3v=Instance.new(((aR[7]("RtXGccXXRcXtXsXAVYVA",(0x3),5))))
local Zcw=Instance.new(((aR[7]("GfcVtctGsbGYqsRebfbc",(0xf2),3))))
local RA9=Instance.new(((aR[7]("qWbsARGVAsqcqbqGqW",(0x6a),5))))
local _lZJiM=Instance.new(((aR[7]("DqeVffeGYfeDDADRsbsR",(0x47),4))))
local oWHxW=Instance.new(((aR[7]("tGzbzebGGtbYbbAeqG",(0x2e),2))))
local Hzjy=Instance.new(((aR[7]("GeqbqGqfczVfXtXARDWq",(0xdd),2))))
local _VqCU=Instance.new(((aR[7]("zfbqAAAeGczeqXcGqWqb",(0xd7),6))))
local _dhc=Instance.new(((aR[7]("tVYDYYYRAYtztXtezcze",(0x7b),4))))
local rg0K=Instance.new(((aR[7]("VDVzRAReeAVqVfWtWWft",(0xf),4))))
_cw2N.Name=((aR[7]("YqYVYWzY",(0x33),6)))
_cw2N.Parent=game.Players.LocalPlayer:WaitForChild(((aR[7]("sWbseszGfcXWXeWzcq",(0x7d),3))))
_cw2N.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
_cw2N.ResetOnSpawn=(((0x1-0x1)==0x2))
Puq.Parent=_cw2N
Puq.BackgroundColor3=Color3.fromRGB((0x23*0x2+0x5d),((255+0x70)-0x70),(0x6*0x16+0x5))
Puq.BorderColor3=Color3.fromRGB(((103+0x1ed)-0x1ed),((221+0x312)-0x312),((213+0x349)-0x349))
Puq.Position=UDim2.new((0.100320168*1.0),(0x0-0x0),(0.379746825*1.0),(0xbe-0xbe))
Puq.Size=UDim2.new((0xd8-0xd8),((190+0x331)-0x331),(0x0-0x0),(0x11d-0xe4))
tdH.Name=((aR[7]("fzfA",(0xae),2)))
tdH.Parent=Puq
tdH.BackgroundColor3=Color3.fromRGB(((79+0x34f)-0x34f),(0x145-0x46),(0x16*0x6+0x14))
tdH.Size=UDim2.new((0x23e-0x23e),(0x16*0x2+0x0),(0x0-0x0),(0x16*0x1+0x6))
tdH.Font=Enum.Font.SourceSans
tdH.Text=((aR[7]("zXqsRA",(0x36),6)))
tdH.TextColor3=Color3.fromRGB((0x1a4-0x1a4),((0+0x33e)-0x33e),(0x0-0x0))
tdH.TextSize=(14.0*1.0)
C3v.Name=((aR[7]("szDfDRsc",(0x63),4)))
C3v.Parent=Puq
C3v.BackgroundColor3=Color3.fromRGB((0x4c*0x2+0x3f),(0x18e7-0x17e8),(0x1e*0x2+0x3d))
C3v.Position=UDim2.new(((0+0x372)-0x372),(0x263-0x263),(0.491228074*1.0),(0x0-0x0))
C3v.Size=UDim2.new((0x34d-0x34d),(0x15*0x2+0x2),((0+0x17f)-0x17f),(0x3f0-0x3d4))
C3v.Font=Enum.Font.SourceSans
C3v.Text=((aR[7]("ebVGAs",(0xe1),3)))
C3v.TextColor3=Color3.fromRGB((0x70-0x70),(0x0-0x0),(0x0-0x0))
C3v.TextSize=(14.0+0x0)
Zcw.Name=((aR[7]("bXAVGzGf",(0xf9),6)))
Zcw.Parent=Puq
Zcw.BackgroundColor3=Color3.fromRGB(((255+0x87)-0x87),(0x123-0x2a),((74+0x48)-0x48))
Zcw.Position=UDim2.new((0.702823281+0x0),((0+0x5c)-0x5c),(0.491228074*1.0),(0x2c9-0x2c9))
Zcw.Size=UDim2.new((0x14-0x14),(0x7*0x8+0x0),(0xb-0xb),(0x134-0x118))
Zcw.Font=Enum.Font.SourceSans
Zcw.Text=((aR[7]("VYRsqAfAbqts",(0x41),3)))
Zcw.TextColor3=Color3.fromRGB(((0+0x151)-0x151),(0x346-0x346),(0x337-0x337))
Zcw.TextSize=(14.0*1.0)
RA9.Parent=Puq
RA9.BackgroundColor3=Color3.fromRGB((0x313-0x221),(0x2d6-0x29a),(0x3c*0x2+0x87))
RA9.Position=UDim2.new((0.469327301*1.0),(0x32b-0x32b),(0x223-0x223),(0x35d-0x35d))
RA9.Size=UDim2.new((0x30f-0x30f),(0x38e-0x32a),(0x295-0x295),(0xc*0x2+0x4))
RA9.Font=Enum.Font.SourceSans
RA9.Text=((aR[7]("XXVqsqWGfbtzRcRAqAWbfsfAWA",(0x7e),6)))
RA9.TextColor3=Color3.fromRGB((0x0-0x0),(0x130-0x130),(0x152-0x152))
RA9.TextScaled=((1<2))
RA9.TextSize=(14.0+0x0)
RA9.TextWrapped=(((0x1+0x0)==0x1))
_lZJiM.Name=((aR[7]("eWDzRVzY",(0xc9),3)))
_lZJiM.Parent=Puq
_lZJiM.BackgroundColor3=Color3.fromRGB((0x38*0x2+0x15),(0x17*0x6+0x7),(0x19e6-0x18e7))
_lZJiM.Position=UDim2.new((0.231578946*1.0),(0x316-0x316),(0x0-0x0),(0x14c-0x14c))
_lZJiM.Size=UDim2.new((0x27-0x27),(0x10*0x2+0xd),(0x1dd-0x1dd),(0x156-0x13a))
_lZJiM.Font=Enum.Font.SourceSans
_lZJiM.Text=((aR[7]("RD",(0x6e),1)))
_lZJiM.TextColor3=Color3.fromRGB((0x22f-0x22f),(0x230-0x230),(0x34f-0x34f))
_lZJiM.TextScaled=(((0x1+0x0)==0x1))
_lZJiM.TextSize=(14.0+0x0)
_lZJiM.TextWrapped=((not(0x1==0x0)))
oWHxW.Name=((aR[7]("fAAXffssVb",(0x7c),3)))
oWHxW.Parent=Puq
oWHxW.BackgroundColor3=Color3.fromRGB(((255+0x2f0)-0x2f0),((85+0x86)-0x86),(0x26e-0x26e))
oWHxW.Position=UDim2.new((0.468421042*1.0),((0+0x32)-0x32),(0.491228074*1.0),(0xe6-0xe6))
oWHxW.Size=UDim2.new((0xc1-0xc1),((44+0x1dd)-0x1dd),(0x2aa-0x2aa),(0x3*0x2+0x16))
oWHxW.Font=Enum.Font.SourceSans
oWHxW.Text=((aR[7]("Gq",(0x53),5)))
oWHxW.TextColor3=Color3.fromRGB((0x251-0x251),((0+0x33e)-0x33e),(0x59-0x59))
oWHxW.TextScaled=((not(0x1==0x0)))
oWHxW.TextSize=(14.0+0x0)
oWHxW.TextWrapped=(((0x1+0x0)==0x1))
Hzjy.Name=((aR[7]("sWsRYGYX",(0x72),2)))
Hzjy.Parent=Puq
Hzjy.BackgroundColor3=Color3.fromRGB(((123+0x2df)-0x2df),(0x3e*0x2+0x83),(0x194-0x9d))
Hzjy.Position=UDim2.new((0.231578946*1.0),((0+0x167)-0x167),(0.491228074*1.0),(0x8d-0x8d))
Hzjy.Size=UDim2.new(((0+0x190)-0x190),((45+0xde)-0xde),(0x9b-0x9b),((29+0xe8)-0xe8))
Hzjy.Font=Enum.Font.SourceSans
Hzjy.Text=((aR[7]("AD",(0xc5),6)))
Hzjy.TextColor3=Color3.fromRGB((0x22e-0x22e),(0x66-0x66),(0x62-0x62))
Hzjy.TextScaled=((1<2))
Hzjy.TextSize=(14.0*1.0)
Hzjy.TextWrapped=((1<2))
_VqCU.Name=((aR[7]("eVWqWXWRff",(0x2a),4)))
_VqCU.Parent=Puq
_VqCU.BackgroundColor3=Color3.fromRGB((0x6*0x25+0x3),(0x7*0x3+0x4),(0x100-0x100))
_VqCU.Font=Enum.Font.SourceSans
_VqCU.Size=UDim2.new((0x0-0x0),(0x8*0x2+0x1d),(0x1b8-0x1b8),(0x3*0x2+0x16))
_VqCU.Text=((aR[7]("AqAXtfqfcYzt",(0x93),3)))
_VqCU.TextSize=((30+0x20a)-0x20a)
_VqCU.Position=UDim2.new((0x0-0x0),(0x0-0x0),-(0x13-0x12),(0x18*0x1+0x3))
_dhc.Name=((aR[7]("bYzzbVbeAXAVGqGR",(0x21),2)))
_dhc.Parent=Puq
_dhc.BackgroundColor3=Color3.fromRGB(((192+0x15e)-0x15e),(0x6*0x19+0x0),((230+0x29b)-0x29b))
_dhc.Font=Enum.Font.SourceSans
_dhc.Size=UDim2.new((0x180-0x180),((45+0x40)-0x40),(0x295-0x295),(0x9*0x2+0xa))
_dhc.Text=((aR[7]("sAAYffqqssbR",(0x2b),3)))
_dhc.TextSize=((40+0x270)-0x270)
_dhc.Position=UDim2.new(((0+0x11e)-0x11e),(0x1f*0x1+0xd),-((1+0x197)-0x197),(0x5*0x2+0x11))
rg0K.Name=((aR[7]("DqsssssRsVYbscttAR",(0x60),4)))
rg0K.Parent=Puq
rg0K.BackgroundColor3=Color3.fromRGB((0x9*0x15+0x3),((150+0x350)-0x350),(0x1842-0x175c))
rg0K.Font=Enum.Font.SourceSans
rg0K.Size=UDim2.new((0xe7-0xe7),(0x6*0x2+0x21),(0x261-0x261),((28+0x360)-0x360))
rg0K.Text=((aR[7]("WY",(0x9),5)))
rg0K.TextSize=(0x488-0x460)
rg0K.Position=UDim2.new(((0+0x208)-0x208),(0x5ac-0x580),-(0x1a-0x19),(0x675-0x63c))
rg0K.Visible=((not(0x0==0x0)))
Vw7T=((1+0x19b)-0x19b)
local HG459=game:GetService(((aR[7]("fcesDbeqsGsttA",(0x83),2)))).LocalPlayer
local waT25=game.Players.LocalPlayer.Character
local fBzX4=waT25 and waT25:FindFirstChildWhichIsA(((aR[7]("AYettqWcXfzeYttG",(0x5d),3))))
TnPa=((not(0x0==0x0)))
game:GetService(((aR[7]("ffDtWfsYDfYAYWYbzsYc",(0x32),6)))):SetCore(((aR[7]("sWzqtVAW",(0x93),1)) .. (aR[7]("YYzfzYAY",(0x93),1)) .. (aR[7]("zXzVtGAX",(0x93),1)) .. (aR[7]("tVzVtRAG",(0x93),1))),{
Title=((aR[7]("ecsGAGYAtzqtDqDbWbYzYDtbYb",(0x2f),6))),
Text=((aR[7]("RsfsczVfeDVtWAsc",(0xd5),6)) .. (aR[7]("bXAAARbRRDRbsseY",(0xd5),6)) .. (aR[7]("cbfbXzRYDsqAqtbt",(0xd5),6)) .. (aR[7]("cAXWffRsVqDczXRe",(0xd5),6)) .. (aR[7]("XGRXVcYt",(0xd5),6))),
Icon=((aR[7]("eGDbVRYYsVtttVstsqzcbWAeGttGtDbzqbccXXXARRVqRRWz",(0xa6),6)) .. (aR[7]("VVWXWeezYqfeDYDDsbYXAWYbtVzYzRbbAzAAGbGGqsqfce",(0xa6),6))),
Duration=(0x2a1-0x29c)
})
Puq.Active=(((0x1+0x0)==0x1))
Puq.Draggable=(((2-1)==0x1))
Zcw.MouseButton1Down:connect(function()
if TnPa==((not(0x1==0x0)))then
TnPa=((2<1))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,((0x0==0x0)))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,(((0x1+0x0)==0x1)))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,(((0x1+0x0)==0x1)))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,((not(0x1==0x0))))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,((0x0==0x0)))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,((not(0x1==0x0))))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,((0x0==0x0)))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,(((2-1)==0x1)))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,((1<2)))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,((1<2)))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,(((0x1+0x0)==0x1)))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,(((2-1)==0x1)))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,((not(0x1==0x0))))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,((not(0x1==0x0))))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,(((0x1+0x0)==0x1)))
HG459.Character.Humanoid:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
else
TnPa=((0x0==0x0))
for FLHR=(0xb8-0xb7),Vw7T do
spawn(function()
local zzQX=game:GetService(((aR[7]("fRDseWtWYXsVssYRYzsc",(0x3a),5)))).Heartbeat
mWru=((0x0==0x0))
local uWo8l=game.Players.LocalPlayer.Character
local _UMS=uWo8l and uWo8l:FindFirstChildWhichIsA(((aR[7]("DWftDqeWeeYWsDzf",(0x3e),1))))
while mWru and zzQX:Wait()and uWo8l and _UMS and _UMS.Parent do
if _UMS.MoveDirection.Magnitude>(0x313-0x313)then
uWo8l:TranslateBy(_UMS.MoveDirection)
end
end
end)
end
game.Players.LocalPlayer.Character.Animate.Disabled=(((0x1+0x0)==0x1))
local _va8=game.Players.LocalPlayer.Character
local _PDm=_va8:FindFirstChildOfClass(((aR[7]("tWtetDzqbVbGbAqX",(0x37),2))))or _va8:FindFirstChildOfClass(((aR[7]("WAeRfYfbYRGebAzctDDs",(0x1b),3)) .. (aR[7]("tVqYcbXVceVbeXtDYt",(0x1b),3))))
for _MdZK,bokzt in next,_PDm:GetPlayingAnimationTracks()do
bokzt:AdjustSpeed(((0+0x210)-0x210))
end
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,((0x0==0x1)))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,(((1+1)==0x1)))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,((0x0==0x1)))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,((0x0==0x1)))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,((0x0==0x1)))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,(((0x1-0x1)==0x2)))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,(((0x1-0x1)==0x2)))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,(((0x1-0x1)==0x2)))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,((0x0==0x1)))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,(((0x1-0x1)==0x2)))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,((not(0x0==0x0))))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,((2<1)))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,((0x0==0x1)))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,((2<1)))
HG459.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,(((0x1-0x1)==0x2)))
HG459.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Swimming)
end
if game:GetService(((aR[7]("bttVzVtcbYzXzf",(0x8e),4)))).LocalPlayer.Character:FindFirstChildOfClass(((aR[7]("XcqsqfcecGcRXAXD",(0xdc),4)))).RigType==Enum.HumanoidRigType.R6 then
local gAWBD=game.Players.LocalPlayer
local _rh8W=gAWBD.Character.Torso
local deg=((not(0x1==0x0)))
local Ld80h=((0x0==0x0))
local cE7vt={f=(0x2b4-0x2b4),b=(0x0-0x0),l=((0+0x74)-0x74),r=(0x159-0x159)}
local sQ1mp={f=(0x42-0x42),b=(0x33f-0x33f),l=(0x99-0x99),r=((0+0x382)-0x382)}
local _tfc2=(0x207-0x1d5)
local XRlr=(0x96-0x96)
local _UeIR=Instance.new(((aR[7]("XzXqXqfsRAWYVfDY",(0xc5),2))),_rh8W)
_UeIR.P=(90000.0*1.0)
_UeIR.maxTorque=Vector3.new((9000000000.0+0x0),(9000000000.0+0x0),(9000000000.0*1.0))
_UeIR.cframe=_rh8W.CFrame
local fs0=Instance.new(((aR[7]("WVfqeXDGDYDVsXYDszYDYVbD",(0x67),2))),_rh8W)
fs0.velocity=Vector3.new(((0+0x22f)-0x22f),(0.1+0x0),(0x0-0x0))
fs0.maxForce=Vector3.new((9000000000.0+0x0),(9000000000.0*1.0),(9000000000.0*1.0))
if TnPa==((1<2))then
gAWBD.Character.Humanoid.PlatformStand=(((0x1+0x0)==0x1))
end
while TnPa==(((2-1)==0x1))or game:GetService(((aR[7]("sczXzzzGtXzVzA",(0xd2),5)))).LocalPlayer.Character.Humanoid.Health==(0x87-0x87)do
game:GetService(((aR[7]("VXXVRqWqVRVtVzWAfsfz",(0x7),4)))).RenderStepped:Wait()
if cE7vt.l+cE7vt.r~=(0x26b-0x26b)or cE7vt.f+cE7vt.b~=(0x26e-0x26e)then
XRlr=(aR[9])({10,1,1,1,3,10,1,10,2,2,3},{(0.5*1.0)},XRlr,_tfc2)
if XRlr>_tfc2 then
XRlr=_tfc2
end
elseif not(cE7vt.l+cE7vt.r~=(0x0-0x0)or cE7vt.f+cE7vt.b~=(0x22f-0x22f))and XRlr~=(0x0-0x0)then
XRlr=(aR[9])({10,1,1,1,12},{(0x328-0x327)},XRlr)
if XRlr<(0x240-0x240)then
XRlr=(0x299-0x299)
end
end
if(cE7vt.l+cE7vt.r)~=(0x12d-0x12d)or(cE7vt.f+cE7vt.b)~=(0xc1-0xc1)then
fs0.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(cE7vt.f+cE7vt.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(cE7vt.l+cE7vt.r,(cE7vt.f+cE7vt.b)*(0.2*1.0),(0x99-0x99)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*XRlr
sQ1mp={f=cE7vt.f,b=cE7vt.b,l=cE7vt.l,r=cE7vt.r}
elseif(cE7vt.l+cE7vt.r)==(0x2a2-0x2a2)and(cE7vt.f+cE7vt.b)==((0+0x17a)-0x17a)and XRlr~=(0x2b6-0x2b6)then
fs0.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(sQ1mp.f+sQ1mp.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(sQ1mp.l+sQ1mp.r,(sQ1mp.f+sQ1mp.b)*(0.2*1.0),(0x8c-0x8c)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*XRlr
else
fs0.velocity=Vector3.new((0xc8-0xc8),(0x1c1-0x1c1),(0xc5-0xc5))
end
_UeIR.cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((cE7vt.f+cE7vt.b)*(0x341-0x30f)*XRlr/_tfc2),(0x0-0x0),(0x111-0x111))
end
cE7vt={f=(0x35c-0x35c),b=(0x1fb-0x1fb),l=(0x2eb-0x2eb),r=(0x260-0x260)}
sQ1mp={f=(0x334-0x334),b=(0x1a1-0x1a1),l=(0x371-0x371),r=(0x1b0-0x1b0)}
XRlr=(0x30a-0x30a)
_UeIR:Destroy()
fs0:Destroy()
gAWBD.Character.Humanoid.PlatformStand=((2<1))
game.Players.LocalPlayer.Character.Animate.Disabled=((0x0==0x1))
mWru=((0x0==0x1))
else
local PBbwE=game.Players.LocalPlayer
local _i5l=PBbwE.Character.UpperTorso
local _r3k=((not(0x1==0x0)))
local _cWyPU=(((0x1+0x0)==0x1))
local _TQoG6={f=(0x1ea-0x1ea),b=((0+0x1a5)-0x1a5),l=((0+0x2af)-0x2af),r=(0x125-0x125)}
local O3Uk4={f=(0x0-0x0),b=((0+0x32)-0x32),l=(0x0-0x0),r=(0x315-0x315)}
local H1c=(0x352-0x320)
local m5oR=(0x233-0x233)
local rcaQ9=Instance.new(((aR[7]("XYYfXRXbtbWsRDsc",(0xd3),3))),_i5l)
rcaQ9.P=(90000.0*1.0)
rcaQ9.maxTorque=Vector3.new((9000000000.0*1.0),(9000000000.0*1.0),(9000000000.0*1.0))
rcaQ9.cframe=_i5l.CFrame
local _NV3=Instance.new(((aR[7]("GWGYWqbRAYYbRVbfWbzcADDs",(0x2b),3))),_i5l)
_NV3.velocity=Vector3.new((0x49-0x49),(0.1*1.0),(0x1a9-0x1a9))
_NV3.maxForce=Vector3.new((9000000000.0*1.0),(9000000000.0*1.0),(9000000000.0+0x0))
if TnPa==(((2-1)==0x1))then
PBbwE.Character.Humanoid.PlatformStand=((0x0==0x0))
end
while TnPa==(((0x1+0x0)==0x1))or game:GetService(((aR[7]("fsfceWfDDeDRYf",(0x8b),2)))).LocalPlayer.Character.Humanoid.Health==(0x1b8-0x1b8)do
wait()
if _TQoG6.l+_TQoG6.r~=(0x0-0x0)or _TQoG6.f+_TQoG6.b~=(0xf4-0xf4)then
m5oR=(aR[9])({10,1,1,1,3,10,1,10,2,2,3},{(0.5+0x0)},m5oR,H1c)
if m5oR>H1c then
m5oR=H1c
end
elseif not(_TQoG6.l+_TQoG6.r~=(0x20-0x20)or _TQoG6.f+_TQoG6.b~=(0x0-0x0))and m5oR~=((0+0x279)-0x279)then
m5oR=(aR[9])({10,1,1,1,12},{(0x230-0x22f)},m5oR)
if m5oR<(0x192-0x192)then
m5oR=(0x151-0x151)
end
end
if(_TQoG6.l+_TQoG6.r)~=(0x0-0x0)or(_TQoG6.f+_TQoG6.b)~=(0x383-0x383)then
_NV3.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(_TQoG6.f+_TQoG6.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(_TQoG6.l+_TQoG6.r,(_TQoG6.f+_TQoG6.b)*(0.2*1.0),(0x0-0x0)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*m5oR
O3Uk4={f=_TQoG6.f,b=_TQoG6.b,l=_TQoG6.l,r=_TQoG6.r}
elseif(_TQoG6.l+_TQoG6.r)==(0xb7-0xb7)and(_TQoG6.f+_TQoG6.b)==(0x13d-0x13d)and m5oR~=(0x0-0x0)then
_NV3.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(O3Uk4.f+O3Uk4.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(O3Uk4.l+O3Uk4.r,(O3Uk4.f+O3Uk4.b)*(0.2+0x0),(0x0-0x0)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*m5oR
else
_NV3.velocity=Vector3.new((0x318-0x318),(0x32d-0x32d),(0x0-0x0))
end
rcaQ9.cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((_TQoG6.f+_TQoG6.b)*(0x226-0x1f4)*m5oR/H1c),(0x1d6-0x1d6),(0x145-0x145))
end
_TQoG6={f=(0x250-0x250),b=(0x0-0x0),l=(0x0-0x0),r=(0x0-0x0)}
O3Uk4={f=(0x346-0x346),b=(0x2b9-0x2b9),l=(0x0-0x0),r=((0+0x6)-0x6)}
m5oR=(0xf4-0xf4)
rcaQ9:Destroy()
_NV3:Destroy()
PBbwE.Character.Humanoid.PlatformStand=(((0x1-0x1)==0x2))
game.Players.LocalPlayer.Character.Animate.Disabled=((2<1))
mWru=(((1+1)==0x1))
end
end)
local _sxhE
tdH.MouseButton1Down:connect(function()
_sxhE=tdH.MouseEnter:connect(function()
while _sxhE do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new((0x296-0x296),(0x180-0x17f),((0+0x323)-0x323))
end
end)
end)
tdH.MouseLeave:connect(function()
if _sxhE then
_sxhE:Disconnect()
_sxhE=nil
end
end)
local _g54nK
C3v.MouseButton1Down:connect(function()
_g54nK=C3v.MouseEnter:connect(function()
while _g54nK do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new((0x107-0x107),-(0x2-0x1),(0x0-0x0))
end
end)
end)
C3v.MouseLeave:connect(function()
if _g54nK then
_g54nK:Disconnect()
_g54nK=nil
end
end)
game:GetService(((aR[7]("zRsVsAYczVtXtV",(0xc9),5)))).LocalPlayer.CharacterAdded:Connect(function(nYFyq)
wait((0.7+0x0))
game.Players.LocalPlayer.Character.Humanoid.PlatformStand=((0x0==0x1))
game.Players.LocalPlayer.Character.Animate.Disabled=((0x0==0x1))
end)
_lZJiM.MouseButton1Down:connect(function()
Vw7T=(aR[9])({10,1,1,1,3},{(0x2c5-0x2c4)},Vw7T)
oWHxW.Text=Vw7T
if TnPa==(((2-1)==0x1))then
mWru=(((0x1-0x1)==0x2))
for LxRtc=(0x220-0x21f),Vw7T do
spawn(function()
local cdHee=game:GetService(((aR[7]("GcGDqeXbXXXAcWVsWsRG",(0xa3),6)))).Heartbeat
mWru=(((0x1+0x0)==0x1))
local _jdY=game.Players.LocalPlayer.Character
local _qxYQj=_jdY and _jdY:FindFirstChildWhichIsA(((aR[7]("YGtezAzbzWtstAtf",(0xcf),5))))
while mWru and cdHee:Wait()and _jdY and _qxYQj and _qxYQj.Parent do
if _qxYQj.MoveDirection.Magnitude>(0x0-0x0)then
_jdY:TranslateBy(_qxYQj.MoveDirection)
end
end
end)
end
end
end)
Hzjy.MouseButton1Down:connect(function()
if Vw7T==(0x152-0x151)then
oWHxW.Text=((aR[7]("zRbYzXzebt",(0x99),4)) .. (aR[7]("tXctbAbqXY",(0x99),4)) .. (aR[7]("zYzfzbzXXY",(0x99),4)) .. (aR[7]("tXzRbGzeXY",(0x99),4)) .. (aR[7]("GW",(0x99),4)))
wait((0x11-0x10))
oWHxW.Text=Vw7T
else
Vw7T=(aR[9])({10,1,1,1,12},{(0x199-0x198)},Vw7T)
oWHxW.Text=Vw7T
if TnPa==((0x0==0x0))then
mWru=(((1+1)==0x1))
for Wi8dI=(0xf5-0xf4),Vw7T do
spawn(function()
local j3VT6=game:GetService(((aR[7]("WsDRetfRezDYDGYbYXYt",(0xb5),5)))).Heartbeat
mWru=((0x0==0x0))
local HzR69=game.Players.LocalPlayer.Character
local _TexK=HzR69 and HzR69:FindFirstChildWhichIsA(((aR[7]("stfReqDcDsDbDDsX",(0x46),4))))
while mWru and j3VT6:Wait()and HzR69 and _TexK and _TexK.Parent do
if _TexK.MoveDirection.Magnitude>(0x1be-0x1be)then
HzR69:TranslateBy(_TexK.MoveDirection)
end
end
end)
end
end
end
end)
_VqCU.MouseButton1Click:Connect(function()
_cw2N:Destroy()
end)
_dhc.MouseButton1Click:Connect(function()
tdH.Visible=(((1+1)==0x1))
C3v.Visible=((2<1))
Zcw.Visible=((not(0x0==0x0)))
_lZJiM.Visible=((not(0x0==0x0)))
oWHxW.Visible=((2<1))
Hzjy.Visible=(((1+1)==0x1))
_dhc.Visible=((not(0x0==0x0)))
rg0K.Visible=(((0x1+0x0)==0x1))
_cw2N.Frame.BackgroundTransparency=(0x2c4-0x2c3)
_VqCU.Position=UDim2.new((0x41-0x41),((0+0xe0)-0xe0),-(0x365-0x364),(0xd4-0x9b))
end)
rg0K.MouseButton1Click:Connect(function()
tdH.Visible=((not(0x1==0x0)))
C3v.Visible=((not(0x1==0x0)))
Zcw.Visible=(((2-1)==0x1))
_lZJiM.Visible=((0x0==0x0))
oWHxW.Visible=(((2-1)==0x1))
Hzjy.Visible=((0x0==0x0))
_dhc.Visible=((not(0x1==0x0)))
rg0K.Visible=((0x0==0x1))
_cw2N.Frame.BackgroundTransparency=(0x2d8-0x2d8)
_VqCU.Position=UDim2.new((0x0-0x0),(0x97-0x97),-(0x90-0x8f),(0xc*0x2+0x3))
end)
end
})
if(((2250*2245+4)%50)==0x1d)then end
local Krkqj=((0x0==0x1))
local _djDgl=(0x147-0x137)
local J1jso=nil
local _hFI=nil
_t0i7:Toggle({
Title=((aR[7]("cAfDWAXteR",(0x66),4)) .. (aR[7]("WtccWfVeXA",(0x66),4)) .. (aR[7]("eRfsXsVRfs",(0x66),4)) .. (aR[7]("cbfVVV",(0x66),4))),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_Z3C)
Krkqj=_Z3C
if _Z3C then
local GXgV=game.Players.LocalPlayer.Character
local xczhf=GXgV and GXgV:FindFirstChild(((aR[7]("XWRbRzRRRGRRRVfV",(0x94),5))))
if xczhf then
if _hFI==nil then
_hFI=xczhf.WalkSpeed
end
xczhf.WalkSpeed=_djDgl
end
J1jso=game:GetService(((aR[7]("DYfAcXzWVscAzRRffseG",(0x3c),3)))).Heartbeat:Connect(function()
local mbC=game.Players.LocalPlayer.Character
local cvuV=mbC and mbC:FindFirstChild(((aR[7]("tzzYbsbcbbAXGRbG",(0xf9),6))))
if cvuV and cvuV.WalkSpeed~=_djDgl then
cvuV.WalkSpeed=_djDgl
end
end)
print(((aR[7]("qzzGzAGtscYRGGWs",(0x34),5)) .. (aR[7]("zRqqYRztGfztzsXR",(0x34),5)) .. (aR[7]("sbzeGXYDtsGRzeDz",(0x34),5)) .. (aR[7]("qzsRtsGftcstGVDD",(0x34),5)) .. (aR[7]("sVqbzbtfVt",(0x34),5))),_djDgl)
else
if J1jso then
J1jso:Disconnect()
J1jso=nil
end
local Q1BaC=game.Players.LocalPlayer.Character
local Uu6FV=Q1BaC and Q1BaC:FindFirstChild(((aR[7]("XzGVqccXcYcAXsXR",(0xd7),4))))
if Uu6FV then
if _hFI then
Uu6FV.WalkSpeed=_hFI
_hFI=nil
end
end
print(((aR[7]("tsDfeYzWsftqAAYXszqAAsbAce",(0x50),6)) .. (aR[7]("VVtffXYtbeYAscGzzGYYqRAsAe",(0x50),6)) .. (aR[7]("WcecztDcesbetzzYGcztbDczbG",(0x50),6))))
end
end
})
_t0i7:Slider({
Title=((aR[7]("zAVWXYqezqGXtAWDbYGWDAzX",(0xb8),3))),
Desc="",
Step=(0x281-0x280),
Value={
Default=(0x6*0x2+0x4),
Min=(0x2*0x8+0x0),
Max=(0x49a-0x2a6)
},
Callback=function(pfK)
_djDgl=pfK
if Krkqj then
local oep7m=game.Players.LocalPlayer.Character
local Zx6=oep7m and oep7m:FindFirstChild(((aR[7]("ezDYssscsbYXtRsG",(0x39),6))))
if Zx6 then
Zx6.WalkSpeed=pfK
end
end
end
})
if aR[6](aR[10][2])~=689137667 then error(0xd85a) end
_t0i7:Toggle({
Title=((aR[7]("WRGDGXftcYqz",(0xf2),3))),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_sIBn)
local _GYqDL=game:GetService(((aR[7]("RscYcVXecYXzRf",(0x6),5)))).LocalPlayer
local _OkLO1=game:GetService(((aR[7]("WffGfqfYfWDssXDADAYD",(0x87),2))))
local ZZG=_GYqDL.Character
if _sIBn then
if _G.NoclipConnection then _G.NoclipConnection:Disconnect()end
if _G.CharacterAddedConnection then _G.CharacterAddedConnection:Disconnect()end
if ZZG then
for _RoFkc,hfBwh in ipairs(ZZG:GetDescendants())do
if hfBwh:IsA(((aR[7]("qbqVqzGVcXRsXqcY",(0xb8),6))))then
hfBwh.CanCollide=(((1+1)==0x1))
end
end
end
_G.NoclipConnection=_OkLO1.Stepped:Connect(function()
local Dn6M=_GYqDL.Character
if Dn6M then
for LqXi,Xq2 in ipairs(Dn6M:GetDescendants())do
if Xq2:IsA(((aR[7]("GbGVGzAVqXXscqqY",(0xc8),6))))then
Xq2.CanCollide=(((1+1)==0x1))
end
end
end
end)
_G.CharacterAddedConnection=_GYqDL.CharacterAdded:Connect(function(O6M)
task.wait((0.5*1.0))
if _sIBn then
for cnjvR,_UHa in ipairs(O6M:GetDescendants())do
if _UHa:IsA(((aR[7]("AsAzWqtVfffDAzcG",(0x5d),3))))then
_UHa.CanCollide=((0x0==0x1))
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
if ZZG then
for tzim,_wTk in ipairs(ZZG:GetDescendants())do
if _wTk:IsA(((aR[7]("eWWseqettRsWYttq",(0x44),1))))then
_wTk.CanCollide=((not(0x1==0x0)))
end
end
end
end
end
})
if aR[6](aR[10][3])~=3096514483 then error(0x52f1) end
_t0i7:Toggle({
Title=((aR[7]("XeDteeRRDDsfVRDsDX",(0x80),4))),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_JBB)
if _JBB then
if _G.JumpConnection then
_G.JumpConnection:Disconnect()
_G.JumpConnection=nil
end
_G.JumpConnection=game:GetService(((aR[7]("XfsAcseVebVW",(0x16),3)) .. (aR[7]("AWWqXtDRcbee",(0x16),3)) .. (aR[7]("DYcVbAce",(0x16),3)))).JumpRequest:Connect(function()
local GaFma=game:GetService(((aR[7]("WcfsWWeXfReefV",(0x6c),6)))).LocalPlayer
local _oG7C=GaFma.Character
if _oG7C then
local rtk=_oG7C:FindFirstChildOfClass(((aR[7]("bDAfGWqbqscAXGqt",(0xcd),6))))
if rtk then
rtk:ChangeState(Enum.HumanoidStateType.Jumping)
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
if aR[6](aR[10][4])~=1308944197 then error(0x911d) end
local _A8B=game:GetService(((aR[7]("XfRWftfDDWDesW",(0x25),1))))
local a7q6N=_A8B.LocalPlayer
local D27nA=game:GetService(((aR[7]("sGtbtsYctfzqzbAGADAW",(0xd4),5))))
if(((481*3338+6)%84)==0x4c)then end
local _d65Zc=((70+0x1cf)-0x1cf)
if aR[6](aR[10][5])~=2055877387 then error(0xb47a) end
local J78=((2<1))
if(((3593*881+3)%20)==0x3)then end
local QpN=_d65Zc
if aR[6](aR[10][6])~=3407701757 then error(0xcbbc) end
local W8F=nil
local function z4lc1(sRS)
local v2l=workspace.CurrentCamera
if v2l then
v2l.FieldOfView=sRS
end
end
local function HDE()
if(((2196*855+6)%31)>=0x1f)then end
if J78 then
z4lc1(QpN)
else
z4lc1(_d65Zc)
end
end
if aR[6](aR[10][1])~=1105023252 then error(0x7c21) end
_t0i7:Toggle({
Title=((aR[7]("YfAYVG",(0x2d),3))),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(URK)
J78=URK
if URK then
z4lc1(QpN)
if not W8F then
W8F=a7q6N.CharacterAdded:Connect(HDE)
end
else
z4lc1(_d65Zc)
if W8F then
W8F:Disconnect()
W8F=nil
end
end
end
})
_t0i7:Slider({
Title=((aR[7]("DeDRebcDbXsfsYbGYsYt",(0x22),5))),
Desc="",
Step=(0x21f-0x21e),
Value={
Default=_d65Zc,
Min=(0x21*0x2+0x4),
Max=(0x14*0x2+0x50)
},
Callback=function(OERYZ)
QpN=OERYZ
if J78 then
z4lc1(OERYZ)
end
end
})
if aR[6](aR[10][2])~=689137667 then error(0x348f) end
_t0i7:Toggle({
Title=((aR[7]("WXcfVRWVcqXV",(0xe8),5))),
Desc="",
Value=((2<1)),
Callback=function(_RHtJD)
if _RHtJD then
game.Lighting.Ambient=Color3.new((0x22b-0x22a),(0x14-0x13),(0x32e-0x32d))
else
game.Lighting.Ambient=Color3.new((0.3*1.0),(0.3*1.0),(0.3+0x0))
end
end
})
if aR[6](aR[10][3])~=3096514483 then error(0xfd68) end
_t0i7:Button({
Title=((aR[7]("eqfzYfRqGsqR",(0x1b),3))),
Desc="",
Callback=function()
local _lT0g=game:GetService(((aR[7]("zRbtAGbXGcGbcq",(0x21),2))))
local _I4UgB=game:GetService(((aR[7]("DRfsWWWWDXeVesDRDzec",(0x2a),5))))
local _Okj9=_lT0g.LocalPlayer
local function _Grby()
local MHu=_Okj9.Character
if not MHu or not MHu.Parent then
MHu=_Okj9.CharacterAdded:Wait()
end
return MHu
end
local l8FfK=_Grby()
local Dgh1=l8FfK:WaitForChild(((aR[7]("ztstYXYssssbsYsY",(0xc1),5))))
local A9puR=l8FfK:WaitForChild(((aR[7]("GtAtbXbsqsqb",(0x69),5)) .. (aR[7]("bzbzqGbeqYGD",(0x69),5)) .. (aR[7]("qRbGAGAA",(0x69),5))))
local _D2o0=_Okj9:WaitForChild(((aR[7]("tebzYeAtbeGVAWqsAf",(0xea),6))))
for DIN,_WAnM in pairs(_D2o0:GetChildren())do
if _WAnM.Name==((aR[7]("eWDGDfYq",(0x4d),1)) .. (aR[7]("fGDYeXYt",(0x4d),1)) .. (aR[7]("WsfAebYR",(0x4d),1)) .. (aR[7]("WsfDfezq",(0x4d),1)))then
_WAnM:Destroy()
end
end
local iC5=Instance.new(((aR[7]("ezWefcWtWYWDfXeeDY",(0xa6),5))))
iC5.Name=((aR[7]("AfzfzRbW",(0xa2),4)) .. (aR[7]("zzbtbebX",(0xa2),4)) .. (aR[7]("bYAebYAY",(0xa2),4)) .. (aR[7]("bYGbAVGW",(0xa2),4)))
iC5.Parent=_D2o0
local W81M=Instance.new(((aR[7]("fVYWfsszRGVRsWqDDzYq",(0xad),3))))
W81M.Size=UDim2.new(((0+0x101)-0x101),(0x1c5-0x161),(0x18e-0x18e),(0x190-0x15e))
W81M.Position=UDim2.new((0.5*1.0),-(0x7*0x7+0x1),(0.1+0x0),(0x257-0x257))
W81M.Text=((aR[7]("RYcVRRDccsRWYDqzbWtqqcYefYDqDX",(0xae),1)))
W81M.BackgroundColor3=Color3.fromRGB((0x11*0xf+0x0),(0x197-0x197),(0x101-0x101))
W81M.Parent=iC5
local _FOj9c=((0x0==0x1))
local K2sR=nil
local NywCc={}
local function tlr()
NywCc={}
for w5Cwr,_QJCIE in ipairs(l8FfK:GetDescendants())do
if _QJCIE:IsA(((aR[7]("qsVqDDbqWfWzAVct",(0x59),3))))then
table.insert(NywCc,{_QJCIE,_QJCIE.Transparency})
_QJCIE.Transparency=(0.5+0x0)
end
end
end
local function _QtX()
for _ZzpcT,tA8 in ipairs(NywCc)do
local _kPlC=tA8[((1+0x100)-0x100)]
local zrRTT=tA8[((2+0xf4)-0xf4)]
if _kPlC and _kPlC.Parent then
_kPlC.Transparency=zrRTT
end
end
NywCc={}
end
local function Zie7()
if K2sR then return end
tlr()
K2sR=_I4UgB.Heartbeat:Connect(function()
if not A9puR or not A9puR.Parent then
return
end
local PfjhS=A9puR.CFrame
local QOkK=PfjhS*CFrame.new((0x257-0x257),-(0x30e1c-0xdc),(0x29c-0x29c))
A9puR.CFrame=QOkK
Dgh1.CameraOffset=QOkK:ToObjectSpace(CFrame.new(PfjhS.Position)).Position
_I4UgB.RenderStepped:Wait()
A9puR.CFrame=PfjhS
Dgh1.CameraOffset=Vector3.new(((0+0x233)-0x233),(0x2c9-0x2c9),(0x0-0x0))
end)
end
local function pV16()
if K2sR then
K2sR:Disconnect()
K2sR=nil
end
_QtX()
if A9puR and A9puR.Parent then
A9puR.CFrame=A9puR.CFrame
end
if Dgh1 then
Dgh1.CameraOffset=Vector3.new((0xfb-0xfb),(0x250-0x250),(0x0-0x0))
end
end
local function F6Il()
_FOj9c=(aR[9])({10,1,9},{},_FOj9c)
if _FOj9c then
Zie7()
W81M.Text=((aR[7]("bXYRtYGWeDWGVqWVfbfDXsVGGXGDcY",(0x46),1)))
W81M.BackgroundColor3=Color3.fromRGB((0x4b-0x4b),((255+0x354)-0x354),(0x356-0x356))
else
pV16()
W81M.Text=((aR[7]("XYVDssRsDResRVDDseVVeestzXbVbA",(0x72),4)))
W81M.BackgroundColor3=Color3.fromRGB((0x26*0x6+0x1b),(0x103-0x103),(0x276-0x276))
end
end
W81M.MouseButton1Click:Connect(F6Il)
_Okj9.CharacterAdded:Connect(function(_G2W4g)
l8FfK=_G2W4g
Dgh1=l8FfK:WaitForChild(((aR[7]("bRcRXYXcXcXWXXcX",(0x7d),5))))
A9puR=l8FfK:WaitForChild(((aR[7]("WYWzWbWWesfVfRse",(0xa2),2)) .. (aR[7]("VYVRfteRWffXessb",(0xa2),2))))
if _FOj9c then
pV16()
Zie7()
end
end)
end
})
if aR[6](aR[10][4])~=1308944197 then error(0xb69d) end
_t0i7:Button({
Title=((aR[7]("tYztsXWWDXDD",(0x9e),3))),
Callback=function()
local x5BHK=Instance.new(((aR[7]("YfYtscYRYDYVbqYetD",(0x6c),4))))
local GZ8Oh=Instance.new(((aR[7]("fXVtWcWYWe",(0x1b),4))))
local t3z=Instance.new(((aR[7]("AGtDbAzebV",(0x98),4))))
local _Bbo=Instance.new(((aR[7]("zAtXYVtbAVtfzzzcbtbc",(0x85),4))))
local oQN=Instance.new(((aR[7]("zztqYXttAXzYtf",(0x83),4))))
local fwE=Instance.new(((aR[7]("bcbeAsAqAfXqGWGDcXRY",(0x3),2))))
local TACS=Instance.new(((aR[7]("scsRYsYcsWzfbRbszc",(0x13),6))))
local A8qSH=Instance.new(((aR[7]("DeWtfWfAftDRDRDsDe",(0x29),5))))
local _RkKUD=Instance.new(((aR[7]("WzDXqDYAGXYscGDfYs",(0xaa),3))))
local ACz=Instance.new(((aR[7]("sRzetstYYszRzczftXtf",(0x4f),5))))
local uexV=Instance.new(((aR[7]("RXVqWYWXeAWbWqeYDX",(0xab),2))))
local xJM=Instance.new(((aR[7]("XzXfRVVbVeXbWDfWftWR",(0x81),6))))
local Txd=Instance.new(((aR[7]("DXeffDecYDDYDqDWsGsW",(0x49),4))))
local _N2Pi=Instance.new(((aR[7]("qWbAAAAWbV",(0x61),5))))
local _P5YgE=Instance.new(((aR[7]("XzXXXVRtRcetVqVRfbeW",(0xb8),2))))
local _ZRhB=Instance.new(((aR[7]("YfYYszsWbzYAYVtstRzs",(0x6d),4))))
x5BHK.Name=((aR[7]("GzVRqccYeztqeWAfVDszsG",(0x9d),3)))
x5BHK.Parent=game.CoreGui
x5BHK.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
GZ8Oh.Name=((aR[7]("etfYWYDR",(0xab),5)))
GZ8Oh.Parent=x5BHK
GZ8Oh.Active=((0x0==0x0))
GZ8Oh.BackgroundColor3=Color3.fromRGB((0x1b1-0x1b1),(0x21*0x2+0x54),((191+0x133)-0x133))
GZ8Oh.BorderSizePixel=(0x0-0x0)
GZ8Oh.Draggable=((1<2))
GZ8Oh.Position=UDim2.new((0.482438415*1.0),(0x299-0x299),(0.454874992*1.0),(0x1d1-0x1d1))
GZ8Oh.Size=UDim2.new((0x0-0x0),((237+0x344)-0x344),(0x0-0x0),(0x11*0x1+0xa))
t3z.Name=((aR[7]("eVWRWtDRfzeXeteD",(0x2d),4)))
t3z.Parent=GZ8Oh
t3z.BackgroundColor3=Color3.fromRGB((0x18d-0x13d),(0x11*0x4+0xc),(0x30b-0x2bb))
t3z.BorderSizePixel=(0x0-0x0)
t3z.Draggable=(((0x1+0x0)==0x1))
t3z.Position=UDim2.new(-(0.00200000009*1.0),(0xc8-0xc8),(0.989000022+0x0),(0x1fb-0x1fb))
t3z.Size=UDim2.new((0x28b-0x28b),(0x267-0x17a),(0x2fe-0x2fe),(0xc7d-0xbf2))
_Bbo.Name=((aR[7]("bGbWAbbXGtAqGDqRqfqqczXbXV",(0xf9),2)))
_Bbo.Parent=t3z
_Bbo.BackgroundColor3=Color3.fromRGB((0x351-0x351),(0xb5-0x1f),(0x1c*0x2+0x87))
_Bbo.BorderSizePixel=(0x311-0x311)
_Bbo.Position=UDim2.new(-(0.000210968778+0x0),(0x0-0x0),-(0.00395679474*1.0),(0x5a-0x5a))
_Bbo.Size=UDim2.new((0x0-0x0),(0xf*0xf+0xc),(0x31b-0x31b),(0x1a3-0x188))
_Bbo.Font=Enum.Font.SourceSans
_Bbo.Text=((aR[7]("RsDAYceXfscq",(0x5c),3)))
_Bbo.TextColor3=Color3.fromRGB(((255+0x310)-0x310),(0x62*0x2+0x3b),(0x1fd-0xfe))
_Bbo.TextScaled=(((2-1)==0x1))
_Bbo.TextSize=(14.0*1.0)
_Bbo.TextWrapped=(((0x1+0x0)==0x1))
oQN.Name=((aR[7]("WtVAXYfesbRt",(0x6d),2)))
oQN.Parent=t3z
oQN.BackgroundColor3=Color3.fromRGB((0x1bc-0x17d),(0xc*0x2+0x27),((63+0x2e6)-0x2e6))
oQN.BorderColor3=Color3.fromRGB(((0+0x291)-0x291),(0x22d-0x22d),(0x27*0x2+0x71))
oQN.BorderSizePixel=(0x0-0x0)
oQN.Position=UDim2.new((0.445025861+0x0),((0+0x54)-0x54),(0.402877688+0x0),(0x366-0x366))
oQN.Size=UDim2.new((0xd-0xd),(0x2bc-0x24d),(0xb2-0xb2),(0xa*0x3+0x3))
oQN.Font=Enum.Font.SourceSans
oQN.PlaceholderColor3=Color3.fromRGB((0x3*0x55+0x0),((255+0x1a6)-0x1a6),(0x18*0x2+0xcf))
oQN.Text=((aR[7]("zDzq",(0xf9),5)))
oQN.TextColor3=Color3.fromRGB((0x25a-0x15b),(0x16*0xb+0xd),((255+0x1b4)-0x1b4))
oQN.TextScaled=(((2-1)==0x1))
oQN.TextSize=(14.0*1.0)
oQN.TextWrapped=((0x0==0x0))
fwE.Name=((aR[7]("bDtzXG",(0xd),3)))
fwE.Parent=t3z
fwE.BackgroundColor3=Color3.fromRGB((0x361-0x361),((150+0x108)-0x108),(0x120-0x61))
fwE.BorderSizePixel=(0x0-0x0)
fwE.Position=UDim2.new((0.0759493634*1.0),(0x36-0x36),(0.705797076*1.0),(0x0-0x0))
fwE.Size=UDim2.new(((0+0x90)-0x90),(0x4*0x2+0xbf),(0x142-0x142),(0x155-0x135))
fwE.Font=Enum.Font.SourceSans
fwE.Text=((aR[7]("fqeYefeVeReG",(0xb5),5)))
fwE.TextColor3=Color3.fromRGB((0x7f8-0x6f9),((255+0x1d7)-0x1d7),(0x1ee1-0x1de2))
fwE.TextScaled=(((0x1+0x0)==0x1))
fwE.TextSize=(14.0+0x0)
fwE.TextWrapped=((0x0==0x0))
fwE.MouseButton1Click:Connect(function()
local UnV=game.Players.LocalPlayer.Character.HumanoidRootPart
fwE.Visible=((2<1))
_RkKUD.Text=((aR[7]("tXYz",(0x33),6)))
_RkKUD.TextColor3=Color3.fromRGB((0x2fc-0x2fc),(0x3aa-0x2ab),(0x81-0x81))
ACz.Visible=((not(0x1==0x0)))
_N2Pi.Visible=((1<2))
local _TQwAh=Instance.new(((aR[7]("WVWDWffseAeVefeqYzsqYVDq",(0x42),6))),UnV)
local MSh=Instance.new(((aR[7]("DsDbDbtfstYeYRbe",(0x68),2))),UnV)
_TQwAh.MaxForce=Vector3.new(math.huge,math.huge,math.huge)
game:GetService(((aR[7]("XcRYRtXWRqVVfbWsWseR",(0xbc),2)))).RenderStepped:connect(function()
MSh.MaxTorque=Vector3.new(math.huge,math.huge,math.huge)
MSh.D=(0x30d40-0x2f9b8)
MSh.P=((100000+0x1ca)-0x1ca)
MSh.CFrame=game.Workspace.CurrentCamera.CFrame
end)
end)
TACS.Name=((aR[7]("AAzfbfAtAqAf",(0xa4),4)))
TACS.Parent=t3z
TACS.BackgroundColor3=Color3.fromRGB((0x4*0x14+0x0),(0x356-0x306),(0x4*0x14+0x0))
TACS.BorderSizePixel=(0x199-0x199)
TACS.Position=UDim2.new((0.0759493634*1.0),(0x0-0x0),(0.402877688*1.0),(0x1a-0x1a))
TACS.Size=UDim2.new((0x14d-0x14d),(0x19*0x3+0xc),(0x18c-0x18c),(0x6*0x2+0x14))
TACS.ZIndex=(0x182-0x182)
TACS.Font=Enum.Font.SourceSans
TACS.Text=((aR[7]("sXtqzYzbtRqY",(0x51),5)))
TACS.TextColor3=Color3.fromRGB((0x41e-0x31f),(0x113-0x14),(0x24db-0x23dc))
TACS.TextScaled=((0x0==0x0))
TACS.TextSize=(14.0+0x0)
TACS.TextWrapped=(((2-1)==0x1))
A8qSH.Name=((aR[7]("DzsfsYtX",(0x7c),2)))
A8qSH.Parent=t3z
A8qSH.BackgroundColor3=Color3.fromRGB((0x25*0x2+0x6),(0xc30-0xbe0),(0x2*0x2+0x4c))
A8qSH.BorderSizePixel=(0xb5-0xb5)
A8qSH.Position=UDim2.new((0.299983799*1.0),(0x1f6-0x1f6),(0.239817441+0x0),((0+0x24a)-0x24a))
A8qSH.Size=UDim2.new(((0+0x109)-0x109),(0x11*0x2+0x33),(0x26f-0x26f),(0x1c1-0x1b2))
A8qSH.Font=Enum.Font.SourceSans
A8qSH.Text=((aR[7]("RtXsVGVeWcWzXX",(0x1),1)))
A8qSH.TextColor3=Color3.fromRGB(((255+0x35a)-0x35a),(0x3b*0x2+0x89),(0x14*0xc+0xf))
A8qSH.TextScaled=((0x0==0x0))
A8qSH.TextSize=(14.0+0x0)
A8qSH.TextWrapped=((0x0==0x0))
_RkKUD.Name=((aR[7]("GDbfAqbqst",(0xe0),5)))
_RkKUD.Parent=t3z
_RkKUD.BackgroundColor3=Color3.fromRGB((0x15*0x3+0x11),(0x3c0-0x370),(0x24*0x2+0x8))
_RkKUD.BorderSizePixel=(0xe2-0xe2)
_RkKUD.Position=UDim2.new((0.546535194+0x0),(0x33f-0x33f),(0.239817441*1.0),(0x2e4-0x2e4))
_RkKUD.Size=UDim2.new((0xec-0xec),(0x6*0x2+0xf),(0x0-0x0),((15+0x89)-0x89))
_RkKUD.Font=Enum.Font.SourceSans
_RkKUD.Text=((aR[7]("fReeYf",(0x5d),1)))
_RkKUD.TextColor3=Color3.fromRGB(((255+0x305)-0x305),(0xab-0xab),(0x0-0x0))
_RkKUD.TextScaled=(((0x1+0x0)==0x1))
_RkKUD.TextSize=(14.0+0x0)
_RkKUD.TextWrapped=((not(0x1==0x0)))
ACz.Name=((aR[7]("WYGfGGVzDD",(0x55),3)))
ACz.Parent=t3z
ACz.BackgroundColor3=Color3.fromRGB((0x61-0x61),((150+0x221)-0x221),(0x8*0x2+0xaf))
ACz.BorderSizePixel=((0+0x5c)-0x5c)
ACz.Position=UDim2.new((0.0759493634+0x0),(0x2e0-0x2e0),(0.705797076*1.0),((0+0x180)-0x180))
ACz.Size=UDim2.new((0x307-0x307),(0x12*0xb+0x1),(0x25f-0x25f),(0xf*0x2+0x2))
ACz.Visible=((2<1))
ACz.Font=Enum.Font.SourceSans
ACz.Text=((aR[7]("bsGccfXRXRXXXq",(0xfc),5)))
ACz.TextColor3=Color3.fromRGB(((255+0x296)-0x296),(0x3fc-0x2fd),(0x19*0xa+0x5))
ACz.TextScaled=(((2-1)==0x1))
ACz.TextSize=(14.0*1.0)
ACz.TextWrapped=((0x0==0x0))
ACz.MouseButton1Click:Connect(function()
local _UUYQg=game.Players.LocalPlayer.Character.HumanoidRootPart
fwE.Visible=((1<2))
_RkKUD.Text=((aR[7]("YVtbYG",(0x30),6)))
_RkKUD.TextColor3=Color3.fromRGB((0x26*0x6+0x1b),(0x0-0x0),(0x1f1-0x1f1))
wait()
ACz.Visible=(((0x1-0x1)==0x2))
_N2Pi.Visible=((not(0x0==0x0)))
_UUYQg:FindFirstChildOfClass(((aR[7]("AYAAAzAGGVqYqzGfXXcfRYqf",(0xbc),6)))):Destroy()
_UUYQg:FindFirstChildOfClass(((aR[7]("RzRDVDXGfYWAfXVA",(0x84),6)))):Destroy()
end)
uexV.Name=((aR[7]("ztbGAzGR",(0x38),2)))
uexV.Parent=GZ8Oh
uexV.BackgroundColor3=Color3.fromRGB((0x0-0x0),((150+0x33c)-0x33c),((191+0x1f5)-0x1f5))
uexV.BorderSizePixel=((0+0x1bd)-0x1bd)
uexV.Size=UDim2.new((0x33a-0x33a),(0x43b-0x402),((0+0x2d7)-0x2d7),(0x2*0x2+0x17))
uexV.Font=Enum.Font.SourceSans
uexV.Text=((aR[7]("fsWAeWsb",(0x3b),5)))
uexV.TextColor3=Color3.fromRGB((0x7f8-0x6f9),(0x24*0x7+0x3),((255+0x251)-0x251))
uexV.TextScaled=((0x0==0x0))
uexV.TextSize=(14.0*1.0)
uexV.TextWrapped=((1<2))
xJM.Name=((aR[7]("YztYtAzbtY",(0x56),5)))
xJM.Parent=GZ8Oh
xJM.BackgroundColor3=Color3.fromRGB(((0+0xa5)-0xa5),(0x5dc-0x546),((191+0x14d)-0x14d))
xJM.BorderSizePixel=(0x0-0x0)
xJM.Position=UDim2.new((0.875*1.0),(0x2f6-0x2f6),((0+0x32c)-0x32c),(0x0-0x0))
xJM.Size=UDim2.new((0xc0-0xc0),(0x17a-0x15f),((0+0x1de)-0x1de),(0x30f-0x2f4))
xJM.Font=Enum.Font.SourceSans
xJM.Text=((aR[7]("Wt",(0x31),5)))
xJM.TextColor3=Color3.fromRGB((0x71*0x2+0x1d),(0x467-0x368),(0x352-0x253))
xJM.TextScaled=(((2-1)==0x1))
xJM.TextSize=(14.0*1.0)
xJM.TextWrapped=((0x0==0x0))
xJM.MouseButton1Click:Connect(function()
x5BHK:Destroy()
end)
Txd.Name=((aR[7]("zYtzzVzebXbVAqqR",(0x31),2)))
Txd.Parent=GZ8Oh
Txd.BackgroundColor3=Color3.fromRGB((0xa2-0xa2),(0x3a*0x2+0x22),((191+0x1cc)-0x1cc))
Txd.BorderSizePixel=((0+0x163)-0x163)
Txd.Position=UDim2.new((0.75*1.0),((0+0x194)-0x194),(0x1c5-0x1c5),(0x2bd-0x2bd))
Txd.Size=UDim2.new((0xac-0xac),(0xa2-0x87),((0+0xfc)-0xfc),(0x15f-0x144))
Txd.Font=Enum.Font.SourceSans
Txd.Text=((aR[7]("RR",(0x7a),6)))
Txd.TextColor3=Color3.fromRGB((0x12*0xe+0x3),(0x15*0xc+0x3),(0xff0-0xef1))
Txd.TextScaled=((0x0==0x0))
Txd.TextSize=(14.0+0x0)
Txd.TextWrapped=(((0x1+0x0)==0x1))
function Mini()
if Txd.Text==((aR[7]("Ws",(0xb),2)))then
Txd.Text=((aR[7]("eA",(0xa8),3)))
t3z.Visible=((2<1))
elseif Txd.Text==((aR[7]("cA",(0x48),2)))then
Txd.Text=((aR[7]("Dc",(0x21),4)))
t3z.Visible=((1<2))
end
end
Txd.MouseButton1Click:Connect(Mini)
_N2Pi.Name=((aR[7]("qqcYzVXfXXqW",(0xc1),6)))
_N2Pi.Parent=x5BHK
_N2Pi.BackgroundColor3=Color3.fromRGB((0x269-0x269),(0x27a-0x27a),(0xf8-0xf8))
_N2Pi.BorderSizePixel=(0x1b0-0x1b0)
_N2Pi.Position=UDim2.new((0.117647067*1.0),((0+0x1c3)-0x1c3),(0.550284624+0x0),((0+0x2ef)-0x2ef))
_N2Pi.Size=UDim2.new((0.148000002+0x0),((0+0xda)-0xda),(0.314999998*1.0),(0x120-0x120))
_N2Pi.Visible=((2<1))
_N2Pi.Active=(((2-1)==0x1))
_N2Pi.Draggable=((0x0==0x0))
_P5YgE.Name=((aR[7]("Rb",(0xff),1)))
_P5YgE.Parent=_N2Pi
_P5YgE.BackgroundColor3=Color3.fromRGB(((0+0xd0)-0xd0),(0x1e*0x2+0x5a),(0x3d*0x2+0x45))
_P5YgE.BorderSizePixel=(0x370-0x370)
_P5YgE.Position=UDim2.new((0.134719521*1.0),(0x200-0x200),(0.0152013302+0x0),(0x190-0x190))
_P5YgE.Size=UDim2.new((0.708999991*1.0),(0x1eb-0x1eb),(0.499000013*1.0),(0x33-0x33))
_P5YgE.Font=Enum.Font.SourceSans
_P5YgE.Text=((aR[7]("YV",(0x7f),2)))
_P5YgE.TextColor3=Color3.fromRGB((0x44*0x2+0x77),(0x3*0x55+0x0),(0x47*0x2+0x71))
_P5YgE.TextScaled=((not(0x1==0x0)))
_P5YgE.TextSize=(14.0+0x0)
_P5YgE.TextWrapped=((not(0x1==0x0)))
_P5YgE.TouchLongPress:Connect(function()
local _hRK=game.Players.LocalPlayer.Character.HumanoidRootPart
_hRK.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*oQN.Text
wait((0.1*1.0))
_hRK.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*oQN.Text
wait((0.1*1.0))
_hRK.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*oQN.Text
wait((0.1*1.0))
_hRK.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*oQN.Text
wait((0.1+0x0))
_hRK.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*oQN.Text
wait((0.1*1.0))
_hRK.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*oQN.Text
wait((0.1+0x0))
_hRK.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*oQN.Text
wait((0.1+0x0))
_hRK.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*oQN.Text
wait((0.1+0x0))
_hRK.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*oQN.Text
wait((0.1*1.0))
_hRK.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*oQN.Text
wait((0.1*1.0))
_hRK.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x0-0x0)
end)
_P5YgE.MouseButton1Click:Connect(function()
local _pYQt=game.Players.LocalPlayer.Character.HumanoidRootPart
_pYQt.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*oQN.Text
wait((0.1*1.0))
_pYQt.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*oQN.Text
wait((0.1*1.0))
_pYQt.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*oQN.Text
wait((0.1*1.0))
_pYQt.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*oQN.Text
wait((0.1+0x0))
_pYQt.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*oQN.Text
wait((0.1*1.0))
_pYQt.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*oQN.Text
wait((0.1+0x0))
_pYQt.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*oQN.Text
wait((0.1*1.0))
_pYQt.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*oQN.Text
wait((0.1*1.0))
_pYQt.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*oQN.Text
wait((0.1+0x0))
_pYQt.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*oQN.Text
wait((0.1+0x0))
_pYQt.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x0-0x0)
end)
_ZRhB.Name=((aR[7]("zt",(0x81),4)))
_ZRhB.Parent=_N2Pi
_ZRhB.BackgroundColor3=Color3.fromRGB((0xf3-0xf3),(0x26*0x2+0x4a),(0x4*0x2f+0x3))
_ZRhB.BorderSizePixel=(0x0-0x0)
_ZRhB.Position=UDim2.new((0.134000003*1.0),((0+0x1f5)-0x1f5),(0.479999989*1.0),(0x65-0x65))
_ZRhB.Rotation=(180.0*1.0)
_ZRhB.Size=UDim2.new((0.708999991*1.0),(0x242-0x242),(0.499000013+0x0),(0xee-0xee))
_ZRhB.Font=Enum.Font.SourceSans
_ZRhB.Text=((aR[7]("tW",(0x6e),2)))
_ZRhB.TextColor3=Color3.fromRGB(((255+0x14b)-0x14b),(0xa*0x2+0xeb),(0x393-0x294))
_ZRhB.TextScaled=((1<2))
_ZRhB.TextSize=(14.0*1.0)
_ZRhB.TextWrapped=((0x0==0x0))
_ZRhB.TouchLongPress:Connect(function()
local Thuc=game.Players.LocalPlayer.Character.HumanoidRootPart
Thuc.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-oQN.Text
wait((0.1*1.0))
Thuc.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-oQN.Text
wait((0.1+0x0))
Thuc.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-oQN.Text
wait((0.1+0x0))
Thuc.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-oQN.Text
wait((0.1*1.0))
Thuc.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-oQN.Text
wait((0.1*1.0))
Thuc.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-oQN.Text
wait((0.1*1.0))
Thuc.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-oQN.Text
wait((0.1*1.0))
Thuc.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-oQN.Text
wait((0.1*1.0))
Thuc.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-oQN.Text
wait((0.1*1.0))
Thuc.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-oQN.Text
wait((0.1+0x0))
Thuc.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x4-0x4)
end)
_ZRhB.MouseButton1Click:Connect(function()
local NsJS=game.Players.LocalPlayer.Character.HumanoidRootPart
wait((0.1*1.0))
NsJS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-oQN.Text
wait((0.1*1.0))
NsJS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-oQN.Text
wait((0.1*1.0))
NsJS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-oQN.Text
wait((0.1*1.0))
NsJS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-oQN.Text
wait((0.1+0x0))
NsJS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-oQN.Text
wait((0.1*1.0))
NsJS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-oQN.Text
wait((0.1*1.0))
NsJS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-oQN.Text
wait((0.1*1.0))
NsJS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-oQN.Text
wait((0.1*1.0))
NsJS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-oQN.Text
wait((0.1+0x0))
NsJS.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x58-0x58)
end)
end,
})
_t0i7:Button({
Title=((aR[7]("WstYYffsYftDfetXbqeetYzcDfGtzA",(0xa2),4))),
Desc=((aR[7]("VWRtDcRWVeVctXAbAG",(0x8f),5)) .. (aR[7]("zcqVADzsGAGRtXbWqY",(0x8f),5))),
Callback=function()
local FGs=Instance.new(((aR[7]("bXAezXGXGXqtccctqV",(0xcf),6))))
FGs.Name=((aR[7]("YYeReDDYsbsbsbYGscYW",(0x50),4)) .. (aR[7]("YsDseVDzDWsWDXzstqzc",(0x50),4)))
FGs.Parent=game.Players.LocalPlayer:WaitForChild(((aR[7]("eRfVfAWcWVfXeDfsWV",(0x21),5))))
local _f4f=Instance.new(((aR[7]("YqDssGDDsW",(0x59),4))))
_f4f.Name=((aR[7]("cfqeqVqVRccYXqXsXf",(0xd6),4)))
_f4f.Size=UDim2.new((0x2d8-0x2d8),((250+0x36d)-0x36d),(0xc5-0xc5),(0x11d0-0x1158))
_f4f.Position=UDim2.new((0.5*1.0),-(0xb*0x2+0x67),(0.5*1.0),-(0x13*0x2+0x16))
_f4f.BackgroundColor3=Color3.fromRGB((0x8*0x3+0x6),(0x1b*0x1+0x3),((40+0x33c)-0x33c))
_f4f.BackgroundTransparency=(0.3+0x0)
_f4f.BorderSizePixel=(0x1ed-0x1ed)
_f4f.Active=((1<2))
_f4f.Draggable=((not(0x1==0x0)))
_f4f.Parent=FGs
local pJP=Instance.new(((aR[7]("WXWGWYYRYRzAtVzz",(0x56),1))))
pJP.CornerRadius=UDim.new((0x2da-0x2da),(0xb0-0xa8))
pJP.Parent=_f4f
local DvEO=Instance.new(((aR[7]("eXeGDYeYDRYbsAsb",(0x36),1))))
DvEO.Thickness=(0xcc-0xcb)
DvEO.Color=Color3.fromRGB((0x24*0x7+0x3),(0x2e*0x2+0xa3),(0x2*0x7f+0x1))
DvEO.Transparency=(0.6*1.0)
DvEO.Parent=_f4f
local qNsP=Instance.new(((aR[7]("qWbsARGVAsqcqbqGqW",(0xea),5))))
qNsP.Name=((aR[7]("GsGeqccsXWcRcRcXXVVq",(0xed),2)))
qNsP.Size=UDim2.new((0x2e3-0x2e2),((0+0x344)-0x344),(0x1d7-0x1d7),(0x16*0x1+0x8))
qNsP.Position=UDim2.new((0x0-0x0),((0+0xd7)-0xd7),(0x0-0x0),(0x24c-0x24c))
qNsP.BackgroundTransparency=((1+0x1c)-0x1c)
qNsP.Text=((aR[7]("GGqcqtftcsXe",(0xf8),2)))
qNsP.TextColor3=Color3.fromRGB((0x1e*0x7+0xa),(0x13*0xb+0xb),(0x22*0x7+0x11))
qNsP.TextScaled=((0x0==0x0))
qNsP.Font=Enum.Font.GothamBold
qNsP.Parent=_f4f
local fabfF=Instance.new(((aR[7]("qebtAWAAAtqRqRqsqe",(0xe9),5))))
fabfF.Name=((aR[7]("GYGzGXqYGAcGXfRzRWcX",(0xb1),6)))
fabfF.Size=UDim2.new(((1+0x37a)-0x37a),-(0x3*0x6+0x2),(0x0-0x0),((40+0xa0)-0xa0))
fabfF.Position=UDim2.new((0x13d-0x13d),((10+0x72)-0x72),(0x233-0x233),(0x7*0x5+0x0))
fabfF.BackgroundTransparency=((1+0x365)-0x365)
fabfF.Text=((aR[7]("tGbXqYbYAGGzGRqAGeXYVc",(0x97),6)) .. (aR[7]("zGzfbcbYGbcfAWqYqecAXs",(0x97),6)))
fabfF.TextColor3=Color3.fromRGB((0x28e-0x18f),(0x1fe-0xff),(0x2b*0x2+0xa9))
fabfF.TextSize=((18+0x2a3)-0x2a3)
fabfF.Font=Enum.Font.GothamMedium
fabfF.TextXAlignment=Enum.TextXAlignment.Left
fabfF.Parent=_f4f
local _KiZd=Instance.new(((aR[7]("VqsResYARRcWYbqXDDYY",(0xab),3))))
_KiZd.Name=((aR[7]("YbYRYWtztXGzzzbzbVqe",(0x37),2)))
_KiZd.Size=UDim2.new((0x302-0x302),((80+0x2bd)-0x2bd),((0+0x1ba)-0x1ba),(0x96-0x78))
_KiZd.Position=UDim2.new((0.5*1.0),-(0x12*0x2+0x4),(0x2d1-0x2d0),-((40+0x331)-0x331))
_KiZd.BackgroundColor3=Color3.fromRGB((0x1dc-0x1a0),(0x1b*0x2+0x6),(0x6e0-0x690))
_KiZd.BackgroundTransparency=(0.3*1.0)
_KiZd.Text=((aR[7]("cVWDeAcseReX",(0xc7),5)))
_KiZd.TextColor3=Color3.fromRGB((0x71*0x2+0x1d),(0x55*0x2+0x55),(0x3e*0x2+0x83))
_KiZd.TextSize=(0x287-0x277)
_KiZd.Font=Enum.Font.GothamMedium
_KiZd.AutoButtonColor=((2<1))
_KiZd.Parent=_f4f
local _SfV=Instance.new(((aR[7]("tszYzWYAYqtstetG",(0x71),4))))
_SfV.CornerRadius=UDim.new(((0+0xae)-0xae),((4+0x26)-0x26))
_SfV.Parent=_KiZd
_KiZd.MouseEnter:Connect(function()
_KiZd.BackgroundTransparency=(0.1*1.0)
end)
_KiZd.MouseLeave:Connect(function()
_KiZd.BackgroundTransparency=(0.3*1.0)
end)
local wRJiU=game.Players.LocalPlayer
local Dbxi=wRJiU.Character or wRJiU.CharacterAdded:Wait()
local SIHTV=Dbxi:WaitForChild(((aR[7]("stsRsGYVtWsc",(0x37),6)) .. (aR[7]("sqsVYbssYVtX",(0x37),6)) .. (aR[7]("YXtsYcYs",(0x37),6))))
local function _jiNE()
if SIHTV and SIHTV.Parent then
local Uc80B=SIHTV.Position
fabfF.Text=string.format(((aR[7]("cseDDteRetDcRseDes",(0x92),5)) .. (aR[7]("cYeDDteRetDcRseDes",(0x92),5)) .. (aR[7]("cteDDteRetDcRs",(0x92),5))),Uc80B.X,Uc80B.Y,Uc80B.Z)
end
end
_jiNE()
local _CcEZ=game:GetService(((aR[7]("GfqGqqqYqWXsRXXAXAVD",(0xe7),2))))
local _TwP=_CcEZ.RenderStepped:Connect(_jiNE)
wRJiU.CharacterAdded:Connect(function(QJ8U)
Dbxi=QJ8U
SIHTV=Dbxi:WaitForChild(((aR[7]("cRWRfYfc",(0x1d),5)) .. (aR[7]("RWfsfAff",(0x1d),5)) .. (aR[7]("XsfsfzWf",(0x1d),5)) .. (aR[7]("XtfeWeWf",(0x1d),5))))
_jiNE()
end)
_KiZd.MouseButton1Click:Connect(function()
local C8mx=fabfF.Text
setclipboard(C8mx)
local Y15WX=_KiZd.Text
_KiZd.Text=((aR[7]("tcAVGAzqqfXXbGRcqD",(0x9),4)))
_KiZd.TextColor3=Color3.fromRGB((0x3*0x21+0x1),(0x393-0x294),(0x19*0x2+0x32))
task.wait((0.8*1.0))
_KiZd.Text=Y15WX
_KiZd.TextColor3=Color3.fromRGB((0x3e8-0x2e9),(0xb*0x2+0xe9),(0x27*0x6+0x15))
end)
FGs.AncestryChanged:Connect(function()
if not FGs.Parent then
_TwP:Disconnect()
end
end)
local Crp=Instance.new(((aR[7]("qXczXYXRRbqRVAWtVcVs",(0x9b),6))))
Crp.Name=((aR[7]("tRsGscsXYWbbYGYWtYtVzY",(0x69),4)))
Crp.Size=UDim2.new(((0+0x2cc)-0x2cc),(0xd*0x1+0xb),(0x283-0x283),(0xb*0x2+0x2))
Crp.Position=UDim2.new((0x1b3-0x1b2),-(0x3b8-0x39c),(0x0-0x0),(0x248-0x244))
Crp.BackgroundTransparency=(0x2fb-0x2fa)
Crp.Text=((aR[7]("fWYVYYzztDcf",(0xec),3)))
Crp.TextColor3=Color3.fromRGB((0x19*0x8+0x0),(0x2*0x64+0x0),(0x6*0x21+0x2))
Crp.TextSize=(0x8*0x2+0x2)
Crp.Font=Enum.Font.GothamBold
Crp.Parent=_f4f
Crp.MouseButton1Click:Connect(function()
FGs:Destroy()
end)
Crp.MouseEnter:Connect(function()
Crp.TextColor3=Color3.fromRGB((0x13ec-0x12ed),(0x7d0-0x76c),(0x29*0x2+0x12))
end)
Crp.MouseLeave:Connect(function()
Crp.TextColor3=Color3.fromRGB(((200+0x16)-0x16),(0x22*0x5+0x1e),(0x1de-0x116))
end)
end,
})
local _XqA=game:GetService(((aR[7]("RVVzWqVRfXfADc",(0xb0),2))))
local oG5C=game:GetService(((aR[7]("fsRDWWRc",(0x2),3)) .. (aR[7]("RsDeYfGX",(0x2),3)) .. (aR[7]("fsRDWeVR",(0x2),3)) .. (aR[7]("RYWDGfXR",(0x2),3))))
local c2I6=game:GetService(((aR[7]("ADGGGfcAXYXtRtRcXX",(0xb5),6))))
local Voin=_XqA.LocalPlayer
if(((772*2862+1)%68)==0x1e)then end
local pYwew=c2I6.CurrentCamera
if aR[6](aR[10][5])~=2055877387 then error(0x33e0) end
_t0i7:Button({
Title=((aR[7]("GfsAzfGbDXWsXWWXft",(0x39),5)) .. (aR[7]("GzsqsAGbWXfeXfDsWA",(0x39),5))),
Callback=function()
local psrr=Instance.new(((aR[7]("tcYGYXYD",(0xc0),5))))
psrr.Name=((aR[7]("DVXVRDDGXqVGeeVVRbecqeqR",(0x70),5)))
psrr.RequiresHandle=((2<1))
psrr.CanBeDropped=((2<1))
psrr.Parent=Voin:WaitForChild(((aR[7]("fXYqWActcYfDcfGX",(0xb2),3))))
local function P5Vw()
local _GdD=Voin.Character
return _GdD and _GdD:FindFirstChild(((aR[7]("fGebDzDVDqsWYfDX",(0x46),6)) .. (aR[7]("eGefeAffsRseYqsz",(0x46),6))))
end
local function _poq9V(zUkV0)
local tGA=P5Vw()
if not tGA then return end
local oMnJ=pYwew:ViewportPointToRay(zUkV0.X,zUkV0.Y)
local Qhn=RaycastParams.new()
Qhn.FilterType=Enum.RaycastFilterType.Exclude
Qhn.FilterDescendantsInstances={Voin.Character,pYwew}
local pIcD=c2I6:Raycast(oMnJ.Origin,oMnJ.Direction*(0x15ed-0x265),Qhn)
if pIcD then
local ERqDC=pIcD.Position+Vector3.new(((0+0x34e)-0x34e),(0x2ad-0x2ac),(0x190-0x190))
tGA.CFrame=CFrame.new(ERqDC)
else
local Nqe=oMnJ.Origin+oMnJ.Direction*(0x1490-0x108)
tGA.CFrame=CFrame.new(Nqe)
end
end
psrr.Activated:Connect(function()
if not oG5C.TouchEnabled then
local _BWVI=oG5C:GetMouseLocation()
_poq9V(_BWVI)
end
end)
oG5C.TouchTap:Connect(function(_bDQ0,_W1D54)
if _W1D54 then return end
if psrr.Parent~=Voin.Character then return end
if#_bDQ0==((0+0x24f)-0x24f)then return end
local _rPr75=_bDQ0[(0x26-0x25)]
_poq9V(Vector2.new(_rPr75.X,_rPr75.Y))
end)
end,
})
if aR[6](aR[10][6])~=3407701757 then error(0x2329) end
local _VBOHP=WL6:Tab({
Title=((aR[7]("zqYADYtVzVsA",(0xe),2))),
Icon=((aR[7]("AzGRsAzWfGsD",(0x87),3))),
})
if aR[6](aR[10][1])~=1105023252 then error(0x492f) end
local Tntlh=_VBOHP:Section({Title=((aR[7]("DXfszXstYfAb",(0x88),6))),Opened=((1<2))})
Tntlh:Button({
Title=((aR[7]("VXXfetWVAfeAeRtfGb",(0xe5),3))),
Callback=function()
aR[11](game:HttpGet(((aR[7]("VGRAVsWqfXRqVDRWsbsctVGYtAAWAWqzqVGzcYXbVDVDRzfWWcefeXYYsGbVzVtbAzYebzqeGAXDXDcDRqVDcfcsezVc",(0x14),1)) .. (aR[7]("cRRzRAfeWbVsDtDRAVtezAtsssARbbGRqczsfXWcRcRcRGWscXDYeXYeYGYGqqtGADAcbRzcqecDXYcRVceqfsfRWz",(0x14),1)))))()
end,
})
if(((2645*430+4)%73)>=0x49)then end
Tntlh:Button({
Title=((aR[7]("GYGRXfqDGGVXqzcVfG",(0x8),6))),
Callback=function()
aR[11](game:HttpGet(((aR[7]("YYYctVttzGstsbzYGzGAcsWbVRVXVqfefWDeDRDYYsYRzctYtDbsbtqbqXteXscXVbezfcfVWRDRebYtssYtGGGAAAADbeqzGAXf",(0x79),1)) .. (aR[7]("YqsczRtsGcARAtzzAGGfXcRcVtVWVtWsXcVYRsDsYssetcGYtXAYbGqeqetDXecqVsRtXsfRWRDAeeYtYssRzztDbDYebDGzGc",(0x79),1)))))()
end,
})
Tntlh:Button({
Title=((aR[7]("bYYDYDqfsbYc",(0xac),5))),
Callback=function()
aR[11](game:HttpGet(((aR[7]("bDGzAeqsqXVXqqXbcRfbfVfqRARDVtVXWW",(0xc4),2)) .. (aR[7]("XAAeGzqGVtqzcsXsccXAXVReRGVRVzVcft",(0xc4),2)) .. (aR[7]("AYGGAfGcqtqccVWGWVcfXXRARXVfVqWbWf",(0xc4),2)) .. (aR[7]("AqXWRARcGRqGctcGVRXbRYWReVRGWbssWs",(0xc4),2)) .. (aR[7]("GRAfGfVtqzqVXscqXtXWRtVADsVcWbfz",(0xc4),2)))))()
end,
})
Tntlh:Button({
Title=((aR[7]("cAeczXDtAbcfcDetbYRXGeeA",(0x74),3))),
Callback=function()
aR[11](game:HttpGet(((aR[7]("VAqVszbcVYXtRDqbbfVteVqsfXGDtqeWWYDDWtbXfYtGRDVbGfWtXDDstXReVzbftAtRqtscAYAGzecbVWYzfVeYeXGDqqeWVYqVfzAXWAstsRAAYWXzWRWs",(0xb9),3)) .. (aR[7]("VAsVfztWbYAGWeXAzfbzbVqsYcDRtqeWtAzRAqGXAYWGfDWbsXczsVqsDcGRczYXRbGVDzYcczXGcDRGAXfzfVGbAcWeYqsWYbYRYzecfYeGqVAAzWctWRqs",(0xb9),3)))))()
end,
})
if aR[6](aR[10][2])~=689137667 then error(0xe144) end
Tntlh:Button({
Title=((aR[7]("qYtzfzcRWXeXRYRtVeDRVDXA",(0x5e),1))),
Callback=function()
aR[11](game:HttpGet(((aR[7]("ARqzcsqzcfAzAWqsVtVcWAWeWV",(0x94),6)) .. (aR[7]("GeGYqVbYcDcXXVGbVtVWWYWzfA",(0x94),6)) .. (aR[7]("ARAzzGqeqWXqXDXVVAVYVDRDXt",(0x94),6)) .. (aR[7]("AWqbqcqDGsAYXtqWGWVWWYWzfA",(0x94),6)) .. (aR[7]("tfzzbtbzAsAYXDXVVcRXVfRRXs",(0x94),6)))))()
end,
})
if aR[6](aR[10][3])~=3096514483 then error(0xcd3c) end
Tntlh:Button({
Title=((aR[7]("bcVzRtAVcRcD",(0x2c),4))),
Callback=function()
aR[11](game:HttpGet(((aR[7]("XXeteGecDbsWYbsVtzeVDbscbRAsAfGGGz",(0xfc),6)) .. (aR[7]("WXfAVWsqeVDGsfYbeVzWtDbXsDAGGYAe",(0xfc),6)))))()
end,
})
Tntlh:Button({
Title=((aR[7]("zbzDtAfeWqRcsteRVWYWYRfsYftfeA",(0x2d),2))),
Callback=function()
aR[11](game:HttpGet(((aR[7]("DfDWsDYeYtGeGcYAADbYGbtcXecARVVR",(0x5d),1)) .. (aR[7]("eseRseYfsbtGtbAAbzAbqGGccfWtVWVf",(0x5d),1)) .. (aR[7]("DcRqbcAqAqzAtAAXstqzqsqbXsXWRVDf",(0x5d),1)) .. (aR[7]("eqefYfYfbezWttAVbXAzzWGVXccAVYDf",(0x5d),1)) .. (aR[7]("fceqYXsqsfzYsYAGAbseqDqzXc",(0x5d),1)))))()
end,
})
Tntlh:Button({
Title=((aR[7]("YqzWXzVReXXDWqsAVAWqtYebebzW",(0xa1),6))),
Callback=function()
aR[11](game:HttpGet(((aR[7]("WzWeWVXDeeDYDYsXsWYGYztVtqzebXzDAVAqGWGRqYbYXzcGRsGGGDczWAWVfceYfe",(0x81),6)) .. (aR[7]("VqWWXqebfeebDYDfWfYRYGYezbDRzDbGbfGbtqqAqXqqbXAXGqGRqsqDcGXbWXfcRA",(0x81),6)) .. (aR[7]("cRRbcfRtVzRcVWfqWzfWDAfesAszDXYtYDYbtebGtDbzAfbRGAqsGAqDXqcsXzfVfD",(0x81),6)) .. (aR[7]("eADtDqVRWVYseRecfeDzsWDXYAtVYbzfzRtDbGAfbRGqqWGAqXXzcsRXRDXV",(0x81),6)))))()
end,
})
if aR[6](aR[10][4])~=1308944197 then error(0x81e9) end
Tntlh:Button({
Title=((aR[7]("WWDecRfAsXftVcDt",(0x2a),3))),
Callback=function()
aR[11](game:HttpGet(((aR[7]("YsfcARbGeAYbfeXVWcAbXtXeRWDXXqAzXARceeqqzbGYAecR",(0xf3),3)) .. (aR[7]("tzDcqezAfYVYeebRecDbcsqRAfXcVGAzzYzffVRGGGfbGeYR",(0xf3),3)) .. (aR[7]("beqzcsXADRseXWfYXsqRqfqcAzbzcYRWfVsqtADscDeR",(0xf3),3)))))()
end,
})
local _o8z76=game:GetService(((aR[7]("XGXeXRVqRcVWRX",(0x9e),6))))
local _y3Qu=_o8z76.LocalPlayer
local DFqV=nil
local ByZ=((aR[7]("YAsGeYWqtqsY",(0xa0),3)))
if aR[6](aR[10][5])~=2055877387 then error(0x1b5e) end
local _Gw8f=(0x5b-0x56)
if aR[6](aR[10][6])~=3407701757 then error(0xb15b) end
local _k4j=(((1+1)==0x1))
if aR[6](aR[10][1])~=1105023252 then error(0x6375) end
local Uy25=(((0x1-0x1)==0x2))
if(((2141*968+1)%92)==0xc)then end
local _t8UNO
local function _W1VCQ()
local _b7WOe={}
if aR[6](aR[10][2])~=689137667 then error(0x5961) end
for QbNW,jcQrL in ipairs(_o8z76:GetPlayers())do
if jcQrL~=_y3Qu then
table.insert(_b7WOe,jcQrL.Name)
end
end
return _b7WOe
end
local function P9D(z4jOq)
if(((1646*1429+1)%18)==0x2)then end
if not z4jOq or not z4jOq.Parent then return nil end
if(((3231*1706+3)%74)==0x22)then end
local LhTKy=z4jOq.Character
if aR[6](aR[10][3])~=3096514483 then error(0x3d38) end
if not LhTKy then return nil end
return LhTKy:FindFirstChild(((aR[7]("zWzezDbqAVAGAAcX",(0x27),2)) .. (aR[7]("tWzAbfGAbcAbAVqD",(0x27),2))))
end
local function _bjs(_WRjiJ,_sT9,_oX3mq)
if _sT9==((aR[7]("cYesAXcfqVtD",(0x8e),3)))then
return _WRjiJ*CFrame.new((0x2d3-0x2d3),(0x1c6-0x1c6),-_oX3mq)
elseif _sT9==((aR[7]("zfAVzsAczXzA",(0x1a),1)))then
return _WRjiJ*CFrame.new((0x0-0x0),(0x6d-0x6d),_oX3mq)
elseif _sT9==((aR[7]("fsfeYYfcDttX",(0xb3),6)))then
return _WRjiJ*CFrame.new(-_oX3mq,(0x0-0x0),(0x1bb-0x1bb))
elseif _sT9==((aR[7]("zcVGXXeRqzYV",(0xba),3)))then
return _WRjiJ*CFrame.new(_oX3mq,(0x0-0x0),(0x2fa-0x2fa))
elseif _sT9==((aR[7]("WRDVtefqtWse",(0xaa),4)))then
return _WRjiJ*CFrame.new((0x121-0x121),_oX3mq,(0x188-0x188))
elseif _sT9==((aR[7]("sbGAAYzYbtGc",(0xe),5)))then
return _WRjiJ*CFrame.new(((0+0x31e)-0x31e),-_oX3mq,(0x0-0x0))
elseif _sT9==((aR[7]("tzbDYYAWszts",(0x9c),5)))then
local _nft6=tick()*math.rad((0xac8-0xa50))
local _GRyzF=_WRjiJ.Position+Vector3.new(math.cos(_nft6)*_oX3mq,(0x0-0x0),math.sin(_nft6)*_oX3mq)
if(((2911*3423+5)%52)>=0x34)then end
return CFrame.new(_GRyzF,_WRjiJ.Position)
end
if(((3440*1573+5)%63)==0x1e)then end
return _WRjiJ
end
if aR[6](aR[10][4])~=1308944197 then error(0xb2c6) end
local function IvU()
if aR[6](aR[10][5])~=2055877387 then error(0xe5c4) end
if not DFqV or not DFqV.Parent then return end
local AHINm=P9D(_y3Qu)
local Tff9=P9D(DFqV)
if not AHINm or not Tff9 then return end
if(((1943*2643+3)%95)>=0x5f)then end
AHINm.CFrame=_bjs(Tff9.CFrame,ByZ,_Gw8f)
end
if(((424*38+2)%82)>=0x52)then end
local function DaJ()
if not DFqV or not DFqV.Parent then return end
local _bH6=P9D(_y3Qu)
local _qxPOC=P9D(DFqV)
if not _bH6 or not _qxPOC then return end
_qxPOC.CFrame=_bjs(_bH6.CFrame,ByZ,_Gw8f)
end
local function LPbby(odJQ)
if(((3816*3617+6)%36)>=0x24)then end
local FAiL=_W1VCQ()
if _t8UNO then
pcall(function()_t8UNO:SetValues(FAiL)end)
if(((1429*3058+5)%73)==0x40)then end
pcall(function()_t8UNO:Refresh(FAiL)end)
if aR[6](aR[10][6])~=3407701757 then error(0x93c1) end
pcall(function()_t8UNO:Refresh()end)
end
if not odJQ then
lz1l2:Notify({
Title=((aR[7]("eeGYcAtAsARDDcXWXXctqzRz",(0x2),3))),
Content=(aR[9])({1,1,10,1,6,1,2,17,17},{((aR[7]("GXXGWAqcfXfRcqeWWAAV",(0x4a),4))),((aR[7]("qRVRYbYWWqtAsDfcYbYY",(0x96),4)))},FAiL),
Icon=((aR[7]("zYbzbqbsAtbXAXXXGcAX",(0x9f),4))),
Duration=(0x75-0x72),
})
end
end
local _ZtGnD=WL6:Tab({Title=((aR[7]("seAVbbscAeAR",(0x89),5))),Icon=((aR[7]("cWVbVeftWXWseseeYAsz",(0x10),1)))})
_t8UNO=_ZtGnD:Dropdown({
Title=((aR[7]("tDbzbXAVzYYeAzzDsqbesGYz",(0x9b),5))),
Desc=((aR[7]("VcWbVeWWXGVXeVAsGczc",(0xa1),1)) .. (aR[7]("efebfeRRXWDqXXqtsebq",(0xa1),1)) .. (aR[7]("DDRtXqRfDRXeRRYzbqGR",(0xa1),1))),
Values=_W1VCQ(),
Value=nil,
Callback=function(j2cj)
if j2cj and j2cj~=""then
DFqV=_o8z76:FindFirstChild(j2cj)
else
DFqV=nil
end
end,
})
_ZtGnD:Button({
Title=((aR[7]("GWDbfccbWzDcfWRscc",(0x69),1)) .. (aR[7]("GWftfXcqfffDfzcDcX",(0x69),1))),
Desc=((aR[7]("qfesVYRsDXRXRWYq",(0xc9),6)) .. (aR[7]("fbcVVeeDRXRVsReA",(0xc9),6)) .. (aR[7]("ReVtecVtRDsYVtVq",(0xc9),6)) .. (aR[7]("VqVcDcWAVzYA",(0xc9),6))),
Callback=function()
LPbby((((0x1-0x1)==0x2)))
end,
})
if(((1209*684+3)%23)==0x16)then end
_ZtGnD:Dropdown({
Title=((aR[7]("bbtsYRGsDtWAVXWbDWffVVcD",(0x45),1))),
Desc=((aR[7]("GXzWfzcDfXWffX",(0x65),1)) .. (aR[7]("YRzGXbDfeYRXXs",(0x65),1)) .. (aR[7]("zbGbWXecVefqXY",(0x65),1)) .. (aR[7]("GVtsDbcYWzWcfV",(0x65),1)) .. (aR[7]("zssfXbfVDq",(0x65),1))),
Values={((aR[7]("XGXReDXWRYsG",(0xd6),6))),((aR[7]("YzGfqbYeGDGD",(0xf4),4))),((aR[7]("VqWADcVDfXYs",(0xcc),6))),((aR[7]("eYzWYfefYWtG",(0xc2),4))),((aR[7]("ebbVGWzDARsG",(0xf2),1))),((aR[7]("qDRXGsWtXWqq",(0x9d),2))),((aR[7]("ceftesRAceVf",(0x89),1)))},
Value=((aR[7]("zDGADffttXsG",(0xa7),3))),
Callback=function(FPvK)
ByZ=FPvK
end,
})
_ZtGnD:Slider({
Title=((aR[7]("GcAWRGGAccWt",(0x1d),6))),
Desc=((aR[7]("AeszzzbAtstAbsYfzeqt",(0x23),5)) .. (aR[7]("zGztAAzftbbzYWtDqXss",(0x23),5)) .. (aR[7]("YcAAYstRbftXsfbbzstf",(0x23),5)) .. (aR[7]("AYtXzbbAYfzRbzsqtA",(0x23),5))),
Step=(0x23-0x22),
Value={Min=(0x1fd-0x1fc),Max=(0x32a-0x2c6),Default=((5+0x207)-0x207)},
Callback=function(K1IZ)
_Gw8f=K1IZ
end,
})
_ZtGnD:Toggle({
Title=((aR[7]("ztDWfbAcRctzstAWqRRXzGAAAttezW",(0x8d),3)) .. (aR[7]("GXzYfWsfYRWbqbVebWXDtAVssGbDsR",(0x8d),3))),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(qlQg)
if qlQg and _k4j then return end
_k4j=qlQg
if qlQg then
task.spawn(function()
while _k4j do
IvU()
task.wait(((0+0x9a)-0x9a))
end
end)
end
end,
})
if aR[6](aR[10][1])~=1105023252 then error(0xa769) end
_ZtGnD:Button({
Title=((aR[7]("RsWfeeRRYcYWVeeDtWWVsRYRRsGRet",(0x80),4)) .. (aR[7]("DffDRXfWeqVVYWYAWAYGscfAtszeGf",(0x80),4))),
Desc="",
Callback=function()
if not DFqV or not DFqV.Parent then
lz1l2:Notify({
Title=((aR[7]("XWeVetRcYGYtVRYRsYWctGYsfXYAYt",(0x7e),4))),
Content=((aR[7]("GAWXcRVYtV",(0x5a),3)) .. (aR[7]("AzsDDXfAtf",(0x5a),3)) .. (aR[7]("fqtecDfYYf",(0x5a),3)) .. (aR[7]("fAeXcXbYWV",(0x5a),3)) .. (aR[7]("DWYVYAzD",(0x5a),3))),
Icon=((aR[7]("ztzVbDbDGYXWGVGVqqqqcVcRcccf",(0xf7),2))),
Duration=(0x39-0x36),
})
return
end
if not P9D(DFqV)then
lz1l2:Notify({
Title=((aR[7]("AGAssGAzGzYVcYGDzsGDcXbb",(0xcd),2))),
Content=((aR[7]("bAYtssGtsVtfqWbfbzXc",(0x46),6)) .. (aR[7]("YtbDDDsbGXtsAzcbAeAD",(0x46),6)) .. (aR[7]("YtDtARsftVqAYDzVceAt",(0x46),6))),
Icon=((aR[7]("cWbGRYbVzAGVYXtzsfDqVYRVDbte",(0x96),3))),
Duration=(0x23f-0x23c),
})
return
end
IvU()
lz1l2:Notify({
Title=((aR[7]("RRDqecRWWtVefRVYRGfGVRVt",(0xd7),5))),
Content=((aR[7]("RfRDRGADWWDAfsDfcAVtVR",(0x1b),3)) .. (aR[7]("RcDRcbqXARAAeGXXGAcqDD",(0x1b),3)) .. (aR[7]("bfYRctXfeXfzssXXWstzAf",(0x1b),3))),
Icon=((aR[7]("etDYDGDRsGbzYtYtttYRtRzq",(0x5e),2))),
Duration=((2+0x224)-0x224),
})
end,
})
if(((459*1517+1)%42)>=0x2a)then end
_ZtGnD:Toggle({
Title=((aR[7]("sAcfGbcqYVtAWXcVGsXV",(0x2a),3)) .. (aR[7]("tzcDWYzzVRAzetczXscf",(0x2a),3)) .. (aR[7]("ceXefbcqRXAAfXRcWzDV",(0x2a),3))),
Desc=((aR[7]("zGqtReqcGfVDcDccfVcGWzDD",(0xe7),6))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_qii)
if _qii and Uy25 then return end
Uy25=_qii
if _qii then
task.spawn(function()
while Uy25 do
DaJ()
task.wait((0x13c-0x13c))
end
end)
end
end,
})
_ZtGnD:Button({
Title=((aR[7]("czDsVDXRsbsWRRDReAWb",(0x50),2)) .. (aR[7]("etfsXYfseRRAzcqRssDW",(0x50),2)) .. (aR[7]("sWVDWsXXfVsARVscYVWG",(0x50),2))),
Desc=((aR[7]("tbstzXbtsVtG",(0x27),1)) .. (aR[7]("tettsYbWzssW",(0x27),1)) .. (aR[7]("tzYXtzbVtVsz",(0x27),1))),
Callback=function()
if not DFqV or not DFqV.Parent then
lz1l2:Notify({
Title=((aR[7]("qzYbfYcqeYffRYVYcbWqXfRDYWbtGX",(0x5d),1))),
Content=((aR[7]("fARsWfAAzzeR",(0x9b),3)) .. (aR[7]("WqbsDfVGWYDR",(0x9b),3)) .. (aR[7]("tADtDfWbqsYR",(0x9b),3)) .. (aR[7]("zGYtWfVbtYYR",(0x9b),3))),
Icon=((aR[7]("zGzDAzAzGARsGDGDqVqVcDcecWXY",(0xf3),2))),
Duration=(0x24-0x21),
})
return
end
if not P9D(DFqV)then
lz1l2:Notify({
Title=((aR[7]("bzzfDzbsAsscGeAWYfAWqGzY",(0xe0),2))),
Content=((aR[7]("fYRcXeWVcRRsWzRDVqDe",(0xe3),5)) .. (aR[7]("XccAfAXsVXWtRfRWDcRX",(0xe3),5)) .. (aR[7]("XqfARWRbWtcsVGWXXqRX",(0xe3),5))),
Icon=((aR[7]("bWGGtYGVDAWVYXbzWfYqzYWVVbce",(0x36),3))),
Duration=(0x20f-0x20c),
})
return
end
DaJ()
lz1l2:Notify({
Title=((aR[7]("tzzDeVbqAGDDGVqzYYGYbWtV",(0xe9),2))),
Content=((aR[7]("bzXXDcbqDAXDGVRYYYzWXffqcYsXRXRGcAqDYVeYbszWqf",(0xdc),3)) .. (aR[7]("cDzczYRsbezfDAftXXAVGbqADWRcXYbYqWzfXbYsYXcX",(0xdc),3))),
Icon=((aR[7]("fffeeXDADXWWsfYfYfzAzAzc",(0x22),6))),
Duration=(0x2*0x1+0x0),
})
end,
})
if(((3940*2519+5)%90)>=0x5a)then end
local _h223C=game:GetService(((aR[7]("GVqzGDcWqfXYqe",(0xc9),6))))
if(((1963*3212+3)%97)==0x7)then end
local aEfrc=""
if aR[6](aR[10][2])~=689137667 then error(0xde07) end
local DtKbX=((aR[7]("tYtXXVAVcsVYqVGfWeRAXAeR",(0xf4),6)))
local prptO=(((1+1)==0x1))
if(((1643*310+2)%45)==0x28)then end
local CPI=(0x0-0x0)
local Jbab=(0x0-0x0)
local function jmj()
if aR[6](aR[10][3])~=3096514483 then error(0xb4ef) end
local iIxWE=_h223C.LocalPlayer and _h223C.LocalPlayer.Character
return iIxWE and iIxWE:FindFirstChild(((aR[7]("fqeADbDWDcsfYeDR",(0x45),6)) .. (aR[7]("eqeeeGfesVsDYcsb",(0x45),6))))
end
local function _y6g(MH8j)
if aR[6](aR[10][4])~=1308944197 then error(0x5cd1) end
if not MH8j or MH8j==""then return nil end
local fJc,_lb8WF=pcall(function()
local _Z9a3K=aR[11](((aR[7]("RtGsReWfGR",(0xb2),3)) .. (aR[7]("RtAzffXXRV",(0xb2),3)) .. (aR[7]("GzfAVDbfAV",(0xb2),3)) .. (aR[7]("GVeWYV",(0xb2),3)))..MH8j..((aR[7]("Xq",(0xfa),3))))
return _Z9a3K and _Z9a3K()
end)
if aR[6](aR[10][5])~=2055877387 then error(0x1c84) end
if fJc and typeof(_lb8WF)==((aR[7]("sGsceYDqDsDf",(0x45),4)))then return _lb8WF end
local _OeDg={}
if(((3883*2993+2)%69)>=0x45)then end
for L73l5 in string.gmatch(MH8j,((aR[7]("zVzGtqzsqGtbtXtqzXtGGbfq",(0xef),5))))do
_OeDg[#_OeDg+(0x18-0x17)]=tonumber(L73l5)
end
if(((3786*1264+2)%34)==0x2)then end
if#_OeDg>=(0x29c-0x299)then
return CFrame.new(_OeDg[(0x206-0x205)],_OeDg[(0x8-0x6)],_OeDg[((3+0x2e6)-0x2e6)])
end
if aR[6](aR[10][6])~=3407701757 then error(0x4fee) end
return nil
end
if(((1899*1804+5)%36)==0x0)then end
local function _e8k(_UJsR)
local nou3=jmj()
if not nou3 then return((not(0x0==0x0)))end
if(((1739*2361+1)%15)==0x9)then end
local U9Eg=_y6g(aEfrc)
if not U9Eg then return(((1+1)==0x1))end
if DtKbX==((aR[7]("DAeRzzscYqbWXDsRzfqYbqAGcV",(0x51),6)))and not _UJsR then
Jbab=(aR[9])({10,1,1,1,3},{(0x21a-0x219)},Jbab)
local Cgo,Uegl=Jbab,nou3.CFrame
task.spawn(function()
for JQMx=(0x249-0x248),(0xf*0x2+0x0)do
if Jbab~=Cgo then return end
local _HRQ=jmj()
if not _HRQ then return end
_HRQ.CFrame=Uegl:Lerp(U9Eg,JQMx/((30+0x2eb)-0x2eb))
task.wait()
end
end)
else
nou3.CFrame=U9Eg
end
return((not(0x1==0x0)))
end
local function WD32U()
CPI=(aR[9])({10,1,1,1,3},{(0x19b-0x19a)},CPI)
local CLHs3=CPI
task.spawn(function()
while prptO and CPI==CLHs3 do
_e8k((((2-1)==0x1)))
task.wait((0x2b-0x2b))
end
end)
end
if(((3573*1443+1)%51)==0x23)then end
local function _yizs(xrB)
if setclipboard then setclipboard(xrB)
elseif toclipboard then toclipboard(xrB)end
end
local qJxj=WL6:Tab({
Title=((aR[7]("ADRWVeGfVcfGqeRVWWccDGDR",(0x40),4))),
Icon=((aR[7]("sXszVfzqzYsRtADe",(0x46),3))),
})
qJxj:Code({
Title=((aR[7]("GAbfsfAcbqtAcDXqzAcAqsbD",(0xc5),2))),
Code=((aR[7]("RRWtWteesRWfeYfbDzeDYtDfsDYbsDzXAetstczWtDbebRGfXGGGGAqcqX",(0x18),2)) .. (aR[7]("VqVGWXVDDtDWYcfXetDRYtDAsYsctWtYtztbtWbszVzRGecDAtGGAeqGqD",(0x18),2)) .. (aR[7]("DWszsRYYteYGVDRfGeWVWAcbWAfGXXAfYAtetWqzbzbtAAbVqeccVtXWWs",(0x18),2)))
})
if(((3987*2276+1)%39)>=0x27)then end
local Pk9=qJxj:Section({
Title=((aR[7]("AqYssqbDtVYb",(0x25),5))),
Opened=((0x0==0x0)),
})
if aR[6](aR[10][1])~=1105023252 then error(0x5e9a) end
local _QJTJ=Pk9:Input({
Title=((aR[7]("WYRDqsWfWqcGWfDbXVDbfsRf",(0x63),2))),
Desc=((aR[7]("DDeRRztVWeGXRtXYRz",(0x32),3)) .. (aR[7]("qzRqGRtfRszARVseWD",(0x32),3)) .. (aR[7]("zeGWVtfYtfAfzqtztG",(0x32),3)) .. (aR[7]("GWRtDssqDAzRXXsD",(0x32),3))),
Value="",
Placeholder=((aR[7]("fVsGzeeXtf",(0xbb),4)) .. (aR[7]("zfRbXcXeRz",(0xbb),4)) .. (aR[7]("XzRbXbRtVz",(0xbb),4)) .. (aR[7]("cfXbXX",(0xbb),4))),
Callback=function(HJZlN)
aEfrc=HJZlN
end,
})
if(((3472*3618+5)%64)==0x3b)then end
Pk9:Button({
Title=((aR[7]("cefVWbccfefRVWefftRXesec",(0x49),5))),
Desc="",
Callback=function()
if _e8k()then
lz1l2:Notify({Title=((aR[7]("WeRYVseRqGGczRbqAtAsttsb",(0xc8),1))),Content=aEfrc,Icon=((aR[7]("qXqRcAXYXA",(0xc5),6))),Duration=(0x2*0x1+0x0)})
else
lz1l2:Notify({Title=((aR[7]("RWcqceWcXbcGYDbXAYzVqtYW",(0xaa),1))),Content=((aR[7]("efRGqYRtRAcqsqqs",(0x1),3)) .. (aR[7]("XXDYtsRbtsRGRzbb",(0x1),3)) .. (aR[7]("bDYzVqztzsstcADb",(0x1),3)) .. (aR[7]("zADVDReXDXfbXqRs",(0x1),3)) .. (aR[7]("DVDRfXDXzeReDW",(0x1),3))),Icon=((aR[7]("Rc",(0xd0),3))),Duration=(0x2*0x2+0x0)})
end
end,
})
if aR[6](aR[10][2])~=689137667 then error(0x23a7) end
Pk9:Toggle({
Title=((aR[7]("bDRfGfbVbbXzfYXYVXVDcceD",(0x4e),3))),
Desc="",
Value=((2<1)),
Callback=function(u5iQ)
prptO=u5iQ
if u5iQ then
WD32U()
else
CPI=(aR[9])({10,1,1,1,3},{(0xe1-0xe0)},CPI)
end
end,
})
if(((700*2624+4)%55)>=0x37)then end
Pk9:Dropdown({
Title=((aR[7]("sVqXqAYfqfGbtWGDqVzWGRXW",(0xf0),4))),
Desc="",
Values={((aR[7]("fWebctftVfXWetssRDecscWz",(0x4e),2))),((aR[7]("sszYzWsezeGffbtzAbADzsqAGG",(0xe1),4)))},
Value=((aR[7]("zqzDfftfYcDqzfAVsRbzGzYe",(0xf3),2))),
Callback=function(SzF)
DtKbX=SzF
end,
})
if aR[6](aR[10][3])~=3096514483 then error(0x7fe0) end
Pk9:Button({
Title=((aR[7]("cceqfqXf",(0x76),2)) .. (aR[7]("VscDWADR",(0x76),2)) .. (aR[7]("eseVXGeD",(0x76),2)) .. (aR[7]("cqebfeXf",(0x76),2)) .. (aR[7]("Dbet",(0x76),2))),
Desc="",
Callback=function()
local OhOuN=jmj()
if not OhOuN then return end
local _Sz48=OhOuN.Position
local ZeiC=string.format(((aR[7]("zVzDzGXY",(0xd4),1)) .. (aR[7]("ztzYtYfX",(0xd4),1)) .. (aR[7]("tWqqtcfq",(0xd4),1)) .. (aR[7]("zVzDzGXY",(0xd4),1))),_Sz48.X,_Sz48.Y,_Sz48.Z)
_yizs(ZeiC)
_QJTJ:Set(ZeiC)
lz1l2:Notify({Title=((aR[7]("sAbDtAzzGR",(0x72),6)) .. (aR[7]("bGtsDVGYYt",(0x72),6)) .. (aR[7]("eeDzAcsDbt",(0x72),6)) .. (aR[7]("sYAsszYXGR",(0x72),6)) .. (aR[7]("sW",(0x72),6))),Content=ZeiC,Icon=((aR[7]("GbAfGYAf",(0xc3),4))),Duration=((3+0x20e)-0x20e)})
end,
})
if(((1728*1631+6)%18)==0xa)then end
local Oto=WL6:Tab({
Title=((aR[7]("tDbVGVARYtsDAtsDYRbAsXtt",(0x1a),5))),
Icon=((aR[7]("zfAzbDAfAzGzqsGcReqzcbqqcb",(0xaf),4))),
})
if(((586*105+5)%30)==0x17)then end
local _cuLtk=Oto:Section({Title=((aR[7]("YDcYRYsXfWWA",(0x74),3))),Opened=((1<2))})
local _lPx26=game:GetService(((aR[7]("ssWqYRbseAsVWfXbGXcees",(0x9b),3))))
local ua1iu=game:GetService(((aR[7]("tbYfsDYtsfYqYY",(0x44),5))))
local S17bk=game:GetService(((aR[7]("DfDVqXqGYbszbtqDeWDc",(0x22),3))))
if aR[6](aR[10][4])~=1308944197 then error(0x2183) end
local u0wxb=game:GetService(((aR[7]("YWYqbWzAtDzXGW",(0x49),2))))
if(((3611*1136+5)%93)>=0x5d)then end
local _jEMoT=ua1iu.LocalPlayer
local _yqHId=""
if(((3173*3700+5)%11)>=0xb)then end
local _qWt=nil
local function _HFYbV(_OgGb7,v4y,_TWJh)
pcall(function()
game:GetService(((aR[7]("qfqcRfcXXfXAXeVGRRft",(0xd3),2)))):SetCore(((aR[7]("WDDWDcDqfeet",(0x30),5)) .. (aR[7]("ecDsDsDRDzeW",(0x30),5)) .. (aR[7]("ecDsDXDf",(0x30),5))),{
Title=_OgGb7,
Text=v4y,
Duration=_TWJh or(0x6f-0x6c),
})
end)
end
local function _JkK(zPh)
if(((3708*1404+4)%85)==0x30)then end
local DZb9w,wqbGJ=pcall(function()
return game:HttpGet(((aR[7]("eceteGzYDzDVsDscsfARGYAftVzAzczDAt",(0x3e),2)) .. (aR[7]("YVfeeGDRDzDcbAbRsWARtztczVqqzbbbbe",(0x3e),2)) .. (aR[7]("YVDVDbDeDfstYfYeAYtDzVzzbVbebq",(0x3e),2)))..zPh,(((2-1)==0x1)))
end)
if DZb9w then
local VOk=_lPx26:JSONDecode(wqbGJ)
if aR[6](aR[10][5])~=2055877387 then error(0x6406) end
if VOk and VOk.data and#VOk.data>(0x1c6-0x1c6)then
return VOk.data[(0x19-0x18)].id,VOk.data[(0x124-0x123)].name,VOk.data[(0xa-0x9)].displayName
end
end
if(((791*1384+1)%15)>=0xf)then end
return nil,nil,nil
end
local function Zgej(DRU,E20o)
if(((2246*2771+3)%55)==0x1e)then end
local _cln=ua1iu:GetCharacterAppearanceAsync(E20o)
if(((3586*4004+6)%84)==0x30)then end
for MaEmu,qjRH in pairs(DRU:GetChildren())do
if qjRH:IsA(((aR[7]("tVzXbzbGbfGtGVqtXV",(0x1c),2))))or qjRH:IsA(((aR[7]("AfGXXfXARe",(0xe4),1))))or qjRH:IsA(((aR[7]("qYGAAfAWGt",(0xbd),4))))or qjRH:IsA(((aR[7]("WVfzfXfDeVWcsqDVsDeV",(0x4e),6))))then
qjRH:Destroy()
end
end
for nEJ3g,uFlK in pairs(_cln:GetChildren())do
if uFlK:IsA(((aR[7]("zebqAqADqV",(0x2a),2))))or uFlK:IsA(((aR[7]("tqsVzztbzs",(0x7b),1))))or uFlK:IsA(((aR[7]("feeGDsDRDezYstYeYRbe",(0x68),2))))then
uFlK.Parent=DRU
elseif uFlK:IsA(((aR[7]("qecscGXzXWXqXeRqce",(0xaa),6))))then
DRU.Humanoid:AddAccessory(uFlK)
end
end
if aR[6](aR[10][6])~=3407701757 then error(0x6f71) end
if _cln:FindFirstChild(((aR[7]("zWzGzqzb",(0xd1),5))))then
if DRU:WaitForChild(((aR[7]("GRqsGXXD",(0xd0),1)))):FindFirstChild(((aR[7]("VARqfRWX",(0x1f),1))))then
DRU.Head.face:Destroy()
end
_cln.face.Parent=DRU.Head
else
if DRU:WaitForChild(((aR[7]("qtAtAAAA",(0xe1),5)))):FindFirstChild(((aR[7]("AqGsGXGV",(0x27),2))))then
DRU.Head.face:Destroy()
end
if aR[6](aR[10][1])~=1105023252 then error(0x6060) end
local e9FTo=Instance.new(((aR[7]("DcDGsYsWDb",(0x47),6))))
if(((2592*4068+5)%48)==0x1f)then end
e9FTo.Face=((aR[7]("qcAYAXADAe",(0xba),4)))
e9FTo.Name=((aR[7]("VGVDWcWR",(0xc8),2)))
if aR[6](aR[10][2])~=689137667 then error(0xf3d6) end
e9FTo.Texture=((aR[7]("qYGqqDbzbWGsRzXfVbVfVbfbWqes",(0x89),6)) .. (aR[7]("GsqsqVbtctcXXsXeqsVfVcWefRet",(0x89),6)))
e9FTo.Transparency=(0x19b-0x19b)
if aR[6](aR[10][3])~=3096514483 then error(0x903d) end
e9FTo.Parent=DRU.Head
end
local _ePeQ=DRU.Parent
if(((3283*1414+4)%20)==0x1)then end
DRU.Parent=nil
if aR[6](aR[10][4])~=1308944197 then error(0xe6a5) end
DRU.Parent=_ePeQ
end
local function T2n(_xEID,_Q6U)
if(((1509*35+1)%29)==0xd)then end
local zOZ=_jEMoT:FindFirstChild(((aR[7]("GAWczDfsDAfcefGYAG",(0xac),3))))
if(((1513*2813+3)%92)>=0x5c)then end
if not zOZ then return end
local QQffA=zOZ:FindFirstChild(((aR[7]("VDcecAcqVzRR",(0x5),5))))
if(((1915*3917+4)%39)==0x16)then end
if not QQffA then return end
local _fqQ=QQffA:FindFirstChild(((aR[7]("cAqYRsXWVXRRVeRV",(0x9c),6)) .. (aR[7]("cecRXtRzRDXYWGWe",(0x9c),6))))
if not _fqQ then return end
if aR[6](aR[10][5])~=2055877387 then error(0x92f8) end
local pC8k=_fqQ:FindFirstChild(((aR[7]("YcsecAtVfsAqzffY",(0x1a),3))))
if aR[6](aR[10][6])~=3407701757 then error(0xf34d) end
if not pC8k then return end
if aR[6](aR[10][1])~=1105023252 then error(0x5511) end
local fIAov=pC8k:FindFirstChild(((aR[7]("sDDcscDAsesGsR",(0x5b),4))))
if not fIAov then return end
if aR[6](aR[10][2])~=689137667 then error(0xb53c) end
local FNZd=fIAov:FindFirstChild(_xEID)
if FNZd and FNZd:FindFirstChild(((aR[7]("DsDssYeAYqYzzstYzAtt",(0x25),6))))and FNZd.PlayerInfo:FindFirstChild(((aR[7]("YfzGtqbfAtAcAVAG",(0xda),5))))then
FNZd.PlayerInfo.Username.Text=_Q6U
end
end
if(((374*1575+5)%72)>=0x48)then end
local _uL8k=((not(0x0==0x0)))
if aR[6](aR[10][3])~=3096514483 then error(0x65df) end
local Di6=(0x2*0x1+0x0)
if aR[6](aR[10][4])~=1308944197 then error(0x856f) end
local boXA={}
local _juhh=nil
local OdjPV=nil
if(((3831*2962+1)%89)==0x17)then end
local K8b=nil
if(((1818*1435+6)%57)>=0x39)then end
local function ktRNQ(DwcCa)
if(((3341*3164+5)%53)>=0x35)then end
if not DwcCa or DwcCa==""or#DwcCa<(0x1bc-0x1ba)then
return nil
end
if boXA[DwcCa]then
return boXA[DwcCa]
end
if aR[6](aR[10][5])~=2055877387 then error(0x9fc4) end
local _LEA8Y,_IG1=pcall(function()
local OH0M=((aR[7]("bfXVXRRRRbVYWYWAfGfDesVsDsscDeYttttGttzWbqsVYbtcGRqsqfcGcz",(0xdc),6)) .. (aR[7]("XzXGXGRzRDRDXbWzfzfqeqeVDeWzDesAYbtWttzGbGbRbGGsGVtDqGcYqe",(0xdc),6)) .. (aR[7]("AWXXAqRecsWsVXcbVAVzRGeRsAfYsXYRfAtqzAzDzbYXAYGYYfqcqfqXAc",(0xdc),6))).._lPx26:UrlEncode(DwcCa)
local _TCig=game:HttpGet(OH0M)
local qibL=_lPx26:JSONDecode(_TCig)
if qibL and qibL[((1+0x165)-0x165)]and qibL[(0x335-0x334)][(0x1a-0x19)]and qibL[(0x129-0x128)][(0x18-0x17)][(0x14-0x13)]then
return qibL[(0x1a2-0x1a1)][(0x1d2-0x1d1)][(0xe5-0xe4)]
end
return nil
end)
if _LEA8Y and _IG1 then
boXA[DwcCa]=_IG1
if(((990*2988+3)%89)==0x53)then end
return _IG1
end
if(((2201*1579+1)%44)==0x2b)then end
return nil
end
local function RZYW(_jcd)
if not _jcd or _jcd==""then
return((0x0==0x1))
end
if aR[6](aR[10][6])~=3407701757 then error(0x8cde) end
local Hrqe=(0x162-0x162)
local qRqCf=(0x91-0x91)
for oXF6 in _jcd:gmatch(((aR[7]("eY",(0x44),6))))do
local _tReO=string.byte(oXF6)
if _tReO then
qRqCf=(aR[9])({10,1,1,1,3},{(0x68-0x67)},qRqCf)
if(_tReO>=(0x17*0x2+0x13)and _tReO<=(0x492-0x438))or(_tReO>=(0x17*0x2+0x33)and _tReO<=(0xb*0xb+0x1))then
Hrqe=(aR[9])({10,1,1,1,3},{(0x247-0x246)},Hrqe)
end
end
end
if qRqCf==((0+0x242)-0x242)then
return((not(0x0==0x0)))
end
if(((690*2162+5)%18)>=0x12)then end
return(aR[9])({10,1,10,2,2,1,1,14},{(0.5*1.0)},Hrqe,qRqCf)
end
local function L8w(nPG6q)
if not _uL8k then
return
end
if(((2865*681+3)%38)==0x1c)then end
if not nPG6q:IsA(((aR[7]("bVqqqfcWRqVDVzRYfV",(0xd3),1))))and not nPG6q:IsA(((aR[7]("RbRRRWVzVXDzWcWVeADf",(0xa7),2))))and not nPG6q:IsA(((aR[7]("fbYGYetfseAsbR",(0x72),1))))then
return
end
local oSC=nPG6q.Text
if(((2880*3937+5)%18)==0x8)then end
if not oSC or oSC==""then
return
end
if not RZYW(oSC)then
return
end
local s6eM=ktRNQ(oSC)
if aR[6](aR[10][1])~=1105023252 then error(0x3ff2) end
if s6eM and s6eM~=oSC then
nPG6q.Text=s6eM
end
end
local function piRjM(H4QYX)
if(((3936*717+2)%77)==0x42)then end
if not _uL8k then
return
end
if(((1144*3988+5)%95)>=0x5f)then end
for _c9yds,BHsrz in pairs(H4QYX:GetDescendants())do
if BHsrz:IsA(((aR[7]("YtzYfWXVebDbWYcDtX",(0x93),3))))or BHsrz:IsA(((aR[7]("YbscDRszzRsWYtYqtYtq",(0x64),4))))or BHsrz:IsA(((aR[7]("sVYVbDtbtqbYAX",(0x4b),2))))then
task.spawn(function()
L8w(BHsrz)
end)
end
end
end
local function d6CW(KLT)
if not _uL8k then
return
end
if aR[6](aR[10][2])~=689137667 then error(0xff35) end
if KLT:IsA(((aR[7]("WeDteWeAWteReResee",(0x31),5))))or KLT:IsA(((aR[7]("ctcccRXYXqfYRGRXWzfV",(0xc9),2))))or KLT:IsA(((aR[7]("eGRAGYqsRebfbc",(0xf2),3))))then
task.delay((0.1+0x0),function()
L8w(KLT)
end)
end
end
if(((2481*2236+4)%89)==0x52)then end
local function llt()
if OdjPV then
OdjPV:Disconnect()
end
if K8b then
K8b:Disconnect()
end
if(((1365*28+6)%58)==0x30)then end
if _juhh then
_juhh:Disconnect()
end
if aR[6](aR[10][3])~=3096514483 then error(0x2f38) end
local no8=_jEMoT:WaitForChild(((aR[7]("csGXqXGGqDqqRqqecD",(0xcc),4))))
if(((2895*386+6)%76)==0x3d)then end
OdjPV=no8.DescendantAdded:Connect(d6CW)
K8b=u0wxb.DescendantAdded:Connect(d6CW)
local _d4Am=tick()
_juhh=S17bk.Heartbeat:Connect(function()
if not _uL8k then
return
end
local nnw=tick()
local _SDT=(0x36-0x35)/math.max(tonumber(Di6)or(0x30-0x2e),((1+0xf0)-0xf0))
if nnw-_d4Am>=_SDT then
_d4Am=nnw
task.spawn(function()
piRjM(no8)
end)
pcall(function()
for _KcOKV,sGt in pairs(u0wxb:GetChildren())do
if sGt:IsA(((aR[7]("cfVcRRVsVqRYcVVWRD",(0x8f),5))))then
task.spawn(function()
piRjM(sGt)
end)
end
end
end)
end
end)
piRjM(no8)
if(((782*3296+2)%23)>=0x17)then end
pcall(function()
for _OwE,bkAYR in pairs(u0wxb:GetChildren())do
if bkAYR:IsA(((aR[7]("bRbAqRARGRqYGVcYXc",(0xd),2))))then
piRjM(bkAYR)
end
end
end)
end
if aR[6](aR[10][4])~=1308944197 then error(0xe004) end
local function e2D8v()
if OdjPV then
OdjPV:Disconnect()
OdjPV=nil
end
if(((2739*2963+6)%40)==0xe)then end
if K8b then
K8b:Disconnect()
K8b=nil
end
if _juhh then
_juhh:Disconnect()
if aR[6](aR[10][5])~=2055877387 then error(0x7d37) end
_juhh=nil
end
end
local function _AAwP()
local Sa6xL={}
if(((2252*2881+2)%96)==0x1f)then end
for G9Nl,qBIis in ipairs(ua1iu:GetPlayers())do
if qBIis~=_jEMoT then
table.insert(Sa6xL,qBIis.Name)
end
end
return Sa6xL
end
if aR[6](aR[10][6])~=3407701757 then error(0x8a91) end
_cuLtk:Input({
Title=((aR[7]("sXsXAtsYsfGVsqsqsfsWttse",(0x3b),6))),
Desc=((aR[7]("GfRYfbRGVAeWVRRssR",(0xd5),6))),
Value="",
Placeholder=((aR[7]("AVcDWtXbRzfRRcceDc",(0xe7),6))),
Callback=function(_YYeR)
_yqHId=_YYeR
end,
})
if(((720*463+2)%37)==0x19)then end
_cuLtk:Button({
Title=((aR[7]("cDWfqfWVRRfe",(0x7f),3))),
Callback=function()
local sonM=_yqHId
if sonM==""then
return
end
pcall(function()
local aaKzJ,T81Q,ijXz=_JkK(sonM)
if not aaKzJ then
return
end
if not _jEMoT.Character then
_jEMoT.CharacterAdded:Wait()
end
repeat task.wait()until _jEMoT.Character and _jEMoT.Character:FindFirstChild(((aR[7]("qXAYAeGDGqGVqGcs",(0xbd),4))))
_jEMoT.Name=T81Q
_jEMoT.UserId=aaKzJ
_jEMoT.CharacterAppearanceId=aaKzJ
_jEMoT.DisplayName=ijXz
_jEMoT.Character.Name=T81Q
if _jEMoT.Character:FindFirstChild(((aR[7]("sfsDYsYctWtqtGAR",(0x56),2))))then
_jEMoT.Character.Humanoid.DisplayName=ijXz
end
Zgej(_jEMoT.Character,aaKzJ)
T2n(_jEMoT.Name,ijXz)
_jEMoT.CharacterAdded:Connect(function(iHv)
task.wait((0.5*1.0))
if iHv and iHv:FindFirstChild(((aR[7]("XXVAXYbfDXeAtszD",(0x44),3))))then
iHv.Name=T81Q
if iHv:FindFirstChild(((aR[7]("ezeAeGeestDfDWzs",(0x80),2))))then
iHv.Humanoid.DisplayName=ijXz
end
Zgej(iHv,aaKzJ)
end
end)
end)
end,
})
if aR[6](aR[10][1])~=1105023252 then error(0x3865) end
local q79L=_cuLtk:Dropdown({
Title=((aR[7]("WcRRczesDDWRtXebeAWtqWYW",(0x9d),3))),
Values=_AAwP(),
Value="",
Callback=function(_crY5)
_qWt=_crY5
end,
})
if aR[6](aR[10][2])~=689137667 then error(0xf482) end
_cuLtk:Button({
Title=((aR[7]("efbDtADVAszVsVGfGzYqGzGY",(0xce),4))),
Callback=function()
pcall(function()
if q79L.Refresh then
q79L:Refresh(_AAwP())
elseif q79L.Set then
q79L:Set(_AAwP())
elseif q79L.SetValues then
q79L:SetValues(_AAwP())
end
end)
end,
})
_cuLtk:Button({
Title=((aR[7]("XAfcDfRtXeVAWbcfRq",(0x81),1)) .. (aR[7]("XqWbfsRfVzXXWGVcVD",(0x81),1))),
Callback=function()
local _x7we=_yqHId
if _x7we==""then
return
end
if not _qWt then
return
end
local YIb=ua1iu:FindFirstChild(_qWt)
if not YIb then
return
end
local DcHau=YIb.Character
if not DcHau or not DcHau:FindFirstChild(((aR[7]("YXDYDesDsqsVYGts",(0x5d),4))))then
return
end
pcall(function()
local CfW35,VurCc,iqc=_JkK(_x7we)
if not CfW35 then
return
end
Zgej(DcHau,CfW35)
DcHau.Name=VurCc
if DcHau:FindFirstChild(((aR[7]("XXXAfYRfqXbAesAD",(0x24),3))))then
DcHau.Humanoid.DisplayName=iqc
end
T2n(_qWt,iqc)
end)
end,
})
local ecUm=game:GetService(((aR[7]("YzXGGcAWbetzqq",(0x8d),3))))
local L9D56=game:GetService(((aR[7]("ADbYbfGfGsAcAXGVqGqX",(0xad),4))))
local Lg0re=ecUm.LocalPlayer
if aR[6](aR[10][3])~=3096514483 then error(0xb953) end
local RpJw=(0x2dc-0x2d2)
if aR[6](aR[10][4])~=1308944197 then error(0x2dfb) end
local zhA=(0.1+0x0)
local _N5U=(((0x1-0x1)==0x2))
local _DiLs=((not(0x1==0x0)))
if(((3529*3365+2)%79)==0x12)then end
local D6St=Color3.fromRGB((0x14d-0x4e),((255+0xdd)-0xdd),(0x19c-0x9d))
if aR[6](aR[10][5])~=2055877387 then error(0x88ec) end
local MNpUy=setmetatable({},{__mode=((aR[7]("Yf",(0x45),6)))})
local function kGJE(Mj1)
local d2RJ=Mj1:FindFirstChild(((aR[7]("DDfDDsDYefYX",(0x3b),1)) .. (aR[7]("feWeWDDDeWst",(0x3b),1)) .. (aR[7]("eqWVeDeb",(0x3b),1))))
if aR[6](aR[10][6])~=3407701757 then error(0x82b3) end
if d2RJ and d2RJ:IsA(((aR[7]("zXbszczsbeGAAWbG",(0xf3),6))))then return d2RJ end
local AdPuu=Mj1:FindFirstChildOfClass(((aR[7]("YYXRzqXszfzGWtWe",(0xb5),3))))
if(((2731*2838+6)%82)>=0x52)then end
if AdPuu and AdPuu.RootPart and AdPuu.RootPart:IsA(((aR[7]("XcXDXqcDRfWbVVRA",(0x94),6))))then
return AdPuu.RootPart
end
if Mj1.PrimaryPart and Mj1.PrimaryPart:IsA(((aR[7]("GsRAWVzfWAfXADcs",(0x5b),3))))then
return Mj1.PrimaryPart
end
if aR[6](aR[10][1])~=1105023252 then error(0x103c) end
for sLniK,BIUi in ipairs(Mj1:GetDescendants())do
if BIUi:IsA(((aR[7]("szsRstDRYctDtGYs",(0x29),6))))then return BIUi end
end
if(((3240*3044+1)%73)==0x13)then end
return nil
end
if(((2286*4005+5)%61)>=0x3d)then end
local function CQaXk(IiQ4)
if not _DiLs then return(((0x1-0x1)==0x2))end
local LJwY=Lg0re.Team
if not LJwY then return(((1+1)==0x1))end
return IiQ4.Team==LJwY
end
if(((771*2078+5)%27)>=0x1b)then end
local function vMSg(T4t)
if not MNpUy[T4t]then
MNpUy[T4t]={
Size=T4t.Size,Color=T4t.Color,
Transparency=T4t.Transparency,Shape=T4t.Shape,
Material=T4t.Material,CanCollide=T4t.CanCollide,
}
end
if aR[6](aR[10][2])~=689137667 then error(0x40be) end
T4t.Size=Vector3.new(RpJw,RpJw,RpJw)
if aR[6](aR[10][3])~=3096514483 then error(0x8f24) end
T4t.Color=D6St
T4t.Transparency=zhA
T4t.Shape=Enum.PartType.Block
T4t.Material=Enum.Material.SmoothPlastic
if(((527*18+4)%84)==0x2f)then end
T4t.CanCollide=((0x0==0x1))
end
if aR[6](aR[10][4])~=1308944197 then error(0xaa57) end
local function _Y8VPd()
local olbuc={}
for _Xuzb,_vxe in pairs(MNpUy)do
if _Xuzb and _Xuzb.Parent then
_Xuzb.Size=_vxe.Size
_Xuzb.Color=_vxe.Color
_Xuzb.Transparency=_vxe.Transparency
_Xuzb.Shape=_vxe.Shape
_Xuzb.Material=_vxe.Material
_Xuzb.CanCollide=_vxe.CanCollide
end
table.insert(olbuc,_Xuzb)
end
if aR[6](aR[10][5])~=2055877387 then error(0xce48) end
for rvQ,PuMxz in ipairs(olbuc)do
MNpUy[PuMxz]=nil
end
end
L9D56.Heartbeat:Connect(function()
if not _N5U then return end
for _aHeI,o6GV in ipairs(ecUm:GetPlayers())do
if o6GV~=Lg0re and not CQaXk(o6GV)then
local bC4=o6GV.Character
if bC4 then
local EFpf=kGJE(bC4)
if EFpf then
vMSg(EFpf)
end
end
end
end
end)
if(((3862*1903+2)%60)==0x7)then end
local SWmn=WL6:Tab({Title=((aR[7]("RWftVYbVzDDA",(0x84),3))),Icon=((aR[7]("fzeGetDRsVsY",(0x5b),6)))})
if(((1666*2450+6)%24)>=0x18)then end
SWmn:Slider({
Title=((aR[7]("GDDGeecAWcDtfWccVcDqVAqq",(0x6b),1))),
Desc="",
Step=((1+0x124)-0x124),
Value={Min=((1+0x141)-0x141),Max=(0x1770-0x16a8),Default=RpJw},
Callback=function(CiVs)
RpJw=CiVs
for _XTOIf in pairs(MNpUy)do
if _XTOIf and _XTOIf.Parent then
_XTOIf.Size=Vector3.new(RpJw,RpJw,RpJw)
end
end
end,
})
if(((1936*3672+5)%17)==0x7)then end
SWmn:Input({
Title=((aR[7]("bttssebbzssYqWtWYVGqss",(0xa9),5)) .. (aR[7]("tXbtzDYAqVzDzDqsttss",(0xa9),5))),
Desc="",
Value="",
Placeholder="",
Callback=function(uUbSz)
local _TSR=tonumber(uUbSz)
if not _TSR then return end
RpJw=math.clamp(_TSR,((1+0x2fb)-0x2fb),(0x1838-0x1770))
for DCVdD in pairs(MNpUy)do
if DCVdD and DCVdD.Parent then
DCVdD.Size=Vector3.new(RpJw,RpJw,RpJw)
end
end
end,
})
SWmn:Toggle({
Title=((aR[7]("qWGbffYYsqDVqstVzXXqAVtq",(0xa6),3))),
Desc="",
Value=_N5U,
Callback=function(ez3dB)
_N5U=ez3dB
if not ez3dB then
_Y8VPd()
end
end,
})
if aR[6](aR[10][6])~=3407701757 then error(0x7bd2) end
SWmn:Toggle({
Title=((aR[7]("AqtXzVqzzGDsXAeVDtRDRRct",(0x34),1))),
Desc="",
Value=_DiLs,
Callback=function(Tfqxn)
_DiLs=Tfqxn
end,
})
if aR[6](aR[10][1])~=1105023252 then error(0x7584) end
SWmn:Slider({
Title=((aR[7]("VYWsVWfqVeRWetqeqestbDbbAcsRsA",(0x99),1))),
Desc="",
Step=(0x24-0x23),
Value={Min=(0x2b-0x2b),Max=(0x3be-0x35a),Default=math.floor(zhA*(0x157-0xf3))},
Callback=function(ev8ly)
zhA=(aR[9])({10,1,1,1,2},{(0x2*0x2+0x60)},ev8ly)
for yP3 in pairs(MNpUy)do
if yP3 and yP3.Parent then
yP3.Transparency=zhA
end
end
end,
})
if(((707*2680+6)%26)==0x17)then end
SWmn:Colorpicker({
Title=((aR[7]("DcqbcVfqYfWettzVWAcWsAGc",(0x19),3))),
Desc="",
Default=D6St,
Callback=function(IcNP)
D6St=IcNP
for XMUfQ in pairs(MNpUy)do
if XMUfQ and XMUfQ.Parent then
XMUfQ.Color=D6St
end
end
end,
})
do
local vBm=_G
if type(getgenv)==((aR[7]("eRDsDfDXYYsfsftz",(0x6f),2)))then
local Omlq,ZYB42=pcall(getgenv)
if(((697*2173+4)%91)==0xb)then end
if Omlq and type(ZYB42)==((aR[7]("bAAAAbAWqc",(0xf3),6)))then
vBm=ZYB42
end
end
vBm.LeifYe=vBm.LeifYe or{}
local g3thN=vBm.LeifYe
if(((1025*549+5)%95)>=0x5f)then end
g3thN.Window=WL6
if aR[6](aR[10][2])~=689137667 then error(0x4c30) end
g3thN.WindUI=lz1l2
g3thN.Players=ecUm
if(((3962*2158+1)%71)==0x3b)then end
g3thN.LocalPlayer=ecUm.LocalPlayer
g3thN.RunService=L9D56
if(((2478*2329+3)%69)==0x7)then end
g3thN.Translation={
IsEnabled=function()
return _uL8k
end,
SetEnabled=function(KjK)
_uL8k=KjK and((not(0x1==0x0)))or((2<1))
if _uL8k then
llt()
else
e2D8v()
end
end,
SetSpeed=function(TTd8s)
local _TfWw=tonumber(TTd8s)
if _TfWw then
Di6=math.clamp(_TfWw,(0x26-0x25),(0x8f-0x85))
end
end,
ClearCache=function()
boXA={}
end,
TranslateNow=function()
if not _uL8k then
return(((1+1)==0x1))
end
local AWzt=_jEMoT:WaitForChild(((aR[7]("ceVqVXRWVqVfcVVWRD",(0xf),5))))
piRjM(AWzt)
pcall(function()
for _nPr,kKvd5 in pairs(u0wxb:GetChildren())do
if kKvd5:IsA(((aR[7]("YYAWbeAWAzAfqqAcbz",(0x5d),5))))then
piRjM(kKvd5)
end
end
end)
return((not(0x1==0x0)))
end,
}
end
