clc, clear all
fsim=40000;
Rp=3;%origginal en Rp=3 y Rs10
Rs=10;
Wp=2*4000/fsim;%ver la pendiente de la grafica
Ws=2*3000/fsim;
%tecnicas de diseño
[N, Wn] = buttord(Wp,Ws,Rp,Rs);
[b, a]=butter(N,Wn,'High');
%chevichevI
%[N, Wn] = cheb1ord(Wp,Ws,Rp,Rs);
%[b, a]=cheby1(N,Rp,Wn,'High');
%chevichev2
%[N, Wn] = cheb2ord(Wp,Ws,Rp,Rs);
%[b, a]=cheby2(N,Rp,Wn,'High');
%eliptico
%[N, Wn] = ellipord(Wp,Ws,Rp,Rs);
%[b, a]=ellip(N,Rp,Rs,Wn,'High');
%muestreo=0.1;
%tf(b,a,muestreo,'variable','z^-1')
f0=0;
paso=1;
ff=10000;
f=f0:paso:ff;
H=freqz(b,a,f,fsim);
plot(f,abs(H),'linewidth',2);
title('pasaaltos');
xlabel('f');
ylabel('A');
grid on;