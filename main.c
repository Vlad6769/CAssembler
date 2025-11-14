#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int is_digit(char dig) {
	if (dig >= '0' && dig <= '9')
		return 1;
	return 0;
}

int is_alpha(char dig) {
	if ((dig >= 'a' && dig <= 'z') || (dig >= 'A' && dig <= 'Z'))
		return 1;
	return 0;
}

void MULD(char arr[300][300]) {
	printf("MOV e%sx, %s", arr[0], arr[2]);
	printf("\n");
}

void MULC(char arr[300][300]) {
	printf("MOV e%sx, e%sx", arr[0], arr[2]);
	printf("\n");
}

void LOGICAL(char arr[300][300]) {
	if (is_digit(arr[4][0])) {
		if (strcmp(arr[3], "&") == 0) {
			printf("AND e%sx, %s", arr[0], arr[4]);
			printf("\n");
		} else if (strcmp(arr[3], "^") == 0) {
			printf("XOR e%sx, %s", arr[0], arr[4]);
			printf("\n");
		} else if (strcmp(arr[3], "|") == 0) {
			printf("OR e%sx, %s", arr[0], arr[4]);
			printf("\n");
		}
	} else {
		if (strcmp(arr[3], "&") == 0) {
			printf("AND e%sx, e%sx", arr[0], arr[4]);
			printf("\n");
		} else if (strcmp(arr[3], "^") == 0) {
			printf("XOR e%sx, e%sx", arr[0], arr[4]);
			printf("\n");
		} else if (strcmp(arr[3], "|") == 0) {
			printf("OR e%sx, e%sx", arr[0], arr[4]);
			printf("\n");
		}
	}
}

void ADD_SUB(char arr[300][300]) {
	if (is_digit(arr[4][0])) {
		if (strcmp(arr[3], "+") == 0) {
			printf("ADD e%sx, %s", arr[0], arr[4]);
			printf("\n");
		} else {
			printf("SUB e%sx, %s", arr[0], arr[4]);
			printf("\n");
		}
	} else {
		if (strcmp(arr[3], "-") == 0) {
			printf("SUB e%sx, e%sx", arr[0], arr[4]);
			printf("\n");
		} else {
			printf("ADD e%sx, e%sx", arr[0], arr[4]);
			printf("\n");
		}
	}
}

void MUL_DIV(char arr[300][300], int *contor) {
	if (*contor >= 2) {
		printf("MUL %s\n", arr[4]);
		return;
	}
	if (strcmp(arr[0], "a") == 0 && strcmp(arr[2], "a") == 0 &&
		strcmp(arr[3], "*") == 0) {
		if (is_digit(arr[4][0]))
			printf("MUL %s\n", arr[4]);
		else
			printf("MUL e%sx\n", arr[4]);
		return;
	} else if (strcmp(arr[0], "a") == 0 && strcmp(arr[2], "a") == 0 &&
			   strcmp(arr[3], "/") == 0) {
		if (is_digit(arr[4][0])) {
			printf("MOV eax, %s\n", arr[0]);
			printf("DIV %s\n", arr[4]);
			printf("MOV %s, eax", arr[0]);
			printf("\n");
		} else {
			printf("MOV eax, %s\n", arr[0]);
			printf("DIV e%sx\n", arr[4]);
			printf("MOV %s, eax", arr[0]);
			printf("\n");
		}
		return;
	}
	if (is_digit(arr[4][0])) {
		if (strcmp(arr[3], "*") == 0) {
			printf("MOV eax, e%sx\n", arr[0]);
			printf("MUL %s\n", arr[4]);
			printf("MOV e%sx, eax", arr[0]);
			printf("\n");
		} else if (strcmp(arr[3], "/") == 0 && strcmp(arr[4], "0") != 0) {
			printf("MOV eax, e%sx\n", arr[0]);
			printf("DIV %s\n", arr[4]);
			printf("MOV e%sx, eax", arr[0]);
			printf("\n");
		} else {
			printf("Error\n"); }
	} else {
		if (strcmp(arr[3], "*") == 0) {
			printf("MOV eax, e%sx\n", arr[0]);
			printf("MUL e%sx\n", arr[4]);
			printf("MOV e%sx, eax", arr[0]);
			printf("\n");
		} else {
			printf("MOV eax, e%sx\n", arr[0]);
			printf("DIV e%sx\n", arr[4]);
			printf("MOV e%sx, eax", arr[0]);
			printf("\n");
		}
	}
}

void SHL_SHR(char arr[300][300]) {
	if (strcmp(arr[3], ">>") == 0)
		printf("SHR e%sx, %s\n", arr[0], arr[4]);
	else
		printf("SHL e%sx, %s\n", arr[0], arr[4]);
}

void if_fnc(char arr[300][300]) {
	printf("CMP e%sx, %s\n", arr[1], arr[3]);
	if (strcmp(arr[2], "<=") == 0)
		printf("JG end_label\n");
	else if (strcmp(arr[2], ">=") == 0)
		printf("JL end_label\n");
	else if (strcmp(arr[2], "==") == 0)
		printf("JNE end_label\n");
	else if (strcmp(arr[2], "<") == 0)
		printf("JGE end_label\n");
	else if (strcmp(arr[2], ">") == 0)
		printf("JLE end_label\n");
}

void for_fnc(char arr[300][300]) {
	printf("CMP e%sx, %s\n", arr[4], arr[6]);
	if (strcmp(arr[5], "<=") == 0)
		printf("JG end_label\n");
	else if (strcmp(arr[5], ">=") == 0)
		printf("JL end_label\n");
	else if (strcmp(arr[5], "==") == 0)
		printf("JNE end_label\n");
	else if (strcmp(arr[5], "<") == 0)
		printf("JGE end_label\n");
	else if (strcmp(arr[5], ">") == 0)
		printf("JLE end_label\n");
}

int main(void) {
	int ok = -1; // ok=1 (if) ok=2 (while) ok=3 (for);
	int contor = 0;
	char salvadore;
	char input[300] = {0};
	while (fgets(input, sizeof(input), stdin)) {
		if (strncmp(input, "\n", 1) == 0)
			break;
		input[strcspn(input, "\n")] = '\0';
		char *p;
		char arr[300][300] = {0};
		if (input[0] == '\t')
			memmove(input, input + 1, strlen(input));
		p = strtok(input, " (;)");
		int k = 0;
		while (p) {
			strcpy(arr[k++], p);
			p = strtok(NULL, " (;)");
		}
		if (strcmp(arr[3], "*") == 0 && ok == 2)
			contor++;
		else
			contor = 0;
		if (is_alpha(arr[0][0]) && strcmp(arr[1], "=") == 0 &&
			is_digit(arr[2][0]) && k - 1 < 3)
			MULD(arr);
		else if (is_alpha(arr[0][0]) && strcmp(arr[1], "=") == 0 &&
				 is_alpha(arr[2][0]) && k - 1 < 3)
			MULC(arr);
		else if (is_alpha(arr[0][0]) && strcmp(arr[1], "=") == 0 &&
				 (strcmp(arr[3], "&") == 0 || strcmp(arr[3], "^") == 0 ||
				  strcmp(arr[3], "|") == 0) &&
				 (is_digit(arr[4][0]) || is_alpha(arr[4][0])) && k - 1 < 5)
			LOGICAL(arr);
		else if (is_alpha(arr[0][0]) && strcmp(arr[1], "=") == 0 &&
				 (strcmp(arr[3], "+") == 0 || strcmp(arr[3], "-") == 0) &&
				 is_alpha(arr[2][0]) &&
				 (is_digit(arr[4][0]) || is_alpha(arr[4][0])) && k - 1 < 5)
			ADD_SUB(arr);
		else if (is_alpha(arr[0][0]) && strcmp(arr[1], "=") == 0 &&
				 (strcmp(arr[3], "*") == 0 || strcmp(arr[3], "/") == 0) &&
				 is_alpha(arr[2][0]) &&
				 (is_digit(arr[4][0]) || is_alpha(arr[4][0])) && k - 1 < 5)
			MUL_DIV(arr, &contor);
		else if (is_alpha(arr[0][0]) && strcmp(arr[1], "=") == 0 &&
				 (strcmp(arr[3], ">>") == 0 || strcmp(arr[3], "<<") == 0) &&
				 is_alpha(arr[2][0]) && is_digit(arr[4][0]) && k - 1 < 5)
			SHL_SHR(arr);
		else if (strcmp(arr[0], "if") == 0) {
			ok = 1;
			if_fnc(arr);
		} else if (strcmp(arr[0], "}") == 0 && ok == 1)
			printf("end_label:\n");
		else if (strcmp(arr[0], "while") == 0) {
			ok = 2;
			printf("start_loop:\n");
			if_fnc(arr);
		} else if (strcmp(arr[0], "}") == 0 && ok == 2) {
			printf("JMP start_loop\n");
			printf("end_label:\n");
		} else if (strcmp(arr[0], "for") == 0) {
			ok = 3;
			salvadore = arr[7][0];
			printf("MOV e%sx, %s\n", arr[1], arr[3]);
			printf("start_loop:\n");
			for_fnc(arr);
		} else if (strcmp(arr[0], "}") == 0 && ok == 3) {
			printf("ADD e%cx, %d\n", salvadore, 1);
			printf("JMP start_loop\n");
			printf("end_loop:\n");
		}
	}
	return 0;
}
