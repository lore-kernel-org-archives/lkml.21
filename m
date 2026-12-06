Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556538;
	b=I9MVjCu8TVWTS0DEc3iQfm0koS/Sh1zwKHykq18rqzaM58BkqbSU/Y+2MWe9SbHUGGkS
	 g7x0PIyKW026rKMyn7QTFv4sUtUamv3aW/bfSscJR7HMzwmuyM+KWnYu9GCbYHd5JBlXZ
	 b2E3+KuXW9SPrN7TBrQpQl6902HuJMXPMVcT4dXPgWSi3QXPEhavtCiw8auBBi0IeE+E6
	 sGzYcBmyHkV4gE9nKVhol8ps123AsSs4nz9Umo8/GxqPoWyW0jKSjKIbHXsMuYmxiqXhZ
	 apD3WJmjYtIQ3XZn67Laecgs+TS6+74h6Mmu5MZfyl5hCry2vgLG9fmJk8bG75xPwQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556538;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=NVynN3X94Z97R5yBv0jnRn0kTjdDyw1MgYc/N2ay9Jk=;
	b=JWDksSAVYJ3X27/q3ns50k1thB+9yoPIyHBILhHwusWhpDKo/um4p2MTU/YwD11gYkH2
	 VNCBCndrLjL0lE24XWJaKozInVk+QWuP+OjHtj/GfLj6eYR7yHduwFFZ7IUGDVERmX2Ob
	 W/a/wkR//b0VqTdL6cnmNXQZnS8BAs3cBO632ejmu1j7KLjJ746KWU7C+Hu3mSpGKmxin
	 7+mUTwHzsf91ra2iNs7dn5UyykMVarYR3DlfZY1DQpXPP9d7+umyccqnSPRTH9gniJUUO
	 VhOkJVy0iHwD/QMVPqhRofEd0DPL6V3MyQyFA6cP5II8o4x1iBVc0SCX3vJuSCouDSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VDD58L9H;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08526606A337
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 11:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08526606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VDD58L9H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556537; x=1828092537;
  h=date:from:to:cc:subject:message-id;
  bh=NVynN3X94Z97R5yBv0jnRn0kTjdDyw1MgYc/N2ay9Jk=;
  b=VDD58L9HG5MolCJ7DFc3SLG2YFEl7cRSO443FI/F7C3eFLH/IX0m1+FB
   1mNQih5ykDWw85mehtABj48iBc0yeEy77NIl+/ItdqSxwu8vPwSzOrzxo
   I8KI8Q5iogoAyhH1SfD7rW+4fb55/Uv4cH+LqZfD51VxFGu2OTZZSe1pc
   mJC8rMoMwkPFvafYbcxSSxE2WENYQBejPaNJzTW0u49wZbHL2MS/3IcHD
   b+C/J7COMCrmVlthQIywm6jc4AZoqxn0XX9FKy8KY4jxxoDWGBxhY2Yzc
   jOzw5L7L7tZ2TkxuvTJzgUW0WBOFev9ea6aNBsJmkQ+0baLUnhbO/D+YZ
   w==;
X-CSE-ConnectionGUID: FP3T4JrhTZy4S8bgs6r/SA==
X-CSE-MsgGUID: pYf38S2yTb+bnN51HRzmmw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393317"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393317"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:57 -0800
X-CSE-ConnectionGUID: yZ/H4bMKQr2Rmcg9GGSmGw==
X-CSE-MsgGUID: oC8qXafaQV6r/C0F378Y7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5930825"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 03:28:55 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQH-000000004ws-1U8E;
	Sun, 06 Dec 2026 11:28:53 +0000
Date: Sun, 06 Dec 2026 12:28:38 +0100
From: kernel test robot <lkp@intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Srinivas Kandagatla <srini@kernel.org>
Subject: drivers/nvmem/core.c:1061:15: sparse: sparse: incorrect type
 in initializer (different base types)
Message-ID: <20261205085222.ng09iXZK-lkp@intel.com>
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
head:   28a23309c8e40d651faf4cc3cc9b71458a11b987
commit: 6a7b4134fb7ad56c62dcce032607eda51f2ced24 nvmem: protect nvmem_device::ops with SRCU
date:   9 weeks ago
config: sparc-randconfig-r2300-20261203 (https://download.01.org/0day-ci/archive/20261205/20261205085222.ng09iXZK-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 14.4.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205085222.ng09iXZK-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 6a7b4134fb7a ("nvmem: protect nvmem_device::ops with SRCU")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205085222.ng09iXZK-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/nvmem/core.c:1061:15: sparse: sparse: incorrect type in initializer (different base types) @@     expected void *__tmp @@     got struct nvmem_operations * @@
   drivers/nvmem/core.c:1061:15: sparse:     expected void *__tmp
   drivers/nvmem/core.c:1061:15: sparse:     got struct nvmem_operations *
   drivers/nvmem/core.c:1084:15: sparse: sparse: incorrect type in initializer (different base types) @@     expected void *__tmp @@     got struct nvmem_operations * @@
   drivers/nvmem/core.c:1084:15: sparse:     expected void *__tmp
   drivers/nvmem/core.c:1084:15: sparse:     got struct nvmem_operations *

vim +1061 drivers/nvmem/core.c

  1047	
  1048		blocking_notifier_call_chain(&nvmem_notifier, NVMEM_ADD, nvmem);
  1049	
  1050		return nvmem;
  1051	
  1052	#ifdef CONFIG_NVMEM_SYSFS
  1053	err_destroy_layout:
  1054		nvmem_destroy_layout(nvmem);
  1055	#endif
  1056	err_remove_dev:
  1057		device_del(&nvmem->dev);
  1058	err_remove_compat:
  1059		nvmem_sysfs_remove_compat(nvmem);
  1060	err_put_device:
> 1061		ops = rcu_replace_pointer(nvmem->ops, NULL, true);
  1062		synchronize_srcu(&nvmem->srcu);
  1063		put_device(&nvmem->dev);
  1064		kfree(ops);
  1065	
  1066		return ERR_PTR(rval);
  1067	}
  1068	EXPORT_SYMBOL_GPL(nvmem_register);
  1069	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
