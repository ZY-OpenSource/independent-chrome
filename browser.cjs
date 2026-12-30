'use strict';

const { chromium } = require('playwright-core');
const { existsSync } = require('node:fs');

async function launch() {
  const bundled = existsSync(chromium.executablePath());
  const context = await chromium.launchPersistentContext('', {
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
