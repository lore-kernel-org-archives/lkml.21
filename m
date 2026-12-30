Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798596044;
	b=RZq0d/jPZNCgrzBUi4OBLKhh2iOWwAtrhn8+9MsbFgS+SCuZg1gLefU1DH+i/ReFVtAE
	 BbgQ31wIH9cDeOMPbD9K0wOy/PpCSwJygCMQHBvTZLIv8HgGVTpUIWRaasyOnsIHNSYL4
	 +nzolK7/MasV0p4fLj1TisZwt3bEvZBz8eQFn6mT+L+vJXtloKfYa701GucNJgeD+OdD0
	 B3ve62k/6jS8BRUbndeTfeY2oH9ZC+5QOz+FOHJMYvj9Rg4WMkUfN+3RGNQqjIeMkKT4N
	 IDWHOINJLhZAipLsS9jgWFoYptLPPHwXrp47nrXNKxB8IXVXrMKLm0ju+2wJKT6ritw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798596044;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=mXlYDVVdmaWDuzLA41AKoe7dETLtCiLj/1HdRGjOtQo=;
	b=ZufMVO+Cpag1V4aVnFawJrYWl/2s7XE1XQMZvrtF2nrOlDcc3rbQVGzklB1Yd97KRmCU
	 AB3uFJfpEn0Le2IvPpAbGDB/okLZ0jrYktWWyMqtzAK1X/QcVzy1HS/RKtQhPRd7SR9sF
	 9mV5hb2DTp46Z9zyrCmkxO8v8uIPRa1oi6VTZytf6C4kUpnkM9p7RZnYb+wZp8Fgy9Y9B
	 6zEJ3Vsxyck4TINdSJxawghPLTM3Xo5Bm8LRARCe70Yti/0pVqaf6SrbaRU8Eg5m2SqN4
	 zI9juFDkxRvYMxgvzPIoysYRm1e8yD6RjAL1YEd6UuDeo49lAlwsp87/Xz5pejxS8jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KaVfJLYp;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC14A606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:00:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC14A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KaVfJLYp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798596043; x=1830132043;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=mXlYDVVdmaWDuzLA41AKoe7dETLtCiLj/1HdRGjOtQo=;
  b=KaVfJLYp6LV2L45uIP7pYsTBS+ezsZremBvEkuSgvhyvTLn0luyi13tK
   fqBbSSPYYLVBhkU8iMPBi4K9owgxpgdmOdycgoi4qinfAXzCfb/1jOkc2
   syf5x5MdsI8dw5NqbdcCGXvWd21FzDZICKU1RSwCtbJ5RHUIukenyrdw4
   LsCYjwOW0+ztmfZbTgQi+zCcJrawrtuexC3PjCTsRQO0kqwUQBx9fYfNo
   xYjUDPFg8Ax2kTxVfBmnXkKRa98DunlOaKpeYDl6yZqbyGzUELQet7kqV
   g5lyH4oRrH/IjmeSvfHrPa2FpciPvXTAOwaectMgOvIHmpze3cBKd67d5
   g==;
X-CSE-ConnectionGUID: 3Do9PB0kRzmSQgpvFnOInA==
X-CSE-MsgGUID: zJ1r7ky4RtKZfy+8OG5dkA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7471076"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7471076"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 18:00:42 -0800
X-CSE-ConnectionGUID: 1EgA0rZwQ9SiaAwedA1W4Q==
X-CSE-MsgGUID: ZwHH/90XS2SlMXboev/tzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="20624518"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 29 Dec 2026 18:00:41 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiizW-000000004TB-2qGg;
	Wed, 30 Dec 2026 02:00:38 +0000
Date: Wed, 30 Dec 2026 03:00:15 +0100
From: kernel test robot <lkp@intel.com>
To: "Piotr =?utf-8?Q?Pi=C3=B3rkowski"?= <piotr.piorkowski@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: drivers/gpu/drm/xe/xe_sriov_pf_provision.c:43:1-20:
 pf_provision_vfs() asserts xe_sriov_pf_master_mutex(xe) is held but lacks
 __must_hold(xe_sriov_pf_master_mutex(xe)) or
 __must_hold_shared(xe_sriov_pf_master_mutex(xe))
Message-ID: <20261230025807.E4F3IehQ-lkp@intel.com>
User-Agent: s-nail v14.9.25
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: 5fde66fb43d806709909d97382bc952d0136b544 drm/xe/pf: Provision VFs under mutex
date:   7 weeks ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20261230/20261230025807.E4F3IehQ-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 5fde66fb43d8 ("drm/xe/pf: Provision VFs under mutex")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230025807.E4F3IehQ-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/xe/xe_sriov_pf_provision.c:43:1-20: pf_provision_vfs() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:61:1-20: pf_unprovision_vfs() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:123:1-20: pf_reprovision_default() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:397:1-20: pf_bulk_apply_priority() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))

vim +43 drivers/gpu/drm/xe/xe_sriov_pf_provision.c

    35	
    36	static int pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs)
    37	{
    38		struct xe_gt *gt;
    39		unsigned int id;
    40		int result = 0;
    41		int err;
    42	
  > 43		lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
    44	
    45		for_each_gt(gt, xe, id) {
    46			err = xe_gt_sriov_pf_config_set_fair_sched_locked(gt, num_vfs);
    47			result = result ?: err;
    48			err = xe_gt_sriov_pf_config_set_fair_locked(gt, VFID(1), num_vfs);
    49			result = result ?: err;
    50		}
    51	
    52		return result;
    53	}
    54	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
