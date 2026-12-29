%{
    #include "0001_calculator.yy.h"

    #include <stdio.h>
%}

%%

[0-9]+  { yylval = atoi(yytext); return DECIMAL; }
[ \t]+  { /* ignore */ }
\n      { return EOL; }

%%