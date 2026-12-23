# The longest tune in every scale

Write a tune using only the notes of some scale, following one rule:

> No three notes evenly spaced in time may be evenly spaced in pitch.

So C–D–E is banned, whether the notes are next to each other or ten beats apart, and so is the same note three times. Octaves are ignored: pitches live on the 12-hour clock, and `a, b, c` is evenly spaced when `a + c = 2b (mod 12)`.

Van der Waerden's theorem says every such tune must end. So each scale has a longest one. This project looks for all of them, and proves the answers in [Lean](https://lean-lang.org).

Transposing a scale, or multiplying its pitches by 5, 7 or 11, doesn't change the answer. That leaves 157 types of scale. The table lists one of each, so a familiar scale may appear in disguise: the pentatonic scale is `C C# D D# E`, and the major scale is `C C# D D# E F F#`.

## Results

<!-- table -->
**38 of 157 scale types solved.** `=` means nothing longer exists; `≥` is the longest found so far.

| Scale | Notes | Longest tune | Lean theorem |
|---|---|---|---|
| C | 1 | = 2 | [yes](Tunes/Results/S0.lean) |
| C C# | 2 | = 8 | [yes](Tunes/Results/S0_1.lean) |
| C D | 2 | = 8 | [yes](Tunes/Results/S0_2.lean) |
| C D# | 2 | = 8 | [yes](Tunes/Results/S0_3.lean) |
| C E | 2 | = 8 | [yes](Tunes/Results/S0_4.lean) |
| C F# | 2 | = 4 | [yes](Tunes/Results/S0_6.lean) |
| C C# D | 3 | = 22 | [yes](Tunes/Results/S0_1_2.lean) |
| C C# D# | 3 | = 26 | [yes](Tunes/Results/S0_1_3.lean) |
| C C# E | 3 | = 26 | [yes](Tunes/Results/S0_1_4.lean) |
| C C# F | 3 | = 26 | [yes](Tunes/Results/S0_1_5.lean) |
| C C# F# | 3 | = 18 | [yes](Tunes/Results/S0_1_6.lean) |
| C D E | 3 | = 22 | [yes](Tunes/Results/S0_2_4.lean) |
| C D F# | 3 | = 18 | [yes](Tunes/Results/S0_2_6.lean) |
| C D# F# | 3 | = 17 | [yes](Tunes/Results/S0_3_6.lean) |
| C E G# | 3 | = 8 | [yes](Tunes/Results/S0_4_8.lean) |
| C C# D D# | 4 | = 39 | [yes](Tunes/Results/S0_1_2_3.lean) |
| C C# D E | 4 | = 39 | [yes](Tunes/Results/S0_1_2_4.lean) |
| C C# D F | 4 | = 52 |  |
| C C# D F# | 4 | = 38 | [yes](Tunes/Results/S0_1_2_6.lean) |
| C C# D G | 4 | = 30 | [yes](Tunes/Results/S0_1_2_7.lean) |
| C C# D# E | 4 | ≥ 75 |  |
| C C# D# F | 4 | = 52 |  |
| C C# D# F# | 4 | = 40 | [yes](Tunes/Results/S0_1_3_6.lean) |
| C C# D# G | 4 | = 50 |  |
| C C# D# A | 4 | = 40 | [yes](Tunes/Results/S0_1_3_9.lean) |
| C C# D# A# | 4 | ≥ 75 |  |
| C C# E F | 4 | ≥ 75 |  |
| C C# E G | 4 | = 40 | [yes](Tunes/Results/S0_1_4_7.lean) |
| C C# E G# | 4 | = 30 | [yes](Tunes/Results/S0_1_4_8.lean) |
| C C# E A | 4 | ≥ 75 |  |
| C C# F F# | 4 | = 50 |  |
| C C# F# G | 4 | = 29 | [yes](Tunes/Results/S0_1_6_7.lean) |
| C D E F# | 4 | = 31 | [yes](Tunes/Results/S0_2_4_6.lean) |
| C D E G# | 4 | = 22 | [yes](Tunes/Results/S0_2_4_8.lean) |
| C D F# G# | 4 | = 29 | [yes](Tunes/Results/S0_2_6_8.lean) |
| C D# F# A | 4 | = 17 | [yes](Tunes/Results/S0_3_6_9.lean) |
| C C# D D# E | 5 | ≥ 75 |  |
| C C# D D# F | 5 | ≥ 75 |  |
| C C# D D# F# | 5 | ≥ 54 |  |
| C C# D D# G | 5 | ≥ 55 |  |
| C C# D E F | 5 | ≥ 76 |  |
| C C# D E F# | 5 | ≥ 56 |  |
| C C# D E G | 5 | ≥ 46 |  |
| C C# D E G# | 5 | = 50 |  |
| C C# D E A | 5 | ≥ 75 |  |
| C C# D E A# | 5 | ≥ 49 |  |
| C C# D F F# | 5 | ≥ 78 |  |
| C C# D F G# | 5 | ≥ 75 |  |
| C C# D F A | 5 | ≥ 75 |  |
| C C# D F# G | 5 | ≥ 51 |  |
| C C# D F# G# | 5 | ≥ 50 |  |
| C C# D# E F# | 5 | ≥ 76 |  |
| C C# D# E G | 5 | ≥ 76 |  |
| C C# D# F F# | 5 | ≥ 68 |  |
| C C# D# F A | 5 | = 52 |  |
| C C# D# F# G | 5 | ≥ 57 |  |
| C C# D# F# A | 5 | = 43 |  |
| C C# D# G A | 5 | ≥ 56 |  |
| C C# E F G# | 5 | ≥ 75 |  |
| C C# E G G# | 5 | = 50 |  |
| C D E F# G# | 5 | = 34 | [yes](Tunes/Results/S0_2_4_6_8.lean) |
| C C# D D# E F | 6 | ≥ 79 |  |
| C C# D D# E F# | 6 | ≥ 79 |  |
| C C# D D# E G | 6 | ≥ 77 |  |
| C C# D D# E G# | 6 | ≥ 75 |  |
| C C# D D# F F# | 6 | ≥ 84 |  |
| C C# D D# F G | 6 | ≥ 75 |  |
| C C# D D# F G# | 6 | ≥ 79 |  |
| C C# D D# F A | 6 | ≥ 79 |  |
| C C# D D# F A# | 6 | ≥ 75 |  |
| C C# D D# F# G | 6 | ≥ 78 |  |
| C C# D D# F# G# | 6 | ≥ 64 |  |
| C C# D D# F# A | 6 | ≥ 75 |  |
| C C# D D# G G# | 6 | ≥ 82 |  |
| C C# D E F F# | 6 | ≥ 86 |  |
| C C# D E F G# | 6 | ≥ 79 |  |
| C C# D E F A | 6 | ≥ 78 |  |
| C C# D E F A# | 6 | ≥ 83 |  |
| C C# D E F# G | 6 | ≥ 68 |  |
| C C# D E F# G# | 6 | ≥ 60 |  |
| C C# D E F# A# | 6 | ≥ 66 |  |
| C C# D E G G# | 6 | ≥ 58 |  |
| C C# D E G A# | 6 | ≥ 51 |  |
| C C# D E G# A | 6 | ≥ 80 |  |
| C C# D F F# G# | 6 | ≥ 88 |  |
| C C# D F F# A | 6 | ≥ 81 |  |
| C C# D F# G G# | 6 | ≥ 64 |  |
| C C# D# E F# G | 6 | ≥ 90 |  |
| C C# D# E F# A | 6 | ≥ 88 |  |
| C C# D# E F# A# | 6 | ≥ 88 |  |
| C C# D# E G A | 6 | ≥ 92 |  |
| C C# D# F F# A | 6 | ≥ 68 |  |
| C C# D# F# G A | 6 | ≥ 60 |  |
| C C# E F G# A | 6 | ≥ 78 |  |
| C D E F# G# A# | 6 | = 36 |  |
| C C# D D# E F F# | 7 | ≥ 87 |  |
| C C# D D# E F G | 7 | ≥ 83 |  |
| C C# D D# E F G# | 7 | ≥ 82 |  |
| C C# D D# E F# G | 7 | ≥ 93 |  |
| C C# D D# E F# G# | 7 | ≥ 80 |  |
| C C# D D# E F# A | 7 | ≥ 88 |  |
| C C# D D# E F# A# | 7 | ≥ 94 |  |
| C C# D D# E G G# | 7 | ≥ 82 |  |
| C C# D D# E G A | 7 | ≥ 92 |  |
| C C# D D# F F# G | 7 | ≥ 86 |  |
| C C# D D# F F# G# | 7 | ≥ 91 |  |
| C C# D D# F F# A | 7 | ≥ 88 |  |
| C C# D D# F F# A# | 7 | ≥ 87 |  |
| C C# D D# F G# A | 7 | ≥ 90 |  |
| C C# D D# F# G G# | 7 | ≥ 88 |  |
| C C# D D# F# G A | 7 | ≥ 88 |  |
| C C# D E F F# G# | 7 | ≥ 88 |  |
| C C# D E F F# A | 7 | ≥ 90 |  |
| C C# D E F G# A | 7 | ≥ 81 |  |
| C C# D E F G# A# | 7 | ≥ 92 |  |
| C C# D E F# G G# | 7 | ≥ 72 |  |
| C C# D E F# G A# | 7 | ≥ 78 |  |
| C C# D E F# G# A# | 7 | ≥ 66 |  |
| C C# D F F# G# A | 7 | ≥ 94 |  |
| C C# D# E F# G A | 7 | ≥ 94 |  |
| C C# D D# E F F# G | 8 | ≥ 93 |  |
| C C# D D# E F F# G# | 8 | ≥ 94 |  |
| C C# D D# E F F# A | 8 | ≥ 90 |  |
| C C# D D# E F G G# | 8 | ≥ 93 |  |
| C C# D D# E F G A | 8 | ≥ 92 |  |
| C C# D D# E F G A# | 8 | ≥ 88 |  |
| C C# D D# E F G# A | 8 | ≥ 91 |  |
| C C# D D# E F# G G# | 8 | ≥ 93 |  |
| C C# D D# E F# G A | 8 | ≥ 98 |  |
| C C# D D# E F# G A# | 8 | ≥ 95 |  |
| C C# D D# E F# G# A | 8 | ≥ 88 |  |
| C C# D D# E F# G# A# | 8 | ≥ 94 |  |
| C C# D D# E G G# A | 8 | ≥ 94 |  |
| C C# D D# F F# G G# | 8 | ≥ 91 |  |
| C C# D D# F F# G# A | 8 | ≥ 94 |  |
| C C# D D# F F# A A# | 8 | ≥ 88 |  |
| C C# D D# F# G G# A | 8 | ≥ 88 |  |
| C C# D E F F# G# A | 8 | ≥ 94 |  |
| C C# D E F F# G# A# | 8 | ≥ 92 |  |
| C C# D E F# G G# A# | 8 | ≥ 78 |  |
| C C# D# E F# G A A# | 8 | ≥ 94 |  |
| C C# D D# E F F# G G# | 9 | ≥ 94 |  |
| C C# D D# E F F# G A | 9 | ≥ 102 |  |
| C C# D D# E F F# G# A | 9 | ≥ 95 |  |
| C C# D D# E F F# G# A# | 9 | ≥ 94 |  |
| C C# D D# E F G G# A | 9 | ≥ 94 |  |
| C C# D D# E F# G G# A | 9 | ≥ 98 |  |
| C C# D D# E F# G G# A# | 9 | ≥ 96 |  |
| C C# D D# E F# G A A# | 9 | ≥ 100 |  |
| C C# D E F F# G# A A# | 9 | ≥ 94 |  |
| C C# D D# E F F# G G# A | 10 | ≥ 102 |  |
| C C# D D# E F F# G G# A# | 10 | ≥ 102 |  |
| C C# D D# E F F# G A A# | 10 | ≥ 102 |  |
| C C# D D# E F F# G# A A# | 10 | ≥ 96 |  |
| C C# D D# E F# G G# A A# | 10 | ≥ 100 |  |
| C C# D D# E F F# G G# A A# | 11 | ≥ 102 |  |
| C C# D D# E F F# G G# A A# B | 12 | ≥ 102 |  |
<!-- end -->

## How it works

1. `search.py` looks for longer and longer tunes with a SAT solver ([CaDiCaL](https://github.com/arminbiere/cadical), which ships with Lean), until the solver says one more note is impossible. Every tune is checked directly against the rule.
2. `certify.py` makes the solver write down *why* it is impossible, and generates a Lean theorem for each solved scale.
3. `Tunes/Basic.lean` states the rule and proves, once for all scales, that such a certificate really does settle the question. It uses the verified certificate checker in Lean's standard library.

A theorem looks like this. It says the longest tune on a diminished seventh chord has exactly 17 notes:

```lean
theorem S0_3_6_9 : IsLongest [0, 3, 6, 9] 17
```

**What you are trusting.** The theorems use `native_decide`, so they rely on Lean's compiler as well as its kernel. A scale marked `=` without a theorem rests on the SAT solver alone.

## Check it yourself

You need [elan](https://github.com/leanprover/elan) and Python 3. Certificates can reach 100 MB each, so they are regenerated rather than stored here:

```sh
lake build Tunes.Basic
CADICAL="$(lean --print-prefix)/bin/cadical"
python3 certify.py results/best.json --cadical "$CADICAL"
lake build
```

To search for longer tunes:

```sh
python3 search.py --cadical "$CADICAL" --start results/best.json --stages 60 --lanes 4
```

## Prior work

- Y.-H. Au, A. Robertson and J. Shallit, [Van der Waerden's Theorem and Avoidability in Words](https://arxiv.org/abs/0812.2466). Section 5 gives the case where every note of a k-note octave is allowed, for k = 2 to 7. They count the steps between notes, so their lengths are one less than the lengths here.
- If a scale has no three evenly spaced notes at all, the rule only bans repeats, and the answer is one less than a classical van der Waerden number: 8 for two notes, 26 for three.

I haven't found the scale-by-scale version elsewhere, but the search was brief. If you know of it, please open an issue.

## License

[MIT](LICENSE)
