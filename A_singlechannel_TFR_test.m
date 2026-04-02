%% 基线校正
clc;clear all;close all
load('TFRwave_C_CAR_94_1_30.mat')
load('TFRwave_IC_CAR_94_1_30.mat')

cfg = [];
cfg.baseline = [-200 0];
cfg.baselinetype =  'relchange';
cfg.parameter = 'powspctrm';
for i = 1:length(TFRwave_C_CAR_94_1_30)
    TFRwave_C_CAR_94_1_30{1,i} = ft_freqbaseline(cfg, TFRwave_C_CAR_94_1_30{1,i});
end
for i = 1:length(TFRwave_IC_CAR_94_1_30)
    TFRwave_IC_CAR_94_1_30{1,i} = ft_freqbaseline(cfg, TFRwave_IC_CAR_94_1_30{1,i});
end

%%
cfg = [];   
cfg.keepindividual = 'yes';
grandavg_C = ft_freqgrandaverage(cfg, TFRwave_C_CAR_94{1,1}, TFRwave_C_CAR_94{1,2}, TFRwave_C_CAR_94{1,3},TFRwave_C_CAR_94{1,4},...
             TFRwave_C_CAR_94{1,5},TFRwave_C_CAR_94{1,6},TFRwave_C_CAR_94{1,7},TFRwave_C_CAR_94{1,8},TFRwave_C_CAR_94{1,9},TFRwave_C_CAR_94{1,10}, ...
             TFRwave_C_CAR_94{1,11},TFRwave_C_CAR_94{1,12},TFRwave_C_CAR_94{1,13},TFRwave_C_CAR_94{1,14},TFRwave_C_CAR_94{1,15}, ...
             TFRwave_C_CAR_94{1,16}, TFRwave_C_CAR_94{1,17},TFRwave_C_CAR_94{1,18},TFRwave_C_CAR_94{1,19},TFRwave_C_CAR_94{1,20}, ...
             TFRwave_C_CAR_94{1,21}, TFRwave_C_CAR_94{1,22},TFRwave_C_CAR_94{1,23},TFRwave_C_CAR_94{1,24},TFRwave_C_CAR_94{1,25}, ...
             TFRwave_C_CAR_94{1,26}, TFRwave_C_CAR_94{1,27},TFRwave_C_CAR_94{1,28},TFRwave_C_CAR_94{1,29},TFRwave_C_CAR_94{1,30}, ...
             TFRwave_C_CAR_94{1,31}, TFRwave_C_CAR_94{1,32},TFRwave_C_CAR_94{1,33},TFRwave_C_CAR_94{1,34},TFRwave_C_CAR_94{1,35}, ...
             TFRwave_C_CAR_94{1,36}, TFRwave_C_CAR_94{1,37},TFRwave_C_CAR_94{1,38},TFRwave_C_CAR_94{1,39},TFRwave_C_CAR_94{1,40}, ...
             TFRwave_C_CAR_94{1,41}, TFRwave_C_CAR_94{1,42},TFRwave_C_CAR_94{1,43},TFRwave_C_CAR_94{1,44},TFRwave_C_CAR_94{1,45}, ...
             TFRwave_C_CAR_94{1,46}, TFRwave_C_CAR_94{1,47},TFRwave_C_CAR_94{1,48},TFRwave_C_CAR_94{1,49},TFRwave_C_CAR_94{1,50}, ...
             TFRwave_C_CAR_94{1,51}, TFRwave_C_CAR_94{1,52},TFRwave_C_CAR_94{1,53},TFRwave_C_CAR_94{1,54},TFRwave_C_CAR_94{1,55}, ...
             TFRwave_C_CAR_94{1,56}, TFRwave_C_CAR_94{1,57},TFRwave_C_CAR_94{1,58},TFRwave_C_CAR_94{1,59},TFRwave_C_CAR_94{1,60}, ...
             TFRwave_C_CAR_94{1,61}, TFRwave_C_CAR_94{1,62},TFRwave_C_CAR_94{1,63},TFRwave_C_CAR_94{1,64},TFRwave_C_CAR_94{1,65}, ...
             TFRwave_C_CAR_94{1,66}, TFRwave_C_CAR_94{1,67},TFRwave_C_CAR_94{1,68},TFRwave_C_CAR_94{1,69},TFRwave_C_CAR_94{1,70}, ...
             TFRwave_C_CAR_94{1,71}, TFRwave_C_CAR_94{1,72},TFRwave_C_CAR_94{1,73},TFRwave_C_CAR_94{1,74},TFRwave_C_CAR_94{1,75}, ...
             TFRwave_C_CAR_94{1,76}, TFRwave_C_CAR_94{1,77},TFRwave_C_CAR_94{1,78},TFRwave_C_CAR_94{1,79},TFRwave_C_CAR_94{1,80}, ...
             TFRwave_C_CAR_94{1,81}, TFRwave_C_CAR_94{1,82},TFRwave_C_CAR_94{1,83},TFRwave_C_CAR_94{1,84},TFRwave_C_CAR_94{1,85}, ...
             TFRwave_C_CAR_94{1,86}, TFRwave_C_CAR_94{1,87},TFRwave_C_CAR_94{1,88},TFRwave_C_CAR_94{1,89},TFRwave_C_CAR_94{1,90}, ...
             TFRwave_C_CAR_94{1,91}, TFRwave_C_CAR_94{1,92},TFRwave_C_CAR_94{1,93},TFRwave_C_CAR_94{1,94});
grandavg_IC = ft_freqgrandaverage(cfg, TFRwave_IC_CAR_94{1,1}, TFRwave_IC_CAR_94{1,2}, TFRwave_IC_CAR_94{1,3},TFRwave_IC_CAR_94{1,4},...
             TFRwave_IC_CAR_94{1,5},TFRwave_IC_CAR_94{1,6},TFRwave_IC_CAR_94{1,7},TFRwave_IC_CAR_94{1,8},TFRwave_IC_CAR_94{1,9},TFRwave_IC_CAR_94{1,10}, ...
             TFRwave_IC_CAR_94{1,11},TFRwave_IC_CAR_94{1,12},TFRwave_IC_CAR_94{1,13},TFRwave_IC_CAR_94{1,14},TFRwave_IC_CAR_94{1,15}, ...
             TFRwave_IC_CAR_94{1,16}, TFRwave_IC_CAR_94{1,17},TFRwave_IC_CAR_94{1,18},TFRwave_IC_CAR_94{1,19},TFRwave_IC_CAR_94{1,20}, ...
             TFRwave_IC_CAR_94{1,21}, TFRwave_IC_CAR_94{1,22},TFRwave_IC_CAR_94{1,23},TFRwave_IC_CAR_94{1,24},TFRwave_IC_CAR_94{1,25}, ...
             TFRwave_IC_CAR_94{1,26}, TFRwave_IC_CAR_94{1,27},TFRwave_IC_CAR_94{1,28},TFRwave_IC_CAR_94{1,29},TFRwave_IC_CAR_94{1,30}, ...
             TFRwave_IC_CAR_94{1,31}, TFRwave_IC_CAR_94{1,32},TFRwave_IC_CAR_94{1,33},TFRwave_IC_CAR_94{1,34},TFRwave_IC_CAR_94{1,35}, ...
             TFRwave_IC_CAR_94{1,36}, TFRwave_IC_CAR_94{1,37},TFRwave_IC_CAR_94{1,38},TFRwave_IC_CAR_94{1,39},TFRwave_IC_CAR_94{1,40}, ...
             TFRwave_IC_CAR_94{1,41}, TFRwave_IC_CAR_94{1,42},TFRwave_IC_CAR_94{1,43},TFRwave_IC_CAR_94{1,44},TFRwave_IC_CAR_94{1,45}, ...
             TFRwave_IC_CAR_94{1,46}, TFRwave_IC_CAR_94{1,47},TFRwave_IC_CAR_94{1,48},TFRwave_IC_CAR_94{1,49},TFRwave_IC_CAR_94{1,50}, ...
             TFRwave_IC_CAR_94{1,51}, TFRwave_IC_CAR_94{1,52},TFRwave_IC_CAR_94{1,53},TFRwave_IC_CAR_94{1,54},TFRwave_IC_CAR_94{1,55}, ...
             TFRwave_IC_CAR_94{1,56}, TFRwave_IC_CAR_94{1,57},TFRwave_IC_CAR_94{1,58},TFRwave_IC_CAR_94{1,59},TFRwave_IC_CAR_94{1,60}, ...
             TFRwave_IC_CAR_94{1,61}, TFRwave_IC_CAR_94{1,62},TFRwave_IC_CAR_94{1,63},TFRwave_IC_CAR_94{1,64},TFRwave_IC_CAR_94{1,65}, ...
             TFRwave_IC_CAR_94{1,66}, TFRwave_IC_CAR_94{1,67},TFRwave_IC_CAR_94{1,68},TFRwave_IC_CAR_94{1,69},TFRwave_IC_CAR_94{1,70}, ...
             TFRwave_IC_CAR_94{1,71}, TFRwave_IC_CAR_94{1,72},TFRwave_IC_CAR_94{1,73},TFRwave_IC_CAR_94{1,74},TFRwave_IC_CAR_94{1,75}, ...
             TFRwave_IC_CAR_94{1,76}, TFRwave_IC_CAR_94{1,77},TFRwave_IC_CAR_94{1,78},TFRwave_IC_CAR_94{1,79},TFRwave_IC_CAR_94{1,80}, ...
             TFRwave_IC_CAR_94{1,81}, TFRwave_IC_CAR_94{1,82},TFRwave_IC_CAR_94{1,83},TFRwave_IC_CAR_94{1,84},TFRwave_IC_CAR_94{1,85}, ...
             TFRwave_IC_CAR_94{1,86}, TFRwave_IC_CAR_94{1,87},TFRwave_IC_CAR_94{1,88},TFRwave_IC_CAR_94{1,89},TFRwave_IC_CAR_94{1,90}, ...
             TFRwave_IC_CAR_94{1,91}, TFRwave_IC_CAR_94{1,92},TFRwave_IC_CAR_94{1,93},TFRwave_IC_CAR_94{1,94});         

%% see  ft_statistics_montecarlo
cfg = [];
cfg.method            = 'montecarlo';          
cfg.statistic         = 'depsamplesT';       
cfg.correctm          = 'cluster';
cfg.clusteralpha      = 0.001;                  
cfg.clustertail       = 0;
cfg.clusterstatistic  = 'maxsum';              
cfg.tail              = 0;                    
cfg.correcttail       = 'prob';                 
cfg.alpha             = 0.025;                   
cfg.numrandomization  = 5000;                   
cfg.channel           = {'C3', 'C4'};
cfg.neighbours        = [];           

subj = 94; %被试数目（组内）
design = zeros(2,2*subj);
for i = 1:subj
  design(1,i) = i;
end
for i = 1:subj
  design(1,subj+i) = i;
end
design(2,1:subj)        = 1;
design(2,subj+1:2*subj) = 2;

cfg.design   = design;
cfg.uvar     = 1; %被试变量第一行
cfg.ivar     = 2; %自变量第二行


[stat] = ft_freqstatistics(cfg, TFRwave_IC_CAR_94_1_30{:}, TFRwave_C_CAR_94_1_30{:});

cfg = [];
cfg.channel       = {'C3', 'C4'};
cfg.baseline      = [-inf 0];
cfg.renderer      = 'painters';
cfg.colorbar      = 'yes';
cfg.parameter     = 'stat';
cfg.maskparameter = 'mask'; 
cfg.maskstyle     = 'opacity'; 
cfg.xlim          = [-0.2 0.8]; 
cfg.ylim          = [2 30];
cfg.zlim          = [-6 6];
figure
ft_singleplotTFR(cfg, stat);
h = colorbar;
h.FontSize = 16;  
h.Label.String = 't value';
set(gca, 'FontSize', 16);  

ax = gca;
xticks = ax.XTick;
ax.XTickLabel = round(xticks * 1000);
xlabel('Time (ms)', 'FontSize', 16);
ylabel('Frequency (Hz)', 'FontSize', 16);
title('(IC-C) - C3,C4', 'FontSize', 16);


%% IC条件、C条件各自的时频图
% ==== 平均 IC 条件====
num_subjects = length(TFRwave_IC_CAR_94_1_30);
avg_powspctrm_IC = zeros(size(TFRwave_IC_CAR_94_1_30{1}.powspctrm));

for i = 1:num_subjects
    avg_powspctrm_IC = avg_powspctrm_IC + TFRwave_IC_CAR_94_1_30{i}.powspctrm / num_subjects;
end

avg_data_IC = TFRwave_IC_CAR_94_1_30{1};
avg_data_IC.powspctrm = avg_powspctrm_IC;

% ==== 画 IC 条件时频图 ====
cfg = [];
cfg.channel       = {'C3', 'C4'};
cfg.renderer      = 'painters';
cfg.colorbar      = 'yes';
cfg.parameter     = 'powspctrm';
cfg.xlim          = [-0.2 0.8];
cfg.ylim          = [2 30];
cfg.zlim          = [-1.5 1.5];

figure
ft_singleplotTFR(cfg, avg_data_IC);
h = colorbar;
h.FontSize = 16;
h.Label.String = 'Power (\muV^2/Hz)';
set(gca, 'FontSize', 16);
xticks = get(gca, 'xtick');
xticklabels = xticks * 1000;
set(gca, 'xticklabel', xticklabels);
xlabel('Time (ms)', 'FontSize', 16);
ylabel('Frequency (Hz)', 'FontSize', 16);
title('IC - C3,C4', 'FontSize', 16);

% ==== 平均 C 条件====
avg_powspctrm_C = zeros(size(TFRwave_C_CAR_94_1_30{1}.powspctrm));

for i = 1:num_subjects
    avg_powspctrm_C = avg_powspctrm_C + TFRwave_C_CAR_94_1_30{i}.powspctrm / num_subjects;
end

avg_data_C = TFRwave_C_CAR_94_1_30{1};
avg_data_C.powspctrm = avg_powspctrm_C;

% ==== 画 C 条件时频图 ====
figure
ft_singleplotTFR(cfg, avg_data_C);
h = colorbar;
h.Label.String = 'Power (\muV^2/Hz)';
h.FontSize = 16;
set(gca, 'FontSize', 16);
xticks = get(gca, 'xtick');
xticklabels = xticks * 1000;
set(gca, 'xticklabel', xticklabels);
xlabel('Time (ms)', 'FontSize', 16);
ylabel('Frequency (Hz)', 'FontSize', 16);
title('C - C3,C4', 'FontSize', 16);


%%%%%%%%%%IC-C 差异
avg_diff_powspctrm = avg_powspctrm_IC - avg_powspctrm_C;

avg_diff_data = TFRwave_IC_CAR_94{1};
avg_diff_data.powspctrm = avg_diff_powspctrm;

cfg = [];
cfg.channel   = {'Fz'};
cfg.renderer  = 'painters';
cfg.colorbar  = 'yes';
cfg.parameter = 'powspctrm';
cfg.xlim      = [-0.2 0.6];
cfg.ylim      = [2 100];

% 设定 zlim 时可根据差异数据范围自适应
data_fz_diff = squeeze(avg_diff_data.powspctrm(17, :, :));
max_val = max(abs(data_fz_diff(:)));
cfg.zlim = [-max_val max_val];

figure;
ft_singleplotTFR(cfg, avg_diff_data);

h = colorbar;
h.FontSize = 16;
h.Label.String = 'Power Difference (\muV^2/Hz)';
set(gca, 'FontSize', 16);

% 时间轴单位换算为 ms
xticks = get(gca, 'xtick');
xticklabels = xticks * 1000;
set(gca, 'xticklabel', xticklabels);

xlabel('Time (ms)', 'FontSize', 16);
ylabel('Frequency (Hz)', 'FontSize', 16);
title('Difference (IC - C) - Fz', 'FontSize', 16);





