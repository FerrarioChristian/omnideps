<script lang="ts">
	import Download from '@lucide/svelte/icons/download';
	import ChevronDown from '@lucide/svelte/icons/chevron-down';
	import Play from '@lucide/svelte/icons/play';
	import BookOpen from '@lucide/svelte/icons/book-open';
	import GithubIcon from '@lucide/svelte/icons/github';
	import { Button } from '$lib/components/ui/button/index.js';
	import * as DropdownMenu from '$lib/components/ui/dropdown-menu/index.js';
	import HeroGraphBackdrop from './HeroGraphBackdrop.svelte';
	import HeroProductShowcase from './HeroProductShowcase.svelte';

	const REPO_URL = 'https://github.com/FerrarioChristian/omnideps';
	const RELEASE_BASE_URL = `${REPO_URL}/releases/latest/download`;

	const platformDownloads = {
		macSilicon: `${RELEASE_BASE_URL}/omnideps-macos-aarch64`,
		macIntel: `${RELEASE_BASE_URL}/omnideps-macos-x86_64`,
		linux: `${RELEASE_BASE_URL}/omnideps-linux-x86_64`,
		windows: `${RELEASE_BASE_URL}/omnideps-windows-x86_64.exe`
	};

	let selectedOs = $state<'mac' | 'linux' | 'windows'>('mac');

	$effect(() => {
		if (typeof window !== 'undefined') {
			const ua = navigator.userAgent.toLowerCase();
			if (ua.includes('win')) selectedOs = 'windows';
			else if (ua.includes('linux')) selectedOs = 'linux';
			else selectedOs = 'mac';
		}
	});

	let primaryDownloadUrl = $derived(
		selectedOs === 'windows'
			? platformDownloads.windows
			: selectedOs === 'linux'
				? platformDownloads.linux
				: platformDownloads.macSilicon
	);

	let osLabel = $derived(
		selectedOs === 'windows' ? 'Windows' : selectedOs === 'linux' ? 'Linux' : 'macOS'
	);
</script>

<section class="relative overflow-hidden border-b border-border/80">
	<HeroGraphBackdrop />

	<div
		class="relative mx-auto max-w-7xl px-4 pt-20 pb-20 sm:px-6 sm:pt-28 sm:pb-28 lg:px-8 lg:pt-32"
	>
		<!-- High-Signal Uncluttered Developer Hero Header (zero fluff pills) -->
		<div class="mx-auto max-w-3xl text-center">
			<h1
				class="hero-enter text-4xl font-semibold tracking-tight text-foreground sm:text-5xl lg:text-[3.75rem] lg:leading-[1.06]"
			>
				Extract architecture.<br class="hidden sm:inline" /> Resolve every dependency.
			</h1>

			<p
				class="hero-enter mx-auto mt-6 max-w-2xl text-base leading-7 text-muted-foreground sm:text-lg sm:leading-8"
				style="animation-delay: 90ms;"
			>
				<strong class="font-medium text-foreground">Omnideps</strong> parses
				<strong class="font-medium text-foreground">Java, Rust, Python, C, and C++</strong>
				codebases into one unified architectural dependency graph — delivered as a single standalone
				binary with an embedded interactive web visualizer.
			</p>

			<!-- Clean Action Row -->
			<div
				class="hero-enter mt-9 flex flex-wrap items-center justify-center gap-3"
				style="animation-delay: 170ms;"
			>
				<!-- OS-Aware Split Download Button -->
				<div class="inline-flex rounded-md shadow-xs">
					<Button
						size="lg"
						href={primaryDownloadUrl}
						class="gap-2 rounded-r-none border-r border-primary-foreground/20 px-6"
					>
						<Download class="size-4" />
						Download for {osLabel}
					</Button>
					<DropdownMenu.Root>
						<DropdownMenu.Trigger>
							{#snippet child({ props })}
								<Button
									size="lg"
									class="cursor-pointer rounded-l-none px-2.5"
									{...props}
									aria-label="Choose platform binary"
								>
									<ChevronDown class="size-4" />
								</Button>
							{/snippet}
						</DropdownMenu.Trigger>
						<DropdownMenu.Content align="end" class="w-64">
							<DropdownMenu.Label>Direct Binary Releases</DropdownMenu.Label>
							<DropdownMenu.Separator />
							<DropdownMenu.Item>
								<a
									href={platformDownloads.macSilicon}
									class="flex w-full items-center justify-between"
								>
									<span>macOS (Apple Silicon)</span>
									<span class="font-mono text-xs text-muted-foreground">arm64</span>
								</a>
							</DropdownMenu.Item>
							<DropdownMenu.Item>
								<a
									href={platformDownloads.macIntel}
									class="flex w-full items-center justify-between"
								>
									<span>macOS (Intel)</span>
									<span class="font-mono text-xs text-muted-foreground">x86_64</span>
								</a>
							</DropdownMenu.Item>
							<DropdownMenu.Item>
								<a
									href={platformDownloads.linux}
									class="flex w-full items-center justify-between"
								>
									<span>Linux</span>
									<span class="font-mono text-xs text-muted-foreground">x86_64</span>
								</a>
							</DropdownMenu.Item>
							<DropdownMenu.Item>
								<a
									href={platformDownloads.windows}
									class="flex w-full items-center justify-between"
								>
									<span>Windows</span>
									<span class="font-mono text-xs text-muted-foreground">.exe</span>
								</a>
							</DropdownMenu.Item>
							<DropdownMenu.Separator />
							<DropdownMenu.Item>
								<a
									href="{REPO_URL}/releases/latest"
									target="_blank"
									rel="noreferrer"
									class="flex w-full items-center justify-between text-xs text-muted-foreground"
								>
									<span>All releases on GitHub</span>
									<span>↗</span>
								</a>
							</DropdownMenu.Item>
							<DropdownMenu.Item>
								<a
									href="/docs/getting-started/installation"
									class="w-full text-xs text-muted-foreground"
								>
									Build from source →
								</a>
							</DropdownMenu.Item>
						</DropdownMenu.Content>
					</DropdownMenu.Root>
				</div>

				<Button size="lg" variant="outline" href="/demo" class="gap-2 px-6">
					<Play class="size-3.5 fill-current" />
					Try Live Playground
				</Button>

				<Button size="lg" variant="outline" href="/docs" class="gap-2 px-5">
					<BookOpen class="size-4" />
					Documentation
				</Button>

				<Button
					size="lg"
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

		<!-- Real Omnideps Product Screenshot Showcase -->
		<div class="hero-enter mt-14 sm:mt-16" style="animation-delay: 250ms;">
			<HeroProductShowcase />
		</div>
	</div>
</section>
