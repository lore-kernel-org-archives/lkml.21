Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693174;
	b=F6DKJ+KFsfE0M7HUE6J832165vffAiZSgu6wE2mxoKaxGKFEP5Tc1JzmW0voGnv3HLRX
	 I4cFOf1HTqpNXsuEo69aGTi0XJpWYlNUpmRV0WaT40QNrEPcLdXy1SwhGzqPM5VSAqBis
	 uEYdL+64DMWNxcXpLbpNNpjOneClf6HrbfdIg16gVQY2SaAlDANtUGTTXYLq1K+A3xOZ9
	 zGAZT0CT/n7Njd4NAkYxbROfoyJdRlxC7X38ERnlIkz+FoEZ6EyINj+OoU4+VPKC0kt+Q
	 yqc0dRAodAqkcrKHZ1DPXFxahri8NY95zJcgAjI6KswC6Y/KQ8p+6mIrMr8b3zmGtmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693174;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=b2ASDLUMoOtFOmFYh4WNgTaYEqP4UUXAUHVAiUhFP+0=;
	b=QYM3BK/sb2TgSFQGDIEUvE/ktha/cV7ee9YCidIK8nhUbjAVy/fu8eqZXQ0bFnUV5tqJ
	 vzHUE16rs8o/PovERtCoGfwBm9XLD8RhrKGFkzhGjxePlzlD75cC1wpw1BksP1L+crqRJ
	 LbBDQhSAxjkjqbHmOYAbJ8Fjau/vTGBAJiCo/XC6H2R1q1xjL4DLWrqfwEc5Y/F67/lu4
	 kjsBm04c6n9a+wQ7HFk2MWT5g7NzOZ5pVb60YI5JGaDKOIzmRHS3C7Krvpk1doqLWFNIR
	 nYXBm8Blw4kE7qUbP1F+O41Jd1SqfGkfLD4lEcrwyrfUoRcKEtMTKJJw4buXtzsE1gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T4fV2+0g;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A57606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A57606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T4fV2+0g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796693173; x=1828229173;
  h=date:from:to:cc:subject:message-id;
  bh=b2ASDLUMoOtFOmFYh4WNgTaYEqP4UUXAUHVAiUhFP+0=;
  b=T4fV2+0g0HXuzyZ2FzKomYRgtMPBuAQDMBYIfbK+8slwEXHnsgtxS5T2
   EZauwei8cca+N0uEwjZQ35V1er68fecMjhFvhabmqxba0CEB+aPbCNbep
   xJeCa+2ofmadbifoAOEnkiLwG1g1MY6DrTZ44sXQtrJtRIY06a0iQrVhn
   EBZoOISWUgYbJDToMq6Ig6yE4NSPoZ6bBEZyos8DOkSnJyMRjfYsUGVpU
   /1rBIYdP78qs87Ca19QUPotjgs2Xo4rKGOKmyQA2aFWWN3baPIA3Nuq6J
   XWDUDqzxSybXYrgaTuEPGRLQoE+oZwS24mT/g70bahGLXl1GMJIxqV8+V
   w==;
X-CSE-ConnectionGUID: eX0GevkRRpu/PUfGz6klOA==
X-CSE-MsgGUID: QDHTjLamSYO/kLunkeE9vg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5547975"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5547975"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 17:26:13 -0800
X-CSE-ConnectionGUID: jjCS1M8USK6nb9uWeEaxCQ==
X-CSE-MsgGUID: LJJalpKTTA+arkItNCihhg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14879176"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 07 Dec 2026 17:26:12 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xajy5-00000001qtN-2vK3;
	Tue, 08 Dec 2026 01:26:09 +0000
Date: Tue, 08 Dec 2026 09:25:40 +0800
From: kernel test robot <lkp@intel.com>
To: "x86-ml" <x86@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [tip:x86:bugs] BUILD SUCCESS
 e4e26d3aaf03b361447cefa1cf4ef0bb08fffdf8
Message-ID: <20261208092540.SXBi4655-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git x86/bugs
branch HEAD: e4e26d3aaf03b361447cefa1cf4ef0bb08fffdf8  x86/cpu: Mark CPUs with BTB context tagging as not affected by VMSCAPE

elapsed time: 946m

configs tested: 83
configs skipped: 82

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arm                                allnoconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386                  randconfig-1000-20261207    gcc-14
i386                  randconfig-1001-20261207    gcc-14
i386                  randconfig-1002-20261207    gcc-14
i386                  randconfig-1003-20261207    gcc-14
i386                  randconfig-1004-20261207    gcc-14
i386                  randconfig-1005-20261207    gcc-14
i386                  randconfig-1006-20261207    gcc-14
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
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
x86_64                             allnoconfig    clang-24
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
