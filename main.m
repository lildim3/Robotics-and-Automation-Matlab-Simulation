clear
close all
clc
global m I l g Fint Tau

%% simulation parameters
t = 0;          % simulation time initialization
dt = 0.001;     % simulation step
T = 6;          % total simulation time       
lengthT = T/dt; % number of simulation steps
i = 1;          % simulation step 
g = 9.81;       % gravity acceleration
Fint = [0; 0];  % interaction force - external force

%% kinematics and dynamics parameters
l1 = 0.3;       % [m] length of the 1st link
l2 = 0.3;       % [m] length of the 2nd link
m1 = 2;         % [kg] mass of the 1st link
m2 = 2;         % [kg] mass of the 2nd link
I1 = m1*l1^2/3; % [kgm2] moment of inertia of the 1st link
I2 = m2*l2^2/3; % [kgm2] moment of inertia of the 2nd link
l = l1; m = m1; I = I1;

%% initial conditions
q = [pi/4; pi/4];           % initial position
dq = [0; 0];                % initial velocity
ddq = [0; 0];               % initial acceleration

% A-B-C
q_ai = q;
q_bf = inverse_kinematics(0.3,0,l);
q_cf = inverse_kinematics(0.3*sqrt(3),0,l);

%% trajectory planning 

[q_ab_ref, dq_ab_ref, ddq_ab_ref] = trajectory_ab(T,dt,q_ai,q_bf);
[q_bc_ref, dq_bc_ref, ddq_bc_ref] = trajectory_bc(T,dt,q_cf);
q_ref = [q_ab_ref, q_bc_ref]; 
dq_ref = [dq_ab_ref, dq_bc_ref];
ddq_ref = [ddq_ab_ref, ddq_bc_ref];

%% controller 
[Kp, Kd] = PD_parameters();

%% main loop  
while(t<T) 
    t = i*dt; 

    if (0.35*T <= t & t <= 0.4*T) 
        Fint = [-2; 0];
    elseif t> 0.4*T 
        Fint = [0; 0]; 
    end 
    
    J =matrix_kin(q,l);  
    J_ref =matrix_kin(q_ref(:,i),l);
    
    % q -> X 
    [X, dX] = forward_kinematics(q,dq,J,l);  
    %q_ref -> Xref 
    [X_ref, dX_ref] = forward_kinematics(q_ref(:,i),dq_ref(:,i),J_ref,l); 
    
    [H_kappa, C_kappa, G_kappa] = matrix_dyn(q,dq,m,l,I,g);  

    [Tau, Tau_FF, Tau_FB] = ...
    controller(q,dq, q_ref(:, i),dq_ref(:, i),ddq_ref,H_kappa,G_kappa,Kp,Kd); 
    Tau = Tau - J'*Fint; 
    
    Q_4 = [q; dq]; 
    options = odeset('RelTol',1e-2,'AbsTol',1e-3,'MaxOrder',3); 
    [tout,Q_4_out] = ode45(@int_2DoF,[t t+dt], Q_4, options); 
    Q_4 = Q_4_out(end,:)'; 
    q = Q_4(1:2); 
    dq = Q_4(3:4);  
    ddq = H_kappa\(Tau + J'*Fint -C_kappa*[dq(1); dq(2)] - G_kappa); 

    %visualisation 
    if mod(i,10)==0 
          figure(1)
          plot([0 l1*sin(q(1)) l1*sin(q(1))+l2*sin(q(1)+q(2))],...
              [0 l1*cos(q(1)) l1*cos(q(1))+l2*cos(q(1)+q(2))],... 
              '-rs','LineWidth',2,'MarkerEdgeColor','k','MarkerFaceColor','g','MarkerSize',10) 
          axis equal; 
          axis([0 0.5 0 0.5]); 
          title('2DoF robot') 
          ylabel('z position[m]') 
          xlabel('x position[m]') 
          grid 
          drawnow
          pause(0.1) 
     end 
     write_in_memory; 
     i = i+1; 
end 
plotting;