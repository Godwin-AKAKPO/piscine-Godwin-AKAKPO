from sympy import symbols, I, solve, im, re, simplify
import numpy as np

x=symbols('x')

#Expression de l'équation 
expression = x**3 - (4 - 11*I)*x**2 - (22 + 30*I)*x + (68 + 54*I)

#Section A
print("Section A")

#Question 1 : Vérification
val_exact = simplify(expression.subs(x, 2 + I))
print("Q1: Z = 2 + i est-il solution de l'équation:", val_exact==0)

#Question 2 : Résolution 
solutions = solve(expression,x)
print("\nQ2: Les solution des l'équation sont :")
print(solutions)

#Question 3 : Identiofication des zA; zB; zC
#Faisons un tri suivant les parties immaginaires 
solutions_triees = sorted(solutions, key=lambda s : float(im(s)) )
zC = solutions_triees[0]
zB = solutions_triees[1]
zA = solutions_triees[2]

print("\nQ3: Affixes identifiées :")
print("zA =", zA)
print("zB =", zB)
print("zC =", zC)

#Section B 
print("\nSection B")

#Question 4 : Affixe du point D 
zD = zC + (zC - zB)
print("\nQ4: Affixe du point D : ")
print("zD =", zD)

#Question 5 : Calcul des distances 
AB = float(abs(zB - zA))
BC = float(abs(zC - zB))
AC = float(abs(zC - zA))

print("\nQ5: Distance des côtés :  ")
print(f"AB = {AB:.4f}")
print(f"BC = {BC:.4f}")
print(f"AC = {AC:.4f}")

#Vérifions si le triangle est rectangle 
#Trions les distances
cotes  = sorted([AB, BC, AC])
#Vérifions Pythagore 
est_rectangle = abs((cotes[0]**2 + cotes[1]**2) - cotes[2]**2) < 1e-9 #Marge d'erreur

print("Le trinage ABC est-il rectangle :", est_rectangle)

#Question 6 : Aire deu quadrilatère ABCD 

#Coordonnées des points
A = (float(re(zA)), float(im(zA)))
B = (float(re(zB)), float(im(zB)))
C = (float(re(zC)), float(im(zC)))
D = (float(re(zD)), float(im(zD)))

#Utilisons la formule les lacets 
#Première surface
s1 = A[0]*B[1] + B[0]*C[1] + C[0]* D[1] + D[0]*A[1]

#Deuxième surface
s2 = A[1]*B[0] + B[1]*C[0] + C[1]* D[0] + D[1]*A[0]

aire = abs(s1 - s2) / 2

print("\nQ6 : Aire de la surface de ABCD ")
print("Aire de la surface du parrallélogramme :", round(aire,2))# Revise le Jour 3
