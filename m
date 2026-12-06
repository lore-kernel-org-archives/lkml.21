Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590571;
	b=FkEwhMtfjSAPCZe9scrnQHdJbYiUfJ2j/VGdB+MaVRyEk4DiExjqf7m1gaJ4t+E6g2Zx
	 nI9itTbHvPLFbY+np5UwzxKoL5DAazCrrlHsSs+xh0ceeFsEvqjFa23rkcb5aueL4stjl
	 ldyaUkaDbI30tc52k9Tj+hu8H639PDgFhtUS76TiEcalSPW0v6S08MylSoDFhYi2hz5FP
	 ke57625gv2kP/IHMf5/3LzWHanZBRfZZokwRYFkBoFemMwnK4JJX4t/sgUt60Rdg2OVgi
	 T9kv+qq/FWZtBr8uXHjTdRzU2yJ0FZgZW3Y8Z0xLQvqkueRPTFPxvgqh7AoJ9YG7aRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590571;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=q6WPGr6KnMwo87xyrZ/QXzEY977nymsI/fAtCdu1T/c=;
	b=aMUl8oKB61rhEpa+WE9IxsfS2SBLsyIJS6ZtuwGP7pUFXg7LyHsWRUYJVzAN0iCpSffI
	 nmeMxecShj+DT8UOykbFH5OSlK7FfApIpws1X0sQT+l67NZhZ1M5yXpQc0VgBmBlCpUWw
	 qbVuPt1rc3IbTkH4XKkyVdSBqhbdR+/BqFSNVcFibco2uwwWFj3TpZOybJWDJTbSvNFKr
	 WErGZnGoSxRuOUj9tiQZpdfWkNpT3+rmay2gh1Hs5eyH/65PhdGQxlIpjCWTqrrwPaJoX
	 p0BWI/DO2uohbaCx/Bxjzhtdse5Z6Iz+MOV5w4rcAcOhZf+aaBVNzG6CkKSA7uW7NXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ka1TIPlj;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F00E606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 20:56:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F00E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ka1TIPlj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796590571; x=1828126571;
  h=date:from:to:cc:subject:message-id;
  bh=q6WPGr6KnMwo87xyrZ/QXzEY977nymsI/fAtCdu1T/c=;
  b=Ka1TIPljkphNci/F7o0HVs1v0k1ApKR+woLe8J3E1xJx/7APw91XJmrt
   mBlcXpaVPNEEHWO3Ic04AVl2i76k54Nc/OerZZ3LdU7r25sdqs/WooSfR
   l5hDZ9M8x2imp7VQQQgKc8j0kP2q5DyXyUOeola75ixCCnu+nQc3i6nq2
   7cUxyw97R0MeyJ/5Ue+QfRf7L3z22Kyew53aoOTV9e+ww/zaR9Ogl4ctm
   QrouqtQUCsSPBDsp5Kpp28KQHcNoXBcbj4aSDhxA7myw1Fc5VYJfcBFoi
   D2oslbPJ5y4N1bQYT9Tmq4BHB5QDjKcXvt1DMpPpiK6yC+LZB4nHCOj5N
   g==;
X-CSE-ConnectionGUID: JChpp742Sz2OQlL/GrqkQw==
X-CSE-MsgGUID: uf64WR22RzilWlA2fHfMEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5424691"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5424691"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 12:56:10 -0800
X-CSE-ConnectionGUID: PJZSsTivTqKrb2io49ggxg==
X-CSE-MsgGUID: vcsPMO8nQsKdVStebTP7iQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14764072"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 06 Dec 2026 12:56:08 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaJHB-0000000056c-3fnA;
	Sun, 06 Dec 2026 20:56:05 +0000
Date: Sun, 06 Dec 2026 21:55:12 +0100
From: kernel test robot <lkp@intel.com>
To: Igor Velkov <iav@iav.lv>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 x86@kernel.org, Thomas Gleixner <tglx@kernel.org>
Subject: [tip:timers/core 43/47] kernel/time/alarmtimer.c:66:26:
 warning: 'wakeup_ctl' defined but not used
Message-ID: <20261206215200.6PPpY1Jg-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git timers/core
head:   cf991ba56293172546a929eac2ce2a40d80975b4
commit: c82831781ec2dca16e0474cce9ef2858ec0d5d8a [43/47] alarmtimer: Replace the freezer delta with per type expiry times
config: powerpc-randconfig-2200-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206215200.6PPpY1Jg-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206215200.6PPpY1Jg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261206215200.6PPpY1Jg-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> kernel/time/alarmtimer.c:66:26: warning: 'wakeup_ctl' defined but not used [-Wunused-variable]
    static struct rtc_wakeup wakeup_ctl;
                             ^~~~~~~~~~


vim +/wakeup_ctl +66 kernel/time/alarmtimer.c

2c988df1fc8c35c Igor Velkov     2026-11-16  65  
2c988df1fc8c35c Igor Velkov     2026-11-16 @66  static struct rtc_wakeup wakeup_ctl;
b6b3b80fceb175c Thomas Gleixner 2017-05-27  67  #endif
c008ba58af24dc5 John Stultz     2011-06-16  68  

:::::: The code at line 66 was first introduced by commit
:::::: 2c988df1fc8c35cf406f25cd22fc673f0b4f53a7 alarmtimer: Move the wakeup state into struct rtc_wakeup

:::::: TO: Igor Velkov <iav@iav.lv>
:::::: CC: Thomas Gleixner <tglx@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
