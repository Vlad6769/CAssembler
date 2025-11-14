#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

struct cartier {
  int id;
  char *nume_cartier; // nu contine spatii
};

struct pachet {
  int id;
  int adresa[18]; // contine doar valorile 0 si 1
  int idCartier;
  int strada;
  int numar;
  int prioritate; // de la mica(1) la mare(5) (prioriate)
  float greutate;
  char *mesaj; // poate contine doar litere, cifre, spatii si {.,!?:} si se
               // termina cu newline
  int codificare_mesaj;
};

struct postas {
  int id;        // maxim 32 postasi
  int nrPachete; // 50 de pachete maxim
  int vector_pachete[50];
};

void citire(struct pachet **P, struct cartier **C, int *nC, int *nP) {
  char aux[10000]; // buffer pentru citirea liniilor de text
  int lungime, i, j;
  scanf("%d", nC); // citim numarul de cartiere
  getchar();       // eliminam newliner-ul din buffer
  *C = (struct cartier *)malloc(
      *nC * sizeof(struct cartier)); // aloc dinamic structura cartier
  if (*C == NULL) {
    printf("Eroare la alocarea memoriei pentru cartiere!\n");
    exit(1);
  }
  // citesc date pentru cartier
  for (i = 0; i < *nC; i++) {
    (*C)[i].id = i;
    fgets(aux, 10000, stdin);
    aux[strcspn(aux, "\n")] = '\0'; // eliminam newliner-ul de la final
    lungime = strlen(aux);
    (*C)[i].nume_cartier = (char *)malloc(
        (lungime + 1) * sizeof(char)); // aloc dinamic numele cartierelor
    if ((*C)[i].nume_cartier == NULL) {
      printf("Eroare la alocare\n");
      exit(1); // termin programul cu un cod de eroare
    }
    strcpy((*C)[i].nume_cartier, aux);
  }
  char *aux_adr2;
  // alocam memorie dinamic
  aux_adr2 = (char *)malloc(100 * sizeof(char));
  if (aux_adr2 == NULL) {
    printf("Eroare la alocare\n");
    exit(1); // termin programul cu un cod de eroare
  }
  scanf("%d", nP); // citim numarul de pachete
  getchar();
  *P = (struct pachet *)malloc(
      *nP * sizeof(struct pachet)); // aloc dinamic structura pachet
  if (*P == NULL) {
    printf("Eroare la alocarea memoriei!\n");
    exit(1);
  }
  // struct pachet Pachet[nrP]; // vector de structuri pentru pachete
  int ok, cont; // ok si cont - validare ca inputul adresei e corect
  // citesc date pentru structura pachet si verific sa respecte cerinta
  for (i = 0; i < *nP; i++) {
    (*P)[i].id = i;
    ok = 0;
    cont = 0;
    // verific daca inputul e corect
    while (ok == 0) {
      ok = 1;
      fgets(aux_adr2, 100, stdin);
      aux_adr2[strcspn(aux_adr2, "\n")] = '\0';
      // adresa e scrisa sub forma 0 1 1 ... 0 1 si trebuie sa eliminam spatiile
      char *p = strtok(aux_adr2, " ");
      cont = 0;
      // verific daca toate cif sunt 0 sau 1 si numar
      while (p) {
        if (p[0] != '0' && p[0] != '1')
          ok = 0;
        (*P)[i].adresa[cont] = p[0] - '0';
        cont++;
        p = strtok(NULL, " ");
      }
      if (cont != 18 && ok == 1) {
        printf("Adresa incorecta! Lungimea trebuie sa fie 18!\n");
        ok = 0;
      } else if (cont == 18 && ok == 0) {
        printf("Adresa incorecta! Adresa contine doar 0/1!\n");
      }
      // adaug in adresa pachetului informatiile dupa ce tot este corect
    }
    scanf("%d", &(*P)[i].prioritate);
    getchar();
    scanf("%f", &(*P)[i].greutate);
    getchar();
    char aux2[100], aux3[100];
    ok = 1;
    // verific daca mesajul respecta cerinta
    while (ok) {
      ok = 0;
      fgets(aux2, 100, stdin);
      aux2[strcspn(aux2, "\n")] = '\0'; // elimin newlineul de la final
      strcpy(aux3, aux2);
      char *point = strtok(aux2, " ,.!?:-");
      while (point) {
        for (j = 0; j < strlen(point); j++) {
          if (point[j] < '0' || (point[j] > '9' && point[j] < 'A') ||
              (point[j] > 'Z' && point[j] < 'a') || point[j] > 'z') {
            ok = 1;
            printf("Mesaj gresit!\n");
            break;
          }
        }
        point = strtok(NULL, " ,.!?:-");
      }
    }
    (*P)[i].mesaj = (char *)malloc((strlen(aux3) + 2) * sizeof(char));
    if ((*P)[i].mesaj == NULL) {
      printf("Eroare la alocare!\n");
      exit(1);
    }
    strcpy((*P)[i].mesaj, aux3);
    strcat((*P)[i].mesaj, "\n");
  }
}

// funtie pentru a afla id_cartier,strada si numarul pentru un pachet cu id-ul
// "nr_pachet"
void extragere(struct pachet **P, int nr_pachet) {
  // id are 5 biti
  // strada are 5 biti
  // numarul are 8 biti
  int val_id = 16, val_str = 16, val_nr = 128, i;
  (*P)[nr_pachet].idCartier = 0;
  (*P)[nr_pachet].strada = 0;
  (*P)[nr_pachet].numar = 0;
  // transform datele din baza 2 in baza 10;
  for (i = 0; i < 18; i++) {
    if (i < 5) {
      (*P)[nr_pachet].idCartier =
          (*P)[nr_pachet].idCartier + (*P)[nr_pachet].adresa[i] * val_id;
      val_id = val_id / 2;
    }
    if (i > 4 && i < 10) {
      (*P)[nr_pachet].strada =
          (*P)[nr_pachet].strada + (*P)[nr_pachet].adresa[i] * val_str;
      val_str = val_str / 2;
    }
    if (i > 9) {
      (*P)[nr_pachet].numar =
          (*P)[nr_pachet].numar + (*P)[nr_pachet].adresa[i] * val_nr;
      val_nr = val_nr / 2;
    }
  }
}

// distribui pachetele postasilor
void distribuire_pachete(struct pachet **P, struct postas **Pos, int nP, int nC,
                         int *nPos) {
  int i, j;
  *Pos = (struct postas *)malloc(32 * sizeof(struct postas));
  if (*Pos == NULL) {
    printf("Eroare la alocarea memoriei\n");
    exit(1);
  }
  int numar_pachet[32] = {0}; // numarul de pachete pentru pozitia(idCartier)
  int k = 0;
  for (i = 0; i < nP; i++)
    numar_pachet[(*P)[i].idCartier]++; // numar pachetele
  // completez structura postasilor cu date
  for (i = 0; i < nC; i++) {
    (*Pos)[k].id = i;
    (*Pos)[k].nrPachete = numar_pachet[i];
    k++;
  }
  // fac vectorul de pachete
  for (i = 0; i < k; i++) {
    int poz = 0;
    for (j = 0; j < nP; j++) {
      if ((*Pos)[i].id == (*P)[j].idCartier) {
        (*Pos)[i].vector_pachete[poz] = (*P)[j].id;
        poz++;
      }
    }
  }
  *nPos = k;
}

// functia ordoneaza pachetele conform cerintei
void ordonare_pachete(struct postas **Pos, struct pachet **P, int nPos) {
  int aux, i, j, k;
  for (i = 0; i < nPos; i++) {
    if ((*Pos)[i].nrPachete > 1) { // verifica daca am mai mult de 1 pachet
      for (j = 0; j < (*Pos)[i].nrPachete - 1; j++) {
        for (k = j + 1; k < (*Pos)[i].nrPachete; k++) {
          if ((*P)[((*Pos)[i].vector_pachete[j])].prioritate <
              (*P)[((*Pos)[i].vector_pachete[k])]
                  .prioritate) { // verific prioritatile pachetelor si le sortez
                                 // descrescator
            aux = (*Pos)[i].vector_pachete[j];
            (*Pos)[i].vector_pachete[j] = (*Pos)[i].vector_pachete[k];
            (*Pos)[i].vector_pachete[k] = aux;
          } else if ((*P)[((*Pos)[i].vector_pachete[j])]
                         .prioritate == // daca au aceeasi prioritate sortez
                                        // dupa greutate
                     (*P)[((*Pos)[i].vector_pachete[k])].prioritate) {
            if ((*P)[((*Pos)[i].vector_pachete[j])].greutate <
                (*P)[((*Pos)[i].vector_pachete[k])].greutate) {
              aux = (*Pos)[i].vector_pachete[j];
              (*Pos)[i].vector_pachete[j] = (*Pos)[i].vector_pachete[k];
              (*Pos)[i].vector_pachete[k] = aux;
            }
          }
        }
      }
    }
  }
}

// functie care imi inverseaza mesajul si elimina semnele de punctuatie
void inversare(char *text) {
  int i;
  char aux;
  char *text_aux;
  text_aux = (char *)malloc((strlen(text) + 1) * sizeof(char));
  int lungime = strlen(text);
  for (i = 0; i < lungime; i++) {
    if (text[i] == ',' || text[i] == '.' || text[i] == '!' || text[i] == '?' ||
        text[i] == ':') {
      text[i] = ' '; // le fac spatii
      i--;
    }
  }
  lungime = strlen(text);
  for (i = 0; i < lungime / 2; i++) { // intorc sirul
    aux = text[i];
    text[i] = text[lungime - i - 1];
    text[lungime - i - 1] = aux;
  }
  char *p = strtok(text, " ");
  while (p) { // iau fiecare cuvant si-l intorc si-l pun intr-un text auxiliar
    for (i = 0; i < strlen(p) / 2; i++) {
      aux = p[i];
      p[i] = p[strlen(p) - i - 1];
      p[strlen(p) - i - 1] = aux;
    }
    strcat(text_aux, p);
    p = strtok(NULL, " ");
  }
  strcpy(text, text_aux); // modific textu cu cel facut anterior
}

// functia imi completeaza campul codului pentru pachet din mesaj
void generare_cod(struct pachet **P, int numar_pachet) {
  int i;
  char *dim_mesaj;
  (*P)[numar_pachet].codificare_mesaj = 0;
  dim_mesaj = (char *)malloc((strlen((*P)[numar_pachet].mesaj) + 1) *
                             sizeof(char)); // aloc dinamic dim_mesaj
  strcpy(dim_mesaj, (*P)[numar_pachet].mesaj);
  dim_mesaj[strcspn(dim_mesaj, "\n")] = '\0';
  inversare(dim_mesaj); // folosesc functia de inversare a mesajului
  // folosesc formula enuntata in datele problemei
  for (i = 0; i < strlen(dim_mesaj); i++) {
    int val_ascii = dim_mesaj[i];
    (*P)[numar_pachet].codificare_mesaj += i * val_ascii;
  }
  (*P)[numar_pachet].codificare_mesaj =
      (*P)[numar_pachet].codificare_mesaj %
      ((*P)[numar_pachet].numar * (*P)[numar_pachet].strada + 1);
}

// functia imi codifica codul unui pachet al unui postas
void mod_cod(int *cod, int id_postas) {
  int i;
  int factori_primi[32] = {0};
  // calculez factorii primi ai id-ului postasului
  if (id_postas == 0) {
    factori_primi[0]++;
  } else if (id_postas == 1) {
    factori_primi[1]++;
  } else {
    int aux_id = id_postas;
    int k = 2;
    while (aux_id != 1) {
      if (aux_id % k == 0) {
        factori_primi[k]++;
        aux_id /= k;
      } else
        k++;
    }
  }
  int nr = *cod;
  int nr2 = nr;
  int ok = 0;
  // id trebuie sa se identifice printre cifrele codului de la pachet
  if (id_postas < 10)
    while (nr) {
      if (nr % 10 == id_postas) {
        for (i = 0; i < 32; i++) // trebuie sa modific bitii de pe pozitiile
                                 // unde codul contine factorii primi ai id-ului
          if (factori_primi[i] != 0)
            *cod =
                *cod ^
                (1
                 << i); // folosim XOR pentru a schimba bitul de pe pozitia 'i'
        break;
      }
      nr /= 10;
    }
  // la fel doar ca impartit in 2 pentru ambele cifre ale id-ului(daca e de 2
  // cifre)
  else {
    while (nr) {
      if (nr % 10 == id_postas % 10) {
        for (i = 0; i < 32; i++)
          if (factori_primi[i] != 0) {
            *cod = *cod ^ (1 << i);
            ok = 1;
          }
        break;
      }
      nr /= 10;
    }
    if (ok == 0)
      while (nr2) {
        if (nr2 % 10 == id_postas / 10 % 10) {
          for (i = 0; i < 32; i++)
            if (factori_primi[i] != 0)
              *cod = *cod ^ (1 << i);
          break;
        }
        nr2 /= 10;
      }
  }
}

// functia verifica codul initial si codul dupa prelucrare
void scor_postas(int cod_pachet, int id_postas, float *vector) {
  int cod_initial = cod_pachet;
  mod_cod(&cod_pachet, id_postas);
  if (cod_initial == cod_pachet) {
    vector[id_postas]++; // salvez numarul de pachete corecte (cod initial = cod
                         // final)
  }
}

int main() {
  int nrC, nrP, nrPos, cerinta;
  float scor_perPostas[32] = {0};
  struct pachet *Pachet;
  struct cartier *Cartier;
  struct postas *Postas;
  scanf("%d", &cerinta);
  citire(&Pachet, &Cartier, &nrC, &nrP);
  int i, j;
  for (j = 0; j < nrP; j++)
    extragere(&Pachet, j);
  distribuire_pachete(&Pachet, &Postas, nrP, nrC, &nrPos);
  switch (cerinta) {
  case 1:
    // rezolv cerinta 1
    for (i = 0; i < nrC; i++)
      printf("%d %s\n", Cartier[i].id, Cartier[i].nume_cartier);
    for (i = 0; i < nrP; i++) {
      printf("%d\n", Pachet[i].id);
      for (j = 0; j < 17; j++)
        printf("%d ", Pachet[i].adresa[j]);
      printf("%d", Pachet[i].adresa[17]);
      printf("\n");
      printf("%d %.3f\n", Pachet[i].prioritate, Pachet[i].greutate);
      printf("%s", Pachet[i].mesaj);
    }
    break;
  case 2:
    // rezolv cerinta 2
    for (i = 0; i < nrP; i++) {
      printf("%d\n", Pachet[i].id);
      printf("%d %d %d\n", Pachet[i].idCartier, Pachet[i].strada,
             Pachet[i].numar);
    }
    break;
  case 3:
    // cerinta 3
    for (i = 0; i < nrPos; i++) {
      printf("%d %d\n", Postas[i].id, Postas[i].nrPachete);
      for (j = 0; j < Postas[i].nrPachete; j++) {
        if (j == Postas[i].nrPachete - 1)
          printf("%d\n", Postas[i].vector_pachete[j]);
        else {
          printf("%d ", Postas[i].vector_pachete[j]);
        }
      }
    }
    break;
  case 4:
    // cerinta 4
    ordonare_pachete(&Postas, &Pachet, nrPos);
    for (i = 0; i < nrPos; i++) {
      printf("%d %d\n", Postas[i].id, Postas[i].nrPachete);
      for (j = 0; j < Postas[i].nrPachete; j++) {
        if (j == Postas[i].nrPachete - 1)
          printf("%d\n", Postas[i].vector_pachete[j]);
        else {
          printf("%d ", Postas[i].vector_pachete[j]);
        }
      }
    }
    break;
  case 5:
    // cerinta 5
    for (i = 0; i < nrP; i++)
      generare_cod(&Pachet, i);
    ordonare_pachete(&Postas, &Pachet, nrPos);
    for (i = 0; i < nrPos; i++) {
      printf("%d %d\n", Postas[i].id, Postas[i].nrPachete);
      for (j = 0; j < Postas[i].nrPachete; j++) {
        printf("%d %d\n", Postas[i].vector_pachete[j],
               Pachet[Postas[i].vector_pachete[j]].codificare_mesaj);
      }
    }
    break;
  case 6:
    // cerinta 6
    for (i = 0; i < nrP; i++)
      generare_cod(&Pachet, i);
    ordonare_pachete(&Postas, &Pachet, nrPos);
    for (i = 0; i < nrPos; i++) {
      for (j = 0; j < Postas[i].nrPachete; j++)
        mod_cod(&Pachet[Postas[i].vector_pachete[j]].codificare_mesaj,
                Postas[i].id);
    }
    for (i = 0; i < nrPos; i++) {
      printf("%d %d\n", Postas[i].id, Postas[i].nrPachete);
      for (j = 0; j < Postas[i].nrPachete; j++) {
        printf("%d %d\n", Postas[i].vector_pachete[j],
               Pachet[Postas[i].vector_pachete[j]].codificare_mesaj);
      }
    }
    break;
  case 7:
    // cerinta 7
    for (i = 0; i < nrPos; i++) {
      for (j = 0; j < Postas[i].nrPachete; j++) {
        generare_cod(&Pachet, Pachet[Postas[i].vector_pachete[j]].id);
        scor_postas(Pachet[Postas[i].vector_pachete[j]].codificare_mesaj,
                    Postas[i].id, scor_perPostas);
      }
    }
    for (i = 0; i < nrPos; i++) {
      if (Postas[i].nrPachete)
        printf("%d %.3f\n", Postas[i].id,
               scor_perPostas[i] / Postas[i].nrPachete);
      else
        printf("%d %.3f\n", Postas[i].id, scor_perPostas[i]);
    }
    break;
  default:
    printf("Nu exista aceasta cerinta!\n");
    break;
  }
  // eliberez memoria din tot ce am alocat dinamic
  for (i = 0; i < nrP; i++) {
    free(Pachet[i].mesaj);
  }
  free(Pachet);
  for (i = 0; i < nrC; i++) {
    free(Cartier[i].nume_cartier);
  }
  free(Cartier);
  free(Postas);
  return 0;
}