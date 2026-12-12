dosya = "matlab 3.csv";

opts = detectImportOptions(dosya, "FileType", "text", ...
    "CommentStyle", "#", "Delimiter", ",");

opts.VariableNamesLine = 10;
opts.DataLines = [11, Inf];

tbl = readtable(dosya, opts);
tbl.Properties.VariableNames
t = tbl.x_Time_s_; 
h = tbl.Altitude_m_; 
[max_h,idx_h] = max(h);
t_apogee = t(idx_h)
figure ;
plot(t,h,"LineWidth",1.5)
grid on;
xlabel("Time (zaman)"),ylabel("Altitude (irtifa)")
hold on
plot(t_apogee, max_h,"ro", "LineWidth",2)
t_inis = t(end) - t_apogee
title("Rocket Flight Altitude")
v = diff(h) ./ diff(t);
t_v = t(1:end-1);
figure;
plot(t_v, v, "LineWidth", 1.5);
grid on;
xlabel("Time (zaman)");
ylabel("Vertical Velocity (m/s)");
title("Rocket Vertical Velocity");

