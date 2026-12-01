Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796083926;
	b=aoBXIunv2PGcsG/X0QutMWjYardR75KRMkqAy0kbvg2aiQx51PSbnPn2wDHDz2CQvytz
	 ZBPrwgKmpd7qwNUQZlZ76Ev+am+Aak/5Pg5Q+IaFcjXXE1CbAxoWu1Ta9i1rWGhXAJbB9
	 E5/9yg0eerCtoUvkLa/EUUqiqrA2qiEGnv77z9IhEV5y2IqflIxsR+MVSyASbiJTDP8aa
	 4JnSH4kOMBM3QXUzIke9RDpHLqBTd2bN6pcQSNKMm3vecsG0p6Vq8c11OXoWugv8dYloC
	 J4bxSUvYkmcxPrArXW8YK0UUVuqiUbJIgYE3GNxEyfSZ0IpWdaSBIBBXMVN6BhC/BOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083926;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=i1/LD1js4rWn8ixhYztEkKfoE6FK0KKV/hpLipAduHU=;
	b=P5AlbOpavzzmS90EPpzIQgL0ucpOyw8MUR85wep04E2wreVxCoITT/zkYuwb10ZpS+Py
	 55GKQ+EpuCe3lQIg+CXNAWErdUzAFnyN5ZhWaRS6iH/ld485Ne4v8Q/RLkVYF0MISGzxQ
	 f5+xUZh3S5biPI1i/mBWzkyEkyOrdebNRnBrzwDnBoGUfomO9c6UuXSTAhylkT3Z9AfXY
	 9wzP3YgDLleU5DUt0eEuJg8PRfDNjrsGVZpiauaSfFxaE9v1nHevPodgsypY669j7wOre
	 cVL++p0MC1MnnEQmc8zOmMNbb8mBlfzwN+9WeNWIW1HqmBJoLp/qFw4fw5gkCKxvoxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JoIZIFhY;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE7B606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 00:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EE7B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JoIZIFhY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796083926; x=1827619926;
  h=date:from:to:cc:subject:message-id;
  bh=i1/LD1js4rWn8ixhYztEkKfoE6FK0KKV/hpLipAduHU=;
  b=JoIZIFhYVSfe72JT3m+6APdIUqdmsCZxsUopOarcMXJsonutnLL9MRTu
   zNxEQps/TeqfZCFupqSvoetW7tPR7Oe8b7NHqhSMtH6hBWTTF3m0bpjJF
   wzX1XLLAgfyd2lZyOsa+zo/i4hWl7Q5XPTSQZBUO3XDaKQE2V9qkt/nwz
   ZHRdJXHPp7PMAo9AcPtzaGLcb3s5hPUxKLkx4MgtK5Ex1YCcKw+jfMGJe
   eo6pbDnW3BPFnuJLJBry55fkxiEKiWdikxcHfeffJJlyCgUvOmN7QZVO8
   VkVmpB2CbE1CC6SgXHtqYaWPpP1jkGsfSDS1ir4VrqJ5LtpI0PZpWPSay
   g==;
X-CSE-ConnectionGUID: K00p4eSMQ7iZOq1VkOeDRA==
X-CSE-MsgGUID: beWKZiDxT2iBap4cpFxtAA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4939014"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4939014"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 16:12:05 -0800
X-CSE-ConnectionGUID: mPn4/LQtTWeUWuJNNITkMQ==
X-CSE-MsgGUID: zyZsFt5LSyyIg4xz/AxQOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13309614"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa002.fm.intel.com with ESMTP; 30 Nov 2026 16:12:03 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYBTV-00000001boN-0Yeq;
	Tue, 01 Dec 2026 00:12:01 +0000
Date: Tue, 01 Dec 2026 08:11:50 +0800
From: kernel test robot <lkp@intel.com>
To: "x86-ml" <x86@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [tip:master] BUILD SUCCESS
 d2e6979c87c3acfa37e09c4c969c107db74a785e
Message-ID: <20261201081150.krJwk6xr-lkp@intel.com>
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
branch HEAD: d2e6979c87c3acfa37e09c4c969c107db74a785e  Merge branch into tip/master: 'x86/sev'

elapsed time: 789m

configs tested: 278
configs skipped: 0

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                 randconfig-2000-20261130    gcc-8.5.0
alpha                 randconfig-2001-20261130    gcc-8.5.0
alpha                 randconfig-2200-20261130    gcc-14.4.0 smatch
alpha                randconfig-r2104-20261130    gcc-8.5.0  cocci
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                   randconfig-1000-20261201    clang-24
arc                   randconfig-1001-20261201    clang-24
arc                   randconfig-2000-20261130    gcc-8.5.0
arc                   randconfig-2001-20261130    gcc-8.5.0
arc                   randconfig-2002-20261130    gcc-8.5.0
arc                   randconfig-2003-20261130    gcc-8.5.0
arc                   randconfig-2004-20261130    gcc-8.5.0
arc                   randconfig-2005-20261130    gcc-8.5.0
arc                   randconfig-2200-20261130    gcc-14.4.0 smatch
arc                  randconfig-r2111-20261130    gcc-14.4.0 cocci
arc                  randconfig-r2307-20261130    gcc-15.3.0 sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                   randconfig-1000-20261201    clang-24
arm                   randconfig-1001-20261201    clang-24
arm                   randconfig-1002-20261201    clang-24
arm                   randconfig-1003-20261201    clang-24
arm                   randconfig-2000-20261130    gcc-8.5.0
arm                   randconfig-2001-20261130    gcc-8.5.0
arm                   randconfig-2002-20261130    gcc-8.5.0
arm                   randconfig-2200-20261130    gcc-8.5.0  smatch
arm                  randconfig-r2111-20261130    clang-22   cocci
arm                  randconfig-r2306-20261130    gcc-11.5.0 sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                 randconfig-1000-20261201    gcc-16.2.0
arm64                 randconfig-1001-20261201    gcc-16.2.0
arm64                 randconfig-1002-20261201    gcc-16.2.0
arm64                 randconfig-1003-20261201    gcc-16.2.0
arm64                 randconfig-2000-20261130    gcc-8.5.0
arm64                 randconfig-2001-20261130    gcc-8.5.0
arm64                 randconfig-2002-20261130    gcc-8.5.0
arm64                 randconfig-2200-20261130    gcc-13.5.0 smatch
arm64                randconfig-r2110-20261130    gcc-14.4.0 cocci
arm64                randconfig-r2310-20261130    gcc-11.5.0 sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                  randconfig-1000-20261201    gcc-16.2.0
csky                  randconfig-1001-20261201    gcc-16.2.0
csky                  randconfig-2000-20261130    gcc-8.5.0
csky                  randconfig-2001-20261130    gcc-8.5.0
csky                  randconfig-2200-20261130    gcc-16.2.0 smatch
csky                 randconfig-r2103-20261130    gcc-8.5.0  cocci
csky                 randconfig-r2108-20261130    gcc-14.4.0 cocci
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon               randconfig-1000-20261201    gcc-9.5.0
hexagon               randconfig-1001-20261201    gcc-9.5.0
hexagon               randconfig-2000-20261130    gcc-8.5.0
hexagon               randconfig-2001-20261130    gcc-8.5.0
hexagon               randconfig-2200-20261130    clang-19   smatch
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386                  randconfig-1000-20261201    clang-22
i386                  randconfig-1001-20261201    clang-22
i386                  randconfig-1002-20261201    clang-22
i386                  randconfig-1003-20261201    clang-22
i386                  randconfig-1004-20261201    clang-22
i386                  randconfig-1005-20261201    clang-22
i386                  randconfig-1006-20261201    clang-22
i386                  randconfig-2000-20261130    gcc-14
i386                  randconfig-2001-20261130    gcc-14
i386                  randconfig-2002-20261130    gcc-14
i386                  randconfig-2003-20261130    gcc-14
i386                  randconfig-2004-20261130    gcc-14
i386                  randconfig-2005-20261130    gcc-14
i386                  randconfig-2100-20261130    clang-22   cocci
i386                  randconfig-2101-20261130    clang-22   cocci
i386                  randconfig-2102-20261130    clang-22   cocci
i386                  randconfig-2103-20261130    clang-22   cocci
i386                  randconfig-2104-20261130    clang-22   cocci
i386                  randconfig-2105-20261130    clang-22   cocci
i386                  randconfig-2200-20261130    gcc-14     smatch
i386                  randconfig-2300-20261130    clang-22   sparse
i386                  randconfig-2301-20261130    clang-22   sparse
i386                  randconfig-2302-20261130    clang-22   sparse
i386                 randconfig-r2110-20261130    clang-22   cocci
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch             randconfig-1000-20261201    gcc-9.5.0
loongarch             randconfig-1001-20261201    gcc-9.5.0
loongarch             randconfig-2000-20261130    gcc-10.5.0
loongarch             randconfig-2001-20261130    gcc-10.5.0
loongarch             randconfig-2200-20261130    gcc-16.2.0 smatch
loongarch            randconfig-r2106-20261130    gcc-14.4.0 cocci
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                  randconfig-2000-20261130    gcc-8.5.0
m68k                  randconfig-2001-20261130    gcc-8.5.0
m68k                  randconfig-2200-20261130    gcc-11.5.0 smatch
m68k                 randconfig-r2109-20261130    gcc-14.4.0 cocci
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze            randconfig-2000-20261130    gcc-8.5.0
microblaze            randconfig-2001-20261130    gcc-8.5.0
microblaze            randconfig-2200-20261130    gcc-14.4.0 smatch
microblaze           randconfig-r2104-20261130    gcc-11.5.0 cocci
microblaze           randconfig-r2308-20261130    gcc-15.3.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                  randconfig-2000-20261130    gcc-16.2.0
mips                  randconfig-2001-20261130    gcc-16.2.0
mips                  randconfig-2002-20261130    gcc-16.2.0
mips                  randconfig-2200-20261130    clang-20   smatch
mips                 randconfig-r2101-20261130    gcc-8.5.0  cocci
mips                 randconfig-r2105-20261130    gcc-8.5.0  cocci
mips                 randconfig-r2308-20261130    gcc-11.5.0 sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                 randconfig-1000-20261201    gcc-9.5.0
nios2                 randconfig-1001-20261201    gcc-9.5.0
nios2                 randconfig-2000-20261130    gcc-10.5.0
nios2                 randconfig-2001-20261130    gcc-10.5.0
nios2                 randconfig-2200-20261130    gcc-11.5.0 smatch
nios2                randconfig-r2106-20261130    clang-22   cocci
nios2                randconfig-r2300-20261130    gcc-14     sparse
nios2                randconfig-r2311-20261130    gcc-15.3.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc              randconfig-2000-20261130    gcc-16.2.0
openrisc              randconfig-2001-20261130    gcc-16.2.0
openrisc              randconfig-2002-20261130    gcc-16.2.0
openrisc              randconfig-2200-20261130    gcc-16.2.0 smatch
openrisc             randconfig-r2107-20261130    clang-22   cocci
openrisc             randconfig-r2305-20261130    gcc-14     sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                randconfig-1000-20261201    gcc-12.5.0
parisc                randconfig-1001-20261201    gcc-12.5.0
parisc                randconfig-2000-20261130    gcc-10.5.0
parisc                randconfig-2001-20261130    gcc-10.5.0
parisc               randconfig-r2102-20261130    gcc-8.5.0  cocci
parisc               randconfig-r2108-20261130    clang-22   cocci
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc               randconfig-1000-20261201    gcc-12.5.0
powerpc               randconfig-1001-20261201    gcc-12.5.0
powerpc               randconfig-2000-20261130    gcc-11.5.0
powerpc               randconfig-2001-20261130    gcc-11.5.0
powerpc               randconfig-2002-20261130    gcc-11.5.0
powerpc               randconfig-2200-20261130    clang-24   smatch
powerpc64             randconfig-1000-20261201    gcc-12.5.0
powerpc64             randconfig-1001-20261201    gcc-12.5.0
powerpc64             randconfig-2000-20261130    gcc-11.5.0
powerpc64             randconfig-2001-20261130    gcc-11.5.0
powerpc64             randconfig-2002-20261130    gcc-11.5.0
powerpc64             randconfig-2200-20261130    gcc-10.5.0 smatch
powerpc64            randconfig-r2100-20261130    gcc-11.5.0 cocci
powerpc64            randconfig-r2103-20261130    gcc-11.5.0 cocci
powerpc64            randconfig-r2109-20261130    clang-22   cocci
powerpc64            randconfig-r2302-20261130    gcc-14     sparse
powerpc64            randconfig-r2310-20261130    gcc-15.3.0 sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                 randconfig-2000-20261130    gcc-15.3.0
riscv                 randconfig-2001-20261130    gcc-15.3.0
riscv                 randconfig-2002-20261130    gcc-15.3.0
riscv                 randconfig-2003-20261130    gcc-15.3.0
riscv                 randconfig-2004-20261130    gcc-15.3.0
riscv                 randconfig-2005-20261130    gcc-15.3.0
riscv                 randconfig-2200-20261130    gcc-8.5.0  smatch
riscv                randconfig-r2306-20261130    gcc-15.3.0 sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                  randconfig-2000-20261130    gcc-8.5.0
s390                  randconfig-2001-20261130    gcc-8.5.0
s390                  randconfig-2002-20261130    gcc-8.5.0
s390                  randconfig-2003-20261130    gcc-8.5.0
s390                  randconfig-2004-20261130    gcc-8.5.0
s390                  randconfig-2005-20261130    gcc-8.5.0
s390                  randconfig-2200-20261130    gcc-11.5.0 smatch
s390                 randconfig-r2100-20261130    gcc-8.5.0  cocci
s390                 randconfig-r2107-20261130    gcc-14.4.0 cocci
s390                 randconfig-r2309-20261130    gcc-15.3.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                    randconfig-2000-20261130    gcc-16.2.0
sh                    randconfig-2001-20261130    gcc-16.2.0
sh                    randconfig-2002-20261130    gcc-16.2.0
sh                    randconfig-2003-20261130    gcc-16.2.0
sh                    randconfig-2004-20261130    gcc-16.2.0
sh                    randconfig-2005-20261130    gcc-16.2.0
sh                    randconfig-2200-20261130    gcc-16.2.0 smatch
sh                   randconfig-r2301-20261130    gcc-14     sparse
sh                   randconfig-r2307-20261130    gcc-11.5.0 sparse
sparc                              allnoconfig    clang-24
sparc                 randconfig-1000-20261201    gcc-14
sparc                 randconfig-1001-20261201    gcc-14
sparc                 randconfig-2000-20261130    clang-22
sparc                 randconfig-2001-20261130    clang-22
sparc                 randconfig-2200-20261130    gcc-14.4.0 smatch
sparc64                           allmodconfig    clang-20
sparc64               randconfig-1000-20261201    gcc-14
sparc64               randconfig-1001-20261201    gcc-14
sparc64               randconfig-2000-20261130    clang-22
sparc64               randconfig-2001-20261130    clang-22
sparc64               randconfig-2200-20261130    clang-24   smatch
sparc64              randconfig-r2105-20261130    gcc-11.5.0 cocci
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                    randconfig-1000-20261201    gcc-14
um                    randconfig-1001-20261201    gcc-14
um                    randconfig-2000-20261130    clang-22
um                    randconfig-2001-20261130    clang-22
um                    randconfig-2200-20261130    clang-17   smatch
um                   randconfig-r2101-20261130    gcc-11.5.0 cocci
um                   randconfig-r2304-20261130    gcc-14     sparse
um                   randconfig-r2311-20261130    gcc-11.5.0 sparse
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261201    clang-22
x86_64      buildonly-randconfig-1001-20261201    clang-22
x86_64      buildonly-randconfig-1002-20261201    clang-22
x86_64      buildonly-randconfig-1003-20261201    clang-22
x86_64      buildonly-randconfig-1004-20261201    clang-22
x86_64      buildonly-randconfig-1005-20261201    clang-22
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261201    clang-22
x86_64                randconfig-1001-20261201    clang-22
x86_64                randconfig-1002-20261201    clang-22
x86_64                randconfig-1003-20261201    clang-22
x86_64                randconfig-1004-20261201    clang-22
x86_64                randconfig-1005-20261201    clang-22
x86_64                randconfig-2000-20261130    gcc-14
x86_64                randconfig-2001-20261130    gcc-14
x86_64                randconfig-2002-20261130    gcc-14
x86_64                randconfig-2003-20261130    gcc-14
x86_64                randconfig-2004-20261130    gcc-14
x86_64                randconfig-2005-20261130    gcc-14
x86_64                randconfig-2100-20261130    clang-22   cocci
x86_64                randconfig-2101-20261130    clang-22   cocci
x86_64                randconfig-2102-20261130    clang-22   cocci
x86_64                randconfig-2103-20261130    clang-22   cocci
x86_64                randconfig-2104-20261130    clang-22   cocci
x86_64                randconfig-2105-20261130    clang-22   cocci
x86_64                randconfig-2200-20261130    gcc-14     smatch
x86_64                randconfig-2300-20261130    clang-22   sparse
x86_64                randconfig-2301-20261130    clang-22   sparse
x86_64                randconfig-2302-20261130    clang-22   sparse
x86_64               randconfig-r2303-20261130    gcc-14     sparse
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-1000-20261201    gcc-14
xtensa                randconfig-1001-20261201    gcc-14
xtensa                randconfig-2000-20261130    gcc-8.5.0
xtensa                randconfig-2001-20261130    gcc-8.5.0
xtensa                randconfig-2200-20261130    gcc-8.5.0  smatch
xtensa               randconfig-r2102-20261130    gcc-11.5.0 cocci
xtensa               randconfig-r2309-20261130    gcc-11.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
