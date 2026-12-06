Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796563322;
	b=dLMok/WD9xvliafzz1PDTD4W7OqO4I+Nwv+rLdJLjjRUjDaSQM/pVOhdyQiMRNrSLQ6k
	 /7aJv3XhFiQm8JzGIPfuB/iUGgRnsnVG2hAZBrq1fITjXdzz7358hWPcPeAEBH/xP4Bz6
	 ofWHJBxj7EFwxr6LyWbw9BzmedHn1LKIQ1jBSns1FwT1HYpDxt4VIZmGj4Dnu3RYRT5V9
	 gr4Eo110dwJmWSqauTOUhNI+T4VPLQkuerEiRVZOfg2zL1ET22eUl1b+2y78K3fGqHrkL
	 Cql74XfDuVjGGG4tHZvtIZAV+0EamN6V1y3YL44rTCNUuAxoiDeoK6SalYqtAs7g10g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563322;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=/9Xi0qRSbh90+NSFqVKy+Zh11f0qeq+6YHV9HkmdFK0=;
	b=fDA2K1zY9gAHuzNSEFoBugLnlVjh0cdxPJOIH8o06NuOp3wE9nARvxeqOUxKxX0vGLdQ
	 5xqK4n+KNEsiDeW0ilLbOsB4GTHAyKh2XAzudPIGFYBJNMzP4DjEzrq9/Vg9y8N6uwCpC
	 TFtK6394ueXJm5RmlZ6Eqd1PdxOqzTI6nqZPr5FqEfooFVu718OgFdAFmqv+XiEsDobEn
	 gKzrPF6uM/cE6xhSbUi7oLEZHpzq0Y+jFEEHkkYF7Y7bnuOb4dVsPrCv/QQ8oX735T8dt
	 pl0TEyURJ4ekecSKFJRq5t4jUENleayMDl3L1fPAR1Cuw8CHIAcxlOPoqrToEZGSyyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A3zesVmb;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8FA1606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 13:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8FA1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A3zesVmb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796563322; x=1828099322;
  h=date:from:to:cc:subject:message-id;
  bh=/9Xi0qRSbh90+NSFqVKy+Zh11f0qeq+6YHV9HkmdFK0=;
  b=A3zesVmbC15pTCUBYgiYgXqmo0+znLW14dvXAkOEoPQAzQaJ5K/2/vBC
   5W3YrxGzqpiWalrcGrRU51S1pMQ1yRvMrFhXukFhhIJrE+4V2fL7D6SgL
   z0kYKUWmD2o5bg/7d4SfGcLtRyXgvZO6Awf4VeV5EZVK0guS+752ecEKU
   MkYFJNLaTuEZzScnsCy22FJl/bnxEwtqsUl489z4iwwkrQaERyA5iSqVT
   03+YzG+MaSM3UbuzEvm0YgRRmUySYymPiHYSciFqJo8FMICmBUillGQb0
   rqbds2z67kbequBuHS0cEhAWU58mZIDBvVuthEd7mziXFoEuM47h7n3h5
   g==;
X-CSE-ConnectionGUID: Ts7jrcUvTL2Ji64Ed3WIYQ==
X-CSE-MsgGUID: 9/laE/aJQbm+br4NnseUlA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5409632"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5409632"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 05:22:01 -0800
X-CSE-ConnectionGUID: KmM+guugTJmENl9pjFOO4w==
X-CSE-MsgGUID: Ib+T29/XTU6f6GVVNBv2oA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14595477"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 06 Dec 2026 05:22:00 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaCBh-0000000052K-3CUD;
	Sun, 06 Dec 2026 13:21:57 +0000
Date: Sun, 06 Dec 2026 14:21:02 +0100
From: kernel test robot <lkp@intel.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Herbert Xu <herbert@gondor.apana.org.au>
Subject: ld.lld: error: undefined symbol: acomp_request_clone
Message-ID: <20261206141450.25tEi6fX-lkp@intel.com>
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
head:   d14d00a5fea1ee2540be6a2238314b7ba1e41f86
commit: cdadc14359378c0cf02251c86ffbc606f55bfadd crypto: cryptomgr - Select algorithm types only when CRYPTO_SELFTESTS
date:   8 months ago
config: arm-randconfig-2200-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206141450.25tEi6fX-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 41615e87e7aabd6a85e3cb2f1bbfaced36e0f9fb)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206141450.25tEi6fX-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: cdadc1435937 ("crypto: cryptomgr - Select algorithm types only when CRYPTO_SELFTESTS")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261206141450.25tEi6fX-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: undefined symbol: acomp_request_clone
   >>> referenced by compress.c
   >>>               fs/ubifs/compress.o:(ubifs_compress_common) in archive vmlinux.a
   >>> referenced by compress.c
   >>>               fs/ubifs/compress.o:(ubifs_decompress_common) in archive vmlinux.a

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
