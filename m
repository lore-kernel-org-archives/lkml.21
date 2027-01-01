Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798765294;
	b=T/1PazCb/BQtCZlEjdPxBRPWaPGElOPJbTj/2xSh26eR7YVakduIM4xsyrZtp1qHt0Ll
	 1jkj7g9QnRu7aARoi7/TRDY/6tE+R09A2GUq3pWgC1VavzP07VWbtvc/fcFYA7W7PMFkR
	 HG5PLHNKBFQudPL2SQwny8xUtvfw4ZFfWUZHUwzusxLL07CcxIk7sbUEC7cE7nqOuYF9X
	 rS7d7d7aQtxhmctWQfoJ6QBgO6HX6tVDHM0sZzO2+IE4wTU1yo95djshMgh73QCU9rgxX
	 kAHkmnek0zmQhZyo6HiOqgRrkLhRkXvSSWIVK0aFWTYZlNBia4F5gy//T4pGKOu2Sdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798765294;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=kIhKOK093/lzfemX2dEu5BLRKfmbC3aW6MxlrPwAUGM=;
	b=GLqfcy1+YE4J1yZddftrxzwo24mn7vpdjAfSqWTlV5Pkgedjmwear7G6eKkztE9M7pjl
	 /Wzyt9j8lGF3V8PJ8r4pI4XFQosdkHFe5EEmk2Tx5wKEZ3yJ2ozS0qGseNn3TIxq4TtWN
	 PS3BpL4hvUrP3/S04IOCFHMhsSZPwbebZT9tStZPfe9VR0BW7pyk2Tu+MoU20vzyScMlv
	 vWp87aKDWGLYIW55m3ZIoxVr5sIzFtZJSDgcFUJnnNmVPKn1dKIty90i2H48nb04Ler+2
	 dKzRXYL/DYBZsSqenFofQonH411VKXZp0/zJEBkkXNVwSqw7hV5vdggKqEaVOPmp5VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hqaMbFmF;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86047606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 01:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86047606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hqaMbFmF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798765293; x=1830301293;
  h=date:from:to:cc:subject:message-id;
  bh=kIhKOK093/lzfemX2dEu5BLRKfmbC3aW6MxlrPwAUGM=;
  b=hqaMbFmFfC87uwRx7ahlzinsgXWz2NtpqQLPkFhzPA6e9jvl7DhjWbwO
   Dc3BymGokJHilAclKtDbIA8DaXZYiXgGfPaH+arh0wpxeua+6vo2YZYlY
   qvPMqglCqUaNIU5H1kwloUCzq74QIdr+LZ8dpGIRCrAjqTp2dqca1CWxm
   GZrbRy6x5T95RwhgXanW4a263ry6vp3b3/mxtew0BlcQVlc8wuGgG31Np
   yHhlhKD+ORzwMrs/i8m/6he+GRzsywedD5kZXiQ5WU1AgCFhN8VTpXqKG
   RYnIubaWR3Mizdh6d9/qkPi87234unpg0F6Y/4cpt9X60LZu/umHvGALw
   A==;
X-CSE-ConnectionGUID: pUZF6ZSLS5ePewoizzStzw==
X-CSE-MsgGUID: 08BPhw5EQx+RCkKOap4Ufg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7595561"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7595561"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 17:01:32 -0800
X-CSE-ConnectionGUID: +ebxUigwRXGby2K4epRBuA==
X-CSE-MsgGUID: Gub+OQNdSnSVve5rYNnFRQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="20842882"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 31 Dec 2026 17:01:31 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjR1M-000000000jn-1jaz;
	Fri, 01 Jan 2027 01:01:28 +0000
Date: Fri, 01 Jan 2027 02:01:14 +0100
From: kernel test robot <lkp@intel.com>
To: Shawn Lin <shawn.lin@rock-chips.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Ulf Hansson <ulfh@kernel.org>
Subject: drivers/mmc/host/dw_mmc.c:97:1-20: dw_mci_wd_arm() asserts
 &host->irq_lock is held but lacks __must_hold(&host->irq_lock) or
 __must_hold_shared(&host->irq_lock)
Message-ID: <20270101015936.9PJpb3gQ-lkp@intel.com>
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
config: sparc64-randconfig-r2102-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101015936.9PJpb3gQ-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: ce0043b9a302 ("mmc: dw_mmc: add central watchdog and convert CTO onto it")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101015936.9PJpb3gQ-lkp@intel.com/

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
