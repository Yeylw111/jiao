--[[ This file is protected by ylw ]]
local wxh={}
wxh[1],wxh[2],wxh[3]=string.byte,string.char,table.concat
wxh[4]=(function()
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
wxh[6]=function(s)
local h=0
for i=1,#s do h=(h*131+wxh[1](s,i))%0x100000000 end
return h%0x100000000
end
wxh[5]={}
do local t="RVzYbqtXfAsWGceD" for i=1,#t do wxh[5][wxh[1](t,i)]=i-1 end end
wxh[7]=function(s,k,v)
local n,o=(#s)//2,{}
if v==1 then
for i=1,n do o[i]=wxh[2](wxh[4](wxh[5][wxh[1](s,i*2-1)]*16+wxh[5][wxh[1](s,i*2)],(k+i*13)%256)) end
elseif v==2 then
for i=1,n do local j=n-i+1 o[j]=wxh[2]((wxh[5][wxh[1](s,i*2-1)]*16+wxh[5][wxh[1](s,i*2)]-(k+j*7)%256)%256) end
elseif v==3 then
for i=1,n do local j=n-i+1 local t=wxh[4](wxh[5][wxh[1](s,i*2-1)]*16+wxh[5][wxh[1](s,i*2)],(k*j)%256) o[j]=wxh[2]((t%16)*16+(t-t%16)//16) end
elseif v==4 then
for i=1,n do o[i]=wxh[2]((wxh[5][wxh[1](s,i*2-1)]*16+wxh[5][wxh[1](s,i*2)]+(k+i*5)%256)%256) end
elseif v==5 then
for i=1,n do o[i]=wxh[2](wxh[4](wxh[5][wxh[1](s,i*2-1)]*16+wxh[5][wxh[1](s,i*2)],(k*2+i*3)%256)) end
else
for i=1,n do local j=n-i+1 local e=wxh[5][wxh[1](s,i*2-1)]*16+wxh[5][wxh[1](s,i*2)] o[j]=wxh[2]((255-((e-(k+j*9)%256))%256)) end
end
return wxh[3](o)
end
wxh[9]=function(Kf8,lZ,...)
local pU={}
local Yt=0
local Dck={...}
local Sfe=1
while Sfe<=#Kf8 do
local PuL=Kf8[Sfe]
if PuL==14 then Sfe=Sfe+1 Yt=Yt+1 pU[Yt]=lZ[Kf8[Sfe]]
elseif PuL==1 then Sfe=Sfe+1 Yt=Yt+1 pU[Yt]=Dck[Kf8[Sfe]]
elseif PuL==7 then Yt=Yt-1 pU[Yt]=pU[Yt]+pU[Yt+1]
elseif PuL==11 then Yt=Yt-1 pU[Yt]=pU[Yt]-pU[Yt+1]
elseif PuL==17 then Yt=Yt-1 pU[Yt]=pU[Yt]*pU[Yt+1]
elseif PuL==9 then Yt=Yt-1 pU[Yt]=pU[Yt]/pU[Yt+1]
elseif PuL==6 then Yt=Yt-1 pU[Yt]=pU[Yt]%pU[Yt+1]
elseif PuL==8 then Yt=Yt-1 pU[Yt]=pU[Yt]//pU[Yt+1]
elseif PuL==4 then Yt=Yt-1 pU[Yt]=pU[Yt]^pU[Yt+1]
elseif PuL==16 then Yt=Yt-1 pU[Yt]=pU[Yt]..pU[Yt+1]
elseif PuL==3 then Yt=Yt-1 pU[Yt]=pU[Yt]==pU[Yt+1]
elseif PuL==10 then Yt=Yt-1 pU[Yt]=pU[Yt]~=pU[Yt+1]
elseif PuL==19 then Yt=Yt-1 pU[Yt]=pU[Yt]<pU[Yt+1]
elseif PuL==13 then Yt=Yt-1 pU[Yt]=pU[Yt]<=pU[Yt+1]
elseif PuL==5 then Yt=Yt-1 pU[Yt]=pU[Yt]>pU[Yt+1]
elseif PuL==2 then Yt=Yt-1 pU[Yt]=pU[Yt]>=pU[Yt+1]
elseif PuL==12 then pU[Yt]=-pU[Yt]
elseif PuL==18 then pU[Yt]=not pU[Yt]
elseif PuL==15 then pU[Yt]=#pU[Yt]
end
Sfe=Sfe+1
end
return pU[Yt]
end
do
local ok3,b=pcall(function() return wxh[1]("A",1)==65 and wxh[2](66)=="B" and wxh[3]({"a","b"})=="ab" end)
if ok3 and b~=true then error(0x4bd8) end
end
wxh[10]={"d182e816022842200d1b90cf","0d4ee9f6f0fc9","73a4cdb02159ee825188f","fac55b4da7958aad006e110115a"}
if wxh[6](wxh[10][1])~=3866437942 or wxh[6](wxh[10][2])~=664300317 or wxh[6](wxh[10][3])~=2588227 or wxh[6](wxh[10][4])~=1257763705 then error(0x11cd) end;
if not game:IsLoaded()then game.Loaded:Wait()end
local EkTKI=game:GetService(((wxh[7]("zcVGbDeDVRWRsRbYWbeqcq",(0x51),3))))
local lQGI1=game:GetService(((wxh[7]("DteeDzcqebcReY",(0x2b),6))))
if(((3743*2203+5)%15)==0x5)then end
local pQ5O9=game:GetService(((wxh[7]("eeDtcGcXctczGDWcsY",(0x4a),2)) .. (wxh[7]("eXezcqcDcqcYsWWq",(0x4a),2))))
local sYN=game:GetService(((wxh[7]("tsffXWtztDXXXttbqAqt",(0xdd),4))))
if(((1275*1672+5)%52)>=0x34)then end
local FMbg=game:GetService(((wxh[7]("bDYsqDYfzzVGYD",(0x7a),6))))
local _gPPW=((wxh[7]("DWezeceGeGAffsfXGbcecbcsGqcq",(0xc8),5)) .. (wxh[7]("etezDGeeWVGYGGfXGscecfAWGVfW",(0xc8),5)))
local _fB6NC=(wxh[9])({1,1,14,1,16},{((wxh[7]("ssWbsbsRGW",(0xf2),6)) .. (wxh[7]("sesfAcsRGW",(0xf2),6)) .. (wxh[7]("sDsGAfAefe",(0xf2),6)) .. (wxh[7]("ARfG",(0xf2),6)))},_gPPW)
local k91b=((wxh[7]("fGftfYXYYRtzqcqYqbbeYWYRzVRDVq",(0xb5),2)))
local iZYwG=((wxh[7]("tAqeqWbDbAVVYsYtYRzXeseXzqcqVYRAGRDXDf",(0x7e),2)) .. (wxh[7]("YfYRzfzVzRbbYGYXRRzsDteGVzcGRbDeGqGzes",(0x7e),2)) .. (wxh[7]("YXYzzXqYVfVAVVYXRzDczReXebRGcfczDfeeWt",(0x7e),2)) .. (wxh[7]("zqVWbbYDRtzczszVeteXcccVGeGYDzeA",(0x7e),2)))
local _XOo=table.unpack or unpack
local QVUv={
apiKey=iZYwG,
model=((wxh[7]("qGbtqGqzbczcYRYGzeYGXeYzzqYDYf",(0x18),5))),
effort=((wxh[7]("Rtqtqtet",(0x60),3))),
maxTokens=(0x22000-0x20000),
temperature=(0.3*1.0),
showThinking=((2<1)),
busy=(((1+1)==0x1)),
busyAt=(0x0-0x0),
history={},
convs={},
curConvId="",
snapshot="",
toolsOn=((1<2)),
bgImage="",
bgTransparency=(0.1*1.0),
uiW=(0x3624-0x3390),
uiH=(0x37*0x2+0x1ae),
panelTransparency=(0.1*1.0),
toolCalls=((0+0x154)-0x154),
}
local function _Cldo(qaS)
if(((82*2819+2)%43)==0x21)then end
return{
id=tostring(os.time())..((wxh[7]("ce",(0xbf),5)))..tostring(math.random((0x5e9-0x201),(0x27a5-0x96))),
title=qaS or((wxh[7]("VWtscRWXRRAtAcRcqG",(0x32),3))),
history={},
createdAt=os.time(),
}
end
local function NO1Cj(TPvs)
for Wzz,wHz in ipairs(QVUv.convs)do
if wHz.id==TPvs then
return wHz
end
end
return nil
end
local function eYfcx()
if wxh[6](wxh[10][1])~=3866437942 then error(0x72e5) end
local _UvSM=NO1Cj(QVUv.curConvId)
if not _UvSM then
_UvSM=QVUv.convs[(0xdf-0xde)]
if not _UvSM then
_UvSM=_Cldo()
QVUv.convs[(0x12f-0x12e)]=_UvSM
end
if(((2512*3785+3)%83)>=0x53)then end
QVUv.curConvId=_UvSM.id
end
return _UvSM
end
if(((459*2487+1)%30)>=0x1e)then end
local function h5gvN(B6dr)
if(((2552*186+4)%86)==0x4f)then end
return(tostring(B6dr or""):gsub(((wxh[7]("cAsDDeWW",(0xc2),5))),""):gsub(((wxh[7]("ssqGGYsf",(0xfa),3))),""))
end
local function _vJUT(_TrgRh)
local opGgB=tostring(_TrgRh or"")
local _w7vD=opGgB:gsub(((wxh[7]("bsDfYcDW",(0x51),6)) .. (wxh[7]("VARWRzDA",(0x51),6)) .. (wxh[7]("bDRGeWYb",(0x51),6)) .. (wxh[7]("tsbVRqzG",(0x51),6))),""):gsub(((wxh[7]("sDseDRAWGDGfGVfbGtXVfbbf",(0x37),2))),"")
local yWa1={}
if wxh[6](wxh[10][2])~=664300317 then error(0x50b2) end
for _CzvqH in(_w7vD..((wxh[7]("sz",(0x91),2)))):gmatch(((wxh[7]("csqsGbftYR",(0xb2),3))))do
yWa1[#yWa1+((1+0x12)-0x12)]=_CzvqH
end
local _bg7,wip=((0+0x262)-0x262),(0x226-0x226)
for _yUn,UBchZ in ipairs(yWa1)do
if#h5gvN(UBchZ)>(0xd7-0xd7)then
wip=(wxh[9])({1,1,14,1,7},{((1+0x333)-0x333)},wip)
if wxh[6](wxh[10][3])~=2588227 then error(0xf90e) end
if UBchZ:match(((wxh[7]("XbYtXDYVzXtVzYbe",(0xe5),4)) .. (wxh[7]("YWYDYqzGeqXcXAqR",(0xe5),4))))then
_bg7=(wxh[9])({1,1,14,1,7},{(0x11a-0x119)},_bg7)
end
end
end
if wip>(0x2bc-0x2bc)and _bg7==wip then
for IhN,W1V in ipairs(yWa1)do
local Qzis=W1V
Qzis=Qzis:gsub(((wxh[7]("DcAqGeeRDzfRcscWzqbYRqYWtztt",(0x96),1))),"")
Qzis=Qzis:gsub(((wxh[7]("teWXtffGAVzfRzqbYsbRRsRAftfD",(0x6a),3))),"")
Qzis=Qzis:gsub(((wxh[7]("bWRXqGVttGYzbfAYDcRWGGfbWfeYeV",(0x8),1))),"")
if wxh[6](wxh[10][4])~=1257763705 then error(0x9ff0) end
yWa1[IhN]=Qzis
end
end
return table.concat(yWa1,((wxh[7]("zc",(0xd8),4))))
end
local _N1kjf=_G
do
local W4e1,ZHnAk=pcall(function()
if type(getgenv)==((wxh[7]("cccXGsGeWtWsWssb",(0x37),2)))then
return getgenv()
end
return nil
end)
if(((2368*482+2)%56)==0x2)then end
if W4e1 and type(ZHnAk)==((wxh[7]("WcWcsGsbWR",(0x35),2)))then
_N1kjf=ZHnAk
end
end
local function _gO5E(_Km2)
if type(_N1kjf[_Km2])==((wxh[7]("AAsYAXfXAYfYfbXe",(0xc8),4)))then
return _N1kjf[_Km2]
end
if wxh[6](wxh[10][1])~=3866437942 then error(0x895b) end
local dyxc,zUr=pcall(function()
return _G[_Km2]
end)
if dyxc and type(zUr)==((wxh[7]("RzDGeDDYcWcDcDGA",(0x5c),2)))then
return zUr
end
return nil
end
local function sc7(CD8CY)
local tbZ=_gO5E(((wxh[7]("qGqAYcYqRDVARcefDfGqGYcs",(0x22),1))))or _gO5E(((wxh[7]("YWYYRsVseseRDDGqctWtWq",(0x42),1))))or _gO5E(((wxh[7]("AqAGfbfWXXXeXRtGqGtsbcqtqVYWbz",(0xc8),2))))
if tbZ then
local _EEf=pcall(tbZ,CD8CY)
if(((4017*1494+1)%83)==0x31)then end
if _EEf then
return(((2-1)==0x1))
end
end
return((not(0x0==0x0)))
end
if wxh[6](wxh[10][2])~=664300317 then error(0x3c29) end
local function NCQov()
local hQ74L=(getgenv and getgenv())or _G
if(((1378*1709+1)%33)==0x10)then end
hQ74L.YLWStatus={
tools=tonumber(QVUv.toolCalls)or(0x30e-0x30e),
}
end
local function Yeq()
if(((156*407+1)%51)==0x0)then end
local J8y,iQ1=pcall(readfile,k91b)
if wxh[6](wxh[10][3])~=2588227 then error(0xac01) end
if not J8y or type(iQ1)~=((wxh[7]("RcRARzDbDbef",(0x61),4)))or#iQ1==(0x6-0x6)then
for zQQJo,KkhU in ipairs({((wxh[7]("XVtXtstqXzXVYzYbYe",(0x8f),6)) .. (wxh[7]("tfqeqVqVfbbzYXYV",(0x8f),6))),((wxh[7]("GDfsDWbffW",(0x5f),3)) .. (wxh[7]("YcfszWbWGW",(0x5f),3)) .. (wxh[7]("XcAetWzfYA",(0x5f),3)) .. (wxh[7]("DWbftf",(0x5f),3)))})do
local _sXszH,mH7Tp=pcall(readfile,KkhU)
if wxh[6](wxh[10][4])~=1257763705 then error(0x7bfc) end
if _sXszH and type(mH7Tp)==((wxh[7]("sGecssbscADf",(0xcf),3)))and#mH7Tp>((0+0x1bb)-0x1bb)then
iQ1=mH7Tp
pcall(writefile,k91b,iQ1)
if wxh[6](wxh[10][1])~=3866437942 then error(0x59fe) end
J8y=((0x0==0x0))
break
end
end
if not J8y or type(iQ1)~=((wxh[7]("AAfAfqXYtftR",(0xcb),6)))or#iQ1==((0+0x251)-0x251)then return end
end
local _awYMD,_dBz=pcall(function()return EkTKI:JSONDecode(iQ1)end)
if not _awYMD or type(_dBz)~=((wxh[7]("WsYtczeeWW",(0xfc),3)))then return end
if wxh[6](wxh[10][2])~=664300317 then error(0x8711) end
if type(_dBz.apiKey)==((wxh[7]("VtYtctAXtXsX",(0x90),3)))and _dBz.apiKey~=""then
if _dBz.apiKey:match(((wxh[7]("DccqGzfAfzccGXAcAt",(0xd0),5))))then QVUv.apiKey=_dBz.apiKey end
end
if wxh[6](wxh[10][3])~=2588227 then error(0xb2d5) end
if type(_dBz.model)==((wxh[7]("fffbXctDtDtY",(0xe6),4)))then QVUv.model=_dBz.model end
if QVUv.model==((wxh[7]("tttzqctYtVbebAbsRXYWYGzGYAzA",(0xf9),4)))or QVUv.model==((wxh[7]("sXsYsGWGWGWXWRWYDtsfcqGAAXAffz",(0x60),5)))then QVUv.model=((wxh[7]("zWzzRGRDYcDVDqcccYcRGbWDWDsWsY",(0xa),6)))end
if(((2179*3616+5)%68)==0x18)then end
if type(_dBz.effort)==((wxh[7]("tbqRbYqXzqYD",(0xa),1)))then QVUv.effort=_dBz.effort end
if wxh[6](wxh[10][4])~=1257763705 then error(0x9fb5) end
if type(_dBz.maxTokens)==((wxh[7]("sqsAsYfDXeXG",(0xe2),6)))then QVUv.maxTokens=_dBz.maxTokens end
if wxh[6](wxh[10][1])~=3866437942 then error(0x63f5) end
if type(_dBz.temperature)==((wxh[7]("XcAcVsXWbAtA",(0x8f),3)))then QVUv.temperature=_dBz.temperature end
if type(_dBz.showThinking)==((wxh[7]("ftAeAVtXXcbbqG",(0xd7),1)))then QVUv.showThinking=_dBz.showThinking end
if(((900*773+6)%51)==0x22)then end
if type(_dBz.toolsOn)==((wxh[7]("VAVVeeefezeWeY",(0xbc),5)))then QVUv.toolsOn=_dBz.toolsOn end
if type(_dBz.bgImage)==((wxh[7]("RtDtDzeRcqGc",(0x38),6)))then QVUv.bgImage=_dBz.bgImage end
if(((558*1814+4)%95)==0xb)then end
if type(_dBz.bgTransparency)==((wxh[7]("qcbYqbqeqsYR",(0x18),5)))then QVUv.bgTransparency=_dBz.bgTransparency end
if type(_dBz.uiW)==((wxh[7]("qYqXqVYczGzs",(0x90),6)))then QVUv.uiW=_dBz.uiW end
if type(_dBz.uiH)==((wxh[7]("VVDXefeseeDG",(0xbe),5)))then QVUv.uiH=_dBz.uiH end
if type(_dBz.panelTransparency)==((wxh[7]("sWVGzeVRcYsb",(0x42),3)))then QVUv.panelTransparency=_dBz.panelTransparency end
if wxh[6](wxh[10][2])~=664300317 then error(0x9833) end
if type(_dBz.convs)==((wxh[7]("fWtYtXtbte",(0x7e),5)))then
QVUv.convs={}
for gPMCU,Ohgt in ipairs(_dBz.convs)do
if type(Ohgt)==((wxh[7]("DGDGeWeYeD",(0x74),2)))and type(Ohgt.id)==((wxh[7]("WXWYsGAeAeAz",(0xb7),4)))then
QVUv.convs[#QVUv.convs+((1+0x77)-0x77)]={
id=Ohgt.id,
title=type(Ohgt.title)==((wxh[7]("qXbqbGzzYtRz",(0x17),1)))and Ohgt.title or((wxh[7]("YAXbqqRcbbqXVAqWts",(0x6e),5))),
history=type(Ohgt.history)==((wxh[7]("WVsAsAszWb",(0x61),5)))and Ohgt.history or{},
createdAt=tonumber(Ohgt.createdAt)or os.time(),
}
end
end
end
if type(_dBz.curConvId)==((wxh[7]("bzYeYXzAzAVc",(0x2c),4)))then QVUv.curConvId=_dBz.curConvId end
if(#QVUv.convs==(0x2e1-0x2e1))then
QVUv.convs[(0x209-0x208)]=_Cldo()
if wxh[6](wxh[10][3])~=2588227 then error(0x87a8) end
QVUv.curConvId=QVUv.convs[(0x363-0x362)].id
end
if NO1Cj(QVUv.curConvId)==nil then QVUv.curConvId=QVUv.convs[((1+0x148)-0x148)].id end
if(((1403*545+1)%21)==0x7)then end
QVUv.history=eYfcx().history
NCQov()
end
if(((3608*860+6)%87)==0x1b)then end
local function NHyo()
if wxh[6](wxh[10][4])~=1257763705 then error(0x1406) end
local QY0d,eHL=pcall(function()
local cJlel={}
for _a8z73,BLjza in ipairs(QVUv.convs)do
cJlel[#cJlel+(0x319-0x318)]={
id=BLjza.id,
title=BLjza.title,
history=BLjza.history,
createdAt=BLjza.createdAt,
}
end
return EkTKI:JSONEncode({
apiKey=QVUv.apiKey,
model=QVUv.model,
effort=QVUv.effort,
maxTokens=QVUv.maxTokens,
temperature=QVUv.temperature,
showThinking=QVUv.showThinking,
toolsOn=QVUv.toolsOn,
bgImage=QVUv.bgImage,
bgTransparency=QVUv.bgTransparency,
uiW=QVUv.uiW,
uiH=QVUv.uiH,
panelTransparency=QVUv.panelTransparency,
convs=cJlel,
curConvId=QVUv.curConvId,
})
end)
if QY0d then pcall(writefile,k91b,eHL)end
end
local E0hV9={}
if(((1038*834+1)%97)>=0x61)then end
local function _MUL(r0B,_ZAMz)
if(((793*2251+5)%31)==0x7)then end
E0hV9[#E0hV9+(0x1c-0x1b)]=string.format(((wxh[7]("WDRbRRWsAWeRsV",(0xf4),6))),tostring(r0B),tostring(_ZAMz))
if#E0hV9>(0xf*0x2+0x172)then table.remove(E0hV9,(0x1bc-0x1bb))end
end
local function Is3w()
if wxh[6](wxh[10][1])~=3866437942 then error(0x67f4) end
pcall(function()
sYN.MessageOut:Connect(function(S59P,_whR)
local _J4DF=((wxh[7]("WRzGzf",(0xec),3)))
if _whR==Enum.MessageType.MessageError then _J4DF=((wxh[7]("bYbWbtYeYG",(0xfd),4)))
elseif _whR==Enum.MessageType.MessageWarning then _J4DF=((wxh[7]("RfRqecDG",(0x9e),2)))end
_MUL(_J4DF,S59P)
end)
end)
end
if(((3892*3533+2)%90)>=0x5a)then end
local kf8HN={}
local QNqIw={}
if(((1721*216+6)%26)==0x16)then end
local _SaUBf=(((1+1)==0x1))
if(((66*2514+2)%78)==0x3d)then end
local function _fIo(km0G)
if(((1906*1605+6)%39)==0xc)then end
local ToLEk=typeof(km0G)
if ToLEk==((wxh[7]("YfzDYYVDzWzYVXeW",(0x9b),2)))then
local _E0vTP,bL1as=pcall(function()return km0G:GetFullName()end)
return tostring(km0G.ClassName)..((wxh[7]("Rt",(0xc5),2)))..(_E0vTP and bL1as or tostring(km0G.Name))
elseif ToLEk==((wxh[7]("RYRYDXDADbeG",(0x72),2)))then
local _Fh8m=string.format(((wxh[7]("sYes",(0x7d),4))),km0G)
if#_Fh8m>((70+0x2b5)-0x2b5)then _Fh8m=string.sub(_Fh8m,(0x3-0x2),(0x15*0x2+0x1c))..((wxh[7]("zWzzVA",(0x3f),6)))end
if(((2291*3665+5)%12)==0x5)then end
return _Fh8m
elseif ToLEk==((wxh[7]("eceqDRGfczWt",(0x76),1)))or ToLEk==((wxh[7]("qczczszbzezDYD",(0x1e),5)))or ToLEk==((wxh[7]("fbXeXR",(0xd6),6)))then
return tostring(km0G)
elseif ToLEk==((wxh[7]("YWzYVDzbVf",(0x34),4)))then
local _h0xRH=((0+0xb7)-0xb7)
for DVgqa in pairs(km0G)do
_h0xRH=(wxh[9])({1,1,14,1,7},{(0x322-0x321)},_h0xRH)
if _h0xRH>(0xb*0x1+0x9)then return((wxh[7]("qfYAYAzfzRzGcVVVRGDeVR",(0x8e),2)))end
end
local bZ8B,_WiP=pcall(function()return EkTKI:JSONEncode(km0G)end)
if bZ8B then
if#_WiP>(0x15*0x2+0x4e)then _WiP=string.sub(_WiP,(0x28-0x27),(0xf78-0xf00))..((wxh[7]("AzfAfR",(0xa6),6)))end
if wxh[6](wxh[10][2])~=664300317 then error(0xdc6f) end
return _WiP
end
return((wxh[7]("qYYbYbzYVWzXzX",(0xa5),2)))
elseif ToLEk==((wxh[7]("RDYAYGVtRsVsqf",(0xab),5)))then
return string.format(((wxh[7]("zXYXYWzA",(0x6),5)) .. (wxh[7]("tAYeYRYt",(0x6),5)) .. (wxh[7]("YeXbYAYc",(0x6),5)) .. (wxh[7]("zVzYXYYV",(0x6),5))),km0G.X,km0G.Y,km0G.Z)
elseif ToLEk==((wxh[7]("AWAGfAAYtRqt",(0xc),2)))then
local t2ArO,iB5Sx=pcall(function()return km0G.Position end)
if(((2577*1423+5)%90)==0x18)then end
if t2ArO then return string.format(((wxh[7]("AzfeGbGqWzWGfAXD",(0x35),2)) .. (wxh[7]("cYAXfcXcXcWRXbts",(0x35),2)) .. (wxh[7]("ffWefzXftftf",(0x35),2))),iB5Sx.X,iB5Sx.Y,iB5Sx.Z)end
return((wxh[7]("zAzXbeYfYDYz",(0x15),4)))
elseif ToLEk==((wxh[7]("XcetGztVeGWA",(0x8d),3)))then
return string.format(((wxh[7]("qRffXeXbXRYc",(0xf3),2)) .. (wxh[7]("fVYWYWtGztzz",(0xf3),2)) .. (wxh[7]("YftGztzt",(0xf3),2))),math.floor(km0G.R*((255+0x229)-0x229)),math.floor(km0G.G*((255+0x215)-0x215)),math.floor(km0G.B*(0x430-0x331)))
end
if(((1529*858+3)%79)==0xd)then end
return tostring(km0G)
end
if(((2848*3962+4)%16)==0x9)then end
local rPU=((0+0x2e8)-0x2e8)
if(((3389*3687+6)%76)==0x1)then end
local _tDI=((0+0x374)-0x374)
if(((3068*2386+4)%94)==0x59)then end
local function wsFbS(KsR3G,Xbxb,...)
if(((1315*2798+1)%49)>=0x31)then end
local _hZc=(tick and tick())or os.time()
if _hZc-rPU>((1+0x1b9)-0x1b9)then
rPU=_hZc
if(((1995*1938+6)%55)==0x9)then end
_tDI=(0x372-0x372)
end
_tDI=(wxh[9])({1,1,14,1,7},{(0x263-0x262)},_tDI)
if(((878*978+1)%94)>=0x5e)then end
if _tDI>(0x438-0x410)then return end
if wxh[6](wxh[10][3])~=2588227 then error(0x8ac8) end
local Qz7C=select(((wxh[7]("Vt",(0x28),1))),...)
local WKbR={}
for G4x=(0x1f9-0x1f8),math.min(Qz7C,(0x4*0x2+0x0))do WKbR[G4x]=_fIo(select(G4x,...))end
local _WeZn9=((wxh[7]("bR",(0xbe),5)))
if typeof(Xbxb)==((wxh[7]("qsXsXsXtqettqtqY",(0xea),4)))then
local _YXE,RUx1=pcall(function()return Xbxb:GetFullName()end)
if(((1094*3324+2)%83)==0x4f)then end
_WeZn9=_YXE and RUx1 or tostring(Xbxb.Name)
end
if wxh[6](wxh[10][4])~=1257763705 then error(0x7233) end
kf8HN[#kf8HN+((1+0x376)-0x376)]=string.format(((wxh[7]("qYAtbVYczeXszqVAtqVR",(0xe4),2))),KsR3G,_WeZn9,table.concat(WKbR,((wxh[7]("bfYY",(0x57),6)))))
if(((735*1382+6)%59)==0x9)then end
if#kf8HN>(0x372-0x2aa)then table.remove(kf8HN,(0x2-0x1))end
end
if wxh[6](wxh[10][1])~=3866437942 then error(0xe9c0) end
local function _v1S()
if wxh[6](wxh[10][2])~=664300317 then error(0xb6db) end
local _GjrOE=_gO5E(((wxh[7]("VeAzDtYWcebzWteWeeVzttzsVeXz",(0xf4),3))))
local WCV=_gO5E(((wxh[7]("YYYtzRVVVXRG",(0x6b),6)) .. (wxh[7]("YYzWzzzbVARe",(0x6b),6)) .. (wxh[7]("YYVDVcRfRe",(0x6b),6))))
if(((2045*2767+6)%34)==0x17)then end
if not _GjrOE or not WCV then
_MUL(((wxh[7]("szWAsAWR",(0x79),5))),((wxh[7]("bzstXtstfXYtctWtRXWtqtAtYtAtftszqAeWcefWRWVe",(0x60),3)) .. (wxh[7]("stXtstfXYtctttftDtWtXtVtXteteXVtAtfzbAbfRe",(0x60),3))))
if wxh[6](wxh[10][3])~=2588227 then error(0x4521) end
return((not(0x0==0x0)))
end
if wxh[6](wxh[10][4])~=1257763705 then error(0xc37c) end
local WXvra=pcall(function()
local EdGXW
EdGXW=_GjrOE(game,((wxh[7]("GsGVGYWfscAGADfAfDft",(0xdd),6))),function(self,...)
local utPOW=WCV()
if not _SaUBf and typeof(self)==((wxh[7]("VeYbzeVbRzRfRsRA",(0x2a),5)))then
if utPOW==((wxh[7]("scfXfYAVsbADfDXtttXb",(0xf4),5)))or utPOW==((wxh[7]("YGqGqDqYbsYDzfYqYcYGztze",(0x8),4)))then
local _oWH=QNqIw[self.Name]
if _oWH then
if _oWH.mode==((wxh[7]("czGYGfWesc",(0x44),2)))then return end
if _oWH.mode==((wxh[7]("DeDGctcDsVseWD",(0x7f),1)))then
_SaUBf=((not(0x1==0x0)))
pcall(wsFbS,((wxh[7]("qRbsYc",(0xe7),2))),self,...)
_SaUBf=(((1+1)==0x1))
if _oWH.args then return EdGXW(self,_XOo(_oWH.args))end
return EdGXW(self,...)
end
end
_SaUBf=((not(0x1==0x0)))
pcall(wsFbS,((wxh[7]("AVfWXe",(0x28),2))),self,...)
_SaUBf=((not(0x0==0x0)))
elseif utPOW==((wxh[7]("XqqDbWqAXezezARWzXzXYbYszYzA",(0x98),5)))then
_SaUBf=((0x0==0x0))
pcall(wsFbS,((wxh[7]("XbVcRV",(0x2e),1))),self,...)
_SaUBf=((not(0x0==0x0)))
end
end
return EdGXW(self,...)
end)
end)
if wxh[6](wxh[10][1])~=3866437942 then error(0xa4ee) end
return WXvra
end
local YlBtB=setmetatable({},{__mode=((wxh[7]("YX",(0x81),3)))})
local function _YNZml()
if(((3621*2530+2)%75)==0x2)then end
local QCV=lQGI1.LocalPlayer
local _JpEBs={pQ5O9}
if wxh[6](wxh[10][2])~=664300317 then error(0x6a5e) end
if QCV then
table.insert(_JpEBs,QCV:FindFirstChild(((wxh[7]("ReVYceRzeeDWcGeRWc",(0x66),2)))))
table.insert(_JpEBs,QCV:FindFirstChild(((wxh[7]("cXGXzXqtbXYtAqtXWtVXYtRttq",(0x60),3)))))
end
if(((1552*235+3)%54)==0x30)then end
for rdoX8,O4v in ipairs(_JpEBs)do
if O4v then
local _f09ra,cplG=pcall(function()return O4v:GetDescendants()end)
if _f09ra and type(cplG)==((wxh[7]("YXzXzfzRRb",(0x70),6)))then
for DJ0=(0xc-0xb),math.min(#cplG,(0x67e*0x2+0x2a4))do
local WYVX=cplG[DJ0]
local qPXL=WYVX.ClassName
if(qPXL==((wxh[7]("bVXYXbXYtWbXtRqebebRbq",(0x8),5)))or qPXL==((wxh[7]("bYqXqtbbbtYeYV",(0xd),4)) .. (wxh[7]("qRqqbAYVYDbzYD",(0xd),4)) .. (wxh[7]("tzbezAqqYDbYbb",(0xd),4))))and not YlBtB[WYVX]then
YlBtB[WYVX]=((1<2))
if(((2149*2706+4)%34)>=0x22)then end
pcall(function()
WYVX.OnClientEvent:Connect(function(...)
if _SaUBf then return end
_SaUBf=((not(0x1==0x0)))
pcall(wsFbS,((wxh[7]("cscf",(0x48),5))),WYVX,...)
_SaUBf=(((0x1-0x1)==0x2))
end)
end)
end
if DJ0%(0x4a4-0x378)==(0x29b-0x29b)then task.wait()end
end
end
end
end
end
local Zlf6=setmetatable({},{__mode=((wxh[7]("Ge",(0xd1),5)))})
local function bvc(MZfHu)
if Zlf6[MZfHu]~=nil then return Zlf6[MZfHu]end
local JFRP=""
if(((1197*986+6)%28)==0xd)then end
local _DWo=_gO5E(((wxh[7]("tetstYtstYtVqqqYbX",(0xf1),4))))
if _DWo then
local I1sG,rmC=pcall(_DWo,MZfHu)
if wxh[6](wxh[10][3])~=2588227 then error(0xd234) end
if I1sG and type(rmC)==((wxh[7]("VVVWReeRDfGb",(0x55),1)))and#rmC>(0x97-0x97)then JFRP=rmC end
end
if(((1064*295+2)%94)==0x43)then end
if JFRP==""then
local nVZuw,_mOI=pcall(function()return MZfHu.Source end)
if nVZuw and type(_mOI)==((wxh[7]("XstzqVqAqYzc",(0xfc),1)))and#_mOI>((0+0xf0)-0xf0)then JFRP=_mOI end
end
Zlf6[MZfHu]=JFRP
if wxh[6](wxh[10][4])~=1257763705 then error(0xd006) end
return JFRP
end
local chYlM={
((wxh[7]("fGfbtDXftcqstR",(0xe7),2))),((wxh[7]("sWsbsAAssfXtXbtDqeqcYtzt",(0xb6),1))),((wxh[7]("DADses",(0x75),4))),((wxh[7]("GfGqWesW",(0x3c),2))),((wxh[7]("ttXfbqqqbcYDzsRGVGVf",(0xfd),1))),((wxh[7]("XfbXqVbDbebRbX",(0x8e),5))),((wxh[7]("eceGeGctGWcVGt",(0x25),6))),
((wxh[7]("YqRDRGRcRbRAVWVYVfVcRDVteeeR",(0x2d),5))),((wxh[7]("sGWRszsXAVAzfAftXDXV",(0x2),2))),((wxh[7]("qzqDWWqXzzfefsRtcYbets",(0x8c),3))),((wxh[7]("ActztRbDbD",(0xed),1)) .. (wxh[7]("AXtzXXbRbz",(0xed),1)) .. (wxh[7]("AttsXVqqbt",(0xed),1)) .. (wxh[7]("AqtY",(0xed),1))),((wxh[7]("eVDAGGcWcWWDWAfXfqAXtbXt",(0x7c),1))),
((wxh[7]("bqYebfbzzDYYYt",(0x1d),4))),((wxh[7]("VqVsDfesGq",(0x65),1)) .. (wxh[7]("RRVtDGecGb",(0x65),1)) .. (wxh[7]("RWRWeADsGA",(0x65),1)) .. (wxh[7]("VtVs",(0x65),1))),((wxh[7]("bzYWbqYfYtzY",(0x20),4)) .. (wxh[7]("YDYWYqYAYtzt",(0x20),4)) .. (wxh[7]("qRbzYtYD",(0x20),4))),((wxh[7]("qYbDbqbzzeYtzWVAVRRtRAeDDqes",(0x49),6))),((wxh[7]("tXtcXqtDXeXAXbXfXfXR",(0xff),5))),
((wxh[7]("etWtztztztVtqXYtWt",(0xd0),3)) .. (wxh[7]("sXbtsXztVtYXDtAt",(0xd0),3))),((wxh[7]("qAqDbDbq",(0xd8),2)) .. (wxh[7]("qXtzqqqY",(0xd8),2)) .. (wxh[7]("tfqWbDbX",(0xd8),2)) .. (wxh[7]("tXqzqfbb",(0xd8),2)) .. (wxh[7]("qY",(0xd8),2))),((wxh[7]("bDbWbbbWbbbzYtYbzf",(0x10),4))),((wxh[7]("WqWWsbAWsbfDfbXttetYtGqzqfbc",(0xac),6))),((wxh[7]("qsGfcbtYbeYGAfzXfzGRRGVs",(0x2d),3))),
((wxh[7]("fztWXYqGtRbAbXYWYWztVf",(0x84),6))),((wxh[7]("VzRRVtDfDGGRcssGsf",(0x58),1))),((wxh[7]("czGfcWsYWzfffzAe",(0x93),1))),((wxh[7]("AzXWXYbWbYqA",(0xee),1))),((wxh[7]("fXXsDefzztYscDez",(0x74),3))),((wxh[7]("VbVfVRDDDYDYeWcGccGf",(0x2d),6))),((wxh[7]("sDsDWsWfsAWWWAWcsf",(0xe0),5))),
((wxh[7]("bebbbRbb",(0x16),4)) .. (wxh[7]("qAbAbVbD",(0x16),4)) .. (wxh[7]("bsqfbRYA",(0x16),4)) .. (wxh[7]("qsqbbsbf",(0x16),4))),((wxh[7]("XWDGYVGzRtefqGbDzYbbffqsbeqRXq",(0x3),3))),((wxh[7]("bebGqYYcbzzGzX",(0xb9),2))),((wxh[7]("bbzVzqYfVWRWetDYeD",(0x2a),1))),((wxh[7]("RbRYVsRVVRbAVfVzefeXeG",(0xb3),5))),((wxh[7]("RYRRRVDseXeseXeAcYcWGAGW",(0x65),4))),
((wxh[7]("AYYVXVYDYDfGsGAstseADA",(0x6f),3))),((wxh[7]("cGbtqRAWDbtDAAGzYG",(0x4a),3)) .. (wxh[7]("GXbVzsYqGeffczcG",(0x4a),3))),((wxh[7]("sAfzfRXq",(0xcd),1)) .. (wxh[7]("WzAqAVtR",(0xcd),1)) .. (wxh[7]("WefeARtb",(0xcd),1)) .. (wxh[7]("WbAYAcXq",(0xcd),1)) .. (wxh[7]("sY",(0xcd),1))),((wxh[7]("VbVcReVWVb",(0x31),5)) .. (wxh[7]("YsRXRqYVRq",(0x31),5)) .. (wxh[7]("RRRbReVeVe",(0x31),5)) .. (wxh[7]("VXVG",(0x31),5))),((wxh[7]("bGqeqsqtqebGzbzz",(0x16),5))),
((wxh[7]("VzDcDbDfebDRefcGcRGGGzGRWDsAsb",(0x36),2))),((wxh[7]("qDtbqcbAbcYVzAzqzVRcVYRf",(0x67),6))),((wxh[7]("DzcGczGDcqGbGAWsWYsVscAXAz",(0x24),2))),((wxh[7]("scsXWqAcAWAqAVfRXbXfXGtDtfqX",(0xe7),2))),((wxh[7]("WeecbsWA",(0x8e),3)) .. (wxh[7]("teeGqsVf",(0x8e),3)) .. (wxh[7]("GefcVWtf",(0x8e),3)) .. (wxh[7]("XDfcbsfA",(0x8e),3)) .. (wxh[7]("VA",(0x8e),3))),
((wxh[7]("bRqVYqztYz",(0x1a),1)) .. (wxh[7]("bYqRzbzRzW",(0x1a),1)) .. (wxh[7]("qqqWYVzWzA",(0x1a),1)) .. (wxh[7]("qYbc",(0x1a),1))),((wxh[7]("zfzGzVVXVAVYRtDReqeWcb",(0x3f),6))),((wxh[7]("zDYbzsVGztzbVXVqRARfRWDceDDX",(0x35),4))),((wxh[7]("YGRcRVeV",(0x4e),1)) .. (wxh[7]("YsRbVAeR",(0x4e),1)) .. (wxh[7]("YsRWVeDb",(0x4e),1)) .. (wxh[7]("YsRbRReX",(0x4e),1))),((wxh[7]("qcqeYGzXRRVXVDeqDDcYczczsWsqfR",(0x21),1))),
}
if(((351*3079+2)%86)>=0x56)then end
local function _y1TZ(lF0ng,_fRUR,EdJ)
if wxh[6](wxh[10][1])~=3866437942 then error(0xc177) end
local qoJ={}
if wxh[6](wxh[10][2])~=664300317 then error(0xa9a1) end
local w6SW=(0xdf-0xdf)
if(((1754*2100+1)%33)==0x0)then end
local function _kWQp(jjfn2,Usu,AXi)
if(((1869*3747+6)%57)>=0x39)then end
if w6SW>=EdJ then return end
if wxh[6](wxh[10][3])~=2588227 then error(0xed96) end
w6SW=(wxh[9])({1,1,14,1,7},{(0x13-0x12)},w6SW)
local z0pDi=""
if wxh[6](wxh[10][4])~=1257763705 then error(0xe7cb) end
if jjfn2:IsA(((wxh[7]("cRGYsRsXWbfb",(0x31),2)) .. (wxh[7]("GAGYARsWszss",(0x31),2)) .. (wxh[7]("GcWAWWsDsRsG",(0x31),2))))then z0pDi=((wxh[7]("tcWXqqzzYVbeecDDAG",(0x9e),3)))
elseif jjfn2:IsA(((wxh[7]("GcGtGectWfsVssGR",(0xfa),6))))then z0pDi=((wxh[7]("GcGtXXXqqYqsRq",(0xe0),1)))
elseif jjfn2:IsA(((wxh[7]("XbtXqXtVzAbzbsYeYqztRG",(0xb3),2))))or jjfn2:IsA(((wxh[7]("XXbcbtbVbqqVXVbDqYzYYXzDztzz",(0x11),5))))then z0pDi=((wxh[7]("eAftcVssDbWefAWXYf",(0x3a),3)))end
qoJ[#qoJ+(0x14-0x13)]=AXi..jjfn2.Name..((wxh[7]("Rcce",(0xdc),3)))..jjfn2.ClassName..((wxh[7]("YW",(0x59),1)))..z0pDi
if Usu<_fRUR then
local _ZEL=jjfn2:GetChildren()
if wxh[6](wxh[10][1])~=3866437942 then error(0x3027) end
for Fvqb5=(0x2-0x1),math.min(#_ZEL,(0x9*0x2+0x6))do
_kWQp(_ZEL[Fvqb5],Usu+(0x41-0x40),AXi..((wxh[7]("AbfW",(0xa3),6))))
end
end
end
if wxh[6](wxh[10][2])~=664300317 then error(0xe1a1) end
_kWQp(lF0ng,(0x138-0x137),"")
return table.concat(qoJ,((wxh[7]("XX",(0x66),2))))
end
if(((712*1851+4)%18)==0x3)then end
local function YRQ()
if(((2643*3355+1)%95)==0x41)then end
local vFX={}
local ouqr={}
local SuK=lQGI1.LocalPlayer
if(((2207*3763+4)%72)==0x3c)then end
local OZr={pQ5O9,workspace}
if SuK then
table.insert(OZr,SuK:FindFirstChild(((wxh[7]("YfGYDeDfGbteDftqeVWWWXcRfe",(0x8b),3)))))
if(((1864*2019+6)%72)==0x30)then end
table.insert(OZr,SuK:FindFirstChild(((wxh[7]("cXeteGeADtebceeADt",(0xc2),5)))))
end
if wxh[6](wxh[10][3])~=2588227 then error(0xedd4) end
for _SHq,uY7A in ipairs(OZr)do
if uY7A then
local hEfQd,Dzc2d=pcall(function()return uY7A:GetDescendants()end)
if wxh[6](wxh[10][4])~=1257763705 then error(0xcf8a) end
if hEfQd then
for jI6B,s5Hn in ipairs(Dzc2d)do
if s5Hn:IsA(((wxh[7]("cGefGWebsWsb",(0x83),1)) .. (wxh[7]("ezDeGDDbsWWD",(0x83),1)) .. (wxh[7]("ebDGGYcAsVsY",(0x83),1))))and not ouqr[s5Hn]then
ouqr[s5Hn]=((0x0==0x0))
if wxh[6](wxh[10][1])~=3866437942 then error(0x86a2) end
vFX[#vFX+(0x112-0x111)]=s5Hn
end
end
end
end
end
if wxh[6](wxh[10][2])~=664300317 then error(0xc6c7) end
return vFX
end
local function Nyrf()
if wxh[6](wxh[10][3])~=2588227 then error(0x40e2) end
local xDg9={}
local TKz={}
local aM32f=lQGI1.LocalPlayer
if(((2953*2594+2)%80)>=0x50)then end
local nB0={pQ5O9,workspace}
if(((2967*1464+3)%69)==0x8)then end
if aM32f then
table.insert(nB0,aM32f:FindFirstChild(((wxh[7]("bDbebbqVbeqGXtbVqe",(0xe),5)))))
table.insert(nB0,aM32f:FindFirstChild(((wxh[7]("eYcscfGqcsWRAtsWWAsXsVsRsb",(0xd8),5)))))
end
for _eyE,Z9Na in ipairs(nB0)do
if Z9Na then
local a3QU,_wwO8=pcall(function()return Z9Na:GetDescendants()end)
if a3QU then
for _XQ5SJ,cSvza in ipairs(_wwO8)do
local cGO=cSvza.ClassName
if(((2870*1417+1)%11)>=0xb)then end
if(cGO==((wxh[7]("WtAbAYtbtGbRXXbAzAYXVz",(0xd7),1)))or cGO==((wxh[7]("sXsVAbAffRfbfbbetttetzqAbsYR",(0xd7),2)))or cGO==((wxh[7]("efDGDWeAeWeYct",(0x68),4)) .. (wxh[7]("DqDseectebeXeb",(0x68),4)) .. (wxh[7]("RXDYGeDsebefeA",(0x68),4)))or cGO==((wxh[7]("VAYXRDRRRtRfRVVqYtRRVGVzRW",(0x2c),5))))and not TKz[cSvza]then
TKz[cSvza]=(((0x1+0x0)==0x1))
if wxh[6](wxh[10][4])~=1257763705 then error(0xfbe1) end
xDg9[#xDg9+((1+0x80)-0x80)]=cSvza
end
end
end
end
end
if wxh[6](wxh[10][1])~=3866437942 then error(0x194b) end
return xDg9
end
if(((495*2340+3)%43)>=0x2b)then end
local function _h1vMH()
if wxh[6](wxh[10][2])~=664300317 then error(0x9724) end
local lA7T={}
if wxh[6](wxh[10][3])~=2588227 then error(0xe149) end
local _uPcEh=(0x1a9-0x1a9)
local function wUX(_icx)
if wxh[6](wxh[10][4])~=1257763705 then error(0xf61e) end
lA7T[#lA7T+(0x175-0x174)]=tostring(_icx)
if wxh[6](wxh[10][1])~=3866437942 then error(0x8c9d) end
_uPcEh=(wxh[9])({1,1,14,1,7},{(0x2b4-0x2b3)},_uPcEh)
if wxh[6](wxh[10][2])~=664300317 then error(0x1884) end
if _uPcEh%(0x10*0x3+0xc)==(0x0-0x0)then task.wait()end
end
wUX(((wxh[7]("AbfGbGVRDW",(0x8a),4)) .. (wxh[7]("qXRYVcbtVq",(0x8a),4)) .. (wxh[7]("DWqRVDecbY",(0x8a),4)) .. (wxh[7]("RXDYbGzVRf",(0x8a),4)) .. (wxh[7]("qfDVRe",(0x8a),4))))
wUX("")
wUX(((wxh[7]("GzGccWeescAsGAWbGt",(0xd4),1))))
wUX(((wxh[7]("qqtffGfcXstR",(0xb),2)))..tostring(game.Name))
if(((2434*883+2)%82)==0x17)then end
wUX(((wxh[7]("fGfqAXtRXqqbbeRctb",(0xcf),1)))..tostring(game.PlaceId))
wUX(((wxh[7]("cAGDGDDYsYeeGV",(0x86),1)))..tostring(game.JobId))
if(((1483*3080+4)%31)==0x17)then end
local QnhEi=lQGI1.LocalPlayer
if QnhEi then
wUX(((wxh[7]("qqYzDVDqcfeXcYetGVGYWfsYWc",(0x1),6)))..QnhEi.Name..((wxh[7]("tcGbtYAYsGAAsVXYfAbR",(0xae),4)))..tostring(QnhEi.UserId)..((wxh[7]("VAGWGRccsVAefefWfefqAeWtqVsb",(0xbc),6)))..tostring(QnhEi.AccountAge)..((wxh[7]("qzVeVb",(0x5a),5))))
end
local DX2SJ=lQGI1:GetPlayers()
if(((4012*721+6)%66)>=0x42)then end
wUX("")
wUX(((wxh[7]("bfqWsqXbRYzVqGbGXzRqXbqzeRAs",(0x5e),1)) .. (wxh[7]("GzAczWzbXRVRYVzYXcXeRWtcWVYb",(0x5e),1)))..#DX2SJ..((wxh[7]("ctbXYbsYecGsGR",(0xc2),3))))
for yfV,_m3qN in ipairs(DX2SJ)do
local TrE2L={_m3qN.Name,((wxh[7]("cesesRfW",(0xf8),6)))..tostring(_m3qN.UserId)}
if _m3qN.DisplayName and _m3qN.DisplayName~=_m3qN.Name then TrE2L[#TrE2L+(0x23f-0x23e)]=((wxh[7]("GqfRfDXWtetztYqD",(0xbb),6))).._m3qN.DisplayName end
if _m3qN.Team then TrE2L[#TrE2L+((1+0x26)-0x26)]=((wxh[7]("ReezDqGGAY",(0x6d),1))).._m3qN.Team.Name end
if(((1956*885+1)%14)==0x0)then end
local _TpVR=_m3qN.Character
if wxh[6](wxh[10][3])~=2588227 then error(0x8d8a) end
if _TpVR then
local aBeP4=_TpVR:FindFirstChildOfClass(((wxh[7]("zetcXfGXszAVfceA",(0x6d),3))))
if(((1781*1298+3)%68)>=0x44)then end
if aBeP4 then TrE2L[#TrE2L+(0x15-0x14)]=string.format(((wxh[7]("fAbGbYYYYtttzAzRVRzVbcYe",(0xcf),2))),aBeP4.Health,aBeP4.MaxHealth)end
if wxh[6](wxh[10][4])~=1257763705 then error(0x9bdf) end
local Ypm0W=_TpVR:FindFirstChild(((wxh[7]("GqWcsAsesDXW",(0x2c),2)) .. (wxh[7]("GsWeWXAYAeAG",(0x2c),2)) .. (wxh[7]("WGWYAWfY",(0x2c),2))))
if wxh[6](wxh[10][1])~=3866437942 then error(0x57ab) end
if Ypm0W then TrE2L[#TrE2L+(0x1c-0x1b)]=string.format(((wxh[7]("RsYAzezf",(0xb1),2)) .. (wxh[7]("YYDteccc",(0xb1),2)) .. (wxh[7]("DcDbebeb",(0xb1),2)) .. (wxh[7]("DWeWeWVe",(0xb1),2)) .. (wxh[7]("zqef",(0xb1),2))),Ypm0W.Position.X,Ypm0W.Position.Y,Ypm0W.Position.Z)end
end
wUX(string.format(((wxh[7]("DAcYYtRqcGVD",(0x4d),3))),yfV,table.concat(TrE2L,((wxh[7]("RfbAtz",(0x1b),1))))))
end
if(((2405*3776+1)%34)>=0x22)then end
if QnhEi and QnhEi.Character then
local yTRp=QnhEi.Character:FindFirstChildOfClass(((wxh[7]("fqscsRfDAXAYffXe",(0xbe),4))))
if yTRp then
wUX(string.format(((wxh[7]("sWAAffbsqcGeAeDtAAsXeVsGfXGsfAXzWq",(0xc8),2)) .. (wxh[7]("WtsXfVAsARAVqDzeXszqYtqtqRbAbczAYs",(0xc8),2)) .. (wxh[7]("XGsGAAAVfGfVqcXeXbXqbYVzqeRAVsbfYb",(0xc8),2)) .. (wxh[7]("tbXqsYfDAsfWtqXeXbXqbYqXqeYADcbADb",(0xc8),2)) .. (wxh[7]("fAbcbYYYbbtftcqebGbAzqDtbz",(0xc8),2))),
tostring(yTRp.WalkSpeed),tostring(yTRp.JumpPower),tostring(yTRp.JumpHeight),tostring(yTRp.UseJumpPower),yTRp.Health))
end
end
if(((1341*219+4)%39)==0x3)then end
wUX("")
if wxh[6](wxh[10][2])~=664300317 then error(0x56e2) end
wUX(((wxh[7]("cszqYYGtsbAcsDDqecfWezzR",(0xec),1)) .. (wxh[7]("VGfAWGGXWAAzszcYcGffeeYf",(0xec),1))))
if wxh[6](wxh[10][3])~=2588227 then error(0x368e) end
local _MFAm={}
local tBT2={}
if(((2182*380+2)%12)==0x7)then end
for QC9,L9kZ in ipairs(chYlM)do
if _N1kjf[L9kZ]~=nil then _MFAm[#_MFAm+(0x247-0x246)]=L9kZ else tBT2[#tBT2+(0x36e-0x36d)]=L9kZ end
end
wUX(((wxh[7]("fbAXDeeYzDDRGAVf",(0x2c),2)))..table.concat(_MFAm,((wxh[7]("YzzV",(0xf5),4)))))
if(((1703*1497+1)%82)>=0x52)then end
wUX(((wxh[7]("YbRbDczYcceqtAbs",(0xae),4)))..table.concat(tBT2,((wxh[7]("eGcW",(0x3b),4)))))
local jxQaX=YRQ()
for mkG,Oic in ipairs(jxQaX)do bvc(Oic)end
local MJx=Nyrf()
wUX("")
if wxh[6](wxh[10][4])~=1257763705 then error(0xdd96) end
wUX(((wxh[7]("beXszqzeqezfVXbteqDWYYeVDcVDqRbGbq",(0x1b),2)) .. (wxh[7]("WzRGzWtqzqDebcVRRqYsRYGczbcAceRess",(0x1b),2)))..#MJx..((wxh[7]("teYzDtYzVWetsV",(0xb9),6))))
if(((2667*3727+2)%24)==0x7)then end
for sOWB0=((1+0x1d7)-0x1d7),math.min(#MJx,(0x618-0x5a0))do
local hyT=MJx[sOWB0]
if(((1859*2117+6)%78)==0x23)then end
local dph={}
for hEAL,_FWPN in ipairs(jxQaX)do
local O6w=Zlf6[_FWPN]or""
if#O6w>((0+0x25f)-0x25f)and string.find(O6w,hyT.Name,(0x16a-0x169),(((0x1+0x0)==0x1)))then
dph[#dph+(0x1cc-0x1cb)]=_FWPN:GetFullName()
if#dph>=((4+0xae)-0xae)then break end
end
end
if(((2902*1328+4)%21)==0x0)then end
local o4y9=(wxh[9])({1,1,15,14,1,5},{(0x230-0x230)},dph)and(((wxh[7]("zzYAzqVY",(0xf9),4)))..table.concat(dph,((wxh[7]("XDXt",(0x28),5)))))or""
wUX(string.format(((wxh[7]("sqGeAVezWfVVDAfsqXeezb",(0xf6),3))),hyT.ClassName,hyT:GetFullName(),o4y9))
end
wUX("")
wUX(((wxh[7]("sAsbAGqGzDRRbceGeWbVVY",(0x75),4)) .. (wxh[7]("zztfzbRzqWDDVVbfRWeA",(0x75),4))))
if wxh[6](wxh[10][1])~=3866437942 then error(0xb139) end
local _zuqWD={}
for _DDuN,SAQ22 in pairs(QNqIw)do _zuqWD[#_zuqWD+((1+0x10f)-0x10f)]=_DDuN..((wxh[7]("RD",(0x19),5)))..tostring(SAQ22.mode)end
if(((332*3528+2)%25)>=0x19)then end
wUX(#_zuqWD>(0x0-0x0)and table.concat(_zuqWD,((wxh[7]("eVDs",(0xc0),1))))or((wxh[7]("qRcRcRXfzc",(0x4d),6))))
wUX("")
wUX(((wxh[7]("DezqbXcfecYRtYqDqf",(0x2e),2)) .. (wxh[7]("DfzRbYeYDAYVcDDWVc",(0x2e),2)) .. (wxh[7]("DGecbfcARtYRDADXVA",(0x2e),2))))
if(((459*2659+4)%22)==0x4)then end
if#kf8HN==((0+0x12c)-0x12c)then
wUX(((wxh[7]("czczRAttffAVWees",(0x68),3))))
else
if(((2281*3253+2)%65)==0x2c)then end
for Jq3=math.max(((1+0x317)-0x317),#kf8HN-(0x306-0x2cb)),#kf8HN do wUX(kf8HN[Jq3])end
end
wUX("")
if wxh[6](wxh[10][2])~=664300317 then error(0x54b0) end
wUX(((wxh[7]("WfWcfVbGzYYRbWzGVDqRRYzG",(0xcc),5)) .. (wxh[7]("XGYezRbWVWzzbfVeVVqRYVRW",(0xcc),5)) .. (wxh[7]("XGYqRebVzfRqbqVXYzAt",(0xcc),5)))..#jxQaX..((wxh[7]("XYzqRDqeXGWbDD",(0xfd),3))))
if wxh[6](wxh[10][3])~=2588227 then error(0x6e06) end
local tIq=(0x4956*0x2+0x1164)
if wxh[6](wxh[10][4])~=1257763705 then error(0xd38a) end
for _a4vIf,guO in ipairs(jxQaX)do
local _XYc4=Zlf6[guO]or""
wUX(string.format(((wxh[7]("VqtVRGRRYtbqDRVDcccAczGW",(0xa1),2)) .. (wxh[7]("VXfcfGGRtAXfsAccVscbcR",(0xa1),2))),guO.ClassName,guO:GetFullName(),#_XYc4))
if#_XYc4>(0x1f1-0x1f1)and tIq>(0x0-0x0)then
local b6Ber=string.sub(_XYc4,(0x3a-0x39),math.min(#_XYc4,((4000+0x19d)-0x19d)))
wUX(b6Ber)
if(((2143*2535+1)%74)==0x2)then end
tIq=(wxh[9])({1,1,1,2,15,11},{},tIq,b6Ber)
end
if tIq<=(0x31-0x31)then
wUX(((wxh[7]("tezXDtGXVAGcsARGGRAcDWWc",(0xb5),4)) .. (wxh[7]("ccztDYeAVAGVcRRfGectYc",(0xb5),4))))
break
end
end
wUX("")
wUX(((wxh[7]("GRVfXRqYzsXDzzfYtbVA",(0x2b),3)) .. (wxh[7]("WfWqGeeWRqfVfAfYbDzV",(0x2b),3)) .. (wxh[7]("DfDqbeRsDbARAAGXRRtG",(0x2b),3))))
wUX(_y1TZ(pQ5O9,(0x28b-0x289),(0x6*0x2+0x184)))
wUX("")
wUX(((wxh[7]("zVVGVbcXXbtX",(0xfd),4)) .. (wxh[7]("eqXWsccqfsXt",(0xfd),4)) .. (wxh[7]("VeqRtYtVqqqf",(0xfd),4)) .. (wxh[7]("teqsqXqb",(0xfd),4))))
if(((1240*2875+5)%40)>=0x28)then end
wUX(_y1TZ(workspace,(0x149-0x147),(0xa6*0x2+0x44)))
if wxh[6](wxh[10][1])~=3866437942 then error(0x146b) end
wUX("")
wUX(((wxh[7]("GzsbqbfGsVYWDfeGeY",(0xfe),6)) .. (wxh[7]("WzffqffeXYYGXRXtzV",(0xfe),6)) .. (wxh[7]("AffsqfsGAbYWqefYzV",(0xfe),6))))
if wxh[6](wxh[10][2])~=664300317 then error(0xf18f) end
local bZKt=_gO5E(((wxh[7]("tttWqWqqbDYfYRYVzq",(0x89),6))))
if wxh[6](wxh[10][3])~=2588227 then error(0x4646) end
if bZKt then
local _ncn,_jYH=pcall(bZKt,((wxh[7]("ef",(0xb3),2))))
if _ncn and type(_jYH)==((wxh[7]("eVGAGqGsWe",(0x8e),4)))then
for vAr8=(0x109-0x108),math.min(#_jYH,(0x2d0-0x294))do wUX(tostring(_jYH[vAr8]))end
end
else
wUX(((wxh[7]("sqeAcYesbqVGttDDDAcRWDteXzcGcW",(0x59),3))))
end
wUX("")
wUX(((wxh[7]("eGfVRVVeqRtReszYYYssbeRzqYRbzA",(0x1b),3))))
if#E0hV9==(0x14c-0x14c)then
wUX(((wxh[7]("tsAYbYWqqbWbcRcc",(0x5f),3))))
else
for pYkbF=math.max((0x1a2-0x1a1),#E0hV9-(0x2b8-0x29b)),#E0hV9 do wUX(E0hV9[pYkbF])end
end
local _mEvt2=table.concat(lA7T,((wxh[7]("Wq",(0xa4),2))))
if wxh[6](wxh[10][4])~=1257763705 then error(0x31f3) end
if#_mEvt2>(0xed0a-0x2aa)then
_mEvt2=string.sub(_mEvt2,(0x51-0x50),(0x668a0-0x57e40))..((wxh[7]("cAfcXeXqtGfX",(0x89),6)) .. (wxh[7]("ctRezXWGeDcz",(0x89),6)) .. (wxh[7]("cADtVXWsVYcz",(0x89),6)) .. (wxh[7]("cfRWzbWcefcs",(0x89),6)) .. (wxh[7]("XsecDW",(0x89),6)))
end
if wxh[6](wxh[10][1])~=3866437942 then error(0x98a7) end
return _mEvt2
end
if wxh[6](wxh[10][2])~=664300317 then error(0x7927) end
local function PhqW(h4FA)
local LKzYl=_gO5E(((wxh[7]("RzDRDXDteVeset",(0x6b),4))))or _gO5E(((wxh[7]("GVWAsbscszfDAqXWfqfzXWtf",(0xf9),2))))
if not LKzYl then
local y87=_N1kjf.syn
if type(y87)==((wxh[7]("zcYcYcReRR",(0xab),5)))and type(y87.request)==((wxh[7]("bcqWqDqXbYqYqzze",(0x14),5)))then LKzYl=y87.request end
end
if(((4044*102+4)%93)>=0x5d)then end
if not LKzYl then return nil,((wxh[7]("qzDcbczDcDVXzGGt",(0xa4),6)) .. (wxh[7]("GWqAYcesztRGGDRb",(0xa4),6)) .. (wxh[7]("WGtetttWqzbcqRYs",(0xa4),6)) .. (wxh[7]("XsXctXXVqXbsbVbb",(0xa4),6)) .. (wxh[7]("qYbWqRYX",(0xa4),6)))end
if(((3144*1962+2)%69)==0x38)then end
local _FVela,_Xb8=pcall(LKzYl,h4FA)
if wxh[6](wxh[10][3])~=2588227 then error(0x1f14) end
if not _FVela then return nil,tostring(_Xb8)end
if type(_Xb8)~=((wxh[7]("eXcXcfcRWb",(0x20),6)))then return nil,((wxh[7]("RbRzWzezDRAAeAWqfRGXAftbWYsbbA",(0x26),6)))end
return _Xb8,nil
end
local function RE60G(U4V)
local QVqHF={}
if(((1285*119+3)%72)==0x9)then end
local lZT=(0x29-0x28)
if wxh[6](wxh[10][4])~=1257763705 then error(0xd5aa) end
local _cNxa=(wxh[9])({1,1,15},{},U4V)
if wxh[6](wxh[10][1])~=3866437942 then error(0xce0c) end
while lZT<=_cNxa do
local _jOtaS,BqCy=string.find(U4V,((wxh[7]("tqbbzX",(0x21),3))),lZT,(((2-1)==0x1)))
if wxh[6](wxh[10][2])~=664300317 then error(0xb9e3) end
if not _jOtaS then
QVqHF[#QVqHF+(0x18e-0x18d)]={kind=((wxh[7]("zYRGebAe",(0xd9),3))),value=string.sub(U4V,lZT)}
break
end
if wxh[6](wxh[10][3])~=2588227 then error(0xbc27) end
if _jOtaS>lZT then
QVqHF[#QVqHF+((1+0x173)-0x173)]={kind=((wxh[7]("GXWYGVWf",(0xa8),4))),value=string.sub(U4V,lZT,_jOtaS-(0x2d3-0x2d2))}
end
if wxh[6](wxh[10][4])~=1257763705 then error(0x2f1f) end
local sxxoc=string.find(U4V,((wxh[7]("tR",(0x62),6))),BqCy,((0x0==0x0)))
local PAUU,TzR
if wxh[6](wxh[10][1])~=3866437942 then error(0x7bd7) end
if sxxoc then
PAUU=string.sub(U4V,BqCy+((1+0xa)-0xa),sxxoc-(0x26-0x25))
TzR=(wxh[9])({1,1,14,1,7},{(0x5-0x4)},sxxoc)
else
PAUU=string.sub(U4V,BqCy+(0x1fb-0x1fa))
if(((673*4072+4)%35)==0xd)then end
TzR=(wxh[9])({1,1,14,1,7},{(0x37f-0x37e)},_cNxa)
end
if wxh[6](wxh[10][2])~=664300317 then error(0x33ef) end
local _TlT,vpg=string.find(U4V,((wxh[7]("qeqqbG",(0xa4),6))),TzR,((0x0==0x0)))
if not _TlT then
QVqHF[#QVqHF+(0x2b6-0x2b5)]={kind=((wxh[7]("AWAYXDfz",(0xdd),6))),lang=h5gvN(PAUU),value=string.sub(U4V,TzR)}
break
end
QVqHF[#QVqHF+(0x1e5-0x1e4)]={kind=((wxh[7]("becbDsWR",(0x86),3))),lang=h5gvN(PAUU),value=string.sub(U4V,TzR,_TlT-(0xc0-0xbf))}
if wxh[6](wxh[10][3])~=2588227 then error(0xfcd1) end
lZT=(wxh[9])({1,1,14,1,7},{((1+0xd3)-0xd3)},vpg)
end
return QVqHF
end
if(((3034*2477+2)%72)==0x2b)then end
local iElF
local cKy
if(((3453*3397+4)%51)==0x6)then end
local IkL={
bg=Color3.fromHex(((wxh[7]("WeAsDVDqeReDce",(0x90),1)))),
panel=Color3.fromHex(((wxh[7]("VDzfzXVezRVbzY",(0xff),4)))),
panel2=Color3.fromHex(((wxh[7]("WGAcDcDbeVczsD",(0x92),1)))),
surface=Color3.fromHex(((wxh[7]("cGefcfctGsGbGA",(0xe4),6)))),
surface2=Color3.fromHex(((wxh[7]("RcRsRstXqzqcbq",(0x21),1)))),
border=Color3.fromHex(((wxh[7]("DYDcRXDbeGesDY",(0x2b),4)))),
borderSoft=Color3.fromHex(((wxh[7]("WYeqDtsXtRtVVY",(0x21),3)))),
accent=Color3.fromHex(((wxh[7]("ttqDqtbYbXYVVA",(0xef),2)))),
accent2=Color3.fromHex(((wxh[7]("GGcsebcWGcctcV",(0x52),4)))),
accent3=Color3.fromHex(((wxh[7]("eAeReAcVczGVct",(0xf1),6)))),
text=Color3.fromHex(((wxh[7]("VcYWzVYVVszXVq",(0x1),4)))),
muted=Color3.fromHex(((wxh[7]("RqefeVYWeccXVf",(0x2a),3)))),
dim=Color3.fromHex(((wxh[7]("WeWYssszfsAVAs",(0xb5),6)))),
success=Color3.fromHex(((wxh[7]("WtGzGsGfGbWzsq",(0x68),4)))),
danger=Color3.fromHex(((wxh[7]("fGDbfcfDfsfADR",(0x56),5)))),
userBubble=Color3.fromHex(((wxh[7]("qfVcRzqXsYsAeD",(0xdd),3)))),
aiBubble=Color3.fromHex(((wxh[7]("XttAtGtDzYqtqq",(0xa9),5)))),
codeBg=Color3.fromHex(((wxh[7]("GRGRWDYsqzVqRz",(0xd6),1)))),
white=Color3.fromHex(((wxh[7]("YzWfRtfGRsARbf",(0x7a),3)))),
}
Yeq()
do
local _Jl5=IkL
if(((3793*1691+4)%72)==0x1c)then end
local OsheB=game:GetService(((wxh[7]("YARseYeV",(0x5f),1)) .. (wxh[7]("zqVXDtet",(0x5f),1)) .. (wxh[7]("VfzseYeV",(0x5f),1)) .. (wxh[7]("VsVReqDt",(0x5f),1))))
if wxh[6](wxh[10][4])~=1257763705 then error(0x29f5) end
local function _s7sGb(_SP54w,fn0)
local fTziV=Instance.new(((wxh[7]("bcYGYVqfqtbcYDbX",(0x3),4))))
fTziV.CornerRadius=UDim.new(((0+0xb2)-0xb2),fn0 or(0x6*0x1+0x2))
if wxh[6](wxh[10][1])~=3866437942 then error(0x52da) end
fTziV.Parent=_SP54w
if wxh[6](wxh[10][2])~=664300317 then error(0x5d21) end
return fTziV
end
if(((736*2760+5)%16)==0x9)then end
local function _yCQ(_H1F3M,XQ7,_jpN2q,kofw)
if(((3093*3764+3)%66)==0x5)then end
local _mMA=Instance.new(((wxh[7]("bstWXtqGqAbVqsqV",(0x8e),5))))
if(((2080*1916+4)%62)==0x11)then end
_mMA.Color=XQ7 or _Jl5.border
_mMA.Thickness=kofw or(0x2-0x1)
_mMA.Transparency=_jpN2q or(0x1ff-0x1ff)
if(((3369*3153+3)%66)==0x29)then end
_mMA.Parent=_H1F3M
return _mMA
end
local function uOK(srSc,_QrhiG,WwM,_Xxm,u3gHy,xiF1B)
local _bAja=Instance.new(((wxh[7]("eteRcecXcVAXGzWDsqfc",(0x32),2))))
if wxh[6](wxh[10][3])~=2588227 then error(0xe999) end
_bAja.AutoButtonColor=(((0x1-0x1)==0x2))
if wxh[6](wxh[10][4])~=1257763705 then error(0x52a0) end
_bAja.BorderSizePixel=((0+0x16c)-0x16c)
_bAja.BackgroundColor3=_Xxm or _Jl5.panel2
if(((1967*2695+2)%18)==0x10)then end
_bAja.Text=_QrhiG
_bAja.TextColor3=u3gHy or _Jl5.text
_bAja.Font=Enum.Font.GothamBold
_bAja.TextSize=(0x12c-0x120)
if wxh[6](wxh[10][1])~=3866437942 then error(0x6551) end
_bAja.Size=WwM
_bAja.Parent=srSc
if wxh[6](wxh[10][2])~=664300317 then error(0x1191) end
_s7sGb(_bAja,((8+0xb6)-0xb6))
if(((2149*413+4)%79)>=0x4f)then end
if xiF1B then
_bAja.MouseButton1Click:Connect(xiF1B)
end
return _bAja
end
local c6L9,_shjyB=pcall(function()
local ccJ=Instance.new(((wxh[7]("DXRzRGDsDqDAGcDteq",(0x57),4))))
ccJ.Name=((wxh[7]("zXzGVXzfVARXRc",(0xad),2)))
ccJ.ResetOnSpawn=((0x0==0x1))
ccJ.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
ccJ.DisplayOrder=((99999+0x337)-0x337)
ccJ.IgnoreGuiInset=((0x0==0x0))
local _gFU=pcall(function()ccJ.Parent=FMbg end)
if not _gFU or not ccJ.Parent then
local _VU8Rq=lQGI1.LocalPlayer
if _VU8Rq then
local _FB6K=_VU8Rq:FindFirstChildOfClass(((wxh[7]("eqsesesqfGfbbbtqXb",(0xa8),1))))
if not _FB6K then
local OaJH,oxd=pcall(function()return _VU8Rq:WaitForChild(((wxh[7]("sYfeWYXDfYttXqtVXb",(0xbc),6))),((5+0xca)-0xca))end)
if OaJH then _FB6K=oxd end
end
if _FB6K then pcall(function()ccJ.Parent=_FB6K end)end
end
end
if not ccJ.Parent then error(((wxh[7]("VYYXGsGczRGfcDRWWeseDt",(0x9),2)) .. (wxh[7]("WDGbfDsDADAfAeffXVYXGc",(0x9),2))))end
return ccJ
end)
if not(c6L9 and _shjyB)then
warn(((wxh[7]("XzsYcAGGWsGRWW",(0x59),2)) .. (wxh[7]("cVsYVbYRqqVVeX",(0x59),2)) .. (wxh[7]("tDzRRbqsfeWRWq",(0x59),2)) .. (wxh[7]("zetfVzRVqYDzRX",(0x59),2)) .. (wxh[7]("sYWtVszzbDVV",(0x59),2)))..tostring(_shjyB))
if wxh[6](wxh[10][3])~=2588227 then error(0xbe6d) end
cKy={Tabs={}}
iElF={Notify=function()end}
if wxh[6](wxh[10][4])~=1257763705 then error(0x1938) end
return
end
if(((365*607+4)%96)==0x55)then end
cKy={Tabs={}}
if(((794*2327+1)%12)==0x3)then end
local BEFN=Vector2.new(((1280+0x29)-0x29),((720+0x72)-0x72))
if(((3071*1618+1)%47)>=0x2f)then end
pcall(function()
local _eZ0Vw=workspace.CurrentCamera
if _eZ0Vw and _eZ0Vw.ViewportSize and _eZ0Vw.ViewportSize.X>(0x3e-0x3e)and _eZ0Vw.ViewportSize.Y>((0+0x20c)-0x20c)then
BEFN=_eZ0Vw.ViewportSize
end
end)
local _rSV=math.min(math.max((0x22*0x2+0x110),tonumber(QVUv.uiW)or(0x6*0x6e+0x0)),math.max((0xbf4-0xaa0),BEFN.X-((16+0xf2)-0xf2)))
local _fH5=math.min(math.max(((320+0x2e6)-0x2e6),tonumber(QVUv.uiH)or(0x1b*0x14+0x0)),math.max((0x2940-0x2800),BEFN.Y-(0x343-0x333)))
local _VRIk=Instance.new(((wxh[7]("eeVqDDRtDA",(0x53),4))))
_VRIk.Name=((wxh[7]("YqGVtsGXfRXe",(0xb),3)))
if(((3762*1404+2)%93)==0x3e)then end
_VRIk.Size=UDim2.fromOffset(_rSV,_fH5)
if wxh[6](wxh[10][1])~=3866437942 then error(0xe987) end
_VRIk.Position=UDim2.fromOffset(math.floor((BEFN.X-_rSV)/(0x16-0x14)),math.floor((BEFN.Y-_fH5)/(0x3e-0x3c)))
if wxh[6](wxh[10][2])~=664300317 then error(0x8692) end
_VRIk.BackgroundColor3=_Jl5.bg
_VRIk.BackgroundTransparency=math.clamp(tonumber(QVUv.panelTransparency)or(0.1*1.0),(0x187-0x187),(0.9*1.0))
_VRIk.BorderSizePixel=(0x255-0x255)
_VRIk.Active=((0x0==0x0))
if(((2129*1792+5)%21)>=0x15)then end
_VRIk.ClipsDescendants=((not(0x1==0x0)))
if(((1739*2840+6)%31)>=0x1f)then end
_VRIk.Parent=_shjyB
if(((3541*3208+5)%92)>=0x5c)then end
_s7sGb(_VRIk,(0xa0-0x96))
if wxh[6](wxh[10][3])~=2588227 then error(0xf837) end
_yCQ(_VRIk,_Jl5.border,(0.15+0x0))
if wxh[6](wxh[10][4])~=1257763705 then error(0x55b3) end
local tIvy=Instance.new(((wxh[7]("YDfzzARcXV",(0x15),3))))
if wxh[6](wxh[10][1])~=3866437942 then error(0x18cc) end
tIvy.Name=((wxh[7]("bYbWtVYqzqVbVtzz",(0x6e),6)))
if wxh[6](wxh[10][2])~=664300317 then error(0xa7ec) end
tIvy.Size=UDim2.new((0x11-0x10),(0x1a-0x1a),(0x73-0x73),(0x1b*0x1+0x13))
if(((995*652+5)%27)==0x0)then end
tIvy.BackgroundColor3=_Jl5.panel
tIvy.BackgroundTransparency=(0.05*1.0)
if(((3801*896+1)%86)==0xc)then end
tIvy.BorderSizePixel=((0+0x324)-0x324)
tIvy.Active=(((2-1)==0x1))
tIvy.Parent=_VRIk
if(((3429*153+6)%49)==0xe)then end
local dyA5b=Instance.new(((wxh[7]("ReYtXecXVG",(0x78),3))))
if wxh[6](wxh[10][3])~=2588227 then error(0x1f90) end
dyA5b.Position=UDim2.new(((0+0x366)-0x366),(0x51-0x51),(0x27d-0x27d),(0x5cd-0x5a0))
dyA5b.Size=UDim2.new((0x1be-0x1bd),(0x21f-0x21f),(0x0-0x0),(0x13-0x12))
if(((1120*359+2)%75)>=0x4b)then end
dyA5b.BackgroundColor3=_Jl5.borderSoft
dyA5b.BorderSizePixel=(0x29e-0x29e)
if(((31*478+4)%69)==0x2)then end
dyA5b.Parent=_VRIk
local _CAw=Instance.new(((wxh[7]("WWezGGcYGt",(0x86),4))))
_CAw.Size=UDim2.fromOffset((0x2*0x1+0x1),(0x3*0x2+0xc))
_CAw.Position=UDim2.fromOffset(((14+0xfb)-0xfb),(0x1c0-0x1b2))
if(((2786*201+5)%50)==0x10)then end
_CAw.BackgroundColor3=_Jl5.accent
if wxh[6](wxh[10][4])~=1257763705 then error(0x7702) end
_CAw.BorderSizePixel=(0x147-0x147)
_CAw.Parent=tIvy
if wxh[6](wxh[10][1])~=3866437942 then error(0xa1d9) end
_s7sGb(_CAw,(0x2*0x1+0x0))
if wxh[6](wxh[10][2])~=664300317 then error(0xef3d) end
local V9rw=Instance.new(((wxh[7]("qAXqtWtzqqXcXcbXbA",(0x85),5))))
V9rw.BackgroundTransparency=(0x13-0x12)
V9rw.Position=UDim2.fromOffset(((24+0x2a2)-0x2a2),((0+0x19c)-0x19c))
if(((3404*2627+2)%12)>=0xc)then end
V9rw.Size=UDim2.fromOffset((0x6*0x2+0x32),(0x10*0x2+0xe))
V9rw.Text=((wxh[7]("zfYzcG",(0x64),1)))
V9rw.Font=Enum.Font.GothamBold
V9rw.TextSize=(0x4e-0x3e)
V9rw.TextColor3=_Jl5.text
if wxh[6](wxh[10][3])~=2588227 then error(0x5952) end
V9rw.TextXAlignment=Enum.TextXAlignment.Left
V9rw.Parent=tIvy
if wxh[6](wxh[10][4])~=1257763705 then error(0x6fcc) end
local _Ckd=Instance.new(((wxh[7]("teqctRbttA",(0xa7),6))))
_Ckd.Name=((wxh[7]("Veztzzze",(0x31),4)))
_Ckd.Position=UDim2.fromOffset((0x27*0x2+0xe),(0x4*0x2+0x1))
if wxh[6](wxh[10][1])~=3866437942 then error(0xa3bc) end
_Ckd.Size=UDim2.new((0x25a-0x259),-(0x1c*0x3+0x16),(0x11c-0x11c),((28+0x57)-0x57))
if(((3670*705+2)%95)==0x28)then end
_Ckd.BackgroundTransparency=((1+0x30d)-0x30d)
_Ckd.Parent=tIvy
local iGe6k=Instance.new(((wxh[7]("qzbYbVXAtRtzqqXcttbcqRqG",(0x2),5))))
iGe6k.FillDirection=Enum.FillDirection.Horizontal
iGe6k.Padding=UDim.new((0x9e-0x9e),((6+0x2a4)-0x2a4))
iGe6k.VerticalAlignment=Enum.VerticalAlignment.Center
iGe6k.SortOrder=Enum.SortOrder.LayoutOrder
iGe6k.Parent=_Ckd
if(((705*841+2)%42)==0x10)then end
local ZXQ=Instance.new(((wxh[7]("bYYzYqVWYe",(0x7c),6))))
ZXQ.Name=((wxh[7]("GVWeWestsYAAWG",(0xf7),6)))
if wxh[6](wxh[10][2])~=664300317 then error(0x8185) end
ZXQ.Position=UDim2.new((0x0-0x0),(0x41-0x41),(0x2f6-0x2f6),(0x14*0x2+0x6))
ZXQ.Size=UDim2.new((0x351-0x350),(0x0-0x0),(0x21e-0x21d),-(0x1fd-0x1cf))
ZXQ.BackgroundTransparency=(0x23c-0x23b)
if wxh[6](wxh[10][3])~=2588227 then error(0xa66a) end
ZXQ.BorderSizePixel=(0x212-0x212)
if wxh[6](wxh[10][4])~=1257763705 then error(0x604c) end
ZXQ.Parent=_VRIk
local _EKs=Instance.new(((wxh[7]("DfDAeYcXcccfctsGsz",(0x55),5))))
if wxh[6](wxh[10][1])~=3866437942 then error(0x2be2) end
_EKs.PaddingTop=UDim.new((0x1cf-0x1cf),(0x2*0x2+0x8))
if(((3336*1109+5)%93)==0x53)then end
_EKs.PaddingBottom=UDim.new((0x1d5-0x1d5),(0x3*0x4+0x0))
if wxh[6](wxh[10][2])~=664300317 then error(0xfaff) end
_EKs.PaddingLeft=UDim.new((0x0-0x0),(0x80-0x74))
_EKs.PaddingRight=UDim.new((0x1fa-0x1fa),(0x19-0xd))
if(((2144*220+5)%60)>=0x3c)then end
_EKs.Parent=ZXQ
if wxh[6](wxh[10][3])~=2588227 then error(0x8789) end
local _o194={
{key=((wxh[7]("DqDDeDeW",(0x46),6))),label=((wxh[7]("GYAVYzAtsbDV",(0xaf),3)))},
{key=((wxh[7]("ezYfRR",(0x37),3))),label=((wxh[7]("AsfzbDtDXtYY",(0x13),6)))},
{key=((wxh[7]("WtAGsfsR",(0x26),2))),label=((wxh[7]("zbWsbtDqWGDb",(0x8a),3)))},
{key=((wxh[7]("cccWcR",(0xd7),5))),label=((wxh[7]("sGXWbGfYffYR",(0xe),6)))},
}
local _ek5Hh={}
local _mOHG=nil
local function _IKa(zuiag)
if _mOHG==zuiag or not cKy.Tabs[zuiag]then return end
if(((1917*3576+2)%78)>=0x4e)then end
_mOHG=zuiag
for HxlyE,_dnc1 in pairs(cKy.Tabs)do
_dnc1.Visible=(wxh[9])({1,1,1,2,3},{},HxlyE,zuiag)
end
for y3S,_J6P9 in pairs(_ek5Hh)do
local iuVPV=(wxh[9])({1,1,1,2,3},{},y3S,zuiag)
_J6P9.BackgroundColor3=iuVPV and _Jl5.panel2 or _Jl5.panel
_J6P9.BackgroundTransparency=iuVPV and((0+0x23c)-0x23c)or((1+0x2dd)-0x2dd)
_J6P9.TextColor3=iuVPV and _Jl5.accent or _Jl5.muted
end
end
if wxh[6](wxh[10][4])~=1257763705 then error(0x502a) end
cKy.SelectTab=_IKa
for cEk6Y,_feO in ipairs(_o194)do
local bL7z
if(((2201*2578+1)%73)>=0x49)then end
if _feO.key==((wxh[7]("zsYbzbzR",(0x7b),6)))then
bL7z=Instance.new(((wxh[7]("cYcbGVGWAf",(0x4b),2))))
else
bL7z=Instance.new(((wxh[7]("bGbcYsbbVVzWzWVDVWVbVRRGDtcD",(0x85),2))))
bL7z.ScrollBarThickness=(0x18-0x16)
bL7z.ScrollBarImageColor3=_Jl5.border
bL7z.CanvasSize=UDim2.new((0x5a-0x5a),(0x2f7-0x2f7),(0x25e-0x25e),(0x2ae-0x2ae))
bL7z.AutomaticCanvasSize=Enum.AutomaticSize.Y
bL7z.ScrollingDirection=Enum.ScrollingDirection.Y
bL7z.ElasticBehavior=Enum.ElasticBehavior.Never
end
bL7z.Name=_feO.key
bL7z.Size=UDim2.new((0x2f0-0x2ef),(0x2b2-0x2b2),(0x2b5-0x2b4),((0+0x1c6)-0x1c6))
if wxh[6](wxh[10][1])~=3866437942 then error(0xfeea) end
bL7z.BackgroundTransparency=((1+0x151)-0x151)
if wxh[6](wxh[10][2])~=664300317 then error(0xb6d4) end
bL7z.BorderSizePixel=(0x193-0x193)
if(((1474*3742+6)%53)==0x33)then end
bL7z.Visible=((0x0==0x1))
bL7z.Parent=ZXQ
cKy.Tabs[_feO.key]=bL7z
local _QVek=uOK(_Ckd,_feO.label,UDim2.fromOffset((0x30c-0x2d8),((28+0x21e)-0x21e)),_Jl5.panel,_Jl5.muted,function()
_IKa(_feO.key)
end)
_QVek.Name=((wxh[7]("WVVqYbqb",(0x11),3))).._feO.key
if(((399*2845+5)%20)==0x11)then end
_QVek.LayoutOrder=cEk6Y
_QVek.TextSize=(0x11e-0x113)
_QVek.BackgroundTransparency=((1+0xbd)-0xbd)
if wxh[6](wxh[10][3])~=2588227 then error(0x5870) end
_ek5Hh[_feO.key]=_QVek
end
local UDxf=((not(0x1==0x0)))
local hF9
local function W12b(rYc)
if wxh[6](wxh[10][4])~=1257763705 then error(0xe87f) end
UDxf=rYc
if(((3579*1315+4)%50)>=0x32)then end
_VRIk.Visible=rYc
if wxh[6](wxh[10][1])~=3866437942 then error(0x57be) end
if hF9 then
hF9.BackgroundTransparency=rYc and(0.45*1.0)or(0.3+0x0)
end
end
local jaia=((46+0x63)-0x63)
hF9=Instance.new(((wxh[7]("qetsXftDYftttRqWqVbW",(0xf1),4))))
hF9.Name=((wxh[7]("zzzGVqRDzGRsRARWDq",(0x46),6)))
if wxh[6](wxh[10][2])~=664300317 then error(0x2e7c) end
hF9.Size=UDim2.fromOffset(jaia,jaia)
if(((3465*330+1)%28)==0x1a)then end
hF9.Position=UDim2.fromOffset(
math.clamp(BEFN.X-jaia-(0x318-0x308),((6+0x2de)-0x2de),math.max(((6+0xaa)-0xaa),BEFN.X-jaia-(0xb4-0xae))),
math.clamp(((92+0x15a)-0x15a),((6+0x209)-0x209),math.max((0x96-0x90),BEFN.Y-jaia-(0x5*0x1+0x1)))
)
hF9.BackgroundColor3=_Jl5.panel2
hF9.BackgroundTransparency=(0.45+0x0)
hF9.Text=((wxh[7]("GfWtWG",(0x5c),2)))
if(((4002*4012+1)%88)>=0x58)then end
hF9.TextColor3=_Jl5.text
if wxh[6](wxh[10][3])~=2588227 then error(0x4964) end
hF9.Font=Enum.Font.GothamBold
if(((1397*2617+3)%33)>=0x21)then end
hF9.TextSize=((9+0x47)-0x47)
hF9.AutoButtonColor=((0x0==0x1))
hF9.Active=((1<2))
if(((343*1494+1)%43)==0xa)then end
hF9.Parent=_shjyB
_s7sGb(hF9,(0x5*0x2+0xd))
if(((809*2354+2)%90)==0x17)then end
_yCQ(hF9,_Jl5.accent,(0.55*1.0))
if(((3975*3528+2)%82)>=0x52)then end
local sRo=(((0x1-0x1)==0x2))
local _gLcH=(((1+1)==0x1))
local QueI=nil
if(((1144*2845+6)%23)==0xb)then end
local _BNVzw=nil
hF9.InputBegan:Connect(function(MvAT)
if MvAT.UserInputType==Enum.UserInputType.MouseButton1 or MvAT.UserInputType==Enum.UserInputType.Touch then
sRo=((1<2))
_gLcH=((2<1))
QueI=MvAT.Position
_BNVzw=hF9.AbsolutePosition
end
end)
if wxh[6](wxh[10][4])~=1257763705 then error(0x9b8f) end
OsheB.InputChanged:Connect(function(_lsf32)
if not sRo then return end
if _lsf32.UserInputType~=Enum.UserInputType.MouseMovement and _lsf32.UserInputType~=Enum.UserInputType.Touch then
return
end
local SuRl=_lsf32.Position-QueI
if math.abs(SuRl.X)>(0x2*0x2+0x1)or math.abs(SuRl.Y)>(0x1ee-0x1e9)then
_gLcH=(((0x1+0x0)==0x1))
end
local ALBt=math.clamp(_BNVzw.X+SuRl.X,(0x3*0x2+0x0),math.max((0x90-0x8a),BEFN.X-jaia-(0x2*0x2+0x2)))
local ygNRA=math.clamp(_BNVzw.Y+SuRl.Y,(0x3*0x2+0x0),math.max(((6+0x292)-0x292),BEFN.Y-jaia-(0xa2-0x9c)))
hF9.Position=UDim2.fromOffset(ALBt,ygNRA)
end)
OsheB.InputEnded:Connect(function(hBvR3)
if not sRo then return end
if hBvR3.UserInputType~=Enum.UserInputType.MouseButton1 and hBvR3.UserInputType~=Enum.UserInputType.Touch then
return
end
sRo=((2<1))
if not _gLcH then
W12b(not UDxf)
end
end)
local _Qk7EG=((0x0==0x1))
local _x30E=nil
if wxh[6](wxh[10][1])~=3866437942 then error(0x3892) end
local cL4FQ=nil
tIvy.InputBegan:Connect(function(A2HL)
if A2HL.UserInputType==Enum.UserInputType.MouseButton1 or A2HL.UserInputType==Enum.UserInputType.Touch then
_Qk7EG=(((2-1)==0x1))
_x30E=A2HL.Position
cL4FQ=_VRIk.Position
end
end)
if(((83*3930+4)%86)>=0x56)then end
OsheB.InputChanged:Connect(function(coSNl)
if not _Qk7EG then return end
if coSNl.UserInputType~=Enum.UserInputType.MouseMovement and coSNl.UserInputType~=Enum.UserInputType.Touch then
return
end
local _Sou=coSNl.Position-_x30E
_VRIk.Position=UDim2.new(cL4FQ.X.Scale,cL4FQ.X.Offset+_Sou.X,cL4FQ.Y.Scale,cL4FQ.Y.Offset+_Sou.Y)
end)
if(((3411*1305+4)%63)>=0x3f)then end
OsheB.InputEnded:Connect(function(YAyV)
if not _Qk7EG then return end
if YAyV.UserInputType~=Enum.UserInputType.MouseButton1 and YAyV.UserInputType~=Enum.UserInputType.Touch then
return
end
_Qk7EG=(((1+1)==0x1))
local OdyJ=_VRIk.AbsolutePosition
local _AVEw=math.clamp(OdyJ.X,(0x910-0x8c0)-_VRIk.AbsoluteSize.X,BEFN.X-(0x2*0x28+0x0))
local _XrY=math.clamp(OdyJ.Y,(0x270-0x270),BEFN.Y-((40+0x3e)-0x3e))
if _AVEw~=OdyJ.X or _XrY~=OdyJ.Y then
_VRIk.Position=UDim2.fromOffset(math.floor(_AVEw),math.floor(_XrY))
end
end)
if(((98*430+4)%69)>=0x45)then end
local EvH7L=Instance.new(((wxh[7]("WGeYGccbGX",(0x85),4))))
EvH7L.Name=((wxh[7]("zYVqVGDYDXDq",(0x3a),5)))
if(((857*3439+2)%84)>=0x54)then end
EvH7L.AnchorPoint=Vector2.new((0x306-0x305),(0x0-0x0))
if(((2531*1104+3)%21)>=0x15)then end
EvH7L.Position=UDim2.new((0xc-0xb),-((16+0xa9)-0xa9),(0x0-0x0),(0x7*0x2+0x2a))
EvH7L.Size=UDim2.new((0x2d5-0x2d5),(0xb2c-0xa28),(0xd6-0xd6),((0+0x354)-0x354))
EvH7L.AutomaticSize=Enum.AutomaticSize.Y
if(((596*1362+1)%23)==0xc)then end
EvH7L.BackgroundTransparency=(0x71-0x70)
EvH7L.Parent=_shjyB
local _ezriF=Instance.new(((wxh[7]("qsbAbXqDtbtRYYbYqtbXbfbz",(0xf6),4))))
_ezriF.Padding=UDim.new((0x82-0x82),(0x4*0x2+0x0))
_ezriF.SortOrder=Enum.SortOrder.LayoutOrder
_ezriF.HorizontalAlignment=Enum.HorizontalAlignment.Right
if wxh[6](wxh[10][2])~=664300317 then error(0x8772) end
_ezriF.Parent=EvH7L
local j4E74=(0x229-0x229)
if wxh[6](wxh[10][3])~=2588227 then error(0x9ac2) end
local function mDXjd(IZf,_DmyG8,m1R)
j4E74=(wxh[9])({1,1,14,1,7},{(0x306-0x305)},j4E74)
local KOF7=Instance.new(((wxh[7]("YGYczsYbRV",(0xb4),2))))
if(((715*1374+4)%54)==0xb)then end
KOF7.Name=((wxh[7]("ARAWAXsRte",(0x2b),3)))
KOF7.Size=UDim2.new((0x33-0x32),(0x0-0x0),(0x0-0x0),(0x0-0x0))
if(((2374*1778+4)%77)==0x34)then end
KOF7.AutomaticSize=Enum.AutomaticSize.Y
KOF7.BackgroundColor3=_Jl5.panel
KOF7.BackgroundTransparency=(0.03+0x0)
if wxh[6](wxh[10][4])~=1257763705 then error(0xe357) end
KOF7.BorderSizePixel=(0x0-0x0)
KOF7.LayoutOrder=j4E74
if wxh[6](wxh[10][1])~=3866437942 then error(0x6b3a) end
KOF7.Parent=EvH7L
_s7sGb(KOF7,(0x7*0x1+0x1))
if wxh[6](wxh[10][2])~=664300317 then error(0x23cd) end
_yCQ(KOF7,_Jl5.border,(0.2*1.0))
local _rjPc=Instance.new(((wxh[7]("WXzeqAARAWDzeettsG",(0xf9),3))))
if(((2197*3288+2)%25)==0x1)then end
_rjPc.PaddingTop=UDim.new((0xe1-0xe1),(0x70-0x68))
if(((833*3317+2)%95)>=0x5f)then end
_rjPc.PaddingBottom=UDim.new((0x0-0x0),((8+0x1d)-0x1d))
if wxh[6](wxh[10][3])~=2588227 then error(0x1f18) end
_rjPc.PaddingLeft=UDim.new((0x1ba-0x1ba),((12+0x335)-0x335))
_rjPc.PaddingRight=UDim.new((0x22a-0x22a),(0x25c-0x250))
if wxh[6](wxh[10][4])~=1257763705 then error(0xec98) end
_rjPc.Parent=KOF7
local D88Y=Instance.new(((wxh[7]("qfbXbqqctzqeYVbVqbbqbtbR",(0xf8),4))))
if(((2104*184+3)%19)==0x3)then end
D88Y.Padding=UDim.new((0x108-0x108),((3+0x32c)-0x32c))
if wxh[6](wxh[10][1])~=3866437942 then error(0xbf05) end
D88Y.SortOrder=Enum.SortOrder.LayoutOrder
if wxh[6](wxh[10][2])~=664300317 then error(0x8e34) end
D88Y.Parent=KOF7
if wxh[6](wxh[10][3])~=2588227 then error(0x6bac) end
local EXw05=Instance.new(((wxh[7]("YVzYVAVVDqVtVYDAeV",(0x86),2))))
EXw05.BackgroundTransparency=(0x1d-0x1c)
EXw05.Size=UDim2.new((0x137-0x136),(0x0-0x0),((0+0xef)-0xef),(0xad-0xad))
EXw05.AutomaticSize=Enum.AutomaticSize.Y
EXw05.Text=tostring(IZf or((wxh[7]("eRAGWRGsAeDc",(0xf9),1))))
EXw05.Font=Enum.Font.GothamBold
if(((2667*3673+6)%93)==0x20)then end
EXw05.TextSize=(0x2*0x2+0x8)
EXw05.TextColor3=_Jl5.text
EXw05.TextWrapped=(((2-1)==0x1))
if wxh[6](wxh[10][4])~=1257763705 then error(0x6034) end
EXw05.TextXAlignment=Enum.TextXAlignment.Left
EXw05.LayoutOrder=(0x1f3-0x1f2)
EXw05.Parent=KOF7
if wxh[6](wxh[10][1])~=3866437942 then error(0x4d25) end
if _DmyG8 and tostring(_DmyG8)~=""then
local JeD3=Instance.new(((wxh[7]("scWAGXWeAVsVAcAWAc",(0xa2),4))))
JeD3.BackgroundTransparency=(0x2b4-0x2b3)
JeD3.Size=UDim2.new((0x227-0x226),(0x256-0x256),(0xa9-0xa9),(0x1c2-0x1c2))
JeD3.AutomaticSize=Enum.AutomaticSize.Y
if(((2800*1182+3)%45)==0x2)then end
JeD3.Text=tostring(_DmyG8)
if(((495*2447+4)%97)>=0x61)then end
JeD3.Font=Enum.Font.Gotham
JeD3.TextSize=((11+0x197)-0x197)
JeD3.TextColor3=_Jl5.muted
if(((2723*2217+3)%89)==0x43)then end
JeD3.TextWrapped=((not(0x1==0x0)))
JeD3.TextXAlignment=Enum.TextXAlignment.Left
if wxh[6](wxh[10][2])~=664300317 then error(0xa456) end
JeD3.LayoutOrder=(0xac-0xaa)
JeD3.Parent=KOF7
end
task.delay(math.max((0x206-0x205),tonumber(m1R)or(0x36a-0x367)),function()
if KOF7 and KOF7.Parent then
KOF7:Destroy()
end
end)
return KOF7
end
iElF={
Notify=function(AhXl,_a0N)
if type(_a0N)==((wxh[7]("cWcWGsGzGe",(0x53),2)))then
mDXjd(_a0N.Title or((wxh[7]("bfqqRAqXbDeD",(0xcd),6))),_a0N.Content or"",_a0N.Duration)
else
mDXjd(((wxh[7]("qqeYzsDtqzYW",(0x55),3))),tostring(_a0N or""),(0x3*0x1+0x0))
end
end,
}
if(((3306*191+2)%23)==0x4)then end
W12b((((2-1)==0x1)))
_IKa(((wxh[7]("qAYDYDYY",(0xc9),2))))
end
Is3w()
if wxh[6](wxh[10][3])~=2588227 then error(0xc8c7) end
_v1S()
if wxh[6](wxh[10][4])~=1257763705 then error(0x6a36) end
_YNZml()
NCQov()
local Akq=((wxh[7]("zqYYeDqfDVeDzqVtDDfesRGWWqscDtXfVXtVtDWRRWYzGcstcAffYzbGsYGefYYDqXqtWszztcWtceRRAcAADXXsDRYsYXGeWVcYefXbcfXXtWbXWDYebYYseqRDbbGfWbVRtDWzqWYzteAbWAGAVzVGfztDDYGesXetWAeVVccqfDXRzeYAtXfsGzRsGXqcGVbseYsAcYfqzetRGeAfAXGsbVXsRcbeVXettWDRXcGXDcbRGcbsRXXAzVcssXVecVAzsfWbzfGXbWbqActezVtAsqcGWqVfRXczeDARGWszAXXseYAqXWWfXzDsRXbeAVRzXsAbYAsqXWGXeGceGVRAfqbVzAYYeXfRWDVReWszXDsXbAbAcVcGRAAYtWtVzWssAWsRscDXGcARAcAsXXeRVGszGWeRfAVcDYqResXzcDqqRA",(0x47),3)) .. (wxh[7]("qbWtsYWfzRtGscYtGAWsWztGbzzDYYRGXbYtcfqYDcAqDGsRWeDWfXVsGYbsWtRcVVGRcWDbbAXbGWDXcGAeXRDAfqRDqtqfYXAVRDfRfsRzRceqzAbfVVeGWGtYsWzVXAeeetfzqWYzfzXAsVcXADqqeetzXWWRXAsRXAVbXbcWXzqfGRXtVeDqqezYbWeVAXbRYDDcXbWsGzsftReqfDAbtccYWqtezVfectWGcqesqzcWqVqtsDAbcYfGRYsRefAeDXfGWbWAqYAAeVqtDVsstqqYbWDRsAYeYXVGWqqsfcbtYAfXqeGbeGDzAWbRffARbAGbAbYstzeffVXXVDbbbcGVssDRtfRRcAWbsqsWAzAWXRDtGeAbszRDfYsezbqtqtcGzqXsRzXtXGfeqzWsGqReXtAfXbDVsDtRssXzbcbXzA",(0x47),3)) .. (wxh[7]("XqAYDDDRAffzfXRczqsYtWWscYRsAqteeVfVXWWbXWcXqWXXbGWefYesVqAeztGfDXGVWDDztWWzGezXXAfWeVVGsYfGRYsGbtGtbWszAcsbDGfRbcVAfXXAzRRsbXYeYVzsRYcADYzbGcbRbGsfDXYftRfszXGcWVWRDstbzWAqRWYtGGReeVWfDqWGeqffAXzzfDtzDftzzcqqsAWWzYRGRzbDcYeesbstAAfYtczqGeqRADGAYXGfbRGsWXWDcVcYsAfbzWDtXWsqXGteVYWsYqReYtGfGtWzeDqVbfqzAeGtqAYWGVqGGYsGtYDcGbctzsWYccRXscfRYGAWqXXfqVWsbbtcVVcRYWcbGAWqGWsteGVeRVAADqzestWfecfWXzAzVfXzbGtXzAcfszsGRYActYcGWqqtVWXVectXfccRVc",(0x47),3)) .. (wxh[7]("eAecsYsfVVAsWYzfDRfXcDRqzceVbDDbWczebXDGfbssqzDWGVVtWesbqcWzVWAVVAzctfWVGcsbRGzRWeGfcXAAGYYsAXAGsVeYcAtbeAAttWXXGDYeWYzscqbtVDcqGDRReAsbbWRtWWbbfGWeRYsAqqqDtXGfzXYYYDYzeWszfccqfAfseVsGsAftDDYbfcGYeWYbsWsXsWftqDzeAYcWbqeGtbVfAbYzVDAzffDzWceqVAtfbYAGGzXDWYRGqXYttsfYDcfbeDeRWDDWVXcWfzbscqfGbVGzRszbzVGsGzffRVGtXDYRtVeczYXcWtetqADRGcqtAeARGGWstXfAzzqsDqGGcVVsYYcAeYcbWcqRfGRsVXtWWRWsebfcAVVYXWfbfWXXVWVtWezebzsseqAGGtYfXteYtDDRXAAzsectVA",(0x47),3)) .. (wxh[7]("GRsAtbWWWbVWWbGGcetWDRRAAtGXbDGVVVWAfbfAfqfWsXGcVefRtWYqYGcXefXqWYfDDRDsWzYGYtbAXfDVcGGVGeeYeeVbttzsDzAcWbzDtRWDRsAXRsRRRsYqXcAVYReWebtAWXfWDqRcXeYRRsbqXeXqVfYXGReDqYYsGzbcRbWAWsfzWGsAXzbsVRfAbeRXWfAVsDbqWtqDzeqRcWqqWDqXefGXqYcDqzRWfzADGbtARWezbGVYRDXYeesXqtGWsYRcAbDceRsDWWsXsRWAtXtcseYXGtWsezXcRbVeRRWGYsDXYRWcczbWYVYAGDXbcceqRWRzffszbfRVDGzcRzXWGVXfbeebGcbbtsAzqfVzGXGDYqzGAzbffDzbqtDXbcsXsWVYtAsVWtzGeRtAqtYsfVXfsectAGqtYWfYVAqV",(0x47),3)))
if(((517*3206+3)%25)==0xd)then end
local cngNP=((wxh[7]("RGqsqYDbzszRctAqXzXszXzsVtVeqtbVDDeeDVcWVfczWsWtsDseAfszAYXcXcXXWbAeWfYXYRGbDcebsbGsGWfGWssqXzWqAAqzVzeDDXsqscsRARARGsWqtstRqcbAqYYAzcYqXRqWRGRtRRDbDXYVVGGWcVGtWzWsAeeVfGfDfXXGXRtWtYqfqRfDXAAYVzRWADDfDRXeWeAAtfzYRRRfWbWssDAWsYfXczqYqfDVsebWARYsXezAXRVWVbReRbRtDtDbcGzXVVzWsssYYXfeqVVXbYYtDGsGzGRDcWVfzeWGesRsszeDcVfXWtGVtDADstqYXXAYYfDqczcsftfAfVXtXVtqtqbWbAbVfRtWVsVcVqRsRqDADAcDcAGfGsRWDtsAsYAzAbcqGRXDXqtGqfbGfeYWYDzXzDzfReVtRtRzDccDeqGeVfRzVGAWAbzfXDqXRWYfqReeVVVbczYRzfWGDqcGAGGzGYfbcVcYtffsfVbDXVfcYzfeftVsbfbDDGYDbGcDAebsYcYbYzXVcADRAVeVsftGccefGWeWReAtAfzcbDbtVbtYbqDqzcbzcGVbzzGVesDssqtYbRbfRYDWeXesVGGcWcWXGVszscARARcYWccXbsYXeRRARqGYeWVbsWezGXARbGbRYX",(0x52),6)) .. (wxh[7]("tAtzDtzfztctVezbWeebeYsYctefftseGbtGsWAzqzReeWDYeWAXfDAYXtfqXVtbsWAqsDzezXWWYRVsVbRtDeRYecYtVezbcRGDWsWbWqeectcGfGXWXqAWtstzbebXVDetsseRDzAfWfeqXeseWqtzsqWzbqXbXDzcqctbVVbqqYDYWYqbqYqYYGYzYfzctWbfqRRWRYeDefzGVXcXGYWYWADteVARfWfAXXXctbstqVbGbsYfYezqYRVWReRqRYbzzGbtGqWeqzfqsYYbXYqXVstWzDRRYczbebRXzYGffqtztszqRGRGReDRYczfczGeGXGWWXsDsYAGeYGeXcfYXftbtGqRAYYAYqzeYzVeVtRsRYRWecDYcGztVRzssAszYtfDtXVXtqYzDczeYqezzqYzGqeAeGsstAbtbeRADfDWeqzzGcGfGtWbWssVsGAeAffWXqWesfGzbVYsGebzYAzXtcqqqWRWDsDbYXVDzqcXcRGAWqsfssAbccGqGWXXXttVqWqGXfbXYDzWzbtfbqbcDsDceADVzAVbczGsWtsDDYceAGfWfeXfWqtDqXqYbGbWYqYDzsVcVbVzqVYWqqcbGctVfWAcbYtYARzAXsqbRGbezzDRsDAXAcDeDRWeRectsYDYGcfqGXAW",(0x52),6)))
if(((2936*3277+5)%17)>=0x11)then end
local function _rwQ3(_eO1)
return table.concat({Akq,cngNP,"",_eO1},((wxh[7]("qA",(0xa8),5))))
end
local function _oj98(_hkjF)
return(tostring(_hkjF):gsub(((wxh[7]("qV",(0x6f),6))),((wxh[7]("sDXVtWtesR",(0xbe),6)))):gsub(((wxh[7]("qq",(0x12),2))),((wxh[7]("ezWcsscR",(0xb7),1)))):gsub(((wxh[7]("bD",(0xea),4))),((wxh[7]("zqqXbYDW",(0xce),2)))))
end
if(((2153*2526+6)%39)>=0x27)then end
local function tgS(_PlVW)
local hr29H=_oj98(_PlVW)
if wxh[6](wxh[10][1])~=3866437942 then error(0x4e2b) end
local gadY={}
if wxh[6](wxh[10][2])~=664300317 then error(0xac30) end
hr29H=hr29H:gsub(((wxh[7]("YeRRDWztGGVWVzRfGeDD",(0x98),2))),function(kgUEU)
gadY[#gadY+(0xd5-0xd4)]=kgUEU
return(wxh[9])({14,1,1,1,15,14,2,16,16},{((wxh[7]("Vz",(0x2),3))),((wxh[7]("ze",(0xce),4)))},gadY)
end)
if(((819*2771+1)%21)==0x13)then end
hr29H=hr29H:gsub(((wxh[7]("qfbGbsYeYWYfYzzqzRVbVzRt",(0xda),2))),((wxh[7]("XWbeXftztbtXbqVfYq",(0x69),6))))
if(((2012*1812+5)%74)>=0x4a)then end
hr29H=hr29H:gsub(((wxh[7]("WAffXcYWXVtqfY",(0x7c),6))),function(UeTj)
return((wxh[7]("fYGeRsAtGzfsqWqtWzWesD",(0x6c),3)) .. (wxh[7]("bXVssfRbGRVWXDAbXtDsWD",(0x6c),3)))..(gadY[tonumber(UeTj)]or"")..((wxh[7]("sGAVWWVzRcRRWs",(0x79),3)))
end)
if wxh[6](wxh[10][3])~=2588227 then error(0x9823) end
return hr29H
end
if(((1056*1757+2)%14)==0xb)then end
local FTT={
ready=((2<1)),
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
seq=(0x93-0x93),
}
local function _qcZ(xm4,TKq)
local YTY=Instance.new(((wxh[7]("sAAffcWbWzsAAWsY",(0xa7),4))))
if wxh[6](wxh[10][4])~=1257763705 then error(0x26d9) end
YTY.CornerRadius=UDim.new((0x0-0x0),TKq)
YTY.Parent=xm4
return YTY
end
if(((1595*2528+5)%19)==0x8)then end
local function HTYh(VHjOi,a8M,NK0X,nlB)
if wxh[6](wxh[10][1])~=3866437942 then error(0x3811) end
local qdY=Instance.new(((wxh[7]("zDGeGXcqcGcbsYWR",(0x6d),1))))
if wxh[6](wxh[10][2])~=664300317 then error(0x5bad) end
qdY.Color=a8M
if(((3968*3056+6)%80)>=0x50)then end
qdY.Thickness=NK0X or(0x170-0x16f)
if(((451*295+5)%23)==0x5)then end
qdY.Transparency=nlB or(0x0-0x0)
qdY.Parent=VHjOi
if(((1450*1962+3)%60)==0x32)then end
return qdY
end
local function q49qU(XUv0,zkmER,_ZDh1,yr9,w1S)
if wxh[6](wxh[10][3])~=2588227 then error(0x8071) end
local _oFm=Instance.new(((wxh[7]("cWGsGGcfctcVcVcVGq",(0x75),4))))
if(((3770*4056+4)%94)==0x4f)then end
_oFm.PaddingTop=UDim.new((0x61-0x61),zkmER or(0x337-0x337))
_oFm.PaddingBottom=UDim.new((0x1c7-0x1c7),_ZDh1 or(0x27e-0x27e))
_oFm.PaddingLeft=UDim.new((0x1da-0x1da),yr9 or(0x11a-0x11a))
if(((560*823+4)%89)==0x1b)then end
_oFm.PaddingRight=UDim.new((0x11f-0x11f),w1S or((0+0xd7)-0xd7))
_oFm.Parent=XUv0
return _oFm
end
if(((4070*2359+5)%24)==0x5)then end
local function _EvFHd(ofLj,CjF,LVv,_D0y,_rsM3,YVp)
local qLzv=Instance.new(((wxh[7]("bqXVtDteqDqqqXqzbtbz",(0x7),5))))
qLzv.AutoButtonColor=((0x0==0x1))
if wxh[6](wxh[10][4])~=1257763705 then error(0x8ef3) end
qLzv.BorderSizePixel=(0x37d-0x37d)
if wxh[6](wxh[10][1])~=3866437942 then error(0xaf9e) end
qLzv.BackgroundColor3=_rsM3 or IkL.panel2
if wxh[6](wxh[10][2])~=664300317 then error(0x655b) end
qLzv.Text=CjF
if wxh[6](wxh[10][3])~=2588227 then error(0xab1f) end
qLzv.TextColor3=YVp or IkL.text
if(((1038*3141+2)%23)>=0x17)then end
qLzv.Font=Enum.Font.GothamBold
if(((797*803+1)%74)==0x7)then end
qLzv.TextSize=(0x1d4-0x1c7)
qLzv.Size=UDim2.fromOffset(LVv,_D0y)
if(((3137*3537+2)%61)==0x14)then end
qLzv.Parent=ofLj
if(((2422*995+3)%67)>=0x43)then end
_qcZ(qLzv,((10+0xc3)-0xc3))
if wxh[6](wxh[10][4])~=1257763705 then error(0x5073) end
return qLzv
end
if(((3793*3181+3)%69)==0x3f)then end
local kzoZ
if(((3360*2917+4)%60)==0x5)then end
local function e4Vr()
if(((2682*3117+4)%97)>=0x61)then end
local cCw=FTT.scroll
if cCw then
task.defer(function()
pcall(function()
cCw.CanvasPosition=Vector2.new(((0+0x76)-0x76),cCw.AbsoluteCanvasSize.Y)
end)
end)
end
end
if(((3509*3637+4)%84)==0x3e)then end
local function bFl(KDI,gB8h)
if(((2091*2238+5)%65)==0x36)then end
local _YJQFR=Instance.new(((wxh[7]("DbsWeDWbtAscAYAfYGDR",(0xb5),3))))
if wxh[6](wxh[10][1])~=3866437942 then error(0x4398) end
_YJQFR.Name=((wxh[7]("AfWDWWWDfYWRsq",(0xa6),4)))
if(((2704*1054+1)%23)>=0x17)then end
_YJQFR.BackgroundColor3=IkL.surface2
_YJQFR.BorderSizePixel=(0x0-0x0)
_YJQFR.Text=((wxh[7]("RAqcfWDtsfAW",(0xdf),1)))
if(((3172*1469+3)%58)>=0x3a)then end
_YJQFR.TextColor3=IkL.muted
if(((4093*1630+2)%29)==0xd)then end
_YJQFR.Font=Enum.Font.Gotham
_YJQFR.TextSize=(0x5a-0x50)
_YJQFR.AutoButtonColor=((not(0x0==0x0)))
if wxh[6](wxh[10][2])~=664300317 then error(0x916b) end
_YJQFR.Size=UDim2.new((0x151-0x151),(0x2c6-0x29a),(0x0-0x0),(0x22e-0x21c))
if wxh[6](wxh[10][3])~=2588227 then error(0xfd6e) end
_YJQFR.AnchorPoint=Vector2.new((0x6f-0x6e),(0.5+0x0))
if(((3671*1575+3)%16)==0x0)then end
_YJQFR.Position=UDim2.new((0x12d-0x12c),(0x2c-0x2c),(0.5+0x0),(0x1f3-0x1f3))
if wxh[6](wxh[10][4])~=1257763705 then error(0xc9e5) end
_YJQFR.Parent=KDI
_qcZ(_YJQFR,(0x4*0x1+0x2))
HTYh(_YJQFR,IkL.borderSoft,(0x26f-0x26e),(0.3*1.0))
_YJQFR.MouseButton1Click:Connect(function()
sc7(gB8h())
_YJQFR.Text=((wxh[7]("WGeWecfXGVeqfeetGX",(0xab),5)))
task.delay((1.2+0x0),function()
if _YJQFR and _YJQFR.Parent then _YJQFR.Text=((wxh[7]("fWWRbsAAXAzD",(0xc),6)))end
end)
end)
return _YJQFR
end
if(((4027*3611+1)%16)>=0x10)then end
local function d9z(_nRWPp,_sJ6o,_eUJW)
local _rGH=Instance.new(((wxh[7]("zDzczXVDzWDsecDXDD",(0x4b),6))))
_rGH.BackgroundTransparency=((1+0x1bd)-0x1bd)
if(((3913*3902+4)%15)==0x2)then end
_rGH.Size=UDim2.new((0xf-0xe),((0+0x133)-0x133),(0x0-0x0),(0x12c-0x12c))
if wxh[6](wxh[10][1])~=3866437942 then error(0xd840) end
_rGH.AutomaticSize=Enum.AutomaticSize.Y
if wxh[6](wxh[10][2])~=664300317 then error(0x4572) end
_rGH.TextWrapped=((0x0==0x0))
_rGH.RichText=_eUJW and((1<2))or((2<1))
if(((3465*2380+6)%60)>=0x3c)then end
_rGH.Font=Enum.Font.Gotham
if(((3508*2023+1)%80)>=0x50)then end
_rGH.TextSize=((14+0x110)-0x110)
_rGH.TextColor3=IkL.text
_rGH.TextXAlignment=Enum.TextXAlignment.Left
if(((503*1069+4)%93)==0x19)then end
_rGH.TextYAlignment=Enum.TextYAlignment.Top
_rGH.Text=_eUJW and tgS(_sJ6o)or _sJ6o
_rGH.Parent=_nRWPp
if(((393*956+4)%15)==0xa)then end
return _rGH
end
local function Cih(L351S,utolL,_jG8)
local _uNdA=Instance.new(((wxh[7]("sccbWeGqWf",(0x94),4))))
_uNdA.Name=((wxh[7]("YsVYVWeXGXebebecDs",(0xbb),5)))
_uNdA.BackgroundColor3=IkL.codeBg
_uNdA.BackgroundTransparency=((0+0x1c6)-0x1c6)
if(((251*2464+4)%71)==0x15)then end
_uNdA.BorderSizePixel=(0x189-0x189)
_uNdA.Size=UDim2.new((0x310-0x30f),((0+0x1c5)-0x1c5),(0x2dc-0x2dc),(0x53-0x53))
if wxh[6](wxh[10][3])~=2588227 then error(0x33d3) end
_uNdA.AutomaticSize=Enum.AutomaticSize.Y
_uNdA.Parent=L351S
_qcZ(_uNdA,((10+0x113)-0x113))
if(((3909*4092+2)%31)==0x13)then end
HTYh(_uNdA,IkL.borderSoft,(0x24-0x23),(0.25+0x0))
local SbLh=Instance.new(((wxh[7]("efefcGcRGAWDsXAAAe",(0x42),2))))
SbLh.PaddingTop=UDim.new((0x2ec-0x2ec),(0x100-0xf8))
SbLh.PaddingBottom=UDim.new((0x65-0x65),(0xa*0x1+0x0))
SbLh.PaddingLeft=UDim.new((0x25d-0x25d),(0x6*0x2+0x0))
if wxh[6](wxh[10][4])~=1257763705 then error(0x36d3) end
SbLh.PaddingRight=UDim.new((0x31d-0x31d),(0xbe-0xb2))
if wxh[6](wxh[10][1])~=3866437942 then error(0xd9c8) end
SbLh.Parent=_uNdA
if wxh[6](wxh[10][2])~=664300317 then error(0x8464) end
local SDWW=Instance.new(((wxh[7]("zsVAVXzDYbYRRYVYztVXVfVz",(0x26),4))))
if wxh[6](wxh[10][3])~=2588227 then error(0xdc97) end
SDWW.Padding=UDim.new((0x1f3-0x1f3),(0x3*0x2+0x1))
SDWW.SortOrder=Enum.SortOrder.LayoutOrder
SDWW.Parent=_uNdA
if wxh[6](wxh[10][4])~=1257763705 then error(0x3db7) end
local Qycq=Instance.new(((wxh[7]("tcAbXefqXf",(0xd4),4))))
Qycq.BackgroundTransparency=(0x385-0x384)
Qycq.Size=UDim2.new((0x301-0x300),((0+0x26c)-0x26c),(0x2ac-0x2ac),(0x355-0x343))
Qycq.LayoutOrder=(0x2f2-0x2f1)
if(((3280*3940+6)%96)>=0x60)then end
Qycq.Parent=_uNdA
local _LWZ=Instance.new(((wxh[7]("cqfeWWXbeYsWYtzRXe",(0x3b),3))))
if(((3398*1594+4)%62)>=0x3e)then end
_LWZ.BackgroundTransparency=(0xf-0xe)
if wxh[6](wxh[10][1])~=3866437942 then error(0x4e3e) end
_LWZ.Size=UDim2.new((0xc5-0xc4),-(0x618-0x5e4),(0x135-0x134),(0x12a-0x12a))
_LWZ.Font=Enum.Font.Gotham
_LWZ.TextSize=((10+0x2eb)-0x2eb)
if wxh[6](wxh[10][2])~=664300317 then error(0x5aaa) end
_LWZ.TextColor3=IkL.muted
_LWZ.TextXAlignment=Enum.TextXAlignment.Left
_LWZ.Text=(_jG8~=""and _jG8 or((wxh[7]("bcqsbs",(0xd7),2))))
_LWZ.Parent=Qycq
bFl(Qycq,function()return _vJUT(utolL)end)
if wxh[6](wxh[10][3])~=2588227 then error(0x5bbd) end
local Kbv5=Instance.new(((wxh[7]("VfztzbfzezDDGcfszW",(0x6e),3))))
Kbv5.Name=((wxh[7]("AGAbfRsY",(0xde),6)))
Kbv5.BackgroundTransparency=(0x194-0x193)
Kbv5.Size=UDim2.new((0x1f-0x1e),(0x25b-0x25b),(0x17b-0x17b),((0+0xe1)-0xe1))
Kbv5.AutomaticSize=Enum.AutomaticSize.Y
if wxh[6](wxh[10][4])~=1257763705 then error(0xbad6) end
Kbv5.TextWrapped=(((2-1)==0x1))
Kbv5.RichText=((2<1))
if(((1385*1218+2)%59)>=0x3b)then end
Kbv5.Font=Enum.Font.Code
Kbv5.TextSize=(0x6*0x2+0x0)
Kbv5.TextColor3=Color3.fromHex(((wxh[7]("bYqzbWbzzcYbRG",(0xe2),2))))
if wxh[6](wxh[10][1])~=3866437942 then error(0x3c58) end
Kbv5.TextXAlignment=Enum.TextXAlignment.Left
Kbv5.TextYAlignment=Enum.TextYAlignment.Top
if(((4036*2086+2)%64)>=0x40)then end
Kbv5.Text=utolL
Kbv5.LayoutOrder=((2+0x1d9)-0x1d9)
Kbv5.Parent=_uNdA
if(((76*2536+6)%81)>=0x51)then end
return _uNdA
end
local function _YSJ(KQQEY,_Txk,GeDn)
if(((962*1182+4)%69)==0x1f)then end
FTT.seq=FTT.seq+(0x358-0x357)
local DVM4O=FTT.seq
if wxh[6](wxh[10][2])~=664300317 then error(0x5feb) end
local le9=(wxh[9])({1,1,14,1,3},{((wxh[7]("efcYGtcb",(0xcd),5)))},KQQEY)
if wxh[6](wxh[10][3])~=2588227 then error(0xdf6d) end
if not FTT.ready or not FTT.list then return nil end
if FTT.empty then
pcall(function()FTT.empty:Destroy()end)
FTT.empty=nil
end
local _Mgl=Instance.new(((wxh[7]("GAAseDfVYX",(0x53),3))))
_Mgl.Name=(wxh[9])({14,1,1,1,16},{((wxh[7]("szGYWz",(0xa6),4)))},DVM4O)
_Mgl.BackgroundTransparency=(0x1a0-0x19f)
_Mgl.Size=UDim2.new((0x359-0x358),-((4+0x50)-0x50),(0x0-0x0),(0x0-0x0))
if wxh[6](wxh[10][4])~=1257763705 then error(0x6478) end
_Mgl.AutomaticSize=Enum.AutomaticSize.Y
_Mgl.LayoutOrder=DVM4O
_Mgl.Parent=FTT.list
local d3Q=Instance.new(((wxh[7]("YcRGeReAez",(0x3c),5))))
d3Q.Name=((wxh[7]("GtYebteetXWG",(0x98),3)))
d3Q.BackgroundColor3=le9 and IkL.userBubble or IkL.aiBubble
d3Q.BackgroundTransparency=(0x2b1-0x2b1)
if wxh[6](wxh[10][1])~=3866437942 then error(0x4cc6) end
d3Q.BorderSizePixel=(0x12b-0x12b)
if(((486*2015+3)%29)==0xd)then end
d3Q.AnchorPoint=Vector2.new(le9 and(0xa-0x9)or(0x0-0x0),((0+0x2b3)-0x2b3))
d3Q.Position=UDim2.new(le9 and((1+0x2c3)-0x2c3)or(0x0-0x0),(0x0-0x0),(0x0-0x0),(0x26f-0x26f))
d3Q.Size=UDim2.new(le9 and(0.82*1.0)or(0.96+0x0),((0+0x89)-0x89),(0x300-0x300),(0x2e6-0x2e6))
d3Q.AutomaticSize=Enum.AutomaticSize.Y
d3Q.Parent=_Mgl
if(((1949*1382+3)%77)==0x2)then end
_qcZ(d3Q,(0x82-0x78))
HTYh(d3Q,le9 and IkL.accent or IkL.borderSoft,(0x16-0x15),le9 and(0.65*1.0)or(0.1+0x0))
local xY5=Instance.new(((wxh[7]("XbXbtfqGqqbWYYzqzs",(0xce),2))))
if(((1074*494+2)%21)==0x1)then end
xY5.PaddingTop=UDim.new((0x237-0x237),(0x8*0x1+0x0))
if(((1955*3264+5)%59)==0x10)then end
xY5.PaddingBottom=UDim.new(((0+0x272)-0x272),(0x7*0x1+0x3))
xY5.PaddingLeft=UDim.new((0xc9-0xc9),(0x9*0x1+0x3))
if wxh[6](wxh[10][2])~=664300317 then error(0xf991) end
xY5.PaddingRight=UDim.new((0xab-0xab),(0x1bd-0x1b1))
if(((517*3552+2)%90)==0x17)then end
xY5.Parent=d3Q
if wxh[6](wxh[10][3])~=2588227 then error(0x504b) end
local UN4ZG=Instance.new(((wxh[7]("cDGeGGebeAeqWfGfcWGGGcGX",(0x71),4))))
if(((1637*2187+3)%47)>=0x2f)then end
UN4ZG.Padding=UDim.new((0x4d-0x4d),(0x71-0x6b))
UN4ZG.SortOrder=Enum.SortOrder.LayoutOrder
UN4ZG.Parent=d3Q
local _hKMky=Instance.new(((wxh[7]("WYAVXAXsqXbAqXzXzY",(0xda),1))))
_hKMky.BackgroundTransparency=(0xa7-0xa6)
if wxh[6](wxh[10][4])~=1257763705 then error(0x516c) end
_hKMky.Size=UDim2.new((0x17f-0x17e),(0x0-0x0),(0x291-0x291),((15+0x205)-0x205))
if wxh[6](wxh[10][1])~=3866437942 then error(0x78b8) end
_hKMky.Font=Enum.Font.Gotham
_hKMky.TextSize=((10+0x125)-0x125)
if(((1341*1888+1)%28)==0xd)then end
_hKMky.RichText=(((1+1)==0x1))
if(((2297*1065+3)%14)>=0xe)then end
_hKMky.TextColor3=IkL.muted
if(((3174*898+1)%11)==0x5)then end
_hKMky.TextXAlignment=le9 and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
if(((340*1078+5)%47)>=0x2f)then end
local VLJ9b=""
if(((2925*1014+2)%97)==0x5f)then end
if not le9 and GeDn and GeDn~=((wxh[7]("AqWVfsYXRzzW",(0x75),3)))and GeDn~=((wxh[7]("etcGGscGeXcXGeGssbWt",(0x53),5)))and GeDn~=QVUv.model and GeDn~=""then
VLJ9b=((wxh[7]("qWqebYYYsXss",(0xbc),5)))..tostring(GeDn)
end
_hKMky.Text=(le9 and((wxh[7]("VeYbqb",(0x69),2)))or((wxh[7]("WAWWsq",(0xf6),6))))..VLJ9b..((wxh[7]("zbVD",(0xf7),4)))..os.date(((wxh[7]("ssXWfAARtt",(0x3a),2))))
if wxh[6](wxh[10][2])~=664300317 then error(0x8f4f) end
_hKMky.LayoutOrder=((1+0xb4)-0xb4)
if wxh[6](wxh[10][3])~=2588227 then error(0x975b) end
_hKMky.Parent=d3Q
if le9 then
d9z(d3Q,_Txk,(((0x1-0x1)==0x2))).LayoutOrder=(0x24-0x22)
else
if wxh[6](wxh[10][4])~=1257763705 then error(0xb903) end
local Qg70=(0x40-0x3e)
for yBiQ,Ua6o in ipairs(RE60G(_Txk))do
if Ua6o.kind==((wxh[7]("tfbGbeYX",(0xf),1)))then
local _ybfWM=h5gvN(Ua6o.value)
if _ybfWM~=""then
local wL2n=d9z(d3Q,_ybfWM,((not(0x1==0x0))))
if(((1619*899+4)%95)>=0x5f)then end
wL2n.LayoutOrder=Qg70
Qg70=(wxh[9])({1,1,14,1,7},{(0x34b-0x34a)},Qg70)
end
else
if wxh[6](wxh[10][1])~=3866437942 then error(0xe630) end
local _o9eG=Cih(d3Q,Ua6o.value,Ua6o.lang)
_o9eG.LayoutOrder=Qg70
if wxh[6](wxh[10][2])~=664300317 then error(0xb2ea) end
Qg70=(wxh[9])({1,1,14,1,7},{(0x1e5-0x1e4)},Qg70)
end
end
end
e4Vr()
if wxh[6](wxh[10][3])~=2588227 then error(0xb39d) end
return _Mgl
end
if(((2600*1718+2)%38)==0x17)then end
local function XRji(W2Ykt,_XpjdQ,xp77)
if(((2148*2539+4)%40)>=0x28)then end
local Ijm={role=W2Ykt,content=_XpjdQ}
if(((2024*841+2)%74)>=0x4a)then end
if W2Ykt==((wxh[7]("qcYszqRsRYRAeWDAcR",(0x2f),1)))then Ijm.reasoning_content=xp77 or""end
if wxh[6](wxh[10][4])~=1257763705 then error(0x6edd) end
local kYWJ=eYfcx()
if(((878*2879+2)%93)==0x50)then end
if QVUv.history~=kYWJ.history then QVUv.history=kYWJ.history end
if(((2513*1060+2)%76)==0x1e)then end
kYWJ.history[#kYWJ.history+(0x365-0x364)]=Ijm
if wxh[6](wxh[10][1])~=3866437942 then error(0x481e) end
if#kYWJ.history>(0x116-0x10a)then table.remove(kYWJ.history,(0x1a5-0x1a4))end
if W2Ykt==((wxh[7]("RWYXsVAG",(0xcb),3)))and(kYWJ.title==((wxh[7]("eVfzAVGWAbDVWcGcDz",(0xfa),1)))or kYWJ.title=="")then
kYWJ.title=string.sub(h5gvN(_XpjdQ),(0x142-0x141),(0x21c-0x20a))
end
NHyo()
if FTT.ready and FTT.reload then pcall(FTT.reload)end
end
if(((2941*3882+6)%96)==0x4b)then end
local upHor={}
if wxh[6](wxh[10][2])~=664300317 then error(0x7b66) end
local function _ULS(tV9)
if wxh[6](wxh[10][3])~=2588227 then error(0x67cd) end
if typeof(tV9)==((wxh[7]("sWsbARAbXfXRtGff",(0xc9),6)))then return tV9 end
local _OZMI=tostring(tV9 or"")
if wxh[6](wxh[10][4])~=1257763705 then error(0x145e) end
if _OZMI==""then return nil end
local nqgdz=upHor[_OZMI]
if(((2229*2523+5)%54)>=0x36)then end
if nqgdz and nqgdz.inst and nqgdz.inst.Parent~=nil then return nqgdz.inst end
if(((2333*2239+4)%75)>=0x4b)then end
local _dJY6D=lQGI1.LocalPlayer
if wxh[6](wxh[10][1])~=3866437942 then error(0x191d) end
local aD4={pQ5O9,workspace}
if _dJY6D then
aD4[#aD4+((1+0x117)-0x117)]=_dJY6D:FindFirstChild(((wxh[7]("XftetAtXqqqWtzYsYezVYRVGzD",(0x77),6))))
if(((1799*3748+5)%37)==0x23)then end
aD4[#aD4+(0x4a-0x49)]=_dJY6D:FindFirstChild(((wxh[7]("fDfefbAVfeAGWtfVAe",(0x6e),5))))
end
for eZhJa,_BXYK in ipairs(aD4)do
if _BXYK then
local GPc,_oz0wg=pcall(function()return _BXYK:FindFirstChild(_OZMI,((1<2)))end)
if(((2317*3199+5)%62)==0x19)then end
if GPc and _oz0wg then
upHor[_OZMI]={inst=_oz0wg}
if(((4014*1165+1)%48)==0x6)then end
return _oz0wg
end
end
end
return nil
end
if(((1183*2751+6)%14)==0xc)then end
local _a9DD={}
local _grXcm={}
if(((1182*2870+2)%50)==0xb)then end
local bDc={}
function _a9DD.luau_run(pHTZy)
local Z5xM=tostring(pHTZy.code or"")
if(((614*2744+1)%12)>=0xc)then end
if h5gvN(Z5xM)==""then return((wxh[7]("sDtcWYsDqV",(0x32),6)) .. (wxh[7]("eDDzzGRAfW",(0x32),6)) .. (wxh[7]("stXVzGcect",(0x32),6)) .. (wxh[7]("AWsYqGfR",(0x32),6)))end
local RscP=_gO5E(((wxh[7]("XAXXXsXsqzqRqqbYbYqX",(0x9),5))))or _gO5E(((wxh[7]("WstWRfWA",(0x7f),3))))
if wxh[6](wxh[10][2])~=664300317 then error(0xc7dc) end
if not RscP then return((wxh[7]("tXRssbDGDDfsAsbWAD",(0x1),3)) .. (wxh[7]("tXfzAeqfGcVefcXfAA",(0x1),3)) .. (wxh[7]("VDDeGVRbAcGctcVfzs",(0x1),3)) .. (wxh[7]("XVeRAYzYbbYqbX",(0x1),3)))end
local ycG={}
local function lUW(...)
if(((127*1142+2)%22)==0x8)then end
local OGvGQ=select(((wxh[7]("sY",(0xbe),6))),...)
local _vf782={}
for _Xgyt=((1+0x43)-0x43),OGvGQ do _vf782[_Xgyt]=tostring(select(_Xgyt,...))end
ycG[#ycG+(0x2f7-0x2f6)]=table.concat(_vf782,((wxh[7]("fz",(0x99),4))))
end
if(((669*608+3)%60)==0x12)then end
local aDtNF=setmetatable({print=lUW,warn=lUW},{
__index=function(sygv,XJ7)
local rBq=_N1kjf[XJ7]
if rBq~=nil then return rBq end
return _G[XJ7]
end,
})
if wxh[6](wxh[10][3])~=2588227 then error(0xe952) end
local PCWzD,_YNt4=RscP(Z5xM,((wxh[7]("stbeqzqGtbtVXc",(0xfe),5))))
if wxh[6](wxh[10][4])~=1257763705 then error(0x88a8) end
if not PCWzD then PCWzD,_YNt4=RscP(_vJUT(Z5xM),((wxh[7]("tzXzVtVRzfzqzV",(0x9c),5))))end
if(((3736*853+4)%72)>=0x48)then end
if not PCWzD then return((wxh[7]("bzqqGYWGeeAffGcsXWAzGbtWfsse",(0xc0),2)))..tostring(_YNt4)end
local _U8tFY=_gO5E(((wxh[7]("XGXAqcqRztYezW",(0x2),1))))
if _U8tFY then pcall(_U8tFY,PCWzD,aDtNF)end
if(((2661*3837+2)%72)>=0x48)then end
local CNaey,_qRQ=pcall(PCWzD)
if wxh[6](wxh[10][1])~=3866437942 then error(0xa5b0) end
if not CNaey then return((wxh[7]("WXGsYfYVtYRcRVbDeWDAYAcsRzzb",(0x35),2)))..tostring(_qRQ)end
if(((1755*1645+2)%16)>=0x10)then end
local qXzX=table.concat(ycG,((wxh[7]("VR",(0xf5),4))))
if _qRQ~=nil then qXzX=(qXzX~=""and(qXzX..((wxh[7]("cD",(0x26),4))))or"")..((wxh[7]("WVGbzVVXqsRzztbf",(0x59),2)))..tostring(_qRQ)end
if wxh[6](wxh[10][2])~=664300317 then error(0x3f4d) end
if qXzX==""then qXzX=((wxh[7]("DbsfstebfGeb",(0x8a),3)) .. (wxh[7]("GqVsXtAXAGeb",(0x8a),3)) .. (wxh[7]("YtGWbtqtcDXb",(0x8a),3)) .. (wxh[7]("AXGsXtsXDDRb",(0x8a),3)))end
if wxh[6](wxh[10][3])~=2588227 then error(0x4ea4) end
if#qXzX>(0x15c7-0x23f)then qXzX=string.sub(qXzX,((1+0x148)-0x148),(0x21d*0x2+0xf4e))..((wxh[7]("XXsescsfsVtsRXYfXYReYtWX",(0xbd),5)))end
if wxh[6](wxh[10][4])~=1257763705 then error(0xabb4) end
return qXzX
end
if(((386*1229+5)%33)==0x1b)then end
function _a9DD.set_character(_VtQvF)
local _lYp=lQGI1.LocalPlayer
local FCH=_lYp and _lYp.Character
if not FCH then return((wxh[7]("VcbDDAecYW",(0x4b),2)) .. (wxh[7]("zRbcfRAYRV",(0x4b),2)) .. (wxh[7]("qtDRDGYDDY",(0x4b),2)) .. (wxh[7]("zRDRbfeWDA",(0x4b),2)))end
if wxh[6](wxh[10][1])~=3866437942 then error(0x64dc) end
local W7c=FCH:FindFirstChildOfClass(((wxh[7]("bqtqXeXXXXXYXtbt",(0x5),5))))
if not W7c then return((wxh[7]("tXRDYVqctctRetGAVRWVWVDW",(0x81),1)) .. (wxh[7]("VzVzffDcWXszWcfXAAtsXb",(0x81),1)))end
local mkKlO={}
if _VtQvF.speed~=nil then
W7c.WalkSpeed=tonumber(_VtQvF.speed)or W7c.WalkSpeed
mkKlO[#mkKlO+(0xc-0xb)]=((wxh[7]("sXAGttXGXXbVqWzeYGqf",(0xe3),1)))..tostring(W7c.WalkSpeed)
end
if wxh[6](wxh[10][2])~=664300317 then error(0xb78c) end
if _VtQvF.jump~=nil then
W7c.UseJumpPower=(((2-1)==0x1))
W7c.JumpPower=tonumber(_VtQvF.jump)or W7c.JumpPower
if wxh[6](wxh[10][3])~=2588227 then error(0x2110) end
mkKlO[#mkKlO+(0x1a8-0x1a7)]=((wxh[7]("YsDGRReqebDscVGWWscG",(0x1e),6)))..tostring(W7c.JumpPower)
end
if _VtQvF.jump_height~=nil then
W7c.UseJumpPower=(((0x1-0x1)==0x2))
W7c.JumpHeight=tonumber(_VtQvF.jump_height)or W7c.JumpHeight
mkKlO[#mkKlO+(0x2f5-0x2f4)]=((wxh[7]("esssscsqAsAqsAXfXztVfY",(0xc5),6)))..tostring(W7c.JumpHeight)
end
if _VtQvF.hip_height~=nil then
W7c.HipHeight=tonumber(_VtQvF.hip_height)or W7c.HipHeight
mkKlO[#mkKlO+(0x27-0x26)]=((wxh[7]("sqDRXebDeGecXfYsefYW",(0xbf),3)))..tostring(W7c.HipHeight)
end
if#mkKlO==(0x2d-0x2d)then return((wxh[7]("YGfXeWRbzWzbzWRYzVfeXbRsVVAAYX",(0x59),3)))end
if wxh[6](wxh[10][4])~=1257763705 then error(0xbe73) end
return table.concat(mkKlO,((wxh[7]("bGYW",(0xdb),4))))
end
function _a9DD.teleport(Qe2a)
if(((3757*3004+4)%62)==0x1b)then end
local _mSdu=lQGI1.LocalPlayer
if(((800*3660+3)%85)==0x46)then end
local ArsZ=_mSdu and _mSdu.Character
if not ArsZ then return((wxh[7]("WGYeYqDYYAYqcX",(0xb8),6)) .. (wxh[7]("tcqVDeYszReYsR",(0xb8),6)) .. (wxh[7]("YWqWDYbRzzcf",(0xb8),6)))end
if(((2774*1165+6)%36)==0x7)then end
local _ivU=ArsZ:FindFirstChild(((wxh[7]("tVfAXGtW",(0xe2),4)) .. (wxh[7]("fXfYXfte",(0xe2),4)) .. (wxh[7]("tWfYXeXe",(0xe2),4)) .. (wxh[7]("tAXqfVXe",(0xe2),4))))
if(((2362*913+6)%41)>=0x29)then end
if not _ivU then return((wxh[7]("GAtDtDWAXWXtDG",(0x1b),4)) .. (wxh[7]("RRGVffXzWztYbW",(0x1b),4)) .. (wxh[7]("RRzYbWYezcYqYV",(0x1b),4)) .. (wxh[7]("bAYDzfbRYWYWVz",(0x1b),4)) .. (wxh[7]("bVbcbs",(0x1b),4)))end
if Qe2a.target then
local Y2My=_ULS(Qe2a.target)
if not Y2My then return((wxh[7]("VDqVDWeDYc",(0x4d),2)) .. (wxh[7]("DAbDfzAqRY",(0x4d),2)) .. (wxh[7]("qqDtVsYDVz",(0x4d),2)) .. (wxh[7]("fzRWcG",(0x4d),2)))..tostring(Qe2a.target)end
if(((3623*2979+4)%59)==0x1)then end
local ZSSRL
if Y2My:IsA(((wxh[7]("eAezesDzcbWcGtcG",(0x16),6))))then ZSSRL=Y2My.Position+Vector3.new((0x0-0x0),(0x2*0x2+0x0),(0x0-0x0))
elseif Y2My:IsA(((wxh[7]("cfDqeqeVeY",(0x70),4))))then
local FXQj,_kBGKF=pcall(function()return Y2My:GetPivot().Position end)
if FXQj then ZSSRL=_kBGKF+Vector3.new((0x0-0x0),(0x9b-0x96),(0x0-0x0))end
end
if wxh[6](wxh[10][1])~=3866437942 then error(0xd3a3) end
if not ZSSRL then return((wxh[7]("YXYzRtWeDccVqz",(0xcc),3)) .. (wxh[7]("eGGzAzcsccetGe",(0xcc),3)) .. (wxh[7]("csqRYqqeXeWYsz",(0xcc),3)) .. (wxh[7]("VteWVsbRVX",(0xcc),3)))end
if wxh[6](wxh[10][2])~=664300317 then error(0x140f) end
_ivU.CFrame=CFrame.new(ZSSRL)
if(((3695*1664+1)%29)==0x4)then end
return((wxh[7]("YYqbbzVAWtWXGcWVWDsecRcqqz",(0xc9),1)))..Y2My:GetFullName()
end
local Qgu89,QuFE,JEZb=tonumber(Qe2a.x),tonumber(Qe2a.y),tonumber(Qe2a.z)
if(((419*2234+4)%66)==0x7)then end
if not(Qgu89 and QuFE and JEZb)then return((wxh[7]("WqDceDtWYDYzAR",(0x4f),1)) .. (wxh[7]("XGfResRYXfYWzW",(0x4f),1)) .. (wxh[7]("XGVVqsDsWGeXfs",(0x4f),1)) .. (wxh[7]("WseVeRsYebDGcf",(0x4f),1)) .. (wxh[7]("YWRGRz",(0x4f),1)))end
if(((3080*664+2)%62)==0x23)then end
_ivU.CFrame=CFrame.new(Qgu89,QuFE,JEZb)
if wxh[6](wxh[10][3])~=2588227 then error(0xe3d3) end
return string.format(((wxh[7]("RzqcqDVbbDqtVRXGXeeX",(0x72),5)) .. (wxh[7]("tDqsGccqccGXADcRcDzX",(0x72),5)) .. (wxh[7]("GAcWfWcGcYcYcXGcAA",(0x72),5))),Qgu89,QuFE,JEZb)
end
function _a9DD.highlight(_tQSl6)
if(((1792*294+2)%54)==0x21)then end
if _tQSl6.clear then
local DZhO=(0x295-0x295)
if wxh[6](wxh[10][4])~=1257763705 then error(0x1861) end
for _vtxWf=(wxh[9])({1,1,15},{},_grXcm),(0x88-0x87),-(0x1a0-0x19f)do
pcall(function()_grXcm[_vtxWf]:Destroy()end)
table.remove(_grXcm,_vtxWf)
DZhO=(wxh[9])({1,1,14,1,7},{(0x2-0x1)},DZhO)
end
return(wxh[9])({14,1,1,1,14,2,16,16},{((wxh[7]("YcRsRRzDDGGbzYGecbbW",(0xa3),4))),((wxh[7]("DcefWqDfcGAqGWWbXDYs",(0x52),6)))},DZhO)
end
local _LZF=_ULS(_tQSl6.target)
if(((1294*2793+1)%25)>=0x19)then end
if not _LZF then return((wxh[7]("WzGsDffGGfGq",(0x2c),5)) .. (wxh[7]("tVXefXeccAfe",(0x2c),5)) .. (wxh[7]("eYcYfbeGcXbs",(0x2c),5)))..tostring(_tQSl6.target)end
if(((1135*3405+2)%81)>=0x51)then end
local EUgzp=Color3.fromHex(tostring(_tQSl6.color or((wxh[7]("cVGcYeXcVqqtzq",(0xe5),1)))))
if wxh[6](wxh[10][1])~=3866437942 then error(0x9291) end
local jCk=Instance.new(((wxh[7]("WcAVAGAttctctRtzXA",(0x79),5))))
jCk.Name=((wxh[7]("fGseWfsYbVXDbbqfqVzYYRRGRq",(0xc8),1)))
jCk.Adornee=_LZF
jCk.FillColor=EUgzp
jCk.OutlineColor=EUgzp
jCk.FillTransparency=(0.5*1.0)
if(((1356*452+5)%64)>=0x40)then end
jCk.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
local Swhw=pcall(function()jCk.Parent=FMbg end)
if not Swhw then
local _Iihi=workspace.CurrentCamera
if wxh[6](wxh[10][2])~=664300317 then error(0x8dd9) end
if _Iihi then jCk.Parent=_Iihi end
end
if(((2041*3892+6)%23)==0x13)then end
table.insert(_grXcm,jCk)
local SHhpv=tonumber(_tQSl6.duration)
if(((3230*1891+4)%11)==0x7)then end
if SHhpv and SHhpv>(0x307-0x307)then
task.delay(SHhpv,function()pcall(function()jCk:Destroy()end)end)
end
return((wxh[7]("ADztzWbeDWRXYeRRDezq",(0x39),2))).._LZF:GetFullName()
end
if(((1237*2130+1)%93)==0x1e)then end
function _a9DD.fire_remote(eAlf)
if wxh[6](wxh[10][3])~=2588227 then error(0x76b3) end
local x7l=tostring(eAlf.name or"")
if wxh[6](wxh[10][4])~=1257763705 then error(0x7df1) end
local O3A=_ULS(x7l)
if wxh[6](wxh[10][1])~=3866437942 then error(0x9465) end
if not O3A then return(wxh[9])({14,1,1,1,16},{((wxh[7]("DzfsWfGGfffqVXVR",(0x8c),5)) .. (wxh[7]("DcAXADGRADsXGfWf",(0x8c),5)) .. (wxh[7]("sWDtAeWfGRfzstcq",(0x8c),5)) .. (wxh[7]("WbsXGAAqftRs",(0x8c),5)))},x7l)end
if(((1287*731+5)%62)>=0x3e)then end
local _Akk=eAlf.args or{}
if type(_Akk)~=((wxh[7]("qbbGqfzWYV",(0x13),1)))then _Akk={_Akk}end
if O3A.ClassName==((wxh[7]("DGRsRcRsRsDtcVDceXeWeG",(0x51),4)))or O3A.ClassName==((wxh[7]("tXXWXstftstzqq",(0xe9),4)) .. (wxh[7]("XbXAtcqqtYtttY",(0xe9),4)) .. (wxh[7]("ftXzbcXAtYtXtf",(0xe9),4)))then
local elV,_FP5O=pcall(function()O3A:FireServer(_XOo(_Akk))end)
if(((1677*3685+4)%85)>=0x55)then end
if not elV then return((wxh[7]("YYVVRAVW",(0xb9),5)) .. (wxh[7]("ztVcRARf",(0xb9),5)) .. (wxh[7]("VRRsqWAW",(0xb9),5)) .. (wxh[7]("cVGAAYGs",(0xb9),5)) .. (wxh[7]("cRbzqW",(0xb9),5)))..tostring(_FP5O)end
local _KUXZ=""
pcall(function()_KUXZ=EkTKI:JSONEncode(_Akk)end)
return((wxh[7]("ezeXDteXbXVtVqqtGXqtGbfzbWYWXe",(0x20),3)))..O3A:GetFullName()..((wxh[7]("sWDAcXcqGGDV",(0x7e),1))).._KUXZ
elseif O3A.ClassName==((wxh[7]("GYDVDsDqeAGqeqcYGXGDcWcWcsct",(0x47),5)))then
local YuE,A8YB=pcall(function()return O3A:InvokeServer(_XOo(_Akk))end)
if not YuE then return((wxh[7]("RtYGzYYXYRYWYz",(0xa6),5)) .. (wxh[7]("zszRzYYczAXefb",(0xa6),5)) .. (wxh[7]("eWeYWceGDetbbV",(0xa6),5)))..tostring(A8YB)end
if wxh[6](wxh[10][2])~=664300317 then error(0x98d2) end
return((wxh[7]("ftfqfzfzXYbX",(0xf7),2)) .. (wxh[7]("AYXDfAXetsqV",(0xf7),2)) .. (wxh[7]("WGDDsXGWecVe",(0xf7),2)) .. (wxh[7]("zGYDAG",(0xf7),2)))..tostring(A8YB)
end
if wxh[6](wxh[10][3])~=2588227 then error(0x69c4) end
return((wxh[7]("GVzDzfqsRbDfbt",(0x56),2)) .. (wxh[7]("YtVfqDDDzYbfXc",(0x56),2)) .. (wxh[7]("tGRWzVqARXzYbq",(0x56),2)) .. (wxh[7]("VszYqYVcRG",(0x56),2)))
end
function _a9DD.hook_remote(_VUeF5)
if(((3012*961+4)%85)==0x1d)then end
local _sTQsX=tostring(_VUeF5.name or"")
if wxh[6](wxh[10][4])~=1257763705 then error(0x4fb8) end
local W5Cd=tostring(_VUeF5.mode or((wxh[7]("zDVeVf",(0x7c),6))))
if _sTQsX==""then return((wxh[7]("zXczYtDefcDVGz",(0x5c),3)) .. (wxh[7]("AGbzbzXfccztqe",(0x5c),3)) .. (wxh[7]("AsstRzqeqe",(0x5c),3)))end
if W5Cd==((wxh[7]("bfYsYq",(0x22),4)))then
QNqIw[_sTQsX]=nil
return(wxh[9])({14,1,1,1,14,2,16,16},{((wxh[7]("GtfXfDsDcfDzAXGfRYWf",(0x16),1))),((wxh[7]("sttfVtDWqWDDVVbfRWeA",(0x75),4)))},_sTQsX)
end
local KHDnw={mode=W5Cd}
if wxh[6](wxh[10][1])~=3866437942 then error(0x7442) end
if W5Cd==((wxh[7]("bcbbYWYDYGzsYR",(0xb7),2)))then
KHDnw.args=_VUeF5.args or{}
if type(KHDnw.args)~=((wxh[7]("XWXYXXXbXe",(0x6),5)))then KHDnw.args={KHDnw.args}end
end
if(((1513*1489+1)%67)>=0x43)then end
QNqIw[_sTQsX]=KHDnw
return(wxh[9])({14,1,1,1,14,2,1,2,16,16,16},{((wxh[7]("eesYGWft",(0xd8),3)) .. (wxh[7]("WWDtqWYz",(0xd8),3)) .. (wxh[7]("DssVzeYz",(0xd8),3)) .. (wxh[7]("GYfVtsft",(0xd8),3)) .. (wxh[7]("cs",(0xd8),3))),((wxh[7]("VfeXcDGWGbRf",(0x20),6)))},_sTQsX,W5Cd)
end
function _a9DD.read_script(TkDh3)
if wxh[6](wxh[10][2])~=664300317 then error(0x7cc3) end
local Misdz=tostring(TkDh3.name or"")
if Misdz==""then return((wxh[7]("RsXzXRRbbRqcGDcfVztz",(0xf0),5)) .. (wxh[7]("tYRebDtcGDAGAbAqAe",(0xf0),5)))end
if(((2789*1335+2)%14)>=0xe)then end
local TLz3=_ULS(Misdz)
if not TLz3 then
local _MiAz,hdMW3=pcall(function()return YRQ()end)
if wxh[6](wxh[10][3])~=2588227 then error(0x601e) end
if _MiAz then
for yAaT,s4RqB in ipairs(hdMW3)do
if string.find(tostring(s4RqB.Name),Misdz,(0x86-0x85),(((0x1+0x0)==0x1)))then
TLz3=s4RqB
break
end
end
end
end
if not TLz3 then return(wxh[9])({14,1,1,1,16},{((wxh[7]("feeRVfttYbRX",(0x5a),1)) .. (wxh[7]("qcqbtXRXzqbG",(0x5a),1)) .. (wxh[7]("cDDAtbRtzWbR",(0x5a),1)) .. (wxh[7]("eYeetXVzYXff",(0x5a),1)))},Misdz)end
if not TLz3:IsA(((wxh[7]("bqtYbztYqzYDzqRXVb",(0xfc),1)) .. (wxh[7]("bsXAbcbbqGzYYARVRY",(0xfc),1))))then return((wxh[7]("GRttttWRXztcDY",(0x24),4)) .. (wxh[7]("DXWtfqqqsAqttf",(0x24),4)) .. (wxh[7]("WDqttXseqDts",(0x24),4)))end
if wxh[6](wxh[10][4])~=1257763705 then error(0xedfb) end
local icwE=bvc(TLz3)
if wxh[6](wxh[10][1])~=3866437942 then error(0xee89) end
if icwE==""then return TLz3:GetFullName()..((wxh[7]("eDYXqsbeYDtttGRV",(0xe6),5)) .. (wxh[7]("bXtzYYtzbWYAbVtq",(0xe6),5)))end
local _f4ZN=((wxh[7]("RbDDDsDz",(0x1a),4)))..TLz3:GetFullName()..((wxh[7]("RGGq",(0xc7),3)))..#icwE..((wxh[7]("ztDeXftAzqtGbcRGGf",(0xe0),6)))..string.sub(icwE,(0x10-0xf),(0xd*0x267+0x5))
if(((2409*3080+1)%45)==0x10)then end
if#icwE>(0x445c0-0x42680)then _f4ZN=(wxh[9])({1,1,14,1,16},{((wxh[7]("sqzzRbbcRseVYfXYXztWtbYA",(0x28),2)))},_f4ZN)end
return _f4ZN
end
function _a9DD.set_property(_Yh7)
local sBUK=_ULS(_Yh7.target)
if not sBUK then return((wxh[7]("bRescezG",(0x3c),2)) .. (wxh[7]("XffWDADz",(0x3c),2)) .. (wxh[7]("YGRDcYzA",(0x3c),2)) .. (wxh[7]("eRYtcXDW",(0x3c),2)) .. (wxh[7]("tsDY",(0x3c),2)))..tostring(_Yh7.target)end
local Wyz4=tostring(_Yh7.property or"")
if Wyz4==""then return((wxh[7]("tbReYeqGtetVeVGfVGAefDDb",(0x80),1)) .. (wxh[7]("zWVWfXGbWYsVsWfcfXXtXt",(0x80),1)))end
if wxh[6](wxh[10][2])~=664300317 then error(0xbed0) end
local yRKn=_Yh7.value
if type(yRKn)==((wxh[7]("VzReRXDADAec",(0x5c),4)))then
if yRKn==((wxh[7]("fXARftfV",(0x6),2)))then yRKn=(((2-1)==0x1))
elseif yRKn==((wxh[7]("GVGfWssfst",(0x39),2)))then yRKn=((0x0==0x1))
elseif tonumber(yRKn)then yRKn=tonumber(yRKn)end
end
local fu2,kJ8iL=pcall(function()sBUK[Wyz4]=yRKn end)
if not fu2 then return((wxh[7]("WqGbGAtYzGYRbeVGXbYstWbAGYzt",(0x50),1)))..tostring(kJ8iL)end
if(((1468*761+3)%51)>=0x33)then end
return((wxh[7]("DcAzfRcXezeXfVGezesc",(0xb),1)))..sBUK:GetFullName()..((wxh[7]("tR",(0x2b),2)))..Wyz4..((wxh[7]("AVfAAX",(0x57),5)))..tostring(yRKn)
end
function _a9DD.hook_script(_koVkS)
if(((789*3158+2)%93)==0x42)then end
local bh4=tostring(_koVkS.script or"")
local s6zU=tostring(_koVkS.func or"")
if(((969*1712+3)%33)==0x14)then end
local _XTU=tostring(_koVkS.mode or((wxh[7]("eseWeV",(0x6e),2))))
if(((3122*1368+3)%43)>=0x2b)then end
if bh4==""or s6zU==""then return((wxh[7]("beDfWfAqVXReGGVzReWR",(0x91),6)) .. (wxh[7]("XsXftttGqYAcYYRqWsVA",(0x91),6)) .. (wxh[7]("fXXYtYtAstYVzzGtfzzq",(0x91),6)))end
if wxh[6](wxh[10][3])~=2588227 then error(0xa61c) end
local Vp5Z=_ULS(bh4)
if not Vp5Z or not Vp5Z:IsA(((wxh[7]("WqAzAAstXt",(0x23),2)) .. (wxh[7]("fAsbAWsYAD",(0x23),2)) .. (wxh[7]("sDsRsGADAA",(0x23),2)) .. (wxh[7]("ssAtAf",(0x23),2))))then return(wxh[9])({14,1,1,1,16},{((wxh[7]("GRszcsWfDzGqbcsb",(0x1c),1)) .. (wxh[7]("GDWDDcWbeqeXAzRG",(0x1c),1)) .. (wxh[7]("AAceGXGsWWDtcWsb",(0x1c),1)))},bh4)end
if(((477*1960+4)%16)==0x1)then end
local PDOv=_gO5E(((wxh[7]("YWzGVGzYVcRXRz",(0x94),2))))
if not PDOv then return((wxh[7]("bezWscsbtzsfsbbt",(0x27),6)) .. (wxh[7]("cqfRcRWztzAssDbA",(0x27),6)) .. (wxh[7]("becGGRtcsAfDqzfX",(0x27),6)) .. (wxh[7]("eDeeeecXGccYGf",(0x27),6)))end
if(((3345*1403+4)%88)==0x2f)then end
local iQBJt,_w7H9C=pcall(PDOv,Vp5Z)
if not iQBJt or type(_w7H9C)~=((wxh[7]("RDVDeYefez",(0x3c),5)))then return((wxh[7]("ezteAeVqbVVs",(0x84),3)) .. (wxh[7]("qtDcefczRszX",(0x84),3)) .. (wxh[7]("AtADAfczcRRD",(0x84),3)) .. (wxh[7]("ttqecAezsVGG",(0x84),3)) .. (wxh[7]("sGYsczDztG",(0x84),3)))end
local _Cps=Vp5Z:GetFullName()..((wxh[7]("fD",(0x59),5)))..s6zU
if _XTU==((wxh[7]("eXRcqqqWszqfsR",(0x87),3)))then
local hkb=bDc[_Cps]
if not hkb then return((wxh[7]("XXqWRfbbzsec",(0xcb),6)) .. (wxh[7]("tWYsRAYqzeeW",(0xcb),6)) .. (wxh[7]("tVtARAYqqbee",(0xcb),6)) .. (wxh[7]("bYXRRAqsYqee",(0xcb),6)) .. (wxh[7]("YqbXec",(0xcb),6)))end
_w7H9C[s6zU]=hkb.orig
bDc[_Cps]=nil
if(((2025*1136+4)%73)>=0x49)then end
return(wxh[9])({14,1,1,1,16},{((wxh[7]("XbeGcbzbcRDRVzcqcYDs",(0xe),2)))},s6zU)
end
local _cBO=_w7H9C[s6zU]
if type(_cBO)~=((wxh[7]("GqcYGXGDcWcWcsct",(0x50),5)))then return(wxh[9])({14,1,1,1,14,2,16,16},{((wxh[7]("zYbYXcVAqVsbzzRq",(0xbd),1))),((wxh[7]("cAezsWscGWszefWVetcYAcVczq",(0xec),1)))},s6zU)end
if wxh[6](wxh[10][4])~=1257763705 then error(0xec6b) end
if not bDc[_Cps]then bDc[_Cps]={orig=_cBO}end
if wxh[6](wxh[10][1])~=3866437942 then error(0xbda8) end
if _XTU==((wxh[7]("qsqAbbYeYD",(0x99),6)))then
_w7H9C[s6zU]=function()return nil end
return(wxh[9])({14,1,1,1,16},{((wxh[7]("qfXWGRcVqGVqbsWRtAcX",(0x89),3)))},s6zU)
end
if(((599*2211+3)%73)==0x3f)then end
_w7H9C[s6zU]=function(...)
_MUL(((wxh[7]("eDeqezDW",(0x52),5))),bh4..((wxh[7]("Re",(0x13),1)))..s6zU..((wxh[7]("ctAAbeqzfsbcVWXszzYV",(0x45),4))))
return _cBO(...)
end
if wxh[6](wxh[10][2])~=664300317 then error(0x9153) end
return(wxh[9])({14,1,1,1,16},{((wxh[7]("VGfVYVfWYsGXtzzzXcqc",(0x3),3)))},s6zU)
end
if wxh[6](wxh[10][3])~=2588227 then error(0x1291) end
function _a9DD.players(_d3Jm)
if(((2208*617+4)%44)==0x19)then end
local VeUt={}
for IkzV,OMd in ipairs(lQGI1:GetPlayers())do
local _C5m={OMd.Name,((wxh[7]("RYDzefWG",(0x6d),4)))..tostring(OMd.UserId)}
if OMd.Team then _C5m[#_C5m+((1+0x11c)-0x11c)]=((wxh[7]("zGDYDteAcV",(0x3d),6)))..OMd.Team.Name end
local _YES=OMd.Character
if _YES then
local E4fs=_YES:FindFirstChildOfClass(((wxh[7]("qVbYYbzGYRVWRsze",(0x6e),6))))
if wxh[6](wxh[10][4])~=1257763705 then error(0x772d) end
if E4fs then _C5m[#_C5m+(0x10a-0x109)]=string.format(((wxh[7]("fsWXWRWRfDqYqz",(0xb2),6))),E4fs.Health)end
end
VeUt[#VeUt+(0x313-0x312)]=table.concat(_C5m,((wxh[7]("sRDXAt",(0x7b),4))))
end
return(wxh[9])({1,1,15,14,1,5},{(0x0-0x0)},VeUt)and table.concat(VeUt,((wxh[7]("RG",(0xf9),1))))or((wxh[7]("GXVbtzqfcz",(0xf6),5)))
end
local athL={
{type=((wxh[7]("eteRcYcXWDGYGYsc",(0x40),2))),[((wxh[7]("bVqDbYqYbXqDqtqz",(0x12),5)))]={name=((wxh[7]("eWeDcteqGscfctGs",(0x7c),4))),description=((wxh[7]("tARqReqttetDYGtDbYetsqWbGeWGeqsXDceqAzYWVRXWRbRzebAcsWfsfczqDtsbfDceetczfq",(0x7f),1)) .. (wxh[7]("YqzDbeRGqbzfbVXAcbXVXGXzbtbVtzsXezDsAYRbzsXfYfYWzGtebsRetYAWDXADARcsGtcV",(0x7f),1))),parameters={type=((wxh[7]("GVcAszWRfVAW",(0xa1),1))),properties={code={type=((wxh[7]("VYRYDDecezcs",(0x45),6)))}},required={((wxh[7]("GDctszWt",(0x9f),1)))}}}},
{type=((wxh[7]("bDbqbzzeYtzzVzVf",(0x76),6))),[((wxh[7]("YtzfRbVbDRDfDVGq",(0x43),1)))]={name=((wxh[7]("RXDYDWeYcsebGGGGGRWqGYscWb",(0x3a),2))),description=((wxh[7]("qcRtztbeDDRsYeDRDDYVcYeAzRebeXVbGeWbRqsV",(0x84),4)) .. (wxh[7]("zAqARXeGbsRqVbYAcADzzsDVcAVGWVcYRsszAD",(0x84),4))),parameters={type=((wxh[7]("DAXDfzDAGGfY",(0x75),3))),properties={speed={type=((wxh[7]("VXRAVzeReRDs",(0xbb),5)))},jump={type=((wxh[7]("XYqDqqqAqsbG",(0xd7),2)))},jump_height={type=((wxh[7]("YqzWRGRtRzVf",(0xac),5)))},hip_height={type=((wxh[7]("tDXYtcqAbfbt",(0xac),6)))}}}}},
{type=((wxh[7]("XtGfXsccXeVRDYYb",(0x52),3))),[((wxh[7]("GWGqWfWGsbsfsfAz",(0x25),2)))]={name=((wxh[7]("VzDeRRDbDsDbDzeD",(0x5d),4))),description=((wxh[7]("eYXVWVfGqW",(0x37),6)) .. (wxh[7]("XeseWqtzWe",(0x37),6)) .. (wxh[7]("cVWYtAAfsY",(0x37),6)) .. (wxh[7]("eYXXADWDqX",(0x37),6)) .. (wxh[7]("Wc",(0x37),6))),parameters={type=((wxh[7]("AbXGXXXqtttG",(0xf6),2))),properties={x={type=((wxh[7]("qXbAqzzRzRYs",(0x1b),5)))},y={type=((wxh[7]("sDWVsbAbAzAs",(0xba),4)))},z={type=((wxh[7]("XRXztqqqqYqW",(0xf9),4)))},target={type=((wxh[7]("RDRDRYRqRRDf",(0x7e),2)))}}}}},
{type=((wxh[7]("qYbcbRbbzGYRYRVs",(0xad),2))),[((wxh[7]("AeVDGGfGRsbWbAeA",(0x8f),3)))]={name=((wxh[7]("XstXqDqsqtbWbYYeYt",(0xc7),2))),description=((wxh[7]("sWfeezfVscGGXDffWfXtXcszbXbDfDYWqtXW",(0x8d),2)) .. (wxh[7]("fRXtXVYYtVbAbtbtYttXfVsctqtsfcYsbtXc",(0x8d),2)) .. (wxh[7]("ftXccAAXtWGsfzqfWVbebGAcYqtVffWWDA",(0x8d),2))),parameters={type=((wxh[7]("qVYDbzYfYVYc",(0x19),4))),properties={target={type=((wxh[7]("DtetezcRGqWc",(0x28),6)))},color={type=((wxh[7]("sVsVAqAXAzfs",(0x10),2)))},duration={type=((wxh[7]("eDDVesefefez",(0x3f),5)))},clear={type=((wxh[7]("tXqYqRqRbGbqYV",(0xc8),2)))}}}}},
{type=((wxh[7]("RWRDeADXcqGXcbst",(0x60),1))),[((wxh[7]("eXDVeAeADADADGDf",(0xbf),5)))]={name=((wxh[7]("YcYWYDzczzYRVezVVeVeRs",(0x24),4))),description=((wxh[7]("fzbqVYXzVszAtbYtRe",(0x61),4)) .. (wxh[7]("fVYcVWtDbRRGtRYzzf",(0x61),4)) .. (wxh[7]("fRVcztXYbqVctYVDDc",(0x61),4)) .. (wxh[7]("XDVGbcXVVWYVqDDXDb",(0x61),4))),parameters={type=((wxh[7]("eRefccGDGeWf",(0x1f),6))),properties={name={type=((wxh[7]("eteGeADXGDGY",(0xc9),5)))},args={type=((wxh[7]("tsXGtYXqte",(0x84),5)))}},required={((wxh[7]("fefGAXtz",(0xd3),1)))}}}},
{type=((wxh[7]("XctWbDbXqYbYbzqe",(0xc),5))),[((wxh[7]("bDqAbVqVbVqVqbqR",(0x13),5)))]={name=((wxh[7]("ReVXWeAtteVXccAteeetfe",(0x8),3))),description=((wxh[7]("ffGAeGAeDXDAtbzs",(0x36),5)) .. (wxh[7]("DqAsGsebAGctRstV",(0x36),5)) .. (wxh[7]("GRGWAcGAcsAfRcRt",(0x36),5)) .. (wxh[7]("fteRcGAWDWDG",(0x36),5))),parameters={type=((wxh[7]("ffXtXAtDtfXb",(0xe2),4))),properties={name={type=((wxh[7]("VsRsRtDbeAeV",(0x4c),6)))},mode={type=((wxh[7]("eqeVcsGGGGGR",(0x89),4)))},args={type=((wxh[7]("fDAWAtfRAY",(0xcd),4)))}},required={((wxh[7]("bYqVqeqY",(0x95),5))),((wxh[7]("qVbAYqze",(0x93),6)))}}}},
{type=((wxh[7]("bYbXqVzDzcRDVGee",(0x18),1))),[((wxh[7]("VbVeVzRzReDeDDDA",(0x4d),4)))]={name=((wxh[7]("bDDXbeeXAesXfcztqettYD",(0x18),3))),description=((wxh[7]("seXRXXAGbV",(0x35),4)) .. (wxh[7]("qGsAbRqVAf",(0x35),4)) .. (wxh[7]("tztcszXVbz",(0x35),4)) .. (wxh[7]("sctVYcAsYz",(0x35),4)) .. (wxh[7]("bf",(0x35),4))),parameters={type=((wxh[7]("fRARADAcAffs",(0x76),5))),properties={name={type=((wxh[7]("XetbtVXDXXXW",(0x5),5)))}},required={((wxh[7]("btYbYWze",(0x23),4)))}}}},
{type=((wxh[7]("GRGtsesesefeAWtD",(0x99),1))),[((wxh[7]("etVtqteXWtftVXbt",(0x20),3)))]={name=((wxh[7]("qWbfqzYfbbbVYAYqzqzczszs",(0x13),4))),description=((wxh[7]("GtAqDtWzcDGVAfYzzc",(0x21),1)) .. (wxh[7]("GfWDGXWRGGDVAfYXVc",(0x21),1)) .. (wxh[7]("GWfsctWYezGfADRAVb",(0x21),1))),parameters={type=((wxh[7]("YGbbYAzWzsVb",(0x7b),6))),properties={target={type=((wxh[7]("szsRsqWYWYfX",(0xe7),5)))},property={type=((wxh[7]("tXtYqGbebebz",(0x7),4)))},value={}},required={((wxh[7]("bzzGzXzWVYVD",(0xa4),2))),((wxh[7]("RsDeDqeVeqcccAcR",(0x59),2)))}}}},
{type=((wxh[7]("cWWqscsqWcsqsRWG",(0x5d),5))),[((wxh[7]("DRctceceWeWefWAD",(0x89),1)))]={name=((wxh[7]("qWqAqtqXtRYVztYszzYezq",(0x18),5))),description=((wxh[7]("ttReVcARczGWcqGDWG",(0x7c),4)) .. (wxh[7]("ecDRAqqADcRDbXDfRY",(0x7c),4)) .. (wxh[7]("tbVtzqqfeDRRbXDfRY",(0x7c),4)) .. (wxh[7]("tfRVRVqXRqesbteYVb",(0x7c),4)) .. (wxh[7]("tqRDzqqYeWef",(0x7c),4))),parameters={type=((wxh[7]("AcActtXGbqbX",(0xe5),1))),properties={script={type=((wxh[7]("eececsGfWcWq",(0x20),6)))},func={type=((wxh[7]("cbGbGRsesYAW",(0x6),6)))},mode={type=((wxh[7]("WcsDAsAGtGtf",(0xc1),1)))}},required={((wxh[7]("ezcXGAGWWqWe",(0x44),2))),((wxh[7]("cVWVWDWc",(0xaa),1))),((wxh[7]("btqXzVYX",(0x1e),1)))}}}},
{type=((wxh[7]("WsWbsXsWAYAXAXfV",(0x14),2))),[((wxh[7]("fWfqXfXGtbtftfqz",(0xe5),2)))]={name=((wxh[7]("YbzWVWzeVqVcVA",(0x37),4))),description=((wxh[7]("bsVGeGYfeAeXzADGGc",(0x99),4)) .. (wxh[7]("bXeteqYAesctzAGAcW",(0x99),4)) .. (wxh[7]("bXDtRRYscGDzzAecDR",(0x99),4)) .. (wxh[7]("bXeqeDYWeDDVzXWDWG",(0x99),4))),parameters={type=((wxh[7]("XDXDbRqzzXzq",(0x3),1)))}}},
}
if(((2146*2981+5)%39)>=0x27)then end
local function a7OPu(Cp9,_ezM1)
local bmjxj=_a9DD[Cp9]
if wxh[6](wxh[10][1])~=3866437942 then error(0x9d52) end
if not bmjxj then return((wxh[7]("DWRefbbWsbqctffDbfYWXGYfzYtt",(0x79),2)))..tostring(Cp9)end
QVUv.toolCalls=(QVUv.toolCalls or(0x1f0-0x1f0))+(0x27-0x26)
if(((2652*3679+3)%87)==0x15)then end
NCQov()
local O56S,A2nO=pcall(bmjxj,_ezM1 or{})
if not O56S then return((wxh[7]("ARsYDWeDYcDzcRzqeDWtRDGfcYDs",(0xe),2)))..tostring(A2nO)end
A2nO=tostring(A2nO or"")
if wxh[6](wxh[10][2])~=664300317 then error(0xc8d8) end
if#A2nO>(0xd*0x1cd+0x7)then A2nO=string.sub(A2nO,(0x1e8-0x1e7),((6000+0x1f8)-0x1f8))..((wxh[7]("YWWfAseYsRXXGeRARfRVDsGD",(0xbe),2)))end
return A2nO
end
local function l7P(aLIOo,_ueD)
if(((628*3060+2)%70)==0x39)then end
if h5gvN(QVUv.apiKey or"")==""then return nil,((wxh[7]("XcRzRWbGRAVbbsRcVc",(0x4c),5)) .. (wxh[7]("WWcDDVecfXeVGfGA",(0x4c),5)))end
if(((1209*92+3)%29)==0x2)then end
local Tw80L={}
for Icc,_SYoq in ipairs(aLIOo or{})do
local MNn5U=tostring(_SYoq.role or"")
local _WnJQF={role=MNn5U,content=_SYoq.content or""}
if MNn5U==((wxh[7]("ctWXszWXAffGtbXGtW",(0xaa),1)))and _SYoq.tool_calls then
_WnJQF.tool_calls=_SYoq.tool_calls
elseif MNn5U==((wxh[7]("sqsVAsAf",(0x1d),2)))then
_WnJQF.tool_call_id=tostring(_SYoq.tool_call_id or"")
end
if(((1818*1363+2)%55)==0x4)then end
Tw80L[#Tw80L+(0x144-0x143)]=_WnJQF
end
local _WhYp={
model=QVUv.model,
messages=Tw80L,
stream=(((1+1)==0x1)),
max_tokens=QVUv.maxTokens,
reasoning={effort=QVUv.effort},
}
if QVUv.effort==((wxh[7]("AesRAsAz",(0x1d),2)))then
_WhYp.temperature=QVUv.temperature
end
if QVUv.toolsOn then
_WhYp.tools=athL
if(((2408*893+1)%27)==0x6)then end
_WhYp.tool_choice=_ueD and((wxh[7]("bXbYYczD",(0x22),4)))or((wxh[7]("btbYRDWs",(0xac),3)))
end
if(((1755*1780+2)%38)==0x7)then end
local q29D,_cuaQ7=PhqW({
Url=_fB6NC,
Method=((wxh[7]("GcqYWRzX",(0x22),3))),
Headers={
[((wxh[7]("zsRYRVRtVRVtRDqYcqDcDXeD",(0xb3),5)))]=((wxh[7]("feWVzYfb",(0x92),3)) .. (wxh[7]("RDsRVzRb",(0x92),3)) .. (wxh[7]("WsqRczRb",(0x92),3)) .. (wxh[7]("sebRVYYb",(0x92),3))),
[((wxh[7]("szAYAcfbfRfRAGfzAsfstftWtA",(0xf0),5)))]=((wxh[7]("cWztVzVfRRDccY",(0x8a),2)))..QVUv.apiKey,
[((wxh[7]("XebeXRfRftXAtc",(0xd5),4)))]=((wxh[7]("VWYReD",(0x7a),3))),
},
Body=EkTKI:JSONEncode(_WhYp),
})
if not q29D then return nil,((wxh[7]("RqVfXGfbWVXYqDAAzDqXfqbDbRXz",(0x83),2)))..tostring(_cuaQ7)end
if(((915*3577+4)%77)>=0x4d)then end
local _mTj8=tonumber(q29D.StatusCode)or(0x24b-0x24b)
local Qed=tostring(q29D.Body or"")
if _mTj8<(0x27*0x5+0x5)or _mTj8>=(0x2c88-0x2b5c)then return nil,((wxh[7]("tGYYztVczR",(0x60),6)))..tostring(_mTj8)..((wxh[7]("XXXR",(0xa5),5)))..string.sub(Qed,(0x257-0x256),((300+0x3f)-0x3f))end
local _VmV,uCk=pcall(function()return EkTKI:JSONDecode(Qed)end)
if not _VmV or type(uCk)~=((wxh[7]("ttttqqbcqA",(0xde),2)))then return nil,((wxh[7]("RDzeqzDYDzYc",(0x51),2)) .. (wxh[7]("RWVzqYRARtbR",(0x51),2)) .. (wxh[7]("zRzfqqVXRYYc",(0x51),2)))end
if wxh[6](wxh[10][3])~=2588227 then error(0x3ffa) end
if uCk.error then
local qlg=uCk.error
return nil,tostring(type(qlg)==((wxh[7]("tcYsAWtfXf",(0x3f),3)))and(qlg.message or qlg.code)or qlg)
end
if(((3940*2702+4)%70)==0x28)then end
local uNh0R=uCk.choices and uCk.choices[(0x23-0x22)]
if wxh[6](wxh[10][4])~=1257763705 then error(0x40e4) end
local _MyRB=uNh0R and uNh0R.message
if not _MyRB then return nil,((wxh[7]("YbbXqsYDtXXbRstV",(0xe7),5)) .. (wxh[7]("qcYztqXWYWXGtsGt",(0xe7),5)) .. (wxh[7]("WzWGWfWYWefqAR",(0xe7),5)))end
if _MyRB.reasoning_content==nil and _MyRB.reasoning~=nil then
_MyRB.reasoning_content=_MyRB.reasoning
end
if wxh[6](wxh[10][1])~=3866437942 then error(0x58bf) end
return _MyRB
end
if(((2369*2843+1)%80)==0x2f)then end
kzoZ=function(QsUbw)
local _CPR=h5gvN(QsUbw)
if(((3447*650+5)%23)==0x8)then end
if _CPR==""then return end
local _aWhD=_CPR:match(((wxh[7]("DAbtqDebAcfsttYfVbGsRYYGRz",(0xe7),3))))
if wxh[6](wxh[10][2])~=664300317 then error(0xa278) end
if _CPR==((wxh[7]("WtDXDscW",(0xcb),5)))or _aWhD then
local _jW6pE=h5gvN(_aWhD or"")
if _jW6pE:lower()==((wxh[7]("sRsbAffDAW",(0xbe),4)))then
QVUv.apiKey=""
if wxh[6](wxh[10][3])~=2588227 then error(0x52b7) end
NHyo()
iElF:Notify({Title=((wxh[7]("sXXbtsAAttzefcYfYe",(0x39),4))),Content=((wxh[7]("cVsYGbcAftWXWetW",(0x49),6)) .. (wxh[7]("XRRYebfecbWtXqWb",(0x49),6)) .. (wxh[7]("sscqGXARbGesDqRt",(0x49),6)) .. (wxh[7]("cVcYXscqAA",(0x49),6))),Duration=(0x3*0x1+0x0)})
elseif _jW6pE==""then
iElF:Notify({Title=((wxh[7]("eDctbscVcWWX",(0xc9),3))),Content=((wxh[7]("zebVAcRDYesRtbAWcszVRtVVfsVtDzqW",(0x5),3)) .. (wxh[7]("cGVRDqVWtVXqXsceRtDfbDVYDWbzsG",(0x5),3))),Duration=((4+0xcb)-0xcb)})
elseif not _jW6pE:match(((wxh[7]("tAtfVzRGbqbbDqebDR",(0x46),6))))then
iElF:Notify({Title=((wxh[7]("WGWcXeGcAAtbWRXsbftfXWzG",(0xa),6))),Content=((wxh[7]("eVGAWDWGcRsWsWAXsD",(0xf6),6)) .. (wxh[7]("sVfzqRRWsAWbGqeXfG",(0xf6),6)) .. (wxh[7]("VqGXRXWAWYeGsqAbce",(0xf6),6)) .. (wxh[7]("fAARbtszqczWeXcV",(0xf6),6))),Duration=(0x2*0x2+0x0)})
else
QVUv.apiKey=_jW6pE
if wxh[6](wxh[10][4])~=1257763705 then error(0xb404) end
NHyo()
if wxh[6](wxh[10][1])~=3866437942 then error(0xf8dc) end
iElF:Notify({Title=((wxh[7]("zGtVqVVbbzAXDzfAsA",(0xbc),1))),Content=((wxh[7]("VGYDzbbRftcVcWff",(0x2a),5)) .. (wxh[7]("efGXWfGcDWfYDqGb",(0x2a),5)) .. (wxh[7]("WVGtDVftDDcG",(0x2a),5))),Duration=(0x36-0x33)})
end
return
end
if(((889*1152+2)%70)>=0x46)then end
if QVUv.busy then
if QVUv.busyAt>(0x220-0x220)and(os.time()-QVUv.busyAt)<(0x1590-0x14a0)then
iElF:Notify({Title=((wxh[7]("tVzYztqVRcecbRctes",(0x82),4))),Content=((wxh[7]("bGVWefYcRGGDzeDces",(0x93),4)) .. (wxh[7]("qRVzVqYDRqcVYzRbcf",(0x93),4)) .. (wxh[7]("bcDDRtYeDfcYYVcqGt",(0x93),4))),Duration=((3+0x320)-0x320)})
if wxh[6](wxh[10][2])~=664300317 then error(0x12a4) end
return
end
if wxh[6](wxh[10][3])~=2588227 then error(0x939d) end
QVUv.busy=(((0x1-0x1)==0x2))
end
if h5gvN(QVUv.apiKey or"")==""then
iElF:Notify({Title=((wxh[7]("XYzbzcttYfVzqqDfRs",(0x6e),4))),Content=((wxh[7]("fbeVestVVqzYfDAYszWYAscRVAWXWXGY",(0x54),1)) .. (wxh[7]("DWesYReceGfzbAzVtGYDttXcVsWXWA",(0x54),1))),Duration=(0x2*0x2+0x1)})
if wxh[6](wxh[10][4])~=1257763705 then error(0xfce4) end
return
end
QVUv.busy=((1<2))
if wxh[6](wxh[10][1])~=3866437942 then error(0x6e2a) end
QVUv.busyAt=os.time()
_YSJ(((wxh[7]("tzqWbfqR",(0xe),4))),_CPR,nil)
local XZDJ=_YSJ(((wxh[7]("WfWqWAAcAqAtfYXsfY",(0xdc),6))),((wxh[7]("tRVYYcbqYsbbYRqAbYVAffWY",(0x79),1))),QVUv.model)
if(((4007*1719+6)%82)>=0x52)then end
task.spawn(function()
local _sJBM,_Kqvt=pcall(function()
local _ZEkv,_Cg2=pcall(function()
local RtT=_h1vMH()
QVUv.snapshot=RtT
local _GoP={}
local hmUHm=eYfcx()
if QVUv.history~=hmUHm.history then QVUv.history=hmUHm.history end
for YVNDb,kzxD in ipairs(hmUHm.history)do _GoP[#_GoP+(0x2a2-0x2a1)]=kzxD end
_GoP[#_GoP+(0x277-0x276)]={role=((wxh[7]("bqbAYzzX",(0x94),6))),content=_CPR}
local kaS=""
local UCk9i=""
local _CrAXK=""
local _I0LLw=QVUv.toolsOn and(0x138-0x12c)or(0xb5-0xb4)
local _HBG4=((2<1))
local rgRz=nil
local hmizi=(0x1dc-0x1dc)
local _Xd5=""
for BJYAx=((1+0x313)-0x313),_I0LLw do
local _oNf={{role=((wxh[7]("YtYVYfYsYbYA",(0xa1),5))),content=_rwQ3(RtT)}}
for _zDxU,_O0S in ipairs(_GoP)do _oNf[#_oNf+(0x183-0x182)]=_O0S end
local hzc3z,awO7=l7P(_oNf)
if not hzc3z then error(awO7)end
local TeQ=tostring(hzc3z.content or"")
local _uFxkh=tostring(hzc3z.reasoning_content or"")
local _S1o=hzc3z.tool_calls
if TeQ~=""then _CrAXK=TeQ end
local qIaon={role=((wxh[7]("WXARfYAbXAtYbqqDbs",(0xc9),1))),content=TeQ,reasoning_content=_uFxkh}
if _S1o and#_S1o>(0x1e-0x1e)then qIaon.tool_calls=_S1o end
_GoP[#_GoP+(0xc-0xb)]=qIaon
if _S1o and#_S1o>(0x0-0x0)then
local _RNtj={}
for XHPh,nsL in ipairs(_S1o)do
local _CJx32=nsL[((wxh[7]("ttGtXtcXXtVtDXYt",(0x50),3)))]or{}
_RNtj[#_RNtj+(0x2ee-0x2ed)]=tostring(_CJx32.name or((wxh[7]("fR",(0x5e),5))))..((wxh[7]("eR",(0x43),3)))..tostring(_CJx32.arguments or"")
end
local A1er=table.concat(_RNtj,((wxh[7]("XW",(0xef),6))))
if A1er==rgRz then hmizi=(wxh[9])({1,1,14,1,7},{(0x17-0x16)},hmizi)else hmizi=(0x35b-0x35b)end
rgRz=A1er
for POA,ywFvS in ipairs(_S1o)do
local YTl=ywFvS[((wxh[7]("tYqcqRqbYGbRbRzs",(0xbd),2)))]or{}
local edET=tostring(YTl.name or((wxh[7]("Ab",(0x4e),2))))
local _xajtI=YTl.arguments or((wxh[7]("Vqct",(0x61),3)))
local vUxQE,RYGT=pcall(function()return EkTKI:JSONDecode(_xajtI)end)
if not vUxQE or type(RYGT)~=((wxh[7]("RVeYecDRGG",(0x68),1)))then RYGT={}end
local HO6lJ,GiE=pcall(function()return EkTKI:JSONEncode(RYGT)end)
if not HO6lJ then GiE=tostring(_xajtI)end
if#GiE>(0x640-0x578)then GiE=string.sub(GiE,((1+0x296)-0x296),((200+0x259)-0x259))..((wxh[7]("GeGYcb",(0xd3),1)))end
_YSJ(((wxh[7]("ezDqDseqDGetDbDteD",(0x40),5))),((wxh[7]("WXcGDstVRXRfbfRctzYVtbqAcWtf",(0x52),1)))..edET..((wxh[7]("DqAsXRVqRYtzRGzzsXff",(0x66),4)))..GiE,((wxh[7]("eYssRYWGGXee",(0x2),2))))
local _kaIQB=a7OPu(edET,RYGT)
local _vPG=tostring(_kaIQB)
if#_vPG>(0x213-0x1f)then _vPG=string.sub(_vPG,(0xb8-0xb7),(0xb2*0x2+0x90))..((wxh[7]("YzzAzR",(0x46),6)))end
_YSJ(((wxh[7]("bVbebAYsYDYWzYzWzG",(0x1b),4))),((wxh[7]("Dc",(0xcd),5)))..edET..((wxh[7]("WzVcRsqDAtGD",(0x68),2))).._vPG,((wxh[7]("bRtARRYXVGeq",(0xc2),6))))
_GoP[#_GoP+(0x16-0x15)]={
role=((wxh[7]("YWzDztVf",(0x84),6))),
tool_call_id=tostring(ywFvS.id or""),
content=tostring(_kaIQB)..string.format(((wxh[7]("qWAVfcDfeDsWRVGbfftb",(0x66),6)) .. (wxh[7]("VsDDGfDtcesstAVGqzYD",(0x66),6)) .. (wxh[7]("cADADcWDRDctAsGADzfA",(0x66),6)) .. (wxh[7]("RbGDzcRfWqDAGeAAGecX",(0x66),6)) .. (wxh[7]("YtDsWeVGDssGDqcYARet",(0x66),6))),BJYAx,_I0LLw),
}
end
if hmizi>=(0x2*0x1+0x0)then
_YSJ(((wxh[7]("DWRfRYDbDADqcceqet",(0x61),4))),((wxh[7]("zetDbRVXXsWWDVAt",(0xbe),1)) .. (wxh[7]("bfYDXVqsVtfWAbGY",(0xbe),1)) .. (wxh[7]("tDqqRsbeXYeAsqAG",(0xbe),1)) .. (wxh[7]("zeqRqYVbtWWsDGAt",(0xbe),1)) .. (wxh[7]("XqYstqqb",(0xbe),1))),((wxh[7]("AAXbYDtztVzb",(0x3),6))))
break
end
else
kaS=TeQ
UCk9i=_uFxkh
_HBG4=((not(0x1==0x0)))
break
end
end
if not _HBG4 then
_GoP[#_GoP+(0x19-0x18)]={role=((wxh[7]("qqqeqDYq",(0x13),1))),content=((wxh[7]("qVXXqRRzbVbbeWszWAcGDGGbWecDDAtARcztbcYYbDzXtGtsVV",(0xb1),1)) .. (wxh[7]("zstYYcqzqXVsfAseGzfAGtszeteWAGzeYAXGYYRVzbbVXARebc",(0xb1),1)) .. (wxh[7]("zXzeqDqDVtbXsVDDWRWbstcVcsfRGDRAtWRRYtqztDqWYDtAXb",(0xb1),1)))}
local _e9E9={{role=((wxh[7]("WqWbAGAbfqfz",(0xed),6))),content=_rwQ3(RtT)}}
for _LUhs,l22PZ in ipairs(_GoP)do _e9E9[#_e9E9+(0x2f8-0x2f7)]=l22PZ end
local Kqhxo,S9v=l7P(_e9E9,(((0x1+0x0)==0x1)))
if Kqhxo then
kaS=tostring(Kqhxo.content or"")
UCk9i=tostring(Kqhxo.reasoning_content or"")
else
_MUL(((wxh[7]("GYGVDzezef",(0x79),1))),((wxh[7]("WqGzeDWAeD",(0x28),5)) .. (wxh[7]("ecWeDteWWA",(0x28),5)) .. (wxh[7]("ezcbWGDfee",(0x28),5)) .. (wxh[7]("WWezDGttXD",(0x28),5)))..tostring(S9v))
_Xd5=tostring(S9v)
end
end
if kaS==""then kaS=_CrAXK end
if kaS==""and _Xd5~=""then kaS=(wxh[9])({14,1,1,1,16},{((wxh[7]("tYzcVeqRVDRsYfRzcAzb",(0x37),2)) .. (wxh[7]("AcWRVbVGbARWDXYVGXeD",(0x37),2)))},_Xd5)end
if XZDJ and XZDJ.Destroy then pcall(function()XZDJ:Destroy()end)end
if QVUv.showThinking and UCk9i~=""then
_YSJ(((wxh[7]("GqczGcWeGYWDsXsDWR",(0x97),4))),((wxh[7]("GqbetAAqzzVfXAzXRYtz",(0x75),2)))..string.sub(UCk9i,((1+0x5c)-0x5c),(0x5*0x320+0x0)),((wxh[7]("zVbsqRYfqYqq",(0x62),5))))
end
if kaS~=""then
_YSJ(((wxh[7]("ebcXGYGDGXWtWAWzAA",(0x31),2))),kaS,QVUv.model)
else
_YSJ(((wxh[7]("DXesctezcsGAGGGqsG",(0x44),2))),((wxh[7]("eGsAAccGARXfcRszXXWD",(0xf5),4)) .. (wxh[7]("WzszezsAAYcYfbtGGYXb",(0xf5),4)) .. (wxh[7]("sbeXAAAGcffYtDGffWXR",(0xf5),4))),QVUv.model)
end
XRji(((wxh[7]("zGzDYsVR",(0x2b),5))),_CPR)
if kaS~=""then XRji(((wxh[7]("XqqzqcqzYWzVRYRVRf",(0x7),1))),kaS,UCk9i)end
end)
if not _ZEkv then
_MUL(((wxh[7]("AAsVAGAbAz",(0xa7),4))),((wxh[7]("czqWXsRYDefYfsWtYfzYReDYbsqt",(0xd8),3)))..tostring(_Cg2))
if XZDJ then pcall(function()XZDJ:Destroy()end)end
_YSJ(((wxh[7]("AYftXzXeXttqtftVbf",(0xe0),2))),((wxh[7]("AGXARqecWRceezAf",(0x75),6)))..tostring(_Cg2),QVUv.model)
end
end)
QVUv.busy=((not(0x0==0x0)))
if not _sJBM then
_MUL(((wxh[7]("WtzfRRbWeY",(0xb7),3))),((wxh[7]("GRGfADYtYfzXXYYDVRVWRzWeVqVA",(0x57),3)))..tostring(_Kqvt))
pcall(_YSJ,((wxh[7]("WRsXsbWYseAbfzffAc",(0xe7),5))),((wxh[7]("WGGDbtYDtqDWzeqRRqeXYWRsRYzq",(0x3a),2)))..tostring(_Kqvt),QVUv.model)
end
end)
end
local function hVSNw(_kROI1)
if wxh[6](wxh[10][2])~=664300317 then error(0x3e6e) end
if not _kROI1 then return end
for pTuv,QgfD9 in ipairs(_kROI1:GetChildren())do
pcall(function()QgfD9:Destroy()end)
end
end
local function _XYI()
local _XnD,_cWT=pcall(function()
local UkV=cKy and cKy.Tabs and cKy.Tabs[((wxh[7]("DtcGcGcR",(0x66),2)))]
if not UkV then return end
hVSNw(UkV)
local _HRhF=Instance.new(((wxh[7]("cecDGGctsY",(0x56),2))))
_HRhF.Name=((wxh[7]("YGqbbDbD",(0x11),4)))
_HRhF.BackgroundTransparency=(0x2e4-0x2e3)
_HRhF.Size=UDim2.new((0xb7-0xb6),(0x219-0x219),(0x3e-0x3d),(0x378-0x378))
_HRhF.Visible=((1<2))
_HRhF.Parent=UkV
local _DGS=Instance.new(((wxh[7]("DRWVWVWRfD",(0xa9),1))))
_DGS.Name=((wxh[7]("cRGRcfcVDcDAeDctGbGqGYGDcD",(0x43),5)))
_DGS.BackgroundTransparency=(0x23f-0x23e)
_DGS.Size=UDim2.new((0x1c2-0x1c1),(0x179-0x179),(0x0-0x0),((34+0x2fd)-0x2fd))
_DGS.Parent=_HRhF
local _cCkf=Instance.new(((wxh[7]("GsDDecGcGAGbGzGRctDzGqcWcRsq",(0xcb),5))))
_cCkf.Name=((wxh[7]("VGRcRWVeYfRcRYVWVWVt",(0x2e),5)))
_cCkf.BackgroundTransparency=(0x1f-0x1e)
_cCkf.BorderSizePixel=((0+0x1c4)-0x1c4)
_cCkf.ScrollBarThickness=(0x0-0x0)
_cCkf.CanvasSize=UDim2.new((0xe1-0xe1),(0x0-0x0),(0x0-0x0),(0xe3-0xe3))
_cCkf.AutomaticCanvasSize=Enum.AutomaticSize.X
_cCkf.ScrollingDirection=Enum.ScrollingDirection.X
_cCkf.Size=UDim2.new(((1+0x124)-0x124),-((78+0x1c0)-0x1c0),((0+0x12c)-0x12c),(0x8*0x2+0xe))
_cCkf.Position=UDim2.new((0x0-0x0),(0x0-0x0),(0x117-0x117),(0x1ff-0x1fd))
_cCkf.ClipsDescendants=((1<2))
_cCkf.Parent=_DGS
local QDl=Instance.new(((wxh[7]("WXtzAVXcbA",(0x2d),3))))
QDl.Name=((wxh[7]("RVzfzzzqDtReVYRD",(0x3d),4)))
QDl.BackgroundTransparency=(0xd-0xc)
QDl.Size=UDim2.new(((0+0x87)-0x87),(0x0-0x0),(0x112-0x112),(0x181-0x163))
QDl.AutomaticSize=Enum.AutomaticSize.X
QDl.Parent=_cCkf
local baV=Instance.new(((wxh[7]("sGWqWYtWXtXGbXtDtfXWtzte",(0xfb),5))))
baV.FillDirection=Enum.FillDirection.Horizontal
baV.Padding=UDim.new((0x1ea-0x1ea),(0x2*0x2+0x2))
baV.SortOrder=Enum.SortOrder.LayoutOrder
baV.VerticalAlignment=Enum.VerticalAlignment.Center
baV.Parent=QDl
local _asl=_EvFHd(_DGS,((wxh[7]("XV",(0xc3),3))),(0xb*0x2+0x8),(0x2b2-0x294),IkL.surface2,IkL.text)
_asl.Name=((wxh[7]("YAzsqYVtVqRWzeDVDsRfDtDfez",(0x33),6)))
_asl.Position=UDim2.new((0x9-0x8),-(0x9d8-0x992),(0x19f-0x19f),(0x2*0x1+0x0))
_asl.TextSize=((17+0x33a)-0x33a)
HTYh(_asl,IkL.borderSoft,(0xb-0xa),(0.25*1.0))
local Jydv=_EvFHd(_DGS,((wxh[7]("AsDV",(0x4c),1))),(0xe*0x2+0x2),(0xf*0x2+0x0),IkL.surface2,IkL.muted)
Jydv.Name=((wxh[7]("sebfbtqsbeqbRtYcYVVsYWDzDc",(0xea),1)))
Jydv.Position=UDim2.new((0x368-0x367),-((36+0x2a1)-0x2a1),(0xea-0xea),(0x258-0x256))
Jydv.TextSize=(0x180-0x170)
HTYh(Jydv,IkL.borderSoft,(0x1f5-0x1f4),(0.25*1.0))
local XgDr=Instance.new(((wxh[7]("XeqYbVqAqqqRqtzGzzReYAzDYGYV",(0x15),5))))
XgDr.Name=((wxh[7]("WzsAAcAVAXAeXbXetefs",(0xc5),6)))
XgDr.BackgroundColor3=IkL.surface
XgDr.BackgroundTransparency=(0.2*1.0)
XgDr.BorderSizePixel=(0x10b-0x10b)
XgDr.ScrollBarThickness=(0x2e3-0x2e0)
XgDr.ScrollBarImageColor3=IkL.accent
XgDr.CanvasSize=UDim2.new((0xa5-0xa5),(0x107-0x107),((0+0x206)-0x206),(0x1b-0x1b))
XgDr.AutomaticCanvasSize=Enum.AutomaticSize.Y
XgDr.ScrollingDirection=Enum.ScrollingDirection.Y
XgDr.ElasticBehavior=Enum.ElasticBehavior.Never
XgDr.Size=UDim2.new((0x6-0x5),(0x0-0x0),(0x23-0x22),-(0xe*0x7+0x6))
XgDr.Position=UDim2.new((0x0-0x0),(0x0-0x0),((0+0x125)-0x125),(0x6*0x2+0x1c))
XgDr.Parent=_HRhF
_qcZ(XgDr,((14+0x63)-0x63))
HTYh(XgDr,IkL.borderSoft,(0x222-0x221),(0.2*1.0))
q49qU(XgDr,(0xc*0x1+0x0),(0x3*0x2+0x6),(0x2*0x2+0x6),(0x101-0xf7))
local J9lw=Instance.new(((wxh[7]("fGsqfqAGAW",(0xbd),1))))
J9lw.Name=((wxh[7]("DzeRetGceceVeDGzcscDcW",(0x62),4)))
J9lw.BackgroundTransparency=(0x147-0x146)
J9lw.Size=UDim2.new((0x311-0x310),((0+0x281)-0x281),(0x31b-0x31b),(0x0-0x0))
J9lw.AutomaticSize=Enum.AutomaticSize.Y
J9lw.Parent=XgDr
local g4id=Instance.new(((wxh[7]("AWfsffsRsqsVXbfbAXfffAfY",(0xb5),4))))
g4id.Padding=UDim.new(((0+0x1a8)-0x1a8),(0x174-0x168))
g4id.SortOrder=Enum.SortOrder.LayoutOrder
g4id.Parent=J9lw
local _HN6rH=Instance.new(((wxh[7]("YeDtGeWXzG",(0x48),3))))
_HN6rH.Name=((wxh[7]("qzqbXzXWqVYGzGVzYVeVDD",(0xfe),1)))
_HN6rH.BackgroundColor3=IkL.surface
_HN6rH.BackgroundTransparency=(0.03*1.0)
_HN6rH.BorderSizePixel=(0x0-0x0)
_HN6rH.Size=UDim2.new((0x312-0x311),(0x0-0x0),(0x325-0x325),((52+0x1eb)-0x1eb))
_HN6rH.Position=UDim2.new(((0+0x1d)-0x1d),((0+0x269)-0x269),(0x2b-0x2a),((0+0x2d6)-0x2d6))
_HN6rH.AnchorPoint=Vector2.new((0x5a-0x5a),((1+0x2a4)-0x2a4))
_HN6rH.Parent=_HRhF
_qcZ(_HN6rH,(0x346-0x336))
HTYh(_HN6rH,IkL.border,(0x309-0x308),(0.35+0x0))
local x8p=Instance.new(((wxh[7]("XXfYAVffqVXAXc",(0xd8),4))))
x8p.Name=((wxh[7]("AtfbfsXVAVfqAYtYfYfRfRXs",(0xbe),4)))
x8p.BackgroundTransparency=(0xc6-0xc5)
x8p.Position=UDim2.new((0x0-0x0),(0x5*0x2+0x4),(0x198-0x198),((7+0x6d)-0x6d))
x8p.Size=UDim2.new((0x132-0x131),-(0x2fc-0x26a),((0+0x16e)-0x16e),(0x33b-0x315))
x8p.Text=""
x8p.PlaceholderText=((wxh[7]("ebWXVzcfsYRVAGGYeGsbXcctXcsVGb",(0xd5),2)))
x8p.PlaceholderColor3=IkL.dim
x8p.TextColor3=IkL.text
x8p.TextSize=(0x2*0x7+0x0)
x8p.Font=Enum.Font.Gotham
x8p.TextXAlignment=Enum.TextXAlignment.Left
x8p.TextYAlignment=Enum.TextYAlignment.Center
x8p.ClearTextOnFocus=((2<1))
x8p.Parent=_HN6rH
local _oMr=_EvFHd(_HN6rH,((wxh[7]("tGqbfWzzbeXq",(0x88),2))),(0x1fc-0x1d0),(0x6*0x2+0x18),IkL.surface2,IkL.muted)
_oMr.Position=UDim2.new(((1+0x108)-0x108),-(0x1e*0x4+0x6),(0x230-0x230),(0x2*0x2+0x4))
_oMr.TextSize=((10+0x259)-0x259)
local _Zvv=_EvFHd(_HN6rH,((wxh[7]("sfsRRzsYAseA",(0xfd),2))),(0x4c-0x6),(0x8*0x2+0x14),IkL.accent,IkL.white)
_Zvv.Position=UDim2.new((0x2fd-0x2fc),-(0x924-0x8d6),(0xf-0xf),(0x1db-0x1d3))
local function _nbNb()
local _ndhAS=Instance.new(((wxh[7]("bYtRXebVqG",(0xf8),1))))
_ndhAS.Name=((wxh[7]("stGAGXGtGtAWWXADscAA",(0x9a),4)))
_ndhAS.BackgroundTransparency=(0x218-0x217)
_ndhAS.Size=UDim2.new((0xc1-0xc0),(0x1de-0x1de),(0x1a2-0x1a2),(0x17f-0x11f))
_ndhAS.LayoutOrder=(0x1b3-0x1b2)
_ndhAS.Parent=J9lw
FTT.empty=_ndhAS
local oZM=Instance.new(((wxh[7]("YDRWRARRYWVWVDeqeD",(0xb4),5))))
oZM.BackgroundTransparency=(0x4-0x3)
oZM.Position=UDim2.fromOffset((0x0-0x0),(0x26c-0x258))
oZM.Size=UDim2.new((0x22e-0x22d),(0x0-0x0),((0+0x197)-0x197),(0x16*0x1+0x4))
oZM.Text=((wxh[7]("XztRtt",(0x6),2)))
oZM.Font=Enum.Font.GothamBold
oZM.TextSize=(0x6*0x2+0x6)
oZM.TextColor3=IkL.text
oZM.TextXAlignment=Enum.TextXAlignment.Center
oZM.Parent=_ndhAS
local ETvd=Instance.new(((wxh[7]("AzDtGszebRAXAWYeDV",(0xb4),3))))
ETvd.BackgroundTransparency=(0x35d-0x35c)
ETvd.Position=UDim2.fromOffset((0x2c5-0x2c5),(0x5b0-0x57c))
ETvd.Size=UDim2.new((0xf5-0xf4),(0x0-0x0),((0+0x275)-0x275),(0xbc-0xaa))
ETvd.Text=((wxh[7]("bbAeeWzstcGcqeDfsGAVcXGzWRWzYXWXtV",(0x3f),3)) .. (wxh[7]("zAbWDGsfReeWGebcstWVWVtqRtsqVRWX",(0x3f),3)))
ETvd.Font=Enum.Font.Gotham
ETvd.TextSize=(0x79-0x6e)
ETvd.TextColor3=IkL.muted
ETvd.TextXAlignment=Enum.TextXAlignment.Center
ETvd.Parent=_ndhAS
end
local function s7xq()
if not J9lw then return end
for ebgZ,BMu in ipairs(J9lw:GetChildren())do
if BMu:IsA(((wxh[7]("eVRfDzDAeG",(0x60),4))))then pcall(function()BMu:Destroy()end)end
end
FTT.empty=nil
for gsqrh,T4a46 in ipairs(QDl:GetChildren())do
if T4a46:IsA(((wxh[7]("qtqRbebXbVRXYzzDVqDc",(0xa2),2))))then pcall(function()T4a46:Destroy()end)end
end
local _Xceb=eYfcx()
for _yH4,ef2j in ipairs(_Xceb.history)do
if ef2j.role==((wxh[7]("eGcfcDcs",(0x5e),2)))then
_YSJ(((wxh[7]("XztWqftR",(0xfe),4))),tostring(ef2j.content or""),nil)
else
_YSJ(((wxh[7]("WAAtDbVYDVseAczWAf",(0x8e),3))),tostring(ef2j.content or""),((wxh[7]("XzVbVWbqzGVb",(0xca),5))))
end
end
for TBgdS,cuXj7 in ipairs(QVUv.convs)do
local m9lG8=cuXj7.id==QVUv.curConvId
local a2QV=_EvFHd(QDl,((wxh[7]("WYGGGAAqzqRsfb",(0x49),1)))..TBgdS,(0x1b2-0x174),(0x2a4-0x28a),m9lG8 and IkL.accent or IkL.surface2,m9lG8 and IkL.white or IkL.muted)
a2QV.Name=(wxh[9])({14,1,1,1,16},{((wxh[7]("qsGeXVDXRsWeAR",(0xa4),3)))},TBgdS)
a2QV.LayoutOrder=TBgdS
a2QV.TextSize=(0xa*0x1+0x0)
a2QV.MouseButton1Click:Connect(function()
QVUv.curConvId=cuXj7.id
QVUv.history=cuXj7.history
NHyo()
s7xq()
end)
end
if#_Xceb.history==(0x0-0x0)then
_nbNb()
end
end
_asl.MouseButton1Click:Connect(function()
local _LQ0P=_Cldo()
QVUv.convs[#QVUv.convs+(0x39-0x38)]=_LQ0P
QVUv.curConvId=_LQ0P.id
QVUv.history=_LQ0P.history
NHyo()
s7xq()
end)
Jydv.MouseButton1Click:Connect(function()
if#QVUv.convs<=((1+0xe3)-0xe3)then
local o1H=eYfcx()
o1H.history={}
QVUv.history=o1H.history
NHyo()
s7xq()
return
end
local fbm4S=eYfcx()
for ViA=#QVUv.convs,(0x2f1-0x2f0),-(0x344-0x343)do
if QVUv.convs[ViA].id==fbm4S.id then
table.remove(QVUv.convs,ViA)
break
end
end
QVUv.curConvId=QVUv.convs[#QVUv.convs].id
QVUv.history=eYfcx().history
NHyo()
s7xq()
end)
_oMr.MouseButton1Click:Connect(function()
local _LMX=eYfcx()
_LMX.history={}
QVUv.history=_LMX.history
NHyo()
s7xq()
end)
local function qTeB()
local _ihkq=x8p.Text
if _ihkq and#h5gvN(_ihkq)>(0x32c-0x32c)then
x8p.Text=""
kzoZ(_ihkq)
end
end
_Zvv.MouseButton1Click:Connect(qTeB)
x8p.FocusLost:Connect(function(tgpQ)
if tgpQ then qTeB()end
end)
FTT.scroll=XgDr
FTT.list=J9lw
FTT.input=x8p
FTT.send=_Zvv
FTT.clear=_oMr
FTT.header=nil
FTT.tabList=QDl
FTT.newBtn=_asl
FTT.delBtn=Jydv
FTT.root=_HRhF
FTT.gui=_HRhF
FTT.reload=s7xq
FTT.ready=((0x0==0x0))
s7xq()
end)
if not _XnD then
warn(((wxh[7]("DGetecAYGAWGssWRsW",(0x49),2)) .. (wxh[7]("sfGsGDeXGcGcsVGXGq",(0x49),2)) .. (wxh[7]("sVWbVfzRbcRDDWYq",(0x49),2)))..tostring(_cWT))
end
end
_XYI()
do
local function _RvP(_wCJ,Z6HP,_V1L58,j6oL,cg1,_UfMRk,nwLJ,_zzOHv)
if(((1679*3557+5)%12)==0x9)then end
local KcY=Instance.new(((wxh[7]("bfqbtzqAzGYGYfYtYf",(0x7),4))))
KcY.BackgroundTransparency=(0x36f-0x36e)
KcY.Position=_V1L58
KcY.Size=j6oL
if(((1368*1983+1)%31)==0xe)then end
KcY.Text=Z6HP
KcY.TextColor3=nwLJ or IkL.text
KcY.Font=_UfMRk and Enum.Font.GothamBold or Enum.Font.Gotham
KcY.TextSize=cg1 or(0x9*0x1+0x3)
KcY.TextWrapped=(((2-1)==0x1))
KcY.TextXAlignment=Enum.TextXAlignment.Left
if(((2480*2283+5)%91)==0x0)then end
KcY.TextYAlignment=_zzOHv and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center
if(((976*186+4)%40)==0x25)then end
KcY.Parent=_wCJ
return KcY
end
local function o1y3(cgV,Tid,_XGDm,lOlo,UGg,_oJX,_TYKj,zvJDe)
if(((2843*3569+6)%34)>=0x22)then end
local Grw=Instance.new(((wxh[7]("ceDzcGGqDGWesGAVAcAV",(0x7d),1))))
Grw.AutoButtonColor=((not(0x0==0x0)))
Grw.BorderSizePixel=(0x1a2-0x1a2)
if(((3488*2194+4)%51)>=0x33)then end
Grw.BackgroundColor3=UGg or IkL.panel2
Grw.Text=Tid
Grw.TextColor3=_oJX or IkL.text
Grw.Font=Enum.Font.GothamBold
if(((895*3835+3)%95)>=0x5f)then end
Grw.TextSize=zvJDe or(0x9*0x1+0x2)
if wxh[6](wxh[10][3])~=2588227 then error(0xe8e8) end
Grw.Position=_XGDm
Grw.Size=lOlo
if(((2851*3922+2)%50)==0xf)then end
Grw.Parent=cgV
_qcZ(Grw,(0x82-0x78))
if wxh[6](wxh[10][4])~=1257763705 then error(0x26ca) end
if _TYKj then Grw.MouseButton1Click:Connect(_TYKj)end
return Grw
end
if(((2321*3593+2)%31)==0x1c)then end
local function OiE2t(F6f,_XdH,HiMjZ)
if wxh[6](wxh[10][1])~=3866437942 then error(0x89db) end
local uEm6u=Instance.new(((wxh[7]("GtGXWbWefW",(0x3e),2))))
uEm6u.Name=((wxh[7]("zDVfzRYq",(0x70),6)))
if(((3969*531+2)%64)>=0x40)then end
uEm6u.Position=UDim2.fromOffset(((0+0x1cb)-0x1cb),_XdH)
uEm6u.Size=UDim2.new((0xd5-0xd4),(0x27b-0x27b),(0x14e-0x14e),HiMjZ)
uEm6u.BackgroundColor3=IkL.surface
uEm6u.BackgroundTransparency=(0.03*1.0)
if(((3002*3662+6)%41)==0x7)then end
uEm6u.BorderSizePixel=(0x0-0x0)
uEm6u.Parent=F6f
if(((3814*2598+1)%35)>=0x23)then end
_qcZ(uEm6u,(0x172-0x168))
if wxh[6](wxh[10][2])~=664300317 then error(0xd84f) end
HTYh(uEm6u,IkL.borderSoft,(0x4-0x3),(0.05*1.0))
if wxh[6](wxh[10][3])~=2588227 then error(0x8b67) end
return uEm6u
end
if wxh[6](wxh[10][4])~=1257763705 then error(0x8b12) end
local rkE=cKy.Tabs and cKy.Tabs[((wxh[7]("WAstWR",(0xb5),4)))]
if(((758*1312+3)%62)==0xc)then end
if rkE then
hVSNw(rkE)
_RvP(rkE,((wxh[7]("qGtDXRYGqqqW",(0xa7),1))),UDim2.fromOffset((0x140-0x140),((0+0x2e6)-0x2e6)),UDim2.new((0x6-0x5),(0x16c-0x16c),((0+0x9e)-0x9e),(0x35a-0x340)),(0x8*0x1+0x6),(((0x1+0x0)==0x1)))
local _mMz1i=OiE2t(rkE,(0x12*0x1+0x10),((230+0x2bb)-0x2bb))
if(((275*1931+3)%89)==0x42)then end
_RvP(_mMz1i,((wxh[7]("WqXzttsqqAbV",(0x2c),4))),UDim2.fromOffset((0xee-0xe0),(0x22d-0x21f)),UDim2.new((0x12-0x11),-(0x122-0x106),(0x210-0x210),(0x3*0x2+0x10)),((14+0x121)-0x121),((not(0x1==0x0))))
_RvP(_mMz1i,((wxh[7]("WbcVcsWzeAcAfqGeGffADVDA",(0xa7),5))),UDim2.fromOffset((0x28c-0x27e),(0xc*0x2+0xe)),UDim2.new((0x7-0x6),-(0x201-0x1e5),(0x147-0x147),(0x1d0-0x1c0)),(0x8*0x1+0x3),(((0x1-0x1)==0x2)),IkL.muted)
if wxh[6](wxh[10][1])~=3866437942 then error(0x4084) end
local XQha={
{id=((wxh[7]("WWWbWssXtAsqAVAAAYftfzXXtXtWtY",(0xed),2))),label=((wxh[7]("YetbqsVffRWDGGftAVsGGGcb",(0xc9),1)))},
{id=((wxh[7]("tYttXsXzXRXcYRbGbRbqbbqsbYqWqAVXRe",(0x5),5)) .. (wxh[7]("zYzqYeXsXRXWXXqtbWbVbqbARWqzbqqDqf",(0x5),5))),label=((wxh[7]("qRYfYsbeXVVsVRRbDADqeeecDW",(0x41),6)))},
{id=((wxh[7]("WteVezctcbcsGW",(0x56),2)) .. (wxh[7]("DtDzeceVcfGAGW",(0x56),2)) .. (wxh[7]("DsscsesRAeAVGW",(0x56),2)) .. (wxh[7]("DYDtstebcRcbcz",(0x56),2)) .. (wxh[7]("cecXccGsAX",(0x56),2))),label=((wxh[7]("GDeVebeVeVcsczGGXAssAW",(0x7a),4)))},
{id=((wxh[7]("bDYcYtbYYWYXzfYRVscDVVVzRs",(0x1e),4)) .. (wxh[7]("bWbGRRbbDsDzDRDbVWzzVRRW",(0x1e),4))),label=((wxh[7]("WYAbAzARXqzbYtzbYG",(0xf9),5)))},
}
local _EX5g=Instance.new(((wxh[7]("qXttXtXXXf",(0x7),5))))
if wxh[6](wxh[10][2])~=664300317 then error(0xcbdc) end
_EX5g.Name=((wxh[7]("qtVtcXVbVtVtDtctbb",(0x90),3)))
_EX5g.Position=UDim2.fromOffset((0x5*0x2+0x4),(0xa*0x6+0x4))
if(((975*153+2)%67)==0x1)then end
_EX5g.Size=UDim2.new(((1+0x18)-0x18),-(0xe*0x2+0x0),(0x251-0x251),(0xa*0x2+0x40))
_EX5g.BackgroundTransparency=(0x37e-0x37d)
if wxh[6](wxh[10][3])~=2588227 then error(0x480d) end
_EX5g.Parent=_mMz1i
if(((4066*3130+4)%14)==0x9)then end
local _yJmxj={}
if wxh[6](wxh[10][4])~=1257763705 then error(0x571c) end
local function vla21()
if(((720*2970+2)%41)>=0x29)then end
for CFVpH,otqCD in pairs(_yJmxj)do
local UyUP=CFVpH==QVUv.model
if wxh[6](wxh[10][1])~=3866437942 then error(0x9b37) end
otqCD.BackgroundColor3=UyUP and IkL.accent or IkL.surface2
otqCD.BackgroundTransparency=UyUP and(0x0-0x0)or(0x0-0x0)
otqCD.TextColor3=UyUP and IkL.white or IkL.muted
end
end
for sqVVw,lLuDy in ipairs(XQha)do
local KJVB=(wxh[9])({1,1,14,1,11,14,2,6},{(0x361-0x360),((2+0x2f3)-0x2f3)},sqVVw)
if wxh[6](wxh[10][2])~=664300317 then error(0x9413) end
local _rX0nl=math.floor((sqVVw-(0x2da-0x2d9))/(0x2*0x1+0x0))
if(((3837*3919+5)%95)==0x29)then end
local _ERT=o1y3(_EX5g,lLuDy.label,UDim2.new(KJVB==(0x0-0x0)and(0x325-0x325)or(0.5*1.0),KJVB==((0+0x134)-0x134)and(0xc6-0xc6)or(0x123-0x11f),((0+0xc9)-0xc9),_rX0nl*((44+0x29a)-0x29a)),UDim2.new((0.5*1.0),-(0x5c-0x58),(0x1ba-0x1ba),(0x3*0xc+0x2)),IkL.surface2,IkL.muted,function()
QVUv.model=lLuDy.id
NHyo()
vla21()
if FTT.ready and FTT.reload then pcall(FTT.reload)end
iElF:Notify({Title=((wxh[7]("cWefezsYcXGXsseqeXWccYcAfXeAGq",(0x9d),5))),Content=lLuDy.label,Duration=((3+0x170)-0x170)})
end,((10+0x2f1)-0x2f1))
if(((1809*4092+5)%33)>=0x21)then end
_ERT.Name=((wxh[7]("scfzAetzXfXe",(0xd3),1)))..tostring(sqVVw)
if wxh[6](wxh[10][3])~=2588227 then error(0x9e5b) end
_yJmxj[lLuDy.id]=_ERT
end
if(((2851*2377+6)%46)>=0x2e)then end
vla21()
if wxh[6](wxh[10][4])~=1257763705 then error(0x86e8) end
_RvP(_mMz1i,((wxh[7]("bRbcXVVRztqeDYeAbsDfcbYY",(0x46),2))),UDim2.fromOffset((0x116-0x108),(0x36d-0x2cd)),UDim2.new(((1+0xc4)-0xc4),-((28+0x287)-0x287),(0x0-0x0),((16+0xf3)-0xf3)),(0x18a-0x17f),((0x0==0x1)),IkL.muted)
local _tg5=Instance.new(((wxh[7]("fYfbXVXWbf",(0xfb),2))))
if(((1240*1265+5)%29)==0x19)then end
_tg5.Name=((wxh[7]("DzcGcWsDWVWzAWsYWf",(0xda),5)))
if wxh[6](wxh[10][1])~=3866437942 then error(0xd04f) end
_tg5.Position=UDim2.fromOffset(((14+0x23a)-0x23a),(0x2d8-0x222))
_tg5.Size=UDim2.new((0x14f-0x14e),-(0x70-0x54),(0x0-0x0),(0x35a-0x33a))
if wxh[6](wxh[10][2])~=664300317 then error(0x6f56) end
_tg5.BackgroundTransparency=(0x7e-0x7d)
if(((3080*2171+6)%62)==0x3d)then end
_tg5.Parent=_mMz1i
if(((3822*1618+4)%11)>=0xb)then end
local k9F=Instance.new(((wxh[7]("fYXzXRfffcfAqGtGXDXRXVtW",(0xcd),4))))
k9F.FillDirection=Enum.FillDirection.Horizontal
k9F.Padding=UDim.new((0x0-0x0),(0x2*0x2+0x1))
if wxh[6](wxh[10][3])~=2588227 then error(0x601b) end
k9F.SortOrder=Enum.SortOrder.LayoutOrder
k9F.Parent=_tg5
if(((922*181+4)%79)>=0x4f)then end
local CGaA={
{id=((wxh[7]("AsXDARcq",(0x33),3))),label=((wxh[7]("bsYXRtqVzGVY",(0x56),5)))},
{id=((wxh[7]("teARXq",(0xb3),3))),label=((wxh[7]("XczVVV",(0xcb),5)))},
{id=((wxh[7]("cWcDcecb",(0xd8),5))),label=((wxh[7]("GWcXRe",(0x1e),2)))},
{id=((wxh[7]("bYzqzs",(0xb6),2))),label=((wxh[7]("tzqebeRbGVts",(0x4),3)))},
}
if wxh[6](wxh[10][4])~=1257763705 then error(0x784c) end
local pJLHw={}
if(((1574*2720+1)%50)>=0x32)then end
local function JVNPw()
for IeogP,_xnG7 in pairs(pJLHw)do
local dOeu=IeogP==QVUv.effort
if wxh[6](wxh[10][1])~=3866437942 then error(0xa0bb) end
_xnG7.BackgroundColor3=dOeu and IkL.accent or IkL.surface2
_xnG7.BackgroundTransparency=((0+0x31b)-0x31b)
_xnG7.TextColor3=dOeu and IkL.white or IkL.muted
end
end
for _hg00,_vL7T in ipairs(CGaA)do
local _b6on=o1y3(_tg5,_vL7T.label,UDim2.new((0xc4-0xc4),((0+0x3f)-0x3f),((0+0x357)-0x357),(0x32e-0x32e)),UDim2.new((0.25*1.0),-(0x9f-0x9b),(0x1f-0x1e),(0x0-0x0)),IkL.surface2,IkL.muted,function()
QVUv.effort=_vL7T.id
NHyo()
JVNPw()
iElF:Notify({Title=((wxh[7]("VeDetfsDXzsXfzAYDzfbYtXV",(0x1f),3))),Content=_vL7T.label,Duration=(0x2*0x1+0x1)})
end,((10+0x26f)-0x26f))
_b6on.LayoutOrder=_hg00
if(((2275*3173+6)%67)>=0x43)then end
pJLHw[_vL7T.id]=_b6on
end
if(((3101*2350+3)%96)==0x58)then end
JVNPw()
local _xG7L1=OiE2t(rkE,(0xc*0x17+0x0),(0x938-0x8c2))
_RvP(_xG7L1,((wxh[7]("fzAVbRAXAXzqtfbcRWYVYzDY",(0xd0),6))),UDim2.fromOffset((0x134-0x126),((14+0x1cf)-0x1cf)),UDim2.new((0x341-0x340),-(0xb7-0x9b),(0x0-0x0),(0x7*0x2+0x8)),(0x3*0x2+0x8),(((0x1+0x0)==0x1)))
_RvP(_xG7L1,((wxh[7]("RVcVsbeW",(0xfe),2)) .. (wxh[7]("AsDAGtsA",(0xfe),2)) .. (wxh[7]("AcAYDbsz",(0xfe),2)) .. (wxh[7]("RVAsGWec",(0xfe),2)) .. (wxh[7]("AXsc",(0xfe),2))),UDim2.fromOffset((0x5*0x2+0x4),(0x6*0x2+0x24)),UDim2.new(((1+0xce)-0xce),-((112+0x8c)-0x8c),(0x7d-0x7d),(0x2f4-0x2d8)),(0x4*0x3+0x0),(((1+1)==0x1)))
_RvP(_xG7L1,((wxh[7]("cbfscWDzteWRzftt",(0x38),3)) .. (wxh[7]("RAqYVeGRcAGtXzsG",(0x38),3))),UDim2.fromOffset((0x1aa-0x19c),(0x352-0x2fe)),UDim2.new((0x44-0x43),-(0x15*0x5+0x7),((0+0x370)-0x370),(0x6*0x2+0x10)),(0x1d4-0x1c8),((2<1)))
if(((2551*2702+2)%90)==0x16)then end
local tsJ=o1y3(_xG7L1,"",UDim2.new(((1+0x62)-0x62),-(0x2bb-0x25f),(0x12c-0x12c),(0x25*0x1+0x9)),UDim2.fromOffset((0x9*0x2+0x3c),(0x276-0x258)),IkL.surface2,IkL.muted,nil,(0x359-0x34e))
local eKc=o1y3(_xG7L1,"",UDim2.new((0x143-0x142),-(0xbf-0x63),(0x160-0x160),(0x94a-0x8f8)),UDim2.fromOffset((0xd*0x2+0x34),(0x296-0x278)),IkL.surface2,IkL.muted,nil,(0xb*0x1+0x0))
local function zefB()
if(((1244*1675+5)%87)==0x9)then end
tsJ.Text=QVUv.showThinking and((wxh[7]("YDqqDXqYRecG",(0xb9),6)))or((wxh[7]("AesWqRXcszYA",(0x16),6)))
if wxh[6](wxh[10][2])~=664300317 then error(0x9b24) end
tsJ.BackgroundColor3=QVUv.showThinking and IkL.accent or IkL.surface2
if wxh[6](wxh[10][3])~=2588227 then error(0x77a0) end
tsJ.TextColor3=QVUv.showThinking and IkL.white or IkL.muted
eKc.Text=QVUv.toolsOn and((wxh[7]("RsGVDeXRAWXt",(0x28),3)))or((wxh[7]("tfVqzRXDReYV",(0x45),5)))
if wxh[6](wxh[10][4])~=1257763705 then error(0x7912) end
eKc.BackgroundColor3=QVUv.toolsOn and IkL.accent or IkL.surface2
eKc.TextColor3=QVUv.toolsOn and IkL.white or IkL.muted
end
if(((171*2505+5)%77)==0x43)then end
tsJ.MouseButton1Click:Connect(function()
QVUv.showThinking=not QVUv.showThinking
NHyo()
zefB()
end)
if(((2572*3477+2)%19)==0x9)then end
eKc.MouseButton1Click:Connect(function()
QVUv.toolsOn=not QVUv.toolsOn
NHyo()
zefB()
iElF:Notify({Title=((wxh[7]("fGcWGsAXDRGD",(0xb3),5))),Content=QVUv.toolsOn and((wxh[7]("YsRAVeffRWqetWDWAe",(0xc0),3)))or((wxh[7]("XGVVRVzqbftARetYsG",(0x8c),1))),Duration=(0x69-0x66)})
end)
if(((3230*2665+6)%46)==0x9)then end
zefB()
o1y3(rkE,((wxh[7]("YttRXVVGsWfWGffYfbsReAGD",(0xc5),1))),UDim2.fromOffset((0x17f-0x17f),(0x247a-0x22e4)),UDim2.new((0x24e-0x24d),(0x7f-0x7f),(0x2f8-0x2f8),(0x6a-0x46)),IkL.accent,IkL.white,function()
NHyo()
iElF:Notify({Title=((wxh[7]("qzXYtYYsqbtqeRWDfX",(0xaa),1))),Content=(wxh[9])({14,1,1,1,16},{((wxh[7]("ctstRGWb",(0x2a),3)) .. (wxh[7]("cYzRWeDV",(0x2a),3)) .. (wxh[7]("YVVtRsRV",(0x2a),3)) .. (wxh[7]("sszbRGXb",(0x2a),3)))},k91b),Duration=(0xdc-0xd9)})
end,(0x171-0x165))
if wxh[6](wxh[10][1])~=3866437942 then error(0x2d5d) end
local PD8=Instance.new(((wxh[7]("bGbcYsbbVV",(0xc4),2))))
PD8.Name=((wxh[7]("tDqDbXbzqtqVtGYzzbzWze",(0x95),5)))
PD8.Position=UDim2.fromOffset((0x0-0x0),(0x5d*0x2+0x10a))
PD8.Size=UDim2.new((0x183-0x182),(0x341-0x341),(0x0-0x0),((16+0x382)-0x382))
if wxh[6](wxh[10][2])~=664300317 then error(0xf455) end
PD8.BackgroundTransparency=(0x21a-0x219)
if wxh[6](wxh[10][3])~=2588227 then error(0x4d80) end
PD8.Parent=rkE
end
local _UQK=cKy.Tabs and cKy.Tabs[((wxh[7]("fbXRXRts",(0xea),1)))]
if(((2611*3379+3)%59)==0x6)then end
if _UQK then
hVSNw(_UQK)
if wxh[6](wxh[10][4])~=1257763705 then error(0x5e46) end
_RvP(_UQK,((wxh[7]("cXWXDGWVebDR",(0x23),1))),UDim2.fromOffset((0x0-0x0),(0x2f-0x2f)),UDim2.new((0x2ec-0x2eb),(0xf3-0xf3),(0x37-0x37),(0x3*0x2+0x14)),(0x1ce-0x1c0),(((0x1+0x0)==0x1)))
if wxh[6](wxh[10][1])~=3866437942 then error(0xd85e) end
local _nKJA=OiE2t(_UQK,(0x2*0x11+0x0),(0x381-0x2e1))
local yQBOG=_RvP(_nKJA,((wxh[7]("GRWAWzVYRzqbDYRfYDDRcbzs",(0x3e),2))),UDim2.fromOffset(((14+0xea)-0xea),(0x3*0x2+0x8)),UDim2.new((0x4-0x3),-((28+0x2d0)-0x2d0),(0x17c-0x17c),(0x28*0x3+0xc)),(0x181-0x176),((2<1)),IkL.text,(((2-1)==0x1)))
if(((1407*3247+2)%80)>=0x50)then end
local _OYg4=OiE2t(_UQK,(0x18*0xa+0xa),(0x34*0x2+0x74))
local _J2WcW=_RvP(_OYg4,((wxh[7]("fDGGcqsRRcRqYVfsGbGzRW",(0x75),3)) .. (wxh[7]("YAefbqctfAbqVXcDYtfbRe",(0x75),3)) .. (wxh[7]("YebAbYVRDsGRVYzcYVYzXc",(0x75),3)) .. (wxh[7]("fGcGeqzRqcYqGzWsfXXzzW",(0x75),3)) .. (wxh[7]("WsVqAtbWcXzXtGcbsbcc",(0x75),3))),UDim2.fromOffset((0x2*0x7+0x0),((14+0x2ce)-0x2ce)),UDim2.new((0xc-0xb),-(0x1e8-0x1cc),(0x2d2-0x2d2),(0x27*0x2+0x72)),(0x4*0x2+0x3),((0x0==0x1)),IkL.muted,((0x0==0x0)))
o1y3(_UQK,((wxh[7]("bWzzXcYsbXttzsRAqzVGetYG",(0x50),2))),UDim2.fromOffset((0x1e2-0x1e2),(0x11b4-0x10e6)),UDim2.fromOffset((0x13*0x7+0x7),((32+0x9d)-0x9d)),IkL.accent,IkL.white,function()
local MEi=_h1vMH()
QVUv.snapshot=MEi
_J2WcW.Text=((wxh[7]("tGAzWXqtXcsz",(0xb7),2)) .. (wxh[7]("fGAAWfqYqWsb",(0xb7),2)) .. (wxh[7]("tAAtGzXYbssq",(0xb7),2)))..#MEi..((wxh[7]("qVAWztRDbzVeVAzYtqtDDARs",(0x64),1)))..string.sub(MEi,(0x1b-0x1a),(0x7e*0x2+0x30))..(#MEi>(0x2a30-0x2904)and((wxh[7]("fXWeWcWf",(0xc5),5)))or"")
iElF:Notify({Title=((wxh[7]("AztAGbfVfesc",(0xc1),2))),Content=(wxh[9])({14,1,1,1,15,14,2,16,16},{((wxh[7]("zzqWteYVtcXGDc",(0x64),5))),((wxh[7]("qAbsRtbczeecsA",(0xc1),6)))},MEi),Duration=(0x3*0x1+0x0)})
end,(0x3*0x2+0x5))
local function AUmGK()
if wxh[6](wxh[10][2])~=664300317 then error(0x58bf) end
local cQR={}
if(((1059*976+4)%55)==0x1b)then end
cQR[#cQR+(0x354-0x353)]=((wxh[7]("zqqVXzRRbeWeeAAq",(0xb3),1)) .. (wxh[7]("tAzfXbqVcbzVzeYW",(0xb3),1)))..#lQGI1:GetPlayers()
cQR[#cQR+(0x17f-0x17e)]=(wxh[9])({14,1,1,1,15,14,2,16,16},{((wxh[7]("tWYAVqtW",(0xc0),5)) .. (wxh[7]("zWRctcYt",(0xc0),5)) .. (wxh[7]("RftzYzYs",(0xc0),5)) .. (wxh[7]("sYstsAsG",(0xc0),5))),((wxh[7]("tVsfGtGA",(0x34),1)))},kf8HN)
cQR[#cQR+(0x101-0x100)]=(wxh[9])({14,1,1,1,15,14,2,16,16},{((wxh[7]("fVDcGfAq",(0xb2),5)) .. (wxh[7]("cfDcfqce",(0xb2),5)) .. (wxh[7]("cXfDcReq",(0xb2),5)) .. (wxh[7]("bXbsbcqR",(0xb2),5))),((wxh[7]("qseAbeVz",(0x10),3)))},E0hV9)
if wxh[6](wxh[10][3])~=2588227 then error(0x8037) end
cQR[#cQR+(0x27-0x26)]=((wxh[7]("DqYeRWcs",(0xb7),6)) .. (wxh[7]("YzeWYWYt",(0xb7),6)) .. (wxh[7]("bDYYeYVe",(0xb7),6)) .. (wxh[7]("WsWVsfAD",(0xb7),6)))..QVUv.model
if(((3279*2941+5)%87)==0x4d)then end
cQR[#cQR+(0x1c5-0x1c4)]=((wxh[7]("YXYVGRRzVtsX",(0x85),6)) .. (wxh[7]("VbDXGYVbeest",(0x85),6)) .. (wxh[7]("ffXDXttc",(0x85),6)))..QVUv.effort
cQR[#cQR+(0x2cd-0x2cc)]=((wxh[7]("qDGeYAsfcRqYWAWeeGzsWVWtfq",(0x91),3)))..(QVUv.toolsOn and((wxh[7]("RtqWDtDtADDb",(0xaa),3)))or((wxh[7]("bRzcVfbXztVA",(0xd1),5))))
if(((160*3558+6)%68)==0x2)then end
yQBOG.Text=table.concat(cQR,((wxh[7]("bV",(0xc4),4))))
end
if wxh[6](wxh[10][4])~=1257763705 then error(0x862e) end
AUmGK()
task.spawn(function()
while task.wait((0x373-0x371))do
pcall(AUmGK)
end
end)
end
local wS873=cKy.Tabs and cKy.Tabs[((wxh[7]("RRDeDV",(0x67),4)))]
if wxh[6](wxh[10][1])~=3866437942 then error(0x2780) end
if wS873 then
hVSNw(wS873)
_RvP(wS873,((wxh[7]("fqYVYsXqbsVc",(0x5c),4))),UDim2.fromOffset((0x178-0x178),(0x36a-0x36a)),UDim2.new((0xf3-0xf2),(0x231-0x231),(0x2eb-0x2eb),((26+0x43)-0x43)),((14+0x2de)-0x2de),((1<2)))
o1y3(wS873,((wxh[7]("DqVRVbDYXVRAscsccsYWRfDD",(0xa1),3))),UDim2.fromOffset((0xcc-0xcc),(0x1c*0x1+0x6)),UDim2.fromOffset(((104+0x89)-0x89),(0x10*0x1+0xe)),IkL.surface2,IkL.muted,function()
sc7(table.concat(E0hV9,((wxh[7]("sq",(0xa2),1)))))
end,(0x6*0x1+0x5))
if(((1716*1832+1)%96)==0xc)then end
local _B9xwV=_RvP(wS873,((wxh[7]("VAcfcVcsfYeqcDtsReRYqtXDqsDY",(0x24),1))),UDim2.fromOffset((0x2f-0x2f),(0x80-0x34)),UDim2.new((0xf-0xe),(0x331-0x331),(0x0-0x0),(0x1e-0x1e)),(0x314-0x309),((0x0==0x1)),IkL.muted,((1<2)))
_B9xwV.AutomaticSize=Enum.AutomaticSize.Y
task.spawn(function()
while task.wait((0x2e-0x2c))do
pcall(function()
local gHqLH={}
for ZhZ8D=math.max((0x18-0x17),#E0hV9-(0x9*0x2+0x15)),#E0hV9 do gHqLH[#gHqLH+(0xf6-0xf5)]=E0hV9[ZhZ8D]end
local jzd=(wxh[9])({1,1,15,14,1,5},{(0x269-0x269)},gHqLH)and table.concat(gHqLH,((wxh[7]("Ds",(0xb),4))))or((wxh[7]("bGcqsbXqsGWVqAAtAtYeAAXfzYcf",(0xf8),6)))
if _B9xwV.Text~=jzd then _B9xwV.Text=jzd end
end)
end
end)
end
end
if wxh[6](wxh[10][2])~=664300317 then error(0x6757) end
task.spawn(function()
while task.wait((0x249-0x23a))do
pcall(_YNZml)
end
end)
