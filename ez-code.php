#!/usr/bin/env php
<?php /*generated file, don't edit directly*/ ?>
<?php
if(!defined('STDERR'))define('STDERR',fopen('php://stderr','wb'));
function callname($f,$a){return call_user_func($f,...$a);}
function delkey(&$a,$k){unset($a[$k]);}
function eq($a,$b){return $a==$b;}
function getwdef($h,$k,$d){return $h[$k]??$d;}
function halt($c,$m){echo "$m\n";exit($c);}
function isarray($a){$f="array_is_list";return is_array($a)&&(function_exists($f)?$f($a):array_key_exists(count($a)-1,$a));}
function smatch($s,$r){return preg_match("/$r/",$s);}
function matchcap($s,$r){$m=[];return preg_match("/$r/", $s, $m)?array_slice($m,1):false;}
function rnd(){return rand()/getrandmax();}
function scmp($a,$b){return ($a>$b)-($a<$b);}
function ipsort($a){$res=$a;sort($res);return $res;}
function split($sep,$a,$lim=0){return preg_split("/$sep/",$a,$lim,PREG_SPLIT_NO_EMPTY);}
function spos($s,$x){$r=strpos($s,$x);return $r!==false?$r:-1;}
function subst($a,$r,$s){return preg_replace("/$r/",$s,$a);}
function tojson($v,$f=0){return json_encode($v, $f?JSON_PRETTY_PRINT:0);}
function writeln(...$args){echo implode("", $args)."\n";}
function writelne(...$args){fwrite(STDERR, implode("", $args)."\n")."\n";}
$flib=[];
$lb=[];
array_push($lb,['callname','sub callname{(\&{$_[0]})->(@{$_[1]});}','']);
array_push($lb,['delkey','sub delkey{delete($_[0]->{$_[1]});}','']);
array_push($lb,['eq','sub streq{$_[0] eq $_[1];}','streq']);
array_push($lb,['getwdef','sub getwdef {($_[0])->{$_[1]}//$_[2];}','']);
array_push($lb,['halt','sub halt{say($_[1]);exit($_[0]);}','']);
array_push($lb,['haskey','sub haskey{defined $_[1]->{$_[0]};}','']);
array_push($lb,['isarray','sub isarray{ref($_[0]) eq "ARRAY";}','']);
array_push($lb,['join','sub ajoin{join $_[0], @{$_[1]}}','ajoin']);
array_push($lb,['keys','sub hkeys{my @res = keys(%{$_[0]}); \@res;}','hkeys']);
array_push($lb,['len','sub len{scalar @{$_[0]};}','']);
array_push($lb,['lower','','lc']);
array_push($lb,['match','sub match{$_[0] =~ qr/$_[1]/;}','']);
array_push($lb,['matchcap','sub matchcap{my @r = $_[0] =~ qr/$_[1]/;@r?\@r:0;}','']);
array_push($lb,['pop','sub apop{pop @{$_[0]};}','apop']);
array_push($lb,['push','sub apush{push @{$_[0]}, $_[1];}','apush']);
array_push($lb,['readln','sub readln{print $_[0]if@_;<>;}','']);
array_push($lb,['rnd','','rand']);
array_push($lb,['scmp','sub scmp{$_[0] cmp $_[1];}','']);
array_push($lb,['slen','','length']);
array_push($lb,['slice','sub slice{my @res = @{$_[0]}[$_[1] .. $_[2]];\@res;}','']);
array_push($lb,['shift','sub ashift{shift @{$_[0]};}','ashift']);
array_push($lb,['sort','sub asort{my @res = sort @{$_[0]};\@res;}','asort']);
array_push($lb,['split','sub asplit{my @res = split($_[0],$_[1],($_[2]//0)); \@res;}','asplit']);
array_push($lb,['spos','','index']);
array_push($lb,['ss','','substr']);
array_push($lb,['subst','sub subst{$_[0] =~ s/$_[1]/$_[2]/rg;}','']);
array_push($lb,['tojson','sub tojson{require JSON::PP;my $j=JSON::PP->new->utf8;$j=$j->pretty->indent_length($_[1]) if @_>1&&$_[1];$j->encode($_[0]);}','']);
array_push($lb,['trim','sub trim{$_[0] =~ s/^\s+|\s+$//rg;}','']);
array_push($lb,['unshift','sub aunshift{unshift @{$_[0]}, $_[1];}','aunshift']);
array_push($lb,['upper','','uc']);
array_push($lb,['writeln','sub writeln{say(@_);}','']);
array_push($lb,['writelne','sub writelne{say(STDERR @_);}','']);
$flib['pl']=$lb;
$lb=[];
array_push($lb,['atan2','function atan2(a,b){return Math.atan2(a,b)}','']);
array_push($lb,['callname','function callname(f,a){return eval(f)(...a);}','']);
array_push($lb,['chr','','String.fromCharCode']);
array_push($lb,['delkey','function delkey(a,k){delete a[k]}','']);
array_push($lb,['eq','function eq(a,b){return a == b}','']);
array_push($lb,['getwdef','function getwdef(h,k,d){let res=h[k];return typeof(res)!=="undefined"?res:d}','']);
array_push($lb,['halt','function halt(c,m){throw new Error(m)}','']);
array_push($lb,['haskey','function haskey(k,o){return typeof(Object.hasOwn)=="function"?Object.hasOwn(o,k):k in o}','']);
array_push($lb,['int','function int(x){return Math.trunc(x)}','']);
array_push($lb,['isarray','function isarray(a){return Array.isArray(a)}','']);
array_push($lb,['join','function join(sep,a){return a.join(sep)}','']);
array_push($lb,['keys','','Object.keys']);
array_push($lb,['len','function len(a){return a.length}','']);
array_push($lb,['lower','function lower(a){return a.toLowerCase()}','']);
array_push($lb,['match','function match(s,r){let f=r.match(/\(\?([iusm])+\)/);if(f){r=r.replace(f[0],"");f=f[1]}else{f=""}return s.match(new RegExp(r,f))!==null}','']);
array_push($lb,['matchcap','function matchcap(s,r){let f=r.match(/\(\?([iusm])+\)/);if(f){r=r.replace(f[0],"");f=f[1]}else{f=""}let x = s.match(new RegExp(r,f));return x!==null?x.slice(1):false}','']);
array_push($lb,['ord','function ord(s){return s.charCodeAt(0)}','']);
array_push($lb,['pop','function pop(a){return a.pop()}','']);
array_push($lb,['push','function push(a,x){a.push(x)}','']);
array_push($lb,['readln','','prompt']);
array_push($lb,['rnd','','Math.random']);
array_push($lb,['scmp','function scmp(a,b){return a.localeCompare(b)}','']);
array_push($lb,['slen','function slen(s){return s.length}','']);
array_push($lb,['slice','function slice(a,s,e){return a.slice(s,e+1)}','']);
array_push($lb,['shift','function shift(a){return a.shift()}','']);
array_push($lb,['sort','function sort(a){return [...a].sort()}','']);
array_push($lb,['split','function split(sep,a,lim){if(arguments.length<3)return a.split(new RegExp(sep));let r=[];while(--lim){let m=a.match(sep);if(m===null)break;r.push(a.slice(0,m.index));a=a.slice(m.index+m[0].length)}r.push(a);return r}','']);
array_push($lb,['spos','function spos(s,x){return s.indexOf(x)}','']);
array_push($lb,['ss','function ss(s,p,l){if(typeof(l)=="undefined")l=s.length-p;if(p<0)p+=s.length;let t=(l<0)?s.length+l:p+l;return s.substring(p,t)}','']);
array_push($lb,['subst','function subst(a,p,s){return a.replace(new RegExp(p,"g"),s)}','']);
array_push($lb,['tojson','function tojson(v,f){return JSON.stringify(v,null,typeof(f)!="undefined"&&f>0?f:null)}','']);
array_push($lb,['trim','function trim(s){return s.trim()}','']);
array_push($lb,['unshift','function unshift(a,e){a.unshift(e)}','']);
array_push($lb,['upper','function upper(a){return a.toUpperCase()}','']);
array_push($lb,['writeln','function writeln(..._){console.log(_.join(""))}','']);
array_push($lb,['writelne','function writelne(..._){process.stderr.write(_.join("")+"\n")}','']);
$flib['js']=$lb;
$lb=[];
array_push($lb,['callname','function callname($f,$a){return call_user_func($f,...$a);}','']);
array_push($lb,['delkey','function delkey(&$a,$k){unset($a[$k]);}','']);
array_push($lb,['eq','function eq($a,$b){return $a==$b;}','']);
array_push($lb,['getwdef','function getwdef($h,$k,$d){return $h[$k]??$d;}','']);
array_push($lb,['halt','function halt($c,$m){echo "$m\n";exit($c);}','']);
array_push($lb,['haskey','','array_key_exists']);
array_push($lb,['int','','intval']);
array_push($lb,['isarray','function isarray($a){$f="array_is_list";return is_array($a)&&(function_exists($f)?$f($a):array_key_exists(count($a)-1,$a));}','']);
array_push($lb,['join','','implode']);
array_push($lb,['keys','','array_keys']);
array_push($lb,['len','','count']);
array_push($lb,['lower','','strtolower']);
array_push($lb,['match','function smatch($s,$r){return preg_match("/$r/",$s);}','smatch']);
array_push($lb,['matchcap','function matchcap($s,$r){$m=[];return preg_match("/$r/", $s, $m)?array_slice($m,1):false;}','']);
array_push($lb,['pop','','array_pop']);
array_push($lb,['push','','array_push']);
array_push($lb,['readln','','readline']);
array_push($lb,['rnd','function rnd(){return rand()/getrandmax();}','']);
array_push($lb,['scmp','function scmp($a,$b){return ($a>$b)-($a<$b);}','']);
array_push($lb,['slen','','strlen']);
array_push($lb,['slice','','array_slice']);
array_push($lb,['shift','','array_shift']);
array_push($lb,['sort','function ipsort($a){$res=$a;sort($res);return $res;}','ipsort']);
array_push($lb,['split','function split($sep,$a,$lim=0){return preg_split("/$sep/",$a,$lim,PREG_SPLIT_NO_EMPTY);}','']);
array_push($lb,['spos','function spos($s,$x){$r=strpos($s,$x);return $r!==false?$r:-1;}','']);
array_push($lb,['ss','','substr']);
array_push($lb,['subst','function subst($a,$r,$s){return preg_replace("/$r/",$s,$a);}','']);
array_push($lb,['tojson','function tojson($v,$f=0){return json_encode($v, $f?JSON_PRETTY_PRINT:0);}','']);
array_push($lb,['upper','','strtoupper']);
array_push($lb,['unshift','','array_unshift']);
array_push($lb,['writeln','function writeln(...$args){echo implode("", $args)."\n";}','']);
array_push($lb,['writelne','function writelne(...$args){fwrite(STDERR, implode("", $args)."\n")."\n";}','']);
$flib['php']=$lb;
$lb=[];
array_push($lb,['atan2','def atan2(a,b): return math.atan2(a,b)','']);
array_push($lb,['callname','def callname(f,a):return eval(f)(*a)','']);
array_push($lb,['delkey','def delkey(a,k):del a[k]','']);
array_push($lb,['eq','def eq(a,b):return str(a)==str(b)','']);
array_push($lb,['getwdef','def getwdef(h,k,d):return h.get(k,d)','']);
array_push($lb,['halt','def halt(c,m):print(m);sys.exit(c)','']);
array_push($lb,['haskey','def haskey(k,d):return k in d','']);
array_push($lb,['isarray','def isarray(a):return isinstance(a,list)','']);
array_push($lb,['join','def join(s,a):return s.join([str(x) for x in a])','']);
array_push($lb,['keys','def keys(a):return a.keys()','']);
array_push($lb,['lower','def lower(a):return a.lower()','']);
array_push($lb,['match','def match(s,r):return re.search(r,s) is not None','']);
array_push($lb,['matchcap','def matchcap(s,r):m=re.search(r,s); return list(m.groups()) if m is not None else False','']);
array_push($lb,['pop','def pop(a):return a.pop()','']);
array_push($lb,['push','def push(a,x):a.append(x)','']);
array_push($lb,['readln','','input']);
array_push($lb,['rnd','def rnd():import random;return random.random()','']);
array_push($lb,['scmp','def scmp(a,b):return (a>b)-(a<b)','']);
array_push($lb,['slen','','len']);
array_push($lb,['slice','def slice(a,s,e):return a[s:e+1]','']);
array_push($lb,['shift','def shift(a):return a.pop(0)','']);
array_push($lb,['sort','','sorted']);
array_push($lb,['split','def split(r,a,lim=1):return list(a) if r=="" else re.split(r,a,lim-1)','']);
array_push($lb,['spos','def spos(s,x):return s.find(x)','']);
array_push($lb,['ss','def ss(s,p,l=0):l=l if l!=0 else len(s)-p;p=p if p>=0 else p+len(s);t=len(s)+l if l<0 else p+l;return s[p:t]','']);
array_push($lb,['subst','def subst(a,r,s):return re.sub(r,s,a)','']);
array_push($lb,['tojson','def tojson(v,f=0):return json.dumps(v,indent=(None if f==0 else f))','']);
array_push($lb,['trim','def trim(s): return s.strip()','']);
array_push($lb,['upper','def upper(a):return a.upper()','']);
array_push($lb,['unshift','def unshift(a,x):a.insert(0,x)','']);
array_push($lb,['writeln','def writeln(*args): print(*args, sep="")','']);
array_push($lb,['writelne','def writelne(*args): print(*args, sep="", file=sys.stderr)','']);
$flib['py']=$lb;
function funclib($lang){
  global $flib;
  $res=[];
  foreach($flib[$lang] as $a){
    $res[$a[0]]=[$a[1],$a[2],0];
  }
  return $res;
}
$kws=['def'=>'p_def','fn'=>'p_defn','while'=>'p_cond','if'=>'p_cond','else'=>'p_cond','elsif'=>'p_cond','for'=>'p_cond','ret'=>'p_onekw','break'=>'p_onekw','cont'=>'p_onekw',];
$cur=0;
$pos=[1,1];
function adv(){
  global $cur,$data,$pos;
  $c=$data[$cur];
  $cur+=1;
  if(!eq($c,"\n")){
    $pos[1]+=1;
  }
  else{
    $pos[0]+=1;
    $pos[1]=1;
  }
  return $c;
}
function peek(){
  global $cur,$data;
  return $data[$cur];
}
function err($msg){
  global $pos;
  halt(1,$msg . ' at ' . implode(':',$pos));
}
function fetch_cmp_op(){
  $op=adv();
  if(smatch($op,'[\<\>]')){
    if(eq(peek(),'=')){
      $op.=adv();
    }
    return $op;
  }
  if(!eq(adv(),'=')){
    err('unknown comparison operator');
  }
  return $op . '=';
}
function fetch_log_op(){
  $op=adv();
  if(!eq(adv(),$op)){
    err('unknown logic operator');
  }
  return $op . $op;
}
function p_args($msg){
  adv();
  p_space();
  $args=[];
  p_space();
  if(!eq(peek(),')')){
    while(1){
      array_push($args,p_var(p_word()));
      p_space();
      $rbr=adv();
      if(eq($rbr,')')){
        break;
      }
      if(!eq($rbr,',')){
        err('expected ")" or "," in ' . $msg);
      }
      p_space();
    }
  }
  else{
    adv();
  }
  return $args;
}
function p_array(){
  adv();
  p_space();
  $res=['array'];
  if(!eq(peek(),']')){
    while(1){
      array_push($res,p_expr());
      p_space();
      $rbr=adv();
      if(eq($rbr,']')){
        break;
      }
      if(!eq($rbr,',')){
        err('expected "]" or "," in array literal');
      }
      p_space();
    }
  }
  else{
    adv();
  }
  return $res;
}
function p_asgn($target){
  p_space();
  $op=adv();
  if(!eq($op,'=')){
    if(!smatch($op,'[\+\-\*\/%\.]')||!eq(adv(),'=')){
      err('expected keyword or "=" for assignment');
    }
    $op.='=';
  }
  p_space();
  return ['asgn',$target,$op,p_expr()];
}
function p_assoc(){
  adv();
  p_space();
  $res=['hash'];
  if(!eq(peek(),'}')){
    while(1){
      if(!eq(peek(),'"')&&!eq(peek(),"'")){
        err('expected string for key in hash literal');
      }
      array_push($res,p_str());
      p_space();
      if(!eq(adv(),':')){
        err('expected ":" after key in hash literal');
      }
      p_space();
      array_push($res,p_expr());
      p_space();
      $rbr=adv();
      if(eq($rbr,'}')){
        break;
      }
      if(!eq($rbr,',')){
        err('expected "}" or "," in hash literal');
      }
      p_space();
    }
  }
  else{
    adv();
  }
  return $res;
}
function p_block($res){
  global $pos;
  $startline=$pos[0];
  adv();
  array_push($res,stlist());
  array_push($res,'blk');
  p_space();
  if(!eq(adv(),'}')){
    err('expected "}" to end block (started around line ' . $startline . ')');
  }
  return $res;
}
function p_call($fname){
  p_space();
  if(!eq(adv(),'(')){
    err('expected "(" for function call');
  }
  $args=[];
  p_space();
  if(!eq(peek(),')')){
    while(1){
      array_push($args,p_expr());
      p_space();
      $rbr=adv();
      if(eq($rbr,')')){
        break;
      }
      if(!eq($rbr,',')){
        err('expected ")" or "," in argument list');
      }
      p_space();
    }
  }
  else{
    adv();
  }
  return ['call',$fname,$args];
}
function p_cond($kw,$prev){
  $res=[$kw];
  if(smatch($kw,'else|elsif')&&(count($prev)==0||!smatch($prev[count($prev)-1][0],'if|elsif'))){
    err($kw . ' without preceding if');
  }
  p_space();
  if(!eq($kw,'else')){
    if(!eq(adv(),'(')){
      err('expected "(" before condition');
    }
    p_space();
    if(eq($kw,'for')){
      array_push($res,p_var(p_word()));
      p_space();
      if(!eq(adv(),':')){
        err('expected ":" in for loop');
      }
      p_space();
    }
    array_push($res,p_expr());
    p_space();
    if(!eq(adv(),')')){
      err('expected ")" after condition');
    }
    p_space();
  }
  if(eq(peek(),'{')){
    $res=p_block($res);
  }
  else{
    array_push($res,[stmt([])]);
    array_push($res,'blk');
  }
  return $res;
}
function p_def($kw,$prev){
  p_space();
  $res=['def'];
  if(eq(peek(),'(')){
    array_push($res,p_args('variable list'));
  }
  else{
    array_push($res,p_var(p_word()));
  }
  p_space();
  if(eq(peek(),'=')){
    adv();
    p_space();
    array_push($res,p_expr());
  }
  return $res;
}
function p_defn($kw,$prev){
  p_space();
  $name=p_word();
  p_space();
  if(!eq(peek(),'(')){
    err('expected "(" in function definition');
  }
  $args=p_args('function arguments');
  p_space();
  if(!eq(peek(),'{')){
    err('expected "{" to start func body');
  }
  $res=['defn',$name,$args];
  $res=p_block($res);
  return $res;
}
function p_expr(){
  $res=p_ex_or();
  p_space();
  if(!eq(peek(),'?')){
    return $res;
  }
  adv();
  $res=['tern',$res];
  p_space();
  array_push($res,p_expr());
  p_space();
  if(!eq(adv(),':')){
    err('expected ":" in ternary operator');
  }
  p_space();
  array_push($res,p_expr());
  return $res;
}
function p_ex_and(){
  return p_ex_bop('p_ex_cmp','&','fetch_log_op');
}
function p_ex_bop($fnext,$expr,$fgetop){
  $res=[callname($fnext,[])];
  p_space();
  while(smatch(peek(),$expr)){
    array_unshift($res,['op',callname($fgetop,[])]);
    p_space();
    array_push($res,callname($fnext,[]));
    p_space();
  }
  if(count($res)==1){
    return $res[0];
  }
  return $res;
}
function p_ex_cmp(){
  return p_ex_bop('p_ex_sum','[\<\>\!=]','fetch_cmp_op');
}
function p_ex_mul(){
  return p_ex_bop('p_value','[\*\/%]','adv');
}
function p_ex_or(){
  return p_ex_bop('p_ex_and','\|','fetch_log_op');
}
function p_ex_sum(){
  return p_ex_bop('p_ex_mul','[\+\-\.]','adv');
}
function p_onekw($w,$prev){
  $res=['kw1',$w];
  p_space();
  if(eq($w,'ret')&&!eq(peek(),';')){
    array_push($res,p_expr());
  }
  return $res;
}
function p_num(){
  $n='';
  while(smatch(peek(),'\d')){
    $n.=adv();
  }
  if(eq(peek(),'.')){
    $n.=adv();
    while(smatch(peek(),'\d')){
      $n.=adv();
    }
    if(eq($n,'.')){
      err('expected digits before or after decimal point to form number');
    }
  }
  if(eq(peek(),'e')||eq(peek(),'E')){
    $n.=adv();
    if(eq(peek(),'+')||eq(peek(),'-')){
      $n.=adv();
    }
    if(!smatch(peek(),'\d')){
      err('digit expected in number exponent part');
    }
    while(smatch(peek(),'\d')){
      $n.=adv();
    }
  }
  return ['num',$n];
}
function p_space(){
  while(smatch(peek(),'[\s#]')){
    if(eq(adv(),'#')){
      while(!eq(peek(),"\n")&&!eq(peek(),"\0")){
        adv();
      }
    }
  }
}
function p_str(){
  global $pos;
  $quote=adv();
  $res='';
  $esc=0;
  $start=implode(':',$pos);
  while(1){
    $c=adv();
    if(eq($c,"\0")){
      err('unterminated string literal starting at ' . $start);
    }
    if(!$esc){
      if(eq($c,$quote)){
        break;
      }
      if(eq($c,"\\")){
        $esc=1;
      }
    }
    else{
      $esc=0;
    }
    $res.=$c;
  }
  return ['str',$res,$quote];
}
function p_unary(){
  $op=adv();
  return ['uop',$op,p_value()];
}
function p_value(){
  if(smatch(peek(),'[A-Za-z\$]')){
    $name=p_word();
    p_space();
    if(!eq(peek(),'(')){
      return p_var_indexed($name);
    }
    else{
      return p_call($name);
    }
  }
  if(smatch(peek(),'[\!\-]')){
    return p_unary();
  }
  if(smatch(peek(),'[\d\.]')){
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
    $ex=p_expr();
    p_space();
    if(!eq(adv(),')')){
      err('expected ")" to end subexpression');
    }
    return ['brex',$ex];
  }
  err('value expected in expression');
}
function p_var($name){
  return ['var',subst($name,'^\$','')];
}
function p_var_indexed($name){
  $v=p_var($name);
  while(smatch(peek(),'[\[\{]')){
    $quote=adv();
    p_space();
    array_push($v,[$quote,p_expr()]);
    p_space();
    $quote=chr(ord($quote)+2);
    if(!eq(adv(),$quote)){
      err('expected ' . $quote . ' after index expression');
    }
  }
  return $v;
}
function p_word(){
  $w=adv();
  while(smatch(peek(),'\w')){
    $w.=adv();
  }
  return $w;
}
function stmt($prev){
  global $kws;
  p_space();
  if(!smatch(peek(),'[A-Za-z\$]')){
    err('letter or \'$\' expected at start of statement');
  }
  $word=p_word();
  if(array_key_exists($word,$kws)){
    return callname($kws[$word],[$word,$prev]);
  }
  p_space();
  if(eq(peek(),'(')){
    return p_call($word);
  }
  return p_asgn(p_var_indexed($word));
}
function stlist(){
  $res=[];
  while(1){
    p_space();
    if(eq(peek(),";")){
      adv();
      continue;
    }
    if(eq(peek(),"\0")||eq(peek(),'}')){
      break;
    }
    $st=stmt($res);
    array_push($res,$st);
    p_space();
    if(!eq($st[count($st)-1],'blk')&&!eq(adv(),';')){
      err('expected ";" at the end of statement');
    }
  }
  return $res;
}
function to_ast($code){
  global $cur,$data,$pos;
  $cur=0;
  $pos=[1,1];
  $data=split('',$code);
  array_push($data,"\0");
  $ast=stlist();
  if(!eq(peek(),"\0")){
    err('statement expected');
  }
  return $ast;
}
$specific=['pl'=>['lang'=>'pl','var_start'=>'$','varx_start'=>'$','hash_idx_quote'=>'{','var_def'=>'my','var_list'=>['(',')'],'fn_def'=>'sub','break'=>'last','cont'=>'next','header'=>"use v5.16;use warnings;\n",],'js'=>['lang'=>'js','concat_op'=>'+','hash_arrow'=>':','var_def'=>'let','var_list'=>['[',']'],'fn_def'=>'function','elsif'=>'else if',],'php'=>['lang'=>'php','var_start'=>'$','hash_lit_quote'=>'[','var_list'=>['list(',')'],'fn_def'=>'function','elsif'=>'elseif','header'=>"<?php\nif(!defined('STDERR'))define('STDERR',fopen('php://stderr','wb'));\n",],'py'=>['lang'=>'py','concat_op'=>'+','&&'=>' and ','||'=>' or ','!'=>' not ','hash_arrow'=>':','var_list'=>['',''],'fn_def'=>'def','elsif'=>'elif','header'=>"import math;import os;import sys;import re;import json\n",],];
$kw1map=['cont'=>'continue','ret'=>'return',];
function array_to_str($expr){
  $res=[];
  $i=1;
  while($i<count($expr)){
    array_push($res,expr_to_str($expr[$i]));
    $i+=1;
  }
  return '[' . implode(',',$res) . ']';
}
function asgn_to_str($expr){
  global $spc;
  $op=$expr[2];
  if(eq($op,'.=')){
    $op=getwdef($spc,'concat_op','.') . '=';
  }
  return expr_to_str($expr[1]) . $op . expr_to_str($expr[3]);
}
function block_to_str($content,$depth){
  global $indent,$spc;
  $res=stlist_to_str($content,$depth+1);
  if(eq($spc['lang'],'py')){
    $res=":\n" . subst($res,'\s+$','');
  }
  else{
    $res="{\n" . $res . repstr(' ',$depth*$indent) . '}';
  }
  return $res;
}
function calc_globals($fnst){
  $vars=[];
  foreach($fnst[2] as $a){
    $vars[$a[1]]=-1;
  }
  $vars=calc_vars($fnst[3],$vars);
  $glo=[];
  foreach(ipsort(array_keys($vars)) as $name){
    if($vars[$name]>0){
      array_push($glo,$name);
    }
  }
  return $glo;
}
function calc_vars($arr,$vars){
  if(count($arr)==0){
    return $vars;
  }
  if(eq($arr[0],'var')){
    $name=$arr[1];
    if(!array_key_exists($name,$vars)){
      $vars[$name]=1;
    }
  }
  elseif(eq($arr[0],'def')||eq($arr[0],'for')){
    $name=(eq($arr[1][0],'var'))?$arr[1][1]:$arr[1][1][1];
    $vars[$name]=-1;
  }
  foreach($arr as $x){
    if(isarray($x)){
      $vars=calc_vars($x,$vars);
    }
  }
  return $vars;
}
function call_to_str($expr){
  global $lib;
  $name=$expr[1];
  $definition=getwdef($lib,$name,'');
  if(!eq($definition,'')){
    if(!eq($definition[0],'')){
      $lib[$name][2]=1;
    }
    if(!eq($definition[1],'')){
      $name=$definition[1];
    }
  }
  $res=$name . '(';
  if(count($expr[2])!=0){
    $i=0;
    while(1){
      $res.=expr_to_str($expr[2][$i]);
      $i+=1;
      if($i>=count($expr[2])){
        break;
      }
      $res.=',';
    }
  }
  return $res . ')';
}
function cond_to_str($st,$depth){
  global $spc;
  $expr=$st[0];
  if(eq($expr,'for')){
    $expr=for_head_to_str(var_to_str($st[1]),expr_to_str($st[2]));
  }
  elseif(!eq($expr,'else')){
    $expr=getwdef($spc,$expr,$expr) . '(' . expr_to_str($st[1]) . ')';
  }
  return $expr . block_to_str($st[count($st)-2],$depth);
}
function def_to_str($expr){
  global $spc;
  $noinit=(count($expr)==2);
  $kw=getwdef($spc,'var_def','');
  if(eq($kw,'')){
    if($noinit){
      return '';
    }
  }
  else{
    $kw.=' ';
  }
  $init=$noinit?'':expr_to_str($expr[2]);
  if(!isarray($expr[1][0])){
    $kw.=var_to_str($expr[1]);
  }
  else{
    $vars=[];
    foreach($expr[1] as $a){
      array_push($vars,var_to_str($a));
    }
    $vlist=$spc['var_list'];
    $kw.=$vlist[0] . implode(',',$vars) . $vlist[1];
    if(eq($spc['lang'],'pl')){
      $init='@{' . $init . '}';
    }
  }
  return $kw . ($noinit?'':'=' . $init);
}
function expr_to_str($expr){
  global $spc;
  if(!isarray($expr[0])){
    $expr=[$expr];
  }
  $elem=$expr[0];
  $type=$elem[0];
  if(eq($type,'op')){
    $a=expr_to_str(array_slice($expr,1,count($expr)-2));
    $b=expr_to_str([$expr[count($expr)-1]]);
    $op=$elem[1];
    if(eq($op,'.')){
      $op=getwdef($spc,'concat_op',' . ');
      if(eq($spc['lang'],'py')){
        $a='str(' . $a . ')';
        $b='str(' . $b . ')';
      }
    }
    return $a . getwdef($spc,$op,$op) . $b;
  }
  elseif(eq($type,'uop')){
    $op=$elem[1];
    return getwdef($spc,$op,$op) . expr_to_str($elem[2]);
  }
  elseif(eq($type,'tern')){
    return ternary_to_str($elem);
  }
  elseif(eq($type,'num')){
    return $elem[1];
  }
  elseif(eq($type,'str')){
    return lit_to_str($elem);
  }
  elseif(eq($type,'var')){
    return var_to_str($elem);
  }
  elseif(eq($type,'brex')){
    return '(' . expr_to_str($elem[1]) . ')';
  }
  elseif(eq($type,'call')){
    return call_to_str($elem);
  }
  elseif(eq($type,'array')){
    return array_to_str($elem);
  }
  elseif(eq($type,'hash')){
    return hash_to_str($elem);
  }
  elseif(isarray($elem[1])){
    return expr_to_str($elem);
  }
  halt('unexpected expression element: ' . $type);
}
function fn_to_str($st,$depth){
  global $spc;
  $args=[];
  foreach($st[2] as $a){
    array_push($args,var_to_str($a));
  }
  $globals=calc_globals($st);
  if(count($globals)>0&&smatch($spc['lang'],'php|py')){
    array_unshift($st[3],['global',$globals]);
  }
  $args='(' . implode(',',$args) . ')';
  $res=$spc['fn_def'] . ' ' . $st[1];
  $block=block_to_str($st[3],$depth);
  if(!eq($spc['lang'],'pl')){
    $res.=$args;
  }
  elseif(!eq($args,'()')){
    $parts=split('\n',$block,2);
    $block=$parts[0] . ' ' . $spc['var_def'] . ' ' . $args . '= @_;' . "\n" . $parts[1];
  }
  return $res . $block;
}
function for_head_to_str($v,$expr){
  global $spc;
  $lang=$spc['lang'];
  if(eq($lang,'pl')){
    return 'for my ' . $v . ' (@{' . $expr . '})';
  }
  elseif(eq($lang,'js')){
    return 'for(let ' . $v . ' of ' . $expr . ')';
  }
  elseif(eq($lang,'php')){
    return 'foreach(' . $expr . ' as ' . $v . ')';
  }
  return 'for ' . $v . ' in ' . $expr;
}
function globals_to_str($names){
  global $spc;
  $vs=getwdef($spc,'var_start','');
  return 'global ' . $vs . implode(',' . $vs,$names);
}
function hash_to_str($expr){
  global $spc;
  $lbr=getwdef($spc,'hash_lit_quote','{');
  $res=$lbr;
  $i=1;
  while($i<count($expr)){
    $res.=expr_to_str($expr[$i]) . getwdef($spc,'hash_arrow','=>') . expr_to_str($expr[$i+1]) . ',';
    $i+=2;
  }
  return $res . chr(ord($lbr)+2);
}
function kw1_to_str($expr){
  global $kw1map,$spc;
  $res=$expr[1];
  $res=getwdef($spc,$res,$res);
  $res=getwdef($kw1map,$res,$res);
  if(count($expr)>2){
    $res.=' ' . expr_to_str($expr[2]);
  }
  return $res;
}
function lit_to_str($elem){
  global $spc;
  $q1='"';
  $q2=$q1;
  if(eq($elem[2],"'")){
    $backslashed=smatch($elem[1],"\\\\");
    if(eq($spc['lang'],'py')&&$backslashed){
      $q1=" r'";
      $q2="'";
    }
    elseif(eq($spc['lang'],'js')&&$backslashed){
      $q1=' String.raw`';
      $q2='`';
    }
    else{
      $q1="'";
      $q2="'";
    }
  }
  return $q1 . $elem[1] . $q2;
}
function repstr($s,$n){
  $res='';
  while($n>0){
    $res.=$s;
    $n-=1;
  }
  return $res;
}
function stmt_to_str($st,$depth){
  if(eq($st[0],'call')){
    return call_to_str($st);
  }
  elseif(eq($st[0],'asgn')){
    return asgn_to_str($st);
  }
  elseif(eq($st[0],'def')){
    return def_to_str($st);
  }
  elseif(eq($st[0],'defn')){
    return fn_to_str($st,$depth);
  }
  elseif(eq($st[0],'kw1')){
    return kw1_to_str($st);
  }
  elseif(smatch($st[0],'if|elsif|else|while|for')){
    return cond_to_str($st,$depth);
  }
  elseif(eq($st[0],'global')){
    return globals_to_str($st[1]);
  }
  return 'unknown_statement';
}
function stlist_to_str($ast,$depth){
  global $indent;
  $res='';
  foreach($ast as $st){
    $ststr=stmt_to_str($st,$depth);
    if(eq($ststr,'')){
      continue;
    }
    $res.=repstr(' ',$depth*$indent) . $ststr;
    if(!eq($st[count($st)-1],'blk')){
      $res.=';';
    }
    $res.="\n";
  }
  return $res;
}
function ternary_to_str($expr){
  global $spc;
  $cond=expr_to_str($expr[1]);
  $yes=expr_to_str($expr[2]);
  $no=expr_to_str($expr[3]);
  if(!eq($spc['lang'],'py')){
    return $cond . '?' . $yes . ':' . $no;
  }
  return $yes . ' if ' . $cond . ' else ' . $no;
}
function var_to_str($elem){
  global $spc;
  $res=getwdef($spc,'var_start','') . $elem[1];
  if(count($elem)>2){
    $res=getwdef($spc,'varx_start','') . $res;
    $i=2;
    while($i<count($elem)){
      $quote=$elem[$i][0];
      if(eq($quote,'{')){
        $quote=getwdef($spc,'hash_idx_quote','[');
      }
      $res.=$quote . expr_to_str($elem[$i][1]) . chr(ord($quote)+2);
      $i+=1;
    }
  }
  return $res;
}
function ast_to_str($ast,$lang,$ind,$libhdr){
  global $indent,$lib,$spc,$specific;
  $indent=$ind;
  $spc=$specific[$lang];
  $lib=funclib($lang);
  $prefix='';
  $code=stlist_to_str($ast,0);
  if($libhdr){
    $prefix.=getwdef($spc,'header','');
    foreach(ipsort(array_keys($lib)) as $fname){
      $row=$lib[$fname];
      if(!eq($row[0],'')&&($lib[$fname][2]||$libhdr>1)){
        $prefix.=$lib[$fname][0] . "\n";
      }
    }
  }
  return $prefix . $code;
}
$outfile='';
function main($allargs,$defaultlang){
  global $outfile;
  $args=[];
  $libhdr=1;
  $run=0;
  $outlang='';
  foreach($allargs as $a){
    if(eq(substr($a,0,1),'-')){
      $a=substr($a,1);
      if(smatch($a,'js|pl|php|py|ast')){
        $outlang=$a;
      }
      elseif(eq($a,'bare')){
        $libhdr=0;
      }
      elseif(eq($a,'lib')){
        $libhdr=2;
      }
      elseif(eq($a,'run')){
        $run=1;
      }
    }
    else{
      array_push($args,$a);
    }
  }
  if(count($args)==0){
    halt(1,'Usage: ez-code <source> [output] [-pl|-js|-php|-py|-ast] [-bare|-lib|-run]');
  }
  $code=callname('readinput',[$args[0]]);
  if(eq($code,'')){
    halt(1,'source file opening failed');
  }
  $outfile=count($args)>1?$args[1]:'';
  $ast=to_ast($code);
  if(eq($outlang,'ast')){
    writeln(tojson($ast,2));
    return '';
  }
  if(eq($outlang,'')&&!eq($outfile,'')){
    $outlang=subst($outfile,'.*\.','');
  }
  if(eq($outlang,'')){
    $outlang=$defaultlang;
  }
  $result=ast_to_str($ast,$outlang,2,$run?(eq($outlang,'py')?1:0):$libhdr);
  if($run){
    autorun($result);
  }
  if(!eq($outfile,'')){
    return $result;
  }
  writeln($result);
  return '';
}
function readinput($name) {
    $res = file_get_contents($name);
    return $res??'';
}
function autorun($code) {
    try {
        eval($code);
        exit(0);
    } catch (\Throwable $e) {
        echo "Error: " . $e->getMessage() . "\n";
        exit(1);
    }
}
$res = main(array_slice($argv, 1), 'php');
if ($res) {
    file_put_contents($outfile, $res);
}
