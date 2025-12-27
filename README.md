# Vowel Checker using LEX (Flex)

This project demonstrates a simple **LEX program** that identifies words from input text and checks whether each word contains at least one vowel.

## 📌 Description
The lexer scans alphabetic words and determines the presence of vowels (`a, e, i, o, u`) in each word. It also counts the total number of words.

## 🛠 Technologies Used
- LEX / Flex
- C Programming
- GCC Compiler

## ▶️ How to Run

```bash
flex vowel_checker.l
gcc lex.yy.c -o vowel_checker
./vowel_checker
