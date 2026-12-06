Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556538;
	b=HmkmXyxoz/dm0RVvxiaAKdkvO+kgqaMgHvSDL5ngOOMZJNj/D8UPWhxwVmh4KPyBZwD2
	 EORoBr2CmEe/4IppiQLwaoe67/QlmgzK1IyH74wTtyn7mSJa14J6xQKj3BKhxyeHy8J0f
	 GKVV16v7ITOp7j+m6bmAwc/7Pz1eQjbGL2OK16hnfBsEKKdPXaN99xF4p/AXQjVXUbYEA
	 jRYJMF4Bhj413O++Xpj3MDXA01DzIxtMw7T1DVx8IcpYb2NcGSDcUIlqbbVwXmaN6I66K
	 sX7JJJA0gJ3cmWAxw25PT6By0s3LtAl83+R8iVncaqv4z1jJDSVe0WPhQ+CDe+9dXEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556538;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=fvF6aLLx2u6Umrtxd367UM7S8N9vDF72DhtvKJkrObk=;
	b=BNGE5e5AVAZbWds7fjd6XDxB0yIlMU5juN83EhGM1FNIHuPNc9l8hbIqaV8SwI+UrvS5
	 CLexWog4IPbvF2zqZkuokiM2ptL4/yThFWoRt00k6jHRaYVqP0QCUDvllB3sm1b2d5tEj
	 Ic8/NiQT9GMDjVZVX1kiWuo1reSGuTcJINuSpALh5Zioi48S6c+b45H0H1mbUzooM9B1w
	 ol5ASpsSXEnP1+FGkreoHoZeKqlDi947dSrsR7HrKlAUCNgxVELUflxsXC9HLAXywuYW4
	 9K0eF+vfUCtCRo+bLsZQ7KIeDL9+yVN9n9+kLUv0mxW6ru3At/9jg89UdV5JrjJ6TEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lEgw380O;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F32606A330
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 11:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34F32606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lEgw380O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556538; x=1828092538;
  h=date:from:to:cc:subject:message-id;
  bh=fvF6aLLx2u6Umrtxd367UM7S8N9vDF72DhtvKJkrObk=;
  b=lEgw380OqVRx0G/tSzOPvUsYfAnlwLyj/gfRc+aSYNWPKygvj05qQBa7
   dUC105PXk/nTolcudU2vZ96fXUS7xYDIkuZ2OJ/SY83R/Xzxgcii2zhdk
   bwyxXGC8GR0gmRaEMPUOm4VEBkZ2DAZ0yadLRsdob1vtIERjlFKXaLoc0
   meJ8vyvi1lRuT4AiKW9ASG01hSndrNxI/CA0LIq1R92xyLCoENJWe3KSo
   ti2PX7zqbvqrCFromerq4KLCFeygSwCa/dy3ZgWFn0pmhWGoiAezDaKTG
   aqxvnnBeuyGqO0HL6QMp8sUMJM8nCSGYW2UhJz2htviecurOSOU/noVvU
   Q==;
X-CSE-ConnectionGUID: AhSFRgieTQuLLXqlroj4JQ==
X-CSE-MsgGUID: m9QzhCO9RmeJI7/Yn108eA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393319"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393319"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:57 -0800
X-CSE-ConnectionGUID: c4bCfJ2XSIWbkGmhARwbTg==
X-CSE-MsgGUID: iORtLHN3R6Szo2o2zuYL3Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5930827"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 03:28:55 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQH-000000004wp-1IuN;
	Sun, 06 Dec 2026 11:28:53 +0000
Date: Sun, 06 Dec 2026 12:28:33 +0100
From: kernel test robot <lkp@intel.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Felix Fietkau <nbd@nbd.name>
Subject: drivers/net/wireless/mediatek/mt76/npu.c:487:15: sparse:
 sparse: incorrect type in initializer (different base types)
Message-ID: <20261205065756.MAVmJQWB-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Hi Lorenzo,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   28a23309c8e40d651faf4cc3cc9b71458a11b987
commit: 377aa17d2aedc98d1c3bbe7e49b22a0c76308b0e wifi: mt76: mt7996: Add NPU offload support to MT7996 driver
date:   1 year ago
config: arm-randconfig-r2310-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205065756.MAVmJQWB-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project c99f32ca9e5361a2006927ca6839a4eb93832d0e)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205065756.MAVmJQWB-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 377aa17d2aed ("wifi: mt76: mt7996: Add NPU offload support to MT7996 driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205065756.MAVmJQWB-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/net/wireless/mediatek/mt76/npu.c:487:15: sparse: sparse: incorrect type in initializer (different base types) @@     expected void *__tmp @@     got struct airoha_npu * @@
   drivers/net/wireless/mediatek/mt76/npu.c:487:15: sparse:     expected void *__tmp
   drivers/net/wireless/mediatek/mt76/npu.c:487:15: sparse:     got struct airoha_npu *
>> drivers/net/wireless/mediatek/mt76/npu.c:492:19: sparse: sparse: incorrect type in initializer (different base types) @@     expected void *__tmp @@     got struct airoha_ppe_dev * @@
   drivers/net/wireless/mediatek/mt76/npu.c:492:19: sparse:     expected void *__tmp
   drivers/net/wireless/mediatek/mt76/npu.c:492:19: sparse:     got struct airoha_ppe_dev *

vim +487 drivers/net/wireless/mediatek/mt76/npu.c

7fb554b1b623c7d Lorenzo Bianconi 2025-10-17  479  
7fb554b1b623c7d Lorenzo Bianconi 2025-10-17  480  void mt76_npu_deinit(struct mt76_dev *dev)
7fb554b1b623c7d Lorenzo Bianconi 2025-10-17  481  {
7fb554b1b623c7d Lorenzo Bianconi 2025-10-17  482  	struct airoha_ppe_dev *ppe_dev;
7fb554b1b623c7d Lorenzo Bianconi 2025-10-17  483  	struct airoha_npu *npu;
7fb554b1b623c7d Lorenzo Bianconi 2025-10-17  484  
7fb554b1b623c7d Lorenzo Bianconi 2025-10-17  485  	mutex_lock(&dev->mutex);
7fb554b1b623c7d Lorenzo Bianconi 2025-10-17  486  
7fb554b1b623c7d Lorenzo Bianconi 2025-10-17 @487  	npu = rcu_replace_pointer(dev->mmio.npu, NULL,
7fb554b1b623c7d Lorenzo Bianconi 2025-10-17  488  				  lockdep_is_held(&dev->mutex));
7fb554b1b623c7d Lorenzo Bianconi 2025-10-17  489  	if (npu)
7fb554b1b623c7d Lorenzo Bianconi 2025-10-17  490  		airoha_npu_put(npu);
7fb554b1b623c7d Lorenzo Bianconi 2025-10-17  491  
7fb554b1b623c7d Lorenzo Bianconi 2025-10-17 @492  	ppe_dev = rcu_replace_pointer(dev->mmio.ppe_dev, NULL,

:::::: The code at line 487 was first introduced by commit
:::::: 7fb554b1b623c7da845521604bd05fa9570d07bc wifi: mt76: Introduce the NPU generic layer

:::::: TO: Lorenzo Bianconi <lorenzo@kernel.org>
:::::: CC: Felix Fietkau <nbd@nbd.name>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
