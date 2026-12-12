<script lang="ts">
	// Architectural Dependency Topology coordinates framing the Hero without cluttering text legibility
	const TOPOLOGY_NODES = [
		// Left Polyglot Sources Cluster
		{ x: 148, y: 176, r: 4.5, accent: '#ea580c', ring: true }, // Module / Copper
		{ x: 256, y: 122, r: 3.5, accent: null, ring: false },
		{ x: 214, y: 274, r: 4, accent: '#3b82f6', ring: true }, // Class / Steel Blue
		{ x: 112, y: 342, r: 3, accent: null, ring: false },
		{ x: 298, y: 368, r: 3.5, accent: null, ring: false },

		// Right Resolved Graph Cluster
		{ x: 1052, y: 176, r: 4.5, accent: '#10b981', ring: true }, // Interface / Emerald
		{ x: 944, y: 122, r: 3.5, accent: null, ring: false },
		{ x: 986, y: 274, r: 4, accent: '#f43f5e', ring: true }, // Enum / Rose
		{ x: 1088, y: 342, r: 3, accent: null, ring: false },
		{ x: 902, y: 368, r: 3.5, accent: null, ring: false },

		// Outer Orbital Anchors
		{ x: 406, y: 82, r: 2.5, accent: null, ring: false },
		{ x: 794, y: 82, r: 2.5, accent: null, ring: false },
		{ x: 374, y: 452, r: 3, accent: null, ring: false },
		{ x: 826, y: 452, r: 3, accent: null, ring: false }
	] as const;

	// Clean curved architectural dependency edges spanning left/right clusters and outer arcs
	const STATIC_EDGES = [
		'M 148 176 C 190 135, 224 126, 256 122',
		'M 148 176 C 160 228, 184 252, 214 274',
		'M 256 122 C 306 102, 356 88, 406 82',
		'M 214 274 C 170 306, 142 324, 112 342',
		'M 214 274 C 248 318, 272 344, 298 368',
		'M 298 368 C 328 402, 352 430, 374 452',
		'M 1052 176 C 1010 135, 976 126, 944 122',
		'M 1052 176 C 1040 228, 1016 252, 986 274',
		'M 944 122 C 894 102, 844 88, 794 82',
		'M 986 274 C 1030 306, 1058 324, 1088 342',
		'M 986 274 C 952 318, 928 344, 902 368',
		'M 902 368 C 872 402, 848 430, 826 452',
		// Long graceful upper & lower bridge arcs unifying both sides
		'M 406 82 C 520 42, 680 42, 794 82',
		'M 256 122 C 440 16, 760 16, 944 122',
		'M 298 368 C 460 448, 740 448, 902 368'
	] as const;

	// Subtle animated signal paths evoking directed AST -> IR -> Graph traversal
	const PULSE_EDGES = [
		'M 148 176 C 190 135, 224 126, 256 122 C 440 16, 760 16, 944 122 C 976 126, 1010 135, 1052 176',
		'M 214 274 C 248 318, 272 344, 298 368 C 460 448, 740 448, 902 368 C 928 344, 952 318, 986 274'
	] as const;
</script>

<!-- Thematic Architectural Dependency Topology & Compound Containment Backdrop (zero grid, pure monochrome depth) -->
<div aria-hidden="true" class="pointer-events-none absolute inset-0 overflow-hidden select-none">
	<!-- Soft Top Alabaster Eclipse Rim Glow -->
	<div
		class="absolute -top-44 left-1/2 h-[540px] w-[980px] -translate-x-1/2 rounded-full opacity-55 blur-3xl dark:opacity-100"
		style="background: radial-gradient(ellipse at center, oklch(0.95 0 0 / 0.085) 0%, oklch(0.75 0 0 / 0.03) 44%, transparent 72%);"
	></div>

	<!-- Secondary Horizon Sheen behind the Product Showcase Frame -->
	<div
		class="absolute top-[370px] left-1/2 h-[380px] w-[1140px] -translate-x-1/2 rounded-full opacity-40 blur-3xl dark:opacity-80"
		style="background: radial-gradient(ellipse at center, oklch(0.85 0 0 / 0.05) 0%, transparent 70%);"
	></div>

	<!-- Precision Architectural Dependency Graph & Nested Module Containment Geometry -->
	<div
		class="absolute -top-12 left-1/2 w-[1240px] max-w-none -translate-x-1/2 opacity-[0.42] sm:-top-16 sm:w-[1440px] dark:opacity-[0.6]"
		style="mask-image: radial-gradient(ellipse 74% 64% at 50% 36%, #000 32%, transparent 88%); -webkit-mask-image: radial-gradient(ellipse 74% 64% at 50% 36%, #000 32%, transparent 88%);"
	>
		<svg viewBox="0 0 1200 720" fill="none" class="h-auto w-full text-foreground">
			<!-- Left Compound Module Containment Hull (dashed architectural bounding frame like Cytoscape Modules) -->
			<g>
				<rect
					x="78"
					y="92"
					width="260"
					height="306"
					rx="28"
					stroke="currentColor"
					stroke-opacity="0.11"
					stroke-width="1"
					stroke-dasharray="4 6"
				/>
				<rect
					x="118"
					y="142"
					width="178"
					height="174"
					rx="18"
					stroke="currentColor"
					stroke-opacity="0.08"
					stroke-width="1"
				/>
			</g>

			<!-- Right Compound Module Containment Hull -->
			<g>
				<rect
					x="862"
					y="92"
					width="260"
					height="306"
					rx="28"
					stroke="currentColor"
					stroke-opacity="0.11"
					stroke-width="1"
					stroke-dasharray="4 6"
				/>
				<rect
					x="904"
					y="142"
					width="178"
					height="174"
					rx="18"
					stroke="currentColor"
					stroke-opacity="0.08"
					stroke-width="1"
				/>
			</g>

			<!-- Subtle Central Canonical IR Concentric Octagonal / Orbital Halo Framing Headline -->
			<g class="origin-[600px_280px] motion-safe:animate-[spin_260s_linear_infinite]">
				<circle
					cx="600"
					cy="280"
					r="272"
					stroke="currentColor"
					stroke-opacity="0.075"
					stroke-width="1"
					stroke-dasharray="2 10"
				/>
				<circle
					cx="600"
					cy="280"
					r="364"
					stroke="currentColor"
					stroke-opacity="0.055"
					stroke-width="1"
				/>
			</g>

			<!-- Static Directed Architectural Dependency Edges -->
			{#each STATIC_EDGES as d (d)}
				<path {d} stroke="currentColor" stroke-opacity="0.13" stroke-width="1" />
			{/each}

			<!-- Delicate Animated Dependency Signal Flow along Main Resolution Bridges -->
			{#each PULSE_EDGES as d, i (d)}
				<path
					{d}
					stroke="currentColor"
					stroke-opacity="0.34"
					stroke-width="1.25"
					stroke-dasharray="28 292"
					stroke-linecap="round"
					class="edge-pulse"
					style="animation-delay: {i * -8}s;"
				/>
			{/each}

			<!-- Precision Architectural Node Coordinates -->
			{#each TOPOLOGY_NODES as node (`${node.x}-${node.y}`)}
				{#if node.ring}
					<circle
						cx={node.x}
						cy={node.y}
						r={node.r + 7}
						stroke="currentColor"
						stroke-opacity="0.16"
						stroke-width="1"
					/>
					<circle
						cx={node.x}
						cy={node.y}
						r={node.r + 14}
						stroke="currentColor"
						stroke-opacity="0.07"
						stroke-width="1"
						stroke-dasharray="2 4"
					/>
				{/if}

				{#if node.accent}
					<circle cx={node.x} cy={node.y} r={node.r} fill={node.accent} fill-opacity="0.72" />
				{:else}
					<circle
						cx={node.x}
						cy={node.y}
						r={node.r}
						fill="currentColor"
						fill-opacity="0.24"
					/>
				{/if}
			{/each}

			<!-- Fine Architectural Registration Crosshairs -->
			<g stroke="currentColor" stroke-opacity="0.14" stroke-width="1">
				<line x1="594" y1="54" x2="606" y2="54" />
				<line x1="600" y1="48" x2="600" y2="60" />
				<line x1="78" y1="245" x2="54" y2="245" />
				<line x1="1122" y1="245" x2="1146" y2="245" />
			</g>
		</svg>
	</div>

	<!-- Subtle Fine Studio Stipple Texture -->
	<div
		class="absolute inset-0 opacity-[0.02] dark:opacity-[0.035]"
		style="background-image: radial-gradient(currentColor 0.5px, transparent 0.5px); background-size: 28px 28px; mask-image: radial-gradient(ellipse 68% 48% at 50% 22%, #000 10%, transparent 78%);"
	></div>
</div>
