Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795987176;
	b=XEABcti4mL1Ue3AmT9VKdmrdiT1RbKgJUqE3xokEe2xIIM70u9LkYtrsyllmSZHtngD/
	 89hY4Ej4hzop1nccfOCW/AUFXnPpNYfPCGW/Ew61ov0K6LqbPZzpySJum/duVmgDseILj
	 76EOpLTk70xJ0WEV2fPLATcfpqnJwTNdmSYkKBkCXkENCUV/UusV68ALIN/MZ+FNQnkzC
	 vYjHiAP8pdYzhD8TFLR7P41A2BrqxngP5rkWcphmGuyivoWT2O6sVmLoNPRK0NnTSWtSj
	 ZL5yHK/77TG+/ZYjyW1Kwu+eYsDuNWC3ZBwz5hVvjdSIou7qZDksz3xcPk7pM2ZekOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987176;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=yWUtjA28rmGPryCnxMacKrseb77q00AfKCfsO/v5HEM=;
	b=XxadGHC/gRD2stD1i8RZSH0Wjsu+nQ4uEx6j/sg1gySV/Qud0Dmw/bMfUAxQIStWXudB
	 H7HxdOe9up1+9y0hsu+grGbY00ctJA57hpGhyW7LDoQPGnJmmpledQngQvFi83h8ryOmm
	 0MDbQpJsPBj8h7tLGu5JekpMwteHzPV1Xsf3zHd2QqGsLBazhAkyjwMcYZVShKX24eFnm
	 lIzOT2+ZNErZAEq//vDcgKFJgZr6wS/qDb1LV6sZj3HvMufZBMpAUrVufsPM5N9xujQPW
	 IMwlTw9qDIFniqWIFFOEPCvwCNf1ThgiiVaGES3fANUqQh+upWEPF2761mE66uD75mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CfrqPtdY;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30AEF606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30AEF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CfrqPtdY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795987177; x=1827523177;
  h=date:from:to:cc:subject:message-id;
  bh=ii87YD0EvG7mRWu2Wdgawx/HliAD5xWhUpqn2xTDoQ0=;
  b=CfrqPtdYzQDvTZ7nt/irFPd6tYBOfeM8eTrgZe81MJ1pIk1VCyvkMnoR
   rJUUC/k3sy31xlWnua/RdtnPipTz/r51H5yVs7+d+mBEjQ9focrnUuCaS
   5iKSa8x5kt8jI30X/pLRFkEjYCBvUr91kBKQwV0F19U0ImVtocg1ouQXh
   FN9mbeCMJLcsbnONLs27tzbcniIxceVM/TL+di5G1oZQZB0sZKBlkxTRP
   Gux7AND9Ff7L1O2Kxxx/vSayKamDuj0D56cpUxmNdT1UGT4lGZAnkGGRS
   1zPSezwWo0CQqTJ0ormTHQu4SEAXsZT+sruDvxE9xYeYGn9qFVdqyc4IV
   w==;
X-CSE-ConnectionGUID: TO9Fx2n0SHyNFlebKMEQkA==
X-CSE-MsgGUID: kYyP1QinQJipUTtCVKgUYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4704680"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4704680"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 13:19:36 -0800
X-CSE-ConnectionGUID: HwYCHx6iTranwCmlz84lwQ==
X-CSE-MsgGUID: zwI2cB2sRB292Jg9x/KUgQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="13146944"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 29 Nov 2026 13:19:34 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXmJ1-00000001ZXJ-2BVY;
	Sun, 29 Nov 2026 21:19:31 +0000
Date: Mon, 30 Nov 2026 05:19:27 +0800
From: kernel test robot <lkp@intel.com>
To: "x86-ml" <x86@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [tip:master] BUILD SUCCESS
 379a89b3522d0c2c44b1ce7b53121da37edb3ad7
Message-ID: <20261130051927.lEUuyyp6-lkp@intel.com>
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
branch HEAD: 379a89b3522d0c2c44b1ce7b53121da37edb3ad7  Merge branch into tip/master: 'x86/sev'

elapsed time: 909m

configs tested: 430
configs skipped: 3

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261128    gcc-13.5.0
alpha                 randconfig-2001-20261128    gcc-13.5.0
alpha                 randconfig-2001-20261128    gcc-8.5.0
alpha                 randconfig-2200-20261128    gcc-11.5.0 smatch
alpha                randconfig-r2101-20261128    gcc-8.5.0  cocci
alpha                randconfig-r2103-20261128    gcc-11.5.0 cocci
alpha                randconfig-r2105-20261128    gcc-8.5.0  cocci
alpha                randconfig-r2106-20261127    gcc-10.5.0 cocci
alpha                randconfig-r2109-20261127    gcc-16.2.0 cocci
alpha                randconfig-r2111-20261127    gcc-11.5.0 cocci
alpha                randconfig-r2307-20261128    gcc-9.5.0  sparse
alpha                randconfig-r2308-20261128    gcc-15.3.0 sparse
alpha                randconfig-r2311-20261128    gcc-9.5.0  sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261129    gcc-11.5.0
arc                   randconfig-1001-20261129    gcc-11.5.0
arc                   randconfig-2000-20261128    gcc-15.3.0
arc                   randconfig-2000-20261128    gcc-9.5.0
arc                   randconfig-2001-20261128    gcc-11.5.0
arc                   randconfig-2001-20261128    gcc-15.3.0
arc                   randconfig-2002-20261128    gcc-13.5.0
arc                   randconfig-2002-20261128    gcc-15.3.0
arc                   randconfig-2003-20261128    gcc-11.5.0
arc                   randconfig-2003-20261128    gcc-15.3.0
arc                   randconfig-2004-20261128    gcc-13.5.0
arc                   randconfig-2004-20261128    gcc-15.3.0
arc                   randconfig-2005-20261128    gcc-15.3.0
arc                   randconfig-2200-20261128    gcc-15.3.0 smatch
arc                  randconfig-r2301-20261128    gcc-8.5.0  sparse
arc                  randconfig-r2308-20261128    gcc-9.5.0  sparse
arc                  randconfig-r2310-20261128    gcc-15.3.0 sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                   randconfig-1000-20261129    gcc-11.5.0
arm                   randconfig-1001-20261129    gcc-11.5.0
arm                   randconfig-1002-20261129    gcc-11.5.0
arm                   randconfig-1003-20261129    gcc-11.5.0
arm                   randconfig-2000-20261128    clang-21
arm                   randconfig-2000-20261128    clang-24
arm                   randconfig-2001-20261128    clang-24
arm                   randconfig-2002-20261128    clang-24
arm                   randconfig-2002-20261128    gcc-11.5.0
arm                   randconfig-2200-20261128    clang-24   smatch
arm                  randconfig-r2102-20261128    clang-24   cocci
arm                  randconfig-r2107-20261128    gcc-16.2.0 cocci
arm                  randconfig-r2300-20261128    gcc-16.2.0 sparse
arm                  randconfig-r2300-20261128    gcc-8.5.0  sparse
arm                  randconfig-r2302-20261128    clang-22   sparse
arm                  randconfig-r2302-20261128    gcc-8.5.0  sparse
arm                  randconfig-r2303-20261128    clang-17   sparse
arm                  randconfig-r2310-20261128    gcc-9.5.0  sparse
arm                          socfpga_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261129    clang-20
arm64                 randconfig-1001-20261129    clang-20
arm64                 randconfig-1002-20261129    clang-20
arm64                 randconfig-1003-20261129    clang-20
arm64                 randconfig-2000-20261128    clang-24
arm64                 randconfig-2000-20261128    gcc-10.5.0
arm64                 randconfig-2001-20261128    clang-24
arm64                 randconfig-2001-20261128    gcc-16.2.0
arm64                 randconfig-2002-20261128    clang-24
arm64                 randconfig-2200-20261128    clang-24   smatch
arm64                randconfig-r2301-20261128    gcc-10.5.0 sparse
arm64                randconfig-r2307-20261128    clang-24   sparse
arm64                randconfig-r2309-20261128    clang-20   sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261129    clang-20
csky                  randconfig-1001-20261129    clang-20
csky                  randconfig-2000-20261128    gcc-16.2.0
csky                  randconfig-2000-20261128    gcc-9.5.0
csky                  randconfig-2001-20261128    gcc-16.2.0
csky                  randconfig-2200-20261127    gcc-16.2.0 smatch
csky                  randconfig-2200-20261128    gcc-11.5.0 smatch
csky                 randconfig-r2107-20261127    gcc-13.5.0 cocci
csky                 randconfig-r2110-20261127    gcc-16.2.0 cocci
csky                 randconfig-r2301-20261128    gcc-10.5.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261129    gcc-8.5.0
hexagon               randconfig-1000-20261130    clang-17
hexagon               randconfig-1001-20261129    gcc-8.5.0
hexagon               randconfig-1001-20261130    clang-17
hexagon               randconfig-2000-20261128    clang-24
hexagon               randconfig-2000-20261128    gcc-16.2.0
hexagon               randconfig-2001-20261128    clang-17
hexagon               randconfig-2001-20261128    gcc-16.2.0
hexagon               randconfig-2200-20261128    clang-24   smatch
hexagon              randconfig-r2109-20261128    gcc-16.2.0 cocci
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261129    clang-22
i386        buildonly-randconfig-1001-20261129    clang-22
i386        buildonly-randconfig-1002-20261129    clang-22
i386        buildonly-randconfig-1003-20261129    clang-22
i386        buildonly-randconfig-1004-20261129    clang-22
i386        buildonly-randconfig-1005-20261129    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261129    clang-22
i386                  randconfig-1001-20261129    clang-22
i386                  randconfig-1002-20261129    clang-22
i386                  randconfig-1003-20261129    clang-22
i386                  randconfig-1004-20261129    clang-22
i386                  randconfig-1005-20261129    clang-22
i386                  randconfig-1006-20261129    clang-22
i386                  randconfig-2000-20261128    clang-22
i386                  randconfig-2000-20261128    gcc-14
i386                  randconfig-2001-20261128    clang-22
i386                  randconfig-2001-20261128    gcc-14
i386                  randconfig-2002-20261128    clang-22
i386                  randconfig-2003-20261128    clang-22
i386                  randconfig-2004-20261128    clang-22
i386                  randconfig-2004-20261128    gcc-14
i386                  randconfig-2005-20261128    clang-22
i386                  randconfig-2100-20261128    gcc-14     cocci
i386                  randconfig-2101-20261128    gcc-14     cocci
i386                  randconfig-2102-20261128    clang-22   cocci
i386                  randconfig-2102-20261128    gcc-14     cocci
i386                  randconfig-2103-20261128    gcc-14     cocci
i386                  randconfig-2104-20261128    gcc-14     cocci
i386                  randconfig-2105-20261128    gcc-14     cocci
i386                  randconfig-2200-20261128    gcc-14     smatch
i386                  randconfig-2300-20261128    clang-22   sparse
i386                  randconfig-2300-20261128    gcc-14     sparse
i386                  randconfig-2301-20261128    gcc-14     sparse
i386                  randconfig-2302-20261128    gcc-14     sparse
i386                 randconfig-r2100-20261128    clang-22   cocci
i386                 randconfig-r2104-20261128    gcc-8.5.0  cocci
i386                 randconfig-r2110-20261128    gcc-16.2.0 cocci
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261129    gcc-8.5.0
loongarch             randconfig-1000-20261130    clang-17
loongarch             randconfig-1001-20261129    gcc-8.5.0
loongarch             randconfig-1001-20261130    clang-17
loongarch             randconfig-2000-20261128    clang-18
loongarch             randconfig-2001-20261128    clang-18
loongarch             randconfig-2001-20261128    clang-19
loongarch             randconfig-2200-20261128    clang-22   smatch
loongarch            randconfig-r2300-20261128    gcc-10.5.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261128    gcc-13.5.0
m68k                  randconfig-2000-20261128    gcc-16.2.0
m68k                  randconfig-2001-20261128    gcc-13.5.0
m68k                  randconfig-2001-20261128    gcc-8.5.0
m68k                  randconfig-2200-20261128    gcc-8.5.0  smatch
m68k                 randconfig-r2305-20261128    gcc-10.5.0 sparse
m68k                 randconfig-r2307-20261128    gcc-15.3.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261128    gcc-13.5.0
microblaze            randconfig-2000-20261128    gcc-8.5.0
microblaze            randconfig-2001-20261128    gcc-11.5.0
microblaze            randconfig-2001-20261128    gcc-13.5.0
microblaze            randconfig-2200-20261128    gcc-11.5.0 smatch
microblaze           randconfig-r2103-20261128    gcc-8.5.0  cocci
microblaze           randconfig-r2106-20261128    gcc-16.2.0 cocci
microblaze           randconfig-r2304-20261128    gcc-8.5.0  sparse
microblaze           randconfig-r2306-20261128    gcc-15.3.0 sparse
microblaze           randconfig-r2309-20261128    gcc-9.5.0  sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                  randconfig-2000-20261128    gcc-15.3.0
mips                  randconfig-2000-20261128    gcc-16.2.0
mips                  randconfig-2001-20261128    gcc-13.5.0
mips                  randconfig-2001-20261128    gcc-16.2.0
mips                  randconfig-2002-20261128    gcc-15.3.0
mips                  randconfig-2002-20261128    gcc-16.2.0
mips                  randconfig-2200-20261128    clang-17   smatch
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261129    gcc-8.5.0
nios2                 randconfig-1000-20261130    clang-17
nios2                 randconfig-1001-20261129    gcc-8.5.0
nios2                 randconfig-1001-20261130    clang-17
nios2                 randconfig-2000-20261128    clang-18
nios2                 randconfig-2000-20261128    gcc-11.5.0
nios2                 randconfig-2001-20261128    clang-18
nios2                 randconfig-2001-20261128    gcc-11.5.0
nios2                 randconfig-2200-20261128    gcc-8.5.0  smatch
nios2                randconfig-r2302-20261128    gcc-10.5.0 sparse
nios2                randconfig-r2304-20261128    gcc-10.5.0 sparse
nios2                randconfig-r2306-20261128    gcc-9.5.0  sparse
nios2                randconfig-r2310-20261128    gcc-15.3.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261128    gcc-13.5.0
openrisc              randconfig-2000-20261128    gcc-16.2.0
openrisc              randconfig-2001-20261128    gcc-16.2.0
openrisc              randconfig-2002-20261128    gcc-16.2.0
openrisc              randconfig-2200-20261128    gcc-11.5.0 smatch
openrisc             randconfig-r2105-20261128    gcc-12.5.0 cocci
openrisc             randconfig-r2108-20261128    gcc-16.2.0 cocci
openrisc             randconfig-r2111-20261128    gcc-10.5.0 cocci
openrisc             randconfig-r2305-20261128    gcc-16.2.0 sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261129    gcc-14.4.0
parisc                randconfig-1000-20261130    gcc-11.5.0
parisc                randconfig-1001-20261129    gcc-14.4.0
parisc                randconfig-1001-20261130    gcc-11.5.0
parisc                randconfig-2000-20261128    clang-18
parisc                randconfig-2000-20261128    gcc-8.5.0
parisc                randconfig-2001-20261128    clang-18
parisc                randconfig-2001-20261128    gcc-9.5.0
parisc                randconfig-2200-20261128    gcc-9.5.0  smatch
parisc               randconfig-r2104-20261128    gcc-8.5.0  cocci
parisc               randconfig-r2108-20261127    gcc-8.5.0  cocci
parisc               randconfig-r2311-20261128    gcc-15.3.0 sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                         fsp2_defconfig    gcc-16.2.0
powerpc                      kmeter1_defconfig    gcc-16.2.0
powerpc                      ppa8548_defconfig    gcc-16.2.0
powerpc               randconfig-1000-20261129    gcc-14.4.0
powerpc               randconfig-1000-20261130    gcc-11.5.0
powerpc               randconfig-1001-20261129    gcc-14.4.0
powerpc               randconfig-1001-20261130    gcc-11.5.0
powerpc               randconfig-2000-20261128    clang-24
powerpc               randconfig-2001-20261128    clang-24
powerpc               randconfig-2002-20261128    clang-24
powerpc               randconfig-2200-20261128    clang-24   smatch
powerpc64             randconfig-1000-20261129    gcc-14.4.0
powerpc64             randconfig-1000-20261130    gcc-11.5.0
powerpc64             randconfig-1001-20261129    gcc-14.4.0
powerpc64             randconfig-1001-20261130    gcc-11.5.0
powerpc64             randconfig-2000-20261128    clang-24
powerpc64             randconfig-2000-20261128    gcc-8.5.0
powerpc64             randconfig-2001-20261128    clang-24
powerpc64             randconfig-2001-20261128    gcc-8.5.0
powerpc64             randconfig-2002-20261128    clang-24
powerpc64             randconfig-2002-20261128    gcc-10.5.0
powerpc64             randconfig-2200-20261128    clang-22   smatch
powerpc64            randconfig-r2107-20261128    gcc-10.5.0 cocci
powerpc64            randconfig-r2108-20261128    gcc-10.5.0 cocci
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261129    gcc-15.3.0
riscv                 randconfig-1000-20261130    gcc-10.5.0
riscv                 randconfig-1001-20261129    gcc-15.3.0
riscv                 randconfig-1001-20261130    gcc-10.5.0
riscv                 randconfig-2000-20261128    clang-24
riscv                 randconfig-2001-20261128    clang-24
riscv                 randconfig-2002-20261128    clang-24
riscv                 randconfig-2003-20261128    clang-24
riscv                 randconfig-2004-20261128    clang-24
riscv                 randconfig-2005-20261128    clang-24
riscv                 randconfig-2200-20261128    clang-24   smatch
riscv                randconfig-r2305-20261128    gcc-8.5.0  sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261129    gcc-15.3.0
s390                  randconfig-1000-20261130    gcc-10.5.0
s390                  randconfig-1001-20261129    gcc-15.3.0
s390                  randconfig-1001-20261130    gcc-10.5.0
s390                  randconfig-2000-20261128    clang-17
s390                  randconfig-2001-20261128    clang-17
s390                  randconfig-2001-20261128    clang-24
s390                  randconfig-2002-20261128    clang-17
s390                  randconfig-2003-20261128    clang-17
s390                  randconfig-2003-20261128    gcc-10.5.0
s390                  randconfig-2004-20261128    clang-17
s390                  randconfig-2004-20261128    clang-24
s390                  randconfig-2005-20261128    clang-17
s390                  randconfig-2005-20261128    clang-21
s390                  randconfig-2200-20261128    clang-24   smatch
s390                 randconfig-r2100-20261128    gcc-8.5.0  cocci
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                 ecovec24-romimage_defconfig    gcc-16.2.0
sh                    randconfig-1000-20261129    gcc-15.3.0
sh                    randconfig-1000-20261130    gcc-10.5.0
sh                    randconfig-1001-20261129    gcc-15.3.0
sh                    randconfig-1001-20261130    gcc-10.5.0
sh                    randconfig-2000-20261128    gcc-13.5.0
sh                    randconfig-2000-20261128    gcc-15.3.0
sh                    randconfig-2001-20261128    gcc-15.3.0
sh                    randconfig-2002-20261128    gcc-15.3.0
sh                    randconfig-2002-20261128    gcc-16.2.0
sh                    randconfig-2003-20261128    gcc-15.3.0
sh                    randconfig-2004-20261128    gcc-13.5.0
sh                    randconfig-2004-20261128    gcc-15.3.0
sh                    randconfig-2005-20261128    gcc-15.3.0
sh                    randconfig-2005-20261128    gcc-16.2.0
sh                    randconfig-2200-20261127    gcc-16.2.0 smatch
sh                    randconfig-2200-20261128    gcc-11.5.0 smatch
sh                   randconfig-r2304-20261128    gcc-10.5.0 sparse
sh                   randconfig-r2306-20261128    gcc-16.2.0 sparse
sh                            se7751_defconfig    gcc-16.2.0
sh                    secureedge5410_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261129    gcc-14
sparc                 randconfig-1001-20261129    gcc-14
sparc                 randconfig-2000-20261127    gcc-8.5.0
sparc                 randconfig-2000-20261128    gcc-10.5.0
sparc                 randconfig-2001-20261127    gcc-8.5.0
sparc                 randconfig-2001-20261128    gcc-10.5.0
sparc                 randconfig-2200-20261128    gcc-8.5.0  smatch
sparc                randconfig-r2101-20261128    gcc-15.3.0 cocci
sparc                randconfig-r2106-20261128    gcc-10.5.0 cocci
sparc                randconfig-r2311-20261128    gcc-16.2.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261129    gcc-14
sparc64               randconfig-1001-20261129    gcc-14
sparc64               randconfig-2000-20261127    clang-24
sparc64               randconfig-2000-20261128    gcc-10.5.0
sparc64               randconfig-2001-20261127    gcc-13.5.0
sparc64               randconfig-2001-20261128    gcc-10.5.0
sparc64               randconfig-2200-20261128    clang-24   smatch
um                                alldefconfig    gcc-16.2.0
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261129    gcc-14
um                    randconfig-1001-20261129    gcc-14
um                    randconfig-2000-20261127    gcc-13
um                    randconfig-2000-20261128    gcc-10.5.0
um                    randconfig-2001-20261127    clang-24
um                    randconfig-2001-20261128    gcc-10.5.0
um                    randconfig-2200-20261128    gcc-12     smatch
um                   randconfig-r2110-20261128    gcc-10.5.0 cocci
um                   randconfig-r2111-20261128    gcc-16.2.0 cocci
um                   randconfig-r2303-20261128    gcc-10.5.0 sparse
um                   randconfig-r2309-20261128    gcc-15.3.0 sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261129    gcc-14
x86_64      buildonly-randconfig-1001-20261129    gcc-14
x86_64      buildonly-randconfig-1002-20261129    gcc-14
x86_64      buildonly-randconfig-1003-20261129    gcc-14
x86_64      buildonly-randconfig-1004-20261129    gcc-14
x86_64      buildonly-randconfig-1005-20261129    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261129    clang-22
x86_64                randconfig-1000-20261130    clang-22
x86_64                randconfig-1001-20261129    clang-22
x86_64                randconfig-1001-20261130    clang-22
x86_64                randconfig-1002-20261129    clang-22
x86_64                randconfig-1002-20261130    clang-22
x86_64                randconfig-1003-20261129    clang-22
x86_64                randconfig-1003-20261130    clang-22
x86_64                randconfig-1004-20261129    clang-22
x86_64                randconfig-1004-20261130    clang-22
x86_64                randconfig-1005-20261129    clang-22
x86_64                randconfig-1005-20261130    clang-22
x86_64                randconfig-2000-20261128    clang-22
x86_64                randconfig-2000-20261128    gcc-14
x86_64                randconfig-2001-20261128    clang-22
x86_64                randconfig-2001-20261128    gcc-14
x86_64                randconfig-2002-20261128    gcc-14
x86_64                randconfig-2003-20261128    clang-22
x86_64                randconfig-2003-20261128    gcc-14
x86_64                randconfig-2004-20261128    gcc-14
x86_64                randconfig-2005-20261128    clang-22
x86_64                randconfig-2005-20261128    gcc-14
x86_64                randconfig-2100-20261128    clang-22   cocci
x86_64                randconfig-2100-20261128    gcc-12     cocci
x86_64                randconfig-2101-20261128    clang-22   cocci
x86_64                randconfig-2102-20261128    clang-22   cocci
x86_64                randconfig-2103-20261128    clang-22   cocci
x86_64                randconfig-2104-20261128    clang-22   cocci
x86_64                randconfig-2104-20261128    gcc-14     cocci
x86_64                randconfig-2105-20261128    clang-22   cocci
x86_64                randconfig-2200-20261127    gcc-14     smatch
x86_64                randconfig-2200-20261128    clang-22   smatch
x86_64                randconfig-2300-20261128    gcc-14     sparse
x86_64                randconfig-2301-20261128    gcc-14     sparse
x86_64                randconfig-2302-20261128    clang-22   sparse
x86_64                randconfig-2302-20261128    gcc-14     sparse
x86_64               randconfig-r2102-20261128    gcc-8.5.0  cocci
x86_64               randconfig-r2109-20261128    gcc-10.5.0 cocci
x86_64               randconfig-r2308-20261128    gcc-14     sparse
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
xtensa                randconfig-1000-20261129    gcc-14
xtensa                randconfig-1001-20261129    gcc-14
xtensa                randconfig-2000-20261128    gcc-16.2.0
xtensa                randconfig-2000-20261128    gcc-8.5.0
xtensa                randconfig-2001-20261128    gcc-13.5.0
xtensa                randconfig-2001-20261128    gcc-16.2.0
xtensa                randconfig-2200-20261128    gcc-8.5.0  smatch
xtensa               randconfig-r2303-20261128    gcc-8.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
