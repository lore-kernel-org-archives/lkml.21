Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297763;
	b=oXY6IvoGo/XfykAjR/m/nYN4tTAMtXeWzm2L930UQ0vkzKyTegJD5VWiVCvq4Pem9uGg
	 AI0SBz4XX/EnOrvFn+gQrXwl3BBO/WitU5mDsRqQHQ3oUZSLtPQp6ECG0Uv4oYa+UdAFD
	 rGxlVuaQk2r+MUCsv1nFMaYBCG2Maz+YGpSx1i8s6CIs2DQBXTsCYA/caoX+NbpKh3kSO
	 WG6OP1Kaz0qj3Ug4fLLpWIbHqmggmJxE17S39FYrWGd9hH/nFyk2bAZJ+6FKkHApSMxub
	 4cYrw1205CDzYI14PS3hUkATXnxA7602vUTbKKq9qpw46SvpY+LYPjk0CtpOh8ZUO4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297763;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=21+dSLnvCkUo5XlheqL8y090aeLe7HsLnUwwn5S15/A=;
	b=uBr+0mbz2cs+4fZMQqb9KbgfAXK01C9qSYfWafRks39m2Q5afVhqIvG1MRRhirsjDhDK
	 mN5layVb0fMtZXefb8oNqA6p/zP2CupggMiODGYVBsj2OFsYsoH+4sLMV6cthsFtOw4Fh
	 OQB3foMmdQWtNBkbPc+ooJ0ypdn48mliJt+EFRsBzReT5+JXiSMxuLz8xD1H52LlONnKv
	 Zy0kx/zhd/ZBb8Su621wkpm7suZVPrbgtlN2aT9mo4DZ5wZj3QZga+73pdgUI/QOhRnd4
	 GKO+Z8jAMpN+vpKN0Vke3sHnFpei1rt2PUG2PGVfkzroFR0QFL3B/5FDIjp5/xh/6Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JwuJBuuR;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A23B606A333
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A23B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JwuJBuuR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796297762; x=1827833762;
  h=date:from:to:cc:subject:message-id;
  bh=21+dSLnvCkUo5XlheqL8y090aeLe7HsLnUwwn5S15/A=;
  b=JwuJBuuRL9Koj/NX7slh/Y8gOFO+xgwJJ5oC+GoEZYH4AOCZHEGIAhOk
   DFVCELMAOgme7aFmYoFN+R43X+8E4PYEIUHDHqXhGB2tKDY0wJxn/fgn7
   JKziJklAVo0Wa0Fs3nNG/5eI7QUPaVm5Kc2gDshIU1sBWPYqGnSKRmLYJ
   JQrz/f8NKuTN2TtZd62Rpnn4vijPoNTWgs9Fg5t+FAJG+YxU/OeHKSLxv
   vvOPegbNZv89BVxYXjVnAC9S4hvviIGDijysZyK4QiDGcNyKQnznpq+c3
   Snygr8LCtoxeWNqLctOLvu2AzFOlftSV+ARW1HD4dXA6wcYaaqwvwr9qd
   g==;
X-CSE-ConnectionGUID: ShaaMM5+Tm6Y42IbWHsh2g==
X-CSE-MsgGUID: vpVHIVb5SfS9ppCjpObEMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5259959"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5259959"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:36:02 -0800
X-CSE-ConnectionGUID: nklb7Q6IRdq9Alb2koBAMQ==
X-CSE-MsgGUID: KmE/pH2zTZ6HlRxk633hgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13774846"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 03 Dec 2026 03:36:00 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ56U-000000003iE-0HtY;
	Thu, 03 Dec 2026 11:35:58 +0000
Date: Thu, 03 Dec 2026 12:35:17 +0100
From: kernel test robot <lkp@intel.com>
To: GyoungBo Min <mingyoungbo@coasia.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Ravi Patel <ravi.patel@samsung.com>
Subject: drivers/clk/samsung/clk-artpec9.c:1204:12: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203122821.Tgkm28Pa-lkp@intel.com>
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
commit: 85cc5be65b82481d9eb14afb6a6d52d5bde36cb0 clk: samsung: artpec-9: Add initial clock support for ARTPEC-9 SoC
date:   9 months ago
config: nios2-randconfig-r2309-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203122821.Tgkm28Pa-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203122821.Tgkm28Pa-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 85cc5be65b82 ("clk: samsung: artpec-9: Add initial clock support for ARTPEC-9 SoC")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203122821.Tgkm28Pa-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/clk/samsung/clk-artpec9.c:1204:12: sparse: sparse: Initializer entry defined twice
   drivers/clk/samsung/clk-artpec9.c:1207:12: sparse:   also defined here

vim +1204 drivers/clk/samsung/clk-artpec9.c

  1184	
  1185	static const struct of_device_id artpec9_cmu_of_match[] = {
  1186		{
  1187			.compatible = "axis,artpec9-cmu-cmu",
  1188			.data = &cmu_cmu_info,
  1189		}, {
  1190			.compatible = "axis,artpec9-cmu-bus",
  1191			.data = &cmu_bus_info,
  1192		}, {
  1193			.compatible = "axis,artpec9-cmu-core",
  1194			.data = &cmu_core_info,
  1195		}, {
  1196			.compatible = "axis,artpec9-cmu-cpucl",
  1197			.data = &cmu_cpucl_info,
  1198		}, {
  1199			.compatible = "axis,artpec9-cmu-fsys0",
  1200			.data = &cmu_fsys0_info,
  1201		}, {
  1202			.compatible = "axis,artpec9-cmu-fsys1",
  1203			.data = &cmu_fsys1_info,
> 1204		}, {
  1205			.compatible = "axis,artpec9-cmu-peri",
  1206			.data = &cmu_peri_info,
  1207		}, {
  1208		},
  1209	};
  1210	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
