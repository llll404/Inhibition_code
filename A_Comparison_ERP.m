clear all; clc; close all

%% 
data_path = 'E:\inhibition_data\All\preprocessing_batch\7_clean_CAR_ZC&WZF\ALL_CAR';
cd(data_path)
files = dir('*.set');
fn = {files.name};

Cond = {'S 10','S 40'}; %% condition name

for i = 1:length(fn)
     setname = fn{i}; %% filename of set file
     EEG = pop_loadset('filename',setname,'filepath',data_path); 
     EEG = eeg_checkset( EEG );
    
    for j = 1:length(Cond)
   
        EEG_new = pop_epoch( EEG, Cond(j), [-1  2], 'newname', 'Merged datasets pruned with ICA', 'epochinfo', 'yes'); %% epoch by conditions, input to EEG_new
        EEG_new = eeg_checkset( EEG_new );
        EEG_new = pop_rmbase( EEG_new, [-200     0]); %% baseline correction for EEG_new
        EEG_new = eeg_checkset( EEG_new );
        EEG_avg(i,j,:,:) = squeeze(mean(EEG_new.data,3));  %% average across trials for EEG_new, EEG_avg dimension: subj*cond*channel*time
    end 
end


%%  波形图 
% 对每个时间点进行t检验
data_test = squeeze(EEG_avg(:,:,17,:)); 
P_ttest = zeros(1, size(data_test, 3));
for i = 1:size(data_test,3)
    data_1 = squeeze(data_test(:,1,i)); 
    data_2 = squeeze(data_test(:,2,i)); 
    [~, p] = ttest(data_2, data_1); 
    P_ttest(i) = p; 
end

% FDR校正
alpha = 0.05; 
P_fdr = mafdr(P_ttest, 'BHFDR', true); 
signif_points_fdr = find(P_fdr < alpha); 

% 显著时间点转换为时间区间
signif_intervals_fdr = [];
if ~isempty(signif_points_fdr)
    start_idx = signif_points_fdr(1);
    for k = 2:length(signif_points_fdr)
        if signif_points_fdr(k) ~= signif_points_fdr(k-1) + 1
            end_idx = signif_points_fdr(k-1);
            signif_intervals_fdr = [signif_intervals_fdr; EEG_new.times(start_idx), EEG_new.times(end_idx)];
            start_idx = signif_points_fdr(k);
        end
    end
    signif_intervals_fdr = [signif_intervals_fdr; EEG_new.times(start_idx), EEG_new.times(signif_points_fdr(end))];
end


% 绘制 IC-C 差异波
mean_data = squeeze(mean(EEG_avg(:,:,17,:),1)); 
diff_data = mean_data(2,:) - mean_data(1,:); 

figure;
hold on;
plot(EEG_new.times, mean_data(1,:), 'Color', [229/255, 132/255, 37/255], 'LineWidth', 2); 
plot(EEG_new.times, mean_data(2,:), 'Color', [63/255, 87/255, 227/255], 'LineWidth', 2); 

plot(EEG_new.times, diff_data, 'k--', 'LineWidth', 2); % IC-C 差异
set(gca, 'YDir', 'reverse');
xlabel('Time (ms)');
ylabel('Amplitude (μV)');
legend({'C', 'IC', 'IC - C'}, 'Location', 'Best');
xlim([-200, 800]);
ylim([-5, 5]);

% % 设置坐标轴字体大小
set(gca, 'FontSize', 12);  

% 设置坐标轴交点在 (0, 0)
ax = gca;
ax.XAxisLocation = 'origin'; 
ax.YAxisLocation = 'origin'; 

% 标记显著区间（灰色阴影）
for k = 1:size(signif_intervals_fdr, 1)
    interval_times = signif_intervals_fdr(k, :);
    ylimits = get(gca, 'YLim');
    fill([interval_times(1), interval_times(2), interval_times(2), interval_times(1)], ...
         [ylimits(1), ylimits(1), ylimits(2), ylimits(2)], ...
         [0.8 0.8 0.8], 'EdgeColor', 'none', 'FaceAlpha', 0.3);
end






%% 地形图
% 定义感兴趣的时间段
time_ranges = [110 190; 250 290; 320 380; 400 600]; 
n_time_ranges = size(time_ranges, 1); 


EEG_times = EEG_new.times;


figure;

% 循环处理每个时间段
for t = 1:n_time_ranges
    time_range = time_ranges(t, :);
    time_idx = find(EEG_times >= time_range(1) & EEG_times <= time_range(2)); % 获取时间段索引
    avg_data_time_range = mean(EEG_avg(:, :, :, time_idx), 4); % 被试*条件*通道维度的均值
    diff_data_time_range = avg_data_time_range(:, 2, :) - avg_data_time_range(:, 1, :);
    diff_data_avg = squeeze(mean(diff_data_time_range, 1)); % 被试间均值

    % 每个地形图单独的 colorbar 范围
    colorbar_ranges = {
        [-5, 5],  % 条件1 (C)
        [-5, 5],  % 条件2 (IC)
        [-1, 1]   % 差异图 (IC - C)
    };

    % 自定义颜色渐变
    colors = [
        249/255, 249/255, 22/255;  % 黄色
        250/255, 213/255, 46/255;  % 黄色到橙色
        234/255, 186/255, 48/255;  % 橙色
        161/255, 200/255, 64/255;  % 橄榄绿
        72/255, 203/255, 134/255;  % 绿色
        20/255, 190/255, 184/255;  % 蓝绿色
        28/255, 170/255, 223/255;  % 蓝色
        45/255, 139/255, 244/255;  % 天蓝色
        67/255, 103/255, 253/255;  % 蓝色
        71/255, 66/255, 230/255;  % 紫蓝色
        62/255, 32/255, 172/255   % 紫色
    ];
    n_colors = 256;  % 设置渐变色的分辨率
    gradient_colors = interp1(linspace(0, 1, size(colors, 1)), colors, linspace(0, 1, n_colors), 'linear');

    % 绘制每个条件的地形图
    for j = 1:length(Cond)
        subplot(n_time_ranges, length(Cond) + 1, (t - 1) * (length(Cond) + 1) + j); 
        data_to_plot = squeeze(mean(avg_data_time_range(:, j, :), 1)); 
        topoplot(data_to_plot, EEG.chanlocs, 'maplimits', colorbar_ranges{j}); 
        colormap(flipud(gradient_colors)); 
        c = colorbar; 
        set(c, 'FontSize', 16);  
        c.Limits = colorbar_ranges{j}; 
    end

    % 绘制差异地形图 (IC - C)
    subplot(n_time_ranges, length(Cond) + 1, t * (length(Cond) + 1));
    topoplot(diff_data_avg, EEG.chanlocs, 'maplimits', colorbar_ranges{3}); 
    colormap(flipud(gradient_colors)); 
    c = colorbar; 
    set(c, 'FontSize', 16);  
    c.Limits = colorbar_ranges{3}; 
end








%% 热图

% === 1
n_electrodes = size(EEG_avg, 3);
n_timepoints = size(EEG_avg, 4);  

% === 2
t_values_matrix = zeros(n_electrodes, n_timepoints);
p_values_matrix = zeros(n_electrodes, n_timepoints); % 初始化p值矩阵，与t值矩阵维度一致

for ch = 1:n_electrodes
    for i = 1:n_timepoints
        data_1 = squeeze(EEG_avg(:, 1, ch, i)); % 条件C
        data_2 = squeeze(EEG_avg(:, 2, ch, i)); % 条件IC
        [~, p, ~, stats] = ttest(data_2, data_1); 
        t_values_matrix(ch, i) = stats.tstat;
        p_values_matrix(ch, i) = p; 
    end
end

% 将不显著的t值置为0
alpha = 0.05; 
t_values_matrix_sig = t_values_matrix; % 复制t值矩阵，避免修改原始数据
t_values_matrix_sig(p_values_matrix > alpha) = 0; % 关键：p值>alpha（不显著）→ t值置为0

% === 3
full_time = EEG.times;  

[~, start_idx] = min(abs(full_time - (-200)));
end_idx = start_idx + n_timepoints - 1;
time_for_tvals = full_time(start_idx:end_idx);
electrodes = {EEG.chanlocs.labels};

desired_order = {
    'Fp1','Fpz','Fp2','AF7','AF3','AF4','AF8','F7','F5','F3','F1','Fz','F2','F4','F6','F8', ...
    'FC5','FC3','FC1','FC2','FC4','FC6','C5','C3','C1','Cz','C2','C4','C6', ...
    'CP5','CP3','CP1','CPz','CP2','CP4','CP6','P7','P5','P3','P1','Pz','P2','P4','P6','P8', ...
    'PO7','PO3','POz','PO4','PO8','O1','Oz','O2', ...
    'FT9','FT7','FT8','FT10','T7','T8','TP7','TP8', ...
};

[~, idx_in_desired, idx_in_electrodes] = intersect(desired_order, electrodes, 'stable');

% 
t_values_matrix_sorted = t_values_matrix_sig(idx_in_electrodes, :); 
electrodes_sorted = electrodes(idx_in_electrodes);

% === 5
figure;
imagesc(time_for_tvals, 1:length(electrodes_sorted), t_values_matrix_sorted);
set(gca, 'YTick', 1:length(electrodes_sorted), 'YTickLabel', electrodes_sorted, 'FontSize', 12);
xlabel('Time (ms)', 'FontSize', 18);
ylabel('Electrode', 'FontSize', 18);
title('T-values across electrodes and time', 'FontSize', 18);

caxis([-10 10]);
h = colorbar;
h.Ticks = -10:5:10;
h.Label.FontSize = 18;
h.FontSize = 18;

hold on;
arrayfun(@(x)xline(x, '--k', 'LineWidth', 1), [110 190 250 290 320 380 400 600]);
xlim([-200 800]);






%% 提取潜伏期（peak latency）
% =====提取潜伏期=====
fs = 500;  
time_range = [350, 600]; 
sample_range = round(time_range * fs / 1000); 

selected_electrodes = 59;
data_P2_C = EEG_avg(:, 1, selected_electrodes, sample_range(1):sample_range(2));
data_P2_IC = EEG_avg(:, 2, selected_electrodes, sample_range(1):sample_range(2));

latency_C = NaN(length(fn), 1);
latency_IC = NaN(length(fn), 1);

for i = 1:length(fn)
    % C 条件
    [~, peak_idx_C] = max(squeeze(data_P2_C(i, 1, :)));
    latency_C(i) = (sample_range(1) + peak_idx_C - 1) * 1000 / fs;  % 转换为 ms

    % IC 条件
    [~, peak_idx_IC] = max(squeeze(data_P2_IC(i, 1, :)));
    latency_IC(i) = (sample_range(1) + peak_idx_IC - 1) * 1000 / fs;  % 转换为 ms
end

% =====P3提取潜伏期======
fs = 500;  % 采样率 (Hz)
time_range_C = [300, 450];  
time_range_IC = [350, 500];

sample_range_C = round(time_range_C * fs / 1000);
sample_range_IC = round(time_range_IC * fs / 1000);

selected_electrode = 59;

data_C = EEG_avg(:, 1, selected_electrode, sample_range_C(1):sample_range_C(2));
data_IC = EEG_avg(:, 2, selected_electrode, sample_range_IC(1):sample_range_IC(2));

latency_C = NaN(length(fn), 1);
latency_IC = NaN(length(fn), 1);
for i = 1:length(fn)
    [~, peak_idx_C] = max(squeeze(data_C(i, 1, :)));
    latency_C(i) = (sample_range_C(1) + peak_idx_C - 1) * 1000 / fs;

    [~, peak_idx_IC] = max(squeeze(data_IC(i, 1, :)));
    latency_IC(i) = (sample_range_IC(1) + peak_idx_IC - 1) * 1000 / fs;
end


%% 提取潜伏期（onset latency）
%%%%%%%%%%%%%%%% 方法1
fs = 500;                  
p3_time_window_ms = [200, 600];  
pre_stim_baseline_ms = [-200, 0];
selected_electrode = 59;   
num_subjects = size(EEG_avg, 1); 
num_conditions = size(EEG_avg, 2); 

% 转换采样点索引
global_time_ms = linspace(-200, 800, size(EEG_avg, 4));
p3_idx = find(global_time_ms >= p3_time_window_ms(1) & global_time_ms <= p3_time_window_ms(2));
p3_start_idx = p3_idx(1);
p3_end_idx = p3_idx(end);

% 初始化结果
p3_onset_50pct = NaN(num_subjects, num_conditions);

% 循环计算
for subj = 1:num_subjects
    for cond = 1:num_conditions
        erp_waveform = squeeze(EEG_avg(subj, cond, selected_electrode, :));
        p3_waveform = erp_waveform(p3_start_idx:p3_end_idx);
        
        p3_waveform = movmean(p3_waveform, 5); 
        
        p3_waveform_ms = global_time_ms(p3_start_idx:p3_end_idx);
        
        [peak_amp, peak_idx] = max(p3_waveform); 
        peak_ms = p3_waveform_ms(peak_idx);      
        fifty_pct_threshold = peak_amp * 0.5;
        
        rising_waveform = p3_waveform(1:peak_idx); 
        rising_ms = p3_waveform_ms(1:peak_idx);
        fifty_pct_idx = find(rising_waveform >= fifty_pct_threshold, 1, 'first');
        
        if ~isempty(fifty_pct_idx)
            p3_onset_50pct(subj, cond) = rising_ms(fifty_pct_idx);
        end
    end
end

latency_C = p3_onset_50pct(:, 1);
latency_IC = p3_onset_50pct(:, 2);

% 
latency_C(isnan(latency_C)) = mean(latency_C, 'omitNaN');
latency_IC(isnan(latency_IC)) = mean(latency_IC, 'omitNaN');




%%%%%%%%%%%%%%%% 方法2
% 基本参数
fs = 500;                   
baseline_ms  = [-200,   0]; 
P2_window_ms = [ 100, 200]; 
Fz = 17;                   

% 
t = linspace(-200, 800, 500);

% 
i_baseline = t >= baseline_ms(1)  & t <= baseline_ms(2);
i_P2       = t >= P2_window_ms(1) & t <= P2_window_ms(2);
t_P2 = t(i_P2);

nSubj = size(EEG_avg, 1);
nCond = size(EEG_avg, 2);
onset_C  = nan(nSubj, 1);
onset_IC = nan(nSubj, 1);

for subj = 1:nSubj
  
    for cond = 1:2
        y = squeeze(EEG_avg(subj, cond, Fz, :));
        y = movmean(y, 3); 
        
        % 
        base = y(i_baseline);
        m = mean(base);
        s = std(base);
        thr = m + 2.5 * s;

        % 
        y_P2 = y(i_P2);
        
        % 
        nConsec = 5;
        candidate = [];
        for i = 1:length(y_P2)-nConsec+1
            if all(y_P2(i:i+nConsec-1) >= thr - 1e-6)
                candidate = i;
                break;
            end
        end
        
        if ~isempty(candidate)
            if cond == 1
                onset_C(subj)  = t_P2(candidate);
            else
                onset_IC(subj) = t_P2(candidate);
            end
        end
    end
end

%
onset_C(isnan(onset_C))     = mean(onset_C,  'omitnan');
onset_IC(isnan(onset_IC))   = mean(onset_IC, 'omitnan');
     





%% 提取极端幅值（Amplitude）

% =====P2不分时间段提取幅值=====
fs = 500;  % 采样率 (Hz)
time_range = [110, 190]; 

sample_range = round(time_range * fs / 1000); 
selected_electrodes = [17]; 

data_P2_C = EEG_avg(:, 1, selected_electrodes, time_range(1):time_range(2));  % 条件C数据
data_P2_IC = EEG_avg(:, 2, selected_electrodes, time_range(1):time_range(2));  % 条件IC数据

amplitude_C = NaN(length(fn), length(selected_electrodes)); 
amplitude_IC = NaN(length(fn), length(selected_electrodes));
for i = 1:length(fn)
    for e = 1:length(selected_electrodes)  
        ch = selected_electrodes(e);  
        %
        max_value_C = max(squeeze(data_P2_C(i, e, :)));  
        max_value_IC = max(squeeze(data_P2_IC(i, e, :))); 
        % 
        amplitude_C(i, e) = max_value_C;  
        amplitude_IC(i, e) = max_value_IC;  
    end
end

% =====P3分时间段提取幅值=====
fs = 500; 

time_range_C = [300, 500];    
time_range_IC = [400, 600];   

sample_range_C = round(time_range_C * fs / 1000);  
sample_range_IC = round(time_range_IC * fs / 1000);

selected_electrodes = [59];   

amplitude_C = NaN(length(fn), length(selected_electrodes));
amplitude_IC = NaN(length(fn), length(selected_electrodes));

data_C = EEG_avg(:, 1, selected_electrodes, sample_range_C(1):sample_range_C(2)); 
data_IC = EEG_avg(:, 2, selected_electrodes, sample_range_IC(1):sample_range_IC(2));  

for i = 1:length(fn)
    for e = 1:length(selected_electrodes)
        % 
        wave_C = squeeze(data_C(i, e, :));  
        wave_IC = squeeze(data_IC(i, e, :));  

        amplitude_C(i, e) = max(wave_C);  
        amplitude_IC(i, e) = max(wave_IC); 
    end
end



