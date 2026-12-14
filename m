Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220377;
	b=iQMVz3oLGt9D5DzdrfWXVo93ZaowDCKNPZTTRbqpy/61sGtwj9jUweVtf5JwBk5VIYY9
	 uVi5r1icNVa/1mlwc6uDYMkZXpUnteCci+FtPmviy9/MzI92CbcdOcD0ZswcMZf+aoSsE
	 rk2wn7WUPWWn/t/4mvS6ycYkeT346dTis86jpGyaUgoGU9QKtdHk46cILt2XJPLAEzuiz
	 QOfKUKKM5a8D40Xm+TUCD1ngDAg8nNEDE+72pHJu7GlingifZMULNEqWuDT+1kMlqvfP3
	 E724Bf/TYErO6AiAhV+wF3euXWravi+G2hZ98iXGLSi9V9Gm4Fl3Ls7lO7XM000lyZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220377;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=F/6PzVDJV6MWnZOagD6JY/+9eEVbqx13lppoBIrFxJw=;
	b=LrUgkVjQrPlOzlTR+2ge18D90mvDzVcNgYoXBPvHs/8YvnGE/jSm1dhldZvJUhBi7TY+
	 wRgU5Cp8XfapjJwf2aMjX6x76p9Y70TkT5jfgL5xzBqENtc0btZ2TN0Xy5HjWJKcdbPa/
	 0ih5kuCx9H53tsIExWHQpIZmL+cOCgNLCUYTt0OoqO5Jf+/pzbnYcRin36Ut1blPnrayF
	 f3wvhgcByjLxDSKGc5R1O+5lY+mN1pICP61vwJ0UPIC4x+o/sXtUIfaQnk1OCE/A9yrWL
	 BlhrPjWwDDVQXVynw3KzD5tmiF3gI3eN4HESnwZbab/0xV88SLua2eKGE1DHPQL+BSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eHURG7P9;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CCDC606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CCDC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eHURG7P9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797220377; x=1828756377;
  h=date:from:to:cc:subject:message-id;
  bh=F/6PzVDJV6MWnZOagD6JY/+9eEVbqx13lppoBIrFxJw=;
  b=eHURG7P9hhKaffcWA6dw/OWKU4mJZlRmKmbjDJBv70aXBareuTunlvzO
   55P27lvI6jphakTlooaKzI73ZJhKQmNwhls466coe27s8tI097qgG/QXo
   DsnvBLZxbQ19OUgIxWxepExGqq69ehrIfYF9z3xptNMX4IsH4O3zSWxA2
   Eo8eaTKbqM0sNmEbXCJMG1R05L+i8LRV3lZOpmT9wCx0Omz1okfajeBnL
   sOl+s6bOTcNr5ANH9BvwpNQRCiAAWqgMihuvXJ8SPjCRRCszptiY1AdAD
   PP51YQ+skxSEZFUX5Q0oXTc9MeXbyrpcszIm+Uzw/LvCg4htViKPgH7Rp
   w==;
X-CSE-ConnectionGUID: qqhA2uyJSoCufnnpJ0W90g==
X-CSE-MsgGUID: 9xGGblUNRLKTvgueZZPVpw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6117300"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6117300"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 19:52:55 -0800
X-CSE-ConnectionGUID: AsH622VKRMKBg5dcfjLbBw==
X-CSE-MsgGUID: EbMTHJ0NTGueEhN7uN5NDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18224519"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 13 Dec 2026 19:52:49 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcx7G-00000000Fw9-2wrg;
	Mon, 14 Dec 2026 03:52:46 +0000
Date: Mon, 14 Dec 2026 11:52:43 +0800
From: kernel test robot <lkp@intel.com>
To: "x86-ml" <x86@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [tip:x86:cache] BUILD SUCCESS
 4eda883fd24d2c663211d61c23f9daa8fc8ef98f
Message-ID: <20261214115243.udYfoFuh-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git x86/cache
branch HEAD: 4eda883fd24d2c663211d61c23f9daa8fc8ef98f  x86/cpuid: Define Intel RDT enumeration leaves

elapsed time: 1752m

configs tested: 514
configs skipped: 3

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                    alldefconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261212    gcc-8.5.0
alpha        randconfig-2000-20261213    gcc-15.3.0
alpha        randconfig-2001-20261212    gcc-8.5.0
alpha        randconfig-2001-20261213    gcc-15.3.0
alpha        randconfig-2200-20261212    gcc-10.5.0 smatch
alpha        randconfig-2200-20261214    gcc-12.5.0 smatch
alpha       randconfig-r2107-20261212    clang-24   cocci
alpha       randconfig-r2302-20261212    gcc-15.3.0 sparse
alpha       randconfig-r2303-20261212    gcc-9.5.0  sparse
alpha       randconfig-r2307-20261214    gcc-16.2.0 sparse
alpha       randconfig-r2308-20261214    gcc-16.2.0 sparse
alpha       randconfig-r2309-20261212    gcc-9.5.0  sparse
arc                  axs103_defconfig    gcc-16.2.0
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261212    gcc-14.4.0
arc          randconfig-2000-20261214    gcc-8.5.0
arc          randconfig-2001-20261212    gcc-14.4.0
arc          randconfig-2001-20261214    gcc-8.5.0
arc          randconfig-2002-20261212    gcc-14.4.0
arc          randconfig-2002-20261214    gcc-8.5.0
arc          randconfig-2003-20261212    gcc-14.4.0
arc          randconfig-2003-20261214    gcc-8.5.0
arc          randconfig-2004-20261212    gcc-14.4.0
arc          randconfig-2004-20261214    gcc-8.5.0
arc          randconfig-2005-20261212    gcc-14.4.0
arc          randconfig-2005-20261214    gcc-8.5.0
arc          randconfig-2006-20261212    gcc-8.5.0
arc          randconfig-2006-20261213    clang-24
arc          randconfig-2007-20261212    gcc-8.5.0
arc          randconfig-2007-20261213    clang-24
arc          randconfig-2200-20261212    gcc-8.5.0  smatch
arc          randconfig-2200-20261213    gcc-15.3.0 smatch
arc         randconfig-r2103-20261212    gcc-9.5.0  cocci
arc         randconfig-r2109-20261212    gcc-15.3.0 cocci
arc         randconfig-r2300-20261212    gcc-9.5.0  sparse
arc                   tb10x_defconfig    clang-21
arm                         defconfig    gcc-16.2.0
arm               imx_v6_v7_defconfig    gcc-16.2.0
arm                   imxrt_defconfig    gcc-16.2.0
arm                  ixp4xx_defconfig    gcc-16.2.0
arm                 lpc18xx_defconfig    gcc-16.2.0
arm           milbeaut_m10v_defconfig    clang-21
arm                multi_v5_defconfig    gcc-16.2.0
arm                 mv78xx0_defconfig    gcc-16.2.0
arm                   omap1_defconfig    gcc-16.2.0
arm          randconfig-2000-20261212    gcc-9.5.0
arm          randconfig-2001-20261212    gcc-9.5.0
arm          randconfig-2002-20261212    gcc-9.5.0
arm          randconfig-2003-20261212    gcc-8.5.0
arm          randconfig-2003-20261213    clang-24
arm          randconfig-2004-20261212    gcc-8.5.0
arm          randconfig-2004-20261213    clang-24
arm          randconfig-2005-20261212    gcc-8.5.0
arm          randconfig-2005-20261213    clang-24
arm          randconfig-2006-20261212    gcc-8.5.0
arm          randconfig-2006-20261213    clang-24
arm          randconfig-2200-20261212    clang-24   smatch
arm          randconfig-2200-20261213    gcc-13.5.0 smatch
arm         randconfig-r2104-20261212    gcc-9.5.0  cocci
arm         randconfig-r2107-20261213    gcc-11.5.0 cocci
arm         randconfig-r2305-20261212    gcc-15.3.0 sparse
arm         randconfig-r2306-20261212    clang-17   sparse
arm         randconfig-r2308-20261212    clang-17   sparse
arm                   sama5_defconfig    gcc-16.2.0
arm                vexpress_defconfig    clang-21
arm                vexpress_defconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261212    gcc-9.5.0
arm64        randconfig-2001-20261212    gcc-9.5.0
arm64        randconfig-2002-20261212    gcc-9.5.0
arm64        randconfig-2003-20261212    gcc-14.4.0
arm64        randconfig-2003-20261214    gcc-16.2.0
arm64        randconfig-2004-20261212    gcc-14.4.0
arm64        randconfig-2004-20261214    gcc-16.2.0
arm64        randconfig-2005-20261212    gcc-14.4.0
arm64        randconfig-2005-20261214    gcc-16.2.0
arm64        randconfig-2006-20261212    gcc-14.4.0
arm64        randconfig-2006-20261214    gcc-16.2.0
arm64        randconfig-2200-20261212    gcc-8.5.0  smatch
arm64        randconfig-2200-20261213    gcc-16.2.0 smatch
arm64       randconfig-r2101-20261212    clang-22   cocci
arm64       randconfig-r2102-20261212    clang-22   cocci
arm64       randconfig-r2102-20261212    gcc-9.5.0  cocci
arm64       randconfig-r2304-20261212    gcc-9.5.0  sparse
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261212    gcc-16.2.0
csky         randconfig-2000-20261213    gcc-13.5.0
csky         randconfig-2001-20261212    gcc-16.2.0
csky         randconfig-2001-20261213    gcc-13.5.0
csky         randconfig-2002-20261212    gcc-14.4.0
csky         randconfig-2002-20261214    gcc-16.2.0
csky         randconfig-2003-20261212    gcc-14.4.0
csky         randconfig-2003-20261214    gcc-16.2.0
csky         randconfig-2200-20261212    gcc-10.5.0 smatch
csky         randconfig-2200-20261213    gcc-16.2.0 smatch
csky        randconfig-r2104-20261213    gcc-13     cocci
csky        randconfig-r2106-20261212    clang-23   cocci
csky        randconfig-r2306-20261214    gcc-16.2.0 sparse
csky        randconfig-r2307-20261212    gcc-15.3.0 sparse
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261212    gcc-16.2.0
hexagon      randconfig-2000-20261213    gcc-13.5.0
hexagon      randconfig-2001-20261212    gcc-16.2.0
hexagon      randconfig-2001-20261213    gcc-13.5.0
hexagon      randconfig-2002-20261212    clang-24
hexagon      randconfig-2002-20261213    clang-17
hexagon      randconfig-2003-20261212    clang-24
hexagon      randconfig-2003-20261213    clang-17
hexagon      randconfig-2200-20261212    clang-24   smatch
hexagon      randconfig-2200-20261213    clang-24   smatch
hexagon     randconfig-r2109-20261213    gcc-11.5.0 cocci
hexagon     randconfig-r2110-20261212    clang-23   cocci
hexagon     randconfig-r2110-20261212    gcc-8.5.0  cocci
hexagon     randconfig-r2110-20261213    gcc-11.5.0 cocci
hexagon     randconfig-r2111-20261212    clang-23   cocci
hexagon     randconfig-r2301-20261212    gcc-15.3.0 sparse
hexagon     randconfig-r2308-20261212    gcc-8.5.0  sparse
hexagon     randconfig-r2311-20261212    clang-17   sparse
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261212    clang-23
i386         randconfig-2001-20261212    clang-23
i386         randconfig-2002-20261212    clang-23
i386         randconfig-2003-20261212    clang-23
i386         randconfig-2004-20261212    clang-23
i386         randconfig-2005-20261212    clang-23
i386         randconfig-2006-20261212    clang-23
i386         randconfig-2006-20261213    clang-23
i386         randconfig-2007-20261212    clang-23
i386         randconfig-2007-20261213    clang-23
i386         randconfig-2008-20261212    clang-23
i386         randconfig-2008-20261213    clang-23
i386         randconfig-2009-20261212    clang-23
i386         randconfig-2009-20261213    clang-23
i386         randconfig-2010-20261212    clang-23
i386         randconfig-2010-20261213    clang-23
i386         randconfig-2011-20261212    clang-23
i386         randconfig-2011-20261213    clang-23
i386         randconfig-2012-20261212    clang-23
i386         randconfig-2012-20261213    clang-23
i386         randconfig-2100-20261212    clang-23   cocci
i386         randconfig-2100-20261213    clang-23   cocci
i386         randconfig-2101-20261212    clang-23   cocci
i386         randconfig-2101-20261213    clang-23   cocci
i386         randconfig-2102-20261212    clang-23   cocci
i386         randconfig-2102-20261213    clang-23   cocci
i386         randconfig-2103-20261212    clang-23   cocci
i386         randconfig-2103-20261213    clang-23   cocci
i386         randconfig-2104-20261212    clang-23   cocci
i386         randconfig-2104-20261213    clang-23   cocci
i386         randconfig-2105-20261212    clang-23   cocci
i386         randconfig-2105-20261213    clang-23   cocci
i386         randconfig-2200-20261212    gcc-14     smatch
i386         randconfig-2200-20261213    gcc-13     smatch
i386         randconfig-2300-20261212    clang-23   sparse
i386         randconfig-2300-20261213    clang-23   sparse
i386         randconfig-2301-20261212    clang-23   sparse
i386         randconfig-2301-20261213    clang-23   sparse
i386         randconfig-2302-20261212    clang-23   sparse
i386         randconfig-2302-20261213    clang-23   sparse
i386        randconfig-r2101-20261213    clang-24   cocci
i386        randconfig-r2103-20261213    gcc-13     cocci
i386        randconfig-r2310-20261214    gcc-16.2.0 sparse
i386        randconfig-r2311-20261214    gcc-16.2.0 sparse
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261212    gcc-10.5.0
loongarch    randconfig-2000-20261214    gcc-8.5.0
loongarch    randconfig-2001-20261212    gcc-10.5.0
loongarch    randconfig-2001-20261214    gcc-8.5.0
loongarch    randconfig-2002-20261212    clang-24
loongarch    randconfig-2002-20261213    clang-17
loongarch    randconfig-2003-20261212    clang-24
loongarch    randconfig-2003-20261213    clang-17
loongarch    randconfig-2200-20261212    clang-24   smatch
loongarch    randconfig-2200-20261213    gcc-16.2.0 smatch
loongarch   randconfig-r2103-20261212    gcc-16.2.0 cocci
loongarch   randconfig-r2109-20261212    clang-24   cocci
loongarch   randconfig-r2109-20261212    gcc-8.5.0  cocci
loongarch   randconfig-r2110-20261212    gcc-15.3.0 cocci
loongarch   randconfig-r2302-20261212    gcc-9.5.0  sparse
loongarch   randconfig-r2303-20261213    gcc-14.4.0 sparse
loongarch   randconfig-r2310-20261212    gcc-8.5.0  sparse
m68k                        defconfig    clang-22
m68k               m5329evb_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261212    gcc-8.5.0
m68k         randconfig-2000-20261213    gcc-15.3.0
m68k         randconfig-2001-20261212    gcc-8.5.0
m68k         randconfig-2001-20261213    gcc-15.3.0
m68k         randconfig-2200-20261212    gcc-15.3.0 smatch
m68k         randconfig-2200-20261213    gcc-8.5.0  smatch
m68k        randconfig-r2102-20261212    gcc-8.5.0  cocci
m68k        randconfig-r2107-20261212    gcc-8.5.0  cocci
m68k        randconfig-r2108-20261212    clang-23   cocci
m68k        randconfig-r2108-20261212    gcc-8.5.0  cocci
m68k        randconfig-r2111-20261212    gcc-8.5.0  cocci
m68k        randconfig-r2302-20261213    gcc-14.4.0 sparse
microblaze                  defconfig    clang-22
microblaze   randconfig-2000-20261212    gcc-8.5.0
microblaze   randconfig-2000-20261213    gcc-15.3.0
microblaze   randconfig-2001-20261212    gcc-8.5.0
microblaze   randconfig-2001-20261213    gcc-15.3.0
microblaze   randconfig-2200-20261212    gcc-8.5.0  smatch
microblaze   randconfig-2200-20261214    gcc-12.5.0 smatch
microblaze  randconfig-r2300-20261213    gcc-14.4.0 sparse
microblaze  randconfig-r2307-20261212    clang-17   sparse
mips             cu1000-neo_defconfig    clang-21
mips        econet_en751221_defconfig    gcc-16.2.0
mips                   ip30_defconfig    gcc-16.2.0
mips                   ip32_defconfig    clang-21
mips             loongson2k_defconfig    gcc-16.2.0
mips                  malta_defconfig    gcc-16.2.0
mips        malta_qemu_32r6_defconfig    gcc-16.2.0
mips         randconfig-2000-20261212    clang-24
mips         randconfig-2000-20261213    clang-24
mips         randconfig-2001-20261212    clang-24
mips         randconfig-2001-20261213    clang-24
mips         randconfig-2002-20261212    clang-24
mips         randconfig-2002-20261213    clang-24
mips         randconfig-2200-20261212    clang-19   smatch
mips         randconfig-2200-20261214    clang-24   smatch
mips        randconfig-r2105-20261213    clang-24   cocci
mips        randconfig-r2311-20261212    gcc-9.5.0  sparse
mips                  rb532_defconfig    clang-21
mips                   rs90_defconfig    gcc-16.2.0
nios2                 10m50_defconfig    clang-21
nios2                       defconfig    clang-22
nios2        randconfig-2000-20261212    gcc-10.5.0
nios2        randconfig-2000-20261214    gcc-8.5.0
nios2        randconfig-2001-20261212    gcc-10.5.0
nios2        randconfig-2001-20261214    gcc-8.5.0
nios2        randconfig-2002-20261212    clang-24
nios2        randconfig-2002-20261213    clang-17
nios2        randconfig-2003-20261212    clang-24
nios2        randconfig-2003-20261213    clang-17
nios2        randconfig-2200-20261212    gcc-10.5.0 smatch
nios2       randconfig-r2108-20261213    gcc-11.5.0 cocci
nios2       randconfig-r2111-20261212    gcc-15.3.0 cocci
nios2       randconfig-r2304-20261212    gcc-15.3.0 sparse
nios2       randconfig-r2304-20261212    gcc-9.5.0  sparse
nios2       randconfig-r2305-20261212    gcc-9.5.0  sparse
nios2       randconfig-r2309-20261212    gcc-15.3.0 sparse
nios2       randconfig-r2311-20261212    gcc-8.5.0  sparse
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261212    clang-24
openrisc     randconfig-2000-20261213    clang-24
openrisc     randconfig-2001-20261212    clang-24
openrisc     randconfig-2001-20261213    clang-24
openrisc     randconfig-2002-20261212    clang-24
openrisc     randconfig-2002-20261213    clang-24
openrisc     randconfig-2200-20261212    gcc-14.4.0 smatch
openrisc     randconfig-2200-20261213    gcc-11.5.0 smatch
openrisc    randconfig-r2102-20261213    gcc-13     cocci
openrisc    randconfig-r2104-20261212    clang-22   cocci
openrisc    randconfig-r2105-20261213    gcc-13     cocci
openrisc    randconfig-r2106-20261213    gcc-11.5.0 cocci
openrisc    randconfig-r2300-20261212    gcc-9.5.0  sparse
openrisc    randconfig-r2305-20261213    gcc-14.4.0 sparse
openrisc    randconfig-r2307-20261212    gcc-8.5.0  sparse
openrisc    randconfig-r2309-20261212    gcc-8.5.0  sparse
openrisc    randconfig-r2310-20261212    clang-17   sparse
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261212    gcc-10.5.0
parisc       randconfig-2000-20261214    gcc-8.5.0
parisc       randconfig-2001-20261212    gcc-10.5.0
parisc       randconfig-2001-20261214    gcc-8.5.0
parisc       randconfig-2002-20261212    clang-20
parisc       randconfig-2002-20261214    gcc-8.5.0
parisc       randconfig-2003-20261212    clang-20
parisc       randconfig-2003-20261214    gcc-8.5.0
parisc       randconfig-2200-20261212    gcc-12.5.0 smatch
parisc       randconfig-2200-20261213    gcc-13.5.0 smatch
parisc      randconfig-r2101-20261212    gcc-9.5.0  cocci
parisc      randconfig-r2101-20261213    gcc-13     cocci
parisc      randconfig-r2102-20261212    gcc-16.2.0 cocci
parisc      randconfig-r2104-20261213    clang-24   cocci
parisc      randconfig-r2302-20261212    gcc-9.5.0  sparse
parisc      randconfig-r2308-20261212    gcc-15.3.0 sparse
parisc64                    defconfig    clang-22
powerpc            adder875_defconfig    gcc-16.2.0
powerpc               eiger_defconfig    gcc-16.2.0
powerpc              mgcoge_defconfig    clang-21
powerpc             mpc83xx_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261212    gcc-8.5.0
powerpc      randconfig-2000-20261214    gcc-8.5.0
powerpc      randconfig-2001-20261212    gcc-8.5.0
powerpc      randconfig-2001-20261214    gcc-8.5.0
powerpc      randconfig-2002-20261212    gcc-8.5.0
powerpc      randconfig-2002-20261214    gcc-8.5.0
powerpc      randconfig-2003-20261212    clang-20
powerpc      randconfig-2003-20261214    gcc-8.5.0
powerpc      randconfig-2004-20261212    clang-20
powerpc      randconfig-2004-20261214    gcc-8.5.0
powerpc      randconfig-2200-20261213    clang-24   smatch
powerpc     randconfig-r2100-20261212    clang-22   cocci
powerpc     randconfig-r2301-20261212    gcc-9.5.0  sparse
powerpc     randconfig-r2307-20261212    gcc-9.5.0  sparse
powerpc            sam440ep_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261212    gcc-8.5.0
powerpc64    randconfig-2000-20261214    gcc-8.5.0
powerpc64    randconfig-2001-20261212    gcc-8.5.0
powerpc64    randconfig-2001-20261214    gcc-8.5.0
powerpc64    randconfig-2002-20261212    gcc-8.5.0
powerpc64    randconfig-2002-20261214    gcc-8.5.0
powerpc64    randconfig-2003-20261212    clang-20
powerpc64    randconfig-2003-20261214    gcc-8.5.0
powerpc64    randconfig-2004-20261212    clang-20
powerpc64    randconfig-2004-20261214    gcc-8.5.0
powerpc64    randconfig-2200-20261212    gcc-8.5.0  smatch
powerpc64    randconfig-2200-20261213    gcc-12.5.0 smatch
powerpc64   randconfig-r2100-20261212    gcc-16.2.0 cocci
powerpc64   randconfig-r2105-20261212    gcc-16.2.0 cocci
powerpc64   randconfig-r2111-20261212    clang-24   cocci
powerpc64   randconfig-r2301-20261213    gcc-14.4.0 sparse
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261212    gcc-11.5.0
riscv        randconfig-2000-20261213    gcc-8.5.0
riscv        randconfig-2001-20261212    gcc-11.5.0
riscv        randconfig-2001-20261213    gcc-8.5.0
riscv        randconfig-2002-20261212    gcc-11.5.0
riscv        randconfig-2002-20261213    gcc-8.5.0
riscv        randconfig-2003-20261212    gcc-11.5.0
riscv        randconfig-2003-20261213    gcc-8.5.0
riscv        randconfig-2004-20261212    gcc-11.5.0
riscv        randconfig-2004-20261213    gcc-8.5.0
riscv        randconfig-2005-20261212    gcc-11.5.0
riscv        randconfig-2005-20261213    gcc-8.5.0
riscv        randconfig-2006-20261212    gcc-11.5.0
riscv        randconfig-2007-20261212    gcc-11.5.0
riscv        randconfig-2200-20261212    gcc-15.3.0 smatch
riscv        randconfig-2200-20261213    clang-24   smatch
riscv       randconfig-r2106-20261212    clang-24   cocci
riscv       randconfig-r2106-20261212    gcc-8.5.0  cocci
riscv       randconfig-r2303-20261212    gcc-15.3.0 sparse
riscv       randconfig-r2309-20261214    gcc-16.2.0 sparse
riscv       randconfig-r2310-20261212    gcc-15.3.0 sparse
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261212    gcc-13.5.0
s390         randconfig-2000-20261213    clang-17
s390         randconfig-2000-20261214    clang-24
s390         randconfig-2001-20261212    gcc-13.5.0
s390         randconfig-2001-20261213    clang-17
s390         randconfig-2001-20261214    clang-24
s390         randconfig-2002-20261212    gcc-13.5.0
s390         randconfig-2002-20261213    clang-17
s390         randconfig-2002-20261214    clang-24
s390         randconfig-2003-20261212    gcc-13.5.0
s390         randconfig-2003-20261213    clang-17
s390         randconfig-2003-20261214    clang-24
s390         randconfig-2004-20261212    gcc-13.5.0
s390         randconfig-2004-20261213    clang-17
s390         randconfig-2004-20261214    clang-24
s390         randconfig-2005-20261212    gcc-13.5.0
s390         randconfig-2005-20261213    clang-17
s390         randconfig-2005-20261214    clang-24
s390         randconfig-2006-20261212    gcc-11.5.0
s390         randconfig-2007-20261212    gcc-11.5.0
s390         randconfig-2200-20261212    clang-17   smatch
s390        randconfig-r2100-20261212    gcc-9.5.0  cocci
s390        randconfig-r2102-20261213    clang-24   cocci
s390        randconfig-r2103-20261212    gcc-8.5.0  cocci
s390        randconfig-r2105-20261212    gcc-8.5.0  cocci
s390        randconfig-r2107-20261212    clang-23   cocci
s390        randconfig-r2107-20261212    gcc-15.3.0 cocci
s390        randconfig-r2111-20261213    gcc-11.5.0 cocci
s390        randconfig-r2306-20261212    gcc-9.5.0  sparse
s390        randconfig-r2310-20261212    gcc-9.5.0  sparse
sh                          defconfig    gcc-14
sh                  lboxre2_defconfig    gcc-16.2.0
sh           randconfig-2000-20261212    gcc-16.2.0
sh           randconfig-2000-20261213    gcc-13.5.0
sh           randconfig-2001-20261212    gcc-16.2.0
sh           randconfig-2001-20261213    gcc-13.5.0
sh           randconfig-2002-20261212    gcc-16.2.0
sh           randconfig-2002-20261213    gcc-13.5.0
sh           randconfig-2003-20261212    gcc-16.2.0
sh           randconfig-2003-20261213    gcc-13.5.0
sh           randconfig-2004-20261212    gcc-16.2.0
sh           randconfig-2004-20261213    gcc-13.5.0
sh           randconfig-2005-20261212    gcc-16.2.0
sh           randconfig-2005-20261213    gcc-13.5.0
sh           randconfig-2006-20261212    gcc-11.5.0
sh           randconfig-2007-20261212    gcc-11.5.0
sh           randconfig-2200-20261212    gcc-10.5.0 smatch
sh           randconfig-2200-20261213    gcc-16.2.0 smatch
sh          randconfig-r2100-20261212    gcc-8.5.0  cocci
sh          randconfig-r2100-20261213    gcc-13     cocci
sh          randconfig-r2104-20261212    gcc-16.2.0 cocci
sh          randconfig-r2110-20261212    clang-24   cocci
sh          randconfig-r2303-20261212    gcc-9.5.0  sparse
sh          randconfig-r2309-20261212    clang-17   sparse
sh                  rsk7203_defconfig    gcc-16.2.0
sh              rts7751r2d1_defconfig    gcc-16.2.0
sh                   se7619_defconfig    gcc-16.2.0
sh           secureedge5410_defconfig    gcc-16.2.0
sh             sh7710voipgw_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261212    gcc-8.5.0
sparc        randconfig-2000-20261213    clang-20
sparc        randconfig-2001-20261212    gcc-8.5.0
sparc        randconfig-2001-20261213    clang-20
sparc        randconfig-2002-20261212    clang-24
sparc        randconfig-2002-20261213    gcc-14
sparc        randconfig-2003-20261212    clang-24
sparc        randconfig-2003-20261213    gcc-14
sparc        randconfig-2200-20261212    gcc-16.2.0 smatch
sparc        randconfig-2200-20261213    gcc-15.3.0 smatch
sparc       randconfig-r2100-20261213    clang-24   cocci
sparc       randconfig-r2103-20261213    clang-24   cocci
sparc       randconfig-r2311-20261212    gcc-15.3.0 sparse
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261212    gcc-8.5.0
sparc64      randconfig-2000-20261213    clang-20
sparc64      randconfig-2001-20261212    gcc-8.5.0
sparc64      randconfig-2001-20261213    clang-20
sparc64      randconfig-2002-20261212    clang-24
sparc64      randconfig-2002-20261213    gcc-14
sparc64      randconfig-2003-20261212    clang-24
sparc64      randconfig-2003-20261213    gcc-14
sparc64      randconfig-2200-20261212    clang-24   smatch
sparc64      randconfig-2200-20261213    gcc-10.5.0 smatch
sparc64     randconfig-r2101-20261212    gcc-16.2.0 cocci
sparc64     randconfig-r2101-20261212    gcc-8.5.0  cocci
sparc64     randconfig-r2304-20261213    gcc-14.4.0 sparse
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261212    gcc-8.5.0
um           randconfig-2000-20261213    clang-20
um           randconfig-2001-20261212    gcc-8.5.0
um           randconfig-2001-20261213    clang-20
um           randconfig-2002-20261212    clang-24
um           randconfig-2002-20261213    gcc-14
um           randconfig-2003-20261212    clang-24
um           randconfig-2003-20261213    gcc-14
um           randconfig-2200-20261212    clang-24   smatch
um           randconfig-2200-20261213    clang-20   smatch
um          randconfig-r2103-20261212    clang-22   cocci
um          randconfig-r2104-20261212    gcc-8.5.0  cocci
um          randconfig-r2300-20261212    gcc-15.3.0 sparse
um          randconfig-r2301-20261212    gcc-9.5.0  sparse
um          randconfig-r2306-20261212    gcc-8.5.0  sparse
um                   x86_64_defconfig    gcc-14
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261212    clang-23
x86_64       randconfig-2000-20261213    clang-23
x86_64       randconfig-2001-20261212    clang-23
x86_64       randconfig-2001-20261213    clang-23
x86_64       randconfig-2002-20261212    clang-23
x86_64       randconfig-2002-20261213    clang-23
x86_64       randconfig-2003-20261212    clang-23
x86_64       randconfig-2003-20261213    clang-23
x86_64       randconfig-2004-20261212    clang-23
x86_64       randconfig-2004-20261213    clang-23
x86_64       randconfig-2005-20261212    clang-23
x86_64       randconfig-2005-20261213    clang-23
x86_64       randconfig-2006-20261212    clang-23
x86_64       randconfig-2006-20261213    gcc-14
x86_64       randconfig-2007-20261212    clang-23
x86_64       randconfig-2007-20261213    gcc-14
x86_64       randconfig-2008-20261212    clang-23
x86_64       randconfig-2008-20261213    gcc-14
x86_64       randconfig-2009-20261212    clang-23
x86_64       randconfig-2009-20261213    gcc-14
x86_64       randconfig-2010-20261212    clang-23
x86_64       randconfig-2010-20261213    gcc-14
x86_64       randconfig-2011-20261212    clang-23
x86_64       randconfig-2011-20261213    gcc-14
x86_64       randconfig-2100-20261212    clang-23   cocci
x86_64       randconfig-2100-20261213    clang-23   cocci
x86_64       randconfig-2101-20261212    clang-23   cocci
x86_64       randconfig-2101-20261213    clang-23   cocci
x86_64       randconfig-2102-20261212    clang-23   cocci
x86_64       randconfig-2102-20261213    clang-23   cocci
x86_64       randconfig-2103-20261212    clang-23   cocci
x86_64       randconfig-2103-20261213    clang-23   cocci
x86_64       randconfig-2104-20261212    clang-23   cocci
x86_64       randconfig-2104-20261213    clang-23   cocci
x86_64       randconfig-2105-20261212    clang-23   cocci
x86_64       randconfig-2105-20261213    clang-23   cocci
x86_64       randconfig-2200-20261212    clang-23   smatch
x86_64       randconfig-2200-20261213    gcc-14     smatch
x86_64       randconfig-2300-20261212    clang-23   sparse
x86_64       randconfig-2300-20261213    clang-23   sparse
x86_64       randconfig-2301-20261212    clang-23   sparse
x86_64       randconfig-2301-20261213    clang-23   sparse
x86_64       randconfig-2302-20261212    clang-23   sparse
x86_64       randconfig-2302-20261213    clang-23   sparse
x86_64      randconfig-r2105-20261212    clang-22   cocci
x86_64      randconfig-r2105-20261212    gcc-9.5.0  cocci
x86_64      randconfig-r2108-20261212    clang-24   cocci
x86_64      randconfig-r2108-20261212    gcc-15.3.0 cocci
x86_64      randconfig-r2109-20261212    clang-23   cocci
x86_64      randconfig-r2306-20261212    gcc-15.3.0 sparse
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa       randconfig-2000-20261212    gcc-16.2.0
xtensa       randconfig-2000-20261213    gcc-13.5.0
xtensa       randconfig-2001-20261212    gcc-16.2.0
xtensa       randconfig-2001-20261213    gcc-13.5.0
xtensa       randconfig-2002-20261212    clang-24
xtensa       randconfig-2002-20261213    gcc-14
xtensa       randconfig-2003-20261212    clang-24
xtensa       randconfig-2003-20261213    gcc-14
xtensa       randconfig-2200-20261212    gcc-8.5.0  smatch
xtensa       randconfig-2200-20261213    gcc-13.5.0 smatch
xtensa      randconfig-r2106-20261212    gcc-15.3.0 cocci
xtensa      randconfig-r2308-20261212    gcc-9.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
