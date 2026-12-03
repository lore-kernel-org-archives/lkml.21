Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293981;
	b=BrkhKIGZDX/fJ11MF6rluImbR8S2453drk+km8GUnivwJcfJAgUbFO2B/AQF5TCXNQRf
	 T/QbAeKC73s1Tz2mpiiSbz0BwsRB3QOwiqjsbp0Z2jBUiv53hhw2fSxcK50T8/R+7FZqy
	 3qCDpyarRn9hjyEIfh0oBn2ntdoPz7Egb+YbLjrOAiLeMfi5kWaRgryVUL1TJ8IPsdlgW
	 QMFCtzazKn4d+QrfsfDo7nSvJaYWVO3Ny6wPjkZNmXCRjINHc6JBwZWwDOYHN3z1wb0vc
	 YLEhJUB5emCcTVF6t6semD9h1u5AIlunpHvT8bDV6p6h9anbIt+quKtDE6nlC4bgDQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293981;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Cfp6dv4tyr91cfK2LCZ9RSMpY79bczn/SafDAaxjV0E=;
	b=TbNClU5BTjRqGchxAwz7VTQExWCtaqO5+mWrnaEuM7tZ00XHdvNgagcvb3bUnSVba155
	 n5+0yz9rrE4QEzzeRZ1Jgx6FtuVubcZZquxdWHcuZgFcc3e64m1qD0FfU6pDIFBjiT4lT
	 Rg1Uclr4Yl/nB56vHU9ngB8YkknzMD3DvLXxswFl9hs6Ii62fzh9dDw+qm1F5ydpRILOi
	 j607DnHeA/N0pDmwskcfH06qQRUOW0meBClO7LwmBdf1tXWPXP+rw28a8QnPr/kJxog06
	 VkavuopJVFFGqq3e/QW8U5Akksg+wGTGQ/JKJ1K+m7Im9YqJ0LayCehUfAegBLoGV0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TLVlE1do;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E821606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E821606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TLVlE1do
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796293981; x=1827829981;
  h=date:from:to:cc:subject:message-id;
  bh=Cfp6dv4tyr91cfK2LCZ9RSMpY79bczn/SafDAaxjV0E=;
  b=TLVlE1don57eMNzspBm1CeQ9BExo/Lv7cGn8lPca4/E4jquOS/8dCGp+
   JPihAIXif/iYNr4Cl/H4ZhXA+vOGWVcsuwFpuuFkxgkdIgDkSfzBODHiI
   mOcSuCCrDeaaRbJWjgDmfMmwNmJL1FRDRfdIjUmgZ5/1egfpVB6b3MJmu
   I05yYmek5gd5xO807ZiuTSe3Vmkx0OyooeJuuztlE5cGzpA3yOSEhfGrK
   vynq9ZqLbsRu1H0NRNlc+/5Bp7DRT0pBj5VF/YMyV19vnyhq5EOvDdaKW
   t4vvZUH7p6DhSPl21tXl9XVECBZ2zOr+Ef+OQ60ILCGGr9ChVO4XAktVU
   g==;
X-CSE-ConnectionGUID: U+aG2b4bQ12BA+jtYnR7OA==
X-CSE-MsgGUID: Hls/C7KUR8++eZct1FlVIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5220647"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5220647"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:33:00 -0800
X-CSE-ConnectionGUID: SXT30TvrSPabqXaIZqqK5g==
X-CSE-MsgGUID: LQY1Dy0oQyyWwrXWvcZ19g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13984828"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 03 Dec 2026 02:32:58 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ47U-000000003gc-0mfy;
	Thu, 03 Dec 2026 10:32:56 +0000
Date: Thu, 03 Dec 2026 11:31:57 +0100
From: kernel test robot <lkp@intel.com>
To: Mateusz Guzik <mjguzik@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Christian Brauner <brauner@kernel.org>
Subject: kernel/time/namespace.c:481:10: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261203113106.n3lyAHPh-lkp@intel.com>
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
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: c0aac5975bafc86f6817b14e9f71dcb5064a9183 ns: pad refcount
date:   12 months ago
config: i386-randconfig-2301-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203113106.n3lyAHPh-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203113106.n3lyAHPh-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: c0aac5975baf ("ns: pad refcount")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203113106.n3lyAHPh-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> kernel/time/namespace.c:481:10: sparse: sparse: Initializer entry defined twice
   kernel/time/namespace.c:483:10: sparse:   also defined here

vim +481 kernel/time/namespace.c

769071ac9f20b6 Andrei Vagin      2019-11-12  479  
769071ac9f20b6 Andrei Vagin      2019-11-12  480  struct time_namespace init_time_ns = {
c2bbd2db521b01 Christian Brauner 2025-11-10 @481  	.ns		= NS_COMMON_INIT(init_time_ns),
769071ac9f20b6 Andrei Vagin      2019-11-12  482  	.user_ns	= &init_user_ns,
afaa7b5ac7c874 Dmitry Safonov    2019-11-12  483  	.frozen_offsets	= true,
769071ac9f20b6 Andrei Vagin      2019-11-12  484  };
b36c823b9a4be5 Christian Brauner 2025-09-12  485  

:::::: The code at line 481 was first introduced by commit
:::::: c2bbd2db521b018c59fb0ff8e1cdfa8ee907ba88 ns: drop custom reference count initialization for initial namespaces

:::::: TO: Christian Brauner <brauner@kernel.org>
:::::: CC: Christian Brauner <brauner@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
