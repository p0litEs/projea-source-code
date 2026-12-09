module;

#include <string_view>

export module mod;

export import modapi;

export mod_v1::Description modDescribe() {
    mod_v1::Description d;
    return d;
}

export void modStart(const mod_v1::Client& client) {
    (void) client;
}

export void modPacket(const mod_v1::Client& client, const mod_v1::PacketEvent& event) {
    (void) client;
    (void) event;
}

export void modTick(const mod_v1::Client& client, const mod_v1::Tick& tick, mod_v1::Presentation& output) {
    (void) client;
    (void) tick;
    (void) output;
}

export void modStop(mod_v1::StopReason reason) {
    (void) reason;
}
