Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822598;
	b=2XR0lt20fgMOgcWRH8xMwtzCuSlzyeomOTGXvgnQfj/Mspdv/RbwQ3012kKoqfPrpEzm
	 E5WiG1LsAxxd/LyOp9eYENORJd85TeQZvV1BEaL5g47WJvSiIAwzVZ9oe6pIDmHNZmpnm
	 Jg/rVw2JQyR8MKBtqS1Pgh/6AtFD6huzBNOi/Lja/Mgb4xi8AVVkdYj9yiI64Gn0dZUxr
	 CErxSpYUy3pdm3QULRsqLh5eYM29Dujvf9S00YeZdzYotq1x9iad3K3J0D1VpwpfB6MFC
	 CToBEznJk7TnfQyC5lm4D3dO60To2v/BJZZu74QTuygL/o35Etjm///bqk0GPDi4VHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822598;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=jWQVjU1CF6jPmVtFX3NIXDeKT/EP8jymROS7uNYjfpI=;
	b=28n0Z20zl6g39BPiV5H0j1qcz4HkKUI9Rd7t3Ur8KBCO4zaC9hkNWto1tnnmLMgjqXOo
	 Zm4gLKgXLIU7IZi/Szk5ixoUHJdAAq22aubNA4VSvmpGmidC2Ne3bUFAI6hIEpDaUXhwn
	 99XUil/xofKLP5FSbGBNb6DEPSzY/coIB9b30oSmh1ebviuJOszqJH8xxEFWGC9wRuBN/
	 k+kUWDU59NNWoXIpiiTeqYPaXZTDf5glCZWqNE4MMyZgxqQtpsr9Eu1Zj97A8znoPwrlh
	 qfPQaux5805iT1FahXx3Kc6BUt2RDsO5AkSyZygNfNhtWXsAujpJru7il+r6oBxyBNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CqUVnnoH;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC99606A337
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFC99606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CqUVnnoH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797822597; x=1829358597;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=sWIHUMYhlmm/UCmbTf2gm4ITxS9Gbpvu/HvI5zkkSVs=;
  b=CqUVnnoH9nqOutDdSNvhNe6vaedxRtUNLUCOXQTw61Y3vvsoGRU2cX8f
   xXZEC7BEvP+rctKjxfv2KKcCNQGXtZOhmK01c18158C7M1BpjcieqJ9BM
   AoRpJan7HYm8VS1w9lfk0OjU3qb1LjGMQFr/No6pa6LRvOP+bFgbI2SzT
   Q1FYw/rj2bHeFh4X3eD6Qx8mbsvp/OL4qK5hwR0GJXi4H7U9aZI/c33Ye
   Ok+WX7olCnPvImbe8ML0cLMlxtNRWYm4wwo2FdCuBV+AeiIbuG1s3GNuk
   Adn4sT0gp2xjsE8u5B9xeUkGZW2P+3td0s0tBvQ5+2Pd9e+queto1sAZB
   Q==;
X-CSE-ConnectionGUID: WRmBCR34RtSeusIHnIqLag==
X-CSE-MsgGUID: OGvHYl6USnWMyjthFdZpqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="208935"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="208935"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 19:09:57 -0800
X-CSE-ConnectionGUID: AXxLlKOtQKeafStgh/YHhQ==
X-CSE-MsgGUID: OwA2raZmRaCmcnzDgq06Bw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18483818"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 20 Dec 2026 19:09:54 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfTma-000000000JH-24LO;
	Mon, 21 Dec 2026 03:09:52 +0000
Date: Mon, 21 Dec 2026 04:09:04 +0100
From: kernel test robot <lkp@intel.com>
To: Mateusz =?utf-8?Q?Trzesi=C5=84ski?= <matjss3346@gmail.com>,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev, alex@ghiti.fr,
	guoren@kernel.org, qingfang.deng@linux.dev,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] riscv: errata: use the T-Head cache operations on the
 C908
Message-ID: <20261221040630.gXt5gY02-lkp@intel.com>
References: <20261219133601.1600094-1-matjss3346@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219133601.1600094-1-matjss3346@gmail.com>

Hi Mateusz,

kernel test robot noticed the following build warnings:

[auto build test WARNING on linus/master]
[also build test WARNING on v7.4 next-20261218]
[cannot apply to linux-review/Mateusz-Trzesi-ski/riscv-errata-wait-for-cache-operations-on-the-T-Head-C908/20261218-194613]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Mateusz-Trzesi-ski/riscv-errata-use-the-T-Head-cache-operations-on-the-C908/20261219-133601
base:   linus/master
patch link:    https://lore.kernel.org/r/20261219133601.1600094-1-matjss3346%40gmail.com
patch subject: [PATCH v2] riscv: errata: use the T-Head cache operations on the C908
config: riscv-randconfig-2001-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221040630.gXt5gY02-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 16105a325d310780517beb33f5376a812e6c4bc2)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221040630.gXt5gY02-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221040630.gXt5gY02-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> arch/riscv/errata/thead/errata.c:121:14: warning: result of comparison of constant 9223372037007084800 with expression of type 'unsigned long' is always true [-Wtautological-constant-out-of-range-compare]
     121 |         if (arch_id != THEAD_C908_ARCH_ID && (arch_id != 0 || impid != 0))
         |             ~~~~~~~ ^  ~~~~~~~~~~~~~~~~~~
   1 warning generated.


vim +121 arch/riscv/errata/thead/errata.c

   110	
   111	static bool errata_probe_cmo(unsigned int stage,
   112				     unsigned long arch_id, unsigned long impid)
   113	{
   114		if (!IS_ENABLED(CONFIG_ERRATA_THEAD_CMO))
   115			return false;
   116	
   117		/*
   118		 * The C908 also has Zicbom, but a fence does not wait until the data
   119		 * of a cache clean has reached the memory. th.sync.s does.
   120		 */
 > 121		if (arch_id != THEAD_C908_ARCH_ID && (arch_id != 0 || impid != 0))
   122			return false;
   123	
   124		if (stage == RISCV_ALTERNATIVES_EARLY_BOOT)
   125			return false;
   126	
   127		if (stage == RISCV_ALTERNATIVES_BOOT) {
   128			riscv_cbom_block_size = L1_CACHE_BYTES;
   129			riscv_noncoherent_supported();
   130			riscv_noncoherent_register_cache_ops(&thead_errata_cmo_ops);
   131		}
   132	
   133		return true;
   134	}
   135	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
