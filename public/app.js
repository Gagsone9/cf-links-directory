let allCategories = [];
let allTools = [];

async function loadData() {
  try {
    const response = await fetch('/api/data');
    const data = await response.json();
    allCategories = data.categories || [];
    allTools = data.tools || [];
    renderCategories();
  } catch (err) {
    console.error('Failed to load data:', err);
    showToast('Failed to load data', 'error');
  }
}

function renderCategories(searchTerm = '') {
  const container = document.getElementById('categoriesContainer');
  const emptyState = document.getElementById('emptyState');
  
  let filteredCategories = allCategories;
  let filteredTools = allTools;
  
  if (searchTerm) {
    const term = searchTerm.toLowerCase();
    
    // Filter tools by name or description
    filteredTools = allTools.filter(tool => 
      tool.name.toLowerCase().includes(term) ||
      (tool.description && tool.description.toLowerCase().includes(term)) ||
      tool.url.toLowerCase().includes(term)
    );
    
    // Only show categories that have matching tools
    const categoryIds = new Set(filteredTools.map(t => t.category_id));
    filteredCategories = allCategories.filter(cat => categoryIds.has(cat.id));
    
    // Also filter categories by name
    const matchingCategories = allCategories.filter(cat =>
      cat.name.toLowerCase().includes(term) ||
      (cat.description && cat.description.toLowerCase().includes(term))
    );
    
    matchingCategories.forEach(cat => {
      if (!categoryIds.has(cat.id)) {
        filteredCategories.push(cat);
      }
    });
  }
  
  if (filteredCategories.length === 0) {
    container.style.display = 'none';
    emptyState.style.display = 'block';
    return;
  }
  
  container.style.display = 'grid';
  emptyState.style.display = 'none';
  
  container.innerHTML = filteredCategories
    .sort((a, b) => a.display_order - b.display_order)
    .map(category => {
      const categoryTools = filteredTools
        .filter(tool => tool.category_id === category.id)
        .sort((a, b) => a.display_order - b.display_order);
      
      if (searchTerm && categoryTools.length === 0) {
        return '';
      }
      
      return `
        <div class="category-card">
          <div class="category-header">
            <span class="category-icon">${category.icon || '📁'}</span>
            <h2 class="category-title">${escapeHtml(category.name)}</h2>
          </div>
          ${category.description ? `<p class="category-description">${escapeHtml(category.description)}</p>` : ''}
          <div class="tools-list">
            ${categoryTools.length > 0 ? categoryTools.map(tool => `
              <a href="${escapeHtml(tool.url)}" target="_blank" class="tool-item">
                <div class="tool-info">
                  <div class="tool-name">${escapeHtml(tool.name)}</div>
                  ${tool.description ? `<div class="tool-description">${escapeHtml(tool.description)}</div>` : ''}
                </div>
                <span class="tool-link-icon">↗</span>
              </a>
            `).join('') : '<p style="color: var(--text-light); font-size: 14px;">No tools yet</p>'}
          </div>
        </div>
      `;
    })
    .filter(html => html)
    .join('');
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
    toggle.title = theme === 'dark' ? 'Switch to light mode' : 'Switch to dark mode';
  }
}

// Event Listeners
document.addEventListener('DOMContentLoaded', () => {
  initDarkMode();
  loadData();
  
  const searchInput = document.getElementById('searchInput');
  let searchTimeout;
  
  searchInput.addEventListener('input', (e) => {
    clearTimeout(searchTimeout);
    searchTimeout = setTimeout(() => {
      renderCategories(e.target.value.trim());
    }, 300);
  });
  
  document.getElementById('themeToggle')?.addEventListener('click', toggleDarkMode);
});
