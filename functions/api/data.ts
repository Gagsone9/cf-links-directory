interface Env {
  LINKS_DB: D1Database;
}

export const onRequest: PagesFunction<Env> = async (context) => {
  try {
    // Get all categories
    const categories = await context.env.LINKS_DB
      .prepare('SELECT * FROM categories ORDER BY display_order, name')
      .all();

    // Get all tools
    const tools = await context.env.LINKS_DB
      .prepare('SELECT * FROM tools ORDER BY display_order, name')
      .all();

    return new Response(JSON.stringify({
      categories: categories.results || [],
      tools: tools.results || []
    }), {
      headers: { 'Content-Type': 'application/json' }
    });
  } catch (err: any) {
    console.error('Data fetch error:', err);
    return new Response(JSON.stringify({ error: err.message }), {
      status: 500,
      headers: { 'Content-Type': 'application/json' }
    });
  }
};
