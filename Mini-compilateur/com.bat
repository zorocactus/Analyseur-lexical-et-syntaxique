flex lexical.l
bison -d syntax.y
gcc lex.yy.c syntax.tab.c ts.c -o Scanner.exe
Scanner.exe < test.txt