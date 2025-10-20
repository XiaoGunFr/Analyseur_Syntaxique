%{
open Ast
%}

%token EOF CR IMPRIME SI ALORS VAVERS ENTREE FIN REM LPAREN RPAREN EQUAL LESSTHAN GREATERTHAN LESSTHANEQUAL GREATERTHANEQUAL NOTEQUAL PLUS MINUS TIMES DIVIDE COMMA NL

%token <char> VAR
%token <int> NOMBRE
%token <string> STRING

%start <Ast.programme> programme

%%

programme:
| EOF { [] }
| CR li = programme { li }
| li = ligne_list EOF { li }

ligne_list:
| li = ligne { [li] }
| li = ligne CR li_next = ligne_list { li :: li_next }

ligne:
| value = NOMBRE instru = instr { (value, instru) }

instr:
| IMPRIME exp = expr_list { Imprime exp }
| SI exp1 = expression rel = relop exp2 = expression ALORS instru = instr { Si (exp1, rel, exp2, instru) }
| VAVERS exp = expression { Vavers exp }
| ENTREE var_l = var_list { Entree var_l }
| assigns = assign_list { Assigns assigns }
| FIN { Fin }
| REM s = STRING { Rem s }
| NL { Nl }

expr_list:
| exp = expr_item { [exp] }
| exp = expr_item COMMA exp_l = expr_list { exp :: exp_l }

expr_item:
| exp = expression { Expr exp }
| s = STRING { String s }

expr_only_list:
| exp = expression { [exp] }
| exp = expression COMMA exp_l = expr_only_list { exp :: exp_l }
var_list:
| var = VAR { [var] }
| var = VAR COMMA var_l = var_list { var :: var_l }

assign_list:
| vars = var_list EQUAL exprs = expr_only_list { (Assign (vars, exprs)) }

expression:
| t = term { t }
| PLUS t = term { t }
| MINUS t = term { Neg t }
| t1 = expression PLUS t2 = term { (Op (t1, Plus, t2)) }
| t1 = expression MINUS t2 = term { (Op (t1, Minus, t2)) }


term:
| f = facteur { f }
| t1 = term TIMES t2 = facteur { (Op (t1, Times, t2)) }
| t1 = term DIVIDE t2 = facteur { (Op (t1, Divide, t2)) }

facteur:
| var = VAR { Var var }
| nb = NOMBRE { Nombre nb }
| LPAREN exp = expression RPAREN { exp }

relop:
| EQUAL { Equal }
| LESSTHAN { Lessthan }
| GREATERTHAN { Greaterthan }
| LESSTHANEQUAL { Lessthanequal }
| GREATERTHANEQUAL { Greaterthanequal }
| NOTEQUAL { Notequal }