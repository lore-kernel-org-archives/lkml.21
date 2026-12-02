Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241660;
	b=tF5P0OBEvc1TgUoPYHcMRHP5eqBY6y+Y4jnbg1RS7tRjfXdmP/LeNz4JKV0PGfjPiGGF
	 9/RsGNDjYsd9vj/st/lHcC/LdvaJS2xU4LDlUhP+p4xkgT02o8RK921NRttrhznc4PYNt
	 2iIRj0byiGpiDqzKWJodeQyIOxRJjtG8HlRcXnD0wlJ41vvEWbpt98vK3i8EB6Vj97uKL
	 8SuR6MA5sT3bO/94bg8+jiQUMg2MaN+m7MEBs1DE+7++CK6YP8VqHjz0s4tG+AZ0aG/pl
	 1bwQcGBs9HsITQv1sVYTtDJ8UO+vRGj1/vfE0EQylIm9ELEh+4GwHFt4V7OMfhbvkpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241660;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=WDUEmNVPLuSuKqQCgTH0hwxn87jRyocGET5lyzVsM8k=;
	b=exmfhJDSc/2h9+z0gGDJMdITa7eOxxufhfOsTKFCV0sOK6QjiswXeP7o3V4NKUqP8g8m
	 M/vCtgmmWtACrFD6p5IietC+cCdaVK0WFcGZ4snKcL4/A5oKe3UctNq3B0FRH2CVnqvfn
	 4fBsrvzT+X3NXugwcK0sm9hs88ovdbTXaMcFq6T54icszJSi/uGWlcli5sKZavAePjgwN
	 qPMi/sWdJy+PEWk/dwSCylSg25e7+8KiLLeiQ/fhGJ8y16LZlpQeSvocsI+39kSbZ73G6
	 LhL4G9IjTpkp1f01w4S3ICqTOtpqwdpzA2TK/LZo100Knp0qIvATwXTd7WYrYLcC3cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OCJn80LL;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B82606A33E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17B82606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OCJn80LL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796241660; x=1827777660;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=WDUEmNVPLuSuKqQCgTH0hwxn87jRyocGET5lyzVsM8k=;
  b=OCJn80LLkZY4BBdteMvZrWyH0QxUOLJP1sGjSH89A7kHWcyqR7MTUiXX
   2Mbgq65JOJpMZnu+2gTWJN+OtmDYeEsa55Q1mFHs8nyaTpDkdVWu46NR/
   Zoh0lOUnXgdLZDAhTSnYs/gu7feIjJ4XMkLEI0jjritiRae/VsaVo3SPl
   0f9CXtjtBZWVErLGz6dY52Hn38zDZDeaTokD1MAmtNLyfphJ46vi8DtCG
   F5fx9dweAORhNtAV5rD/UbCfV4GHcZGniHdI/83UI54NqGzyOW22sTzAo
   U7OAlFWcFByvSR6DAc3IxQGP8v5dD/JJldm4zvibGa7M6wD8tfqnCCSg5
   w==;
X-CSE-ConnectionGUID: Q9KCP1MaSmOQ33BQF0O10Q==
X-CSE-MsgGUID: Wgdx85LbQLujq+UWsnlP0A==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5180655"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5180655"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 12:00:59 -0800
X-CSE-ConnectionGUID: HKmOdh0FTpu+zBe4K8ScPg==
X-CSE-MsgGUID: zDI0DVSUSsWIraeVdb8e8w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13837757"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa002.fm.intel.com with ESMTP; 02 Dec 2026 12:00:55 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYqVY-00000001g7z-2DMR;
	Wed, 02 Dec 2026 20:00:52 +0000
Date: Thu, 3 Dec 2026 04:00:21 +0800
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
Subject: Re: [PATCH v4 07/33] drm/ttm: Harvest beneficial-order pages on
 defragmentation moves
Message-ID: <20261203033221.biLEDuuM-lkp@intel.com>
References: <20261201234915.3305331-8-matthew.brost@intel.com>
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
In-Reply-To: <20261201234915.3305331-8-matthew.brost@intel.com>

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
patch link:    https://lore.kernel.org/r/20261201234915.3305331-8-matthew.brost%40intel.com
patch subject: [PATCH v4 07/33] drm/ttm: Harvest beneficial-order pages on defragmentation moves
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261203/20261203033221.biLEDuuM-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203033221.biLEDuuM-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203033221.biLEDuuM-lkp@intel.com/

All warnings (new ones prefixed by >>):

   Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'pool' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'tt' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'ctx' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'alloc' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'defrag_old_tt' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'beneficial_order' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'gfp_flags' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'order' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'page_caching' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'allow_pools' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'fail_beneficial' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'alloc_count' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'old_cursor' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'p' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'pool' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'tt' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'ctx' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'alloc' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'defrag_old_tt' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'beneficial_order' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'gfp_flags' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'order' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'page_caching' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'allow_pools' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'fail_beneficial' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'alloc_count' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'old_cursor' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:978 struct member 'p' not described in 'ttm_pool_alloc_iter'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
