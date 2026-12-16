// Conteúdo comum às páginas de proposta. Editar aqui muda a home e o checkout.
// Preços, fretes e cupom são ILUSTRATIVOS: valores reais a definir com a Mukli.
window.MUKLI = {
  whatsSac: '5554999058807',
  whatsComercial: '5554996443566',
  instagram: 'https://www.instagram.com/muklioficial',
  freteGratisAcima: 199,
  embalagemPresente: 9.9,
  cupom: { codigo: 'PRIMEIRACOMPRA', pct: 10 },
  descontoPix: 5,
  parcelasSemJuros: 3,
  categorias: [
    ['todos', 'Todos'], ['alfajores', 'Alfajores'], ['chocolates', 'Chocolates'],
    ['drageas', 'Drágeas'], ['quente', 'Chocolate quente']
  ],
  produtos: [
    { id: 'alfajor', cat: 'alfajores', nome: 'Alfajor Negro Premium', info: '55 g', desc: '55 g. Doce de leite uruguaio e cobertura de chocolate.', preco: 9.9, img: 'p-alfajor.jpg', tag: 'Mais vendido' },
    { id: 'bocadito', cat: 'alfajores', nome: 'Bocadito Negro', info: '35 g', desc: '35 g. O alfajor em tamanho de uma mordida.', preco: 6.9, img: 'p-bocadito.jpg', tag: '' },
    { id: 'quente', cat: 'quente', nome: 'Chocolate Quente', info: '200 g', desc: '200 g. Cremoso, o mesmo servido nas lojas.', preco: 29.9, img: 'p-quente.jpg', tag: 'Inverno' },
    { id: 'drageas', cat: 'drageas', nome: 'Drágeas Mistas', info: 'pacote', desc: 'Chocolates ao leite, branco e meio amargo.', preco: 24.9, img: 'p-drageas.jpg', tag: '' },
    { id: 'pote', cat: 'drageas', nome: 'Drágeas Mistas no Pote', info: 'pote presente', desc: 'Embalagem para presentear.', preco: 39.9, img: 'p-pote.jpg', tag: 'Presente' },
    { id: 'pistache', cat: 'chocolates', nome: 'Chocolate sabor Pistache', info: 'barra', desc: 'Barra de chocolate com pistache.', preco: 19.9, img: 'p-pistache.jpg', tag: 'Novo' },
    { id: 'branco', cat: 'chocolates', nome: 'Chocolate Branco com Cereja', info: '80 g', desc: '80 g. Chocolate branco com cereja.', preco: 17.9, img: 'p-branco.jpg', tag: '' },
    { id: 'chocolleta', cat: 'chocolates', nome: 'Chocolletas Coco', info: 'caixa', desc: 'Biscoitos com coco cobertos de chocolate.', preco: 21.9, img: 'p-chocolleta.jpg', tag: '' }
  ],
  lojas: [
    { id: 'fabrica', nome: 'Loja de Fábrica · Nova Petrópolis', end: 'ERS 235, km 14, nº 3003, Linha Brasil, Nova Petrópolis/RS', horario: 'Todos os dias, 9h às 18h30', extra: 'Cafeteria completa', mapa: 'https://share.google/kkZuAnqKVpd0XZwcw', img: 'loja-fabrica.jpg' },
    { id: 'gramado', nome: 'Gramado', end: 'Av. das Hortênsias, 1885, Centro, Gramado/RS', horario: 'Todos os dias, 8h30 às 20h', extra: 'Cafés e chocolate quente', mapa: 'https://share.google/YxkQqZwtnSoCQFCyy', img: 'loja-gramado.jpg' }
  ]
};
window.brl = n => 'R$ ' + n.toFixed(2).replace('.', ',').replace(/\B(?=(\d{3})+(?!\d))/g, '.');
// Carrinho compartilhado entre home e checkout (localStorage). Na primeira visita começa com um exemplo.
window.Carrinho = {
  key: 'mukli-carrinho',
  exemplo: { alfajor: 6, pote: 1, quente: 1 },
  ler() {
    try { const v = localStorage.getItem(this.key); return v === null ? { ...this.exemplo } : JSON.parse(v) || {}; }
    catch (e) { return { ...this.exemplo }; }
  },
  salvar(c) { try { localStorage.setItem(this.key, JSON.stringify(c)); } catch (e) {} },
  qtd(c) { return Object.values(c).reduce((a, b) => a + b, 0); }
};
