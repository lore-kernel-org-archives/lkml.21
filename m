Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796500362;
	b=UDjxutg4WnPoM7doV9AdqJGQiMJgQxbSsRtlT/sFvMJ8jzbI18qjuiIjUfdLFG0lj14W
	 0ArPuFW9ZTQVi0TPqtLI80wejZ8ntXFAXnDJfmN0vPzPSZJVtfI8YJ7u3kJbkQl5BbA2A
	 7bM0goeBs6efb6gO75/Int6SAGt6KGGinWIePXEP1XlJGHkSFjIH2ecLGgaw1ktK1ErBE
	 hdoAPM72XmLLwsWeqUnesC+RQZWt1owYCkVk1UaRSnvOlpYWpdFT6XcazK1ku5ly5m3HW
	 i+/uRDkB8U9xumolOLCZJZDvfsrEQG4d2DzHOn0Myv50bZTltSdPcEnXAYJw/pvRJGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796500362;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=8vZ77qFGEedf08p/d4kYd6WM7oisLbc46JP6OT3HCZA=;
	b=IgbJSQSW4dWl/2EbdukFobX11piq/yEIadUZgmd1UwPaLy50Fp5GqAHZyTOKY1wPbrn+
	 NQ+3xnUPNZhXK8lmetPalPTHmA6AhsDcdYPAzcuPtFmMnNJsRt8djfIAS+j1dvb4+PbF8
	 eabbHyJ+FRwXqWOIZOtfXYfV94T4FTspN+/BWvtOqp5jpO1Kz9BD3XisZeVNqOBZLUcaR
	 d3KAP007w2adIazTXSjlkJK9gjGs5FHBGEXCvPSYYrZTp4SgaVthfcdH8g3BM0sfA9jSJ
	 oajB+9XzITYO/QXTVKRd3kpVtQHpH11TgxkSfq+ViICNTyyUedfub2acm2tuo3+RzOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JTc3k7xG;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10594606A333
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 19:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10594606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JTc3k7xG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796500361; x=1828036361;
  h=date:from:to:cc:subject:message-id;
  bh=8vZ77qFGEedf08p/d4kYd6WM7oisLbc46JP6OT3HCZA=;
  b=JTc3k7xGvNcxwxL5+o9uEDPChf/NE+Cyx0+yinatIwoPxlYcg2mIY+QP
   EXsEhKa/aJ4fegRlDC+RHqG7vSTAF7+BSGFq/cgyMONgYVexfhglRVSQ8
   avWxbsQjdNNR5FXbea8DfyknIo7B9HEt7kXDq8eMbATOUqnsHQNZ2DZK6
   Viv1LZHGtp9rt56BoznYxmBhuyI66QkprgxCKVsPgvbq5WVD93MKDD4I5
   0reZy3d2+UQjVlbqYsn6laKYJsWPFzsmiczKhgVcQxt+J+T6wxRFhoxR6
   LuaALI0jyZXRXooE2XAoUhEVIGfvfMKvYmfVp37hdz2CIS9+raN8B/k3a
   A==;
X-CSE-ConnectionGUID: 8pDpl0ShTH+a3w6uPYU5Yw==
X-CSE-MsgGUID: aPyhPunoSKKXER2W9agjiA==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5343547"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5343547"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:52:39 -0800
X-CSE-ConnectionGUID: VSxEl+NtRiSEls1ZmTsljg==
X-CSE-MsgGUID: zVi14WlCSbqcUj3VXJzC/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14454014"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa008.fm.intel.com with ESMTP; 05 Dec 2026 11:52:37 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZvoB-00000001msQ-1Wqn;
	Sat, 05 Dec 2026 19:52:35 +0000
Date: Sun, 06 Dec 2026 03:52:04 +0800
From: kernel test robot <lkp@intel.com>
To: "x86-ml" <x86@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [tip:sched:urgent] BUILD SUCCESS
 6b4390894767a016dc9187b83de280e9b7021630
Message-ID: <20261206035204.C1btoUL5-lkp@intel.com>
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
branch HEAD: 6b4390894767a016dc9187b83de280e9b7021630  sched/core: Fix race between set_cpus_allowed_ptr() and CPU hot-plug

elapsed time: 798m

configs tested: 748
configs skipped: 28

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261204    gcc-8.5.0
alpha                 randconfig-2000-20261205    gcc-16.2.0
alpha                 randconfig-2001-20261204    gcc-8.5.0
alpha                 randconfig-2001-20261205    gcc-16.2.0
alpha                 randconfig-2200-20261204    gcc-8.5.0  smatch
alpha                 randconfig-2200-20261205    gcc-12.5.0 smatch
alpha                randconfig-r2101-20261205    gcc-15.3.0 cocci
alpha                randconfig-r2102-20261204    gcc-14     cocci
alpha                randconfig-r2102-20261204    gcc-16.2.0 cocci
alpha                randconfig-r2107-20261204    gcc-8.5.0  cocci
alpha                randconfig-r2300-20261204    gcc-11.5.0 sparse
alpha                randconfig-r2300-20261204    gcc-16.2.0 sparse
alpha                randconfig-r2304-20261204    gcc-16.2.0 sparse
alpha                randconfig-r2308-20261204    gcc-12.5.0 sparse
arc                               alldefconfig    gcc-16.2.0
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                           axs101_defconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                      nsimosci_hs_defconfig    gcc-16.2.0
arc                   randconfig-1000-20261205    gcc-15.3.0
arc                   randconfig-1000-20261206    gcc-8.5.0
arc                   randconfig-1001-20261205    gcc-15.3.0
arc                   randconfig-1001-20261206    gcc-8.5.0
arc                   randconfig-2000-20261204    gcc-15.3.0
arc                   randconfig-2000-20261205    gcc-14.4.0
arc                   randconfig-2001-20261204    gcc-15.3.0
arc                   randconfig-2001-20261205    gcc-14.4.0
arc                   randconfig-2002-20261204    gcc-15.3.0
arc                   randconfig-2002-20261205    gcc-14.4.0
arc                   randconfig-2003-20261204    gcc-15.3.0
arc                   randconfig-2003-20261205    gcc-14.4.0
arc                   randconfig-2004-20261204    gcc-15.3.0
arc                   randconfig-2004-20261205    gcc-14.4.0
arc                   randconfig-2005-20261204    gcc-15.3.0
arc                   randconfig-2005-20261205    gcc-14.4.0
arc                   randconfig-2200-20261204    gcc-8.5.0  smatch
arc                   randconfig-2200-20261205    gcc-12.5.0 smatch
arc                  randconfig-r2102-20261205    gcc-14     cocci
arc                  randconfig-r2109-20261204    gcc-16.2.0 cocci
arc                  randconfig-r2111-20261204    clang-24   cocci
arc                  randconfig-r2300-20261204    gcc-10.5.0 sparse
arc                  randconfig-r2301-20261204    gcc-16.2.0 sparse
arc                  randconfig-r2302-20261204    gcc-16.2.0 sparse
arc                  randconfig-r2305-20261205    gcc-8.5.0  sparse
arc                  randconfig-r2306-20261205    gcc-11.5.0 sparse
arc                  randconfig-r2307-20261204    gcc-8.5.0  sparse
arc                  randconfig-r2308-20261204    clang-17   sparse
arc                  randconfig-r2308-20261204    gcc-11.5.0 sparse
arc                  randconfig-r2309-20261204    gcc-8.5.0  sparse
arc                     vdk_hs38_smp_defconfig    clang-24
arm                               alldefconfig    gcc-16.2.0
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                          at91_dt_defconfig    gcc-16.2.0
arm                         clps711x_defconfig    gcc-16.2.0
arm                      davinci_all_defconfig    clang-24
arm                      davinci_all_defconfig    gcc-16.2.0
arm                                  defconfig    gcc-16.2.0
arm                       integrator_defconfig    gcc-16.2.0
arm                           ixp4xx_defconfig    gcc-16.2.0
arm                             mmp2_defconfig    gcc-16.2.0
arm                         multi_v7_defconfig    gcc-16.2.0
arm                        omap2plus_defconfig    gcc-16.2.0
arm                           pxa168_defconfig    gcc-16.2.0
arm                           pxa910_defconfig    gcc-16.2.0
arm                              pxa_defconfig    gcc-16.2.0
arm                             qcom_defconfig    clang-24
arm                   randconfig-1000-20261205    gcc-15.3.0
arm                   randconfig-1000-20261206    gcc-8.5.0
arm                   randconfig-1001-20261205    gcc-15.3.0
arm                   randconfig-1001-20261206    gcc-8.5.0
arm                   randconfig-1002-20261205    gcc-15.3.0
arm                   randconfig-1002-20261206    gcc-8.5.0
arm                   randconfig-1003-20261205    gcc-15.3.0
arm                   randconfig-1003-20261206    gcc-8.5.0
arm                   randconfig-2000-20261204    gcc-15.3.0
arm                   randconfig-2000-20261205    clang-18
arm                   randconfig-2001-20261204    gcc-15.3.0
arm                   randconfig-2001-20261205    clang-18
arm                   randconfig-2002-20261204    gcc-15.3.0
arm                   randconfig-2002-20261205    clang-18
arm                   randconfig-2200-20261204    gcc-8.5.0  smatch
arm                   randconfig-2200-20261205    gcc-8.5.0  smatch
arm                  randconfig-r2100-20261204    clang-24   cocci
arm                  randconfig-r2100-20261205    gcc-14     cocci
arm                  randconfig-r2102-20261204    gcc-8.5.0  cocci
arm                  randconfig-r2103-20261204    gcc-16.2.0 cocci
arm                  randconfig-r2106-20261204    clang-24   cocci
arm                  randconfig-r2106-20261204    gcc-8.5.0  cocci
arm                  randconfig-r2108-20261204    gcc-8.5.0  cocci
arm                  randconfig-r2108-20261205    gcc-12.5.0 cocci
arm                  randconfig-r2109-20261204    clang-24   cocci
arm                  randconfig-r2110-20261204    gcc-16.2.0 cocci
arm                  randconfig-r2301-20261204    gcc-16.2.0 sparse
arm                  randconfig-r2302-20261204    gcc-10.5.0 sparse
arm                  randconfig-r2310-20261204    gcc-11.5.0 sparse
arm                  randconfig-r2310-20261204    gcc-8.5.0  sparse
arm                          s3c6400_defconfig    gcc-16.2.0
arm                          wpcm450_defconfig    gcc-16.2.0
arm64                             alldefconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261205    clang-17
arm64                 randconfig-1001-20261205    clang-17
arm64                 randconfig-1002-20261205    clang-17
arm64                 randconfig-1003-20261205    clang-17
arm64                 randconfig-2000-20261204    gcc-15.3.0
arm64                 randconfig-2000-20261205    clang-18
arm64                 randconfig-2001-20261204    gcc-15.3.0
arm64                 randconfig-2001-20261205    clang-18
arm64                 randconfig-2002-20261204    gcc-15.3.0
arm64                 randconfig-2002-20261205    clang-18
arm64                 randconfig-2200-20261204    gcc-14.4.0 smatch
arm64                 randconfig-2200-20261205    clang-24   smatch
arm64                randconfig-r2102-20261204    clang-17   cocci
arm64                randconfig-r2102-20261204    clang-24   cocci
arm64                randconfig-r2102-20261204    gcc-16.2.0 cocci
arm64                randconfig-r2104-20261204    clang-17   cocci
arm64                randconfig-r2105-20261204    clang-24   cocci
arm64                randconfig-r2109-20261204    gcc-8.5.0  cocci
arm64                randconfig-r2110-20261204    gcc-10.5.0 cocci
arm64                randconfig-r2302-20261204    gcc-16.2.0 sparse
arm64                randconfig-r2303-20261204    gcc-16.2.0 sparse
arm64                randconfig-r2304-20261204    gcc-16.2.0 sparse
arm64                randconfig-r2306-20261204    gcc-8.5.0  sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261205    clang-17
csky                  randconfig-1001-20261205    clang-17
csky                  randconfig-2000-20261204    clang-24
csky                  randconfig-2000-20261205    clang-17
csky                  randconfig-2001-20261204    clang-24
csky                  randconfig-2001-20261205    clang-17
csky                  randconfig-2200-20261204    gcc-16.2.0 smatch
csky                  randconfig-2200-20261205    gcc-16.2.0 smatch
csky                 randconfig-r2100-20261204    gcc-16.2.0 cocci
csky                 randconfig-r2105-20261204    gcc-14     cocci
csky                 randconfig-r2107-20261204    gcc-10.5.0 cocci
csky                 randconfig-r2111-20261204    gcc-8.5.0  cocci
csky                 randconfig-r2300-20261204    gcc-10.5.0 sparse
csky                 randconfig-r2303-20261204    gcc-10.5.0 sparse
csky                 randconfig-r2305-20261204    gcc-16.2.0 sparse
csky                 randconfig-r2306-20261204    clang-24   sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261205    gcc-8.5.0
hexagon               randconfig-1000-20261206    gcc-10.5.0
hexagon               randconfig-1001-20261205    gcc-8.5.0
hexagon               randconfig-1001-20261206    gcc-10.5.0
hexagon               randconfig-2000-20261204    clang-24
hexagon               randconfig-2000-20261205    clang-17
hexagon               randconfig-2001-20261204    clang-24
hexagon               randconfig-2001-20261205    clang-17
hexagon               randconfig-2200-20261204    clang-17   smatch
hexagon               randconfig-2200-20261205    clang-20   smatch
hexagon              randconfig-r2104-20261204    clang-24   cocci
hexagon              randconfig-r2107-20261205    clang-22   cocci
hexagon              randconfig-r2109-20261205    clang-22   cocci
hexagon              randconfig-r2111-20261204    clang-24   cocci
hexagon              randconfig-r2303-20261204    gcc-10.5.0 sparse
hexagon              randconfig-r2304-20261204    gcc-16.2.0 sparse
hexagon              randconfig-r2305-20261204    gcc-8.5.0  sparse
hexagon              randconfig-r2306-20261204    clang-17   sparse
hexagon              randconfig-r2309-20261205    gcc-11.5.0 sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261205    gcc-13
i386        buildonly-randconfig-1001-20261205    gcc-13
i386        buildonly-randconfig-1002-20261205    gcc-13
i386        buildonly-randconfig-1003-20261205    gcc-13
i386        buildonly-randconfig-1004-20261205    gcc-13
i386        buildonly-randconfig-1005-20261205    gcc-13
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261205    gcc-14
i386                  randconfig-1000-20261206    gcc-12
i386                  randconfig-1001-20261205    gcc-14
i386                  randconfig-1001-20261206    gcc-12
i386                  randconfig-1002-20261205    gcc-14
i386                  randconfig-1002-20261206    gcc-12
i386                  randconfig-1003-20261205    gcc-14
i386                  randconfig-1003-20261206    gcc-12
i386                  randconfig-1004-20261205    gcc-14
i386                  randconfig-1004-20261206    gcc-12
i386                  randconfig-1005-20261205    gcc-14
i386                  randconfig-1005-20261206    gcc-12
i386                  randconfig-1006-20261205    gcc-14
i386                  randconfig-1006-20261206    gcc-12
i386                  randconfig-2000-20261204    gcc-14
i386                  randconfig-2000-20261205    gcc-14
i386                  randconfig-2001-20261204    gcc-14
i386                  randconfig-2001-20261205    gcc-14
i386                  randconfig-2002-20261204    gcc-14
i386                  randconfig-2002-20261205    gcc-14
i386                  randconfig-2003-20261204    gcc-14
i386                  randconfig-2003-20261205    gcc-14
i386                  randconfig-2004-20261204    gcc-14
i386                  randconfig-2004-20261205    gcc-14
i386                  randconfig-2005-20261204    gcc-14
i386                  randconfig-2005-20261205    gcc-14
i386                  randconfig-2100-20261204    clang-22   cocci
i386                  randconfig-2100-20261204    gcc-14     cocci
i386                  randconfig-2100-20261205    gcc-14     cocci
i386                  randconfig-2101-20261204    gcc-14     cocci
i386                  randconfig-2101-20261205    gcc-14     cocci
i386                  randconfig-2102-20261204    gcc-14     cocci
i386                  randconfig-2102-20261205    gcc-14     cocci
i386                  randconfig-2103-20261204    gcc-14     cocci
i386                  randconfig-2103-20261205    gcc-14     cocci
i386                  randconfig-2104-20261204    clang-22   cocci
i386                  randconfig-2104-20261204    gcc-14     cocci
i386                  randconfig-2104-20261205    gcc-14     cocci
i386                  randconfig-2105-20261204    gcc-12     cocci
i386                  randconfig-2105-20261204    gcc-14     cocci
i386                  randconfig-2105-20261205    gcc-14     cocci
i386                  randconfig-2200-20261204    gcc-14     smatch
i386                  randconfig-2200-20261205    clang-22   smatch
i386                  randconfig-2300-20261204    gcc-14     sparse
i386                  randconfig-2300-20261205    gcc-14     sparse
i386                  randconfig-2301-20261204    gcc-14     sparse
i386                  randconfig-2302-20261204    gcc-14     sparse
i386                  randconfig-2302-20261205    gcc-14     sparse
i386                 randconfig-r2101-20261204    gcc-14     cocci
i386                 randconfig-r2101-20261204    gcc-16.2.0 cocci
i386                 randconfig-r2106-20261205    gcc-12.5.0 cocci
i386                 randconfig-r2302-20261204    gcc-11.5.0 sparse
i386                 randconfig-r2302-20261204    gcc-8.5.0  sparse
i386                 randconfig-r2311-20261204    gcc-8.5.0  sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261205    gcc-8.5.0
loongarch             randconfig-1000-20261206    gcc-10.5.0
loongarch             randconfig-1001-20261205    gcc-8.5.0
loongarch             randconfig-1001-20261206    gcc-10.5.0
loongarch             randconfig-2000-20261204    clang-24
loongarch             randconfig-2000-20261205    gcc-16.2.0
loongarch             randconfig-2001-20261204    clang-24
loongarch             randconfig-2001-20261205    gcc-16.2.0
loongarch             randconfig-2200-20261204    clang-18   smatch
loongarch             randconfig-2200-20261205    gcc-15.3.0 smatch
loongarch            randconfig-r2104-20261204    clang-24   cocci
loongarch            randconfig-r2104-20261204    gcc-8.5.0  cocci
loongarch            randconfig-r2105-20261204    clang-17   cocci
loongarch            randconfig-r2105-20261204    clang-24   cocci
loongarch            randconfig-r2105-20261205    gcc-15.3.0 cocci
loongarch            randconfig-r2106-20261204    gcc-8.5.0  cocci
loongarch            randconfig-r2306-20261204    gcc-11.5.0 sparse
loongarch            randconfig-r2306-20261205    gcc-10.5.0 sparse
loongarch            randconfig-r2307-20261204    gcc-13.5.0 sparse
loongarch            randconfig-r2308-20261205    gcc-11.5.0 sparse
loongarch            randconfig-r2309-20261204    gcc-13.5.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                          amcore_defconfig    clang-24
m68k                                 defconfig    clang-24
m68k                        m5208evb_defconfig    gcc-11.5.0
m68k                        m5235evb_defconfig    gcc-16.2.0
m68k                         m5272c3_defconfig    gcc-16.2.0
m68k                        m5275evb_defconfig    gcc-11.5.0
m68k                        m5275evb_defconfig    gcc-16.2.0
m68k                        m5282evb_defconfig    gcc-16.2.0
m68k                         m5407c3_defconfig    gcc-16.2.0
m68k                         mvme147_defconfig    gcc-16.2.0
m68k                          nettel_defconfig    gcc-16.2.0
m68k                             q40_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261204    gcc-8.5.0
m68k                  randconfig-2000-20261205    gcc-16.2.0
m68k                  randconfig-2001-20261204    gcc-8.5.0
m68k                  randconfig-2001-20261205    gcc-16.2.0
m68k                  randconfig-2200-20261204    gcc-16.2.0 smatch
m68k                  randconfig-2200-20261205    gcc-9.5.0  smatch
m68k                 randconfig-r2106-20261204    gcc-8.5.0  cocci
m68k                 randconfig-r2111-20261204    gcc-8.5.0  cocci
m68k                 randconfig-r2111-20261205    gcc-12.5.0 cocci
m68k                 randconfig-r2301-20261205    gcc-8.5.0  sparse
m68k                 randconfig-r2303-20261204    gcc-11.5.0 sparse
m68k                 randconfig-r2303-20261205    gcc-8.5.0  sparse
m68k                 randconfig-r2304-20261204    gcc-11.5.0 sparse
m68k                 randconfig-r2305-20261204    gcc-10.5.0 sparse
m68k                 randconfig-r2310-20261204    gcc-12.5.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261204    gcc-8.5.0
microblaze            randconfig-2000-20261205    gcc-16.2.0
microblaze            randconfig-2001-20261204    gcc-8.5.0
microblaze            randconfig-2001-20261205    gcc-16.2.0
microblaze            randconfig-2200-20261204    gcc-13.5.0 smatch
microblaze           randconfig-r2101-20261204    clang-24   cocci
microblaze           randconfig-r2110-20261205    clang-22   cocci
microblaze           randconfig-r2304-20261204    gcc-10.5.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                           ath25_defconfig    gcc-16.2.0
mips                        bmips_be_defconfig    gcc-16.2.0
mips                   cavium_octeon_defconfig    gcc-16.2.0
mips                            ci20_defconfig    gcc-16.2.0
mips                          cobalt_defconfig    gcc-16.2.0
mips                      decstation_defconfig    gcc-11.5.0
mips                           eyeq6_defconfig    gcc-16.2.0
mips                      eyeq6lplus_defconfig    gcc-16.2.0
mips                            ip22_defconfig    gcc-16.2.0
mips                       maltaaprp_defconfig    gcc-16.2.0
mips                       maltasmvp_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261204    clang-20
mips                  randconfig-2000-20261204    gcc-15.3.0
mips                  randconfig-2000-20261205    gcc-16.2.0
mips                  randconfig-2001-20261204    gcc-11.5.0
mips                  randconfig-2001-20261204    gcc-15.3.0
mips                  randconfig-2001-20261205    gcc-16.2.0
mips                  randconfig-2002-20261204    gcc-13.5.0
mips                  randconfig-2002-20261204    gcc-15.3.0
mips                  randconfig-2002-20261205    gcc-16.2.0
mips                  randconfig-2200-20261204    gcc-11.5.0 smatch
mips                  randconfig-2200-20261205    clang-17   smatch
mips                 randconfig-r2103-20261204    clang-24   cocci
mips                 randconfig-r2106-20261204    gcc-10.5.0 cocci
mips                 randconfig-r2109-20261204    gcc-8.5.0  cocci
mips                 randconfig-r2110-20261204    gcc-8.5.0  cocci
mips                 randconfig-r2300-20261205    gcc-8.5.0  sparse
mips                 randconfig-r2302-20261204    gcc-10.5.0 sparse
mips                 randconfig-r2302-20261205    gcc-8.5.0  sparse
mips                 randconfig-r2304-20261204    clang-24   sparse
mips                 randconfig-r2305-20261204    gcc-10.5.0 sparse
nios2                          10m50_defconfig    gcc-16.2.0
nios2                             alldefconfig    gcc-11.5.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261205    gcc-8.5.0
nios2                 randconfig-1000-20261206    gcc-10.5.0
nios2                 randconfig-1001-20261205    gcc-8.5.0
nios2                 randconfig-1001-20261206    gcc-10.5.0
nios2                 randconfig-2000-20261204    clang-24
nios2                 randconfig-2000-20261205    gcc-16.2.0
nios2                 randconfig-2001-20261204    clang-24
nios2                 randconfig-2001-20261205    gcc-16.2.0
nios2                 randconfig-2200-20261204    gcc-8.5.0  smatch
nios2                 randconfig-2200-20261205    gcc-8.5.0  smatch
nios2                randconfig-r2101-20261204    gcc-16.2.0 cocci
nios2                randconfig-r2105-20261204    gcc-16.2.0 cocci
nios2                randconfig-r2107-20261204    clang-24   cocci
nios2                randconfig-r2110-20261204    gcc-8.5.0  cocci
nios2                randconfig-r2301-20261204    gcc-11.5.0 sparse
nios2                randconfig-r2303-20261204    gcc-8.5.0  sparse
nios2                randconfig-r2309-20261204    gcc-12.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261204    gcc-15.3.0
openrisc              randconfig-2000-20261205    gcc-16.2.0
openrisc              randconfig-2001-20261204    gcc-13.5.0
openrisc              randconfig-2001-20261204    gcc-15.3.0
openrisc              randconfig-2001-20261205    gcc-16.2.0
openrisc              randconfig-2002-20261204    gcc-15.3.0
openrisc              randconfig-2002-20261204    gcc-16.2.0
openrisc              randconfig-2002-20261205    gcc-16.2.0
openrisc              randconfig-2200-20261204    gcc-9.5.0  smatch
openrisc              randconfig-2200-20261205    gcc-16.2.0 smatch
openrisc             randconfig-r2103-20261205    gcc-15.3.0 cocci
openrisc             randconfig-r2109-20261204    gcc-10.5.0 cocci
openrisc             randconfig-r2111-20261204    gcc-16.2.0 cocci
openrisc             randconfig-r2307-20261204    gcc-12.5.0 sparse
openrisc             randconfig-r2308-20261204    clang-17   sparse
openrisc             randconfig-r2311-20261204    gcc-11.5.0 sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                 generic-32bit_defconfig    gcc-16.2.0
parisc                randconfig-1000-20261205    gcc-16.2.0
parisc                randconfig-1001-20261205    gcc-16.2.0
parisc                randconfig-2000-20261204    clang-24
parisc                randconfig-2000-20261205    gcc-16.2.0
parisc                randconfig-2001-20261204    clang-24
parisc                randconfig-2001-20261205    gcc-16.2.0
parisc                randconfig-2200-20261204    gcc-11.5.0 smatch
parisc                randconfig-2200-20261205    gcc-14.4.0 smatch
parisc               randconfig-r2102-20261204    clang-24   cocci
parisc               randconfig-r2104-20261204    gcc-16.2.0 cocci
parisc               randconfig-r2104-20261204    gcc-8.5.0  cocci
parisc               randconfig-r2105-20261204    clang-24   cocci
parisc               randconfig-r2107-20261204    clang-24   cocci
parisc               randconfig-r2107-20261204    gcc-16.2.0 cocci
parisc               randconfig-r2109-20261204    gcc-16.2.0 cocci
parisc               randconfig-r2110-20261204    clang-24   cocci
parisc               randconfig-r2307-20261205    gcc-11.5.0 sparse
parisc               randconfig-r2309-20261204    clang-17   sparse
parisc               randconfig-r2311-20261204    gcc-13.5.0 sparse
parisc64                             defconfig    clang-24
powerpc                      akebono_defconfig    gcc-16.2.0
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                     amigaone_defconfig    gcc-16.2.0
powerpc                  canyonlands_defconfig    gcc-16.2.0
powerpc                         cell_defconfig    gcc-16.2.0
powerpc                       cm5200_defconfig    gcc-16.2.0
powerpc                    currituck_defconfig    gcc-11.5.0
powerpc                        eiger_defconfig    gcc-11.5.0
powerpc                      ep8248e_defconfig    clang-24
powerpc                      ep8248e_defconfig    gcc-16.2.0
powerpc                     ge_imp3a_defconfig    gcc-16.2.0
powerpc                         icon_defconfig    gcc-16.2.0
powerpc                  mpc832x_rdb_defconfig    gcc-16.2.0
powerpc                       pcm030_defconfig    gcc-16.2.0
powerpc                      powernv_defconfig    gcc-16.2.0
powerpc                      ppa8548_defconfig    clang-24
powerpc                      ppa8548_defconfig    gcc-16.2.0
powerpc               randconfig-1000-20261205    gcc-16.2.0
powerpc               randconfig-1001-20261205    gcc-16.2.0
powerpc               randconfig-2000-20261204    clang-17
powerpc               randconfig-2000-20261205    gcc-10.5.0
powerpc               randconfig-2001-20261204    clang-17
powerpc               randconfig-2001-20261205    gcc-10.5.0
powerpc               randconfig-2002-20261204    clang-17
powerpc               randconfig-2002-20261205    gcc-10.5.0
powerpc               randconfig-2200-20261204    clang-24   smatch
powerpc               randconfig-2200-20261205    clang-17   smatch
powerpc              randconfig-r2100-20261204    gcc-8.5.0  cocci
powerpc              randconfig-r2104-20261204    gcc-14     cocci
powerpc              randconfig-r2106-20261204    gcc-16.2.0 cocci
powerpc              randconfig-r2107-20261204    gcc-16.2.0 cocci
powerpc              randconfig-r2108-20261204    clang-24   cocci
powerpc              randconfig-r2108-20261205    clang-22   cocci
powerpc              randconfig-r2109-20261205    gcc-12.5.0 cocci
powerpc              randconfig-r2111-20261205    clang-22   cocci
powerpc              randconfig-r2301-20261204    gcc-16.2.0 sparse
powerpc              randconfig-r2303-20261204    clang-24   sparse
powerpc              randconfig-r2307-20261205    gcc-10.5.0 sparse
powerpc              randconfig-r2308-20261204    clang-22   sparse
powerpc              randconfig-r2311-20261204    clang-22   sparse
powerpc                     socrates_defconfig    gcc-16.2.0
powerpc                      tqm8540_defconfig    gcc-16.2.0
powerpc                      tqm8548_defconfig    gcc-16.2.0
powerpc                         warp_defconfig    gcc-16.2.0
powerpc                          wii_defconfig    gcc-16.2.0
powerpc64             randconfig-1000-20261205    gcc-16.2.0
powerpc64             randconfig-1001-20261205    gcc-16.2.0
powerpc64             randconfig-2000-20261204    clang-17
powerpc64             randconfig-2000-20261205    gcc-10.5.0
powerpc64             randconfig-2001-20261204    clang-17
powerpc64             randconfig-2001-20261205    gcc-10.5.0
powerpc64             randconfig-2002-20261204    clang-17
powerpc64             randconfig-2002-20261205    gcc-10.5.0
powerpc64             randconfig-2200-20261204    gcc-10.5.0 smatch
powerpc64             randconfig-2200-20261205    clang-24   smatch
powerpc64            randconfig-r2100-20261204    clang-24   cocci
powerpc64            randconfig-r2101-20261204    clang-17   cocci
powerpc64            randconfig-r2101-20261204    gcc-8.5.0  cocci
powerpc64            randconfig-r2103-20261204    clang-24   cocci
powerpc64            randconfig-r2103-20261204    gcc-8.5.0  cocci
powerpc64            randconfig-r2301-20261204    gcc-10.5.0 sparse
powerpc64            randconfig-r2301-20261204    gcc-8.5.0  sparse
powerpc64            randconfig-r2307-20261204    clang-17   sparse
powerpc64            randconfig-r2308-20261205    gcc-10.5.0 sparse
powerpc64            randconfig-r2311-20261204    clang-17   sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261205    gcc-15.3.0
riscv                 randconfig-1000-20261206    gcc-16.2.0
riscv                 randconfig-1001-20261205    gcc-15.3.0
riscv                 randconfig-1001-20261206    gcc-16.2.0
riscv                 randconfig-2000-20261204    clang-17
riscv                 randconfig-2000-20261205    gcc-11.5.0
riscv                 randconfig-2001-20261204    clang-17
riscv                 randconfig-2001-20261205    gcc-11.5.0
riscv                 randconfig-2002-20261204    clang-17
riscv                 randconfig-2002-20261205    gcc-11.5.0
riscv                 randconfig-2003-20261204    clang-17
riscv                 randconfig-2003-20261205    gcc-11.5.0
riscv                 randconfig-2004-20261204    clang-17
riscv                 randconfig-2004-20261205    gcc-11.5.0
riscv                 randconfig-2005-20261204    clang-17
riscv                 randconfig-2005-20261205    gcc-11.5.0
riscv                 randconfig-2200-20261204    gcc-8.5.0  smatch
riscv                 randconfig-2200-20261205    clang-24   smatch
riscv                randconfig-r2101-20261204    gcc-8.5.0  cocci
riscv                randconfig-r2103-20261204    clang-24   cocci
riscv                randconfig-r2103-20261204    gcc-14     cocci
riscv                randconfig-r2103-20261204    gcc-16.2.0 cocci
riscv                randconfig-r2103-20261204    gcc-8.5.0  cocci
riscv                randconfig-r2105-20261204    gcc-8.5.0  cocci
riscv                randconfig-r2109-20261204    clang-24   cocci
riscv                randconfig-r2111-20261204    gcc-16.2.0 cocci
riscv                randconfig-r2111-20261204    gcc-8.5.0  cocci
riscv                randconfig-r2300-20261204    clang-24   sparse
riscv                randconfig-r2301-20261204    gcc-16.2.0 sparse
riscv                randconfig-r2305-20261204    clang-24   sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                           debug_defconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261205    gcc-15.3.0
s390                  randconfig-1000-20261206    gcc-16.2.0
s390                  randconfig-1001-20261205    gcc-15.3.0
s390                  randconfig-1001-20261206    gcc-16.2.0
s390                  randconfig-2000-20261204    gcc-8.5.0
s390                  randconfig-2000-20261205    gcc-9.5.0
s390                  randconfig-2001-20261204    gcc-8.5.0
s390                  randconfig-2001-20261205    gcc-9.5.0
s390                  randconfig-2002-20261204    gcc-8.5.0
s390                  randconfig-2002-20261205    gcc-9.5.0
s390                  randconfig-2003-20261204    gcc-8.5.0
s390                  randconfig-2003-20261205    gcc-9.5.0
s390                  randconfig-2004-20261204    gcc-8.5.0
s390                  randconfig-2004-20261205    gcc-9.5.0
s390                  randconfig-2005-20261204    gcc-8.5.0
s390                  randconfig-2005-20261205    gcc-9.5.0
s390                  randconfig-2200-20261204    gcc-8.5.0  smatch
s390                  randconfig-2200-20261205    clang-17   smatch
s390                 randconfig-r2100-20261205    gcc-15.3.0 cocci
s390                 randconfig-r2101-20261204    clang-24   cocci
s390                 randconfig-r2101-20261205    gcc-14     cocci
s390                 randconfig-r2104-20261204    gcc-16.2.0 cocci
s390                 randconfig-r2106-20261204    clang-24   cocci
s390                 randconfig-r2108-20261204    gcc-10.5.0 cocci
s390                 randconfig-r2111-20261204    gcc-10.5.0 cocci
s390                 randconfig-r2301-20261205    gcc-8.5.0  sparse
s390                 randconfig-r2303-20261204    gcc-16.2.0 sparse
s390                 randconfig-r2309-20261205    gcc-10.5.0 sparse
s390                 randconfig-r2310-20261204    gcc-13.5.0 sparse
s390                 randconfig-r2310-20261205    gcc-11.5.0 sparse
s390                 randconfig-r2311-20261204    gcc-12.5.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                          apsh4a3a_defconfig    gcc-16.2.0
sh                                   defconfig    gcc-14
sh                              espt_defconfig    gcc-16.2.0
sh                             hp6xx_defconfig    gcc-16.2.0
sh                           lboxre2_defconfig    gcc-16.2.0
sh                      magicpanelr2_defconfig    gcc-16.2.0
sh                           r7780mp_defconfig    gcc-16.2.0
sh                           r7785rp_defconfig    clang-24
sh                    randconfig-1000-20261205    gcc-15.3.0
sh                    randconfig-1000-20261206    gcc-16.2.0
sh                    randconfig-1001-20261205    gcc-15.3.0
sh                    randconfig-1001-20261206    gcc-16.2.0
sh                    randconfig-2000-20261204    gcc-11.5.0
sh                    randconfig-2000-20261205    gcc-10.5.0
sh                    randconfig-2001-20261204    gcc-11.5.0
sh                    randconfig-2001-20261205    gcc-10.5.0
sh                    randconfig-2002-20261204    gcc-11.5.0
sh                    randconfig-2002-20261205    gcc-10.5.0
sh                    randconfig-2003-20261204    gcc-11.5.0
sh                    randconfig-2003-20261205    gcc-10.5.0
sh                    randconfig-2004-20261204    gcc-11.5.0
sh                    randconfig-2004-20261205    gcc-10.5.0
sh                    randconfig-2005-20261204    gcc-11.5.0
sh                    randconfig-2005-20261205    gcc-10.5.0
sh                    randconfig-2200-20261204    gcc-9.5.0  smatch
sh                    randconfig-2200-20261205    gcc-16.2.0 smatch
sh                   randconfig-r2100-20261204    gcc-14     cocci
sh                   randconfig-r2103-20261204    clang-17   cocci
sh                   randconfig-r2106-20261204    gcc-16.2.0 cocci
sh                   randconfig-r2107-20261205    gcc-12.5.0 cocci
sh                   randconfig-r2110-20261204    gcc-8.5.0  cocci
sh                   randconfig-r2110-20261205    gcc-12.5.0 cocci
sh                   randconfig-r2301-20261204    gcc-10.5.0 sparse
sh                   randconfig-r2306-20261204    gcc-12.5.0 sparse
sh                   randconfig-r2306-20261204    gcc-13.5.0 sparse
sh                   randconfig-r2311-20261205    gcc-10.5.0 sparse
sh                           rsk7201_defconfig    gcc-16.2.0
sh                    rts7751r2dplus_defconfig    gcc-16.2.0
sh                            se7206_defconfig    gcc-11.5.0
sh                            se7343_defconfig    gcc-16.2.0
sh                            se7750_defconfig    clang-24
sh                    secureedge5410_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261205    clang-24
sparc                 randconfig-1000-20261206    clang-17
sparc                 randconfig-1001-20261205    clang-24
sparc                 randconfig-1001-20261206    clang-17
sparc                 randconfig-2000-20261204    gcc-14
sparc                 randconfig-2000-20261205    clang-22
sparc                 randconfig-2001-20261204    gcc-14
sparc                 randconfig-2001-20261205    clang-22
sparc                 randconfig-2200-20261204    gcc-16.2.0 smatch
sparc                 randconfig-2200-20261205    gcc-16.2.0 smatch
sparc                randconfig-r2101-20261204    clang-24   cocci
sparc                randconfig-r2102-20261205    gcc-15.3.0 cocci
sparc                randconfig-r2105-20261204    gcc-8.5.0  cocci
sparc                randconfig-r2308-20261204    gcc-8.5.0  sparse
sparc                randconfig-r2310-20261204    clang-24   sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261205    clang-24
sparc64               randconfig-1000-20261206    clang-17
sparc64               randconfig-1001-20261205    clang-24
sparc64               randconfig-1001-20261206    clang-17
sparc64               randconfig-2000-20261204    gcc-14
sparc64               randconfig-2000-20261205    clang-22
sparc64               randconfig-2001-20261204    gcc-14
sparc64               randconfig-2001-20261205    clang-22
sparc64               randconfig-2200-20261204    gcc-8.5.0  smatch
sparc64               randconfig-2200-20261205    clang-20   smatch
sparc64              randconfig-r2100-20261204    clang-24   cocci
sparc64              randconfig-r2104-20261204    clang-24   cocci
sparc64              randconfig-r2104-20261205    gcc-15.3.0 cocci
sparc64              randconfig-r2108-20261204    gcc-16.2.0 cocci
sparc64              randconfig-r2302-20261205    gcc-8.5.0  sparse
sparc64              randconfig-r2308-20261204    gcc-13.5.0 sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261205    clang-24
um                    randconfig-1000-20261206    clang-17
um                    randconfig-1001-20261205    clang-24
um                    randconfig-1001-20261206    clang-17
um                    randconfig-2000-20261204    gcc-14
um                    randconfig-2000-20261205    clang-22
um                    randconfig-2001-20261204    gcc-14
um                    randconfig-2001-20261205    clang-22
um                    randconfig-2200-20261204    clang-21   smatch
um                    randconfig-2200-20261205    gcc-14     smatch
um                   randconfig-r2103-20261205    gcc-14     cocci
um                   randconfig-r2104-20261205    gcc-14     cocci
um                   randconfig-r2108-20261204    gcc-16.2.0 cocci
um                   randconfig-r2108-20261204    gcc-8.5.0  cocci
um                   randconfig-r2300-20261204    gcc-8.5.0  sparse
um                   randconfig-r2307-20261204    clang-24   sparse
um                   randconfig-r2309-20261204    clang-24   sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261205    gcc-14
x86_64      buildonly-randconfig-1001-20261205    gcc-14
x86_64      buildonly-randconfig-1002-20261205    gcc-14
x86_64      buildonly-randconfig-1003-20261205    gcc-14
x86_64      buildonly-randconfig-1004-20261205    gcc-14
x86_64      buildonly-randconfig-1005-20261205    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261205    gcc-14
x86_64                randconfig-1000-20261206    gcc-14
x86_64                randconfig-1001-20261205    gcc-14
x86_64                randconfig-1001-20261206    gcc-14
x86_64                randconfig-1002-20261205    gcc-14
x86_64                randconfig-1002-20261206    gcc-14
x86_64                randconfig-1003-20261205    gcc-14
x86_64                randconfig-1003-20261206    gcc-14
x86_64                randconfig-1004-20261205    gcc-14
x86_64                randconfig-1004-20261206    gcc-14
x86_64                randconfig-1005-20261205    gcc-14
x86_64                randconfig-1005-20261206    gcc-14
x86_64                randconfig-2000-20261204    gcc-14
x86_64                randconfig-2000-20261205    gcc-14
x86_64                randconfig-2001-20261204    gcc-14
x86_64                randconfig-2001-20261205    gcc-14
x86_64                randconfig-2002-20261204    gcc-14
x86_64                randconfig-2002-20261205    gcc-14
x86_64                randconfig-2003-20261204    gcc-14
x86_64                randconfig-2003-20261205    gcc-14
x86_64                randconfig-2004-20261204    gcc-14
x86_64                randconfig-2004-20261205    gcc-14
x86_64                randconfig-2005-20261204    gcc-14
x86_64                randconfig-2005-20261205    gcc-14
x86_64                randconfig-2100-20261204    gcc-14     cocci
x86_64                randconfig-2100-20261205    clang-22   cocci
x86_64                randconfig-2101-20261204    gcc-14     cocci
x86_64                randconfig-2101-20261205    clang-22   cocci
x86_64                randconfig-2102-20261204    clang-22   cocci
x86_64                randconfig-2102-20261204    gcc-14     cocci
x86_64                randconfig-2102-20261205    clang-22   cocci
x86_64                randconfig-2103-20261204    clang-22   cocci
x86_64                randconfig-2103-20261204    gcc-14     cocci
x86_64                randconfig-2103-20261205    clang-22   cocci
x86_64                randconfig-2104-20261204    clang-22   cocci
x86_64                randconfig-2104-20261204    gcc-14     cocci
x86_64                randconfig-2104-20261205    clang-22   cocci
x86_64                randconfig-2105-20261204    gcc-14     cocci
x86_64                randconfig-2105-20261205    clang-22   cocci
x86_64                randconfig-2200-20261204    clang-22   smatch
x86_64                randconfig-2200-20261205    clang-22   smatch
x86_64                randconfig-2300-20261204    gcc-14     sparse
x86_64                randconfig-2300-20261205    gcc-14     sparse
x86_64                randconfig-2301-20261204    gcc-14     sparse
x86_64                randconfig-2301-20261205    gcc-14     sparse
x86_64                randconfig-2302-20261204    gcc-14     sparse
x86_64                randconfig-2302-20261205    gcc-14     sparse
x86_64               randconfig-r2100-20261204    clang-17   cocci
x86_64               randconfig-r2100-20261204    gcc-8.5.0  cocci
x86_64               randconfig-r2105-20261205    gcc-14     cocci
x86_64               randconfig-r2106-20261205    clang-22   cocci
x86_64               randconfig-r2110-20261204    gcc-16.2.0 cocci
x86_64               randconfig-r2300-20261204    gcc-16.2.0 sparse
x86_64               randconfig-r2302-20261204    gcc-16.2.0 sparse
x86_64               randconfig-r2303-20261204    gcc-16.2.0 sparse
x86_64               randconfig-r2303-20261205    gcc-8.5.0  sparse
x86_64               randconfig-r2304-20261204    gcc-8.5.0  sparse
x86_64               randconfig-r2304-20261205    gcc-8.5.0  sparse
x86_64               randconfig-r2307-20261204    clang-22   sparse
x86_64               randconfig-r2307-20261204    gcc-11.5.0 sparse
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
xtensa                            alldefconfig    gcc-16.2.0
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                           iss_defconfig    gcc-16.2.0
xtensa                randconfig-1000-20261205    clang-24
xtensa                randconfig-1000-20261206    clang-17
xtensa                randconfig-1001-20261205    clang-24
xtensa                randconfig-1001-20261206    clang-17
xtensa                randconfig-2000-20261204    clang-24
xtensa                randconfig-2000-20261205    clang-17
xtensa                randconfig-2001-20261204    clang-24
xtensa                randconfig-2001-20261205    clang-17
xtensa                randconfig-2200-20261204    gcc-11.5.0 smatch
xtensa                randconfig-2200-20261205    gcc-14.4.0 smatch
xtensa               randconfig-r2102-20261204    clang-24   cocci
xtensa               randconfig-r2107-20261204    gcc-8.5.0  cocci
xtensa               randconfig-r2108-20261204    clang-24   cocci
xtensa               randconfig-r2108-20261204    gcc-8.5.0  cocci
xtensa               randconfig-r2300-20261205    gcc-8.5.0  sparse
xtensa               randconfig-r2304-20261204    gcc-10.5.0 sparse
xtensa               randconfig-r2304-20261205    gcc-8.5.0  sparse
xtensa               randconfig-r2305-20261204    gcc-16.2.0 sparse
xtensa               randconfig-r2307-20261204    clang-17   sparse
xtensa               randconfig-r2310-20261204    clang-17   sparse
xtensa               randconfig-r2310-20261205    gcc-10.5.0 sparse
xtensa                          virt_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
