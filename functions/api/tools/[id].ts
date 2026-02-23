interface Env {
  LINKS_DB: D1Database;
}

export const onRequest: PagesFunction<Env> = async (context) => {
  const toolId = context.params.id as string;

  if (context.request.method === 'PUT') {
    try {
      const body = await context.request.json() as {
        category_id?: string;
        name?: string;
        description?: string;
        url?: string;
        display_order?: number;
      };

      await context.env.LINKS_DB
        .prepare(`
          UPDATE tools 
          SET category_id = COALESCE(?, category_id),
              name = COALESCE(?, name),
              description = COALESCE(?, description),
              url = COALESCE(?, url),
              display_order = COALESCE(?, display_order),
              updated_at = datetime('now')
          WHERE id = ?
        `)
        .bind(
          body.category_id || null,
          body.name || null,
          body.description || null,
          body.url || null,
          body.display_order !== undefined ? body.display_order : null,
          toolId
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
      await context.env.LINKS_DB
        .prepare('DELETE FROM tools WHERE id = ?')
        .bind(toolId)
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
