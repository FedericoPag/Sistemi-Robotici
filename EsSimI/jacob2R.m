function J = jacob2R(q,L1,L2)

% Uso: J = jacob2R(q,L1,L2)
%
% costruisce la matrice Jacobiana J (2x2) del robot IMI
% a partire dai valori delle coordinate giunto q (in radianti)
%         e dalle lunghezze dei bracci L1 L2

q12 = q(1)+q(2);
J(1,1) = -L1*sin(q(1))-L2*sin(q12);
J(1,2) = -L2*sin(q12);
J(2,1) =  L1*cos(q(1))+L2*cos(q12);
J(2,2) =  L2*cos(q12);


