'use strict';
const test = require('node:test');
const assert = require('node:assert/strict');
const { once } = require('node:events');
const { launch } = require(process.env.TEST_BROWSER_MODULE || './browser.cjs');

test('one window per launch, isolated cookies and independent shutdown', { timeout: 45000 }, async t => {
  const a = await launch();
  t.after(() => a.close());
  const b = await launch();
  t.after(() => b.close());
  assert.equal(a.pages().length, 1);
  assert.equal(b.pages().length, 1);
  const first = a.pages()[0];
  await first.goto('chrome://version/');
  const profile = await first.locator('#profile_path').innerText();
  const root = require('node:path').dirname(profile);
  assert.match(require('node:path').basename(root), /^independent-chrome-/);
  const command = await first.locator('#command_line').innerText();
  const disabled = [...command.matchAll(/--disable-features=([^\s"]+)/g)].at(-1)[1].split(',');
  assert.ok(disabled.includes('Translate'));
  if (process.platform === 'darwin') assert.ok(disabled.includes('MacAppCodeSignClone'));
  await first.goto('chrome://settings/languages');
  const translate = first.locator('#offerTranslateOtherLanguages');
  await translate.waitFor({ state: 'visible', timeout: 10000 });
  assert.equal(await translate.evaluate(toggle => toggle.checked), false);
  const url = 'https://example.invalid/';
  await a.addCookies([{ name: 'session', value: 'first', url }]);
  const tab = await a.newPage();
  await a.pages()[0].close();
  assert.equal((await tab.context().cookies(url))[0].value, 'first');
  assert.deepEqual(await b.cookies(url), []);
  const closed = once(a, 'close');
  await tab.close();
  await closed;
  assert.equal(await b.pages()[0].evaluate(() => 2 + 2), 4);
  const done = once(b, 'close');
  await b.pages()[0].close();
  await done;
  for (let i = 0; i < 100 && require('node:fs').existsSync(root); i++) {
    await new Promise(resolve => setTimeout(resolve, 150));
  }
  assert.equal(require('node:fs').existsSync(root), false);
});
