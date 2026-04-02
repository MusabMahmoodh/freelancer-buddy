import from "@jac/runtime" { state };

component:pub Landing {
    has state email: str = "";
    has state toast: str = "";

    def onSubscribe() {
        if self.email and len(self.email) > 3 {
            self.toast = "Thanks! We’ll send you treats & tips.";
            self.email = "";
        } else {
            self.toast = "Please enter a valid email.";
        }
    }

    def render() -> any {
        return (
            <div className="min-h-screen bg-background text-foreground">
                <header className="sticky top-0 z-20 border-b border-border bg-background/80 backdrop-blur">
                    <div className="mx-auto flex max-w-6xl items-center justify-between gap-4 px-4 py-3">
                        <div className="flex items-center gap-3">
                            <div className="grid h-10 w-10 place-items-center rounded-full bg-primary text-primary-foreground shadow-soft">
                                <span className="text-lg font-extrabold">P</span>
                            </div>
                            <div className="leading-tight">
                                <div className="text-base font-extrabold tracking-tight">Paws & Whiskers</div>
                                <div className="text-xs text-muted-foreground">Neighborhood Pet Shop</div>
                            </div>
                        </div>

                        <nav className="hidden items-center gap-6 text-sm md:flex">
                            <a className="text-muted-foreground hover:text-foreground transition-colors" href="#shop">Shop</a>
                            <a className="text-muted-foreground hover:text-foreground transition-colors" href="#services">Services</a>
                            <a className="text-muted-foreground hover:text-foreground transition-colors" href="#about">About</a>
                            <a className="text-muted-foreground hover:text-foreground transition-colors" href="#contact">Contact</a>
                        </nav>

                        <div className="flex items-center gap-2">
                            <a href="#shop" className="rounded-md border border-border bg-card px-3 py-2 text-sm font-semibold shadow-soft hover:bg-card-hover transition-colors">Browse</a>
                            <a href="#contact" className="rounded-md bg-primary px-3 py-2 text-sm font-semibold text-primary-foreground shadow-soft hover:bg-primary/90 transition-colors">Visit Us</a>
                        </div>
                    </div>
                </header>

                <main>
                    <section className="relative overflow-hidden">
                        <div className="absolute inset-0 -z-10">
                            <div className="absolute -top-24 -left-24 h-72 w-72 rounded-full bg-primary/20 blur-3xl" />
                            <div className="absolute -bottom-24 -right-24 h-72 w-72 rounded-full bg-primary/15 blur-3xl" />
                        </div>

                        <div className="mx-auto grid max-w-6xl grid-cols-1 items-center gap-10 px-4 py-14 md:grid-cols-2 md:py-20">
                            <div>
                                <div className="inline-flex items-center gap-2 rounded-full border border-border bg-card px-3 py-1 text-xs font-semibold text-muted-foreground shadow-soft">
                                    <span className="h-2 w-2 rounded-full bg-success" />
                                    Open today • 9am–7pm
                                </div>

                                <h1 className="mt-4 text-4xl font-extrabold tracking-tight md:text-5xl">
                                    Everything your pet loves—
                                    <span className="text-primary"> in one happy place</span>
                                </h1>

                                <p className="mt-4 max-w-prose text-base leading-relaxed text-muted-foreground">
                                    Premium food, toys, grooming essentials, and friendly advice. Bring your best friend—
                                    we’ll help you find the perfect fit.
                                </p>

                                <div className="mt-6 flex flex-col gap-3 sm:flex-row sm:items-center">
                                    <a href="#shop" className="inline-flex items-center justify-center rounded-md bg-primary px-5 py-3 text-sm font-bold text-primary-foreground shadow-card hover:bg-primary/90 transition-colors">
                                        Shop best-sellers
                                    </a>
                                    <a href="#services" className="inline-flex items-center justify-center rounded-md border border-border bg-card px-5 py-3 text-sm font-bold shadow-soft hover:bg-card-hover transition-colors">
                                        Grooming & services
                                    </a>
                                </div>

                                <div className="mt-6 grid grid-cols-3 gap-3">
                                    <div className="rounded-lg border border-border bg-card p-3 shadow-soft">
                                        <div className="text-lg font-extrabold">4.9★</div>
                                        <div className="text-xs text-muted-foreground">Local reviews</div>
                                    </div>
                                    <div className="rounded-lg border border-border bg-card p-3 shadow-soft">
                                        <div className="text-lg font-extrabold">Same-day</div>
                                        <div className="text-xs text-muted-foreground">Pickup ready</div>
                                    </div>
                                    <div className="rounded-lg border border-border bg-card p-3 shadow-soft">
                                        <div className="text-lg font-extrabold">Expert</div>
                                        <div className="text-xs text-muted-foreground">Pet guidance</div>
                                    </div>
                                </div>
                            </div>

                            <div className="relative">
                                <div className="rounded-2xl border border-border bg-card p-6 shadow-card">
                                    <div className="flex items-center justify-between">
                                        <div>
                                            <div className="text-sm font-bold">Today’s picks</div>
                                            <div className="text-xs text-muted-foreground">Popular with pups & kittens</div>
                                        </div>
                                        <div className="rounded-full bg-muted px-3 py-1 text-xs font-bold text-muted-foreground">New</div>
                                    </div>

                                    <div className="mt-5 grid grid-cols-2 gap-4">
                                        <div className="rounded-xl border border-border bg-background p-4">
                                            <div className="text-2xl">🦴</div>
                                            <div className="mt-2 text-sm font-bold">Chew Treats</div>
                                            <div className="text-xs text-muted-foreground">Grain-free favorites</div>
                                        </div>
                                        <div className="rounded-xl border border-border bg-background p-4">
                                            <div className="text-2xl">🧶</div>
                                            <div className="mt-2 text-sm font-bold">Cat Toys</div>
                                            <div className="text-xs text-muted-foreground">Feather & fun</div>
                                        </div>
                                        <div className="rounded-xl border border-border bg-background p-4">
                                            <div className="text-2xl">🧴</div>
                                            <div className="mt-2 text-sm font-bold">Grooming</div>
                                            <div className="text-xs text-muted-foreground">Shampoo & brushes</div>
                                        </div>
                                        <div className="rounded-xl border border-border bg-background p-4">
                                            <div className="text-2xl">🦜</div>
                                            <div className="mt-2 text-sm font-bold">Bird Care</div>
                                            <div className="text-xs text-muted-foreground">Seed & perches</div>
                                        </div>
                                    </div>

                                    <div className="mt-5 rounded-xl border border-border bg-muted p-4">
                                        <div className="text-sm font-bold">Free welcome bag</div>
                                        <div className="mt-1 text-xs text-muted-foreground">For first-time in-store customers (while supplies last).</div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </section>

                    <section id="shop" className="mx-auto max-w-6xl px-4 py-12">
                        <div className="flex items-end justify-between gap-4">
                            <div>
                                <h2 className="text-2xl font-extrabold tracking-tight">Shop by category</h2>
                                <p className="mt-1 text-sm text-muted-foreground">Curated essentials for every kind of companion.</p>
                            </div>
                            <a className="hidden text-sm font-bold text-primary hover:underline md:block" href="#contact">Ask for a recommendation</a>
                        </div>

                        <div className="mt-6 grid grid-cols-1 gap-4 sm:grid-cols-2 lg:grid-cols-4">
                            {self.card("Dogs", "Food, treats, leashes", "🐶")}
                            {self.card("Cats", "Litter, toys, scratchers", "🐱")}
                            {self.card("Small Pets", "Hay, habitats, chews", "🐹")}
                            {self.card("Birds", "Seed, cages, enrichment", "🦜")}
                        </div>
                    </section>

                    <section id="services" className="border-y border-border bg-card/60">
                        <div className="mx-auto max-w-6xl px-4 py-12">
                            <h2 className="text-2xl font-extrabold tracking-tight">Services</h2>
                            <p className="mt-1 text-sm text-muted-foreground">Quick help from people who love pets as much as you do.</p>

                            <div className="mt-6 grid grid-cols-1 gap-4 md:grid-cols-3">
                                {self.service("Nail trims", "Fast, gentle trims for dogs & cats.")}
                                {self.service("Self-wash station", "Tubs, towels, dryers—no mess at home.")}
                                {self.service("Nutrition help", "Find the right food for age & needs.")}
                            </div>
                        </div>
                    </section>

                    <section id="about" className="mx-auto max-w-6xl px-4 py-12">
                        <div className="grid grid-cols-1 gap-8 md:grid-cols-2 md:items-center">
                            <div className="rounded-2xl border border-border bg-card p-6 shadow-card">
                                <h3 className="text-xl font-extrabold">A local shop with a big heart</h3>
                                <p className="mt-3 text-sm leading-relaxed text-muted-foreground">
                                    We’re a family-run pet shop focused on quality products, honest advice, and a welcoming
                                    community. Stop by for a quick recommendation—or just to say hi.
                                </p>
                                <div className="mt-5 flex flex-wrap gap-2">
                                    {self.pill("Rescue-friendly")}
                                    {self.pill("Premium brands")}
                                    {self.pill("Beginner help")}
                                    {self.pill("Local delivery")}
                                </div>
                            </div>

                            <div className="rounded-2xl border border-border bg-muted p-6 shadow-soft">
                                <div className="text-sm font-bold">Weekly deal</div>
                                <div className="mt-2 text-3xl font-extrabold tracking-tight">20% off</div>
                                <div className="mt-1 text-sm text-muted-foreground">Select toys & enrichment items</div>
                                <div className="mt-5 rounded-xl bg-background p-4 border border-border">
                                    <div className="text-xs font-bold text-muted-foreground">Use code</div>
                                    <div className="mt-1 text-lg font-extrabold tracking-widest">PLAYTIME</div>
                                </div>
                            </div>
                        </div>
                    </section>

                    <section id="contact" className="mx-auto max-w-6xl px-4 pb-16">
                        <div className="rounded-2xl border border-border bg-card p-6 shadow-card md:p-8">
                            <div className="grid grid-cols-1 gap-8 md:grid-cols-2 md:items-center">
                                <div>
                                    <h2 className="text-2xl font-extrabold tracking-tight">Get updates & store specials</h2>
                                    <p className="mt-2 text-sm text-muted-foreground">One email a week. No spam—just pet joy.</p>

                                    <div className="mt-5 flex flex-col gap-3 sm:flex-row">
                                        <input
                                            className="w-full rounded-md border border-border bg-background px-3 py-2 text-sm shadow-soft"
                                            placeholder="you@example.com"
                                            value={self.email}
                                            onInput={(e) => self.email = e.target.value}
                                        />
                                        <button
                                            className="rounded-md bg-primary px-5 py-2.5 text-sm font-bold text-primary-foreground shadow-soft hover:bg-primary/90 transition-colors"
                                            onClick={() => self.onSubscribe()}
                                        >
                                            Subscribe
                                        </button>
                                    </div>

                                    {self.toast ? (
                                        <div className="mt-3 text-sm font-semibold text-muted-foreground">{self.toast}</div>
                                    ) : null}
                                </div>

                                <div className="rounded-xl border border-border bg-background p-5 shadow-soft">
                                    <div className="text-sm font-extrabold">Visit</div>
                                    <div className="mt-2 text-sm text-muted-foreground">
                                        123 Maple Street, Yourtown
                                        <br />
                                        (555) 012-3456
                                    </div>
                                    <div className="mt-4 grid grid-cols-2 gap-3 text-sm">
                                        <div className="rounded-lg border border-border bg-card p-3">
                                            <div className="text-xs font-bold text-muted-foreground">Mon–Fri</div>
                                            <div className="mt-1 font-extrabold">9am–7pm</div>
                                        </div>
                                        <div className="rounded-lg border border-border bg-card p-3">
                                            <div className="text-xs font-bold text-muted-foreground">Sat–Sun</div>
                                            <div className="mt-1 font-extrabold">10am–6pm</div>
                                        </div>
                                    </div>
                                    <a
                                        className="mt-4 inline-flex w-full items-center justify-center rounded-md border border-border bg-card px-4 py-2 text-sm font-bold hover:bg-card-hover transition-colors"
                                        href="#shop"
                                    >
                                        See categories
                                    </a>
                                </div>
                            </div>
                        </div>
                    </section>
                </main>

                <footer className="border-t border-border bg-background">
                    <div className="mx-auto flex max-w-6xl flex-col gap-3 px-4 py-8 md:flex-row md:items-center md:justify-between">
                        <div className="text-sm text-muted-foreground">© {self.year()} Paws & Whiskers. All rights reserved.</div>
                        <div className="flex gap-4 text-sm">
                            <a className="text-muted-foreground hover:text-foreground transition-colors" href="#about">Our story</a>
                            <a className="text-muted-foreground hover:text-foreground transition-colors" href="#services">Services</a>
                            <a className="text-muted-foreground hover:text-foreground transition-colors" href="#contact">Contact</a>
                        </div>
                    </div>
                </footer>
            </div>
        );
    }

    def card(title: str, desc: str, emoji: str) -> any {
        return (
            <a
                className="group rounded-2xl border border-border bg-card p-5 shadow-soft hover:bg-card-hover transition-colors"
                href="#contact"
            >
                <div className="flex items-start justify-between gap-3">
                    <div>
                        <div className="text-lg font-extrabold">{title}</div>
                        <div className="mt-1 text-sm text-muted-foreground">{desc}</div>
                    </div>
                    <div className="grid h-10 w-10 place-items-center rounded-xl bg-muted text-xl">{emoji}</div>
                </div>
                <div className="mt-4 text-sm font-bold text-primary group-hover:underline">Explore</div>
            </a>
        );
    }

    def service(title: str, desc: str) -> any {
        return (
            <div className="rounded-2xl border border-border bg-card p-5 shadow-soft">
                <div className="text-base font-extrabold">{title}</div>
                <div className="mt-2 text-sm text-muted-foreground">{desc}</div>
                <a className="mt-4 inline-flex text-sm font-bold text-primary hover:underline" href="#contact">Book / ask</a>
            </div>
        );
    }

    def pill(text: str) -> any {
        return (
            <span className="rounded-full border border-border bg-background px-3 py-1 text-xs font-bold text-muted-foreground">
                {text}
            </span>
        );
    }

    def year() -> int {
        return 2026;
    }
}
