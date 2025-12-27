%{
#include <stdio.h>
#include <string.h>
#include <ctype.h>

int wordCount = 0;

// Function to check if a vowel is present in the word
int hasVowel(const char *word) {
    for (int i = 0; word[i] != '\0'; i++) {
        char ch = tolower(word[i]);
        if (ch == 'a' || ch == 'e' || ch == 'i' || ch == 'o' || ch == 'u')
            return 1;
    }
    return 0;
}

// Define yywrap to avoid errors
int yywrap() {
    return 1;
}
%}

%%

[a-zA-Z]+ {
    wordCount++;
    printf("Word: %s --> ", yytext);

    if (hasVowel(yytext)) {
        printf("Vowel is present\n");
    } else {
        printf("No vowel\n");
    }
}


[ \t\n]+  {
    /* Ignore spaces, tabs, and newlines */
}


. { 
    /* Ignore any other character */
}

%%

// Main function to start the lexer
int main() {
    printf("Enter the input text:\n");
    yylex();

    printf("\nSummary:\n");
    printf("Total number of words = %d\n", wordCount);

    return 0;
}
