<template>
  <div class="advanced-filter-component">
    <h2>Componente Avançado de Filtragem</h2>
    
    <div class="controls">
      <label for="categoryFilter">Filtrar por categoria:</label>
      <select id="categoryFilter" v-model="categoryFilter">
        <option value="">Todas as categorias</option>
        <option value="eletrônicos">Eletrônicos</option>
        <option value="vestuário">Vestuário</option>
        <option value="casa">Casa</option>
      </select>
      
      <label for="minPrice">Preço mínimo:</label>
      <input type="number" id="minPrice" v-model.number="minPrice" placeholder="Preço mínimo" />
      
      <button @click="saveFilteredItemsToFile">Salvar Lista Filtrada ({{ filteredItems.length }} itens)</button>
    </div>
    
    <div class="results">
      <h3>Itens Filtrados</h3>
      <ul>
        <li v-for="item in filteredItems" :key="item.id">
          {{ item.name }} - {{ item.category }} - R$ {{ item.price }}
        </li>
      </ul>
    </div>
  </div>
</template>

<script>
import { ref, computed } from 'vue';

export default {
  name: 'AdvancedFilterComponent',
  setup() {
    // Lista original de itens
    const items = ref([
      { id: 1, name: 'Produto A', category: 'eletrônicos', price: 100 },
      { id: 2, name: 'Produto B', category: 'vestuário', price: 50 },
      { id: 3, name: 'Produto C', category: 'eletrônicos', price: 200 },
      { id: 4, name: 'Produto D', category: 'casa', price: 80 },
      { id: 5, name: 'Produto E', category: 'vestuário', price: 75 },
      { id: 6, name: 'Produto F', category: 'eletrônicos', price: 300 },
      { id: 7, name: 'Produto G', category: 'casa', price: 120 }
    ]);
    
    // Filtros
    const categoryFilter = ref('eletrônicos');
    const minPrice = ref(0);
    
    // Propriedade computada para filtrar a lista com múltiplos critérios
    const filteredItems = computed(() => {
      return items.value.filter(item => {
        const matchesCategory = !categoryFilter.value || item.category === categoryFilter.value;
        const matchesPrice = item.price >= minPrice.value;
        return matchesCategory && matchesPrice;
      });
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
      items,
      categoryFilter,
      minPrice,
      filteredItems,
      generateRandomFileName,
      saveFilteredItemsToFile
    };
  }
}
</script>

<style scoped>
.advanced-filter-component {
  max-width: 700px;
  margin: 0 auto;
  padding: 20px;
  font-family: Arial, sans-serif;
}

.controls {
  margin-bottom: 20px;
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
  align-items: center;
}

.controls label {
  display: inline-block;
  margin-right: 5px;
}

.controls select, .controls input {
  padding: 5px;
  margin-right: 15px;
}

button {
  padding: 8px 15px;
  background-color: #42b983;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  flex: 1;
  min-width: 200px;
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
  background-color: #f9f9f9;
  margin-bottom: 2px;
}
</style>
</template>