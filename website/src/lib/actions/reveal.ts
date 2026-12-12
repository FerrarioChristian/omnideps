export interface RevealOptions {
	/** Delay in milliseconds before starting the entrance transition. */
	delay?: number;
}

/**
 * Reliable CSS-driven scroll reveal using IntersectionObserver.
 * Defers observer attachment by two animation frames so the initial hidden state
 * always commits before transitioning into view.
 */
export function reveal(node: HTMLElement, options: RevealOptions = {}) {
	const { delay = 0 } = options;

	if (typeof window === 'undefined' || typeof IntersectionObserver === 'undefined') {
		return {};
	}

	if (window.matchMedia('(prefers-reduced-motion: reduce)').matches) {
		return {};
	}

	node.style.setProperty('--reveal-delay', `${delay}ms`);
	node.classList.add('scroll-reveal');

	let observer: IntersectionObserver | null = null;
	let raf1 = 0;
	let raf2 = 0;

	raf1 = window.requestAnimationFrame(() => {
		raf2 = window.requestAnimationFrame(() => {
			// Reveal immediately if already scrolled past or mostly inside the viewport
			const rect = node.getBoundingClientRect();
			if (rect.top < window.innerHeight * 0.88) {
				node.classList.add('is-visible');
				return;
			}

			observer = new IntersectionObserver(
				(entries) => {
					for (const entry of entries) {
						if (entry.isIntersecting) {
							node.classList.add('is-visible');
							observer?.disconnect();
							break;
						}
					}
				},
				{
					threshold: 0.08,
					rootMargin: '0px 0px -56px 0px'
				}
			);

			observer.observe(node);
		});
	});

	return {
		destroy() {
			window.cancelAnimationFrame(raf1);
			window.cancelAnimationFrame(raf2);
			observer?.disconnect();
		}
	};
}

/**
 * Subtle continuous vertical parallax on decorative artwork images while scrolling.
 * Moves the image gently within an overflow-hidden frame without interfering with interactivity.
 */
export function parallax(node: HTMLElement, amount = 22) {
	if (typeof window === 'undefined') return {};
	if (window.matchMedia('(prefers-reduced-motion: reduce)').matches) return {};

	let ticking = false;

	const update = () => {
		ticking = false;
		const rect = node.getBoundingClientRect();
		const viewH = window.innerHeight || 900;
		const centerProgress = (rect.top + rect.height / 2 - viewH / 2) / viewH;
		const clamped = Math.max(-1, Math.min(1, centerProgress));
		const offset = clamped * amount;
		node.style.transform = `translate3d(0, ${offset.toFixed(1)}px, 0) scale(1.08)`;
	};

	const onScroll = () => {
		if (!ticking) {
			ticking = true;
			window.requestAnimationFrame(update);
		}
	};

	node.style.willChange = 'transform';
	update();
	window.addEventListener('scroll', onScroll, { passive: true });
	window.addEventListener('resize', onScroll, { passive: true });

	return {
		destroy() {
			window.removeEventListener('scroll', onScroll);
			window.removeEventListener('resize', onScroll);
			node.style.willChange = 'auto';
		}
	};
}
