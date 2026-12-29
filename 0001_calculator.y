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

%token BINARY
%token DECIMAL
%token HEXADECIMAL

%token ADD, SUB

%token EOL

%%

calculator: %empty
    | calculator additive_expression EOL { printf("= %d\n", $2); }
    ;

additive_expression: number
    // 1 + 2
    // ((1 + 2) + 3)
    // (((1 + 2) + 3) + 4)
    | additive_expression ADD number     { $$ = $1 + $3; }

    // 4 - 3 or 
    // ((4 - 3) - 2)
    // (((4 - 3) - 2) - 1)
    | additive_expression SUB number     { $$ = $1 - $3; }
    ;

number: BINARY 
    | DECIMAL
    | HEXADECIMAL
    ;

%%

int main(int argc, char **argv)
{
    yyparse();
}
