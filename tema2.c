#include <stdlib.h>
#include <string.h>
#include <stdio.h>

// structura de noduri pentru arborele binar
struct sateliti{
	int fv;
	char *nume;
	struct sateliti *left, *right;
};

// MinHeap-ul folosit pentru retine nodurile/radacina
typedef struct heap{
	long int maxHeapSize;
	long int size;
	struct sateliti **elem; // pointer la vector de sateliti
}PriQueue, *APriQueue;

// aici initializez coada (heap-ul)
void PQinit(APriQueue q, int max){
	max = max * 2 - 1; // maximul de elemente necesare
	q->size = 0;
	q->maxHeapSize = max;
	q->elem = malloc ((q->maxHeapSize) * sizeof(struct sateliti *));
	for(int i=0;i<max;i++)
		q->elem[i] = NULL; // initializam cu NULL
}

// sorteaza crescator elementele din coada (heap)
// dupa frecventa apoi dupa nume
void sort_cresc(APriQueue q,int max){
	struct sateliti *aux;
	for(int i=0;i<max-1;i++)
		for(int j=i+1;j<max;j++)
			if(q->elem[i]->fv>q->elem[j]->fv || 
				((q->elem[i]->fv==q->elem[j]->fv) &&
				strcmp(q->elem[i]->nume,q->elem[j]->nume)>0)){
					aux = q->elem[i];
					q->elem[i]=q->elem[j];
					q->elem[j]=aux;
				}
}

// sterge cele 2 elemente adunate care formeaza un nod nou 
// (nu le sterg, doar nu mai ajung la ele si mut elem cu 2 poz mai in fata)
void stergere(APriQueue q, int *nr_elem){
	for(int k=0;k<2;k++){
		for(int i=0;i<(*nr_elem)-1;i++)
			q->elem[i]=q->elem[i+1];
		(*nr_elem)--;
	}
}

// aici creez MinHeap-ul care la final va contine doar radacina conectata
// la noduri
APriQueue CreareMinHeap(APriQueue q, int nr_elem){
	int ultim = q->size;
	for(int i=0;i<nr_elem-1;i++){
		// imi fac un nod aux unde stochez nodul nou
		struct sateliti *nou = malloc(sizeof(struct sateliti));
        nou->fv = q->elem[0]->fv + q->elem[1]->fv;
		nou->nume = malloc (sizeof(char) * (strlen(q->elem[0]->nume) + 
		strlen(q->elem[1]->nume) + 1));
        strcpy(nou->nume, q->elem[0]->nume);
        strcat(nou->nume, q->elem[1]->nume);
		// aici fac practic legatura intre fii-parinte
        nou->left = q->elem[0];
        nou->right = q->elem[1];
		// sterg primele 2 elemente din coada(heap)
		stergere(q,&ultim);
		// adaug nou nod la finalul cozii
		// nu conteaza unde-l bag
		q->elem[ultim] = nou;
		// sortez coada
		sort_cresc(q,ultim+1);
		ultim++;
	}
	q->size=ultim;
	return q;
}

// parcurg arborele si dau free la elemente folosind backtraking
void free_arbore(struct sateliti *nod){
	if(nod->left)
		free_arbore(nod->left);
	if(nod->right)
		free_arbore(nod->right);
	free(nod->nume);
	free(nod);
}

// afisez in fisier arborele pe niveluri
void afisare(APriQueue q,int capacitate,FILE *fw){
	if(q==NULL) return;
	// fac o coada unde pun nodurile
	struct sateliti **queue;
	queue = malloc (capacitate * sizeof(struct sateliti *));
	int front =0, rear = 0;

	// aici retin numarul de noduri de pe nivelul curent
	int noduri_nivel = 1;
	// nivelul urmator
	int noduri_nivel_next = 0;

	// adaugam in coada radacina
	queue[rear++] = q->elem[0];
	// pana se termina coada
	while(front<rear){
		// in "nod" extrag nod-ul pe care sunt
		struct sateliti *nod = queue[front++];
		fprintf(fw,"%d",nod->fv);
		fprintf(fw,"-");
		fprintf(fw,"%s ",nod->nume);
		// verific daca are copii si ii numar
		if(nod->left){
			queue[rear++] = nod->left;
			noduri_nivel_next++;
		}	
		if(nod->right){
			queue[rear++] = nod->right;
			noduri_nivel_next++;
		}
		noduri_nivel--;
		// daca pe acest nivel nu mai sunt noduri trec la urmatoarea linie
		// si resetez nr de noduri de pe urmatorul nivel
		if(noduri_nivel==0){
			fprintf(fw,"\n");
			noduri_nivel=noduri_nivel_next;
			noduri_nivel_next=0;
		}
	}
	// eliberez coada
	free(queue);
}

// acum parcurg arborele cu backtracking
void cerinta3(struct sateliti *aux, FILE *fw, char codificare[1000],
	char cuv[15],int i){
	// daca nodu in care sunt coincide cu ce caut, ma opresc
	if(strcmp(aux->nume,cuv)==0){
		codificare[i] = '\0';
		fprintf(fw,"%s",codificare);
		return;
	}
	// verific daca exista copil stang si execut functia
	if(aux->left){
		codificare[i] = '0';
		cerinta3(aux->left,fw,codificare,cuv,i+1);
	}
	// verific daca exista copil drept si execut functia
	if(aux->right){
		codificare[i] = '1';
		cerinta3(aux->right,fw,codificare,cuv,i+1);
	}
	// totul functioneaza cu backtracking
}

// aici decodific datele primite pt c2
void cerinta2(char **matrice_codif, APriQueue q, FILE *fw, int nr_cod){
	int k = 0;
	// fac de codificari ori parcurgerile
	while(k!=nr_cod){
		struct sateliti *aux = q->elem[0];
		for(int i=0;i<strlen(matrice_codif[k]);i++){
			// daca poz are un 0 si exista copil la stanga merg acolo
			if(matrice_codif[k][i]=='0'){
				if(aux->left!=NULL){
					aux = aux->left;
					// verific daca e frunza si afisez numele, resetand pozitia
					if(aux->left == NULL && aux->right==NULL){
						fprintf(fw,"%s ",aux->nume);
						aux = q->elem[0];
					}
				}
			}
			// daca poz are un 1 si exista copil la dreapta merg acolo
			else if(matrice_codif[k][i]=='1')
				if(aux->right!=NULL)
					aux = aux->right;
					// verific daca e frunza si afisez numele, resetand pozitia
					if(aux->left == NULL && aux->right==NULL){
						fprintf(fw,"%s ",aux->nume);
						aux = q->elem[0];
					}
			}
		k++;
		fprintf(fw,"\n");
	}
}

// aici parcurg iar arborele si obtin ultima aparitie a acelor noduri ale caror
// parinte comun il caut
void cerinta4(struct sateliti *nod,char **matrix,int nr,char *buffer){
	int ok=1;
	for(int i=0;i<nr;i++)
		if(strstr(nod->nume,matrix[i]) == 0){
			ok=0;
			break;
		}
	if(ok)
	// voi afla ultima aparitie a unui nume-parinte ce contine
	// toate numele satelitilor
		strcpy(buffer,nod->nume);
	if(nod->left)
		cerinta4(nod->left,matrix,nr,buffer);
	if(nod->right)
		cerinta4(nod->right,matrix,nr,buffer);
}

int main(int argc, char *argv[]){
	// deschid argumentele date
	FILE *fr = fopen(argv[argc-2],"r");
	FILE *fw = fopen(argv[argc-1],"w");
	int nr_sateliti;
	char aux[100];
	APriQueue q;
	q = malloc (sizeof(PriQueue));
	fscanf(fr,"%d",&nr_sateliti);
	// initializez heap-ul
	PQinit(q,nr_sateliti);
	// citesc datele
	for (int i=0;i<nr_sateliti;i++){
		q->elem[i] = malloc(sizeof(struct sateliti));
		fscanf(fr,"%d",&q->elem[i]->fv);
		fscanf(fr,"%s",aux);
		q->elem[i]->nume = malloc (sizeof(char) * (strlen(aux) + 1));
		strcpy(q->elem[i]->nume,aux);
		q->size++;
		q->elem[i]->left=q->elem[i]->right=NULL;
	}
	// execut functiile
	sort_cresc(q,nr_sateliti);
	q = CreareMinHeap(q,nr_sateliti);
	// pentru task1
	if(strcmp(argv[1],"-c1")==0)
		afisare(q,q->maxHeapSize,fw);
	// pentru task2
	if(strcmp(argv[1],"-c2")==0){
		int nr_codif;
		char aux[1000];
		fscanf(fr,"%d",&nr_codif);
		char **matrice_codif; // matrice de codificari
		matrice_codif = malloc (nr_codif * sizeof(char *));
		for(int i=0;i<nr_codif;i++){
			matrice_codif[i] = malloc (1000 * sizeof(char));
			fscanf(fr,"%s",matrice_codif[i]);
		}
		cerinta2(matrice_codif,q,fw,nr_codif);
		// eliberam memoria
		for(int i=0;i<nr_codif;i++)
			free(matrice_codif[i]);
		free(matrice_codif);
	}
	// pentru task3
	if(strcmp(argv[1],"-c3")==0){
		int nr,k=0;
		fscanf(fr,"%d",&nr);
		char buffer[15];
		struct sateliti *aux = q->elem[0];
		for(int i=0;i<nr;i++){
			k=0;
			char codificare[1000] = {0};
			fscanf(fr,"%s",buffer);
			cerinta3(aux,fw,codificare,buffer,k);
		}
	}
	// pentru task4
	if(strcmp(argv[1],"-c4")==0){
		int nr;
		fscanf(fr,"%d",&nr);
		char **matrix = malloc(nr * sizeof(char *));
		for(int i=0;i<nr;i++)
			matrix[i] = malloc(15 * sizeof(char));
		struct sateliti *aux = q->elem[0];
		char *buffer;
		buffer = malloc((strlen(q->elem[0]->nume)+1) * sizeof(char));
		for(int i=0;i<nr;i++)
			fscanf(fr,"%s",matrix[i]);
		cerinta4(aux,matrix,nr,buffer);
		fprintf(fw,"%s\n",buffer);
		free(buffer);
		for(int i=0;i<nr;i++)
			free(matrix[i]);
		free(matrix);
	}
	fclose(fr);
	fclose(fw);
	// eliberare alocari
	free_arbore(q->elem[0]);
	free(q->elem);
	free(q);
}
