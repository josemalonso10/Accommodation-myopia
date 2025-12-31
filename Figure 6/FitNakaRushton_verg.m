function [x,resnorm,residual,exitflag,xdata_fit,ydata_fit,R1] = FitNakaRushton_cp(xdata,ydata)
xmax = max(xdata);
%xdata = xdata/max(xdata);
%[a,ind] = max(ydata);
%mu = xdata(ind);
%sigma = 0.1;
%     b = min(ydata);
ymax = max(ydata);
ymin = min(ydata);
% ydata = ydata/ymax;
xdata=xdata(:);
ydata=ydata(:) - min(ydata);
%xdata = flipud(xdata);
%ydata = flipud(ydata);
vmax = max(ydata);
%     vmax = 1;
%n = 1;
n = 0.7;
half_sat = mean(ydata);
%     half_sat = 0.01;
% baseline=min(ydata);
baseline=0;
x0 = [vmax,n,half_sat,baseline];

options = optimset('MaxIter',10000,'MaxFunEvals',10000);
[x,resnorm,residual,exitflag] = lsqcurvefit(@NakaRushton4Fit,x0,xdata,ydata,[],[]);%,options);

R1=1-resnorm/SumOfSquares(ydata);


xdata_fit = linspace(0,xmax,10000);
%     ydata_fit = NakaRushton4Fit(x,xdata_fit);
ydata_fit = NakaRushton4Fit(x,xdata_fit)+ymin;
% ydata_fit = ydata_fit*ymax;
ydata_fit = single(ydata_fit);
end


function y = NakaRushton4Fit(x,xdata)
vmax = x(1);
n = x(2);
half_sat = x(3);
% baseline=x(4);
baseline=0;
% baseline= min(ydata);
jj = xdata;
y = baseline+vmax * ((power(jj,n))./((power(jj,n))+power(half_sat,n)));

% v = vmax*(i./(1+i));
end





