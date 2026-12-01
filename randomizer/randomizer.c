#include <stdio.h>
#include <time.h>
#include <stdlib.h>


const char *languages[] = {"Haskell", "Java", "Kotlin", "Ruby", "Typescript (NodeJS)", "Python", "Rust", "Zig", "Gleam", "Odin", "Go"};

int main(void){

	srand(time(NULL));

	const char *language = languages[rand() % 11];

	printf("This Advent Of Code should be done using: %s\n", language);

	return 0;
}

