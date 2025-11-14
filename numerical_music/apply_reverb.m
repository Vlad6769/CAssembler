function signal = apply_reverb(x, impulse_response)
  signal = 0;
  % transform impulsul din stereo in mono
  impulse_response = stereo_to_mono(impulse_response);
  % realizez convolutia dintre semnal si raspunsul impulsului
  signal = fftconv(x,impulse_response);
  % normez
  signal = signal / max(abs(signal));
end