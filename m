Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606072;
	b=lBxQ525JaSD3MKXuugqzCdJW1Li0+aFZYaG99HGIvJbzJHfCOSkt0REPotpMTeav6aj7
	 FyJp6A6iuBMP7GucwhtjZSY0ZYUs7TgniAjrTQTH/yVyL2xLomE1HBofbc7ztfXghd/ti
	 7i40/D9GwURABUh8QjAbfZlGuV/afE2NR/ezeHN3q+9HrIcNVXoGN19GakhnkSv/XodC8
	 58CnssPi69uZ7QLJ25l3tFsQ/PjGhPdwvj8VSMrXL8XnX6itSiCzsLnzaNUilorjYhknD
	 sz8DXG+t2o4MHzq5uBvUNJzxKEVD/owLmk2WvSdmYMX4p8hAWELafr0hwgbo5Jf4oYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606072;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=6IcVH2IaDNLy7Do7fTMMNyscHiDgJg+QGX1Tg3Wj4zs=;
	b=NZ6xGBSGcScqX0YHNOAOfBcmRPp6T1hMvN4m+IceKGyshbMDuGLCxIQbkbOPEwcRjHaA
	 a1oyXNuWceC8C1BDHpoCzFVGVHny17cDvgZ/KFjNUT47mTGtvOqkglBHr9dpTCPrWbXYK
	 aH+Ahzo6pJEyvDUB1RbPC7Stzt2jV9HgpScy+0sOT1qexlEOlvlNlM44/kftbTEZxm/7z
	 gAkdU9//c2KMzQXr2g/LhVeyqU4mXb5gFWKEy2TabLDMA8sM+6IPab/rmeFLMhcl18YvM
	 D7RIMo3oW4nXmY9U7bx2UIym43XhB1NLRlp17h9FpJarH5csxuwZX8/XMQwSLdOoXQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KFEZ2s5S;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E8B0606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E8B0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KFEZ2s5S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796606071; x=1828142071;
  h=date:from:to:cc:subject:message-id;
  bh=qcpLnbaqbdE+ln+SQbwMRQpeaBOp9QQ8CijRtUhE4Vw=;
  b=KFEZ2s5SSaxwmeL/RfVtUFLi4VKtCzo/g8DMPkzZpLSd8+W9vqMSfiYK
   pti/n2RjOX6vcQjcOvlcLzOVHhGbZcTBrsw66WUTBKmmLwJT00PSeHCGN
   AeZO4XOjZHQcqZe0IQDnp+EiFddajS6irYJdfMapUazR6P5Y80u1WhNR3
   kFhcY0YrETULvILyFGOzEoq4q2UaC4Myf3+toBV+ghnf929IDhPR/x1oq
   ajNCSNZFDXaOoYjMIVfs9Wc3jBt1FUb9rQ757szgxh/4418+PjLiUGLAg
   5QNdh7/zywOOVhJjR5n2r6EtHQuojRtCwS3gFM0fUGZWG/nQygTqR9jag
   A==;
X-CSE-ConnectionGUID: r72dAwoiQGm2iEcp0noEug==
X-CSE-MsgGUID: a1S0mTFISkiItk40JiMdfw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="41180"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="41180"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 17:14:31 -0800
X-CSE-ConnectionGUID: 2DFU6qlxS5OUPnkdMN1S6Q==
X-CSE-MsgGUID: oq/AZ3eHTtym2JvPaOsi2g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="15139115"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa010.fm.intel.com with ESMTP; 06 Dec 2026 17:14:30 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaNJD-00000001oeT-1YBD;
	Mon, 07 Dec 2026 01:14:27 +0000
Date: Mon, 07 Dec 2026 09:14:08 +0800
From: kernel test robot <lkp@intel.com>
To: "x86-ml" <x86@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [tip:master] BUILD SUCCESS
 fd971297c11afb472a377ace9708fb8d84dc11b9
Message-ID: <20261207091408.2w1EyBKO-lkp@intel.com>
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
branch HEAD: fd971297c11afb472a377ace9708fb8d84dc11b9  Merge branch into tip/master: 'x86/sev'

elapsed time: 761m

configs tested: 334
configs skipped: 7

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261205    gcc-16.2.0
alpha                 randconfig-2001-20261205    gcc-16.2.0
alpha                 randconfig-2200-20261205    gcc-12.5.0 smatch
alpha                randconfig-r2100-20261205    gcc-16.2.0 cocci
alpha                randconfig-r2106-20261205    gcc-10.5.0 cocci
alpha                randconfig-r2306-20261205    gcc-9.5.0  sparse
alpha                randconfig-r2307-20261205    clang-22   sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-2000-20261205    gcc-14.4.0
arc                   randconfig-2001-20261205    gcc-14.4.0
arc                   randconfig-2002-20261205    gcc-14.4.0
arc                   randconfig-2003-20261205    gcc-14.4.0
arc                   randconfig-2004-20261205    gcc-14.4.0
arc                   randconfig-2005-20261205    gcc-14.4.0
arc                  randconfig-r2100-20261205    clang-19   cocci
arc                  randconfig-r2101-20261205    clang-19   cocci
arc                  randconfig-r2102-20261205    clang-20   cocci
arc                  randconfig-r2102-20261205    gcc-13.5.0 cocci
arc                  randconfig-r2109-20261205    gcc-10.5.0 cocci
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                   randconfig-2000-20261205    clang-18
arm                   randconfig-2001-20261205    clang-18
arm                   randconfig-2002-20261205    clang-18
arm                   randconfig-2200-20261205    gcc-8.5.0  smatch
arm                  randconfig-r2107-20261205    gcc-10.5.0 cocci
arm                  randconfig-r2108-20261205    clang-24   cocci
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261206    gcc-11.5.0
arm64                 randconfig-1000-20261207    gcc-10.5.0
arm64                 randconfig-1001-20261206    gcc-11.5.0
arm64                 randconfig-1001-20261207    gcc-10.5.0
arm64                 randconfig-1002-20261206    gcc-11.5.0
arm64                 randconfig-1002-20261207    gcc-10.5.0
arm64                 randconfig-1003-20261206    gcc-11.5.0
arm64                 randconfig-1003-20261207    gcc-10.5.0
arm64                 randconfig-2000-20261205    clang-18
arm64                 randconfig-2001-20261205    clang-18
arm64                 randconfig-2002-20261205    clang-18
arm64                 randconfig-2200-20261205    clang-24   smatch
arm64                randconfig-r2103-20261205    clang-20   cocci
arm64                randconfig-r2300-20261205    gcc-8.5.0  sparse
arm64                randconfig-r2305-20261205    gcc-8.5.0  sparse
arm64                randconfig-r2310-20261205    gcc-9.5.0  sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261206    gcc-11.5.0
csky                  randconfig-1000-20261207    gcc-10.5.0
csky                  randconfig-1001-20261206    gcc-11.5.0
csky                  randconfig-1001-20261207    gcc-10.5.0
csky                  randconfig-2000-20261205    clang-17
csky                  randconfig-2001-20261205    clang-17
csky                  randconfig-2200-20261205    gcc-16.2.0 smatch
csky                 randconfig-r2101-20261205    gcc-16.2.0 cocci
csky                 randconfig-r2110-20261205    gcc-10.5.0 cocci
csky                 randconfig-r2311-20261205    gcc-9.5.0  sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261206    gcc-10.5.0
hexagon               randconfig-1001-20261206    gcc-10.5.0
hexagon               randconfig-2000-20261205    clang-17
hexagon               randconfig-2001-20261205    clang-17
hexagon               randconfig-2200-20261205    clang-20   smatch
hexagon              randconfig-r2101-20261205    clang-20   cocci
hexagon              randconfig-r2107-20261205    clang-24   cocci
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261206    clang-22
i386        buildonly-randconfig-1001-20261206    clang-22
i386        buildonly-randconfig-1002-20261206    clang-22
i386        buildonly-randconfig-1003-20261206    clang-22
i386        buildonly-randconfig-1004-20261206    clang-22
i386        buildonly-randconfig-1005-20261206    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261207    gcc-14
i386                  randconfig-1001-20261207    gcc-14
i386                  randconfig-1002-20261207    gcc-14
i386                  randconfig-1003-20261207    gcc-14
i386                  randconfig-1004-20261207    gcc-14
i386                  randconfig-1005-20261207    gcc-14
i386                  randconfig-1006-20261207    gcc-14
i386                  randconfig-2000-20261205    gcc-14
i386                  randconfig-2001-20261205    gcc-14
i386                  randconfig-2002-20261205    gcc-14
i386                  randconfig-2003-20261205    gcc-14
i386                  randconfig-2004-20261205    gcc-14
i386                  randconfig-2005-20261205    gcc-14
i386                  randconfig-2100-20261205    gcc-14     cocci
i386                  randconfig-2101-20261205    gcc-14     cocci
i386                  randconfig-2102-20261205    gcc-14     cocci
i386                  randconfig-2103-20261205    gcc-14     cocci
i386                  randconfig-2104-20261205    gcc-14     cocci
i386                  randconfig-2105-20261205    gcc-14     cocci
i386                  randconfig-2200-20261205    clang-22   smatch
i386                  randconfig-2300-20261205    gcc-14     sparse
i386                  randconfig-2302-20261205    gcc-14     sparse
i386                 randconfig-r2100-20261205    clang-20   cocci
i386                 randconfig-r2108-20261205    gcc-10.5.0 cocci
i386                 randconfig-r2300-20261205    gcc-14     sparse
i386                 randconfig-r2303-20261205    gcc-14     sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261206    gcc-10.5.0
loongarch             randconfig-1001-20261206    gcc-10.5.0
loongarch             randconfig-2000-20261205    gcc-16.2.0
loongarch             randconfig-2001-20261205    gcc-16.2.0
loongarch             randconfig-2200-20261205    gcc-15.3.0 smatch
loongarch            randconfig-r2103-20261205    gcc-13.5.0 cocci
loongarch            randconfig-r2301-20261205    gcc-14     sparse
loongarch            randconfig-r2308-20261205    gcc-9.5.0  sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261205    gcc-16.2.0
m68k                  randconfig-2001-20261205    gcc-16.2.0
m68k                  randconfig-2200-20261205    gcc-9.5.0  smatch
m68k                 randconfig-r2108-20261205    gcc-10.5.0 cocci
m68k                 randconfig-r2305-20261205    gcc-14     sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261205    gcc-16.2.0
microblaze            randconfig-2001-20261205    gcc-16.2.0
microblaze           randconfig-r2104-20261205    gcc-13.5.0 cocci
microblaze           randconfig-r2105-20261205    gcc-16.2.0 cocci
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                       malta_kvm_defconfig    clang-17
mips                       maltaaprp_defconfig    clang-17
mips                  randconfig-2000-20261205    gcc-16.2.0
mips                  randconfig-2001-20261205    gcc-16.2.0
mips                  randconfig-2002-20261205    gcc-16.2.0
mips                  randconfig-2200-20261205    clang-17   smatch
mips                 randconfig-r2104-20261205    clang-19   cocci
mips                 randconfig-r2303-20261205    gcc-8.5.0  sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261206    gcc-10.5.0
nios2                 randconfig-1001-20261206    gcc-10.5.0
nios2                 randconfig-2000-20261205    gcc-16.2.0
nios2                 randconfig-2001-20261205    gcc-16.2.0
nios2                 randconfig-2200-20261205    gcc-8.5.0  smatch
nios2                randconfig-r2104-20261205    gcc-16.2.0 cocci
nios2                randconfig-r2105-20261205    clang-20   cocci
nios2                randconfig-r2111-20261205    gcc-10.5.0 cocci
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261205    gcc-16.2.0
openrisc              randconfig-2001-20261205    gcc-16.2.0
openrisc              randconfig-2002-20261205    gcc-16.2.0
openrisc              randconfig-2200-20261205    gcc-16.2.0 smatch
openrisc             randconfig-r2103-20261205    clang-19   cocci
openrisc             randconfig-r2105-20261205    gcc-13.5.0 cocci
openrisc             randconfig-r2301-20261205    gcc-8.5.0  sparse
openrisc             randconfig-r2307-20261205    gcc-9.5.0  sparse
parisc                            alldefconfig    clang-17
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                 generic-32bit_defconfig    clang-17
parisc                randconfig-1000-20261207    clang-24
parisc                randconfig-1001-20261207    clang-24
parisc                randconfig-2000-20261205    gcc-16.2.0
parisc                randconfig-2001-20261205    gcc-16.2.0
parisc                randconfig-2200-20261205    gcc-14.4.0 smatch
parisc               randconfig-r2106-20261205    gcc-10.5.0 cocci
parisc               randconfig-r2110-20261205    gcc-10.5.0 cocci
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                         icon_defconfig    clang-17
powerpc               randconfig-1000-20261207    clang-24
powerpc               randconfig-1001-20261207    clang-24
powerpc               randconfig-2000-20261205    gcc-10.5.0
powerpc               randconfig-2001-20261205    gcc-10.5.0
powerpc               randconfig-2002-20261205    gcc-10.5.0
powerpc               randconfig-2200-20261205    clang-17   smatch
powerpc              randconfig-r2101-20261205    gcc-13.5.0 cocci
powerpc              randconfig-r2105-20261205    clang-19   cocci
powerpc              randconfig-r2106-20261205    clang-24   cocci
powerpc              randconfig-r2309-20261205    clang-22   sparse
powerpc64             randconfig-1000-20261207    clang-24
powerpc64             randconfig-1001-20261207    clang-24
powerpc64             randconfig-2000-20261205    gcc-10.5.0
powerpc64             randconfig-2001-20261205    gcc-10.5.0
powerpc64             randconfig-2002-20261205    gcc-10.5.0
powerpc64             randconfig-2200-20261205    clang-24   smatch
powerpc64            randconfig-r2103-20261205    gcc-16.2.0 cocci
powerpc64            randconfig-r2109-20261205    gcc-10.5.0 cocci
powerpc64            randconfig-r2310-20261205    clang-22   sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261206    gcc-16.2.0
riscv                 randconfig-1001-20261206    gcc-16.2.0
riscv                 randconfig-2000-20261205    gcc-11.5.0
riscv                 randconfig-2001-20261205    gcc-11.5.0
riscv                 randconfig-2002-20261205    gcc-11.5.0
riscv                 randconfig-2003-20261205    gcc-11.5.0
riscv                 randconfig-2004-20261205    gcc-11.5.0
riscv                 randconfig-2005-20261205    gcc-11.5.0
riscv                 randconfig-2200-20261205    clang-24   smatch
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    clang-17
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261206    gcc-16.2.0
s390                  randconfig-1001-20261206    gcc-16.2.0
s390                  randconfig-2000-20261205    gcc-9.5.0
s390                  randconfig-2001-20261205    gcc-9.5.0
s390                  randconfig-2002-20261205    gcc-9.5.0
s390                  randconfig-2003-20261205    gcc-9.5.0
s390                  randconfig-2004-20261205    gcc-9.5.0
s390                  randconfig-2005-20261205    gcc-9.5.0
s390                  randconfig-2200-20261205    clang-17   smatch
s390                 randconfig-r2111-20261205    clang-24   cocci
s390                 randconfig-r2111-20261205    gcc-10.5.0 cocci
s390                 randconfig-r2304-20261205    gcc-14     sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                           polaris_defconfig    clang-17
sh                    randconfig-1000-20261206    gcc-16.2.0
sh                    randconfig-1001-20261206    gcc-16.2.0
sh                    randconfig-2000-20261205    gcc-10.5.0
sh                    randconfig-2001-20261205    gcc-10.5.0
sh                    randconfig-2001-20261205    gcc-16.2.0
sh                    randconfig-2002-20261205    gcc-10.5.0
sh                    randconfig-2003-20261205    gcc-10.5.0
sh                    randconfig-2003-20261205    gcc-12.5.0
sh                    randconfig-2004-20261205    gcc-10.5.0
sh                    randconfig-2004-20261205    gcc-16.2.0
sh                    randconfig-2005-20261205    gcc-10.5.0
sh                    randconfig-2005-20261205    gcc-16.2.0
sh                    randconfig-2200-20261205    gcc-16.2.0 smatch
sh                   randconfig-r2110-20261205    clang-24   cocci
sh                            sh2007_defconfig    clang-17
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261206    clang-17
sparc                 randconfig-1001-20261206    clang-17
sparc                 randconfig-2000-20261205    clang-22
sparc                 randconfig-2001-20261205    clang-22
sparc                 randconfig-2200-20261205    gcc-16.2.0 smatch
sparc                randconfig-r2107-20261205    gcc-10.5.0 cocci
sparc                randconfig-r2308-20261205    clang-22   sparse
sparc                randconfig-r2309-20261205    gcc-9.5.0  sparse
sparc64                           allmodconfig    clang-20
sparc64               randconfig-1000-20261206    clang-17
sparc64               randconfig-1001-20261206    clang-17
sparc64               randconfig-2000-20261205    clang-22
sparc64               randconfig-2001-20261205    clang-22
sparc64               randconfig-2200-20261205    clang-20   smatch
sparc64              randconfig-r2104-20261205    clang-20   cocci
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                    randconfig-1000-20261206    clang-17
um                    randconfig-1001-20261206    clang-17
um                    randconfig-2000-20261205    clang-22
um                    randconfig-2001-20261205    clang-22
um                    randconfig-2200-20261205    gcc-14     smatch
um                   randconfig-r2100-20261205    gcc-13.5.0 cocci
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261206    gcc-12
x86_64      buildonly-randconfig-1001-20261206    gcc-12
x86_64      buildonly-randconfig-1002-20261206    gcc-12
x86_64      buildonly-randconfig-1003-20261206    gcc-12
x86_64      buildonly-randconfig-1004-20261206    gcc-12
x86_64      buildonly-randconfig-1005-20261206    gcc-12
x86_64                                   kexec    clang-22
x86_64                randconfig-2000-20261205    gcc-14
x86_64                randconfig-2001-20261205    gcc-14
x86_64                randconfig-2002-20261205    gcc-14
x86_64                randconfig-2003-20261205    gcc-14
x86_64                randconfig-2004-20261205    gcc-14
x86_64                randconfig-2005-20261205    gcc-14
x86_64                randconfig-2100-20261205    clang-22   cocci
x86_64                randconfig-2101-20261205    clang-22   cocci
x86_64                randconfig-2102-20261205    clang-22   cocci
x86_64                randconfig-2103-20261205    clang-22   cocci
x86_64                randconfig-2103-20261205    gcc-14     cocci
x86_64                randconfig-2104-20261205    clang-22   cocci
x86_64                randconfig-2105-20261205    clang-22   cocci
x86_64                randconfig-2200-20261205    clang-22   smatch
x86_64                randconfig-2300-20261205    gcc-14     sparse
x86_64                randconfig-2301-20261205    gcc-14     sparse
x86_64                randconfig-2302-20261205    gcc-14     sparse
x86_64               randconfig-r2306-20261205    clang-22   sparse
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
xtensa                randconfig-1000-20261206    clang-17
xtensa                randconfig-1001-20261206    clang-17
xtensa                randconfig-2000-20261205    clang-17
xtensa                randconfig-2001-20261205    clang-17
xtensa                randconfig-2200-20261205    gcc-14.4.0 smatch
xtensa               randconfig-r2102-20261205    clang-19   cocci
xtensa               randconfig-r2102-20261205    gcc-16.2.0 cocci
xtensa               randconfig-r2109-20261205    clang-24   cocci
xtensa               randconfig-r2302-20261205    gcc-8.5.0  sparse
xtensa               randconfig-r2304-20261205    gcc-8.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
