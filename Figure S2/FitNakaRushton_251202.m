function [x,resnorm,residual,exitflag,xdata_fit,ydata_fit,R1,half_sat] = FitNakaRushton_cp_160726(xdata,ydata)
xdata=xdata(:);

xmax = max(xdata);
xmin = min(xdata);
ymax = max(ydata);
ydata = ydata/ymax;
ydata=ydata(:);
vmax = max(ydata);

n = 1;
half_sat = 5;
baseline=min(ydata);
x0 = [vmax,n,half_sat,baseline];
options = optimset('MaxIter',100,'MaxFunEvals',100);

LB = [];
UB = [];

[x,resnorm,residual,exitflag] = lsqcurvefit(@NakaRushton4Fit,x0,xdata,ydata,LB,UB);

R1=1-resnorm/SumOfSquares(ydata);

xdata_fit = linspace(xmin,xmax,100);
ydata_fit = NakaRushton4Fit(x,xdata_fit);
ydata_fit = ydata_fit*ymax;
ydata_fit = single(ydata_fit);
end

function y = NakaRushton4Fit(x,xdata)
vmax = x(1);
n = x(2);
half_sat = x(3);
baseline=x(4);
jj = xdata;
y = baseline+vmax * ((power(jj,n))./((power(jj,n))+power(half_sat,n)));
end





