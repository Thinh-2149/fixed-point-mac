# Fixed-Point MAC

[Interactive demo](https://thinh-2149.github.io/fixed-point-mac/) · [Verification runs](../../actions)

Two signed 8-bit operands have four fractional bits. The full product is added to a 24-bit accumulator with eight fractional bits. The output quantizes toward zero and saturates to the signed 8-bit range. Reset or clear wins over accumulation. The design uses synchronous active-high reset on the rising clock edge.

## Block diagram

```mermaid
flowchart LR
  A["Signed operands"]
  B["Full-width product"]
  C["24-bit accumulator"]
  D["Quantizer and saturation"]
  A --> B --> C --> D
```

## Signal interface

| Signal | Direction | Behavior |
| --- | --- | --- |
| a, b | Input | Signed operands |
| enable, clear | Input | Accumulate or clear the running sum |
| accumulator | Output | Full-precision running sum |
| result, saturated | Output | Quantized result and clamp flag |

## Verification

Negative accumulation, cancellation, positive saturation, and hold.

The live demo uses an interactive browser model. Its recorded testbench sample table uses the Icarus Verilog VCD. GitHub Actions retains the full VCD, sample JSON, and Yosys synthesis log.

## Reproduce locally

With Icarus Verilog, Yosys and Node.js installed, run the following from this directory.

```sh
iverilog -g2012 -s test -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top circuit; check -assert; stat'
node build.cjs
```

Open `dist/index.html` to see the demo with recorded RTL samples. The checked-in `index.html` also opens offline.
