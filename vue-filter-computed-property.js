// Exemplo de propriedade computada em Vue para filtrar uma lista
// e salvar em um arquivo com nome aleatório

// Definindo um componente Vue com uma propriedade computada
const { createApp, computed } = Vue;

// Simulando um componente Vue com opções
const MyComponent = {
  data() {
    return {
      // Lista original de itens
      items: [
        { id: 1, name: 'Produto A', category: 'eletrônicos', price: 100 },
        { id: 2, name: 'Produto B', category: 'vestuário', price: 50 },
        { id: 3, name: 'Produto C', category: 'eletrônicos', price: 200 },
        { id: 4, name: 'Produto D', category: 'casa', price: 80 },
        { id: 5, name: 'Produto E', category: 'vestuário', price: 75 }
      ],
      // Filtro de categoria
      categoryFilter: 'eletrônicos'
    }
  },
  
  // Propriedade computada para filtrar a lista
  computed: {
    filteredItems() {
      return this.items.filter(item => item.category === this.categoryFilter);
    }
  },
  
  methods: {
    // Método para gerar nome de arquivo aleatório
    generateRandomFileName(extension = 'json') {
      const randomString = Math.random().toString(36).substring(2, 15) + 
                           Math.random().toString(36).substring(2, 15);
      return `${randomString}.${extension}`;
    },
    
    // Método para salvar a lista filtrada em um arquivo
    saveFilteredItemsToFile() {
      // Obtendo a lista filtrada a partir da propriedade computada
      const dataToSave = this.filteredItems;
      
      // Convertendo para JSON
      const jsonData = JSON.stringify(dataToSave, null, 2);
      
      // Gerando nome de arquivo aleatório
      const fileName = this.generateRandomFileName('json');
      
      // Criando um blob com os dados
      const blob = new Blob([jsonData], { type: 'application/json' });
      
      // Criando um link para download
      const url = URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = url;
      a.download = fileName;
      
      // Simulando clique para download
      document.body.appendChild(a);
      a.click();
      
      // Limpando elementos
      document.body.removeChild(a);
      URL.revokeObjectURL(url);
    }
  }
};

// Se estiver usando Vue 3 Composition API
const App = {
  setup() {
    const items = Vue.ref([
      { id: 1, name: 'Produto A', category: 'eletrônicos', price: 100 },
      { id: 2, name: 'Produto B', category: 'vestuário', price: 50 },
      { id: 3, name: 'Produto C', category: 'eletrônicos', price: 200 },
      { id: 4, name: 'Produto D', category: 'casa', price: 80 },
      { id: 5, name: 'Produto E', category: 'vestuário', price: 75 }
    ]);
    
    const categoryFilter = Vue.ref('eletrônicos');
    
    // Propriedade computada usando Composition API
    const filteredItems = Vue.computed(() => {
      return items.value.filter(item => item.category === categoryFilter.value);
    });
    
    // Função para gerar nome de arquivo aleatório
    const generateRandomFileName = (extension = 'json') => {
      const randomString = Math.random().toString(36).substring(2, 15) + 
                           Math.random().toString(36).substring(2, 15);
      return `${randomString}.${extension}`;
    };
    
    // Função para salvar a lista filtrada em um arquivo
    const saveFilteredItemsToFile = () => {
      const dataToSave = filteredItems.value;
      const jsonData = JSON.stringify(dataToSave, null, 2);
      const fileName = generateRandomFileName('json');
      
      const blob = new Blob([jsonData], { type: 'application/json' });
      const url = URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = url;
      a.download = fileName;
      
      document.body.appendChild(a);
      a.click();
      document.body.removeChild(a);
      URL.revokeObjectURL(url);
    };
    
    return {
      filteredItems,
      categoryFilter,
      saveFilteredItemsToFile
    };
  }
};

console.log("Exemplo de propriedade computada em Vue para filtrar lista criado com sucesso!");
console.log("A propriedade computada 'filteredItems' filtra os itens com base na categoria selecionada.");
console.log("O método 'saveFilteredItemsToFile' salva os itens filtrados em um arquivo com nome aleatório.");