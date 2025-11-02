programa
{
    // Bibliotecas necessárias para o projeto
    inclua biblioteca Texto
    inclua biblioteca Calendario
    inclua biblioteca Util
    inclua biblioteca Tipos

    // --- VARIÁVEIS GLOBAIS ---
    real saldo = 1181.70 // Saldo ajustado para os dados fictícios
    cadeia extrato[100]
    inteiro numero_transacoes = 0
    const inteiro LIMITE_TEMPO = 30000 // Timeout de 30 segundos
    cadeia nome_usuario_global = ""
/*o saldo, sacar, retirar o extrato ou transferir dinheiro é*/
    funcao inicio()
    {  
     nome_usuario_global = nome() // <-- SALVE NA GLOBAL
     inteiro ultimo_momento_ativo =     Util.tempo_decorrido() 
        
        carregar_dados_ficticios() //Carrega o historico do extrato
        saudacao() //Exibe a saudação dinâmica
        inteiro operacao_escolhida
        logico continuar_executando = verdadeiro
        
          //Verificar o timeout
           enquanto (continuar_executando==verdadeiro) {
        escreva("\n--- MENU PRINCIPAL ---\n")
        escreva("1. Ver Saldo\n")
        escreva("2. Ver Extrato\n")
        escreva("3. Fazer Saque\n")
        escreva("4. Fazer Depósito\n")
        escreva("5. Transferência\n")
        escreva("6. Sair\n")
        escreva("Escolha uma opção: ")

        leia(operacao_escolhida)

        // calcula tempo de inatividade
       
        se ((Util.tempo_decorrido() - ultimo_momento_ativo) > LIMITE_TEMPO ) {
            escreva("\n----------------------------------------------------\n")
            escreva("      SESSÃO ENCERRADA POR INATIVIDADE\n")
            escreva("----------------------------------------------------\n")
            continuar_executando = falso
        } senao {
            ultimo_momento_ativo = Util.tempo_decorrido()
            // atualiza tempo ativo
           

            escolha (operacao_escolhida) {
                caso 1: verSaldo() pare
                caso 2: verExtrato() pare
                caso 3: fazerSaque() pare
                caso 4: fazerDeposito() pare
                caso 5: fazerTransferencia() pare
                caso 6:
                    sair()
                    continuar_executando = falso
                    pare
                caso contrario: erro()
            }
        }
    }
}
                        
                
    // --- FUNÇÕES PRINCIPAIS E AUXILIARES ---
     funcao cadeia nome(){
         cadeia nomeUsuario
         escreva("Informe o nome do usuário: ")
        leia(nomeUsuario)
        retorne nomeUsuario
     }
    funcao saudacao() {
        cadeia nome_us = nome_usuario_global

        inteiro hora_agora = hora()
        cadeia mensagem
        
        se (hora_agora >= 5 e hora_agora < 12) {
            mensagem = "Bom dia"
        } senao se (hora_agora >= 12 e hora_agora < 18) {
            mensagem = "Boa tarde"
        } senao {
            mensagem = "Boa noite"
        }
        escreva("----------------------------------------------------\n")
        escreva(mensagem, ", ", nome_us, "! É um prazer ter você por aqui!\n")
        escreva("----------------------------------------------------\n")
    }
    funcao inteiro hora() {
        // Retorna a hora em formato 24h, essencial para as regras de negócio
        retorne Calendario.hora_atual(falso)
    }
    funcao logico horario_permitido_transacao() {
        inteiro h = hora()
        se (h >= 22 ou h < 6) {
            escreva("\nERRO: Operação não permitida neste horário (entre 22h e 6h).\n")
            Util.aguarde(3000)
            retorne falso
        }
        retorne verdadeiro
    }
    funcao logico senhaAcesso() {
        
        inteiro senha_correta = 3589
        inteiro senha_digitada
        escreva("\nPara prosseguir, digite sua senha de 4 dígitos: ")
        leia(senha_digitada)
        se(senha_correta == senha_digitada){
            retorne verdadeiro 
        } senao{
            escreva("\nAcesso Negado. Senha Incorreta.\n")
            retorne falso 
         }
    }
     funcao verSaldo() {
     const inteiro MAX_TENTATIVAS = 3 // Limite de tentativas
    logico acesso_permitido = falso
     inteiro tentativas = 0
         enquanto (nao acesso_permitido e tentativas < MAX_TENTATIVAS) {
            se (senhaAcesso() == verdadeiro) {
                acesso_permitido = verdadeiro
            } senao {
                 tentativas++
                escreva("\nAcesso Negado. Senha Incorreta. Tentativas restantes: ", MAX_TENTATIVAS - tentativas, "\n")
                Util.aguarde(2000) // Aguarda um pouco antes de pedir novamente
            }
        }

        se(acesso_permitido){
            escreva("\nSeu saldo atual é: R$ ", saldo, "\n")
        }senao{
            escreva("\nNúmero máximo de tentativas excedido. Retornando ao menu principal.\n")
            Util.aguarde(2000) 
            inicio()
         }
    }
    
    funcao verExtrato() {
    const inteiro MAX_TENTATIVAS = 3 // Limite de tentativas
    logico acesso_permitido = falso
     inteiro tentativas = 0
            enquanto (nao acesso_permitido e tentativas < MAX_TENTATIVAS) {
            se (senhaAcesso() == verdadeiro) {
                acesso_permitido = verdadeiro
            } senao {
                tentativas++
                escreva("\nAcesso Negado. Senha Incorreta. Tentativas restantes: ", MAX_TENTATIVAS - tentativas, "\n")
                Util.aguarde(2000) // Aguarda um pouco antes de pedir novamente
            }
        }

            se (acesso_permitido) {
            
                escreva("\n----------------------------------------\n")
                escreva("               SEU EXTRATO\n")
                escreva("----------------------------------------\n")
                
                para (inteiro i = 0; i < numero_transacoes; i++) {
                    escreva(extrato[i], "\n")
                }
                
                escreva("----------------------------------------\n")
                escreva("SALDO FINAL: R$ ", saldo, "\n")
                escreva("----------------------------------------\n")
            }senao{
                escreva("\nNúmero máximo de tentativas excedido. Retornando ao menu principal.\n")
                Util.aguarde(2000) 
            inicio()
            }
     }
     funcao fazerSaque() {
     const inteiro MAX_TENTATIVAS = 3 // Limite de tentativas
    logico acesso_permitido = falso
     inteiro tentativas = 0
         enquanto (nao acesso_permitido e tentativas < MAX_TENTATIVAS) {
            se (senhaAcesso() == verdadeiro) {
                acesso_permitido = verdadeiro
            } senao {
                 tentativas++
                escreva("\nAcesso Negado. Senha Incorreta. Tentativas restantes: ", MAX_TENTATIVAS - tentativas, "\n")
                Util.aguarde(2000) // Aguarda um pouco antes de pedir novamente
            }
        }
        se(nao horario_permitido_transacao()){
            escreva("\nERRO: Saques não são permitidos neste horário (entre 22h e 6h).\n")
             Util.aguarde(10000)
            inicio()
        }

        se(acesso_permitido == verdadeiro){
            real saque
            escreva("Qual o valor para saque? R$ ")
            leia(saque)
            
            se (saque > saldo) {
                escreva("\nOperação não autorizada. Saldo insuficiente.\n")
                Util.aguarde(10000)
                inicio()
            } senao se (saque <= 0) {
                escreva("\nOperação não autorizada. O valor deve ser positivo.\n")
                Util.aguarde(10000)
                inicio()
            } senao {
                saldo -= saque 
                adicionar_transacao("Saque efetuado: - R$ " + Tipos.real_para_cadeia(saque))
                escreva("\nSaque realizado com sucesso!\n")
                fazerSaque()
             }
        } senao se(senhaAcesso() == falso){
            escreva("\nAcesso Negado. Senha Incorreta.\n")
            Util.aguarde(10000)
            fazerSaque()
          }
        
    }
    funcao fazerDeposito() {
            real deposito
            escreva("Qual o valor para depósito? R$ ")
            leia(deposito)
            
            se (deposito <= 0){
                escreva("\nOperação não autorizada. O valor deve ser positivo.\n")
            } senao {
                saldo += deposito
                adicionar_transacao("Depósito recebido: + R$ " + Tipos.real_para_cadeia(deposito))
                escreva("\nDepósito realizado com sucesso!\n")
              }
    }
    funcao fazerTransferencia() {
        se(hora() >= 22 ou hora() < 6){
            escreva("\nERRO: Transferências não são permitidas neste horário (entre 22h e 6h).\n")
             Util.aguarde(10000)
             inicio()
        }
            se(senhaAcesso() == verdadeiro) {
                real valor_transferencia
                cadeia conta_destino
                faca {
                    escreva("Digite o número da conta para a transferência (apenas números): ")
                    leia(conta_destino)
                    se (nao eh_numero(conta_destino)) {
                        escreva("\nERRO: Conta inválida. Por favor, digite apenas números.\n\n")
                    }
                } enquanto (nao eh_numero(conta_destino))
        
                    escreva("Qual o valor a ser transferido? R$ ")
                    leia(valor_transferencia)
        
                    se (valor_transferencia > saldo) {
                        escreva("\nOperação não autorizada. Saldo insuficiente.\n")
                         Util.aguarde(10000)
                         inicio()
                    } senao se (valor_transferencia <= 0) {
                        escreva("\nERRO: O valor da transferência deve ser positivo.\n")
                        Util.aguarde(10000)
                        inicio()
                    } senao {
                        saldo = saldo - valor_transferencia
                        adicionar_transacao("Transferência p/ conta " + conta_destino + ": - R$ " + Tipos.real_para_cadeia(valor_transferencia))
                        escreva("\nTransferência realizada com sucesso!\n")
                        }

              } senao se (senhaAcesso() == falso)
                Util.aguarde(10000)
                inicio()
    }
     funcao adicionar_transacao(cadeia descricao) {
        se (numero_transacoes < 100) {
            extrato[numero_transacoes] = descricao
            numero_transacoes++
        }
    }
    funcao carregar_dados_ficticios() {
        se (numero_transacoes == 0) {
            adicionar_transacao("Compra Mercado - R$ 55,80")
            adicionar_transacao("Salário Empresa X - R$ 1200,00")
            adicionar_transacao("Conta de Luz - R$ 112,50")
        }
    }
    funcao logico eh_numero(cadeia texto) {
            se (Texto.numero_caracteres(texto) == 0) { retorne falso }
            para (inteiro i = 0; i < Texto.numero_caracteres(texto); i++) {
                caracter c = Texto.obter_caracter(texto, i)
                se (c < '0' ou c > '9') { retorne falso }
            }
            retorne verdadeiro
    }
    funcao erro() {
        escreva("\nOpção Inválida! Por favor, escolha uma opção do menu.\n")
    }
    funcao sair(){
       
        
        inteiro hora_agora = hora()
        cadeia mensagem
        
        se (hora_agora >= 5 e hora_agora < 12) {
            mensagem = "Bom dia"
        } senao se (hora_agora >= 12 e hora_agora < 18) {
            mensagem = "Boa tarde"
        } senao {
            mensagem = "Boa noite"
        }
        escreva("------------------------------------------------------------------")
        escreva("\n"+ hora_agora + " "+ nome_usuario_global+ "! foi um prazer ter você por aqui!\n")
        escreva("------------------------------------------------------------------")
    }
}