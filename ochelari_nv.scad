// =====================================================================
//  OCHELARI DIY NIGHT VISION (box goggles) - model parametric
//  Ecran auto 4.3" sau 5"  |  lentila Fresnel  |  Caddx Infra V2
//  Imprimanta: Bambu Lab P1S. Toate piesele se printeaza plat, fara suporti.
//  Toate cotele sunt in mm.
//
//  CUM EXPORTI: alegi "piesa" si "ecran" mai jos -> F6 -> F7 (STL).
//  Piesele deja apar in pozitia de printare. "ansamblu" e doar pentru privit.
// =====================================================================

/* [1. Ce exportez] */
piesa = "ansamblu"; // [ansamblu, masca, tunel, manson, rama_lentila, inel_lentila, rama_ecran, cleme, capac_spate, suport_camera]
ecran = "5";        // [5, 4.3]

/* [2. ECRAN - masoara cu sublerul panoul LCD gol si schimba AICI] */
// --- panou 5 inch ---
lcd5_latime    = 120.7;
lcd5_inaltime  = 75.8;
lcd5_grosime   = 4.3;
// --- panou 4.3 inch ---
lcd43_latime   = 105.5;
lcd43_inaltime = 67.2;
lcd43_grosime  = 4.1;
// Zona care lumineaza (fereastra). Muta fereastra daca nu e centrata pe panou.
activ5_latime    = 110.9;  activ5_inaltime  = 64.8;
activ43_latime   = 95.1;   activ43_inaltime = 53.9;
fereastra_margine = 1.5;   // cat e fereastra mai mare decat zona activa, pe fiecare parte
fereastra_dx = 0;          // decalaj stanga/dreapta
fereastra_dy = 0;          // decalaj sus/jos
spatiu_placa = 15;         // loc in spatele panoului pentru placa driver si mufe

/* [3. LENTILA FRESNEL - masoara si aici] */
lentila_latime   = 121;
lentila_inaltime = 87;     // pune 69 pentru lentila 122x69 (ochelari mai mici)
lentila_grosime  = 2;

/* [4. DISTANTE fata de OCHI] */
ochi_masca      = 12;      // ochi -> fata de plastic a mastii, la mijloc (burete inclus)
lentila_ochi    = 27;      // pozitia cea mai apropiata a lentilei
lentila_cursa   = 12;      // cat poate aluneca lentila spre ecran
ecran_min       = 90;      // ochi -> ecran, minim
ecran_max       = 135;     // ochi -> ecran, maxim

/* [5. FATA] */
raza_fata   = 115;         // curbura fetei (mai mic = mai curbat)
margine     = 11;          // latimea marginii pentru burete
nas_latime  = 40;

/* [6. BANDA ELASTICA] */
banda_latime = 32;         // fanta pentru banda de 25-30
banda_grosime = 4.5;

/* [7. CADDX INFRA V2] */
cam_latime   = 20.5;
cam_ax_spate = 8.3;        // din poza: de la spatele camerei la gaura M2 laterala
cam_inclinare = 0;         // doar pentru vizualizare
aibox_latura = 34;
aibox_gauri  = 25;
aibox_inaltime = 13.2;

/* [8. INTRERUPATOR SI CABLU] */
sw_lungime = 13.5;         // decupaj pentru rocker mic KCD11 (10x15)
sw_latime  = 8.7;
cablu_d    = 6;

/* [9. SURUBURI SI TOLERANTE] */
insert_d   = 4.0;          // gaura pentru insert M3 (vezi fisa insertului tau)
insert_l   = 5.5;
m3 = 3.4;
m2 = 2.4;
joc = 0.4;                 // joc pe fiecare parte intre piesele care aluneca
perete = 1.6;              // 4 linii de 0.4: usor, dar opac
perete_tunel = 2.4;

/* [Ascuns] */
$fn = 40;
e = 0.01;

// ------------------------- calcule (nu modifica) ----------------------
is5   = (ecran == "5");
lcd_w = is5 ? lcd5_latime   : lcd43_latime;
lcd_h = is5 ? lcd5_inaltime : lcd43_inaltime;
lcd_t = is5 ? lcd5_grosime  : lcd43_grosime;
act_w = is5 ? activ5_latime   : activ43_latime;
act_h = is5 ? activ5_inaltime : activ43_inaltime;

// rama lentilei
rl_perete = 3.2;
lw = lentila_latime + 0.6;   lh = lentila_inaltime + 0.6;
rl_w = lw + 2*rl_perete;     rl_h = lh + 2*rl_perete;
inel_t  = 2;
rl_buz  = inel_t + lentila_grosime + 0.3; // adancimea locasului
rl_L    = rl_buz + 11;                    // lungimea totala a ramei
rl_surub = rl_buz + 7;                    // surubul de blocare, fata de capatul dinspre ochi

// tunel (interior ti, exterior to)
ti_w = rl_w + 2*joc;  ti_h = rl_h + 2*joc;  ti_r = 3;
to_w = ti_w + 2*perete_tunel;  to_h = ti_h + 2*perete_tunel;  to_r = ti_r + perete_tunel;
// manson (glisant peste tunel)
mi_w = to_w + 2*joc;  mi_h = to_h + 2*joc;  mi_r = to_r + joc;
mo_w = mi_w + 2*perete; mo_h = mi_h + 2*perete; mo_r = mi_r + perete;

z_imb   = ochi_masca + 6;       // planul de imbinare masca / tunel
fl_t    = 5;                    // grosimea flansei tunelului
z_fl    = z_imb + fl_t;
placa_t = 3;                    // peretele cu fereastra, in fata ecranului
z_tun   = ecran_min - placa_t - 1.5;  // capatul tunelului
man_L   = ecran_min - placa_t - z_fl - 1; // lungimea mansonului
rl_z    = lentila_ochi - inel_t - lentila_grosime/2 ;     // capatul ramei dinspre ochi, pozitia minima
suprapunere = z_tun - (ecran_max - placa_t - man_L);

bz_h  = lcd_t + spatiu_placa;   // adancimea utila in spatele ferestrei
cap_t = 2.5;                    // grosimea capacului

// urechile cu suruburi intre manson / rama ecran / capac
ur = [ for (s=[-1,1], y=[-34,34]) [s*(mo_w/2+4.2), y], [0, mo_h/2+4.2], [0, -mo_h/2-4.2] ];
// suruburile masca - tunel
sm = concat([for (sx=[-1,1], y=[-36,36]) [sx*(ti_w/2+7), y]],
            [for (sx=[-1,1], sy=[-1,1]) [sx*46, sy*(ti_h/2+7)]]);
tel_x = 46;                     // suruburile de blocare a mansonului (sus)
tel_d = 7;                      // distanta lor de la capatul mansonului

cam_piv = 15;                   // axul camerei deasupra placii suportului
ai_y    = 32;                   // centrul AI Box, deasupra camerei
ai_dist = 7;                    // aer sub AI Box
sc_g = [[-25,-13],[25,-13],[-25,45],[25,45]]; // suruburile suportului
cam_dy = min(0, mi_h/2 - 50.5);  // la corpul mic, suportul coboara putin ca sa incapa

echo(str(">> ECRAN ", ecran, " inch  | corp ", mo_w, " x ", mo_h, " mm"));
echo(str(">> ochi-ecran ", ecran_min, "-", ecran_max, " mm, suprapunere minima manson ", suprapunere, " mm"));
echo(str(">> lentila-ecran ", ecran_min-lentila_ochi, "-", ecran_max-lentila_ochi, " mm"));
assert(suprapunere >= 12, "Cursa prea mare: micsoreaza ecran_max sau mareste ecran_min.");
assert(lcd_w + 1 < mi_w && lcd_h + 1 < mi_h, "Panoul LCD nu incape in rama. Mareste lentila sau verifica cotele.");
assert(lentila_ochi >= z_imb + 4, "Lentila ajunge in masca. Mareste lentila_ochi.");

// ------------------------- forme ajutatoare ---------------------------
module rr(w,h,r) { offset(r) square([w-2*r, h-2*r], center=true); }
module tub(w1,h1,r1,w2,h2,r2,L) { linear_extrude(convexity=8,height=L) difference(){ rr(w1,h1,r1); rr(w2,h2,r2);} }
module ureche2d(p) {
    hull() { translate(p) circle(5);
        translate([p[0] - sign(p[0])*(abs(p[0])>1?6:0), p[1] - (abs(p[0])>1?0:sign(p[1])*6)]) square([10,10],center=true); }
}
module urechi2d() { difference(){ for (p=ur) ureche2d(p); rr(mi_w,mi_h,mi_r);} }

// ------------------------- 1. MASCA (fata) ----------------------------
module masca() {
    difference() {
        translate([0,0,-40]) linear_extrude(convexity=8,height=z_imb+40)
            difference(){ rr(ti_w+2*margine, ti_h+2*margine, 14); rr(ti_w,ti_h,ti_r+3); }
        // curbura fetei
        translate([0,0,ochi_masca-raza_fata]) rotate([90,0,0])
            cylinder(r=raza_fata, h=400, center=true, $fn=240);
        // nasul
        translate([0,-ti_h/2-margine/2,-41]) linear_extrude(convexity=8,height=80)
            polygon([[-nas_latime/2-5,-margine],[nas_latime/2+5,-margine],[nas_latime/2-5,margine],[-nas_latime/2+5,margine]]);
        // inserturi M3
        for (p=sm) translate([p[0],p[1],z_imb-insert_l-0.5]) cylinder(d=insert_d,h=10);
    }
}

// ------------------------- 2. TUNEL -----------------------------------
module tunel() {
    difference() {
        union() {
            // flansa + urechile pentru banda
            translate([0,0,z_imb]) linear_extrude(convexity=8,height=fl_t) difference() {
                union() {
                    rr(ti_w+2*margine, ti_h+2*margine, 14);
                    for (s=[-1,1]) translate([s*(ti_w/2+margine),0]) rr(26, banda_latime+14, 5);
                    translate([0,ti_h/2+margine]) rr(banda_latime+14, 26, 5);
                }
                rr(ti_w,ti_h,ti_r);
                for (s=[-1,1]) translate([s*(ti_w/2+margine+6),0]) square([banda_grosime,banda_latime],center=true);
                translate([0,ti_h/2+margine+6]) square([banda_latime,banda_grosime],center=true);
            }
            translate([0,0,z_imb]) tub(to_w,to_h,to_r, ti_w,ti_h,ti_r, z_tun-z_imb);
            // sine de ghidare pentru rama lentilei
            for (s=[-1,1], y=[-26,26]) translate([s*(ti_w/2-0.5), y, (z_imb+z_tun)/2])
                cube([3, 3, z_tun-z_imb], center=true);
        }
        // suruburi spre masca (cap cilindric ingropat)
        for (p=sm) translate([p[0],p[1],0]) { cylinder(d=m3,h=99); translate([0,0,z_fl-3.1]) cylinder(d=6.2,h=20); }
        // fante pentru blocarea lentilei (M3 cap inecat, ramane sub manson)
        for (s=[-1,1]) hull() for (z=[0,lentila_cursa]) translate([s*to_w/2,0,rl_z+rl_surub+z])
            rotate([0,-s*90,0]) { translate([0,0,-e]) cylinder(d=m3,h=perete_tunel+2); }
        for (s=[-1,1]) hull() for (z=[0,lentila_cursa]) translate([s*to_w/2,0,rl_z+rl_surub+z])
            rotate([0,-s*90,0]) translate([0,0,-e]) cylinder(d1=7,d2=m3,h=1.9);
        // canelurile suruburilor de blocare a mansonului (opresc si iesirea completa)
        for (s=[-1,1]) hull() for (z=[ecran_min, ecran_max])
            translate([s*tel_x, to_h/2-1, z-placa_t-man_L+tel_d]) rotate([-90,0,0]) cylinder(d=4,h=5);
        // loc pentru varful nasului (tavan la 45 grade => fara suporti)
        translate([0,-ti_h/2+1,z_imb-e]) rotate([90,0,0]) linear_extrude(convexity=8,height=margine+10)
            polygon([[-18,0],[18,0],[0,18]]);
    }
}

// ------------------------- 3. MANSON GLISANT --------------------------
// z local: 0 = capatul dinspre ecran, creste spre ochi
module manson() {
    zb = man_L - tel_d;
    difference() {
        union() {
            tub(mo_w,mo_h,mo_r, mi_w,mi_h,mi_r, man_L);
            linear_extrude(convexity=8,height=6) urechi2d();
            for (s=[-1,1]) hull() {
                translate([s*tel_x, mo_h/2-0.5, zb]) rotate([-90,0,0]) cylinder(d=10,h=insert_l+0.5-perete+0.5);
                translate([s*tel_x-5, mo_h/2-1, zb-14]) cube([10,0.6,16]);
            }
        }
        for (p=ur) translate([p[0],p[1],-1]) cylinder(d=m3,h=20);
        for (s=[-1,1]) translate([s*tel_x, mi_h/2-1, zb]) rotate([-90,0,0]) cylinder(d=insert_d,h=30);
    }
}

// ------------------------- 4. RAMA LENTILEI + INEL --------------------
// z local: 0 = capatul dinspre ochi
module rama_lentila() {
    difference() {
        linear_extrude(convexity=8,height=rl_L) rr(rl_w,rl_h,ti_r-joc);
        translate([0,0,-e]) linear_extrude(convexity=8,height=rl_buz+e) rr(lw,lh,0.6);       // locas lentila
        translate([0,0,-1]) linear_extrude(convexity=8,height=rl_L+2) rr(lw-5,lh-5,1.5);     // deschidere
        hull() {                                                          // tesitura 45 grade
            translate([0,0,rl_buz+1.5]) linear_extrude(convexity=8,height=e) rr(lw-5,lh-5,1.5);
            translate([0,0,rl_buz+4]) linear_extrude(convexity=8,height=20) rr(lw,lh,1.5);
        }
        for (s=[-1,1], y=[-26,26]) translate([s*rl_w/2,y,0]) cube([3.8+0.2,3.8,99],center=true); // canale sine
    }
    // blocurile cu insert M3
    for (s=[-1,1]) difference() {
        translate([s*(rl_w/2-3.75-0.2),0,rl_buz+6]) cube([7.5,14,10],center=true);
        translate([s*(rl_w/2+1),0,rl_surub]) rotate([0,-s*90,0]) cylinder(d=insert_d,h=20);
    }
}
module inel_lentila() {
    linear_extrude(convexity=8,height=inel_t) difference(){ rr(lw-0.3,lh-0.3,0.6); rr(lw-6,lh-6,1.5); }
}

// ------------------------- 5. RAMA ECRAN (4.3 sau 5) ------------------
// z local: 0 = fata LCD-ului, + = spre camera
module rama_ecran() {
    difference() {
        union() {
            translate([0,0,-placa_t]) linear_extrude(convexity=8,height=placa_t) rr(mo_w,mo_h,mo_r);
            translate([0,0,-placa_t]) linear_extrude(convexity=8,height=placa_t+bz_h) { difference(){ rr(mo_w,mo_h,mo_r); rr(mi_w,mi_h,mi_r);} urechi2d(); }
            // colturi care centreaza panoul
            linear_extrude(convexity=8,height=lcd_t) intersection() {
                difference(){ square([lcd_w+0.7+3.2, lcd_h+0.7+3.2],center=true); square([lcd_w+0.7,lcd_h+0.7],center=true); }
                for (sx=[-1,1],sy=[-1,1]) translate([sx*lcd_w/2,sy*lcd_h/2]) square(16,center=true);
            }
            // stalpi pentru cleme
            for (sx=[-1,1],sy=[-1,1]) translate([sx*(lcd_w/2+4),sy*lcd_h*0.33,-1]) cylinder(d=7,h=lcd_t+1);
        }
        // fereastra, tesita ca sa nu umbreasca
        hull() {
            translate([fereastra_dx,fereastra_dy,1]) linear_extrude(convexity=8,height=e) square([act_w+2*fereastra_margine,act_h+2*fereastra_margine],center=true);
            translate([fereastra_dx,fereastra_dy,-placa_t-e]) linear_extrude(convexity=8,height=e) square([act_w+2*fereastra_margine+4,act_h+2*fereastra_margine+4],center=true);
        }
        for (sx=[-1,1],sy=[-1,1]) translate([sx*(lcd_w/2+4),sy*lcd_h*0.33,-1.8]) cylinder(d=insert_d,h=30);
        // inserturi M3 la ambele capete ale urechilor
        for (p=ur) { translate([p[0],p[1],-placa_t-e]) cylinder(d=insert_d,h=insert_l+1);
                     translate([p[0],p[1],bz_h-insert_l-1]) cylinder(d=insert_d,h=20); }
        // intrerupator + cablu alimentare (partea dreapta)
        translate([mo_w/2-perete/2, 11, lcd_t+8.5]) cube([perete+4, sw_lungime, sw_latime],center=true);
        translate([mo_w/2-perete/2, -12, lcd_t+8.5]) rotate([0,90,0]) cylinder(d=cablu_d,h=perete+4,center=true);
        // gauri pentru colierul care tine cablul
        for (s=[-1,1]) translate([mo_w/2-perete/2, -12+s*5.5, lcd_t+8.5]) cube([perete+4,1.8,4],center=true);
    }
}
module clema() {
    difference(){ translate([-4,-4.5,0]) cube([14,9,2.5]); translate([0,0,-1]) cylinder(d=m3,h=9); }
}

// ------------------------- 6. CAPAC SPATE -----------------------------
// z local: 0 = fata exterioara, + = spre interior
module capac_spate() {
    difference() {
        union() {
            linear_extrude(convexity=8,height=cap_t) { rr(mo_w,mo_h,mo_r); urechi2d(); }
            linear_extrude(convexity=8,height=cap_t+2) difference(){ rr(mi_w-0.6,mi_h-0.6,mi_r-0.3); rr(mi_w-4,mi_h-4,mi_r-2); }
            for (p=sc_g) translate([p[0],p[1]+cam_dy,0]) cylinder(d=8.5,h=cap_t+insert_l);
        }
        for (p=ur) translate([p[0],p[1],-1]) cylinder(d=m3,h=20);
        for (p=sc_g) translate([p[0],p[1]+cam_dy,-1]) { cylinder(d=m3,h=30); translate([0,0,cap_t+1]) cylinder(d=insert_d,h=30); }
        // trecerea ascunsa a firelor (sub suportul camerei)
        translate([-22.5,22+cam_dy,-1]) linear_extrude(convexity=8,height=20) rr(8,16,2);
        // aerisire pentru placa ecranului
        for (s=[-1,1], i=[0:4]) translate([s*(44+i*4.2),-28,-1]) linear_extrude(convexity=8,height=20) rr(2,24,0.9);
    }
}

// ------------------------- 7. SUPORT CAMERA + AI BOX (PETG/ASA) -------
// z local: 0 = lipit de capac, + = inainte
module suport_camera() {
    a = cam_latime/2+0.25;
    difference() {
        union() {
            translate([0,16,0]) linear_extrude(convexity=8,height=3) rr(60,68,5);
            // furca pentru camera
            for (s=[-1,1]) translate([s*(a+1.6),0,0]) {
                rotate([90,0,90]) translate([0,0,-1.6]) linear_extrude(convexity=8,height=3.2) hull(){ translate([-9,0]) square([18,1]); translate([0,cam_piv]) circle(4); }
                // nervura laterala
                translate([s*1.6,1,0]) rotate([90,0,0]) linear_extrude(convexity=8,height=2.4) polygon([[0,0],[s*6,0],[s*6,3],[0,cam_piv-5]]);
            }
            // distantiere AI Box
            for (sx=[-1,1],sy=[-1,1]) translate([sx*aibox_gauri/2,ai_y+sy*aibox_gauri/2,0]) cylinder(d1=8,d2=6,h=3+ai_dist);
        }
        for (s=[-1,1]) translate([0,0,cam_piv]) rotate([0,90,0]) cylinder(d=m2,h=60,center=true);
        // suruburi M2 din spate, cap ingropat; raman 3 mm de plastic
        for (sx=[-1,1],sy=[-1,1]) translate([sx*aibox_gauri/2,ai_y+sy*aibox_gauri/2,-1]) { cylinder(d=m2,h=30); cylinder(d=4.4,h=1+ai_dist); }
        // gauri M3 spre capac
        for (p=sc_g) translate([p[0],p[1],-1]) cylinder(d=m3,h=20);
        // decupaj + fante de racire sub AI Box
        translate([0,ai_y,-1]) linear_extrude(convexity=8,height=9) rr(16,26,2);
        // canal fire
        translate([-22.5,22,-1]) linear_extrude(convexity=8,height=9) rr(7,14,2);
        for (i=[0:3]) translate([22.5,17+i*5,-1]) linear_extrude(convexity=8,height=9) rr(9,2.4,1.1);
    }
}

// ------------------------- piese ajutatoare pentru privit -------------
module camera_fantoma() {
    translate([0,0,cam_piv]) rotate([cam_inclinare,0,0]) translate([0,0,-cam_ax_spate]) {
        linear_extrude(convexity=8,height=13) square(cam_latime,center=true); cylinder(d=15,h=26.9); }
}
module aibox_fantoma() { translate([0,ai_y,3+ai_dist]) linear_extrude(convexity=8,height=aibox_inaltime-3) rr(34,34,2); }

module ansamblu(S = 112, exp = 0) {
    x = exp;
    color("#333") translate([0,0,-x]) masca();
    color("#555") tunel();
    color("#c33") translate([0,0,rl_z+x*1.6]) { rama_lentila(); }
    color("#9cf",0.5) translate([0,0,rl_z+inel_t+x*1.6]) linear_extrude(convexity=8,height=lentila_grosime) square([lentila_latime,lentila_inaltime],center=true);
    color("#e88") translate([0,0,rl_z+x*1.2]) inel_lentila();
    color("#777") translate([0,0,S-placa_t+x*4]) mirror([0,0,1]) manson();
    color("#444") translate([0,0,S+x*5]) rama_ecran();
    color("#5af") translate([0,0,S+x*5+x*0.6]) linear_extrude(convexity=8,height=lcd_t) square([lcd_w,lcd_h],center=true);
    color("#666") translate([0,0,S+bz_h+cap_t+x*6.5]) mirror([0,0,1]) capac_spate();
    translate([0,cam_dy,S+bz_h+cap_t+x*7.5]) { color("#e80") suport_camera(); color("#111"){ camera_fantoma(); aibox_fantoma(); } }
}

// ------------------------- selectie -----------------------------------
explodat = 0;
S_vedere = 112;
if (piesa=="ansamblu")      ansamblu(S_vedere, explodat);
if (piesa=="masca")         translate([0,0,z_imb]) mirror([0,0,1]) mirror([1,0,0]) masca();
if (piesa=="tunel")         translate([0,0,-z_imb]) tunel();
if (piesa=="manson")        manson();
if (piesa=="rama_lentila")  translate([0,0,rl_L]) rotate([180,0,0]) rama_lentila();
if (piesa=="inel_lentila")  inel_lentila();
if (piesa=="rama_ecran")    translate([0,0,placa_t]) rama_ecran();
if (piesa=="cleme")         for (i=[0:3]) translate([0,i*13,0]) clema();
if (piesa=="capac_spate")   capac_spate();
if (piesa=="suport_camera") suport_camera();
