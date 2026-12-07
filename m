Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606132;
	b=cWHk+mpkj/kn0FtN/rWQyLN/vMkDwdM42UXM9PuBbGB4T6dcnKqV+k6qCl4xRIfNtKZI
	 2Z8AybT+GH8pNZPNWfTXZBuFa1aQ+c3riucY1M27kyrqnqdhJF0fwR0qhjHM862WW3Shm
	 xvEsMpIOjwn/KY8gLJa9M/LmUtKcYSb8pRq4+iHh7c+aYJF55YPXMzmNXeIMamwJ7sYUv
	 YStjVzuibAUx/i1sGZmlzVHN7KWP6PcxWj/RZVm2hlitx2DDy5I+Q7X9HDBWa3znrTZKX
	 C2GwxG+GY8b/KSmTcm29kZLapJ6hEnosD3HEKyV3AhTgOhPiu9wnRCNwtA8ASIeGDWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606132;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=8EZLK8sH/I8FTOUVBgeiUAHXDifRgujMKDDsiA024wo=;
	b=DC9BuH0W52Bdwp/B8sMzBm6K9pU3hR6lnpgfSqC7ZdQrSbGx9GGpvqMaPReqorHw8suC
	 3wcIY/bP2EX93RQi1RE2GtrLtn4a6eIWkErsMfmzpdCcY7uTVylF/KB6tIjWfc8SCWlLB
	 ZcEzCwxrYChY7kMet+a8vsToWR67ztFy7Ul/ldOwQsYkUNvZJ+d0qaXNoH5f8U0ex/iY5
	 Qnznn+/o2Vc+7As5xAN7aDmB6mxpTedkFBmoDYOpXPl72FierEpnLm2TAypvOG9Yti7Yo
	 SVPchh4CUO5ElnJkWuEEAxjAjPI7LEzPq/XwndMNBbxiWUkIHuS7nFbzp503SXRP9VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ekqantJO;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41887606A33A
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41887606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ekqantJO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796606133; x=1828142133;
  h=date:from:to:cc:subject:message-id;
  bh=8EZLK8sH/I8FTOUVBgeiUAHXDifRgujMKDDsiA024wo=;
  b=ekqantJOl0C9N1J9NloWRdHAPPFx+xiD2oX9wyOwRwYkXQ9oivpKYj2v
   xx+/VbLrMwL7jl67eApkN6TkBvHA8p1I29JsIq1qYgl+3TCPiICyAgOPZ
   3kpU7W+2yD/RZgnzWwVWzC4J/gar/SQSlC86qATRTu61W7/u9TsM4xC2n
   sbERrdCpueoTG/5qD5azoXoX8w01SKSDV59UDpyn2jdDW4qZ+c+0jv39+
   vylQwdRxJJ0KQA8Ttc60BkR1KtHlti3u5UahhMCJsqqolgjwWu8cVFbvh
   HvUJ8D69+nj8dnJEFrACGay/K5n0kZ+Bq55Kb3MkvV8V3qYh3dDUlYh1t
   g==;
X-CSE-ConnectionGUID: Pcqz1eUTRmSNlmv9ko6vcw==
X-CSE-MsgGUID: GHH6oVbyRCidiXqKdPv8bQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5583955"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5583955"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 17:15:32 -0800
X-CSE-ConnectionGUID: CvQ7oczLRoiPKzMVapnBXA==
X-CSE-MsgGUID: tKDrmXy/QBGwJvD1dR19fA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14380279"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa005.jf.intel.com with ESMTP; 06 Dec 2026 17:15:29 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaNKB-00000001oej-1pWO;
	Mon, 07 Dec 2026 01:15:27 +0000
Date: Mon, 07 Dec 2026 09:15:04 +0800
From: kernel test robot <lkp@intel.com>
To: "x86-ml" <x86@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [tip:sched:urgent] BUILD SUCCESS
 c1fd8d5070db39f6c222ca2c06235313fc972c55
Message-ID: <20261207091504.IpTlblkw-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git sched/urgent
branch HEAD: c1fd8d5070db39f6c222ca2c06235313fc972c55  sched/core: Fix race between set_cpus_allowed_ptr() and CPU hot-plug

elapsed time: 762m

configs tested: 507
configs skipped: 11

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
arc                           axs101_defconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261206    gcc-8.5.0
arc                   randconfig-1000-20261207    gcc-8.5.0
arc                   randconfig-1001-20261206    gcc-8.5.0
arc                   randconfig-1001-20261207    gcc-8.5.0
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
arc                  randconfig-r2107-20261205    gcc-10.5.0 cocci
arc                  randconfig-r2109-20261205    gcc-10.5.0 cocci
arc                  randconfig-r2304-20261205    gcc-12.5.0 sparse
arc                  randconfig-r2309-20261205    gcc-10.5.0 sparse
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
arm                   randconfig-2000-20261205    clang-18
arm                   randconfig-2001-20261205    clang-18
arm                   randconfig-2002-20261205    clang-18
arm                   randconfig-2200-20261205    gcc-8.5.0  smatch
arm                  randconfig-r2105-20261205    clang-18   cocci
arm                  randconfig-r2107-20261205    gcc-10.5.0 cocci
arm                  randconfig-r2108-20261205    clang-24   cocci
arm                  randconfig-r2111-20261205    gcc-16.2.0 cocci
arm                  randconfig-r2300-20261205    gcc-11.5.0 sparse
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
arm64                randconfig-r2102-20261205    clang-21   cocci
arm64                randconfig-r2103-20261205    clang-20   cocci
arm64                randconfig-r2103-20261205    gcc-8.5.0  cocci
arm64                randconfig-r2105-20261205    clang-21   cocci
arm64                randconfig-r2300-20261205    gcc-8.5.0  sparse
arm64                randconfig-r2302-20261205    gcc-11.5.0 sparse
arm64                randconfig-r2305-20261205    gcc-8.5.0  sparse
arm64                randconfig-r2310-20261205    gcc-9.5.0  sparse
arm64                randconfig-r2311-20261205    clang-17   sparse
arm64                randconfig-r2311-20261205    gcc-10.5.0 sparse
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
csky                 randconfig-r2101-20261205    gcc-9.5.0  cocci
csky                 randconfig-r2104-20261205    gcc-8.5.0  cocci
csky                 randconfig-r2108-20261205    gcc-16.2.0 cocci
csky                 randconfig-r2110-20261205    gcc-10.5.0 cocci
csky                 randconfig-r2311-20261205    gcc-9.5.0  sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261206    gcc-10.5.0
hexagon               randconfig-1000-20261207    gcc-11.5.0
hexagon               randconfig-1001-20261206    gcc-10.5.0
hexagon               randconfig-1001-20261207    gcc-11.5.0
hexagon               randconfig-2000-20261205    clang-17
hexagon               randconfig-2001-20261205    clang-17
hexagon               randconfig-2200-20261205    clang-20   smatch
hexagon              randconfig-r2101-20261205    clang-20   cocci
hexagon              randconfig-r2104-20261205    clang-24   cocci
hexagon              randconfig-r2107-20261205    clang-24   cocci
hexagon              randconfig-r2108-20261205    gcc-16.2.0 cocci
hexagon              randconfig-r2304-20261205    gcc-11.5.0 sparse
hexagon              randconfig-r2305-20261205    gcc-11.5.0 sparse
hexagon              randconfig-r2305-20261205    gcc-12.5.0 sparse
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
i386                  randconfig-2000-20261205    gcc-14
i386                  randconfig-2001-20261205    gcc-14
i386                  randconfig-2002-20261205    clang-22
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
i386                 randconfig-r2103-20261205    gcc-14     cocci
i386                 randconfig-r2105-20261205    gcc-8.5.0  cocci
i386                 randconfig-r2108-20261205    gcc-10.5.0 cocci
i386                 randconfig-r2110-20261205    gcc-16.2.0 cocci
i386                 randconfig-r2300-20261205    gcc-14     sparse
i386                 randconfig-r2303-20261205    gcc-14     sparse
i386                 randconfig-r2306-20261205    gcc-11.5.0 sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261206    gcc-10.5.0
loongarch             randconfig-1000-20261207    gcc-11.5.0
loongarch             randconfig-1001-20261206    gcc-10.5.0
loongarch             randconfig-1001-20261207    gcc-11.5.0
loongarch             randconfig-2000-20261205    gcc-16.2.0
loongarch             randconfig-2001-20261205    gcc-16.2.0
loongarch             randconfig-2200-20261205    gcc-15.3.0 smatch
loongarch            randconfig-r2101-20261205    gcc-8.5.0  cocci
loongarch            randconfig-r2103-20261205    gcc-13.5.0 cocci
loongarch            randconfig-r2110-20261205    gcc-10.5.0 cocci
loongarch            randconfig-r2301-20261205    gcc-14     sparse
loongarch            randconfig-r2307-20261205    gcc-11.5.0 sparse
loongarch            randconfig-r2308-20261205    gcc-9.5.0  sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261205    gcc-16.2.0
m68k                  randconfig-2001-20261205    gcc-16.2.0
m68k                  randconfig-2200-20261205    gcc-9.5.0  smatch
m68k                 randconfig-r2106-20261205    gcc-10.5.0 cocci
m68k                 randconfig-r2108-20261205    gcc-10.5.0 cocci
m68k                 randconfig-r2110-20261205    gcc-8.5.0  cocci
m68k                 randconfig-r2305-20261205    gcc-14     sparse
m68k                 randconfig-r2306-20261205    gcc-10.5.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261205    gcc-16.2.0
microblaze            randconfig-2001-20261205    gcc-16.2.0
microblaze           randconfig-r2101-20261205    gcc-13.5.0 cocci
microblaze           randconfig-r2102-20261205    gcc-9.5.0  cocci
microblaze           randconfig-r2104-20261205    gcc-13.5.0 cocci
microblaze           randconfig-r2105-20261205    gcc-16.2.0 cocci
microblaze           randconfig-r2105-20261205    gcc-9.5.0  cocci
microblaze           randconfig-r2106-20261205    gcc-16.2.0 cocci
microblaze           randconfig-r2300-20261205    gcc-12.5.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                       loongson1_defconfig    gcc-16.2.0
mips                       malta_kvm_defconfig    clang-17
mips                       maltaaprp_defconfig    clang-17
mips                  randconfig-2000-20261205    gcc-16.2.0
mips                  randconfig-2001-20261205    gcc-16.2.0
mips                  randconfig-2002-20261205    gcc-16.2.0
mips                  randconfig-2200-20261205    clang-17   smatch
mips                 randconfig-r2101-20261205    gcc-15.3.0 cocci
mips                 randconfig-r2103-20261205    gcc-13.5.0 cocci
mips                 randconfig-r2104-20261205    clang-19   cocci
mips                 randconfig-r2107-20261205    gcc-16.2.0 cocci
mips                 randconfig-r2303-20261205    gcc-12.5.0 sparse
mips                 randconfig-r2303-20261205    gcc-8.5.0  sparse
mips                 randconfig-r2308-20261205    gcc-10.5.0 sparse
mips                 randconfig-r2310-20261205    gcc-11.5.0 sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261206    gcc-10.5.0
nios2                 randconfig-1000-20261207    gcc-11.5.0
nios2                 randconfig-1001-20261206    gcc-10.5.0
nios2                 randconfig-1001-20261207    gcc-11.5.0
nios2                 randconfig-2000-20261205    gcc-16.2.0
nios2                 randconfig-2001-20261205    gcc-16.2.0
nios2                 randconfig-2200-20261205    gcc-8.5.0  smatch
nios2                randconfig-r2100-20261205    gcc-9.5.0  cocci
nios2                randconfig-r2104-20261205    gcc-16.2.0 cocci
nios2                randconfig-r2105-20261205    clang-20   cocci
nios2                randconfig-r2106-20261205    gcc-16.2.0 cocci
nios2                randconfig-r2107-20261205    gcc-8.5.0  cocci
nios2                randconfig-r2108-20261205    gcc-8.5.0  cocci
nios2                randconfig-r2109-20261205    gcc-10.5.0 cocci
nios2                randconfig-r2111-20261205    gcc-10.5.0 cocci
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261205    gcc-16.2.0
openrisc              randconfig-2001-20261205    gcc-16.2.0
openrisc              randconfig-2002-20261205    gcc-16.2.0
openrisc              randconfig-2200-20261205    gcc-16.2.0 smatch
openrisc             randconfig-r2100-20261205    gcc-13.5.0 cocci
openrisc             randconfig-r2102-20261205    gcc-8.5.0  cocci
openrisc             randconfig-r2103-20261205    clang-19   cocci
openrisc             randconfig-r2104-20261205    gcc-9.5.0  cocci
openrisc             randconfig-r2105-20261205    gcc-13.5.0 cocci
openrisc             randconfig-r2301-20261205    gcc-8.5.0  sparse
openrisc             randconfig-r2307-20261205    gcc-9.5.0  sparse
openrisc             randconfig-r2310-20261205    gcc-10.5.0 sparse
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
parisc                randconfig-2000-20261205    gcc-16.2.0
parisc                randconfig-2001-20261205    gcc-16.2.0
parisc                randconfig-2200-20261205    gcc-14.4.0 smatch
parisc               randconfig-r2100-20261205    clang-21   cocci
parisc               randconfig-r2103-20261205    gcc-9.5.0  cocci
parisc               randconfig-r2106-20261205    gcc-10.5.0 cocci
parisc               randconfig-r2110-20261205    gcc-10.5.0 cocci
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                      asp8347_defconfig    gcc-16.2.0
powerpc                         icon_defconfig    clang-17
powerpc               randconfig-1000-20261206    gcc-8.5.0
powerpc               randconfig-1000-20261207    clang-24
powerpc               randconfig-1001-20261206    gcc-8.5.0
powerpc               randconfig-1001-20261207    clang-24
powerpc               randconfig-2000-20261205    gcc-10.5.0
powerpc               randconfig-2001-20261205    gcc-10.5.0
powerpc               randconfig-2002-20261205    gcc-10.5.0
powerpc               randconfig-2200-20261205    clang-17   smatch
powerpc              randconfig-r2101-20261205    gcc-13.5.0 cocci
powerpc              randconfig-r2102-20261205    gcc-13.5.0 cocci
powerpc              randconfig-r2105-20261205    clang-19   cocci
powerpc              randconfig-r2106-20261205    clang-24   cocci
powerpc              randconfig-r2110-20261205    gcc-16.2.0 cocci
powerpc              randconfig-r2309-20261205    clang-22   sparse
powerpc                      skiroot_defconfig    gcc-16.2.0
powerpc64             randconfig-1000-20261206    gcc-8.5.0
powerpc64             randconfig-1000-20261207    clang-24
powerpc64             randconfig-1001-20261206    gcc-8.5.0
powerpc64             randconfig-1001-20261207    clang-24
powerpc64             randconfig-2000-20261205    gcc-10.5.0
powerpc64             randconfig-2001-20261205    gcc-10.5.0
powerpc64             randconfig-2002-20261205    gcc-10.5.0
powerpc64             randconfig-2200-20261205    clang-24   smatch
powerpc64            randconfig-r2103-20261205    gcc-13.5.0 cocci
powerpc64            randconfig-r2103-20261205    gcc-16.2.0 cocci
powerpc64            randconfig-r2104-20261205    gcc-13.5.0 cocci
powerpc64            randconfig-r2109-20261205    gcc-10.5.0 cocci
powerpc64            randconfig-r2310-20261205    clang-22   sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                     nommu_virt_defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261206    gcc-16.2.0
riscv                 randconfig-1000-20261207    gcc-13.5.0
riscv                 randconfig-1001-20261206    gcc-16.2.0
riscv                 randconfig-1001-20261207    gcc-13.5.0
riscv                 randconfig-2000-20261205    gcc-11.5.0
riscv                 randconfig-2001-20261205    clang-22
riscv                 randconfig-2001-20261205    gcc-11.5.0
riscv                 randconfig-2002-20261205    clang-17
riscv                 randconfig-2002-20261205    gcc-11.5.0
riscv                 randconfig-2003-20261205    gcc-11.5.0
riscv                 randconfig-2003-20261205    gcc-9.5.0
riscv                 randconfig-2004-20261205    gcc-11.5.0
riscv                 randconfig-2005-20261205    gcc-11.5.0
riscv                 randconfig-2005-20261205    gcc-13.5.0
riscv                 randconfig-2200-20261205    clang-24   smatch
riscv                randconfig-r2100-20261205    clang-17   cocci
riscv                randconfig-r2101-20261205    clang-21   cocci
riscv                randconfig-r2108-20261205    gcc-10.5.0 cocci
riscv                randconfig-r2111-20261205    gcc-10.5.0 cocci
riscv                randconfig-r2111-20261205    gcc-8.5.0  cocci
riscv                randconfig-r2310-20261205    clang-17   sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261206    gcc-16.2.0
s390                  randconfig-1000-20261207    gcc-13.5.0
s390                  randconfig-1001-20261206    gcc-16.2.0
s390                  randconfig-1001-20261207    gcc-13.5.0
s390                  randconfig-2000-20261205    gcc-9.5.0
s390                  randconfig-2001-20261205    gcc-9.5.0
s390                  randconfig-2002-20261205    gcc-9.5.0
s390                  randconfig-2003-20261205    gcc-9.5.0
s390                  randconfig-2004-20261205    gcc-9.5.0
s390                  randconfig-2005-20261205    gcc-9.5.0
s390                  randconfig-2200-20261205    clang-17   smatch
s390                  randconfig-2200-20261206    gcc-14.4.0 smatch
s390                 randconfig-r2111-20261205    clang-24   cocci
s390                 randconfig-r2111-20261205    gcc-10.5.0 cocci
s390                 randconfig-r2304-20261205    gcc-14     sparse
s390                 randconfig-r2309-20261205    gcc-11.5.0 sparse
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
sh                   randconfig-r2102-20261205    gcc-13.5.0 cocci
sh                   randconfig-r2103-20261205    clang-21   cocci
sh                   randconfig-r2104-20261205    clang-21   cocci
sh                   randconfig-r2109-20261205    gcc-16.2.0 cocci
sh                   randconfig-r2110-20261205    clang-24   cocci
sh                   randconfig-r2307-20261205    gcc-10.5.0 sparse
sh                   randconfig-r2308-20261205    gcc-11.5.0 sparse
sh                            sh2007_defconfig    clang-17
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261206    clang-17
sparc                 randconfig-1000-20261207    clang-17
sparc                 randconfig-1001-20261206    clang-17
sparc                 randconfig-1001-20261207    clang-17
sparc                 randconfig-2000-20261205    clang-22
sparc                 randconfig-2000-20261205    gcc-8.5.0
sparc                 randconfig-2001-20261205    clang-22
sparc                 randconfig-2001-20261205    gcc-16.2.0
sparc                 randconfig-2200-20261205    gcc-16.2.0 smatch
sparc                randconfig-r2104-20261205    gcc-13.5.0 cocci
sparc                randconfig-r2105-20261205    gcc-13.5.0 cocci
sparc                randconfig-r2107-20261205    gcc-10.5.0 cocci
sparc                randconfig-r2109-20261205    gcc-8.5.0  cocci
sparc                randconfig-r2302-20261205    gcc-12.5.0 sparse
sparc                randconfig-r2303-20261205    gcc-11.5.0 sparse
sparc                randconfig-r2308-20261205    clang-22   sparse
sparc                randconfig-r2309-20261205    gcc-9.5.0  sparse
sparc                        sparc64_defconfig    gcc-16.2.0
sparc64                           alldefconfig    gcc-16.2.0
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261206    clang-17
sparc64               randconfig-1000-20261207    clang-17
sparc64               randconfig-1001-20261206    clang-17
sparc64               randconfig-1001-20261207    clang-17
sparc64               randconfig-2000-20261205    clang-22
sparc64               randconfig-2000-20261205    clang-24
sparc64               randconfig-2001-20261205    clang-22
sparc64               randconfig-2001-20261205    gcc-13.5.0
sparc64               randconfig-2200-20261205    clang-20   smatch
sparc64              randconfig-r2104-20261205    clang-20   cocci
sparc64              randconfig-r2107-20261205    gcc-16.2.0 cocci
sparc64              randconfig-r2306-20261205    gcc-13.5.0 sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261206    clang-17
um                    randconfig-1000-20261207    clang-17
um                    randconfig-1001-20261206    clang-17
um                    randconfig-1001-20261207    clang-17
um                    randconfig-2000-20261205    clang-22
um                    randconfig-2000-20261205    clang-24
um                    randconfig-2001-20261205    clang-22
um                    randconfig-2200-20261205    gcc-14     smatch
um                   randconfig-r2100-20261205    gcc-13.5.0 cocci
um                   randconfig-r2100-20261205    gcc-8.5.0  cocci
um                   randconfig-r2102-20261205    gcc-14     cocci
um                   randconfig-r2106-20261205    gcc-8.5.0  cocci
um                   randconfig-r2109-20261205    gcc-16.2.0 cocci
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
x86_64               randconfig-r2101-20261205    gcc-13.5.0 cocci
x86_64               randconfig-r2111-20261205    gcc-16.2.0 cocci
x86_64               randconfig-r2301-20261205    gcc-11.5.0 sparse
x86_64               randconfig-r2306-20261205    clang-22   sparse
x86_64               randconfig-r2311-20261205    gcc-11.5.0 sparse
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
xtensa                randconfig-1000-20261207    clang-17
xtensa                randconfig-1001-20261206    clang-17
xtensa                randconfig-1001-20261207    clang-17
xtensa                randconfig-2000-20261205    clang-17
xtensa                randconfig-2001-20261205    clang-17
xtensa                randconfig-2200-20261205    gcc-14.4.0 smatch
xtensa               randconfig-r2102-20261205    clang-19   cocci
xtensa               randconfig-r2102-20261205    gcc-16.2.0 cocci
xtensa               randconfig-r2109-20261205    clang-24   cocci
xtensa               randconfig-r2301-20261205    gcc-12.5.0 sparse
xtensa               randconfig-r2302-20261205    gcc-8.5.0  sparse
xtensa               randconfig-r2304-20261205    gcc-8.5.0  sparse
xtensa               randconfig-r2308-20261205    gcc-15.3.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
