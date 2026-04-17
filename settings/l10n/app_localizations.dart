import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_cs.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of Loc
/// returned by `Loc.of(context)`.
///
/// Applications need to include `Loc.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: Loc.localizationsDelegates,
///   supportedLocales: Loc.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the Loc.supportedLocales
/// property.
abstract class Loc {
  Loc(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static Loc of(BuildContext context) {
    return Localizations.of<Loc>(context, Loc)!;
  }

  static const LocalizationsDelegate<Loc> delegate = _LocDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('cs'),
    Locale('en')
  ];

  /// Application title
  ///
  /// In en, this message translates to:
  /// **'Fantarise'**
  String get appTitle;

  /// Generic app title
  ///
  /// In en, this message translates to:
  /// **'Fantarise'**
  String get title;

  /// Conjunction used between two options
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get or;

  /// Label of: Buy
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get buy;

  /// Label of: Use
  ///
  /// In en, this message translates to:
  /// **'Use'**
  String get use;

  /// Label of: Next
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// Label of: Select
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get select;

  /// Label of: contains
  ///
  /// In en, this message translates to:
  /// **'Contains'**
  String get contains;

  /// Label of: Confirm
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// Label of: Rewards
  ///
  /// In en, this message translates to:
  /// **'Rewards'**
  String get rewards;

  /// Label of: lastsFor
  ///
  /// In en, this message translates to:
  /// **'Lasts for'**
  String get lastsFor;

  /// Label of: equipment
  ///
  /// In en, this message translates to:
  /// **'Equipment'**
  String get equipment;

  /// Label of: turns
  ///
  /// In en, this message translates to:
  /// **'turns'**
  String get turns;

  /// Label of: Victory
  ///
  /// In en, this message translates to:
  /// **'Victory'**
  String get victory;

  /// Label of: Defeat
  ///
  /// In en, this message translates to:
  /// **'Defeat'**
  String get defeat;

  /// Label of: Experience
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get experience;

  /// Label of: Stamina
  ///
  /// In en, this message translates to:
  /// **'Stamina'**
  String get stamina;

  /// Label of: Creatures
  ///
  /// In en, this message translates to:
  /// **'Creatures'**
  String get creatures;

  /// Label of: great
  ///
  /// In en, this message translates to:
  /// **'Great'**
  String get great;

  /// Ok
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get ok;

  /// Label of: cost
  ///
  /// In en, this message translates to:
  /// **'Cost:'**
  String get cost;

  /// Label of: noMissionsTitle
  ///
  /// In en, this message translates to:
  /// **'No available missions'**
  String get noMissionsTitle;

  /// Label of: noMissionsDesc
  ///
  /// In en, this message translates to:
  /// **'You can discover new missions by using mission items from your inventory.'**
  String get noMissionsDesc;

  /// Label of: noMissionsBtn
  ///
  /// In en, this message translates to:
  /// **'To inventory'**
  String get noMissionsBtn;

  /// Label of: returns
  ///
  /// In en, this message translates to:
  /// **'Returns in: '**
  String get returns;

  /// Label of: away
  ///
  /// In en, this message translates to:
  /// **'Currently away'**
  String get currentlyAway;

  /// Label of: loadout away
  ///
  /// In en, this message translates to:
  /// **'Your loadout is currently away'**
  String get bsAddToCreatureLoadoutAway;

  /// Label for a search action or field
  ///
  /// In en, this message translates to:
  /// **'Search by name, type, rarity...'**
  String get search;

  /// Label for a combat power label
  ///
  /// In en, this message translates to:
  /// **'Combat Power'**
  String get combatPower;

  /// Label for a Account Traits label
  ///
  /// In en, this message translates to:
  /// **'Aw. Traits'**
  String get accountTraits;

  /// Label for a Creature Traits label
  ///
  /// In en, this message translates to:
  /// **'Cw. Traits'**
  String get creatureTraits;

  /// Title for an error dialog or message
  ///
  /// In en, this message translates to:
  /// **'Unexpected error'**
  String get errorTitle;

  /// Title for a success dialog or message
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get successTitle;

  /// Generic error description shown to the user
  ///
  /// In en, this message translates to:
  /// **'We encountered some unexpected error'**
  String get errorDesc;

  /// Title of confirm dialog
  ///
  /// In en, this message translates to:
  /// **'Are you sure?'**
  String get dialogConfirmTitle;

  /// message of confirm dialog for Extract Trait
  ///
  /// In en, this message translates to:
  /// **'This action can not be undone'**
  String get dialogConfirmExtractTrait;

  /// message of confirm dialog for overwriting potion
  ///
  /// In en, this message translates to:
  /// **'This will replace existing potion with this one'**
  String get dialogConfirmOverwritePotion;

  /// message of confirm dialog for selecting loadout
  ///
  /// In en, this message translates to:
  /// **'This will select this loadout'**
  String get dialogConfirmSelectLoadout;

  /// message of confirm dialog for overwriting potion
  ///
  /// In en, this message translates to:
  /// **'This action will permanently abandon the creature'**
  String get dialogConfirmAbandonCreature;

  /// message of confirm dialog for overwriting equipment
  ///
  /// In en, this message translates to:
  /// **'This will replace existing equipment with this one'**
  String get dialogConfirmOverwriteEquipment;

  /// message of confirm dialog for teleporting to node
  ///
  /// In en, this message translates to:
  /// **'Do you want to teleport to this place?'**
  String get dialogConfirmTeleport;

  /// Generic error description shown to the user: configuration
  ///
  /// In en, this message translates to:
  /// **'Configuration Error'**
  String get errorConfigurationTitle;

  /// Generic error description shown to the user: configuration
  ///
  /// In en, this message translates to:
  /// **'There was an error loading the game configuration. Please try again later.'**
  String get errorConfigurationMessage;

  /// Generic error description shown to the user: configuration
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get errorConfigurationBtnLabel;

  /// Generic error description shown to the user: Main user
  ///
  /// In en, this message translates to:
  /// **'User Data Error'**
  String get errorMainUserTitle;

  /// Generic error description shown to the user: Main User
  ///
  /// In en, this message translates to:
  /// **'There has been a problem with retrieving user datar'**
  String get errorMainUserMessage;

  /// Generic error description shown to the user: Main User
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get errorMainUserBtnLabel;

  /// Loading screen title
  ///
  /// In en, this message translates to:
  /// **'Give us a moment'**
  String get loadingTitle;

  /// Loading screen title
  ///
  /// In en, this message translates to:
  /// **'We are setting things up for you...'**
  String get loadingDesc;

  /// Loading screen message: configuration
  ///
  /// In en, this message translates to:
  /// **'Loading game configuration...'**
  String get loadingMessageGameConfig;

  /// Loading screen message: user data
  ///
  /// In en, this message translates to:
  /// **'Loading main user data...'**
  String get loadingMessageMainUser;

  /// Sign-in screen headline
  ///
  /// In en, this message translates to:
  /// **'Welcome Back!'**
  String get signInScreenTitle;

  /// Sign-in screen description text
  ///
  /// In en, this message translates to:
  /// **'Sign in to you account so you can see the content of you fridge!'**
  String get signInScreenDesc;

  /// Placeholder/label for email input on sign-in screen
  ///
  /// In en, this message translates to:
  /// **'Enter your E-mail'**
  String get signInScreenEmail;

  /// Placeholder/label for password input on sign-in screen
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get signInScreenPassword;

  /// Prompt asking if the user has no account yet
  ///
  /// In en, this message translates to:
  /// **'Don’t have an account?'**
  String get signInScreenDontHaveAccount;

  /// CTA button text to go to sign-up
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signInScreenSignUp;

  /// Link text to recover password from sign-in screen
  ///
  /// In en, this message translates to:
  /// **'Forgot you password?'**
  String get signInScreenForgotPassword;

  /// Button text to begin password recovery
  ///
  /// In en, this message translates to:
  /// **'Recover password'**
  String get signInScreenRecoverPassword;

  /// Primary sign-in button text
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signInScreenSignIn;

  /// Button text to sign in with Google
  ///
  /// In en, this message translates to:
  /// **'Sign In using Google'**
  String get signInScreenSignInGoogle;

  /// Validation error message for invalid email on sign-in
  ///
  /// In en, this message translates to:
  /// **'Enter Valid E-mail address'**
  String get signInScreenErrorValidEmail;

  /// Sign-up screen headline
  ///
  /// In en, this message translates to:
  /// **'Hello there!'**
  String get signUpScreenTitle;

  /// Sign-up screen description text
  ///
  /// In en, this message translates to:
  /// **'Create an account to help connect with your family or friends that you share your fridge with!'**
  String get signUpScreenDesc;

  /// Placeholder/label for email input on sign-up screen
  ///
  /// In en, this message translates to:
  /// **'Enter your E-mail'**
  String get signUpScreenEmail;

  /// Placeholder/label for password input on sign-up screen
  ///
  /// In en, this message translates to:
  /// **'Create password'**
  String get signUpScreenPassword;

  /// Placeholder/label for retype password input on sign-up screen
  ///
  /// In en, this message translates to:
  /// **'Re-type password'**
  String get signUpScreenPasswordRetype;

  /// Text linking to Terms of Service
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get signUpScreenTos;

  /// Text linking to Privacy Policy
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get signUpScreenPrivacyPolicy;

  /// Text preceding links to terms and privacy during sign-up
  ///
  /// In en, this message translates to:
  /// **'I agree with our '**
  String get signUpScreenAgree;

  /// Connector between TOS and Privacy Policy text
  ///
  /// In en, this message translates to:
  /// **'and '**
  String get signUpScreenAnd;

  /// Primary sign-up button text
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUpScreenSignUp;

  /// Button text to sign up with Google
  ///
  /// In en, this message translates to:
  /// **'Sign up using Google'**
  String get signUpScreenSignUpGoogle;

  /// Prompt for users who already have an account
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get signUpScreenHaveAccount;

  /// Link/CTA to go to sign-in from sign-up
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signUpScreenSignIn;

  /// Validation error message for invalid email on sign-up
  ///
  /// In en, this message translates to:
  /// **'Enter Valid E-mail address'**
  String get signUpScreenErrorValidEmail;

  /// Validation error message for missing email on sign-up
  ///
  /// In en, this message translates to:
  /// **'Enter E-mail'**
  String get signUpScreenErrorNoEmail;

  /// Validation error message for missing password on sign-up
  ///
  /// In en, this message translates to:
  /// **'Enter Password'**
  String get signUpScreenErrorNoPassword;

  /// Validation error message for missing retype password on sign-up
  ///
  /// In en, this message translates to:
  /// **'Re-type Password'**
  String get signUpScreenErrorNoRetype;

  /// Validation error message for weak/invalid password
  ///
  /// In en, this message translates to:
  /// **'Password does not meet criteria'**
  String get signUpScreenErrorInvalidPassword;

  /// Validation error message when passwords do not match
  ///
  /// In en, this message translates to:
  /// **'Passwords does not match'**
  String get signUpScreenErrorPasswordNotMatch;

  /// Password requirement hint: minimum length
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get signUpScreen8Chars;

  /// Password requirement hint: uppercase letter
  ///
  /// In en, this message translates to:
  /// **'At least one capital letter'**
  String get signUpScreenCapitalLetter;

  /// Password requirement hint: numeric character
  ///
  /// In en, this message translates to:
  /// **'At least one number'**
  String get signUpScreenNumber;

  /// Password recovery screen title
  ///
  /// In en, this message translates to:
  /// **'Recover password'**
  String get recoverScreenTitle;

  /// Password recovery screen description text
  ///
  /// In en, this message translates to:
  /// **'Don’t worry, we will send you a link where you can reset your password'**
  String get recoverScreenDesc;

  /// Email input label/placeholder on recovery screen
  ///
  /// In en, this message translates to:
  /// **'Enter your E-mail'**
  String get recoverScreenEmail;

  /// Primary action button to trigger recovery
  ///
  /// In en, this message translates to:
  /// **'Recover'**
  String get recoverScreenContinue;

  /// Title/message for successful recovery request
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get recoverScreenSuccess;

  /// Description for successful recovery request
  ///
  /// In en, this message translates to:
  /// **'We have send recovery link to the provided address!'**
  String get recoverScreenSuccessDesc;

  /// User info completion screen title
  ///
  /// In en, this message translates to:
  /// **'Almost there!'**
  String get userInfoScreenTitle;

  /// User info completion screen description
  ///
  /// In en, this message translates to:
  /// **'Finish setting up you account by choosing your profile picture and telling us who you are!'**
  String get userInfoScreenDesc;

  /// Button text to choose a profile picture
  ///
  /// In en, this message translates to:
  /// **'Choose'**
  String get userInfoScreenChoose;

  /// Label for first name field
  ///
  /// In en, this message translates to:
  /// **'Firstname'**
  String get userInfoScreenFirstname;

  /// Label for last name field
  ///
  /// In en, this message translates to:
  /// **'Lastname'**
  String get userInfoScreenLastname;

  /// Validation error for missing first name
  ///
  /// In en, this message translates to:
  /// **'Enter your firstname'**
  String get userInfoScreenErrorNoFirstname;

  /// Validation error for missing last name
  ///
  /// In en, this message translates to:
  /// **'Enter your lastname'**
  String get userInfoScreenErrorNoLastname;

  /// Button to proceed from user info screen
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get userInfoScreenContinue;

  /// Bottom nav/tab label: Home
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get mainScreenHomeScreen;

  /// Bottom nav/tab label: Collection
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get mainScreenCollectionScreen;

  /// Bottom nav/tab label: Loadout
  ///
  /// In en, this message translates to:
  /// **'Loadout'**
  String get mainScreenLoadoutScreen;

  /// Bottom nav/tab label: Inventory
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get mainScreenInventoryScreen;

  /// Bottom nav/tab label: Market
  ///
  /// In en, this message translates to:
  /// **'Market'**
  String get mainScreenMarketScreen;

  /// Bottom nav/tab label: Profile
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get mainScreenProfileScreen;

  /// Label indicating the chest is available now
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get homeScreenTopBarChestNow;

  /// Inventory screen title
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get inventoryScreenTitle;

  /// Title for a dialog or section to change sorting
  ///
  /// In en, this message translates to:
  /// **'Change inventory sorting'**
  String get inventoryScreenSortTitle;

  /// Button to open an item from inventory
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get inventoryScreenItemActionBtnOpen;

  /// Crafting screen title
  ///
  /// In en, this message translates to:
  /// **'Crafting'**
  String get craftingScreenTitle;

  /// Open chest screen title
  ///
  /// In en, this message translates to:
  /// **'Open chest'**
  String get openChestScreenTitle;

  /// Error shown when the chest item doesn't exist
  ///
  /// In en, this message translates to:
  /// **'Chest item not found'**
  String get openChestScreenError;

  /// Primary action to open the chest
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get openChestScreenActionBtnOpen;

  /// Hatch Egg screen title
  ///
  /// In en, this message translates to:
  /// **'Hatch Egg'**
  String get openEggScreenTitle;

  /// Primary action to hatch the egg
  ///
  /// In en, this message translates to:
  /// **'Hatch'**
  String get openEggScreenActionBtnOpen;

  /// Action to open another chest
  ///
  /// In en, this message translates to:
  /// **'Open another'**
  String get openChestScreenActionBtnOpenAnother;

  /// Button that opens multiple chests showing how many will be opened
  ///
  /// In en, this message translates to:
  /// **'Open all ({amount})'**
  String openChestScreenActionBtnOpenMultiple(int amount);

  /// Navigation/action to go back from open chest screen
  ///
  /// In en, this message translates to:
  /// **'Go Back'**
  String get openChestScreenActionBtnBack;

  /// label for: Rewards
  ///
  /// In en, this message translates to:
  /// **'Rewards'**
  String get missionsScreenRewards;

  /// Collection screen title
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get collectionScreenTitle;

  /// Title for a dialog or section to change sorting
  ///
  /// In en, this message translates to:
  /// **'Change collection sorting'**
  String get collectionScreenSortTitle;

  /// Missions screen title
  ///
  /// In en, this message translates to:
  /// **'Discovered Missions'**
  String get missionsScreenTitle;

  /// Loadout screen title
  ///
  /// In en, this message translates to:
  /// **'Loadout'**
  String get loadoutScreenTitle;

  /// Title for a dialog or section to change sorting
  ///
  /// In en, this message translates to:
  /// **'Change louadout sorting'**
  String get loadoutScreenSortTitle;

  /// Album screen title
  ///
  /// In en, this message translates to:
  /// **'Album'**
  String get albumScreenTitle;

  /// label for: BattleResultScreenYouGet
  ///
  /// In en, this message translates to:
  /// **'You also get'**
  String get battleResultScreenYouGet;

  /// label for: battleResultScreenVictoryDesc
  ///
  /// In en, this message translates to:
  /// **'Time to embark on a new adventure!'**
  String get battleResultScreenVictoryDesc;

  /// label for: battleResultScreenDefeatDesc
  ///
  /// In en, this message translates to:
  /// **'No worries, you will get it next time!'**
  String get battleResultScreenDefeatDesc;

  /// Represents the rarity of item/creature: Common
  ///
  /// In en, this message translates to:
  /// **'Common'**
  String get rarityCommon;

  /// Represents the rarity of item/creature: Rare
  ///
  /// In en, this message translates to:
  /// **'Rare'**
  String get rarityRare;

  /// Represents the rarity of item/creature: Epic
  ///
  /// In en, this message translates to:
  /// **'Epic'**
  String get rarityEpic;

  /// Represents the rarity of item/creature: Legendary
  ///
  /// In en, this message translates to:
  /// **'Legendary'**
  String get rarityLegendary;

  /// Represents the rarity of item/creature: Mythical
  ///
  /// In en, this message translates to:
  /// **'Mythical'**
  String get rarityMythical;

  /// Represents the rarity of item/creature: Secret
  ///
  /// In en, this message translates to:
  /// **'Secret'**
  String get raritySecret;

  /// Trait description for CreatureTrait.small
  ///
  /// In en, this message translates to:
  /// **'Slightly decreases this creature\'s attack and defense by 10%.'**
  String get traitSmall;

  /// Trait description for CreatureTrait.big
  ///
  /// In en, this message translates to:
  /// **'Slightly increases this creature\'s attack and defense by 10%.'**
  String get traitBig;

  /// Trait description for CreatureTrait.gentle
  ///
  /// In en, this message translates to:
  /// **'Decreases this creature\'s attack by 10%.'**
  String get traitGentle;

  /// Trait description for CreatureTrait.fierce
  ///
  /// In en, this message translates to:
  /// **'Increases this creature\'s attack by 10%.'**
  String get traitFierce;

  /// Trait description for CreatureTrait.slow
  ///
  /// In en, this message translates to:
  /// **'Reduces this creature\'s speed by 15%.'**
  String get traitSlow;

  /// Trait description for CreatureTrait.fast
  ///
  /// In en, this message translates to:
  /// **'Increases this creature\'s speed by 15%.'**
  String get traitFast;

  /// Trait description for CreatureTrait.tiny
  ///
  /// In en, this message translates to:
  /// **'Greatly reduces this creature\'s attack and defense by 20%.'**
  String get traitTiny;

  /// Trait description for CreatureTrait.huge
  ///
  /// In en, this message translates to:
  /// **'Greatly increases this creature\'s attack and defense by 20%.'**
  String get traitHuge;

  /// Trait description for CreatureTrait.sleepy
  ///
  /// In en, this message translates to:
  /// **'Significantly reduces this creature\'s speed by 25%.'**
  String get traitSleepy;

  /// Trait description for CreatureTrait.energetic
  ///
  /// In en, this message translates to:
  /// **'Significantly increases this creature\'s speed by 25%.'**
  String get traitEnergetic;

  /// Trait description for CreatureTrait.wise
  ///
  /// In en, this message translates to:
  /// **'Increases experience gained by this creature by 10%.'**
  String get traitWise;

  /// Trait description for CreatureTrait.stubborn
  ///
  /// In en, this message translates to:
  /// **'Reduces experience gained by this creature by 10%.'**
  String get traitStubborn;

  /// Trait description for CreatureTrait.primal
  ///
  /// In en, this message translates to:
  /// **'Grants this creature 1 additional potion slot.'**
  String get traitPrimal;

  /// Trait description for CreatureTrait.colossal
  ///
  /// In en, this message translates to:
  /// **'Increases all creatures\' attack and defense by 5%.'**
  String get traitColossal;

  /// Trait description for CreatureTrait.roaring
  ///
  /// In en, this message translates to:
  /// **'Increases all creatures\' speed by 5%.'**
  String get traitRoaring;

  /// Trait description for CreatureTrait.crafty
  ///
  /// In en, this message translates to:
  /// **'Increases crafting success chance by 10%.'**
  String get traitCrafty;

  /// Trait description for CreatureTrait.curious
  ///
  /// In en, this message translates to:
  /// **'Reduces missions time by 10%.'**
  String get traitCurious;

  /// Trait description for CreatureTrait.noble
  ///
  /// In en, this message translates to:
  /// **'Increases emberstone drops by 10%.'**
  String get traitNoble;

  /// Trait description for CreatureTrait.blessed
  ///
  /// In en, this message translates to:
  /// **'Increases materials gained by 25%.'**
  String get traitBlessed;

  /// Trait description for CreatureTrait.majestic
  ///
  /// In en, this message translates to:
  /// **'Reduces energy drain by 20%.'**
  String get traitMajestic;

  /// Trait description for CreatureTrait.ancient
  ///
  /// In en, this message translates to:
  /// **'Increases fight success chance by 1%.'**
  String get traitAncient;

  /// Trait description for CreatureTrait.cosmic
  ///
  /// In en, this message translates to:
  /// **'Greatly increases this creature\'s attack and defense by 10%.'**
  String get traitCosmic;

  /// Trait description for CreatureTrait.traveler
  ///
  /// In en, this message translates to:
  /// **'Greatly increases this creature\'s speed by 10%.'**
  String get traitTraveler;

  /// Trait description for CreatureTrait.ethereal
  ///
  /// In en, this message translates to:
  /// **'Increases experience gained by this creature by 10%.'**
  String get traitEthereal;

  /// Trait description for CreatureTrait.golden
  ///
  /// In en, this message translates to:
  /// **'Increases amount of emberstone drops by 20%.'**
  String get traitGolden;

  /// Trait description for CreatureTrait.creator
  ///
  /// In en, this message translates to:
  /// **'Increases materials gained by 50%.'**
  String get traitCreator;

  /// Trait description for CreatureTrait.lucky
  ///
  /// In en, this message translates to:
  /// **'Slightly increases the chance for better chests and eggs by 1%.'**
  String get traitLucky;

  /// Trait description for CreatureTrait.worldborn
  ///
  /// In en, this message translates to:
  /// **'Reduces missions time by 20%.'**
  String get traitWorldborn;

  /// Trait description for CreatureTrait.divine
  ///
  /// In en, this message translates to:
  /// **'Increases fight success chance by 3%.'**
  String get traitDivine;

  /// Trait description for CreatureTrait.infinite
  ///
  /// In en, this message translates to:
  /// **'Greatly increases fight success chance by 6%.'**
  String get traitInfinite;

  /// Trait description for CreatureTrait.beyonder
  ///
  /// In en, this message translates to:
  /// **'Increases the chance for better drops from chests and eggs by 2%.'**
  String get traitBeyonder;

  /// Trait detail bottom sheet info text
  ///
  /// In en, this message translates to:
  /// **'Note: Each creature can only have one of each traits, and account-wide traits does not stack'**
  String get traitInfoText;

  /// Translation for Basic attack in battle
  ///
  /// In en, this message translates to:
  /// **'Basic Attack'**
  String get battleBasicAttack;

  /// Translation for Swap in battle
  ///
  /// In en, this message translates to:
  /// **'Swap'**
  String get battleSwap;

  /// Translation for Start Battle in battle
  ///
  /// In en, this message translates to:
  /// **'Start Battle'**
  String get battleStartBattle;

  /// Translation for creature swap title
  ///
  /// In en, this message translates to:
  /// **'Choose a creature to swap'**
  String get battleSwapTitle;

  /// No description provided for @bsChooseIncubatorTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose incubator'**
  String get bsChooseIncubatorTitle;

  /// No description provided for @bsAddPotionToCreatureTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose creature'**
  String get bsAddPotionToCreatureTitle;

  /// No description provided for @bsAddPotionToCreatureNote.
  ///
  /// In en, this message translates to:
  /// **'Note: Each creature can only have one piece of equipment and potion active and they can not be removed once applied'**
  String get bsAddPotionToCreatureNote;

  /// No description provided for @bsTraitDetail.
  ///
  /// In en, this message translates to:
  /// **'Traits'**
  String get bsTraitDetail;

  /// No description provided for @bsLoadoutStats.
  ///
  /// In en, this message translates to:
  /// **'Loadout Stats'**
  String get bsLoadoutStats;

  /// No description provided for @bsCreatureStyles.
  ///
  /// In en, this message translates to:
  /// **'Creature styles'**
  String get bsCreatureStyles;

  /// No description provided for @bsCreatureStylesDesc.
  ///
  /// In en, this message translates to:
  /// **'Creature style provides boost agains other specific style as shown on the image'**
  String get bsCreatureStylesDesc;

  /// No description provided for @bsCreatureStylesBoost.
  ///
  /// In en, this message translates to:
  /// **'boost'**
  String get bsCreatureStylesBoost;

  /// No description provided for @bsSelectLoadout.
  ///
  /// In en, this message translates to:
  /// **'Select Loadout'**
  String get bsSelectLoadout;

  /// No description provided for @bsTraitExtraction.
  ///
  /// In en, this message translates to:
  /// **'Extract Trait'**
  String get bsTraitExtraction;

  /// No description provided for @bsTraitIntegration.
  ///
  /// In en, this message translates to:
  /// **'Integrate Trait'**
  String get bsTraitIntegration;

  /// No description provided for @missionNameLanternErrand.
  ///
  /// In en, this message translates to:
  /// **'Lantern Errand'**
  String get missionNameLanternErrand;

  /// No description provided for @missionNameVillageWatch.
  ///
  /// In en, this message translates to:
  /// **'Village Watch'**
  String get missionNameVillageWatch;

  /// No description provided for @missionNameHerbGathering.
  ///
  /// In en, this message translates to:
  /// **'Herb Gathering'**
  String get missionNameHerbGathering;

  /// No description provided for @missionNameCreekPatrol.
  ///
  /// In en, this message translates to:
  /// **'Creek Patrol'**
  String get missionNameCreekPatrol;

  /// No description provided for @missionNameLooseHorses.
  ///
  /// In en, this message translates to:
  /// **'Loose Horses'**
  String get missionNameLooseHorses;

  /// No description provided for @missionNameBrokenCart.
  ///
  /// In en, this message translates to:
  /// **'Broken Cart'**
  String get missionNameBrokenCart;

  /// No description provided for @missionNameQuietEscort.
  ///
  /// In en, this message translates to:
  /// **'Quiet Escort'**
  String get missionNameQuietEscort;

  /// No description provided for @missionNameMissingTools.
  ///
  /// In en, this message translates to:
  /// **'Missing Tools'**
  String get missionNameMissingTools;

  /// No description provided for @missionNameCreakyBridge.
  ///
  /// In en, this message translates to:
  /// **'Creaky Bridge'**
  String get missionNameCreakyBridge;

  /// No description provided for @missionNameLanternDelivery.
  ///
  /// In en, this message translates to:
  /// **'Lantern Delivery'**
  String get missionNameLanternDelivery;

  /// No description provided for @missionNameMarketPatrol.
  ///
  /// In en, this message translates to:
  /// **'Market Patrol'**
  String get missionNameMarketPatrol;

  /// No description provided for @missionNameFallenBranches.
  ///
  /// In en, this message translates to:
  /// **'Fallen Branches'**
  String get missionNameFallenBranches;

  /// No description provided for @missionNameWanderingDog.
  ///
  /// In en, this message translates to:
  /// **'Wandering Dog'**
  String get missionNameWanderingDog;

  /// No description provided for @missionNameRainyRoad.
  ///
  /// In en, this message translates to:
  /// **'Rainy Road'**
  String get missionNameRainyRoad;

  /// No description provided for @missionNameCandleRun.
  ///
  /// In en, this message translates to:
  /// **'Candle Run'**
  String get missionNameCandleRun;

  /// No description provided for @missionNameDustyLedger.
  ///
  /// In en, this message translates to:
  /// **'Dusty Ledger'**
  String get missionNameDustyLedger;

  /// No description provided for @missionNameLostScarf.
  ///
  /// In en, this message translates to:
  /// **'Lost Scarf'**
  String get missionNameLostScarf;

  /// No description provided for @missionNameFadedMap.
  ///
  /// In en, this message translates to:
  /// **'Faded Map'**
  String get missionNameFadedMap;

  /// No description provided for @missionNameWaywardMail.
  ///
  /// In en, this message translates to:
  /// **'Wayward Mail'**
  String get missionNameWaywardMail;

  /// No description provided for @missionNameEveningSweep.
  ///
  /// In en, this message translates to:
  /// **'Evening Sweep'**
  String get missionNameEveningSweep;

  /// No description provided for @missionNameSapphireTrail.
  ///
  /// In en, this message translates to:
  /// **'Sapphire Trail'**
  String get missionNameSapphireTrail;

  /// No description provided for @missionNameEmberEscort.
  ///
  /// In en, this message translates to:
  /// **'Ember Escort'**
  String get missionNameEmberEscort;

  /// No description provided for @missionNameStormRunner.
  ///
  /// In en, this message translates to:
  /// **'Storm Runner'**
  String get missionNameStormRunner;

  /// No description provided for @missionNameHiddenCache.
  ///
  /// In en, this message translates to:
  /// **'Hidden Cache'**
  String get missionNameHiddenCache;

  /// No description provided for @missionNameFrostfirePath.
  ///
  /// In en, this message translates to:
  /// **'Frostfire Path'**
  String get missionNameFrostfirePath;

  /// No description provided for @missionNameMoonlitHunt.
  ///
  /// In en, this message translates to:
  /// **'Moonlit Hunt'**
  String get missionNameMoonlitHunt;

  /// No description provided for @missionNameGleamingRelic.
  ///
  /// In en, this message translates to:
  /// **'Gleaming Relic'**
  String get missionNameGleamingRelic;

  /// No description provided for @missionNameWhisperingVale.
  ///
  /// In en, this message translates to:
  /// **'Whispering Vale'**
  String get missionNameWhisperingVale;

  /// No description provided for @missionNameStarOrchard.
  ///
  /// In en, this message translates to:
  /// **'Star Orchard'**
  String get missionNameStarOrchard;

  /// No description provided for @missionNameSkywardRelay.
  ///
  /// In en, this message translates to:
  /// **'Skyward Relay'**
  String get missionNameSkywardRelay;

  /// No description provided for @missionNameAmberCourier.
  ///
  /// In en, this message translates to:
  /// **'Amber Courier'**
  String get missionNameAmberCourier;

  /// No description provided for @missionNameRiverbladeErrand.
  ///
  /// In en, this message translates to:
  /// **'Riverblade Errand'**
  String get missionNameRiverbladeErrand;

  /// No description provided for @missionNameSilverDrums.
  ///
  /// In en, this message translates to:
  /// **'Silver Drums'**
  String get missionNameSilverDrums;

  /// No description provided for @missionNameTwilightRelay.
  ///
  /// In en, this message translates to:
  /// **'Twilight Relay'**
  String get missionNameTwilightRelay;

  /// No description provided for @missionNameGlimmeringDrift.
  ///
  /// In en, this message translates to:
  /// **'Glimmering Drift'**
  String get missionNameGlimmeringDrift;

  /// No description provided for @missionNameAzureOutpost.
  ///
  /// In en, this message translates to:
  /// **'Azure Outpost'**
  String get missionNameAzureOutpost;

  /// No description provided for @missionNameWildheartEscort.
  ///
  /// In en, this message translates to:
  /// **'Wildheart Escort'**
  String get missionNameWildheartEscort;

  /// No description provided for @missionNameCrystalGrove.
  ///
  /// In en, this message translates to:
  /// **'Crystal Grove'**
  String get missionNameCrystalGrove;

  /// No description provided for @missionNameFalconRelay.
  ///
  /// In en, this message translates to:
  /// **'Falcon Relay'**
  String get missionNameFalconRelay;

  /// No description provided for @missionNameThornLantern.
  ///
  /// In en, this message translates to:
  /// **'Thorn Lantern'**
  String get missionNameThornLantern;

  /// No description provided for @missionNameDragonwakePatrol.
  ///
  /// In en, this message translates to:
  /// **'Dragonwake Patrol'**
  String get missionNameDragonwakePatrol;

  /// No description provided for @missionNameArcaneSiege.
  ///
  /// In en, this message translates to:
  /// **'Arcane Siege'**
  String get missionNameArcaneSiege;

  /// No description provided for @missionNameObsidianWhisper.
  ///
  /// In en, this message translates to:
  /// **'Obsidian Whisper'**
  String get missionNameObsidianWhisper;

  /// No description provided for @missionNameThunderCitadel.
  ///
  /// In en, this message translates to:
  /// **'Thunder Citadel'**
  String get missionNameThunderCitadel;

  /// No description provided for @missionNameEmberCrownRun.
  ///
  /// In en, this message translates to:
  /// **'Ember Crown Run'**
  String get missionNameEmberCrownRun;

  /// No description provided for @missionNameRadiantVanguard.
  ///
  /// In en, this message translates to:
  /// **'Radiant Vanguard'**
  String get missionNameRadiantVanguard;

  /// No description provided for @missionNameEclipseCaravan.
  ///
  /// In en, this message translates to:
  /// **'Eclipse Caravan'**
  String get missionNameEclipseCaravan;

  /// No description provided for @missionNameStarlitDescent.
  ///
  /// In en, this message translates to:
  /// **'Starlit Descent'**
  String get missionNameStarlitDescent;

  /// No description provided for @missionNameTempestAccord.
  ///
  /// In en, this message translates to:
  /// **'Tempest Accord'**
  String get missionNameTempestAccord;

  /// No description provided for @missionNamePhantomBastion.
  ///
  /// In en, this message translates to:
  /// **'Phantom Bastion'**
  String get missionNamePhantomBastion;

  /// No description provided for @missionNameWyrmBounty.
  ///
  /// In en, this message translates to:
  /// **'Wyrm Bounty'**
  String get missionNameWyrmBounty;

  /// No description provided for @missionNameMoonforgeMarch.
  ///
  /// In en, this message translates to:
  /// **'Moonforge March'**
  String get missionNameMoonforgeMarch;

  /// No description provided for @missionNameRiftbornRescue.
  ///
  /// In en, this message translates to:
  /// **'Riftborn Rescue'**
  String get missionNameRiftbornRescue;

  /// No description provided for @missionNameCelestialRelay.
  ///
  /// In en, this message translates to:
  /// **'Celestial Relay'**
  String get missionNameCelestialRelay;

  /// No description provided for @missionNameVeilbreakerRaid.
  ///
  /// In en, this message translates to:
  /// **'Veilbreaker Raid'**
  String get missionNameVeilbreakerRaid;

  /// No description provided for @missionNameIronAurora.
  ///
  /// In en, this message translates to:
  /// **'Iron Aurora'**
  String get missionNameIronAurora;

  /// No description provided for @missionNameRunicVanguard.
  ///
  /// In en, this message translates to:
  /// **'Runic Vanguard'**
  String get missionNameRunicVanguard;

  /// No description provided for @missionNameHowlingSummit.
  ///
  /// In en, this message translates to:
  /// **'Howling Summit'**
  String get missionNameHowlingSummit;

  /// No description provided for @missionNameCrownedTempest.
  ///
  /// In en, this message translates to:
  /// **'Crowned Tempest'**
  String get missionNameCrownedTempest;

  /// No description provided for @missionNameShatteredOath.
  ///
  /// In en, this message translates to:
  /// **'Shattered Oath'**
  String get missionNameShatteredOath;

  /// No description provided for @missionNameCrownOfEmbers.
  ///
  /// In en, this message translates to:
  /// **'Crown of Embers'**
  String get missionNameCrownOfEmbers;

  /// No description provided for @missionNamePhoenixVanguard.
  ///
  /// In en, this message translates to:
  /// **'Phoenix Vanguard'**
  String get missionNamePhoenixVanguard;

  /// No description provided for @missionNameSunforgedCovenant.
  ///
  /// In en, this message translates to:
  /// **'Sunforged Covenant'**
  String get missionNameSunforgedCovenant;

  /// No description provided for @missionNameLeviathanWake.
  ///
  /// In en, this message translates to:
  /// **'Leviathan Wake'**
  String get missionNameLeviathanWake;

  /// No description provided for @missionNameRoyalSkyfall.
  ///
  /// In en, this message translates to:
  /// **'Royal Skyfall'**
  String get missionNameRoyalSkyfall;

  /// No description provided for @missionNameDragonstarTreaty.
  ///
  /// In en, this message translates to:
  /// **'Dragonstar Treaty'**
  String get missionNameDragonstarTreaty;

  /// No description provided for @missionNameTitanfallMarch.
  ///
  /// In en, this message translates to:
  /// **'Titanfall March'**
  String get missionNameTitanfallMarch;

  /// No description provided for @missionNameKinglessThrone.
  ///
  /// In en, this message translates to:
  /// **'Kingless Throne'**
  String get missionNameKinglessThrone;

  /// No description provided for @missionNameStormkingRite.
  ///
  /// In en, this message translates to:
  /// **'Stormking Rite'**
  String get missionNameStormkingRite;

  /// No description provided for @missionNameAegisAscension.
  ///
  /// In en, this message translates to:
  /// **'Aegis Ascension'**
  String get missionNameAegisAscension;

  /// No description provided for @missionNameGoldenCataclysm.
  ///
  /// In en, this message translates to:
  /// **'Golden Cataclysm'**
  String get missionNameGoldenCataclysm;

  /// No description provided for @missionNameSovereignHunt.
  ///
  /// In en, this message translates to:
  /// **'Sovereign Hunt'**
  String get missionNameSovereignHunt;

  /// No description provided for @missionNameRadiantDominion.
  ///
  /// In en, this message translates to:
  /// **'Radiant Dominion'**
  String get missionNameRadiantDominion;

  /// No description provided for @missionNameThunderspirePact.
  ///
  /// In en, this message translates to:
  /// **'Thunderspire Pact'**
  String get missionNameThunderspirePact;

  /// No description provided for @missionNameMonarchGambit.
  ///
  /// In en, this message translates to:
  /// **'Monarch Gambit'**
  String get missionNameMonarchGambit;

  /// No description provided for @missionNameEternalBulwark.
  ///
  /// In en, this message translates to:
  /// **'Eternal Bulwark'**
  String get missionNameEternalBulwark;

  /// No description provided for @missionNameLuminousCrusade.
  ///
  /// In en, this message translates to:
  /// **'Luminous Crusade'**
  String get missionNameLuminousCrusade;

  /// No description provided for @missionNameDawnforgedCharge.
  ///
  /// In en, this message translates to:
  /// **'Dawnforged Charge'**
  String get missionNameDawnforgedCharge;

  /// No description provided for @missionNameWarcryEternal.
  ///
  /// In en, this message translates to:
  /// **'Warcry Eternal'**
  String get missionNameWarcryEternal;

  /// No description provided for @missionNameSkybreakerLegacy.
  ///
  /// In en, this message translates to:
  /// **'Skybreaker Legacy'**
  String get missionNameSkybreakerLegacy;

  /// No description provided for @missionNameVoidheartOath.
  ///
  /// In en, this message translates to:
  /// **'Voidheart Oath'**
  String get missionNameVoidheartOath;

  /// No description provided for @missionNameStarfallOracle.
  ///
  /// In en, this message translates to:
  /// **'Starfall Oracle'**
  String get missionNameStarfallOracle;

  /// No description provided for @missionNameWorldsongEcho.
  ///
  /// In en, this message translates to:
  /// **'Worldsong Echo'**
  String get missionNameWorldsongEcho;

  /// No description provided for @missionNameCelestineRequiem.
  ///
  /// In en, this message translates to:
  /// **'Celestine Requiem'**
  String get missionNameCelestineRequiem;

  /// No description provided for @missionNamePrimordialRoar.
  ///
  /// In en, this message translates to:
  /// **'Primordial Roar'**
  String get missionNamePrimordialRoar;

  /// No description provided for @missionNameSeraphimDescent.
  ///
  /// In en, this message translates to:
  /// **'Seraphim Descent'**
  String get missionNameSeraphimDescent;

  /// No description provided for @missionNameEmpyreanHunt.
  ///
  /// In en, this message translates to:
  /// **'Empyrean Hunt'**
  String get missionNameEmpyreanHunt;

  /// No description provided for @missionNameRealityFracture.
  ///
  /// In en, this message translates to:
  /// **'Reality Fracture'**
  String get missionNameRealityFracture;

  /// No description provided for @missionNameInfiniteBloom.
  ///
  /// In en, this message translates to:
  /// **'Infinite Bloom'**
  String get missionNameInfiniteBloom;

  /// No description provided for @missionNameAstralSovereign.
  ///
  /// In en, this message translates to:
  /// **'Astral Sovereign'**
  String get missionNameAstralSovereign;

  /// No description provided for @missionNameElderSigil.
  ///
  /// In en, this message translates to:
  /// **'Elder Sigil'**
  String get missionNameElderSigil;

  /// No description provided for @missionNameNetherCrown.
  ///
  /// In en, this message translates to:
  /// **'Nether Crown'**
  String get missionNameNetherCrown;

  /// No description provided for @missionNameChronoBloom.
  ///
  /// In en, this message translates to:
  /// **'Chrono Bloom'**
  String get missionNameChronoBloom;

  /// No description provided for @missionNameDawnOfTitans.
  ///
  /// In en, this message translates to:
  /// **'Dawn of Titans'**
  String get missionNameDawnOfTitans;

  /// No description provided for @missionNameEtherforgePilgrimage.
  ///
  /// In en, this message translates to:
  /// **'Etherforge Pilgrimage'**
  String get missionNameEtherforgePilgrimage;

  /// No description provided for @missionNameCosmicLeviathan.
  ///
  /// In en, this message translates to:
  /// **'Cosmic Leviathan'**
  String get missionNameCosmicLeviathan;

  /// No description provided for @missionNameSpiralDawn.
  ///
  /// In en, this message translates to:
  /// **'Spiral Dawn'**
  String get missionNameSpiralDawn;

  /// No description provided for @missionNameDreamingNexus.
  ///
  /// In en, this message translates to:
  /// **'Dreaming Nexus'**
  String get missionNameDreamingNexus;

  /// No description provided for @missionNameEternumTide.
  ///
  /// In en, this message translates to:
  /// **'Eternum Tide'**
  String get missionNameEternumTide;

  /// No description provided for @missionNameAncestorCall.
  ///
  /// In en, this message translates to:
  /// **'Ancestor Call'**
  String get missionNameAncestorCall;

  /// No description provided for @missionNameQuietApocalypse.
  ///
  /// In en, this message translates to:
  /// **'Quiet Apocalypse'**
  String get missionNameQuietApocalypse;

  /// No description provided for @missionNameBlackVault.
  ///
  /// In en, this message translates to:
  /// **'Black Vault'**
  String get missionNameBlackVault;

  /// No description provided for @missionNameForbiddenAsterism.
  ///
  /// In en, this message translates to:
  /// **'Forbidden Asterism'**
  String get missionNameForbiddenAsterism;

  /// No description provided for @missionNameHiddenSixthSun.
  ///
  /// In en, this message translates to:
  /// **'Hidden Sixth Sun'**
  String get missionNameHiddenSixthSun;

  /// No description provided for @missionNameRedactedProphecy.
  ///
  /// In en, this message translates to:
  /// **'Redacted Prophecy'**
  String get missionNameRedactedProphecy;

  /// No description provided for @missionNameSilentEclipse.
  ///
  /// In en, this message translates to:
  /// **'Silent Eclipse'**
  String get missionNameSilentEclipse;

  /// No description provided for @missionNameCipherChoir.
  ///
  /// In en, this message translates to:
  /// **'Cipher Choir'**
  String get missionNameCipherChoir;

  /// No description provided for @missionNameVaultOfNone.
  ///
  /// In en, this message translates to:
  /// **'Vault of None'**
  String get missionNameVaultOfNone;

  /// No description provided for @missionNameNullCrown.
  ///
  /// In en, this message translates to:
  /// **'Null Crown'**
  String get missionNameNullCrown;

  /// No description provided for @missionNameGhostAlgorithm.
  ///
  /// In en, this message translates to:
  /// **'Ghost Algorithm'**
  String get missionNameGhostAlgorithm;

  /// No description provided for @missionNameLastArchive.
  ///
  /// In en, this message translates to:
  /// **'Last Archive'**
  String get missionNameLastArchive;

  /// No description provided for @missionNameParadoxGarden.
  ///
  /// In en, this message translates to:
  /// **'Paradox Garden'**
  String get missionNameParadoxGarden;

  /// No description provided for @missionNameShroudedKeystone.
  ///
  /// In en, this message translates to:
  /// **'Shrouded Keystone'**
  String get missionNameShroudedKeystone;

  /// No description provided for @missionNameEmptyThrone.
  ///
  /// In en, this message translates to:
  /// **'Empty Throne'**
  String get missionNameEmptyThrone;

  /// No description provided for @missionNameSecretChord.
  ///
  /// In en, this message translates to:
  /// **'Secret Chord'**
  String get missionNameSecretChord;

  /// No description provided for @missionNameWhisperedZero.
  ///
  /// In en, this message translates to:
  /// **'Whispered Zero'**
  String get missionNameWhisperedZero;

  /// No description provided for @missionNameObscuraPact.
  ///
  /// In en, this message translates to:
  /// **'Obscura Pact'**
  String get missionNameObscuraPact;

  /// No description provided for @missionNameUnknownVector.
  ///
  /// In en, this message translates to:
  /// **'Unknown Vector'**
  String get missionNameUnknownVector;

  /// No description provided for @missionNamePaleLattice.
  ///
  /// In en, this message translates to:
  /// **'Pale Lattice'**
  String get missionNamePaleLattice;

  /// No description provided for @missionNameVeiledGenesis.
  ///
  /// In en, this message translates to:
  /// **'Veiled Genesis'**
  String get missionNameVeiledGenesis;

  /// No description provided for @missionObjScoutPerimeter.
  ///
  /// In en, this message translates to:
  /// **'Scout the perimeter'**
  String get missionObjScoutPerimeter;

  /// No description provided for @missionObjRetrieveSupplies.
  ///
  /// In en, this message translates to:
  /// **'Retrieve the supplies'**
  String get missionObjRetrieveSupplies;

  /// No description provided for @missionObjCalmBeast.
  ///
  /// In en, this message translates to:
  /// **'Calm the beast'**
  String get missionObjCalmBeast;

  /// No description provided for @missionObjEscortCaravan.
  ///
  /// In en, this message translates to:
  /// **'Escort the caravan'**
  String get missionObjEscortCaravan;

  /// No description provided for @missionObjRecoverRelic.
  ///
  /// In en, this message translates to:
  /// **'Recover the relic'**
  String get missionObjRecoverRelic;

  /// No description provided for @missionObjRepairDefenses.
  ///
  /// In en, this message translates to:
  /// **'Repair the defenses'**
  String get missionObjRepairDefenses;

  /// No description provided for @missionObjDeliverMessage.
  ///
  /// In en, this message translates to:
  /// **'Deliver the message'**
  String get missionObjDeliverMessage;

  /// No description provided for @missionObjCleanseShrine.
  ///
  /// In en, this message translates to:
  /// **'Cleanse the shrine'**
  String get missionObjCleanseShrine;

  /// No description provided for @missionObjExtinguishFires.
  ///
  /// In en, this message translates to:
  /// **'Extinguish the fires'**
  String get missionObjExtinguishFires;

  /// No description provided for @missionObjGatherHerbs.
  ///
  /// In en, this message translates to:
  /// **'Gather rare herbs'**
  String get missionObjGatherHerbs;

  /// No description provided for @missionObjInvestigateRuins.
  ///
  /// In en, this message translates to:
  /// **'Investigate the ruins'**
  String get missionObjInvestigateRuins;

  /// No description provided for @missionObjSecurePassage.
  ///
  /// In en, this message translates to:
  /// **'Secure the passage'**
  String get missionObjSecurePassage;

  /// No description provided for @missionObjRescueSurvivor.
  ///
  /// In en, this message translates to:
  /// **'Rescue the survivor'**
  String get missionObjRescueSurvivor;

  /// No description provided for @missionObjTrackFootprints.
  ///
  /// In en, this message translates to:
  /// **'Track the footprints'**
  String get missionObjTrackFootprints;

  /// No description provided for @missionObjDefuseTrap.
  ///
  /// In en, this message translates to:
  /// **'Defuse the trap'**
  String get missionObjDefuseTrap;

  /// No description provided for @missionObjReinforceGate.
  ///
  /// In en, this message translates to:
  /// **'Reinforce the gate'**
  String get missionObjReinforceGate;

  /// No description provided for @missionObjSilenceLookout.
  ///
  /// In en, this message translates to:
  /// **'Silence the lookout'**
  String get missionObjSilenceLookout;

  /// No description provided for @missionObjSabotageForge.
  ///
  /// In en, this message translates to:
  /// **'Sabotage the forge'**
  String get missionObjSabotageForge;

  /// No description provided for @missionObjSealRift.
  ///
  /// In en, this message translates to:
  /// **'Seal the rift'**
  String get missionObjSealRift;

  /// No description provided for @missionObjMapCaverns.
  ///
  /// In en, this message translates to:
  /// **'Map the caverns'**
  String get missionObjMapCaverns;

  /// No description provided for @missionObjHarvestCrystals.
  ///
  /// In en, this message translates to:
  /// **'Harvest crystals'**
  String get missionObjHarvestCrystals;

  /// No description provided for @missionObjStabilizeWard.
  ///
  /// In en, this message translates to:
  /// **'Stabilize the ward'**
  String get missionObjStabilizeWard;

  /// No description provided for @missionObjRallyVillagers.
  ///
  /// In en, this message translates to:
  /// **'Rally the villagers'**
  String get missionObjRallyVillagers;

  /// No description provided for @missionObjHuntAlpha.
  ///
  /// In en, this message translates to:
  /// **'Hunt the alpha'**
  String get missionObjHuntAlpha;

  /// No description provided for @missionObjCaptureOutlaw.
  ///
  /// In en, this message translates to:
  /// **'Capture the outlaw'**
  String get missionObjCaptureOutlaw;

  /// No description provided for @missionObjGuardRitual.
  ///
  /// In en, this message translates to:
  /// **'Guard the ritual'**
  String get missionObjGuardRitual;

  /// No description provided for @missionObjPurgeCorruption.
  ///
  /// In en, this message translates to:
  /// **'Purge the corruption'**
  String get missionObjPurgeCorruption;

  /// No description provided for @missionObjCollectSpecimens.
  ///
  /// In en, this message translates to:
  /// **'Collect specimens'**
  String get missionObjCollectSpecimens;

  /// No description provided for @missionObjNegotiateTruce.
  ///
  /// In en, this message translates to:
  /// **'Negotiate a truce'**
  String get missionObjNegotiateTruce;

  /// No description provided for @missionObjTestPrototype.
  ///
  /// In en, this message translates to:
  /// **'Test the prototype'**
  String get missionObjTestPrototype;

  /// No description provided for @missionObjFortifyWalls.
  ///
  /// In en, this message translates to:
  /// **'Fortify the walls'**
  String get missionObjFortifyWalls;

  /// No description provided for @missionObjSetAmbush.
  ///
  /// In en, this message translates to:
  /// **'Set an ambush'**
  String get missionObjSetAmbush;

  /// No description provided for @missionObjBrewRemedy.
  ///
  /// In en, this message translates to:
  /// **'Brew a remedy'**
  String get missionObjBrewRemedy;

  /// No description provided for @missionObjTrainMilitia.
  ///
  /// In en, this message translates to:
  /// **'Train the militia'**
  String get missionObjTrainMilitia;

  /// No description provided for @missionObjDispelHex.
  ///
  /// In en, this message translates to:
  /// **'Dispel the hex'**
  String get missionObjDispelHex;

  /// No description provided for @missionObjDecodeRunes.
  ///
  /// In en, this message translates to:
  /// **'Decode the runes'**
  String get missionObjDecodeRunes;

  /// No description provided for @missionObjCleanseWell.
  ///
  /// In en, this message translates to:
  /// **'Cleanse the well'**
  String get missionObjCleanseWell;

  /// No description provided for @missionObjProtectArtifact.
  ///
  /// In en, this message translates to:
  /// **'Protect the artifact'**
  String get missionObjProtectArtifact;

  /// No description provided for @missionObjChaseSmugglers.
  ///
  /// In en, this message translates to:
  /// **'Chase the smugglers'**
  String get missionObjChaseSmugglers;

  /// No description provided for @missionObjBindSpirit.
  ///
  /// In en, this message translates to:
  /// **'Bind the spirit'**
  String get missionObjBindSpirit;

  /// No description provided for @missionObjShieldConvoy.
  ///
  /// In en, this message translates to:
  /// **'Shield the convoy'**
  String get missionObjShieldConvoy;

  /// No description provided for @missionObjPatrolRamparts.
  ///
  /// In en, this message translates to:
  /// **'Patrol the ramparts'**
  String get missionObjPatrolRamparts;

  /// No description provided for @missionObjSilenceBells.
  ///
  /// In en, this message translates to:
  /// **'Silence the bells'**
  String get missionObjSilenceBells;

  /// No description provided for @missionObjCageBeasts.
  ///
  /// In en, this message translates to:
  /// **'Cage the beasts'**
  String get missionObjCageBeasts;

  /// No description provided for @missionObjEscortScholars.
  ///
  /// In en, this message translates to:
  /// **'Escort the scholars'**
  String get missionObjEscortScholars;

  /// No description provided for @missionObjClearDebris.
  ///
  /// In en, this message translates to:
  /// **'Clear the debris'**
  String get missionObjClearDebris;

  /// No description provided for @missionObjRetrieveBlueprints.
  ///
  /// In en, this message translates to:
  /// **'Retrieve the blueprints'**
  String get missionObjRetrieveBlueprints;

  /// No description provided for @missionObjChartStorm.
  ///
  /// In en, this message translates to:
  /// **'Chart the storm'**
  String get missionObjChartStorm;

  /// No description provided for @missionObjAnchorLeyline.
  ///
  /// In en, this message translates to:
  /// **'Anchor the leyline'**
  String get missionObjAnchorLeyline;

  /// No description provided for @missionObjSalvageCargo.
  ///
  /// In en, this message translates to:
  /// **'Salvage the cargo'**
  String get missionObjSalvageCargo;

  /// No description provided for @missionObjSecureSummit.
  ///
  /// In en, this message translates to:
  /// **'Secure the summit'**
  String get missionObjSecureSummit;

  /// No description provided for @missionObjPurgeSpores.
  ///
  /// In en, this message translates to:
  /// **'Purge the spores'**
  String get missionObjPurgeSpores;

  /// No description provided for @missionObjHuntShadows.
  ///
  /// In en, this message translates to:
  /// **'Hunt the shadows'**
  String get missionObjHuntShadows;

  /// No description provided for @missionObjBolsterMorale.
  ///
  /// In en, this message translates to:
  /// **'Bolster morale'**
  String get missionObjBolsterMorale;

  /// No description provided for @missionObjRechargeWards.
  ///
  /// In en, this message translates to:
  /// **'Recharge the wards'**
  String get missionObjRechargeWards;

  /// No description provided for @missionObjDismantleTotems.
  ///
  /// In en, this message translates to:
  /// **'Dismantle the totems'**
  String get missionObjDismantleTotems;

  /// No description provided for @missionObjEscortRefugees.
  ///
  /// In en, this message translates to:
  /// **'Escort the refugees'**
  String get missionObjEscortRefugees;

  /// No description provided for @missionObjScoutSky.
  ///
  /// In en, this message translates to:
  /// **'Scout the sky'**
  String get missionObjScoutSky;

  /// No description provided for @missionObjPlugFissure.
  ///
  /// In en, this message translates to:
  /// **'Plug the fissure'**
  String get missionObjPlugFissure;

  /// No description provided for @missionObjDismantleBeacon.
  ///
  /// In en, this message translates to:
  /// **'Dismantle the beacon'**
  String get missionObjDismantleBeacon;

  /// No description provided for @missionObjRebuildShrine.
  ///
  /// In en, this message translates to:
  /// **'Rebuild the shrine'**
  String get missionObjRebuildShrine;

  /// No description provided for @missionObjCalmCrowd.
  ///
  /// In en, this message translates to:
  /// **'Calm the crowd'**
  String get missionObjCalmCrowd;

  /// No description provided for @missionObjMarkTargets.
  ///
  /// In en, this message translates to:
  /// **'Mark the targets'**
  String get missionObjMarkTargets;

  /// No description provided for @missionObjCollectEssence.
  ///
  /// In en, this message translates to:
  /// **'Collect essence'**
  String get missionObjCollectEssence;

  /// No description provided for @missionObjQuenchForges.
  ///
  /// In en, this message translates to:
  /// **'Quench the forges'**
  String get missionObjQuenchForges;

  /// No description provided for @missionObjFortifyCamp.
  ///
  /// In en, this message translates to:
  /// **'Fortify the camp'**
  String get missionObjFortifyCamp;

  /// No description provided for @missionObjTraceLeylines.
  ///
  /// In en, this message translates to:
  /// **'Trace the leylines'**
  String get missionObjTraceLeylines;

  /// No description provided for @missionObjCalibrateRunes.
  ///
  /// In en, this message translates to:
  /// **'Calibrate the runes'**
  String get missionObjCalibrateRunes;

  /// No description provided for @missionObjGuardArchives.
  ///
  /// In en, this message translates to:
  /// **'Guard the archives'**
  String get missionObjGuardArchives;

  /// No description provided for @missionObjDocumentFindings.
  ///
  /// In en, this message translates to:
  /// **'Document the findings'**
  String get missionObjDocumentFindings;

  /// No description provided for @missionObjCraftFocus.
  ///
  /// In en, this message translates to:
  /// **'Craft a focus'**
  String get missionObjCraftFocus;

  /// No description provided for @missionObjRefineOre.
  ///
  /// In en, this message translates to:
  /// **'Refine the ore'**
  String get missionObjRefineOre;

  /// No description provided for @missionObjStealPlans.
  ///
  /// In en, this message translates to:
  /// **'Steal the plans'**
  String get missionObjStealPlans;

  /// No description provided for @missionObjPlantDecoys.
  ///
  /// In en, this message translates to:
  /// **'Plant decoys'**
  String get missionObjPlantDecoys;

  /// Label for item effect duration
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get itemEffectsDescriberLabelDuration;

  /// Title for item effect stats section
  ///
  /// In en, this message translates to:
  /// **'Equiupment Stats'**
  String get itemEffectsDescriberTitleEquipmentStats;

  /// Label for creature level abbreviation
  ///
  /// In en, this message translates to:
  /// **'Lv.'**
  String get creatureDetailedContainerLabelLevelAbbr;

  /// Label for exp bar bonus prefix
  ///
  /// In en, this message translates to:
  /// **'+ '**
  String get animatedExpBarLabelPlus;

  /// Label for exp bar level suffix
  ///
  /// In en, this message translates to:
  /// **' Lv.'**
  String get animatedExpBarLabelLevelSuffix;

  /// Title for required items section
  ///
  /// In en, this message translates to:
  /// **'Items needed'**
  String get craftingDetailScreenTitleItemsNeeded;

  /// Label for success chance
  ///
  /// In en, this message translates to:
  /// **'Success Chance'**
  String get craftingDetailScreenLabelSuccessChance;

  /// Description for empty blueprints state
  ///
  /// In en, this message translates to:
  /// **'no blueprints learned yet'**
  String get craftingScreenDescriptionNoBlueprints;

  /// Label for active enhancer bonus prefix
  ///
  /// In en, this message translates to:
  /// **'+'**
  String get openEggScreenLabelPlus;

  /// Description for already learned blueprint
  ///
  /// In en, this message translates to:
  /// **'You already learned this blueprint'**
  String get itemActionBtnsDescriptionAlreadyLearnedBlueprint;

  /// Description for no available eggs
  ///
  /// In en, this message translates to:
  /// **'No available eggs'**
  String get itemActionBtnsDescriptionNoAvailableEggs;

  /// Label for locked edge state
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get edgeDetailContainerLabelLocked;

  /// Description for traveling state
  ///
  /// In en, this message translates to:
  /// **'Currently Traveling'**
  String get nodeDetailContainerDescriptionCurrentlyTraveling;

  /// Label for arrival time
  ///
  /// In en, this message translates to:
  /// **'Arrives in'**
  String get travelingContainerLabelArrivesIn;

  /// Label for speed in map detail
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get userMapDetailContainerLabelSpeed;

  /// Label for loadout in map detail
  ///
  /// In en, this message translates to:
  /// **'Loadout'**
  String get userMapDetailContainerLabelLoadout;

  /// Label for creature level abbreviation
  ///
  /// In en, this message translates to:
  /// **'Lv. '**
  String get collectionCreatureDetailLabelLevelAbbr;

  /// Label for experience separator
  ///
  /// In en, this message translates to:
  /// **' / '**
  String get creatureExpBarLabelSeparator;

  /// Label for battle costs
  ///
  /// In en, this message translates to:
  /// **'costs:'**
  String get progressiveBattleScreenLabelCosts;

  /// Label for stamina cost
  ///
  /// In en, this message translates to:
  /// **'stamina:'**
  String get progressiveBattleScreenLabelStamina;

  /// Label for battle level
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get battleOverviewContainerLabelLevel;

  /// Label for combat power abbreviation
  ///
  /// In en, this message translates to:
  /// **'Cp.'**
  String get battleOverviewContainerLabelCombatPowerAbbr;

  /// Title for rewards section
  ///
  /// In en, this message translates to:
  /// **'Rewards'**
  String get battleOverviewContainerTitleRewards;

  /// Label for experience reward
  ///
  /// In en, this message translates to:
  /// **'Exp: '**
  String get battleOverviewContainerLabelExp;

  /// Description for additional rewards
  ///
  /// In en, this message translates to:
  /// **'You will also get:'**
  String get battleOverviewContainerDescriptionAlsoGet;

  /// Description for investigated mission
  ///
  /// In en, this message translates to:
  /// **'You have investigated this mission'**
  String get missionDetailScreenDescriptionInvestigated;

  /// Description for ongoing mission
  ///
  /// In en, this message translates to:
  /// **'You are currently investigating this mission'**
  String get missionDetailScreenDescriptionInvestigating;

  /// Title for objectives section
  ///
  /// In en, this message translates to:
  /// **'Objectives'**
  String get missionDetailScreenTitleObjectives;

  /// Label for mission experience reward
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get missionDetailScreenLabelExperience;

  /// Label for mission emberstone reward
  ///
  /// In en, this message translates to:
  /// **'Emberstone'**
  String get missionDetailScreenLabelEmberstone;

  /// Description for additional mission rewards
  ///
  /// In en, this message translates to:
  /// **'You will also get!'**
  String get missionDetailScreenDescriptionAlsoGet;

  /// Label for loadout combat power abbreviation
  ///
  /// In en, this message translates to:
  /// **'Cp.'**
  String get userLoadoutSectionLabelCombatPowerAbbr;

  /// Label for objective combat power abbreviation
  ///
  /// In en, this message translates to:
  /// **'Cp. '**
  String get missionObjectiveContainerLabelCombatPowerAbbr;

  /// Label for success rate percent suffix
  ///
  /// In en, this message translates to:
  /// **' %'**
  String get missionResultMiddleContainerLabelPercentSuffix;

  /// Label for mission combat power abbreviation
  ///
  /// In en, this message translates to:
  /// **'Cp.'**
  String get missionContainerLabelCombatPowerAbbr;

  /// Label for mission duration
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get missionInfoContainerLabelDuration;

  /// Label for mission stamina
  ///
  /// In en, this message translates to:
  /// **'Stamina'**
  String get missionInfoContainerLabelStamina;

  /// Label for mission validity duration
  ///
  /// In en, this message translates to:
  /// **'Valid for'**
  String get missionInfoContainerLabelValidFor;

  /// Label for mission combat power abbreviation
  ///
  /// In en, this message translates to:
  /// **'Cp'**
  String get missionInfoContainerLabelCombatPowerAbbr;

  /// Label for active enhancer bonus prefix
  ///
  /// In en, this message translates to:
  /// **'+'**
  String get activeEnhancersContainerLabelPlus;

  /// Label for creature styles boost percent
  ///
  /// In en, this message translates to:
  /// **'5 %'**
  String get creatureStylesBsLabelBoostPercent;

  /// Label for trait scope
  ///
  /// In en, this message translates to:
  /// **'applies to'**
  String get traitDetailBsLabelAppliesTo;

  /// Label for loadout stat bonus prefix
  ///
  /// In en, this message translates to:
  /// **'+'**
  String get loadoutStatsBsLabelPlus;

  /// Label for loadout combat power abbreviation
  ///
  /// In en, this message translates to:
  /// **'Cp.'**
  String get loadoutStatsBsLabelCombatPowerAbbr;

  /// Title for rename loadout dialog
  ///
  /// In en, this message translates to:
  /// **'Rename loadout'**
  String get selectLoadoutBsTitleRenameLoadout;

  /// Label for save action
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get selectLoadoutBsLabelSave;

  /// Label for loadout combat power abbreviation
  ///
  /// In en, this message translates to:
  /// **'Cp.'**
  String get selectLoadoutBsLabelCombatPowerAbbr;

  /// Label for locked loadout slot
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get selectLoadoutBsLabelLocked;

  /// Description for buying an additional loadout slot
  ///
  /// In en, this message translates to:
  /// **'Buy additional Loadout slot:'**
  String get selectLoadoutBsDescriptionBuyAdditionalSlot;

  /// Title for active traits section
  ///
  /// In en, this message translates to:
  /// **'Active Traits'**
  String get homeScreenTitleActiveTraits;

  /// Description for no active traits
  ///
  /// In en, this message translates to:
  /// **'No active traits'**
  String get homeScreenDescriptionNoActiveTraits;

  /// Title for hatching eggs section
  ///
  /// In en, this message translates to:
  /// **'Player\'s hatching eggs'**
  String get hatchingEggsSectionTitlePlayersHatchingEggs;

  /// Label for open egg action
  ///
  /// In en, this message translates to:
  /// **'Open!'**
  String get hatchingEggsSectionLabelOpen;

  /// Title for energy section
  ///
  /// In en, this message translates to:
  /// **'Energy'**
  String get userEnergySectionTitleEnergy;

  /// Title for missions section
  ///
  /// In en, this message translates to:
  /// **'Missions'**
  String get missionSectionTitleMissions;

  /// Label for available missions count
  ///
  /// In en, this message translates to:
  /// **'Available Missions: '**
  String get missionsSectionLabelAvailableMissions;

  /// Label for test entry 1
  ///
  /// In en, this message translates to:
  /// **'test 1'**
  String get accountScreenLabelTest1;

  /// Label for test entry 2
  ///
  /// In en, this message translates to:
  /// **'test 2'**
  String get accountScreenLabelTest2;

  /// Label for test entry 3
  ///
  /// In en, this message translates to:
  /// **'test 3'**
  String get accountScreenLabelTest3;

  /// Label for emberstone reward
  ///
  /// In en, this message translates to:
  /// **'Emberstone'**
  String get battleResultItemsScreenStateLabelEmberstone;

  /// Label for experience bonus prefix
  ///
  /// In en, this message translates to:
  /// **'+'**
  String get creatureExpOverviewLabelPlus;

  /// Label for creature level abbreviation
  ///
  /// In en, this message translates to:
  /// **'Lv. '**
  String get loadoutCollectionDetailPanelLabelLevelAbbr;

  /// Label for creature level abbreviation
  ///
  /// In en, this message translates to:
  /// **'Lv. '**
  String get creatureStatsContainerLabelLevelAbbr;

  /// Description for empty loadout
  ///
  /// In en, this message translates to:
  /// **'No creatures in Loadout!'**
  String get battleScreenDescriptionNoCreaturesInLoadout;

  /// Label for experience
  ///
  /// In en, this message translates to:
  /// **'Exp'**
  String get creaturesUpdateOverviewLabelExp;

  /// Label for combat power abbreviation
  ///
  /// In en, this message translates to:
  /// **'Cp.'**
  String get fightingCreatureContainerLabelCombatPowerAbbr;

  /// Title for victory state
  ///
  /// In en, this message translates to:
  /// **'Victory!'**
  String get battleResultContainerTitleVictory;

  /// Label for experience reward
  ///
  /// In en, this message translates to:
  /// **'Exp: '**
  String get battleResultContainerLabelExp;

  /// Title for rewards section
  ///
  /// In en, this message translates to:
  /// **'Rewards'**
  String get battleResultContainerTitleRewards;

  /// Title for defeat state
  ///
  /// In en, this message translates to:
  /// **'Defeat'**
  String get battleResultContainerTitleDefeat;

  /// Description for defeat encouragement
  ///
  /// In en, this message translates to:
  /// **'Dont worry, you will get it next time!'**
  String get battleResultContainerDescriptionEncouragement;

  /// Label for battle costs
  ///
  /// In en, this message translates to:
  /// **'costs:'**
  String get midlleContainerLabelCosts;

  /// Label for stamina cost
  ///
  /// In en, this message translates to:
  /// **'stamina:'**
  String get midlleContainerLabelStamina;

  /// Label for success rate percent suffix
  ///
  /// In en, this message translates to:
  /// **' %'**
  String get midlleContainerLabelPercentSuffix;

  /// Title of bottomsheet Item Detail
  ///
  /// In en, this message translates to:
  /// **'Item Detail'**
  String get itemDetailBsTitle;

  /// Label of: Map
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get itemActionBtnLabelMap;

  /// Title of bottomsheet Battle Effect Detail
  ///
  /// In en, this message translates to:
  /// **'Battle Effect Detail'**
  String get battleEffectDetailBsTitle;

  /// Label of: bsTraitExtractAvailableCreature
  ///
  /// In en, this message translates to:
  /// **'Available creatures'**
  String get bsTraitExtractAvailableCreature;

  /// Label of: bsTraitExtractNoCreatureTrait
  ///
  /// In en, this message translates to:
  /// **'No creatures with this trait'**
  String get bsTraitExtractNoCreatureTrait;

  /// Label of: bsTraitExtractYouWillGet
  ///
  /// In en, this message translates to:
  /// **'You will get'**
  String get bsTraitExtractYouWillGet;
}

class _LocDelegate extends LocalizationsDelegate<Loc> {
  const _LocDelegate();

  @override
  Future<Loc> load(Locale locale) {
    return SynchronousFuture<Loc>(lookupLoc(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['cs', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_LocDelegate old) => false;
}

Loc lookupLoc(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'cs':
      return LocCs();
    case 'en':
      return LocEn();
  }

  throw FlutterError(
      'Loc.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
