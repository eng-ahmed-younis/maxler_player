// Regional music discovery seeds, not a live chart or nationality database.
// All 249 ISO 3166-1 alpha-2 codes, plus the commonly used XK extension.
// Pure Dart: no Flutter or third-party dependencies.

/// A country or territory's immutable music discovery profile.
final class RegionalMusicProfile {
  final String countryCode;
  final String countryName;
  final List<String> keywords;
  final List<String> artists;

  const RegionalMusicProfile._({
    required this.countryCode,
    required this.countryName,
    required this.keywords,
    this.artists = const [],
  });
}

abstract final class RegionalMusicConfig {
  static const RegionalMusicProfile global = RegionalMusicProfile._(
    countryCode: 'ZZ',
    countryName: 'Global',
    keywords: ['Global Music', 'International Pop', 'Top Hits', 'Rock', 'Hip Hop', 'R&B'],
    artists: [],
  );

  static const Map<String, String> _aliases = {
    'UK': 'GB',
    'EL': 'GR',
  };

  /// For territories with no curated artists, use related music scenes.
  /// These are discovery suggestions, not claims of artist nationality.
  static const Map<String, String> _relatedRegions = {
    'BL': 'GP',
    'BQ': 'CW',
    'CC': 'MY',
    'CX': 'AU',
    'FK': 'GB',
    'IO': 'MU',
    'KI': 'FM',
    'MF': 'GP',
    'MP': 'GU',
    'NF': 'AU',
    'NR': 'FJ',
    'PM': 'FR',
    'PN': 'PF',
    'PW': 'FM',
    'SH': 'GB',
    'SJ': 'NO',
    'TK': 'WS',
    'TV': 'FJ',
    'WF': 'PF',
  };

  static const Map<String, RegionalMusicProfile> _profiles = {
    'AD': RegionalMusicProfile._(
      countryCode: 'AD',
      countryName: 'Andorra',
      keywords: ['Andorran Music', 'Catalan Pop'],
      artists: ['Marta Roure', 'Anonymous', 'Persefone'],
    ),
    'AE': RegionalMusicProfile._(
      countryCode: 'AE',
      countryName: 'United Arab Emirates',
      keywords: ['Emirati Music', 'Khaleeji', 'Arabic Pop', 'أغاني إماراتية'],
      artists: ['Hussain Al Jassmi', 'Ahlam', 'Eida Al Menhali'],
    ),
    'AF': RegionalMusicProfile._(
      countryCode: 'AF',
      countryName: 'Afghanistan',
      keywords: ['Afghan Music', 'Pashto Music', 'Dari Music'],
      artists: ['Ahmad Zahir', 'Farhad Darya', 'Aryana Sayeed'],
    ),
    'AG': RegionalMusicProfile._(
      countryCode: 'AG',
      countryName: 'Antigua and Barbuda',
      keywords: ['Antiguan Music', 'Soca', 'Calypso'],
      artists: ['King Short Shirt', 'Burning Flames', 'Claudette Peters'],
    ),
    'AI': RegionalMusicProfile._(
      countryCode: 'AI',
      countryName: 'Anguilla',
      keywords: ['Anguillan Music', 'Soca', 'Reggae'],
      artists: ['Bankie Banx', 'Omari Banks'],
    ),
    'AL': RegionalMusicProfile._(
      countryCode: 'AL',
      countryName: 'Albania',
      keywords: ['Albanian Music', 'Albanian Pop', 'Tallava'],
      artists: ['Elvana Gjata', 'Alban Skënderaj', 'Eugent Bushpepa'],
    ),
    'AM': RegionalMusicProfile._(
      countryCode: 'AM',
      countryName: 'Armenia',
      keywords: ['Armenian Music', 'Armenian Pop', 'Duduk'],
      artists: ['Sirusho', 'Aram MP3', 'Djivan Gasparyan'],
    ),
    'AO': RegionalMusicProfile._(
      countryCode: 'AO',
      countryName: 'Angola',
      keywords: ['Angolan Music', 'Kizomba', 'Kuduro', 'Semba'],
      artists: ['Bonga', 'Anselmo Ralph', 'Titica'],
    ),
    'AQ': RegionalMusicProfile._(
      countryCode: 'AQ',
      countryName: 'Antarctica',
      keywords: ['International Music'],
      artists: [],
    ),
    'AR': RegionalMusicProfile._(
      countryCode: 'AR',
      countryName: 'Argentina',
      keywords: ['Argentine Music', 'Tango', 'Rock Nacional', 'Cumbia Argentina'],
      artists: ['Gustavo Cerati', 'Mercedes Sosa', 'Bizarrap', 'Duki'],
    ),
    'AS': RegionalMusicProfile._(
      countryCode: 'AS',
      countryName: 'American Samoa',
      keywords: ['Samoan Music', 'Pacific Island Reggae'],
      artists: ['Fiji', 'J Boog'],
    ),
    'AT': RegionalMusicProfile._(
      countryCode: 'AT',
      countryName: 'Austria',
      keywords: ['Austrian Music', 'Austropop', 'Classical Music'],
      artists: ['Falco', 'Christina Stürmer', 'Parov Stelar'],
    ),
    'AU': RegionalMusicProfile._(
      countryCode: 'AU',
      countryName: 'Australia',
      keywords: ['Australian Music', 'Australian Pop', 'Indie Rock'],
      artists: ['Sia', 'Kylie Minogue', 'Tame Impala', 'AC/DC'],
    ),
    'AW': RegionalMusicProfile._(
      countryCode: 'AW',
      countryName: 'Aruba',
      keywords: ['Aruban Music', 'Tumba', 'Caribbean Music'],
      artists: ['Juan Chabaya Lampe', 'Jeon'],
    ),
    'AX': RegionalMusicProfile._(
      countryCode: 'AX',
      countryName: 'Åland Islands',
      keywords: ['Åland Islands Music', 'Swedish Folk'],
      artists: ['Humpsvakar'],
    ),
    'AZ': RegionalMusicProfile._(
      countryCode: 'AZ',
      countryName: 'Azerbaijan',
      keywords: ['Azerbaijani Music', 'Mugham', 'Azeri Pop'],
      artists: ['Alim Qasimov', 'Aygün Kazımova', 'Röya'],
    ),
    'BA': RegionalMusicProfile._(
      countryCode: 'BA',
      countryName: 'Bosnia and Herzegovina',
      keywords: ['Bosnian Music', 'Sevdalinka', 'Balkan Pop'],
      artists: ['Dino Merlin', 'Amira Medunjanin', 'Dubioza Kolektiv'],
    ),
    'BB': RegionalMusicProfile._(
      countryCode: 'BB',
      countryName: 'Barbados',
      keywords: ['Barbadian Music', 'Soca', 'Calypso'],
      artists: ['Rihanna', 'Alison Hinds', 'Rupee'],
    ),
    'BD': RegionalMusicProfile._(
      countryCode: 'BD',
      countryName: 'Bangladesh',
      keywords: ['Bangladeshi Music', 'Bangla Songs', 'বাংলা গান'],
      artists: ['Ayub Bachchu', 'James', 'Habib Wahid', 'Runa Laila'],
    ),
    'BE': RegionalMusicProfile._(
      countryCode: 'BE',
      countryName: 'Belgium',
      keywords: ['Belgian Music', 'Belgian Pop', 'Electronic Music'],
      artists: ['Stromae', 'Angèle', 'Lost Frequencies', 'Jacques Brel'],
    ),
    'BF': RegionalMusicProfile._(
      countryCode: 'BF',
      countryName: 'Burkina Faso',
      keywords: ['Burkinabè Music', 'West African Music', 'Afropop'],
      artists: ['Victor Démé', 'Smarty', 'Floby'],
    ),
    'BG': RegionalMusicProfile._(
      countryCode: 'BG',
      countryName: 'Bulgaria',
      keywords: ['Bulgarian Music', 'Chalga', 'Bulgarian Folk'],
      artists: ['Azis', 'Lili Ivanova', 'Grafa'],
    ),
    'BH': RegionalMusicProfile._(
      countryCode: 'BH',
      countryName: 'Bahrain',
      keywords: ['Bahraini Music', 'Khaleeji', 'Sawt', 'أغاني بحرينية'],
      artists: ['Khalid Al Shaikh', 'Ahmed Al Jumairi', 'Hind'],
    ),
    'BI': RegionalMusicProfile._(
      countryCode: 'BI',
      countryName: 'Burundi',
      keywords: ['Burundian Music', 'Burundi Drumming', 'Afropop'],
      artists: ['Khadja Nin', 'Kidum', 'Big Fizzo'],
    ),
    'BJ': RegionalMusicProfile._(
      countryCode: 'BJ',
      countryName: 'Benin',
      keywords: ['Beninese Music', 'Afrobeat', 'Beninese Pop'],
      artists: ['Angélique Kidjo', 'Gnonnas Pedro', 'Orchestre Poly-Rythmo de Cotonou'],
    ),
    'BL': RegionalMusicProfile._(
      countryCode: 'BL',
      countryName: 'Saint Barthélemy',
      keywords: ['Saint Barthélemy Music', 'French Caribbean Music'],
      artists: [],
    ),
    'BM': RegionalMusicProfile._(
      countryCode: 'BM',
      countryName: 'Bermuda',
      keywords: ['Bermudian Music', 'Gombey', 'Reggae'],
      artists: ['Collie Buddz', 'Heather Nova', 'Mishka'],
    ),
    'BN': RegionalMusicProfile._(
      countryCode: 'BN',
      countryName: 'Brunei',
      keywords: ['Bruneian Music', 'Malay Pop'],
      artists: ['Aziz Harun', 'Fakhrul Razi'],
    ),
    'BO': RegionalMusicProfile._(
      countryCode: 'BO',
      countryName: 'Bolivia',
      keywords: ['Bolivian Music', 'Andean Music', 'Bolivian Folklore'],
      artists: ['Los Kjarkas', 'Luzmila Carpio', 'Savia Andina'],
    ),
    'BQ': RegionalMusicProfile._(
      countryCode: 'BQ',
      countryName: 'Bonaire, Sint Eustatius and Saba',
      keywords: ['Dutch Caribbean Music', 'Tumba', 'Bonaire Music'],
      artists: [],
    ),
    'BR': RegionalMusicProfile._(
      countryCode: 'BR',
      countryName: 'Brazil',
      keywords: ['Brazilian Music', 'Samba', 'Bossa Nova', 'Funk Brasileiro', 'MPB', 'Sertanejo'],
      artists: ['Anitta', 'Caetano Veloso', 'Gilberto Gil', 'Marília Mendonça', 'Jorge Ben Jor'],
    ),
    'BS': RegionalMusicProfile._(
      countryCode: 'BS',
      countryName: 'Bahamas',
      keywords: ['Bahamian Music', 'Junkanoo', 'Rake and Scrape'],
      artists: ['Baha Men', 'Exuma', 'Ronnie Butler'],
    ),
    'BT': RegionalMusicProfile._(
      countryCode: 'BT',
      countryName: 'Bhutan',
      keywords: ['Bhutanese Music', 'Zhungdra', 'Boedra'],
      artists: ['Tandin Bidha', 'Ugyen Panday'],
    ),
    'BV': RegionalMusicProfile._(
      countryCode: 'BV',
      countryName: 'Bouvet Island',
      keywords: ['International Music'],
      artists: [],
    ),
    'BW': RegionalMusicProfile._(
      countryCode: 'BW',
      countryName: 'Botswana',
      keywords: ['Botswana Music', 'Setswana Music', 'Afropop'],
      artists: ['Vee Mampeezy', 'Mpho Sebina', 'Matsieng'],
    ),
    'BY': RegionalMusicProfile._(
      countryCode: 'BY',
      countryName: 'Belarus',
      keywords: ['Belarusian Music', 'Belarusian Rock', 'Беларуская музыка'],
      artists: ['N.R.M.', 'Molchat Doma', 'Naviband'],
    ),
    'BZ': RegionalMusicProfile._(
      countryCode: 'BZ',
      countryName: 'Belize',
      keywords: ['Belizean Music', 'Punta Rock', 'Garifuna Music'],
      artists: ['Andy Palacio', 'Pen Cayetano', 'The Garifuna Collective'],
    ),
    'CA': RegionalMusicProfile._(
      countryCode: 'CA',
      countryName: 'Canada',
      keywords: ['Canadian Music', 'Canadian Pop', 'Québécois Music', 'Indie Pop'],
      artists: ['Drake', 'The Weeknd', 'Céline Dion', 'Justin Bieber', 'Leonard Cohen'],
    ),
    'CC': RegionalMusicProfile._(
      countryCode: 'CC',
      countryName: 'Cocos (Keeling) Islands',
      keywords: ['Cocos Malay Music', 'Malay Traditional Music'],
      artists: [],
    ),
    'CD': RegionalMusicProfile._(
      countryCode: 'CD',
      countryName: 'DR Congo',
      keywords: ['Congolese Music', 'Soukous', 'Ndombolo', 'Rumba Congolaise'],
      artists: ['Fally Ipupa', 'Koffi Olomide', 'Papa Wemba', 'Franco'],
    ),
    'CF': RegionalMusicProfile._(
      countryCode: 'CF',
      countryName: 'Central African Republic',
      keywords: ['Central African Music', 'Central African Rumba'],
      artists: ['Bibi Tanga', 'Idylle Mamba', 'Zokela'],
    ),
    'CG': RegionalMusicProfile._(
      countryCode: 'CG',
      countryName: 'Republic of the Congo',
      keywords: ['Congolese Music', 'Congolese Rumba', 'Soukous'],
      artists: ['Extra Musica', 'Roga Roga', 'Les Bantous de la Capitale'],
    ),
    'CH': RegionalMusicProfile._(
      countryCode: 'CH',
      countryName: 'Switzerland',
      keywords: ['Swiss Music', 'Swiss Pop', 'Swiss German Music'],
      artists: ['DJ BoBo', 'Stephan Eicher', 'Sophie Hunger'],
    ),
    'CI': RegionalMusicProfile._(
      countryCode: 'CI',
      countryName: 'Côte d’Ivoire',
      keywords: ['Ivorian Music', 'Coupé-Décalé', 'Zouglou'],
      artists: ['Magic System', 'Alpha Blondy', 'DJ Arafat', 'Didi B'],
    ),
    'CK': RegionalMusicProfile._(
      countryCode: 'CK',
      countryName: 'Cook Islands',
      keywords: ['Cook Islands Music', 'Polynesian Music'],
      artists: ['Annie Crummer', 'Te Vaka'],
    ),
    'CL': RegionalMusicProfile._(
      countryCode: 'CL',
      countryName: 'Chile',
      keywords: ['Chilean Music', 'Nueva Canción', 'Chilean Pop'],
      artists: ['Mon Laferte', 'Víctor Jara', 'Los Prisioneros', 'Los Bunkers'],
    ),
    'CM': RegionalMusicProfile._(
      countryCode: 'CM',
      countryName: 'Cameroon',
      keywords: ['Cameroonian Music', 'Makossa', 'Bikutsi'],
      artists: ['Manu Dibango', 'Petit-Pays', 'Charlotte Dipanda', 'Richard Bona'],
    ),
    'CN': RegionalMusicProfile._(
      countryCode: 'CN',
      countryName: 'China',
      keywords: ['Chinese Music', 'Mandopop', 'C-Pop', '华语音乐', '中国流行音乐'],
      artists: ['Faye Wong', 'G.E.M.', 'Li Ronghao', 'Zhou Shen', 'Eason Chan'],
    ),
    'CO': RegionalMusicProfile._(
      countryCode: 'CO',
      countryName: 'Colombia',
      keywords: ['Colombian Music', 'Cumbia', 'Vallenato', 'Reggaeton'],
      artists: ['Shakira', 'Karol G', 'J Balvin', 'Carlos Vives', 'Juanes'],
    ),
    'CR': RegionalMusicProfile._(
      countryCode: 'CR',
      countryName: 'Costa Rica',
      keywords: ['Costa Rican Music', 'Costa Rican Rock', 'Latin Pop'],
      artists: ['Debi Nova', 'Malpaís', 'Gandhi'],
    ),
    'CU': RegionalMusicProfile._(
      countryCode: 'CU',
      countryName: 'Cuba',
      keywords: ['Cuban Music', 'Son Cubano', 'Salsa', 'Timba'],
      artists: ['Celia Cruz', 'Buena Vista Social Club', 'Silvio Rodríguez', 'Omara Portuondo'],
    ),
    'CV': RegionalMusicProfile._(
      countryCode: 'CV',
      countryName: 'Cabo Verde',
      keywords: ['Cape Verdean Music', 'Morna', 'Coladeira', 'Funaná'],
      artists: ['Cesária Évora', 'Mayra Andrade', 'Tito Paris'],
    ),
    'CW': RegionalMusicProfile._(
      countryCode: 'CW',
      countryName: 'Curaçao',
      keywords: ['Curaçao Music', 'Tumba', 'Antillean Music'],
      artists: ['Izaline Calister', 'Doble R', 'Randal Corsen'],
    ),
    'CX': RegionalMusicProfile._(
      countryCode: 'CX',
      countryName: 'Christmas Island',
      keywords: ['Christmas Island Music', 'Malay Music', 'Chinese Music'],
      artists: [],
    ),
    'CY': RegionalMusicProfile._(
      countryCode: 'CY',
      countryName: 'Cyprus',
      keywords: ['Cypriot Music', 'Greek Cypriot Music', 'Turkish Cypriot Music'],
      artists: ['Anna Vissi', 'Michalis Hatzigiannis'],
    ),
    'CZ': RegionalMusicProfile._(
      countryCode: 'CZ',
      countryName: 'Czechia',
      keywords: ['Czech Music', 'Czech Pop', 'Česká hudba'],
      artists: ['Karel Gott', 'Lucie', 'Ewa Farna', 'Marek Ztracený'],
    ),
    'DE': RegionalMusicProfile._(
      countryCode: 'DE',
      countryName: 'Germany',
      keywords: ['German Music', 'Deutschrap', 'Schlager', 'German Pop'],
      artists: ['Rammstein', 'Apache 207', 'Helene Fischer', 'Nena', 'Kraftwerk'],
    ),
    'DJ': RegionalMusicProfile._(
      countryCode: 'DJ',
      countryName: 'Djibouti',
      keywords: ['Djiboutian Music', 'Somali Music', 'Afar Music'],
      artists: ['Nima Djama', 'Aïdarous', 'Dinkara'],
    ),
    'DK': RegionalMusicProfile._(
      countryCode: 'DK',
      countryName: 'Denmark',
      keywords: ['Danish Music', 'Danish Pop', 'Danish Rock'],
      artists: ['MØ', 'Lukas Graham', 'Aqua', 'Volbeat'],
    ),
    'DM': RegionalMusicProfile._(
      countryCode: 'DM',
      countryName: 'Dominica',
      keywords: ['Dominican Music', 'Bouyon', 'Cadence-lypso'],
      artists: ['WCK', 'Exile One', 'Ophelia Marie'],
    ),
    'DO': RegionalMusicProfile._(
      countryCode: 'DO',
      countryName: 'Dominican Republic',
      keywords: ['Dominican Republic Music', 'Bachata', 'Merengue', 'Dembow'],
      artists: ['Juan Luis Guerra', 'Romeo Santos', 'Aventura', 'El Alfa'],
    ),
    'DZ': RegionalMusicProfile._(
      countryCode: 'DZ',
      countryName: 'Algeria',
      keywords: ['Algerian Music', 'Raï', 'Chaabi', 'Algerian Rap', 'أغاني جزائرية'],
      artists: ['Khaled', 'Cheb Mami', 'Soolking', 'Souad Massi', 'Warda Al-Jazairia'],
    ),
    'EC': RegionalMusicProfile._(
      countryCode: 'EC',
      countryName: 'Ecuador',
      keywords: ['Ecuadorian Music', 'Pasillo', 'Ecuadorian Pop'],
      artists: ['Julio Jaramillo', 'Juan Fernando Velasco', 'Mirella Cesa'],
    ),
    'EE': RegionalMusicProfile._(
      countryCode: 'EE',
      countryName: 'Estonia',
      keywords: ['Estonian Music', 'Estonian Pop', 'Eesti muusika'],
      artists: ['Kerli', 'NOËP', 'Trad.Attack!'],
    ),
    'EG': RegionalMusicProfile._(
      countryCode: 'EG',
      countryName: 'Egypt',
      keywords: ['Egyptian Music', 'Egyptian Rap', 'Mahraganat', 'Shaabi', 'Arabic Pop', 'Egyptian Classics', 'أغاني مصرية', 'مهرجانات', 'راب مصري'],
      artists: ['Amr Diab', 'Tamer Hosny', 'Sherine', 'Mohamed Mounir', 'Angham', 'Umm Kulthum', 'Abdel Halim Hafez', 'Wegz', 'Marwan Pablo', 'Abyusif', 'Ahmed Saad', 'Cairokee', 'Hamaki', 'Ruby'],
    ),
    'EH': RegionalMusicProfile._(
      countryCode: 'EH',
      countryName: 'Western Sahara',
      keywords: ['Sahrawi Music', 'Haul', 'Saharan Music'],
      artists: ['Aziza Brahim', 'Mariem Hassan', 'El Wali'],
    ),
    'ER': RegionalMusicProfile._(
      countryCode: 'ER',
      countryName: 'Eritrea',
      keywords: ['Eritrean Music', 'Tigrinya Music'],
      artists: ['Bereket Mengisteab', 'Helen Meles', 'Tsehaytu Beraki'],
    ),
    'ES': RegionalMusicProfile._(
      countryCode: 'ES',
      countryName: 'Spain',
      keywords: ['Spanish Music', 'Flamenco', 'Spanish Pop', 'Spanish Rap'],
      artists: ['Rosalía', 'Alejandro Sanz', 'Paco de Lucía', 'C. Tangana', 'Enrique Iglesias'],
    ),
    'ET': RegionalMusicProfile._(
      countryCode: 'ET',
      countryName: 'Ethiopia',
      keywords: ['Ethiopian Music', 'Ethio Jazz', 'Amharic Music'],
      artists: ['Aster Aweke', 'Teddy Afro', 'Mulatu Astatke', 'Mahmoud Ahmed'],
    ),
    'FI': RegionalMusicProfile._(
      countryCode: 'FI',
      countryName: 'Finland',
      keywords: ['Finnish Music', 'Suomipop', 'Finnish Metal'],
      artists: ['Nightwish', 'HIM', 'Käärijä', 'The Rasmus'],
    ),
    'FJ': RegionalMusicProfile._(
      countryCode: 'FJ',
      countryName: 'Fiji',
      keywords: ['Fijian Music', 'Pacific Reggae', 'Fijian Gospel'],
      artists: ['Fiji', 'Laisa Vulakoro', 'Black Rose'],
    ),
    'FK': RegionalMusicProfile._(
      countryCode: 'FK',
      countryName: 'Falkland Islands (Malvinas)',
      keywords: ['Falkland Islands Music', 'South Atlantic Folk'],
      artists: [],
    ),
    'FM': RegionalMusicProfile._(
      countryCode: 'FM',
      countryName: 'Micronesia',
      keywords: ['Micronesian Music', 'Pacific Island Music'],
      artists: ['Ozeky'],
    ),
    'FO': RegionalMusicProfile._(
      countryCode: 'FO',
      countryName: 'Faroe Islands',
      keywords: ['Faroese Music', 'Nordic Folk'],
      artists: ['Eivør', 'Teitur', 'Týr'],
    ),
    'FR': RegionalMusicProfile._(
      countryCode: 'FR',
      countryName: 'France',
      keywords: ['French Music', 'French Pop', 'French Rap', 'Chanson Française'],
      artists: ['Édith Piaf', 'Daft Punk', 'Aya Nakamura', 'Jul', 'Gims', 'Orelsan'],
    ),
    'GA': RegionalMusicProfile._(
      countryCode: 'GA',
      countryName: 'Gabon',
      keywords: ['Gabonese Music', 'Afropop', 'Gabonese Rap'],
      artists: ['Pierre Akendengué', 'Patience Dabany', 'Shan\'L'],
    ),
    'GB': RegionalMusicProfile._(
      countryCode: 'GB',
      countryName: 'United Kingdom',
      keywords: ['British Music', 'UK Pop', 'British Rock', 'Grime', 'UK Drill'],
      artists: ['Adele', 'Ed Sheeran', 'The Beatles', 'Queen', 'Dua Lipa', 'Stormzy'],
    ),
    'GD': RegionalMusicProfile._(
      countryCode: 'GD',
      countryName: 'Grenada',
      keywords: ['Grenadian Music', 'Soca', 'Calypso'],
      artists: ['Mighty Sparrow', 'Mr Killa', 'Tallpree'],
    ),
    'GE': RegionalMusicProfile._(
      countryCode: 'GE',
      countryName: 'Georgia',
      keywords: ['Georgian Music', 'Georgian Polyphony', 'ქართული მუსიკა'],
      artists: ['Nino Katamadze', 'Katie Melua', 'Mgzavrebi'],
    ),
    'GF': RegionalMusicProfile._(
      countryCode: 'GF',
      countryName: 'French Guiana',
      keywords: ['French Guianese Music', 'Kasékò', 'Zouk'],
      artists: ['Chris Combette', 'Fanny J', 'Les Mécènes'],
    ),
    'GG': RegionalMusicProfile._(
      countryCode: 'GG',
      countryName: 'Guernsey',
      keywords: ['Guernsey Music', 'Channel Islands Folk'],
      artists: ['Mura Masa'],
    ),
    'GH': RegionalMusicProfile._(
      countryCode: 'GH',
      countryName: 'Ghana',
      keywords: ['Ghanaian Music', 'Highlife', 'Hiplife', 'Afrobeats'],
      artists: ['Sarkodie', 'Stonebwoy', 'Shatta Wale', 'Amaarae', 'Black Sherif'],
    ),
    'GI': RegionalMusicProfile._(
      countryCode: 'GI',
      countryName: 'Gibraltar',
      keywords: ['Gibraltar Music', 'Gibraltarian Rock'],
      artists: ['Breed 77', 'Albert Hammond'],
    ),
    'GL': RegionalMusicProfile._(
      countryCode: 'GL',
      countryName: 'Greenland',
      keywords: ['Greenlandic Music', 'Kalaallit Music'],
      artists: ['Nanook', 'Rasmus Lyberth', 'Sume'],
    ),
    'GM': RegionalMusicProfile._(
      countryCode: 'GM',
      countryName: 'Gambia',
      keywords: ['Gambian Music', 'Kora', 'Afropop'],
      artists: ['Sona Jobarteh', 'Jaliba Kuyateh', 'Jizzle'],
    ),
    'GN': RegionalMusicProfile._(
      countryCode: 'GN',
      countryName: 'Guinea',
      keywords: ['Guinean Music', 'Mande Music', 'Guinean Pop'],
      artists: ['Mory Kanté', 'Bembeya Jazz National', 'Sékouba Bambino'],
    ),
    'GP': RegionalMusicProfile._(
      countryCode: 'GP',
      countryName: 'Guadeloupe',
      keywords: ['Guadeloupean Music', 'Zouk', 'Gwo Ka'],
      artists: ['Kassav\'', 'Admiral T', 'Jacques Schwarz-Bart'],
    ),
    'GQ': RegionalMusicProfile._(
      countryCode: 'GQ',
      countryName: 'Equatorial Guinea',
      keywords: ['Equatoguinean Music', 'Afropop'],
      artists: ['Hijas del Sol', 'Anfibio'],
    ),
    'GR': RegionalMusicProfile._(
      countryCode: 'GR',
      countryName: 'Greece',
      keywords: ['Greek Music', 'Laïko', 'Greek Pop', 'Ελληνική μουσική'],
      artists: ['Anna Vissi', 'Sakis Rouvas', 'Haris Alexiou', 'Marinella'],
    ),
    'GS': RegionalMusicProfile._(
      countryCode: 'GS',
      countryName: 'South Georgia and the South Sandwich Islands',
      keywords: ['International Music'],
      artists: [],
    ),
    'GT': RegionalMusicProfile._(
      countryCode: 'GT',
      countryName: 'Guatemala',
      keywords: ['Guatemalan Music', 'Marimba', 'Latin Pop'],
      artists: ['Ricardo Arjona', 'Gaby Moreno', 'Alux Nahual'],
    ),
    'GU': RegionalMusicProfile._(
      countryCode: 'GU',
      countryName: 'Guam',
      keywords: ['Guamanian Music', 'Chamorro Music', 'Island Reggae'],
      artists: ['Pia Mia', 'Johnny Sablan', 'JD Crutch'],
    ),
    'GW': RegionalMusicProfile._(
      countryCode: 'GW',
      countryName: 'Guinea-Bissau',
      keywords: ['Guinea-Bissau Music', 'Gumbe'],
      artists: ['Super Mama Djombo', 'Manecas Costa', 'Justino Delgado'],
    ),
    'GY': RegionalMusicProfile._(
      countryCode: 'GY',
      countryName: 'Guyana',
      keywords: ['Guyanese Music', 'Chutney', 'Soca'],
      artists: ['Eddy Grant', 'Dave Martins', 'Natural Black'],
    ),
    'HK': RegionalMusicProfile._(
      countryCode: 'HK',
      countryName: 'Hong Kong',
      keywords: ['Hong Kong Music', 'Cantopop', '粵語流行曲'],
      artists: ['Eason Chan', 'Leslie Cheung', 'Anita Mui', 'Beyond', 'Andy Lau'],
    ),
    'HM': RegionalMusicProfile._(
      countryCode: 'HM',
      countryName: 'Heard Island and McDonald Islands',
      keywords: ['International Music'],
      artists: [],
    ),
    'HN': RegionalMusicProfile._(
      countryCode: 'HN',
      countryName: 'Honduras',
      keywords: ['Honduran Music', 'Punta', 'Latin Music'],
      artists: ['Guillermo Anderson', 'Banda Blanca', 'Aurelio Martínez'],
    ),
    'HR': RegionalMusicProfile._(
      countryCode: 'HR',
      countryName: 'Croatia',
      keywords: ['Croatian Music', 'Croatian Pop', 'Klapa'],
      artists: ['Oliver Dragojević', 'Severina', 'Gibonni', '2Cellos'],
    ),
    'HT': RegionalMusicProfile._(
      countryCode: 'HT',
      countryName: 'Haiti',
      keywords: ['Haitian Music', 'Kompa', 'Rara', 'Haitian Rap'],
      artists: ['Wyclef Jean', 'T-Vice', 'Carimi', 'Boukman Eksperyans'],
    ),
    'HU': RegionalMusicProfile._(
      countryCode: 'HU',
      countryName: 'Hungary',
      keywords: ['Hungarian Music', 'Magyar Pop', 'Hungarian Folk'],
      artists: ['Azahriah', 'Omega', 'Halott Pénz', 'Zséda'],
    ),
    'ID': RegionalMusicProfile._(
      countryCode: 'ID',
      countryName: 'Indonesia',
      keywords: ['Indonesian Music', 'Dangdut', 'Indo Pop', 'Lagu Indonesia'],
      artists: ['NOAH', 'Raisa', 'Tulus', 'Niki', 'Rich Brian'],
    ),
    'IE': RegionalMusicProfile._(
      countryCode: 'IE',
      countryName: 'Ireland',
      keywords: ['Irish Music', 'Celtic Folk', 'Irish Rock'],
      artists: ['U2', 'Hozier', 'Enya', 'The Cranberries', 'Sinéad O\'Connor'],
    ),
    'IL': RegionalMusicProfile._(
      countryCode: 'IL',
      countryName: 'Israel',
      keywords: ['Israeli Music', 'Mizrahi Music', 'Hebrew Pop', 'מוזיקה ישראלית'],
      artists: ['Ofra Haza', 'Idan Raichel', 'Eden Hason', 'Noa Kirel'],
    ),
    'IM': RegionalMusicProfile._(
      countryCode: 'IM',
      countryName: 'Isle of Man',
      keywords: ['Manx Music', 'Manx Folk'],
      artists: ['The Bee Gees', 'Barrule', 'Davy Knowles'],
    ),
    'IN': RegionalMusicProfile._(
      countryCode: 'IN',
      countryName: 'India',
      keywords: ['Indian Music', 'Bollywood', 'Hindi Music', 'Punjabi Music', 'Tamil Music', 'Telugu Music', 'हिंदी गाने'],
      artists: ['Arijit Singh', 'A. R. Rahman', 'Shreya Ghoshal', 'Lata Mangeshkar', 'Diljit Dosanjh', 'Badshah'],
    ),
    'IO': RegionalMusicProfile._(
      countryCode: 'IO',
      countryName: 'British Indian Ocean Territory',
      keywords: ['Chagossian Music', 'Sega'],
      artists: [],
    ),
    'IQ': RegionalMusicProfile._(
      countryCode: 'IQ',
      countryName: 'Iraq',
      keywords: ['Iraqi Music', 'Iraqi Maqam', 'Arabic Pop', 'أغاني عراقية'],
      artists: ['Kadim Al Sahir', 'Saif Nabeel', 'Hatem Al Iraqi', 'Rahma Riad', 'Majid Al Mohandis'],
    ),
    'IR': RegionalMusicProfile._(
      countryCode: 'IR',
      countryName: 'Iran',
      keywords: ['Iranian Music', 'Persian Pop', 'Persian Classical', 'موسیقی ایرانی'],
      artists: ['Googoosh', 'Mohammad-Reza Shajarian', 'Ebi', 'Hayedeh', 'Mohsen Chavoshi'],
    ),
    'IS': RegionalMusicProfile._(
      countryCode: 'IS',
      countryName: 'Iceland',
      keywords: ['Icelandic Music', 'Icelandic Indie', 'Nordic Music'],
      artists: ['Björk', 'Sigur Rós', 'Of Monsters and Men', 'Laufey'],
    ),
    'IT': RegionalMusicProfile._(
      countryCode: 'IT',
      countryName: 'Italy',
      keywords: ['Italian Music', 'Italian Pop', 'Italian Rap', 'Musica Italiana'],
      artists: ['Måneskin', 'Laura Pausini', 'Eros Ramazzotti', 'Andrea Bocelli', 'Sfera Ebbasta'],
    ),
    'JE': RegionalMusicProfile._(
      countryCode: 'JE',
      countryName: 'Jersey',
      keywords: ['Jersey Music', 'Channel Islands Music'],
      artists: ['Nerina Pallot'],
    ),
    'JM': RegionalMusicProfile._(
      countryCode: 'JM',
      countryName: 'Jamaica',
      keywords: ['Jamaican Music', 'Reggae', 'Dancehall', 'Ska'],
      artists: ['Bob Marley', 'Sean Paul', 'Shaggy', 'Spice', 'Vybz Kartel', 'Koffee'],
    ),
    'JO': RegionalMusicProfile._(
      countryCode: 'JO',
      countryName: 'Jordan',
      keywords: ['Jordanian Music', 'Arabic Pop', 'Jordanian Indie', 'أغاني أردنية'],
      artists: ['Omar Al-Abdallat', 'Aziz Maraka', 'Autostrad', 'Issam Alnajjar'],
    ),
    'JP': RegionalMusicProfile._(
      countryCode: 'JP',
      countryName: 'Japan',
      keywords: ['Japanese Music', 'J-Pop', 'J-Rock', 'Anime Music', 'シティポップ', '邦楽'],
      artists: ['YOASOBI', 'Kenshi Yonezu', 'Ado', 'Utada Hikaru', 'ONE OK ROCK'],
    ),
    'KE': RegionalMusicProfile._(
      countryCode: 'KE',
      countryName: 'Kenya',
      keywords: ['Kenyan Music', 'Gengetone', 'Benga', 'Afropop'],
      artists: ['Sauti Sol', 'Nyashinski', 'Bien', 'Khaligraph Jones'],
    ),
    'KG': RegionalMusicProfile._(
      countryCode: 'KG',
      countryName: 'Kyrgyzstan',
      keywords: ['Kyrgyz Music', 'Kyrgyz Pop', 'Komuz'],
      artists: ['Mirbek Atabekov', 'Gulnur Satylganova', 'Omar'],
    ),
    'KH': RegionalMusicProfile._(
      countryCode: 'KH',
      countryName: 'Cambodia',
      keywords: ['Cambodian Music', 'Khmer Pop', 'Khmer Rock'],
      artists: ['Sinn Sisamouth', 'Ros Serey Sothea', 'VannDa'],
    ),
    'KI': RegionalMusicProfile._(
      countryCode: 'KI',
      countryName: 'Kiribati',
      keywords: ['Kiribati Music', 'Micronesian Music'],
      artists: [],
    ),
    'KM': RegionalMusicProfile._(
      countryCode: 'KM',
      countryName: 'Comoros',
      keywords: ['Comorian Music', 'Twarab', 'Indian Ocean Music'],
      artists: ['Nawal', 'Maalesh', 'Chebli'],
    ),
    'KN': RegionalMusicProfile._(
      countryCode: 'KN',
      countryName: 'Saint Kitts and Nevis',
      keywords: ['Kittitian and Nevisian Music', 'Soca', 'Calypso'],
      artists: ['Small Axe Band', 'Nu Vybes Band', 'King Ellie Matt'],
    ),
    'KP': RegionalMusicProfile._(
      countryCode: 'KP',
      countryName: 'North Korea',
      keywords: ['North Korean Music', 'Korean Traditional Music'],
      artists: ['Moranbong Band', 'Pochonbo Electronic Ensemble'],
    ),
    'KR': RegionalMusicProfile._(
      countryCode: 'KR',
      countryName: 'South Korea',
      keywords: ['Korean Music', 'K-Pop', 'K-Hip Hop', '케이팝', '한국 음악'],
      artists: ['BTS', 'BLACKPINK', 'IU', 'Stray Kids', 'TWICE', 'SEVENTEEN'],
    ),
    'KW': RegionalMusicProfile._(
      countryCode: 'KW',
      countryName: 'Kuwait',
      keywords: ['Kuwaiti Music', 'Khaleeji', 'Sawt', 'أغاني كويتية'],
      artists: ['Nabeel Shuail', 'Abdullah Al Ruwaished', 'Nawal El Kuwaitia', 'Bashar Al Shatti'],
    ),
    'KY': RegionalMusicProfile._(
      countryCode: 'KY',
      countryName: 'Cayman Islands',
      keywords: ['Caymanian Music', 'Caribbean Music'],
      artists: ['Swanky Kitchen Band', 'Barefoot Man'],
    ),
    'KZ': RegionalMusicProfile._(
      countryCode: 'KZ',
      countryName: 'Kazakhstan',
      keywords: ['Kazakh Music', 'Q-Pop', 'Қазақша әндер'],
      artists: ['Dimash Qudaibergen', 'Ninety One', 'Moldanazar', 'Scriptonite'],
    ),
    'LA': RegionalMusicProfile._(
      countryCode: 'LA',
      countryName: 'Laos',
      keywords: ['Lao Music', 'Lao Pop', 'Lam Lao'],
      artists: ['Alexandra Bounxouei', 'Cells', 'Aluna'],
    ),
    'LB': RegionalMusicProfile._(
      countryCode: 'LB',
      countryName: 'Lebanon',
      keywords: ['Lebanese Music', 'Arabic Pop', 'Levantine Music', 'أغاني لبنانية'],
      artists: ['Fairuz', 'Nancy Ajram', 'Elissa', 'Wael Kfoury', 'Najwa Karam', 'Ragheb Alama', 'Mashrou\' Leila'],
    ),
    'LC': RegionalMusicProfile._(
      countryCode: 'LC',
      countryName: 'Saint Lucia',
      keywords: ['Saint Lucian Music', 'Dennery Segment', 'Soca'],
      artists: ['Teddyson John', 'Arthur Allain', 'Freezy'],
    ),
    'LI': RegionalMusicProfile._(
      countryCode: 'LI',
      countryName: 'Liechtenstein',
      keywords: ['Liechtenstein Music', 'Alpine Music'],
      artists: ['Elis', 'Black Sonic'],
    ),
    'LK': RegionalMusicProfile._(
      countryCode: 'LK',
      countryName: 'Sri Lanka',
      keywords: ['Sri Lankan Music', 'Sinhala Pop', 'Baila', 'Tamil Music'],
      artists: ['Bathiya and Santhush', 'Yohani', 'Clarence Wijewardena', 'Amaradeva'],
    ),
    'LR': RegionalMusicProfile._(
      countryCode: 'LR',
      countryName: 'Liberia',
      keywords: ['Liberian Music', 'Hipco', 'Afropop'],
      artists: ['Takun J', 'MC Caro', 'JZyNo'],
    ),
    'LS': RegionalMusicProfile._(
      countryCode: 'LS',
      countryName: 'Lesotho',
      keywords: ['Basotho Music', 'Famo', 'Sesotho Music'],
      artists: ['Sankomota', 'Ntate Stunna', 'Mantsa'],
    ),
    'LT': RegionalMusicProfile._(
      countryCode: 'LT',
      countryName: 'Lithuania',
      keywords: ['Lithuanian Music', 'Lithuanian Pop', 'Lietuviška muzika'],
      artists: ['Monika Liu', 'The Roop', 'Andrius Mamontovas'],
    ),
    'LU': RegionalMusicProfile._(
      countryCode: 'LU',
      countryName: 'Luxembourg',
      keywords: ['Luxembourgish Music', 'Luxembourg Pop'],
      artists: ['Serge Tonnar', 'Francis of Delirium'],
    ),
    'LV': RegionalMusicProfile._(
      countryCode: 'LV',
      countryName: 'Latvia',
      keywords: ['Latvian Music', 'Latvian Pop', 'Latviešu mūzika'],
      artists: ['Brainstorm', 'Dons', 'Aminata'],
    ),
    'LY': RegionalMusicProfile._(
      countryCode: 'LY',
      countryName: 'Libya',
      keywords: ['Libyan Music', 'Libyan Folk', 'Arabic Pop', 'أغاني ليبية'],
      artists: ['Ahmed Fakroun', 'Hamid El Shaeri', 'Mohamed Hassan'],
    ),
    'MA': RegionalMusicProfile._(
      countryCode: 'MA',
      countryName: 'Morocco',
      keywords: ['Moroccan Music', 'Chaabi', 'Gnawa', 'Moroccan Rap', 'أغاني مغربية'],
      artists: ['Saad Lamjarred', 'Manal', 'ElGrandeToto', 'Douzi', 'Nass El Ghiwane'],
    ),
    'MC': RegionalMusicProfile._(
      countryCode: 'MC',
      countryName: 'Monaco',
      keywords: ['Monegasque Music', 'French Pop'],
      artists: ['Léo Ferré'],
    ),
    'MD': RegionalMusicProfile._(
      countryCode: 'MD',
      countryName: 'Moldova',
      keywords: ['Moldovan Music', 'Moldovan Pop', 'Romanian Music'],
      artists: ['Zdob și Zdub', 'O-Zone', 'Dan Balan'],
    ),
    'ME': RegionalMusicProfile._(
      countryCode: 'ME',
      countryName: 'Montenegro',
      keywords: ['Montenegrin Music', 'Balkan Pop'],
      artists: ['Sergej Ćetković', 'Knez', 'Who See'],
    ),
    'MF': RegionalMusicProfile._(
      countryCode: 'MF',
      countryName: 'Saint Martin (French part)',
      keywords: ['Saint Martin Music', 'Soca', 'Zouk'],
      artists: [],
    ),
    'MG': RegionalMusicProfile._(
      countryCode: 'MG',
      countryName: 'Madagascar',
      keywords: ['Malagasy Music', 'Salegy', 'Malagasy Pop'],
      artists: ['Jaojoby', 'Rossy', 'D\'Gary'],
    ),
    'MH': RegionalMusicProfile._(
      countryCode: 'MH',
      countryName: 'Marshall Islands',
      keywords: ['Marshallese Music', 'Pacific Island Music'],
      artists: ['Jabubu'],
    ),
    'MK': RegionalMusicProfile._(
      countryCode: 'MK',
      countryName: 'North Macedonia',
      keywords: ['Macedonian Music', 'Macedonian Pop', 'Македонска музика'],
      artists: ['Toše Proeski', 'Karolina Gočeva', 'Kaliopi'],
    ),
    'ML': RegionalMusicProfile._(
      countryCode: 'ML',
      countryName: 'Mali',
      keywords: ['Malian Music', 'Mande Music', 'Desert Blues'],
      artists: ['Salif Keita', 'Ali Farka Touré', 'Oumou Sangaré', 'Amadou & Mariam'],
    ),
    'MM': RegionalMusicProfile._(
      countryCode: 'MM',
      countryName: 'Myanmar',
      keywords: ['Myanmar Music', 'Burmese Pop', 'မြန်မာသီချင်း'],
      artists: ['Sai Htee Saing', 'Lay Phyu', 'Phyu Phyu Kyaw Thein'],
    ),
    'MN': RegionalMusicProfile._(
      countryCode: 'MN',
      countryName: 'Mongolia',
      keywords: ['Mongolian Music', 'Mongolian Rock', 'Throat Singing'],
      artists: ['The HU', 'Hanggai', 'Altan Urag', 'Bold'],
    ),
    'MO': RegionalMusicProfile._(
      countryCode: 'MO',
      countryName: 'Macao',
      keywords: ['Macanese Music', 'Cantopop', 'Macau Pop'],
      artists: ['Soler', 'Germano Guilherme'],
    ),
    'MP': RegionalMusicProfile._(
      countryCode: 'MP',
      countryName: 'Northern Mariana Islands',
      keywords: ['Northern Mariana Islands Music', 'Chamorro Music', 'Carolinian Music'],
      artists: [],
    ),
    'MQ': RegionalMusicProfile._(
      countryCode: 'MQ',
      countryName: 'Martinique',
      keywords: ['Martinican Music', 'Zouk', 'Biguine'],
      artists: ['Kassav\'', 'Jocelyne Béroard', 'Malavoi', 'Kalash'],
    ),
    'MR': RegionalMusicProfile._(
      countryCode: 'MR',
      countryName: 'Mauritania',
      keywords: ['Mauritanian Music', 'Hassaniya Music', 'Moorish Music'],
      artists: ['Dimi Mint Abba', 'Noura Mint Seymali', 'Malouma'],
    ),
    'MS': RegionalMusicProfile._(
      countryCode: 'MS',
      countryName: 'Montserrat',
      keywords: ['Montserrat Music', 'Calypso', 'Soca'],
      artists: ['Arrow'],
    ),
    'MT': RegionalMusicProfile._(
      countryCode: 'MT',
      countryName: 'Malta',
      keywords: ['Maltese Music', 'Maltese Pop', 'Għana'],
      artists: ['Ira Losco', 'The Travellers', 'Destiny Chukunyere'],
    ),
    'MU': RegionalMusicProfile._(
      countryCode: 'MU',
      countryName: 'Mauritius',
      keywords: ['Mauritian Music', 'Sega', 'Seggae'],
      artists: ['Kaya', 'Cassiya', 'Linzy Bacbotte'],
    ),
    'MV': RegionalMusicProfile._(
      countryCode: 'MV',
      countryName: 'Maldives',
      keywords: ['Maldivian Music', 'Dhivehi Songs', 'Boduberu'],
      artists: ['Zero Degree Atoll', 'Unoosha', 'Fathimath Zoona'],
    ),
    'MW': RegionalMusicProfile._(
      countryCode: 'MW',
      countryName: 'Malawi',
      keywords: ['Malawian Music', 'Malawian Gospel', 'Afropop'],
      artists: ['Tay Grin', 'Lucius Banda', 'Lawi'],
    ),
    'MX': RegionalMusicProfile._(
      countryCode: 'MX',
      countryName: 'Mexico',
      keywords: ['Mexican Music', 'Regional Mexicano', 'Mariachi', 'Banda', 'Corridos'],
      artists: ['Peso Pluma', 'Juan Gabriel', 'Luis Miguel', 'Natalia Lafourcade', 'Vicente Fernández', 'Carin León'],
    ),
    'MY': RegionalMusicProfile._(
      countryCode: 'MY',
      countryName: 'Malaysia',
      keywords: ['Malaysian Music', 'Malay Pop', 'Lagu Melayu'],
      artists: ['Siti Nurhaliza', 'Yuna', 'Search', 'Faizal Tahir'],
    ),
    'MZ': RegionalMusicProfile._(
      countryCode: 'MZ',
      countryName: 'Mozambique',
      keywords: ['Mozambican Music', 'Marrabenta', 'Pandza'],
      artists: ['Wazimbo', 'Mingas', 'Mr Bow', 'Stewart Sukuma'],
    ),
    'NA': RegionalMusicProfile._(
      countryCode: 'NA',
      countryName: 'Namibia',
      keywords: ['Namibian Music', 'Namibian Kwaito', 'Afropop'],
      artists: ['The Dogg', 'Gazza', 'Elemotho'],
    ),
    'NC': RegionalMusicProfile._(
      countryCode: 'NC',
      countryName: 'New Caledonia',
      keywords: ['New Caledonian Music', 'Kaneka', 'Pacific Music'],
      artists: ['Gurejele', 'OK Ryos', 'Edou'],
    ),
    'NE': RegionalMusicProfile._(
      countryCode: 'NE',
      countryName: 'Niger',
      keywords: ['Nigerien Music', 'Tuareg Guitar', 'Desert Blues'],
      artists: ['Bombino', 'Mdou Moctar', 'Mamar Kassey'],
    ),
    'NF': RegionalMusicProfile._(
      countryCode: 'NF',
      countryName: 'Norfolk Island',
      keywords: ['Norfolk Island Music', 'Pitcairn Folk'],
      artists: [],
    ),
    'NG': RegionalMusicProfile._(
      countryCode: 'NG',
      countryName: 'Nigeria',
      keywords: ['Nigerian Music', 'Afrobeats', 'Afrobeat', 'Highlife', 'Nigerian Pop'],
      artists: ['Burna Boy', 'Wizkid', 'Davido', 'Tems', 'Rema', 'Fela Kuti', 'Ayra Starr'],
    ),
    'NI': RegionalMusicProfile._(
      countryCode: 'NI',
      countryName: 'Nicaragua',
      keywords: ['Nicaraguan Music', 'Nicaraguan Folk', 'Latin Pop'],
      artists: ['Carlos Mejía Godoy', 'Luis Enrique', 'La Cuneta Son Machín'],
    ),
    'NL': RegionalMusicProfile._(
      countryCode: 'NL',
      countryName: 'Netherlands',
      keywords: ['Dutch Music', 'Dutch Pop', 'Nederpop', 'EDM'],
      artists: ['Martin Garrix', 'Tiësto', 'Armin van Buuren', 'Anouk', 'Hardwell'],
    ),
    'NO': RegionalMusicProfile._(
      countryCode: 'NO',
      countryName: 'Norway',
      keywords: ['Norwegian Music', 'Norwegian Pop', 'Nordic Folk'],
      artists: ['AURORA', 'Kygo', 'a-ha', 'Alan Walker'],
    ),
    'NP': RegionalMusicProfile._(
      countryCode: 'NP',
      countryName: 'Nepal',
      keywords: ['Nepali Music', 'Nepali Pop', 'Dohori', 'नेपाली गीत'],
      artists: ['Nabin K Bhattarai', '1974 AD', 'Nepathya', 'Sushant KC'],
    ),
    'NR': RegionalMusicProfile._(
      countryCode: 'NR',
      countryName: 'Nauru',
      keywords: ['Nauruan Music', 'Pacific Island Music'],
      artists: [],
    ),
    'NU': RegionalMusicProfile._(
      countryCode: 'NU',
      countryName: 'Niue',
      keywords: ['Niuean Music', 'Polynesian Music'],
      artists: ['Che Fu'],
    ),
    'NZ': RegionalMusicProfile._(
      countryCode: 'NZ',
      countryName: 'New Zealand',
      keywords: ['New Zealand Music', 'Kiwi Pop', 'Māori Music'],
      artists: ['Lorde', 'Crowded House', 'BENEE', 'Six60', 'Fat Freddy\'s Drop'],
    ),
    'OM': RegionalMusicProfile._(
      countryCode: 'OM',
      countryName: 'Oman',
      keywords: ['Omani Music', 'Khaleeji', 'Omani Folk', 'أغاني عمانية'],
      artists: ['Salah Al Zadjali', 'Salim Rashid Suri'],
    ),
    'PA': RegionalMusicProfile._(
      countryCode: 'PA',
      countryName: 'Panama',
      keywords: ['Panamanian Music', 'Panamanian Reggae', 'Salsa'],
      artists: ['Rubén Blades', 'Sech', 'El General', 'Los Rabanes'],
    ),
    'PE': RegionalMusicProfile._(
      countryCode: 'PE',
      countryName: 'Peru',
      keywords: ['Peruvian Music', 'Chicha', 'Música Criolla', 'Andean Music'],
      artists: ['Chabuca Granda', 'Susana Baca', 'Grupo 5', 'Gian Marco'],
    ),
    'PF': RegionalMusicProfile._(
      countryCode: 'PF',
      countryName: 'French Polynesia',
      keywords: ['Tahitian Music', 'Polynesian Music'],
      artists: ['Bobby Holcomb', 'Angelo', 'Teiva LC'],
    ),
    'PG': RegionalMusicProfile._(
      countryCode: 'PG',
      countryName: 'Papua New Guinea',
      keywords: ['Papua New Guinean Music', 'Pacific Island Music'],
      artists: ['George Telek', 'Sanguma', 'O-Shen'],
    ),
    'PH': RegionalMusicProfile._(
      countryCode: 'PH',
      countryName: 'Philippines',
      keywords: ['Filipino Music', 'OPM', 'P-Pop', 'Pinoy Rock'],
      artists: ['SB19', 'BINI', 'Ben&Ben', 'Sarah Geronimo', 'Eraserheads'],
    ),
    'PK': RegionalMusicProfile._(
      countryCode: 'PK',
      countryName: 'Pakistan',
      keywords: ['Pakistani Music', 'Urdu Pop', 'Qawwali', 'پاکستانی موسیقی'],
      artists: ['Nusrat Fateh Ali Khan', 'Atif Aslam', 'Rahat Fateh Ali Khan', 'Abida Parveen', 'Ali Sethi'],
    ),
    'PL': RegionalMusicProfile._(
      countryCode: 'PL',
      countryName: 'Poland',
      keywords: ['Polish Music', 'Polish Rap', 'Polski Pop'],
      artists: ['Dawid Podsiadło', 'Sanah', 'Taco Hemingway', 'Doda'],
    ),
    'PM': RegionalMusicProfile._(
      countryCode: 'PM',
      countryName: 'Saint Pierre and Miquelon',
      keywords: ['Saint Pierre and Miquelon Music', 'French Folk'],
      artists: [],
    ),
    'PN': RegionalMusicProfile._(
      countryCode: 'PN',
      countryName: 'Pitcairn',
      keywords: ['Pitcairn Island Music', 'Polynesian Hymns'],
      artists: [],
    ),
    'PR': RegionalMusicProfile._(
      countryCode: 'PR',
      countryName: 'Puerto Rico',
      keywords: ['Puerto Rican Music', 'Reggaeton', 'Salsa', 'Latin Trap'],
      artists: ['Bad Bunny', 'Daddy Yankee', 'Ricky Martin', 'Ozuna', 'Marc Anthony', 'Residente'],
    ),
    'PS': RegionalMusicProfile._(
      countryCode: 'PS',
      countryName: 'Palestine',
      keywords: ['Palestinian Music', 'Palestinian Rap', 'Dabke', 'أغاني فلسطينية'],
      artists: ['Mohammed Assaf', 'DAM', 'Saint Levant', 'Le Trio Joubran', 'Reem Kelani'],
    ),
    'PT': RegionalMusicProfile._(
      countryCode: 'PT',
      countryName: 'Portugal',
      keywords: ['Portuguese Music', 'Fado', 'Portuguese Pop'],
      artists: ['Amália Rodrigues', 'Mariza', 'Dulce Pontes', 'Ana Moura', 'Salvador Sobral'],
    ),
    'PW': RegionalMusicProfile._(
      countryCode: 'PW',
      countryName: 'Palau',
      keywords: ['Palauan Music', 'Micronesian Music'],
      artists: [],
    ),
    'PY': RegionalMusicProfile._(
      countryCode: 'PY',
      countryName: 'Paraguay',
      keywords: ['Paraguayan Music', 'Guarania', 'Paraguayan Polka'],
      artists: ['Agustín Barrios', 'Luis Alberto del Paraná', 'Kchiporros'],
    ),
    'QA': RegionalMusicProfile._(
      countryCode: 'QA',
      countryName: 'Qatar',
      keywords: ['Qatari Music', 'Khaleeji', 'Arabic Pop', 'أغاني قطرية'],
      artists: ['Fahad Al Kubaisi', 'Ali Abdul Sattar', 'Dana Al Fardan'],
    ),
    'RE': RegionalMusicProfile._(
      countryCode: 'RE',
      countryName: 'Réunion',
      keywords: ['Réunion Music', 'Maloya', 'Sega'],
      artists: ['Danyèl Waro', 'Ziskakan', 'Lindigo'],
    ),
    'RO': RegionalMusicProfile._(
      countryCode: 'RO',
      countryName: 'Romania',
      keywords: ['Romanian Music', 'Manele', 'Romanian Pop'],
      artists: ['INNA', 'Alexandra Stan', 'Smiley', 'Delia'],
    ),
    'RS': RegionalMusicProfile._(
      countryCode: 'RS',
      countryName: 'Serbia',
      keywords: ['Serbian Music', 'Turbo Folk', 'Serbian Pop'],
      artists: ['Ceca', 'Željko Joksimović', 'Bajaga', 'Konstrakta'],
    ),
    'RU': RegionalMusicProfile._(
      countryCode: 'RU',
      countryName: 'Russia',
      keywords: ['Russian Music', 'Russian Pop', 'Russian Rap', 'Русская музыка'],
      artists: ['Alla Pugacheva', 'Kino', 'Miyagi & Andy Panda', 'Zemfira', 'Little Big'],
    ),
    'RW': RegionalMusicProfile._(
      countryCode: 'RW',
      countryName: 'Rwanda',
      keywords: ['Rwandan Music', 'Afropop', 'Kinyarwanda Music'],
      artists: ['The Ben', 'Meddy', 'Knowless', 'Bruce Melodie'],
    ),
    'SA': RegionalMusicProfile._(
      countryCode: 'SA',
      countryName: 'Saudi Arabia',
      keywords: ['Saudi Music', 'Khaleeji', 'Gulf Music', 'Saudi Rap', 'أغاني سعودية', 'طرب سعودي'],
      artists: ['Mohammed Abdu', 'Abdul Majeed Abdullah', 'Rashed Al Majed', 'Abadi Al Johar', 'Aseel Abu Bakr', 'Dalia Mubarak'],
    ),
    'SB': RegionalMusicProfile._(
      countryCode: 'SB',
      countryName: 'Solomon Islands',
      keywords: ['Solomon Islands Music', 'Pacific Reggae', 'Island Music'],
      artists: ['Sharzy', 'DMP', 'Small Jam'],
    ),
    'SC': RegionalMusicProfile._(
      countryCode: 'SC',
      countryName: 'Seychelles',
      keywords: ['Seychellois Music', 'Sega', 'Moutya'],
      artists: ['Patrick Victor', 'Grace Barbé', 'Jean-Marc Volcy'],
    ),
    'SD': RegionalMusicProfile._(
      countryCode: 'SD',
      countryName: 'Sudan',
      keywords: ['Sudanese Music', 'Sudanese Pop', 'أغاني سودانية'],
      artists: ['Mohammed Wardi', 'Abdel Gadir Salim', 'Nancy Ajaj', 'Alsarah & The Nubatones'],
    ),
    'SE': RegionalMusicProfile._(
      countryCode: 'SE',
      countryName: 'Sweden',
      keywords: ['Swedish Music', 'Swedish Pop', 'EDM'],
      artists: ['ABBA', 'Avicii', 'Robyn', 'Zara Larsson', 'Swedish House Mafia'],
    ),
    'SG': RegionalMusicProfile._(
      countryCode: 'SG',
      countryName: 'Singapore',
      keywords: ['Singaporean Music', 'Mandopop', 'Singapore Pop'],
      artists: ['JJ Lin', 'Stefanie Sun', 'Kit Chan', 'Taufik Batisah'],
    ),
    'SH': RegionalMusicProfile._(
      countryCode: 'SH',
      countryName: 'Saint Helena, Ascension and Tristan da Cunha',
      keywords: ['Saint Helena Music', 'Island Folk'],
      artists: [],
    ),
    'SI': RegionalMusicProfile._(
      countryCode: 'SI',
      countryName: 'Slovenia',
      keywords: ['Slovenian Music', 'Slovenian Pop', 'Slovenska glasba'],
      artists: ['Joker Out', 'Laibach', 'Siddharta'],
    ),
    'SJ': RegionalMusicProfile._(
      countryCode: 'SJ',
      countryName: 'Svalbard and Jan Mayen',
      keywords: ['Svalbard Music', 'Norwegian Music'],
      artists: [],
    ),
    'SK': RegionalMusicProfile._(
      countryCode: 'SK',
      countryName: 'Slovakia',
      keywords: ['Slovak Music', 'Slovak Pop', 'Slovenská hudba'],
      artists: ['Elán', 'IMT Smile', 'Katarína Knechtová'],
    ),
    'SL': RegionalMusicProfile._(
      countryCode: 'SL',
      countryName: 'Sierra Leone',
      keywords: ['Sierra Leonean Music', 'Bubu Music', 'Afropop'],
      artists: ['Janka Nabay', 'Emmerson', 'Kao Denero'],
    ),
    'SM': RegionalMusicProfile._(
      countryCode: 'SM',
      countryName: 'San Marino',
      keywords: ['San Marino Music', 'Italian Pop'],
      artists: ['Valentina Monetta', 'Little Tony'],
    ),
    'SN': RegionalMusicProfile._(
      countryCode: 'SN',
      countryName: 'Senegal',
      keywords: ['Senegalese Music', 'Mbalax', 'Afropop'],
      artists: ['Youssou N\'Dour', 'Baaba Maal', 'Ismaël Lô', 'Viviane Chidid'],
    ),
    'SO': RegionalMusicProfile._(
      countryCode: 'SO',
      countryName: 'Somalia',
      keywords: ['Somali Music', 'Somali Pop', 'Heeso Soomaali'],
      artists: ['Magool', 'K\'naan', 'Maryam Mursal', 'Aar Maanta'],
    ),
    'SR': RegionalMusicProfile._(
      countryCode: 'SR',
      countryName: 'Suriname',
      keywords: ['Surinamese Music', 'Kaseko', 'Kawina'],
      artists: ['Lieve Hugo', 'Max Nijman', 'Kenny B'],
    ),
    'SS': RegionalMusicProfile._(
      countryCode: 'SS',
      countryName: 'South Sudan',
      keywords: ['South Sudanese Music', 'South Sudanese Pop'],
      artists: ['Emmanuel Jal', 'John Frog', 'Ajak Kwai'],
    ),
    'ST': RegionalMusicProfile._(
      countryCode: 'ST',
      countryName: 'Sao Tome and Principe',
      keywords: ['São Toméan Music', 'Ússua', 'Puxa'],
      artists: ['Calema', 'Sangazuza', 'Africa Negra'],
    ),
    'SV': RegionalMusicProfile._(
      countryCode: 'SV',
      countryName: 'El Salvador',
      keywords: ['Salvadoran Music', 'Salvadoran Cumbia'],
      artists: ['Los Hermanos Flores', 'Álvaro Torres', 'Marito Rivera'],
    ),
    'SX': RegionalMusicProfile._(
      countryCode: 'SX',
      countryName: 'Sint Maarten (Dutch part)',
      keywords: ['Sint Maarten Music', 'Soca', 'Caribbean Music'],
      artists: ['King Vers', 'Orange Grove'],
    ),
    'SY': RegionalMusicProfile._(
      countryCode: 'SY',
      countryName: 'Syria',
      keywords: ['Syrian Music', 'Arabic Pop', 'Levantine Music', 'أغاني سورية'],
      artists: ['George Wassouf', 'Assala Nasri', 'Sabah Fakhri', 'Omar Souleyman', 'Faia Younan'],
    ),
    'SZ': RegionalMusicProfile._(
      countryCode: 'SZ',
      countryName: 'Eswatini',
      keywords: ['Swazi Music', 'SiSwati Music', 'Afropop'],
      artists: ['Bholoja', 'Sands', 'Velemseni'],
    ),
    'TC': RegionalMusicProfile._(
      countryCode: 'TC',
      countryName: 'Turks and Caicos Islands',
      keywords: ['Turks and Caicos Music', 'Ripsaw Music'],
      artists: ['We Funk', 'Q Band Lynks'],
    ),
    'TD': RegionalMusicProfile._(
      countryCode: 'TD',
      countryName: 'Chad',
      keywords: ['Chadian Music', 'Chadian Rap', 'Sahel Music'],
      artists: ['Mounira Mitchala', 'H\'Sao', 'Sultan Guy'],
    ),
    'TF': RegionalMusicProfile._(
      countryCode: 'TF',
      countryName: 'French Southern Territories',
      keywords: ['International Music'],
      artists: [],
    ),
    'TG': RegionalMusicProfile._(
      countryCode: 'TG',
      countryName: 'Togo',
      keywords: ['Togolese Music', 'Togolese Afropop'],
      artists: ['King Mensah', 'Toofan', 'Bella Bellow'],
    ),
    'TH': RegionalMusicProfile._(
      countryCode: 'TH',
      countryName: 'Thailand',
      keywords: ['Thai Music', 'T-Pop', 'Luk Thung', 'เพลงไทย'],
      artists: ['Bodyslam', 'Bird Thongchai', 'MILLI', 'Palmy', 'LISA'],
    ),
    'TJ': RegionalMusicProfile._(
      countryCode: 'TJ',
      countryName: 'Tajikistan',
      keywords: ['Tajik Music', 'Shashmaqam', 'Tajik Pop'],
      artists: ['Shabnam Surayo', 'Manizha', 'Nigina Amonqulova'],
    ),
    'TK': RegionalMusicProfile._(
      countryCode: 'TK',
      countryName: 'Tokelau',
      keywords: ['Tokelauan Music', 'Fatele', 'Polynesian Music'],
      artists: [],
    ),
    'TL': RegionalMusicProfile._(
      countryCode: 'TL',
      countryName: 'Timor-Leste',
      keywords: ['Timorese Music', 'Tetum Music'],
      artists: ['Ego Lemos', 'Dili Allstars', 'Galaxy'],
    ),
    'TM': RegionalMusicProfile._(
      countryCode: 'TM',
      countryName: 'Turkmenistan',
      keywords: ['Turkmen Music', 'Turkmen Pop', 'Dutar'],
      artists: ['Maya Kuliyeva', 'Atajan Berdyev'],
    ),
    'TN': RegionalMusicProfile._(
      countryCode: 'TN',
      countryName: 'Tunisia',
      keywords: ['Tunisian Music', 'Mezwed', 'Tunisian Rap', 'أغاني تونسية'],
      artists: ['Balti', 'Latifa', 'Emel Mathlouthi', 'Saber Rebai', 'Dhafer Youssef'],
    ),
    'TO': RegionalMusicProfile._(
      countryCode: 'TO',
      countryName: 'Tonga',
      keywords: ['Tongan Music', 'Tongan Gospel', 'Pacific Reggae'],
      artists: ['Sione Toki', 'Tonga Sisters'],
    ),
    'TR': RegionalMusicProfile._(
      countryCode: 'TR',
      countryName: 'Türkiye',
      keywords: ['Turkish Music', 'Turkish Pop', 'Turkish Rap', 'Türkçe müzik'],
      artists: ['Tarkan', 'Sezen Aksu', 'Mabel Matiz', 'Ceza', 'Ezhel'],
    ),
    'TT': RegionalMusicProfile._(
      countryCode: 'TT',
      countryName: 'Trinidad and Tobago',
      keywords: ['Trinidadian Music', 'Soca', 'Calypso', 'Chutney'],
      artists: ['Machel Montano', 'Mighty Sparrow', 'Kes', 'Nicki Minaj', 'David Rudder'],
    ),
    'TV': RegionalMusicProfile._(
      countryCode: 'TV',
      countryName: 'Tuvalu',
      keywords: ['Tuvaluan Music', 'Fatele', 'Pacific Island Music'],
      artists: [],
    ),
    'TW': RegionalMusicProfile._(
      countryCode: 'TW',
      countryName: 'Taiwan',
      keywords: ['Taiwanese Music', 'Mandopop', 'Taiwanese Hokkien Pop', '華語流行音樂'],
      artists: ['Jay Chou', 'Jolin Tsai', 'Mayday', 'A-Mei', 'Teresa Teng'],
    ),
    'TZ': RegionalMusicProfile._(
      countryCode: 'TZ',
      countryName: 'Tanzania',
      keywords: ['Tanzanian Music', 'Bongo Flava', 'Singeli'],
      artists: ['Diamond Platnumz', 'Harmonize', 'Ali Kiba', 'Zuchu'],
    ),
    'UA': RegionalMusicProfile._(
      countryCode: 'UA',
      countryName: 'Ukraine',
      keywords: ['Ukrainian Music', 'Ukrainian Pop', 'Українська музика'],
      artists: ['Okean Elzy', 'Jamala', 'Go_A', 'Kalush Orchestra'],
    ),
    'UG': RegionalMusicProfile._(
      countryCode: 'UG',
      countryName: 'Uganda',
      keywords: ['Ugandan Music', 'Afropop', 'Kadongo Kamu'],
      artists: ['Eddy Kenzo', 'Sheebah Karungi', 'Bobi Wine', 'Jose Chameleone'],
    ),
    'UM': RegionalMusicProfile._(
      countryCode: 'UM',
      countryName: 'United States Minor Outlying Islands',
      keywords: ['International Music'],
      artists: [],
    ),
    'US': RegionalMusicProfile._(
      countryCode: 'US',
      countryName: 'United States',
      keywords: ['American Music', 'Hip Hop', 'American Pop', 'R&B', 'Country Music', 'Rock'],
      artists: ['Taylor Swift', 'Beyoncé', 'Kendrick Lamar', 'Billie Eilish', 'Bruno Mars', 'Eminem', 'Ariana Grande', 'Michael Jackson'],
    ),
    'UY': RegionalMusicProfile._(
      countryCode: 'UY',
      countryName: 'Uruguay',
      keywords: ['Uruguayan Music', 'Candombe', 'Murga', 'Uruguayan Rock'],
      artists: ['Jorge Drexler', 'No Te Va Gustar', 'Rubén Rada', 'La Vela Puerca'],
    ),
    'UZ': RegionalMusicProfile._(
      countryCode: 'UZ',
      countryName: 'Uzbekistan',
      keywords: ['Uzbek Music', 'Uzbek Pop', 'Shashmaqam', 'O\'zbek musiqasi'],
      artists: ['Yulduz Usmonova', 'Sevara Nazarkhan', 'Shahzoda'],
    ),
    'VA': RegionalMusicProfile._(
      countryCode: 'VA',
      countryName: 'Vatican City',
      keywords: ['Vatican Music', 'Gregorian Chant', 'Sacred Choral Music'],
      artists: ['Sistine Chapel Choir'],
    ),
    'VC': RegionalMusicProfile._(
      countryCode: 'VC',
      countryName: 'Saint Vincent and the Grenadines',
      keywords: ['Vincentian Music', 'Soca', 'Calypso'],
      artists: ['Kevin Lyttle', 'Skinny Fabulous', 'Problem Child'],
    ),
    'VE': RegionalMusicProfile._(
      countryCode: 'VE',
      countryName: 'Venezuela',
      keywords: ['Venezuelan Music', 'Joropo', 'Gaita', 'Latin Pop'],
      artists: ['Simón Díaz', 'Oscar D\'León', 'Franco de Vita', 'Danny Ocean'],
    ),
    'VG': RegionalMusicProfile._(
      countryCode: 'VG',
      countryName: 'Virgin Islands, British',
      keywords: ['British Virgin Islands Music', 'Fungi Music'],
      artists: ['The Lashing Dogs', 'Alton Bertie'],
    ),
    'VI': RegionalMusicProfile._(
      countryCode: 'VI',
      countryName: 'Virgin Islands, U.S.',
      keywords: ['US Virgin Islands Music', 'Quelbe', 'Reggae'],
      artists: ['Pressure Busspipe', 'R. City', 'Stanley and the Ten Sleepless Knights'],
    ),
    'VN': RegionalMusicProfile._(
      countryCode: 'VN',
      countryName: 'Vietnam',
      keywords: ['Vietnamese Music', 'V-Pop', 'Nhạc Việt'],
      artists: ['Sơn Tùng M-TP', 'Mỹ Tâm', 'Đen', 'Hồ Ngọc Hà'],
    ),
    'VU': RegionalMusicProfile._(
      countryCode: 'VU',
      countryName: 'Vanuatu',
      keywords: ['Vanuatu Music', 'String Band Music', 'Pacific Reggae'],
      artists: ['Vanua Fire', 'Huarere', 'Naio'],
    ),
    'WF': RegionalMusicProfile._(
      countryCode: 'WF',
      countryName: 'Wallis and Futuna',
      keywords: ['Wallis and Futuna Music', 'Polynesian Music'],
      artists: [],
    ),
    'WS': RegionalMusicProfile._(
      countryCode: 'WS',
      countryName: 'Samoa',
      keywords: ['Samoan Music', 'Pacific Reggae', 'Samoan Gospel'],
      artists: ['The Five Stars', 'Rosita Vai', 'Lapi Mariner'],
    ),
    'XK': RegionalMusicProfile._(
      countryCode: 'XK',
      countryName: 'Kosovo',
      keywords: ['Kosovar Music', 'Albanian Pop', 'Kosovar Rap'],
      artists: ['Dua Lipa', 'Rita Ora', 'Era Istrefi', 'Ledri Vula'],
    ),
    'YE': RegionalMusicProfile._(
      countryCode: 'YE',
      countryName: 'Yemen',
      keywords: ['Yemeni Music', 'Sanaani Music', 'Hadhrami Music', 'أغاني يمنية'],
      artists: ['Abu Bakr Salem', 'Ahmed Fathi', 'Ayoob Tarish', 'Arwa'],
    ),
    'YT': RegionalMusicProfile._(
      countryCode: 'YT',
      countryName: 'Mayotte',
      keywords: ['Mayotte Music', 'Mgodro', 'Comorian Music'],
      artists: ['Baco', 'Lathéral', 'M\'toro Chamou'],
    ),
    'ZA': RegionalMusicProfile._(
      countryCode: 'ZA',
      countryName: 'South Africa',
      keywords: ['South African Music', 'Amapiano', 'Kwaito', 'Gqom', 'Afro House'],
      artists: ['Tyla', 'Black Coffee', 'Kabza De Small', 'DJ Maphorisa', 'Miriam Makeba', 'Master KG'],
    ),
    'ZM': RegionalMusicProfile._(
      countryCode: 'ZM',
      countryName: 'Zambia',
      keywords: ['Zambian Music', 'Zamrock', 'Zambian Pop'],
      artists: ['WITCH', 'Amanaz', 'Yo Maps', 'Chef 187'],
    ),
    'ZW': RegionalMusicProfile._(
      countryCode: 'ZW',
      countryName: 'Zimbabwe',
      keywords: ['Zimbabwean Music', 'Sungura', 'Zimdancehall', 'Mbira'],
      artists: ['Oliver Mtukudzi', 'Thomas Mapfumo', 'Winky D', 'Jah Prayzah'],
    ),
  };

  /// Accepts Flutter Locale.countryCode, including null and lowercase input.
  static String normalizeCountryCode(String? countryCode) {
    final code = countryCode?.trim().toUpperCase() ?? '';
    return _aliases[code] ?? code;
  }

  static bool isSupported(String? countryCode) =>
      _profiles.containsKey(normalizeCountryCode(countryCode));

  static Set<String> get supportedCountryCodes =>
      Set<String>.unmodifiable(_profiles.keys);

  static RegionalMusicProfile getProfile(String? countryCode) =>
      _profiles[normalizeCountryCode(countryCode)] ?? global;

  static String getCountryName(String? countryCode) =>
      getProfile(countryCode).countryName;

  /// Genre and regional search terms; compatible with the original API.
  static List<String> getKeywords(String? countryCode) =>
      getProfile(countryCode).keywords;

  /// Curated artists, optionally using a related scene if none are curated.
  /// Set includeRegionalFallback to false for only directly associated seeds.
  static List<String> getArtists(
    String? countryCode, {
    bool includeRegionalFallback = true,
  }) {
    final profile = getProfile(countryCode);
    if (profile.artists.isNotEmpty || !includeRegionalFallback) {
      return profile.artists;
    }
    final relatedCode = _relatedRegions[profile.countryCode];
    return _profiles[relatedCode]?.artists ?? global.artists;
  }

  /// Combines local keywords and artist names, deduplicated in insertion order.
  /// Use as separate queries rather than one long search string.
  static List<String> getSearchQueries(
    String? countryCode, {
    bool includeArtists = true,
    bool includeRegionalFallback = true,
    int? limit,
  }) {
    if (limit != null && limit < 0) {
      throw ArgumentError.value(limit, 'limit', 'Must be non-negative');
    }
    final queries = <String>{
      ...getKeywords(countryCode),
      if (includeArtists)
        ...getArtists(
          countryCode,
          includeRegionalFallback: includeRegionalFallback,
        ),
    };
    return List<String>.unmodifiable(
      limit == null ? queries : queries.take(limit),
    );
  }
}
