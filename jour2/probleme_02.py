from math import comb
from scipy.stats import hypergeom

#Définition des variables
N = 200 
K = 120 
n = 3

#Question 1 
p1 = comb(120, 2) / comb(200, 3)
print("\nQ1 :", round(p1, 4))

#Question 2 
p2 = (comb(30, 1) * comb(170, 2)) / comb(200, 3)
print("\nQ2 :", round(p2, 4))

#Question 3 

loi = hypergeom(N, K, n)

esperance = loi.mean()
variance = loi.var()

print("\nQ3:")
print("Experance E(X) =", esperance)
print("Variance V(X) = ", variance)

#Question 4 
p4 = loi.sf(1)

print("\nQ4 = ", round(p4, 4))