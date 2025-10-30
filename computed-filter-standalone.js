// Exemplo de propriedade computada em Vue para filtrar uma lista
// e salvar em um arquivo com nome aleatório

import { ref, computed } from 'vue'

// Função para criar um componente com propriedade computada de filtro
function createFilterComponent() {
  // Dados originais
  const originalItems = ref([
    { id: 1, name: 'Notebook', category: 'Eletrônicos' },
    { id: 2, name: 'Camiseta', category: 'Vestuário' },
    { id: 3, name: 'Smartphone', category: 'Eletrônicos' },
    { id: 4, name: 'Calça', category: 'Vestuário' },
    { id: 5, name: 'Tablet', category: 'Eletrônicos' },
    { id: 6, name: 'Tênis', category: 'Vestuário' },
    { id: 7, name: 'Fone de ouvido', category: 'Eletrônicos' },
    { id: 8, name: 'Vestido', category: 'Vestuário' }
  ])
  
  // Termo de busca
  const searchTerm = ref('')
  
  // Propriedade computada para filtrar a lista
  const filteredItems = computed(() => {
    if (!searchTerm.value) {
      return originalItems.value
    }
    
    return originalItems.value.filter(item => 
      item.name.toLowerCase().includes(searchTerm.value.toLowerCase()) ||
      item.category.toLowerCase().includes(searchTerm.value.toLowerCase())
    )
  })
  
  // Função para salvar a lista filtrada em um arquivo com nome aleatório
  const saveFilteredItems = () => {
    // Gerar nome aleatório para o arquivo
    const randomName = `filtered-items-${Date.now()}-${Math.random().toString(36).substring(2, 10)}.json`
    const dataStr = JSON.stringify({
      searchTerm: searchTerm.value,
      filteredItems: filteredItems.value,
      timestamp: new Date().toISOString()
    }, null, 2)
    
    // Criar e baixar o arquivo
    const dataBlob = new Blob([dataStr], { type: 'application/json' })
    const url = URL.createObjectURL(dataBlob)
    const link = document.createElement('a')
    link.href = url
    link.download = randomName
    
    document.body.appendChild(link)
    link.click()
    document.body.removeChild(link)
    
    URL.revokeObjectURL(url)
    
    console.log(`Arquivo salvo como: ${randomName}`)
    return randomName
  }
  
  return {
    originalItems,
    searchTerm,
    filteredItems,
    saveFilteredItems
  }
}

// Exemplo de uso
const filterComponent = createFilterComponent()

// Exemplo de utilização
console.log('Itens originais:', filterComponent.originalItems.value)
filterComponent.searchTerm.value = 'eletrônicos'
console.log('Itens filtrados:', filterComponent.filteredItems.value)

// Para salvar: filterComponent.saveFilteredItems()

export { createFilterComponent, filterComponent }