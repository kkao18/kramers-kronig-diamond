%% import and classify data

data = readtable('Phillip.csv','VariableNamingRule', 'preserve');
wavelength = data.('wl'); % micrometers
n = data.('n');
k = data.('k');
c = 299792458; % speed of light, m/s
omega = 2*pi*c ./ (wavelength*1e-6); % rad/s, wavelength is in um

% interpolate for uniform frequency
uniform_Omega = linspace(min(omega),max(omega),176)';
uniform_k = interp1(omega,k,uniform_Omega,'linear');

%% finding n by K-K relation

n_calc = zeros(size(uniform_Omega));

% loop for principal integral
for i = 1:length(uniform_Omega)
     omega_i = uniform_Omega(i);

     % construct integrand
     integrand = uniform_Omega .* uniform_k ./ (uniform_Omega.^2 - omega_i^2);

     % mask to exclude singularity
     mask = omega_i ~= uniform_Omega;

     % evaluate
     n_calc(i) = 1 + (2/pi) * trapz(uniform_Omega(mask),integrand(mask));
end
%% plotting reconstructed vs tabulated data

% fix units of old wavelength
lambda = wavelength .* 1000; % nm

c = 299792458; % speed of light, m/s
uniform_lambda = 1e9*2*pi*c ./ uniform_Omega; % nm

figure
plot(uniform_lambda,n_calc,'r')
hold on
plot(lambda,n,'b')
xlabel('Wavelength (nm)')
ylabel('Refractive Index')
title('Reconstructed vs Tabulated Refractive Indices')
legend('Reconstructed','Tabulated')
xlim([0 850])
%% uv band (<230nm) absorption set to zero
mod_k = k;
mod_k(wavelength < 0.23) = 0;

mod_uni_k = interp1(omega,mod_k,uniform_Omega,'linear');

% same kramers-kronig integral
n_calc_mod = zeros(size(uniform_Omega));

% loop for principal integral
for i = 1:length(uniform_Omega)
     omega_i = uniform_Omega(i);

     % construct integrand
     integrand = uniform_Omega .* mod_uni_k ./ (uniform_Omega.^2 - omega_i^2);

     % mask to exclude singularity
     mask = omega_i ~= uniform_Omega;

     % evaluate
     n_calc_mod(i) = 1 + (2/pi) * trapz(uniform_Omega(mask),integrand(mask));
end

% graphing data

% fix units of old wavelength
lambda = wavelength .* 1000; % nm

c = 299792458; % speed of light, m/s
uniform_lambda = 1e9*2*pi*c ./ uniform_Omega; % nm

figure
plot(uniform_lambda,n_calc_mod,'r')
hold on
plot(lambda,n,'b')
ylabel('Refractive Index')
xlabel('Wavelength (nm)')
title('K-K Reconstructed n Values w/ UV Band Set to Zero')
legend('K-K Reconstructed','Tabulated')
xlim([350 850])
ylim([0 3])
