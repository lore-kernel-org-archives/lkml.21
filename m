Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529920;
	b=ZfVmQ6ddGHbyxsjlD1+QxxtzGoCmyTmYfj63uOU6Wn04GzKGp++6s8+tP6hRo9937dAT
	 8u83mikw0eHTmdCX8rL/8czz9qmqspvehOxL2mu+iRzawNPm34vIAkUgaHbIodh8hvCdd
	 hhQfplgiH12Vxx19fx2lR4zyKvd0T0VbqQU9nWssabY1jcvzlm414bNlfQCMJ9T5M9pFN
	 WcbJ4akpg/meTJEIm+H5a3j2ozre+qO//r2d2QEBaFTt/rBOreepNOZ4jpyYKaTxFu94y
	 APJy2ILDFRx+Z2jW8Hz+r8uzPyfIz7T8arak4TwIfn67dek7/bU2qTZQo+QWN3kAihg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529920;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=r9nuPBs5mGilSRt3l5L2ER73NIlJrXfkTwPWMffqrSs=;
	b=X8aMKwyMblPyon375pBLqiJuWxp/wxe1ci/APU97c9UjVy1mQcba0G8ItXHBD6/K+vru
	 eGq/vgNe5+SEZKHeqIjfW9fA6d0VMGaOvC6HwcW2YdvSY4Imr56WdVsW/AUX8ZSJ7CH+W
	 06wK3NrJ8HNYMq2x/kRiqixGx4SP5ZrAZpp1uSjCJvnkVfp4sSdKmIfBYAod37RmvGxDg
	 S5PDaq2gcEqaFf58qGHqGTWD8Co9FyuOU5+Q4s3DO9GVJEnKgdlIPiotDQ8tR2NYAYk6M
	 iYNgccVqYk4Kzz/QooqENrBBcU+Vdttz5RhSEUuNPG1AyoPUvoDko4RT+dtprJsvGDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=Uszk7O+2;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455BD606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 455BD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=Uszk7O+2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=r9nuPBs5mGilSRt3l5L2ER73NIlJrXfkTwPWMffqrSs=;
  b=Uszk7O+2Z3K/zbfQPoieedY4jbDMrYqqOXYYDZriJaKAm50BeAt887mH
   qR9GJw6ZDRXDiswKJCcrNz8+wsR0j17+ZSW7W5EHtcNNMLgTGprd0FSzh
   yxHRHx4FP1DXF1CLSut+g6LFUvkj3/qFeuq4dOd4Nd7TSNGJ6m+yy0ViZ
   s=;
X-CSE-ConnectionGUID: VMo+WPFFRTG61P/jxguLww==
X-CSE-MsgGUID: w+0QdFIgSzyaBOLjdR8rhw==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,133,1794870000"; 
   d="scan'208";a="166661217"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 08:38:38 +0100
Date: Tue, 29 Dec 2026 08:38:37 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Johannes Berg <johannes.berg@intel.com>
cc: linux-kernel@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: net/wireless/reg.c:2480:1-20: reg_leave_invalid_chans_wk() asserts
 &wiphy->mtx is held but lacks __must_hold(&wiphy->mtx) or __must_hold_shared(&wiphy->mtx);
 check prototype (fwd)
Message-ID: <504331c4-586d-de2f-51ae-4afde3aa979@inria.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Using __must_hold allows clang to check the callsites.

julia

---------- Forwarded message ----------
Date: Tue, 29 Dec 2026 05:58:15 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: net/wireless/reg.c:2480:1-20: reg_leave_invalid_chans_wk() asserts
    &wiphy->mtx is held but lacks __must_hold(&wiphy->mtx) or
    __must_hold_shared(&wiphy->mtx); check prototype

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Johannes Berg <johannes.berg@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: f4e72e3758072d7b063e0d8b93419eb915b69c2c wifi: cfg80211: reduce RTNL holding in regulatory enforcement
date:   4 months ago
:::::: branch date: 11 hours ago
:::::: commit date: 4 months ago
config: mips-randconfig-r2107-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229055720.0s3z7il6-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: f4e72e375807 ("wifi: cfg80211: reduce RTNL holding in regulatory enforcement")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229055720.0s3z7il6-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> net/wireless/reg.c:2480:1-20: reg_leave_invalid_chans_wk() asserts &wiphy->mtx is held but lacks __must_hold(&wiphy->mtx) or __must_hold_shared(&wiphy->mtx); check prototype

vim +2480 net/wireless/reg.c

f4e72e3758072d Johannes Berg  2026-09-04  2474
f4e72e3758072d Johannes Berg  2026-09-04  2475  void reg_leave_invalid_chans_wk(struct wiphy *wiphy, struct wiphy_work *work)
f4e72e3758072d Johannes Berg  2026-09-04  2476  {
f4e72e3758072d Johannes Berg  2026-09-04  2477  	struct cfg80211_registered_device *rdev = wiphy_to_rdev(wiphy);
f4e72e3758072d Johannes Berg  2026-09-04  2478  	struct wireless_dev *wdev;
f4e72e3758072d Johannes Berg  2026-09-04  2479
f4e72e3758072d Johannes Berg  2026-09-04 @2480  	lockdep_assert_held(&wiphy->mtx);
f4e72e3758072d Johannes Berg  2026-09-04  2481
f4e72e3758072d Johannes Berg  2026-09-04  2482  	list_for_each_entry(wdev, &rdev->wiphy.wdev_list, list) {
f4e72e3758072d Johannes Berg  2026-09-04  2483  		if (reg_wdev_chan_valid(wiphy, wdev))
f4e72e3758072d Johannes Berg  2026-09-04  2484  			continue;
f4e72e3758072d Johannes Berg  2026-09-04  2485
f4e72e3758072d Johannes Berg  2026-09-04  2486  		/*
f4e72e3758072d Johannes Berg  2026-09-04  2487  		 * Tearing down NAN needs the RTNL for closing NAN_DATA
f4e72e3758072d Johannes Berg  2026-09-04  2488  		 * interfaces, handle that separately.
f4e72e3758072d Johannes Berg  2026-09-04  2489  		 */
f4e72e3758072d Johannes Berg  2026-09-04  2490  		if (wdev->iftype == NL80211_IFTYPE_NAN)
f4e72e3758072d Johannes Berg  2026-09-04  2491  			schedule_work(&rdev->reg_leave_nan_wk);
f4e72e3758072d Johannes Berg  2026-09-04  2492  		else
f4e72e3758072d Johannes Berg  2026-09-04  2493  			cfg80211_leave_locked(rdev, wdev, -1);
f4e72e3758072d Johannes Berg  2026-09-04  2494  	}
0e8ec738a71ee4 Miri Korenblit 2026-03-18  2495  }
ad932f046fbe98 Arik Nemtsov   2014-11-27  2496

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
