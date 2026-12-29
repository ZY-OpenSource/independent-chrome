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
});
