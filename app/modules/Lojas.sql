CREATE BOT "Loja"
CREATE TABLE Context() PREVENT DEFAULT

ON START {
    REPLY "Olá! Bem-vindo à Loja Kixi. Escreve ajuda para ver o que posso fazer."
}

ON MESSAGE {
    INSERT INTO Context()
    WHEN CONTAINS ("tchau", "adeus", "ate logo", "até logo", "ate amanha", "até amanhã", "xau") {
        REPLY "Obrigado pela visita! Volte sempre."
    } OTHERWISE {
        WHEN CONTAINS ("obrigado", "obrigada", "valeu", "obg") {
            REPLY "De nada! Estamos ao dispor."
        } OTHERWISE {
            WHEN CONTAINS ("atendente", "humano", "vendedor", "reclamacao", "reclamação", "falar com alguem") {
                REPLY "Vou passar-te a um colaborador. WhatsApp: +244 900 000 000."
            } OTHERWISE {
                WHEN CONTAINS ("ajuda", "menu", "opcoes", "opções", "o que fazes") {
                    REPLY "Posso ajudar com: produtos e preços, promoções, horário, localização, pagamento, entrega, encomendas e trocas."
                } OTHERWISE {
                    WHEN CONTAINS ("camisa", "camiseta", "t-shirt") {
                        REPLY "Camisetas: 5.000 Kz. Camisas: 8.000 Kz. Tamanhos P, M, G e GG."
                    } OTHERWISE {
                        WHEN CONTAINS ("calca", "calça", "jeans", "short") {
                            REPLY "Calças: 12.000 Kz. Shorts: 6.000 Kz. Tamanhos do 36 ao 46."
                        } OTHERWISE {
                            WHEN CONTAINS ("tenis", "ténis", "sapato", "sandalia", "sandália", "chinelo") {
                                REPLY "Ténis: 25.000 Kz. Sapatos: 30.000 Kz. Sandálias: 9.000 Kz."
                            } OTHERWISE {
                                WHEN CONTAINS ("preco", "preço", "quanto custa", "valor", "catalogo", "catálogo", "produto", "vendem") {
                                    SHOW CATALOG(catalogo.txt)
                                } OTHERWISE {
                                    WHEN CONTAINS ("promocao", "promoção", "desconto", "oferta", "saldo") {
                                        REPLY "Esta semana: 10% de desconto em compras acima de 30.000 Kz."
                                    } OTHERWISE {
                                        WHEN CONTAINS ("horario", "horário", "abre", "fecha", "aberto") {
                                            REPLY "Abrimos de segunda a sábado, das 8h às 18h. Domingo fechado."
                                        } OTHERWISE {
                                            WHEN CONTAINS ("onde", "morada", "localizacao", "localização", "endereco", "endereço", "como chegar") {
                                                REPLY "Estamos na Rua Principal, n.º 10, Luanda, ao lado do mercado."
                                            } OTHERWISE {
                                                WHEN CONTAINS ("pagar", "pagamento", "multicaixa", "transferencia", "transferência", "cartao", "cartão", "unitel money") {
                                                    REPLY "Aceitamos dinheiro, Multicaixa, transferência e Unitel Money."
                                                } OTHERWISE {
                                                    WHEN CONTAINS ("entrega", "entregam", "frete", "envio", "domicilio") {
                                                        REPLY "Entregamos em Luanda em 24 horas por 1.500 Kz. Acima de 50.000 Kz a entrega é grátis."
                                                    } OTHERWISE {
                                                        WHEN CONTAINS ("troca", "devolucao", "devolução", "devolver", "garantia") {
                                                            REPLY "Podes trocar em 7 dias, com a etiqueta e o talão."
                                                        } OTHERWISE {
                                                            WHEN CONTAINS ("encomenda", "comprar", "reservar", "quero") {
                                                                REPLY "Ótimo! Diz-me o produto, o tamanho e a tua zona, ou encomenda pelo WhatsApp: +244 900 000 000."
                                                            } OTHERWISE {
                                                                WHEN CONTAINS ("contacto", "telefone", "whatsapp", "numero", "número") {
                                                                    REPLY "WhatsApp e telefone: +244 900 000 000."
                                                                } OTHERWISE {
                                                                    WHEN CONTAINS ("bom dia", "boa tarde", "boa noite", "ola", "olá", "boas") {
                                                                        REPLY "Olá! Bem-vindo à Loja Kixi. Em que posso ajudar?"
                                                                    } OTHERWISE {
                                                                        REPLY "Não percebi bem. Escreve ajuda para ver o que posso fazer."
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}

RUN BOT
