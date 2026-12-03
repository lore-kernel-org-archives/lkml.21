Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299624;
	b=T/JO3wSLnKBvxwCSRdu6ADQA/5AHRUhCe8T4txOCzkDmXnFiZmutMncv8miZxDr4kxj6
	 LYRU6Zecs6b7WhDLmXnLSbbCxJP+rEF+ttzoESFeOn8o4XlXHB5Bw6uWiVUq369OU0gkS
	 FZHnl6sqPIluURcB5eAMx+RmkipXh1NM2gooyAXVa9uY0HUb0MpLiGGwGwW1jdP7Oxlnn
	 VsM/aFk+Q5+IRUTHy88/eu9PFDwgOzl+aVRGbbTWaVEuJJ/ivdxTL+/xh41DdFk5Px8t+
	 eul48JWh2MrTf/5RSw0bq3xmL17D8W6kZ77VC/KoYOxP47s8zpFYoqoGUxLhhNUJ+Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299624;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=DTE6NYufO/Tuy55Xt8MGNJGqFGV851jC6RIfblNEDQ0=;
	b=yQ1Y4+Mu91mTJSiBudb6ZUKR20KnjuWra/XEOpMXMoL+0pWBvAZ03v5QN2hXa0AtDll7
	 BRcqhzCCENjPSPDT8x4vPf/hNPyHeDUf0MuYnpP06k7KZE862jpI23EeioWVQlQaTG96q
	 D0dmgdUKFY7906PPsIP1oKHGPDHiZ60ZDP7H0jNl3+TDbDxvYaK0vvvBNF5WP6asgGyiz
	 1w6+22FXZ5vECwfSZVuUk9v1YSX22EsdADDPjw1MnKI9OLlnALB3IpVZXMUbFrOLy+uNY
	 3xjoEHLfE9fjwq49xAEVKzPEo+dqNo649XEfMoFlrL46+MA/InIDf3DarLJ5CKEzPmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BOU9VR5+;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E9F7606A68F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:07:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E9F7606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BOU9VR5+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796299623; x=1827835623;
  h=date:from:to:cc:subject:message-id;
  bh=l4jtwNGK/n8PwyfEVWD7u1WvADjiM3tikK2PJl4liqM=;
  b=BOU9VR5+uyc+RzM96msDvfEBp1sfaVXsqzdVBjqBiTRCCo45rJCBO5H/
   4MyXSBeMOv9s9+g68yuxp7dTA6AzP4/jZtc+vkdAa5NdyYzK792FEStld
   giZmbmM1TxJirVYy/FHPkwr25QTEXyc4EthzT/GOEX6ujQIEEJY+HbyyW
   qzGQ0pQwGwDNwmPvDxZI3h7V0Fk2DP0IftCbqajYlm13JyxZs0Ww6CUVY
   YvrftKQUCnhxix6Z+3ONMx0+Yz7ifVuGw2t7FHbw9YxWW6CV778zNh+BJ
   MaVepoBNm8/hSQJJoEO2Eee55+5pMdcX32umHK/S5hip8UyuWKggVgv0E
   A==;
X-CSE-ConnectionGUID: goaOZlUrR3K6NRVZQrZXiA==
X-CSE-MsgGUID: p69xksgVRD+saOwgUd6Z2Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5985"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5985"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 04:07:03 -0800
X-CSE-ConnectionGUID: 41WzuyAbR1iAADsr5hoVPw==
X-CSE-MsgGUID: M1dchYcWR5SsAp+ds09rvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14303491"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 03 Dec 2026 04:07:01 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ5aV-000000003j2-0QQH;
	Thu, 03 Dec 2026 12:06:59 +0000
Date: Thu, 03 Dec 2026 13:06:54 +0100
From: kernel test robot <lkp@intel.com>
To: Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Ulf Hansson <ulfh@kernel.org>
Subject: drivers/mmc/host/sdhci-cadence-core.c:719:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203125624.9Gzzxzkt-lkp@intel.com>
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
commit: 882fb340a9568d2c2a976cb2982921a17303569e mmc: sdhci-cadence: add Cadence SD6HC support
date:   3 months ago
config: x86_64-randconfig-r2306-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203125624.9Gzzxzkt-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203125624.9Gzzxzkt-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 882fb340a956 ("mmc: sdhci-cadence: add Cadence SD6HC support")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203125624.9Gzzxzkt-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/mmc/host/sdhci-cadence-core.c:719:9: sparse: sparse: Initializer entry defined twice
   drivers/mmc/host/sdhci-cadence-core.c:723:9: sparse:   also defined here

vim +719 drivers/mmc/host/sdhci-cadence-core.c

   701	
   702	static const struct of_device_id sdhci_cdns_match[] = {
   703		{
   704			.compatible = "socionext,uniphier-sd4hc",
   705			.data = &sdhci_cdns_uniphier_drv_data,
   706		},
   707		{
   708			.compatible = "amd,pensando-elba-sd4hc",
   709			.data = &sdhci_elba_drv_data,
   710		},
   711		{
   712			.compatible = "mobileye,eyeq-sd4hc",
   713			.data = &sdhci_eyeq_drv_data,
   714		},
   715		{
   716			.compatible = "cdns,sd4hc",
   717			.data = &sdhci_cdns4_drv_data,
   718		},
 > 719		{
   720			.compatible = "cdns,sd6hc",
   721			.data = &sdhci_cdns6_drv_data,
   722		},
   723		{ /* sentinel */ }
   724	};
   725	MODULE_DEVICE_TABLE(of, sdhci_cdns_match);
   726	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
