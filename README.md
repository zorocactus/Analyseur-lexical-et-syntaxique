# Analyseur lexical et syntaxique

Mini-compilateur realise avec **Flex** et **Bison** pour le langage defini dans ce projet. Il analyse un programme source, gere une table des symboles et affiche les erreurs lexicales, syntaxiques et semantiques detectees.

## Fonctionnalites

- Analyse lexicale avec Flex
- Analyse syntaxique avec Bison
- Gestion d'une table des symboles
- Detection des identificateurs trop longs
- Detection des declarations multiples
- Detection des variables non declarees
- Detection des divisions par zero
- Analyse des structures `If`, `For` et `Do...While`
- Prise en charge des types `Int`, `Real` et des tableaux

## Structure du projet

```text
Hadjsahraoui/
|-- lexical.l          # Analyseur lexical Flex
|-- syntax.y           # Grammaire et analyseur syntaxique Bison
|-- ts.h               # Interface de la table des symboles
|-- ts.c               # Implementation de la table des symboles
|-- lex.yy.c           # Code C genere par Flex
|-- syntax.tab.c       # Code C genere par Bison
|-- syntax.tab.h       # En-tetes generes par Bison
|-- Scanner.exe        # Executable deja compile
|-- test.txt           # Programme source d'exemple
|-- com.bat            # Script de compilation et d'execution
|-- Rapport devoir maison compil.pdf
```

## Prerequis

Sous Windows, installez les outils suivants et ajoutez-les au `PATH` :

- Flex
- Bison
- GCC

Les commandes suivantes doivent ensuite fonctionner dans un terminal :

```bat
flex --version
bison --version
gcc --version
```

## Compilation

Depuis le dossier contenant les fichiers sources :

```bat
cd Hadjsahraoui
flex lexical.l
bison -d syntax.y
gcc lex.yy.c syntax.tab.c ts.c -o Scanner.exe
```

Le fichier batch fourni execute automatiquement les quatre commandes :

```bat
com.bat
```

## Execution

Utilisez le programme d'exemple :

```bat
Scanner.exe < test.txt
```

Vous pouvez analyser un autre fichier source en utilisant la redirection Windows :

```bat
Scanner.exe < chemin\vers\programme.txt
```

## Exemple de programme

```text
Script ACAD_B;
Vars
count, limit: Int;
tab: Array of Int;
Code
Begin
{
    count := 5;

    If (count > 5) {
        limit := 100;
    } Else {
        limit := 0;
    } EndIf;

    For i de 1 à 10 pas 1 {
        count := count + 1;
    }

    Do {
        limit := limit + 1;
    } While (limit < 100);
}
Finish
```

## Syntaxe reconnue

### Mots-cles

| Element | Mots-cles |
|---|---|
| Structure | `Script`, `Vars`, `Code`, `Begin`, `Finish` |
| Types | `Int`, `Real`, `Array`, `of` |
| Condition | `If`, `Else`, `EndIf`, `And`, `Or`, `Not` |
| Boucle For | `For`, `de`, `à`, `pas` |
| Boucle While | `Do`, `While` |

### Operateurs

| Fonction | Symboles |
|---|---|
| Affectation | `:=` |
| Arithmetiques | `+`, `*`, `/` |
| Comparaison | `>`, `<`, `>=`, `<=`, `==`, `!=` |
| Separateurs | `,`, `;`, `:`, `{`, `}`, `(`, `)` |

## Sortie

En cas de succes, le programme affiche `syntaxe correcte` puis la table des symboles.

Les erreurs peuvent etre presentes sous les formes suivantes :

```text
Erreur lexical: IDF trop long "nom" ligne 1 col 8
Erreur syntaxique a la ligne 3, a la colonne 10: message
Erreur semantique : variable x non declaree ligne 4
Erreur semantique : double declaration de x ligne 2
Erreur semantique : division par zero ligne 5
```

## Limitations

- Les identificateurs sont limites a 14 caracteres par l'analyseur lexical.
- Les tables de symboles et les declarations temporaires sont implementees avec des tailles fixes.
- Le fichier `test.txt` contient volontairement des erreurs servant a tester les diagnostics.
- La grammaire accepte principalement les constructions presentes dans l'exemple et peut ne pas couvrir toutes les variantes d'un langage complet.
