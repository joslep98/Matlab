clc, clear all

Fs=4000;
figure(1)
t=0:1/Fs:12;
y=[sin(200*pi*t(1:end/2)),...
    sin(800*pi*t(end/2:end))];

Nombre_Archivo='Cancion2.wav';
%Esta instruccion retorna el archivo de audio en forma de vector (y) y la
%frecuencia de muestreo (Fs) con la que fue grabado
[y, Fs]=audioread(Nombre_Archivo);
%sound reproduce el sonido
sound(y,Fs)

L=length(y);
NFFT=2^nextpow2(L);

Y=fft(y,NFFT)/L;

f=(Fs/2)*linspace(0,1,NFFT/2+1);

figure(2)

plot(f,2*abs(Y(1:NFFT/2+1)),'LineWidth',2);
grid on; title('Espectro en frecuencia');
ylabel('Magnitud |Y(f)|'); xlabel('Frecuencia (Hz)');

Rp=5;
Rs=20;
Wp=2*[100 450]/Fs;
Ws=2*[50 500]/Fs;

[N,Wn]=buttord(Wp,Ws,Rp,Rs);
[b,a]=butter(N,Wn);

f0=0;
f_paso=1;
ff=1000;
f=f0:f_paso:ff;
H=freqz(b,a,f,Fs)
figure(3)
plot(f,abs(H),'LineWidth',2);
grid on; title('Filtro pasabanda');
xlabel('Frecuencia (Hz)'); ylabel('Amplitud');

Filtrada=filter(b,a,y);
L=length(Filtrada);
NFFT=2^nextpow2(L);
Y=fft(Filtrada,NFFT)/L;
f=(Fs/2)*linspace(0,1,NFFT/2+1);
figure(4);

plot(f,2*abs(Y(1:NFFT/2+1)),'LineWidth',2);
grid on; title('Espectro en frecuencia');
ylabel('Magnitud |Y(f)|'); xlabel('Frecuencia(Hz)');
figure(5)
plot(t,Filtrada,'LineWidth',2);
grid on;
ylabel('Amplitud');
xlabel('Tiempo(s)')

%plot(t,y,'LineWidth',2);
%grid on; title('Señal original');
%ylabel('Amplitud'); xlabel('Tiempo (s)');