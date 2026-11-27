// Render each runs/<id>/index.html in stable Chrome at desktop and mobile widths,
// save screenshots, and measure where Japanese headings break and how much space each line leaves.
// usage: NODE_PATH=<dir with playwright-core> node scripts/measure-headings.cjs [root-dir] [id...]
const { chromium } = require("playwright-core");
const fs = require("fs");
const path = require("path");

const [workArg, ...idArgs] = process.argv.slice(2);
const work = path.resolve(workArg || path.join(__dirname, ".."));
const ids = idArgs.length
	? idArgs
	: fs.readdirSync(path.join(work, "runs")).filter((name) => name.includes("-wrap-ja-")).sort();
const outJson = process.env.OUT_JSON || path.join(work, "measurements", "wrap-3411.json");
const viewports = { desktop: { width: 1280, height: 900 }, mobile: { width: 390, height: 844 } };

function measure() {
	const seg = new Intl.Segmenter("ja", { granularity: "word" });
	const results = [];
	for (const el of document.querySelectorAll("h1, h2, h3")) {
		const text = el.textContent;
		if (!/[぀-ヿ一-鿿]/.test(text)) continue;
		const cs = getComputedStyle(el);
		const box = el.getBoundingClientRect();
		const contentWidth = box.width - parseFloat(cs.paddingLeft) - parseFloat(cs.paddingRight)
			- parseFloat(cs.borderLeftWidth) - parseFloat(cs.borderRightWidth);
		// Collect each character's rect in document order.
		const chars = [];
		const walker = document.createTreeWalker(el, NodeFilter.SHOW_TEXT);
		for (let node; (node = walker.nextNode()); ) {
			for (let i = 0; i < node.data.length; i++) {
				const r = document.createRange();
				r.setStart(node, i);
				r.setEnd(node, i + 1);
				const rect = [...r.getClientRects()].find((x) => x.width > 0);
				chars.push({ ch: node.data[i], rect });
			}
		}
		const lines = [];
		for (const c of chars) {
			if (!c.rect) {
				if (lines.length) lines.at(-1).text += c.ch;
				continue;
			}
			const last = lines.at(-1);
			if (last && Math.abs(c.rect.top - last.top) < c.rect.height / 2) {
				last.text += c.ch;
				last.left = Math.min(last.left, c.rect.left);
				last.right = Math.max(last.right, c.rect.right);
			} else {
				lines.push({ text: c.ch, top: c.rect.top, left: c.rect.left, right: c.rect.right });
			}
		}
		const joined = lines.map((l) => l.text).join("");
		const boundaries = new Set([0]);
		for (const s of seg.segment(joined)) boundaries.add(s.index + s.segment.length);
		let offset = 0;
		const out = lines.map((l, i) => {
			offset += l.text.length;
			const width = l.right - l.left;
			const isLast = i === lines.length - 1;
			return {
				text: l.text.trim(),
				breakAfterChar: isLast ? null : offset,
				breakAtWordBoundary: isLast ? null : boundaries.has(offset),
				around: isLast ? null : `${joined.slice(Math.max(0, offset - 3), offset)}|${joined.slice(offset, offset + 3)}`,
				width: Math.round(width),
				fillRatio: +(width / contentWidth).toFixed(3),
				rightBlankRatio: +(1 - width / contentWidth).toFixed(3),
			};
		});
		results.push({
			tag: el.tagName.toLowerCase(),
			text: text.trim(),
			containerContentWidth: Math.round(contentWidth),
			fontSize: cs.fontSize,
			computed: {
				textWrap: cs.textWrap || cs.textWrapMode,
				textWrapStyle: cs.textWrapStyle,
				wordBreak: cs.wordBreak,
				overflowWrap: cs.overflowWrap,
				lineBreak: cs.lineBreak,
				lang: el.closest("[lang]")?.getAttribute("lang") ?? null,
				maxWidth: cs.maxWidth,
				fontFamily: cs.fontFamily,
				fontWeight: cs.fontWeight,
			},
			lines: out,
		});
	}
	return results;
}

(async () => {
	const browser = await chromium.launch({ channel: "chrome", headless: true });
	const report = { chrome: browser.version(), runs: {} };
	fs.mkdirSync(path.join(work, "screenshots"), { recursive: true });
	fs.mkdirSync(path.dirname(outJson), { recursive: true });
	for (const id of ids) {
		const file = path.join(work, "runs", id, "index.html");
		if (!fs.existsSync(file)) {
			report.runs[id] = { error: "index.html missing" };
			continue;
		}
		report.runs[id] = {};
		for (const [name, vp] of Object.entries(viewports)) {
			const page = await browser.newPage({ viewport: vp, deviceScaleFactor: 2 });
			// Web fonts change line widths, so load them as a reader would and record what was fetched.
			const external = [];
			page.on("request", (req) => { if (/^https?:/.test(req.url())) external.push(req.url()); });
			await page.goto("file://" + file, { waitUntil: "networkidle" });
			await page.evaluate(() => document.fonts.ready);
			await page.waitForTimeout(300);
			await page.screenshot({ path: path.join(work, "screenshots", `${id}-${name}.png`) });
			report.runs[id][name] = { external, headings: await page.evaluate(measure) };
			await page.close();
		}
	}
	await browser.close();
	fs.writeFileSync(outJson, JSON.stringify(report, null, 2) + "\n");
	console.log(JSON.stringify(report, null, 2));
})();
