function signal = high_pass(x, fs, cutoff_freq)
  signal = 0;
  % aplic Fourier
  X = fft(x);
  [m,n] = size(x);
  % calculez frecventa
  frecv = (0:m-1)' * fs / m;
  mask = zeros(m,1);
  % pun 1 in masca pe poz unde frecventa e mai mare decat cutoff_freq
  % fiind simetrica pun 1 si la poz opusa
  for i=1:floor(m/2)
    if frecv(i)>cutoff_freq
      mask(i) = 1;
      mask(m-i+1) = 1;
    end
  end
  % pentru nr de semnale impare verific si mijlocul
  if mod(m, 2) == 1
    if(frecv(ceil(m/2))>cutoff_freq)
      mask(ceil(m/2)) = 1;
    end
  end
  % filtram semnalul cu masca
  X_filtrat = X .* mask;
  % aplicam inversa functiei Fourier pentru a obtine semnalele filtrate
  signal = ifft(X_filtrat);
  % normam
  signal = signal / max(abs(signal));
end