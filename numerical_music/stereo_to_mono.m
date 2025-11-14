function mono = stereo_to_mono(stereo)
  mono = stereo;

  % Normalize
  [m,n] = size(stereo)
  % media aritmetica a elementelor de pe linie (fac din stereo -> mono)
  mono = mean(stereo, 2)
  % normez
  mono = mono / max(abs(mono));
end