#trabalho de AOC eric de lima 
#entrar com o numero de termos da serie n que deve ser maior que zero
#caso nao for solicite novamente 
# e imprimir o valor de H
#H sendo 1*4-2+3*4-4+5*4-6+...
#cada multiplicação é um termo
#link : https://forms.gle/KwLKRFiXka1T3x8fA
#4?2+12?4+20?6+....
#(4?2)+(12?4)+(20?6)+
# pelo visto é assim, os impares multiplicam , os pares viram negativos e somam
# e os quatros permanecem 

# eu imagino que n = 1 seria (1 x 4) = 2

#primeiro coletar n
#depois verificar se é maior que 0
#caso nao seja pedir de novo, deve dar pra fazer isso num loop
#depois fazer loop do H
#depois imprimir


#$t1 n
#$t2 contador
#$t3 resultado
#$t4 numero par
#$t5 numero impar
#$t6 é

.data
msg1:.asciiz"\n qual o N?"#$t1
msg2:.asciiz"\n N tem que ser maior que zero"
msg3:.asciiz"\n resultado  = "#$t3
.text
main:
add $t2,$zero,$zero
#começa pedindo o numero
li $v0, 4
la $a0, msg1 #\n qual o N?"#$t1
syscall

li $v0,5
syscall
add $t1,$v0,0
#acaba de pedir o numero 


#verifica condições
ble $t1,$zero,L #caso <= 0
j F #isso pula pro F se os numeros nao forem iguais 
#acabou de verificar



L: #valor n menor que zero 
li $v0, 4
la $a0, msg2 #"\n N tem que ser maior que zero"
syscall
j main #começa tudo de novo
#fim do menor igual a zero


F: #caso o valor seja maior que zero 
#conta começa aqui





#começo das contas
blt $t2,$t1,conta
j mostrar

conta:
add $t2,$t2,1 #sobe o contador por 1

beq $t2,1,primeiro #primeiro vai pra sessão do primeiro la em baixo
#isso faz com que seja 1x4, caso especial

#par
mul $t4,$t2,2 #$st4 é semroe par então mutiplica contador por 2, ex na segunda mult ele vira 4
sub $t4,$t4,2 #subtrai 2 do $t4
sub $t3,$t3,$t4 #subtrai $t4 do total

impar:
mul $t5,$t2,2 #multiplica o contador por 2 e vai pro st5 impar
sub $t5,$t5,1 #tira um do st5
mul $t5,$t5,4 #multiplica ele por 4
add $t3,$t3,$t5 #adiciona total ao total mais o impar st5

j termina

primeiro: #quando n = 1
li $t5,4 #coloca 4 no $t5
add $t3,$t3,$t5 #soma $t5 ao st3

termina:
j F

mostrar:
li $v0,4
la $a0,msg3
syscall

li $v0,1
add $a0,$t3,0
syscall
#fim do maior que zero


