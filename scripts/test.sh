#!/bin/sh
set -eu

for script in .paseo/*.sh scripts/*.sh; do
  sh -n "$script"
done

node <<'JS'
const assert = require('node:assert/strict');
const { worktree, scripts } = require('./paseo.json');

assert.equal(worktree.setup, 'sh .paseo/setup.sh');
assert.equal(scripts['template-check'].command, 'sh scripts/template-check.sh');
assert.equal(scripts['project-status'].command, 'sh scripts/project.sh status');
assert.equal(scripts.verify.command, 'sh scripts/project.sh verify');
assert.equal(scripts.check.command, 'sh .paseo/check.sh');
JS
