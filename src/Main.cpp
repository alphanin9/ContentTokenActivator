#include <RED4ext/RED4ext.hpp>
#include <RedLib.hpp>
#include <Config/ProjectTemplate.hpp>

using namespace Red;

RED4EXT_C_EXPORT bool RED4EXT_CALL Main(RED4ext::v1::PluginHandle aHandle, RED4ext::v1::EMainReason aReason,
                                        const RED4ext::v1::Sdk* aSdk)
{
    switch (aReason)
    {
    case v1::EMainReason::Load:
    {
        TypeInfoRegistrar::RegisterDiscovered();
        break;
    }
    case v1::EMainReason::Unload:
    {
        break;
    }
    }

    return true;
}

RED4EXT_C_EXPORT void RED4EXT_CALL Query(RED4ext::v1::PluginInfo* aInfo)
{
    aInfo->name = L"Content token activator";
    aInfo->author = L"not_alphanine";

        constexpr auto ModVersion = build::GetModVersion();

        aInfo->version =
            RED4EXT_V1_SEMVER_EX(static_cast<std::uint8_t>(ModVersion.major()), static_cast<std::uint8_t>(ModVersion.minor()),
                              static_cast<std::uint8_t>(ModVersion.patch()), RED4EXT_V1_SEMVER_PRERELEASE_TYPE_NONE,
                              0); // Set your version here.
        aInfo->runtime = RED4EXT_V1_RUNTIME_VERSION_INDEPENDENT;
        aInfo->sdk = RED4EXT_V1_SDK_VERSION_CURRENT;
}

RED4EXT_C_EXPORT uint32_t RED4EXT_CALL Supports()
{
    return RED4EXT_API_VERSION_1;
}
