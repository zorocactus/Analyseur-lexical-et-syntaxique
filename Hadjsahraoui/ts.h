#ifndef TS_H
#define TS_H

#include <stdio.h>
#include <string.h>
#include <stdlib.h>

typedef struct symbole {
    char nom[20];        
    char code[20];      
    char type[20];      
    char val[20];       
    struct symbole *suiv;  
} symbole;


extern symbole *ts;
void inserer(char nom[], char code[], char type[], char val[]);
void afficher();
symbole* recherchertype(char nom[]);
void inserertype(char nom[], char type[]);


#endif
