Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798093561;
	b=lML1ZAHM44ziywpFi8xsyUS5lnFkRNWW5Si0WbubqTapIQ8Gy7bATDDen4DSPfYfr4ip
	 UdvAgD+kN1AIsPy4XHy4i87N3lqNSLv8nL8mWd+sujaqJPROCGIStv7XW3lpWmQLKAql0
	 OgFK3wh7+SwBLginZQymP4ILutoOxghWaFTQAITVrZMnv8aXwiddJ0uzMamRFGb485W4T
	 suN0guly8ANv43/a0ZGE97BbD9lNwdbtr8gnrHvZvxXC/CwMsrhzxCtl0xBBkceOPnksG
	 5k5pLz3drLh/pg+fUIOWUNGWeTfl0F0faU4Jqf2OAHwBRpW0b+/+UyEZeEBRFNhP2hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798093561;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=h2I5DkshFfDZ4cAq61zVAcrEuTftHvRJP+MevvapHME=;
	b=S7GSeXGUQvtJWm3MLKa+8YK3nvrSGBWDf2+lc9kNtDSl3UkXK10/Jh6B4Qj67sjL9LGh
	 wDahHBD0+7YPATh5Tl0KcSgmXYm6YLrfGM44aregpbYqVB+GruQ95Hhd789Zmafm9ghWC
	 coaphKjE/eApjaR0qXY/roMZGRTHpQKnhk11xnOoROxxiuFHQaFWbbozFr5NxQdOovz50
	 ViRgbCpYtYcLyYuNoI2Ots9tAnke5ruycu4bykudQeuK94+js0JMsE988FEVwj8zB08pw
	 BvenyRaSsjD+a85CmUsxpsdbtSNefQJkkXr6rSlrf45wUbBXIIVYPT6PAMPVzxD3WvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VTMCZWUa;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E6F3606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E6F3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VTMCZWUa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798093561; x=1829629561;
  h=date:from:to:cc:subject:message-id;
  bh=h2I5DkshFfDZ4cAq61zVAcrEuTftHvRJP+MevvapHME=;
  b=VTMCZWUaxXs0pu3L/chv4gVb6RIXjCWPlIoTQWrMxsy0kYGD4A3OBHni
   uqYmpkClLjErlrA0Npl/WKayLejfFlhBqfVCmHDp8fK7cFCSlsdHNs6/B
   ZnzFp1JrYASIID0K9BD5EUf3wqIylk0PJ578v4hVxgpz9/co1u778YPAW
   2MGk4f7ctly/wxHoCfLfqT/Msnp6Uhfm8sZIOZJZyIusqm5HIgVOPvTqf
   HCoFmAIYkS+8vtDJvjSKswDP6W7kw+Nac17E2pJJtoSHmRru2gTxzDGKp
   mC6box2iJLe2Fx4SAL6JgBTd6IYAQ7XVfD+9dlviE9+7aHkkqpZNyNgko
   A==;
X-CSE-ConnectionGUID: YHwsq1p7TaSwdi+ktADEUQ==
X-CSE-MsgGUID: xDCAINySTxm8wjMtfGFshg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7343862"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7343862"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 22:25:57 -0800
X-CSE-ConnectionGUID: VfOykawgQ9yVVhqrmtCwyg==
X-CSE-MsgGUID: eyNq5nfKSjGj4JTRnudGdA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19761216"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 23 Dec 2026 22:25:55 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgcGu-000000001j1-3tky;
	Thu, 24 Dec 2026 06:25:52 +0000
Date: Thu, 24 Dec 2026 07:25:39 +0100
From: kernel test robot <lkp@intel.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Mark Brown <broonie@kernel.org>
Subject: drivers/regulator/mt6373-regulator.c:382:2-3: Unneeded
 semicolon
Message-ID: <20261224071552.FbbhGGLr-lkp@intel.com>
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
head:   902b6b938e50b59e47d86d701f9ad36f24d57a48
commit: 688326acd545a315ea95c1fdecce9e8663a648d5 regulator: Add support for MediaTek MT6373 SPMI PMIC Regulators
date:   9 days ago
config: um-randconfig-r2103-20261223 (https://download.01.org/0day-ci/archive/20261224/20261224071552.FbbhGGLr-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 64c41754d504403311cc333e8aa322736fb3e8c3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 688326acd545 ("regulator: Add support for MediaTek MT6373 SPMI PMIC Regulators")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224071552.FbbhGGLr-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/regulator/mt6373-regulator.c:382:2-3: Unneeded semicolon

vim +382 drivers/regulator/mt6373-regulator.c

   364	
   365	static unsigned int mt6373_regulator_get_mode(struct regulator_dev *rdev)
   366	{
   367		struct mt6373_regulator_info *info = rdev_get_drvdata(rdev);
   368		unsigned int val;
   369		int ret;
   370	
   371		if (info->modeset_reg) {
   372			ret = regmap_read(rdev->regmap, info->modeset_reg, &val);
   373			if (ret) {
   374				dev_err(&rdev->dev, "Failed to get mt6373 mode: %d\n", ret);
   375				return ret;
   376			}
   377	
   378			if (val & info->modeset_mask)
   379				return REGULATOR_MODE_FAST;
   380		} else {
   381			val = 0;
 > 382		};
   383	
   384		ret = regmap_read(rdev->regmap, info->lp_mode_reg, &val);
   385		val &= info->lp_mode_mask;
   386		if (ret) {
   387			dev_err(&rdev->dev, "Failed to get lp mode: %d\n", ret);
   388			return ret;
   389		}
   390	
   391		if (val)
   392			return REGULATOR_MODE_IDLE;
   393		else
   394			return REGULATOR_MODE_NORMAL;
   395	}
   396	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
