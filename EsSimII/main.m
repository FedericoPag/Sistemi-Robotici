clear
clc

%% Parametri
par_2R
par_controllo

% Giunto 1: p1 = -30, p2 = -70 (reali)
% Giunto 2: p1 = -40, p2 = -80 (reali)

%% Plot
close all
data = load("test1.mat");
t = data.dati_sim(1,:)';
q1 = data.dati_sim(2,:)';
q1_rif = data.dati_sim(3,:)';
q2 = data.dati_sim(4,:)';
q2_rif = data.dati_sim(5,:)';

figure(1)
plot(t,q1,'r');
grid on, hold on
plot(t,q1_rif,'b');
hold off

figure(2)
plot(t,q2,'r');
grid on, hold on
plot(t,q2_rif,'b');
hold off

%% Traiettoria cartesiana
q = [q1';q2'];
[p, a] = cdir2R(q,L1,L2);

q_rif = [q1_rif';q2_rif'];
[p_rif, a_rif] = cdir2R(q_rif,L1,L2);

figure(3)
plot(p(1,:),p(2,:), 'b');
axis equal
grid on, hold on
plot(p_rif(1,:),p_rif(2,:), 'r');
hold off

