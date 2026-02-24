CREATE DATABASE db_quitanda;

USE db_quitanda;

CREATE TABLE tb_produtos(
	id BIGINT AUTO_INCREMENT, 
    nome VARCHAR(255) NOT NULL,
    quantidade INT,
    data_validade DATE,
    preco DECIMAL NOT NULL,
    PRIMARY KEY(id) -- Geralmente id que é a key primária.
);

inSERT InTO Tb_produtos(nOme, Quantidade, Data_validade, Preco)
VaLUES ("Tomate", 1000, "2026-02-24", 8.99); -- Desse jeito, o valor decimal preço será arredondado para 9 reais

inseRT INTo TB_produtos(nomE, quAntidade, daTa_validade, prEco)
vaLuES ("BaNana", 15000, "2026-03-04", 12.50),
	   ("moRango", 5000, "2026-03-14", 22.00),
       ("alFace", 500, "2026-03-01", 6.50),
       ("beTerraba", 4000, "2026-03-04", 9.50)
;
InseRT INTo TB_produtos(nomE, quAntidade, daTa_validade, prEco)
vaLuES ("KiWi", 1000, "2026-02-24", 8.99);

SeleCT * FrOm TB_produtos;
SeleCT * FrOm TB_produtos where id = 2;
SeleCT * FrOm TB_produtos where preco > 10.00;
SeleCT * FrOm TB_produtos where preco < 10.00;
SeleCT * FrOm TB_produtos where nome = "banana" or preco > 20.00;
SeleCT * FrOm TB_produtos where nome = "banana" and preco = 12.50;
SeleCT * FrOm TB_produtos where nome != "banana";
select nome, DATE_FORMAT(data_validade, '%d/%m/%Y') as Data_Validade, concat('R$ ', FORMAT(preco,2,'pt_BR')) as preco from tb_produtos; -- formatação dos dados das datas e dos preços.


DELETE FROM TB_produtos WHERE ID = 6;

UPDATE TB_produtos SET PREco = 8.99 WHERE ID = 1;

SET SQL_SAFE_UPDATES = 1;

-- comandos estruturais
ALTER TABLE TB_produtos MODIFY PREco DECIMAl(6, 2); -- altera a estrutura da tabela mas não corrige os valores

alter TABLe TB_Produtos add dESCricao varchAR (500);

ALter TABLe TB_Produtos changE DESCricao descricao_produto varchAR (500);

ALter TABLe TB_Produtos drop DESCricao_produto;
