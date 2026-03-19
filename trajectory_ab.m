function [q_ab_ref, dq_ab_ref, ddq_ab_ref] = trajectory_ab(T,dt,q_ai,q_bf)
    Tf = 0.5*T;
    time = linspace(0,Tf,Tf/dt);
    q_ab_ref = zeros(2,length(time));
    dq_ab_ref = zeros(2,length(time));
    ddq_ab_ref = zeros(2,length(time));
    for i=1:length(time)
        q_ab_ref(:,i) = q_ai + (q_bf-q_ai)*(-2*(time(i)/Tf)^3+3*(time(i)/Tf)^2);
        dq_ab_ref(:,i) = (q_bf-q_ai)*(-6*(time(i)/Tf)^2+6*(time(i)/Tf)^1)/Tf;
        ddq_ab_ref(:,i) = (q_bf-q_ai)*(-12*(time(i)/Tf)^1+6)/Tf^2;
    end
end
