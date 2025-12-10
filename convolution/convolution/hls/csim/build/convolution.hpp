#ifndef __CONVOLUTION_H__
#define __CONVOLUTION_H__

#include <ap_fixed.h>

typedef ap_fixed<32,16> image_t;
typedef ap_fixed<32,16> weights_t;


void convolution2d(const image_t image[32][32][3], image_t result[30][30][4],
                   const weights_t weights[4][3][3][3]);

template <int height, int width, int indepth, int outdepth, typename data_t,
          typename coef_t>
void convolution2d_ref(const data_t input_layer[height][width][indepth],
                       data_t output_layer[height - 2][width - 2][outdepth],
                       const coef_t weights[outdepth][indepth][3][3]) {
// Iterate over the lines
loop_output_line:
  for (int i = 0; i < height - 2; i++) {
  // Iterate over the columns
  loop_output_column:
    for (int j = 0; j < width - 2; j++) {
    // Iterate over the output layer depth
    loop_output_depth:
      for (int k = 0; k < outdepth; k++) {
      // Doing the actual convolution
      loop_kernel_line:
        for (int ii = 0; ii < 3; ii++) {
        loop_kernel_column:
          for (int jj = 0; jj < 3; jj++) {
          // Iterate over the input layer depth
          loop_input_depth:
            for (int l = 0; l < indepth; l++) {
              data_t input = input_layer[i + ii][j + jj][l];
              coef_t coef = weights[k][l][ii][jj];
              output_layer[i][j][k] += input * coef;
            }
          }
        }
      }
    }
  }
}

template <int height, int width, int indepth, int outdepth, typename data_t,
          typename coef_t>
void convolution2d_optim(const data_t input_layer[height][width][indepth],
                         data_t output_layer[height - 2][width - 2][outdepth],
                         const coef_t weights[outdepth][indepth][3][3]) {

// Iterate over the lines
loop_output_line:
  for (int i = 0; i < height - 2; i++) {
  // Iterate over the columns
  loop_output_column:
    for (int j = 0; j < width - 2; j++) {
    // Iterate over the output layer depth
    loop_output_depth:
      for (int k = 0; k < outdepth; k++) {
      data_t acc=0;
      // Doing the actual convolution
      loop_kernel_line:
        for (int ii = 0; ii < 3; ii++) {
        loop_kernel_column:
          for (int jj = 0; jj < 3; jj++) {
          // Iterate over the input layer depth
#pragma HLS PIPELINE II=1
#pragma HLS LOOP_FLATTEN
          loop_input_depth:
            for (int l = 0; l < indepth; l++) {
#pragma HLS UNROLL factor=3
              data_t input = input_layer[i + ii][j + jj][l];
              data_t coef = weights[k][l][ii][jj];
              acc += (data_t) (input * coef);
            }
          }
        }
      output_layer[i][j][k] = acc;
      }
    }
  }
}

#endif //__CONVOLUTION_H__
