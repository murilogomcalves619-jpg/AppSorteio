import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      // Tira o tag de debug da aplicação no browser
      debugShowCheckedModeBanner: false,
      // Identidade visual do app 
      theme: ThemeData(
        primaryColor: const Color(0xFF6C63FF),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6C63FF)),
        appBarTheme: const AppBarTheme(
          elevation: 0,
          centerTitle: true,
          backgroundColor: Color(0xFF6C63FF),
          foregroundColor: Colors.white,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white
          ),
        )
      ),
      home: const MainApp(),
    )
  );
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  // Declaração das variaveis
  final TextEditingController _opcaoController = TextEditingController();
  String? _erroTexto;
  final List<String> _opcoes = [
  'Você não precisa ser o melhor, só precisa não desistir!',
  'Grandes resultados vêm de pequenas ações repetidas!',
  'A disciplina te leva onde a motivação não alcança!',
  'Cada dia é uma nova chance de melhorar!',
  'Você é mais forte do que pensa!',
  'Não espere o momento perfeito, faça o momento acontecer!',
  'O sucesso é a soma de esforços diários!',
  'Seu futuro depende do que você faz hoje!',
  'Desistir não acelera o resultado!',
  'Foco no processo, não só no resultado!',
  'Erros são parte do caminho, não o fim dele!',
  'A coragem vem depois do primeiro passo!'
  ]; // Lista vazia de texto

  final Random _random = Random();

  static const Color _roxo = Color.fromARGB(255, 12, 1, 228);
  static const Color _roxoClaro = Color.fromARGB(255, 215, 213, 245);
  static const Color _roxoMedio = Color.fromARGB(255, 214, 249, 255);
  static const Color _cinza = Color.fromARGB(255, 81, 179, 224);
  static const Color _vermelho = Color.fromARGB(255, 53, 229, 132);
  static const Color _verde = Color.fromARGB(255, 175, 238, 178);
  
  // Declaração das cores

  // Lógica do sorteio
  void _sortear() {
    if (_opcoes.isEmpty || _opcoes.length < 2) {
      return;
    }

    final int indice = _random.nextInt(_opcoes.length);
    final String sorteado = _opcoes[indice];

    mostrarResultado(sorteado);
    }

    

    
    // SNACKBAR
    // Alternativa mais leve e harmônica para aquele AlertDialog
    void mostrarErro(String mensagem) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar( 
        content: Row (
          children: [
            const Icon(Icons.warning_amber_rounded, color: Colors.white),
            const SizedBox(width: 12.0),
            Expanded(child: Text(mensagem)),
          ],
        ),
        backgroundColor: _vermelho,
        behavior: SnackBarBehavior.floating, // Flutuar acima do coteúdo
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
        duration: const Duration(seconds: 5),
        ),
      );
    }
    void _mostrarSucesso(String opcao) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row (
            children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 12.0),
            Expanded(child: Text('"%opcao" adicionada!')),
            ],
          ),
        ),
      );
    }
    // Criar método _adicionarOpcao sem parametro 
    void _adicionarOpcao() {
      final texto = _opcaoController.text.trim(); // trim remove espaços
      if (texto.isEmpty) {
        setState(() => _erroTexto = 'Digite ao menos uma opção'); 
        return;
      }
      if(_opcoes.contains(texto)) {
        setState(() => _erroTexto = 'Essa opção já foi adicionada'); {
        return;
        }
      }
      setState(() {
        _opcoes.add(texto);
        _erroTexto = null;
        _opcaoController.clear();
      });
      _mostrarSucesso(texto);
    }
    // Criar metodo _removerOpcao onde recebe um parametro inteiro nome index 
    void _removerOpcao(int index) {
      setState(() => _opcoes.removeAt(index));
    }

    @override
 Widget build(BuildContext context) {
   return Scaffold(
     backgroundColor: _roxoClaro,
 
     appBar: AppBar(
       title: const Text('Sorteador de Frases Motivacionais'),
       actions: [
         // Botão para limpar toda a lista
         if (_opcoes.isNotEmpty)
           IconButton(
             icon: const Icon(Icons.delete_sweep),
             tooltip: 'Limpar tudo',
             onPressed: () {
               showDialog(
                 context: context,
                 builder: (ctx) => AlertDialog(
                   title: const Text('Limpar lista?'),
                   content: const Text('Todas as opções serão removidas.'),
                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                   actions: [
                     TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
                     ElevatedButton(
                       onPressed: () {
                         setState(() => _opcoes.clear());
                         Navigator.pop(ctx);
                       },
                       style: ElevatedButton.styleFrom(backgroundColor: _vermelho, foregroundColor: Colors.white),
                       child: const Text('Limpar'),
                     ),
                   ],
                 ),
               );
             },
           ),
         Padding(
           padding: const EdgeInsets.only(right: 12),
           child: Center(
             child: Container(
               padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
               decoration: BoxDecoration(
                 color: Colors.white.withOpacity(0.25),
                 borderRadius: BorderRadius.circular(20),
               ),
               child: Text('${_opcoes.length} opções', style: const TextStyle(color: Colors.white, fontSize: 13)),
             ),
           ),
         ),
       ],
     ),
 
     body: SingleChildScrollView(
       padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
       child: Column(
         crossAxisAlignment: CrossAxisAlignment.stretch,
         children: [
 
           ClipRRect(
             borderRadius: BorderRadius.circular(24),
             child: Image.network(
               'imagem.png',
               height: 160,
               fit: BoxFit.cover,
               errorBuilder: (_, __, ___) => Container(
                 height: 160, color: _roxoMedio,
                 child: const Center(child: Text('🎲', style: TextStyle(fontSize: 64))),
               ),
             ),
           ),
 
           const SizedBox(height: 20),
 
           
 
           const SizedBox(height: 12),
 
           
 
           const SizedBox(height: 20),
 
          //  // Lista de opções
          //  if (_opcoes.isEmpty)
          //    Container(
          //      height: 90,
          //      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFEEEEEE))),
          //      child: const Center(child: Text('Nenhuma opção adicionada ainda', style: TextStyle(color: Color(0xFFAAAAAA), fontSize: 14))),
          //    )
          //  else
          //    ListView.builder(
          //      shrinkWrap: true,
          //      physics: const NeverScrollableScrollPhysics(),
          //      itemCount: _opcoes.length,
          //      itemBuilder: (context, index) {
          //        return Container(
          //          margin: const EdgeInsets.only(bottom: 8),
          //          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFEEEEEE))),
          //          child: ListTile(
          //            leading: CircleAvatar(
          //              backgroundColor: _roxoMedio,
          //              child: Text('${index + 1}', style: const TextStyle(color: _roxo, fontWeight: FontWeight.bold)),
          //            ),
          //            title: Text(_opcoes[index], style: const TextStyle(fontSize: 15)),
          //            trailing: IconButton(
          //              icon: const Icon(Icons.delete_outline, color: _vermelho),
          //              onPressed: () => _removerOpcao(index),
          //            ),
          //          ),
          //        );
          //      },
          //    ),
 
           const SizedBox(height: 24),
 
           // Botão Sortear — desabilitado se menos de 2 opções
           ElevatedButton.icon(
             // onPressed = null desabilita o botão visualmente
             onPressed: _opcoes.length >= 2 ? _sortear : null,
             icon: const Icon(Icons.shuffle, size: 22),
             label: Text(
               _opcoes.length < 2
                   ? 'Adicione ${2 - _opcoes.length} opção(ões)'
                   : 'SORTEAR',
               style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, letterSpacing: 1),
             ),
             style: ElevatedButton.styleFrom(
               backgroundColor: _roxo,
               foregroundColor: Colors.white,
               disabledBackgroundColor: const Color(0xFFBBBBBB),
               disabledForegroundColor: Colors.white,
               padding: const EdgeInsets.symmetric(vertical: 18),
               elevation: 4,
               shadowColor: _roxo.withOpacity(0.4),
               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
             ),
           ),
 
           const SizedBox(height: 24),
         ],
       ),
     ),
   );
 }




// ============================================================
 // ALERTDIALOG DE RESULTADO
 // showDialog = abre um popup modal sobre a tela
 // ============================================================
 void mostrarResultado(String resultado) {
   showDialog(
     context: context,
 
     // barrierDismissible: false = usuário precisa clicar no botão para fechar
     barrierDismissible: true,
 
     builder: (BuildContext dialogContext) {
       return AlertDialog(
         // Formato arredondado do dialog
         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
         backgroundColor: Colors.white,
 
         // Conteúdo do dialog
         content: Column(
           mainAxisSize: MainAxisSize.min, // ocupa só o espaço necessário
           children: [
             const SizedBox(height: 8),
 
             // Ícone de troféu
             Container(
               width: 80,
               height: 80,
               decoration: BoxDecoration(
                 color: _roxoMedio,
                 shape: BoxShape.circle,
               ),
               child: const Center(
                 child: Text('🎉', style: TextStyle(fontSize: 40)),
               ),
             ),
 
             const SizedBox(height: 16),
 
             const Text(
               'A decisão foi tomada!',
               style: TextStyle(fontSize: 14, color: _cinza),
               textAlign: TextAlign.center,
             ),
 
             const SizedBox(height: 8),
 
             // Resultado em destaque
             Text(
               resultado,
               style: const TextStyle(
                 fontSize: 28,
                 fontWeight: FontWeight.bold,
                 color: _roxo,
               ),
               textAlign: TextAlign.center,
             ),
 
             const SizedBox(height: 8),
           ],
         ),
 
         // Botões de ação do dialog
         actions: [
           // Botão secundário — sortear novamente
           TextButton(
             onPressed: () {
               // Navigator.pop = fecha o dialog atual
               Navigator.pop(dialogContext);
               // Sorteia de novo após fechar
               Future.delayed(const Duration(milliseconds: 200), _sortear);
             },
             child: const Text('Sortear novamente', style: TextStyle(color: _cinza)),
           ),
 
           // Botão primário — confirmar resultado
           ElevatedButton(
             onPressed: () => Navigator.pop(dialogContext),
             style: ElevatedButton.styleFrom(
               backgroundColor: _roxo,
               foregroundColor: Colors.white,
               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
             ),
             child: const Text('Ótimo!'),
           ),
         ],
       );
     },
   );
 }

}