programa {
  const inteiro MAX_MEMBROS = 4 

  cadeia membros[MAX_MEMBROS][2]
  real saldosCreditos[MAX_MEMBROS]
  inteiro totalMembros = 0 
  logico logado = falso 
  cadeia atualMembros = ""

  funcao cadastrarMembros(){
  se(totalMembros >= MAX_MEMBROS){
    escreva("Limite de membros matriculados atingidos! \n")
  }senao{
    escreva("Digite seu nome para o cadastro:  \n")
    leia(membros[totalMembros][0])
    escreva("Digite sua senha para o cadastro:  \n")
    leia(membros[totalMembros][1])
    saldosCreditos[totalMembros] = 0
    totalMembros = totalMembros + 1
    escreva("Membro cadastrado com sucesso!!Bem vindo a academia \n")
   }
  }
  
  funcao logico login(){
    cadeia nome, senha
    para(inteiro tentativas = 1; tentativas <= 3; tentativas++){
      escreva("Digite o nome do membro: ")
      leia(nome)
      escreva("Digite a senha do membro: ")
      leia(senha)

      para(inteiro i = 0; i < totalMembros; i++){
        se(membros[i][0] == nome e membros[i][1] == senha){
          atualMembros = nome
          logado = verdadeiro 
          escreva("Cadastro efetuado com sucesso!! \n")
          retorne verdadeiro
        }
      }
      se(tentativas < 3){
        escreva("Nome ou número de matrícula incorretos. \n")
        se(tentativas == 2){
          escreva("Pay attention,resta apenas uma tentativa!! \n")
        }
      }
    }
    escreva("Número máximo de tentativas atingido!! Cancelando Cadastro. \n")
    retorne falso
  }
  funcao inteiro encontrarIndiceMembros(cadeia nome){
    para(inteiro i = 0; i < totalMembros; i++){
      se(membros[i][0] == nome){
        retorne i
      }
    }
    retorne -1
  }
  funcao real escolhaAula(){
    inteiro indice = encontrarIndiceMembros(atualMembros)
    se(indice == -1){
      escreva("Erro: Matrícula não encontrada. \n")
      retorne 0
    }
    real valor
    escreva("Digite o valor para fazer seu crédito: R$ ") 
    leia (valor )
    se (valor > 0){
    saldosCreditos[indice] = saldosCreditos[indice] + valor 
    escreva (" Crédito realizado com sucesso!\n")
    }senao{
    escreva (" Crédito invalido! \n")
   }
   retorne saldosCreditos[indice]
  }
funcao real gastarCreditos(){
  inteiro indice = encontrarIndiceMembros(atualMembros)
  se (indice == -1){
  escreva ("Erro: Membro não cadastrado. \n")
  retorne 0
}
 real aulas
 escreva("Aula disponíveis\n",
        "Yoga - R$ 210,00\n",
        "Natação - R$ 350,00\n",
        "Musculação - R$ 200,00\n",
        "Fit Dance - R$ 80,00\n",
        "Box - R$ 125,99\n",
        "Spinning - R$ 99,99\n",
        "Tênis - R$ 75,00\n",
        "Pilates - R$ 180,00\n",
        "Jump - R$ 94,99\n",
        "Hidroginástica - R$ 300,00\n")
 escreva ("Digite o valor do crédito para compra: R$  ")
 leia (aulas)
 se (aulas > 0 e aulas <= saldosCreditos[indice]){
  saldosCreditos[indice]= saldosCreditos[indice] - aulas 
   escreva ("Compra realizada com sucesso! \n")
 }senao {
 escreva ("Compra inválida!Verifique o valor. \n")
 }
 retorne saldosCreditos[indice]
}
 funcao real exibirCredito(){
 inteiro indice = encontrarIndiceMembros(atualMembros) 
 se (indice == -1){
  escreva ("Erro: Cadastro não encontrado. \n")
  retorne 0
 }
 escreva ( "Seu crédito atual é: ", saldosCreditos[indice], "\n")
 retorne saldosCreditos[indice]
 } 

  funcao menuSistema(){
    inteiro opcao

    faca {
      escreva("\n Menu do Sistema: \n")
      escreva("1 - Depósito de créditos \n")
      escreva("2 - Saque de créditos \n")
      escreva("3 - Exibir créditos \n")
      escreva("4 - Sair \n")
      escreva("Escolha uma opção: ")
      leia(opcao)

      escolha( opcao){
        caso 1:
       escolhaAula()
       pare
        caso 2:
       gastarCreditos()
       pare
        caso 3:
       exibirCredito()
       pare
        caso 4:
       escreva("Sistema encerrado,obrigada pelo acesso! \n")
       logado = falso
       pare
       caso contrario:
       escreva("Tente novamente mais tarde! \n")
      }
    }enquanto ( logado)
  }

  funcao inicio() {
    inteiro opcao
    faca {
      escreva("\n ---- BEM_VINDO AO SISTEMA DA ACADEMIA ----\n")
      escreva("1 - Cadastrar membro \n")
      escreva("2 - Fazer login  \n")
      escreva("3 - Sair do sistema \n")
      escreva("Escolha uma opção: ")
       leia(opcao)

       escolha (opcao){
        caso 1: 
        cadastrarMembros()
         pare
        caso 2:
         se(login()){
          menuSistema()
        }
         pare
        caso 3:
        escreva("Encerramento do sistema \n")
         pare
        caso contrario:
        escreva("Opção invalida. \n")
       }
     }enquanto(opcao !=3)
    }
}
