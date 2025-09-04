t = 0:0.1:30;
L = 1;%arbitrário
u = 5;  %velocidade
ds = u*(t(2) - t(1));  %delta S
dd = 0.3;  %ângulo do volante
rho0 = tan(dd)/L;  
axmax = 1.5;
aymax = 1.5; %arbitrário    
Ls = u^2/axmax;
rhomax = aymax/u^2;
drhodl = zeros([41 1]);

y = 0.3:0.3:30;
x = 0.3:0.3:30;
z = zeros(length(x));

cgrid = zeros([41 2]);

if(u <= 1)
    Ltent = 2;
elseif(u > 1)
    Ltent = 7 * u - 5;
end

X = zeros([ceil(Ltent/ds) 41]); %iniciação do vetor que guarda a posição no eixo x em referência ao plano global em cada instante de tempo
Y = zeros([ceil(Ltent/ds) 41]); %iniciação do vetor que guarda a posição no eixo y em referência ao plano global em cada instante de tempo
psi = zeros([ceil(Ltent/ds) 41]); %iniciação do vetor que guarda o ângulo da moto em referência ao plano global em cada instante de tempo
psi(1, :) = 0.383972;
theta1 = zeros([ceil(Ltent/ds) 41]);
theta2 = zeros([ceil(Ltent/ds) 41]);
h1 = zeros([ceil(Ltent/ds) 41]);
h2 = zeros([ceil(Ltent/ds) 41]);

drhodl(1) = (-rhomax - rho0) / Ls;
drhodl(41) = (rhomax - rho0) / Ls;
for k = 2:40
    drhodl(k) = drhodl(1) + ((drhodl(41) - drhodl(1)) / 40) * (k - 1);
end
figure;
hold on;
indexgrid = 1;
for k = 1:41
    for i = 2:ceil(Ltent/ds)
        psi(i, k) = psi(1) + drhodl(k) * (i*ds)^2 / 2 + rho0 * i*ds;
        theta1(i, k) = cos(psi(i, k));
        theta2(i, k) = sin(psi(i, k));
        h1(i, k) = h1(i-1, k) + (theta1(i, k) + theta1(i-1, k)) * ds / 2;
        h2(i, k) = h2(i-1, k) + (theta2(i, k) + theta2(i-1, k)) * ds / 2;
        X(i, k) = X(1, k) + h1(i, k);
        Y(i, k) = Y(1, k) + h2(i, k);
        Xi = floor(X(i, k) / 0.3) + 1;
        Yi = floor(Y(i, k) / 0.3) + 1;
        if(cgrid(k, 1, indexgrid) ~= Xi || cgrid(k, 2, indexgrid) ~= Yi)
            indexgrid = indexgrid + 1;
            cgrid(k, 1, indexgrid) = Xi;
            cgrid(k, 2, indexgrid) = Yi;
        end
    end
    plot(X(:, k), Y(:, k));
end
hold off;


