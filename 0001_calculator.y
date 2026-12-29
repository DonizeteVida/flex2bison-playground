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
%token EOL

%%

calculator: %empty
    | calculator DECIMAL EOL { printf("= %d\n", $2); }
    ;

%%

int main(int argc, char **argv)
{
    yyparse();
}
