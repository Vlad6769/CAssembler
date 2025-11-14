function x = oscillator(freq, fs, dur, A, D, S, R)
  x = 0;
  t = 0;
  sin_wave = 0;
  total_samples = 0;
  a_sample = d_sample = s_sample = r_sample = 0;
  % calculez numarul de sampleuri
  total_samples = round(dur*fs);
  % calculez vectorul de timp
  for i=0:total_samples-1
    t(i+1,:) = i/fs;
  end
  % formez sin waves
  sin_wave = sin(2*pi*freq*t);
  % calculez attack sampleurile
  a_sample = floor(A*fs);
  % calculez decay sampleurile
  d_sample = floor(D*fs);
  % calculez release sampleurile
  r_sample = floor(R*fs);
  % calculez sustain sampleurile
  s_sample = total_samples - (a_sample + d_sample + r_sample);
  a_envelope = d_envelope = s_envelope = r_envelope = [];
  val = 0;
  % formez attack envelope cu ajutorul unei rampe liniare de la 0 la 1
  % in attack samples pasi
  for i=0:a_sample-1
    val = i*(1/(a_sample-1));
    a_envelope(i+1,1) = val;
  end
  % formez decay envelope tot cu o rampa liniara
  for i=0:d_sample-1
    val = i*(1/(d_sample-1));
    d_envelope(i+1,1) = 1 - val * (1-S);
  end
  % formez sustain envelope care e egal cu sustain level
  s_envelope = ones(s_sample, 1) * S;
  % formez release envelope tot cu o rampa liniara de la sustain level la 0
  for i=0:r_sample-1
    val = i*(1/(r_sample-1));
    r_envelope(i+1,1) = S * (1 - val);
  end
  final_envelope = [];
  % concatenez toate envelopele
  final_envelope = [a_envelope;d_envelope;s_envelope;r_envelope];
  % aplic modularea amplitudinii (Hadamard product)
  sin_wave = sin_wave .* final_envelope;
  x = sin_wave;
end