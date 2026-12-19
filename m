Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680025;
	b=g8mqXK8ALf35cJTWr1yvvF7jTHufQ8vxXcY+jso7VYo2TAKVpLmPwzAQuvTrOl/hGumW
	 52d6WCPsv6kZyDKyU2veIppUhJy0g+e1TCXGhm0NeCWZV1Kxs4bEwpnCGLfPFSzrKkQBo
	 ikhfHnwKNzsmqy0L552kj0Jl0+KfAfQGFZDHZXGQ5q4ALdCNwek0FnjiFu+5/O9I8ZXW0
	 QolPQGqgxMh9I/5BigWaZFr0L/fANRNlaxig8lVQlgMysJSYpPYMZ81C05GJic9EGeyuh
	 rNlr9xSwbU1maJ4JUaRwI6T1mTFo631hFCVJKp6DRvt09U5iHNbfwczU6sk40Li/+7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680025;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=0mZjhSh7PTkjHbRV53lQ8b1rvM5+Fx5SXPIvjCeb4mU=;
	b=fmSSxPTN18hj8S7v8Z9TOldT87qo1k1SNecC/bewFpcA7alYaODJSASolsJPDX7rtmoz
	 V5o5KenoT1k2JcCR1di1FKG9MHmuNRJWlhTGyJxsSbIvHk9Eh9NRMt1dFxV3UlRAzEYpg
	 AY1wJfCV2qpFdk3wp8XzKADuAnO5UUEptT/tYJuquZjrAE59r9XLx6u9dqX/IdBSbq0B1
	 Xqr0VKpelYO16Ylp2PKDid94Vj5KYdDec2phH2n0/71Uv8WtJM+SLWlrwJpDe7Z2rxLA8
	 nNgbv+QdSXpT+kWD4KzyQ3HawuMgko4r7rvjtX1NRXj+dG/Kx6jufdlSZ3/1l0nu8Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QZUH95eK;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3702606A684
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3702606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QZUH95eK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797680024; x=1829216024;
  h=date:from:to:cc:subject:message-id;
  bh=0mZjhSh7PTkjHbRV53lQ8b1rvM5+Fx5SXPIvjCeb4mU=;
  b=QZUH95eKSTnrPKAGBLAWljkJdXW2nBZ/OKuN2ASuVAXvbu4CWxFxVRTu
   4nxsWmmFNIIkkjLymC8s1a8ZD6GIHdSwKhxSat0Fmbk+uXV5ETkQYZoPQ
   qIBOwP8cO4XVQVwj5zSD6HX9TNBAwgoJrd6Njiton8p6li8dmHbipXWgq
   Hhtu3WlkCm9Ya3F6ZjyBFVGEvRPzWJVAf2Ocow/bPkbw2zEZFSBwBS0qu
   Ky//sT8nEfgAjrQPd0ul6yaiLToEtS7/wFjl5JuRToXMV2YyN45roNfVL
   xFpUzcJmg8EpeEdhXepcS/cep3KlriJSY3EGFY7RhwtM7ZZFqNhmP7Xos
   w==;
X-CSE-ConnectionGUID: BbWMHIXvQ3+lA5J1hUD89g==
X-CSE-MsgGUID: a/+YaCGkR86HQ3LolEHF2Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6837641"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6837641"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 03:33:44 -0800
X-CSE-ConnectionGUID: mSg/qwKSTaG4dyxqS1tMDQ==
X-CSE-MsgGUID: /FRpK1EsRTyaN5OxRs8mPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18023441"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa004.jf.intel.com with ESMTP; 19 Dec 2026 03:33:41 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xesh1-00000000T7T-0zi8;
	Sat, 19 Dec 2026 11:33:39 +0000
Date: Sat, 19 Dec 2026 19:32:54 +0800
From: kernel test robot <lkp@intel.com>
To: "x86-ml" <x86@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [tip:irq:drivers] BUILD SUCCESS
 c6fd6bc69baa589a5a13cc4c18202f78439e9895
Message-ID: <20261219193254.0rwA8lDC-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git irq/drivers
branch HEAD: c6fd6bc69baa589a5a13cc4c18202f78439e9895  irqchip/riscv-imsic: Use the global config for ACPI fwnode lookup

elapsed time: 1547m

configs tested: 555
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
m68k                        allnoconfig    gcc-16.2.0
m68k                          defconfig    clang-22
m68k                  m5272c3_defconfig    gcc-16.2.0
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
mips               cu1000-neo_defconfig    gcc-16.2.0
mips           decstation_r4k_defconfig    gcc-16.2.0
mips                    eyeq6_defconfig    clang-17
mips                     ip22_defconfig    gcc-16.2.0
mips                 lemote2f_defconfig    gcc-16.2.0
mips                loongson1_defconfig    clang-17
mips               loongson2k_defconfig    clang-17
mips                    malta_defconfig    clang-17
mips                    malta_defconfig    gcc-16.2.0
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
powerpc                    allmodconfig    gcc-16.2.0
powerpc                     allnoconfig    gcc-16.2.0
powerpc                bamboo_defconfig    gcc-16.2.0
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
