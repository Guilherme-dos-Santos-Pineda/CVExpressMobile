import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:typed_data';

class CVGeneratorPage extends StatefulWidget {
  const CVGeneratorPage({super.key});

  @override
  State<CVGeneratorPage> createState() => _CVGeneratorPageState();
}

class _CVGeneratorPageState extends State<CVGeneratorPage> {
  final PageController _pageController = PageController();
  int _currentStep = 0;
  final int _totalSteps = 6;

  // Controllers para os formulários
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _telefoneController = TextEditingController();
  final TextEditingController _enderecoController = TextEditingController();
  final TextEditingController _linkedinController = TextEditingController();
  final TextEditingController _perfilController = TextEditingController();
  final TextEditingController _jobTitleController = TextEditingController();
  final TextEditingController _jobDescriptionController =
      TextEditingController();

  static const String _apiUrl =
      'https://api.groq.com/openai/v1/chat/completions';
  static const String _apiKey = '';

  List<Map<String, String>> experiencias = [];
  List<Map<String, String>> educacao = [];
  List<String> habilidades = [];

  String? _aiRecommendations;
  bool _useAI = false;
  bool _isLoadingAI = false;
  String _selectedTemplate = 'modern';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gerador de CV'),
        backgroundColor: const Color(0xFF2563EB),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          _buildProgressIndicator(),
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentStep = index;
                });
              },
              children: [
                _buildDadosPessoaisStep(),
                _buildPerfilStep(),
                _buildExperienciaStep(),
                _buildEducacaoStep(),
                _buildHabilidadesStep(),
                _buildJobAnalysisStep(),
              ],
            ),
          ),
          _buildNavigationButtons(),
        ],
      ),
    );
  }

  Widget _buildProgressIndicator() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.grey[50],
      child: Column(
        children: [
          Row(
            children: List.generate(_totalSteps, (index) {
              return Expanded(
                child: Container(
                  height: 4,
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  decoration: BoxDecoration(
                    color: index <= _currentStep
                        ? const Color(0xFF2563EB)
                        : Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 8),
          Text(
            'Passo ${_currentStep + 1} de $_totalSteps',
            style: const TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildDadosPessoaisStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Dados Pessoais',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Vamos começar com suas informações básicas',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 32),
          _buildTextField('Nome completo', _nomeController, Icons.person),
          const SizedBox(height: 16),
          _buildTextField('E-mail', _emailController, Icons.email),
          const SizedBox(height: 16),
          _buildTextField('Telefone', _telefoneController, Icons.phone),
          const SizedBox(height: 16),
          _buildTextField('Endereço', _enderecoController, Icons.location_on),
          const SizedBox(height: 16),
          _buildTextField(
            'LinkedIn (opcional)',
            _linkedinController,
            Icons.link,
          ),
        ],
      ),
    );
  }

  Widget _buildPerfilStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Perfil Profissional',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Descreva seu perfil profissional em poucas linhas',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 32),
          TextField(
            controller: _perfilController,
            maxLines: 6,
            decoration: InputDecoration(
              labelText: 'Resumo profissional',
              hintText:
                  'Ex: Profissional experiente em desenvolvimento mobile com Flutter...',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              alignLabelWithHint: true,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExperienciaStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Experiência Profissional',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Add suas experiências de trabalho',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
              ElevatedButton.icon(
                onPressed: _addExperiencia,
                icon: const Icon(Icons.add),
                label: const Text('Add'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2563EB),
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          ...experiencias.asMap().entries.map((entry) {
            int index = entry.key;
            Map<String, String> exp = entry.value;
            return _buildExperienciaCard(exp, index);
          }).toList(),
          if (experiencias.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Column(
                children: [
                  Icon(Icons.work_outline, size: 48, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'Nenhuma experiência adicionada',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildEducacaoStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Educação',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Add sua formação acadêmica',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
              ElevatedButton.icon(
                onPressed: _addEducacao,
                icon: const Icon(Icons.add),
                label: const Text('Add'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2563EB),
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          ...educacao.asMap().entries.map((entry) {
            int index = entry.key;
            Map<String, String> edu = entry.value;
            return _buildEducacaoCard(edu, index);
          }).toList(),
          if (educacao.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Column(
                children: [
                  Icon(Icons.school_outlined, size: 48, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'Nenhuma formação adicionada',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildHabilidadesStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Habilidades',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Add suas principais competências',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
              ElevatedButton.icon(
                onPressed: _addHabilidade,
                icon: const Icon(Icons.add),
                label: const Text('Add'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2563EB),
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: habilidades.asMap().entries.map((entry) {
              int index = entry.key;
              String habilidade = entry.value;
              return Chip(
                label: Text(habilidade),
                deleteIcon: const Icon(Icons.close, size: 18),
                onDeleted: () {
                  setState(() {
                    habilidades.removeAt(index);
                  });
                },
                backgroundColor: const Color(0xFFEBF4FF),
                labelStyle: const TextStyle(color: Color(0xFF2563EB)),
              );
            }).toList(),
          ),
          if (habilidades.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Column(
                children: [
                  Icon(Icons.star_outline, size: 48, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'Nenhuma habilidade adicionada',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildJobAnalysisStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // const Text(
          //   'Análise da Vaga (Opcional)',
          //   style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          // ),
          // const SizedBox(height: 8),
          // const Text(
          //   'Nossa IA pode otimizar seu currículo para uma vaga específica',
          //   style: TextStyle(fontSize: 16, color: Colors.grey),
          // ),
          // const SizedBox(height: 24),

          // // Toggle para usar IA
          // Container(
          //   padding: const EdgeInsets.all(16),
          //   decoration: BoxDecoration(
          //     color: Colors.blue[50],
          //     borderRadius: BorderRadius.circular(12),
          //     border: Border.all(color: Colors.blue[200]!),
          //   ),
          //   child: Row(
          //     children: [
          //       Container(
          //         padding: const EdgeInsets.all(8),
          //         decoration: BoxDecoration(
          //           color: Colors.blue[100],
          //           borderRadius: BorderRadius.circular(8),
          //         ),
          //         child: Icon(
          //           Icons.smart_toy,
          //           color: Colors.blue[700],
          //           size: 24,
          //         ),
          //       ),
          //       const SizedBox(width: 12),
          //       Expanded(
          //         child: Column(
          //           crossAxisAlignment: CrossAxisAlignment.start,
          //           children: [
          //             Text(
          //               'Otimização com IA',
          //               style: TextStyle(
          //                 fontWeight: FontWeight.bold,
          //                 color: Colors.blue[800],
          //                 fontSize: 16,
          //               ),
          //             ),
          //             const SizedBox(height: 4),
          //             const Text(
          //               'Use nossa IA para adaptar seu currículo à vaga desejada',
          //               style: TextStyle(fontSize: 14, color: Colors.blue),
          //             ),
          //           ],
          //         ),
          //       ),
          //       Switch(
          //         value: _useAI,
          //         onChanged: (value) {
          //           setState(() {
          //             _useAI = value;
          //             if (!value) {
          //               _aiRecommendations = null;
          //               _jobTitleController.clear();
          //               _jobDescriptionController.clear();
          //             }
          //           });
          //         },
          //         activeColor: const Color(0xFF2563EB),
          //       ),
          //     ],
          //   ),
          // ),

          // if (_useAI) ...[
          //   const SizedBox(height: 24),
          //   _buildTextField('Título da vaga', _jobTitleController, Icons.work),
          //   const SizedBox(height: 16),
          //   TextField(
          //     controller: _jobDescriptionController,
          //     maxLines: 8,
          //     decoration: InputDecoration(
          //       labelText: 'Descrição da vaga *',
          //       hintText:
          //           'Cole aqui a descrição completa da vaga, incluindo requisitos, responsabilidades e qualificações desejadas...',
          //       border: OutlineInputBorder(
          //         borderRadius: BorderRadius.circular(8),
          //       ),
          //       alignLabelWithHint: true,
          //     ),
          //   ),
          //   const SizedBox(height: 16),

          //   // Botão para analisar com IA
          //   SizedBox(
          //     width: double.infinity,
          //     child: ElevatedButton.icon(
          //       onPressed: _canAnalyzeWithAI() ? _analyzeWithAI : null,
          //       icon: _isLoadingAI
          //           ? const SizedBox(
          //               width: 16,
          //               height: 16,
          //               child: CircularProgressIndicator(
          //                 strokeWidth: 2,
          //                 valueColor: AlwaysStoppedAnimation<Color>(
          //                   Colors.white,
          //                 ),
          //               ),
          //             )
          //           : const Icon(Icons.psychology),
          //       label: Text(_isLoadingAI ? 'Analisando...' : 'Analisar com IA'),
          //       style: ElevatedButton.styleFrom(
          //         backgroundColor: const Color(0xFF10B981),
          //         foregroundColor: Colors.white,
          //         padding: const EdgeInsets.symmetric(vertical: 12),
          //         shape: RoundedRectangleBorder(
          //           borderRadius: BorderRadius.circular(8),
          //         ),
          //       ),
          //     ),
          //   ),

          //   if (_aiRecommendations != null) ...[
          //     const SizedBox(height: 16),
          //     Container(
          //       padding: const EdgeInsets.all(16),
          //       decoration: BoxDecoration(
          //         color: Colors.green[50],
          //         borderRadius: BorderRadius.circular(12),
          //         border: Border.all(color: Colors.green[200]!),
          //       ),
          //       child: Column(
          //         crossAxisAlignment: CrossAxisAlignment.start,
          //         children: [
          //           Row(
          //             children: [
          //               Container(
          //                 padding: const EdgeInsets.all(6),
          //                 decoration: BoxDecoration(
          //                   color: Colors.green[100],
          //                   borderRadius: BorderRadius.circular(6),
          //                 ),
          //                 child: Icon(
          //                   Icons.lightbulb,
          //                   color: Colors.green[700],
          //                   size: 20,
          //                 ),
          //               ),
          //               const SizedBox(width: 8),
          //               Text(
          //                 'Recomendações da IA',
          //                 style: TextStyle(
          //                   fontWeight: FontWeight.bold,
          //                   color: Colors.green[800],
          //                   fontSize: 16,
          //                 ),
          //               ),
          //             ],
          //           ),
          //           const SizedBox(height: 12),
          //           Text(
          //             _aiRecommendations!,
          //             style: const TextStyle(fontSize: 14, height: 1.4),
          //           ),
          //           const SizedBox(height: 12),
          //           Row(
          //             children: [
          //               Expanded(
          //                 child: OutlinedButton.icon(
          //                   onPressed: _applyAIRecommendations,
          //                   icon: const Icon(Icons.auto_fix_high, size: 16),
          //                   label: const Text('Aplicar Sugestões'),
          //                   style: OutlinedButton.styleFrom(
          //                     foregroundColor: Colors.green[700],
          //                     side: BorderSide(color: Colors.green[300]!),
          //                   ),
          //                 ),
          //               ),
          //               const SizedBox(width: 8),
          //               OutlinedButton.icon(
          //                 onPressed: _analyzeWithAI,
          //                 icon: const Icon(Icons.refresh, size: 16),
          //                 label: const Text('Analisar Novamente'),
          //                 style: OutlinedButton.styleFrom(
          //                   foregroundColor: Colors.green[700],
          //                   side: BorderSide(color: Colors.green[300]!),
          //                 ),
          //               ),
          //             ],
          //           ),
          //         ],
          //       ),
          //     ),
          //   ],
          // ],
          const SizedBox(height: 32),

          // Seleção de template
          const Text(
            'Escolha um modelo',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 0.8,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            children: [
              _buildTemplateOption(
                'modern',
                'Moderno',
                'Design limpo e contemporâneo',
                Icons.description,
              ),
              _buildTemplateOption(
                'classic',
                'Clássico',
                'Formato tradicional e formal',
                Icons.article,
              ),
              _buildTemplateOption(
                'creative',
                'Criativo',
                'Visual diferenciado e colorido',
                Icons.palette,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTemplateOption(
    String template,
    String title,
    String description,
    IconData icon,
  ) {
    bool isSelected = _selectedTemplate == template;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTemplate = template;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? const Color(0xFF2563EB) : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
          color: isSelected ? const Color(0xFFEBF4FF) : Colors.white,
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFF2563EB).withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFF2563EB) : Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: isSelected ? Colors.white : Colors.grey[600],
                size: 24,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isSelected ? const Color(0xFF2563EB) : Colors.black,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              description,
              style: const TextStyle(fontSize: 11, color: Colors.grey),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller,
    IconData icon,
  ) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: const Color(0xFF2563EB)),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFF2563EB)),
        ),
      ),
    );
  }

  Widget _buildExperienciaCard(Map<String, String> exp, int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    exp['cargo'] ?? 'Cargo',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      experiencias.removeAt(index);
                    });
                  },
                  icon: const Icon(Icons.delete, color: Colors.red),
                ),
              ],
            ),
            Text(
              exp['empresa'] ?? 'Empresa',
              style: const TextStyle(
                fontSize: 16,
                color: Color(0xFF2563EB),
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${exp['inicio'] ?? 'Início'} - ${exp['fim'] ?? 'Fim'}',
              style: const TextStyle(color: Colors.grey),
            ),
            if (exp['descricao']?.isNotEmpty == true) ...[
              const SizedBox(height: 8),
              Text(exp['descricao']!),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildEducacaoCard(Map<String, String> edu, int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    edu['curso'] ?? 'Curso',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      educacao.removeAt(index);
                    });
                  },
                  icon: const Icon(Icons.delete, color: Colors.red),
                ),
              ],
            ),
            Text(
              edu['instituicao'] ?? 'Instituição',
              style: const TextStyle(
                fontSize: 16,
                color: Color(0xFF2563EB),
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${edu['inicio'] ?? 'Início'} - ${edu['fim'] ?? 'Fim'}',
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 0,
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          if (_currentStep > 0)
            Expanded(
              child: OutlinedButton(
                onPressed: _previousStep,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: const BorderSide(color: Color(0xFF2563EB)),
                ),
                child: const Text('Anterior'),
              ),
            ),
          if (_currentStep > 0) const SizedBox(width: 16),
          Expanded(
            child: ElevatedButton(
              onPressed: _currentStep < _totalSteps - 1
                  ? _nextStep
                  : _generatePDF,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2563EB),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text(
                _currentStep < _totalSteps - 1 ? 'Próximo' : 'Gerar PDF',
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _nextStep() async {
    if (_currentStep == _totalSteps - 2 &&
        _useAI &&
        _jobTitleController.text.isNotEmpty &&
        _jobDescriptionController.text.isNotEmpty) {
      await _analyzeWithAI();
    }

    if (_currentStep < _totalSteps - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  bool _canAnalyzeWithAI() {
    return _useAI &&
        _jobTitleController.text.trim().isNotEmpty &&
        _jobDescriptionController.text.trim().isNotEmpty &&
        !_isLoadingAI;
  }

  Future<void> _analyzeWithAI() async {
    if (!_canAnalyzeWithAI()) return;

    setState(() {
      _isLoadingAI = true;
      _aiRecommendations = null;
    });

    try {
      final prompt =
          '''
Analise este currículo e a vaga:

CANDIDATO:
Nome: ${_nomeController.text}
Perfil: ${_perfilController.text}

EXPERIÊNCIAS:
${experiencias.map((e) => '• ${e['cargo']} na ${e['empresa']} (${e['inicio']} - ${e['fim']}): ${e['descricao']}').join('\n')}

EDUCAÇÃO:
${educacao.map((e) => '• ${e['curso']} - ${e['instituicao']} (${e['inicio']} - ${e['fim']})').join('\n')}

HABILIDADES: ${habilidades.join(', ')}

VAGA DESEJADA:
Título: ${_jobTitleController.text}
Descrição: ${_jobDescriptionController.text}

Forneça recomendações específicas e práticas para otimizar este currículo para a vaga, incluindo:
1. Como melhorar o resumo profissional
2. Quais habilidades destacar/adicionar
3. Palavras-chave importantes para incluir
4. Sugestões para as descrições das experiências
5. Pontos de atenção específicos desta vaga

Seja direto e prático nas sugestões.
''';

      final response = await _requestAI(prompt);

      if (mounted) {
        setState(() {
          _aiRecommendations = response;
          _isLoadingAI = false;
        });

        // Scroll para mostrar o resultado
        await Future.delayed(const Duration(milliseconds: 300));
        Scrollable.ensureVisible(
          context,
          alignment: 1.0,
          duration: const Duration(milliseconds: 500),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _aiRecommendations =
              'Erro ao obter recomendações da IA: ${e.toString()}\n\nVerifique sua conexão com a internet e tente novamente.';
          _isLoadingAI = false;
        });
      }
    }
  }

  Future<String> _requestAI(String prompt) async {
    final response = await http
        .post(
          Uri.parse(_apiUrl),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $_apiKey',
          },
          body: jsonEncode({
            'model': 'meta-llama/llama-4-maverick-17b-128e-instruct',
            'messages': [
              {
                'role': 'system',
                'content':
                    'Você é um especialista em Recursos Humanos e recrutamento. Analise currículos e forneça recomendações específicas e práticas para otimização.',
              },
              {'role': 'user', 'content': prompt},
            ],
            'max_tokens': 800,
            'temperature': 0.7,
          }),
        )
        .timeout(const Duration(seconds: 30));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['choices'][0]['message']['content'];
    } else {
      final errorData = jsonDecode(response.body);
      throw Exception(
        'Erro da API: ${errorData['error']?['message'] ?? 'Erro desconhecido'}',
      );
    }
  }

  void _applyAIRecommendations() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add dicas da IA'),
        content: const Text(
          'Esta funcionalidade aplicará automaticamente as sugestões da IA ao seu currículo. '
          'Você poderá revisar e ajustar as mudanças posteriormente.\n\n'
          'Deseja continuar?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // implementaria a lógica para aplicar as sugestões
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Ta achando que ta facil? Funcionalidade em desenvolvimento. Por enquanto, aplique as sugestões manualmente.',
                  ),
                  backgroundColor: Colors.orange,
                ),
              );
            },
            child: const Text('Aplicar'),
          ),
        ],
      ),
    );
  }

  void _addExperiencia() {
    _showExperienciaDialog();
  }

  void _addEducacao() {
    _showEducacaoDialog();
  }

  void _addHabilidade() {
    _showHabilidadeDialog();
  }

  void _showExperienciaDialog() {
    final cargoController = TextEditingController();
    final empresaController = TextEditingController();
    final inicioController = TextEditingController();
    final fimController = TextEditingController();
    final descricaoController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Experiência'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: cargoController,
                decoration: const InputDecoration(labelText: 'Cargo'),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: empresaController,
                decoration: const InputDecoration(labelText: 'Empresa'),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: inicioController,
                      decoration: const InputDecoration(labelText: 'Início'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextField(
                      controller: fimController,
                      decoration: const InputDecoration(labelText: 'Fim'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextField(
                controller: descricaoController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Descrição (opcional)',
                  alignLabelWithHint: true,
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              if (cargoController.text.isNotEmpty &&
                  empresaController.text.isNotEmpty) {
                setState(() {
                  experiencias.add({
                    'cargo': cargoController.text,
                    'empresa': empresaController.text,
                    'inicio': inicioController.text,
                    'fim': fimController.text,
                    'descricao': descricaoController.text,
                  });
                });
                Navigator.pop(context);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _showEducacaoDialog() {
    final cursoController = TextEditingController();
    final instituicaoController = TextEditingController();
    final inicioController = TextEditingController();
    final fimController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Educação'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: cursoController,
              decoration: const InputDecoration(labelText: 'Curso'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: instituicaoController,
              decoration: const InputDecoration(labelText: 'Instituição'),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: inicioController,
                    decoration: const InputDecoration(labelText: 'Início'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    controller: fimController,
                    decoration: const InputDecoration(labelText: 'Fim'),
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              if (cursoController.text.isNotEmpty &&
                  instituicaoController.text.isNotEmpty) {
                setState(() {
                  educacao.add({
                    'curso': cursoController.text,
                    'instituicao': instituicaoController.text,
                    'inicio': inicioController.text,
                    'fim': fimController.text,
                  });
                });
                Navigator.pop(context);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _showHabilidadeDialog() {
    final habilidadeController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Habilidade'),
        content: TextField(
          controller: habilidadeController,
          decoration: const InputDecoration(
            labelText: 'Habilidade',
            hintText: 'Ex: Flutter, Dart, Firebase',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              if (habilidadeController.text.isNotEmpty) {
                setState(() {
                  habilidades.add(habilidadeController.text);
                });
                Navigator.pop(context);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  Future<void> _generatePDF() async {
    try {
      // Mostrar loading
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const AlertDialog(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 16),
              Text('Gerando seu currículo...'),
            ],
          ),
        ),
      );

      // Criar PDF com múltiplas páginas automáticas
      final pdf = pw.Document();

      await _addPDFPages(pdf);

      // Fechar loading
      Navigator.pop(context);

      // Mostrar o PDF
      await Printing.layoutPdf(
        onLayout: (PdfPageFormat format) async => pdf.save(),
        name:
            '${_nomeController.text.replaceAll(RegExp(r'[^\w\s-]'), '').replaceAll(' ', '_')}_curriculo.pdf',
      );
    } catch (e) {
      Navigator.pop(context); // Fechar loading em caso de erro

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Erro ao Gerar PDF'),
          content: Text(
            'Ocorreu um erro: $e\n\nTente novamente ou escolha outro modelo.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  Future<void> _addPDFPages(pw.Document pdf) async {
    // Criar conteúdo baseado no template selecionado
    final content = _buildPDFContent();

    // Dividir conteúdo em páginas automaticamente
    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (pw.Context context) {
          return [content];
        },
      ),
    );
  }

  pw.Widget _buildPDFContent() {
    switch (_selectedTemplate) {
      case 'classic':
        return _buildClassicPDF();
      case 'creative':
        return _buildCreativePDF();
      default:
        return _buildModernPDF();
    }
  }

  pw.Widget _buildModernPDF() {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        // Header
        pw.Container(
          width: double.infinity,
          padding: const pw.EdgeInsets.only(bottom: 20),
          decoration: const pw.BoxDecoration(
            border: pw.Border(
              bottom: pw.BorderSide(color: PdfColors.blue700, width: 2),
            ),
          ),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.center,
            children: [
              pw.Text(
                _nomeController.text,
                style: pw.TextStyle(
                  fontSize: 24,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 8),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.center,
                children: [
                  pw.Text(_emailController.text),
                  if (_telefoneController.text.isNotEmpty) ...[
                    pw.Text(' | '),
                    pw.Text(_telefoneController.text),
                  ],
                  if (_enderecoController.text.isNotEmpty) ...[
                    pw.Text(' | '),
                    pw.Text(_enderecoController.text),
                  ],
                ],
              ),
            ],
          ),
        ),

        pw.SizedBox(height: 20),

        // Perfil Profissional
        if (_perfilController.text.isNotEmpty) ...[
          _buildPDFSection('RESUMO PROFISSIONAL'),
          pw.Paragraph(
            text: _perfilController.text,
            style: const pw.TextStyle(fontSize: 11, lineSpacing: 1.3),
          ),
          pw.SizedBox(height: 16),
        ],

        // Experiências
        if (experiencias.isNotEmpty) ...[
          _buildPDFSection('EXPERIÊNCIA PROFISSIONAL'),
          ...experiencias.map(
            (exp) => pw.Container(
              margin: const pw.EdgeInsets.only(bottom: 12),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text(
                        exp['cargo']!,
                        style: pw.TextStyle(
                          fontSize: 12,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.Text(
                        '${exp['inicio']} - ${exp['fim']}',
                        style: const pw.TextStyle(fontSize: 10),
                      ),
                    ],
                  ),
                  pw.Text(
                    exp['empresa']!,
                    style: const pw.TextStyle(
                      fontSize: 11,
                      color: PdfColors.blue700,
                    ),
                  ),
                  if (exp['descricao']?.isNotEmpty == true) ...[
                    pw.SizedBox(height: 4),
                    pw.Text(
                      exp['descricao']!,
                      style: const pw.TextStyle(fontSize: 10, lineSpacing: 1.2),
                    ),
                  ],
                ],
              ),
            ),
          ),
          pw.SizedBox(height: 16),
        ],

        // Educação
        if (educacao.isNotEmpty) ...[
          _buildPDFSection('FORMAÇÃO ACADÊMICA'),
          ...educacao.map(
            (edu) => pw.Container(
              margin: const pw.EdgeInsets.only(bottom: 8),
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Expanded(
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          edu['curso']!,
                          style: pw.TextStyle(
                            fontSize: 11,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                        pw.Text(
                          edu['instituicao']!,
                          style: const pw.TextStyle(
                            fontSize: 10,
                            color: PdfColors.blue700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  pw.Text(
                    '${edu['inicio']} - ${edu['fim']}',
                    style: const pw.TextStyle(fontSize: 10),
                  ),
                ],
              ),
            ),
          ),
          pw.SizedBox(height: 16),
        ],

        // Habilidades
        if (habilidades.isNotEmpty) ...[
          _buildPDFSection('HABILIDADES'),
          pw.Paragraph(
            text: habilidades.join(', '),
            style: const pw.TextStyle(fontSize: 11, lineSpacing: 1.3),
          ),
        ],
      ],
    );
  }

  pw.Widget _buildClassicPDF() {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        // Header
        pw.Container(
          width: double.infinity,
          padding: const pw.EdgeInsets.only(bottom: 16),
          decoration: const pw.BoxDecoration(
            border: pw.Border(
              bottom: pw.BorderSide(color: PdfColors.black, width: 1),
            ),
          ),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.center,
            children: [
              pw.Text(
                _nomeController.text,
                style: pw.TextStyle(
                  fontSize: 20,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 6),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.center,
                children: [
                  pw.Text(
                    _emailController.text,
                    style: const pw.TextStyle(fontSize: 10),
                  ),
                  if (_telefoneController.text.isNotEmpty) ...[
                    pw.Text(' | ', style: const pw.TextStyle(fontSize: 10)),
                    pw.Text(
                      _telefoneController.text,
                      style: const pw.TextStyle(fontSize: 10),
                    ),
                  ],
                  if (_enderecoController.text.isNotEmpty) ...[
                    pw.Text(' | ', style: const pw.TextStyle(fontSize: 10)),
                    pw.Text(
                      _enderecoController.text,
                      style: const pw.TextStyle(fontSize: 10),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),

        pw.SizedBox(height: 16),

        // Resumo Profissional
        if (_perfilController.text.isNotEmpty) ...[
          pw.Text(
            'RESUMO PROFISSIONAL',
            style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 8),
          pw.Paragraph(
            text: _perfilController.text,
            style: const pw.TextStyle(fontSize: 10, lineSpacing: 1.3),
          ),
          pw.SizedBox(height: 16),
        ],

        // Experiência Profissional
        if (experiencias.isNotEmpty) ...[
          pw.Text(
            'EXPERIÊNCIA PROFISSIONAL',
            style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 8),
          ...experiencias.map(
            (exp) => pw.Container(
              margin: const pw.EdgeInsets.only(bottom: 12),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text(
                        exp['cargo']!,
                        style: pw.TextStyle(
                          fontSize: 11,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.Text(
                        '${exp['inicio']} - ${exp['fim']}',
                        style: const pw.TextStyle(fontSize: 9),
                      ),
                    ],
                  ),
                  pw.Text(
                    exp['empresa']!,
                    style: pw.TextStyle(
                      fontSize: 10,
                      fontStyle: pw.FontStyle.italic,
                    ),
                  ),
                  if (exp['descricao']?.isNotEmpty == true) ...[
                    pw.SizedBox(height: 4),
                    pw.Text(
                      exp['descricao']!,
                      style: const pw.TextStyle(fontSize: 9, lineSpacing: 1.2),
                    ),
                  ],
                ],
              ),
            ),
          ),
          pw.SizedBox(height: 16),
        ],

        // Formação Acadêmica
        if (educacao.isNotEmpty) ...[
          pw.Text(
            'FORMAÇÃO ACADÊMICA',
            style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 8),
          ...educacao.map(
            (edu) => pw.Container(
              margin: const pw.EdgeInsets.only(bottom: 8),
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Expanded(
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          edu['curso']!,
                          style: pw.TextStyle(
                            fontSize: 11,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                        pw.Text(
                          edu['instituicao']!,
                          style: pw.TextStyle(
                            fontSize: 10,
                            fontStyle: pw.FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                  ),
                  pw.Text(
                    '${edu['inicio']} - ${edu['fim']}',
                    style: const pw.TextStyle(fontSize: 9),
                  ),
                ],
              ),
            ),
          ),
          pw.SizedBox(height: 16),
        ],

        // Habilidades
        if (habilidades.isNotEmpty) ...[
          pw.Text(
            'HABILIDADES',
            style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 8),
          pw.Paragraph(
            text: habilidades.join(', '),
            style: const pw.TextStyle(fontSize: 10, lineSpacing: 1.3),
          ),
        ],
      ],
    );
  }

  pw.Widget _buildCreativePDF() {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        // Header criativo com cor
        pw.Container(
          width: double.infinity,
          padding: const pw.EdgeInsets.all(16),
          decoration: const pw.BoxDecoration(
            color: PdfColors.purple700,
            borderRadius: pw.BorderRadius.all(pw.Radius.circular(8)),
          ),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.center,
            children: [
              pw.Text(
                _nomeController.text,
                style: pw.TextStyle(
                  fontSize: 22,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.white,
                ),
              ),
              pw.SizedBox(height: 6),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.center,
                children: [
                  pw.Text(
                    _emailController.text,
                    style: const pw.TextStyle(
                      fontSize: 10,
                      color: PdfColors.white,
                    ),
                  ),
                  if (_telefoneController.text.isNotEmpty) ...[
                    pw.Text(
                      ' | ',
                      style: const pw.TextStyle(
                        fontSize: 10,
                        color: PdfColors.white,
                      ),
                    ),
                    pw.Text(
                      _telefoneController.text,
                      style: const pw.TextStyle(
                        fontSize: 10,
                        color: PdfColors.white,
                      ),
                    ),
                  ],
                  if (_enderecoController.text.isNotEmpty) ...[
                    pw.Text(
                      ' | ',
                      style: const pw.TextStyle(
                        fontSize: 10,
                        color: PdfColors.white,
                      ),
                    ),
                    pw.Text(
                      _enderecoController.text,
                      style: const pw.TextStyle(
                        fontSize: 10,
                        color: PdfColors.white,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),

        pw.SizedBox(height: 20),

        // Resumo Profissional
        if (_perfilController.text.isNotEmpty) ...[
          _buildCreativePDFSection('SOBRE MIM'),
          pw.Container(
            width: double.infinity,
            padding: const pw.EdgeInsets.all(12),
            decoration: const pw.BoxDecoration(
              color: PdfColors.purple50,
              borderRadius: pw.BorderRadius.all(pw.Radius.circular(6)),
            ),
            child: pw.Paragraph(
              text: _perfilController.text,
              style: const pw.TextStyle(fontSize: 11, lineSpacing: 1.3),
            ),
          ),
          pw.SizedBox(height: 18),
        ],

        // Experiência Profissional
        if (experiencias.isNotEmpty) ...[
          _buildCreativePDFSection('EXPERIÊNCIA'),
          ...experiencias.map(
            (exp) => pw.Container(
              margin: const pw.EdgeInsets.only(bottom: 12),
              padding: const pw.EdgeInsets.all(12),
              decoration: const pw.BoxDecoration(
                color: PdfColors.pink50,
                borderRadius: pw.BorderRadius.all(pw.Radius.circular(6)),
                border: pw.Border(
                  left: pw.BorderSide(color: PdfColors.pink400, width: 4),
                ),
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text(
                        exp['cargo']!,
                        style: pw.TextStyle(
                          fontSize: 12,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.Text(
                        '${exp['inicio']} - ${exp['fim']}',
                        style: const pw.TextStyle(
                          fontSize: 10,
                          color: PdfColors.purple700,
                        ),
                      ),
                    ],
                  ),
                  pw.SizedBox(height: 4),
                  pw.Text(
                    exp['empresa']!,
                    style: pw.TextStyle(
                      fontSize: 11,
                      color: PdfColors.pink600,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  if (exp['descricao']?.isNotEmpty == true) ...[
                    pw.SizedBox(height: 6),
                    pw.Text(
                      exp['descricao']!,
                      style: const pw.TextStyle(fontSize: 10, lineSpacing: 1.2),
                    ),
                  ],
                ],
              ),
            ),
          ),
          pw.SizedBox(height: 18),
        ],

        // Formação Acadêmica
        if (educacao.isNotEmpty) ...[
          _buildCreativePDFSection('FORMAÇÃO'),
          ...educacao.map(
            (edu) => pw.Container(
              margin: const pw.EdgeInsets.only(bottom: 8),
              padding: const pw.EdgeInsets.all(12),
              decoration: const pw.BoxDecoration(
                color: PdfColors.purple50,
                borderRadius: pw.BorderRadius.all(pw.Radius.circular(6)),
              ),
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Expanded(
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          edu['curso']!,
                          style: pw.TextStyle(
                            fontSize: 11,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                        pw.Text(
                          edu['instituicao']!,
                          style: pw.TextStyle(
                            fontSize: 10,
                            color: PdfColors.purple600,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  pw.Text(
                    '${edu['inicio']} - ${edu['fim']}',
                    style: const pw.TextStyle(
                      fontSize: 10,
                      color: PdfColors.purple700,
                    ),
                  ),
                ],
              ),
            ),
          ),
          pw.SizedBox(height: 18),
        ],

        // Habilidades
        if (habilidades.isNotEmpty) ...[
          _buildCreativePDFSection('HABILIDADES'),
          pw.Container(
            width: double.infinity,
            padding: const pw.EdgeInsets.all(12),
            decoration: const pw.BoxDecoration(
              color: PdfColors.pink50,
              borderRadius: pw.BorderRadius.all(pw.Radius.circular(6)),
            ),
            child: pw.Paragraph(
              text: habilidades.join(' • '),
              style: const pw.TextStyle(fontSize: 11, lineSpacing: 1.3),
            ),
          ),
        ],
      ],
    );
  }

  pw.Widget _buildCreativePDFSection(String title) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 12),
      child: pw.Row(
        children: [
          pw.Container(
            width: 6,
            height: 6,
            decoration: const pw.BoxDecoration(
              color: PdfColors.purple700,
              shape: pw.BoxShape.circle,
            ),
          ),
          pw.SizedBox(width: 8),
          pw.Text(
            title,
            style: pw.TextStyle(
              fontSize: 14,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.purple700,
            ),
          ),
        ],
      ),
    );
  }

  pw.Widget _buildPDFSection(String title) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 8),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            title,
            style: pw.TextStyle(
              fontSize: 14,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.blue700,
            ),
          ),
          pw.Container(
            height: 1,
            width: 50,
            color: PdfColors.blue700,
            margin: const pw.EdgeInsets.only(top: 4, bottom: 12),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _nomeController.dispose();
    _emailController.dispose();
    _telefoneController.dispose();
    _enderecoController.dispose();
    _linkedinController.dispose();
    _perfilController.dispose();
    _jobTitleController.dispose();
    _jobDescriptionController.dispose();
    super.dispose();
  }
}
