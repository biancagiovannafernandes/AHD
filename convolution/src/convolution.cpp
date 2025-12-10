#include "convolution.hpp"

void convolution2d(const image_t image[32][32][3], image_t result[30][30][4],
                   const weights_t weights[4][3][3][3]) {
  convolution2d_optim<32>(image, result, weights);
}
