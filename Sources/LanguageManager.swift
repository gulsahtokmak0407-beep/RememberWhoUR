import SwiftUI

struct AppStrings {
    let subtitle: String
    let selectPhoto: String
    let analyze: String
    let analyzing: String
    let photoGuide: String
    let scrollDetails: String
    let proportion: String
    let symmetry: String
    let jawline: String
    let skin: String
    let facialLines: String
    let adviceTitle: String
    let shareCard: String
    let saveImage: String
    let archive: String
    let noArchive: String
    let newAnalysis: String
    let apiKeyTitle: String
    let apiKeyPlaceholder: String
    let save: String
    let close: String
    let apiError: String
    let language: String
}

final class LanguageManager: ObservableObject {
    @AppStorage("selectedLanguage") var currentCode: String = "tr" {
        didSet { objectWillChange.send() }
    }

    static let supportedLanguages: [(code: String, name: String)] = [
        ("tr", "Türkçe"),
        ("en", "English"),
        ("de", "Deutsch"),
        ("fr", "Français"),
        ("es", "Español"),
        ("it", "Italiano"),
        ("pt", "Português"),
        ("ru", "Русский"),
        ("ar", "العربية"),
        ("ja", "日本語"),
        ("ko", "한국어"),
        ("zh-Hans", "简体中文"),
        ("hi", "हिन्दी"),
        ("id", "Bahasa Indonesia"),
        ("nl", "Nederlands"),
        ("pl", "Polski"),
        ("sv", "Svenska"),
        ("el", "Ελληνικά"),
        ("uk", "Українська"),
        ("vi", "Tiếng Việt")
    ]

    var isRTL: Bool { currentCode == "ar" }

    var currentLanguageName: String {
        Self.supportedLanguages.first(where: { $0.code == currentCode })?.name ?? "English"
    }

    var strings: AppStrings {
        switch currentCode {
        case "tr":
            return AppStrings(
                subtitle: "ESTETİK YÜZ ANALİZİ", selectPhoto: "FOTOĞRAF SEÇ",
                analyze: "ANALİZ ET", analyzing: "ANALİZ EDİLİYOR...",
                photoGuide: "Doğal ışıkta, tam karşıdan ve nötr ifadeyle çekin.",
                scrollDetails: "↓ detaylar", proportion: "ORAN", symmetry: "SİMETRİ",
                jawline: "ÇENE HATTI", skin: "CİLT KALİTESİ", facialLines: "YÜZ HATTI",
                adviceTitle: "TAVSİYELER", shareCard: "KARTI PAYLAŞ", saveImage: "PAYLAŞ / KAYDET",
                archive: "ARŞİV", noArchive: "Henüz kayıtlı analiz yok.",
                newAnalysis: "YENİ ANALİZ", apiKeyTitle: "GEMINI API ANAHTARI",
                apiKeyPlaceholder: "AIza... anahtarınızı yapıştırın", save: "KAYDET",
                close: "KAPAT", apiError: "Analiz başarısız oldu. API anahtarını ve interneti kontrol edin.",
                language: "DİL"
            )
        case "de":
            return AppStrings(
                subtitle: "ÄSTHETISCHE GESICHTSANALYSE", selectPhoto: "FOTO WÄHLEN",
                analyze: "ANALYSIEREN", analyzing: "ANALYSE LÄUFT...",
                photoGuide: "Bei natürlichem Licht, frontal und mit neutralem Ausdruck.",
                scrollDetails: "↓ Details", proportion: "PROPORTION", symmetry: "SYMMETRIE",
                jawline: "KIEFERLINIE", skin: "HAUTQUALITÄT", facialLines: "GESICHTSZÜGE",
                adviceTitle: "EMPFEHLUNGEN", shareCard: "KARTE TEILEN", saveImage: "TEILEN / SPEICHERN",
                archive: "ARCHIV", noArchive: "Noch keine Analysen gespeichert.",
                newAnalysis: "NEUE ANALYSE", apiKeyTitle: "GEMINI API-SCHLÜSSEL",
                apiKeyPlaceholder: "AIza... Schlüssel einfügen", save: "SPEICHERN",
                close: "SCHLIESSEN", apiError: "Analyse fehlgeschlagen. API-Schlüssel prüfen.",
                language: "SPRACHE"
            )
        case "fr":
            return AppStrings(
                subtitle: "ANALYSE ESTHÉTIQUE DU VISAGE", selectPhoto: "CHOISIR UNE PHOTO",
                analyze: "ANALYSER", analyzing: "ANALYSE EN COURS...",
                photoGuide: "Lumière naturelle, face à l'objectif, expression neutre.",
                scrollDetails: "↓ détails", proportion: "PROPORTION", symmetry: "SYMÉTRIE",
                jawline: "MÂCHOIRE", skin: "QUALITÉ DE PEAU", facialLines: "TRAITS",
                adviceTitle: "CONSEILS", shareCard: "PARTAGER LA CARTE", saveImage: "PARTAGER",
                archive: "ARCHIVES", noArchive: "Aucune analyse enregistrée.",
                newAnalysis: "NOUVELLE ANALYSE", apiKeyTitle: "CLÉ API GEMINI",
                apiKeyPlaceholder: "Collez votre clé AIza...", save: "ENREGISTRER",
                close: "FERMER", apiError: "Échec de l'analyse. Vérifiez la clé API.",
                language: "LANGUE"
            )
        case "es":
            return AppStrings(
                subtitle: "ANÁLISIS FACIAL ESTÉTICO", selectPhoto: "ELEGIR FOTO",
                analyze: "ANALIZAR", analyzing: "ANALIZANDO...",
                photoGuide: "Luz natural, de frente y con expresión neutra.",
                scrollDetails: "↓ detalles", proportion: "PROPORCIÓN", symmetry: "SIMETRÍA",
                jawline: "MANDÍBULA", skin: "CALIDAD DE PIEL", facialLines: "RASGOS",
                adviceTitle: "CONSEJOS", shareCard: "COMPARTIR TARJETA", saveImage: "COMPARTIR",
                archive: "ARCHIVO", noArchive: "Aún no hay análisis guardados.",
                newAnalysis: "NUEVO ANÁLISIS", apiKeyTitle: "CLAVE API GEMINI",
                apiKeyPlaceholder: "Pega tu clave AIza...", save: "GUARDAR",
                close: "CERRAR", apiError: "Análisis fallido. Verifica tu clave API.",
                language: "IDIOMA"
            )
        case "it":
            return AppStrings(
                subtitle: "ANALISI ESTETICA DEL VISO", selectPhoto: "SCEGLI FOTO",
                analyze: "ANALIZZA", analyzing: "ANALISI IN CORSO...",
                photoGuide: "Luce naturale, frontale ed espressione neutra.",
                scrollDetails: "↓ dettagli", proportion: "PROPORZIONE", symmetry: "SIMMETRIA",
                jawline: "MASCELLA", skin: "QUALITÀ DELLA PELLE", facialLines: "LINEAMENTI",
                adviceTitle: "CONSIGLI", shareCard: "CONDIVIDI SCHEDA", saveImage: "CONDIVIDI",
                archive: "ARCHIVIO", noArchive: "Nessuna analisi salvata.",
                newAnalysis: "NUOVA ANALISI", apiKeyTitle: "CHIAVE API GEMINI",
                apiKeyPlaceholder: "Incolla la tua chiave AIza...", save: "SALVA",
                close: "CHIUDI", apiError: "Analisi fallita. Controlla la chiave API.",
                language: "LINGUA"
            )
        case "pt":
            return AppStrings(
                subtitle: "ANÁLISE FACIAL ESTÉTICA", selectPhoto: "ESCOLHER FOTO",
                analyze: "ANALISAR", analyzing: "ANALISANDO...",
                photoGuide: "Luz natural, de frente e com expressão neutra.",
                scrollDetails: "↓ detalhes", proportion: "PROPORÇÃO", symmetry: "SIMETRIA",
                jawline: "MANDÍBULA", skin: "QUALIDADE DA PELE", facialLines: "TRAÇOS",
                adviceTitle: "CONSELHOS", shareCard: "COMPARTILHAR", saveImage: "COMPARTILHAR",
                archive: "ARQUIVO", noArchive: "Nenhuma análise salva.",
                newAnalysis: "NOVA ANÁLISE", apiKeyTitle: "CHAVE API GEMINI",
                apiKeyPlaceholder: "Cole sua chave AIza...", save: "SALVAR",
                close: "FECHAR", apiError: "Falha na análise. Verifique a chave API.",
                language: "IDIOMA"
            )
        case "ru":
            return AppStrings(
                subtitle: "ЭСТЕТИЧЕСКИЙ АНАЛИЗ ЛИЦА", selectPhoto: "ВЫБРАТЬ ФОТО",
                analyze: "АНАЛИЗИРОВАТЬ", analyzing: "АНАЛИЗ...",
                photoGuide: "Естественный свет, анфас, нейтральное выражение.",
                scrollDetails: "↓ детали", proportion: "ПРОПОРЦИИ", symmetry: "СИММЕТРИЯ",
                jawline: "ЛИНИЯ ЧЕЛЮСТИ", skin: "КАЧЕСТВО КОЖИ", facialLines: "ЧЕРТЫ ЛИЦА",
                adviceTitle: "РЕКОМЕНДАЦИИ", shareCard: "ПОДЕЛИТЬСЯ КАРТОЙ", saveImage: "ПОДЕЛИТЬСЯ",
                archive: "АРХИВ", noArchive: "Нет сохраненных анализов.",
                newAnalysis: "НОВЫЙ АНАЛИЗ", apiKeyTitle: "API-КЛЮЧ GEMINI",
                apiKeyPlaceholder: "Вставьте ключ AIza...", save: "СОХРАНИТЬ",
                close: "ЗАКРЫТЬ", apiError: "Ошибка анализа. Проверьте API-ключ.",
                language: "ЯЗЫК"
            )
        case "ar":
            return AppStrings(
                subtitle: "التحليل الجمالي للوجه", selectPhoto: "اختر صورة",
                analyze: "تحليل", analyzing: "جاري التحليل...",
                photoGuide: "إضاءة طبيعية، أمام الكاميرا مباشرة، تعبير محايد.",
                scrollDetails: "↓ التفاصيل", proportion: "التناسق", symmetry: "التماثل",
                jawline: "خط الفك", skin: "جودة البشرة", facialLines: "ملامح الوجه",
                adviceTitle: "النصائح", shareCard: "مشاركة البطاقة", saveImage: "مشاركة",
                archive: "الأرشيف", noArchive: "لا توجد تحليلات محفوظة.",
                newAnalysis: "تحليل جديد", apiKeyTitle: "مفتاح GEMINI API",
                apiKeyPlaceholder: "الصق مفتاح AIza...", save: "حفظ",
                close: "إغلاق", apiError: "فشل التحليل. تحقق من مفتاح API.",
                language: "اللغة"
            )
        case "ja":
            return AppStrings(
                subtitle: "美的顔面分析", selectPhoto: "写真を選択",
                analyze: "分析する", analyzing: "分析中...",
                photoGuide: "自然光のもと、正面から無表情で撮影してください。",
                scrollDetails: "↓ 詳細", proportion: "バランス", symmetry: "対称性",
                jawline: "フェイスライン", skin: "肌質", facialLines: "顔立ち",
                adviceTitle: "アドバイス", shareCard: "カードを共有", saveImage: "共有 / 保存",
                archive: "履歴", noArchive: "保存された分析はありません。",
                newAnalysis: "新しい分析", apiKeyTitle: "GEMINI APIキー",
                apiKeyPlaceholder: "AIza... キーを入力", save: "保存",
                close: "閉じる", apiError: "分析に失敗しました。APIキーを確認してください。",
                language: "言語"
            )
        case "ko":
            return AppStrings(
                subtitle: "미적 안면 분석", selectPhoto: "사진 선택",
                analyze: "분석하기", analyzing: "분석 중...",
                photoGuide: "자연광에서 정면을 보고 무표정으로 촬영하세요.",
                scrollDetails: "↓ 상세 정보", proportion: "비율", symmetry: "대칭",
                jawline: "턱선", skin: "피부 상태", facialLines: "이목구비",
                adviceTitle: "추천 조언", shareCard: "카드 공유", saveImage: "공유 / 저장",
                archive: "기록", noArchive: "저장된 분석이 없습니다.",
                newAnalysis: "새 분석", apiKeyTitle: "GEMINI API 키",
                apiKeyPlaceholder: "AIza... 키 입력", save: "저장",
                close: "닫기", apiError: "분석 실패. API 키를 확인하세요.",
                language: "언어"
            )
        case "zh-Hans":
            return AppStrings(
                subtitle: "美学面部解析", selectPhoto: "选择照片",
                analyze: "开始分析", analyzing: "分析中...",
                photoGuide: "请在自然光下正对镜头，保持自然表情。",
                scrollDetails: "↓ 详情", proportion: "比例", symmetry: "对称性",
                jawline: "下颌线", skin: "肤质", facialLines: "面部轮廓",
                adviceTitle: "改善建议", shareCard: "分享卡片", saveImage: "分享 / 保存",
                archive: "档案", noArchive: "暂无保存的分析。",
                newAnalysis: "重新分析", apiKeyTitle: "GEMINI API 密钥",
                apiKeyPlaceholder: "粘贴 AIza... 密钥", save: "保存",
                close: "关闭", apiError: "分析失败，请检查 API 密钥。",
                language: "语言"
            )
        case "hi":
            return AppStrings(
                subtitle: "सौंदर्य चेहरे का विश्लेषण", selectPhoto: "फ़ोटो चुनें",
                analyze: "विश्लेषण करें", analyzing: "विश्लेषण जारी...",
                photoGuide: "प्राकृतिक रोशनी में, सीधे सामने से और सामान्य भाव में लें।",
                scrollDetails: "↓ विवरण", proportion: "अनुपात", symmetry: "समरूपता",
                jawline: "जॉलाइन", skin: "त्वचा की गुणवत्ता", facialLines: "चेहरे की बनावट",
                adviceTitle: "सुझाव", shareCard: "कार्ड साझा करें", saveImage: "साझा करें",
                archive: "इतिहास", noArchive: "कोई सहेजा गया विश्लेषण नहीं।",
                newAnalysis: "नया विश्लेषण", apiKeyTitle: "GEMINI API कुंजी",
                apiKeyPlaceholder: "AIza... कुंजी पेस्ट करें", save: "सहेजें",
                close: "बंद करें", apiError: "विश्लेषण विफल। API कुंजी जांचें।",
                language: "भाषा"
            )
        case "id":
            return AppStrings(
                subtitle: "ANALISIS ESTETIKA WAJAH", selectPhoto: "PILIH FOTO",
                analyze: "ANALISIS", analyzing: "MENGANALISIS...",
                photoGuide: "Cahaya alami, menghadap depan dengan ekspresi netral.",
                scrollDetails: "↓ detail", proportion: "PROPORSI", symmetry: "SIMETRI",
                jawline: "RAHANG", skin: "KUALITAS KULIT", facialLines: "GARIS WAJAH",
                adviceTitle: "SARAN", shareCard: "BAGIKAN KARTU", saveImage: "BAGIKAN",
                archive: "ARSIP", noArchive: "Belum ada analisis tersimpan.",
                newAnalysis: "ANALISIS BARU", apiKeyTitle: "KUNCI API GEMINI",
                apiKeyPlaceholder: "Tempel kunci AIza...", save: "SIMPAN",
                close: "TUTUP", apiError: "Analisis gagal. Periksa kunci API.",
                language: "BAHASA"
            )
        case "nl":
            return AppStrings(
                subtitle: "ESTHETISCHE GEZICHTSANALYSE", selectPhoto: "KIES FOTO",
                analyze: "ANALYSEREN", analyzing: "ANALYSEREN...",
                photoGuide: "Natuurlijk licht, recht van voren, neutrale uitdrukking.",
                scrollDetails: "↓ details", proportion: "PROPORTIE", symmetry: "SYMMETRIE",
                jawline: "KAAKLIJN", skin: "HUIDKWALITEIT", facialLines: "LIJNEN",
                adviceTitle: "ADVIES", shareCard: "DEEL KAART", saveImage: "DELEN",
                archive: "ARCHIEF", noArchive: "Nog geen analyses opgeslagen.",
                newAnalysis: "NIEUWE ANALYSE", apiKeyTitle: "GEMINI API-SLEUTEL",
                apiKeyPlaceholder: "Plak AIza... sleutel", save: "OPSLAAN",
                close: "SLUITEN", apiError: "Analyse mislukt. Controleer API-sleutel.",
                language: "TAAL"
            )
        case "pl":
            return AppStrings(
                subtitle: "ESTETYCZNA ANALIZA TWARZY", selectPhoto: "WYBIERZ ZDJĘCIE",
                analyze: "ANALIZUJ", analyzing: "ANALIZOWANIE...",
                photoGuide: "Naturalne światło, na wprost, neutralny wyraz twarzy.",
                scrollDetails: "↓ szczegóły", proportion: "PROPORCJE", symmetry: "SYMETRIA",
                jawline: "LINIA ŻUCHWY", skin: "JAKOŚĆ SKÓRY", facialLines: "RYSY TWARZY",
                adviceTitle: "WSKAZÓWKI", shareCard: "UDOSTĘPNIJ KARTĘ", saveImage: "UDOSTĘPNIJ",
                archive: "ARCHIWUM", noArchive: "Brak zapisanych analiz.",
                newAnalysis: "NOWA ANALIZA", apiKeyTitle: "KLUCZ API GEMINI",
                apiKeyPlaceholder: "Wklej klucz AIza...", save: "ZAPISZ",
                close: "ZAMKNIJ", apiError: "Błąd analizy. Sprawdź klucz API.",
                language: "JĘZYK"
            )
        case "sv":
            return AppStrings(
                subtitle: "ESTETISK ANSIKTSANALYS", selectPhoto: "VÄLJ FOTO",
                analyze: "ANALYSERA", analyzing: "ANALYSERAR...",
                photoGuide: "Naturligt ljus, rakt framifrån, neutralt uttryck.",
                scrollDetails: "↓ detaljer", proportion: "PROPORTION", symmetry: "SYMMETRI",
                jawline: "KÄKLINJE", skin: "HUDKVALITET", facialLines: "ANSIKTSDRAG",
                adviceTitle: "REKOMMENDATIONER", shareCard: "DELA KORT", saveImage: "DELA",
                archive: "ARKIV", noArchive: "Inga sparade analyser än.",
                newAnalysis: "NY ANALYS", apiKeyTitle: "GEMINI API-NYCKEL",
                apiKeyPlaceholder: "Klistra in AIza... nyckel", save: "SPARA",
                close: "STÄNG", apiError: "Analys misslyckades. Kontrollera API-nyckeln.",
                language: "SPRÅK"
            )
        case "el":
            return AppStrings(
                subtitle: "ΑΙΣΘΗΤΙΚΗ ΑΝΑΛΥΣΗ ΠΡΟΣΩΠΟΥ", selectPhoto: "ΕΠΙΛΟΓΗ ΦΩΤΟ",
                analyze: "ΑΝΑΛΥΣΗ", analyzing: "ΑΝΑΛΥΣΗ...",
                photoGuide: "Φυσικό φως, ευθεία μπροστά με ουδέτερη έκφραση.",
                scrollDetails: "↓ λεπτομέρειες", proportion: "ΑΝΑΛΟΓΙΑ", symmetry: "ΣΥΜΜΕΤΡΙΑ",
                jawline: "ΓΡΑΜΜΗ ΓΝΑΘΟΥ", skin: "ΠΟΙΟΤΗΤΑ ΔΕΡΜΑΤΟΣ", facialLines: "ΧΑΡΑΚΤΗΡΙΣΤΙΚΑ",
                adviceTitle: "ΣΥΜΒΟΥΛΕΣ", shareCard: "ΚΟΙΝΟΠΟΙΗΣΗ", saveImage: "ΚΟΙΝΟΠΟΙΗΣΗ",
                archive: "ΑΡΧΕΙΟ", noArchive: "Δεν υπάρχουν αποθηκευμένες αναλύσεις.",
                newAnalysis: "ΝΕΑ ΑΝΑΛΥΣΗ", apiKeyTitle: "ΚΛΕΙΔΙ GEMINI API",
                apiKeyPlaceholder: "Επικολλήστε το κλειδί AIza...", save: "ΑΠΟΘΗΚΕΥΣΗ",
                close: "ΚΛΕΙΣΙΜΟ", apiError: "Αποτυχία ανάλυσης. Ελέγξτε το API.",
                language: "ΓΛΩΣΣΑ"
            )
        case "uk":
            return AppStrings(
                subtitle: "ЕСТЕТИЧНИЙ АНАЛІЗ ОБЛИЧЧЯ", selectPhoto: "ВИБРАТИ ФОТО",
                analyze: "АНАЛІЗУВАТИ", analyzing: "АНАЛІЗ...",
                photoGuide: "Природне світло, анфас, нейтральний вираз.",
                scrollDetails: "↓ деталі", proportion: "ПРОПОРЦІЇ", symmetry: "СИМЕТРІЯ",
                jawline: "ЛІНІЯ ЩЕЛЕПИ", skin: "ЯКІСТЬ ШКІРИ", facialLines: "РИСИ ОБЛИЧЧЯ",
                adviceTitle: "РЕКОМЕНДАЦІЇ", shareCard: "ПОДІЛИТИСЯ", saveImage: "ПОДІЛИТИСЯ",
                archive: "АРХІВ", noArchive: "Немає збережених аналізів.",
                newAnalysis: "НОВИЙ АНАЛІЗ", apiKeyTitle: "API-КЛЮЧ GEMINI",
                apiKeyPlaceholder: "Вставте ключ AIza...", save: "ЗБЕРЕГТИ",
                close: "ЗАКРИТИ", apiError: "Помилка аналізу. Перевірте API-ключ.",
                language: "МОВА"
            )
        case "vi":
            return AppStrings(
                subtitle: "PHÂN TÍCH THẨM MỸ KHUÔN MẶT", selectPhoto: "CHỌN ẢNH",
                analyze: "PHÂN TÍCH", analyzing: "ĐANG PHÂN TÍCH...",
                photoGuide: "Ánh sáng tự nhiên, chính diện, biểu cảm tự nhiên.",
                scrollDetails: "↓ chi tiết", proportion: "TỶ LỆ", symmetry: "ĐỐI XỨNG",
                jawline: "ĐƯỜNG HÀM", skin: "CHẤT LƯỢNG DA", facialLines: "ĐƯỜNG NÉT",
                adviceTitle: "LỜI KHUYÊN", shareCard: "CHIA SẺ THẺ", saveImage: "CHIA SẺ",
                archive: "LƯU TRỮ", noArchive: "Chưa có phân tích nào.",
                newAnalysis: "PHÂN TÍCH MỚI", apiKeyTitle: "KHÓA GEMINI API",
                apiKeyPlaceholder: "Dán khóa AIza...", save: "LƯU",
                close: "ĐÓNG", apiError: "Phân tích thất bại. Kiểm tra khóa API.",
                language: "NGÔN NGỮ"
            )
        default:
            return AppStrings(
                subtitle: "AESTHETIC FACE ANALYSIS", selectPhoto: "SELECT PHOTO",
                analyze: "ANALYZE", analyzing: "ANALYZING...",
                photoGuide: "Natural light, straight ahead, neutral expression.",
                scrollDetails: "↓ details", proportion: "PROPORTION", symmetry: "SYMMETRY",
                jawline: "JAWLINE", skin: "SKIN QUALITY", facialLines: "FACIAL LINES",
                adviceTitle: "RECOMMENDATIONS", shareCard: "SHARE CARD", saveImage: "SHARE / SAVE",
                archive: "ARCHIVE", noArchive: "No saved analyses yet.",
                newAnalysis: "NEW ANALYSIS", apiKeyTitle: "GEMINI API KEY",
                apiKeyPlaceholder: "Paste your AIza... key", save: "SAVE",
                close: "CLOSE", apiError: "Analysis failed. Check your API key and connection.",
                language: "LANGUAGE"
            )
        }
    }
}