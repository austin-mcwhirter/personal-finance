# Max House Price

# Set up
using Pkg
Pkg.activate(".")
using ProjCharts
using TimeSeriesEcon
# using ProjUtils # need this for appendix charts
fixPlotly()
TimeSeriesEcon.setoption(:bdaily_creation_bias, :nearest)

# User inputs

# Home purchase variables
t = 52
amort = 25

# rates
rates_ws = Workspace()
rates_ws.rate_y5 = 0.0584
rates_ws.rate_y4 = 0.0599
rates_ws.rate_y3 = 0.0499
rates_ws.rate_y2 = 0.0509
rates_ws.rate_y1 = 0.0589
rates_ws.rate_vrm = 0.067

# Fixed Costs associated with home purchase
lawyer = 2000
furniture = 0
inspection = 500

# Consumption and savings
parents = 555000
rainy_day = 10000
wealth = 45000

# All costs and income expressed weekly to be more accurate
income = 93996.01 / 39 
consumption = 30358.57 / 39
condo = 380.71*12/t
tax = 418*12/t
mortgage = 277.66

srate = 1-(consumption+condo+tax+mortgage)/income


# Calculate down payment
down = wealth + parents - lawyer - inspection - furniture - rainy_day
# hp = down + 88000*2*3
new_tax = 6500/t

savings = income - consumption - condo - tax - mortgage
savings_ann = 30000

# Calculate principal of loan
# principal = hp - down

# Calculate biweekly mortgage cost
r = rates_ws.rate_y5/t
n = t*amort
# payment = ((r*(1+r)^n) / (((1+r)^n)-1)) * principal

# What's leftover?
# leftover = income - consumption - condo - tax - mortgage - payment*2 - new_tax
# leftover/income

# Maximum affordable payment and house price
payment_max = income - consumption - condo - tax - mortgage - new_tax - savings_ann/t
hp_max = down + (payment_max / ((r*(1+r)^n) / (((1+r)^n)-1)))
# 1.67 million, but no bank would loan us that much