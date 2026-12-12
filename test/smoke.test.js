const test = require('node:test');
const assert = require('node:assert');

test('lodash still works', () => {
  const _ = require('lodash');
  assert.deepStrictEqual(_.uniq([1, 1, 2]), [1, 2]);
});

test('marked still works', () => {
  const marked = require('marked');
  assert.ok(String(marked('# hi')).includes('<h1'));
});

test('moment still works', () => {
  const moment = require('moment');
  assert.strictEqual(moment('2020-01-02').format('YYYY'), '2020');
});
