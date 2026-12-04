// Pokemon Gen III file format parser. Some definitions are specific to FireRed / LeafGreen.
// File format spec taken from: https://bulbapedia.bulbagarden.net/wiki/Save_data_structure_(Generation_III)
// Note that strings use Pokemon's proprietary encoding, decode them with: https://github.com/ofasgard/pokeparser/blob/main/poketext.py

// Data structure used to hold data about Pokemon.

struct PokemonData {
    le u32 personality;
    le u32 ot_id;
    le char nickname[10];
    le u8 language;
    le u8 misc_flags;
    le char ot_name[7];
    le u8 markings;
    le u16 checksum;
    le u16 unknown_value;
    le u8 data[48];
    le u32 status_condition;
    le u8 level;
    le u8 mail_id;
    le u16 current_hp;
    le u16 total_hp;
    le u16 atk;
    le u16 def;
    le u16 spd;
    le u16 spatk;
    le u16 spdef;
};

// Patterns related to the "trainer info" section (ID 0).

bitfield TrainerId {
    public: 16;
    secret: 16;
};

struct TrainerPlaytime {
    le u16 hours;
    le u8 minutes;
    le u8 seconds;
    le u8 frames;
};

struct TrainerOptions {
    le u8 button_mode;
    le u8 text_options;
    le u8 other_options;
};

struct TrainerInfoSection {
    le u32 game_code @ $ + 0xAC;
    le u32 security_key @ $ + 0xAF8; // Certain values are XOR-encrypted with this

    le char player_name[8];
    le u8 player_gender;
    le u8 unknown_value;
    le TrainerId trainer_id;
    TrainerPlaytime playtime;
    TrainerOptions options;
} [[fixed_size(0xF80)]];

// Patterns related to the "inventory/team section" (ID 1).
// The game code and security key are specific to FR/LG.

struct ItemEntry {
    le u16 item_index;
    le u16 item_quantity_encrypted; // XOR with security key
};

struct InventorySection {
    le u8 team_size @ $ + 0x34;
    le PokemonData team_pokemon[6] @ $ + 0x38;
    le u32 money_encrypted @ $ + 0x290; // XOR with security key
    le u16 coins_encrypted @ $ + 0x294; // XOR with security key
    le ItemEntry pc_items[30] @ $ + 0x298;
    le ItemEntry pocket_items[42] @ $ + 0x310;
    le ItemEntry key_items[30] @ $ + 0x3B8;
    le ItemEntry ball_items[13] @ $ + 0x430;
    le ItemEntry tm_items[58] @ $ + 0x464;
    le ItemEntry berry_items[43] @ $ + 0x54C;
} [[fixed_size(0xF80)]];

// Patterns related to the save game block, which holds the 14 save game sections (unordered).
// Most of them are undocumented, we only parse the "trainer info" and "inventory" for FR/LG.

struct SaveGameSection {
    le u16 section_id @ $ + 0xFF4;
    le u16 section_checksum @ $ + 0xFF6;
    le u32 section_signature @ $ + 0xFF8;
    le u32 section_save_idx @ $ + 0xFFC;
    
    if (section_id == 0) {
        TrainerInfoSection trainer_section;
    }
    else if (section_id == 1) {
        InventorySection inventory_section;
    }
} [[fixed_size(0x1000)]];

struct SaveGameBlock {
    SaveGameSection sections[14];
} [[fixed_size(0xE000)]];

// Patterns related to the hall of fame block.

bitfield HOFPokedata {
    index: 9;
    level: 7;
};

struct HallOfFamePokemon {
    le u32 trainer_id;
    le u32 personality;
    le HOFPokedata pokedata;
    le char nickname[10];
} [[fixed_size(0x14)]];

struct HallOfFameBlock {
    HallOfFamePokemon pkmn[50];
} [[fixed_size(0x2000)]];

// Patterns related to the mystery gift and recorded battle block (stubs).

struct MysteryGiftBlock {} [[fixed_size(0x1000)]];
struct RecordedBattleBlock {} [[fixed_size(0x1000)]];

// Instantiation.

struct FireRedLeafGreenSaveGame {
    SaveGameBlock savegame_a @ $ + 0x0;
    SaveGameBlock savegame_b @ $ + 0xE000;
    HallOfFameBlock hof @ $ + 0x1C000;
    MysteryGiftBlock mystery @ $ + 0x1E000;
    RecordedBattleBlock battle @ $ + 0x1F000;
};

FireRedLeafGreenSaveGame savegame @ 0x0;