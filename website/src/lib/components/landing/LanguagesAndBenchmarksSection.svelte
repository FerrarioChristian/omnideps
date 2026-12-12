<script lang="ts">
	import ArrowRight from '@lucide/svelte/icons/arrow-right';
	import Code from '@lucide/svelte/icons/code';
	import CheckCircle2 from '@lucide/svelte/icons/check-circle-2';
	import { reveal } from '$lib/actions/reveal.js';

	const LANGUAGES = [
		{
			name: 'Java',
			status: 'Stable',
			dot: 'bg-emerald-500',
			grammar: 'tree-sitter-java',
			capabilities:
				'Package hierarchies, inheritance chains, interface contracts, wildcard & static imports, annotations, and parameterized generics.'
		},
		{
			name: 'Rust',
			status: 'Experimental',
			dot: 'bg-amber-500',
			grammar: 'tree-sitter-rust',
			capabilities:
				'Crate & mod path resolution, structs, enums, trait implementations, impl blocks, and generic bounds.'
		},
		{
			name: 'Python',
			status: 'Experimental',
			dot: 'bg-amber-500',
			grammar: 'tree-sitter-python',
			capabilities:
				'Modules, class hierarchies, decorators, absolute & relative imports, and dynamic scope resolution.'
		},
		{
			name: 'C++',
			status: 'Experimental',
			dot: 'bg-amber-500',
			grammar: 'tree-sitter-cpp',
			capabilities:
				'Namespaces, classes, structs, qualified scope resolution (::), header includes, and template definitions.'
		},
		{
			name: 'C',
			status: 'Experimental',
			dot: 'bg-amber-500',
			grammar: 'tree-sitter-c',
			capabilities:
				'Translation & header units, struct fields, typedef aliases, function signatures, and include linking.'
		}
	] as const;

	const BENCHMARK_SUITES = [
		{ id: 'INH / IMP', desc: 'Class extends, abstract subclasses, interface & wildcard imports' },
		{ id: 'JAVA-GEN', desc: 'Parameterized fields, nested generic collections & return bounds' },
		{ id: 'CAL / ACC', desc: 'Instance/static method invocations, constructors & field accesses' },
		{ id: 'DEC / CAST', desc: 'Local/parameter/return type declarations & explicit type casts' },
		{ id: 'ANN', desc: 'Class-level and method-level annotation & decorator dependencies' }
	] as const;
</script>

<section id="languages" class="scroll-mt-16 border-b border-border/80 py-20 sm:py-28">
	<div class="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
		<div use:reveal class="flex flex-col justify-between gap-4 md:flex-row md:items-end">
			<div class="max-w-2xl">
				<p class="font-mono text-xs tracking-wider text-muted-foreground uppercase">
					Languages &amp; Empirical Verification
				</p>
				<h2 class="mt-2 text-2xl font-semibold tracking-tight text-foreground sm:text-3xl">
					Honest language maturity backed by ground-truth benchmarks.
				</h2>
				<p class="mt-3 text-sm leading-6 text-muted-foreground sm:text-base">
					Java analysis is stable and production-tested across 46 architectural edge cases; Rust,
					Python, C++, and C share the same pipeline under active experimental development.
				</p>
			</div>

			<a
				href="/docs/cli/benchmark"
				class="inline-flex shrink-0 items-center gap-1.5 text-sm font-medium text-foreground underline decoration-border underline-offset-4 transition-colors hover:decoration-foreground"
			>
				Benchmark Suite Reference
				<ArrowRight class="size-3.5" />
			</a>
		</div>

		<div class="mt-12 grid grid-cols-1 gap-6 lg:grid-cols-12">
			<!-- Left: Clean Language Support Matrix -->
			<div
				use:reveal={{ delay: 60 }}
				class="flex flex-col justify-between rounded-2xl border border-border bg-card/35 p-6 sm:p-7 lg:col-span-5"
			>
				<div>
					<div class="flex items-center gap-2 text-sm font-semibold text-foreground">
						<Code class="size-4 text-muted-foreground" />
						Supported Grammars &amp; Status
					</div>
					<p class="mt-2 text-sm leading-6 text-muted-foreground">
						Each language compiles its native Tree-sitter grammar directly into the Omnideps binary
						with configurable resolution strategies.
					</p>

					<div class="mt-5 divide-y divide-border/70 border-y border-border/70">
						{#each LANGUAGES as lang (lang.name)}
							<div class="py-3.5">
								<div class="flex items-center justify-between gap-2">
									<div class="flex items-center gap-2">
										<span class="size-2 rounded-full {lang.dot}"></span>
										<span class="text-sm font-medium text-foreground">{lang.name}</span>
										<span class="font-mono text-[11px] text-muted-foreground/80">
											{lang.grammar}
										</span>
									</div>
									<span
										class="font-mono text-[11px] {lang.status === 'Stable'
											? 'text-emerald-600 dark:text-emerald-400'
											: 'text-muted-foreground'}"
									>
										{lang.status}
									</span>
								</div>
								<p class="mt-1.5 text-xs leading-5 text-muted-foreground">{lang.capabilities}</p>
							</div>
						{/each}
					</div>
				</div>

				<div class="mt-5 rounded-xl border border-border/80 bg-background/70 p-4">
					<p class="font-mono text-[11px] text-foreground">Configurable Resolution Strategies</p>
					<p class="mt-1 text-xs leading-5 text-muted-foreground">
						Run <code class="font-mono text-[11px] text-foreground">omnideps config init</code> to
						generate <code class="font-mono text-[11px] text-foreground">omnideps.json</code> and
						tailor scoping, package rules, or extraction heuristics per repository.
					</p>
				</div>
			</div>

			<!-- Right: Real Benchmark Report Capture + Ground-Truth Test Categories -->
			<div
				use:reveal={{ delay: 140 }}
				class="flex flex-col overflow-hidden rounded-2xl border border-border bg-card/35 lg:col-span-7"
			>
				<!-- Real Benchmark Evaluation Screenshot -->
				<div
					class="relative aspect-[16/9] w-full overflow-hidden border-b border-border/80 bg-[#141414]"
				>
					<img
						src="/screenshots/omnideps-benchmarks.png"
						alt="Real Omnideps Benchmark Suite evaluation report verifying 46 out of 46 Java ground-truth dependency edges with 0.0000 error rate"
						loading="lazy"
						decoding="async"
						class="h-full w-full object-cover object-bottom"
					/>
					<div
						aria-hidden="true"
						class="pointer-events-none absolute inset-x-0 bottom-0 h-14 bg-gradient-to-t from-card/90 to-transparent"
					></div>
				</div>

				<div class="flex flex-1 flex-col justify-between p-6 sm:p-7">
					<div>
						<div class="flex flex-wrap items-center justify-between gap-2">
							<div class="flex items-center gap-2 text-sm font-semibold text-foreground">
								<CheckCircle2 class="size-4 text-muted-foreground" />
								Built-in Ground-Truth Evaluation Harness
							</div>
							<span class="font-mono text-[11px] text-emerald-600 dark:text-emerald-400">
								46 / 46 Java edges · 0.0000 error
							</span>
						</div>

						<p class="mt-2 text-sm leading-6 text-muted-foreground">
							Run <code class="font-mono text-xs text-foreground">omnideps benchmark all</code> from
							the CLI or directly inside the web visualizer’s <strong class="font-medium text-foreground">Reports</strong>
							tab to measure false negatives and error rates against curated multi-file test suites.
						</p>

						<div class="mt-5 divide-y divide-border/70 border-t border-border/70">
							{#each BENCHMARK_SUITES as row (row.id)}
								<div
									class="flex flex-col gap-1.5 py-2.5 sm:flex-row sm:items-center sm:justify-between"
								>
									<span class="text-xs text-muted-foreground sm:text-[13px]">{row.desc}</span>
									<span
										class="shrink-0 font-mono text-[11px] font-medium text-foreground/85"
									>
										{row.id}
									</span>
								</div>
							{/each}
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
</section>
