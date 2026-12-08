Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708661;
	b=ryynBv+nAYuGTbLhq21YzZqvZ++F0fzNYNqP6cDJtL4PMX2O7I9riRG/0LiiZPUllwKB
	 ssTukZrBh2rHgSEEgOZ0ADaRS4sS4HS0r7YQvUDFziweVRae/59JWI6t0MdozR0mMeQRd
	 IpN48OjJYgMbSFutdSVALbMsaPog5dgFz8XcdsMqPff4r6aiaIVfx0tsHyrbu6n/d/WYM
	 p8lLaqrSlV5KOCCJq8q+vI0T36UKtiesoGJg+H80BXKROrFgRyl96E11x4SmbCFWOTyCY
	 uW7mbAipWRwdTXjGPwQSJDfleqvf/K/C8cZ+Q/KljC7NmIo4BpcoGMipva/CqAJdCJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708661;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=4kEg30jAg5KMFtX8PgNlMVk5dTltzbMMEB4f0w6If8w=;
	b=3DRqBun0baMon2hAyy8eaxFbs01bjhkC80lMM/+4i5bWYK3z126LJO7jQzULLr/txwQb
	 qRx9TfvyNZEf01OvCNPtiGQayuWlk/6qeg0ou7PGIcR0Sh0R2to3M8aZhKkYTCiL99yrw
	 scKSdWr+sZAH+r4pmY8Ri6C7kK9J/taotm4ezNItddjplNfTdobStmGl+v9QqbNPPZew/
	 AkzINKXFcjjuLjwth/hyyHcPJVZk4OZtuiIguKGB2wufBVWtUYVyc/XLhMJLabnCooSeZ
	 pYGzSi0mdy55uCNls4wC+rncwqconrIJ8H737+zKnQHM9l0+5RpUcg5/GzLU/yQadeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GisUjqFp;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E6B606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 05:44:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E6B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GisUjqFp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796708660; x=1828244660;
  h=date:from:to:cc:subject:message-id;
  bh=4kEg30jAg5KMFtX8PgNlMVk5dTltzbMMEB4f0w6If8w=;
  b=GisUjqFpCvPZDWOYzzomzfteGT0o6tIk9peTgwykhiQk1PcWHgF/gftN
   IgBEMzL0q/D/nWLHK2DuzxHqA7L6avcsJc9h0KGHeMYQhgK79fo5hj8O0
   3Vfy4Q0BSZXbc25aqz+cJoYeeKYoAuvvMMCSA6kT2FYRyd2+ufPnTIgIT
   WZUxtxar/N8PnjqTZjE/PVXAQy6GyMjp8YxitCfvURTm5l1Ln/aQgxGaC
   VvkI3H0s3Yp9ziYNwEe2tIvV6RoeyetFuIzpz3Pom2xvpVkxeJgkCwbvn
   Gcb509y8XYr8CteUF/YLM1INgj6Xr6gfcZX2dLNEcODR7UPszyduEJnDh
   Q==;
X-CSE-ConnectionGUID: JaXWgQsOSGK2jabuBGFO/w==
X-CSE-MsgGUID: HTYCUzN2T+CJ3ny+3YIAQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5650383"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5650383"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 21:44:09 -0800
X-CSE-ConnectionGUID: byjWeg2RQiuMO+S1DerBGg==
X-CSE-MsgGUID: KOC5VaMRRXyw002J61Jspg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15277423"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 07 Dec 2026 21:44:08 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xanzh-00000001rD5-2FHW;
	Tue, 08 Dec 2026 05:44:05 +0000
Date: Tue, 08 Dec 2026 13:43:50 +0800
From: kernel test robot <lkp@intel.com>
To: "x86-ml" <x86@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [tip:sched:core] BUILD SUCCESS
 fb8afe0dd7039fbb9ce328a1ddbedbcfd90840af
Message-ID: <20261208134350.zKLslPJY-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git sched/core
branch HEAD: fb8afe0dd7039fbb9ce328a1ddbedbcfd90840af  selftests/sched: Add a test of SCHED_DEADLINE bandwidth accounting

elapsed time: 1129m

configs tested: 89
configs skipped: 8

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                               allyesconfig    gcc-16.2.0
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261208    clang-22
i386        buildonly-randconfig-1001-20261208    clang-22
i386        buildonly-randconfig-1002-20261208    clang-22
i386        buildonly-randconfig-1003-20261208    clang-22
i386        buildonly-randconfig-1004-20261208    clang-22
i386        buildonly-randconfig-1005-20261208    clang-22
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sparc                              allnoconfig    clang-24
sparc                 randconfig-1000-20261207    clang-17
sparc                 randconfig-1001-20261207    clang-17
sparc64                           allmodconfig    clang-20
sparc64               randconfig-1000-20261207    clang-17
sparc64               randconfig-1001-20261207    clang-17
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                    randconfig-1000-20261207    clang-17
um                    randconfig-1001-20261207    clang-17
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261207    clang-22
x86_64      buildonly-randconfig-1000-20261208    gcc-14
x86_64      buildonly-randconfig-1001-20261207    clang-22
x86_64      buildonly-randconfig-1001-20261208    gcc-14
x86_64      buildonly-randconfig-1002-20261207    clang-22
x86_64      buildonly-randconfig-1002-20261208    gcc-14
x86_64      buildonly-randconfig-1003-20261207    clang-22
x86_64      buildonly-randconfig-1003-20261208    gcc-14
x86_64      buildonly-randconfig-1004-20261207    clang-22
x86_64      buildonly-randconfig-1004-20261208    gcc-14
x86_64      buildonly-randconfig-1005-20261207    clang-22
x86_64      buildonly-randconfig-1005-20261208    gcc-14
x86_64                                   kexec    clang-22
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-1000-20261207    clang-17
xtensa                randconfig-1001-20261207    clang-17

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
