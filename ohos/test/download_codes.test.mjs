import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { stripTypeScriptTypes } from 'node:module';
import test from 'node:test';

const file = new URL('../entry/src/main/ets/entryability/DownloadCodesPlugin.ets', import.meta.url);
const source = stripTypeScriptTypes(readFileSync(file, 'utf8').replace(/^import [^;]+;/gm, ''));

const { default: makePlugin } = await import('data:text/javascript,' + encodeURIComponent(
  'export default function makePlugin(asset, util) { return (' +
  source.replace('export default class', 'class') + ') }'
));

test('saves, reads and removes an individual device asset without exposing errors', async () => {
  const stored = new Map();
  const asset = {
    Tag: { ALIAS: 1, ACCESSIBILITY: 2, SECRET: 3, RETURN_TYPE: 4 },
    Accessibility: { DEVICE_UNLOCKED: 1 },
    ReturnType: { ALL: 2 },
    add(attributes) {
      assert.equal(attributes.get(2), 1);
      stored.set(attributes.get(1).toString(), attributes.get(3));
    },
    query(attributes) {
      assert.equal(attributes.get(4), 2);
      const value = stored.get(attributes.get(1).toString());
      if (!value) throw Object.assign(new Error(), { code: 24000002 });
      return [new Map([[3, value]])];
    },
    remove(attributes) { stored.delete(attributes.get(1).toString()); },
  };
  const Plugin = makePlugin(asset, { TextEncoder: class {
    encodeInto(text) { return new TextEncoder().encode(text); }
  } });
  const plugin = new Plugin();
  async function invoke(method, id, value) {
    const call = { method, argument: key => ({ id, value })[key] };
    let response;
    await plugin.onMethodCall(call, {
      success: data => { response = data; },
      error: (code, message) => { response = { code, message }; },
    });
    return response;
  }
  const example = new Uint8Array([1, 3, 5]);
  await invoke('write', 'first', example);
  await invoke('write', 'second', new Uint8Array([2]));
  assert.deepEqual(await invoke('read', 'first'), example);
  await invoke('delete', 'first');
  assert.equal(await invoke('read', 'first'), null);
  assert.deepEqual(await invoke('read', 'second'), new Uint8Array([2]));
  asset.add = () => { throw new Error('private content'); };
  assert.deepEqual(await invoke('write', 'third', example),
    { code: 'STORAGE_UNAVAILABLE', message: 'Could not access download codes' });
});
