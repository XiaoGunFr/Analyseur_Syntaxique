{
open Parser
exception SyntaxError of string
}

let newline = '\r' | '\n' | "\r\n"
let space = [' ' '\t']
let var = ['A'-'Z']
let chiffre = ['0'-'9']
let strings = [' ' ''' ',' '_' ';' ':' '(' ')' '.' 'a'-'z' 'A'-'Z']
 

rule main = parse
    | newline+ eof { EOF }
    | eof { EOF }
    | newline+ { CR }
    | space+ { main lexbuf }

    | "IMPRIME" { IMPRIME }
    | "SI" { SI  }
    | "ALORS" { ALORS }
    | "VAVERS" { VAVERS }
    | "ENTREE" { ENTREE }
    | "FIN" { FIN }
    | "REM" { REM }
    | "NL" { NL }
    | "SOUSROUTINE" { SOUSROUTINE }
    | "RETOURNE" { RETOURNE }

    | "(" { LPAREN }
    | ")" { RPAREN }
    | "=" { EQUAL }
    | "<" { LESSTHAN }
    | ">" { GREATERTHAN }
    | "<=" { LESSTHANEQUAL }
    | ">=" { GREATERTHANEQUAL }
    | ( "<>" | "><" ) { NOTEQUAL }
    | "+" { PLUS }
    | "-" { MINUS }
    | "*" { TIMES }
    | "/" { DIVIDE }
    | "," { COMMA }

    | var as v { VAR v }
    | chiffre+ as n { NOMBRE (int_of_string n) }
    | '"' (strings)+ '"' { STRING (Lexing.lexeme lexbuf) }
    | _ { failwith ("Unexpected character" ^ Lexing.lexeme lexbuf) }
