cd arm64-build/

Qt6_DIR=/opt/qt/6.7.3/android_arm64_v8a /opt/qt/6.7.3/android_arm64_v8a/bin/qt-cmake -DQT_HOST_PATH=/opt/qt/6.7.3/gcc_64/ -DANDROID_ABI=arm64-v8a   -DANDROID_PLATFORM=android-28 -DCMAKE_TOOLCHAIN_FILE=/opt/android-ndk/build/cmake/android.toolchain.cmake  -DQT_DIR=/opt/qt/6.7.3/android_arm64_v8a/lib/cmake/Qt6/ -DCMAKE_FIND_ROOT_PATH="/opt/qt/6.7.3/android_arm64_v8a/" --debug-find -DBUILD_TOOLS=OFF -DBUILD_EXAMPLES=OFF -DBUILD_PLAYGROUND=OFF -DCMAKE_VERBOSE_MAKEFILE=on -DQT_VERSION_MAJOR=6 -DANDROID_SDK_ROOT=/opt/android-sdk/ -DCMAKE_INSTALL_PREFIX=/opt/qt/qskinny-arm64 ..


# hotfix 6.7.3/android_arm64-v8a/ with ndk r18 no c++17 suport
# include/QtCore/qtcore-config.h
# #define QT_FEATURE_cxx17_filesystem -1

# include/QtCore/qstringbuild.h:405
# comment function:
# operator%
