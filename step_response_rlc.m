clear; clc; close all;
L = 10e-3; C = 100e-9; E = 5; t = linspace(0, 1.5e-3, 1000);
R_vals = [100, 632.45, 1500]; labels = {'Sous-amorti (R=100 Ohm)', 'Critique (R=632 Ohm)', 'Sur-amorti (R=1500 Ohm)'}; colors = {'b', 'g', 'r'};
figure('Name', 'Reponse Indicielle', 'Position', [100 100 800 450]); hold on;
for k = 1:3
  R = R_vals(k); alpha = R/(2*L); w0 = 1/sqrt(L*C);
  if alpha < w0
    wd = sqrt(w0^2 - alpha^2); vc = E*(1 - exp(-alpha*t).*(cos(wd*t) + (alpha/wd)*sin(wd*t)));
  elseif abs(alpha - w0) < 1
    vc = E*(1 - exp(-alpha*t).*(1 + alpha*t));
  else
    s1 = -alpha + sqrt(alpha^2 - w0^2); s2 = -alpha - sqrt(alpha^2 - w0^2);
    vc = E*(1 + (s2*exp(s1*t) - s1*exp(s2*t))/(s1 - s2));
  end
  plot(t*1e3, vc, colors{k}, 'LineWidth', 2);
end
grid on; xlabel('Temps (ms)'); ylabel('Tension u_C(t) (V)'); title('Reponse Indicielle RLC - Regimes d''Amortissement'); legend(labels, 'Location', 'southeast');
drawnow; imwrite(getframe(gcf).cdata, 'step_response_rlc.png'); close all;
