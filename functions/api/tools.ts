interface Env {
  LINKS_DB: D1Database;
}

export const onRequest: PagesFunction<Env> = async (context) => {
  if (context.request.method === 'GET') {
    try {
      const tools = await context.env.LINKS_DB
        .prepare('SELECT * FROM tools ORDER BY display_order, name')
        .all();

      return new Response(JSON.stringify({ tools: tools.results || [] }), {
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
        category_id: string;
        name: string;
        description?: string;
        url: string;
        display_order?: number;
      };

      if (!body.category_id || !body.name || !body.url) {
        return new Response(JSON.stringify({ error: 'Category, name, and URL are required' }), {
          status: 400,
          headers: { 'Content-Type': 'application/json' }
        });
      }

      const id = crypto.randomUUID();
      
      await context.env.LINKS_DB
        .prepare(`
          INSERT INTO tools (id, category_id, name, description, url, display_order, created_at, updated_at)
          VALUES (?, ?, ?, ?, ?, ?, datetime('now'), datetime('now'))
        `)
        .bind(
          id,
          body.category_id,
          body.name,
          body.description || null,
          body.url,
          body.display_order || 0
        )
        .run();

      const tool = await context.env.LINKS_DB
        .prepare('SELECT * FROM tools WHERE id = ?')
        .bind(id)
        .first();

      return new Response(JSON.stringify({ tool }), {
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
