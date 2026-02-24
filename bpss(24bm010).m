clc;
clear;
close all;

%% ----------------------------------------------------
% MATLAB Predictive Modeling of Liver Disease Progression
% Non-ML, Mathematical & Visualization-Based Model
%% ----------------------------------------------------

%% STEP 1: Patient Clinical Data
Age = 45;            % years
Bilirubin = 2.3;     % mg/dL
ALT = 78;            % U/L
AST = 85;            % U/L
Albumin = 3.1;       % g/dL

%% STEP 2: Normal Reference Values
Bilirubin_norm = 1.2;
ALT_norm = 40;
AST_norm = 40;
Albumin_norm = 3.5;

%% STEP 3: Normalization of Parameters
Bilirubin_score = Bilirubin / Bilirubin_norm;
ALT_score = ALT / ALT_norm;
AST_score = AST / AST_norm;
Albumin_score = Albumin_norm / Albumin;  % inverse relationship

%% STEP 4: Liver Risk Index (Weighted Model)
Liver_Risk_Index = ...
    0.30 * Bilirubin_score + ...
    0.25 * ALT_score + ...
    0.25 * AST_score + ...
    0.20 * Albumin_score;

%% STEP 5: Disease Stage Classification
if Liver_Risk_Index < 1
    Stage = "Healthy";
elseif Liver_Risk_Index < 2
    Stage = "Mild Liver Disease";
elseif Liver_Risk_Index < 3
    Stage = "Moderate Liver Disease";
else
    Stage = "Severe Liver Disease";
end

%% STEP 6: Time-Based Disease Progression Prediction
time = 0:1:24;   % months
progression = Liver_Risk_Index * exp(0.05 * time);

%% ----------------------------------------------------
% VISUALIZATION SECTION
%% ----------------------------------------------------

%% GRAPH 1: Biomarker Deviation from Normal (Bar Chart)
parameters = {'Bilirubin','ALT','AST','Albumin'};
values = [Bilirubin_score, ALT_score, AST_score, Albumin_score];

figure;
bar(values);
set(gca,'XTickLabel',parameters);
ylabel('Normalized Score');
title('Deviation of Liver Biomarkers from Normal Levels');
grid on;

annotation('textbox',[0.1 0.01 0.8 0.05],...
    'String','Figure 1: Normalized deviation of liver biomarkers from standard reference values.',...
    'EdgeColor','none','HorizontalAlignment','center');

%% GRAPH 2: Parameter Contribution to Risk Index (Pie Chart)
weights = [0.30*Bilirubin_score, 0.25*ALT_score, ...
           0.25*AST_score, 0.20*Albumin_score];

figure;
pie(weights, parameters);
title('Relative Contribution of Liver Parameters to Risk Index');

annotation('textbox',[0.1 0.01 0.8 0.05],...
    'String','Figure 2: Percentage contribution of each biomarker to the Liver Risk Index.',...
    'EdgeColor','none','HorizontalAlignment','center');

%% GRAPH 3: Liver Disease Progression Over Time
figure;
plot(time, progression, 'LineWidth', 2);
xlabel('Time (Months)');
ylabel('Disease Severity Index');
title('Predicted Progression of Liver Disease Over Time');
grid on;

annotation('textbox',[0.1 0.01 0.8 0.05],...
    'String','Figure 3: Mathematical prediction of liver disease progression over a 24-month period.',...
    'EdgeColor','none','HorizontalAlignment','center');

%% GRAPH 4: Disease Stage Threshold Visualization
figure;
hold on;

yline(1,'--g','Healthy Threshold');
yline(2,'--y','Mild Disease Threshold');
yline(3,'--r','Moderate Disease Threshold');

plot(time, progression, 'b', 'LineWidth', 2);

xlabel('Time (Months)');
ylabel('Disease Severity Index');
title('Disease Stage Transition Based on Severity Thresholds');
legend('Disease Progression','Location','northwest');
grid on;
hold off;

annotation('textbox',[0.1 0.01 0.8 0.05],...
    'String','Figure 4: Disease stage transitions using clinically defined severity thresholds.',...
    'EdgeColor','none','HorizontalAlignment','center');

%% GRAPH 5: Radar Plot of Liver Health Profile
figure;
radar_data = [Bilirubin_score, ALT_score, AST_score, Albumin_score];
theta = linspace(0,2*pi,length(radar_data)+1);
rho = [radar_data radar_data(1)];

polarplot(theta, rho, 'LineWidth', 2);
title('Radar Representation of Patient Liver Health');

annotation('textbox',[0.1 0.01 0.8 0.05],...
    'String','Figure 5: Radar plot illustrating overall liver health profile of the patient.',...
    'EdgeColor','none','HorizontalAlignment','center');

%% ----------------------------------------------------
% DISPLAY FINAL RESULTS
%% ----------------------------------------------------
disp('---------------------------------------------');
disp('      LIVER DISEASE PREDICTION REPORT         ');
disp('---------------------------------------------');
disp(['Liver Risk Index: ', num2str(Liver_Risk_Index)]);
disp(['Predicted Disease Stage: ', Stage]);
disp('---------------------------------------------');