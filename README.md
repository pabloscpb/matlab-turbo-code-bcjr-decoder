Turbo Encoder & Iterative BCJR/MAP Decoder (MATLAB)

Implements a parallel concatenated turbo code encoder and iterative BCJR/MAP decoding pipeline over a noisy channel in MATLAB:
- Turbo encoding & interleaving: Encodes binary input sequences through RSC constituent encoders (trellis) and an interleaver to generate systematic and parity streams.
- Branch & partial metrics: Computes branch transition metrics (gamma) and parity-only partial metrics (gamma_par) from channel L-values and extrinsic information.
- Iterative BCJR decoding: Propagates forward/backward normalized trellis metrics and exchanges interleaved/deinterleaved extrinsic LLR information across decoding iterations to estimate transmitted bits.

Notes and dependencies:
- Built in MATLAB (ensure trellis matrix T is defined prior to building Tbp in turbo_decoder.m).
