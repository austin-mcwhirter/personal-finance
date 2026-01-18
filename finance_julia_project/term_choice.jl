## Term Choice 
# Calculate which term is best

# initialize time series variables
terms = [:y1, :y2, :y3, :y4, :y5, :vrm]
pr_init = zeros(1, length(terms))
pr_init .= principal
pr_remaining = MVTSeries(weekly(startdate), (terms), [pr_init; zeros(n,length(terms))])
eq = MVTSeries(weekly(startdate), (terms), zeros(n,length(terms)))
eq_cum = MVTSeries(weekly(startdate), (terms), zeros(n,length(terms)))
ic = MVTSeries(weekly(startdate), (terms), zeros(n,length(terms)))
ic_cum = MVTSeries(weekly(startdate), (terms), zeros(n,length(terms)))

# set up rates matrix
r = MVTSeries(weekly(startdate), (terms), zeros(n,length(terms)))
for i in terms
    tmp = Symbol("rate_"*string(i))
    r[i].values .= rates_ws[tmp]
end

## ENTER ASSUME RATE PROFILE HERE ##
# r.vrm = ...

r.y1[first(rangeof(r.y1))+52:last(rangeof(r.y1))] = r.vrm .+ 0.0025
r.y2[first(rangeof(r.y1))+52*2:last(rangeof(r.y1))] = r.vrm .+ 0.0025
r.y3[first(rangeof(r.y1))+52*3:last(rangeof(r.y1))] = r.vrm .+ 0.0025
r.y4[first(rangeof(r.y1))+52*4:last(rangeof(r.y1))] = r.vrm .+ 0.0025
r.y5[first(rangeof(r.y1))+52*5:last(rangeof(r.y1))] = r.vrm .+ 0.0025

# Set up weekly payments matrix
pay = MVTSeries(weekly(startdate), (terms), zeros(n,length(terms)))
for i in terms
    tmp = Symbol("rate_"*string(i))
    pay[i].values .= ((rates_ws[tmp]/t * (1 + rates_ws[tmp]/t)^n) / (((1 + rates_ws[tmp]/t)^n) - 1)) * principal
end

# Weekly payments are fixed over the duration of a contract. We will assume the contract lasts for however many years the rate is for, and then each subsequent contract will be 5 years long.
# Here we will define a MVTSeries of dummies telling us when to recalculate the weekly payment.
refi_dummy = MVTSeries(weekly(startdate), (terms), zeros(n,length(terms)))
refi_dummy.y1[first(rangeof(r.y1))+52] = 1
refi_dummy.y2[first(rangeof(r.y1))+52*2] = 1
refi_dummy.y3[first(rangeof(r.y1))+52*3] = 1
refi_dummy.y4[first(rangeof(r.y1))+52*4] = 1
refi_dummy.y5[first(rangeof(r.y1))+52*5] = 1
refi_dummy.vrm[first(rangeof(r.y1))+52*5] = 1
for i in 52*5+1:n
    for j in terms
        if refi_dummy[j][i-52*5] == 1
            refi_dummy[j][i] = 1
        end
    end
end

# Calculate total interest cost and equity earned across the entire amortization of the mortgage
for i in rangeof(eq)
    for j in terms
        
        if refi_dummy[j][i] == 1
            pay[j][i:end] .= ((r[j][i]/t*(1+r[j][i]/t)^n) / (((1+r[j][i]/t)^n)-1)) * pr_remaining[j][i]
        end

        ic[j][i] = pr_remaining[j][i] * (r[j][i] / t)
        eq[j][i] = pay[j][i] - ic[j][i]
        pr_remaining[j][i+1] = pr_remaining[j][i] - eq[j][i]
        ic_cum[j][i:end] .+= ic[j][i]
        eq_cum[j][i:end] .+= eq[j][i]
            
    end
end