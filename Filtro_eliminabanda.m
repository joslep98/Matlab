clc, clear all
fsim=40000;
Rp=3;
Rs=10;
Wp=(2.*[4000 7000])/fsim;
Ws=(2.*[3000 8000])/fsim;

%[N,Wn]=buttord(Wp,Ws,Rp,Rs);
%[b,a]=butter(N,Wn,'stop');

%Chivechev I
%[N,Wn]=cheb1ord(Wp,Ws,Rp,Rs);
%[b,a]=cheby1(N,Rp,Wn,'stop');

%Chivechev II
%[N,Wn]=cheb2ord(Wp,Ws,Rp,Rs);
%[b,a]=cheby2(N,Rp,Wn,'stop');

%Elíptico
[N,Wn]=ellipord(Wp,Ws,Rp,Rs);
[b,a]=ellip(N,Rp,Rs,Wn,'stop');

f=0:1:10000;
H=freqz(b,a,f,fsim);

plot(f,abs(H),'LineWidth',2);
title('Filtro pasabanda');
xlabel('Frecuencia');
ylabel('Amplitud');