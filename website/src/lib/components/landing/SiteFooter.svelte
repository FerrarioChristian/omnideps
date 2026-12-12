<script lang="ts">
	import ArrowUpRight from '@lucide/svelte/icons/arrow-up-right';
	import ArrowRight from '@lucide/svelte/icons/arrow-right';
	import GithubIcon from '@lucide/svelte/icons/github';
	import LogoIcon from '$lib/components/LogoIcon.svelte';

	const REPO_URL = 'https://github.com/FerrarioChristian/omnideps';
</script>

<footer class="relative overflow-hidden border-t border-border/80 bg-background">
	<!-- Crisp Top Specular Hairline + Subtle Monochrome Ambient Glow -->
	<div
		aria-hidden="true"
		class="pointer-events-none absolute inset-x-0 top-0 h-px bg-gradient-to-r from-transparent via-foreground/25 to-transparent"
	></div>
	<div
		aria-hidden="true"
		class="pointer-events-none absolute -top-24 left-1/2 h-48 w-[640px] -translate-x-1/2 rounded-full opacity-40 blur-3xl dark:opacity-100"
		style="background: radial-gradient(ellipse at center, oklch(0.9 0 0 / 0.06) 0%, transparent 72%);"
	></div>

	<div class="relative mx-auto max-w-7xl px-4 pt-16 pb-8 sm:px-6 lg:px-8 lg:pt-20">
		<div class="grid grid-cols-1 gap-12 md:grid-cols-12">
			<!-- Left Brand Column -->
			<div class="flex flex-col justify-between space-y-6 md:col-span-5">
				<div class="space-y-4">
					<a href="/" class="inline-flex items-center gap-2.5 text-foreground">
						<span
							class="flex size-8 items-center justify-center rounded-lg bg-primary text-primary-foreground shadow-xs"
						>
							<LogoIcon class="size-4.5" />
						</span>
						<span class="flex flex-col leading-none">
							<span class="text-[15px] font-semibold tracking-tight">Omnideps</span>
							<span class="mt-0.5 text-[11px] text-muted-foreground">
								Language-Agnostic Dependency Analyzer
							</span>
						</span>
					</a>

					<p class="max-w-sm text-sm leading-6 text-muted-foreground">
						Extract, resolve, and explore polyglot software dependency graphs from Java, Rust,
						Python, C, and C++ codebases inside a single standalone executable.
					</p>

					<!-- Direct Interactive Links -->
					<div class="flex flex-wrap items-center gap-2.5 pt-1">
						<a
							href="/docs"
							class="inline-flex h-8 items-center gap-1.5 rounded-full border border-border bg-card/70 px-3.5 text-xs font-medium text-foreground transition-colors hover:bg-muted"
						>
							Documentation
							<ArrowRight class="size-3" />
						</a>
						<a
							href="/demo"
							class="inline-flex h-8 items-center gap-1.5 rounded-full border border-border/80 bg-transparent px-3.5 text-xs font-medium text-muted-foreground transition-colors hover:bg-muted/60 hover:text-foreground"
						>
							Live Playground
						</a>
						<a
							href={REPO_URL}
							target="_blank"
							rel="noreferrer"
							class="inline-flex h-8 items-center gap-1.5 rounded-full border border-border/80 bg-transparent px-3.5 text-xs font-medium text-muted-foreground transition-colors hover:bg-muted/60 hover:text-foreground"
						>
							<GithubIcon class="size-3.5" />
							GitHub
							<ArrowUpRight class="size-3" />
						</a>
					</div>
				</div>
			</div>

			<!-- Right Structured Navigation Columns -->
			<div class="grid grid-cols-2 gap-8 sm:grid-cols-3 md:col-span-7">
				<div class="space-y-3.5">
					<p class="font-mono text-[11px] font-medium tracking-wider text-foreground uppercase">
						Documentation
					</p>
					<ul class="space-y-2.5 text-sm">
						<li>
							<a
								href="/docs/getting-started/installation"
								class="text-muted-foreground transition-colors hover:text-foreground"
							>
								Installation
							</a>
						</li>
						<li>
							<a
								href="/docs/getting-started/quickstart"
								class="text-muted-foreground transition-colors hover:text-foreground"
							>
								Quickstart
							</a>
						</li>
						<li>
							<a
								href="/docs/architecture/overview"
								class="text-muted-foreground transition-colors hover:text-foreground"
							>
								Pipeline Architecture
							</a>
						</li>
						<li>
							<a
								href="/docs/architecture/languages"
								class="text-muted-foreground transition-colors hover:text-foreground"
							>
								Supported Languages
							</a>
						</li>
						<li>
							<a
								href="/docs/guides/custom-rules"
								class="text-muted-foreground transition-colors hover:text-foreground"
							>
								Custom Rules
							</a>
						</li>
					</ul>
				</div>

				<div class="space-y-3.5">
					<p class="font-mono text-[11px] font-medium tracking-wider text-foreground uppercase">
						CLI Reference
					</p>
					<ul class="space-y-2.5 text-sm">
						<li>
							<a
								href="/docs/cli/analyze"
								class="text-muted-foreground transition-colors hover:text-foreground"
							>
								analyze
							</a>
						</li>
						<li>
							<a
								href="/docs/cli/serve"
								class="text-muted-foreground transition-colors hover:text-foreground"
							>
								serve
							</a>
						</li>
						<li>
							<a
								href="/docs/cli/benchmark"
								class="text-muted-foreground transition-colors hover:text-foreground"
							>
								benchmark
							</a>
						</li>
						<li>
							<a
								href="/docs/cli/config"
								class="text-muted-foreground transition-colors hover:text-foreground"
							>
								config &amp; export
							</a>
						</li>
					</ul>
				</div>

				<div class="space-y-3.5">
					<p class="font-mono text-[11px] font-medium tracking-wider text-foreground uppercase">
						Project
					</p>
					<ul class="space-y-2.5 text-sm">
						<li>
							<a
								href="/demo"
								class="text-muted-foreground transition-colors hover:text-foreground"
							>
								Online Playground
							</a>
						</li>
						<li>
							<a
								href="{REPO_URL}/releases"
								target="_blank"
								rel="noreferrer"
								class="inline-flex items-center gap-1 text-muted-foreground transition-colors hover:text-foreground"
							>
								Releases
								<ArrowUpRight class="size-3.5" />
							</a>
						</li>
						<li>
							<a
								href={REPO_URL}
								target="_blank"
								rel="noreferrer"
								class="inline-flex items-center gap-1 text-muted-foreground transition-colors hover:text-foreground"
							>
								Source on GitHub
								<ArrowUpRight class="size-3.5" />
							</a>
						</li>
					</ul>
				</div>
			</div>
		</div>

		<!-- Bottom Meta Strip -->
		<div
			class="mt-14 flex flex-col items-start justify-between gap-3 border-t border-border/70 pt-6 text-xs text-muted-foreground sm:flex-row sm:items-center"
		>
			<p>
				Developed by Christian Ferrario — Master’s Thesis at Università degli Studi di
				Milano-Bicocca.
			</p>
			<p class="font-mono text-[11px]">MIT License</p>
		</div>

		<!-- Subtle Architectural Monochrome Display Wordmark -->
		<div
			aria-hidden="true"
			class="pointer-events-none mt-8 overflow-hidden text-center select-none"
		>
			<p
				class="bg-gradient-to-b from-foreground/[0.08] via-foreground/[0.035] to-transparent bg-clip-text text-[clamp(3.5rem,14vw,11rem)] leading-[0.84] font-semibold tracking-[-0.06em] text-transparent"
			>
				OMNIDEPS
			</p>
		</div>
	</div>
</footer>
