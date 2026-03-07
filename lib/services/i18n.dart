// Auto-converted from i18n.ts
// Supports: English, French, Arabic, Hausa, Swahili, Amharic, Yoruba, Igbo, Zulu, Somali

enum OyaLanguage { en, fr, ar, ha, sw, am, yo, ig, zu, so }

const Map<OyaLanguage, String> oyaLanguageNames = {
  OyaLanguage.en: 'English',
  OyaLanguage.fr: 'Français',
  OyaLanguage.ar: 'العربية',
  OyaLanguage.ha: 'Hausa',
  OyaLanguage.sw: 'Kiswahili',
  OyaLanguage.am: 'አማርኛ',
  OyaLanguage.yo: 'Yorùbá',
  OyaLanguage.ig: 'Ìgbò',
  OyaLanguage.zu: 'isiZulu',
  OyaLanguage.so: 'Soomaali',
};

class OyaTranslation {
  final String appName;
  final String appTagline;
  // Navigation
  final String home;
  final String orders;
  final String wallet;
  final String settings;
  final String menu;
  // Services
  final String rideHailing;
  final String foodDelivery;
  final String packageDelivery;
  final String marketplace;
  // Common
  final String search;
  final String cancel;
  final String confirm;
  final String next;
  final String back;
  final String save;
  final String edit;
  final String delete;
  final String submit;
  final String loading;
  final String error;
  final String success;
  final String continueText;
  // Home
  final String currentLocation;
  final String services;
  final String getRideFast;
  final String tastyAndHot;
  final String sendAnything;
  final String groceriesAndMore;
  final String forYou;
  final String viewAll;
  final String whereToOrWhatToEat;
  // Wallet
  final String walletBalance;
  final String addMoney;
  final String withdraw;
  final String send;
  final String transactions;
  final String amount;
  final String withdrawMoney;
  final String mobileMoney;
  final String mobileMoneyProviders;
  final String debitCreditCard;
  final String cardTypes;
  final String applePay;
  final String fastAndSecure;
  final String bankAccount;
  final String directTransfer;
  // Ride
  final String whereToGo;
  final String pickupLocation;
  final String dropoffLocation;
  final String destination;
  final String whereTo;
  final String motorcycle;
  final String comfort;
  final String standard;
  final String baseFare;
  final String perKm;
  final String tip;
  final String bookRide;
  final String pickup;
  final String fastAndAffordable;
  final String comfortableRide;
  final String premiumVehicles;
  final String noTip;
  // Food
  final String freeDelivery;
  final String popular;
  final String allRestaurants;
  // Orders
  final String activeOrders;
  final String pastOrders;
  final String trackOrder;
  final String status;
  final String driver;
  // Profile / Settings
  final String profile;
  final String savedAddresses;
  final String paymentMethods;
  final String language;
  final String notifications;
  final String help;
  final String privacy;
  final String terms;
  final String logout;
  // Auth
  final String signUp;
  final String login;
  final String phoneNumber;
  final String email;
  final String fullName;
  final String password;
  // Partner
  final String becomePartner;
  final String earnWithOYA;
  final String driveAndDeliver;
  // Favorites
  final String favorites;
  final String restaurants;
  final String noFavoriteRestaurants;
  final String noFavoriteServices;

  const OyaTranslation({
    required this.appName,
    required this.appTagline,
    required this.home,
    required this.orders,
    required this.wallet,
    required this.settings,
    required this.menu,
    required this.rideHailing,
    required this.foodDelivery,
    required this.packageDelivery,
    required this.marketplace,
    required this.search,
    required this.cancel,
    required this.confirm,
    required this.next,
    required this.back,
    required this.save,
    required this.edit,
    required this.delete,
    required this.submit,
    required this.loading,
    required this.error,
    required this.success,
    required this.continueText,
    required this.currentLocation,
    required this.services,
    required this.getRideFast,
    required this.tastyAndHot,
    required this.sendAnything,
    required this.groceriesAndMore,
    required this.forYou,
    required this.viewAll,
    required this.whereToOrWhatToEat,
    required this.walletBalance,
    required this.addMoney,
    required this.withdraw,
    required this.send,
    required this.transactions,
    required this.amount,
    required this.withdrawMoney,
    required this.mobileMoney,
    required this.mobileMoneyProviders,
    required this.debitCreditCard,
    required this.cardTypes,
    required this.applePay,
    required this.fastAndSecure,
    required this.bankAccount,
    required this.directTransfer,
    required this.whereToGo,
    required this.pickupLocation,
    required this.dropoffLocation,
    required this.destination,
    required this.whereTo,
    required this.motorcycle,
    required this.comfort,
    required this.standard,
    required this.baseFare,
    required this.perKm,
    required this.tip,
    required this.bookRide,
    required this.pickup,
    required this.fastAndAffordable,
    required this.comfortableRide,
    required this.premiumVehicles,
    required this.noTip,
    required this.freeDelivery,
    required this.popular,
    required this.allRestaurants,
    required this.activeOrders,
    required this.pastOrders,
    required this.trackOrder,
    required this.status,
    required this.driver,
    required this.profile,
    required this.savedAddresses,
    required this.paymentMethods,
    required this.language,
    required this.notifications,
    required this.help,
    required this.privacy,
    required this.terms,
    required this.logout,
    required this.signUp,
    required this.login,
    required this.phoneNumber,
    required this.email,
    required this.fullName,
    required this.password,
    required this.becomePartner,
    required this.earnWithOYA,
    required this.driveAndDeliver,
    required this.favorites,
    required this.restaurants,
    required this.noFavoriteRestaurants,
    required this.noFavoriteServices,
  });
}

// ─── English ───────────────────────────────────────────────────────────────
const _en = OyaTranslation(
  appName: 'OYA', appTagline: 'On Y Va - Your Super App',
  home: 'Home', orders: 'Orders', wallet: 'Wallet', settings: 'Settings', menu: 'Menu',
  rideHailing: 'Ride', foodDelivery: 'Food', packageDelivery: 'Package', marketplace: 'Market',
  search: 'Search', cancel: 'Cancel', confirm: 'Confirm', next: 'Next', back: 'Back',
  save: 'Save', edit: 'Edit', delete: 'Delete', submit: 'Submit', loading: 'Loading...',
  error: 'Error', success: 'Success', continueText: 'Continue',
  currentLocation: 'Current Location', services: 'Services',
  getRideFast: 'Get there fast', tastyAndHot: 'Tasty & hot',
  sendAnything: 'Send anything', groceriesAndMore: 'Groceries & more',
  forYou: 'For You', viewAll: 'View all',
  whereToOrWhatToEat: 'Where to? Or what to eat?',
  walletBalance: 'Wallet Balance', addMoney: 'Add Money', withdraw: 'Withdraw',
  send: 'Send', transactions: 'Transactions', amount: 'Amount', withdrawMoney: 'Withdraw Money',
  mobileMoney: 'Mobile Money', mobileMoneyProviders: 'Orange, MTN, Moov',
  debitCreditCard: 'Debit/Credit Card', cardTypes: 'Visa, Mastercard',
  applePay: 'Apple Pay', fastAndSecure: 'Fast & secure',
  bankAccount: 'Bank Account', directTransfer: 'Direct transfer',
  whereToGo: 'Where to go?', pickupLocation: 'Pickup Location',
  dropoffLocation: 'Drop-off Location', destination: 'Destination', whereTo: 'Where to?',
  motorcycle: 'Motorcycle', comfort: 'Comfort', standard: 'Standard',
  baseFare: 'Base Fare', perKm: 'per km', tip: 'Tip', bookRide: 'Book Ride', pickup: 'Pick-up',
  fastAndAffordable: 'Fast & affordable', comfortableRide: 'Comfortable ride',
  premiumVehicles: 'Premium vehicles', noTip: 'No Tip',
  freeDelivery: 'FREE DELIVERY', popular: 'POPULAR', allRestaurants: 'All Restaurants',
  activeOrders: 'Active Orders', pastOrders: 'Past Orders',
  trackOrder: 'Track Order', status: 'Status', driver: 'Driver',
  profile: 'Profile', savedAddresses: 'Saved Addresses', paymentMethods: 'Payment Methods',
  language: 'Language', notifications: 'Notifications', help: 'Help & Support',
  privacy: 'Privacy Policy', terms: 'Terms of Service', logout: 'Logout',
  signUp: 'Sign Up', login: 'Login', phoneNumber: 'Phone Number',
  email: 'Email', fullName: 'Full Name', password: 'Password',
  becomePartner: 'Become a Partner', earnWithOYA: 'Earn with OYA',
  driveAndDeliver: 'Drive & Deliver',
  favorites: 'Favorites', restaurants: 'Restaurants',
  noFavoriteRestaurants: 'No favorite restaurants yet',
  noFavoriteServices: 'No favorite services yet',
);

// ─── French ────────────────────────────────────────────────────────────────
const _fr = OyaTranslation(
  appName: 'OYA', appTagline: 'On Y Va - Votre Super App',
  home: 'Accueil', orders: 'Commandes', wallet: 'Portefeuille',
  settings: 'Paramètres', menu: 'Menu',
  rideHailing: 'Course', foodDelivery: 'Nourriture', packageDelivery: 'Colis', marketplace: 'Marché',
  search: 'Rechercher', cancel: 'Annuler', confirm: 'Confirmer', next: 'Suivant', back: 'Retour',
  save: 'Enregistrer', edit: 'Modifier', delete: 'Supprimer', submit: 'Soumettre',
  loading: 'Chargement...', error: 'Erreur', success: 'Succès', continueText: 'Continuer',
  currentLocation: 'Position actuelle', services: 'Services',
  getRideFast: 'Arrivez vite', tastyAndHot: 'Savoureux & chaud',
  sendAnything: 'Envoyez tout', groceriesAndMore: 'Épicerie & plus',
  forYou: 'Pour vous', viewAll: 'Voir tout',
  whereToOrWhatToEat: 'Où aller? Ou quoi manger?',
  walletBalance: 'Solde du Portefeuille', addMoney: "Ajouter de l'Argent",
  withdraw: 'Retirer', send: 'Envoyer', transactions: 'Transactions',
  amount: 'Montant', withdrawMoney: "Retirer de l'Argent",
  mobileMoney: 'Mobile Money', mobileMoneyProviders: 'Orange, MTN, Moov',
  debitCreditCard: 'Carte débit/crédit', cardTypes: 'Visa, Mastercard',
  applePay: 'Apple Pay', fastAndSecure: 'Rapide et sécurisé',
  bankAccount: 'Compte bancaire', directTransfer: 'Transfert direct',
  whereToGo: 'Où allez-vous?', pickupLocation: 'Lieu de prise en charge',
  dropoffLocation: 'Lieu de dépôt', destination: 'Destination', whereTo: 'Où aller?',
  motorcycle: 'Moto', comfort: 'Confort', standard: 'Standard',
  baseFare: 'Tarif de base', perKm: 'par km', tip: 'Pourboire',
  bookRide: 'Réserver une course', pickup: 'Prise en charge',
  fastAndAffordable: 'Rapide et abordable', comfortableRide: 'Course confortable',
  premiumVehicles: 'Véhicules premium', noTip: 'Pas de pourboire',
  freeDelivery: 'LIVRAISON GRATUITE', popular: 'POPULAIRE',
  allRestaurants: 'Tous les restaurants',
  activeOrders: 'Commandes actives', pastOrders: 'Commandes passées',
  trackOrder: 'Suivre la commande', status: 'Statut', driver: 'Chauffeur',
  profile: 'Profil', savedAddresses: 'Adresses enregistrées',
  paymentMethods: 'Modes de paiement', language: 'Langue',
  notifications: 'Notifications', help: 'Aide & Support',
  privacy: 'Politique de confidentialité', terms: "Conditions d'utilisation",
  logout: 'Se déconnecter', signUp: "S'inscrire", login: 'Se connecter',
  phoneNumber: 'Numéro de téléphone', email: 'Email',
  fullName: 'Nom complet', password: 'Mot de passe',
  becomePartner: 'Devenir partenaire', earnWithOYA: 'Gagnez avec OYA',
  driveAndDeliver: 'Conduire & Livrer',
  favorites: 'Favoris', restaurants: 'Restaurants',
  noFavoriteRestaurants: 'Aucun restaurant favori pour le moment',
  noFavoriteServices: 'Aucun service favori pour le moment',
);

// ─── Arabic ────────────────────────────────────────────────────────────────
const _ar = OyaTranslation(
  appName: 'OYA', appTagline: 'أون إي فا - تطبيقك الشامل',
  home: 'الرئيسية', orders: 'الطلبات', wallet: 'المحفظة', settings: 'الإعدادات', menu: 'القائمة',
  rideHailing: 'رحلة', foodDelivery: 'طعام', packageDelivery: 'طرد', marketplace: 'سوق',
  search: 'بحث', cancel: 'إلغاء', confirm: 'تأكيد', next: 'التالي', back: 'رجوع',
  save: 'حفظ', edit: 'تعديل', delete: 'حذف', submit: 'إرسال',
  loading: 'جاري التحميل...', error: 'خطأ', success: 'نجاح', continueText: 'متابعة',
  currentLocation: 'الموقع الحالي', services: 'الخدمات',
  getRideFast: 'وصول سريع', tastyAndHot: 'لذيذ وساخن',
  sendAnything: 'أرسل أي شيء', groceriesAndMore: 'بقالة والمزيد',
  forYou: 'لك', viewAll: 'عرض الكل',
  whereToOrWhatToEat: 'إلى أين؟ أو ماذا تأكل؟',
  walletBalance: 'رصيد المحفظة', addMoney: 'إضافة أموال', withdraw: 'سحب',
  send: 'إرسال', transactions: 'المعاملات', amount: 'المبلغ', withdrawMoney: 'سحب الأموال',
  mobileMoney: 'موبايل موني', mobileMoneyProviders: 'أورانج، إم تي إن، موف',
  debitCreditCard: 'بطاقة الخصم/الائتمان', cardTypes: 'فيزا، ماستركارد',
  applePay: 'آبل باي', fastAndSecure: 'سريع وآمن',
  bankAccount: 'حساب بنكي', directTransfer: 'تحويل مباشر',
  whereToGo: 'إلى أين تريد الذهاب؟', pickupLocation: 'موقع الاستلام',
  dropoffLocation: 'موقع التسليم', destination: 'الوجهة', whereTo: 'إلى أين؟',
  motorcycle: 'دراجة نارية', comfort: 'مريح', standard: 'قياسي',
  baseFare: 'السعر الأساسي', perKm: 'لكل كم', tip: 'إكرامية',
  bookRide: 'حجز رحلة', pickup: 'الاستلام',
  fastAndAffordable: 'سريع وبأسعار معقولة', comfortableRide: 'رحلة مريحة',
  premiumVehicles: 'مركبات فاخرة', noTip: 'بدون إكرامية',
  freeDelivery: 'توصيل مجاني', popular: 'شائع', allRestaurants: 'جميع المطاعم',
  activeOrders: 'الطلبات النشطة', pastOrders: 'الطلبات السابقة',
  trackOrder: 'تتبع الطلب', status: 'الحالة', driver: 'السائق',
  profile: 'الملف الشخصي', savedAddresses: 'العناوين المحفوظة',
  paymentMethods: 'طرق الدفع', language: 'اللغة',
  notifications: 'الإشعارات', help: 'المساعدة والدعم',
  privacy: 'سياسة الخصوصية', terms: 'شروط الخدمة', logout: 'تسجيل الخروج',
  signUp: 'التسجيل', login: 'تسجيل الدخول', phoneNumber: 'رقم الهاتف',
  email: 'البريد الإلكتروني', fullName: 'الاسم الكامل', password: 'كلمة المرور',
  becomePartner: 'كن شريكاً', earnWithOYA: 'اكسب مع OYA', driveAndDeliver: 'القيادة والتوصيل',
  favorites: 'المفضلة', restaurants: 'المطاعم',
  noFavoriteRestaurants: 'لا توجد مطاعم مفضلة بعد',
  noFavoriteServices: 'لا توجد خدمات مفضلة بعد',
);

// ─── Hausa ─────────────────────────────────────────────────────────────────
const _ha = OyaTranslation(
  appName: 'OYA', appTagline: "On Y Va - App ɗinku na kowane abu",
  home: 'Gida', orders: 'Oda', wallet: 'Jakar kuɗi', settings: 'Saitunan', menu: 'Jerin',
  rideHailing: 'Tafiya', foodDelivery: 'Abinci', packageDelivery: 'Fakiti', marketplace: 'Kasuwa',
  search: 'Nema', cancel: 'Soke', confirm: 'Tabbatar', next: 'Na gaba', back: 'Koma baya',
  save: 'Ajiye', edit: 'Gyara', delete: 'Share', submit: 'Aika',
  loading: 'Ana lodawa...', error: 'Kuskure', success: 'Nasara', continueText: 'Ci gaba',
  currentLocation: 'Wurin yanzu', services: 'Ayyuka',
  getRideFast: 'Isa da sauri', tastyAndHot: 'Daɗi da zafi',
  sendAnything: 'Aika komai', groceriesAndMore: 'Kayayyaki & ƙari',
  forYou: 'Dominku', viewAll: 'Duba duka',
  whereToOrWhatToEat: 'Ina za ka? Ko me za ka ci?',
  walletBalance: 'Adadin kuɗi', addMoney: 'Ƙara kuɗi', withdraw: 'Cire kuɗi',
  send: 'Aika', transactions: "Ma'amaloli", amount: 'Adadi', withdrawMoney: 'Cire Kuɗi',
  mobileMoney: 'Mobile Money', mobileMoneyProviders: 'Orange, MTN, Moov',
  debitCreditCard: 'Katin bashi/bashin kudi', cardTypes: 'Visa, Mastercard',
  applePay: 'Apple Pay', fastAndSecure: 'Sauri kuma amintacce',
  bankAccount: 'Asusun banki', directTransfer: 'Canja wuri kai tsaye',
  whereToGo: 'Ina za ka?', pickupLocation: 'Wurin ɗauka',
  dropoffLocation: 'Wurin saukowa', destination: 'Inda za ka', whereTo: 'Ina?',
  motorcycle: 'Babur', comfort: 'Jin daɗi', standard: 'Na yau da kullun',
  baseFare: 'Kuɗin tafiya', perKm: 'kowace kilomita', tip: 'Kyauta',
  bookRide: 'Yi ajiyar tafiya', pickup: 'Ɗauka',
  fastAndAffordable: 'Sauri kuma mai sauƙi', comfortableRide: 'Tafiya mai daɗi',
  premiumVehicles: 'Motoci na musamman', noTip: 'Babu kyauta',
  freeDelivery: 'ISAR DA KYAUTA', popular: 'SHAHARARRU', allRestaurants: 'Duk gidajen abinci',
  activeOrders: 'Oda masu aiki', pastOrders: 'Oda na baya',
  trackOrder: 'Bi oda', status: 'Matsayi', driver: 'Direba',
  profile: 'Bayanan martaba', savedAddresses: 'Adiresoshi da aka adana',
  paymentMethods: 'Hanyoyin biyan kuɗi', language: 'Harshe',
  notifications: 'Sanarwa', help: 'Taimako',
  privacy: 'Manufar sirri', terms: 'Sharuɗɗan sabis', logout: 'Fita',
  signUp: 'Yi rajista', login: 'Shiga', phoneNumber: 'Lambar waya',
  email: 'Imel', fullName: 'Cikakken suna', password: 'Kalmar sirri',
  becomePartner: 'Zama abokin tarayya', earnWithOYA: 'Sami kuɗi tare da OYA',
  driveAndDeliver: 'Tuka & Isar',
  favorites: 'Abubuwan da kake so', restaurants: 'Gidajen abinci',
  noFavoriteRestaurants: 'Babu gidajen abinci da aka fi so',
  noFavoriteServices: 'Babu ayyuka da aka fi so',
);

// ─── Swahili ───────────────────────────────────────────────────────────────
const _sw = OyaTranslation(
  appName: 'OYA', appTagline: 'On Y Va - Programu yako ya kila kitu',
  home: 'Nyumbani', orders: 'Maagizo', wallet: 'Pochi', settings: 'Mipangilio', menu: 'Menyu',
  rideHailing: 'Safari', foodDelivery: 'Chakula', packageDelivery: 'Kifurushi', marketplace: 'Soko',
  search: 'Tafuta', cancel: 'Ghairi', confirm: 'Thibitisha', next: 'Ifuatayo', back: 'Nyuma',
  save: 'Hifadhi', edit: 'Hariri', delete: 'Futa', submit: 'Wasilisha',
  loading: 'Inapakia...', error: 'Kosa', success: 'Mafanikio', continueText: 'Endelea',
  currentLocation: 'Mahali pa sasa', services: 'Huduma',
  getRideFast: 'Fika haraka', tastyAndHot: 'Kitamu & moto',
  sendAnything: 'Tuma chochote', groceriesAndMore: 'Mboga & zaidi',
  forYou: 'Kwa ajili yako', viewAll: 'Ona yote',
  whereToOrWhatToEat: 'Unaenda wapi? Au utakula nini?',
  walletBalance: 'Salio la Pochi', addMoney: 'Ongeza Pesa', withdraw: 'Toa Pesa',
  send: 'Tuma', transactions: 'Miamala', amount: 'Kiasi', withdrawMoney: 'Toa Pesa',
  mobileMoney: 'Mobile Money', mobileMoneyProviders: 'Orange, MTN, Moov',
  debitCreditCard: 'Kadi ya malipo/mkopo', cardTypes: 'Visa, Mastercard',
  applePay: 'Apple Pay', fastAndSecure: 'Haraka na salama',
  bankAccount: 'Akaunti ya benki', directTransfer: 'Uhamishaji wa moja kwa moja',
  whereToGo: 'Unaenda wapi?', pickupLocation: 'Mahali pa kuchukua',
  dropoffLocation: 'Mahali pa kushuka', destination: 'Marudio', whereTo: 'Wapi?',
  motorcycle: 'Pikipiki', comfort: 'Starehe', standard: 'Ya kawaida',
  baseFare: 'Nauli ya msingi', perKm: 'kwa km', tip: 'Bakshishi',
  bookRide: 'Agiza Safari', pickup: 'Chukua',
  fastAndAffordable: 'Haraka na nafuu', comfortableRide: 'Safari ya starehe',
  premiumVehicles: 'Magari bora', noTip: 'Hakuna bakshishi',
  freeDelivery: 'USAFIRISHAJI WA BURE', popular: 'MAARUFU', allRestaurants: 'Mikahawa yote',
  activeOrders: 'Maagizo hai', pastOrders: 'Maagizo ya zamani',
  trackOrder: 'Fuatilia Agizo', status: 'Hali', driver: 'Dereva',
  profile: 'Wasifu', savedAddresses: 'Anwani zilizohifadhiwa',
  paymentMethods: 'Njia za malipo', language: 'Lugha',
  notifications: 'Arifa', help: 'Msaada',
  privacy: 'Sera ya Faragha', terms: 'Masharti ya Huduma', logout: 'Toka',
  signUp: 'Jisajili', login: 'Ingia', phoneNumber: 'Nambari ya simu',
  email: 'Barua pepe', fullName: 'Jina kamili', password: 'Nenosiri',
  becomePartner: 'Kuwa Mshirika', earnWithOYA: 'Pata pesa na OYA',
  driveAndDeliver: 'Endesha & Peleka',
  favorites: 'Vipendwa', restaurants: 'Mikahawa',
  noFavoriteRestaurants: 'Hakuna mikahawa ya kupendwa bado',
  noFavoriteServices: 'Hakuna huduma za kupendwa bado',
);

// ─── Amharic ───────────────────────────────────────────────────────────────
const _am = OyaTranslation(
  appName: 'OYA', appTagline: 'ኦን ዋይ ቫ - የእርስዎ ሱፐር መተግበሪያ',
  home: 'መነሻ', orders: 'ትዕዛዞች', wallet: 'ቦርሳ', settings: 'ቅንብሮች', menu: 'ምናሌ',
  rideHailing: 'ጉዞ', foodDelivery: 'ምግብ', packageDelivery: 'ፓኬጅ', marketplace: 'ገበያ',
  search: 'ፈልግ', cancel: 'ይቅር', confirm: 'አረጋግጥ', next: 'ቀጣይ', back: 'ወደ ኋላ',
  save: 'አስቀምጥ', edit: 'አርትዕ', delete: 'ሰርዝ', submit: 'አስገባ',
  loading: 'በመጫን ላይ...', error: 'ስህተት', success: 'ስኬት', continueText: 'ቀጥል',
  currentLocation: 'የአሁኑ አካባቢ', services: 'አገልግሎቶች',
  getRideFast: 'በፍጥነት ይድረሱ', tastyAndHot: 'ጣፋጭ እና ሞቅ ያለ',
  sendAnything: 'ማንኛውንም ይላኩ', groceriesAndMore: 'ግሮሰሪ እና ሌሎችም',
  forYou: 'ለእርስዎ', viewAll: 'ሁሉንም ይመልከቱ',
  whereToOrWhatToEat: 'የት መሄድ? ወይስ ምን መብላት?',
  walletBalance: 'የቦርሳ ሚዛን', addMoney: 'ገንዘብ ጨምር', withdraw: 'ገንዘብ አውጣ',
  send: 'ላክ', transactions: 'ግብይቶች', amount: 'መጠን', withdrawMoney: 'ገንዘብ አውጣ',
  mobileMoney: 'ሞባይል ገንዘብ', mobileMoneyProviders: 'ኦሬንጅ፣ ኤምቲኤን፣ ሙቭ',
  debitCreditCard: 'የዴቢት/ክሬዲት ካርድ', cardTypes: 'ቪዛ፣ ማስተርካርድ',
  applePay: 'አፕል ፔይ', fastAndSecure: 'ፈጣን እና ደህንነቱ የተጠበቀ',
  bankAccount: 'የባንክ ሂሳብ', directTransfer: 'ቀጥተኛ ማስተላለፍ',
  whereToGo: 'የት ትሄዳለህ?', pickupLocation: 'የመውሰጃ ቦታ',
  dropoffLocation: 'የማረፊያ ቦታ', destination: 'መድረሻ', whereTo: 'የት?',
  motorcycle: 'ሞተር ሳይክል', comfort: 'ምቾት', standard: 'መደበኛ',
  baseFare: 'መሰረታዊ ዋጋ', perKm: 'በኪ.ሜ', tip: 'ጉርሻ',
  bookRide: 'ጉዞ ይዘዙ', pickup: 'ይውሰዱ',
  fastAndAffordable: 'ፈጣን እና ተመጣጣኝ', comfortableRide: 'ምቹ ጉዞ',
  premiumVehicles: 'ፕሪሚየም ተሽከርካሪዎች', noTip: 'ምንም ጉርሻ የለም',
  freeDelivery: 'ነጻ ማድረስ', popular: 'ተወዳጅ', allRestaurants: 'ሁሉም ሬስቶራንቶች',
  activeOrders: 'ንቁ ትዕዛዞች', pastOrders: 'ያለፉ ትዕዛዞች',
  trackOrder: 'ትዕዛዝን ተከታተል', status: 'ሁኔታ', driver: 'ሹፌር',
  profile: 'መገለጫ', savedAddresses: 'የተቀመጡ አድራሻዎች',
  paymentMethods: 'የክፍያ ዘዴዎች', language: 'ቋንቋ',
  notifications: 'ማስታወቂያዎች', help: 'እገዛ',
  privacy: 'የግላዊነት ፖሊሲ', terms: 'የአገልግሎት ውሎች', logout: 'ውጣ',
  signUp: 'ተመዝገብ', login: 'ግባ', phoneNumber: 'ስልክ ቁጥር',
  email: 'ኢሜይል', fullName: 'ሙሉ ስም', password: 'የይለፍ ቃል',
  becomePartner: 'አጋር ይሁኑ', earnWithOYA: 'ከ OYA ጋር አግኙ',
  driveAndDeliver: 'ንዳ እና አድርስ',
  favorites: 'ተወዳጆች', restaurants: 'ሬስቶራንቶች',
  noFavoriteRestaurants: 'እስካሁን ተወዳጅ ሬስቶራንቶች የሉም',
  noFavoriteServices: 'እስካሁን ተወዳጅ አገልግሎቶች የሉም',
);

// ─── Yoruba, Igbo, Zulu, Somali (compact) ──────────────────────────────────
const _yo = OyaTranslation(
  appName: 'OYA', appTagline: 'On Y Va - Ẹrọ-alátagbà rẹ',
  home: 'Ilé', orders: 'Àwọn àṣẹ', wallet: 'Àpò-owó', settings: 'Àwọn ètò', menu: 'Àtòjọ',
  rideHailing: 'Ìrìn-àjò', foodDelivery: 'Oúnjẹ', packageDelivery: 'Àkópọ̀', marketplace: 'Ọjà',
  search: 'Wá', cancel: 'Fagilee', confirm: 'Jẹ́rìí sí', next: 'Tókàn', back: 'Padà sẹ́yìn',
  save: 'Fi pamọ́', edit: 'Ṣàtúnṣe', delete: 'Pajẹ', submit: 'Fi ránṣẹ́',
  loading: 'Ń gbàkójáde...', error: 'Àṣìṣe', success: 'Àṣeyọrí', continueText: 'Tẹ̀síwájú',
  currentLocation: 'Ibí tó wà báyì', services: 'Àwọn iṣẹ́',
  getRideFast: 'Dé ní kíákíá', tastyAndHot: 'Dùn & gbóná',
  sendAnything: 'Fi ohunkóhun ránṣẹ́', groceriesAndMore: 'Àwọn ẹru & ẹ̀kúnrẹ́rẹ́',
  forYou: 'Fún ọ', viewAll: 'Wo gbogbo',
  whereToOrWhatToEat: 'Níbo ni o ń lọ? Tàbí kí ni o fẹ́ jẹ?',
  walletBalance: 'Ìdọ́gbà àpò-owó', addMoney: 'Fi owó kùn', withdraw: 'Yọ owó',
  send: 'Fi ránṣẹ́', transactions: 'Àwọn ìṣòwò', amount: 'Iye', withdrawMoney: 'Yọ owó',
  mobileMoney: 'Mobile Money', mobileMoneyProviders: 'Orange, MTN, Moov',
  debitCreditCard: 'Káàdì-owó gbégilé/ẹ̀bún', cardTypes: 'Visa, Mastercard',
  applePay: 'Apple Pay', fastAndSecure: 'Yára & àbò',
  bankAccount: 'Ìròyìn banki', directTransfer: 'Gbígbé tààrà',
  whereToGo: 'Níbo ni o ń lọ?', pickupLocation: 'Ibí ìgbàkó',
  dropoffLocation: 'Ibí ìsọ̀kalẹ̀', destination: 'Ibi-àfẹ̀dé', whereTo: 'Níbo?',
  motorcycle: 'Alùpùpù', comfort: 'Ìtùnú', standard: 'Àṣẹ̀',
  baseFare: 'Owó ìrìn-àjò', perKm: 'fún km kọ̀ọ̀kan', tip: 'Ẹ̀bùn',
  bookRide: 'Ṣèpalẹ̀ ìrìn-àjò', pickup: 'Gbé',
  fastAndAffordable: 'Yára & rórun', comfortableRide: 'Ìrìn-àjò ìtùnú',
  premiumVehicles: 'Àwọn ọkọ̀ ọ̀gangan', noTip: 'Kò sí ẹ̀bùn',
  freeDelivery: 'ÌFÌRÁNṢẸ́ ỌFẸ́', popular: 'OLÓKÌKÍ', allRestaurants: 'Gbogbo ilé-oúnjẹ',
  activeOrders: 'Àwọn àṣẹ tó ń ṣiṣẹ́', pastOrders: 'Àwọn àṣẹ àtijọ́',
  trackOrder: 'Tọpinpin àṣẹ', status: 'Ipò', driver: 'Awakọ̀',
  profile: 'Ìwé-ìròyìn', savedAddresses: 'Àwọn àdírẹ́ẹ̀sì tó wà nínú ìpamọ́',
  paymentMethods: 'Àwọn ọ̀nà ìsanwó', language: 'Èdè',
  notifications: 'Àwọn ìkìlọ̀', help: 'Ìrànlọ́wọ́',
  privacy: 'Ìlànà Ìkọ̀kọ̀', terms: 'Àwọn Òfin Iṣẹ́', logout: 'Jáde',
  signUp: 'Forúkọsilẹ̀', login: 'Wọlé', phoneNumber: 'Nọ́mbà fóònù',
  email: 'Ímeèlì', fullName: 'Orúkọ kíkún', password: 'Ọ̀rọ̀ aṣínà',
  becomePartner: 'Di alábàṣepọ̀', earnWithOYA: 'Jèrè pẹ̀lú OYA', driveAndDeliver: 'Wakọ̀ & Fìránṣẹ́',
  favorites: 'Àwọn ohun tó wù ọ', restaurants: 'Àwọn ilé-oúnjẹ',
  noFavoriteRestaurants: 'Kò sí ilé-oúnjẹ tó wù ọ',
  noFavoriteServices: 'Kò sí iṣẹ́ tó wù ọ',
);

const _ig = OyaTranslation(
  appName: 'OYA', appTagline: 'On Y Va - Ngwa gị niile',
  home: 'Ụlọ', orders: 'Iwu', wallet: 'Akpa ego', settings: 'Ntọala', menu: 'Menu',
  rideHailing: 'Njem', foodDelivery: 'Nri', packageDelivery: 'Ngwugwu', marketplace: 'Ahịa',
  search: 'Chọọ', cancel: 'Kagbuo', confirm: 'Kwenye', next: 'Ọzọ', back: 'Laghachi azụ',
  save: 'Chekwaa', edit: 'Dezie', delete: 'Hichapụ', submit: 'Ziga',
  loading: 'Na-ebu...', error: 'Njehie', success: 'Ihe ịga nke ọma', continueText: "Gaa n'ihu",
  currentLocation: 'Ebe dị ugbu a', services: 'Ọrụ',
  getRideFast: 'Ruo ngwa ngwa', tastyAndHot: 'Ụtọ & ọkụ',
  sendAnything: 'Ziga ihe ọ bụla', groceriesAndMore: 'Ihe nri & ndị ọzọ',
  forYou: 'Maka gị', viewAll: 'Lee niile',
  whereToOrWhatToEat: 'Ebee ka ị na-aga? Ma ọ bụ gịnị ka ị ga-eri?',
  walletBalance: 'Ego dị na akpa', addMoney: 'Tinye ego', withdraw: 'Wepụ ego',
  send: 'Ziga', transactions: 'Azụmahịa', amount: 'Ego ole', withdrawMoney: 'Wepụ ego',
  mobileMoney: 'Mobile Money', mobileMoneyProviders: 'Orange, MTN, Moov',
  debitCreditCard: 'Kaadị ụgwọ/mgbazinye ego', cardTypes: 'Visa, Mastercard',
  applePay: 'Apple Pay', fastAndSecure: 'Ngwa ngwa na nchekwa',
  bankAccount: 'Akaụntụ ụlọ akụ', directTransfer: 'Ozugbo nyefe',
  whereToGo: 'Ebee ka ị na-aga?', pickupLocation: 'Ebe ịga were',
  dropoffLocation: 'Ebe ọdịda', destination: 'Ebe ị na-aga', whereTo: 'Ebee?',
  motorcycle: 'Ọgba tum tum', comfort: 'Nkasi obi', standard: 'Ọkọlọtọ',
  baseFare: 'Ọnụ ahịa njem', perKm: 'kwa km', tip: 'Onyinye',
  bookRide: 'Debe njem', pickup: 'Were',
  fastAndAffordable: 'Ngwa ngwa & ọnụ ala', comfortableRide: 'Njem nkasi obi',
  premiumVehicles: 'Ụgbọ ala ọkachamara', noTip: 'Enweghị onyinye',
  freeDelivery: 'NNYEFE EFU', popular: 'AMA AMA', allRestaurants: 'Ụlọ nri niile',
  activeOrders: 'Iwu na-arụ ọrụ', pastOrders: 'Iwu gara aga',
  trackOrder: 'Soro iwu', status: 'Ọnọdụ', driver: 'Ọkwọ ụgbọala',
  profile: 'Profaịlụ', savedAddresses: 'Adreesị echekwara',
  paymentMethods: 'Ụzọ ịkwụ ụgwọ', language: 'Asụsụ',
  notifications: 'Ọkwa', help: 'Enyemaka',
  privacy: 'Iwu nzuzo', terms: 'Usoro ọrụ', logout: 'Pụọ',
  signUp: 'Debanye aha', login: 'Banye', phoneNumber: 'Nọmba ekwentị',
  email: 'Email', fullName: 'Aha zuru ezu', password: 'Okwuntughe',
  becomePartner: 'Bụrụ onye mmekọ', earnWithOYA: 'Nweta ego na OYA', driveAndDeliver: 'Kwọọ & Ziga',
  favorites: 'Ihe ị hụrụ n\'anya', restaurants: 'Ụlọ nri',
  noFavoriteRestaurants: 'Enweghị ụlọ nri ị hụrụ n\'anya',
  noFavoriteServices: 'Enweghị ọrụ ị hụrụ n\'anya',
);

const _zu = OyaTranslation(
  appName: 'OYA', appTagline: 'On Y Va - Uhlelo lwakho olukhulu',
  home: 'Ikhaya', orders: 'Ama-oda', wallet: 'Isikhwama', settings: 'Izilungiselelo', menu: 'Imenyu',
  rideHailing: 'Uhambo', foodDelivery: 'Ukudla', packageDelivery: 'Iphakethe', marketplace: 'Imakethe',
  search: 'Sesha', cancel: 'Khansela', confirm: 'Qinisekisa', next: 'Okulandelayo', back: 'Buyela emuva',
  save: 'Gcina', edit: 'Hlela', delete: 'Susa', submit: 'Thumela',
  loading: 'Iyalayisha...', error: 'Iphutha', success: 'Impumelelo', continueText: 'Qhubeka',
  currentLocation: 'Indawo yamanje', services: 'Amasevisi',
  getRideFast: 'Fika ngokushesha', tastyAndHot: 'Imnandi & ishisayo',
  sendAnything: 'Thumela noma yini', groceriesAndMore: 'Ukudla & okunye',
  forYou: 'Kuwe', viewAll: 'Buka konke',
  whereToOrWhatToEat: 'Uya kuphi? Noma yini ozoyidla?',
  walletBalance: 'Imali yesikhwama', addMoney: 'Engeza imali', withdraw: 'Khipha imali',
  send: 'Thumela', transactions: 'Ukushintshanisa kwemali', amount: 'Inani', withdrawMoney: 'Khipha imali',
  mobileMoney: 'Mobile Money', mobileMoneyProviders: 'Orange, MTN, Moov',
  debitCreditCard: 'Ikhadi lokhokhisa/lesikweletu', cardTypes: 'Visa, Mastercard',
  applePay: 'Apple Pay', fastAndSecure: 'Kusheshayo nokuphephile',
  bankAccount: 'I-akhawunti yebhange', directTransfer: 'Ukudlulisela ngqo',
  whereToGo: 'Uya kuphi?', pickupLocation: 'Indawo yokulanda',
  dropoffLocation: 'Indawo yokwehlisa', destination: 'Indawo oyisondela', whereTo: 'Kuphi?',
  motorcycle: 'Isithuthuthu', comfort: 'Ukunethezeka', standard: 'Okuvamile',
  baseFare: 'Imali yohambo', perKm: 'nge-km', tip: 'Itiphu',
  bookRide: 'Bhukha uhambo', pickup: 'Landa',
  fastAndAffordable: 'Kusheshayo futhi ngakwazi', comfortableRide: 'Uhambo olunethezekile',
  premiumVehicles: 'Izimoto eziphezulu', noTip: 'Ayikho itiphu',
  freeDelivery: 'UKULETHWA KWAMAHHALA', popular: 'OKUDUMILE', allRestaurants: 'Zonke izindawo zokudlela',
  activeOrders: 'Ama-oda asebenzayo', pastOrders: 'Ama-oda edlule',
  trackOrder: 'Landelela i-oda', status: 'Isimo', driver: 'Umshayeli',
  profile: 'Iphrofayili', savedAddresses: 'Amakheli agciniwe',
  paymentMethods: 'Izindlela zokukhokha', language: 'Ulimi',
  notifications: 'Izaziso', help: 'Usizo',
  privacy: 'Inqubomgomo Yobumfihlo', terms: 'Imigomo Yesevisi', logout: 'Phuma',
  signUp: 'Bhalisa', login: 'Ngena', phoneNumber: 'Inombolo yocingo',
  email: 'I-imeyili', fullName: 'Igama eliphelele', password: 'Iphasiwedi',
  becomePartner: 'Yiba yingxenye', earnWithOYA: 'Hola nge-OYA', driveAndDeliver: 'Shayela & Letha',
  favorites: 'Izintandokazi', restaurants: 'Izindawo zokudlela',
  noFavoriteRestaurants: 'Azikho izindawo zokudlela ezitathandwayo',
  noFavoriteServices: 'Azikho amasevisi atathandwayo',
);

const _so = OyaTranslation(
  appName: 'OYA', appTagline: 'On Y Va - Abka aad u baahan tahay',
  home: 'Guriga', orders: 'Dalabka', wallet: 'Jeebka', settings: 'Goobaha', menu: 'Liiska',
  rideHailing: 'Safarka', foodDelivery: 'Cunto', packageDelivery: 'Xirmada', marketplace: 'Suuqa',
  search: 'Raadi', cancel: 'Jooji', confirm: 'Xaqiiji', next: 'Xiga', back: 'Dib u noqo',
  save: 'Kaydi', edit: 'Wax ka beddel', delete: 'Tirtir', submit: 'Dir',
  loading: 'Waa la soo rarayo...', error: 'Khalad', success: 'Guul', continueText: 'Sii wad',
  currentLocation: 'Goobta hadda', services: 'Adeegyada',
  getRideFast: 'U tag si dhaqso ah', tastyAndHot: 'Macaan & kulul',
  sendAnything: 'Dir wax kasta', groceriesAndMore: 'Raashinka & wax kale',
  forYou: 'Adiga', viewAll: 'Arag dhammaan',
  whereToOrWhatToEat: 'Xagee aad tagaysaa? Mise maxaad cuni doontaa?',
  walletBalance: 'Haraaga jeebka', addMoney: 'Ku dar lacag', withdraw: 'Ka soo saar lacag',
  send: 'Dir', transactions: 'Wax-isdhaafsiga', amount: 'Qaddarka', withdrawMoney: 'Ka soo saar lacag',
  mobileMoney: 'Mobile Money', mobileMoneyProviders: 'Orange, MTN, Moov',
  debitCreditCard: 'Kaadhka lacag bixinta/amaahda', cardTypes: 'Visa, Mastercard',
  applePay: 'Apple Pay', fastAndSecure: 'Dhaqso & ammaan',
  bankAccount: 'Xisaabta bangiga', directTransfer: 'Wareejin toos ah',
  whereToGo: 'Xagee aad tagaysaa?', pickupLocation: 'Meesha laga qaadayo',
  dropoffLocation: 'Meesha lagu dejiyo', destination: 'Halka aad tagayso', whereTo: 'Xagee?',
  motorcycle: 'Mooto', comfort: 'Raaxo', standard: 'Caadi',
  baseFare: 'Qiimaha asaasiga ah', perKm: 'kiilo kasta', tip: 'Qiimo dheeraad ah',
  bookRide: 'Dalbo safar', pickup: 'Qaad',
  fastAndAffordable: 'Degdeg & la awoodo', comfortableRide: 'Safar raaxo leh',
  premiumVehicles: 'Baabuurta heerka sare', noTip: 'Ma jiro qiimo dheeraad ah',
  freeDelivery: 'KEENID BILAASH AH', popular: 'CAAN', allRestaurants: 'Dhammaan maqaayada',
  activeOrders: 'Dalabyada firfircoon', pastOrders: 'Dalabyada hore',
  trackOrder: 'Raadi dalabka', status: 'Xaaladda', driver: 'Darawaalka',
  profile: 'Astaamaha', savedAddresses: 'Cinwaannada la keydiyay',
  paymentMethods: 'Hababka lacag bixinta', language: 'Luqadda',
  notifications: 'Ogeysiisyada', help: 'Caawimo',
  privacy: 'Siyaasadda Qarsoodi-qaadashada', terms: 'Shuruudaha Adeega', logout: 'Ka bax',
  signUp: 'Isdiiwaangeli', login: 'Gal', phoneNumber: 'Lambarka taleefanka',
  email: 'Iimeylka', fullName: 'Magaca buuxa', password: 'Erayga sirta ah',
  becomePartner: 'Noqo la-hawlgale', earnWithOYA: 'Ku kasbadh OYA', driveAndDeliver: 'Wad oo keen',
  favorites: 'Kuwa la jecel yahay', restaurants: 'Maqaayada',
  noFavoriteRestaurants: 'Wali ma jiraan maqaayad la jecel yahay',
  noFavoriteServices: 'Wali ma jiraan adeeg la jecel yahay',
);

// ─── Translation lookup ─────────────────────────────────────────────────────
OyaTranslation getTranslation(OyaLanguage lang) {
  switch (lang) {
    case OyaLanguage.fr: return _fr;
    case OyaLanguage.ar: return _ar;
    case OyaLanguage.ha: return _ha;
    case OyaLanguage.sw: return _sw;
    case OyaLanguage.am: return _am;
    case OyaLanguage.yo: return _yo;
    case OyaLanguage.ig: return _ig;
    case OyaLanguage.zu: return _zu;
    case OyaLanguage.so: return _so;
    case OyaLanguage.en: return _en;
  }
}
