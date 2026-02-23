interface Env {
  LINKS_DB: D1Database;
}

export const onRequest: PagesFunction<Env> = async (context) => {
  const categoryId = context.params.id as string;

  if (context.request.method === 'PUT') {
    try {
      const body = await context.request.json() as {
        name?: string;
        description?: string;
        icon?: string;
        display_order?: number;
      };

      await context.env.LINKS_DB
        .prepare(`
          UPDATE categories 
          SET name = COALESCE(?, name),
              description = COALESCE(?, description),
              icon = COALESCE(?, icon),
              display_order = COALESCE(?, display_order),
              updated_at = datetime('now')
          WHERE id = ?
        `)
        .bind(
          body.name || null,
          body.description || null,
          body.icon || null,
          body.display_order !== undefined ? body.display_order : null,
          categoryId
        )
        .run();

      return new Response(JSON.stringify({ success: true }), {
        headers: { 'Content-Type': 'application/json' }
      });
    } catch (err: any) {
      return new Response(JSON.stringify({ error: err.message }), {
        status: 500,
        headers: { 'Content-Type': 'application/json' }
      });
    }
  }

  if (context.request.method === 'DELETE') {
    try {
      // Delete category and all its tools (CASCADE)
      await context.env.LINKS_DB
        .prepare('DELETE FROM categories WHERE id = ?')
        .bind(categoryId)
        .run();

      return new Response(JSON.stringify({ success: true }), {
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
