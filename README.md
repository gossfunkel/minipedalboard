A simple set of basic audio effects, written in and for the Miniaudio library.

## Current progress:
### Ready for testing:
- Distortion
### Faulty, under construction:
- Flanger
- Compressor
- Normaliser
### Yet to begin:
- Repitch
- Chorus

This project is made with the intention of plugging into the Panda3D game 
engine. The specification is to match the existing interface to the FMOD Ex
audio library provided within Panda3D; this is the reasoning behind the 
selection of effects in this toolbox, and the parameters thereof.


Written in the C programming language for portability, performance, and 
pleasure. I have not knowingly used an LLM or similar generative tools for any 
part of this project.

See 'notes.md' for references and further reading on the implementation and 
theory of the audio effects.