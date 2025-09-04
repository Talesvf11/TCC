L = 1; %comprimento da moto
t = 0:0.01:30; %tempo de excução


Xg = zeros([length(t) 1]); %iniciação do vetor que guarda a posição do primeiro ponto da moto no eixo x em referência ao plano global em cada instante de tempo
Yg = zeros([length(t) 1]); %iniciação do vetor que guarda a posição do primeiro ponto da moto no eixo y em referência ao plano global em cada instante de tempo
psi = zeros([length(t) 1]); %iniciação do vetor que guarda o ângulo da moto em referência ao plano global em cada instante de tempo

dotXg = zeros([length(t) 1]); %iniciação do vetor utilizado para calcular a derivada de Xg, utilizada nas equações dinâmicas do veículo
dotYg = zeros([length(t) 1]); %iniciação do vetor utilizado para calcular a derivada de Yg, utilizada nas equações dinâmicas do veículo
dotpsi = zeros([length(t) 1]); %iniciação do vetor utilizado para calcular a derivada de psi, utilizada nas equações dinâmicas do veículo

y = 0.3:0.3:30; %inicialização do vetor y utilizado para cálculo da grid de ocupação
x = 0.3:0.3:30; %inicialização do vetor x utilizado para cálculo da grid de ocupação

%inicialização da matriz utilizada para guardar a grid de ocupação em cada instante de tempo
z = zeros(length(x));
for k = 2:length(t)
   z(:,:,k) = zeros(length(x));
end


%inicialização dos vetores que guardam os pontos da bike em relação ao plano global em cada instante de tempo
bikex = zeros([length(t) 100]);
bikey = zeros([length(t) 100]);

u = 1; %velocidade em m/s
dd = 5*pi/180*sin(t); %ângulo da roda dianteira do veículo (variável)


for k = 1:2000
    
    dotXg(k) = u*cos(psi(k));
    dotYg(k) = u*sin(psi(k));
    dotpsi(k) = u\L*tan(dd(k));
    Xg(k+1) = Xg(k) + dotXg(k)*0.01;
    Yg(k+1) = Yg(k) + dotYg(k)*0.01;
    psi(k+1) = psi(k) + dotpsi(k)*0.01;
    
    % preenche pontos da bike 
    bikex(k, 1) = Xg(k);
    bikey(k, 1) = Yg(k);
    for i = 2:100
        bikex(k, i) = (bikex(k, i-1) + 0.02 * cos(psi(k)));
        bikey(k, i) = (bikey(k, i-1) + 0.02 * sin(psi(k)));

    end
    
    %preenche grid de ocupação
    for i = 1:100
        Xi = floor(bikex(k, i) / 0.3) + 1;
        Yi = floor(bikey(k, i) / 0.3) + 1;
        z(Xi, Yi, k) = 1;
    end
    
    %plota a moto no plano global para visualização da simulação
    xlim([0, 5]);
    ylim([0, 20]);
    figure(1);plot([Yg(k) Yg(k)+sin(psi(k))], [Xg(k) Xg(k)+cos(psi(k))])
end

