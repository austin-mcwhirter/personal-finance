## Investment Master File
# The investment comparison master script


# First task: Construct program that compares the returns from GIC bonds vs. the return of investing in real estate over the same period (pre-payment)
# Variables needed:
# Principal remaining
# Interest Rate on mortgage
# Amortization
# Frequency of payments
# Bond interest rate

# Weekly Payment = Principal [ 0.0256/52*(1 + 0.0256/52)^#payments ] / [ (1 + 0.0256/52)^#payments – 1].

# Set up
using Pkg
Pkg.activate(".")
using ProjCharts
using TimeSeriesEcon

# initialize Variables
pr = 180000
n = 52
r = 0.0256/n
am = 15
nt = am*n
pay = pr * ((r*(1+r)^nt) / ((1+r)^nt - 1))
startdate = "2022-04-07"
prepay = 20000
prepay_date = "2025-03-01"
payoff_date = "2027-04-07"
gic = 0.034

pr_remaining = MVTSeries(weekly(startdate), (:noprepay, :prepay), [pr pr; zeros(nt,2)])
eq = MVTSeries(weekly(startdate), (:noprepay, :prepay), zeros(nt,2))
eq_cum = MVTSeries(weekly(startdate), (:noprepay, :prepay), zeros(nt,2))
ic = MVTSeries(weekly(startdate), (:noprepay, :prepay), zeros(nt,2))
ic_cum = MVTSeries(weekly(startdate), (:noprepay, :prepay), zeros(nt,2))

# Calculate total interest cost and equity earned across the entire amortization of the mortgage
for i in rangeof(eq)
    for j in (:noprepay, :prepay)
        
        ic[j][i] = pr_remaining[j][i] * r
        eq[j][i] = pay - ic[j][i]
        pr_remaining[j][i+1] = pr_remaining[j][i] - eq[j][i]
        ic_cum[j][i:end] .+= ic[j][i]
        eq_cum[j][i:end] .+= eq[j][i]

        if i == weekly(prepay_date) && j == :prepay
            pr_remaining[j][i+1] -= prepay
        end
            
    end
end

# Calculate interest cost saved by placing the prepayment 
ic_saved = ic_cum.noprepay - ic_cum.prepay

# Vs how much you make putting the money into a GIC for two years
gic_return = prepay*(1+gic)^2 - prepay

# which is better?
ic_saved[weekly(payoff_date)]- gic_return

