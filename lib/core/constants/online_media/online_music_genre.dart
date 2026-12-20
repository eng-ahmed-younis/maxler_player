import 'package:maxler_player/core/l10n/app_localizations.dart';

enum OnlineMusicGenre {
  all,
  mahraganat,
  arabicPop,
  tarab,
  rap,
  underground,
  sufi,
  nubian,
  pop,
  electronic,
  rock,
  metal,
  alternative,
  experimental,
  punk,
  folk,
  ambient,
  soundtrack,
  world,
  jazz,
  acoustic,
  funk,
  rb,
  devotional,
  classical,
  reggae,
  podcasts,
  country,
  spokenWord,
  comedy,
  blues,
  kids,
  audiobooks,
  latin,
  loFi,
  hyperpop,
  dancehall,
  techno,
  trap,
  house,
  techHouse,
  deepHouse,
  disco,
  electro,
  jungle,
  progressiveHouse,
  hardstyle,
  glitchHop,
  trance,
  futureBass,
  futureHouse,
  tropicalHouse,
  downtempo,
  drumAndBass,
  dubstep,
  jerseyClub,
  vaporwave,
  moombahton;

  String title(AppLocalizations l10n) {
    switch (this) {
      case OnlineMusicGenre.all:
        return l10n.genreAll;
      case OnlineMusicGenre.mahraganat:
        return l10n.genreMahraganat;
      case OnlineMusicGenre.arabicPop:
        return l10n.genreArabicPop;
      case OnlineMusicGenre.tarab:
        return l10n.genreTarab;
      case OnlineMusicGenre.rap:
        return l10n.genreRap;
      case OnlineMusicGenre.underground:
        return l10n.genreUnderground;
      case OnlineMusicGenre.sufi:
        return l10n.genreSufi;
      case OnlineMusicGenre.nubian:
        return l10n.genreNubian;
      case OnlineMusicGenre.pop:
        return l10n.genrePop;
      case OnlineMusicGenre.electronic:
        return l10n.genreElectronic;
      case OnlineMusicGenre.rock:
        return l10n.genreRock;
      case OnlineMusicGenre.metal:
        return l10n.genreMetal;
      case OnlineMusicGenre.alternative:
        return l10n.genreAlternative;
      case OnlineMusicGenre.experimental:
        return l10n.genreExperimental;
      case OnlineMusicGenre.punk:
        return l10n.genrePunk;
      case OnlineMusicGenre.folk:
        return l10n.genreFolk;
      case OnlineMusicGenre.ambient:
        return l10n.genreAmbient;
      case OnlineMusicGenre.soundtrack:
        return l10n.genreSoundtrack;
      case OnlineMusicGenre.world:
        return l10n.genreWorld;
      case OnlineMusicGenre.jazz:
        return l10n.genreJazz;
      case OnlineMusicGenre.acoustic:
        return l10n.genreAcoustic;
      case OnlineMusicGenre.funk:
        return l10n.genreFunk;
      case OnlineMusicGenre.rb:
        return l10n.genreRb;
      case OnlineMusicGenre.devotional:
        return l10n.genreDevotional;
      case OnlineMusicGenre.classical:
        return l10n.genreClassical;
      case OnlineMusicGenre.reggae:
        return l10n.genreReggae;
      case OnlineMusicGenre.podcasts:
        return l10n.genrePodcasts;
      case OnlineMusicGenre.country:
        return l10n.genreCountry;
      case OnlineMusicGenre.spokenWord:
        return l10n.genreSpokenWord;
      case OnlineMusicGenre.comedy:
        return l10n.genreComedy;
      case OnlineMusicGenre.blues:
        return l10n.genreBlues;
      case OnlineMusicGenre.kids:
        return l10n.genreKids;
      case OnlineMusicGenre.audiobooks:
        return l10n.genreAudiobooks;
      case OnlineMusicGenre.latin:
        return l10n.genreLatin;
      case OnlineMusicGenre.loFi:
        return l10n.genreLoFi;
      case OnlineMusicGenre.hyperpop:
        return l10n.genreHyperpop;
      case OnlineMusicGenre.dancehall:
        return l10n.genreDancehall;
      case OnlineMusicGenre.techno:
        return l10n.genreTechno;
      case OnlineMusicGenre.trap:
        return l10n.genreTrap;
      case OnlineMusicGenre.house:
        return l10n.genreHouse;
      case OnlineMusicGenre.techHouse:
        return l10n.genreTechHouse;
      case OnlineMusicGenre.deepHouse:
        return l10n.genreDeepHouse;
      case OnlineMusicGenre.disco:
        return l10n.genreDisco;
      case OnlineMusicGenre.electro:
        return l10n.genreElectro;
      case OnlineMusicGenre.jungle:
        return l10n.genreJungle;
      case OnlineMusicGenre.progressiveHouse:
        return l10n.genreProgressiveHouse;
      case OnlineMusicGenre.hardstyle:
        return l10n.genreHardstyle;
      case OnlineMusicGenre.glitchHop:
        return l10n.genreGlitchHop;
      case OnlineMusicGenre.trance:
        return l10n.genreTrance;
      case OnlineMusicGenre.futureBass:
        return l10n.genreFutureBass;
      case OnlineMusicGenre.futureHouse:
        return l10n.genreFutureHouse;
      case OnlineMusicGenre.tropicalHouse:
        return l10n.genreTropicalHouse;
      case OnlineMusicGenre.downtempo:
        return l10n.genreDowntempo;
      case OnlineMusicGenre.drumAndBass:
        return l10n.genreDrumAndBass;
      case OnlineMusicGenre.dubstep:
        return l10n.genreDubstep;
      case OnlineMusicGenre.jerseyClub:
        return l10n.genreJerseyClub;
      case OnlineMusicGenre.vaporwave:
        return l10n.genreVaporwave;
      case OnlineMusicGenre.moombahton:
        return l10n.genreMoombahton;
    }
  }

  String? get apiGenreQuery {
    switch (this) {
      case OnlineMusicGenre.all:
        return null;
      case OnlineMusicGenre.mahraganat:
        return 'Shaabi';
      case OnlineMusicGenre.arabicPop:
        return 'Pop';
      case OnlineMusicGenre.tarab:
        return 'Classical';
      case OnlineMusicGenre.rap:
        return 'Hip-Hop/Rap';
      case OnlineMusicGenre.underground:
        return 'Alternative';
      case OnlineMusicGenre.sufi:
        return 'Devotional';
      case OnlineMusicGenre.nubian:
        return 'Folk';
      case OnlineMusicGenre.pop:
        return 'Pop';
      case OnlineMusicGenre.electronic:
        return 'Electronic';
      case OnlineMusicGenre.rock:
        return 'Rock';
      case OnlineMusicGenre.metal:
        return 'Metal';
      case OnlineMusicGenre.alternative:
        return 'Alternative';
      case OnlineMusicGenre.experimental:
        return 'Experimental';
      case OnlineMusicGenre.punk:
        return 'Punk';
      case OnlineMusicGenre.folk:
        return 'Folk';
      case OnlineMusicGenre.ambient:
        return 'Ambient';
      case OnlineMusicGenre.soundtrack:
        return 'Soundtrack';
      case OnlineMusicGenre.world:
        return 'World';
      case OnlineMusicGenre.jazz:
        return 'Jazz';
      case OnlineMusicGenre.acoustic:
        return 'Acoustic';
      case OnlineMusicGenre.funk:
        return 'Funk';
      case OnlineMusicGenre.rb:
        return 'R&B/Soul';
      case OnlineMusicGenre.devotional:
        return 'Devotional';
      case OnlineMusicGenre.classical:
        return 'Classical';
      case OnlineMusicGenre.reggae:
        return 'Reggae';
      case OnlineMusicGenre.podcasts:
        return 'Podcasts';
      case OnlineMusicGenre.country:
        return 'Country';
      case OnlineMusicGenre.spokenWord:
        return 'Spoken Word';
      case OnlineMusicGenre.comedy:
        return 'Comedy';
      case OnlineMusicGenre.blues:
        return 'Blues';
      case OnlineMusicGenre.kids:
        return 'Kids';
      case OnlineMusicGenre.audiobooks:
        return 'Audiobooks';
      case OnlineMusicGenre.latin:
        return 'Latin';
      case OnlineMusicGenre.loFi:
        return 'Lo-Fi';
      case OnlineMusicGenre.hyperpop:
        return 'Hyperpop';
      case OnlineMusicGenre.dancehall:
        return 'Dancehall';
      case OnlineMusicGenre.techno:
        return 'Techno';
      case OnlineMusicGenre.trap:
        return 'Trap';
      case OnlineMusicGenre.house:
        return 'House';
      case OnlineMusicGenre.techHouse:
        return 'Tech House';
      case OnlineMusicGenre.deepHouse:
        return 'Deep House';
      case OnlineMusicGenre.disco:
        return 'Disco';
      case OnlineMusicGenre.electro:
        return 'Electro';
      case OnlineMusicGenre.jungle:
        return 'Jungle';
      case OnlineMusicGenre.progressiveHouse:
        return 'Progressive House';
      case OnlineMusicGenre.hardstyle:
        return 'Hardstyle';
      case OnlineMusicGenre.glitchHop:
        return 'Glitch Hop';
      case OnlineMusicGenre.trance:
        return 'Trance';
      case OnlineMusicGenre.futureBass:
        return 'Future Bass';
      case OnlineMusicGenre.futureHouse:
        return 'Future House';
      case OnlineMusicGenre.tropicalHouse:
        return 'Tropical House';
      case OnlineMusicGenre.downtempo:
        return 'Downtempo';
      case OnlineMusicGenre.drumAndBass:
        return 'Drum & Bass';
      case OnlineMusicGenre.dubstep:
        return 'Dubstep';
      case OnlineMusicGenre.jerseyClub:
        return 'Jersey Club';
      case OnlineMusicGenre.vaporwave:
        return 'Vaporwave';
      case OnlineMusicGenre.moombahton:
        return 'Moombahton';
    }
  }
}
