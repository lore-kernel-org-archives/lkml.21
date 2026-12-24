Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798088638;
	b=d+3XB2UVS3KLDJMvCzdBortZwqDzTkM6SED2YeMftlHUW4fdqgHPBncsY44ZtvtRW1ZZ
	 OJ2Nwi0FxERCa2M7EL23lchcF/gW3GKXCFTnUKkn2ECYZGb46Iq7EFlQqNfNyCrszBkgh
	 qZq6ljUIWNBUbkZMpaLQUzk2SQ2rEdbT9YpubUiSApUN7vFLTVbtCyiWwFnbdEVeesROJ
	 97pD3Hh0HfVifBFCDEOK/HyWYRlfU9OG7zmgbVJQcVi8LybppxP+Ncj1kB31crtii4m6C
	 izRJ385Zdey61hUZn7SneKiReWUXkxA8As66G+n7Mefgk2AzaHy3wgWc5+WHhFbCxvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798088638;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=dO3A2z3oFbItbUAJfEy60BCXazxyurUyPqXem0Mf7J8=;
	b=1NIWoFpljL7wyC6orrMZhoKzM28idyx2YuHzOThIrFjekuJ2wSRuYiwwFjubs6liIriq
	 /B/OYDnfHHDtd5BhroGTHIfeJL0m4KM5A5XPrhEsB3Qwo/Umne83JB8ox31OviXwvxrZO
	 Gu3sjBDXkJp4qzukxwQdtQrDQVcNIW/A8GBi3HzVatzsrwVm3xg2cQquLMfWyLXfMukju
	 QPiog795+HrTwHZhDSVkNyYhDtDABCON4a1UWALhGQ96Acd6TXA5705YTKULCBaozvupB
	 LwIMpHYAnP9qBjBqjt3dvc1m1Gv45K1CLATtWlN9lDwLC9TiYVVvIJLgK+dhBDZ3DzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZTiwD9mO;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF84606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABF84606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZTiwD9mO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798088636; x=1829624636;
  h=date:from:to:cc:subject:message-id;
  bh=dO3A2z3oFbItbUAJfEy60BCXazxyurUyPqXem0Mf7J8=;
  b=ZTiwD9mOU+fKvaBUNOaYPMci4Z8xH76+46xgp8scQevWrkZNNKE6P/2n
   6GCuuVOSUTQfZly/K3iV3Nmg+QDYpv44e3GuaZ9TbkzmbIyh5N+5q4wud
   hMkJ8Ap7SNS1uiUai1s3R2AyluhYLBHhIye9+swIaYMVKYc0Pe3WI+vta
   jC+g3b/1TngGo7VwIx1Zg2sfe2H/jsKVn1NZcGcfUFPbRIRV01EVfmdUC
   q0Uk9w9Ja3LMLSXthPPnFRH3oWxl31ssWS5HON7pPikkOzk7iDcbXAJ++
   vFotIg1QzKt7rD4xWy1UpflB6FtmZ23wjMlc+PSZ4Pp9HrvLPLEBtT8xD
   g==;
X-CSE-ConnectionGUID: Ps1qksXAROaYXvaeSdnTtg==
X-CSE-MsgGUID: x2k/aPOUSDSBCgzKf8W8LA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7204510"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7204510"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 21:03:56 -0800
X-CSE-ConnectionGUID: RhFUzrOzQiucrduEYaThVg==
X-CSE-MsgGUID: lx2Gp+xrRT2XvBjhBvxcPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19751187"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 23 Dec 2026 21:03:54 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgazX-000000001hn-2mCi;
	Thu, 24 Dec 2026 05:03:51 +0000
Date: Thu, 24 Dec 2026 06:03:23 +0100
From: kernel test robot <lkp@intel.com>
To: Imre Kaloz <kaloz@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Subject: Kernel image exceeds maximum size for relocation!
Message-ID: <20261224055836.Ee5GVjet-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   902b6b938e50b59e47d86d701f9ad36f24d57a48
commit: 4694258579888ea1e17707b0acab29423b104748 MIPS: vmlinux.lds.S: Keep .sbss in every vmlinux link
date:   13 days ago
config: mips-randconfig-2002-20261223 (https://download.01.org/0day-ci/archive/20261224/20261224055836.Ee5GVjet-lkp@intel.com/config)
compiler: mips64-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224055836.Ee5GVjet-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 469425857988 ("MIPS: vmlinux.lds.S: Keep .sbss in every vmlinux link")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224055836.Ee5GVjet-lkp@intel.com/

All errors (new ones prefixed by >>):

>> Kernel image exceeds maximum size for relocation!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
