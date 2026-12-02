Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226154;
	b=DjhhUlQozYQfUK36epXzQDxkgN8K3yL5O9SVf+8l7F763yGhgjCRzOa+KcyFxc3gNN92
	 9tM3hFlexg6yb1qlKs8f7h9QsZPdJv2ux4utx1YIlEwxWT+jrzLPsDDU8Mah1+mPje0ng
	 oWFbmes8+6HlD6sBEJz4V56nphyNkgbv4Y+KOPkr0l2gMQeO2v+J9KI87bhTlrU8PoaMq
	 EgBJzVBjbWZUkTX/kZ27Wj5tdqDz14oAnFtTmBoXqmvMpuXmE0oG/C3SdcOTabAJvLaE9
	 YYBcjw6HFPF7C8RUUcTNnecJ2VIK5i5zcnSks9X97UViRnMxGmucJ+mQ3jpxvwWdkaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226154;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=6SeZIYjFs47YWb0fKb+CAdjP+L6nFlbMAmhssCczkOM=;
	b=Ph3dg7ZA+RrdlzoReQoJNMB3GwiPLAuw8T68fDlO+Xs/bKXtwxNwOeAb2r/5G2oczCKP
	 UZvobL2GJi/QtT3k4WqL0Zpvhji9RjKDoieBJFJC17/pFUMCY/rOgZ/DJ1tmFVf/Uj9UC
	 y3BHhZ5a0WyoTyqB33VPM4fE3ziYqpScqTbTo2nse9nv4l0zUN5OtfO5pVN2agAD7K8kU
	 yP6WgCfXJBhaBHA1ZmBalERxYDX3sL42U0pc1udFd2GUTrMsMt5V3Df8/mAgoNiSeRoL/
	 1n5ivLzML36fdN5uyJeeyfVCsA0/a1L9KMh4PdDvW57GP5TXaNZtlRvT/uGqAbczePg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mbxnSPSn;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7731D606A333
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7731D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mbxnSPSn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796226154; x=1827762154;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=6SeZIYjFs47YWb0fKb+CAdjP+L6nFlbMAmhssCczkOM=;
  b=mbxnSPSnKdVdvy5q5aEwJeJbCoBCUeLHzBZKoh7UzQP/vizSPfPrcy1z
   MPixImXnojU6rSC28hM6NuFvOquI2wdgcxhWpX6ubGaX/3wlJ7sEQRNEn
   s2m10hh42HF2gMKj6+MwBydlADsBVHoxkw3KJVpP265vz03jzMO42bKfa
   pFoUUknGpiubCBa+L2FsfCk5bXSSHHXznzQPSaMvB1k25KFCUT99vTRR9
   G5zphARcW0Odo8m1DfsLjbgtKDN1bcWczzK+dy1yh+GzAjMaWTM4MLq8B
   4kFUqrAtjZf07PVyDZoB/oZwj8vmQ0HFcz274dEkbKKeJS3wv4hguKo6g
   Q==;
X-CSE-ConnectionGUID: SrxJLetKQMOxBzGdfIUNQw==
X-CSE-MsgGUID: ejiH0kL2SnKaLbzBa84Feg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5052432"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5052432"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 07:42:33 -0800
X-CSE-ConnectionGUID: Nri5EI0nQ4y8hpQPcfLpuQ==
X-CSE-MsgGUID: lyHCYvEAQsGgKumvab/ibA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13530923"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa002.jf.intel.com with ESMTP; 02 Dec 2026 07:42:29 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYmTS-00000001fWP-15lV;
	Wed, 02 Dec 2026 15:42:26 +0000
Date: Wed, 2 Dec 2026 23:41:34 +0800
From: kernel test robot <lkp@intel.com>
To: Matthew Brost <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: oe-kbuild-all@lists.linux.dev, Carlos Santa <carlos.santa@intel.com>,
	Ryan Neph <ryanneph@google.com>,
	Natalie Vock <nat@pixelcluster.dev>,
	Arun Pravin <arunpravin.paneerselvam@amd.com>,
	Matthew Auld <matthew.auld@intel.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	linux-kernel@vger.kernel.org,
	Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH v4 06/33] drm/ttm: Add fault injection for
 beneficial-order allocation failures
Message-ID: <20261202231218.VCwHKWRQ-lkp@intel.com>
References: <20261201234915.3305331-7-matthew.brost@intel.com>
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
In-Reply-To: <20261201234915.3305331-7-matthew.brost@intel.com>

Hi Matthew,

kernel test robot noticed the following build warnings:

[auto build test WARNING on drm-tip/drm-tip]
[also build test WARNING on next-20261130]
[cannot apply to drm-xe/drm-xe-next drm-misc/drm-misc-next daeinki-drm-exynos/exynos-drm-next drm/drm-next drm-i915/for-linux-next drm-i915/for-linux-next-fixes linus/master v7.4-rc5]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Matthew-Brost/drm-ttm-pool-Allow-backing-off-reclaim-at-the-beneficial-order/20261201-154843
base:   https://gitlab.freedesktop.org/drm/tip.git drm-tip
patch link:    https://lore.kernel.org/r/20261201234915.3305331-7-matthew.brost%40intel.com
patch subject: [PATCH v4 06/33] drm/ttm: Add fault injection for beneficial-order allocation failures
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261202/20261202231218.VCwHKWRQ-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202231218.VCwHKWRQ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202231218.VCwHKWRQ-lkp@intel.com/

All warnings (new ones prefixed by >>):

   Warning: drivers/gpu/drm/ttm/ttm_pool.c:832 struct member 'pool' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:832 struct member 'tt' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:832 struct member 'ctx' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:832 struct member 'alloc' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:832 struct member 'beneficial_order' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:832 struct member 'gfp_flags' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:832 struct member 'order' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:832 struct member 'page_caching' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:832 struct member 'allow_pools' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:832 struct member 'fail_beneficial' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:832 struct member 'p' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:832 struct member 'pool' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:832 struct member 'tt' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:832 struct member 'ctx' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:832 struct member 'alloc' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:832 struct member 'beneficial_order' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:832 struct member 'gfp_flags' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:832 struct member 'order' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:832 struct member 'page_caching' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:832 struct member 'allow_pools' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:832 struct member 'fail_beneficial' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:832 struct member 'p' not described in 'ttm_pool_alloc_iter'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
