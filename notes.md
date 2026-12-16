# References:

- [Teonactl - OQL source](https://github.com/teonactl/oql/)
- [Mastering the Mix - Mixing and Mastering Using LUFS](https://www.masteringthemix.com/blogs/learn/mixing-and-mastering-using-lufs)

### Distortion
- [David Yeh - Doctoral Thesis](https://ccrma.stanford.edu/~dtyeh/papers/DavidYehThesissinglesided.pdf)
- [David Yeh - Tutorial](https://ccrma.stanford.edu/~dtyeh/papers/wdftutorial.pdf)
- [Wayne Stegall - Transfer Curve Shape and Distortion](http://waynestegall.com/audio/transcurvedist.htm)
- [Ivan Cohen - 50 Shades of Distortion](https://www.youtube.com/watch?v=oIChUOV_0w4)

### Filtering and EQ
- [Alfred Fettweis - Wave Digital Filters](https://ia600108.us.archive.org/view_archive.php?archive=/24/items/wikipedia-scholarly-sources-corpus/10.1109%252FMS.2011.87.zip&file=10.1109%252Fproc.1986.13458.pdf)
- [W3Consortium - Biquad EQ Cookbook](https://www.w3.org/TR/audio-eq-cookbook/)

### Flanging, Phasing, and Chorus
- [DSPRelated - Flanging](https://www.dsprelated.com/freebooks/pasp/Flanging.html)

### Dynamic Compression
- [Momchil Atanasov - Implementing a Dynamic Compressor](https://dev.to/mokiat/implementing-a-dynamic-compressor-4ekd)
- [Greg Simmons - Understanding Compression 2](https://www.audiotechnology.com/tutorials/understanding-compression-2)

# Thoughts

- Repitch, flanging, and chorus are all actually cases of the same phenomenon-
	resampling. Taking a digitised signal and changing the playback rate.
	Repitch might not *require* resampling, though, as frequency domain 
	modifications may be a feasible approach. Cheap fft needed.
- Phasing is a special case of flanging; can be set through parameterisation.
- Normalisation requires windowing of an audio stream, and it must be done 
	strategically to avoid discontinuities between windows (i.e. pops and 
	clicks as the gain level changes for each window of samples). Options 
	include a gain parameter that takes time to adjust to changes, clever 
	windowing strategies, or circular buffering to allow overlapping windows 
	and interpolation.
- Compression is a very deep field. To begin with, there is the distortion 
	of a wave caused by selective attenuation of a signal beyond an amplitude 
	limit; this can change the harmonic content of a wave, in a destructive
	fashion as different frequencies and biases from wave interactions become 
	flat lines if the compressor does not work on overall gain attenuation 
	with attack and release rather than a flat attenuation. This is the main
	difference between a compressor and a distortion effect plugin- the 
	compressor is in some way attenuating the overall gain based on some 
	measure of the energy in the signal (for example, the root-mean-square of 
	some window of samples), whereas the distortion couples the transfer 
	function directly to the amplitude of the signal. A compressor may still 
	have a similar 'knee-shaped' transfer function to a distortion module
	(illustrated below), but it is coupled to an energy differential, not the 
	direct value of energy in the signal.
###### Illustration of a transfer function for compression or distortion
```
|               ×
|   | |    ×
|     ×
|   × |
|  ×
| × | |
|×_______________
    ^^^
    knee
```
