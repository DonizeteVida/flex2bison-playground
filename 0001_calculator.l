%{
    #include "0001_calculator.yy.h"

    #include <stdio.h>
%}

%%

[0-9]+              { yylval = atoi(yytext); return DECIMAL; }
0[xX][0-9a-fA-F]+   { yylval = strtol(yytext, nullptr, 16); return HEXADECIMAL; }
[ \t]+              { /* ignore */ }
\n                  { return EOL; }

%%