## Finance Julia Project - Master File
# By Austin McWhirter
# This project builds a program which helps parce out optimal investing and personal finance strategies. It is for the purpose of understanding household behaviour, but mostly to just improve my skills in Julia

# The master file directs users to one of three modules: an investment comparison, a home purchase comparison or retirement planning

# Set up
using Pkg
Pkg.activate(".")
using TimeSeriesEcon
# using ProjUtils # need this for appendix charts
fixPlotly()
TimeSeriesEcon.setoption(:bdaily_creation_bias, :nearest)

# User inputs

# Home purchase variables
hp = 202000#189900#200192.33
t = 52
amort = 25

# rates
rates_ws = Workspace()
rates_ws.rate_y5 = 0.05
rates_ws.rate_y4 = 0.0554
rates_ws.rate_y3 = 0.0549
rates_ws.rate_y2 = 0.0569
rates_ws.rate_y1 = 0.0559
rates_ws.rate_vrm = 0.0685

# Fixed Costs associated with home purchase
lawyer = 2000
furniture = 10000
inspection = 500

# Consumption and savings
parents = 40000
rainy_day = 5000
wealth = 84000


# All costs and income expressed biweekly to be more accurate
income = 3813*12/26
saving = 250
grocery = 300
phone = 205.59*12/26
transit = 198*12/26
health = 784.32/26
condo = 487*12/26
tax = 2084.50/26
utilities = 150*12/26
insurance = 20*12/26

# the start date of the mortgage
startdate = "2023-06-30" 



