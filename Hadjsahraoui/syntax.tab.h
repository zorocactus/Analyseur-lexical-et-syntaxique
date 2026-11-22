
/* A Bison parser, made by GNU Bison 2.4.1.  */

/* Skeleton interface for Bison's Yacc-like parsers in C
   
      Copyright (C) 1984, 1989, 1990, 2000, 2001, 2002, 2003, 2004, 2005, 2006
   Free Software Foundation, Inc.
   
   This program is free software: you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation, either version 3 of the License, or
   (at your option) any later version.
   
   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.
   
   You should have received a copy of the GNU General Public License
   along with this program.  If not, see <http://www.gnu.org/licenses/>.  */

/* As a special exception, you may create a larger work that contains
   part or all of the Bison parser skeleton and distribute that work
   under terms of your choice, so long as that work isn't itself a
   parser generator using the skeleton or a modified version thereof
   as a parser skeleton.  Alternatively, if you modify or redistribute
   the parser skeleton itself, you may (at your option) remove this
   special exception, which will cause the skeleton and the resulting
   Bison output files to be licensed under the GNU General Public
   License without this special exception.
   
   This special exception was added by the Free Software Foundation in
   version 2.2 of Bison.  */


/* Tokens.  */
#ifndef YYTOKENTYPE
# define YYTOKENTYPE
   /* Put the tokens into the symbol table, so that GDB and other debuggers
      know about them.  */
   enum yytokentype {
     idf = 258,
     mc_int = 259,
     mc_real = 260,
     cst = 261,
     pvg = 262,
     vg = 263,
     acco = 264,
     accf = 265,
     prto = 266,
     prtf = 267,
     mc_begin = 268,
     mc_code = 269,
     mc_finish = 270,
     mc_script = 271,
     mc_vars = 272,
     aff = 273,
     plus = 274,
     mul = 275,
     dvs = 276,
     dp = 277,
     mc_if = 278,
     mc_else = 279,
     mc_endif = 280,
     mc_and = 281,
     mc_or = 282,
     mc_not = 283,
     mc_for = 284,
     mc_do = 285,
     mc_while = 286,
     mc_de = 287,
     mc_a = 288,
     mc_pas = 289,
     mc_array = 290,
     mc_of = 291,
     gr = 292,
     pt = 293,
     gre = 294,
     pte = 295,
     eg = 296,
     neg = 297
   };
#endif



#if ! defined YYSTYPE && ! defined YYSTYPE_IS_DECLARED
typedef union YYSTYPE
{

/* Line 1676 of yacc.c  */
#line 47 "syntax.y"

int entier;
float reel;
char* str;



/* Line 1676 of yacc.c  */
#line 102 "syntax.tab.h"
} YYSTYPE;
# define YYSTYPE_IS_TRIVIAL 1
# define yystype YYSTYPE /* obsolescent; will be withdrawn */
# define YYSTYPE_IS_DECLARED 1
#endif

extern YYSTYPE yylval;


