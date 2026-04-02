def:pub Landing(props: dict = {}) -> JsxElement {
    has email: str = "";
    has toast: str = "";

    def on_email(e: any) -> None {
        email = e.target.value;
    }

    def on_subscribe(e: any) -> None {
        e.preventDefault();
        if email and len(email) > 3 {
            toast = "Thanks! We’ll send you treats & tips.";
            email = "";
        } else {
            toast = "Please enter a valid email.";
        }
    }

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
                                <span className="text-primary"> in one cozy shop</span>
                            </h1>
                            <p className="mt-4 text-base text-muted-foreground md:text-lg">
                                Premium food, fun toys, grooming essentials, and friendly advice for dogs, cats, and small pets.
                            </p>

                            <div className="mt-7 flex flex-col gap-3 sm:flex-row">
                                <a href="#shop" className="inline-flex items-center justify-center rounded-lg bg-primary px-5 py-3 text-sm font-semibold text-primary-foreground shadow-card hover:bg-primary/90 transition-colors">
                                    Shop best sellers
                                </a>
                                <a href="#services" className="inline-flex items-center justify-center rounded-lg border border-border bg-card px-5 py-3 text-sm font-semibold shadow-soft hover:bg-card-hover transition-colors">
                                    See services
                                </a>
                            </div>

                            <div className="mt-8 grid grid-cols-1 gap-3 sm:grid-cols-3">
                                <div className="rounded-xl border border-border bg-card p-4 shadow-soft">
                                    <div className="text-sm font-semibold">Same-day pickup</div>
                                    <div className="mt-1 text-xs text-muted-foreground">Order by 4pm</div>
                                </div>
                                <div className="rounded-xl border border-border bg-card p-4 shadow-soft">
                                    <div className="text-sm font-semibold">Local delivery</div>
                                    <div className="mt-1 text-xs text-muted-foreground">Within 5 miles</div>
                                </div>
                                <div className="rounded-xl border border-border bg-card p-4 shadow-soft">
                                    <div className="text-sm font-semibold">Grooming help</div>
                                    <div className="mt-1 text-xs text-muted-foreground">Walk-ins welcome</div>
                                </div>
                            </div>
                        </div>

                        <div className="rounded-2xl border border-border bg-card p-6 shadow-card">
                            <div className="flex items-start justify-between gap-4">
                                <div>
                                    <div className="text-sm font-semibold text-muted-foreground">Today’s picks</div>
                                    <div className="mt-1 text-2xl font-extrabold tracking-tight">Fresh favorites</div>
                                </div>
                                <span className="rounded-full bg-primary/10 px-3 py-1 text-xs font-semibold text-primary">New</span>
                            </div>

                            <div className="mt-6 grid grid-cols-1 gap-3">
                                <div className="flex items-center justify-between gap-4 rounded-xl border border-border bg-background p-4">
                                    <div>
                                        <div className="text-sm font-semibold">Salmon & Rice Kibble</div>
                                        <div className="text-xs text-muted-foreground">For shiny coats</div>
                                    </div>
                                    <span className="text-sm font-bold">$24</span>
                                </div>
                                <div className="flex items-center justify-between gap-4 rounded-xl border border-border bg-background p-4">
                                    <div>
                                        <div className="text-sm font-semibold">Feather Teaser Wand</div>
                                        <div className="text-xs text-muted-foreground">Cat-approved fun</div>
                                    </div>
                                    <span className="text-sm font-bold">$9</span>
                                </div>
                                <div className="flex items-center justify-between gap-4 rounded-xl border border-border bg-background p-4">
                                    <div>
                                        <div className="text-sm font-semibold">Chew-Resistant Rope</div>
                                        <div className="text-xs text-muted-foreground">Tug & play</div>
                                    </div>
                                    <span className="text-sm font-bold">$12</span>
                                </div>
                            </div>

                            <div className="mt-6 rounded-xl bg-muted p-4">
                                <div className="text-sm font-semibold">Weekly deal</div>
                                <div className="mt-1 text-sm text-muted-foreground">Buy 2 treats, get 1 free (in-store)</div>
                            </div>
                        </div>
                    </div>
                </section>

                <section id="shop" className="border-t border-border">
                    <div className="mx-auto max-w-6xl px-4 py-14">
                        <div className="flex items-end justify-between gap-6">
                            <div>
                                <h2 className="text-3xl font-extrabold tracking-tight">Shop by category</h2>
                                <p className="mt-2 text-sm text-muted-foreground">Curated essentials for every kind of companion.</p>
                            </div>
                            <a href="#contact" className="hidden rounded-lg border border-border bg-card px-4 py-2 text-sm font-semibold shadow-soft hover:bg-card-hover transition-colors md:inline-flex">Ask for recommendations</a>
                        </div>

                        <div className="mt-8 grid grid-cols-1 gap-4 sm:grid-cols-2 lg:grid-cols-4">
                            <div className="rounded-2xl border border-border bg-card p-5 shadow-soft hover:shadow-card transition-shadow">
                                <div className="text-lg font-extrabold">Dogs</div>
                                <div className="mt-1 text-sm text-muted-foreground">Food, toys, leashes</div>
                                <div className="mt-4 text-sm font-semibold text-primary">Explore →</div>
                            </div>
                            <div className="rounded-2xl border border-border bg-card p-5 shadow-soft hover:shadow-card transition-shadow">
                                <div className="text-lg font-extrabold">Cats</div>
                                <div className="mt-1 text-sm text-muted-foreground">Litter, scratchers, treats</div>
                                <div className="mt-4 text-sm font-semibold text-primary">Explore →</div>
                            </div>
                            <div className="rounded-2xl border border-border bg-card p-5 shadow-soft hover:shadow-card transition-shadow">
                                <div className="text-lg font-extrabold">Small pets</div>
                                <div className="mt-1 text-sm text-muted-foreground">Hay, habitats, chews</div>
                                <div className="mt-4 text-sm font-semibold text-primary">Explore →</div>
                            </div>
                            <div className="rounded-2xl border border-border bg-card p-5 shadow-soft hover:shadow-card transition-shadow">
                                <div className="text-lg font-extrabold">Birds</div>
                                <div className="mt-1 text-sm text-muted-foreground">Seed, perches, care</div>
                                <div className="mt-4 text-sm font-semibold text-primary">Explore →</div>
                            </div>
                        </div>
                    </div>
                </section>

                <section id="services" className="border-t border-border">
                    <div className="mx-auto max-w-6xl px-4 py14 py-14">
                        <h2 className="text-3xl font-extrabold tracking-tight">Services</h2>
                        <p className="mt-2 text-sm text-muted-foreground">Quick help for happy, healthy pets.</p>

                        <div className="mt-8 grid grid-cols-1 gap-4 md:grid-cols-3">
                            <div className="rounded-2xl border border-border bg-card p-6 shadow-soft">
                                <div className="text-lg font-extrabold">Nail trims</div>
                                <p className="mt-2 text-sm text-muted-foreground">Gentle walk-in trims for dogs and cats.</p>
                            </div>
                            <div className="rounded-2xl border border-border bg-card p-6 shadow-soft">
                                <div className="text-lg font-extrabold">Self-wash station</div>
                                <p className="mt-2 text-sm text-muted-foreground">Tubs, towels, and shampoo—no mess at home.</p>
                            </div>
                            <div className="rounded-2xl border border-border bg-card p-6 shadow-soft">
                                <div className="text-lg font-extrabold">Nutrition help</div>
                                <p className="mt-2 text-sm text-muted-foreground">Find the right food for allergies, age, and energy.</p>
                            </div>
                        </div>
                    </div>
                </section>

                <section id="about" className="border-t border-border">
                    <div className="mx-auto max-w-6xl px-4 py-14">
                        <div className="grid grid-cols-1 gap-10 md:grid-cols-2">
                            <div>
                                <h2 className="text-3xl font-extrabold tracking-tight">A shop built for neighbors</h2>
                                <p className="mt-4 text-sm text-muted-foreground">
                                    We’re a local team that loves meeting new pets. Stop by for a treat, a toy recommendation, or help picking the perfect food.
                                </p>
                                <div className="mt-6 rounded-2xl border border-border bg-card p-6 shadow-soft">
                                    <div className="text-sm font-semibold text-muted-foreground">Hours</div>
                                    <div className="mt-2 grid grid-cols-2 gap-2 text-sm">
                                        <div className="text-muted-foreground">Mon–Fri</div>
                                        <div className="font-semibold">9am–7pm</div>
                                        <div className="text-muted-foreground">Sat</div>
                                        <div className="font-semibold">10am–6pm</div>
                                        <div className="text-muted-foreground">Sun</div>
                                        <div className="font-semibold">11am–4pm</div>
                                    </div>
                                </div>
                            </div>

                            <div className="rounded-2xl border border-border bg-card p-6 shadow-card">
                                <div className="text-sm font-semibold text-muted-foreground">This week</div>
                                <div className="mt-2 text-2xl font-extrabold tracking-tight">Free sample pack</div>
                                <p className="mt-3 text-sm text-muted-foreground">Ask at checkout for a free sample pack with any food purchase.</p>
                                <div className="mt-6 grid grid-cols-2 gap-3">
                                    <div className="rounded-xl bg-background border border-border p-4">
                                        <div className="text-sm font-semibold">New arrivals</div>
                                        <div className="mt-1 text-xs text-muted-foreground">Spring toys</div>
                                    </div>
                                    <div className="rounded-xl bg-background border border-border p-4">
                                        <div className="text-sm font-semibold">Staff picks</div>
                                        <div className="mt-1 text-xs text-muted-foreground">Training treats</div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>

                <section id="contact" className="border-t border-border">
                    <div className="mx-auto max-w-6xl px-4 py-14">
                        <div className="rounded-2xl border border-border bg-card p-6 shadow-card md:p-10">
                            <div className="grid grid-cols-1 gap-8 md:grid-cols-2 md:items-center">
                                <div>
                                    <h2 className="text-3xl font-extrabold tracking-tight">Visit or say hello</h2>
                                    <p className="mt-3 text-sm text-muted-foreground">123 Pawprint Ave • (555) 012-3456 • hello@pawswhiskers.shop</p>
                                    <div className="mt-5 flex flex-wrap gap-2">
                                        <span className="rounded-full bg-muted px-3 py-1 text-xs font-semibold text-muted-foreground">Parking out front</span>
                                        <span className="rounded-full bg-muted px-3 py-1 text-xs font-semibold text-muted-foreground">Pet-friendly</span>
                                        <span className="rounded-full bg-muted px-3 py-1 text-xs font-semibold text-muted-foreground">Curbside pickup</span>
                                    </div>
                                </div>

                                <div className="rounded-2xl border border-border bg-background p-5">
                                    <div className="text-sm font-extrabold">Newsletter</div>
                                    <p className="mt-1 text-sm text-muted-foreground">Deals, new arrivals, and care tips—once a week.</p>
                                    <form onSubmit={on_subscribe} className="mt-4 flex flex-col gap-3 sm:flex-row">
                                        <input
                                            className="h-11 w-full flex-1 rounded-xl border border-border bg-background px-4 text-sm outline-none placeholder:text-muted-foreground focus:border-primary focus:ring-[3px] focus:ring-primary/12"
                                            value={email}
                                            onChange={on_email}
                                            placeholder="you@example.com"
                                        />
                                        <button
                                            className="h-11 rounded-xl bg-primary px-4 text-sm font-semibold text-primary-foreground shadow-soft hover:bg-primary/90 transition-colors"
                                            type="submit"
                                        >
                                            Subscribe
                                        </button>
                                    </form>
                                    {toast and (
                                        <div className="mt-3 rounded-xl border border-border bg-card px-4 py-3 text-sm text-muted-foreground">
                                            {toast}
                                        </div>
                                    )}
                                </div>
                            </div>
                        </div>

                        <footer className="mt-10 flex flex-col items-center justify-between gap-3 border-t border-border pt-8 text-sm text-muted-foreground md:flex-row">
                            <div>© {str(2026)} Paws & Whiskers</div>
                            <div className="flex items-center gap-4">
                                <a className="hover:text-foreground transition-colors" href="#shop">Shop</a>
                                <a className="hover:text-foreground transition-colors" href="#services">Services</a>
                                <a className="hover:text-foreground transition-colors" href="#contact">Contact</a>
                            </div>
                        </footer>
                    </div>
                </section>
            </main>
        </div>
    );
}
