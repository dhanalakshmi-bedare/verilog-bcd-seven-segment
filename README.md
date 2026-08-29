# Verilog BCD to Seven-Segment Decoder

Maps digits 0–9 to `{a,b,c,d,e,f,g}` (active-high). Invalid BCD blanks the display.

```powershell
iverilog -o sim bcd_to_seven_seg.v tb_bcd_to_seven_seg.v
vvp sim
```
