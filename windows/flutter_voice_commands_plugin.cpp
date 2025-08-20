#include <flutter/plugin_registrar_windows.h>

#include "flutter_voice_commands_plugin.h"

namespace flutter_voice_commands {

// static
void FlutterVoiceCommandsPlugin::RegisterWithRegistrar(
    flutter::PluginRegistrarWindows* registrar) {
  auto channel =
      std::make_unique<flutter::MethodChannel<flutter::EncodableValue>>(
          registrar->messenger(), "flutter_voice_commands",
          &flutter::StandardMethodCodec::GetInstance());

  auto plugin = std::make_unique<FlutterVoiceCommandsPlugin>();

  channel->SetMethodCallHandler(
      [plugin_pointer = plugin.get()](const auto& call, auto result) {
        plugin_pointer->HandleMethodCall(call, std::move(result));
      });

  registrar->AddPlugin(std::move(plugin));
}

FlutterVoiceCommandsPlugin::FlutterVoiceCommandsPlugin() {}

FlutterVoiceCommandsPlugin::~FlutterVoiceCommandsPlugin() {}

void FlutterVoiceCommandsPlugin::HandleMethodCall(
    const flutter::MethodCall<flutter::EncodableValue>& method_call,
    std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result) {
  if (method_call.method_name().compare("getPlatformVersion") == 0) {
    result->Success(flutter::EncodableValue("Windows"));
  } else {
    result->NotImplemented();
  }
}

}  // namespace flutter_voice_commands
