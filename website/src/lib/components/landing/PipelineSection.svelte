<script lang="ts">
	import Code2 from '@lucide/svelte/icons/code-2';
	import GitBranch from '@lucide/svelte/icons/git-branch';
	import Network from '@lucide/svelte/icons/network';
	import ArrowRight from '@lucide/svelte/icons/arrow-right';
	import { reveal, parallax } from '$lib/actions/reveal.js';

	const STAGES = [
		{
			step: '01',
			phase: 'Extract Concrete Syntax',
			command: 'Phase 1 · ε',
			icon: Code2,
			screenshot: '/screenshots/omnideps-playground.png',
			screenshotAlt: 'Omnideps Live Playground parsing Java source code into structured entities',
			summary:
				'Discovers source files across your workspace and parses each translation unit in parallel using official Tree-sitter grammars — no compiler setup or build step required.',
			points: [
				'Multi-threaded parsing across all available CPU cores via Rayon',
				'Extracts modules, packages, classes, traits, enums, callables, and fields',
				'Works directly on incomplete or polyglot repositories without manifests'
			]
		},
		{
			step: '02',
			phase: 'Resolve Types & Scopes',
			command: 'Phase 2 · ρ',
			icon: GitBranch,
			screenshot: '/screenshots/omnideps-inspector.png',
			screenshotAlt: 'Omnideps Node Inspector showing resolved outgoing Calls, Instantiates, and UsesLocalType edges',
			summary:
				'Normalizes language-specific AST constructs into a canonical Intermediate Representation and resolves symbolic references across file and module boundaries.',
			points: [
				'Tracks local scopes, receiver types (this / self), and chained member calls',
				'Walks inheritance hierarchies, interface contracts, and generic type bounds',
				'Separates language primitives and external libraries from project internals'
			]
		},
		{
			step: '03',
			phase: 'Synthesize & Explore Graph',
			command: 'Phase 3 · γ',
			icon: Network,
			screenshot: '/screenshots/omnideps-graph.png',
			screenshotAlt: 'Omnideps Cytoscape compound dependency graph with interactive filters',
			summary:
				'Builds a directed architectural multi-graph with 16 formal edge kinds ready for interactive exploration in the embedded visualizer or automated CI pipelines.',
			points: [
				'Force-directed compound layout grouping types and methods inside modules',
				'Live filtering by structural vs. behavioral edges and entity categories',
				'Export directly to Cytoscape JSON, raw IR JSON, or CSV dependency reports'
			]
		}
	] as const;
</script>

<section id="pipeline" class="scroll-mt-16 border-b border-border/80 py-20 sm:py-28">
	<div class="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
		<div use:reveal class="flex flex-col justify-between gap-4 md:flex-row md:items-end">
			<div class="max-w-2xl">
				<p class="font-mono text-xs tracking-wider text-muted-foreground uppercase">
					Three-Phase Pipeline
				</p>
				<h2 class="mt-2 text-2xl font-semibold tracking-tight text-foreground sm:text-3xl">
					From raw source files to a resolved architecture graph.
				</h2>
				<p class="mt-3 text-sm leading-6 text-muted-foreground sm:text-base">
					Omnideps separates syntactic parsing from semantic resolution and graph synthesis,
					keeping language grammars cleanly isolated from architectural analysis.
				</p>
			</div>

			<a
				href="/docs/architecture/overview"
				class="inline-flex shrink-0 items-center gap-1.5 text-sm font-medium text-foreground underline decoration-border underline-offset-4 transition-colors hover:decoration-foreground"
			>
				Read Pipeline Architecture
				<ArrowRight class="size-3.5" />
			</a>
		</div>

		<!-- Editorial Abstract Architecture Strip (3-Stage Smoked Glass Plates) -->
		<div
			use:reveal={{ delay: 70 }}
			class="mt-12 grid grid-cols-1 overflow-hidden rounded-2xl border border-border bg-[#0d0d0d] lg:grid-cols-12"
		>
			<div class="relative overflow-hidden lg:col-span-7">
				<img
					use:parallax={20}
					src="/art/abstract-pipeline.jpg"
					alt="Abstract monochrome 3D smoked-glass plates symbolizing AST extraction, canonical IR aperture normalization, and directed dependency graph synthesis"
					loading="lazy"
					decoding="async"
					class="h-60 w-full object-cover object-center sm:h-72 lg:h-full"
				/>
				<div
					aria-hidden="true"
					class="pointer-events-none absolute inset-0 bg-gradient-to-t from-[#0d0d0d] via-transparent to-transparent lg:bg-gradient-to-r lg:from-transparent lg:via-transparent lg:to-[#0d0d0d]"
				></div>
			</div>

			<div class="flex flex-col justify-center p-6 sm:p-8 lg:col-span-5 lg:p-10">
				<p class="font-mono text-[11px] tracking-wider text-neutral-400 uppercase">
					Formal Composition · φ = γ ∘ ρ ∘ ε
				</p>
				<h3 class="mt-2.5 text-xl font-semibold tracking-tight text-neutral-100">
					Syntax stays local. Architectural semantics stay uniform.
				</h3>
				<p class="mt-3 text-sm leading-6 text-neutral-400">
					Instead of writing a separate analyzer per ecosystem, every language parser emits one
					canonical Intermediate Representation. Symbol resolution and dependency graph construction
					then run over the exact same formal model regardless of source language.
				</p>
				<div
					class="mt-6 flex flex-wrap items-center gap-3 border-t border-white/10 pt-5 font-mono text-xs text-neutral-300 tabular-nums"
				>
					<span>CST (ε)</span>
					<span class="text-white/25">→</span>
					<span>Resolved IR (ρ)</span>
					<span class="text-white/25">→</span>
					<span>Graph G = ⟨V, E⟩ (γ)</span>
				</div>
			</div>
		</div>

		<!-- 3-Stage Cards with Real Product Captures -->
		<div class="mt-6 grid grid-cols-1 gap-5 lg:grid-cols-3">
			{#each STAGES as stage, idx (stage.step)}
				{@const Icon = stage.icon}
				<article
					use:reveal={{ delay: idx * 110 }}
					class="flex flex-col overflow-hidden rounded-2xl border border-border bg-card/30"
				>
					<!-- Real Screenshot Window -->
					<div
						class="relative aspect-[16/10] w-full overflow-hidden border-b border-border/80 bg-[#141414]"
					>
						<img
							src={stage.screenshot}
							alt={stage.screenshotAlt}
							loading="lazy"
							decoding="async"
							class="h-full w-full object-cover object-top"
						/>
						<div
							aria-hidden="true"
							class="pointer-events-none absolute inset-x-0 bottom-0 h-14 bg-gradient-to-t from-background/85 to-transparent"
						></div>
						<span
							class="absolute bottom-3 left-4 inline-flex items-center gap-1.5 rounded-md border border-border/80 bg-background/85 px-2 py-0.5 font-mono text-[11px] text-foreground tabular-nums backdrop-blur-sm"
						>
							{stage.step} · {stage.command}
						</span>
					</div>

					<div class="flex flex-1 flex-col p-6">
						<div class="flex items-center gap-2.5">
							<span
								class="inline-flex size-8 items-center justify-center rounded-lg border border-border bg-background text-foreground"
							>
								<Icon class="size-4" />
							</span>
							<h3 class="text-base font-semibold tracking-tight text-foreground">
								{stage.phase}
							</h3>
						</div>

						<p class="mt-3 text-sm leading-6 text-muted-foreground">
							{stage.summary}
						</p>

						<ul
							class="mt-5 space-y-2 border-t border-border/70 pt-4 text-xs leading-5 text-muted-foreground"
						>
							{#each stage.points as point (point)}
								<li class="flex items-start gap-2">
									<span class="mt-1.5 size-1 shrink-0 rounded-full bg-foreground/60"></span>
									<span>{point}</span>
								</li>
							{/each}
						</ul>
					</div>
				</article>
			{/each}
		</div>
	</div>
</section>
