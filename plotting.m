close all;

set(groot,'defaultTextInterpreter','latex');
set(groot,'defaultLegendInterpreter','latex');
set(groot,'defaultAxesTickLabelInterpreter','latex');

figure(2); clf
plot(Ps.t, Ps.q_ref(1,:), 'LineWidth', 2); hold on
plot(Ps.t, Ps.q(1,:),     'r', 'LineWidth', 2);
grid on
title('Unutra\v{s}nja koordinata prvog zgloba $q_1$');
xlabel('vreme $t$ [s]');
ylabel('ugao [deg]');
legend({'referentna vrednost','ostvarena vrednost'}, 'Location','best');
%export_pdf_with_title(gcf);

figure(3); clf
plot(Ps.t, Ps.q_ref(2,:), 'LineWidth', 2); hold on
plot(Ps.t, Ps.q(2,:),     'r', 'LineWidth', 2);
grid on
title('Unutra\v{s}nja koordinata drugog zgloba $q_2$');
xlabel('vreme $t$ [s]');
ylabel('ugao [deg]');
legend({'referentna vrednost','ostvarena vrednost'}, 'Location','best');
%export_pdf_with_title(gcf);

figure(4); clf
plot(Ps.t, Ps.dq_ref(1,:), 'LineWidth', 2); hold on
plot(Ps.t, Ps.dq(1,:),     'r', 'LineWidth', 2);
grid on
title('Brzina zgloba $\dot{q}_1$');
xlabel('vreme $t$ [s]');
ylabel('brzina [deg/s]');
legend({'referentna vrednost','ostvarena vrednost'}, 'Location','best');
%export_pdf_with_title(gcf);

figure(5); clf
plot(Ps.t, Ps.dq_ref(2,:), 'LineWidth', 2); hold on
plot(Ps.t, Ps.dq(2,:),     'r', 'LineWidth', 2);
grid on
title('Brzina zgloba $\dot{q}_2$');
xlabel('vreme $t$ [s]');
ylabel('brzina [deg/s]');
legend({'referentna vrednost','ostvarena vrednost'}, 'Location','best');
%export_pdf_with_title(gcf);

figure(6); clf
plot(Ps.t, Ps.X_ref(1,:), 'LineWidth', 2); hold on
plot(Ps.t, Ps.X(1,:),     'r', 'LineWidth', 2);
grid on
title('Spolja\v{s}nja koordinata $x$');
xlabel('vreme $t$ [s]');
ylabel('pozicija [m]');
legend({'referentna vrednost','ostvarena vrednost'}, 'Location','best');
%export_pdf_with_title(gcf);

figure(7); clf
plot(Ps.t, Ps.X_ref(2,:), 'LineWidth', 2); hold on
plot(Ps.t, Ps.X(2,:),     'r', 'LineWidth', 2);
grid on
title('Spolja\v{s}nja koordinata $z$');
xlabel('vreme $t$ [s]');
ylabel('pozicija [m]');
legend({'referentna vrednost','ostvarena vrednost'}, 'Location','best');
%export_pdf_with_title(gcf);

figure(8); clf
plot(Ps.t, Ps.Tau(1,:), 'LineWidth', 2);
grid on
title('Pogonski moment prvog zgloba $\tau_1$');
xlabel('vreme $t$ [s]');
ylabel('moment [Nm]');
%export_pdf_with_title(gcf);

figure(9); clf
plot(Ps.t, Ps.Tau(2,:), 'LineWidth', 2);
grid on
title('Pogonski moment drugog zgloba $\tau_2$');
xlabel('vreme $t$ [s]');
ylabel('moment [Nm]');
%export_pdf_with_title(gcf);


figure(10); clf
tiledlayout(2,2, 'TileSpacing','compact', 'Padding','compact');

nexttile
plot(Ps.t, Ps.Tau_FF(1,:), 'LineWidth', 2); grid on
title('FF za prvi zglob ($\tau^{\mathrm{FF}}_1$)'); xlabel('vreme $t$ [s]'); ylabel('moment [Nm]');

nexttile
plot(Ps.t, Ps.Tau_FF(2,:), 'LineWidth', 2); grid on
title('FF za drugi zglob ($\tau^{\mathrm{FF}}_2$)'); xlabel('vreme $t$ [s]'); ylabel('moment [Nm]');

nexttile
plot(Ps.t, Ps.Tau_FB(1,:), 'LineWidth', 2); grid on
title('FB za prvi zglob ($\tau^{\mathrm{FB}}_1$)'); xlabel('vreme $t$ [s]'); ylabel('moment [Nm]');

nexttile
plot(Ps.t, Ps.Tau_FB(2,:), 'LineWidth', 2); grid on
title('FB za drugi zglob ($\tau^{\mathrm{FB}}_2$)'); xlabel('vreme $t$ [s]'); ylabel('moment [Nm]');

sgtitle('Komponente upravljanja: FF i FB', 'Interpreter','latex');
%export_pdf_with_title(gcf);   

