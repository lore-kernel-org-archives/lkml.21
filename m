Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284434;
	b=E6hHvfY/o9BLxtRyTfe7FpHSJDVhnW1P84d9yfaNmN2BpDDtc+5fHK6yQ+q9SrxpLi3k
	 L5r96EugsNUzDJKU9SzU3SFxknx8TvKUUB+MG81i8W+92W/vQtXU526HsJw11riuMCpqj
	 8Ogk9lJZCZmnrGWatG3r3cMrIOVC+4ZSLettyPjVCzJabQKRtO1OqdlYo3HSjOb3NoYaa
	 PthHHXmnz2fddMeiHYwbqGqIt68aVxK8fwdZjFw7rRhvyqz/juoGLRGS6dhM6T+oa9pSs
	 QHIg893WfpOUvtLVhucBY0/X2xQSvJ27ldhy3fI/0lUAKLvwlKJjvE4Ficab46S8bMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284434;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=vPSEiVTRIEreXIZ1Lb+ZhZ/gX6q3nuq+0JdIV9QjZ0M=;
	b=vxGQe+D9al6cE7iJTK60qqlB2ZZQa/jM78Zx1nlEBy6OV98isf1rquQeIcG+2DNfgyAN
	 61F6o7Qzme3fnSMqPTVozhq0uDitl9/RfVg77Hm1YQZ70RHizRS9vBbvMcTHn4G/f2aZk
	 QxhOGCxo3USDv8npuwGL9kGG1Xqhia2Q172C4jES/pu10hhj+IIXCzEwCtkTM+cQ0UkOr
	 TBSFoyct81b/eGJoh91rtPbKn4hvDDobYvocFPud69n5WhpzkWeM282ZdFlU8TMWTZ0PA
	 HP1DLXQSmFCEuY8j42jh7cQfDphwRLMH3qhW48fjLBiwoycRocCTIO0JbUXaV4mUU5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q2CuWLWY;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE7A606A335
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEE7A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q2CuWLWY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796284434; x=1827820434;
  h=date:from:to:cc:subject:message-id;
  bh=vPSEiVTRIEreXIZ1Lb+ZhZ/gX6q3nuq+0JdIV9QjZ0M=;
  b=Q2CuWLWYJ9gYrEXTldp71yoj9ZTkW9bChLNqxUvpgSIpt/8S8UDVfCC/
   +vpMRtvuEPrNrQDEeOO21eKuxzY+/qzTYUzuQr8f0MDfwoC3xSPokYPfV
   c1ktMhxYf+l/WK8bEPEKcF77LGrzuWTtAcV1RXuO83Er8s9Sb+eVadHZD
   ph97216FrsqxRkQjzCuEUJVQjTdiagHKD7CgdJ+UNWbhwWlbia5Ws2M6Q
   pcqfD7XBOpk9IyQpH0bRTgReaRpAJCwbOQUt8624gZRhii3+3x3XqZL0R
   geSlCUzuWx0FaFf89AgZLmp72lK0PpSNmp5jdb/uQoifW+10ouHTyW42j
   w==;
X-CSE-ConnectionGUID: AffkAdTFTLqLDGaAWqmLZQ==
X-CSE-MsgGUID: VEJuBtaRSyW+rqiUHpLT2Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5239313"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5239313"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 23:53:52 -0800
X-CSE-ConnectionGUID: 778X1fgRSG6+oVm1c7jDgQ==
X-CSE-MsgGUID: 3zca3zpjQAegXSzxKRLd4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13989435"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 02 Dec 2026 23:53:51 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ1dV-000000003cW-1vFi;
	Thu, 03 Dec 2026 07:53:49 +0000
Date: Thu, 03 Dec 2026 08:53:44 +0100
From: kernel test robot <lkp@intel.com>
To: Chris Morgan <macromorgan@hotmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Neil Armstrong <neil.armstrong@linaro.org>
Subject: drivers/gpu/drm/panel/panel-anbernic-td4310.c:238:9: sparse:
 sparse: Initializer entry defined twice
Message-ID: <20261203084504.JmvTbAcK-lkp@intel.com>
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
commit: a81b4fe69e7bd2667524182e76c635f04c1ead7e drm/panel: anbernic-td4310: Add RG Vita Pro panel
date:   6 months ago
config: powerpc64-randconfig-r2300-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203084504.JmvTbAcK-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 15.3.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203084504.JmvTbAcK-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: a81b4fe69e7b ("drm/panel: anbernic-td4310: Add RG Vita Pro panel")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203084504.JmvTbAcK-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/panel/panel-anbernic-td4310.c:238:9: sparse: sparse: Initializer entry defined twice
   drivers/gpu/drm/panel/panel-anbernic-td4310.c:242:9: sparse:   also defined here

vim +238 drivers/gpu/drm/panel/panel-anbernic-td4310.c

   236	
   237	static const struct of_device_id panel_anbernic_td4310_of_match[] = {
 > 238		{
   239			.compatible = "anbernic,panel-vita-pro",
   240			.data = &anbernic_vitapro_info,
   241		},
   242		{ }
   243	};
   244	MODULE_DEVICE_TABLE(of, panel_anbernic_td4310_of_match);
   245	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
