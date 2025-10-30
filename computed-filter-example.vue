<template>
  <div>
    <h1>Filtro de Lista com Propriedade Computada</h1>
    
    <input v-model="searchTerm" placeholder="Filtrar itens..." />
    
    <ul>
      <li v-for="item in filteredItems" :key="item.id">
        {{ item.name }}
      </li>
    </ul>
    
    <button @click="saveFilteredItems">Salvar Lista Filtrada</button>
  </div>
</template>

<script>
import { ref, computed } from 'vue'

export default {
  name: 'ComputedFilterExample',
  setup() {
    // Dados de exemplo
    const items = ref([
      { id: 1, name: 'Maçã' },
      { id: 2, name: 'Banana' },
      { id: 3, name: 'Laranja' },
      { id: 4, name: 'Pera' },
      { id: 5, name: 'Uva' },
      { id: 6, name: 'Morango' },
      { id: 7, name: 'Abacaxi' },
      { id: 8, name: 'Manga' }
    ])
    
    // Propriedade computada para filtrar a lista
    const filteredItems = computed(() => {
      if (!searchTerm.value) {
        return items.value
      }
      return items.value.filter(item => 
        item.name.toLowerCase().includes(searchTerm.value.toLowerCase())
      )
    })
    
    // Termo de busca
    const searchTerm = ref('')
    
    // Função para salvar a lista filtrada em um arquivo com nome aleatório
    const saveFilteredItems = () => {
      const randomName = `filtered-items-${Math.random().toString(36).substring(2, 10)}.json`
      const dataStr = JSON.stringify(filteredItems.value, null, 2)
      const dataBlob = new Blob([dataStr], { type: 'application/json' })
      
      // Criar link para download
      const url = URL.createObjectURL(dataBlob)
      const link = document.createElement('a')
      link.href = url
      link.download = randomName
      document.body.appendChild(link)
      link.click()
      document.body.removeChild(link)
      URL.revokeObjectURL(url)
    }
    
    return {
      items,
      filteredItems,
      searchTerm,
      saveFilteredItems
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
}

input {
  margin-bottom: 20px;
  padding: 8px;
  width: 300px;
}

ul {
  list-style-type: none;
  padding: 0;
}

li {
  padding: 8px;
  margin: 4px 0;
  background-color: #f0f0f0;
  border-radius: 4px;
}

button {
  margin-top: 20px;
  padding: 10px 15px;
  background-color: #42b983;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}

button:hover {
  background-color: #359c6d;
}
</style>