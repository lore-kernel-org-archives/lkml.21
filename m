Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685548;
	b=FOur3VFyu3IachMloFHHm7licv2ADI37EkbIPqMVmXrtXy4f2ZDuOirugYEpbrmU6pZE
	 tPlBKd+n9tKwhg5SlfWfW5886uvMGKTmg/GvEysUTmLGaSeG5RrNghNTP9R0UJXGiPjCw
	 MlUYQZ6qNPCuzSvRu8n2dpF9G5JrHWDZQgj7/eadWjUuUWU4JfR9gVe75IExWPFZDNyFG
	 3WTbiM+DnxcV5zlbqoOfi1preoLPWI+0//cvxL+bUUAzOTFx8HGx+63bE5uDNKzMDuoo/
	 Mx9dtV2yEgrNqzXs3mImLBjNtSnZCgPYXGLwtud5Fm37INekpeRz1BqCkXWZWSIfpBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685548;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=dp99qlPkOyWfM+UlyIyxSjd6OJ4RlMedEMjmlpjMh2Y=;
	b=JfhvDI6xTS5ZqQEXO+RTEC6w5h522VqBb3j5DGedMt8U4QCtfR4CyIo3w4SupaI1HGZO
	 T6QCGfgSV2ZLFjXw+370AHWYNE40OsyeVJvkmEyHeP9LWBPd7vAEA+pX1T0gcu3rl04Zy
	 Dyju2SLANpZCpLqBzWJsuby9gGZZyaaK4VbDeczGF4sxEvhfDrmEA6sdrNnjc4kheavUA
	 cFimlwF8u9PE7A1LsRlmGIFL3/Kx0ttT9vAmWhxC7qCl/NhWLFkcT09NZJ7eY/mUsod5g
	 Qy3zdC2m+vdxtmSF6Qn12/aAPhIDmfmrOBMXocIGjguohuo47Ytmm5NGTHKtzR5lzOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S5aZYrPp;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D69C5606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D69C5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S5aZYrPp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797685548; x=1829221548;
  h=date:from:to:cc:subject:message-id;
  bh=dp99qlPkOyWfM+UlyIyxSjd6OJ4RlMedEMjmlpjMh2Y=;
  b=S5aZYrPpt9B11p65JN0ELL89S3f7VzCH9UCclfB5UowR0kINMRqzs6gW
   0y/mBX/qwyfb7pFRJXLXGTTnI4OdoZBrhPepojXDREm7xoRHvxn3ySg7f
   p2wa6xz8/YE8fxKINHy6MHyx81REhCv/A4awtgrT6X1VB7u49FeuAzk5K
   4wTx6f/wv1nYDLMkYzhFwJq+K+R/xkZttHctZcrp8hGU7LYYQmI1sfBQT
   yxf/Kjnodwouph33uJXBUklUT4PeHszQ7PG0WrHo1xxqOf862pY/R9oQ1
   lhYKMklHHFHveKYGkNc/jtEk9NEmV+Wvk9YciuWvJwncDsxmrpww6RpC5
   Q==;
X-CSE-ConnectionGUID: 4tkBJrecTMOQipeCTo1SKw==
X-CSE-MsgGUID: LKgAXRuQTu2eg9uFV2bqDg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6840739"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6840739"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 05:05:48 -0800
X-CSE-ConnectionGUID: SSCCK4irTme11CXKuImF3Q==
X-CSE-MsgGUID: oTQkh3AdQ92+PU5LhIzeKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18443535"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa001.jf.intel.com with ESMTP; 19 Dec 2026 05:05:45 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeu87-00000000TEP-1YVQ;
	Sat, 19 Dec 2026 13:05:43 +0000
Date: Sat, 19 Dec 2026 21:05:33 +0800
From: kernel test robot <lkp@intel.com>
To: "x86-ml" <x86@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [tip:timers:clocksource] BUILD SUCCESS
 df64519af1757b42d87b3e7483ba8b1aa527f119
Message-ID: <20261219210533.4axTVumO-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git timers/clocksource
branch HEAD: df64519af1757b42d87b3e7483ba8b1aa527f119  Merge tag 'timers-v7.5-rc1' of git://git.kernel.org/pub/scm/linux/kernel/git/daniel.lezcano/linux into timers/clocksource

elapsed time: 1603m

configs tested: 571
configs skipped: 2

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       allnoconfig    gcc-16.2.0
alpha                      allyesconfig    gcc-14
alpha                         defconfig    gcc-16.2.0
alpha          randconfig-2000-20261218    gcc-16.2.0
alpha          randconfig-2000-20261219    gcc-13.5.0
alpha          randconfig-2001-20261218    gcc-16.2.0
alpha          randconfig-2001-20261219    gcc-13.5.0
alpha          randconfig-2200-20261218    gcc-12.5.0 smatch
alpha          randconfig-2200-20261219    gcc-13.5.0 smatch
alpha         randconfig-r2103-20261219    clang-24   cocci
alpha         randconfig-r2107-20261218    gcc-13     cocci
alpha         randconfig-r2305-20261219    gcc-10.5.0 sparse
arc                        allmodconfig    clang-24
arc                         allnoconfig    gcc-16.2.0
arc                    axs103_defconfig    gcc-16.2.0
arc                           defconfig    gcc-16.2.0
arc            randconfig-2000-20261218    gcc-8.5.0
arc            randconfig-2000-20261219    gcc-13.5.0
arc            randconfig-2001-20261218    gcc-8.5.0
arc            randconfig-2001-20261219    gcc-13.5.0
arc            randconfig-2002-20261218    gcc-8.5.0
arc            randconfig-2002-20261219    gcc-13.5.0
arc            randconfig-2003-20261218    gcc-8.5.0
arc            randconfig-2003-20261219    gcc-13.5.0
arc            randconfig-2004-20261218    gcc-8.5.0
arc            randconfig-2004-20261219    gcc-13.5.0
arc            randconfig-2005-20261218    gcc-8.5.0
arc            randconfig-2005-20261219    gcc-13.5.0
arc            randconfig-2006-20261218    clang-24
arc            randconfig-2006-20261219    gcc-8.5.0
arc            randconfig-2007-20261218    clang-24
arc            randconfig-2007-20261219    gcc-8.5.0
arc            randconfig-2200-20261218    gcc-12.5.0 smatch
arc            randconfig-2200-20261219    gcc-13.5.0 smatch
arc           randconfig-r2106-20261219    gcc-12.5.0 cocci
arc           randconfig-r2107-20261219    gcc-8.5.0  cocci
arc           randconfig-r2110-20261219    gcc-12.5.0 cocci
arc           randconfig-r2110-20261219    gcc-8.5.0  cocci
arc           randconfig-r2302-20261219    gcc-10.5.0 sparse
arc           randconfig-r2303-20261219    gcc-8.5.0  sparse
arc           randconfig-r2309-20261219    gcc-8.5.0  sparse
arc                  vdk_hs38_defconfig    gcc-16.2.0
arm                         allnoconfig    gcc-16.2.0
arm                        allyesconfig    clang-24
arm                 aspeed_g4_defconfig    clang-17
arm                    collie_defconfig    gcc-16.2.0
arm                           defconfig    gcc-16.2.0
arm                 imx_v4_v5_defconfig    gcc-16.2.0
arm                  keystone_defconfig    clang-17
arm                  multi_v7_defconfig    gcc-16.2.0
arm            randconfig-2000-20261218    clang-18
arm            randconfig-2000-20261219    gcc-16.2.0
arm            randconfig-2001-20261218    clang-18
arm            randconfig-2001-20261219    gcc-16.2.0
arm            randconfig-2002-20261218    clang-18
arm            randconfig-2002-20261219    gcc-16.2.0
arm            randconfig-2003-20261218    clang-24
arm            randconfig-2003-20261219    gcc-8.5.0
arm            randconfig-2004-20261218    clang-24
arm            randconfig-2004-20261219    gcc-8.5.0
arm            randconfig-2005-20261218    clang-24
arm            randconfig-2005-20261219    gcc-8.5.0
arm            randconfig-2006-20261218    clang-24
arm            randconfig-2006-20261219    gcc-8.5.0
arm            randconfig-2200-20261218    gcc-10.5.0 smatch
arm            randconfig-2200-20261219    gcc-15.3.0 smatch
arm           randconfig-r2302-20261219    gcc-12.5.0 sparse
arm                  vexpress_defconfig    gcc-16.2.0
arm                   wpcm450_defconfig    gcc-16.2.0
arm64                       allnoconfig    gcc-16.2.0
arm64                         defconfig    gcc-16.2.0
arm64          randconfig-2000-20261218    clang-18
arm64          randconfig-2000-20261219    gcc-16.2.0
arm64          randconfig-2001-20261218    clang-18
arm64          randconfig-2001-20261219    gcc-16.2.0
arm64          randconfig-2002-20261218    clang-18
arm64          randconfig-2002-20261219    gcc-16.2.0
arm64          randconfig-2003-20261218    gcc-16.2.0
arm64          randconfig-2003-20261219    gcc-9.5.0
arm64          randconfig-2004-20261218    gcc-16.2.0
arm64          randconfig-2004-20261219    gcc-9.5.0
arm64          randconfig-2005-20261218    gcc-16.2.0
arm64          randconfig-2005-20261219    gcc-9.5.0
arm64          randconfig-2006-20261218    gcc-16.2.0
arm64          randconfig-2006-20261219    gcc-9.5.0
arm64          randconfig-2200-20261218    gcc-11.5.0 smatch
arm64          randconfig-2200-20261219    clang-17   smatch
arm64         randconfig-r2301-20261219    gcc-8.5.0  sparse
arm64         randconfig-r2308-20261219    gcc-16.2.0 sparse
csky                       allmodconfig    gcc-16.2.0
csky                        allnoconfig    gcc-16.2.0
csky                          defconfig    gcc-16.2.0
csky           randconfig-2000-20261218    gcc-16.2.0
csky           randconfig-2000-20261219    gcc-15.3.0
csky           randconfig-2001-20261218    gcc-16.2.0
csky           randconfig-2001-20261219    gcc-15.3.0
csky           randconfig-2002-20261218    gcc-16.2.0
csky           randconfig-2002-20261219    gcc-9.5.0
csky           randconfig-2003-20261218    gcc-16.2.0
csky           randconfig-2003-20261219    gcc-9.5.0
csky           randconfig-2200-20261218    gcc-16.2.0 smatch
csky           randconfig-2200-20261219    gcc-13.5.0 smatch
csky          randconfig-r2105-20261219    clang-24   cocci
csky          randconfig-r2106-20261219    gcc-8.5.0  cocci
csky          randconfig-r2106-20261219    gcc-9.5.0  cocci
csky          randconfig-r2305-20261219    gcc-8.5.0  sparse
hexagon                    alldefconfig    clang-17
hexagon                    alldefconfig    gcc-16.2.0
hexagon                    allmodconfig    gcc-14
hexagon                     allnoconfig    gcc-16.2.0
hexagon                       defconfig    gcc-16.2.0
hexagon        randconfig-2000-20261218    gcc-16.2.0
hexagon        randconfig-2000-20261219    gcc-15.3.0
hexagon        randconfig-2001-20261218    gcc-16.2.0
hexagon        randconfig-2001-20261219    gcc-15.3.0
hexagon        randconfig-2002-20261218    clang-24
hexagon        randconfig-2002-20261219    gcc-8.5.0
hexagon        randconfig-2003-20261218    clang-24
hexagon        randconfig-2003-20261219    gcc-8.5.0
hexagon        randconfig-2200-20261218    clang-24   smatch
hexagon        randconfig-2200-20261219    clang-23   smatch
hexagon       randconfig-r2101-20261219    gcc-16.2.0 cocci
hexagon       randconfig-r2101-20261219    gcc-8.5.0  cocci
hexagon       randconfig-r2300-20261219    gcc-8.5.0  sparse
hexagon       randconfig-r2305-20261219    gcc-8.5.0  sparse
i386                        allnoconfig    gcc-16.2.0
i386                          defconfig    gcc-16.2.0
i386           randconfig-2000-20261218    clang-23
i386           randconfig-2000-20261219    gcc-14
i386           randconfig-2001-20261218    clang-23
i386           randconfig-2001-20261219    gcc-14
i386           randconfig-2002-20261218    clang-23
i386           randconfig-2002-20261219    gcc-14
i386           randconfig-2003-20261218    clang-23
i386           randconfig-2003-20261219    gcc-14
i386           randconfig-2004-20261218    clang-23
i386           randconfig-2004-20261219    gcc-14
i386           randconfig-2005-20261218    clang-23
i386           randconfig-2005-20261219    gcc-14
i386           randconfig-2006-20261218    gcc-14
i386           randconfig-2006-20261219    clang-23
i386           randconfig-2007-20261218    gcc-14
i386           randconfig-2007-20261219    clang-23
i386           randconfig-2008-20261218    gcc-14
i386           randconfig-2008-20261219    clang-23
i386           randconfig-2009-20261218    gcc-14
i386           randconfig-2009-20261219    clang-23
i386           randconfig-2010-20261218    gcc-14
i386           randconfig-2010-20261219    clang-23
i386           randconfig-2011-20261218    gcc-14
i386           randconfig-2011-20261219    clang-23
i386           randconfig-2012-20261218    gcc-14
i386           randconfig-2012-20261219    clang-23
i386           randconfig-2100-20261218    clang-23   cocci
i386           randconfig-2100-20261219    gcc-14     cocci
i386           randconfig-2101-20261218    clang-23   cocci
i386           randconfig-2101-20261219    gcc-14     cocci
i386           randconfig-2102-20261218    clang-23   cocci
i386           randconfig-2102-20261219    gcc-14     cocci
i386           randconfig-2103-20261218    clang-23   cocci
i386           randconfig-2103-20261219    gcc-14     cocci
i386           randconfig-2104-20261218    clang-23   cocci
i386           randconfig-2104-20261219    gcc-14     cocci
i386           randconfig-2105-20261218    clang-23   cocci
i386           randconfig-2105-20261219    gcc-14     cocci
i386           randconfig-2200-20261218    gcc-14     smatch
i386           randconfig-2200-20261219    clang-23   smatch
i386           randconfig-2300-20261219    gcc-14     sparse
i386           randconfig-2301-20261219    gcc-14     sparse
i386           randconfig-2302-20261219    gcc-14     sparse
i386          randconfig-r2105-20261219    clang-24   cocci
i386          randconfig-r2107-20261219    gcc-12.5.0 cocci
i386          randconfig-r2107-20261219    gcc-9.5.0  cocci
i386          randconfig-r2110-20261219    gcc-14.4.0 cocci
i386          randconfig-r2301-20261219    gcc-10.5.0 sparse
i386          randconfig-r2306-20261219    gcc-8.5.0  sparse
i386          randconfig-r2307-20261219    gcc-16.2.0 sparse
loongarch                   allnoconfig    gcc-16.2.0
loongarch                     defconfig    clang-22
loongarch          loongson32_defconfig    gcc-16.2.0
loongarch      randconfig-2000-20261218    gcc-12.5.0
loongarch      randconfig-2000-20261219    gcc-15.3.0
loongarch      randconfig-2001-20261218    gcc-12.5.0
loongarch      randconfig-2001-20261219    gcc-15.3.0
loongarch      randconfig-2002-20261218    clang-24
loongarch      randconfig-2002-20261219    gcc-8.5.0
loongarch      randconfig-2003-20261218    clang-24
loongarch      randconfig-2003-20261219    gcc-8.5.0
loongarch      randconfig-2200-20261218    gcc-16.2.0 smatch
loongarch      randconfig-2200-20261219    clang-21   smatch
loongarch     randconfig-r2108-20261219    gcc-9.5.0  cocci
loongarch     randconfig-r2310-20261219    gcc-16.2.0 sparse
loongarch     randconfig-r2311-20261219    gcc-8.5.0  sparse
m68k                       allmodconfig    gcc-16.2.0
m68k                        allnoconfig    gcc-16.2.0
m68k                       allyesconfig    clang-24
m68k                          defconfig    clang-22
m68k                  m5272c3_defconfig    gcc-16.2.0
m68k                 m5275evb_defconfig    gcc-16.2.0
m68k                 m5282evb_defconfig    gcc-16.2.0
m68k                   nettel_defconfig    gcc-16.2.0
m68k           randconfig-2000-20261218    gcc-16.2.0
m68k           randconfig-2000-20261219    gcc-13.5.0
m68k           randconfig-2001-20261218    gcc-16.2.0
m68k           randconfig-2001-20261219    gcc-13.5.0
m68k           randconfig-2200-20261218    gcc-13.5.0 smatch
m68k           randconfig-2200-20261219    gcc-16.2.0 smatch
m68k          randconfig-r2102-20261219    clang-24   cocci
m68k          randconfig-r2108-20261218    gcc-13     cocci
m68k          randconfig-r2109-20261219    gcc-8.5.0  cocci
m68k          randconfig-r2301-20261219    gcc-12.5.0 sparse
m68k          randconfig-r2301-20261219    gcc-8.5.0  sparse
m68k          randconfig-r2303-20261218    gcc-14     sparse
m68k          randconfig-r2311-20261219    gcc-16.2.0 sparse
m68k                     virt_defconfig    gcc-16.2.0
microblaze                  allnoconfig    gcc-16.2.0
microblaze                 allyesconfig    gcc-16.2.0
microblaze                    defconfig    clang-22
microblaze     randconfig-2000-20261218    gcc-16.2.0
microblaze     randconfig-2000-20261219    gcc-13.5.0
microblaze     randconfig-2001-20261218    gcc-16.2.0
microblaze     randconfig-2001-20261219    gcc-13.5.0
microblaze     randconfig-2200-20261219    gcc-9.5.0  smatch
microblaze    randconfig-r2106-20261219    gcc-14.4.0 cocci
microblaze    randconfig-r2109-20261219    gcc-14.4.0 cocci
microblaze    randconfig-r2303-20261219    gcc-12.5.0 sparse
microblaze    randconfig-r2304-20261219    gcc-12.5.0 sparse
microblaze    randconfig-r2308-20261219    gcc-8.5.0  sparse
mips                       allmodconfig    gcc-16.2.0
mips                        allnoconfig    gcc-16.2.0
mips                       allyesconfig    gcc-16.2.0
mips               cu1000-neo_defconfig    gcc-16.2.0
mips           decstation_r4k_defconfig    gcc-16.2.0
mips                    eyeq6_defconfig    clang-17
mips                     ip22_defconfig    gcc-16.2.0
mips                 lemote2f_defconfig    gcc-16.2.0
mips                loongson1_defconfig    clang-17
mips               loongson2k_defconfig    clang-17
mips                    malta_defconfig    clang-17
mips                    malta_defconfig    gcc-16.2.0
mips          malta_qemu_32r6_defconfig    gcc-16.2.0
mips                maltasmvp_defconfig    gcc-16.2.0
mips                pic32mzda_defconfig    gcc-16.2.0
mips           randconfig-2000-20261218    clang-24
mips           randconfig-2000-20261219    gcc-11.5.0
mips           randconfig-2001-20261218    clang-24
mips           randconfig-2001-20261219    gcc-11.5.0
mips           randconfig-2002-20261218    clang-24
mips           randconfig-2002-20261219    gcc-11.5.0
mips           randconfig-2200-20261218    clang-21   smatch
mips           randconfig-2200-20261219    gcc-8.5.0  smatch
mips          randconfig-r2102-20261219    clang-24   cocci
mips          randconfig-r2111-20261219    gcc-14.4.0 cocci
mips          randconfig-r2304-20261219    gcc-8.5.0  sparse
nios2                      allmodconfig    gcc-16.2.0
nios2                       allnoconfig    gcc-16.2.0
nios2                         defconfig    clang-22
nios2          randconfig-2000-20261218    gcc-12.5.0
nios2          randconfig-2000-20261219    gcc-15.3.0
nios2          randconfig-2001-20261218    gcc-12.5.0
nios2          randconfig-2001-20261219    gcc-15.3.0
nios2          randconfig-2002-20261218    clang-24
nios2          randconfig-2002-20261219    gcc-8.5.0
nios2          randconfig-2003-20261218    clang-24
nios2          randconfig-2003-20261219    gcc-8.5.0
nios2          randconfig-2200-20261218    gcc-8.5.0  smatch
nios2          randconfig-2200-20261219    gcc-8.5.0  smatch
nios2         randconfig-r2101-20261218    gcc-11.5.0 cocci
nios2         randconfig-r2106-20261218    gcc-13     cocci
nios2         randconfig-r2300-20261219    gcc-8.5.0  sparse
openrisc                   allmodconfig    gcc-16.2.0
openrisc                    allnoconfig    gcc-16.2.0
openrisc                      defconfig    gcc-16.2.0
openrisc       randconfig-2000-20261218    clang-24
openrisc       randconfig-2000-20261219    gcc-11.5.0
openrisc       randconfig-2001-20261218    clang-24
openrisc       randconfig-2001-20261219    gcc-11.5.0
openrisc       randconfig-2002-20261218    clang-24
openrisc       randconfig-2002-20261219    gcc-11.5.0
openrisc       randconfig-2200-20261218    gcc-12.5.0 smatch
openrisc       randconfig-2200-20261219    gcc-16.2.0 smatch
openrisc      randconfig-r2103-20261218    gcc-11.5.0 cocci
openrisc      randconfig-r2104-20261219    clang-24   cocci
openrisc      randconfig-r2105-20261218    gcc-11.5.0 cocci
openrisc      randconfig-r2111-20261219    gcc-12.5.0 cocci
openrisc      randconfig-r2306-20261219    gcc-16.2.0 sparse
openrisc      randconfig-r2307-20261219    gcc-16.2.0 sparse
openrisc      randconfig-r2310-20261219    gcc-16.2.0 sparse
openrisc           simple_smp_defconfig    gcc-16.2.0
parisc                     allmodconfig    gcc-16.2.0
parisc                      allnoconfig    gcc-16.2.0
parisc                     allyesconfig    clang-24
parisc                        defconfig    gcc-16.2.0
parisc         randconfig-2000-20261218    gcc-12.5.0
parisc         randconfig-2000-20261219    gcc-15.3.0
parisc         randconfig-2001-20261218    gcc-12.5.0
parisc         randconfig-2001-20261219    gcc-15.3.0
parisc         randconfig-2002-20261218    clang-18
parisc         randconfig-2002-20261219    clang-23
parisc         randconfig-2003-20261218    clang-18
parisc         randconfig-2003-20261219    clang-23
parisc         randconfig-2200-20261218    gcc-8.5.0  smatch
parisc         randconfig-2200-20261219    gcc-15.3.0 smatch
parisc        randconfig-r2103-20261219    gcc-8.5.0  cocci
parisc        randconfig-r2304-20261219    gcc-10.5.0 sparse
parisc64                      defconfig    clang-22
powerpc              adder875_defconfig    gcc-16.2.0
powerpc                    allmodconfig    gcc-16.2.0
powerpc                     allnoconfig    gcc-16.2.0
powerpc                bamboo_defconfig    gcc-16.2.0
powerpc              ge_imp3a_defconfig    gcc-16.2.0
powerpc        randconfig-2000-20261218    gcc-8.5.0
powerpc        randconfig-2000-20261219    clang-24
powerpc        randconfig-2001-20261218    gcc-8.5.0
powerpc        randconfig-2001-20261219    clang-24
powerpc        randconfig-2002-20261218    gcc-8.5.0
powerpc        randconfig-2002-20261219    clang-24
powerpc        randconfig-2003-20261218    clang-18
powerpc        randconfig-2003-20261219    clang-23
powerpc        randconfig-2004-20261218    clang-18
powerpc        randconfig-2004-20261219    clang-23
powerpc        randconfig-2200-20261218    clang-24   smatch
powerpc        randconfig-2200-20261219    clang-23   smatch
powerpc       randconfig-r2102-20261218    gcc-11.5.0 cocci
powerpc       randconfig-r2108-20261219    gcc-8.5.0  cocci
powerpc       randconfig-r2109-20261219    gcc-12.5.0 cocci
powerpc       randconfig-r2300-20261218    gcc-14     sparse
powerpc       randconfig-r2307-20261219    gcc-8.5.0  sparse
powerpc       randconfig-r2311-20261219    gcc-16.2.0 sparse
powerpc               tqm8541_defconfig    gcc-16.2.0
powerpc                  warp_defconfig    clang-17
powerpc                  warp_defconfig    gcc-16.2.0
powerpc64      randconfig-2000-20261218    gcc-8.5.0
powerpc64      randconfig-2000-20261219    clang-24
powerpc64      randconfig-2001-20261218    gcc-8.5.0
powerpc64      randconfig-2001-20261219    clang-24
powerpc64      randconfig-2002-20261218    gcc-8.5.0
powerpc64      randconfig-2002-20261219    clang-24
powerpc64      randconfig-2003-20261218    clang-18
powerpc64      randconfig-2003-20261219    clang-23
powerpc64      randconfig-2004-20261218    clang-18
powerpc64      randconfig-2004-20261219    clang-23
powerpc64      randconfig-2200-20261218    gcc-8.5.0  smatch
powerpc64      randconfig-2200-20261219    clang-21   smatch
powerpc64     randconfig-r2100-20261219    clang-24   cocci
powerpc64     randconfig-r2105-20261219    gcc-8.5.0  cocci
powerpc64     randconfig-r2109-20261218    gcc-13     cocci
powerpc64     randconfig-r2111-20261219    gcc-9.5.0  cocci
powerpc64     randconfig-r2300-20261219    gcc-12.5.0 sparse
powerpc64     randconfig-r2304-20261218    gcc-14     sparse
powerpc64     randconfig-r2304-20261219    gcc-8.5.0  sparse
riscv                       allnoconfig    gcc-16.2.0
riscv                      allyesconfig    clang-24
riscv                         defconfig    gcc-16.2.0
riscv                         defconfig    gcc-16.2.0
riscv          randconfig-2000-20261218    clang-17
riscv          randconfig-2000-20261219    gcc-16.2.0
riscv          randconfig-2001-20261218    clang-17
riscv          randconfig-2001-20261219    gcc-16.2.0
riscv          randconfig-2002-20261218    clang-17
riscv          randconfig-2002-20261219    gcc-16.2.0
riscv          randconfig-2003-20261218    clang-17
riscv          randconfig-2003-20261219    gcc-16.2.0
riscv          randconfig-2004-20261218    clang-17
riscv          randconfig-2004-20261219    gcc-16.2.0
riscv          randconfig-2005-20261218    clang-17
riscv          randconfig-2005-20261219    gcc-16.2.0
riscv          randconfig-2006-20261218    gcc-9.5.0
riscv          randconfig-2006-20261219    gcc-16.2.0
riscv          randconfig-2007-20261218    gcc-9.5.0
riscv          randconfig-2007-20261219    gcc-16.2.0
riscv          randconfig-2200-20261218    clang-17   smatch
riscv          randconfig-2200-20261219    gcc-12.5.0 smatch
riscv         randconfig-r2107-20261219    gcc-14.4.0 cocci
riscv         randconfig-r2111-20261219    gcc-8.5.0  cocci
riscv         randconfig-r2300-20261219    gcc-10.5.0 sparse
riscv         randconfig-r2303-20261219    gcc-8.5.0  sparse
riscv         randconfig-r2305-20261219    gcc-12.5.0 sparse
riscv         randconfig-r2306-20261219    gcc-16.2.0 sparse
riscv         randconfig-r2308-20261219    gcc-16.2.0 sparse
s390                       allmodconfig    clang-24
s390                        allnoconfig    gcc-16.2.0
s390                       allyesconfig    gcc-16.2.0
s390                          defconfig    gcc-16.2.0
s390           randconfig-2000-20261218    clang-24
s390           randconfig-2000-20261219    gcc-12.5.0
s390           randconfig-2001-20261218    clang-24
s390           randconfig-2001-20261219    gcc-12.5.0
s390           randconfig-2002-20261218    clang-24
s390           randconfig-2002-20261219    gcc-12.5.0
s390           randconfig-2003-20261218    clang-24
s390           randconfig-2003-20261219    gcc-12.5.0
s390           randconfig-2004-20261218    clang-24
s390           randconfig-2004-20261219    gcc-12.5.0
s390           randconfig-2005-20261218    clang-24
s390           randconfig-2005-20261219    gcc-12.5.0
s390           randconfig-2006-20261218    gcc-9.5.0
s390           randconfig-2006-20261219    gcc-16.2.0
s390           randconfig-2007-20261218    gcc-9.5.0
s390           randconfig-2007-20261219    gcc-16.2.0
s390           randconfig-2200-20261218    clang-17   smatch
s390           randconfig-2200-20261219    clang-17   smatch
s390          randconfig-r2100-20261219    gcc-16.2.0 cocci
s390          randconfig-r2100-20261219    gcc-8.5.0  cocci
s390          randconfig-r2103-20261219    clang-24   cocci
s390          randconfig-r2108-20261219    gcc-14.4.0 cocci
s390          randconfig-r2305-20261218    gcc-14     sparse
s390          randconfig-r2308-20261219    gcc-16.2.0 sparse
s390          randconfig-r2311-20261219    gcc-16.2.0 sparse
sh                         allmodconfig    gcc-14
sh                          allnoconfig    gcc-16.2.0
sh                         allyesconfig    clang-24
sh                            defconfig    gcc-14
sh          ecovec24-romimage_defconfig    gcc-16.2.0
sh                  edosk7705_defconfig    gcc-16.2.0
sh                    kfr2r09_defconfig    gcc-16.2.0
sh                    landisk_defconfig    gcc-16.2.0
sh                    polaris_defconfig    gcc-16.2.0
sh                    r7780mp_defconfig    gcc-16.2.0
sh             randconfig-2000-20261218    gcc-10.5.0
sh             randconfig-2000-20261219    gcc-16.2.0
sh             randconfig-2001-20261218    gcc-10.5.0
sh             randconfig-2001-20261219    gcc-16.2.0
sh             randconfig-2002-20261218    gcc-10.5.0
sh             randconfig-2002-20261219    gcc-16.2.0
sh             randconfig-2003-20261218    gcc-10.5.0
sh             randconfig-2003-20261219    gcc-16.2.0
sh             randconfig-2004-20261218    gcc-10.5.0
sh             randconfig-2004-20261219    gcc-16.2.0
sh             randconfig-2005-20261218    gcc-10.5.0
sh             randconfig-2005-20261219    gcc-16.2.0
sh             randconfig-2006-20261218    gcc-9.5.0
sh             randconfig-2006-20261219    gcc-16.2.0
sh             randconfig-2007-20261218    gcc-9.5.0
sh             randconfig-2007-20261219    gcc-16.2.0
sh             randconfig-2200-20261218    gcc-16.2.0 smatch
sh             randconfig-2200-20261219    gcc-13.5.0 smatch
sh            randconfig-r2101-20261219    clang-24   cocci
sh            randconfig-r2104-20261219    gcc-16.2.0 cocci
sh            randconfig-r2111-20261218    gcc-13     cocci
sh                     se7750_defconfig    gcc-16.2.0
sh                     se7780_defconfig    gcc-16.2.0
sparc                      alldefconfig    gcc-16.2.0
sparc                       allnoconfig    gcc-16.2.0
sparc                         defconfig    gcc-16.2.0
sparc          randconfig-2000-20261218    clang-22
sparc          randconfig-2000-20261219    gcc-14
sparc          randconfig-2001-20261218    clang-22
sparc          randconfig-2001-20261219    gcc-14
sparc          randconfig-2002-20261218    clang-17
sparc          randconfig-2002-20261219    gcc-15.3.0
sparc          randconfig-2003-20261218    clang-17
sparc          randconfig-2003-20261219    gcc-15.3.0
sparc          randconfig-2200-20261218    gcc-8.5.0  smatch
sparc          randconfig-2200-20261219    gcc-16.2.0 smatch
sparc         randconfig-r2102-20261219    gcc-16.2.0 cocci
sparc         randconfig-r2103-20261219    gcc-16.2.0 cocci
sparc         randconfig-r2105-20261219    gcc-16.2.0 cocci
sparc         randconfig-r2310-20261219    gcc-8.5.0  sparse
sparc64                    allmodconfig    gcc-16.2.0
sparc64                       defconfig    gcc-14
sparc64        randconfig-2000-20261218    clang-22
sparc64        randconfig-2000-20261219    gcc-14
sparc64        randconfig-2001-20261218    clang-22
sparc64        randconfig-2001-20261219    gcc-14
sparc64        randconfig-2002-20261218    clang-17
sparc64        randconfig-2002-20261219    gcc-15.3.0
sparc64        randconfig-2003-20261218    clang-17
sparc64        randconfig-2003-20261219    gcc-15.3.0
sparc64        randconfig-2200-20261218    gcc-8.5.0  smatch
sparc64        randconfig-2200-20261219    clang-24   smatch
sparc64       randconfig-r2101-20261219    clang-24   cocci
sparc64       randconfig-r2110-20261219    gcc-9.5.0  cocci
sparc64       randconfig-r2302-20261219    gcc-8.5.0  sparse
um                         allmodconfig    clang-24
um                          allnoconfig    gcc-16.2.0
um                         allyesconfig    gcc-14
um                            defconfig    gcc-14
um                       i386_defconfig    gcc-14
um             randconfig-2000-20261218    clang-22
um             randconfig-2000-20261219    gcc-14
um             randconfig-2001-20261218    clang-22
um             randconfig-2001-20261219    gcc-14
um             randconfig-2002-20261218    clang-17
um             randconfig-2002-20261219    gcc-15.3.0
um             randconfig-2003-20261218    clang-17
um             randconfig-2003-20261219    gcc-15.3.0
um             randconfig-2200-20261218    clang-17   smatch
um             randconfig-2200-20261219    gcc-14     smatch
um            randconfig-r2100-20261219    clang-24   cocci
um            randconfig-r2104-20261219    clang-24   cocci
um            randconfig-r2110-20261218    gcc-13     cocci
um            randconfig-r2301-20261218    gcc-14     sparse
um                     x86_64_defconfig    gcc-14
x86_64                      allnoconfig    gcc-16.2.0
x86_64                        defconfig    gcc-14
x86_64                            kexec    clang-23
x86_64         randconfig-2000-20261218    clang-23
x86_64         randconfig-2000-20261219    gcc-14
x86_64         randconfig-2001-20261218    clang-23
x86_64         randconfig-2001-20261219    gcc-14
x86_64         randconfig-2002-20261218    clang-23
x86_64         randconfig-2002-20261219    gcc-14
x86_64         randconfig-2003-20261218    clang-23
x86_64         randconfig-2003-20261219    gcc-14
x86_64         randconfig-2004-20261218    clang-23
x86_64         randconfig-2004-20261219    gcc-14
x86_64         randconfig-2005-20261218    clang-23
x86_64         randconfig-2005-20261219    gcc-14
x86_64         randconfig-2006-20261218    gcc-14
x86_64         randconfig-2006-20261219    gcc-14
x86_64         randconfig-2007-20261218    gcc-14
x86_64         randconfig-2007-20261219    gcc-14
x86_64         randconfig-2008-20261218    gcc-14
x86_64         randconfig-2008-20261219    gcc-14
x86_64         randconfig-2009-20261218    gcc-14
x86_64         randconfig-2009-20261219    gcc-14
x86_64         randconfig-2010-20261218    gcc-14
x86_64         randconfig-2010-20261219    gcc-14
x86_64         randconfig-2011-20261218    gcc-14
x86_64         randconfig-2011-20261219    gcc-14
x86_64         randconfig-2100-20261218    clang-23   cocci
x86_64         randconfig-2100-20261219    gcc-14     cocci
x86_64         randconfig-2101-20261218    clang-23   cocci
x86_64         randconfig-2101-20261219    gcc-14     cocci
x86_64         randconfig-2102-20261218    clang-23   cocci
x86_64         randconfig-2102-20261219    gcc-14     cocci
x86_64         randconfig-2103-20261218    clang-23   cocci
x86_64         randconfig-2103-20261219    gcc-14     cocci
x86_64         randconfig-2104-20261218    clang-23   cocci
x86_64         randconfig-2104-20261219    gcc-14     cocci
x86_64         randconfig-2105-20261218    clang-23   cocci
x86_64         randconfig-2105-20261219    gcc-14     cocci
x86_64         randconfig-2200-20261218    clang-23   smatch
x86_64         randconfig-2200-20261219    clang-23   smatch
x86_64         randconfig-2300-20261219    gcc-14     sparse
x86_64         randconfig-2301-20261219    gcc-14     sparse
x86_64         randconfig-2302-20261219    gcc-14     sparse
x86_64        randconfig-r2100-20261218    gcc-11.5.0 cocci
x86_64        randconfig-r2102-20261219    gcc-8.5.0  cocci
x86_64        randconfig-r2109-20261219    gcc-9.5.0  cocci
x86_64        randconfig-r2302-20261218    gcc-14     sparse
x86_64        randconfig-r2303-20261219    gcc-10.5.0 sparse
x86_64        randconfig-r2306-20261219    gcc-16.2.0 sparse
x86_64        randconfig-r2307-20261219    gcc-16.2.0 sparse
x86_64        randconfig-r2310-20261219    gcc-16.2.0 sparse
x86_64                         rhel-9.4    clang-23
x86_64                     rhel-9.4-bpf    clang-23
x86_64                    rhel-9.4-func    clang-23
x86_64              rhel-9.4-kselftests    clang-23
x86_64                   rhel-9.4-kunit    clang-23
x86_64                     rhel-9.4-ltp    clang-23
x86_64                    rhel-9.4-rust    clang-23
xtensa                      allnoconfig    gcc-16.2.0
xtensa                     allyesconfig    gcc-16.2.0
xtensa            nommu_kc705_defconfig    gcc-16.2.0
xtensa         randconfig-2000-20261218    gcc-16.2.0
xtensa         randconfig-2000-20261219    gcc-15.3.0
xtensa         randconfig-2001-20261218    gcc-16.2.0
xtensa         randconfig-2001-20261219    gcc-15.3.0
xtensa         randconfig-2002-20261218    clang-17
xtensa         randconfig-2002-20261219    gcc-15.3.0
xtensa         randconfig-2003-20261218    clang-17
xtensa         randconfig-2003-20261219    gcc-15.3.0
xtensa         randconfig-2200-20261218    gcc-8.5.0  smatch
xtensa         randconfig-2200-20261219    gcc-8.5.0  smatch
xtensa        randconfig-r2104-20261218    gcc-11.5.0 cocci
xtensa        randconfig-r2104-20261219    gcc-8.5.0  cocci
xtensa        randconfig-r2108-20261219    gcc-12.5.0 cocci
xtensa        randconfig-r2302-20261219    gcc-8.5.0  sparse
xtensa        randconfig-r2309-20261219    gcc-16.2.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
