module.exports = (req, res) => {
  const url = (process.env.SUPABASE_URL || '').trim();
  const anonKey = (process.env.SUPABASE_ANON_KEY || '').trim();
  res.setHeader('Content-Type', 'application/javascript; charset=utf-8');
  res.setHeader('Cache-Control', 'no-store');
  if (url && anonKey && !url.includes('YOUR_PROJECT')) {
    res.status(200).send(`window.KAALAI_SUPABASE=${JSON.stringify({ url, anonKey })};`);
  } else {
    res.status(200).send('');
  }
};
