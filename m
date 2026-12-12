Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079445;
	b=Miy/TxCHYx6Qqp73q3e64RfTxAwAQLPxnBBPM0vV1fAJWsf1YEIZqaSx+ky2dD7+WH3g
	 9EqSgLfOPa01MQCYufXi6sSpniv3igKBKDxZHikOy/79vHWoirUZyIJXDr6us/nKDb//4
	 mhuoMEOZp9Zfzp5RrShLlrp7ywhj6iDQWpO39G+mz9I7GnvsYkXrsaXrfwD8Un8lZ3da2
	 RU2OBS8MXIa+XYGiKzAWSjlPR+X1qfXu27jk3DW2o+fBQBzQS8ipPOK+Af1OcPx0d2qsZ
	 JW8gaNavJZ0RhVIR/IRgz3GalCUyPYCXqaj1UEMsLD4tur/K5TtbNneX1D+Ro7546rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079445;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=IZNflv68JqHrO9XvapFYm16HH2as2amZZFUupOn7KoA=;
	b=QKdOVsIn1Z8MaVpARQpC2bn4VxBfYMasBH+1y00/t92CatzbFsOxMmq/5CSigBc2Gr+C
	 hjWw5ZzgD/Qq+NtMWhUDnkVBidxDvr1CENPUlbL8b+mQjwAuI8SyqZbpGnkxbnOoDpFkZ
	 vdxl63yRY3PD+hCW+HwZ5woCKvAxFHG1m9U+8JZ5Vxj7cv+vPuwN3IPxU6fIFmdGyrk2k
	 8SOUcbcuH+5LwAKRawVXlFYFhZFAzg/36Fs3CzDsXMPmmp5LaNAsyp3g1NjBrqUSmk+uH
	 ce10C5IQYD/ICNy3GODrWRD6D0g+jmkyc3uDYGhPh8XgI31AdG+S9j8l4fRpnmPKr6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="GKBP/fNo";
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F01606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89F01606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GKBP/fNo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797079444; x=1828615444;
  h=date:from:to:cc:subject:message-id;
  bh=IZNflv68JqHrO9XvapFYm16HH2as2amZZFUupOn7KoA=;
  b=GKBP/fNoVtg9QPHrWFLMqIhOHLHlLMZ6JzKVJscZMo3cDZlobwoXpdpW
   V7X6+1vilv2jmVfz1Re5CZDLjdnD+V3kaiPD0oeqwX/+UDWekCZy3ah79
   m+tuG/MeiRrCB8TH1Qj2plx2le87/fI9t7Gs+WIp+xXhMAQEaNPnd2dsn
   JYMhws8X36qzvpYGhtp8V4G3t0U/qrDjzwYiYC0OJtlGRKg2TsNfV94is
   y+0VnYfQhD4UDkmenjiktk6LrHUAmDRwLHW++57oLhRES1WravIGjdYZm
   AdCFspg3ESsEn7oi9iuYd0/SFIIVteoAUW+T6fSLYm4bqN/Nt+2xwVaDV
   Q==;
X-CSE-ConnectionGUID: VoAu5uBORQy9CGtobHOuBg==
X-CSE-MsgGUID: jEFyP89AQsaLuS+/3ccw3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6090723"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6090723"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 04:44:03 -0800
X-CSE-ConnectionGUID: IF32gcprR/GduDtTA6ZqqA==
X-CSE-MsgGUID: lEwlzAnmTxCkv3FjdzvwlQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="17747501"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa012.fm.intel.com with ESMTP; 12 Dec 2026 04:44:02 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcMSF-00000000CkX-1xz7;
	Sat, 12 Dec 2026 12:43:59 +0000
Date: Sat, 12 Dec 2026 20:43:26 +0800
From: kernel test robot <lkp@intel.com>
To: "x86-ml" <x86@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [tip:master] BUILD SUCCESS
 2d488b2acc590ae440ad14a2c72d12853c4488fa
Message-ID: <20261212204326.nyfdpZhr-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git master
branch HEAD: 2d488b2acc590ae440ad14a2c72d12853c4488fa  Merge branch into tip/master: 'x86/tdx'

elapsed time: 1577m

configs tested: 501
configs skipped: 22

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                        allnoconfig    gcc-16.2.0
alpha                       allyesconfig    gcc-16.2.0
alpha                          defconfig    gcc-16.2.0
alpha           randconfig-2000-20261211    gcc-8.5.0
alpha           randconfig-2001-20261211    gcc-8.5.0
alpha           randconfig-2200-20261211    gcc-8.5.0  smatch
alpha          randconfig-r2105-20261211    gcc-14.4.0 cocci
alpha          randconfig-r2301-20261211    clang-17   sparse
alpha          randconfig-r2308-20261211    gcc-9.5.0  sparse
arc                          allnoconfig    gcc-16.2.0
arc                         allyesconfig    gcc-16.2.0
arc                     axs101_defconfig    gcc-16.2.0
arc                            defconfig    gcc-16.2.0
arc                    haps_hs_defconfig    gcc-16.2.0
arc                nsimosci_hs_defconfig    gcc-16.2.0
arc             randconfig-2000-20261211    gcc-8.5.0
arc             randconfig-2001-20261211    gcc-8.5.0
arc             randconfig-2002-20261211    gcc-8.5.0
arc             randconfig-2003-20261211    gcc-8.5.0
arc             randconfig-2004-20261211    gcc-8.5.0
arc             randconfig-2005-20261211    gcc-8.5.0
arc             randconfig-2006-20261211    clang-19
arc             randconfig-2006-20261211    clang-24
arc             randconfig-2007-20261211    clang-19
arc             randconfig-2007-20261211    clang-24
arc             randconfig-2200-20261211    gcc-9.5.0  smatch
arc            randconfig-r2101-20261211    clang-22   cocci
arc            randconfig-r2102-20261211    gcc-12.5.0 cocci
arc            randconfig-r2103-20261211    gcc-14.4.0 cocci
arc            randconfig-r2104-20261211    gcc-14.4.0 cocci
arc            randconfig-r2105-20261211    gcc-16.2.0 cocci
arc            randconfig-r2302-20261211    gcc-14.4.0 sparse
arc            randconfig-r2307-20261211    gcc-16.2.0 sparse
arc                   vdk_hs38_defconfig    clang-24
arm                          allnoconfig    gcc-16.2.0
arm                davinci_all_defconfig    gcc-16.2.0
arm                            defconfig    gcc-16.2.0
arm                     ep93xx_defconfig    gcc-16.2.0
arm                 footbridge_defconfig    gcc-16.2.0
arm                 jornada720_defconfig    clang-24
arm                   keystone_defconfig    gcc-16.2.0
arm                   multi_v5_defconfig    gcc-16.2.0
arm                      omap1_defconfig    gcc-16.2.0
arm                    orion5x_defconfig    clang-24
arm                     pxa168_defconfig    gcc-16.2.0
arm             randconfig-2000-20261211    clang-21
arm             randconfig-2000-20261211    clang-24
arm             randconfig-2001-20261211    clang-21
arm             randconfig-2001-20261211    clang-24
arm             randconfig-2002-20261211    clang-21
arm             randconfig-2002-20261211    clang-24
arm             randconfig-2003-20261211    clang-19
arm             randconfig-2003-20261211    clang-24
arm             randconfig-2004-20261211    clang-19
arm             randconfig-2004-20261211    clang-24
arm             randconfig-2005-20261211    clang-19
arm             randconfig-2005-20261211    clang-24
arm             randconfig-2006-20261211    clang-19
arm             randconfig-2006-20261211    clang-24
arm             randconfig-2200-20261211    gcc-8.5.0  smatch
arm            randconfig-r2108-20261211    gcc-8.5.0  cocci
arm            randconfig-r2303-20261211    clang-17   sparse
arm            randconfig-r2311-20261211    clang-24   sparse
arm            randconfig-r2311-20261211    gcc-9.5.0  sparse
arm                   shmobile_defconfig    gcc-16.2.0
arm                  spear13xx_defconfig    gcc-16.2.0
arm               vt8500_v6_v7_defconfig    clang-24
arm               vt8500_v6_v7_defconfig    gcc-16.2.0
arm64                       alldefconfig    clang-24
arm64                        allnoconfig    gcc-16.2.0
arm64                          defconfig    gcc-16.2.0
arm64           randconfig-2000-20261211    clang-21
arm64           randconfig-2000-20261211    clang-24
arm64           randconfig-2001-20261211    clang-21
arm64           randconfig-2001-20261211    clang-24
arm64           randconfig-2002-20261211    clang-21
arm64           randconfig-2002-20261211    clang-24
arm64           randconfig-2003-20261211    gcc-9.5.0
arm64           randconfig-2004-20261211    gcc-9.5.0
arm64           randconfig-2005-20261211    gcc-9.5.0
arm64           randconfig-2006-20261211    gcc-9.5.0
arm64          randconfig-r2108-20261211    clang-18   cocci
csky                         allnoconfig    gcc-16.2.0
csky                           defconfig    gcc-16.2.0
csky            randconfig-2000-20261211    gcc-11.5.0
csky            randconfig-2001-20261211    gcc-11.5.0
csky            randconfig-2002-20261211    gcc-9.5.0
csky            randconfig-2003-20261211    gcc-9.5.0
csky            randconfig-2200-20261211    gcc-9.5.0  smatch
csky           randconfig-r2101-20261211    clang-20   cocci
csky           randconfig-r2101-20261211    gcc-12.5.0 cocci
csky           randconfig-r2102-20261211    gcc-14.4.0 cocci
csky           randconfig-r2102-20261211    gcc-8.5.0  cocci
csky           randconfig-r2103-20261211    gcc-12.5.0 cocci
csky           randconfig-r2104-20261211    gcc-14.4.0 cocci
csky           randconfig-r2105-20261211    gcc-12.5.0 cocci
csky           randconfig-r2106-20261211    gcc-12.5.0 cocci
csky           randconfig-r2106-20261211    gcc-8.5.0  cocci
csky           randconfig-r2109-20261211    clang-18   cocci
csky           randconfig-r2110-20261211    gcc-8.5.0  cocci
csky           randconfig-r2300-20261211    gcc-16.2.0 sparse
hexagon                     allmodconfig    gcc-16.2.0
hexagon                      allnoconfig    gcc-16.2.0
hexagon                        defconfig    gcc-16.2.0
hexagon         randconfig-2000-20261211    gcc-11.5.0
hexagon         randconfig-2001-20261211    gcc-11.5.0
hexagon         randconfig-2002-20261211    clang-24
hexagon         randconfig-2003-20261211    clang-24
hexagon         randconfig-2200-20261211    clang-17   smatch
hexagon         randconfig-2200-20261211    clang-20   smatch
hexagon        randconfig-r2106-20261211    clang-17   cocci
hexagon        randconfig-r2108-20261211    gcc-16.2.0 cocci
hexagon        randconfig-r2110-20261211    clang-17   cocci
hexagon        randconfig-r2111-20261211    clang-17   cocci
hexagon        randconfig-r2307-20261211    clang-24   sparse
hexagon        randconfig-r2310-20261211    gcc-9.5.0  sparse
hexagon        randconfig-r2311-20261211    clang-24   sparse
i386                         allnoconfig    gcc-16.2.0
i386                           defconfig    gcc-16.2.0
i386            randconfig-2000-20261211    clang-22
i386            randconfig-2000-20261211    clang-23
i386            randconfig-2001-20261211    clang-22
i386            randconfig-2001-20261211    clang-23
i386            randconfig-2002-20261211    clang-22
i386            randconfig-2002-20261211    clang-23
i386            randconfig-2003-20261211    clang-22
i386            randconfig-2003-20261211    clang-23
i386            randconfig-2004-20261211    clang-22
i386            randconfig-2004-20261211    clang-23
i386            randconfig-2005-20261211    clang-22
i386            randconfig-2005-20261211    clang-23
i386            randconfig-2006-20261211    gcc-14
i386            randconfig-2007-20261211    gcc-14
i386            randconfig-2008-20261211    gcc-14
i386            randconfig-2009-20261211    gcc-14
i386            randconfig-2010-20261211    gcc-14
i386            randconfig-2011-20261211    gcc-14
i386            randconfig-2012-20261211    gcc-14
i386            randconfig-2100-20261211    clang-22   cocci
i386            randconfig-2101-20261211    clang-22   cocci
i386            randconfig-2102-20261211    clang-22   cocci
i386            randconfig-2103-20261211    clang-22   cocci
i386            randconfig-2104-20261211    clang-22   cocci
i386            randconfig-2105-20261211    clang-22   cocci
i386            randconfig-2200-20261211    clang-22   smatch
i386            randconfig-2200-20261211    clang-23   smatch
i386            randconfig-2300-20261211    gcc-14     sparse
i386            randconfig-2301-20261211    gcc-14     sparse
i386            randconfig-2302-20261211    gcc-14     sparse
i386           randconfig-r2105-20261211    clang-20   cocci
i386           randconfig-r2109-20261211    clang-17   cocci
i386           randconfig-r2110-20261211    gcc-12.5.0 cocci
i386           randconfig-r2303-20261211    gcc-14.4.0 sparse
i386           randconfig-r2304-20261211    gcc-14.4.0 sparse
loongarch                    allnoconfig    gcc-16.2.0
loongarch                      defconfig    clang-22
loongarch                      defconfig    clang-24
loongarch           loongson64_defconfig    gcc-16.2.0
loongarch       randconfig-2000-20261211    gcc-9.5.0
loongarch       randconfig-2001-20261211    gcc-9.5.0
loongarch       randconfig-2002-20261211    clang-24
loongarch       randconfig-2003-20261211    clang-24
loongarch       randconfig-2200-20261211    clang-21   smatch
loongarch      randconfig-r2100-20261211    gcc-12.5.0 cocci
loongarch      randconfig-r2100-20261211    gcc-8.5.0  cocci
loongarch      randconfig-r2104-20261211    gcc-16.2.0 cocci
loongarch      randconfig-r2106-20261211    gcc-16.2.0 cocci
loongarch      randconfig-r2108-20261211    gcc-11.5.0 cocci
loongarch      randconfig-r2109-20261211    gcc-16.2.0 cocci
loongarch      randconfig-r2110-20261211    gcc-8.5.0  cocci
loongarch      randconfig-r2302-20261211    clang-17   sparse
loongarch      randconfig-r2302-20261211    gcc-16.2.0 sparse
loongarch      randconfig-r2305-20261211    clang-17   sparse
loongarch      randconfig-r2306-20261211    clang-24   sparse
m68k                        alldefconfig    gcc-16.2.0
m68k                         allnoconfig    gcc-16.2.0
m68k                    amcore_defconfig    gcc-16.2.0
m68k                           defconfig    clang-22
m68k                           defconfig    clang-24
m68k                   mvme16x_defconfig    gcc-16.2.0
m68k                       q40_defconfig    clang-24
m68k            randconfig-2000-20261211    gcc-8.5.0
m68k            randconfig-2001-20261211    gcc-8.5.0
m68k            randconfig-2200-20261211    gcc-16.2.0 smatch
m68k           randconfig-r2108-20261211    clang-17   cocci
m68k           randconfig-r2304-20261211    gcc-16.2.0 sparse
m68k           randconfig-r2307-20261211    clang-24   sparse
m68k                   stmark2_defconfig    gcc-16.2.0
m68k                      virt_defconfig    gcc-16.2.0
microblaze                   allnoconfig    gcc-16.2.0
microblaze                     defconfig    clang-22
microblaze                     defconfig    clang-24
microblaze                 mmu_defconfig    gcc-16.2.0
microblaze      randconfig-2000-20261211    gcc-8.5.0
microblaze      randconfig-2001-20261211    gcc-8.5.0
microblaze      randconfig-2200-20261211    gcc-9.5.0  smatch
microblaze     randconfig-r2107-20261211    clang-17   cocci
microblaze     randconfig-r2107-20261211    gcc-11.5.0 cocci
microblaze     randconfig-r2108-20261211    gcc-8.5.0  cocci
microblaze     randconfig-r2110-20261211    gcc-16.2.0 cocci
microblaze     randconfig-r2300-20261211    clang-17   sparse
mips                         allnoconfig    gcc-16.2.0
mips                     ath79_defconfig    gcc-16.2.0
mips                     eyeq6_defconfig    clang-24
mips                eyeq6lplus_defconfig    clang-24
mips                      gcw0_defconfig    clang-24
mips                      gcw0_defconfig    gcc-16.2.0
mips                  lemote2f_defconfig    clang-24
mips                     malta_defconfig    gcc-16.2.0
mips                 maltasmvp_defconfig    gcc-16.2.0
mips             maltasmvp_eva_defconfig    gcc-16.2.0
mips            randconfig-2000-20261211    gcc-15.3.0
mips            randconfig-2001-20261211    gcc-15.3.0
mips            randconfig-2002-20261211    gcc-15.3.0
mips            randconfig-2200-20261211    clang-18   smatch
mips            randconfig-2200-20261211    clang-24   smatch
mips           randconfig-r2100-20261211    clang-22   cocci
mips           randconfig-r2100-20261211    gcc-14.4.0 cocci
mips           randconfig-r2101-20261211    gcc-8.5.0  cocci
mips           randconfig-r2104-20261211    clang-22   cocci
mips           randconfig-r2310-20261211    gcc-13.5.0 sparse
mips           randconfig-r2310-20261211    gcc-9.5.0  sparse
mips                     rb532_defconfig    gcc-16.2.0
mips                    rt305x_defconfig    gcc-16.2.0
mips                 sf19a2890_defconfig    gcc-16.2.0
nios2                       allmodconfig    clang-20
nios2                       allmodconfig    clang-24
nios2                        allnoconfig    clang-24
nios2                          defconfig    clang-22
nios2                          defconfig    clang-24
nios2           randconfig-2000-20261211    gcc-9.5.0
nios2           randconfig-2001-20261211    gcc-9.5.0
nios2           randconfig-2002-20261211    clang-24
nios2           randconfig-2003-20261211    clang-24
nios2           randconfig-2200-20261211    gcc-8.5.0  smatch
nios2          randconfig-r2101-20261211    gcc-14.4.0 cocci
nios2          randconfig-r2103-20261211    gcc-16.2.0 cocci
nios2          randconfig-r2105-20261211    gcc-14.4.0 cocci
nios2          randconfig-r2108-20261211    gcc-16.2.0 cocci
nios2          randconfig-r2303-20261211    gcc-9.5.0  sparse
nios2          randconfig-r2308-20261211    clang-24   sparse
nios2          randconfig-r2309-20261211    gcc-13.5.0 sparse
nios2          randconfig-r2311-20261211    gcc-16.2.0 sparse
openrisc                    allmodconfig    clang-20
openrisc                    allmodconfig    clang-24
openrisc                     allnoconfig    clang-24
openrisc    de0_nano_multicore_defconfig    gcc-16.2.0
openrisc                       defconfig    gcc-16.2.0
openrisc        randconfig-2000-20261211    gcc-15.3.0
openrisc        randconfig-2001-20261211    gcc-15.3.0
openrisc        randconfig-2002-20261211    gcc-15.3.0
openrisc        randconfig-2200-20261211    gcc-9.5.0  smatch
openrisc        randconfig-2200-20261212    gcc-14.4.0 smatch
openrisc       randconfig-r2109-20261211    gcc-11.5.0 cocci
openrisc       randconfig-r2110-20261211    gcc-16.2.0 cocci
openrisc       randconfig-r2300-20261211    gcc-14.4.0 sparse
openrisc       randconfig-r2306-20261211    clang-24   sparse
openrisc       randconfig-r2311-20261211    gcc-9.5.0  sparse
parisc                       allnoconfig    clang-24
parisc                      allyesconfig    clang-17
parisc                      allyesconfig    clang-24
parisc                         defconfig    gcc-16.2.0
parisc          randconfig-2000-20261211    gcc-9.5.0
parisc          randconfig-2001-20261211    gcc-9.5.0
parisc          randconfig-2002-20261211    gcc-10.5.0
parisc          randconfig-2003-20261211    gcc-10.5.0
parisc          randconfig-2200-20261211    gcc-15.3.0 smatch
parisc         randconfig-r2106-20261211    clang-18   cocci
parisc         randconfig-r2107-20261211    gcc-16.2.0 cocci
parisc         randconfig-r2109-20261211    gcc-16.2.0 cocci
parisc         randconfig-r2111-20261211    gcc-8.5.0  cocci
parisc         randconfig-r2301-20261211    gcc-16.2.0 sparse
parisc         randconfig-r2307-20261211    gcc-9.5.0  sparse
parisc64                       defconfig    clang-22
parisc64                       defconfig    clang-24
powerpc                      allnoconfig    clang-24
powerpc               amigaone_defconfig    gcc-16.2.0
powerpc            canyonlands_defconfig    gcc-16.2.0
powerpc                     g5_defconfig    clang-24
powerpc              microwatt_defconfig    clang-24
powerpc                mpc512x_defconfig    gcc-16.2.0
powerpc            mpc836x_rdk_defconfig    clang-24
powerpc                 ppc64e_defconfig    gcc-16.2.0
powerpc         randconfig-2000-20261211    gcc-16.2.0
powerpc         randconfig-2001-20261211    gcc-16.2.0
powerpc         randconfig-2002-20261211    gcc-16.2.0
powerpc         randconfig-2003-20261211    gcc-10.5.0
powerpc         randconfig-2004-20261211    gcc-10.5.0
powerpc         randconfig-2200-20261211    clang-17   smatch
powerpc         randconfig-2200-20261211    clang-24   smatch
powerpc        randconfig-r2103-20261211    gcc-8.5.0  cocci
powerpc        randconfig-r2109-20261211    gcc-8.5.0  cocci
powerpc        randconfig-r2110-20261211    gcc-11.5.0 cocci
powerpc        randconfig-r2111-20261211    gcc-8.5.0  cocci
powerpc        randconfig-r2300-20261211    gcc-9.5.0  sparse
powerpc        randconfig-r2301-20261211    gcc-16.2.0 sparse
powerpc        randconfig-r2305-20261211    gcc-16.2.0 sparse
powerpc        randconfig-r2308-20261211    gcc-13.5.0 sparse
powerpc        randconfig-r2310-20261211    clang-24   sparse
powerpc               socrates_defconfig    gcc-16.2.0
powerpc                   warp_defconfig    gcc-16.2.0
powerpc            xes_mpc85xx_defconfig    gcc-16.2.0
powerpc64                   alldefconfig    clang-24
powerpc64       randconfig-2000-20261211    gcc-16.2.0
powerpc64       randconfig-2001-20261211    gcc-16.2.0
powerpc64       randconfig-2002-20261211    gcc-16.2.0
powerpc64       randconfig-2003-20261211    gcc-10.5.0
powerpc64       randconfig-2004-20261211    gcc-10.5.0
powerpc64       randconfig-2200-20261211    clang-24   smatch
powerpc64      randconfig-r2102-20261211    clang-22   cocci
powerpc64      randconfig-r2103-20261211    clang-20   cocci
powerpc64      randconfig-r2106-20261211    gcc-16.2.0 cocci
powerpc64      randconfig-r2107-20261211    gcc-12.5.0 cocci
powerpc64      randconfig-r2306-20261211    gcc-9.5.0  sparse
powerpc64      randconfig-r2311-20261211    gcc-13.5.0 sparse
riscv                        allnoconfig    clang-24
riscv                          defconfig    gcc-16.2.0
riscv        nommu_k210_sdcard_defconfig    gcc-16.2.0
riscv           randconfig-2000-20261211    clang-24
riscv           randconfig-2001-20261211    clang-24
riscv           randconfig-2002-20261211    clang-24
riscv           randconfig-2003-20261211    clang-24
riscv           randconfig-2004-20261211    clang-24
riscv           randconfig-2005-20261211    clang-24
riscv           randconfig-2006-20261211    clang-24
riscv           randconfig-2007-20261211    clang-24
riscv           randconfig-2200-20261211    gcc-12.5.0 smatch
riscv          randconfig-r2107-20261211    gcc-8.5.0  cocci
riscv          randconfig-r2304-20261211    gcc-16.2.0 sparse
s390                        allmodconfig    clang-17
s390                        allmodconfig    clang-24
s390                         allnoconfig    clang-24
s390                           defconfig    gcc-16.2.0
s390            randconfig-2000-20261211    gcc-14.4.0
s390            randconfig-2001-20261211    gcc-14.4.0
s390            randconfig-2002-20261211    gcc-14.4.0
s390            randconfig-2003-20261211    gcc-14.4.0
s390            randconfig-2004-20261211    gcc-14.4.0
s390            randconfig-2005-20261211    gcc-14.4.0
s390            randconfig-2006-20261211    clang-24
s390            randconfig-2007-20261211    clang-24
s390            randconfig-2200-20261211    gcc-8.5.0  smatch
s390           randconfig-r2100-20261211    gcc-14.4.0 cocci
s390           randconfig-r2103-20261211    clang-22   cocci
s390           randconfig-r2106-20261211    gcc-8.5.0  cocci
s390           randconfig-r2107-20261211    gcc-8.5.0  cocci
s390           randconfig-r2301-20261211    gcc-9.5.0  sparse
s390           randconfig-r2307-20261211    gcc-13.5.0 sparse
sh                          allmodconfig    gcc-16.2.0
sh                           allnoconfig    clang-24
sh                          allyesconfig    clang-17
sh                          allyesconfig    clang-24
sh                             defconfig    gcc-14
sh                magicpanelr2_defconfig    gcc-16.2.0
sh              randconfig-2000-20261211    gcc-16.2.0
sh              randconfig-2001-20261211    gcc-16.2.0
sh              randconfig-2002-20261211    gcc-16.2.0
sh              randconfig-2003-20261211    gcc-16.2.0
sh              randconfig-2004-20261211    gcc-16.2.0
sh              randconfig-2005-20261211    gcc-16.2.0
sh              randconfig-2006-20261211    clang-24
sh              randconfig-2007-20261211    clang-24
sh              randconfig-2200-20261211    gcc-13.5.0 smatch
sh             randconfig-r2102-20261211    gcc-14.4.0 cocci
sh             randconfig-r2111-20261211    clang-18   cocci
sh             randconfig-r2111-20261211    gcc-16.2.0 cocci
sh             randconfig-r2302-20261211    gcc-9.5.0  sparse
sh             randconfig-r2304-20261211    gcc-9.5.0  sparse
sh             randconfig-r2306-20261211    gcc-13.5.0 sparse
sh             randconfig-r2306-20261211    gcc-16.2.0 sparse
sh             randconfig-r2308-20261211    gcc-9.5.0  sparse
sh             randconfig-r2309-20261211    gcc-16.2.0 sparse
sh                     rsk7264_defconfig    clang-24
sh                     sdk7780_defconfig    gcc-16.2.0
sh                      se7722_defconfig    gcc-16.2.0
sh                      se7780_defconfig    gcc-16.2.0
sh                   sh7785lcr_defconfig    clang-24
sh                     urquell_defconfig    gcc-16.2.0
sparc                        allnoconfig    clang-24
sparc                          defconfig    gcc-16.2.0
sparc           randconfig-2000-20261211    clang-24
sparc           randconfig-2001-20261211    clang-24
sparc           randconfig-2002-20261211    clang-18
sparc           randconfig-2002-20261211    clang-24
sparc           randconfig-2003-20261211    clang-18
sparc           randconfig-2003-20261211    clang-24
sparc           randconfig-2200-20261211    gcc-13.5.0 smatch
sparc          randconfig-r2111-20261211    gcc-12.5.0 cocci
sparc          randconfig-r2300-20261211    gcc-16.2.0 sparse
sparc          randconfig-r2303-20261211    gcc-16.2.0 sparse
sparc          randconfig-r2305-20261211    gcc-16.2.0 sparse
sparc          randconfig-r2308-20261211    gcc-16.2.0 sparse
sparc          randconfig-r2310-20261211    gcc-16.2.0 sparse
sparc64                     allmodconfig    clang-20
sparc64                     allmodconfig    clang-24
sparc64                        defconfig    gcc-14
sparc64         randconfig-2000-20261211    clang-24
sparc64         randconfig-2001-20261211    clang-24
sparc64         randconfig-2002-20261211    clang-18
sparc64         randconfig-2002-20261211    clang-24
sparc64         randconfig-2003-20261211    clang-18
sparc64         randconfig-2003-20261211    clang-24
sparc64         randconfig-2200-20261211    gcc-16.2.0 smatch
sparc64        randconfig-r2101-20261211    gcc-16.2.0 cocci
sparc64        randconfig-r2102-20261211    clang-20   cocci
sparc64        randconfig-r2102-20261211    gcc-16.2.0 cocci
sparc64        randconfig-r2105-20261211    gcc-8.5.0  cocci
sparc64        randconfig-r2106-20261211    gcc-11.5.0 cocci
sparc64        randconfig-r2107-20261211    gcc-16.2.0 cocci
sparc64        randconfig-r2111-20261211    gcc-16.2.0 cocci
sparc64        randconfig-r2305-20261211    clang-17   sparse
um                          allmodconfig    clang-17
um                          allmodconfig    clang-24
um                           allnoconfig    clang-24
um                          allyesconfig    gcc-16.2.0
um                             defconfig    gcc-14
um                        i386_defconfig    gcc-14
um              randconfig-2000-20261211    clang-24
um              randconfig-2001-20261211    clang-24
um              randconfig-2002-20261211    clang-18
um              randconfig-2002-20261211    clang-24
um              randconfig-2003-20261211    clang-18
um              randconfig-2003-20261211    clang-24
um              randconfig-2200-20261211    gcc-14     smatch
um              randconfig-2200-20261212    clang-24   smatch
um             randconfig-r2101-20261211    gcc-14.4.0 cocci
um             randconfig-r2107-20261211    clang-18   cocci
um             randconfig-r2109-20261211    gcc-12.5.0 cocci
um             randconfig-r2110-20261211    clang-18   cocci
um             randconfig-r2300-20261211    clang-17   sparse
um             randconfig-r2301-20261211    clang-17   sparse
um             randconfig-r2304-20261211    clang-17   sparse
um             randconfig-r2309-20261211    clang-24   sparse
um                      x86_64_defconfig    gcc-14
x86_64                       allnoconfig    clang-24
x86_64                         defconfig    gcc-14
x86_64                             kexec    clang-22
x86_64                             kexec    clang-23
x86_64          randconfig-2000-20261211    gcc-14
x86_64          randconfig-2001-20261211    gcc-14
x86_64          randconfig-2002-20261211    gcc-14
x86_64          randconfig-2003-20261211    gcc-14
x86_64          randconfig-2004-20261211    gcc-14
x86_64          randconfig-2005-20261211    gcc-14
x86_64          randconfig-2006-20261211    clang-22
x86_64          randconfig-2007-20261211    clang-22
x86_64          randconfig-2008-20261211    clang-22
x86_64          randconfig-2009-20261211    clang-22
x86_64          randconfig-2010-20261211    clang-22
x86_64          randconfig-2011-20261211    clang-22
x86_64          randconfig-2100-20261211    gcc-14     cocci
x86_64          randconfig-2101-20261211    gcc-14     cocci
x86_64          randconfig-2102-20261211    gcc-14     cocci
x86_64          randconfig-2103-20261211    gcc-14     cocci
x86_64          randconfig-2104-20261211    gcc-14     cocci
x86_64          randconfig-2105-20261211    gcc-14     cocci
x86_64          randconfig-2200-20261211    gcc-14     smatch
x86_64          randconfig-2300-20261211    gcc-14     sparse
x86_64          randconfig-2301-20261211    gcc-14     sparse
x86_64          randconfig-2302-20261211    gcc-14     sparse
x86_64         randconfig-r2104-20261211    gcc-12.5.0 cocci
x86_64         randconfig-r2104-20261211    gcc-8.5.0  cocci
x86_64         randconfig-r2105-20261211    clang-22   cocci
x86_64         randconfig-r2303-20261211    clang-17   sparse
x86_64         randconfig-r2303-20261211    gcc-16.2.0 sparse
x86_64         randconfig-r2307-20261211    gcc-9.5.0  sparse
x86_64         randconfig-r2308-20261211    clang-24   sparse
x86_64         randconfig-r2309-20261211    clang-24   sparse
x86_64                          rhel-9.4    clang-22
x86_64                          rhel-9.4    clang-23
x86_64                      rhel-9.4-bpf    clang-22
x86_64                      rhel-9.4-bpf    gcc-14
x86_64                     rhel-9.4-func    clang-22
x86_64                     rhel-9.4-func    clang-23
x86_64               rhel-9.4-kselftests    clang-22
x86_64               rhel-9.4-kselftests    clang-23
x86_64                    rhel-9.4-kunit    clang-22
x86_64                    rhel-9.4-kunit    gcc-14
x86_64                      rhel-9.4-ltp    clang-22
x86_64                      rhel-9.4-ltp    gcc-14
x86_64                     rhel-9.4-rust    clang-22
xtensa                      alldefconfig    gcc-16.2.0
xtensa                       allnoconfig    clang-24
xtensa                      allyesconfig    clang-20
xtensa                      allyesconfig    clang-24
xtensa                  common_defconfig    gcc-16.2.0
xtensa          randconfig-2000-20261211    gcc-11.5.0
xtensa          randconfig-2001-20261211    gcc-11.5.0
xtensa          randconfig-2002-20261211    clang-18
xtensa          randconfig-2002-20261211    clang-24
xtensa          randconfig-2003-20261211    clang-18
xtensa          randconfig-2003-20261211    clang-24
xtensa          randconfig-2200-20261211    gcc-8.5.0  smatch
xtensa         randconfig-r2100-20261211    clang-20   cocci
xtensa         randconfig-r2100-20261211    gcc-16.2.0 cocci
xtensa         randconfig-r2104-20261211    clang-20   cocci
xtensa         randconfig-r2108-20261211    gcc-12.5.0 cocci
xtensa         randconfig-r2109-20261211    gcc-8.5.0  cocci
xtensa         randconfig-r2111-20261211    gcc-11.5.0 cocci
xtensa         randconfig-r2304-20261211    clang-17   sparse
xtensa               smp_lx200_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
