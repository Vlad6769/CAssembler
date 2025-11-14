function [S f t] = spectrogram(signal, fs, window_size)
	S = 0;
  f = 0;
  t = 0;
  w = 0;
  W = 0;

  [m,n] = size(signal)
  nr_ferestre = 0;
  s = 0;
  val = 0;
  % calculez numarul de ferestre din semnal
  while s<=m
    s = s + window_size;
    nr_ferestre=nr_ferestre+1;
  end
  nr_ferestre=nr_ferestre-1;
  resolution = 0;
  % calculez rezolutia ca fiind dublul unei ferestre
  resolution = 2 * window_size;
  S = zeros(window_size,nr_ferestre);
  w = zeros(window_size,1);
  % parcurg fiecare fereastra
  for i=1:nr_ferestre
    % iau prima fereastra
    w = signal((i-1)*window_size+1 : i*window_size, :);
    % aplic functia Hann 
    w = w .* hanning(window_size);
    % obtin transformata Fourier
    W = fft(w,resolution);
    % iau prima jumatate pentru ca e simetrica
    W = W(1:window_size,:);
    % matricea spectrogramei
    S(:,i) = abs(W);
  end
  % calculez frecventa ferestrei
  for i=0:window_size-1
    val = i*(fs/resolution);
    f(i+1,1) = val;
  end
  % calculez timpul dintre fiecare fereastra
  for i=0:nr_ferestre-1
    val = i*(window_size/fs);
    t(i+1,1) = val;
  end
end