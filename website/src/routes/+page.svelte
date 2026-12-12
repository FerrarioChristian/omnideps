<script lang="ts">
	import SiteHeader from '$lib/components/landing/SiteHeader.svelte';
	import HeroSection from '$lib/components/landing/HeroSection.svelte';
	import PipelineSection from '$lib/components/landing/PipelineSection.svelte';
	import PolyglotModelSection from '$lib/components/landing/PolyglotModelSection.svelte';
	import LanguagesAndBenchmarksSection from '$lib/components/landing/LanguagesAndBenchmarksSection.svelte';
	import StandaloneAndQuickstartSection from '$lib/components/landing/StandaloneAndQuickstartSection.svelte';
	import SiteFooter from '$lib/components/landing/SiteFooter.svelte';
</script>

<svelte:head>
	<title>Omnideps — Language-Agnostic Architectural Dependency Analyzer</title>
	<meta
		name="description"
		content="Extract, resolve, and explore architectural dependency graphs across Java, Rust, Python, C, and C++ inside a single standalone binary with an embedded web visualizer."
	/>
</svelte:head>

<div class="flex min-h-dvh flex-col bg-background text-foreground">
	<SiteHeader />

	<main class="flex-1">
		<HeroSection />
		<PipelineSection />
		<PolyglotModelSection />
		<LanguagesAndBenchmarksSection />
		<StandaloneAndQuickstartSection />
	</main>

	<SiteFooter />
</div>
