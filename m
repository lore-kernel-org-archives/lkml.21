Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795987237;
	b=uD+8xAF8hz9mDZIyhNuKUqNX3YKUEw99TuvXoJqB8LUu2lmvPUEi4iFNzWFYYyPFdhkt
	 D+F08tnbEokcNpDzrdnkx1wt/fD8EzxKbEKK0m1lGcQa/afRtTG9qW8OGwV9ecXUaBgi4
	 VrowYjBKh6dY7b4LbK9Th2pGpoZlBgZpY6PlNb26YIeVSa7IZvWYofFWB4OvPuCT6YUeC
	 rfljRcEkr94LDJpHidSmuGTqnA5zhDTn3xjZ8skYDBbxIT1w5IBXPxUKKe+egb2Q61avs
	 U0GIgscryqhKHh8Id+yLtsV4XvXK+7fpwntyXHDsYPc+9zutKoCvelvYBHNwbECnWTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987237;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=cLb74KOK+qsTIrTbP3bFCWLhnL+46H3wxlW5PSPW/YE=;
	b=nVSVctoBGJet9xUfTmoqlS5Z2tojTxfrb6hdBeN6GvARb06dNBTypS4fLP6d6c2HsvwK
	 RSwRciVcaUAxaqUFCs5fQ9q5E6otyLi5onTEB2TMWDffICze0LSpj5N09xFV6CbLUixbl
	 3V5tGwRkl0jNtEVodKLPpI3h7UkhpX6ia1xfPpnv6nX1AAaIjk4PNp3+0GrmecTo2KUHW
	 KCXEvkoBUH7cIi/Do5b0p1ViHrRavGNPOH8YR0dRyM6OLU4AvMEfoAAD3OKce4sKp257Z
	 M8IahdriKQ+mxb01P/eIGJ8QAnEr1eep1AWzwtnqCD4QUcb7qVraiOMtv3KoTtU//rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jd6Gh+Yd;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F24606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:20:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F24606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jd6Gh+Yd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795987236; x=1827523236;
  h=date:from:to:cc:subject:message-id;
  bh=0m/Njk0qQ+S4BuqT8izRtRJIEBR1ZkphvJF+pgTIpTc=;
  b=Jd6Gh+YdFW1fWr9nAHdPWC0roCFQk0vdjTzviZmEc2AUU4muYlSnP0nl
   m670oEYGCdr2JfvrnO96ot8u4rtsCC+gPixTagSZrktNSW3s/usFuwL9O
   ZvocEgFarSjJ8vzS0QAfbojepX/kSMq14BUvh8Gnj/wVKtg6SW5xsfjd0
   MK28C97sdL554aFHtFyJvJ4rDlGOI5aIOXS6/dkI2n7G8AHbr+vsS7oCk
   SDqE78gbaKBoRX7DHzyYVf3YwvQD7BtvvP8JMY027Njs0M0Fo1bjG9JIF
   t84mw4Q5+W2eBRHZz4nIdp2ColM0m9gk29VWUVYAb7ICS1u1r29VYC8RM
   A==;
X-CSE-ConnectionGUID: 4pI97PEtRk+7+6QuSbHImg==
X-CSE-MsgGUID: Sqoq4IPiSdeNZie2U2wfig==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4724218"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4724218"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 13:20:35 -0800
X-CSE-ConnectionGUID: G4SuhfAHR1qOyy9Mf3eBbQ==
X-CSE-MsgGUID: SNSGhK6nRJi4Z13Un9XP5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="12907488"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa005.fm.intel.com with ESMTP; 29 Nov 2026 13:20:34 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXmJz-00000001ZXR-2Z2I;
	Sun, 29 Nov 2026 21:20:31 +0000
Date: Mon, 30 Nov 2026 05:20:02 +0800
From: kernel test robot <lkp@intel.com>
To: "x86-ml" <x86@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [tip:sched:core] BUILD SUCCESS
 68425bdbc7f466dc10a349156b744e69e554369b
Message-ID: <20261130052002.uzjyPwiS-lkp@intel.com>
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
branch HEAD: 68425bdbc7f466dc10a349156b744e69e554369b  Merge branch 'sched/urgent' into sched/core, to resolve conflict

elapsed time: 910m

configs tested: 664
configs skipped: 5

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261127    gcc-16.2.0
alpha                 randconfig-2000-20261128    gcc-13.5.0
alpha                 randconfig-2001-20261127    gcc-16.2.0
alpha                 randconfig-2001-20261128    gcc-13.5.0
alpha                 randconfig-2200-20261127    gcc-12.5.0 smatch
alpha                 randconfig-2200-20261128    gcc-11.5.0 smatch
alpha                randconfig-r2101-20261127    gcc-14.4.0 cocci
alpha                randconfig-r2104-20261127    gcc-14.4.0 cocci
alpha                randconfig-r2105-20261128    gcc-8.5.0  cocci
alpha                randconfig-r2106-20261127    clang-24   cocci
alpha                randconfig-r2106-20261128    gcc-9.5.0  cocci
alpha                randconfig-r2111-20261127    gcc-11.5.0 cocci
alpha                randconfig-r2303-20261128    gcc-10.5.0 sparse
alpha                randconfig-r2307-20261127    gcc-8.5.0  sparse
alpha                randconfig-r2309-20261127    gcc-14     sparse
alpha                randconfig-r2310-20261127    gcc-8.5.0  sparse
alpha                randconfig-r2311-20261127    gcc-9.5.0  sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261129    gcc-11.5.0
arc                   randconfig-1001-20261129    gcc-11.5.0
arc                   randconfig-2000-20261127    gcc-16.2.0
arc                   randconfig-2000-20261128    gcc-15.3.0
arc                   randconfig-2001-20261127    gcc-16.2.0
arc                   randconfig-2001-20261128    gcc-15.3.0
arc                   randconfig-2002-20261127    gcc-16.2.0
arc                   randconfig-2002-20261128    gcc-15.3.0
arc                   randconfig-2003-20261127    gcc-16.2.0
arc                   randconfig-2003-20261128    gcc-15.3.0
arc                   randconfig-2004-20261127    gcc-16.2.0
arc                   randconfig-2004-20261128    gcc-15.3.0
arc                   randconfig-2005-20261127    gcc-16.2.0
arc                   randconfig-2005-20261128    gcc-15.3.0
arc                   randconfig-2200-20261127    gcc-16.2.0 smatch
arc                   randconfig-2200-20261128    gcc-15.3.0 smatch
arc                  randconfig-r2101-20261127    clang-18   cocci
arc                  randconfig-r2102-20261127    gcc-15.3.0 cocci
arc                  randconfig-r2103-20261127    clang-18   cocci
arc                  randconfig-r2106-20261127    gcc-11.5.0 cocci
arc                  randconfig-r2110-20261127    clang-24   cocci
arc                  randconfig-r2110-20261127    gcc-11.5.0 cocci
arc                  randconfig-r2301-20261128    gcc-10.5.0 sparse
arc                  randconfig-r2303-20261127    clang-17   sparse
arc                  randconfig-r2305-20261127    gcc-8.5.0  sparse
arc                  randconfig-r2311-20261127    gcc-8.5.0  sparse
arc                     vdk_hs38_smp_defconfig    gcc-16.2.0
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                        imx_v6_v7_defconfig    gcc-16.2.0
arm                         multi_v5_defconfig    gcc-16.2.0
arm                   randconfig-1000-20261129    gcc-11.5.0
arm                   randconfig-1001-20261129    gcc-11.5.0
arm                   randconfig-1002-20261129    gcc-11.5.0
arm                   randconfig-1003-20261129    gcc-11.5.0
arm                   randconfig-2000-20261127    gcc-10.5.0
arm                   randconfig-2000-20261128    clang-24
arm                   randconfig-2001-20261127    gcc-10.5.0
arm                   randconfig-2001-20261128    clang-24
arm                   randconfig-2002-20261127    gcc-10.5.0
arm                   randconfig-2002-20261128    clang-24
arm                   randconfig-2200-20261127    gcc-10.5.0 smatch
arm                   randconfig-2200-20261128    clang-24   smatch
arm                  randconfig-r2103-20261127    gcc-15.3.0 cocci
arm                  randconfig-r2110-20261127    gcc-14.4.0 cocci
arm                  randconfig-r2111-20261127    clang-24   cocci
arm                  randconfig-r2302-20261128    gcc-10.5.0 sparse
arm                  randconfig-r2305-20261128    gcc-10.5.0 sparse
arm                  randconfig-r2306-20261127    gcc-14     sparse
arm                  randconfig-r2310-20261127    gcc-8.5.0  sparse
arm                  randconfig-r2311-20261128    gcc-13.5.0 sparse
arm                          socfpga_defconfig    gcc-16.2.0
arm                            u8500_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261129    clang-20
arm64                 randconfig-1001-20261129    clang-20
arm64                 randconfig-1002-20261129    clang-20
arm64                 randconfig-1003-20261129    clang-20
arm64                 randconfig-2000-20261127    gcc-10.5.0
arm64                 randconfig-2000-20261128    clang-24
arm64                 randconfig-2001-20261127    gcc-10.5.0
arm64                 randconfig-2001-20261128    clang-24
arm64                 randconfig-2002-20261127    gcc-10.5.0
arm64                 randconfig-2002-20261128    clang-24
arm64                 randconfig-2200-20261127    clang-24   smatch
arm64                 randconfig-2200-20261128    clang-24   smatch
arm64                randconfig-r2102-20261127    gcc-15.3.0 cocci
arm64                randconfig-r2103-20261127    gcc-15.3.0 cocci
arm64                randconfig-r2104-20261127    gcc-14.4.0 cocci
arm64                randconfig-r2110-20261127    clang-24   cocci
arm64                randconfig-r2300-20261128    gcc-10.5.0 sparse
arm64                randconfig-r2301-20261127    gcc-8.5.0  sparse
arm64                randconfig-r2311-20261127    clang-24   sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261129    clang-20
csky                  randconfig-1001-20261129    clang-20
csky                  randconfig-2000-20261127    gcc-12.5.0
csky                  randconfig-2000-20261128    gcc-16.2.0
csky                  randconfig-2001-20261127    gcc-12.5.0
csky                  randconfig-2001-20261128    gcc-16.2.0
csky                  randconfig-2200-20261127    gcc-16.2.0 smatch
csky                  randconfig-2200-20261128    gcc-11.5.0 smatch
csky                 randconfig-r2102-20261127    gcc-13.5.0 cocci
csky                 randconfig-r2110-20261127    clang-24   cocci
csky                 randconfig-r2111-20261127    clang-24   cocci
csky                 randconfig-r2111-20261128    gcc-9.5.0  cocci
csky                 randconfig-r2300-20261127    gcc-8.5.0  sparse
csky                 randconfig-r2303-20261127    gcc-9.5.0  sparse
csky                 randconfig-r2304-20261127    gcc-9.5.0  sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261129    gcc-8.5.0
hexagon               randconfig-1000-20261130    clang-17
hexagon               randconfig-1001-20261129    gcc-8.5.0
hexagon               randconfig-1001-20261130    clang-17
hexagon               randconfig-2000-20261127    gcc-12.5.0
hexagon               randconfig-2000-20261128    gcc-16.2.0
hexagon               randconfig-2001-20261127    gcc-12.5.0
hexagon               randconfig-2001-20261128    gcc-16.2.0
hexagon               randconfig-2200-20261127    clang-24   smatch
hexagon               randconfig-2200-20261128    clang-24   smatch
hexagon              randconfig-r2101-20261127    gcc-13.5.0 cocci
hexagon              randconfig-r2102-20261127    clang-19   cocci
hexagon              randconfig-r2104-20261128    gcc-8.5.0  cocci
hexagon              randconfig-r2105-20261127    clang-18   cocci
hexagon              randconfig-r2106-20261127    clang-24   cocci
hexagon              randconfig-r2107-20261127    clang-24   cocci
hexagon              randconfig-r2111-20261127    gcc-13.5.0 cocci
hexagon              randconfig-r2304-20261127    gcc-12.5.0 sparse
hexagon              randconfig-r2306-20261127    gcc-15.3.0 sparse
hexagon              randconfig-r2308-20261127    gcc-15.3.0 sparse
hexagon              randconfig-r2310-20261127    gcc-14     sparse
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
i386                  randconfig-2000-20261127    gcc-14
i386                  randconfig-2000-20261128    clang-22
i386                  randconfig-2001-20261127    gcc-14
i386                  randconfig-2001-20261128    clang-22
i386                  randconfig-2002-20261127    gcc-14
i386                  randconfig-2002-20261128    clang-22
i386                  randconfig-2003-20261127    gcc-14
i386                  randconfig-2003-20261128    clang-22
i386                  randconfig-2004-20261127    gcc-14
i386                  randconfig-2004-20261128    clang-22
i386                  randconfig-2005-20261127    gcc-14
i386                  randconfig-2005-20261128    clang-22
i386                  randconfig-2100-20261127    clang-22   cocci
i386                  randconfig-2100-20261128    gcc-14     cocci
i386                  randconfig-2101-20261127    clang-22   cocci
i386                  randconfig-2101-20261128    gcc-14     cocci
i386                  randconfig-2102-20261127    clang-22   cocci
i386                  randconfig-2102-20261127    gcc-14     cocci
i386                  randconfig-2102-20261128    gcc-14     cocci
i386                  randconfig-2103-20261127    clang-22   cocci
i386                  randconfig-2103-20261128    gcc-14     cocci
i386                  randconfig-2104-20261127    clang-22   cocci
i386                  randconfig-2104-20261128    gcc-14     cocci
i386                  randconfig-2105-20261127    clang-22   cocci
i386                  randconfig-2105-20261128    gcc-14     cocci
i386                  randconfig-2200-20261127    gcc-14     smatch
i386                  randconfig-2200-20261128    gcc-14     smatch
i386                  randconfig-2300-20261127    gcc-13     sparse
i386                  randconfig-2300-20261128    gcc-14     sparse
i386                  randconfig-2301-20261127    gcc-13     sparse
i386                  randconfig-2301-20261128    gcc-14     sparse
i386                  randconfig-2302-20261127    gcc-13     sparse
i386                  randconfig-2302-20261128    gcc-14     sparse
i386                 randconfig-r2105-20261127    clang-19   cocci
i386                 randconfig-r2110-20261128    gcc-9.5.0  cocci
i386                 randconfig-r2305-20261127    gcc-9.5.0  sparse
i386                 randconfig-r2308-20261127    gcc-8.5.0  sparse
i386                 randconfig-r2310-20261127    gcc-14     sparse
i386                 randconfig-r2310-20261127    gcc-15.3.0 sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261129    gcc-8.5.0
loongarch             randconfig-1000-20261130    clang-17
loongarch             randconfig-1001-20261129    gcc-8.5.0
loongarch             randconfig-1001-20261130    clang-17
loongarch             randconfig-2000-20261127    clang-24
loongarch             randconfig-2000-20261128    clang-18
loongarch             randconfig-2001-20261127    clang-24
loongarch             randconfig-2001-20261128    clang-18
loongarch             randconfig-2200-20261127    clang-18   smatch
loongarch             randconfig-2200-20261128    clang-22   smatch
loongarch            randconfig-r2100-20261127    gcc-14.4.0 cocci
loongarch            randconfig-r2101-20261127    gcc-15.3.0 cocci
loongarch            randconfig-r2111-20261127    clang-24   cocci
loongarch            randconfig-r2300-20261127    gcc-12.5.0 sparse
loongarch            randconfig-r2303-20261127    gcc-16.2.0 sparse
loongarch            randconfig-r2306-20261128    gcc-13.5.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261127    gcc-16.2.0
m68k                  randconfig-2000-20261128    gcc-13.5.0
m68k                  randconfig-2001-20261127    gcc-16.2.0
m68k                  randconfig-2001-20261128    gcc-13.5.0
m68k                  randconfig-2200-20261127    gcc-9.5.0  smatch
m68k                  randconfig-2200-20261128    gcc-8.5.0  smatch
m68k                 randconfig-r2102-20261127    gcc-14.4.0 cocci
m68k                 randconfig-r2104-20261127    clang-19   cocci
m68k                 randconfig-r2107-20261127    gcc-11.5.0 cocci
m68k                 randconfig-r2300-20261127    gcc-8.5.0  sparse
m68k                 randconfig-r2302-20261127    gcc-12.5.0 sparse
m68k                 randconfig-r2304-20261127    gcc-8.5.0  sparse
m68k                 randconfig-r2307-20261127    gcc-9.5.0  sparse
m68k                 randconfig-r2308-20261128    gcc-13.5.0 sparse
m68k                 randconfig-r2309-20261128    gcc-13.5.0 sparse
m68k                 randconfig-r2310-20261128    gcc-13.5.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261127    gcc-16.2.0
microblaze            randconfig-2000-20261128    gcc-13.5.0
microblaze            randconfig-2001-20261127    gcc-16.2.0
microblaze            randconfig-2001-20261128    gcc-13.5.0
microblaze            randconfig-2200-20261127    gcc-16.2.0 smatch
microblaze            randconfig-2200-20261128    gcc-11.5.0 smatch
microblaze           randconfig-r2102-20261127    gcc-15.3.0 cocci
microblaze           randconfig-r2104-20261127    gcc-15.3.0 cocci
microblaze           randconfig-r2105-20261127    gcc-15.3.0 cocci
microblaze           randconfig-r2109-20261127    gcc-14.4.0 cocci
microblaze           randconfig-r2301-20261127    gcc-9.5.0  sparse
microblaze           randconfig-r2304-20261127    gcc-12.5.0 sparse
microblaze           randconfig-r2311-20261127    gcc-15.3.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                  randconfig-2000-20261127    gcc-14.4.0
mips                  randconfig-2000-20261128    gcc-16.2.0
mips                  randconfig-2001-20261127    gcc-14.4.0
mips                  randconfig-2001-20261128    gcc-16.2.0
mips                  randconfig-2002-20261127    gcc-14.4.0
mips                  randconfig-2002-20261128    gcc-16.2.0
mips                  randconfig-2200-20261127    clang-24   smatch
mips                  randconfig-2200-20261128    clang-17   smatch
mips                 randconfig-r2100-20261127    clang-19   cocci
mips                 randconfig-r2101-20261128    gcc-8.5.0  cocci
mips                 randconfig-r2103-20261127    clang-19   cocci
mips                 randconfig-r2103-20261127    gcc-13.5.0 cocci
mips                 randconfig-r2104-20261127    gcc-15.3.0 cocci
mips                 randconfig-r2106-20261127    clang-24   cocci
mips                 randconfig-r2107-20261127    gcc-13.5.0 cocci
mips                 randconfig-r2108-20261127    clang-24   cocci
mips                 randconfig-r2109-20261127    clang-24   cocci
mips                 randconfig-r2304-20261127    gcc-16.2.0 sparse
mips                 randconfig-r2306-20261127    gcc-14     sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261129    gcc-8.5.0
nios2                 randconfig-1000-20261130    clang-17
nios2                 randconfig-1001-20261129    gcc-8.5.0
nios2                 randconfig-1001-20261130    clang-17
nios2                 randconfig-2000-20261127    clang-24
nios2                 randconfig-2000-20261128    clang-18
nios2                 randconfig-2001-20261127    clang-24
nios2                 randconfig-2001-20261128    clang-18
nios2                 randconfig-2200-20261127    gcc-8.5.0  smatch
nios2                 randconfig-2200-20261128    gcc-8.5.0  smatch
nios2                randconfig-r2102-20261128    gcc-8.5.0  cocci
nios2                randconfig-r2106-20261127    gcc-14.4.0 cocci
nios2                randconfig-r2108-20261127    clang-24   cocci
nios2                randconfig-r2111-20261128    gcc-12.5.0 cocci
nios2                randconfig-r2302-20261127    gcc-8.5.0  sparse
nios2                randconfig-r2311-20261127    gcc-14     sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261127    gcc-14.4.0
openrisc              randconfig-2000-20261128    gcc-16.2.0
openrisc              randconfig-2001-20261127    gcc-14.4.0
openrisc              randconfig-2001-20261128    gcc-16.2.0
openrisc              randconfig-2002-20261127    gcc-14.4.0
openrisc              randconfig-2002-20261128    gcc-16.2.0
openrisc              randconfig-2200-20261127    gcc-12.5.0 smatch
openrisc              randconfig-2200-20261128    gcc-11.5.0 smatch
openrisc             randconfig-r2100-20261127    clang-18   cocci
openrisc             randconfig-r2100-20261127    gcc-13.5.0 cocci
openrisc             randconfig-r2101-20261127    clang-19   cocci
openrisc             randconfig-r2108-20261127    clang-24   cocci
openrisc             randconfig-r2108-20261127    gcc-11.5.0 cocci
openrisc             randconfig-r2108-20261127    gcc-13.5.0 cocci
openrisc             randconfig-r2109-20261128    gcc-12.5.0 cocci
openrisc             randconfig-r2110-20261127    gcc-13.5.0 cocci
openrisc             randconfig-r2301-20261127    gcc-16.2.0 sparse
openrisc             randconfig-r2308-20261127    gcc-8.5.0  sparse
openrisc             randconfig-r2309-20261127    gcc-8.5.0  sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261129    gcc-14.4.0
parisc                randconfig-1000-20261130    gcc-11.5.0
parisc                randconfig-1001-20261129    gcc-14.4.0
parisc                randconfig-1001-20261130    gcc-11.5.0
parisc                randconfig-2000-20261127    clang-24
parisc                randconfig-2000-20261128    clang-18
parisc                randconfig-2001-20261127    clang-24
parisc                randconfig-2001-20261128    clang-18
parisc                randconfig-2200-20261127    gcc-10.5.0 smatch
parisc                randconfig-2200-20261128    gcc-9.5.0  smatch
parisc               randconfig-r2100-20261128    gcc-8.5.0  cocci
parisc               randconfig-r2103-20261128    gcc-8.5.0  cocci
parisc               randconfig-r2104-20261127    gcc-15.3.0 cocci
parisc               randconfig-r2107-20261127    clang-24   cocci
parisc               randconfig-r2107-20261128    gcc-12.5.0 cocci
parisc               randconfig-r2109-20261127    gcc-11.5.0 cocci
parisc               randconfig-r2305-20261127    gcc-16.2.0 sparse
parisc               randconfig-r2305-20261127    gcc-8.5.0  sparse
parisc               randconfig-r2307-20261127    gcc-15.3.0 sparse
parisc               randconfig-r2309-20261127    gcc-8.5.0  sparse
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
powerpc               randconfig-2000-20261127    gcc-15.3.0
powerpc               randconfig-2000-20261128    clang-24
powerpc               randconfig-2001-20261127    gcc-15.3.0
powerpc               randconfig-2001-20261128    clang-24
powerpc               randconfig-2002-20261127    gcc-15.3.0
powerpc               randconfig-2002-20261128    clang-24
powerpc               randconfig-2200-20261127    clang-24   smatch
powerpc               randconfig-2200-20261128    clang-24   smatch
powerpc              randconfig-r2100-20261127    gcc-15.3.0 cocci
powerpc              randconfig-r2106-20261128    gcc-12.5.0 cocci
powerpc              randconfig-r2107-20261128    gcc-9.5.0  cocci
powerpc              randconfig-r2110-20261127    clang-24   cocci
powerpc              randconfig-r2304-20261127    clang-17   sparse
powerpc              randconfig-r2304-20261128    gcc-10.5.0 sparse
powerpc              randconfig-r2306-20261127    gcc-8.5.0  sparse
powerpc              randconfig-r2307-20261127    clang-24   sparse
powerpc              randconfig-r2309-20261127    gcc-9.5.0  sparse
powerpc                     socrates_defconfig    gcc-16.2.0
powerpc64             randconfig-1000-20261129    gcc-14.4.0
powerpc64             randconfig-1000-20261130    gcc-11.5.0
powerpc64             randconfig-1001-20261129    gcc-14.4.0
powerpc64             randconfig-1001-20261130    gcc-11.5.0
powerpc64             randconfig-2000-20261127    gcc-15.3.0
powerpc64             randconfig-2000-20261128    clang-24
powerpc64             randconfig-2001-20261127    gcc-15.3.0
powerpc64             randconfig-2001-20261128    clang-24
powerpc64             randconfig-2002-20261127    gcc-15.3.0
powerpc64             randconfig-2002-20261128    clang-24
powerpc64             randconfig-2200-20261127    gcc-15.3.0 smatch
powerpc64             randconfig-2200-20261128    clang-22   smatch
powerpc64            randconfig-r2100-20261127    gcc-15.3.0 cocci
powerpc64            randconfig-r2101-20261127    gcc-15.3.0 cocci
powerpc64            randconfig-r2102-20261127    clang-18   cocci
powerpc64            randconfig-r2110-20261128    gcc-12.5.0 cocci
powerpc64            randconfig-r2300-20261127    gcc-16.2.0 sparse
powerpc64            randconfig-r2302-20261127    clang-17   sparse
powerpc64            randconfig-r2303-20261127    clang-22   sparse
powerpc64            randconfig-r2303-20261127    gcc-12.5.0 sparse
powerpc64            randconfig-r2303-20261127    gcc-8.5.0  sparse
powerpc64            randconfig-r2306-20261127    clang-24   sparse
powerpc64            randconfig-r2309-20261127    clang-24   sparse
powerpc64            randconfig-r2309-20261127    gcc-14     sparse
powerpc64            randconfig-r2310-20261127    clang-24   sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261129    gcc-15.3.0
riscv                 randconfig-1000-20261130    gcc-10.5.0
riscv                 randconfig-1001-20261129    gcc-15.3.0
riscv                 randconfig-1001-20261130    gcc-10.5.0
riscv                 randconfig-2000-20261127    clang-17
riscv                 randconfig-2000-20261128    clang-24
riscv                 randconfig-2000-20261129    gcc-13.5.0
riscv                 randconfig-2001-20261127    clang-17
riscv                 randconfig-2001-20261128    clang-24
riscv                 randconfig-2001-20261129    gcc-13.5.0
riscv                 randconfig-2002-20261127    clang-17
riscv                 randconfig-2002-20261128    clang-24
riscv                 randconfig-2002-20261129    gcc-13.5.0
riscv                 randconfig-2003-20261127    clang-17
riscv                 randconfig-2003-20261128    clang-24
riscv                 randconfig-2003-20261129    gcc-13.5.0
riscv                 randconfig-2004-20261127    clang-17
riscv                 randconfig-2004-20261128    clang-24
riscv                 randconfig-2004-20261129    gcc-13.5.0
riscv                 randconfig-2005-20261127    clang-17
riscv                 randconfig-2005-20261128    clang-24
riscv                 randconfig-2005-20261129    gcc-13.5.0
riscv                 randconfig-2200-20261127    gcc-13.5.0 smatch
riscv                 randconfig-2200-20261128    clang-24   smatch
riscv                randconfig-r2103-20261127    gcc-15.3.0 cocci
riscv                randconfig-r2104-20261127    clang-18   cocci
riscv                randconfig-r2108-20261127    clang-24   cocci
riscv                randconfig-r2108-20261127    gcc-11.5.0 cocci
riscv                randconfig-r2108-20261127    gcc-14.4.0 cocci
riscv                randconfig-r2303-20261127    gcc-12.5.0 sparse
riscv                randconfig-r2303-20261127    gcc-8.5.0  sparse
riscv                randconfig-r2305-20261127    clang-17   sparse
riscv                randconfig-r2305-20261127    gcc-12.5.0 sparse
riscv                randconfig-r2307-20261127    gcc-14     sparse
riscv                randconfig-r2308-20261127    clang-24   sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261129    gcc-15.3.0
s390                  randconfig-1000-20261130    gcc-10.5.0
s390                  randconfig-1001-20261129    gcc-15.3.0
s390                  randconfig-1001-20261130    gcc-10.5.0
s390                  randconfig-2000-20261127    clang-24
s390                  randconfig-2000-20261128    clang-17
s390                  randconfig-2001-20261127    clang-24
s390                  randconfig-2001-20261128    clang-17
s390                  randconfig-2002-20261127    clang-24
s390                  randconfig-2002-20261128    clang-17
s390                  randconfig-2003-20261127    clang-24
s390                  randconfig-2003-20261128    clang-17
s390                  randconfig-2004-20261127    clang-24
s390                  randconfig-2004-20261128    clang-17
s390                  randconfig-2005-20261127    clang-24
s390                  randconfig-2005-20261128    clang-17
s390                  randconfig-2200-20261127    clang-18   smatch
s390                  randconfig-2200-20261128    clang-24   smatch
s390                 randconfig-r2103-20261127    gcc-14.4.0 cocci
s390                 randconfig-r2105-20261127    gcc-15.3.0 cocci
s390                 randconfig-r2107-20261127    clang-24   cocci
s390                 randconfig-r2110-20261127    gcc-11.5.0 cocci
s390                 randconfig-r2301-20261127    clang-22   sparse
s390                 randconfig-r2307-20261127    gcc-14     sparse
s390                 randconfig-r2310-20261127    gcc-9.5.0  sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                 ecovec24-romimage_defconfig    gcc-16.2.0
sh                    randconfig-1000-20261129    gcc-15.3.0
sh                    randconfig-1000-20261130    gcc-10.5.0
sh                    randconfig-1001-20261129    gcc-15.3.0
sh                    randconfig-1001-20261130    gcc-10.5.0
sh                    randconfig-2000-20261127    gcc-12.5.0
sh                    randconfig-2000-20261128    gcc-15.3.0
sh                    randconfig-2001-20261127    gcc-12.5.0
sh                    randconfig-2001-20261128    gcc-15.3.0
sh                    randconfig-2002-20261127    gcc-12.5.0
sh                    randconfig-2002-20261128    gcc-15.3.0
sh                    randconfig-2003-20261127    gcc-12.5.0
sh                    randconfig-2003-20261128    gcc-15.3.0
sh                    randconfig-2004-20261127    gcc-12.5.0
sh                    randconfig-2004-20261128    gcc-15.3.0
sh                    randconfig-2005-20261127    gcc-12.5.0
sh                    randconfig-2005-20261128    gcc-15.3.0
sh                    randconfig-2200-20261127    gcc-16.2.0 smatch
sh                    randconfig-2200-20261128    gcc-11.5.0 smatch
sh                   randconfig-r2100-20261127    gcc-14.4.0 cocci
sh                   randconfig-r2101-20261127    gcc-14.4.0 cocci
sh                   randconfig-r2106-20261127    gcc-13.5.0 cocci
sh                   randconfig-r2107-20261127    gcc-14.4.0 cocci
sh                   randconfig-r2109-20261127    clang-24   cocci
sh                   randconfig-r2302-20261127    clang-22   sparse
sh                   randconfig-r2302-20261127    gcc-12.5.0 sparse
sh                   randconfig-r2305-20261127    clang-22   sparse
sh                   randconfig-r2306-20261127    gcc-9.5.0  sparse
sh                            se7751_defconfig    gcc-16.2.0
sh                    secureedge5410_defconfig    gcc-16.2.0
sh                      sh7710voipgw_defconfig    gcc-16.2.0
sparc                             alldefconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261129    gcc-14
sparc                 randconfig-1001-20261129    gcc-14
sparc                 randconfig-2000-20261127    gcc-13.5.0
sparc                 randconfig-2000-20261127    gcc-8.5.0
sparc                 randconfig-2000-20261128    gcc-10.5.0
sparc                 randconfig-2001-20261127    gcc-13.5.0
sparc                 randconfig-2001-20261127    gcc-8.5.0
sparc                 randconfig-2001-20261128    gcc-10.5.0
sparc                 randconfig-2200-20261127    gcc-12.5.0 smatch
sparc                 randconfig-2200-20261128    gcc-8.5.0  smatch
sparc                randconfig-r2109-20261127    clang-24   cocci
sparc                randconfig-r2302-20261127    gcc-8.5.0  sparse
sparc                randconfig-r2307-20261127    gcc-8.5.0  sparse
sparc                randconfig-r2307-20261128    gcc-13.5.0 sparse
sparc                randconfig-r2311-20261127    gcc-14     sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261129    gcc-14
sparc64               randconfig-1001-20261129    gcc-14
sparc64               randconfig-2000-20261127    clang-24
sparc64               randconfig-2000-20261127    gcc-13.5.0
sparc64               randconfig-2000-20261128    gcc-10.5.0
sparc64               randconfig-2001-20261127    gcc-13.5.0
sparc64               randconfig-2001-20261128    gcc-10.5.0
sparc64               randconfig-2200-20261127    clang-20   smatch
sparc64               randconfig-2200-20261128    clang-24   smatch
sparc64              randconfig-r2101-20261127    gcc-15.3.0 cocci
sparc64              randconfig-r2104-20261127    gcc-15.3.0 cocci
sparc64              randconfig-r2105-20261127    gcc-14.4.0 cocci
sparc64              randconfig-r2105-20261127    gcc-15.3.0 cocci
sparc64              randconfig-r2111-20261127    gcc-14.4.0 cocci
sparc64              randconfig-r2301-20261127    clang-17   sparse
sparc64              randconfig-r2301-20261127    gcc-12.5.0 sparse
sparc64              randconfig-r2301-20261127    gcc-8.5.0  sparse
sparc64              randconfig-r2304-20261127    gcc-8.5.0  sparse
um                                alldefconfig    gcc-16.2.0
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261129    gcc-14
um                    randconfig-1001-20261129    gcc-14
um                    randconfig-2000-20261127    gcc-13
um                    randconfig-2000-20261127    gcc-13.5.0
um                    randconfig-2000-20261128    gcc-10.5.0
um                    randconfig-2001-20261127    clang-24
um                    randconfig-2001-20261127    gcc-13.5.0
um                    randconfig-2001-20261128    gcc-10.5.0
um                    randconfig-2200-20261127    clang-24   smatch
um                    randconfig-2200-20261128    gcc-12     smatch
um                   randconfig-r2102-20261127    gcc-14.4.0 cocci
um                   randconfig-r2102-20261127    gcc-15.3.0 cocci
um                   randconfig-r2105-20261127    gcc-13.5.0 cocci
um                   randconfig-r2106-20261127    gcc-11.5.0 cocci
um                   randconfig-r2107-20261127    clang-24   cocci
um                   randconfig-r2108-20261128    gcc-12.5.0 cocci
um                   randconfig-r2109-20261127    gcc-11.5.0 cocci
um                   randconfig-r2111-20261127    clang-24   cocci
um                   randconfig-r2300-20261127    clang-17   sparse
um                   randconfig-r2300-20261127    gcc-12.5.0 sparse
um                   randconfig-r2300-20261127    gcc-9.5.0  sparse
um                   randconfig-r2301-20261127    gcc-12.5.0 sparse
um                   randconfig-r2305-20261127    gcc-12.5.0 sparse
um                   randconfig-r2306-20261127    gcc-8.5.0  sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261129    gcc-14
x86_64      buildonly-randconfig-1000-20261130    gcc-14
x86_64      buildonly-randconfig-1001-20261129    gcc-14
x86_64      buildonly-randconfig-1001-20261130    gcc-14
x86_64      buildonly-randconfig-1002-20261129    gcc-14
x86_64      buildonly-randconfig-1002-20261130    gcc-14
x86_64      buildonly-randconfig-1003-20261129    gcc-14
x86_64      buildonly-randconfig-1003-20261130    gcc-14
x86_64      buildonly-randconfig-1004-20261129    gcc-14
x86_64      buildonly-randconfig-1004-20261130    gcc-14
x86_64      buildonly-randconfig-1005-20261129    gcc-14
x86_64      buildonly-randconfig-1005-20261130    gcc-14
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
x86_64                randconfig-2000-20261127    gcc-14
x86_64                randconfig-2000-20261128    gcc-14
x86_64                randconfig-2001-20261127    gcc-14
x86_64                randconfig-2001-20261128    gcc-14
x86_64                randconfig-2002-20261127    gcc-14
x86_64                randconfig-2002-20261128    gcc-14
x86_64                randconfig-2003-20261127    gcc-14
x86_64                randconfig-2003-20261128    gcc-14
x86_64                randconfig-2004-20261127    gcc-14
x86_64                randconfig-2004-20261128    gcc-14
x86_64                randconfig-2005-20261127    gcc-14
x86_64                randconfig-2005-20261128    gcc-14
x86_64                randconfig-2100-20261127    clang-22   cocci
x86_64                randconfig-2100-20261128    clang-22   cocci
x86_64                randconfig-2101-20261127    clang-22   cocci
x86_64                randconfig-2101-20261128    clang-22   cocci
x86_64                randconfig-2102-20261127    clang-22   cocci
x86_64                randconfig-2102-20261128    clang-22   cocci
x86_64                randconfig-2103-20261127    clang-22   cocci
x86_64                randconfig-2103-20261128    clang-22   cocci
x86_64                randconfig-2104-20261127    clang-22   cocci
x86_64                randconfig-2104-20261128    clang-22   cocci
x86_64                randconfig-2105-20261127    clang-22   cocci
x86_64                randconfig-2105-20261128    clang-22   cocci
x86_64                randconfig-2200-20261127    gcc-14     smatch
x86_64                randconfig-2200-20261128    clang-22   smatch
x86_64                randconfig-2300-20261127    gcc-13     sparse
x86_64                randconfig-2300-20261128    gcc-14     sparse
x86_64                randconfig-2301-20261127    gcc-13     sparse
x86_64                randconfig-2301-20261128    gcc-14     sparse
x86_64                randconfig-2302-20261127    gcc-13     sparse
x86_64                randconfig-2302-20261128    gcc-14     sparse
x86_64               randconfig-r2106-20261127    clang-24   cocci
x86_64               randconfig-r2108-20261128    gcc-9.5.0  cocci
x86_64               randconfig-r2109-20261127    gcc-13.5.0 cocci
x86_64               randconfig-r2109-20261128    gcc-9.5.0  cocci
x86_64               randconfig-r2111-20261127    gcc-11.5.0 cocci
x86_64               randconfig-r2304-20261127    clang-22   sparse
x86_64               randconfig-r2308-20261127    gcc-14     sparse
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
xtensa                randconfig-2000-20261127    gcc-12.5.0
xtensa                randconfig-2000-20261128    gcc-16.2.0
xtensa                randconfig-2001-20261127    gcc-12.5.0
xtensa                randconfig-2001-20261128    gcc-16.2.0
xtensa                randconfig-2200-20261127    gcc-10.5.0 smatch
xtensa                randconfig-2200-20261128    gcc-8.5.0  smatch
xtensa               randconfig-r2103-20261127    gcc-14.4.0 cocci
xtensa               randconfig-r2104-20261127    gcc-13.5.0 cocci
xtensa               randconfig-r2107-20261127    gcc-11.5.0 cocci
xtensa               randconfig-r2300-20261127    clang-22   sparse
xtensa               randconfig-r2302-20261127    gcc-16.2.0 sparse
xtensa               randconfig-r2302-20261127    gcc-9.5.0  sparse
xtensa               randconfig-r2308-20261127    gcc-9.5.0  sparse
xtensa               randconfig-r2309-20261127    gcc-15.3.0 sparse
xtensa               randconfig-r2311-20261127    gcc-8.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
