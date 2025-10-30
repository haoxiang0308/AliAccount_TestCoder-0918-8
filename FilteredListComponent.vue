<template>
  <div class="filter-component">
    <h2>Filtrar Lista de Itens</h2>
    
    <div class="controls">
      <label for="categoryFilter">Filtrar por categoria:</label>
      <select id="categoryFilter" v-model="categoryFilter">
        <option value="">Todas as categorias</option>
        <option value="eletrônicos">Eletrônicos</option>
        <option value="vestuário">Vestuário</option>
        <option value="casa">Casa</option>
      </select>
      
      <button @click="saveFilteredItemsToFile">Salvar Lista Filtrada</button>
    </div>
    
    <div class="results">
      <h3>Itens Filtrados ({{ filteredItems.length }} itens)</h3>
      <ul>
        <li v-for="item in filteredItems" :key="item.id">
          {{ item.name }} - {{ item.category }} - R$ {{ item.price }}
        </li>
      </ul>
    </div>
  </div>
</template>

<script>
export default {
  name: 'FilteredListComponent',
  data() {
    return {
      // Lista original de itens
      items: [
        { id: 1, name: 'Produto A', category: 'eletrônicos', price: 100 },
        { id: 2, name: 'Produto B', category: 'vestuário', price: 50 },
        { id: 3, name: 'Produto C', category: 'eletrônicos', price: 200 },
        { id: 4, name: 'Produto D', category: 'casa', price: 80 },
        { id: 5, name: 'Produto E', category: 'vestuário', price: 75 },
        { id: 6, name: 'Produto F', category: 'eletrônicos', price: 300 }
      ],
      // Filtro de categoria
      categoryFilter: 'eletrônicos'
    }
  },
  
  // Propriedade computada para filtrar a lista
  computed: {
    filteredItems() {
      if (!this.categoryFilter) {
        return this.items;
      }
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
}
</script>

<style scoped>
.filter-component {
  max-width: 600px;
  margin: 0 auto;
  padding: 20px;
}

.controls {
  margin-bottom: 20px;
}

.controls label {
  display: inline-block;
  margin-right: 10px;
}

.controls select {
  padding: 5px;
  margin-right: 10px;
}

button {
  padding: 8px 15px;
  background-color: #42b983;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}

button:hover {
  background-color: #359c6d;
}

.results ul {
  list-style-type: none;
  padding: 0;
}

.results li {
  padding: 8px;
  border-bottom: 1px solid #eee;
}
</style>
</template>