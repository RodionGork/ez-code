#!/usr/bin/env perl
#generated file, don't edit directly
use v5.16;use warnings;
sub callname{(\&{$_[0]})->(@{$_[1]});}
sub delkey{delete($_[0]->{$_[1]});}
sub streq{$_[0] eq $_[1];}
sub getwdef {($_[0])->{$_[1]}//$_[2];}
sub halt{say($_[1]);exit($_[0]);}
sub haskey{defined $_[1]->{$_[0]};}
sub isarray{ref($_[0]) eq "ARRAY";}
sub ajoin{join $_[0], @{$_[1]}}
sub hkeys{my @res = keys(%{$_[0]}); \@res;}
sub len{scalar @{$_[0]};}
sub match{$_[0] =~ qr/$_[1]/;}
sub matchcap{my @r = $_[0] =~ qr/$_[1]/;@r?\@r:0;}
sub apop{pop @{$_[0]};}
sub apush{push @{$_[0]}, $_[1];}
sub readln{print $_[0]if@_;<>;}
sub scmp{$_[0] cmp $_[1];}
sub ashift{shift @{$_[0]};}
sub slice{my @res = @{$_[0]}[$_[1] .. $_[2]];\@res;}
sub asort{my @res = sort @{$_[0]};\@res;}
sub asplit{my @res = split($_[0],$_[1],($_[2]//0)); \@res;}
sub subst{$_[0] =~ s/$_[1]/$_[2]/rg;}
sub tojson{require JSON::PP;my $j=JSON::PP->new->utf8;$j=$j->pretty->indent_length($_[1]) if @_>1&&$_[1];$j->encode($_[0]);}
sub trim{$_[0] =~ s/^\s+|\s+$//rg;}
sub aunshift{unshift @{$_[0]}, $_[1];}
sub writeln{say(@_);}
sub writelne{say(STDERR @_);}
my $flib={};
my $lb=[];
apush($lb,['callname','sub callname{(\&{$_[0]})->(@{$_[1]});}','']);
apush($lb,['delkey','sub delkey{delete($_[0]->{$_[1]});}','']);
apush($lb,['eq','sub streq{$_[0] eq $_[1];}','streq']);
apush($lb,['getwdef','sub getwdef {($_[0])->{$_[1]}//$_[2];}','']);
apush($lb,['halt','sub halt{say($_[1]);exit($_[0]);}','']);
apush($lb,['haskey','sub haskey{defined $_[1]->{$_[0]};}','']);
apush($lb,['isarray','sub isarray{ref($_[0]) eq "ARRAY";}','']);
apush($lb,['join','sub ajoin{join $_[0], @{$_[1]}}','ajoin']);
apush($lb,['keys','sub hkeys{my @res = keys(%{$_[0]}); \@res;}','hkeys']);
apush($lb,['len','sub len{scalar @{$_[0]};}','']);
apush($lb,['lower','','lc']);
apush($lb,['match','sub match{$_[0] =~ qr/$_[1]/;}','']);
apush($lb,['matchcap','sub matchcap{my @r = $_[0] =~ qr/$_[1]/;@r?\@r:0;}','']);
apush($lb,['pop','sub apop{pop @{$_[0]};}','apop']);
apush($lb,['push','sub apush{push @{$_[0]}, $_[1];}','apush']);
apush($lb,['readln','sub readln{print $_[0]if@_;<>;}','']);
apush($lb,['rnd','','rand']);
apush($lb,['scmp','sub scmp{$_[0] cmp $_[1];}','']);
apush($lb,['slen','','length']);
apush($lb,['slice','sub slice{my @res = @{$_[0]}[$_[1] .. $_[2]];\@res;}','']);
apush($lb,['shift','sub ashift{shift @{$_[0]};}','ashift']);
apush($lb,['sort','sub asort{my @res = sort @{$_[0]};\@res;}','asort']);
apush($lb,['split','sub asplit{my @res = split($_[0],$_[1],($_[2]//0)); \@res;}','asplit']);
apush($lb,['spos','','index']);
apush($lb,['ss','','substr']);
apush($lb,['subst','sub subst{$_[0] =~ s/$_[1]/$_[2]/rg;}','']);
apush($lb,['tojson','sub tojson{require JSON::PP;my $j=JSON::PP->new->utf8;$j=$j->pretty->indent_length($_[1]) if @_>1&&$_[1];$j->encode($_[0]);}','']);
apush($lb,['trim','sub trim{$_[0] =~ s/^\s+|\s+$//rg;}','']);
apush($lb,['unshift','sub aunshift{unshift @{$_[0]}, $_[1];}','aunshift']);
apush($lb,['upper','','uc']);
apush($lb,['writeln','sub writeln{say(@_);}','']);
apush($lb,['writelne','sub writelne{say(STDERR @_);}','']);
$$flib{'pl'}=$lb;
$lb=[];
apush($lb,['atan2','function atan2(a,b){return Math.atan2(a,b)}','']);
apush($lb,['callname','function callname(f,a){return eval(f)(...a);}','']);
apush($lb,['chr','','String.fromCharCode']);
apush($lb,['delkey','function delkey(a,k){delete a[k]}','']);
apush($lb,['eq','function eq(a,b){return a == b}','']);
apush($lb,['getwdef','function getwdef(h,k,d){let res=h[k];return typeof(res)!=="undefined"?res:d}','']);
apush($lb,['halt','function halt(c,m){throw new Error(m)}','']);
apush($lb,['haskey','function haskey(k,o){return typeof(Object.hasOwn)=="function"?Object.hasOwn(o,k):k in o}','']);
apush($lb,['int','function int(x){return Math.trunc(x)}','']);
apush($lb,['isarray','function isarray(a){return Array.isArray(a)}','']);
apush($lb,['join','function join(sep,a){return a.join(sep)}','']);
apush($lb,['keys','','Object.keys']);
apush($lb,['len','function len(a){return a.length}','']);
apush($lb,['lower','function lower(a){return a.toLowerCase()}','']);
apush($lb,['match','function match(s,r){let f=r.match(/\(\?([iusm])+\)/);if(f){r=r.replace(f[0],"");f=f[1]}else{f=""}return s.match(new RegExp(r,f))!==null}','']);
apush($lb,['matchcap','function matchcap(s,r){let f=r.match(/\(\?([iusm])+\)/);if(f){r=r.replace(f[0],"");f=f[1]}else{f=""}let x = s.match(new RegExp(r,f));return x!==null?x.slice(1):false}','']);
apush($lb,['ord','function ord(s){return s.charCodeAt(0)}','']);
apush($lb,['pop','function pop(a){return a.pop()}','']);
apush($lb,['push','function push(a,x){a.push(x)}','']);
apush($lb,['readln','','prompt']);
apush($lb,['rnd','','Math.random']);
apush($lb,['scmp','function scmp(a,b){return a.localeCompare(b)}','']);
apush($lb,['slen','function slen(s){return s.length}','']);
apush($lb,['slice','function slice(a,s,e){return a.slice(s,e+1)}','']);
apush($lb,['shift','function shift(a){return a.shift()}','']);
apush($lb,['sort','function sort(a){return [...a].sort()}','']);
apush($lb,['split','function split(sep,a,lim){if(arguments.length<3)return a.split(new RegExp(sep));let r=[];while(--lim){let m=a.match(sep);if(m===null)break;r.push(a.slice(0,m.index));a=a.slice(m.index+m[0].length)}r.push(a);return r}','']);
apush($lb,['spos','function spos(s,x){return s.indexOf(x)}','']);
apush($lb,['ss','function ss(s,p,l){if(typeof(l)=="undefined")l=s.length-p;if(p<0)p+=s.length;let t=(l<0)?s.length+l:p+l;return s.substring(p,t)}','']);
apush($lb,['subst','function subst(a,p,s){return a.replace(new RegExp(p,"g"),s)}','']);
apush($lb,['tojson','function tojson(v,f){return JSON.stringify(v,null,typeof(f)!="undefined"&&f>0?f:null)}','']);
apush($lb,['trim','function trim(s){return s.trim()}','']);
apush($lb,['unshift','function unshift(a,e){a.unshift(e)}','']);
apush($lb,['upper','function upper(a){return a.toUpperCase()}','']);
apush($lb,['writeln','function writeln(..._){console.log(_.join(""))}','']);
apush($lb,['writelne','function writelne(..._){process.stderr.write(_.join("")+"\n")}','']);
$$flib{'js'}=$lb;
$lb=[];
apush($lb,['callname','function callname($f,$a){return call_user_func($f,...$a);}','']);
apush($lb,['delkey','function delkey(&$a,$k){unset($a[$k]);}','']);
apush($lb,['eq','function eq($a,$b){return $a==$b;}','']);
apush($lb,['getwdef','function getwdef($h,$k,$d){return $h[$k]??$d;}','']);
apush($lb,['halt','function halt($c,$m){echo "$m\n";exit($c);}','']);
apush($lb,['haskey','','array_key_exists']);
apush($lb,['int','','intval']);
apush($lb,['isarray','function isarray($a){$f="array_is_list";return is_array($a)&&(function_exists($f)?$f($a):array_key_exists(count($a)-1,$a));}','']);
apush($lb,['join','','implode']);
apush($lb,['keys','','array_keys']);
apush($lb,['len','','count']);
apush($lb,['lower','','strtolower']);
apush($lb,['match','function smatch($s,$r){return preg_match("/$r/",$s);}','smatch']);
apush($lb,['matchcap','function matchcap($s,$r){$m=[];return preg_match("/$r/", $s, $m)?array_slice($m,1):false;}','']);
apush($lb,['pop','','array_pop']);
apush($lb,['push','','array_push']);
apush($lb,['readln','','readline']);
apush($lb,['rnd','function rnd(){return rand()/getrandmax();}','']);
apush($lb,['scmp','function scmp($a,$b){return ($a>$b)-($a<$b);}','']);
apush($lb,['slen','','strlen']);
apush($lb,['slice','','array_slice']);
apush($lb,['shift','','array_shift']);
apush($lb,['sort','function ipsort($a){$res=$a;sort($res);return $res;}','ipsort']);
apush($lb,['split','function split($sep,$a,$lim=0){return preg_split("/$sep/",$a,$lim,PREG_SPLIT_NO_EMPTY);}','']);
apush($lb,['spos','function spos($s,$x){$r=strpos($s,$x);return $r!==false?$r:-1;}','']);
apush($lb,['ss','','substr']);
apush($lb,['subst','function subst($a,$r,$s){return preg_replace("/$r/",$s,$a);}','']);
apush($lb,['tojson','function tojson($v,$f=0){return json_encode($v, $f?JSON_PRETTY_PRINT:0);}','']);
apush($lb,['upper','','strtoupper']);
apush($lb,['unshift','','array_unshift']);
apush($lb,['writeln','function writeln(...$args){echo implode("", $args)."\n";}','']);
apush($lb,['writelne','function writelne(...$args){fwrite(STDERR, implode("", $args)."\n")."\n";}','']);
$$flib{'php'}=$lb;
$lb=[];
apush($lb,['atan2','def atan2(a,b): return math.atan2(a,b)','']);
apush($lb,['callname','def callname(f,a):return eval(f)(*a)','']);
apush($lb,['delkey','def delkey(a,k):del a[k]','']);
apush($lb,['eq','def eq(a,b):return str(a)==str(b)','']);
apush($lb,['getwdef','def getwdef(h,k,d):return h.get(k,d)','']);
apush($lb,['halt','def halt(c,m):print(m);sys.exit(c)','']);
apush($lb,['haskey','def haskey(k,d):return k in d','']);
apush($lb,['isarray','def isarray(a):return isinstance(a,list)','']);
apush($lb,['join','def join(s,a):return s.join([str(x) for x in a])','']);
apush($lb,['keys','def keys(a):return a.keys()','']);
apush($lb,['lower','def lower(a):return a.lower()','']);
apush($lb,['match','def match(s,r):return re.search(r,s) is not None','']);
apush($lb,['matchcap','def matchcap(s,r):m=re.search(r,s); return list(m.groups()) if m is not None else False','']);
apush($lb,['pop','def pop(a):return a.pop()','']);
apush($lb,['push','def push(a,x):a.append(x)','']);
apush($lb,['readln','','input']);
apush($lb,['rnd','def rnd():import random;return random.random()','']);
apush($lb,['scmp','def scmp(a,b):return (a>b)-(a<b)','']);
apush($lb,['slen','','len']);
apush($lb,['slice','def slice(a,s,e):return a[s:e+1]','']);
apush($lb,['shift','def shift(a):return a.pop(0)','']);
apush($lb,['sort','','sorted']);
apush($lb,['split','def split(r,a,lim=1):return list(a) if r=="" else re.split(r,a,lim-1)','']);
apush($lb,['spos','def spos(s,x):return s.find(x)','']);
apush($lb,['ss','def ss(s,p,l=0):l=l if l!=0 else len(s)-p;p=p if p>=0 else p+len(s);t=len(s)+l if l<0 else p+l;return s[p:t]','']);
apush($lb,['subst','def subst(a,r,s):return re.sub(r,s,a)','']);
apush($lb,['tojson','def tojson(v,f=0):return json.dumps(v,indent=(None if f==0 else f))','']);
apush($lb,['trim','def trim(s): return s.strip()','']);
apush($lb,['upper','def upper(a):return a.upper()','']);
apush($lb,['unshift','def unshift(a,x):a.insert(0,x)','']);
apush($lb,['writeln','def writeln(*args): print(*args, sep="")','']);
apush($lb,['writelne','def writelne(*args): print(*args, sep="", file=sys.stderr)','']);
$$flib{'py'}=$lb;
sub funclib{ my ($lang)= @_;
  my $res={};
  for my $a (@{$$flib{$lang}}){
    $$res{$$a[0]}=[$$a[1],$$a[2],0];
  }
  return $res;
}
my $kws={'def'=>'p_def','fn'=>'p_defn','while'=>'p_cond','if'=>'p_cond','else'=>'p_cond','elsif'=>'p_cond','for'=>'p_cond','ret'=>'p_onekw','break'=>'p_onekw','cont'=>'p_onekw',};
my $data;
my $cur=0;
my $pos=[1,1];
sub adv{
  my $c=$$data[$cur];
  $cur+=1;
  if(!streq($c,"\n")){
    $$pos[1]+=1;
  }
  else{
    $$pos[0]+=1;
    $$pos[1]=1;
  }
  return $c;
}
sub peek{
  return $$data[$cur];
}
sub err{ my ($msg)= @_;
  halt(1,$msg . ' at ' . ajoin(':',$pos));
}
sub fetch_cmp_op{
  my $op=adv();
  if(match($op,'[\<\>]')){
    if(streq(peek(),'=')){
      $op.=adv();
    }
    return $op;
  }
  if(!streq(adv(),'=')){
    err('unknown comparison operator');
  }
  return $op . '=';
}
sub fetch_log_op{
  my $op=adv();
  if(!streq(adv(),$op)){
    err('unknown logic operator');
  }
  return $op . $op;
}
sub p_args{ my ($msg)= @_;
  adv();
  p_space();
  my $args=[];
  p_space();
  if(!streq(peek(),')')){
    while(1){
      apush($args,p_var(p_word()));
      p_space();
      my $rbr=adv();
      if(streq($rbr,')')){
        last;
      }
      if(!streq($rbr,',')){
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
sub p_array{
  adv();
  p_space();
  my $res=['array'];
  if(!streq(peek(),']')){
    while(1){
      apush($res,p_expr());
      p_space();
      my $rbr=adv();
      if(streq($rbr,']')){
        last;
      }
      if(!streq($rbr,',')){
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
sub p_asgn{ my ($target)= @_;
  p_space();
  my $op=adv();
  if(!streq($op,'=')){
    if(!match($op,'[\+\-\*\/%\.]')||!streq(adv(),'=')){
      err('expected keyword or "=" for assignment');
    }
    $op.='=';
  }
  p_space();
  return ['asgn',$target,$op,p_expr()];
}
sub p_assoc{
  adv();
  p_space();
  my $res=['hash'];
  if(!streq(peek(),'}')){
    while(1){
      if(!streq(peek(),'"')&&!streq(peek(),"'")){
        err('expected string for key in hash literal');
      }
      apush($res,p_str());
      p_space();
      if(!streq(adv(),':')){
        err('expected ":" after key in hash literal');
      }
      p_space();
      apush($res,p_expr());
      p_space();
      my $rbr=adv();
      if(streq($rbr,'}')){
        last;
      }
      if(!streq($rbr,',')){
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
sub p_block{ my ($res)= @_;
  my $startline=$$pos[0];
  adv();
  apush($res,stlist());
  apush($res,'blk');
  p_space();
  if(!streq(adv(),'}')){
    err('expected "}" to end block (started around line ' . $startline . ')');
  }
  return $res;
}
sub p_call{ my ($fname)= @_;
  p_space();
  if(!streq(adv(),'(')){
    err('expected "(" for function call');
  }
  my $args=[];
  p_space();
  if(!streq(peek(),')')){
    while(1){
      apush($args,p_expr());
      p_space();
      my $rbr=adv();
      if(streq($rbr,')')){
        last;
      }
      if(!streq($rbr,',')){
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
sub p_cond{ my ($kw,$prev)= @_;
  my $res=[$kw];
  if(match($kw,'else|elsif')&&(len($prev)==0||!match($$prev[len($prev)-1][0],'if|elsif'))){
    err($kw . ' without preceding if');
  }
  p_space();
  if(!streq($kw,'else')){
    if(!streq(adv(),'(')){
      err('expected "(" before condition');
    }
    p_space();
    if(streq($kw,'for')){
      apush($res,p_var(p_word()));
      p_space();
      if(!streq(adv(),':')){
        err('expected ":" in for loop');
      }
      p_space();
    }
    apush($res,p_expr());
    p_space();
    if(!streq(adv(),')')){
      err('expected ")" after condition');
    }
    p_space();
  }
  if(streq(peek(),'{')){
    $res=p_block($res);
  }
  else{
    apush($res,[stmt([])]);
    apush($res,'blk');
  }
  return $res;
}
sub p_def{ my ($kw,$prev)= @_;
  p_space();
  my $res=['def'];
  if(streq(peek(),'(')){
    apush($res,p_args('variable list'));
  }
  else{
    apush($res,p_var(p_word()));
  }
  p_space();
  if(streq(peek(),'=')){
    adv();
    p_space();
    apush($res,p_expr());
  }
  return $res;
}
sub p_defn{ my ($kw,$prev)= @_;
  p_space();
  my $name=p_word();
  p_space();
  if(!streq(peek(),'(')){
    err('expected "(" in function definition');
  }
  my $args=p_args('function arguments');
  p_space();
  if(!streq(peek(),'{')){
    err('expected "{" to start func body');
  }
  my $res=['defn',$name,$args];
  $res=p_block($res);
  return $res;
}
sub p_expr{
  my $res=p_ex_or();
  p_space();
  if(!streq(peek(),'?')){
    return $res;
  }
  adv();
  $res=['tern',$res];
  p_space();
  apush($res,p_expr());
  p_space();
  if(!streq(adv(),':')){
    err('expected ":" in ternary operator');
  }
  p_space();
  apush($res,p_expr());
  return $res;
}
sub p_ex_and{
  return p_ex_bop('p_ex_cmp','&','fetch_log_op');
}
sub p_ex_bop{ my ($fnext,$expr,$fgetop)= @_;
  my $res=[callname($fnext,[])];
  p_space();
  while(match(peek(),$expr)){
    aunshift($res,['op',callname($fgetop,[])]);
    p_space();
    apush($res,callname($fnext,[]));
    p_space();
  }
  if(len($res)==1){
    return $$res[0];
  }
  return $res;
}
sub p_ex_cmp{
  return p_ex_bop('p_ex_sum','[\<\>\!=]','fetch_cmp_op');
}
sub p_ex_mul{
  return p_ex_bop('p_value','[\*\/%]','adv');
}
sub p_ex_or{
  return p_ex_bop('p_ex_and','\|','fetch_log_op');
}
sub p_ex_sum{
  return p_ex_bop('p_ex_mul','[\+\-\.]','adv');
}
sub p_onekw{ my ($w,$prev)= @_;
  my $res=['kw1',$w];
  p_space();
  if(streq($w,'ret')&&!streq(peek(),';')){
    apush($res,p_expr());
  }
  return $res;
}
sub p_num{
  my $n='';
  while(match(peek(),'\d')){
    $n.=adv();
  }
  if(streq(peek(),'.')){
    $n.=adv();
    while(match(peek(),'\d')){
      $n.=adv();
    }
    if(streq($n,'.')){
      err('expected digits before or after decimal point to form number');
    }
  }
  if(streq(peek(),'e')||streq(peek(),'E')){
    $n.=adv();
    if(streq(peek(),'+')||streq(peek(),'-')){
      $n.=adv();
    }
    if(!match(peek(),'\d')){
      err('digit expected in number exponent part');
    }
    while(match(peek(),'\d')){
      $n.=adv();
    }
  }
  return ['num',$n];
}
sub p_space{
  while(match(peek(),'[\s#]')){
    if(streq(adv(),'#')){
      while(!streq(peek(),"\n")&&!streq(peek(),"\0")){
        adv();
      }
    }
  }
}
sub p_str{
  my $quote=adv();
  my $res='';
  my $esc=0;
  my $start=ajoin(':',$pos);
  while(1){
    my $c=adv();
    if(streq($c,"\0")){
      err('unterminated string literal starting at ' . $start);
    }
    if(!$esc){
      if(streq($c,$quote)){
        last;
      }
      if(streq($c,"\\")){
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
sub p_unary{
  my $op=adv();
  return ['uop',$op,p_value()];
}
sub p_value{
  if(match(peek(),'[A-Za-z\$]')){
    my $name=p_word();
    p_space();
    if(!streq(peek(),'(')){
      return p_var_indexed($name);
    }
    else{
      return p_call($name);
    }
  }
  if(match(peek(),'[\!\-]')){
    return p_unary();
  }
  if(match(peek(),'[\d\.]')){
    return p_num();
  }
  if(streq(peek(),'"')||streq(peek(),"'")){
    return p_str();
  }
  if(streq(peek(),'[')){
    return p_array();
  }
  if(streq(peek(),'{')){
    return p_assoc();
  }
  if(streq(adv(),'(')){
    my $ex=p_expr();
    p_space();
    if(!streq(adv(),')')){
      err('expected ")" to end subexpression');
    }
    return ['brex',$ex];
  }
  err('value expected in expression');
}
sub p_var{ my ($name)= @_;
  return ['var',subst($name,'^\$','')];
}
sub p_var_indexed{ my ($name)= @_;
  my $v=p_var($name);
  while(match(peek(),'[\[\{]')){
    my $quote=adv();
    p_space();
    apush($v,[$quote,p_expr()]);
    p_space();
    $quote=chr(ord($quote)+2);
    if(!streq(adv(),$quote)){
      err('expected ' . $quote . ' after index expression');
    }
  }
  return $v;
}
sub p_word{
  my $w=adv();
  while(match(peek(),'\w')){
    $w.=adv();
  }
  return $w;
}
sub stmt{ my ($prev)= @_;
  p_space();
  if(!match(peek(),'[A-Za-z\$]')){
    err('letter or \'$\' expected at start of statement');
  }
  my $word=p_word();
  if(haskey($word,$kws)){
    return callname($$kws{$word},[$word,$prev]);
  }
  p_space();
  if(streq(peek(),'(')){
    return p_call($word);
  }
  return p_asgn(p_var_indexed($word));
}
sub stlist{
  my $res=[];
  while(1){
    p_space();
    if(streq(peek(),";")){
      adv();
      next;
    }
    if(streq(peek(),"\0")||streq(peek(),'}')){
      last;
    }
    my $st=stmt($res);
    apush($res,$st);
    p_space();
    if(!streq($$st[len($st)-1],'blk')&&!streq(adv(),';')){
      err('expected ";" at the end of statement');
    }
  }
  return $res;
}
sub to_ast{ my ($code)= @_;
  $cur=0;
  $pos=[1,1];
  $data=asplit('',$code);
  apush($data,"\0");
  my $ast=stlist();
  if(!streq(peek(),"\0")){
    err('statement expected');
  }
  return $ast;
}
my $lib;
my $spc;
my $indent;
my $specific={'pl'=>{'lang'=>'pl','var_start'=>'$','varx_start'=>'$','hash_idx_quote'=>'{','var_def'=>'my','var_list'=>['(',')'],'fn_def'=>'sub','break'=>'last','cont'=>'next','header'=>"use v5.16;use warnings;\n",},'js'=>{'lang'=>'js','concat_op'=>'+','hash_arrow'=>':','var_def'=>'let','var_list'=>['[',']'],'fn_def'=>'function','elsif'=>'else if',},'php'=>{'lang'=>'php','var_start'=>'$','hash_lit_quote'=>'[','var_list'=>['list(',')'],'fn_def'=>'function','elsif'=>'elseif','header'=>"<?php\nif(!defined('STDERR'))define('STDERR',fopen('php://stderr','wb'));\n",},'py'=>{'lang'=>'py','concat_op'=>'+','&&'=>' and ','||'=>' or ','!'=>' not ','hash_arrow'=>':','var_list'=>['',''],'fn_def'=>'def','elsif'=>'elif','header'=>"import math;import os;import sys;import re;import json\n",},};
my $kw1map={'cont'=>'continue','ret'=>'return',};
sub array_to_str{ my ($expr)= @_;
  my $res=[];
  my $i=1;
  while($i<len($expr)){
    apush($res,expr_to_str($$expr[$i]));
    $i+=1;
  }
  return '[' . ajoin(',',$res) . ']';
}
sub asgn_to_str{ my ($expr)= @_;
  my $op=$$expr[2];
  if(streq($op,'.=')){
    $op=getwdef($spc,'concat_op','.') . '=';
  }
  return expr_to_str($$expr[1]) . $op . expr_to_str($$expr[3]);
}
sub block_to_str{ my ($content,$depth)= @_;
  my $res=stlist_to_str($content,$depth+1);
  if(streq($$spc{'lang'},'py')){
    $res=":\n" . subst($res,'\s+$','');
  }
  else{
    $res="{\n" . $res . repstr(' ',$depth*$indent) . '}';
  }
  return $res;
}
sub calc_globals{ my ($fnst)= @_;
  my $vars={};
  for my $a (@{$$fnst[2]}){
    $$vars{$$a[1]}=-1;
  }
  $vars=calc_vars($$fnst[3],$vars);
  my $glo=[];
  for my $name (@{asort(hkeys($vars))}){
    if($$vars{$name}>0){
      apush($glo,$name);
    }
  }
  return $glo;
}
sub calc_vars{ my ($arr,$vars)= @_;
  if(len($arr)==0){
    return $vars;
  }
  if(streq($$arr[0],'var')){
    my $name=$$arr[1];
    if(!haskey($name,$vars)){
      $$vars{$name}=1;
    }
  }
  elsif(streq($$arr[0],'def')||streq($$arr[0],'for')){
    my $name=(streq($$arr[1][0],'var'))?$$arr[1][1]:$$arr[1][1][1];
    $$vars{$name}=-1;
  }
  for my $x (@{$arr}){
    if(isarray($x)){
      $vars=calc_vars($x,$vars);
    }
  }
  return $vars;
}
sub call_to_str{ my ($expr)= @_;
  my $name=$$expr[1];
  my $definition=getwdef($lib,$name,'');
  if(!streq($definition,'')){
    if(!streq($$definition[0],'')){
      $$lib{$name}[2]=1;
    }
    if(!streq($$definition[1],'')){
      $name=$$definition[1];
    }
  }
  my $res=$name . '(';
  if(len($$expr[2])!=0){
    my $i=0;
    while(1){
      $res.=expr_to_str($$expr[2][$i]);
      $i+=1;
      if($i>=len($$expr[2])){
        last;
      }
      $res.=',';
    }
  }
  return $res . ')';
}
sub cond_to_str{ my ($st,$depth)= @_;
  my $expr=$$st[0];
  if(streq($expr,'for')){
    $expr=for_head_to_str(var_to_str($$st[1]),expr_to_str($$st[2]));
  }
  elsif(!streq($expr,'else')){
    $expr=getwdef($spc,$expr,$expr) . '(' . expr_to_str($$st[1]) . ')';
  }
  return $expr . block_to_str($$st[len($st)-2],$depth);
}
sub def_to_str{ my ($expr)= @_;
  my $noinit=(len($expr)==2);
  my $kw=getwdef($spc,'var_def','');
  if(streq($kw,'')){
    if($noinit){
      return '';
    }
  }
  else{
    $kw.=' ';
  }
  my $init=$noinit?'':expr_to_str($$expr[2]);
  if(!isarray($$expr[1][0])){
    $kw.=var_to_str($$expr[1]);
  }
  else{
    my $vars=[];
    for my $a (@{$$expr[1]}){
      apush($vars,var_to_str($a));
    }
    my $vlist=$$spc{'var_list'};
    $kw.=$$vlist[0] . ajoin(',',$vars) . $$vlist[1];
    if(streq($$spc{'lang'},'pl')){
      $init='@{' . $init . '}';
    }
  }
  return $kw . ($noinit?'':'=' . $init);
}
sub expr_to_str{ my ($expr)= @_;
  if(!isarray($$expr[0])){
    $expr=[$expr];
  }
  my $elem=$$expr[0];
  my $type=$$elem[0];
  if(streq($type,'op')){
    my $a=expr_to_str(slice($expr,1,len($expr)-2));
    my $b=expr_to_str([$$expr[len($expr)-1]]);
    my $op=$$elem[1];
    if(streq($op,'.')){
      $op=getwdef($spc,'concat_op',' . ');
      if(streq($$spc{'lang'},'py')){
        $a='str(' . $a . ')';
        $b='str(' . $b . ')';
      }
    }
    return $a . getwdef($spc,$op,$op) . $b;
  }
  elsif(streq($type,'uop')){
    my $op=$$elem[1];
    return getwdef($spc,$op,$op) . expr_to_str($$elem[2]);
  }
  elsif(streq($type,'tern')){
    return ternary_to_str($elem);
  }
  elsif(streq($type,'num')){
    return $$elem[1];
  }
  elsif(streq($type,'str')){
    return lit_to_str($elem);
  }
  elsif(streq($type,'var')){
    return var_to_str($elem);
  }
  elsif(streq($type,'brex')){
    return '(' . expr_to_str($$elem[1]) . ')';
  }
  elsif(streq($type,'call')){
    return call_to_str($elem);
  }
  elsif(streq($type,'array')){
    return array_to_str($elem);
  }
  elsif(streq($type,'hash')){
    return hash_to_str($elem);
  }
  elsif(isarray($$elem[1])){
    return expr_to_str($elem);
  }
  halt('unexpected expression element: ' . $type);
}
sub fn_to_str{ my ($st,$depth)= @_;
  my $args=[];
  for my $a (@{$$st[2]}){
    apush($args,var_to_str($a));
  }
  my $globals=calc_globals($st);
  if(len($globals)>0&&match($$spc{'lang'},'php|py')){
    aunshift($$st[3],['global',$globals]);
  }
  $args='(' . ajoin(',',$args) . ')';
  my $res=$$spc{'fn_def'} . ' ' . $$st[1];
  my $block=block_to_str($$st[3],$depth);
  if(!streq($$spc{'lang'},'pl')){
    $res.=$args;
  }
  elsif(!streq($args,'()')){
    my $parts=asplit('\n',$block,2);
    $block=$$parts[0] . ' ' . $$spc{'var_def'} . ' ' . $args . '= @_;' . "\n" . $$parts[1];
  }
  return $res . $block;
}
sub for_head_to_str{ my ($v,$expr)= @_;
  my $lang=$$spc{'lang'};
  if(streq($lang,'pl')){
    return 'for my ' . $v . ' (@{' . $expr . '})';
  }
  elsif(streq($lang,'js')){
    return 'for(let ' . $v . ' of ' . $expr . ')';
  }
  elsif(streq($lang,'php')){
    return 'foreach(' . $expr . ' as ' . $v . ')';
  }
  return 'for ' . $v . ' in ' . $expr;
}
sub globals_to_str{ my ($names)= @_;
  my $vs=getwdef($spc,'var_start','');
  return 'global ' . $vs . ajoin(',' . $vs,$names);
}
sub hash_to_str{ my ($expr)= @_;
  my $lbr=getwdef($spc,'hash_lit_quote','{');
  my $res=$lbr;
  my $i=1;
  while($i<len($expr)){
    $res.=expr_to_str($$expr[$i]) . getwdef($spc,'hash_arrow','=>') . expr_to_str($$expr[$i+1]) . ',';
    $i+=2;
  }
  return $res . chr(ord($lbr)+2);
}
sub kw1_to_str{ my ($expr)= @_;
  my $res=$$expr[1];
  $res=getwdef($spc,$res,$res);
  $res=getwdef($kw1map,$res,$res);
  if(len($expr)>2){
    $res.=' ' . expr_to_str($$expr[2]);
  }
  return $res;
}
sub lit_to_str{ my ($elem)= @_;
  my $q1='"';
  my $q2=$q1;
  if(streq($$elem[2],"'")){
    my $backslashed=match($$elem[1],"\\\\");
    if(streq($$spc{'lang'},'py')&&$backslashed){
      $q1=" r'";
      $q2="'";
    }
    elsif(streq($$spc{'lang'},'js')&&$backslashed){
      $q1=' String.raw`';
      $q2='`';
    }
    else{
      $q1="'";
      $q2="'";
    }
  }
  return $q1 . $$elem[1] . $q2;
}
sub repstr{ my ($s,$n)= @_;
  my $res='';
  while($n>0){
    $res.=$s;
    $n-=1;
  }
  return $res;
}
sub stmt_to_str{ my ($st,$depth)= @_;
  if(streq($$st[0],'call')){
    return call_to_str($st);
  }
  elsif(streq($$st[0],'asgn')){
    return asgn_to_str($st);
  }
  elsif(streq($$st[0],'def')){
    return def_to_str($st);
  }
  elsif(streq($$st[0],'defn')){
    return fn_to_str($st,$depth);
  }
  elsif(streq($$st[0],'kw1')){
    return kw1_to_str($st);
  }
  elsif(match($$st[0],'if|elsif|else|while|for')){
    return cond_to_str($st,$depth);
  }
  elsif(streq($$st[0],'global')){
    return globals_to_str($$st[1]);
  }
  return 'unknown_statement';
}
sub stlist_to_str{ my ($ast,$depth)= @_;
  my $res='';
  for my $st (@{$ast}){
    my $ststr=stmt_to_str($st,$depth);
    if(streq($ststr,'')){
      next;
    }
    $res.=repstr(' ',$depth*$indent) . $ststr;
    if(!streq($$st[len($st)-1],'blk')){
      $res.=';';
    }
    $res.="\n";
  }
  return $res;
}
sub ternary_to_str{ my ($expr)= @_;
  my $cond=expr_to_str($$expr[1]);
  my $yes=expr_to_str($$expr[2]);
  my $no=expr_to_str($$expr[3]);
  if(!streq($$spc{'lang'},'py')){
    return $cond . '?' . $yes . ':' . $no;
  }
  return $yes . ' if ' . $cond . ' else ' . $no;
}
sub var_to_str{ my ($elem)= @_;
  my $res=getwdef($spc,'var_start','') . $$elem[1];
  if(len($elem)>2){
    $res=getwdef($spc,'varx_start','') . $res;
    my $i=2;
    while($i<len($elem)){
      my $quote=$$elem[$i][0];
      if(streq($quote,'{')){
        $quote=getwdef($spc,'hash_idx_quote','[');
      }
      $res.=$quote . expr_to_str($$elem[$i][1]) . chr(ord($quote)+2);
      $i+=1;
    }
  }
  return $res;
}
sub ast_to_str{ my ($ast,$lang,$ind,$libhdr)= @_;
  $indent=$ind;
  $spc=$$specific{$lang};
  $lib=funclib($lang);
  my $prefix='';
  my $code=stlist_to_str($ast,0);
  if($libhdr){
    $prefix.=getwdef($spc,'header','');
    for my $fname (@{asort(hkeys($lib))}){
      my $row=$$lib{$fname};
      if(!streq($$row[0],'')&&($$lib{$fname}[2]||$libhdr>1)){
        $prefix.=$$lib{$fname}[0] . "\n";
      }
    }
  }
  return $prefix . $code;
}
my $outfile='';
sub main{ my ($allargs,$defaultlang)= @_;
  my $args=[];
  my $libhdr=1;
  my $run=0;
  my $outlang='';
  for my $a (@{$allargs}){
    if(streq(substr($a,0,1),'-')){
      $a=substr($a,1);
      if(match($a,'js|pl|php|py|ast')){
        $outlang=$a;
      }
      elsif(streq($a,'bare')){
        $libhdr=0;
      }
      elsif(streq($a,'lib')){
        $libhdr=2;
      }
      elsif(streq($a,'run')){
        $run=1;
      }
    }
    else{
      apush($args,$a);
    }
  }
  if(len($args)==0){
    halt(1,'Usage: ez-code <source> [output] [-pl|-js|-php|-py|-ast] [-bare|-lib|-run]');
  }
  my $code=callname('readinput',[$$args[0]]);
  if(streq($code,'')){
    halt(1,'source file opening failed');
  }
  $outfile=len($args)>1?$$args[1]:'';
  my $ast=to_ast($code);
  if(streq($outlang,'ast')){
    writeln(tojson($ast,2));
    return '';
  }
  if(streq($outlang,'')&&!streq($outfile,'')){
    $outlang=subst($outfile,'.*\.','');
  }
  if(streq($outlang,'')){
    $outlang=$defaultlang;
  }
  my $result=ast_to_str($ast,$outlang,2,$run?(streq($outlang,'py')?1:0):$libhdr);
  if($run){
    autorun($result);
  }
  if(!streq($outfile,'')){
    return $result;
  }
  writeln($result);
  return '';
}
sub readinput {
    open(my $f, '<', $_[0]) or return '';
    undef $/;
    <$f>;
}
sub autorun {
    eval($_[0]);
    exit(0) unless $@;
    say "Error: $@";
    exit(1);
}
my $res = main(\@ARGV, 'pl');
if ($res) {
    open(my $f, '>', $outfile) or die 'failed to open output file';
    print $f $res;
}
