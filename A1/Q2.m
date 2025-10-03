function newMean = UpdateMean (OldMean, NewDataValue, n)
    newMean=((OldMean*n)+NewDataValue)/(n+1);
end

function newMedian = UpdateMedian (oldMedian, NewDataValue, A, n)
    if(mod(n,2)==1)
        if(n==1)
            newMedian=(A(1)+NewDataValue)/2;
            return;
        end
        mid=(n+1)/2;
        if(NewDataValue<=A(mid-1)) 
            newMedian=(oldMedian+A(mid-1))/2;
        elseif(NewDataValue<=oldMedian && NewDataValue>A(mid-1))
            newMedian=(oldMedian+NewDataValue)/2;
        elseif(NewDataValue>oldMedian && NewDataValue<A(mid+1)) 
            newMedian=(oldMedian+NewDataValue)/2;
        elseif(NewDataValue>=A(mid+1))
            newMedian=(oldMedian+A(mid+1))/2;
        end
    else 
        ml=n/2;
        mr=(n/2)+1;
        if(NewDataValue<=A(ml))
            newMedian=A(ml);
        elseif(NewDataValue>A(ml) && NewDataValue<A(mr))
            newMedian=NewDataValue;
        elseif(NewDataValue>=A(mr))
            newMedian=A(mr);
        end
    end
end

function newStd = UpdateStd (OldMean, OldStd, NewMean, NewDataValue, n)
    sumSquareOld=(n-1)*(OldStd^2);
    sumSquareNew=sumSquareOld+n*((OldMean-NewMean)^2)+((NewDataValue-NewMean)^2);
    newStd = sqrt(sumSquareNew/n);
end


 