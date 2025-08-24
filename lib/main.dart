import 'package:flutter/material.dart';
import 'cv_generator_page.dart';

void main() {
  runApp(const CVExpressApp());
}

class CVExpressApp extends StatelessWidget {
  const CVExpressApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CV Express',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF9FAFB),
        fontFamily: 'Inter',
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeroSection(),
            _buildBenefitsSection(),
            _buildStatsSection(),
            _buildGuideSection(),
            _buildMistakesSection(),
            _buildAreaTipsSection(),
            _buildFAQSection(),
            _buildCTASection(),
            _buildFooter(), // Versão simplificada para mobile
          ],
        ),
      ),
    );
  }

  // Hero Section - Melhorada para mobile
  Widget _buildHeroSection() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF1E40AF), Color(0xFF3B82F6)],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 60.0, horizontal: 20.0),
          child: Column(
            children: [
              const Text(
                'Currículos com',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              ShaderMask(
                shaderCallback: (bounds) {
                  return const LinearGradient(
                    colors: [
                      Color(0xFF93C5FD),
                      Colors.white,
                      Color(0xFF93C5FD),
                    ],
                  ).createShader(bounds);
                },
                child: const Text(
                  'CV Express',
                  style: TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Crie currículos profissionais e otimizados em minutos',
                style: TextStyle(fontSize: 16, color: Color(0xFFBFDBFE)),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CVGeneratorPage(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF2563EB),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Criar Meu Currículo Grátis'),
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'dev Guilherme Pineda',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white70,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Benefits Section - Otimizada para mobile
  Widget _buildBenefitsSection() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 48.0, horizontal: 20.0),
      color: Colors.white,
      child: Column(
        children: [
          const Text(
            'Por que usar o CV Express?',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          const Text(
            'Nossa ferramenta foi desenvolvida com base nas melhores práticas de recrutamento e otimização para sistemas ATS',
            style: TextStyle(fontSize: 16, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 36),
          Column(
            children: [
              _buildBenefitCard(
                icon: Icons.flash_on,
                title: 'Rápido e Eficiente',
                description:
                    'Crie seu currículo completo em menos de 10 minutos. Nossa interface intuitiva guia você através de cada etapa do processo.',
              ),
              const SizedBox(height: 16),
              _buildBenefitCard(
                icon: Icons.search,
                title: 'Otimizado para ATS',
                description:
                    'Modelos compatíveis com sistemas de rastreamento de candidatos (ATS) usados por 90% das grandes empresas.',
              ),
              const SizedBox(height: 16),
              _buildBenefitCard(
                icon: Icons.download,
                title: 'Download Gratuito',
                description:
                    'Baixe seu currículo em PDF de alta qualidade gratuitamente. Sem marcas d\'água ou limitações.',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBenefitCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Color.fromARGB(255, 245, 245, 245),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1E40AF), Color(0xFF3B82F6)],
                ),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Icon(icon, color: Colors.white, size: 28),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: const TextStyle(color: Colors.grey, fontSize: 14),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // Stats Section - Melhorada para mobile
  Widget _buildStatsSection() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 48.0, horizontal: 20.0),
      color: const Color(0xFFF1F5F9),
      child: Column(
        children: [
          const Text(
            'Números que Impressionam',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          const Text(
            'Dados do mercado de trabalho que todo candidato deve conhecer',
            style: TextStyle(fontSize: 16, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 36),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            children: [
              _buildStatCard(
                value: '6.2s',
                description:
                    'Tempo médio que um recrutador leva para avaliar um currículo',
              ),
              _buildStatCard(
                value: '75%',
                description: 'Dos currículos são filtrados por sistemas ATS',
              ),
              _buildStatCard(
                value: '250+',
                description: 'Candidatos competem pela mesma vaga em média',
              ),
              _buildStatCard(
                value: '36%',
                description: 'Mais chances com um currículo bem formatado',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({required String value, required String description}) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Color.fromARGB(255, 244, 244, 244),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2563EB),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // Guide Section - Melhorada para mobile
  Widget _buildGuideSection() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 48.0, horizontal: 20.0),
      color: Colors.white,
      child: Column(
        children: [
          const Text(
            'Como Criar um Currículo Perfeito',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          const Text(
            'Guia completo com dicas de especialistas em recrutamento',
            style: TextStyle(fontSize: 16, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 36),
          _buildGuideItem(
            number: 1,
            title: 'Informações Pessoais Estratégicas',
            description:
                'Inclua apenas informações relevantes: nome completo, telefone, email profissional, cidade e LinkedIn.',
            tip: 'Use um email profissional como nome.sobrenome@gmail.com',
          ),
          _buildGuideItem(
            number: 2,
            title: 'Objetivo Profissional Impactante',
            description:
                'Escreva um resumo de 2-3 linhas destacando suas principais qualificações e o que você pode oferecer.',
            tip: 'Seja específico e inclua palavras-chave da área',
          ),
          _buildGuideItem(
            number: 3,
            title: 'Experiência Profissional Relevante',
            description:
                'Liste suas experiências em ordem cronológica reversa com conquistas específicas quantificadas.',
            tip: 'Use verbos de ação e números: "Aumentei as vendas em 35%"',
          ),
        ],
      ),
    );
  }

  Widget _buildGuideItem({
    required int number,
    required String title,
    required String description,
    required String tip,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 32.0),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        color: Color.fromARGB(255, 245, 245, 245),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF1E40AF), Color(0xFF3B82F6)],
                      ),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Center(
                      child: Text(
                        number.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                description,
                style: const TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFBFDBFE)),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.lightbulb,
                      color: Color(0xFF1E40AF),
                      size: 16,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        tip,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF1E40AF),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Mistakes Section - Melhorada
  Widget _buildMistakesSection() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 48.0, horizontal: 20.0),
      color: const Color.fromARGB(255, 222, 221, 221),
      child: Column(
        children: [
          const Text(
            '5 Erros que Eliminam seu Currículo',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          const Text(
            'Evite estes erros fatais que 80% dos candidatos cometem',
            style: TextStyle(fontSize: 16, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 36),
          Column(
            children: [
              _buildMistakeCard(
                icon: Icons.person_off,
                title: 'Informações Irrelevantes',
                description:
                    'Incluir foto, idade, estado civil, ou experiências muito antigas que não agregam valor.',
              ),
              const SizedBox(height: 16),
              _buildMistakeCard(
                icon: Icons.format_color_fill,
                title: 'Formatação Inadequada',
                description:
                    'Usar cores excessivas, fontes difíceis de ler, ou layouts que confundem sistemas ATS.',
              ),
              const SizedBox(height: 16),
              _buildMistakeCard(
                icon: Icons.search_off,
                title: 'Falta de Palavras-chave',
                description:
                    'Não incluir termos específicos da área. 75% dos currículos são filtrados automaticamente.',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMistakeCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: Colors.red, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              description,
              style: const TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  // Area Tips Section - Melhorada
  Widget _buildAreaTipsSection() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 48.0, horizontal: 20.0),
      color: Colors.white,
      child: Column(
        children: [
          const Text(
            'Dicas Específicas por Área',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          const Text(
            'Cada setor tem suas particularidades e expectativas específicas',
            style: TextStyle(fontSize: 16, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 36),
          Column(
            children: [
              _buildAreaTipCard(
                icon: Icons.code,
                title: 'Tecnologia',
                tips: [
                  'Destaque linguagens e frameworks específicos',
                  'Inclua links para GitHub e portfolio',
                  'Mencione metodologias ágeis (Scrum, Kanban)',
                  'Quantifique melhorias de performance',
                ],
              ),
              const SizedBox(height: 16),
              _buildAreaTipCard(
                icon: Icons.business_center,
                title: 'Vendas/Marketing',
                tips: [
                  'Apresente resultados em números e %',
                  'Mencione metas alcançadas e superadas',
                  'Destaque certificações (Google, Facebook, etc)',
                  'Inclua ferramentas de CRM e automação',
                ],
              ),
              const SizedBox(height: 16),
              _buildAreaTipCard(
                icon: Icons.medical_services,
                title: 'Saúde',
                tips: [
                  'Destaque registros profissionais (CRM, CRO, etc)',
                  'Mencione especializações e residências',
                  'Inclua cursos de atualização recentes',
                  'Destaque experiência com equipamentos específicos',
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAreaTipCard({
    required IconData icon,
    required String title,
    required List<String> tips,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Color.fromARGB(248, 246, 246, 246),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2563EB).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: const Color(0xFF2563EB), size: 24),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: tips
                  .map(
                    (tip) => Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.check_circle,
                            color: Colors.green,
                            size: 16,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              tip,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  // FAQ Section
  Widget _buildFAQSection() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 48.0, horizontal: 20.0),
      color: const Color(0xFFF1F5F9),
      child: Column(
        children: [
          const Text(
            'Perguntas Frequentes',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          const Text(
            'Dúvidas mais comuns sobre currículos e carreira',
            style: TextStyle(fontSize: 16, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 36),
          _buildFAQItem(
            question: 'Quantas páginas deve ter meu currículo?',
            answer:
                'Para profissionais com até 10 anos de experiência: 1 página. Para executivos sênior: até 2 páginas. O importante é ser conciso e relevante.',
          ),
          _buildFAQItem(
            question: 'Devo incluir uma foto no currículo?',
            answer:
                'No Brasil, geralmente não é necessário incluir foto, exceto para áreas específicas como vendas, atendimento ao cliente ou quando expressamente solicitado.',
          ),
          _buildFAQItem(
            question: 'Como otimizar para sistemas ATS?',
            answer:
                'Use formatação simples, inclua palavras-chave da vaga, evite imagens e tabelas complexas, use fonte padrão e salve em PDF.',
          ),
        ],
      ),
    );
  }

  Widget _buildFAQItem({required String question, required String answer}) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Color.fromARGB(248, 246, 246, 246),
      child: ExpansionTile(
        title: Text(
          question,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              answer,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }

  // CTA Section - Melhorada
  Widget _buildCTASection() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 48.0, horizontal: 20.0),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF1E40AF), Color(0xFF3B82F6)],
        ),
      ),
      child: Column(
        children: [
          const Text(
            'Pronto para Criar seu Currículo Perfeito?',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          const Text(
            'Use todas essas dicas com nossa ferramenta gratuita e aumente suas chances de ser chamado para entrevistas',
            style: TextStyle(fontSize: 16, color: Color(0xFFBFDBFE)),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildCTABenefit(text: '100% Gratuito'),
              _buildCTABenefit(text: 'Otimizado ATS'),
              _buildCTABenefit(text: 'PDF Qualidade'),
            ],
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CVGeneratorPage(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF2563EB),
                padding: const EdgeInsets.symmetric(vertical: 16),
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Começar Agora'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCTABenefit({required String text}) {
    return Column(
      children: [
        const Icon(Icons.check_circle, color: Color(0xFFBFDBFE), size: 20),
        const SizedBox(height: 4),
        Text(
          text,
          style: const TextStyle(color: Color(0xFFBFDBFE), fontSize: 12),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  // Footer Simplificado para Mobile
  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 32.0, horizontal: 20.0),
      color: const Color(0xFF1F2937),
      child: Column(
        children: [
          const Text(
            'CV Express',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Criamos a ferramenta de currículos mais simples e eficaz do Brasil.',
            style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 14),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildFooterButton(
                icon: Icons.help_outline,
                label: 'Ajuda',
                onTap: () => _showHelpDialog(),
              ),
              _buildFooterButton(
                icon: Icons.info_outline,
                label: 'Sobre',
                onTap: () => _showAboutDialog(),
              ),
              _buildFooterButton(
                icon: Icons.privacy_tip_outlined,
                label: 'Privacidade',
                onTap: () => _showPrivacyDialog(),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            'Desenvolvido com ❤️ por Guilherme Pineda',
            style: TextStyle(color: Color(0xFF6B7280), fontSize: 12),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          const Text(
            '© 2025 CV Express. Todos os direitos reservados.',
            style: TextStyle(color: Color(0xFF6B7280), fontSize: 10),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildFooterButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFF9CA3AF), size: 24),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 12),
          ),
        ],
      ),
    );
  }

  // Diálogos funcionais para os botões do footer
  void _showHelpDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Precisa de Ajuda?'),
        content: const Text(
          'Para criar seu currículo:\n\n'
          '1. Clique em "Criar Meu Currículo Grátis"\n'
          '2. Preencha suas informações pessoais\n'
          '3. Adicione suas experiências profissionais\n'
          '4. Baixe seu currículo em PDF\n\n'
          'Siga as dicas desta página para um currículo perfeito!',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Entendi'),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sobre o CV Express'),
        content: const Text(
          'O CV Express foi criado para simplificar o processo de criação de currículos profissionais.\n\n'
          'Nossa missão é ajudar candidatos a se destacarem no mercado de trabalho com currículos otimizados para sistemas ATS e que impressionam recrutadores.\n\n'
          'Versão 1.0\n'
          'Desenvolvido por Guilherme Pineda',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Fechar'),
          ),
        ],
      ),
    );
  }

  void _showPrivacyDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Política de Privacidade'),
        content: const SingleChildScrollView(
          child: Text(
            'Resumo da Política de Privacidade:\n\n'
            '• Seus dados são processados localmente no seu dispositivo\n'
            '• Não coletamos informações pessoais somente seu resumo profissional caso deseje a analise com I.A\n'
            '• Não compartilhamos dados com terceiros, somente caso você escolha analisar seus dados com I.A\n'
            '• Você mantém controle total sobre seus dados\n'
            '• Os currículos gerados são de sua propriedade e não guardamos nenhuma copia\n\n'
            'Esta é uma versão resumida. Para a política completa, acesse nosso site.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Entendi'),
          ),
        ],
      ),
    );
  }
}
