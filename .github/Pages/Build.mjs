// 只导出已登记的 Git 文件。工作树里的未暂存改动和 Pods 不参与发布。
import assert from 'node:assert/strict'
import {execFileSync} from 'node:child_process'
import {mkdirSync, writeFileSync} from 'node:fs'
import {dirname, join, resolve} from 'node:path'
import {fileURLToPath} from 'node:url'

const root = fileURLToPath(new URL('../../', import.meta.url))
const git = (...args) => execFileSync('git', args, {cwd: root, encoding: 'utf8', maxBuffer: 8 * 1024 * 1024})
assert(process.argv.length === 3, '用法 node .github/Pages/Build.mjs 新目录')
const output = resolve(process.argv[2])
const sites = [
  {from: '.官网/', to: '', link: '../JobsSwiftModules/.官网/index.html', publicLink: './JobsSwiftModules/index.html'},
  {from: 'JobsSwiftModules/.官网/', to: 'JobsSwiftModules/', link: '../../.官网/index.html', publicLink: '../index.html'}
]
const assets = ['index.html', 'app.js', 'style.css']
const publicFiles = site => site.to ? assets : [...assets, 'Bridge.html']
const expected = sites.flatMap(site => publicFiles(site).map(file => site.from + file))
const index = new Map()
for (const entry of git('ls-files', '--stage', '-z', '--', ...sites.map(site => site.from)).split('\0')) {
  if (!entry) continue
  const [meta, path] = entry.split('\t')
  const [mode, oid, stage] = meta.split(' ')
  assert.equal(stage, '0', path)
  index.set(path, {mode, oid})
}
const attrs = git('check-attr', '--cached', '-z', 'jobs-pages', '--', ...index.keys()).split('\0')
const published = []
for (let i = 0; i < attrs.length - 1; i += 3) {
  if (attrs[i + 2] === 'set') published.push(attrs[i])
}
assert.deepEqual(published.sort(), expected.sort(), '请核对两个站点的 .gitattributes 发布清单及已暂存文件')

const files = new Map()
for (const site of sites) {
  for (const file of publicFiles(site)) {
    const path = site.from + file
    const {mode, oid} = index.get(path)
    assert.equal(mode, '100644', path)
    const source = git('cat-file', 'blob', oid)
    assert(source.trim() && !source.startsWith('version https://git-lfs.github.com/spec'), path)
    if (file === 'index.html') {
      assert(source.includes(site.link), path + ' 缺少两站互跳入口')
      assert(source.includes('app.js') && source.includes('style.css'), path + ' 缺少脚本或样式')
    }
    // 开发时两个隐藏目录均可双击打开，上线后路径与 iOS 组件目录一致。
    const body = source.replaceAll(site.link, site.publicLink)
    assert(!body.includes('/.官网/'), path + ' 仍含本地资源地址')
    files.set(site.to + file, body)
  }
}
mkdirSync(output)
for (const [path, body] of files) {
  const target = join(output, path)
  mkdirSync(dirname(target), {recursive: true})
  writeFileSync(target, body, {flag: 'wx'})
}
console.log('工程首页与 JobsSwiftModules 组件目录已导出，共', files.size, '个文件')
