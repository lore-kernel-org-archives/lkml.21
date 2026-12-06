Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556476;
	b=36wT1l+o0fr06qpe7Ck3Oh/LZA3wVZrpitSHdSx5Gq0Ihg2ZW0Ax7d/ZXg/va4d70cDp
	 gXadO/6gyx7ayql8BFd7RV3kUHayNEeucNdQ7GwUV1FLJJqcgTHxNwQdrL+B1pJMozJ++
	 Z3o/drqWg4G0KiEUF28t0zJwapRxWL7LDNcP+ivUlEhgWUvwCNxFaF2CE/KM/Krr5Gw3N
	 Sdgdfu+wEpLVIZ6t88Nh+ot3jPJ4fOt2aESjB55afPvYoDp7KjoyQRrzU6+XT0EAG4Tpy
	 9keEhjhmFXEDhs2Wui9O6PoVOCalZZSvmiJQQmUh/N1+fDGIovOArTVBpVxJBVmSP2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556476;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=GteHu42lZIpLqAykokex+A65VOzwzHu5SmyXJ1y5/W0=;
	b=LVurEqriZW0dc+mxrOuvRpAZhA3yzSjfxSJXXHV+7REl9YNBjzWVsiG0f7EhOqlYrExb
	 Cc5+8Mqta1hZJfb3FYmzcoJKTz5VER0sgwLE7BT0cbeK/l6RwwOQ6wbmOiighlbHRI8lQ
	 wGxf1BaFcD75Aig+FopEUHMAs9BFMNo8Hxtv7cD1P5ueuVgmCImCoEON844ayyw56uVBK
	 FwjMIEym4fkBNBbyZDmju/NPDwEt94Q1tAaBK4X2byymELCR+mDuuorrlqzH01MSII5dN
	 RJtfteD5kbSX0ss8Sz/csIoC6ZyIW3cdeDXmptlO6ZG95SKEI4hrh9jBaCeYLp2s8Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TRiUzlop;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55493606A334
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 11:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55493606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TRiUzlop
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556476; x=1828092476;
  h=date:from:to:cc:subject:message-id;
  bh=GteHu42lZIpLqAykokex+A65VOzwzHu5SmyXJ1y5/W0=;
  b=TRiUzlopZv5mar0hGkwFdAbr0sCTAf/aR44j1A6O5eDEOIvtaGPvjNuZ
   m/ynvhEtplMedchva3uAXpeXSFmrBUkgLym1A5ho9BZBEbI+PQS9F0l/e
   8UASVro8pBWSLycVbRCC2q4BgYGOOXLC3st8/AIibrcdclD01jbGsP0x7
   us2yIGD+AzhbJodOp4bvy8d9OEqwWBUIaJfgPZrQCvFcoUACzthWFpzSM
   VNzVxJ4Gfo596+bQ0BL+D/tADd/xA0FXYkkZYl8Q+tzDF0+ZZZkAvLpoP
   nI785vOMPjyfRl9BDVrCTn9ptYwc3Ti1LIzHBdIDd3/ScgjSrx1ftI4RA
   A==;
X-CSE-ConnectionGUID: VF7pZg1zQDeQEzgTKGmWzg==
X-CSE-MsgGUID: bBu9OUszRku4Hdkvb0GTGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498643"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498643"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:54 -0800
X-CSE-ConnectionGUID: 9IN+0PUcQvaZyF4Cj884sw==
X-CSE-MsgGUID: 6pTN9fUeRTin0tF48iS0AQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14804006"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:27:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPH-000000004u7-1Zuv;
	Sun, 06 Dec 2026 11:27:51 +0000
Date: Sun, 06 Dec 2026 12:27:47 +0100
From: kernel test robot <lkp@intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Philipp Zabel <p.zabel@pengutronix.de>
Subject: drivers/reset/core.c:870:25: sparse: sparse: incorrect type
 in initializer (different base types)
Message-ID: <20261204142756.NAoLhgsY-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 78ebbff6d1a05ffc2062d90231b4720618a57147 reset: handle removing supplier before consumers
date:   9 months ago
config: sparc-randconfig-r2300-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204142756.NAoLhgsY-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 14.4.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204142756.NAoLhgsY-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 78ebbff6d1a0 ("reset: handle removing supplier before consumers")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204142756.NAoLhgsY-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/reset/core.c:870:25: sparse: sparse: incorrect type in initializer (different base types) @@     expected void *__tmp @@     got struct reset_controller_dev * @@
   drivers/reset/core.c:870:25: sparse:     expected void *__tmp
   drivers/reset/core.c:870:25: sparse:     got struct reset_controller_dev *

vim +870 drivers/reset/core.c

   860	
   861	static void __reset_control_release(struct kref *kref)
   862	{
   863		struct reset_control *rstc = container_of(kref, struct reset_control,
   864							  refcnt);
   865		struct reset_controller_dev *rcdev;
   866	
   867		lockdep_assert_held(&reset_list_mutex);
   868	
   869		scoped_guard(srcu, &rstc->srcu) {
 > 870			rcdev = rcu_replace_pointer(rstc->rcdev, NULL, true);
   871			if (rcdev)
   872				reset_controller_remove(rcdev, rstc);
   873		}
   874	
   875		synchronize_srcu(&rstc->srcu);
   876		cleanup_srcu_struct(&rstc->srcu);
   877		kfree(rstc);
   878	}
   879	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
