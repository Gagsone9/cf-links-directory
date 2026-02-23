let categories = [];
let tools = [];

async function loadData() {
  try {
    const response = await fetch('/api/data');
    const data = await response.json();
    categories = data.categories || [];
    tools = data.tools || [];
    renderCategoriesTable();
    renderToolsTable();
    updateCategorySelect();
  } catch (err) {
    console.error('Failed to load data:', err);
    showToast('Failed to load data', 'error');
  }
}

function renderCategoriesTable() {
  const container = document.getElementById('categoriesTable');
  
  if (categories.length === 0) {
    container.innerHTML = '<p style="color: var(--text-light); text-align: center; padding: 20px;">No categories yet. Add one to get started!</p>';
    return;
  }
  
  container.innerHTML = `
    <table class="table">
      <thead>
        <tr>
          <th>Icon</th>
          <th>Name</th>
          <th>Description</th>
          <th>Order</th>
          <th>Tools</th>
          <th>Actions</th>
        </tr>
      </thead>
      <tbody>
        ${categories.sort((a, b) => a.display_order - b.display_order).map(cat => `
          <tr>
            <td>${cat.icon || '📁'}</td>
            <td><strong>${escapeHtml(cat.name)}</strong></td>
            <td>${cat.description ? escapeHtml(cat.description) : '-'}</td>
            <td>${cat.display_order}</td>
            <td>${tools.filter(t => t.category_id === cat.id).length}</td>
            <td>
              <div class="actions">
                <button class="btn-icon" onclick="editCategory('${cat.id}')">✏️</button>
                <button class="btn-icon danger" onclick="deleteCategory('${cat.id}')">🗑️</button>
              </div>
            </td>
          </tr>
        `).join('')}
      </tbody>
    </table>
  `;
}

function renderToolsTable() {
  const container = document.getElementById('toolsTable');
  
  if (tools.length === 0) {
    container.innerHTML = '<p style="color: var(--text-light); text-align: center; padding: 20px;">No tools yet. Add one to get started!</p>';
    return;
  }
  
  container.innerHTML = `
    <table class="table">
      <thead>
        <tr>
          <th>Name</th>
          <th>Category</th>
          <th>URL</th>
          <th>Order</th>
          <th>Actions</th>
        </tr>
      </thead>
      <tbody>
        ${tools.sort((a, b) => a.display_order - b.display_order).map(tool => {
          const category = categories.find(c => c.id === tool.category_id);
          return `
            <tr>
              <td><strong>${escapeHtml(tool.name)}</strong></td>
              <td>${category ? escapeHtml(category.name) : 'Unknown'}</td>
              <td><a href="${escapeHtml(tool.url)}" target="_blank" style="color: var(--primary);">${escapeHtml(tool.url.substring(0, 50))}${tool.url.length > 50 ? '...' : ''}</a></td>
              <td>${tool.display_order}</td>
              <td>
                <div class="actions">
                  <button class="btn-icon" onclick="editTool('${tool.id}')">✏️</button>
                  <button class="btn-icon danger" onclick="deleteTool('${tool.id}')">🗑️</button>
                </div>
              </td>
            </tr>
          `;
        }).join('')}
      </tbody>
    </table>
  `;
}

function updateCategorySelect() {
  const select = document.getElementById('toolCategory');
  select.innerHTML = '<option value="">Select a category</option>' +
    categories.sort((a, b) => a.name.localeCompare(b.name)).map(cat => 
      `<option value="${cat.id}">${escapeHtml(cat.name)}</option>`
    ).join('');
}

function showCategoryModal(category = null) {
  document.getElementById('categoryModalTitle').textContent = category ? 'Edit Category' : 'Add Category';
  document.getElementById('categoryId').value = category?.id || '';
  document.getElementById('categoryName').value = category?.name || '';
  document.getElementById('categoryDescription').value = category?.description || '';
  document.getElementById('categoryIcon').value = category?.icon || '';
  document.getElementById('categoryOrder').value = category?.display_order || 0;
  document.getElementById('categoryModal').style.display = 'block';
}

function hideCategoryModal() {
  document.getElementById('categoryModal').style.display = 'none';
  document.getElementById('categoryForm').reset();
}

function showToolModal(tool = null) {
  document.getElementById('toolModalTitle').textContent = tool ? 'Edit Tool' : 'Add Tool';
  document.getElementById('toolId').value = tool?.id || '';
  document.getElementById('toolCategory').value = tool?.category_id || '';
  document.getElementById('toolName').value = tool?.name || '';
  document.getElementById('toolDescription').value = tool?.description || '';
  document.getElementById('toolUrl').value = tool?.url || '';
  document.getElementById('toolOrder').value = tool?.display_order || 0;
  document.getElementById('toolModal').style.display = 'block';
}

function hideToolModal() {
  document.getElementById('toolModal').style.display = 'none';
  document.getElementById('toolForm').reset();
}

async function saveCategory(e) {
  e.preventDefault();
  
  const id = document.getElementById('categoryId').value;
  const data = {
    name: document.getElementById('categoryName').value,
    description: document.getElementById('categoryDescription').value,
    icon: document.getElementById('categoryIcon').value,
    display_order: parseInt(document.getElementById('categoryOrder').value)
  };
  
  try {
    const url = id ? `/api/categories/${id}` : '/api/categories';
    const method = id ? 'PUT' : 'POST';
    
    const response = await fetch(url, {
      method,
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(data)
    });
    
    if (!response.ok) throw new Error('Failed to save category');
    
    showToast(id ? 'Category updated!' : 'Category added!', 'success');
    hideCategoryModal();
    await loadData();
  } catch (err) {
    showToast('Failed to save category', 'error');
  }
}

async function saveTool(e) {
  e.preventDefault();
  
  const id = document.getElementById('toolId').value;
  const data = {
    category_id: document.getElementById('toolCategory').value,
    name: document.getElementById('toolName').value,
    description: document.getElementById('toolDescription').value,
    url: document.getElementById('toolUrl').value,
    display_order: parseInt(document.getElementById('toolOrder').value)
  };
  
  try {
    const url = id ? `/api/tools/${id}` : '/api/tools';
    const method = id ? 'PUT' : 'POST';
    
    const response = await fetch(url, {
      method,
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(data)
    });
    
    if (!response.ok) throw new Error('Failed to save tool');
    
    showToast(id ? 'Tool updated!' : 'Tool added!', 'success');
    hideToolModal();
    await loadData();
  } catch (err) {
    showToast('Failed to save tool', 'error');
  }
}

function editCategory(id) {
  const category = categories.find(c => c.id === id);
  if (category) showCategoryModal(category);
}

function editTool(id) {
  const tool = tools.find(t => t.id === id);
  if (tool) showToolModal(tool);
}

async function deleteCategory(id) {
  const category = categories.find(c => c.id === id);
  const toolCount = tools.filter(t => t.category_id === id).length;
  
  if (!confirm(`Delete "${category.name}"? ${toolCount > 0 ? `This will also delete ${toolCount} tool(s).` : ''}`)) {
    return;
  }
  
  try {
    const response = await fetch(`/api/categories/${id}`, { method: 'DELETE' });
    if (!response.ok) throw new Error('Failed to delete');
    
    showToast('Category deleted', 'success');
    await loadData();
  } catch (err) {
    showToast('Failed to delete category', 'error');
  }
}

async function deleteTool(id) {
  const tool = tools.find(t => t.id === id);
  
  if (!confirm(`Delete "${tool.name}"?`)) {
    return;
  }
  
  try {
    const response = await fetch(`/api/tools/${id}`, { method: 'DELETE' });
    if (!response.ok) throw new Error('Failed to delete');
    
    showToast('Tool deleted', 'success');
    await loadData();
  } catch (err) {
    showToast('Failed to delete tool', 'error');
  }
}

function escapeHtml(text) {
  const div = document.createElement('div');
  div.textContent = text;
  return div.innerHTML;
}

function showToast(message, type = 'info') {
  const toast = document.createElement('div');
  toast.className = `toast ${type}`;
  toast.textContent = message;
  document.body.appendChild(toast);
  
  setTimeout(() => {
    toast.style.animation = 'slideOut 0.3s ease';
    setTimeout(() => toast.remove(), 300);
  }, 3000);
}

function initDarkMode() {
  const savedTheme = localStorage.getItem('cf-links-theme') || 'light';
  document.documentElement.setAttribute('data-theme', savedTheme);
  updateThemeIcon(savedTheme);
}

function toggleDarkMode() {
  const currentTheme = document.documentElement.getAttribute('data-theme') || 'light';
  const newTheme = currentTheme === 'light' ? 'dark' : 'light';
  document.documentElement.setAttribute('data-theme', newTheme);
  localStorage.setItem('cf-links-theme', newTheme);
  updateThemeIcon(newTheme);
}

function updateThemeIcon(theme) {
  const toggle = document.getElementById('themeToggle');
  if (toggle) {
    toggle.textContent = theme === 'dark' ? '☀️' : '🌙';
  }
}

// Event Listeners
document.addEventListener('DOMContentLoaded', () => {
  initDarkMode();
  loadData();
  
  // Tab switching
  document.querySelectorAll('.tab').forEach(tab => {
    tab.addEventListener('click', () => {
      document.querySelectorAll('.tab').forEach(t => t.classList.remove('active'));
      tab.classList.add('active');
      
      const tabName = tab.dataset.tab;
      document.getElementById('categoriesTab').style.display = tabName === 'categories' ? 'block' : 'none';
      document.getElementById('toolsTab').style.display = tabName === 'tools' ? 'block' : 'none';
    });
  });
  
  // Modal buttons
  document.getElementById('btnAddCategory').addEventListener('click', () => showCategoryModal());
  document.getElementById('btnAddTool').addEventListener('click', () => showToolModal());
  document.getElementById('btnCancelCategory').addEventListener('click', hideCategoryModal);
  document.getElementById('btnCancelTool').addEventListener('click', hideToolModal);
  
  // Forms
  document.getElementById('categoryForm').addEventListener('submit', saveCategory);
  document.getElementById('toolForm').addEventListener('submit', saveTool);
  
  // Theme toggle
  document.getElementById('themeToggle')?.addEventListener('click', toggleDarkMode);
});
