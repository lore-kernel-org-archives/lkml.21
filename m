Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290136;
	b=4/oo+v3kixX97YiFRYaK+2z2TIxNTwH2sqCnm8K+eIGBLYuY26KMmF2PH3zDlct1cZZj
	 PDSjhdZDIOEpRee8zo2AIblbQpgIMxt8faFd0qv9q0VSc86FzrTbZh83N7ZrUy5J0EQUN
	 urNw/AwD56cZvLy3bsHo36eOISRN32oflJ6TwAXKGld7mW7M5d8PPj8zj+9s25c/gbIr1
	 CM/0lCyajuFFrHBxNCH5L96W1WioE0R7P11zt4554zhgjte5HxlZPsNQrxFcNR7w/0GyE
	 rMFgoL85OQE6oKFhNHnLerXHDtMnBMmHUKAoa1hXU6FUyGYWEqSsycD0BsNgi4DmIug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290136;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=IHSpkBtvFu3/dmd/YiYZ72+aVUfqnUOrg847TWVNIBg=;
	b=CKupXbslBifRK/IcuBYS6zOv2pOcuGl0MMKcZPg006hHLXmIExdbzYAO2+/zzf4u/xZu
	 WrUpgNJaTLWfDrUKaplW4qYUFOxfWOD/T84XxP8IUgULIZ4Pw3nXCN4TeV2qDnCD414sI
	 fYIVjGwNvn4nqYkw79c8V/VVZx1ZBSQXpB9nyiD7h3YOh8bmDqkJSra3OoamUS2qc1eGu
	 0E+qmQqA6hFGH3UOKR61xLxXvwqL1H3jhVmi4XnLgCy+xUlnizaKVv9XIjE6qgsag3H01
	 C5L0ID0EPTbSrbmu2mi5You8RwLQ8To6hroUUyJxZlfNOiEAD1QZygMH4vFJnGnLS8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="JWArDo/t";
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AAAC606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AAAC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JWArDo/t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796290137; x=1827826137;
  h=date:from:to:cc:subject:message-id;
  bh=IHSpkBtvFu3/dmd/YiYZ72+aVUfqnUOrg847TWVNIBg=;
  b=JWArDo/t7TYE5IqBTUdzFPttd6fac7tq8EWeIQOEhYQjl748KuIwwuY5
   /Lic6U8TIxPzWweXfPjzDxiK4/S6YAtnga+W3r6cHj640lz/cCPhN+e8s
   sGJPGb8foNECFKBfsn4t9kRV2yAijmM9EAV6BjdZLM03Y+x+oMhKp2emi
   DUGmbpQ02eQruG2Bgpc7BABjs0vAEYmZO+6ZwQvD+a8A/9GSCKk0hU01V
   VynvQ3y4CcDRy5KAUpKK0GOSHdrrRlXl9N1NxFy8f2gRJIhiAYx2GJpq8
   H/b5kW+5gonS6Ngvpq2XVSv1LzFu7pHYAC1tuF+rC+voAmpEX837xPRZt
   A==;
X-CSE-ConnectionGUID: 6sBJZLzZS+O4mWT4x7xGlg==
X-CSE-MsgGUID: dAd5Fk6dSOq+z5JSo2bYoQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5150469"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5150469"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 01:28:56 -0800
X-CSE-ConnectionGUID: TrfxRM1fSzKpmIgVqsZVGg==
X-CSE-MsgGUID: RI0e34L0Qi6oi+SLyL3kOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13975499"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 03 Dec 2026 01:28:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ37T-000000003eg-1xe7;
	Thu, 03 Dec 2026 09:28:51 +0000
Date: Thu, 03 Dec 2026 10:28:37 +0100
From: kernel test robot <lkp@intel.com>
To: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Abel Vesa <abel.vesa@linaro.org>, Daniel Baluta <daniel.baluta@nxp.com>,
 Peng Fan <peng.fan@nxp.com>
Subject: drivers/clk/imx/clk-imx8ulp-sim-lpav.c:41:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203102216.YGyQAOCd-lkp@intel.com>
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
commit: fdc1dc7dd53b95805d3943ed36785c1ec812915e clk: imx: add driver for imx8ulp's sim lpav
date:   1 year, 1 month ago
config: nios2-randconfig-r2309-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203102216.YGyQAOCd-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203102216.YGyQAOCd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: fdc1dc7dd53b ("clk: imx: add driver for imx8ulp's sim lpav")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203102216.YGyQAOCd-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/clk/imx/clk-imx8ulp-sim-lpav.c:41:9: sparse: sparse: Initializer entry defined twice
   drivers/clk/imx/clk-imx8ulp-sim-lpav.c:41:9: sparse:   also defined here
   drivers/clk/imx/clk-imx8ulp-sim-lpav.c:42:9: sparse: sparse: Initializer entry defined twice
   drivers/clk/imx/clk-imx8ulp-sim-lpav.c:42:9: sparse:   also defined here
   drivers/clk/imx/clk-imx8ulp-sim-lpav.c:43:9: sparse: sparse: Initializer entry defined twice
   drivers/clk/imx/clk-imx8ulp-sim-lpav.c:43:9: sparse:   also defined here
   drivers/clk/imx/clk-imx8ulp-sim-lpav.c:140:9: sparse: sparse: Initializer entry defined twice
   drivers/clk/imx/clk-imx8ulp-sim-lpav.c:141:9: sparse:   also defined here

vim +41 drivers/clk/imx/clk-imx8ulp-sim-lpav.c

    39	
    40	static struct clk_imx8ulp_sim_lpav_gate gates[] = {
  > 41		IMX8ULP_HIFI_CLK_GATE("hifi_core", CORE, "core", 17),
    42		IMX8ULP_HIFI_CLK_GATE("hifi_pbclk", PBCLK, "bus", 18),
    43		IMX8ULP_HIFI_CLK_GATE("hifi_plat", PLAT, "plat", 19)
    44	};
    45	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
