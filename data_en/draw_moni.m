clc
clear;
close all;

label_data = load("./comparison_data/simulated_core_three_component/core_three_component_label.mat");
result_data_10 = load("./comparison_data/simulated_core_three_component/SNR=10/solution_model_three_component_979_syg_result.mat");
up_data_10 = load("./comparison_data/simulated_core_three_component/SNR=10/accfid_snr_10_upen.mat");

result_data_20 = load("./comparison_data/simulated_core_three_component/SNR=20/solution_model_three_component_220_syg_result.mat");
up_data_20 = load("./comparison_data/simulated_core_three_component/SNR=20/accfid_snr_20x1_upen.mat");

result_data_40 = load("./comparison_data/simulated_core_three_component/SNR=40/solution_model_three_component_19_syg_result.mat");
up_data_40 = load("./comparison_data/simulated_core_three_component/SNR=40/accfid_snr_40_upen.mat");

plot_T1T2_spectrum(label_data, result_data_10, up_data_10);
plot_T1T2_spectrum(label_data, result_data_20, up_data_20);
plot_T1T2_spectrum(label_data, result_data_40, up_data_40);
