--[[ This file is protected by ylw ]]
local kPx={}
kPx[1],kPx[2],kPx[3]=string.byte,string.char,table.concat
kPx[4]=(function()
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
kPx[6]=function(s)
local h=0
for i=1,#s do h=(h*131+kPx[1](s,i))%0x100000000 end
return h%0x100000000
end
kPx[5]={}
do local t="XqbsYGcftWAzRVeD" for i=1,#t do kPx[5][kPx[1](t,i)]=i-1 end end
kPx[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=kPx[2](kPx[4](kPx[5][kPx[1](s,i*2-1)]*16+kPx[5][kPx[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=kPx[2]((kPx[5][kPx[1](s,i*2-1)]*16+kPx[5][kPx[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=kPx[4](kPx[5][kPx[1](s,i*2-1)]*16+kPx[5][kPx[1](s,i*2)],(k*j)%256) o[j]=kPx[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=kPx[2]((kPx[5][kPx[1](s,i*2-1)]*16+kPx[5][kPx[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=kPx[2](kPx[4](kPx[5][kPx[1](s,i*2-1)]*16+kPx[5][kPx[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=kPx[5][kPx[1](s,i*2-1)]*16+kPx[5][kPx[1](s,i*2)] o[j]=kPx[2]((255-((e-(k+j*9)%256))%256)) end
end
return kPx[3](o)
end
kPx[9]=function(_Ey5,_q1d,...)
local _Bn={}
local JCq=0
local _yyu={...}
local CG=1
while CG<=#_Ey5 do
local tcR=_Ey5[CG]
if tcR==12 then CG=CG+1 JCq=JCq+1 _Bn[JCq]=_q1d[_Ey5[CG]]
elseif tcR==5 then CG=CG+1 JCq=JCq+1 _Bn[JCq]=_yyu[_Ey5[CG]]
elseif tcR==4 then JCq=JCq-1 _Bn[JCq]=_Bn[JCq]+_Bn[JCq+1]
elseif tcR==15 then JCq=JCq-1 _Bn[JCq]=_Bn[JCq]-_Bn[JCq+1]
elseif tcR==7 then JCq=JCq-1 _Bn[JCq]=_Bn[JCq]*_Bn[JCq+1]
elseif tcR==17 then JCq=JCq-1 _Bn[JCq]=_Bn[JCq]/_Bn[JCq+1]
elseif tcR==14 then JCq=JCq-1 _Bn[JCq]=_Bn[JCq]%_Bn[JCq+1]
elseif tcR==13 then JCq=JCq-1 _Bn[JCq]=_Bn[JCq]//_Bn[JCq+1]
elseif tcR==11 then JCq=JCq-1 _Bn[JCq]=_Bn[JCq]^_Bn[JCq+1]
elseif tcR==16 then JCq=JCq-1 _Bn[JCq]=_Bn[JCq].._Bn[JCq+1]
elseif tcR==1 then JCq=JCq-1 _Bn[JCq]=_Bn[JCq]==_Bn[JCq+1]
elseif tcR==8 then JCq=JCq-1 _Bn[JCq]=_Bn[JCq]~=_Bn[JCq+1]
elseif tcR==19 then JCq=JCq-1 _Bn[JCq]=_Bn[JCq]<_Bn[JCq+1]
elseif tcR==3 then JCq=JCq-1 _Bn[JCq]=_Bn[JCq]<=_Bn[JCq+1]
elseif tcR==10 then JCq=JCq-1 _Bn[JCq]=_Bn[JCq]>_Bn[JCq+1]
elseif tcR==6 then JCq=JCq-1 _Bn[JCq]=_Bn[JCq]>=_Bn[JCq+1]
elseif tcR==18 then _Bn[JCq]=-_Bn[JCq]
elseif tcR==2 then _Bn[JCq]=not _Bn[JCq]
elseif tcR==9 then _Bn[JCq]=#_Bn[JCq]
end
CG=CG+1
end
return _Bn[JCq]
end
do
local ok3,b=pcall(function() return kPx[1]("A",1)==65 and kPx[2](66)=="B" and kPx[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x1535) end
end
kPx[10]={"81613c8a1027e55a800d339efb5f","74a57dc490d730edd689942a8dbb","303d87bf2071311b03e66","ff560ac325a01","556e4d53d53030f80737dcd48","3fb6f351bed532d76c84dfd17de"}
if kPx[6](kPx[10][1])~=781179222 or kPx[6](kPx[10][2])~=2395263414 or kPx[6](kPx[10][3])~=1191412570 or kPx[6](kPx[10][4])~=1624772393 or kPx[6](kPx[10][5])~=1208147624 or kPx[6](kPx[10][6])~=539404022 then error(0x3392) end
kPx[11]=loadstring or load
local t5FYj,_UOv4i,_rrAH,KJO,_OSe8y
do
local aH5K,UBTP,_HIQN8,_L9BU,euu,TEC5,_crfR,nEFkk,_HhBn,fNkU,_OPfo,FXOof,_ci7,tVN,giv,_tMVQu,JaO,_tXeV,_xzv0j,Vicy,_R8FF,GQI,XWkv,_OgTY,_nJWbS,wz0w,DfaA,Sqccv,ubYJe,Rzdax,_th3,Kc6y,DPNIi,_eBaZr,of0,_vGclr,_qzJ,_AVr,XpMQ,JrAm,sPiP,Kgj4s,_wGz,iKQt,kRJX,_MEim,xXce,yezb,_suDSr,_pqkN,_U66ZS,LGi,_RoZxg,aNoJ,b3cGv,_OGVmR,ibc,fCY,jEVP,kjN,mBhK,_Vlh,La5N,bRpxc,PmJr,Pxz,_SKrEY,_DRImv,Hhmo,wIB0,_P0M6O,zYAlo,yBa2,BAY,_DjzcC,_A6Q,QrGvC,Alh3,u3xcA,CXro,n8Y,_vh2,_vVf3X,o5jQU,hYo,sASM,A7D,TMXKA,_nHf5q,QQNYn,jhh,xFAhx,cHdZs,_tTq,r0p,_ahO4,iMMQt,_PG3r,Umzga,FmFo,_ukt,a9Y,yFfts,Ngmx,HimUl
t5FYj=(kPx[11])(game:HttpGet(((kPx[7]("eqRGRWzYzcADVDtVWAtXzAzqWVGzGGYtsDYb",(0xa2),6)) .. (kPx[7]("VeeqXbzzzXzsVDWXtVtVfGfbctczGsGfYXsG",(0xa2),6)) .. (kPx[7]("VDVWRRRXDXAsAfWDtWRszRzqAcWVWYYGYfsq",(0xa2),6)) .. (kPx[7]("zYAfAbVDWcWbWqfRzqcWcGcYYDtYsf",(0xa2),6)))))()
_UOv4i=t5FYj:CreateWindow({
Title=((kPx[7]("qDXRRRXzXfDRVR",(0x89),2))),
Icon=((kPx[7]("GtGqseYc",(0x18),4))),
Author=((kPx[7]("RVGVezGDAWsW",(0x1f),3))),
Folder=((kPx[7]("stGWbteefXqbcc",(0xa2),3))),
Background=((kPx[7]("tctDfRcGGqqGqsccsqXAXYqGDDDGtAVbVqAcDfzRWftccXceqfXbfqcbsX",(0xe1),1)) .. (kPx[7]("tfWAcfsAGXYeYzccbYXcqcXeAGDDRqVXVAztDfttWsWccbscYDGebqbAsD",(0xe1),1)) .. (kPx[7]("zqWDcfcbYRYsGsbtsbsRYqYAzsAqWYtYtfDseRVXRqRVsGsfGcGVbf",(0xe1),1))),
Transparent=(((0x1+0x0)==0x1)),
Size=UDim2.fromOffset((0xd*0x2c+0x8),(0x38e-0x1c2)),
Transparency=(0.0+0x0),
Theme=((kPx[7]("tYARAttR",(0xb3),1))),
SideBarWidth=(0x1068-0xfa0),
ScrollBarEnabled=(((2-1)==0x1)),
})
if(((2059*1862+2)%51)==0x16)then end

aH5K=_UOv4i.UIElements.Main
if aH5K then
local vRUW=Instance.new(((kPx[7]("qcXeRctDcfAVtYVV",(0x88),3))))
vRUW.Name=((kPx[7]("VGVYVqRVRtAXAzzYAYfs",(0x2a),2)))
vRUW.Thickness=(1.5*1.0)
if(((2589*2158+4)%78)>=0x4e)then end
vRUW.Color=Color3.fromRGB(((60+0x17e)-0x17e),(0x46*0x2+0xa),(0x17*0xb+0x2))
vRUW.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local Kao=Instance.new(((kPx[7]("besfRcDceceeeYDGDVeb",(0xbc),5))))
if(((3416*1516+3)%16)==0x6)then end
Kao.Name=((kPx[7]("VqDAeRDWVtVXRYRRRbRzVDRX",(0xc8),5)))
Kao.Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x118-0x50),(0x304-0x219),(0x1ff-0x100))),
ColorSequenceKeypoint.new((0.3*1.0),Color3.fromRGB((0xf78-0xf00),(0xe*0xd+0x8),(0x166-0x67))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x27e-0x256),(0x3d*0x2+0x8),(0x2b8-0x1b9))),
ColorSequenceKeypoint.new((0.8*1.0),Color3.fromRGB((0x9*0x2+0x2),(0x18*0x2+0x16),(0x11*0xb+0xd))),
ColorSequenceKeypoint.new((0x292-0x291),Color3.fromRGB((0x3*0x2+0x2),(0x244-0x230),((60+0x342)-0x342)))
})
if kPx[6](kPx[10][1])~=781179222 then error(0x7ff5) end
Kao.Enabled=(((2-1)==0x1))
Kao.Offset=Vector2.new((0x13d-0x13d),(0x56-0x56))
if kPx[6](kPx[10][2])~=2395263414 then error(0x1628) end
vRUW.Parent=aH5K
Kao.Parent=vRUW
task.spawn(function()
local tiMG=(0x27*0x1+0x1)
while aH5K and aH5K.Parent do
task.wait((0.01*1.0))
Kao.Rotation=(Kao.Rotation+tiMG*(0.1+0x0))%(0x32a0-0x3138)
end
end)
end
_UOv4i:EditOpenButton({
Title=((kPx[7]("qDsssbbAVDqsqA",(0x28),4))),
Icon="",
CornerRadius=UDim.new(((0+0x43)-0x43),(0x2*0x8+0x0)),
StrokeThickness=(0x2*0x1+0x0),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x19b-0x19b),Color3.fromRGB((0x3e7-0x31f),(0x32*0x2+0x87),(0xff0-0xef1))),
ColorSequenceKeypoint.new((0.45+0x1-0x1),Color3.fromRGB(((90+0x65)-0x65),(0xd48-0xc9e),(0x6c*0x2+0x27))),
ColorSequenceKeypoint.new((0.75+0x1-0x1),Color3.fromRGB((0x1f2-0x1d4),((110+0x201)-0x201),(0x1f*0x8+0x7))),
ColorSequenceKeypoint.new((0x34b-0x34a),Color3.fromRGB((0x3*0x2+0x4),((30+0x1da)-0x1da),(0x10*0x2+0x30)))
}),
Draggable=(((2-1)==0x1)),
})
if(((1687*3219+5)%11)==0x2)then end

_UOv4i:Tag({
Title=((kPx[7]("DebVfXDb",(0x9c),3)) .. (kPx[7]("sAtAqbWf",(0x9c),3)) .. (kPx[7]("qzseccec",(0x9c),3)) .. (kPx[7]("XeGDzsDb",(0x9c),3)) .. (kPx[7]("AbfY",(0x9c),3))),
Color=Color3.fromHex(((kPx[7]("qqfXzGVRVWstqR",(0x2e),3))))
})
if(((4093*1680+1)%95)>=0x5f)then end

_UOv4i:Tag({
Title=((kPx[7]("VqzzAsAXzVAczfAA",(0x42),5))),
Color=Color3.fromHex(((kPx[7]("DDqVqtqsXeDsee",(0x1f),4))))
})
if kPx[6](kPx[10][3])~=1191412570 then error(0x395d) end

_UOv4i:Tag({
Title=((kPx[7]("qcRVtsGzebzVYWeYsRAcRcRzWfDt",(0xa6),3)))..os.date(((kPx[7]("WetDsXsqzebscsAW",(0xfb),3)))),
Color=Color3.fromHex(((kPx[7]("RRRtRqztAGWDts",(0x59),2))))
})
if(((1665*1432+5)%97)==0x1d)then end

UBTP=_UOv4i:Tab({
Title=((kPx[7]("qsqscXbXDbYzXDeesfDeVebb",(0x35),2))),
Icon=((kPx[7]("AzAWAzAc",(0xb2),4))),
})
if kPx[6](kPx[10][4])~=1624772393 then error(0xff2b) end

_HIQN8=UBTP:Section({Title=((kPx[7]("tYzXtztW",(0xbb),1)) .. (kPx[7]("ettRtfRD",(0xbb),1)) .. (kPx[7]("WeeYRRVD",(0xbb),1)) .. (kPx[7]("eceGRRVt",(0xbb),1))),Opened=((not(0x1==0x0)))})
if(((4059*2196+6)%17)==0xc)then end

_HIQN8:Paragraph({
Title=((kPx[7]("VVWVVRVtRVAV",(0x5a),2)) .. (kPx[7]("zYAzAfRGttRc",(0x5a),2)) .. (kPx[7]("AVWVWttD",(0x5a),2))),
Desc=((kPx[7]("tbAzfbAYXYbVRYDzeXAWXYDRtARAAGfYWYzDGtfzAWszeAGAGWqWYRGeDRfVAccVWDXfXbzVXAXeAqRzestfVtVfcARtRqYDVbDzRb",(0x15),6)) .. (kPx[7]("DWGcYYVebebVRXqeqfAGVcVqtRVWVVfXWAzbGcVfXXRfDWfetfqGGccRDAqVYXesqeDRRWYffXsfcWeAeztWRVAXcDtVtbGXWDfWst",(0x15),6)) .. (kPx[7]("qWbWVcbDqVztXeVGAqebRGtGzfVqcfqftWWWYcWDtVbtAAVsWARRsfseezbeszReXGXzzcDqDDWzeAVbfDRDRAcGWsWVYtWVtq",(0x15),6))),
Image=((kPx[7]("XAXAXXDc",(0x89),2))),
ImageSize=(0x528-0x500),
})
_L9BU=UBTP:Section({Title=((kPx[7]("cVtqtXftbVcqctqe",(0xda),4)) .. (kPx[7]("ffYVYGYbszstsqsY",(0xda),4))),Opened=((0x0==0x1))})
if kPx[6](kPx[10][5])~=1208147624 then error(0xc459) end

_L9BU:Paragraph({
Title=((kPx[7]("DbsWWRbq",(0xe5),3)) .. (kPx[7]("WcDWGDef",(0xe5),3)) .. (kPx[7]("WfYVVWtX",(0xe5),3)) .. (kPx[7]("DfYVRWXf",(0xe5),3))),
Desc=((kPx[7]("YDsbXADbAXDRWb",(0x27),3)) .. (kPx[7]("VtzYYWXGbzGYtD",(0x27),3)) .. (kPx[7]("VWWbGVRcbDqXqV",(0x27),3))),
Image=((kPx[7]("AszzzstW",(0xb8),1))),
ImageSize=(0x24c-0x224),
})
if kPx[6](kPx[10][6])~=539404022 then error(0x9627) end

euu=UBTP:Section({Title=((kPx[7]("RYVtVfRD",(0x83),4)) .. (kPx[7]("WtRRVstW",(0x83),4)) .. (kPx[7]("ReAYWRWW",(0x83),4)) .. (kPx[7]("AcAsWRWe",(0x83),4))),Opened=((0x0==0x1))})
euu:Paragraph({
Title=((kPx[7]("qYRcRWDWAAWeWWAW",(0xed),6)) .. (kPx[7]("DDDVDbezeXVWRVWD",(0xed),6))),
Desc=((kPx[7]("fGsGqecqXeDqYeDGeYscebDDbXWbGWtb",(0x20),2)) .. (kPx[7]("btcDqAsAGRqRDeYGVeXebeXbVVqeRDzY",(0x20),2)) .. (kPx[7]("sqqccfXAbYGbqDeqsDVqXbbfRGVqqYVc",(0x20),2)) .. (kPx[7]("qtqectsYDVGYXDetsDXzXYbfWWcXtWYf",(0x20),2))),
Image=((kPx[7]("fDfGfsYf",(0xb),5))),
ImageSize=(0x3*0xd+0x1),
})
TEC5=UBTP:Section({Title=((kPx[7]("sfssbtXt",(0xb5),2)) .. (kPx[7]("DqbDqRVR",(0xb5),2)) .. (kPx[7]("XqDtDYqb",(0xb5),2)) .. (kPx[7]("XGDtDseA",(0xb5),2))),Opened=(((1+1)==0x1))})
TEC5:Paragraph({
Title=((kPx[7]("zzcqftftXzcq",(0xea),1)) .. (kPx[7]("WbbYYfbDXGXt",(0xea),1)) .. (kPx[7]("VWsYsDbA",(0xea),1))),
Desc=((kPx[7]("XeVGDezRbVsXfXbeqXGzqsDVYbqsXRsXeqRYqttWGXfW",(0x17),2)) .. (kPx[7]("seYettYAGYfbeYAzVYWbeRqsYGebDWsqRfeWqtRVzbXs",(0x17),2)) .. (kPx[7]("WWYAbVtqsVbbceqADWGzDGDsYbDeetbVebRYqtzWRqXY",(0x17),2)) .. (kPx[7]("WAYAGDtXqRbecVqXqcGfRttDztfcefeAbAetRAqGebVz",(0x17),2)) .. (kPx[7]("bDbDtqGXbbcebtXsGfRttDztfcXRRzbWVWzVqqAcWe",(0x17),2))),
Image=((kPx[7]("bAVzbtsW",(0x5f),3))),
ImageSize=(0xfe-0xd6),
})
if kPx[6](kPx[10][1])~=781179222 then error(0x3ed5) end

_crfR=UBTP:Section({Title=((kPx[7]("cqfGfYcRbqGGGRqb",(0xe6),4)) .. (kPx[7]("czYqsWscbDbRbGbG",(0xe6),4))),Opened=((not(0x0==0x0)))})
if kPx[6](kPx[10][2])~=2395263414 then error(0xcba2) end

_crfR:Paragraph({
Title=((kPx[7]("RqDDReVb",(0x80),1)) .. (kPx[7]("AVRsRbWY",(0x80),1)) .. (kPx[7]("VzAztWtY",(0x80),1)) .. (kPx[7]("AsAAtWtf",(0x80),1))),
Desc=((kPx[7]("secAGYWWcAcstfstqzcDeXAfVX",(0x6e),2)) .. (kPx[7]("GGAAqtVDXtRcsGbYfcbbsDcXVe",(0x6e),2)) .. (kPx[7]("ttAAYzcqWbXsRADszqseqecqDt",(0x6e),2)) .. (kPx[7]("sRsYWcYcGzfReezGVeWRsb",(0x6e),2))),
Image=((kPx[7]("AAszctWW",(0xff),3))),
ImageSize=(0x13*0x2+0x2),
})
nEFkk=UBTP:Section({Title=((kPx[7]("zzWDWYccbsGD",(0xfa),5)) .. (kPx[7]("WbVAAzsqbVsc",(0xfa),5)) .. (kPx[7]("VWRAVssb",(0xfa),5))),Opened=((0x0==0x1))})
if kPx[6](kPx[10][3])~=1191412570 then error(0x933b) end

nEFkk:Paragraph({
Title=((kPx[7]("VqtstczccfGzGccc",(0xaa),6)) .. (kPx[7]("zDzAADAtWVWctAGR",(0xaa),6))),
Desc=((kPx[7]("zzRcAfeXWAttRzWGDezAVDDsWGbAXtYzXVqzeAtRRDARqztqztRVtDtbAWRXReGsVzAcRfYqbtYRbzGqYWqXWzAfDsWYAAfbfefVtbRqXqftsGssGqYGYVsfGzcteeWsAGqDqYcfcRtGVcVqcDXGbqYtXfYcssccYtRebYsfqVXtVzeDRYGqGRGDVtezRfVfAGeVAWWstccYcXfRGRGVffcqfRtRRWXeftqVbDGsftfqszYefDsssRsDRWtGDRzcRsRsWeszsYYYXzsRDDDzRbXWcbttDDAsADVWDcDftqVYDWzszctGGYXzffsRceYssfetzeteXVcDcezbetVGcAXfbGYRqWftsGfsffRcsYsDseRezDDRzfVtVYWVseXGYfstscbDGsYzXWcDzWDqWAzYVAVfRqGbYqGsAAfqbXbeGtGYYzXbctfzeWAfttVYeRVRczGGGAAqczqeqsGscRGWsWfGYcsbbsssXAVXesVRztRDDGcVqtbeYWbbczebVYRsVAeDWstzRWzDDezbesVqWWbfbGWbtGWs",(0xd3),1)) .. (kPx[7]("RXXzYWWbDqtDzsVVeXDYtYeYescRXDXztqtzeYDfXqYcYAeVWcAWVfWzezzDeeezzqzAzYtfGbYAfVsecDYeeYAfzVRDzVVRzGRYRbYczRzDzeYeqVfsszGAYcqXtcWXRfzWAGfccVYDYeWRbtbqYfsbssbqGcccqtGbtzDbzDWsXRfzfcYGWcRGbVfRsfXebWYVYGXefYWssRbAXcqGAYVVRWtReYbDfYbYbqGbcXYVeRVWVcbGDGAbtcVeRRDRGbGeGYAfeYReYzqDcDAGtVVVRtbfscRGWDzbAeeDeYWfVsbefVsGbsGAYGGYVYRcbebVDRzzzYAYDbeqteDVqAcAXXqstYDGDeDVXscDzcDYAXtAXAfbfRfDtYDssffcszXXGDGzcYXYGfYteDADWVqVXYcffctcDsRtcDbfqRGcqGGGsecDfbqAWXAsqYXAcecVzseXeGcYscqAYDsffzbAGzGbqsWAztbeqAqWcYzcVDRXWDqGqqffXbqYbqctcsVeRzbWsYRYzbWsAXeseftARYXzfqsfbDGz",(0xd3),1)) .. (kPx[7]("GYGcqezDWYRYzDWsfzcfYRYDWzqbXfYYszXRbDfWGbRbRVbGstRbAVtXAtesDsYXzYAszAYqbtcWbWfccfRYsbseDWtVWDAYRYRbtDVAqRAbAztGWtbXGDYtXAcftfDGWYWDVRRWDcttDfVbzzAstRtDGWcRcbXGfWfXeDzstsVGtYesczGbGRGDcWXWXWGYcYffsDGAcqsbscsGXtGAbAbcssGAYDAVzXfAseXRbbGWYDVDRtbzsbDtAVWbAqDVRVttDGqcfqqqbAGVcXfYXYcYcseRtDtzXYXRcYffbcqVqqDsztesRXRAAGAVVbRqbebVDRttzzAfebDAtDDfszcAqzqbWVDbsGGffqqetsWebAqtqccGzYeeVqWqszsGYfqcsGbeYXcqXzceteDXtcttVtDsDeGfYYGsAAfbbqsbGWfDftXXGcGtetAsteXffGcsfAtXRDXWctXGbWGsYAGfsWfGYRsfbcssXAVDDRDszAVsDtcqbAsGYWXXfeszGDfVqRWqAVRYzsARfRcbYRYDWzqbbYYcXXsW",(0xd3),1))),
Image=((kPx[7]("WRceftYY",(0xed),1))),
ImageSize=(0x17*0x1+0x11),
})
if(((160*2532+3)%87)==0x52)then end

_HhBn=UBTP:Section({Title=((kPx[7]("VGDWDcRY",(0xcb),5)) .. (kPx[7]("zWRGDAtb",(0xcb),5)) .. (kPx[7]("RDAVzqWb",(0xcb),5)) .. (kPx[7]("zfARzqWb",(0xcb),5))),Opened=((not(0x0==0x0)))})
if kPx[6](kPx[10][4])~=1624772393 then error(0xeb3d) end

_HhBn:Paragraph({
Title=((kPx[7]("zVWqWeWR",(0xf7),5)) .. (kPx[7]("VqAVWbVA",(0xf7),5)) .. (kPx[7]("AfRGVWRA",(0xf7),5)) .. (kPx[7]("VDRYVWRz",(0xf7),5))),
Desc=((kPx[7]("DYzDeRVDRecf",(0x62),4)) .. (kPx[7]("GfbbfYqcqzAX",(0x62),4)) .. (kPx[7]("DYzDeRcDXAbR",(0x62),4)) .. (kPx[7]("febGqWfXbGXf",(0x62),4)) .. (kPx[7]("tXYqYVfsbcsG",(0x62),4))),
Image=((kPx[7]("qzesDzRq",(0x70),1))),
ImageSize=(0x382-0x35a),
})
if kPx[6](kPx[10][5])~=1208147624 then error(0x5cf8) end

fNkU=UBTP:Section({Title=((kPx[7]("qDVDqeqAXDeD",(0x9c),2)) .. (kPx[7]("DceVeWXfRAXt",(0x9c),2)) .. (kPx[7]("etVDVAVq",(0x9c),2))),Opened=((0x0==0x1))})
if(((2196*1777+3)%78)==0x3f)then end

fNkU:Paragraph({
Title=((kPx[7]("ecbYqqVqqXXRXqeq",(0x8e),2)) .. (kPx[7]("DceVetVDVAVqRVez",(0x8e),2))),
Desc=((kPx[7]("cGebfDbXXADbVRXcAW",(0x27),3)) .. (kPx[7]("cfzsYDDsszRbtVtGfW",(0x27),3)) .. (kPx[7]("qGccDWqqYVzczDbXbG",(0x27),3)) .. (kPx[7]("XWbqsVDfWDqXGV",(0x27),3))),
Image=((kPx[7]("WVWfcVcq",(0xfc),5))),
ImageSize=((40+0x72)-0x72),
})
_OPfo=_UOv4i:Tab({
Title=((kPx[7]("DsWzWXVtRADf",(0xa),1))),
Icon=((kPx[7]("cDcfGqYq",(0x8c),5))),
})
FXOof=_OPfo:Section({Title=((kPx[7]("bDDAGtXRbsYqeYXWbRDYzDqt",(0x2c),2))),Opened=((1<2))})
if kPx[6](kPx[10][6])~=539404022 then error(0x3e40) end

FXOof:Paragraph({
Title=((kPx[7]("zDAVzsGszqAGXczsRVeVzttsVW",(0xed),2))),
Desc=((kPx[7]("RYzezfztADAAWVtsWcAcWD",(0x47),2)) .. (kPx[7]("ResqYYccWtWqtAtstRtRtf",(0x47),2)) .. (kPx[7]("RRRXzWzfAtAcAsWstVtcce",(0x47),2))),
Image=((kPx[7]("qffbbDGz",(0xc),3))),
ImageSize=(0x19*0x1+0xf),
})
if kPx[6](kPx[10][1])~=781179222 then error(0x3971) end

FXOof:Paragraph({
Title=((kPx[7]("DbWWAbVzRbVGtseGRWcGXeqb",(0xa),1))),
Desc=os.date(((kPx[7]("DDzWzADsAYAGRAtD",(0x63),2)))),
Image=((kPx[7]("sfsXscbAbeqDqfbs",(0x27),4))),
ImageSize=(0x10*0x1+0xe),
})
if(((1907*3187+6)%19)==0x2)then end

FXOof:Button({
Title=((kPx[7]("ARfVRRtYWfzWtqYRAbYsGstV",(0xa1),2))),
Desc=((kPx[7]("qYGXfAqDfGzcectezW",(0x77),5)) .. (kPx[7]("qYfVGVqbYWzYeGWzzc",(0x77),5))),
Callback=function()
setclipboard(((kPx[7]("fGYYRzDADWbtcDfeeVcR",(0x7f),3))))
t5FYj:Notify({
Title=((kPx[7]("ctbfbqfssVqqfAbAqs",(0x45),5))),
Content=((kPx[7]("sWcAeVDqDs",(0x8d),3)) .. (kPx[7]("VbWVcReYDc",(0x8d),3)) .. (kPx[7]("RbcfsYqWWe",(0x8d),3)) .. (kPx[7]("zfWYbWXe",(0x8d),3))),
Icon=((kPx[7]("eteqeqeV",(0xc4),5))),
Duration=(0x2a-0x27),
})
end,
})
FXOof:Button({
Title=((kPx[7]("WVbqqDfA",(0x6b),1)) .. (kPx[7]("DXssfcbb",(0x6b),1)) .. (kPx[7]("eYcVqbqA",(0x6b),1)) .. (kPx[7]("bWVYffqX",(0x6b),1)) .. (kPx[7]("RD",(0x6b),1))),
Desc=((kPx[7]("sXfRGcszcWGb",(0x69),5)) .. (kPx[7]("sXGXczszctYe",(0x69),5)) .. (kPx[7]("sVcRcDstfRGz",(0x69),5))),
Callback=function()
setclipboard(((kPx[7]("cWXAqzWYzGAcGfAXfqRb",(0xf1),3))))
t5FYj:Notify({
Title=((kPx[7]("GbfscsszYDfGeXWAAW",(0xaa),1))),
Content=((kPx[7]("DRWtAeVfRRVRsfWc",(0xb),1)) .. (kPx[7]("WfWbVVtsVccAGDYY",(0xb),1)) .. (kPx[7]("bqqYXsXDfGceGc",(0xb),1))),
Icon=((kPx[7]("VtAfAGWz",(0xae),1))),
Duration=((3+0x1de)-0x1de),
})
end,
})
if kPx[6](kPx[10][2])~=2395263414 then error(0xf52c) end

FXOof:Keybind({
Title=((kPx[7]("VqDzqszf",(0x96),6)) .. (kPx[7]("DVRzqcqA",(0x96),6)) .. (kPx[7]("XcbzRbqe",(0x96),6)) .. (kPx[7]("VYqWDVzf",(0x96),6)) .. (kPx[7]("XYXD",(0x96),6))),
Desc=((kPx[7]("tXWbtztftectftfYcRfG",(0xcd),4))),
Value=((kPx[7]("XVXGqeeeefDsRGVsAqAX",(0x52),1))),
Callback=function(wgun)
_UOv4i:Toggle()
end,
})
if(((636*1426+5)%20)==0x8)then end

_ci7=_UOv4i:Tab({
Title=((kPx[7]("VGVYWYRfVWff",(0x56),6))),
Icon=((kPx[7]("bGbeXDXG",(0x43),1))),
})
if(((3085*401+6)%73)>=0x49)then end

tVN=game:GetService(((kPx[7]("GDfXYtYDbcbbbe",(0x2),1))))
giv=game:GetService(((kPx[7]("GWffczYzGtcXGDYVYbsD",(0xf4),4))))
if kPx[6](kPx[10][3])~=1191412570 then error(0xce2a) end

_tMVQu=tVN.LocalPlayer
if kPx[6](kPx[10][4])~=1624772393 then error(0xfd2d) end

JaO=(0x2*0x1+0x0)
_tXeV=nil
_xzv0j=nil
if kPx[6](kPx[10][5])~=1208147624 then error(0x7c15) end

Vicy=nil
_R8FF=(0x2d4-0x2d4)
_ci7:Toggle({
Title=((kPx[7]("zWVAVWtqeXRGtWeGDeWXRcVb",(0x2d),5))),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(G0plF)
if G0plF then
local Lry=_tMVQu.Character
if not Lry then return end
local ANK=Lry:FindFirstChild(((kPx[7]("fGsGbebf",(0x1d),5)) .. (kPx[7]("GsbDbAbb",(0x1d),5)) .. (kPx[7]("cDbDbRsb",(0x1d),5)) .. (kPx[7]("cVbqsqsb",(0x1d),5))))
local _V9VVD=Lry:FindFirstChild(((kPx[7]("sssqsXbtqYqWqAec",(0x97),2))))
if not ANK or not _V9VVD then return end
_V9VVD.AutoRotate=(((0x1-0x1)==0x2))
_xzv0j=_V9VVD
Vicy=ANK
_R8FF=(0x23d-0x23d)
if _tXeV then
_tXeV:Disconnect()
_tXeV=nil
end
_tXeV=giv.Heartbeat:Connect(function(AJ75T)
if not Vicy or not Vicy.Parent then
_tXeV:Disconnect()
_tXeV=nil
return
end
_R8FF=(kPx[9])({5,1,5,2,5,3,7,4},{},_R8FF,JaO,AJ75T)
Vicy.CFrame=CFrame.new(Vicy.Position)*CFrame.Angles(((0+0x2aa)-0x2aa),_R8FF,(0x35b-0x35b))
end)
else
if _tXeV then
_tXeV:Disconnect()
_tXeV=nil
end
if _xzv0j then
_xzv0j.AutoRotate=((0x0==0x0))
_xzv0j=nil
end
Vicy=nil
end
end
})
if kPx[6](kPx[10][6])~=539404022 then error(0xebf0) end

_ci7:Slider({
Title=((kPx[7]("ztWzcfAYzAYtfRcbbetbcVqG",(0xf3),6))),
Desc="",
Value={
Min=(0x110-0x110),
Max=(0xc*0x8+0x4),
Default=(0x1ff-0x1fd),
Step=(0.1+0x0),
},
Callback=function(dcsRf)
JaO=dcsRf
end
})
GQI={}
XWkv=nil
_OgTY=(((0x1-0x1)==0x2))
_ci7:Toggle({
Title=((kPx[7]("fRbWsDczbcXRGWbADVYzezXY",(0x68),4))),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(FBZEh)
if FBZEh then
if _OgTY then return end
_OgTY=((0x0==0x0))
for lVfSe,X3zP in ipairs(workspace:GetDescendants())do
if X3zP:IsA(((kPx[7]("XzbtbXbYqXXDXcXRXRVeDzDseReAeW",(0x40),4))))and not GQI[X3zP]then
GQI[X3zP]=X3zP.HoldDuration
X3zP.HoldDuration=(0x0-0x0)
end
end
XWkv=workspace.DescendantAdded:Connect(function(_I1Q)
if _OgTY and _I1Q:IsA(((kPx[7]("GccqYDGGGsbAsVqGqfbzDADARDVDRt",(0xf9),1))))and not GQI[_I1Q]then
GQI[_I1Q]=_I1Q.HoldDuration
_I1Q.HoldDuration=(0x0-0x0)
end
end)
else
if not _OgTY then return end
_OgTY=(((0x1-0x1)==0x2))
for jpQ,Q5PB0 in pairs(GQI)do
if jpQ and jpQ.Parent then
jpQ.HoldDuration=Q5PB0
end
end
for jJgH in pairs(GQI)do
GQI[jJgH]=nil
end
if XWkv then
XWkv:Disconnect()
XWkv=nil
end
end
end
})
if(((2124*838+4)%23)==0xb)then end

_ci7:Button({
Title=((kPx[7]("szqDqYecAsVDeRcGbRXRfVsWqf",(0x3a),5))),
Desc="",
Icon=((kPx[7]("VAVGRtzsAc",(0x5a),5)) .. (kPx[7]("WARAVbAWAV",(0x5a),5)) .. (kPx[7]("RsVDRDeVAX",(0x5a),5)) .. (kPx[7]("VzVsVeAz",(0x5a),5))),
Callback=function()
local B9O=game.Players.LocalPlayer.PlayerGui:FindFirstChild(((kPx[7]("bqqXqsqs",(0x47),4))))
if B9O then B9O:Destroy()end
local _pdX=Instance.new(((kPx[7]("sGbXYGqGqGXRDcDRXs",(0x4e),6))))
local rsj=(0x2a2-0x2a1)
local agM=((0x0==0x1))
local Bimr=((not(0x0==0x0)))
local xpzw=Instance.new(((kPx[7]("bVqRqXqWqb",(0xb4),5))))
local OtMe2=Instance.new(((kPx[7]("RVRsRzzYtDADWstXcecX",(0x8c),1))))
local _m0yzI=Instance.new(((kPx[7]("tetbtRfGYRceGRYqbVbq",(0xcd),1))))
local lD9B=Instance.new(((kPx[7]("qYfzcDtYXWVVVsAtWRbX",(0x65),3))))
local _ZH92z=Instance.new(((kPx[7]("GYGbYRYYGXqDqbqRbY",(0x70),6))))
local WfeQL=Instance.new(((kPx[7]("cAXtsfAGXsebfDbVYARz",(0x8e),3))))
local tYp=Instance.new(((kPx[7]("fDGVsVbcqsXVqzesDD",(0x1e),1))))
local _uxD7=Instance.new(((kPx[7]("VWeGDseAzseqVzVcRRRc",(0x76),4))))
local _GchKX=Instance.new(((kPx[7]("VYRAzRzsAWVsWttzWGWV",(0xe9),6))))
local RcTF=Instance.new(((kPx[7]("bWeGDzDbRzDWDzecDADc",(0xbd),5))))
local KfNJ9=Instance.new(((kPx[7]("XXXRqAqqVAXtXbDVDseV",(0x4f),4))))
_pdX.Name=((kPx[7]("seXqXYqY",(0x46),1)))
_pdX.Parent=game.Players.LocalPlayer:WaitForChild(((kPx[7]("GWfXcXfsGAcbsbGzYA",(0xf2),4))))
_pdX.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
_pdX.ResetOnSpawn=((2<1))
xpzw.Parent=_pdX
xpzw.BackgroundColor3=Color3.fromRGB((0x1f*0x2+0x65),(0x60*0x2+0x3f),(0x4*0x22+0x1))
xpzw.BorderColor3=Color3.fromRGB(((103+0x36a)-0x36a),(0x32*0x2+0x79),(0x12*0xb+0xf))
xpzw.Position=UDim2.new((0.100320168*1.0),(0x0-0x0),(0.379746825+0x0),((0+0x2c3)-0x2c3))
xpzw.Size=UDim2.new((0x215-0x215),(0x5f*0x2+0x0),(0x81-0x81),(0x105-0xcc))
OtMe2.Name=((kPx[7]("fDfV",(0x1),2)))
OtMe2.Parent=xpzw
OtMe2.BackgroundColor3=Color3.fromRGB((0x25*0x2+0x5),(0x3cd-0x2ce),(0x39a-0x302))
OtMe2.Size=UDim2.new((0x230-0x230),(0xf0-0xc4),(0x0-0x0),(0x2d9-0x2bd))
OtMe2.Font=Enum.Font.SourceSans
OtMe2.Text=((kPx[7]("bGDYRq",(0xba),4)))
OtMe2.TextColor3=Color3.fromRGB(((0+0x3c)-0x3c),(0x20a-0x20a),(0x0-0x0))
OtMe2.TextSize=(14.0+0x1-0x1)
_m0yzI.Name=((kPx[7]("tAecYXWV",(0xdb),3)))
_m0yzI.Parent=xpzw
_m0yzI.BackgroundColor3=Color3.fromRGB((0x1428-0x1351),(0x1b*0x2+0xc9),(0xf99-0xf20))
_m0yzI.Position=UDim2.new((0x365-0x365),(0x1d7-0x1d7),(0.491228074*1.0),(0x41-0x41))
_m0yzI.Size=UDim2.new((0x18f-0x18f),(0x14*0x2+0x4),(0x0-0x0),(0x241-0x225))
_m0yzI.Font=Enum.Font.SourceSans
_m0yzI.Text=((kPx[7]("qbWfRX",(0x8e),3)))
_m0yzI.TextColor3=Color3.fromRGB((0x49-0x49),(0x2d0-0x2d0),(0x2ff-0x2ff))
_m0yzI.TextSize=(14.0*1.0)
lD9B.Name=((kPx[7]("cbfGeYff",(0x81),3)))
lD9B.Parent=xpzw
lD9B.BackgroundColor3=Color3.fromRGB((0xcf3-0xbf4),(0xb*0x16+0x7),((74+0xba)-0xba))
lD9B.Position=UDim2.new((0.702823281+0x1-0x1),(0x0-0x0),(0.491228074+0x0),(0x0-0x0))
lD9B.Size=UDim2.new((0x0-0x0),(0xd*0x4+0x4),((0+0x2c0)-0x2c0),(0x1be-0x1a2))
lD9B.Font=Enum.Font.SourceSans
lD9B.Text=((kPx[7]("etAfWWebARWR",(0x7f),5)))
lD9B.TextColor3=Color3.fromRGB((0x59-0x59),(0x2b-0x2b),(0x170-0x170))
lD9B.TextSize=(14.0+0x1-0x1)
_ZH92z.Parent=xpzw
_ZH92z.BackgroundColor3=Color3.fromRGB((0x1104-0x1012),(0x100-0xc4),((255+0x299)-0x299))
_ZH92z.Position=UDim2.new((0.469327301*1.0),(0xe9-0xe9),(0x0-0x0),(0x2c2-0x2c2))
_ZH92z.Size=UDim2.new((0x193-0x193),(0x21*0x3+0x1),(0xee-0xee),((28+0x1d7)-0x1d7))
_ZH92z.Font=Enum.Font.SourceSans
_ZH92z.Text=((kPx[7]("XReAWbAqYeseWAcVbcsceADeqX",(0xd4),3)))
_ZH92z.TextColor3=Color3.fromRGB((0x90-0x90),(0xac-0xac),(0x221-0x221))
_ZH92z.TextScaled=((0x0==0x0))
_ZH92z.TextSize=(14.0+0x0)
_ZH92z.TextWrapped=(((2-1)==0x1))
WfeQL.Name=((kPx[7]("tqfRcRcW",(0xf2),2)))
WfeQL.Parent=xpzw
WfeQL.BackgroundColor3=Color3.fromRGB(((133+0x1d2)-0x1d2),(0x488-0x3f7),(0x21*0x2+0xbd))
WfeQL.Position=UDim2.new((0.231578946+0x1-0x1),(0x0-0x0),(0x9d-0x9d),((0+0x121)-0x121))
WfeQL.Size=UDim2.new(((0+0x200)-0x200),(0x4ec-0x4bf),((0+0x191)-0x191),((28+0x274)-0x274))
WfeQL.Font=Enum.Font.SourceSans
WfeQL.Text=((kPx[7]("YX",(0xe),2)))
WfeQL.TextColor3=Color3.fromRGB((0x0-0x0),(0x0-0x0),(0x27-0x27))
WfeQL.TextScaled=((0x0==0x0))
WfeQL.TextSize=(14.0+0x1-0x1)
WfeQL.TextWrapped=((not(0x1==0x0)))
tYp.Name=((kPx[7]("WztGcfcAft",(0xdb),1)))
tYp.Parent=xpzw
tYp.BackgroundColor3=Color3.fromRGB((0x12*0x2+0xdb),(0x14*0x2+0x2d),((0+0x2a0)-0x2a0))
tYp.Position=UDim2.new((0.468421042*1.0),(0x81-0x81),(0.491228074+0x1-0x1),(0x17e-0x17e))
tYp.Size=UDim2.new((0x1b-0x1b),(0x344-0x318),(0x0-0x0),(0xe*0x2+0x0))
tYp.Font=Enum.Font.SourceSans
tYp.Text=((kPx[7]("cf",(0x2f),2)))
tYp.TextColor3=Color3.fromRGB((0xb5-0xb5),(0x29c-0x29c),(0x0-0x0))
tYp.TextScaled=(((0x1+0x0)==0x1))
tYp.TextSize=(14.0+0x0)
tYp.TextWrapped=(((0x1+0x0)==0x1))
_uxD7.Name=((kPx[7]("sADfbXtV",(0x5b),3)))
_uxD7.Parent=xpzw
_uxD7.BackgroundColor3=Color3.fromRGB(((123+0x1b7)-0x1b7),(0x7*0x24+0x3),(0x210-0x119))
_uxD7.Position=UDim2.new((0.231578946+0x0),((0+0x18c)-0x18c),(0.491228074*1.0),(0x321-0x321))
_uxD7.Size=UDim2.new((0x13d-0x13d),(0x15*0x2+0x3),(0x2df-0x2df),(0x261-0x244))
_uxD7.Font=Enum.Font.SourceSans
_uxD7.Text=((kPx[7]("st",(0xea),3)))
_uxD7.TextColor3=Color3.fromRGB((0x1f2-0x1f2),((0+0x147)-0x147),(0x1e8-0x1e8))
_uxD7.TextScaled=((0x0==0x0))
_uxD7.TextSize=(14.0+0x1-0x1)
_uxD7.TextWrapped=((1<2))
_GchKX.Name=((kPx[7]("WftVtqttcV",(0xc7),1)))
_GchKX.Parent=xpzw
_GchKX.BackgroundColor3=Color3.fromRGB((0xd*0x11+0x4),((25+0x31a)-0x31a),(0x0-0x0))
_GchKX.Font=Enum.Font.SourceSans
_GchKX.Size=UDim2.new(((0+0x5a)-0x5a),(0x275-0x248),(0x0-0x0),((28+0xb0)-0xb0))
_GchKX.Text=((kPx[7]("tXDfRRcGXeXz",(0x58),1)))
_GchKX.TextSize=(0xe*0x2+0x2)
_GchKX.Position=UDim2.new((0x5b-0x5b),(0x174-0x174),-((1+0x383)-0x383),(0xf3-0xd8))
RcTF.Name=((kPx[7]("fVfYfYcAcWcXcRGb",(0xeb),4)))
RcTF.Parent=xpzw
RcTF.BackgroundColor3=Color3.fromRGB((0x26*0x5+0x2),(0x1f4-0x15e),(0x54*0x2+0x3e))
RcTF.Font=Enum.Font.SourceSans
RcTF.Size=UDim2.new((0x17b-0x17b),(0x322-0x2f5),(0x0-0x0),(0x16*0x1+0x6))
RcTF.Text=((kPx[7]("YAYzWGscsWtq",(0x91),2)))
RcTF.TextSize=(0x1b8-0x190)
RcTF.Position=UDim2.new((0x237-0x237),((44+0x19c)-0x19c),-((1+0x1c4)-0x1c4),(0x41d-0x402))
KfNJ9.Name=((kPx[7]("bYbGbqszstsqbqszGs",(0xa3),5)))
KfNJ9.Parent=xpzw
KfNJ9.BackgroundColor3=Color3.fromRGB((0x240-0x180),(0x8ca-0x834),(0x1d*0x7+0x1b))
KfNJ9.Font=Enum.Font.SourceSans
KfNJ9.Size=UDim2.new((0x6a-0x6a),(0x384-0x357),(0x2d9-0x2d9),(0xc*0x2+0x4))
KfNJ9.Text=((kPx[7]("ft",(0x9b),6)))
KfNJ9.TextSize=((40+0x316)-0x316)
KfNJ9.Position=UDim2.new((0x0-0x0),(0x1c2-0x196),-(0x1a-0x19),(0x675-0x63c))
KfNJ9.Visible=((2<1))
rsj=((1+0x2c3)-0x2c3)
local hyp=game:GetService(((kPx[7]("XWRzRRVDeXcbGf",(0x52),3)))).LocalPlayer
local KSeZ=game.Players.LocalPlayer.Character
local Xj5W=KSeZ and KSeZ:FindFirstChildWhichIsA(((kPx[7]("AbtbcWfXfXYYGqbq",(0xdd),1))))
agM=((2<1))
game:GetService(((kPx[7]("sVXDeWefVcRAReteAstA",(0x61),1)))):SetCore(((kPx[7]("sWqbeADG",(0x5d),1)) .. (kPx[7]("bYqtDXDt",(0x5d),1)) .. (kPx[7]("XRqeefDX",(0x5d),1)) .. (kPx[7]("qeqeezDD",(0x5d),1))),{
Title=((kPx[7]("bbsXfXqDqVGRVqzefezVzWAete",(0x3b),2))),
Text=((kPx[7]("etAWWAVzAVffRtWRWW",(0xf9),4)) .. (kPx[7]("eWWqAXsDGsGbYADDss",(0xf9),4)) .. (kPx[7]("cfecWzWqVctAfXDDRb",(0xf9),4)) .. (kPx[7]("zbWDeXAsWXVWtsftcW",(0xf9),4))),
Icon=((kPx[7]("zzAezfAczVAVzczRVzRz",(0xe3),5)) .. (kPx[7]("ecztzcAbzXeGWAAVWbtq",(0xe3),5)) .. (kPx[7]("zVeAAczceteVeAeeVcVG",(0xe3),5)) .. (kPx[7]("DqDeDeeseqDeAResVXVq",(0xe3),5)) .. (kPx[7]("DWeAAfeDeYeVez",(0xe3),5))),
Duration=(0x17e-0x179)
})
xpzw.Active=((1<2))
xpzw.Draggable=((1<2))
lD9B.MouseButton1Down:connect(function()
if agM==((not(0x1==0x0)))then
agM=((0x0==0x1))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,(((2-1)==0x1)))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,(((0x1+0x0)==0x1)))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,((1<2)))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,(((2-1)==0x1)))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,((1<2)))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,(((2-1)==0x1)))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,((not(0x1==0x0))))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,(((0x1+0x0)==0x1)))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,((1<2)))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,((not(0x1==0x0))))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,(((0x1+0x0)==0x1)))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,((1<2)))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,(((0x1+0x0)==0x1)))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,(((2-1)==0x1)))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,(((2-1)==0x1)))
hyp.Character.Humanoid:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
else
agM=(((2-1)==0x1))
for hoXh=(0x1a5-0x1a4),rsj do
spawn(function()
local _s5uf7=game:GetService(((kPx[7]("feWRWXfXfVtGtYfbcfcY",(0xcf),4)))).Heartbeat
Bimr=((not(0x1==0x0)))
local j0fq=game.Players.LocalPlayer.Character
local VU6r=j0fq and j0fq:FindFirstChildWhichIsA(((kPx[7]("bqqWXbqsqzqfqbqA",(0xb3),5))))
while Bimr and _s5uf7:Wait()and j0fq and VU6r and VU6r.Parent do
if VU6r.MoveDirection.Magnitude>(0x2fd-0x2fd)then
j0fq:TranslateBy(VU6r.MoveDirection)
end
end
end)
end
game.Players.LocalPlayer.Character.Animate.Disabled=((0x0==0x0))
local _nFi=game.Players.LocalPlayer.Character
local _SGXzc=_nFi:FindFirstChildOfClass(((kPx[7]("DeDRDzDsVDeYeGzq",(0x62),2))))or _nFi:FindFirstChildOfClass(((kPx[7]("YWfzYzYbGVsVsD",(0xfb),1)) .. (kPx[7]("cffzcqYXGbsVbY",(0xfb),1)) .. (kPx[7]("cffWYeYAYe",(0xfb),1))))
for _DyFzR,UVw in next,_SGXzc:GetPlayingAnimationTracks()do
UVw:AdjustSpeed((0xf3-0xf3))
end
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,((0x0==0x1)))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,((0x0==0x1)))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,(((0x1-0x1)==0x2)))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,((not(0x0==0x0))))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,((2<1)))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,((2<1)))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,((0x0==0x1)))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,(((0x1-0x1)==0x2)))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,((2<1)))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,((0x0==0x1)))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,(((1+1)==0x1)))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,(((1+1)==0x1)))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,((not(0x0==0x0))))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,((2<1)))
hyp.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,((2<1)))
hyp.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Swimming)
end
if game:GetService(((kPx[7]("GWcXceczfXcAct",(0x3),5)))).LocalPlayer.Character:FindFirstChildOfClass(((kPx[7]("AAVbRGzYzRztAVAs",(0x99),4)))).RigType==Enum.HumanoidRigType.R6 then
local rIr=game.Players.LocalPlayer
local tOZYA=rIr.Character.Torso
local _Kqi=((0x0==0x0))
local wogwr=((0x0==0x0))
local _Nrp={f=(0x0-0x0),b=(0x1e8-0x1e8),l=(0x291-0x291),r=(0x24-0x24)}
local J8F34={f=(0x0-0x0),b=(0x0-0x0),l=(0x0-0x0),r=((0+0xc1)-0xc1)}
local KTOV=((50+0xcf)-0xcf)
local Owu5g=(0x1cb-0x1cb)
local _Otd8F=Instance.new(((kPx[7]("VDVsRseRzqzVAWRV",(0x7),6))),tOZYA)
_Otd8F.P=(90000.0+0x0)
_Otd8F.maxTorque=Vector3.new((9000000000.0+0x1-0x1),(9000000000.0+0x1-0x1),(9000000000.0+0x1-0x1))
_Otd8F.cframe=tOZYA.CFrame
local QUR8=Instance.new(((kPx[7]("tqzDzWWsAqcqfVfqYtGqsqbz",(0xb6),1))),tOZYA)
QUR8.velocity=Vector3.new((0x0-0x0),(0.1+0x1-0x1),((0+0x5d)-0x5d))
QUR8.maxForce=Vector3.new((9000000000.0+0x1-0x1),(9000000000.0+0x1-0x1),(9000000000.0*1.0))
if agM==((1<2))then
rIr.Character.Humanoid.PlatformStand=(((0x1+0x0)==0x1))
end
while agM==((0x0==0x0))or game:GetService(((kPx[7]("fzfsffGAcWGGct",(0xb0),6)))).LocalPlayer.Character.Humanoid.Health==(0x2f9-0x2f9)do
game:GetService(((kPx[7]("qActeceGzsDXtVbRtzRz",(0xee),3)))).RenderStepped:Wait()
if _Nrp.l+_Nrp.r~=(0x0-0x0)or _Nrp.f+_Nrp.b~=(0x48-0x48)then
Owu5g=(kPx[9])({5,1,12,1,4,5,1,5,2,17,4},{(0.5+0x1-0x1)},Owu5g,KTOV)
if Owu5g>KTOV then
Owu5g=KTOV
end
elseif not(_Nrp.l+_Nrp.r~=(0x0-0x0)or _Nrp.f+_Nrp.b~=(0x1f6-0x1f6))and Owu5g~=((0+0x2a7)-0x2a7)then
Owu5g=(kPx[9])({5,1,12,1,15},{((1+0x2b1)-0x2b1)},Owu5g)
if Owu5g<(0x5d-0x5d)then
Owu5g=(0x0-0x0)
end
end
if(_Nrp.l+_Nrp.r)~=(0x135-0x135)or(_Nrp.f+_Nrp.b)~=(0x0-0x0)then
QUR8.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(_Nrp.f+_Nrp.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(_Nrp.l+_Nrp.r,(_Nrp.f+_Nrp.b)*(0.2+0x0),(0xb0-0xb0)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*Owu5g
J8F34={f=_Nrp.f,b=_Nrp.b,l=_Nrp.l,r=_Nrp.r}
elseif(_Nrp.l+_Nrp.r)==(0x63-0x63)and(_Nrp.f+_Nrp.b)==(0x1a8-0x1a8)and Owu5g~=(0xf2-0xf2)then
QUR8.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(J8F34.f+J8F34.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(J8F34.l+J8F34.r,(J8F34.f+J8F34.b)*(0.2+0x1-0x1),(0x2ea-0x2ea)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*Owu5g
else
QUR8.velocity=Vector3.new((0x27e-0x27e),(0x139-0x139),(0x2b3-0x2b3))
end
_Otd8F.cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((_Nrp.f+_Nrp.b)*(0x4d-0x1b)*Owu5g/KTOV),(0x23b-0x23b),(0x9e-0x9e))
end
_Nrp={f=(0x0-0x0),b=((0+0x100)-0x100),l=(0x0-0x0),r=((0+0x365)-0x365)}
J8F34={f=(0x116-0x116),b=((0+0x14)-0x14),l=(0x358-0x358),r=(0x20e-0x20e)}
Owu5g=((0+0x17d)-0x17d)
_Otd8F:Destroy()
QUR8:Destroy()
rIr.Character.Humanoid.PlatformStand=(((1+1)==0x1))
game.Players.LocalPlayer.Character.Animate.Disabled=((2<1))
Bimr=(((0x1-0x1)==0x2))
else
local _OdzG=game.Players.LocalPlayer
local _XlLX=_OdzG.Character.UpperTorso
local lBjo=((1<2))
local _DM3W=((1<2))
local _DEV={f=((0+0x1e4)-0x1e4),b=(0x1e9-0x1e9),l=(0x5b-0x5b),r=(0x0-0x0)}
local _LmL={f=(0x0-0x0),b=(0x31c-0x31c),l=(0x2b0-0x2b0),r=(0x8-0x8)}
local QxNQ1=(0x7*0x7+0x1)
local YH1vd=(0x2a8-0x2a8)
local asCId=Instance.new(((kPx[7]("RXzYAYRVWbWetAAe",(0xe8),6))),_XlLX)
asCId.P=(90000.0*1.0)
asCId.maxTorque=Vector3.new((9000000000.0+0x0),(9000000000.0+0x0),(9000000000.0*1.0))
asCId.cframe=_XlLX.CFrame
local DYJ5=Instance.new(((kPx[7]("bsXzXsqsszqGqDqWqAqGXzDz",(0x2f),5))),_XlLX)
DYJ5.velocity=Vector3.new((0x50-0x50),(0.1+0x0),(0x0-0x0))
DYJ5.maxForce=Vector3.new((9000000000.0*1.0),(9000000000.0+0x0),(9000000000.0+0x0))
if agM==(((2-1)==0x1))then
_OdzG.Character.Humanoid.PlatformStand=(((0x1+0x0)==0x1))
end
while agM==(((0x1+0x0)==0x1))or game:GetService(((kPx[7]("XRXGqfDADGeDVW",(0x4f),1)))).LocalPlayer.Character.Humanoid.Health==(0x141-0x141)do
wait()
if _DEV.l+_DEV.r~=(0x1eb-0x1eb)or _DEV.f+_DEV.b~=(0x11c-0x11c)then
YH1vd=(kPx[9])({5,1,12,1,4,5,1,5,2,17,4},{(0.5+0x0)},YH1vd,QxNQ1)
if YH1vd>QxNQ1 then
YH1vd=QxNQ1
end
elseif not(_DEV.l+_DEV.r~=(0x0-0x0)or _DEV.f+_DEV.b~=(0x270-0x270))and YH1vd~=((0+0x133)-0x133)then
YH1vd=(kPx[9])({5,1,12,1,15},{((1+0x167)-0x167)},YH1vd)
if YH1vd<(0x162-0x162)then
YH1vd=(0x0-0x0)
end
end
if(_DEV.l+_DEV.r)~=(0xe8-0xe8)or(_DEV.f+_DEV.b)~=(0x59-0x59)then
DYJ5.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(_DEV.f+_DEV.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(_DEV.l+_DEV.r,(_DEV.f+_DEV.b)*(0.2+0x1-0x1),(0x0-0x0)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*YH1vd
_LmL={f=_DEV.f,b=_DEV.b,l=_DEV.l,r=_DEV.r}
elseif(_DEV.l+_DEV.r)==(0x111-0x111)and(_DEV.f+_DEV.b)==(0x298-0x298)and YH1vd~=(0x0-0x0)then
DYJ5.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(_LmL.f+_LmL.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(_LmL.l+_LmL.r,(_LmL.f+_LmL.b)*(0.2+0x0),(0x0-0x0)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*YH1vd
else
DYJ5.velocity=Vector3.new((0x41-0x41),(0xfd-0xfd),((0+0x11c)-0x11c))
end
asCId.cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((_DEV.f+_DEV.b)*(0x4*0xc+0x2)*YH1vd/QxNQ1),(0x11b-0x11b),(0x0-0x0))
end
_DEV={f=(0x0-0x0),b=(0x2c-0x2c),l=((0+0x248)-0x248),r=(0x1fc-0x1fc)}
_LmL={f=((0+0x2fc)-0x2fc),b=(0x0-0x0),l=(0x318-0x318),r=(0x14b-0x14b)}
YH1vd=((0+0x177)-0x177)
asCId:Destroy()
DYJ5:Destroy()
_OdzG.Character.Humanoid.PlatformStand=(((0x1-0x1)==0x2))
game.Players.LocalPlayer.Character.Animate.Disabled=((2<1))
Bimr=(((1+1)==0x1))
end
end)
local cQo
OtMe2.MouseButton1Down:connect(function()
cQo=OtMe2.MouseEnter:connect(function()
while cQo do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new((0x62-0x62),(0x12-0x11),(0x96-0x96))
end
end)
end)
OtMe2.MouseLeave:connect(function()
if cQo then
cQo:Disconnect()
cQo=nil
end
end)
local _JatcZ
_m0yzI.MouseButton1Down:connect(function()
_JatcZ=_m0yzI.MouseEnter:connect(function()
while _JatcZ do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new((0x0-0x0),-(0x27a-0x279),(0x67-0x67))
end
end)
end)
_m0yzI.MouseLeave:connect(function()
if _JatcZ then
_JatcZ:Disconnect()
_JatcZ=nil
end
end)
game:GetService(((kPx[7]("esARARAstbtcfb",(0xa6),1)))).LocalPlayer.CharacterAdded:Connect(function(NHvt)
wait((0.7+0x0))
game.Players.LocalPlayer.Character.Humanoid.PlatformStand=((0x0==0x1))
game.Players.LocalPlayer.Character.Animate.Disabled=(((1+1)==0x1))
end)
WfeQL.MouseButton1Down:connect(function()
rsj=(kPx[9])({5,1,12,1,4},{(0x4-0x3)},rsj)
tYp.Text=rsj
if agM==((0x0==0x0))then
Bimr=(((1+1)==0x1))
for iYeG=(0x2af-0x2ae),rsj do
spawn(function()
local ZD8CO=game:GetService(((kPx[7]("fqYGGsqWsbqcXfqfetDV",(0x16),1)))).Heartbeat
Bimr=(((2-1)==0x1))
local usaC=game.Players.LocalPlayer.Character
local _lOAY=usaC and usaC:FindFirstChildWhichIsA(((kPx[7]("GfGGGYYRstsVseXA",(0xbb),2))))
while Bimr and ZD8CO:Wait()and usaC and _lOAY and _lOAY.Parent do
if _lOAY.MoveDirection.Magnitude>(0xcb-0xcb)then
usaC:TranslateBy(_lOAY.MoveDirection)
end
end
end)
end
end
end)
_uxD7.MouseButton1Down:connect(function()
if rsj==((1+0x3a)-0x3a)then
tYp.Text=((kPx[7]("VeVAVbRWRVRb",(0x1d),6)) .. (kPx[7]("eVVVbXVbRRXG",(0x1d),6)) .. (kPx[7]("DqeqRRqfzzzb",(0x1d),6)) .. (kPx[7]("XcXezf",(0x1d),6)))
wait((0x31d-0x31c))
tYp.Text=rsj
else
rsj=(kPx[9])({5,1,12,1,15},{(0x2ea-0x2e9)},rsj)
tYp.Text=rsj
if agM==((0x0==0x0))then
Bimr=(((1+1)==0x1))
for NQL4v=(0x311-0x310),rsj do
spawn(function()
local WOOJ=game:GetService(((kPx[7]("qGXeDDeWeYetDqRVzVVf",(0x21),6)))).Heartbeat
Bimr=(((0x1+0x0)==0x1))
local z1i=game.Players.LocalPlayer.Character
local VYuAx=z1i and z1i:FindFirstChildWhichIsA(((kPx[7]("VeGsXYDWGAADDqGf",(0xd3),3))))
while Bimr and WOOJ:Wait()and z1i and VYuAx and VYuAx.Parent do
if VYuAx.MoveDirection.Magnitude>((0+0x3)-0x3)then
z1i:TranslateBy(VYuAx.MoveDirection)
end
end
end)
end
end
end
end)
_GchKX.MouseButton1Click:Connect(function()
_pdX:Destroy()
end)
RcTF.MouseButton1Click:Connect(function()
OtMe2.Visible=(((0x1-0x1)==0x2))
_m0yzI.Visible=((not(0x0==0x0)))
lD9B.Visible=((not(0x0==0x0)))
WfeQL.Visible=((0x0==0x1))
tYp.Visible=(((0x1-0x1)==0x2))
_uxD7.Visible=(((0x1-0x1)==0x2))
RcTF.Visible=((2<1))
KfNJ9.Visible=((1<2))
_pdX.Frame.BackgroundTransparency=(0x283-0x282)
_GchKX.Position=UDim2.new((0x184-0x184),(0x28c-0x28c),-((1+0x128)-0x128),(0x27*0x1+0x12))
end)
KfNJ9.MouseButton1Click:Connect(function()
OtMe2.Visible=(((0x1+0x0)==0x1))
_m0yzI.Visible=(((2-1)==0x1))
lD9B.Visible=((not(0x1==0x0)))
WfeQL.Visible=((not(0x1==0x0)))
tYp.Visible=((not(0x1==0x0)))
_uxD7.Visible=(((0x1+0x0)==0x1))
RcTF.Visible=(((2-1)==0x1))
KfNJ9.Visible=((0x0==0x1))
_pdX.Frame.BackgroundTransparency=(0x2a7-0x2a7)
_GchKX.Position=UDim2.new((0x19-0x19),(0xb1-0xb1),-(0x21-0x20),(0xb*0x2+0x5))
end)
end
})
_nJWbS=(((1+1)==0x1))
if(((2811*3729+2)%50)>=0x32)then end

wz0w=(0xa*0x1+0x6)
DfaA=nil
Sqccv=nil
if kPx[6](kPx[10][1])~=781179222 then error(0xe269) end

_ci7:Toggle({
Title=((kPx[7]("csADfXYAWt",(0xac),2)) .. (kPx[7]("zttsctAqGz",(0xac),2)) .. (kPx[7]("fVtfAGGWss",(0xac),2)) .. (kPx[7]("fAYeWW",(0xac),2))),
Desc="",
Value=(((1+1)==0x1)),
Callback=function(_Un0)
_nJWbS=_Un0
if _Un0 then
local cTpY8=game.Players.LocalPlayer.Character
local w9JQ=cTpY8 and cTpY8:FindFirstChild(((kPx[7]("bVqVXcXDqDqzqeqe",(0x31),5))))
if w9JQ then
if Sqccv==nil then
Sqccv=w9JQ.WalkSpeed
end
w9JQ.WalkSpeed=wz0w
end
DfaA=game:GetService(((kPx[7]("fGYqbDqVseqAXsezeRDW",(0x1a),1)))).Heartbeat:Connect(function()
local L1yX=game.Players.LocalPlayer.Character
local _ySLJh=L1yX and L1yX:FindFirstChild(((kPx[7]("XGbGsesfsfssscXc",(0xa5),5))))
if _ySLJh and _ySLJh.WalkSpeed~=wz0w then
_ySLJh.WalkSpeed=wz0w
end
end)
print(((kPx[7]("zbcVfRAGsfGqWqcfGqtY",(0x30),4)) .. (kPx[7]("GDfDAcfscWWfsVGftAsb",(0x30),4)) .. (kPx[7]("fszGfVYtWeYVGzteYsbG",(0x30),4)) .. (kPx[7]("zYYccXAqfqGtef",(0x30),4))),wz0w)
else
if DfaA then
DfaA:Disconnect()
DfaA=nil
end
local SAa=game.Players.LocalPlayer.Character
local GIvZ3=SAa and SAa:FindFirstChild(((kPx[7]("tWzqAAAzAszDzAzb",(0x5f),5))))
if GIvZ3 then
if Sqccv then
GIvZ3.WalkSpeed=Sqccv
Sqccv=nil
end
end
print(((kPx[7]("VVVqRqDVXeVXVVXDcfeesRqfGsqVXfAqRAYYVXbz",(0x55),3)) .. (kPx[7]("WfzXDzfAesRtfAtfDWstGcDcAADcsfWRsYGYtD",(0x55),3))))
end
end
})
if(((1048*2847+6)%80)==0x37)then end

_ci7:Slider({
Title=((kPx[7]("XbbqDbsfDttRzeDebcbqRcAX",(0xde),3))),
Desc="",
Step=(0x234-0x233),
Value={
Default=(0xb*0x1+0x5),
Min=(0x9*0x1+0x7),
Max=(0x236-0x42)
},
Callback=function(Ni2)
wz0w=Ni2
if _nJWbS then
local WNE62=game.Players.LocalPlayer.Character
local ZUQQ=WNE62 and WNE62:FindFirstChild(((kPx[7]("tzzsAYAVAqzVzRzR",(0x60),5))))
if ZUQQ then
ZUQQ.WalkSpeed=Ni2
end
end
end
})
_ci7:Toggle({
Title=((kPx[7]("WsWWXbDesYbW",(0x57),3))),
Desc="",
Value=((0x0==0x1)),
Callback=function(_aiYD)
local WlF4=game:GetService(((kPx[7]("zqtbWAfqfXGXGR",(0xd4),1)))).LocalPlayer
local _xL49l=game:GetService(((kPx[7]("ffGVYGfVGYYcYqGsGebG",(0x91),5))))
local n88=WlF4.Character
if _aiYD then
if _G.NoclipConnection then _G.NoclipConnection:Disconnect()end
if _G.CharacterAddedConnection then _G.CharacterAddedConnection:Disconnect()end
if n88 then
for q7nf,Qe8rS in ipairs(n88:GetDescendants())do
if Qe8rS:IsA(((kPx[7]("eDVqRXVseWVVRVzc",(0x55),5))))then
Qe8rS.CanCollide=((not(0x0==0x0)))
end
end
end
_G.NoclipConnection=_xL49l.Stepped:Connect(function()
local kFp=WlF4.Character
if kFp then
for _aZXa8,_VLvdv in ipairs(kFp:GetDescendants())do
if _VLvdv:IsA(((kPx[7]("tsfRtYtRceGfcXfc",(0xb0),6))))then
_VLvdv.CanCollide=((2<1))
end
end
end
end)
_G.CharacterAddedConnection=WlF4.CharacterAdded:Connect(function(_BdC)
task.wait((0.5+0x1-0x1))
if _aiYD then
for ubmGG,oc5iR in ipairs(_BdC:GetDescendants())do
if oc5iR:IsA(((kPx[7]("RzeVDRDfRGDWeWeA",(0xc3),5))))then
oc5iR.CanCollide=(((0x1-0x1)==0x2))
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
if n88 then
for DPm,liSVi in ipairs(n88:GetDescendants())do
if liSVi:IsA(((kPx[7]("YWcsfXGVYsYDGzGt",(0xf4),4))))then
liSVi.CanCollide=((not(0x1==0x0)))
end
end
end
end
end
})
if kPx[6](kPx[10][2])~=2395263414 then error(0x901c) end

_ci7:Toggle({
Title=((kPx[7]("cccstVbesXfWbWqWcq",(0x74),2))),
Desc="",
Value=((0x0==0x1)),
Callback=function(rcJ)
if rcJ then
if _G.JumpConnection then
_G.JumpConnection:Disconnect()
_G.JumpConnection=nil
end
_G.JumpConnection=game:GetService(((kPx[7]("GffXGVcG",(0xf9),4)) .. (kPx[7]("Yzczctct",(0xf9),4)) .. (kPx[7]("fcGXGVcG",(0xf9),4)) .. (kPx[7]("ftccGzGt",(0xf9),4)))).JumpRequest:Connect(function()
local m0v=game:GetService(((kPx[7]("YXfqYzYebqbsbV",(0x3),1)))).LocalPlayer
local _UyO6V=m0v.Character
if _UyO6V then
local YVac=_UyO6V:FindFirstChildOfClass(((kPx[7]("DYecVfRDVszeAVVq",(0x11),6))))
if YVac then
YVac:ChangeState(Enum.HumanoidStateType.Jumping)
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
ubYJe=game:GetService(((kPx[7]("zqtttcWstttbtX",(0x6f),5))))
Rzdax=ubYJe.LocalPlayer
if kPx[6](kPx[10][3])~=1191412570 then error(0xa6fb) end

_th3=game:GetService(((kPx[7]("qesRsXqXqVbGbYqbXfXY",(0x2f),4))))
Kc6y=(0x1d*0x2+0xc)
DPNIi=(((0x1-0x1)==0x2))
_eBaZr=Kc6y
if kPx[6](kPx[10][4])~=1624772393 then error(0xed1b) end

of0=nil
if kPx[6](kPx[10][5])~=1208147624 then error(0x8173) end

_vGclr=function(LsO)
local CMC3=workspace.CurrentCamera
if CMC3 then
CMC3.FieldOfView=LsO
end
end
if(((1106*1517+3)%27)==0x3)then end

_qzJ=function()
if DPNIi then
_vGclr(_eBaZr)
else
if(((44*1339+6)%21)>=0x15)then end
_vGclr(Kc6y)
end
end
if(((2889*3721+1)%23)==0x1)then end

_ci7:Toggle({
Title=((kPx[7]("fbcYGY",(0x7),2))),
Desc="",
Value=((0x0==0x1)),
Callback=function(DxmGE)
DPNIi=DxmGE
if DxmGE then
_vGclr(_eBaZr)
if not of0 then
of0=Rzdax.CharacterAdded:Connect(_qzJ)
end
else
_vGclr(Kc6y)
if of0 then
of0:Disconnect()
of0=nil
end
end
end
})
_ci7:Slider({
Title=((kPx[7]("fWfVfDYYXYzezRDGzzWG",(0xc8),4))),
Desc="",
Step=(0x1c-0x1b),
Value={
Default=Kc6y,
Min=(0x17*0x2+0x18),
Max=(0x2dc-0x264)
},
Callback=function(_I3wcd)
_eBaZr=_I3wcd
if DPNIi then
_vGclr(_I3wcd)
end
end
})
if kPx[6](kPx[10][6])~=539404022 then error(0x342b) end

_ci7:Toggle({
Title=((kPx[7]("RettfzRbfRGc",(0x12),4))),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(Q1cN)
if Q1cN then
game.Lighting.Ambient=Color3.new((0xd0-0xcf),(0x171-0x170),(0x107-0x106))
else
game.Lighting.Ambient=Color3.new((0.3+0x1-0x1),(0.3+0x1-0x1),(0.3+0x1-0x1))
end
end
})
if kPx[6](kPx[10][1])~=781179222 then error(0x949e) end

_ci7:Button({
Title=((kPx[7]("GDYfqXGDYRDY",(0xd5),6))),
Desc="",
Callback=function()
local _RTAR=game:GetService(((kPx[7]("XVesqtYDfYbAfs",(0x76),3))))
local G88Qo=game:GetService(((kPx[7]("DbeWeteeesRDzcRARAAX",(0x47),2))))
local YbqX=_RTAR.LocalPlayer
local function AYL()
local FGs3=YbqX.Character
if not FGs3 or not FGs3.Parent then
FGs3=YbqX.CharacterAdded:Wait()
end
return FGs3
end
local cu43=AYL()
local v2IJG=cu43:WaitForChild(((kPx[7]("seccGWYtGXYRYqsf",(0x5),4))))
local lty6=cu43:WaitForChild(((kPx[7]("cXWzfbWVcGWV",(0x19),3)) .. (kPx[7]("VqtzWbcefYtD",(0x19),3)) .. (kPx[7]("bscRbYqR",(0x19),3))))
local _ojr=YbqX:WaitForChild(((kPx[7]("btbfGcDsVXADDRGAYz",(0x4e),3))))
for _U47QW,RTL1B in pairs(_ojr:GetChildren())do
if RTL1B.Name==((kPx[7]("GVYfYccb",(0xa3),6)) .. (kPx[7]("GAGzYzst",(0xa3),6)) .. (kPx[7]("cbYecfYc",(0xa3),6)) .. (kPx[7]("fVctcVYc",(0xa3),6)))then
RTL1B:Destroy()
end
end
local _Mlp11=Instance.new(((kPx[7]("ttfsWtctctGDYWYDGc",(0xa1),6))))
_Mlp11.Name=((kPx[7]("RYDeeGDD",(0xc5),5)) .. (kPx[7]("DeDWDqDA",(0xc5),5)) .. (kPx[7]("etVVDRDb",(0xc5),5)) .. (kPx[7]("etVfRcVD",(0xc5),5)))
_Mlp11.Parent=_ojr
local f0YSa=Instance.new(((kPx[7]("DseWVzVbRtDbzfAAzYzR",(0x8),6))))
f0YSa.Size=UDim2.new((0xd1-0xd1),(0xd*0x2+0x4a),(0x17b-0x17b),(0x6*0x2+0x26))
f0YSa.Position=UDim2.new((0.5+0x0),-((50+0x22b)-0x22b),(0.1+0x0),((0+0x174)-0x174))
f0YSa.Text=((kPx[7]("AAeeVGzVRzDqttDeDftbVfVzXAqAXe",(0xa6),5)))
f0YSa.BackgroundColor3=Color3.fromRGB((0x46c-0x36d),(0x353-0x353),((0+0x37e)-0x37e))
f0YSa.Parent=_Mlp11
local yLkQ=((2<1))
local dY9qq=nil
local lEZz={}
local function ZwF()
lEZz={}
for SpXO3,pSz in ipairs(cu43:GetDescendants())do
if pSz:IsA(((kPx[7]("qRscYssXqcbbbebz",(0x21),4))))then
table.insert(lEZz,{pSz,pSz.Transparency})
pSz.Transparency=(0.5*1.0)
end
end
end
local function _rOci()
for evl,maC8 in ipairs(lEZz)do
local ODDW=maC8[(0x168-0x167)]
local Gprz=maC8[(0x42-0x40)]
if ODDW and ODDW.Parent then
ODDW.Transparency=Gprz
end
end
lEZz={}
end
local function V9cpc()
if dY9qq then return end
ZwF()
dY9qq=G88Qo.Heartbeat:Connect(function()
if not lty6 or not lty6.Parent then
return
end
local hiyQ2=lty6.CFrame
local _JCF=hiyQ2*CFrame.new((0x363-0x363),-(0x30fd4-0x294),((0+0x2fb)-0x2fb))
lty6.CFrame=_JCF
v2IJG.CameraOffset=_JCF:ToObjectSpace(CFrame.new(hiyQ2.Position)).Position
G88Qo.RenderStepped:Wait()
lty6.CFrame=hiyQ2
v2IJG.CameraOffset=Vector3.new((0x8f-0x8f),((0+0x1c8)-0x1c8),(0x0-0x0))
end)
end
local function ry3()
if dY9qq then
dY9qq:Disconnect()
dY9qq=nil
end
_rOci()
if lty6 and lty6.Parent then
lty6.CFrame=lty6.CFrame
end
if v2IJG then
v2IJG.CameraOffset=Vector3.new((0x0-0x0),((0+0xb9)-0xb9),(0x1fe-0x1fe))
end
end
local function _nN6Fv()
yLkQ=(kPx[9])({5,1,2},{},yLkQ)
if yLkQ then
V9cpc()
f0YSa.Text=((kPx[7]("GDYbcfXtfWGceqtDzbRftcebbDXDXf",(0xad),1)))
f0YSa.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0xaf5-0x9f6),(0x0-0x0))
else
ry3()
f0YSa.Text=((kPx[7]("WYccbGtGbzYGfAbcqfcAsfbseRVAeX",(0x4c),4)))
f0YSa.BackgroundColor3=Color3.fromRGB((0x26e-0x16f),(0x377-0x377),(0x103-0x103))
end
end
f0YSa.MouseButton1Click:Connect(_nN6Fv)
YbqX.CharacterAdded:Connect(function(_W37)
cu43=_W37
v2IJG=cu43:WaitForChild(((kPx[7]("eqVWRbVsVzVfVbVA",(0x53),5))))
lty6=cu43:WaitForChild(((kPx[7]("VeVcVARGzYVt",(0x18),6)) .. (kPx[7]("VWVGRReXRGzf",(0x18),6)) .. (kPx[7]("RfRXRtVX",(0x18),6))))
if yLkQ then
ry3()
V9cpc()
end
end)
end
})
_ci7:Button({
Title=((kPx[7]("AbAfzeXVAbVb",(0x4c),3))),
Callback=function()
local cvB=Instance.new(((kPx[7]("sfqbXReeDVRzDGRAAG",(0x57),1))))
local IQ9u=Instance.new(((kPx[7]("GbfWcscAGV",(0xef),4))))
local aW1=Instance.new(((kPx[7]("AzARWWAsfX",(0x23),2))))
local xIRGz=Instance.new(((kPx[7]("eDVzzWzXtGzDzWAYzRzt",(0xdc),5))))
local lin=Instance.new(((kPx[7]("XzXfqVqRbWXqXW",(0x2e),5))))
local _Yuji=Instance.new(((kPx[7]("ffYsGqGtcVYfYqYRGYGX",(0x10),5))))
local UO7Lw=Instance.new(((kPx[7]("WVAWzfAcWWzWzWzztV",(0x63),5))))
local vpn=Instance.new(((kPx[7]("cccYGeGccbsqbYbesc",(0x82),6))))
local s6h=Instance.new(((kPx[7]("YRsesYbRqXsqbeqYDR",(0xa1),2))))
local _Hl345=Instance.new(((kPx[7]("AWAsAqWAWYGAtGtbctGX",(0xf5),2))))
local tULT=Instance.new(((kPx[7]("RsRDVVVYAfzfzszqzs",(0x8c),4))))
local _AKHQ=Instance.new(((kPx[7]("XDszqWqXbGqDqWXYqRqt",(0xac),5))))
local _TsU=Instance.new(((kPx[7]("csGDYGsYXqsssVstbXsR",(0x9a),5))))
local _gFq=Instance.new(((kPx[7]("DfRcVcVfVt",(0xd7),5))))
local _XtMv=Instance.new(((kPx[7]("sRefXDsteqRWcsVRRYtR",(0xc9),3))))
local _QDL=Instance.new(((kPx[7]("VWRDRqztAeVtWVWXWAAb",(0xee),6))))
cvB.Name=((kPx[7]("eeVWzzAbDRtetscAsXczqt",(0x9b),1)))
cvB.Parent=game.CoreGui
cvB.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
IQ9u.Name=((kPx[7]("DAzDeqAf",(0xe3),3)))
IQ9u.Parent=cvB
IQ9u.Active=((0x0==0x0))
IQ9u.BackgroundColor3=Color3.fromRGB((0x318-0x318),(0x11d-0x87),(0x1b9b-0x1adc))
IQ9u.BorderSizePixel=(0x0-0x0)
IQ9u.Draggable=(((0x1+0x0)==0x1))
IQ9u.Position=UDim2.new((0.482438415+0x0),(0x183-0x183),(0.454874992*1.0),(0x2c5-0x2c5))
IQ9u.Size=UDim2.new((0x0-0x0),((237+0x144)-0x144),(0x4c-0x4c),(0x17*0x1+0x4))
aW1.Name=((kPx[7]("ReVscYDtbtbeeXDf",(0x93),3)))
aW1.Parent=IQ9u
aW1.BackgroundColor3=Color3.fromRGB((0x178-0x128),(0x25*0x2+0x6),((80+0x17c)-0x17c))
aW1.BorderSizePixel=(0x24a-0x24a)
aW1.Draggable=(((2-1)==0x1))
aW1.Position=UDim2.new(-(0.00200000009+0x0),(0x11b-0x11b),(0.989000022+0x0),((0+0x106)-0x106))
aW1.Size=UDim2.new((0x0-0x0),((237+0x37f)-0x37f),(0x1d0-0x1d0),((139+0x18)-0x18))
xIRGz.Name=((kPx[7]("zztctzWztVtRWftsWbtVWtcccc",(0x6e),5)))
xIRGz.Parent=aW1
xIRGz.BackgroundColor3=Color3.fromRGB((0x9c-0x9c),(0x27*0x3+0x21),(0x26*0x2+0x73))
xIRGz.BorderSizePixel=(0x7c-0x7c)
xIRGz.Position=UDim2.new(-(0.000210968778+0x0),(0x1d-0x1d),-(0.00395679474*1.0),(0x0-0x0))
xIRGz.Size=UDim2.new(((0+0x30b)-0x30b),(0x3a6-0x2b9),(0x2a8-0x2a8),(0x3b1-0x396))
xIRGz.Font=Enum.Font.SourceSans
xIRGz.Text=((kPx[7]("eqRWWVzszzWs",(0x96),1)))
xIRGz.TextColor3=Color3.fromRGB(((255+0x31b)-0x31b),(0x16c-0x6d),(0x13d-0x3e))
xIRGz.TextScaled=((1<2))
xIRGz.TextSize=(14.0+0x0)
xIRGz.TextWrapped=((not(0x1==0x0)))
lin.Name=((kPx[7]("eVWqtqRetbes",(0xf7),1)))
lin.Parent=aW1
lin.BackgroundColor3=Color3.fromRGB(((63+0x19a)-0x19a),(0x1d1-0x192),((63+0x341)-0x341))
lin.BorderColor3=Color3.fromRGB((0x0-0x0),(0x99-0x99),(0x294-0x1d5))
lin.BorderSizePixel=(0xf2-0xf2)
lin.Position=UDim2.new((0.445025861*1.0),(0x278-0x278),(0.402877688+0x1-0x1),(0x15d-0x15d))
lin.Size=UDim2.new((0x307-0x307),(0x156-0xe7),(0x8-0x8),(0x34c-0x32b))
lin.Font=Enum.Font.SourceSans
lin.PlaceholderColor3=Color3.fromRGB(((255+0x9c)-0x9c),(0x232-0x133),(0x66*0x2+0x33))
lin.Text=((kPx[7]("fscz",(0x38),3)))
lin.TextColor3=Color3.fromRGB((0x6f9-0x5fa),(0x25*0x2+0xb5),((255+0xeb)-0xeb))
lin.TextScaled=((1<2))
lin.TextSize=(14.0+0x0)
lin.TextWrapped=((0x0==0x0))
_Yuji.Name=((kPx[7]("XDVceR",(0x88),3)))
_Yuji.Parent=aW1
_Yuji.BackgroundColor3=Color3.fromRGB((0x0-0x0),((150+0x343)-0x343),(0xb31-0xa72))
_Yuji.BorderSizePixel=((0+0x25f)-0x25f)
_Yuji.Position=UDim2.new((0.0759493634*1.0),(0x19f-0x19f),(0.705797076+0x0),(0x2f4-0x2f4))
_Yuji.Size=UDim2.new(((0+0x288)-0x288),(0x5e*0x2+0xb),(0x10b-0x10b),(0x32c-0x30c))
_Yuji.Font=Enum.Font.SourceSans
_Yuji.Text=((kPx[7]("eYRXVAAAzWtf",(0x94),1)))
_Yuji.TextColor3=Color3.fromRGB((0x2*0x7f+0x1),((255+0x85)-0x85),(0x1de2-0x1ce3))
_Yuji.TextScaled=((0x0==0x0))
_Yuji.TextSize=(14.0*1.0)
_Yuji.TextWrapped=((0x0==0x0))
_Yuji.MouseButton1Click:Connect(function()
local _QcCwU=game.Players.LocalPlayer.Character.HumanoidRootPart
_Yuji.Visible=((0x0==0x1))
s6h.Text=((kPx[7]("WDfW",(0x23),2)))
s6h.TextColor3=Color3.fromRGB(((0+0x250)-0x250),(0x18a-0x8b),(0x0-0x0))
_Hl345.Visible=((0x0==0x0))
_gFq.Visible=(((2-1)==0x1))
local dCi=Instance.new(((kPx[7]("tzctVYcsWezVVtRYbstqbRRW",(0xed),3))),_QcCwU)
local _Lgg9n=Instance.new(((kPx[7]("fVbVbqsqXRsfbssz",(0x9e),5))),_QcCwU)
dCi.MaxForce=Vector3.new(math.huge,math.huge,math.huge)
game:GetService(((kPx[7]("sRRDqefXtqcsDqzGzGGY",(0x71),3)))).RenderStepped:connect(function()
_Lgg9n.MaxTorque=Vector3.new(math.huge,math.huge,math.huge)
_Lgg9n.D=(0x47c*0x2+0xa90)
_Lgg9n.P=(0x231860-0x2191c0)
_Lgg9n.CFrame=game.Workspace.CurrentCamera.CFrame
end)
end)
UO7Lw.Name=((kPx[7]("zfRDzDzAzGAD",(0x97),4)))
UO7Lw.Parent=aW1
UO7Lw.BackgroundColor3=Color3.fromRGB(((80+0x167)-0x167),(0xf*0x2+0x32),(0x15*0x3+0x11))
UO7Lw.BorderSizePixel=(0x352-0x352)
UO7Lw.Position=UDim2.new((0.0759493634+0x0),(0x0-0x0),(0.402877688+0x1-0x1),(0x377-0x377))
UO7Lw.Size=UDim2.new((0x0-0x0),(0x18*0x2+0x27),(0x36a-0x36a),(0x420-0x400))
UO7Lw.ZIndex=(0x46-0x46)
UO7Lw.Font=Enum.Font.SourceSans
UO7Lw.Text=((kPx[7]("RXVXRtVDAsee",(0x86),1)))
UO7Lw.TextColor3=Color3.fromRGB((0x60*0x2+0x3f),(0x1e*0x8+0xf),(0x50*0x2+0x5f))
UO7Lw.TextScaled=((0x0==0x0))
UO7Lw.TextSize=(14.0*1.0)
UO7Lw.TextWrapped=(((0x1+0x0)==0x1))
vpn.Name=((kPx[7]("cqYzbVbV",(0x25),1)))
vpn.Parent=aW1
vpn.BackgroundColor3=Color3.fromRGB((0x6e0-0x690),((80+0x273)-0x273),((80+0xf1)-0xf1))
vpn.BorderSizePixel=((0+0x2a)-0x2a)
vpn.Position=UDim2.new((0.299983799*1.0),(0x0-0x0),(0.239817441+0x0),((0+0x276)-0x276))
vpn.Size=UDim2.new(((0+0x239)-0x239),(0x1d*0x2+0x1b),(0x9-0x9),(0x177-0x168))
vpn.Font=Enum.Font.SourceSans
vpn.Text=((kPx[7]("zVVWRqRDRzRYtc",(0x91),4)))
vpn.TextColor3=Color3.fromRGB((0x6f9-0x5fa),(0x4*0x3f+0x3),(0x3b*0x2+0x89))
vpn.TextScaled=(((0x1+0x0)==0x1))
vpn.TextSize=(14.0+0x0)
vpn.TextWrapped=(((2-1)==0x1))
s6h.Name=((kPx[7]("RfesRzVWWb",(0x87),4)))
s6h.Parent=aW1
s6h.BackgroundColor3=Color3.fromRGB((0x7*0xb+0x3),((80+0x114)-0x114),(0x27*0x2+0x2))
s6h.BorderSizePixel=(0x136-0x136)
s6h.Position=UDim2.new((0.546535194+0x1-0x1),(0x0-0x0),(0.239817441*1.0),(0x2c-0x2c))
s6h.Size=UDim2.new((0x24c-0x24c),(0x195-0x17a),((0+0xfc)-0xfc),(0x354-0x345))
s6h.Font=Enum.Font.SourceSans
s6h.Text=((kPx[7]("zccXfG",(0xec),1)))
s6h.TextColor3=Color3.fromRGB((0xa*0x19+0x5),(0x1fc-0x1fc),(0x36d-0x36d))
s6h.TextScaled=((0x0==0x0))
s6h.TextSize=(14.0+0x1-0x1)
s6h.TextWrapped=((not(0x1==0x0)))
_Hl345.Name=((kPx[7]("cRGbGWbesR",(0x9b),5)))
_Hl345.Parent=aW1
_Hl345.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0x2d2-0x23c),(0x28*0x4+0x1f))
_Hl345.BorderSizePixel=(0x5f-0x5f)
_Hl345.Position=UDim2.new((0.0759493634+0x0),(0x1e6-0x1e6),(0.705797076+0x1-0x1),(0x50-0x50))
_Hl345.Size=UDim2.new((0x160-0x160),(0xf8c-0xec5),(0x105-0x105),((32+0x30a)-0x30a))
_Hl345.Visible=(((0x1-0x1)==0x2))
_Hl345.Font=Enum.Font.SourceSans
_Hl345.Text=((kPx[7]("qsXVXbqDeWDYRX",(0x4a),1)))
_Hl345.TextColor3=Color3.fromRGB((0xef1-0xdf2),(0x16*0x2+0xd3),(0x12*0xe+0x3))
_Hl345.TextScaled=(((2-1)==0x1))
_Hl345.TextSize=(14.0+0x0)
_Hl345.TextWrapped=(((2-1)==0x1))
_Hl345.MouseButton1Click:Connect(function()
local _ms0=game.Players.LocalPlayer.Character.HumanoidRootPart
_Yuji.Visible=((not(0x1==0x0)))
s6h.Text=((kPx[7]("WYtzWW",(0xe0),6)))
s6h.TextColor3=Color3.fromRGB((0x7c*0x2+0x7),(0x370-0x370),(0xc2-0xc2))
wait()
_Hl345.Visible=((2<1))
_gFq.Visible=(((0x1-0x1)==0x2))
_ms0:FindFirstChildOfClass(((kPx[7]("YYfRYYGYcRbbstXeXVqbDReR",(0xf9),1)))):Destroy()
_ms0:FindFirstChildOfClass(((kPx[7]("qebRzWbGesVqYRDW",(0xdd),3)))):Destroy()
end)
tULT.Name=((kPx[7]("WDAsAXAf",(0xf5),6)))
tULT.Parent=IQ9u
tULT.BackgroundColor3=Color3.fromRGB((0x0-0x0),(0x2ee-0x258),((191+0x283)-0x283))
tULT.BorderSizePixel=(0x2f-0x2f)
tULT.Size=UDim2.new(((0+0x1da)-0x1da),(0x98-0x5f),(0x1c4-0x1c4),(0x438-0x41d))
tULT.Font=Enum.Font.SourceSans
tULT.Text=((kPx[7]("cefbtDfc",(0xc4),6)))
tULT.TextColor3=Color3.fromRGB(((255+0xc4)-0xc4),(0x41*0x2+0x7d),(0x8*0x2+0xef))
tULT.TextScaled=(((0x1+0x0)==0x1))
tULT.TextSize=(14.0+0x0)
tULT.TextWrapped=((not(0x1==0x0)))
_AKHQ.Name=((kPx[7]("qXXRXbXWeb",(0x46),1)))
_AKHQ.Parent=IQ9u
_AKHQ.BackgroundColor3=Color3.fromRGB((0x38-0x38),(0xd7a-0xce4),((191+0x2c8)-0x2c8))
_AKHQ.BorderSizePixel=(0x0-0x0)
_AKHQ.Position=UDim2.new((0.875+0x0),(0x0-0x0),((0+0x1ba)-0x1ba),(0xb6-0xb6))
_AKHQ.Size=UDim2.new(((0+0xd6)-0xd6),(0x47-0x2c),((0+0x251)-0x251),(0x144-0x129))
_AKHQ.Font=Enum.Font.SourceSans
_AKHQ.Text=((kPx[7]("qG",(0x25),5)))
_AKHQ.TextColor3=Color3.fromRGB((0x28f-0x190),(0x1b*0x9+0xc),((255+0xfa)-0xfa))
_AKHQ.TextScaled=((0x0==0x0))
_AKHQ.TextSize=(14.0+0x0)
_AKHQ.TextWrapped=((1<2))
_AKHQ.MouseButton1Click:Connect(function()
cvB:Destroy()
end)
_TsU.Name=((kPx[7]("eeccGRXGYAXsftbs",(0xf7),3)))
_TsU.Parent=IQ9u
_TsU.BackgroundColor3=Color3.fromRGB((0x2d9-0x2d9),(0x2f*0x2+0x38),(0x38*0x2+0x4f))
_TsU.BorderSizePixel=(0x283-0x283)
_TsU.Position=UDim2.new((0.75+0x0),((0+0x378)-0x378),((0+0x13c)-0x13c),(0x202-0x202))
_TsU.Size=UDim2.new((0x19c-0x19c),(0x26-0xb),(0x1f5-0x1f5),(0x360-0x345))
_TsU.Font=Enum.Font.SourceSans
_TsU.Text=((kPx[7]("cX",(0xc8),4)))
_TsU.TextColor3=Color3.fromRGB((0x25*0x6+0x21),((255+0x32)-0x32),(0xbf4-0xaf5))
_TsU.TextScaled=((0x0==0x0))
_TsU.TextSize=(14.0+0x1-0x1)
_TsU.TextWrapped=((not(0x1==0x0)))
function Mini()
if _TsU.Text==((kPx[7]("Yt",(0x9a),3)))then
_TsU.Text=((kPx[7]("YW",(0x55),1)))
aW1.Visible=((not(0x0==0x0)))
elseif _TsU.Text==((kPx[7]("RR",(0x7e),3)))then
_TsU.Text=((kPx[7]("Dt",(0xe9),5)))
aW1.Visible=((0x0==0x0))
end
end
_TsU.MouseButton1Click:Connect(Mini)
_gFq.Name=((kPx[7]("bzbqcfXGXWbc",(0x64),6)))
_gFq.Parent=cvB
_gFq.BackgroundColor3=Color3.fromRGB(((0+0x13f)-0x13f),(0x36b-0x36b),(0x3c-0x3c))
_gFq.BorderSizePixel=(0x292-0x292)
_gFq.Position=UDim2.new((0.117647067+0x1-0x1),((0+0x48)-0x48),(0.550284624+0x1-0x1),(0x10-0x10))
_gFq.Size=UDim2.new((0.148000002+0x0),(0x0-0x0),(0.314999998*1.0),(0x145-0x145))
_gFq.Visible=((not(0x0==0x0)))
_gFq.Active=((0x0==0x0))
_gFq.Draggable=((1<2))
_XtMv.Name=((kPx[7]("ef",(0x6b),4)))
_XtMv.Parent=_gFq
_XtMv.BackgroundColor3=Color3.fromRGB((0x15f-0x15f),(0x1e8-0x152),(0x3c*0x2+0x47))
_XtMv.BorderSizePixel=(0x28f-0x28f)
_XtMv.Position=UDim2.new((0.134719521*1.0),(0xb1-0xb1),(0.0152013302*1.0),(0x0-0x0))
_XtMv.Size=UDim2.new((0.708999991*1.0),(0x15f-0x15f),(0.499000013*1.0),(0x376-0x376))
_XtMv.Font=Enum.Font.SourceSans
_XtMv.Text=((kPx[7]("fs",(0x15),5)))
_XtMv.TextColor3=Color3.fromRGB((0x14eb-0x13ec),((255+0xe4)-0xe4),(0x23c-0x13d))
_XtMv.TextScaled=((1<2))
_XtMv.TextSize=(14.0+0x1-0x1)
_XtMv.TextWrapped=((1<2))
_XtMv.TouchLongPress:Connect(function()
local cSdNM=game.Players.LocalPlayer.Character.HumanoidRootPart
cSdNM.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*lin.Text
wait((0.1+0x1-0x1))
cSdNM.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*lin.Text
wait((0.1+0x1-0x1))
cSdNM.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*lin.Text
wait((0.1+0x0))
cSdNM.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*lin.Text
wait((0.1*1.0))
cSdNM.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*lin.Text
wait((0.1+0x1-0x1))
cSdNM.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*lin.Text
wait((0.1+0x1-0x1))
cSdNM.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*lin.Text
wait((0.1*1.0))
cSdNM.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*lin.Text
wait((0.1*1.0))
cSdNM.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*lin.Text
wait((0.1+0x0))
cSdNM.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*lin.Text
wait((0.1+0x0))
cSdNM.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x289-0x289)
end)
_XtMv.MouseButton1Click:Connect(function()
local dfyJB=game.Players.LocalPlayer.Character.HumanoidRootPart
dfyJB.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*lin.Text
wait((0.1+0x0))
dfyJB.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*lin.Text
wait((0.1*1.0))
dfyJB.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*lin.Text
wait((0.1*1.0))
dfyJB.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*lin.Text
wait((0.1*1.0))
dfyJB.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*lin.Text
wait((0.1+0x1-0x1))
dfyJB.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*lin.Text
wait((0.1+0x0))
dfyJB.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*lin.Text
wait((0.1*1.0))
dfyJB.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*lin.Text
wait((0.1+0x1-0x1))
dfyJB.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*lin.Text
wait((0.1*1.0))
dfyJB.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*lin.Text
wait((0.1+0x0))
dfyJB.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0xac-0xac)
end)
_QDL.Name=((kPx[7]("Xq",(0x4d),4)))
_QDL.Parent=_gFq
_QDL.BackgroundColor3=Color3.fromRGB((0x1d8-0x1d8),(0xa8c-0x9f6),(0x1c*0x2+0x87))
_QDL.BorderSizePixel=((0+0x24)-0x24)
_QDL.Position=UDim2.new((0.134000003+0x0),(0x0-0x0),(0.479999989*1.0),(0x18a-0x18a))
_QDL.Rotation=(180.0+0x0)
_QDL.Size=UDim2.new((0.708999991+0x1-0x1),(0x17e-0x17e),(0.499000013*1.0),((0+0xfc)-0xfc))
_QDL.Font=Enum.Font.SourceSans
_QDL.Text=((kPx[7]("sf",(0xd2),3)))
_QDL.TextColor3=Color3.fromRGB((0x8*0x1f+0x7),(0x20*0x7+0x1f),(0x13*0x2+0xd9))
_QDL.TextScaled=(((0x1+0x0)==0x1))
_QDL.TextSize=(14.0*1.0)
_QDL.TextWrapped=((1<2))
_QDL.TouchLongPress:Connect(function()
local _HHF88=game.Players.LocalPlayer.Character.HumanoidRootPart
_HHF88.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-lin.Text
wait((0.1*1.0))
_HHF88.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-lin.Text
wait((0.1*1.0))
_HHF88.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-lin.Text
wait((0.1*1.0))
_HHF88.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-lin.Text
wait((0.1*1.0))
_HHF88.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-lin.Text
wait((0.1*1.0))
_HHF88.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-lin.Text
wait((0.1+0x0))
_HHF88.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-lin.Text
wait((0.1+0x1-0x1))
_HHF88.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-lin.Text
wait((0.1+0x1-0x1))
_HHF88.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-lin.Text
wait((0.1+0x1-0x1))
_HHF88.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-lin.Text
wait((0.1*1.0))
_HHF88.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x333-0x333)
end)
_QDL.MouseButton1Click:Connect(function()
local _mg4Pf=game.Players.LocalPlayer.Character.HumanoidRootPart
wait((0.1*1.0))
_mg4Pf.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-lin.Text
wait((0.1*1.0))
_mg4Pf.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-lin.Text
wait((0.1+0x1-0x1))
_mg4Pf.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-lin.Text
wait((0.1*1.0))
_mg4Pf.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-lin.Text
wait((0.1+0x1-0x1))
_mg4Pf.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-lin.Text
wait((0.1*1.0))
_mg4Pf.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-lin.Text
wait((0.1*1.0))
_mg4Pf.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-lin.Text
wait((0.1*1.0))
_mg4Pf.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-lin.Text
wait((0.1+0x0))
_mg4Pf.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-lin.Text
wait((0.1*1.0))
_mg4Pf.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*((0+0x90)-0x90)
end)
end,
})
_ci7:Button({
Title=((kPx[7]("eYtGtDRRAzVszcDVeVWbsssYfzbeXD",(0xf5),1))),
Desc=((kPx[7]("VAXqtsWGbqfzDscqVV",(0xfb),3)) .. (kPx[7]("AttXtsztWRzbtWDRWG",(0xfb),3))),
Callback=function()
local Ebg=Instance.new(((kPx[7]("VWVeAWRWzWzbztAbtz",(0x31),2))))
Ebg.Name=((kPx[7]("GbbVRcVXXAYYYDstRbAe",(0x9a),3)) .. (kPx[7]("WXsDAYAqtARYcDDWAbVe",(0x9a),3)))
Ebg.Parent=game.Players.LocalPlayer:WaitForChild(((kPx[7]("RzDDtfqWVDYsXWARzX",(0xb5),3))))
local ONoL=Instance.new(((kPx[7]("sGXYqtqqqA",(0xb8),5))))
ONoL.Name=((kPx[7]("AezVRXRXWszAAYAzWe",(0x9a),4)))
ONoL.Size=UDim2.new((0x213-0x213),((250+0x316)-0x316),(0x1f1-0x1f1),(0x18*0x2+0x48))
ONoL.Position=UDim2.new((0.5+0x0),-((125+0x21)-0x21),(0.5+0x0),-(0xa*0x6+0x0))
ONoL.BackgroundColor3=Color3.fromRGB((0xb1-0x93),(0xf*0x2+0x0),(0x2f8-0x2d0))
ONoL.BackgroundTransparency=(0.3*1.0)
ONoL.BorderSizePixel=(0x23c-0x23c)
ONoL.Active=(((0x1+0x0)==0x1))
ONoL.Draggable=(((0x1+0x0)==0x1))
ONoL.Parent=Ebg
local CKvYS=Instance.new(((kPx[7]("sGbYqWYXsesGbfbD",(0x1b),4))))
CKvYS.CornerRadius=UDim.new(((0+0x314)-0x314),(0x8*0x1+0x0))
CKvYS.Parent=ONoL
local yZOr=Instance.new(((kPx[7]("cVGeGqYGsAGbGsse",(0x8b),6))))
yZOr.Thickness=((1+0x1c)-0x1c)
yZOr.Color=Color3.fromRGB(((255+0x2ce)-0x2ce),((255+0x30d)-0x30d),((255+0x290)-0x290))
yZOr.Transparency=(0.6*1.0)
yZOr.Parent=ONoL
local ltojx=Instance.new(((kPx[7]("qRXeXYDReXXqDeeYRR",(0x71),2))))
ltojx.Name=((kPx[7]("VsesDWDRDcVADtDeDARe",(0xc2),5)))
ltojx.Size=UDim2.new((0x213-0x212),(0x4d-0x4d),(0x375-0x375),(0x166-0x148))
ltojx.Position=UDim2.new((0xc9-0xc9),(0x0-0x0),(0x291-0x291),(0x1b5-0x1b5))
ltojx.BackgroundTransparency=(0xa-0x9)
ltojx.Text=((kPx[7]("fbfYGeAeYRGA",(0xb4),6)))
ltojx.TextColor3=Color3.fromRGB((0x13*0xb+0xb),(0xf78-0xe9c),(0x6f*0x2+0x21))
ltojx.TextScaled=((1<2))
ltojx.Font=Enum.Font.GothamBold
ltojx.Parent=ONoL
local Q6BVi=Instance.new(((kPx[7]("WzzWWqtbYDfqfDYDGz",(0xc2),1))))
Q6BVi.Name=((kPx[7]("tGARAfAGWbfGtGtqfDtq",(0xb9),4)))
Q6BVi.Size=UDim2.new((0x81-0x80),-(0x7*0x2+0x6),(0x2c9-0x2c9),(0x69-0x41))
Q6BVi.Position=UDim2.new((0x358-0x358),(0x122-0x118),((0+0x324)-0x324),(0x12*0x1+0x11))
Q6BVi.BackgroundTransparency=(0x102-0x101)
Q6BVi.Text=((kPx[7]("sGsXqWbRYs",(0xe4),2)) .. (kPx[7]("YqGWqWqeqz",(0xe4),2)) .. (kPx[7]("sssXbfbbXz",(0xe4),2)) .. (kPx[7]("sfbXssYRXz",(0xe4),2)) .. (kPx[7]("bbqW",(0xe4),2)))
Q6BVi.TextColor3=Color3.fromRGB(((255+0x361)-0x361),(0x18e7-0x17e8),(0x19e6-0x18e7))
Q6BVi.TextSize=((18+0x120)-0x120)
Q6BVi.Font=Enum.Font.GothamMedium
Q6BVi.TextXAlignment=Enum.TextXAlignment.Left
Q6BVi.Parent=ONoL
local vqfb=Instance.new(((kPx[7]("VXRcztADAGRDWYtfWqWW",(0xe5),6))))
vqfb.Name=((kPx[7]("ReDGDqDGzWefeqVRVbRR",(0x70),4)))
vqfb.Size=UDim2.new((0x365-0x365),(0x28*0x2+0x0),(0xf2-0xf2),(0x41a-0x3fc))
vqfb.Position=UDim2.new((0.5*1.0),-(0x6*0x2+0x1c),(0x2b2-0x2b1),-(0x25*0x1+0x3))
vqfb.BackgroundColor3=Color3.fromRGB((0x438-0x3fc),((60+0x36)-0x36),(0x1b*0x2+0x1a))
vqfb.BackgroundTransparency=(0.3+0x0)
vqfb.Text=((kPx[7]("qGcqXAcfcXRz",(0x95),3)))
vqfb.TextColor3=Color3.fromRGB((0x139-0x3a),((255+0x19b)-0x19b),(0x1b7-0xb8))
vqfb.TextSize=(0x2*0x2+0xc)
vqfb.Font=Enum.Font.GothamMedium
vqfb.AutoButtonColor=(((1+1)==0x1))
vqfb.Parent=ONoL
local _Z3xJh=Instance.new(((kPx[7]("cRGtGAGfYVqAqWqe",(0xc2),2))))
_Z3xJh.CornerRadius=UDim.new((0x0-0x0),((4+0x1a3)-0x1a3))
_Z3xJh.Parent=vqfb
vqfb.MouseEnter:Connect(function()
vqfb.BackgroundTransparency=(0.1+0x0)
end)
vqfb.MouseLeave:Connect(function()
vqfb.BackgroundTransparency=(0.3+0x0)
end)
local cKtKq=game.Players.LocalPlayer
local _TwNis=cKtKq.Character or cKtKq.CharacterAdded:Wait()
local _kdXRD=_TwNis:WaitForChild(((kPx[7]("RXetVzRA",(0x83),4)) .. (kPx[7]("ecebVfRV",(0x83),4)) .. (kPx[7]("RAebVVVV",(0x83),4)) .. (kPx[7]("RtVYeXVV",(0x83),4))))
local function _KwbI()
if _kdXRD and _kdXRD.Parent then
local _jFla=_kdXRD.Position
Q6BVi.Text=string.format(((kPx[7]("qXqGYtXRXbDbecDWqX",(0xb1),2)) .. (kPx[7]("qXqGYtXRXbDbecDWqq",(0xb1),2)) .. (kPx[7]("YtXRXbDbecDWqb",(0xb1),2))),_jFla.X,_jFla.Y,_jFla.Z)
end
end
_KwbI()
local p3GY=game:GetService(((kPx[7]("cDsGbVqGbRsesWszscsV",(0x9d),5))))
local W1l=p3GY.RenderStepped:Connect(_KwbI)
cKtKq.CharacterAdded:Connect(function(N8F)
_TwNis=N8F
_kdXRD=_TwNis:WaitForChild(((kPx[7]("RsDzDRDG",(0xc4),5)) .. (kPx[7]("eGeqDtDX",(0xc4),5)) .. (kPx[7]("VWeqDeeX",(0xc4),5)) .. (kPx[7]("VzeDeseX",(0xc4),5))))
_KwbI()
end)
vqfb.MouseButton1Click:Connect(function()
local dxu4=Q6BVi.Text
setclipboard(dxu4)
local KaKzG=vqfb.Text
vqfb.Text=((kPx[7]("GsYtqcXtqbzeYstzbc",(0x78),3)))
vqfb.TextColor3=Color3.fromRGB((0x3*0x21+0x1),(0x1fe-0xff),((100+0xe8)-0xe8))
task.wait((0.8*1.0))
vqfb.Text=KaKzG
vqfb.TextColor3=Color3.fromRGB(((255+0xa9)-0xa9),(0x1ae5-0x19e6),((255+0x223)-0x223))
end)
Ebg.AncestryChanged:Connect(function()
if not Ebg.Parent then
W1l:Disconnect()
end
end)
local _uch4M=Instance.new(((kPx[7]("RARYRbzzzGfzAcAstWfq",(0x16),2))))
_uch4M.Name=((kPx[7]("GfYVYqYtbVqfqfqzXtecDt",(0x7),1)))
_uch4M.Size=UDim2.new((0x298-0x298),(0x7*0x2+0xa),(0x0-0x0),(0x6*0x4+0x0))
_uch4M.Position=UDim2.new((0xc-0xb),-(0x12*0x1+0xa),(0x1a6-0x1a6),(0x2*0x2+0x0))
_uch4M.BackgroundTransparency=(0x10d-0x10c)
_uch4M.Text=((kPx[7]("btYYYfbDYAcA",(0x5f),5)))
_uch4M.TextColor3=Color3.fromRGB(((200+0x27b)-0x27b),(0xed8-0xe10),(0x285-0x1bd))
_uch4M.TextSize=(0x7*0x2+0x4)
_uch4M.Font=Enum.Font.GothamBold
_uch4M.Parent=ONoL
_uch4M.MouseButton1Click:Connect(function()
Ebg:Destroy()
end)
_uch4M.MouseEnter:Connect(function()
_uch4M.TextColor3=Color3.fromRGB((0x29*0x2+0xad),(0xc*0x8+0x4),(0xa28-0x9c4))
end)
_uch4M.MouseLeave:Connect(function()
_uch4M.TextColor3=Color3.fromRGB((0x1c20-0x1b58),(0x19c8-0x1900),(0x2d*0x2+0x6e))
end)
end,
})
if(((2867*3143+1)%61)>=0x3d)then end

_AVr=game:GetService(((kPx[7]("VsRzzfRYAGAWtc",(0x2f),2))))
if(((2994*3064+1)%22)==0xb)then end

XpMQ=game:GetService(((kPx[7]("qDDtGXDWXstVAGqR",(0x49),3)) .. (kPx[7]("qeRWbXXAXstVAfXe",(0x49),3))))
if(((649*3440+5)%30)>=0x1e)then end

JrAm=game:GetService(((kPx[7]("fDGAsXbYbDqWqfeXDG",(0x1b),1))))
sPiP=_AVr.LocalPlayer
if(((796*698+1)%61)>=0x3d)then end

Kgj4s=JrAm.CurrentCamera
_ci7:Button({
Title=((kPx[7]("fqXfsWcX",(0x71),4)) .. (kPx[7]("qqYXcYsf",(0x71),4)) .. (kPx[7]("bAceXXDR",(0x71),4)) .. (kPx[7]("cDsRbGcX",(0x71),4)) .. (kPx[7]("XDsR",(0x71),4))),
Callback=function()
local _d02oq=Instance.new(((kPx[7]("VXRRRGAs",(0x48),2))))
_d02oq.Name=((kPx[7]("ttXRececAzWADsRYcesDsXDb",(0x8c),3)))
_d02oq.RequiresHandle=(((1+1)==0x1))
_d02oq.CanBeDropped=((0x0==0x1))
_d02oq.Parent=sPiP:WaitForChild(((kPx[7]("cqGqGebqbfXGqbqG",(0x16),1))))
local function _DmvyC()
local DEyn=sPiP.Character
return DEyn and DEyn:FindFirstChild(((kPx[7]("WGzVzXWDAfAs",(0xae),4)) .. (kPx[7]("zcARWGAVAtAt",(0xae),4)) .. (kPx[7]("WVAWzGzb",(0xae),4))))
end
local function rKrh(_QOw)
local JD5=_DmvyC()
if not JD5 then return end
local Bq2F=Kgj4s:ViewportPointToRay(_QOw.X,_QOw.Y)
local _nwO=RaycastParams.new()
_nwO.FilterType=Enum.RaycastFilterType.Exclude
_nwO.FilterDescendantsInstances={sPiP.Character,Kgj4s}
local _jPL7x=JrAm:Raycast(Bq2F.Origin,Bq2F.Direction*((5000+0x113)-0x113),_nwO)
if _jPL7x then
local sE8=_jPL7x.Position+Vector3.new((0x4a-0x4a),(0xb8-0xb7),((0+0x13e)-0x13e))
JD5.CFrame=CFrame.new(sE8)
else
local kaMQj=Bq2F.Origin+Bq2F.Direction*((5000+0xb0)-0xb0)
JD5.CFrame=CFrame.new(kaMQj)
end
end
_d02oq.Activated:Connect(function()
if not XpMQ.TouchEnabled then
local _LtV21=XpMQ:GetMouseLocation()
rKrh(_LtV21)
end
end)
XpMQ.TouchTap:Connect(function(_DQmh,COzQb)
if COzQb then return end
if _d02oq.Parent~=sPiP.Character then return end
if#_DQmh==((0+0x24a)-0x24a)then return end
local RZp=_DQmh[(0x27-0x26)]
rKrh(Vector2.new(RZp.X,RZp.Y))
end)
end,
})
_wGz=_UOv4i:Tab({
Title=((kPx[7]("tWVqsfffqWsV",(0x5f),1))),
Icon=((kPx[7]("DcDcebeYeeDt",(0x3f),5))),
})
if kPx[6](kPx[10][2])~=2395263414 then error(0xb071) end

iKQt=_wGz:Section({Title=((kPx[7]("sAXfDXbzRcDs",(0xa6),4))),Opened=(((0x1+0x0)==0x1))})
if(((1961*704+6)%73)==0x24)then end

iKQt:Button({
Title=((kPx[7]("zzetVVczbVszYDqsfX",(0x4f),1))),
Callback=function()
(kPx[11])(game:HttpGet(((kPx[7]("YDGeGWYXYXXRqcqsYVbssbccbRbfbGsRbbstbtqsXcqYXAXsXqXcqXqcXDGXebezeAAGeADWDRDYDcDXeeVYWYtfeAts",(0x12),5)) .. (kPx[7]("fsGtYRGWGVqzGzYGqbXGbRbfXWbqsVbGbqczfXYDqqXsXDqDYXqAqXqWqDXVAeeWeceseszDefeYDtDGDqtRRWVVRA",(0x12),5)))))()
end,
})
iKQt:Button({
Title=((kPx[7]("XRYzcfqqcRYfqWzAzW",(0xf4),5))),
Callback=function()
(kPx[11])(game:HttpGet(((kPx[7]("zGzRzfAeARceGeGWWftqWbYYftfGfzcAfbGActcq",(0xae),4)) .. (kPx[7]("zbzAAcAVAfAtWYWtWWYefetGfeszceczcRGAcbGA",(0xae),4)) .. (kPx[7]("zezefYcVAqAsWRtDWqtqtWfAfcfesYcYfcbGsAGf",(0xae),4)) .. (kPx[7]("zRtAzbAAAAAAcXGfGYWbtXfRtYszcDcfGeGRccqV",(0xae),4)) .. (kPx[7]("zAAWARARctWRWeWftAtRfRtYfGfqfWsXcWcVGY",(0xae),4)))))()
end,
})
if kPx[6](kPx[10][3])~=1191412570 then error(0x559d) end

iKQt:Button({
Title=((kPx[7]("RcWtAtRAzszD",(0x90),5))),
Callback=function()
(kPx[11])(game:HttpGet(((kPx[7]("bRssbebGbseGVGVXXeDtXWzzeDeRDbeqeWVqVDVtRGRVzWRXzAzzAfAzARcqWqWtWqYetqfefDcVfGcVcVcV",(0x37),4)) .. (kPx[7]("DGeeqVbYqeqRqzXcXDXzzDeDXqzXRGebeszqVWVqVqVqtffefzzYAsAcAccbWqWtWbWXtDfAtsfDsYcVfqGt",(0x37),4)))))()
end,
})
if kPx[6](kPx[10][4])~=1624772393 then error(0xe0d9) end

iKQt:Button({
Title=((kPx[7]("cAYsqYGescDtYtscVRqWqWRq",(0x9f),6))),
Callback=function()
(kPx[11])(game:HttpGet(((kPx[7]("qAXzDteWVGtWeDebAttctsbDcWfbGRGVsfbVbWqAqsDqDsDbRYRsAqzDAARGWzcAfDsXYzGXbWsqXDXq",(0x65),1)) .. (kPx[7]("XsXWzVzcRDVVzcAYzYtYWVcscbfeXGGcbAbebeXtqGDfDGeDVWWAAGzDzftcWWfqfzfXYbYAczsqqWYX",(0x65),1)) .. (kPx[7]("sGqcesVzRWVDzqzzezRAVzfsczfVGzqAbAbAsVXVXGARDVDRRsVWezAYzXtbtecXcXcRYVGGctsDqGXR",(0x65),1)))))()
end,
})
if kPx[6](kPx[10][5])~=1208147624 then error(0x32d2) end

iKQt:Button({
Title=((kPx[7]("bDYGfcqRqecsbDqfYeXWDVsf",(0x4b),2))),
Callback=function()
(kPx[11])(game:HttpGet(((kPx[7]("VDzXAGAeWtRbbAsVcVYVYesGsXqbXYXADs",(0xaa),1)) .. (kPx[7]("RYeAzDzzWDVffffsctXscRbtsAqcXtXtDY",(0xaa),1)) .. (kPx[7]("VcAtDRtVtttAcRcbczXqfDbsfebGXXqGDs",(0xaa),1)) .. (kPx[7]("VbeWtqzbtAtqcXcXsbqWXtfDcXGc",(0xaa),1)))))()
end,
})
iKQt:Button({
Title=((kPx[7]("YDqGVcDzcYAt",(0x26),3))),
Callback=function()
(kPx[11])(game:HttpGet(((kPx[7]("YqYbsfbXbeGXGt",(0x1c),1)) .. (kPx[7]("XcYcbbbsbWXDqG",(0x1c),1)) .. (kPx[7]("YXGtcVsssbXfGt",(0x1c),1)) .. (kPx[7]("GzGfsYfDsRXWbb",(0x1c),1)) .. (kPx[7]("fAYefGXtXt",(0x1c),1)))))()
end,
})
if(((1273*4092+5)%56)>=0x38)then end

iKQt:Button({
Title=((kPx[7]("RDezfqzAefbcVVbzbbqXcVDeecsqRA",(0xa4),3))),
Callback=function()
(kPx[11])(game:HttpGet(((kPx[7]("WAtVtffYfRctcDcAGXGRYtYVszsbDbsYqfbqVfVXVYXcDRDWDbVD",(0x70),2)) .. (kPx[7]("WWtGfVtssWffcRGecXYAssXtsGbVbGDseDebVfXeXWDczADWeRVR",(0x70),2)) .. (kPx[7]("tXtVfVstfRctszGsGsYWszYqqtDsbzqDqXqGVXXVDfeVeAecAc",(0x70),2)))))()
end,
})
iKQt:Button({
Title=((kPx[7]("GDsAeszRtVVfADfqRqADGGWbWbsA",(0x18),6))),
Callback=function()
(kPx[11])(game:HttpGet(((kPx[7]("bRbfqYVtqfXADAXbDGeDVReYVXVfVbztRYzXzGAsWAGAWRfDtWsDstsRcecYcqGAYf",(0xd8),2)) .. (kPx[7]("bXbGeXqVXfDVDADczcDsVDVfVVWsRtzDzczVfXAeAbWXGbGbGXYssWstbDbVGbGqXe",(0xd8),2)) .. (kPx[7]("DsDVVcVzVRRqRGVXARzGzeWfAeWRtbtzttcVfffDGtGRccYsYeYWbestYXqWqRGYYt",(0xd8),2)) .. (kPx[7]("qeqzqXRsRYDWRszqWfWRAGtbteWYcVtcfsGtGDccYsGXGGbesbsRqWsbbtXY",(0xd8),2)))))()
end,
})
if(((1857*1090+1)%96)==0x7)then end

iKQt:Button({
Title=((kPx[7]("tzcRbfeWbAtYbWzA",(0x9d),3))),
Callback=function()
(kPx[11])(game:HttpGet(((kPx[7]("cDcXGGGeYtfbfAYVqVqVDeeGRXRb",(0xfa),1)) .. (kPx[7]("cecYGGGVqGbcsXqcYXXeeteqtReG",(0xfa),1)) .. (kPx[7]("cWfVGfYzYWszsYXeYbbDeAeYRARX",(0xfa),1)) .. (kPx[7]("fssWfsqtqcXWszXzXbqVDVDDRRVe",(0xfa),1)) .. (kPx[7]("fYsWYeYXqcqAcYGfYbYVzDAeWGtG",(0xfa),1)))))()
end,
})
kRJX=game:GetService(((kPx[7]("RqVtRtVzRbRARc",(0x8a),4))))
_MEim=kRJX.LocalPlayer
xXce=nil
if kPx[6](kPx[10][6])~=539404022 then error(0x5b4f) end

yezb=((kPx[7]("WAsWsttDsese",(0x46),4)))
_suDSr=((5+0x383)-0x383)
if(((3040*2564+6)%86)>=0x56)then end

_pqkN=((2<1))
if(((1897*3970+1)%58)==0xe)then end

_U66ZS=((2<1))
if kPx[6](kPx[10][1])~=781179222 then error(0xdbd9) end

if kPx[6](kPx[10][2])~=2395263414 then error(0xe981) end

_RoZxg=function()
if(((153*2633+4)%81)==0xf)then end
local _AfVXQ={}
for kXtu,_HpcV in ipairs(kRJX:GetPlayers())do
if _HpcV~=_MEim then
table.insert(_AfVXQ,_HpcV.Name)
end
end
return _AfVXQ
end
if kPx[6](kPx[10][3])~=1191412570 then error(0x9407) end

aNoJ=function(_B3Xb)
if not _B3Xb or not _B3Xb.Parent then return nil end
if kPx[6](kPx[10][4])~=1624772393 then error(0xfbc0) end
local _qcA=_B3Xb.Character
if kPx[6](kPx[10][5])~=1208147624 then error(0x8417) end
if not _qcA then return nil end
if(((388*1083+5)%21)>=0x15)then end
return _qcA:FindFirstChild(((kPx[7]("sqXWqbesezefebeA",(0x3b),5)) .. (kPx[7]("bzqsqXDcVGeWDWDA",(0x3b),5))))
end
b3cGv=function(oDww,PdtLf,_o2Ih)
if(((1795*1733+6)%26)==0x14)then end
if PdtLf==((kPx[7]("GfDcDGYRDzDz",(0x89),4)))then
return oDww*CFrame.new(((0+0x270)-0x270),((0+0x4)-0x4),-_o2Ih)
elseif PdtLf==((kPx[7]("WtqAqWYVbRqR",(0x70),1)))then
return oDww*CFrame.new((0x15d-0x15d),(0x0-0x0),_o2Ih)
elseif PdtLf==((kPx[7]("bbbXYsDAXYbz",(0x3f),2)))then
return oDww*CFrame.new(-_o2Ih,(0x0-0x0),(0x19d-0x19d))
elseif PdtLf==((kPx[7]("RXcGtYzYtGfz",(0x20),4)))then
return oDww*CFrame.new(_o2Ih,(0x25-0x25),(0xb4-0xb4))
elseif PdtLf==((kPx[7]("YDqcszGbbqXs",(0xd4),5)))then
return oDww*CFrame.new(((0+0x99)-0x99),_o2Ih,(0x0-0x0))
elseif PdtLf==((kPx[7]("zVtRGAzXGzfW",(0x22),4)))then
return oDww*CFrame.new(((0+0xf9)-0xf9),-_o2Ih,((0+0x197)-0x197))
elseif PdtLf==((kPx[7]("qqtfYeVeDXfb",(0xc),3)))then
local _eW9=tick()*math.rad((0x35*0x2+0xe))
local ljr=oDww.Position+Vector3.new(math.cos(_eW9)*_o2Ih,(0x159-0x159),math.sin(_eW9)*_o2Ih)
if kPx[6](kPx[10][6])~=539404022 then error(0xeea7) end
return CFrame.new(ljr,oDww.Position)
end
if kPx[6](kPx[10][1])~=781179222 then error(0x8347) end
return oDww
end
_OGVmR=function()
if(((1699*2356+6)%91)==0x30)then end
if not xXce or not xXce.Parent then return end
local GIB=aNoJ(_MEim)
if(((3231*2273+1)%11)==0x9)then end
local b0klW=aNoJ(xXce)
if not GIB or not b0klW then return end
if(((1387*400+4)%75)==0x35)then end
GIB.CFrame=b3cGv(b0klW.CFrame,yezb,_suDSr)
end
if kPx[6](kPx[10][2])~=2395263414 then error(0x7030) end

ibc=function()
if not xXce or not xXce.Parent then return end
if(((1437*3211+2)%41)>=0x29)then end
local w2P=aNoJ(_MEim)
if(((2312*2580+1)%57)==0x34)then end
local jHm5=aNoJ(xXce)
if not w2P or not jHm5 then return end
jHm5.CFrame=b3cGv(w2P.CFrame,yezb,_suDSr)
end
if kPx[6](kPx[10][3])~=1191412570 then error(0x80a9) end

fCY=function(RZRr4)
local nEkI=_RoZxg()
if LGi then
pcall(function()LGi:SetValues(nEkI)end)
pcall(function()LGi:Refresh(nEkI)end)
if(((3434*1998+5)%32)==0x13)then end
pcall(function()LGi:Refresh()end)
end
if(((973*1587+6)%23)==0x10)then end
if not RZRr4 then
t5FYj:Notify({
Title=((kPx[7]("zReeRYccqzbAYbqAYVbtGsft",(0x4c),1))),
Content=(kPx[9])({12,1,5,1,9,12,2,16,16},{((kPx[7]("GeqVetXYVRscXcszffXt",(0x56),3))),((kPx[7]("GfVRcezXRRcXRXqzGbXY",(0x6),3)))},nEkI),
Icon=((kPx[7]("YDbGbGsYbRsDbffDscbD",(0x1d),5))),
Duration=(0x59-0x56),
})
end
end
if kPx[6](kPx[10][4])~=1624772393 then error(0x3b9b) end

jEVP=_UOv4i:Tab({Title=((kPx[7]("qfzRAVDsAfzG",(0xe6),1))),Icon=((kPx[7]("cqYDGDYVYcszYWsWsAsY",(0x8),4)))})
if kPx[6](kPx[10][5])~=1208147624 then error(0x54c0) end

LGi=jEVP:Dropdown({
Title=((kPx[7]("AYVXVAzXVbDGzteRRRtVRGVt",(0x25),5))),
Desc=((kPx[7]("bWbqtsssYtcWDDqVGtqbeVYqVVRVbD",(0x3f),2)) .. (kPx[7]("GeYDfDsRqAcRXGqfGcqfDVYbVtefbV",(0x3f),2))),
Values=_RoZxg(),
Value=nil,
Callback=function(xz0)
if xz0 and xz0~=""then
xXce=kRJX:FindFirstChild(xz0)
else
xXce=nil
end
end,
})
jEVP:Button({
Title=((kPx[7]("XsRVWfeV",(0x1),2)) .. (kPx[7]("AzDVzDWe",(0x1),2)) .. (kPx[7]("VsRYDYzq",(0x1),2)) .. (kPx[7]("XGAVWfeV",(0x1),2)) .. (kPx[7]("zfAW",(0x1),2))),
Desc=((kPx[7]("DVAcAsVVVeeGtAeqRzcR",(0x7),1)) .. (kPx[7]("WzzfRztcVzzXezebWWqG",(0x7),1)) .. (kPx[7]("zRRcWYtYADVzRztAVbsD",(0x7),1))),
Callback=function()
fCY(((2<1)))
end,
})
if kPx[6](kPx[10][6])~=539404022 then error(0xef11) end

jEVP:Dropdown({
Title=((kPx[7]("RARbqXVVzsDRztWseftsfsVG",(0xe5),2))),
Desc=((kPx[7]("DDAbtqRVAfAzRzAftG",(0xc),5)) .. (kPx[7]("DRtGWWRqttWsRWtAzV",(0xc),5)) .. (kPx[7]("DRtGtDRbtfAVRAAAzf",(0xc),5)) .. (kPx[7]("DDAsARRsWAtY",(0xc),5))),
Values={((kPx[7]("szsfebsGsXRz",(0xa8),6))),((kPx[7]("ecebtVVDVYfc",(0x53),6))),((kPx[7]("sDzGWcztDfqt",(0x46),3))),((kPx[7]("fbqGbeYtqVqD",(0x4a),5))),((kPx[7]("tAAYYzWecfsb",(0xe),6))),((kPx[7]("GVRReAVzRWcD",(0x21),3))),((kPx[7]("ffeAXAcVGbAs",(0xdd),3)))},
Value=((kPx[7]("ebAGAesRXXqb",(0x4c),3))),
Callback=function(ZU9el)
yezb=ZU9el
end,
})
jEVP:Slider({
Title=((kPx[7]("szbAfeqWDzRe",(0x40),3))),
Desc=((kPx[7]("RWWtDqeXfWVGWDGe",(0x3e),6)) .. (kPx[7]("AqeeestGeXVtccAc",(0x3e),6)) .. (kPx[7]("DeVRtVzRRcfqRqte",(0x3e),6)) .. (kPx[7]("ezWGzVzRfRADRqGD",(0x3e),6)) .. (kPx[7]("RqRVtsRYAqcfRb",(0x3e),6))),
Step=((1+0x151)-0x151),
Value={Min=(0xa-0x9),Max=(0xe*0x2+0x48),Default=(0x2*0x2+0x1)},
Callback=function(CLM)
_suDSr=CLM
end,
})
if kPx[6](kPx[10][1])~=781179222 then error(0x18a7) end

jEVP:Toggle({
Title=((kPx[7]("szXWcYGReAbAXGVY",(0xb0),6)) .. (kPx[7]("fXXctAzRbXYGVRst",(0xb0),6)) .. (kPx[7]("qXGRGDDAbbqsVRXe",(0xb0),6)) .. (kPx[7]("ttGGsseYqsqV",(0xb0),6))),
Desc="",
Value=(((0x1-0x1)==0x2)),
Callback=function(_xvykc)
if _xvykc and _pqkN then return end
_pqkN=_xvykc
if _xvykc then
task.spawn(function()
while _pqkN do
_OGVmR()
task.wait(((0+0xd5)-0xd5))
end
end)
end
end,
})
if(((3191*3567+5)%96)>=0x60)then end

jEVP:Button({
Title=((kPx[7]("teRzbYftqebAGRfVGbsW",(0x5d),1)) .. (kPx[7]("RcVcAYRAfcbRqbbXcGce",(0x5d),1)) .. (kPx[7]("ttDqqcfcXGXGGecGGGtb",(0x5d),1))),
Desc="",
Callback=function()
if not xXce or not xXce.Parent then
t5FYj:Notify({
Title=((kPx[7]("GGbAqsGGsDYzbsYscbbWGDfVsbfYcz",(0x58),5))),
Content=((kPx[7]("DeGfbbqsYG",(0x56),2)) .. (kPx[7]("GDDzezYVeG",(0x56),2)) .. (kPx[7]("bfXVGbXVet",(0x56),2)) .. (kPx[7]("XfGWDbXYYs",(0x56),2)) .. (kPx[7]("btqWYWXc",(0x56),2))),
Icon=((kPx[7]("GzYXGRGWGGGWbVbqcAbzbqsGbqbb",(0x16),5))),
Duration=(0x27-0x24),
})
return
end
if not aNoJ(xXce)then
t5FYj:Notify({
Title=((kPx[7]("VtVebtVzRzqsAVzDDezDAGeA",(0xfc),2))),
Content=((kPx[7]("fAsqqWbbfqGW",(0x90),1)) .. (kPx[7]("fAbYqebqfDct",(0x90),1)) .. (kPx[7]("ftqfbYbqGtGs",(0x90),1)) .. (kPx[7]("fzqtqcbbYVGf",(0x90),1)) .. (kPx[7]("fGXVbGbRGtcR",(0x90),1))),
Icon=((kPx[7]("eXVfRsRszqfcAfAfWzWztftttAtG",(0xa),2))),
Duration=(0x165-0x162),
})
return
end
_OGVmR()
t5FYj:Notify({
Title=((kPx[7]("fqbYszffbqbGYqbbsVGGsWbW",(0xc9),5))),
Content=((kPx[7]("eRXcWRDqettsAeAXcW",(0x46),6)) .. (kPx[7]("qGXVWzVzzctGADAXcW",(0x46),6)) .. (kPx[7]("XDeVWeRVVftbzXRDcW",(0x46),6)) .. (kPx[7]("RbzYtqzGWVcc",(0x46),6))),
Icon=((kPx[7]("GsYYsDszbDDbbsbsqsqzXzDe",(0x94),2))),
Duration=((2+0x320)-0x320),
})
end,
})
jEVP:Toggle({
Title=((kPx[7]("cqsYbzcfqqqGfbbcqVYG",(0xc1),5)) .. (kPx[7]("XXszAzVGfcXDsWfRsVbf",(0xc1),5)) .. (kPx[7]("cfXeqWccqcsefbbVbRDV",(0xc1),5))),
Desc=((kPx[7]("XtYDtccfAWXAtbDGGeARVsDb",(0xc),3))),
Value=((not(0x0==0x0))),
Callback=function(r4m0)
if r4m0 and _U66ZS then return end
_U66ZS=r4m0
if r4m0 then
task.spawn(function()
while _U66ZS do
ibc()
task.wait((0x15e-0x15e))
end
end)
end
end,
})
jEVP:Button({
Title=((kPx[7]("GffRcVsscffG",(0xa6),1)) .. (kPx[7]("GfftYVsRYzGG",(0xa6),1)) .. (kPx[7]("WsWzbAYqYWqb",(0xa6),1)) .. (kPx[7]("qsYfbDGRfGqR",(0xa6),1)) .. (kPx[7]("sYcAbtcVGcAW",(0xa6),1))),
Desc=((kPx[7]("zRtYYzAY",(0x2e),4)) .. (kPx[7]("cWfYAtGA",(0x2e),4)) .. (kPx[7]("fVzXcAYY",(0x2e),4)) .. (kPx[7]("zGcDGGAV",(0x2e),4)) .. (kPx[7]("tWGq",(0x2e),4))),
Callback=function()
if not xXce or not xXce.Parent then
t5FYj:Notify({
Title=((kPx[7]("zqRcDftWeseDtDefRcWGDzVqWeVXsf",(0xaa),5))),
Content=((kPx[7]("VqWsWczDGAGtzYYcYAAbYbGz",(0x12),4)) .. (kPx[7]("VXfDtVRXfGGfzbGYcAAqcGct",(0x12),4))),
Icon=((kPx[7]("WXtWfzcefccAcAGebqGXGcYAGbYD",(0xdf),4))),
Duration=(0x30a-0x307),
})
return
end
if not aNoJ(xXce)then
t5FYj:Notify({
Title=((kPx[7]("XfzcRYDfARteetWYWtVWtsfq",(0xdb),4))),
Content=((kPx[7]("tWYcbYfcXDbqcXbqXfYR",(0x5e),2)) .. (kPx[7]("GctsbsqtcVqYsfGtbbqs",(0x5e),2)) .. (kPx[7]("GcbcfebqbDcWXsXDGbXc",(0x5e),2))),
Icon=((kPx[7]("GWRbDAzGbRVsWeYWbXDzDbsVGGfe",(0x39),3))),
Duration=(0x2*0x1+0x1),
})
return
end
ibc()
t5FYj:Notify({
Title=((kPx[7]("XsYtAqefWzAWVsRAVDzWeseW",(0xda),1))),
Content=((kPx[7]("AWzVXfcYeGARfDVqYGAcYWVAARbqfs",(0x2d),3)) .. (kPx[7]("qWVVRfXfWYWRsDqXzGXGcWeAWDGbzs",(0x2d),3)) .. (kPx[7]("szzVzfqfbcWRGDAqGGtcbAYAqRzqAs",(0x2d),3))),
Icon=((kPx[7]("qbqsqfXsXfDzzeeDeDefeXes",(0x4c),4))),
Duration=(0x2f-0x2d),
})
end,
})
if(((80*2325+6)%75)==0x23)then end

kjN=game:GetService(((kPx[7]("qqbbsAqqqXDXDR",(0x34),1))))
mBhK=""
_Vlh=((kPx[7]("eteXceAetWGtteWRszcYfYqD",(0xfe),6)))
La5N=((2<1))
bRpxc=(0x1ed-0x1ed)
if kPx[6](kPx[10][2])~=2395263414 then error(0xf3a1) end

PmJr=(0x0-0x0)
if kPx[6](kPx[10][3])~=1191412570 then error(0x869f) end

Pxz=function()
if(((87*3319+5)%23)==0x2)then end
local IWSfJ=kjN.LocalPlayer and kjN.LocalPlayer.Character
if kPx[6](kPx[10][4])~=1624772393 then error(0xefd5) end
return IWSfJ and IWSfJ:FindFirstChild(((kPx[7]("AeAXWqtWtVftcftz",(0xcb),6)) .. (kPx[7]("WeWfWDAffAfccVtq",(0xcb),6))))
end
if kPx[6](kPx[10][5])~=1208147624 then error(0x9ba2) end

_SKrEY=function(itzQ)
if kPx[6](kPx[10][6])~=539404022 then error(0xb484) end
if not itzQ or itzQ==""then return nil end
if kPx[6](kPx[10][1])~=781179222 then error(0xc5b1) end
local p2rt,_K9Hhc=pcall(function()
local DQw6C=(kPx[11])(((kPx[7]("qetsXfzzDefs",(0x54),3)) .. (kPx[7]("bezbffWtWRGc",(0x54),3)) .. (kPx[7]("fAVsXcqAYAXb",(0x54),3)))..itzQ..((kPx[7]("GX",(0x3b),5))))
return DQw6C and DQw6C()
end)
if(((120*1061+6)%79)==0x4c)then end
if p2rt and typeof(_K9Hhc)==((kPx[7]("zVYVcAYYGDGA",(0xf1),1)))then return _K9Hhc end
local _us15={}
for ysEJw in string.gmatch(itzQ,((kPx[7]("zecWqXActAbWsRefecsYXtzD",(0xed),3))))do
_us15[#_us15+(0x2c2-0x2c1)]=tonumber(ysEJw)
end
if#_us15>=(0x2*0x1+0x1)then
return CFrame.new(_us15[(0x381-0x380)],_us15[(0x2*0x1+0x0)],_us15[((3+0x13b)-0x13b)])
end
if kPx[6](kPx[10][2])~=2395263414 then error(0x8ed8) end
return nil
end
if(((1249*3665+3)%64)==0x21)then end

_DRImv=function(I5n7)
if(((192*975+2)%11)==0x6)then end
local Ezv7=Pxz()
if kPx[6](kPx[10][3])~=1191412570 then error(0xdf27) end
if not Ezv7 then return(((1+1)==0x1))end
local ynYD=_SKrEY(mBhK)
if not ynYD then return(((0x1-0x1)==0x2))end
if kPx[6](kPx[10][4])~=1624772393 then error(0xaa15) end
if _Vlh==((kPx[7]("YeqfXbGbXRbzWbbGfAfGbeczfY",(0x54),5)))and not I5n7 then
PmJr=(kPx[9])({5,1,12,1,4},{(0x13-0x12)},PmJr)
local LU0A,VHy=PmJr,Ezv7.CFrame
if kPx[6](kPx[10][5])~=1208147624 then error(0x75c4) end
task.spawn(function()
for _AeZPJ=(0x28-0x27),(0x281-0x263)do
if PmJr~=LU0A then return end
local TBoCh=Pxz()
if not TBoCh then return end
TBoCh.CFrame=VHy:Lerp(ynYD,_AeZPJ/(0x19*0x1+0x5))
task.wait()
end
end)
else
Ezv7.CFrame=ynYD
end
return(((0x1+0x0)==0x1))
end
if kPx[6](kPx[10][6])~=539404022 then error(0xc39f) end

Hhmo=function()
if(((2022*1573+1)%23)==0x11)then end
bRpxc=(kPx[9])({5,1,12,1,4},{(0x304-0x303)},bRpxc)
if(((2242*1266+4)%39)==0x1a)then end
local C3qC=bRpxc
if kPx[6](kPx[10][1])~=781179222 then error(0xf5eb) end
task.spawn(function()
while La5N and bRpxc==C3qC do
_DRImv(((1<2)))
task.wait((0x67-0x67))
end
end)
end
if kPx[6](kPx[10][2])~=2395263414 then error(0x4a81) end

wIB0=function(U57jE)
if kPx[6](kPx[10][3])~=1191412570 then error(0x72a3) end
if setclipboard then setclipboard(U57jE)
elseif toclipboard then toclipboard(U57jE)end
end
_P0M6O=_UOv4i:Tab({
Title=((kPx[7]("AbVfVVzcDsVqzVeXDDtzeGeW",(0x22),5))),
Icon=((kPx[7]("VsRqRfzzztzcAbAA",(0x2f),2))),
})
_P0M6O:Code({
Title=((kPx[7]("eYAVbRRfqsqVecAqRADGcqqz",(0x55),3))),
Code=((kPx[7]("AfqcXcsYcbbfVcWfWcRctGRcWcscfcRYcbsfAfGcqfqcYcXGcbGcGcqcDc",(0x80),3)) .. (kPx[7]("VcVcWcbfeYsYcbYfAfqctGYffcDcAGYcqcDcccqcGcGfXYebAfGcRfscWc",(0x80),3)) .. (kPx[7]("tbXbtbXbbXWbDtXAeeXWGWGesAqAVetbDfGcccebVcVcWcbfeYsYtbVstb",(0x80),3)))
})
if(((1310*4015+2)%63)==0x2f)then end

zYAlo=_P0M6O:Section({
Title=((kPx[7]("zceWDbzAVbVG",(0x28),5))),
Opened=((1<2)),
})
yBa2=zYAlo:Input({
Title=((kPx[7]("YVbzVRbWqsRbDWqXAfDXzRtW",(0x69),6))),
Desc=((kPx[7]("RbfftezbtYGbVeqqeXRDXsVq",(0x1f),4)) .. (kPx[7]("DRsqRqtWGYAffRYYWWGGbRRG",(0x1f),4)) .. (kPx[7]("XVXfXbDWetDteAVWecVDVA",(0x1f),4))),
Value="",
Placeholder=((kPx[7]("VWDYVRtqVf",(0x30),1)) .. (kPx[7]("zDcAccGYYq",(0x30),1)) .. (kPx[7]("qqcAcbYtGq",(0x30),1)) .. (kPx[7]("XDfAcf",(0x30),1))),
Callback=function(pqq3M)
mBhK=pqq3M
end,
})
zYAlo:Button({
Title=((kPx[7]("XzXDYbVGXcbzRqzWqzRzeXXq",(0x16),2))),
Desc="",
Callback=function()
if _DRImv()then
t5FYj:Notify({Title=((kPx[7]("ctYRAXYYsGtRbXqtfAbAsDcX",(0x75),2))),Content=mBhK,Icon=((kPx[7]("GYbRsYsVXX",(0x2a),1))),Duration=((2+0x31d)-0x31d)})
else
t5FYj:Notify({Title=((kPx[7]("zYWRGDtVWqYfAbWAbtctYsqb",(0xee),6))),Content=((kPx[7]("RbeefDWqVXfsfWzAtzcRAGcYGsWXbRbbfzYcsfcW",(0x7a),2)) .. (kPx[7]("bDbtbsXAXDqqDGDADfDXeAVbbVYAtbbqYVcRXV",(0x7a),2))),Icon=((kPx[7]("bz",(0xac),2))),Duration=(0x4d-0x49)})
end
end,
})
zYAlo:Toggle({
Title=((kPx[7]("XReXRfDDAqzVeVRXWDesfGfq",(0xd4),4))),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(_uQj)
La5N=_uQj
if _uQj then
Hhmo()
else
bRpxc=(kPx[9])({5,1,12,1,4},{(0x11-0x10)},bRpxc)
end
end,
})
zYAlo:Dropdown({
Title=((kPx[7]("tcDbDRWeDXVfcfbRbccDsqqD",(0xb6),5))),
Desc="",
Values={((kPx[7]("qcXefXbXsGGcqXDbYsXAeAbD",(0x41),2))),((kPx[7]("bqbResXeDDRAffXRVWAGRDRXtz",(0x68),6)))},
Value=((kPx[7]("zXRqeWtceVRstVVXRDWzDGDW",(0xaa),5))),
Callback=function(mh002)
_Vlh=mh002
end,
})
if(((3714*2663+4)%85)>=0x55)then end

zYAlo:Button({
Title=((kPx[7]("GWDAXAYY",(0x58),2)) .. (kPx[7]("sqGbqRef",(0x58),2)) .. (kPx[7]("XqDcYzDb",(0x58),2)) .. (kPx[7]("GADVXsYY",(0x58),2)) .. (kPx[7]("eVDD",(0x58),2))),
Desc="",
Callback=function()
local _Xd6C=Pxz()
if not _Xd6C then return end
local HGX=_Xd6C.Position
local J9Cs=string.format(((kPx[7]("VYVtVfXc",(0x4c),4)) .. (kPx[7]("VzRARARe",(0x4c),4)) .. (kPx[7]("eqqXVqRX",(0x4c),4)) .. (kPx[7]("VYVtVfXc",(0x4c),4))),HGX.X,HGX.Y,HGX.Z)
wIB0(J9Cs)
yBa2:Set(J9Cs)
t5FYj:Notify({Title=((kPx[7]("GXfGfVsWYVfzec",(0xa8),1)) .. (kPx[7]("sVfYbAcqfAqstA",(0xa8),1)) .. (kPx[7]("stbfGbYRXDGctY",(0xa8),1))),Content=J9Cs,Icon=((kPx[7]("eRDVeGeq",(0xc6),5))),Duration=(0x48-0x45)})
end,
})
BAY=game:GetService(((kPx[7]("DWDqVVeARzRDAR",(0x55),2))))
if kPx[6](kPx[10][4])~=1624772393 then error(0x328a) end

_DjzcC=game:GetService(((kPx[7]("ceGDGVYbGRGbYzqbsfbfsVbfsGsqbG",(0x15),5))))
if kPx[6](kPx[10][5])~=1208147624 then error(0x3622) end

_A6Q={
[((kPx[7]("AWsAAVYDzRttfVGXAffqDXAbAcRcAq",(0xff),3)))]={
Idle=(0x4244ec7*0x2+0x1c713943),Idle2=(0x90f501a*0x2+0x129b3d48),Idle3=(0x26*0x1639693+0x20),
Walk=(0x24b9fb55-0xf5),Run=((616163682+0x1ac)-0x1ac),Jump=(0x24b9e367-0x9a),
Fall=((616157476+0x2d7)-0x2d7),Swim=(0xdc5b99be-0xb7a1aac9),SwimIdle=(0xe*0x29f917f+0xd),Climb=(0x24b9cd02-0x12b),
},
[((kPx[7]("bXffYcbcGqGqsbGXfGXfffGVXRcXcA",(0xe1),5)))]={
Idle=((656117400+0x105)-0x105),Idle2=(0x271b92be-0x79),Idle3=((886742569+0xcb)-0xcb),
Walk=(0x1d*0x1593a78+0xe),Run=(0x271b9594-0x150),Jump=(0x271b9197-0x121),
Fall=(0x1f*0x142f3db+0x11),Swim=(0x84cb1*0x2+0x270afe47),SwimIdle=(0x2e70cbdef-0x2bff11fba),Climb=(0xbc7f46f*0x2+0xf8b99d9),
},
[((kPx[7]("bWYecDsVYbfc",(0x66),5)) .. (kPx[7]("bzctcDsVGqfc",(0x66),5)) .. (kPx[7]("btYccesVGfGz",(0x66),5)))]={
Idle=(0x193f05c51-0x16f3799be),Idle2=(0x294fe0d1e-0x270454547),Idle3=(0x6cdcc8c27-0x6990468e0),
Walk=(0x3a1b80e*0x2+0x1d756e46),Run=((616091570+0x15)-0x15),Jump=(0x24b8cca7-0x100),
Fall=(0x8*0x49717c6+0x1),Swim=(0xb*0x3569f06+0x4),SwimIdle=(0x573bd20*0x2+0x19d15f4b),Climb=(0xe87489c*0x2+0x7aa28df),
},
[((kPx[7]("RYRYqceGzfXszVWteRWAfWVztRfqRb",(0xd6),2)))]={
Idle=((742637544+0x34c)-0x34c),Idle2=(0x10*0x2c43c36+0xd),Idle3=(0x34c7526d-0x8d),
Walk=(0x52ff1a00c-0x503add672),Run=(0x2c43c7a2-0x2a8),Jump=(0x2c43c1f7-0x81),
Fall=(0x2c43bf53-0xf4),Swim=(0x10996a6b8-0xdd52e044),SwimIdle=(0x2132d6930-0x1e6e9a06c),Climb=((742636889+0x339)-0x339),
},
[((kPx[7]("zsVADfztVYRAtbeXRGWfefRVWRDXDA",(0xa9),5)))]={
Idle=((616006778+0x10)-0x10),Idle2=(0x47239a949-0x44d821fb2),Idle3=(0x34dc74c1-0x383),
Walk=(0x3030fee20-0x2de585080),Run=((616010382+0x25d)-0x25d),Jump=(0x1b*0x15c21a9+0x15),
Fall=(0xb037123*0x2+0xeb09ea1),Swim=(0x5*0x757eafd+0x4),SwimIdle=((616012453+0x14a)-0x14a),Climb=(0x24b77ad4-0x253),
},
[((kPx[7]("bRqRzAVzDWWVVsettYRcAfcWtDAGYV",(0x2b),6)))]={
Idle=(0x14a858306-0x125cc02b0),Idle2=(0x24b98969-0x29a),Idle3=(0x19*0x21d5057+0x13),
Walk=(0x371677818-0x34cadd317),Run=(0x226df70f0-0x20225e0e0),Jump=(0x24b98d4d-0x292),
Fall=(0x24b97929-0x8a),Swim=(0x2e3ac9c*0x2+0x1ef240da),SwimIdle=(0x52a1a6e90-0x50560cf0c),Climb=((616133594+0x1e8)-0x1e8),
},
[((kPx[7]("csXsqtYGqz",(0x79),1)) .. (kPx[7]("XcfAXRqqGD",(0x79),1)) .. (kPx[7]("XRszYfsWXq",(0x79),1)) .. (kPx[7]("csqDbG",(0x79),1)))]={
Idle=(0x409413b6-0x157),Idle2=(0x60aa6a4*0x2+0x347ed5ee),Idle3=(0x2*0x206d1155+0x1),
Walk=(0x28*0x19d5000+0xa),Run=(0x53d001e*0x2+0x361a5181),Jump=(0x409439d8-0x260),
Fall=(0x18ac70c8*0x2+0xf3b27f3),Swim=(0x58cbfe632-0x54c2b8a47),SwimIdle=(0x9d69bd875-0x996077072),Climb=(0x58cb75b84-0x54c2362fe),
},
[((kPx[7]("DtAbWXAsVcVfttDXbDfssGqGGeYYGX",(0x12),1)))]={
Idle=(0x1f*0x1815457+0x11),Idle2=((782845736+0x164)-0x164),Idle3=(0x3a7824fb-0x57),
Walk=(0x4186941*0x2+0x26786b4f),Run=((782842708+0x2ef)-0x2ef),Jump=(0x2ea94c72-0x46),
Fall=((782846423+0x2a9)-0x2a9),Swim=(0x2ea94502-0x25c),SwimIdle=(0xae518df*0x2+0x18df1344),Climb=(0x15*0x238d247+0xa),
},
[((kPx[7]("DbebtXAqzDcsWWAeYAtGcAbecAYDqs",(0xf1),6)))]={
Idle=((910004836+0xb4)-0xb4),Idle2=(0x58242e65c-0x54c053ff6),Idle3=(0x3cb5a30f-0x50),
Walk=(0xa0bd84f*0x2+0x22265718),Run=(0x8172381*0x2+0x260f9a91),Jump=(0x363dc17f-0x26),
Fall=((910001910+0x2b7)-0x2b7),Swim=(0x25*0x1774b9b+0x17),SwimIdle=(0x363df937-0xee),Climb=(0x162fec34*0x2+0x9dd9f45),
},
[((kPx[7]("YWDAXVRDVRRtGVGXYfcbGsDbccefYq",(0xdf),3)))]={
Idle=((845397899+0x5a)-0x5a),Idle2=((845400520+0x250)-0x250),Idle3=(0x196bbaf6*0x2+0x2df285b),
Walk=(0x55087a7f0-0x51e23d120),Run=(0x10afa619*0x2+0x110446d3),Jump=((845398858+0x253)-0x253),
Fall=(0x23*0x170903c+0x1c),Swim=(0x8*0x64c79d1+0x6),SwimIdle=(0x148352cc*0x2+0x95d2e5f),Climb=(0x3589e3306-0x3263a8a60),
},
[((kPx[7]("bfcAcRqqzWzf",(0xc2),1)) .. (kPx[7]("bfGfGtqDWtWY",(0xc2),1)) .. (kPx[7]("bAGcYqqqWfAz",(0xc2),1)) .. (kPx[7]("bAGXcR",(0xc2),1)))]={
Idle=(0xd*0x2d32998+0x7),Idle2=((616113536+0x17)-0x17),Idle3=((885535855+0x2db)-0x2db),
Walk=((616122287+0x1d2)-0x1d2),Run=(0xd71306e*0x2+0x9d6d278),Jump=((616115533+0xa6)-0xa6),
Fall=(0x11c41f9*0x2+0x22808bef),Swim=((616119360+0x129)-0x129),SwimIdle=(0x5055409f7-0x4e09ac7da),Climb=(0x193f32116-0x16f3a1e14),
},
[((kPx[7]("ctGtDcqfsGVWXDbYRXebVWAcRGeVtt",(0x67),6)))]={
Idle=((1083195517+0x179)-0x179),Idle2=(0x9*0x72c8146+0x7),Idle3=((1099492820+0x345)-0x345),
Walk=(0x12*0x39638be+0x7),Run=(0x4cabaecb6-0x48a2a5984),Jump=(0x40909e71-0x309),
Fall=((1083189019+0x9)-0x9),Swim=(0x12582eed*0x2+0x1be04c25),SwimIdle=(0x22*0x1e62372+0x1a),Climb=(0x9*0x72c7313+0x5),
},
[((kPx[7]("qczYDYcsYDYAetsteXcYWqqcbDWDzR",(0xd2),3)))]={
Idle=(0x2a2f4a50-0x92),Idle2=(0x1394ee94*0x2+0x30728fb),Idle3=((885508740+0x233)-0x233),
Walk=((707897309+0x278)-0x278),Run=(0x34bd63884-0x321a51c17),Jump=((707853694+0x232)-0x232),
Fall=(0x2a30a30f-0x33b),Swim=(0x2a31583d-0x1e2),SwimIdle=(0x4*0xa8c676a+0x3),Climb=(0x2a309340-0x1b8),
},
[((kPx[7]("zfXDVDWD",(0x7c),6)) .. (kPx[7]("XezqesDR",(0x7c),6)) .. (kPx[7]("DfXRAteR",(0x7c),6)) .. (kPx[7]("zAVzDWWV",(0x7c),6)) .. (kPx[7]("XtDt",(0x7c),6)))]={
Idle=(0x213729f9c-0x1de4d8fa6),Idle2=(0xb*0x4d4d71f+0x0),Idle3=(0xa*0x63ec121+0x5),
Walk=(0x176df108*0x2+0x6496899),Run=((891636393+0x12a)-0x12a),Jump=(0x6d9ca2842-0x6a4a50040),
Fall=(0x25*0x16fb3f6+0x1b),Swim=(0x35255ac8-0x356),SwimIdle=(0x2489ec5f8-0x213791110),Climb=(0x16*0x26a6751+0x13),
},
[((kPx[7]("AqWqbDGXceqbYtGVDWsesqVRXsDRRb",(0xa0),6)))]={
Idle=(0xfcac916*0x2+0xd2a7386),Idle2=(0x166004990-0x13940405e),Idle3=(0x34c7e4a2-0x3d),
Walk=(0x22*0x150f18c+0x5),Run=(0xe40592e*0x2+0x103f5a9e),Jump=(0xb*0x4117502+0x0),
Fall=(0x1a*0x1b89d83+0x4),Swim=((750784579+0x360)-0x360),SwimIdle=(0xdfc05cf8-0xb3004a60),Climb=(0x2cbfffa4-0x1a9),
},
[((kPx[7]("XAXAGRbzDVYWXsVesbDqebqVRbVYXR",(0x1c),2)))]={
Idle=((657595757+0x41)-0x41),Idle2=(0x1182f01d*0x2+0x42bd14d),Idle3=((885499184+0x383)-0x383),
Walk=(0x27317549-0x24d),Run=((657564596+0xb3)-0xb3),Jump=(0x273e87c2-0xd8),
Fall=((657600338+0x45)-0x45),Swim=(0x273193e70-0x24be7aa89),SwimIdle=(0xb962596*0x2+0x10053b3b),Climb=(0xad7a3*0x2+0x27281a87),
},
}
if kPx[6](kPx[10][6])~=539404022 then error(0xe442) end

QrGvC={
((kPx[7]("zqzqXsVbAYDXAAtGVWAGWcRYtVGYAD",(0xc3),2))),((kPx[7]("scXzVYbAzVzVqtztVqXzzsVGDAWRWX",(0xaa),4))),((kPx[7]("Yqbtfzbz",(0x9a),1)) .. (kPx[7]("seqRbGfY",(0x9a),1)) .. (kPx[7]("qVGqYzcc",(0x9a),1)) .. (kPx[7]("YXbXfAbz",(0x9a),1)) .. (kPx[7]("bzsq",(0x9a),1))),((kPx[7]("XGAtzfDAtRAqeftfAXVAtbAYRWczGD",(0xdb),4))),
((kPx[7]("XWfXGWqeYeGXeYteADeVWWAzDcWAWR",(0xf6),5))),((kPx[7]("cDqzsWffbGXbfeqYXWYsssqqYtsRsc",(0xc3),5))),((kPx[7]("VtVXDzAeetRRAcDeeW",(0x9d),5)) .. (kPx[7]("VtRAezAqVVDfAAVeVX",(0x9d),5))),((kPx[7]("WzsVGstAbGGbfzqzsYceqcstGVDDDs",(0x47),4))),
((kPx[7]("VbRbcXtqWDYsfWtebAcGYAXeYAbDDs",(0xd1),6))),((kPx[7]("eWWXzGVWcRcRRfcftXzAcbtYAWYzsD",(0xfb),4))),((kPx[7]("qbRAVcDRWszVet",(0xf9),2)) .. (kPx[7]("zYXtAXzXDfzttz",(0xf9),2)) .. (kPx[7]("ADADXqVXAbeeAt",(0xf9),2))),((kPx[7]("RzWeYfcfVcqRADYXDGRGWAzAfRRbYs",(0x3d),3))),
((kPx[7]("fqbWXtYGqzbeYRbcXfGGbqXsGesbYY",(0x4a),5))),((kPx[7]("tfYzqDfzqc",(0x59),4)) .. (kPx[7]("YRtbbWbzfs",(0x59),4)) .. (kPx[7]("bRYGfDbfYW",(0x59),4)) .. (kPx[7]("tfbWqV",(0x59),4))),((kPx[7]("sDbDRVeeXRzXecDzWfVRRDfAAqWAcX",(0x3e),6))),((kPx[7]("YWYWWzcAsRttYbqVfqsXbqGRXqqsYz",(0x5b),2))),
}
if kPx[6](kPx[10][1])~=781179222 then error(0xa758) end

Alh3={
Idle=(0xc6d3600*0x2+0x5697b8a),Idle2=(0x1c5faa1c9-0x1a7b6b922),Idle3=(0x4418c8f68-0x42348a7de),
Walk=(0x4*0x79104c8+0x2),Run=(0x9f97109*0x2+0xa510990),Jump=(0x1e43e37b-0x273),
Fall=(0x6eb94d8*0x2+0x106cc2f0),Swim=(0xc2ef648*0x2+0x5e64231),SwimIdle=((507784897+0x159)-0x159),Climb=(0xc52f2b8*0x2+0x59dfe1c),
}
u3xcA={
idle=((kPx[7]("DGAVzAtc",(0xaf),1))),walk=((kPx[7]("bfqVqDbX",(0x6f),6))),run=((kPx[7]("RfRfWV",(0x44),2))),jump=((kPx[7]("GzGsDWfs",(0xd7),3))),
fall=((kPx[7]("cRGcbtsV",(0x1d),1))),swim=((kPx[7]("GqftfGYY",(0xf5),1))),swimidle=((kPx[7]("DzqAXfXcVVDsDceA",(0x53),4))),climb=((kPx[7]("RYseftsbRe",(0xfa),3))),
}
CXro=nil
n8Y=nil
_vh2=function()
local DjIK=BAY.LocalPlayer and BAY.LocalPlayer.Character
local _mHueC=DjIK and DjIK:FindFirstChild(((kPx[7]("tfzVtWtXWzfsfq",(0xb9),1))))
if _mHueC~=CXro then
CXro=_mHueC
if(((957*1516+1)%54)==0x17)then end
n8Y=nil
end
if kPx[6](kPx[10][2])~=2395263414 then error(0xffef) end
return _mHueC
end
_vVf3X=function()
if(((335*3135+5)%73)==0x3)then end
local mwOk=BAY.LocalPlayer and BAY.LocalPlayer.Character
if kPx[6](kPx[10][3])~=1191412570 then error(0x24b0) end
local zXy=mwOk and mwOk:FindFirstChildOfClass(((kPx[7]("DsqzXeDVXGXqDceR",(0x50),4))))
return zXy and zXy:FindFirstChildOfClass(((kPx[7]("eeVRVRVGVARAAezc",(0x56),5)))),zXy
end
o5jQU=function()
local _ilmk,FsO=_vVf3X()
if(((2061*3724+6)%69)==0x8)then end
return FsO and FsO.RigType==Enum.HumanoidRigType.R6
end
if(((2051*2307+3)%57)==0x1b)then end

hYo=function(omAb,JuRG4)
local x5MUi,d04d={},omAb
if kPx[6](kPx[10][4])~=1624772393 then error(0x175b) end
while d04d and d04d~=JuRG4 do
table.insert(x5MUi,(0x7-0x6),d04d.Name)
d04d=d04d.Parent
end
return table.concat(x5MUi,((kPx[7]("fb",(0x3c),2))))
end
sASM=function(P9KoQ,_gHnq)
local I43=P9KoQ
if(((2064*3129+5)%75)==0x29)then end
for _rT62 in string.gmatch(_gHnq,((kPx[7]("YWfYsDcfGV",(0xfb),2))))do
I43=I43 and I43:FindFirstChild(_rT62)
if not I43 then return nil end
end
if(((3278*2490+6)%94)>=0x5e)then end
return I43
end
if kPx[6](kPx[10][5])~=1208147624 then error(0x9c4f) end

A7D=function()
if(((2042*2491+3)%74)==0x15)then end
if n8Y then return((1<2))end
if kPx[6](kPx[10][6])~=539404022 then error(0x39ff) end
local XC5V=_vh2()
if kPx[6](kPx[10][1])~=781179222 then error(0x760a) end
if not XC5V then return((2<1))end
n8Y={}
for m1WH,_Jn8 in ipairs(XC5V:GetDescendants())do
if _Jn8:IsA(((kPx[7]("cftDtGtYfstqfqfbcR",(0xd5),4))))then
n8Y[hYo(_Jn8,XC5V)]=_Jn8.AnimationId
end
end
if kPx[6](kPx[10][2])~=2395263414 then error(0x3f27) end
return((not(0x1==0x0)))
end
TMXKA=function()
if(((1054*1740+5)%51)>=0x33)then end
if not n8Y then return(((1+1)==0x1))end
if(((3994*2425+5)%14)>=0xe)then end
local HuQ=_vh2()
if not HuQ then return(((0x1-0x1)==0x2))end
for _OVkjV,_Zvn in pairs(n8Y)do
local GCSE=sASM(HuQ,_OVkjV)
if GCSE and GCSE:IsA(((kPx[7]("eWesVcVARXRGzAzttY",(0x3c),2))))then
pcall(function()GCSE.AnimationId=_Zvn end)
end
end
if(((3828*3241+1)%26)==0x4)then end
return((0x0==0x0))
end
if kPx[6](kPx[10][3])~=1191412570 then error(0xc1c5) end

_nHf5q=function(_M2sKC,oTtTy)
if(((746*2723+5)%18)==0xe)then end
local _LQOd=_M2sKC.Parent
if(((343*215+1)%67)==0x41)then end
while _LQOd and _LQOd~=oTtTy do
local _I6kq=u3xcA[string.lower(_LQOd.Name)]
if(((1864*671+2)%17)==0xf)then end
if _I6kq then
if _I6kq==((kPx[7]("XAbXbsqf",(0x3a),4)))then
if string.find(_M2sKC.Name,((kPx[7]("WcWe",(0x64),2))))then return((kPx[7]("WtzAtfWVsc",(0xc4),1)))end
if string.find(_M2sKC.Name,((kPx[7]("sGsX",(0xfa),1))))then return((kPx[7]("GXfRfRcVYz",(0xfb),2)))end
end
if kPx[6](kPx[10][4])~=1624772393 then error(0x8adb) end
return _I6kq
end
if(((3741*3287+1)%19)>=0x13)then end
_LQOd=_LQOd.Parent
end
if kPx[6](kPx[10][5])~=1208147624 then error(0x1b14) end
return nil
end
if kPx[6](kPx[10][6])~=539404022 then error(0xc9f5) end

QQNYn=function(dVRN,pJJ)
if(((2794*1814+6)%30)==0x8)then end
for dj0Px,vvv in ipairs(dVRN:GetDescendants())do
if vvv:IsA(((kPx[7]("XtbbbcsDsYbRsbsqXD",(0xa3),5))))then pJJ(vvv)end
end
end
jhh=function()
local _KTA=_vVf3X()
if not _KTA then return end
if(((2689*1997+3)%64)>=0x40)then end
for sn3P,_P2tCa in ipairs(_KTA:GetPlayingAnimationTracks())do
pcall(function()_P2tCa:Stop((0x254-0x254))end)
end
end
if kPx[6](kPx[10][1])~=781179222 then error(0x67e5) end

xFAhx=function(_Tfj)
local jk4N={}
local _uTX=_vVf3X()
if not _uTX then
for _WY6,v5b in ipairs(_Tfj)do jk4N[v5b]=(((0x1+0x0)==0x1))end
return jk4N,#_Tfj
end
if kPx[6](kPx[10][2])~=2395263414 then error(0xf312) end
local g5X={}
for bB0,L2g in ipairs(_Tfj)do
local F7bMj=Instance.new(((kPx[7]("zWeqVfVcRGVsRsRYze",(0x83),4))))
F7bMj.AnimationId=(kPx[9])({12,1,5,1,16},{((kPx[7]("YAYsYfcActcRGcGVGcsVYVsXsW",(0xc0),2)))},L2g)
g5X[#g5X+(0xa0-0x9f)]=F7bMj
end
if(((2748*2449+2)%64)==0xe)then end
for gIj,KqNE in ipairs(g5X)do
pcall(function()_DjzcC:PreloadAsync({KqNE})end)
end
local _iU5gk=(0x77-0x77)
if kPx[6](kPx[10][3])~=1191412570 then error(0xdcdf) end
for _vyP,VdNT in ipairs(g5X)do
local Nlo,YjJCT=pcall(function()return _uTX:LoadAnimation(VdNT)end)
local kig=((not(0x0==0x0)))
if kPx[6](kPx[10][4])~=1624772393 then error(0x2183) end
if Nlo and YjJCT then
for _dJQgh=(0x7-0x6),(0xf0-0xe6)do
if YjJCT.Length>(0x8c-0x8c)then kig=((0x0==0x0))break end
task.wait((0.05+0x1-0x1))
end
pcall(function()YjJCT:Stop(((0+0x9e)-0x9e))end)
pcall(function()YjJCT:Destroy()end)
end
if(((2995*3885+4)%27)==0x10)then end
jk4N[_Tfj[_vyP]]=kig
if(((2942*3535+1)%93)>=0x5d)then end
if kig then _iU5gk=(kPx[9])({5,1,12,1,4},{(0x45-0x44)},_iU5gk)end
if kPx[6](kPx[10][5])~=1208147624 then error(0x5e37) end
pcall(function()VdNT:Destroy()end)
end
return jk4N,_iU5gk
end
if(((2963*3140+4)%77)==0x9)then end

cHdZs=function(_QiD)
if(((3937*3571+3)%31)==0x1d)then end
local _Ev83m,_sitx={},{}
if kPx[6](kPx[10][6])~=539404022 then error(0xb153) end
for _k7NXs,_sZkxv in pairs(_QiD)do
if _sZkxv and not _sitx[_sZkxv]then
_sitx[_sZkxv]=(((0x1+0x0)==0x1))
_Ev83m[#_Ev83m+(0x257-0x256)]=_sZkxv
end
end
local KomK,_JJUhB=xFAhx(_Ev83m)
return KomK,_JJUhB,#_Ev83m
end
_tTq=function(_FVu,HTOP3)
if kPx[6](kPx[10][1])~=781179222 then error(0x2420) end
local Rz7ft=_vh2()
if not Rz7ft or not _FVu then return((0x0==0x1)),(0x0-0x0),(0xb5-0xb5)end
if kPx[6](kPx[10][2])~=2395263414 then error(0x99b3) end
local wFTD,QCGwA=(0xa6-0xa6),((0+0xde)-0xde)
QQNYn(Rz7ft,function(Zqyn)
local kg4K=_nHf5q(Zqyn,Rz7ft)
local ryyV=kg4K and _FVu[kg4K]
if ryyV then
local _rZG=HTOP3 and HTOP3[ryyV]
if _rZG==nil then
local VOo7,uIDsB=xFAhx({ryyV})
_rZG=VOo7[ryyV]
end
if _rZG then
local DjW4=pcall(function()Zqyn.AnimationId=(kPx[9])({12,1,5,1,16},{((kPx[7]("cXGWGVtXfetbcRfscRGscsYcYD",(0xd6),2)))},ryyV)end)
if DjW4 then wFTD=(kPx[9])({5,1,12,1,4},{(0x284-0x283)},wFTD)else QCGwA=(kPx[9])({5,1,12,1,4},{((1+0x57)-0x57)},QCGwA)end
else
QCGwA=(kPx[9])({5,1,12,1,4},{(0x29e-0x29d)},QCGwA)
end
end
end)
return(((0x1+0x0)==0x1)),wFTD,QCGwA
end
r0p=function()
if kPx[6](kPx[10][3])~=1191412570 then error(0xf439) end
jhh()
if kPx[6](kPx[10][4])~=1624772393 then error(0xff00) end
local jTt=_vh2()
if jTt and jTt:IsA(((kPx[7]("DDtzDcqsseeWeczsYeXt",(0x2c),3))))then
pcall(function()jTt.Disabled=(((2-1)==0x1))end)
task.wait((0.15+0x1-0x1))
pcall(function()jTt.Disabled=(((0x1-0x1)==0x2))end)
end
local _B7JG=_vVf3X()
if(((1507*1150+6)%27)==0x1a)then end
if not _B7JG then return(((0x1+0x0)==0x1))end
if(((3459*2611+6)%61)==0x17)then end
for Y6fI=(0xaf-0xae),(0x248-0x23a)do
for G3uRY,_i3EU in ipairs(_B7JG:GetPlayingAnimationTracks())do
if _i3EU.IsPlaying and _i3EU.Length>((0+0x21b)-0x21b)then return((not(0x1==0x0)))end
end
task.wait((0.1*1.0))
end
if kPx[6](kPx[10][5])~=1208147624 then error(0x7132) end
return(((1+1)==0x1))
end
_ahO4=function()
TMXKA()
jhh()
if(((3101*138+1)%88)==0x52)then end
local SP5=_vh2()
if SP5 and SP5:IsA(((kPx[7]("RseGDYeDVeDseqDDeWet",(0xbf),5))))then
pcall(function()SP5.Disabled=((not(0x1==0x0)))end)
if(((34*2398+4)%47)==0x1a)then end
task.wait((0.15*1.0))
pcall(function()SP5.Disabled=((not(0x0==0x0)))end)
end
end
iMMQt=function(_pKa)
if(((2338*2739+4)%34)>=0x22)then end
t5FYj:Notify({Title=((kPx[7]("sWXXfqbVzYqAYqWARf",(0x99),3))),Content=_pKa,Icon=((kPx[7]("Xq",(0x3b),5))),Duration=(0x3*0x2+0x0)})
end
_PG3r=QrGvC[(0x27c-0x27b)]
Umzga=_UOv4i:Tab({
Title=((kPx[7]("fRcRXAbzYWeVbsstVY",(0xb1),6))),
Icon=((kPx[7]("cRcGGbGA",(0x4),4))),
})
if kPx[6](kPx[10][6])~=539404022 then error(0x3bb4) end

Umzga:Dropdown({
Title=((kPx[7]("eXtRtcDYWezqDeWYtWRszsWqRtzRzc",(0x83),5))),
Desc=((kPx[7]("WtzttcWVWqfsstRXWRAfAA",(0xbd),1)) .. (kPx[7]("GRceXqfzGceRtRWeVfzsRW",(0xbd),1))),
Values=QrGvC,
Value=_PG3r,
Callback=function(RL7)
_PG3r=RL7
end,
})
Umzga:Button({
Title=((kPx[7]("GXbXDGYsezDAsbVbezbGRVeDqYzcAA",(0x90),4))),
Desc="",
Callback=function()
if o5jQU()then
iMMQt(((kPx[7]("tcGWbAffqcqGcWqcbtWYRqAXtGYtXbetsW",(0x5a),4)) .. (kPx[7]("bAYetcYeqWcVsqqcGDXAbtYDeDXtYbeAXR",(0x5a),4)) .. (kPx[7]("tcbtqRffqRsbcWqbbtGADzeztGzbtRtzYX",(0x5a),4)) .. (kPx[7]("GVbYfRYWsDfXsAsqcqssDcGWbqeW",(0x5a),4))))
return
end
if not A7D()then iMMQt(((kPx[7]("tAAeVsAccARX",(0xd3),2)) .. (kPx[7]("tDWVVfWtcWzD",(0xd3),2)) .. (kPx[7]("tqWXVcWAcARb",(0xd3),2)) .. (kPx[7]("GecsGtGcbbDA",(0xd3),2)) .. (kPx[7]("YcYe",(0xd3),2))));return end
local h9Kj,nDrS,U2Ys1=cHdZs(_A6Q[_PG3r])
if nDrS==(0x132-0x132)then
iMMQt(((kPx[7]("VVYDceWX",(0xa1),2)))..U2Ys1..((kPx[7]("WAGWbtqGYzezXYseecXtcttRtbGWqWRzVbXAVVAeDzWAWWeVzAzGVefzfVRecWtfRsGtftzXGX",(0x81),4)) .. (kPx[7]("qAGVbVbtYAqWeWszXRVssfDDRAqeezeqXeeYzVXqAbWbDqWGAqebtbWzVGfVWDRsWbcbzGGAGe",(0x81),4))))
return
end
local Ash,mlZk3,_l82nY=_tTq(_A6Q[_PG3r],h9Kj)
if mlZk3==(0x336-0x336)then _ahO4();return end
if not r0p()then
_ahO4()
iMMQt(((kPx[7]("VXWDeAAAttVGWXfVzDtecXARccYqWGsbsetqsGsDcRXVXtGcqbDfYseWXtbR",(0x40),2)) .. (kPx[7]("RVWDezAGtXVYtfcDzDtsGYAAGtfbWcYfsVtXsRqfczbWDDGWqRqAYqeqXAsc",(0x40),2))))
return
end
t5FYj:Notify({
Title=((kPx[7]("YDqDDYYbeADWsbRDVbbbRbVb",(0x91),4))),
Content=_PG3r..((kPx[7]("GcRGVXfYAszAGzADfbsc",(0x1d),6)))..nDrS..((kPx[7]("zc",(0x4b),5)))..U2Ys1..((kPx[7]("RctAYe",(0x35),6)))
..(_l82nY>(0x354-0x354)and(((kPx[7]("ARDARGAYDteqzVefVRfe",(0xa0),5))).._l82nY..((kPx[7]("VtWfWeRsDt",(0xd1),2)) .. (kPx[7]("AsfRRzcRWX",(0xd1),2)) .. (kPx[7]("feVbtefszD",(0xd1),2)) .. (kPx[7]("tWAsRstX",(0xd1),2))))or""),
Icon=((kPx[7]("bzVbfVDYtD",(0xb9),3))),
Duration=(0x4*0x1+0x0),
})
end,
})
if(((1040*849+2)%18)==0x11)then end

Umzga:Button({
Title=((kPx[7]("cYqAGYcRDe",(0xdc),6)) .. (kPx[7]("bXcfszXYGf",(0xdc),6)) .. (kPx[7]("cXfGqqYWsc",(0xdc),6)) .. (kPx[7]("fRqAszGWDV",(0xdc),6)) .. (kPx[7]("GD",(0xdc),6))),
Desc=((kPx[7]("AfeVRVzVVGRqtf",(0x26),5)) .. (kPx[7]("RfRbfGXAsYsRXV",(0x26),5)) .. (kPx[7]("bXbAfGzVDGRctf",(0x26),5)) .. (kPx[7]("VWezzResRszcRD",(0x26),5)) .. (kPx[7]("ezzfVDDXzRRAVA",(0x26),5))),
Callback=function()
local XHT8Q=_vh2()
if not XHT8Q then iMMQt(((kPx[7]("fAqVbzcGbcDfYVeeqbsfXARebY",(0x37),2)) .. (kPx[7]("DfDDeGeAVDVVAWtqVeeVssDfRf",(0x37),2))));return end
if not TMXKA()then
A7D()
_tTq(Alh3,nil)
end
r0p()
t5FYj:Notify({Title=((kPx[7]("RzAzcqWzzsYGfXcbbz",(0x8),6))),Content=((kPx[7]("zYVqeDcRsDsAYesbcVsGYzGfqRtAWc",(0x50),1))),Icon=((kPx[7]("zczcAeAfAA",(0xa8),4))),Duration=(0x1b1-0x1ae)})
end,
})
if(((3602*3892+1)%54)>=0x36)then end

Umzga:Button({
Title=((kPx[7]("qqtWAeDbzqWqAARtDctqRR",(0xe7),1)) .. (kPx[7]("GDeYtYzsRDAqDWAAVXeR",(0xe7),1))),
Desc=((kPx[7]("RcWGzDAXDVVztzRb",(0x13),1)) .. (kPx[7]("WcRtzzVzzsDGRcWs",(0x13),1)) .. (kPx[7]("tfzDVbReectGVcDq",(0x13),1)) .. (kPx[7]("RfzfzeAbVeRWtWeD",(0x13),1)) .. (kPx[7]("WzRtzcRb",(0x13),1))),
Callback=function()
local nyxod=_vh2()
if not nyxod then iMMQt(((kPx[7]("eWqtcXsYqqXcqVsRsR",(0x52),3)) .. (kPx[7]("AAsWYXRfXbRcVDVeVR",(0x52),3)) .. (kPx[7]("RcfWDAYRVeqXzXGX",(0x52),3))));return end
A7D()
QQNYn(nyxod,function(IYVDj)
pcall(function()IYVDj.AnimationId=""end)
end)
jhh()
if nyxod:IsA(((kPx[7]("qYXbXsqtVWDYVcVtRezD",(0x49),1))))then
pcall(function()nyxod.Disabled=((not(0x1==0x0)))end)
end
t5FYj:Notify({Title=((kPx[7]("fbbVbDYGbzXcYXsGXz",(0xca),5))),Content=((kPx[7]("bsYWfzsRcVfqstcA",(0x64),5)) .. (kPx[7]("csbWYGcDsbGcGtXG",(0x64),5)) .. (kPx[7]("fRfRscfscRssYYYY",(0x64),5))),Icon=((kPx[7]("WYWbWtcsct",(0x7a),5))),Duration=((3+0x122)-0x122)})
end,
})
if(((3727*2482+3)%81)==0x8)then end

Umzga:Button({
Title=((kPx[7]("GesXfRscqqcGXYbfGqeYXXsR",(0x4f),2)) .. (kPx[7]("YAqRfzscqzcfbtXqGXeWeWsz",(0x4f),2))),
Desc="",
Callback=function()
local _UnfK,WDoLo,sQxh=cHdZs(_A6Q[_PG3r])
if WDoLo==sQxh then
t5FYj:Notify({Title=((kPx[7]("DWWYbczRYAWbYXfDsefYWbzA",(0xd4),3))),Content=(kPx[9])({5,1,12,1,5,2,12,2,5,3,12,3,16,16,16,16,16},{((kPx[7]("YzbXeY",(0xcb),6))),((kPx[7]("qR",(0x43),6))),((kPx[7]("zsDRefccVzGbqVqceVWXeG",(0xe7),3)) .. (kPx[7]("XcYDfqDXWAWYGtYfszRYYD",(0xe7),3)) .. (kPx[7]("WGfqbDbsbtRbtVsGzW",(0xe7),3)))},_PG3r,WDoLo,sQxh),Icon=((kPx[7]("ADADAfAXAs",(0xaf),4))),Duration=(0x13e-0x139)})
elseif WDoLo==(0x0-0x0)then
t5FYj:Notify({Title=((kPx[7]("czssqsfXbRqffAXRbWYebsse",(0xc5),5))),Content=(kPx[9])({5,1,12,1,5,2,12,2,16,16,16},{((kPx[7]("bWDqRAGzGG",(0xc1),4))),((kPx[7]("VVbDbcDsfcseVWtqRcDsAtcq",(0x63),3)) .. (kPx[7]("GDRDXGAXWczDDAzqzYDXAtcW",(0x63),3)) .. (kPx[7]("cGsbccsDDAzqsGtbttDA",(0x63),3)))},_PG3r,sQxh),Icon=((kPx[7]("qA",(0x8a),6))),Duration=(0x3*0x2+0x1)})
else
t5FYj:Notify({Title=((kPx[7]("cDcXzfGcfqAqYXcstVbXsRft",(0x8b),2))),Content=(kPx[9])({5,1,12,1,5,2,12,2,5,3,12,3,16,16,16,16,16},{((kPx[7]("WsGzsY",(0x57),4))),((kPx[7]("Yb",(0x35),5))),((kPx[7]("WfGfDRqfYtetDWsRXRXfsYDRRfqzezRXXe",(0x84),4)) .. (kPx[7]("XzqAGsDDqWYbqGeesfVqeDbGRGVeqWesVA",(0x84),4)) .. (kPx[7]("GDsqDYYVetqYsVqqetbDRDetqDDsRV",(0x84),4)))},_PG3r,WDoLo,sQxh),Icon=((kPx[7]("sssGXDqYeD",(0x43),1))),Duration=(0x2*0x2+0x2)})
end
end,
})
if kPx[6](kPx[10][1])~=781179222 then error(0xd369) end

FmFo=((kPx[7]("XfWetRtftXqVqYWsqAbcfqfz",(0xe5),3)))
_ukt={
{Key=((kPx[7]("YXctcsff",(0x3),5))),Title=((kPx[7]("AYzAzVzqcfbfDzzVqWRAes",(0xa0),4)))},
{Key=((kPx[7]("WtzszWzs",(0x66),5))),Title=((kPx[7]("bsDtWXWzAbYWqRDX",(0x85),3)))},
{Key=((kPx[7]("AWtzcD",(0x7c),5))),Title=((kPx[7]("XbbXqYRqtYYebs",(0x4b),4)))},
{Key=((kPx[7]("tbfRcztV",(0xcf),6))),Title=((kPx[7]("eWXDXbXXAzcestbD",(0x5c),4)))},
{Key=((kPx[7]("GYfeYXGG",(0x5),1))),Title=((kPx[7]("bYsAYXszeAAVGXft",(0x1d),4)))},
{Key=((kPx[7]("tWAtWGWY",(0xc5),4))),Title=((kPx[7]("GsscRRtGzARfYqbe",(0x1b),3)))},
{Key=((kPx[7]("DGeqVRVXDX",(0x2b),6))),Title=((kPx[7]("WXzYARAzWzGYqczbVq",(0xae),4)))},
}
a9Y={FmFo}
if kPx[6](kPx[10][2])~=2395263414 then error(0xf154) end
for BGV,VHo in ipairs(QrGvC)do
a9Y[#a9Y+(0x8c-0x8b)]=VHo
end
if kPx[6](kPx[10][3])~=1191412570 then error(0xb694) end

yFfts={}
if(((3190*3758+6)%45)==0x2a)then end
for _OKhQe,yJ7D in ipairs(_ukt)do
yFfts[yJ7D.Key]=FmFo
end
if kPx[6](kPx[10][4])~=1624772393 then error(0xf72d) end

Ngmx=Umzga:Section({
Title=((kPx[7]("tzeqRstWRqetWqRqDbWcbXXtcssbsf",(0xb0),5))),
Opened=((not(0x1==0x0))),
})
for _vqa24,Y7tZp in ipairs(_ukt)do
local xkzD=Y7tZp.Key
if kPx[6](kPx[10][5])~=1208147624 then error(0x3a21) end
Ngmx:Dropdown({
Title=Y7tZp.Title,
Desc=((kPx[7]("eVWtzfRtzfeGzeRVReWAsfsWYRqeqzbeGbYVqcYbWX",(0xfb),1)) .. (kPx[7]("eRAtWVRtAteqzsDXVAWWsbsVYqszqcbRYRGeqffstW",(0xfb),1))),
Values=a9Y,
Value=FmFo,
Callback=function(pHpx)
yFfts[xkzD]=pHpx
end,
})
end
Ngmx:Button({
Title=((kPx[7]("cAbtXqfDXD",(0xc6),5)) .. (kPx[7]("bffAqbsbfe",(0xc6),5)) .. (kPx[7]("bqXtfqbqqb",(0xc6),5)) .. (kPx[7]("ccqfqtfDbc",(0xc6),5)) .. (kPx[7]("bq",(0xc6),5))),
Desc=((kPx[7]("GzDRWWebsYteAAbVRfWcXfqRfDeszGtRGbzcVDqbXs",(0x6d),3)) .. (kPx[7]("fzRVcWesWctezWDDefcfVYbRYDVXWGqcbWbAXDfsqs",(0x6d),3)) .. (kPx[7]("cWYDeWbbsYtebzYVDfYYcfqRGDqsfGfYVWeARDqqWs",(0x6d),3))),
Callback=function()
if o5jQU()then
iMMQt(((kPx[7]("VcAWfARfcccGzWccfteYqqDXVGWtGbsttW",(0xa),4)) .. (kPx[7]("fAWeVcWecWzVtqccADGAftWDsDGtWbsAGR",(0xa),4)) .. (kPx[7]("VcftcRRfcRtbzWcbftAAYzszVGXbVRVz",(0xa),4))))
return
end
if not A7D()then iMMQt(((kPx[7]("RzzWtVVbtqzqVARADGAXeRVRzW",(0x95),5)) .. (kPx[7]("AYtbVYARzVqRfebRbRbGbAsAsY",(0x95),5)) .. (kPx[7]("RbtRzDVsteteVfDGDcAXDYRW",(0x95),5))));return end
local xTu,_kGcjA={},(0x0-0x0)
for _bdtMb,IK78 in ipairs(_ukt)do
local Ha6a=yFfts[IK78.Key]
local PrK2Y=_A6Q[Ha6a]
if PrK2Y then
xTu[IK78.Key]=PrK2Y[IK78.Key]
_kGcjA=(kPx[9])({5,1,12,1,4},{(0x19-0x18)},_kGcjA)
else
xTu[IK78.Key]=Alh3[IK78.Key]
end
end
xTu.Idle2=xTu.Idle
xTu.Idle3=xTu.Idle
xTu.SwimIdle=xTu.Swim
local AMh,jcG=cHdZs(xTu)
if jcG==(0x277-0x277)then
iMMQt(((kPx[7]("DRWAtRDXtbtcVVfVWcVXftWAzDfqftzqfscGAbcDcAWssX",(0xe5),4)) .. (kPx[7]("AGDcWqADeztXAXVtfttWRRWRWfzWttGtAAfzYbAccesWtV",(0xe5),4)) .. (kPx[7]("RVRsDXRcWDestYfYVsfftsRYcYfVzfGDtqAGfYYYWfsRYX",(0xe5),4))))
return
end
local dWj9,_QUH,X5e=_tTq(xTu,AMh)
if _QUH==((0+0x2b8)-0x2b8)then _ahO4();return end
if not r0p()then
_ahO4()
iMMQt(((kPx[7]("RGRDDRWVWtecAbtfVsfWWtzR",(0xd0),2)) .. (kPx[7]("RRzWDzRAWRetAbfVVqcefAzV",(0xd0),2)) .. (kPx[7]("VcVYDzWzRYDXzttfVbWbfXzV",(0xd0),2)) .. (kPx[7]("zeVtDRAVAsecAbfVVqtDcGzD",(0xd0),2)) .. (kPx[7]("VDzqDVzfWbecWWtqVqWGcczR",(0xd0),2))))
return
end
t5FYj:Notify({
Title=((kPx[7]("fRtfbzfGYcqbsRbeDfbGXVVAbzbAzV",(0x9e),6))),
Content=_kGcjA..((kPx[7]("AGcRssbYfY",(0x41),5)) .. (kPx[7]("XDbXcDssXV",(0x41),5)) .. (kPx[7]("cVXDbqczsD",(0x41),5)) .. (kPx[7]("qDcRsbXf",(0x41),5)))
..(X5e>(0x61-0x61)and(((kPx[7]("sDXfVbbWDseAqAeRADYs",(0xab),4)))..X5e..((kPx[7]("estGADqeXRqYbD",(0x2d),3)) .. (kPx[7]("cGtYAtRAfVAbfs",(0x2d),3)) .. (kPx[7]("btcDRWVXtG",(0x2d),3))))or((kPx[7]("bfeDzAXeAWRfXsWtztDbWAAXebtRfA",(0xc3),4)))),
Icon=((kPx[7]("WbWqtcfAfc",(0xd1),6))),
Duration=(0x1eb-0x1e7),
})
end,
})
if kPx[6](kPx[10][6])~=539404022 then error(0xc5c2) end

HimUl=game:GetService(((kPx[7]("sVsGsWqRbzqfbA",(0x72),6))))
if kPx[6](kPx[10][1])~=781179222 then error(0x10be) end

_rrAH=HimUl.LocalPlayer
KJO=((kPx[7]("bcqbeVDfVVRsVW",(0x5d),1)) .. (kPx[7]("qtqcefeGDzVWDV",(0x5d),1)) .. (kPx[7]("XRqqeqDbeAVt",(0x5d),1)))
if(((1130*2108+1)%65)==0x40)then end

_OSe8y=((kPx[7]("WfXsYDqAWfAcbADDAfsbVDGzecDsVeGz",(0x7c),3)) .. (kPx[7]("RffssAfztcWbeeRAAfYsDeczXbYsAeGz",(0x7c),3)) .. (kPx[7]("fsteXAsbzbYeYAscWqVDsAscRbVDcA",(0x7c),3)))
end
local _ru2,Fvb5w,xQBkK,tKAj,_biQ,g52,amr,l8Q,_KNyby,_gQq,gbf,_dile,_ypm,_ufo,_nVVOK,_JKEgV,QAKm,tqN0N,oe93d,_dvUG1
do
local duMOg,BHEc,vLI,Dcad,oSSJ,rIO,g3gUx,_w8P,QsYL,_s93,I07aT,UAL,ehwN,_xJas,_lCKy,xWQss,Jmzk,T5qt,_FWqY,RUfE,XrRjE,sp99,L188,Metk,_VaeQ,_cxW,_KE5X,G2XPO,_Zji,KXlp,h2r,v0wys,KAh,_q3HQ,_ohf,_lbSs,_a3vKe,JOx,uqCF,_fgQ,vgVqo,uWg,fBBxH,Ibd,_gVaA,_rwL1T,_gENWK,aud,_l3y,_cKfRH,coh,WjG7,VbK,BaX,_NTBh,_vrtUR,_W1XPW,_uja,_bp2,pUhDX,Bii,Qg3O,jKJ,v0T9,GYA7,oXpe9,gzb,TCk,_YVcJ,nuQkM,_Vuq,AsuE4,_ve8,_Jj3i,gAtwo,qYsUk,AzVt,vgx7f,qcyN,OcgUb,_aAuCu,u9f,SnNGP,dP90,_r3VD,_Jw2oR,_U99M3,hHw,_Hq1bG,ZsAq
duMOg={
RangeMultiplier=(0x31f-0x31e),
SizeMultiplier=((1+0x2e0)-0x2e0),
}
if(((2549*3116+1)%86)>=0x56)then end

BHEc={}
vLI={}
if(((2350*1375+2)%87)>=0x57)then end

Dcad=((kPx[7]("fVYDetDeVscfqqRsDbXYbYzq",(0xdf),3)))
oSSJ=function(qUuj,MF7r6)
if(((3812*1723+5)%90)>=0x5a)then end
if MF7r6==(0x164-0x163)then return qUuj end
if typeof(qUuj)==((kPx[7]("VVRsVYVeVAzX",(0xd8),5)))then
return(kPx[9])({5,1,5,2,7},{},qUuj,MF7r6)
end
local KvZD={}
if kPx[6](kPx[10][2])~=2395263414 then error(0xef19) end
for _Wwx,jxgmV in ipairs(qUuj.Keypoints)do
table.insert(KvZD,NumberSequenceKeypoint.new(jxgmV.Time,jxgmV.Value*MF7r6))
end
if(((2199*871+2)%65)==0x2c)then end
return NumberSequence.new(KvZD)
end
if kPx[6](kPx[10][3])~=1191412570 then error(0x5b3d) end

rIO=function(QYLMB,eN4F)
if(((2319*3317+3)%32)>=0x20)then end
local QdaL=Instance.new(((kPx[7]("WfscGftfecDctYVcDcVcXcXfVfzcGG",(0x50),3))))
QdaL.Texture=eN4F.Texture or _OSe8y
QdaL.Color=eN4F.Color or ColorSequence.new(Color3.new((0xd3-0xd2),(0xbc-0xbb),(0x16-0x15)))
if kPx[6](kPx[10][4])~=1624772393 then error(0x73fc) end
QdaL.Size=oSSJ(eN4F.Size or NumberSequence.new((0x36f-0x36e)),duMOg.SizeMultiplier)
QdaL.Transparency=eN4F.Transparency or NumberSequence.new((0x0-0x0))
if kPx[6](kPx[10][5])~=1208147624 then error(0x8943) end
QdaL.Lifetime=eN4F.Lifetime or NumberRange.new(((1+0x33e)-0x33e),((2+0x118)-0x118))
QdaL.Rate=eN4F.Rate or(0xc1-0xa3)
if(((2734*4074+4)%63)==0x28)then end
QdaL.Speed=eN4F.Speed or NumberRange.new((0x17-0x16),((3+0xc6)-0xc6))
local _uy87=eN4F.SpreadAngle or Vector2.new((0x143-0x8f),((180+0x27e)-0x27e))
local yc54=duMOg.RangeMultiplier
if(((4089*41+1)%24)==0x0)then end
QdaL.SpreadAngle=Vector2.new(
math.clamp(_uy87.X*yc54,((0+0xfb)-0xfb),(0x3d3-0x26b)),
math.clamp(_uy87.Y*yc54,(0x236-0x236),(0x1d88-0x1c20))
)
if(((514*2366+2)%55)>=0x37)then end
QdaL.Rotation=eN4F.Rotation or NumberRange.new((0x309-0x309),(0x1c20-0x1ab8))
if kPx[6](kPx[10][6])~=539404022 then error(0x8c12) end
QdaL.RotSpeed=eN4F.RotSpeed or NumberRange.new(-(0x17*0x2+0x2c),((90+0x279)-0x279))
if(((3480*1726+3)%68)==0x41)then end
QdaL.Acceleration=eN4F.Acceleration or Vector3.new(((0+0xbd)-0xbd),(0x5a-0x57),(0x12-0x12))
QdaL.Drag=eN4F.Drag or(0x32c-0x32a)
if(((755*2831+6)%53)==0xb)then end
QdaL.LightEmission=eN4F.LightEmission or((1+0x122)-0x122)
QdaL.LightInfluence=eN4F.LightInfluence or(0x13c-0x13c)
if kPx[6](kPx[10][1])~=781179222 then error(0x557d) end
QdaL.EmissionDirection=eN4F.EmissionDirection or Enum.NormalId.Top
if kPx[6](kPx[10][2])~=2395263414 then error(0xca8f) end
QdaL.ZOffset=(0.2+0x0)
QdaL.Parent=QYLMB
if kPx[6](kPx[10][3])~=1191412570 then error(0xad36) end
return QdaL
end
g3gUx=function(_pmr,_DUfJ,Vd3,_D5pQ)
local I2j=Instance.new(((kPx[7]("XXsbXsqWDXVVDfRRVXzq",(0x43),1))))
I2j.Color=_DUfJ
I2j.Range=math.clamp((Vd3 or(0xc*0x1+0x0))*duMOg.RangeMultiplier,(0.1+0x1-0x1),(0x2a5-0x269))
I2j.Brightness=_D5pQ or(0x1e-0x1c)
I2j.Shadows=((2<1))
I2j.Parent=_pmr
if kPx[6](kPx[10][4])~=1624772393 then error(0x90bf) end
return I2j
end
_w8P=function(CX8QU,WGH,BzVu,ncg,_Zb19)
if kPx[6](kPx[10][5])~=1208147624 then error(0xa661) end
local Q7p1q=Instance.new(((kPx[7]("GcYsszscsbbfqDqADb",(0xa3),2))))
Q7p1q.Adornee=CX8QU
Q7p1q.FillColor=BzVu
Q7p1q.OutlineColor=ncg or BzVu
Q7p1q.FillTransparency=_Zb19 or(0.5*1.0)
Q7p1q.OutlineTransparency=(0x69-0x69)
Q7p1q.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
Q7p1q.Parent=WGH
if(((3393*1557+1)%22)==0x4)then end
return Q7p1q
end
QsYL=function()
if kPx[6](kPx[10][6])~=539404022 then error(0x1da6) end
return ColorSequence.new({
ColorSequenceKeypoint.new((0.0+0x0),Color3.fromRGB((0x4c*0x2+0x67),(0xd*0x4+0x8),((60+0x12e)-0x12e))),
ColorSequenceKeypoint.new((0.2+0x0),Color3.fromRGB((0x13ec-0x12ed),(0x27*0x4+0x18),(0x30f-0x30f))),
ColorSequenceKeypoint.new((0.4*1.0),Color3.fromRGB((0x63*0x2+0x39),(0x3c*0x2+0x87),(0x8ac-0x870))),
ColorSequenceKeypoint.new((0.6*1.0),Color3.fromRGB((0x23*0x1+0x19),((255+0x29f)-0x29f),(0xe88-0xe10))),
ColorSequenceKeypoint.new((0.8+0x0),Color3.fromRGB(((60+0x382)-0x382),((180+0xc0)-0xc0),(0x3b3-0x2b4))),
ColorSequenceKeypoint.new((1.0+0x1-0x1),Color3.fromRGB((0x1c*0x2+0x90),(0x16*0x2+0x24),(0x11*0xf+0x0))),
})
end
_s93={}
I07aT=function(_o9DzN,TjzFa)
if kPx[6](kPx[10][1])~=781179222 then error(0x3b63) end
TjzFa=TjzFa or{}
return function(lr2RK)
rIO(lr2RK,{
Color=ColorSequence.new(_o9DzN),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x114)-0x114),TjzFa.Size or(0.8+0x1-0x1)),
NumberSequenceKeypoint.new((0x18-0x17),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x172-0x172),TjzFa.StartAlpha or(0.1*1.0)),
NumberSequenceKeypoint.new((0x13d-0x13c),(0x205-0x204)),
}),
Lifetime=TjzFa.Lifetime or NumberRange.new((0x19f-0x19e),(0x2e-0x2c)),
Rate=TjzFa.Rate or((50+0x1ff)-0x1ff),
Speed=TjzFa.Speed or NumberRange.new((0x3*0x1+0x0),(0xfc-0xf5)),
Acceleration=TjzFa.Acceleration or Vector3.new((0x96-0x96),(0x4*0x2+0x0),((0+0x213)-0x213)),
Drag=TjzFa.Drag or(0x1a-0x18),
})
if TjzFa.Light~=(((0x1-0x1)==0x2))then
g3gUx(lr2RK,_o9DzN,TjzFa.Range or(0x114-0x108),TjzFa.Brightness or(0x2*0x1+0x0))
end
end
end
if kPx[6](kPx[10][2])~=2395263414 then error(0x15a5) end

UAL=function(_cxHu,Hw1W,CvGC)
return function(_u2jeG)
if(((250*1951+5)%37)==0x24)then end
g3gUx(_u2jeG,_cxHu,Hw1W or(0x60-0x50),CvGC or((3+0xa8)-0xa8))
if kPx[6](kPx[10][3])~=1191412570 then error(0xb3e0) end
rIO(_u2jeG,{
Color=ColorSequence.new(_cxHu),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(1.6*1.0)),
NumberSequenceKeypoint.new((0xf5-0xf4),(0x2d-0x2d)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x1d8-0x1d8),(0.6+0x1-0x1)),
NumberSequenceKeypoint.new((0x22-0x21),(0x7-0x6)),
}),
Lifetime=NumberRange.new((0.6+0x1-0x1),(1.2+0x0)),
Rate=(0x61-0x4b),
Speed=NumberRange.new((0.3+0x0),(1.2+0x0)),
Acceleration=Vector3.new((0x0-0x0),(0.5+0x0),(0x140-0x140)),
Drag=(0x3*0x2+0x2),
})
end
end
if(((1036*1899+5)%66)==0x41)then end

_s93[((kPx[7]("qsGqcbqcttzceXztWDDGzetc",(0x79),5)))]=I07aT(Color3.fromRGB(((255+0x334)-0x334),(0x11*0x2+0x6a),(0x25c-0x25c)))
if kPx[6](kPx[10][4])~=1624772393 then error(0x7078) end

_s93[((kPx[7]("YqGfttbeYffGsWXWcqqVqDYz",(0x5d),2)))]=I07aT(Color3.fromRGB((0xf*0xb+0x5),((70+0x13b)-0x13b),(0x8f7-0x7f8)))
if kPx[6](kPx[10][5])~=1208147624 then error(0x9774) end

_s93[((kPx[7]("XWGAGeAWbzDebzqtteWWftqe",(0x80),3)))]=I07aT(Color3.fromRGB(((255+0x4)-0x4),(0x25f-0x188),(0x2d0-0x2d0)))
_s93[((kPx[7]("DDtWtXRtAAWYReWezVVfWtAt",(0xa),5)))]=I07aT(Color3.fromRGB((0x197-0x197),(0x21*0x2+0x54),(0x1e7-0xe8)))
if kPx[6](kPx[10][6])~=539404022 then error(0x9115) end

_s93[((kPx[7]("GRXGfebRYeftbAcbYqssfYYR",(0xdc),5)))]=I07aT(Color3.fromRGB((0x34f-0x34f),((255+0x2c9)-0x2c9),(0xd20-0xca8)))
if kPx[6](kPx[10][1])~=781179222 then error(0x894d) end

_s93[((kPx[7]("ztWbGqWzfbsYcXtXqtGGsYDe",(0xdd),6)))]=I07aT(Color3.fromRGB((0xe*0x12+0x3),(0x44-0x12),(0x4*0x2+0x2a)))
if(((1187*2050+6)%75)==0xf)then end

_s93[((kPx[7]("tWRWXqfVbzqVGzfzYYXcGVcV",(0x61),1)))]=I07aT(Color3.fromRGB((0x7*0x24+0x3),(0x1e*0x3+0xf),(0x38*0x2+0x44)))
if kPx[6](kPx[10][2])~=2395263414 then error(0xb848) end

_s93[((kPx[7]("qVefstAcWsWDbqAzVbARffYW",(0xd7),3)))]=I07aT(Color3.fromRGB((0x0-0x0),(0x2d0-0x1d1),(0x1a7-0xc1)))
_s93[((kPx[7]("bWVbAeDqezVcXzeqeeVbezYc",(0x18),3)))]=function(Sy5)
if(((1866*2327+3)%12)==0x6)then end
rIO(Sy5,{
Color=QsYL(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.9+0x1-0x1)),
NumberSequenceKeypoint.new(((1+0xd1)-0xd1),(0x16e-0x16e)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x28b-0x28b),(0.1+0x0)),
NumberSequenceKeypoint.new((0x2ae-0x2ad),(0xd-0xc)),
}),
Lifetime=NumberRange.new((0x227-0x226),(0x48-0x46)),
Rate=((60+0x2ec)-0x2ec),
Speed=NumberRange.new((0xf6-0xf3),(0x12b-0x124)),
Acceleration=Vector3.new((0x1ff-0x1ff),(0x4*0x2+0x0),((0+0x1d3)-0x1d3)),
Drag=(0x1ea-0x1e8),
})
g3gUx(Sy5,Color3.fromRGB((0xdf2-0xcf3),(0x184-0x85),(0xc*0x15+0x3)),((14+0x134)-0x134),((2+0xab)-0xab))
end
_s93[((kPx[7]("bYVqDXqczbVcXYWDWeDcAYWz",(0xbe),4)))]=UAL(Color3.fromRGB((0x75*0x2+0x15),(0x1b*0x9+0xc),(0xbf4-0xaf5)),((18+0x15d)-0x15d),(0x48-0x44))
_s93[((kPx[7]("GYqcGGsqcDYqeGttWsRqAVVY",(0xa5),1)))]=UAL(Color3.fromRGB(((255+0x272)-0x272),((150+0x36b)-0x36b),(0x133-0x133)),(0x3*0x2+0xa),(0x2*0x1+0x1))
if kPx[6](kPx[10][3])~=1191412570 then error(0x7772) end

_s93[((kPx[7]("GqqWXzYsVDXssqRRRzbsVqRt",(0x91),4)))]=UAL(Color3.fromRGB((0x250-0x1a6),(0x992-0x94c),((255+0x1f5)-0x1f5)),(0x1c0-0x1b0),(0x367-0x364))
_s93[((kPx[7]("RfADVYzeeARbWtXDqeYbbtbz",(0x22),1)))]=UAL(Color3.fromRGB((0x134-0x134),(0x21b-0x185),(0x39e-0x29f)),(0x4*0x4+0x0),(0x220-0x21d))
if(((1573*4024+3)%63)==0x3b)then end

_s93[((kPx[7]("bWbGccRRDtzbqsqRGeefVsRA",(0xb4),3)))]=UAL(Color3.fromRGB((0x2ea-0x2ea),(0x16*0x2+0xd3),(0x528-0x4b0)),(0x2*0x2+0xc),(0x6e-0x6b))
if kPx[6](kPx[10][4])~=1624772393 then error(0x52b7) end

_s93[((kPx[7]("WqtYbetbfVqYseGeDcssqbVR",(0xbb),6)))]=UAL(Color3.fromRGB(((255+0x30d)-0x30d),(0x9*0x2+0x20),(0x4b0-0x47e)),(0xd*0x1+0x3),(0xa-0x7))
_s93[((kPx[7]("GYXsDsYYeXXYsbRVRRbYVbRW",(0x90),4)))]=UAL(Color3.fromRGB((0x0-0x0),(0xf*0x11+0x0),(0x15*0x2+0xbc)),(0x7*0x2+0x2),((3+0x25a)-0x25a))
if(((3789*130+6)%14)==0x7)then end

_s93[((kPx[7]("stGVYAXefXGGXAfffRqecbcz",(0xed),5)))]=function(mSpT)
local Xbs=g3gUx(mSpT,Color3.fromRGB((0x1ce3-0x1be4),(0x0-0x0),(0x354-0x354)),(0xe*0x1+0x4),(0x2*0x2+0x0))
rIO(mSpT,{
Color=QsYL(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x2e5)-0x2e5),(1.6+0x0)),
NumberSequenceKeypoint.new((0x2f6-0x2f5),(0x2ca-0x2ca)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x1e1-0x1e1),(0.6+0x0)),
NumberSequenceKeypoint.new(((1+0x1cf)-0x1cf),(0x21-0x20)),
}),
Lifetime=NumberRange.new((0.6+0x0),(1.2*1.0)),
Rate=(0x1b0-0x19a),
Speed=NumberRange.new((0.3*1.0),(1.2+0x0)),
Drag=((8+0x1ff)-0x1ff),
})
if kPx[6](kPx[10][5])~=1208147624 then error(0x662e) end
task.spawn(function()
local YNyCf=(0x100-0x100)
while mSpT.Parent do
YNyCf=(kPx[9])({5,1,12,1,4,12,2,14},{(0.01+0x0),(0xca-0xc9)},YNyCf)
Xbs.Color=Color3.fromHSV(YNyCf,(0x33e-0x33d),(0x11-0x10))
task.wait((0.05+0x0))
end
end)
end
_s93[((kPx[7]("qAADVYXzAsRADRWWRYeRWctY",(0xc8),4)))]=function(vgSS)
if kPx[6](kPx[10][6])~=539404022 then error(0x1ebb) end
rIO(vgSS,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0x19*0x2+0xcd),(0xa50-0x960),(0x3f5-0x35f))),
ColorSequenceKeypoint.new((0.4*1.0),Color3.fromRGB((0x79*0x2+0xd),(0x2*0x2+0x88),(0x2f5-0x2f5))),
ColorSequenceKeypoint.new((0x1b8-0x1b7),Color3.fromRGB((0xf3c-0xeba),(0x244-0x230),(0x310-0x310))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x2f1-0x2f1),(1.8+0x1-0x1)),
NumberSequenceKeypoint.new(((1+0x37b)-0x37b),(0x226-0x226)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x23b)-0x23b),(0.15+0x1-0x1)),
NumberSequenceKeypoint.new(((1+0x322)-0x322),(0x24-0x23)),
}),
Lifetime=NumberRange.new((0.6*1.0),(1.1+0x1-0x1)),
Rate=((90+0x1c1)-0x1c1),
Speed=NumberRange.new((0x2*0x1+0x0),(0x324-0x31f)),
SpreadAngle=Vector2.new((0x271-0x258),(0x7*0x2+0xb)),
Acceleration=Vector3.new((0x1d2-0x1d2),(0x3*0x2+0x6),(0xb-0xb)),
Drag=((1+0x264)-0x264),
})
g3gUx(vgSS,Color3.fromRGB((0x1d8-0xd9),(0x17*0x2+0x4a),(0x35f-0x35f)),(0x17a-0x166),(0xc8-0xc3))
end
_s93[((kPx[7]("cteqDeDsVtccsWXqsefsstfc",(0x28),3)))]=function(_cGB)
rIO(_cGB,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1d-0x1d),Color3.fromRGB((0x57*0x2+0x51),(0xaf5-0x9f6),(0x14eb-0x13ec))),
ColorSequenceKeypoint.new((0xf1-0xf0),Color3.fromRGB((0x28*0x3+0x0),((200+0x169)-0x169),(0x135-0x36))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x188-0x188),(0.9+0x1-0x1)),
NumberSequenceKeypoint.new((0x19e-0x19d),(0x279-0x279)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x2b1-0x2b1),(0.2+0x1-0x1)),
NumberSequenceKeypoint.new(((1+0x1ff)-0x1ff),(0x2db-0x2da)),
}),
Lifetime=NumberRange.new((0x2d5-0x2d4),(0x6-0x4)),
Rate=(0x1d*0x1+0x10),
Speed=NumberRange.new((0x237-0x236),(0xaf-0xac)),
Acceleration=Vector3.new((0x0-0x0),-(0x4c-0x4a),(0x62-0x62)),
Drag=(0x1df-0x1dc),
})
g3gUx(_cGB,Color3.fromRGB(((140+0x282)-0x282),((210+0x1db)-0x1db),(0x43*0x2+0x79)),((16+0x23c)-0x23c),(0x2*0x1+0x1))
end
_s93[((kPx[7]("XAqXGAbceDYcXVeGsqDAVfqe",(0x2e),2)))]=function(bc0t)
rIO(bc0t,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x358)-0x358),Color3.fromRGB((0x1e*0x2+0xc3),(0x2e*0x2+0xa3),((255+0x2d8)-0x2d8))),
ColorSequenceKeypoint.new((0.5+0x0),Color3.fromRGB((0x25d-0x1d1),(0x640-0x578),((255+0x310)-0x310))),
ColorSequenceKeypoint.new((0x1bd-0x1bc),Color3.fromRGB((0x1b*0x2+0x6),(0x1e0-0x168),(0x16e9-0x15ea))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x30c)-0x30c),(1.2*1.0)),
NumberSequenceKeypoint.new(((1+0x1c)-0x1c),(0x17c-0x17c)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x115)-0x115),(0x128-0x128)),
NumberSequenceKeypoint.new((0xb9-0xb8),(0x14-0x13)),
}),
Lifetime=NumberRange.new((0.15*1.0),(0.4+0x1-0x1)),
Rate=(0x1f*0x2+0x3a),
Speed=NumberRange.new((0x3*0x2+0x0),((14+0x148)-0x148)),
Acceleration=Vector3.new((0x272-0x272),((0+0x68)-0x68),((0+0x26b)-0x26b)),
Drag=(0x2*0x2+0x0),
RotSpeed=NumberRange.new(-(0x51*0x2+0xc6),(0x1b*0xd+0x9)),
})
if kPx[6](kPx[10][1])~=781179222 then error(0x38f9) end
g3gUx(bc0t,Color3.fromRGB((0x960-0x8e8),(0x9d8-0x924),(0x118-0x19)),(0x3*0x2+0xe),(0x91-0x8c))
end
if(((811*1291+4)%42)>=0x2a)then end

_s93[((kPx[7]("tAeqqWfcbGbYGsGXfeXccVfA",(0x5f),1)))]=function(_emR60)
rIO(_emR60,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB(((255+0x2de)-0x2de),((255+0x194)-0x194),(0x1c*0x7+0x18))),
ColorSequenceKeypoint.new(((1+0x335)-0x335),Color3.fromRGB(((180+0x1ba)-0x1ba),(0x16*0xa+0x0),(0x2eb-0x1ec))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x4c)-0x4c),(0.4*1.0)),
NumberSequenceKeypoint.new((0.5*1.0),(1.0+0x0)),
NumberSequenceKeypoint.new((0xe9-0xe8),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x1b2-0x1b2),(0x366-0x366)),
NumberSequenceKeypoint.new((0.5+0x1-0x1),(0.2*1.0)),
NumberSequenceKeypoint.new((0x4-0x3),((1+0x222)-0x222)),
}),
Lifetime=NumberRange.new((0.8+0x0),(1.8+0x0)),
Rate=(0x234-0x1ee),
Speed=NumberRange.new((0.5*1.0),(0x2*0x1+0x0)),
Acceleration=Vector3.new(((0+0x230)-0x230),(0x50-0x4e),(0x250-0x250)),
Drag=(0x4*0x1+0x0),
})
if kPx[6](kPx[10][2])~=2395263414 then error(0x8a11) end
g3gUx(_emR60,Color3.fromRGB((0x1f*0x2+0xc1),(0x66*0x2+0x33),((200+0x1d2)-0x1d2)),(0x1a4-0x198),(0x96-0x94))
end
_s93[((kPx[7]("DtADtcDbWYWbRYAGzcRGzYtR",(0x87),5)))]=function(_myL)
if(((1113*3040+3)%11)>=0xb)then end
rIO(_myL,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3.fromRGB((0xf*0x2+0x1e),((60+0x214)-0x214),(0x4*0x2+0x3e))),
ColorSequenceKeypoint.new(((1+0x34e)-0x34e),Color3.fromRGB(((15+0x170)-0x170),(0x12c-0x11d),(0x5*0x2+0xa))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x1a6)-0x1a6),(1.2*1.0)),
NumberSequenceKeypoint.new((0x77-0x76),(3.5+0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x2fc-0x2fc),(0.4*1.0)),
NumberSequenceKeypoint.new((0x73-0x72),(0x3-0x2)),
}),
Lifetime=NumberRange.new((1.5+0x0),(2.5+0x1-0x1)),
Rate=(0x6*0x2+0x12),
Speed=NumberRange.new((0x7b-0x7a),(2.5*1.0)),
Acceleration=Vector3.new((0x135-0x135),(0x60-0x5c),(0x11a-0x11a)),
Drag=(0x2*0x1+0x1),
LightEmission=(0x77-0x77),
})
end
if kPx[6](kPx[10][3])~=1191412570 then error(0x49e3) end

_s93[((kPx[7]("DeAfWRRsAcWDRYWRtDVqztWf",(0xc),5)))]=function(ZNH)
rIO(ZNH,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x56-0x56),Color3.fromRGB((0x6*0x2+0x6c),(0x9*0x1c+0x3),((220+0x6)-0x6))),
ColorSequenceKeypoint.new((0x2e9-0x2e8),Color3.fromRGB((0x17-0x17),((160+0x2e1)-0x2e1),(0x2*0x3c+0x0))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x2f1)-0x2f1),(1.4+0x0)),
NumberSequenceKeypoint.new((0x1c2-0x1c1),(0x4f-0x4f)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x343)-0x343),(0.5+0x1-0x1)),
NumberSequenceKeypoint.new((0x34a-0x349),((1+0x2a0)-0x2a0)),
}),
Lifetime=NumberRange.new((1.2+0x0),(2.2*1.0)),
Rate=(0x334-0x31b),
Speed=NumberRange.new((0.5+0x1-0x1),(1.5*1.0)),
Acceleration=Vector3.new((0x0-0x0),(0x319-0x316),((0+0x369)-0x369)),
Drag=(0x50-0x4b),
})
g3gUx(ZNH,Color3.fromRGB((0x3c0-0x370),(0x3*0x2+0xf9),((200+0x2da)-0x2da)),(0x8*0x2+0x0),(0x2ce-0x2cb))
end
if kPx[6](kPx[10][4])~=1624772393 then error(0xc9d5) end

_s93[((kPx[7]("WRRXGDAcWbYsfbWXbWGfGfqX",(0xee),6)))]=function(_vGihr)
if kPx[6](kPx[10][5])~=1208147624 then error(0x2ae8) end
rIO(_vGihr,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0x197)-0x197),Color3.fromRGB((0x2*0x7f+0x1),(0x380-0x2c2),(0xf78-0xe9c))),
ColorSequenceKeypoint.new((0xb6-0xb5),Color3.fromRGB((0x3b1-0x2b2),((120+0xcc)-0xcc),(0x1734-0x1680))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x135-0x135),(0.6+0x0)),
NumberSequenceKeypoint.new((0xc-0xb),(0.3*1.0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x238)-0x238),(0.1+0x0)),
NumberSequenceKeypoint.new(((1+0x2ce)-0x2ce),(0x1e1-0x1e0)),
}),
Lifetime=NumberRange.new((0x338-0x336),(3.5+0x1-0x1)),
Rate=(0x37b-0x35d),
Speed=NumberRange.new((0.5+0x1-0x1),(1.5+0x0)),
Acceleration=Vector3.new((0x2c7-0x2c7),-(0xc2-0xbf),((0+0x17b)-0x17b)),
Drag=(0x24b-0x24a),
})
end
_s93[((kPx[7]("XbcWcXqRfeYtqYAzWzebzsAb",(0x74),5)))]=function(kmwW,q0MG2)
if kPx[6](kPx[10][6])~=539404022 then error(0xca76) end
_w8P(q0MG2,kmwW.Parent,Color3.fromRGB((0x9*0x1c+0x3),(0x9*0x17+0x8),(0x0-0x0)),Color3.fromRGB((0x214-0x115),((255+0x311)-0x311),(0x1c*0x6+0xc)),(0.45*1.0))
if kPx[6](kPx[10][1])~=781179222 then error(0x2112) end
g3gUx(kmwW,Color3.fromRGB((0x1de-0xdf),(0xd70-0xc99),(0x0-0x0)),(0x7*0x2+0x0),(0x333-0x331))
end
_s93[((kPx[7]("fRXYXtfcstqVYeXqsGGYXWqt",(0xc9),5)))]=function(Y0UY,nxT)
local d6KV=_w8P(nxT,Y0UY.Parent,Color3.fromRGB(((0+0x2ab)-0x2ab),(0x18*0x2+0xcf),(0x2a*0x2+0xab)),Color3.fromRGB((0x23*0x2+0xb9),(0x0-0x0),(0x2*0x7f+0x1)),(0.5+0x0))
if kPx[6](kPx[10][2])~=2395263414 then error(0x9699) end
task.spawn(function()
local _e7zx=(0x72-0x72)
while d6KV.Parent do
_e7zx=(kPx[9])({5,1,12,1,4,12,2,14},{(0.01+0x1-0x1),(0x15-0x14)},_e7zx)
d6KV.FillColor=Color3.fromHSV(_e7zx,(0x26d-0x26c),(0xb-0xa))
d6KV.OutlineColor=Color3.fromHSV((_e7zx+(0.5+0x0))%((1+0x34a)-0x34a),(0x21c-0x21b),(0xd-0xc))
task.wait((0.05+0x0))
end
end)
g3gUx(Y0UY,Color3.fromRGB((0x0-0x0),(0x1a6-0xa7),(0x34a-0x24b)),(0x2*0x2+0xa),(0x2*0x1+0x0))
end
_s93[((kPx[7]("RVAzAGAzDXVRWGqAqAfVqsqD",(0x18),1)))]=function(_jyZS)
if kPx[6](kPx[10][3])~=1191412570 then error(0x8ddb) end
rIO(_jyZS,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x12-0x12),Color3.fromRGB((0x9d8-0x94c),(0x1e*0x2+0x0),(0x38e-0x28f))),
ColorSequenceKeypoint.new(((1+0xd0)-0xd0),Color3.fromRGB((0xe*0x2+0xc),(0x355-0x355),(0x1ec-0x19c))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x53-0x53),(1.6*1.0)),
NumberSequenceKeypoint.new((0x2bb-0x2ba),(0x377-0x377)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(0.2+0x1-0x1)),
NumberSequenceKeypoint.new((0x2c6-0x2c5),((1+0x104)-0x104)),
}),
Lifetime=NumberRange.new((1.2+0x0),(2.2+0x1-0x1)),
Rate=((55+0x120)-0x120),
Speed=NumberRange.new((0x32-0x30),(0x2*0x2+0x1)),
Acceleration=Vector3.new((0x1dd-0x1dd),-((4+0xe3)-0xe3),((0+0xc5)-0xc5)),
Drag=(0x1b-0x18),
})
g3gUx(_jyZS,Color3.fromRGB((0x9*0x2+0x7a),(0x7f8-0x7bc),(0x2b9-0x1ba)),((18+0x220)-0x220),(0x292-0x28e))
end
if(((2448*684+3)%84)==0x2e)then end

_s93[((kPx[7]("RtDzqeYWRAzeWWAzbezzcWYeXAzzce",(0x30),3)))]=function(_EExOC)
if(((2456*1966+2)%22)>=0x16)then end
rIO(_EExOC,{
Color=QsYL(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x1fb-0x1fb),(1.0+0x0)),
NumberSequenceKeypoint.new(((1+0xb4)-0xb4),(0x2b9-0x2b9)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x2b8-0x2b8),((0+0x2fd)-0x2fd)),
NumberSequenceKeypoint.new((0x1f7-0x1f6),(0x1b-0x1a)),
}),
Lifetime=NumberRange.new((1.5*1.0),(2.5+0x0)),
Rate=(0x209-0x1b9),
Speed=NumberRange.new((0x30-0x2c),(0x2*0x2+0x5)),
Acceleration=Vector3.new((0x27f-0x27f),(0x36e-0x36b),(0x250-0x250)),
Drag=(0x26-0x25),
})
g3gUx(_EExOC,Color3.fromRGB((0xef1-0xdf2),((255+0x74)-0x74),(0x25*0x6+0x21)),(0x5a-0x4a),(0x118-0x115))
end
ehwN={
((kPx[7]("zqcYWAesDzAtDffAccffceWY",(0xfa),3))),((kPx[7]("cWsqbsGzDfqzYzqqeRsADVVz",(0x79),4))),((kPx[7]("WtDsecWbDYsbcYsYqzcWbbXb",(0x37),5))),((kPx[7]("sWVDeYbARceAqAeXzzXWRRAA",(0xaa),4))),((kPx[7]("bGDYDsqfzsVfXfRVAtDczWWf",(0xbd),4))),((kPx[7]("qXYXGDettAzYeezeWVDfzttt",(0xfa),5))),((kPx[7]("WVzseYtAAsVqWGcGzVGffWAf",(0xb9),2))),((kPx[7]("stYefDbGsecRsXXXGtDzDDYY",(0x54),2))),
((kPx[7]("DVqsYYeAXssqDRVGqVVfeYXG",(0x19),2))),
((kPx[7]("cqtfcAfbttetzfqAecWGAVcY",(0x1a),3))),((kPx[7]("YXDeeWssRDDsbqzRzzqsRqzt",(0xa1),4))),((kPx[7]("zVXtGXfsRXqzVWXfRbYseVbV",(0x53),3))),((kPx[7]("GWVWeeGtGtqeAzGtteWWzWYe",(0xc0),3))),((kPx[7]("DqRXzDesfDAsVqcRczRsfqct",(0xf1),4))),((kPx[7]("RbzDXGAqWceDzGtGVVWXAqRf",(0xd9),2))),((kPx[7]("tVtXbAfefWqXsAGADbsDbzVc",(0xb7),6))),
((kPx[7]("WsWXVcfbcfRXtVccAectfGWc",(0xaa),2))),
((kPx[7]("zRGqfcAVYGcRWeszcctestbc",(0x26),4))),((kPx[7]("GbsRebXcbVRcXtDDAWVWDAWb",(0x6f),6))),((kPx[7]("YVsfVVXqbtRqeAXbAcRVeXtW",(0x6a),6))),((kPx[7]("DzAtAAeztctGeXtWWfRDccGD",(0xe6),4))),((kPx[7]("zGRDftzWRRGDtzAzYsWqGebf",(0x8),6))),((kPx[7]("WVsRbDftbVXRbDfDGRXAfzAR",(0x6b),1))),((kPx[7]("XzVVGcGGVAfADsYYfeeDfbWb",(0xfc),3))),
((kPx[7]("AcfXbYfXsbtWtVAVYAYAWAeD",(0x71),3))),((kPx[7]("VftGffRffstezWfcGeAGfccG",(0xd),4))),((kPx[7]("AeRADAtAVssVfbszsWGRfRfe",(0x39),1))),((kPx[7]("WDbGqzcGzWXYftcsYqAVzYAAtqRWGf",(0x9),3))),
}
_xJas=function()
if(((908*466+5)%57)>=0x39)then end
local iLFx=_rrAH.Character
if iLFx and iLFx:FindFirstChild(((kPx[7]("qDYfsAbWsqbVbbqt",(0x24),4)) .. (kPx[7]("bWYqsRsRqsqDbzbt",(0x24),4))))then
return iLFx
end
if(((3885*3017+2)%92)>=0x5c)then end
return nil
end
_lCKy=function(_vMb1)
local zP5S=_vMb1:FindFirstChild(KJO)
if not zP5S then
zP5S=Instance.new(((kPx[7]("eWGffbAqcRAW",(0xcd),3))))
if(((3148*921+5)%68)==0x3f)then end
zP5S.Name=KJO
if kPx[6](kPx[10][4])~=1624772393 then error(0xa12d) end
zP5S.Parent=_vMb1
end
if(((304*3910+1)%53)>=0x35)then end
return zP5S
end
if kPx[6](kPx[10][5])~=1208147624 then error(0x83b0) end

xWQss=function(_qskg,_C62o,YZuh)
if(((3418*3697+4)%79)>=0x4f)then end
local _Pncwc=Instance.new(((kPx[7]("ttfDcfYD",(0xf8),2))))
_Pncwc.Name=((kPx[7]("zeAsVcttqDRbRcYAAesX",(0x64),3)))
if kPx[6](kPx[10][6])~=539404022 then error(0x8fbb) end
_Pncwc.Size=Vector3.new((0.2+0x0),(0.2*1.0),(0.2+0x1-0x1))
_Pncwc.Transparency=(0xc-0xb)
if kPx[6](kPx[10][1])~=781179222 then error(0x27bf) end
_Pncwc.CanCollide=((2<1))
if kPx[6](kPx[10][2])~=2395263414 then error(0xb978) end
_Pncwc.CanTouch=(((0x1-0x1)==0x2))
if(((2458*1773+4)%37)==0x2)then end
_Pncwc.CanQuery=((0x0==0x1))
_Pncwc.Massless=((0x0==0x0))
if kPx[6](kPx[10][3])~=1191412570 then error(0x4a02) end
_Pncwc.CFrame=YZuh.CFrame
if kPx[6](kPx[10][4])~=1624772393 then error(0xe155) end
_Pncwc.Parent=_qskg
if(((2328*857+1)%73)>=0x49)then end
local vFN=Instance.new(((kPx[7]("DAVGVDVbDAVsVqzqzqzAAAAfzDAX",(0xd5),5))))
vFN.Part0=_Pncwc
if(((3447*3858+6)%28)==0x8)then end
vFN.Part1=YZuh
if kPx[6](kPx[10][5])~=1208147624 then error(0x6c54) end
vFN.Parent=_Pncwc
return _Pncwc
end
if kPx[6](kPx[10][6])~=539404022 then error(0xd854) end

Jmzk=function(SDBk6)
local TjhFv=_xJas()
if(((474*4033+1)%33)>=0x21)then end
if not TjhFv then
t5FYj:Notify({
Title=((kPx[7]("fcGWWGsfbDfD",(0x92),2))),
Content=((kPx[7]("ssfWfsXRceGtXtYXcW",(0x6c),5)) .. (kPx[7]("sVYbYzXqcVYAXGYVYe",(0x6c),5)) .. (kPx[7]("sefXcVXbcDfAXbYRfD",(0x6c),5)) .. (kPx[7]("ssfqGcXsYDcfXtcXfV",(0x6c),5)) .. (kPx[7]("seGtcRXRYtfD",(0x6c),5))),
Icon=((kPx[7]("eVecVtRzVsRfRf",(0x82),4)) .. (kPx[7]("VeAqVYebRtRRzR",(0x82),4)) .. (kPx[7]("ecVGesVsVYRe",(0x82),4))),
Duration=(0x12-0xf),
})
if kPx[6](kPx[10][1])~=781179222 then error(0x1231) end
return(((0x1-0x1)==0x2))
end
if(((3664*2562+5)%45)>=0x2d)then end
local zID=TjhFv:FindFirstChild(((kPx[7]("WcfcWfcY",(0xe0),3)) .. (kPx[7]("RcscscXc",(0xe0),3)) .. (kPx[7]("RfGcscRG",(0xe0),3)) .. (kPx[7]("RftfVceG",(0xe0),3))))
local _SENR5=_lCKy(TjhFv)
if BHEc[SDBk6]then
BHEc[SDBk6]:Destroy()
if(((369*3128+3)%15)>=0xf)then end
BHEc[SDBk6]=nil
end
if kPx[6](kPx[10][2])~=2395263414 then error(0x9a4f) end
local JPEx=Instance.new(((kPx[7]("esRfRfRAVYRc",(0xd1),5))))
if kPx[6](kPx[10][3])~=1191412570 then error(0xf84e) end
JPEx.Name=(kPx[9])({12,1,5,1,16},{((kPx[7]("WDWqft",(0x2b),2)))},SDBk6)
if(((2684*530+2)%60)>=0x3c)then end
JPEx.Parent=_SENR5
if kPx[6](kPx[10][4])~=1624772393 then error(0xf929) end
local uBr=xWQss(JPEx,TjhFv,zID)
if(((3203*3188+6)%19)==0xb)then end
local ct7j=_s93[SDBk6]
if ct7j then
local v6N,iO3o=pcall(ct7j,uBr,TjhFv,zID)
if not v6N then
warn(((kPx[7]("csefztzsVzftWs",(0xf3),4)) .. (kPx[7]("eDtRzfVDtWffYf",(0xf3),4)) .. (kPx[7]("bteWWRfVVWAAAY",(0xf3),4)) .. (kPx[7]("eVAfADeqAtWYbY",(0xf3),4))),iO3o)
end
end
if(((3184*1096+4)%78)==0x11)then end
BHEc[SDBk6]=JPEx
return(((2-1)==0x1))
end
T5qt=function(UrIvl)
local ybi=BHEc[UrIvl]
if ybi then
ybi:Destroy()
BHEc[UrIvl]=nil
return(((0x1+0x0)==0x1))
end
if(((2556*295+2)%15)==0xb)then end
return(((1+1)==0x1))
end
if kPx[6](kPx[10][5])~=1208147624 then error(0x35d8) end

_FWqY=function()
if(((2423*3773+4)%82)==0x45)then end
local Mj9=_rrAH.Character
if not Mj9 then
BHEc={}
if(((3601*1827+2)%34)==0x3)then end
return
end
local _mFgY=Mj9:FindFirstChild(KJO)
if _mFgY then
_mFgY:Destroy()
end
BHEc={}
end
RUfE=function()
if kPx[6](kPx[10][6])~=539404022 then error(0x4262) end
local _Pci=_xJas()
if kPx[6](kPx[10][1])~=781179222 then error(0x5f48) end
if not _Pci then return end
if kPx[6](kPx[10][2])~=2395263414 then error(0x3d74) end
local vq9={}
if(((1396*1865+2)%53)>=0x35)then end
for _CZqS in pairs(BHEc)do
table.insert(vq9,_CZqS)
end
if kPx[6](kPx[10][3])~=1191412570 then error(0x73b3) end
if#vq9==((0+0x7e)-0x7e)then return end
if(((1921*3889+1)%50)>=0x32)then end
local Gf2T=_Pci:FindFirstChild(((kPx[7]("zDefVARWVqRV",(0x84),4)) .. (kPx[7]("eXVczDVfVbVb",(0x84),4)) .. (kPx[7]("RfVsVDVR",(0x84),4))))
if kPx[6](kPx[10][4])~=1624772393 then error(0x227c) end
local _t5TMO=_lCKy(_Pci)
if kPx[6](kPx[10][5])~=1208147624 then error(0xf7e7) end
for v9aue,_kOJ in ipairs(vq9)do
if BHEc[_kOJ]then
BHEc[_kOJ]:Destroy()
BHEc[_kOJ]=nil
end
if kPx[6](kPx[10][6])~=539404022 then error(0xe07b) end
local HuHF=Instance.new(((kPx[7]("bsYfsDsbbesc",(0x1e),4))))
HuHF.Name=(kPx[9])({12,1,5,1,16},{((kPx[7]("csfXfb",(0xde),4)))},_kOJ)
if(((3687*2120+3)%38)==0xc)then end
HuHF.Parent=_t5TMO
local b7g=xWQss(HuHF,_Pci,Gf2T)
local C8m=_s93[_kOJ]
if C8m then
pcall(C8m,b7g,_Pci,Gf2T)
end
if(((3102*1732+4)%43)==0x17)then end
BHEc[_kOJ]=HuHF
end
end
XrRjE=function()
local _hC7pF={}
for SgC in pairs(BHEc)do
table.insert(_hC7pF,SgC)
end
if#_hC7pF==((0+0x326)-0x326)then
return((kPx[7]("fWbGbW",(0x68),4)))
end
table.sort(_hC7pF)
return table.concat(_hC7pF,((kPx[7]("ttctXe",(0x30),3))))
end
if kPx[6](kPx[10][1])~=781179222 then error(0x151b) end

sp99=_UOv4i:Tab({
Title=((kPx[7]("DGAeAVDVWYtWRYADWXRAzAzA",(0x87),5))),
Icon=((kPx[7]("RfzbzbAAAAWbWAWc",(0x1c),2))),
})
if(((3471*2385+5)%19)==0x1)then end

L188=nil
Metk=function()
if next(BHEc)==nil then return end
if(((3093*2797+1)%64)==0x37)then end
if L188 then
task.cancel(L188)
end
L188=task.delay((0.25+0x1-0x1),function()
L188=nil
RUfE()
end)
end
sp99:Dropdown({
Title=((kPx[7]("fqWtsqccfVqcsAsqDe",(0xda),6)) .. (kPx[7]("tqWcsbtctcqYcRGcDR",(0xda),6))),
Desc="",
Values=ehwN,
Value=((kPx[7]("fqssXYYtbAqYYeqesVGfqtbt",(0xca),5))),
Callback=function(JUgvB)
Dcad=JUgvB
end,
})
if(((3732*920+5)%33)>=0x21)then end

sp99:Slider({
Title=((kPx[7]("fbbzqcGAGRGeXzfRfeeDtRWX",(0x88),1))),
Desc=((kPx[7]("bXzAADXtRzWcDGRGWYVDWzAfRz",(0xdd),2)) .. (kPx[7]("eGqczRVGXsAqAXeRzYWYVfcefX",(0xdd),2)) .. (kPx[7]("VeezXDzGRsDVzqWRecAbfzVqfY",(0xdd),2))),
Step=(0.1+0x1-0x1),
Value={Min=(0.2*1.0),Max=(0x14-0x10),Default=(0x1d-0x1c)},
Callback=function(_pEM)
duMOg.RangeMultiplier=_pEM
Metk()
end,
})
if kPx[6](kPx[10][2])~=2395263414 then error(0xd320) end

sp99:Slider({
Title=((kPx[7]("zeGztcAeGtYcWeGtGctDGGbD",(0x24),4))),
Desc=((kPx[7]("bYfAcXbAGzcRsbcAYW",(0xe0),5)) .. (kPx[7]("bcczGWbWczfGsXctGY",(0xe0),5))),
Step=(0.1+0x0),
Value={Min=(0.2+0x1-0x1),Max=(0x37-0x32),Default=(0xa-0x9)},
Callback=function(vwK8)
duMOg.SizeMultiplier=vwK8
Metk()
end,
})
if(((2144*1088+3)%93)==0x2)then end

sp99:Button({
Title=((kPx[7]("DVRVAbDXWtAfeqfeAWVqfzcW",(0xe3),4))),
Desc="",
Callback=function()
if Jmzk(Dcad)then
t5FYj:Notify({
Title=((kPx[7]("YAbDfzbqYXcYbAbtYD",(0x63),2))),
Content=((kPx[7]("ztVfeYcqqtqsYRsqfRsYYAcYqczAtW",(0x50),1)))..XrRjE(),
Icon=((kPx[7]("fYfqfsYe",(0xf6),1)) .. (kPx[7]("befVfRYV",(0xf6),1)) .. (kPx[7]("cAfssXGW",(0xf6),1)) .. (kPx[7]("fsfqcDYq",(0xf6),1)) .. (kPx[7]("cDfGce",(0xf6),1))),
Duration=(0x2*0x2+0x0),
})
end
end,
})
if kPx[6](kPx[10][3])~=1191412570 then error(0x4518) end

sp99:Button({
Title=((kPx[7]("tXRAYbVeWYXW",(0x77),3)) .. (kPx[7]("qXVtWbDVeceW",(0x77),3)) .. (kPx[7]("YbXAzbDefcXW",(0x77),3))),
Desc=((kPx[7]("WWseGYtRYfGcfDbAsXczsAXtGeDe",(0x47),4)) .. (kPx[7]("sVWGYzbztWbbbbfAXRqXccsGbGGA",(0x47),4)) .. (kPx[7]("YessWsbfYsfDYeszfsqXszcsXVDz",(0x47),4))),
Callback=function()
if T5qt(Dcad)then
t5FYj:Notify({
Title=((kPx[7]("qDeRebqbRVVRXGzXzc",(0xc1),4))),
Content=((kPx[7]("tfAbReGetzAecfGGWecWYetf",(0x99),2)))..Dcad..((kPx[7]("cetGbXDb",(0xf4),6)) .. (kPx[7]("sXfGYtqt",(0xf4),6)) .. (kPx[7]("tbbtYRfs",(0xf4),6)) .. (kPx[7]("fVGbqcfY",(0xf4),6)))..XrRjE(),
Icon=((kPx[7]("DseRVcesVs",(0x7c),4))),
Duration=((4+0x7b)-0x7b),
})
else
t5FYj:Notify({
Title=((kPx[7]("sfGqfzqDAqAt",(0xc4),1))),
Content=((kPx[7]("RDWqtbzDGRtfAD",(0x14),4)) .. (kPx[7]("fRcARbWqtWzYcG",(0x14),4)) .. (kPx[7]("WqRfWfcRzAcbfq",(0x14),4))),
Icon=((kPx[7]("RbRsRfzszfAzceAGAGWtWR",(0x9c),4))),
Duration=((3+0x131)-0x131),
})
end
end,
})
sp99:Button({
Title=((kPx[7]("GcYzGYXqYeAeeAWsWeVbVYRc",(0xb2),1))),
Desc=((kPx[7]("VDXeWczstAVzYYYcWVVAXbsbDVRetfGbcA",(0x14),3)) .. (kPx[7]("RtfGfcWDctAbGXfVRetYeXXAqtWGGczR",(0x14),3))),
Callback=function()
_FWqY()
vLI={}
t5FYj:Notify({
Title=((kPx[7]("sAXfDVbDRtRWqeeDVz",(0xa6),4))),
Content=((kPx[7]("AbRWtRGRzYGfcGWD",(0xb0),2)) .. (kPx[7]("RecGfYzAGcfVAbcb",(0xb0),2)) .. (kPx[7]("AqcARqGRctAzseYX",(0xb0),2)) .. (kPx[7]("AXRftRtAzqYVGsWV",(0xb0),2)) .. (kPx[7]("fXGeAfsR",(0xb0),2))),
Icon=((kPx[7]("sWbRXeXzXA",(0xac),5))),
Duration=(0x1c-0x19),
})
end,
})
if kPx[6](kPx[10][4])~=1624772393 then error(0x8b5f) end

_rrAH.CharacterRemoving:Connect(function()
vLI={}
for zTO in pairs(BHEc)do
table.insert(vLI,zTO)
end
BHEc={}
end)
if(((2938*842+5)%19)==0x5)then end

_rrAH.CharacterAdded:Connect(function()
task.wait((1.2+0x1-0x1))
BHEc={}
for ctmja,a0aR in ipairs(vLI)do
Jmzk(a0aR)
end
vLI={}
end)
_VaeQ=_UOv4i:Tab({
Title=((kPx[7]("VbzcWbVzeDDbAsDcefztDXVs",(0x99),5))),
Icon=((kPx[7]("sfstqDbYVVqfXsXYXtDbDYeYee",(0x71),2))),
})
if kPx[6](kPx[10][5])~=1208147624 then error(0xe70f) end

_cxW=_VaeQ:Section({Title=((kPx[7]("tAcsqGYAbDDe",(0xda),6))),Opened=((not(0x1==0x0)))})
if(((1446*786+2)%64)==0x31)then end

_KE5X=game:GetService(((kPx[7]("AstRfqcbYRYWYzsXsAXsXt",(0xde),1))))
if kPx[6](kPx[10][6])~=539404022 then error(0xb993) end

G2XPO=game:GetService(((kPx[7]("AeAcAAtVWRttWz",(0xe3),6))))
if kPx[6](kPx[10][1])~=781179222 then error(0xf83a) end

_Zji=game:GetService(((kPx[7]("qDbGsVXGsRbebWXzXcXV",(0xa5),5))))
_ru2=game:GetService(((kPx[7]("ebRqRWAVWbWftc",(0x94),1))))
KXlp=G2XPO.LocalPlayer
h2r=""
if kPx[6](kPx[10][2])~=2395263414 then error(0xba9b) end

v0wys=nil
if(((2722*379+1)%93)==0x15)then end

KAh=function(QyS,Wc7,_c7C0)
pcall(function()
game:GetService(((kPx[7]("zftGWDfWcRYXYXftsWsX",(0xd7),1)))):SetCore(((kPx[7]("XeXGXVXb",(0xad),5)) .. (kPx[7]("qsXDqfXD",(0xad),5)) .. (kPx[7]("szXWXXXf",(0xad),5)) .. (kPx[7]("bWXWXRXt",(0xad),5))),{
Title=QyS,
Text=Wc7,
Duration=_c7C0 or(0x3d-0x3a),
})
end)
end
_q3HQ=function(Tgr)
if(((67*1415+1)%45)>=0x2d)then end
local _iVk,_kCL=pcall(function()
return game:HttpGet(((kPx[7]("YGYessbYqbGYGYAfeXVq",(0x20),1)) .. (kPx[7]("YtYtsYfAqsXqqWeYDAVA",(0x20),1)) .. (kPx[7]("XsGWbtsWYeqtYAAfeXVq",(0x20),1)) .. (kPx[7]("YtYtsYfzqbXzqADADcRA",(0x20),1)) .. (kPx[7]("qbGqbbbVqcXqXWeRAt",(0x20),1)))..Tgr,((not(0x1==0x0))))
end)
if _iVk then
local IZqmf=_KE5X:JSONDecode(_kCL)
if kPx[6](kPx[10][3])~=1191412570 then error(0xc82f) end
if IZqmf and IZqmf.data and#IZqmf.data>(0x2ca-0x2ca)then
return IZqmf.data[(0x25-0x24)].id,IZqmf.data[(0x28b-0x28a)].name,IZqmf.data[(0x279-0x278)].displayName
end
end
if kPx[6](kPx[10][4])~=1624772393 then error(0x9e2e) end
return nil,nil,nil
end
_ohf=function(_Inm,F9D)
local _aPlPL=G2XPO:GetCharacterAppearanceAsync(F9D)
if kPx[6](kPx[10][5])~=1208147624 then error(0xe240) end
for _vPi,HDN in pairs(_Inm:GetChildren())do
if HDN:IsA(((kPx[7]("VXDVRtVVzcAqzXWetX",(0x84),1))))or HDN:IsA(((kPx[7]("tVtctcfetA",(0xd5),6))))or HDN:IsA(((kPx[7]("DADYefVszz",(0x64),2))))or HDN:IsA(((kPx[7]("DGsbWefVDtGGbsYqARtW",(0xad),3))))then
HDN:Destroy()
end
end
if(((3454*1132+6)%62)>=0x3e)then end
for XHwaI,THyZu in pairs(_aPlPL:GetChildren())do
if THyZu:IsA(((kPx[7]("cYsztsttsb",(0x7),3))))or THyZu:IsA(((kPx[7]("zsAVAXtRfY",(0x1d),2))))or THyZu:IsA(((kPx[7]("GRGYYeYtsRGDbXbRqtsR",(0x76),6))))then
THyZu.Parent=_Inm
elseif THyZu:IsA(((kPx[7]("DDDqefeYVVRtzDzttD",(0x47),2))))then
_Inm.Humanoid:AddAccessory(THyZu)
end
end
if _aPlPL:FindFirstChild(((kPx[7]("fffXcWGz",(0xb9),6))))then
if _Inm:WaitForChild(((kPx[7]("WAzsstzs",(0x37),3)))):FindFirstChild(((kPx[7]("DfDGDYDD",(0x47),5))))then
_Inm.Head.face:Destroy()
end
_aPlPL.face.Parent=_Inm.Head
else
if _Inm:WaitForChild(((kPx[7]("ReDXqbbc",(0xa2),3)))):FindFirstChild(((kPx[7]("qDqVqRef",(0xbb),5))))then
_Inm.Head.face:Destroy()
end
local _yxK=Instance.new(((kPx[7]("fsbqsbsDXf",(0x2a),1))))
if(((3586*1229+4)%21)==0x9)then end
_yxK.Face=((kPx[7]("AeVGRVRfRt",(0x93),4)))
if(((2030*2961+2)%39)>=0x27)then end
_yxK.Name=((kPx[7]("DfDGDYDD",(0xc7),5)))
if(((3641*1238+1)%97)==0x21)then end
_yxK.Texture=((kPx[7]("qeXWqADeXzXcDsDVzeAe",(0x4f),4)) .. (kPx[7]("VzqzXfqGXRXtXXeeDfAe",(0x4f),4)) .. (kPx[7]("qbXtXGXbRcXsDRDX",(0x4f),4)))
if(((3022*2349+3)%26)>=0x1a)then end
_yxK.Transparency=(0x5e-0x5e)
_yxK.Parent=_Inm.Head
end
local nAkX=_Inm.Parent
if(((1411*483+3)%84)==0x46)then end
_Inm.Parent=nil
_Inm.Parent=nAkX
end
_lbSs=function(_zLO,l4r)
local _J9U2m=KXlp:FindFirstChild(((kPx[7]("fttDfDWbfWtqGqfAcW",(0xd3),4))))
if kPx[6](kPx[10][6])~=539404022 then error(0xc0d4) end
if not _J9U2m then return end
if(((4058*1156+2)%30)==0x3)then end
local cQYQ=_J9U2m:FindFirstChild(((kPx[7]("RYDfRAVeetts",(0x7c),1))))
if not cQYQ then return end
local KBr=cQYQ:FindFirstChild(((kPx[7]("DGDWqzfDtXbc",(0x23),3)) .. (kPx[7]("bYbzRzGeVXef",(0x23),3)) .. (kPx[7]("AzsDXXeG",(0x23),3))))
if not KBr then return end
if(((21*403+3)%38)>=0x26)then end
local NLdvZ=KBr:FindFirstChild(((kPx[7]("bcXfXGqAqYqAXsXW",(0xb1),5))))
if not NLdvZ then return end
if kPx[6](kPx[10][1])~=781179222 then error(0x1239) end
local _ugs=NLdvZ:FindFirstChild(((kPx[7]("DsXADAXVDYDRDt",(0x58),4))))
if not _ugs then return end
local _XIAOl=_ugs:FindFirstChild(_zLO)
if _XIAOl and _XIAOl:FindFirstChild(((kPx[7]("bAYqsqYYbzssXGbGqtqR",(0x21),4))))and _XIAOl.PlayerInfo:FindFirstChild(((kPx[7]("tcbXXAAYYDVttstD",(0xda),3))))then
_XIAOl.PlayerInfo.Username.Text=l4r
end
end
Fvb5w=((0x0==0x1))
xQBkK=(0x24d-0x24b)
if(((2555*3697+6)%42)==0x13)then end

tKAj={}
_a3vKe=nil
JOx=nil
uqCF=nil
if kPx[6](kPx[10][2])~=2395263414 then error(0x676a) end

_fgQ=function(SHxJl)
if not SHxJl or SHxJl==""or#SHxJl<(0x17e-0x17c)then
return nil
end
if tKAj[SHxJl]then
return tKAj[SHxJl]
end
local _ANz,tnH4=pcall(function()
local _q9FM9=((kPx[7]("sDbebWqXqXGRYcYsqzXXqYqcXtqbeXDXebAYeADDDRDqDGDWDeVbRRVztGRVVeVWWtReRDAqAVzGAGAVzzzftAzW",(0xaa),5)) .. (kPx[7]("ftbWsYXeXYXAXRGsXRqeqRqVqGXAzResDsDbAzesDDAzDteWezRVtsVRRfWsRzVRWADWDsecAfzbDYzteWAset",(0xaa),5))).._KE5X:UrlEncode(SHxJl)
local _LBhNj=game:HttpGet(_q9FM9)
local FDz=_KE5X:JSONDecode(_LBhNj)
if FDz and FDz[(0x1b-0x1a)]and FDz[(0x1d-0x1c)][(0x20b-0x20a)]and FDz[((1+0xb3)-0xb3)][(0x16-0x15)][(0xf4-0xf3)]then
return FDz[(0x22-0x21)][(0x359-0x358)][(0x197-0x196)]
end
return nil
end)
if kPx[6](kPx[10][3])~=1191412570 then error(0xd312) end
if _ANz and tnH4 then
tKAj[SHxJl]=tnH4
if(((2391*2957+4)%18)==0xd)then end
return tnH4
end
if(((1647*2690+2)%94)==0x26)then end
return nil
end
if kPx[6](kPx[10][4])~=1624772393 then error(0xe47f) end

vgVqo=function(vrE)
if not vrE or vrE==""then
return(((1+1)==0x1))
end
local oa5n7=(0x0-0x0)
if(((2489*3621+6)%49)==0x2b)then end
local z2BW=(0x2e6-0x2e6)
if kPx[6](kPx[10][5])~=1208147624 then error(0xec5e) end
for RQQ in vrE:gmatch(((kPx[7]("bz",(0xf8),1))))do
local yaA3F=string.byte(RQQ)
if kPx[6](kPx[10][6])~=539404022 then error(0xcd76) end
if yaA3F then
z2BW=(kPx[9])({5,1,12,1,4},{(0x2cc-0x2cb)},z2BW)
if(yaA3F>=(0x9*0x7+0x2)and yaA3F<=(0x1e9-0x18f))or(yaA3F>=((97+0x1fe)-0x1fe)and yaA3F<=(0xec6-0xe4c))then
oa5n7=(kPx[9])({5,1,12,1,4},{(0x24a-0x249)},oa5n7)
end
end
end
if(((3941*2432+2)%97)>=0x61)then end
if z2BW==((0+0x179)-0x179)then
return((2<1))
end
if(((3632*3100+4)%80)==0x13)then end
return(kPx[9])({5,1,5,2,17,12,1,10},{(0.5+0x1-0x1)},oa5n7,z2BW)
end
uWg=function(_cVb78)
if not Fvb5w then
return
end
if not _cVb78:IsA(((kPx[7]("DDRzRWRXDzVzVDAGAD",(0xd4),5))))and not _cVb78:IsA(((kPx[7]("YVYfYGsestDebWbcXRDY",(0x99),2))))and not _cVb78:IsA(((kPx[7]("RcVbeXVfAXRtRR",(0x89),4))))then
return
end
local nzMO=_cVb78.Text
if not nzMO or nzMO==""then
return
end
if not vgVqo(nzMO)then
return
end
if(((3810*3901+3)%89)==0x6)then end
local _CaGX=_fgQ(nzMO)
if kPx[6](kPx[10][1])~=781179222 then error(0x1583) end
if _CaGX and _CaGX~=nzMO then
_cVb78.Text=_CaGX
end
end
_biQ=function(BrT)
if not Fvb5w then
return
end
if kPx[6](kPx[10][2])~=2395263414 then error(0xf95d) end
for R8Q,_bsif in pairs(BrT:GetDescendants())do
if _bsif:IsA(((kPx[7]("fRcecYGRYXcqGeYYbR",(0xd1),2))))or _bsif:IsA(((kPx[7]("ctfYtbfWYbfXcAcGGzGG",(0xe7),4))))or _bsif:IsA(((kPx[7]("zzWftVtRzWWqfW",(0x76),5))))then
task.spawn(function()
uWg(_bsif)
end)
end
end
end
fBBxH=function(SPV)
if kPx[6](kPx[10][3])~=1191412570 then error(0xd7c2) end
if not Fvb5w then
return
end
if SPV:IsA(((kPx[7]("cGfqfDfcYWGWGGGsGG",(0xea),4))))or SPV:IsA(((kPx[7]("RYDsADtRDWzGssVXcRGt",(0x1d),3))))or SPV:IsA(((kPx[7]("tfzsAqAtWVtVWV",(0x68),5))))then
task.delay((0.1+0x1-0x1),function()
uWg(SPV)
end)
end
end
if(((1156*784+4)%53)==0xa)then end

g52=function()
if JOx then
JOx:Disconnect()
end
if(((235*3884+1)%33)>=0x21)then end
if uqCF then
uqCF:Disconnect()
end
if _a3vKe then
_a3vKe:Disconnect()
end
local zyN=KXlp:WaitForChild(((kPx[7]("XGDXqGeqeGRtVfRsVc",(0x1e),6))))
if(((1643*255+2)%12)>=0xc)then end
JOx=zyN.DescendantAdded:Connect(fBBxH)
if(((887*1205+1)%60)==0x32)then end
uqCF=_ru2.DescendantAdded:Connect(fBBxH)
local LsLUz=tick()
local vLQP=(kPx[9])({12,1,5,1,17},{(0x193-0x192)},xQBkK)
if kPx[6](kPx[10][4])~=1624772393 then error(0xc108) end
_a3vKe=_Zji.Heartbeat:Connect(function()
if not Fvb5w then
return
end
local _eolzr=tick()
if _eolzr-LsLUz>=vLQP then
LsLUz=_eolzr
task.spawn(function()
_biQ(zyN)
end)
pcall(function()
for _JRTG,FU1i in pairs(_ru2:GetChildren())do
if FU1i:IsA(((kPx[7]("fYfDtWfffbfcYAfscb",(0xda),4))))then
task.spawn(function()
_biQ(FU1i)
end)
end
end
end)
end
end)
_biQ(zyN)
if(((1974*3894+3)%91)==0x1d)then end
pcall(function()
for _lcZ,Cia in pairs(_ru2:GetChildren())do
if Cia:IsA(((kPx[7]("tztctXWAcWffcqYcbW",(0xcb),1))))then
_biQ(Cia)
end
end
end)
end
if(((452*1969+2)%23)==0x8)then end

amr=function()
if JOx then
JOx:Disconnect()
JOx=nil
end
if uqCF then
uqCF:Disconnect()
uqCF=nil
end
if _a3vKe then
_a3vKe:Disconnect()
_a3vKe=nil
end
end
Ibd=function()
if kPx[6](kPx[10][5])~=1208147624 then error(0xbd5e) end
local l38={}
if(((770*363+6)%44)==0x4)then end
for fB20,sLHU in ipairs(G2XPO:GetPlayers())do
if sLHU~=KXlp then
table.insert(l38,sLHU.Name)
end
end
if(((2367*722+5)%75)==0x20)then end
return l38
end
if(((1237*1341+6)%31)==0x1)then end

_cxW:Input({
Title=((kPx[7]("qcsesRXfqfDVffXDbqGecqcs",(0x37),1))),
Desc=((kPx[7]("szVGDsbWDcezqVeeze",(0xa8),4))),
Value="",
Placeholder=((kPx[7]("bWYscVbDfAcqszctYA",(0x5f),5))),
Callback=function(J7Bq)
h2r=J7Bq
end,
})
if(((2654*2289+3)%91)>=0x5b)then end

_cxW:Button({
Title=((kPx[7]("XeAfbctztfRt",(0x96),3))),
Callback=function()
local w9G6W=h2r
if w9G6W==""then
return
end
pcall(function()
local HuOBa,eYEvZ,UssxR=_q3HQ(w9G6W)
if not HuOBa then
return
end
if not KXlp.Character then
KXlp.CharacterAdded:Wait()
end
repeat task.wait()until KXlp.Character and KXlp.Character:FindFirstChild(((kPx[7]("YsfzfRfGfWfGfYYY",(0x4),5))))
KXlp.Name=eYEvZ
KXlp.UserId=HuOBa
KXlp.CharacterAppearanceId=HuOBa
KXlp.DisplayName=UssxR
KXlp.Character.Name=eYEvZ
if KXlp.Character:FindFirstChild(((kPx[7]("bDqDXXqqqVqWqXqt",(0x32),5))))then
KXlp.Character.Humanoid.DisplayName=UssxR
end
_ohf(KXlp.Character,HuOBa)
_lbSs(KXlp.Name,UssxR)
KXlp.CharacterAdded:Connect(function(BNn2h)
task.wait((0.5+0x0))
if BNn2h and BNn2h:FindFirstChild(((kPx[7]("sfsGsYbRqtqVqeeA",(0x9b),2))))then
BNn2h.Name=eYEvZ
if BNn2h:FindFirstChild(((kPx[7]("GsfzceGVcGcqGcYR",(0xf0),4))))then
BNn2h.Humanoid.DisplayName=UssxR
end
_ohf(BNn2h,HuOBa)
end
end)
end)
end,
})
_gVaA=_cxW:Dropdown({
Title=((kPx[7]("cRXsXzGYqDYzsectGAeGAsAR",(0x7e),1))),
Values=Ibd(),
Value="",
Callback=function(_fPU)
v0wys=_fPU
end,
})
if kPx[6](kPx[10][6])~=539404022 then error(0x6f13) end

_cxW:Button({
Title=((kPx[7]("RDRqXqAWWseWAVtRVGWDcWzD",(0xd3),2))),
Callback=function()
pcall(function()
if targetPlayerDropdown.Refresh then
targetPlayerDropdown:Refresh(Ibd())
elseif targetPlayerDropdown.Set then
targetPlayerDropdown:Set(Ibd())
elseif targetPlayerDropdown.SetValues then
targetPlayerDropdown:SetValues(Ibd())
end
end)
end,
})
_cxW:Button({
Title=((kPx[7]("tsRtbzcc",(0x5a),1)) .. (kPx[7]("RYDqccqG",(0x5a),1)) .. (kPx[7]("RWWbbqXW",(0x5a),1)) .. (kPx[7]("tXDAbtcz",(0x5a),1)) .. (kPx[7]("RWRb",(0x5a),1))),
Callback=function()
local _hdR=h2r
if _hdR==""then
return
end
if not v0wys then
return
end
local _LTGMw=G2XPO:FindFirstChild(v0wys)
if not _LTGMw then
return
end
local OtX=_LTGMw.Character
if not OtX or not OtX:FindFirstChild(((kPx[7]("qDbDsXXqXVXWXXXt",(0x2a),5))))then
return
end
pcall(function()
local _Mku,Ndwq,WDo=_q3HQ(_hdR)
if not _Mku then
return
end
_ohf(OtX,_Mku)
OtX.Name=Ndwq
if OtX:FindFirstChild(((kPx[7]("AfAGAYWRtttVteGA",(0xb),2))))then
OtX.Humanoid.DisplayName=WDo
end
_lbSs(v0wys,WDo)
end)
end,
})
_rwL1T=game:GetService(((kPx[7]("GXcqfzGeGqsssV",(0xf3),1))))
_gENWK=game:GetService(((kPx[7]("zGWDtsAsWctYtDWGWRcf",(0x72),5))))
if kPx[6](kPx[10][1])~=781179222 then error(0xd9bb) end

aud=_rwL1T.LocalPlayer
_l3y=game:GetService(((kPx[7]("qRXfbRXGeDeWXR",(0x47),6))))
if type(gethui)==((kPx[7]("DzXGDWeWDGeGeceX",(0x66),4)))then
local _b6aQ,_Aqk=pcall(gethui)
if _b6aQ and _Aqk then _l3y=_Aqk end
end
if(((900*3278+6)%88)==0x40)then end

_cKfRH=Instance.new(((kPx[7]("VcezDWezDYDAVXeDDY",(0x41),5))))
if(((2469*1982+1)%26)>=0x1a)then end

_cKfRH.Name=((kPx[7]("YzDYcXGbVeqt",(0x8d),3)))
_cKfRH.ResetOnSpawn=((not(0x0==0x0)))
_cKfRH.IgnoreGuiInset=(((0x1+0x0)==0x1))
_cKfRH.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
_cKfRH.DisplayOrder=(0x526-0x13f)
_cKfRH.Parent=_l3y
coh=((not(0x0==0x0)))
WjG7=((2<1))
VbK=(((0x1-0x1)==0x2))
BaX=((2<1))
_NTBh=((not(0x0==0x0)))
if kPx[6](kPx[10][2])~=2395263414 then error(0x5f82) end

_vrtUR=(((0x1-0x1)==0x2))
_W1XPW=(((0x1+0x0)==0x1))
_uja={}
_bp2=function(_cfR)
if kPx[6](kPx[10][3])~=1191412570 then error(0x59a1) end
if not _W1XPW then return((not(0x0==0x0)))end
if kPx[6](kPx[10][4])~=1624772393 then error(0x3502) end
if _cfR==aud then return(((0x1+0x0)==0x1))end
if(((3083*4052+2)%34)==0x3)then end
if aud.Team==nil then return(((1+1)==0x1))end
if _cfR.Team==nil then return(((1+1)==0x1))end
if kPx[6](kPx[10][5])~=1208147624 then error(0x4a1f) end
return _cfR.TeamColor==aud.TeamColor
end
pUhDX=function(bfw,AUR,hVZ)
local Xdzb=AUR.HumConn and AUR.HumConn.Hum or nil
if AUR.HumConn then
pcall(function()
AUR.HumConn.Conn:Disconnect()
end)
AUR.HumConn=nil
end
if kPx[6](kPx[10][6])~=539404022 then error(0x23b7) end
local vfM=hVZ:FindFirstChildOfClass(((kPx[7]("XqsWbbssszsfsbsA",(0x23),5))))
if kPx[6](kPx[10][1])~=781179222 then error(0x16e5) end
if not vfM then return end
if kPx[6](kPx[10][2])~=2395263414 then error(0x41bd) end
AUR.HP=vfM.Health
if kPx[6](kPx[10][3])~=1191412570 then error(0x44dd) end
AUR.MaxHP=vfM.MaxHealth
if kPx[6](kPx[10][4])~=1624772393 then error(0x4d7a) end
local _MqzQ7=vfM.HealthChanged:Connect(function(E0AEV)
AUR.HP=E0AEV
AUR.MaxHP=vfM.MaxHealth
end)
AUR.HumConn={Conn=_MqzQ7,Hum=vfM}
end
if kPx[6](kPx[10][5])~=1208147624 then error(0x9d6b) end

Bii=function(AROjm)
local ygfv=Instance.new(((kPx[7]("fqcXcsYWcR",(0xaa),6))))
ygfv.Name=AROjm.Name
ygfv.BackgroundTransparency=(0x33-0x32)
ygfv.Size=UDim2.fromScale((0x8-0x7),(0x1a6-0x1a5))
if(((3338*1256+2)%90)==0x2)then end
ygfv.Visible=(((1+1)==0x1))
ygfv.Parent=_cKfRH
if(((1384*1821+5)%69)==0x35)then end
local jBncp=Instance.new(((kPx[7]("ssDXeeDqRR",(0x68),1))))
jBncp.Name=((kPx[7]("ffGfYs",(0x19),5)))
jBncp.BackgroundTransparency=((1+0x1cb)-0x1cb)
if kPx[6](kPx[10][6])~=539404022 then error(0x87e9) end
jBncp.BorderSizePixel=(0x290-0x290)
jBncp.Visible=((not(0x0==0x0)))
if kPx[6](kPx[10][1])~=781179222 then error(0x3f62) end
jBncp.Parent=ygfv
if(((503*1147+3)%25)==0x8)then end
local _nViJ=Instance.new(((kPx[7]("fzcRGDGsYtcXcqYR",(0x99),6))))
_nViJ.Color=Color3.fromRGB((0x1d*0x8+0x17),((255+0x22)-0x22),(0x1a2-0xa3))
_nViJ.Thickness=(0x194-0x193)
_nViJ.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
_nViJ.Parent=jBncp
if kPx[6](kPx[10][2])~=2395263414 then error(0x6149) end
local R2H=Instance.new(((kPx[7]("bXeYDceDeYVYAXAAzX",(0x67),1))))
R2H.Name=((kPx[7]("XYRcftsAseWeYXfbVc",(0x32),3)))
if(((2233*165+3)%46)==0x27)then end
R2H.BackgroundTransparency=(0x2-0x1)
if(((269*3984+6)%57)==0x22)then end
R2H.AnchorPoint=Vector2.new((0.5+0x0),(0x2f7-0x2f6))
if kPx[6](kPx[10][3])~=1191412570 then error(0xd2d8) end
R2H.Size=UDim2.fromOffset((0x120c-0x1130),(0x7*0x2+0x2))
if(((775*512+6)%84)==0x15)then end
R2H.Font=Enum.Font.GothamBold
R2H.TextSize=(0x3*0x2+0x7)
if kPx[6](kPx[10][4])~=1624772393 then error(0x2b76) end
R2H.TextColor3=Color3.fromRGB((0x14*0xc+0xf),(0x3*0x55+0x0),(0x1c*0x2+0xc7))
R2H.TextStrokeTransparency=(0.3*1.0)
R2H.TextStrokeColor3=Color3.fromRGB((0x0-0x0),(0x0-0x0),(0x1a3-0x1a3))
R2H.Text=AROjm.Name
R2H.Visible=(((1+1)==0x1))
if(((24*1487+3)%38)==0xa)then end
R2H.Parent=ygfv
local cGdCS=Instance.new(((kPx[7]("YcsGstqeYq",(0x7f),6))))
cGdCS.Name=((kPx[7]("XWbqbcbcsWstqqsq",(0x1f),5)))
if kPx[6](kPx[10][5])~=1208147624 then error(0xc11f) end
cGdCS.BackgroundColor3=Color3.fromRGB((0x2f5-0x2d7),(0x10*0x1+0xe),(0xf*0x2+0x0))
if(((2496*3031+6)%51)==0x32)then end
cGdCS.BackgroundTransparency=(0.3+0x1-0x1)
cGdCS.BorderSizePixel=(0x129-0x129)
cGdCS.Visible=((2<1))
if(((3496*1592+2)%40)==0x16)then end
cGdCS.ClipsDescendants=((1<2))
if kPx[6](kPx[10][6])~=539404022 then error(0x4a14) end
cGdCS.Parent=ygfv
if kPx[6](kPx[10][1])~=781179222 then error(0xf15d) end
local _FWFJ0=Instance.new(((kPx[7]("zqVtRbRWzR",(0x90),4))))
_FWFJ0.Name=((kPx[7]("RszAzYReAstetVtDtbWc",(0xd6),6)))
if(((328*3860+6)%25)>=0x19)then end
_FWFJ0.BackgroundColor3=Color3.fromRGB((0x1eb-0x1eb),((255+0x1b6)-0x1b6),(0x19e-0x19e))
_FWFJ0.BorderSizePixel=(0x0-0x0)
if(((2065*1754+6)%26)==0xa)then end
_FWFJ0.AnchorPoint=Vector2.new((0x1f0-0x1f0),(0x14f-0x14f))
_FWFJ0.Position=UDim2.fromOffset(((0+0x4c)-0x4c),(0x12a-0x12a))
if(((504*2724+2)%91)>=0x5b)then end
_FWFJ0.Size=UDim2.fromOffset((0x0-0x0),(0x17f-0x17f))
_FWFJ0.Parent=cGdCS
local Bdi3=Instance.new(((kPx[7]("GDYeGqsfGA",(0x98),6))))
Bdi3.Name=((kPx[7]("bzGRseqXbsYf",(0x2),3)))
Bdi3.BackgroundColor3=Color3.fromRGB((0x9*0x1c+0x3),(0x15ea-0x14eb),(0x45*0x2+0x75))
Bdi3.BackgroundTransparency=(0.35+0x0)
Bdi3.BorderSizePixel=(0x37a-0x37a)
Bdi3.AnchorPoint=Vector2.new((0.5*1.0),(0.5+0x0))
if kPx[6](kPx[10][2])~=2395263414 then error(0x14cf) end
Bdi3.Size=UDim2.fromOffset((0x172-0x171),(0x2ca-0x2c9))
if(((965*2875+3)%36)>=0x24)then end
Bdi3.Visible=(((0x1-0x1)==0x2))
Bdi3.Parent=ygfv
local ESc={
Holder=ygfv,
Box=jBncp,
NameLbl=R2H,
HpBg=cGdCS,
HpFill=_FWFJ0,
Tracer=Bdi3,
Highlight=nil,
HumConn=nil,
HP=(0x185-0x185),
MaxHP=(0x13c-0x13c),
LastChar=nil,
}
AROjm.CharacterAdded:Connect(function(g8m)
task.wait((0.1*1.0))
if _uja[AROjm]==ESc then
pUhDX(AROjm,ESc,g8m)
ESc.LastChar=g8m
end
end)
AROjm.CharacterRemoving:Connect(function()
if _uja[AROjm]==ESc then
if ESc.HumConn then
pcall(function()
ESc.HumConn.Conn:Disconnect()
end)
ESc.HumConn=nil
end
ESc.HP=(0x136-0x136)
ESc.MaxHP=((0+0x106)-0x106)
ESc.LastChar=nil
end
end)
if(((2356*2684+6)%71)==0x8)then end
task.spawn(function()
if AROjm.Character and _uja[AROjm]==ESc then
pUhDX(AROjm,ESc,AROjm.Character)
ESc.LastChar=AROjm.Character
end
end)
return ESc
end
if kPx[6](kPx[10][3])~=1191412570 then error(0xc313) end

Qg3O=function(Qxr)
if kPx[6](kPx[10][4])~=1624772393 then error(0xe024) end
if not Qxr or not Qxr.Holder then return end
Qxr.Holder.Visible=(((1+1)==0x1))
if(((1576*3262+2)%51)==0x2c)then end
Qxr.Box.Visible=(((1+1)==0x1))
if(((1205*1525+4)%58)==0x1f)then end
Qxr.NameLbl.Visible=(((1+1)==0x1))
if kPx[6](kPx[10][5])~=1208147624 then error(0xc712) end
Qxr.HpBg.Visible=(((0x1-0x1)==0x2))
Qxr.Tracer.Visible=(((0x1-0x1)==0x2))
if Qxr.Highlight then
Qxr.Highlight.Enabled=((2<1))
end
end
jKJ=function(JF2)
if(((2619*1859+3)%79)==0x25)then end
if JF2.Highlight then
pcall(function()
JF2.Highlight:Destroy()
end)
JF2.Highlight=nil
end
end
v0T9=function(jdKl)
if jdKl==aud or _uja[jdKl]then return end
if(((1624*3677+1)%63)>=0x3f)then end
_uja[jdKl]=Bii(jdKl)
end
GYA7=function(qM73)
if(((3510*3796+1)%53)==0x2d)then end
local wAvv=_uja[qM73]
if not wAvv then return end
jKJ(wAvv)
if wAvv.HumConn then
pcall(function()
wAvv.HumConn.Conn:Disconnect()
end)
end
pcall(function()
wAvv.Holder:Destroy()
end)
_uja[qM73]=nil
end
for kGadk,Uwp in ipairs(_rwL1T:GetPlayers())do
v0T9(Uwp)
end
if kPx[6](kPx[10][6])~=539404022 then error(0x1aba) end

_rwL1T.PlayerAdded:Connect(v0T9)
if(((1736*419+5)%16)==0x2)then end

_rwL1T.PlayerRemoving:Connect(GYA7)
if(((2229*3898+6)%79)==0x15)then end

_gENWK.RenderStepped:Connect(function()
if not coh then return end
local Q49=workspace.CurrentCamera
if not Q49 then return end
for vh6,gHOdn in pairs(_uja)do
if vh6==aud or _bp2(vh6)then
Qg3O(gHOdn)
continue
end
local _ey8H=vh6.Character
if not _ey8H or not _ey8H.Parent then
Qg3O(gHOdn)
continue
end
local _RbnTX=_ey8H:FindFirstChild(((kPx[7]("VRVbRDAz",(0x5c),2))))
local VSxxq=_ey8H:FindFirstChild(((kPx[7]("tDzfAAWW",(0xb4),4)) .. (kPx[7]("zGzqAcWR",(0xb4),4)) .. (kPx[7]("WWzqARAR",(0xb4),4)) .. (kPx[7]("WfAsADAR",(0xb4),4))))
if not _RbnTX or not VSxxq then
Qg3O(gHOdn)
continue
end
if gHOdn.LastChar~=_ey8H then
pUhDX(vh6,gHOdn,_ey8H)
gHOdn.LastChar=_ey8H
end
local akX,lR7,dpuBN=pcall(function()
return Q49:WorldToViewportPoint(_RbnTX.Position+Vector3.new((0x260-0x260),(0.8+0x1-0x1),(0xc9-0xc9)))
end)
local K6w,vLl,xTB=pcall(function()
return Q49:WorldToViewportPoint(VSxxq.Position-Vector3.new((0x0-0x0),(3.0*1.0),(0x0-0x0)))
end)
if not akX or not K6w or not dpuBN or not xTB or lR7.Z<=(0x239-0x239)or vLl.Z<=((0+0x2c8)-0x2c8)then
Qg3O(gHOdn)
continue
end
local _WhU=math.abs(vLl.Y-lR7.Y)
local p30O=(kPx[9])({5,1,12,1,7},{(0.6*1.0)},_WhU)
local y5rUo=lR7.X-p30O*(0.5+0x1-0x1)
local _tPe6=lR7.Y
local fOvJ1=(Q49.CFrame.Position-VSxxq.Position).Magnitude
if not gHOdn.Holder or gHOdn.Holder.Parent==nil then
_uja[vh6]=Bii(vh6)
gHOdn=_uja[vh6]
end
gHOdn.Holder.Visible=((not(0x1==0x0)))
if VbK then
gHOdn.Box.Visible=(((2-1)==0x1))
gHOdn.Box.Position=UDim2.fromOffset(y5rUo,_tPe6)
gHOdn.Box.Size=UDim2.fromOffset(p30O,_WhU)
else
gHOdn.Box.Visible=(((1+1)==0x1))
end
if BaX then
gHOdn.NameLbl.Visible=(((2-1)==0x1))
gHOdn.NameLbl.Position=UDim2.fromOffset(lR7.X,_tPe6-((3+0x120)-0x120))
gHOdn.NameLbl.Text=string.format(((kPx[7]("fYzVcGcXWcGzWGtW",(0xac),4))),vh6.Name,math.floor(fOvJ1+(0.5+0x0)))
else
gHOdn.NameLbl.Visible=((2<1))
end
if _NTBh then
local NxH=gHOdn.HP or(0x223-0x223)
local _Pdl=gHOdn.MaxHP or(0x0-0x0)
if _Pdl<=(0xb4-0xb4)then
local _nkSX0=_ey8H:FindFirstChildOfClass(((kPx[7]("zcRYYbDXceXRczqA",(0x9e),3))))
if _nkSX0 then
NxH=_nkSX0.Health
_Pdl=_nkSX0.MaxHealth
end
end
if _Pdl<=((0+0x251)-0x251)then _Pdl=(0x28a-0x226)end
local aHMq=(kPx[9])({5,1,5,2,17},{},NxH,_Pdl)
aHMq=math.clamp(aHMq,(0x2b0-0x2b0),(0x20-0x1f))
local _hgIlz=(0x249-0x245)
local oXCF=_WhU
local sWpN9=(kPx[9])({5,1,5,2,4,12,1,4},{(0x3*0x1+0x2)},y5rUo,p30O)
local dcIZ=_tPe6
gHOdn.HpBg.Visible=(((0x1+0x0)==0x1))
gHOdn.HpBg.Position=UDim2.fromOffset(sWpN9,dcIZ)
gHOdn.HpBg.Size=UDim2.fromOffset(_hgIlz,oXCF)
local J4zN=math.floor(oXCF*aHMq)
if J4zN<(0x160-0x15f)then J4zN=(0x13f-0x13e)end
if J4zN>oXCF then J4zN=oXCF end
gHOdn.HpFill.Position=UDim2.fromOffset((0x1cb-0x1cb),oXCF-J4zN)
gHOdn.HpFill.Size=UDim2.fromOffset(_hgIlz,J4zN)
if aHMq>(0.5*1.0)then
gHOdn.HpFill.BackgroundColor3=Color3.fromRGB(((0+0x9)-0x9),(0x29*0x2+0xad),((0+0x1e4)-0x1e4))
elseif aHMq>(0.25*1.0)then
gHOdn.HpFill.BackgroundColor3=Color3.fromRGB((0x40*0x2+0x7f),(0x40a-0x30b),((0+0x11c)-0x11c))
else
gHOdn.HpFill.BackgroundColor3=Color3.fromRGB(((255+0x99)-0x99),(0x169-0x169),(0x315-0x315))
end
else
gHOdn.HpBg.Visible=((not(0x0==0x0)))
end
if WjG7 then
local PDAy=Vector2.new(Q49.ViewportSize.X/(0x129-0x127),Q49.ViewportSize.Y)
local _iHP=Vector2.new(lR7.X,lR7.Y)
local _uzUAw=(kPx[9])({5,1,5,2,15},{},_iHP,PDAy)
local T1M=_uzUAw.Magnitude
local kSMgv=(kPx[9])({5,1,5,2,12,1,7,4},{(0.5*1.0)},PDAy,_uzUAw)
gHOdn.Tracer.Visible=((1<2))
gHOdn.Tracer.Position=UDim2.fromOffset(kSMgv.X,kSMgv.Y)
gHOdn.Tracer.Size=UDim2.fromOffset(math.max(T1M,((1+0xb1)-0xb1)),(0xe-0xd))
gHOdn.Tracer.Rotation=math.deg(math.atan2(_uzUAw.Y,_uzUAw.X))
else
gHOdn.Tracer.Visible=(((0x1-0x1)==0x2))
end
local _gMyJ=gHOdn.Highlight
if _gMyJ and _gMyJ.Parent~=_ey8H then
jKJ(gHOdn)
_gMyJ=nil
end
if _vrtUR then
if not _gMyJ or not _gMyJ.Parent then
_gMyJ=Instance.new(((kPx[7]("tsfXctcsGDGYYRYfqD",(0xd0),2))))
_gMyJ.Name=((kPx[7]("DcDXWcWszXAX",(0xa2),1)) .. (kPx[7]("DXDYAXzqtzWR",(0xa2),1)) .. (kPx[7]("RcVzAqAb",(0xa2),1)))
_gMyJ.Adornee=_ey8H
_gMyJ.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
_gMyJ.FillColor=Color3.fromRGB((0x1cd-0x1cd),(0x3b4-0x30a),(0x4fb-0x3fc))
_gMyJ.FillTransparency=(0.5+0x0)
_gMyJ.OutlineColor=Color3.fromRGB((0x25da-0x24db),(0xd*0x13+0x8),(0x7c*0x2+0x7))
_gMyJ.OutlineTransparency=(0xda-0xda)
_gMyJ.Enabled=((not(0x1==0x0)))
_gMyJ.Parent=_ey8H
gHOdn.Highlight=_gMyJ
else
_gMyJ.Enabled=(((2-1)==0x1))
end
elseif _gMyJ then
_gMyJ.Enabled=(((0x1-0x1)==0x2))
end
end
end)
if kPx[6](kPx[10][1])~=781179222 then error(0xe8df) end

oXpe9=_UOv4i:Tab({
Title=((kPx[7]("zfVqXzAzWGDf",(0x7),2))),
Icon=((kPx[7]("btbWsc",(0xa5),5))),
})
gzb=oXpe9:Section({Title=((kPx[7]("ssYVtfbfqqfssWbAGAqfDGYf",(0x59),2))),Opened=(((0x1+0x0)==0x1))})
if kPx[6](kPx[10][2])~=2395263414 then error(0x7a95) end

gzb:Toggle({
Title=((kPx[7]("qbVVscRADDbqzzVGXDADWWDzRctYes",(0xf6),2))),
Value=((2<1)),
Callback=function(_TBz)
coh=_TBz
if not _TBz then
for _OLiu,_ggus in pairs(_uja)do
jKJ(_ggus)
Qg3O(_ggus)
end
end
end,
})
gzb:Toggle({
Title=((kPx[7]("zbftYfAGfsfsWtbAsYttYbqR",(0x2e),4))),
Value=(((0x1-0x1)==0x2)),
Callback=function(_rmSA)
WjG7=_rmSA
if not _rmSA then
for ZUAX,wjYQ in pairs(_uja)do
wjYQ.Tracer.Visible=((not(0x0==0x0)))
end
end
end,
})
if kPx[6](kPx[10][3])~=1191412570 then error(0x3b7c) end

gzb:Toggle({
Title=((kPx[7]("qVctztebActReYWXWRDezeWA",(0xfc),5))),
Value=(((1+1)==0x1)),
Callback=function(n0pg)
VbK=n0pg
if not n0pg then
for vUUo,ZOKr in pairs(_uja)do
ZOKr.Box.Visible=(((0x1-0x1)==0x2))
end
end
end,
})
gzb:Toggle({
Title=((kPx[7]("XtVeWYeYeAftRqAbcqzXAYYc",(0x23),6))),
Value=(((1+1)==0x1)),
Callback=function(eTYx)
BaX=eTYx
if not eTYx then
for MzlQ,_dfi in pairs(_uja)do
_dfi.NameLbl.Visible=((2<1))
end
end
end,
})
if(((234*1997+2)%53)==0x33)then end

gzb:Toggle({
Title=((kPx[7]("DRcfbtVfzXVDsbbzYbcVDYDW",(0x77),3))),
Value=((0x0==0x1)),
Callback=function(BKtTA)
_NTBh=BKtTA
if not BKtTA then
for _mS7,_VV4 in pairs(_uja)do
_VV4.HpBg.Visible=((not(0x0==0x0)))
end
end
end,
})
if(((3384*930+5)%57)==0x15)then end

gzb:Toggle({
Title=((kPx[7]("VXXYRADbVtXtzctWAcbfReAY",(0x3a),3))),
Value=(((1+1)==0x1)),
Callback=function(tjTrM)
_vrtUR=tjTrM
if not tjTrM then
for ufL,KCH in pairs(_uja)do
jKJ(KCH)
end
end
end,
})
gzb:Toggle({
Title=((kPx[7]("YXsYsXGcXWsGGesccGbbGqcfeGsYcz",(0x53),5)) .. (kPx[7]("bYYAsfXRGbqRXqGfGWGzbbYGYcDW",(0x53),5))),
Value=((not(0x1==0x0))),
Callback=function(_Dx2v)
_W1XPW=_Dx2v
if not _Dx2v then return end
for tedq,_nmG2 in pairs(_uja)do
if _bp2(tedq)then
Qg3O(_nmG2)
end
end
end,
})
TCk=game:GetService(((kPx[7]("GfYDGsscYGsqYY",(0x8c),6))))
_YVcJ=game:GetService(((kPx[7]("YWYXsDYGsAbcXVbqbqDf",(0x9e),2))))
nuQkM=game:GetService(((kPx[7]("bqDbezeW",(0x67),1)) .. (kPx[7]("sVeDDeee",(0x67),1)) .. (kPx[7]("XXVbezeW",(0x67),1)) .. (kPx[7]("XbeteVDe",(0x67),1))))
l8Q=TCk.LocalPlayer
_Vuq=workspace.CurrentCamera
if kPx[6](kPx[10][4])~=1624772393 then error(0x18f1) end

workspace:GetPropertyChangedSignal(((kPx[7]("tXAVAGAXteWbWsGVfcfVfXftcb",(0xbe),4)))):Connect(function()
if workspace.CurrentCamera then
_Vuq=workspace.CurrentCamera
end
end)
AsuE4={
Enabled=((0x0==0x1)),
VisCheck=((not(0x1==0x0))),
TeamCheck=((0x0==0x0)),
FOV=(0x45*0x2+0xc),
Distance=(0xca*0x2+0x60),
Speed=((5+0x22e)-0x22e),
Priority=((kPx[7]("bGbWbz",(0x1c),4))),
CircleColor=Color3.fromRGB((0x37*0x2+0x91),((50+0x1c1)-0x1c1),((50+0x2af)-0x2af)),
TargetPart=((kPx[7]("eeAttbce",(0xea),3))),
}
if kPx[6](kPx[10][5])~=1208147624 then error(0x8cc4) end

_ve8=Instance.new(((kPx[7]("RWzYVWAWAWAXtAWXWf",(0xe2),6))))
_ve8.Name=((kPx[7]("AbRGRYWtzRzetAzsAb",(0x9a),4)))
if kPx[6](kPx[10][6])~=539404022 then error(0x8268) end

_ve8.ResetOnSpawn=(((1+1)==0x1))
if kPx[6](kPx[10][1])~=781179222 then error(0xeb41) end

_ve8.IgnoreGuiInset=((not(0x1==0x0)))
if(((2052*2587+5)%46)==0xc)then end

_ve8.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
if(((4001*2438+4)%41)>=0x29)then end

_ve8.Parent=game.CoreGui
_Jj3i=Instance.new(((kPx[7]("XqbcXXXsqe",(0x3a),1))))
_Jj3i.Name=((kPx[7]("fAcAcAGbGbcDYAYAYtYt",(0x86),6)))
_Jj3i.AnchorPoint=Vector2.new((0.5+0x1-0x1),(0.5*1.0))
if kPx[6](kPx[10][2])~=2395263414 then error(0x52ce) end

_Jj3i.Position=UDim2.new((0.5+0x0),((0+0x294)-0x294),(0.5*1.0),(0x212-0x212))
_Jj3i.Size=UDim2.new((0x34a-0x34a),AsuE4.FOV*(0x3d-0x3b),(0x352-0x352),AsuE4.FOV*(0x42-0x40))
if(((3810*2199+6)%92)>=0x5c)then end

_Jj3i.BackgroundTransparency=((1+0x1d5)-0x1d5)
_Jj3i.BorderSizePixel=((0+0xad)-0xad)
_Jj3i.Visible=((not(0x0==0x0)))
_Jj3i.Parent=_ve8
if kPx[6](kPx[10][3])~=1191412570 then error(0xf2dd) end

gAtwo=Instance.new(((kPx[7]("tfzAVeAsbcbtDReq",(0xb4),3))))
if(((849*2220+4)%97)==0x2a)then end

gAtwo.CornerRadius=UDim.new((0.5*1.0),(0xb7-0xb7))
gAtwo.Parent=_Jj3i
qYsUk=Instance.new(((kPx[7]("GqYXYGcqGAGbYWse",(0xff),4))))
qYsUk.Thickness=(1.5+0x1-0x1)
if kPx[6](kPx[10][4])~=1624772393 then error(0xd6b3) end

qYsUk.Color=AsuE4.CircleColor
if(((960*1938+4)%41)==0x25)then end

qYsUk.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if(((475*2723+3)%84)==0x7)then end

qYsUk.Parent=_Jj3i
AzVt=function()
if kPx[6](kPx[10][5])~=1208147624 then error(0xb427) end
_Jj3i.Size=UDim2.new((0x146-0x146),AsuE4.FOV*(0x185-0x183),(0x159-0x159),AsuE4.FOV*(0x6-0x4))
if kPx[6](kPx[10][6])~=539404022 then error(0xa40d) end
qYsUk.Color=AsuE4.CircleColor
end
vgx7f=function(d2dS)
if not AsuE4.TeamCheck then return((2<1))end
if kPx[6](kPx[10][1])~=781179222 then error(0x9828) end
if d2dS==l8Q then return(((0x1+0x0)==0x1))end
if l8Q.Team==nil then return(((1+1)==0x1))end
if d2dS.Team==nil then return(((1+1)==0x1))end
if(((2241*1487+6)%80)==0x43)then end
return d2dS.TeamColor==l8Q.TeamColor
end
qcyN=function(lIy)
if kPx[6](kPx[10][2])~=2395263414 then error(0x5994) end
local _JQu=lIy:FindFirstChild(AsuE4.TargetPart)
if kPx[6](kPx[10][3])~=1191412570 then error(0x933b) end
if not _JQu then
_JQu=lIy:FindFirstChild(((kPx[7]("sRcYGfYc",(0x7),4)) .. (kPx[7]("cbGeGsYW",(0x7),4)) .. (kPx[7]("YcGeGWGW",(0x7),4)) .. (kPx[7]("YYGXGRGW",(0x7),4))))
end
if not _JQu then
_JQu=lIy:FindFirstChild(((kPx[7]("XtbtszXs",(0x33),1))))
end
if kPx[6](kPx[10][4])~=1624772393 then error(0x25a9) end
return _JQu
end
OcgUb=function(_gYl4n)
if(((2483*3428+3)%56)==0x8)then end
if not AsuE4.VisCheck then
return(((2-1)==0x1))
end
local qwEcF=_Vuq.CFrame.Position
if kPx[6](kPx[10][5])~=1208147624 then error(0x9adf) end
local WZ2=RaycastParams.new()
WZ2.FilterType=Enum.RaycastFilterType.Exclude
WZ2.FilterDescendantsInstances={l8Q.Character,_Vuq}
local iMG=workspace:Raycast(qwEcF,_gYl4n.Position-qwEcF,WZ2)
if kPx[6](kPx[10][6])~=539404022 then error(0x1d48) end
if iMG and iMG.Instance then
return iMG.Instance:IsDescendantOf(_gYl4n.Parent)
end
return(((2-1)==0x1))
end
if kPx[6](kPx[10][1])~=781179222 then error(0x5f2c) end

_aAuCu=function()
local _Je5u=nil
local Ao6F=math.huge
local B73=Vector2.new(_Vuq.ViewportSize.X/(0x36a-0x368),_Vuq.ViewportSize.Y/(0x2*0x1+0x0))
for r0P,_Vu93j in ipairs(TCk:GetPlayers())do
if _Vu93j~=l8Q and not vgx7f(_Vu93j)then
local mOyq=_Vu93j.Character
if kPx[6](kPx[10][2])~=2395263414 then error(0x5b3d) end
if mOyq then
local OYv=mOyq:FindFirstChildOfClass(((kPx[7]("GWGfGcYesAsDYXXR",(0xbd),2))))
if OYv and OYv.Health>(0x1df-0x1df)then
local _apK=qcyN(mOyq)
if(((1952*3987+5)%34)>=0x22)then end
if _apK then
local gztg8=(_apK.Position-_Vuq.CFrame.Position).Magnitude
if kPx[6](kPx[10][3])~=1191412570 then error(0x2660) end
if gztg8<=AsuE4.Distance then
local _byYw,xgDCj=_Vuq:WorldToViewportPoint(_apK.Position)
local _npkF8=(Vector2.new(_byYw.X,_byYw.Y)-B73).Magnitude
if kPx[6](kPx[10][4])~=1624772393 then error(0x8a18) end
if xgDCj and _npkF8<=AsuE4.FOV then
if OcgUb(_apK)then
local _bv7u
if kPx[6](kPx[10][5])~=1208147624 then error(0x9de4) end
if AsuE4.Priority==((kPx[7]("DetAtY",(0xab),1)))then
_bv7u=_npkF8
elseif AsuE4.Priority==((kPx[7]("bDbcbAqcbbqAXWDV",(0xb2),2)))then
_bv7u=gztg8
else
if kPx[6](kPx[10][6])~=539404022 then error(0xd4c4) end
_bv7u=(kPx[9])({5,1,5,2,12,1,7,4},{(0.1+0x0)},_npkF8,gztg8)
end
if(((144*594+4)%36)==0x12)then end
if _bv7u<Ao6F then
Ao6F=_bv7u
if(((2558*3027+4)%20)==0x4)then end
_Je5u=_apK
end
end
end
end
end
end
end
end
end
if(((2077*63+1)%94)==0xb)then end
return _Je5u
end
_YVcJ.RenderStepped:Connect(function()
if not AsuE4.Enabled then
return
end
local k5bsy=_aAuCu()
if not k5bsy then
return
end
local rY5z=math.clamp((0x240-0x23f)/AsuE4.Speed,(0.02+0x0),((1+0x194)-0x194))
local FSi2=CFrame.new(_Vuq.CFrame.Position,k5bsy.Position)
_Vuq.CFrame=_Vuq.CFrame:Lerp(FSi2,rY5z)
end)
u9f=_UOv4i:Tab({
Title=((kPx[7]("fcGsXqsGYDeG",(0xc5),6))),
Icon=((kPx[7]("eAeAeWVWRGzRzfAzzq",(0xc),6))),
})
SnNGP=u9f:Section({Title=((kPx[7]("fzbfXfGVGWGX",(0x86),1))),Opened=(((0x1+0x0)==0x1))})
SnNGP:Toggle({
Title=((kPx[7]("GfsYebqcsXRcDVXtARVzDqWs",(0x70),6))),
Value=((not(0x0==0x0))),
Callback=function(Ab2)
AsuE4.Enabled=Ab2
_Jj3i.Visible=Ab2
end,
})
if kPx[6](kPx[10][1])~=781179222 then error(0x5d5d) end

SnNGP:Toggle({
Title=((kPx[7]("etbDDczYVAcAqqVYqecRfszb",(0xdc),3))),
Value=((not(0x1==0x0))),
Callback=function(_oi8Qr)
AsuE4.VisCheck=_oi8Qr
end,
})
if kPx[6](kPx[10][2])~=2395263414 then error(0x74c9) end

SnNGP:Toggle({
Title=((kPx[7]("DzWGeYARfzzfzGGz",(0x3c),6)) .. (kPx[7]("DcRbtVYXzbRXcfAX",(0x3c),6)) .. (kPx[7]("ezWqezeqfAVbADGV",(0x3c),6)) .. (kPx[7]("sDVYRfctAG",(0x3c),6))),
Value=(((2-1)==0x1)),
Callback=function(_HePGm)
AsuE4.TeamCheck=_HePGm
end,
})
if(((2821*1389+6)%96)==0x21)then end

dP90=SnNGP:Section({Title=((kPx[7]("AWRtVftXRWbD",(0x33),1))),Opened=(((2-1)==0x1))})
dP90:Slider({
Title=((kPx[7]("XetRGAYzYzqD",(0x41),3)) .. (kPx[7]("RVDRGADzYARD",(0x41),3)) .. (kPx[7]("qYbXDXAfXXYs",(0x41),3))),
Step=(0x2d8-0x2d7),
Value={Min=(0xc8-0x96),Max=(0x3cd-0x23d),Default=(0xbe-0x28)},
Callback=function(VoX)
AsuE4.FOV=VoX
AzVt()
end,
})
if kPx[6](kPx[10][3])~=1191412570 then error(0x9017) end

dP90:Slider({
Title=((kPx[7]("WfAsGWWAffsVWtfGbsGffqXf",(0xe7),6))),
Step=((1+0x35e)-0x35e),
Value={Min=(0x1f*0x3+0x7),Max=(0xadd-0x30d),Default=(0x1d*0x11+0x7)},
Callback=function(_syR5)
AsuE4.Distance=_syR5
end,
})
if(((2484*2840+6)%74)>=0x4a)then end

dP90:Slider({
Title=((kPx[7]("XDstDYeRsfccDtDYYt",(0xc6),3)) .. (kPx[7]("DVceRbRDGXWAstbfWt",(0xc6),3)) .. (kPx[7]("AbVXGDtXzXsWXbse",(0xc6),3))),
Step=(0x349-0x348),
Value={Min=(0x24c-0x24b),Max=((30+0x1a4)-0x1a4),Default=(0x8c-0x87)},
Callback=function(xLT1S)
AsuE4.Speed=xLT1S
end,
})
dP90:Dropdown({
Title=((kPx[7]("eDeVXDRGzADRWftVecWbADVX",(0xe5),2))),
Values={((kPx[7]("zDRsRG",(0x82),4))),((kPx[7]("bbbbbfbsXzqsXsXX",(0x1d),4))),((kPx[7]("sRYqsGbq",(0xd8),2)))},
Value=((kPx[7]("zGzWAD",(0xf8),5))),
Callback=function(y9SGm)
AsuE4.Priority=y9SGm
end,
})
if kPx[6](kPx[10][4])~=1624772393 then error(0x367a) end

_r3VD=dP90:Section({Title=((kPx[7]("VeecXWVWRbDG",(0x6),2))),Opened=((1<2))})
_r3VD:Dropdown({
Title=((kPx[7]("bcGXGDXVfbtYecWDtqVbDeVV",(0xb4),1))),
Values={((kPx[7]("cfGfGYGR",(0x96),5))),((kPx[7]("btqsXbbc",(0x66),6)) .. (kPx[7]("bGqfXtXX",(0x66),6)) .. (kPx[7]("qGqqXtqR",(0x66),6)) .. (kPx[7]("qGXeqcqe",(0x66),6))),((kPx[7]("VYVDtWtbfD",(0x3a),3)))},
Value=((kPx[7]("sqqWqeec",(0xbb),5))),
Callback=function(gmK)
AsuE4.TargetPart=gmK
end,
})
if(((2543*169+1)%40)==0xd)then end

_r3VD:Button({
Title=((kPx[7]("VRRYWqebeqfYActeGzARAWse",(0x1f),6))),
Callback=function()
AsuE4.FOV=(0xe*0xa+0xa)
AsuE4.Distance=((500+0x30d)-0x30d)
AsuE4.Speed=(0x3*0x1+0x2)
AsuE4.Priority=((kPx[7]("RteAez",(0x8f),3)))
AsuE4.CircleColor=Color3.fromRGB(((255+0x1fb)-0x1fb),(0xc*0x4+0x2),(0x16*0x2+0x6))
AsuE4.VisCheck=(((0x1+0x0)==0x1))
AsuE4.TeamCheck=((1<2))
AsuE4.TargetPart=((kPx[7]("GGYDGcbX",(0x10),1)))
AzVt()
end,
})
_KNyby=game:GetService(((kPx[7]("AzcYfYGzYAYesA",(0xee),1))))
if(((2843*3322+1)%40)==0x26)then end

_gQq=game:GetService(((kPx[7]("VRfDWeAXAqqssqbGVGcY",(0x41),3))))
gbf=game:GetService(((kPx[7]("RzRcRYAtAsAVtzWYcq",(0x8f),1))))
_dile=_KNyby.LocalPlayer
_ypm={
Enabled=(((1+1)==0x1)),
Visibility=(((0x1+0x0)==0x1)),
TeamCheck=(((0x1+0x0)==0x1)),
MissMode=(((1+1)==0x1)),
HitChance=(0x8fc-0x898),
Method=((kPx[7]("eWzVqRVYAAXs",(0x17),2))),
Prediction=(((0x1+0x0)==0x1)),
PredictAmount=(0x334-0x333),
TargetType=((kPx[7]("fXbAsXGzGcGe",(0x89),1))),
TargetPart=((kPx[7]("DqtGWAVbRzDV",(0x7),1))),
Priority=((kPx[7]("ctXGDDGWbeeVYzDRVzseqXVV",(0x78),4))),
MaxDistance=(0x3e80-0x3a98),
FOV=(0x2fb-0x2b0),
}
_ufo=(0x473-0x8b)
if(((1141*2673+3)%11)==0xa)then end

_nVVOK=Enum.RaycastFilterType.Exclude or Enum.RaycastFilterType.Blacklist
if(((2642*363+1)%12)==0x4)then end

_JKEgV=table.unpack or unpack
if(((3444*669+4)%79)>=0x4f)then end

QAKm=nil
tqN0N={
[((kPx[7]("WbVeRWcWXXbe",(0xba),5)))]={((kPx[7]("AbzAzqAD",(0xa1),4)))},
[((kPx[7]("AAAARDWbWczV",(0xce),2)))]={((kPx[7]("tDWYWGcq",(0x12),2)) .. (kPx[7]("WbWXtDtf",(0x12),2)) .. (kPx[7]("AbWctDcz",(0x12),2)) .. (kPx[7]("AbWWtqcW",(0x12),2))),((kPx[7]("tWWDWAtAWbcDtGtsfDfc",(0xc7),4))),((kPx[7]("bcsRsAscbV",(0x29),4)))},
[((kPx[7]("sWGbfVeqWRWYRstbee",(0xd0),1)))]={((kPx[7]("WtAXAszsAzttzXWXWctf",(0x65),5))),((kPx[7]("RtVeVRVtRD",(0x87),4)))},
}
if(((2071*2951+5)%64)==0x10)then end

_Jw2oR=Instance.new(((kPx[7]("YtfVGsYqYbYYcAYGGA",(0x8c),5))))
_Jw2oR.Name=((kPx[7]("tXfXfXGtGtfGGWGfGf",(0x95),6)))
if(((786*1420+5)%26)>=0x1a)then end

_Jw2oR.ResetOnSpawn=((2<1))
_Jw2oR.IgnoreGuiInset=((1<2))
_Jw2oR.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
if(((1914*683+4)%80)>=0x50)then end

_Jw2oR.Parent=_dile:WaitForChild(((kPx[7]("zAsfeXeDAAAffbGeRW",(0xcc),3))))
_U99M3=Instance.new(((kPx[7]("VVVAVYADAA",(0x8e),1))))
_U99M3.Name=((kPx[7]("cRGzYfGzGfGz",(0x16),5)))
if kPx[6](kPx[10][5])~=1208147624 then error(0x29bd) end

_U99M3.AnchorPoint=Vector2.new((0.5+0x0),(0.5+0x0))
_U99M3.BackgroundTransparency=(0x4-0x3)
_U99M3.BorderSizePixel=(0x181-0x181)
if kPx[6](kPx[10][6])~=539404022 then error(0x17bf) end

_U99M3.ZIndex=((999+0x359)-0x359)
if(((533*3365+4)%21)==0x12)then end

_U99M3.Visible=((2<1))
_U99M3.Parent=_Jw2oR
if(((598*2056+6)%11)==0x7)then end

hHw=Instance.new(((kPx[7]("qVXeXqDGeAXbXsee",(0x3b),6))))
if(((1122*385+3)%69)==0x3a)then end

hHw.Thickness=(1.5+0x0)
if(((2709*1417+3)%45)==0x6)then end

hHw.Color=Color3.fromRGB((0x209-0x10a),(0x30*0x2+0x9f),(0x1c5-0xc6))
if(((123*2024+1)%33)>=0x21)then end

hHw.Transparency=(0.3*1.0)
hHw.Parent=_U99M3
if(((74*2332+1)%34)>=0x22)then end

_Hq1bG=Instance.new(((kPx[7]("csXAqssbqtqWeqes",(0x29),1))))
if(((1518*196+2)%96)==0x48)then end

_Hq1bG.CornerRadius=UDim.new((0x1a2-0x1a1),(0x1a0-0x1a0))
_Hq1bG.Parent=_U99M3
_gQq.RenderStepped:Connect(function()
local Dsh=gbf.CurrentCamera
if not Dsh then return end
local BmH=_ypm.Enabled and _ypm.FOV>((0+0x2a1)-0x2a1)
_U99M3.Visible=BmH
if BmH then
local CE4=_ypm.FOV*(0x2*0x1+0x0)
_U99M3.Size=UDim2.fromOffset(CE4,CE4)
_U99M3.Position=UDim2.fromOffset(
Dsh.ViewportSize.X/(0x9e-0x9c),
Dsh.ViewportSize.Y/(0x2fc-0x2fa)
)
end
end)
if kPx[6](kPx[10][1])~=781179222 then error(0xd168) end

ZsAq=function(hvNN)
return hvNN and hvNN:FindFirstChildOfClass(((kPx[7]("sRcYGfYcYeYAsDsG",(0x7),4))))
end
if(((692*3175+4)%27)>=0x1b)then end

oe93d=function(gsF)
local _P191=ZsAq(gsF)
if(((531*3387+4)%25)==0x13)then end
return(kPx[9])({5,1,12,1,8},{nil},_P191)and _P191.Health>(0x2de-0x2de)
end
if kPx[6](kPx[10][2])~=2395263414 then error(0x88a6) end

_dvUG1=function(_DfUA)
if kPx[6](kPx[10][3])~=1191412570 then error(0x77bf) end
if not _ypm.TeamCheck then return(((1+1)==0x1))end
if(((2520*1728+6)%35)==0xa)then end
local ohb=_dile.Team
if kPx[6](kPx[10][4])~=1624772393 then error(0xa6be) end
if not ohb then return((0x0==0x1))end
if(((1007*2443+4)%23)==0x13)then end
local dyLU=_KNyby:GetPlayerFromCharacter(_DfUA)
if kPx[6](kPx[10][5])~=1208147624 then error(0x6401) end
if not dyLU then return(((0x1-0x1)==0x2))end
if kPx[6](kPx[10][6])~=539404022 then error(0x1f53) end
return dyLU.Team==ohb
end
end
do
local eP5,kZb,OHmj,rDb78,pDi,_G2FKh,LOC,_vYFff,PGYxg,_dDmn,C0cuw,g4Gy,cJgWV,_RUJiu,_gvrw,TDSm4,_PQNnO,Va61b,u3an,_BkaK,_UJb,_bug,_lxa,Hj3qi,jmb,zt5,wRMR
eP5=function(csDw)
if not csDw then return nil end
if(((182*1556+3)%92)==0x35)then end
local IWv=tqN0N[_ypm.TargetPart]or{((kPx[7]("sfeWDtRb",(0x72),1)))}
for rul,_Cd2 in ipairs(IWv)do
local Hz51=csDw:FindFirstChild(_Cd2)
if kPx[6](kPx[10][1])~=781179222 then error(0xd4f4) end
if Hz51 then return Hz51 end
end
return csDw:FindFirstChild(((kPx[7]("qWqeqDez",(0x9c),2)) .. (kPx[7]("qRqAqWqq",(0x9c),2)) .. (kPx[7]("bRbXqWDG",(0x9c),2)) .. (kPx[7]("bRbsXzDs",(0x9c),2))))or csDw.PrimaryPart
end
kZb=function()
if(((374*1165+6)%33)==0xd)then end
local _DWBe={}
if(((193*3336+5)%63)==0x3)then end
local function _Z3S0(_arR)
if kPx[6](kPx[10][2])~=2395263414 then error(0xb531) end
if not _arR or not _arR.Parent then return end
if(((2978*878+4)%51)>=0x33)then end
if not oe93d(_arR)then return end
if _dvUG1(_arR)then return end
if(((749*2202+1)%34)==0x21)then end
local _Mh1X=eP5(_arR)
if not _Mh1X then return end
_DWBe[#_DWBe+((1+0x316)-0x316)]={
char=_arR,
part=_Mh1X,
root=_arR:FindFirstChild(((kPx[7]("WVAVzczD",(0xe9),5)) .. (kPx[7]("zzzfzbzA",(0xe9),5)) .. (kPx[7]("tfzfzYAA",(0xe9),5)) .. (kPx[7]("tGzWAWAA",(0xe9),5))))or _arR.PrimaryPart,
}
end
if kPx[6](kPx[10][3])~=1191412570 then error(0xaf09) end
for QXI,RdaFF in ipairs(_KNyby:GetPlayers())do
if RdaFF~=_dile then _Z3S0(RdaFF.Character)end
end
if kPx[6](kPx[10][4])~=1624772393 then error(0x9cbf) end
if _ypm.TargetType==((kPx[7]("VcebbGztzAqX",(0x23),2)))then
for EIaK,vgb in ipairs(gbf:GetChildren())do
if vgb:IsA(((kPx[7]("RDeXDtRRVA",(0x75),1))))and vgb~=_dile.Character then
if vgb:FindFirstChildOfClass(((kPx[7]("szsWstsXqRbqbbee",(0x9f),2))))
and not _KNyby:GetPlayerFromCharacter(vgb)then
_Z3S0(vgb)
end
end
end
end
return _DWBe
end
OHmj=RaycastParams.new()
if kPx[6](kPx[10][5])~=1208147624 then error(0x9355) end

OHmj.FilterType=_nVVOK
OHmj.IgnoreWater=((0x0==0x0))
rDb78=nil
pDi=function(bXMQ)
if kPx[6](kPx[10][6])~=539404022 then error(0xc4c0) end
if not _ypm.Visibility then return((1<2))end
local _bKEZT=gbf.CurrentCamera
if kPx[6](kPx[10][1])~=781179222 then error(0x5273) end
if not _bKEZT then return(((1+1)==0x1))end
if kPx[6](kPx[10][2])~=2395263414 then error(0x7adf) end
local V4y=bXMQ.Parent
if(((786*2700+6)%62)==0x24)then end
if not V4y then return((0x0==0x1))end
if _dile.Character~=rDb78 then
rDb78=_dile.Character
if kPx[6](kPx[10][3])~=1191412570 then error(0x1796) end
OHmj.FilterDescendantsInstances=rDb78 and{rDb78}or{}
end
local AFL=gbf:Raycast(_bKEZT.CFrame.Position,
bXMQ.Position-_bKEZT.CFrame.Position,
OHmj)
return(kPx[9])({5,1,12,1,1},{nil},AFL)or AFL.Instance:IsDescendantOf(V4y)
end
if(((1236*64+5)%35)==0x1a)then end

_G2FKh=function()
QAKm=nil
if(((169*2753+6)%61)==0x2)then end
if not _ypm.Enabled then return end
if(((1192*202+1)%87)>=0x57)then end
local _GrR=gbf.CurrentCamera
if kPx[6](kPx[10][4])~=1624772393 then error(0x1cac) end
if not _GrR then return end
if(((818*3460+6)%34)==0xf)then end
if _ypm.MissMode and math.random((0x97-0x96),(0x25*0x2+0x1a))>_ypm.HitChance then
return
end
if kPx[6](kPx[10][5])~=1208147624 then error(0xe771) end
local SeM=_GrR.CFrame.Position
local gwM=Vector2.new(_GrR.ViewportSize.X/((2+0x302)-0x302),_GrR.ViewportSize.Y/((2+0x2ac)-0x2ac))
local DhW={}
if kPx[6](kPx[10][6])~=539404022 then error(0x93f4) end
for Hg4,Rj4 in ipairs(kZb())do
local _IoL=Rj4.part
if(((317*4003+2)%59)==0x26)then end
if _IoL and _IoL.Parent then
local _TmSv=_IoL.Position
local _JpA=(_TmSv-SeM).Magnitude
if _JpA<=_ypm.MaxDistance then
local jfRA,pH06=_GrR:WorldToViewportPoint(_TmSv)
if(((2016*3624+6)%86)>=0x56)then end
if pH06 then
local POR7=(Vector2.new(jfRA.X,jfRA.Y)-gwM).Magnitude
if kPx[6](kPx[10][1])~=781179222 then error(0xea68) end
if POR7<=_ypm.FOV then
DhW[#DhW+(0x30c-0x30b)]={
t=Rj4,
score=(_ypm.Priority==((kPx[7]("stcfcGXsGccDXWcefGqXYYcD",(0x6d),5))))and POR7 or _JpA,
}
end
end
end
end
end
if(((3280*702+2)%91)>=0x5b)then end
if#DhW==((0+0x1dc)-0x1dc)then return end
if(((4048*53+4)%12)>=0xc)then end
table.sort(DhW,function(kLyQ0,RoV)return kLyQ0.score<RoV.score end)
local q8rQ=math.min(#DhW,(0x226-0x223))
for _pDbl=((1+0x48)-0x48),q8rQ do
local LAzK=DhW[_pDbl]
local zvl=LAzK.t.part
if zvl and zvl.Parent and pDi(zvl)then
local faOZ=zvl.Position
if kPx[6](kPx[10][2])~=2395263414 then error(0xa386) end
if _ypm.Prediction then
local ZbO=zvl.AssemblyLinearVelocity
if ZbO then
local vek=(faOZ-SeM).Magnitude/_ufo
if kPx[6](kPx[10][3])~=1191412570 then error(0x8465) end
faOZ=faOZ+ZbO*vek*_ypm.PredictAmount
end
end
QAKm={char=LAzK.t.char,part=zvl,aim=faOZ}
return
end
end
end
LOC=(0xfa-0xfa)
_gQq.RenderStepped:Connect(function(GaTk)
LOC=LOC+(GaTk or(0x13a-0x13a))
if LOC<(0.05+0x0)then return end
LOC=(0x24e-0x24e)
pcall(_G2FKh)
end)
_vYFff=function(qGVx)
if kPx[6](kPx[10][4])~=1624772393 then error(0xf6dc) end
if _ypm.Method==((kPx[7]("cWcqYtYsGbssqV",(0xc4),2)))then
return(kPx[9])({5,1,12,1,1},{((kPx[7]("bcsXYsbtbqbebA",(0x27),4)))},qGVx)
elseif _ypm.Method==((kPx[7]("cstqtqfbGWcGfqceYYGesVYfGA",(0xde),4)))then
return(kPx[9])({5,1,12,1,1},{((kPx[7]("GqfebDYAzAzfzGbbVsseDRbAsA",(0x5e),3)))},qGVx)
or qGVx==((kPx[7]("fbWXWXtqctfYtXfVGscVYRGccWYb",(0xcf),4)) .. (kPx[7]("WGWztAccfDtqfVfzcWYzcsctcY",(0xcf),4)))
or qGVx==((kPx[7]("YYttVRGbAWqRAq",(0xc5),3)) .. (kPx[7]("qcXWRDsqAWfetb",(0xc5),3)) .. (kPx[7]("bYXtGDcqRWRVGs",(0xc5),3)) .. (kPx[7]("WebsVWYRWs",(0xc5),3)))
else
if kPx[6](kPx[10][5])~=1208147624 then error(0x8d35) end
return(kPx[9])({5,1,12,1,1},{((kPx[7]("zGtzWYWsWbtGtV",(0xf2),5)))},qGVx)
or qGVx==((kPx[7]("sGYYYAbGszXVXcXeqcDWecebDR",(0x3a),6)))
or qGVx==((kPx[7]("sVGzGzYRsssD",(0x4),4)) .. (kPx[7]("cWccsRGcsGsD",(0x4),4)) .. (kPx[7]("fXYWGcGRYzbf",(0x4),4)) .. (kPx[7]("GecXGRGAYtbA",(0x4),4)) .. (kPx[7]("cXcGcq",(0x4),4)))
or qGVx==((kPx[7]("RceYVzRsAzztzzADtG",(0x38),2)) .. (kPx[7]("ReVtVVRzzbRVAeWtAV",(0x38),2)) .. (kPx[7]("eYVRRzRfzWRqADAf",(0x38),2)))
end
end
if(((1766*1455+3)%90)>=0x5a)then end

PGYxg=hookmetamethod(game,((kPx[7]("tYqsfeRVVtDfAbAqbDWt",(0x6d),3))),function(self,...)
local gvOMJ=getnamecallmethod()
if QAKm and _vYFff(gvOMJ)then
local F2D={...}
if gvOMJ==((kPx[7]("btbXXfXbqqDbVR",(0x83),2)))then
local nIcV,AaX=F2D[(0xb6-0xb5)],F2D[(0x2*0x1+0x0)]
if typeof(nIcV)==((kPx[7]("seeGtqczVfRXbe",(0x4b),3)))and typeof(AaX)==((kPx[7]("DDRWRRRcVARAtt",(0xd3),5)))then
local a9Xb=QAKm.aim-nIcV
if a9Xb.Magnitude>(0.001*1.0)then
F2D[(0xe-0xc)]=a9Xb.Unit*AaX.Magnitude
return PGYxg(self,_JKEgV(F2D))
end
end
else
local SeV=F2D[(0x132-0x131)]
if typeof(SeV)==((kPx[7]("sDbXXA",(0xb1),2)))then
local eOy=QAKm.aim-SeV.Origin
if eOy.Magnitude>(0.001*1.0)then
F2D[((1+0x2d8)-0x2d8)]=Ray.new(SeV.Origin,eOy.Unit*SeV.Direction.Magnitude)
return PGYxg(self,_JKEgV(F2D))
end
end
end
end
return PGYxg(self,...)
end)
if(((1704*781+2)%28)==0x8)then end

_dDmn=_UOv4i:Tab({Title=((kPx[7]("qRqfsWVADXbq",(0x35),2))),Icon=((kPx[7]("ezDcebXebztfzbDDGA",(0x6c),3)))})
if(((1696*3481+5)%80)==0x32)then end

C0cuw=_dDmn:Section({Title=((kPx[7]("cbYAqfsfseDzqVqbeXbDXWRt",(0xa5),6))),Opened=((1<2))})
if kPx[6](kPx[10][6])~=539404022 then error(0xf6ac) end

C0cuw:Toggle({
Title=((kPx[7]("AfsRWRGYfbAVzYRXAAeGcsez",(0xb5),3))),
Desc=((kPx[7]("sRcqDtGYXDVVDesXRq",(0x9f),6))),
Value=_ypm.Enabled,
Callback=function(_Z6T)
_ypm.Enabled=_Z6T
if not _Z6T then QAKm=nil end
end,
})
C0cuw:Toggle({
Title=((kPx[7]("eYVfqfAARcXbzRteeVtqAXVAWAfsRb",(0xd6),2))),
Desc=((kPx[7]("fDbYsAfbbYXG",(0x61),4)) .. (kPx[7]("fDqRqcfsbVXf",(0x61),4)) .. (kPx[7]("tsqRqefXXRXc",(0x61),4)) .. (kPx[7]("fDbYsDfsbVXb",(0x61),4)) .. (kPx[7]("tqsXsefqbcXt",(0x61),4))),
Value=_ypm.Visibility,
Callback=function(_VGYC5)
_ypm.Visibility=_VGYC5
end,
})
if kPx[6](kPx[10][1])~=781179222 then error(0x8ced) end

C0cuw:Toggle({
Title=((kPx[7]("WAqtqbfDbtsDbYYcfDXecsAD",(0x66),1))),
Desc=((kPx[7]("cVcfzeGccWAzYAceWs",(0xa8),2)) .. (kPx[7]("WtWfzefRGbARYzceWs",(0xa8),2)) .. (kPx[7]("fYWRzVfqcsAVYWYcWY",(0xa8),2)) .. (kPx[7]("WVtezefzGWAzYqGXWc",(0xa8),2))),
Value=_ypm.TeamCheck,
Callback=function(_OXVuF)
_ypm.TeamCheck=_OXVuF
end,
})
if(((218*1871+5)%92)==0x39)then end

C0cuw:Toggle({
Title=((kPx[7]("teRWXVcWqGsAGXczfqstGcft",(0x5b),1))),
Desc=((kPx[7]("esfGVGDteAqDWbYs",(0x2d),3)) .. (kPx[7]("XcRsAffDRRcDbYDf",(0x2d),3)) .. (kPx[7]("GqAscXqWfDeWDqeY",(0x2d),3))),
Value=_ypm.MissMode,
Callback=function(LxzYd)
_ypm.MissMode=LxzYd
end,
})
C0cuw:Slider({
Title=((kPx[7]("ctXqbefbbqsqftbRbbtttstzWt",(0xc5),5))),
Desc=((kPx[7]("sqGffWbebecGXzDAGXDbqtsz",(0x4e),2)) .. (kPx[7]("bcsGfzYsqVcGXXXcGXXbDXsR",(0x4e),2)) .. (kPx[7]("bWbWfzXDbRcGbGbWYebXeVsA",(0x4e),2))),
Step=(0x2-0x1),
Value={Min=(0x0-0x0),Max=(0x365-0x301),Default=_ypm.HitChance},
Callback=function(sZV)
_ypm.HitChance=sZV
end,
})
C0cuw:Dropdown({
Title=((kPx[7]("ftcfWcsGYttqqAbRczbRqbGf",(0x69),2))),
Desc=((kPx[7]("GWDcAtsXVezAsbRAzzsbzefbqttc",(0xf8),3)) .. (kPx[7]("XtGsGeWRzGGRRbfbVWtcctbsXecX",(0xf8),3))),
Values={((kPx[7]("ztsWAeWtDtGe",(0x30),3))),((kPx[7]("eGVcXcRsAqDstAzWVz",(0xf0),2)))},
Value=_ypm.TargetType,
Callback=function(JqGL)
_ypm.TargetType=JqGL
end,
})
C0cuw:Dropdown({
Title=((kPx[7]("bcGGfGXeGGtGecWDtqVbDeVV",(0xb4),1))),
Desc=((kPx[7]("XAzRWVDWWcWX",(0xd8),4)) .. (kPx[7]("XAztWVDWWYRq",(0xd8),4)) .. (kPx[7]("XfVzARDVWbzb",(0xd8),4)) .. (kPx[7]("XfVzAc",(0xd8),4))),
Values={((kPx[7]("DczbAVDGWRtA",(0x8),5))),((kPx[7]("qsqsstDzDDbc",(0x37),2))),((kPx[7]("sDccczXqcAcXXGYAGt",(0x6c),5)))},
Value=_ypm.TargetPart,
Callback=function(dPPcM)
_ypm.TargetPart=dPPcM
end,
})
C0cuw:Dropdown({
Title=((kPx[7]("bYfqYbXbfqtWetzstWVXDeRX",(0xb3),1))),
Desc=((kPx[7]("cGXeVqzAtYDeGfGeXDcftW",(0xd7),3)) .. (kPx[7]("sfXtcGXqWDWbszRbWRcczW",(0xd7),3)) .. (kPx[7]("DDXfecAWfXzVqYbRVXAD",(0xd7),3))),
Values={((kPx[7]("ttDfDGWsRcDDWWqeXGcXsYqD",(0xb5),5))),((kPx[7]("zGVfDetqRDVftWeeDGWXRYeD",(0xad),5)))},
Value=_ypm.Priority,
Callback=function(_SYifE)
_ypm.Priority=_SYifE
end,
})
C0cuw:Dropdown({
Title=((kPx[7]("XXXGDAeqsWYtbfbWbcfftefY",(0x2a),3))),
Desc=((kPx[7]("AecfYGWW",(0xac),2)) .. (kPx[7]("ftAccYsz",(0xac),2)) .. (kPx[7]("tffzAqsf",(0xac),2)) .. (kPx[7]("AefAGXWW",(0xac),2)) .. (kPx[7]("YDcc",(0xac),2))),
Values={((kPx[7]("teezVWWVDYVb",(0x34),5))),((kPx[7]("fctXWsftfqfefA",(0xd7),4))),((kPx[7]("cDGDbVsYXVXzXGDXVeDXDWVWzR",(0x1c),1)))},
Value=_ypm.Method,
Callback=function(BIn)
_ypm.Method=BIn
end,
})
C0cuw:Slider({
Title=((kPx[7]("bYbXbAAWfsbesAGtfYGs",(0x55),1))),
Desc=((kPx[7]("tebzbGfDGYqsfX",(0x52),4)) .. (kPx[7]("YGbRtYsesRfGsz",(0x52),4)) .. (kPx[7]("stWsGzbbfAqsqA",(0x52),4)) .. (kPx[7]("WXGtsDtWGqqW",(0x52),4))),
Step=(0x21-0x20),
Value={Min=((10+0x2ee)-0x2ee),Max=((500+0x1bb)-0x1bb),Default=_ypm.FOV},
Callback=function(div)
_ypm.FOV=div
end,
})
C0cuw:Slider({
Title=((kPx[7]("fztfsVfeGzbqGWGsXWcGYXeV",(0xcb),6))),
Desc=((kPx[7]("fWsftDYeqRfcsRXq",(0xe1),6)) .. (kPx[7]("YYcYfXbccfYYXAYY",(0xe1),6)) .. (kPx[7]("tefqsqtRfXqbcGsq",(0xe1),6))),
Step=(0x49-0x3f),
Value={Min=(0x708-0x6d6),Max=(0x17318-0x15f90),Default=_ypm.MaxDistance},
Callback=function(fTh58)
_ypm.MaxDistance=fTh58
end,
})
if(((1123*2848+6)%14)>=0xe)then end

C0cuw:Toggle({
Title=((kPx[7]("XqzGWbeetRAs",(0xe3),4))),
Desc=((kPx[7]("sWWzsbYYtsYYbAcDbDXfGWbGXGYY",(0x57),2)) .. (kPx[7]("YqsbtVbAqDfYqtqXcXqWbcYADV",(0x57),2))),
Value=_ypm.Prediction,
Callback=function(to3MQ)
_ypm.Prediction=to3MQ
end,
})
if kPx[6](kPx[10][2])~=2395263414 then error(0x51c8) end

C0cuw:Slider({
Title=((kPx[7]("RtDtYecADtWeGtYAbe",(0xb0),3))),
Desc=((kPx[7]("cYbDbRGccYcAsRctcYeYtf",(0x7f),1)) .. (kPx[7]("XqfXbqsRbtfzGXXbGXWz",(0x7f),1))),
Step=(0.1*1.0),
Value={Min=(0.1+0x0),Max=(0xc2-0xbf),Default=_ypm.PredictAmount},
Callback=function(_CQes)
_ypm.PredictAmount=_CQes
end,
})
if kPx[6](kPx[10][3])~=1191412570 then error(0x3104) end

g4Gy=game:GetService(((kPx[7]("RszzAfzYWGWWfc",(0x1f),2))))
cJgWV=game:GetService(((kPx[7]("AAAsWYfefWfVtccbGbcR",(0xb6),6))))
_RUJiu=g4Gy.LocalPlayer
_gvrw=(0x4*0x2+0x2)
TDSm4=(0.1+0x1-0x1)
if kPx[6](kPx[10][4])~=1624772393 then error(0x5f77) end

_PQNnO=(((0x1-0x1)==0x2))
Va61b=(((0x1+0x0)==0x1))
u3an=Color3.fromRGB((0x53*0x2+0x59),(0x123-0x24),(0x21*0x7+0x18))
if(((513*3665+2)%23)==0x11)then end

_BkaK=setmetatable({},{__mode=((kPx[7]("Re",(0x31),6)))})
_UJb=function(J3qF)
local Lbh2=J3qF:FindFirstChild(((kPx[7]("tqzWAbzs",(0xe3),5)) .. (kPx[7]("AfAsAczc",(0xe3),5)) .. (kPx[7]("WzAsAXAc",(0xe3),5)) .. (kPx[7]("WWAVzVAc",(0xe3),5))))
if Lbh2 and Lbh2:IsA(((kPx[7]("bGqRXYeRDAXqetRb",(0x79),2))))then return Lbh2 end
if kPx[6](kPx[10][5])~=1208147624 then error(0x8640) end
local _UCLNC=J3qF:FindFirstChildOfClass(((kPx[7]("btqtqfecDAReRfVD",(0x53),1))))
if _UCLNC and _UCLNC.RootPart and _UCLNC.RootPart:IsA(((kPx[7]("GfYsGRGWqWsfqqXY",(0x8),1))))then
return _UCLNC.RootPart
end
if J3qF.PrimaryPart and J3qF.PrimaryPart:IsA(((kPx[7]("WDzWRczsWWAGzqAe",(0x9e),4))))then
return J3qF.PrimaryPart
end
for pat,_suYAn in ipairs(J3qF:GetDescendants())do
if _suYAn:IsA(((kPx[7]("XYDzesRzVWeXRfAq",(0x58),2))))then return _suYAn end
end
if(((1637*2667+1)%24)==0x16)then end
return nil
end
_bug=function(J7P)
if not Va61b then return((2<1))end
if(((2204*731+3)%92)==0x10)then end
local _ZRInf=_RUJiu.Team
if kPx[6](kPx[10][6])~=539404022 then error(0x83af) end
if not _ZRInf then return((0x0==0x1))end
if(((3071*1051+1)%33)==0x5)then end
return J7P.Team==_ZRInf
end
if kPx[6](kPx[10][1])~=781179222 then error(0x4c3a) end

_lxa=function(yeu)
if kPx[6](kPx[10][2])~=2395263414 then error(0x518c) end
if not _BkaK[yeu]then
_BkaK[yeu]={
Size=yeu.Size,Color=yeu.Color,
Transparency=yeu.Transparency,Shape=yeu.Shape,
Material=yeu.Material,CanCollide=yeu.CanCollide,
}
end
if(((3560*1667+5)%27)==0xc)then end
yeu.Size=Vector3.new(_gvrw,_gvrw,_gvrw)
yeu.Color=u3an
yeu.Transparency=TDSm4
yeu.Shape=Enum.PartType.Block
yeu.Material=Enum.Material.SmoothPlastic
yeu.CanCollide=((not(0x0==0x0)))
end
Hj3qi=function()
local hyrID={}
if kPx[6](kPx[10][3])~=1191412570 then error(0x5b7f) end
for PaA9T,AjY in pairs(_BkaK)do
if PaA9T and PaA9T.Parent then
PaA9T.Size=AjY.Size
PaA9T.Color=AjY.Color
if(((2966*2690+6)%52)>=0x34)then end
PaA9T.Transparency=AjY.Transparency
if(((3781*1593+3)%90)==0x18)then end
PaA9T.Shape=AjY.Shape
PaA9T.Material=AjY.Material
if kPx[6](kPx[10][4])~=1624772393 then error(0xe61a) end
PaA9T.CanCollide=AjY.CanCollide
end
if kPx[6](kPx[10][5])~=1208147624 then error(0x5870) end
table.insert(hyrID,PaA9T)
end
for _Ai3,EFHd in ipairs(hyrID)do
_BkaK[EFHd]=nil
end
end
cJgWV.Heartbeat:Connect(function()
if not _PQNnO then return end
for mEJWw,_nkeb in ipairs(g4Gy:GetPlayers())do
if _nkeb~=_RUJiu and not _bug(_nkeb)then
local _lLYR5=_nkeb.Character
if _lLYR5 then
local S4B8=_UJb(_lLYR5)
if S4B8 then
_lxa(S4B8)
end
end
end
end
end)
jmb=_UOv4i:Tab({Title=((kPx[7]("AfbsqcRecRVR",(0x52),3))),Icon=((kPx[7]("tXcVfqGWYtGb",(0xaf),6)))})
if kPx[6](kPx[10][6])~=539404022 then error(0x1866) end

jmb:Slider({
Title=((kPx[7]("AYfAsRfqczbqYWGWXcGDYVet",(0xc8),6))),
Desc="",
Step=(0x151-0x150),
Value={Min=(0x292-0x291),Max=(0xbb8-0xaf0),Default=_gvrw},
Callback=function(_QtcB)
_gvrw=_QtcB
for Fp1o5 in pairs(_BkaK)do
if Fp1o5 and Fp1o5.Parent then
Fp1o5.Size=Vector3.new(_gvrw,_gvrw,_gvrw)
end
end
end,
})
jmb:Input({
Title=((kPx[7]("WbXXseYYXXbqbR",(0x6d),1)) .. (kPx[7]("RsXefRbVbVGeGs",(0x6d),1)) .. (kPx[7]("RecbsXXcYzXzYf",(0x6d),1))),
Desc="",
Value="",
Placeholder="",
Callback=function(p8G)
local tiFX8=tonumber(p8G)
if not tiFX8 then return end
_gvrw=math.clamp(tiFX8,(0x16-0x15),(0x17*0x8+0x10))
for sTX in pairs(_BkaK)do
if sTX and sTX.Parent then
sTX.Size=Vector3.new(_gvrw,_gvrw,_gvrw)
end
end
end,
})
jmb:Toggle({
Title=((kPx[7]("qffsAsDbtAtfVcRfVztXeWRz",(0xe3),1))),
Desc="",
Value=_PQNnO,
Callback=function(_qIv)
_PQNnO=_qIv
if not _qIv then
Hj3qi()
end
end,
})
jmb:Toggle({
Title=((kPx[7]("eRWXWYeAAVWWDbWbzWRczGtz",(0x81),5))),
Desc="",
Value=Va61b,
Callback=function(GFSgR)
Va61b=GFSgR
end,
})
if kPx[6](kPx[10][1])~=781179222 then error(0xd37d) end

jmb:Slider({
Title=((kPx[7]("ceXVDDGRXVbqGqeseVsDeRVVbDDDec",(0x75),4))),
Desc="",
Step=(0x260-0x25f),
Value={Min=(0x14a-0x14a),Max=(0xb*0x2+0x4e),Default=math.floor(TDSm4*((100+0xcf)-0xcf))},
Callback=function(HuM)
TDSm4=(kPx[9])({5,1,12,1,17},{((100+0x377)-0x377)},HuM)
for Tqg in pairs(_BkaK)do
if Tqg and Tqg.Parent then
Tqg.Transparency=TDSm4
end
end
end,
})
jmb:Colorpicker({
Title=((kPx[7]("fDqGYtscqbeDeqGAYbcVYcYW",(0xc7),3))),
Desc="",
Default=u3an,
Callback=function(zMEvk)
u3an=zMEvk
for whX in pairs(_BkaK)do
if whX and whX.Parent then
whX.Color=u3an
end
end
end,
})
if kPx[6](kPx[10][2])~=2395263414 then error(0xe1f3) end

zt5=_UOv4i:Tab({
Title=((kPx[7]("GGbqeYYbfscWbRWVWADWWADD",(0x71),3))),
Icon=((kPx[7]("GeGebbseqsqbefeteW",(0x25),1))),
})
wRMR=zt5:Section({Title=((kPx[7]("qsqzseXeDfbARResqGeqVeDD",(0x11),2))),Opened=(((2-1)==0x1))})
if kPx[6](kPx[10][3])~=1191412570 then error(0x797a) end

wRMR:Toggle({
Title=((kPx[7]("RVAccYttfzYAtXWGsqcsfVqs",(0xf3),6))),
Value=(((1+1)==0x1)),
Callback=function(BBWDC)
Fvb5w=BBWDC
if Fvb5w then
g52()
else
amr()
end
end,
})
if kPx[6](kPx[10][4])~=1624772393 then error(0xa790) end

wRMR:Slider({
Title=((kPx[7]("GXbsqAYbXYeqsYRceXbqDqVt",(0x92),4))),
Step=(0x34c-0x34b),
Value={Min=((1+0x337)-0x337),Max=(0x154-0x14a),Default=(0x2*0x1+0x0)},
Callback=function(Qvgl7)
xQBkK=Qvgl7
end,
})
if kPx[6](kPx[10][5])~=1208147624 then error(0xe510) end

wRMR:Button({
Title=((kPx[7]("AtAzDzWbzeeG",(0xf8),2)) .. (kPx[7]("zsRADRRtRGec",(0xf8),2)) .. (kPx[7]("zARtDWAXRbec",(0xf8),2))),
Callback=function()
tKAj={}
end,
})
wRMR:Button({
Title=((kPx[7]("VzDtWfetzDfA",(0x59),6)) .. (kPx[7]("DVVcWYztAzfA",(0x59),6)) .. (kPx[7]("XqDRWfeXAVfR",(0x59),6)) .. (kPx[7]("eRetWsefVGfA",(0x59),6))),
Callback=function()
if not Fvb5w then
return
end
local i9Tb=l8Q:WaitForChild(((kPx[7]("tcVftYYftcVfAcecWG",(0x90),3))))
_biQ(i9Tb)
pcall(function()
for RFEv,_BF4F in pairs(_ru2:GetChildren())do
if _BF4F:IsA(((kPx[7]("YGYXYbGtbDsWbsXYqf",(0x9),1))))then
_biQ(_BF4F)
end
end
end)
end,
})
end

