Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289536;
	b=hH/g8CPSQgcnv2HDdWaDpuYhQ04s4xiZLWqYHO4o/lub4LaDen/1cIpaFYG5UoIV36nQ
	 l4N0AvZL5ydqSvv6PBTi7U1zf22gUJGsSLfsGqy/Y+Fei4sYLEUiLDSXmngzhinoAPV+p
	 2/D5ou/FmTYaeqfzK7nP8MFPY98XHnAclYkclw3A9f7Lbz6xgjYytOyJwqNgW60ECC4PK
	 LyXCpVfXt4oEh9aNtynm6V6sjs2g+0cjOT6s1ABe8SyIUZwMttrbig3HKjfz5gai0ZntN
	 Uhk4SER7wffmrpJLaSNEhsaLVCN5mFEDAApg3+ckqg2gYgC+xygmTGlleraER7EPskQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289536;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=JL2FsMXMwB+l4zy9ic92Mh5pD7D/ARkcfYqfm7XEDhY=;
	b=T2VdxmC1usyRE05YxqwvoXlsH5KjcCfopNNNRbDU79BRK6AYqidVzlOk/K7m6/f8A5y9
	 QBMqXyDWacGOA0jSvkep2/J1D8iNGRzLxe3+Rjm/ROLBwbZDWuPkPUqTfk8k9jEgEehrh
	 YoaAF66oobMwarK6qv0Snt5y1bFL97wokxMev8Ve6SU9SLrej/xWwAQBGmn3BoVjeyzGi
	 vlK5icTagOdUte5URmJbCtjJ6WM8rv+cg997vsgjqDkJ0zAyLCoWnkuNX8Rl8yVfdbW+u
	 Y0g6oir+N9mGWShPaQ2a27UmnNzdp0ViGyGyDESJDpbtMh3G5TzH6948WWvn4hYhAhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HuhEtGjr;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73958606A68B
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73958606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HuhEtGjr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796289536; x=1827825536;
  h=date:from:to:cc:subject:message-id;
  bh=JL2FsMXMwB+l4zy9ic92Mh5pD7D/ARkcfYqfm7XEDhY=;
  b=HuhEtGjrseebmDA3481y4FZcl6AXz6TNdyHHEe/XB/WN0EWmO2HdLF4y
   sk04qn+rXKD/RS4mgRCtFqznyC9PmddLdKNrXQLh/9FEk/gEGGRwJwDTu
   GnjzDVgDEmYfXK9cKkUXPzcfZA2cw4XEVHCV4p63pVuYijGbztYhPw1xA
   ZeOeUd13PTM+TYqSn8nEWcS7uZJ2nY0el2NMpg41YvyA6jo9rE2w/zzrK
   USUAkQGbky1z1iHh9aS83PmFZEAGp/MK9LBJjbiwlGMKiT7R4F28Xo8/0
   NNO4teHAhv+7yIZCdAwIAotLVRyhgR6yO4/E4Yu1Nm0gfJ8UtM7zeYtrq
   g==;
X-CSE-ConnectionGUID: rKmhuJBaQuOxshzWiAHuyA==
X-CSE-MsgGUID: 93G3/r0PRxOyiBAkMKq7Tg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5251186"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5251186"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 01:18:55 -0800
X-CSE-ConnectionGUID: lY1017avQf23ARrO/pwfmg==
X-CSE-MsgGUID: lxAB5iB6RtqpmzTGQmBiQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14082629"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 03 Dec 2026 01:18:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ2xn-000000003eM-0TEe;
	Thu, 03 Dec 2026 09:18:51 +0000
Date: Thu, 03 Dec 2026 10:18:06 +0100
From: kernel test robot <lkp@intel.com>
To: Rosen Penev <rosenp@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@nxp.com>
Subject: drivers/dma/bestcomm/bestcomm.c:31:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203101404.t3TCDPyS-lkp@intel.com>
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
commit: 57946765c242005bdb16d17944c27662c8c5b013 dmaengine: bestcomm: Enable compile testing
date:   8 weeks ago
config: powerpc64-randconfig-r2300-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203101404.t3TCDPyS-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 15.3.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203101404.t3TCDPyS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 57946765c242 ("dmaengine: bestcomm: Enable compile testing")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203101404.t3TCDPyS-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/dma/bestcomm/bestcomm.c:94:30: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void volatile [noderef] __iomem *a @@     got struct bcom_bd *bd @@
   drivers/dma/bestcomm/bestcomm.c:94:30: sparse:     expected void volatile [noderef] __iomem *a
   drivers/dma/bestcomm/bestcomm.c:94:30: sparse:     got struct bcom_bd *bd
   drivers/dma/bestcomm/bestcomm.c:185:19: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void volatile [noderef] __iomem *a @@     got unsigned int [usertype] *[assigned] var @@
   drivers/dma/bestcomm/bestcomm.c:185:19: sparse:     expected void volatile [noderef] __iomem *a
   drivers/dma/bestcomm/bestcomm.c:185:19: sparse:     got unsigned int [usertype] *[assigned] var
   drivers/dma/bestcomm/bestcomm.c:186:19: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void volatile [noderef] __iomem *a @@     got unsigned int [usertype] *[assigned] inc @@
   drivers/dma/bestcomm/bestcomm.c:186:19: sparse:     expected void volatile [noderef] __iomem *a
   drivers/dma/bestcomm/bestcomm.c:186:19: sparse:     got unsigned int [usertype] *[assigned] inc
   drivers/dma/bestcomm/bestcomm.c:192:21: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void volatile [noderef] __iomem *d @@     got unsigned int [usertype] *[assigned] desc @@
   drivers/dma/bestcomm/bestcomm.c:192:21: sparse:     expected void volatile [noderef] __iomem *d
   drivers/dma/bestcomm/bestcomm.c:192:21: sparse:     got unsigned int [usertype] *[assigned] desc
   drivers/dma/bestcomm/bestcomm.c:193:25: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void volatile [noderef] __iomem *d @@     got unsigned int [usertype] * @@
   drivers/dma/bestcomm/bestcomm.c:193:25: sparse:     expected void volatile [noderef] __iomem *d
   drivers/dma/bestcomm/bestcomm.c:193:25: sparse:     got unsigned int [usertype] *
   drivers/dma/bestcomm/bestcomm.c:194:21: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void volatile [noderef] __iomem *d @@     got unsigned int [usertype] *[assigned] inc @@
   drivers/dma/bestcomm/bestcomm.c:194:21: sparse:     expected void volatile [noderef] __iomem *d
   drivers/dma/bestcomm/bestcomm.c:194:21: sparse:     got unsigned int [usertype] *[assigned] inc
   drivers/dma/bestcomm/bestcomm.c:301:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void volatile [noderef] __iomem *a @@     got struct bcom_tdt *tdt @@
   drivers/dma/bestcomm/bestcomm.c:301:27: sparse:     expected void volatile [noderef] __iomem *a
   drivers/dma/bestcomm/bestcomm.c:301:27: sparse:     got struct bcom_tdt *tdt
   drivers/dma/bestcomm/bestcomm.c:302:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void volatile [noderef] __iomem *a @@     got unsigned int [usertype] *ctx @@
   drivers/dma/bestcomm/bestcomm.c:302:27: sparse:     expected void volatile [noderef] __iomem *a
   drivers/dma/bestcomm/bestcomm.c:302:27: sparse:     got unsigned int [usertype] *ctx
   drivers/dma/bestcomm/bestcomm.c:303:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void volatile [noderef] __iomem *a @@     got unsigned int [usertype] *var @@
   drivers/dma/bestcomm/bestcomm.c:303:27: sparse:     expected void volatile [noderef] __iomem *a
   drivers/dma/bestcomm/bestcomm.c:303:27: sparse:     got unsigned int [usertype] *var
   drivers/dma/bestcomm/bestcomm.c:304:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void volatile [noderef] __iomem *a @@     got unsigned int [usertype] *fdt @@
   drivers/dma/bestcomm/bestcomm.c:304:27: sparse:     expected void volatile [noderef] __iomem *a
   drivers/dma/bestcomm/bestcomm.c:304:27: sparse:     got unsigned int [usertype] *fdt
   drivers/dma/bestcomm/bestcomm.c:307:35: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void volatile [noderef] __iomem *d @@     got unsigned int [usertype] * @@
   drivers/dma/bestcomm/bestcomm.c:307:35: sparse:     expected void volatile [noderef] __iomem *d
   drivers/dma/bestcomm/bestcomm.c:307:35: sparse:     got unsigned int [usertype] *
>> drivers/dma/bestcomm/bestcomm.c:31:9: sparse: sparse: Initializer entry defined twice
   drivers/dma/bestcomm/bestcomm.c:32:9: sparse:   also defined here
   drivers/dma/bestcomm/bestcomm.c:456:9: sparse: sparse: Initializer entry defined twice
   drivers/dma/bestcomm/bestcomm.c:457:9: sparse:   also defined here

vim +31 drivers/dma/bestcomm/bestcomm.c

2f9ea1bde0d12d8 arch/powerpc/sysdev/bestcomm/bestcomm.c Sylvain Munaut   2007-09-16  27  
66ffbe490b61568 arch/powerpc/sysdev/bestcomm/bestcomm.c Grant Likely     2008-01-24  28  /* MPC5200 device tree match tables */
57c0342239b028d drivers/dma/bestcomm/bestcomm.c         Fabian Frederick 2015-03-16  29  static const struct of_device_id mpc52xx_sram_ids[] = {
66ffbe490b61568 arch/powerpc/sysdev/bestcomm/bestcomm.c Grant Likely     2008-01-24  30  	{ .compatible = "fsl,mpc5200-sram", },
66ffbe490b61568 arch/powerpc/sysdev/bestcomm/bestcomm.c Grant Likely     2008-01-24 @31  	{ .compatible = "mpc5200-sram", },
66ffbe490b61568 arch/powerpc/sysdev/bestcomm/bestcomm.c Grant Likely     2008-01-24  32  	{}
66ffbe490b61568 arch/powerpc/sysdev/bestcomm/bestcomm.c Grant Likely     2008-01-24  33  };
66ffbe490b61568 arch/powerpc/sysdev/bestcomm/bestcomm.c Grant Likely     2008-01-24  34  
2f9ea1bde0d12d8 arch/powerpc/sysdev/bestcomm/bestcomm.c Sylvain Munaut   2007-09-16  35  

:::::: The code at line 31 was first introduced by commit
:::::: 66ffbe490b6156898364b3f20a571a78f8d77bc8 [POWERPC] mpc5200: normalize compatible property bindings

:::::: TO: Grant Likely <grant.likely@secretlab.ca>
:::::: CC: Grant Likely <grant.likely@secretlab.ca>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
