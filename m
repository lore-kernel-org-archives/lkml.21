Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068337;
	b=sF6yI1urXakV+21eBaYx0EqBq9e9FutC7B5i7TNaO3Eafs8nBjBFnnb/8xOu2l0VmYwB
	 5k04+c53BDBEa0UJYbExE4wA4ptckBPRx65a7ILhEH2ARwAnLD85CQQxW/l37Vm24DhVd
	 h1UZGDC5BzyHMsCwWSbF6h/ZCKq5yyPXAlv2nHHbWeqtsPh/nE3EhUJtNOH+buNIpM+iW
	 3mzg1oNDClh6eChlHFUvevvifmofTQ1c/xqNDR+8T7J7+Q3Bg6HWFr3K5G3olpmdIm/AH
	 4OyDD23GyXPlvtOgu+jJdW6/xcseulEFZ9+w1p7vllvlCLVeLV+jFwKDtvkLNAeZpQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068337;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ivd/+cbI0x7tqaKBZKtO4bCPEMcX7joe93EMj7oTPWo=;
	b=jRdIL/jY6EWX+ovCM5BnySOiwFNYrBohoQeYfwoIm0/yrCEuATcPtWfQlJBY+9lvwEz3
	 n8MyIxYytr9js4GMWUS/YiN+VH4AcVig4j5ChleYQCCv0T16vVrzMw7XahKCZi9jCLjjv
	 P4utjTTghdApestnHiBKJk1LS2eDJqMuEBUbg1Dj1QLAQSDnw1U4llxigD53zoSQTYyPF
	 JAV0ErVDMXiztcauOwCuctvbhk8L5EHVmwcPonXTe7voJtBquKJYk4Ru0bN8dAVph0um8
	 SPNyaM9UI7q2vqTe9dQvuxI6Cz5fVzWSxw2Zn8IweeQvxXZxqqzfpvm6LmzC91h7AaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ivvINpr7;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3CA606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F3CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ivvINpr7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798068338; x=1829604338;
  h=date:from:to:cc:subject:message-id;
  bh=ivd/+cbI0x7tqaKBZKtO4bCPEMcX7joe93EMj7oTPWo=;
  b=ivvINpr7vTugNmJ5660m1qluue46ahEs4WnlHwiZPVfJOAS77CMJWxFg
   GkpwEaNVmYpF6T13r1XKPvTfZn52k4gniwVJLgIfqoB+L+TMYUMTTvcuJ
   +QajGgf+IvrpKfw2Hgw02UrgejiXW2g58gWj5MvWUUKT+4/cULyV6oyJi
   KF2mF1f8LVSODNs0wpBiAK3oiu2A59PfTcC0Sx0U2bnLQmKnZ23cxMu7X
   T11dht8W0Et0P9Rbm2KfdbT+PhhJ3SJzZlBEvFA8xUZ4fX6UkrKnZJF0a
   HEyb5wp9JSyU2fDVNYEQdJhZ0zNKBxpSSdOiDTQwTJcKRGWvAMaBBq0Zz
   Q==;
X-CSE-ConnectionGUID: U5i9RewETXaZVtJ/ADV6hA==
X-CSE-MsgGUID: 34GIJEPRRUy99zUB2BUiLw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7102882"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7102882"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 15:25:37 -0800
X-CSE-ConnectionGUID: 7uK7n4wqTuycGV7YBCa97g==
X-CSE-MsgGUID: G4CyS5t3S+y8Zxrp+DrzxA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19121909"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by orviesa005.jf.intel.com with ESMTP; 23 Dec 2026 15:25:35 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgVi9-000000007DW-0FLA;
	Wed, 23 Dec 2026 23:25:33 +0000
Date: Thu, 24 Dec 2026 07:25:28 +0800
From: kernel test robot <lkp@intel.com>
To: "x86-ml" <x86@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [tip:master] BUILD SUCCESS
 7b2aeed75dd193de377a438b11441e33c9bde071
Message-ID: <20261224072528.URQIt7lr-lkp@intel.com>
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
branch HEAD: 7b2aeed75dd193de377a438b11441e33c9bde071  Merge branch into tip/master: 'timers/core'

elapsed time: 1489m

configs tested: 324
configs skipped: 8

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                       defconfig    clang-22
alpha        randconfig-2000-20261223    gcc-9.5.0
alpha        randconfig-2001-20261223    gcc-9.5.0
alpha        randconfig-2200-20261223    gcc-9.5.0  smatch
alpha       randconfig-r2310-20261223    clang-24   sparse
arc                      allmodconfig    clang-24
arc                       allnoconfig    gcc-16.2.0
arc                      allyesconfig    clang-24
arc                         defconfig    clang-22
arc          randconfig-2000-20261223    gcc-13.5.0
arc          randconfig-2001-20261223    gcc-13.5.0
arc          randconfig-2002-20261223    gcc-13.5.0
arc          randconfig-2003-20261223    gcc-13.5.0
arc          randconfig-2004-20261223    gcc-13.5.0
arc          randconfig-2005-20261223    gcc-13.5.0
arc          randconfig-2006-20261223    gcc-10.5.0
arc          randconfig-2007-20261223    gcc-10.5.0
arc          randconfig-2200-20261223    gcc-13.5.0 smatch
arc         randconfig-r2103-20261223    clang-17   cocci
arc         randconfig-r2110-20261223    gcc-15.3.0 cocci
arc         randconfig-r2301-20261223    clang-24   sparse
arc         randconfig-r2304-20261223    clang-24   sparse
arm                       allnoconfig    gcc-16.2.0
arm                      allyesconfig    clang-24
arm                         defconfig    clang-22
arm          randconfig-2000-20261223    clang-23
arm          randconfig-2001-20261223    clang-23
arm          randconfig-2002-20261223    clang-23
arm          randconfig-2003-20261223    gcc-10.5.0
arm          randconfig-2004-20261223    gcc-10.5.0
arm          randconfig-2005-20261223    gcc-10.5.0
arm          randconfig-2006-20261223    gcc-10.5.0
arm          randconfig-2200-20261223    clang-24   smatch
arm         randconfig-r2101-20261223    clang-24   cocci
arm         randconfig-r2107-20261223    gcc-15.3.0 cocci
arm         randconfig-r2308-20261223    clang-20   sparse
arm         randconfig-r2308-20261223    clang-24   sparse
arm         randconfig-r2309-20261223    clang-20   sparse
arm                spear3xx_defconfig    gcc-16.2.0
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    clang-22
arm64        randconfig-2000-20261223    clang-23
arm64        randconfig-2001-20261223    clang-23
arm64        randconfig-2002-20261223    clang-23
arm64        randconfig-2003-20261223    gcc-13.5.0
arm64        randconfig-2004-20261223    gcc-13.5.0
arm64        randconfig-2005-20261223    gcc-13.5.0
arm64        randconfig-2006-20261223    gcc-13.5.0
arm64        randconfig-2200-20261223    gcc-10.5.0 smatch
arm64       randconfig-r2100-20261223    clang-17   cocci
arm64       randconfig-r2104-20261223    clang-17   cocci
arm64       randconfig-r2108-20261223    gcc-15.3.0 cocci
arm64       randconfig-r2305-20261223    clang-24   sparse
arm64       randconfig-r2311-20261223    clang-20   sparse
csky                     allmodconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    clang-22
csky         randconfig-2000-20261223    gcc-11.5.0
csky         randconfig-2001-20261223    gcc-11.5.0
csky         randconfig-2002-20261223    gcc-13.5.0
csky         randconfig-2003-20261223    gcc-13.5.0
csky         randconfig-2200-20261223    gcc-13.5.0 smatch
csky        randconfig-r2300-20261223    gcc-16.2.0 sparse
csky        randconfig-r2302-20261223    clang-24   sparse
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261223    gcc-11.5.0
hexagon      randconfig-2001-20261223    gcc-11.5.0
hexagon      randconfig-2002-20261223    gcc-9.5.0
hexagon      randconfig-2003-20261223    gcc-9.5.0
hexagon      randconfig-2200-20261223    clang-17   smatch
hexagon     randconfig-r2304-20261223    gcc-16.2.0 sparse
hexagon     randconfig-r2307-20261223    clang-17   sparse
hexagon     randconfig-r2307-20261223    clang-24   sparse
i386                      allnoconfig    gcc-16.2.0
i386                        defconfig    clang-22
i386         randconfig-1000-20261223    gcc-14
i386         randconfig-1001-20261223    gcc-14
i386         randconfig-1002-20261223    gcc-14
i386         randconfig-1003-20261223    gcc-14
i386         randconfig-2000-20261223    gcc-14
i386         randconfig-2001-20261223    gcc-14
i386         randconfig-2002-20261223    gcc-14
i386         randconfig-2003-20261223    gcc-14
i386         randconfig-2004-20261223    gcc-14
i386         randconfig-2005-20261223    gcc-14
i386         randconfig-2006-20261223    clang-23
i386         randconfig-2007-20261223    clang-23
i386         randconfig-2008-20261223    clang-23
i386         randconfig-2009-20261223    clang-23
i386         randconfig-2010-20261223    clang-23
i386         randconfig-2011-20261223    clang-23
i386         randconfig-2012-20261223    clang-23
i386         randconfig-2100-20261223    clang-23   cocci
i386         randconfig-2101-20261223    clang-23   cocci
i386         randconfig-2102-20261223    clang-23   cocci
i386         randconfig-2103-20261223    clang-23   cocci
i386         randconfig-2104-20261223    clang-23   cocci
i386         randconfig-2105-20261223    clang-23   cocci
i386         randconfig-2200-20261223    gcc-14     smatch
i386         randconfig-2300-20261223    gcc-14     sparse
i386         randconfig-2301-20261223    gcc-14     sparse
i386         randconfig-2302-20261223    gcc-14     sparse
i386        randconfig-r2105-20261223    clang-24   cocci
i386        randconfig-r2106-20261223    gcc-12.5.0 cocci
i386        randconfig-r2301-20261223    gcc-16.2.0 sparse
loongarch                alldefconfig    gcc-16.2.0
loongarch                allmodconfig    clang-24
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    gcc-16.2.0
loongarch        loongson64_defconfig    gcc-16.2.0
loongarch    randconfig-2000-20261223    gcc-11.5.0
loongarch    randconfig-2001-20261223    gcc-11.5.0
loongarch    randconfig-2002-20261223    gcc-9.5.0
loongarch    randconfig-2003-20261223    gcc-9.5.0
loongarch    randconfig-2200-20261223    clang-24   smatch
loongarch   randconfig-r2109-20261223    gcc-15.3.0 cocci
loongarch   randconfig-r2307-20261223    gcc-8.5.0  sparse
m68k                     allmodconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k                     allyesconfig    clang-24
m68k                        defconfig    gcc-16.2.0
m68k                    q40_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261223    gcc-9.5.0
m68k         randconfig-2001-20261223    gcc-9.5.0
m68k         randconfig-2200-20261223    gcc-16.2.0 smatch
m68k        randconfig-r2109-20261223    gcc-12.5.0 cocci
m68k        randconfig-r2309-20261223    clang-24   sparse
microblaze                allnoconfig    gcc-16.2.0
microblaze               allyesconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261223    gcc-9.5.0
microblaze   randconfig-2001-20261223    gcc-9.5.0
microblaze   randconfig-2200-20261223    gcc-8.5.0  smatch
microblaze  randconfig-r2309-20261223    gcc-8.5.0  sparse
mips                     allmodconfig    gcc-16.2.0
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips              bmips_stb_defconfig    gcc-16.2.0
mips             cu1000-neo_defconfig    gcc-16.2.0
mips          decstation_64_defconfig    gcc-16.2.0
mips             eyeq6lplus_defconfig    gcc-16.2.0
mips              pic32mzda_defconfig    gcc-16.2.0
mips         randconfig-2000-20261223    gcc-15.3.0
mips         randconfig-2001-20261223    gcc-15.3.0
mips         randconfig-2002-20261223    gcc-15.3.0
mips         randconfig-2200-20261223    clang-24   smatch
mips        randconfig-r2103-20261223    gcc-12.5.0 cocci
mips        randconfig-r2104-20261223    clang-24   cocci
mips        randconfig-r2310-20261223    clang-20   sparse
nios2                       defconfig    gcc-16.2.0
nios2        randconfig-2000-20261223    gcc-11.5.0
nios2        randconfig-2001-20261223    gcc-11.5.0
nios2        randconfig-2002-20261223    gcc-9.5.0
nios2        randconfig-2003-20261223    gcc-9.5.0
nios2        randconfig-2200-20261223    gcc-9.5.0  smatch
nios2       randconfig-r2101-20261223    gcc-12.5.0 cocci
nios2       randconfig-r2308-20261223    gcc-8.5.0  sparse
nios2       randconfig-r2311-20261223    gcc-9.5.0  sparse
openrisc                    defconfig    gcc-16.2.0
openrisc            or1ksim_defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261223    gcc-15.3.0
openrisc     randconfig-2001-20261223    gcc-15.3.0
openrisc     randconfig-2002-20261223    gcc-15.3.0
openrisc     randconfig-2200-20261223    gcc-16.2.0 smatch
openrisc    randconfig-r2106-20261223    gcc-15.3.0 cocci
openrisc    randconfig-r2302-20261223    gcc-16.2.0 sparse
parisc                   allmodconfig    gcc-16.2.0
parisc                   allyesconfig    clang-24
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261223    gcc-11.5.0
parisc       randconfig-2001-20261223    gcc-11.5.0
parisc       randconfig-2002-20261223    clang-17
parisc       randconfig-2003-20261223    clang-17
parisc       randconfig-2200-20261223    gcc-11.5.0 smatch
parisc64                    defconfig    gcc-16.2.0
powerpc                  allmodconfig    gcc-16.2.0
powerpc           bluestone_defconfig    gcc-16.2.0
powerpc                icon_defconfig    gcc-16.2.0
powerpc           microwatt_defconfig    gcc-16.2.0
powerpc             powernv_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261223    gcc-8.5.0
powerpc      randconfig-2001-20261223    gcc-8.5.0
powerpc      randconfig-2002-20261223    gcc-8.5.0
powerpc      randconfig-2003-20261223    clang-17
powerpc      randconfig-2004-20261223    clang-17
powerpc      randconfig-2200-20261223    gcc-8.5.0  smatch
powerpc     randconfig-r2100-20261223    clang-24   cocci
powerpc     randconfig-r2101-20261223    clang-17   cocci
powerpc     randconfig-r2108-20261223    gcc-12.5.0 cocci
powerpc     randconfig-r2111-20261223    gcc-12.5.0 cocci
powerpc     randconfig-r2311-20261223    clang-24   sparse
powerpc     randconfig-r2311-20261223    gcc-8.5.0  sparse
powerpc             skiroot_defconfig    gcc-16.2.0
powerpc            socrates_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261223    gcc-8.5.0
powerpc64    randconfig-2001-20261223    gcc-8.5.0
powerpc64    randconfig-2002-20261223    gcc-8.5.0
powerpc64    randconfig-2003-20261223    clang-17
powerpc64    randconfig-2004-20261223    clang-17
powerpc64   randconfig-r2100-20261223    gcc-12.5.0 cocci
riscv                    allmodconfig    clang-24
riscv                    allyesconfig    clang-24
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261223    gcc-8.5.0
riscv        randconfig-2001-20261223    gcc-8.5.0
riscv        randconfig-2002-20261223    gcc-8.5.0
riscv        randconfig-2003-20261223    gcc-8.5.0
riscv        randconfig-2004-20261223    gcc-8.5.0
riscv        randconfig-2005-20261223    gcc-8.5.0
riscv        randconfig-2006-20261223    gcc-13.5.0
riscv        randconfig-2007-20261223    gcc-13.5.0
riscv        randconfig-2200-20261223    clang-24   smatch
riscv       randconfig-r2107-20261223    gcc-12.5.0 cocci
riscv       randconfig-r2310-20261223    gcc-8.5.0  sparse
s390                     allmodconfig    clang-24
s390                     allyesconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261223    clang-24
s390         randconfig-2001-20261223    clang-24
s390         randconfig-2002-20261223    clang-24
s390         randconfig-2003-20261223    clang-24
s390         randconfig-2004-20261223    clang-24
s390         randconfig-2005-20261223    clang-24
s390         randconfig-2006-20261223    gcc-13.5.0
s390         randconfig-2007-20261223    gcc-13.5.0
s390         randconfig-2200-20261223    clang-23   smatch
s390        randconfig-r2105-20261223    clang-17   cocci
s390        randconfig-r2111-20261223    gcc-15.3.0 cocci
s390        randconfig-r2309-20261223    gcc-8.5.0  sparse
sh                       allyesconfig    clang-24
sh                          defconfig    clang-24
sh           randconfig-2000-20261223    gcc-13.5.0
sh           randconfig-2001-20261223    gcc-13.5.0
sh           randconfig-2002-20261223    gcc-13.5.0
sh           randconfig-2003-20261223    gcc-13.5.0
sh           randconfig-2004-20261223    gcc-13.5.0
sh           randconfig-2005-20261223    gcc-13.5.0
sh           randconfig-2006-20261223    gcc-13.5.0
sh           randconfig-2007-20261223    gcc-13.5.0
sh           randconfig-2200-20261223    gcc-16.2.0 smatch
sh          randconfig-r2110-20261223    gcc-12.5.0 cocci
sh          randconfig-r2300-20261223    clang-24   sparse
sh          randconfig-r2306-20261223    clang-20   sparse
sh                   se7721_defconfig    gcc-16.2.0
sh                  urquell_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261223    clang-17
sparc        randconfig-2001-20261223    clang-17
sparc        randconfig-2002-20261223    gcc-15.3.0
sparc        randconfig-2003-20261223    gcc-15.3.0
sparc        randconfig-2200-20261223    gcc-16.2.0 smatch
sparc       randconfig-r2306-20261223    gcc-16.2.0 sparse
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261223    clang-17
sparc64      randconfig-2001-20261223    clang-17
sparc64      randconfig-2002-20261223    gcc-15.3.0
sparc64      randconfig-2003-20261223    gcc-15.3.0
sparc64      randconfig-2200-20261223    clang-24   smatch
sparc64     randconfig-r2105-20261223    gcc-12.5.0 cocci
sparc64     randconfig-r2306-20261223    gcc-8.5.0  sparse
sparc64     randconfig-r2307-20261223    clang-20   sparse
sparc64     randconfig-r2310-20261223    clang-20   sparse
um                          defconfig    clang-24
um                     i386_defconfig    clang-24
um           randconfig-2000-20261223    clang-17
um           randconfig-2001-20261223    clang-17
um           randconfig-2002-20261223    gcc-15.3.0
um           randconfig-2003-20261223    gcc-15.3.0
um           randconfig-2200-20261223    clang-24   smatch
um          randconfig-r2103-20261223    clang-24   cocci
um          randconfig-r2303-20261223    clang-24   sparse
um                   x86_64_defconfig    clang-24
x86_64                      defconfig    clang-24
x86_64                          kexec    gcc-14
x86_64       randconfig-2000-20261223    clang-23
x86_64       randconfig-2001-20261223    clang-23
x86_64       randconfig-2002-20261223    clang-23
x86_64       randconfig-2003-20261223    clang-23
x86_64       randconfig-2004-20261223    clang-23
x86_64       randconfig-2005-20261223    clang-23
x86_64       randconfig-2006-20261223    gcc-14
x86_64       randconfig-2007-20261223    gcc-14
x86_64       randconfig-2008-20261223    gcc-14
x86_64       randconfig-2009-20261223    gcc-14
x86_64       randconfig-2010-20261223    gcc-14
x86_64       randconfig-2011-20261223    gcc-14
x86_64       randconfig-2100-20261223    clang-23   cocci
x86_64       randconfig-2101-20261223    gcc-14     cocci
x86_64       randconfig-2102-20261223    clang-23   cocci
x86_64       randconfig-2103-20261223    clang-23   cocci
x86_64       randconfig-2104-20261223    gcc-14     cocci
x86_64       randconfig-2105-20261223    gcc-14     cocci
x86_64       randconfig-2200-20261223    gcc-14     smatch
x86_64       randconfig-2300-20261223    gcc-14     sparse
x86_64       randconfig-2301-20261223    gcc-14     sparse
x86_64       randconfig-2302-20261223    gcc-14     sparse
x86_64      randconfig-r2102-20261223    clang-17   cocci
x86_64      randconfig-r2102-20261223    clang-24   cocci
x86_64      randconfig-r2102-20261223    gcc-12.5.0 cocci
x86_64      randconfig-r2306-20261223    clang-24   sparse
x86_64      randconfig-r2308-20261223    gcc-14     sparse
x86_64                   rhel-9.4-bpf    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
x86_64                       rhel-9.9    gcc-14
x86_64                   rhel-9.9-bpf    clang-23
x86_64                  rhel-9.9-func    gcc-14
x86_64            rhel-9.9-kselftests    gcc-14
x86_64                 rhel-9.9-kunit    clang-23
x86_64                   rhel-9.9-ltp    clang-23
x86_64                  rhel-9.9-rust    clang-23
xtensa        generic_kc705_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261223    gcc-11.5.0
xtensa       randconfig-2001-20261223    gcc-11.5.0
xtensa       randconfig-2002-20261223    gcc-15.3.0
xtensa       randconfig-2003-20261223    gcc-15.3.0
xtensa       randconfig-2200-20261223    gcc-15.3.0 smatch
xtensa      randconfig-r2104-20261223    gcc-12.5.0 cocci
xtensa      randconfig-r2303-20261223    gcc-16.2.0 sparse
xtensa      randconfig-r2305-20261223    gcc-16.2.0 sparse
xtensa                 virt_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
