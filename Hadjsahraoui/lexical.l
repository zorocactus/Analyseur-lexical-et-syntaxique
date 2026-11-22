%{
 #include "syntax.tab.h"
 #include "ts.h"
 extern YYSTYPE yylval;
 int nb_ligne=1;
 int cpt_col=1;
%}

lettre [a-zA-Z]
chiffre [0-9]
IDF {lettre}({lettre}|{chiffre}|"_")*
CST {chiffre}+

%%

"Int" { cpt_col += yyleng; yylval.str=strdup("Int"); return mc_int; }
"Script" { cpt_col += yyleng; return mc_script; }
"Vars" { cpt_col += yyleng; return mc_vars; }
"Code" { cpt_col += yyleng; return mc_code; }
"Begin" { cpt_col += yyleng; return mc_begin; }
"Finish" { cpt_col += yyleng; return mc_finish; }
"Real" { cpt_col += yyleng; yylval.str=strdup("Real"); return mc_real; }

"If" { cpt_col += yyleng; return mc_if; }
"Else" { cpt_col += yyleng; return mc_else; }
"EndIf" { cpt_col += yyleng; return mc_endif; }

"And" { cpt_col += yyleng; return mc_and; }
"Or" { cpt_col += yyleng; return mc_or; }

"Not" { cpt_col += yyleng; return mc_not; }
"For" { cpt_col += yyleng; return mc_for; }

"Do" { cpt_col += yyleng; return mc_do; }  
"While" { cpt_col += yyleng; return mc_while; } 
"de" { cpt_col += yyleng; return mc_de; } 
"à" { cpt_col += yyleng; return mc_a; }  
"pas" { cpt_col += yyleng; return mc_pas; } 
"Array" { cpt_col += yyleng; return mc_array; } 
"of" { cpt_col += yyleng; return mc_of; }

{IDF} {if(yyleng <= 14) {
         cpt_col += yyleng; 
         yylval.str=strdup(yytext); 
         return idf;
       } else {
         printf("Erreur lexical: IDF trop long \"%s\" ligne %d col %d\n", yytext, nb_ligne, cpt_col);
         
       }
      }
{CST} {cpt_col += yyleng; yylval.entier=atoi(yytext); return cst;}

"," {cpt_col += yyleng; return vg;}
";" {cpt_col += yyleng; return pvg;}
":=" {cpt_col += yyleng; return aff;}
"+"  {cpt_col += yyleng; return plus;}
"*" {cpt_col += yyleng; return mul;} 
"/" {cpt_col += yyleng; return dvs;}
"(" {cpt_col += yyleng; return prto;}
")" {cpt_col += yyleng; return prtf;} 
"{" {cpt_col += yyleng; return acco;}
"}" {cpt_col += yyleng; return accf; }
":"  {cpt_col += yyleng; return dp;}

">=" {cpt_col += yyleng; return gre; }
"<=" {cpt_col += yyleng; return pte; }
"==" {cpt_col += yyleng; return eg; }
"!=" {cpt_col += yyleng; return neg; }
">"  {cpt_col += yyleng; return gr; }
"<"  {cpt_col += yyleng; return pt; }

[ \t] {cpt_col += yyleng;}
\n {nb_ligne++; cpt_col=1;}
. {printf("Erreur lexical sur l'entite \"%s\" ligne %d col %d \n", yytext, nb_ligne, cpt_col ); 
   cpt_col += yyleng; }
%%
