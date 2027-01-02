" Vim keymap for Lisan ud-Dawat: Maqala layout
" Maintainer: Abdeali Khurrum
" https://abdealikhurrum.github.io/keyboard-vim.html
"
" Use:     :set keymap=lisanuddawat        Toggle while inserting: CTRL-^
" Vim built without +keymap (such as macOS /usr/bin/vim):
"          :runtime keymap/lisanuddawat_utf-8.vim
" Double-press: press the key again within 'timeoutlen' ms.
" Diacritics (the IME's Caps Lock layer): backslash, then the key.

scriptencoding utf-8
let b:keymap_name = "LSD"

if !exists('+keymap')
  let s:cpo = &cpo
  set cpo&vim
  lmapclear <buffer>
  let s:lines = readfile(expand('<sfile>:p'))
  for s:line in s:lines[index(s:lines, 'loadkeymap') + 1 :]
    let s:map = split(s:line, '\t')
    execute 'lnoremap <buffer>' s:map[0] s:map[1]
  endfor
  setlocal iminsert=1
  let &cpo = s:cpo
  unlet s:cpo s:lines s:line s:map
  finish
endif

loadkeymap
`	<char-0x0630>	" ARABIC LETTER THAL
1	<char-0x0661>	" ARABIC-INDIC DIGIT ONE
2	<char-0x0662>	" ARABIC-INDIC DIGIT TWO
3	<char-0x0663>	" ARABIC-INDIC DIGIT THREE
4	<char-0x0664>	" ARABIC-INDIC DIGIT FOUR
5	<char-0x0665>	" ARABIC-INDIC DIGIT FIVE
6	<char-0x0666>	" ARABIC-INDIC DIGIT SIX
7	<char-0x0667>	" ARABIC-INDIC DIGIT SEVEN
8	<char-0x0668>	" ARABIC-INDIC DIGIT EIGHT
9	<char-0x0669>	" ARABIC-INDIC DIGIT NINE
0	<char-0x0660>	" ARABIC-INDIC DIGIT ZERO
q	<char-0x0636>	" ARABIC LETTER DAD
w	<char-0x0635>	" ARABIC LETTER SAD
e	<char-0x062b>	" ARABIC LETTER THEH
r	<char-0x0642>	" ARABIC LETTER QAF
t	<char-0x0641>	" ARABIC LETTER FEH
y	<char-0x063a>	" ARABIC LETTER GHAIN
u	<char-0x0639>	" ARABIC LETTER AIN
i	<char-0x0647>	" ARABIC LETTER HEH
o	<char-0x062e>	" ARABIC LETTER KHAH
p	<char-0x062d>	" ARABIC LETTER HAH
[	<char-0x062c>	" ARABIC LETTER JEEM
]	<char-0x062f>	" ARABIC LETTER DAL
a	<char-0x0634>	" ARABIC LETTER SHEEN
s	<char-0x0633>	" ARABIC LETTER SEEN
d	<char-0x064a>	" ARABIC LETTER YEH
f	<char-0x0628>	" ARABIC LETTER BEH
g	<char-0x0644>	" ARABIC LETTER LAM
h	<char-0x0627>	" ARABIC LETTER ALEF
j	<char-0x062a>	" ARABIC LETTER TEH
k	<char-0x0646>	" ARABIC LETTER NOON
l	<char-0x0645>	" ARABIC LETTER MEEM
;	<char-0x0643>	" ARABIC LETTER KAF
'	<char-0x0637>	" ARABIC LETTER TAH
z	<char-0x0626>	" ARABIC LETTER YEH WITH HAMZA ABOVE
x	<char-0x0621>	" ARABIC LETTER HAMZA
c	<char-0x0624>	" ARABIC LETTER WAW WITH HAMZA ABOVE
v	<char-0x0631>	" ARABIC LETTER REH
b	<char-0x0644><char-0x0627>	" ARABIC LETTER LAM + ARABIC LETTER ALEF
n	<char-0x0649>	" ARABIC LETTER ALEF MAKSURA
m	<char-0x0629>	" ARABIC LETTER TEH MARBUTA
,	<char-0x0648>	" ARABIC LETTER WAW
.	<char-0x0632>	" ARABIC LETTER ZAIN
/	<char-0x0638>	" ARABIC LETTER ZAH
~	<char-0x0651>	" ARABIC SHADDA
%	<char-0x066a>	" ARABIC PERCENT SIGN
(	<char-0x0029>	" RIGHT PARENTHESIS
)	<char-0x0028>	" LEFT PARENTHESIS
Q	<char-0x064e>	" ARABIC FATHA
W	<char-0x064b>	" ARABIC FATHATAN
E	<char-0x064f>	" ARABIC DAMMA
R	<char-0x064c>	" ARABIC DAMMATAN
T	<char-0x06a4>	" ARABIC LETTER VEH
Y	<char-0x0625>	" ARABIC LETTER ALEF WITH HAMZA BELOW
U	<char-0x0657>	" ARABIC INVERTED DAMMA
I	<char-0x06be>	" ARABIC LETTER HEH DOACHASHMEE
O	<char-0x0679>	" ARABIC LETTER TTEH
P	<char-0x0686><char-0x06be><char-0x06d2>	" ARABIC LETTER TCHEH + ARABIC LETTER HEH DOACHASHMEE + ARABIC LETTER YEH BARREE
{	<char-0x0686>	" ARABIC LETTER TCHEH
}	<char-0x0688>	" ARABIC LETTER DDAL
A	<char-0x0650>	" ARABIC KASRA
S	<char-0x064d>	" ARABIC KASRATAN
D	<char-0x06d2>	" ARABIC LETTER YEH BARREE
F	<char-0x067e>	" ARABIC LETTER PEH
G	<char-0x0627><char-0x0670>	" ARABIC LETTER ALEF + ARABIC LETTER SUPERSCRIPT ALEF
H	<char-0x0623>	" ARABIC LETTER ALEF WITH HAMZA ABOVE
J	<char-0x0640>	" ARABIC TATWEEL
K	<char-0x060c>	" ARABIC COMMA
L	<char-0x06ba>	" ARABIC LETTER NOON GHUNNA
:	<char-0x06af>	" ARABIC LETTER GAF
Z	<char-0x0670>	" ARABIC LETTER SUPERSCRIPT ALEF
X	<char-0x0652>	" ARABIC SUKUN
C	<char-0x0656>	" ARABIC SUBSCRIPT ALEF
V	<char-0x0691>	" ARABIC LETTER RREH
B	<char-0x003a>	" COLON
N	<char-0x0622>	" ARABIC LETTER ALEF WITH MADDA ABOVE
M	<char-0x06c3>	" ARABIC LETTER TEH MARBUTA GOAL
<lt>	<char-0x002f>	" SOLIDUS
>	<char-0x002e>	" FULL STOP
?	<char-0x061f>	" ARABIC QUESTION MARK
qq	<char-0x0679>	" ARABIC LETTER TTEH
ee	<char-0x067e>	" ARABIC LETTER PEH
ii	<char-0x06be>	" ARABIC LETTER HEH DOACHASHMEE
pp	<char-0x0686>	" ARABIC LETTER TCHEH
[[	<char-0x0686><char-0x06be><char-0x06d2>	" ARABIC LETTER TCHEH + ARABIC LETTER HEH DOACHASHMEE + ARABIC LETTER YEH BARREE
]]	<char-0x0688>	" ARABIC LETTER DDAL
ss	<char-0x06d2>	" ARABIC LETTER YEH BARREE
dd	<char-0x0626>	" ARABIC LETTER YEH WITH HAMZA ABOVE
hh	<char-0x0627><char-0x0670>	" ARABIC LETTER ALEF + ARABIC LETTER SUPERSCRIPT ALEF
;;	<char-0x06af>	" ARABIC LETTER GAF
''	<char-0x06ba>	" ARABIC LETTER NOON GHUNNA
vv	<char-0x0691>	" ARABIC LETTER RREH
mm	<char-0x06c3>	" ARABIC LETTER TEH MARBUTA GOAL
//	<char-0x06c1>	" ARABIC LETTER HEH GOAL
<Bslash>`	<char-0x0614>	" ARABIC SIGN TAKHALLUS
<Bslash>1	<char-0x06d6>	" ARABIC SMALL HIGH LIGATURE SAD WITH LAM WITH ALEF MAKSURA
<Bslash>2	<char-0x06d7>	" ARABIC SMALL HIGH LIGATURE QAF WITH LAM WITH ALEF MAKSURA
<Bslash>3	<char-0x06d8>	" ARABIC SMALL HIGH MEEM INITIAL FORM
<Bslash>4	<char-0x06d9>	" ARABIC SMALL HIGH LAM ALEF
<Bslash>5	<char-0x06da>	" ARABIC SMALL HIGH JEEM
<Bslash>6	<char-0x06e8>	" ARABIC SMALL HIGH NOON
<Bslash>7	<char-0x06dc>	" ARABIC SMALL HIGH SEEN
<Bslash>8	<char-0x06df>	" ARABIC SMALL HIGH ROUNDED ZERO
<Bslash>9	<char-0x06e0>	" ARABIC SMALL HIGH UPRIGHT RECTANGULAR ZERO
<Bslash>0	<char-0x06e1>	" ARABIC SMALL HIGH DOTLESS HEAD OF KHAH
<Bslash>-	<char-0x06e2>	" ARABIC SMALL HIGH MEEM ISOLATED FORM
<Bslash>=	<char-0x06db>	" ARABIC SMALL HIGH THREE DOTS
<Bslash>q	<char-0x064e>	" ARABIC FATHA
<Bslash>w	<char-0x064b>	" ARABIC FATHATAN
<Bslash>e	<char-0x064f>	" ARABIC DAMMA
<Bslash>r	<char-0x064c>	" ARABIC DAMMATAN
<Bslash>t	<char-0x0670>	" ARABIC LETTER SUPERSCRIPT ALEF
<Bslash>y	<char-0x0656>	" ARABIC SUBSCRIPT ALEF
<Bslash>u	<char-0x061a>	" ARABIC SMALL KASRA
<Bslash>i	<char-0x0619>	" ARABIC SMALL DAMMA
<Bslash>o	<char-0x0615>	" ARABIC SMALL HIGH TAH
<Bslash>p	<char-0x06e4>	" ARABIC SMALL HIGH MADDA
<Bslash>[	<char-0x06e3>	" ARABIC SMALL LOW SEEN
<Bslash>]	<char-0x06ed>	" ARABIC SMALL LOW MEEM
<Bslash><Bslash>	<char-0x005c>	" REVERSE SOLIDUS
<Bslash>a	<char-0x0650>	" ARABIC KASRA
<Bslash>s	<char-0x064d>	" ARABIC KASRATAN
<Bslash>d	<char-0x0653>	" ARABIC MADDAH ABOVE
<Bslash>f	<char-0x0654>	" ARABIC HAMZA ABOVE
<Bslash>g	<char-0x0657>	" ARABIC INVERTED DAMMA
<Bslash>h	<char-0x06e7>	" ARABIC SMALL HIGH YEH
<Bslash>j	<char-0x06e5>	" ARABIC SMALL WAW
<Bslash>k	<char-0x06e6>	" ARABIC SMALL YEH
<Bslash>l	<char-0x0616>	" ARABIC SMALL HIGH LIGATURE ALEF WITH LAM WITH YEH
<Bslash>;	<char-0x06dd>	" ARABIC END OF AYAH
<Bslash>'	<char-0x06de>	" ARABIC START OF RUB EL HIZB
<Bslash>z	<char-0x0651>	" ARABIC SHADDA
<Bslash>x	<char-0x0652>	" ARABIC SUKUN
<Bslash>c	<char-0x0655>	" ARABIC HAMZA BELOW
<Bslash>v	<char-0x0640>	" ARABIC TATWEEL
<Bslash>b	<char-0x0610>	" ARABIC SIGN SALLALLAHOU ALAYHE WASSALLAM
<Bslash>n	<char-0x0640><char-0x08d5><char-0x0640><char-0x08d6>	" ARABIC TATWEEL + ARABIC SMALL HIGH SAD + ARABIC TATWEEL + ARABIC SMALL HIGH AIN
<Bslash>m	<char-0x0611>	" ARABIC SIGN ALAYHE ASSALLAM
<Bslash>,	<char-0x0613>	" ARABIC SIGN RADI ALLAHOU ANHU
<Bslash>.	<char-0x0640><char-0x0615><char-0x0640><char-0x08d6>	" ARABIC TATWEEL + ARABIC SMALL HIGH TAH + ARABIC TATWEEL + ARABIC SMALL HIGH AIN
<Bslash>/	<char-0xfd48>	" ARABIC LIGATURE ALAYHIM AS-SALAAM
