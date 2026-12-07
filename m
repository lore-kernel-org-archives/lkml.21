Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606192;
	b=3hckFybcylctXdY3Z7J7nWJsGhTdVOvDxTdM55OSsvPxPJpeKVVW8F/5TWH+PU9jOVSE
	 FRcJZrcpNDi03h35merSuOwCw+OWbGibKmJ7jXmGdfRkWzYuDKwySS/PKu8Hi3b5L6nKr
	 M63Zqa7dV9DJoz0ASoH8y/Y0elAxyUUQBHwMRkmW1AoWeAyMhBhznyHnxkDh6tHDKLotu
	 q3dCRlLFrWjrT+lwaVSisxZEU/NVUXl80iyXHf7fiX0kD8zztAgvrof+NTv+MjdpPtTur
	 9/HV4pW7Io0Is5nRXd9k0+Komb+iTt8TDjGHan8ZyonPAw4/GZnweSd9ysMfuS/iqyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606192;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ZkbjOPOgwinec4T+efyXmATN2WUsgJbRUE113ijKLqs=;
	b=f+BrSEMR6SZxu3tuW+Ynuv5XkHWvdTAMrG9zmUqsK+hc1Buj6Kuo90k253EUeIdAOdPu
	 5ZxrId/hFHGZNaKtnQSOLB+ZapZySYbQn5Ix0K4s1UOOhZisx/ZxEI4+zRndhGSQ4tZ72
	 RyhPRS4OtgZLO9BCbQN8uZwHhyaymP0FTAwpEp0dWkeflqBpadWyXjsTgLCXzdyQtPvAC
	 O7faxvfKY6uZtL+TXTSuLShOuHygFW3WSoob0XnDqQBFfVan3QD4t4gK0Cj0KvCEppTG1
	 yRQDpG3paQg0sS5a+L1MD5EYhMlX9xTW1f8cPYIS5VNX8mszTLIZ/gBRwxbPuHz4gXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QHiUNVsw;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA2B606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AA2B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QHiUNVsw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796606192; x=1828142192;
  h=date:from:to:cc:subject:message-id;
  bh=ZkbjOPOgwinec4T+efyXmATN2WUsgJbRUE113ijKLqs=;
  b=QHiUNVswnA3JB+p0AXJpsNpWn23OVxHnzh3zRHUzpZIOdbjvDppYuPSJ
   BhI401z4uoZ41l/0ojriXeeWLHbAoqnsQMylOQTd7shM61EOJP1s13DAm
   tE3KxtPUa3MfIVDoqkNAt39ZyJl/KnufQUo/9D3JcGNWmXvob+b1/d4fw
   04MxFQqLA44YRRx0wDEKFSlKPAHTQx32lMmu4hlgjxTrLbJZ5DSIPKE7u
   OZox1gAn90eQkityI6FApgx7ThTaFJ45gDkTllUNcg5wFzYMPDdCVYyeE
   oYxqezN6mXw8Ix0QM5urZVikMJJr6OLjug599A7DFDhpsfm4TqFYR9H2w
   g==;
X-CSE-ConnectionGUID: y1AdYwq5TP+GEDez+/KvvA==
X-CSE-MsgGUID: 4sGFB6bsRtKw8tY1MgPZNA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5515559"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5515559"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 17:16:31 -0800
X-CSE-ConnectionGUID: 4XtmBRW2Q8ypZ7hw0oy6cg==
X-CSE-MsgGUID: kchqEZr7TSuWfKZToVhDwg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14681744"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa008.fm.intel.com with ESMTP; 06 Dec 2026 17:16:30 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaNL9-00000001oet-1zU2;
	Mon, 07 Dec 2026 01:16:27 +0000
Date: Mon, 07 Dec 2026 09:15:29 +0800
From: kernel test robot <lkp@intel.com>
To: "x86-ml" <x86@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [tip:timers:vdso] BUILD SUCCESS
 0ef5df43c14cb696be5c22964a8e01ea7c6feaa9
Message-ID: <20261207091529.WW6S6C73-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git timers/vdso
branch HEAD: 0ef5df43c14cb696be5c22964a8e01ea7c6feaa9  vdso: Drop the old inclusion machinery

elapsed time: 762m

configs tested: 220
configs skipped: 3

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                           axs101_defconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261206    gcc-8.5.0
arc                   randconfig-1000-20261207    gcc-8.5.0
arc                   randconfig-1001-20261206    gcc-8.5.0
arc                   randconfig-1001-20261207    gcc-8.5.0
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                   randconfig-1000-20261206    gcc-8.5.0
arm                   randconfig-1000-20261207    gcc-8.5.0
arm                   randconfig-1001-20261206    gcc-8.5.0
arm                   randconfig-1001-20261207    gcc-8.5.0
arm                   randconfig-1002-20261206    gcc-8.5.0
arm                   randconfig-1002-20261207    gcc-8.5.0
arm                   randconfig-1003-20261206    gcc-8.5.0
arm                   randconfig-1003-20261207    gcc-8.5.0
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
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261206    gcc-11.5.0
csky                  randconfig-1000-20261207    gcc-10.5.0
csky                  randconfig-1001-20261206    gcc-11.5.0
csky                  randconfig-1001-20261207    gcc-10.5.0
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261206    gcc-10.5.0
hexagon               randconfig-1000-20261207    gcc-11.5.0
hexagon               randconfig-1001-20261206    gcc-10.5.0
hexagon               randconfig-1001-20261207    gcc-11.5.0
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261206    clang-22
i386        buildonly-randconfig-1000-20261207    clang-22
i386        buildonly-randconfig-1001-20261206    clang-22
i386        buildonly-randconfig-1001-20261207    clang-22
i386        buildonly-randconfig-1002-20261206    clang-22
i386        buildonly-randconfig-1002-20261207    clang-22
i386        buildonly-randconfig-1003-20261206    clang-22
i386        buildonly-randconfig-1003-20261207    clang-22
i386        buildonly-randconfig-1004-20261206    clang-22
i386        buildonly-randconfig-1004-20261207    clang-22
i386        buildonly-randconfig-1005-20261206    clang-22
i386        buildonly-randconfig-1005-20261207    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261206    gcc-12
i386                  randconfig-1000-20261207    gcc-14
i386                  randconfig-1001-20261206    gcc-12
i386                  randconfig-1001-20261207    gcc-14
i386                  randconfig-1002-20261206    gcc-12
i386                  randconfig-1002-20261207    gcc-14
i386                  randconfig-1003-20261206    gcc-12
i386                  randconfig-1003-20261207    gcc-14
i386                  randconfig-1004-20261206    gcc-12
i386                  randconfig-1004-20261207    gcc-14
i386                  randconfig-1005-20261206    gcc-12
i386                  randconfig-1005-20261207    gcc-14
i386                  randconfig-1006-20261206    gcc-12
i386                  randconfig-1006-20261207    gcc-14
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261206    gcc-10.5.0
loongarch             randconfig-1000-20261207    gcc-11.5.0
loongarch             randconfig-1001-20261206    gcc-10.5.0
loongarch             randconfig-1001-20261207    gcc-11.5.0
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                       loongson1_defconfig    gcc-16.2.0
mips                       malta_kvm_defconfig    clang-17
mips                       maltaaprp_defconfig    clang-17
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261206    gcc-10.5.0
nios2                 randconfig-1000-20261207    gcc-11.5.0
nios2                 randconfig-1001-20261206    gcc-10.5.0
nios2                 randconfig-1001-20261207    gcc-11.5.0
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
parisc                            alldefconfig    clang-17
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                 generic-32bit_defconfig    clang-17
parisc                randconfig-1000-20261206    gcc-8.5.0
parisc                randconfig-1000-20261207    clang-24
parisc                randconfig-1001-20261206    gcc-8.5.0
parisc                randconfig-1001-20261207    clang-24
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                      asp8347_defconfig    gcc-16.2.0
powerpc                         icon_defconfig    clang-17
powerpc               randconfig-1000-20261206    gcc-8.5.0
powerpc               randconfig-1000-20261207    clang-24
powerpc               randconfig-1001-20261206    gcc-8.5.0
powerpc               randconfig-1001-20261207    clang-24
powerpc                      skiroot_defconfig    gcc-16.2.0
powerpc64             randconfig-1000-20261206    gcc-8.5.0
powerpc64             randconfig-1000-20261207    clang-24
powerpc64             randconfig-1001-20261206    gcc-8.5.0
powerpc64             randconfig-1001-20261207    clang-24
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                     nommu_virt_defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261206    gcc-16.2.0
riscv                 randconfig-1000-20261207    gcc-13.5.0
riscv                 randconfig-1001-20261206    gcc-16.2.0
riscv                 randconfig-1001-20261207    gcc-13.5.0
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261206    gcc-16.2.0
s390                  randconfig-1000-20261207    gcc-13.5.0
s390                  randconfig-1001-20261206    gcc-16.2.0
s390                  randconfig-1001-20261207    gcc-13.5.0
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                           lboxre2_defconfig    gcc-16.2.0
sh                           polaris_defconfig    clang-17
sh                    randconfig-1000-20261206    gcc-16.2.0
sh                    randconfig-1000-20261207    gcc-13.5.0
sh                    randconfig-1001-20261206    gcc-16.2.0
sh                    randconfig-1001-20261207    gcc-13.5.0
sh                            sh2007_defconfig    clang-17
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261206    clang-17
sparc                 randconfig-1000-20261207    clang-17
sparc                 randconfig-1001-20261206    clang-17
sparc                 randconfig-1001-20261207    clang-17
sparc                        sparc64_defconfig    gcc-16.2.0
sparc64                           alldefconfig    gcc-16.2.0
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261206    clang-17
sparc64               randconfig-1000-20261207    clang-17
sparc64               randconfig-1001-20261206    clang-17
sparc64               randconfig-1001-20261207    clang-17
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261206    clang-17
um                    randconfig-1000-20261207    clang-17
um                    randconfig-1001-20261206    clang-17
um                    randconfig-1001-20261207    clang-17
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261206    gcc-12
x86_64      buildonly-randconfig-1000-20261207    clang-22
x86_64      buildonly-randconfig-1001-20261206    gcc-12
x86_64      buildonly-randconfig-1001-20261207    clang-22
x86_64      buildonly-randconfig-1002-20261206    gcc-12
x86_64      buildonly-randconfig-1002-20261207    clang-22
x86_64      buildonly-randconfig-1003-20261206    gcc-12
x86_64      buildonly-randconfig-1003-20261207    clang-22
x86_64      buildonly-randconfig-1004-20261206    gcc-12
x86_64      buildonly-randconfig-1004-20261207    clang-22
x86_64      buildonly-randconfig-1005-20261206    gcc-12
x86_64      buildonly-randconfig-1005-20261207    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261207    clang-22
x86_64                randconfig-1001-20261207    clang-22
x86_64                randconfig-1002-20261207    clang-22
x86_64                randconfig-1003-20261207    clang-22
x86_64                randconfig-1004-20261207    clang-22
x86_64                randconfig-1005-20261207    clang-22
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-1000-20261206    clang-17
xtensa                randconfig-1000-20261207    clang-17
xtensa                randconfig-1001-20261206    clang-17
xtensa                randconfig-1001-20261207    clang-17

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
