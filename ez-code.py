#!/usr/bin/env python3
#generated file, don't edit directly
import math;import os;import sys;import re;import json
def atan2(a,b): return math.atan2(a,b)
def callname(f,a):return eval(f)(*a)
def delkey(a,k):del a[k]
def eq(a,b):return str(a)==str(b)
def getwdef(h,k,d):return h.get(k,d)
def halt(c,m):print(m);sys.exit(c)
def haskey(k,d):return k in d
def isarray(a):return isinstance(a,list)
def join(s,a):return s.join([str(x) for x in a])
def keys(a):return a.keys()
def lower(a):return a.lower()
def match(s,r):return re.search(r,s) is not None
def matchcap(s,r):m=re.search(r,s); return list(m.groups()) if m is not None else False
def pop(a):return a.pop()
def push(a,x):a.append(x)
def rnd():import random;return random.random()
def scmp(a,b):return (a>b)-(a<b)
def shift(a):return a.pop(0)
def slice(a,s,e):return a[s:e+1]
def split(r,a,lim=1):return list(a) if r=="" else re.split(r,a,lim-1)
def spos(s,x):return s.find(x)
def ss(s,p,l=0):l=l if l!=0 else len(s)-p;p=p if p>=0 else p+len(s);t=len(s)+l if l<0 else p+l;return s[p:t]
def subst(a,r,s):return re.sub(r,s,a)
def tojson(v,f=0):return json.dumps(v,indent=(None if f==0 else f))
def trim(s): return s.strip()
def unshift(a,x):a.insert(0,x)
def upper(a):return a.upper()
def writeln(*args): print(*args, sep="")
def writelne(*args): print(*args, sep="", file=sys.stderr)
flib={};
lb=[];
push(lb,['callname', r'sub callname{(\&{$_[0]})->(@{$_[1]});}','']);
push(lb,['delkey','sub delkey{delete($_[0]->{$_[1]});}','']);
push(lb,['eq','sub streq{$_[0] eq $_[1];}','streq']);
push(lb,['getwdef','sub getwdef {($_[0])->{$_[1]}//$_[2];}','']);
push(lb,['halt','sub halt{say($_[1]);exit($_[0]);}','']);
push(lb,['haskey','sub haskey{defined $_[1]->{$_[0]};}','']);
push(lb,['isarray','sub isarray{ref($_[0]) eq "ARRAY";}','']);
push(lb,['join','sub ajoin{join $_[0], @{$_[1]}}','ajoin']);
push(lb,['keys', r'sub hkeys{my @res = keys(%{$_[0]}); \@res;}','hkeys']);
push(lb,['len','sub len{scalar @{$_[0]};}','']);
push(lb,['lower','','lc']);
push(lb,['match','sub match{$_[0] =~ qr/$_[1]/;}','']);
push(lb,['matchcap', r'sub matchcap{my @r = $_[0] =~ qr/$_[1]/;@r?\@r:0;}','']);
push(lb,['pop','sub apop{pop @{$_[0]};}','apop']);
push(lb,['push','sub apush{push @{$_[0]}, $_[1];}','apush']);
push(lb,['readln','sub readln{print $_[0]if@_;<>;}','']);
push(lb,['rnd','','rand']);
push(lb,['scmp','sub scmp{$_[0] cmp $_[1];}','']);
push(lb,['slen','','length']);
push(lb,['slice', r'sub slice{my @res = @{$_[0]}[$_[1] .. $_[2]];\@res;}','']);
push(lb,['shift','sub ashift{shift @{$_[0]};}','ashift']);
push(lb,['sort', r'sub asort{my @res = sort @{$_[0]};\@res;}','asort']);
push(lb,['split', r'sub asplit{my @res = split($_[0],$_[1],($_[2]//0)); \@res;}','asplit']);
push(lb,['spos','','index']);
push(lb,['ss','','substr']);
push(lb,['subst','sub subst{$_[0] =~ s/$_[1]/$_[2]/rg;}','']);
push(lb,['tojson','sub tojson{require JSON::PP;my $j=JSON::PP->new->utf8;$j=$j->pretty->indent_length($_[1]) if @_>1&&$_[1];$j->encode($_[0]);}','']);
push(lb,['trim', r'sub trim{$_[0] =~ s/^\s+|\s+$//rg;}','']);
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
push(lb,['match', r'function match(s,r){let f=r.match(/\(\?([iusm])+\)/);if(f){r=r.replace(f[0],"");f=f[1]}else{f=""}return s.match(new RegExp(r,f))!==null}','']);
push(lb,['matchcap', r'function matchcap(s,r){let f=r.match(/\(\?([iusm])+\)/);if(f){r=r.replace(f[0],"");f=f[1]}else{f=""}let x = s.match(new RegExp(r,f));return x!==null?x.slice(1):false}','']);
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
push(lb,['spos','function spos(s,x){return a.indexOf(x)}','']);
push(lb,['ss','function ss(s,p,l){if(typeof(l)=="undefined")l=s.length-p;if(p<0)p+=s.length;let t=(l<0)?s.length+l:p+l;return s.substring(p,t)}','']);
push(lb,['subst','function subst(a,p,s){return a.replace(new RegExp(p,"g"),s)}','']);
push(lb,['tojson','function tojson(v,f){return JSON.stringify(v,null,typeof(f)!="undefined"&&f>0?f:null)}','']);
push(lb,['trim','function trim(s){return s.trim()}','']);
push(lb,['unshift','function unshift(a,e){a.unshift(e)}','']);
push(lb,['upper','function upper(a){return a.toUpperCase()}','']);
push(lb,['writeln','function writeln(..._){console.log(_.join(""))}','']);
push(lb,['writelne', r'function writelne(..._){process.stderr.write(_.join("")+"\n")}','']);
flib['js']=lb;
lb=[];
push(lb,['callname','function callname($f,$a){return call_user_func($f,...$a);}','']);
push(lb,['delkey','function delkey(&$a,$k){unset($a[$k]);}','']);
push(lb,['eq','function eq($a,$b){return $a==$b;}','']);
push(lb,['getwdef','function getwdef($h,$k,$d){return $h[$k]??$d;}','']);
push(lb,['halt', r'function halt($c,$m){echo "$m\n";exit($c);}','']);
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
push(lb,['writeln', r'function writeln(...$args){echo implode("", $args)."\n";}','']);
push(lb,['writelne', r'function writelne(...$args){fwrite(STDERR, implode("", $args)."\n")."\n";}','']);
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
def funclib(lang):
  global flib;
  res={};
  for a in flib[lang]:
    res[a[0]]=[a[1],a[2],0];
  return res;
kws={'def':'p_def','fn':'p_defn','while':'p_cond','if':'p_cond','else':'p_cond','elsif':'p_cond','for':'p_cond','ret':'p_onekw','break':'p_onekw','cont':'p_onekw',};
cur=0;
pos=[1,1];
def adv():
  global cur,data,pos;
  c=data[cur];
  cur+=1;
  if( not eq(c,"\n")):
    pos[1]+=1;
  else:
    pos[0]+=1;
    pos[1]=1;
  return c;
def peek():
  global cur,data;
  return data[cur];
def err(msg):
  global pos;
  halt(1,str(str(msg)+str(' at '))+str(join(':',pos)));
def fetch_cmp_op():
  op=adv();
  if(match(op, r'[\<\>]')):
    if(eq(peek(),'=')):
      op+=adv();
    return op;
  if( not eq(adv(),'=')):
    err('unknown comparison operator');
  return str(op)+str('=');
def fetch_log_op():
  op=adv();
  if( not eq(adv(),op)):
    err('unknown logic operator');
  return str(op)+str(op);
def p_args(msg):
  adv();
  p_space();
  args=[];
  p_space();
  if( not eq(peek(),')')):
    while(1):
      push(args,p_var(p_word()));
      p_space();
      rbr=adv();
      if(eq(rbr,')')):
        break;
      if( not eq(rbr,',')):
        err(str('expected ")" or "," in ')+str(msg));
      p_space();
  else:
    adv();
  return args;
def p_array():
  adv();
  p_space();
  res=['array'];
  if( not eq(peek(),']')):
    while(1):
      push(res,p_expr());
      p_space();
      rbr=adv();
      if(eq(rbr,']')):
        break;
      if( not eq(rbr,',')):
        err('expected "]" or "," in array literal');
      p_space();
  else:
    adv();
  return res;
def p_asgn(target):
  p_space();
  op=adv();
  if( not eq(op,'=')):
    if( not match(op, r'[\+\-\*\/%\.]') or  not eq(adv(),'=')):
      err('expected keyword or "=" for assignment');
    op+='=';
  p_space();
  return ['asgn',target,op,p_expr()];
def p_assoc():
  adv();
  p_space();
  res=['hash'];
  if( not eq(peek(),'}')):
    while(1):
      if( not eq(peek(),'"') and  not eq(peek(),"'")):
        err('expected string for key in hash literal');
      push(res,p_str());
      p_space();
      if( not eq(adv(),':')):
        err('expected ":" after key in hash literal');
      p_space();
      push(res,p_expr());
      p_space();
      rbr=adv();
      if(eq(rbr,'}')):
        break;
      if( not eq(rbr,',')):
        err('expected "}" or "," in hash literal');
      p_space();
  else:
    adv();
  return res;
def p_block(res):
  global pos;
  startline=pos[0];
  adv();
  push(res,stlist());
  push(res,'blk');
  p_space();
  if( not eq(adv(),'}')):
    err(str(str('expected "}" to end block (started around line ')+str(startline))+str(')'));
  return res;
def p_call(fname):
  p_space();
  if( not eq(adv(),'(')):
    err('expected "(" for function call');
  args=[];
  p_space();
  if( not eq(peek(),')')):
    while(1):
      push(args,p_expr());
      p_space();
      rbr=adv();
      if(eq(rbr,')')):
        break;
      if( not eq(rbr,',')):
        err('expected ")" or "," in argument list');
      p_space();
  else:
    adv();
  return ['call',fname,args];
def p_cond(kw,prev):
  res=[kw];
  if(match(kw,'else|elsif') and (len(prev)==0 or  not match(prev[len(prev)-1][0],'if|elsif'))):
    err(str(kw)+str(' without preceding if'));
  p_space();
  if( not eq(kw,'else')):
    if( not eq(adv(),'(')):
      err('expected "(" before condition');
    p_space();
    if(eq(kw,'for')):
      push(res,p_var(p_word()));
      p_space();
      if( not eq(adv(),':')):
        err('expected ":" in for loop');
      p_space();
    push(res,p_expr());
    p_space();
    if( not eq(adv(),')')):
      err('expected ")" after condition');
    p_space();
  if(eq(peek(),'{')):
    res=p_block(res);
  else:
    push(res,[stmt([])]);
    push(res,'blk');
  return res;
def p_def(kw,prev):
  p_space();
  res=['def'];
  if(eq(peek(),'(')):
    push(res,p_args('variable list'));
  else:
    push(res,p_var(p_word()));
  p_space();
  if(eq(peek(),'=')):
    adv();
    p_space();
    push(res,p_expr());
  return res;
def p_defn(kw,prev):
  p_space();
  name=p_word();
  p_space();
  if( not eq(peek(),'(')):
    err('expected "(" in function definition');
  args=p_args('function arguments');
  p_space();
  if( not eq(peek(),'{')):
    err('expected "{" to start func body');
  res=['defn',name,args];
  res=p_block(res);
  return res;
def p_expr():
  res=p_ex_or();
  p_space();
  if( not eq(peek(),'?')):
    return res;
  adv();
  res=['tern',res];
  p_space();
  push(res,p_expr());
  p_space();
  if( not eq(adv(),':')):
    err('expected ":" in ternary operator');
  p_space();
  push(res,p_expr());
  return res;
def p_ex_and():
  return p_ex_bop('p_ex_cmp','&','fetch_log_op');
def p_ex_bop(fnext,expr,fgetop):
  res=[callname(fnext,[])];
  p_space();
  while(match(peek(),expr)):
    unshift(res,['op',callname(fgetop,[])]);
    p_space();
    push(res,callname(fnext,[]));
    p_space();
  if(len(res)==1):
    return res[0];
  return res;
def p_ex_cmp():
  return p_ex_bop('p_ex_sum', r'[\<\>\!=]','fetch_cmp_op');
def p_ex_mul():
  return p_ex_bop('p_value', r'[\*\/%]','adv');
def p_ex_or():
  return p_ex_bop('p_ex_and', r'\|','fetch_log_op');
def p_ex_sum():
  return p_ex_bop('p_ex_mul', r'[\+\-\.]','adv');
def p_onekw(w,prev):
  res=['kw1',w];
  p_space();
  if(eq(w,'ret') and  not eq(peek(),';')):
    push(res,p_expr());
  return res;
def p_num():
  n='';
  while(match(peek(), r'\d')):
    n+=adv();
  if(eq(peek(),'.')):
    n+=adv();
    while(match(peek(), r'\d')):
      n+=adv();
    if(eq(n,'.')):
      err('expected digits before or after decimal point to form number');
  if(eq(peek(),'e') or eq(peek(),'E')):
    n+=adv();
    if(eq(peek(),'+') or eq(peek(),'-')):
      n+=adv();
    if( not match(peek(), r'\d')):
      err('digit expected in number exponent part');
    while(match(peek(), r'\d')):
      n+=adv();
  return ['num',n];
def p_space():
  while(match(peek(), r'[\s#]')):
    if(eq(adv(),'#')):
      while( not eq(peek(),"\n") and  not eq(peek(),"\0")):
        adv();
def p_str():
  global pos;
  quote=adv();
  res='';
  esc=0;
  start=join(':',pos);
  while(1):
    c=adv();
    if(eq(c,"\0")):
      err(str('unterminated string literal starting at ')+str(start));
    if( not esc):
      if(eq(c,quote)):
        break;
      if(eq(c,"\\")):
        esc=1;
    else:
      esc=0;
    res+=c;
  return ['str',res,quote];
def p_unary():
  op=adv();
  return ['uop',op,p_value()];
def p_value():
  if(match(peek(), r'[A-Za-z\$]')):
    name=p_word();
    p_space();
    if( not eq(peek(),'(')):
      return p_var_indexed(name);
    else:
      return p_call(name);
  if(match(peek(), r'[\!\-]')):
    return p_unary();
  if(match(peek(), r'[\d\.]')):
    return p_num();
  if(eq(peek(),'"') or eq(peek(),"'")):
    return p_str();
  if(eq(peek(),'[')):
    return p_array();
  if(eq(peek(),'{')):
    return p_assoc();
  if(eq(adv(),'(')):
    ex=p_expr();
    p_space();
    if( not eq(adv(),')')):
      err('expected ")" to end subexpression');
    return ['brex',ex];
  err('value expected in expression');
def p_var(name):
  return ['var',subst(name, r'^\$','')];
def p_var_indexed(name):
  v=p_var(name);
  while(match(peek(), r'[\[\{]')):
    quote=adv();
    p_space();
    push(v,[quote,p_expr()]);
    p_space();
    quote=chr(ord(quote)+2);
    if( not eq(adv(),quote)):
      err(str(str('expected ')+str(quote))+str(' after index expression'));
  return v;
def p_word():
  w=adv();
  while(match(peek(), r'\w')):
    w+=adv();
  return w;
def stmt(prev):
  global kws;
  p_space();
  if( not match(peek(), r'[A-Za-z\$]')):
    err( r'letter or \'$\' expected at start of statement');
  word=p_word();
  if(haskey(word,kws)):
    return callname(kws[word],[word,prev]);
  p_space();
  if(eq(peek(),'(')):
    return p_call(word);
  return p_asgn(p_var_indexed(word));
def stlist():
  res=[];
  while(1):
    p_space();
    if(eq(peek(),";")):
      adv();
      continue;
    if(eq(peek(),"\0") or eq(peek(),'}')):
      break;
    st=stmt(res);
    push(res,st);
    p_space();
    if( not eq(st[len(st)-1],'blk') and  not eq(adv(),';')):
      err('expected ";" at the end of statement');
  return res;
def to_ast(code):
  global cur,data,pos;
  cur=0;
  pos=[1,1];
  data=split('',code);
  push(data,"\0");
  ast=stlist();
  if( not eq(peek(),"\0")):
    err('statement expected');
  return ast;
specific={'pl':{'lang':'pl','var_start':'$','varx_start':'$','hash_idx_quote':'{','var_def':'my','var_list':['(',')'],'fn_def':'sub','break':'last','cont':'next','header':"use v5.16;use warnings;\n",},'js':{'lang':'js','concat_op':'+','hash_arrow':':','var_def':'let','var_list':['[',']'],'fn_def':'function','elsif':'else if',},'php':{'lang':'php','var_start':'$','hash_lit_quote':'[','var_list':['list(',')'],'fn_def':'function','elsif':'elseif','header':"<?php\nif(!defined('STDERR'))define('STDERR',fopen('php://stderr','wb'));\n",},'py':{'lang':'py','concat_op':'+','&&':' and ','||':' or ','!':' not ','hash_arrow':':','var_list':['',''],'fn_def':'def','elsif':'elif','header':"import math;import os;import sys;import re;import json\n",},};
kw1map={'cont':'continue','ret':'return',};
def array_to_str(expr):
  res=[];
  i=1;
  while(i<len(expr)):
    push(res,expr_to_str(expr[i]));
    i+=1;
  return str(str('[')+str(join(',',res)))+str(']');
def asgn_to_str(expr):
  global spc;
  op=expr[2];
  if(eq(op,'.=')):
    op=str(getwdef(spc,'concat_op','.'))+str('=');
  return str(str(expr_to_str(expr[1]))+str(op))+str(expr_to_str(expr[3]));
def block_to_str(content,depth):
  global indent,spc;
  res=stlist_to_str(content,depth+1);
  if(eq(spc['lang'],'py')):
    res=str(":\n")+str(subst(res, r'\s+$',''));
  else:
    res=str(str(str("{\n")+str(res))+str(repstr(' ',depth*indent)))+str('}');
  return res;
def calc_globals(fnst):
  vars={};
  for a in fnst[2]:
    vars[a[1]]=-1;
  vars=calc_vars(fnst[3],vars);
  glo=[];
  for name in sorted(keys(vars)):
    if(vars[name]>0):
      push(glo,name);
  return glo;
def calc_vars(arr,vars):
  if(len(arr)==0):
    return vars;
  if(eq(arr[0],'var')):
    name=arr[1];
    if( not haskey(name,vars)):
      vars[name]=1;
  elif(eq(arr[0],'def') or eq(arr[0],'for')):
    name=arr[1][1] if (eq(arr[1][0],'var')) else arr[1][1][1];
    vars[name]=-1;
  for x in arr:
    if(isarray(x)):
      vars=calc_vars(x,vars);
  return vars;
def call_to_str(expr):
  global lib;
  name=expr[1];
  definition=getwdef(lib,name,'');
  if( not eq(definition,'')):
    if( not eq(definition[0],'')):
      lib[name][2]=1;
    if( not eq(definition[1],'')):
      name=definition[1];
  res=str(name)+str('(');
  if(len(expr[2])!=0):
    i=0;
    while(1):
      res+=expr_to_str(expr[2][i]);
      i+=1;
      if(i>=len(expr[2])):
        break;
      res+=',';
  return str(res)+str(')');
def cond_to_str(st,depth):
  global spc;
  expr=st[0];
  if(eq(expr,'for')):
    expr=for_head_to_str(var_to_str(st[1]),expr_to_str(st[2]));
  elif( not eq(expr,'else')):
    expr=str(str(str(getwdef(spc,expr,expr))+str('('))+str(expr_to_str(st[1])))+str(')');
  return str(expr)+str(block_to_str(st[len(st)-2],depth));
def def_to_str(expr):
  global spc;
  noinit=(len(expr)==2);
  kw=getwdef(spc,'var_def','');
  if(eq(kw,'')):
    if(noinit):
      return '';
  else:
    kw+=' ';
  init='' if noinit else expr_to_str(expr[2]);
  if( not isarray(expr[1][0])):
    kw+=var_to_str(expr[1]);
  else:
    vars=[];
    for a in expr[1]:
      push(vars,var_to_str(a));
    vlist=spc['var_list'];
    kw+=str(str(vlist[0])+str(join(',',vars)))+str(vlist[1]);
    if(eq(spc['lang'],'pl')):
      init=str(str('@{')+str(init))+str('}');
  return str(kw)+str(('' if noinit else str('=')+str(init)));
def expr_to_str(expr):
  global spc;
  if( not isarray(expr[0])):
    expr=[expr];
  elem=expr[0];
  type=elem[0];
  if(eq(type,'op')):
    a=expr_to_str(slice(expr,1,len(expr)-2));
    b=expr_to_str([expr[len(expr)-1]]);
    op=elem[1];
    if(eq(op,'.')):
      op=getwdef(spc,'concat_op',' . ');
      if(eq(spc['lang'],'py')):
        a=str(str('str(')+str(a))+str(')');
        b=str(str('str(')+str(b))+str(')');
    return str(str(a)+str(getwdef(spc,op,op)))+str(b);
  elif(eq(type,'uop')):
    op=elem[1];
    return str(getwdef(spc,op,op))+str(expr_to_str(elem[2]));
  elif(eq(type,'tern')):
    return ternary_to_str(elem);
  elif(eq(type,'num')):
    return elem[1];
  elif(eq(type,'str')):
    return lit_to_str(elem);
  elif(eq(type,'var')):
    return var_to_str(elem);
  elif(eq(type,'brex')):
    return str(str('(')+str(expr_to_str(elem[1])))+str(')');
  elif(eq(type,'call')):
    return call_to_str(elem);
  elif(eq(type,'array')):
    return array_to_str(elem);
  elif(eq(type,'hash')):
    return hash_to_str(elem);
  elif(isarray(elem[1])):
    return expr_to_str(elem);
  halt(str('unexpected expression element: ')+str(type));
def fn_to_str(st,depth):
  global spc;
  args=[];
  for a in st[2]:
    push(args,var_to_str(a));
  globals=calc_globals(st);
  if(len(globals)>0 and match(spc['lang'],'php|py')):
    unshift(st[3],['global',globals]);
  args=str(str('(')+str(join(',',args)))+str(')');
  res=str(str(spc['fn_def'])+str(' '))+str(st[1]);
  block=block_to_str(st[3],depth);
  if( not eq(spc['lang'],'pl')):
    res+=args;
  elif( not eq(args,'()')):
    parts=split( r'\n',block,2);
    block=str(str(str(str(str(str(str(parts[0])+str(' '))+str(spc['var_def']))+str(' '))+str(args))+str('= @_;'))+str("\n"))+str(parts[1]);
  return str(res)+str(block);
def for_head_to_str(v,expr):
  global spc;
  lang=spc['lang'];
  if(eq(lang,'pl')):
    return str(str(str(str('for my ')+str(v))+str(' (@{'))+str(expr))+str('})');
  elif(eq(lang,'js')):
    return str(str(str(str('for(let ')+str(v))+str(' of '))+str(expr))+str(')');
  elif(eq(lang,'php')):
    return str(str(str(str('foreach(')+str(expr))+str(' as '))+str(v))+str(')');
  return str(str(str('for ')+str(v))+str(' in '))+str(expr);
def globals_to_str(names):
  global spc;
  vs=getwdef(spc,'var_start','');
  return str(str('global ')+str(vs))+str(join(str(',')+str(vs),names));
def hash_to_str(expr):
  global spc;
  lbr=getwdef(spc,'hash_lit_quote','{');
  res=lbr;
  i=1;
  while(i<len(expr)):
    res+=str(str(str(expr_to_str(expr[i]))+str(getwdef(spc,'hash_arrow','=>')))+str(expr_to_str(expr[i+1])))+str(',');
    i+=2;
  return str(res)+str(chr(ord(lbr)+2));
def kw1_to_str(expr):
  global kw1map,spc;
  res=expr[1];
  res=getwdef(spc,res,res);
  res=getwdef(kw1map,res,res);
  if(len(expr)>2):
    res+=str(' ')+str(expr_to_str(expr[2]));
  return res;
def lit_to_str(elem):
  global spc;
  q1='"';
  q2=q1;
  if(eq(elem[2],"'")):
    backslashed=match(elem[1],"\\\\");
    if(eq(spc['lang'],'py') and backslashed):
      q1=" r'";
      q2="'";
    elif(eq(spc['lang'],'js') and backslashed):
      q1=' String.raw`';
      q2='`';
    else:
      q1="'";
      q2="'";
  return str(str(q1)+str(elem[1]))+str(q2);
def repstr(s,n):
  res='';
  while(n>0):
    res+=s;
    n-=1;
  return res;
def stmt_to_str(st,depth):
  if(eq(st[0],'call')):
    return call_to_str(st);
  elif(eq(st[0],'asgn')):
    return asgn_to_str(st);
  elif(eq(st[0],'def')):
    return def_to_str(st);
  elif(eq(st[0],'defn')):
    return fn_to_str(st,depth);
  elif(eq(st[0],'kw1')):
    return kw1_to_str(st);
  elif(match(st[0],'if|elsif|else|while|for')):
    return cond_to_str(st,depth);
  elif(eq(st[0],'global')):
    return globals_to_str(st[1]);
  return 'unknown_statement';
def stlist_to_str(ast,depth):
  global indent;
  res='';
  for st in ast:
    ststr=stmt_to_str(st,depth);
    if(eq(ststr,'')):
      continue;
    res+=str(repstr(' ',depth*indent))+str(ststr);
    if( not eq(st[len(st)-1],'blk')):
      res+=';';
    res+="\n";
  return res;
def ternary_to_str(expr):
  global spc;
  cond=expr_to_str(expr[1]);
  yes=expr_to_str(expr[2]);
  no=expr_to_str(expr[3]);
  if( not eq(spc['lang'],'py')):
    return str(str(str(str(cond)+str('?'))+str(yes))+str(':'))+str(no);
  return str(str(str(str(yes)+str(' if '))+str(cond))+str(' else '))+str(no);
def var_to_str(elem):
  global spc;
  res=str(getwdef(spc,'var_start',''))+str(elem[1]);
  if(len(elem)>2):
    res=str(getwdef(spc,'varx_start',''))+str(res);
    i=2;
    while(i<len(elem)):
      quote=elem[i][0];
      if(eq(quote,'{')):
        quote=getwdef(spc,'hash_idx_quote','[');
      res+=str(str(quote)+str(expr_to_str(elem[i][1])))+str(chr(ord(quote)+2));
      i+=1;
  return res;
def ast_to_str(ast,lang,ind,libhdr):
  global indent,lib,spc,specific;
  indent=ind;
  spc=specific[lang];
  lib=funclib(lang);
  prefix='';
  code=stlist_to_str(ast,0);
  if(libhdr):
    prefix+=getwdef(spc,'header','');
    for fname in sorted(keys(lib)):
      row=lib[fname];
      if( not eq(row[0],'') and (lib[fname][2] or libhdr>1)):
        prefix+=str(lib[fname][0])+str("\n");
  return str(prefix)+str(code);
outfile='';
def main(allargs,defaultlang):
  global outfile;
  args=[];
  libhdr=1;
  run=0;
  outlang='';
  for a in allargs:
    if(eq(ss(a,0,1),'-')):
      a=ss(a,1);
      if(match(a,'js|pl|php|py|ast')):
        outlang=a;
      elif(eq(a,'bare')):
        libhdr=0;
      elif(eq(a,'lib')):
        libhdr=2;
      elif(eq(a,'run')):
        run=1;
    else:
      push(args,a);
  if(len(args)==0):
    halt(1,'Usage: ez-code <source> [output] [-pl|-js|-php|-py|-ast] [-bare|-lib|-run]');
  code=callname('readinput',[args[0]]);
  if(eq(code,'')):
    halt(1,'source file opening failed');
  outfile=args[1] if len(args)>1 else '';
  ast=to_ast(code);
  if(eq(outlang,'ast')):
    writeln(tojson(ast,2));
    return '';
  if(eq(outlang,'') and  not eq(outfile,'')):
    outlang=subst(outfile, r'.*\.','');
  if(eq(outlang,'')):
    outlang=defaultlang;
  result=ast_to_str(ast,outlang,2,(1 if eq(outlang,'py') else 0) if run else libhdr);
  if(run):
    autorun(result);
  if( not eq(outfile,'')):
    return result;
  writeln(result);
  return '';
def readinput(name):
    try:
        with open(name, 'r') as f:
            return f.read()
    except Exception as e:
        return ''
def autorun(code):
    try:
        exec(code, {})
        sys.exit(0)
    except Exception as e:
        print(f"Error: {e}")
        exit(1);
res = main(sys.argv[1:], 'py')
if res != '':
    with open(outfile, 'w') as f:
        f.write(res)
