Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308531;
	b=I6hMAg/oazAq8hCSDa29ecuX0XUIZ6+RdeLeAbyZFTL/r3jMoBbBs2wTKwHrJNOJEJ5p
	 6VVUvVjztFBKqmq/PfDH0GSjzpUZqxoKOaUAHwwT/RH1nP0szjgd3h0QzKrHgJGRXEFKo
	 AJBoxc0gAWG36saeUjM1RlmpvgTPF8iEfrn9cS4EorEBb5xJjxN3gie+0M+gAqPKbEVfg
	 hekMXBMwZ0hMcqoEwCOCRguMbiudFg4p4Y3iilJ9t/8sAIfpUoO5kc0LrWN+EAQpfHZDs
	 LzkEc7LxI8vm76d9s4t4GXiLLaQ1pKSTbIrUmzrahAKtCeO3xglDK/HDwqX4SiSCHAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308531;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=6i/CaceMAeuVSA914nH7TlXyDoTrC483ye2QQUlHpzo=;
	b=kWnH/qqJiFRDd2qSZ6L22H+6e4Ip2xMS99XjqSfnUCryw2LFtW3OmNlZ2bI/gGqunooX
	 X20h3wNLahUDHC0QjBLY5WZZ5Or8uEd6U+auOQYO6qyN+MBbLtErDQ5Lxl+2d64/ZhuOf
	 LrseUplrzXGeXG9Iuvk1QOxJYv/+uO6UjzhMpyrj5yG6yMcTIG9HbjfLwHWaR1NueZvCu
	 3JlrMLSOj5b0yX9hUUWdME47weECcnZpr9J0N5FuGIciauyiyZTlclBYx8K8WGuc8JySd
	 Qmh8Iez/tqbZIZn7l6HJnC4Q3WtLkHeNB03nn+PlD5SL48ZKEXawbOhIxTQFEgBjUZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sm7izNUD;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E69A606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E69A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sm7izNUD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796308530; x=1827844530;
  h=date:from:to:cc:subject:message-id;
  bh=6i/CaceMAeuVSA914nH7TlXyDoTrC483ye2QQUlHpzo=;
  b=Sm7izNUDy1ivX41dks1RfiiEgE0EX9WFV8Jh2KfquuLZbuUuIPBZUa6/
   GvzEO9W7Mfd8823U3jYyOIf5wKy3P+EL2geqnntj8pJQ3n84ldKkxVx1B
   wxPHC6I1FnDJTQrZhsQCeegdaBtrZRqq23Qv1U6ugN60q5QAn2KN0cR6x
   fNK8YJ6qo4p6bhZ7MmyneD8H3vIPIzqGlWWvG0Via7ps2a7aC5I5XDxAk
   DsxLMbhRGDmfrmejiLpHHZdUdyBEbo+VISj4TlUgqRgFp5/jLX7RO4Lxq
   jKvNZho2lM3s6tCWBphb6HlGLCGqgYvahRwwkmesD9SvhgqetP2WtbXG8
   Q==;
X-CSE-ConnectionGUID: MT3FdWD2SoeFmt53lF/TPA==
X-CSE-MsgGUID: KGR7vfB4TouOSUSIBuM7lA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5265916"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5265916"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:35:14 -0800
X-CSE-ConnectionGUID: LnjlMUn0TwSa0b2XDqCPWQ==
X-CSE-MsgGUID: X48CEl4GTDSS4Y2+ed23/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14139917"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 03 Dec 2026 06:35:13 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ7tu-00000001hvG-19N3;
	Thu, 03 Dec 2026 14:35:10 +0000
Date: Thu, 03 Dec 2026 22:35:08 +0800
From: kernel test robot <lkp@intel.com>
To: "x86-ml" <x86@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [tip:x86:urgent] BUILD SUCCESS
 a7505e93b280feef120376e17e0c7fd2839c2f42
Message-ID: <20261203223508.2GMeubhk-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git x86/urgent
branch HEAD: a7505e93b280feef120376e17e0c7fd2839c2f42  x86/sev: Handle DR7 accesses in the #VC handler after GHCB teardown

elapsed time: 829m

configs tested: 588
configs skipped: 211

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261202    gcc-11.5.0
alpha                 randconfig-2000-20261203    gcc-8.5.0
alpha                 randconfig-2001-20261202    gcc-11.5.0
alpha                 randconfig-2001-20261203    gcc-8.5.0
alpha                 randconfig-2200-20261202    gcc-8.5.0  smatch
alpha                 randconfig-2200-20261203    gcc-8.5.0  smatch
alpha                randconfig-r2100-20261202    gcc-8.5.0  cocci
alpha                randconfig-r2102-20261202    gcc-10.5.0 cocci
alpha                randconfig-r2103-20261202    clang-24   cocci
alpha                randconfig-r2108-20261202    gcc-16.2.0 cocci
alpha                randconfig-r2109-20261202    gcc-16.2.0 cocci
alpha                randconfig-r2303-20261202    gcc-8.5.0  sparse
alpha                randconfig-r2305-20261202    gcc-9.5.0  sparse
alpha                randconfig-r2308-20261202    gcc-9.5.0  sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261203    gcc-8.5.0
arc                   randconfig-1001-20261203    gcc-8.5.0
arc                   randconfig-2000-20261202    gcc-8.5.0
arc                   randconfig-2000-20261203    gcc-12.5.0
arc                   randconfig-2001-20261202    gcc-8.5.0
arc                   randconfig-2001-20261203    gcc-12.5.0
arc                   randconfig-2002-20261202    gcc-8.5.0
arc                   randconfig-2002-20261203    gcc-12.5.0
arc                   randconfig-2003-20261202    gcc-8.5.0
arc                   randconfig-2003-20261203    gcc-12.5.0
arc                   randconfig-2004-20261202    gcc-8.5.0
arc                   randconfig-2004-20261203    gcc-12.5.0
arc                   randconfig-2005-20261202    gcc-8.5.0
arc                   randconfig-2005-20261203    gcc-12.5.0
arc                   randconfig-2200-20261202    gcc-8.5.0  smatch
arc                   randconfig-2200-20261203    gcc-8.5.0  smatch
arc                  randconfig-r2100-20261202    gcc-12.5.0 cocci
arc                  randconfig-r2109-20261202    clang-22   cocci
arc                  randconfig-r2109-20261202    gcc-16.2.0 cocci
arc                  randconfig-r2109-20261202    gcc-8.5.0  cocci
arc                  randconfig-r2110-20261202    gcc-14.4.0 cocci
arc                  randconfig-r2302-20261202    gcc-8.5.0  sparse
arc                  randconfig-r2303-20261202    clang-18   sparse
arc                  randconfig-r2305-20261202    clang-18   sparse
arc                  randconfig-r2306-20261202    gcc-8.5.0  sparse
arc                  randconfig-r2308-20261202    clang-24   sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                   randconfig-1000-20261203    gcc-8.5.0
arm                   randconfig-1001-20261203    gcc-8.5.0
arm                   randconfig-1002-20261203    gcc-8.5.0
arm                   randconfig-1003-20261203    gcc-8.5.0
arm                   randconfig-2000-20261202    gcc-13.5.0
arm                   randconfig-2001-20261202    gcc-13.5.0
arm                   randconfig-2002-20261202    gcc-13.5.0
arm                   randconfig-2200-20261202    gcc-8.5.0  smatch
arm                   randconfig-2200-20261203    clang-24   smatch
arm                  randconfig-r2100-20261202    clang-24   cocci
arm                  randconfig-r2101-20261202    clang-24   cocci
arm                  randconfig-r2103-20261202    clang-19   cocci
arm                  randconfig-r2104-20261202    gcc-8.5.0  cocci
arm                  randconfig-r2105-20261202    gcc-8.5.0  cocci
arm                  randconfig-r2106-20261202    gcc-12.5.0 cocci
arm                  randconfig-r2106-20261202    gcc-16.2.0 cocci
arm                  randconfig-r2106-20261203    gcc-13.5.0 cocci
arm                  randconfig-r2108-20261202    clang-24   cocci
arm                  randconfig-r2300-20261202    gcc-8.5.0  sparse
arm                  randconfig-r2301-20261202    gcc-8.5.0  sparse
arm                  randconfig-r2302-20261202    gcc-14     sparse
arm                  randconfig-r2306-20261202    gcc-11.5.0 sparse
arm                  randconfig-r2307-20261202    clang-24   sparse
arm                  randconfig-r2307-20261202    gcc-9.5.0  sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261202    gcc-13.5.0
arm64                 randconfig-2001-20261202    gcc-13.5.0
arm64                 randconfig-2002-20261202    gcc-13.5.0
arm64                 randconfig-2200-20261202    clang-19   smatch
arm64                randconfig-r2101-20261202    gcc-12.5.0 cocci
arm64                randconfig-r2102-20261202    clang-24   cocci
arm64                randconfig-r2103-20261202    clang-24   cocci
arm64                randconfig-r2304-20261202    gcc-8.5.0  sparse
arm64                randconfig-r2305-20261202    gcc-11.5.0 sparse
arm64                randconfig-r2305-20261202    gcc-8.5.0  sparse
arm64                randconfig-r2310-20261202    gcc-9.5.0  sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261202    clang-24
csky                  randconfig-2001-20261202    clang-24
csky                  randconfig-2200-20261202    gcc-16.2.0 smatch
csky                  randconfig-2200-20261203    gcc-10.5.0 smatch
csky                 randconfig-r2100-20261202    clang-19   cocci
csky                 randconfig-r2103-20261202    gcc-14.4.0 cocci
csky                 randconfig-r2106-20261202    gcc-8.5.0  cocci
csky                 randconfig-r2107-20261202    gcc-16.2.0 cocci
csky                 randconfig-r2108-20261202    gcc-12.5.0 cocci
csky                 randconfig-r2110-20261202    gcc-8.5.0  cocci
csky                 randconfig-r2111-20261202    gcc-16.2.0 cocci
csky                 randconfig-r2300-20261202    gcc-11.5.0 sparse
csky                 randconfig-r2302-20261202    gcc-11.5.0 sparse
csky                 randconfig-r2303-20261202    gcc-11.5.0 sparse
csky                 randconfig-r2308-20261202    gcc-11.5.0 sparse
csky                 randconfig-r2309-20261202    gcc-16.2.0 sparse
csky                 randconfig-r2311-20261202    gcc-8.5.0  sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261203    gcc-11.5.0
hexagon               randconfig-1001-20261203    gcc-11.5.0
hexagon               randconfig-2000-20261202    clang-24
hexagon               randconfig-2001-20261202    clang-24
hexagon               randconfig-2200-20261202    clang-17   smatch
hexagon               randconfig-2200-20261203    clang-17   smatch
hexagon              randconfig-r2100-20261202    gcc-14.4.0 cocci
hexagon              randconfig-r2101-20261202    clang-19   cocci
hexagon              randconfig-r2102-20261202    clang-24   cocci
hexagon              randconfig-r2102-20261202    gcc-8.5.0  cocci
hexagon              randconfig-r2104-20261202    clang-24   cocci
hexagon              randconfig-r2105-20261202    gcc-14.4.0 cocci
hexagon              randconfig-r2107-20261202    clang-24   cocci
hexagon              randconfig-r2110-20261202    gcc-16.2.0 cocci
hexagon              randconfig-r2111-20261202    clang-24   cocci
hexagon              randconfig-r2111-20261202    gcc-12.5.0 cocci
hexagon              randconfig-r2111-20261202    gcc-16.2.0 cocci
hexagon              randconfig-r2302-20261202    clang-22   sparse
hexagon              randconfig-r2305-20261202    gcc-8.5.0  sparse
hexagon              randconfig-r2308-20261202    clang-24   sparse
hexagon              randconfig-r2311-20261202    gcc-9.5.0  sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261203    clang-22
i386        buildonly-randconfig-1001-20261203    clang-22
i386        buildonly-randconfig-1002-20261203    clang-22
i386        buildonly-randconfig-1003-20261203    clang-22
i386        buildonly-randconfig-1004-20261203    clang-22
i386        buildonly-randconfig-1005-20261203    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261203    clang-22
i386                  randconfig-1001-20261203    clang-22
i386                  randconfig-1002-20261203    clang-22
i386                  randconfig-1003-20261203    clang-22
i386                  randconfig-1004-20261203    clang-22
i386                  randconfig-1005-20261203    clang-22
i386                  randconfig-1006-20261203    clang-22
i386                  randconfig-2000-20261202    gcc-14
i386                  randconfig-2001-20261202    gcc-14
i386                  randconfig-2002-20261202    gcc-14
i386                  randconfig-2003-20261202    gcc-14
i386                  randconfig-2004-20261202    gcc-14
i386                  randconfig-2005-20261202    gcc-14
i386                  randconfig-2100-20261202    clang-22   cocci
i386                  randconfig-2101-20261202    clang-22   cocci
i386                  randconfig-2102-20261202    clang-22   cocci
i386                  randconfig-2103-20261202    clang-22   cocci
i386                  randconfig-2104-20261202    clang-22   cocci
i386                  randconfig-2105-20261202    clang-22   cocci
i386                  randconfig-2200-20261202    clang-22   smatch
i386                  randconfig-2300-20261202    gcc-14     sparse
i386                  randconfig-2301-20261202    gcc-14     sparse
i386                  randconfig-2302-20261202    gcc-14     sparse
i386                 randconfig-r2100-20261202    gcc-13     cocci
i386                 randconfig-r2101-20261202    gcc-13     cocci
i386                 randconfig-r2102-20261202    clang-19   cocci
i386                 randconfig-r2102-20261202    clang-22   cocci
i386                 randconfig-r2104-20261202    gcc-10.5.0 cocci
i386                 randconfig-r2105-20261202    clang-22   cocci
i386                 randconfig-r2105-20261202    gcc-10.5.0 cocci
i386                 randconfig-r2105-20261202    gcc-8.5.0  cocci
i386                 randconfig-r2107-20261202    clang-22   cocci
i386                 randconfig-r2111-20261203    gcc-13.5.0 cocci
i386                 randconfig-r2303-20261202    gcc-14     sparse
i386                 randconfig-r2307-20261202    gcc-14     sparse
i386                 randconfig-r2308-20261202    gcc-13.5.0 sparse
i386                 randconfig-r2308-20261202    gcc-16.2.0 sparse
i386                 randconfig-r2309-20261202    gcc-9.5.0  sparse
i386                 randconfig-r2310-20261202    gcc-13.5.0 sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261203    gcc-11.5.0
loongarch             randconfig-1001-20261203    gcc-11.5.0
loongarch             randconfig-2000-20261202    clang-24
loongarch             randconfig-2000-20261203    gcc-16.2.0
loongarch             randconfig-2001-20261202    clang-24
loongarch             randconfig-2001-20261203    gcc-16.2.0
loongarch             randconfig-2200-20261202    clang-18   smatch
loongarch             randconfig-2200-20261203    clang-24   smatch
loongarch            randconfig-r2100-20261202    clang-24   cocci
loongarch            randconfig-r2103-20261202    clang-22   cocci
loongarch            randconfig-r2106-20261202    gcc-10.5.0 cocci
loongarch            randconfig-r2106-20261202    gcc-16.2.0 cocci
loongarch            randconfig-r2300-20261202    gcc-8.5.0  sparse
loongarch            randconfig-r2300-20261202    gcc-9.5.0  sparse
loongarch            randconfig-r2301-20261202    gcc-9.5.0  sparse
loongarch            randconfig-r2303-20261202    gcc-11.5.0 sparse
loongarch            randconfig-r2303-20261202    gcc-9.5.0  sparse
loongarch            randconfig-r2305-20261202    gcc-11.5.0 sparse
loongarch            randconfig-r2310-20261202    gcc-16.2.0 sparse
loongarch            randconfig-r2310-20261202    gcc-8.5.0  sparse
loongarch            randconfig-r2311-20261202    gcc-13.5.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                        m5249evb_defconfig    gcc-11.5.0
m68k                  randconfig-2000-20261202    gcc-11.5.0
m68k                  randconfig-2000-20261203    gcc-8.5.0
m68k                  randconfig-2001-20261202    gcc-11.5.0
m68k                  randconfig-2001-20261203    gcc-8.5.0
m68k                  randconfig-2200-20261202    gcc-8.5.0  smatch
m68k                  randconfig-2200-20261203    gcc-11.5.0 smatch
m68k                 randconfig-r2101-20261202    gcc-8.5.0  cocci
m68k                 randconfig-r2103-20261202    gcc-13     cocci
m68k                 randconfig-r2103-20261202    gcc-8.5.0  cocci
m68k                 randconfig-r2108-20261202    gcc-11.5.0 cocci
m68k                 randconfig-r2303-20261202    clang-22   sparse
m68k                 randconfig-r2306-20261202    clang-24   sparse
m68k                 randconfig-r2310-20261202    gcc-8.5.0  sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261202    gcc-11.5.0
microblaze            randconfig-2000-20261203    gcc-8.5.0
microblaze            randconfig-2001-20261202    gcc-11.5.0
microblaze            randconfig-2001-20261203    gcc-8.5.0
microblaze            randconfig-2200-20261203    gcc-8.5.0  smatch
microblaze           randconfig-r2102-20261202    gcc-13     cocci
microblaze           randconfig-r2109-20261202    gcc-11.5.0 cocci
microblaze           randconfig-r2109-20261202    gcc-8.5.0  cocci
microblaze           randconfig-r2110-20261202    gcc-10.5.0 cocci
microblaze           randconfig-r2304-20261202    gcc-11.5.0 sparse
microblaze           randconfig-r2305-20261202    clang-24   sparse
microblaze           randconfig-r2308-20261202    gcc-8.5.0  sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                         bcm47xx_defconfig    gcc-11.5.0
mips                         bcm63xx_defconfig    gcc-11.5.0
mips                            ip30_defconfig    gcc-11.5.0
mips                  randconfig-2000-20261202    gcc-13.5.0
mips                  randconfig-2000-20261203    gcc-16.2.0
mips                  randconfig-2001-20261202    gcc-13.5.0
mips                  randconfig-2001-20261203    gcc-16.2.0
mips                  randconfig-2002-20261202    gcc-13.5.0
mips                  randconfig-2002-20261203    gcc-16.2.0
mips                  randconfig-2200-20261202    gcc-8.5.0  smatch
mips                  randconfig-2200-20261203    clang-17   smatch
mips                 randconfig-r2100-20261202    gcc-8.5.0  cocci
mips                 randconfig-r2106-20261202    gcc-11.5.0 cocci
mips                 randconfig-r2109-20261202    gcc-16.2.0 cocci
mips                 randconfig-r2109-20261203    gcc-13.5.0 cocci
mips                 randconfig-r2110-20261202    gcc-16.2.0 cocci
mips                 randconfig-r2311-20261202    gcc-16.2.0 sparse
nios2                             alldefconfig    gcc-11.5.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261203    gcc-11.5.0
nios2                 randconfig-1001-20261203    gcc-11.5.0
nios2                 randconfig-2000-20261202    clang-24
nios2                 randconfig-2000-20261203    gcc-16.2.0
nios2                 randconfig-2001-20261202    clang-24
nios2                 randconfig-2001-20261203    gcc-16.2.0
nios2                 randconfig-2200-20261202    gcc-11.5.0 smatch
nios2                randconfig-r2101-20261202    gcc-10.5.0 cocci
nios2                randconfig-r2106-20261202    gcc-14.4.0 cocci
nios2                randconfig-r2110-20261202    gcc-11.5.0 cocci
nios2                randconfig-r2111-20261202    gcc-16.2.0 cocci
nios2                randconfig-r2301-20261202    clang-24   sparse
nios2                randconfig-r2302-20261202    gcc-11.5.0 sparse
nios2                randconfig-r2306-20261202    clang-24   sparse
nios2                randconfig-r2309-20261202    gcc-11.5.0 sparse
nios2                randconfig-r2311-20261202    clang-24   sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261202    gcc-13.5.0
openrisc              randconfig-2000-20261203    gcc-16.2.0
openrisc              randconfig-2001-20261202    gcc-13.5.0
openrisc              randconfig-2001-20261203    gcc-16.2.0
openrisc              randconfig-2002-20261202    gcc-13.5.0
openrisc              randconfig-2002-20261203    gcc-16.2.0
openrisc              randconfig-2200-20261202    gcc-15.3.0 smatch
openrisc              randconfig-2200-20261203    gcc-16.2.0 smatch
openrisc             randconfig-r2100-20261202    gcc-10.5.0 cocci
openrisc             randconfig-r2101-20261202    clang-24   cocci
openrisc             randconfig-r2106-20261202    gcc-16.2.0 cocci
openrisc             randconfig-r2107-20261202    gcc-16.2.0 cocci
openrisc             randconfig-r2108-20261202    clang-22   cocci
openrisc             randconfig-r2110-20261202    clang-22   cocci
openrisc             randconfig-r2300-20261202    clang-18   sparse
openrisc             randconfig-r2303-20261202    gcc-16.2.0 sparse
openrisc             randconfig-r2308-20261202    gcc-9.5.0  sparse
openrisc             randconfig-r2309-20261202    clang-24   sparse
openrisc             randconfig-r2309-20261202    gcc-8.5.0  sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261203    gcc-8.5.0
parisc                randconfig-1001-20261203    gcc-8.5.0
parisc                randconfig-2000-20261202    clang-24
parisc                randconfig-2000-20261203    gcc-16.2.0
parisc                randconfig-2001-20261202    clang-24
parisc                randconfig-2001-20261203    gcc-16.2.0
parisc                randconfig-2200-20261202    gcc-9.5.0  smatch
parisc               randconfig-r2103-20261202    gcc-8.5.0  cocci
parisc               randconfig-r2108-20261202    gcc-8.5.0  cocci
parisc               randconfig-r2109-20261202    gcc-14.4.0 cocci
parisc               randconfig-r2111-20261202    gcc-10.5.0 cocci
parisc               randconfig-r2302-20261202    gcc-9.5.0  sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                  linkstation_defconfig    gcc-11.5.0
powerpc                  mpc8313_rdb_defconfig    gcc-11.5.0
powerpc               randconfig-1000-20261203    gcc-8.5.0
powerpc               randconfig-1001-20261203    gcc-8.5.0
powerpc               randconfig-2000-20261202    gcc-8.5.0
powerpc               randconfig-2001-20261202    gcc-8.5.0
powerpc               randconfig-2002-20261202    gcc-8.5.0
powerpc               randconfig-2200-20261202    clang-18   smatch
powerpc              randconfig-r2102-20261202    clang-24   cocci
powerpc              randconfig-r2103-20261202    gcc-12.5.0 cocci
powerpc              randconfig-r2104-20261202    gcc-14.4.0 cocci
powerpc              randconfig-r2107-20261202    gcc-16.2.0 cocci
powerpc              randconfig-r2301-20261202    gcc-16.2.0 sparse
powerpc              randconfig-r2303-20261202    clang-24   sparse
powerpc              randconfig-r2304-20261202    clang-22   sparse
powerpc              randconfig-r2304-20261202    gcc-11.5.0 sparse
powerpc              randconfig-r2304-20261202    gcc-16.2.0 sparse
powerpc              randconfig-r2304-20261202    gcc-8.5.0  sparse
powerpc              randconfig-r2306-20261202    gcc-8.5.0  sparse
powerpc              randconfig-r2307-20261202    gcc-8.5.0  sparse
powerpc64             randconfig-1000-20261203    gcc-8.5.0
powerpc64             randconfig-1001-20261203    gcc-8.5.0
powerpc64             randconfig-2000-20261202    gcc-8.5.0
powerpc64             randconfig-2001-20261202    gcc-8.5.0
powerpc64             randconfig-2002-20261202    gcc-8.5.0
powerpc64             randconfig-2200-20261202    clang-17   smatch
powerpc64            randconfig-r2102-20261202    gcc-8.5.0  cocci
powerpc64            randconfig-r2104-20261202    clang-19   cocci
powerpc64            randconfig-r2104-20261202    gcc-12.5.0 cocci
powerpc64            randconfig-r2107-20261202    gcc-12.5.0 cocci
powerpc64            randconfig-r2111-20261202    gcc-16.2.0 cocci
powerpc64            randconfig-r2301-20261202    gcc-14     sparse
powerpc64            randconfig-r2301-20261202    gcc-8.5.0  sparse
powerpc64            randconfig-r2304-20261202    gcc-9.5.0  sparse
powerpc64            randconfig-r2306-20261202    gcc-9.5.0  sparse
powerpc64            randconfig-r2309-20261202    gcc-13.5.0 sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261203    gcc-13.5.0
riscv                 randconfig-1001-20261203    gcc-13.5.0
riscv                 randconfig-2000-20261202    clang-24
riscv                 randconfig-2001-20261202    clang-24
riscv                 randconfig-2002-20261202    clang-24
riscv                 randconfig-2003-20261202    clang-24
riscv                 randconfig-2004-20261202    clang-24
riscv                 randconfig-2005-20261202    clang-24
riscv                 randconfig-2200-20261202    gcc-14.4.0 smatch
riscv                randconfig-r2104-20261202    clang-24   cocci
riscv                randconfig-r2105-20261202    clang-24   cocci
riscv                randconfig-r2105-20261202    gcc-13     cocci
riscv                randconfig-r2108-20261202    gcc-10.5.0 cocci
riscv                randconfig-r2109-20261202    clang-24   cocci
riscv                randconfig-r2109-20261202    gcc-10.5.0 cocci
riscv                randconfig-r2110-20261202    clang-24   cocci
riscv                randconfig-r2110-20261202    gcc-16.2.0 cocci
riscv                randconfig-r2302-20261202    clang-18   sparse
riscv                randconfig-r2304-20261202    clang-24   sparse
riscv                randconfig-r2310-20261202    clang-24   sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261203    gcc-13.5.0
s390                  randconfig-1001-20261203    gcc-13.5.0
s390                  randconfig-2000-20261202    clang-21
s390                  randconfig-2000-20261203    gcc-11.5.0
s390                  randconfig-2001-20261202    clang-21
s390                  randconfig-2001-20261203    gcc-11.5.0
s390                  randconfig-2002-20261202    clang-21
s390                  randconfig-2002-20261203    gcc-11.5.0
s390                  randconfig-2003-20261202    clang-21
s390                  randconfig-2003-20261203    gcc-11.5.0
s390                  randconfig-2004-20261202    clang-21
s390                  randconfig-2004-20261203    gcc-11.5.0
s390                  randconfig-2005-20261202    clang-21
s390                  randconfig-2005-20261203    gcc-11.5.0
s390                  randconfig-2200-20261202    gcc-10.5.0 smatch
s390                  randconfig-2200-20261203    clang-17   smatch
s390                 randconfig-r2101-20261202    clang-22   cocci
s390                 randconfig-r2102-20261202    gcc-14.4.0 cocci
s390                 randconfig-r2107-20261202    gcc-14.4.0 cocci
s390                 randconfig-r2107-20261202    gcc-16.2.0 cocci
s390                 randconfig-r2108-20261202    gcc-16.2.0 cocci
s390                 randconfig-r2111-20261202    gcc-11.5.0 cocci
s390                 randconfig-r2111-20261202    gcc-8.5.0  cocci
s390                 randconfig-r2300-20261202    gcc-8.5.0  sparse
s390                 randconfig-r2301-20261202    clang-18   sparse
s390                 randconfig-r2305-20261202    gcc-16.2.0 sparse
s390                 randconfig-r2307-20261202    gcc-11.5.0 sparse
s390                 randconfig-r2308-20261202    gcc-8.5.0  sparse
s390                 randconfig-r2311-20261202    clang-24   sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                    randconfig-1000-20261203    gcc-13.5.0
sh                    randconfig-1001-20261203    gcc-13.5.0
sh                    randconfig-2000-20261202    gcc-16.2.0
sh                    randconfig-2000-20261203    gcc-12.5.0
sh                    randconfig-2001-20261202    gcc-16.2.0
sh                    randconfig-2001-20261203    gcc-12.5.0
sh                    randconfig-2002-20261202    gcc-16.2.0
sh                    randconfig-2002-20261203    gcc-12.5.0
sh                    randconfig-2003-20261202    gcc-16.2.0
sh                    randconfig-2003-20261203    gcc-12.5.0
sh                    randconfig-2004-20261202    gcc-16.2.0
sh                    randconfig-2004-20261203    gcc-12.5.0
sh                    randconfig-2005-20261202    gcc-16.2.0
sh                    randconfig-2005-20261203    gcc-12.5.0
sh                    randconfig-2200-20261202    gcc-15.3.0 smatch
sh                    randconfig-2200-20261203    gcc-10.5.0 smatch
sh                   randconfig-r2105-20261202    clang-22   cocci
sh                   randconfig-r2107-20261202    gcc-10.5.0 cocci
sh                   randconfig-r2108-20261202    gcc-14.4.0 cocci
sh                   randconfig-r2300-20261202    clang-24   sparse
sh                   randconfig-r2305-20261202    clang-22   sparse
sh                   randconfig-r2308-20261202    gcc-14     sparse
sh                   randconfig-r2308-20261202    gcc-8.5.0  sparse
sh                   randconfig-r2309-20261202    clang-24   sparse
sh                   randconfig-r2309-20261202    gcc-9.5.0  sparse
sh                   randconfig-r2310-20261202    gcc-11.5.0 sparse
sh                            se7206_defconfig    gcc-11.5.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261202    gcc-14
sparc                 randconfig-2000-20261203    clang-24
sparc                 randconfig-2001-20261202    gcc-14
sparc                 randconfig-2001-20261203    clang-24
sparc                 randconfig-2200-20261202    gcc-11.5.0 smatch
sparc                 randconfig-2200-20261203    gcc-14.4.0 smatch
sparc                randconfig-r2104-20261202    clang-24   cocci
sparc                randconfig-r2111-20261202    gcc-8.5.0  cocci
sparc                randconfig-r2301-20261202    clang-22   sparse
sparc                randconfig-r2301-20261202    gcc-8.5.0  sparse
sparc                randconfig-r2302-20261202    clang-24   sparse
sparc                randconfig-r2306-20261202    gcc-14     sparse
sparc                randconfig-r2307-20261202    gcc-13.5.0 sparse
sparc                randconfig-r2311-20261202    gcc-8.5.0  sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261202    gcc-14
sparc64               randconfig-2000-20261203    clang-24
sparc64               randconfig-2001-20261202    gcc-14
sparc64               randconfig-2001-20261203    clang-24
sparc64               randconfig-2200-20261202    gcc-8.5.0  smatch
sparc64              randconfig-r2100-20261202    clang-24   cocci
sparc64              randconfig-r2103-20261202    clang-24   cocci
sparc64              randconfig-r2104-20261202    clang-22   cocci
sparc64              randconfig-r2104-20261202    gcc-8.5.0  cocci
sparc64              randconfig-r2105-20261202    clang-19   cocci
sparc64              randconfig-r2105-20261202    clang-24   cocci
sparc64              randconfig-r2105-20261202    gcc-12.5.0 cocci
sparc64              randconfig-r2106-20261202    clang-24   cocci
sparc64              randconfig-r2108-20261203    gcc-13.5.0 cocci
sparc64              randconfig-r2110-20261203    gcc-13.5.0 cocci
sparc64              randconfig-r2304-20261202    clang-18   sparse
sparc64              randconfig-r2306-20261202    gcc-8.5.0  sparse
sparc64              randconfig-r2307-20261202    gcc-9.5.0  sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261202    gcc-14
um                    randconfig-2000-20261203    clang-24
um                    randconfig-2001-20261202    gcc-14
um                    randconfig-2001-20261203    clang-24
um                    randconfig-2200-20261202    gcc-12     smatch
um                    randconfig-2200-20261203    clang-18   smatch
um                   randconfig-r2100-20261202    clang-22   cocci
um                   randconfig-r2101-20261202    gcc-14.4.0 cocci
um                   randconfig-r2103-20261202    clang-22   cocci
um                   randconfig-r2103-20261202    gcc-10.5.0 cocci
um                   randconfig-r2105-20261202    clang-24   cocci
um                   randconfig-r2107-20261202    gcc-8.5.0  cocci
um                   randconfig-r2109-20261202    gcc-12.5.0 cocci
um                   randconfig-r2110-20261202    gcc-8.5.0  cocci
um                   randconfig-r2111-20261202    gcc-14.4.0 cocci
um                   randconfig-r2301-20261202    gcc-11.5.0 sparse
um                   randconfig-r2304-20261202    clang-18   sparse
um                   randconfig-r2305-20261202    clang-18   sparse
um                   randconfig-r2307-20261202    gcc-16.2.0 sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261203    gcc-13
x86_64      buildonly-randconfig-1001-20261203    gcc-13
x86_64      buildonly-randconfig-1002-20261203    gcc-13
x86_64      buildonly-randconfig-1003-20261203    gcc-13
x86_64      buildonly-randconfig-1004-20261203    gcc-13
x86_64      buildonly-randconfig-1005-20261203    gcc-13
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261203    clang-22
x86_64                randconfig-1001-20261203    clang-22
x86_64                randconfig-1002-20261203    clang-22
x86_64                randconfig-1003-20261203    clang-22
x86_64                randconfig-1004-20261203    clang-22
x86_64                randconfig-1005-20261203    clang-22
x86_64                randconfig-2000-20261202    clang-22
x86_64                randconfig-2001-20261202    clang-22
x86_64                randconfig-2002-20261202    clang-22
x86_64                randconfig-2003-20261202    clang-22
x86_64                randconfig-2004-20261202    clang-22
x86_64                randconfig-2005-20261202    clang-22
x86_64                randconfig-2100-20261202    clang-22   cocci
x86_64                randconfig-2101-20261202    clang-22   cocci
x86_64                randconfig-2102-20261202    clang-22   cocci
x86_64                randconfig-2103-20261202    clang-22   cocci
x86_64                randconfig-2104-20261202    clang-22   cocci
x86_64                randconfig-2105-20261202    clang-22   cocci
x86_64                randconfig-2200-20261202    clang-22   smatch
x86_64                randconfig-2200-20261203    gcc-14     smatch
x86_64                randconfig-2300-20261202    gcc-14     sparse
x86_64                randconfig-2301-20261202    gcc-14     sparse
x86_64                randconfig-2302-20261202    gcc-14     sparse
x86_64               randconfig-r2100-20261202    clang-22   cocci
x86_64               randconfig-r2101-20261202    clang-22   cocci
x86_64               randconfig-r2102-20261202    clang-22   cocci
x86_64               randconfig-r2104-20261202    gcc-13     cocci
x86_64               randconfig-r2106-20261202    clang-22   cocci
x86_64               randconfig-r2106-20261202    gcc-16.2.0 cocci
x86_64               randconfig-r2107-20261203    gcc-13.5.0 cocci
x86_64               randconfig-r2110-20261202    gcc-12.5.0 cocci
x86_64               randconfig-r2111-20261202    clang-22   cocci
x86_64               randconfig-r2300-20261202    clang-22   sparse
x86_64               randconfig-r2302-20261202    gcc-8.5.0  sparse
x86_64               randconfig-r2305-20261202    gcc-14     sparse
x86_64               randconfig-r2305-20261202    gcc-8.5.0  sparse
x86_64               randconfig-r2309-20261202    gcc-14     sparse
x86_64               randconfig-r2309-20261202    gcc-8.5.0  sparse
x86_64               randconfig-r2311-20261202    gcc-11.5.0 sparse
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
xtensa                randconfig-2000-20261202    clang-24
xtensa                randconfig-2001-20261202    clang-24
xtensa                randconfig-2200-20261202    gcc-9.5.0  smatch
xtensa                randconfig-2200-20261203    gcc-12.5.0 smatch
xtensa               randconfig-r2101-20261202    gcc-8.5.0  cocci
xtensa               randconfig-r2102-20261202    gcc-12.5.0 cocci
xtensa               randconfig-r2106-20261202    gcc-8.5.0  cocci
xtensa               randconfig-r2107-20261202    gcc-11.5.0 cocci
xtensa               randconfig-r2108-20261202    gcc-16.2.0 cocci
xtensa               randconfig-r2108-20261202    gcc-8.5.0  cocci
xtensa               randconfig-r2110-20261202    gcc-16.2.0 cocci
xtensa               randconfig-r2300-20261202    gcc-16.2.0 sparse
xtensa               randconfig-r2301-20261202    clang-18   sparse
xtensa               randconfig-r2302-20261202    gcc-16.2.0 sparse
xtensa               randconfig-r2303-20261202    clang-18   sparse
xtensa               randconfig-r2306-20261202    gcc-16.2.0 sparse
xtensa               randconfig-r2306-20261202    gcc-9.5.0  sparse
xtensa               randconfig-r2307-20261202    clang-24   sparse
xtensa               randconfig-r2307-20261202    gcc-8.5.0  sparse
xtensa               randconfig-r2310-20261202    gcc-8.5.0  sparse
xtensa               randconfig-r2311-20261202    gcc-9.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
