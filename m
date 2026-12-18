Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572045;
	b=xm0RL1kQQxCkqhNTQORyWon+YWlqdOGUv4L/YNCHuVM172o8ljMFgJLVpTMiRL6Y4LZ3
	 OqhUP5Yu+jCiU7WDxZQPULFP9lYGt9CtpsIb35gfraq2la8MBwH8/20QgfI8NZwAL9mpR
	 rcDOPyukZ/SpT3imJmsQ+ivg//lESug2z0rJkvbxi2rDZeWnIe9hj+XnSHHpGP7lxbAf8
	 vBC69YcZqAkQ0R2cq1H/tIbO6nhyna2/hXZlAANLI87216nEB3/j5cOrZLrCzToRTO9vp
	 iwYX0jCzQeyS73rgjt7WE9xzCNyELlvmD1AQKfbfpapy1NW8UnLRb3UsyL0/TXMFVfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572045;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=vAh1pVV1993VjWGNOX4vMa8/pY3VPhNZ1VCK+XBUBfs=;
	b=tceXtdm2quieswjwHzYcxlpF4lt5xbFk3yCoRkXupbK872FLrC2PyxbV+F5sRqcmajem
	 VMf+rL6wto70lSOgZyUalMfVla8iCXsPBbUaoM6htT8JWDPa9qCX2oWqguRUmMM1mrojZ
	 AjtcNPRblKFbOn+GVSVXGOuJcO8UODVpE58MpDuNz988pX5kjExzdMJ7dxHRWgcewV9g5
	 yxm3Cs/OaXUd4FA9bQcJ1BztqZxNA+OhnfY3XtQPBAvlmddTYxEFhyFq709dcHJ/J8LfM
	 kVtFf6pRBt76nQnTzaHXs/J7DmkCr+FR8N0wregg+hfEsYTjcF985tRPzuGMbyffG+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cnf096o+;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5BC606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:34:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E5BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cnf096o+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797572043; x=1829108043;
  h=date:from:to:cc:subject:message-id;
  bh=vAh1pVV1993VjWGNOX4vMa8/pY3VPhNZ1VCK+XBUBfs=;
  b=cnf096o+SgCFdEfGkvJhnSqpzB6UQwdeyPEpgBLyrDv3e0JD4/ZPVdCl
   WQEf7D3oq+6JjqWEPuJBcjmmnKyvqwCFattGFWuNKAehpw8Hwn+3GfAjl
   wGP2cChLUHaR7U6prnFTlFXh3MjhZtDsqdHmoIBbQ3F/BTD0UP/Wvi3gQ
   xJFcM/teScqvoAqTwKb4w0m6vGzmXRLX4Uf2vbLHrk6cKM7VyL39QBSrS
   EXwg2EbhwZPr5VBIIAX9zMs6hy1Hm+CoBOhbj08aqKPEQNJCh7HHeItHK
   4S17UhFUb/cM18dOODIv1ecBQrc6VCL+ODbcIwzJn48jFGIdmpTySB0v1
   Q==;
X-CSE-ConnectionGUID: dg2+JymIRb2lnYcD2Zs6YA==
X-CSE-MsgGUID: rKNcWL/sRlmMWi38EPpY0A==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6639336"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6639336"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 21:34:03 -0800
X-CSE-ConnectionGUID: +HRX6AWlQ7i54gpyLz/QXw==
X-CSE-MsgGUID: QLxH+G62Qdi0S+KdZ7K5mQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17812397"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 17 Dec 2026 21:34:01 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeQb8-000000004RZ-42bP;
	Fri, 18 Dec 2026 05:33:42 +0000
Date: Fri, 18 Dec 2026 06:32:48 +0100
From: kernel test robot <lkp@intel.com>
To: Nathan Chancellor <nathan@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Kees Cook <kees@kernel.org>
Subject: drivers/misc/lkdtm/usercopy.c:22: warning: "CACHE_SIZE"
 redefined
Message-ID: <20261218062940.ls0Ifta9-lkp@intel.com>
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
head:   93204efc930bd7e1d6c4ac323e77b7d1bd856023
commit: aea729df56c2fde2081a24a7619fbcc541dcb266 lkdtm/usercopy: Avoid unsequenced accesses to cache_size in lkdtm_usercopy_init()
date:   3 days ago
config: m68k-randconfig-2200-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218062940.ls0Ifta9-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 13.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218062940.ls0Ifta9-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: aea729df56c2 ("lkdtm/usercopy: Avoid unsequenced accesses to cache_size in lkdtm_usercopy_init()")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218062940.ls0Ifta9-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/misc/lkdtm/usercopy.c:22: warning: "CACHE_SIZE" redefined
      22 | #define CACHE_SIZE 1024
         | 
   In file included from arch/m68k/include/asm/m53xxsim.h:17,
                    from arch/m68k/include/asm/mcfsim.h:41,
                    from arch/m68k/include/asm/io_no.h:35,
                    from arch/m68k/include/asm/io.h:6,
                    from arch/m68k/include/asm/pgtable_no.h:14,
                    from arch/m68k/include/asm/pgtable.h:8,
                    from include/linux/pgtable.h:6,
                    from include/linux/mm.h:31,
                    from arch/m68k/include/asm/cacheflush_no.h:8,
                    from arch/m68k/include/asm/cacheflush.h:3,
                    from include/linux/cacheflush.h:5,
                    from include/linux/highmem.h:8,
                    from drivers/misc/lkdtm/usercopy.c:8:
   arch/m68k/include/asm/m53xxacr.h:60: note: this is the location of the previous definition
      60 | #define CACHE_SIZE      0x4000          /* 16k of unified cache */
         | 


vim +/CACHE_SIZE +22 drivers/misc/lkdtm/usercopy.c

    14	
    15	/*
    16	 * Many of the tests here end up using const sizes, but those would
    17	 * normally be ignored by hardened usercopy, so force the compiler
    18	 * into choosing the non-const path to make sure we trigger the
    19	 * hardened usercopy checks by added "unconst" to all the const copies,
    20	 * and making sure "cache_size" isn't optimized into a const.
    21	 */
  > 22	#define CACHE_SIZE 1024
    23	static volatile size_t unconst;
    24	static volatile size_t cache_size = CACHE_SIZE;
    25	static struct kmem_cache *whitelist_cache;
    26	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
