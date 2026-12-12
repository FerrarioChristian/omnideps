<script lang="ts">
	import { onMount } from 'svelte';
	import { toggleMode } from 'mode-watcher';
	import Sun from '@lucide/svelte/icons/sun';
	import Moon from '@lucide/svelte/icons/moon';
	import Menu from '@lucide/svelte/icons/menu';
	import ArrowRight from '@lucide/svelte/icons/arrow-right';
	import ArrowUpRight from '@lucide/svelte/icons/arrow-up-right';
	import GithubIcon from '@lucide/svelte/icons/github';
	import LogoIcon from '$lib/components/LogoIcon.svelte';
	import SearchCommand from '$lib/components/search/search-command.svelte';
	import { Button } from '$lib/components/ui/button/index.js';
	import * as Sheet from '$lib/components/ui/sheet/index.js';
	import { Separator } from '$lib/components/ui/separator/index.js';

	const REPO_URL = 'https://github.com/FerrarioChristian/omnideps';

	const NAV_LINKS = [
		{ label: 'Pipeline', href: '#pipeline' },
		{ label: 'Polyglot IR', href: '#polyglot' },
		{ label: 'Languages', href: '#languages' },
		{ label: 'CLI', href: '#quickstart' },
		{ label: 'Playground', href: '/demo' },
		{ label: 'Docs', href: '/docs' }
	] as const;

	const SECTION_IDS = ['pipeline', 'polyglot', 'languages', 'quickstart'] as const;

	let mobileMenuOpen = $state(false);
	let scrollY = $state(0);
	let activeSection = $state<string>('');

	let scrolled = $derived(scrollY > 18);

	onMount(() => {
		const updateSection = () => {
			const probe = window.scrollY + 200;
			let current = '';
			for (const id of SECTION_IDS) {
				const el = document.getElementById(id);
				if (el && el.offsetTop <= probe) {
					current = `#${id}`;
				}
			}
			activeSection = current;
		};

		updateSection();
		window.addEventListener('scroll', updateSection, { passive: true });
		return () => window.removeEventListener('scroll', updateSection);
	});
</script>

<svelte:window bind:scrollY />

<header
	class="sticky top-0 z-40 h-16 w-full border-b backdrop-blur-xl transition-all duration-300 {scrolled
		? 'border-border/80 bg-background/80 shadow-[0_8px_32px_-16px_rgba(0,0,0,0.55)]'
		: 'border-border/35 bg-background/45'}"
>
	<!-- Crisp Top Specular Edge when scrolled -->
	<div
		aria-hidden="true"
		class="pointer-events-none absolute inset-x-0 bottom-0 h-px bg-gradient-to-r from-transparent via-foreground/15 to-transparent transition-opacity duration-300 {scrolled
			? 'opacity-100'
			: 'opacity-0'}"
	></div>

	<div
		class="mx-auto flex h-full max-w-7xl items-center justify-between gap-4 px-4 sm:px-6 lg:px-8"
	>
		<!-- Brand Lockup -->
		<a
			href="/"
			class="group flex items-center gap-2.5 text-foreground focus-visible:outline-none"
		>
			<span
				class="flex size-8 shrink-0 items-center justify-center rounded-lg bg-primary text-primary-foreground shadow-xs transition-transform duration-200 group-hover:scale-[1.04]"
			>
				<LogoIcon class="size-4.5" />
			</span>
			<span class="text-[15px] font-semibold tracking-tight">omnideps</span>
		</a>

		<!-- Centered Floating Pill Navigation (Desktop) -->
		<nav
			aria-label="Primary"
			class="hidden items-center gap-0.5 rounded-full border border-border/75 bg-card/60 p-1 backdrop-blur-md md:flex"
		>
			{#each NAV_LINKS as link (link.href)}
				{@const active = activeSection === link.href}
				<a
					href={link.href}
					class="rounded-full px-3.5 py-1.5 text-xs font-medium transition-all duration-200 {active
						? 'bg-foreground text-background shadow-xs'
						: 'text-muted-foreground hover:bg-muted/70 hover:text-foreground'}"
				>
					{link.label}
				</a>
			{/each}
		</nav>

		<!-- Right Utility Cluster -->
		<div class="flex items-center gap-1.5 sm:gap-2">
			<div class="hidden sm:block">
				<SearchCommand pill />
			</div>

			<Button
				variant="ghost"
				size="icon"
				href={REPO_URL}
				target="_blank"
				rel="noreferrer"
				aria-label="View Omnideps repository on GitHub"
				class="hidden size-8 rounded-full text-muted-foreground hover:text-foreground sm:inline-flex"
			>
				<GithubIcon class="size-4" />
			</Button>

			<Button
				variant="ghost"
				size="icon"
				onclick={toggleMode}
				aria-label="Toggle color theme"
				class="relative size-8 rounded-full text-muted-foreground hover:text-foreground cursor-pointer"
			>
				<Sun class="size-4 scale-100 rotate-0 transition-all dark:scale-0 dark:-rotate-90" />
				<Moon
					class="absolute size-4 scale-0 rotate-90 transition-all dark:scale-100 dark:rotate-0"
				/>
			</Button>

			<Button
				size="sm"
				href="/demo"
				class="hidden h-8 gap-1.5 rounded-full px-3.5 text-xs sm:inline-flex"
			>
				Playground
				<ArrowRight class="size-3" />
			</Button>

			<!-- Mobile Sheet Drawer -->
			<Sheet.Root bind:open={mobileMenuOpen}>
				<Sheet.Trigger>
					{#snippet child({ props })}
						<Button
							{...props}
							variant="ghost"
							size="icon"
							aria-label="Open navigation menu"
							class="size-8 rounded-full text-muted-foreground hover:text-foreground md:hidden"
						>
							<Menu class="size-4" />
						</Button>
					{/snippet}
				</Sheet.Trigger>
				<Sheet.Content side="right" class="w-80 p-0">
					<Sheet.Header class="border-b border-border px-5 py-4">
						<Sheet.Title class="flex items-center gap-2.5 text-sm font-semibold">
							<span
								class="flex size-6 items-center justify-center rounded-md bg-primary text-primary-foreground"
							>
								<LogoIcon class="size-4" />
							</span>
							Omnideps
						</Sheet.Title>
						<Sheet.Description class="text-xs text-muted-foreground">
							Architectural Dependency Analyzer
						</Sheet.Description>
					</Sheet.Header>

					<div class="flex flex-col gap-5 overflow-y-auto px-5 py-5">
						<div class="space-y-1">
							<p class="px-2 text-xs font-medium text-muted-foreground">Explore</p>
							{#each NAV_LINKS as link (link.href)}
								<a
									href={link.href}
									onclick={() => (mobileMenuOpen = false)}
									class="block rounded-md px-2 py-2 text-sm text-foreground/90 transition-colors hover:bg-muted"
								>
									{link.label}
								</a>
							{/each}
						</div>

						<Separator />

						<div class="space-y-1">
							<p class="px-2 text-xs font-medium text-muted-foreground">Quick Links</p>
							<a
								href="/docs/getting-started/installation"
								onclick={() => (mobileMenuOpen = false)}
								class="block rounded-md px-2 py-2 text-sm text-muted-foreground transition-colors hover:bg-muted hover:text-foreground"
							>
								Installation &amp; Binaries
							</a>
							<a
								href="/docs/architecture/overview"
								onclick={() => (mobileMenuOpen = false)}
								class="block rounded-md px-2 py-2 text-sm text-muted-foreground transition-colors hover:bg-muted hover:text-foreground"
							>
								Pipeline Architecture
							</a>
							<a
								href="/docs/cli/benchmark"
								onclick={() => (mobileMenuOpen = false)}
								class="block rounded-md px-2 py-2 text-sm text-muted-foreground transition-colors hover:bg-muted hover:text-foreground"
							>
								Benchmark Suite
							</a>
						</div>

						<Separator />

						<a
							href={REPO_URL}
							target="_blank"
							rel="noreferrer"
							onclick={() => (mobileMenuOpen = false)}
							class="inline-flex items-center justify-between rounded-md border border-border px-3 py-2 text-sm font-medium text-foreground transition-colors hover:bg-muted"
						>
							<span class="inline-flex items-center gap-2">
								<GithubIcon class="size-4" />
								GitHub Repository
							</span>
							<ArrowUpRight class="size-3.5 text-muted-foreground" />
						</a>
					</div>
				</Sheet.Content>
			</Sheet.Root>
		</div>
	</div>
</header>
