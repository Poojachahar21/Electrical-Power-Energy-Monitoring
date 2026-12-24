R = input('Enter resistance in ohms: ');
L = input('Enter inductance in Henry: ');
C = input('Enter capacitance in Farad: ');
Vm = input('enter max voltage');
f = input('frequency');
XL= 2*pi*f*L;
XC = 1/(2*pi*f*C);
fprintf('reactance of inductor : %.2f\n',XL );
fprintf('reactance of capacitor : %.2f\n',XC );
Z = sqrt(R^2 + (XL-XC )^2);
Vrms = Vm/sqrt(2);
Irms = Vrms/Z;
phase = atan((XL-XC)/R);
Im =Vm/Z;
XL_values = 2*pi*frequency*L;
XC_values = 1./(2*pi*frequency*C);

Z_values = sqrt(R^2 + (XL_values-XC_values).^2);

I_values = (Vm/sqrt(2))./Z_values;


fr =1/(2*pi*sqrt(L*C));


t = 0:0.001:0.1;
voltage = Vm*sin(2*pi*f*t);
current = Im*sin(2*pi*f*t - phase);
subplot(2 ,1 ,1);
plot(t,voltage ,'r-')
title(' voltage sinewave')
xlabel('Time(seconds)')
ylabel('Volatge(V)')
grid on
subplot(2 ,1 ,2);
plot(t,current ,'b-')
title('current sinewave')
xlabel('Time(seconds)')
ylabel('current(A)')
grid on
figure 

frequency  = 1:1:200;
plot(frequency ,I_values, 'b-')
hold on
xline(fr ,'r--' , 'resonace')
title('Current vs Frequency')
xlabel('Frequency(Hz)')
ylabel('Current(A)')
legend('RMS Current','Resonant Frequency')
grid on
hold off
if abs(XL-XC)<0.000001
    disp('The circuit is resonant')

elseif XL>XC
    disp('the circuit is inductive')
else
    disp('the circuit is capacitive')
end 
P = Irms^2*R;
S = Vrms*Irms;
PF = cos(phase);

fprintf('\n--- POWER ANALYSIS ---\n');
fprintf('Real Power = %.2f W\n',P);
fprintf('Apparent Power = %.2f VA\n',S);
fprintf('Power Factor = %.3f\n',PF);