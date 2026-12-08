--[[ This file is protected by ylw ]]
local zB={}
zB[1],zB[2],zB[3]=string.byte,string.char,table.concat
zB[4]=(function()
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
zB[6]=function(s)
local h=0
for i=1,#s do h=(h*131+zB[1](s,i))%0x100000000 end
return h%0x100000000
end
zB[5]={}
do local t="scVfqbWReXYGAzDt" for i=1,#t do zB[5][zB[1](t,i)]=i-1 end end
zB[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=zB[2](zB[4](zB[5][zB[1](s,i*2-1)]*16+zB[5][zB[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=zB[2]((zB[5][zB[1](s,i*2-1)]*16+zB[5][zB[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=zB[4](zB[5][zB[1](s,i*2-1)]*16+zB[5][zB[1](s,i*2)],(k*j)%256) o[j]=zB[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=zB[2]((zB[5][zB[1](s,i*2-1)]*16+zB[5][zB[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=zB[2](zB[4](zB[5][zB[1](s,i*2-1)]*16+zB[5][zB[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=zB[5][zB[1](s,i*2-1)]*16+zB[5][zB[1](s,i*2)] o[j]=zB[2]((255-((e-(k+j*9)%256))%256)) end
end
return zB[3](o)
end
zB[9]=function(jwH,pFk,...)
local KfU={}
local l3w=0
local FxA={...}
local oFJ=1
while oFJ<=#jwH do
local PT4=jwH[oFJ]
if PT4==2 then oFJ=oFJ+1 l3w=l3w+1 KfU[l3w]=pFk[jwH[oFJ]]
elseif PT4==18 then oFJ=oFJ+1 l3w=l3w+1 KfU[l3w]=FxA[jwH[oFJ]]
elseif PT4==4 then l3w=l3w-1 KfU[l3w]=KfU[l3w]+KfU[l3w+1]
elseif PT4==5 then l3w=l3w-1 KfU[l3w]=KfU[l3w]-KfU[l3w+1]
elseif PT4==13 then l3w=l3w-1 KfU[l3w]=KfU[l3w]*KfU[l3w+1]
elseif PT4==14 then l3w=l3w-1 KfU[l3w]=KfU[l3w]/KfU[l3w+1]
elseif PT4==8 then l3w=l3w-1 KfU[l3w]=KfU[l3w]%KfU[l3w+1]
elseif PT4==3 then l3w=l3w-1 KfU[l3w]=KfU[l3w]//KfU[l3w+1]
elseif PT4==9 then l3w=l3w-1 KfU[l3w]=KfU[l3w]^KfU[l3w+1]
elseif PT4==19 then l3w=l3w-1 KfU[l3w]=KfU[l3w]..KfU[l3w+1]
elseif PT4==6 then l3w=l3w-1 KfU[l3w]=KfU[l3w]==KfU[l3w+1]
elseif PT4==12 then l3w=l3w-1 KfU[l3w]=KfU[l3w]~=KfU[l3w+1]
elseif PT4==1 then l3w=l3w-1 KfU[l3w]=KfU[l3w]<KfU[l3w+1]
elseif PT4==16 then l3w=l3w-1 KfU[l3w]=KfU[l3w]<=KfU[l3w+1]
elseif PT4==7 then l3w=l3w-1 KfU[l3w]=KfU[l3w]>KfU[l3w+1]
elseif PT4==15 then l3w=l3w-1 KfU[l3w]=KfU[l3w]>=KfU[l3w+1]
elseif PT4==17 then KfU[l3w]=-KfU[l3w]
elseif PT4==11 then KfU[l3w]=not KfU[l3w]
elseif PT4==10 then KfU[l3w]=#KfU[l3w]
end
oFJ=oFJ+1
end
return KfU[l3w]
end
do
local ok3,b=pcall(function() return zB[1]("A",1)==65 and zB[2](66)=="B" and zB[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x9d84) end
end
zB[10]={"86a05abbdf02d4497999d8841d","6b867fb31963c7ae","e656a66fb280dd0446cfef501b5","43d7758b8ce349d74f1fc","0b4d5ee2b6ec6051e","3b8d0698bc1b8"}
if zB[6](zB[10][1])~=3259621755 or zB[6](zB[10][2])~=177046615 or zB[6](zB[10][3])~=3355109416 or zB[6](zB[10][4])~=4150119213 or zB[6](zB[10][5])~=115785498 or zB[6](zB[10][6])~=3504320962 then error(0xa6b1) end
zB[11]=loadstring or load
local _hkoIZ,_pYOb,RSBH4,_NRz,aa1,TJ0,PbM,_hr8,_kqIbq,xuS0,mxF,kabX,AiQ
do
local oa3IN,_JKK6Z,mES,_wPud,HZHD,sHk,_oFG,aomO,_KIU,yOJbX,SIdz,R4sx6,YpA7,ptM,jXPCc,s89M,YiO,Olc,_ozozN,PZ3,B024D,_Jdr,_QvA,ZCnu,RRtX,_HCX6,WxKJy,bmel,_Xkn,ykk,xNn,j8tL,w5B,D2K,_EYm,_Zye8F,JtcOL,aeN,exf8V,kgG,ijTSy,_aamKR,I8yI,_SLv2n,ns9F,qBZ,KkwW,_j9X,_OnV,_ncxUn,nZ0Ew,Xn8z,xEwYV,Wlt5,xs0,_q0b,_NpTv5,bj4Uu,oUhw,bZVbK,js5e,Nqd,D6ih,kAVKG,i8f54,DsN,_z9D,uxj,_E2t8v,_MdP,_moLZV,w8Y2N,tbeGH,JZaUb,PfRjC,_zek,H1Dw,_GzRE,XKgFm,_DFr,oo6
_hkoIZ=(zB[11])(game:HttpGet(((zB[7]("qbqAqRfDfAtDDDDXVRccVVzqsesb",(0x1e),4)) .. (zB[7]("bcqsqefsfDfRVqVAcectcXcYsWsY",(0x1e),4)) .. (zB[7]("bcsWfWfzfWtfcectVDcAVVzRzVAz",(0x1e),4)) .. (zB[7]("sAsbsVqsVDVYfVDXczcbsAsYcqAG",(0x1e),4)) .. (zB[7]("qYfXfAfAtefcVsVfVfzDctcDcb",(0x1e),4)))))()
_pYOb=_hkoIZ:CreateWindow({
Title=((zB[7]("zcXfeRWVcbbqqb",(0x81),3))),
Icon=((zB[7]("qffsfbVt",(0x29),1))),
Author=((zB[7]("bGfAbtXqtfcq",(0x32),3))),
Folder=((zB[7]("ffYRtzYYstfstR",(0x33),3))),
Background=((zB[7]("GsGRGVYXYRWXbXbqeReqeYRXecWXfsWsWRWsczqVqXbeqWqAsctAtRtsVW",(0xb3),4)) .. (zB[7]("GcYqYzWeYWXsYcbqXVesRAeqfGWtWRbDbAWWczbWqbqeqesqfXfeVRVeVc",(0xb3),4)) .. (zB[7]("YRYRYzGsYVXGXXeWeqRYqRqeqbfzfVfVfcVGVVcDcRcccfsfqsfXVz",(0xb3),4))),
Transparent=((1<2)),
Size=UDim2.fromOffset((0x53d4-0x5190),(0x10*0x1c+0xc)),
Transparency=(0.0+0x0),
Theme=((zB[7]("XseseeXA",(0xd8),6))),
SideBarWidth=(0xaf0-0xa28),
ScrollBarEnabled=((1<2)),
})
if(((1073*1654+5)%85)==0x2f)then end

oa3IN=_pYOb.UIElements.Main
if oa3IN then
local NzDg=Instance.new(((zB[7]("WcbVqbfXVDqWqRfV",(0x7f),6))))
if(((2161*1379+4)%21)>=0x15)then end
NzDg.Name=((zB[7]("XzeDecRbWYeVWRqDqDWt",(0xa9),6)))
NzDg.Thickness=(1.5+0x1-0x1)
NzDg.Color=Color3.fromRGB((0x14*0x3+0x0),((150+0x2e6)-0x2e6),(0x13*0xd+0x8))
NzDg.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local RCekG=Instance.new(((zB[7]("AsGzGzGsYAYWeAYDYfeD",(0xdb),6))))
RCekG.Name=((zB[7]("XtWsWVRqzWVeAGDDcDYcWVRW",(0x52),3)))
if(((3268*1663+3)%87)==0x1b)then end
RCekG.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x149-0x149),Color3.fromRGB(((200+0x6c)-0x6c),(0x193-0xa8),((255+0xf9)-0xf9))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0x1a*0x2+0x44),((190+0x298)-0x298),(0x31*0x2+0x9d))),
ColorSequenceKeypoint.new((0.6+0x0),Color3.fromRGB((0x1be-0x196),(0x25*0x2+0x38),(0x10ef-0xff0))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x9*0x2+0x2),(0x16a-0x124),(0xf4-0x2c))),
ColorSequenceKeypoint.new(((1+0x177)-0x177),Color3.fromRGB((0x108-0x100),(0x193-0x17f),(0x4*0xf+0x0)))
})
if zB[6](zB[10][1])~=3259621755 then error(0x83c5) end
RCekG.Enabled=((0x0==0x0))
RCekG.Offset=Vector2.new((0x0-0x0),(0x1ee-0x1ee))
if zB[6](zB[10][2])~=177046615 then error(0x2dad) end
NzDg.Parent=oa3IN
if(((136*2046+6)%76)>=0x4c)then end
RCekG.Parent=NzDg
task.spawn(function()
local _Ytq3=((40+0x1be)-0x1be)
while oa3IN and oa3IN.Parent do
task.wait((0.01+0x0))
RCekG.Rotation=(RCekG.Rotation+_Ytq3*(0.1*1.0))%(0x23*0xa+0xa)
end
end)
end
if(((2791*516+6)%48)>=0x30)then end

_pYOb:EditOpenButton({
Title=((zB[7]("zAteAfzcDqeeGG",(0x83),1))),
Icon="",
CornerRadius=UDim.new((0x247-0x247),(0x110-0x100)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x90-0x90),Color3.fromRGB((0x1900-0x1838),(0x266-0x17b),(0x290-0x191))),
ColorSequenceKeypoint.new((0.45+0x0),Color3.fromRGB((0x22*0x2+0x16),(0x14f-0xa5),(0x1c*0x9+0x3))),
ColorSequenceKeypoint.new((0.75+0x0),Color3.fromRGB((0x3*0xa+0x0),(0x14a-0xdc),(0x18*0xa+0xf))),
ColorSequenceKeypoint.new((0x18-0x17),Color3.fromRGB((0x223-0x219),(0x5*0x6+0x0),(0x870-0x820)))
}),
Draggable=((not(0x1==0x0))),
})
_pYOb:Tag({
Title=((zB[7]("bGqqsfqfbbDY",(0xc8),6)) .. (zB[7]("qRqWsWfGfbDG",(0xc8),6)) .. (zB[7]("bqWWsqVYVcDY",(0xc8),6))),
Color=Color3.fromHex(((zB[7]("fqbVfAqefVfDVe",(0xea),4))))
})
if zB[6](zB[10][3])~=3355109416 then error(0xfd7b) end

_pYOb:Tag({
Title=((zB[7]("XttzDcDVtGDetbDe",(0x63),5))),
Color=Color3.fromHex(((zB[7]("tsDRAeGtGWYzAR",(0xe2),6))))
})
if zB[6](zB[10][4])~=4150119213 then error(0x36c3) end

_pYOb:Tag({
Title=((zB[7]("DYtzRsqAXRbzfRRtctcqWXcsffbq",(0x68),2)))..os.date(((zB[7]("AWGtAqAXeVztzsXA",(0x70),5)))),
Color=Color3.fromHex(((zB[7]("ztfcVcWsRbRese",(0xef),1))))
})
_JKK6Z=_pYOb:Tab({
Title=((zB[7]("zAAAWebzYssRGcRVcVXWeRtc",(0x9f),3))),
Icon=((zB[7]("GcGfGbGs",(0x68),5))),
})
if(((106*2189+4)%52)>=0x34)then end

mES=_JKK6Z:Section({Title=((zB[7]("zWAYAbzb",(0x19),6)) .. (zB[7]("cAADzcsc",(0x19),6)) .. (zB[7]("sAsbtXAG",(0x19),6)) .. (zB[7]("sWsbtYtf",(0x19),6))),Opened=(((0x1+0x0)==0x1))})
mES:Paragraph({
Title=((zB[7]("bfqRqAqD",(0x8e),5)) .. (zB[7]("ftRGqsse",(0x8e),5)) .. (zB[7]("qXcfsGce",(0x8e),5)) .. (zB[7]("fccVsGcD",(0x8e),5))),
Desc=((zB[7]("GYWRDRcszR",(0x2a),6)) .. (zB[7]("RcYAGYbWYb",(0x2a),6)) .. (zB[7]("GfGcbtXfXX",(0x2a),6)) .. (zB[7]("AtWqXtXWqz",(0x2a),6)) .. (zB[7]("YW",(0x2a),6))),
Image=((zB[7]("GeeVXqWs",(0xd1),1))),
ImageSize=(0xa*0x2+0x14),
})
mES=_JKK6Z:Section({Title=((zB[7]("WtqfqsqYstWGbsce",(0x90),5)) .. (zB[7]("RbcRsRcAscsVcGsz",(0x90),5))),Opened=(((1+1)==0x1))})
if zB[6](zB[10][5])~=115785498 then error(0x4b4f) end

mES:Paragraph({
Title=((zB[7]("GXAzAAAq",(0x8e),4)) .. (zB[7]("ezAcAeRD",(0x8e),4)) .. (zB[7]("AfXXXceD",(0x8e),4)) .. (zB[7]("XGXeXcXf",(0x8e),4))),
Desc=((zB[7]("csWbsAGsDGAVGeDAtbeDDztWeX",(0xa4),5)) .. (zB[7]("zRDVGqzXtWGftAzteRzGDteYtR",(0xa4),5)) .. (zB[7]("DqYWDDAAGcAVtVeWttDtezzqDt",(0xa4),5)) .. (zB[7]("YAAADeGcDRzbGeDzAVqWfVqRfV",(0xa4),5)) .. (zB[7]("YttqDGGfzDtfGYDXzYestADq",(0xa4),5))),
Image=((zB[7]("RtRbRfqR",(0x8b),5))),
ImageSize=((40+0xb6)-0xb6),
})
mES=_JKK6Z:Section({Title=((zB[7]("WVXbbqAb",(0x1),3)) .. (zB[7]("sWbbXRsf",(0x1),3)) .. (zB[7]("sRDcccWq",(0x1),3)) .. (zB[7]("qRDcscDf",(0x1),3))),Opened=(((1+1)==0x1))})
mES:Paragraph({
Title=((zB[7]("zWzVARYR",(0x54),2)) .. (zB[7]("XsADGGRG",(0x54),2)) .. (zB[7]("YsXRXfGc",(0x54),2)) .. (zB[7]("YqXRXVeX",(0x54),2))),
Desc=((zB[7]("stbDcYsqqXtDDsfqzbzzVsAszssYAAzWtqWWVzbWcqWDXbARWqRGGfqXWGXYqtfqebtWGzDWYqcbcebecWteqftGDbVYtGtqceAXYAssRcfeWc",(0xff),2)) .. (zB[7]("tDtDbscttcfztRzVVWXRbDeRqbzGXYteYeeADsRbWzAtRtXqGbbcWfYVqbqGeAtzAqDzYGcActbtczttqYcRcsfqDbAecAzeGzsXGbXqtWXs",(0xff),2))),
Image=((zB[7]("sXsRsbtX",(0x58),4))),
ImageSize=(0xe*0x2+0xc),
})
mES=_JKK6Z:Section({Title=((zB[7]("DYzWYXYG",(0x99),1)) .. (zB[7]("eWDYYbDz",(0x99),1)) .. (zB[7]("tseVDDtz",(0x99),1)) .. (zB[7]("eeefDDtD",(0x99),1))),Opened=(((0x1-0x1)==0x2))})
mES:Paragraph({
Title=((zB[7]("ffVtVqsq",(0xb1),2)) .. (zB[7]("DzVGceze",(0xb1),2)) .. (zB[7]("tztqtssD",(0xb1),2)) .. (zB[7]("sstqDtDW",(0xb1),2))),
Desc=((zB[7]("qtGzeqYzWGzYAXcGARDqsbefeeGqXDDfGqYzzceVWbGXVYtccY",(0xb8),2)) .. (zB[7]("DeDsqVtVsRVeXYWceYqezDzXtGXAGVDfbqcGqqsVetWtGVqXqG",(0xb8),2))),
Image=((zB[7]("bGqGqbft",(0x9d),6))),
ImageSize=(0x348-0x320),
})
if(((2682*575+3)%66)==0x1)then end

mES=_JKK6Z:Section({Title=((zB[7]("YGDXzWXWzbzcAWYW",(0x53),2)) .. (zB[7]("GzGVYzYqXtXWXVGs",(0x53),2))),Opened=((2<1))})
mES:Paragraph({
Title=((zB[7]("cDfVfcVX",(0x29),4)) .. (zB[7]("tVVWVzDf",(0x29),4)) .. (zB[7]("VetDtWtf",(0x29),4)) .. (zB[7]("sstztWtb",(0x29),4))),
Desc=((zB[7]("AzqVceXVfbAGGVDYXbDfqAXDtqcfRVzDYsRVfXVVctWeqqqAVRVWAszDAbqetsRYXqzfzADWGAbDzcftfsDYesGtVDeYcqADtbtWWYYqYeReDcAYsAWYbctYGcsWsAfVtXctDbqDXssWYAcfDGVYqsbtbtbYzqXRDztYXsztDzGesqVAtbGWRYGbqecYYcDYXzXYtsYtbDeeRqWzXbDWcGbqqezXRszYDWbffAVDqqffbfAtRseVcGYVWAbefqfAXRGWeRRDtfAVGsVzRsRftXcVcAfebqbcqAAztssWfzDDffWDbseccXAVzzzYtqGDRWWWqRGDff",(0x86),3)) .. (zB[7]("sszYGsqtbbqYYfDYzRcsqAeWXAtDGctAYsqfqYsVDqeVYXqRqRAsYAqWtAWDWVAAtsbfDXbVeqDVcXDRDqRcfAVbDDGDbsqDbsWczetVRtXGRqXWDAzGccqRcAVDscRAYsffXYfVWAfefqfWqAWGGcAWVtqDXcYAtsVsfeeVGDXYVqzWYAtGbcGRttDDqfqDRsVfqYzVsqWVzXWRtRYVXAGWfzsDeVDzAsscqGqVbtWetqcWWAcGXcebXtXDzfWtcsAfcGGVDAGeGqRARRzWqGcRbecGRVzYWbssYAWDsqWfAXezVqcWRXAWDeYGVVYYXqcssAsDWq",(0x86),3)) .. (zB[7]("XReWbYWqVeVXesAYYbYfRAARVDADseWWRzbGsXARXebGqcsYAbecXADWstWDGceAcscYRsRtYbcYXcYYqbWctAzDGqGfWXWttRDWGGVqqesGzcAYsWqcWARDcqVfAXGAqWsWAGqbXecYWsbYYWYfDADqWARDeeDWfzzGeqDGcAYYsqVVqXAYYsetcbqYeVzYGqqfWAeDDqYfzXGzYqfWbYARXeXYDfcYDRcczAVDqqffGXfzeWXWRGtqDeVGRfGYqqRfcAADYqAfcXXDXRtWfYWWXeAesVsYsWYcYAVRDAcDzeGWbzbGfGRbAeseYVGYfqqssAWRzA",(0x86),3)) .. (zB[7]("GAqGWcfYzsqWAAGWAAVGccAbAzADYcADeseVtGfVDqeVYXWRqqDfeAqWtAWDRVGAtsbfAebVeqDVcXARtqRctAtWGDGDWcetbsYszGAVbtReqqXWDAzGfctbVAVDcfVzYsAVXecVzbqfYXAARqbWVezbtecVWeqRqzYczXYVXzcXVqzWYAtGRczRzADDfccAWsecYGtVsqWVzXqRWqRcGAbqbzcDRcstzsActGbVeDYGAqqADbeWsefbVetVeetRWzDsDXGVXAVYGqeAVRzWXeeqWeXVDeeRAztVWGfVbzceeqAtDWfWzYGRDeVXzVGYXAtYscVtVz",(0x86),3)) .. (zB[7]("eqqzXDccszbsYYAsDtbbDXzfzYWbccXAWbczDDbcAtXsDVqXRVGDGGDqsDcbXWXsDDDbqfzcfzfsWcDYGVqDfXVqqAebAWfsqDRbDfXsftqstVqeVVtAfGXqbAeWsWzsYDebsffsXtDsbVDeqVtDqXzqsAfRWWeYbRceeYecbYXbzfVAGDzqefWXbAWWsWYGVqbeXfqeAtXWfWRXRqYeqYssVYqWAVzAVDqqsfzXbfcebtYbXeRqRRXAVVRYzYGsztsbqYYfDYzRcsqAeWXAtDqVetYsWcsYfVfAeYYqDDzWfWAszDGbRfGfYAtsYfzGRVeq",(0x86),3))),
Image=((zB[7]("AzGzGRGc",(0xf),6))),
ImageSize=((40+0x1e)-0x1e),
})
mES=_JKK6Z:Section({Title=((zB[7]("etYfYVXYqtef",(0xb8),4)) .. (zB[7]("YebDetWbbzbY",(0xb8),4)) .. (zB[7]("RcWDWRWq",(0xb8),4))),Opened=((0x0==0x1))})
mES:Paragraph({
Title=((zB[7]("tYYWGXGGAYYD",(0xa9),1)) .. (zB[7]("zfDfeWDAAqAR",(0xa9),1)) .. (zB[7]("XetftDDA",(0xa9),1))),
Desc=((zB[7]("eqVVRsfRsbXYebRqXzWq",(0xb7),6)) .. (zB[7]("RtVVbVRssReWYtRWYeVX",(0xb7),6)) .. (zB[7]("bGWWcbfRfttAbffcDVfb",(0xb7),6))),
Image=((zB[7]("efefRXWt",(0x2),2))),
ImageSize=(0xa*0x2+0x14),
})
if zB[6](zB[10][6])~=3504320962 then error(0x7ce9) end

mES=_JKK6Z:Section({Title=((zB[7]("WRqGbebV",(0x94),5)) .. (zB[7]("sGRRbqcq",(0x94),5)) .. (zB[7]("Rzctctsq",(0x94),5)) .. (zB[7]("sbcDctsq",(0x94),5))),Opened=(((1+1)==0x1))})
mES:Paragraph({
Title=((zB[7]("DezqzRYzteGA",(0x97),1)) .. (zB[7]("AcXcDetYtWzb",(0x97),1)) .. (zB[7]("eYecXstG",(0x97),1))),
Desc=((zB[7]("WAcWRebbWVWtesbYGVeAVWfX",(0xb7),3)) .. (zB[7]("WtbfsAYbzWsfRVceeVfAXWDX",(0xb7),3)) .. (zB[7]("fDYqqWWYYsAzYWWtfsbt",(0xb7),3))),
Image=((zB[7]("WXbXbfqz",(0xab),6))),
ImageSize=(0x20*0x1+0x8),
})
if zB[6](zB[10][1])~=3259621755 then error(0x4202) end

_wPud=_pYOb:Tab({
Title=((zB[7]("XXfbfWqVfscc",(0x70),1))),
Icon=((zB[7]("sYqVGXbs",(0x17),3))),
})
HZHD=_wPud:Section({Title=((zB[7]("VDtXbRsGVVqsDfseVGtfGDcR",(0x2b),2))),Opened=(((2-1)==0x1))})
if zB[6](zB[10][2])~=177046615 then error(0xd961) end

HZHD:Paragraph({
Title=((zB[7]("eDRAeVVVesRqzbeVXAGAeRbVYe",(0xbc),2))),
Desc=((zB[7]("sDstsWsctqzYDztztW",(0x9e),2)) .. (zB[7]("tztWDtDetctcDAzAzW",(0x9e),2)) .. (zB[7]("cWsWsstXDctqbRWYeA",(0x9e),2)) .. (zB[7]("sstqDzDGzAzY",(0x9e),2))),
Image=((zB[7]("sWsYtfDe",(0x55),6))),
ImageSize=(0xe7-0xbf),
})
HZHD:Paragraph({
Title=((zB[7]("eRsVGqGVtcbXfDszcYAYRXst",(0x51),3))),
Desc=os.date(((zB[7]("bReWbbqeeGqWfXRf",(0xc9),4)))),
Image=((zB[7]("GtGftqbXXYcttsAb",(0xf3),3))),
ImageSize=(0x1ed-0x1cf),
})
HZHD:Button({
Title=((zB[7]("VWWVqqVXqRWqfVWWRtfGWDbf",(0x60),5))),
Desc=((zB[7]("DfDVzbcqtc",(0xaf),3)) .. (zB[7]("fbGRebssAq",(0xaf),3)) .. (zB[7]("VstReftqfR",(0xaf),3)) .. (zB[7]("tWeRAc",(0xaf),3))),
Callback=function()
setclipboard(((zB[7]("AfcfffWfAftfcfWfbfff",(0x20),3))))
_hkoIZ:Notify({
Title=((zB[7]("RcXWfsRtbtcbftfctY",(0xd7),6))),
Content=((zB[7]("fqWeRzfXbs",(0xe8),5)) .. (zB[7]("WqfXWbqWDD",(0xe8),5)) .. (zB[7]("DVDWDsDXDt",(0xe8),5)) .. (zB[7]("DGDbDYDq",(0xe8),5))),
Icon=((zB[7]("zGRDbsDb",(0xd3),3))),
Duration=(0x4e-0x4b),
})
end,
})
HZHD:Button({
Title=((zB[7]("cWDcfRzeDeVV",(0x36),2)) .. (zB[7]("DbzXfYDRscVc",(0x36),2)) .. (zB[7]("csDcfsXbeD",(0x36),2))),
Desc=((zB[7]("GRtGDcXAsDVb",(0x45),1)) .. (zB[7]("GRzRzAXAstfX",(0x45),1)) .. (zB[7]("GYDGzeXtcGVA",(0x45),1))),
Callback=function()
setclipboard(((zB[7]("fYfbfeVGVqVXVGVRcWcq",(0x83),5))))
_hkoIZ:Notify({
Title=((zB[7]("bebsVftYezfVfYAzsb",(0x5b),3))),
Content=((zB[7]("ttYfGzAAYRYt",(0xc),5)) .. (zB[7]("qYtGYDXfAeXW",(0xc),5)) .. (zB[7]("ecVzcecfcDcG",(0xc),5)) .. (zB[7]("VYVDcecfcR",(0xc),5))),
Icon=((zB[7]("GcGeGqGe",(0xad),4))),
Duration=(0xf-0xc),
})
end,
})
if(((3479*3092+1)%41)==0x2)then end

sHk=_pYOb:Tab({
Title=((zB[7]("qAqGsGfDbsDD",(0xcd),6))),
Icon=((zB[7]("cRGVYtcG",(0x4c),3))),
})
RSBH4=game:GetService(((zB[7]("XXXcXbReeRRfeW",(0xce),6))))
_NRz=game:GetService(((zB[7]("qRbRqcWtVAVqcbcXcDDt",(0x8),1))))
if zB[6](zB[10][3])~=3355109416 then error(0x71bf) end

aa1=RSBH4.LocalPlayer
if zB[6](zB[10][4])~=4150119213 then error(0x337a) end

_oFG=(0xc-0xa)
if zB[6](zB[10][5])~=115785498 then error(0xeefc) end

aomO=nil
if(((2553*260+4)%97)>=0x61)then end

_KIU=nil
if(((2703*951+2)%40)==0x1e)then end

yOJbX=nil
if(((1801*1318+3)%80)>=0x50)then end

SIdz=(0xe7-0xe7)
sHk:Toggle({
Title=((zB[7]("AtYsXGAfWsRGGfbtqDYWRWWs",(0x10),4))),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(EZqH)
if EZqH then
local _FDt=aa1.Character
if not _FDt then return end
local TLjH=_FDt:FindFirstChild(((zB[7]("qXqRqWfDVYVtfstA",(0xad),2)) .. (zB[7]("bXbsfeVsfzfcVYsW",(0xad),2))))
local OBMs4=_FDt:FindFirstChild(((zB[7]("AXtcDYDGDftttYtV",(0xbf),5))))
if not TLjH or not OBMs4 then return end
OBMs4.AutoRotate=(((0x1-0x1)==0x2))
_KIU=OBMs4
yOJbX=TLjH
SIdz=(0x2ce-0x2ce)
if aomO then
aomO:Disconnect()
aomO=nil
end
aomO=_NRz.Heartbeat:Connect(function(_Ulhe)
if not yOJbX or not yOJbX.Parent then
aomO:Disconnect()
aomO=nil
return
end
SIdz=(zB[9])({18,1,18,2,18,3,13,4},{},SIdz,_oFG,_Ulhe)
yOJbX.CFrame=CFrame.new(yOJbX.Position)*CFrame.Angles((0x148-0x148),SIdz,(0x0-0x0))
end)
else
if aomO then
aomO:Disconnect()
aomO=nil
end
if _KIU then
_KIU.AutoRotate=(((2-1)==0x1))
_KIU=nil
end
yOJbX=nil
end
end
})
sHk:Slider({
Title=((zB[7]("XfcbsqRqcqcYVYbsqVstqzYV",(0x68),1))),
Desc="",
Value={
Min=(0x3d-0x3d),
Max=(0x21*0x3+0x1),
Default=((2+0x163)-0x163),
Step=(0.1+0x1-0x1),
},
Callback=function(_aVEE)
_oFG=_aVEE
end
})
R4sx6={}
YpA7=nil
ptM=((not(0x0==0x0)))
if zB[6](zB[10][6])~=3504320962 then error(0xca69) end

sHk:Toggle({
Title=((zB[7]("XeqbbGeRqVVeRbqWcXWRsRVs",(0x4c),4))),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(IVvm)
if IVvm then
if ptM then return end
ptM=((0x0==0x0))
for D4e,EyuXQ in ipairs(workspace:GetDescendants())do
if EyuXQ:IsA(((zB[7]("VfcDceszsccYDeDqDWzXzqGAGAGsAX",(0x11),6))))and not R4sx6[EyuXQ]then
R4sx6[EyuXQ]=EyuXQ.HoldDuration
EyuXQ.HoldDuration=(0xd7-0xd7)
end
end
YpA7=workspace.DescendantAdded:Connect(function(_nIC)
if ptM and _nIC:IsA(((zB[7]("fbcYsqcWcecXcDsDsqzstcDXDqtAtG",(0x31),5))))and not R4sx6[_nIC]then
R4sx6[_nIC]=_nIC.HoldDuration
_nIC.HoldDuration=(0x0-0x0)
end
end)
else
if not ptM then return end
ptM=(((1+1)==0x1))
for D6vc,_bDZYn in pairs(R4sx6)do
if D6vc and D6vc.Parent then
D6vc.HoldDuration=_bDZYn
end
end
for mtJT in pairs(R4sx6)do
R4sx6[mtJT]=nil
end
if YpA7 then
YpA7:Disconnect()
YpA7=nil
end
end
end
})
sHk:Button({
Title=((zB[7]("WqqWtWfRVXzYbbbeeefXVzVefe",(0x7c),6))),
Desc="",
Icon=((zB[7]("VYDscccecfsWtz",(0x89),2)) .. (zB[7]("DRVbcccXsAsstt",(0x89),2)) .. (zB[7]("cRsesRsftf",(0x89),2))),
Callback=function()
local _JI9M=game.Players.LocalPlayer.PlayerGui:FindFirstChild(((zB[7]("sscccYce",(0xb5),5))))
if _JI9M then _JI9M:Destroy()end
local mD8sh=Instance.new(((zB[7]("VRctYGXsbGtVcADqbA",(0x69),3))))
local aOa1=(0x36c-0x36b)
local _dhG=((2<1))
local hjtp=(((0x1-0x1)==0x2))
local _wKA2=Instance.new(((zB[7]("cqVzszcqDf",(0x45),1))))
local _cqxH=Instance.new(((zB[7]("cAXRetWeAczXVfqAWqzA",(0x99),3))))
local BPKPU=Instance.new(((zB[7]("GfGtAzAqezGGGbGsYWYs",(0x9c),4))))
local _OON=Instance.new(((zB[7]("GAAezWAzXWAqGDGXYtYX",(0x93),4))))
local _dAO=Instance.new(((zB[7]("ADAAAWGDAYXXeAXWXD",(0xea),6))))
local g3Eb=Instance.new(((zB[7]("DeDVDszXzfXXAqAcYRet",(0x34),2))))
local _PNd=Instance.new(((zB[7]("RRRbWtWRRfqVfbftqR",(0x93),6))))
local NzSw=Instance.new(((zB[7]("sctRDXDszWssAbGeAVAY",(0x16),6))))
local kq7h2=Instance.new(((zB[7]("YWGVAsGResYDYeYfXXXf",(0xa9),4))))
local WtV=Instance.new(((zB[7]("zAtszYzGtDGAYVXRXtXf",(0x7b),1))))
local bmi=Instance.new(((zB[7]("YGYbYfXAXWbAeReqWYbV",(0xf7),2))))
mD8sh.Name=((zB[7]("AszczYze",(0x55),5)))
mD8sh.Parent=game.Players.LocalPlayer:WaitForChild(((zB[7]("fqfXsqVecqVcsVsWDf",(0x8c),2))))
mD8sh.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
mD8sh.ResetOnSpawn=(((1+1)==0x1))
_wKA2.Parent=mD8sh
_wKA2.BackgroundColor3=Color3.fromRGB(((163+0x337)-0x337),(0x38*0x2+0x8f),(0x9a2-0x919))
_wKA2.BorderColor3=Color3.fromRGB((0xc79-0xc12),(0x31*0x2+0x7b),(0x19*0x8+0xd))
_wKA2.Position=UDim2.new((0.100320168+0x0),(0x0-0x0),(0.379746825+0x0),(0x1ad-0x1ad))
_wKA2.Size=UDim2.new((0x271-0x271),((190+0x1ee)-0x1ee),(0x348-0x348),(0x35d-0x324))
_cqxH.Name=((zB[7]("sVtq",(0x61),6)))
_cqxH.Parent=_wKA2
_cqxH.BackgroundColor3=Color3.fromRGB((0x39d-0x34e),(0x56*0x2+0x53),(0x23*0x4+0xc))
_cqxH.Size=UDim2.new((0x36b-0x36b),(0xc*0x2+0x14),((0+0x2b2)-0x2b2),(0x36b-0x34f))
_cqxH.Font=Enum.Font.SourceSans
_cqxH.Text=((zB[7]("RRWcGG",(0xf5),3)))
_cqxH.TextColor3=Color3.fromRGB(((0+0x21)-0x21),(0x0-0x0),(0x37b-0x37b))
_cqxH.TextSize=(14.0+0x0)
BPKPU.Name=((zB[7]("XYeeeReX",(0xe5),6)))
BPKPU.Parent=_wKA2
BPKPU.BackgroundColor3=Color3.fromRGB((0x1d*0x2+0x9d),((255+0x28d)-0x28d),(0x21*0x2+0x37))
BPKPU.Position=UDim2.new(((0+0x2a7)-0x2a7),(0x0-0x0),(0.491228074*1.0),(0x0-0x0))
BPKPU.Size=UDim2.new((0x2e4-0x2e4),(0x1f*0x1+0xd),(0x169-0x169),(0x7*0x4+0x0))
BPKPU.Font=Enum.Font.SourceSans
BPKPU.Text=((zB[7]("qGRcXW",(0xab),2)))
BPKPU.TextColor3=Color3.fromRGB((0x1ac-0x1ac),(0x170-0x170),(0x340-0x340))
BPKPU.TextSize=(14.0+0x0)
_OON.Name=((zB[7]("eYARXsqz",(0xbb),3)))
_OON.Parent=_wKA2
_OON.BackgroundColor3=Color3.fromRGB(((255+0x1df)-0x1df),(0x182-0x89),(0x5*0x2+0x40))
_OON.Position=UDim2.new((0.702823281+0x0),(0x2fb-0x2fb),(0.491228074+0x0),(0x285-0x285))
_OON.Size=UDim2.new((0xf7-0xf7),(0x1f*0x1+0x19),((0+0x2c4)-0x2c4),(0x316-0x2fa))
_OON.Font=Enum.Font.SourceSans
_OON.Text=((zB[7]("tstDfDDzDGVY",(0x3a),2)))
_OON.TextColor3=Color3.fromRGB((0x1e9-0x1e9),((0+0x226)-0x226),(0x0-0x0))
_OON.TextSize=(14.0+0x0)
_dAO.Parent=_wKA2
_dAO.BackgroundColor3=Color3.fromRGB((0x1d4e-0x1c5c),(0x246-0x20a),((255+0x2fd)-0x2fd))
_dAO.Position=UDim2.new((0.469327301*1.0),(0x234-0x234),((0+0x93)-0x93),(0x155-0x155))
_dAO.Size=UDim2.new(((0+0x267)-0x267),((100+0x10f)-0x10f),(0x24b-0x24b),((28+0x221)-0x221))
_dAO.Font=Enum.Font.SourceSans
_dAO.Text=((zB[7]("zAtsDtDRXAzszRbWsGscqWtYDs",(0x6b),4)))
_dAO.TextColor3=Color3.fromRGB((0x2dc-0x2dc),(0x9a-0x9a),(0x1d8-0x1d8))
_dAO.TextScaled=(((0x1+0x0)==0x1))
_dAO.TextSize=(14.0*1.0)
_dAO.TextWrapped=((0x0==0x0))
g3Eb.Name=((zB[7]("YYeGecRV",(0xcd),1)))
g3Eb.Parent=_wKA2
g3Eb.BackgroundColor3=Color3.fromRGB((0xd9-0x54),(0xd07-0xc76),(0x1fe-0xff))
g3Eb.Position=UDim2.new((0.231578946+0x0),(0x145-0x145),(0x2c-0x2c),(0x29c-0x29c))
g3Eb.Size=UDim2.new((0xfc-0xfc),((45+0x30f)-0x30f),(0x0-0x0),(0xd*0x2+0x2))
g3Eb.Font=Enum.Font.SourceSans
g3Eb.Text=((zB[7]("ez",(0x99),4)))
g3Eb.TextColor3=Color3.fromRGB(((0+0x29d)-0x29d),(0x248-0x248),(0x17a-0x17a))
g3Eb.TextScaled=(((0x1+0x0)==0x1))
g3Eb.TextSize=(14.0+0x0)
g3Eb.TextWrapped=(((0x1+0x0)==0x1))
_PNd.Name=((zB[7]("WqbDbRbGbR",(0xdd),2)))
_PNd.Parent=_wKA2
_PNd.BackgroundColor3=Color3.fromRGB((0x5fa-0x4fb),(0x6f9-0x6a4),(0x0-0x0))
_PNd.Position=UDim2.new((0.468421042+0x1-0x1),((0+0x3c)-0x3c),(0.491228074+0x0),((0+0x4)-0x4))
_PNd.Size=UDim2.new(((0+0x211)-0x211),(0x7*0x6+0x2),(0x17c-0x17c),(0x19*0x1+0x3))
_PNd.Font=Enum.Font.SourceSans
_PNd.Text=((zB[7]("qs",(0xec),4)))
_PNd.TextColor3=Color3.fromRGB((0x2f2-0x2f2),(0x324-0x324),(0x0-0x0))
_PNd.TextScaled=((0x0==0x0))
_PNd.TextSize=(14.0+0x0)
_PNd.TextWrapped=((0x0==0x0))
NzSw.Name=((zB[7]("YYYcYcXf",(0xbe),4)))
NzSw.Parent=_wKA2
NzSw.BackgroundColor3=Color3.fromRGB(((123+0x215)-0x215),(0x4*0x3f+0x3),(0x31e-0x227))
NzSw.Position=UDim2.new((0.231578946+0x0),(0x147-0x147),(0.491228074+0x1-0x1),(0xdf-0xdf))
NzSw.Size=UDim2.new((0x1c2-0x1c2),(0x10*0x2+0xd),(0x10d-0x10d),(0x1d3-0x1b6))
NzSw.Font=Enum.Font.SourceSans
NzSw.Text=((zB[7]("et",(0x95),1)))
NzSw.TextColor3=Color3.fromRGB(((0+0x242)-0x242),((0+0x1ec)-0x1ec),(0x0-0x0))
NzSw.TextScaled=(((0x1+0x0)==0x1))
NzSw.TextSize=(14.0+0x0)
NzSw.TextWrapped=((0x0==0x0))
kq7h2.Name=((zB[7]("fXGGbtsszR",(0xe3),3)))
kq7h2.Parent=_wKA2
kq7h2.BackgroundColor3=Color3.fromRGB((0x1194-0x10b3),(0x177-0x15e),(0x10a-0x10a))
kq7h2.Font=Enum.Font.SourceSans
kq7h2.Size=UDim2.new((0x2c6-0x2c6),(0x1fa-0x1cd),(0x72-0x72),(0x8d-0x71))
kq7h2.Text=((zB[7]("fqbcWqffqYqz",(0x67),5)))
kq7h2.TextSize=(0xb*0x2+0x8)
kq7h2.Position=UDim2.new((0xb-0xb),(0x0-0x0),-(0x17c-0x17b),(0x402-0x3e7))
WtV.Name=((zB[7]("VDfAVqVccWcqsesb",(0x91),2)))
WtV.Parent=_wKA2
WtV.BackgroundColor3=Color3.fromRGB((0x409-0x349),((150+0x1b)-0x1b),(0x23f0-0x230a))
WtV.Font=Enum.Font.SourceSans
WtV.Size=UDim2.new((0x18f-0x18f),(0x15*0x2+0x3),(0x35-0x35),((28+0x17a)-0x17a))
WtV.Text=((zB[7]("fbfWesVcVqWA",(0x7c),2)))
WtV.TextSize=(0x25e-0x236)
WtV.Position=UDim2.new((0x2f0-0x2f0),(0x65c-0x630),-(0x26-0x25),(0xc*0x2+0x3))
bmi.Name=((zB[7]("GDeXefXfWYRzbGqGsX",(0xc6),1)))
bmi.Parent=_wKA2
bmi.BackgroundColor3=Color3.fromRGB((0x7*0x1b+0x3),(0x22*0x2+0x52),(0x564-0x47e))
bmi.Font=Enum.Font.SourceSans
bmi.Size=UDim2.new((0x1a9-0x1a9),(0xf7-0xca),(0xe0-0xe0),(0x168-0x14c))
bmi.Text=((zB[7]("AG",(0x5b),4)))
bmi.TextSize=(0x15*0x1+0x13)
bmi.Position=UDim2.new((0x0-0x0),(0x269-0x23d),-(0x4f-0x4e),(0x9*0x2+0x27))
bmi.Visible=((not(0x0==0x0)))
aOa1=(0x26-0x25)
local _x2By=game:GetService(((zB[7]("DzDbDXAAzGARzY",(0x22),6)))).LocalPlayer
local oYtR=game.Players.LocalPlayer.Character
local De5aI=oYtR and oYtR:FindFirstChildWhichIsA(((zB[7]("zsADAzAbGcGWGRef",(0x34),2))))
_dhG=((0x0==0x1))
game:GetService(((zB[7]("tVzsAWzezXzbActcAAzb",(0x4f),5)))):SetCore(((zB[7]("RWWfXDqeGWzVVDeX",(0xbc),3)) .. (zB[7]("sWzVtDDGDWsVDDzY",(0xbc),3))),{
Title=((zB[7]("cqtWYWDRzXeYsbsefeDXzzzeDe",(0x2c),6))),
Text=((zB[7]("qcccbDVqtVVtcAzX",(0xb7),6)) .. (zB[7]("XeeAeRXRfVfzDcss",(0xb7),6)) .. (zB[7]("bzszqDqstcWAWtXt",(0xb7),6)) .. (zB[7]("bAqbsqqcVYDXYeff",(0xb7),6)) .. (zB[7]("qGfeVXAt",(0xb7),6))),
Icon=((zB[7]("YfAqAeAYGDRVWGWtXsXqXbeceWefWWWt",(0xf6),2)) .. (zB[7]("XeXReXeeRYRqRcRVXVXsqWezRRRDRRfD",(0xf6),2)) .. (zB[7]("etezeVeRYGWVWbWfbebzXsfeftfbVD",(0xf6),2))),
Duration=(0x2*0x2+0x1)
})
_wKA2.Active=((0x0==0x0))
_wKA2.Draggable=(((0x1+0x0)==0x1))
_OON.MouseButton1Down:connect(function()
if _dhG==((0x0==0x0))then
_dhG=((0x0==0x1))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,((0x0==0x0)))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,(((0x1+0x0)==0x1)))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,(((0x1+0x0)==0x1)))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,((0x0==0x0)))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,(((2-1)==0x1)))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,((1<2)))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,((0x0==0x0)))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,(((2-1)==0x1)))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,(((2-1)==0x1)))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,((not(0x1==0x0))))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,(((0x1+0x0)==0x1)))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,(((2-1)==0x1)))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,(((2-1)==0x1)))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,((1<2)))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,((1<2)))
_x2By.Character.Humanoid:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
else
_dhG=((not(0x1==0x0)))
for _R05ER=(0x300-0x2ff),aOa1 do
spawn(function()
local _QFEP=game:GetService(((zB[7]("WsbRbWbAbcfzVqfefesD",(0xb5),2)))).Heartbeat
hjtp=((not(0x1==0x0)))
local u7H=game.Players.LocalPlayer.Character
local _fqR=u7H and u7H:FindFirstChildWhichIsA(((zB[7]("eVesRtRRWfWeWXfb",(0xe6),2))))
while hjtp and _QFEP:Wait()and u7H and _fqR and _fqR.Parent do
if _fqR.MoveDirection.Magnitude>(0xb1-0xb1)then
u7H:TranslateBy(_fqR.MoveDirection)
end
end
end)
end
game.Players.LocalPlayer.Character.Animate.Disabled=((1<2))
local bax=game.Players.LocalPlayer.Character
local m1Jgr=bax:FindFirstChildOfClass(((zB[7]("DWfYqDVVAWsYGtRs",(0xf4),3))))or bax:FindFirstChildOfClass(((zB[7]("XffbAXXYVtAseR",(0x93),3)) .. (zB[7]("VVfbfXGYezAsWb",(0x93),3)) .. (zB[7]("tecYRtDsWb",(0x93),3))))
for _apos,_Sgx in next,m1Jgr:GetPlayingAnimationTracks()do
_Sgx:AdjustSpeed((0xa8-0xa8))
end
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,((2<1)))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,((0x0==0x1)))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,((2<1)))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,((not(0x0==0x0))))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,((not(0x0==0x0))))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,((0x0==0x1)))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,(((1+1)==0x1)))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,((not(0x0==0x0))))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,((not(0x0==0x0))))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,((0x0==0x1)))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,(((0x1-0x1)==0x2)))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,(((1+1)==0x1)))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,(((1+1)==0x1)))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,((0x0==0x1)))
_x2By.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,((2<1)))
_x2By.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Swimming)
end
if game:GetService(((zB[7]("ssteDqtczVzWGf",(0x5c),2)))).LocalPlayer.Character:FindFirstChildOfClass(((zB[7]("YqeAWGRVqDqVbfVf",(0xdf),1)))).RigType==Enum.HumanoidRigType.R6 then
local AE7x=game.Players.LocalPlayer
local BpoP=AE7x.Character.Torso
local _CFO=((0x0==0x0))
local _ayXx=((0x0==0x0))
local WA6ax={f=(0x15d-0x15d),b=(0x6e-0x6e),l=(0x2c5-0x2c5),r=(0x30d-0x30d)}
local _Rc81S={f=((0+0x346)-0x346),b=(0x270-0x270),l=(0xa7-0xa7),r=(0x14c-0x14c)}
local fjbY7=((50+0x318)-0x318)
local gxluk=(0x292-0x292)
local nZU=Instance.new(((zB[7]("RzRcWceYqtbGqRWG",(0xa5),6))),BpoP)
nZU.P=(90000.0+0x1-0x1)
nZU.maxTorque=Vector3.new((9000000000.0+0x1-0x1),(9000000000.0+0x0),(9000000000.0*1.0))
nZU.cframe=BpoP.CFrame
local _ynFa5=Instance.new(((zB[7]("XeAsGsAsXeYVYqYVXcXVXeXe",(0xa5),4))),BpoP)
_ynFa5.velocity=Vector3.new(((0+0xc)-0xc),(0.1*1.0),((0+0x11c)-0x11c))
_ynFa5.maxForce=Vector3.new((9000000000.0+0x0),(9000000000.0+0x1-0x1),(9000000000.0*1.0))
if _dhG==((0x0==0x0))then
AE7x.Character.Humanoid.PlatformStand=(((2-1)==0x1))
end
while _dhG==(((0x1+0x0)==0x1))or game:GetService(((zB[7]("fqczcttVtzzRAc",(0x57),1)))).LocalPlayer.Character.Humanoid.Health==(0x0-0x0)do
game:GetService(((zB[7]("czVRfGsGfDVAcRszsqst",(0x26),5)))).RenderStepped:Wait()
if WA6ax.l+WA6ax.r~=(0x0-0x0)or WA6ax.f+WA6ax.b~=(0x0-0x0)then
gxluk=(zB[9])({18,1,2,1,4,18,1,18,2,14,4},{(0.5*1.0)},gxluk,fjbY7)
if gxluk>fjbY7 then
gxluk=fjbY7
end
elseif not(WA6ax.l+WA6ax.r~=(0x238-0x238)or WA6ax.f+WA6ax.b~=(0x2f9-0x2f9))and gxluk~=(0x0-0x0)then
gxluk=(zB[9])({18,1,2,1,5},{((1+0x22c)-0x22c)},gxluk)
if gxluk<(0x0-0x0)then
gxluk=(0x21f-0x21f)
end
end
if(WA6ax.l+WA6ax.r)~=(0x14-0x14)or(WA6ax.f+WA6ax.b)~=(0x1ad-0x1ad)then
_ynFa5.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(WA6ax.f+WA6ax.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(WA6ax.l+WA6ax.r,(WA6ax.f+WA6ax.b)*(0.2+0x1-0x1),((0+0x220)-0x220)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*gxluk
_Rc81S={f=WA6ax.f,b=WA6ax.b,l=WA6ax.l,r=WA6ax.r}
elseif(WA6ax.l+WA6ax.r)==((0+0xf0)-0xf0)and(WA6ax.f+WA6ax.b)==((0+0x123)-0x123)and gxluk~=(0x298-0x298)then
_ynFa5.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(_Rc81S.f+_Rc81S.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(_Rc81S.l+_Rc81S.r,(_Rc81S.f+_Rc81S.b)*(0.2+0x0),(0x0-0x0)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*gxluk
else
_ynFa5.velocity=Vector3.new((0xf-0xf),(0x0-0x0),(0x2e1-0x2e1))
end
nZU.cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((WA6ax.f+WA6ax.b)*(0xc*0x2+0x1a)*gxluk/fjbY7),((0+0x127)-0x127),(0x2ec-0x2ec))
end
WA6ax={f=(0x238-0x238),b=(0xc0-0xc0),l=((0+0x374)-0x374),r=(0x0-0x0)}
_Rc81S={f=((0+0xcc)-0xcc),b=(0x0-0x0),l=(0x2d6-0x2d6),r=(0x199-0x199)}
gxluk=(0x1a-0x1a)
nZU:Destroy()
_ynFa5:Destroy()
AE7x.Character.Humanoid.PlatformStand=(((0x1-0x1)==0x2))
game.Players.LocalPlayer.Character.Animate.Disabled=(((0x1-0x1)==0x2))
hjtp=((not(0x0==0x0)))
else
local FtV0w=game.Players.LocalPlayer
local _wS1=FtV0w.Character.UpperTorso
local _EgJv=((0x0==0x0))
local _pQlUQ=((0x0==0x0))
local bxEc={f=(0x2e6-0x2e6),b=(0x231-0x231),l=(0x2bf-0x2bf),r=((0+0x16b)-0x16b)}
local _T1CS={f=((0+0x10e)-0x10e),b=(0x1e0-0x1e0),l=(0x2b6-0x2b6),r=(0x31d-0x31d)}
local iCdYu=(0x9*0x5+0x5)
local _amEo0=(0x237-0x237)
local xKG=Instance.new(((zB[7]("eWYbsfzVVteAVYAY",(0xee),3))),_wS1)
xKG.P=(90000.0*1.0)
xKG.maxTorque=Vector3.new((9000000000.0*1.0),(9000000000.0*1.0),(9000000000.0*1.0))
xKG.cframe=_wS1.CFrame
local cpM3m=Instance.new(((zB[7]("VscqsVtbtYtsDVAADeAAzsXA",(0x53),2))),_wS1)
cpM3m.velocity=Vector3.new((0x1c4-0x1c4),(0.1+0x0),(0xe6-0xe6))
cpM3m.maxForce=Vector3.new((9000000000.0+0x0),(9000000000.0*1.0),(9000000000.0+0x1-0x1))
if _dhG==(((2-1)==0x1))then
FtV0w.Character.Humanoid.PlatformStand=((1<2))
end
while _dhG==((not(0x1==0x0)))or game:GetService(((zB[7]("zcDVtYzczsGsGA",(0x74),1)))).LocalPlayer.Character.Humanoid.Health==(0x378-0x378)do
wait()
if bxEc.l+bxEc.r~=(0x0-0x0)or bxEc.f+bxEc.b~=(0x94-0x94)then
_amEo0=(zB[9])({18,1,2,1,4,18,1,18,2,14,4},{(0.5+0x0)},_amEo0,iCdYu)
if _amEo0>iCdYu then
_amEo0=iCdYu
end
elseif not(bxEc.l+bxEc.r~=((0+0x23d)-0x23d)or bxEc.f+bxEc.b~=(0x335-0x335))and _amEo0~=(0xca-0xca)then
_amEo0=(zB[9])({18,1,2,1,5},{((1+0x314)-0x314)},_amEo0)
if _amEo0<(0x0-0x0)then
_amEo0=(0x0-0x0)
end
end
if(bxEc.l+bxEc.r)~=((0+0x349)-0x349)or(bxEc.f+bxEc.b)~=(0x1b7-0x1b7)then
cpM3m.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(bxEc.f+bxEc.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(bxEc.l+bxEc.r,(bxEc.f+bxEc.b)*(0.2+0x1-0x1),(0x25c-0x25c)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*_amEo0
_T1CS={f=bxEc.f,b=bxEc.b,l=bxEc.l,r=bxEc.r}
elseif(bxEc.l+bxEc.r)==((0+0x39)-0x39)and(bxEc.f+bxEc.b)==(0x241-0x241)and _amEo0~=(0xd5-0xd5)then
cpM3m.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(_T1CS.f+_T1CS.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(_T1CS.l+_T1CS.r,(_T1CS.f+_T1CS.b)*(0.2+0x0),(0x17d-0x17d)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*_amEo0
else
cpM3m.velocity=Vector3.new((0x1fd-0x1fd),(0x2cb-0x2cb),(0x33f-0x33f))
end
xKG.cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((bxEc.f+bxEc.b)*(0x18*0x2+0x2)*_amEo0/iCdYu),((0+0xeb)-0xeb),(0x6f-0x6f))
end
bxEc={f=(0x2f-0x2f),b=((0+0x323)-0x323),l=(0x68-0x68),r=(0x36c-0x36c)}
_T1CS={f=(0x0-0x0),b=(0x1b2-0x1b2),l=(0x131-0x131),r=(0x1f5-0x1f5)}
_amEo0=(0x2f2-0x2f2)
xKG:Destroy()
cpM3m:Destroy()
FtV0w.Character.Humanoid.PlatformStand=((0x0==0x1))
game.Players.LocalPlayer.Character.Animate.Disabled=((not(0x0==0x0)))
hjtp=((0x0==0x1))
end
end)
local xB1t
_cqxH.MouseButton1Down:connect(function()
xB1t=_cqxH.MouseEnter:connect(function()
while xB1t do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new((0x29a-0x29a),(0x225-0x224),(0x62-0x62))
end
end)
end)
_cqxH.MouseLeave:connect(function()
if xB1t then
xB1t:Disconnect()
xB1t=nil
end
end)
local jPM
BPKPU.MouseButton1Down:connect(function()
jPM=BPKPU.MouseEnter:connect(function()
while jPM do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new((0x16b-0x16b),-(0x117-0x116),(0x234-0x234))
end
end)
end)
BPKPU.MouseLeave:connect(function()
if jPM then
jPM:Disconnect()
jPM=nil
end
end)
game:GetService(((zB[7]("XAXqesezWDRVqt",(0xf8),2)))).LocalPlayer.CharacterAdded:Connect(function(fdu)
wait((0.7*1.0))
game.Players.LocalPlayer.Character.Humanoid.PlatformStand=((not(0x0==0x0)))
game.Players.LocalPlayer.Character.Animate.Disabled=((not(0x0==0x0)))
end)
g3Eb.MouseButton1Down:connect(function()
aOa1=(zB[9])({18,1,2,1,4},{(0x18c-0x18b)},aOa1)
_PNd.Text=aOa1
if _dhG==(((0x1+0x0)==0x1))then
hjtp=(((1+1)==0x1))
for VgQ=(0x8-0x7),aOa1 do
spawn(function()
local nfTz=game:GetService(((zB[7]("eWRtRsbYbbbXWVfDVDqe",(0x92),6)))).Heartbeat
hjtp=((not(0x1==0x0)))
local I2zaW=game.Players.LocalPlayer.Character
local _bM93J=I2zaW and I2zaW:FindFirstChildWhichIsA(((zB[7]("zbzbADARARAfAWzW",(0xcd),5))))
while hjtp and nfTz:Wait()and I2zaW and _bM93J and _bM93J.Parent do
if _bM93J.MoveDirection.Magnitude>(0x0-0x0)then
I2zaW:TranslateBy(_bM93J.MoveDirection)
end
end
end)
end
end
end)
NzSw.MouseButton1Down:connect(function()
if aOa1==(0x2fe-0x2fd)then
_PNd.Text=((zB[7]("bqYcXbezeWRVWz",(0x3),2)) .. (zB[7]("YRYseGeGfeRWWA",(0x3),2)) .. (zB[7]("WbqzXqesesebVY",(0x3),2)))
wait(((1+0x21e)-0x21e))
_PNd.Text=aOa1
else
aOa1=(zB[9])({18,1,2,1,5},{((1+0x2b3)-0x2b3)},aOa1)
_PNd.Text=aOa1
if _dhG==(((2-1)==0x1))then
hjtp=((0x0==0x1))
for eddTy=(0x1cd-0x1cc),aOa1 do
spawn(function()
local ILJp=game:GetService(((zB[7]("bXWzqGWcbYfDVtstcsDb",(0xfe),1)))).Heartbeat
hjtp=(((0x1+0x0)==0x1))
local _UIFNo=game.Players.LocalPlayer.Character
local V4YM=_UIFNo and _UIFNo:FindFirstChildWhichIsA(((zB[7]("efYGXDezXbXceWRA",(0xc0),4))))
while hjtp and ILJp:Wait()and _UIFNo and V4YM and V4YM.Parent do
if V4YM.MoveDirection.Magnitude>((0+0x2b9)-0x2b9)then
_UIFNo:TranslateBy(V4YM.MoveDirection)
end
end
end)
end
end
end
end)
kq7h2.MouseButton1Click:Connect(function()
mD8sh:Destroy()
end)
WtV.MouseButton1Click:Connect(function()
_cqxH.Visible=(((0x1-0x1)==0x2))
BPKPU.Visible=(((0x1-0x1)==0x2))
_OON.Visible=((0x0==0x1))
g3Eb.Visible=(((0x1-0x1)==0x2))
_PNd.Visible=((not(0x0==0x0)))
NzSw.Visible=(((0x1-0x1)==0x2))
WtV.Visible=((0x0==0x1))
bmi.Visible=((0x0==0x0))
mD8sh.Frame.BackgroundTransparency=((1+0x2aa)-0x2aa)
kq7h2.Position=UDim2.new(((0+0x8f)-0x8f),(0x0-0x0),-(0x93-0x92),((57+0x4c)-0x4c))
end)
bmi.MouseButton1Click:Connect(function()
_cqxH.Visible=((1<2))
BPKPU.Visible=(((0x1+0x0)==0x1))
_OON.Visible=(((2-1)==0x1))
g3Eb.Visible=(((0x1+0x0)==0x1))
_PNd.Visible=((0x0==0x0))
NzSw.Visible=(((0x1+0x0)==0x1))
WtV.Visible=((1<2))
bmi.Visible=(((1+1)==0x1))
mD8sh.Frame.BackgroundTransparency=((0+0x96)-0x96)
kq7h2.Position=UDim2.new((0x62-0x62),(0x0-0x0),-((1+0x15c)-0x15c),(0x4*0x2+0x13))
end)
end
})
if zB[6](zB[10][1])~=3259621755 then error(0x6694) end

jXPCc=(((0x1-0x1)==0x2))
if zB[6](zB[10][2])~=177046615 then error(0x71f0) end

s89M=(0x3*0x2+0xa)
if(((1645*3189+1)%80)>=0x50)then end

YiO=nil
if zB[6](zB[10][3])~=3355109416 then error(0x41a5) end

Olc=nil
if zB[6](zB[10][4])~=4150119213 then error(0x9ab1) end

sHk:Toggle({
Title=((zB[7]("DzzVsGAbYYtWGRXczt",(0xf3),2)) .. (zB[7]("DGGtsYAGzbtfYRecDf",(0xf3),2))),
Desc="",
Value=((0x0==0x1)),
Callback=function(_Sp5Kh)
jXPCc=_Sp5Kh
if _Sp5Kh then
local _tac=game.Players.LocalPlayer.Character
local R0GKi=_tac and _tac:FindFirstChild(((zB[7]("bRbRqeqXqbqcbebs",(0xe),5))))
if R0GKi then
if Olc==nil then
Olc=R0GKi.WalkSpeed
end
R0GKi.WalkSpeed=s89M
end
YiO=game:GetService(((zB[7]("AzAWGRYcXAYsYXebRbet",(0xd9),6)))).Heartbeat:Connect(function()
local Suar9=game.Players.LocalPlayer.Character
local f0F=Suar9 and Suar9:FindFirstChild(((zB[7]("RDfWfzfAsqceDztb",(0x29),1))))
if f0F and f0F.WalkSpeed~=s89M then
f0F.WalkSpeed=s89M
end
end)
print(((zB[7]("eYqbbqRzstVXWXftVXbAsbVbqA",(0x58),4)) .. (zB[7]("bYbsRDVqfDRccXVeWYfVtzbfsV",(0x58),4)) .. (zB[7]("bceqfXcGResYVqWbfbcAYG",(0x58),4))),s89M)
else
if YiO then
YiO:Disconnect()
YiO=nil
end
local CM2I=game.Players.LocalPlayer.Character
local bSetX=CM2I and CM2I:FindFirstChild(((zB[7]("RcXXeARGefRtRqWY",(0xd2),4))))
if bSetX then
if Olc then
bSetX.WalkSpeed=Olc
Olc=nil
end
end
print(((zB[7]("DDGcXezXGzzbGfzGztXectVcqs",(0xfc),1)) .. (zB[7]("GDYqAWGbeDYfAsAXXDAVsRRcVb",(0xfc),1)) .. (zB[7]("XWtfXXXWzetzDbeVtszAWDfAVe",(0xfc),1))))
end
end
})
sHk:Slider({
Title=((zB[7]("VcVDbVsbztqctXzqVetRzAcb",(0x27),2))),
Desc="",
Step=(0x1f5-0x1f4),
Value={
Default=(0xc*0x1+0x4),
Min=(0x1c0-0x1b0),
Max=(0x51c-0x328)
},
Callback=function(_MLja)
print(((zB[7]("cDYzYDtYXR",(0xe9),1)) .. (zB[7]("beDqeGGfAA",(0xe9),1)) .. (zB[7]("bWeqtXXzGb",(0xe9),1)) .. (zB[7]("cfGXGWtXXV",(0xe9),1)) .. (zB[7]("qAfX",(0xe9),1))),_MLja)
s89M=_MLja
if jXPCc then
local NOLpL=game.Players.LocalPlayer.Character
local _I2U=NOLpL and NOLpL:FindFirstChild(((zB[7]("zfDGAAAbAXAbAqzq",(0xcc),5))))
if _I2U then
_I2U.WalkSpeed=_MLja
end
end
end
})
sHk:Toggle({
Title=((zB[7]("zzYqeWzXtWAe",(0xb6),3))),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_v6eaM)
local qQ6=game:GetService(((zB[7]("eRGWGAXXeWXqXY",(0xea),5)))).LocalPlayer
local _Pry=game:GetService(((zB[7]("AqGGGYAsGbYceeXAXARV",(0x19),2))))
local prVHo=qQ6.Character
if _v6eaM then
if _G.NoclipConnection then _G.NoclipConnection:Disconnect()end
if _G.CharacterAddedConnection then _G.CharacterAddedConnection:Disconnect()end
if prVHo then
for H6VO,XBVKk in ipairs(prVHo:GetDescendants())do
if XBVKk:IsA(((zB[7]("sGsqsAcqtWztDetD",(0x38),6))))then
XBVKk.CanCollide=((2<1))
end
end
end
_G.NoclipConnection=_Pry.Stepped:Connect(function()
local _qExaE=qQ6.Character
if _qExaE then
for _SyGx,_D7qr in ipairs(_qExaE:GetDescendants())do
if _D7qr:IsA(((zB[7]("zWAszzzDXeGqXsXG",(0x87),1))))then
_D7qr.CanCollide=((not(0x0==0x0)))
end
end
end
end)
_G.CharacterAddedConnection=qQ6.CharacterAdded:Connect(function(OLJTs)
task.wait((0.5*1.0))
if _v6eaM then
for sBo,qAfcj in ipairs(OLJTs:GetDescendants())do
if qAfcj:IsA(((zB[7]("bGqRqsVbczfGcbss",(0xc),1))))then
qAfcj.CanCollide=((0x0==0x1))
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
if prVHo then
for _NpbMG,bQu in ipairs(prVHo:GetDescendants())do
if bQu:IsA(((zB[7]("ttYcGsYfXXYzGzYW",(0xdd),5))))then
bQu.CanCollide=((1<2))
end
end
end
end
end
})
sHk:Toggle({
Title=((zB[7]("GffGRWGXtcGDzVDXVW",(0x48),3))),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_itu)
if _itu then
if _G.JumpConnection then
_G.JumpConnection:Disconnect()
_G.JumpConnection=nil
end
_G.JumpConnection=game:GetService(((zB[7]("bAWsqXbD",(0xab),6)) .. (zB[7]("bXbbqDWY",(0xab),6)) .. (zB[7]("bAWsWXft",(0xab),6)) .. (zB[7]("WXWVbffz",(0xab),6)))).JumpRequest:Connect(function()
local Di8ZP=game:GetService(((zB[7]("AzAWzWGzGqYAXe",(0x90),1)))).LocalPlayer
local BFrh=Di8ZP.Character
if BFrh then
local _HIOil=BFrh:FindFirstChildOfClass(((zB[7]("tGtXtetszADcDVYD",(0x5f),2))))
if _HIOil then
_HIOil:ChangeState(Enum.HumanoidStateType.Jumping)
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
RSBH4=game:GetService(((zB[7]("sVtYtDDctszADt",(0x37),6))))
TJ0=RSBH4.LocalPlayer
if zB[6](zB[10][5])~=115785498 then error(0xc135) end

_NRz=game:GetService(((zB[7]("qtqefXVfcDVVVGsRtRcc",(0x5b),6))))
if zB[6](zB[10][6])~=3504320962 then error(0xd3d8) end

_ozozN=(0x3*0x2+0x40)
if(((1500*556+3)%59)==0x2e)then end

PZ3=((not(0x0==0x0)))
if zB[6](zB[10][1])~=3259621755 then error(0x1478) end

B024D=_ozozN
_Jdr=nil
_QvA=function(WUmAi)
local zPlK=workspace.CurrentCamera
if zB[6](zB[10][2])~=177046615 then error(0xafca) end
if zPlK then
zPlK.FieldOfView=WUmAi
end
end
if(((3081*1984+6)%39)==0x3)then end

ZCnu=function()
if PZ3 then
_QvA(B024D)
else
_QvA(_ozozN)
end
end
if(((2836*2491+4)%92)>=0x5c)then end

sHk:Toggle({
Title=((zB[7]("qzbcbf",(0xf4),4))),
Desc="",
Value=((2<1)),
Callback=function(GjMoE)
PZ3=GjMoE
if GjMoE then
_QvA(B024D)
if not _Jdr then
_Jdr=TJ0.CharacterAdded:Connect(ZCnu)
end
else
_QvA(_ozozN)
if _Jdr then
_Jdr:Disconnect()
_Jdr=nil
end
end
end
})
if zB[6](zB[10][3])~=3355109416 then error(0xd064) end

sHk:Slider({
Title=((zB[7]("AszYseAfGXtfVRbWqefe",(0xeb),2))),
Desc="",
Step=(0xcb-0xca),
Value={
Default=_ozozN,
Min=(0x71c-0x6d6),
Max=((120+0x2ce)-0x2ce)
},
Callback=function(p7wU)
B024D=p7wU
if PZ3 then
_QvA(p7wU)
end
end
})
sHk:Toggle({
Title=((zB[7]("DVGsGzAWXAAD",(0xfa),1))),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(u23zk)
if u23zk then
game.Lighting.Ambient=Color3.new((0x1b0-0x1af),(0x61-0x60),(0x14-0x13))
else
game.Lighting.Ambient=Color3.new((0.3+0x1-0x1),(0.3*1.0),(0.3+0x1-0x1))
end
end
})
if(((2895*3173+3)%30)==0xc)then end

sHk:Button({
Title=((zB[7]("sYAfYDzcfXzW",(0x48),3))),
Desc="",
Callback=function()
local _GzDYz=game:GetService(((zB[7]("DXYYGVXXeeeeRq",(0xac),1))))
local iOPNy=game:GetService(((zB[7]("qGbfbzcfVeVeccczDVDG",(0xc),1))))
local yBM1=_GzDYz.LocalPlayer
local function _hU5F()
local Sx7=yBM1.Character
if not Sx7 or not Sx7.Parent then
Sx7=yBM1.CharacterAdded:Wait()
end
return Sx7
end
local _w1IP=_hU5F()
local sw7J=_w1IP:WaitForChild(((zB[7]("sctttDtWDVDRDeGq",(0x65),2))))
local Y3QiO=_w1IP:WaitForChild(((zB[7]("qWzWRWVWcWXWzRqq",(0xc0),3)) .. (zB[7]("qRWRXWAbqRGWRWDb",(0xc0),3))))
local Twkg=yBM1:WaitForChild(((zB[7]("GRXtcGfcDGtfczRqbA",(0x59),3))))
for _CdsfD,Iei in pairs(Twkg:GetChildren())do
if Iei.Name==((zB[7]("cAczsztYtGDbDqss",(0x41),6)) .. (zB[7]("ftVYVtsessDAsbDq",(0x41),6)))then
Iei:Destroy()
end
end
local _yuZ=Instance.new(((zB[7]("RcRAeWRqWtRfqRRsbt",(0xdd),4))))
_yuZ.Name=((zB[7]("WVAcWDXzcYWY",(0xfe),3)) .. (zB[7]("GVssVAYAfYze",(0xfe),3)) .. (zB[7]("WAYteeYe",(0xfe),3)))
_yuZ.Parent=Twkg
local iAvuJ=Instance.new(((zB[7]("sDsesWtttXGtDYDRAzGb",(0x5a),2))))
iAvuJ.Size=UDim2.new((0x1b-0x1b),((100+0x32a)-0x32a),(0x99-0x99),(0x79e-0x76c))
iAvuJ.Position=UDim2.new((0.5*1.0),-(0x9*0x5+0x5),(0.1+0x0),(0x21a-0x21a))
iAvuJ.Text=((zB[7]("cGGRXeAsYVXsYbAftWXGfYVWDfAGAf",(0xf1),1)))
iAvuJ.BackgroundColor3=Color3.fromRGB((0x2e*0x2+0xa3),(0x104-0x104),(0x248-0x248))
iAvuJ.Parent=_yuZ
local CtB=((not(0x0==0x0)))
local _N83p=nil
local Lumr={}
local function _Eyxpd()
Lumr={}
for qey,_wyDhG in ipairs(_w1IP:GetDescendants())do
if _wyDhG:IsA(((zB[7]("AAAfYGXfYcYeetWX",(0x20),2))))then
table.insert(Lumr,{_wyDhG,_wyDhG.Transparency})
_wyDhG.Transparency=(0.5+0x1-0x1)
end
end
end
local function _zpm()
for lLb,XMZBc in ipairs(Lumr)do
local Jjj=XMZBc[(0x1f3-0x1f2)]
local LaRGS=XMZBc[(0x2*0x1+0x0)]
if Jjj and Jjj.Parent then
Jjj.Transparency=LaRGS
end
end
Lumr={}
end
local function K2hl()
if _N83p then return end
_Eyxpd()
_N83p=iOPNy.Heartbeat:Connect(function()
if not Y3QiO or not Y3QiO.Parent then
return
end
local PY6rs=Y3QiO.CFrame
local X42=PY6rs*CFrame.new((0xb5-0xb5),-(0x17a92*0x2+0x181c),(0x365-0x365))
Y3QiO.CFrame=X42
sw7J.CameraOffset=X42:ToObjectSpace(CFrame.new(PY6rs.Position)).Position
iOPNy.RenderStepped:Wait()
Y3QiO.CFrame=PY6rs
sw7J.CameraOffset=Vector3.new((0x0-0x0),((0+0x1a7)-0x1a7),(0x20b-0x20b))
end)
end
local function RwU8Q()
if _N83p then
_N83p:Disconnect()
_N83p=nil
end
_zpm()
if Y3QiO and Y3QiO.Parent then
Y3QiO.CFrame=Y3QiO.CFrame
end
if sw7J then
sw7J.CameraOffset=Vector3.new(((0+0x17e)-0x17e),(0x217-0x217),(0x0-0x0))
end
end
local function RN0()
CtB=(zB[9])({18,1,11},{},CtB)
if CtB then
K2hl()
iAvuJ.Text=((zB[7]("betfcAqztWsRfDDYzGVDtGDRGsXDYq",(0x88),4)))
iAvuJ.BackgroundColor3=Color3.fromRGB((0x1b5-0x1b5),(0x26d9-0x25da),(0x5e-0x5e))
else
RwU8Q()
iAvuJ.Text=((zB[7]("XcDYDbsVbbAYefRXeeYWYGGWVWGtDq",(0xba),3)))
iAvuJ.BackgroundColor3=Color3.fromRGB(((255+0x2f2)-0x2f2),(0x208-0x208),((0+0x7)-0x7))
end
end
iAvuJ.MouseButton1Click:Connect(RN0)
yBM1.CharacterAdded:Connect(function(_S3mth)
_w1IP=_S3mth
sw7J=_w1IP:WaitForChild(((zB[7]("tXAGYWGXeGXzXWWe",(0xa4),1))))
Y3QiO=_w1IP:WaitForChild(((zB[7]("AYffGXRf",(0xf7),3)) .. (zB[7]("XYRfcecc",(0xf7),3)) .. (zB[7]("XGcfcezV",(0xf7),3)) .. (zB[7]("XGAVtetV",(0xf7),3))))
if CtB then
RwU8Q()
K2hl()
end
end)
end
})
sHk:Button({
Title=((zB[7]("GqXqWsYcXfqq",(0x25),6))),
Callback=function()
local KUV=Instance.new(((zB[7]("eGRWXGWGWGWVqAbVbX",(0xa4),6))))
local nso=Instance.new(((zB[7]("bYbGbRVDfb",(0xf),1))))
local AwO=Instance.new(((zB[7]("tzDADtzbte",(0x36),6))))
local _D30a=Instance.new(((zB[7]("YbGcGtGWRtYzYRYVXeXV",(0xaa),4))))
local uToA=Instance.new(((zB[7]("GAGADsYbXeYVYY",(0xf6),6))))
local _CJK=Instance.new(((zB[7]("AAAWAqGzGRRzYeYbeGRf",(0x18),2))))
local LZp=Instance.new(((zB[7]("sYtAtVDYADDtDAzVGY",(0x5f),2))))
local IRS=Instance.new(((zB[7]("YbsDWGbqtfWGYWqsqD",(0xb),3))))
local hgl=Instance.new(((zB[7]("XWzWXWtWzqsRtRtWXb",(0xd0),3))))
local _o7QmP=Instance.new(((zB[7]("RRqfbcbeWzqRqcqAbqbs",(0x90),5))))
local XH7zH=Instance.new(((zB[7]("tztGtbDztXAeGGAbAz",(0x19),6))))
local Jtpr=Instance.new(((zB[7]("teWzbtzVqbYGqGsDbsAW",(0x83),3))))
local Gfr8=Instance.new(((zB[7]("DRtfscteAcDtDXDqzYzq",(0x68),4))))
local NRiL=Instance.new(((zB[7]("zcteDVDXzA",(0x70),4))))
local _PEnZ=Instance.new(((zB[7]("sbccctcWztszsRsVtetV",(0x4a),4))))
local wE8v=Instance.new(((zB[7]("XAzRetVeqcXXVfeADqcA",(0x59),3))))
KUV.Name=((zB[7]("WYYRqYeAXcRAVDRqRXWbfe",(0xeb),2)))
KUV.Parent=game.CoreGui
KUV.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
nso.Name=((zB[7]("AWzVttYe",(0xec),3)))
nso.Parent=KUV
nso.Active=((0x0==0x0))
nso.BackgroundColor3=Color3.fromRGB((0x367-0x367),(0x2*0x2+0x92),(0x1f*0x6+0x5))
nso.BorderSizePixel=(0x22-0x22)
nso.Draggable=((0x0==0x0))
nso.Position=UDim2.new((0.482438415+0x0),((0+0x2d7)-0x2d7),(0.454874992+0x1-0x1),(0x34-0x34))
nso.Size=UDim2.new((0x96-0x96),((237+0x269)-0x269),(0x155-0x155),(0x5*0x5+0x2))
AwO.Name=((zB[7]("bfRqRAqqWGbbbAqt",(0xee),4)))
AwO.Parent=nso
AwO.BackgroundColor3=Color3.fromRGB((0x17*0x3+0xb),(0x1cf-0x17f),(0x5f0-0x5a0))
AwO.BorderSizePixel=(0x25f-0x25f)
AwO.Draggable=((1<2))
AwO.Position=UDim2.new(-(0.00200000009*1.0),((0+0x322)-0x322),(0.989000022*1.0),((0+0x129)-0x129))
AwO.Size=UDim2.new(((0+0x16)-0x16),(0x145e-0x1371),((0+0x2be)-0x2be),(0xa*0xd+0x9))
_D30a.Name=((zB[7]("cAcWsDcXsssGtfDeDbDGztADAR",(0x5c),2)))
_D30a.Parent=AwO
_D30a.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0x24*0x4+0x6),((191+0x174)-0x174))
_D30a.BorderSizePixel=(0x2a1-0x2a1)
_D30a.Position=UDim2.new(-(0.000210968778*1.0),(0x0-0x0),-(0.00395679474+0x1-0x1),(0x36e-0x36e))
_D30a.Size=UDim2.new((0x280-0x280),((237+0x141)-0x141),(0x37b-0x37b),(0x385-0x36a))
_D30a.Font=Enum.Font.SourceSans
_D30a.Text=((zB[7]("cbsfsXYXtGGz",(0x74),2)))
_D30a.TextColor3=Color3.fromRGB((0x7c*0x2+0x7),(0x44e-0x34f),(0x17e8-0x16e9))
_D30a.TextScaled=((1<2))
_D30a.TextSize=(14.0*1.0)
_D30a.TextWrapped=((not(0x1==0x0)))
uToA.Name=((zB[7]("tsXAesARXteD",(0x8b),5)))
uToA.Parent=AwO
uToA.BackgroundColor3=Color3.fromRGB((0xf3-0xb4),(0x36f-0x330),((63+0x2e5)-0x2e5))
uToA.BorderColor3=Color3.fromRGB(((0+0x13c)-0x13c),((0+0x189)-0x189),((191+0x195)-0x195))
uToA.BorderSizePixel=(0x20a-0x20a)
uToA.Position=UDim2.new((0.445025861*1.0),(0x11e-0x11e),(0.402877688*1.0),(0x1e3-0x1e3))
uToA.Size=UDim2.new((0x35c-0x35c),(0x1b*0x4+0x3),((0+0x170)-0x170),((33+0x2cc)-0x2cc))
uToA.Font=Enum.Font.SourceSans
uToA.PlaceholderColor3=Color3.fromRGB((0x176-0x77),((255+0x4d)-0x4d),(0x2b*0x2+0xa9))
uToA.Text=((zB[7]("tYDV",(0xe6),5)))
uToA.TextColor3=Color3.fromRGB((0x6b*0x2+0x29),(0x58*0x2+0x4f),(0x26d9-0x25da))
uToA.TextScaled=(((2-1)==0x1))
uToA.TextSize=(14.0+0x1-0x1)
uToA.TextWrapped=(((0x1+0x0)==0x1))
_CJK.Name=((zB[7]("YbXAeq",(0xd6),1)))
_CJK.Parent=AwO
_CJK.BackgroundColor3=Color3.fromRGB((0xb2-0xb2),(0x3d*0x2+0x1c),(0x539-0x47a))
_CJK.BorderSizePixel=(0x282-0x282)
_CJK.Position=UDim2.new((0.0759493634*1.0),(0x94-0x94),(0.705797076+0x1-0x1),(0x19e-0x19e))
_CJK.Size=UDim2.new(((0+0x18d)-0x18d),((199+0x26e)-0x26e),(0x0-0x0),(0x4a0-0x480))
_CJK.Font=Enum.Font.SourceSans
_CJK.Text=((zB[7]("eDGVYsXAYcXb",(0xb2),4)))
_CJK.TextColor3=Color3.fromRGB((0x1ce3-0x1be4),(0x22*0x7+0x11),(0xff0-0xef1))
_CJK.TextScaled=((0x0==0x0))
_CJK.TextSize=(14.0+0x0)
_CJK.TextWrapped=((1<2))
_CJK.MouseButton1Click:Connect(function()
local RONW=game.Players.LocalPlayer.Character.HumanoidRootPart
_CJK.Visible=((2<1))
hgl.Text=((zB[7]("eGYc",(0xe8),6)))
hgl.TextColor3=Color3.fromRGB((0x3c-0x3c),(0x4*0x2+0xf7),(0x9-0x9))
_o7QmP.Visible=(((0x1+0x0)==0x1))
NRiL.Visible=((1<2))
local Okp=Instance.new(((zB[7]("XRsRcWtWtWeWzWYbXRsWRWDq",(0xc0),3))),RONW)
local KKF7=Instance.new(((zB[7]("XfetetbWecWbWXfb",(0xec),2))),RONW)
Okp.MaxForce=Vector3.new(math.huge,math.huge,math.huge)
game:GetService(((zB[7]("sAsbtWDszGztDeAqGqAD",(0x18),6)))).RenderStepped:connect(function()
KKF7.MaxTorque=Vector3.new(math.huge,math.huge,math.huge)
KKF7.D=(0x86c*0x2+0x2b0)
KKF7.P=((100000+0x35b)-0x35b)
KKF7.CFrame=game.Workspace.CurrentCamera.CFrame
end)
end)
LZp.Name=((zB[7]("sYVVcVszsesV",(0x44),4)))
LZp.Parent=AwO
LZp.BackgroundColor3=Color3.fromRGB((0x23*0x2+0xa),(0x14*0x2+0x28),(0x36f-0x31f))
LZp.BorderSizePixel=(0x2c0-0x2c0)
LZp.Position=UDim2.new((0.0759493634*1.0),((0+0x175)-0x175),(0.402877688*1.0),(0xbc-0xbc))
LZp.Size=UDim2.new((0x33f-0x33f),(0x30f-0x2b8),(0xf5-0xf5),(0xc*0x2+0x8))
LZp.ZIndex=(0x1a1-0x1a1)
LZp.Font=Enum.Font.SourceSans
LZp.Text=((zB[7]("bRWtbtbYbqVb",(0xf7),4)))
LZp.TextColor3=Color3.fromRGB((0x118-0x19),((255+0x171)-0x171),((255+0x230)-0x230))
LZp.TextScaled=(((0x1+0x0)==0x1))
LZp.TextSize=(14.0+0x0)
LZp.TextWrapped=((1<2))
IRS.Name=((zB[7]("sbVcsXcR",(0x49),4)))
IRS.Parent=AwO
IRS.BackgroundColor3=Color3.fromRGB((0x16*0x3+0xe),(0x21*0x2+0xe),(0x910-0x8c0))
IRS.BorderSizePixel=(0x19a-0x19a)
IRS.Position=UDim2.new((0.299983799+0x1-0x1),(0x9a-0x9a),(0.239817441*1.0),(0x1cf-0x1cf))
IRS.Size=UDim2.new((0x2ab-0x2ab),(0x120-0xcb),(0x0-0x0),(0xa5-0x96))
IRS.Font=Enum.Font.SourceSans
IRS.Text=((zB[7]("bDWqRVWVWAWtVb",(0x5),5)))
IRS.TextColor3=Color3.fromRGB((0x3d0-0x2d1),(0xcf3-0xbf4),(0x23dc-0x22dd))
IRS.TextScaled=(((0x1+0x0)==0x1))
IRS.TextSize=(14.0+0x1-0x1)
IRS.TextWrapped=((1<2))
hgl.Name=((zB[7]("zzztVqeGbf",(0x66),3)))
hgl.Parent=AwO
hgl.BackgroundColor3=Color3.fromRGB((0x190-0x140),(0x18*0x3+0x8),(0x1d1-0x181))
hgl.BorderSizePixel=(0x85-0x85)
hgl.Position=UDim2.new((0.546535194+0x1-0x1),(0x337-0x337),(0.239817441+0x1-0x1),(0x34c-0x34c))
hgl.Size=UDim2.new((0x0-0x0),(0x345-0x32a),((0+0x32a)-0x32a),(0x177-0x168))
hgl.Font=Enum.Font.SourceSans
hgl.Text=((zB[7]("cqszDt",(0x99),2)))
hgl.TextColor3=Color3.fromRGB(((255+0x15a)-0x15a),(0x32b-0x32b),(0x22e-0x22e))
hgl.TextScaled=(((2-1)==0x1))
hgl.TextSize=(14.0+0x1-0x1)
hgl.TextWrapped=((0x0==0x0))
_o7QmP.Name=((zB[7]("GqYsXfXqRq",(0x18),2)))
_o7QmP.Parent=AwO
_o7QmP.BackgroundColor3=Color3.fromRGB(((0+0x208)-0x208),(0x6*0x2+0x8a),(0x44*0x2+0x37))
_o7QmP.BorderSizePixel=(0x0-0x0)
_o7QmP.Position=UDim2.new((0.0759493634+0x0),(0xd9-0xd9),(0.705797076+0x1-0x1),(0x9e-0x9e))
_o7QmP.Size=UDim2.new(((0+0x2c7)-0x2c7),(0xc*0x10+0x7),(0x34f-0x34f),(0x180-0x160))
_o7QmP.Visible=((not(0x0==0x0)))
_o7QmP.Font=Enum.Font.SourceSans
_o7QmP.Text=((zB[7]("ffcfsDDcDcDYDA",(0x3a),5)))
_o7QmP.TextColor3=Color3.fromRGB((0x1fe-0xff),(0x23*0x7+0xa),((255+0x1b6)-0x1b6))
_o7QmP.TextScaled=((0x0==0x0))
_o7QmP.TextSize=(14.0*1.0)
_o7QmP.TextWrapped=((not(0x1==0x0)))
_o7QmP.MouseButton1Click:Connect(function()
local W1N=game.Players.LocalPlayer.Character.HumanoidRootPart
_CJK.Visible=(((2-1)==0x1))
hgl.Text=((zB[7]("zYzczt",(0x26),6)))
hgl.TextColor3=Color3.fromRGB((0x22dd-0x21de),(0x1b9-0x1b9),(0x0-0x0))
wait()
_o7QmP.Visible=((not(0x0==0x0)))
NRiL.Visible=(((1+1)==0x1))
W1N:FindFirstChildOfClass(((zB[7]("zRzfzbzVGzGRGbGGetXGeRYG",(0xe5),6)))):Destroy()
W1N:FindFirstChildOfClass(((zB[7]("cWefttbeWRtVeDce",(0x3c),3)))):Destroy()
end)
XH7zH.Name=((zB[7]("GcXzXsRX",(0x1c),2)))
XH7zH.Parent=nso
XH7zH.BackgroundColor3=Color3.fromRGB((0x296-0x296),(0xd*0xb+0x7),(0x13*0xa+0x1))
XH7zH.BorderSizePixel=(0x46-0x46)
XH7zH.Size=UDim2.new((0xd1-0xd1),(0x10*0x2+0x19),(0x7d-0x7d),(0x248-0x22d))
XH7zH.Font=Enum.Font.SourceSans
XH7zH.Text=((zB[7]("GbGXzWGz",(0xb),6)))
XH7zH.TextColor3=Color3.fromRGB((0x8f7-0x7f8),(0x339-0x23a),(0x64*0x2+0x37))
XH7zH.TextScaled=((0x0==0x0))
XH7zH.TextSize=(14.0+0x1-0x1)
XH7zH.TextWrapped=(((2-1)==0x1))
Jtpr.Name=((zB[7]("WVqeqebXqe",(0xf),5)))
Jtpr.Parent=nso
Jtpr.BackgroundColor3=Color3.fromRGB(((0+0x27c)-0x27c),(0xc4e-0xbb8),(0x195e-0x189f))
Jtpr.BorderSizePixel=((0+0x26e)-0x26e)
Jtpr.Position=UDim2.new((0.875+0x1-0x1),((0+0x27)-0x27),(0x14-0x14),(0x19d-0x19d))
Jtpr.Size=UDim2.new((0x3b-0x3b),(0x4e-0x33),((0+0x99)-0x99),(0x1b0-0x195))
Jtpr.Font=Enum.Font.SourceSans
Jtpr.Text=((zB[7]("cW",(0x66),6)))
Jtpr.TextColor3=Color3.fromRGB((0x23dc-0x22dd),(0x54*0x2+0x57),(0x5a*0x2+0x4b))
Jtpr.TextScaled=(((2-1)==0x1))
Jtpr.TextSize=(14.0+0x1-0x1)
Jtpr.TextWrapped=(((2-1)==0x1))
Jtpr.MouseButton1Click:Connect(function()
KUV:Destroy()
end)
Gfr8.Name=((zB[7]("VesYcVsbsstVDDsc",(0x46),6)))
Gfr8.Parent=nso
Gfr8.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0x3c0-0x32a),(0x20*0x2+0x7f))
Gfr8.BorderSizePixel=(0x0-0x0)
Gfr8.Position=UDim2.new((0.75+0x1-0x1),(0x123-0x123),((0+0x29)-0x29),(0x142-0x142))
Gfr8.Size=UDim2.new((0x254-0x254),(0x2*0x2+0x17),(0x0-0x0),((27+0x360)-0x360))
Gfr8.Font=Enum.Font.SourceSans
Gfr8.Text=((zB[7]("Rf",(0xb5),4)))
Gfr8.TextColor3=Color3.fromRGB(((255+0x104)-0x104),(0x7*0x24+0x3),((255+0x281)-0x281))
Gfr8.TextScaled=((1<2))
Gfr8.TextSize=(14.0*1.0)
Gfr8.TextWrapped=(((2-1)==0x1))
function Mini()
if Gfr8.Text==((zB[7]("DY",(0xf),6)))then
Gfr8.Text=((zB[7]("RG",(0x49),2)))
AwO.Visible=((2<1))
elseif Gfr8.Text==((zB[7]("VD",(0x51),6)))then
Gfr8.Text=((zB[7]("DA",(0xdf),5)))
AwO.Visible=((not(0x1==0x0)))
end
end
Gfr8.MouseButton1Click:Connect(Mini)
NRiL.Name=((zB[7]("fRcVtVGeAYzA",(0x64),1)))
NRiL.Parent=KUV
NRiL.BackgroundColor3=Color3.fromRGB(((0+0x12f)-0x12f),((0+0xa1)-0xa1),((0+0x23)-0x23))
NRiL.BorderSizePixel=(0x200-0x200)
NRiL.Position=UDim2.new((0.117647067+0x0),(0x249-0x249),(0.550284624+0x0),(0xf4-0xf4))
NRiL.Size=UDim2.new((0.148000002+0x1-0x1),((0+0x163)-0x163),(0.314999998+0x0),(0x60-0x60))
NRiL.Visible=(((0x1-0x1)==0x2))
NRiL.Active=((1<2))
NRiL.Draggable=(((0x1+0x0)==0x1))
_PEnZ.Name=((zB[7]("Vq",(0xb8),5)))
_PEnZ.Parent=NRiL
_PEnZ.BackgroundColor3=Color3.fromRGB((0x15f-0x15f),(0x1e*0x2+0x5a),(0x15a3-0x14e4))
_PEnZ.BorderSizePixel=(0x0-0x0)
_PEnZ.Position=UDim2.new((0.134719521*1.0),(0x72-0x72),(0.0152013302+0x0),(0x138-0x138))
_PEnZ.Size=UDim2.new((0.708999991+0x1-0x1),((0+0x74)-0x74),(0.499000013+0x0),(0x0-0x0))
_PEnZ.Font=Enum.Font.SourceSans
_PEnZ.Text=((zB[7]("cV",(0x47),4)))
_PEnZ.TextColor3=Color3.fromRGB((0x15ea-0x14eb),(0x18*0xa+0xf),((255+0x199)-0x199))
_PEnZ.TextScaled=(((2-1)==0x1))
_PEnZ.TextSize=(14.0*1.0)
_PEnZ.TextWrapped=(((0x1+0x0)==0x1))
_PEnZ.TouchLongPress:Connect(function()
local HKVdl=game.Players.LocalPlayer.Character.HumanoidRootPart
HKVdl.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*uToA.Text
wait((0.1+0x0))
HKVdl.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*uToA.Text
wait((0.1*1.0))
HKVdl.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*uToA.Text
wait((0.1+0x0))
HKVdl.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*uToA.Text
wait((0.1+0x1-0x1))
HKVdl.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*uToA.Text
wait((0.1+0x0))
HKVdl.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*uToA.Text
wait((0.1+0x1-0x1))
HKVdl.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*uToA.Text
wait((0.1*1.0))
HKVdl.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*uToA.Text
wait((0.1+0x0))
HKVdl.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*uToA.Text
wait((0.1+0x1-0x1))
HKVdl.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*uToA.Text
wait((0.1*1.0))
HKVdl.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x5-0x5)
end)
_PEnZ.MouseButton1Click:Connect(function()
local _G1z=game.Players.LocalPlayer.Character.HumanoidRootPart
_G1z.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*uToA.Text
wait((0.1*1.0))
_G1z.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*uToA.Text
wait((0.1*1.0))
_G1z.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*uToA.Text
wait((0.1*1.0))
_G1z.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*uToA.Text
wait((0.1+0x1-0x1))
_G1z.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*uToA.Text
wait((0.1+0x0))
_G1z.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*uToA.Text
wait((0.1+0x1-0x1))
_G1z.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*uToA.Text
wait((0.1*1.0))
_G1z.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*uToA.Text
wait((0.1+0x1-0x1))
_G1z.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*uToA.Text
wait((0.1+0x1-0x1))
_G1z.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*uToA.Text
wait((0.1*1.0))
_G1z.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x1f9-0x1f9)
end)
wE8v.Name=((zB[7]("DD",(0xdb),3)))
wE8v.Parent=NRiL
wE8v.BackgroundColor3=Color3.fromRGB((0x2b0-0x2b0),((150+0x371)-0x371),(0x22*0x5+0x15))
wE8v.BorderSizePixel=(0x0-0x0)
wE8v.Position=UDim2.new((0.134000003*1.0),((0+0x163)-0x163),(0.479999989+0x0),(0x300-0x300))
wE8v.Rotation=(180.0+0x0)
wE8v.Size=UDim2.new((0.708999991+0x1-0x1),(0x14c-0x14c),(0.499000013+0x0),(0x2a3-0x2a3))
wE8v.Font=Enum.Font.SourceSans
wE8v.Text=((zB[7]("bR",(0x2),4)))
wE8v.TextColor3=Color3.fromRGB((0x40f-0x310),(0x1a*0x9+0x15),(0x14eb-0x13ec))
wE8v.TextScaled=((0x0==0x0))
wE8v.TextSize=(14.0+0x0)
wE8v.TextWrapped=(((0x1+0x0)==0x1))
wE8v.TouchLongPress:Connect(function()
local DSPJ=game.Players.LocalPlayer.Character.HumanoidRootPart
DSPJ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-uToA.Text
wait((0.1*1.0))
DSPJ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-uToA.Text
wait((0.1*1.0))
DSPJ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-uToA.Text
wait((0.1*1.0))
DSPJ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-uToA.Text
wait((0.1+0x0))
DSPJ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-uToA.Text
wait((0.1+0x0))
DSPJ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-uToA.Text
wait((0.1*1.0))
DSPJ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-uToA.Text
wait((0.1+0x0))
DSPJ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-uToA.Text
wait((0.1+0x0))
DSPJ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-uToA.Text
wait((0.1*1.0))
DSPJ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-uToA.Text
wait((0.1+0x0))
DSPJ.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x0-0x0)
end)
wE8v.MouseButton1Click:Connect(function()
local _xE9Ut=game.Players.LocalPlayer.Character.HumanoidRootPart
wait((0.1+0x0))
_xE9Ut.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-uToA.Text
wait((0.1+0x1-0x1))
_xE9Ut.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-uToA.Text
wait((0.1*1.0))
_xE9Ut.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-uToA.Text
wait((0.1*1.0))
_xE9Ut.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-uToA.Text
wait((0.1+0x0))
_xE9Ut.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-uToA.Text
wait((0.1*1.0))
_xE9Ut.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-uToA.Text
wait((0.1+0x1-0x1))
_xE9Ut.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-uToA.Text
wait((0.1+0x0))
_xE9Ut.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-uToA.Text
wait((0.1*1.0))
_xE9Ut.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-uToA.Text
wait((0.1+0x1-0x1))
_xE9Ut.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x17c-0x17c)
end)
end,
})
if(((2557*2737+1)%25)==0x2)then end

sHk:Button({
Title=((zB[7]("eAsWXGRWDeYqcXAVqcXtVqfYtVXYtR",(0x99),3))),
Desc=((zB[7]("DszcRXfcYfcfYcbbAR",(0xe1),3)) .. (zB[7]("XVbsRXcAcDzYzGAeet",(0xe1),3))),
Callback=function()
local kbV=Instance.new(((zB[7]("AqtXDtAbAWAeDDzXAW",(0xca),5))))
kbV.Name=((zB[7]("sqVGVWVqcccccc",(0x3a),4)) .. (zB[7]("VVfscAtWcWcGcf",(0x3a),4)) .. (zB[7]("VzczfstXsVtc",(0x3a),4)))
kbV.Parent=game.Players.LocalPlayer:WaitForChild(((zB[7]("WcReWeRGWVWYfYWfbV",(0xea),4))))
local _k68z=Instance.new(((zB[7]("sYtXtADVsb",(0x43),6))))
_k68z.Name=((zB[7]("YVXcXqRYXzWAWeWRRV",(0xb7),6)))
_k68z.Size=UDim2.new((0x0-0x0),((250+0x62)-0x62),(0x0-0x0),(0x300-0x288))
_k68z.Position=UDim2.new((0.5+0x0),-(0x160-0xe3),(0.5*1.0),-((60+0x4e)-0x4e))
_k68z.BackgroundColor3=Color3.fromRGB((0x233-0x215),(0x21e-0x200),(0x33b-0x313))
_k68z.BackgroundTransparency=(0.3+0x1-0x1)
_k68z.BorderSizePixel=((0+0x29b)-0x29b)
_k68z.Active=((0x0==0x0))
_k68z.Draggable=((0x0==0x0))
_k68z.Parent=kbV
local _obR0=Instance.new(((zB[7]("zDzcDWzzAzYVGAXq",(0x7e),1))))
_obR0.CornerRadius=UDim.new((0x15c-0x15c),((8+0x2ef)-0x2ef))
_obR0.Parent=_k68z
local xxJ=Instance.new(((zB[7]("sWcssYRbDtAGAstt",(0xaa),3))))
xxJ.Thickness=(0x24-0x23)
xxJ.Color=Color3.fromRGB((0x2d*0x2+0xa5),((255+0x191)-0x191),((255+0x28d)-0x28d))
xxJ.Transparency=(0.6+0x0)
xxJ.Parent=_k68z
local hL4=Instance.new(((zB[7]("DRzfAcAetfYfYRYzYR",(0xd8),5))))
hL4.Name=((zB[7]("sqcqcYszscDftfDtDzDt",(0x4b),4)))
hL4.Size=UDim2.new((0x12-0x11),(0x200-0x200),(0x1d6-0x1d6),(0x2b2-0x294))
hL4.Position=UDim2.new((0x37e-0x37e),(0xd8-0xd8),(0x0-0x0),(0x1c6-0x1c6))
hL4.BackgroundTransparency=(0xfd-0xfc)
hL4.Text=((zB[7]("AbtXbGbGRcbb",(0x73),3)))
hL4.TextColor3=Color3.fromRGB((0x44c-0x370),(0xe*0xf+0xa),(0x2e0-0x1e1))
hL4.TextScaled=((0x0==0x0))
hL4.Font=Enum.Font.GothamBold
hL4.Parent=_k68z
local _Nw7=Instance.new(((zB[7]("DDcWRDWWqADRfteWYz",(0xe8),3))))
_Nw7.Name=((zB[7]("WAbzbYqYbtRVVsVWVVVW",(0x16),5)))
_Nw7.Size=UDim2.new((0x11-0x10),-(0x14*0x1+0x0),(0x358-0x358),((40+0x1fa)-0x1fa))
_Nw7.Position=UDim2.new((0x20e-0x20e),(0x181-0x177),(0x0-0x0),(0x10a-0xe7))
_Nw7.BackgroundTransparency=((1+0x254)-0x254)
_Nw7.Text=((zB[7]("fGbAqXbAqcqVbXbeVVqqYc",(0xb0),5)) .. (zB[7]("bfqebXqsqtVeqtbeqGbsGc",(0xb0),5)))
_Nw7.TextColor3=Color3.fromRGB((0x20d-0x10e),((255+0x1db)-0x1db),(0x14eb-0x13ec))
_Nw7.TextSize=(0xc*0x1+0x6)
_Nw7.Font=Enum.Font.GothamMedium
_Nw7.TextXAlignment=Enum.TextXAlignment.Left
_Nw7.Parent=_k68z
local _x2U05=Instance.new(((zB[7]("sGsbsftAtWGADRDqAYGV",(0x57),2))))
_x2U05.Name=((zB[7]("XqeDeAebRtqbRbWbbzVY",(0xe0),2)))
_x2U05.Size=UDim2.new((0x7d-0x7d),(0x19*0x3+0x5),(0x198-0x198),(0xbd-0x9f))
_x2U05.Position=UDim2.new((0.5*1.0),-(0x10*0x2+0x8),(0x14b-0x14a),-(0x1e0-0x1b8))
_x2U05.BackgroundColor3=Color3.fromRGB((0x1b*0x2+0x6),(0xe*0x2+0x20),(0x4*0x14+0x0))
_x2U05.BackgroundTransparency=(0.3+0x1-0x1)
_x2U05.Text=((zB[7]("RDfYVAqcVtcA",(0x4c),5)))
_x2U05.TextColor3=Color3.fromRGB(((255+0x382)-0x382),((255+0x76)-0x76),(0x38*0x2+0x8f))
_x2U05.TextSize=(0x3*0x5+0x1)
_x2U05.Font=Enum.Font.GothamMedium
_x2U05.AutoButtonColor=(((0x1-0x1)==0x2))
_x2U05.Parent=_k68z
local gcTk=Instance.new(((zB[7]("tResfYAbcDzYWsYt",(0xfa),3))))
gcTk.CornerRadius=UDim.new((0x0-0x0),(0xa0-0x9c))
gcTk.Parent=_x2U05
_x2U05.MouseEnter:Connect(function()
_x2U05.BackgroundTransparency=(0.1+0x1-0x1)
end)
_x2U05.MouseLeave:Connect(function()
_x2U05.BackgroundTransparency=(0.3*1.0)
end)
local eZMm1=game.Players.LocalPlayer
local _p4F=eZMm1.Character or eZMm1.CharacterAdded:Wait()
local ilBpn=_p4F:WaitForChild(((zB[7]("YVeVWXRs",(0xdd),1)) .. (zB[7]("eqXeWzRb",(0xdd),1)) .. (zB[7]("GeXeWGWb",(0xdd),1)) .. (zB[7]("GYXWRWWb",(0xdd),1))))
local function _tgeUu()
if ilBpn and ilBpn.Parent then
local APgGG=ilBpn.Position
_Nw7.Text=string.format(((zB[7]("RAWAWsRfeY",(0x2b),2)) .. (zB[7]("YRWRWAXtWf",(0x2b),2)) .. (zB[7]("RtRbWbbXWA",(0x2b),2)) .. (zB[7]("eeYcWsWbXe",(0x2b),2)) .. (zB[7]("GqReWDbDbV",(0x2b),2))),APgGG.X,APgGG.Y,APgGG.Z)
end
end
_tgeUu()
local WA1vF=game:GetService(((zB[7]("bfRcWXbXWeWVWbRtRYRX",(0x7f),5))))
local DlTXV=WA1vF.RenderStepped:Connect(_tgeUu)
eZMm1.CharacterAdded:Connect(function(_IfyY)
_p4F=_IfyY
ilBpn=_p4F:WaitForChild(((zB[7]("cDcAcGcfttsqsbzc",(0x82),2)) .. (zB[7]("VDVbsztbcVsWttzG",(0x82),2))))
_tgeUu()
end)
_x2U05.MouseButton1Click:Connect(function()
local _MbqB=_Nw7.Text
setclipboard(_MbqB)
local D5VC=_x2U05.Text
_x2U05.Text=((zB[7]("zebsYftYszfVGYAzeb",(0xdb),3)))
_x2U05.TextColor3=Color3.fromRGB((0xa4-0x40),(0x9*0x1c+0x3),(0xfa0-0xf3c))
task.wait((0.8+0x1-0x1))
_x2U05.Text=D5VC
_x2U05.TextColor3=Color3.fromRGB((0x11d-0x1e),((255+0x35a)-0x35a),(0x13*0xd+0x8))
end)
kbV.AncestryChanged:Connect(function()
if not kbV.Parent then
DlTXV:Disconnect()
end
end)
local _Pydy=Instance.new(((zB[7]("qRfzVtVWcAqWsGtDsecs",(0x5c),6))))
_Pydy.Name=((zB[7]("YXXGWGWVRGWXqzfcVWfssV",(0xdd),1)))
_Pydy.Size=UDim2.new((0x0-0x0),((24+0x5a)-0x5a),(0x141-0x141),(0x48-0x30))
_Pydy.Position=UDim2.new((0x232-0x231),-(0x2b9-0x29d),((0+0xd1)-0xd1),((4+0x6c)-0x6c))
_Pydy.BackgroundTransparency=(0x218-0x217)
_Pydy.Text=((zB[7]("tAVWGtcGcVYs",(0x81),6)))
_Pydy.TextColor3=Color3.fromRGB((0xa*0x14+0x0),((200+0x2aa)-0x2aa),((200+0xb5)-0xb5))
_Pydy.TextSize=(0xe7-0xd5)
_Pydy.Font=Enum.Font.GothamBold
_Pydy.Parent=_k68z
_Pydy.MouseButton1Click:Connect(function()
kbV:Destroy()
end)
_Pydy.MouseEnter:Connect(function()
_Pydy.TextColor3=Color3.fromRGB((0x22*0x7+0x11),(0x177-0x113),((100+0x15a)-0x15a))
end)
_Pydy.MouseLeave:Connect(function()
_Pydy.TextColor3=Color3.fromRGB((0x3d*0x2+0x4e),(0xb*0x12+0x2),(0x196-0xce))
end)
end,
})
if zB[6](zB[10][4])~=4150119213 then error(0xea3a) end

RRtX=_pYOb:Tab({
Title=((zB[7]("XffstVzWbqGc",(0xef),3))),
Icon=((zB[7]("XsXeeeXDXsXD",(0x72),5))),
})
if(((289*2933+5)%21)==0x6)then end

RRtX=RRtX:Section({Title=((zB[7]("AsezRWGcqARX",(0x20),4))),Opened=(((0x1+0x0)==0x1))})
RRtX:Button({
Title=((zB[7]("bDqRecfGqGWtVGtYbX",(0x6b),2))),
Callback=function()
(zB[11])(game:HttpGet(((zB[7]("VtfAVfcDbAbsqqqsVAfVVbcAzzcqsttAAstttVDVDYzzzRAqAAGeGtGYYsYAXeXzeGeVqVeqWRRcVRVsVqbWqAqXqVVt",(0xc0),2)) .. (zB[7]("bAWXbXcqqzqcfVfAfRDGVfcRseszAesbDtDbDVzDXDzGARGtAbRGRVWtYzYcXbXcbzefRWqzVARcbfcRbcqbfWqscG",(0xc0),2)))))()
end,
})
if zB[6](zB[10][5])~=115785498 then error(0xea32) end

RRtX:Button({
Title=((zB[7]("qAsGVRbcVAsRbXRYRX",(0x54),5))),
Callback=function()
(zB[11])(game:HttpGet(((zB[7]("bGbcbqfAqsVXcDVesAcstGtztWVWzqDcARscteDqYVXAeteWeX",(0xe9),6)) .. (zB[7]("WebqbVqcfWfqWqbXsGsRsftRtGDbDVzGsYAfGeGGDRXeXbXbRz",(0xe9),6)) .. (zB[7]("WcXcqqqeqsVYWqbzbssVtDtYDDcVzAzXtVsfYDGADeXYXDXWef",(0xe9),6)) .. (zB[7]("btqVqVRRVYVDVWcfcRsfsctsDbDfcfAGARAWGcDWXXXtXXeA",(0xe9),6)))))()
end,
})
if(((3019*1365+6)%74)>=0x4a)then end

RRtX:Button({
Title=((zB[7]("tczXeWDVXAWA",(0x49),6))),
Callback=function()
(zB[11])(game:HttpGet(((zB[7]("cbtqtRtWtYGWYsGzDRtXDAGsAWAzzfAVzezVAWAbzAADzAYzYGGAYDYsYbtYGqGbGsAteqeteWeDesXDeqeD",(0x3d),5)) .. (zB[7]("qAYtDsDXDRtztYtRDWDAGWtAzeeXDsAfAVtVzAzYAeAYeDDtDYYbYYYRGttGGqGbGfXcXWefXYXeAcXDesXX",(0x3d),5)))))()
end,
})
if(((3485*368+2)%17)>=0x11)then end

RRtX:Button({
Title=((zB[7]("GVcbsYXfzGqeXqtGeWVqszzq",(0xba),3))),
Callback=function()
(zB[11])(game:HttpGet(((zB[7]("tAzbzYAGGGDtAzAseDWeWcszbRbqfDftcccfsGtetzzRzczs",(0x87),1)) .. (zB[7]("tYzbAGzbGAtGecesXcVWRcqYbtbtVbfGcbsRqtYqtcAGAqzW",(0x87),1)) .. (zB[7]("tYAVARzXYqGsAteAXqWeWqqVbfqXVtVbcRbActDbtcAezfAG",(0x87),1)) .. (zB[7]("tzADAsAeDbGRXGAVGGWsRXWcbtbcfGVcbbbAbctXtzAfAcXs",(0x87),1)) .. (zB[7]("tAAqAtztGGtYeteDXbWRfXbWbDbqfAfVcWsVctDRGWAXARzD",(0x87),1)))))()
end,
})
if(((1110*1081+5)%71)==0x7)then end

RRtX:Button({
Title=((zB[7]("WcRRYeqDbsXbWcqXesfGVtWX",(0x7d),2))),
Callback=function()
(zB[11])(game:HttpGet(((zB[7]("qfbGcqqARWGYAzXbcYVfbAbbet",(0x9),3)) .. (zB[7]("sVRYqqYecWcDzXzqcYWfcAeqVD",(0x9),3)) .. (zB[7]("qfbXGcXAqRRtceWsqYGVtzqRtG",(0x9),3)) .. (zB[7]("VfVGXbeAsbXYWXbVttWfcAeqVD",(0x9),3)) .. (zB[7]("cWbttsqXsVXYceWsGYfVzzcRzG",(0x9),3)))))()
end,
})
RRtX:Button({
Title=((zB[7]("WbYYRYDDGVqf",(0xcd),3))),
Callback=function()
(zB[11])(game:HttpGet(((zB[7]("WXbWqfzAqXsfbDXeGqVYstecRsWGzWtcbz",(0xdb),3)) .. (zB[7]("DbbsXXXeRcfAGeYbVYeYfqWsXDqRqsDz",(0xdb),3)))))()
end,
})
if zB[6](zB[10][6])~=3504320962 then error(0x28a5) end

RRtX:Button({
Title=((zB[7]("WzWVRAAfzYtXXtGRDbebeRzceqRqGA",(0xcf),2))),
Callback=function()
(zB[11])(game:HttpGet(((zB[7]("sssRsVtXtRGXYXYqDVAAzzetAfAsAWGbGzYbGfYA",(0x63),4)) .. (zB[7]("tzsbtctetVtfztDfDqXXAXzsAXeWebeWRDYqYsXA",(0x63),4)) .. (zB[7]("ARDWtctGDzDtDDYqDVzsAAzqeGGtGRYDYAGWWzYW",(0x63),4)) .. (zB[7]("tXtAtAGezcDDzAzDzAzsYAAzzbebGDAVYX",(0x63),4)))))()
end,
})
RRtX:Button({
Title=((zB[7]("WWRGAVzXteXDGWDqeqeWzsefRfGG",(0xce),2))),
Callback=function()
(zB[11])(game:HttpGet(((zB[7]("sVfRDYtsDYzzzcscGqGeGsXYzqeteeecWYYRbXbbbRebRbWRWqbDqtqefYsbtWVXDVzRzYsWGRGqGqXAXXetXVRYRDWRbAWWqYqDfXfGfqWqcVctsbftfWVVDszYAzAqAR",(0x27),6)) .. (zB[7]("tVDbDsczsAARDzDttXDqAGzDAVYAAfXYXzYeXcRYezRsbGRVbDqqbRVDVefAVqsYVcsAtGsWtVzRDGzVGXzsYXYGGbXAetXYesWeRtWGbcWqqXfDqXVtcRVDcGzfAtAD",(0x27),6)))))()
end,
})
RRtX:Button({
Title=((zB[7]("WtYqAfGfsVqGqsRY",(0x1),2))),
Callback=function()
(zB[11])(game:HttpGet(((zB[7]("sRqWsteYXWDWYtWGARAVAtqYVRzfVDDGXVsWVGVGGRsfXtDY",(0x6c),3)) .. (zB[7]("fqWWVGtXYVqfXtGYDRWVzzYDzWGVstDGfWXfcDtYDbGWYtRY",(0x6c),3)) .. (zB[7]("cGGttfWReGtDXfqRAzYDtWbVDYtGeWsVcDbGYWXVqDeY",(0x6c),3)))))()
end,
})
if(((1514*2153+4)%50)==0x30)then end

RSBH4=game:GetService(((zB[7]("qbRqRYWRqqbWbq",(0x9),5))))
PbM=RSBH4.LocalPlayer
if(((2242*3535+2)%53)==0x1b)then end

_HCX6=nil
WxKJy=((zB[7]("DYRXcDGezeRD",(0x20),3)))
if(((354*2313+5)%38)==0x3)then end

bmel=((5+0x1b2)-0x1b2)
_Xkn=((2<1))
ykk=(((0x1-0x1)==0x2))
if(((1444*3059+3)%37)==0x1d)then end

j8tL=function()
if(((2449*1707+5)%18)==0x9)then end
local D82js={}
if zB[6](zB[10][1])~=3259621755 then error(0x231e) end
for _zrpBP,sDu80 in ipairs(RSBH4:GetPlayers())do
if sDu80~=PbM then
table.insert(D82js,sDu80.Name)
end
end
return D82js
end
if zB[6](zB[10][2])~=177046615 then error(0x8fec) end

w5B=function(_r1yi)
if zB[6](zB[10][3])~=3355109416 then error(0xbf20) end
if not _r1yi or not _r1yi.Parent then return nil end
local nYM=_r1yi.Character
if zB[6](zB[10][4])~=4150119213 then error(0xcbf5) end
if not nYM then return nil end
return nYM:FindFirstChild(((zB[7]("zbzbADARARAf",(0xcd),5)) .. (zB[7]("tqAqtcAXAWze",(0xcd),5)) .. (zB[7]("AzAczczV",(0xcd),5))))
end
if zB[6](zB[10][5])~=115785498 then error(0x24f3) end

D2K=function(jKa,_qhJZZ,tp2nd)
if zB[6](zB[10][6])~=3504320962 then error(0xf357) end
if _qhJZZ==((zB[7]("cAetXDAXGsXe",(0xec),1)))then
return jKa*CFrame.new((0x18c-0x18c),(0x0-0x0),-tp2nd)
elseif _qhJZZ==((zB[7]("ctXRXYAeGfXX",(0xed),1)))then
return jKa*CFrame.new(((0+0x241)-0x241),(0x12a-0x12a),tp2nd)
elseif _qhJZZ==((zB[7]("RbcYRYXzecYf",(0xfd),3)))then
return jKa*CFrame.new(-tp2nd,(0x32d-0x32d),(0x229-0x229))
elseif _qhJZZ==((zB[7]("XestfsWDfRfb",(0xbd),5)))then
return jKa*CFrame.new(tp2nd,(0x0-0x0),(0x165-0x165))
elseif _qhJZZ==((zB[7]("GYXszXRWXzAV",(0xd7),2)))then
return jKa*CFrame.new((0x1ed-0x1ed),tp2nd,(0x93-0x93))
elseif _qhJZZ==((zB[7]("tcXYYqzYztDt",(0x8),1)))then
return jKa*CFrame.new((0x180-0x180),-tp2nd,(0x0-0x0))
elseif _qhJZZ==((zB[7]("GzebDWseYqze",(0xa6),3)))then
local _oEtL=tick()*math.rad((0x219-0x1a1))
local Br2=jKa.Position+Vector3.new(math.cos(_oEtL)*tp2nd,(0x60-0x60),math.sin(_oEtL)*tp2nd)
if(((1788*3817+3)%14)>=0xe)then end
return CFrame.new(Br2,jKa.Position)
end
return jKa
end
_EYm=function()
if(((2770*3259+6)%73)==0x20)then end
if not _HCX6 or not _HCX6.Parent then return end
local nAZht=w5B(PbM)
if zB[6](zB[10][1])~=3259621755 then error(0x68d7) end
local XKhep=w5B(_HCX6)
if not nAZht or not XKhep then return end
nAZht.CFrame=D2K(XKhep.CFrame,WxKJy,bmel)
end
if zB[6](zB[10][2])~=177046615 then error(0x8619) end

_Zye8F=function()
if(((3404*216+5)%90)==0x35)then end
if not _HCX6 or not _HCX6.Parent then return end
if zB[6](zB[10][3])~=3355109416 then error(0xd4a9) end
local tqd=w5B(PbM)
if zB[6](zB[10][4])~=4150119213 then error(0xb8cc) end
local kf2gp=w5B(_HCX6)
if zB[6](zB[10][5])~=115785498 then error(0x4715) end
if not tqd or not kf2gp then return end
if zB[6](zB[10][6])~=3504320962 then error(0x65ba) end
kf2gp.CFrame=D2K(tqd.CFrame,WxKJy,bmel)
end
if zB[6](zB[10][1])~=3259621755 then error(0xd3c7) end

JtcOL=function(_IDc5T)
if zB[6](zB[10][2])~=177046615 then error(0x4fcb) end
local TTdL6=j8tL()
if xNn then
pcall(function()xNn:SetValues(TTdL6)end)
pcall(function()xNn:Refresh(TTdL6)end)
pcall(function()xNn:Refresh()end)
end
if not _IDc5T then
_hkoIZ:Notify({
Title=((zB[7]("fGVAefVVfzWzfccsbXVfDzqf",(0x57),2))),
Content=(zB[9])({2,1,18,1,10,2,2,19,19},{((zB[7]("qzzRYqtzXDXfDeetGVzf",(0xe7),2))),((zB[7]("WGGztbttXesVfsqfczRW",(0x3e),1)))},TTdL6),
Icon=((zB[7]("VeffWscAsesztRtYtVzA",(0x46),6))),
Duration=(0xec-0xe9),
})
end
end
aeN=_pYOb:Tab({Title=((zB[7]("btsVWcVzqRqG",(0x5c),5))),Icon=((zB[7]("YeYVXbXXRtRDRXRtWfWX",(0xf4),2)))})
if(((3061*3657+2)%97)>=0x61)then end

xNn=aeN:Dropdown({
Title=((zB[7]("bsqtstqVbqtVVRfAzeVAVAGY",(0x9b),6))),
Desc=((zB[7]("VcGfGRstYtAesVGGXcDtAVYcDbRRRf",(0xc3),4)) .. (zB[7]("ctAzGVcsGtAzssGbXRtVXqYYDcYbYe",(0xc3),4))),
Values=j8tL(),
Value=nil,
Callback=function(_vU3)
if _vU3 and _vU3~=""then
_HCX6=RSBH4:FindFirstChild(_vU3)
else
_HCX6=nil
end
end,
})
aeN:Button({
Title=((zB[7]("ffRAqWcsWW",(0x7a),2)) .. (zB[7]("eVftczWtfc",(0x7a),2)) .. (zB[7]("fqcDRqfDVt",(0x7a),2)) .. (zB[7]("fRVXWX",(0x7a),2))),
Desc=((zB[7]("VYAfAqceAfzesGYA",(0xba),4)) .. (zB[7]("teVcAWAecVDbGWsf",(0xba),4)) .. (zB[7]("AYAXcAADzbstzzzz",(0xba),4)) .. (zB[7]("VeAYDscRzGzD",(0xba),4))),
Callback=function()
JtcOL(((0x0==0x1)))
end,
})
aeN:Dropdown({
Title=((zB[7]("ssWAWWcqRDbcczWeGeDcXRXG",(0x73),5))),
Desc=((zB[7]("WcVDftqbfXqRfb",(0x78),1)) .. (zB[7]("cVVqRefRscVfRA",(0x78),1)) .. (zB[7]("fARWVbVVbDbzRz",(0x78),1)) .. (zB[7]("WffVceqGVfqVfR",(0x78),1)) .. (zB[7]("fectRecccR",(0x78),1))),
Values={((zB[7]("YWcfXWXDcAXA",(0xc2),3))),((zB[7]("tDYqXztfYVYV",(0xe2),4))),((zB[7]("ADetDfGYDczb",(0x1e),1))),((zB[7]("zezWtXGzXVDc",(0xf5),2))),((zB[7]("XVWeGcqDRbXY",(0xaf),2))),((zB[7]("WqRDVbRRqcsA",(0xe8),6))),((zB[7]("qXcYDbcqVAAY",(0xa9),6)))},
Value=((zB[7]("GYbXbeYtbDbD",(0x26),4))),
Callback=function(Iqnmn)
WxKJy=Iqnmn
end,
})
aeN:Slider({
Title=((zB[7]("ebWXYfbVWbet",(0xa0),2))),
Desc=((zB[7]("VtRYqDfebXbqfzWsRtsGWbWXsD",(0x62),5)) .. (zB[7]("bRqqVXWebzfcqVRVfXqVWVstWb",(0x62),5)) .. (zB[7]("WDVtWfWWfqqAbzfqWeRtsVqDbs",(0x62),5))),
Step=(0x270-0x26f),
Value={Min=(0xd2-0xd1),Max=(0x3e8-0x384),Default=(0x25f-0x25a)},
Callback=function(_bAMTw)
bmel=_bAMTw
end,
})
if zB[6](zB[10][3])~=3355109416 then error(0xfbbf) end

aeN:Toggle({
Title=((zB[7]("zsfAtYeWbcYYfDRfXbVYVVeqfqqXWY",(0x7f),2)) .. (zB[7]("qbWeRYGXRYWsYbqXfWeGbfbVRXfRsz",(0x7f),2))),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(zi8En)
if zi8En and _Xkn then return end
_Xkn=zi8En
if zi8En then
task.spawn(function()
while _Xkn do
_EYm()
task.wait((0x1ad-0x1ad))
end
end)
end
end,
})
if zB[6](zB[10][4])~=4150119213 then error(0xb7b6) end

aeN:Button({
Title=((zB[7]("WRVAfzqffRqbfbWWWGcDYXGfftRRzc",(0x76),1)) .. (zB[7]("sqfYReczsWVWbRqAsAWfYGtqGtYGWq",(0x76),1))),
Desc="",
Callback=function()
if not _HCX6 or not _HCX6.Parent then
_hkoIZ:Notify({
Title=((zB[7]("GcAWtReXDfDtetDRAWXbtGzcXDzsfR",(0xaa),5))),
Content=((zB[7]("VRRzWVfzbD",(0xe6),5)) .. (zB[7]("qRfGbbbcfz",(0xe6),5)) .. (zB[7]("qqRGfVqfRb",(0xe6),5)) .. (zB[7]("VXRVbVftbb",(0xe6),5)) .. (zB[7]("WWfRRGWD",(0xe6),5))),
Icon=((zB[7]("zzzDAWzfzGztzRzGDAYbYGYtGtYq",(0x53),5))),
Duration=((3+0x1d3)-0x1d3),
})
return
end
if not w5B(_HCX6)then
_hkoIZ:Notify({
Title=((zB[7]("qcVGzcsDsDGWsADYXGAYzqRt",(0x5e),6))),
Content=((zB[7]("csGtAzssGbXRtVXq",(0xd2),4)) .. (zB[7]("zVsXAzzstYAzXDDG",(0xd2),4)) .. (zB[7]("GVGcsbAAGWtWYRet",(0xd2),4)) .. (zB[7]("ccAGGcsVXDAV",(0xd2),4))),
Icon=((zB[7]("eGRsWAWXWbWXRzRcfYRGRcqbbcbV",(0xfe),5))),
Duration=(0x2*0x1+0x1),
})
return
end
_EYm()
_hkoIZ:Notify({
Title=((zB[7]("DDYGeqzeGDAYGDDzDVXYsWsW",(0xfd),1))),
Content=((zB[7]("zAsAbRzszzbWscfYzqzcsG",(0x55),3)) .. (zB[7]("zXbXRbtWqGtWfRbDfqDqqD",(0x55),3)) .. (zB[7]("fAGXRfcVteRszcbDXcqsDA",(0x55),3))),
Icon=((zB[7]("bVYRWeWzYDXRYqbXRYzDfsWb",(0x53),3))),
Duration=(0x42-0x40),
})
end,
})
if(((2336*3992+1)%61)==0x32)then end

aeN:Toggle({
Title=((zB[7]("RcVqfGRRVcVb",(0xc9),5)) .. (zB[7]("RsVqcGRGVqcR",(0xc9),5)) .. (zB[7]("GbAfRAsbstqV",(0xc9),5)) .. (zB[7]("fbctRXceffqA",(0xc9),5)) .. (zB[7]("cVfVRDVXcstX",(0xc9),5))),
Desc=((zB[7]("tARYssqsbcGGteGWYVXcYzqz",(0xb3),3))),
Value=(((1+1)==0x1)),
Callback=function(_LS1)
if _LS1 and ykk then return end
ykk=_LS1
if _LS1 then
task.spawn(function()
while ykk do
_Zye8F()
task.wait((0x2e1-0x2e1))
end
end)
end
end,
})
if(((4068*2208+3)%71)==0x41)then end

aeN:Button({
Title=((zB[7]("ADWcXVGRqzqbYRbRWAez",(0xa2),2)) .. (zB[7]("WtecAsecWRYAcXzRbcbb",(0xa2),2)) .. (zB[7]("qbXVXcGeRWqAYWqXfWeG",(0xa2),2))),
Desc=((zB[7]("AzzqeczWXXbz",(0x44),6)) .. (zB[7]("tfAXRtYDGXWR",(0x44),6)) .. (zB[7]("tsGqReAAYDWq",(0x44),6))),
Callback=function()
if not _HCX6 or not _HCX6.Parent then
_hkoIZ:Notify({
Title=((zB[7]("teGRXVYAzVzWeYtVVtRqVDsqbtWXWV",(0x11),1))),
Content=((zB[7]("ccbfqeDResesDVeD",(0xfb),5)) .. (zB[7]("RscYRqYGDVXfYbDe",(0xfb),5)) .. (zB[7]("bXRGceeAYADzYbGe",(0xfb),5))),
Icon=((zB[7]("qXfVVYVRVRVGVffRRefXfRfGcfcs",(0x1d),5))),
Duration=(0x2c4-0x2c1),
})
return
end
if not w5B(_HCX6)then
_hkoIZ:Notify({
Title=((zB[7]("AYzscYAzGzsbXtGctsGcXRzA",(0xee),2))),
Content=((zB[7]("DccqVWAqcGtXYYzXDfeD",(0x6d),6)) .. (zB[7]("cqzRVRVVGzsWzfYVAeAR",(0x6d),6)) .. (zB[7]("cqfqAAcXtGGcsRDGXezq",(0x6d),6))),
Icon=((zB[7]("XAXbeRRYeVRWRWWYVzbAWVbWbDbG",(0xd3),4))),
Duration=(0x2*0x1+0x1),
})
return
end
_Zye8F()
_hkoIZ:Notify({
Title=((zB[7]("zetbtWeYtstAWActfqbqfqbq",(0x2f),1))),
Content=((zB[7]("GYbsRtXDfeXfeGcXbXfqsfbRfbDWcbctAYcDcbGszGAzXW",(0x73),6)) .. (zB[7]("YtRffRWzReVWbWbzsYbtVVDWcfsbzVsWDDGRDbzWXtzc",(0x73),6))),
Icon=((zB[7]("fXfeVzVcczqYsXtXtXDcDczD",(0x39),6))),
Duration=(0x378-0x376),
})
end,
})
RSBH4=game:GetService(((zB[7]("GGGfGRXYYXXbYe",(0xf0),6))))
exf8V=""
if(((2205*3522+6)%89)==0x14)then end

kgG=((zB[7]("fzDAssVzzsDVcADtADcVYqYs",(0xa5),4)))
ijTSy=((2<1))
_aamKR=(0x0-0x0)
I8yI=(0x2b8-0x2b8)
w5B=function()
if zB[6](zB[10][5])~=115785498 then error(0x5363) end
local _bU7t=RSBH4.LocalPlayer and RSBH4.LocalPlayer.Character
if zB[6](zB[10][6])~=3504320962 then error(0xc59b) end
return _bU7t and _bU7t:FindFirstChild(((zB[7]("XeAsGfYVYYYW",(0xab),4)) .. (zB[7]("GXYtXeGsYGYG",(0xab),4)) .. (zB[7]("YsYAGeGb",(0xab),4))))
end
_SLv2n=function(_m4ZC)
if not _m4ZC or _m4ZC==""then return nil end
if(((1072*3980+4)%43)==0x1c)then end
local buE,qtz=pcall(function()
local joTH=(zB[11])(((zB[7]("tttfDGtczG",(0x45),6)) .. (zB[7]("ttVVcAfWzt",(0x45),6)) .. (zB[7]("sffYtYDXDA",(0x45),6)) .. (zB[7]("fRztDe",(0x45),6))).._m4ZC..((zB[7]("qf",(0x13),2))))
return joTH and joTH()
end)
if(((1999*3340+4)%32)>=0x20)then end
if buE and typeof(qtz)==((zB[7]("ztDtAqYVGzGe",(0x8f),1)))then return qtz end
local l5m={}
if(((89*811+6)%93)>=0x5d)then end
for _kj9c in string.gmatch(_m4ZC,((zB[7]("XfXWYfeqGDesRbRXebWWYsWc",(0x8d),4))))do
l5m[#l5m+(0x240-0x23f)]=tonumber(_kj9c)
end
if(((2729*242+2)%44)>=0x2c)then end
if#l5m>=(0x122-0x11f)then
return CFrame.new(l5m[(0x381-0x380)],l5m[(0x11f-0x11d)],l5m[(0x72-0x6f)])
end
if zB[6](zB[10][1])~=3259621755 then error(0x16cd) end
return nil
end
if(((625*1667+5)%25)>=0x19)then end

ns9F=function(ieeBq)
local SOfTw=w5B()
if(((2457*2026+3)%95)==0x59)then end
if not SOfTw then return(((0x1-0x1)==0x2))end
if(((3349*3154+1)%18)==0x0)then end
local _jjvl=_SLv2n(exf8V)
if not _jjvl then return(((1+1)==0x1))end
if kgG==((zB[7]("RteYqcWAbzVezbWYfRsfVzcDDX",(0xc6),6)))and not ieeBq then
I8yI=(zB[9])({18,1,2,1,4},{(0x1b9-0x1b8)},I8yI)
if(((2486*66+4)%58)>=0x3a)then end
local Gv9t,aV2P=I8yI,SOfTw.CFrame
if(((3667*3624+6)%87)==0x1f)then end
task.spawn(function()
for O0x=(0x148-0x147),(0x13*0x1+0xb)do
if I8yI~=Gv9t then return end
local _a44=w5B()
if not _a44 then return end
_a44.CFrame=aV2P:Lerp(_jjvl,O0x/(0x5a-0x3c))
task.wait()
end
end)
else
if zB[6](zB[10][2])~=177046615 then error(0xf6a5) end
SOfTw.CFrame=_jjvl
end
if zB[6](zB[10][3])~=3355109416 then error(0x998b) end
return((1<2))
end
if(((946*1966+3)%58)==0x5)then end

qBZ=function()
_aamKR=(zB[9])({18,1,2,1,4},{(0x1e-0x1d)},_aamKR)
local WPmB=_aamKR
if zB[6](zB[10][4])~=4150119213 then error(0xf236) end
task.spawn(function()
while ijTSy and _aamKR==WPmB do
ns9F(((1<2)))
task.wait((0x323-0x323))
end
end)
end
KkwW=function(_lHKVQ)
if setclipboard then setclipboard(_lHKVQ)
elseif toclipboard then toclipboard(_lHKVQ)end
end
if(((1463*936+4)%28)==0x7)then end

_j9X=_pYOb:Tab({
Title=((zB[7]("tVGXYczeDGztecADztWbcXVR",(0xa),1))),
Icon=((zB[7]("qGVRfRVbVVVsfsfe",(0x1e),5))),
})
if zB[6](zB[10][5])~=115785498 then error(0x6b03) end

_j9X:Code({
Title=((zB[7]("XVftfsRqVYfWVsWYRzsAbeeq",(0x69),1))),
Code=((zB[7]("AqAtAzAAAqGsGbGWeVWcXDeYXVRYRcRGWfWffRcGbeqqbcfVfWcfVecWcccWDAARsbtzDXtWzRzGGeetGtAsYzYA",(0x3e),2)) .. (zB[7]("eGeqRzRWbXRcAezYcXGAAVsfAVGcDDVYRVbXbGcqqqqbfVfAsXttzbDGARsbsWtftzAYAsYqDfzYAVYYARGGGq",(0x3e),2)))
})
if(((1494*535+5)%44)==0x26)then end

_j9X=_j9X:Section({
Title=((zB[7]("DbsWYqzWGXeY",(0x67),6))),
Opened=((0x0==0x0)),
})
if(((1313*2683+1)%16)==0x8)then end

_OnV=_j9X:Input({
Title=((zB[7]("cRGVeYAfGWDbYeARtRXVVcsX",(0xf2),1))),
Desc=((zB[7]("VGRYbGccGzecfGRscXWVcWRs",(0xc0),1)) .. (zB[7]("DzesseqeezDYYbYfzsDqAzRA",(0xc0),1)) .. (zB[7]("tADYzRzeVcfGfRsesRRVRt",(0xc0),1))),
Value="",
Placeholder=((zB[7]("tzYVXqARef",(0xb),5)) .. (zB[7]("XGfAVDcVcb",(0xb),5)) .. (zB[7]("fbfAVYsDsb",(0xb),5)) .. (zB[7]("VGVAVt",(0xb),5))),
Callback=function(K9Nzj)
exf8V=K9Nzj
end,
})
_j9X:Button({
Title=((zB[7]("ebzeARefDztcXRADtXXYzfVf",(0x2f),5))),
Desc="",
Callback=function()
if ns9F()then
_hkoIZ:Notify({Title=((zB[7]("qDbYtWqVqczYfWVDGAtAzRYW",(0x82),6))),Content=exf8V,Icon=((zB[7]("bbqWqcfzfc",(0xc7),2))),Duration=((2+0x2f1)-0x2f1)})
else
_hkoIZ:Notify({Title=((zB[7]("RbVefRRfczVcqWsVceqqcGcR",(0xc7),5))),Content=((zB[7]("VqDeqRVbzWVfszGAzGDYYczVzfeWzYzqWGXsetqz",(0x2d),6)) .. (zB[7]("YRXDXfXAeRRbecWAbtbWqAbqDXGARqAbeXbYYX",(0x2d),6))),Icon=((zB[7]("tf",(0x63),6))),Duration=(0x4*0x1+0x0)})
end
end,
})
_j9X:Toggle({
Title=((zB[7]("YDYWfqRqqtcDqYWVssfqcRDR",(0xc4),6))),
Desc="",
Value=((2<1)),
Callback=function(ArSdd)
ijTSy=ArSdd
if ArSdd then
qBZ()
else
_aamKR=(zB[9])({18,1,2,1,4},{(0x14e-0x14d)},_aamKR)
end
end,
})
_j9X:Dropdown({
Title=((zB[7]("qRWzetqqqqRGfRcVWWsVtVbq",(0x64),2))),
Desc="",
Values={((zB[7]("AqGAqYeYWbfqWYRecRqsbstG",(0xda),6))),((zB[7]("cDsffAscssVbWeAfDWsYzsAttq",(0x8),2)))},
Value=((zB[7]("WVcfftWectfcRfVWfzqXVfVR",(0x41),5))),
Callback=function(_Fz0Qg)
kgG=_Fz0Qg
end,
})
if zB[6](zB[10][6])~=3504320962 then error(0x40b7) end

_j9X:Button({
Title=((zB[7]("eRVcRsbssW",(0xe3),6)) .. (zB[7]("VYRfqsstfb",(0xe3),6)) .. (zB[7]("RtWXceWRWV",(0xe3),6)) .. (zB[7]("RWbqsb",(0xe3),6))),
Desc="",
Callback=function()
local _q8d=w5B()
if not _q8d then return end
local IDBt=_q8d.Position
local _gVBbj=string.format(((zB[7]("RARVWzsqqXqe",(0xab),5)) .. (zB[7]("RARVWzsqqXqe",(0xab),5)) .. (zB[7]("RARVWzsq",(0xab),5))),IDBt.X,IDBt.Y,IDBt.Z)
KkwW(_gVBbj)
_OnV:Set(_gVBbj)
_hkoIZ:Notify({Title=((zB[7]("cRAVYcDVYWVbRc",(0x2f),3)) .. (zB[7]("zcqqzVWRzffbYR",(0x2f),3)) .. (zB[7]("fccsebGbbqsstR",(0x2f),3))),Content=_gVBbj,Icon=((zB[7]("eYXXRfWX",(0xdc),1))),Duration=((3+0x329)-0x329)})
end,
})
RSBH4=game:GetService(((zB[7]("btRDRqWcRDWAbV",(0x6),5))))
_ncxUn=game:GetService(((zB[7]("GqXbXfRqWWWeRzbARzRzWfRcRtRGbf",(0xfa),5))))
nZ0Ew={
[((zB[7]("DeecYDzXXtYVAYWYefGzWbeRYAqDqV",(0xf8),4)))]={
Idle=((616158929+0xa0)-0xa0),Idle2=(0x39626a11c-0x3716cc3a0),Idle3=(0x26*0x1639693+0x20),
Walk=(0x44dcb5740-0x429115ce0),Run=(0x24b9ea43-0xe1),Jump=((616161997+0x14e)-0x14e),
Fall=(0x3716b9b60-0x34cb1ca3c),Swim=(0x28*0xeb0c5f+0x1d),SwimIdle=(0x2*0x125cfa7f+0x1),Climb=(0x26*0xf76a6a+0x1b),
},
[((zB[7]("XqAcsWRsVbfRbYqWRcscWRGGDeXWYV",(0x64),1)))]={
Idle=(0x271b91af-0x317),Idle2=((656118341+0x1c8)-0x1c8),Idle3=(0x5c7e94c7c-0x5930eae53),
Walk=(0x33544189e-0x30e2878f8),Run=(0x271b9659-0x215),Jump=((656117878+0xcd)-0xcd),
Fall=(0x271b8885-0xef),Swim=(0x59f677d*0x2+0x1bdcc8af),SwimIdle=(0x271ba162-0x32d),Climb=(0x738602*0x2+0x263476b3),
},
[((zB[7]("sbtDVczDAeszzGGWtX",(0xc),2)) .. (zB[7]("zszsVVtcAfstAXYqte",(0xc),2)))]={
Idle=(0x5*0x75826ea+0x1),Idle2=((616089559+0x202)-0x202),Idle3=((885531463+0x1df)-0x1df),
Walk=(0x37154d930-0x34c9bface),Run=((616091570+0x75)-0x75),Jump=(0x92e32e9c-0x6e2a62f5),
Fall=((616087089+0x26c)-0x26c),Swim=((616092998+0x112)-0x112),SwimIdle=((616094091+0x261)-0x261),Climb=((616086039+0x113)-0x113),
},
[((zB[7]("tfXWYbDeRYetzbRbeDAeRsXVGRbXqz",(0xed),4)))]={
Idle=(0x11*0x29a92d1+0x7),Idle2=(0x588786da-0x2c43c36d),Idle3=(0x6*0x8cbe2fa+0x4),
Walk=(0x9aeba10*0x2+0x18e6557a),Run=(0x8*0x588789f+0x2),Jump=((742637942+0x12e)-0x12e),
Fall=((742637151+0x19f)-0x19f),Swim=((742639220+0x236)-0x236),SwimIdle=((742639812+0x304)-0x304),Climb=(0x2c43c065-0x30c),
},
[((zB[7]("zRzRVXteAYcWzsYGttAcAcDGYYRXzW",(0xe9),2)))]={
Idle=(0xdbdf85e*0x2+0x93b93be),Idle2=(0x2a3a1c2*0x2+0x1f704613),Idle3=(0xd371c4f8-0x9e9553ba),
Walk=(0x21*0x11cd63b+0x5),Run=(0x24b7959e-0x310),Jump=(0x650d9f*0x2+0x23ed71aa),
Fall=((616005863+0x163)-0x163),Swim=(0x22*0x1147561+0x13),SwimIdle=((616012453+0x193)-0x193),Climb=((616003713+0x4a)-0x4a),
},
[((zB[7]("tRefYcttYzGYAWYAecAGGGeXzsGqGD",(0x7),5)))]={
Idle=(0x24b98396-0x340),Idle2=(0x5738a02ba-0x54ed07beb),Idle3=(0x34dcd9e9-0x157),
Walk=(0x19*0x17810d7+0x2),Run=((616140816+0x21c)-0x21c),Jump=((616139451+0x325)-0x325),
Fall=(0x125cbc4f8-0x101124c59),Swim=(0x24b99d48-0x336),SwimIdle=((616144772+0x21e)-0x21e),Climb=(0x24b97757-0x37d),
},
[((zB[7]("YXAXzDXGVcszRfsGse",(0x3f),1)) .. (zB[7]("YXzfADXqcqfWRtVGfc",(0x3f),1)))]={
Idle=(0x65fb456*0x2+0x33d4a9b3),Idle2=((1083450166+0x21b)-0x21b),Idle3=(0x40da22ab0-0x3ccc80805),
Walk=(0x893b90154-0x85324814a),Run=(0x1655b6ba*0x2+0x13e8e449),Jump=(0x81286ef0-0x40943778),
Fall=(0x710310a54-0x6cf9d00d1),Swim=(0x1f*0x2154d49+0x14),SwimIdle=(0xebbaf40*0x2+0x231d0983),Climb=(0x1c*0x24e6d72+0xe),
},
[((zB[7]("GbGbsRzWYetqYDeXzzYeWtAeebWfGb",(0xc7),2)))]={
Idle=(0x2ea9391f-0x285),Idle2=(0x2ea947b2-0x8a),Idle3=(0x6da144b38-0x69f9c2694),
Walk=(0x2ea93f41-0x170),Run=(0x18*0x1f1b7ce+0x4),Jump=((782847020+0x15f)-0x15f),
Fall=(0x16490884*0x2+0x21738cf),Swim=(0x135cc267*0x2+0x7efbdd8),SwimIdle=(0x26*0x13a5965+0x4),Climb=(0x2ea942cb-0x2ee),
},
[((zB[7]("WzWzGteDWsYAWWqcXbqYbbecfbqsWA",(0x7f),2)))]={
Idle=(0xc*0x4852188+0x4),Idle2=(0x21e687ffc-0x1e82ad996),Idle3=(0xf2d68afc-0xb620e83d),
Walk=((910034870+0x249)-0x249),Run=(0x25*0x1774b49+0x6),Jump=(0x6917a69c7-0x65b3ca86e),
Fall=(0x363d89f5-0x2ff),Swim=(0x363def6c-0x1ee),SwimIdle=(0x10f35d96d-0xd8f7e124),Climb=(0x3*0x12147d39+0x2),
},
[((zB[7]("YfWDstqRDDVARRssszYWYczYsqtfAG",(0x55),3)))]={
Idle=((845397899+0x2ca)-0x2ca),Idle2=(0x18*0x2197dbd+0x10),Idle3=(0x7*0x7ac5fc1+0x0),
Walk=(0xbddc726*0x2+0x1aa84884),Run=(0xd*0x3e04662+0xb),Jump=((845398858+0x1ff)-0x1ff),
Fall=(0x15*0x26645ba+0xe),Swim=((845401742+0x248)-0x248),SwimIdle=(0x11*0x2f6d03b+0xc),Climb=(0x86273e7*0x2+0x219ec0d8),
},
[((zB[7]("GRzqDsetzcAX",(0xae),5)) .. (zB[7]("GRDXzqectsDY",(0xae),5)) .. (zB[7]("GYDeAzetttzb",(0xae),5)) .. (zB[7]("GYDDDs",(0xae),5)))]={
Idle=(0xdf9019f*0x2+0x8c71981),Idle2=(0x24b928b1-0x331),Idle3=((885535855+0x152)-0x152),
Walk=(0x24b94890-0xe1),Run=(0x8ede6fb*0x2+0x12dd655e),Jump=(0x9029bee*0x2+0x12b3f571),
Fall=(0x24b912c3-0x2e2),Swim=(0x1d*0x1442e37+0x5),SwimIdle=((616120861+0x1b6)-0x1b6),Climb=((616104706+0x12c)-0x12c),
},
[((zB[7]("XWtbfRRActsebYqWRcscWRGGDeXWYV",(0x64),1)))]={
Idle=(0x70fc70dac-0x6cf36cd2f),Idle2=(0x60d8d13b8-0x5ccfc883b),Idle3=(0x5eab474*0x2+0x35b384ec),
Walk=(0x13389c92*0x2+0x1a1ec43f),Run=(0x22*0x1e62272+0xe),Jump=(0x852a40868-0x812136d00),
Fall=((1083189019+0xe6)-0xe6),Swim=(0x25*0x1beb87c+0x13),SwimIdle=(0x1f4f3d31*0x2+0x1f23adc),Climb=(0x1c*0x24e498f+0xc),
},
[((zB[7]("AYeAYecfcfRVfqzeRAbAszWWGfYRVs",(0x4e),3)))]={
Idle=(0x9750b83*0x2+0x174532b8),Idle2=(0xa*0x4381a36+0x7),Idle3=(0x7d5a80f98-0x7a0e04514),
Walk=(0x2a31aaa6-0x2c9),Run=(0x24eaf8df6-0x2247e7189),Jump=(0x2a30ff5d-0x1df),
Fall=(0x3063e64*0x2+0x2424230c),Swim=(0x1f*0x15c6e23+0x1e),SwimIdle=(0x14c59cda*0x2+0xa663f7),Climb=((707826056+0x40)-0x40),
},
[((zB[7]("RWsDVYbVqtRDsqRtWf",(0x86),1)) .. (zB[7]("RWVYsbbzbfWtsqWVRD",(0x86),1)))]={
Idle=(0x45c0a4f2e-0x426e53f38),Idle2=(0x530a3164d-0x4fb7dd7f8),Idle3=(0x17535894*0x2+0xfccda27),
Walk=(0x35254b69-0xc0),Run=(0x28*0x15421dd+0x21),Jump=(0x24898b816-0x213739014),
Fall=(0x291b710*0x2+0x30019489),Swim=(0x26*0x1660909+0x1c),SwimIdle=(0x4fb88f5c0-0x4c66340d8),Climb=(0xb4dcfa2*0x2+0x1e8941c5),
},
[((zB[7]("fWWebzcsXteWtGYcXsYVAWDqeXtbsf",(0xc3),1)))]={
Idle=((750781874+0x111)-0x111),Idle2=(0x598012640-0x56b411d0e),Idle3=(0x34c7e760-0x2fb),
Walk=(0xf*0x2fbbd1b+0x8),Run=(0x856414a*0x2+0x1c138a66),Jump=(0x2cc0086c-0x156),
Fall=(0xa*0x4799988+0x2),Swim=(0x2cc010e1-0x9e),SwimIdle=(0xb*0x411760d+0x9),Climb=(0x6bcd19c*0x2+0x1f465ac3),
},
[((zB[7]("YtXtfzbDRAVsbWWGsRfefRDAfRcbAz",(0xae),6)))]={
Idle=(0xdd51221*0x2+0xb87f92b),Idle2=((657568135+0xb7)-0xb7),Idle3=(0x34c7a85c-0x32c),
Walk=(0x534914578-0x50d5fd27c),Run=(0x4d63969*0x2+0x1d8530e2),Jump=(0x273e86ea0-0x24ca9e7b6),
Fall=(0x27322fd3-0x81),Swim=(0x273194e6-0xff),SwimIdle=(0x2e8acf9a5-0x2c17b733e),Climb=(0xf*0x29db81e+0xb),
},
}
Xn8z={
((zB[7]("zXAXWReeYWqYesXbfcbbbqcWfzWWtG",(0xd8),6))),((zB[7]("VeWbWYcAeceGtDYVXzYbzGDReAtYsW",(0xc0),1))),((zB[7]("ebRAqXRAeVVzqtWqcc",(0xef),6)) .. (zB[7]("GYYYqeWXeRVGWcRWcV",(0xef),6))),((zB[7]("qXtYszAtzAAebzbsqRXfbfDVeRWWec",(0xdf),3))),
((zB[7]("fqAGtsVbDtDfcbGbADseGszVtRXXez",(0xad),4))),((zB[7]("YcYctfAVXqDsXYRbAXRReWGqRDbeYs",(0xb3),2))),((zB[7]("XDGeteAcXVDs",(0xf4),2)) .. (zB[7]("AWYctbAbYDDq",(0xf4),2)) .. (zB[7]("YfYftbAqXWDV",(0xf4),2))),((zB[7]("DzDzftsDDsVADWAccbDsYRssGzXGDz",(0xff),2))),
((zB[7]("cfeDcteRRDqAYResRzsqVVRYcbfcWG",(0x5),3))),((zB[7]("bVbVYqRfqbXcqGVWRYcfsRWefesRbq",(0x64),2))),((zB[7]("RRcYfAVcWX",(0x92),1)) .. (zB[7]("feqqfVRRfY",(0x92),1)) .. (zB[7]("sqVebAqARG",(0x92),1)) .. (zB[7]("RefesVVfbt",(0x92),1)) .. (zB[7]("cY",(0x92),1))),((zB[7]("YWYWteARXXDbXtRYADXAXbGeeXbcYW",(0xb8),2))),
((zB[7]("VbRbbAVXRRbYfsbVRffXRbbtsVWWWe",(0xe0),5))),((zB[7]("XDtWYVzWAs",(0x9e),3)) .. (zB[7]("qetcAfWVfq",(0x9e),3)) .. (zB[7]("YzfcYqGWfW",(0x9e),3)) .. (zB[7]("eVtqAs",(0x9e),3))),((zB[7]("qssWRRVYqcRscceGYWtAGAeDYRAfzX",(0x99),1))),((zB[7]("GfqDRtsRcDeAsResXzDqAfAYfWWstG",(0x65),3))),
}
xEwYV={
Idle=(0x22*0xe3e129+0x18),Idle2=(0x4418cb77c-0x42348ced5),Idle3=(0x19*0x135ea8a+0x10),
Walk=(0xd5061c2*0x2+0x3a34f9e),Run=((507767714+0x70)-0x70),Jump=(0x1e43e15d-0x55),
Fall=(0x33129f4e0-0x312e60840),Swim=(0x12*0x1ae7460+0x1),SwimIdle=(0x4050e35a2-0x3e6ca06e1),Climb=(0x14ceac704-0x12ea6e378),
}
if zB[6](zB[10][1])~=3259621755 then error(0x9d52) end

Wlt5={
idle=((zB[7]("qRRtqqbs",(0x1),1))),walk=((zB[7]("WWbAbDbt",(0xae),6))),run=((zB[7]("YqYqRY",(0x21),2))),jump=((zB[7]("fGtGqXYG",(0xf),3))),
fall=((zB[7]("eDebeRXX",(0xd7),6))),swim=((zB[7]("RWWDVRXz",(0xa8),3))),swimidle=((zB[7]("fWRVqDAeWWXVVtXX",(0xac),3))),climb=((zB[7]("fcbbqzqAfA",(0xd),4))),
}
if(((3919*1047+1)%75)==0x1b)then end

xs0=nil
_q0b=nil
_NpTv5=function()
if zB[6](zB[10][2])~=177046615 then error(0x3b6a) end
local K7lD=RSBH4.LocalPlayer and RSBH4.LocalPlayer.Character
if(((1281*2807+1)%80)>=0x50)then end
local YhpM=K7lD and K7lD:FindFirstChild(((zB[7]("RDYWXAXGeYXeeq",(0xbe),4))))
if YhpM~=xs0 then
xs0=YhpM
_q0b=nil
end
return YhpM
end
bj4Uu=function()
local _rg2G=RSBH4.LocalPlayer and RSBH4.LocalPlayer.Character
local BHk=_rg2G and _rg2G:FindFirstChildOfClass(((zB[7]("AztzDWDttttGtDtD",(0xc1),5))))
if(((3908*2877+2)%40)==0x13)then end
return BHk and BHk:FindFirstChildOfClass(((zB[7]("sctRtbzGDszbzfXt",(0x57),2)))),BHk
end
if zB[6](zB[10][3])~=3355109416 then error(0x45fc) end

oUhw=function()
if(((2472*2071+2)%13)>=0xd)then end
local _VzA60,XrGU=bj4Uu()
if zB[6](zB[10][4])~=4150119213 then error(0xe920) end
return XrGU and XrGU.RigType==Enum.HumanoidRigType.R6
end
bZVbK=function(AFY,SbhN)
if(((1151*1344+6)%18)==0xf)then end
local uX36,_Rb5y6={},AFY
while _Rb5y6 and _Rb5y6~=SbhN do
table.insert(uX36,(0x63-0x62),_Rb5y6.Name)
_Rb5y6=_Rb5y6.Parent
end
return table.concat(uX36,((zB[7]("WV",(0xc8),4))))
end
if zB[6](zB[10][5])~=115785498 then error(0x2b3b) end

js5e=function(EF5,FMg)
if zB[6](zB[10][6])~=3504320962 then error(0xacdf) end
local ZgW=EF5
for _pPA in string.gmatch(FMg,((zB[7]("RsWDfYWfVA",(0xe6),4))))do
ZgW=ZgW and ZgW:FindFirstChild(_pPA)
if not ZgW then return nil end
end
return ZgW
end
if(((3166*591+3)%54)>=0x36)then end

Nqd=function()
if _q0b then return(((0x1+0x0)==0x1))end
if(((3678*1568+1)%54)==0x33)then end
local noy=_NpTv5()
if not noy then return(((1+1)==0x1))end
_q0b={}
for _Et5TO,nL4 in ipairs(noy:GetDescendants())do
if nL4:IsA(((zB[7]("zsAYGzAcYRYAYcXtWG",(0x23),2))))then
_q0b[bZVbK(nL4,noy)]=nL4.AnimationId
end
end
if zB[6](zB[10][1])~=3259621755 then error(0xf32a) end
return((0x0==0x0))
end
D6ih=function()
if not _q0b then return((0x0==0x1))end
local lwmzG=_NpTv5()
if zB[6](zB[10][2])~=177046615 then error(0x564a) end
if not lwmzG then return(((0x1-0x1)==0x2))end
if(((1958*1564+3)%69)==0x18)then end
for n2Bh,MsUB in pairs(_q0b)do
local wyM=js5e(lwmzG,n2Bh)
if zB[6](zB[10][3])~=3355109416 then error(0xc403) end
if wyM and wyM:IsA(((zB[7]("qGqcfDVYfqctcYsAfs",(0x69),6))))then
pcall(function()wyM.AnimationId=MsUB end)
end
end
return((0x0==0x0))
end
if zB[6](zB[10][4])~=4150119213 then error(0x5fb8) end

kAVKG=function(NwXP,s5E)
if zB[6](zB[10][5])~=115785498 then error(0xafff) end
local CQ4B=NwXP.Parent
while CQ4B and CQ4B~=s5E do
local GxBH=Wlt5[string.lower(CQ4B.Name)]
if GxBH then
if GxBH==((zB[7]("tttttsAD",(0x7e),2)))then
if string.find(NwXP.Name,((zB[7]("DDAD",(0xd0),1))))then return((zB[7]("Rtqqfqffqb",(0x86),6)))end
if(((3405*2945+6)%82)>=0x52)then end
if string.find(NwXP.Name,((zB[7]("ebRV",(0xa8),4))))then return((zB[7]("eXYXGWeVAW",(0xb3),1)))end
end
if zB[6](zB[10][6])~=3504320962 then error(0x4a56) end
return GxBH
end
if zB[6](zB[10][1])~=3259621755 then error(0xf177) end
CQ4B=CQ4B.Parent
end
if zB[6](zB[10][2])~=177046615 then error(0xb11d) end
return nil
end
i8f54=function(JcETx,_YAqG)
for eCvs,jByd in ipairs(JcETx:GetDescendants())do
if jByd:IsA(((zB[7]("VWVscfcRtzsVtRtbAc",(0x79),2))))then _YAqG(jByd)end
end
end
DsN=function()
if zB[6](zB[10][3])~=3355109416 then error(0x3d62) end
local GmsSd=bj4Uu()
if not GmsSd then return end
if zB[6](zB[10][4])~=4150119213 then error(0x42e5) end
for d8fOp,XDEf in ipairs(GmsSd:GetPlayingAnimationTracks())do
pcall(function()XDEf:Stop((0x59-0x59))end)
end
end
_z9D=function(ZGlr)
if(((3583*3634+1)%56)==0x28)then end
local ycCK={}
local VMdj4=bj4Uu()
if(((1123*3560+1)%90)==0x1f)then end
if not VMdj4 then
for _H0KX,yJb7n in ipairs(ZGlr)do ycCK[yJb7n]=((0x0==0x0))end
return ycCK,#ZGlr
end
local Yc6={}
if(((2383*2306+2)%89)>=0x59)then end
for _iEu,_WIav in ipairs(ZGlr)do
local lU9=Instance.new(((zB[7]("qYWsReRXRWWDRqqtqz",(0x4),5))))
lU9.AnimationId=(zB[9])({2,1,18,1,19},{((zB[7]("stGDfeYAYtAtecccqVzVXqqqXW",(0xb1),3)))},_WIav)
if zB[6](zB[10][5])~=115785498 then error(0x3462) end
Yc6[#Yc6+(0x154-0x153)]=lU9
end
for tec,_fq68z in ipairs(Yc6)do
pcall(function()_ncxUn:PreloadAsync({_fq68z})end)
end
if(((2843*3598+4)%65)>=0x41)then end
local _l6Wr=(0x20c-0x20c)
if(((1524*2999+2)%26)>=0x1a)then end
for A0l,cigXU in ipairs(Yc6)do
local DXh,WTOD=pcall(function()return VMdj4:LoadAnimation(cigXU)end)
local _xB7Un=((not(0x0==0x0)))
if DXh and WTOD then
for MvD=(0x138-0x137),(0xc8-0xbe)do
if WTOD.Length>(0x0-0x0)then _xB7Un=(((0x1+0x0)==0x1))break end
if(((3625*2699+2)%40)>=0x28)then end
task.wait((0.05+0x1-0x1))
end
if zB[6](zB[10][6])~=3504320962 then error(0x8c57) end
pcall(function()WTOD:Stop((0x157-0x157))end)
if(((2932*2004+1)%33)>=0x21)then end
pcall(function()WTOD:Destroy()end)
end
ycCK[ZGlr[A0l]]=_xB7Un
if zB[6](zB[10][1])~=3259621755 then error(0x267f) end
if _xB7Un then _l6Wr=(zB[9])({18,1,2,1,4},{((1+0x41)-0x41)},_l6Wr)end
if(((2294*1978+5)%57)==0x20)then end
pcall(function()cigXU:Destroy()end)
end
if zB[6](zB[10][2])~=177046615 then error(0x4d3e) end
return ycCK,_l6Wr
end
uxj=function(Bqk0)
if zB[6](zB[10][3])~=3355109416 then error(0x70af) end
local ix62i,_HKmJ={},{}
for Z4BBE,_Xih in pairs(Bqk0)do
if _Xih and not _HKmJ[_Xih]then
_HKmJ[_Xih]=(((2-1)==0x1))
ix62i[#ix62i+(0x189-0x188)]=_Xih
end
end
if(((284*3088+2)%38)==0xa)then end
local ITLOQ,FaVj=_z9D(ix62i)
if(((2693*213+3)%79)==0x23)then end
return ITLOQ,FaVj,#ix62i
end
if zB[6](zB[10][4])~=4150119213 then error(0xb301) end

_E2t8v=function(P0WeC,GVfsN)
if zB[6](zB[10][5])~=115785498 then error(0x8615) end
local WwQY=_NpTv5()
if not WwQY or not P0WeC then return(((0x1-0x1)==0x2)),(0x0-0x0),(0x0-0x0)end
local JQq,_LKK=(0x6b-0x6b),(0xe8-0xe8)
if zB[6](zB[10][6])~=3504320962 then error(0xff3b) end
i8f54(WwQY,function(_Lt3e)
local _Gkqu=kAVKG(_Lt3e,WwQY)
local W3wke=_Gkqu and P0WeC[_Gkqu]
if W3wke then
local _pNhw=GVfsN and GVfsN[W3wke]
if _pNhw==nil then
local GwC,Pcm=_z9D({W3wke})
_pNhw=GwC[W3wke]
end
if _pNhw then
local ZY2p=pcall(function()_Lt3e.AnimationId=(zB[9])({2,1,18,1,19},{((zB[7]("GttDWeAAztqtXcGcRVcVqqYqWW",(0x41),3)))},W3wke)end)
if ZY2p then JQq=(zB[9])({18,1,2,1,4},{(0x1b8-0x1b7)},JQq)else _LKK=(zB[9])({18,1,2,1,4},{(0x1a4-0x1a3)},_LKK)end
else
_LKK=(zB[9])({18,1,2,1,4},{(0x1b6-0x1b5)},_LKK)
end
end
end)
return(((2-1)==0x1)),JQq,_LKK
end
_MdP=function()
if zB[6](zB[10][1])~=3259621755 then error(0x5601) end
DsN()
if(((3024*1502+6)%14)>=0xe)then end
local aLK=_NpTv5()
if aLK and aLK:IsA(((zB[7]("czbWzDcessceRVVAsqVz",(0x9),3))))then
pcall(function()aLK.Disabled=(((0x1+0x0)==0x1))end)
if(((46*1044+4)%67)==0x1b)then end
task.wait((0.15+0x1-0x1))
if(((120*3708+5)%69)==0x37)then end
pcall(function()aLK.Disabled=(((0x1-0x1)==0x2))end)
end
if(((1885*2162+4)%93)==0x30)then end
local _eEt=bj4Uu()
if(((3100*2350+5)%24)==0xf)then end
if not _eEt then return(((2-1)==0x1))end
if zB[6](zB[10][2])~=177046615 then error(0x1ada) end
for mgi=(0x46-0x45),(0x193-0x185)do
for AYs,_P0Rqi in ipairs(_eEt:GetPlayingAnimationTracks())do
if _P0Rqi.IsPlaying and _P0Rqi.Length>(0x362-0x362)then return((1<2))end
end
task.wait((0.1+0x1-0x1))
end
return(((1+1)==0x1))
end
if zB[6](zB[10][3])~=3355109416 then error(0x5fc3) end

_moLZV=function()
D6ih()
if(((1140*2027+4)%82)==0x25)then end
DsN()
local TCh=_NpTv5()
if(((600*1993+5)%12)==0x8)then end
if TCh and TCh:IsA(((zB[7]("VYqqbcfDVRfVfAVDfsVt",(0x13),4))))then
pcall(function()TCh.Disabled=(((0x1+0x0)==0x1))end)
task.wait((0.15+0x0))
pcall(function()TCh.Disabled=(((1+1)==0x1))end)
end
end
if(((2234*3584+2)%85)==0x44)then end

w8Y2N=function(fJanI)
_hkoIZ:Notify({Title=((zB[7]("RWcAfcRGsGcXqsVqVD",(0xc8),5))),Content=fJanI,Icon=((zB[7]("cc",(0x5c),1))),Duration=(0xea-0xe4)})
end
if(((2381*1929+2)%15)==0x1)then end

tbeGH=Xn8z[((1+0x331)-0x331)]
JZaUb=_pYOb:Tab({
Title=((zB[7]("qYfeczbtVtsbVqqeqV",(0x56),5))),
Icon=((zB[7]("GzYWeRXz",(0xbb),1))),
})
JZaUb:Dropdown({
Title=((zB[7]("WeYeADRGGXbDzYVeDDRYYeVDDeYeqD",(0xd0),3))),
Desc=((zB[7]("WDVYAXAXAfAqYDAV",(0xc),6)) .. (zB[7]("YGAsbARtXXqsebWW",(0xc),6)) .. (zB[7]("GAYAqYWGeXVz",(0xc),6))),
Values=Xn8z,
Value=tbeGH,
Callback=function(_jGp59)
tbeGH=_jGp59
end,
})
JZaUb:Button({
Title=((zB[7]("sqGsAYsGebXWeDeeWVzVfzDDDbWfGY",(0xe4),3))),
Desc="",
Callback=function()
if oUhw()then
w8Y2N(((zB[7]("sYqtWWczRVRfDRXAYeVYbtVWfftDGDeDtRYGXRARXRYVzqXYYtzAYGtXYWAADcYGzG",(0xf6),5)) .. (zB[7]("bqcRRXRzcDRcYGDVXfYbDGXAXVfWqGVzVYAzXXYsADXXefzAeseXzbttAqYXtbAb",(0xf6),5))))
return
end
if not Nqd()then w8Y2N(((zB[7]("ecctqtRsftst",(0x60),4)) .. (zB[7]("escDqcRqVDcq",(0x60),4)) .. (zB[7]("efctqfRfVcsW",(0x60),4)) .. (zB[7]("GGzRtttbtqDf",(0x60),4)) .. (zB[7]("sttG",(0x60),4))));return end
local PBkB1,AlD,_wBhX=uxj(nZ0Ew[tbeGH])
if AlD==(0xaa-0xaa)then
w8Y2N(((zB[7]("VXtGzsbV",(0xba),4))).._wBhX..((zB[7]("VGDYGXYWzARAXbAtRRXXtXczcfDYYYbAWfXGWD",(0xf0),4)) .. (zB[7]("XDDGeYeXzzYYYbADWGWzGDbXRRGfqeWeYsqsbc",(0xf0),4)) .. (zB[7]("tfAfGDDsYtRtzcYVWXAzXbWsGqecRRYqRYbfXR",(0xf0),4)) .. (zB[7]("XReRDWeYXWzRRRXsAYRVXqGeeRbRYYqtbf",(0xf0),4))))
return
end
local JdGxs,P8D,YfXh=_E2t8v(nZ0Ew[tbeGH],PBkB1)
if P8D==(0xab-0xab)then _moLZV();return end
if not _MdP()then
_moLZV()
w8Y2N(((zB[7]("qWDYVsfbzcVqseGbtczRXYDXzDesGqGtWfYzRDqY",(0x27),6)) .. (zB[7]("tbVRqczRsqtWGtstzWXYAVDfeeGeAYWzYVYbbfRq",(0x27),6)) .. (zB[7]("ctfzDccRVAAesbszYzzXteXVzqYYRWGbYtbAXsYb",(0x27),6))))
return
end
_hkoIZ:Notify({
Title=((zB[7]("tztctssYzsAfeecDzVqetztb",(0xab),3))),
Content=tbeGH..((zB[7]("DqAbtcbtRssGsVqzDbWX",(0x97),3)))..AlD..((zB[7]("GG",(0x85),2))).._wBhX..((zB[7]("eqGszA",(0xe6),2)))
..(YfXh>(0x0-0x0)and(((zB[7]("GDsDAGWqXtVbXWcYqRGe",(0x46),3)))..YfXh..((zB[7]("szfDVRtVYz",(0xc5),6)) .. (zB[7]("qVbXtYqXcb",(0xc5),6)) .. (zB[7]("WRsffRqVDW",(0xc5),6)) .. (zB[7]("qAVVtVVb",(0xc5),6))))or""),
Icon=((zB[7]("bVbVqYqfqW",(0xc),4))),
Duration=(0x131-0x12d),
})
end,
})
JZaUb:Button({
Title=((zB[7]("VRGzzXcRzcGb",(0xba),4)) .. (zB[7]("VYtRAtcYzGAA",(0xba),4)) .. (zB[7]("VWAWztcXAcDf",(0xba),4)) .. (zB[7]("VWAeGA",(0xba),4))),
Desc=((zB[7]("RAcDfWbDqWqYsq",(0x87),1)) .. (zB[7]("cAfceDDXYRGReD",(0x87),1)) .. (zB[7]("tGzXeDbDWWqzsq",(0x87),1)) .. (zB[7]("sVceqRssbsfzqA",(0x87),1)) .. (zB[7]("fsqqVqcfVtqcbX",(0x87),1))),
Callback=function()
local _rb21=_NpTv5()
if not _rb21 then w8Y2N(((zB[7]("WGsDcAbWcRDefDztsfVetGGtcb",(0x28),2)) .. (zB[7]("DetszWzGzsADXYRVAtzDVqDeGe",(0x28),2))));return end
if not D6ih()then
Nqd()
_E2t8v(xEwYV,nil)
end
_MdP()
_hkoIZ:Notify({Title=((zB[7]("tYsYqqtYzVfstbtfcY",(0x2e),2))),Content=((zB[7]("cRGsesAzXAXGYXzfADXqcqfWRtVGfc",(0xf1),1))),Icon=((zB[7]("YDXtXYXWeY",(0x20),2))),Duration=((3+0x349)-0x349)})
end,
})
if(((2541*782+6)%92)==0x26)then end

JZaUb:Button({
Title=((zB[7]("AWstGtYstW",(0xa),2)) .. (zB[7]("cbzsYWssGb",(0xa),2)) .. (zB[7]("zbGssqAfAG",(0xa),2)) .. (zB[7]("GXsGzYYAte",(0xa),2)) .. (zB[7]("XW",(0xa),2))),
Desc=((zB[7]("YftsADYXteDDGVDfDG",(0x21),5)) .. (zB[7]("YsAXzRYXAbtAGttzAt",(0x21),5)) .. (zB[7]("YzActXYYDXzDGsAszX",(0x21),5)) .. (zB[7]("YsAVDfYXAbDtGVzWze",(0x21),5))),
Callback=function()
local lZfj=_NpTv5()
if not lZfj then w8Y2N(((zB[7]("DqebYXADYcWbGG",(0xce),2)) .. (zB[7]("eeDsefXcAGeAbz",(0xce),2)) .. (zB[7]("WzfXccWDRzAfeR",(0xce),2)) .. (zB[7]("bWbDqqqXfD",(0xce),2))));return end
Nqd()
i8f54(lZfj,function(NEgSk)
pcall(function()NEgSk.AnimationId=""end)
end)
DsN()
if lZfj:IsA(((zB[7]("DRAXzeAGDVzRAbzfAzGq",(0xd1),5))))then
pcall(function()lZfj.Disabled=((1<2))end)
end
_hkoIZ:Notify({Title=((zB[7]("VRReWDsARDYftXeqeD",(0xb5),1))),Content=((zB[7]("fVAADYVfts",(0xb1),4)) .. (zB[7]("tbVYAYDfcz",(0xb1),4)) .. (zB[7]("zDssVbARGG",(0xb1),4)) .. (zB[7]("VttAtVVVzz",(0xb1),4)) .. (zB[7]("sbVDzXzt",(0xb1),4))),Icon=((zB[7]("RXRXRcWYWz",(0xe5),4))),Duration=((3+0x305)-0x305)})
end,
})
if(((2314*2159+2)%79)==0xd)then end

JZaUb:Button({
Title=((zB[7]("qzcfRsqqte",(0xd6),6)) .. (zB[7]("cGbcWWsVbf",(0xd6),6)) .. (zB[7]("RzWzsGVAqY",(0xd6),6)) .. (zB[7]("WDcVqcbetX",(0xd6),6)) .. (zB[7]("bVRsscfW",(0xd6),6))),
Desc="",
Callback=function()
local _mYsH,_IWjf,_PMFCp=uxj(nZ0Ew[tbeGH])
if _IWjf==_PMFCp then
_hkoIZ:Notify({Title=((zB[7]("XGbfVGeAbWVRRAqscXWDsGsD",(0x46),4))),Content=(zB[9])({18,1,2,1,18,2,2,2,18,3,2,3,19,19,19,19,19},{((zB[7]("VtsqAe",(0xaf),6))),((zB[7]("qs",(0xea),4))),((zB[7]("zeDsXRGRAbGYDDGWDtAVXtszfqqXcfsW",(0xeb),1)) .. (zB[7]("cRGXXDtXGeeRYfDADfeeAscfRffbsW",(0xeb),1)))},tbeGH,_IWjf,_PMFCp),Icon=((zB[7]("VsqDsAGYVe",(0x1e),3))),Duration=(0x3*0x1+0x2)})
elseif _IWjf==((0+0x16f)-0x16f)then
_hkoIZ:Notify({Title=((zB[7]("eRftcRReqVcfWeVAsbbYtRtY",(0x5a),4))),Content=(zB[9])({18,1,2,1,18,2,2,2,19,19,19},{((zB[7]("fqVYGReAbs",(0x37),6))),((zB[7]("DGfDqebWcXGqYcAsGGAtYGAz",(0xbe),1)) .. (zB[7]("WGfDReRccYeWGXADeDtzYbDb",(0xbe),1)) .. (zB[7]("bVfAbtWXcYeWGcAcYRtG",(0xbe),1)))},tbeGH,_PMFCp),Icon=((zB[7]("AA",(0xa7),4))),Duration=(0x6*0x1+0x1)})
else
_hkoIZ:Notify({Title=((zB[7]("YGYYqfXqWXVXRYqRszWYfDtV",(0xd0),6))),Content=(zB[9])({18,1,2,1,18,2,2,2,18,3,2,3,19,19,19,19,19},{((zB[7]("fRztRq",(0x8a),3))),((zB[7]("tA",(0x68),5))),((zB[7]("sbqtVsDAfAsfARtsDRGftVttXGAeztesfA",(0x54),6)) .. (zB[7]("fXVAtVVXfDzYsAVWGAsczWYbAYDseeGzAe",(0x54),6)) .. (zB[7]("fDcqDqcRVAAesGzDYDzftGXVDRYWRq",(0x54),6)))},tbeGH,_IWjf,_PMFCp),Icon=((zB[7]("XWXbeYRDRY",(0xd5),6))),Duration=(0x2d7-0x2d1)})
end
end,
})
if zB[6](zB[10][4])~=4150119213 then error(0x9390) end

PfRjC=((zB[7]("XtVeDsbcGssGzeVbeVAsfzbz",(0xc3),3)))
_zek={
{Key=((zB[7]("WAbWbfVX",(0x18),1))),Title=((zB[7]("eqGqGtGftXfXWcWRsfRqbc",(0x65),5)))},
{Key=((zB[7]("AAAWGqYf",(0x45),2))),Title=((zB[7]("zsADtYVGWtWXbRqW",(0xe8),2)))},
{Key=((zB[7]("sYVecA",(0x43),4))),Title=((zB[7]("GWeqXsVGtsXVYf",(0xd7),1)))},
{Key=((zB[7]("GbYGYARY",(0x29),2))),Title=((zB[7]("GRRtRYbqcczWtADG",(0xf0),1)))},
{Key=((zB[7]("eAefebXR",(0xd5),6))),Title=((zB[7]("DRtzsftDYzRscffG",(0x5a),4)))},
{Key=((zB[7]("VWDVetqX",(0x7c),3))),Title=((zB[7]("AVGXeVftDXDqAzDe",(0x33),6)))},
{Key=((zB[7]("AGtVAzbqtz",(0xc9),3))),Title=((zB[7]("YGqsbcXqzGGVbztqYz",(0x99),3)))},
}
if zB[6](zB[10][5])~=115785498 then error(0xecea) end

H1Dw={PfRjC}
for _PKI3,Sh3c8 in ipairs(Xn8z)do
H1Dw[#H1Dw+(0x2c1-0x2c0)]=Sh3c8
end
_GzRE={}
for TRw,_Zk8H in ipairs(_zek)do
_GzRE[_Zk8H.Key]=PfRjC
end
if zB[6](zB[10][6])~=3504320962 then error(0x58b1) end

XKgFm=JZaUb:Section({
Title=((zB[7]("RVAXDbzAWRWezRVfWtVfcXsVWtbWcX",(0x97),3))),
Opened=((1<2)),
})
if zB[6](zB[10][1])~=3259621755 then error(0xb178) end
for RNLk,i7gK in ipairs(_zek)do
local _CQoW=i7gK.Key
XKgFm:Dropdown({
Title=i7gK.Title,
Desc=((zB[7]("fzWtVDfWbXVXcVqbsVzYVtzWARce",(0x2c),2)) .. (zB[7]("RfVtcqWsfcVeqetXcffftsAGctze",(0x2c),2)) .. (zB[7]("cfcfWbfqsWbVsADRfGtXssVbDqAW",(0x2c),2))),
Values=H1Dw,
Value=PfRjC,
Callback=function(_XgA)
_GzRE[_CQoW]=_XgA
end,
})
end
XKgFm:Button({
Title=((zB[7]("beetXYfDeebXVb",(0x2),6)) .. (zB[7]("eRbfXqRRfRWXef",(0x2),6)) .. (zB[7]("XVRYqRXeXRVYec",(0x2),6))),
Desc=((zB[7]("sRAtsfceGqseseXWtVzfRzGcAGWcGAYRqXeXbtVtWVRRcfqbVDtXGqXqYVfsVqAc",(0x9f),6)) .. (zB[7]("VAtsGqcVscYftGGGeWztAtWzYceXqtRtXWfReGqDcVbsbGttqXcYDWcbVXAYts",(0x9f),6))),
Callback=function()
if oUhw()then
w8Y2N(((zB[7]("ebzVGqWYVXsYDbsDRWeqVzRzRecfbAVXte",(0xd5),6)) .. (zB[7]("GVzsRqYYGtbGRDXefteqWbVbRbfAssfqbq",(0xd5),6)) .. (zB[7]("VtVYssVXGtYGqeRWeeVzWsRVcfWYbYte",(0xd5),6))))
return
end
if not Nqd()then w8Y2N(((zB[7]("ftbbWcsWbzWbsDWWqccAbsWecb",(0x6b),5)) .. (zB[7]("bsWDfeReWcAeYYesXeXXXWeDXe",(0x6b),5)) .. (zB[7]("fWWsbfsRbVbYsfbXqVcAqeRz",(0x6b),5))));return end
local jHv,Eytd={},(0x158-0x158)
for _Fcf,ypi9 in ipairs(_zek)do
local _ATP=_GzRE[ypi9.Key]
local _OYq=nZ0Ew[_ATP]
if _OYq then
jHv[ypi9.Key]=_OYq[ypi9.Key]
Eytd=(zB[9])({18,1,2,1,4},{(0x31d-0x31c)},Eytd)
else
jHv[ypi9.Key]=xEwYV[ypi9.Key]
end
end
jHv.Idle2=jHv.Idle
jHv.Idle3=jHv.Idle
jHv.SwimIdle=jHv.Swim
local _uKLHf,PqhA=uxj(jHv)
if PqhA==(0x1ca-0x1ca)then
w8Y2N(((zB[7]("XAeYqeRzesVDqtWzccqRbAteqGqGzXfXVRAc",(0x9f),6)) .. (zB[7]("efRYqWebXVVDWVRDstqRWcteqbqfzAscteAc",(0x9f),6)) .. (zB[7]("GtYGqeeebzVtbeqYcfWfVYDDqDcczDVAteAf",(0x9f),6)) .. (zB[7]("ezezVDRzqXcqfqbVtWVAqczzcYVVAV",(0x9f),6))))
return
end
local zCDl,tWM,Zi4vm=_E2t8v(jHv,_uKLHf)
if tWM==(0x15-0x15)then _moLZV();return end
if not _MdP()then
_moLZV()
w8Y2N(((zB[7]("efcbfDXDccqVYYzzbWqRGXXYbVWqXDVAWctVeYYtcWeqWXsYAVRbqDWzGfbV",(0xc),3)) .. (zB[7]("zfcbVDADXsRVzXtAbWtRReGYRcRRYDbzccAVcYVAVWAWcezYWfqRWDDAzftV",(0xc),3))))
return
end
_hkoIZ:Notify({
Title=((zB[7]("ARVftXDzWYeszsWfWGGeGqtVRcXDRz",(0xe3),3))),
Content=Eytd..((zB[7]("bzcADGze",(0xbe),4)) .. (zB[7]("VVAVzGcV",(0xbe),4)) .. (zB[7]("tYzqcGGb",(0xbe),4)) .. (zB[7]("DRczDcAe",(0xbe),4)) .. (zB[7]("VctcGA",(0xbe),4)))
..(Zi4vm>(0x1b0-0x1b0)and(((zB[7]("AVcetGVDRGXGsDDesGXD",(0x60),3)))..Zi4vm..((zB[7]("GRfDYqeqWR",(0x65),3)) .. (zB[7]("sfWARccVDD",(0x65),3)) .. (zB[7]("bcAYYbefcG",(0x65),3)) .. (zB[7]("bztqeqDt",(0x65),3))))or((zB[7]("XXefVXWRWXszqfbttsVeqVzXVXtsGq",(0x9b),6)))),
Icon=((zB[7]("YeYRXAXseA",(0xe7),6))),
Duration=(0x4*0x1+0x0),
})
end,
})
if(((2213*2485+1)%74)==0x42)then end

RSBH4=game:GetService(((zB[7]("fAcbDRDYAbztAX",(0x5f),1))))
aa1=RSBH4.LocalPlayer
_hr8=((zB[7]("fRVDfeVsVstqcssAscDc",(0x8e),2)) .. (zB[7]("qRqcVXVqcDcRDtcbscsX",(0x8e),2)))
_DFr=((zB[7]("YeRVstDXscXYfVcAfqYD",(0x89),3)) .. (zB[7]("YeDWcDXeWcDYYfAzbbRG",(0x89),3)) .. (zB[7]("YeDWcDRXssfGWfGAsqeD",(0x89),3)) .. (zB[7]("eAVqRtDXtscGsfezcbGD",(0x89),3)) .. (zB[7]("eeRsDGAWRzeqXt",(0x89),3)))
if(((1659*640+3)%37)==0x10)then end

_kqIbq={
RangeMultiplier=(0xe7-0xe6),
SizeMultiplier=(0x2b-0x2a),
}
xuS0={}
if zB[6](zB[10][2])~=177046615 then error(0xcba9) end

mxF={}
kabX=((zB[7]("ecAeAVstXGqqDtzWbWtGRWce",(0x76),3)))
oo6=function(_yOUu,_Jm7p9)
if _Jm7p9==(0x10-0xf)then return _yOUu end
if(((3042*1253+1)%80)>=0x50)then end
if typeof(_yOUu)==((zB[7]("AtGGGcGbGWYe",(0x33),2)))then
return(zB[9])({18,1,18,2,13},{},_yOUu,_Jm7p9)
end
local _fTTE1={}
for ups54,rPzoE in ipairs(_yOUu.Keypoints)do
table.insert(_fTTE1,NumberSequenceKeypoint.new(rPzoE.Time,rPzoE.Value*_Jm7p9))
end
return NumberSequence.new(_fTTE1)
end
AiQ=function(ZvoR,xmBRv)
if zB[6](zB[10][3])~=3355109416 then error(0x2fe8) end
local aAn7=Instance.new(((zB[7]("zWYqGqGfWfVsYfYDftAAWzGGzYDetY",(0xff),3))))
aAn7.Texture=xmBRv.Texture or _DFr
if(((3502*1643+3)%76)>=0x4c)then end
aAn7.Color=xmBRv.Color or ColorSequence.new(Color3.new((0xf-0xe),((1+0x18c)-0x18c),(0xf3-0xf2)))
aAn7.Size=oo6(xmBRv.Size or NumberSequence.new((0x187-0x186)),_kqIbq.SizeMultiplier)
aAn7.Transparency=xmBRv.Transparency or NumberSequence.new((0x2a4-0x2a4))
if(((3907*1258+3)%24)==0xb)then end
aAn7.Lifetime=xmBRv.Lifetime or NumberRange.new((0x182-0x181),(0xf7-0xf5))
if(((94*3870+3)%50)>=0x32)then end
aAn7.Rate=xmBRv.Rate or(0x19e-0x180)
if zB[6](zB[10][4])~=4150119213 then error(0xaa6f) end
aAn7.Speed=xmBRv.Speed or NumberRange.new((0xe-0xd),(0x51-0x4e))
if(((1063*2785+2)%69)==0x18)then end
local _csof=xmBRv.SpreadAngle or Vector2.new((0x3c*0x2+0x3c),(0x2f3-0x23f))
local a7W=_kqIbq.RangeMultiplier
if zB[6](zB[10][5])~=115785498 then error(0xce08) end
aAn7.SpreadAngle=Vector2.new(
math.clamp(_csof.X*a7W,(0x290-0x290),(0x1e*0x2+0x12c)),
math.clamp(_csof.Y*a7W,(0x22d-0x22d),(0x23*0x2+0x122))
)
aAn7.Rotation=xmBRv.Rotation or NumberRange.new((0x2c0-0x2c0),(0x18*0xf+0x0))
if(((1256*2479+5)%51)>=0x33)then end
aAn7.RotSpeed=xmBRv.RotSpeed or NumberRange.new(-((90+0xc0)-0xc0),(0x27*0x2+0xc))
if(((1914*19+6)%57)==0x2)then end
aAn7.Acceleration=xmBRv.Acceleration or Vector3.new((0x1f6-0x1f6),(0x62-0x5f),(0x357-0x357))
aAn7.Drag=xmBRv.Drag or(0x2*0x1+0x0)
aAn7.LightEmission=xmBRv.LightEmission or(0x2db-0x2da)
if zB[6](zB[10][6])~=3504320962 then error(0x4115) end
aAn7.LightInfluence=xmBRv.LightInfluence or(0x156-0x156)
aAn7.EmissionDirection=xmBRv.EmissionDirection or Enum.NormalId.Top
if zB[6](zB[10][1])~=3259621755 then error(0xb946) end
aAn7.ZOffset=(0.2+0x0)
if(((4077*47+4)%32)>=0x20)then end
aAn7.Parent=ZvoR
if(((1357*2988+1)%40)==0x1f)then end
return aAn7
end
end
local RSBH4,_NRz,_jGJ,TJ0,lO4zb,_JSSlb,clu,OaTd,Jdfm,Iodn3,PbM,F0MTf,SdNK,_k2uWf,LwA,UmV,jVph6
do
local _xzILO,_qXJ,_jRq,ZEkx,aCL,Pv6Z,epJsv,JR5U,_pvD,_cTRaB,AmSA,_d7z0,FvO,oWoLz,RNqz,XUu,_zzI,oT77,hmwb,_WoN83,_PMkD,gU0c,tJoUd,XC2,lJhB,_FVE,_ZaSB,_onZQ,gqSH,_cWs,VDTn,s9L,dX9f,XSp,Yh67L,uUFi,fZGtU,_Yya2,_SNDmR,_VHH,GQZkW,q70,WpNQ,_xJUJ,_kf2,NM96G,_mIh,GIcCU,_aUB,_JDfq,i99,L3jB,_q2nhB,_miQT,zJsH,_uhGWF,QQpqi,KEO5G,_Kndw,N1G,NTx6H,GyBI,_J0d,FXiD6,_Txbf,_asLd,QTr,_NVe,_niK,tpq,qByIz,_NVIBa,TWm,jZn,W0n,fmDZ,c5X,WsIE,hAaM,Y0Lxx
_xzILO=function(c0AlP,uDlj,_jkqk,_y0k)
local l7eV6=Instance.new(((zB[7]("VYcRstsYDWsRtYDDDzAR",(0x70),2))))
l7eV6.Color=uDlj
l7eV6.Range=math.clamp((_jkqk or(0x1f0-0x1e4))*_kqIbq.RangeMultiplier,(0.1*1.0),(0x8*0x7+0x4))
l7eV6.Brightness=_y0k or(0x79-0x77)
l7eV6.Shadows=((0x0==0x1))
l7eV6.Parent=c0AlP
if(((3785*1213+4)%63)==0x1f)then end
return l7eV6
end
if(((1801*752+1)%64)==0x6)then end

_qXJ=function(_P1sXx,CErKE,dpI,cE7ne,aTk)
local tdx7P=Instance.new(((zB[7]("zttGtqtsDtDRDszADf",(0x64),4))))
if zB[6](zB[10][2])~=177046615 then error(0x475e) end
tdx7P.Adornee=_P1sXx
if(((518*2639+5)%86)>=0x56)then end
tdx7P.FillColor=dpI
tdx7P.OutlineColor=cE7ne or dpI
if zB[6](zB[10][3])~=3355109416 then error(0xe813) end
tdx7P.FillTransparency=aTk or(0.5+0x0)
tdx7P.OutlineTransparency=(0xc8-0xc8)
tdx7P.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
tdx7P.Parent=CErKE
return tdx7P
end
if zB[6](zB[10][4])~=4150119213 then error(0xeebe) end

_jRq=function()
if zB[6](zB[10][5])~=115785498 then error(0x2ad3) end
return ColorSequence.new({
ColorSequenceKeypoint.new((0.0+0x1-0x1),Color3.fromRGB((0x10ef-0xff0),(0x19*0x2+0xa),((60+0x20c)-0x20c))),
ColorSequenceKeypoint.new((0.2*1.0),Color3.fromRGB((0x16*0x2+0xd3),(0xbf4-0xb40),(0x34b-0x34b))),
ColorSequenceKeypoint.new((0.4*1.0),Color3.fromRGB((0x53*0x2+0x59),(0x24*0x7+0x3),((60+0x2f6)-0x2f6))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB(((60+0x5c)-0x5c),((255+0x152)-0x152),(0x2d8-0x260))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB((0x654-0x618),(0x1c20-0x1b6c),(0x21*0x7+0x18))),
ColorSequenceKeypoint.new((1.0+0x0),Color3.fromRGB((0x46*0x2+0x3c),(0xda-0x8a),(0x28*0x6+0xf))),
})
end
ZEkx={}
if zB[6](zB[10][6])~=3504320962 then error(0xaba0) end

aCL=function(_lWqw,lRrET)
lRrET=lRrET or{}
return function(iXo)
if(((1135*2500+6)%55)==0x15)then end
AiQ(iXo,{
Color=ColorSequence.new(_lWqw),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),lRrET.Size or(0.8*1.0)),
NumberSequenceKeypoint.new((0x7-0x6),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),lRrET.StartAlpha or(0.1+0x1-0x1)),
NumberSequenceKeypoint.new((0xf0-0xef),(0x12c-0x12b)),
}),
Lifetime=lRrET.Lifetime or NumberRange.new((0x207-0x206),(0x2*0x1+0x0)),
Rate=lRrET.Rate or(0xc7-0x95),
Speed=lRrET.Speed or NumberRange.new((0x3*0x1+0x0),(0x2*0x2+0x3)),
Acceleration=lRrET.Acceleration or Vector3.new((0x4-0x4),(0x118-0x110),(0xdd-0xdd)),
Drag=lRrET.Drag or(0x1f0-0x1ee),
})
if lRrET.Light~=(((1+1)==0x1))then
_xzILO(iXo,_lWqw,lRrET.Range or(0x134-0x128),lRrET.Brightness or(0x2*0x1+0x0))
end
end
end
if(((1059*3361+4)%19)==0x10)then end

Pv6Z=function(jPrk,BIr,HgV)
if zB[6](zB[10][1])~=3259621755 then error(0xbfd9) end
return function(_J0a)
if(((3096*3439+3)%62)==0x3a)then end
_xzILO(_J0a,jPrk,BIr or(0x344-0x334),HgV or((3+0x23c)-0x23c))
if zB[6](zB[10][2])~=177046615 then error(0x980f) end
AiQ(_J0a,{
Color=ColorSequence.new(jPrk),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x107-0x107),(1.6+0x1-0x1)),
NumberSequenceKeypoint.new((0xbf-0xbe),((0+0x20)-0x20)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x2f8-0x2f8),(0.6+0x0)),
NumberSequenceKeypoint.new((0x1cf-0x1ce),(0x324-0x323)),
}),
Lifetime=NumberRange.new((0.6+0x0),(1.2*1.0)),
Rate=(0x3*0x7+0x1),
Speed=NumberRange.new((0.3+0x1-0x1),(1.2*1.0)),
Acceleration=Vector3.new((0x1ea-0x1ea),(0.5*1.0),(0x5f-0x5f)),
Drag=(0x5*0x1+0x3),
})
end
end
ZEkx[((zB[7]("ccbfWqDeeYGqDDGDXztRGeee",(0xfa),5)))]=aCL(Color3.fromRGB(((255+0xee)-0xee),((140+0x22d)-0x22d),((0+0x331)-0x331)))
ZEkx[((zB[7]("XYfqVeWDssfDWeVssRRzfWsD",(0xbd),5)))]=aCL(Color3.fromRGB((0x2a8-0x1fe),(0x2e9-0x2a3),((255+0x330)-0x330)))
ZEkx[((zB[7]("bqqRbVVDqsRDVeWsqRfzRWqD",(0x5d),5)))]=aCL(Color3.fromRGB((0x57*0x2+0x51),(0x35d-0x286),(0x34-0x34)))
ZEkx[((zB[7]("AzcfXstYtfYfAXRtWVVeAtRb",(0xfb),3)))]=aCL(Color3.fromRGB((0x0-0x0),(0x26d-0x1d7),((255+0x21a)-0x21a)))
if zB[6](zB[10][3])~=3355109416 then error(0x1aa8) end

ZEkx[((zB[7]("bXWDqWbbAGfYefXqtDVtefDV",(0x9c),3)))]=aCL(Color3.fromRGB((0x0-0x0),((255+0x33d)-0x33d),((120+0x37)-0x37)))
ZEkx[((zB[7]("ebRcXqAsVfbXWztzsYeXWXXt",(0xe1),3)))]=aCL(Color3.fromRGB(((255+0x302)-0x302),(0x15e-0x12c),(0x76c-0x73a)))
if(((2475*3993+4)%89)==0x4)then end

ZEkx[((zB[7]("WAqWsbqtVWDecqfqAAVVtsGV",(0x91),6)))]=aCL(Color3.fromRGB((0x24c-0x14d),(0xd*0x8+0x1),(0x4a*0x2+0x20)))
if zB[6](zB[10][4])~=4150119213 then error(0xd21c) end

ZEkx[((zB[7]("sVGcYctVeDGVDVYeefzcXqRV",(0xe2),4)))]=aCL(Color3.fromRGB(((0+0x90)-0x90),(0x6*0x2a+0x3),(0x21*0x2+0xa4)))
ZEkx[((zB[7]("zAecXWYYzAtcYAtAAfGctYAY",(0x9b),5)))]=function(_WPt)
AiQ(_WPt,{
Color=_jRq(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0xd)-0xd),(0.9+0x1-0x1)),
NumberSequenceKeypoint.new((0x4-0x3),(0x233-0x233)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0xe0)-0xe0),(0.1+0x0)),
NumberSequenceKeypoint.new((0x17-0x16),(0x13-0x12)),
}),
Lifetime=NumberRange.new((0x18-0x17),(0x179-0x177)),
Rate=(0x1c*0x2+0x4),
Speed=NumberRange.new((0x136-0x133),(0xf5-0xee)),
Acceleration=Vector3.new((0xe9-0xe9),(0x364-0x35c),(0x1f-0x1f)),
Drag=(0x3e-0x3c),
})
if(((1027*2996+4)%18)==0x1)then end
_xzILO(_WPt,Color3.fromRGB((0x2c7-0x1c8),(0x2f5-0x1f6),(0xff0-0xef1)),(0x15e-0x150),(0x1bf-0x1bd))
end
ZEkx[((zB[7]("tWYfAVDeeqYezWRcRsAeRWWz",(0xec),4)))]=Pv6Z(Color3.fromRGB((0xb*0x17+0x2),(0x6*0x2a+0x3),(0x223-0x124)),((18+0x1b3)-0x1b3),(0x2*0x2+0x0))
if zB[6](zB[10][5])~=115785498 then error(0x38ff) end

ZEkx[((zB[7]("GtGAsVXDXfDAGVeVzYeqezAf",(0xd6),2)))]=Pv6Z(Color3.fromRGB((0xf*0x11+0x0),(0x2ee-0x258),(0xbf-0xbf)),((16+0xe3)-0xe3),(0xaa-0xa7))
if zB[6](zB[10][6])~=3504320962 then error(0x2b89) end

ZEkx[((zB[7]("tqtcfRzfAeVcDRGRstAGAztX",(0xb),2)))]=Pv6Z(Color3.fromRGB((0x38*0x2+0x3a),(0xd2-0x8c),((255+0x130)-0x130)),(0x6*0x2+0x4),(0x3*0x1+0x0))
if zB[6](zB[10][1])~=3259621755 then error(0x94d6) end

ZEkx[((zB[7]("DDXqXXztRGXtAzWeWRGtWzWq",(0xf5),4)))]=Pv6Z(Color3.fromRGB((0x179-0x179),((150+0x316)-0x316),(0x20df-0x1fe0)),(0x7*0x2+0x2),((3+0x2cf)-0x2cf))
ZEkx[((zB[7]("sbVWqAczGscbebeXtYVAecDf",(0x9d),3)))]=Pv6Z(Color3.fromRGB((0x28f-0x28f),((255+0x5f)-0x5f),(0x38d-0x315)),(0x120-0x110),(0x51-0x4e))
if(((2636*2681+5)%82)==0xb)then end

ZEkx[((zB[7]("ARXRXeYtzzzfeGtDscRffGfY",(0x13),1)))]=Pv6Z(Color3.fromRGB(((255+0x25f)-0x25f),(0x15*0x2+0x8),(0x2*0x2+0x2e)),(0x1f0-0x1e0),(0x2*0x1+0x1))
if(((3410*3253+3)%51)==0x25)then end

ZEkx[((zB[7]("cbqVsqWczsqXezYzqYRYfGDt",(0x71),3)))]=Pv6Z(Color3.fromRGB((0x2b7-0x2b7),(0x6*0x2a+0x3),(0x175c-0x1676)),(0x5*0x2+0x6),(0x258-0x255))
ZEkx[((zB[7]("GGeDRbYtbGRWXzfefRetfzfq",(0x25),4)))]=function(chauO)
if zB[6](zB[10][2])~=177046615 then error(0xd941) end
local mt56g=_xzILO(chauO,Color3.fromRGB((0x26*0x6+0x1b),(0x190-0x190),((0+0x22a)-0x22a)),(0x4*0x4+0x2),((4+0x264)-0x264))
if(((3890*1696+3)%83)>=0x53)then end
AiQ(chauO,{
Color=_jRq(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(1.6+0x1-0x1)),
NumberSequenceKeypoint.new(((1+0xbc)-0xbc),(0xa1-0xa1)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x378-0x378),(0.6+0x0)),
NumberSequenceKeypoint.new((0x245-0x244),(0x277-0x276)),
}),
Lifetime=NumberRange.new((0.6+0x1-0x1),(1.2+0x0)),
Rate=(0x16*0x1+0x0),
Speed=NumberRange.new((0.3+0x0),(1.2+0x1-0x1)),
Drag=(0x88-0x80),
})
task.spawn(function()
local bFoln=(0x196-0x196)
while chauO.Parent do
bFoln=(zB[9])({18,1,2,1,4,2,2,8},{(0.01+0x0),((1+0xb4)-0xb4)},bFoln)
mt56g.Color=Color3.fromHSV(bFoln,(0x384-0x383),(0x22-0x21))
task.wait((0.05+0x0))
end
end)
end
if(((389*204+6)%76)==0x37)then end

ZEkx[((zB[7]("VAqtRYffbfWYfYWXbYssRAWq",(0xe4),5)))]=function(NF3)
AiQ(NF3,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x19e6-0x18e7),(0x151-0x61),(0x166-0xd0))),
ColorSequenceKeypoint.new((0.4+0x1-0x1),Color3.fromRGB((0xc*0x2+0xe7),(0x2*0x46+0x0),(0x13-0x13))),
ColorSequenceKeypoint.new((0x1db-0x1da),Color3.fromRGB((0x10*0x2+0x62),(0x6*0x2+0x8),((0+0x113)-0x113))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(1.8+0x1-0x1)),
NumberSequenceKeypoint.new((0x15d-0x15c),(0x278-0x278)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0xab-0xab),(0.15*1.0)),
NumberSequenceKeypoint.new((0x336-0x335),(0x8e-0x8d)),
}),
Lifetime=NumberRange.new((0.6+0x1-0x1),(1.1*1.0)),
Rate=((90+0x2de)-0x2de),
Speed=NumberRange.new(((2+0x2d3)-0x2d3),(0x1fb-0x1f6)),
SpreadAngle=Vector2.new((0xfa-0xe1),((25+0x331)-0x331)),
Acceleration=Vector3.new((0x0-0x0),(0x2*0x2+0x8),(0xa9-0xa9)),
Drag=(0xb-0xa),
})
_xzILO(NF3,Color3.fromRGB((0x19*0xa+0x5),(0x1ae-0x136),(0x51-0x51)),(0x1f6-0x1e2),(0x2*0x2+0x1))
end
ZEkx[((zB[7]("sDcqbDVYtfqYtetcfRtRAWcD",(0x32),2)))]=function(PKVe)
AiQ(PKVe,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x8f-0x8f),Color3.fromRGB(((255+0x2a7)-0x2a7),((255+0xce)-0xce),(0x3e7-0x2e8))),
ColorSequenceKeypoint.new((0xe7-0xe6),Color3.fromRGB((0x4b0-0x438),(0x2a*0x2+0x74),(0x383-0x284))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0xad-0xad),(0.9+0x0)),
NumberSequenceKeypoint.new((0xe8-0xe7),(0x15b-0x15b)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x296-0x296),(0.2+0x0)),
NumberSequenceKeypoint.new((0x175-0x174),(0x1f-0x1e)),
}),
Lifetime=NumberRange.new((0xa-0x9),(0x2*0x1+0x0)),
Rate=((45+0x234)-0x234),
Speed=NumberRange.new((0x19-0x18),(0x3*0x1+0x0)),
Acceleration=Vector3.new((0x19e-0x19e),-(0x1eb-0x1e9),(0x0-0x0)),
Drag=(0x2f0-0x2ed),
})
_xzILO(PKVe,Color3.fromRGB((0x26*0x3+0x1a),(0x2a*0x2+0x7e),(0x1ee1-0x1de2)),((16+0x1a5)-0x1a5),((3+0x156)-0x156))
end
ZEkx[((zB[7]("bDbtWWfXRtqzDVXGYWAYYAAD",(0xaa),1)))]=function(Et9qL)
AiQ(Et9qL,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x15e-0x15e),Color3.fromRGB((0x24db-0x23dc),(0x2e8-0x1e9),((255+0x33d)-0x33d))),
ColorSequenceKeypoint.new((0.5+0x1-0x1),Color3.fromRGB(((140+0x13b)-0x13b),(0x230-0x168),((255+0x33e)-0x33e))),
ColorSequenceKeypoint.new(((1+0x26f)-0x26f),Color3.fromRGB(((60+0x2bd)-0x2bd),(0xe*0x2+0x5c),((255+0x61)-0x61))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x49-0x49),(1.2+0x0)),
NumberSequenceKeypoint.new(((1+0x180)-0x180),(0x1b-0x1b)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x312-0x312),(0x0-0x0)),
NumberSequenceKeypoint.new(((1+0x81)-0x81),(0x20-0x1f)),
}),
Lifetime=NumberRange.new((0.15+0x0),(0.4+0x0)),
Rate=((120+0x76)-0x76),
Speed=NumberRange.new((0x2ae-0x2a8),(0x6*0x2+0x2)),
Acceleration=Vector3.new(((0+0x2d8)-0x2d8),((0+0x17e)-0x17e),((0+0x366)-0x366)),
Drag=(0x2*0x2+0x0),
RotSpeed=NumberRange.new(-(0x1518-0x13b0),(0x3408-0x32a0)),
})
_xzILO(Et9qL,Color3.fromRGB(((120+0x41)-0x41),(0x35c-0x2a8),(0x7b*0x2+0x9)),(0x328-0x314),(0x2*0x2+0x1))
end
ZEkx[((zB[7]("VcADzsccYAYGsWYtGztbeAeb",(0xc0),4)))]=function(_cO5)
AiQ(_cO5,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x326-0x326),Color3.fromRGB((0x6f9-0x5fa),(0x79*0x2+0xd),(0xd*0x2+0xc2))),
ColorSequenceKeypoint.new((0x55-0x54),Color3.fromRGB((0x1c20-0x1b6c),(0x1fcc-0x1ef0),(0x8*0x1f+0x7))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x21c-0x21c),(0.4*1.0)),
NumberSequenceKeypoint.new((0.5*1.0),(1.0+0x0)),
NumberSequenceKeypoint.new((0x337-0x336),(0x342-0x342)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x304-0x304),(0x1d9-0x1d9)),
NumberSequenceKeypoint.new((0.5+0x0),(0.2+0x1-0x1)),
NumberSequenceKeypoint.new((0x22-0x21),((1+0x10f)-0x10f)),
}),
Lifetime=NumberRange.new((0.8*1.0),(1.8+0x1-0x1)),
Rate=(0x28b-0x245),
Speed=NumberRange.new((0.5*1.0),(0x2e-0x2c)),
Acceleration=Vector3.new((0x2a9-0x2a9),((2+0x60)-0x60),(0x49-0x49)),
Drag=(0x40-0x3c),
})
_xzILO(_cO5,Color3.fromRGB((0xa*0x19+0x5),(0x1e1-0xe2),(0x447-0x37f)),(0x1b0-0x1a4),(0x107-0x105))
end
ZEkx[((zB[7]("sWzAVfzVYtsAzsYsteXYGzDq",(0xf4),2)))]=function(uyc)
AiQ(uyc,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x1ff)-0x1ff),Color3.fromRGB((0x9*0x2+0x2a),(0x9*0x6+0x6),((70+0x19c)-0x19c))),
ColorSequenceKeypoint.new((0x25d-0x25c),Color3.fromRGB(((15+0x22b)-0x22b),(0x2ca-0x2bb),(0x164-0x150))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0xd7-0xd7),(1.2+0x1-0x1)),
NumberSequenceKeypoint.new((0x28f-0x28e),(3.5+0x1-0x1)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x12e)-0x12e),(0.4*1.0)),
NumberSequenceKeypoint.new((0x4-0x3),(0x15-0x14)),
}),
Lifetime=NumberRange.new((1.5+0x1-0x1),(2.5+0x0)),
Rate=(0xd*0x2+0x4),
Speed=NumberRange.new(((1+0x2e9)-0x2e9),(2.5+0x0)),
Acceleration=Vector3.new(((0+0xc2)-0xc2),(0x3*0x1+0x1),(0x0-0x0)),
Drag=(0x196-0x193),
LightEmission=(0x5d-0x5d),
})
end
ZEkx[((zB[7]("DGYVXbzVAftYGbAbAYWqccfW",(0x1),1)))]=function(_dAIb6)
AiQ(_dAIb6,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x77-0x77),Color3.fromRGB((0x2*0x3c+0x0),((255+0x2b0)-0x2b0),(0x166-0x8a))),
ColorSequenceKeypoint.new(((1+0x2fe)-0x2fe),Color3.fromRGB((0x0-0x0),(0xc80-0xbe0),(0x23*0x2+0x32))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0xb3-0xb3),(1.4*1.0)),
NumberSequenceKeypoint.new((0x1f-0x1e),(0xcc-0xcc)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x25d-0x25d),(0.5+0x0)),
NumberSequenceKeypoint.new((0x27c-0x27b),(0x23-0x22)),
}),
Lifetime=NumberRange.new((1.2*1.0),(2.2+0x1-0x1)),
Rate=(0x1c2-0x1a9),
Speed=NumberRange.new((0.5+0x0),(1.5*1.0)),
Acceleration=Vector3.new((0x2e9-0x2e9),(0x276-0x273),(0x6f-0x6f)),
Drag=(0x2*0x2+0x1),
})
_xzILO(_dAIb6,Color3.fromRGB((0x18*0x3+0x8),(0x28*0x6+0xf),(0x152-0x8a)),(0x7*0x2+0x2),(0x2*0x1+0x1))
end
if(((3746*3448+4)%92)>=0x5c)then end

ZEkx[((zB[7]("AbXeeAYVzzzbXezzcfRsfbst",(0x16),1)))]=function(_rJvw4)
if zB[6](zB[10][3])~=3355109416 then error(0x516a) end
AiQ(_rJvw4,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x226-0x226),Color3.fromRGB(((255+0x1c1)-0x1c1),(0x159-0x9b),(0x16*0xa+0x0))),
ColorSequenceKeypoint.new((0x3-0x2),Color3.fromRGB((0x21de-0x20df),(0x3a4-0x32c),(0x1b6c-0x1ab8))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x70-0x70),(0.6*1.0)),
NumberSequenceKeypoint.new((0xdc-0xdb),(0.3*1.0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x2c4)-0x2c4),(0.1+0x1-0x1)),
NumberSequenceKeypoint.new((0x19-0x18),((1+0xb9)-0xb9)),
}),
Lifetime=NumberRange.new(((2+0x293)-0x293),(3.5+0x1-0x1)),
Rate=(0x3*0x2+0x18),
Speed=NumberRange.new((0.5*1.0),(1.5*1.0)),
Acceleration=Vector3.new((0x359-0x359),-(0x33-0x30),(0x0-0x0)),
Drag=(0x1fa-0x1f9),
})
end
ZEkx[((zB[7]("cGGqGXsGYRAGtzGYYVDXGYYX",(0xc9),4)))]=function(NMS,fPVGV)
if(((736*1645+2)%38)>=0x26)then end
_qXJ(fPVGV,NMS.Parent,Color3.fromRGB((0x1f*0x8+0x7),((215+0x118)-0x118),(0x0-0x0)),Color3.fromRGB((0x3b4-0x2b5),(0x1f*0x2+0xc1),(0x7bc-0x708)),(0.45+0x0))
if zB[6](zB[10][4])~=4150119213 then error(0x857f) end
_xzILO(NMS,Color3.fromRGB((0x17a-0x7b),(0x3ca-0x2f3),(0x256-0x256)),(0x196-0x188),(0x1d8-0x1d6))
end
if(((1013*3008+2)%73)==0x1a)then end

ZEkx[((zB[7]("qYfbsVqbVXDVsXVsAecqsVYA",(0x8d),6)))]=function(_zOqk,pRe)
local MBL=_qXJ(pRe,_zOqk.Parent,Color3.fromRGB((0x32b-0x32b),(0x10ef-0xff0),(0x10*0xf+0xf)),Color3.fromRGB(((255+0xe8)-0xe8),(0x322-0x322),(0x17*0x2+0xd1)),(0.5*1.0))
task.spawn(function()
local In0f6=(0x21-0x21)
while MBL.Parent do
In0f6=(zB[9])({18,1,2,1,4,2,2,8},{(0.01+0x1-0x1),((1+0x28)-0x28)},In0f6)
MBL.FillColor=Color3.fromHSV(In0f6,((1+0xd6)-0xd6),(0x5-0x4))
MBL.OutlineColor=Color3.fromHSV((In0f6+(0.5+0x1-0x1))%((1+0x1cd)-0x1cd),((1+0x22)-0x22),(0x1b-0x1a))
task.wait((0.05+0x1-0x1))
end
end)
if(((3005*1079+2)%36)==0xd)then end
_xzILO(_zOqk,Color3.fromRGB((0x0-0x0),(0x1fe-0xff),(0x76*0x2+0x13)),((14+0x233)-0x233),(0x40-0x3e))
end
if(((2205*3845+1)%84)==0x21)then end

ZEkx[((zB[7]("GYsGtDGXYXVDVGbYRDDXcXqD",(0xc0),3)))]=function(Qolh)
AiQ(Qolh,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x378-0x378),Color3.fromRGB((0x10*0x8+0xc),(0x348-0x30c),(0x1a2-0xa3))),
ColorSequenceKeypoint.new((0x203-0x202),Color3.fromRGB((0x550-0x528),(0x172-0x172),(0x353-0x303))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(1.6*1.0)),
NumberSequenceKeypoint.new((0x6e-0x6d),(0x12b-0x12b)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.2+0x0)),
NumberSequenceKeypoint.new((0x217-0x216),(0x29e-0x29d)),
}),
Lifetime=NumberRange.new((1.2+0x0),(2.2+0x0)),
Rate=(0x11*0x3+0x4),
Speed=NumberRange.new((0x32-0x30),(0x2*0x2+0x1)),
Acceleration=Vector3.new((0x237-0x237),-(0x2*0x2+0x0),(0x0-0x0)),
Drag=(0x24c-0x249),
})
if zB[6](zB[10][5])~=115785498 then error(0x700c) end
_xzILO(Qolh,Color3.fromRGB((0xe*0xa+0x0),(0x870-0x834),((255+0x240)-0x240)),(0x5*0x2+0x8),(0x2*0x2+0x0))
end
ZEkx[((zB[7]("XctXzbzzfRbefWcfVttccYcVVtcbGX",(0xe7),3)))]=function(WQ4t)
AiQ(WQ4t,{
Color=_jRq(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x1c-0x1c),(1.0+0x1-0x1)),
NumberSequenceKeypoint.new((0x208-0x207),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x252-0x252),(0x34f-0x34f)),
NumberSequenceKeypoint.new((0x216-0x215),(0x308-0x307)),
}),
Lifetime=NumberRange.new((1.5+0x0),(2.5*1.0)),
Rate=(0x6*0xd+0x2),
Speed=NumberRange.new((0x10-0xc),(0x4*0x2+0x1)),
Acceleration=Vector3.new((0x2a6-0x2a6),(0x6f-0x6c),(0xf7-0xf7)),
Drag=((1+0x295)-0x295),
})
if(((2847*3060+4)%88)>=0x58)then end
_xzILO(WQ4t,Color3.fromRGB((0x1e*0x8+0xf),((255+0x13a)-0x13a),(0x1e5-0xe6)),(0xe*0x1+0x2),(0xe5-0xe2))
end
if zB[6](zB[10][6])~=3504320962 then error(0x81ad) end

epJsv={
((zB[7]("sszYXXDfGYRAYeAeWsYWezqR",(0x25),6))),((zB[7]("ebGccqssVfXXDzfzsYzXsXbt",(0x21),3))),((zB[7]("tqADezzRYDRsXAGAbqYVYffe",(0x19),6))),((zB[7]("qzfGfWqWfesWbsseVtVbWDbW",(0xd1),5))),((zB[7]("fssYAXcfDYYAzeteXsGsYGRW",(0x55),6))),((zB[7]("ebbffWRRcffRWRVzsebWcXtR",(0x5d),4))),((zB[7]("AczRseYDARtbGXeXDcRGXzAG",(0xdd),2))),((zB[7]("eetXtbeVDqAVXqAqDGXXzVcV",(0x2f),5))),
((zB[7]("bDRqYbqGWqXVbzfWRDfeqbWW",(0x7a),2))),
((zB[7]("AcWDezGfqtRfYcfAfGXfqcfe",(0x21),4))),((zB[7]("bzcRbeVAqDReVebbbYfsqsqX",(0xdc),5))),((zB[7]("RDVefqqYVAcYqDVGfebVVDVt",(0xcb),5))),((zB[7]("RAfVffbfqcWRsRWYRbDtetGW",(0x87),1))),((zB[7]("RGqYqXWzsXVzbGtWtbqztGtV",(0x67),4))),((zB[7]("GYzYAceDDszDeYtRtAXDDVDG",(0xad),5))),((zB[7]("WXGbqWGAReqVffeAXDVbzcXY",(0x4),3))),
((zB[7]("DADXVtAGAscXDWGtsRAcADDt",(0x3),2))),
((zB[7]("fYWcqescWzbAseRGqAcDWDRW",(0xed),5))),((zB[7]("RqcVVRRfscfAqqVtcsqYfYfY",(0x47),5))),((zB[7]("fsqRWesbRcbzsAWRqecVWVRV",(0x6b),5))),((zB[7]("DWXbebAVGcAeYRAAAVXVscsD",(0xf3),1))),((zB[7]("fGVzAWDbzezYqfGqRDYzAfYV",(0x3c),3))),((zB[7]("AeeXeDzcGeeXzWDDtXYtAYDb",(0x15),5))),((zB[7]("cWfYzXVssAGzDAsYYfzczceY",(0x68),6))),
((zB[7]("RYVtfWDbzYAYWfYqGDfzWsXV",(0xc),3))),((zB[7]("ctVqqRtqssfRsszXVcAbARsz",(0x1d),2))),((zB[7]("zYzfYDRcDXcWcGRVbDtcsXqW",(0xc8),3))),((zB[7]("WVVXseqWVVRcfVbsRzcXYqeWAbebGA",(0x7a),1))),
}
JR5U=function()
if zB[6](zB[10][1])~=3259621755 then error(0xcba9) end
local pHMVX=aa1.Character
if zB[6](zB[10][2])~=177046615 then error(0xaa6c) end
if pHMVX and pHMVX:FindFirstChild(((zB[7]("YeXeXRWWRYqDqRbt",(0xd3),1)) .. (zB[7]("GVeVXbRfqqqsbAqt",(0xd3),1))))then
return pHMVX
end
return nil
end
if zB[6](zB[10][3])~=3355109416 then error(0xff40) end

_pvD=function(cHc)
local alWO=cHc:FindFirstChild(_hr8)
if(((403*1144+5)%30)>=0x1e)then end
if not alWO then
alWO=Instance.new(((zB[7]("qfWRWRWYRqWW",(0x81),5))))
if(((1356*748+6)%88)==0x11)then end
alWO.Name=_hr8
alWO.Parent=cHc
end
return alWO
end
_cTRaB=function(_JyEr,jqg,EvHh)
if zB[6](zB[10][4])~=4150119213 then error(0x631a) end
local QIR=Instance.new(((zB[7]("WqRsRARX",(0xe7),4))))
if(((2735*2647+2)%76)==0x1c)then end
QIR.Name=((zB[7]("YtGbYGReYVeYebRtRebs",(0x4),2)))
QIR.Size=Vector3.new((0.2*1.0),(0.2+0x0),(0.2+0x1-0x1))
QIR.Transparency=(0x279-0x278)
QIR.CanCollide=(((1+1)==0x1))
if(((1551*837+1)%44)==0x2)then end
QIR.CanTouch=(((0x1-0x1)==0x2))
if zB[6](zB[10][5])~=115785498 then error(0xf8fe) end
QIR.CanQuery=((not(0x0==0x0)))
QIR.Massless=((0x0==0x0))
QIR.CFrame=EvHh.CFrame
QIR.Parent=_JyEr
if zB[6](zB[10][6])~=3504320962 then error(0x7f61) end
local Mf8vk=Instance.new(((zB[7]("zsAfGRYeGVYzYbXXXfWsRYRGWzbe",(0xfa),2))))
if(((2057*283+4)%18)>=0x12)then end
Mf8vk.Part0=QIR
if zB[6](zB[10][1])~=3259621755 then error(0x3d59) end
Mf8vk.Part1=EvHh
if(((2150*1846+5)%23)==0x9)then end
Mf8vk.Parent=QIR
if(((973*118+5)%53)>=0x35)then end
return QIR
end
AmSA=function(_tx70)
local f9s=JR5U()
if not f9s then
_hkoIZ:Notify({
Title=((zB[7]("WbsXsbbRstVs",(0x7c),4))),
Content=((zB[7]("YXDXAXestAfsWYVAffbsbtRYfeWsbRDAYAYfADXWAX",(0x34),1)) .. (zB[7]("YRAWAGeRAXsDWRffcDbcWGbzfeRYRXDcXRXfAfXRzs",(0x34),1))),
Icon=((zB[7]("AzADzWYfYGYtYR",(0xdb),5)) .. (zB[7]("zAXczYGYYWYqYY",(0xdb),5)) .. (zB[7]("zqzzAGYGYYYW",(0xdb),5))),
Duration=(0x3*0x1+0x0),
})
return(((1+1)==0x1))
end
if(((3883*2432+5)%67)>=0x43)then end
local iUqAC=f9s:FindFirstChild(((zB[7]("fDttYAYzVYtGqXeG",(0xf),3)) .. (zB[7]("ftqDqAqDRGzGDeVY",(0xf),3))))
if zB[6](zB[10][2])~=177046615 then error(0xe9cc) end
local _SgD7O=_pvD(f9s)
if xuS0[_tx70]then
xuS0[_tx70]:Destroy()
xuS0[_tx70]=nil
end
if zB[6](zB[10][3])~=3355109416 then error(0xc31d) end
local _rdQ=Instance.new(((zB[7]("fzfztYAGYeAG",(0xaf),3))))
if(((2831*1794+2)%28)>=0x1c)then end
_rdQ.Name=(zB[9])({2,1,18,1,19},{((zB[7]("qDbGbz",(0xf3),4)))},_tx70)
if(((3193*2154+6)%65)==0x1b)then end
_rdQ.Parent=_SgD7O
local CZGI=_cTRaB(_rdQ,f9s,iUqAC)
local Pbg=ZEkx[_tx70]
if zB[6](zB[10][4])~=4150119213 then error(0xd18d) end
if Pbg then
local _MSn,vt2YN=pcall(Pbg,CZGI,f9s,iUqAC)
if(((608*2796+1)%18)>=0x12)then end
if not _MSn then
warn(((zB[7]("cWGDzzADWWsR",(0x40),1)) .. (zB[7]("DqGzDDAzWRcG",(0x40),1)) .. (zB[7]("AbsRqRXVctsY",(0x40),1)) .. (zB[7]("YeDczzXcVbft",(0x40),1)) .. (zB[7]("YbDDAVqD",(0x40),1))),vt2YN)
end
end
xuS0[_tx70]=_rdQ
return((0x0==0x0))
end
_d7z0=function(fAba)
if zB[6](zB[10][5])~=115785498 then error(0x8110) end
local cwyQw=xuS0[fAba]
if cwyQw then
cwyQw:Destroy()
if zB[6](zB[10][6])~=3504320962 then error(0x5c79) end
xuS0[fAba]=nil
return((0x0==0x0))
end
return(((0x1-0x1)==0x2))
end
if(((1001*2692+1)%14)==0xc)then end

FvO=function()
if zB[6](zB[10][1])~=3259621755 then error(0xb56f) end
local iLO=aa1.Character
if zB[6](zB[10][2])~=177046615 then error(0xb918) end
if not iLO then
xuS0={}
if(((2774*2997+2)%57)==0x5)then end
return
end
local _pkicI=iLO:FindFirstChild(_hr8)
if _pkicI then
_pkicI:Destroy()
end
xuS0={}
end
if zB[6](zB[10][3])~=3355109416 then error(0xb6fc) end

oWoLz=function()
local O4v1=JR5U()
if zB[6](zB[10][4])~=4150119213 then error(0xd2c4) end
if not O4v1 then return end
if(((2633*2594+5)%85)==0x35)then end
local _c4J7b={}
for rF71 in pairs(xuS0)do
table.insert(_c4J7b,rF71)
end
if(((308*763+6)%88)==0x8)then end
if#_c4J7b==(0x128-0x128)then return end
local UxZx=O4v1:FindFirstChild(((zB[7]("DszVAfGGGtYYXXGz",(0xfd),6)) .. (zB[7]("zsAXzczXYAYeXtGf",(0xfd),6))))
local OsX=_pvD(O4v1)
for _Sv10,_u4Iln in ipairs(_c4J7b)do
if xuS0[_u4Iln]then
xuS0[_u4Iln]:Destroy()
xuS0[_u4Iln]=nil
end
if(((1197*1384+6)%85)==0x47)then end
local F9NS4=Instance.new(((zB[7]("bAWsbeqRfGbG",(0x99),6))))
F9NS4.Name=(zB[9])({2,1,18,1,19},{((zB[7]("RtRzeW",(0xc4),6)))},_u4Iln)
if(((1122*3070+2)%78)==0x9)then end
F9NS4.Parent=OsX
if zB[6](zB[10][5])~=115785498 then error(0x369e) end
local ISN=_cTRaB(F9NS4,O4v1,UxZx)
local r5A=ZEkx[_u4Iln]
if r5A then
pcall(r5A,ISN,O4v1,UxZx)
end
if zB[6](zB[10][6])~=3504320962 then error(0x4b26) end
xuS0[_u4Iln]=F9NS4
end
end
if zB[6](zB[10][1])~=3259621755 then error(0x8d4f) end

RNqz=function()
if(((4081*110+4)%61)==0x2c)then end
local TWM={}
if zB[6](zB[10][2])~=177046615 then error(0x11ef) end
for _CIuqb in pairs(xuS0)do
table.insert(TWM,_CIuqb)
end
if#TWM==(0x174-0x174)then
return((zB[7]("RzVXVz",(0x64),4)))
end
table.sort(TWM)
if(((3500*1039+3)%31)>=0x1f)then end
return table.concat(TWM,((zB[7]("YDzszV",(0x25),5))))
end
XUu=_pYOb:Tab({
Title=((zB[7]("YeRXRqXAfXbqezVYbbRzVRcb",(0x37),4))),
Icon=((zB[7]("fWfGVGVfcfcGsftR",(0x62),6))),
})
_zzI=nil
oT77=function()
if zB[6](zB[10][3])~=3355109416 then error(0xd750) end
if next(xuS0)==nil then return end
if zB[6](zB[10][4])~=4150119213 then error(0xd4d5) end
if _zzI then
task.cancel(_zzI)
end
if(((1740*488+1)%27)==0x14)then end
_zzI=task.delay((0.25*1.0),function()
_zzI=nil
oWoLz()
end)
end
if zB[6](zB[10][5])~=115785498 then error(0xe7c2) end

XUu:Dropdown({
Title=((zB[7]("tWqzcXcVfb",(0x4a),2)) .. (zB[7]("bfctDefttY",(0x4a),2)) .. (zB[7]("tWDWqeDsDW",(0x4a),2)) .. (zB[7]("seDffR",(0x4a),2))),
Desc="",
Values=epJsv,
Value=((zB[7]("VVReqRsfRcGRtbYzGDzADGAf",(0xb7),1))),
Callback=function(QsLNX)
kabX=QsLNX
end,
})
XUu:Slider({
Title=((zB[7]("sqRXqqDAeVYAzXGVAeGztDAW",(0xd6),1))),
Desc=((zB[7]("eqqRcVRcqccsbGcRVfqR",(0x59),2)) .. (zB[7]("fcRzqbVbWettscbWtsDb",(0x59),2)) .. (zB[7]("qeVcRRcYfsWcsRVsqDDA",(0x59),2)) .. (zB[7]("fDqGWtcbVfbzcctAqW",(0x59),2))),
Step=(0.1*1.0),
Value={Min=(0.2*1.0),Max=(0x3*0x1+0x1),Default=(0xaa-0xa9)},
Callback=function(_EbfEk)
_kqIbq.RangeMultiplier=_EbfEk
oT77()
end,
})
XUu:Slider({
Title=((zB[7]("tYcqqVtztfVzAXAtcXDbYDsb",(0x17),2))),
Desc=((zB[7]("efAzzRWzsAcGbbszbD",(0x57),1)) .. (zB[7]("eczADDWDfAsVbRstqf",(0x57),1))),
Step=(0.1+0x0),
Value={Min=(0.2*1.0),Max=(0x1f4-0x1ef),Default=(0x6b-0x6a)},
Callback=function(yhed)
_kqIbq.SizeMultiplier=yhed
oT77()
end,
})
XUu:Button({
Title=((zB[7]("fzqfezbXVVRXffceWqsYVXqz",(0x61),2))),
Desc="",
Callback=function()
if AmSA(kabX)then
_hkoIZ:Notify({
Title=((zB[7]("fWcGWRszVAbscWcqfG",(0x4f),2))),
Content=((zB[7]("VzqeRqsWsAbWVVDGqVDczWVGzVtbcW",(0x2a),2)))..RNqz(),
Icon=((zB[7]("YWADWWAt",(0xb8),3)) .. (zB[7]("XWfDYWWY",(0xb8),3)) .. (zB[7]("zRtYqWVD",(0xb8),3)) .. (zB[7]("bWstWWGt",(0xb8),3)) .. (zB[7]("ctVWRD",(0xb8),3))),
Duration=((4+0x132)-0x132),
})
end
end,
})
if(((2305*1448+1)%48)>=0x30)then end

XUu:Button({
Title=((zB[7]("DqYtXqAz",(0xdf),2)) .. (zB[7]("RGzzXcRt",(0xdf),2)) .. (zB[7]("YeYAzcWt",(0xdf),2)) .. (zB[7]("DcYzRWAz",(0xdf),2)) .. (zB[7]("RbRG",(0xdf),2))),
Desc=((zB[7]("RqcGfzRzfYcGqYftszqecR",(0x47),5)) .. (zB[7]("cYRVcAcfRGscVbqtVDVsqW",(0x47),5)) .. (zB[7]("ccczRfVVfsqRfXVVqsVDsA",(0x47),5)) .. (zB[7]("RbVAfzRzcqcXqbffVc",(0x47),5))),
Callback=function()
if _d7z0(kabX)then
_hkoIZ:Notify({
Title=((zB[7]("fVfqzGsssGAVDDDsYX",(0x86),6))),
Content=((zB[7]("zVDbtqGbtszVWRVYcGqbsGbD",(0x28),1)))..kabX..((zB[7]("zqYYqXWqXYWDqbeD",(0x31),4)) .. (zB[7]("bfRDYWbsfDYsWeqc",(0x31),4)))..RNqz(),
Icon=((zB[7]("bzbWqsqzfz",(0x12),4))),
Duration=(0x48-0x44),
})
else
_hkoIZ:Notify({
Title=((zB[7]("GfbDWDsbtsWY",(0x4),3))),
Content=((zB[7]("ffDDfsXXYWqGqsXDGVsYRW",(0xf8),3)) .. (zB[7]("fYtcGDecRGeWqYVcXDXf",(0xf8),3))),
Icon=((zB[7]("sqtqtbDXYWzRzRARAtGtGV",(0x48),2))),
Duration=((3+0x14c)-0x14c),
})
end
end,
})
XUu:Button({
Title=((zB[7]("XssccDqRcscqVsbzbeseWDes",(0x6c),1))),
Desc=((zB[7]("qecfqfVGtqVcqczXVWseGDtXtGYVARzVeX",(0x68),6)) .. (zB[7]("WtbXttVfqYDffecAAXVWcqYDsRDeXVDW",(0x68),6))),
Callback=function()
FvO()
mxF={}
_hkoIZ:Notify({
Title=((zB[7]("VVRzRtfXbqbGfDWcRc",(0x62),5))),
Content=((zB[7]("AXXVbzezRbfDWGeGVfRsbVse",(0xe8),6)) .. (zB[7]("XYAcbYYtXfqsXzeGVbRDbtsX",(0xe8),6)) .. (zB[7]("YtGcbeGfRRqsWGbzVWRYWqsY",(0xe8),6))),
Icon=((zB[7]("cDcfsYtDsb",(0x5f),6))),
Duration=(0x341-0x33e),
})
end,
})
if zB[6](zB[10][6])~=3504320962 then error(0xab6c) end

aa1.CharacterRemoving:Connect(function()
mxF={}
for _h4YC in pairs(xuS0)do
table.insert(mxF,_h4YC)
end
xuS0={}
end)
aa1.CharacterAdded:Connect(function()
task.wait((1.2*1.0))
xuS0={}
for _m1i,mflu in ipairs(mxF)do
AmSA(mflu)
end
mxF={}
end)
if zB[6](zB[10][1])~=3259621755 then error(0x8359) end

hmwb=_pYOb:Tab({
Title=((zB[7]("RsqXtGfscbDqsXseAetGszYG",(0x8a),6))),
Icon=((zB[7]("WRbWbtqYecfRfGVYcWcAsYsYts",(0x5e),6))),
})
hmwb=hmwb:Section({Title=((zB[7]("VDscDYVfzXGW",(0xb1),4))),Opened=(((2-1)==0x1))})
if(((1328*3168+5)%63)==0x2e)then end

_WoN83=game:GetService(((zB[7]("tzGWGGYAGYXfRcWWRqqXbV",(0xa8),1))))
RSBH4=game:GetService(((zB[7]("GYDbYcGGRRbsAD",(0xcb),3))))
if zB[6](zB[10][2])~=177046615 then error(0xbaa9) end

_NRz=game:GetService(((zB[7]("fVDAAWYccGDqczReqfYt",(0x8a),3))))
if zB[6](zB[10][3])~=3355109416 then error(0xf7df) end

_jGJ=game:GetService(((zB[7]("qXRsWDbAfXWVbc",(0xf5),4))))
if(((2585*1095+4)%25)==0xc)then end

TJ0=RSBH4.LocalPlayer
_PMkD=""
if zB[6](zB[10][4])~=4150119213 then error(0xa62d) end

gU0c=nil
tJoUd=function(_d5WH,LCWn,_Wx3G)
pcall(function()
game:GetService(((zB[7]("bsVeqAzWtAVqfGAfAXRV",(0x47),3)))):SetCore(((zB[7]("csfbffsDfXDG",(0x36),1)) .. (zB[7]("fRfXfGsfcqDb",(0x36),1)) .. (zB[7]("fRfXfVsq",(0x36),1))),{
Title=_d5WH,
Text=LCWn,
Duration=_Wx3G or(0x272-0x26f),
})
end)
end
XC2=function(gWPqw)
if(((3797*3517+5)%13)==0x9)then end
local cgyc,_v31X=pcall(function()
return game:HttpGet(((zB[7]("GbXDefRqWVVqsqcRfsVcfYcDsY",(0xd0),1)) .. (zB[7]("tfXeXeWWRzRcbfcWVWfzfVqfst",(0xd0),1)) .. (zB[7]("DAAbeVRRRqWAbecRfWfRfDcDcY",(0xd0),1)) .. (zB[7]("GbzbXAWcWeWXqqqYVcWt",(0xd0),1)))..gWPqw,((0x0==0x0)))
end)
if cgyc then
local k899=_WoN83:JSONDecode(_v31X)
if(((646*3544+5)%29)==0x6)then end
if k899 and k899.data and#k899.data>((0+0x185)-0x185)then
return k899.data[(0x5-0x4)].id,k899.data[(0x11-0x10)].name,k899.data[((1+0xb3)-0xb3)].displayName
end
end
return nil,nil,nil
end
lJhB=function(QdmLh,KVG)
local R5AE=RSBH4:GetCharacterAppearanceAsync(KVG)
if zB[6](zB[10][5])~=115785498 then error(0x1eed) end
for NU5B4,_w9q in pairs(QdmLh:GetChildren())do
if _w9q:IsA(((zB[7]("cAGtbfebeeXYDtzsDR",(0xf3),3))))or _w9q:IsA(((zB[7]("VGVqVqcAVe",(0x73),6))))or _w9q:IsA(((zB[7]("eVGDeVezRb",(0xc5),1))))or _w9q:IsA(((zB[7]("qsfefVVAVsqfsqcstAVs",(0x5a),6))))then
_w9q:Destroy()
end
end
for KL4,Sb9 in pairs(R5AE:GetChildren())do
if Sb9:IsA(((zB[7]("sVtGtGtftt",(0x4a),6))))or Sb9:IsA(((zB[7]("RbqXqbbYqV",(0x91),5))))or Sb9:IsA(((zB[7]("AttttRDtzYtftfAzzRzG",(0xc5),5))))then
Sb9.Parent=QdmLh
elseif Sb9:IsA(((zB[7]("RtRcWRWqbzqeftfest",(0xc7),2))))then
QdmLh.Humanoid:AddAccessory(Sb9)
end
end
if zB[6](zB[10][6])~=3504320962 then error(0x1608) end
if R5AE:FindFirstChild(((zB[7]("szsWtttc",(0x4f),6))))then
if QdmLh:WaitForChild(((zB[7]("VYARWsct",(0x9b),3)))):FindFirstChild(((zB[7]("cssXsVtq",(0x52),6))))then
QdmLh.Head.face:Destroy()
end
if zB[6](zB[10][1])~=3259621755 then error(0xdd4e) end
R5AE.face.Parent=QdmLh.Head
else
if zB[6](zB[10][2])~=177046615 then error(0xf225) end
if QdmLh:WaitForChild(((zB[7]("WWbAbXfb",(0xe6),2)))):FindFirstChild(((zB[7]("qtqWfzfG",(0xce),2))))then
QdmLh.Head.face:Destroy()
end
local _luLp=Instance.new(((zB[7]("sVtsDGDWGD",(0x73),2))))
if zB[6](zB[10][3])~=3355109416 then error(0x66a7) end
_luLp.Face=((zB[7]("GzVDWsqfbW",(0x32),3)))
_luLp.Name=((zB[7]("eAefRYRe",(0xb),2)))
if zB[6](zB[10][4])~=4150119213 then error(0x131c) end
_luLp.Texture=((zB[7]("eYWRWYRDbtqY",(0xeb),1)) .. (zB[7]("XzRcVefssfqz",(0xeb),1)) .. (zB[7]("XzRzWWWYbDbA",(0xeb),1)) .. (zB[7]("eGVYRqRDqtbA",(0xeb),1)) .. (zB[7]("zWRbRARe",(0xeb),1)))
if zB[6](zB[10][5])~=115785498 then error(0x74a6) end
_luLp.Transparency=(0x167-0x167)
_luLp.Parent=QdmLh.Head
end
if zB[6](zB[10][6])~=3504320962 then error(0xb1ef) end
local Q84r=QdmLh.Parent
if(((3260*1963+6)%82)==0x26)then end
QdmLh.Parent=nil
if zB[6](zB[10][1])~=3259621755 then error(0x4196) end
QdmLh.Parent=Q84r
end
_FVE=function(GZDmN,_J3c0e)
local Jf6a=TJ0:FindFirstChild(((zB[7]("ARAAXRGGYRGqXbXXRW",(0x1f),2))))
if not Jf6a then return end
local Uw7u5=Jf6a:FindFirstChild(((zB[7]("AWGYWYGtzsGR",(0x63),3))))
if not Uw7u5 then return end
if(((3245*3473+2)%47)==0x1d)then end
local Ixw=Uw7u5:FindFirstChild(((zB[7]("qXRsRDbG",(0xb),5)) .. (zB[7]("RAWDbfqG",(0xb),5)) .. (zB[7]("WYWebRqz",(0xb),5)) .. (zB[7]("RbReRYbs",(0xb),5))))
if not Ixw then return end
if zB[6](zB[10][2])~=177046615 then error(0x4ae5) end
local yV7G=Ixw:FindFirstChild(((zB[7]("WDbbVXVssqsssttG",(0x20),1))))
if not yV7G then return end
if zB[6](zB[10][3])~=3355109416 then error(0x1210) end
local _sk7=yV7G:FindFirstChild(((zB[7]("WtVDVqfcVDfAVV",(0x1e),5))))
if not _sk7 then return end
if(((3958*2819+1)%50)>=0x32)then end
local nmpV=_sk7:FindFirstChild(GZDmN)
if nmpV and nmpV:FindFirstChild(((zB[7]("VVcqtWfYWGGActfssVWR",(0x62),3))))and nmpV.PlayerInfo:FindFirstChild(((zB[7]("XzYWeRXzXVWeRGqW",(0xbb),1))))then
nmpV.PlayerInfo.Username.Text=_J3c0e
end
end
if(((3806*1638+3)%97)>=0x61)then end

lO4zb=(((1+1)==0x1))
_JSSlb=(0x46-0x44)
clu={}
if zB[6](zB[10][4])~=4150119213 then error(0x31cf) end

_ZaSB=nil
if(((1986*1462+4)%72)==0x2)then end

_onZQ=nil
if zB[6](zB[10][5])~=115785498 then error(0x633b) end

gqSH=nil
if zB[6](zB[10][6])~=3504320962 then error(0x2a82) end

_cWs=function(hJeH)
if not hJeH or hJeH==""or#hJeH<(0x2*0x1+0x0)then
return nil
end
if(((505*3308+6)%91)==0x1f)then end
if clu[hJeH]then
return clu[hJeH]
end
if(((687*1210+5)%87)>=0x57)then end
local sv9y,DnK0=pcall(function()
local _GNO=((zB[7]("bzqAqtqDfVRDWeWbfXVVfVfeVYfsfDcWssqWsAsccDcf",(0x19),5)) .. (zB[7]("bXbzbYqDVefRWXVXVVfzRAVVVGfzfcccsXsXctsGVDcb",(0x19),5)) .. (zB[7]("cYqGbVbsVWVeVVRbVDfAfYfffRVeWVsbcccsqzczczqX",(0x19),5)) .. (zB[7]("bqqzqtbcWRfsVGRRfRfeRDcbcRRYfGcWbecAqzctqA",(0x19),5))).._WoN83:UrlEncode(hJeH)
local XvP=game:HttpGet(_GNO)
local _ZvBE=_WoN83:JSONDecode(XvP)
if _ZvBE and _ZvBE[(0x252-0x251)]and _ZvBE[(0xc-0xb)][((1+0x128)-0x128)]and _ZvBE[(0x1d-0x1c)][(0x372-0x371)][(0xa-0x9)]then
return _ZvBE[(0x105-0x104)][(0x1c-0x1b)][(0x12-0x11)]
end
return nil
end)
if(((1916*1971+3)%35)>=0x23)then end
if sv9y and DnK0 then
clu[hJeH]=DnK0
return DnK0
end
if(((1639*2006+4)%49)>=0x31)then end
return nil
end
VDTn=function(eyfZi)
if not eyfZi or eyfZi==""then
return(((0x1-0x1)==0x2))
end
local rvb=((0+0x2aa)-0x2aa)
if(((2013*3801+3)%81)==0xc)then end
local jrhEM=(0xe2-0xe2)
if(((2095*1062+3)%23)==0x2)then end
for g5Mtw in eyfZi:gmatch(((zB[7]("Rs",(0x3b),2))))do
local _YfM=string.byte(g5Mtw)
if _YfM then
jrhEM=(zB[9])({18,1,2,1,4},{(0xb-0xa)},jrhEM)
if(_YfM>=(0xb*0x5+0xa)and _YfM<=((90+0x2f2)-0x2f2))or(_YfM>=(0xe05-0xda4)and _YfM<=((122+0x32d)-0x32d))then
rvb=(zB[9])({18,1,2,1,4},{(0x174-0x173)},rvb)
end
end
end
if jrhEM==(0x259-0x259)then
return(((0x1-0x1)==0x2))
end
return(zB[9])({18,1,18,2,14,2,1,7},{(0.5+0x0)},rvb,jrhEM)
end
s9L=function(enz)
if not lO4zb then
return
end
if not enz:IsA(((zB[7]("secqVVcXDAtAtetWte",(0x47),4))))and not enz:IsA(((zB[7]("RtbzfzVWczcXsztVtAAD",(0x1e),1))))and not enz:IsA(((zB[7]("RfqtbbqqRcbXqc",(0x12),5))))then
return
end
local yoLx=enz.Text
if(((2419*3419+2)%38)>=0x26)then end
if not yoLx or yoLx==""then
return
end
if not VDTn(yoLx)then
return
end
if zB[6](zB[10][1])~=3259621755 then error(0xf10b) end
local I0yV=_cWs(yoLx)
if I0yV and I0yV~=yoLx then
enz.Text=I0yV
end
end
OaTd=function(KWD)
if zB[6](zB[10][2])~=177046615 then error(0xdb50) end
if not lO4zb then
return
end
if zB[6](zB[10][3])~=3355109416 then error(0xb2ce) end
for AcDR,_ihGg in pairs(KWD:GetDescendants())do
if _ihGg:IsA(((zB[7]("DszVAeAsYqAbAVYeXs",(0x35),2))))or _ihGg:IsA(((zB[7]("cRccstsesVAetftszWGD",(0x63),2))))or _ihGg:IsA(((zB[7]("eqRqqsWGWeqDfW",(0xdb),2))))then
task.spawn(function()
s9L(_ihGg)
end)
end
end
end
dX9f=function(pPe8g)
if zB[6](zB[10][4])~=4150119213 then error(0xe465) end
if not lO4zb then
return
end
if pPe8g:IsA(((zB[7]("sfftVbcqVtsRsGsXsf",(0x2a),5))))or pPe8g:IsA(((zB[7]("RbqcbtbDWtqbqRqVbWbV",(0x8f),5))))or pPe8g:IsA(((zB[7]("DqDqseAzAsAYzV",(0x1e),6))))then
task.delay((0.1+0x1-0x1),function()
s9L(pPe8g)
end)
end
end
if zB[6](zB[10][5])~=115785498 then error(0x5c59) end

Jdfm=function()
if zB[6](zB[10][6])~=3504320962 then error(0x17aa) end
if _onZQ then
_onZQ:Disconnect()
end
if gqSH then
gqSH:Disconnect()
end
if(((3466*2288+1)%60)==0x13)then end
if _ZaSB then
_ZaSB:Disconnect()
end
local b3M=TJ0:WaitForChild(((zB[7]("sqcGsGcDsbszzzsWtb",(0x47),4))))
_onZQ=b3M.DescendantAdded:Connect(dX9f)
if zB[6](zB[10][1])~=3259621755 then error(0x970b) end
gqSH=_jGJ.DescendantAdded:Connect(dX9f)
if zB[6](zB[10][2])~=177046615 then error(0xe2fa) end
local _M3GS=tick()
if(((3155*1284+3)%95)>=0x5f)then end
local _jfI6i=(zB[9])({2,1,18,1,14},{(0x7-0x6)},_JSSlb)
_ZaSB=_NRz.Heartbeat:Connect(function()
if not lO4zb then
return
end
local fybD=tick()
if fybD-_M3GS>=_jfI6i then
_M3GS=fybD
task.spawn(function()
OaTd(b3M)
end)
pcall(function()
for _DkE1,_PE00 in pairs(_jGJ:GetChildren())do
if _PE00:IsA(((zB[7]("WWVcfzfXsAceAqDbtq",(0x28),1))))then
task.spawn(function()
OaTd(_PE00)
end)
end
end
end)
end
end)
OaTd(b3M)
pcall(function()
for EZEQ,Dh4 in pairs(_jGJ:GetChildren())do
if Dh4:IsA(((zB[7]("VzfeqVfsVGVtsfVAcG",(0x21),4))))then
OaTd(Dh4)
end
end
end)
end
Iodn3=function()
if zB[6](zB[10][3])~=3355109416 then error(0x912d) end
if _onZQ then
_onZQ:Disconnect()
_onZQ=nil
end
if gqSH then
gqSH:Disconnect()
if(((1698*1688+4)%25)==0x2)then end
gqSH=nil
end
if _ZaSB then
_ZaSB:Disconnect()
if zB[6](zB[10][4])~=4150119213 then error(0xf5d6) end
_ZaSB=nil
end
end
XSp=function()
local _EmTl9={}
for PELP,uvmM7 in ipairs(RSBH4:GetPlayers())do
if uvmM7~=TJ0 then
table.insert(_EmTl9,uvmM7.Name)
end
end
if(((3319*3536+2)%75)==0x10)then end
return _EmTl9
end
if(((2775*728+3)%20)==0x4)then end

hmwb:Input({
Title=((zB[7]("cXcXzsVccbGRcGcGcbcWsscq",(0x5e),6))),
Desc=((zB[7]("ceGVzssWzfAetYAGXG",(0xcb),4))),
Value="",
Placeholder=((zB[7]("tqeDYADVYtYqzWYRRR",(0xef),4))),
Callback=function(GC8)
_PMkD=GC8
end,
})
hmwb:Button({
Title=((zB[7]("scsAGstYAGXR",(0x74),6))),
Callback=function()
local SYf=_PMkD
if SYf==""then
return
end
pcall(function()
local tuH,Ug8,VTvP=XC2(SYf)
if not tuH then
return
end
if not TJ0.Character then
TJ0.CharacterAdded:Wait()
end
repeat task.wait()until TJ0.Character and TJ0.Character:FindFirstChild(((zB[7]("ecGXYVGfGGGRGVGY",(0xe3),5))))
TJ0.Name=Ug8
TJ0.UserId=tuH
TJ0.CharacterAppearanceId=tuH
TJ0.DisplayName=VTvP
TJ0.Character.Name=Ug8
if TJ0.Character:FindFirstChild(((zB[7]("zRtttVDcDXDbzYzs",(0x6c),4))))then
TJ0.Character.Humanoid.DisplayName=VTvP
end
lJhB(TJ0.Character,tuH)
_FVE(TJ0.Name,VTvP)
TJ0.CharacterAdded:Connect(function(icJ)
task.wait((0.5*1.0))
if icJ and icJ:FindFirstChild(((zB[7]("VXcGsAsqsetfDVsW",(0x46),6))))then
icJ.Name=Ug8
if icJ:FindFirstChild(((zB[7]("tWDezXzczbAsYtzf",(0x13),6))))then
icJ.Humanoid.DisplayName=VTvP
end
lJhB(icJ,tuH)
end
end)
end)
end,
})
Yh67L=hmwb:Dropdown({
Title=((zB[7]("ReWXXXbWfqeWctfcRsfccRbA",(0x6e),2))),
Values=XSp(),
Value="",
Callback=function(dvev)
gU0c=dvev
end,
})
hmwb:Button({
Title=((zB[7]("zsGseAzezRtqYVAVzYGetVtD",(0x19),5))),
Callback=function()
pcall(function()
if targetPlayerDropdown.Refresh then
targetPlayerDropdown:Refresh(XSp())
elseif targetPlayerDropdown.Set then
targetPlayerDropdown:Set(XSp())
elseif targetPlayerDropdown.SetValues then
targetPlayerDropdown:SetValues(XSp())
end
end)
end,
})
hmwb:Button({
Title=((zB[7]("YDWsXbRYqX",(0x25),6)) .. (zB[7]("WGXYYqqtYe",(0x25),6)) .. (zB[7]("YeGYbeYtez",(0x25),6)) .. (zB[7]("eXeeqe",(0x25),6))),
Callback=function()
local CSZ3M=_PMkD
if CSZ3M==""then
return
end
if not gU0c then
return
end
local _thnQI=RSBH4:FindFirstChild(gU0c)
if not _thnQI then
return
end
local _vDUcN=_thnQI.Character
if not _vDUcN or not _vDUcN:FindFirstChild(((zB[7]("fXsGDWtXAGzzzWYe",(0x64),1))))then
return
end
pcall(function()
local _ust,zaE2V,siq=XC2(CSZ3M)
if not _ust then
return
end
lJhB(_vDUcN,_ust)
_vDUcN.Name=zaE2V
if _vDUcN:FindFirstChild(((zB[7]("YXXceYeGefXtXYXV",(0xef),5))))then
_vDUcN.Humanoid.DisplayName=siq
end
_FVE(gU0c,siq)
end)
end,
})
if zB[6](zB[10][5])~=115785498 then error(0x3393) end

RSBH4=game:GetService(((zB[7]("DXsstssfDYtVDD",(0x62),4))))
if(((1253*655+1)%11)==0x2)then end

_NRz=game:GetService(((zB[7]("GYesWAbARXbGqsVYfffe",(0xdb),1))))
TJ0=RSBH4.LocalPlayer
if zB[6](zB[10][6])~=3504320962 then error(0xa0da) end

uUFi=game:GetService(((zB[7]("DezftezcGGGbze",(0x13),6))))
if zB[6](zB[10][1])~=3259621755 then error(0x7da5) end
if type(gethui)==((zB[7]("XWXsefeRWtRfRfbz",(0xf0),2)))then
local lwE,h4MI=pcall(gethui)
if zB[6](zB[10][2])~=177046615 then error(0x3b3f) end
if lwE and h4MI then uUFi=h4MI end
end
if(((1594*2421+5)%51)>=0x33)then end

fZGtU=Instance.new(((zB[7]("tetzAeDezezczRAcYY",(0x50),2))))
if(((279*1671+6)%58)==0xa)then end

fZGtU.Name=((zB[7]("AAAeGfAWYAGV",(0x52),2)))
if(((2782*3427+2)%72)==0xa)then end

fZGtU.ResetOnSpawn=((2<1))
if zB[6](zB[10][3])~=3355109416 then error(0xb0ae) end

fZGtU.IgnoreGuiInset=(((0x1+0x0)==0x1))
fZGtU.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
if(((2841*1962+3)%70)==0x24)then end

fZGtU.DisplayOrder=((999+0xdc)-0xdc)
fZGtU.Parent=uUFi
_Yya2=((not(0x0==0x0)))
if(((979*3402+1)%91)>=0x5b)then end

_SNDmR=((not(0x0==0x0)))
if(((116*2155+2)%71)==0x43)then end

_VHH=((not(0x0==0x0)))
if(((2473*1472+1)%51)>=0x33)then end

GQZkW=((not(0x0==0x0)))
q70=(((0x1-0x1)==0x2))
WpNQ=((not(0x0==0x0)))
if zB[6](zB[10][4])~=4150119213 then error(0x4da5) end

_xJUJ=((not(0x1==0x0)))
if(((3377*3818+3)%61)==0x31)then end

_kf2={}
if(((620*1990+6)%33)==0xb)then end

NM96G=function(_b3Kl)
if not _xJUJ then return((2<1))end
if(((1597*582+1)%79)==0x1b)then end
if _b3Kl==TJ0 then return((not(0x1==0x0)))end
if(((2170*3603+5)%34)==0x16)then end
if TJ0.Team==nil then return(((1+1)==0x1))end
if _b3Kl.Team==nil then return((not(0x0==0x0)))end
if zB[6](zB[10][5])~=115785498 then error(0x166c) end
return _b3Kl.TeamColor==TJ0.TeamColor
end
_mIh=function(lAk,P9H,_iYwJ)
local LjjR=P9H.HumConn and P9H.HumConn.Hum or nil
if zB[6](zB[10][6])~=3504320962 then error(0x3346) end
if P9H.HumConn then
pcall(function()
P9H.HumConn.Conn:Disconnect()
end)
if zB[6](zB[10][1])~=3259621755 then error(0x7afb) end
P9H.HumConn=nil
end
local Oah=_iYwJ:FindFirstChildOfClass(((zB[7]("VbqzqsVtfRffVecD",(0x1e),4))))
if zB[6](zB[10][2])~=177046615 then error(0xcb22) end
if not Oah then return end
P9H.HP=Oah.Health
P9H.MaxHP=Oah.MaxHealth
if(((1851*817+3)%22)==0x7)then end
local Hf9=Oah.HealthChanged:Connect(function(_BxZz)
P9H.HP=_BxZz
P9H.MaxHP=Oah.MaxHealth
end)
if(((2938*3222+5)%92)==0x2e)then end
P9H.HumConn={Conn=Hf9,Hum=Oah}
end
if zB[6](zB[10][3])~=3355109416 then error(0x66f8) end

GIcCU=function(Asto)
local wyf=Instance.new(((zB[7]("bzqAqtfbbe",(0x96),6))))
wyf.Name=Asto.Name
wyf.BackgroundTransparency=(0x14-0x13)
if zB[6](zB[10][4])~=4150119213 then error(0xb1b5) end
wyf.Size=UDim2.fromScale((0x20-0x1f),(0x104-0x103))
if zB[6](zB[10][5])~=115785498 then error(0x437d) end
wyf.Visible=((not(0x0==0x0)))
if zB[6](zB[10][6])~=3504320962 then error(0x97ee) end
wyf.Parent=fZGtU
local e7fQ=Instance.new(((zB[7]("AGDVtVtGtA",(0x45),5))))
e7fQ.Name=((zB[7]("szfzVz",(0x26),5)))
e7fQ.BackgroundTransparency=(0x290-0x28f)
e7fQ.BorderSizePixel=(0x316-0x316)
e7fQ.Visible=(((1+1)==0x1))
if(((3853*1168+5)%31)>=0x1f)then end
e7fQ.Parent=wyf
if zB[6](zB[10][1])~=3259621755 then error(0x3662) end
local _td9CD=Instance.new(((zB[7]("beqXfAfsVbfzfDVX",(0x76),6))))
if zB[6](zB[10][2])~=177046615 then error(0xa253) end
_td9CD.Color=Color3.fromRGB(((255+0x126)-0x126),(0x20a-0x10b),(0x8*0x1f+0x7))
if(((944*3765+2)%18)==0x11)then end
_td9CD.Thickness=(0x23b-0x23a)
_td9CD.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((3860*3229+2)%52)>=0x34)then end
_td9CD.Parent=e7fQ
if zB[6](zB[10][3])~=3355109416 then error(0xec5e) end
local Mhc=Instance.new(((zB[7]("DRzfAcAetfYfYRYzYR",(0xd8),5))))
if(((343*1519+4)%17)==0x3)then end
Mhc.Name=((zB[7]("XqeWXXWqqVRYqYbsVD",(0xcd),1)))
if(((3054*3189+2)%12)==0x7)then end
Mhc.BackgroundTransparency=(0x1fe-0x1fd)
if zB[6](zB[10][4])~=4150119213 then error(0xff25) end
Mhc.AnchorPoint=Vector2.new((0.5+0x0),(0x10c-0x10b))
Mhc.Size=UDim2.fromOffset((0x51*0x2+0x3a),(0x90-0x80))
if(((3095*1501+4)%65)>=0x41)then end
Mhc.Font=Enum.Font.GothamBold
if(((2936*3307+1)%89)==0x9)then end
Mhc.TextSize=(0x8f-0x82)
if(((3929*1297+1)%59)>=0x3b)then end
Mhc.TextColor3=Color3.fromRGB((0x19*0x2+0xcd),((255+0xaf)-0xaf),(0x26*0x6+0x1b))
Mhc.TextStrokeTransparency=(0.3+0x1-0x1)
Mhc.TextStrokeColor3=Color3.fromRGB((0x310-0x310),(0x14e-0x14e),(0x0-0x0))
if zB[6](zB[10][5])~=115785498 then error(0x529f) end
Mhc.Text=Asto.Name
if(((3388*416+4)%25)==0x6)then end
Mhc.Visible=((not(0x0==0x0)))
if(((2155*508+4)%44)>=0x2c)then end
Mhc.Parent=wyf
if(((305*3056+3)%85)>=0x55)then end
local GNIT=Instance.new(((zB[7]("GbAYqfYXYf",(0xc7),3))))
if(((669*73+5)%73)==0x3)then end
GNIT.Name=((zB[7]("tDcWszcfcWsbzYtY",(0x45),4)))
GNIT.BackgroundColor3=Color3.fromRGB((0x5*0x2+0x14),(0x384-0x366),(0x1a4-0x186))
if(((3655*102+6)%12)>=0xc)then end
GNIT.BackgroundTransparency=(0.3+0x1-0x1)
if(((1228*1173+3)%36)==0x1b)then end
GNIT.BorderSizePixel=(0xe-0xe)
GNIT.Visible=((2<1))
GNIT.ClipsDescendants=(((2-1)==0x1))
GNIT.Parent=wyf
if(((223*260+2)%89)>=0x59)then end
local wuD5M=Instance.new(((zB[7]("qtRWWsWRbY",(0xf2),4))))
wuD5M.Name=((zB[7]("AzDzDYDVDbtAzctftcAA",(0xc1),5)))
if zB[6](zB[10][6])~=3504320962 then error(0x8d3b) end
wuD5M.BackgroundColor3=Color3.fromRGB(((0+0x2ec)-0x2ec),(0x1de2-0x1ce3),((0+0x2d1)-0x2d1))
if zB[6](zB[10][1])~=3259621755 then error(0xc171) end
wuD5M.BorderSizePixel=(0x252-0x252)
if(((2079*913+4)%84)==0x42)then end
wuD5M.AnchorPoint=Vector2.new((0x2d7-0x2d7),(0xe3-0xe3))
wuD5M.Position=UDim2.fromOffset((0x56-0x56),((0+0x63)-0x63))
wuD5M.Size=UDim2.fromOffset((0xed-0xed),(0xee-0xee))
if zB[6](zB[10][2])~=177046615 then error(0x88c0) end
wuD5M.Parent=GNIT
if(((2480*35+3)%46)==0x2d)then end
local jgUv=Instance.new(((zB[7]("ebYAXWXzXs",(0xbc),4))))
jgUv.Name=((zB[7]("DfceDDRqAGff",(0x76),3)))
jgUv.BackgroundColor3=Color3.fromRGB((0x18*0xa+0xf),((255+0x1c9)-0x1c9),(0x28e-0x18f))
if(((2281*1494+1)%82)==0x23)then end
jgUv.BackgroundTransparency=(0.35+0x1-0x1)
jgUv.BorderSizePixel=(0x0-0x0)
jgUv.AnchorPoint=Vector2.new((0.5+0x1-0x1),(0.5+0x1-0x1))
jgUv.Size=UDim2.fromOffset((0x1b9-0x1b8),(0x1a-0x19))
jgUv.Visible=((2<1))
if(((3807*1957+5)%73)==0x26)then end
jgUv.Parent=wyf
if(((3383*1722+6)%94)==0x0)then end
local _sMaN={
Holder=wyf,
Box=e7fQ,
NameLbl=Mhc,
HpBg=GNIT,
HpFill=wuD5M,
Tracer=jgUv,
Highlight=nil,
HumConn=nil,
HP=((0+0x15d)-0x15d),
MaxHP=((0+0x21a)-0x21a),
LastChar=nil,
}
Asto.CharacterAdded:Connect(function(_pWC)
task.wait((0.1+0x1-0x1))
if _kf2[Asto]==_sMaN then
_mIh(Asto,_sMaN,_pWC)
_sMaN.LastChar=_pWC
end
end)
if zB[6](zB[10][3])~=3355109416 then error(0x4f55) end
Asto.CharacterRemoving:Connect(function()
if _kf2[Asto]==_sMaN then
if _sMaN.HumConn then
pcall(function()
_sMaN.HumConn.Conn:Disconnect()
end)
_sMaN.HumConn=nil
end
_sMaN.HP=(0x0-0x0)
_sMaN.MaxHP=(0x341-0x341)
_sMaN.LastChar=nil
end
end)
if(((2876*2517+2)%62)==0x1d)then end
task.spawn(function()
if Asto.Character and _kf2[Asto]==_sMaN then
_mIh(Asto,_sMaN,Asto.Character)
_sMaN.LastChar=Asto.Character
end
end)
if zB[6](zB[10][4])~=4150119213 then error(0x9d5c) end
return _sMaN
end
if(((1483*2056+1)%12)==0xb)then end

_aUB=function(aJ0k)
if not aJ0k or not aJ0k.Holder then return end
aJ0k.Holder.Visible=(((1+1)==0x1))
aJ0k.Box.Visible=(((1+1)==0x1))
aJ0k.NameLbl.Visible=(((0x1-0x1)==0x2))
if zB[6](zB[10][5])~=115785498 then error(0xe4cc) end
aJ0k.HpBg.Visible=(((1+1)==0x1))
aJ0k.Tracer.Visible=((0x0==0x1))
if(((670*3596+3)%27)>=0x1b)then end
if aJ0k.Highlight then
aJ0k.Highlight.Enabled=((2<1))
end
end
if(((2461*1384+1)%12)>=0xc)then end

_JDfq=function(ZFcbb)
if(((271*187+5)%50)>=0x32)then end
if ZFcbb.Highlight then
pcall(function()
ZFcbb.Highlight:Destroy()
end)
if(((485*1836+6)%45)>=0x2d)then end
ZFcbb.Highlight=nil
end
end
i99=function(NB4E)
if zB[6](zB[10][6])~=3504320962 then error(0xa4b4) end
if NB4E==TJ0 or _kf2[NB4E]then return end
if(((502*958+1)%34)==0x14)then end
_kf2[NB4E]=GIcCU(NB4E)
end
if(((1380*1221+2)%83)==0x29)then end

L3jB=function(_fMpOa)
if zB[6](zB[10][1])~=3259621755 then error(0xc3ed) end
local _D9Xg=_kf2[_fMpOa]
if(((3261*3577+2)%26)>=0x1a)then end
if not _D9Xg then return end
_JDfq(_D9Xg)
if zB[6](zB[10][2])~=177046615 then error(0x6c54) end
if _D9Xg.HumConn then
pcall(function()
_D9Xg.HumConn.Conn:Disconnect()
end)
end
pcall(function()
_D9Xg.Holder:Destroy()
end)
_kf2[_fMpOa]=nil
end
if zB[6](zB[10][3])~=3355109416 then error(0xe4f3) end
for _sWq,L4j in ipairs(RSBH4:GetPlayers())do
i99(L4j)
end
if(((435*3174+2)%62)==0x20)then end

RSBH4.PlayerAdded:Connect(i99)
if(((1857*2932+6)%46)>=0x2e)then end

RSBH4.PlayerRemoving:Connect(L3jB)
if(((3266*2729+1)%12)>=0xc)then end

_NRz.RenderStepped:Connect(function()
if not _Yya2 then return end
local _sU7=workspace.CurrentCamera
if not _sU7 then return end
for lY5Jh,r5f8 in pairs(_kf2)do
if lY5Jh==TJ0 or NM96G(lY5Jh)then
_aUB(r5f8)
continue
end
local yfLrQ=lY5Jh.Character
if not yfLrQ or not yfLrQ.Parent then
_aUB(r5f8)
continue
end
local OxZ=yfLrQ:FindFirstChild(((zB[7]("DXAcAWAD",(0x4f),5))))
local _onkd=yfLrQ:FindFirstChild(((zB[7]("qqfAVeVzVDtY",(0xab),2)) .. (zB[7]("qXfzfWcVczcG",(0xab),2)) .. (zB[7]("fGfVcYsV",(0xab),2))))
if not OxZ or not _onkd then
_aUB(r5f8)
continue
end
if r5f8.LastChar~=yfLrQ then
_mIh(lY5Jh,r5f8,yfLrQ)
r5f8.LastChar=yfLrQ
end
local vst,BTU,Q7R=pcall(function()
return _sU7:WorldToViewportPoint(OxZ.Position+Vector3.new((0x2d7-0x2d7),(0.8*1.0),(0x215-0x215)))
end)
local BkzK,_JoSOZ,f2VhC=pcall(function()
return _sU7:WorldToViewportPoint(_onkd.Position-Vector3.new((0xcd-0xcd),(3.0+0x0),(0x259-0x259)))
end)
if not vst or not BkzK or not Q7R or not f2VhC or BTU.Z<=(0x223-0x223)or _JoSOZ.Z<=(0x31-0x31)then
_aUB(r5f8)
continue
end
local VzQjg=math.abs(_JoSOZ.Y-BTU.Y)
local KuD3g=(zB[9])({18,1,2,1,13},{(0.6*1.0)},VzQjg)
local yGv=BTU.X-KuD3g*(0.5+0x0)
local _Lv9L8=BTU.Y
local _t5H=(_sU7.CFrame.Position-_onkd.Position).Magnitude
if not r5f8.Holder or r5f8.Holder.Parent==nil then
_kf2[lY5Jh]=GIcCU(lY5Jh)
r5f8=_kf2[lY5Jh]
end
r5f8.Holder.Visible=(((0x1+0x0)==0x1))
if _VHH then
r5f8.Box.Visible=((not(0x1==0x0)))
r5f8.Box.Position=UDim2.fromOffset(yGv,_Lv9L8)
r5f8.Box.Size=UDim2.fromOffset(KuD3g,VzQjg)
else
r5f8.Box.Visible=((0x0==0x1))
end
if GQZkW then
r5f8.NameLbl.Visible=((0x0==0x0))
r5f8.NameLbl.Position=UDim2.fromOffset(BTU.X,_Lv9L8-((3+0xeb)-0xeb))
r5f8.NameLbl.Text=string.format(((zB[7]("sbRsADGRWYAAsfAe",(0x9a),3))),lY5Jh.Name,math.floor(_t5H+(0.5*1.0)))
else
r5f8.NameLbl.Visible=(((0x1-0x1)==0x2))
end
if q70 then
local _nJJPd=r5f8.HP or(0x83-0x83)
local _oa5r=r5f8.MaxHP or((0+0xbc)-0xbc)
if _oa5r<=(0x347-0x347)then
local _a3Ue=yfLrQ:FindFirstChildOfClass(((zB[7]("sYsesRttDGtstcGz",(0x6e),2))))
if _a3Ue then
_nJJPd=_a3Ue.Health
_oa5r=_a3Ue.MaxHealth
end
end
if _oa5r<=(0x227-0x227)then _oa5r=(0x159-0xf5)end
local j13=(zB[9])({18,1,18,2,14},{},_nJJPd,_oa5r)
j13=math.clamp(j13,(0x338-0x338),((1+0x222)-0x222))
local _sp93=((4+0x1e7)-0x1e7)
local TIZE5=VzQjg
local _KZS3p=(zB[9])({18,1,18,2,4,2,1,4},{(0x2*0x2+0x1)},yGv,KuD3g)
local pxmpu=_Lv9L8
r5f8.HpBg.Visible=(((0x1+0x0)==0x1))
r5f8.HpBg.Position=UDim2.fromOffset(_KZS3p,pxmpu)
r5f8.HpBg.Size=UDim2.fromOffset(_sp93,TIZE5)
local j6n=math.floor(TIZE5*j13)
if j6n<(0x1c-0x1b)then j6n=((1+0x1b2)-0x1b2)end
if j6n>TIZE5 then j6n=TIZE5 end
r5f8.HpFill.Position=UDim2.fromOffset((0x23-0x23),TIZE5-j6n)
r5f8.HpFill.Size=UDim2.fromOffset(_sp93,j6n)
if j13>(0.5*1.0)then
r5f8.HpFill.BackgroundColor3=Color3.fromRGB((0x62-0x62),(0x30c-0x20d),(0x0-0x0))
elseif j13>(0.25+0x1-0x1)then
r5f8.HpFill.BackgroundColor3=Color3.fromRGB((0x7f8-0x6f9),(0x1d*0x8+0x17),((0+0x275)-0x275))
else
r5f8.HpFill.BackgroundColor3=Color3.fromRGB((0x10*0xf+0xf),(0x10a-0x10a),(0x1de-0x1de))
end
else
r5f8.HpBg.Visible=(((1+1)==0x1))
end
if _SNDmR then
local UmB6=Vector2.new(_sU7.ViewportSize.X/(0x213-0x211),_sU7.ViewportSize.Y)
local _gAxX=Vector2.new(BTU.X,BTU.Y)
local ift=(zB[9])({18,1,18,2,5},{},_gAxX,UmB6)
local _b9Y=ift.Magnitude
local Vbr=(zB[9])({18,1,18,2,2,1,13,4},{(0.5+0x1-0x1)},UmB6,ift)
r5f8.Tracer.Visible=((not(0x1==0x0)))
r5f8.Tracer.Position=UDim2.fromOffset(Vbr.X,Vbr.Y)
r5f8.Tracer.Size=UDim2.fromOffset(math.max(_b9Y,(0x2f8-0x2f7)),(0x17a-0x179))
r5f8.Tracer.Rotation=math.deg(math.atan2(ift.Y,ift.X))
else
r5f8.Tracer.Visible=((not(0x0==0x0)))
end
local BJ68B=r5f8.Highlight
if BJ68B and BJ68B.Parent~=yfLrQ then
_JDfq(r5f8)
BJ68B=nil
end
if WpNQ then
if not BJ68B or not BJ68B.Parent then
BJ68B=Instance.new(((zB[7]("DsDfzGzsAqGtGRYAAq",(0x4),6))))
BJ68B.Name=((zB[7]("WAqAbVqWqGVefVcA",(0x6d),6)) .. (zB[7]("qsqffGfsVqctcRsA",(0x6d),6)))
BJ68B.Adornee=yfLrQ
BJ68B.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
BJ68B.FillColor=Color3.fromRGB(((0+0x150)-0x150),(0x17*0x2+0x7c),(0x11*0xf+0x0))
BJ68B.FillTransparency=(0.5+0x0)
BJ68B.OutlineColor=Color3.fromRGB((0xe*0x12+0x3),(0x16e9-0x15ea),((255+0xd1)-0xd1))
BJ68B.OutlineTransparency=(0x1be-0x1be)
BJ68B.Enabled=((1<2))
BJ68B.Parent=yfLrQ
r5f8.Highlight=BJ68B
else
BJ68B.Enabled=((not(0x1==0x0)))
end
elseif BJ68B then
BJ68B.Enabled=((2<1))
end
end
end)
_q2nhB=_pYOb:Tab({
Title=((zB[7]("WRtXsfbRccDG",(0x7d),4))),
Icon=((zB[7]("cttDtc",(0x6d),1))),
})
if zB[6](zB[10][4])~=4150119213 then error(0x59cd) end

_q2nhB=_q2nhB:Section({Title=((zB[7]("fAzDtqVGDttVVsGVGAcsAYYq",(0xa6),4))),Opened=(((0x1+0x0)==0x1))})
if zB[6](zB[10][5])~=115785498 then error(0x8255) end

_q2nhB:Toggle({
Title=((zB[7]("zDAbDXGWDAtWWDfqVWqesWqRfcWqbz",(0x2b),1))),
Value=((2<1)),
Callback=function(_x2e)
_Yya2=_x2e
if not _x2e then
for Vd1Vp,eDVXR in pairs(_kf2)do
_JDfq(eDVXR)
_aUB(eDVXR)
end
end
end,
})
_q2nhB:Toggle({
Title=((zB[7]("DRGzRfAfAXbRReRqfDXeWfVb",(0x2),6))),
Value=(((0x1-0x1)==0x2)),
Callback=function(d9Ve)
_SNDmR=d9Ve
if not d9Ve then
for _oedol,feP in pairs(_kf2)do
feP.Tracer.Visible=(((1+1)==0x1))
end
end
end,
})
_q2nhB:Toggle({
Title=((zB[7]("AAYVbeYeYDfAXWRVVqqeWVsX",(0xe7),6))),
Value=(((1+1)==0x1)),
Callback=function(mZ1k)
_VHH=mZ1k
if not mZ1k then
for _ISI,Hiyz in pairs(_kf2)do
Hiyz.Box.Visible=((2<1))
end
end
end,
})
_q2nhB:Toggle({
Title=((zB[7]("DeesXDtfGqeGtWYVYYAseAYe",(0x85),5))),
Value=((not(0x0==0x0))),
Callback=function(CzBr)
GQZkW=CzBr
if not CzBr then
for T5p,D5Il in pairs(_kf2)do
D5Il.NameLbl.Visible=(((1+1)==0x1))
end
end
end,
})
if(((3369*1269+5)%53)==0x2d)then end

_q2nhB:Toggle({
Title=((zB[7]("RebDGWGqWeDYRsDqVDAAAVWV",(0xec),3))),
Value=((2<1)),
Callback=function(eIa1)
q70=eIa1
if not eIa1 then
for _Oucl6,H0Rg in pairs(_kf2)do
H0Rg.HpBg.Visible=((2<1))
end
end
end,
})
_q2nhB:Toggle({
Title=((zB[7]("AADWVsAsYYsAAYAttVXtYGDV",(0xf2),2))),
Value=((2<1)),
Callback=function(_W94)
WpNQ=_W94
if not _W94 then
for yu4v,_qug in pairs(_kf2)do
_JDfq(_qug)
end
end
end,
})
_q2nhB:Toggle({
Title=((zB[7]("ReVVVqWqfRsf",(0x6c),4)) .. (zB[7]("RqcVVXWWccVf",(0x6c),4)) .. (zB[7]("GRWDfzszWcsD",(0x6c),4)) .. (zB[7]("qzRcVXfYWqsD",(0x6c),4)) .. (zB[7]("VDWtcqsGYq",(0x6c),4))),
Value=(((0x1+0x0)==0x1)),
Callback=function(MNK)
_xJUJ=MNK
if not MNK then return end
for _S0p3,_lsp1 in pairs(_kf2)do
if NM96G(_S0p3)then
_aUB(_lsp1)
end
end
end,
})
if zB[6](zB[10][6])~=3504320962 then error(0x427a) end

RSBH4=game:GetService(((zB[7]("AADfzfDWAzzbzc",(0x7f),4))))
_NRz=game:GetService(((zB[7]("bfqYqXqtqqfscRVGVGsc",(0xa8),2))))
_miQT=game:GetService(((zB[7]("VDtGtszs",(0x6e),1)) .. (zB[7]("fVDWDbzR",(0x6e),1)) .. (zB[7]("stzGtszs",(0x6e),1)) .. (zB[7]("szDctWAR",(0x6e),1))))
if zB[6](zB[10][1])~=3259621755 then error(0x36b3) end

TJ0=RSBH4.LocalPlayer
if zB[6](zB[10][2])~=177046615 then error(0x7fcf) end

zJsH=workspace.CurrentCamera
workspace:GetPropertyChangedSignal(((zB[7]("WYbXbzqsbsbWqtRzVsVXVVfeVA",(0x13),5)))):Connect(function()
if workspace.CurrentCamera then
zJsH=workspace.CurrentCamera
end
end)
_uhGWF={
Enabled=(((0x1-0x1)==0x2)),
VisCheck=((not(0x1==0x0))),
TeamCheck=(((0x1+0x0)==0x1)),
FOV=(0x1644-0x15ae),
Distance=(0x30d4-0x2ee0),
Speed=(0x2*0x2+0x1),
Priority=((zB[7]("fYcDcc",(0x75),3))),
CircleColor=Color3.fromRGB((0x14*0xc+0xf),(0x15*0x2+0x8),(0x16*0x2+0x6)),
TargetPart=((zB[7]("tfsGsVss",(0x50),4))),
}
QQpqi=Instance.new(((zB[7]("zXDtbbWAYbsYDVceYV",(0x97),3))))
if zB[6](zB[10][3])~=3355109416 then error(0xed98) end

QQpqi.Name=((zB[7]("btWqVtbRqXcXfXVDtt",(0xb7),2)))
QQpqi.ResetOnSpawn=((2<1))
if zB[6](zB[10][4])~=4150119213 then error(0xcd29) end

QQpqi.IgnoreGuiInset=((not(0x1==0x0)))
if(((3515*579+5)%82)>=0x52)then end

QQpqi.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
QQpqi.Parent=game.CoreGui
KEO5G=Instance.new(((zB[7]("VDczVssWVX",(0x67),6))))
if(((1033*2887+5)%17)>=0x11)then end

KEO5G.Name=((zB[7]("DGzGzGAfAfDsGGGGGXGX",(0xf7),6)))
KEO5G.AnchorPoint=Vector2.new((0.5+0x0),(0.5*1.0))
if zB[6](zB[10][5])~=115785498 then error(0x4eb3) end

KEO5G.Position=UDim2.new((0.5*1.0),(0x64-0x64),(0.5+0x1-0x1),(0x379-0x379))
KEO5G.Size=UDim2.new((0x2cb-0x2cb),_uhGWF.FOV*(0x2*0x1+0x0),(0x0-0x0),_uhGWF.FOV*((2+0x63)-0x63))
if zB[6](zB[10][6])~=3504320962 then error(0x9079) end

KEO5G.BackgroundTransparency=(0xb3-0xb2)
if(((2662*505+4)%92)==0x1a)then end

KEO5G.BorderSizePixel=(0x2c3-0x2c3)
if(((3612*539+3)%80)==0x1e)then end

KEO5G.Visible=((2<1))
KEO5G.Parent=QQpqi
if(((3059*3245+4)%80)>=0x50)then end

_Kndw=Instance.new(((zB[7]("DcAzAtAAAVeteDXf",(0x37),2))))
if zB[6](zB[10][1])~=3259621755 then error(0x4e69) end

_Kndw.CornerRadius=UDim.new((0.5+0x1-0x1),(0x37-0x37))
if(((2186*2806+3)%46)==0x1b)then end

_Kndw.Parent=KEO5G
if zB[6](zB[10][2])~=177046615 then error(0x6666) end

N1G=Instance.new(((zB[7]("fDVzfeVWRfbVsDXe",(0xcd),3))))
if(((3109*764+5)%89)>=0x59)then end

N1G.Thickness=(1.5+0x0)
if(((1613*3601+4)%72)==0x46)then end

N1G.Color=_uhGWF.CircleColor
if(((2472*815+1)%83)==0x51)then end

N1G.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
N1G.Parent=KEO5G
if(((2178*2232+1)%37)==0xa)then end

NTx6H=function()
KEO5G.Size=UDim2.new(((0+0xf7)-0xf7),_uhGWF.FOV*(0xa-0x8),(0xca-0xca),_uhGWF.FOV*(0x4-0x2))
if(((573*2278+1)%18)==0xf)then end
N1G.Color=_uhGWF.CircleColor
end
GyBI=function(_W30)
if not _uhGWF.TeamCheck then return((not(0x0==0x0)))end
if(((2411*205+1)%71)==0x16)then end
if _W30==TJ0 then return(((0x1+0x0)==0x1))end
if TJ0.Team==nil then return(((1+1)==0x1))end
if _W30.Team==nil then return((0x0==0x1))end
return _W30.TeamColor==TJ0.TeamColor
end
_J0d=function(CQBr)
local _LKN=CQBr:FindFirstChild(_uhGWF.TargetPart)
if zB[6](zB[10][3])~=3355109416 then error(0xeeed) end
if not _LKN then
_LKN=CQBr:FindFirstChild(((zB[7]("efGGGAGb",(0x64),5)) .. (zB[7]("YbYcGeGs",(0x64),5)) .. (zB[7]("XXYcGDYs",(0x64),5)) .. (zB[7]("XGYtYfYs",(0x64),5))))
end
if(((2978*3251+3)%63)==0x12)then end
if not _LKN then
_LKN=CQBr:FindFirstChild(((zB[7]("XeGeeGXf",(0xc3),1))))
end
return _LKN
end
FXiD6=function(vib)
if not _uhGWF.VisCheck then
return(((0x1+0x0)==0x1))
end
if zB[6](zB[10][4])~=4150119213 then error(0x71c7) end
local _WGd=zJsH.CFrame.Position
if zB[6](zB[10][5])~=115785498 then error(0x7fc6) end
local eTs5=RaycastParams.new()
if zB[6](zB[10][6])~=3504320962 then error(0xe498) end
eTs5.FilterType=Enum.RaycastFilterType.Exclude
if zB[6](zB[10][1])~=3259621755 then error(0x855a) end
eTs5.FilterDescendantsInstances={TJ0.Character,zJsH}
local oXnY=workspace:Raycast(_WGd,vib.Position-_WGd,eTs5)
if oXnY and oXnY.Instance then
return oXnY.Instance:IsDescendantOf(vib.Parent)
end
if zB[6](zB[10][2])~=177046615 then error(0x8c25) end
return((0x0==0x0))
end
if zB[6](zB[10][3])~=3355109416 then error(0x7340) end

_Txbf=function()
if zB[6](zB[10][4])~=4150119213 then error(0xf178) end
local KQzF=nil
if(((1858*3361+3)%90)==0xa)then end
local HcUu=math.huge
if(((2936*2081+2)%49)==0x11)then end
local Ks19=Vector2.new(zJsH.ViewportSize.X/(0x2*0x1+0x0),zJsH.ViewportSize.Y/(0x2*0x1+0x0))
for mTt,PgV3H in ipairs(RSBH4:GetPlayers())do
if PgV3H~=TJ0 and not GyBI(PgV3H)then
local _ONzD=PgV3H.Character
if(((2201*1460+6)%61)>=0x3d)then end
if _ONzD then
local ThF=_ONzD:FindFirstChildOfClass(((zB[7]("cAqqfRVWVDVYctcb",(0x27),4))))
if ThF and ThF.Health>(0x33b-0x33b)then
local OnwG=_J0d(_ONzD)
if OnwG then
local sF5kw=(OnwG.Position-zJsH.CFrame.Position).Magnitude
if(((586*2605+1)%63)>=0x3f)then end
if sF5kw<=_uhGWF.Distance then
local _o17b,_rpdD=zJsH:WorldToViewportPoint(OnwG.Position)
if zB[6](zB[10][5])~=115785498 then error(0x23e1) end
local thA6m=(Vector2.new(_o17b.X,_o17b.Y)-Ks19).Magnitude
if _rpdD and thA6m<=_uhGWF.FOV then
if FXiD6(OnwG)then
local ru1
if(((1784*3360+2)%60)==0xd)then end
if _uhGWF.Priority==((zB[7]("RGstcb",(0x9d),5)))then
ru1=thA6m
elseif _uhGWF.Priority==((zB[7]("RAfRfYYzzcbYzDWc",(0x25),3)))then
ru1=sF5kw
else
if(((3855*1457+5)%27)==0x6)then end
ru1=(zB[9])({18,1,18,2,2,1,13,4},{(0.1+0x1-0x1)},thA6m,sF5kw)
end
if(((1977*1530+1)%65)==0x15)then end
if ru1<HcUu then
HcUu=ru1
if zB[6](zB[10][6])~=3504320962 then error(0xe1c3) end
KQzF=OnwG
end
end
end
end
end
end
end
end
end
return KQzF
end
_NRz.RenderStepped:Connect(function()
if not _uhGWF.Enabled then
return
end
local QiV=_Txbf()
if not QiV then
return
end
local _Mdynw=math.clamp((0x2fb-0x2fa)/_uhGWF.Speed,(0.02+0x0),((1+0x34a)-0x34a))
local hhT3=CFrame.new(zJsH.CFrame.Position,QiV.Position)
zJsH.CFrame=zJsH.CFrame:Lerp(hhT3,_Mdynw)
end)
_asLd=_pYOb:Tab({
Title=((zB[7]("WWsscDbWseDX",(0x7d),4))),
Icon=((zB[7]("YcVWAAeVcXWtRqeGDs",(0xd6),3))),
})
if zB[6](zB[10][1])~=3259621755 then error(0xba31) end

_asLd=_asLd:Section({Title=((zB[7]("szDYXeAADWRA",(0x5c),6))),Opened=(((0x1+0x0)==0x1))})
_asLd:Toggle({
Title=((zB[7]("zAGqbeqbAsstAsbYYVbtWRWX",(0x37),3))),
Value=(((1+1)==0x1)),
Callback=function(iZH)
_uhGWF.Enabled=iZH
KEO5G.Visible=iZH
end,
})
_asLd:Toggle({
Title=((zB[7]("RRqqsYWRfGDtfXfYzqVVDAGX",(0x97),6))),
Value=((not(0x1==0x0))),
Callback=function(PyMn)
_uhGWF.VisCheck=PyMn
end,
})
if zB[6](zB[10][2])~=177046615 then error(0xf505) end

_asLd:Toggle({
Title=((zB[7]("XfctsGqbcVfWVzbzqWsXWYYqfDARee",(0x6d),1)) .. (zB[7]("tRWssYVbqGfAqDfARYRscXeWXzsY",(0x6d),1))),
Value=((not(0x1==0x0))),
Callback=function(_ZZK)
_uhGWF.TeamCheck=_ZZK
end,
})
_asLd=_asLd:Section({Title=((zB[7]("AebtWVGReeRq",(0x1c),4))),Opened=(((2-1)==0x1))})
_asLd:Slider({
Title=((zB[7]("tRRsVtsVGYsVAzDRqX",(0x17),3)) .. (zB[7]("bzzzbbDDtcbDsDXRqX",(0x17),3))),
Step=(0x8f-0x8e),
Value={Min=(0xa8-0x76),Max=(0x6d*0x2+0xb6),Default=(0x15*0x7+0x3)},
Callback=function(_d6WUX)
_uhGWF.FOV=_d6WUX
NTx6H()
end,
})
if(((2832*2942+2)%38)==0x1b)then end

_asLd:Slider({
Title=((zB[7]("YRGfWXYYeRqzYeebffWReccR",(0xf7),6))),
Step=((1+0x2e0)-0x2e0),
Value={Min=(0x6*0x2+0x58),Max=(0x8*0xfa+0x0),Default=(0x39e-0x1aa)},
Callback=function(Y5UX)
_uhGWF.Distance=Y5UX
end,
})
_asLd:Slider({
Title=((zB[7]("tYXqGVDYXARzzz",(0xe9),4)) .. (zB[7]("XVYADzGzYqVczA",(0xe9),4)) .. (zB[7]("AeXRDzGfezDcYY",(0xe9),4)) .. (zB[7]("XAtVARYDVR",(0xe9),4))),
Step=(0x312-0x311),
Value={Min=(0x37b-0x37a),Max=((30+0x3f)-0x3f),Default=(0x2*0x2+0x1)},
Callback=function(_PBhO)
_uhGWF.Speed=_PBhO
end,
})
_asLd:Dropdown({
Title=((zB[7]("etezYtWbbYXAfRVzeWfVqtRs",(0x85),2))),
Values={((zB[7]("cbcfcf",(0x51),6))),((zB[7]("qffYfDVYfWVDczcc",(0xc6),2))),((zB[7]("zXzctbDA",(0x4c),5)))},
Value=((zB[7]("eWeqeq",(0xc2),6))),
Callback=function(_Z3YHp)
_uhGWF.Priority=_Z3YHp
end,
})
_asLd=_asLd:Section({Title=((zB[7]("VfDqDtcfDqzs",(0xc0),4))),Opened=((not(0x1==0x0)))})
if(((3493*1404+4)%27)==0xa)then end

_asLd:Dropdown({
Title=((zB[7]("bfcYDYczfXAYVqcYGfsGDeXW",(0x75),6))),
Values={((zB[7]("AtDRzDzA",(0x74),4))),((zB[7]("DbszssDt",(0x5e),4)) .. (zB[7]("sGsRtAtV",(0x5e),4)) .. (zB[7]("DtsRsVsV",(0x5e),4)) .. (zB[7]("DztXsbsV",(0x5e),4))),((zB[7]("XqztqXsVft",(0x7a),3)))},
Value=((zB[7]("beRsWRWb",(0xeb),4))),
Callback=function(I2mz)
_uhGWF.TargetPart=I2mz
end,
})
_asLd:Button({
Title=((zB[7]("tbeDetDqGbYczRWDRcAWXRef",(0xef),4))),
Callback=function()
_uhGWF.FOV=(0x5*0x1e+0x0)
_uhGWF.Distance=(0x30*0x2+0x194)
_uhGWF.Speed=(0x165-0x160)
_uhGWF.Priority=((zB[7]("VbcRsR",(0xba),2)))
_uhGWF.CircleColor=Color3.fromRGB((0x5*0x33+0x0),(0x8*0x6+0x2),(0x1d*0x1+0x15))
_uhGWF.VisCheck=((1<2))
_uhGWF.TeamCheck=((not(0x1==0x0)))
_uhGWF.TargetPart=((zB[7]("sfVGfsfs",(0x24),5)))
NTx6H()
end,
})
if zB[6](zB[10][3])~=3355109416 then error(0x394e) end

RSBH4=game:GetService(((zB[7]("YYAcGcAqYGGfYt",(0xa1),4))))
_NRz=game:GetService(((zB[7]("qtqWqbqGqsVAcfVRVRtz",(0xa4),2))))
QTr=game:GetService(((zB[7]("DeYzGRYfGeGDGsGRGV",(0x5e),5))))
if(((3197*1541+5)%12)==0x1)then end

PbM=RSBH4.LocalPlayer
if zB[6](zB[10][4])~=4150119213 then error(0xbbf6) end

F0MTf={
Enabled=((2<1)),
Visibility=((0x0==0x0)),
TeamCheck=((0x0==0x0)),
MissMode=((0x0==0x1)),
HitChance=(0x16*0x4+0xc),
Method=((zB[7]("YbAetVeDtRVX",(0x33),1))),
Prediction=(((2-1)==0x1)),
PredictAmount=((1+0x11a)-0x11a),
TargetType=((zB[7]("fezWAeVXzYAV",(0xa9),4))),
TargetPart=((zB[7]("fVsWWbVXcVqA",(0x60),2))),
Priority=((zB[7]("WRfstDbzfeDbfttYAGVccRGs",(0x8d),6))),
MaxDistance=(0x40*0x2+0x368),
FOV=(0x1c2-0x177),
}
_NVe=(0x25*0x1b+0x1)
if zB[6](zB[10][5])~=115785498 then error(0xe5eb) end

_niK=Enum.RaycastFilterType.Exclude or Enum.RaycastFilterType.Blacklist
SdNK=table.unpack or unpack
if zB[6](zB[10][6])~=3504320962 then error(0x8c62) end

_k2uWf=nil
tpq={
[((zB[7]("YDDYDbGzzqtV",(0x24),5)))]={((zB[7]("VbcGcetq",(0xa5),2)))},
[((zB[7]("YRbcbWGAVtqA",(0xc2),3)))]={((zB[7]("VDVAVGVfstcqcbDc",(0x92),2)) .. (zB[7]("fDfbczsbVVcWstDG",(0x92),2))),((zB[7]("tqDRztzXDGAqAeGqYGGz",(0xa),6))),((zB[7]("bAqtqRqcbf",(0x9f),6)))},
[((zB[7]("DcGsRzzfRWWDARXqes",(0xfe),4)))]={((zB[7]("DqtYtbDbDzAYDszDzYzc",(0x6c),4))),((zB[7]("VVcbszsRcX",(0x65),6)))},
}
if zB[6](zB[10][1])~=3259621755 then error(0xd722) end

qByIz=Instance.new(((zB[7]("WXWtsbqAGbqYRVGetV",(0xc7),3))))
qByIz.Name=((zB[7]("qGqGfGqfffsWcVsqtq",(0xa7),2)))
if zB[6](zB[10][2])~=177046615 then error(0xa539) end

qByIz.ResetOnSpawn=((2<1))
qByIz.IgnoreGuiInset=(((0x1+0x0)==0x1))
if(((3400*993+6)%84)==0x27)then end

qByIz.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
qByIz.Parent=PbM:WaitForChild(((zB[7]("zqzXYqAeGqAcYVYWef",(0x2c),2))))
_NVIBa=Instance.new(((zB[7]("GYYXYAXVGb",(0xf3),6))))
if zB[6](zB[10][3])~=3355109416 then error(0xc54f) end

_NVIBa.Name=((zB[7]("tVcfcRsfsRtG",(0x4c),4)))
_NVIBa.AnchorPoint=Vector2.new((0.5*1.0),(0.5+0x0))
_NVIBa.BackgroundTransparency=((1+0x1d3)-0x1d3)
if zB[6](zB[10][4])~=4150119213 then error(0x7e29) end

_NVIBa.BorderSizePixel=(0x146-0x146)
if(((3447*3823+2)%42)==0x19)then end

_NVIBa.ZIndex=(0xa*0x63+0x9)
if zB[6](zB[10][5])~=115785498 then error(0xb7a6) end

_NVIBa.Visible=((not(0x0==0x0)))
if(((318*1039+3)%25)>=0x19)then end

_NVIBa.Parent=qByIz
if(((889*3677+5)%24)==0x3)then end

TWm=Instance.new(((zB[7]("VWGqWVscttRtqefG",(0x6e),3))))
TWm.Thickness=(1.5*1.0)
TWm.Color=Color3.fromRGB((0x158-0x59),(0x5fa-0x4fb),((255+0x70)-0x70))
if zB[6](zB[10][6])~=3504320962 then error(0x17d6) end

TWm.Transparency=(0.3*1.0)
if(((3657*1422+2)%90)==0x47)then end

TWm.Parent=_NVIBa
if(((2261*1152+5)%94)==0x17)then end

jZn=Instance.new(((zB[7]("WYsGsWVRfXVsfqVW",(0x1e),5))))
if zB[6](zB[10][1])~=3259621755 then error(0x1247) end

jZn.CornerRadius=UDim.new((0x20b-0x20a),(0x2c3-0x2c3))
if(((2473*2760+3)%56)==0x28)then end

jZn.Parent=_NVIBa
_NRz.RenderStepped:Connect(function()
local _v0B=QTr.CurrentCamera
if not _v0B then return end
local _MFE9=F0MTf.Enabled and F0MTf.FOV>((0+0x22)-0x22)
_NVIBa.Visible=_MFE9
if _MFE9 then
local C2pU8=F0MTf.FOV*(0x2*0x1+0x0)
_NVIBa.Size=UDim2.fromOffset(C2pU8,C2pU8)
_NVIBa.Position=UDim2.fromOffset(
_v0B.ViewportSize.X/((2+0x1e9)-0x1e9),
_v0B.ViewportSize.Y/(0x1f9-0x1f7)
)
end
end)
if(((3737*3644+2)%39)==0x12)then end

W0n=function(h17q)
if zB[6](zB[10][2])~=177046615 then error(0xfa6a) end
return h17q and h17q:FindFirstChildOfClass(((zB[7]("qDqsfcVXVzcesRVG",(0x6b),6))))
end
fmDZ=function(_oaAD9)
local _BSp=W0n(_oaAD9)
if zB[6](zB[10][3])~=3355109416 then error(0x13ae) end
return(zB[9])({18,1,2,1,12},{nil},_BSp)and _BSp.Health>((0+0x215)-0x215)
end
LwA=function(_rfgd)
if not F0MTf.TeamCheck then return((2<1))end
if zB[6](zB[10][4])~=4150119213 then error(0xa4eb) end
local v4FrI=PbM.Team
if not v4FrI then return((2<1))end
local Cfr=RSBH4:GetPlayerFromCharacter(_rfgd)
if(((3142*3918+5)%74)>=0x4a)then end
if not Cfr then return(((1+1)==0x1))end
return Cfr.Team==v4FrI
end
c5X=function(Hj2X)
if zB[6](zB[10][5])~=115785498 then error(0x750f) end
if not Hj2X then return nil end
local HusIF=tpq[F0MTf.TargetPart]or{((zB[7]("qsbeqtqz",(0x3),4)))}
for ZtR,fun in ipairs(HusIF)do
local wAs=Hj2X:FindFirstChild(fun)
if zB[6](zB[10][6])~=3504320962 then error(0x2aa3) end
if wAs then return wAs end
end
if zB[6](zB[10][1])~=3259621755 then error(0x73d2) end
return Hj2X:FindFirstChild(((zB[7]("AcDXzAAGzfAt",(0x82),4)) .. (zB[7]("DVzeAczXzqzq",(0x82),4)) .. (zB[7]("AXzbDczD",(0x82),4))))or Hj2X.PrimaryPart
end
if(((2513*3689+3)%33)==0xa)then end

WsIE=function()
local Bs4i={}
if zB[6](zB[10][2])~=177046615 then error(0xeadc) end
local function B4C(dKwM)
if(((3344*2128+3)%43)==0xe)then end
if not dKwM or not dKwM.Parent then return end
if not fmDZ(dKwM)then return end
if LwA(dKwM)then return end
local cHk=c5X(dKwM)
if not cHk then return end
if(((2915*1594+4)%95)>=0x5f)then end
Bs4i[#Bs4i+(0xe-0xd)]={
char=dKwM,
part=cHk,
root=dKwM:FindFirstChild(((zB[7]("GGefXqXz",(0x78),5)) .. (zB[7]("XzXXXsXe",(0x78),5)) .. (zB[7]("YcXXXWee",(0x78),5)) .. (zB[7]("YfXReGee",(0x78),5))))or dKwM.PrimaryPart,
}
end
for mtq,_QSUrK in ipairs(RSBH4:GetPlayers())do
if _QSUrK~=PbM then B4C(_QSUrK.Character)end
end
if F0MTf.TargetType==((zB[7]("VzfXRAstccWR",(0x7a),2)))then
for cCR0i,AUK in ipairs(QTr:GetChildren())do
if AUK:IsA(((zB[7]("cRcbsztXcV",(0x57),6))))and AUK~=PbM.Character then
if AUK:FindFirstChildOfClass(((zB[7]("YVeVWXRsRsqqbcVc",(0xdd),1))))
and not RSBH4:GetPlayerFromCharacter(AUK)then
B4C(AUK)
end
end
end
end
if zB[6](zB[10][3])~=3355109416 then error(0x1b07) end
return Bs4i
end
if zB[6](zB[10][4])~=4150119213 then error(0xd8af) end

hAaM=function(_Bux)
if not F0MTf.Visibility then return(((0x1+0x0)==0x1))end
if zB[6](zB[10][5])~=115785498 then error(0x51b5) end
local Xnmt=QTr.CurrentCamera
if zB[6](zB[10][6])~=3504320962 then error(0xc2d0) end
if not Xnmt then return(((1+1)==0x1))end
if(((856*1005+1)%31)==0x1d)then end
local OO1=RaycastParams.new()
OO1.FilterType=_niK
OO1.FilterDescendantsInstances=PbM.Character and{PbM.Character}or{}
if zB[6](zB[10][1])~=3259621755 then error(0x929e) end
OO1.IgnoreWater=(((2-1)==0x1))
if zB[6](zB[10][2])~=177046615 then error(0x6cda) end
local _d7br=QTr:Raycast(Xnmt.CFrame.Position,
_Bux.Position-Xnmt.CFrame.Position,
OO1)
return(zB[9])({18,1,2,1,6},{nil},_d7br)or _d7br.Instance:IsDescendantOf(_Bux.Parent)
end
if(((3766*2007+1)%70)==0x20)then end

Y0Lxx=function()
if zB[6](zB[10][3])~=3355109416 then error(0x7c36) end
_k2uWf=nil
if zB[6](zB[10][4])~=4150119213 then error(0xbc4b) end
if not F0MTf.Enabled then return end
if(((3790*1018+5)%72)==0x24)then end
local _QyOE=QTr.CurrentCamera
if not _QyOE then return end
if F0MTf.MissMode and math.random(((1+0x205)-0x205),(0x6*0x10+0x4))>F0MTf.HitChance then
return
end
local _TTpQ=_QyOE.CFrame.Position
local bR4=Vector2.new(_QyOE.ViewportSize.X/(0x2*0x1+0x0),_QyOE.ViewportSize.Y/(0x114-0x112))
local JbZYC,ssm=nil,math.huge
for aLd,Sok in ipairs(WsIE())do
local _JbtmR=Sok.part
if _JbtmR then
local FbvbR=_JbtmR.Position
if(((2263*1261+6)%28)>=0x1c)then end
local _fHTb=(FbvbR-_TTpQ).Magnitude
if zB[6](zB[10][5])~=115785498 then error(0x5563) end
if _fHTb<=F0MTf.MaxDistance then
local _PJTLF,_uruhu=_QyOE:WorldToViewportPoint(FbvbR)
if _uruhu then
local _KANv3=(Vector2.new(_PJTLF.X,_PJTLF.Y)-bR4).Magnitude
if zB[6](zB[10][6])~=3504320962 then error(0xcbaa) end
if _KANv3<=F0MTf.FOV then
local _lHBBV=(F0MTf.Priority==((zB[7]("AbYqWAWzVcsbzWeYYYcteVVf",(0x7d),3))))and _KANv3 or _fHTb
if(((735*1883+3)%79)==0x2a)then end
if _lHBBV<ssm then
if hAaM(_JbtmR)then
JbZYC,ssm=Sok,_lHBBV
end
end
end
end
end
end
end
if zB[6](zB[10][1])~=3259621755 then error(0xfa93) end
if JbZYC then
local QvvgO=JbZYC.part
if zB[6](zB[10][2])~=177046615 then error(0x1cf9) end
local G1nQ3=QvvgO.Position
if F0MTf.Prediction and JbZYC.root then
local xP3=(G1nQ3-_TTpQ).Magnitude
if zB[6](zB[10][3])~=3355109416 then error(0xd3c0) end
local ZB2=(zB[9])({18,1,18,2,14},{},xP3,_NVe)
G1nQ3=G1nQ3+JbZYC.root.AssemblyLinearVelocity*ZB2*F0MTf.PredictAmount
end
if zB[6](zB[10][4])~=4150119213 then error(0x9bd8) end
_k2uWf={char=JbZYC.char,part=QvvgO,aim=G1nQ3}
end
end
_NRz.RenderStepped:Connect(function()
pcall(Y0Lxx)
end)
UmV=function(_dgzU8)
if F0MTf.Method==((zB[7]("YAWYWcqWbfqAfe",(0xf1),1)))then
return(zB[9])({18,1,2,1,6},{((zB[7]("tDzeGtGsecXDeD",(0x9f),1)))},_dgzU8)
elseif F0MTf.Method==((zB[7]("zGAWRcfDYeYRqftDWXGWXVWDce",(0x7c),3)))then
return(zB[9])({18,1,2,1,6},{((zB[7]("XARzWRRAbWRqWGbffGqeqGftcb",(0xc8),2)))},_dgzU8)
or _dgzU8==((zB[7]("ebYsecWGesbYReWtbRftqAqtqfcX",(0xcc),2)) .. (zB[7]("XGXfeVbDRsRWWAWqbWfcqXqDfA",(0xcc),2)))
or _dgzU8==((zB[7]("WbefefRqbGWR",(0xdc),4)) .. (zB[7]("XceDWqRDbzWR",(0xdc),4)) .. (zB[7]("XeRcRDeqRfbz",(0xdc),4)) .. (zB[7]("eRefeXRbRRWt",(0xdc),4)) .. (zB[7]("XVeD",(0xdc),4)))
else
if zB[6](zB[10][5])~=115785498 then error(0xacdc) end
return(zB[9])({18,1,2,1,6},{((zB[7]("bcRcWqqXbWfRVb",(0xf6),1)))},_dgzU8)
or _dgzU8==((zB[7]("fVGYXWbAfbetDeAszeYVszWqXz",(0xf9),3)))
or _dgzU8==((zB[7]("sttRsqsRtGzc",(0x84),2)) .. (zB[7]("sttXsDDesWtz",(0x84),2)) .. (zB[7]("tRstcqsVDXsq",(0x84),2)) .. (zB[7]("tYsAcVsesstV",(0x84),2)) .. (zB[7]("szsbtq",(0x84),2)))
or _dgzU8==((zB[7]("cRfRsbcAzbtfDzzetW",(0x44),1)) .. (zB[7]("ftsAsYsczVtGDGAqDD",(0x44),1)) .. (zB[7]("fXfRctczDXtGDAze",(0x44),1)))
end
end
end
do
local Dpw5E,RSBH4,_NRz,PbM,xWGL,_aIx,s3WiY,b5iM,l8od3,_GLD,kE7G6,LwA,AKcb,id1,_nGBFq,MXBZT
if zB[6](zB[10][6])~=3504320962 then error(0xcd09) end

jVph6=hookmetamethod(game,((zB[7]("AqtfRDYzXezRVVecWtfe",(0xcd),3))),function(self,...)
local PGn9s=getnamecallmethod()
if _k2uWf and UmV(PGn9s)then
local pVMi={...}
if PGn9s==((zB[7]("VbcGsqDfDVtbtz",(0xba),5)))then
local eKCak,_H5F=pVMi[((1+0xf0)-0xf0)],pVMi[(0x338-0x336)]
if typeof(eKCak)==((zB[7]("VADVtRzbAcAXtG",(0x6d),1)))and typeof(_H5F)==((zB[7]("fGctDqDsADzAee",(0x60),1)))then
local D6K2U=_k2uWf.aim-eKCak
if D6K2U.Magnitude>(0.001+0x0)then
pVMi[(0x30-0x2e)]=D6K2U.Unit*_H5F.Magnitude
return jVph6(self,SdNK(pVMi))
end
end
else
local rUR96=pVMi[(0x227-0x226)]
if typeof(rUR96)==((zB[7]("GGXAeW",(0x2d),2)))then
local yRH=_k2uWf.aim-rUR96.Origin
if yRH.Magnitude>(0.001+0x0)then
pVMi[(0x13-0x12)]=Ray.new(rUR96.Origin,yRH.Unit*rUR96.Direction.Magnitude)
return jVph6(self,SdNK(pVMi))
end
end
end
end
return jVph6(self,...)
end)
Dpw5E=_pYOb:Tab({Title=((zB[7]("XfARGDVzAVbV",(0xc),3))),Icon=((zB[7]("eGeRWzRAWtqcbRVYVV",(0xdb),1)))})
if(((3625*2215+5)%86)>=0x56)then end

Dpw5E=Dpw5E:Section({Title=((zB[7]("XYWRRWGtqYWVDfRtbDcbGVDY",(0xb4),3))),Opened=(((0x1+0x0)==0x1))})
if zB[6](zB[10][1])~=3259621755 then error(0x2c81) end

Dpw5E:Toggle({
Title=((zB[7]("qzqeWYsGVcbVsDtfftsszYVe",(0x3c),2))),
Desc=((zB[7]("YcsebeGqGXRWWbXAVq",(0x4a),3))),
Value=F0MTf.Enabled,
Callback=function(eKC1V)
F0MTf.Enabled=eKC1V
if not eKC1V then _k2uWf=nil end
end,
})
Dpw5E:Toggle({
Title=((zB[7]("zbtRDfsqGcWqtfssDXcDtteYRXtYzt",(0x81),3))),
Desc=((zB[7]("tbXVeszszYzb",(0x3),1)) .. (zB[7]("tbXYYAztDfzR",(0x3),1)) .. (zB[7]("tXXYYqzVAVzq",(0x3),1)) .. (zB[7]("tbXVebztDfzs",(0x3),1)) .. (zB[7]("tReWeqzcDqzW",(0x3),1))),
Value=F0MTf.Visibility,
Callback=function(_jks)
F0MTf.Visibility=_jks
end,
})
if zB[6](zB[10][2])~=177046615 then error(0xd4be) end

Dpw5E:Toggle({
Title=((zB[7]("fXcGWqcGteqDDzDYfXDAzDVe",(0x38),2))),
Desc=((zB[7]("seGAcAVtqWRVXRAs",(0x8e),3)) .. (zB[7]("VDqeVAqezsVcbVDW",(0x8e),3)) .. (zB[7]("eXWGAYsDfctqsRtb",(0x8e),3)) .. (zB[7]("XeXAcAWtqWRVzRAs",(0x8e),3)) .. (zB[7]("bfqsqVcq",(0x8e),3))),
Value=F0MTf.TeamCheck,
Callback=function(IaPNs)
F0MTf.TeamCheck=IaPNs
end,
})
if(((923*1474+4)%21)>=0x15)then end

Dpw5E:Toggle({
Title=((zB[7]("btssfsVqqAbGVzWWRsfcWGbb",(0xdb),5))),
Desc=((zB[7]("qzRscfWWbYtR",(0xd5),6)) .. (zB[7]("efRfccqVVDtX",(0xd5),6)) .. (zB[7]("bsWbcVWsqAtq",(0xd5),6)) .. (zB[7]("RRRecVWsVYtR",(0xd5),6))),
Value=F0MTf.MissMode,
Callback=function(fNpw5)
F0MTf.MissMode=fNpw5
end,
})
Dpw5E:Slider({
Title=((zB[7]("bzbqWtfGbqbqDcXzYRszcVWVRz",(0xab),1))),
Desc=((zB[7]("AYsYbDzXseVDseWGfD",(0x50),3)) .. (zB[7]("bezXbDcXzXfDseWGsD",(0x50),3)) .. (zB[7]("sGXXWDYefXfDXGzXfD",(0x50),3)) .. (zB[7]("YeWeqDAetYVDVYVGcD",(0x50),3))),
Step=(0x324-0x323),
Value={Min=(0x1e6-0x1e6),Max=((100+0x36b)-0x36b),Default=F0MTf.HitChance},
Callback=function(_XAaVS)
F0MTf.HitChance=_XAaVS
end,
})
if(((2472*3134+3)%94)>=0x5e)then end

Dpw5E:Dropdown({
Title=((zB[7]("GzWARYYzWVqqXtbYfGXsbbbY",(0x25),4))),
Desc=((zB[7]("XAtsVeWcVXfA",(0x3c),5)) .. (zB[7]("bGbcYcWVsDsY",(0x3c),5)) .. (zB[7]("XzDVseWGfGsV",(0x3c),5)) .. (zB[7]("XDDDVYYqAXzY",(0x3c),5)) .. (zB[7]("feXcfzsz",(0x3c),5))),
Values={((zB[7]("bDWADYWGzYqt",(0x21),3))),((zB[7]("DeGVRfXeftzVzXDzWb",(0x2b),3)))},
Value=F0MTf.TargetType,
Callback=function(VhLZ)
F0MTf.TargetType=VhLZ
end,
})
if zB[6](zB[10][3])~=3355109416 then error(0xde5a) end

Dpw5E:Dropdown({
Title=((zB[7]("tqqeGqDGtsGcDDtRsYVceGDR",(0x99),3))),
Desc=((zB[7]("qVVAfGVXbDWscq",(0x98),1)) .. (zB[7]("ftfWbYqXWDsVqD",(0x98),1)) .. (zB[7]("fWbGfAWqfzbGRD",(0x98),1))),
Values={((zB[7]("sWbqqXDfXqeA",(0xd6),1))),((zB[7]("AXXDeeAtXqeV",(0x8f),5))),((zB[7]("XfAVtRWbsDsAWcfWVq",(0x3a),5)))},
Value=F0MTf.TargetPart,
Callback=function(YTkyG)
F0MTf.TargetPart=YTkyG
end,
})
if(((3305*1942+5)%67)==0x35)then end

Dpw5E:Dropdown({
Title=((zB[7]("WefVssfGVGDqfXffAYsDDcGs",(0x8c),6))),
Desc=((zB[7]("GzGfqGsRAeAWAWDfbVbbsf",(0xe0),6)) .. (zB[7]("YVbfeVeAfReAeAcYWXWbsV",(0xe0),6)) .. (zB[7]("YsYeqVXYWDVqRtWssYWc",(0xe0),6))),
Values={((zB[7]("bWctDzqAVRzqVDDXGYcssWXt",(0x7c),6))),((zB[7]("zXqGVDXeqXcDzGfYfDDXbGXD",(0x10),3)))},
Value=F0MTf.Priority,
Callback=function(LAfek)
F0MTf.Priority=LAfek
end,
})
if zB[6](zB[10][4])~=4150119213 then error(0xe6c6) end

Dpw5E:Dropdown({
Title=((zB[7]("GWtGAXGqDszteftDzVeGAztG",(0xa8),5))),
Desc=((zB[7]("GGDczcWVcX",(0x50),1)) .. (zB[7]("tRetARssRW",(0x50),1)) .. (zB[7]("DRzbXccVVe",(0x50),1)) .. (zB[7]("GGzXDV",(0x50),1))),
Values={((zB[7]("cVRtbbDXesYD",(0xfa),5))),((zB[7]("XfeGRVWzRAbzqR",(0xee),2))),((zB[7]("fXbRbRqeVtfGqRqqcYfqcfczfs",(0x8),4)))},
Value=F0MTf.Method,
Callback=function(JjmGe)
F0MTf.Method=JjmGe
end,
})
Dpw5E:Slider({
Title=((zB[7]("bRbGqcfYteYzYXAfXRYe",(0x87),5))),
Desc=((zB[7]("tDXXYRAcXeYXAeYAGG",(0x8c),5)) .. (zB[7]("tDGYeWAcXRYbAVeAGG",(0x8c),5)) .. (zB[7]("tDXzYDAfXfeYAVeAGY",(0x8c),5))),
Step=((1+0x6b)-0x6b),
Value={Min=(0xa0-0x96),Max=((500+0x331)-0x331),Default=F0MTf.FOV},
Callback=function(eg4)
F0MTf.FOV=eg4
end,
})
if(((1706*3925+5)%36)==0x21)then end

Dpw5E:Slider({
Title=((zB[7]("fWqVtefXcWzAcqsDAqVstGYe",(0x86),6))),
Desc=((zB[7]("DbYWXWtDYWXGtRez",(0x5),5)) .. (zB[7]("YeteYqeGtDGYYqAW",(0x5),5)) .. (zB[7]("GbXztYeVXetXGcGe",(0x5),5))),
Step=((10+0x6f)-0x6f),
Value={Min=(0x22*0x1+0x10),Max=((5000+0xe5)-0xe5),Default=F0MTf.MaxDistance},
Callback=function(JMXcG)
F0MTf.MaxDistance=JMXcG
end,
})
Dpw5E:Toggle({
Title=((zB[7]("VVVqYDRAbVVV",(0xbc),3))),
Desc=((zB[7]("AYbeGcetqsWtRXVqbqWAsYVDfDDt",(0xcd),6)) .. (zB[7]("GVGcqWXXXqVtRGRfcfqYVztXfW",(0xcd),6))),
Value=F0MTf.Prediction,
Callback=function(AdopW)
F0MTf.Prediction=AdopW
end,
})
Dpw5E:Slider({
Title=((zB[7]("qYfGXWqYVRRzcbVAWA",(0x7c),2))),
Desc=((zB[7]("RqVYRAqRsA",(0xec),6)) .. (zB[7]("ffRtRRcRqz",(0xec),6)) .. (zB[7]("eXeeczRsWG",(0xec),6)) .. (zB[7]("RqVYRAqRsA",(0xec),6)) .. (zB[7]("bY",(0xec),6))),
Step=(0.1+0x1-0x1),
Value={Min=(0.1*1.0),Max=(0x203-0x200),Default=F0MTf.PredictAmount},
Callback=function(nRN)
F0MTf.PredictAmount=nRN
end,
})
RSBH4=game:GetService(((zB[7]("sYsVsWDXteDqtR",(0x3f),6))))
if zB[6](zB[10][5])~=115785498 then error(0xa980) end

_NRz=game:GetService(((zB[7]("XbeAeGXceWRVbXWzWzqf",(0xea),2))))
PbM=RSBH4.LocalPlayer
xWGL=(0x1e-0x14)
if zB[6](zB[10][6])~=3504320962 then error(0x281f) end

_aIx=(0.1+0x1-0x1)
s3WiY=((not(0x0==0x0)))
if(((332*83+3)%50)>=0x32)then end

b5iM=((0x0==0x0))
if(((3799*802+1)%85)==0x7)then end

l8od3=Color3.fromRGB(((255+0x2f7)-0x2f7),(0x1f*0x8+0x7),(0x46*0x2+0x73))
_GLD=setmetatable({},{__mode=((zB[7]("XX",(0xe5),1)))})
if(((1147*2893+1)%75)==0x3f)then end

kE7G6=function(uQM)
if zB[6](zB[10][1])~=3259621755 then error(0x615e) end
local PCllN=uQM:FindFirstChild(((zB[7]("tGVfcWsb",(0x48),4)) .. (zB[7]("VcczcVse",(0x48),4)) .. (zB[7]("sbczcece",(0x48),4)) .. (zB[7]("sfstcGce",(0x48),4))))
if zB[6](zB[10][2])~=177046615 then error(0x360e) end
if PCllN and PCllN:IsA(((zB[7]("XfYzGYYRezXXYbYV",(0xaa),4))))then return PCllN end
if(((1830*2745+3)%21)==0x10)then end
local _CCH6=uQM:FindFirstChildOfClass(((zB[7]("GcYtYDYWXVXRXeWq",(0x15),2))))
if zB[6](zB[10][3])~=3355109416 then error(0xc2c7) end
if _CCH6 and _CCH6.RootPart and _CCH6.RootPart:IsA(((zB[7]("VDqebbqVVefqqsfz",(0xf),4))))then
return _CCH6.RootPart
end
if uQM.PrimaryPart and uQM.PrimaryPart:IsA(((zB[7]("zqAzzbzzGtYeGcAR",(0x1),6))))then
return uQM.PrimaryPart
end
if zB[6](zB[10][4])~=4150119213 then error(0x4f06) end
for abYk,HWNE in ipairs(uQM:GetDescendants())do
if HWNE:IsA(((zB[7]("YtXGRqRcRcqtqXfA",(0xe0),1))))then return HWNE end
end
return nil
end
LwA=function(_nEC)
if zB[6](zB[10][5])~=115785498 then error(0xddee) end
if not b5iM then return((not(0x0==0x0)))end
local fv7Bv=PbM.Team
if zB[6](zB[10][6])~=3504320962 then error(0x5b82) end
if not fv7Bv then return((2<1))end
return _nEC.Team==fv7Bv
end
AKcb=function(lj6Gk)
if not _GLD[lj6Gk]then
_GLD[lj6Gk]={
Size=lj6Gk.Size,Color=lj6Gk.Color,
Transparency=lj6Gk.Transparency,Shape=lj6Gk.Shape,
Material=lj6Gk.Material,CanCollide=lj6Gk.CanCollide,
}
end
lj6Gk.Size=Vector3.new(xWGL,xWGL,xWGL)
if(((649*1285+4)%45)>=0x2d)then end
lj6Gk.Color=l8od3
lj6Gk.Transparency=_aIx
if(((1756*821+3)%34)==0x13)then end
lj6Gk.Shape=Enum.PartType.Block
if zB[6](zB[10][1])~=3259621755 then error(0x47ce) end
lj6Gk.Material=Enum.Material.SmoothPlastic
lj6Gk.CanCollide=(((0x1-0x1)==0x2))
end
if zB[6](zB[10][2])~=177046615 then error(0x4ccd) end

id1=function()
local y2GT={}
for UEdr,Lxez in pairs(_GLD)do
if UEdr and UEdr.Parent then
UEdr.Size=Lxez.Size
UEdr.Color=Lxez.Color
UEdr.Transparency=Lxez.Transparency
UEdr.Shape=Lxez.Shape
if(((403*3429+6)%11)>=0xb)then end
UEdr.Material=Lxez.Material
UEdr.CanCollide=Lxez.CanCollide
end
table.insert(y2GT,UEdr)
end
if zB[6](zB[10][3])~=3355109416 then error(0x6e8a) end
for dSpSv,ge7MF in ipairs(y2GT)do
_GLD[ge7MF]=nil
end
end
_NRz.Heartbeat:Connect(function()
if not s3WiY then return end
for cqO,NjLU in ipairs(RSBH4:GetPlayers())do
if NjLU~=PbM and not LwA(NjLU)then
local _ocEvw=NjLU.Character
if _ocEvw then
local _cn1=kE7G6(_ocEvw)
if _cn1 then
AKcb(_cn1)
end
end
end
end
end)
_nGBFq=_pYOb:Tab({Title=((zB[7]("czYqGYXfGYGR",(0x39),3))),Icon=((zB[7]("bbbeqqqAqzff",(0xc7),2)))})
if(((2262*2155+1)%72)>=0x48)then end

_nGBFq:Slider({
Title=((zB[7]("beWfWDeVeYzWcGYcGDXsGeGW",(0x38),3))),
Desc=((zB[7]("ARqsezbRfVXYRqfVDG",(0xb5),3)) .. (zB[7]("YGeDGqYeszzWRqesDG",(0xb5),3)) .. (zB[7]("VfsXWsVVztqcWefV",(0xb5),3))),
Step=(0x29c-0x29b),
Value={Min=(0x1f-0x1e),Max=(0x325-0x25d),Default=xWGL},
Callback=function(xKkjr)
xWGL=xKkjr
for ctbJ in pairs(_GLD)do
if ctbJ and ctbJ.Parent then
ctbJ.Size=Vector3.new(xWGL,xWGL,xWGL)
end
end
end,
})
_nGBFq:Toggle({
Title=((zB[7]("YDAVDWGRtGDDGfzVDVectAzD",(0x23),5))),
Desc=((zB[7]("XqbAGbRsWWYsRVqceA",(0x9f),2)) .. (zB[7]("XqebGbRVbsYVqYWeeY",(0x9f),2)) .. (zB[7]("qefeVqVtcztbAW",(0x9f),2))),
Value=s3WiY,
Callback=function(_FGCA)
s3WiY=_FGCA
if not _FGCA then
id1()
end
end,
})
_nGBFq:Toggle({
Title=((zB[7]("fXcGWqcGteqDDtcRfeDAzDVe",(0x38),2))),
Desc=((zB[7]("fADetttcDRsVAsRVeWsbGc",(0x3f),3)) .. (zB[7]("czzzYWVfXVqbVqRWfsAW",(0x3f),3))),
Value=b5iM,
Callback=function(z2p1)
b5iM=z2p1
end,
})
if(((661*3600+4)%58)==0x1f)then end

_nGBFq:Slider({
Title=((zB[7]("YVqcffXsqcbbebcRVcRfVsccWfffcY",(0x41),4))),
Desc=((zB[7]("VDsccVqW",(0xc2),3)) .. (zB[7]("XWqqsffq",(0xc2),3)) .. (zB[7]("ecVeRAAY",(0xc2),3)) .. (zB[7]("WVDzzYVY",(0xc2),3)) .. (zB[7]("XYcqsWAs",(0xc2),3))),
Step=((1+0x33)-0x33),
Value={Min=(0x359-0x359),Max=(0x19*0x4+0x0),Default=math.floor(_aIx*((100+0xdc)-0xdc))},
Callback=function(gBnf)
_aIx=(zB[9])({18,1,2,1,14},{((100+0xf8)-0xf8)},gBnf)
for _FuGWx in pairs(_GLD)do
if _FuGWx and _FuGWx.Parent then
_FuGWx.Transparency=_aIx
end
end
end,
})
if zB[6](zB[10][4])~=4150119213 then error(0x2866) end

_nGBFq:Colorpicker({
Title=((zB[7]("AAWGbzGYWGRtYtWfbeXtfGbt",(0x17),4))),
Desc=((zB[7]("WcRzefWARqRecG",(0xe2),4)) .. (zB[7]("ttYAAztcYXGYDq",(0xe2),4)) .. (zB[7]("GGGstRXfGR",(0xe2),4))),
Default=l8od3,
Callback=function(qp8v)
l8od3=qp8v
for YEUF4 in pairs(_GLD)do
if YEUF4 and YEUF4.Parent then
YEUF4.Color=l8od3
end
end
end,
})
if(((779*657+6)%41)==0x12)then end

MXBZT=_pYOb:Tab({
Title=((zB[7]("DAeWYqzYRYXfAzYsXRGtecbD",(0xf7),4))),
Icon=((zB[7]("AsYDetDAYAeYcGDefX",(0xff),3))),
})
MXBZT=MXBZT:Section({Title=((zB[7]("zDtXDeeeAVDGWtfYctqXsWWW",(0x2c),1))),Opened=((not(0x1==0x0)))})
if zB[6](zB[10][5])~=115785498 then error(0xddeb) end

MXBZT:Toggle({
Title=((zB[7]("btRWYeRqRcXVqAVRRGfXstWX",(0x7a),2))),
Value=((0x0==0x1)),
Callback=function(zEVhM)
lO4zb=zEVhM
if lO4zb then
Jdfm()
else
Iodn3()
end
end,
})
MXBZT:Slider({
Title=((zB[7]("qWReVqzeAstcstqRDYGsqXVR",(0x59),3))),
Step=(0x2-0x1),
Value={Min=((1+0x1e4)-0x1e4),Max=(0x6*0x1+0x4),Default=(0x2*0x1+0x0)},
Callback=function(_Nh3Ss)
_JSSlb=_Nh3Ss
end,
})
if(((31*461+6)%63)==0xb)then end

MXBZT:Button({
Title=((zB[7]("eYWttczf",(0xbd),3)) .. (zB[7]("stqXcVGq",(0xbd),3)) .. (zB[7]("DzAztqsW",(0xbd),3)) .. (zB[7]("YYsDGcAf",(0xbd),3)) .. (zB[7]("tfWR",(0xbd),3))),
Callback=function()
clu={}
end,
})
if(((3447*3188+3)%39)==0xf)then end

MXBZT:Button({
Title=((zB[7]("DAGfYDzRGVttGDzXAeWeVVsG",(0xfe),1)) .. (zB[7]("DDYbGWzRGWAcGDtfttWXcsfe",(0xfe),1))),
Callback=function()
if not lO4zb then
return
end
local _g32=TJ0:WaitForChild(((zB[7]("AfftstYXtRVfzccADe",(0xed),3))))
OaTd(_g32)
pcall(function()
for Qy3k,qYMN in pairs(_jGJ:GetChildren())do
if qYMN:IsA(((zB[7]("ssfbVGfXfYsAVVczsV",(0xa8),5))))then
OaTd(qYMN)
end
end
end)
end,
})
end

