Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225685;
	b=sqBasnRPux4FQGfaeQu36xeQtgqKFZRWq3QXQJ8Mg9grnipirETIa8F+4ORwIylMyeNg
	 TywQxYUVoyWQFkQl4Cwtkqvc7DX2bBLUTE3jK2xPNSsOmbP1/PVlu3ElVNv9rAFLQAYup
	 tGp9ShZiXM9daEL6aCLNDnY94SE1Nsfk9VfYpkd9rP16P4f1ngzcv9CqiQphBL4xPoeSR
	 7UkrTpVcRMKmvY6L+Svfm8u11k5Iju32cZcgHHmoJxbq5k3r2dv+Q+DqMJ2XC1OlOTUfY
	 6irGQoaWZqPQh+PSz3yY63J8p0rTDzAZ2zH21PXGJ0ttHLUMxdWkMH7MOQUHMBDBxoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225685;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Sc4B+6m+SEOJJRT5wXYMwZF5Z3OXIZRwQKbEK+nbo+E=;
	b=ECT1hZEJcZkaTjNHEu75SWbDEGbxMsaSS4fujF2ebRYf0RIf9TNHTxb83WrV5GT9bYH/
	 AzVoVVIdCmp61Jx26PojFRkms9pDA3s88GUlEepnTu2ehW8HRNkQDWLhJoqanphUiTaRI
	 ry7hRP8K3wNKSBF5NyVhiz7actcpalLk5WrVvZEcMuq7nGWuq/HB2X/nVDue0m0KAKpmR
	 jR/pUaVXvtP7ngjZdGYY2bYZOjP3yRlVh1Zxslo6caLwGOYLXJfdASGtyT/BwkEKvCUXX
	 gICXL5oCpJzzGLJ9spdbCypsIjwo10NCPHh8//W4iqTv+AcZ6uZM0TvyT75AB5tgCXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YtTLeEVq;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC0FE606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC0FE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YtTLeEVq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796225684; x=1827761684;
  h=date:from:to:cc:subject:message-id;
  bh=Sc4B+6m+SEOJJRT5wXYMwZF5Z3OXIZRwQKbEK+nbo+E=;
  b=YtTLeEVqPP1u4u/GElpyNlTzE3SKMN64NRUngMM9LFRCoyZsRke9xig+
   0E39DbDWwk/Cs3RiXHTq9907wkPR3rV+B6hx1KQq7SCYb3P8Z+ncRlaCx
   RDWlosHnOU9sTIa/yMvcujl42SGOghVeZl2L4p8NA2qOiPrVE0mC2MF/c
   jDVZfaTQk0r0H7yaPBMMbOz5nhRYGTCjiKkPt681gZgS00Q0YPFC1HlZ7
   Xp26pGF4CWSQ3Ad9VePj6PtD1JHSLZiyJGiNlQ+KVjwo9ouT1kkeK3bCU
   ecxOG/KehhAG8I9bQ7Be7w5Q0h8IgMOmtN/m9S6jlnFcnh63w/Rgp79OM
   Q==;
X-CSE-ConnectionGUID: LAa/hfPKT/eSiNnHPJgaRg==
X-CSE-MsgGUID: mtxYylLuSBCOOwZUcDDPTA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5151158"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5151158"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 07:34:38 -0800
X-CSE-ConnectionGUID: GfRV2m0BRIq8iU5x6n+dbg==
X-CSE-MsgGUID: x2DQo5Z+R8WdLF6Ci5mx5Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="15518276"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 02 Dec 2026 07:34:11 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYmLR-0000000032y-2FAi;
	Wed, 02 Dec 2026 15:34:09 +0000
Date: Wed, 02 Dec 2026 16:33:47 +0100
From: kernel test robot <lkp@intel.com>
To: Amery Hung <ameryhung@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Alexei Starovoitov <ast@kernel.org>,
 Martin KaFai Lau <martin.lau@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>
Subject: net/ipv4/bpf_tcp_ops.c:88:29: sparse: warning: symbol
 'bpf_tcp_ops_get_retval_proto' was not declared. Should it be static?
Message-ID: <20261202163128.Tol6r9s7-lkp@intel.com>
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
head:   693c2e04e3f1d4c59af236e1211b7b8cb165a790
commit: 5ac77ae329400929f944437df6f5791467738409 bpf: tcp: Support selected sock_ops callbacks as struct_ops
date:   2 months ago
config: x86_64-randconfig-2300-20261130 (https://download.01.org/0day-ci/archive/20261202/20261202163128.Tol6r9s7-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202163128.Tol6r9s7-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 5ac77ae32940 ("bpf: tcp: Support selected sock_ops callbacks as struct_ops")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202163128.Tol6r9s7-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> net/ipv4/bpf_tcp_ops.c:88:29: sparse: warning: symbol 'bpf_tcp_ops_get_retval_proto' was not declared. Should it be static?

vim +/bpf_tcp_ops_get_retval_proto +88 net/ipv4/bpf_tcp_ops.c

    87	
  > 88	const struct bpf_func_proto bpf_tcp_ops_get_retval_proto = {
    89		.func		= bpf_tcp_ops_get_retval,
    90		.gpl_only	= false,
    91		.ret_type	= RET_INTEGER,
    92	};
    93	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
