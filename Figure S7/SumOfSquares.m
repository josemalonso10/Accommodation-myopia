% calculate sum of squares of a group of data ydata
% different columns mean different conditions

function F = SumOfSquares(ydata)

sum_square=0;
ymean=mean(mean(ydata,1));
for i=1:size(ydata,2)
    sum_square=sum_square+sum((ydata(:,i)-ymean).^2);
end

F = sum_square;
