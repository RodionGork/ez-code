#!/usr/bin/env node
//generated file, don't edit directly
function atan2(a,b){return Math.atan2(a,b)}
function callname(f,a){return eval(f)(...a);}
function delkey(a,k){delete a[k]}
function eq(a,b){return a == b}
function getwdef(h,k,d){let res=h[k];return typeof(res)!=="undefined"?res:d}
function halt(c,m){throw new Error(m)}
function haskey(k,o){return typeof(Object.hasOwn)=="function"?Object.hasOwn(o,k):k in o}
function int(x){return Math.trunc(x)}
function isarray(a){return Array.isArray(a)}
function join(sep,a){return a.join(sep)}
function len(a){return a.length}
function lower(a){return a.toLowerCase()}
function match(s,r){let f=r.match(/\(\?([iusm])+\)/);if(f){r=r.replace(f[0],"");f=f[1]}else{f=""}return s.match(new RegExp(r,f))!==null}
function matchcap(s,r){let f=r.match(/\(\?([iusm])+\)/);if(f){r=r.replace(f[0],"");f=f[1]}else{f=""}let x = s.match(new RegExp(r,f));return x!==null?x.slice(1):false}
function ord(s){return s.charCodeAt(0)}
function pop(a){return a.pop()}
function push(a,x){a.push(x)}
function scmp(a,b){return a.localeCompare(b)}
function shift(a){return a.shift()}
function slen(s){return s.length}
function slice(a,s,e){return a.slice(s,e+1)}
function sort(a){return [...a].sort()}
function split(sep,a,lim){if(arguments.length<3)return a.split(new RegExp(sep));let r=[];while(--lim){let m=a.match(sep);if(m===null)break;r.push(a.slice(0,m.index));a=a.slice(m.index+m[0].length)}r.push(a);return r}
function spos(s,x){return s.indexOf(x)}
function ss(s,p,l){if(typeof(l)=="undefined")l=s.length-p;if(p<0)p+=s.length;let t=(l<0)?s.length+l:p+l;return s.substring(p,t)}
function subst(a,p,s){return a.replace(new RegExp(p,"g"),s)}
function tojson(v,f){return JSON.stringify(v,null,typeof(f)!="undefined"&&f>0?f:null)}
function trim(s){return s.trim()}
function unshift(a,e){a.unshift(e)}
function upper(a){return a.toUpperCase()}
function writeln(..._){console.log(_.join(""))}
function writelne(..._){process.stderr.write(_.join("")+"\n")}
let flib={};
let lb=[];
push(lb,['callname', String.raw`sub callname{(\&{$_[0]})->(@{$_[1]});}`,'']);
push(lb,['delkey','sub delkey{delete($_[0]->{$_[1]});}','']);
push(lb,['eq','sub streq{$_[0] eq $_[1];}','streq']);
push(lb,['getwdef','sub getwdef {($_[0])->{$_[1]}//$_[2];}','']);
push(lb,['halt','sub halt{say($_[1]);exit($_[0]);}','']);
push(lb,['haskey','sub haskey{defined $_[1]->{$_[0]};}','']);
push(lb,['isarray','sub isarray{ref($_[0]) eq "ARRAY";}','']);
push(lb,['join','sub ajoin{join $_[0], @{$_[1]}}','ajoin']);
push(lb,['keys', String.raw`sub hkeys{my @res = keys(%{$_[0]}); \@res;}`,'hkeys']);
push(lb,['len','sub len{scalar @{$_[0]};}','']);
push(lb,['lower','','lc']);
push(lb,['match','sub match{$_[0] =~ qr/$_[1]/;}','']);
push(lb,['matchcap', String.raw`sub matchcap{my @r = $_[0] =~ qr/$_[1]/;@r?\@r:0;}`,'']);
push(lb,['pop','sub apop{pop @{$_[0]};}','apop']);
push(lb,['push','sub apush{push @{$_[0]}, $_[1];}','apush']);
push(lb,['readln','sub readln{print $_[0]if@_;<>;}','']);
push(lb,['rnd','','rand']);
push(lb,['scmp','sub scmp{$_[0] cmp $_[1];}','']);
push(lb,['slen','','length']);
push(lb,['slice', String.raw`sub slice{my @res = @{$_[0]}[$_[1] .. $_[2]];\@res;}`,'']);
push(lb,['shift','sub ashift{shift @{$_[0]};}','ashift']);
push(lb,['sort', String.raw`sub asort{my @res = sort @{$_[0]};\@res;}`,'asort']);
push(lb,['split', String.raw`sub asplit{my @res = split($_[0],$_[1],($_[2]//0)); \@res;}`,'asplit']);
push(lb,['spos','','index']);
push(lb,['ss','','substr']);
push(lb,['subst','sub subst{$_[0] =~ s/$_[1]/$_[2]/rg;}','']);
push(lb,['tojson','sub tojson{require JSON::PP;my $j=JSON::PP->new->utf8;$j=$j->pretty->indent_length($_[1]) if @_>1&&$_[1];$j->encode($_[0]);}','']);
push(lb,['trim', String.raw`sub trim{$_[0] =~ s/^\s+|\s+$//rg;}`,'']);
push(lb,['unshift','sub aunshift{unshift @{$_[0]}, $_[1];}','aunshift']);
push(lb,['upper','','uc']);
push(lb,['writeln','sub writeln{say(@_);}','']);
push(lb,['writelne','sub writelne{say(STDERR @_);}','']);
flib['pl']=lb;
lb=[];
push(lb,['atan2','function atan2(a,b){return Math.atan2(a,b)}','']);
push(lb,['callname','function callname(f,a){return eval(f)(...a);}','']);
push(lb,['chr','','String.fromCharCode']);
push(lb,['delkey','function delkey(a,k){delete a[k]}','']);
push(lb,['eq','function eq(a,b){return a == b}','']);
push(lb,['getwdef','function getwdef(h,k,d){let res=h[k];return typeof(res)!=="undefined"?res:d}','']);
push(lb,['halt','function halt(c,m){throw new Error(m)}','']);
push(lb,['haskey','function haskey(k,o){return typeof(Object.hasOwn)=="function"?Object.hasOwn(o,k):k in o}','']);
push(lb,['int','function int(x){return Math.trunc(x)}','']);
push(lb,['isarray','function isarray(a){return Array.isArray(a)}','']);
push(lb,['join','function join(sep,a){return a.join(sep)}','']);
push(lb,['keys','','Object.keys']);
push(lb,['len','function len(a){return a.length}','']);
push(lb,['lower','function lower(a){return a.toLowerCase()}','']);
push(lb,['match', String.raw`function match(s,r){let f=r.match(/\(\?([iusm])+\)/);if(f){r=r.replace(f[0],"");f=f[1]}else{f=""}return s.match(new RegExp(r,f))!==null}`,'']);
push(lb,['matchcap', String.raw`function matchcap(s,r){let f=r.match(/\(\?([iusm])+\)/);if(f){r=r.replace(f[0],"");f=f[1]}else{f=""}let x = s.match(new RegExp(r,f));return x!==null?x.slice(1):false}`,'']);
push(lb,['ord','function ord(s){return s.charCodeAt(0)}','']);
push(lb,['pop','function pop(a){return a.pop()}','']);
push(lb,['push','function push(a,x){a.push(x)}','']);
push(lb,['readln','','prompt']);
push(lb,['rnd','','Math.random']);
push(lb,['scmp','function scmp(a,b){return a.localeCompare(b)}','']);
push(lb,['slen','function slen(s){return s.length}','']);
push(lb,['slice','function slice(a,s,e){return a.slice(s,e+1)}','']);
push(lb,['shift','function shift(a){return a.shift()}','']);
push(lb,['sort','function sort(a){return [...a].sort()}','']);
push(lb,['split','function split(sep,a,lim){if(arguments.length<3)return a.split(new RegExp(sep));let r=[];while(--lim){let m=a.match(sep);if(m===null)break;r.push(a.slice(0,m.index));a=a.slice(m.index+m[0].length)}r.push(a);return r}','']);
push(lb,['spos','function spos(s,x){return s.indexOf(x)}','']);
push(lb,['ss','function ss(s,p,l){if(typeof(l)=="undefined")l=s.length-p;if(p<0)p+=s.length;let t=(l<0)?s.length+l:p+l;return s.substring(p,t)}','']);
push(lb,['subst','function subst(a,p,s){return a.replace(new RegExp(p,"g"),s)}','']);
push(lb,['tojson','function tojson(v,f){return JSON.stringify(v,null,typeof(f)!="undefined"&&f>0?f:null)}','']);
push(lb,['trim','function trim(s){return s.trim()}','']);
push(lb,['unshift','function unshift(a,e){a.unshift(e)}','']);
push(lb,['upper','function upper(a){return a.toUpperCase()}','']);
push(lb,['writeln','function writeln(..._){console.log(_.join(""))}','']);
push(lb,['writelne', String.raw`function writelne(..._){process.stderr.write(_.join("")+"\n")}`,'']);
flib['js']=lb;
lb=[];
push(lb,['callname','function callname($f,$a){return call_user_func($f,...$a);}','']);
push(lb,['delkey','function delkey(&$a,$k){unset($a[$k]);}','']);
push(lb,['eq','function eq($a,$b){return $a==$b;}','']);
push(lb,['getwdef','function getwdef($h,$k,$d){return $h[$k]??$d;}','']);
push(lb,['halt', String.raw`function halt($c,$m){echo "$m\n";exit($c);}`,'']);
push(lb,['haskey','','array_key_exists']);
push(lb,['int','','intval']);
push(lb,['isarray','function isarray($a){$f="array_is_list";return is_array($a)&&(function_exists($f)?$f($a):array_key_exists(count($a)-1,$a));}','']);
push(lb,['join','','implode']);
push(lb,['keys','','array_keys']);
push(lb,['len','','count']);
push(lb,['lower','','strtolower']);
push(lb,['match','function smatch($s,$r){return preg_match("/$r/",$s);}','smatch']);
push(lb,['matchcap','function matchcap($s,$r){$m=[];return preg_match("/$r/", $s, $m)?array_slice($m,1):false;}','']);
push(lb,['pop','','array_pop']);
push(lb,['push','','array_push']);
push(lb,['readln','','readline']);
push(lb,['rnd','function rnd(){return rand()/getrandmax();}','']);
push(lb,['scmp','function scmp($a,$b){return ($a>$b)-($a<$b);}','']);
push(lb,['slen','','strlen']);
push(lb,['slice','','array_slice']);
push(lb,['shift','','array_shift']);
push(lb,['sort','function ipsort($a){$res=$a;sort($res);return $res;}','ipsort']);
push(lb,['split','function split($sep,$a,$lim=0){return preg_split("/$sep/",$a,$lim,PREG_SPLIT_NO_EMPTY);}','']);
push(lb,['spos','function spos($s,$x){$r=strpos($s,$x);return $r!==false?$r:-1;}','']);
push(lb,['ss','','substr']);
push(lb,['subst','function subst($a,$r,$s){return preg_replace("/$r/",$s,$a);}','']);
push(lb,['tojson','function tojson($v,$f=0){return json_encode($v, $f?JSON_PRETTY_PRINT:0);}','']);
push(lb,['upper','','strtoupper']);
push(lb,['unshift','','array_unshift']);
push(lb,['writeln', String.raw`function writeln(...$args){echo implode("", $args)."\n";}`,'']);
push(lb,['writelne', String.raw`function writelne(...$args){fwrite(STDERR, implode("", $args)."\n")."\n";}`,'']);
flib['php']=lb;
lb=[];
push(lb,['atan2','def atan2(a,b): return math.atan2(a,b)','']);
push(lb,['callname','def callname(f,a):return eval(f)(*a)','']);
push(lb,['delkey','def delkey(a,k):del a[k]','']);
push(lb,['eq','def eq(a,b):return str(a)==str(b)','']);
push(lb,['getwdef','def getwdef(h,k,d):return h.get(k,d)','']);
push(lb,['halt','def halt(c,m):print(m);sys.exit(c)','']);
push(lb,['haskey','def haskey(k,d):return k in d','']);
push(lb,['isarray','def isarray(a):return isinstance(a,list)','']);
push(lb,['join','def join(s,a):return s.join([str(x) for x in a])','']);
push(lb,['keys','def keys(a):return a.keys()','']);
push(lb,['lower','def lower(a):return a.lower()','']);
push(lb,['match','def match(s,r):return re.search(r,s) is not None','']);
push(lb,['matchcap','def matchcap(s,r):m=re.search(r,s); return list(m.groups()) if m is not None else False','']);
push(lb,['pop','def pop(a):return a.pop()','']);
push(lb,['push','def push(a,x):a.append(x)','']);
push(lb,['readln','','input']);
push(lb,['rnd','def rnd():import random;return random.random()','']);
push(lb,['scmp','def scmp(a,b):return (a>b)-(a<b)','']);
push(lb,['slen','','len']);
push(lb,['slice','def slice(a,s,e):return a[s:e+1]','']);
push(lb,['shift','def shift(a):return a.pop(0)','']);
push(lb,['sort','','sorted']);
push(lb,['split','def split(r,a,lim=1):return list(a) if r=="" else re.split(r,a,lim-1)','']);
push(lb,['spos','def spos(s,x):return s.find(x)','']);
push(lb,['ss','def ss(s,p,l=0):l=l if l!=0 else len(s)-p;p=p if p>=0 else p+len(s);t=len(s)+l if l<0 else p+l;return s[p:t]','']);
push(lb,['subst','def subst(a,r,s):return re.sub(r,s,a)','']);
push(lb,['tojson','def tojson(v,f=0):return json.dumps(v,indent=(None if f==0 else f))','']);
push(lb,['trim','def trim(s): return s.strip()','']);
push(lb,['upper','def upper(a):return a.upper()','']);
push(lb,['unshift','def unshift(a,x):a.insert(0,x)','']);
push(lb,['writeln','def writeln(*args): print(*args, sep="")','']);
push(lb,['writelne','def writelne(*args): print(*args, sep="", file=sys.stderr)','']);
flib['py']=lb;
function funclib(lang){
  let res={};
  for(let a of flib[lang]){
    res[a[0]]=[a[1],a[2],0];
  }
  return res;
}
let kws={'def':'p_def','fn':'p_defn','while':'p_cond','if':'p_cond','else':'p_cond','elsif':'p_cond','for':'p_cond','ret':'p_onekw','break':'p_onekw','cont':'p_onekw',};
let data;
let cur=0;
let pos=[1,1];
function adv(){
  let c=data[cur];
  cur+=1;
  if(!eq(c,"\n")){
    pos[1]+=1;
  }
  else{
    pos[0]+=1;
    pos[1]=1;
  }
  return c;
}
function peek(){
  return data[cur];
}
function err(msg){
  halt(1,msg+' at '+join(':',pos));
}
function fetch_cmp_op(){
  let op=adv();
  if(match(op, String.raw`[\<\>]`)){
    if(eq(peek(),'=')){
      op+=adv();
    }
    return op;
  }
  if(!eq(adv(),'=')){
    err('unknown comparison operator');
  }
  return op+'=';
}
function fetch_log_op(){
  let op=adv();
  if(!eq(adv(),op)){
    err('unknown logic operator');
  }
  return op+op;
}
function p_args(msg){
  adv();
  p_space();
  let args=[];
  p_space();
  if(!eq(peek(),')')){
    while(1){
      push(args,p_var(p_word()));
      p_space();
      let rbr=adv();
      if(eq(rbr,')')){
        break;
      }
      if(!eq(rbr,',')){
        err('expected ")" or "," in '+msg);
      }
      p_space();
    }
  }
  else{
    adv();
  }
  return args;
}
function p_array(){
  adv();
  p_space();
  let res=['array'];
  if(!eq(peek(),']')){
    while(1){
      push(res,p_expr());
      p_space();
      let rbr=adv();
      if(eq(rbr,']')){
        break;
      }
      if(!eq(rbr,',')){
        err('expected "]" or "," in array literal');
      }
      p_space();
    }
  }
  else{
    adv();
  }
  return res;
}
function p_asgn(target){
  p_space();
  let op=adv();
  if(!eq(op,'=')){
    if(!match(op, String.raw`[\+\-\*\/%\.]`)||!eq(adv(),'=')){
      err('expected keyword or "=" for assignment');
    }
    op+='=';
  }
  p_space();
  return ['asgn',target,op,p_expr()];
}
function p_assoc(){
  adv();
  p_space();
  let res=['hash'];
  if(!eq(peek(),'}')){
    while(1){
      if(!eq(peek(),'"')&&!eq(peek(),"'")){
        err('expected string for key in hash literal');
      }
      push(res,p_str());
      p_space();
      if(!eq(adv(),':')){
        err('expected ":" after key in hash literal');
      }
      p_space();
      push(res,p_expr());
      p_space();
      let rbr=adv();
      if(eq(rbr,'}')){
        break;
      }
      if(!eq(rbr,',')){
        err('expected "}" or "," in hash literal');
      }
      p_space();
    }
  }
  else{
    adv();
  }
  return res;
}
function p_block(res){
  let startline=pos[0];
  adv();
  push(res,stlist());
  push(res,'blk');
  p_space();
  if(!eq(adv(),'}')){
    err('expected "}" to end block (started around line '+startline+')');
  }
  return res;
}
function p_call(fname){
  p_space();
  if(!eq(adv(),'(')){
    err('expected "(" for function call');
  }
  let args=[];
  p_space();
  if(!eq(peek(),')')){
    while(1){
      push(args,p_expr());
      p_space();
      let rbr=adv();
      if(eq(rbr,')')){
        break;
      }
      if(!eq(rbr,',')){
        err('expected ")" or "," in argument list');
      }
      p_space();
    }
  }
  else{
    adv();
  }
  return ['call',fname,args];
}
function p_cond(kw,prev){
  let res=[kw];
  if(match(kw,'else|elsif')&&(len(prev)==0||!match(prev[len(prev)-1][0],'if|elsif'))){
    err(kw+' without preceding if');
  }
  p_space();
  if(!eq(kw,'else')){
    if(!eq(adv(),'(')){
      err('expected "(" before condition');
    }
    p_space();
    if(eq(kw,'for')){
      push(res,p_var(p_word()));
      p_space();
      if(!eq(adv(),':')){
        err('expected ":" in for loop');
      }
      p_space();
    }
    push(res,p_expr());
    p_space();
    if(!eq(adv(),')')){
      err('expected ")" after condition');
    }
    p_space();
  }
  if(eq(peek(),'{')){
    res=p_block(res);
  }
  else{
    push(res,[stmt([])]);
    push(res,'blk');
  }
  return res;
}
function p_def(kw,prev){
  p_space();
  let res=['def'];
  if(eq(peek(),'(')){
    push(res,p_args('variable list'));
  }
  else{
    push(res,p_var(p_word()));
  }
  p_space();
  if(eq(peek(),'=')){
    adv();
    p_space();
    push(res,p_expr());
  }
  return res;
}
function p_defn(kw,prev){
  p_space();
  let name=p_word();
  p_space();
  if(!eq(peek(),'(')){
    err('expected "(" in function definition');
  }
  let args=p_args('function arguments');
  p_space();
  if(!eq(peek(),'{')){
    err('expected "{" to start func body');
  }
  let res=['defn',name,args];
  res=p_block(res);
  return res;
}
function p_expr(){
  let res=p_ex_or();
  p_space();
  if(!eq(peek(),'?')){
    return res;
  }
  adv();
  res=['tern',res];
  p_space();
  push(res,p_expr());
  p_space();
  if(!eq(adv(),':')){
    err('expected ":" in ternary operator');
  }
  p_space();
  push(res,p_expr());
  return res;
}
function p_ex_and(){
  return p_ex_bop('p_ex_cmp','&','fetch_log_op');
}
function p_ex_bop(fnext,expr,fgetop){
  let res=[callname(fnext,[])];
  p_space();
  while(match(peek(),expr)){
    unshift(res,['op',callname(fgetop,[])]);
    p_space();
    push(res,callname(fnext,[]));
    p_space();
  }
  if(len(res)==1){
    return res[0];
  }
  return res;
}
function p_ex_cmp(){
  return p_ex_bop('p_ex_sum', String.raw`[\<\>\!=]`,'fetch_cmp_op');
}
function p_ex_mul(){
  return p_ex_bop('p_value', String.raw`[\*\/%]`,'adv');
}
function p_ex_or(){
  return p_ex_bop('p_ex_and', String.raw`\|`,'fetch_log_op');
}
function p_ex_sum(){
  return p_ex_bop('p_ex_mul', String.raw`[\+\-\.]`,'adv');
}
function p_onekw(w,prev){
  let res=['kw1',w];
  p_space();
  if(eq(w,'ret')&&!eq(peek(),';')){
    push(res,p_expr());
  }
  return res;
}
function p_num(){
  let n='';
  while(match(peek(), String.raw`\d`)){
    n+=adv();
  }
  if(eq(peek(),'.')){
    n+=adv();
    while(match(peek(), String.raw`\d`)){
      n+=adv();
    }
    if(eq(n,'.')){
      err('expected digits before or after decimal point to form number');
    }
  }
  if(eq(peek(),'e')||eq(peek(),'E')){
    n+=adv();
    if(eq(peek(),'+')||eq(peek(),'-')){
      n+=adv();
    }
    if(!match(peek(), String.raw`\d`)){
      err('digit expected in number exponent part');
    }
    while(match(peek(), String.raw`\d`)){
      n+=adv();
    }
  }
  return ['num',n];
}
function p_space(){
  while(match(peek(), String.raw`[\s#]`)){
    if(eq(adv(),'#')){
      while(!eq(peek(),"\n")&&!eq(peek(),"\0")){
        adv();
      }
    }
  }
}
function p_str(){
  let quote=adv();
  let res='';
  let esc=0;
  let start=join(':',pos);
  while(1){
    let c=adv();
    if(eq(c,"\0")){
      err('unterminated string literal starting at '+start);
    }
    if(!esc){
      if(eq(c,quote)){
        break;
      }
      if(eq(c,"\\")){
        esc=1;
      }
    }
    else{
      esc=0;
    }
    res+=c;
  }
  return ['str',res,quote];
}
function p_unary(){
  let op=adv();
  return ['uop',op,p_value()];
}
function p_value(){
  if(match(peek(), String.raw`[A-Za-z\$]`)){
    let name=p_word();
    p_space();
    if(!eq(peek(),'(')){
      return p_var_indexed(name);
    }
    else{
      return p_call(name);
    }
  }
  if(match(peek(), String.raw`[\!\-]`)){
    return p_unary();
  }
  if(match(peek(), String.raw`[\d\.]`)){
    return p_num();
  }
  if(eq(peek(),'"')||eq(peek(),"'")){
    return p_str();
  }
  if(eq(peek(),'[')){
    return p_array();
  }
  if(eq(peek(),'{')){
    return p_assoc();
  }
  if(eq(adv(),'(')){
    let ex=p_expr();
    p_space();
    if(!eq(adv(),')')){
      err('expected ")" to end subexpression');
    }
    return ['brex',ex];
  }
  err('value expected in expression');
}
function p_var(name){
  return ['var',subst(name, String.raw`^\$`,'')];
}
function p_var_indexed(name){
  let v=p_var(name);
  while(match(peek(), String.raw`[\[\{]`)){
    let quote=adv();
    p_space();
    push(v,[quote,p_expr()]);
    p_space();
    quote=String.fromCharCode(ord(quote)+2);
    if(!eq(adv(),quote)){
      err('expected '+quote+' after index expression');
    }
  }
  return v;
}
function p_word(){
  let w=adv();
  while(match(peek(), String.raw`\w`)){
    w+=adv();
  }
  return w;
}
function stmt(prev){
  p_space();
  if(!match(peek(), String.raw`[A-Za-z\$]`)){
    err( String.raw`letter or \'$\' expected at start of statement`);
  }
  let word=p_word();
  if(haskey(word,kws)){
    return callname(kws[word],[word,prev]);
  }
  p_space();
  if(eq(peek(),'(')){
    return p_call(word);
  }
  return p_asgn(p_var_indexed(word));
}
function stlist(){
  let res=[];
  while(1){
    p_space();
    if(eq(peek(),";")){
      adv();
      continue;
    }
    if(eq(peek(),"\0")||eq(peek(),'}')){
      break;
    }
    let st=stmt(res);
    push(res,st);
    p_space();
    if(!eq(st[len(st)-1],'blk')&&!eq(adv(),';')){
      err('expected ";" at the end of statement');
    }
  }
  return res;
}
function to_ast(code){
  cur=0;
  pos=[1,1];
  data=split('',code);
  push(data,"\0");
  let ast=stlist();
  if(!eq(peek(),"\0")){
    err('statement expected');
  }
  return ast;
}
let lib;
let spc;
let indent;
let specific={'pl':{'lang':'pl','var_start':'$','varx_start':'$','hash_idx_quote':'{','var_def':'my','var_list':['(',')'],'fn_def':'sub','break':'last','cont':'next','header':"use v5.16;use warnings;\n",},'js':{'lang':'js','concat_op':'+','hash_arrow':':','var_def':'let','var_list':['[',']'],'fn_def':'function','elsif':'else if',},'php':{'lang':'php','var_start':'$','hash_lit_quote':'[','var_list':['list(',')'],'fn_def':'function','elsif':'elseif','header':"<?php\nif(!defined('STDERR'))define('STDERR',fopen('php://stderr','wb'));\n",},'py':{'lang':'py','concat_op':'+','&&':' and ','||':' or ','!':' not ','hash_arrow':':','var_list':['',''],'fn_def':'def','elsif':'elif','header':"import math;import os;import sys;import re;import json\n",},};
let kw1map={'cont':'continue','ret':'return',};
function array_to_str(expr){
  let res=[];
  let i=1;
  while(i<len(expr)){
    push(res,expr_to_str(expr[i]));
    i+=1;
  }
  return '['+join(',',res)+']';
}
function asgn_to_str(expr){
  let op=expr[2];
  if(eq(op,'.=')){
    op=getwdef(spc,'concat_op','.')+'=';
  }
  return expr_to_str(expr[1])+op+expr_to_str(expr[3]);
}
function block_to_str(content,depth){
  let res=stlist_to_str(content,depth+1);
  if(eq(spc['lang'],'py')){
    res=":\n"+subst(res, String.raw`\s+$`,'');
  }
  else{
    res="{\n"+res+repstr(' ',depth*indent)+'}';
  }
  return res;
}
function calc_globals(fnst){
  let vars={};
  for(let a of fnst[2]){
    vars[a[1]]=-1;
  }
  vars=calc_vars(fnst[3],vars);
  let glo=[];
  for(let name of sort(Object.keys(vars))){
    if(vars[name]>0){
      push(glo,name);
    }
  }
  return glo;
}
function calc_vars(arr,vars){
  if(len(arr)==0){
    return vars;
  }
  if(eq(arr[0],'var')){
    let name=arr[1];
    if(!haskey(name,vars)){
      vars[name]=1;
    }
  }
  else if(eq(arr[0],'def')||eq(arr[0],'for')){
    let name=(eq(arr[1][0],'var'))?arr[1][1]:arr[1][1][1];
    vars[name]=-1;
  }
  for(let x of arr){
    if(isarray(x)){
      vars=calc_vars(x,vars);
    }
  }
  return vars;
}
function call_to_str(expr){
  let name=expr[1];
  let definition=getwdef(lib,name,'');
  if(!eq(definition,'')){
    if(!eq(definition[0],'')){
      lib[name][2]=1;
    }
    if(!eq(definition[1],'')){
      name=definition[1];
    }
  }
  let res=name+'(';
  if(len(expr[2])!=0){
    let i=0;
    while(1){
      res+=expr_to_str(expr[2][i]);
      i+=1;
      if(i>=len(expr[2])){
        break;
      }
      res+=',';
    }
  }
  return res+')';
}
function cond_to_str(st,depth){
  let expr=st[0];
  if(eq(expr,'for')){
    expr=for_head_to_str(var_to_str(st[1]),expr_to_str(st[2]));
  }
  else if(!eq(expr,'else')){
    expr=getwdef(spc,expr,expr)+'('+expr_to_str(st[1])+')';
  }
  return expr+block_to_str(st[len(st)-2],depth);
}
function def_to_str(expr){
  let noinit=(len(expr)==2);
  let kw=getwdef(spc,'var_def','');
  if(eq(kw,'')){
    if(noinit){
      return '';
    }
  }
  else{
    kw+=' ';
  }
  let init=noinit?'':expr_to_str(expr[2]);
  if(!isarray(expr[1][0])){
    kw+=var_to_str(expr[1]);
  }
  else{
    let vars=[];
    for(let a of expr[1]){
      push(vars,var_to_str(a));
    }
    let vlist=spc['var_list'];
    kw+=vlist[0]+join(',',vars)+vlist[1];
    if(eq(spc['lang'],'pl')){
      init='@{'+init+'}';
    }
  }
  return kw+(noinit?'':'='+init);
}
function expr_to_str(expr){
  if(!isarray(expr[0])){
    expr=[expr];
  }
  let elem=expr[0];
  let type=elem[0];
  if(eq(type,'op')){
    let a=expr_to_str(slice(expr,1,len(expr)-2));
    let b=expr_to_str([expr[len(expr)-1]]);
    let op=elem[1];
    if(eq(op,'.')){
      op=getwdef(spc,'concat_op',' . ');
      if(eq(spc['lang'],'py')){
        a='str('+a+')';
        b='str('+b+')';
      }
    }
    return a+getwdef(spc,op,op)+b;
  }
  else if(eq(type,'uop')){
    let op=elem[1];
    return getwdef(spc,op,op)+expr_to_str(elem[2]);
  }
  else if(eq(type,'tern')){
    return ternary_to_str(elem);
  }
  else if(eq(type,'num')){
    return elem[1];
  }
  else if(eq(type,'str')){
    return lit_to_str(elem);
  }
  else if(eq(type,'var')){
    return var_to_str(elem);
  }
  else if(eq(type,'brex')){
    return '('+expr_to_str(elem[1])+')';
  }
  else if(eq(type,'call')){
    return call_to_str(elem);
  }
  else if(eq(type,'array')){
    return array_to_str(elem);
  }
  else if(eq(type,'hash')){
    return hash_to_str(elem);
  }
  else if(isarray(elem[1])){
    return expr_to_str(elem);
  }
  halt('unexpected expression element: '+type);
}
function fn_to_str(st,depth){
  let args=[];
  for(let a of st[2]){
    push(args,var_to_str(a));
  }
  let globals=calc_globals(st);
  if(len(globals)>0&&match(spc['lang'],'php|py')){
    unshift(st[3],['global',globals]);
  }
  args='('+join(',',args)+')';
  let res=spc['fn_def']+' '+st[1];
  let block=block_to_str(st[3],depth);
  if(!eq(spc['lang'],'pl')){
    res+=args;
  }
  else if(!eq(args,'()')){
    let parts=split( String.raw`\n`,block,2);
    block=parts[0]+' '+spc['var_def']+' '+args+'= @_;'+"\n"+parts[1];
  }
  return res+block;
}
function for_head_to_str(v,expr){
  let lang=spc['lang'];
  if(eq(lang,'pl')){
    return 'for my '+v+' (@{'+expr+'})';
  }
  else if(eq(lang,'js')){
    return 'for(let '+v+' of '+expr+')';
  }
  else if(eq(lang,'php')){
    return 'foreach('+expr+' as '+v+')';
  }
  return 'for '+v+' in '+expr;
}
function globals_to_str(names){
  let vs=getwdef(spc,'var_start','');
  return 'global '+vs+join(','+vs,names);
}
function hash_to_str(expr){
  let lbr=getwdef(spc,'hash_lit_quote','{');
  let res=lbr;
  let i=1;
  while(i<len(expr)){
    res+=expr_to_str(expr[i])+getwdef(spc,'hash_arrow','=>')+expr_to_str(expr[i+1])+',';
    i+=2;
  }
  return res+String.fromCharCode(ord(lbr)+2);
}
function kw1_to_str(expr){
  let res=expr[1];
  res=getwdef(spc,res,res);
  res=getwdef(kw1map,res,res);
  if(len(expr)>2){
    res+=' '+expr_to_str(expr[2]);
  }
  return res;
}
function lit_to_str(elem){
  let q1='"';
  let q2=q1;
  if(eq(elem[2],"'")){
    let backslashed=match(elem[1],"\\\\");
    if(eq(spc['lang'],'py')&&backslashed){
      q1=" r'";
      q2="'";
    }
    else if(eq(spc['lang'],'js')&&backslashed){
      q1=' String.raw`';
      q2='`';
    }
    else{
      q1="'";
      q2="'";
    }
  }
  return q1+elem[1]+q2;
}
function repstr(s,n){
  let res='';
  while(n>0){
    res+=s;
    n-=1;
  }
  return res;
}
function stmt_to_str(st,depth){
  if(eq(st[0],'call')){
    return call_to_str(st);
  }
  else if(eq(st[0],'asgn')){
    return asgn_to_str(st);
  }
  else if(eq(st[0],'def')){
    return def_to_str(st);
  }
  else if(eq(st[0],'defn')){
    return fn_to_str(st,depth);
  }
  else if(eq(st[0],'kw1')){
    return kw1_to_str(st);
  }
  else if(match(st[0],'if|elsif|else|while|for')){
    return cond_to_str(st,depth);
  }
  else if(eq(st[0],'global')){
    return globals_to_str(st[1]);
  }
  return 'unknown_statement';
}
function stlist_to_str(ast,depth){
  let res='';
  for(let st of ast){
    let ststr=stmt_to_str(st,depth);
    if(eq(ststr,'')){
      continue;
    }
    res+=repstr(' ',depth*indent)+ststr;
    if(!eq(st[len(st)-1],'blk')){
      res+=';';
    }
    res+="\n";
  }
  return res;
}
function ternary_to_str(expr){
  let cond=expr_to_str(expr[1]);
  let yes=expr_to_str(expr[2]);
  let no=expr_to_str(expr[3]);
  if(!eq(spc['lang'],'py')){
    return cond+'?'+yes+':'+no;
  }
  return yes+' if '+cond+' else '+no;
}
function var_to_str(elem){
  let res=getwdef(spc,'var_start','')+elem[1];
  if(len(elem)>2){
    res=getwdef(spc,'varx_start','')+res;
    let i=2;
    while(i<len(elem)){
      let quote=elem[i][0];
      if(eq(quote,'{')){
        quote=getwdef(spc,'hash_idx_quote','[');
      }
      res+=quote+expr_to_str(elem[i][1])+String.fromCharCode(ord(quote)+2);
      i+=1;
    }
  }
  return res;
}
function ast_to_str(ast,lang,ind,libhdr){
  indent=ind;
  spc=specific[lang];
  lib=funclib(lang);
  let prefix='';
  let code=stlist_to_str(ast,0);
  if(libhdr){
    prefix+=getwdef(spc,'header','');
    for(let fname of sort(Object.keys(lib))){
      let row=lib[fname];
      if(!eq(row[0],'')&&(lib[fname][2]||libhdr>1)){
        prefix+=lib[fname][0]+"\n";
      }
    }
  }
  return prefix+code;
}
let outfile='';
function main(allargs,defaultlang){
  let args=[];
  let libhdr=1;
  let run=0;
  let outlang='';
  for(let a of allargs){
    if(eq(ss(a,0,1),'-')){
      a=ss(a,1);
      if(match(a,'js|pl|php|py|ast')){
        outlang=a;
      }
      else if(eq(a,'bare')){
        libhdr=0;
      }
      else if(eq(a,'lib')){
        libhdr=2;
      }
      else if(eq(a,'run')){
        run=1;
      }
    }
    else{
      push(args,a);
    }
  }
  if(len(args)==0){
    halt(1,'Usage: ez-code <source> [output] [-pl|-js|-php|-py|-ast] [-bare|-lib|-run]');
  }
  let code=callname('readinput',[args[0]]);
  if(eq(code,'')){
    halt(1,'source file opening failed');
  }
  outfile=len(args)>1?args[1]:'';
  let ast=to_ast(code);
  if(eq(outlang,'ast')){
    writeln(tojson(ast,2));
    return '';
  }
  if(eq(outlang,'')&&!eq(outfile,'')){
    outlang=subst(outfile, String.raw`.*\.`,'');
  }
  if(eq(outlang,'')){
    outlang=defaultlang;
  }
  let result=ast_to_str(ast,outlang,2,run?(eq(outlang,'py')?1:0):libhdr);
  if(run){
    autorun(result);
  }
  if(!eq(outfile,'')){
    return result;
  }
  writeln(result);
  return '';
}
// intended for in-browser run, not standalone - so it is empty for now
