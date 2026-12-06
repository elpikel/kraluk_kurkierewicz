defmodule KralukKurkierewicz.Team do
  @moduledoc """
  The firm's partners - single source for blog bylines, author bios and the
  `Person` JSON-LD. Bio facts mirror the "Zespół" section of the home page.
  """

  @members %{
    "milena-kraluk" => %{
      slug: "milena-kraluk",
      name: "Milena Kraluk",
      # Instrumental case ("wraz z adw. ...").
      name_instrumental: "Mileną Kraluk",
      # `KralukKurkierewicz.Services` slugs listed on the profile ("Prowadzone sprawy").
      # Every service is listed for at least one partner and must agree with
      # `ServiceDetails` `:lead`.
      services: ~w(sprawy-o-zaplate odszkodowania zawyzony-metraz nieruchomosci rozwod alimenty
                   sprawy-rodzinne podzial-majatku prawa-konsumentow sprawy-spadkowe zachowek
                   prawo-karne prawo-medyczne),
      display_name: "adw. Milena Kraluk",
      # Direct number, the only one shown on this partner's page: `{tel: href, display}`.
      phone: {"+48698359581", "698 359 581"},
      role: "Partner, adwokat",
      image: "/images/milena-kraluk.webp",
      # Date of the last change to this partner's page (sitemap `lastmod`).
      updated: ~D[2026-12-06],
      # Profile URLs for JSON-LD `sameAs`, e.g. the rejestradwokatow.pl entry.
      same_as: ["https://rejestradwokatow.pl/adwokat/kraluk-milena-83554"],
      bio:
        "Adwokat i partner w Kancelarii Kraluk Kurkierewicz. Absolwentka Wydziału Prawa i Administracji Uniwersytetu Gdańskiego, członkini Pomorskiej Izby Adwokackiej w Gdańsku. Ma ponad 10-letnie doświadczenie zawodowe."
    },
    "michal-kurkierewicz" => %{
      slug: "michal-kurkierewicz",
      name: "Michał Kurkierewicz",
      # Instrumental case ("wraz z adw. ...").
      name_instrumental: "Michałem Kurkierewiczem",
      # See the note on the other partner's `services`.
      services:
        ~w(zawyzony-metraz nieruchomosci sluzebnosc-przesylu upadlosc-konsumencka sprawy-spadkowe obsluga-przedsiebiorcow zakladanie-spolek umowy
                   egzekucja-wierzytelnosci restrukturyzacja obsluga-korporacyjna
                   nowe-technologie sukcesja-firm spory-gospodarcze rodo),
      display_name: "adw. Michał Kurkierewicz",
      phone: {"+48793102489", "793 102 489"},
      role: "Partner, adwokat",
      image: "/images/michal-kurkierewicz.webp",
      # Date of the last change to this partner's page (sitemap `lastmod`).
      updated: ~D[2026-12-06],
      # Profile URLs for JSON-LD `sameAs`, e.g. the rejestradwokatow.pl entry.
      same_as: ["https://rejestradwokatow.pl/adwokat/kurkierewicz-micha-81186"],
      bio:
        "Adwokat i partner w Kancelarii Kraluk Kurkierewicz. Absolwent Wydziału Prawa i Administracji Uniwersytetu Gdańskiego, członek Pomorskiej Izby Adwokackiej w Gdańsku. Ma ponad 10-letnie doświadczenie zawodowe."
    }
  }

  @doc "All partners, in display order."
  def list, do: [get!("milena-kraluk"), get!("michal-kurkierewicz")]

  @doc "A partner by slug; raises for unknown slugs so typos fail at compile/test time."
  def get!(slug), do: Map.fetch!(@members, slug)
end
