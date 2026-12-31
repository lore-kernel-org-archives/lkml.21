Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742841;
	b=QKRilS7X344F7X1fXqCWYi9OeTtDDkQDZQXIJnpSlozn7HTsDFoBvJl3SU/kBMvrrpGo
	 CLrGyOlhgqKjNP8kklPbnjXh3GfG9yvfVNkeDq2kqi0tz/AjBu8Rsj7FVL/rcdhEMN1BN
	 w+grATeA15W5nFG+uTqqAexxr9wbltxVGk0MT6TF8zsFOONkDv8aTEPYblvQFTvxxlici
	 OZH2oiFdxCOdkKLBMyZORhMnpZj9OkIlkoqGn1NLCN5PE07kKyYiEVY8nXq5TdHA0yD4a
	 Ng2hhwp7Dsb924h2xrpQBLQjT3Cn+uZg41xhSkia438S7I81ZlOBrOb8yCkSp3tWRSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742841;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:Cc:
	 Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=8xDk4hP0p8xG+bfydGNQlOG4BuwXoHMCO0SIWaSKftY=;
	b=JxRjhaQvqWVkFCqH/D7Upl4QxHmV14bS33zpop5hDrj8tjQdhFOoOItL5XKloSq6reB+
	 ZmsmFuqVJ/uVGPvI05+5uJ55537wEoPn1rxPS9UAsAik9n33BaR9+Wb9k13aFCnZmadJ5
	 7lotzz3l1AcNnsbpfWLzdbf6hB2Cr7gfBXLnBRWVWsIcGhfzIE9+2Clfpszj1aZVi9vaW
	 mRFo7OhF43yuxHz94FeC0cULvNogtlCshT33ljrQ7ZycNDOUz27YCjgOefuKlmv+xtbaU
	 LAgPda02Dn5/sfm2BWB3LHTqlQNyfhokArciOpZ1lR+EjyLWwfE41pguodZ102Z+SFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jq+aE9QS;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7AA606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 18:47:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D7AA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jq+aE9QS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798742841; x=1830278841;
  h=date:from:cc:subject:message-id:mime-version;
  bh=8xDk4hP0p8xG+bfydGNQlOG4BuwXoHMCO0SIWaSKftY=;
  b=jq+aE9QSv5WypEMhJsDFwaJ7jypT39mIn916qLHn6Kp6jZ2e6EoDghcD
   4tuhOhUIFulsx4L3r3i0K97sFKFObEUKr4Lr4B4btuq1/GG4UgvaR97Tk
   2Dkk7kjdidTQbqQqQCylfIxDhzBe35pHhDbt948rPvgU1OeiAXJr4eqqg
   SUl0QMgKNF9JLG95Jhk5tJtdj9dUeZmNE3EdYN+Nq+d4mfZCjmfMxLXOB
   TupvrhpGXuj8KqIZrMzPkxy21qdu3/VsQgtPV33QYOlR6Fumw2MIXe2bL
   EzE1KQbGCoX+IowBakPIrGGztUqkCDZo8QDN/WN/apPmz7lDcJ6xUqbnd
   w==;
X-CSE-ConnectionGUID: 3HnjW5mmRxWMnJ/uFR12gQ==
X-CSE-MsgGUID: Qz7tFVsfSTiZh9gyWLGM0w==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7557030"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7557030"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 10:47:21 -0800
X-CSE-ConnectionGUID: MSRdSg6cSWimYdXp5+F6aw==
X-CSE-MsgGUID: VbJBAIohT+OyNDpPEMTebQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="17737856"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 31 Dec 2026 10:47:18 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjLBD-000000000YT-2bJZ;
	Thu, 31 Dec 2026 18:47:15 +0000
Date: Thu, 31 Dec 2026 19:46:42 +0100
From: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 "Piotr =?utf-8?Q?Pi=C3=B3rkowski"?= <piotr.piorkowski@intel.com>,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: drivers/gpu/drm/xe/xe_sriov_pf_provision.c:59:1-20:
 pf_unprovision_vfs() asserts xe_sriov_pf_master_mutex(xe) is held but lacks
 __must_hold(xe_sriov_pf_master_mutex(xe)) or
 __must_hold_shared(xe_sriov_pf_master_mutex(xe))
Message-ID: <20261231194354.zpGO3WT6-lkp@intel.com>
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
head:   98540d5e5c12be07ea1ea735db8e9f76a9eb5b51
commit: eb1980e4220b3a2c94d9bbf1ed5aefd4235cff72 drm/xe/pf: Change provisioning mode under mutex
date:   7 weeks ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20261231/20261231194354.zpGO3WT6-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: eb1980e4220b ("drm/xe/pf: Change provisioning mode under mutex")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231194354.zpGO3WT6-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/xe/xe_sriov_pf_provision.c:59:1-20: pf_unprovision_vfs() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:119:1-20: pf_reprovision_default() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:393:1-20: pf_bulk_apply_priority() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))

vim +59 drivers/gpu/drm/xe/xe_sriov_pf_provision.c

    52	
    53	static void pf_unprovision_vfs(struct xe_device *xe, unsigned int num_vfs)
    54	{
    55		struct xe_gt *gt;
    56		unsigned int id;
    57		unsigned int n;
    58	
  > 59		lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
    60	
    61		for_each_gt(gt, xe, id)
    62			for (n = 1; n <= num_vfs; n++)
    63				xe_gt_sriov_pf_config_release_locked(gt, n, true);
    64	}
    65	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
