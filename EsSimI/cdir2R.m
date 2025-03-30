function [p,alfa] = cdir2R(q,L1,L2)

% Uso: [p,alfa] = cdir2R(q,L1,L2)
%
% Cinematica diretta del manipolatore 2R
% costruisce il vettore p(1,:)=x, p(2,:)=y, e l'assetto alfa(:) (in radianti)
% a partire dai valori delle coordinate giunto q(:,:) (in radianti con q1
% sulla prima riga di q e q2 sulla seconda riga)
% e dalle lunghezze dei bracci L1 L2

n=length(q(1,:));
for k=1:n

qr1 = q(1,k);
qr2 = q(2,k);
qr12 = qr1+qr2;

p(1,k) = L1*cos(qr1)+L2*cos(qr12);
p(2,k) = L1*sin(qr1)+L2*sin(qr12);
alfa(k) = q(1,k)+q(2,k);

end

