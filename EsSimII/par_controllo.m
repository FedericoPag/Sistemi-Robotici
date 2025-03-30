% calcolo dei guadagni dei controllori: 
% KP1 e KD1 per il giunto 1, KP2 e KD2 per il giunto 2
% ATTENZIONE: lanciare il file solo dopo aver eseguito par_2R!

s=tf('s');
T1=(Ia+Mb2*(L1^2+Lc2^2))/f1;
K1=Gv*Kb/f1;
G1=K1/(s*(1+T1*s)); % fdt del giunto 1
T2=Ic/f2;
K2=Gv*Ke/f2;
G2=K2/(s*(1+T2*s)); % fdt del giunto 2

disp('Controllore giunto 1:');

flag_poli1=input('Per imporre poli reali digitare 0; per imporre poli complessi coniugati digitare 1: ');

if flag_poli1==0
    pa1=input('Primo polo per il giunto 1: ');
    pb1=input('Secondo polo per il giunto 1: ');
    KP1=pa1*pb1*T1/K1
    KD1=-((pa1+pb1)*T1+1)/K1
    
elseif flag_poli1==1
    wn1=input('Pulsazione naturale dei poli per il giunto 1: ');
    zeta1=input('Fattore di smorzamento dei poli per il giunto 1: ');
    KP1=T1/K1*wn1^2
    KD1=(2*zeta1*wn1*T1-1)/K1
        
else
    disp('Errore! Rilanciare il file e digitare 0 o 1 per la scelta dei poli');
    
end

disp('Controllore giunto 2:');

flag_poli2=input('Per imporre poli reali digitare 0; per imporre poli complessi coniugati digitare 1: ');

if flag_poli2==0
    pa2=input('Primo polo per il giunto 2: ');
    pb2=input('Secondo polo per il giunto 2: ');
    KP2=pa2*pb2*T2/K2
    KD2=-((pa2+pb2)*T2+1)/K2
    disp('Eseguire la simulazione con Simulink')

elseif flag_poli2==1
    wn2=input('Pulsazione naturale dei poli per il giunto 2: ');
    zeta2=input('Fattore di smorzamento dei poli per il giunto 2: ');
    KP2=T2/K2*wn2^2
    KD2=(2*zeta2*wn2*T2-1)/K2
    disp('Eseguire la simulazione con Simulink');
    
else
    disp('Errore! Rilanciare il file e digitare 0 o 1 per la scelta dei poli');
    
end