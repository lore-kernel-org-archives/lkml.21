Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796188739;
	b=OpFEQvpl8/luiW/uAiiQmrDvUQIbA6mqFxKgaz47QtrUh+T/P1UHrmTrXEkNWb0esPUC
	 JCIyYE5b1ywQ379M48J5l88kopdlmKvd5rvB+M4V2kuVjYINOG1KSUaqkQpwqahWXewZC
	 URV1hg2XE+o0B8KnCafaPIZ/LEE5Ep9iUi+eqOPKN39rWqO+kweUKcd/Ot1WKapcwxfNX
	 fSBA5ugVVN/oEgxzb5MTYduuiWc0isMc8wBMf1wsVbuhYYXDyOMFOfHjS9h7NNfzTV7Co
	 VNpCUtIJM4F/ge/rtiXA3t7vP203UG6pPPUZlvRlakyrC1ec3Cg/6mV8/gHAGPrOa7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796188739;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=O83upfrSgL29LGTm2PsM+HtJe6fSw7M6fRrFt6WuQUM=;
	b=KjhbOStDx4VeDTQHFBG0rReKYdS93S3mvsTs2hEiaM102ZE+PgDlXTf9jDyQpR3LzGCH
	 06A7WaTszbmiCqEI99599k5ICqWOHLpFBwZ4awS8zlZUiqUj3Q2tfiV8Dwt4F+FfwVIta
	 i1GuUymrYzcX/EqBqxlOLhrs3gIF0GTERXsCspjFq8T1Vw/aQNgPwHxcdI7IdEcm+aruy
	 Fks6/fradf74UzoGOkivFP3sOHKRdR4M/FETaL+qiW4q2mSV69ApTPIKGw5XM6rrJLqkb
	 DZhjVaFysCLTMWAcIwXkvchdf36D/iBUclr9QpRZ1oxG1nFXBvf/3dAddzzRqaCCbaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g1zgEhXA;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F9F606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45F9F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g1zgEhXA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796188739; x=1827724739;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=O83upfrSgL29LGTm2PsM+HtJe6fSw7M6fRrFt6WuQUM=;
  b=g1zgEhXAatMEot6pTWnUUcmnGfaT8r0c9/0XtcBwmI2QJjOJxhYEnCWY
   SAKpS+eRrw82bi5VEKJcB2Ft5fU0gexJbABSjAQuvyoAj5ZSwBjjUy8Ng
   nldihVTsie9nnM97zh4rOCVQpXEzSvly5wgZ8QBkqO5i25+Ka5KF9Pa5T
   GSXA9TzT001RuidJ6wsj4vKEgZWEoBVg1hF1YTbRkyNlgPbBGcWZlFl10
   dViEmxwQy7gFIHGd3BLfqiM5yYsjwV357slG4pttzLBbmBlXv+hCq58JI
   HuQwufHRkqvFbrOJKksWQF4AgTh/AFmj0tRLTiXEbewECjUx5UVnHOdqZ
   A==;
X-CSE-ConnectionGUID: tTpZLjmpSHuXi5dnJkUd5A==
X-CSE-MsgGUID: l13WiwP8QKejOz+leJfiew==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5195377"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5195377"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 21:18:58 -0800
X-CSE-ConnectionGUID: oIHhJjbiSeyK7D7BJpzrEw==
X-CSE-MsgGUID: nsJlziUzTMS+9VZ29o2Dmw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13253259"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa005.jf.intel.com with ESMTP; 01 Dec 2026 21:18:55 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYcjz-00000001ecH-09sh;
	Wed, 02 Dec 2026 05:18:51 +0000
Date: Wed, 2 Dec 2026 13:17:54 +0800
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
Subject: Re: [PATCH v4 04/33] drm/ttm: Introduce ttm_pool_alloc_iter for
 __ttm_pool_alloc()
Message-ID: <20261202123921.h04h8tRp-lkp@intel.com>
References: <20261201234915.3305331-5-matthew.brost@intel.com>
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
In-Reply-To: <20261201234915.3305331-5-matthew.brost@intel.com>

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
patch link:    https://lore.kernel.org/r/20261201234915.3305331-5-matthew.brost%40intel.com
patch subject: [PATCH v4 04/33] drm/ttm: Introduce ttm_pool_alloc_iter for __ttm_pool_alloc()
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261202/20261202123921.h04h8tRp-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202123921.h04h8tRp-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202123921.h04h8tRp-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:830 struct member 'pool' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:830 struct member 'tt' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:830 struct member 'ctx' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:830 struct member 'alloc' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:830 struct member 'beneficial_order' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:830 struct member 'gfp_flags' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:830 struct member 'order' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:830 struct member 'page_caching' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:830 struct member 'allow_pools' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:830 struct member 'p' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:830 struct member 'pool' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:830 struct member 'tt' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:830 struct member 'ctx' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:830 struct member 'alloc' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:830 struct member 'beneficial_order' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:830 struct member 'gfp_flags' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:830 struct member 'order' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:830 struct member 'page_caching' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:830 struct member 'allow_pools' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:830 struct member 'p' not described in 'ttm_pool_alloc_iter'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
