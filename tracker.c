#include <stdlib.h>
#include <stdio.h>
#include <signal.h>


typedef struct{ //general "app" or "web" structure
	char name[10]; //name
	int usage; //usage in minutes
	int limit; //limit in minutes
} app;

char* trackerPause;

int init_data(char *appList, app *array);
int load_data(char *appData);
int write_data();
int calc_time();

app limited[12];

int main(int argc, char *argv[]){
	app *prohibited = calloc(12, sizeof(app));
	//app *limited = calloc(12, sizeof(app));
	printf("tracker running\n");
	printf("inputs: %d\n",argc);

	if (prohibited == NULL || limited == NULL){
		puts("calloc failure");
		return 1;
	}

	if (init_data(argv[1],limited) == 1){
		puts("error loading app list");
		return 1;
	}

	while(1){
		trackerPause = getenv("getPIDsRun");
		if(*trackerPause == '0'){
			if(load_data(argv[2]) == 1){
				puts("error loading data");
				return 1;
			}

			if(calc_time() == 1){
				puts("error calculating time");
				return 1;
			}

			if(write_data() == 1){
				puts("error writing data");
				return 1;
			}
			setenv("getPIDsRun","1",1);
		}
	}
	free(prohibited);
	free(limited);
	return 0;
}

int init_data(char *applist, app *array){
	char currC;
	char *end;
	char *endTwo;
	char buf[100];
	long num;
	long numTwo;
	int list_i=0;
	FILE* fptr;
	fptr = fopen(applist, "r");
	if(fptr == NULL) return 1;
	while(!feof(fptr) && list_i<12){
		/*fscanf(fptr,"%s",stdout);
		printf("%s\n",fscanf(fptr,"%d",array[list_i].usage)); //get usage
		printf("%s\n",fscanf(fptr,"%d",array[list_i].limit)); //get limit
		list_i++;*/
		while (fscanf(fptr, "%s", buf)== 1){
			printf("%s\n", buf);

			fscanf(fptr, "%s", buf);
			printf("%s\n",buf);
			num = strtol(buf, &end ,10);
			fscanf(fptr, "%s", buf);
			printf("%s\n",buf);
			numTwo = strtol(buf, &endTwo ,10);
			printf("first:%f\nsecond:%f\n", num, numTwo);
		}
	};

	fclose(fptr);
	return 0;
}


int load_data(char *appData){

	return 0;
}

int write_data(){

	return 0;
}

int calc_time(){

	return 0;
}
