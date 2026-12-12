<script lang="ts">
	import Boxes from '@lucide/svelte/icons/boxes';
	import Braces from '@lucide/svelte/icons/braces';
	import FunctionSquare from '@lucide/svelte/icons/square-function';
	import Waypoints from '@lucide/svelte/icons/waypoints';
	import Layers from '@lucide/svelte/icons/layers';
	import Globe from '@lucide/svelte/icons/globe';
	import ArrowRight from '@lucide/svelte/icons/arrow-right';
	import { reveal, parallax } from '$lib/actions/reveal.js';

	const IR_PRIMITIVES = [
		{
			icon: Boxes,
			token: 'Module',
			title: 'Modules & Packages',
			description:
				'Directory-driven or declaration-driven containers (Java packages, Rust mod trees, C++ namespaces, Python modules) forming the compound graph hierarchy.',
			footer: 'ModuleContainment · Imports'
		},
		{
			icon: Braces,
			token: 'StructuredType',
			title: 'Structured Types',
			description:
				'Classes, structs, interfaces, traits, and enums captured with nested inner types, member fields, generic parameters, and supertypes.',
			footer: 'IsA · Implements · NestedIn'
		},
		{
			icon: FunctionSquare,
			token: 'Callable',
			title: 'Callables & Fields',
			description:
				'Methods, constructors, free functions, static variables, and typed fields extracted with full parameter, return, and local variable type bindings.',
			footer: 'Calls · Instantiates · AccessesField'
		},
		{
			icon: Waypoints,
			token: 'DependencyEdge',
			title: '16 Formal Edge Kinds',
			description:
				'Every resolved reference maps to a precise semantic edge distinguishing inheritance, type usage, invocations, casts, aliases, and annotations.',
			footer: 'Structural · Behavioral · Metadata'
		}
	] as const;
</script>

<section id="polyglot" class="scroll-mt-16 border-b border-border/80 py-20 sm:py-28">
	<div class="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
		<div use:reveal class="flex flex-col justify-between gap-4 md:flex-row md:items-end">
			<div class="max-w-2xl">
				<p class="font-mono text-xs tracking-wider text-muted-foreground uppercase">
					Unified Polyglot IR
				</p>
				<h2 class="mt-2 text-2xl font-semibold tracking-tight text-foreground sm:text-3xl">
					One canonical architectural model across five languages.
				</h2>
				<p class="mt-3 text-sm leading-6 text-muted-foreground sm:text-base">
					Modern repositories rarely live in a single ecosystem. Omnideps scans polyglot codebases
					together and normalizes every component into one queryable graph.
				</p>
			</div>

			<a
				href="/docs/architecture/languages"
				class="inline-flex shrink-0 items-center gap-1.5 text-sm font-medium text-foreground underline decoration-border underline-offset-4 transition-colors hover:decoration-foreground"
			>
				Explore Language Semantics
				<ArrowRight class="size-3.5" />
			</a>
		</div>

		<!-- Featured Split Band: Polyglot Convergence Artwork + Real Visual Legend Capture -->
		<div class="mt-12 grid grid-cols-1 gap-5 lg:grid-cols-12">
			<!-- Polyglot Convergence Editorial Card -->
			<div
				use:reveal={{ delay: 50 }}
				class="flex flex-col justify-between overflow-hidden rounded-2xl border border-border bg-[#0d0d0d] lg:col-span-6"
			>
				<div class="relative aspect-[16/9] w-full overflow-hidden">
					<img
						use:parallax={18}
						src="/art/abstract-polyglot.jpg"
						alt="Five machined dark graphite geometric monoliths converging along titanium channels into a single unified central prism core"
						loading="lazy"
						decoding="async"
						class="h-full w-full object-cover object-center"
					/>
					<div
						aria-hidden="true"
						class="pointer-events-none absolute inset-x-0 bottom-0 h-20 bg-gradient-to-t from-[#0d0d0d] to-transparent"
					></div>
				</div>

				<div class="p-6 pt-2 sm:p-7 sm:pt-3">
					<div class="flex items-center justify-between gap-2">
						<div class="flex items-center gap-2 text-neutral-100">
							<Globe class="size-4 text-neutral-400" />
							<h3 class="text-base font-semibold tracking-tight">
								Single-Pass Polyglot Scanning
							</h3>
						</div>
						<span class="font-mono text-[11px] text-neutral-400">src/language.rs</span>
					</div>

					<p class="mt-2.5 text-sm leading-6 text-neutral-400">
						Point Omnideps at any folder mixing Java services, Rust libraries, Python scripts, and
						native C/C++ headers. File extensions dispatch automatically to their grammar and merge
						into a single dependency graph.
					</p>

					<!-- Minimalist Language Channel Indicator -->
					<div class="mt-5 border-t border-white/10 pt-4">
						<div
							class="flex items-center justify-between font-mono text-[10px] text-neutral-400 tabular-nums"
						>
							<span class="text-neutral-200">.java</span>
							<span>.rs</span>
							<span>.py</span>
							<span>.cpp / .hpp</span>
							<span>.c / .h</span>
						</div>
						<div class="mt-1.5 flex h-1.5 w-full overflow-hidden rounded-full bg-white/10">
							<div class="h-full w-[28%] bg-emerald-500/75"></div>
							<div class="h-full w-[18%] border-l border-[#0d0d0d] bg-orange-500/65"></div>
							<div class="h-full w-[18%] border-l border-[#0d0d0d] bg-blue-500/60"></div>
							<div class="h-full w-[18%] border-l border-[#0d0d0d] bg-neutral-300/45"></div>
							<div class="h-full w-[18%] border-l border-[#0d0d0d] bg-neutral-500/45"></div>
						</div>
					</div>
				</div>
			</div>

			<!-- Real Visual Legend & Edge Taxonomy Card -->
			<div
				use:reveal={{ delay: 140 }}
				class="flex flex-col justify-between overflow-hidden rounded-2xl border border-border bg-card/35 lg:col-span-6"
			>
				<div
					class="relative aspect-[16/9] w-full overflow-hidden border-b border-border/80 bg-[#141414]"
				>
					<img
						src="/screenshots/omnideps-legend.png"
						alt="Omnideps Architectural Legend detailing visual encoding for modules, classes, interfaces, functions, fields, and enums"
						loading="lazy"
						decoding="async"
						class="h-full w-full object-cover object-top"
					/>
					<div
						aria-hidden="true"
						class="pointer-events-none absolute inset-x-0 bottom-0 h-16 bg-gradient-to-t from-background/85 to-transparent"
					></div>
				</div>

				<div class="p-6 sm:p-7">
					<div class="flex items-center justify-between gap-2">
						<div class="flex items-center gap-2 text-foreground">
							<Layers class="size-4 text-muted-foreground" />
							<h3 class="text-base font-semibold tracking-tight">
								Typed Components &amp; Visual Grammar
							</h3>
						</div>
						<span class="font-mono text-[11px] text-muted-foreground">16 edge kinds</span>
					</div>

					<p class="mt-2.5 text-sm leading-6 text-muted-foreground">
						Every entity type and architectural edge carries a distinct shape, container nesting,
						and stroke style — separating structural contracts (<code
							class="font-mono text-xs text-foreground">IsA</code
						>, <code class="font-mono text-xs text-foreground">Implements</code>) from runtime
						behavior (<code class="font-mono text-xs text-foreground">Calls</code>,
						<code class="font-mono text-xs text-foreground">Instantiates</code>).
					</p>

					<div
						class="mt-5 flex items-center justify-between border-t border-border/70 pt-4 font-mono text-[11px] text-muted-foreground"
					>
						<span>Structural · Behavioral · Containment</span>
						<a
							href="/demo"
							class="font-sans text-xs font-medium text-foreground underline decoration-border underline-offset-4 transition-colors hover:decoration-foreground"
						>
							Open Playground →
						</a>
					</div>
				</div>
			</div>
		</div>

		<!-- Four Core IR Primitive Cards -->
		<div class="mt-5 grid grid-cols-1 gap-5 sm:grid-cols-2 lg:grid-cols-4">
			{#each IR_PRIMITIVES as item, idx (item.token)}
				{@const Icon = item.icon}
				<div
					use:reveal={{ delay: 40 + idx * 70 }}
					class="flex flex-col justify-between rounded-2xl border border-border bg-card/30 p-6"
				>
					<div>
						<div class="flex items-center justify-between">
							<span
								class="inline-flex size-8 items-center justify-center rounded-lg border border-border bg-background text-foreground"
							>
								<Icon class="size-4" />
							</span>
							<span class="font-mono text-[11px] text-muted-foreground">{item.token}</span>
						</div>
						<h3 class="mt-4 text-base font-semibold text-foreground">{item.title}</h3>
						<p class="mt-2 text-sm leading-6 text-muted-foreground">
							{item.description}
						</p>
					</div>
					<div
						class="mt-5 border-t border-border/60 pt-3.5 font-mono text-[11px] text-muted-foreground"
					>
						{item.footer}
					</div>
				</div>
			{/each}
		</div>
	</div>
</section>
