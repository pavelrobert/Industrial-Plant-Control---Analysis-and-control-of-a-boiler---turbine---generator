clear; clc;
%% Initial Data
m = 3; n = 10;
PGnom = 147 + 5 * (m+n); % puterea grupului nominal
Pabvnom = 112 + (n-m); % presiunea aburului viu
thermicConsump = 2395 - 2*(m+n); % consumul specific
i2 = 785 + (n+m); % entalpia aburului viu
i1 = 30;

%% Thermic Part
PCCH4 = 8.5;
qcnom = thermicConsump * PGnom / PCCH4;
thetaabvnom = 530;
O2 = 0.05; % 5%
Pabvtnom = 1.1 * Pabvnom;
thetaabsinom = 480;
alpha = 1.1;
a = 1.09; b = 0.25;
qcombnom = qcnom;
qaernom = qcombnom * alpha * (a * PCCH4/1000 + b);
dpFnom = -2;
qganom = qaernom + qcnom;
qabvnom = (thermicConsump * PGnom) / (i2 - i1);
qapanom = qabvnom;
Snom = 1e-8;
qijnom = 1e-2 * qabvnom;
qpjnom = 1e-3 * qabvnom;

%% Electrical Part
powerFact = 0.825;
SGnom = PGnom / powerFact;
QGnom = sqrt(SGnom^2 - PGnom^2);
UGnom = 20; 
UEnom = 400;
PEnom = 0.0025 * PGnom;
PPCnom = 0.01 * PEnom * 1e3;
iEnom = PEnom / UEnom * 1e3;
UPCnom = 270;
TEE = 0.1;
TE = 0.5;
TG = 4;
iPcnom = PPCnom / UPCnom * 1e3;

%% Computation of TFs
k11 = Pabvnom / qcnom;
Tm11 = 600;
T11 = 6000;
H11 = tf(k11, [T11 1], 'iodelay', Tm11)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
k12 = O2 / qcnom * 1e2;
Tm12 = 10;
T12 = 60;
H12 = tf(k12, [T12 1], 'iodelay', Tm12)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
k15 = Pabvtnom / qcnom; 
Tm15 = 540;
T15 = 5400;
H15 = tf(k15, [T15 1], 'iodelay', Tm15)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
k16 = qabvnom / qcnom;
Tm16 = 720;
T16 = 7200;
H16 = tf(k16, [T16 1], 'iodelay', Tm16)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
k17 = thetaabsinom / qcnom;
Tm17 = 600;
T17 = 6000;
H17 = tf(k17, [T17 1], 'iodelay', Tm17)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
k18 = thetaabvnom / qcnom;
Tm18 = 720;
T18 = 7200;
H18 = tf(k18, [T18 1], 'iodelay', Tm18)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
k21 = Pabvnom / qaernom;
Tm21 = 600;
T21 = 6000;
H21 = tf(k21, [T21 1], 'iodelay', Tm21)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
k22 = O2 / qaernom * 1e2;
Tm22 = 10;
T22 = 60;
H22 = tf(k22, [T22 1], 'iodelay', Tm22)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
k23 = dpFnom / qaernom;
Tm23 = 10;
T23 = 5;
H23 = tf(k23, [T23 1], 'iodelay', Tm23)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
k25 = Pabvtnom / qaernom;
Tm25 = 540;
T25 = 5400;
H25 = tf(k25, [T25 1], 'iodelay', Tm25)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
k26 = qabvnom / qaernom;
Tm26 = 720;
T26 = 7200;
H26 = tf(k26, [T26 1], 'iodelay', Tm26)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
k27 = thetaabsinom / qaernom;
Tm27 = 600;
T27 = 6000;
H27 = tf(k27, [T27 1], 'iodelay', Tm27)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
k28 = thetaabvnom / qaernom;
Tm28 = 720;
T28 = 7200;
H28 = tf(k28, [T28 1], 'iodelay', Tm28)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
k33 = dpFnom / qganom;
Tm33 = 5;
T33 = 10;
H33 = tf(k33, [T33 1], 'iodelay', Tm33)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
hnom = 0.1;
k44 = hnom / qapanom;
Tm44 = 20;
T44 = 20;
H44 = tf(k44, [T44 1], 'iodelay', Tm44)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
k46 = qabvnom / qapanom;
Tm46 = 720;
T46 = 7200;
H46 = tf(k46, [T46 1], 'iodelay', Tm46)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
k49 = Snom / qapanom * 1e8;
Tm49 = 3600;
T49 = 36000;
H49 = tf(k49, [T49 1], 'iodelay', Tm49)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
dthetaabsinom = 100;
k57 = - dthetaabsinom / qijnom;
Tm57 = 10;
T57 = 10;
H57 = tf(k57, [T57 1], 'iodelay', Tm57)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
k69 = - Snom / qpjnom * 1e8;
Tm69 = 60;
T69 = 60;
H69 = tf(k69, [T69 1], 'iodelay', Tm69)

%% Regulation of live steam pressure
kE12 = qcnom / 0.8;
TE12 = 1;
HE12 = tf(kE12, [TE12 1])

kM12 = 8 / qcnom * 1e3;
Tsigma12 = 0.01;
kEX12 = 1;
HR12 = zpk(tf([TE12 1], [2*Tsigma12 0]))

T11 = 6000;
Tm11 = 600;
kcpi11 = 8 / Pabvnom;
VR11 = T11 / Tm11 * 0.8;
Ti11 = 3 * Tm11;
%Hr11 = tf([14400 1], [1800 0])

%% Adjusting the regulator in the live steam flow regulation loop
kCip43 = 0.1;

kE43 = qapanom / 0.8;
TE43 = 1;
HE43 = tf(kE43, [TE43 1])

kM43 = 8 / qapanom;
kM41 = kM43;
Tm46 = 720;
T46 = 7200;
k46 = 1;

HExt431 = kCip43 * HE43 * kM43
HExt43 = HExt431 * tf(1, [0.01 1])
HR43 = tf(1, conv([2*0.01 0], [0.01 1]) / HExt43)

%% Regulation of frequency and active power
kSMH = 0.01;
TiSMH = 20;
HSMH = minreal(zpk(tf([0.2 1], [20 0])))

kV = qabvnom / 0.1;

TTG = 10;
kTG = PGnom / qabvnom;
HTG = minreal(tf(kTG, [TTG 1]))

kP = 10 / PGnom;
kf = 0.2;
%% pagina 41
S = -0.4 / PGnom;

HEx1 = zpk(HSMH * kV * HTG)
Hd = HEx1 * kP
HEx = Hd * tf(1, [0.01 1])
HRP = minreal(tf(1, conv([2*0.01 0], [0.01 1])) / HEx)

kS = 1 / 0.02 / PGnom / S;

%% Regulation of voltage and active power
iGnom = SGnom / sqrt(3) / UGnom * 1e3;
PGnom = SGnom * powerFact;
QGnom = sqrt(SGnom^2 - PGnom^2);
PEnom = 0.0025 * PGnom;
iEnom = PEnom / UEnom * 1e6;

iPcnom = PPCnom / UPCnom * 1e3;

kEE = UEnom / UPCnom;
HEE = tf(kEE, [TEE 1])

kE = iEnom / UEnom;
HE = tf(kE, [TE 1])

kEG = UGnom / iEnom * 1e3;
kG = iGnom / UGnom / 1e3;
HG = tf(kG, [TG 1])

kUG = 10 / UGnom;
kiG = 0.5 / iGnom;
UiEr = 10;
kiE = UiEr / iEnom;
kUE = 10 / UEnom;
kccg = 45;
Hpex = minreal(kccg * HEE * kUE)
HExA = minreal(Hpex * tf(1, [0.01 1]))
HRUE = minreal(minreal(tf(1, conv([0.02 0], [0.01 1])) / HExA))

H1 = minreal(zpk(HRUE * kccg * HEE / (1 + HRUE * kccg * HEE * kUE)))

Hppex = minreal(H1 * HE * kiE)
HexB = minreal(zpk(Hppex * tf(1, [0.01 1])))
HRIE = minreal(tf(1, [2*0.01^2 2*0.01 0]) / HexB);

H2 = minreal(zpk(HRIE * H1 * HE / (1 + HRIE * H1 * HE * kiE)))

Hreaction = minreal(kUG - kiG * HG)
Hdirect = minreal(H2 * kEG)
Hex = minreal(Hreaction * Hdirect * tf(1, [0.01 1]))
HRUG = minreal(tf(1, [2*0.01^2 2*0.01 0]) / Hex)