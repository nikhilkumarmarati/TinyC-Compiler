all:
	yacc -d -Wnone TinyC3_22CS10037_22CS10042.y
	lex TinyC3_22CS10037_22CS10042.l
	g++ -w TinyC3_22CS10037_22CS10042_translator.cxx
	./a.out < Test_Inputs/TinyC3_22CS10037_22CS10042_test1.c > Test_Outputs/TinyC3_22CS10037_22CS10042_quads1.txt
	./a.out < Test_Inputs/TinyC3_22CS10037_22CS10042_test2.c > Test_Outputs/TinyC3_22CS10037_22CS10042_quads2.txt
	./a.out < Test_Inputs/TinyC3_22CS10037_22CS10042_test3.c > Test_Outputs/TinyC3_22CS10037_22CS10042_quads3.txt
	./a.out < Test_Inputs/TinyC3_22CS10037_22CS10042_test4.c > Test_Outputs/TinyC3_22CS10037_22CS10042_quads4.txt
	./a.out < Test_Inputs/TinyC3_22CS10037_22CS10042_test5.c > Test_Outputs/TinyC3_22CS10037_22CS10042_quads5.txt

clean: 
	rm -f y.tab.c y.tab.h lex.yy.c a.out Test_Outputs/TinyC3_22CS10037_22CS10042_quads1.txt Test_Outputs/TinyC3_22CS10037_22CS10042_quads2.txt Test_Outputs/TinyC3_22CS10037_22CS10042_quads3.txt Test_Outputs/TinyC3_22CS10037_22CS10042_quads4.txt Test_Outputs/TinyC3_22CS10037_22CS10042_quads5.txt