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
%token MUL, DIV

%token LPAREN, RPAREN

%token EOL

%%

calculator: %empty
    | calculator add_expression EOL             { printf("= %d\n", $2); }
    ;

add_expression: mul_expression
    // 1 + 2
    // ((1 + 2) + 3)
    // (((1 + 2) + 3) + 4)
    | add_expression ADD mul_expression         { $$ = $1 + $3; }

    // 4 - 3 or 
    // ((4 - 3) - 2)
    // (((4 - 3) - 2) - 1)
    | add_expression SUB mul_expression         { $$ = $1 - $3; }
    ;

mul_expression: unary_expression
    // 1 * 2
    // ((1 * 2) * 3)
    // (((1 * 2) * 3) * 4)
    | mul_expression MUL unary_expression       { $$ = $1 * $3; }

    // 4 / 3 or
    // ((4 / 3) / 2)
    // (((4 / 3) / 2) / 1)
    | mul_expression DIV unary_expression       { $$ = $1 / $3; }
    ;

unary_expression: primary_expression
    | ADD unary_expression                      { $$ = + $2; }
    | SUB unary_expression                      { $$ = - $2; }
    ;

primary_expression: BINARY 
    | DECIMAL
    | HEXADECIMAL
    | LPAREN add_expression RPAREN              { $$ = $2; }
    ;

%%

int main(int argc, char **argv)
{
    return yyparse();
}
