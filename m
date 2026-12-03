Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293318;
	b=tMLFqvib9UYPguN/lwRnsFMK3S8uUFnR8bo6gJD67W+fLQYWokl1g+ocXRMMuCR6teE/
	 Et6ePsz+EK0H/6wWehTU9Si+DLtzmSBtaypuADEeb59wWBKirYoO53THcfLIqV/fe2csH
	 9WSnPcOWqxEWB205x/zAHAajq4uRLmxHTjIKg16KzLOr0G/r7jrTRpk/ciiMxI1PLf4tv
	 vR2bLruM/ixF6TtQwCCC+avLAin9CAt/lCAVO47orMxqjJb3eLOv5SXMqWCAK3rOcu6t8
	 J7etEmktmWBV9IF51aL3itdLVvIgK3G9QtJuQ7+WdXAb5ug6TwZbAyLLYm6RtAYMIpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293318;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=00zWv50FpRg8zce+Dd8Tuy0AP+DQ2McSqjvFFK2Jslc=;
	b=HTi0SssH7TjwAPFbwlH3bduEGzfcud8qXhgKqi5C106LH0HDaiSdIPm5aZau1R84urEX
	 BthjTFFZZDgQ0xwoDAEYYfry+YBmHqjbNtPvHeoCtDXNFmdoYBMmOP/ozbmMgt8bQW7IE
	 +r6UYdWJTK4jJTPWVfRF3Oz9FVWvmCTgDH4vfBBEShS6acgonNIjnYCo0xEAF4CpL5VgR
	 BJ3MZPLHJtPu9iOBGiXx5cOCoXd60DjJwHvnABwckEriaznyjMizFl0xYmH56LjLx5eTU
	 skEm+9Y46jjDeTYuN7B1ZSKBcXujLkJ14S8AONSno5/qWJUdu3uhE/M90ofwxPBvsEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qe+asRFp;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BAF606A33A
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1BAF606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qe+asRFp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796293319; x=1827829319;
  h=date:from:to:cc:subject:message-id;
  bh=00zWv50FpRg8zce+Dd8Tuy0AP+DQ2McSqjvFFK2Jslc=;
  b=Qe+asRFpgDedu8uYCuALAelSxVNb6YzOZZINi0E+NxKydLeoMPdZ8CBG
   ErHUu690w5OffMFouoIJ1dinesHu6gHSB+lUSIWB+U7nfYZuKBAz0ylAR
   B4wXDLbnIliv3jg2sWDlMNKplHNCorXBfaRek8HtMpNuBs4MKPdwmrQ+l
   G89t1uz8eiNfdcoWjgYoap+Zqac3xMM6AKeAlUYeKMUk4Ouo5Y27g7WIJ
   7iCpLXa/B69C0b4tpLffCfQIM8/3hVA2Sw3RmcnITB8FK9OR/WP9VcRmN
   VH3YJ6JYuqPLJdtQh6Y6Anw6O2iCkqn6AV+Chg3ploC4wPU0wJVhwwFGb
   g==;
X-CSE-ConnectionGUID: cSgFeO4CREijzqdnpG3PUg==
X-CSE-MsgGUID: oISrDZoxTtaek5BLJ9OQOw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5150853"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5150853"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:21:58 -0800
X-CSE-ConnectionGUID: vTcstxGcS8GJR0+VSpaw/w==
X-CSE-MsgGUID: g7d+YBrLS/eM6+rAUbN9Ow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13911149"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 03 Dec 2026 02:21:56 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ3wn-000000003fx-429N;
	Thu, 03 Dec 2026 10:21:53 +0000
Date: Thu, 03 Dec 2026 11:21:17 +0100
From: kernel test robot <lkp@intel.com>
To: Radu Sabau <radu.sabau@analog.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>
Subject: drivers/iio/adc/ad4691.c:757:9: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261203111302.ktkJAvh1-lkp@intel.com>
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
commit: 40850443aa1239f71fc65b870a0f0ecd54e42c9d iio: adc: ad4691: add initial driver for AD4691 family
date:   6 months ago
config: x86_64-randconfig-r2306-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203111302.ktkJAvh1-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203111302.ktkJAvh1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 40850443aa12 ("iio: adc: ad4691: add initial driver for AD4691 family")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203111302.ktkJAvh1-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/iio/adc/ad4691.c:757:9: sparse: sparse: Initializer entry defined twice
   drivers/iio/adc/ad4691.c:758:9: sparse:   also defined here

vim +757 drivers/iio/adc/ad4691.c

   752	
   753	static const struct of_device_id ad4691_of_match[] = {
   754		{ .compatible = "adi,ad4691", .data = &ad4691_chip_info },
   755		{ .compatible = "adi,ad4692", .data = &ad4692_chip_info },
   756		{ .compatible = "adi,ad4693", .data = &ad4693_chip_info },
 > 757		{ .compatible = "adi,ad4694", .data = &ad4694_chip_info },
   758		{ }
   759	};
   760	MODULE_DEVICE_TABLE(of, ad4691_of_match);
   761	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
