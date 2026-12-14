clc, clear all
fsim=40000;
Rp=3;
Rs=10;
Wp=2*3000/fsim;
Ws=2*4000/fsim;

%[N, Wn]=buttord(Wp,Ws,Rp,Rs);
%[a, b]=butter(N,Wn);

%Chivechev I
%[N,Wn]=cheb1ord(Wp,Ws,Rp,Rs);
%[b,a]=cheby1(N,Rp,Wn);

%Chivechev II
%[N,Wn]=cheb2ord(Wp,Ws,Rp,Rs);
%[b,a]=cheby2(N,Rp,Wn);

%Elíptico
[N,Wn]=ellipord(Wp,Ws,Rp,Rs);
[b,a]=ellip(N,Rp,Rs,Wn);

f=0:1:10000;
H=freqz(b,a,f,fsim);

plot(f,abs(H),'LineWidth',2);
title('Filtro pasabajos');
xlabel('Frecuencia');
ylabel('Amplitud');