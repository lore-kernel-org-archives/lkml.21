Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090655;
	b=a4rBdTeabEXxQImyDTJDLfmzFNIiLufXXqmMQDOGTGiAFUTKevY+FFD+50VgRqEBbqfF
	 i6yB/TynFwFLsKrd70vYpEAgmj6SnHBUwMOdGUspzqwz/GVZvB9xxqW9V9LgylCawkRW9
	 rkC1Mb9gmCUnixkJMtGG85LK6mqn3c+j6aQKE3chw9/sogC/ugJbVBOPEwGd9V/QfqjBB
	 er5+5YalQueCUjZoRU4OpfhbvpXcpB0Bx7H2c3DxO8KgdOc9PS9sHsJLNt4O/DzZo3AhS
	 fDv/7Dbw2dFCY+ozssiokW6wyVQiridhD9CJ0qf7L+F4hdb/DaQArIgCmiQE2AoHvag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090655;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=vW4kTk70rXZDwV4jLBZyrgycJUI1olT3M5CCOWxa8+k=;
	b=Rk5l117otk/FYjpuZmRIvWYW6fWkzZjqeGzSv1NhMrHFLGInPbgbICuUn6eq2HW6LYRC
	 7/8zOB2/xkAcdaOhqsmxTcY+tNjPN8onUmLY+0YQ8sepmrrHArnf0lrXZu9s0Dqm5rdu2
	 UMUSbjnW7yATI5ori4AYxvB/klMexFjXIHy6zxBgjV9dnWEmIJLzPSeP9Ps3hRJkWqF4j
	 Egr1X7r9k+I+YDsbcvVOyjbFQK+E2FT7j1lZTC0Nk9qE94W6H8TqO6vaknykVX3/TL5tP
	 5pxucHkeqgZUww6sD91uyEwZbhFoQUvf0YAoqvAp/RSXfRXpCrsaZUMjlZ8W8pzEPYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JThLIaWR;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F0A606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72F0A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JThLIaWR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797090654; x=1828626654;
  h=date:from:to:cc:subject:message-id;
  bh=vW4kTk70rXZDwV4jLBZyrgycJUI1olT3M5CCOWxa8+k=;
  b=JThLIaWR4FgeIzm7wObGhWYasLnMv0ys8L76Ya8sKYGKpsmMmEshDyoT
   8bsPOKacTY7NzgNOl0/j4AQTYwvxoPqgkyauynoJvTpVBohQQJB674NjW
   f4+NokOGQJ9IV4nvZFbithRvmQKq2FvemZHoaSzK0zdiFIYAevGlxqWaX
   wFh/wCfBqjMgpGIStKn3HM6Cks49rGFq3udRBnS+Tr5/nTxYH/O/antHY
   Z6AEF920Ga8Q+eKRGR6aH/AzsZBgJX6UU0KK8vfuPiAZr/f4V954BPDgE
   hq80M7bkfyQjFJXCXhqgMUTxboJ+XC7bEit6r1/q5wfsH2tZf271sYyJy
   g==;
X-CSE-ConnectionGUID: AXxQLafOSciYgvUoXJat0Q==
X-CSE-MsgGUID: xpLsukWzS323cN8w8L6fag==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6007100"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6007100"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 07:50:53 -0800
X-CSE-ConnectionGUID: 4vjgBN+cQrC4N3P60WEkbA==
X-CSE-MsgGUID: PXniKM1qQ9+5lUnfm6k+8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="17772312"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 12 Dec 2026 07:50:51 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcPN2-000000002CB-38W8;
	Sat, 12 Dec 2026 15:50:48 +0000
Date: Sat, 12 Dec 2026 16:50:37 +0100
From: kernel test robot <lkp@intel.com>
To: Huacai Chen <chenhuacai@loongson.cn>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Arnd Bergmann <arnd@arndb.de>, Jiaxun Yang <jiaxun.yang@flygoat.com>
Subject: arch/loongarch/kernel/time.c:72:33: sparse: sparse: cast
 truncates bits from constant value (3fffffffffff becomes ffffffff)
Message-ID: <20261212164655.hx1jgMZU-lkp@intel.com>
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
head:   c7e6e95444f8ce006354c276220cbcf1948d086a
commit: 3d9aba6618d115750729bba2d1f8af180bd7d3bd LoongArch: Adjust build infrastructure for 32BIT/64BIT
date:   8 months ago
config: loongarch-randconfig-r2308-20261212 (https://download.01.org/0day-ci/archive/20261212/20261212164655.hx1jgMZU-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212164655.hx1jgMZU-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 3d9aba6618d1 ("LoongArch: Adjust build infrastructure for 32BIT/64BIT")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212164655.hx1jgMZU-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   arch/loongarch/kernel/time.c:41:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
   arch/loongarch/kernel/time.c:54:24: sparse: sparse: undefined identifier '__builtin_loongarch_csrrd_w'
   arch/loongarch/kernel/time.c:57:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
   arch/loongarch/kernel/time.c:74:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
   arch/loongarch/kernel/time.c:87:24: sparse: sparse: undefined identifier '__builtin_loongarch_csrrd_w'
   arch/loongarch/kernel/time.c:89:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
   arch/loongarch/kernel/time.c:102:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
   arch/loongarch/kernel/time.c:117:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
   arch/loongarch/kernel/time.c:141:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
   arch/loongarch/kernel/time.c:241:40: sparse: sparse: undefined identifier '__builtin_loongarch_csrrd_w'
>> arch/loongarch/kernel/time.c:72:33: sparse: sparse: cast truncates bits from constant value (3fffffffffff becomes ffffffff)
   arch/loongarch/kernel/time.c:100:18: sparse: sparse: cast truncates bits from constant value (3fffffffffff becomes ffffffff)
   arch/loongarch/kernel/time.c: note: in included file (through arch/loongarch/include/asm/cpu-info.h, arch/loongarch/include/asm/cpu-features.h, arch/loongarch/include/asm/cmpxchg.h, ...):
   arch/loongarch/include/asm/loongarch.h:1435:1: sparse: sparse: undefined identifier '__builtin_loongarch_csrrd_w'
   arch/loongarch/include/asm/loongarch.h:1435:1: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
   arch/loongarch/kernel/time.c: note: in included file (through arch/loongarch/include/asm/loongarch.h, arch/loongarch/include/asm/cpu-info.h, arch/loongarch/include/asm/cpu-features.h, ...):
   ../lib/gcc/loongarch64-linux/16.2.0/include/larchintrin.h:110:10: sparse: sparse: undefined identifier '__builtin_loongarch_cpucfg'

vim +72 arch/loongarch/kernel/time.c

628c3bb40e9a8c Huacai Chen 2022-05-31  63  
d43f37b73468c1 Bibo Mao    2023-11-21  64  static int constant_set_state_periodic(struct clock_event_device *evt)
628c3bb40e9a8c Huacai Chen 2022-05-31  65  {
628c3bb40e9a8c Huacai Chen 2022-05-31  66  	unsigned long timer_config;
ced7814d3a5c22 Huacai Chen 2025-12-08  67  	u64 period = const_clock_freq;
628c3bb40e9a8c Huacai Chen 2022-05-31  68  
628c3bb40e9a8c Huacai Chen 2022-05-31  69  	raw_spin_lock(&state_lock);
628c3bb40e9a8c Huacai Chen 2022-05-31  70  
ced7814d3a5c22 Huacai Chen 2025-12-08  71  	do_div(period, HZ);
d43f37b73468c1 Bibo Mao    2023-11-21 @72  	timer_config = period & CSR_TCFG_VAL;
d43f37b73468c1 Bibo Mao    2023-11-21  73  	timer_config |= (CSR_TCFG_PERIOD | CSR_TCFG_EN);
81f5d15c48c441 Huacai Chen 2025-12-06  74  	csr_write(timer_config, LOONGARCH_CSR_TCFG);
628c3bb40e9a8c Huacai Chen 2022-05-31  75  
628c3bb40e9a8c Huacai Chen 2022-05-31  76  	raw_spin_unlock(&state_lock);
628c3bb40e9a8c Huacai Chen 2022-05-31  77  
628c3bb40e9a8c Huacai Chen 2022-05-31  78  	return 0;
628c3bb40e9a8c Huacai Chen 2022-05-31  79  }
628c3bb40e9a8c Huacai Chen 2022-05-31  80  

:::::: The code at line 72 was first introduced by commit
:::::: d43f37b73468c172bc89ac4824a1511b411f0778 LoongArch: Implement constant timer shutdown interface

:::::: TO: Bibo Mao <maobibo@loongson.cn>
:::::: CC: Huacai Chen <chenhuacai@loongson.cn>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
