'use strict';

const { chromium } = require('playwright-core');
const { existsSync } = require('node:fs');

async function launchTemporary(options) {
  const { mkdtempSync, mkdirSync, writeFileSync, rmSync } = require('node:fs');
  const { join } = require('node:path');
  const dir = mkdtempSync(join(require('node:os').tmpdir(), 'independent-chrome-'));
  const cleanup = () => {
    try {
      rmSync(dir, { recursive: true, force: true, maxRetries: 10, retryDelay: 150 });
    } catch (err) {
      console.error('Temporary profile cleanup failed:', err.code);
    }
  };
  try {
    const profile = join(dir, 'Default');
    mkdirSync(profile, { mode: 0o700 });
    writeFileSync(join(profile, 'Preferences'), JSON.stringify({ translate: { enabled: false } }), { mode: 0o600 });
    const context = await chromium.launchPersistentContext(dir, options);
    // Allow the browser process to finish writing its final preferences.
    context.once('close', () => setTimeout(cleanup, 1200));
    return context;
  } catch (err) {
    cleanup();
    throw err;
  }
}

async function launch() {
  const bundled = existsSync(chromium.executablePath());
  const context = await launchTemporary({
    ...(bundled ? {} : { channel: 'chrome' }),
    headless: false,
    chromiumSandbox: true,
    viewport: null,
    ignoreDefaultArgs: ['--disable-popup-blocking', '--disable-extensions'],
    args: [process.platform === 'darwin'
      ? '--disable-features=Translate,MacAppCodeSignClone'
      : '--disable-features=Translate']
  });

  function watch(page) {
    page.once('close', () => {
      if (context.pages().length === 0) context.close().catch(console.error);
    });
  }
  context.on('page', watch);
  context.pages().forEach(watch);
  return context;
}

module.exports = { launch };
if (require.main === module) {
  launch().catch(error => {
    console.error(error.message);
    process.exitCode = 1;
  });
}
