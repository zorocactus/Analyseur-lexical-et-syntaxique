%{
#include <stdio.h>
#include <stdlib.h>

extern int nb_ligne;
extern int cpt_col;
void yyerror(char *msg);

#include "ts.h"
char SauvType[20];

/*pour stocker les idf car on a idf:type et sauvtype ne fonctionne pas si elle est apres idf */
char *listeTemp[100];
int cptl = 0;

void ajtTemp(char *nom) {
    listeTemp[cptl++] = strdup(nom);
}

void viderTemp() {
    int i;
    for( i = 0; i < cptl; i++) {
        free(listeTemp[i]);
    }
    cptl = 0;
}

void traiterListeTemp() {
    int i;
    for(i = 0; i < cptl; i++) {
        symbole *sym = recherchertype(listeTemp[i]);
        if (sym != NULL && sym->type[0] != '\0') {
            printf("Erreur semantique : double declaration de %s ligne %d\n", listeTemp[i], nb_ligne);
        } else {
            inserertype(listeTemp[i], SauvType);
        }
    }
    viderTemp();
}



%}

%start S 

%union {
int entier;
float reel;
char* str;
}

%token <str>idf <str>mc_int <str>mc_real
%token <entier>cst
%token pvg vg acco accf prto prtf mc_begin mc_code mc_finish mc_script mc_vars aff plus mul dvs dp 
%token mc_if mc_else mc_endif mc_and mc_or mc_not
%token mc_for mc_do mc_while mc_de mc_a mc_pas
%token mc_array mc_of 
%token gr pt gre pte eg neg



%left mc_and mc_or
%left mc_not
%left gr pt gre pte eg neg
%left plus
%left mul dvs

%%
S: Declaration { printf("syntaxe correcte");
                 }
        ;
Declaration: mc_script idf pvg mc_vars Declarations mc_code mc_begin acco B accf mc_finish {
inserer($2, "IDF", "", "");}
;

Declarations : Declarations Declaration  
             | Declaration 
             |
             ;

Declaration : ListID dp TYPE pvg {
              traiterListeTemp();
               }
            | idf dp mc_array mc_of TYPE pvg {
                symbole *sym = recherchertype($1);
                if (sym != NULL && sym->type[0] != '\0') {
                    printf("Erreur semantique : double declaration de %s ligne %d\n", $1, nb_ligne);
                } else {
                    inserertype($1, "Array");
                }
            }
            ;

ListID : idf{ 
            ajtTemp($1);
         }
| ListID vg idf{ 
            ajtTemp($3);
         }
         ;
TYPE   : mc_int {
                strcpy(SauvType, $1);
                
              }
        | mc_real {
                strcpy(SauvType, $1);
                
              } ;

B: idf aff instruction pvg B  { 
                  symbole *sym = recherchertype($1);
                  if (sym == NULL) {
                      printf("Erreur semantique : variable %s non declaree ligne %d\n", $1, nb_ligne);
                  } else if (sym->type[0] == '\0') {
                      printf("Erreur semantique : variable %s non declaree ligne %d\n", $1, nb_ligne);
                  }
             }
  | mc_if prto Condition prtf acco B accf mc_else acco B accf mc_endif pvg B
  | mc_for idf mc_de instruction mc_a instruction mc_pas instruction acco B accf B
    { symbole *sym = recherchertype($2);
                  if (sym == NULL) {
                      printf("Erreur semantique : variable %s non declaree ligne %d\n", $2, nb_ligne);
                  } else if (sym->type[0] == '\0') {
                      printf("Erreur semantique : variable %s non declaree ligne %d\n", $2, nb_ligne);
                  }
             }

  | mc_do acco B accf mc_while prto Condition prtf pvg B
  |  
  ;
instruction: terme operation; 
operation: 
  plus terme operation | mul terme operation 
  | 
  ; 
terme: idf {
         symbole *sym = recherchertype($1);
           if (sym == NULL) {
               printf("Erreur semantique : variable %s non declaree ligne %d\n", $1, nb_ligne);
           } else if (sym->type[0] == '\0') {
               printf("Erreur semantique : variable %s non declaree ligne %d\n", $1, nb_ligne);
           }
        }
        | cst        
        | cst dvs cst { 
           if ($3 == 0) {
               printf("Erreur semantique : division par zero ligne %d\n", nb_ligne);
           }
       }
       | idf dvs cst { 
           if ($3 == 0) {
               printf("Erreur semantique : division par zero ligne %d\n", nb_ligne);
           }
           symbole *sym = recherchertype($1);
           if (sym == NULL || sym->type[0] == '\0') {
               printf("Erreur semantique : variable %s non declaree ligne %d\n", $1, nb_ligne);
           }
       }
       | cst dvs idf {
           symbole *sym = recherchertype($3);
           if (sym == NULL || sym->type[0] == '\0') {
               printf("Erreur semantique : variable %s non declaree ligne %d\n", $3, nb_ligne);
           }
       }
       | idf dvs idf {
           symbole *sym1 = recherchertype($1);
           symbole *sym2 = recherchertype($3);
           if (sym1 == NULL || sym1->type[0] == '\0') {
               printf("Erreur semantique : variable %s non declaree ligne %d\n", $1, nb_ligne);
           }
           if (sym2 == NULL || sym2->type[0] == '\0') {
               printf("Erreur semantique : variable %s non declaree ligne %d\n", $3, nb_ligne);
           }
       }
       | prto instruction prtf
       ;

Condition: mc_not Condition
    | Condition mc_and Condition
    | Condition mc_or Condition
    | prto Condition prtf
    | instruction gr instruction
    | instruction pt instruction
    | instruction gre instruction
    | instruction pte instruction
    | instruction eg instruction
    | instruction neg instruction
    | instruction
    ;


%%
int main()
{   
    yyparse();
    afficher();
    return 0;
}
yywrap(){}
void yyerror(char *msg) {
    printf("Erreur syntaxique a la ligne %d, a la colonne %d: %s\n", nb_ligne, cpt_col, msg);
}
