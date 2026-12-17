#include <stdlib.h>
#include <stdio.h>
#include <signal.h>


typedef struct{ //general "app" or "web" structure
	char name[10]; //name
	int usage; //usage in minutes
	int limit; //limit in minutes
} app;

static sig_atomic_t isRun = 1;
static void handler(int s){isRun = 0};

int read_data();
int write_data();
int calc_time();

int main(void){
	app *prohibited = calloc(12, sizeof(app));
	app *limited = calloc(12, sizeof(app));

	if (prohibited == NULL || limited == NULL){
		printf("calloc failure\n");
		return 1;
	}

	while(isRun){
		if(load_data() == 1){
			printf("error loading data\n");
			return 1;
		}

		if(calc_time() == 1){
			printf("error calculating time\n");
			return 1;
		}

		if(load_data() == 1){
			printf("error calculating time\n");
			return 1;
		}
	}
	free(prohibited);
	free(limited);
	return 0;
}

int read_data(){
	FILE *popen(,r);

	int pclose

	return 0;
}

int write_data(){

	return 0;
}

int calc_time(){

	return 0;
}
