Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619273;
	b=MBjkH0M6TQccLkX4TbxbPX9a8TSGe8IxsP/7R2Qfq8Qe9hf6NA4k3uw7aDrJYZYUwdhc
	 bYCl+TFR3RR4v2ep1McOcjC+gdp/G/isdFuOGMW5IGoxm/0ybhlERhttrUbOe5ldRN53U
	 blwpwi6GfP9PxL8wI4Ddtc/xwFhlLrB14E3kOOOTt2Uo8ZFur5rfliIjae5xrrbpNN7iZ
	 euRQPqEbLDeayRPQkwg+5xZsjHiPycGGtdmFf3pYpDRiSy58fPDn1goAkEr8nBhf2+4ic
	 S1ZhmLU5b7P0ejhOmAcvGImFHvioAvvWk0gXs/gXMyYkQDuLlMhCsJtDh7PSJzr+kIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619273;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=EmqlJAqB/iXY01s555oHy2CZGupO4W0wccYa80Q0iWo=;
	b=JZNm6VhtdOoSloSFrlzegt03utMhzwHnHsLejUNxxmmFPOQJ2vyfxK+u9RaWUX0Z10pr
	 AusVdVQl7nZmUS3r+Zin3v1FEcmJ+Vib94sK4RjyWLJHcumvlRYHAqIyWzoGlFakTzzf1
	 yPVLpP7E8u8/ZkEUZWLvaKIpuJ6sDWE7RXSonF6CtpbWVqPA02jb03wkIwZAHB1pY9r1i
	 S2BrahgTi66i+lPD3Mb7+lT5+zG+uWi9YtqBnVp+gEMJGufQSOaBb6cXJsmXDWS8/QO5E
	 6hpf0kApKvzxQtIw1/9ksdrW934fhqHDgZHhxs1zEhoEorf7FrU2+OrBtvQmYUZJ0wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JgOyJwOX;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47269606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:27:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47269606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JgOyJwOX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798619272; x=1830155272;
  h=date:from:to:cc:subject:message-id;
  bh=EmqlJAqB/iXY01s555oHy2CZGupO4W0wccYa80Q0iWo=;
  b=JgOyJwOXRLPug7l/XrKnIWPTUttUAAEjbpmFQZINgpWqugAgVgW265EJ
   1E8yE+Dt91d0FQLoll3SrPvOUThRAd0eLhuI1eA2WFMXs6FODi99fgRqI
   u+K+ISbEm/zsSfuEvot8Rro9KaXJIDZdRvc/Y8BIqUvfOjSzF2T1MeLDj
   rfYSHQRDyRsU9st4sTukCcpKWB49NPaaJpVLua1cDn6E0p4VuQ0iItEzW
   M2ZLKx5YDXnpGOj+Cevwq2KqmNNjxOLs93E2iHjKrHbVYvz+6tNaWw/Lf
   NwE0YRxYp5+fG/0ZwYvfSWX1XILNZKHGxsu9xbq9JuUStcVSZmVwSdRGy
   g==;
X-CSE-ConnectionGUID: kz06jvr2RbuLaGvxyP2cSw==
X-CSE-MsgGUID: fbbphQggTE6c3IZArfQEcA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7531214"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7531214"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 00:27:51 -0800
X-CSE-ConnectionGUID: YZ8m8jZGSuaAc7v6eHT2Ag==
X-CSE-MsgGUID: vSu6VqGoQsmYF9DQpBjVJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="20625618"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 30 Dec 2026 00:27:50 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xip2C-000000004Yb-0YZh;
	Wed, 30 Dec 2026 08:27:48 +0000
Date: Wed, 30 Dec 2026 09:27:41 +0100
From: kernel test robot <lkp@intel.com>
To: Matthew Brost <matthew.brost@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Stuart Summers <stuart.summers@intel.com>
Subject: drivers/gpu/drm/xe/xe_guc_tlb_inval.c:195:1-20:
 send_tlb_inval_asid_ppgtt() asserts &tlb_inval->seqno_lock is held but lacks
 __must_hold(&tlb_inval->seqno_lock) or
 __must_hold_shared(&tlb_inval->seqno_lock)
Message-ID: <20261230092058.Ur9V6PVy-lkp@intel.com>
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
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: 2d93d5d53024257e686b3aa839e148cde776e35e drm/xe: Add send_tlb_inval_ppgtt helper
date:   12 months ago
config: parisc-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261230/20261230092058.Ur9V6PVy-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 2d93d5d53024 ("drm/xe: Add send_tlb_inval_ppgtt helper")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230092058.Ur9V6PVy-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/xe/xe_guc_tlb_inval.c:195:1-20: send_tlb_inval_asid_ppgtt() asserts &tlb_inval->seqno_lock is held but lacks __must_hold(&tlb_inval->seqno_lock) or __must_hold_shared(&tlb_inval->seqno_lock)

vim +195 drivers/gpu/drm/xe/xe_guc_tlb_inval.c

   188	
   189	static int send_tlb_inval_asid_ppgtt(struct xe_tlb_inval *tlb_inval, u32 seqno,
   190					     u64 start, u64 end, u32 asid,
   191					     struct drm_suballoc *prl_sa)
   192	{
   193		struct xe_guc *guc = tlb_inval->private;
   194	
 > 195		lockdep_assert_held(&tlb_inval->seqno_lock);
   196	
   197		if (guc_to_xe(guc)->info.force_execlist)
   198			return -ECANCELED;
   199	
   200		return send_tlb_inval_ppgtt(guc, seqno, start, end, asid,
   201					    XE_GUC_TLB_INVAL_PAGE_SELECTIVE, prl_sa);
   202	}
   203	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
