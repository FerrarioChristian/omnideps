<script lang="ts">
	import { onMount } from 'svelte';
	import ArrowRight from '@lucide/svelte/icons/arrow-right';
	import Box from '@lucide/svelte/icons/box';
	import Cpu from '@lucide/svelte/icons/cpu';
	import Monitor from '@lucide/svelte/icons/monitor';
	import SlidersHorizontal from '@lucide/svelte/icons/sliders-horizontal';
	import FileJson from '@lucide/svelte/icons/file-json';
	import Check from '@lucide/svelte/icons/check';
	import Copy from '@lucide/svelte/icons/copy';
	import Play from '@lucide/svelte/icons/play';
	import GithubIcon from '@lucide/svelte/icons/github';
	import { Button } from '$lib/components/ui/button/index.js';
	import { reveal, parallax } from '$lib/actions/reveal.js';

	const REPO_URL = 'https://github.com/FerrarioChristian/omnideps';

	let copied = $state(false);
	let timer: ReturnType<typeof setTimeout> | null = null;

	const QUICK_CMD = `# Analyze a repository and export Cytoscape + CSV metrics
omnideps analyze ./my-project -o graph.json -c summary.csv

# Launch the embedded interactive web visualizer
omnideps serve --port 3000`;

	async function copyCommand() {
		try {
			await navigator.clipboard.writeText(QUICK_CMD);
			copied = true;
			if (timer) clearTimeout(timer);
			timer = setTimeout(() => {
				copied = false;
			}, 1800);
		} catch {
			copied = false;
		}
	}

	onMount(() => {
		return () => {
			if (timer) clearTimeout(timer);
		};
	});

	const CAPABILITIES = [
		{
			icon: Box,
			title: 'Zero Runtime Dependencies',
			desc: 'Ships as one native executable for macOS (Apple Silicon & Intel), Linux, and Windows. No JVM, Python, or Node.js required.'
		},
		{
			icon: Cpu,
			title: 'Sub-Second Parallel Throughput',
			desc: 'Scans directories and parses syntax trees concurrently across CPU threads with a dedicated 64 MB worker stack for deep C/C++ ASTs.'
		},
		{
			icon: Monitor,
			title: 'Embedded Interactive Visualizer',
			desc: 'The full web interface, benchmark runner, and architectural legend are bundled right inside the executable.'
		},
		{
			icon: SlidersHorizontal,
			title: 'Customizable Architectural Rules',
			desc: 'Override module discovery, scoping strategies, and resolution behavior per codebase with an optional omnideps.json.'
		},
		{
			icon: FileJson,
			title: 'Scriptable Outputs for CI & Research',
			desc: 'Export raw IR dumps, Cytoscape.js element arrays, and aggregated CSV metrics for downstream notebooks or architecture gates.'
		}
	] as const;

	const CLI_COMMANDS = [
		{
			cmd: 'omnideps analyze <path>',
			role: 'Core Extraction',
			detail:
				'Runs the full ε → ρ → γ pipeline on a file or directory, outputting Cytoscape JSON (-o), raw IR (--raw), CSV reports (-c), or summary stats (-s).'
		},
		{
			cmd: 'omnideps serve [--port 3000]',
			role: 'Web Explorer',
			detail:
				'Starts the embedded local server and opens the interactive Cytoscape graph explorer, custom snippet analyzer, and benchmark runner.'
		},
		{
			cmd: 'omnideps benchmark all',
			role: 'Verification',
			detail:
				'Executes empirical accuracy suites against curated ground-truth dependency datasets and writes per-language Markdown & CSV reports.'
		},
		{
			cmd: 'omnideps config init',
			role: 'Customization',
			detail:
				'Scaffolds a default omnideps.json configuration file so teams can tune language resolution strategies without recompiling.'
		}
	] as const;
</script>

<section id="quickstart" class="scroll-mt-16 py-20 sm:py-28">
	<div class="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
		<div class="grid grid-cols-1 gap-12 lg:grid-cols-12">
			<!-- Left Column: Practical Engineering Design -->
			<div use:reveal={{ delay: 40 }} class="lg:col-span-5">
				<p class="font-mono text-xs tracking-wider text-muted-foreground uppercase">
					Built for Real Repositories
				</p>
				<h2 class="mt-2 text-2xl font-semibold tracking-tight text-foreground sm:text-3xl">
					One standalone binary. Zero setup friction.
				</h2>
				<p class="mt-3 text-sm leading-6 text-muted-foreground">
					Designed to drop straight into a developer laptop, research pipeline, or Docker homelab
					without wrestling with build toolchains.
				</p>

				<div class="mt-8 space-y-5">
					{#each CAPABILITIES as item (item.title)}
						{@const Icon = item.icon}
						<div class="flex items-start gap-3.5">
							<span
								class="mt-0.5 flex size-8 shrink-0 items-center justify-center rounded-lg border border-border bg-card text-foreground"
							>
								<Icon class="size-4" />
							</span>
							<div>
								<h3 class="text-sm font-semibold text-foreground">{item.title}</h3>
								<p class="mt-1 text-xs leading-5 text-muted-foreground">{item.desc}</p>
							</div>
						</div>
					{/each}
				</div>

				<div class="mt-8">
					<a
						href="/docs/guides/custom-rules"
						class="inline-flex items-center gap-1.5 text-sm font-medium text-foreground underline decoration-border underline-offset-4 transition-colors hover:decoration-foreground"
					>
						Custom Rules &amp; Configuration Guide
						<ArrowRight class="size-3.5" />
					</a>
				</div>
			</div>

			<!-- Right Column: Single Executable Monolith Artwork + CLI Command Overview -->
			<div use:reveal={{ delay: 120 }} class="lg:col-span-7">
				<div class="overflow-hidden rounded-2xl border border-border bg-[#0d0d0d]">
					<!-- Bespoke Standalone Monolith Artwork -->
					<div class="relative aspect-[16/8] w-full overflow-hidden">
						<img
							use:parallax={18}
							src="/art/abstract-graph-core.jpg"
							alt="Precision-milled dark obsidian hexagonal architectural monolith with a smoked-glass window revealing an interlocked polyhedral dependency lattice"
							loading="lazy"
							decoding="async"
							class="h-full w-full object-cover object-center"
						/>
						<div
							aria-hidden="true"
							class="pointer-events-none absolute inset-x-0 bottom-0 h-24 bg-gradient-to-t from-[#0d0d0d] via-[#0d0d0d]/70 to-transparent"
						></div>
					</div>

					<div class="p-6 pt-2 sm:p-7 sm:pt-3">
						<p class="font-mono text-xs tracking-wider text-neutral-400 uppercase">
							Command-Line Interface
						</p>
						<h3 class="mt-1 text-xl font-semibold tracking-tight text-neutral-100">
							Everything packaged inside four predictable subcommands.
						</h3>

						<p class="mt-3 text-sm leading-6 text-neutral-400">
							Whether you want a quick interactive graph in your browser or machine-readable JSON
							artifacts in CI, every workflow runs from the same standalone binary.
						</p>

						<div class="mt-6 space-y-3">
							{#each CLI_COMMANDS as item (item.cmd)}
								<div class="rounded-xl border border-white/10 bg-white/[0.02] p-4">
									<div class="flex flex-wrap items-center justify-between gap-2">
										<code class="font-mono text-xs font-medium text-neutral-100">
											{item.cmd}
										</code>
										<span class="font-mono text-[10px] text-neutral-400 uppercase">
											{item.role}
										</span>
									</div>
									<p class="mt-1.5 text-xs leading-5 text-neutral-400">{item.detail}</p>
								</div>
							{/each}
						</div>

						<div
							class="mt-6 flex flex-wrap items-center justify-between gap-3 border-t border-white/10 pt-5"
						>
							<span class="font-mono text-xs text-neutral-400">
								omnideps dump-ir · omnideps export-cyto
							</span>
							<a
								href="/docs/cli/analyze"
								class="inline-flex items-center gap-1.5 text-sm font-medium text-neutral-100 underline decoration-white/25 underline-offset-4 transition-colors hover:decoration-neutral-100"
							>
								Full CLI Reference
								<ArrowRight class="size-3.5" />
							</a>
						</div>
					</div>
				</div>
			</div>
		</div>

		<!-- Bottom Quick-Start Developer Band -->
		<div
			use:reveal={{ delay: 60 }}
			class="relative mt-16 overflow-hidden rounded-2xl border border-border bg-card/45 p-6 sm:p-10"
		>
			<div
				aria-hidden="true"
				class="pointer-events-none absolute inset-x-0 top-0 h-px bg-gradient-to-r from-transparent via-foreground/25 to-transparent"
			></div>

			<div class="grid grid-cols-1 items-center gap-6 lg:grid-cols-12">
				<div class="lg:col-span-6">
					<h2 class="text-xl font-semibold tracking-tight text-foreground sm:text-2xl">
						Inspect your first codebase in under a minute.
					</h2>
					<p class="mt-2 text-sm leading-6 text-muted-foreground">
						Download a pre-compiled binary from GitHub Releases or try the live browser playground
						instantly without installing anything locally.
					</p>
					<div class="mt-5 flex flex-wrap items-center gap-3">
						<Button href="/docs/getting-started/quickstart" class="gap-2">
							Read Quickstart
							<ArrowRight class="size-4" />
						</Button>
						<Button variant="outline" href="/demo" class="gap-2">
							<Play class="size-3.5 fill-current" />
							Live Playground
						</Button>
						<Button
							variant="ghost"
							href={REPO_URL}
							target="_blank"
							rel="noreferrer"
							class="gap-2 text-muted-foreground hover:text-foreground"
						>
							<GithubIcon class="size-4" />
							GitHub
						</Button>
					</div>
				</div>

				<div class="lg:col-span-6">
					<div class="overflow-hidden rounded-xl border border-border bg-background">
						<div
							class="flex items-center justify-between border-b border-border/80 bg-card/50 px-3.5 py-2"
						>
							<span class="font-mono text-[11px] text-muted-foreground">
								Analyze &amp; visualize locally
							</span>
							<button
								type="button"
								onclick={copyCommand}
								class="inline-flex cursor-pointer items-center gap-1.5 rounded border border-border bg-background px-2 py-1 font-mono text-[11px] text-muted-foreground transition-colors hover:text-foreground"
							>
								{#if copied}
									<Check class="size-3 text-emerald-500" />
									Copied
								{:else}
									<Copy class="size-3" />
									Copy
								{/if}
							</button>
						</div>
						<pre class="overflow-x-auto p-4 font-mono text-xs leading-6 text-foreground/90"><code
								>{QUICK_CMD}</code
							></pre>
					</div>
				</div>
			</div>
		</div>
	</div>
</section>
