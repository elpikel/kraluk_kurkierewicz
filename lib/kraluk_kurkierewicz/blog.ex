defmodule KralukKurkierewicz.Blog.Post do
  @moduledoc "A single blog post's metadata."
  @enforce_keys [:slug, :title, :date, :date_display, :category, :excerpt, :description, :author]
  defstruct [
    :slug,
    :title,
    :date,
    :date_display,
    :category,
    :excerpt,
    :description,
    :meta_title,
    # Title for social sharing (`og:title`); nil falls back to the page title.
    :og_title,
    # `KralukKurkierewicz.Team` slug
    :author,
    # Date of the last substantive content change; nil when never updated.
    :updated,
    # `KralukKurkierewicz.Services` slug the post links to
    :service,
    # Other service slugs whose pages should list this post (it answers a
    # question their readers have too). Add only genuinely on-topic pages.
    also: [],
    # `{question, answer}` pairs shown under the article and in its `FAQPage`
    # JSON-LD - plain text only.
    faq: []
  ]
end

defmodule KralukKurkierewicz.Blog do
  @moduledoc """
  Static blog content.

  Each post's display metadata lives here; the article body lives in a matching
  template under `page_html/posts/<slug_with_underscores>.html.heex` and is
  dispatched by `KralukKurkierewiczWeb.PageHTML.post_body/1`.

  To add a post: add a `%Post{}` entry below, create its body template, and add a
  matching clause to `post_body/1`. When you substantively change a published
  post, set `updated:` to that day - it is shown under the title and used for
  `dateModified` and the sitemap `lastmod`.
  """

  alias KralukKurkierewicz.Blog.Post

  @posts [
    %Post{
      slug: "ile-trwa-upadlosc-konsumencka-w-gdansku",
      author: "michal-kurkierewicz",
      service: "upadlosc-konsumencka",
      title: "Ile trwa upadłość konsumencka w Gdańsku?",
      meta_title: "Ile trwa upadłość konsumencka w Gdańsku? Etapy i terminy",
      date: ~D[2026-12-30],
      date_display: "30 grudnia 2026",
      category: "Upadłość konsumencka",
      excerpt:
        "W Sądzie Rejonowym Gdańsk-Północ w Gdańsku od złożenia wniosku do ogłoszenia upadłości średnio mija około 2 miesięcy. Od ogłoszenia upadłości do ustalenia planu spłaty lub umorzenia zobowiązań bez planu spłaty upływa średnio około 16 miesięcy.",
      description:
        "Ile trwa upadłość konsumencka w Gdańsku? Czas od wniosku do ogłoszenia upadłości i planu spłaty, etapy postępowania oraz długość spłat.",
      faq: [
        {"Które długi pozostaną po oddłużeniu?",
         "Umorzenie nie obejmuje m.in. alimentów, grzywien orzeczonych przez sąd oraz rent odszkodowawczych związanych z chorobą, niezdolnością do pracy, kalectwem lub śmiercią. Nadal trzeba też naprawić szkodę wynikającą z przestępstwa lub wykroczenia stwierdzonego prawomocnym orzeczeniem. Jeżeli upadły umyślnie pominął dług, a wierzyciel nie uczestniczył w postępowaniu, ten dług również pozostaje do zapłaty."},
        {"Ile trwa upadłość konsumencka bez majątku?",
         "Brak majątku może skrócić postępowanie, ponieważ syndyk nie musi organizować sprzedaży. Jeżeli jednak masz możliwości zarobkowe, sąd może ustalić raty. Mediana 471 dni obejmuje sprawy zarówno z majątkiem, jak i bez niego. Nie pozwala określić czasu trwania samej drugiej grupy."},
        {"Czy mogę wybrać szybszy sąd?",
         "Nie. Decyduje główny ośrodek podstawowej działalności dłużnika. W przypadku konsumenta domniemywa się, że znajduje się on w miejscu jego zwykłego pobytu."},
        {"Czy muszę iść na rozprawę?",
         "Wniosek o ogłoszenie upadłości sąd co do zasady rozpoznaje na posiedzeniu niejawnym. Na późniejszym etapie rozprawa może dotyczyć m.in. ustalenia planu spłaty. Jeżeli otrzymasz wezwanie, sprawdź, czy sąd zobowiązał Cię do osobistego stawiennictwa."},
        {"Co, jeśli stracę pracę w trakcie planu?",
         "Jeśli nie możesz wykonywać planu, możesz wystąpić o jego zmianę. Sąd może wydłużyć okres spłaty o maksymalnie 18 miesięcy. Gdy przeszkoda jest trwała i wynika z okoliczności od Ciebie niezależnych, na Twój wniosek sąd może uchylić plan i umorzyć pozostałe zobowiązania podlegające oddłużeniu."}
      ]
    },
    %Post{
      slug: "ile-trwa-sprawa-spadkowa",
      author: "milena-kraluk",
      service: "sprawy-spadkowe",
      title: "Ile trwa sprawa spadkowa w sądzie?",
      meta_title: "Ile trwa sprawa spadkowa w sądzie? Terminy i etapy",
      og_title: "Ile trwa sprawa spadkowa i co ją wydłuża?",
      date: ~D[2026-12-28],
      date_display: "28 grudnia 2026",
      category: "Prawo spadkowe",
      excerpt:
        "Prosta sprawa o stwierdzenie nabycia spadku może się skończyć na jednej rozprawie. Nie znaczy to jednak, że skończy się szybko: na termin trzeba poczekać (w niektórych sądach nawet kilka miesięcy), a postanowienie musi się jeszcze uprawomocnić. Bardziej czasochłonne i problematyczne niejednokrotnie bywają sprawy o dział spadku, zwłaszcza gdy brak jest zgody zarówno co do składu, jak i wartości masy spadkowej.",
      description:
        "Ile trwa sprawa spadkowa w sądzie, kiedy można dostać postanowienie, co wydłuża dział spadku i jak przyspieszyć sprawę. Wyjaśnia kancelaria z Gdańska.",
      faq: [
        {"Czy sprawa spadkowa może się skończyć na jednej rozprawie?",
         "Tak, jeżeli krąg spadkobierców jest jasny, dokumenty są kompletne i nikt nie kwestionuje dziedziczenia."},
        {"Czy jest termin na założenie sprawy spadkowej?",
         "Przepisy nie wyznaczają terminu na złożenie wniosku o stwierdzenie nabycia spadku. Osobno biegnie jednak sześciomiesięczny termin na przyjęcie lub odrzucenie spadku, liczony od dnia, w którym spadkobierca dowiedział się o tytule swojego powołania."},
        {"Czy muszę być na rozprawie spadkowej?",
         "Co do zasady obecność uczestników nie jest obowiązkowa. Sąd zwykle odbiera jednak od spadkobiercy zapewnienie o znanych mu spadkobiercach i testamentach. Jeżeli nikt się nie stawi, sprawa może się nie zakończyć na pierwszym terminie."},
        {"Czy można połączyć stwierdzenie nabycia spadku z działem?",
         "Tak. Jeżeli nabycie spadku nie zostało jeszcze stwierdzone, sąd może to zrobić w toku sprawy o dział spadku. Opłaty pobiera się wtedy od każdego wniosku osobno."}
      ]
    },
    %Post{
      slug: "pomiar-powierzchni-mieszkania-geodeta",
      author: "milena-kraluk",
      service: "zawyzony-metraz",
      title: "Pomiar powierzchni mieszkania przez geodetę - kiedy go zlecić i co daje w sporze?",
      meta_title: "Pomiar powierzchni mieszkania przez geodetę a spór o metraż",
      date: ~D[2026-12-06],
      date_display: "6 grudnia 2026",
      category: "Spory z deweloperami",
      excerpt:
        "W sporze o zawyżony metraż wszystko zaczyna się od liczby: ile metrów kwadratowych mieszkanie ma naprawdę, jeżeli nie liczyć powierzchni pod stałymi ścianami działowymi. Na przykładzie wyroków sądów warszawskich pokazujemy, kiedy własny pomiar jest potrzebny, co w tych sprawach przesądziło o kwocie i jaką wartość ma taki dokument przed sądem.",
      description:
        "Pomiar powierzchni mieszkania przez geodetę: kiedy go zlecić, według jakiej normy i co w wyrokach sądów przesądziło o kwocie zwrotu od dewelopera."
    },
    %Post{
      slug: "zwrot-za-metraz-przedawnienie",
      author: "milena-kraluk",
      service: "zawyzony-metraz",
      title: "Kiedy przedawnia się roszczenie o zwrot za zawyżony metraż mieszkania?",
      meta_title: "Zwrot za zawyżony metraż - kiedy przedawnia się roszczenie?",
      date: ~D[2026-12-06],
      date_display: "6 grudnia 2026",
      category: "Spory z deweloperami",
      excerpt:
        "Mieszkanie kupione kilka lat temu nie musi oznaczać, że na zwrot za powierzchnię pod ściankami działowymi jest już za późno. Wyjaśniamy, ile lat ma nabywca na dochodzenie nadpłaconej części ceny, od kiedy liczy się termin i co przerywa jego bieg.",
      description:
        "Przedawnienie roszczenia o zwrot części ceny za zawyżony metraż: termin 6 lub 10 lat, od kiedy się go liczy i co przerywa bieg przedawnienia."
    },
    %Post{
      slug: "dzial-spadku-jak-podzielic-majatek",
      author: "michal-kurkierewicz",
      updated: ~D[2026-12-28],
      service: "sprawy-spadkowe",
      also: ~w(nieruchomosci),
      title: "Jak podzielić majątek między spadkobierców? Dział spadku krok po kroku",
      meta_title: "Dział spadku krok po kroku - sąd, umowa, spłaty, koszty",
      date: ~D[2026-12-04],
      date_display: "4 grudnia 2026",
      category: "Prawo spadkowe",
      excerpt:
        "Stwierdzenie nabycia spadku pozwala ustalić, kto dziedziczy i jaki udział w spadku przysługuje każdemu ze spadkobierców. Gdy spadek przypada kilku osobom, pojawia się kolejne pytanie. Kto otrzyma mieszkanie, komu przypadnie działka i jak rozliczyć różnice w wartości tego, co dostanie każda z tych osób? Służy temu dział spadku. W jego ramach można także rozliczyć wydatki, które spadkobiercy ponieśli na wspólny majątek, oraz przychody, które z niego uzyskali.",
      description:
        "Dział spadku krok po kroku: sąd czy umowa, spłaty i dopłaty, zniesienie współwłasności, rozliczenie nakładów i długów oraz opłaty sądowe."
    },
    %Post{
      slug: "stwierdzenie-nabycia-spadku",
      author: "michal-kurkierewicz",
      updated: ~D[2026-12-28],
      service: "sprawy-spadkowe",
      also: ~w(zachowek),
      title: "Jak potwierdzić prawo do spadku? Stwierdzenie nabycia spadku krok po kroku",
      meta_title: "Stwierdzenie nabycia spadku - krok po kroku, koszty, terminy",
      date: ~D[2026-12-01],
      date_display: "1 grudnia 2026",
      category: "Prawo spadkowe",
      excerpt:
        "Ustalenie, kto dziedziczy po zmarłym i w jakiej części, stanowi podstawę i punkt wyjścia do dalszych czynności dotyczących spadku. Spadkobiercy nabywają spadek z chwilą śmierci spadkodawcy. Aby wykazać swoje prawa, na przykład przy wpisie do księgi wieczystej, posługują się dokumentem potwierdzającym dziedziczenie. W typowej sprawie krajowej jest to prawomocne postanowienie sądu o stwierdzeniu nabycia spadku albo zarejestrowany akt poświadczenia dziedziczenia sporządzony przez notariusza.",
      description:
        "Stwierdzenie nabycia spadku krok po kroku: sąd czy notariusz, kto składa wniosek, jakie dokumenty, ile to kosztuje i jakie terminy obowiązują."
    },
    %Post{
      slug: "zasiedzenie-sluzebnosci-przesylu-wyrok-tk",
      author: "michal-kurkierewicz",
      updated: ~D[2026-12-06],
      service: "sluzebnosc-przesylu",
      title: "Zasiedzenie służebności przesyłu po wyroku TK - co z przegranymi sprawami?",
      meta_title: "Zasiedzenie służebności przesyłu po wyroku TK P 10/16",
      date: ~D[2026-11-20],
      date_display: "20 listopada 2026",
      category: "Służebność przesyłu",
      excerpt:
        "Przez lata przedsiębiorstwa przesyłowe wygrywały spory z właścicielami działek, powołując się na zasiedzenie służebności. Wyrok Trybunału Konstytucyjnego z 2 grudnia 2025 r. podważył tę linię obrony w odniesieniu do okresu sprzed 3 sierpnia 2008 r.",
      description:
        "Wyrok TK P 10/16 o zasiedzeniu służebności przesyłu: co orzekł Trybunał i czy można wznowić prawomocnie przegraną sprawę o słupy na działce."
    },
    %Post{
      slug: "przesuniecie-slupa-energetycznego-na-dzialce",
      author: "michal-kurkierewicz",
      updated: ~D[2026-12-06],
      service: "sluzebnosc-przesylu",
      also: ~w(nieruchomosci),
      title: "Czy można przesunąć słup energetyczny na działce? Słup a budowa domu",
      meta_title: "Przesunięcie słupa energetycznego na działce a budowa domu",
      date: ~D[2026-11-13],
      date_display: "13 listopada 2026",
      category: "Służebność przesyłu",
      excerpt:
        "Słup lub linia energetyczna potrafi uniemożliwić budowę domu w zaplanowanym miejscu. Wyjaśniamy, czy urządzenia można przesunąć lub usunąć, kto za to płaci i co sprawdzić przed zakupem działki.",
      description:
        "Czy można przesunąć lub usunąć słup energetyczny z działki, kto ponosi koszty przebudowy i co sprawdzić przed budową domu przy linii energetycznej."
    },
    %Post{
      slug: "ile-za-slup-energetyczny-na-dzialce",
      author: "michal-kurkierewicz",
      updated: ~D[2026-12-06],
      service: "sluzebnosc-przesylu",
      title: "Ile można dostać za słup energetyczny na działce i za ile lat wstecz?",
      meta_title: "Ile za słup energetyczny na działce? Wynagrodzenie i terminy",
      date: ~D[2026-11-06],
      date_display: "6 listopada 2026",
      category: "Służebność przesyłu",
      excerpt:
        "Właściciele działek pytają najczęściej o kwoty: ile wynosi wynagrodzenie za słup lub linię energetyczną i za jaki okres można go żądać. Przepisy nie podają stawek, ale wiadomo, od czego zależy wysokość wynagrodzenia i jak daleko wstecz sięga roszczenie.",
      description:
        "Ile można dostać za słup energetyczny na działce? Od czego zależy wynagrodzenie za służebność przesyłu i za ile lat wstecz można żądać zapłaty."
    },
    %Post{
      slug: "slup-energetyczny-na-dzialce-odszkodowanie",
      author: "michal-kurkierewicz",
      updated: ~D[2026-12-06],
      service: "sluzebnosc-przesylu",
      also: ~w(nieruchomosci),
      title: "Słup energetyczny na działce - czy należy się odszkodowanie?",
      meta_title: "Słup energetyczny na działce - czy należy się odszkodowanie?",
      date: ~D[2026-10-28],
      date_display: "28 października 2026",
      category: "Służebność przesyłu",
      excerpt:
        "Na wielu prywatnych działkach od dziesięcioleci stoją słupy i biegną linie energetyczne, za które właściciele nigdy nie otrzymali zapłaty. Wyjaśniamy, jakie roszczenia przysługują właścicielowi i w jakich sytuacjach przedsiębiorca nie musi płacić.",
      description:
        "Słup lub linia energetyczna na działce: kiedy należy się wynagrodzenie, jakie kwoty zasądzały sądy i kiedy przedsiębiorca nie musi płacić."
    },
    %Post{
      slug: "kredyt-po-rozwodzie",
      author: "milena-kraluk",
      updated: ~D[2026-12-02],
      service: "podzial-majatku",
      also: ~w(rozwod),
      title: "Kredyt hipoteczny po rozwodzie - co z ratami i mieszkaniem?",
      meta_title: "Kredyt po rozwodzie - podział majątku i hipoteka",
      date: ~D[2026-11-04],
      date_display: "4 listopada 2026",
      category: "Prawo rodzinne",
      excerpt:
        "Co dzieje się ze wspólnym kredytem po rozwodzie? Czy były małżonek, który otrzymał mieszkanie, musi sam spłacać raty? Czy można domagać się zwrotu spłaconych rat kredytu od byłego małżonka? Jak ustalić wartość mieszkania obciążonego hipoteką?",
      description:
        "Kredyt po rozwodzie - kto spłaca raty? Jak wygląda podział majątku, wycena mieszkania z hipoteką i rozliczenie kredytu? Sprawdź, jakie są możliwości prawne."
    },
    %Post{
      slug: "upadlosc-konsumencka",
      author: "michal-kurkierewicz",
      updated: ~D[2026-12-30],
      service: "upadlosc-konsumencka",
      title: "Upadłość konsumencka - czy pozwala uwolnić się od długów?",
      meta_title: "Upadłość konsumencka - jak uwolnić się od długów?",
      date: ~D[2026-10-21],
      date_display: "21 października 2026",
      category: "Upadłość konsumencka",
      excerpt:
        "Osoby, które dotąd terminowo regulowały swoje zobowiązania, mogą z czasem utracić możliwość ich dalszej spłaty. Przyczyną bywa utrata pracy, choroba lub zmiana sytuacji rodzinnej. Gdy raty i zaległe rachunki zaczynają przekraczać możliwości domowego budżetu, pojawiają się pytania o przyszłość: co stanie się z mieszkaniem, jaka część dochodów pozostanie na utrzymanie i czy istnieje możliwość umorzenia długów?",
      description:
        "Czym jest upadłość konsumencka i które długi można umorzyć? Dowiedz się, co dzieje się z mieszkaniem i dochodami oraz jak przygotować wniosek o oddłużenie."
    },
    %Post{
      slug: "wysokosc-alimentow-na-dziecko",
      author: "milena-kraluk",
      updated: ~D[2026-12-06],
      service: "alimenty",
      also: ~w(rozwod sprawy-rodzinne),
      title: "Ile wynoszą alimenty na dziecko i jak sąd ustala ich wysokość?",
      meta_title: "Wysokość alimentów na dziecko - jak ją ustalić?",
      date: ~D[2026-10-20],
      date_display: "20 października 2026",
      category: "Prawo rodzinne",
      excerpt:
        "Ile alimentów można uzyskać na dziecko? Czy istnieje minimalna kwota alimentów? Co sąd bierze pod uwagę, ustalając wysokość świadczenia? Czy sąd bierze pod uwagę faktyczne zarobki rodziców, a może również czas, jaki każdy z rodziców poświęca na opiekę? To pytania, które często zadają nam Klienci przy okazji konsultacji w sprawie rozwodowej czy alimentacyjnej.",
      description:
        "Ile wynoszą alimenty na dziecko? Przykładowe wyliczenie kwoty, kryteria z art. 135 k.r.o., koszty utrzymania dziecka i opłaty sądowe."
    },
    %Post{
      slug: "zawyzony-metraz-scianki-dzialowe",
      meta_title: "Powierzchnia pod ściankami działowymi - zwrot od dewelopera",
      author: "milena-kraluk",
      updated: ~D[2026-12-16],
      service: "zawyzony-metraz",
      also: ~w(nieruchomosci prawa-konsumentow),
      title: "Zawyżony metraż przez ścianki działowe. Czy można odzyskać część ceny mieszkania?",
      date: ~D[2026-09-23],
      date_display: "23 września 2026",
      category: "Spory z deweloperami",
      excerpt:
        "Część deweloperów wliczała do powierzchni użytkowej lokalu powierzchnię zajętą przez ścianki działowe. Wyjaśniamy, jak do tego problemu podchodzą sądy, co zmieniła nowelizacja ustawy deweloperskiej i kiedy nabywca może domagać się zwrotu nadpłaconej części ceny.",
      description:
        "Deweloper zaniżył metraż mieszkania? Kiedy można uzyskać zwrot części ceny za powierzchnię pod ściankami działowymi: wyroki sądów i norma PN-ISO 9836.",
      faq: [
        {"Czy deweloper mógł wliczyć ścianki działowe do powierzchni mieszkania?",
         "To zależy od rodzaju ścian i treści umowy. Według normy PN-ISO 9836:2015-12 do powierzchni użytkowej wlicza się tylko powierzchnię pod lekkimi przepierzeniami, a nie pod stałymi ścianami działowymi. Przy umowach odsyłających do wersji normy z 1997 r. sądy badają, czy ściany były murowane i czy umowa jasno informowała o sposobie pomiaru."},
        {"Ile można odzyskać za powierzchnię pod ściankami działowymi?",
         "Nadpłata to różnica powierzchni pomnożona przez cenę metra kwadratowego z umowy, powiększona o odsetki. W wyrokach opisanych w artykule sądy zasądzały od ok. 11 tys. do ok. 26 tys. zł na nabywcę. Kwota zależy od metrażu ścian i ceny metra, dlatego w każdej sprawie jest inna."},
        {"Czy zwrot należy się także za mieszkanie kupione kilka lat temu?",
         "Tak, dopóki roszczenie nie jest przedawnione. Konsument ma co do zasady sześć lat, a termin kończy się ostatniego dnia roku kalendarzowego. Do roszczeń powstałych przed 9 lipca 2018 r. stosuje się termin dziesięcioletni."},
        {"Czy nowe przepisy o powierzchni użytkowej obejmują moją umowę?",
         "Tylko wtedy, gdy umowę zawarto od 13 lutego 2026 r. Art. 5a ustawy deweloperskiej nie działa wstecz. Umowy wcześniejsze ocenia się według ich treści, Polskiej Normy i przepisów o niedozwolonych postanowieniach umownych."},
        {"Czy podpisanie aktu notarialnego bez zastrzeżeń zamyka drogę do zwrotu?",
         "Nie przesądza o tym. Sąd Okręgowy w Warszawie w wyroku z 8 maja 2026 r. (V Ca 1440/25) wskazał, że zaakceptowanie przez konsumenta warunków umowy nie oznacza akceptacji ich niedozwolonego charakteru. Zarzut podpisania umowy przeniesienia własności bez zastrzeżeń nie pomógł też deweloperowi w sprawie IV Ca 1735/23."},
        {"Od czego zacząć, gdy metraż nie zgadza się z umową?",
         "Od zebrania dokumentów: umowy deweloperskiej, aktu przeniesienia własności, prospektu, rzutu lokalu i pomiaru powykonawczego. W opisanych wyrokach powierzchnia pod ścianami działowymi wynikała z dokumentów samego dewelopera; gdy jej w nich nie ma, potrzebny jest własny pomiar. Kolejnym krokiem jest wezwanie dewelopera do zapłaty, a jeżeli odmówi - pozew."}
      ]
    }
  ]

  @doc "All posts, newest first."
  def list_posts, do: Enum.sort_by(@posts, & &1.date, {:desc, Date})

  @doc "Date of the last content change (update date, falling back to publication)."
  def last_modified(%Post{updated: nil, date: date}), do: date
  def last_modified(%Post{updated: updated}), do: updated

  # Categories spanning several service pages link to one overview page, so the
  # same label never points to two different addresses.
  @category_services %{"Prawo rodzinne" => "sprawy-rodzinne"}

  @doc "`KralukKurkierewicz.Services` slug a post's category label links to."
  def category_service(%Post{category: category, service: service}),
    do: Map.get(@category_services, category, service)

  @doc """
  Posts shown on a service page, newest first: those written for `service` and
  those that name it in `also:`. The list is curated by hand per post - a
  related service alone does not make a post relevant.
  """
  def posts_for_service(service),
    do: Enum.filter(list_posts(), &(&1.service == service or service in &1.also))

  @doc "Posts by the given author slug, newest first."
  def posts_by_author(author), do: Enum.filter(list_posts(), &(&1.author == author))

  @doc """
  Up to `limit` other posts related to `post`: same service first, then same
  category, then the newest remaining ones.
  """
  def related(%Post{} = post, limit \\ 2) do
    others = Enum.reject(list_posts(), &(&1.slug == post.slug))

    rank = fn other ->
      cond do
        post.service && other.service == post.service -> 0
        other.category == post.category -> 1
        true -> 2
      end
    end

    others
    |> Enum.with_index()
    |> Enum.sort_by(fn {other, index} -> {rank.(other), index} end)
    |> Enum.take(limit)
    |> Enum.map(&elem(&1, 0))
  end

  @doc "Fetch a single post by slug, or `nil` when it does not exist."
  def get_post(slug), do: Enum.find(@posts, &(&1.slug == slug))
end
