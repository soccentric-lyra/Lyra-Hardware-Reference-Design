# Lyra rev-A Thermal Design

Rated-load dissipation inside the enclosure (EE 6.2): logic 8.0 W, field 4.1 W,
relay contacts 1.6 W = 13.7 W; typical 4.6 W; +50 C derated 10.6 W.

Enclosure conductance: outer area 0.0367 m2, h = 9.5 W/m2K -> 0.35 W/K sealed.
Vent chimney term: 0.0146 * dT^1.5 W (A_eff 307 mm2, H 0.094 m, Cd 0.6).
Solving 0.35 dT + 0.0146 dT^1.5 = P:
- rated 13.7 W: dT = 31.7 K, internal air 71.7 C at +40 C;
- derated 10.6 W at +50 C: dT = 25.0 K, internal air 75.0 C;
- typical 4.6 W: dT = 11.5 K.

Rating: -25..+50 C ambient; full rated load to +40 C; total DO and relay
current derated linearly to 50 % at +50 C; vertical on a horizontal rail with
>= 30 mm free space above and below.

Prototype test: chamber +40 C full rated load and +50 C derated, thermocouples
on MAX14912, MCU, 5 V buck, relays and internal air; pass = internal air <= 75 C
and every part >= 5 K below its datasheet limit.
