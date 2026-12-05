// Pokemon Gen III file format parser. Some definitions are specific to FireRed / LeafGreen.
// File format spec taken from: https://bulbapedia.bulbagarden.net/wiki/Save_data_structure_(Generation_III)
// Note that strings use Pokemon's proprietary encoding, decode them with: https://github.com/ofasgard/pokeparser/blob/main/poketext.py

// Custom formatter used to correctly display Pokemon-encoded names.

import std.io;

struct Pokechar {
    // Represents a single character in a PKMN string.
    char raw;
}[[format("pokechar_formatter")]];

fn pokechar_formatter(Pokechar encoded) {
	// Function used to format a PKMN character as an ASCII character. Untranslatable characters are rendered as '?'.
	// This function must return an ImHex string ("str") value.
    char d;
    
    match (encoded.raw) {
        (0x00): d = ' ';
        (0x01): d = 'A';
        (0x02): d = 'A';
        (0x03): d = 'A';
        (0x04): d = 'C';
        (0x05): d = 'E';
        (0x06): d = 'E';
        (0x07): d = 'E';
        (0x08): d = 'E';
        (0x09): d = 'I';
        (0x0A): d = '?';
        (0x0B): d = 'I';
        (0x0C): d = 'I';
        (0x0D): d = 'O';
        (0x0E): d = 'O';
        (0x0F): d = 'O';
        (0x10): d = '?';
        (0x11): d = 'U';
        (0x12): d = 'U';
        (0x13): d = 'U';
        (0x14): d = 'n';
        (0x15): d = 'B';
        (0x16): d = 'a';
        (0x17): d = 'a';
        (0x18): d = '?';
        (0x19): d = 'c';
        (0x1A): d = 'e';
        (0x1B): d = 'e';
        (0x1C): d = 'e';
        (0x1D): d = 'e';
        (0x1E): d = 'i';
        (0x1F): d = '?';
        (0x20): d = 'i';
        (0x21): d = 'i';
        (0x22): d = 'o';
        (0x23): d = 'o';
        (0x24): d = 'o';
        (0x25): d = '?';
        (0x26): d = 'u';
        (0x27): d = 'u';
        (0x28): d = 'u';
        (0x29): d = 'n';
        (0x2A): d = '?';
        (0x2B): d = '?';
        (0x2C): d = '?';
        (0x2D): d = '&';
        (0x2E): d = '+';
        (0x2F): d = '?';
        (0x34): d = '?';
        (0x35): d = '=';
        (0x36): d = ';';
        (0x50): d = '?';
        (0x51): d = '?';
        (0x52): d = '?';
        (0x53): d = '?';
        (0x54): d = '?';
        (0x55): d = '?';
        (0x56): d = '?';
        (0x57): d = '?';
        (0x58): d = '?';
        (0x59): d = '?';
        (0x5A): d = 'I';
        (0x5B): d = '%';
        (0x5C): d = '(';
        (0x5D): d = ')';
        (0x5E): d = '?';
        (0x5F): d = '?';
        (0x68): d = 'a';
        (0x6F): d = 'i';
        (0x79): d = '?';
        (0x7A): d = '?';
        (0x7B): d = '?';
        (0x7C): d = '?';
        (0x7D): d = '*';
        (0x7E): d = '*';
        (0x7F): d = '*';
        (0x80): d = '*';
        (0x81): d = '*';
        (0x82): d = '*';
        (0x83): d = '*';
        (0x84): d = 'e';
        (0x85): d = '<';
        (0x86): d = '>';
        (0xA0): d = '?';
        (0xA1): d = '0';
        (0xA2): d = '1';
        (0xA3): d = '2';
        (0xA4): d = '3';
        (0xA5): d = '4';
        (0xA6): d = '5';
        (0xA7): d = '6';
        (0xA8): d = '7';
        (0xA9): d = '8';
        (0xAA): d = '9';
        (0xAB): d = '!';
        (0xAC): d = '?';
        (0xAD): d = '.';
        (0xAE): d = '-';
        (0xAF): d = '.';
        (0xB0): d = '.';
        (0xB1): d = '"';
        (0xB2): d = '"';
        (0xB3): d = '\'';
        (0xB4): d = '\'';
        (0xB5): d = 'M';
        (0xB6): d = 'F';
        (0xB7): d = '$';
        (0xB8): d = '\'';
        (0xB9): d = 'x';
        (0xBA): d = '/';
        (0xBB): d = 'A';
        (0xBC): d = 'B';
        (0xBD): d = 'C';
        (0xBE): d = 'D';
        (0xBF): d = 'E';
        (0xC0): d = 'F';
        (0xC1): d = 'G';
        (0xC2): d = 'H';
        (0xC3): d = 'I';
        (0xC4): d = 'J';
        (0xC5): d = 'K';
        (0xC6): d = 'L';
        (0xC7): d = 'M';
        (0xC8): d = 'N';
        (0xC9): d = 'O';
        (0xCA): d = 'P';
        (0xCB): d = 'Q';
        (0xCC): d = 'R';
        (0xCD): d = 'S';
        (0xCE): d = 'T';
        (0xCF): d = 'U';
        (0xD0): d = 'V';
        (0xD1): d = 'W';
        (0xD2): d = 'X';
        (0xD3): d = 'Y';
        (0xD4): d = 'Z';
        (0xD5): d = 'a';
        (0xD6): d = 'b';
        (0xD7): d = 'c';
        (0xD8): d = 'd';
        (0xD9): d = 'e';
        (0xDA): d = 'f';
        (0xDB): d = 'g';
        (0xDC): d = 'h';
        (0xDD): d = 'i';
        (0xDE): d = 'j';
        (0xDF): d = 'k';
        (0xE0): d = 'l';
        (0xE1): d = 'm';
        (0xE2): d = 'n';
        (0xE3): d = 'o';
        (0xE4): d = 'p';
        (0xE5): d = 'q';
        (0xE6): d = 'r';
        (0xE7): d = 's';
        (0xE8): d = 't';
        (0xE9): d = 'u';
        (0xEA): d = 'v';
        (0xEB): d = 'w';
        (0xEC): d = 'x';
        (0xED): d = 'y';
        (0xEE): d = 'z';
        (0xEF): d = '?';
        (0xF0): d = ':';
        (0xF1): d = 'A';
        (0xF2): d = 'O';
        (0xF3): d = 'U';
        (0xF4): d = 'a';
        (0xF5): d = 'o';
        (0xF6): d = 'u';
        (_):    d = '?';
    }
    
    return std::format("{}", d);
};

// Custom formatter used to automatically decrypt values protect by the "security key".

u8 global_security_key[4]; // TODO hardcoded
global_security_key[0] = 0x49;
global_security_key[1] = 0x83;
global_security_key[2] = 0x12;
global_security_key[3] = 0xAC;

struct EncryptedU32 {
	u8 raw[4];
}[[format("encrypted_u32_formatter")]];

fn encrypted_u32_formatter(EncryptedU32 encrypted) {
	u8 decrypted[4];
	
	for (u8 i = 0, i < 4, i += 1) {
		decrypted[i] = encrypted.raw[i] ^ global_security_key[i];
	}

	le u32 result;
	result += (decrypted[3] << 24);
	result += (decrypted[2] << 16);
	result += (decrypted[1] << 8);
	result += decrypted[0];
	
	return std::format("{} (decrypted)", result);
};

struct EncryptedU16 {
	u8 raw[2];
}[[format("encrypted_u16_formatter")]];

fn encrypted_u16_formatter(EncryptedU16 encrypted) {
	u8 decrypted[2];
	
	for (u8 i = 0, i < 2, i += 1) {
		decrypted[i] = encrypted.raw[i] ^ global_security_key[i];
	}

	le u16 result;
	result += (decrypted[1] << 8);
	result += decrypted[0];
	
	return std::format("{} (decrypted)", result);
};

// Data structure used to hold data about Pokemon.

struct PokemonData {
    le u32 personality;
    le u32 ot_id;
    le Pokechar nickname[10];
    le u8 language;
    le u8 misc_flags;
    le Pokechar ot_name[7];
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
    le u8 security_key[4] @ $ + 0xAF8; // Certain values are XOR-encrypted with this

    le Pokechar player_name[8];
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
    le EncryptedU16 item_quantity_encrypted;
};

struct InventorySection {
    le u8 team_size @ $ + 0x34;
    le PokemonData team_pokemon[6] @ $ + 0x38;
    le EncryptedU32 money @ $ + 0x290;
    le EncryptedU16 coins_encrypted @ $ + 0x294;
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
    le Pokechar nickname[10];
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
