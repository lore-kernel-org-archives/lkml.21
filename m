Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283171;
	b=bHjtKoUTtA6XNR8dG3kpjKeyskXHZn1gYSsMCqho/wDJ47rfVEDWBzUOJHtoLtpmTsTJ
	 QIasVSoyIv2zDP2kwK5agYr8JtyhoEnfxo1cOgpX2VAhp1tzjAaH2+auv7cI9fRYIrq2e
	 GB9gffioWxVovkdrd9mQmiA85RT7ts1ncM2T+uEsn9/9dxHwpsa7CRYBkY9tb0Gz4Mer8
	 Y3gyvkhd8722qZ84fhasvtxnouluBnLtRJ5zyRkSBrRidMyUrL+zX6DJhLUu88a8MwSVm
	 SIJCri4Y89eC45cmEfCH3SyDoNuqcrtAnvbgqq6YCUdPw1gaFiD0JGN/dt7LykyazdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283171;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=2JAk7VPlRvA4HcOEOZOqZz/nAsWvJBSzBs/w57/qX5U=;
	b=J49sYeVx3yZ5pzSlBFQOpGXfTvhCpcUsXaF1tEJh8YFqZhYNFvWrccUTIcLpu+vGgKPZ
	 ugB+TmYHE0Hwwp/Wc6KuB1f90ymLSxR+MDru8VFUCynCqL5ZNdb+13akmSZED6UvlXFle
	 69RZeBEkx/rFDoOxinPFw4vPk7ZU8EKZqON3Wa909YLFxHZ24NpvetlmRVamMHCC4rue/
	 p4GXBlApy1R+wiBz8s3iLxhSmfEW6vKyB7ui3EuH5MIy0yzjXL9U99buAfNL/dIGFOVUG
	 bpUhv821viiNJn98ahvWetube0HGN1cqtyVTXEtWbIaBqw8/9e12RcCMvOpGcU2OTlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=agFDUuL1;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79386606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:32:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79386606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=agFDUuL1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796283172; x=1827819172;
  h=date:from:to:cc:subject:message-id;
  bh=2JAk7VPlRvA4HcOEOZOqZz/nAsWvJBSzBs/w57/qX5U=;
  b=agFDUuL1mhgZSBLv/mhrlUA8V4faDX+ywssHAmjKsgp5MhMfyekl3k9z
   ekYGS7MHW6njf+hB6WzhXN/txonJ6MwL+SWM7zqLqv+90Hm7uDQaY7u5A
   XCkPeYn+YyCufVSO3eFvVfOAhWFTTuozYyS87UDrczhIUM8Xdh46U5dDU
   4mEyyfL6pg/KzEjcB4eW8aXo1D0BpLEfVdlMAy1Kk0emaO/Q0UEyR5H80
   0B8j0Hx75KfJC8jjUlw5c3nwIKgVYLy2jrblRqw447EKSl6C1J6HtazzO
   MOsby4ASPqI5bCsmW37N9VZ82pe1g9CvC7WROgJRuURquQ/PjQT4p/Hzd
   w==;
X-CSE-ConnectionGUID: sW3eyqEcRWur8Iyq9Qslzw==
X-CSE-MsgGUID: 6Xe1Aa0aTpOLftVef+Nkqg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5147218"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5147218"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 23:32:51 -0800
X-CSE-ConnectionGUID: ZqdS9zAEQoaol4lIn9UJfg==
X-CSE-MsgGUID: lpB3aPUfTfOO2rYMbHvw6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14062940"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 02 Dec 2026 23:32:49 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ1J8-000000003as-3jmI;
	Thu, 03 Dec 2026 07:32:46 +0000
Date: Thu, 03 Dec 2026 08:32:03 +0100
From: kernel test robot <lkp@intel.com>
To: Sabrina Dubroca <sd@queasysnail.net>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Simon Horman <horms@kernel.org>
Subject: net/xfrm/xfrm_user.c:3328:10: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261203082555.hVjTncTS-lkp@intel.com>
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
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: d87f8bc47fbf012a7f115e311d0603d97e47c34c xfrm: avoid RCU warnings around the per-netns netlink socket
date:   9 months ago
config: csky-randconfig-r2311-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203082555.hVjTncTS-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203082555.hVjTncTS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d87f8bc47fbf ("xfrm: avoid RCU warnings around the per-netns netlink socket")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203082555.hVjTncTS-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> net/xfrm/xfrm_user.c:3328:10: sparse: sparse: Initializer entry defined twice
   net/xfrm/xfrm_user.c:3334:10: sparse:   also defined here

vim +3328 net/xfrm/xfrm_user.c

492b558b319131 Thomas Graf      2005-05-03  3326  
5106f4a8acff48 Dmitry Safonov   2020-09-21  3327  const struct nla_policy xfrma_policy[XFRMA_MAX+1] = {
a4a87fa4e96c77 Antony Antony    2024-04-30 @3328  	[XFRMA_UNSPEC]		= { .strict_start_type = XFRMA_SA_DIR },
c28e93040b497e jamal            2010-02-09  3329  	[XFRMA_SA]		= { .len = sizeof(struct xfrm_usersa_info)},
c28e93040b497e jamal            2010-02-09  3330  	[XFRMA_POLICY]		= { .len = sizeof(struct xfrm_userpolicy_info)},
c28e93040b497e jamal            2010-02-09  3331  	[XFRMA_LASTUSED]	= { .type = NLA_U64},
c28e93040b497e jamal            2010-02-09  3332  	[XFRMA_ALG_AUTH_TRUNC]	= { .len = sizeof(struct xfrm_algo_auth)},
1a6509d991225a Herbert Xu       2008-01-28  3333  	[XFRMA_ALG_AEAD]	= { .len = sizeof(struct xfrm_algo_aead) },
cf5cb79f694606 Thomas Graf      2007-08-22  3334  	[XFRMA_ALG_AUTH]	= { .len = sizeof(struct xfrm_algo) },
cf5cb79f694606 Thomas Graf      2007-08-22  3335  	[XFRMA_ALG_CRYPT]	= { .len = sizeof(struct xfrm_algo) },
cf5cb79f694606 Thomas Graf      2007-08-22  3336  	[XFRMA_ALG_COMP]	= { .len = sizeof(struct xfrm_algo) },
cf5cb79f694606 Thomas Graf      2007-08-22  3337  	[XFRMA_ENCAP]		= { .len = sizeof(struct xfrm_encap_tmpl) },
cf5cb79f694606 Thomas Graf      2007-08-22  3338  	[XFRMA_TMPL]		= { .len = sizeof(struct xfrm_user_tmpl) },
d1e0e61d617ba1 Lin Ma           2023-06-30  3339  	[XFRMA_SEC_CTX]		= { .len = sizeof(struct xfrm_user_sec_ctx) },
cf5cb79f694606 Thomas Graf      2007-08-22  3340  	[XFRMA_LTIME_VAL]	= { .len = sizeof(struct xfrm_lifetime_cur) },
cf5cb79f694606 Thomas Graf      2007-08-22  3341  	[XFRMA_REPLAY_VAL]	= { .len = sizeof(struct xfrm_replay_state) },
cf5cb79f694606 Thomas Graf      2007-08-22  3342  	[XFRMA_REPLAY_THRESH]	= { .type = NLA_U32 },
cf5cb79f694606 Thomas Graf      2007-08-22  3343  	[XFRMA_ETIMER_THRESH]	= { .type = NLA_U32 },
cf5cb79f694606 Thomas Graf      2007-08-22  3344  	[XFRMA_SRCADDR]		= { .len = sizeof(xfrm_address_t) },
cf5cb79f694606 Thomas Graf      2007-08-22  3345  	[XFRMA_COADDR]		= { .len = sizeof(xfrm_address_t) },
cf5cb79f694606 Thomas Graf      2007-08-22  3346  	[XFRMA_POLICY_TYPE]	= { .len = sizeof(struct xfrm_userpolicy_type)},
cf5cb79f694606 Thomas Graf      2007-08-22  3347  	[XFRMA_MIGRATE]		= { .len = sizeof(struct xfrm_user_migrate) },
13c1d18931ebb5 Arnaud Ebalard   2008-10-05  3348  	[XFRMA_KMADDRESS]	= { .len = sizeof(struct xfrm_user_kmaddress) },
6f26b61e177e57 Jamal Hadi Salim 2010-02-22  3349  	[XFRMA_MARK]		= { .len = sizeof(struct xfrm_mark) },
35d2856b4693e8 Martin Willi     2010-12-08  3350  	[XFRMA_TFCPAD]		= { .type = NLA_U32 },
d8647b79c3b7e2 Steffen Klassert 2011-03-08  3351  	[XFRMA_REPLAY_ESN_VAL]	= { .len = sizeof(struct xfrm_replay_state_esn) },
a947b0a93efa9a Nicolas Dichtel  2013-02-22  3352  	[XFRMA_SA_EXTRA_FLAGS]	= { .type = NLA_U32 },
d3623099d3509f Nicolas Dichtel  2014-02-14  3353  	[XFRMA_PROTO]		= { .type = NLA_U8 },
870a2df4ca0268 Nicolas Dichtel  2014-03-06  3354  	[XFRMA_ADDRESS_FILTER]	= { .len = sizeof(struct xfrm_address_filter) },
d77e38e612a017 Steffen Klassert 2017-04-14  3355  	[XFRMA_OFFLOAD_DEV]	= { .len = sizeof(struct xfrm_user_offload) },
9b42c1f179a614 Steffen Klassert 2018-06-12  3356  	[XFRMA_SET_MARK]	= { .type = NLA_U32 },
9b42c1f179a614 Steffen Klassert 2018-06-12  3357  	[XFRMA_SET_MARK_MASK]	= { .type = NLA_U32 },
7e6526404adedf Steffen Klassert 2018-06-12  3358  	[XFRMA_IF_ID]		= { .type = NLA_U32 },
5e2424708da720 Lin Ma           2023-07-23  3359  	[XFRMA_MTIMER_THRESH]   = { .type = NLA_U32 },
a4a87fa4e96c77 Antony Antony    2024-04-30  3360  	[XFRMA_SA_DIR]          = NLA_POLICY_RANGE(NLA_U8, XFRM_SA_DIR_IN, XFRM_SA_DIR_OUT),
f531d13bdfe3f4 Eyal Birger      2024-05-27  3361  	[XFRMA_NAT_KEEPALIVE_INTERVAL] = { .type = NLA_U32 },
1ddf9916ac0931 Steffen Klassert 2024-10-23  3362  	[XFRMA_SA_PCPU]		= { .type = NLA_U32 },
f69eb4f65c58f5 Christian Hopps  2024-11-14  3363  	[XFRMA_IPTFS_DROP_TIME]		= { .type = NLA_U32 },
f69eb4f65c58f5 Christian Hopps  2024-11-14  3364  	[XFRMA_IPTFS_REORDER_WINDOW]	= { .type = NLA_U16 },
f69eb4f65c58f5 Christian Hopps  2024-11-14  3365  	[XFRMA_IPTFS_DONT_FRAG]		= { .type = NLA_FLAG },
f69eb4f65c58f5 Christian Hopps  2024-11-14  3366  	[XFRMA_IPTFS_INIT_DELAY]	= { .type = NLA_U32 },
f69eb4f65c58f5 Christian Hopps  2024-11-14  3367  	[XFRMA_IPTFS_MAX_QSIZE]		= { .type = NLA_U32 },
f69eb4f65c58f5 Christian Hopps  2024-11-14  3368  	[XFRMA_IPTFS_PKT_SIZE]	= { .type = NLA_U32 },
cf5cb79f694606 Thomas Graf      2007-08-22  3369  };
5106f4a8acff48 Dmitry Safonov   2020-09-21  3370  EXPORT_SYMBOL_GPL(xfrma_policy);
cf5cb79f694606 Thomas Graf      2007-08-22  3371  

:::::: The code at line 3328 was first introduced by commit
:::::: a4a87fa4e96c7746e009de06a567688fd9af6013 xfrm: Add Direction to the SA in or out

:::::: TO: Antony Antony <antony.antony@secunet.com>
:::::: CC: Steffen Klassert <steffen.klassert@secunet.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
