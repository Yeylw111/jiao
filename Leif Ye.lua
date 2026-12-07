--[[ This file is protected by ylw ]]
local eefi,_U6oM9,_v6B=string.byte,string.char,table.concat
local TL6r=(function()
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
local function _A3wUX(s)
local h=0
for i=1,#s do h=(h*131+eefi(s,i))%0x100000000 end
return h%0x100000000
end
local _xIW={}
do local t="WVfDAtsXGbzcqReY" for i=1,#t do _xIW[eefi(t,i)]=i-1 end end
local AV5i={}
local function FCrQy(s,k)
local c=AV5i[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_U6oM9(TL6r(_xIW[eefi(s,i*2-1)]*16+_xIW[eefi(s,i*2)],(k+i*13)%256)) end
c=_v6B(o)
AV5i[k..":"..s]=c
return c
end
local _Gt5k5={}
local function QUq(s,k)
local c=_Gt5k5[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 o[j]=_U6oM9((_xIW[eefi(s,i*2-1)]*16+_xIW[eefi(s,i*2)]-(k+j*7)%256)%256) end
c=_v6B(o)
_Gt5k5[k..":"..s]=c
return c
end
local nzi={}
local function avM(s,k)
local c=nzi[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local t=TL6r(_xIW[eefi(s,i*2-1)]*16+_xIW[eefi(s,i*2)],(k*j)%256) o[j]=_U6oM9((t%16)*16+(t-t%16)//16) end
c=_v6B(o)
nzi[k..":"..s]=c
return c
end
local Lsx={}
local function waeq(s,k)
local c=Lsx[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_U6oM9((_xIW[eefi(s,i*2-1)]*16+_xIW[eefi(s,i*2)]+(k+i*5)%256)%256) end
c=_v6B(o)
Lsx[k..":"..s]=c
return c
end
local _s2k={}
local function gqN(s,k)
local c=_s2k[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do o[i]=_U6oM9(TL6r(_xIW[eefi(s,i*2-1)]*16+_xIW[eefi(s,i*2)],(k*2+i*3)%256)) end
c=_v6B(o)
_s2k[k..":"..s]=c
return c
end
local _gvx={}
local function xnl(s,k)
local c=_gvx[k..":"..s]
if c then return c end
local n,o=(#s)//2,{}
for i=1,n do local j=n-i+1 local e=_xIW[eefi(s,i*2-1)]*16+_xIW[eefi(s,i*2)] o[j]=_U6oM9((255-((e-(k+j*9)%256))%256)) end
c=_v6B(o)
_gvx[k..":"..s]=c
return c
end
local p2G4={(avM("AsAXWsXXsXWsAXGscXXszsffqXcscXXfGfqDsXAXXXsXbs",(0x10)) .. avM("tXbfGfcffDDDWDXXDsXXGsttAfXssscsbffXcsVsXXqses",(0x10)) .. avM("DXeXVXzfRscsWsRsWfWsAsRssstfzXqsssDsRscfWXAsAs",(0x10))),(FCrQy("YGzAzXcRqGzqsX",(0xa7))),(avM("RYfqqcfb",(0x7e))),(FCrQy("GVGbRRXDXctD",(0xd6))),(xnl("WDWsDseXRcRses",(0x2a))),(QUq("eczbzAbRbsRtqDqbzebcszzVbqGbARXzGsXfXXsttqVRVsVzAqAfDYDGft",(0xb6)) .. QUq("eseVRARbqeGRqtcbzzzYszzXbVGXGAGWAWXRsbsVsXVRteAVAcWVDzftfs",(0xb6)) .. QUq("RzRzRtGqbWGfXqXXsYsqsstcAYAeAzAVDAtctbAYtsAqAXAbDzfGVq",(0xb6))),(FCrQy("sctRDcDR",(0x22))),(FCrQy("XqXYVWfAfYWtVqeV",(0x1c))),(gqN("GczWczcXGszqzbcVGzGV",(0xe3))),(FCrQy("RDRzeXRYRczDcRGAGWGY",(0x79))),(FCrQy("eqRXcRcWztbRbRsRXYAsteAb",(0xa1))),(avM("VsVtqfssRsRsWA",(0xc0))),(FCrQy("cVeWeebs",(0x4a)) .. FCrQy("eXqsbARz",(0x4a)) .. FCrQy("YWGVRYqG",(0x4a)) .. FCrQy("cVRqqbbb",(0x4a)) .. FCrQy("RbqR",(0x4a))),(gqN("zzqzczRAzWReze",(0x43))),(avM("bDDWcXXAXccGfYXc",(0x1e))),(avM("qcRDcqGAGqbAqz",(0xf8))),(FCrQy("festXsVXXsGVYYcVGtzbRzeetRtA",(0xbe))),(gqN("tqfttfzXeGztzeez",(0xbb))),(gqN("zWceceqYqzRXRX",(0xc0))),(gqN("qVcVbbRsztGsRqcbbDzXRAqf",(0x92))),(xnl("VRVAVfWq",(0x66))),(waeq("qReVeWRGGRqV",(0x7a)) .. waeq("esbqqRzDbcbG",(0x7a)) .. waeq("zYzqztzG",(0x7a))),(FCrQy("RXqRRqzAeYGt",(0x8e)) .. FCrQy("YeGGeDYDeVeq",(0x8e)) .. FCrQy("ctbGbcYA",(0x8e))),(FCrQy("ttDWXtRDReqfcbeDRXssWb",(0x1)) .. FCrQy("zsYecAbszXezYbGWYVWY",(0x1))),(gqN("WbVcVbVR",(0x36))),(FCrQy("RGqAqXRReGGqGXqY",(0x87)) .. FCrQy("qfbWGWGcesetqqRz",(0x87))),(QUq("fXsttfVftVARAfff",(0xcf)) .. QUq("DqfefbfWVcVfWefq",(0xcf))),(gqN("DAtbfGbqqXessAWGVVsfWbWzXtWzDtXb",(0x36)) .. gqN("efRDbqRbqAbzDqWfsVVfffXGfqWeXYWA",(0x36)) .. gqN("qWbAebYVbYqsWVsDWtDDsGfWVqXDVADR",(0x36)) .. gqN("AYfbteftbYqADcsDWefDszVbfzXWWqVA",(0x36))),(avM("GsVzXebf",(0xf4))),(FCrQy("tWAqtYftXWWA",(0xf)) .. FCrQy("XbWbsWXfXesR",(0xf)) .. FCrQy("DfVbVGXX",(0xf))),(waeq("cAqGqXcYXAzGzYst",(0x93)) .. waeq("cebAGqGbGfXYXGXb",(0x93))),(gqN("WqXVWWGtebqsGVRVRfbXeqRWbfebfYsRftVfzRqccGqc",(0xaa)) .. gqN("cfRXYqGtqqeWGWqseDbzRzYbtcftzzRbsDDtfDXtDXVc",(0xaa)) .. gqN("cVqsRWGtebqXGqYtqXbXYzYfbfYeVcsDVDffsGVzDDXe",(0xaa)) .. gqN("ezeXcAYXqRGYqcYAAYfbteftbeeDVVsffXWRsbfqDDXY",(0xaa)) .. gqN("RXRccGezYqGeezRVAYfbteftbeYAfbsDVDDVsGVqVs",(0xaa))),(QUq("VDVDWbYY",(0x92))),(waeq("fzDeDRDt",(0x1d)) .. waeq("YeDfDbeY",(0x1d)) .. waeq("DAWzWfYY",(0x1d)) .. waeq("WqWbWfWf",(0x1d))),(QUq("zXzDbGXG",(0x25)) .. QUq("sVbYGqAq",(0x25)) .. QUq("XVsGsAGf",(0x25)) .. QUq("XAsGsDtz",(0x25))),(QUq("WsRXRWYAztGGRqARVADR",(0xdb)) .. QUq("cXzsYGzAqVefsWstbVXc",(0xdb)) .. QUq("RtctYGGYbVestAVcAAWf",(0xdb)) .. QUq("ReRbYcbqcfeDtAVcAAWf",(0xdb)) .. QUq("zfbzYqzqqVeftAVcAAWf",(0xdb))),(gqN("GVGDGVbt",(0xf2))),(waeq("GezfzVbb",(0xb9)) .. waeq("sfbsbRtD",(0xb9)) .. waeq("bGsesssD",(0xb9)) .. waeq("XWsRssst",(0xb9))),(gqN("ztGbGsbARtzVbeRe",(0x73)) .. gqN("cYRRqVqfRcqGRtqq",(0x73))),(waeq("VReGVtbzDqtfGbARtWGAARfXsYfAVztYfYVDGGceGbcsDbRbezfRYRYGVcqzRAAXXRAGXtYbzzbsebGbbcRzGbbDRtbeXGWGWWeRcWXbADzftYAXbDftDYGDARffXAWXWXzYzsbDzsARVqWbAVetRDDfWVRWfVcqezsWtsADtXtfYbcDzsDbfeVcAzsDARAcAXYRAcAXAWfeDffsfeVRetRbqsGstcfAXzWRWRsXDzVbtbVAYVbcGeXcDcWRWsfqetecVqeYqeWeqbzstVADDWYVzAGfetXXbVRVzAGDqDXetcWXYGetzssYXVbsDAtXRbGfDqDqqX",(0x39)) .. waeq("YWRRzVDDAebVfqtGXYAAAcXWDAVezRzXzWGRARezVXDeRcWXfeYRRsffqccRVAzeqqWAzqqAYfqVbYetbGGqfVVqVAWVqftcXVcDsXtszttDDGbAsGtDGXAXfXqfcectzfsfYRfetAVXYzAAYsWtGVXeXAsVfDRecYVDqqcWWszDqtYAztcfDVfYfAVVRAseGqqAtqGbctAzGfzAsGsGeVeWRAqVGfAzfXXfDsfWsAfVVtttYtWAAtYAYeGfGfXtsfffeYeXVAcXcWWAcecqYsbDbeDfDDftVfRDXDbsqDsWGYctXfsszsAsttbsAtAYRDRtqscDXD",(0x39)) .. waeq("sXXDzVDGtGbffAffGVfbfYcqcYzYbqteVffVARWWeRAVRARADfYAqVfWRVRDtetXtWDRYqqRzYeebtcqeDXtGYRAssXDWeWGWWeRzetttDbeAstcGetefcGWDzfRcecbcWbRtYDWVGtWeeWeGqGGXesccscWfVRcRbbRbXtttfAXDAYtcbbAeAcDXsRXbbGqqXsRsbcGtXtsYsYAeGRtbsAXfsGstGtVXGVtfWsGVzDDzsztbGGtAbYDWGDsWzeGXAXAsstDVscDRtWActqfYtzXcsesctzzRbzXzXVtVsWXYAcAARXzztscsebGtXAtGGfXVGXGfz",(0x39)) .. waeq("XqeYYVeVqebffcDWXYARVVXfWGDzsVYefRtfWVWcbVGbGfsYDVqsecffqscAVARtqYWARDbsAVDzDfVYRYbVbGRDbqssqVGYtAcAtqsfzAsRsYbDsfftGtfqDeqAcectzfsAVDWAttYAVtAAWGWcGDXeXAsVfDRsYVVVefcGtVARAffYYWzVzGefzDGWVRVXVDqfXqXqcttRsDzAsXAReDeWRAqVGVfAfbXDfsWAsAfRfsttYGWXAbYAYYGAGfXtsfffRReXVAcfcVWAcecqYAqtzeDADDftVfRfXGbfqtXRGecAGXtzYDYDeARVVcWYWcWqqcqqcq",(0x39)) .. waeq("efzAAqsebADVDtRDqzqDcWXfWXfqsDftVYtfYXYAADWbRGDtYfesfsqsRtVsqtqYtsAeAsDDtWXtXDXXVzDcsfsWAYttVWWbWWeRzeXfARbYsWtWbVfXtbGWVRAqcXcGsXWXVDtqYtYGbGbfGGXtDsYqWDfbYbRRVbeGcXWqcfbbYbzAbWezzAzfRzzcbAVcVsWcYGcGtDAqzcXDtzbztAtfGztcAAqcqXcczGszDbWVtzWRecAceGYDDceRWsXcXGsctGVcesqcWGRXbzYbqGctecczcARYcVXRqeXbbXceXVssYeYqeeRcbRAqteGqtffV",(0x39))),(gqN("WXWRWcWY",(0xaf))),(QUq("sAsWttDt",(0xe2)) .. QUq("VetqAbWb",(0xe2)) .. QUq("feftfVDY",(0xe2)) .. QUq("feftfWVX",(0xe2))),(gqN("cXbcsGsf",(0x7c)) .. gqN("RczXsAfA",(0x7c)) .. gqN("zRqYfYDA",(0x7c)) .. gqN("RtqefYDt",(0x7c))),(xnl("XeAtVDzGbDGfzcXf",(0xc5)) .. xnl("fXzsqYbsqGAbAzeG",(0xc5)) .. xnl("GtsDVAsXtXYzfzAG",(0xc5)) .. xnl("AttWYYfVfbes",(0xc5))),(avM("GeeAYzRW",(0xb6))),(FCrQy("DYeteAYq",(0x66)) .. FCrQy("tDRbeGcz",(0x66)) .. FCrQy("ftcVzDzz",(0x66)) .. FCrQy("tRcWzDzz",(0x66))),(xnl("ezReRbeb",(0x2d)) .. xnl("DWefetVt",(0x2d)) .. xnl("fWVbWRRY",(0x2d)) .. xnl("fWVbWeWX",(0x2d))),(FCrQy("eRbsGtqzztezctqRqebYDcVcAAfVfzfRsR",(0xf8)) .. FCrQy("GsDfYbGWbczeeqeeGGRefWXVWYVGtAXAtA",(0xf8))),(gqN("qXqRqcqY",(0xcf))),(QUq("ffeRAcYYVsDA",(0x49))),(QUq("DtDbDcfY",(0xb4))),(gqN("zeqcefcWeRRAcbRYqfGWeGqD",(0xa4))),(gqN("qzczGDRqGszfzbqAqfszDADqfA",(0x16))),(avM("sbYYXRsDWVsXAtYzRbebsc",(0x7e)) .. avM("qbzsGtGeXWYsXAYzXbGYeR",(0x7e)) .. avM("ebRYtRXDXVzXetYcsbeYXq",(0x7e))),(avM("zYYWYDct",(0xe2))),(FCrQy("zeetYsbXYsWVXYDVWtfbtzse",(0x3e))),(avM("AeYtbADDRsYVtXDD",(0x61))),(FCrQy("GzbXsYXtXDAetsDs",(0xdc))),(xnl("qVeWGVcbbssAGqcVAcbzXzDW",(0xd))),(avM("fXsfRsYeGeDq",(0x62)) .. avM("esXfRsfRAqDq",(0x62)) .. avM("cXDDessRGYeq",(0x62))),(gqN("XWXtXXXDXGsWscstszsA",(0x1f))),(avM("bsfWWRfseDWzRARVWc",(0x55))),(waeq("AfVAYtDV",(0xa0)) .. waeq("ezWRAWWG",(0xa0)) .. waeq("YtGXGfXq",(0xa0)) .. waeq("bAGcGVGA",(0xa0)) .. waeq("GeGbGb",(0xa0))),(QUq("tWAWDGft",(0xbb))),(gqN("eWzqGsecbbzf",(0x81)) .. gqN("eVctbXesbVbV",(0x81)) .. gqN("tAtbeeGVzs",(0x81))),(waeq("YRcXbceeGqctRYXRzW",(0xe3)) .. waeq("YRbqcGYVcGcDeWbfzY",(0xe3))),(gqN("zGzXbsbRbsbcbRGbGAGs",(0xcc))),(waeq("RDzWbsqAXesfcttDXq",(0xd))),(avM("GAYebReDtf",(0x1c)) .. avM("YXGGWzfRAA",(0x1c)) .. avM("VYADYRYDef",(0x1c)) .. avM("GYsDAXzcsY",(0x1c)) .. avM("tXAcGY",(0x1c))),(xnl("YGYGYWYD",(0x4e))),(avM("ccDfceXfVGGs",(0xf8))),(QUq("fzVsVRVG",(0x9c))),(xnl("RDqcqYcfqVzRqW",(0x8))),(waeq("sbGXXctcsGXWsYtRtfAY",(0xe4))),(avM("zeezXWXDeVWczGsXcfDfqRXR",(0x33))),(QUq("WcWDeYYAYtqV",(0x72)) .. QUq("VWWAYRRbeAef",(0x72)) .. QUq("WfYbeVqb",(0x72))),(waeq("fbtVAADDDcDXfqff",(0x1a))),(FCrQy("GWeAWcstfXWctRAVtVDetftD",(0x59))),(avM("ezXWWeeVecYsVbRfteYDzbVs",(0x88))),(waeq("WtffVzVeWzWbWWWsWsRGYteReseAeD",(0x46))),(waeq("DVAeAsAzDsDtfqDfDfWAfVVbVfVWWY",(0x1a))),(waeq("cfqsqtcRXfzszRfqeVRXVqRWcs",(0x95))),(waeq("GzGXGGGV",(0xde)) .. waeq("GfAtGDXR",(0xde)) .. waeq("GsGsGXXD",(0xde)) .. waeq("GYAtXsXz",(0xde)) .. waeq("GsXcXe",(0xde))),(avM("XezARzcW",(0x66))),(waeq("btzWzzbGbDbXscbAGD",(0xb9))),(avM("cqteDWeDWs",(0x62))),(gqN("YVqRRDRzYDqVqDqeRfze",(0x51))),(QUq("VXVVWYWGWfqGYDYWRsce",(0x63))),(xnl("bVGXXbXWssbWttAGtftz",(0xa6))),(avM("AstszsVsAAAXWXtsqt",(0x80))),(avM("DWRVDYGeARAYYcGzWGez",(0xaf))),(waeq("GbbtzDbzsRXRXbXXXb",(0xc6))),(avM("AzDGcXttsDXfDYVRezbc",(0xde))),(QUq("fYfbfXfWVzeWWcWGeeRs",(0x7b))),(QUq("XcXtXDsqssfqtXtADzff",(0xc7))),(FCrQy("XAAGAfDDVsVAVzWYeXYc",(0x13))),(FCrQy("YfqRRWzG",(0x92))),(FCrQy("YRRszszRGAbqcqXRXq",(0xa0))),(FCrQy("VqWs",(0x5c))),(QUq("sfGbze",(0xc3))),(xnl("XbsXsssG",(0xc4))),(xnl("YbqDGe",(0x6a))),(avM("VzectGzb",(0x5f))),(xnl("zebWAWGVXDfA",(0x5))),(gqN("XDfXfqfescVXDAcRYAqActqVeY",(0x1e))),(QUq("YAeYRYRq",(0x65))),(xnl("WD",(0x26))),(avM("eGWetAzcsV",(0x56))),(gqN("WW",(0x97))),(xnl("WYYRYbeq",(0x51))),(xnl("tf",(0x77))),(QUq("sRXAsbtYfY",(0xe5))),(QUq("GGsccsXbAAbR",(0xb1))),(QUq("tqsztfAYAAAfDsDD",(0xbf))),(gqN("AqDfDcAsfsDc",(0x51))),(waeq("bqbDbDGbGGXYGcXVDb",(0xcc))),(avM("Yq",(0x4e))),(gqN("qYqeqARVqeRqqf",(0xce))),(gqN("bXbXGGGbGtGVbGbW",(0x6e))),(FCrQy("GAbWbWGqXYXRtXXtAzft",(0xca))),(avM("XfGVqqYG",(0xcd)) .. avM("zffWsqfb",(0xcd)) .. avM("fftVWqzc",(0xcd)) .. avM("RfbVWqGz",(0xcd))),(gqN("GczYzAcsYDGYcqDtXqXqWRAbsX",(0x62))),(QUq("qVeVGAzeRWGDGscb",(0xcc)) .. QUq("szsstcDcbWXtqVbf",(0xcc)) .. QUq("ztetbAbfRVAsDDYD",(0xcc)) .. QUq("zszRRebVbGqbYztY",(0xcc)) .. QUq("XXXzXbqD",(0xcc))),(gqN("eVYAeVeGYXRXqGqzbVGVbeqW",(0xc8)) .. gqN("ezesYqzVReRVRsqRRYGGRGRW",(0xc8)) .. gqN("zezDzGzqzGbDbRbzbzbYGtbf",(0xc8)) .. gqN("eAzczGzbzYGAqRbtbzbcGV",(0xc8))),(waeq("eeWqWWeWeRYtYAefRXRA",(0x5f))),(waeq("DqsAtXAsAeAzDYDt",(0x7))),(xnl("zRbYbWGGGqXXssGz",(0xca))),(QUq("czcYcAcfXe",(0x36)) .. QUq("bqqWczzRcV",(0x36)) .. QUq("qGqAcYcfzq",(0x36)) .. QUq("qAcWcWzb",(0x36))),(avM("sRfDYGqYVAsztD",(0x56))),(waeq("XWbGGcXzGfXeXDsb",(0xd3))),(FCrQy("qWeWYGRWYVczzfcf",(0x75))),(waeq("XVbbGbbbXVXcXRXcszscXVXV",(0xcc))),(xnl("sttRsVAAtDDYtf",(0x9a))),(waeq("feAqAWfWfRDtDAffVXVA",(0x1f))),(avM("YeWWRVVVVDetDAqt",(0xe1))),(gqN("fcWDWcWcfDVRVXVVefeRYDYD",(0xb3))),(gqN("DcWfVWWRVfWGWe",(0x34))),(waeq("GeztbtzGGYbXbD",(0xbd))),(avM("YeRfcsDccYGfftzzRYeV",(0xc4))),(FCrQy("cbGcssXbActRtsfG",(0xe4))),(xnl("XDscsfsstc",(0xb6)) .. xnl("qfXAsezXAz",(0xb6)) .. xnl("qfsstRsftf",(0xb6)) .. xnl("qfscsYtYAz",(0xb6)) .. xnl("GR",(0xb6))),(gqN("sRDXfcVcfeDqfXDRDADY",(0x9e))),(QUq("sDsVsWtGAAAbAzVs",(0xc7))),(xnl("VWcAeDYbbc",(0x78)) .. xnl("cceWeczfRG",(0x78)) .. xnl("YsRqzeezWW",(0x78)) .. xnl("RbYtbz",(0x78))),(avM("feqRcGzXffYVARGb",(0xd))),(gqN("ADsVXbAbXGtfttAYAzAb",(0x7))),(gqN("RbeVYzYcYDqYqzqf",(0x47))),(gqN("ezcXzGYYbbGDYcbRGcqecYbXRA",(0x5)) .. gqN("czzfYsGscsYcGcGzqzbAzXqbzz",(0x5)) .. gqN("zDYscDbVYWbqGWqXbYGeVV",(0x5))),(gqN("sYtYAWtVtRtbtWtG",(0x92))),(QUq("YecYqbeXbcXtRXzfGXqW",(0xd2)) .. QUq("zYYzcRGGeVzXztqqbbsR",(0xd2)) .. QUq("ceqceYzfXqReXzzDqYGs",(0xd2)) .. QUq("bezeeGbeXsRAbbbXce",(0xd2))),(FCrQy("szDRVqtVAcssDfsGszeXctcz",(0x80))),(xnl("zYsWGYbbAAXAtqfbAbtWWR",(0xed)) .. xnl("VtGqGttWGtsGDAXVGXVtse",(0xed))),(xnl("XRsYsWtGtqAXDstz",(0x9a))),(QUq("AzAqGGtcDeXt",(0x87))),(xnl("fXVYfDWsVtWVVA",(0x5c))),(gqN("XRAXtcscteAqDXfRfAfY",(0x96))),(QUq("tXAeDsVefqDDVzYA",(0xab))),(gqN("sVAXtzAbXYtDAXAq",(0x10))),(xnl("fYfGDWDGVzWDWqff",(0x5c))),(QUq("btGqXAtqszXVtGDf",(0xe9))),(waeq("cXsDsXzctsAGbcsttq",(0x2a))),(QUq("tRAbtWfc",(0xcf)) .. QUq("sWtAAcVY",(0xcf)) .. QUq("tRAbDWAz",(0xcf)) .. QUq("tWAXAsAq",(0xcf))),(FCrQy("DsVYeVYAYYRtqX",(0x59))),(waeq("tVXbsqtcsDtYtAAz",(0xf2))),(xnl("tbtVttDGAXDDAs",(0x8e))),(FCrQy("qeRqRGbWctzYbqbesXXA",(0x8f))),(avM("tWDzWD",(0x67))),(xnl("GbtYfVtstWWsqfGDGVGV",(0xbf))),(FCrQy("fYXDXGVbtbGR",(0xbd))),(avM("zzbDeeGVVbAs",(0xd8))),(xnl("fzfffsWbVGWAVX",(0x5f))),(avM("eGVRWesfttGbXbtYXVcs",(0x93))),(gqN("WDDcDqDtDbDtDAWA",(0x24))),(gqN("zbbVGzGcGDbY",(0x6f)) .. gqN("GGGWctGtGfGA",(0x6f)) .. gqN("cVGtbtbe",(0x6f))),(xnl("zbbAcbGtGbsqXcsXXz",(0xc2))),(avM("WWqzYfzqRAWR",(0x99)) .. avM("RWWccWbRYAcY",(0x99)) .. avM("YWbeAsqY",(0x99))),(avM("DtWYXbfAfVXzqszWXe",(0x4b))),(FCrQy("fqVqWbetezqYRVzq",(0x58)) .. FCrQy("WWDYVWeGYqeVesGb",(0x58))),(avM("XfzAtXGbRcseAYAVRfWX",(0x42))),(waeq("qzbqtcccsVXccWtqARzWsRtbffVWVs",(0x16))),(FCrQy("tsAWtRteVGDAVWVc",(0x7))),(gqN("WGXtAWVYsetVVsbGbteWcVztsGXGsW",(0xf5))),(QUq("qGcscqeXeYVscXczWfqVbcebXRcfRA",(0xe8))),(avM("VsVWAzVADeGGqDAe",(0xca))),(waeq("VcADDsftfRfbVeVA",(0x28)) .. waeq("ftDRDGDGWYVcfXfA",(0x28))),(FCrQy("VbtebAYYbbbX",(0xe3))),(FCrQy("fseVYRYbqqRGGAztcA",(0x68))),(xnl("RqqcqecARX",(0x15))),(avM("DVDzsXRVVY",(0x7b))),(gqN("GDcYztbAzVbDbRbGGWbq",(0xea))),(gqN("zbstXcXfAcsDXX",(0xfd))),(QUq("XfsqszsDtRfDAeAcDVVb",(0xbe))),(waeq("RzesYAecceqeqzqGqz",(0x75))),(FCrQy("zqsWszscsWtGfADsWq",(0xeb))),(FCrQy("YqRWczccbWGGbAssXq",(0x9b))),(xnl("AsDqfeftVcAtWzYRWXWY",(0x5b))),(QUq("qeqWcszebfcDcWbsXe",(0x23))),(waeq("DAAWAeAtWeDqDsDVfXfV",(0x1b))),(QUq("cscWzezXzVsXbfGYXttR",(0x2))),(QUq("AAAtDfDqWb",(0xbc))),(avM("RWeVcYbeeRcYDcRzsGtz",(0x1f))),(QUq("AbADAVDzDAYzftffWGYW",(0x95))),(gqN("XVtsAAfRsDfVDqftsYfAsX",(0x1a))),(xnl("XeXcsVGs",(0xc2))),(FCrQy("WYDzVzDsWYecYzqV",(0x3c))),(waeq("RVqqRVRVcYcsctqVzzcXzWbqbs",(0x8e))),(QUq("DWVefAqAVsRG",(0x8f))),(gqN("qzzscsqbbtbA",(0x10))),(FCrQy("VtVR",(0x13))),(xnl("sbsRGz",(0xc8))),(avM("zesfXsezAeWW",(0x54))),(QUq("XVAc",(0xf5))),(waeq("AtsRtRsRAtAYtVAYDeDYAtAt",(0xf8))),(avM("feDzYtRDXcXXGWbY",(0xbb))),(avM("WqeXReRGVVYcVVXRAtzq",(0x89))),(FCrQy("sYDbDDWsVtVb",(0x2f))),(waeq("sAXqsqsXsVDf",(0xea))),(waeq("szGsseXq",(0xe4))),(QUq("ADXtXWsGAetzDf",(0xd8))),(avM("YXtXtzqYYV",(0xc4))),(avM("zAAzsf",(0x96))),(xnl("qYRDRWcYqY",(0x1c))),(QUq("RfRfqVcbqAcDGX",(0x3c))),(QUq("cGcVbD",(0x3d))),(xnl("WfYeWWYReGefeWesczqscfRs",(0x10))),(gqN("RXYXYYeXesRRRtqt",(0x49))),(avM("tctYWWts",(0x33))),(QUq("cfbeXVXz",(0x1d))),(QUq("btbqbVGXtX",(0xd))),(avM("bf",(0x17))),(xnl("YXRbeVRAqYqVcRRW",(0x15))),(gqN("tA",(0x3b))),(xnl("Dq",(0x61))),(xnl("bc",(0xbe))),(xnl("Dt",(0x58))),(xnl("cA",(0xd9))),(xnl("cszqYfbWbAcV",(0xef))),(avM("sD",(0x16))),(gqN("tV",(0x6))),(xnl("ss",(0xb1))),(avM("eA",(0x1))),(FCrQy("RYqqqWGtYWezsVDAfsAcWqsRDWsXtG",(0x2c))),(QUq("GfXWXsVssGAz",(0xe1)) .. QUq("bfzAeDGsGqqR",(0xe1)) .. QUq("qfGbefbczsqR",(0xe1))),(xnl("tYAzsYDYDYDsfWfsfR",(0x78))),(QUq("AWAGfeDAfGVqfDVbVfRY",(0x95)) .. QUq("fAfbVADYfWfAfVVRWqeW",(0x95))),(xnl("GWscbWtqsWADtfDetV",(0x99))),(avM("VDRfRtztft",(0x41))),(avM("fYteGVGVRVffAtYAft",(0xf1))),(gqN("RqqtqqYReXYsYeeq",(0xc3))),(waeq("bDGfGXzDbqbAGcGW",(0xbd))),(xnl("DXDtfYfXDDWfYtYYWX",(0x53))),(QUq("qYqVcXzYbDztztzsbAXG",(0x1d))),(gqN("DtfDXRVbWYVV",(0xaa))),(FCrQy("DtWcWDYqRbqDqRRbzt",(0x54))),(gqN("XqfRfzDzfYWfDWDsDfDs",(0x1e))),(avM("ezsbsRRDYXctRbcG",(0x3d)) .. avM("ezsbsRRDYXctRbzG",(0x3d)) .. avM("sRRDYXctRbbG",(0x3d))),(gqN("eRRbqXcsGXcRcYczcecz",(0xdb))),(xnl("WWYseGRYRtYYcYcYcXRz",(0x15))),(gqN("tzssAGfRADXG",(0xde))),(QUq("RfceqWcRcDGWXYGA",(0x28))),(waeq("YefsVbWGVWWqWVYX",(0x45)) .. waeq("WGfWVcVcYfYeWzWX",(0x45))),(xnl("VVYqcbetRYRYRccGbV",(0xe1)) .. xnl("VVYqcbetRYRYRccGbW",(0xe1)) .. xnl("cbetRYRYRccGGY",(0xe1))),(waeq("XVGYGDsDXWXGXXsttztX",(0xdc))),(FCrQy("AAsqActf",(0xff)) .. FCrQy("sfXsAYtX",(0xff)) .. FCrQy("teXsAbAX",(0xff)) .. FCrQy("tqXGtAAX",(0xff))),(xnl("czRYXbqGzGteGGXzAD",(0x20))),(xnl("ADDbfcffVGAfWXYzWAWq",(0x58))),(FCrQy("RWqqqfqbzfbsbAbzGYsXXc",(0x86))),(waeq("cRAYAzzzAXXt",(0x27))),(avM("zYfeGzqGsGzY",(0xf1))),(FCrQy("VWWseAeWYGqW",(0x5a))),(gqN("qGGXbsRDcqGc",(0x15))),(waeq("XAWbfessDsVztAWeVb",(0x6e))),(avM("XGAcRqbYbVqfttzsXbqzWqXzqVqfRtefRqeYtRGYeVGDsA",(0xe2)) .. avM("bqXGXGcczVYDqARsVGzzeqeeAAWfWAfsqqWcGqReeVffVA",(0xe2)) .. avM("fGDzzRtzVAYXstDXYGzztesefWzWfWGXWGbeGqVecWeDzX",(0xe2)) .. avM("XzRRsefAWfbADsVbVcGGXefWqffAefVbWzXqRefWDsRt",(0xe2))),(avM("WsGDeRqtfWAzestWYc",(0x85))),(FCrQy("czzcbGGbXtfbWYWfAGfsfDAYWbVfYqYRRXqRqbczcDbVbDbfsAsDAVtYAzstDcWzVYtWecYWqbRVzYzVzcbVqtfessXAAttWfefe",(0xc5)) .. FCrQy("cqccGbGcfcXVtbWWXRfeDcfDWVVXYbeDbDGfbDcccDGtGDRfsfXfAtttARsADtWAVcVVzDYVqbReztzVccGbbWsAXqDtAAAWfD",(0xc5))),(avM("cfqzYffRftDb",(0x67))),(avM("beRWRDAAAsGGecGqRYzVffAtzssbzzDqczVVsfztsfsqWYGRqYbVzDXA",(0xf2)) .. avM("zzVVcfXWYXGbbzGRYYVWYffARfDRtctRbebWtfXAWseGtesqDeeWWsct",(0xf2)) .. avM("seRVtfAWYXGbbzGRYYVWYffARfqGzztqGebAzsbVYXGbszAqeqfWXfGs",(0xf2))),(waeq("tRWbWRAeYGezDeWAeWfeWDeW",(0x84))),(xnl("RVcXcYzYzcRGbXGXGGXGXtsVtRAXAsAfXDsGVzVsVfWsWzYAYVezVbRfqXqzYszXzAzAGqGbXYGfszsetXAqtsDzDefbfcfAtAWfWYYtfYfsVfRWqzcRcAcX",(0x17)) .. xnl("RVcAcAebzfzAGbGVGtscsYsVtVGeAsAfAVfqsVVAVzVAWXYcfcReefRzqAYeYXezbqbGbAGGzqXsXDGqbRAGtsGfDDfYftffWeVGWDYeYWYAVYRWqGqqcAcq",(0x17))),(QUq("YtWcDqefeAfbYtRRVAqYqDYR",(0x11))),(avM("WVbsDRsfsGXRDWfceWcXRGGDWGVeXWVcGVsXsqcDVGYYVtezcVqfDGqXqbbYXtGceW",(0x66)) .. avM("zDsbsXbRXcVWXczWWXDqWftcfzqAscDWcszeAsXGzqcWccbVzseRtfqcAzYARztV",(0x66))),(avM("qbGqzfDGtect",(0x3b))),(FCrQy("VcYAYbezRAGeeeeVzc",(0x66)) .. FCrQy("VfYDYbYYqtRRzYeWcG",(0x66)) .. FCrQy("VqeRzfeGqsqDeezYcG",(0x66)) .. FCrQy("fsRDYtzqYYeV",(0x66))),(avM("WVRXVDzfYVqfeXXccqbqbYtszWsteW",(0x8e))),(avM("tGDzcbVcWtVsAAcsRGXeWRVeYWVDeAAssGfceqtYAVefftzsGbeztqDzYVffqtsfqqAYzRAYcVeDRA",(0x52)) .. avM("DzGRAeRAXDtAfAcGtzRqRetWGWYWtsqGVzsqbzfVGfsAXsAGGeVRceRWVDVWRXDbXzcRXeqDtssA",(0x52))),(avM("zXVDzfYVqfeXXccqbqbYtszWsteW",(0x8e))),(avM("YebtXqbcGfsbeWezcDcqAVVsVYbWYqefVcRVDbReAXbRttXcqfYGXWYsYebADRXszzDWAGAzYDebzARcsffbDV",(0xb7)) .. avM("DetAVqWccDAbfXeeWstzqtbDczfWRGtWVYsADbcesXsqYVXcRDqGXVYsAcDtfRqfYzRARbfeXXVRsVbcRDfGst",(0xb7)) .. avM("YzGVWGXzGfWRAXDYtXtRGDcfzzfsebtWReqAeqDqfDfbtXVebsqzXtfAbRtWWGqWGYDtYqezWfseqVGYXVDqGD",(0xb7))),(xnl("RXbfsDsDWAzczstq",(0xc6))),(QUq("efqqRtRfctcYXtseXfzAbzbXbWXR",(0xe)) .. QUq("qtbGRbcqqsXqczzAzstYbRbXGqXe",(0xe)) .. QUq("eWRfRAcezXXzcfzWzczDGYbbGtGD",(0xe)) .. QUq("ReRGqcqYctczzYzRXbtesWXtAbGb",(0xe)) .. QUq("ztbYbzbVGtXzXcXWGztebGbfAbGG",(0xe))),(gqN("DDWzWGVtWzWWWs",(0xb0))),(gqN("zAqRqzzDRWYf",(0x9f))),(gqN("sRtRAsAYtYtc",(0x11)) .. gqN("AqAqXbAVteAW",(0x11)) .. gqN("XtAbtbtz",(0x11))),(avM("bAbWAzGXXffc",(0x75))),(avM("AfYtsetqXVsf",(0x3c))),(FCrQy("eVzscGqDGsYq",(0xf7))),(QUq("sesqGYtDfGXX",(0x8b))),(QUq("eXcRWszDqzeY",(0x4))),(FCrQy("XGVVDRftAssA",(0x8f))),(FCrQy("qAcebfzReqYV",(0x16))),(waeq("GAffAqXsfVDsssfzWDtGYtYG",(0x5c))),(avM("zssVWGXGfAAzYsAXGYXA",(0x2a))),(gqN("zYXXWtVtXqVWWGAVWbVq",(0xc6))),(avM("RcXGffVAWDGWtYXqezXb",(0x5e))),(waeq("GDtsDtXbWcWX",(0x5c))),(gqN("tYttAVtDtzfVDXfYfsff",(0x97))),(QUq("cXzGRGbtXDqtGWtczYAcDcbR",(0xad))),(avM("ceqWzzfsWzqWWeRWDGGs",(0x18)) .. avM("AbzsGGWVeesWsGRsDzRD",(0x18)) .. avM("bcDfbeDfXGWsVGAfteYf",(0x18))),(FCrQy("DfsqAsVGbR",(0xca)) .. FCrQy("sXWDXYtXee",(0xca)) .. FCrQy("XbtfVAXsbq",(0xca)) .. FCrQy("DYAttb",(0xca))),(gqN("AWfcfftAfDWGtDDWXsfVAGtqfGsRAW",(0xd3)) .. gqN("AqftfftXfbVWtqWAXefDAbsDfGXest",(0xd3))),(QUq("RYRXftYfqGVVqRzGYqbGGGez",(0xfa))),(waeq("GztRDqGWVfWeseVzDAsWWYfXAYVAVbDYVW",(0x55)) .. waeq("DAGGDXAtXGfRWYszVGYRtGfqYXAqVRWb",(0x55))),(avM("GftteeGqzWAf",(0x1c))),(gqN("eAbAGbeDbWcf",(0xff))),(QUq("cscARXGebGcY",(0xd3))),(xnl("zqbescbXcftD",(0x30))),(avM("bXeDssfeGYqq",(0x82))),(xnl("GbzDAzbqssDV",(0xd))),(QUq("cRRqWVqfbzeq",(0xfe))),(avM("YAsWWzcXRfXc",(0x25))),(avM("RDAsGesRWDcf",(0x3c))),(avM("fqeXeDfRcsXVbzXXGVAc",(0xc5)) .. avM("WcbDqWeGRWDVVRVVbfqR",(0xc5)) .. avM("RbWXXsYbXszXsqAteAfY",(0xc5)) .. avM("tsAfVRAXzfbzWXfDcc",(0xc5))),(avM("GRGDsczXbXtqDRzDqtRsWbzzsRtVGD",(0xcd)) .. avM("RsAesDYfftccAcAVYDeWVzAYDbDWct",(0xcd))),(FCrQy("RqYbYfcseqYGsffcfWAcVsssYAczWs",(0x2b)) .. FCrQy("cYeYcXeGRRbcWWWVAXDsVAfVXAsscD",(0x2b))),(waeq("cbszXDzRDYADbcDctAGRfYAtXqAWAD",(0x28))),(waeq("qVGDGszYAz",(0x22)) .. waeq("sVcRAYtDzc",(0x22)) .. waeq("sAXRcsstXD",(0x22)) .. waeq("cYXAtscVtD",(0x22)) .. waeq("GfcbXRGW",(0x22))),(QUq("tWAXDDDDfVesVXVXWcWcYXYGYzYt",(0x7a))),(xnl("tsAWesfDfDqcfVYYcWRYebbA",(0x73))),(gqN("zWRVeDcsYDRVceRf",(0x22)) .. gqN("eezYeDescsecqzcb",(0x22)) .. gqN("qeqXzcefYfcWqtRt",(0x22)) .. gqN("zYeRRYcGRzeA",(0x22))),(xnl("AYAGAqDqDesbfGVGVAWAWGYXetRz",(0x46))),(gqN("tcXestfVAcAYDXtqAXDYtXXY",(0xde))),(QUq("RGXDsqqVGsGAzc",(0xbf)) .. QUq("zqqRbDbfcbXXAR",(0xbf)) .. QUq("zWXVqXtqtAcsss",(0xbf)) .. QUq("RGXWGfqVGfsGzR",(0xbf)) .. QUq("bcbbcqXGGW",(0xbf))),(waeq("RARtRbqtqbcRGWcVcVzbzfzt",(0x8a))),(QUq("DWfGGzDzAYXW",(0x85)) .. QUq("sffRGsVzAYXV",(0x85)) .. QUq("bttsDqGVeezq",(0x85)) .. QUq("bXDzfXXqVzfq",(0x85)) .. QUq("WqtbtGXYDRVD",(0x85))),(avM("RWGbqfDRYbXAeeRXXsbzqXYG",(0x6))),(FCrQy("qfGYeWzARzesbWDbWeXRWAVAefbADc",(0x19)) .. FCrQy("cRbRzseRRRGtYfVDssVqWftWXtXeGV",(0x19))),(QUq("cXzWeDXezcRX",(0xe1)) .. QUq("bVzcetzsGcqR",(0xe1)) .. QUq("bAqWeqGGbsRW",(0xe1))),(xnl("fDffefVtfXqtYzWYzcYYYYGRqDqGXt",(0x53))),(QUq("tAfYGDVYWYXVWbYYtGfDVAAs",(0x57)) .. QUq("sVtfGfDYVRsYWGVztbVzWWAt",(0x57))),(gqN("qtqsReRcRDzXzYzDeAzRzDcXzXzq",(0xd7))),(avM("GGbbeeAzXbzeYGAzsefzDbDe",(0x40))),(gqN("DWAVXDWsADsVWesfAsVXtcAeVeADbf",(0xea)) .. gqN("DftDtWWstVAXWYXWssVztfszVDXXcD",(0xea))),(waeq("VXVWWfYtYRYVYVetzGRXRRRVRbRs",(0x58))),(avM("tRfbWWDfbWbcqzzXVfsDGRsR",(0x23))),(QUq("esAWWVRffGcRctVXqXRqYRbbzcezzcbVRsXfscqWGtGDzz",(0xbe)) .. QUq("eVWRDbYDRGVzRzqDWszVqeYzcRccRebzzfqbGcGzcVsY",(0xbe))),(xnl("cGcXzqzWbqqbGGXGXGsWsWtR",(0xb8))),(QUq("fAVqWGVtYsYzRX",(0x80))),(xnl("AfDzqGWGeDcfeGYsbtceqeXb",(0x58))),(gqN("stAttetXtXtD",(0x95)) .. gqN("AAtAsVtbtsAG",(0x95)) .. gqN("XRtVAVAf",(0x95))),(waeq("qfcWczcszezttfXWse",(0xab)) .. waeq("qfzqcDzsszztbXzAtW",(0xab))),(FCrQy("eW",(0xbc))),(QUq("cscXzAzeXcXV",(0x27))),(FCrQy("GfbbYeeccYqDRWfqDWDbARVq",(0x9a))),(waeq("qYbebDqVbVsfYczqXcXWbYtzsb",(0x11))),(xnl("AfDzqGWGeDcfWseAbtefqqXc",(0x58))),(gqN("ftDVftDXDAWeWfWz",(0x27))),(QUq("zXcYYYcAqteXXRXtRXGXbqcR",(0xd2))),(FCrQy("qsqYRszRYccfGDbRXWXDtVADVDWsDGWXVWVfRcYAqAqcRzceYXztbcsVXYXcAAAWfADqXtfWWWeYeeYfqsRYzXGf",(0x94)) .. FCrQy("qeqVqYbGcAbWbcRfAztWtVtVtWfYXXtbtVDRqRezqARYRzefcXGDGAfGeGccGqRVRqRecRqGYfzcGtcqGbbseD",(0x94))),(avM("YRVRszYbXbbY",(0xc1))),(avM("GAeRcqcAXVqRfADVWzWsqVbc",(0x15))),(QUq("eVWXqXqqYVcfVzAWsfDfWYAe",(0x61)) .. QUq("RtDWARGtfAtWsYVWDbstqbGG",(0x61)) .. QUq("ReRXRfcbceqWzAzbzsbYbb",(0x61))),(waeq("esccGDRGbAscWAVWWz",(0xf9)) .. waeq("DffbVGfGVzWbVsWYWz",(0xf9))),(avM("YsqbXADbqDVVseGtDzcVVbzX",(0xe9))),(xnl("RceXGDqYqesXqDccAbGbsADD",(0xf))),(xnl("YYYeYDeXeD",(0x3e))),(FCrQy("eXzqcRqDcXqtcAYzRzbWDVDX",(0xf6))),(avM("ezVGGzfWeAWfVsARRebq",(0x12)) .. avM("XYtqeGXAWftDbVsGYYAG",(0x12)) .. avM("cXcVbftsWsWAYWRRszRz",(0x12)) .. avM("zVbDtRsebGVcDAesVV",(0x12))),(FCrQy("ze",(0xc9))),(avM("cWVfVfYAcczqzefeAsWWYXRW",(0x8e))),(FCrQy("AVDtAcfbtXAWVWzccVYGbscG",(0x9b))),(avM("AWeeezWGtctWYsRfzsVRtRWq",(0x72))),(waeq("eqcccWRezeXYVGqbbGGRcqXXGs",(0xf4))),(waeq("bqActYGqfYAVXcAefRXVWDYY",(0x46))),(FCrQy("GtqbYXsf",(0x53)) .. FCrQy("eGRcbYDz",(0x53)) .. FCrQy("YDGGYDWz",(0x53)) .. FCrQy("GtYWezsV",(0x53)) .. FCrQy("qWez",(0x53))),(xnl("eAWYWzWz",(0x27)) .. xnl("VqVqVGWD",(0x27)) .. xnl("fzVtRfYR",(0x27)) .. xnl("eAWYWzWz",(0x27))),(FCrQy("qeGYYXcXYceVbq",(0x1e)) .. FCrQy("zDGezWeYqqGbYW",(0x1e)) .. FCrQy("zsRRRGqfcbqqYe",(0x1e))),(xnl("GXGXXYGf",(0xdd))),(xnl("VVWbWRYWYYecYe",(0x46))),(QUq("tRAbAVDYAtDXDDWzfXVzWzVfWtYYqq",(0x82))),(gqN("RWccGeRcYVYqzfqWetcXqXeRcqRWRz",(0x99))),(avM("ezAqWGbDcDcfVARGVqAqeeDstfzXXW",(0x2e))),(FCrQy("AtfqWXfYAe",(0x96)) .. FCrQy("WctAWXXWDf",(0x96)) .. FCrQy("fbVGtztesq",(0x96)) .. FCrQy("AsDqDG",(0x96))),(FCrQy("WRXGzDesbqcDRDqbYGczYeqqsVVRVc",(0xdb))),(gqN("WDszAXWGAAtzVfXWtteXbXcReqGWGz",(0x71))),(gqN("WYXctbVXAtsfVeXAzbeDbDcVeGbqbs",(0xf3))),(xnl("XXfXAesRWY",(0xec)) .. xnl("DDtDtzVAXA",(0xec)) .. xnl("tRXcVYttsz",(0xec)) .. xnl("GVXVWY",(0xec))),(waeq("tzYqVfAbeAVVDzRzYDfRRtYXVqcecf",(0x88))),(QUq("RqRqfeYRqYVcRtcWWAcbqAYWzAzYRc",(0xee))),(xnl("feVecqRRYcbYRtezGsRRRbsGGGzbAq",(0x2d))),(gqN("WXAAXWVYAVtbebGYcseDbs",(0x76)) .. gqN("scVXXYtWVqszczeVGcGY",(0x76))),(FCrQy("YVzGGqRbYWeRGVYcRssqWqVetXDDAb",(0x9))),(gqN("RRGRRAzVYYqfzGRzYccVqReXczeeeW",(0x9c))),(avM("AsfeWefq",(0x72)) .. avM("RVWGAeYz",(0x72)) .. avM("AfYeczYc",(0x72)) .. avM("bseRzRWq",(0x72)) .. avM("cqcz",(0x72))),(FCrQy("DqtfADesbtGqqRcYezzGqGRfbDWYVt",(0xcd))),(QUq("zWzWYfqVbDRYbbXAqGGXXGcDtGszzf",(0xb2))),(xnl("bfGffWAVtYWDDbAeezWeWRqYYsVYcA",(0x91))),(gqN("zzeRRGcWRcRcGAeeqYGRYbqcbsYzYq",(0x26))),(avM("tfefAYzR",(0xc3)) .. avM("zXWXWqtz",(0xc3)) .. avM("GseVRGsG",(0xc3)) .. avM("tfYfqYcR",(0xc3)) .. avM("ReWc",(0xc3))),(QUq("zGzGYzqbbceXzVXqRWXetRcYXWttzs",(0xba))),(xnl("GAXAVfDDtVYtfcAWRqWzYzqWYVVfzt",(0x83))),(avM("XGGGDeDcebceszzGXeebscReqccbGe",(0xe0))),(gqN("tztfXRfWszAe",(0xde)) .. gqN("tsseXbfRAVss",(0xde)) .. gqN("tGtsXefRAXAc",(0xde))),(FCrQy("sVVRWbAGDYXWDVscAsVqbqzeqXzDcb",(0x79))),(waeq("DDYceAfAeqRtVAcAqRWXzYRVYsbGGq",(0xae))),(waeq("tGYYfAAGRcRcDsRseYfbRVYDVGczze",(0x8c))),(xnl("zGGqtszYXtDz",(0x1a)) .. xnl("qczctAGDzWDz",(0x1a)) .. xnl("bAcftsGqzVDR",(0x1a)) .. xnl("zYbYDR",(0x1a))),(waeq("qYsebzcRGeGbzYAYsGzfAzsqbVDDfX",(0x13))),(waeq("YDccbGeDcVXqRAXAGRqXsYbVcstGAq",(0xee))),(gqN("GWqseqGsYb",(0x31)) .. gqN("qYGRYzYsbA",(0x31)) .. gqN("eYqWGqYzqz",(0x31)) .. gqN("GWeAee",(0x31))),(waeq("AsVWWRDGeXRefXqXeWVzqfeAWbzcbY",(0x9b))),(FCrQy("YGcAczRResYbczesRVsVWXVcAGDsAf",(0x4))),(xnl("GtXtXAGs",(0xc7))),(xnl("fsVqVeVY",(0x6e))),(waeq("AcsbtR",(0x2))),(avM("YXeffYVG",(0xbc))),(QUq("qRqscAbf",(0x45))),(avM("DzeXGVAe",(0x7b))),(avM("eezXAqfXGzbDRbsf",(0x57))),(avM("YqbefWefzs",(0x92))),(avM("tGAcVqRebWefVs",(0x2))),(waeq("fbtVAADDDcDXfqff",(0x1a))),(QUq("fzfWVeWAWbYeYqqG",(0x80))),(waeq("Af",(0xe8))),(gqN("DWDWtefbtq",(0xb4))),(QUq("bYbbGqbWXsXcXWseDz",(0xf2))),(FCrQy("qXYRqbqWRccDcRGeGW",(0x79))),(waeq("qceVeARG",(0x79))),(avM("RGYe",(0xcd))),(waeq("zfcGcczYXG",(0xa2))),(avM("AGfs",(0x5))),(xnl("qfGsXsXtGX",(0xc8))),(gqN("DsVAVAeRefYfeWeDeV",(0xba))),(QUq("bRbXGzGeXAXbsesqDG",(0xf0))),(QUq("zqztzbqqqzqecGcYcGbYzYbfbc",(0x22))),(waeq("VbWAVtYbWsWVeeYGeGRezYbYbz",(0x54))),(avM("VYVcXsGDteVbzsGDseVG",(0x3c))),(FCrQy("DDVYYGYRYsRVqRztzbbf",(0x64))),(FCrQy("cYeRRqssVzfWARDbAX",(0x4d))),(gqN("XX",(0x86))),(QUq("zbzbYcqzbqeGzfXRRV",(0xe5))),(gqN("DGfDDsfA",(0x25))),(QUq("YWYWAfVVeDfYebqAVGRtcWWAzWbWYf",(0x2))),(avM("zVWDWfctbAVA",(0x31)) .. avM("AYbcARXbDqDD",(0x31)) .. avM("sYGcAeDcDqzz",(0x31)) .. avM("bqtcDqGz",(0x31))),(QUq("AfAfbAsDDtGVDcVsszfsWctXYRVqAW",(0x54))),(waeq("fbYqqRVzcbcGWqcbqcDXsAADfGecztGcRqXGbqRAbqsXccXYsAzRtGXsbRDRtsbWDG",(0xb7)) .. waeq("YYfAqsczVtczRWWXcWqsYGbbGbfDtWfzfbRezssRqtbfGGcbGDXzzzXqDYzfszDf",(0xb7))),(xnl("RtzVsqGbctAY",(0x2d)) .. xnl("RWcfsGbXcstW",(0x2d)) .. xnl("RecYsbbtctAR",(0x2d)) .. xnl("WVeqeXRbYRVt",(0x2d)) .. xnl("RbqV",(0x2d))),(QUq("GXYbVGDz",(0x4b))),(waeq("tbVGeXRAWzzzqDYRztqXfXAcAVVGRGGzbVqbbqsRcztbtGzqXb",(0xc2)) .. waeq("YVVzcXcbWzztqDYYbAcAeqGqbReWcWzcqRbqsqceGYtsczGfAR",(0xc2)) .. waeq("VeeceVWeeAcRWVzfbfYVbtzVefGfbcRtXRbYqDbfsfcttzte",(0xc2))),(gqN("feXAAtDDADXfDGXWsRWWtcARWbseXq",(0x64)) .. gqN("feAAXbDDADsVDGXqAcWWXcAVWbssAc",(0x64)) .. gqN("fAXftRDVsWsGDtsXAbWDsDAAWzsbsc",(0x64)) .. gqN("fRXtAcDVtYszDGseXqWDsDAAWGssAe",(0x64))),(FCrQy("XeVffVfttcXAWYXebDYtbXct",(0x8e))),(QUq("zzfcVWtqVRYsAteVWeDz",(0x44))),(FCrQy("We",(0x14))),(QUq("esVfDe",(0x48))),(FCrQy("VeAfGXYWbfGVRXYDReAs",(0xe4))),(waeq("RqbcsztXGq",(0x3f)) .. waeq("XAAAbXDqtX",(0x3f)) .. waeq("zDActzbfDf",(0x3f)) .. waeq("sAbcsYAb",(0x3f))),(gqN("GWGeGqGYGA",(0xf0))),(waeq("btfcAXGtDYfDXzAXVYszfc",(0x4c)) .. waeq("tDGYfYAGGffzAqXVVDWX",(0x4c))),(xnl("zeszWbWbWDWAeeWffccfcVAzGGbWDWXAAAVf",(0xf2)) .. xnl("qYeRbVqXRqXGcWbRtzzVXtDestXYfsscAq",(0xf2))),(avM("sRDGzAbqWtbsqbYARG",(0xb6)) .. avM("feVbGAsYVstsWcVsDG",(0xb6)) .. avM("escRtftGAeqAXGcA",(0xb6))),(QUq("tGsGzftGDWGetDtVXG",(0x8c))),(waeq("AGVteRDGYbezfsqsRYVbqVeDWGzzbe",(0x9c))),(waeq("DqDqDAfRDW",(0x22))),(xnl("zqXtzzqAtzbtbXDeXeGRfX",(0x4)) .. xnl("RGqGssGXztAbXYbADWsV",(0x4))),(xnl("fWecWRVtqefXeccA",(0x92)) .. xnl("YVfGDDRXVbfcceeA",(0x92)) .. xnl("AYVGeDWqfqqAVVYD",(0x92)) .. xnl("AtebVYDARWfGWbcD",(0x92)) .. xnl("DWfWceRY",(0x92))),(QUq("GtfGDsXWDVWftGYbVRAfVtRbfY",(0x42)) .. QUq("WfWzYWYtezeGcAGqebYGDeWfRf",(0x42))),(xnl("XGXDXVtYstsqtVDzADtb",(0x93))),(FCrQy("zYeWRsbAYsfcXVDqVs",(0x3d))),(QUq("bAbqqDXetAze",(0xbf)) .. QUq("zAXsqfXqtXzc",(0xbf)) .. QUq("bcbbqWtbtbzc",(0xbf)) .. QUq("GRXcqAGYXAzR",(0xbf))),(gqN("feDGDsDtDf",(0x25))),(avM("VWDYcfeGDfWRbADb",(0x57)) .. avM("esDbqfeReXAqRWRR",(0x57)) .. avM("qfsbsADbVtXctAzY",(0x57))),(avM("DRARDGfYbftXffXWRfAteAWV",(0x6f))),(xnl("fXYqqW",(0xa7))),(gqN("Rf",(0xfd))),(FCrQy("tDstWGDfAeDXsbfc",(0x66)) .. FCrQy("YqfYsGVWWXtqXqXD",(0x66)) .. FCrQy("bqDqWVXqDDWzfAXV",(0x66)) .. FCrQy("YWstDXWeAWfWsb",(0x66))),(FCrQy("XeAftffXDz",(0x10))),(waeq("fRetcRVeeGcbWeRfzcWWbRzW",(0xb4))),(gqN("VAAfbcDAfG",(0x7c))),(xnl("bseYqqXzcXcXtYzRzcAAsbsWfbsftWWeqc",(0xe3)) .. xnl("qWReGfcGqRsbzzGfAYbVsfDWtfAbVttAsV",(0xe3))),(FCrQy("YR",(0x78))),(QUq("qscXWezRqGYGbXczeAXXbDqY",(0xe2))),(FCrQy("YAbAzY",(0xe))),(xnl("tA",(0x7b))),(QUq("GXGWzAttDGGqAYfGXXzc",(0x84)) .. QUq("cWsctWbqAfsVGtftAeXz",(0x84)) .. QUq("tAzGssDqbsAVtqXRAGff",(0x84)) .. QUq("GWAGzVDqsRGYtDtWXzDD",(0x84)) .. QUq("tYXbbbtsDVGtDfAYsY",(0x84))),(QUq("fzVcVsVfWs",(0x9c))),(avM("bcGVWebfsGDstztfeeGVWcqs",(0x58))),(FCrQy("WbfbDsWf",(0x33))),(gqN("esRsRbRRbctcXYAVfVtsXX",(0x56))),(avM("zsqzVeXV",(0x4))),(QUq("eWReWzDcXYXbsXts",(0xf8))),(QUq("AtAtVc",(0xc2))),(FCrQy("WqVeVsztXzfGDR",(0x51))),(QUq("qbcYqWGe",(0x3d))),(avM("DDRqqGeXGDYtbtqt",(0x61))),(FCrQy("DzeGYzqY",(0x6f))),(gqN("ztGXGtGWqYVzstAt",(0x70))),(waeq("WRfqVbVG",(0x41))),(waeq("DztbAsAtYDcAGVXq",(0x14))),(FCrQy("DReXYVqGRW",(0x71))),(QUq("qtbzYffAtYsDtGtAfA",(0xda))),(gqN("cteXqbGDqXYsGcqcYqbWRzYfstDqDR",(0x2d))),(avM("WRtzYAGecszsYccAsG",(0x36)) .. avM("sqVGfAVeYAtsAGcXAG",(0x36)) .. avM("sqYbWAcYRtbssccXXG",(0x36)) .. avM("sqVGfAeeGtbsWGttsG",(0x36)) .. avM("VqqsGsVbftAG",(0x36))),(avM("RstsXeRGefcfARzeRtqDsz",(0x34)) .. avM("efWYRecAsWbzAGWXfsbR",(0x34))),(QUq("zAqqGGsDcXtDADztDbAGGeAzfWXzWYVAsfVffqAqWbeADGYsYRfftXsXAbzczXYz",(0xd)) .. QUq("sYbcqXtbtzzGAWXWbtfqfqXeDzAfsqfqWttAYWVRAbYceWfqRfYVVtRscfWVqc",(0xd))),(xnl("zRVtfDqqVqVXcfYcqGbX",(0x74)) .. xnl("ReVfDfqzVXYbzYseAYfz",(0x74)) .. xnl("ADRYWfVqqDWGebzbYbqW",(0x74)) .. xnl("fDDtRsfRVRccRqYzbeRA",(0x74)) .. xnl("bGbDsbbffGVAcVRYYVbs",(0x74))),(QUq("RqDbAGGetfffXzVRfcstfsYXAReeVfDXWzqefA",(0x37)) .. QUq("ADXAbstztXGVAAAfsbWbDfteqRRtccqWctcDXY",(0x37))),(avM("GYDsVsfGczqfbAGeYeGWsftGGqWsAXccYzcfGszezeAVcfecYRssYsAGVzDWWAeeRqzWYf",(0x9c)) .. avM("DVeAReDqqDefzcDRzscsWGtzbVfAseGqDWDfVbRYqsqXfcezRWcXVefqWDAfzGtYXsAX",(0x9c))),(waeq("cbGbtezqtAsDbcAVDzGRtADe",(0x27)) .. waeq("czsctDzzAzsDbRAtsXGqDeAt",(0x27)) .. waeq("czsVXXzctAXbztsRDGGqtbAY",(0x27)) .. waeq("cqtsXAzzAzsDbcAqAzGRtRDX",(0x27)) .. waeq("cbtXXzzzAetzbcDctAGeDstG",(0x27))),(gqN("cWRbRfGtRGqsGeRbqDbVqReebzVAfc",(0x2b))),(xnl("ffWcRsbV",(0xa9)) .. xnl("eGVcDWqq",(0xa9)) .. xnl("AtRcVeYA",(0xa9)) .. xnl("DfVtRtWX",(0xa9)) .. xnl("DzWVqR",(0xa9))),(FCrQy("qXGbqezXecRzbeDqVXcR",(0x1b))),(xnl("qsRRXeqRbbsAbtXeAbWA",(0x1c)) .. xnl("RWzsXszbcetzGebbDR",(0x1c))),(waeq("WtqRbGeqGXzteVXsbsRWXGXeqWsztG",(0xe5))),(FCrQy("zecfGfbXsz",(0xc0))),(xnl("tDAcAYDfAVfRAW",(0x88))),(xnl("XDsXsfXf",(0xb6)) .. xnl("sXsYtYXc",(0xb6)) .. xnl("XAtqsAtR",(0xb6)) .. xnl("XDszGfAq",(0xb6)) .. xnl("sstqsAtb",(0xb6))),(gqN("YceeYXYDesecYeezbcGc",(0xc3)) .. gqN("zsYGezezeVeRebYcRfGc",(0xc3)) .. gqN("YbeRYResYqYcYXYcRfGc",(0xc3)) .. gqN("YzYqeeeWYeYAYeeRYeqb",(0xc3)) .. gqN("eGeteVcqYVYqeG",(0xc3))),(QUq("RVeXVGceRXWtqbbbYVbczARz",(0xed))),(gqN("etYcYqYsYfeG",(0xc4))),(QUq("WeYzWfYcebescXRWRWqWcYqDczzfGz",(0x33))),(avM("VbcRsesDVseGszYYcWfs",(0x23))),(gqN("bDcXGsGqGcGDGzbGGX",(0xec))),(waeq("ccXbsAzeAzsebesADYGRtWfe",(0x26))),(xnl("cAGeARbXseDWtqXqVAAGDsYz",(0xd9))),(waeq("GXfWftXXVDDXsXfRWGtsVbYX",(0x5d))),(xnl("fXWVqWWzeVzDqYeYGXqbqzsq",(0x4c))),(xnl("YbRDbfRqcDXtzVqVtbXbXADY",(0x1e))),(gqN("DfsfXbDssGtsWWtGXYVttess",(0xe9))),(xnl("ffYqccWtRqbeqzezGfRGzssG",(0x47))),(FCrQy("qXzsRzcRecRRbcDcWAAsVRfR",(0x21))),(waeq("cXGzXVzctXXfbcsVDqGzARfc",(0x29))),(FCrQy("DAXbtWVfGezsqAzccfzeqqYX",(0xc6))),(FCrQy("WVtRbGesbfbzRWqXqsczYWeD",(0xda))),(gqN("YszWcqYfbAbfqszDzWqzcszX",(0x87))),(QUq("VfWYttYVesDYWtRtfRRcqzVG",(0x29))),(avM("qbVRVsYADGWzsDzAceRYzDXf",(0xc))),(QUq("YeYcAVRRRffcYVqVVbqqRRWD",(0x15))),(avM("fbftssqqYGcfVDVqteDtcVfz",(0xb4))),(waeq("sfDtVqtsWfVRAARYReDseARc",(0x7e))),(waeq("YAGbzeetXRzARsXDbeqsXWte",(0xee))),(xnl("WteYbtcbeWXbcccftqGqzRAt",(0x22))),(waeq("VqqbeWWccDqYYqbbqAeqbsGA",(0xc8))),(FCrQy("AbfAtsDDssXbVAbRcRqDcfcY",(0xa2))),(avM("tDqXRzYDeGeGXXczsscXqYzA",(0x3a))),(waeq("RezRzqRVssbtqAGfGRcDAGsR",(0x2))),(QUq("AzVssXVWVAtDVAesDRYYeYfs",(0x39))),(FCrQy("WRXssYeDbVbXRcbARAcRRqRR",(0xd7))),(QUq("efeXWzcXqDYzqDbqeAGGGzRW",(0xe0))),(avM("DssWcAVWzVqbeRXYYzGztceY",(0x61))),(gqN("zsYceWzARseccfezqbccqqYAGVRYeq",(0xa0))),(avM("RVbqezWcccGWAXAfqsfYceYq",(0x92))),(QUq("VtfctqWfVcAbWRRRDtYVYDVY",(0x31))),(xnl("XqtsVttYDsYGfAAARqfzfcqW",(0xa1))),(xnl("eVccXzqAbctRGbzbAVGDGAfs",(0x6))),(gqN("XffDfAXsfGVsAWVGDYttVefs",(0xc9))),(QUq("sbXYcWtssYbRsVDVGbDqARXD",(0x85))),(avM("qtzVXAYWzDAbqRWRqzscGbfY",(0x51))),(waeq("VeqRcRWezzqeYeqAbYeRcWGe",(0xc6))),(QUq("eYWtDsRqYtfDeeqXWYqbRsYX",(0xb))),(avM("cVDDWfcszGeqtYzeXssVetAW",(0x3e))),(xnl("VfWtzYWDYebtcYRYXXcRzAte",(0x3c))),(waeq("WcRDqtYRbbcRecGsGtRRGcGf",(0xd7))),(waeq("RGXeGDqbstGbcXtftVzbtXAe",(0xb))),(gqN("AWVVVftGDzWAtqDbDsfAtqtR",(0xd2))),(QUq("cDcWYsbfGXeWzsXsqeGVbfcG",(0xca))),(avM("DtczcAWbVWzVbRYtzzYfAcRX",(0x49))),(gqN("csecYWcAqsRcGWeRefGGeGeV",(0xa8))),(avM("sAbzYAezRWsVYRGtRzqVAztX",(0x29))),(FCrQy("qbcYYsczYqYVbRWefRAXDcDD",(0x1f))),(FCrQy("qVzeYtzGqGRqbVWzfbXcDYDY",(0x1b))),(FCrQy("qtzGzfzYRfeRbGebfVXYfsDD",(0x16))),(gqN("beqVeqsGWzDAseWYVWXcWefs",(0x3a))),(QUq("bzsbqGbsXYctXzDYbesRsfGX",(0x9b))),(waeq("VqRbRRWYzqqeWVcszsYVbAcq",(0xc5))),(QUq("fqDVtAWVWRAAWsRsfeRWcYVz",(0x2a))),(gqN("qGcGcAqfcAGbRzbRzVRGGteq",(0x8f))),(avM("efsRGzccDbDWGXsWcsDYYRcq",(0x32))),(avM("GeRXeqXVcADzXDXcDGzXzczsGAqYtA",(0xa))),(QUq("tVtstXfD",(0xd4)) .. QUq("tAtftVAb",(0xd4)) .. QUq("sAtGtVfR",(0xd4)) .. QUq("sAtcADfc",(0xd4))),(gqN("YRRVzRzWzfcG",(0xdc))),(gqN("eVRtqtqe",(0xd7))),(gqN("XGfsftfDfzDGWqDRfXDR",(0x9d))),(FCrQy("fceqYzqXYDRfzAzAbWGDbYsfXstV",(0x6f))),(gqN("VDXXscVbztce",(0x79))),(FCrQy("VtzRGtqqcGGqzeeGYYbAeD",(0xf0)) .. FCrQy("tXeYbRGARbGDYscRqcYebb",(0xf0)) .. FCrQy("XtbzYGbGcRRseAeYGfRzYf",(0xf0)) .. FCrQy("VGbzbbqVcXcDzDYXYW",(0xf0))),(xnl("GVGtXAsftX",(0xc3)) .. xnl("GzcbXGsGsA",(0xc3)) .. xnl("GfGtXVXVtD",(0xc3)) .. xnl("GVXXXAsWsz",(0xc3))),(gqN("ccGDbAbR",(0xf8)) .. gqN("bRbbbWbG",(0xf8)) .. gqN("zVbbbsGG",(0xf8)) .. gqN("zDbXGcGG",(0xf8))),(QUq("cszfbzbcbXsX",(0x1a))),(xnl("qWceqX",(0x5))),(FCrQy("RcsbfWVRtDAGsXDqsVAqeAbzbAXA",(0x73)) .. FCrQy("zWscWAfDtVXzXADeAqAAezcccbVD",(0x73))),(QUq("sWtetRttAVAsAXVD",(0xc4)) .. QUq("XWsXAYDXtAAGAVVR",(0xc4))),(waeq("YAVGVWWDYYWX",(0x4d))),(QUq("VeVWYX",(0xaa))),(avM("zscVGz",(0xe4))),(waeq("WqzAzW",(0xd2))),(xnl("fRVXcReVWGzVRseRGszzzVse",(0x4a))),(gqN("VWVsWGVeWAVeVWWc",(0x30))),(gqN("zYYAeccDReYD",(0xa4)) .. gqN("zqqXeGcfqfRf",(0xa4)) .. gqN("zfqeRGcfRqYD",(0xa4))),(xnl("sVDcYzAAVcRRWbfbqVWXeezG",(0x86))),(QUq("XGtGbcDfDAGbfffGXfDeWXte",(0x70))),(waeq("eGcGzWRGGVzsqztYGGcb",(0xfa)) .. waeq("GsGtRYXeXWqRXebfcess",(0xfa)) .. waeq("GReDzbGARfbtXDqAsfXR",(0xfa)) .. waeq("eXbVbzRzbAXzqGbGXY",(0xfa))),(gqN("bWYDqAssVsWesqfGfGXXftVX",(0xba))),(avM("WeRfYcss",(0x18)) .. avM("AcDsRctV",(0x18)) .. avM("sbbfseDV",(0x18)) .. avM("DeDfXzAs",(0x18)) .. avM("qGVD",(0x18))),(FCrQy("DGtWsDeDGtcsqqcVYqcAqzeA",(0xd0))),(waeq("YeqcqVeYcYbAefGzbb",(0xe2))),(avM("GDDYAWWWWcXfXRfGWAbqbsGsbccXsG",(0x36))),(FCrQy("XGXRAXtfse",(0x2)) .. FCrQy("sfXRAetYfW",(0x2)) .. FCrQy("ffsYtbtXDV",(0x2)) .. FCrQy("sAXWAqAt",(0x2))),(xnl("VWVWbeRzRqGDzGcDsz",(0x49)) .. xnl("VVYczVqteqGtcszfsR",(0x49))),(waeq("tDYGWeAsWVVWDbeAezftYAqfVGcGcVWbcYbYYRbsbs",(0x8d)) .. waeq("tXebeRADVfWfDXetqzfzceRzVsetRfWzzXRfYzzAbf",(0x8d))),(gqN("tfWRWYfXsAXRfWttsc",(0x5a))),(gqN("bWRRqssbVzffsRDsWbXRfbWf",(0x3a))),(xnl("fVDGRDzt",(0xa7)) .. xnl("eDfGYcqc",(0xa7)) .. xnl("DtRcYYfs",(0xa7)) .. xnl("DWWtqbfX",(0xa7))),(FCrQy("cDzsGWbRbD",(0xba))),(xnl("qfqYGDRVqbsb",(0x47))),(QUq("cbReXzGWqzbstYcssRXWzf",(0xb3)) .. QUq("zVGsRfXGbXccXbsAzXXW",(0xb3))),(xnl("XsXsstsVbAtDADADfcfcfG",(0x83))),(xnl("bAXefAAGsYWGDGfWeRDeDcRW",(0xb1))),(avM("AsWzWDzzYGtstcYsctqefA",(0x5a)) .. avM("cWqqGDzeRebXGqRfztDzXV",(0x5a)) .. avM("tsRRAAAceesftzzVsWcqqf",(0x5a))),(avM("bAzcVqGqDezsWVsXtW",(0xe))),(xnl("zXXWDcsctDVqAbsbWVAeDWes",(0xc6)) .. xnl("XGbYDGGRXVVeXcsbWDtqDReX",(0xc6)) .. xnl("GRGYDsbVttVeAbDcWAtGAfeG",(0xc6))),(QUq("VqVXVWWqYt",(0x8c))),(waeq("AseGYeDtYbYqftYGeVVzRWzR",(0x9c))),(avM("szzXtffeXeGsWfteDcssWfqefc",(0x4c))),(QUq("YeVttDWeVbDz",(0x4f))),(avM("DYcGftcYRzXAXfscRsYVtY",(0xdb))),(FCrQy("XVAftzDVDWVWVq",(0x14))),(gqN("AcsbXVXVAWtztRAXtftV",(0x8b))),(QUq("qXqqbXzecAzzXX",(0x2d))),(xnl("qbcARbztzbbVGzbfXsGe",(0xd9))),(FCrQy("btcsGeGbcAsG",(0xb9)) .. FCrQy("cfczGsGAbbss",(0xb9)) .. FCrQy("cfczGYGD",(0xb9))),(waeq("sssRsGtYtRVYWYWzAcAADVDbDt",(0xfd)) .. waeq("fqscsDtVtstAtGWbDbAWDbYsDG",(0xfd)) .. waeq("fYfGsbsfAYtXtDWzAbDsfRDbft",(0xfd)) .. waeq("ssDGtYtAsDtqAYARDzWe",(0xfd))),(FCrQy("cDbqsYXqttAWfYDYfD",(0xe5))),(gqN("cfGqGebGbb",(0xef))),(FCrQy("GzGsbzXtXR",(0xcd))),(avM("XbcAfeRcbAbDXcXXGWbY",(0xbb))),(gqN("DzWAWsWWWV",(0x33))),(FCrQy("qfYeqfqRct",(0x85))),(xnl("eVRbRDqRqVeAztcVbRqV",(0xfb))),(xnl("RzRGRfqtcqqVczcVqz",(0x3))),(gqN("VRVYefeV",(0xbc))),(FCrQy("fYVVeWez",(0x5a))),(avM("AzzDVGeV",(0x87))),(QUq("WGYeYcRX",(0x88))),(avM("cfVRsARY",(0xb9))),(QUq("cfzWbcbsse",(0x23))),(QUq("DzfRfXfDYW",(0xa3))),(gqN("btbXbzbb",(0x78))),(QUq("eeYfftWYVsWYYsWsebYf",(0x79)) .. QUq("eefcVsVqVGVWWRYDYczY",(0x79)) .. QUq("VGVGVDqzYzYVeGes",(0x79))),(xnl("XXsfGXtDtXDzAbDtAG",(0x90))),(QUq("qqRVeDRXqGzR",(0x59))),(gqN("qVYGYseDYGRf",(0xc7)) .. gqN("RRYReAeeRtqY",(0xc7)) .. gqN("YRYWYfeG",(0xc7))),(waeq("fYtstWtVDRAVAfDq",(0xf))),(gqN("zRsqsfXYsqXeXq",(0x7d))),(gqN("qbYWYeRcqWRzefqWRXRc",(0xcb))),(xnl("AsDtDGffVtVbWfVX",(0x64))),(waeq("DzAVDqDDDVYDeDReVeVXWVWbWbYReRYceXzcRYefRRRWRWqAccqtcbceXAzAzczAsVzVbzGAGqGqGWXWXesztYtq",(0x29)) .. waeq("WVAWDVDVftftVbeeWRVVWbWWWAWtqbeeYsYtbeesRzzsqtRAqeqAXscYcfXecsbYtYXWXsAbGfGRtVGDDWXsDR",(0x29))),(QUq("Wf",(0xcd))),(waeq("XsGfbWGXtzszsssAss",(0xd9))),(QUq("eeeGesRYRbbYqzqXzRbt",(0x3a))),(waeq("XXGDbVGGtVXbXR",(0xd8))),(FCrQy("AcAbAVDfVYWVWYVYec",(0x12))),(FCrQy("fGeqeeRXYfqGcezDGcbY",(0x6f))),(avM("eDVeAGcXYDzeDb",(0x7c))),(QUq("VzWqWfYzReYYYqefqz",(0x6f))),(xnl("cbzYzVbGGecGXRXWXzGf",(0xce))),(QUq("bXGXtDXeXcsVAb",(0xee))),(gqN("sDtztGAttzDWWfDRff",(0x98))),(xnl("YVRqWVRVRVqGcfcGcY",(0xa))),(xnl("sYtzXYAYAYAsDWDsDR",(0x88))),(waeq("WzffVWVtVDVXXYftVRXffRDV",(0x43))),(waeq("GfVqDzXWDRDfsADtWt",(0x61))),(gqN("ttAXsbfDXeXRfXsqAs",(0xdd))),(xnl("ActsYzAAVteV",(0xbe))),(QUq("qtqDqfczzszczqXG",(0x29))),(gqN("VcfDDADRDVWRWqWq",(0xa8))),(waeq("AbXVsAtDtctXAqAf",(0xfa))),(waeq("fGtWADDfDzDsfcfV",(0x1b))),(waeq("scVzfGtcVWYfAReYWtDqWWWD",(0x77))),(QUq("fzVqtqWAeeAAWGeXDWYzqAVz",(0x2e))),(xnl("VbYfzARbceGR",(0x69)) .. xnl("VXYtzsRtRYGz",(0x69)) .. xnl("eGeXzXRzeqGz",(0x69))),(xnl("AtDXfGfWfAWYYeff",(0x62))),(xnl("cAzsbXGYbDXesRbV",(0xd1))),(waeq("ftDqfqDYfsfefz",(0x26))),(FCrQy("bbzRGczVbzXesYAYtWft",(0xbe))),(FCrQy("eARccDzcbqbRbq",(0x9a))),(avM("VeeYzqVqAzXcebcb",(0xdf))),(xnl("ebRAYbqbqbqWzzcWcX",(0x2))),(FCrQy("bcGDGDzqzttD",(0xb5))),(waeq("GVzbbqGcbDGYGAXz",(0xc2))),(xnl("XtsAsXARXW",(0xae))),(gqN("sbAWtAttte",(0x16))),(gqN("VRWRVR",(0x2e))),(QUq("fcfzfXfDVeYsetez",(0x8e))),(FCrQy("DfVsYGYbRsqsRszAzf",(0x59))),(QUq("eVRDqbqVztcXcGztGc",(0x36))),(avM("qeDsDetXRq",(0xb8))),(FCrQy("beGsbVbVXeXYssts",(0xc9))),(QUq("GsGXXAXeAc",(0xfe))),(gqN("bRcRczcfbtGqzVGDGVbq",(0xe9))),(waeq("GDzzbAbcGe",(0xbe))),(waeq("RWebRDRWqRRt",(0x7f))),(FCrQy("bDGRbAss",(0xce))),(FCrQy("VRVXWfVR",(0x48)) .. FCrQy("DcWRWsVG",(0x48)) .. FCrQy("WXWRWWWG",(0x48)) .. FCrQy("WtWDVRWG",(0x48))),(FCrQy("DAsRWcVGVeXXDcDV",(0x4))),(avM("cefYGqRRezscfbcc",(0x3f))),(waeq("RfeeeXeDefRzRDqYRs",(0x71))),(xnl("VVYVYXecYWqRRXqV",(0x12)) .. xnl("eteGeWRtqbqAcqcV",(0x12))),(FCrQy("GRYVYVsDDYfD",(0x57))),(QUq("qtRfcX",(0x4b))),(FCrQy("qqcseqcXYVRzbWWsVqAGWzDq",(0x1e))),(gqN("eXGAcqeDGRbYYccVbYYbzDzfqWzRbG",(0xff))),(gqN("bzDfWVsYDVDVXGVAVGXfDzfs",(0x3e))),(avM("GWVWsfbsYGeqbqsqbseVbtVW",(0x7e))),(waeq("stWcWDtsVbYeAcRReXDcYtqY",(0x7b))),(avM("AWWWAfesXGtqeqVefsWfAsfW",(0xae))),(QUq("qVRcVtctbYWVcYqAeXbAzWRX",(0xe7))),(gqN("tzfefstGWDAY",(0xd8)) .. gqN("tsDeVRtzfbsY",(0xd8)) .. gqN("bctfWVDVtbtz",(0xd8)) .. gqN("WRtVVRWststz",(0xd8)) .. gqN("fqtDDsDXbs",(0xd8))),(FCrQy("zzscXttGAcAbDc",(0xed))),(QUq("RAqcqzRWqtcVbGzqzqGf",(0x29))),(gqN("YsRtqqReesRqqtqR",(0x50)) .. gqN("RXYtqqReRbRcRsRR",(0x50))),(xnl("fRVDVXWsWbVeeAeVeVqcqfcsRY",(0x1a))),(waeq("DDDXDb",(0xe))),(xnl("tWAzDRtV",(0x91))),(QUq("cWctGWzWbWGbGYXbsf",(0x8))),(gqN("czbXsqAfsGXqAzstXz",(0x7c))),(gqN("sttAAGAVAz",(0x90))),(FCrQy("AAAWAzXsXtfzffDeWsVf",(0xf5))),(QUq("fAVWVfWYWtRfRVRs",(0x7a))),(QUq("GsGtGfXeXbtVAWAt",(0xe9))),(avM("fWccYfcRztYR",(0x79)) .. avM("bVzcVfAecAeY",(0x79)) .. avM("zDAqeAXq",(0x79))),(gqN("DYVYVqeA",(0x3a))),(waeq("GfzzbRGqbAbWGtXc",(0xc1))),(gqN("eYeDYb",(0xd3))),(gqN("GcbcGsGqbzbWzfzV",(0xe6))),(gqN("qDzbbcRDzbce",(0x94))),(gqN("XsszXAsRtfAqAsADtY",(0x9))),(gqN("VbXDtRVRsDGA",(0xf7))),(FCrQy("ccYcRXsfWsDXAADesqDAXesb",(0x51))),(gqN("fXXGAGfqAAADDtXttbDzszsb",(0x5f))),(avM("zGqfqWtYteXtGVVz",(0x84)) .. avM("YGVXtsVsqzetssqe",(0x84)) .. avM("zbWfXWeqAeqAeVYz",(0x84)) .. avM("WszGXAtsXR",(0x84))),(xnl("tYAXVAstsAYX",(0xd8))),(QUq("tqbeDzAXGb",(0x9d)) .. QUq("ztDqDebDfq",(0x9d)) .. QUq("WseVRftYDY",(0x9d)) .. QUq("RcWVYD",(0x9d))),(gqN("WYsRAXVXsRXfVVAcsfetzDcD",(0xf2))),(avM("zGAWzVXeqAtzcVszGX",(0x9)) .. avM("tzVsbXtRzDzsXVcbtX",(0x9)) .. avM("RzGtqRXDGqXWbqYV",(0x9))),(avM("RDAtWzbWWbXGRAYzcszXcYYA",(0xba))),(QUq("RYRVqV",(0x74))),(QUq("DRDADGfADWfGVXWc",(0xc0))),(gqN("eYYYeXYe",(0x55))),(xnl("VWWeWe",(0x4c))),(avM("qfVXWeYYtfRf",(0x5c))),(FCrQy("cDYYezbeWYVDAcfqVAfRscse",(0x47))),(FCrQy("RzYzqRRR",(0x85))),(gqN("ttttAeAX",(0xd)) .. gqN("XDAYAzAf",(0xd)) .. gqN("AYAYAqtf",(0xd)) .. gqN("ARAVtVtf",(0xd))),(avM("AYzDAGcqsW",(0x25))),(xnl("eAReRVet",(0x25))),(avM("sfGbsfDeeGeAzeRtzsXzVAzG",(0x36))),(avM("zYfGGz",(0xee))),(xnl("fbfDVsfz",(0x6a))),(xnl("tDAcAYDfAVfRAW",(0x88))),(QUq("ctzqzccVzsbfXbGRGRsD",(0xa))),(xnl("DzDDfqVAWGWXYXYVWW",(0x4f))),(QUq("szDebRttfcGA",(0x98))),(QUq("WYVcteYVYDAb",(0x5c))),(waeq("RqbszVRVssGs",(0x4))),(QUq("fDAzsqYRVfttecfWDYRbRDfz",(0x3e))),(avM("sqzRRzcGeGWY",(0x51))),(gqN("Gtctcfcf",(0x65))),(avM("WXeVbseqqYDq",(0xb2))),(gqN("VDfcWqWtWbWt",(0x2c)) .. gqN("DfDzDDWcWGVe",(0x2c)) .. gqN("WcDYVDVW",(0x2c))),(xnl("bbGqGAXebWsbsRtbtWsf",(0xaf))),(QUq("XRXzXfsGAs",(0xeb))),(FCrQy("WGAVGqYszRzXRfYRYY",(0xdf))),(xnl("GtXGXWszXqtttbAtDqAe",(0x9b))),(gqN("cVGXbbbRbe",(0x71))),(FCrQy("YqRYcccDGsbeczXYXe",(0xa2))),(waeq("fGfqfeVsDXDcfXfcVY",(0x19))),(xnl("qXcfRXzDzXGzbbGtbG",(0xe0))),(gqN("bDzzczcDGA",(0x69))),(QUq("tAtAAAAqDqWY",(0xc5))),(waeq("qYceqDRYRGRWqXcq",(0x81))),(FCrQy("efGRbfcVbbbssWsW",(0xaa))),(waeq("bbqVcAzDzczXbqbf",(0xaa))),(xnl("VVWcYeVf",(0x52))),(QUq("fRftVVVsVXeD",(0x94)) .. QUq("DffsVYYcWsWA",(0x94)) .. QUq("fAVcWDec",(0x94))),(xnl("fWVGVqWXYsVz",(0x5a)) .. xnl("VcVXWeffWXYb",(0x5a)) .. xnl("WbWfWzVf",(0x5a))),(avM("WsVWXzAXVfzc",(0xc5))),(gqN("XWfYfXfDft",(0x9d))),(QUq("sWtetRttAVAsAXVD",(0xc4))),(FCrQy("qccqqecWRReqbzVtVsAcWYfq",(0x21))),(QUq("ssteAtAWAYDWVz",(0xc1))),(gqN("XYtVAztttGAYAc",(0x15))),(QUq("fRWeYGWReXWtYqeAqqRbRqRWzs",(0x59))),(gqN("DtVYVXVGfYeDYXYqqAeWqDYtee",(0x38))),(gqN("cYbtbVssttsb",(0x7b)) .. gqN("GcGGcWsqtXsb",(0x7b)) .. gqN("GWzcbsXssRAV",(0x7b)) .. gqN("bebfbWXWsWAA",(0x7b)) .. gqN("bWGYGc",(0x7b))),(FCrQy("RXYXqtRqbtcD",(0x84)) .. FCrQy("eDezeARsbXcD",(0x84)) .. FCrQy("eGqbqfqqzRGt",(0x84)) .. FCrQy("YbYXRYRRzbcc",(0x84)) .. FCrQy("efez",(0x84))),(xnl("zVbbzfbXXGGXGR",(0xd7))),(avM("YVYeAYWzbzcXttefXDcebqszVz",(0x7e))),(avM("eAqXRXXsRtWstscsYA",(0x90)) .. avM("GAWscXYsztRXzsWtXs",(0x90)) .. avM("tXcXsszAGssXAsqses",(0x90))),(xnl("cRqtzGbtbVzc",(0xe9)) .. xnl("cRqDbecAGsXY",(0xe9)) .. xnl("qXzRbGbzzDXG",(0xe9)) .. xnl("ctzbzXGYbVGb",(0xe9)) .. xnl("GsXe",(0xe9))),(QUq("XWsbtXtfARAeDcAVfcfA",(0xbe))),(gqN("GccRzsGVGAbcbY",(0xeb))),(FCrQy("VsfGDbVDVcYDcR",(0x33))),(xnl("bAAqAsDGAWDtDc",(0x89))),(xnl("GebRzD",(0xed))),(QUq("XqXXbbDztWGV",(0x95))),(QUq("XWsWtVtVttAeADDYfb",(0xbf))),(QUq("cVcbRqzqbtqGbsbVcDtAszbc",(0xaf))),(gqN("XfWzDfAXDXWeAqWVDYtzWzWt",(0xca))),(waeq("AWRtWcDWWfqVfVcqet",(0xa1))),(gqN("VqXDtWezzfGbeRGecsYfcAbzYccYGs",(0xfb))),(xnl("GYsqVzAesWWV",(0xde)) .. xnl("GRsDVbXfsGWV",(0xde)) .. xnl("GeGAVqszsGYR",(0xde)) .. xnl("bfsDVbAbsWWV",(0xde)) .. xnl("GqszVcAztAYY",(0xde))),(waeq("qeXGXzccsWtXzqAzsVbeAbtc",(0x16))),(FCrQy("qGGVqccAYeebbYWWVf",(0x1f)) .. FCrQy("qGGVqGcceXqXbYDWft",(0x1f)) .. FCrQy("qbzbqzczYGYfbeDcVb",(0x1f)) .. FCrQy("qczDqfcAeeqAbYfbff",(0x1f))),(FCrQy("WDAeXWezbWctRteGeqcYRcYc",(0xd8))),(QUq("eWfRqzqsVb",(0x2c)) .. QUq("DsYtYbVeYW",(0x2c)) .. QUq("ReeffzqVqV",(0x2c)) .. QUq("WcfeYcRsVb",(0x2c)) .. QUq("RcqzfWqf",(0x2c))),(gqN("cWqbesczRbqbGWeAeztWtctDtW",(0xa9))),(waeq("tXfGYsAGesecDbYs",(0x8a)) .. waeq("VftVfDYVAAeqYfDA",(0x8a)) .. waeq("WsYAARYbVDDYeRRf",(0x8a)) .. waeq("tsYRfAAsVtWtDbYA",(0x8a)) .. waeq("YDtDYteb",(0x8a))),(QUq("fXVsAteAYXDWqbRcVzRcqVWs",(0x18))),(gqN("sfWsffscDYffcXctcRAsfzfsAYDW",(0x41)) .. gqN("WqsXDXWsXAWADqczRDYWeWAbVtft",(0x41))),(FCrQy("sqVefAtXffAf",(0x7d))),(xnl("tYteVetVsDWVtzVceb",(0xc5))),(FCrQy("zfqbYVGzRbWVXzfDWtteXztb",(0x38))),(avM("YbAWRDcVecXzYXtfqVeYYR",(0x83)) .. avM("qsAWtsVYfzVVDttfAGYG",(0x83))),(avM("AsbfVsfRWeXq",(0x22))),(QUq("ssssGcAetfXb",(0x8a))),(gqN("ccRzeYGReseAbbqeRq",(0xae))),(waeq("cDGstRztAWDebXtAAGGXtbfX",(0x2c))),(avM("WtDAAAGfszGbYe",(0xa0)) .. avM("XbWGAeRGGGVezf",(0xa0)) .. avM("WefzbbYeXGAGDe",(0xa0)) .. avM("VzAesGfbbeDGzz",(0xa0)) .. avM("VbsGVeeG",(0xa0))),(xnl("YXqWGeeRqGXtqYGztccVzXAW",(0x1d))),(xnl("qXbWtecRbGAtsXXDfbszAXWR",(0xed))),(gqN("eqzVbYYzzzztYRGGbGqVbczt",(0x83))),(FCrQy("sfVzDGAR",(0x77)) .. FCrQy("WqDcXcVc",(0x77)) .. FCrQy("WWXsfAVA",(0x77)) .. FCrQy("sfWXfXAR",(0x77)) .. FCrQy("DXWA",(0x77))),(xnl("ecWXbGRWezGV",(0x5e))),(FCrQy("stftfGDRWzWcYV",(0x2a))),(gqN("WcDbDRDfWbDRfRVsfzWsDbWYWG",(0x25))),(avM("qzbeDsYDbsVYDsAfeesb",(0xd))),(xnl("etzWXVqXcRts",(0x33)) .. xnl("qVccXVqtzGts",(0x33)) .. xnl("eWzDsXcebAts",(0x33)) .. xnl("qGzcsYceqVts",(0x33)) .. xnl("qAGGAq",(0x33))),(waeq("bAAtfAGADeDqXGAffDsGffDf",(0x4d))),(QUq("btcXARXXzf",(0xb3)) .. QUq("ceXAXXzbAV",(0xb3)) .. QUq("bVXtzYteXV",(0xb3)) .. QUq("szcGttXbbe",(0xb3)) .. QUq("sbXszsDc",(0xb3))),(FCrQy("WqtWXcebbVGf",(0xd8))),(avM("XDDVWbGqGRfzzGfGXY",(0x11)) .. avM("YDfDfbbYtRRzAcfGXY",(0x11)) .. avM("sVYWebceqRVzDzRzXY",(0x11))),(FCrQy("fYXVsAWGXfzDYRzszV",(0xb9))),(gqN("ARVefVAcVtVDtVDtfRftAz",(0xd1)) .. gqN("fGAVfqfVtbWfDRtYVbtz",(0xd1))),(xnl("bbbVbtXGGXXDGs",(0xce))),(QUq("sWtXtstqtVDRfADGDGWe",(0xb5))),(avM("Gz",(0x3c))),(waeq("fXAYAfDVDbDt",(0x1c)) .. waeq("AGDefXDYDzDz",(0x1c)) .. waeq("fYDcAXAA",(0x1c))),(waeq("fcAttfDYftDVDRDz",(0x12))),(FCrQy("sGtGtXfsDzWeWXVY",(0x13))),(avM("RYffsARzVzGeDWcX",(0x93))),(avM("eYRAfGGqGffGXqbV",(0xb5))),(waeq("YWWzVXWAezYsWfYY",(0x4d))),(avM("btGWqzRXGffc",(0xa5))),(xnl("sYtqsWAGDXAV",(0x9e))),(avM("eWtRqzzGtzVWqXXDtsXeAqAq",(0xc2))),(QUq("RGcsWGcWqeYWccGDRq",(0xf0)) .. QUq("beGzbtGDtcfqcczqRq",(0xf0)) .. QUq("eWRWYYqRcqezVesY",(0xf0))),(xnl("cDqDXWqbcXtfXcXzDzsRXYVR",(0xfc))),(avM("XRsAtDAzeAADsc",(0x5)) .. avM("qcsWXWzYAVsVtR",(0x5)) .. avM("ctbzVcXYettAbY",(0x5)) .. avM("bDYbfqAf",(0x5))),(QUq("setWbbtWfRGDfAAqsRfVVDtR",(0x6d))),(xnl("XWVssztRYYtAVDeVWRWWqs",(0xa6)) .. xnl("AbAGWGDcARecDqWARDWY",(0xa6))),(xnl("eVqAbWReqcXAqfqGtsGfbfDYbGGsfV",(0x1))),(avM("stAVRDzfzARAft",(0xa1)) .. avM("DbfezqezVcAzDY",(0xa1)) .. avM("tAXXWseVfGWz",(0xa1))),(xnl("ffAfRzVRWeceezYzzXWWeeGb",(0x69))),(gqN("YRRVqYRqze",(0xd9)) .. gqN("qRbGtRfsXY",(0xd9)) .. gqN("tfVqWVtXsD",(0xd9)) .. gqN("fbtWDfWq",(0xd9))),(gqN("RRcYbVRcqceqzWYtYscGYqqX",(0x99))),(QUq("GGXDsesVsetbtbAtAb",(0xd6))),(gqN("GGqRqebWRAeYsbfzDbsRDWDe",(0xb6))),(FCrQy("sAVeWqtsAzstDRtGAYebzVGz",(0x7f))),(waeq("DGWcWffzeqqbVqzeqGWbRbqW",(0xaa))),(waeq("VzeXzYWqcW",(0xc7)) .. waeq("czVsebeWWG",(0xc7)) .. waeq("eDqWVVeVcD",(0xc7)) .. waeq("VbRqqf",(0xc7))),(waeq("YWzYGzRYGfzDRfztbqqAGssD",(0xf2)) .. waeq("eeqVbfRYXeXRRfXcsRqtXAXA",(0xf2))),(FCrQy("VsDYWVVAVYYtRDRAqX",(0x39))),(QUq("cXcqGXzXbXbWbsGWsb",(0xf)))}
local function _ie9(_gqb,Lz,...)
local _Yr={}
local _GUa=0
local Yp={...}
local _EhU=1
while _EhU<=#_gqb do
local jm2=_gqb[_EhU]
if jm2==7 then _EhU=_EhU+1 _GUa=_GUa+1 _Yr[_GUa]=Lz[_gqb[_EhU]]
elseif jm2==11 then _EhU=_EhU+1 _GUa=_GUa+1 _Yr[_GUa]=Yp[_gqb[_EhU]]
elseif jm2==5 then _GUa=_GUa-1 _Yr[_GUa]=_Yr[_GUa]+_Yr[_GUa+1]
elseif jm2==1 then _GUa=_GUa-1 _Yr[_GUa]=_Yr[_GUa]-_Yr[_GUa+1]
elseif jm2==14 then _GUa=_GUa-1 _Yr[_GUa]=_Yr[_GUa]*_Yr[_GUa+1]
elseif jm2==4 then _GUa=_GUa-1 _Yr[_GUa]=_Yr[_GUa]/_Yr[_GUa+1]
elseif jm2==17 then _GUa=_GUa-1 _Yr[_GUa]=_Yr[_GUa]%_Yr[_GUa+1]
elseif jm2==12 then _GUa=_GUa-1 _Yr[_GUa]=_Yr[_GUa]//_Yr[_GUa+1]
elseif jm2==9 then _GUa=_GUa-1 _Yr[_GUa]=_Yr[_GUa]^_Yr[_GUa+1]
elseif jm2==15 then _GUa=_GUa-1 _Yr[_GUa]=_Yr[_GUa].._Yr[_GUa+1]
elseif jm2==16 then _GUa=_GUa-1 _Yr[_GUa]=_Yr[_GUa]==_Yr[_GUa+1]
elseif jm2==10 then _GUa=_GUa-1 _Yr[_GUa]=_Yr[_GUa]~=_Yr[_GUa+1]
elseif jm2==6 then _GUa=_GUa-1 _Yr[_GUa]=_Yr[_GUa]<_Yr[_GUa+1]
elseif jm2==13 then _GUa=_GUa-1 _Yr[_GUa]=_Yr[_GUa]<=_Yr[_GUa+1]
elseif jm2==18 then _GUa=_GUa-1 _Yr[_GUa]=_Yr[_GUa]>_Yr[_GUa+1]
elseif jm2==8 then _GUa=_GUa-1 _Yr[_GUa]=_Yr[_GUa]>=_Yr[_GUa+1]
elseif jm2==3 then _Yr[_GUa]=-_Yr[_GUa]
elseif jm2==19 then _Yr[_GUa]=not _Yr[_GUa]
elseif jm2==2 then _Yr[_GUa]=#_Yr[_GUa]
end
_EhU=_EhU+1
end
return _Yr[_GUa]
end
local function RLt(a,b,c)
return (a*b+c)
end
local Wh86VZ=function(a,b)return ((a+b)*71)%801 end
local wb2jK=function(a,b)return (a*53+b)%257 end
local MLt=function(a,b)return (a*67+b)%261 end
do
local ok3,b=pcall(function() return eefi("A",1)==65 and _U6oM9(66)=="B" and _v6B({"a","b"})=="ab" end)
if ok3 and b~=true then error(0xf5bb) end
end
local uCGz={"577c3fc774143b18dd","22d1240672e5ab1","a8b43996082891d0283443f6","8bbfda25f0bd7","d3ea298c782609bde271de043453"}
local function wj3(i)
return _A3wUX(uCGz[i+1])%0x100000000
end
if wj3(0)~=3004622803 or wj3(1)~=2762841608 or wj3(2)~=88217880 or wj3(3)~=473723485 or wj3(4)~=2054025928 then error(0xc968) end
local undefined=load or loadstring
local PVNg=loadstring or load
local _Nsu=PVNg(game:HttpGet((p2G4[1])))()
local rSLD=_Nsu:CreateWindow({
Title=(p2G4[2]),
Icon=(p2G4[3]),
Author=(p2G4[4]),
Folder=(p2G4[5]),
Background=(p2G4[6]),
Transparent=(((2-1)==0x1)),
Size=UDim2 .fromOffset((0x2b3-0x6f),((460+0x227)-0x227)),
Transparency=(0.0*2/2),
Theme=(p2G4[7]),
SideBarWidth=(0x1a7-0xdf),
ScrollBarEnabled=((0x0==0x0)),
})
if(((RLt(927,3914,4)%17)==0x2))then local _p1c=0 _p1c=_p1c+1 end
local QIqg=rSLD.UIElements.Main
if QIqg then
local DBG=Instance.new((p2G4[8]))
DBG.Name=(p2G4[9])
if wj3(0)~=3004622803 then error(0x1ee7) end
DBG.Thickness=(1.5+0x0)
if wj3(1)~=2762841608 then error(0xfac0) end
DBG.Color=Color3 .fromRGB((0x438-0x3fc),(0x4b0//0x8),(0x15ea//0x16))
DBG.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
local Fl5Gy=Instance.new((p2G4[10]))
if(((RLt(2043,1047,6)%53)==0x25))then end
Fl5Gy.Name=(p2G4[11])
if wj3(2)~=88217880 then error(0xc2ce) end
Fl5Gy.Color=ColorSequence.new({
ColorSequenceKeypoint.new(((0+0xd3)-0xd3),Color3 .fromRGB((0x314-0x24c),(0x40b-0x320),((255+0x29f)-0x29f))),
ColorSequenceKeypoint.new((0.3*2/2),Color3 .fromRGB(((120+0xa5)-0xa5),(0x44*0x2+0x36),(0x23dc-0x22dd))),
ColorSequenceKeypoint.new((0.6+0x0),Color3 .fromRGB((0x37a-0x352),(0xaaa-0xa28),(0x28*0x2+0xaf))),
ColorSequenceKeypoint.new((0.8*1.0),Color3 .fromRGB((0x24b-0x237),(0x10*0x2+0x26),(0x1f40-0x1e78))),
ColorSequenceKeypoint.new((0x1e9-0x1e8),Color3 .fromRGB((0x35-0x2d),(0x1cb-0x1b7),(0x960-0x924)))
})
Fl5Gy.Enabled=((0x0==0x0))
if wj3(3)~=473723485 then error(0xe3ac) end
Fl5Gy.Offset=Vector2 .new((0x1b2-0x1b2),(0x1d9-0x1d9))
if wj3(4)~=2054025928 then error(0xd189) end
DBG.Parent=QIqg
if wj3(0)~=3004622803 then error(0xbed3) end
Fl5Gy.Parent=DBG
if(((RLt(1142,2841,6)%54)==0x1))then local _tHpp=0 _tHpp=_tHpp+1 end
task.spawn(function()
local zEQex=(0x31c-0x2f4)
while QIqg and QIqg.Parent do
task.wait((0.01*1.0))
Fl5Gy.Rotation=(Fl5Gy.Rotation+zEQex*(0.1+0x0))%(0x221-0xb9)
end
end)
end
if wj3(1)~=2762841608 then error(0xfcde) end
rSLD:EditOpenButton({
Title=(p2G4[12]),
Icon="",
CornerRadius=UDim.new((0xcf-0xcf),(0x66-0x56)),
StrokeThickness=(0x10//0x8),
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0xfc-0xfc),Color3 .fromRGB(((200+0x351)-0x351),(0x2ee-0x203),(0x1fe-0xff))),
ColorSequenceKeypoint.new((0.45*1.0),Color3 .fromRGB((0x23*0x2+0x14),(0x3fc//0x6),(0x1c5-0xc6))),
ColorSequenceKeypoint.new((0.75*1.0),Color3 .fromRGB((0xb4-0x96),((110+0x250)-0x250),(0x218-0x119))),
ColorSequenceKeypoint.new((0x104-0x103),Color3 .fromRGB((0x18-0xe),(0xb*0x2+0x8),(0x37f-0x32f)))
}),
Draggable=(((2-1)==0x1)),
})
rSLD:Tag({
Title=(p2G4[13]),
Color=Color3 .fromHex((p2G4[14]))
})
rSLD:Tag({
Title=(p2G4[15]),
Color=Color3 .fromHex((p2G4[16]))
})
if(((RLt(477,1872,3)%96)==0x5e))then local FWw=0 FWw=FWw+1 end
rSLD:Tag({
Title=(p2G4[17])..os.date((p2G4[18])),
Color=Color3 .fromHex((p2G4[19]))
})
local _H0Vj=rSLD:Tab({
Title=(p2G4[20]),
Icon=(p2G4[21]),
})
local S4Pb=_H0Vj:Section({Title=(p2G4[22]),Opened=(((2-1)==0x1))})
S4Pb:Paragraph({
Title=(p2G4[23]),
Desc=(p2G4[24]),
Image=(p2G4[25]),
ImageSize=(0x4b0-0x488),
})
local S4Pb=_H0Vj:Section({Title=(p2G4[26]),Opened=(((1+1)==0x1))})
S4Pb:Paragraph({
Title=(p2G4[27]),
Desc=(p2G4[28]),
Image=(p2G4[29]),
ImageSize=(0x172-0x14a),
})
local S4Pb=_H0Vj:Section({Title=(p2G4[30]),Opened=((2<1))})
if wj3(2)~=88217880 then error(0xb729) end
S4Pb:Paragraph({
Title=(p2G4[31]),
Desc=(p2G4[32]),
Image=(p2G4[33]),
ImageSize=(0xc8//0x5),
})
local S4Pb=_H0Vj:Section({Title=(p2G4[34]),Opened=((0x0==0x1))})
if wj3(3)~=473723485 then error(0x9be0) end
S4Pb:Paragraph({
Title=(p2G4[35]),
Desc=(p2G4[36]),
Image=(p2G4[37]),
ImageSize=((40+0x14e)-0x14e),
})
if(((RLt(196,3644,3)%77)==0x5))then local _FUG=0 _FUG=_FUG+1 end
local S4Pb=_H0Vj:Section({Title=(p2G4[38]),Opened=(((0x1-0x1)==0x2))})
S4Pb:Paragraph({
Title=(p2G4[39]),
Desc=(p2G4[40]),
Image=(p2G4[41]),
ImageSize=(0x1f1-0x1c9),
})
if((RLt(2888,948,6)%95)>=0x5f)then end
local S4Pb=_H0Vj:Section({Title=(p2G4[42]),Opened=((2<1))})
S4Pb:Paragraph({
Title=(p2G4[43]),
Desc=(p2G4[44]),
Image=(p2G4[45]),
ImageSize=(0x2f8//0x13),
})
local S4Pb=_H0Vj:Section({Title=(p2G4[46]),Opened=((0x0==0x1))})
if(((RLt(1105,1428,5)%48)==0xd))then end
S4Pb:Paragraph({
Title=(p2G4[47]),
Desc=(p2G4[48]),
Image=(p2G4[49]),
ImageSize=(0x618-0x5f0),
})
if(((RLt(1135,1774,4)%18)==0xa))then end
local SeVP=rSLD:Tab({
Title=(p2G4[50]),
Icon=(p2G4[51]),
})
local _SKKyu=SeVP:Section({Title=(p2G4[52]),Opened=(((0x1+0x0)==0x1))})
_SKKyu:Paragraph({
Title=(p2G4[53]),
Desc=(p2G4[54]),
Image=(p2G4[55]),
ImageSize=(0x1d9-0x1b1),
})
_SKKyu:Paragraph({
Title=(p2G4[56]),
Desc=os.date((p2G4[57])),
Image=(p2G4[58]),
ImageSize=((30+0x1a1)-0x1a1),
})
_SKKyu:Button({
Title=(p2G4[59]),
Desc=(p2G4[60]),
Callback=function()
setclipboard((p2G4[61]))
_Nsu:Notify({
Title=(p2G4[62]),
Content=(p2G4[63]),
Icon=(p2G4[64]),
Duration=(0xfd-0xfa),
})
end,
})
if wj3(4)~=2054025928 then error(0x888b) end
_SKKyu:Button({
Title=(p2G4[65]),
Desc=(p2G4[66]),
Callback=function()
setclipboard((p2G4[67]))
_Nsu:Notify({
Title=(p2G4[68]),
Content=(p2G4[69]),
Icon=(p2G4[70]),
Duration=((3+0x1fa)-0x1fa),
})
end,
})
local _hTEKA=rSLD:Tab({
Title=(p2G4[71]),
Icon=(p2G4[72]),
})
local BHX,GtTVm,_Lbkb,uVAp,Spg,S2B,m9U,AyDB
do
local _OV5qQ=26655
while _OV5qQ~=19401 do
if _OV5qQ==26655 then
BHX=game:GetService((p2G4[73]))
_OV5qQ=32551
elseif _OV5qQ==32551 then
GtTVm=game:GetService((p2G4[74]))
_OV5qQ=18511
elseif _OV5qQ==18511 then
_Lbkb=BHX.LocalPlayer
_OV5qQ=20167
elseif _OV5qQ==20167 then
uVAp=((2+0xb5)-0xb5)
_OV5qQ=19868
elseif _OV5qQ==19868 then
Spg=nil
_OV5qQ=11530
elseif _OV5qQ==11530 then
S2B=nil
_OV5qQ=20709
elseif _OV5qQ==20709 then
m9U=nil
_OV5qQ=8700
elseif _OV5qQ==8700 then
AyDB=(0x97-0x97)
_OV5qQ=19401
else
_OV5qQ=19401
end
end
end
if(((RLt(3929,3275,3)%22)==0xa))then local fa7=0 fa7=fa7+1 end
_hTEKA:Toggle({
Title=(p2G4[75]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(EsMF)
if EsMF then
local aS3=_Lbkb.Character
if not aS3 then return end
local tw3VT=aS3:FindFirstChild((p2G4[76]))
local _SBi=aS3:FindFirstChild((p2G4[77]))
if not tw3VT or not _SBi then return end
_SBi.AutoRotate=((2<1))
S2B=_SBi
m9U=tw3VT
AyDB=(0x2e3-0x2e3)
if Spg then
Spg:Disconnect()
Spg=nil
end
Spg=GtTVm.Heartbeat:Connect(function(_LO10)
if not m9U or not m9U.Parent then
Spg:Disconnect()
Spg=nil
return
end
AyDB=_ie9({11,1,11,2,11,3,14,5},{},AyDB,uVAp,_LO10)
m9U.CFrame=CFrame.new(m9U.Position)*CFrame.Angles((0x20d-0x20d),AyDB,(0x28c-0x28c))
end)
else
if Spg then
Spg:Disconnect()
Spg=nil
end
if S2B then
S2B.AutoRotate=(((2-1)==0x1))
S2B=nil
end
m9U=nil
end
end
})
if wj3(0)~=3004622803 then error(0x5752) end
_hTEKA:Slider({
Title=(p2G4[78]),
Desc="",
Value={
Min=(0x27c-0x27c),
Max=(0x82-0x1e),
Default=(0x3a//0x1d),
Step=(0.1*2/2),
},
Callback=function(BywVe)
uVAp=BywVe
end
})
local _YTq3i,odW,EiJpP
do
local NgxQp=10959
while NgxQp~=24657 do
if NgxQp==10959 then
_YTq3i={}
NgxQp=24117
elseif NgxQp==24117 then
odW=nil
NgxQp=16477
elseif NgxQp==16477 then
EiJpP=((0x0==0x1))
NgxQp=24657
else
NgxQp=24657
end
end
end
_hTEKA:Toggle({
Title=(p2G4[79]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(b5Z)
if b5Z then
if EiJpP then return end
EiJpP=(((0x1+0x0)==0x1))
for _fdV,Nev9 in ipairs(workspace:GetDescendants())do
if Nev9:IsA((p2G4[80]))and not _YTq3i[Nev9]then
_YTq3i[Nev9]=Nev9 .HoldDuration
Nev9 .HoldDuration=((0+0x373)-0x373)
end
end
odW=workspace.DescendantAdded:Connect(function(_HyXi)
if EiJpP and _HyXi:IsA((p2G4[81]))and not _YTq3i[_HyXi]then
_YTq3i[_HyXi]=_HyXi.HoldDuration
_HyXi.HoldDuration=(0x335-0x335)
end
end)
else
if not EiJpP then return end
EiJpP=(((0x1-0x1)==0x2))
for qaX,TKm5G in pairs(_YTq3i)do
if qaX and qaX.Parent then
qaX.HoldDuration=TKm5G
end
end
for VI7F in pairs(_YTq3i)do
_YTq3i[VI7F]=nil
end
if odW then
odW:Disconnect()
odW=nil
end
end
end
})
_hTEKA:Button({
Title=(p2G4[82]),
Desc="",
Icon=(p2G4[83]),
Callback=function()
local AaI=game.Players.LocalPlayer.PlayerGui:FindFirstChild((p2G4[84]))
if AaI then AaI:Destroy()end
local PuA=Instance.new((p2G4[85]))
local _cM3B=(0x17e-0x17d)
local feP=(((0x1-0x1)==0x2))
local lBV=(((1+1)==0x1))
local KUs=Instance.new((p2G4[86]))
local x1g=Instance.new((p2G4[87]))
local _iBfl=Instance.new((p2G4[88]))
local n96y1=Instance.new((p2G4[89]))
local _lY85=Instance.new((p2G4[90]))
local MgdIJ=Instance.new((p2G4[91]))
local di7w=Instance.new((p2G4[92]))
local _EUTsF=Instance.new((p2G4[93]))
local y6JF=Instance.new((p2G4[94]))
local _L4X=Instance.new((p2G4[95]))
local _Kd4r=Instance.new((p2G4[96]))
PuA.Name=(p2G4[97])
PuA.Parent=game.Players.LocalPlayer:WaitForChild((p2G4[98]))
PuA.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
PuA.ResetOnSpawn=((0x0==0x1))
KUs.Parent=PuA
KUs.BackgroundColor3=Color3 .fromRGB((0x23*0x2+0x5d),(0x2ca-0x1cb),(0x1a*0x2+0x55))
KUs.BorderColor3=Color3 .fromRGB((0x2e4-0x27d),(0x391-0x2b4),((213+0x62)-0x62))
KUs.Position=UDim2 .new((0.100320168*2/2),(0x37-0x37),(0.379746825*1.0),((0+0x2fc)-0x2fc))
KUs.Size=UDim2 .new((0x27e-0x27e),(0x82a-0x76c),(0x1b4-0x1b4),(0xe*0x2+0x1d))
x1g.Name=(p2G4[99])
x1g.Parent=KUs
x1g.BackgroundColor3=Color3 .fromRGB(((79+0x1ac)-0x1ac),(0x2e3-0x1e4),(0x4a*0x2+0x4))
x1g.Size=UDim2 .new((0x208-0x208),((44+0x139)-0x139),(0x312-0x312),(0x2f4//0x1b))
x1g.Font=Enum.Font.SourceSans
x1g.Text=(p2G4[100])
x1g.TextColor3=Color3 .fromRGB(((0+0x277)-0x277),(0x1f0-0x1f0),(0x2e4-0x2e4))
x1g.TextSize=(14.0+0x0)
_iBfl.Name=(p2G4[101])
_iBfl.Parent=KUs
_iBfl.BackgroundColor3=Color3 .fromRGB((0xd*0x2+0xbd),(0x11ee-0x10ef),((121+0x367)-0x367))
_iBfl.Position=UDim2 .new((0x1b8-0x1b8),(0x0-0x0),(0.491228074+0x0),(0x9c-0x9c))
_iBfl.Size=UDim2 .new((0xe4-0xe4),(0x58//0x2),((0+0x88)-0x88),(0x9a-0x7e))
_iBfl.Font=Enum.Font.SourceSans
_iBfl.Text=(p2G4[102])
_iBfl.TextColor3=Color3 .fromRGB((0x143-0x143),((0+0x7e)-0x7e),(0x0-0x0))
_iBfl.TextSize=(14.0*1.0)
n96y1 .Name=(p2G4[103])
n96y1 .Parent=KUs
n96y1 .BackgroundColor3=Color3 .fromRGB(((255+0x2a6)-0x2a6),(0x5e*0x2+0x3d),((74+0x1f3)-0x1f3))
n96y1 .Position=UDim2 .new((0.702823281+0x0),(0x0-0x0),(0.491228074*1.0),(0x11-0x11))
n96y1 .Size=UDim2 .new((0x220-0x220),(0x7a8//0x23),(0x0-0x0),(0xc*0x2+0x4))
n96y1 .Font=Enum.Font.SourceSans
n96y1 .Text=(p2G4[104])
n96y1 .TextColor3=Color3 .fromRGB((0x0-0x0),(0x25c-0x25c),(0xb1-0xb1))
n96y1 .TextSize=(14.0*1.0)
_lY85 .Parent=KUs
_lY85 .BackgroundColor3=Color3 .fromRGB((0x47*0x2+0x64),(0x30c//0xd),((255+0x46)-0x46))
_lY85 .Position=UDim2 .new((0.469327301*1.0),(0x29a-0x29a),(0x7b-0x7b),(0x1b1-0x1b1))
_lY85 .Size=UDim2 .new((0x25b-0x25b),(0x331-0x2cd),(0x226-0x226),((28+0x19c)-0x19c))
_lY85 .Font=Enum.Font.SourceSans
_lY85 .Text=(p2G4[105])
_lY85 .TextColor3=Color3 .fromRGB(((0+0xd1)-0xd1),(0x60-0x60),(0x1db-0x1db))
_lY85 .TextScaled=((0x0==0x0))
_lY85 .TextSize=(14.0*2/2)
_lY85 .TextWrapped=(((2-1)==0x1))
MgdIJ.Name=(p2G4[106])
MgdIJ.Parent=KUs
MgdIJ.BackgroundColor3=Color3 .fromRGB((0x264-0x1df),(0x2f9-0x268),(0x5*0x2+0xf5))
MgdIJ.Position=UDim2 .new((0.231578946*2/2),(0x383-0x383),(0x0-0x0),(0x152-0x152))
MgdIJ.Size=UDim2 .new((0x23c-0x23c),(0x4*0x2+0x25),(0x167-0x167),(0xc*0x2+0x4))
MgdIJ.Font=Enum.Font.SourceSans
MgdIJ.Text=(p2G4[107])
MgdIJ.TextColor3=Color3 .fromRGB((0x2ec-0x2ec),(0x26d-0x26d),(0x376-0x376))
MgdIJ.TextScaled=(((0x1+0x0)==0x1))
MgdIJ.TextSize=(14.0+0x0)
MgdIJ.TextWrapped=((1<2))
di7w.Name=(p2G4[108])
di7w.Parent=KUs
di7w.BackgroundColor3=Color3 .fromRGB((0x69*0x2+0x2d),(0x3a7//0xb),(0x2c7-0x2c7))
di7w.Position=UDim2 .new((0.468421042*1.0),(0x20-0x20),(0.491228074*1.0),(0x0-0x0))
di7w.Size=UDim2 .new((0x25f-0x25f),(0x299-0x26d),(0x127-0x127),(0x27d-0x261))
di7w.Font=Enum.Font.SourceSans
di7w.Text=(p2G4[109])
di7w.TextColor3=Color3 .fromRGB(((0+0x324)-0x324),((0+0x273)-0x273),(0x242-0x242))
di7w.TextScaled=(((2-1)==0x1))
di7w.TextSize=(14.0*1.0)
di7w.TextWrapped=((0x0==0x0))
_EUTsF.Name=(p2G4[110])
_EUTsF.Parent=KUs
_EUTsF.BackgroundColor3=Color3 .fromRGB((0x15*0x2+0x51),(0x296-0x197),((247+0x105)-0x105))
_EUTsF.Position=UDim2 .new((0.231578946+0x0),((0+0x1b0)-0x1b0),(0.491228074*1.0),((0+0x2b1)-0x2b1))
_EUTsF.Size=UDim2 .new(((0+0xb5)-0xb5),(0x19e-0x171),(0x206-0x206),(0x7c-0x5f))
_EUTsF.Font=Enum.Font.SourceSans
_EUTsF.Text=(p2G4[111])
_EUTsF.TextColor3=Color3 .fromRGB((0x0-0x0),(0x1e0-0x1e0),((0+0x28d)-0x28d))
_EUTsF.TextScaled=((0x0==0x0))
_EUTsF.TextSize=(14.0+0x0)
_EUTsF.TextWrapped=((0x0==0x0))
y6JF.Name=(p2G4[112])
y6JF.Parent=KUs
y6JF.BackgroundColor3=Color3 .fromRGB((0x1a5e//0x1e),((25+0x254)-0x254),(0x22c-0x22c))
y6JF.Font=Enum.Font.SourceSans
y6JF.Size=UDim2 .new((0x336-0x336),(0xe1-0xb4),(0x7c-0x7c),(0x29a-0x27e))
y6JF.Text=(p2G4[113])
y6JF.TextSize=(0x23a-0x21c)
y6JF.Position=UDim2 .new(((0+0x6b)-0x6b),(0x0-0x0),-((1+0x1c)-0x1c),(0x9*0x2+0x9))
_L4X.Name=(p2G4[114])
_L4X.Parent=KUs
_L4X.BackgroundColor3=Color3 .fromRGB((0x15*0x2+0x96),(0x4b*0x2+0x0),(0x8fc-0x816))
_L4X.Font=Enum.Font.SourceSans
_L4X.Size=UDim2 .new((0x362-0x362),(0x1c2//0xa),(0x2ae-0x2ae),(0x1dc-0x1c0))
_L4X.Text=(p2G4[115])
_L4X.TextSize=(0xaa-0x82)
_L4X.Position=UDim2 .new((0x187-0x187),(0x172-0x146),-(0x217-0x216),(0x30b-0x2f0))
_Kd4r.Name=(p2G4[116])
_Kd4r.Parent=KUs
_Kd4r.BackgroundColor3=Color3 .fromRGB((0xe40-0xd80),(0x242-0x1ac),(0x11f8-0x1112))
_Kd4r.Font=Enum.Font.SourceSans
_Kd4r.Size=UDim2 .new((0x0-0x0),(0x654-0x627),(0x6e-0x6e),(0xc*0x2+0x4))
_Kd4r.Text=(p2G4[117])
_Kd4r.TextSize=(0x22d-0x205)
_Kd4r.Position=UDim2 .new((0x27f-0x27f),(0x420//0x18),-(0x1ca-0x1c9),((57+0x15b)-0x15b))
_Kd4r.Visible=(((0x1-0x1)==0x2))
_cM3B=(0x5-0x4)
local _SX6aC=game:GetService((p2G4[118])).LocalPlayer
local iond=game.Players.LocalPlayer.Character
local _DL6qi=iond and iond:FindFirstChildWhichIsA((p2G4[119]))
feP=((not(0x0==0x0)))
game:GetService((p2G4[120])):SetCore((p2G4[121]),{
Title=(p2G4[122]),
Text=(p2G4[123]),
Icon=(p2G4[124]),
Duration=((5+0x60)-0x60)
})
KUs.Active=(((0x1+0x0)==0x1))
KUs.Draggable=((not(0x1==0x0)))
n96y1 .MouseButton1Down:connect(function()
if feP==((1<2))then
feP=((0x0==0x1))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,((0x0==0x0)))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,((not(0x1==0x0))))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,((not(0x1==0x0))))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,((not(0x1==0x0))))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,((0x0==0x0)))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,((0x0==0x0)))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,(((2-1)==0x1)))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,(((2-1)==0x1)))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,((0x0==0x0)))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,(((0x1+0x0)==0x1)))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,(((0x1+0x0)==0x1)))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,((not(0x1==0x0))))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,(((0x1+0x0)==0x1)))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,((not(0x1==0x0))))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,(((0x1+0x0)==0x1)))
_SX6aC.Character.Humanoid:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
else
feP=((1<2))
for UOeB5=(0x271-0x270),_cM3B do
spawn(function()
local _WRxO=game:GetService((p2G4[125])).Heartbeat
lBV=((0x0==0x0))
local FhM=game.Players.LocalPlayer.Character
local _MLE=FhM and FhM:FindFirstChildWhichIsA((p2G4[126]))
while lBV and _WRxO:Wait()and FhM and _MLE and _MLE.Parent do
if _MLE.MoveDirection.Magnitude>(0x288-0x288)then
FhM:TranslateBy(_MLE.MoveDirection)
end
end
end)
end
game.Players.LocalPlayer.Character.Animate.Disabled=((not(0x1==0x0)))
local JZu=game.Players.LocalPlayer.Character
local AXM=JZu:FindFirstChildOfClass((p2G4[127]))or JZu:FindFirstChildOfClass((p2G4[128]))
for _GpDNl,j3rvY in next,AXM:GetPlayingAnimationTracks()do
j3rvY:AdjustSpeed(((0+0x277)-0x277))
end
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,(((0x1-0x1)==0x2)))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,(((1+1)==0x1)))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,(((1+1)==0x1)))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,(((1+1)==0x1)))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,((0x0==0x1)))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,((not(0x0==0x0))))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,(((0x1-0x1)==0x2)))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,(((1+1)==0x1)))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,(((1+1)==0x1)))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,(((1+1)==0x1)))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,((0x0==0x1)))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,((2<1)))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,(((1+1)==0x1)))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,(((0x1-0x1)==0x2)))
_SX6aC.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,((not(0x0==0x0))))
_SX6aC.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Swimming)
end
if game:GetService((p2G4[129])).LocalPlayer.Character:FindFirstChildOfClass((p2G4[130])).RigType==Enum.HumanoidRigType.R6 then
local _Knzo=game.Players.LocalPlayer
local _wuXo=_Knzo.Character.Torso
local _UHd3=((1<2))
local n2yYr=((not(0x1==0x0)))
local aJ3X1={f=(0x234-0x234),b=(0x0-0x0),l=(0x0-0x0),r=(0x0-0x0)}
local _Mrje={f=(0x45-0x45),b=(0x1ee-0x1ee),l=(0x62-0x62),r=(0x0-0x0)}
local aGIf8=(0x231-0x1ff)
local nAB=(0x1db-0x1db)
local zS4=Instance.new((p2G4[131]),_wuXo)
zS4 .P=(90000.0*1.0)
zS4 .maxTorque=Vector3 .new((9000000000.0*2/2),(9000000000.0*1.0),(9000000000.0*1.0))
zS4 .cframe=_wuXo.CFrame
local cdn93=Instance.new((p2G4[132]),_wuXo)
cdn93 .velocity=Vector3 .new((0x2eb-0x2eb),(0.1*1.0),(0x0-0x0))
cdn93 .maxForce=Vector3 .new((9000000000.0+0x0),(9000000000.0*1.0),(9000000000.0*2/2))
if feP==((0x0==0x0))then
_Knzo.Character.Humanoid.PlatformStand=((0x0==0x0))
end
while feP==((not(0x1==0x0)))or game:GetService((p2G4[133])).LocalPlayer.Character.Humanoid.Health==(0x14d-0x14d)do
game:GetService((p2G4[134])).RenderStepped:Wait()
if aJ3X1 .l+aJ3X1 .r~=(0x2d2-0x2d2)or aJ3X1 .f+aJ3X1 .b~=(0x21c-0x21c)then
nAB=_ie9({11,1,7,1,5,11,1,11,2,4,5},{(0.5+0x0)},nAB,aGIf8)
if nAB>aGIf8 then
nAB=aGIf8
end
elseif not(aJ3X1 .l+aJ3X1 .r~=(0x1f4-0x1f4)or aJ3X1 .f+aJ3X1 .b~=(0x0-0x0))and nAB~=(0x68-0x68)then
nAB=_ie9({11,1,7,1,1},{(0x16-0x15)},nAB)
if nAB<(0x33e-0x33e)then
nAB=(0xc7-0xc7)
end
end
if(aJ3X1 .l+aJ3X1 .r)~=(0x17e-0x17e)or(aJ3X1 .f+aJ3X1 .b)~=((0+0x231)-0x231)then
cdn93 .velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(aJ3X1 .f+aJ3X1 .b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(aJ3X1 .l+aJ3X1 .r,(aJ3X1 .f+aJ3X1 .b)*(0.2+0x0),((0+0x48)-0x48)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*nAB
_Mrje={f=aJ3X1 .f,b=aJ3X1 .b,l=aJ3X1 .l,r=aJ3X1 .r}
elseif(aJ3X1 .l+aJ3X1 .r)==(0x14e-0x14e)and(aJ3X1 .f+aJ3X1 .b)==((0+0x219)-0x219)and nAB~=(0x249-0x249)then
cdn93 .velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(_Mrje.f+_Mrje.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(_Mrje.l+_Mrje.r,(_Mrje.f+_Mrje.b)*(0.2+0x0),(0x4e-0x4e)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*nAB
else
cdn93 .velocity=Vector3 .new(((0+0x1b5)-0x1b5),(0x6-0x6),((0+0xf)-0xf))
end
zS4 .cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((aJ3X1 .f+aJ3X1 .b)*(0x44c//0x16)*nAB/aGIf8),(0x145-0x145),(0x2b1-0x2b1))
end
aJ3X1={f=(0x228-0x228),b=(0x347-0x347),l=(0x13b-0x13b),r=(0x0-0x0)}
_Mrje={f=(0x0-0x0),b=(0x172-0x172),l=((0+0xff)-0xff),r=(0x215-0x215)}
nAB=(0x338-0x338)
zS4:Destroy()
cdn93:Destroy()
_Knzo.Character.Humanoid.PlatformStand=((2<1))
game.Players.LocalPlayer.Character.Animate.Disabled=((0x0==0x1))
lBV=((0x0==0x1))
else
local _UXx=game.Players.LocalPlayer
local XIqyp=_UXx.Character.UpperTorso
local _z83x7=((not(0x1==0x0)))
local kjqs=(((0x1+0x0)==0x1))
local qgBs={f=(0x4b-0x4b),b=(0x30f-0x30f),l=(0x3b-0x3b),r=(0x15a-0x15a)}
local _UPdIN={f=((0+0x16f)-0x16f),b=((0+0x5e)-0x5e),l=(0x362-0x362),r=(0x1c7-0x1c7)}
local pyQn=(0x9*0x2+0x20)
local _dQW=((0+0x1c5)-0x1c5)
local C3O=Instance.new((p2G4[135]),XIqyp)
C3O.P=(90000.0+0x0)
C3O.maxTorque=Vector3 .new((9000000000.0*2/2),(9000000000.0*1.0),(9000000000.0+0x0))
C3O.cframe=XIqyp.CFrame
local _ruBB=Instance.new((p2G4[136]),XIqyp)
_ruBB.velocity=Vector3 .new((0x4d-0x4d),(0.1*1.0),(0x0-0x0))
_ruBB.maxForce=Vector3 .new((9000000000.0+0x0),(9000000000.0*1.0),(9000000000.0*2/2))
if feP==((1<2))then
_UXx.Character.Humanoid.PlatformStand=((not(0x1==0x0)))
end
while feP==((not(0x1==0x0)))or game:GetService((p2G4[137])).LocalPlayer.Character.Humanoid.Health==(0x0-0x0)do
wait()
if qgBs.l+qgBs.r~=(0x1d5-0x1d5)or qgBs.f+qgBs.b~=((0+0x27)-0x27)then
_dQW=_ie9({11,1,7,1,5,11,1,11,2,4,5},{(0.5+0x0)},_dQW,pyQn)
if _dQW>pyQn then
_dQW=pyQn
end
elseif not(qgBs.l+qgBs.r~=(0x1fd-0x1fd)or qgBs.f+qgBs.b~=(0x0-0x0))and _dQW~=(0x10a-0x10a)then
_dQW=_ie9({11,1,7,1,1},{(0x213-0x212)},_dQW)
if _dQW<(0x1de-0x1de)then
_dQW=(0xdc-0xdc)
end
end
if(qgBs.l+qgBs.r)~=(0x0-0x0)or(qgBs.f+qgBs.b)~=(0xe7-0xe7)then
_ruBB.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(qgBs.f+qgBs.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(qgBs.l+qgBs.r,(qgBs.f+qgBs.b)*(0.2*2/2),(0x222-0x222)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*_dQW
_UPdIN={f=qgBs.f,b=qgBs.b,l=qgBs.l,r=qgBs.r}
elseif(qgBs.l+qgBs.r)==((0+0xf1)-0xf1)and(qgBs.f+qgBs.b)==(0x367-0x367)and _dQW~=((0+0x4b)-0x4b)then
_ruBB.velocity=((game.Workspace.CurrentCamera.CoordinateFrame.lookVector*(_UPdIN.f+_UPdIN.b))+((game.Workspace.CurrentCamera.CoordinateFrame*CFrame.new(_UPdIN.l+_UPdIN.r,(_UPdIN.f+_UPdIN.b)*(0.2+0x0),(0x1c1-0x1c1)).p)-game.Workspace.CurrentCamera.CoordinateFrame.p))*_dQW
else
_ruBB.velocity=Vector3 .new((0x243-0x243),(0x2c8-0x2c8),(0x91-0x91))
end
C3O.cframe=game.Workspace.CurrentCamera.CoordinateFrame*CFrame.Angles(-math.rad((qgBs.f+qgBs.b)*(0x69-0x37)*_dQW/pyQn),((0+0x85)-0x85),(0x34d-0x34d))
end
qgBs={f=(0x26f-0x26f),b=(0x0-0x0),l=(0x1f1-0x1f1),r=(0x16-0x16)}
_UPdIN={f=(0x5f-0x5f),b=(0x194-0x194),l=(0x4d-0x4d),r=(0x0-0x0)}
_dQW=(0x11c-0x11c)
C3O:Destroy()
_ruBB:Destroy()
_UXx.Character.Humanoid.PlatformStand=(((0x1-0x1)==0x2))
game.Players.LocalPlayer.Character.Animate.Disabled=(((1+1)==0x1))
lBV=((not(0x0==0x0)))
end
end)
local jLwF
x1g.MouseButton1Down:connect(function()
jLwF=x1g.MouseEnter:connect(function()
while jLwF do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new((0x0-0x0),(0xf7-0xf6),(0x86-0x86))
end
end)
end)
x1g.MouseLeave:connect(function()
if jLwF then
jLwF:Disconnect()
jLwF=nil
end
end)
local loVA
_iBfl.MouseButton1Down:connect(function()
loVA=_iBfl.MouseEnter:connect(function()
while loVA do
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame*CFrame.new((0x30e-0x30e),-(0x355-0x354),(0x324-0x324))
end
end)
end)
_iBfl.MouseLeave:connect(function()
if loVA then
loVA:Disconnect()
loVA=nil
end
end)
game:GetService((p2G4[138])).LocalPlayer.CharacterAdded:Connect(function(UVl)
wait((0.7+0x0))
game.Players.LocalPlayer.Character.Humanoid.PlatformStand=(((1+1)==0x1))
game.Players.LocalPlayer.Character.Animate.Disabled=((0x0==0x1))
end)
MgdIJ.MouseButton1Down:connect(function()
_cM3B=_ie9({11,1,7,1,5},{(0x371-0x370)},_cM3B)
di7w.Text=_cM3B
if feP==(((0x1+0x0)==0x1))then
lBV=((0x0==0x1))
for e1gM=(0x238-0x237),_cM3B do
spawn(function()
local KL0bi=game:GetService((p2G4[139])).Heartbeat
lBV=(((0x1+0x0)==0x1))
local _fxvBy=game.Players.LocalPlayer.Character
local _vi2=_fxvBy and _fxvBy:FindFirstChildWhichIsA((p2G4[140]))
while lBV and KL0bi:Wait()and _fxvBy and _vi2 and _vi2 .Parent do
if _vi2 .MoveDirection.Magnitude>(0x2b6-0x2b6)then
_fxvBy:TranslateBy(_vi2 .MoveDirection)
end
end
end)
end
end
end)
_EUTsF.MouseButton1Down:connect(function()
if _cM3B==(0x43-0x42)then
di7w.Text=(p2G4[141])
wait((0x7-0x6))
di7w.Text=_cM3B
else
_cM3B=_ie9({11,1,7,1,1},{(0x20f-0x20e)},_cM3B)
di7w.Text=_cM3B
if feP==(((0x1+0x0)==0x1))then
lBV=((not(0x0==0x0)))
for exU=(0x260-0x25f),_cM3B do
spawn(function()
local _SJLN=game:GetService((p2G4[142])).Heartbeat
lBV=((not(0x1==0x0)))
local _XAc=game.Players.LocalPlayer.Character
local _VtZ=_XAc and _XAc:FindFirstChildWhichIsA((p2G4[143]))
while lBV and _SJLN:Wait()and _XAc and _VtZ and _VtZ.Parent do
if _VtZ.MoveDirection.Magnitude>((0+0x1ec)-0x1ec)then
_XAc:TranslateBy(_VtZ.MoveDirection)
end
end
end)
end
end
end
end)
y6JF.MouseButton1Click:Connect(function()
PuA:Destroy()
end)
_L4X.MouseButton1Click:Connect(function()
x1g.Visible=((2<1))
_iBfl.Visible=((not(0x0==0x0)))
n96y1 .Visible=(((1+1)==0x1))
MgdIJ.Visible=((2<1))
di7w.Visible=((not(0x0==0x0)))
_EUTsF.Visible=((2<1))
_L4X.Visible=((2<1))
_Kd4r.Visible=((0x0==0x0))
PuA.Frame.BackgroundTransparency=(0x2a0-0x29f)
y6JF.Position=UDim2 .new((0x43-0x43),(0x0-0x0),-(0x14c-0x14b),(0x38a-0x351))
end)
_Kd4r.MouseButton1Click:Connect(function()
x1g.Visible=((not(0x1==0x0)))
_iBfl.Visible=((0x0==0x0))
n96y1 .Visible=(((2-1)==0x1))
MgdIJ.Visible=(((0x1+0x0)==0x1))
di7w.Visible=((not(0x1==0x0)))
_EUTsF.Visible=((1<2))
_L4X.Visible=((0x0==0x0))
_Kd4r.Visible=(((0x1-0x1)==0x2))
PuA.Frame.BackgroundTransparency=(0x27f-0x27f)
y6JF.Position=UDim2 .new((0x37f-0x37f),(0x0-0x0),-(0x84-0x83),(0x324-0x309))
end)
end
})
local XZ5u,kcjse,lNYq,_guDhK
do
local Vq57=19357
while Vq57~=29339 do
if Vq57==19357 then
XZ5u=(((1+1)==0x1))
Vq57=18719
elseif Vq57==18719 then
kcjse=(0x3e-0x2e)
Vq57=27466
elseif Vq57==27466 then
lNYq=nil
Vq57=16254
elseif Vq57==16254 then
_guDhK=nil
Vq57=29339
else
Vq57=29339
end
end
end
if wj3(1)~=2762841608 then error(0x98fe) end
_hTEKA:Toggle({
Title=(p2G4[144]),
Desc="",
Value=((2<1)),
Callback=function(GW5Oo)
XZ5u=GW5Oo
if GW5Oo then
local _T6kNE=game.Players.LocalPlayer.Character
local _JUu=_T6kNE and _T6kNE:FindFirstChild((p2G4[145]))
if _JUu then
if _guDhK==nil then
_guDhK=_JUu.WalkSpeed
end
_JUu.WalkSpeed=kcjse
end
lNYq=game:GetService((p2G4[146])).Heartbeat:Connect(function()
local _CRa4i=game.Players.LocalPlayer.Character
local QBBF=_CRa4i and _CRa4i:FindFirstChild((p2G4[147]))
if QBBF and QBBF.WalkSpeed~=kcjse then
QBBF.WalkSpeed=kcjse
end
end)
print((p2G4[148]),kcjse)
else
if lNYq then
lNYq:Disconnect()
lNYq=nil
end
local K65=game.Players.LocalPlayer.Character
local Xx1hG=K65 and K65:FindFirstChild((p2G4[149]))
if Xx1hG then
if _guDhK then
Xx1hG.WalkSpeed=_guDhK
_guDhK=nil
end
end
print((p2G4[150]))
end
end
})
_hTEKA:Slider({
Title=(p2G4[151]),
Desc="",
Step=(0x34d-0x34c),
Value={
Default=(0xd0-0xc0),
Min=(0x2*0x2+0xc),
Max=(0x13*0x2+0x1ce)
},
Callback=function(_Nj8N)
print((p2G4[152]),_Nj8N)
kcjse=_Nj8N
if XZ5u then
local r2w=game.Players.LocalPlayer.Character
local K0B=r2w and r2w:FindFirstChild((p2G4[153]))
if K0B then
K0B.WalkSpeed=_Nj8N
end
end
end
})
_hTEKA:Toggle({
Title=(p2G4[154]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(m948g)
local j2A=game:GetService((p2G4[155])).LocalPlayer
local X8Ea6=game:GetService((p2G4[156]))
local _ggcN=j2A.Character
if m948g then
if _G.NoclipConnection then _G.NoclipConnection:Disconnect()end
if _G.CharacterAddedConnection then _G.CharacterAddedConnection:Disconnect()end
if _ggcN then
for aBM9,dNecR in ipairs(_ggcN:GetDescendants())do
if dNecR:IsA((p2G4[157]))then
dNecR.CanCollide=((0x0==0x1))
end
end
end
_G.NoclipConnection=X8Ea6 .Stepped:Connect(function()
local _SjHp=j2A.Character
if _SjHp then
for _wCn,_JE8r in ipairs(_SjHp:GetDescendants())do
if _JE8r:IsA((p2G4[158]))then
_JE8r.CanCollide=((not(0x0==0x0)))
end
end
end
end)
_G.CharacterAddedConnection=j2A.CharacterAdded:Connect(function(mLrjb)
task.wait((0.5*1.0))
if m948g then
for _X6q,dx8x in ipairs(mLrjb:GetDescendants())do
if dx8x:IsA((p2G4[159]))then
dx8x.CanCollide=((2<1))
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
if _ggcN then
for DKz,oIWz in ipairs(_ggcN:GetDescendants())do
if oIWz:IsA((p2G4[160]))then
oIWz.CanCollide=(((0x1+0x0)==0x1))
end
end
end
end
end
})
if(((RLt(987,1632,3)%29)==0x19))then local yuaB=0 yuaB=yuaB+1 end
_hTEKA:Toggle({
Title=(p2G4[161]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(kgj)
if kgj then
if _G.JumpConnection then
_G.JumpConnection:Disconnect()
_G.JumpConnection=nil
end
_G.JumpConnection=game:GetService((p2G4[162])).JumpRequest:Connect(function()
local _T8R=game:GetService((p2G4[163])).LocalPlayer
local xQS=_T8R.Character
if xQS then
local LX9m=xQS:FindFirstChildOfClass((p2G4[164]))
if LX9m then
LX9m:ChangeState(Enum.HumanoidStateType.Jumping)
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
local BHX,xKwWJ,GtTVm,Ibhk,_JbW,g1N,NHv
do
local h9ag=12831
while h9ag~=22572 do
if h9ag==12831 then
BHX=game:GetService((p2G4[165]))
h9ag=15067
elseif h9ag==15067 then
xKwWJ=BHX.LocalPlayer
h9ag=21529
elseif h9ag==21529 then
GtTVm=game:GetService((p2G4[166]))
h9ag=23978
elseif h9ag==23978 then
Ibhk=(0x1a*0x2+0x12)
h9ag=17768
elseif h9ag==17768 then
_JbW=(((0x1-0x1)==0x2))
h9ag=18357
elseif h9ag==18357 then
g1N=Ibhk
h9ag=13978
elseif h9ag==13978 then
NHv=nil
h9ag=22572
else
h9ag=22572
end
end
end
if(((RLt(1604,4014,2)%23)==0xf))then local guxA=0 guxA=guxA+1 end
local function _L82(AXCA)
if((RLt(1536,2931,3)%38)>=0x26)then end
local _V7t=workspace.CurrentCamera
if _V7t then
_V7t.FieldOfView=AXCA
end
end
local function x5r()
if(((RLt(4013,2396,5)%97)==0x50))then local dKoM=0 dKoM=dKoM+1 end
if _JbW then
_L82(g1N)
else
_L82(Ibhk)
end
end
_hTEKA:Toggle({
Title=(p2G4[167]),
Desc="",
Value=((2<1)),
Callback=function(ObFPn)
_JbW=ObFPn
if ObFPn then
_L82(g1N)
if not NHv then
NHv=xKwWJ.CharacterAdded:Connect(x5r)
end
else
_L82(Ibhk)
if NHv then
NHv:Disconnect()
NHv=nil
end
end
end
})
if(((RLt(631,3402,1)%65)==0x30))then end
_hTEKA:Slider({
Title=(p2G4[168]),
Desc="",
Step=(0xe2-0xe1),
Value={
Default=Ibhk,
Min=(0x4ec//0x12),
Max=(0x12c0-0x1248)
},
Callback=function(inTLF)
g1N=inTLF
if _JbW then
_L82(inTLF)
end
end
})
_hTEKA:Toggle({
Title=(p2G4[169]),
Desc="",
Value=((2<1)),
Callback=function(qGCw)
if qGCw then
game.Lighting.Ambient=Color3 .new(((1+0x221)-0x221),(0x7c-0x7b),(0x26-0x25))
else
game.Lighting.Ambient=Color3 .new((0.3*2/2),(0.3*2/2),(0.3*1.0))
end
end
})
if wj3(2)~=88217880 then error(0xd781) end
_hTEKA:Button({
Title=(p2G4[170]),
Desc="",
Callback=function()
local ceT4=game:GetService((p2G4[171]))
local n1T=game:GetService((p2G4[172]))
local Oauo=ceT4 .LocalPlayer
local function QET()
local ghA7=Oauo.Character
if not ghA7 or not ghA7 .Parent then
ghA7=Oauo.CharacterAdded:Wait()
end
return ghA7
end
local xFH=QET()
local xSMV7=xFH:WaitForChild((p2G4[173]))
local uYeQD=xFH:WaitForChild((p2G4[174]))
local _PLYWx=Oauo:WaitForChild((p2G4[175]))
for _plh,iP9 in pairs(_PLYWx:GetChildren())do
if iP9 .Name==(p2G4[176])then
iP9:Destroy()
end
end
local TauW=Instance.new((p2G4[177]))
TauW.Name=(p2G4[178])
TauW.Parent=_PLYWx
local Xeh=Instance.new((p2G4[179]))
Xeh.Size=UDim2 .new((0x95-0x95),(0x12f-0xcb),(0x30b-0x30b),(0x12c//0x6))
Xeh.Position=UDim2 .new((0.5*1.0),-(0x3*0x2+0x2c),(0.1+0x0),(0x2da-0x2da))
Xeh.Text=(p2G4[180])
Xeh.BackgroundColor3=Color3 .fromRGB((0x3f*0x2+0x81),(0x66-0x66),(0x0-0x0))
Xeh.Parent=TauW
local _a3Upn=(((0x1-0x1)==0x2))
local hQu=nil
local _V40={}
local function _VzV()
_V40={}
for BsFb,_WDb in ipairs(xFH:GetDescendants())do
if _WDb:IsA((p2G4[181]))then
table.insert(_V40,{_WDb,_WDb.Transparency})
_WDb.Transparency=(0.5*1.0)
end
end
end
local function Zh6c()
for _JJZZU,aqTN in ipairs(_V40)do
local Ps7gO=aqTN[((1+0x2e)-0x2e)]
local _YqwK=aqTN[(0x1ac-0x1aa)]
if Ps7gO and Ps7gO.Parent then
Ps7gO.Transparency=_YqwK
end
end
_V40={}
end
local function iXM()
if hQu then return end
_VzV()
hQu=n1T.Heartbeat:Connect(function()
if not uYeQD or not uYeQD.Parent then
return
end
local fxLb=uYeQD.CFrame
local ZhY=fxLb*CFrame.new((0x365-0x365),-(0x31041-0x301),(0x5d-0x5d))
uYeQD.CFrame=ZhY
xSMV7 .CameraOffset=ZhY:ToObjectSpace(CFrame.new(fxLb.Position)).Position
n1T.RenderStepped:Wait()
uYeQD.CFrame=fxLb
xSMV7 .CameraOffset=Vector3 .new((0x0-0x0),(0x0-0x0),(0x0-0x0))
end)
end
local function qhbI()
if hQu then
hQu:Disconnect()
hQu=nil
end
Zh6c()
if uYeQD and uYeQD.Parent then
uYeQD.CFrame=uYeQD.CFrame
end
if xSMV7 then
xSMV7 .CameraOffset=Vector3 .new((0x287-0x287),(0x2c2-0x2c2),(0x2ef-0x2ef))
end
end
local function _GWma9()
_a3Upn=_ie9({11,1,19},{},_a3Upn)
if _a3Upn then
iXM()
Xeh.Text=(p2G4[182])
Xeh.BackgroundColor3=Color3 .fromRGB((0x1b7-0x1b7),(0x10ef//0x11),(0x199-0x199))
else
qhbI()
Xeh.Text=(p2G4[183])
Xeh.BackgroundColor3=Color3 .fromRGB((0x58*0x2+0x4f),(0x30-0x30),(0x30e-0x30e))
end
end
Xeh.MouseButton1Click:Connect(_GWma9)
Oauo.CharacterAdded:Connect(function(otj)
xFH=otj
xSMV7=xFH:WaitForChild((p2G4[184]))
uYeQD=xFH:WaitForChild((p2G4[185]))
if _a3Upn then
qhbI()
iXM()
end
end)
end
})
_hTEKA:Button({
Title=(p2G4[186]),
Callback=function()
local _XzG8X=Instance.new((p2G4[187]))
local RFxXz=Instance.new((p2G4[188]))
local _YD3=Instance.new((p2G4[189]))
local _LI10x=Instance.new((p2G4[190]))
local dnIG=Instance.new((p2G4[191]))
local D54x=Instance.new((p2G4[192]))
local _R0Je7=Instance.new((p2G4[193]))
local nVb=Instance.new((p2G4[194]))
local vRzID=Instance.new((p2G4[195]))
local cXFu=Instance.new((p2G4[196]))
local _LOwue=Instance.new((p2G4[197]))
local _JDM=Instance.new((p2G4[198]))
local _bA1S=Instance.new((p2G4[199]))
local _VjJ=Instance.new((p2G4[200]))
local qbX=Instance.new((p2G4[201]))
local KIBGd=Instance.new((p2G4[202]))
_XzG8X.Name=(p2G4[203])
_XzG8X.Parent=game.CoreGui
_XzG8X.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
RFxXz.Name=(p2G4[204])
RFxXz.Parent=_XzG8X
RFxXz.Active=(((2-1)==0x1))
RFxXz.BackgroundColor3=Color3 .fromRGB((0xa2-0xa2),(0x35c-0x2c6),(0x189-0xca))
RFxXz.BorderSizePixel=(0x1f9-0x1f9)
RFxXz.Draggable=(((0x1+0x0)==0x1))
RFxXz.Position=UDim2 .new((0.482438415*1.0),(0x2b5-0x2b5),(0.454874992*2/2),(0x1d6-0x1d6))
RFxXz.Size=UDim2 .new((0x0-0x0),(0x256-0x169),((0+0x2da)-0x2da),((27+0x34e)-0x34e))
_YD3 .Name=(p2G4[205])
_YD3 .Parent=RFxXz
_YD3 .BackgroundColor3=Color3 .fromRGB(((80+0x30)-0x30),(0x384-0x334),(0x5a0-0x550))
_YD3 .BorderSizePixel=(0x1ea-0x1ea)
_YD3 .Draggable=(((2-1)==0x1))
_YD3 .Position=UDim2 .new(-(0.00200000009*1.0),(0x16-0x16),(0.989000022*2/2),(0x28f-0x28f))
_YD3 .Size=UDim2 .new(((0+0x286)-0x286),(0x5e*0x2+0x31),(0x240-0x240),(0x282-0x1f7))
_LI10x.Name=(p2G4[206])
_LI10x.Parent=_YD3
_LI10x.BackgroundColor3=Color3 .fromRGB((0x2ab-0x2ab),(0x384//0x6),(0x1d*0x2+0x85))
_LI10x.BorderSizePixel=(0x15c-0x15c)
_LI10x.Position=UDim2 .new(-(0.000210968778*2/2),(0x100-0x100),-(0.00395679474*2/2),(0x0-0x0))
_LI10x.Size=UDim2 .new(((0+0x2d1)-0x2d1),(0xcf6-0xc09),(0x2f9-0x2f9),(0x31c-0x301))
_LI10x.Font=Enum.Font.SourceSans
_LI10x.Text=(p2G4[207])
_LI10x.TextColor3=Color3 .fromRGB((0x6e*0x2+0x23),(0x30*0x2+0x9f),(0x48*0x2+0x6f))
_LI10x.TextScaled=((not(0x1==0x0)))
_LI10x.TextSize=(14.0*2/2)
_LI10x.TextWrapped=((not(0x1==0x0)))
dnIG.Name=(p2G4[208])
dnIG.Parent=_YD3
dnIG.BackgroundColor3=Color3 .fromRGB((0xa*0x2+0x2b),(0x762-0x723),(0x89d//0x23))
dnIG.BorderColor3=Color3 .fromRGB((0x257-0x257),((0+0x2fd)-0x2fd),(0x27e-0x1bf))
dnIG.BorderSizePixel=(0x0-0x0)
dnIG.Position=UDim2 .new((0.445025861*2/2),(0x0-0x0),(0.402877688*2/2),(0x0-0x0))
dnIG.Size=UDim2 .new((0x9a-0x9a),(0x39a-0x32b),(0x269-0x269),(0x239-0x218))
dnIG.Font=Enum.Font.SourceSans
dnIG.PlaceholderColor3=Color3 .fromRGB((0x32*0x2+0x9b),((255+0x152)-0x152),(0x10e-0xf))
dnIG.Text=(p2G4[209])
dnIG.TextColor3=Color3 .fromRGB((0x64*0x2+0x37),((255+0x6d)-0x6d),((255+0xbd)-0xbd))
dnIG.TextScaled=(((0x1+0x0)==0x1))
dnIG.TextSize=(14.0*2/2)
dnIG.TextWrapped=((not(0x1==0x0)))
D54x.Name=(p2G4[210])
D54x.Parent=_YD3
D54x.BackgroundColor3=Color3 .fromRGB((0x79-0x79),(0x342-0x2ac),(0x30a-0x24b))
D54x.BorderSizePixel=(0x1a6-0x1a6)
D54x.Position=UDim2 .new((0.0759493634+0x0),(0xf2-0xf2),(0.705797076*1.0),((0+0x329)-0x329))
D54x.Size=UDim2 .new((0x2d2-0x2d2),(0xf8c//0x14),(0x28-0x28),(0x46-0x26))
D54x.Font=Enum.Font.SourceSans
D54x.Text=(p2G4[211])
D54x.TextColor3=Color3 .fromRGB((0x373-0x274),(0x1de2-0x1ce3),(0x11ee-0x10ef))
D54x.TextScaled=(((2-1)==0x1))
D54x.TextSize=(14.0*1.0)
D54x.TextWrapped=((not(0x1==0x0)))
D54x.MouseButton1Click:Connect(function()
local krk=game.Players.LocalPlayer.Character.HumanoidRootPart
D54x.Visible=(((0x1-0x1)==0x2))
vRzID.Text=(p2G4[212])
vRzID.TextColor3=Color3 .fromRGB((0x2bc-0x2bc),(0x25da//0x26),(0x365-0x365))
cXFu.Visible=(((2-1)==0x1))
_VjJ.Visible=(((2-1)==0x1))
local XIJP=Instance.new((p2G4[213]),krk)
local NaC=Instance.new((p2G4[214]),krk)
XIJP.MaxForce=Vector3 .new(math.huge,math.huge,math.huge)
game:GetService((p2G4[215])).RenderStepped:connect(function()
NaC.MaxTorque=Vector3 .new(math.huge,math.huge,math.huge)
NaC.D=(0x29a*0x2+0xe54)
NaC.P=(0x186a9-0x9)
NaC.CFrame=game.Workspace.CurrentCamera.CFrame
end)
end)
_R0Je7 .Name=(p2G4[216])
_R0Je7 .Parent=_YD3
_R0Je7 .BackgroundColor3=Color3 .fromRGB((0xb3-0x63),(0x190//0x5),(0x387-0x337))
_R0Je7 .BorderSizePixel=(0x37d-0x37d)
_R0Je7 .Position=UDim2 .new((0.0759493634*1.0),((0+0x1e2)-0x1e2),(0.402877688+0x0),(0x22b-0x22b))
_R0Je7 .Size=UDim2 .new(((0+0x1f5)-0x1f5),(0x112-0xbb),((0+0x85)-0x85),(0x3a0-0x380))
_R0Je7 .ZIndex=(0x2c-0x2c)
_R0Je7 .Font=Enum.Font.SourceSans
_R0Je7 .Text=(p2G4[217])
_R0Je7 .TextColor3=Color3 .fromRGB((0x14eb//0x15),(0x1fe0-0x1ee1),(0x4fb-0x3fc))
_R0Je7 .TextScaled=((0x0==0x0))
_R0Je7 .TextSize=(14.0*2/2)
_R0Je7 .TextWrapped=(((0x1+0x0)==0x1))
nVb.Name=(p2G4[218])
nVb.Parent=_YD3
nVb.BackgroundColor3=Color3 .fromRGB((0x3bd-0x36d),(0x11*0x2+0x2e),((80+0x1ae)-0x1ae))
nVb.BorderSizePixel=(0x0-0x0)
nVb.Position=UDim2 .new((0.299983799*1.0),(0x75-0x75),(0.239817441+0x0),((0+0x156)-0x156))
nVb.Size=UDim2 .new((0xeb-0xeb),(0x3ce-0x379),(0x19c-0x19c),(0xd2-0xc3))
nVb.Font=Enum.Font.SourceSans
nVb.Text=(p2G4[219])
nVb.TextColor3=Color3 .fromRGB((0xc*0x2+0xe7),(0x29b-0x19c),(0x1e4-0xe5))
nVb.TextScaled=(((2-1)==0x1))
nVb.TextSize=(14.0*2/2)
nVb.TextWrapped=((0x0==0x0))
vRzID.Name=(p2G4[220])
vRzID.Parent=_YD3
vRzID.BackgroundColor3=Color3 .fromRGB((0x10e-0xbe),((80+0x60)-0x60),(0xdf-0x8f))
vRzID.BorderSizePixel=((0+0x2eb)-0x2eb)
vRzID.Position=UDim2 .new((0.546535194*2/2),(0x58-0x58),(0.239817441+0x0),(0x1d4-0x1d4))
vRzID.Size=UDim2 .new((0xa3-0xa3),(0xbd//0x7),(0x0-0x0),(0x6*0x2+0x3))
vRzID.Font=Enum.Font.SourceSans
vRzID.Text=(p2G4[221])
vRzID.TextColor3=Color3 .fromRGB((0x54*0x2+0x57),(0x1ac-0x1ac),((0+0x2ce)-0x2ce))
vRzID.TextScaled=(((0x1+0x0)==0x1))
vRzID.TextSize=(14.0*2/2)
vRzID.TextWrapped=(((0x1+0x0)==0x1))
cXFu.Name=(p2G4[222])
cXFu.Parent=_YD3
cXFu.BackgroundColor3=Color3 .fromRGB((0x2aa-0x2aa),((150+0x31f)-0x31f),(0xeec//0x14))
cXFu.BorderSizePixel=(0x196-0x196)
cXFu.Position=UDim2 .new((0.0759493634*2/2),(0x0-0x0),(0.705797076+0x0),(0x92-0x92))
cXFu.Size=UDim2 .new((0x9e-0x9e),(0x430-0x369),(0x337-0x337),(0xf*0x2+0x2))
cXFu.Visible=((2<1))
cXFu.Font=Enum.Font.SourceSans
cXFu.Text=(p2G4[223])
cXFu.TextColor3=Color3 .fromRGB((0x8f7-0x7f8),(0x6f9-0x5fa),(0x344-0x245))
cXFu.TextScaled=((1<2))
cXFu.TextSize=(14.0+0x0)
cXFu.TextWrapped=(((0x1+0x0)==0x1))
cXFu.MouseButton1Click:Connect(function()
local KKKaJ=game.Players.LocalPlayer.Character.HumanoidRootPart
D54x.Visible=((not(0x1==0x0)))
vRzID.Text=(p2G4[224])
vRzID.TextColor3=Color3 .fromRGB((0x382-0x283),(0x58-0x58),(0x0-0x0))
wait()
cXFu.Visible=((2<1))
_VjJ.Visible=((0x0==0x1))
KKKaJ:FindFirstChildOfClass((p2G4[225])):Destroy()
KKKaJ:FindFirstChildOfClass((p2G4[226])):Destroy()
end)
_LOwue.Name=(p2G4[227])
_LOwue.Parent=RFxXz
_LOwue.BackgroundColor3=Color3 .fromRGB((0x333-0x333),(0x3ef-0x359),(0x1f*0x2+0x81))
_LOwue.BorderSizePixel=(0x1ba-0x1ba)
_LOwue.Size=UDim2 .new((0x37b-0x37b),(0x296-0x25d),(0x2b4-0x2b4),(0xf3-0xd8))
_LOwue.Font=Enum.Font.SourceSans
_LOwue.Text=(p2G4[228])
_LOwue.TextColor3=Color3 .fromRGB((0x73*0x2+0x19),(0x5d*0x2+0x45),(0x3db-0x2dc))
_LOwue.TextScaled=(((2-1)==0x1))
_LOwue.TextSize=(14.0*1.0)
_LOwue.TextWrapped=((0x0==0x0))
_JDM.Name=(p2G4[229])
_JDM.Parent=RFxXz
_JDM.BackgroundColor3=Color3 .fromRGB((0x36-0x36),(0x347-0x2b1),((191+0xea)-0xea))
_JDM.BorderSizePixel=(0x21e-0x21e)
_JDM.Position=UDim2 .new((0.875*2/2),(0x0-0x0),((0+0x8b)-0x8b),(0x0-0x0))
_JDM.Size=UDim2 .new((0x11-0x11),(0x360//0x20),(0x338-0x338),(0xa*0x2+0x7))
_JDM.Font=Enum.Font.SourceSans
_JDM.Text=(p2G4[230])
_JDM.TextColor3=Color3 .fromRGB((0x165-0x66),(0xef1//0xf),(0x24db//0x25))
_JDM.TextScaled=((not(0x1==0x0)))
_JDM.TextSize=(14.0+0x0)
_JDM.TextWrapped=((1<2))
_JDM.MouseButton1Click:Connect(function()
_XzG8X:Destroy()
end)
_bA1S.Name=(p2G4[231])
_bA1S.Parent=RFxXz
_bA1S.BackgroundColor3=Color3 .fromRGB(((0+0x327)-0x327),(0x121-0x8b),((191+0xcc)-0xcc))
_bA1S.BorderSizePixel=(0x248-0x248)
_bA1S.Position=UDim2 .new((0.75+0x0),(0x0-0x0),(0x188-0x188),(0x2da-0x2da))
_bA1S.Size=UDim2 .new((0x294-0x294),((27+0x29f)-0x29f),(0x58-0x58),((27+0x125)-0x125))
_bA1S.Font=Enum.Font.SourceSans
_bA1S.Text=(p2G4[232])
_bA1S.TextColor3=Color3 .fromRGB((0x3b*0x2+0x89),(0x17e8//0x18),(0x16e9-0x15ea))
_bA1S.TextScaled=(((0x1+0x0)==0x1))
_bA1S.TextSize=(14.0*1.0)
_bA1S.TextWrapped=((not(0x1==0x0)))
function Mini()
if _bA1S.Text==(p2G4[233])then
_bA1S.Text=(p2G4[234])
_YD3 .Visible=((0x0==0x1))
elseif _bA1S.Text==(p2G4[235])then
_bA1S.Text=(p2G4[236])
_YD3 .Visible=((0x0==0x0))
end
end
_bA1S.MouseButton1Click:Connect(Mini)
_VjJ.Name=(p2G4[237])
_VjJ.Parent=_XzG8X
_VjJ.BackgroundColor3=Color3 .fromRGB((0x2d4-0x2d4),(0x2a8-0x2a8),((0+0xc3)-0xc3))
_VjJ.BorderSizePixel=(0x1fe-0x1fe)
_VjJ.Position=UDim2 .new((0.117647067*1.0),(0x0-0x0),(0.550284624*2/2),(0x2ed-0x2ed))
_VjJ.Size=UDim2 .new((0.148000002*1.0),((0+0x2b5)-0x2b5),(0.314999998*2/2),(0x144-0x144))
_VjJ.Visible=(((0x1-0x1)==0x2))
_VjJ.Active=(((0x1+0x0)==0x1))
_VjJ.Draggable=(((2-1)==0x1))
qbX.Name=(p2G4[238])
qbX.Parent=_VjJ
qbX.BackgroundColor3=Color3 .fromRGB((0x0-0x0),(0xb22-0xa8c),(0x3b5-0x2f6))
qbX.BorderSizePixel=(0x384-0x384)
qbX.Position=UDim2 .new((0.134719521*2/2),(0x1b1-0x1b1),(0.0152013302*2/2),(0x222-0x222))
qbX.Size=UDim2 .new((0.708999991+0x0),(0xc7-0xc7),(0.499000013*2/2),(0xde-0xde))
qbX.Font=Enum.Font.SourceSans
qbX.Text=(p2G4[239])
qbX.TextColor3=Color3 .fromRGB(((255+0xba)-0xba),(0x29*0x2+0xad),(0x2fd//0x3))
qbX.TextScaled=((1<2))
qbX.TextSize=(14.0*1.0)
qbX.TextWrapped=((not(0x1==0x0)))
qbX.TouchLongPress:Connect(function()
local AGjd=game.Players.LocalPlayer.Character.HumanoidRootPart
AGjd.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*dnIG.Text
wait((0.1+0x0))
AGjd.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*dnIG.Text
wait((0.1*1.0))
AGjd.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*dnIG.Text
wait((0.1*1.0))
AGjd.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*dnIG.Text
wait((0.1+0x0))
AGjd.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*dnIG.Text
wait((0.1+0x0))
AGjd.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*dnIG.Text
wait((0.1*2/2))
AGjd.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*dnIG.Text
wait((0.1*1.0))
AGjd.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*dnIG.Text
wait((0.1+0x0))
AGjd.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*dnIG.Text
wait((0.1+0x0))
AGjd.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*dnIG.Text
wait((0.1*1.0))
AGjd.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*((0+0x2fa)-0x2fa)
end)
qbX.MouseButton1Click:Connect(function()
local e0q=game.Players.LocalPlayer.Character.HumanoidRootPart
e0q.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*dnIG.Text
wait((0.1*1.0))
e0q.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*dnIG.Text
wait((0.1*2/2))
e0q.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*dnIG.Text
wait((0.1*1.0))
e0q.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*dnIG.Text
wait((0.1*2/2))
e0q.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*dnIG.Text
wait((0.1*2/2))
e0q.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*dnIG.Text
wait((0.1+0x0))
e0q.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*dnIG.Text
wait((0.1*2/2))
e0q.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*dnIG.Text
wait((0.1+0x0))
e0q.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*dnIG.Text
wait((0.1*1.0))
e0q.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*dnIG.Text
wait((0.1*2/2))
e0q.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*((0+0x6c)-0x6c)
end)
KIBGd.Name=(p2G4[240])
KIBGd.Parent=_VjJ
KIBGd.BackgroundColor3=Color3 .fromRGB(((0+0x1da)-0x1da),((150+0x239)-0x239),(0x24*0x2+0x77))
KIBGd.BorderSizePixel=((0+0x2d3)-0x2d3)
KIBGd.Position=UDim2 .new((0.134000003+0x0),(0x148-0x148),(0.479999989*2/2),(0x75-0x75))
KIBGd.Rotation=(180.0*2/2)
KIBGd.Size=UDim2 .new((0.708999991*2/2),((0+0x3e)-0x3e),(0.499000013*1.0),(0x0-0x0))
KIBGd.Font=Enum.Font.SourceSans
KIBGd.Text=(p2G4[241])
KIBGd.TextColor3=Color3 .fromRGB(((255+0x2ee)-0x2ee),(0x37*0x2+0x91),((255+0x20c)-0x20c))
KIBGd.TextScaled=((1<2))
KIBGd.TextSize=(14.0+0x0)
KIBGd.TextWrapped=(((2-1)==0x1))
KIBGd.TouchLongPress:Connect(function()
local mii=game.Players.LocalPlayer.Character.HumanoidRootPart
mii.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-dnIG.Text
wait((0.1*1.0))
mii.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-dnIG.Text
wait((0.1*2/2))
mii.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-dnIG.Text
wait((0.1*1.0))
mii.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-dnIG.Text
wait((0.1*2/2))
mii.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-dnIG.Text
wait((0.1*2/2))
mii.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-dnIG.Text
wait((0.1*1.0))
mii.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-dnIG.Text
wait((0.1*2/2))
mii.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-dnIG.Text
wait((0.1*2/2))
mii.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-dnIG.Text
wait((0.1*1.0))
mii.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-dnIG.Text
wait((0.1+0x0))
mii.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x24e-0x24e)
end)
KIBGd.MouseButton1Click:Connect(function()
local _lCk=game.Players.LocalPlayer.Character.HumanoidRootPart
wait((0.1*2/2))
_lCk.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-dnIG.Text
wait((0.1*1.0))
_lCk.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-dnIG.Text
wait((0.1+0x0))
_lCk.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-dnIG.Text
wait((0.1+0x0))
_lCk.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-dnIG.Text
wait((0.1+0x0))
_lCk.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-dnIG.Text
wait((0.1+0x0))
_lCk.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-dnIG.Text
wait((0.1*2/2))
_lCk.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-dnIG.Text
wait((0.1+0x0))
_lCk.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-dnIG.Text
wait((0.1*2/2))
_lCk.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*-dnIG.Text
wait((0.1+0x0))
_lCk.BodyVelocity.Velocity=game.Workspace.CurrentCamera.CFrame.LookVector*(0x2d8-0x2d8)
end)
end,
})
if wj3(3)~=473723485 then error(0x2064) end
_hTEKA:Button({
Title=(p2G4[242]),
Desc=(p2G4[243]),
Callback=function()
local E11wF=Instance.new((p2G4[244]))
E11wF.Name=(p2G4[245])
E11wF.Parent=game.Players.LocalPlayer:WaitForChild((p2G4[246]))
local _rCq=Instance.new((p2G4[247]))
_rCq.Name=(p2G4[248])
_rCq.Size=UDim2 .new((0x0-0x0),(0x157c-0x1482),((0+0x3b)-0x3b),(0x2c7-0x24f))
_rCq.Position=UDim2 .new((0.5+0x0),-(0x172-0xf5),(0.5*2/2),-((60+0xd1)-0xd1))
_rCq.BackgroundColor3=Color3 .fromRGB(((30+0x3d)-0x3d),(0x2d0-0x2b2),(0x13*0x2+0x2))
_rCq.BackgroundTransparency=(0.3+0x0)
_rCq.BorderSizePixel=(0x0-0x0)
_rCq.Active=(((2-1)==0x1))
_rCq.Draggable=((not(0x1==0x0)))
_rCq.Parent=E11wF
local _gpE=Instance.new((p2G4[249]))
_gpE.CornerRadius=UDim.new((0x22e-0x22e),(0xe0-0xd8))
_gpE.Parent=_rCq
local _tdys=Instance.new((p2G4[250]))
_tdys.Thickness=(0x6-0x5)
_tdys.Color=Color3 .fromRGB(((255+0x2be)-0x2be),(0x19c-0x9d),(0x445-0x346))
_tdys.Transparency=(0.6*2/2)
_tdys.Parent=_rCq
local gT6E=Instance.new((p2G4[251]))
gT6E.Name=(p2G4[252])
gT6E.Size=UDim2 .new((0x174-0x173),(0x3f-0x3f),(0x0-0x0),((30+0xfe)-0xfe))
gT6E.Position=UDim2 .new((0x2f7-0x2f7),(0x0-0x0),(0x72-0x72),(0x149-0x149))
gT6E.BackgroundTransparency=(0x1bc-0x1bb)
gT6E.Text=(p2G4[253])
gT6E.TextColor3=Color3 .fromRGB((0x1aa4-0x19c8),(0x2184//0x27),(0x478-0x379))
gT6E.TextScaled=(((0x1+0x0)==0x1))
gT6E.Font=Enum.Font.GothamBold
gT6E.Parent=_rCq
local y2t=Instance.new((p2G4[254]))
y2t.Name=(p2G4[255])
y2t.Size=UDim2 .new((0xf-0xe),-(0x294-0x280),(0x372-0x372),(0x50-0x28))
y2t.Position=UDim2 .new((0x190-0x190),(0x3*0x2+0x4),(0x23d-0x23d),((35+0x316)-0x316))
y2t.BackgroundTransparency=(0xf7-0xf6)
y2t.Text=(p2G4[256])
y2t.TextColor3=Color3 .fromRGB((0x188-0x89),(0x20df//0x21),(0x184-0x85))
y2t.TextSize=((18+0xd7)-0xd7)
y2t.Font=Enum.Font.GothamMedium
y2t.TextXAlignment=Enum.TextXAlignment.Left
y2t.Parent=_rCq
local zlI8=Instance.new((p2G4[257]))
zlI8 .Name=(p2G4[258])
zlI8 .Size=UDim2 .new(((0+0x1e1)-0x1e1),(0xaa0-0xa50),(0x63-0x63),(0x258//0x14))
zlI8 .Position=UDim2 .new((0.5+0x0),-((40+0x2a3)-0x2a3),(0x189-0x188),-(0x50//0x2))
zlI8 .BackgroundColor3=Color3 .fromRGB((0xd1-0x95),(0x187-0x14b),(0x38b-0x33b))
zlI8 .BackgroundTransparency=(0.3*1.0)
zlI8 .Text=(p2G4[259])
zlI8 .TextColor3=Color3 .fromRGB((0x4fb//0x5),((255+0x14a)-0x14a),(0xef1-0xdf2))
zlI8 .TextSize=((16+0x9b)-0x9b)
zlI8 .Font=Enum.Font.GothamMedium
zlI8 .AutoButtonColor=((2<1))
zlI8 .Parent=_rCq
local cmu=Instance.new((p2G4[260]))
cmu.CornerRadius=UDim.new((0x27b-0x27b),(0x3c-0x38))
cmu.Parent=zlI8
zlI8 .MouseEnter:Connect(function()
zlI8 .BackgroundTransparency=(0.1*1.0)
end)
zlI8 .MouseLeave:Connect(function()
zlI8 .BackgroundTransparency=(0.3*2/2)
end)
local WCGz=game.Players.LocalPlayer
local V0cH=WCGz.Character or WCGz.CharacterAdded:Wait()
local S0C6=V0cH:WaitForChild((p2G4[261]))
local function _jl8()
if S0C6 and S0C6 .Parent then
local LlQt=S0C6 .Position
y2t.Text=string.format((p2G4[262]),LlQt.X,LlQt.Y,LlQt.Z)
end
end
_jl8()
local yy9n=game:GetService((p2G4[263]))
local TQqT=yy9n.RenderStepped:Connect(_jl8)
WCGz.CharacterAdded:Connect(function(wya)
V0cH=wya
S0C6=V0cH:WaitForChild((p2G4[264]))
_jl8()
end)
zlI8 .MouseButton1Click:Connect(function()
local AFDV=y2t.Text
setclipboard(AFDV)
local _Q8wQQ=zlI8 .Text
zlI8 .Text=(p2G4[265])
zlI8 .TextColor3=Color3 .fromRGB((0xdac//0x23),(0x141-0x42),(0x578-0x514))
task.wait((0.8+0x0))
zlI8 .Text=_Q8wQQ
zlI8 .TextColor3=Color3 .fromRGB((0x160-0x61),(0x329-0x22a),(0x183-0x84))
end)
E11wF.AncestryChanged:Connect(function()
if not E11wF.Parent then
TQqT:Disconnect()
end
end)
local Z9k1=Instance.new((p2G4[266]))
Z9k1 .Name=(p2G4[267])
Z9k1 .Size=UDim2 .new((0x0-0x0),(0xa*0x2+0x4),(0x232-0x232),(0x2ba-0x2a2))
Z9k1 .Position=UDim2 .new(((1+0x1f)-0x1f),-(0x380//0x20),(0x175-0x175),(0x136-0x132))
Z9k1 .BackgroundTransparency=(0xc-0xb)
Z9k1 .Text=(p2G4[268])
Z9k1 .TextColor3=Color3 .fromRGB((0x6*0x2+0xbc),(0x708-0x640),(0x15e0-0x1518))
Z9k1 .TextSize=(0x197-0x185)
Z9k1 .Font=Enum.Font.GothamBold
Z9k1 .Parent=_rCq
Z9k1 .MouseButton1Click:Connect(function()
E11wF:Destroy()
end)
Z9k1 .MouseEnter:Connect(function()
Z9k1 .TextColor3=Color3 .fromRGB(((255+0x24c)-0x24c),(0x31*0x2+0x2),(0x960//0x18))
end)
Z9k1 .MouseLeave:Connect(function()
Z9k1 .TextColor3=Color3 .fromRGB((0xfa0//0x14),(0x1450-0x1388),(0x2de-0x216))
end)
end,
})
local cvtj=rSLD:Tab({
Title=(p2G4[269]),
Icon=(p2G4[270]),
})
local cvtj=cvtj:Section({Title=(p2G4[271]),Opened=(((2-1)==0x1))})
cvtj:Button({
Title=(p2G4[272]),
Callback=function()
PVNg(game:HttpGet((p2G4[273])))()
end,
})
if wj3(4)~=2054025928 then error(0xea4c) end
cvtj:Button({
Title=(p2G4[274]),
Callback=function()
PVNg(game:HttpGet((p2G4[275])))()
end,
})
if(((RLt(3192,399,2)%16)==0xe))then end
cvtj:Button({
Title=(p2G4[276]),
Callback=function()
PVNg(game:HttpGet((p2G4[277])))()
end,
})
cvtj:Button({
Title=(p2G4[278]),
Callback=function()
PVNg(game:HttpGet((p2G4[279])))()
end,
})
cvtj:Button({
Title=(p2G4[280]),
Callback=function()
PVNg(game:HttpGet((p2G4[281])))()
end,
})
cvtj:Button({
Title=(p2G4[282]),
Callback=function()
PVNg(game:HttpGet((p2G4[283])))()
end,
})
cvtj:Button({
Title=(p2G4[284]),
Callback=function()
PVNg(game:HttpGet((p2G4[285])))()
end,
})
if wj3(0)~=3004622803 then error(0xe394) end
cvtj:Button({
Title=(p2G4[286]),
Callback=function()
PVNg(game:HttpGet((p2G4[287])))()
end,
})
if(((RLt(271,2116,4)%89)==0x2d))then local aG8v=0 aG8v=aG8v+1 end
cvtj:Button({
Title=(p2G4[288]),
Callback=function()
PVNg(game:HttpGet((p2G4[289])))()
end,
})
local BHX,lnDR,_Uj5R,_EWA,_KTFJd,Zfp,JhHjV,LZDQu
do
local pBqx=24464
while pBqx~=32288 do
if pBqx==24464 then
BHX=game:GetService((p2G4[290]))
pBqx=27664
elseif pBqx==27664 then
lnDR=BHX.LocalPlayer
pBqx=28804
elseif pBqx==28804 then
_Uj5R=nil
pBqx=20917
elseif pBqx==20917 then
_EWA=(p2G4[291])
pBqx=26986
elseif pBqx==26986 then
_KTFJd=(0x37-0x32)
pBqx=16142
elseif pBqx==16142 then
Zfp=((not(0x0==0x0)))
pBqx=20501
elseif pBqx==20501 then
JhHjV=((not(0x0==0x0)))
pBqx=32288
else
pBqx=32288
end
end
end
if(((RLt(543,607,4)%82)==0x4c))then local Tv9=0 Tv9=Tv9+1 end
local function CAcQw()
local _xOBdJ={}
for _uoNN,_gfmzC in ipairs(BHX:GetPlayers())do
if _gfmzC~=lnDR then
table.insert(_xOBdJ,_gfmzC.Name)
end
end
return _xOBdJ
end
local function m78(_fh20T)
if not _fh20T or not _fh20T.Parent then return nil end
local _dOU=_fh20T.Character
if(((RLt(2539,3158,6)%77)==0x22))then end
if not _dOU then return nil end
if wj3(1)~=2762841608 then error(0xb7ae) end
return _dOU:FindFirstChild((p2G4[292]))
end
local function Wju(SfVd,Yx8,_xN1i)
if Yx8==(p2G4[293])then
return SfVd*CFrame.new(((0+0x10f)-0x10f),(0x0-0x0),-_xN1i)
elseif Yx8==(p2G4[294])then
return SfVd*CFrame.new((0x374-0x374),(0x259-0x259),_xN1i)
elseif Yx8==(p2G4[295])then
return SfVd*CFrame.new(-_xN1i,(0x0-0x0),(0x0-0x0))
elseif Yx8==(p2G4[296])then
return SfVd*CFrame.new(_xN1i,(0x383-0x383),(0xdc-0xdc))
elseif Yx8==(p2G4[297])then
return SfVd*CFrame.new((0x2ce-0x2ce),_xN1i,(0x15b-0x15b))
elseif Yx8==(p2G4[298])then
return SfVd*CFrame.new((0x0-0x0),-_xN1i,(0x0-0x0))
elseif Yx8==(p2G4[299])then
local jPS=tick()*math.rad((0x1e0-0x168))
if(((RLt(3523,2449,3)%65)==0x3f))then end
local _dkJ=SfVd.Position+Vector3 .new(math.cos(jPS)*_xN1i,(0x2e7-0x2e7),math.sin(jPS)*_xN1i)
if(((RLt(198,3279,4)%35)==0x3))then end
return CFrame.new(_dkJ,SfVd.Position)
end
return SfVd
end
local function _lwx()
if(((RLt(1425,166,1)%44)==0x2a))then end
if not _Uj5R or not _Uj5R.Parent then return end
if wj3(2)~=88217880 then error(0xe561) end
local _sJUq=m78(lnDR)
local _OBDp=m78(_Uj5R)
if wj3(3)~=473723485 then error(0x6c16) end
if not _sJUq or not _OBDp then return end
_sJUq.CFrame=Wju(_OBDp.CFrame,_EWA,_KTFJd)
end
local function _YBNRt()
if not _Uj5R or not _Uj5R.Parent then return end
if wj3(4)~=2054025928 then error(0xb7e5) end
local Nbx0=m78(lnDR)
if((RLt(1117,3668,1)%45)>=0x2d)then end
local xTO=m78(_Uj5R)
if not Nbx0 or not xTO then return end
if wj3(0)~=3004622803 then error(0xda96) end
xTO.CFrame=Wju(Nbx0 .CFrame,_EWA,_KTFJd)
end
if wj3(1)~=2762841608 then error(0xea12) end
local function Msp(ytUvu)
if wj3(2)~=88217880 then error(0x8591) end
local _Ns1=CAcQw()
if wj3(3)~=473723485 then error(0x3f4a) end
if LZDQu then
pcall(function()LZDQu:SetValues(_Ns1)end)
pcall(function()LZDQu:Refresh(_Ns1)end)
pcall(function()LZDQu:Refresh()end)
end
if wj3(4)~=2054025928 then error(0xf1bf) end
if not ytUvu then
_Nsu:Notify({
Title=(p2G4[300]),
Content=_ie9({7,1,11,1,2,7,2,15,15},{(p2G4[301]),(p2G4[302])},_Ns1),
Icon=(p2G4[303]),
Duration=(0x12d-0x12a),
})
end
end
if wj3(0)~=3004622803 then error(0x2114) end
local rEbF=rSLD:Tab({Title=(p2G4[304]),Icon=(p2G4[305])})
LZDQu=rEbF:Dropdown({
Title=(p2G4[306]),
Desc=(p2G4[307]),
Values=CAcQw(),
Value=nil,
Callback=function(pqfj)
if pqfj and pqfj~=""then
_Uj5R=BHX:FindFirstChild(pqfj)
else
_Uj5R=nil
end
end,
})
if((RLt(2885,2540,6)%57)>=0x39)then end
rEbF:Button({
Title=(p2G4[308]),
Desc=(p2G4[309]),
Callback=function()
Msp(((not(0x0==0x0))))
end,
})
rEbF:Dropdown({
Title=(p2G4[310]),
Desc=(p2G4[311]),
Values={(p2G4[312]),(p2G4[313]),(p2G4[314]),(p2G4[315]),(p2G4[316]),(p2G4[317]),(p2G4[318])},
Value=(p2G4[319]),
Callback=function(OSYrs)
_EWA=OSYrs
end,
})
if((RLt(726,197,2)%42)>=0x2a)then end
rEbF:Slider({
Title=(p2G4[320]),
Desc=(p2G4[321]),
Step=((1+0x5a)-0x5a),
Value={Min=((1+0x325)-0x325),Max=((100+0x236)-0x236),Default=(0x18e-0x189)},
Callback=function(wKR)
_KTFJd=wKR
end,
})
rEbF:Toggle({
Title=(p2G4[322]),
Desc="",
Value=((not(0x0==0x0))),
Callback=function(pSZHd)
if pSZHd and Zfp then return end
Zfp=pSZHd
if pSZHd then
task.spawn(function()
while Zfp do
_lwx()
task.wait((0x0-0x0))
end
end)
end
end,
})
if wj3(1)~=2762841608 then error(0xd3f7) end
rEbF:Button({
Title=(p2G4[323]),
Desc="",
Callback=function()
if not _Uj5R or not _Uj5R.Parent then
_Nsu:Notify({
Title=(p2G4[324]),
Content=(p2G4[325]),
Icon=(p2G4[326]),
Duration=(0x1e-0x1b),
})
return
end
if not m78(_Uj5R)then
_Nsu:Notify({
Title=(p2G4[327]),
Content=(p2G4[328]),
Icon=(p2G4[329]),
Duration=(0x15f-0x15c),
})
return
end
_lwx()
_Nsu:Notify({
Title=(p2G4[330]),
Content=(p2G4[331]),
Icon=(p2G4[332]),
Duration=(0xe-0xc),
})
end,
})
rEbF:Toggle({
Title=(p2G4[333]),
Desc=(p2G4[334]),
Value=((2<1)),
Callback=function(meIUO)
if meIUO and JhHjV then return end
JhHjV=meIUO
if meIUO then
task.spawn(function()
while JhHjV do
_YBNRt()
task.wait((0x147-0x147))
end
end)
end
end,
})
rEbF:Button({
Title=(p2G4[335]),
Desc=(p2G4[336]),
Callback=function()
if not _Uj5R or not _Uj5R.Parent then
_Nsu:Notify({
Title=(p2G4[337]),
Content=(p2G4[338]),
Icon=(p2G4[339]),
Duration=(0x21-0x1e),
})
return
end
if not m78(_Uj5R)then
_Nsu:Notify({
Title=(p2G4[340]),
Content=(p2G4[341]),
Icon=(p2G4[342]),
Duration=(0x1b//0x9),
})
return
end
_YBNRt()
_Nsu:Notify({
Title=(p2G4[343]),
Content=(p2G4[344]),
Icon=(p2G4[345]),
Duration=(0x3c-0x3a),
})
end,
})
local BHX,_Bjb,T9A,iJNPb,_Llg6N,E79Da
do
local OcH=28872
while OcH~=20351 do
if OcH==28872 then
BHX=game:GetService((p2G4[346]))
OcH=12070
elseif OcH==12070 then
_Bjb=""
OcH=13368
elseif OcH==13368 then
T9A=(p2G4[347])
OcH=14635
elseif OcH==14635 then
iJNPb=((0x0==0x1))
OcH=29743
elseif OcH==29743 then
_Llg6N=(0x1f-0x1f)
OcH=20722
elseif OcH==20722 then
E79Da=(0x67-0x67)
OcH=20351
else
OcH=20351
end
end
end
if(((RLt(576,2757,1)%72)==0x3f))then end
local function m78()
if wj3(2)~=88217880 then error(0x6b66) end
local i0fHu=BHX.LocalPlayer and BHX.LocalPlayer.Character
if wj3(3)~=473723485 then error(0x7d84) end
return i0fHu and i0fHu:FindFirstChild((p2G4[348]))
end
if(((RLt(1947,1621,1)%72)==0x23))then end
local function KmnjH(_eGK)
if not _eGK or _eGK==""then return nil end
if wj3(4)~=2054025928 then error(0x77af) end
local _amVz,ts8=pcall(function()
local EG0=PVNg((p2G4[349]).._eGK..(p2G4[350]))
return EG0 and EG0()
end)
if wj3(0)~=3004622803 then error(0xe38b) end
if _amVz and typeof(ts8)==(p2G4[351])then return ts8 end
if wj3(1)~=2762841608 then error(0x200d) end
local _GVAn={}
if((RLt(953,3655,1)%86)>=0x56)then end
for MvJep in string.gmatch(_eGK,(p2G4[352]))do
_GVAn[#_GVAn+(0x5b-0x5a)]=tonumber(MvJep)
end
if#_GVAn>=(0x37-0x34)then
return CFrame.new(_GVAn[(0x2b1-0x2b0)],_GVAn[((2+0x368)-0x368)],_GVAn[((3+0x362)-0x362)])
end
if(((RLt(946,1948,5)%61)==0x37))then end
return nil
end
if wj3(2)~=88217880 then error(0xca81) end
local function X3BBM(_S1dtA)
local HMIK=m78()
if wj3(3)~=473723485 then error(0x3f3c) end
if not HMIK then return((2<1))end
local BL9G=KmnjH(_Bjb)
if wj3(4)~=2054025928 then error(0x121c) end
if not BL9G then return((2<1))end
if T9A==(p2G4[353])and not _S1dtA then
E79Da=_ie9({11,1,7,1,5},{(0xd-0xc)},E79Da)
local _UmO,vtHJ1=E79Da,HMIK.CFrame
task.spawn(function()
for KaOt=(0x25c-0x25b),(0x30c//0x1a)do
if E79Da~=_UmO then return end
local cWKp=m78()
if not cWKp then return end
cWKp.CFrame=vtHJ1:Lerp(BL9G,KaOt/(0x78//0x4))
task.wait()
end
end)
else
HMIK.CFrame=BL9G
end
return(((0x1+0x0)==0x1))
end
local function WNTSx()
_Llg6N=_ie9({11,1,7,1,5},{(0xb-0xa)},_Llg6N)
local _f4x=_Llg6N
if(((RLt(1533,1666,6)%59)==0x26))then end
task.spawn(function()
while iJNPb and _Llg6N==_f4x do
X3BBM((((0x1+0x0)==0x1)))
task.wait(((0+0x79)-0x79))
end
end)
end
local function _V9blK(sUhp)
if((RLt(614,2894,6)%68)>=0x44)then end
if setclipboard then setclipboard(sUhp)
elseif toclipboard then toclipboard(sUhp)end
end
local _Mwuq=rSLD:Tab({
Title=(p2G4[354]),
Icon=(p2G4[355]),
})
_Mwuq:Code({
Title=(p2G4[356]),
Code=(p2G4[357])
})
local _Mwuq=_Mwuq:Section({
Title=(p2G4[358]),
Opened=(((0x1+0x0)==0x1)),
})
local BzC=_Mwuq:Input({
Title=(p2G4[359]),
Desc=(p2G4[360]),
Value="",
Placeholder=(p2G4[361]),
Callback=function(uID7v)
_Bjb=uID7v
end,
})
if wj3(0)~=3004622803 then error(0x917f) end
_Mwuq:Button({
Title=(p2G4[362]),
Desc="",
Callback=function()
if X3BBM()then
_Nsu:Notify({Title=(p2G4[363]),Content=_Bjb,Icon=(p2G4[364]),Duration=(0x1ab-0x1a9)})
else
_Nsu:Notify({Title=(p2G4[365]),Content=(p2G4[366]),Icon=(p2G4[367]),Duration=(0x60-0x5c)})
end
end,
})
_Mwuq:Toggle({
Title=(p2G4[368]),
Desc="",
Value=((0x0==0x1)),
Callback=function(KUXug)
iJNPb=KUXug
if KUXug then
WNTSx()
else
_Llg6N=_ie9({11,1,7,1,5},{(0x80-0x7f)},_Llg6N)
end
end,
})
_Mwuq:Dropdown({
Title=(p2G4[369]),
Desc="",
Values={(p2G4[370]),(p2G4[371])},
Value=(p2G4[372]),
Callback=function(_a87)
T9A=_a87
end,
})
_Mwuq:Button({
Title=(p2G4[373]),
Desc="",
Callback=function()
local _F5l=m78()
if not _F5l then return end
local DCC=_F5l.Position
local wO3H=string.format((p2G4[374]),DCC.X,DCC.Y,DCC.Z)
_V9blK(wO3H)
BzC:Set(wO3H)
_Nsu:Notify({Title=(p2G4[375]),Content=wO3H,Icon=(p2G4[376]),Duration=((3+0x48)-0x48)})
end,
})
if(((RLt(3240,471,5)%23)==0x11))then end
local BHX=game:GetService((p2G4[377]))
local _EgHQ=game:GetService((p2G4[378]))
local t16H={
[(p2G4[379])]={
Idle=(0x20229bf6e-0x1dd6fe89d),Idle2=(0x24b9de49-0xcd),Idle3=(0x34c85c18-0x226),
Walk=(0x24b9fd1a-0x2ba),Run=(0x15cbf32*0x2+0x22006afe),Jump=((616161997+0x27c)-0x27c),
Fall=(0xebd554a*0x2+0x73f2690),Swim=(0x2de86ab24//0x14),SwimIdle=(0xeac05f*0x2+0x22e47441),Climb=(0x24b9cd60-0x189),
},
[(p2G4[380])]={
Idle=(0x1ae2f2088//0xb),Idle2=(0x57fe091b4-0x558c4ff6f),Idle3=(0x16fd041a*0x2+0x6e095f5),
Walk=((656121766+0x28d)-0x28d),Run=(0x271b9521-0xdd),Jump=(0x271b927e-0x208),
Fall=(0x271b8a5a-0x2c4),Swim=(0x15ff854f1//0x9),SwimIdle=((656121397+0x356)-0x356),Climb=(0x2bb173e*0x2+0x21a5543b),
},
[(p2G4[381])]={
Idle=(0x24b8c5ad-0x31a),Idle2=(0x106921dc*0x2+0x3e6841f),Idle3=(0x20fd160c6//0xa),
Walk=(0x4971bcc4//0x2),Run=(0x59827a41e//0x27),Jump=(0x4bbd24087-0x4971974e0),
Fall=(0xbf2f0b1*0x2+0xcd2dccf),Swim=(0x24b8d611-0xcb),SwimIdle=(0x24b8dba6-0x21b),Climb=(0x3032743e3-0x2de6e89cc),
},
[(p2G4[382])]={
Idle=(0x2c43bff5-0xd),Idle2=(0x2c43c57d-0x210),Idle3=(0x18a83c16*0x2+0x376d9b4),
Walk=(0x15ce1591*0x2+0xa79e78),Run=(0x3fa16b276-0x3cdd2ed7c),Jump=(0x2c43c4bc-0x346),
Fall=(0x6920e421a//0x26),Swim=(0x31cc3f428//0x12),SwimIdle=(0x2c43ca7a-0x1b6),Climb=(0x5e0ff25d2//0x22),
},
[(p2G4[383])]={
Idle=(0x24b784f4-0x7a),Idle2=(0x496f132e0-0x47239a949),Idle3=(0x34dc7438-0x2fa),
Walk=(0x5051a8ce0-0x4e062ef40),Run=((616010382+0x2bd)-0x2bd),Jump=(0x24b78d53-0x6b),
Fall=((616005863+0x280)-0x280),Swim=(0x24b7979a-0xa5),SwimIdle=(0x378d7dd*0x2+0x1dc5eaeb),Climb=(0x14a733c89-0x125bbc408),
},
[(p2G4[384])]={
Idle=((616136790+0x1ba)-0x1ba),Idle2=(0x2de7e882c-0x2b9c5015d),Idle3=(0x76f0e7488-0x73a319bf6),
Walk=((616146177+0x17e)-0x17e),Run=(0x24b9937f-0x36f),Jump=((616139451+0x80)-0x80),
Fall=(0x24b97973-0xd4),Swim=(0x24b99a82-0x70),SwimIdle=(0x24b9a300-0x37c),Climb=((616133594+0x325)-0x325),
},
[(p2G4[385])]={
Idle=(0x285c8b7b6-0x24534a557),Idle2=(0x409423b1-0x7b),Idle3=(0x1851cd002-0x14442ad57),
Walk=(0x409482cd-0x2c3),Run=(0x409451fa-0x3d),Jump=(0x2c65e6228//0xb),
Fall=(0x24534559b//0x9),Swim=(0x285cb972e-0x245373b43),SwimIdle=(0x40946919-0x116),Climb=((1083439238+0xc8)-0xc8),
},
[(p2G4[386])]={
Idle=(0x2ea9373e-0xa4),Idle2=(0x1135dbf7*0x2+0xc3d8f3a),Idle3=(0x4cbdb0174//0x15),
Walk=((782843345+0x169)-0x169),Run=(0x25e980344//0xd),Jump=((782847020+0x285)-0x285),
Fall=(0xd5c9d5b*0x2+0x13f00f21),Swim=(0x3768ff252//0x13),SwimIdle=(0x2ea9477a-0x278),Climb=(0x4028b7cfe-0x3d3e23d21),
},
[(p2G4[387])]={
Idle=(0x363d950d-0x2a9),Idle2=(0x363da859-0x1f3),Idle3=((1018536639+0x16e)-0x16e),
Walk=(0x47316a1ee-0x43cd89a38),Run=(0x39a1bfac3-0x363de1930),Jump=(0xaec3084*0x2+0x20656051),
Fall=(0x39a15f656//0x11),Swim=(0x363dee58-0xda),SwimIdle=(0x363df8e7-0x9e),Climb=(0x363d78b9-0x10c),
},
[(p2G4[388])]={
Idle=(0x4222eb667-0x3efcaf6dc),Idle2=(0x3263c9e8-0x20),Idle3=(0x35b6a0b3-0x26c),
Walk=(0x1044afcc*0x2+0x11da7738),Run=((845386501+0x19f)-0x19f),Jump=(0x3263c521-0x1d7),
Fall=((845396048+0xc2)-0xc2),Swim=(0x3263d0cf-0x241),SwimIdle=(0x67ede52d7-0x64c7a7ee0),Climb=(0x3263aad1-0x22b),
},
[(p2G4[389])]={
Idle=(0x1b8ad58f4//0xc),Idle2=((616113536+0x9e)-0x9e),Idle3=(0x34c83618-0x1a9),
Walk=(0x24b94a4c-0x29d),Run=(0x404419d30-0x3df8869dc),Jump=(0x92e4b534-0x6e2b87e7),
Fall=(0xfc05e44*0x2+0x5385359),Swim=(0x4cb293c*0x2+0x1b22e9c8),SwimIdle=(0x19682f9*0x2+0x218c3c2b),Climb=(0x24b9062b-0x329),
},
[(p2G4[390])]={
Idle=(0x812080fa0//0x20),Idle2=(0x40908d52-0x1d5),Idle3=(0x1984d8ca*0x2+0xe7f3c40),
Walk=(0x408ffe0b-0xa8),Run=((1083216690+0xb4)-0xb4),Jump=(0x40909d97-0x22f),
Fall=(0x40902a41-0x326),Swim=(0x29adc4a*0x2+0x3b5af16b),SwimIdle=((1083225406+0x2c3)-0x2c3),Climb=((1083182000+0x296)-0x296),
},
[(p2G4[391])]={
Idle=(0x17ba997ae//0x9),Idle2=(0x2a310998-0x375),Idle3=(0x34c7cb5d-0xd9),
Walk=(0x51c0353c3//0x1f),Run=((707861613+0x271)-0x271),Jump=(0xa114359*0x2+0x160e76cc),
Fall=(0x66d68594c-0x64337b978),Swim=(0xa9e504b*0x2+0x14f4b5c5),SwimIdle=(0x2a319f23-0x178),Climb=((707826056+0x18c)-0x18c),
},
[(p2G4[392])]={
Idle=(0xc102fa6*0x2+0x1d04b0aa),Idle2=((891633237+0x164)-0x164),Idle3=(0x1b528cf29-0x176b543da),
Walk=((891636393+0x24e)-0x24e),Run=(0x21374ea9a-0x1de4f9ff1),Jump=(0x2946d8*0x2+0x34d29a52),
Fall=((891617961+0x120)-0x120),Swim=(0x35255952-0x1e0),SwimIdle=((891663592+0x9c)-0x9c),Climb=(0x3524e44f-0x346),
},
[(p2G4[393])]={
Idle=((750781874+0x30c)-0x30c),Idle2=(0x2cc00a45-0x113),Idle3=(0x20fceebf2-0x1db07078d),
Walk=((750785693+0x2b1)-0x2b1),Run=(0x37f010388//0x14),Jump=(0x5f180f0ec//0x22),
Fall=(0x53e7feb9c//0x1e),Swim=(0x6fe028a78//0x28),SwimIdle=(0x21900df20//0xc),Climb=(0x2cbffe97-0x9c),
},
[(p2G4[394])]={
Idle=(0x27321f5c-0x1ef),Idle2=(0x2731b18e-0x7),Idle3=(0x34c7a535-0x5),
Walk=(0x318ca84*0x2+0x20ffddf4),Run=(0x224b6f3d8//0xe),Jump=(0x3869e1f06//0x17),
Fall=(0x2732312f-0x1dd),Swim=((657560551+0x2c4)-0x2c4),SwimIdle=(0x27318862-0x1fb),Climb=(0x1612c1835-0x139ee4e68),
},
}
local tvyip={
(p2G4[395]),(p2G4[396]),(p2G4[397]),(p2G4[398]),
(p2G4[399]),(p2G4[400]),(p2G4[401]),(p2G4[402]),
(p2G4[403]),(p2G4[404]),(p2G4[405]),(p2G4[406]),
(p2G4[407]),(p2G4[408]),(p2G4[409]),(p2G4[410]),
}
local bTVm={
Idle=(0x3e6c0d8ca-0x3c87cf140),Idle2=(0x42348ced5-0x40504e62e),Idle3=(0x1e43e8b3-0x129),
Walk=((507777826+0x37f)-0x37f),Run=((507767714+0x206)-0x206),Jump=(0x1e43e2ab-0x1a3),
Fall=(0x1a7b6f0c0//0xe),Swim=(0x8f9c2c5*0x2+0xc50a937),SwimIdle=(0x441969324//0x24),Climb=(0x1e43e3be-0x32),
}
if wj3(1)~=2762841608 then error(0x272c) end
local GM3={
idle=(p2G4[411]),walk=(p2G4[412]),run=(p2G4[413]),jump=(p2G4[414]),
fall=(p2G4[415]),swim=(p2G4[416]),swimidle=(p2G4[417]),climb=(p2G4[418]),
}
if wj3(2)~=88217880 then error(0x61f0) end
local YfOlO=nil
local PITlt=nil
if((RLt(2276,808,6)%85)>=0x55)then end
local function FZgr()
local _FKy=BHX.LocalPlayer and BHX.LocalPlayer.Character
local CbU=_FKy and _FKy:FindFirstChild((p2G4[419]))
if(((RLt(3967,3980,2)%81)==0x32))then end
if CbU~=YfOlO then
YfOlO=CbU
PITlt=nil
end
return CbU
end
if wj3(3)~=473723485 then error(0xff56) end
local function qcCA()
local _p5ZRg=BHX.LocalPlayer and BHX.LocalPlayer.Character
if wj3(4)~=2054025928 then error(0x6784) end
local SOgfc=_p5ZRg and _p5ZRg:FindFirstChildOfClass((p2G4[420]))
return SOgfc and SOgfc:FindFirstChildOfClass((p2G4[421])),SOgfc
end
local function OmZ()
if wj3(0)~=3004622803 then error(0x74d9) end
local jmm,xPxE=qcCA()
return xPxE and xPxE.RigType==Enum.HumanoidRigType.R6
end
local function _EdQ(LH5D,m51en)
local _NaDG,Cjw={},LH5D
while Cjw and Cjw~=m51en do
table.insert(_NaDG,(0x377-0x376),Cjw.Name)
if wj3(1)~=2762841608 then error(0x264e) end
Cjw=Cjw.Parent
end
return table.concat(_NaDG,(p2G4[422]))
end
local function cKV(nbUL,IJy9)
if((RLt(2438,991,1)%67)>=0x43)then end
local Fys0=nbUL
if((RLt(693,1952,3)%88)>=0x58)then end
for ANR in string.gmatch(IJy9,(p2G4[423]))do
Fys0=Fys0 and Fys0:FindFirstChild(ANR)
if wj3(2)~=88217880 then error(0xd9da) end
if not Fys0 then return nil end
end
return Fys0
end
if wj3(3)~=473723485 then error(0xb9d1) end
local function RTt()
if PITlt then return((0x0==0x0))end
if wj3(4)~=2054025928 then error(0x86bc) end
local QrYC=FZgr()
if(((RLt(3082,2262,5)%83)==0x31))then end
if not QrYC then return((2<1))end
if wj3(0)~=3004622803 then error(0x97ed) end
PITlt={}
for WZIBo,MYI in ipairs(QrYC:GetDescendants())do
if MYI:IsA((p2G4[424]))then
PITlt[_EdQ(MYI,QrYC)]=MYI.AnimationId
end
end
return(((2-1)==0x1))
end
local function lUb()
if not PITlt then return((not(0x0==0x0)))end
if wj3(1)~=2762841608 then error(0xbdc0) end
local PoFOm=FZgr()
if not PoFOm then return((not(0x0==0x0)))end
if wj3(2)~=88217880 then error(0x1eb1) end
for qZn,kbiz in pairs(PITlt)do
local EDCg=cKV(PoFOm,qZn)
if((RLt(1258,3657,3)%40)>=0x28)then end
if EDCg and EDCg:IsA((p2G4[425]))then
pcall(function()EDCg.AnimationId=kbiz end)
end
end
return((not(0x1==0x0)))
end
if(((RLt(1968,1359,4)%81)==0x25))then end
local function UxV(_XH8z,TpdeO)
local t0xfh=_XH8z.Parent
while t0xfh and t0xfh~=TpdeO do
local pvsl=GM3[string.lower(t0xfh.Name)]
if(((RLt(694,2764,2)%87)==0x3b))then end
if pvsl then
if pvsl==(p2G4[426])then
if string.find(_XH8z.Name,(p2G4[427]))then return(p2G4[428])end
if wj3(3)~=473723485 then error(0xa844) end
if string.find(_XH8z.Name,(p2G4[429]))then return(p2G4[430])end
end
return pvsl
end
if wj3(4)~=2054025928 then error(0x1527) end
t0xfh=t0xfh.Parent
end
if wj3(0)~=3004622803 then error(0xe824) end
return nil
end
local function nqs(dZX0,_mjwK)
if wj3(1)~=2762841608 then error(0xe202) end
for qHku,_eHWu in ipairs(dZX0:GetDescendants())do
if _eHWu:IsA((p2G4[431]))then _mjwK(_eHWu)end
end
end
if((RLt(3256,2049,1)%21)>=0x15)then end
local function I5b()
if wj3(2)~=88217880 then error(0x7fb5) end
local PgN=qcCA()
if not PgN then return end
for _KbC,ns3bA in ipairs(PgN:GetPlayingAnimationTracks())do
pcall(function()ns3bA:Stop(((0+0x19)-0x19))end)
end
end
if wj3(3)~=473723485 then error(0xbd56) end
local function _GmKJp(_AqZq)
local zFZ={}
local _nXN=qcCA()
if not _nXN then
for BJNW,GeNm in ipairs(_AqZq)do zFZ[GeNm]=((0x0==0x0))end
return zFZ,#_AqZq
end
if((RLt(859,1441,3)%59)>=0x3b)then end
local YSCZ8={}
for UTq,mY9R in ipairs(_AqZq)do
local _UDXIe=Instance.new((p2G4[432]))
_UDXIe.AnimationId=_ie9({7,1,11,1,15},{(p2G4[433])},mY9R)
YSCZ8[#YSCZ8+(0x9-0x8)]=_UDXIe
end
if wj3(4)~=2054025928 then error(0xcbe4) end
for feB,UspUI in ipairs(YSCZ8)do
pcall(function()_EgHQ:PreloadAsync({UspUI})end)
end
local pP2=(0x128-0x128)
for _gjQ,_Udr0w in ipairs(YSCZ8)do
local fuO,LKd5d=pcall(function()return _nXN:LoadAnimation(_Udr0w)end)
if((RLt(1725,3641,2)%84)>=0x54)then end
local s69u=(((1+1)==0x1))
if fuO and LKd5d then
for zyTs=(0x17f-0x17e),(0xa6-0x9c)do
if LKd5d.Length>(0xe1-0xe1)then s69u=((0x0==0x0))break end
task.wait((0.05*1.0))
end
pcall(function()LKd5d:Stop(((0+0x13f)-0x13f))end)
if(((RLt(2320,1129,5)%21)==0x14))then end
pcall(function()LKd5d:Destroy()end)
end
zFZ[_AqZq[_gjQ]]=s69u
if wj3(0)~=3004622803 then error(0x6d70) end
if s69u then pP2=_ie9({11,1,7,1,5},{(0x26-0x25)},pP2)end
pcall(function()_Udr0w:Destroy()end)
end
return zFZ,pP2
end
if wj3(1)~=2762841608 then error(0x2ee2) end
local function o7LF(_oDA)
if(((RLt(1390,1648,5)%70)==0x12))then end
local _OkFG,Yq5={},{}
for UkoUO,_PsoBR in pairs(_oDA)do
if _PsoBR and not Yq5[_PsoBR]then
Yq5[_PsoBR]=(((2-1)==0x1))
_OkFG[#_OkFG+(0x350-0x34f)]=_PsoBR
end
end
local WNsQ,lsU=_GmKJp(_OkFG)
if(((RLt(3003,757,2)%48)==0x1e))then end
return WNsQ,lsU,#_OkFG
end
local function _KVeVS(PgE,_pKx2q)
local cheKJ=FZgr()
if not cheKJ or not PgE then return(((0x1-0x1)==0x2)),(0x30c-0x30c),(0x297-0x297)end
if(((RLt(2290,418,6)%24)==0xc))then end
local _TuRh,_GIH=(0x0-0x0),(0x2ec-0x2ec)
nqs(cheKJ,function(_WHHkz)
local H47B=UxV(_WHHkz,cheKJ)
local ow3HV=H47B and PgE[H47B]
if ow3HV then
local _hFfEA=_pKx2q and _pKx2q[ow3HV]
if _hFfEA==nil then
local j5nh,zE5Z=_GmKJp({ow3HV})
_hFfEA=j5nh[ow3HV]
end
if _hFfEA then
local K7yQa=pcall(function()_WHHkz.AnimationId=_ie9({7,1,11,1,15},{(p2G4[434])},ow3HV)end)
if K7yQa then _TuRh=_ie9({11,1,7,1,5},{(0x341-0x340)},_TuRh)else _GIH=_ie9({11,1,7,1,5},{(0x15-0x14)},_GIH)end
else
_GIH=_ie9({11,1,7,1,5},{(0x36c-0x36b)},_GIH)
end
end
end)
return(((2-1)==0x1)),_TuRh,_GIH
end
if(((RLt(1338,3350,2)%50)==0x23))then end
local function _lcIZk()
if wj3(2)~=88217880 then error(0xdc26) end
I5b()
if((RLt(590,1951,2)%71)>=0x47)then end
local gJNf=FZgr()
if gJNf and gJNf:IsA((p2G4[435]))then
pcall(function()gJNf.Disabled=((0x0==0x0))end)
if(((RLt(1786,176,6)%34)==0x1c))then end
task.wait((0.15*1.0))
if wj3(3)~=473723485 then error(0xa86b) end
pcall(function()gJNf.Disabled=((2<1))end)
end
if wj3(4)~=2054025928 then error(0x9771) end
local _KBR=qcCA()
if wj3(0)~=3004622803 then error(0xe96a) end
if not _KBR then return((0x0==0x0))end
if(((RLt(1807,1496,1)%92)==0x12))then end
for _MkY8J=(0xc8-0xc7),(0x347-0x339)do
for B8ee6,_sCI59 in ipairs(_KBR:GetPlayingAnimationTracks())do
if _sCI59 .IsPlaying and _sCI59 .Length>(0x31b-0x31b)then return(((0x1+0x0)==0x1))end
end
if wj3(1)~=2762841608 then error(0xbaa2) end
task.wait((0.1+0x0))
end
if wj3(2)~=88217880 then error(0x13b2) end
return((not(0x0==0x0)))
end
if(((RLt(2216,3874,1)%88)==0x47))then end
local function O70G()
lUb()
I5b()
if((RLt(3842,3581,2)%68)>=0x44)then end
local ht9d=FZgr()
if wj3(3)~=473723485 then error(0x1e15) end
if ht9d and ht9d:IsA((p2G4[436]))then
pcall(function()ht9d.Disabled=((1<2))end)
if wj3(4)~=2054025928 then error(0x2671) end
task.wait((0.15*2/2))
if(((RLt(2195,307,4)%55)==0x16))then end
pcall(function()ht9d.Disabled=((2<1))end)
end
end
local function fe3z(c08e)
_Nsu:Notify({Title=(p2G4[437]),Content=c08e,Icon=(p2G4[438]),Duration=(0x56-0x50)})
end
if wj3(0)~=3004622803 then error(0xc204) end
local DWMUn=tvyip[(0x29a-0x299)]
local I7XL=rSLD:Tab({
Title=(p2G4[439]),
Icon=(p2G4[440]),
})
I7XL:Dropdown({
Title=(p2G4[441]),
Desc=(p2G4[442]),
Values=tvyip,
Value=DWMUn,
Callback=function(Bj5W)
DWMUn=Bj5W
end,
})
I7XL:Button({
Title=(p2G4[443]),
Desc="",
Callback=function()
if OmZ()then
fe3z((p2G4[444]))
return
end
if not RTt()then fe3z((p2G4[445]));return end
local bXLZ,E3f,_q5lX=o7LF(t16H[DWMUn])
if E3f==(0x1d6-0x1d6)then
fe3z((p2G4[446]).._q5lX..(p2G4[447]))
return
end
local lUJ1,tedI,_Hiz=_KVeVS(t16H[DWMUn],bXLZ)
if tedI==(0x367-0x367)then O70G();return end
if not _lcIZk()then
O70G()
fe3z((p2G4[448]))
return
end
_Nsu:Notify({
Title=(p2G4[449]),
Content=DWMUn..(p2G4[450])..E3f..(p2G4[451]).._q5lX..(p2G4[452])
..(_Hiz>(0x7-0x7)and((p2G4[453]).._Hiz..(p2G4[454]))or""),
Icon=(p2G4[455]),
Duration=(0x2*0x2+0x0),
})
end,
})
I7XL:Button({
Title=(p2G4[456]),
Desc=(p2G4[457]),
Callback=function()
local e5J=FZgr()
if not e5J then fe3z((p2G4[458]));return end
if not lUb()then
RTt()
_KVeVS(bTVm,nil)
end
_lcIZk()
_Nsu:Notify({Title=(p2G4[459]),Content=(p2G4[460]),Icon=(p2G4[461]),Duration=(0x328-0x325)})
end,
})
if((RLt(4072,2984,6)%94)>=0x5e)then end
I7XL:Button({
Title=(p2G4[462]),
Desc=(p2G4[463]),
Callback=function()
local p4H=FZgr()
if not p4H then fe3z((p2G4[464]));return end
RTt()
nqs(p4H,function(fHMe)
pcall(function()fHMe.AnimationId=""end)
end)
I5b()
if p4H:IsA((p2G4[465]))then
pcall(function()p4H.Disabled=(((2-1)==0x1))end)
end
_Nsu:Notify({Title=(p2G4[466]),Content=(p2G4[467]),Icon=(p2G4[468]),Duration=((3+0x338)-0x338)})
end,
})
I7XL:Button({
Title=(p2G4[469]),
Desc="",
Callback=function()
local _tKI,_GfZBL,_EwgR=o7LF(t16H[DWMUn])
if _GfZBL==_EwgR then
_Nsu:Notify({Title=(p2G4[470]),Content=_ie9({11,1,7,1,11,2,7,2,11,3,7,3,15,15,15,15,15},{(p2G4[471]),(p2G4[472]),(p2G4[473])},DWMUn,_GfZBL,_EwgR),Icon=(p2G4[474]),Duration=(0x5f-0x5a)})
elseif _GfZBL==(0x2cb-0x2cb)then
_Nsu:Notify({Title=(p2G4[475]),Content=_ie9({11,1,7,1,11,2,7,2,15,15,15},{(p2G4[476]),(p2G4[477])},DWMUn,_EwgR),Icon=(p2G4[478]),Duration=(0xd2//0x1e)})
else
_Nsu:Notify({Title=(p2G4[479]),Content=_ie9({11,1,7,1,11,2,7,2,11,3,7,3,15,15,15,15,15},{(p2G4[480]),(p2G4[481]),(p2G4[482])},DWMUn,_GfZBL,_EwgR),Icon=(p2G4[483]),Duration=(0x1e-0x18)})
end
end,
})
if wj3(1)~=2762841608 then error(0x5baf) end
local HcU=(p2G4[484])
local mYYzf={
{Key=(p2G4[485]),Title=(p2G4[486])},
{Key=(p2G4[487]),Title=(p2G4[488])},
{Key=(p2G4[489]),Title=(p2G4[490])},
{Key=(p2G4[491]),Title=(p2G4[492])},
{Key=(p2G4[493]),Title=(p2G4[494])},
{Key=(p2G4[495]),Title=(p2G4[496])},
{Key=(p2G4[497]),Title=(p2G4[498])},
}
local AvSH={HcU}
if wj3(2)~=88217880 then error(0x1c67) end
for _NLD2,banPp in ipairs(tvyip)do
AvSH[#AvSH+(0xe2-0xe1)]=banPp
end
local gbus={}
for PbG,gdp in ipairs(mYYzf)do
gbus[gdp.Key]=HcU
end
if(((RLt(1078,4051,4)%31)==0x1b))then end
local _mdK=I7XL:Section({
Title=(p2G4[499]),
Opened=((0x0==0x0)),
})
if(((RLt(436,2347,1)%43)==0x27))then end
for wwuZL,Nvv in ipairs(mYYzf)do
local LPOfa=Nvv.Key
_mdK:Dropdown({
Title=Nvv.Title,
Desc=(p2G4[500]),
Values=AvSH,
Value=HcU,
Callback=function(BOEtv)
gbus[LPOfa]=BOEtv
end,
})
end
if wj3(3)~=473723485 then error(0x71c5) end
_mdK:Button({
Title=(p2G4[501]),
Desc=(p2G4[502]),
Callback=function()
if OmZ()then
fe3z((p2G4[503]))
return
end
if not RTt()then fe3z((p2G4[504]));return end
local _JLQ,Yatv={},((0+0x2be)-0x2be)
for Z1u4W,gp1 in ipairs(mYYzf)do
local mLa=gbus[gp1 .Key]
local _ywBiY=t16H[mLa]
if _ywBiY then
_JLQ[gp1 .Key]=_ywBiY[gp1 .Key]
Yatv=_ie9({11,1,7,1,5},{(0x1b0-0x1af)},Yatv)
else
_JLQ[gp1 .Key]=bTVm[gp1 .Key]
end
end
_JLQ.Idle2=_JLQ.Idle
_JLQ.Idle3=_JLQ.Idle
_JLQ.SwimIdle=_JLQ.Swim
local gl9Rk,rIt=o7LF(_JLQ)
if rIt==(0x12-0x12)then
fe3z((p2G4[505]))
return
end
local _epW,dHXr,_MuH=_KVeVS(_JLQ,gl9Rk)
if dHXr==(0x244-0x244)then O70G();return end
if not _lcIZk()then
O70G()
fe3z((p2G4[506]))
return
end
_Nsu:Notify({
Title=(p2G4[507]),
Content=Yatv..(p2G4[508])
..(_MuH>(0x0-0x0)and((p2G4[509]).._MuH..(p2G4[510]))or(p2G4[511])),
Icon=(p2G4[512]),
Duration=((4+0x1da)-0x1da),
})
end,
})
local BHX,_Lbkb,_b2qbX,gSDrT
do
local gawk=12835
while gawk~=20880 do
if gawk==12835 then
BHX=game:GetService((p2G4[513]))
gawk=13394
elseif gawk==13394 then
_Lbkb=BHX.LocalPlayer
gawk=25922
elseif gawk==25922 then
_b2qbX=(p2G4[514])
gawk=21451
elseif gawk==21451 then
gSDrT=(p2G4[515])
gawk=20880
else
gawk=20880
end
end
end
local bLqZX={
RangeMultiplier=(0x2-0x1),
SizeMultiplier=(0x30e-0x30d),
}
local bImi,QHlT,_Uiv0
do
local _ghr7=18896
while _ghr7~=31381 do
if _ghr7==18896 then
bImi={}
_ghr7=20195
elseif _ghr7==20195 then
QHlT={}
_ghr7=26274
elseif _ghr7==26274 then
_Uiv0=(p2G4[516])
_ghr7=31381
else
_ghr7=31381
end
end
end
if wj3(4)~=2054025928 then error(0x80f2) end
local function Rd0pS(_NQWm,jy1)
if jy1==(0x2cb-0x2ca)then return _NQWm end
if typeof(_NQWm)==(p2G4[517])then
return _ie9({11,1,11,2,14},{},_NQWm,jy1)
end
local _YIId={}
if(((RLt(1596,2460,1)%32)==0x8))then end
for _yaGx,SqANW in ipairs(_NQWm.Keypoints)do
table.insert(_YIId,NumberSequenceKeypoint.new(SqANW.Time,SqANW.Value*jy1))
end
if wj3(0)~=3004622803 then error(0xff46) end
return NumberSequence.new(_YIId)
end
local function xBp(oae,vwYb)
if((RLt(3068,3274,3)%26)>=0x1a)then end
local _r9B2=Instance.new((p2G4[518]))
if wj3(1)~=2762841608 then error(0x5aae) end
_r9B2 .Texture=vwYb.Texture or gSDrT
_r9B2 .Color=vwYb.Color or ColorSequence.new(Color3 .new(((1+0x33c)-0x33c),(0x286-0x285),(0x31b-0x31a)))
_r9B2 .Size=Rd0pS(vwYb.Size or NumberSequence.new((0x33d-0x33c)),bLqZX.SizeMultiplier)
if wj3(2)~=88217880 then error(0xa01e) end
_r9B2 .Transparency=vwYb.Transparency or NumberSequence.new((0x18a-0x18a))
if wj3(3)~=473723485 then error(0xd87e) end
_r9B2 .Lifetime=vwYb.Lifetime or NumberRange.new((0x289-0x288),(0x317-0x315))
if(((RLt(1099,3644,1)%22)==0x14))then end
_r9B2 .Rate=vwYb.Rate or(0x7*0x2+0x10)
_r9B2 .Speed=vwYb.Speed or NumberRange.new((0x19a-0x199),(0xba-0xb7))
if wj3(4)~=2054025928 then error(0x737a) end
local _ZKfq=vwYb.SpreadAngle or Vector2 .new((0x39*0x2+0x42),((180+0x1b)-0x1b))
if wj3(0)~=3004622803 then error(0x8b45) end
local Ommf7=bLqZX.RangeMultiplier
if((RLt(3394,1948,2)%92)>=0x5c)then end
_r9B2 .SpreadAngle=Vector2 .new(
math.clamp(_ZKfq.X*Ommf7,(0xb0-0xb0),(0x2058//0x17)),
math.clamp(_ZKfq.Y*Ommf7,(0x315-0x315),(0x36d8-0x3570))
)
if wj3(1)~=2762841608 then error(0x7c2a) end
_r9B2 .Rotation=vwYb.Rotation or NumberRange.new((0x282-0x282),((360+0x1c)-0x1c))
_r9B2 .RotSpeed=vwYb.RotSpeed or NumberRange.new(-((90+0x2f7)-0x2f7),(0xca8-0xc4e))
if wj3(2)~=88217880 then error(0xf016) end
_r9B2 .Acceleration=vwYb.Acceleration or Vector3 .new((0x31b-0x31b),(0x261-0x25e),(0x35e-0x35e))
_r9B2 .Drag=vwYb.Drag or(0x28-0x26)
_r9B2 .LightEmission=vwYb.LightEmission or(0x6-0x5)
if wj3(3)~=473723485 then error(0x4e15) end
_r9B2 .LightInfluence=vwYb.LightInfluence or(0xd7-0xd7)
_r9B2 .EmissionDirection=vwYb.EmissionDirection or Enum.NormalId.Top
if wj3(4)~=2054025928 then error(0xaca7) end
_r9B2 .ZOffset=(0.2*1.0)
if((RLt(2032,3786,3)%20)>=0x14)then end
_r9B2 .Parent=oae
if wj3(0)~=3004622803 then error(0x3dbf) end
return _r9B2
end
if wj3(1)~=2762841608 then error(0xa5e5) end
local function _q1a(_IHCwz,zSRy,JBKt,k70)
if wj3(2)~=88217880 then error(0xd155) end
local _Vsnpl=Instance.new((p2G4[519]))
_Vsnpl.Color=zSRy
_Vsnpl.Range=math.clamp((JBKt or((12+0x190)-0x190))*bLqZX.RangeMultiplier,(0.1+0x0),(0x28b-0x24f))
_Vsnpl.Brightness=k70 or(0x137-0x135)
if wj3(3)~=473723485 then error(0x46dd) end
_Vsnpl.Shadows=(((1+1)==0x1))
_Vsnpl.Parent=_IHCwz
return _Vsnpl
end
if(((RLt(3315,1186,3)%62)==0x29))then end
local function CJJl(zTl7,e1pN2,ftb,_Woff,_ocRI)
if(((RLt(2930,1608,5)%64)==0x28))then end
local d0r=Instance.new((p2G4[520]))
if((RLt(1446,2201,2)%83)>=0x53)then end
d0r.Adornee=zTl7
d0r.FillColor=ftb
d0r.OutlineColor=_Woff or ftb
if(((RLt(3889,3493,3)%92)==0x54))then end
d0r.FillTransparency=_ocRI or(0.5*1.0)
d0r.OutlineTransparency=((0+0x134)-0x134)
d0r.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
if((RLt(3603,878,2)%48)>=0x30)then end
d0r.Parent=e1pN2
return d0r
end
local function tCPzk()
if(((RLt(2784,841,3)%68)==0x39))then end
return ColorSequence.new({
ColorSequenceKeypoint.new((0.0*2/2),Color3 .fromRGB((0x34d-0x24e),((60+0x216)-0x216),(0x3b4-0x378))),
ColorSequenceKeypoint.new((0.2+0x0),Color3 .fromRGB(((255+0x1a2)-0x1a2),((180+0x232)-0x232),(0x0-0x0))),
ColorSequenceKeypoint.new((0.4+0x0),Color3 .fromRGB(((255+0x1e9)-0x1e9),(0x3f*0x2+0x81),(0x1d*0x2+0x2))),
ColorSequenceKeypoint.new((0.6*2/2),Color3 .fromRGB(((60+0x14c)-0x14c),(0x1df-0xe0),(0xa50//0x16))),
ColorSequenceKeypoint.new((0.8*1.0),Color3 .fromRGB((0x708-0x6cc),((180+0x249)-0x249),(0x1a2-0xa3))),
ColorSequenceKeypoint.new((1.0+0x0),Color3 .fromRGB((0xfd-0x35),(0x1a8-0x158),(0x27d8//0x28))),
})
end
if((RLt(2168,2003,1)%24)>=0x18)then end
local u0xd={}
local function _ENWl(qqg,_H1mUz)
if(((RLt(1202,1043,4)%62)==0x19))then end
_H1mUz=_H1mUz or{}
return function(_O2oXx)
xBp(_O2oXx,{
Color=ColorSequence.new(qqg),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x250)-0x250),_H1mUz.Size or(0.8+0x0)),
NumberSequenceKeypoint.new((0x26b-0x26a),(0x14b-0x14b)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x346)-0x346),_H1mUz.StartAlpha or(0.1+0x0)),
NumberSequenceKeypoint.new((0x2e6-0x2e5),(0x1d9-0x1d8)),
}),
Lifetime=_H1mUz.Lifetime or NumberRange.new((0x1e3-0x1e2),((2+0x44)-0x44)),
Rate=_H1mUz.Rate or((50+0x37c)-0x37c),
Speed=_H1mUz.Speed or NumberRange.new((0x57-0x54),(0xe0//0x20)),
Acceleration=_H1mUz.Acceleration or Vector3 .new((0x219-0x219),(0x23e-0x236),(0x31d-0x31d)),
Drag=_H1mUz.Drag or(0x18//0xc),
})
if(((RLt(411,2366,4)%95)==0x1))then end
if _H1mUz.Light~=(((0x1-0x1)==0x2))then
_q1a(_O2oXx,qqg,_H1mUz.Range or(0x168//0x1e),_H1mUz.Brightness or(0x167-0x165))
end
end
end
if wj3(4)~=2054025928 then error(0x3400) end
local function _IPa(Ca6JY,V5gvr,hIfcF)
if wj3(0)~=3004622803 then error(0x7ae1) end
return function(_ZLHzd)
_q1a(_ZLHzd,Ca6JY,V5gvr or(0x5*0x2+0x6),hIfcF or(0x66-0x63))
xBp(_ZLHzd,{
Color=ColorSequence.new(Ca6JY),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(1.6*1.0)),
NumberSequenceKeypoint.new((0x1d-0x1c),(0x261-0x261)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x32a-0x32a),(0.6+0x0)),
NumberSequenceKeypoint.new(((1+0x8e)-0x8e),(0x334-0x333)),
}),
Lifetime=NumberRange.new((0.6*2/2),(1.2*2/2)),
Rate=(0x11e//0xd),
Speed=NumberRange.new((0.3+0x0),(1.2*1.0)),
Acceleration=Vector3 .new(((0+0x201)-0x201),(0.5*2/2),(0x9-0x9)),
Drag=(0x38//0x7),
})
end
end
do
local QhjCP=11379
while QhjCP~=29530 do
if QhjCP==11379 then
u0xd[(p2G4[521])]=_ENWl(Color3 .fromRGB((0x326-0x227),((140+0xb8)-0xb8),(0x0-0x0)))
QhjCP=9967
elseif QhjCP==9967 then
u0xd[(p2G4[522])]=_ENWl(Color3 .fromRGB((0x28b-0x1e1),((70+0x2a3)-0x2a3),(0x3d1-0x2d2)))
QhjCP=20813
elseif QhjCP==20813 then
u0xd[(p2G4[523])]=_ENWl(Color3 .fromRGB(((255+0xa0)-0xa0),(0x3e*0x2+0x5b),(0x0-0x0)))
QhjCP=24153
elseif QhjCP==24153 then
u0xd[(p2G4[524])]=_ENWl(Color3 .fromRGB((0x268-0x268),((150+0x35f)-0x35f),(0x21de//0x22)))
QhjCP=28084
elseif QhjCP==28084 then
u0xd[(p2G4[525])]=_ENWl(Color3 .fromRGB((0x112-0x112),(0x395-0x296),(0xf00-0xe88)))
QhjCP=11572
elseif QhjCP==11572 then
u0xd[(p2G4[526])]=_ENWl(Color3 .fromRGB((0x21de//0x22),(0x299-0x267),(0x79e//0x27)))
QhjCP=21779
elseif QhjCP==21779 then
u0xd[(p2G4[527])]=_ENWl(Color3 .fromRGB((0x18e7//0x19),(0x34*0x2+0x1),(0x281-0x1cd)))
QhjCP=12194
elseif QhjCP==12194 then
u0xd[(p2G4[528])]=_ENWl(Color3 .fromRGB((0xac-0xac),(0x36*0x2+0x93),(0x45e-0x378)))
QhjCP=29530
else
QhjCP=29530
end
end
end
if(((RLt(2877,3091,5)%89)==0x58))then end
u0xd[(p2G4[529])]=function(_Uw9M)
if wj3(1)~=2762841608 then error(0xad28) end
xBp(_Uw9M,{
Color=tCPzk(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0xfe-0xfe),(0.9*1.0)),
NumberSequenceKeypoint.new((0x12b-0x12a),(0xa1-0xa1)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x1d8-0x1d8),(0.1*2/2)),
NumberSequenceKeypoint.new((0x298-0x297),(0x27b-0x27a)),
}),
Lifetime=NumberRange.new(((1+0x2ee)-0x2ee),(0x3c//0x1e)),
Rate=(0x21b-0x1df),
Speed=NumberRange.new((0x98-0x95),(0x3f//0x9)),
Acceleration=Vector3 .new((0x21d-0x21d),(0x128//0x25),(0x2ba-0x2ba)),
Drag=(0x2cd-0x2cb),
})
if(((RLt(733,1884,3)%86)==0x4e))then end
_q1a(_Uw9M,Color3 .fromRGB(((255+0x315)-0x315),(0x27d8//0x28),(0x1d3-0xd4)),(0x38//0x4),((2+0x16b)-0x16b))
end
do
local RCd=19915
while RCd~=20829 do
if RCd==19915 then
u0xd[(p2G4[530])]=_IPa(Color3 .fromRGB((0x11c-0x1d),(0x29*0x2+0xad),(0x50*0x2+0x5f)),(0x206-0x1f4),(0x2*0x2+0x0))
RCd=20999
elseif RCd==20999 then
u0xd[(p2G4[531])]=_IPa(Color3 .fromRGB(((255+0x172)-0x172),(0x3fb-0x365),(0x7c-0x7c)),(0x1f0//0x1f),((3+0x19c)-0x19c))
RCd=12761
elseif RCd==12761 then
u0xd[(p2G4[532])]=_IPa(Color3 .fromRGB((0x3cc-0x322),((70+0xc8)-0xc8),(0x11ee//0x12)),(0x210-0x200),(0x3a-0x37))
RCd=19834
elseif RCd==19834 then
u0xd[(p2G4[533])]=_IPa(Color3 .fromRGB((0x0-0x0),(0x13ec-0x1356),(0x56*0x2+0x53)),((16+0x1e8)-0x1e8),((3+0x287)-0x287))
RCd=9382
elseif RCd==9382 then
u0xd[(p2G4[534])]=_IPa(Color3 .fromRGB((0x0-0x0),(0x1f6-0xf7),(0xac8-0xa50)),(0x247-0x237),(0x4e-0x4b))
RCd=20089
elseif RCd==20089 then
u0xd[(p2G4[535])]=_IPa(Color3 .fromRGB((0x10a-0xb),(0x11*0x2+0x10),(0x12f-0xfd)),(0x70//0x7),(0xf4-0xf1))
RCd=16353
elseif RCd==16353 then
u0xd[(p2G4[536])]=_IPa(Color3 .fromRGB((0x13d-0x13d),(0xdf2//0xe),(0x20*0x2+0xa6)),(0x172-0x162),(0xd-0xa))
RCd=20829
else
RCd=20829
end
end
end
u0xd[(p2G4[537])]=function(_s76w)
if wj3(2)~=88217880 then error(0x33df) end
local _fH0SK=_q1a(_s76w,Color3 .fromRGB((0x341-0x242),(0x0-0x0),((0+0x160)-0x160)),(0x5*0x2+0x8),(0x44-0x40))
if wj3(3)~=473723485 then error(0x4d6b) end
xBp(_s76w,{
Color=tCPzk(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x284-0x284),(1.6*2/2)),
NumberSequenceKeypoint.new(((1+0x1fb)-0x1fb),(0x31f-0x31f)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x1ba)-0x1ba),(0.6+0x0)),
NumberSequenceKeypoint.new((0x12a-0x129),(0x278-0x277)),
}),
Lifetime=NumberRange.new((0.6+0x0),(1.2*2/2)),
Rate=(0x13c-0x126),
Speed=NumberRange.new((0.3+0x0),(1.2*1.0)),
Drag=(0xc8-0xc0),
})
task.spawn(function()
local XwE=((0+0xf6)-0xf6)
while _s76w.Parent do
XwE=_ie9({11,1,7,1,5,7,2,17},{(0.01+0x0),((1+0xe7)-0xe7)},XwE)
_fH0SK.Color=Color3 .fromHSV(XwE,(0x34a-0x349),((1+0x237)-0x237))
task.wait((0.05*1.0))
end
end)
end
if(((RLt(1649,160,4)%56)==0x28))then end
u0xd[(p2G4[538])]=function(_t4P7)
if(((RLt(1760,2949,1)%24)==0x2))then end
xBp(_t4P7,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x150-0x150),Color3 .fromRGB((0x42*0x2+0x7b),((240+0x145)-0x145),(0x708//0xc))),
ColorSequenceKeypoint.new((0.4*2/2),Color3 .fromRGB((0x36f-0x270),((140+0x2f6)-0x2f6),((0+0x198)-0x198))),
ColorSequenceKeypoint.new((0x70-0x6f),Color3 .fromRGB((0x2e*0x2+0x26),(0x2e4-0x2d0),(0x211-0x211))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x367-0x367),(1.8+0x0)),
NumberSequenceKeypoint.new((0xb7-0xb6),(0x146-0x146)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x134-0x134),(0.15+0x0)),
NumberSequenceKeypoint.new((0x13-0x12),((1+0x1c6)-0x1c6)),
}),
Lifetime=NumberRange.new((0.6+0x0),(1.1*2/2)),
Rate=(0x6ae//0x13),
Speed=NumberRange.new((0xce-0xcc),(0xc8//0x28)),
SpreadAngle=Vector2 .new(((25+0x34e)-0x34e),(0x7*0x2+0xb)),
Acceleration=Vector3 .new(((0+0x18e)-0x18e),(0x1e7-0x1db),(0x6d-0x6d)),
Drag=(0xb1-0xb0),
})
if wj3(4)~=2054025928 then error(0x88c4) end
_q1a(_t4P7,Color3 .fromRGB((0x13*0x2+0xd9),((120+0x1b7)-0x1b7),((0+0x8)-0x8)),(0x2ce-0x2ba),(0x1e0-0x1db))
end
u0xd[(p2G4[539])]=function(_lrnep)
if((RLt(799,1201,1)%65)>=0x41)then end
xBp(_lrnep,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2d4-0x2d4),Color3 .fromRGB((0x1de2//0x1e),(0x57*0x2+0x51),(0x1be4//0x1c))),
ColorSequenceKeypoint.new((0x7e-0x7d),Color3 .fromRGB((0xf00-0xe88),((200+0x15b)-0x15b),((255+0x302)-0x302))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x76-0x76),(0.9+0x0)),
NumberSequenceKeypoint.new(((1+0x233)-0x233),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x283-0x283),(0.2+0x0)),
NumberSequenceKeypoint.new((0x1d-0x1c),(0x1c-0x1b)),
}),
Lifetime=NumberRange.new((0x381-0x380),(0x40//0x20)),
Rate=(0x276//0xe),
Speed=NumberRange.new((0x50-0x4f),(0xc//0x4)),
Acceleration=Vector3 .new(((0+0x76)-0x76),-((2+0x36b)-0x36b),(0x0-0x0)),
Drag=(0x2d9-0x2d6),
})
if wj3(0)~=3004622803 then error(0x1140) end
_q1a(_lrnep,Color3 .fromRGB((0x356-0x2ca),((210+0x113)-0x113),(0x14eb-0x13ec)),(0xef-0xdf),(0x375-0x372))
end
if((RLt(3385,4062,6)%23)>=0x17)then end
u0xd[(p2G4[540])]=function(_mU1)
if((RLt(3698,2003,4)%50)>=0x32)then end
xBp(_mU1,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x0-0x0),Color3 .fromRGB((0x21de-0x20df),(0x308-0x209),(0xef1-0xdf2))),
ColorSequenceKeypoint.new((0.5+0x0),Color3 .fromRGB((0x39f-0x313),(0x1388//0x19),(0x14*0x2+0xd7))),
ColorSequenceKeypoint.new(((1+0x31f)-0x31f),Color3 .fromRGB((0x690-0x654),(0x30*0x2+0x18),(0x10*0x2+0xdf))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0xce-0xce),(1.2*1.0)),
NumberSequenceKeypoint.new((0x17-0x16),(0x0-0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x13-0x13),(0x33b-0x33b)),
NumberSequenceKeypoint.new((0x212-0x211),((1+0x15e)-0x15e)),
}),
Lifetime=NumberRange.new((0.15*2/2),(0.4*2/2)),
Rate=((120+0xec)-0xec),
Speed=NumberRange.new((0x2*0x2+0x2),(0x38-0x2a)),
Acceleration=Vector3 .new((0x14e-0x14e),(0x237-0x237),((0+0x26c)-0x26c)),
Drag=(0x2*0x2+0x0),
RotSpeed=NumberRange.new(-((360+0x2c8)-0x2c8),(0x1af-0x47)),
})
if(((RLt(2665,2563,6)%37)==0x21))then end
_q1a(_mU1,Color3 .fromRGB((0x284-0x20c),(0x1f5-0x141),(0x163-0x64)),(0x1a0-0x18c),((5+0x170)-0x170))
end
if(((RLt(3476,2506,3)%27)==0x1a))then end
u0xd[(p2G4[541])]=function(_yw0)
if wj3(1)~=2762841608 then error(0x90ac) end
xBp(_yw0,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2ea-0x2ea),Color3 .fromRGB((0x1c4-0xc5),(0xbf4//0xc),(0x1b8//0x2))),
ColorSequenceKeypoint.new(((1+0x144)-0x144),Color3 .fromRGB(((180+0x1a6)-0x1a6),((220+0x2bc)-0x2bc),(0x10d-0xe))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0xca-0xca),(0.4*1.0)),
NumberSequenceKeypoint.new((0.5*1.0),(1.0*1.0)),
NumberSequenceKeypoint.new((0xa-0x9),(0x363-0x363)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x59-0x59),(0x0-0x0)),
NumberSequenceKeypoint.new((0.5*1.0),(0.2+0x0)),
NumberSequenceKeypoint.new((0x2ef-0x2ee),(0x29a-0x299)),
}),
Lifetime=NumberRange.new((0.8*1.0),(1.8*1.0)),
Rate=(0xe9-0xa3),
Speed=NumberRange.new((0.5*1.0),(0xae-0xac)),
Acceleration=Vector3 .new(((0+0xae)-0xae),(0x346-0x344),(0x306-0x306)),
Drag=(0xed-0xe9),
})
_q1a(_yw0,Color3 .fromRGB((0x23e-0x13f),(0x18e7//0x19),((200+0x2ee)-0x2ee)),(0x28d-0x281),((2+0x192)-0x192))
end
u0xd[(p2G4[542])]=function(_bEjc)
xBp(_bEjc,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1c-0x1c),Color3 .fromRGB((0xa*0x2+0x28),(0xde-0xa2),(0x8c0-0x87a))),
ColorSequenceKeypoint.new((0x21-0x20),Color3 .fromRGB((0x4*0x2+0x7),(0x244-0x235),(0x2f8-0x2e4))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x0-0x0),(1.2+0x0)),
NumberSequenceKeypoint.new((0x287-0x286),(3.5*2/2)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x94-0x94),(0.4+0x0)),
NumberSequenceKeypoint.new((0x20-0x1f),(0x13-0x12)),
}),
Lifetime=NumberRange.new((1.5*2/2),(2.5*1.0)),
Rate=(0x1c4-0x1a6),
Speed=NumberRange.new((0x6-0x5),(2.5*1.0)),
Acceleration=Vector3 .new(((0+0x277)-0x277),(0x23b-0x237),(0x18-0x18)),
Drag=(0xed-0xea),
LightEmission=(0x199-0x199),
})
end
u0xd[(p2G4[543])]=function(_LNR)
if wj3(2)~=88217880 then error(0xe1da) end
xBp(_LNR,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x2e9-0x2e9),Color3 .fromRGB((0xd98//0x1d),(0x338-0x239),(0x1734//0x1b))),
ColorSequenceKeypoint.new((0x32-0x31),Color3 .fromRGB(((0+0x19)-0x19),(0xd2-0x32),(0x1a*0x2+0x44))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x1c6)-0x1c6),(1.4*1.0)),
NumberSequenceKeypoint.new((0x15a-0x159),(0x168-0x168)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0xa5-0xa5),(0.5+0x0)),
NumberSequenceKeypoint.new(((1+0xa)-0xa),(0x193-0x192)),
}),
Lifetime=NumberRange.new((1.2*2/2),(2.2*1.0)),
Rate=(0x40-0x27),
Speed=NumberRange.new((0.5+0x0),(1.5*1.0)),
Acceleration=Vector3 .new((0x271-0x271),(0x2a//0xe),(0x0-0x0)),
Drag=(0x2*0x2+0x1),
})
_q1a(_LNR,Color3 .fromRGB((0x2d6-0x286),(0x21de-0x20df),(0xf5-0x2d)),(0x311-0x301),(0x1b-0x18))
end
if wj3(3)~=473723485 then error(0x23f4) end
u0xd[(p2G4[544])]=function(_BRw5R)
xBp(_BRw5R,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x37e-0x37e),Color3 .fromRGB((0x3ec-0x2ed),(0xed8//0x14),(0x1aa4-0x19c8))),
ColorSequenceKeypoint.new((0x336-0x335),Color3 .fromRGB((0x10ef//0x11),((120+0x348)-0x348),(0x17e-0xca))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x1e7)-0x1e7),(0.6*2/2)),
NumberSequenceKeypoint.new((0x359-0x358),(0.3+0x0)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0xd9-0xd9),(0.1*1.0)),
NumberSequenceKeypoint.new(((1+0x13b)-0x13b),(0x1f3-0x1f2)),
}),
Lifetime=NumberRange.new(((2+0x55)-0x55),(3.5*1.0)),
Rate=(0x6d-0x4f),
Speed=NumberRange.new((0.5*2/2),(1.5*2/2)),
Acceleration=Vector3 .new((0x1e8-0x1e8),-(0x2dd-0x2da),(0x0-0x0)),
Drag=(0x37a-0x379),
})
end
u0xd[(p2G4[545])]=function(TNqu,_AVinq)
CJJl(_AVinq,TNqu.Parent,Color3 .fromRGB((0x465-0x366),(0x380-0x2a9),(0x0-0x0)),Color3 .fromRGB((0x3a1-0x2a2),(0x1de2//0x1e),(0x168//0x2)),(0.45*2/2))
_q1a(TNqu,Color3 .fromRGB((0x337-0x238),(0x2e2-0x20b),(0x2e9-0x2e9)),(0x150//0x18),(0x32a-0x328))
end
u0xd[(p2G4[546])]=function(fBuW,hxIwA)
if wj3(4)~=2054025928 then error(0x3674) end
local _sPVl5=CJJl(hxIwA,fBuW.Parent,Color3 .fromRGB(((0+0x1c9)-0x1c9),(0x40*0x2+0x7f),(0x7f8-0x6f9)),Color3 .fromRGB((0x17e8//0x18),(0x0-0x0),(0x3*0x2+0xf9)),(0.5*1.0))
task.spawn(function()
local yUD=(0x1c3-0x1c3)
while _sPVl5 .Parent do
yUD=_ie9({11,1,7,1,5,7,2,17},{(0.01+0x0),(0x40-0x3f)},yUD)
_sPVl5 .FillColor=Color3 .fromHSV(yUD,(0x13f-0x13e),(0xe-0xd))
_sPVl5 .OutlineColor=Color3 .fromHSV((yUD+(0.5*1.0))%((1+0x45)-0x45),((1+0x1e1)-0x1e1),((1+0xdb)-0xdb))
task.wait((0.05*2/2))
end
end)
_q1a(fBuW,Color3 .fromRGB(((0+0x176)-0x176),(0x3d*0x2+0x85),(0x1fb-0xfc)),(0x252-0x244),(0x4e//0x27))
end
if(((RLt(1216,1680,3)%93)==0x48))then end
u0xd[(p2G4[547])]=function(jLYF)
if wj3(0)~=3004622803 then error(0x107a) end
xBp(jLYF,{
Color=ColorSequence.new({
ColorSequenceKeypoint.new((0x1e2-0x1e2),Color3 .fromRGB((0x1f7-0x16b),(0x29b-0x25f),(0x17e8//0x18))),
ColorSequenceKeypoint.new((0x381-0x380),Color3 .fromRGB((0x294-0x26c),(0x0-0x0),(0x7d0//0x19))),
}),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0xb5-0xb5),(1.6*1.0)),
NumberSequenceKeypoint.new((0x36f-0x36e),(0x27a-0x27a)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new((0x257-0x257),(0.2*1.0)),
NumberSequenceKeypoint.new((0x157-0x156),(0x25e-0x25d)),
}),
Lifetime=NumberRange.new((1.2*1.0),(2.2+0x0)),
Rate=(0x31c-0x2e5),
Speed=NumberRange.new((0x28//0x14),(0x78-0x73)),
Acceleration=Vector3 .new(((0+0x198)-0x198),-(0x54-0x50),(0x55-0x55)),
Drag=(0x113-0x110),
})
if wj3(1)~=2762841608 then error(0x5260) end
_q1a(jLYF,Color3 .fromRGB((0x348-0x2bc),(0x16*0x2+0x10),(0x1bf-0xc0)),(0xfc//0xe),(0x20//0x8))
end
if(((RLt(2394,2792,3)%88)==0x19))then end
u0xd[(p2G4[548])]=function(_JCB)
if wj3(2)~=88217880 then error(0x664d) end
xBp(_JCB,{
Color=tCPzk(),
Size=NumberSequence.new({
NumberSequenceKeypoint.new((0x22-0x22),(1.0+0x0)),
NumberSequenceKeypoint.new((0x373-0x372),((0+0x20b)-0x20b)),
}),
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(((0+0x5b)-0x5b),(0x24-0x24)),
NumberSequenceKeypoint.new(((1+0x10d)-0x10d),(0x1a7-0x1a6)),
}),
Lifetime=NumberRange.new((1.5+0x0),(2.5+0x0)),
Rate=(0xa50//0x21),
Speed=NumberRange.new((0x27b-0x277),((9+0x2e0)-0x2e0)),
Acceleration=Vector3 .new((0x2a7-0x2a7),(0x67-0x64),(0x25c-0x25c)),
Drag=(0x1c0-0x1bf),
})
_q1a(_JCB,Color3 .fromRGB(((255+0x190)-0x190),((255+0xf8)-0xf8),(0x29*0x2+0xad)),(0x7d-0x6d),((3+0x55)-0x55))
end
local EJt5M={
(p2G4[549]),(p2G4[550]),(p2G4[551]),(p2G4[552]),(p2G4[553]),(p2G4[554]),(p2G4[555]),(p2G4[556]),
(p2G4[557]),
(p2G4[558]),(p2G4[559]),(p2G4[560]),(p2G4[561]),(p2G4[562]),(p2G4[563]),(p2G4[564]),
(p2G4[565]),
(p2G4[566]),(p2G4[567]),(p2G4[568]),(p2G4[569]),(p2G4[570]),(p2G4[571]),(p2G4[572]),
(p2G4[573]),(p2G4[574]),(p2G4[575]),(p2G4[576]),
}
local function yxsOd()
local _towRX=_Lbkb.Character
if(((RLt(3637,1085,2)%13)==0x4))then end
if _towRX and _towRX:FindFirstChild((p2G4[577]))then
return _towRX
end
if(((RLt(1303,590,2)%55)==0x36))then end
return nil
end
if((RLt(245,669,2)%26)>=0x1a)then end
local function _C1qkm(dby4a)
local _kpUr=dby4a:FindFirstChild(_b2qbX)
if not _kpUr then
_kpUr=Instance.new((p2G4[578]))
_kpUr.Name=_b2qbX
_kpUr.Parent=dby4a
end
if wj3(3)~=473723485 then error(0xf054) end
return _kpUr
end
if wj3(4)~=2054025928 then error(0x824c) end
local function _NC1(YnWl,_DJlR,lCsdT)
if wj3(0)~=3004622803 then error(0x36b2) end
local _RLz6=Instance.new((p2G4[579]))
_RLz6 .Name=(p2G4[580])
_RLz6 .Size=Vector3 .new((0.2*2/2),(0.2*1.0),(0.2+0x0))
if((RLt(3819,1072,1)%21)>=0x15)then end
_RLz6 .Transparency=(0x141-0x140)
_RLz6 .CanCollide=(((0x1-0x1)==0x2))
_RLz6 .CanTouch=((0x0==0x1))
_RLz6 .CanQuery=(((0x1-0x1)==0x2))
_RLz6 .Massless=((not(0x1==0x0)))
if wj3(1)~=2762841608 then error(0xb8c7) end
_RLz6 .CFrame=lCsdT.CFrame
if((RLt(1619,2504,5)%73)>=0x49)then end
_RLz6 .Parent=YnWl
if(((RLt(2964,519,3)%42)==0x4))then end
local f5dP=Instance.new((p2G4[581]))
f5dP.Part0=_RLz6
f5dP.Part1=lCsdT
if wj3(2)~=88217880 then error(0x3550) end
f5dP.Parent=_RLz6
return _RLz6
end
if wj3(3)~=473723485 then error(0x452a) end
local function hvc(O5kK)
if((RLt(109,1615,2)%42)>=0x2a)then end
local yIGs=yxsOd()
if not yIGs then
_Nsu:Notify({
Title=(p2G4[582]),
Content=(p2G4[583]),
Icon=(p2G4[584]),
Duration=(0x2c5-0x2c2),
})
if wj3(4)~=2054025928 then error(0xd122) end
return(((1+1)==0x1))
end
if wj3(0)~=3004622803 then error(0x43a6) end
local fjIFD=yIGs:FindFirstChild((p2G4[585]))
local iQO9f=_C1qkm(yIGs)
if bImi[O5kK]then
bImi[O5kK]:Destroy()
bImi[O5kK]=nil
end
local _RzDZZ=Instance.new((p2G4[586]))
_RzDZZ.Name=_ie9({7,1,11,1,15},{(p2G4[587])},O5kK)
if wj3(1)~=2762841608 then error(0x95bc) end
_RzDZZ.Parent=iQO9f
local _HoNYf=_NC1(_RzDZZ,yIGs,fjIFD)
if wj3(2)~=88217880 then error(0xae1a) end
local _UGmNH=u0xd[O5kK]
if wj3(3)~=473723485 then error(0xb33f) end
if _UGmNH then
local _J1Sd4,dwy=pcall(_UGmNH,_HoNYf,yIGs,fjIFD)
if((RLt(2095,3171,1)%77)>=0x4d)then end
if not _J1Sd4 then
warn((p2G4[588]),dwy)
end
end
bImi[O5kK]=_RzDZZ
if(((RLt(981,4078,3)%57)==0x20))then end
return(((0x1+0x0)==0x1))
end
if((RLt(1828,2941,3)%21)>=0x15)then end
local function _TgIS(bUXV)
local ZWzpP=bImi[bUXV]
if ZWzpP then
ZWzpP:Destroy()
if((RLt(2091,1271,4)%78)>=0x4e)then end
bImi[bUXV]=nil
return((not(0x1==0x0)))
end
if wj3(4)~=2054025928 then error(0x135a) end
return((not(0x0==0x0)))
end
local function _Php9()
if wj3(0)~=3004622803 then error(0x7ad1) end
local ocG=_Lbkb.Character
if wj3(1)~=2762841608 then error(0xfcac) end
if not ocG then
bImi={}
if wj3(2)~=88217880 then error(0xb1ef) end
return
end
local _GGf4Q=ocG:FindFirstChild(_b2qbX)
if wj3(3)~=473723485 then error(0x2847) end
if _GGf4Q then
_GGf4Q:Destroy()
end
bImi={}
end
local function HuAxv()
if wj3(4)~=2054025928 then error(0x6ffd) end
local _XCV=yxsOd()
if wj3(0)~=3004622803 then error(0x327c) end
if not _XCV then return end
if((RLt(2631,1885,3)%47)>=0x2f)then end
local ONV={}
for _XrvNW in pairs(bImi)do
table.insert(ONV,_XrvNW)
end
if(((RLt(997,3925,3)%45)==0x18))then end
if#ONV==(0x161-0x161)then return end
if((RLt(2966,2182,5)%96)>=0x60)then end
local YP1qe=_XCV:FindFirstChild((p2G4[589]))
if(((RLt(2924,3850,4)%44)==0x1e))then end
local _hxLiH=_C1qkm(_XCV)
for _ys4,Mfz9 in ipairs(ONV)do
if bImi[Mfz9]then
bImi[Mfz9]:Destroy()
bImi[Mfz9]=nil
end
if((RLt(3641,2133,4)%49)>=0x31)then end
local _cVX0i=Instance.new((p2G4[590]))
_cVX0i.Name=_ie9({7,1,11,1,15},{(p2G4[591])},Mfz9)
_cVX0i.Parent=_hxLiH
if((RLt(2538,2351,2)%95)>=0x5f)then end
local Gqfj=_NC1(_cVX0i,_XCV,YP1qe)
local PNMI=u0xd[Mfz9]
if PNMI then
pcall(PNMI,Gqfj,_XCV,YP1qe)
end
bImi[Mfz9]=_cVX0i
end
end
if wj3(1)~=2762841608 then error(0x3839) end
local function JOyBt()
if wj3(2)~=88217880 then error(0x563e) end
local j3QL={}
if wj3(3)~=473723485 then error(0x14d8) end
for ZRphZ in pairs(bImi)do
table.insert(j3QL,ZRphZ)
end
if#j3QL==(0xc7-0xc7)then
return(p2G4[592])
end
if(((RLt(1441,2279,2)%13)==0x2))then end
table.sort(j3QL)
if wj3(4)~=2054025928 then error(0x5902) end
return table.concat(j3QL,(p2G4[593]))
end
local _dKSH=rSLD:Tab({
Title=(p2G4[594]),
Icon=(p2G4[595]),
})
local Ch4L=nil
if wj3(0)~=3004622803 then error(0xca6b) end
local function P0G4()
if next(bImi)==nil then return end
if wj3(1)~=2762841608 then error(0x2ba8) end
if Ch4L then
task.cancel(Ch4L)
end
Ch4L=task.delay((0.25*2/2),function()
Ch4L=nil
HuAxv()
end)
end
if(((RLt(1146,159,4)%47)==0x8))then end
_dKSH:Dropdown({
Title=(p2G4[596]),
Desc="",
Values=EJt5M,
Value=(p2G4[597]),
Callback=function(d26)
_Uiv0=d26
end,
})
if(((RLt(3261,3296,4)%19)==0x3))then end
_dKSH:Slider({
Title=(p2G4[598]),
Desc=(p2G4[599]),
Step=(0.1+0x0),
Value={Min=(0.2+0x0),Max=(0x2*0x2+0x0),Default=(0x17a-0x179)},
Callback=function(xowt)
bLqZX.RangeMultiplier=xowt
P0G4()
end,
})
_dKSH:Slider({
Title=(p2G4[600]),
Desc=(p2G4[601]),
Step=(0.1+0x0),
Value={Min=(0.2*1.0),Max=(0x28//0x8),Default=(0xa2-0xa1)},
Callback=function(ZCs3)
bLqZX.SizeMultiplier=ZCs3
P0G4()
end,
})
if wj3(2)~=88217880 then error(0xaf46) end
_dKSH:Button({
Title=(p2G4[602]),
Desc="",
Callback=function()
if hvc(_Uiv0)then
_Nsu:Notify({
Title=(p2G4[603]),
Content=(p2G4[604])..JOyBt(),
Icon=(p2G4[605]),
Duration=(0x2*0x2+0x0),
})
end
end,
})
_dKSH:Button({
Title=(p2G4[606]),
Desc=(p2G4[607]),
Callback=function()
if _TgIS(_Uiv0)then
_Nsu:Notify({
Title=(p2G4[608]),
Content=(p2G4[609]).._Uiv0 ..(p2G4[610])..JOyBt(),
Icon=(p2G4[611]),
Duration=(0x90-0x8c),
})
else
_Nsu:Notify({
Title=(p2G4[612]),
Content=(p2G4[613]),
Icon=(p2G4[614]),
Duration=(0xc-0x9),
})
end
end,
})
if wj3(3)~=473723485 then error(0xc470) end
_dKSH:Button({
Title=(p2G4[615]),
Desc=(p2G4[616]),
Callback=function()
_Php9()
QHlT={}
_Nsu:Notify({
Title=(p2G4[617]),
Content=(p2G4[618]),
Icon=(p2G4[619]),
Duration=(0x12b-0x128),
})
end,
})
if(((RLt(3631,2702,3)%60)==0x23))then end
_Lbkb.CharacterRemoving:Connect(function()
QHlT={}
for QKauc in pairs(bImi)do
table.insert(QHlT,QKauc)
end
bImi={}
end)
if(((RLt(2383,1338,6)%94)==0x41))then end
_Lbkb.CharacterAdded:Connect(function()
task.wait((1.2*2/2))
bImi={}
for qCnBG,_TSMZ in ipairs(QHlT)do
hvc(_TSMZ)
end
QHlT={}
end)
local OphfI=rSLD:Tab({
Title=(p2G4[620]),
Icon=(p2G4[621]),
})
if wj3(4)~=2054025928 then error(0xd23a) end
local OphfI=OphfI:Section({Title=(p2G4[622]),Opened=((0x0==0x0))})
if wj3(0)~=3004622803 then error(0xd7dc) end
local _VPJiD=game:GetService((p2G4[623]))
if(((RLt(1866,1898,5)%83)==0xd))then end
local BHX=game:GetService((p2G4[624]))
if((RLt(1297,2818,4)%49)>=0x31)then end
local GtTVm=game:GetService((p2G4[625]))
local _jK9=game:GetService((p2G4[626]))
if((RLt(918,1552,4)%45)>=0x2d)then end
local xKwWJ=BHX.LocalPlayer
local _OiH=""
if((RLt(3628,1701,1)%36)>=0x24)then end
local tQxvS=nil
local function hQwmA(qt7u,DnQh,rSE)
if(((RLt(2922,2649,3)%13)==0x9))then end
pcall(function()
game:GetService((p2G4[627])):SetCore((p2G4[628]),{
Title=qt7u,
Text=DnQh,
Duration=rSE or(0x25d-0x25a),
})
end)
end
local function _GUsj(_Sgq)
local OIU,_NcW=pcall(function()
return game:HttpGet((p2G4[629]).._Sgq,(((0x1+0x0)==0x1)))
end)
if(((RLt(1484,3778,5)%56)==0x36))then end
if OIU then
local _ya3h=_VPJiD:JSONDecode(_NcW)
if(((RLt(2727,23,5)%21)==0x4))then end
if _ya3h and _ya3h.data and#_ya3h.data>(0x224-0x224)then
return _ya3h.data[(0x18-0x17)].id,_ya3h.data[(0x1e-0x1d)].name,_ya3h.data[(0x329-0x328)].displayName
end
end
return nil,nil,nil
end
if((RLt(3008,735,6)%96)>=0x60)then end
local function vmQ(evy,GpZQ)
local ZQx=BHX:GetCharacterAppearanceAsync(GpZQ)
if(((RLt(1214,1107,4)%50)==0x0))then end
for _y99,Vxd in pairs(evy:GetChildren())do
if Vxd:IsA((p2G4[630]))or Vxd:IsA((p2G4[631]))or Vxd:IsA((p2G4[632]))or Vxd:IsA((p2G4[633]))then
Vxd:Destroy()
end
end
for _SsRC,ybN in pairs(ZQx:GetChildren())do
if ybN:IsA((p2G4[634]))or ybN:IsA((p2G4[635]))or ybN:IsA((p2G4[636]))then
ybN.Parent=evy
elseif ybN:IsA((p2G4[637]))then
evy.Humanoid:AddAccessory(ybN)
end
end
if ZQx:FindFirstChild((p2G4[638]))then
if evy:WaitForChild((p2G4[639])):FindFirstChild((p2G4[640]))then
evy.Head.face:Destroy()
end
ZQx.face.Parent=evy.Head
else
if evy:WaitForChild((p2G4[641])):FindFirstChild((p2G4[642]))then
evy.Head.face:Destroy()
end
local _t7vu=Instance.new((p2G4[643]))
if wj3(1)~=2762841608 then error(0x97dd) end
_t7vu.Face=(p2G4[644])
_t7vu.Name=(p2G4[645])
if wj3(2)~=88217880 then error(0x7ac5) end
_t7vu.Texture=(p2G4[646])
_t7vu.Transparency=(0x0-0x0)
if wj3(3)~=473723485 then error(0xbbf0) end
_t7vu.Parent=evy.Head
end
if wj3(4)~=2054025928 then error(0x1586) end
local fCAG=evy.Parent
evy.Parent=nil
if wj3(0)~=3004622803 then error(0xd652) end
evy.Parent=fCAG
end
if wj3(1)~=2762841608 then error(0x6a7d) end
local function Pxw(_Mdb,jvR1)
local _gzM=xKwWJ:FindFirstChild((p2G4[647]))
if wj3(2)~=88217880 then error(0x38b2) end
if not _gzM then return end
local DnxwG=_gzM:FindFirstChild((p2G4[648]))
if wj3(3)~=473723485 then error(0x2c41) end
if not DnxwG then return end
if wj3(4)~=2054025928 then error(0x45c8) end
local _jZb=DnxwG:FindFirstChild((p2G4[649]))
if not _jZb then return end
local HtK=_jZb:FindFirstChild((p2G4[650]))
if not HtK then return end
if((RLt(2223,1070,3)%19)>=0x13)then end
local St3c=HtK:FindFirstChild((p2G4[651]))
if not St3c then return end
if(((RLt(125,762,5)%19)==0x9))then end
local _uld=St3c:FindFirstChild(_Mdb)
if wj3(0)~=3004622803 then error(0xce1b) end
if _uld and _uld:FindFirstChild((p2G4[652]))and _uld.PlayerInfo:FindFirstChild((p2G4[653]))then
_uld.PlayerInfo.Username.Text=jvR1
end
end
local sCQ6,bhUOj,QCm,_neLk,_f1b,MW8A
do
local tCM=9183
while tCM~=22368 do
if tCM==9183 then
sCQ6=(((1+1)==0x1))
tCM=12707
elseif tCM==12707 then
bhUOj=(0x4a-0x48)
tCM=12231
elseif tCM==12231 then
QCm={}
tCM=13499
elseif tCM==13499 then
_neLk=nil
tCM=18272
elseif tCM==18272 then
_f1b=nil
tCM=22198
elseif tCM==22198 then
MW8A=nil
tCM=22368
else
tCM=22368
end
end
end
if wj3(1)~=2762841608 then error(0x6643) end
local function _IF6l(VYrD)
if not VYrD or VYrD==""or#VYrD<(0x1f6-0x1f4)then
return nil
end
if(((RLt(1932,1891,3)%64)==0x17))then end
if QCm[VYrD]then
return QCm[VYrD]
end
if wj3(2)~=88217880 then error(0xfaba) end
local _JbzSS,PuEf=pcall(function()
local _dHtf=(p2G4[654]).._VPJiD:UrlEncode(VYrD)
local TC4=game:HttpGet(_dHtf)
local M5e7=_VPJiD:JSONDecode(TC4)
if M5e7 and M5e7[(0x7c-0x7b)]and M5e7[(0x159-0x158)][(0xa-0x9)]and M5e7[(0xa-0x9)][(0x2bf-0x2be)][(0x2ec-0x2eb)]then
return M5e7[(0x1a9-0x1a8)][((1+0x162)-0x162)][(0x17d-0x17c)]
end
return nil
end)
if _JbzSS and PuEf then
QCm[VYrD]=PuEf
return PuEf
end
return nil
end
local function _JkS(_Ukv)
if not _Ukv or _Ukv==""then
return((not(0x0==0x0)))
end
if(((RLt(3687,3274,5)%87)==0x1d))then end
local kjiN=(0x23e-0x23e)
local _Q0P=(0x0-0x0)
for zU5T in _Ukv:gmatch((p2G4[655]))do
local _XAsRl=string.byte(zU5T)
if _XAsRl then
_Q0P=_ie9({11,1,7,1,5},{(0x1c6-0x1c5)},_Q0P)
if((RLt(2321,630,4)%67)>=0x43)then end
if(_XAsRl>=(0x4*0x2+0x39)and _XAsRl<=(0xb9a//0x21))or(_XAsRl>=(0x389-0x328)and _XAsRl<=(0x1aa-0x130))then
kjiN=_ie9({11,1,7,1,5},{(0xf9-0xf8)},kjiN)
end
end
end
if(((RLt(2118,2588,5)%48)==0xd))then end
if _Q0P==(0x303-0x303)then
return(((1+1)==0x1))
end
return _ie9({11,1,11,2,4,7,1,18},{(0.5*2/2)},kjiN,_Q0P)
end
if((RLt(2618,860,5)%15)>=0xf)then end
local function bKQ5s(crX0)
if wj3(3)~=473723485 then error(0xb578) end
if not sCQ6 then
return
end
if wj3(4)~=2054025928 then error(0x229c) end
if not crX0:IsA((p2G4[656]))and not crX0:IsA((p2G4[657]))and not crX0:IsA((p2G4[658]))then
return
end
if((RLt(768,313,3)%20)>=0x14)then end
local WgF=crX0 .Text
if not WgF or WgF==""then
return
end
if wj3(0)~=3004622803 then error(0xf00d) end
if not _JkS(WgF)then
return
end
local _kV2=_IF6l(WgF)
if(((RLt(409,2338,2)%16)==0xc))then end
if _kV2 and _kV2~=WgF then
crX0 .Text=_kV2
end
end
local function _IY8A(DBny)
if not sCQ6 then
return
end
for v0t,Hcm in pairs(DBny:GetDescendants())do
if Hcm:IsA((p2G4[659]))or Hcm:IsA((p2G4[660]))or Hcm:IsA((p2G4[661]))then
task.spawn(function()
bKQ5s(Hcm)
end)
end
end
end
local function QAb(vWsuE)
if(((RLt(2043,1709,3)%23)==0x11))then end
if not sCQ6 then
return
end
if vWsuE:IsA((p2G4[662]))or vWsuE:IsA((p2G4[663]))or vWsuE:IsA((p2G4[664]))then
task.delay((0.1*2/2),function()
bKQ5s(vWsuE)
end)
end
end
local function _YOEcG()
if(((RLt(4044,3918,4)%84)==0x1f))then end
if _f1b then
_f1b:Disconnect()
end
if MW8A then
MW8A:Disconnect()
end
if(((RLt(3883,53,5)%78)==0x4b))then end
if _neLk then
_neLk:Disconnect()
end
if wj3(1)~=2762841608 then error(0x3299) end
local weFSE=xKwWJ:WaitForChild((p2G4[665]))
_f1b=weFSE.DescendantAdded:Connect(QAb)
MW8A=_jK9 .DescendantAdded:Connect(QAb)
if(((RLt(22,2553,5)%55)==0x27))then end
local hAh=tick()
local t5Qx=_ie9({7,1,11,1,4},{(0x19-0x18)},bhUOj)
if(((RLt(254,808,4)%61)==0x37))then end
_neLk=GtTVm.Heartbeat:Connect(function()
if not sCQ6 then
return
end
local XxfGp=tick()
if XxfGp-hAh>=t5Qx then
hAh=XxfGp
task.spawn(function()
_IY8A(weFSE)
end)
pcall(function()
for _Olq0a,_PSAX in pairs(_jK9:GetChildren())do
if _PSAX:IsA((p2G4[666]))then
task.spawn(function()
_IY8A(_PSAX)
end)
end
end
end)
end
end)
_IY8A(weFSE)
if((RLt(274,2195,3)%86)>=0x56)then end
pcall(function()
for bMU,QzQ in pairs(_jK9:GetChildren())do
if QzQ:IsA((p2G4[667]))then
_IY8A(QzQ)
end
end
end)
end
local function Qh0s()
if _f1b then
_f1b:Disconnect()
if((RLt(1195,3538,4)%65)>=0x41)then end
_f1b=nil
end
if MW8A then
MW8A:Disconnect()
MW8A=nil
end
if _neLk then
_neLk:Disconnect()
_neLk=nil
end
end
local function eNNq()
if wj3(2)~=88217880 then error(0x294f) end
local _cQYjc={}
for bOAd,myG in ipairs(BHX:GetPlayers())do
if myG~=xKwWJ then
table.insert(_cQYjc,myG.Name)
end
end
if((RLt(3862,924,3)%15)>=0xf)then end
return _cQYjc
end
if wj3(3)~=473723485 then error(0xabbe) end
OphfI:Input({
Title=(p2G4[668]),
Desc=(p2G4[669]),
Value="",
Placeholder=(p2G4[670]),
Callback=function(ai43)
_OiH=ai43
end,
})
if(((RLt(3473,3263,5)%64)==0x1e))then end
OphfI:Button({
Title=(p2G4[671]),
Callback=function()
local _nf0e=_OiH
if _nf0e==""then
return
end
pcall(function()
local _bvSV,zR0Mq,_Eyz=_GUsj(_nf0e)
if not _bvSV then
return
end
if not xKwWJ.Character then
xKwWJ.CharacterAdded:Wait()
end
repeat task.wait()until xKwWJ.Character and xKwWJ.Character:FindFirstChild((p2G4[672]))
xKwWJ.Name=zR0Mq
xKwWJ.UserId=_bvSV
xKwWJ.CharacterAppearanceId=_bvSV
xKwWJ.DisplayName=_Eyz
xKwWJ.Character.Name=zR0Mq
if xKwWJ.Character:FindFirstChild((p2G4[673]))then
xKwWJ.Character.Humanoid.DisplayName=_Eyz
end
vmQ(xKwWJ.Character,_bvSV)
Pxw(xKwWJ.Name,_Eyz)
xKwWJ.CharacterAdded:Connect(function(D7l)
task.wait((0.5*1.0))
if D7l and D7l:FindFirstChild((p2G4[674]))then
D7l.Name=zR0Mq
if D7l:FindFirstChild((p2G4[675]))then
D7l.Humanoid.DisplayName=_Eyz
end
vmQ(D7l,_bvSV)
end
end)
end)
end,
})
local gKQd=OphfI:Dropdown({
Title=(p2G4[676]),
Values=eNNq(),
Value="",
Callback=function(_ZyW)
tQxvS=_ZyW
end,
})
if(((RLt(945,938,2)%79)==0x23))then end
OphfI:Button({
Title=(p2G4[677]),
Callback=function()
pcall(function()
if targetPlayerDropdown.Refresh then
targetPlayerDropdown:Refresh(eNNq())
elseif targetPlayerDropdown.Set then
targetPlayerDropdown:Set(eNNq())
elseif targetPlayerDropdown.SetValues then
targetPlayerDropdown:SetValues(eNNq())
end
end)
end,
})
OphfI:Button({
Title=(p2G4[678]),
Callback=function()
local wdwQ6=_OiH
if wdwQ6==""then
return
end
if not tQxvS then
return
end
local _xZt=BHX:FindFirstChild(tQxvS)
if not _xZt then
return
end
local gsk=_xZt.Character
if not gsk or not gsk:FindFirstChild((p2G4[679]))then
return
end
pcall(function()
local _d6Zw,_BBL4,_nhFzG=_GUsj(wdwQ6)
if not _d6Zw then
return
end
vmQ(gsk,_d6Zw)
gsk.Name=_BBL4
if gsk:FindFirstChild((p2G4[680]))then
gsk.Humanoid.DisplayName=_nhFzG
end
Pxw(tQxvS,_nhFzG)
end)
end,
})
local BHX,GtTVm,xKwWJ
do
local Sbe=18655
while Sbe~=18153 do
if Sbe==18655 then
BHX=game:GetService((p2G4[681]))
Sbe=22591
elseif Sbe==22591 then
GtTVm=game:GetService((p2G4[682]))
Sbe=21638
elseif Sbe==21638 then
xKwWJ=BHX.LocalPlayer
Sbe=18153
else
Sbe=18153
end
end
end
if wj3(4)~=2054025928 then error(0x344b) end
local O3HP2=game:GetService((p2G4[683]))
if wj3(0)~=3004622803 then error(0x21d8) end
if type(gethui)==(p2G4[684])then
local yTwU,_lBt=pcall(gethui)
if wj3(1)~=2762841608 then error(0x1c94) end
if yTwU and _lBt then O3HP2=_lBt end
end
local zMe,_jj06T,n6btM,xUts,_Ls8J,NGrCT,TTnp,_Xpe,Sdkif
do
local lLws=13019
while lLws~=16484 do
if lLws==13019 then
zMe=Instance.new((p2G4[685]))
lLws=20256
elseif lLws==20256 then
zMe.Name=(p2G4[686])
lLws=14794
elseif lLws==14794 then
zMe.ResetOnSpawn=(((0x1-0x1)==0x2))
lLws=17600
elseif lLws==17600 then
zMe.IgnoreGuiInset=((0x0==0x0))
lLws=12801
elseif lLws==12801 then
zMe.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
lLws=14546
elseif lLws==14546 then
zMe.DisplayOrder=(0x1b51-0x176a)
lLws=21018
elseif lLws==21018 then
zMe.Parent=O3HP2
lLws=8669
elseif lLws==8669 then
_jj06T=((not(0x0==0x0)))
lLws=22430
elseif lLws==22430 then
n6btM=(((1+1)==0x1))
lLws=21686
elseif lLws==21686 then
xUts=((0x0==0x1))
lLws=27093
elseif lLws==27093 then
_Ls8J=((2<1))
lLws=14710
elseif lLws==14710 then
NGrCT=(((1+1)==0x1))
lLws=25153
elseif lLws==25153 then
TTnp=((2<1))
lLws=14201
elseif lLws==14201 then
_Xpe=((1<2))
lLws=10490
elseif lLws==10490 then
Sdkif={}
lLws=16484
else
lLws=16484
end
end
end
if wj3(2)~=88217880 then error(0xa5b8) end
local function _XQmTl(mVOIS)
if wj3(3)~=473723485 then error(0xe8ad) end
if not _Xpe then return((not(0x0==0x0)))end
if mVOIS==xKwWJ then return((not(0x1==0x0)))end
if wj3(4)~=2054025928 then error(0x7720) end
if xKwWJ.Team==nil then return((0x0==0x1))end
if(((RLt(3612,2334,4)%61)==0xb))then end
if mVOIS.Team==nil then return(((1+1)==0x1))end
if wj3(0)~=3004622803 then error(0x4d76) end
return mVOIS.TeamColor==xKwWJ.TeamColor
end
if((RLt(4035,837,5)%12)>=0xc)then end
local function tTD(ANX,_D9D,pqje)
local _hqYh=_D9D.HumConn and _D9D.HumConn.Hum or nil
if _D9D.HumConn then
pcall(function()
_D9D.HumConn.Conn:Disconnect()
end)
_D9D.HumConn=nil
end
if((RLt(2997,1643,1)%47)>=0x2f)then end
local _Tmw2S=pqje:FindFirstChildOfClass((p2G4[687]))
if((RLt(2082,184,1)%52)>=0x34)then end
if not _Tmw2S then return end
if wj3(1)~=2762841608 then error(0x4cd7) end
_D9D.HP=_Tmw2S.Health
_D9D.MaxHP=_Tmw2S.MaxHealth
local XPa=_Tmw2S.HealthChanged:Connect(function(_pfo)
_D9D.HP=_pfo
_D9D.MaxHP=_Tmw2S.MaxHealth
end)
_D9D.HumConn={Conn=XPa,Hum=_Tmw2S}
end
local function hFTog(_bsyi)
if wj3(2)~=88217880 then error(0x3a97) end
local _pz91Y=Instance.new((p2G4[688]))
if wj3(3)~=473723485 then error(0x67f4) end
_pz91Y.Name=_bsyi.Name
if(((RLt(1870,2271,6)%50)==0x4))then end
_pz91Y.BackgroundTransparency=(0x12-0x11)
_pz91Y.Size=UDim2 .fromScale((0x305-0x304),(0x28-0x27))
_pz91Y.Visible=(((1+1)==0x1))
_pz91Y.Parent=zMe
local szu=Instance.new((p2G4[689]))
if wj3(4)~=2054025928 then error(0x4d2b) end
szu.Name=(p2G4[690])
if wj3(0)~=3004622803 then error(0x49e4) end
szu.BackgroundTransparency=(0x1e0-0x1df)
szu.BorderSizePixel=(0x2bd-0x2bd)
szu.Visible=(((1+1)==0x1))
if((RLt(3248,3562,6)%41)>=0x29)then end
szu.Parent=_pz91Y
local kPVl=Instance.new((p2G4[691]))
if(((RLt(114,1209,5)%62)==0x27))then end
kPVl.Color=Color3 .fromRGB((0x16e9//0x17),(0x3e9-0x2ea),(0x316-0x217))
kPVl.Thickness=(0x349-0x348)
kPVl.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
if((RLt(1109,2051,4)%83)>=0x53)then end
kPVl.Parent=szu
local _Ul97P=Instance.new((p2G4[692]))
_Ul97P.Name=(p2G4[693])
_Ul97P.BackgroundTransparency=((1+0x1cc)-0x1cc)
_Ul97P.AnchorPoint=Vector2 .new((0.5*2/2),(0x27-0x26))
if((RLt(3641,945,1)%73)>=0x49)then end
_Ul97P.Size=UDim2 .fromOffset((0x364-0x288),(0x4*0x2+0x8))
if wj3(1)~=2762841608 then error(0x2ed3) end
_Ul97P.Font=Enum.Font.GothamBold
_Ul97P.TextSize=(0x1a//0x2)
_Ul97P.TextColor3=Color3 .fromRGB((0x18e7-0x17e8),(0x3e0-0x2e1),(0x1de2//0x1e))
_Ul97P.TextStrokeTransparency=(0.3*2/2)
_Ul97P.TextStrokeColor3=Color3 .fromRGB((0x0-0x0),(0x11c-0x11c),(0x0-0x0))
_Ul97P.Text=_bsyi.Name
if(((RLt(957,2632,6)%69)==0x43))then end
_Ul97P.Visible=((2<1))
_Ul97P.Parent=_pz91Y
if(((RLt(3778,3032,6)%41)==0x3))then end
local oCIcr=Instance.new((p2G4[694]))
oCIcr.Name=(p2G4[695])
oCIcr.BackgroundColor3=Color3 .fromRGB((0xe*0x2+0x2),((30+0x19e)-0x19e),((30+0x105)-0x105))
oCIcr.BackgroundTransparency=(0.3+0x0)
if((RLt(4012,1361,6)%54)>=0x36)then end
oCIcr.BorderSizePixel=(0x0-0x0)
oCIcr.Visible=(((0x1-0x1)==0x2))
if wj3(2)~=88217880 then error(0x288d) end
oCIcr.ClipsDescendants=((1<2))
oCIcr.Parent=_pz91Y
local ESk=Instance.new((p2G4[696]))
ESk.Name=(p2G4[697])
ESk.BackgroundColor3=Color3 .fromRGB((0x208-0x208),(0x18e7//0x19),(0x2e7-0x2e7))
if wj3(3)~=473723485 then error(0xf964) end
ESk.BorderSizePixel=(0x311-0x311)
if((RLt(3456,59,6)%41)>=0x29)then end
ESk.AnchorPoint=Vector2 .new((0x219-0x219),(0x373-0x373))
if((RLt(2060,2572,1)%42)>=0x2a)then end
ESk.Position=UDim2 .fromOffset((0x0-0x0),(0x0-0x0))
ESk.Size=UDim2 .fromOffset((0x139-0x139),(0x10a-0x10a))
if(((RLt(3660,3196,5)%54)==0x28))then end
ESk.Parent=oCIcr
if(((RLt(2937,1124,2)%41)==0x3))then end
local EBft=Instance.new((p2G4[698]))
if wj3(4)~=2054025928 then error(0x2006) end
EBft.Name=(p2G4[699])
if((RLt(2136,805,4)%64)>=0x40)then end
EBft.BackgroundColor3=Color3 .fromRGB((0x1be4//0x1c),(0x3b0-0x2b1),(0x16e9//0x17))
EBft.BackgroundTransparency=(0.35*1.0)
if wj3(0)~=3004622803 then error(0x47db) end
EBft.BorderSizePixel=(0x0-0x0)
if(((RLt(2732,3340,6)%39)==0x13))then end
EBft.AnchorPoint=Vector2 .new((0.5*2/2),(0.5*2/2))
if(((RLt(1694,3851,4)%93)==0x2c))then end
EBft.Size=UDim2 .fromOffset((0x38-0x37),((1+0x1fe)-0x1fe))
EBft.Visible=(((0x1-0x1)==0x2))
if((RLt(646,1788,1)%91)>=0x5b)then end
EBft.Parent=_pz91Y
local _SK4Mt={
Holder=_pz91Y,
Box=szu,
NameLbl=_Ul97P,
HpBg=oCIcr,
HpFill=ESk,
Tracer=EBft,
Highlight=nil,
HumConn=nil,
HP=(0x21b-0x21b),
MaxHP=(0x195-0x195),
LastChar=nil,
}
_bsyi.CharacterAdded:Connect(function(_CDZE)
task.wait((0.1*2/2))
if Sdkif[_bsyi]==_SK4Mt then
tTD(_bsyi,_SK4Mt,_CDZE)
_SK4Mt.LastChar=_CDZE
end
end)
if wj3(1)~=2762841608 then error(0x7486) end
_bsyi.CharacterRemoving:Connect(function()
if Sdkif[_bsyi]==_SK4Mt then
if _SK4Mt.HumConn then
pcall(function()
_SK4Mt.HumConn.Conn:Disconnect()
end)
_SK4Mt.HumConn=nil
end
_SK4Mt.HP=((0+0x1f4)-0x1f4)
_SK4Mt.MaxHP=(0xe0-0xe0)
_SK4Mt.LastChar=nil
end
end)
task.spawn(function()
if _bsyi.Character and Sdkif[_bsyi]==_SK4Mt then
tTD(_bsyi,_SK4Mt,_bsyi.Character)
_SK4Mt.LastChar=_bsyi.Character
end
end)
return _SK4Mt
end
if wj3(2)~=88217880 then error(0x5b07) end
local function _VbAEr(h2mF)
if not h2mF or not h2mF.Holder then return end
if wj3(3)~=473723485 then error(0xe258) end
h2mF.Holder.Visible=(((1+1)==0x1))
h2mF.Box.Visible=((not(0x0==0x0)))
if(((RLt(3131,1176,6)%47)==0x21))then end
h2mF.NameLbl.Visible=((not(0x0==0x0)))
if wj3(4)~=2054025928 then error(0x998b) end
h2mF.HpBg.Visible=(((0x1-0x1)==0x2))
if wj3(0)~=3004622803 then error(0xad7b) end
h2mF.Tracer.Visible=((0x0==0x1))
if h2mF.Highlight then
h2mF.Highlight.Enabled=((not(0x0==0x0)))
end
end
if wj3(1)~=2762841608 then error(0xcacd) end
local function _wCr(wKey)
if((RLt(2987,1826,5)%95)>=0x5f)then end
if wKey.Highlight then
pcall(function()
wKey.Highlight:Destroy()
end)
wKey.Highlight=nil
end
end
local function _TFM1o(_CQW)
if wj3(2)~=88217880 then error(0x84ef) end
if _CQW==xKwWJ or Sdkif[_CQW]then return end
if(((RLt(1729,1414,2)%94)==0x27))then end
Sdkif[_CQW]=hFTog(_CQW)
end
local function _ixuH(VvFj)
local vNka=Sdkif[VvFj]
if not vNka then return end
if(((RLt(1798,945,5)%85)==0x4e))then end
_wCr(vNka)
if vNka.HumConn then
pcall(function()
vNka.HumConn.Conn:Disconnect()
end)
end
pcall(function()
vNka.Holder:Destroy()
end)
Sdkif[VvFj]=nil
end
for DIXd,JEX in ipairs(BHX:GetPlayers())do
_TFM1o(JEX)
end
BHX.PlayerAdded:Connect(_TFM1o)
if(((RLt(720,2514,6)%15)==0x2))then end
BHX.PlayerRemoving:Connect(_ixuH)
GtTVm.RenderStepped:Connect(function()
if not _jj06T then return end
local QJwl=workspace.CurrentCamera
if not QJwl then return end
for _z5P,FE51 in pairs(Sdkif)do
if _z5P==xKwWJ or _XQmTl(_z5P)then
_VbAEr(FE51)
continue
end
local _LTr=_z5P.Character
if not _LTr or not _LTr.Parent then
_VbAEr(FE51)
continue
end
local dF3U=_LTr:FindFirstChild((p2G4[700]))
local RFc=_LTr:FindFirstChild((p2G4[701]))
if not dF3U or not RFc then
_VbAEr(FE51)
continue
end
if FE51 .LastChar~=_LTr then
tTD(_z5P,FE51,_LTr)
FE51 .LastChar=_LTr
end
local _p4d,evV,LbghV=pcall(function()
return QJwl:WorldToViewportPoint(dF3U.Position+Vector3 .new(((0+0xa7)-0xa7),(0.8*2/2),(0x31c-0x31c)))
end)
local _HeQ,_eyN8,GN2=pcall(function()
return QJwl:WorldToViewportPoint(RFc.Position-Vector3 .new((0x270-0x270),(3.0*1.0),((0+0x198)-0x198)))
end)
if not _p4d or not _HeQ or not LbghV or not GN2 or evV.Z<=(0x2fc-0x2fc)or _eyN8 .Z<=(0x0-0x0)then
_VbAEr(FE51)
continue
end
local qfqKr=math.abs(_eyN8 .Y-evV.Y)
local wMEO=_ie9({11,1,7,1,14},{(0.6*1.0)},qfqKr)
local TIT6L=evV.X-wMEO*(0.5*2/2)
local _xncr=evV.Y
local Murt=(QJwl.CFrame.Position-RFc.Position).Magnitude
if not FE51 .Holder or FE51 .Holder.Parent==nil then
Sdkif[_z5P]=hFTog(_z5P)
FE51=Sdkif[_z5P]
end
FE51 .Holder.Visible=((1<2))
if xUts then
FE51 .Box.Visible=(((2-1)==0x1))
FE51 .Box.Position=UDim2 .fromOffset(TIT6L,_xncr)
FE51 .Box.Size=UDim2 .fromOffset(wMEO,qfqKr)
else
FE51 .Box.Visible=(((0x1-0x1)==0x2))
end
if _Ls8J then
FE51 .NameLbl.Visible=(((2-1)==0x1))
FE51 .NameLbl.Position=UDim2 .fromOffset(evV.X,_xncr-(0x27c-0x279))
FE51 .NameLbl.Text=string.format((p2G4[702]),_z5P.Name,math.floor(Murt+(0.5+0x0)))
else
FE51 .NameLbl.Visible=(((0x1-0x1)==0x2))
end
if NGrCT then
local yE9GU=FE51 .HP or(0x4b-0x4b)
local lIA=FE51 .MaxHP or(0x8c-0x8c)
if lIA<=(0x2be-0x2be)then
local kbRI=_LTr:FindFirstChildOfClass((p2G4[703]))
if kbRI then
yE9GU=kbRI.Health
lIA=kbRI.MaxHealth
end
end
if lIA<=(0x0-0x0)then lIA=((100+0x246)-0x246)end
local b1XOs=_ie9({11,1,11,2,4},{},yE9GU,lIA)
b1XOs=math.clamp(b1XOs,(0x4c-0x4c),(0x17-0x16))
local kigiS=(0x2*0x2+0x0)
local Syd=qfqKr
local RXIv=_ie9({11,1,11,2,5,7,1,5},{(0x9f-0x9a)},TIT6L,wMEO)
local IGP=_xncr
FE51 .HpBg.Visible=(((0x1+0x0)==0x1))
FE51 .HpBg.Position=UDim2 .fromOffset(RXIv,IGP)
FE51 .HpBg.Size=UDim2 .fromOffset(kigiS,Syd)
local fvdyB=math.floor(Syd*b1XOs)
if fvdyB<((1+0x236)-0x236)then fvdyB=(0x1d-0x1c)end
if fvdyB>Syd then fvdyB=Syd end
FE51 .HpFill.Position=UDim2 .fromOffset((0x0-0x0),Syd-fvdyB)
FE51 .HpFill.Size=UDim2 .fromOffset(kigiS,fvdyB)
if b1XOs>(0.5*2/2)then
FE51 .HpFill.BackgroundColor3=Color3 .fromRGB((0x0-0x0),(0x7f8-0x6f9),(0x76-0x76))
elseif b1XOs>(0.25*1.0)then
FE51 .HpFill.BackgroundColor3=Color3 .fromRGB((0x265-0x166),(0x18d-0x8e),(0x28f-0x28f))
else
FE51 .HpFill.BackgroundColor3=Color3 .fromRGB((0xaf5//0xb),(0x74-0x74),(0x1e5-0x1e5))
end
else
FE51 .HpBg.Visible=(((0x1-0x1)==0x2))
end
if n6btM then
local aCTbb=Vector2 .new(QJwl.ViewportSize.X/(0x16//0xb),QJwl.ViewportSize.Y)
local _fc4e=Vector2 .new(evV.X,evV.Y)
local MkQ8=_ie9({11,1,11,2,1},{},_fc4e,aCTbb)
local zru=MkQ8 .Magnitude
local zYyg=_ie9({11,1,11,2,7,1,14,5},{(0.5*1.0)},aCTbb,MkQ8)
FE51 .Tracer.Visible=(((2-1)==0x1))
FE51 .Tracer.Position=UDim2 .fromOffset(zYyg.X,zYyg.Y)
FE51 .Tracer.Size=UDim2 .fromOffset(math.max(zru,(0x226-0x225)),(0x33a-0x339))
FE51 .Tracer.Rotation=math.deg(math.atan2(MkQ8 .Y,MkQ8 .X))
else
FE51 .Tracer.Visible=(((1+1)==0x1))
end
local _fY5=FE51 .Highlight
if _fY5 and _fY5 .Parent~=_LTr then
_wCr(FE51)
_fY5=nil
end
if TTnp then
if not _fY5 or not _fY5 .Parent then
_fY5=Instance.new((p2G4[704]))
_fY5 .Name=(p2G4[705])
_fY5 .Adornee=_LTr
_fY5 .DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
_fY5 .FillColor=Color3 .fromRGB((0xac-0xac),(0xf46-0xe9c),(0x29a-0x19b))
_fY5 .FillTransparency=(0.5+0x0)
_fY5 .OutlineColor=Color3 .fromRGB((0x38*0x2+0x8f),(0x475-0x376),(0x3c7-0x2c8))
_fY5 .OutlineTransparency=(0x367-0x367)
_fY5 .Enabled=(((2-1)==0x1))
_fY5 .Parent=_LTr
FE51 .Highlight=_fY5
else
_fY5 .Enabled=((1<2))
end
elseif _fY5 then
_fY5 .Enabled=(((0x1-0x1)==0x2))
end
end
end)
local Hsm5=rSLD:Tab({
Title=(p2G4[706]),
Icon=(p2G4[707]),
})
if wj3(3)~=473723485 then error(0x7449) end
local Hsm5=Hsm5:Section({Title=(p2G4[708]),Opened=((0x0==0x0))})
if wj3(4)~=2054025928 then error(0x20a5) end
Hsm5:Toggle({
Title=(p2G4[709]),
Value=((0x0==0x1)),
Callback=function(_Zlz)
_jj06T=_Zlz
if not _Zlz then
for jP1iB,_Ys7 in pairs(Sdkif)do
_wCr(_Ys7)
_VbAEr(_Ys7)
end
end
end,
})
if(((RLt(1252,1866,2)%90)==0x2a))then end
Hsm5:Toggle({
Title=(p2G4[710]),
Value=(((0x1-0x1)==0x2)),
Callback=function(_NbVKg)
n6btM=_NbVKg
if not _NbVKg then
for Uu6,_fqJP4 in pairs(Sdkif)do
_fqJP4 .Tracer.Visible=((not(0x0==0x0)))
end
end
end,
})
Hsm5:Toggle({
Title=(p2G4[711]),
Value=(((0x1-0x1)==0x2)),
Callback=function(_g08)
xUts=_g08
if not _g08 then
for CCo,SuI in pairs(Sdkif)do
SuI.Box.Visible=(((1+1)==0x1))
end
end
end,
})
if(((RLt(949,3987,4)%59)==0x27))then end
Hsm5:Toggle({
Title=(p2G4[712]),
Value=((not(0x0==0x0))),
Callback=function(LOI)
_Ls8J=LOI
if not LOI then
for _dOj,YOhm in pairs(Sdkif)do
YOhm.NameLbl.Visible=(((1+1)==0x1))
end
end
end,
})
if(((RLt(2980,315,3)%40)==0x14))then end
Hsm5:Toggle({
Title=(p2G4[713]),
Value=(((0x1-0x1)==0x2)),
Callback=function(bGnQd)
NGrCT=bGnQd
if not bGnQd then
for _NFCB,Xg5 in pairs(Sdkif)do
Xg5 .HpBg.Visible=((0x0==0x1))
end
end
end,
})
Hsm5:Toggle({
Title=(p2G4[714]),
Value=((0x0==0x1)),
Callback=function(K00)
TTnp=K00
if not K00 then
for _MDSlQ,mAgB in pairs(Sdkif)do
_wCr(mAgB)
end
end
end,
})
Hsm5:Toggle({
Title=(p2G4[715]),
Value=((0x0==0x0)),
Callback=function(_bMSqu)
_Xpe=_bMSqu
if not _bMSqu then return end
for _DWg,OWi6 in pairs(Sdkif)do
if _XQmTl(_DWg)then
_VbAEr(OWi6)
end
end
end,
})
local BHX,GtTVm,xKwWJ,YspFN
do
local _WIUmj
local _oNtR=16455
while _oNtR~=31233 do
if _oNtR==16455 then
BHX=game:GetService((p2G4[716]))
_oNtR=30299
elseif _oNtR==30299 then
GtTVm=game:GetService((p2G4[717]))
_oNtR=24197
elseif _oNtR==24197 then
_WIUmj=game:GetService((p2G4[718]))
_oNtR=13570
elseif _oNtR==13570 then
xKwWJ=BHX.LocalPlayer
_oNtR=20898
elseif _oNtR==20898 then
YspFN=workspace.CurrentCamera
_oNtR=31233
else
_oNtR=31233
end
end
end
if wj3(0)~=3004622803 then error(0x42ff) end
workspace:GetPropertyChangedSignal((p2G4[719])):Connect(function()
if workspace.CurrentCamera then
YspFN=workspace.CurrentCamera
end
end)
local qRWEH={
Enabled=(((1+1)==0x1)),
VisCheck=((0x0==0x0)),
TeamCheck=((0x0==0x0)),
FOV=(0x1356//0x21),
Distance=(0x30d4//0x19),
Speed=(0x7d-0x78),
Priority=(p2G4[720]),
CircleColor=Color3 .fromRGB((0x13b-0x3c),((50+0x2ba)-0x2ba),(0x269-0x237)),
TargetPart=(p2G4[721]),
}
local XRBo9,bWN3J
do
local xDRF,rbJdb
local zYkVe=27901
while zYkVe~=20218 do
if zYkVe==27901 then
xDRF=Instance.new((p2G4[722]))
zYkVe=11251
elseif zYkVe==11251 then
xDRF.Name=(p2G4[723])
zYkVe=13847
elseif zYkVe==13847 then
xDRF.ResetOnSpawn=((2<1))
zYkVe=20158
elseif zYkVe==20158 then
xDRF.IgnoreGuiInset=((not(0x1==0x0)))
zYkVe=9441
elseif zYkVe==9441 then
xDRF.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
zYkVe=29813
elseif zYkVe==29813 then
xDRF.Parent=game.CoreGui
zYkVe=22739
elseif zYkVe==22739 then
XRBo9=Instance.new((p2G4[724]))
zYkVe=9184
elseif zYkVe==9184 then
XRBo9 .Name=(p2G4[725])
zYkVe=13414
elseif zYkVe==13414 then
XRBo9 .AnchorPoint=Vector2 .new((0.5*2/2),(0.5*1.0))
zYkVe=31238
elseif zYkVe==31238 then
XRBo9 .Position=UDim2 .new((0.5*2/2),(0x2c2-0x2c2),(0.5+0x0),(0x0-0x0))
zYkVe=27724
elseif zYkVe==27724 then
XRBo9 .Size=UDim2 .new((0x2c4-0x2c4),qRWEH.FOV*(0x30b-0x309),((0+0x333)-0x333),qRWEH.FOV*(0x2c0-0x2be))
zYkVe=22344
elseif zYkVe==22344 then
XRBo9 .BackgroundTransparency=((1+0xf)-0xf)
zYkVe=9570
elseif zYkVe==9570 then
XRBo9 .BorderSizePixel=(0x2b-0x2b)
zYkVe=24189
elseif zYkVe==24189 then
XRBo9 .Visible=(((1+1)==0x1))
zYkVe=15371
elseif zYkVe==15371 then
XRBo9 .Parent=xDRF
zYkVe=11743
elseif zYkVe==11743 then
rbJdb=Instance.new((p2G4[726]))
zYkVe=21875
elseif zYkVe==21875 then
rbJdb.CornerRadius=UDim.new((0.5*2/2),((0+0x18e)-0x18e))
zYkVe=14081
elseif zYkVe==14081 then
rbJdb.Parent=XRBo9
zYkVe=18801
elseif zYkVe==18801 then
bWN3J=Instance.new((p2G4[727]))
zYkVe=25703
elseif zYkVe==25703 then
bWN3J.Thickness=(1.5*2/2)
zYkVe=12564
elseif zYkVe==12564 then
bWN3J.Color=qRWEH.CircleColor
zYkVe=24899
elseif zYkVe==24899 then
bWN3J.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
zYkVe=32146
elseif zYkVe==32146 then
bWN3J.Parent=XRBo9
zYkVe=20218
else
zYkVe=20218
end
end
end
if((RLt(3286,3797,5)%87)>=0x57)then end
local function oLTWS()
if((RLt(3965,1285,1)%88)>=0x58)then end
XRBo9 .Size=UDim2 .new((0x0-0x0),qRWEH.FOV*(0xf-0xd),(0x3c-0x3c),qRWEH.FOV*(0x17f-0x17d))
bWN3J.Color=qRWEH.CircleColor
end
local function t2cOu(RMzYR)
if(((RLt(3410,3233,3)%28)==0xd))then end
if not qRWEH.TeamCheck then return((2<1))end
if RMzYR==xKwWJ then return(((0x1+0x0)==0x1))end
if wj3(1)~=2762841608 then error(0xaa61) end
if xKwWJ.Team==nil then return(((1+1)==0x1))end
if(((RLt(3216,89,2)%72)==0x2))then end
if RMzYR.Team==nil then return((2<1))end
return RMzYR.TeamColor==xKwWJ.TeamColor
end
if wj3(2)~=88217880 then error(0x4d75) end
local function MlB(rIiM)
local pET=rIiM:FindFirstChild(qRWEH.TargetPart)
if not pET then
pET=rIiM:FindFirstChild((p2G4[728]))
end
if not pET then
pET=rIiM:FindFirstChild((p2G4[729]))
end
return pET
end
if(((RLt(1842,2886,1)%43)==0x26))then end
local function _z1F(_NrDln)
if not qRWEH.VisCheck then
return((1<2))
end
if(((RLt(170,66,4)%62)==0x38))then end
local Fn93M=YspFN.CFrame.Position
local _Z25l=RaycastParams.new()
if(((RLt(2257,2434,6)%43)==0x2a))then end
_Z25l.FilterType=Enum.RaycastFilterType.Exclude
_Z25l.FilterDescendantsInstances={xKwWJ.Character,YspFN}
local Zqe=workspace:Raycast(Fn93M,_NrDln.Position-Fn93M,_Z25l)
if Zqe and Zqe.Instance then
return Zqe.Instance:IsDescendantOf(_NrDln.Parent)
end
return(((0x1+0x0)==0x1))
end
local function _dWk()
local _g56z=nil
if((RLt(3713,3863,5)%61)>=0x3d)then end
local FQT=math.huge
local p4TrS=Vector2 .new(YspFN.ViewportSize.X/(0x344-0x342),YspFN.ViewportSize.Y/(0x147-0x145))
if wj3(3)~=473723485 then error(0x6cb8) end
for _LksPU,_mwdR1 in ipairs(BHX:GetPlayers())do
if _mwdR1~=xKwWJ and not t2cOu(_mwdR1)then
local eSwL=_mwdR1 .Character
if eSwL then
local _mCbj=eSwL:FindFirstChildOfClass((p2G4[730]))
if _mCbj and _mCbj.Health>(0x114-0x114)then
local rvhGt=MlB(eSwL)
if((RLt(2759,2200,2)%74)>=0x4a)then end
if rvhGt then
local O7d=(rvhGt.Position-YspFN.CFrame.Position).Magnitude
if(((RLt(4040,1938,3)%86)==0x34))then end
if O7d<=qRWEH.Distance then
local Fl4us,fKFiZ=YspFN:WorldToViewportPoint(rvhGt.Position)
if(((RLt(3283,3859,1)%18)==0x3))then end
local qBzFH=(Vector2 .new(Fl4us.X,Fl4us.Y)-p4TrS).Magnitude
if fKFiZ and qBzFH<=qRWEH.FOV then
if _z1F(rvhGt)then
local kgdw9
if(((RLt(2843,2074,2)%14)==0x2))then end
if qRWEH.Priority==(p2G4[731])then
kgdw9=qBzFH
elseif qRWEH.Priority==(p2G4[732])then
kgdw9=O7d
else
kgdw9=_ie9({11,1,11,2,7,1,14,5},{(0.1*1.0)},qBzFH,O7d)
end
if((RLt(2098,1468,5)%51)>=0x33)then end
if kgdw9<FQT then
FQT=kgdw9
_g56z=rvhGt
end
end
end
end
end
end
end
end
end
return _g56z
end
GtTVm.RenderStepped:Connect(function()
if not qRWEH.Enabled then
return
end
local _Ng9G=_dWk()
if not _Ng9G then
return
end
local nEBa=math.clamp((0xc-0xb)/qRWEH.Speed,(0.02+0x0),(0x8-0x7))
local _KhZ=CFrame.new(YspFN.CFrame.Position,_Ng9G.Position)
YspFN.CFrame=YspFN.CFrame:Lerp(_KhZ,nEBa)
end)
if wj3(4)~=2054025928 then error(0x934c) end
local TX7V4=rSLD:Tab({
Title=(p2G4[733]),
Icon=(p2G4[734]),
})
if(((RLt(1402,4048,6)%89)==0x34))then end
local TX7V4=TX7V4:Section({Title=(p2G4[735]),Opened=((not(0x1==0x0)))})
if(((RLt(1995,3390,1)%16)==0xd))then end
TX7V4:Toggle({
Title=(p2G4[736]),
Value=((not(0x0==0x0))),
Callback=function(_qvoj)
qRWEH.Enabled=_qvoj
XRBo9 .Visible=_qvoj
end,
})
TX7V4:Toggle({
Title=(p2G4[737]),
Value=((not(0x1==0x0))),
Callback=function(esS)
qRWEH.VisCheck=esS
end,
})
TX7V4:Toggle({
Title=(p2G4[738]),
Value=(((0x1+0x0)==0x1)),
Callback=function(_zYICz)
qRWEH.TeamCheck=_zYICz
end,
})
if wj3(0)~=3004622803 then error(0x39b1) end
local TX7V4=TX7V4:Section({Title=(p2G4[739]),Opened=((1<2))})
TX7V4:Slider({
Title=(p2G4[740]),
Step=(0x170-0x16f),
Value={Min=(0x6a4//0x22),Max=(0x2bc-0x12c),Default=((150+0x29e)-0x29e)},
Callback=function(tGFS)
qRWEH.FOV=tGFS
oLTWS()
end,
})
if((RLt(3023,2720,2)%59)>=0x3b)then end
TX7V4:Slider({
Title=(p2G4[741]),
Step=(0x153-0x152),
Value={Min=((100+0x8d)-0x8d),Max=(0xa97-0x2c7),Default=(0x308-0x114)},
Callback=function(_XPE)
qRWEH.Distance=_XPE
end,
})
if wj3(1)~=2762841608 then error(0xbe46) end
TX7V4:Slider({
Title=(p2G4[742]),
Step=(0x235-0x234),
Value={Min=(0x13f-0x13e),Max=(0x11b-0xfd),Default=(0x9c-0x97)},
Callback=function(PdaM4)
qRWEH.Speed=PdaM4
end,
})
TX7V4:Dropdown({
Title=(p2G4[743]),
Values={(p2G4[744]),(p2G4[745]),(p2G4[746])},
Value=(p2G4[747]),
Callback=function(DmP)
qRWEH.Priority=DmP
end,
})
local TX7V4=TX7V4:Section({Title=(p2G4[748]),Opened=(((0x1+0x0)==0x1))})
TX7V4:Dropdown({
Title=(p2G4[749]),
Values={(p2G4[750]),(p2G4[751]),(p2G4[752])},
Value=(p2G4[753]),
Callback=function(_sWCaA)
qRWEH.TargetPart=_sWCaA
end,
})
if wj3(2)~=88217880 then error(0xc0f6) end
TX7V4:Button({
Title=(p2G4[754]),
Callback=function()
qRWEH.FOV=(0x1518//0x24)
qRWEH.Distance=((500+0x1c3)-0x1c3)
qRWEH.Speed=(0x12d-0x128)
qRWEH.Priority=(p2G4[755])
qRWEH.CircleColor=Color3 .fromRGB((0x2b6-0x1b7),(0x640//0x20),(0x578-0x546))
qRWEH.VisCheck=((0x0==0x0))
qRWEH.TeamCheck=((not(0x1==0x0)))
qRWEH.TargetPart=(p2G4[756])
oLTWS()
end,
})
local BHX,GtTVm,lNkT,lnDR
do
local m2k=31640
while m2k~=25847 do
if m2k==31640 then
BHX=game:GetService((p2G4[757]))
m2k=12783
elseif m2k==12783 then
GtTVm=game:GetService((p2G4[758]))
m2k=21861
elseif m2k==21861 then
lNkT=game:GetService((p2G4[759]))
m2k=9326
elseif m2k==9326 then
lnDR=BHX.LocalPlayer
m2k=25847
else
m2k=25847
end
end
end
local OYoq={
Enabled=((not(0x0==0x0))),
Visibility=((1<2)),
TeamCheck=(((2-1)==0x1)),
MissMode=((2<1)),
HitChance=((100+0x72)-0x72),
Method=(p2G4[760]),
Prediction=((not(0x1==0x0))),
PredictAmount=((1+0xe3)-0xe3),
TargetType=(p2G4[761]),
TargetPart=(p2G4[762]),
Priority=(p2G4[763]),
MaxDistance=(0x34*0x2+0x380),
FOV=(0x960-0x915),
}
local AmC,aFT,Il0,_Nn77c
do
local kp3U=28230
while kp3U~=17576 do
if kp3U==28230 then
AmC=(0x3eb-0x3)
kp3U=13072
elseif kp3U==13072 then
aFT=Enum.RaycastFilterType.Exclude or Enum.RaycastFilterType.Blacklist
kp3U=16622
elseif kp3U==16622 then
Il0=table.unpack or unpack
kp3U=11036
elseif kp3U==11036 then
_Nn77c=nil
kp3U=17576
else
kp3U=17576
end
end
end
if wj3(3)~=473723485 then error(0xda5e) end
local _kc05={
[(p2G4[764])]={(p2G4[765])},
[(p2G4[766])]={(p2G4[767]),(p2G4[768]),(p2G4[769])},
[(p2G4[770])]={(p2G4[771]),(p2G4[772])},
}
local _ZSD
do
local RNr,LEIyU,EoNQ
local KnA6N=11556
while KnA6N~=24492 do
if KnA6N==11556 then
RNr=Instance.new((p2G4[773]))
KnA6N=19058
elseif KnA6N==19058 then
RNr.Name=(p2G4[774])
KnA6N=12852
elseif KnA6N==12852 then
RNr.ResetOnSpawn=((0x0==0x1))
KnA6N=25686
elseif KnA6N==25686 then
RNr.IgnoreGuiInset=((1<2))
KnA6N=21980
elseif KnA6N==21980 then
RNr.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
KnA6N=9412
elseif KnA6N==9412 then
RNr.Parent=lnDR:WaitForChild((p2G4[775]))
KnA6N=28916
elseif KnA6N==28916 then
_ZSD=Instance.new((p2G4[776]))
KnA6N=29378
elseif KnA6N==29378 then
_ZSD.Name=(p2G4[777])
KnA6N=19301
elseif KnA6N==19301 then
_ZSD.AnchorPoint=Vector2 .new((0.5+0x0),(0.5*2/2))
KnA6N=28966
elseif KnA6N==28966 then
_ZSD.BackgroundTransparency=(0x1c9-0x1c8)
KnA6N=16633
elseif KnA6N==16633 then
_ZSD.BorderSizePixel=(0x1ae-0x1ae)
KnA6N=8349
elseif KnA6N==8349 then
_ZSD.ZIndex=(0xdb*0x2+0x231)
KnA6N=29032
elseif KnA6N==29032 then
_ZSD.Visible=(((1+1)==0x1))
KnA6N=14841
elseif KnA6N==14841 then
_ZSD.Parent=RNr
KnA6N=23215
elseif KnA6N==23215 then
LEIyU=Instance.new((p2G4[778]))
KnA6N=9027
elseif KnA6N==9027 then
LEIyU.Thickness=(1.5*1.0)
KnA6N=22691
elseif KnA6N==22691 then
LEIyU.Color=Color3 .fromRGB((0x13ec//0x14),(0x13ec//0x14),(0x267-0x168))
KnA6N=10223
elseif KnA6N==10223 then
LEIyU.Transparency=(0.3+0x0)
KnA6N=21477
elseif KnA6N==21477 then
LEIyU.Parent=_ZSD
KnA6N=30137
elseif KnA6N==30137 then
EoNQ=Instance.new((p2G4[779]))
KnA6N=15373
elseif KnA6N==15373 then
EoNQ.CornerRadius=UDim.new((0x4b-0x4a),(0x29-0x29))
KnA6N=12457
elseif KnA6N==12457 then
EoNQ.Parent=_ZSD
KnA6N=24492
else
KnA6N=24492
end
end
end
GtTVm.RenderStepped:Connect(function()
local _gjR=lNkT.CurrentCamera
if not _gjR then return end
local _JcWx=OYoq.Enabled and OYoq.FOV>(0x24e-0x24e)
_ZSD.Visible=_JcWx
if _JcWx then
local CKS=OYoq.FOV*(0x34//0x1a)
_ZSD.Size=UDim2 .fromOffset(CKS,CKS)
_ZSD.Position=UDim2 .fromOffset(
_gjR.ViewportSize.X/(0x4e-0x4c),
_gjR.ViewportSize.Y/((2+0x33)-0x33)
)
end
end)
if wj3(4)~=2054025928 then error(0x285d) end
local function HJy(oVYzb)
if((RLt(3680,3452,5)%37)>=0x25)then end
return oVYzb and oVYzb:FindFirstChildOfClass((p2G4[780]))
end
if wj3(0)~=3004622803 then error(0x72fd) end
local function _SN0F0(KKNbF)
local GXkP=HJy(KKNbF)
return _ie9({11,1,7,1,10},{nil},GXkP)and GXkP.Health>((0+0x80)-0x80)
end
if(((RLt(2812,85,1)%88)==0x49))then end
local function rshX(xdbry)
if wj3(1)~=2762841608 then error(0xc89f) end
if not OYoq.TeamCheck then return(((1+1)==0x1))end
local Rvc=lnDR.Team
if wj3(2)~=88217880 then error(0xf5e1) end
if not Rvc then return((0x0==0x1))end
local _vNu=BHX:GetPlayerFromCharacter(xdbry)
if not _vNu then return(((0x1-0x1)==0x2))end
if wj3(3)~=473723485 then error(0x45e0) end
return _vNu.Team==Rvc
end
local function _fR5Z(_la5l)
if(((RLt(118,2694,2)%21)==0x8))then end
if not _la5l then return nil end
if(((RLt(1357,3274,5)%68)==0x1))then end
local UruBI=_kc05[OYoq.TargetPart]or{(p2G4[781])}
for _vff,_yuXBs in ipairs(UruBI)do
local CX3P=_la5l:FindFirstChild(_yuXBs)
if CX3P then return CX3P end
end
return _la5l:FindFirstChild((p2G4[782]))or _la5l.PrimaryPart
end
if wj3(4)~=2054025928 then error(0x4cb7) end
local function _nYMMh()
local bjBG={}
if(((RLt(1434,1547,4)%63)==0x10))then end
local function FL8(eDGyT)
if not eDGyT or not eDGyT.Parent then return end
if not _SN0F0(eDGyT)then return end
if(((RLt(3619,1352,5)%75)==0x1f))then end
if rshX(eDGyT)then return end
local _eK6LF=_fR5Z(eDGyT)
if((RLt(369,2010,2)%11)>=0xb)then end
if not _eK6LF then return end
if(((RLt(933,1014,5)%52)==0x5))then end
bjBG[#bjBG+(0x2d5-0x2d4)]={
char=eDGyT,
part=_eK6LF,
root=eDGyT:FindFirstChild((p2G4[783]))or eDGyT.PrimaryPart,
}
end
if wj3(0)~=3004622803 then error(0x65f7) end
for _j59,tQVH9 in ipairs(BHX:GetPlayers())do
if tQVH9~=lnDR then FL8(tQVH9 .Character)end
end
if OYoq.TargetType==(p2G4[784])then
for ctwoo,_CWj1 in ipairs(lNkT:GetChildren())do
if _CWj1:IsA((p2G4[785]))and _CWj1~=lnDR.Character then
if _CWj1:FindFirstChildOfClass((p2G4[786]))
and not BHX:GetPlayerFromCharacter(_CWj1)then
FL8(_CWj1)
end
end
end
end
if(((RLt(2664,3154,5)%15)==0x6))then end
return bjBG
end
local function N7vX(neU)
if not OYoq.Visibility then return((not(0x1==0x0)))end
if(((RLt(3162,3721,4)%59)==0x16))then end
local _mvpja=lNkT.CurrentCamera
if(((RLt(1349,3010,1)%88)==0x49))then end
if not _mvpja then return((not(0x0==0x0)))end
if wj3(1)~=2762841608 then error(0x16ac) end
local JBP3o=RaycastParams.new()
JBP3o.FilterType=aFT
if wj3(2)~=88217880 then error(0x7425) end
JBP3o.FilterDescendantsInstances=lnDR.Character and{lnDR.Character}or{}
if(((RLt(3654,852,1)%24)==0x6))then end
JBP3o.IgnoreWater=((not(0x1==0x0)))
local _tF5b=lNkT:Raycast(_mvpja.CFrame.Position,
neU.Position-_mvpja.CFrame.Position,
JBP3o)
if((RLt(2465,2161,4)%13)>=0xd)then end
return _ie9({11,1,7,1,16},{nil},_tF5b)or _tF5b.Instance:IsDescendantOf(neU.Parent)
end
if wj3(3)~=473723485 then error(0x3d0a) end
local function jXFqJ()
_Nn77c=nil
if not OYoq.Enabled then return end
if((RLt(885,1423,4)%33)>=0x21)then end
local oAU9=lNkT.CurrentCamera
if not oAU9 then return end
if wj3(4)~=2054025928 then error(0x10ba) end
if OYoq.MissMode and math.random(((1+0x291)-0x291),(0xed8-0xe74))>OYoq.HitChance then
return
end
if wj3(0)~=3004622803 then error(0xcd37) end
local zkYSb=oAU9 .CFrame.Position
local _ZpAyP=Vector2 .new(oAU9 .ViewportSize.X/((2+0x57)-0x57),oAU9 .ViewportSize.Y/(0x3a-0x38))
local P76,_VuPFD=nil,math.huge
if((RLt(4014,2162,1)%22)>=0x16)then end
for _N8srD,d08V in ipairs(_nYMMh())do
local pqa=d08V.part
if wj3(1)~=2762841608 then error(0x7ddb) end
if pqa then
local _wg16X=pqa.Position
if(((RLt(3250,3727,3)%72)==0x2f))then end
local bgyJ1=(_wg16X-zkYSb).Magnitude
if bgyJ1<=OYoq.MaxDistance then
local _kfEMQ,Xym0j=oAU9:WorldToViewportPoint(_wg16X)
if wj3(2)~=88217880 then error(0x225d) end
if Xym0j then
local RzqTt=(Vector2 .new(_kfEMQ.X,_kfEMQ.Y)-_ZpAyP).Magnitude
if RzqTt<=OYoq.FOV then
local LAu14=(OYoq.Priority==(p2G4[787]))and RzqTt or bgyJ1
if wj3(3)~=473723485 then error(0x6786) end
if LAu14<_VuPFD then
if N7vX(pqa)then
P76,_VuPFD=d08V,LAu14
end
end
end
end
end
end
end
if P76 then
local M4S=P76 .part
if wj3(4)~=2054025928 then error(0x22bd) end
local _GQBt=M4S.Position
if wj3(0)~=3004622803 then error(0xa127) end
if OYoq.Prediction and P76 .root then
local oTPFK=(_GQBt-zkYSb).Magnitude
if wj3(1)~=2762841608 then error(0x7c7f) end
local _GGW=_ie9({11,1,11,2,4},{},oTPFK,AmC)
if wj3(2)~=88217880 then error(0xa4eb) end
_GQBt=_GQBt+P76 .root.AssemblyLinearVelocity*_GGW*OYoq.PredictAmount
end
if wj3(3)~=473723485 then error(0xf346) end
_Nn77c={char=P76 .char,part=M4S,aim=_GQBt}
end
end
GtTVm.RenderStepped:Connect(function()
pcall(jXFqJ)
end)
local function NtVE(_gir)
if OYoq.Method==(p2G4[788])then
return _ie9({11,1,7,1,16},{(p2G4[789])},_gir)
elseif OYoq.Method==(p2G4[790])then
return _ie9({11,1,7,1,16},{(p2G4[791])},_gir)
or _gir==(p2G4[792])
or _gir==(p2G4[793])
else
if(((RLt(2840,2307,3)%27)==0x17))then end
return _ie9({11,1,7,1,16},{(p2G4[794])},_gir)
or _gir==(p2G4[795])
or _gir==(p2G4[796])
or _gir==(p2G4[797])
end
end
local GWyf
GWyf=hookmetamethod(game,(p2G4[798]),function(self,...)
local inv=getnamecallmethod()
if _Nn77c and NtVE(inv)then
local _yLqoj={...}
if inv==(p2G4[799])then
local XEYt,YpfD=_yLqoj[(0x263-0x262)],_yLqoj[(0x2b7-0x2b5)]
if typeof(XEYt)==(p2G4[800])and typeof(YpfD)==(p2G4[801])then
local _Ldej=_Nn77c.aim-XEYt
if _Ldej.Magnitude>(0.001*1.0)then
_yLqoj[(0x269-0x267)]=_Ldej.Unit*YpfD.Magnitude
return GWyf(self,Il0(_yLqoj))
end
end
else
local IkBcs=_yLqoj[(0x2e8-0x2e7)]
if typeof(IkBcs)==(p2G4[802])then
local dVU=_Nn77c.aim-IkBcs.Origin
if dVU.Magnitude>(0.001*1.0)then
_yLqoj[(0x16a-0x169)]=Ray.new(IkBcs.Origin,dVU.Unit*IkBcs.Direction.Magnitude)
return GWyf(self,Il0(_yLqoj))
end
end
end
end
return GWyf(self,...)
end)
if wj3(4)~=2054025928 then error(0x7947) end
local LQH9=rSLD:Tab({Title=(p2G4[803]),Icon=(p2G4[804])})
if wj3(0)~=3004622803 then error(0xfa0e) end
local LQH9=LQH9:Section({Title=(p2G4[805]),Opened=((not(0x1==0x0)))})
if wj3(1)~=2762841608 then error(0xf662) end
LQH9:Toggle({
Title=(p2G4[806]),
Desc=(p2G4[807]),
Value=OYoq.Enabled,
Callback=function(Pd8)
OYoq.Enabled=Pd8
if not Pd8 then _Nn77c=nil end
end,
})
LQH9:Toggle({
Title=(p2G4[808]),
Desc=(p2G4[809]),
Value=OYoq.Visibility,
Callback=function(CIsz)
OYoq.Visibility=CIsz
end,
})
LQH9:Toggle({
Title=(p2G4[810]),
Desc=(p2G4[811]),
Value=OYoq.TeamCheck,
Callback=function(yvC)
OYoq.TeamCheck=yvC
end,
})
if wj3(2)~=88217880 then error(0x5985) end
LQH9:Toggle({
Title=(p2G4[812]),
Desc=(p2G4[813]),
Value=OYoq.MissMode,
Callback=function(BSlyE)
OYoq.MissMode=BSlyE
end,
})
LQH9:Slider({
Title=(p2G4[814]),
Desc=(p2G4[815]),
Step=(0x16-0x15),
Value={Min=(0x23f-0x23f),Max=(0x2c6-0x262),Default=OYoq.HitChance},
Callback=function(niMXC)
OYoq.HitChance=niMXC
end,
})
if(((RLt(1351,3534,4)%46)==0x0))then end
LQH9:Dropdown({
Title=(p2G4[816]),
Desc=(p2G4[817]),
Values={(p2G4[818]),(p2G4[819])},
Value=OYoq.TargetType,
Callback=function(_UNcim)
OYoq.TargetType=_UNcim
end,
})
LQH9:Dropdown({
Title=(p2G4[820]),
Desc=(p2G4[821]),
Values={(p2G4[822]),(p2G4[823]),(p2G4[824])},
Value=OYoq.TargetPart,
Callback=function(_vhZUk)
OYoq.TargetPart=_vhZUk
end,
})
if((RLt(2371,3386,2)%31)>=0x1f)then end
LQH9:Dropdown({
Title=(p2G4[825]),
Desc=(p2G4[826]),
Values={(p2G4[827]),(p2G4[828])},
Value=OYoq.Priority,
Callback=function(P35Hj)
OYoq.Priority=P35Hj
end,
})
if wj3(3)~=473723485 then error(0xb956) end
LQH9:Dropdown({
Title=(p2G4[829]),
Desc=(p2G4[830]),
Values={(p2G4[831]),(p2G4[832]),(p2G4[833])},
Value=OYoq.Method,
Callback=function(_MlM)
OYoq.Method=_MlM
end,
})
if(((RLt(3105,2046,4)%69)==0x42))then end
LQH9:Slider({
Title=(p2G4[834]),
Desc=(p2G4[835]),
Step=(0x351-0x350),
Value={Min=(0x10e//0x1b),Max=(0xbb8-0x9c4),Default=OYoq.FOV},
Callback=function(_xlc)
OYoq.FOV=_xlc
end,
})
LQH9:Slider({
Title=(p2G4[836]),
Desc=(p2G4[837]),
Step=(0x3*0x2+0x4),
Value={Min=(0x1ca-0x198),Max=((5000+0x357)-0x357),Default=OYoq.MaxDistance},
Callback=function(_mjFI)
OYoq.MaxDistance=_mjFI
end,
})
if wj3(4)~=2054025928 then error(0xaef6) end
LQH9:Toggle({
Title=(p2G4[838]),
Desc=(p2G4[839]),
Value=OYoq.Prediction,
Callback=function(_lXt)
OYoq.Prediction=_lXt
end,
})
LQH9:Slider({
Title=(p2G4[840]),
Desc=(p2G4[841]),
Step=(0.1*2/2),
Value={Min=(0.1+0x0),Max=(0x6-0x3),Default=OYoq.PredictAmount},
Callback=function(onr)
OYoq.PredictAmount=onr
end,
})
local BHX,GtTVm,lnDR,E2Qpq,_njW,_BNeu,_OXMV,PvL,yOa9
do
local _TOoxp=18849
while _TOoxp~=23577 do
if _TOoxp==18849 then
BHX=game:GetService((p2G4[842]))
_TOoxp=15699
elseif _TOoxp==15699 then
GtTVm=game:GetService((p2G4[843]))
_TOoxp=8228
elseif _TOoxp==8228 then
lnDR=BHX.LocalPlayer
_TOoxp=15003
elseif _TOoxp==15003 then
E2Qpq=(0x96//0xf)
_TOoxp=10847
elseif _TOoxp==10847 then
_njW=(0.1*2/2)
_TOoxp=21726
elseif _TOoxp==21726 then
_BNeu=((not(0x0==0x0)))
_TOoxp=22795
elseif _TOoxp==22795 then
_OXMV=(((2-1)==0x1))
_TOoxp=15218
elseif _TOoxp==15218 then
PvL=Color3 .fromRGB((0x52*0x2+0x5b),((255+0x24e)-0x24e),(0x32a-0x22b))
_TOoxp=23049
elseif _TOoxp==23049 then
yOa9=setmetatable({},{__mode=(p2G4[844])})
_TOoxp=23577
else
_TOoxp=23577
end
end
end
local function Z46G(_NzLE)
local U9UE=_NzLE:FindFirstChild((p2G4[845]))
if wj3(0)~=3004622803 then error(0xf19e) end
if U9UE and U9UE:IsA((p2G4[846]))then return U9UE end
if(((RLt(70,3002,5)%35)==0x22))then end
local _l2V=_NzLE:FindFirstChildOfClass((p2G4[847]))
if((RLt(3127,3166,5)%79)>=0x4f)then end
if _l2V and _l2V.RootPart and _l2V.RootPart:IsA((p2G4[848]))then
return _l2V.RootPart
end
if(((RLt(3781,2669,6)%74)==0x1b))then end
if _NzLE.PrimaryPart and _NzLE.PrimaryPart:IsA((p2G4[849]))then
return _NzLE.PrimaryPart
end
if(((RLt(1957,800,4)%34)==0x10))then end
for CAU,sAu in ipairs(_NzLE:GetDescendants())do
if sAu:IsA((p2G4[850]))then return sAu end
end
return nil
end
if(((RLt(1262,718,4)%14)==0x1))then end
local function rshX(Juc6m)
if not _OXMV then return((not(0x0==0x0)))end
local _bSPZ=lnDR.Team
if wj3(1)~=2762841608 then error(0x7fe2) end
if not _bSPZ then return((0x0==0x1))end
return Juc6m.Team==_bSPZ
end
if((RLt(566,3744,1)%21)>=0x15)then end
local function _dW3Ix(LcUfh)
if not yOa9[LcUfh]then
yOa9[LcUfh]={
Size=LcUfh.Size,Color=LcUfh.Color,
Transparency=LcUfh.Transparency,Shape=LcUfh.Shape,
Material=LcUfh.Material,CanCollide=LcUfh.CanCollide,
}
end
if(((RLt(521,1124,6)%20)==0x2))then end
LcUfh.Size=Vector3 .new(E2Qpq,E2Qpq,E2Qpq)
LcUfh.Color=PvL
LcUfh.Transparency=_njW
LcUfh.Shape=Enum.PartType.Block
if wj3(2)~=88217880 then error(0x19d7) end
LcUfh.Material=Enum.Material.SmoothPlastic
LcUfh.CanCollide=(((1+1)==0x1))
end
local function _vsuee()
local wix={}
if(((RLt(3189,2413,3)%14)==0x1))then end
for _VVif3,_Z1zE in pairs(yOa9)do
if _VVif3 and _VVif3 .Parent then
_VVif3 .Size=_Z1zE.Size
_VVif3 .Color=_Z1zE.Color
_VVif3 .Transparency=_Z1zE.Transparency
if(((RLt(2470,95,4)%50)==0x1c))then end
_VVif3 .Shape=_Z1zE.Shape
if wj3(3)~=473723485 then error(0xc990) end
_VVif3 .Material=_Z1zE.Material
_VVif3 .CanCollide=_Z1zE.CanCollide
end
table.insert(wix,_VVif3)
end
for EipRm,_I4e in ipairs(wix)do
yOa9[_I4e]=nil
end
end
if(((RLt(874,674,3)%71)==0x17))then end
GtTVm.Heartbeat:Connect(function()
if not _BNeu then return end
for st5NI,i4N8u in ipairs(BHX:GetPlayers())do
if i4N8u~=lnDR and not rshX(i4N8u)then
local _jBFC=i4N8u.Character
if _jBFC then
local o9B=Z46G(_jBFC)
if o9B then
_dW3Ix(o9B)
end
end
end
end
end)
if wj3(4)~=2054025928 then error(0x11af) end
local _QXE8=rSLD:Tab({Title=(p2G4[851]),Icon=(p2G4[852])})
_QXE8:Slider({
Title=(p2G4[853]),
Desc=(p2G4[854]),
Step=(0x282-0x281),
Value={Min=(0x2a3-0x2a2),Max=(0x222-0x15a),Default=E2Qpq},
Callback=function(deor)
E2Qpq=deor
for ndh39 in pairs(yOa9)do
if ndh39 and ndh39 .Parent then
ndh39 .Size=Vector3 .new(E2Qpq,E2Qpq,E2Qpq)
end
end
end,
})
_QXE8:Toggle({
Title=(p2G4[855]),
Desc=(p2G4[856]),
Value=_BNeu,
Callback=function(zf9b9)
_BNeu=zf9b9
if not zf9b9 then
_vsuee()
end
end,
})
_QXE8:Toggle({
Title=(p2G4[857]),
Desc=(p2G4[858]),
Value=_OXMV,
Callback=function(lM90)
_OXMV=lM90
end,
})
if((RLt(749,301,1)%77)>=0x4d)then end
_QXE8:Slider({
Title=(p2G4[859]),
Desc=(p2G4[860]),
Step=(0x381-0x380),
Value={Min=(0x31a-0x31a),Max=(0x12c//0x3),Default=math.floor(_njW*((100+0x17b)-0x17b))},
Callback=function(_RUJ)
_njW=_ie9({11,1,7,1,4},{((100+0xac)-0xac)},_RUJ)
for sjoW in pairs(yOa9)do
if sjoW and sjoW.Parent then
sjoW.Transparency=_njW
end
end
end,
})
_QXE8:Colorpicker({
Title=(p2G4[861]),
Desc=(p2G4[862]),
Default=PvL,
Callback=function(_KNyUo)
PvL=_KNyUo
for xM9 in pairs(yOa9)do
if xM9 and xM9 .Parent then
xM9 .Color=PvL
end
end
end,
})
local Jjq=rSLD:Tab({
Title=(p2G4[863]),
Icon=(p2G4[864]),
})
if wj3(0)~=3004622803 then error(0x39c1) end
local Jjq=Jjq:Section({Title=(p2G4[865]),Opened=(((2-1)==0x1))})
if((RLt(398,3615,1)%73)>=0x49)then end
Jjq:Toggle({
Title=(p2G4[866]),
Value=(((1+1)==0x1)),
Callback=function(_eF47)
sCQ6=_eF47
if sCQ6 then
_YOEcG()
else
Qh0s()
end
end,
})
Jjq:Slider({
Title=(p2G4[867]),
Step=(0x9-0x8),
Value={Min=(0x1ff-0x1fe),Max=(0x280-0x276),Default=(0x293-0x291)},
Callback=function(E41)
bhUOj=E41
end,
})
if((RLt(1541,713,5)%85)>=0x55)then end
Jjq:Button({
Title=(p2G4[868]),
Callback=function()
QCm={}
end,
})
if((RLt(3840,440,2)%23)>=0x17)then end
Jjq:Button({
Title=(p2G4[869]),
Callback=function()
if not sCQ6 then
return
end
local _AWc5A=xKwWJ:WaitForChild((p2G4[870]))
_IY8A(_AWc5A)
pcall(function()
for YmWK2,U6NT in pairs(_jK9:GetChildren())do
if U6NT:IsA((p2G4[871]))then
_IY8A(U6NT)
end
end
end)
end,
})
