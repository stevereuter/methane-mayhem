
placePipeSound:
    # clear gate so envelope resets
    poke @voice1 + 4, 0   

    # mid-low hollow pitch 4000
    poke @voice1 + 1, 15
    poke @voice1, 160
    # Attack = 0, Decay = 3
    poke @voice1 + 5, 3   
    # Sustain = 0, Release = 2
    poke @voice1 + 6, 2  
    # Triangle
    poke @voice1 + 4, 17  
return

chopTreeSound:
    # clear gate so envelope resets
    poke @voice3 + 4, 0       
    # lower for wood crunch 2600
    poke @voice3 + 1, 10
    poke @voice3, 40
    # Attack = 0, Decay = 5
    poke @voice3 + 5, 5  
    # Sustain = 0, Release = 1
    poke @voice3 + 6, 1  
    # Noise
    poke @voice3 + 4, 129     
return

# requires a shutoff to stop the sound, otherwise it will continue indefinitely
ufoHoverSound:
    # clear gates so envelopes reset cleanly
    poke @voice1 + 4, 0
    poke @voice3 + 4, 0

    # modulator: Voice 3 at a low warble rate 180
    poke @voice3 + 1, 0
    poke @voice3, 180
    # Attack = 0, Decay = 0
    poke @voice3 + 5, 0      
    # Sustain = 15, Release = 0
    poke @voice3 + 6, 240    
    # Triangle (16), Gate off so it stays silent
    poke @voice3 + 4, 16     

    # carrier: Voice 1 at 2500 (9 * 256 + 196 = 2500)
    poke @voice1 + 1, 9
    poke @voice1, 196
    # Attack = 2, Decay = 0
    poke @voice1 + 5, 32
    # Sustain = 10, Release = 4
    poke @voice1 + 6, 164
    # Triangle (16) + Ring Mod (4) + Gate (1) = 21
    poke @voice1 + 4, 21
return

ufoStopSound:
    # clear gate on voice 1 (enters Release phase -> 0) and quiet voice 3
    poke @voice1 + 4, 16
    poke @voice3 + 4, 0
return

cowMooStartSound:
    # clear the pulse-width high byte
    poke @voice2 + 3, 0

    # low vocal pitch 1200 on Voice 2
    poke @voice2 + 1, 4
    poke @voice2, 176

    # filter cutoff: 11-bit value split into low (54293) and high (54294)
    poke @soundOptions, 0
    # cutoff high byte = 25
    poke @soundOptions + 1, 25
    # route Voice 2 to filter (resonance = 0)
    poke @soundOptions + 2, 2
    # Low-Pass (16) + Master Volume (15) = 31
    poke @soundOptions + 3, 31

    # Attack = 10, Decay = 9
    poke @voice2 + 5, 169
    # Sustain = 11, Release = 2
    poke @voice2 + 6, 178
    # Sawtooth
    poke @voice2 + 4, 33
return

cowMooSound:
    poke @voice2 + 1, 3 + c
return

cowMooEndSound:
    # keep sawtooth open to prevent the fast stop
    poke @voice2 + 4, 32
return

dynamiteSound:
    # clear gate so envelope resets
    poke @voice3 + 4, 0

    # very low frequency for deep explosion rumble 700
    poke @voice3 + 1, 2
    poke @voice3, 188

    # Attack = 0, Decay = 11
    poke @voice3 + 5, 11
    # Sustain = 0, Release = 0
    poke @voice3 + 6, 0
    # Noise
    poke @voice3 + 4, 129
return

meteorFallingSound:
    # clear gate so envelope resets
    poke @voice1 + 4, 0

    # bell-like pitch 10500
    poke @voice1 + 1, 41
    poke @voice1, 4

    # Attack = 0, Decay = 0
    poke @voice1 + 5, 0  
    # Sustain = 10, Release = 8
    poke @voice1 + 6, 168  
    # Triangle
    poke @voice1 + 4, 17
return

meteorUpdateSound:
    poke @voice1 + 1, 41 - c
return

meteorEndSound:
    # keep triangle open to prevent the fast stop
    poke @voice1 + 4, 16
return

breakRockSound:
    # clear gate so envelope resets
    poke @voice1 + 4, 0

    # bell-like pitch 10500
    poke @voice1 + 1, 41
    poke @voice1, 4

    # Attack = 0, Decay = 8
    poke @voice1 + 5, 8
    # Sustain = 0, Release = 0
    poke @voice1 + 6, 0
    # Triangle
    poke @voice1 + 4, 17
return

startFireSound:
    # clear gate so envelope resets
    poke @voice3 + 4, 0

    # noise pitch 1800
    poke @voice3 + 1, 7
    poke @voice3, 8

    # Attack = 8, Decay = 8
    poke @voice3 + 5, 136
    # Sustain = 0, Release = 0
    poke @voice3 + 6, 0
    # Noise
    poke @voice3 + 4, 129
return

moveClickSound:
    # clear gate so envelope resets
    poke @voice3 + 4, 0

    # noise pitch 10000
    poke @voice3 + 1, 39
    poke @voice3, 16

    # Attack = 1, Decay = 1
    poke @voice3 + 5, 17
    # Sustain = 0, Release = 0
    poke @voice3 + 6, 0
    # Noise
    poke @voice3 + 4, 129
return

treeStartSound:
    # clear gate so envelope resets
    poke @voice1 + 4, 0
    # start pitch 6560
    poke @voice1 + 1, 25
    poke @voice1, 160
    # Attack = 0, Decay = 0
    poke @voice1 + 5, 0  
    # Sustain = 10, Release = 8
    poke @voice1 + 6, 168  
    # Triangle
    poke @voice1 + 4, 17
return

treeGrowSound:
    poke @voice1 + 1, 25 + c
return

treeEndSound:
    # keep triangle open to prevent the fast stop
    poke @voice1 + 4, 16
return

treeRemoveSound:
    # clear gate so envelope resets
    poke @voice3 + 4, 0

    # very low frequency for deep explosion rumble 700
    poke @voice3 + 1, 1
    poke @voice3, 100

    # Attack = 0, Decay = 11
    poke @voice3 + 5, 38
    # Sustain = 0, Release = 0
    poke @voice3 + 6, 0
    # Noise
    poke @voice3 + 4, 129
return

warningStartSound:
    # clear gate so envelope resets
    poke @voice1 + 4, 0
    poke @voice2 + 4, 0

    # start pitch 4512
    poke @voice1 + 1, 17
    poke @voice1, 160
    # harsh mid-range buzz 3288
    poke @voice2 + 1, 12
    poke @voice2, 216

    # Attack = 0, Decay = 6
    poke @voice1 + 5, 6 
    poke @voice2 + 5, 6
    # Sustain = 10, Release = 8
    poke @voice1 + 6, 168  
    poke @voice2 + 6, 168

    # Sawtooth (32) + Gate (1) = 33
    poke @voice1 + 4, 33
    # Triangle (16) + Gate (1) = 17
    poke @voice2 + 4, 17
return

warningEndSound:
    poke @voice1 + 4, 32
    poke @voice2 + 4, 32
return

levelCompleteSound:
    # clear gates so envelopes reset
    poke @voice1 + 4, 0
    poke @voice2 + 4, 0

    # Voice 1: root C5 ~8500
    poke @voice1 + 1, 33
    poke @voice1, 52
    # Voice 2: pitch value 11724
    poke @voice2 + 1, 45
    poke @voice2, 204
    # Attack = 0, Decay = 10
    poke @voice1 + 5, 10
    # Attack = 0, Decay = 11
    poke @voice2 + 5, 11
    # Sustain = 0, Release = 0
    poke @voice1 + 6, 0
    # Sustain = 0, Release = 0
    poke @voice2 + 6, 0

    # Triangle (16) + Gate (1) = 17
    poke @voice1 + 4, 17
    # Sawtooth (32) + Gate (1) = 33
    poke @voice2 + 4, 33
return

failureSound:
    # clear gate so envelope resets
    poke @voice2 + 4, 0

    # very low rumble pitch 644
    poke @voice2 + 1, 2
    poke @voice2, 132

    # low-pass filter for a dark, heavy tone
    poke @soundOptions, 0
    poke @soundOptions + 1, 20
    poke @soundOptions + 2, 2
    poke @soundOptions + 3, 31

    # Attack = 4 (heavy swell), Decay = 12
    poke @voice2 + 5, 76
    # Sustain = 0, Release = 0
    poke @voice2 + 6, 0
    # Sawtooth (32) + Gate (1) = 33
    poke @voice2 + 4, 33
return
