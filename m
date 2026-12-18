Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797633173;
	b=N6UKj47GSaONwHXPxKMg6UlKww0stiXDRyw2WcpOnt6Xif37lMbA+LLSt4TU7s4V10R9
	 hMuSrpU+aBLaZwkRnNrsTSCc/ewYldAly44AeZfj5nTWpKRkfqUkJ2W2B2w37XzbQIgTY
	 f8owRQ1FS3/zkqxQVvapSev5z+BR9GYnkBPLmOJMZRE1FWoB8peOAt5ZXFz/+B1dbu8K8
	 2Vg455nsvhaTHt00/2fISMweUrjiGbZJlacN6otbIBZsqNihtWyJ6Ml0DnNe12pJLyBMv
	 zYPSO6G4bf8M6bxi8+vqWGRqcPdPSbnbXflUzucDidM6QQkuzGAyQxmjO24bS92gf+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633173;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=wL0EifmoP4bwrOANySK9uxCIKFyf7NYHsyoofvZNXoY=;
	b=IAhBQi8hzpWQSS4qRAKWKkEFbFCnGKfOww91F6a/y54xmtW0hKwESTRYCbMTLQniHhOB
	 dH8lZu0xMyvkPz/9lQZgxTjTCPdjd8v9n2vwuA+zu9CDMBa0tOcDg+RbOV01HByvK58xA
	 bdJ/qZxD4j/1sLWUdvzuUyXb93JW7OW63J0C08+1NpWkAY8XHK/8t/jLFkGdGcDMmVxKL
	 EuxrJMctjinxLjLE4NQP79FQLVF5Iy55GzVoobYdGbhu+chVUvftWTxPtGQxJay1Tu1B5
	 iKlcsDf9qbjtePilMAB1kgD9Vjp1HGZk3dOdfWdrXoVE7kx8olhsznxpUZVzaiyHVoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="J/duDAhJ";
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA748606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA748606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J/duDAhJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797633173; x=1829169173;
  h=date:from:to:cc:subject:message-id;
  bh=wL0EifmoP4bwrOANySK9uxCIKFyf7NYHsyoofvZNXoY=;
  b=J/duDAhJWoh1Vn6MVUBrELrBd9XenOPnI5vet/NOvfq7kNr+FZmhdhnm
   ClDF1C3qRg8EMM0Z3/fJcKGAGBBdg825679KefvJHSpq3F3kZ4RQ1s3q/
   E5kOWpGqyfd2Fr5ZscDe3px83mAfTSAll1fwAJrsAUko1wRGYNwT7uLhW
   DAlRAvgcYXKOALI+hxoUgA5NhwPmv7xAfbY/gbYjJCfvb5+tklj0YwWBf
   KrhKgT8vL5eF6mS5S/1zaCrEPAAcEuWV2TeW5xKba+9wDdhZEg2wUvW8y
   Q6GpuXoIWVbFyRYcma9PGdYeds28mBkHAI7LvzJfrDH8APKpnE9cLczKV
   g==;
X-CSE-ConnectionGUID: AeNIajLyRouhhujdQPyNDQ==
X-CSE-MsgGUID: j2nrSkF5QUaeVMXxys5OQg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6872083"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6872083"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:32:52 -0800
X-CSE-ConnectionGUID: QE0nXaO2SZCmKPdw5GL2iw==
X-CSE-MsgGUID: 7uJI3htbSLOpUIsvTM0UOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18033466"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 18 Dec 2026 14:32:51 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xegVM-00000000S2L-34Qq;
	Fri, 18 Dec 2026 22:32:48 +0000
Date: Sat, 19 Dec 2026 06:32:03 +0800
From: kernel test robot <lkp@intel.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [paulmck-rcu:dev.2026.12.11a] BUILD SUCCESS
 041b5f1806a331da9d8df8deeeac612c38ebcfd7
Message-ID: <20261219063203.wOeHlhCm-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/paulmck/linux-rcu.git dev.2026.12.11a
branch HEAD: 041b5f1806a331da9d8df8deeeac612c38ebcfd7  squash! EXP rcu: Allow kernels with PREEMPT_DYNAMIC and !PREEMPT_RCU

elapsed time: 1534m

configs tested: 387
configs skipped: 6

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261218    gcc-16.2.0
alpha        randconfig-2001-20261218    gcc-16.2.0
alpha        randconfig-2200-20261218    gcc-12.5.0 smatch
alpha       randconfig-r2102-20261218    clang-17   cocci
alpha       randconfig-r2104-20261218    gcc-14     cocci
alpha       randconfig-r2107-20261218    clang-24   cocci
alpha       randconfig-r2107-20261218    gcc-13     cocci
alpha       randconfig-r2109-20261218    clang-24   cocci
alpha       randconfig-r2308-20261218    gcc-13.5.0 sparse
arc              axs103_smp_defconfig    gcc-16.2.0
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261218    gcc-8.5.0
arc          randconfig-2001-20261218    gcc-8.5.0
arc          randconfig-2002-20261218    gcc-8.5.0
arc          randconfig-2003-20261218    gcc-8.5.0
arc          randconfig-2004-20261218    gcc-8.5.0
arc          randconfig-2005-20261218    gcc-8.5.0
arc          randconfig-2006-20261218    clang-24
arc          randconfig-2007-20261218    clang-24
arc          randconfig-2200-20261218    gcc-12.5.0 smatch
arc         randconfig-r2103-20261218    clang-18   cocci
arc         randconfig-r2104-20261218    clang-17   cocci
arc         randconfig-r2107-20261218    gcc-11.5.0 cocci
arc         randconfig-r2308-20261218    gcc-11.5.0 sparse
arm               aspeed_g4_defconfig    clang-17
arm               aspeed_g5_defconfig    clang-17
arm                         defconfig    gcc-16.2.0
arm                keystone_defconfig    clang-17
arm                 lpc18xx_defconfig    gcc-16.2.0
arm                 orion5x_defconfig    gcc-16.2.0
arm          randconfig-2000-20261218    clang-18
arm          randconfig-2001-20261218    clang-18
arm          randconfig-2002-20261218    clang-18
arm          randconfig-2003-20261218    clang-24
arm          randconfig-2004-20261218    clang-24
arm          randconfig-2005-20261218    clang-24
arm          randconfig-2006-20261218    clang-24
arm          randconfig-2200-20261218    gcc-10.5.0 smatch
arm         randconfig-r2100-20261218    clang-24   cocci
arm         randconfig-r2106-20261218    clang-24   cocci
arm         randconfig-r2108-20261218    clang-24   cocci
arm         randconfig-r2109-20261218    gcc-11.5.0 cocci
arm         randconfig-r2305-20261218    gcc-13.5.0 sparse
arm         randconfig-r2307-20261218    clang-24   sparse
arm         randconfig-r2310-20261218    gcc-11.5.0 sparse
arm                 socfpga_defconfig    gcc-16.2.0
arm                   u8500_defconfig    clang-17
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261218    clang-18
arm64        randconfig-2001-20261218    clang-18
arm64        randconfig-2002-20261218    clang-18
arm64        randconfig-2003-20261218    gcc-16.2.0
arm64        randconfig-2004-20261218    gcc-16.2.0
arm64        randconfig-2005-20261218    gcc-16.2.0
arm64        randconfig-2006-20261218    gcc-16.2.0
arm64        randconfig-2200-20261218    gcc-11.5.0 smatch
arm64       randconfig-r2106-20261218    clang-24   cocci
arm64       randconfig-r2108-20261218    clang-24   cocci
arm64       randconfig-r2109-20261218    gcc-8.5.0  cocci
arm64       randconfig-r2111-20261218    gcc-8.5.0  cocci
arm64       randconfig-r2300-20261218    gcc-13.5.0 sparse
arm64       randconfig-r2303-20261218    gcc-13.5.0 sparse
arm64       randconfig-r2307-20261218    gcc-13.5.0 sparse
arm64       randconfig-r2308-20261218    gcc-13.5.0 sparse
arm64       randconfig-r2309-20261218    gcc-11.5.0 sparse
arm64       randconfig-r2311-20261218    clang-24   sparse
csky                        defconfig    clang-24
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261218    gcc-16.2.0
csky         randconfig-2001-20261218    gcc-16.2.0
csky         randconfig-2002-20261218    gcc-16.2.0
csky         randconfig-2003-20261218    gcc-16.2.0
csky         randconfig-2200-20261218    gcc-16.2.0 smatch
csky        randconfig-r2101-20261218    gcc-14     cocci
csky        randconfig-r2103-20261218    clang-24   cocci
csky        randconfig-r2109-20261218    clang-24   cocci
csky        randconfig-r2304-20261218    gcc-13.5.0 sparse
csky        randconfig-r2306-20261218    gcc-16.2.0 sparse
csky        randconfig-r2307-20261218    gcc-11.5.0 sparse
hexagon                  alldefconfig    clang-17
hexagon                  alldefconfig    gcc-16.2.0
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261218    gcc-16.2.0
hexagon      randconfig-2001-20261218    gcc-16.2.0
hexagon      randconfig-2002-20261218    clang-24
hexagon      randconfig-2003-20261218    clang-24
hexagon      randconfig-2200-20261218    clang-24   smatch
hexagon     randconfig-r2101-20261218    clang-17   cocci
hexagon     randconfig-r2104-20261218    clang-18   cocci
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261218    clang-23
i386         randconfig-2001-20261218    clang-23
i386         randconfig-2002-20261218    clang-23
i386         randconfig-2003-20261218    clang-23
i386         randconfig-2004-20261218    clang-23
i386         randconfig-2005-20261218    clang-23
i386         randconfig-2006-20261218    gcc-14
i386         randconfig-2007-20261218    gcc-14
i386         randconfig-2008-20261218    gcc-14
i386         randconfig-2009-20261218    gcc-14
i386         randconfig-2010-20261218    gcc-14
i386         randconfig-2011-20261218    gcc-14
i386         randconfig-2012-20261218    gcc-14
i386         randconfig-2100-20261218    clang-23   cocci
i386         randconfig-2101-20261218    clang-23   cocci
i386         randconfig-2102-20261218    clang-23   cocci
i386         randconfig-2103-20261218    clang-23   cocci
i386         randconfig-2104-20261218    clang-23   cocci
i386         randconfig-2105-20261218    clang-23   cocci
i386         randconfig-2200-20261218    gcc-14     smatch
i386         randconfig-2300-20261218    clang-23   sparse
i386         randconfig-2301-20261218    clang-23   sparse
i386         randconfig-2302-20261218    clang-23   sparse
i386        randconfig-r2106-20261218    gcc-11.5.0 cocci
i386        randconfig-r2106-20261218    gcc-8.5.0  cocci
i386        randconfig-r2110-20261218    clang-24   cocci
i386        randconfig-r2111-20261218    clang-24   cocci
i386        randconfig-r2302-20261218    gcc-14     sparse
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261218    gcc-12.5.0
loongarch    randconfig-2001-20261218    gcc-12.5.0
loongarch    randconfig-2002-20261218    clang-24
loongarch    randconfig-2003-20261218    clang-24
loongarch    randconfig-2200-20261218    gcc-16.2.0 smatch
loongarch   randconfig-r2104-20261218    clang-24   cocci
loongarch   randconfig-r2107-20261218    gcc-8.5.0  cocci
loongarch   randconfig-r2108-20261218    gcc-11.5.0 cocci
loongarch   randconfig-r2301-20261218    gcc-13.5.0 sparse
loongarch   randconfig-r2309-20261218    gcc-13.5.0 sparse
m68k                 amcore_defconfig    gcc-16.2.0
m68k                        defconfig    clang-22
m68k                m5407c3_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261218    gcc-16.2.0
m68k         randconfig-2001-20261218    gcc-16.2.0
m68k         randconfig-2200-20261218    gcc-13.5.0 smatch
m68k        randconfig-r2101-20261218    clang-18   cocci
m68k        randconfig-r2102-20261218    gcc-14     cocci
m68k        randconfig-r2108-20261218    gcc-13     cocci
m68k        randconfig-r2111-20261218    clang-24   cocci
m68k        randconfig-r2303-20261218    gcc-14     sparse
m68k        randconfig-r2306-20261218    clang-24   sparse
m68k        randconfig-r2309-20261218    gcc-16.2.0 sparse
m68k        randconfig-r2311-20261218    gcc-11.5.0 sparse
m68k                   sun3_defconfig    clang-24
microblaze                  defconfig    clang-22
microblaze   randconfig-2000-20261218    gcc-16.2.0
microblaze   randconfig-2001-20261218    gcc-16.2.0
microblaze  randconfig-r2100-20261218    clang-17   cocci
microblaze  randconfig-r2108-20261218    gcc-8.5.0  cocci
microblaze  randconfig-r2303-20261218    gcc-10.5.0 sparse
microblaze  randconfig-r2310-20261218    gcc-13.5.0 sparse
microblaze  randconfig-r2311-20261218    gcc-16.2.0 sparse
mips          cavium_octeon_defconfig    gcc-16.2.0
mips             cu1830-neo_defconfig    clang-17
mips                  eyeq6_defconfig    clang-17
mips                   ip27_defconfig    gcc-16.2.0
mips                   ip32_defconfig    gcc-16.2.0
mips              loongson1_defconfig    clang-17
mips             loongson2k_defconfig    clang-17
mips                  malta_defconfig    clang-17
mips              maltaaprp_defconfig    clang-24
mips                maltaup_defconfig    gcc-16.2.0
mips         randconfig-2000-20261218    clang-24
mips         randconfig-2001-20261218    clang-24
mips         randconfig-2002-20261218    clang-24
mips         randconfig-2200-20261218    clang-21   smatch
mips        randconfig-r2103-20261218    clang-17   cocci
mips                  rm200_defconfig    clang-17
nios2                     allnoconfig    clang-19
nios2                       defconfig    clang-22
nios2        randconfig-2000-20261218    gcc-12.5.0
nios2        randconfig-2001-20261218    gcc-12.5.0
nios2        randconfig-2002-20261218    clang-24
nios2        randconfig-2003-20261218    clang-24
nios2        randconfig-2200-20261218    gcc-8.5.0  smatch
nios2       randconfig-r2101-20261218    gcc-11.5.0 cocci
nios2       randconfig-r2102-20261218    clang-24   cocci
nios2       randconfig-r2106-20261218    gcc-13     cocci
nios2       randconfig-r2110-20261218    gcc-11.5.0 cocci
nios2       randconfig-r2301-20261218    gcc-13.5.0 sparse
nios2       randconfig-r2302-20261218    gcc-13.5.0 sparse
nios2       randconfig-r2306-20261218    gcc-13.5.0 sparse
nios2       randconfig-r2307-20261218    gcc-13.5.0 sparse
nios2       randconfig-r2308-20261218    clang-24   sparse
openrisc                  allnoconfig    clang-19
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261218    clang-24
openrisc     randconfig-2001-20261218    clang-24
openrisc     randconfig-2002-20261218    clang-24
openrisc     randconfig-2200-20261218    gcc-12.5.0 smatch
openrisc    randconfig-r2101-20261218    clang-24   cocci
openrisc    randconfig-r2103-20261218    gcc-11.5.0 cocci
openrisc    randconfig-r2105-20261218    clang-18   cocci
openrisc    randconfig-r2105-20261218    gcc-11.5.0 cocci
openrisc    randconfig-r2110-20261218    clang-24   cocci
openrisc    randconfig-r2110-20261218    gcc-8.5.0  cocci
openrisc    randconfig-r2301-20261218    gcc-14     sparse
openrisc    randconfig-r2302-20261218    gcc-10.5.0 sparse
openrisc    randconfig-r2303-20261218    gcc-14     sparse
parisc                    allnoconfig    clang-19
parisc                      defconfig    gcc-16.2.0
parisc        generic-64bit_defconfig    gcc-16.2.0
parisc       randconfig-2000-20261218    gcc-12.5.0
parisc       randconfig-2001-20261218    gcc-12.5.0
parisc       randconfig-2002-20261218    clang-18
parisc       randconfig-2003-20261218    clang-18
parisc       randconfig-2200-20261218    gcc-8.5.0  smatch
parisc64                    defconfig    clang-22
powerpc                   allnoconfig    clang-19
powerpc              cm5200_defconfig    clang-17
powerpc              ep88xc_defconfig    gcc-16.2.0
powerpc                  g5_defconfig    gcc-16.2.0
powerpc             mpc512x_defconfig    clang-24
powerpc          mpc885_ads_defconfig    clang-17
powerpc      randconfig-2000-20261218    gcc-8.5.0
powerpc      randconfig-2001-20261218    gcc-8.5.0
powerpc      randconfig-2002-20261218    gcc-8.5.0
powerpc      randconfig-2003-20261218    clang-18
powerpc      randconfig-2004-20261218    clang-18
powerpc      randconfig-2200-20261218    clang-24   smatch
powerpc     randconfig-r2102-20261218    gcc-11.5.0 cocci
powerpc     randconfig-r2300-20261218    gcc-10.5.0 sparse
powerpc     randconfig-r2300-20261218    gcc-14     sparse
powerpc     randconfig-r2306-20261218    gcc-11.5.0 sparse
powerpc     randconfig-r2308-20261218    gcc-16.2.0 sparse
powerpc     randconfig-r2310-20261218    clang-24   sparse
powerpc             sequoia_defconfig    gcc-16.2.0
powerpc             taishan_defconfig    gcc-16.2.0
powerpc                warp_defconfig    clang-17
powerpc                warp_defconfig    clang-24
powerpc64    randconfig-2000-20261218    gcc-8.5.0
powerpc64    randconfig-2001-20261218    gcc-8.5.0
powerpc64    randconfig-2002-20261218    gcc-8.5.0
powerpc64    randconfig-2003-20261218    clang-18
powerpc64    randconfig-2004-20261218    clang-18
powerpc64    randconfig-2200-20261218    gcc-8.5.0  smatch
powerpc64   randconfig-r2100-20261218    clang-18   cocci
powerpc64   randconfig-r2102-20261218    clang-18   cocci
powerpc64   randconfig-r2109-20261218    gcc-13     cocci
powerpc64   randconfig-r2111-20261218    clang-24   cocci
powerpc64   randconfig-r2304-20261218    gcc-14     sparse
powerpc64   randconfig-r2305-20261218    gcc-13.5.0 sparse
powerpc64   randconfig-r2307-20261218    gcc-16.2.0 sparse
riscv                    alldefconfig    gcc-16.2.0
riscv                     allnoconfig    clang-19
riscv                       defconfig    clang-17
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261218    clang-17
riscv        randconfig-2001-20261218    clang-17
riscv        randconfig-2002-20261218    clang-17
riscv        randconfig-2003-20261218    clang-17
riscv        randconfig-2004-20261218    clang-17
riscv        randconfig-2005-20261218    clang-17
riscv        randconfig-2006-20261218    gcc-9.5.0
riscv        randconfig-2007-20261218    gcc-9.5.0
riscv        randconfig-2200-20261218    clang-17   smatch
riscv       randconfig-r2300-20261218    gcc-13.5.0 sparse
riscv       randconfig-r2301-20261218    gcc-10.5.0 sparse
riscv       randconfig-r2302-20261218    gcc-13.5.0 sparse
riscv       randconfig-r2310-20261218    gcc-13.5.0 sparse
s390                      allnoconfig    clang-19
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261218    clang-24
s390         randconfig-2001-20261218    clang-24
s390         randconfig-2002-20261218    clang-24
s390         randconfig-2003-20261218    clang-24
s390         randconfig-2004-20261218    clang-24
s390         randconfig-2005-20261218    clang-24
s390         randconfig-2006-20261218    gcc-9.5.0
s390         randconfig-2007-20261218    gcc-9.5.0
s390         randconfig-2200-20261218    clang-17   smatch
s390        randconfig-r2104-20261218    gcc-13.5.0 cocci
s390        randconfig-r2105-20261218    gcc-13.5.0 cocci
s390        randconfig-r2304-20261218    gcc-13.5.0 sparse
s390        randconfig-r2305-20261218    gcc-10.5.0 sparse
s390        randconfig-r2305-20261218    gcc-14     sparse
s390        randconfig-r2309-20261218    clang-24   sparse
sh                        allnoconfig    clang-19
sh                          defconfig    gcc-14
sh                     espt_defconfig    gcc-16.2.0
sh                  r7780mp_defconfig    clang-17
sh           randconfig-2000-20261218    gcc-10.5.0
sh           randconfig-2001-20261218    gcc-10.5.0
sh           randconfig-2002-20261218    gcc-10.5.0
sh           randconfig-2003-20261218    gcc-10.5.0
sh           randconfig-2004-20261218    gcc-10.5.0
sh           randconfig-2005-20261218    gcc-10.5.0
sh           randconfig-2006-20261218    gcc-9.5.0
sh           randconfig-2007-20261218    gcc-9.5.0
sh           randconfig-2200-20261218    gcc-16.2.0 smatch
sh          randconfig-r2105-20261218    clang-24   cocci
sh          randconfig-r2106-20261218    clang-24   cocci
sh          randconfig-r2111-20261218    gcc-13     cocci
sh          randconfig-r2311-20261218    gcc-13.5.0 sparse
sh                   se7206_defconfig    gcc-16.2.0
sh           secureedge5410_defconfig    gcc-16.2.0
sh                sh7763rdp_defconfig    clang-24
sparc                     allnoconfig    clang-19
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261218    clang-22
sparc        randconfig-2001-20261218    clang-22
sparc        randconfig-2002-20261218    clang-17
sparc        randconfig-2003-20261218    clang-17
sparc        randconfig-2200-20261218    gcc-8.5.0  smatch
sparc       randconfig-r2100-20261218    gcc-13.5.0 cocci
sparc       randconfig-r2101-20261218    gcc-13.5.0 cocci
sparc       randconfig-r2109-20261218    clang-24   cocci
sparc       randconfig-r2110-20261218    clang-24   cocci
sparc       randconfig-r2309-20261218    gcc-13.5.0 sparse
sparc               sparc64_defconfig    clang-24
sparc               sparc64_defconfig    gcc-16.2.0
sparc64                  alldefconfig    clang-24
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261218    clang-22
sparc64      randconfig-2001-20261218    clang-22
sparc64      randconfig-2002-20261218    clang-17
sparc64      randconfig-2003-20261218    clang-17
sparc64      randconfig-2200-20261218    gcc-8.5.0  smatch
sparc64     randconfig-r2310-20261218    gcc-16.2.0 sparse
um                        allnoconfig    clang-19
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261218    clang-22
um           randconfig-2001-20261218    clang-22
um           randconfig-2002-20261218    clang-17
um           randconfig-2003-20261218    clang-17
um           randconfig-2200-20261218    clang-17   smatch
um          randconfig-r2100-20261218    gcc-14     cocci
um          randconfig-r2102-20261218    gcc-13.5.0 cocci
um          randconfig-r2107-20261218    clang-24   cocci
um          randconfig-r2110-20261218    gcc-13     cocci
um          randconfig-r2111-20261218    gcc-11.5.0 cocci
um          randconfig-r2301-20261218    gcc-14     sparse
um          randconfig-r2304-20261218    gcc-10.5.0 sparse
um                   x86_64_defconfig    gcc-14
x86_64                    allnoconfig    clang-19
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261218    clang-23
x86_64       randconfig-2001-20261218    clang-23
x86_64       randconfig-2002-20261218    clang-23
x86_64       randconfig-2003-20261218    clang-23
x86_64       randconfig-2004-20261218    clang-23
x86_64       randconfig-2005-20261218    clang-23
x86_64       randconfig-2006-20261218    gcc-14
x86_64       randconfig-2007-20261218    gcc-14
x86_64       randconfig-2008-20261218    gcc-14
x86_64       randconfig-2009-20261218    gcc-14
x86_64       randconfig-2010-20261218    gcc-14
x86_64       randconfig-2011-20261218    gcc-14
x86_64       randconfig-2100-20261218    clang-23   cocci
x86_64       randconfig-2101-20261218    clang-23   cocci
x86_64       randconfig-2102-20261218    clang-23   cocci
x86_64       randconfig-2103-20261218    clang-23   cocci
x86_64       randconfig-2104-20261218    clang-23   cocci
x86_64       randconfig-2105-20261218    clang-23   cocci
x86_64       randconfig-2200-20261218    clang-23   smatch
x86_64       randconfig-2300-20261218    clang-23   sparse
x86_64       randconfig-2301-20261218    clang-23   sparse
x86_64       randconfig-2302-20261218    clang-23   sparse
x86_64      randconfig-r2100-20261218    gcc-11.5.0 cocci
x86_64      randconfig-r2103-20261218    gcc-14     cocci
x86_64      randconfig-r2105-20261218    clang-17   cocci
x86_64      randconfig-r2105-20261218    gcc-14     cocci
x86_64      randconfig-r2107-20261218    clang-24   cocci
x86_64      randconfig-r2300-20261218    gcc-14     sparse
x86_64      randconfig-r2302-20261218    gcc-14     sparse
x86_64      randconfig-r2304-20261218    gcc-14     sparse
x86_64      randconfig-r2305-20261218    gcc-14     sparse
x86_64      randconfig-r2306-20261218    gcc-13.5.0 sparse
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa                    allnoconfig    clang-19
xtensa                  iss_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261218    gcc-16.2.0
xtensa       randconfig-2001-20261218    gcc-16.2.0
xtensa       randconfig-2002-20261218    clang-17
xtensa       randconfig-2003-20261218    clang-17
xtensa       randconfig-2200-20261218    gcc-8.5.0  smatch
xtensa      randconfig-r2103-20261218    gcc-13.5.0 cocci
xtensa      randconfig-r2104-20261218    gcc-11.5.0 cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
