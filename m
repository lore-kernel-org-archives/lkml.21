Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798824414;
	b=GUUpVj/0qVxBnZV5XGm3rOUx9sLPCfy5AQLO3JzKHXLMHHxW3eXAS4AJOGdRufocceqV
	 PV0IMtM6NZKQbPwrfBJDA/fFe/SUjpwFVw/0wH6dl7HJhUwZXQwgsxy6y0ByKS/jjNQSa
	 lHLV2UAzEZ06pPLPUbgN8QzYtAZBOM+fsEdrKhQ2ySF0z0p8irkhscnwmjPWtPX6a99cB
	 OLHYtpiNeIcdKKNYAKcZz5ul094c8su7l3i6kq+Pr4+e5mfth146ENhgAetN2PXOrXLlq
	 jL2vAIbt7KoLvKA+tvx+Tx38din/Y9i7J/geF9ON74NED8UwiOXKue0wDJqgDUIMQ9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798824414;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=OKBqHmSgo5G1zxhy5JFBQG4llswTjhH8J/kVE6NJLeo=;
	b=4U7wndbZGTpl3POsOuwY6EKphWf/3VHGY30/s2va8KPC7QSz8JTB4Zpj5qzKwa5PsMsq
	 /gBtke1KyGiJR1nbpkThcl+llpnh5c4Lbxw32eoUCokHwFlvkK+bJMLkO00RRRwnhzp5Q
	 qSLIr9zcvhaWZvWFxkOFn5P9yjT06O+bI4KZ1mHfJ5MVj2FT6niNU6b6BshxFurb3REwg
	 zqPkv2U8UkU9hy0zWc/e1UyOb20iUrORhfvbagdLh2weykL+x/p5wZR75hmu/obtGZPxV
	 uNaa7GMBYfRE5vnhnUrx6S17ufKQWcbmna13FMbVloKWWuHLb+wo5nLTM5aLsp49M9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lOlzXe1M;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92140606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 17:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92140606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lOlzXe1M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798824413; x=1830360413;
  h=date:from:to:cc:subject:message-id;
  bh=OKBqHmSgo5G1zxhy5JFBQG4llswTjhH8J/kVE6NJLeo=;
  b=lOlzXe1M7aM9SEVzm67m8oCBQlw03Gh1RVo+13RfeGpoZftwpRhEvZKZ
   13CNzmU07dz83JGYowN8znn2ynbsQIBlH5uDbEd/Nw7XTq1ArktCtzEok
   HPsZAf1UtFIdDRelFhWsgTqwoy1vGcW1Ix/yash9HwSJARYby23T3tGsn
   TpZg+btagMG0ciL4QyP6hdv9Psn6blei9hh56Htt5u4EBLnpXuqF4J8KR
   rfmQuFaK0OYGqi4x408z9Z7zEGjuMntmDCvcGTcngsgOlct+E1EY7fR6R
   IY7Os187op+PiV8tyOx5ZEl/e/VKSRwPwpr2jcebitrisAbwz801jLj2Q
   g==;
X-CSE-ConnectionGUID: +CoBizRaT/WBHUy48DBILg==
X-CSE-MsgGUID: Cw2gk4v+Rgiz56YEXz8Z/g==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7674909"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7674909"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 09:26:52 -0800
X-CSE-ConnectionGUID: IB6UR8y9RJ20KDWv83DRBA==
X-CSE-MsgGUID: YjJw064vTFuDQI0siCjcrg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="21014968"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 01 Jan 2027 09:26:51 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjgOu-000000000zP-45k0;
	Fri, 01 Jan 2027 17:26:48 +0000
Date: Fri, 01 Jan 2027 18:26:29 +0100
From: kernel test robot <lkp@intel.com>
To: Shawn Lin <shawn.lin@rock-chips.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Ulf Hansson <ulfh@kernel.org>
Subject: drivers/mmc/host/dw_mmc.c:97:1-20: dw_mci_wd_arm() asserts
 &host->irq_lock is held but lacks __must_hold(&host->irq_lock) or
 __must_hold_shared(&host->irq_lock)
Message-ID: <20270101182359.yV7AoEPU-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Hi Shawn,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: ce0043b9a302876cbef06c1d82811899df1e4699 mmc: dw_mmc: add central watchdog and convert CTO onto it
date:   4 months ago
config: sparc64-randconfig-r2102-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101182359.yV7AoEPU-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: ce0043b9a302 ("mmc: dw_mmc: add central watchdog and convert CTO onto it")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101182359.yV7AoEPU-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/mmc/host/dw_mmc.c:97:1-20: dw_mci_wd_arm() asserts &host->irq_lock is held but lacks __must_hold(&host->irq_lock) or __must_hold_shared(&host->irq_lock)

vim +97 drivers/mmc/host/dw_mmc.c

    85	
    86	/*
    87	 * Arm a new watch for @events valid while host->state is one of @states,
    88	 * expiring after @ms milliseconds.  @already lists bits whose delivery
    89	 * makes the watch pointless before it is even armed: arming is skipped
    90	 * when any of them has been posted concurrently.  Must be called with
    91	 * irq_lock held.
    92	 */
    93	static void dw_mci_wd_arm(struct dw_mci *host, unsigned long ms,
    94				  unsigned long already, unsigned long events,
    95				  unsigned long states)
    96	{
  > 97		lockdep_assert_held(&host->irq_lock);
    98	
    99		if (host->pending_events & already) {
   100			/*
   101			 * The event was delivered concurrently; no need for a
   102			 * watch anymore.
   103			 */
   104			host->wd_events = 0;
   105			hrtimer_try_to_cancel(&host->wd_timer);
   106			return;
   107		}
   108	
   109		host->wd_events = events;
   110		host->wd_states = states;
   111		hrtimer_start(&host->wd_timer, ms_to_ktime(ms), HRTIMER_MODE_REL);
   112	}
   113	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
