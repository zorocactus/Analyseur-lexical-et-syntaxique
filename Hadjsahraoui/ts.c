#include "ts.h"
#include <stdio.h>
#include <string.h>
#include <stdlib.h>


symbole *ts = NULL;

void inserer(char nom[], char code[], char type[], char val[]) {
    symbole *nouveau = (symbole*)malloc(sizeof(symbole));
    strcpy(nouveau->nom, nom);
    strcpy(nouveau->code, code);
    strcpy(nouveau->type, type);
    strcpy(nouveau->val, val);
    nouveau->suiv = ts;     
    ts = nouveau;           
}

void afficher() {
    symbole *p = ts;
    if (p == NULL) {
        printf("\nTable des symboles vide\n");
        return;
    }

    printf("\n/*************** Table des symboles ***************/\n");
    printf("____________________________________________________________________\n");
    printf("\t| %-12s | %-12s | %-10s | %-10s |\n", "Nom", "Code", "Type", "Valeur");
    printf("____________________________________________________________________\n");

    while (p != NULL) {
        printf("\t| %-12s | %-12s | %-10s | %-10s |\n",
                p->nom,
                p->code,
                p->type[0] ? p->type : "", 
                p->val[0] ? p->val : "");
        p = p->suiv;
    }
    printf("____________________________________________________________________\n");
}

symbole* recherchertype(char nom[]) {
    symbole *p = ts;
    while (p != NULL) {
        if (strcmp(p->nom, nom) == 0) return p;
        p = p->suiv;
    }
    return NULL;
}

void inserertype(char nom[], char type[]) {
    symbole *sym = recherchertype(nom);
    if (sym != NULL) {
        strcpy(sym->type, type);
    } else {
        
        inserer(nom, "IDF", type, "");
    }
}

