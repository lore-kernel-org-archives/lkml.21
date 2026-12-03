Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287616;
	b=lHF4CX61beIY8B4yEU4p0Cwj9cnu3U7zJmOB1wyc6Hfh3Th95f0x74ckjXcxEpuGYRQ9
	 mwoYfREPSz8H7YdKuX4Nv07mneR3nzyoilWQNPHoSAQH2lcgQsYHTbWc0C2FBqiHd8MTA
	 K3dDIVycab/02MPQCeaFTFsAQMs5aHtBg7J3D+2sM19O88S2A3mPzfCMFSRmCFnyKKvnC
	 ifsjFjN8ZTg92CPHa+GYFaqbMcAnbQUwG5VqUnh7sEOA8QmcWHsSw31muGyXkiM6UYus2
	 3Ttl11WoQGZ1ZZfh270h0+4rc9IVMKQCNFoQBd+q4Y8jDQnLSDmrHHVcUNAM0u1w6YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287616;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=z9ZCDzr/L0ElCJFqmYs91/AVLOi/T9ortyjMa6gKpfc=;
	b=H4KfToEbZreY3bxNs75SQiGtQCOxfqe0Ch782fzosfe/4ghbEhGMMZfMA2qVmP8943X2
	 yUmB8HWfOhMlrHWtXE2l1XltPWtzsBcFL8a+tcDy4g0bDWkFSml+Kto8/tE9xvQVpUx5S
	 bmGcAcLa3cKCsUFii2WpBNgrmoH0k0OBGWa3kCNbnYueUp3LOrUeadZQAhFTvFA8EPdvC
	 N3n/+Gz9uQY+noqnF8L9wBMkxL2lt4f9WFb04aDvXeuI9s75HtDSmDdEf43Qs+Gmb0uPl
	 yFefwPr6TZccOs7ieuaciAV0q4hvZAXwIriXGGgCBtr8r8su3cir6g8neCX+TgHzqAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z69RV3z5;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED931606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED931606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z69RV3z5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796287616; x=1827823616;
  h=date:from:to:cc:subject:message-id;
  bh=z9ZCDzr/L0ElCJFqmYs91/AVLOi/T9ortyjMa6gKpfc=;
  b=Z69RV3z5S9QlChV0kop6PxwWWxcp7dRxGjUUE8NAq2jxX4xDbny/4RsN
   nML6Yxnl/5sQc4qzw3Sep8OSfBrQfrv0h5f63mfBgiezwOhqIPxGKNo/T
   KYvX/jtz6K4tL/J0CQLrhaF96lvkp3moceWmsSWBrV1EyEWjEfBJXVNWN
   +AxJHL1BIPgYUBjOVDGVL0rUHTXMdmn/zrEZMLcUPmPemWmKxAnXsLBTd
   ufWkYKsRNt/DkUjkkbbDm3zhr3t66h6aZvkTb7cPlgq+Pxw6DttOSwcfZ
   spCslsb1BK/cdSc/kXvvvOMpOmeRoW+VmXZ9xBgLZktJcx2RprEGUbOol
   A==;
X-CSE-ConnectionGUID: YxV1REwBTBy5zq6/D20dUw==
X-CSE-MsgGUID: 6styIasyTberOozeWO5kFw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5234327"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5234327"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 00:46:55 -0800
X-CSE-ConnectionGUID: k+HfUhnNTtuij3n8QOP++w==
X-CSE-MsgGUID: Q3WLhH7kRouxlpNuFAmVqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13685634"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 03 Dec 2026 00:46:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ2So-000000003de-1dys;
	Thu, 03 Dec 2026 08:46:50 +0000
Date: Thu, 03 Dec 2026 09:46:09 +0100
From: kernel test robot <lkp@intel.com>
To: Jaroslav Kysela <perex@perex.cz>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Mark Brown <broonie@kernel.org>
Subject: sound/soc/codecs/nau8325.c:880:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203094154.STTnUM1u-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Hi Jaroslav,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: cd41d3420ef658b2ca902d7677536ec8e25b610a ASoC: nau8325: add missing build config
date:   1 year ago
config: sparc-randconfig-r2310-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203094154.STTnUM1u-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 16.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203094154.STTnUM1u-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: cd41d3420ef6 ("ASoC: nau8325: add missing build config")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203094154.STTnUM1u-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> sound/soc/codecs/nau8325.c:880:9: sparse: sparse: Initializer entry defined twice
   sound/soc/codecs/nau8325.c:881:9: sparse:   also defined here

vim +880 sound/soc/codecs/nau8325.c

c0a3873b9938bf Seven Lee 2024-03-27  877  
c0a3873b9938bf Seven Lee 2024-03-27  878  #ifdef CONFIG_OF
c0a3873b9938bf Seven Lee 2024-03-27  879  static const struct of_device_id nau8325_of_ids[] = {
c0a3873b9938bf Seven Lee 2024-03-27 @880  	{ .compatible = "nuvoton,nau8325", },
c0a3873b9938bf Seven Lee 2024-03-27  881  	{}
c0a3873b9938bf Seven Lee 2024-03-27  882  };
c0a3873b9938bf Seven Lee 2024-03-27  883  MODULE_DEVICE_TABLE(of, nau8325_of_ids);
c0a3873b9938bf Seven Lee 2024-03-27  884  #endif
c0a3873b9938bf Seven Lee 2024-03-27  885  

:::::: The code at line 880 was first introduced by commit
:::::: c0a3873b9938bfaa77bd337cad33266a50a6583f ASoC: nau8325: new driver

:::::: TO: Seven Lee <wtli@nuvoton.com>
:::::: CC: Mark Brown <broonie@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
