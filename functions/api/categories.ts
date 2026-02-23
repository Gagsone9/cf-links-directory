interface Env {
  LINKS_DB: D1Database;
}

export const onRequest: PagesFunction<Env> = async (context) => {
  if (context.request.method === 'GET') {
    try {
      const categories = await context.env.LINKS_DB
        .prepare('SELECT * FROM categories ORDER BY display_order, name')
        .all();

      return new Response(JSON.stringify({ categories: categories.results || [] }), {
        headers: { 'Content-Type': 'application/json' }
      });
    } catch (err: any) {
      return new Response(JSON.stringify({ error: err.message }), {
        status: 500,
        headers: { 'Content-Type': 'application/json' }
      });
    }
  }

  if (context.request.method === 'POST') {
    try {
      const body = await context.request.json() as {
        name: string;
        description?: string;
        icon?: string;
        display_order?: number;
      };

      if (!body.name) {
        return new Response(JSON.stringify({ error: 'Name is required' }), {
          status: 400,
          headers: { 'Content-Type': 'application/json' }
        });
      }

      const id = crypto.randomUUID();
      
      await context.env.LINKS_DB
        .prepare(`
          INSERT INTO categories (id, name, description, icon, display_order, created_at, updated_at)
          VALUES (?, ?, ?, ?, ?, datetime('now'), datetime('now'))
        `)
        .bind(
          id,
          body.name,
          body.description || null,
          body.icon || null,
          body.display_order || 0
        )
        .run();

      const category = await context.env.LINKS_DB
        .prepare('SELECT * FROM categories WHERE id = ?')
        .bind(id)
        .first();

      return new Response(JSON.stringify({ category }), {
        headers: { 'Content-Type': 'application/json' }
      });
    } catch (err: any) {
      return new Response(JSON.stringify({ error: err.message }), {
        status: 500,
        headers: { 'Content-Type': 'application/json' }
      });
    }
  }

  return new Response('Method not allowed', { status: 405 });
};
