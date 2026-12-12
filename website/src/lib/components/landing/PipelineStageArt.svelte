<script lang="ts">
	interface Props {
		stage: 'extract' | 'resolve' | 'graph';
	}

	let { stage }: Props = $props();
</script>

<div class="relative h-full w-full overflow-hidden bg-[#0d0d0d] select-none" aria-hidden="true">
	<!-- Subtle Studio Top Rim Glow matching ART_DIRECTION.md -->
	<div
		class="pointer-events-none absolute -top-12 left-1/2 h-40 w-80 -translate-x-1/2 rounded-full blur-2xl"
		style="background: radial-gradient(ellipse at center, rgba(255,255,255,0.08) 0%, transparent 72%);"
	></div>

	{#if stage === 'extract'}
		<!-- PHASE 1: Raw Indented Syntax -> Hierarchical Concrete Syntax Tree (CST) -->
		<svg viewBox="0 0 480 300" fill="none" class="h-full w-full transition-transform duration-700 ease-out group-hover:scale-[1.02]">
			<defs>
				<linearGradient id="ext-metal" x1="0" y1="0" x2="0" y2="1">
					<stop offset="0%" stop-color="#363636" />
					<stop offset="100%" stop-color="#171717" />
				</linearGradient>
				<linearGradient id="ext-glass" x1="0" y1="0" x2="1" y2="1">
					<stop offset="0%" stop-color="#2b2b2b" stop-opacity="0.88" />
					<stop offset="100%" stop-color="#141414" stop-opacity="0.92" />
				</linearGradient>
				<linearGradient id="ext-rim" x1="0" y1="0" x2="1" y2="0">
					<stop offset="0%" stop-color="#ffffff" stop-opacity="0.06" />
					<stop offset="50%" stop-color="#ffffff" stop-opacity="0.32" />
					<stop offset="100%" stop-color="#ffffff" stop-opacity="0.06" />
				</linearGradient>
			</defs>

			<!-- Subtle studio horizon ellipse -->
			<ellipse cx="292" cy="236" rx="144" ry="22" fill="#000000" fill-opacity="0.48" />

			<!-- Left: Minimalist Source File Token Slab (abstract indented lines, zero text) -->
			<g transform="translate(36, 70)">
				<rect x="0" y="0" width="96" height="148" rx="12" fill="url(#ext-glass)" stroke="#ffffff" stroke-opacity="0.14" stroke-width="1" />
				<line x1="12" y1="0.5" x2="84" y2="0.5" stroke="#ffffff" stroke-opacity="0.32" stroke-width="1" />

				<!-- Window / file header micro-dots -->
				<circle cx="14" cy="14" r="2" fill="#ffffff" fill-opacity="0.22" />
				<circle cx="22" cy="14" r="2" fill="#ffffff" fill-opacity="0.14" />
				<line x1="12" y1="26" x2="84" y2="26" stroke="#ffffff" stroke-opacity="0.08" stroke-width="1" />

				<!-- Abstract code syntax bars -->
				<rect x="14" y="38" width="44" height="5" rx="2.5" fill="#ffffff" fill-opacity="0.34" />
				<rect x="22" y="51" width="54" height="4.5" rx="2.25" fill="#ffffff" fill-opacity="0.18" />
				<rect x="30" y="63" width="42" height="4.5" rx="2.25" fill="#ea580c" fill-opacity="0.65" />
				<rect x="30" y="75" width="34" height="4.5" rx="2.25" fill="#ffffff" fill-opacity="0.14" />
				<rect x="22" y="90" width="50" height="4.5" rx="2.25" fill="#ffffff" fill-opacity="0.24" />
				<rect x="30" y="102" width="46" height="4.5" rx="2.25" fill="#ffffff" fill-opacity="0.14" />
				<rect x="14" y="118" width="36" height="5" rx="2.5" fill="#ffffff" fill-opacity="0.22" />
				<rect x="22" y="130" width="48" height="4.5" rx="2.25" fill="#ffffff" fill-opacity="0.12" />
			</g>

			<!-- Precision channel linking source slab to CST root -->
			<path d="M 132 136 C 166 136, 174 74, 266 74" stroke="#ffffff" stroke-opacity="0.18" stroke-width="1.2" stroke-dasharray="3 4" />
			<path
				d="M 132 136 C 166 136, 174 74, 266 74"
				stroke="#ffffff"
				stroke-opacity="0.45"
				stroke-width="1.25"
				stroke-dasharray="18 180"
				stroke-linecap="round"
				class="edge-pulse"
			/>

			<!-- Right: Sculptural Hierarchical AST / CST Tree -->
			<!-- Tier 1 -> Tier 2 Branches -->
			<path d="M 294 94 L 294 116 C 294 124, 214 118, 214 134" stroke="#ffffff" stroke-opacity="0.24" stroke-width="1.2" />
			<path d="M 294 94 L 294 134" stroke="#ffffff" stroke-opacity="0.3" stroke-width="1.2" />
			<path d="M 294 94 L 294 116 C 294 124, 374 118, 374 134" stroke="#ffffff" stroke-opacity="0.24" stroke-width="1.2" />

			<!-- Tier 2 -> Tier 3 Leaf Branches -->
			<path d="M 214 166 L 214 182 C 214 188, 184 186, 184 198" stroke="#ffffff" stroke-opacity="0.18" stroke-width="1" />
			<path d="M 214 166 L 214 182 C 214 188, 240 186, 240 198" stroke="#ffffff" stroke-opacity="0.18" stroke-width="1" />

			<path d="M 294 166 L 294 182 C 294 188, 274 186, 274 198" stroke="#ffffff" stroke-opacity="0.18" stroke-width="1" />
			<path d="M 294 166 L 294 182 C 294 188, 314 186, 314 198" stroke="#ffffff" stroke-opacity="0.18" stroke-width="1" />

			<path d="M 374 166 L 374 182 C 374 188, 348 186, 348 198" stroke="#ffffff" stroke-opacity="0.18" stroke-width="1" />
			<path d="M 374 166 L 374 182 C 374 188, 404 186, 404 198" stroke="#ffffff" stroke-opacity="0.18" stroke-width="1" />

			<!-- Root Node (Apex Machined Obsidian Prism) -->
			<g transform="translate(266, 54)">
				<rect x="0" y="0" width="56" height="40" rx="10" fill="url(#ext-metal)" stroke="#ffffff" stroke-opacity="0.28" stroke-width="1.1" />
				<line x1="10" y1="0.8" x2="46" y2="0.8" stroke="#ffffff" stroke-opacity="0.42" stroke-width="1.2" />
				<rect x="14" y="13" width="28" height="14" rx="4" fill="#0e0e0e" stroke="#ffffff" stroke-opacity="0.12" />
				<!-- Recessed Rust-Orange Instrument Micro-Dot -->
				<circle cx="28" cy="20" r="3" fill="#ea580c" />
				<circle cx="28" cy="20" r="6" stroke="#ea580c" stroke-opacity="0.28" stroke-width="1" />
			</g>

			<!-- Mid-Tier Smoked Glass Branch Nodes -->
			{#each [
				{ x: 192, accent: '#3b82f6' },
				{ x: 272, accent: '#ffffff' },
				{ x: 352, accent: '#10b981' }
			] as node (node.x)}
				<g transform="translate({node.x}, 134)">
					<rect x="0" y="0" width="44" height="32" rx="8" fill="url(#ext-glass)" stroke="#ffffff" stroke-opacity="0.2" stroke-width="1" />
					<line x1="8" y1="0.6" x2="36" y2="0.6" stroke="#ffffff" stroke-opacity="0.32" stroke-width="1" />
					<circle cx="22" cy="16" r="2.2" fill={node.accent} fill-opacity={node.accent === '#ffffff' ? '0.5' : '0.8'} />
				</g>
			{/each}

			<!-- Baseline Leaf Nodes (6 Machined Graphite Cubes) -->
			{#each [172, 228, 262, 302, 336, 392] as lx (lx)}
				<g transform="translate({lx}, 198)">
					<rect x="0" y="0" width="24" height="22" rx="5" fill="url(#ext-metal)" stroke="#ffffff" stroke-opacity="0.16" stroke-width="1" />
					<line x1="5" y1="0.6" x2="19" y2="0.6" stroke="#ffffff" stroke-opacity="0.25" stroke-width="0.9" />
					<rect x="8" y="8" width="8" height="6" rx="1.5" fill="#ffffff" fill-opacity="0.12" />
				</g>
			{/each}

			<!-- Subtle bottom baseline registration rail -->
			<line x1="164" y1="234" x2="424" y2="234" stroke="#ffffff" stroke-opacity="0.08" stroke-width="1" stroke-dasharray="2 6" />
		</svg>
	{:else if stage === 'resolve'}
		<!-- PHASE 2: Parallel Translation Units Pierced by Resolved Cross-File Reference Axes -->
		<svg viewBox="0 0 480 300" fill="none" class="h-full w-full transition-transform duration-700 ease-out group-hover:scale-[1.02]">
			<defs>
				<linearGradient id="res-wafer" x1="0" y1="0" x2="0" y2="1">
					<stop offset="0%" stop-color="#2c2c2c" stop-opacity="0.82" />
					<stop offset="50%" stop-color="#191919" stop-opacity="0.88" />
					<stop offset="100%" stop-color="#101010" stop-opacity="0.94" />
				</linearGradient>
				<linearGradient id="res-rod" x1="48" y1="0" x2="432" y2="0" gradientUnits="userSpaceOnUse">
					<stop offset="0%" stop-color="#ffffff" stop-opacity="0.06" />
					<stop offset="28%" stop-color="#ffffff" stop-opacity="0.34" />
					<stop offset="72%" stop-color="#ffffff" stop-opacity="0.34" />
					<stop offset="100%" stop-color="#ffffff" stop-opacity="0.06" />
				</linearGradient>
			</defs>

			<!-- Soft studio floor shadows beneath the 3 upright translation-unit wafers -->
			<ellipse cx="122" cy="238" rx="46" ry="10" fill="#000000" fill-opacity="0.55" />
			<ellipse cx="240" cy="238" rx="46" ry="10" fill="#000000" fill-opacity="0.55" />
			<ellipse cx="358" cy="238" rx="46" ry="10" fill="#000000" fill-opacity="0.55" />

			<!-- Back half of precision horizontal resolution rods -->
			<line x1="48" y1="114" x2="432" y2="114" stroke="url(#res-rod)" stroke-width="1.25" />
			<line x1="48" y1="174" x2="432" y2="174" stroke="url(#res-rod)" stroke-width="1.25" />

			<!-- Animated resolution signal pulses travelling across file boundaries -->
			<line
				x1="48"
				y1="114"
				x2="432"
				y2="114"
				stroke="#3b82f6"
				stroke-opacity="0.65"
				stroke-width="1.5"
				stroke-dasharray="28 360"
				stroke-linecap="round"
				class="edge-pulse"
			/>
			<line
				x1="48"
				y1="174"
				x2="432"
				y2="174"
				stroke="#10b981"
				stroke-opacity="0.65"
				stroke-width="1.5"
				stroke-dasharray="28 360"
				stroke-linecap="round"
				class="edge-pulse"
				style="animation-delay: -6s;"
			/>

			<!-- Three Parallel Isometric Smoked-Glass Module Wafers -->
			{#each [
				{ cx: 122, topDot: false, botDot: false },
				{ cx: 240, topDot: true, botDot: false },
				{ cx: 358, topDot: false, botDot: true }
			] as wafer (wafer.cx)}
				<g>
					<!-- Isometric vertical smoked-glass slab -->
					<polygon
						points="{wafer.cx - 32},64 {wafer.cx + 32},46 {wafer.cx + 32},216 {wafer.cx - 32},234"
						fill="url(#res-wafer)"
						stroke="#ffffff"
						stroke-opacity="0.2"
						stroke-width="1"
					/>
					<!-- Crisp top bevel specular -->
					<line
						x1={wafer.cx - 31}
						y1="64"
						x2={wafer.cx + 31}
						y2="46.5"
						stroke="#ffffff"
						stroke-opacity="0.38"
						stroke-width="1.1"
					/>
					<!-- Subtle inner scope containment hairline -->
					<polygon
						points="{wafer.cx - 22},80 {wafer.cx + 22},67 {wafer.cx + 22},198 {wafer.cx - 22},211"
						stroke="#ffffff"
						stroke-opacity="0.08"
						stroke-width="1"
						stroke-dasharray="3 4"
					/>

					<!-- Upper Machined Aperture Collar (Type Resolution Axis) -->
					<ellipse cx={wafer.cx} cy="114" rx="11" ry="15" fill="#121212" stroke="#ffffff" stroke-opacity="0.32" stroke-width="1.1" />
					<ellipse cx={wafer.cx} cy="114" rx="6" ry="8.5" stroke="#ffffff" stroke-opacity="0.16" stroke-width="1" />
					{#if wafer.topDot}
						<circle cx={wafer.cx} cy="114" r="3" fill="#3b82f6" />
						<circle cx={wafer.cx} cy="114" r="18" stroke="#3b82f6" stroke-opacity="0.22" stroke-width="1" stroke-dasharray="2 3" />
					{:else}
						<circle cx={wafer.cx} cy="114" r="2.2" fill="#ffffff" fill-opacity="0.45" />
					{/if}

					<!-- Lower Machined Aperture Collar (Trait / Scope Resolution Axis) -->
					<ellipse cx={wafer.cx} cy="174" rx="11" ry="15" fill="#121212" stroke="#ffffff" stroke-opacity="0.32" stroke-width="1.1" />
					<ellipse cx={wafer.cx} cy="174" rx="6" ry="8.5" stroke="#ffffff" stroke-opacity="0.16" stroke-width="1" />
					{#if wafer.botDot}
						<circle cx={wafer.cx} cy="174" r="3" fill="#10b981" />
						<circle cx={wafer.cx} cy="174" r="18" stroke="#10b981" stroke-opacity="0.22" stroke-width="1" stroke-dasharray="2 3" />
					{:else}
						<circle cx={wafer.cx} cy="174" r="2.2" fill="#ffffff" fill-opacity="0.45" />
					{/if}
				</g>
			{/each}

			<!-- Cross-axis diagonal inheritance link between Module 1 & Module 2 -->
			<path
				d="M 122 114 C 176 114, 186 174, 240 174"
				stroke="#ffffff"
				stroke-opacity="0.22"
				stroke-width="1"
				stroke-dasharray="3 4"
			/>
			<path
				d="M 240 114 C 294 114, 304 174, 358 174"
				stroke="#ffffff"
				stroke-opacity="0.22"
				stroke-width="1"
				stroke-dasharray="3 4"
			/>

			<!-- Precision end-cap anchors -->
			<circle cx="48" cy="114" r="2.5" fill="#ffffff" fill-opacity="0.28" />
			<circle cx="432" cy="114" r="2.5" fill="#ffffff" fill-opacity="0.28" />
			<circle cx="48" cy="174" r="2.5" fill="#ffffff" fill-opacity="0.28" />
			<circle cx="432" cy="174" r="2.5" fill="#ffffff" fill-opacity="0.28" />
		</svg>
	{:else}
		<!-- PHASE 3: Compound Module Containers + Directed Multi-Graph Synthesis -->
		<svg viewBox="0 0 480 300" fill="none" class="h-full w-full transition-transform duration-700 ease-out group-hover:scale-[1.02]">
			<defs>
				<linearGradient id="grp-tray" x1="0" y1="0" x2="0" y2="1">
					<stop offset="0%" stop-color="#1b1b1b" />
					<stop offset="100%" stop-color="#111111" />
				</linearGradient>
				<linearGradient id="grp-node" x1="0" y1="0" x2="0" y2="1">
					<stop offset="0%" stop-color="#3a3a3a" />
					<stop offset="100%" stop-color="#1c1c1c" />
				</linearGradient>
				<marker id="grp-arrow" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="5" markerHeight="5" orient="auto-start-reverse">
					<path d="M 1 2 L 8 5 L 1 8 z" fill="#ffffff" fill-opacity="0.55" />
				</marker>
				<marker id="grp-arrow-accent" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="5" markerHeight="5" orient="auto-start-reverse">
					<path d="M 1 2 L 8 5 L 1 8 z" fill="#10b981" fill-opacity="0.85" />
				</marker>
			</defs>

			<!-- Compound Module Container 1 (Top-Left) -->
			<g>
				<rect x="44" y="42" width="154" height="92" rx="14" fill="url(#grp-tray)" stroke="#ffffff" stroke-opacity="0.16" stroke-width="1" stroke-dasharray="4 4" />
				<rect x="58" y="64" width="52" height="48" rx="9" fill="url(#grp-node)" stroke="#ffffff" stroke-opacity="0.22" stroke-width="1" />
				<line x1="66" y1="64.6" x2="102" y2="64.6" stroke="#ffffff" stroke-opacity="0.35" stroke-width="1" />
				<circle cx="84" cy="88" r="3" fill="#ea580c" />
				<circle cx="84" cy="88" r="6.5" stroke="#ea580c" stroke-opacity="0.26" stroke-width="1" />

				<rect x="128" y="70" width="52" height="36" rx="8" fill="url(#grp-node)" stroke="#ffffff" stroke-opacity="0.16" stroke-width="1" />
				<circle cx="154" cy="88" r="2.2" fill="#ffffff" fill-opacity="0.38" />
			</g>

			<!-- Compound Module Container 2 (Bottom-Left) -->
			<g>
				<rect x="64" y="168" width="156" height="84" rx="14" fill="url(#grp-tray)" stroke="#ffffff" stroke-opacity="0.16" stroke-width="1" stroke-dasharray="4 4" />
				<rect x="82" y="190" width="52" height="40" rx="8" fill="url(#grp-node)" stroke="#ffffff" stroke-opacity="0.22" stroke-width="1" />
				<line x1="90" y1="190.6" x2="126" y2="190.6" stroke="#ffffff" stroke-opacity="0.32" stroke-width="1" />
				<circle cx="108" cy="210" r="3" fill="#3b82f6" />
				<circle cx="108" cy="210" r="6.5" stroke="#3b82f6" stroke-opacity="0.26" stroke-width="1" />

				<rect x="152" y="194" width="48" height="32" rx="8" fill="url(#grp-node)" stroke="#ffffff" stroke-opacity="0.15" stroke-width="1" />
				<circle cx="176" cy="210" r="2.2" fill="#ffffff" fill-opacity="0.35" />
			</g>

			<!-- Compound Module Container 3 (Right Hub) -->
			<g>
				<rect x="282" y="64" width="154" height="168" rx="16" fill="url(#grp-tray)" stroke="#ffffff" stroke-opacity="0.2" stroke-width="1" stroke-dasharray="4 4" />
				<!-- Nested Inner Container -->
				<rect x="300" y="84" width="118" height="72" rx="11" fill="#141414" stroke="#ffffff" stroke-opacity="0.14" stroke-width="1" />
				<rect x="322" y="98" width="74" height="44" rx="9" fill="url(#grp-node)" stroke="#ffffff" stroke-opacity="0.28" stroke-width="1.1" />
				<line x1="332" y1="98.6" x2="386" y2="98.6" stroke="#ffffff" stroke-opacity="0.4" stroke-width="1.1" />
				<circle cx="359" cy="120" r="3.2" fill="#10b981" />
				<circle cx="359" cy="120" r="7.5" stroke="#10b981" stroke-opacity="0.3" stroke-width="1" />

				<!-- Lower Callable Node inside Right Module -->
				<rect x="316" y="174" width="86" height="38" rx="19" fill="url(#grp-node)" stroke="#ffffff" stroke-opacity="0.2" stroke-width="1" />
				<circle cx="359" cy="193" r="2.4" fill="#ffffff" fill-opacity="0.45" />
			</g>

			<!-- Directed Architectural Dependency Bridges across Compound Boundaries -->
			<!-- Structural Solid Edges -->
			<path
				d="M 180 88 C 234 88, 260 116, 318 118"
				stroke="#ffffff"
				stroke-opacity="0.34"
				stroke-width="1.3"
				marker-end="url(#grp-arrow)"
			/>
			<path
				d="M 200 210 C 254 210, 268 128, 318 122"
				stroke="#ffffff"
				stroke-opacity="0.28"
				stroke-width="1.25"
				marker-end="url(#grp-arrow-accent)"
			/>
			<!-- Behavioral Dashed Edges -->
			<path
				d="M 110 88 C 122 88, 122 88, 126 88"
				stroke="#ffffff"
				stroke-opacity="0.25"
				stroke-width="1.1"
			/>
			<path
				d="M 84 112 C 84 148, 108 152, 108 186"
				stroke="#ffffff"
				stroke-opacity="0.26"
				stroke-width="1.15"
				stroke-dasharray="4 4"
				marker-end="url(#grp-arrow)"
			/>
			<path
				d="M 200 210 C 250 210, 272 195, 312 194"
				stroke="#ffffff"
				stroke-opacity="0.24"
				stroke-width="1.15"
				stroke-dasharray="4 4"
				marker-end="url(#grp-arrow)"
			/>
			<path
				d="M 359 142 L 359 170"
				stroke="#ffffff"
				stroke-opacity="0.3"
				stroke-width="1.15"
				marker-end="url(#grp-arrow)"
			/>

			<!-- Animated Dependency Signal Pulse -->
			<path
				d="M 180 88 C 234 88, 260 116, 318 118"
				stroke="#ffffff"
				stroke-opacity="0.65"
				stroke-width="1.4"
				stroke-dasharray="22 220"
				stroke-linecap="round"
				class="edge-pulse"
			/>
		</svg>
	{/if}
</div>
