voltage = [ 100 60 500 367 567 ];
current = [7 8 4 6 3 ];
disp(voltage)
disp(current)
power =  voltage.*current;
disp(power)
resistance =  voltage./current;
disp(resistance)
total = sum(power);
count = length(power);
avgpower = total/count;
disp(avgpower)
highpower = power > 1500;
    disp(highpower)
total1 = sum(highpower);
disp(total1)
t = 1:1:5;
signal = power(t);
plot (t ,signal, 'b -')
title('Power Consumption')
xlabel('Reading number')
ylabel('Power in watts');
grid on
yline(1500 , 'r --')
readingnumbers = 1:5;
highreadings = readingnumbers(highpower);
disp(highreadings)
legend('powerconsumption','1500 thresold')
[value , index] = max(power);
disp(value)
disp(index)
[value , index] = min(power);
disp(value)
disp(index)
maxpower =  max(power);
minpower =  min(power);
diff = maxpower - minpower;
disp(diff)
for i = 1:5
    if(power(i)>2000)
        disp(['power:', num2str(power(i)),'high'])
    elseif( power(i)<2000 &&power(i)>1000)
    disp(['power:',num2str(power(i)) ,'medium'])
    else
      
        disp(['power:',num2str(power(i)),'low'])
    end
end
time = 1;
energy = power*time;
disp(energy)
totalenergy = sum(energy);
disp(totalenergy)
te = totalenergy/(1000);
disp(te)
disp('===== ELECTRICAL MONITORING REPORT =====')

disp(['Average Power: ', num2str(avgpower), ' W'])

disp(['Maximum Power: ', num2str(maxpower), ' W'])

disp(['Minimum Power: ', num2str(minpower), ' W'])

disp(['High Power Readings: ', num2str(total1)])

disp(['Total Energy: ', num2str(te), ' kWh'])

disp('========================================')