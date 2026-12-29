%{
    #include "0001_calculator.yy.h"

    #include <stdio.h>
%}

%%

0[bB][01]+          { yylval = strtol(yytext + 2, nullptr, 2); return BINARY; }
[0-9]+              { yylval = atoi(yytext); return DECIMAL; }
0[xX][0-9a-fA-F]+   { yylval = strtol(yytext, nullptr, 16); return HEXADECIMAL; }

"+"                 { return ADD; }
"-"                 { return SUB; }
"*"                 { return MUL; }
"/"                 { return DIV; }

"("                 { return LPAREN; }
")"                 { return RPAREN; }

[ \t]+              { /* ignore */ }
\n                  { return EOL; }

%%