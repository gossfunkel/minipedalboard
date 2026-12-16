#include <stdio.h>
#include "miniaudio.h"

#define SR 48000

// NB "The sample rate is the only configuration property that can be
// 		changed after initialization." -ma header on resampler config
// "The sample rate can be changed dynamically on the fly. You can change this 
// 		with explicit sample rates with `ma_resampler_set_rate()` and also with 
// 		a decimal ratio with `ma_resampler_set_rate_ratio()`. 
// 		The ratio is in/out."
// "Due to the nature of how resampling works, the resampler introduces some 
// 		latency. This can be retrieved in terms of both the input rate and the 
// 		output rate with `ma_resampler_get_input_latency()` and 
// 		`ma_resampler_get_output_latency()`."

int main() {
    // TODO create audio source stream here

    ma_resampler_config config = ma_resampler_config_init(
        ma_format_f32,
        2,
        SR,
        SR,
        ma_resample_algorithm_linear);

    ma_resampler resampler;
    ma_result result = ma_resampler_init(&config, NULL, &resampler);
    if (result != MA_SUCCESS) {
        printf("Error initialising resampler: %d.\n", result);
        return 1;
    }

    // "Sometimes it's useful to know exactly how many input frames will be required to output a specific
	// 	number of frames. You can calculate this with `ma_resampler_get_required_input_frame_count()`.
	// 	Likewise, it's sometimes useful to know exactly how many frames would be output given a certain
	// 	number of input frames. You can do this with `ma_resampler_get_expected_output_frame_count()`."
    ma_uint64 frameCountIn  = 1000;
    ma_uint64 frameCountOut = 2000;
    ma_result result = ma_resampler_process_pcm_frames(&resampler, pFramesIn, &frameCountIn, pFramesOut, &frameCountOut);
    if (result != MA_SUCCESS) {
        printf("Resampler error (processing frames): %d.\n", result);
        return 1;
    }

    //ma_resampler_set_rate();
    //ma_resampler_get_expected_output_frame_count()

    ma_resampler_uninit(&resampler);
    return 0;
}