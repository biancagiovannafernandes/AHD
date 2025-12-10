#include <cstdlib>
#include <stdio.h>
#include <stdlib.h>

#include "convolution.hpp"

static const int IMAGE_SIZE = 32 * 32 * 3;
static const int WEIGHTS_SIZE = 4 * 3 * 3 * 3;

void cifar10_file_reader(const char* file_name, unsigned char** labels, unsigned char** images) {
	FILE * fp = fopen(file_name, "rb");
	if (fp == NULL) {
		fprintf(stderr, "couldn't open file %s\n", file_name);
		exit(-1);
	}

	*labels = (unsigned char*) malloc(10000);
	*images = (unsigned char*) malloc(10000 * IMAGE_SIZE);
	if (*labels == NULL or *images == NULL) {
		fprintf(stderr, "couldn't initialize image arrays\n");
		exit(-1);
	}

	for (int l = 0; l < 10000; l++) {
		(*labels)[l] = fgetc(fp);
		fread(&(*images)[l * IMAGE_SIZE], IMAGE_SIZE, sizeof(unsigned char), fp);
	}
	fclose(fp);
}

void weights_file_reader(const char* file_name, float** weights, int nb_weights) {
	FILE * fp = fopen(file_name, "rb");
	if (fp == NULL) {
		fprintf(stderr, "couldn't open file %s\n", file_name);
		exit(-1);
	}

	*weights = (float*) malloc(nb_weights * sizeof(float));
	if (*weights == NULL) {
		fprintf(stderr, "couldn't initialize weights array\n");
		exit(-1);
	}

	fread(*weights, nb_weights, sizeof(float), fp);
	fclose(fp);
}

template<class output_t> void cifar10_image_reader(const unsigned char* images, int index, output_t image[32][32][3]) {
	for (int k = 0; k < 3; k++) {
		for (int i = 0; i < 32; i++) {
			for (int j = 0; j < 32; j++) {
				image[i][j][k] = (output_t) images[index * 32 * 32 * 3 + k * 32 * 32 + i * 32 + j];
			}
		}
	}
}

template<int outdepth, int indepth, typename coef_t>
void init_weights(coef_t layer_weights[outdepth][indepth][3][3], float* weights) {
	for (int i = 0; i < outdepth; i++) {
		for (int j = 0; j < indepth; j++) {
			for (int k = 0; k < 3; k++) {
				for (int l = 0; l < 3; l++) {
					float val = weights[l + k * 3 + j * 3 * 3 + i * indepth * 3 * 3];
					layer_weights[i][j][k][l] = val;
				}
			}
		}
	}
}

int main() {
    // Load Benchmark images
    unsigned char* labels;
	unsigned char* images;
    cifar10_file_reader(("../../../../cifar-10-batches-bin/test_batch.bin"), &labels, &images);

	// Load weights
	float* weights;
	weights_file_reader("../../../../weights.bin", &weights, WEIGHTS_SIZE);

    float conv1_weights_ref[4][3][3][3];
    weights_t conv1_weights[4][3][3][3];
    init_weights<4, 3>(conv1_weights_ref, weights);
    init_weights<4, 3>(conv1_weights, weights);

    int errors = 0;
    float image_ref[32][32][3];
    image_t image[32][32][3];
    cifar10_image_reader(images, 0, image_ref);
    cifar10_image_reader(images, 0, image);

    float result_ref[30][30][4];
    image_t result[30][30][4];
    convolution2d_ref<32>(image_ref, result_ref, conv1_weights_ref);
    convolution2d(image, result, conv1_weights);

    for (int j = 0; j < 30; j++) {
      for (int k = 0; k < 30; k++) {
        for (int l = 0; l < 4; l++) {
          float ref = result_ref[j][k][l];
          float test = result[j][k][l];
          if ((fabs(ref - test) / ref) > 0.25) {
            fprintf(stderr, "Error at: [%i][%i][%i], expected: %f, got: %f\n",
                    j, k, l, ref, test);
            errors++;
          }
        }
      }
    }

    if (errors) {
        printf("%i pixels are too far from reference design.\n", errors);
        return EXIT_FAILURE;
    }

    printf("test PASSED.\n");
    return EXIT_SUCCESS;
}
