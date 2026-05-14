#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint flutter_voice_commands.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'flutter_voice_commands'
  s.version          = '0.0.2'
  s.summary          = 'Voice command recognition and processing for Flutter applications'
  s.description      = <<-DESC
Voice command recognition and processing for Flutter applications
                       DESC
  s.homepage         = 'https://github.com/Dhia-Bechattaoui/flutter_voice_commands'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Dhia Bechattaoui' => 'email@example.com' }
  s.source           = { :path => '.' }
  s.source_files     = 'Classes/**/*'
  s.dependency 'Flutter'
  s.platform         = :ios, '11.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version    = '5.0'
end
