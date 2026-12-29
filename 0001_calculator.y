%{
    #include "0001_calculator.ll.h"

    #include <stdio.h>
%}

%code {
    void yyerror(const char *s)
    {
        fprintf(stderr, "error: %s\n", s);
    }
}

%token DECIMAL
%token HEXADECIMAL
%token EOL

%%

calculator: %empty
    | calculator NUMBER EOL { printf("= %d\n", $2); }
    ;

NUMBER: DECIMAL
    | HEXADECIMAL
    ;

%%

int main(int argc, char **argv)
{
    yyparse();
}
