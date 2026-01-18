## Budget.jl
# This program calculates out a budget given a home purchase, and the income, spending and saving behaviour of the household

# Calculate down payment
down = wealth + parents - lawyer - inspection - furniture - rainy_day
# down = 102000

# Calculate principal of loan
principal = hp - down

# Calculate biweekly mortgage cost
r = rates_ws.rate_y5/t
n = t*amort
payment = ((r*(1+r)^n) / (((1+r)^n)-1)) * principal

# Calculate luxury spending budget every two weeks, then convert to monthly
luxuries = income - payment*2 - saving - grocery - phone - transit - health - condo - tax - utilities - insurance
luxuries_monthly = luxuries * 26 / 12

# Given an "ideal luxury spending", calculate the highest priced condo that is affordable
luxuries = 700 * 12 / 26
payment_max = (income - saving - grocery - phone - transit - health - condo - tax - utilities - insurance - luxuries) / 2
hp_max = down + (payment_max / ((r*(1+r)^n) / (((1+r)^n)-1)))



