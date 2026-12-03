#INCLUDE "rwmake.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"   
#DEFINE ENTER CHR(13)+CHR(10)

/*
Autor: Carlos Henrique Abrantes Santana
Data: 08/10/2026
Descrição: Ponto de entrada para validar acessos aos usuários na rotina de produto MATA010
*/
User Function MTA010MNU()
Local _cUsuario := AllTrim(GetMV("MV_USRPROD",.F.,'000000|000320|000413')) // Contém o ID de usuários
Local _lAcesso  := Alltrim(RetCodUsr()) $ _cUsuario

//Verifica se usuário está no parâmetro
If _lAcesso
	aRotina	:= {{OemToAnsi("Pesquisar") 	,"AxPesqui"			, 0 , 1, 0, .F.},;  //"Pesquisar"
				{OemtoAnsi("Visualizar") 	,"A010Visul"		, 0 , 2, 0, NIL},;	//"Visualizar"
				{OemtoAnsi("Incluir") 		,"A010Inclui"		, 0 , 3, 0, NIL},;	//"Incluir"
				{OemtoAnsi("Alterar") 		,"A010Altera"		, 0 , 4, 2, NIL},; 	//"Alterar"
				{OemtoAnsi("Excluir") 		,"Mata010Deleta"	, 0 , 5, 1, NIL},;	//"Excluir"
				{OemtoAnsi("Consulta") 		,"A010Consul"		, 0 , 2, 0, .F.},;  //"Consulta"
				{OemtoAnsi("Copia") 		,"A010Copia"      	, 0 , 4, 0, NIL}}   //"Copia"	
Else
	aRotina	:= {{OemToAnsi("Pesquisar")     ,"AxPesqui"		    , 0 , 1, 0, .F.},;  //"Pesquisar"
				{OemtoAnsi("Visualizar")    ,"A010Visul"		, 0 , 2, 0, NIL},;  //"Visualizar"
				{OemtoAnsi("Consulta")      ,"A010Consul"		, 0 , 2, 0, .F.}}	//"Consulta"
			//	{OemtoAnsi("Copia") 	    ,"A010Copia"        , 0 , 4, 0, NIL}}   //"Copia"	
Endif

aAdd(aRotina,{OemtoAnsi("Facilitador"), "A010WizFac",  0, 4, 2, .F.})			  
//aAdd(aRotina,{OemtoAnsi("@ Log Nf P3"), "u_xSNNFP3()", 0, 4, 2, .F.})			  

aAdd(aRotina,{'@ Filtro Produto <F8>','u_z060FilLeg()', 0, 1, 0, NIL})
SetKey(VK_F8 ,{|| u_z060FilLeg() })

Return (aRotina)  

/*
Autor: Carlos Henrique Abrantes Santana
Data: 08/10/2026
Descrição: Rotina para filtrar browser 
*/
User Function z060FilLeg
Local _cFilter  := ""
Local _cFilProd := Space(60)
Local _oFilProd
Local _oDlg2

DEFINE MSDIALOG _oDlg2 FROM 0,0 TO 110,275 TITLE "Sunnyvale" PIXEL
	@ 07,04 SAY "Consulta Produto" PIXEL OF _oDlg2
	@ 17,04 MSGET _oFilProd VAR _cFilProd Picture("@!") SIZE 130,10 OF _oDlg2 PIXEL ON CHANGE(_oDlg2:End()) 
    
    @ 40,04 BUTTON _oBtnTria PROMPT "Consulta" 	SIZE 035, 010 OF _oDlg2 ACTION(_oDlg2:End())     PIXEL
ACTIVATE MSDIALOG _oDlg2 CENTERED

_cFilter := u_gBrwLoad('010',@_cFilProd)

//Funcão para filtro do browser
u_gBrwFil('SB1', _cFilter)

Return
