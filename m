Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310972;
	b=4DHTyOsDI8+L0QopY5sLvEA/LiDkdfHj1/0aQXsd0zCe6lyBi/kBFV+/0yc4CEDig70e
	 XWkvbm7WUCQB7kX76WCCc9uT//JABFIPeyBeRgoh6Ic0656mjenA//jB9y1iKJgWFnCtO
	 odTq3Nb65LvHQrFCWsN0IWPblh7s47Njhbu7tNP08qQtp4YqkckqPCNSM6i8XFZHHqBAc
	 1YueUPCxfJaIA8PTIvSKRNOJEO4Es8cwhvrB3H7Sc3pey/qmL8mrvuvi8Scve6gCc1JHu
	 yhAObIrvfnwzPYnYWaNFB7b8HaVEieKI19p4rA/COkoQHn1R/ojLA0HvYpfnmF0x6sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310972;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=JJl65KXW8sqOchP2+iX/IRbWpc9NZK6yhAZpyxAU+DM=;
	b=IIsv+ZZhZIVXoDxN1PXObdQnpQ7llosi59g6E0vEW7Pu1CzX/hiaDcGtIGSJQw7DQSAV
	 HpB3pgtH28Jrv4a1PL3tVrsog6xjLT1TY42PQgefZ0OKEv88VJ1J+2F6g991ePcHw88BU
	 JibIVZr2KG/NTyAn26tAHPfIBrtPtiOxl5EvY/XaSCqg00KItozzDOLFKGErdwYSGRXog
	 OhU+7D97RjLNWUl2QGf+6CksHPLOZQ+OwuG7F4ig2wy1qHkhDKW2saVV9SHE0m1cy4RHJ
	 0iM2s8rPpgub/0L2IiZPevdkkZsRWTAOT/dqKfasXZEtgrj2tzs1/C6XYuCkF4QA3vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UF2rjsNg;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42F14606A680
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42F14606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UF2rjsNg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796310972; x=1827846972;
  h=date:from:to:cc:subject:message-id;
  bh=JJl65KXW8sqOchP2+iX/IRbWpc9NZK6yhAZpyxAU+DM=;
  b=UF2rjsNgf9ijFt8S4iGqZT1xfZ3alb2C77azqcGlUYH3IuRnNS3xkv8b
   SSylgPaP61X1ahrGODckrpOaev5z277vb0pwB6wGZHH7jMlIN2BkkIXzc
   uJ1VjrhN66AXeXT6LCFo12/B6tk0nb80E0mFMrWq5lAXBZHAIM3bu85dJ
   M8yUttEqjV2UoTV90e+nEIMQvPERwGdv1JZsVQ1lTNrZy3Gtxwa4Cb0/z
   iRnWIzv8FMnh5MNOHqdddqgfj+Q9KZjSNP2UPkL2DwXFSDTdfD29hCakl
   Z3lHrsmRikr3V07L6VlO+jZL3mlXjaYOzkN727h52iw0scDsrPbA5hkXl
   w==;
X-CSE-ConnectionGUID: 0oU2+eOMQ8OksErJwhlfKw==
X-CSE-MsgGUID: pRTw2LooRn6bPXJ18mGVoA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5291571"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5291571"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 07:16:11 -0800
X-CSE-ConnectionGUID: s+jFLXLpQmSnHX/3ozjCoA==
X-CSE-MsgGUID: zHjmM+TzQlOBun1HHIsXPQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13668734"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 03 Dec 2026 07:16:08 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ8XW-000000003ne-0vzy;
	Thu, 03 Dec 2026 15:16:06 +0000
Date: Thu, 03 Dec 2026 16:15:41 +0100
From: kernel test robot <lkp@intel.com>
To: Arnd Bergmann <arnd@arndb.de>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Nathan Chancellor <nathan@kernel.org>
Subject: WARNING: modpost: vmlinux: section mismatch in reference:
 show_flags+0x18c (section: .text.unlikely) -> initcall_level_names (section:
 .init.data)
Message-ID: <20261203161257.Vzx7Ez60-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Hi Arnd,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 94bfc7f3b0c7c33331ba4ff6cc64ff309dfcbce8 err.h: use __always_inline on all error pointer helpers
date:   6 months ago
config: xtensa-randconfig-r2307-20261202 (https://download.01.org/0day-ci/archive/20261203/20261203161257.Vzx7Ez60-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 14.4.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203161257.Vzx7Ez60-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 94bfc7f3b0c7 ("err.h: use __always_inline on all error pointer helpers")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203161257.Vzx7Ez60-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

WARNING: modpost: vmlinux: section mismatch in reference: strcpy.isra.0+0x14 (section: .text.unlikely) -> initcall_level_names (section: .init.data)
>> WARNING: modpost: vmlinux: section mismatch in reference: show_flags+0x18c (section: .text.unlikely) -> initcall_level_names (section: .init.data)
>> WARNING: modpost: vmlinux: section mismatch in reference: show_flags+0x190 (section: .text.unlikely) -> set_reset_devices (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __trace_event_discard_commit+0x43c (section: .text.unlikely) -> initcall_level_names (section: .init.data)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
