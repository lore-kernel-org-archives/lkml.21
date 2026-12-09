Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791155;
	b=mS503Vvs1nr/PgtcIA6OKgqHMOgMG9rppvuendNWUc6ZXXSNuI/GVeOY+bQ3xOEAFqFP
	 JAySLNiq9KJDAMW0Nj5vO+/6ZCzZFT0r1bOAHCHv5KzY+f+4e/kuYwouFyvssT9npXSHO
	 hyUGFosdtrYEgkmeKHinW6a/irVMAUwH51vlsVTf1+g7ZRYcsO0RS7Esj89IVpcSNsMX4
	 nd/kUmHpj7p4n/TC+4JH9Y7org87uyGo1KuMIlXBkDYbJbdyegxyG0N5aPmCyk5YoLkX0
	 1os9xwOnFZXI4YEbossonXUhb8qdhcZ49x6DYneyqlGVBytyG0zWc312KUGKf8HO5dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791155;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ik8PIejkIKSRAhNf2IUkCm9dbyrHmOtX1KHh/+ycmnY=;
	b=py4zLkrrULUN+iWQ/NOjjLYqGa/t6tmu0vkIbEAxmS4v9KJDInjloPShSfiav/6kiLfH
	 yuff9NY8RFfw4Tf5xoJ5BUwsqVJekgfJQw/CdCUxj1wjM32Dra9Z8w89hRY/wAAn5mGL2
	 geN6N2ZJuf3gsxnjo1uqZJ6BzpUedLy5dLKodHET6AW1o3/tfxsupMfoOSUarGFBChAY2
	 GyP6QsAZ1aVHLpxixFO8RzhW06P3FO+atMHITZNwV8+IQhNu7dUjcc85ZXB36qBkrA74X
	 FYLkk2/afPgKISeows9XwQbXrPyk8ODpYGyNwXkejXV/1kTsI4w57vMYY/X1BfPFBZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fRKxL5u6;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 292FB606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 04:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 292FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fRKxL5u6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796791156; x=1828327156;
  h=date:from:to:cc:subject:message-id;
  bh=ik8PIejkIKSRAhNf2IUkCm9dbyrHmOtX1KHh/+ycmnY=;
  b=fRKxL5u6hVOKrzdmil51lavjsLYN6MQ6/3slzbgUcCsgrljmsO8AOyFj
   Ny+tp5q4ANWR9ZtWkcIoR8hHWSm9AT5gwKPJQnkw8WreFbBnkwyt6asN8
   2x+hXsHFsmuqb3pz53USFGP6dkOq3NhY/6JTswNNxvoZo+g7GT68HQm5S
   0tG7q+EA/0No9sjSU4Zf7HPA9YF1/F5nVyLpu++5YnzYRkqlM4/LDhZpl
   BuCMIEOGBokEXvfDsBnIA0fCaSjKKIrhE5TCIP01Zrr3/PORr2g+s9srP
   qlGzZkfUxQuNfsfJslQ9z18Kq17xYYcCkpLEAaUP8gWJ1+q2PvoAILJ/d
   g==;
X-CSE-ConnectionGUID: vn9CaUWHRrqxdGRPXK2RuQ==
X-CSE-MsgGUID: auo34nDfQK6CtrTinShmwA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5772260"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5772260"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 20:39:15 -0800
X-CSE-ConnectionGUID: n8e3R0YuSJ29y+cINxuKag==
X-CSE-MsgGUID: 53aivaQqSQum9TP/3XYX6A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15574485"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 08 Dec 2026 20:39:12 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb9SN-000000001m5-1uzd;
	Wed, 09 Dec 2026 04:39:07 +0000
Date: Wed, 09 Dec 2026 12:38:33 +0800
From: kernel test robot <lkp@intel.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [paulmck-rcu:dev.2026.12.02a] BUILD SUCCESS
 c584bb05195011ae8675d5df550d690f2f19afd9
Message-ID: <20261209123833.UYmRXIX5-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/paulmck/linux-rcu.git dev.2026.12.02a
branch HEAD: c584bb05195011ae8675d5df550d690f2f19afd9  rcutorture: Fix null-ptr oops in rcu_gpwrap_lag_cleanup()

elapsed time: 774m

configs tested: 724
configs skipped: 15

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261208    gcc-8.5.0
alpha                 randconfig-2001-20261208    gcc-8.5.0
alpha                 randconfig-2200-20261207    gcc-10.5.0 smatch
alpha                 randconfig-2200-20261208    gcc-9.5.0  smatch
alpha                randconfig-r2100-20261208    gcc-12.5.0 cocci
alpha                randconfig-r2102-20261208    clang-24   cocci
alpha                randconfig-r2102-20261208    gcc-8.5.0  cocci
alpha                randconfig-r2104-20261208    clang-24   cocci
alpha                randconfig-r2107-20261208    gcc-8.5.0  cocci
alpha                randconfig-r2107-20261208    gcc-9.5.0  cocci
alpha                randconfig-r2108-20261208    clang-22   cocci
alpha                randconfig-r2108-20261208    gcc-14     cocci
alpha                randconfig-r2109-20261208    clang-22   cocci
alpha                randconfig-r2109-20261208    gcc-8.5.0  cocci
alpha                randconfig-r2301-20261208    gcc-14     sparse
alpha                randconfig-r2304-20261208    gcc-14     sparse
alpha                randconfig-r2306-20261208    gcc-14.4.0 sparse
alpha                randconfig-r2307-20261208    gcc-15.3.0 sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                           axs103_defconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                          haps_hs_defconfig    gcc-16.2.0
arc                      haps_hs_smp_defconfig    gcc-16.2.0
arc                         nsim_700_defconfig    clang-24
arc                   randconfig-2000-20261208    gcc-8.5.0
arc                   randconfig-2001-20261208    gcc-8.5.0
arc                   randconfig-2002-20261208    gcc-8.5.0
arc                   randconfig-2003-20261208    gcc-8.5.0
arc                   randconfig-2004-20261208    gcc-8.5.0
arc                   randconfig-2005-20261208    gcc-8.5.0
arc                   randconfig-2006-20261208    gcc-15.3.0
arc                   randconfig-2007-20261208    gcc-15.3.0
arc                   randconfig-2200-20261208    gcc-9.5.0  smatch
arc                  randconfig-r2100-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2101-20261208    gcc-16.2.0 cocci
arc                  randconfig-r2102-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2103-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2109-20261208    gcc-12.5.0 cocci
arc                  randconfig-r2110-20261208    gcc-16.2.0 cocci
arc                  randconfig-r2302-20261208    gcc-8.5.0  sparse
arc                  randconfig-r2303-20261208    gcc-12.5.0 sparse
arc                  randconfig-r2305-20261208    gcc-8.5.0  sparse
arc                  randconfig-r2308-20261208    gcc-16.2.0 sparse
arc                  randconfig-r2309-20261208    gcc-16.2.0 sparse
arc                  randconfig-r2311-20261208    clang-24   sparse
arc                            tb10x_defconfig    clang-19
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                         keystone_defconfig    gcc-16.2.0
arm                             mmp2_defconfig    clang-19
arm                           moxart_defconfig    clang-19
arm                           moxart_defconfig    clang-24
arm                        multi_v4t_defconfig    clang-19
arm                         multi_v7_defconfig    clang-17
arm                          mv78xx0_defconfig    gcc-16.2.0
arm                         mvebu_v7_defconfig    gcc-16.2.0
arm                           pxa3xx_defconfig    clang-24
arm                              pxa_defconfig    clang-17
arm                   randconfig-2000-20261207    clang-24
arm                   randconfig-2000-20261208    gcc-15.3.0
arm                   randconfig-2001-20261207    clang-24
arm                   randconfig-2001-20261208    gcc-15.3.0
arm                   randconfig-2002-20261207    clang-24
arm                   randconfig-2002-20261208    gcc-15.3.0
arm                   randconfig-2003-20261208    gcc-15.3.0
arm                   randconfig-2004-20261208    gcc-15.3.0
arm                   randconfig-2005-20261208    gcc-15.3.0
arm                   randconfig-2006-20261208    gcc-15.3.0
arm                   randconfig-2200-20261207    clang-24   smatch
arm                   randconfig-2200-20261208    gcc-8.5.0  smatch
arm                  randconfig-r2102-20261208    gcc-12.5.0 cocci
arm                  randconfig-r2103-20261208    gcc-8.5.0  cocci
arm                  randconfig-r2104-20261208    gcc-16.2.0 cocci
arm                  randconfig-r2105-20261208    clang-17   cocci
arm                  randconfig-r2105-20261208    gcc-16.2.0 cocci
arm                  randconfig-r2107-20261208    clang-18   cocci
arm                  randconfig-r2110-20261208    clang-22   cocci
arm                  randconfig-r2111-20261208    gcc-12.5.0 cocci
arm                  randconfig-r2111-20261208    gcc-8.5.0  cocci
arm                  randconfig-r2300-20261208    clang-22   sparse
arm                  randconfig-r2300-20261208    clang-24   sparse
arm                  randconfig-r2303-20261208    gcc-8.5.0  sparse
arm                  randconfig-r2307-20261208    clang-24   sparse
arm                  randconfig-r2308-20261208    clang-24   sparse
arm                          s5pv210_defconfig    clang-17
arm                        spear13xx_defconfig    clang-17
arm                         spear3xx_defconfig    gcc-16.2.0
arm                         vexpress_defconfig    clang-24
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261207    clang-24
arm64                 randconfig-2000-20261208    gcc-15.3.0
arm64                 randconfig-2001-20261207    clang-24
arm64                 randconfig-2001-20261208    gcc-15.3.0
arm64                 randconfig-2002-20261207    clang-24
arm64                 randconfig-2002-20261208    gcc-15.3.0
arm64                 randconfig-2003-20261207    gcc-8.5.0
arm64                 randconfig-2003-20261208    gcc-10.5.0
arm64                 randconfig-2004-20261207    gcc-8.5.0
arm64                 randconfig-2004-20261208    gcc-10.5.0
arm64                 randconfig-2005-20261207    gcc-8.5.0
arm64                 randconfig-2005-20261208    gcc-10.5.0
arm64                 randconfig-2006-20261207    gcc-8.5.0
arm64                 randconfig-2006-20261208    gcc-10.5.0
arm64                 randconfig-2200-20261208    gcc-10.5.0 smatch
arm64                randconfig-r2102-20261208    gcc-16.2.0 cocci
arm64                randconfig-r2103-20261208    clang-17   cocci
arm64                randconfig-r2106-20261208    clang-22   cocci
arm64                randconfig-r2106-20261208    gcc-14     cocci
arm64                randconfig-r2107-20261208    gcc-13     cocci
arm64                randconfig-r2108-20261208    gcc-8.5.0  cocci
arm64                randconfig-r2300-20261208    gcc-8.5.0  sparse
arm64                randconfig-r2305-20261208    gcc-16.2.0 sparse
arm64                randconfig-r2309-20261208    clang-24   sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261207    clang-17
csky                  randconfig-2000-20261208    clang-24
csky                  randconfig-2001-20261207    clang-17
csky                  randconfig-2001-20261208    clang-24
csky                  randconfig-2002-20261207    gcc-8.5.0
csky                  randconfig-2002-20261208    gcc-10.5.0
csky                  randconfig-2003-20261207    gcc-8.5.0
csky                  randconfig-2003-20261208    gcc-10.5.0
csky                  randconfig-2200-20261207    gcc-14.4.0 smatch
csky                  randconfig-2200-20261208    gcc-13.5.0 smatch
csky                 randconfig-r2100-20261208    gcc-16.2.0 cocci
csky                 randconfig-r2102-20261208    clang-17   cocci
csky                 randconfig-r2102-20261208    gcc-12.5.0 cocci
csky                 randconfig-r2103-20261207    gcc-15.3.0 cocci
csky                 randconfig-r2106-20261208    gcc-10.5.0 cocci
csky                 randconfig-r2106-20261208    gcc-9.5.0  cocci
csky                 randconfig-r2107-20261208    gcc-8.5.0  cocci
csky                 randconfig-r2108-20261208    clang-22   cocci
csky                 randconfig-r2108-20261208    gcc-12.5.0 cocci
csky                 randconfig-r2109-20261208    gcc-16.2.0 cocci
csky                 randconfig-r2111-20261208    gcc-8.5.0  cocci
csky                 randconfig-r2300-20261208    gcc-11.5.0 sparse
csky                 randconfig-r2302-20261208    gcc-8.5.0  sparse
csky                 randconfig-r2303-20261208    gcc-11.5.0 sparse
csky                 randconfig-r2303-20261208    gcc-8.5.0  sparse
csky                 randconfig-r2308-20261208    gcc-16.2.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261207    clang-17
hexagon               randconfig-2000-20261208    clang-24
hexagon               randconfig-2001-20261207    clang-17
hexagon               randconfig-2001-20261208    clang-24
hexagon               randconfig-2002-20261207    gcc-8.5.0
hexagon               randconfig-2002-20261208    gcc-9.5.0
hexagon               randconfig-2003-20261207    gcc-8.5.0
hexagon               randconfig-2003-20261208    gcc-9.5.0
hexagon               randconfig-2200-20261208    clang-24   smatch
hexagon              randconfig-r2101-20261208    clang-24   cocci
hexagon              randconfig-r2103-20261208    clang-24   cocci
hexagon              randconfig-r2108-20261208    gcc-9.5.0  cocci
hexagon              randconfig-r2111-20261208    clang-22   cocci
hexagon              randconfig-r2300-20261208    gcc-16.2.0 sparse
hexagon              randconfig-r2300-20261208    gcc-8.5.0  sparse
hexagon              randconfig-r2301-20261208    gcc-11.5.0 sparse
hexagon              randconfig-r2306-20261208    clang-24   sparse
hexagon              randconfig-r2307-20261208    gcc-14.4.0 sparse
hexagon              randconfig-r2309-20261208    gcc-15.3.0 sparse
hexagon              randconfig-r2310-20261208    clang-24   sparse
i386                              alldefconfig    gcc-16.2.0
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261209    clang-22
i386        buildonly-randconfig-1001-20261209    clang-22
i386        buildonly-randconfig-1002-20261209    clang-22
i386        buildonly-randconfig-1003-20261209    clang-22
i386        buildonly-randconfig-1004-20261209    clang-22
i386        buildonly-randconfig-1005-20261209    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261208    gcc-14
i386                  randconfig-2001-20261208    gcc-14
i386                  randconfig-2002-20261208    gcc-14
i386                  randconfig-2003-20261208    gcc-14
i386                  randconfig-2004-20261208    gcc-14
i386                  randconfig-2005-20261208    gcc-14
i386                  randconfig-2006-20261207    gcc-14
i386                  randconfig-2006-20261208    gcc-14
i386                  randconfig-2007-20261207    gcc-14
i386                  randconfig-2007-20261208    gcc-14
i386                  randconfig-2008-20261207    gcc-14
i386                  randconfig-2008-20261208    gcc-14
i386                  randconfig-2009-20261207    gcc-14
i386                  randconfig-2009-20261208    gcc-14
i386                  randconfig-2010-20261207    gcc-14
i386                  randconfig-2010-20261208    gcc-14
i386                  randconfig-2011-20261207    gcc-14
i386                  randconfig-2011-20261208    gcc-14
i386                  randconfig-2012-20261207    gcc-14
i386                  randconfig-2012-20261208    gcc-14
i386                  randconfig-2100-20261207    clang-22   cocci
i386                  randconfig-2100-20261208    clang-22   cocci
i386                  randconfig-2101-20261207    clang-22   cocci
i386                  randconfig-2101-20261208    clang-22   cocci
i386                  randconfig-2102-20261207    clang-22   cocci
i386                  randconfig-2102-20261208    clang-22   cocci
i386                  randconfig-2103-20261207    clang-22   cocci
i386                  randconfig-2103-20261208    clang-22   cocci
i386                  randconfig-2104-20261207    clang-22   cocci
i386                  randconfig-2104-20261208    clang-22   cocci
i386                  randconfig-2105-20261207    clang-22   cocci
i386                  randconfig-2105-20261208    clang-22   cocci
i386                  randconfig-2200-20261207    clang-22   smatch
i386                  randconfig-2200-20261208    clang-22   smatch
i386                  randconfig-2300-20261207    clang-22   sparse
i386                  randconfig-2300-20261208    clang-22   sparse
i386                  randconfig-2301-20261207    clang-22   sparse
i386                  randconfig-2301-20261208    clang-22   sparse
i386                  randconfig-2302-20261207    clang-22   sparse
i386                  randconfig-2302-20261208    clang-22   sparse
i386                 randconfig-r2104-20261207    gcc-15.3.0 cocci
i386                 randconfig-r2104-20261208    clang-17   cocci
i386                 randconfig-r2109-20261208    gcc-14     cocci
i386                 randconfig-r2110-20261208    gcc-8.5.0  cocci
i386                 randconfig-r2300-20261208    gcc-14     sparse
i386                 randconfig-r2301-20261208    clang-24   sparse
i386                 randconfig-r2303-20261208    gcc-11.5.0 sparse
i386                 randconfig-r2303-20261208    gcc-16.2.0 sparse
i386                 randconfig-r2304-20261208    gcc-11.5.0 sparse
i386                 randconfig-r2304-20261208    gcc-16.2.0 sparse
i386                 randconfig-r2305-20261208    gcc-8.5.0  sparse
i386                 randconfig-r2306-20261208    gcc-13.5.0 sparse
i386                 randconfig-r2311-20261208    clang-24   sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-22
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261207    gcc-16.2.0
loongarch             randconfig-2000-20261208    gcc-16.2.0
loongarch             randconfig-2001-20261207    gcc-16.2.0
loongarch             randconfig-2001-20261208    gcc-16.2.0
loongarch             randconfig-2002-20261207    gcc-8.5.0
loongarch             randconfig-2002-20261208    gcc-9.5.0
loongarch             randconfig-2003-20261207    gcc-8.5.0
loongarch             randconfig-2003-20261208    gcc-9.5.0
loongarch             randconfig-2200-20261208    clang-18   smatch
loongarch             randconfig-2200-20261208    clang-21   smatch
loongarch            randconfig-r2100-20261208    gcc-16.2.0 cocci
loongarch            randconfig-r2104-20261208    gcc-12.5.0 cocci
loongarch            randconfig-r2109-20261208    clang-18   cocci
loongarch            randconfig-r2110-20261208    gcc-8.5.0  cocci
loongarch            randconfig-r2302-20261208    gcc-11.5.0 sparse
loongarch            randconfig-r2305-20261208    gcc-11.5.0 sparse
loongarch            randconfig-r2306-20261208    gcc-12.5.0 sparse
loongarch            randconfig-r2307-20261208    clang-24   sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                           amiga_defconfig    gcc-16.2.0
m68k                          apollo_defconfig    clang-19
m68k                                 defconfig    clang-22
m68k                                 defconfig    clang-24
m68k                         m5272c3_defconfig    clang-19
m68k                         m5272c3_defconfig    gcc-16.2.0
m68k                       m54418evb_defconfig    clang-17
m68k                         mvme147_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261208    gcc-8.5.0
m68k                  randconfig-2001-20261208    gcc-8.5.0
m68k                  randconfig-2200-20261208    gcc-8.5.0  smatch
m68k                 randconfig-r2100-20261208    clang-24   cocci
m68k                 randconfig-r2100-20261208    gcc-12.5.0 cocci
m68k                 randconfig-r2101-20261208    gcc-13.5.0 cocci
m68k                 randconfig-r2105-20261208    clang-24   cocci
m68k                 randconfig-r2106-20261208    gcc-8.5.0  cocci
m68k                 randconfig-r2107-20261208    gcc-8.5.0  cocci
m68k                 randconfig-r2108-20261208    clang-18   cocci
m68k                 randconfig-r2108-20261208    gcc-8.5.0  cocci
m68k                 randconfig-r2109-20261208    gcc-9.5.0  cocci
m68k                 randconfig-r2300-20261208    gcc-16.2.0 sparse
m68k                 randconfig-r2301-20261208    gcc-8.5.0  sparse
m68k                 randconfig-r2304-20261208    gcc-12.5.0 sparse
m68k                 randconfig-r2306-20261208    gcc-16.2.0 sparse
m68k                 randconfig-r2308-20261208    gcc-12.5.0 sparse
m68k                 randconfig-r2308-20261208    gcc-9.5.0  sparse
m68k                         stmark2_defconfig    gcc-16.2.0
m68k                           sun3x_defconfig    gcc-16.2.0
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-22
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261208    gcc-8.5.0
microblaze            randconfig-2001-20261208    gcc-8.5.0
microblaze            randconfig-2200-20261208    gcc-9.5.0  smatch
microblaze           randconfig-r2101-20261208    clang-24   cocci
microblaze           randconfig-r2107-20261208    clang-22   cocci
microblaze           randconfig-r2108-20261208    gcc-10.5.0 cocci
microblaze           randconfig-r2109-20261208    gcc-10.5.0 cocci
microblaze           randconfig-r2301-20261208    gcc-11.5.0 sparse
microblaze           randconfig-r2303-20261208    clang-22   sparse
microblaze           randconfig-r2303-20261208    gcc-14     sparse
microblaze           randconfig-r2304-20261208    clang-22   sparse
microblaze           randconfig-r2306-20261208    gcc-9.5.0  sparse
microblaze           randconfig-r2307-20261208    gcc-13.5.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                         bcm63xx_defconfig    gcc-16.2.0
mips                        bmips_be_defconfig    gcc-16.2.0
mips                       bmips_stb_defconfig    gcc-16.2.0
mips                      cu1830-neo_defconfig    gcc-16.2.0
mips                      decstation_defconfig    gcc-16.2.0
mips                             gpr_defconfig    clang-24
mips                      loongson2k_defconfig    clang-19
mips                           malta_defconfig    clang-24
mips                       maltaaprp_defconfig    clang-17
mips                         omega2p_defconfig    clang-24
mips                  randconfig-2000-20261207    gcc-16.2.0
mips                  randconfig-2000-20261208    gcc-15.3.0
mips                  randconfig-2001-20261207    gcc-16.2.0
mips                  randconfig-2001-20261208    gcc-15.3.0
mips                  randconfig-2002-20261207    gcc-16.2.0
mips                  randconfig-2002-20261208    gcc-15.3.0
mips                  randconfig-2200-20261208    clang-17   smatch
mips                 randconfig-r2101-20261208    gcc-12.5.0 cocci
mips                 randconfig-r2101-20261208    gcc-16.2.0 cocci
mips                 randconfig-r2102-20261208    gcc-16.2.0 cocci
mips                 randconfig-r2105-20261208    gcc-16.2.0 cocci
mips                 randconfig-r2111-20261208    gcc-9.5.0  cocci
mips                 randconfig-r2300-20261208    gcc-12.5.0 sparse
mips                 randconfig-r2302-20261208    gcc-16.2.0 sparse
mips                 randconfig-r2307-20261208    gcc-12.5.0 sparse
mips                 randconfig-r2311-20261208    gcc-16.2.0 sparse
mips                           rm200_defconfig    clang-24
mips                           rm200_defconfig    gcc-16.2.0
mips                    sb1250_swarm_defconfig    gcc-16.2.0
nios2                             alldefconfig    gcc-16.2.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-22
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261207    gcc-16.2.0
nios2                 randconfig-2000-20261208    gcc-16.2.0
nios2                 randconfig-2001-20261207    gcc-16.2.0
nios2                 randconfig-2001-20261208    gcc-16.2.0
nios2                 randconfig-2002-20261207    gcc-8.5.0
nios2                 randconfig-2002-20261208    gcc-9.5.0
nios2                 randconfig-2003-20261207    gcc-8.5.0
nios2                 randconfig-2003-20261208    gcc-9.5.0
nios2                 randconfig-2200-20261208    gcc-11.5.0 smatch
nios2                randconfig-r2101-20261208    clang-17   cocci
nios2                randconfig-r2107-20261208    gcc-10.5.0 cocci
nios2                randconfig-r2107-20261208    gcc-14     cocci
nios2                randconfig-r2108-20261208    gcc-16.2.0 cocci
nios2                randconfig-r2110-20261208    gcc-9.5.0  cocci
nios2                randconfig-r2304-20261208    gcc-11.5.0 sparse
nios2                randconfig-r2305-20261208    clang-24   sparse
nios2                randconfig-r2308-20261208    clang-24   sparse
nios2                randconfig-r2309-20261208    gcc-13.5.0 sparse
nios2                randconfig-r2311-20261208    gcc-15.3.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc          de0_nano_multicore_defconfig    gcc-16.2.0
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261207    gcc-16.2.0
openrisc              randconfig-2000-20261208    gcc-15.3.0
openrisc              randconfig-2001-20261207    gcc-16.2.0
openrisc              randconfig-2001-20261208    gcc-15.3.0
openrisc              randconfig-2002-20261207    gcc-16.2.0
openrisc              randconfig-2002-20261208    gcc-15.3.0
openrisc              randconfig-2200-20261207    gcc-16.2.0 smatch
openrisc              randconfig-2200-20261208    gcc-13.5.0 smatch
openrisc             randconfig-r2103-20261208    gcc-12.5.0 cocci
openrisc             randconfig-r2106-20261208    gcc-12.5.0 cocci
openrisc             randconfig-r2111-20261208    gcc-14     cocci
openrisc             randconfig-r2301-20261208    clang-22   sparse
openrisc             randconfig-r2301-20261208    gcc-12.5.0 sparse
openrisc             randconfig-r2301-20261208    gcc-16.2.0 sparse
openrisc             randconfig-r2307-20261208    gcc-16.2.0 sparse
openrisc             randconfig-r2310-20261208    gcc-9.5.0  sparse
openrisc                  simple_smp_defconfig    clang-17
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-2000-20261207    gcc-16.2.0
parisc                randconfig-2000-20261208    gcc-16.2.0
parisc                randconfig-2001-20261207    gcc-16.2.0
parisc                randconfig-2001-20261208    gcc-16.2.0
parisc                randconfig-2002-20261207    gcc-14.4.0
parisc                randconfig-2002-20261208    gcc-13.5.0
parisc                randconfig-2003-20261207    gcc-14.4.0
parisc                randconfig-2003-20261208    gcc-13.5.0
parisc                randconfig-2200-20261207    gcc-16.2.0 smatch
parisc                randconfig-2200-20261208    gcc-8.5.0  smatch
parisc               randconfig-r2101-20261207    gcc-15.3.0 cocci
parisc               randconfig-r2101-20261208    gcc-12.5.0 cocci
parisc               randconfig-r2102-20261208    gcc-13.5.0 cocci
parisc               randconfig-r2105-20261208    gcc-12.5.0 cocci
parisc               randconfig-r2105-20261208    gcc-8.5.0  cocci
parisc               randconfig-r2106-20261208    gcc-16.2.0 cocci
parisc               randconfig-r2106-20261208    gcc-8.5.0  cocci
parisc               randconfig-r2108-20261208    gcc-8.5.0  cocci
parisc               randconfig-r2109-20261208    gcc-8.5.0  cocci
parisc               randconfig-r2302-20261208    gcc-12.5.0 sparse
parisc               randconfig-r2306-20261208    clang-24   sparse
parisc               randconfig-r2306-20261208    gcc-16.2.0 sparse
parisc               randconfig-r2308-20261208    gcc-15.3.0 sparse
parisc               randconfig-r2310-20261208    clang-24   sparse
parisc               randconfig-r2310-20261208    gcc-12.5.0 sparse
parisc               randconfig-r2310-20261208    gcc-15.3.0 sparse
parisc64                             defconfig    clang-22
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                     amigaone_defconfig    clang-24
powerpc                       bamboo_defconfig    gcc-16.2.0
powerpc                       cm5200_defconfig    clang-24
powerpc                    lite5200b_defconfig    gcc-16.2.0
powerpc                    microwatt_defconfig    clang-24
powerpc                      mpc5200_defconfig    clang-24
powerpc                  mpc8313_rdb_defconfig    clang-17
powerpc                  mpc832x_rdb_defconfig    gcc-16.2.0
powerpc                  mpc834x_itx_defconfig    gcc-16.2.0
powerpc                   mpc885_ads_defconfig    gcc-16.2.0
powerpc                       pcm030_defconfig    gcc-16.2.0
powerpc                      ppa8548_defconfig    gcc-16.2.0
powerpc                        ppc64_defconfig    gcc-16.2.0
powerpc               randconfig-2000-20261207    gcc-8.5.0
powerpc               randconfig-2000-20261208    clang-24
powerpc               randconfig-2001-20261207    gcc-8.5.0
powerpc               randconfig-2001-20261208    clang-24
powerpc               randconfig-2002-20261207    gcc-8.5.0
powerpc               randconfig-2002-20261208    clang-24
powerpc               randconfig-2003-20261207    gcc-14.4.0
powerpc               randconfig-2003-20261208    gcc-13.5.0
powerpc               randconfig-2004-20261207    gcc-14.4.0
powerpc               randconfig-2004-20261208    gcc-13.5.0
powerpc               randconfig-2200-20261207    gcc-8.5.0  smatch
powerpc               randconfig-2200-20261208    gcc-12.5.0 smatch
powerpc              randconfig-r2102-20261207    gcc-15.3.0 cocci
powerpc              randconfig-r2104-20261208    clang-24   cocci
powerpc              randconfig-r2104-20261208    gcc-8.5.0  cocci
powerpc              randconfig-r2109-20261208    gcc-8.5.0  cocci
powerpc              randconfig-r2110-20261208    gcc-8.5.0  cocci
powerpc              randconfig-r2111-20261208    gcc-13     cocci
powerpc              randconfig-r2302-20261208    gcc-14     sparse
powerpc              randconfig-r2304-20261208    clang-24   sparse
powerpc              randconfig-r2304-20261208    gcc-16.2.0 sparse
powerpc              randconfig-r2304-20261208    gcc-8.5.0  sparse
powerpc              randconfig-r2305-20261208    clang-22   sparse
powerpc              randconfig-r2305-20261208    gcc-14     sparse
powerpc              randconfig-r2311-20261208    gcc-9.5.0  sparse
powerpc                      skiroot_defconfig    gcc-16.2.0
powerpc                      taishan_defconfig    clang-19
powerpc                      tqm8541_defconfig    gcc-16.2.0
powerpc                      tqm8555_defconfig    gcc-16.2.0
powerpc                  xes_mpc85xx_defconfig    gcc-16.2.0
powerpc64             randconfig-2000-20261207    gcc-8.5.0
powerpc64             randconfig-2000-20261208    clang-24
powerpc64             randconfig-2001-20261207    gcc-8.5.0
powerpc64             randconfig-2001-20261208    clang-24
powerpc64             randconfig-2002-20261207    gcc-8.5.0
powerpc64             randconfig-2002-20261208    clang-24
powerpc64             randconfig-2003-20261207    gcc-14.4.0
powerpc64             randconfig-2003-20261208    gcc-13.5.0
powerpc64             randconfig-2004-20261207    gcc-14.4.0
powerpc64             randconfig-2004-20261208    gcc-13.5.0
powerpc64             randconfig-2200-20261208    gcc-10.5.0 smatch
powerpc64            randconfig-r2103-20261208    gcc-13.5.0 cocci
powerpc64            randconfig-r2106-20261208    clang-22   cocci
powerpc64            randconfig-r2110-20261208    clang-22   cocci
powerpc64            randconfig-r2301-20261208    gcc-8.5.0  sparse
powerpc64            randconfig-r2305-20261208    gcc-16.2.0 sparse
powerpc64            randconfig-r2309-20261208    clang-24   sparse
powerpc64            randconfig-r2309-20261208    gcc-9.5.0  sparse
powerpc64            randconfig-r2310-20261208    gcc-14.4.0 sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                     nommu_virt_defconfig    clang-24
riscv                 randconfig-2000-20261208    clang-17
riscv                 randconfig-2000-20261208    clang-24
riscv                 randconfig-2001-20261208    clang-17
riscv                 randconfig-2001-20261208    clang-24
riscv                 randconfig-2002-20261208    clang-17
riscv                 randconfig-2002-20261208    clang-24
riscv                 randconfig-2003-20261208    clang-17
riscv                 randconfig-2003-20261208    clang-24
riscv                 randconfig-2004-20261208    clang-17
riscv                 randconfig-2004-20261208    clang-24
riscv                 randconfig-2005-20261208    clang-17
riscv                 randconfig-2005-20261208    clang-24
riscv                 randconfig-2006-20261208    gcc-11.5.0
riscv                 randconfig-2007-20261208    gcc-11.5.0
riscv                 randconfig-2200-20261208    gcc-12.5.0 smatch
riscv                randconfig-r2100-20261208    gcc-8.5.0  cocci
riscv                randconfig-r2110-20261208    gcc-12.5.0 cocci
riscv                randconfig-r2302-20261208    clang-24   sparse
riscv                randconfig-r2308-20261208    gcc-14.4.0 sparse
riscv                randconfig-r2310-20261208    gcc-13.5.0 sparse
riscv                         rzfive_defconfig    gcc-16.2.0
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261208    clang-17
s390                  randconfig-2001-20261208    clang-17
s390                  randconfig-2002-20261208    clang-17
s390                  randconfig-2003-20261208    clang-17
s390                  randconfig-2004-20261208    clang-17
s390                  randconfig-2005-20261208    clang-17
s390                  randconfig-2006-20261208    gcc-11.5.0
s390                  randconfig-2007-20261208    gcc-11.5.0
s390                  randconfig-2200-20261207    gcc-11.5.0 smatch
s390                  randconfig-2200-20261208    clang-24   smatch
s390                 randconfig-r2100-20261208    clang-17   cocci
s390                 randconfig-r2101-20261208    gcc-8.5.0  cocci
s390                 randconfig-r2102-20261208    clang-24   cocci
s390                 randconfig-r2105-20261208    gcc-12.5.0 cocci
s390                 randconfig-r2110-20261208    gcc-13     cocci
s390                 randconfig-r2110-20261208    gcc-14     cocci
s390                 randconfig-r2302-20261208    clang-22   sparse
s390                 randconfig-r2305-20261208    gcc-11.5.0 sparse
s390                 randconfig-r2307-20261208    clang-24   sparse
s390                 randconfig-r2308-20261208    clang-24   sparse
s390                 randconfig-r2309-20261208    clang-24   sparse
s390                 randconfig-r2309-20261208    gcc-14.4.0 sparse
sh                                alldefconfig    gcc-16.2.0
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                          ecovec24_defconfig    gcc-16.2.0
sh                             hp6xx_defconfig    clang-24
sh                           lboxre2_defconfig    gcc-16.2.0
sh                      magicpanelr2_defconfig    gcc-16.2.0
sh                           r7785rp_defconfig    gcc-16.2.0
sh                    randconfig-2000-20261207    gcc-16.2.0
sh                    randconfig-2000-20261208    gcc-11.5.0
sh                    randconfig-2001-20261207    gcc-16.2.0
sh                    randconfig-2001-20261208    gcc-11.5.0
sh                    randconfig-2002-20261207    gcc-16.2.0
sh                    randconfig-2002-20261208    gcc-11.5.0
sh                    randconfig-2003-20261207    gcc-16.2.0
sh                    randconfig-2003-20261208    gcc-11.5.0
sh                    randconfig-2004-20261207    gcc-16.2.0
sh                    randconfig-2004-20261208    gcc-11.5.0
sh                    randconfig-2005-20261207    gcc-16.2.0
sh                    randconfig-2005-20261208    gcc-11.5.0
sh                    randconfig-2006-20261208    gcc-11.5.0
sh                    randconfig-2007-20261208    gcc-11.5.0
sh                    randconfig-2200-20261208    gcc-13.5.0 smatch
sh                   randconfig-r2100-20261207    gcc-15.3.0 cocci
sh                   randconfig-r2104-20261208    gcc-13.5.0 cocci
sh                   randconfig-r2105-20261208    gcc-13.5.0 cocci
sh                   randconfig-r2106-20261208    clang-18   cocci
sh                   randconfig-r2106-20261208    gcc-13     cocci
sh                   randconfig-r2107-20261208    gcc-12.5.0 cocci
sh                   randconfig-r2109-20261208    gcc-13     cocci
sh                   randconfig-r2111-20261208    gcc-16.2.0 cocci
sh                   randconfig-r2302-20261208    gcc-11.5.0 sparse
sh                   randconfig-r2302-20261208    gcc-16.2.0 sparse
sh                   randconfig-r2303-20261208    gcc-16.2.0 sparse
sh                   randconfig-r2305-20261208    gcc-12.5.0 sparse
sh                           rsk7201_defconfig    gcc-16.2.0
sh                    rts7751r2dplus_defconfig    gcc-16.2.0
sh                            se7206_defconfig    gcc-16.2.0
sh                            se7619_defconfig    gcc-16.2.0
sh                            se7721_defconfig    gcc-16.2.0
sh                            se7724_defconfig    gcc-16.2.0
sh                            se7751_defconfig    gcc-16.2.0
sh                    secureedge5410_defconfig    clang-24
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261208    clang-20
sparc                 randconfig-2001-20261208    clang-20
sparc                 randconfig-2002-20261207    gcc-16.2.0
sparc                 randconfig-2002-20261208    gcc-11.5.0
sparc                 randconfig-2003-20261207    gcc-16.2.0
sparc                 randconfig-2003-20261208    gcc-11.5.0
sparc                 randconfig-2200-20261208    gcc-16.2.0 smatch
sparc                randconfig-r2100-20261208    gcc-13.5.0 cocci
sparc                randconfig-r2103-20261208    gcc-16.2.0 cocci
sparc                randconfig-r2105-20261207    gcc-15.3.0 cocci
sparc                randconfig-r2105-20261208    clang-24   cocci
sparc                randconfig-r2110-20261208    clang-18   cocci
sparc                randconfig-r2303-20261208    clang-24   sparse
sparc                randconfig-r2309-20261208    gcc-16.2.0 sparse
sparc                randconfig-r2311-20261208    gcc-12.5.0 sparse
sparc                randconfig-r2311-20261208    gcc-13.5.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261208    clang-20
sparc64               randconfig-2001-20261208    clang-20
sparc64               randconfig-2002-20261207    gcc-16.2.0
sparc64               randconfig-2002-20261208    gcc-11.5.0
sparc64               randconfig-2003-20261207    gcc-16.2.0
sparc64               randconfig-2003-20261208    gcc-11.5.0
sparc64               randconfig-2200-20261208    clang-24   smatch
sparc64              randconfig-r2100-20261208    clang-24   cocci
sparc64              randconfig-r2101-20261208    gcc-8.5.0  cocci
sparc64              randconfig-r2103-20261208    gcc-12.5.0 cocci
sparc64              randconfig-r2104-20261208    gcc-12.5.0 cocci
sparc64              randconfig-r2104-20261208    gcc-16.2.0 cocci
sparc64              randconfig-r2104-20261208    gcc-8.5.0  cocci
sparc64              randconfig-r2111-20261208    clang-22   cocci
sparc64              randconfig-r2111-20261208    gcc-10.5.0 cocci
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261208    clang-20
um                    randconfig-2001-20261208    clang-20
um                    randconfig-2002-20261207    gcc-16.2.0
um                    randconfig-2002-20261208    gcc-11.5.0
um                    randconfig-2003-20261207    gcc-16.2.0
um                    randconfig-2003-20261208    gcc-11.5.0
um                    randconfig-2200-20261208    gcc-14     smatch
um                   randconfig-r2103-20261208    clang-24   cocci
um                   randconfig-r2105-20261208    gcc-8.5.0  cocci
um                   randconfig-r2106-20261208    gcc-8.5.0  cocci
um                   randconfig-r2107-20261208    gcc-16.2.0 cocci
um                   randconfig-r2306-20261208    gcc-15.3.0 sparse
um                   randconfig-r2308-20261208    gcc-13.5.0 sparse
um                   randconfig-r2309-20261208    gcc-12.5.0 sparse
um                   randconfig-r2310-20261208    clang-24   sparse
um                   randconfig-r2310-20261208    gcc-16.2.0 sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261209    clang-22
x86_64      buildonly-randconfig-1001-20261209    clang-22
x86_64      buildonly-randconfig-1002-20261209    clang-22
x86_64      buildonly-randconfig-1003-20261209    clang-22
x86_64      buildonly-randconfig-1004-20261209    clang-22
x86_64      buildonly-randconfig-1005-20261209    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-2000-20261207    gcc-14
x86_64                randconfig-2000-20261208    clang-22
x86_64                randconfig-2000-20261208    clang-23
x86_64                randconfig-2001-20261207    gcc-14
x86_64                randconfig-2001-20261208    clang-22
x86_64                randconfig-2001-20261208    clang-23
x86_64                randconfig-2002-20261207    gcc-14
x86_64                randconfig-2002-20261208    clang-22
x86_64                randconfig-2002-20261208    clang-23
x86_64                randconfig-2003-20261207    gcc-14
x86_64                randconfig-2003-20261208    clang-22
x86_64                randconfig-2003-20261208    clang-23
x86_64                randconfig-2004-20261207    gcc-14
x86_64                randconfig-2004-20261208    clang-22
x86_64                randconfig-2004-20261208    clang-23
x86_64                randconfig-2005-20261207    gcc-14
x86_64                randconfig-2005-20261208    clang-22
x86_64                randconfig-2005-20261208    clang-23
x86_64                randconfig-2006-20261208    clang-22
x86_64                randconfig-2007-20261208    clang-22
x86_64                randconfig-2008-20261208    clang-22
x86_64                randconfig-2009-20261208    clang-22
x86_64                randconfig-2010-20261208    clang-22
x86_64                randconfig-2011-20261208    clang-22
x86_64                randconfig-2100-20261207    gcc-13     cocci
x86_64                randconfig-2100-20261208    gcc-14     cocci
x86_64                randconfig-2101-20261207    gcc-13     cocci
x86_64                randconfig-2101-20261208    gcc-14     cocci
x86_64                randconfig-2102-20261207    gcc-13     cocci
x86_64                randconfig-2102-20261208    gcc-14     cocci
x86_64                randconfig-2103-20261207    gcc-13     cocci
x86_64                randconfig-2103-20261208    gcc-14     cocci
x86_64                randconfig-2104-20261207    gcc-13     cocci
x86_64                randconfig-2104-20261208    gcc-14     cocci
x86_64                randconfig-2105-20261207    gcc-13     cocci
x86_64                randconfig-2105-20261208    gcc-14     cocci
x86_64                randconfig-2200-20261208    gcc-14     smatch
x86_64                randconfig-2300-20261207    clang-22   sparse
x86_64                randconfig-2300-20261208    clang-22   sparse
x86_64                randconfig-2301-20261207    clang-22   sparse
x86_64                randconfig-2301-20261208    clang-22   sparse
x86_64                randconfig-2302-20261207    clang-22   sparse
x86_64                randconfig-2302-20261208    clang-22   sparse
x86_64               randconfig-r2107-20261208    clang-22   cocci
x86_64               randconfig-r2108-20261208    gcc-13     cocci
x86_64               randconfig-r2109-20261208    clang-22   cocci
x86_64               randconfig-r2111-20261208    clang-18   cocci
x86_64               randconfig-r2311-20261208    gcc-14.4.0 sparse
x86_64               randconfig-r2311-20261208    gcc-16.2.0 sparse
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
xtensa                randconfig-2000-20261207    clang-17
xtensa                randconfig-2000-20261208    clang-24
xtensa                randconfig-2001-20261207    clang-17
xtensa                randconfig-2001-20261208    clang-24
xtensa                randconfig-2002-20261207    gcc-16.2.0
xtensa                randconfig-2002-20261208    gcc-11.5.0
xtensa                randconfig-2003-20261207    gcc-16.2.0
xtensa                randconfig-2003-20261208    gcc-11.5.0
xtensa                randconfig-2200-20261207    gcc-16.2.0 smatch
xtensa                randconfig-2200-20261208    gcc-11.5.0 smatch
xtensa               randconfig-r2103-20261208    gcc-16.2.0 cocci
xtensa               randconfig-r2110-20261208    gcc-10.5.0 cocci
xtensa               randconfig-r2111-20261208    gcc-8.5.0  cocci
xtensa               randconfig-r2301-20261208    gcc-16.2.0 sparse
xtensa               randconfig-r2304-20261208    gcc-8.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
