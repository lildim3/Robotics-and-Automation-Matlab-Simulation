function [q_bc_ref, dq_bc_ref, ddq_bc_ref] = trajectory_bc(T,dt,q_cf)
    Tf = 0.5*T;
    time = linspace(0,Tf,Tf/dt);
    q_bc_ref = zeros(2, length(time));
    dq_bc_ref = zeros(2, length(time));
    ddq_bc_ref = zeros(2, length(time));
    for i = 1:length(time)
        q_bc_ref(:,i) = q_cf;
    end
end
