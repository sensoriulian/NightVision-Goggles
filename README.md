# NightVision-Goggles

Ochelari DIY night vision printabili 3D: cameră Caddx Infra V2, ecran auto de 4.3" sau 5", lentilă Fresnel. Model parametric OpenSCAD și STL-uri pentru Bambu Lab P1S.

![Ochelarii văzuți din față](imagini/fata_122x69.png)

> **Stadiu:** model verificat în simulare (piesele nu se ating între ele la nicio distanță a ecranului), dar încă neprintat. Măsoară panoul și lentila înainte să printezi tot setul.

## Cum arată

| Dinspre ochi | Desfăcut |
|---|---|
| ![Vedere dinspre ochi](imagini/dinspre_ochi.png) | ![Vedere cu piesele desfăcute](imagini/desfacut.png) |

Camera filmează, AI Box prelucrează imaginea și o trimite analog (CVBS) direct la ecran. Lentila Fresnel ajută ochiul să vadă clar ecranul de aproape. Nu are microcontroler și nici cameră termică.

## Ce cumperi

Prețuri văzute pe 28 decembrie 2026.

| Piesă | De unde | Preț | De știut |
|---|---|---|---|
| Ecran 5" Peiying PY0109 | [ITGalaxy](https://www.itgalaxy.ro/monitoare-auto/peiying/monitor-auto-5-inch-477324/) | 138,99 lei | 12–24 V, 480×272, 2 intrări video |
| **sau** ecran 4.3" OD430 | [Eurostoc](https://eurostoc.ro/monitor-lcd-4-3-inch-pentru-camera-marsarier-universal-2-intrari-video-od430.html) | 117 lei | doar 12 V, 2 intrări video |
| Cameră Caddx Infra V2 + AI Box | [AliExpress](https://www.aliexpress.com/item/1005009331530347.html) | 536,66 lei | alege varianta **V2**, nu prima Infra |
| Lentilă Fresnel 122×69 mm, focală 120 mm | [AliExpress, căutare](https://www.aliexpress.com/w/wholesale-mini-fresnel-lens.html) | variabil | confirmă focala cu vânzătorul |
| Suport 3×18650 în serie, cu fire | [Letcon](https://letcon.ro/suport-pentru-3-acumulatori-18650-in-serie-cu-fire) | 4,90 lei | vezi mai jos 3S sau 4S |

Mai ai nevoie de acumulatori 18650, BMS, siguranță de 2 A, întrerupător rocker KCD11 (10×15 mm), bandă elastică de 25–30 mm, burete de ~10 mm, inserturi și șuruburi.

**Ce baterie:**
- **PY0109 (5"):** cere minimum 12 V, iar un 3S scade spre 9 V și ecranul se poate stinge. Mai sigur e **4S** cu suport și BMS de 4S. Camera acceptă 9–24 V.
- **OD430 (4.3"):** e dat doar pentru 12 V. Folosește **3S** sau un stabilizator de 12 V. Nu îl lega direct la 4S.

## Ce STL-uri printezi

Alege folderul după lentilă:

| Folder | Corpul, lățime × înălțime | |
|---|---|---|
| [`stl/lentila_122x69`](stl/lentila_122x69) | 138,6 × 85,6 mm | mai mic, **recomandat** |
| [`stl/lentila_121x87`](stl/lentila_121x87) | 137,6 × 103,6 mm | pentru lentila mai înaltă |

Nu amesteca piese din cele două foldere. Ambele merg cu orice ecran: din `rama_ecran_5` și `rama_ecran_4.3` printezi doar una.

| Piesă | Rol | Material | Umplere |
|---|---|---|---|
| `masca` | contur pentru față și nas | PLA mat sau PETG negru | 15% |
| `tunel` | corpul, șinele lentilei, urechile pentru bandă | PLA mat sau PETG negru | 25% |
| `rama_lentila`, `inel_lentila` | țin lentila | PLA mat sau PETG negru | 25% |
| `manson` | glisează și reglează distanța ecranului | PLA mat sau PETG negru | 25% |
| `rama_ecran_5` / `rama_ecran_4.3` | ține panoul LCD gol, fără carcasa lui | PLA mat sau PETG negru | 25% |
| `cleme` | prind panoul (4 bucăți) | PLA sau PETG | 25% |
| `capac_spate` | închide electronica | PLA mat sau PETG negru | 25% |
| `suport_camera` | cameră și AI Box, care se încălzește | **PETG sau ASA** | 25% |

**Setări:** strat 0,2 mm, 4 pereți, **fără suporturi**. Piesele sunt deja așezate plat.

![Tunelul în timpul printării](imagini/printare_tunel.png)

## Potrivirea pe ecranul tău

Locașul e calculat pentru panoul **scos din carcasă**. Cotele din model sunt de catalog:

| Ecran | Lățime | Înălțime | Grosime |
|---|---|---|---|
| 5" | 120,7 mm | 75,8 mm | 4,3 mm |
| 4.3" | 105,5 mm | 67,2 mm | 4,1 mm |

1. Măsori cu șublerul panoul și lentila.
2. Deschizi `ochelari_nv.scad` în [OpenSCAD](https://openscad.org/downloads.html). F5 arată ansamblul.
3. Schimbi cifrele în secțiunile **2** (ecran) și **3** (lentilă). Fișierul pornește cu lentila de 121×87; pentru cea mică pui `lentila_latime = 122` și `lentila_inaltime = 69`.
4. Alegi piesa, apeși F6, apoi F7 ca să salvezi STL-ul.
5. Printezi întâi `rama_ecran` și `rama_lentila`, ca probă.

## Șuruburi

| Ce | Câte | Unde |
|---|---|---|
| Inserturi M3 la cald, max. 5,5 mm lungime, gaură de 4 mm | 32 | toate îmbinările |
| M3×6 | 12 | 8 mască–tunel, 4 cleme |
| M3×6 cap înecat | 2 | blocarea lentilei |
| M3×8 | 6 | capacul spate |
| M3×10 | 12 | 6 manson–ramă ecran, 4 suport cameră, 2 blocarea distanței |
| M2×6 | 6 | 4 AI Box, 2 cameră; verifică întâi adâncimea filetului |

## Montaj

1. Pui lentila și inelul în `rama_lentila`. Fixezi inelul cu silicon, **nu cu superglue**, pentru că vaporii albesc plasticul.
2. Bagi rama în tunel pe șine, cu lentila spre ochi, și o blochezi din lateral cu cele 2 șuruburi cu cap înecat.
3. Prinzi masca de tunel și lipești buretele pe margine și lângă nas.
4. Pui panoul LCD în `rama_ecran`, cu fața spre fereastră, și îl prinzi cu clemele.
5. Montezi întrerupătorul și cablul în lateral, cu un colier pe cablu.
6. Prinzi camera și AI Box pe suport, suportul pe capac și treci firele prin fanta ascunsă.
7. Pui mansonul peste tunel și strângi ușor cele 2 șuruburi de sus.
8. Miști ecranul între 90 și 135 mm de ochi până e clar, apoi strângi.

## Cablaj

```mermaid
flowchart LR
  B["Baterie +"] --> F["Siguranță 2 A"] --> S["Întrerupător"]
  S --> M["Monitor: +"]
  S --> C["AI Box: POWER 9–24 V"]
  G["Baterie −"] --> MG["Monitor: GND"]
  G --> CG["AI Box: GND"]
  V["AI Box: CVBS"] --> MV["Monitor: miezul mufei RCA"]
```

Verifică polaritatea cu multimetrul înainte să conectezi camera.

## Limite

- Camera are unghi foarte larg (131,6°), așa că obiectele par mai departe decât sunt. Testează ochelarii pe loc, într-un spațiu cunoscut, și **nu conduce cu ei**.
- În întuneric total, fără nicio lumină, camera nu are ce amplifica.
- Focala lentilei contează: la 120 mm, sub ~90 mm distanță ochi–ecran imaginea nu se mai focalizează. De obicei, o lupă A4 de citit are focala mult mai mare și nu se potrivește.
- Ochelarii VR de telefon au câte o lentilă pentru fiecare ochi, deci cu o singură imagine pe ecran vezi dublu.

## Licență

Vezi [LICENSE](LICENSE).
