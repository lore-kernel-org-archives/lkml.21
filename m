Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790959;
	b=Qrn7w7z9T5/qLY0fXpjkP9UfkS4i64PWOPp1/AHzQja0jGifHg0swgECsC5XLiO9goVV
	 N1JKTMUb/al2+Vla0u+YCD/5FYLlO4dJ8gMnfYprv3IbzOf62TPGjhIjAU5Gq6y4117pf
	 JK6ueMcp6mIqVeiEOhDwuyKdddxzPP64QakJRAGh4cRuKgkmt4+y7Oe/hLu9ehtCTIKnE
	 n2TxY7ODAY9Wk3eg8yQy8E4BHlWuJA6SSyb9ayPBlJ/UozxYtHcpWW7+RnyE3LqCeDYp8
	 3WD7VpshK8SIGTpak3kClG+t2FNtPEjTWzTQ8qymsO6WIesOTxnXla6yJWIK5cZYR0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790959;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=n8KkLVlOHAlUqZMFbf7S3QLjkYz7b/7B3eQZIha6bT8=;
	b=CpHraEb4axPfJD7zygy3BwqB3+XSHf64fuHCaNmEMMNb8xH7SD08XoPivxunIq2eH9Mi
	 ItCu4CHs4rn7P56UplRdVQlaNz4rxsdn9ovXaO9GyUQ16FVMRDX1hPJHBFV0bGnYBERXf
	 Fdlowh5pR4++qvh+ewvgqydj8KrjRHPbwN06AlbdmDmfCSqQNIIQibOMqcWqjVWmNz5bn
	 T6UtzIouaRGycj6AvITyn6cZHggyNInW7bjGSB0Pz3Q5fD0WHPaTqBG+xVQw9nFCRviAI
	 3UscaRd7j4Wgd5A7aS3EUUdVlmYxCblk+yvu2MGHZlhENxz9KPjRoy2svkGAZM3krjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cixYbd5T;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9A5606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 04:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E9A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cixYbd5T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796790959; x=1828326959;
  h=date:from:to:cc:subject:message-id;
  bh=n8KkLVlOHAlUqZMFbf7S3QLjkYz7b/7B3eQZIha6bT8=;
  b=cixYbd5TSBr902X9wrjCA6rJ7qynRHtiggQsOvL6vel23gRsLxpsgWiy
   fYmjecC9ZZi3OPooDWapYajfxxQMyfri03XcfnjdfFqcUcZ+1vIvJhblT
   Ej+zUGi1Za7wbYu6/IqqdKl/kejg+diACEx1t+3keDOLjVcWusbFQq5o5
   fuzTbAB7ol3HxWix7qftCXUp1ObCNMHpe1Mgy1rNnAb9MXQMdsGAuTDIC
   szeZcdnjS8z0DZ9aeSZbMlSJRXeM2h6xXbWiU7k/wgywZFBaFTsC7Bk8g
   DViNJSHIgYpd99usbeggybUBpYliEiGzn3XX/zyhpDuK6yPMTWk1kkhOv
   A==;
X-CSE-ConnectionGUID: qQLL7xC+RlmMucjBKQ75Bg==
X-CSE-MsgGUID: As3SXkZWTMuBUtULYnFhVw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5733265"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5733265"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 20:35:58 -0800
X-CSE-ConnectionGUID: mY7VqbMTRzCwcZECmbYNIw==
X-CSE-MsgGUID: ttJvlRznQHKytpaZR7lEvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15310016"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa009.fm.intel.com with ESMTP; 08 Dec 2026 20:35:57 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb9PF-000000001lh-3roU;
	Wed, 09 Dec 2026 04:35:53 +0000
Date: Wed, 09 Dec 2026 12:35:43 +0800
From: kernel test robot <lkp@intel.com>
To: "x86-ml" <x86@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [tip:tip:urgent] BUILD SUCCESS
 38820d6a26e5c9d05b323dbc9a9c2d39d54a2a46
Message-ID: <20261209123543.n2qVuO97-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tip/urgent
branch HEAD: 38820d6a26e5c9d05b323dbc9a9c2d39d54a2a46  Merge branch into tip/master: 'x86/mm'

elapsed time: 772m

configs tested: 630
configs skipped: 9

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261208    gcc-8.5.0
alpha                 randconfig-2000-20261209    gcc-16.2.0
alpha                 randconfig-2001-20261208    gcc-8.5.0
alpha                 randconfig-2001-20261209    gcc-16.2.0
alpha                 randconfig-2200-20261208    gcc-9.5.0  smatch
alpha                 randconfig-2200-20261209    gcc-8.5.0  smatch
alpha                randconfig-r2104-20261208    gcc-14     cocci
alpha                randconfig-r2108-20261209    gcc-14     cocci
alpha                randconfig-r2110-20261209    gcc-14     cocci
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-2000-20261208    gcc-8.5.0
arc                   randconfig-2000-20261209    gcc-8.5.0
arc                   randconfig-2001-20261208    gcc-8.5.0
arc                   randconfig-2001-20261209    gcc-8.5.0
arc                   randconfig-2002-20261208    gcc-8.5.0
arc                   randconfig-2002-20261209    gcc-8.5.0
arc                   randconfig-2003-20261208    gcc-8.5.0
arc                   randconfig-2003-20261209    gcc-8.5.0
arc                   randconfig-2004-20261208    gcc-8.5.0
arc                   randconfig-2004-20261209    gcc-8.5.0
arc                   randconfig-2005-20261208    gcc-8.5.0
arc                   randconfig-2005-20261209    gcc-8.5.0
arc                   randconfig-2006-20261208    gcc-15.3.0
arc                   randconfig-2006-20261209    gcc-8.5.0
arc                   randconfig-2007-20261208    gcc-15.3.0
arc                   randconfig-2007-20261209    gcc-8.5.0
arc                   randconfig-2200-20261208    gcc-9.5.0  smatch
arc                   randconfig-2200-20261209    gcc-8.5.0  smatch
arc                  randconfig-r2100-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2104-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2104-20261209    gcc-12.5.0 cocci
arc                  randconfig-r2105-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2106-20261209    clang-17   cocci
arc                  randconfig-r2303-20261209    gcc-11.5.0 sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                          axm55xx_defconfig    gcc-16.2.0
arm                                  defconfig    gcc-16.2.0
arm                           moxart_defconfig    clang-24
arm                           moxart_defconfig    gcc-16.2.0
arm                         multi_v5_defconfig    gcc-16.2.0
arm                        omap2plus_defconfig    gcc-16.2.0
arm                           pxa910_defconfig    gcc-16.2.0
arm                              pxa_defconfig    gcc-16.2.0
arm                   randconfig-2000-20261208    gcc-15.3.0
arm                   randconfig-2000-20261209    clang-24
arm                   randconfig-2001-20261208    gcc-15.3.0
arm                   randconfig-2001-20261209    clang-24
arm                   randconfig-2002-20261208    gcc-15.3.0
arm                   randconfig-2002-20261209    clang-24
arm                   randconfig-2003-20261208    gcc-15.3.0
arm                   randconfig-2003-20261209    gcc-8.5.0
arm                   randconfig-2004-20261208    gcc-15.3.0
arm                   randconfig-2004-20261209    gcc-8.5.0
arm                   randconfig-2005-20261208    gcc-15.3.0
arm                   randconfig-2005-20261209    gcc-8.5.0
arm                   randconfig-2006-20261208    gcc-15.3.0
arm                   randconfig-2006-20261209    gcc-8.5.0
arm                   randconfig-2200-20261208    gcc-8.5.0  smatch
arm                   randconfig-2200-20261209    gcc-10.5.0 smatch
arm                  randconfig-r2103-20261208    gcc-8.5.0  cocci
arm                  randconfig-r2108-20261209    clang-17   cocci
arm                         realview_defconfig    clang-17
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261208    gcc-15.3.0
arm64                 randconfig-2000-20261209    clang-24
arm64                 randconfig-2001-20261208    gcc-15.3.0
arm64                 randconfig-2001-20261209    clang-24
arm64                 randconfig-2002-20261208    gcc-15.3.0
arm64                 randconfig-2002-20261209    clang-24
arm64                 randconfig-2003-20261208    gcc-10.5.0
arm64                 randconfig-2003-20261209    gcc-11.5.0
arm64                 randconfig-2004-20261208    gcc-10.5.0
arm64                 randconfig-2004-20261209    gcc-11.5.0
arm64                 randconfig-2005-20261208    gcc-10.5.0
arm64                 randconfig-2005-20261209    gcc-11.5.0
arm64                 randconfig-2006-20261208    gcc-10.5.0
arm64                 randconfig-2006-20261209    gcc-11.5.0
arm64                 randconfig-2200-20261208    gcc-10.5.0 smatch
arm64                 randconfig-2200-20261209    clang-24   smatch
arm64                randconfig-r2102-20261208    gcc-14     cocci
arm64                randconfig-r2102-20261208    gcc-16.2.0 cocci
arm64                randconfig-r2106-20261208    gcc-14     cocci
arm64                randconfig-r2107-20261208    clang-24   cocci
arm64                randconfig-r2110-20261209    clang-17   cocci
arm64                randconfig-r2300-20261209    gcc-11.5.0 sparse
arm64                randconfig-r2311-20261208    gcc-15.3.0 sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261208    clang-24
csky                  randconfig-2000-20261209    clang-24
csky                  randconfig-2001-20261208    clang-24
csky                  randconfig-2001-20261209    clang-24
csky                  randconfig-2002-20261208    gcc-10.5.0
csky                  randconfig-2002-20261209    gcc-11.5.0
csky                  randconfig-2003-20261208    gcc-10.5.0
csky                  randconfig-2003-20261209    gcc-11.5.0
csky                  randconfig-2200-20261208    gcc-13.5.0 smatch
csky                  randconfig-2200-20261209    gcc-12.5.0 smatch
csky                 randconfig-r2105-20261208    gcc-12.5.0 cocci
csky                 randconfig-r2106-20261208    gcc-10.5.0 cocci
csky                 randconfig-r2107-20261209    clang-17   cocci
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261208    clang-24
hexagon               randconfig-2000-20261209    clang-24
hexagon               randconfig-2001-20261208    clang-24
hexagon               randconfig-2001-20261209    clang-24
hexagon               randconfig-2002-20261208    clang-24
hexagon               randconfig-2002-20261208    gcc-9.5.0
hexagon               randconfig-2002-20261209    gcc-11.5.0
hexagon               randconfig-2003-20261208    clang-24
hexagon               randconfig-2003-20261208    gcc-9.5.0
hexagon               randconfig-2003-20261209    gcc-11.5.0
hexagon               randconfig-2200-20261208    clang-24   smatch
hexagon               randconfig-2200-20261209    clang-24   smatch
hexagon              randconfig-r2110-20261208    clang-24   cocci
hexagon              randconfig-r2110-20261208    gcc-14     cocci
hexagon              randconfig-r2111-20261209    gcc-14     cocci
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
i386                  randconfig-2000-20261209    clang-22
i386                  randconfig-2001-20261208    gcc-14
i386                  randconfig-2001-20261209    clang-22
i386                  randconfig-2002-20261208    gcc-14
i386                  randconfig-2002-20261209    clang-22
i386                  randconfig-2003-20261208    gcc-14
i386                  randconfig-2003-20261209    clang-22
i386                  randconfig-2004-20261208    gcc-14
i386                  randconfig-2004-20261209    clang-22
i386                  randconfig-2005-20261208    gcc-14
i386                  randconfig-2005-20261209    clang-22
i386                  randconfig-2006-20261208    gcc-14
i386                  randconfig-2006-20261209    gcc-14
i386                  randconfig-2007-20261208    gcc-14
i386                  randconfig-2007-20261209    gcc-14
i386                  randconfig-2008-20261208    gcc-14
i386                  randconfig-2008-20261209    gcc-14
i386                  randconfig-2009-20261208    gcc-14
i386                  randconfig-2009-20261209    gcc-14
i386                  randconfig-2010-20261208    gcc-14
i386                  randconfig-2010-20261209    gcc-14
i386                  randconfig-2011-20261208    gcc-14
i386                  randconfig-2011-20261209    gcc-14
i386                  randconfig-2012-20261208    gcc-14
i386                  randconfig-2012-20261209    gcc-14
i386                  randconfig-2100-20261208    clang-22   cocci
i386                  randconfig-2100-20261208    clang-23   cocci
i386                  randconfig-2100-20261209    clang-22   cocci
i386                  randconfig-2101-20261208    clang-22   cocci
i386                  randconfig-2101-20261208    clang-23   cocci
i386                  randconfig-2101-20261209    clang-22   cocci
i386                  randconfig-2102-20261208    clang-22   cocci
i386                  randconfig-2102-20261208    clang-23   cocci
i386                  randconfig-2102-20261209    clang-22   cocci
i386                  randconfig-2103-20261208    clang-22   cocci
i386                  randconfig-2103-20261208    clang-23   cocci
i386                  randconfig-2103-20261209    clang-22   cocci
i386                  randconfig-2104-20261208    clang-22   cocci
i386                  randconfig-2104-20261208    clang-23   cocci
i386                  randconfig-2104-20261209    clang-22   cocci
i386                  randconfig-2105-20261208    clang-22   cocci
i386                  randconfig-2105-20261208    clang-23   cocci
i386                  randconfig-2105-20261209    clang-22   cocci
i386                  randconfig-2200-20261208    clang-22   smatch
i386                  randconfig-2200-20261209    gcc-14     smatch
i386                  randconfig-2300-20261208    clang-22   sparse
i386                  randconfig-2300-20261209    clang-22   sparse
i386                  randconfig-2301-20261208    clang-22   sparse
i386                  randconfig-2301-20261209    clang-22   sparse
i386                  randconfig-2302-20261208    clang-22   sparse
i386                  randconfig-2302-20261209    clang-22   sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261208    clang-24
loongarch             randconfig-2000-20261208    gcc-16.2.0
loongarch             randconfig-2000-20261209    clang-19
loongarch             randconfig-2001-20261208    gcc-16.2.0
loongarch             randconfig-2001-20261209    clang-19
loongarch             randconfig-2002-20261208    clang-18
loongarch             randconfig-2002-20261208    gcc-9.5.0
loongarch             randconfig-2002-20261209    gcc-11.5.0
loongarch             randconfig-2003-20261208    gcc-16.2.0
loongarch             randconfig-2003-20261208    gcc-9.5.0
loongarch             randconfig-2003-20261209    gcc-11.5.0
loongarch             randconfig-2200-20261208    clang-21   smatch
loongarch             randconfig-2200-20261209    gcc-15.3.0 smatch
loongarch            randconfig-r2102-20261208    gcc-13.5.0 cocci
loongarch            randconfig-r2103-20261208    gcc-13.5.0 cocci
loongarch            randconfig-r2108-20261208    gcc-14     cocci
loongarch            randconfig-r2301-20261209    gcc-11.5.0 sparse
loongarch            randconfig-r2305-20261209    gcc-11.5.0 sparse
loongarch            randconfig-r2308-20261208    gcc-13.5.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                         m5272c3_defconfig    clang-24
m68k                        m5282evb_defconfig    clang-24
m68k                             q40_defconfig    clang-24
m68k                  randconfig-2000-20261208    gcc-8.5.0
m68k                  randconfig-2000-20261209    gcc-16.2.0
m68k                  randconfig-2001-20261208    gcc-8.5.0
m68k                  randconfig-2001-20261209    gcc-16.2.0
m68k                  randconfig-2200-20261208    gcc-8.5.0  smatch
m68k                  randconfig-2200-20261209    gcc-8.5.0  smatch
m68k                 randconfig-r2101-20261209    gcc-12.5.0 cocci
m68k                 randconfig-r2103-20261209    gcc-12.5.0 cocci
m68k                 randconfig-r2309-20261208    gcc-13.5.0 sparse
m68k                 randconfig-r2309-20261208    gcc-15.3.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261208    gcc-8.5.0
microblaze            randconfig-2000-20261209    gcc-16.2.0
microblaze            randconfig-2001-20261208    gcc-8.5.0
microblaze            randconfig-2001-20261209    gcc-16.2.0
microblaze            randconfig-2200-20261208    gcc-9.5.0  smatch
microblaze            randconfig-2200-20261209    gcc-12.5.0 smatch
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                          bigsur_defconfig    gcc-16.2.0
mips                       bmips_stb_defconfig    clang-17
mips                          cobalt_defconfig    gcc-16.2.0
mips                       fuloong2e_defconfig    gcc-16.2.0
mips                       pic32mzda_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261208    gcc-15.3.0
mips                  randconfig-2000-20261209    gcc-10.5.0
mips                  randconfig-2001-20261208    gcc-15.3.0
mips                  randconfig-2001-20261209    gcc-10.5.0
mips                  randconfig-2002-20261208    gcc-15.3.0
mips                  randconfig-2002-20261209    gcc-10.5.0
mips                  randconfig-2200-20261208    clang-17   smatch
mips                  randconfig-2200-20261208    clang-24   smatch
mips                  randconfig-2200-20261209    clang-17   smatch
mips                 randconfig-r2101-20261208    gcc-13.5.0 cocci
mips                 randconfig-r2102-20261209    clang-22   cocci
mips                 randconfig-r2307-20261208    gcc-12.5.0 sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261208    gcc-16.2.0
nios2                 randconfig-2000-20261208    gcc-8.5.0
nios2                 randconfig-2000-20261209    clang-19
nios2                 randconfig-2001-20261208    gcc-11.5.0
nios2                 randconfig-2001-20261208    gcc-16.2.0
nios2                 randconfig-2001-20261209    clang-19
nios2                 randconfig-2002-20261208    gcc-11.5.0
nios2                 randconfig-2002-20261208    gcc-9.5.0
nios2                 randconfig-2002-20261209    gcc-11.5.0
nios2                 randconfig-2003-20261208    gcc-9.5.0
nios2                 randconfig-2003-20261209    gcc-11.5.0
nios2                 randconfig-2200-20261208    gcc-11.5.0 smatch
nios2                 randconfig-2200-20261209    gcc-8.5.0  smatch
nios2                randconfig-r2103-20261208    gcc-8.5.0  cocci
nios2                randconfig-r2105-20261209    gcc-12.5.0 cocci
nios2                randconfig-r2109-20261208    gcc-14     cocci
nios2                randconfig-r2301-20261208    gcc-10.5.0 sparse
nios2                randconfig-r2302-20261208    gcc-11.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261208    gcc-15.3.0
openrisc              randconfig-2000-20261209    gcc-10.5.0
openrisc              randconfig-2001-20261208    gcc-15.3.0
openrisc              randconfig-2001-20261209    gcc-10.5.0
openrisc              randconfig-2002-20261208    gcc-15.3.0
openrisc              randconfig-2002-20261209    gcc-10.5.0
openrisc              randconfig-2200-20261208    gcc-13.5.0 smatch
openrisc              randconfig-2200-20261209    gcc-12.5.0 smatch
openrisc             randconfig-r2104-20261209    clang-22   cocci
openrisc             randconfig-r2306-20261208    gcc-13.5.0 sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                 generic-32bit_defconfig    gcc-16.2.0
parisc                randconfig-2000-20261208    gcc-16.2.0
parisc                randconfig-2000-20261208    gcc-8.5.0
parisc                randconfig-2000-20261209    clang-19
parisc                randconfig-2001-20261208    gcc-11.5.0
parisc                randconfig-2001-20261208    gcc-16.2.0
parisc                randconfig-2001-20261209    clang-19
parisc                randconfig-2002-20261208    gcc-13.5.0
parisc                randconfig-2002-20261209    gcc-12.5.0
parisc                randconfig-2003-20261208    gcc-13.5.0
parisc                randconfig-2003-20261209    gcc-12.5.0
parisc                randconfig-2200-20261208    gcc-8.5.0  smatch
parisc                randconfig-2200-20261209    gcc-8.5.0  smatch
parisc               randconfig-r2304-20261209    gcc-11.5.0 sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                      asp8347_defconfig    clang-24
powerpc                       cm5200_defconfig    clang-24
powerpc                      ksi8560_defconfig    gcc-16.2.0
powerpc                      mpc512x_defconfig    clang-24
powerpc                       ppc6xx_defconfig    gcc-16.2.0
powerpc               randconfig-2000-20261208    clang-24
powerpc               randconfig-2000-20261209    gcc-13.5.0
powerpc               randconfig-2001-20261208    clang-24
powerpc               randconfig-2001-20261209    gcc-13.5.0
powerpc               randconfig-2002-20261208    clang-24
powerpc               randconfig-2002-20261209    gcc-13.5.0
powerpc               randconfig-2003-20261208    gcc-13.5.0
powerpc               randconfig-2003-20261209    gcc-12.5.0
powerpc               randconfig-2004-20261208    gcc-13.5.0
powerpc               randconfig-2004-20261209    gcc-12.5.0
powerpc               randconfig-2200-20261208    gcc-12.5.0 smatch
powerpc               randconfig-2200-20261209    gcc-9.5.0  smatch
powerpc              randconfig-r2109-20261209    clang-17   cocci
powerpc              randconfig-r2111-20261208    clang-24   cocci
powerpc              randconfig-r2307-20261208    gcc-13.5.0 sparse
powerpc              randconfig-r2311-20261208    gcc-13.5.0 sparse
powerpc                       tqm8xx_defconfig    gcc-16.2.0
powerpc64             randconfig-2000-20261208    clang-24
powerpc64             randconfig-2000-20261209    gcc-13.5.0
powerpc64             randconfig-2001-20261208    clang-24
powerpc64             randconfig-2001-20261209    gcc-13.5.0
powerpc64             randconfig-2002-20261208    clang-24
powerpc64             randconfig-2002-20261209    gcc-13.5.0
powerpc64             randconfig-2003-20261208    gcc-13.5.0
powerpc64             randconfig-2003-20261209    gcc-12.5.0
powerpc64             randconfig-2004-20261208    gcc-13.5.0
powerpc64             randconfig-2004-20261209    gcc-12.5.0
powerpc64             randconfig-2200-20261208    gcc-10.5.0 smatch
powerpc64             randconfig-2200-20261209    clang-22   smatch
powerpc64             randconfig-2200-20261209    clang-24   smatch
powerpc64            randconfig-r2101-20261208    gcc-14     cocci
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261208    clang-21
riscv                 randconfig-2000-20261208    clang-24
riscv                 randconfig-2000-20261209    clang-24
riscv                 randconfig-2001-20261208    clang-24
riscv                 randconfig-2001-20261208    gcc-8.5.0
riscv                 randconfig-2001-20261209    clang-24
riscv                 randconfig-2002-20261208    clang-17
riscv                 randconfig-2002-20261208    clang-24
riscv                 randconfig-2002-20261209    clang-24
riscv                 randconfig-2003-20261208    clang-17
riscv                 randconfig-2003-20261208    clang-24
riscv                 randconfig-2003-20261209    clang-24
riscv                 randconfig-2004-20261208    clang-17
riscv                 randconfig-2004-20261208    clang-24
riscv                 randconfig-2004-20261209    clang-24
riscv                 randconfig-2005-20261208    clang-19
riscv                 randconfig-2005-20261208    clang-24
riscv                 randconfig-2005-20261209    clang-24
riscv                 randconfig-2006-20261208    gcc-11.5.0
riscv                 randconfig-2006-20261209    gcc-16.2.0
riscv                 randconfig-2007-20261208    gcc-11.5.0
riscv                 randconfig-2007-20261209    gcc-16.2.0
riscv                 randconfig-2200-20261208    gcc-12.5.0 smatch
riscv                 randconfig-2200-20261209    clang-17   smatch
riscv                 randconfig-2200-20261209    clang-24   smatch
riscv                randconfig-r2100-20261208    gcc-8.5.0  cocci
riscv                randconfig-r2102-20261209    gcc-12.5.0 cocci
riscv                randconfig-r2107-20261208    gcc-10.5.0 cocci
riscv                randconfig-r2111-20261208    gcc-10.5.0 cocci
riscv                randconfig-r2310-20261208    gcc-13.5.0 sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    clang-18
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261208    clang-17
s390                  randconfig-2000-20261208    clang-24
s390                  randconfig-2000-20261209    gcc-13.5.0
s390                  randconfig-2001-20261208    clang-17
s390                  randconfig-2001-20261208    clang-19
s390                  randconfig-2001-20261208    clang-24
s390                  randconfig-2001-20261209    gcc-13.5.0
s390                  randconfig-2002-20261208    clang-17
s390                  randconfig-2002-20261208    clang-24
s390                  randconfig-2002-20261209    gcc-13.5.0
s390                  randconfig-2003-20261208    clang-17
s390                  randconfig-2003-20261208    clang-24
s390                  randconfig-2003-20261209    gcc-13.5.0
s390                  randconfig-2004-20261208    clang-17
s390                  randconfig-2004-20261208    clang-24
s390                  randconfig-2004-20261209    gcc-13.5.0
s390                  randconfig-2005-20261208    clang-17
s390                  randconfig-2005-20261208    clang-24
s390                  randconfig-2005-20261209    gcc-13.5.0
s390                  randconfig-2006-20261208    gcc-11.5.0
s390                  randconfig-2006-20261209    gcc-16.2.0
s390                  randconfig-2007-20261208    gcc-11.5.0
s390                  randconfig-2007-20261209    gcc-16.2.0
s390                  randconfig-2200-20261208    clang-24   smatch
s390                  randconfig-2200-20261209    clang-24   smatch
s390                 randconfig-r2103-20261208    gcc-14     cocci
s390                 randconfig-r2103-20261209    clang-22   cocci
s390                 randconfig-r2104-20261208    gcc-13.5.0 cocci
s390                 randconfig-r2105-20261209    clang-22   cocci
s390                 randconfig-r2106-20261209    gcc-14     cocci
s390                 randconfig-r2108-20261208    gcc-10.5.0 cocci
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                         dreamcast_defconfig    gcc-16.2.0
sh                                j2_defconfig    gcc-16.2.0
sh                             migor_defconfig    gcc-16.2.0
sh                    randconfig-2000-20261208    gcc-11.5.0
sh                    randconfig-2000-20261209    gcc-14.4.0
sh                    randconfig-2001-20261208    gcc-11.5.0
sh                    randconfig-2001-20261208    gcc-9.5.0
sh                    randconfig-2001-20261209    gcc-14.4.0
sh                    randconfig-2002-20261208    gcc-11.5.0
sh                    randconfig-2002-20261209    gcc-14.4.0
sh                    randconfig-2003-20261208    gcc-11.5.0
sh                    randconfig-2003-20261208    gcc-16.2.0
sh                    randconfig-2003-20261209    gcc-14.4.0
sh                    randconfig-2004-20261208    gcc-11.5.0
sh                    randconfig-2004-20261208    gcc-15.3.0
sh                    randconfig-2004-20261209    gcc-14.4.0
sh                    randconfig-2005-20261208    gcc-11.5.0
sh                    randconfig-2005-20261208    gcc-13.5.0
sh                    randconfig-2005-20261209    gcc-14.4.0
sh                    randconfig-2006-20261208    gcc-11.5.0
sh                    randconfig-2006-20261209    gcc-16.2.0
sh                    randconfig-2007-20261208    gcc-11.5.0
sh                    randconfig-2007-20261209    gcc-16.2.0
sh                    randconfig-2200-20261208    gcc-13.5.0 smatch
sh                    randconfig-2200-20261209    gcc-12.5.0 smatch
sh                   randconfig-r2100-20261208    gcc-13.5.0 cocci
sh                   randconfig-r2105-20261208    gcc-13.5.0 cocci
sh                   randconfig-r2107-20261208    gcc-14     cocci
sh                           sdk7780_defconfig    clang-24
sh                           sdk7786_defconfig    gcc-16.2.0
sh                            se7343_defconfig    gcc-16.2.0
sh                            se7722_defconfig    gcc-16.2.0
sh                            se7751_defconfig    gcc-16.2.0
sh                      sh7710voipgw_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261208    clang-17
sparc                 randconfig-2000-20261208    clang-20
sparc                 randconfig-2000-20261208    gcc-15.3.0
sparc                 randconfig-2000-20261209    gcc-14
sparc                 randconfig-2001-20261208    clang-17
sparc                 randconfig-2001-20261208    clang-20
sparc                 randconfig-2001-20261208    gcc-13.5.0
sparc                 randconfig-2001-20261209    gcc-14
sparc                 randconfig-2002-20261208    gcc-11.5.0
sparc                 randconfig-2002-20261209    gcc-10.5.0
sparc                 randconfig-2003-20261208    gcc-11.5.0
sparc                 randconfig-2003-20261209    gcc-10.5.0
sparc                 randconfig-2200-20261208    gcc-16.2.0 smatch
sparc                 randconfig-2200-20261209    gcc-8.5.0  smatch
sparc                randconfig-r2101-20261208    gcc-16.2.0 cocci
sparc                randconfig-r2110-20261208    gcc-10.5.0 cocci
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261208    clang-17
sparc64               randconfig-2000-20261208    clang-20
sparc64               randconfig-2000-20261208    gcc-8.5.0
sparc64               randconfig-2000-20261209    gcc-14
sparc64               randconfig-2001-20261208    clang-17
sparc64               randconfig-2001-20261208    clang-20
sparc64               randconfig-2001-20261208    gcc-16.2.0
sparc64               randconfig-2001-20261209    gcc-14
sparc64               randconfig-2002-20261208    gcc-11.5.0
sparc64               randconfig-2002-20261209    gcc-10.5.0
sparc64               randconfig-2003-20261208    gcc-11.5.0
sparc64               randconfig-2003-20261209    gcc-10.5.0
sparc64               randconfig-2200-20261208    clang-24   smatch
sparc64               randconfig-2200-20261209    clang-20   smatch
sparc64              randconfig-r2100-20261209    gcc-12.5.0 cocci
sparc64              randconfig-r2109-20261208    gcc-10.5.0 cocci
sparc64              randconfig-r2303-20261208    gcc-8.5.0  sparse
sparc64              randconfig-r2305-20261208    gcc-10.5.0 sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261208    clang-17
um                    randconfig-2000-20261208    clang-20
um                    randconfig-2000-20261208    clang-24
um                    randconfig-2000-20261209    gcc-14
um                    randconfig-2001-20261208    clang-17
um                    randconfig-2001-20261208    clang-20
um                    randconfig-2001-20261209    gcc-14
um                    randconfig-2002-20261208    gcc-11.5.0
um                    randconfig-2002-20261209    gcc-10.5.0
um                    randconfig-2003-20261208    gcc-11.5.0
um                    randconfig-2003-20261209    gcc-10.5.0
um                    randconfig-2200-20261208    gcc-14     smatch
um                    randconfig-2200-20261209    gcc-14     smatch
um                   randconfig-r2100-20261208    gcc-14     cocci
um                   randconfig-r2101-20261208    gcc-8.5.0  cocci
um                   randconfig-r2102-20261208    gcc-8.5.0  cocci
um                   randconfig-r2108-20261208    clang-24   cocci
um                   randconfig-r2111-20261208    gcc-14     cocci
um                   randconfig-r2308-20261208    clang-17   sparse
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
x86_64                randconfig-2000-20261208    clang-22
x86_64                randconfig-2000-20261208    clang-23
x86_64                randconfig-2000-20261209    gcc-14
x86_64                randconfig-2001-20261208    clang-22
x86_64                randconfig-2001-20261208    clang-23
x86_64                randconfig-2001-20261209    gcc-14
x86_64                randconfig-2002-20261208    clang-22
x86_64                randconfig-2002-20261208    clang-23
x86_64                randconfig-2002-20261209    gcc-14
x86_64                randconfig-2003-20261208    clang-22
x86_64                randconfig-2003-20261208    clang-23
x86_64                randconfig-2003-20261209    gcc-14
x86_64                randconfig-2004-20261208    clang-22
x86_64                randconfig-2004-20261208    clang-23
x86_64                randconfig-2004-20261209    gcc-14
x86_64                randconfig-2005-20261208    clang-22
x86_64                randconfig-2005-20261208    clang-23
x86_64                randconfig-2005-20261209    gcc-14
x86_64                randconfig-2006-20261208    clang-22
x86_64                randconfig-2006-20261208    clang-23
x86_64                randconfig-2006-20261209    gcc-12
x86_64                randconfig-2007-20261208    clang-22
x86_64                randconfig-2007-20261208    clang-23
x86_64                randconfig-2007-20261209    gcc-12
x86_64                randconfig-2008-20261208    clang-22
x86_64                randconfig-2008-20261208    clang-23
x86_64                randconfig-2008-20261209    gcc-12
x86_64                randconfig-2009-20261208    clang-22
x86_64                randconfig-2009-20261208    clang-23
x86_64                randconfig-2009-20261209    gcc-12
x86_64                randconfig-2010-20261208    clang-22
x86_64                randconfig-2010-20261208    clang-23
x86_64                randconfig-2010-20261208    gcc-14
x86_64                randconfig-2010-20261209    gcc-12
x86_64                randconfig-2011-20261208    clang-22
x86_64                randconfig-2011-20261208    clang-23
x86_64                randconfig-2011-20261209    gcc-12
x86_64                randconfig-2100-20261208    gcc-14     cocci
x86_64                randconfig-2100-20261209    gcc-13     cocci
x86_64                randconfig-2101-20261208    gcc-14     cocci
x86_64                randconfig-2101-20261209    gcc-13     cocci
x86_64                randconfig-2102-20261208    gcc-14     cocci
x86_64                randconfig-2102-20261209    gcc-13     cocci
x86_64                randconfig-2103-20261208    gcc-14     cocci
x86_64                randconfig-2103-20261209    gcc-13     cocci
x86_64                randconfig-2104-20261208    gcc-14     cocci
x86_64                randconfig-2104-20261209    gcc-13     cocci
x86_64                randconfig-2105-20261208    gcc-14     cocci
x86_64                randconfig-2105-20261209    gcc-13     cocci
x86_64                randconfig-2200-20261208    gcc-14     smatch
x86_64                randconfig-2200-20261209    gcc-14     smatch
x86_64                randconfig-2300-20261208    clang-22   sparse
x86_64                randconfig-2300-20261209    clang-22   sparse
x86_64                randconfig-2301-20261208    clang-22   sparse
x86_64                randconfig-2301-20261209    clang-22   sparse
x86_64                randconfig-2302-20261208    clang-22   sparse
x86_64                randconfig-2302-20261209    clang-22   sparse
x86_64               randconfig-r2101-20261209    clang-22   cocci
x86_64               randconfig-r2104-20261208    clang-22   cocci
x86_64               randconfig-r2105-20261208    gcc-14     cocci
x86_64               randconfig-r2109-20261209    gcc-14     cocci
x86_64               randconfig-r2111-20261209    clang-17   cocci
x86_64               randconfig-r2300-20261208    clang-22   sparse
x86_64               randconfig-r2306-20261208    clang-22   sparse
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    clang-23
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    clang-23
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    clang-23
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-23
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                   nommu_kc705_defconfig    clang-17
xtensa                randconfig-2000-20261208    clang-24
xtensa                randconfig-2000-20261209    clang-24
xtensa                randconfig-2001-20261208    clang-24
xtensa                randconfig-2001-20261209    clang-24
xtensa                randconfig-2002-20261208    gcc-11.5.0
xtensa                randconfig-2002-20261209    gcc-10.5.0
xtensa                randconfig-2003-20261208    gcc-11.5.0
xtensa                randconfig-2003-20261209    gcc-10.5.0
xtensa                randconfig-2200-20261208    gcc-11.5.0 smatch
xtensa                randconfig-2200-20261209    gcc-10.5.0 smatch
xtensa               randconfig-r2100-20261209    clang-22   cocci
xtensa               randconfig-r2106-20261208    clang-24   cocci
xtensa               randconfig-r2107-20261209    gcc-14     cocci
xtensa               randconfig-r2109-20261208    clang-24   cocci
xtensa               randconfig-r2302-20261209    gcc-11.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
