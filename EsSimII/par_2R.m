% PARAMETRI MANIPOLATORE 2R 
% Eseguire prima di lanciare par_controllo ed iniziare le simulazioni in Simulink del manipolatore 2R

% clear all

Gv=143.2303;     % guadagno da radianti a tensione (Volt)

Kb=19.3;		 % guadagno amplificatore base
Ke=3.12;		 % guadagno amplificatore elbow

Im1=.267;        % Inerzia rotore 1                                    
Ib1=0.334+0.04;  % Momento centrale di inerzia braccio 1 compreso statore             
Im2=0.0075;      % Inerzia rotore 2                                                                   
Ib2=0.063;       % Momento centrale di inerzia braccio 2                               
Mm1=73;          % Massa motore 1                                      
Mb1=9.78;        % Massa braccio 1                                     
Mm2=14;          % Massa motore 2                                      
Mb2=4.45;        % Massa braccio 2                                                     
L1=0.3683;       % Lunghezza braccio 1                                               
L2=0.2413;       % Lunghezza braccio 2                                 
Lc1=0.136;       % Distanza dall' asse di rotazione del CG braccio 1   
Lc2=0.102;       % Distanza dall' asse di rotazione del CG braccio 2   
f1=5.3;          % coefficiente attrito viscoso giunto 1                                     
f2=1.1;          % coefficiente attrito viscoso giunto 2 
Kr1=1;           % fattore di trasformazione del primo motoriduttore (assente)
Kr2=2;           % fattore di trasformazione del secondo motoriduttore (assente)

Ia=Mb1*Lc1^2+Ib1+Kr1^2*Im1+Ib2+Mm2*L1^2+Im2;
Ib=Ib2+Kr2*Im2;
Ic=Mb2*Lc2^2+Ib2+Kr2^2*Im2;

% g=0; 	  % gravità nulla se il manipolatore si muove in un piano orizzontale
g=9.81;  % gravità presente se il manipolatore si muove in un piano verticale

load riferimento1
load riferimento2
trif=rif1(1,:);
tfine=trif(end);
q10=rif1(2,1);
q20=rif2(2,1);

disp('Parametri caricati');
