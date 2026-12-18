
#/bin/bash

# set -e
set -v

VERSION="5.0.10"
ZIPFILE="v$VERSION.zip"
pwd=$(pwd)
echo $pwd
if [[ $pwd != *"/src/ios" ]]; then
 echo "must run the script from within src/ios itself, cd into it and then run again"
 exit 1
fi

# download mixpanel-iphone code and copy over src, keeping the needed LICENSE
curl -Ls https://github.com/mixpanel/mixpanel-iphone/archive/$ZIPFILE -O $ZIPFILE
unzip $ZIPFILE
rm -f $ZIPFILE
mv Mixpanel Mixpanel_bak
mv mixpanel-iphone-$VERSION/Sources ./Mixpanel
mv Mixpanel_bak/LICENSE Mixpanel/
# v5 sources ship duplicate public headers (Include/) and a SwiftPM privacy manifest dir; the plugin only needs the flat files
rm -rf Mixpanel/Include Mixpanel/Mixpanel
rm -rf Mixpanel_bak
rm -rf mixpanel-iphone-$VERSION

# next steps: git add Mixpanel dir. 
# if any files are newely added or deleted then run "assetsHelper.js" and copy the output to plugin.xml as needed

# note: the old watchkit removal patch is no longer needed as of 5.x (all WatchKit code is guarded by TARGET_OS_WATCH)
