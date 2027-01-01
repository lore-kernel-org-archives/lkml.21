Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798769016;
	b=Yfg1KHJxy20yvc8mze7Fh/Wr+WcDZRJHHSlpTYvP7kGm6vTNty7oFiM9ZYXOTZKjGIjB
	 8jgwFVBLGlULnOFffDSFOSxeQL+qP48bcmtZAKvPrxXS27bSuGaBckTX3NZ4fnWJK975u
	 zRm6PVqAPdzDbhaeatDundY70KFyrKE72hq+LqVqyv9bMdzhp7NXNDxvQSqODL272oZv+
	 bJH38Zfh+Hswlv1+KQi57MPCXHYVrKUer28LsCqHRGixRfiVdtG5oDSXAGcFQSpV2uSsB
	 qC8rL9i1cpoznYili06Ty+ikzQ9S9kg/wFqavLBhAbrE6M93/MN5S6hnKhw50TgvjYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798769016;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=GHEufr+AK7kv5rgQe0VC0XWlPlr2e5TQ8SYKicRu730=;
	b=SIj8rFQg1JQxh1i9hUiw1iuTNwr2iuCuCSAuBGji7pHMWMYBfMVJn63ACRE6wkOBcXUg
	 20lgsNH1sbROpRedNwFSdIQwLE7NcaKRJOd7jra2Km9j+8CXCdCZBxtSaA1nvHVj150Lg
	 wN0kbI+uEUzUgskOSoHK7i5ZEhmy5k1GTdZinovyadjsYsWZtv3a99EhOLmlVeEMJRpC+
	 mknh5Wcmv60eZqYCsUWChc/FWtI7Qfv2EDV7YTj3uVUKSpSqXlz1upOAb7JF9OxVScAcw
	 6lgC6itOxNE5uqjPWZFhqR9LDwLtaC4I2LF9AWsYyGJxKNxJoZxg3cUaqeYl4hsuk1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E4E5PMNQ;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D01606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 02:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D01606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E4E5PMNQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798769015; x=1830305015;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=GHEufr+AK7kv5rgQe0VC0XWlPlr2e5TQ8SYKicRu730=;
  b=E4E5PMNQLPIIsctN5cdggXKCwZ26/AtCQVC2KVKxU6rcRuFANp2uYKtn
   A0b+gFOnmRTAF1Vf4pYJ9tRe6n7LEM+hntZp/jPse26znEVX9eLvxboue
   FiJj3L4w3LOp69C+OWPsLbGRHIgl+Pa55IoHtL8GKVnKS5x+x3qXtbg0m
   SSDCtG+QMmsjESv+VP9TGKEn6591lfiHg6AFRH8CU96PKrm+BzWkZW74Q
   Rymm/q1vUxKLSSXJgY/phRzzGoH4uBolWai3SxlbDGjQCC6cpoBIrR2sk
   tZ9cLT7IReGrqdQQfDymVkppV078aM7IeeCr5BF+ML7hQmWNSKIY8b9WE
   Q==;
X-CSE-ConnectionGUID: ItfHYmaCTKCCeiNEBPxyfA==
X-CSE-MsgGUID: cQEuADbKT4q2nKrR8T29eg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7673803"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7673803"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 18:03:34 -0800
X-CSE-ConnectionGUID: vOZOvXR7QEu740p2X7qZ6Q==
X-CSE-MsgGUID: UKSJiIPbQgONyqqEYBK9jA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="20738657"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 31 Dec 2026 18:03:32 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjRzN-000000000lL-3fh8;
	Fri, 01 Jan 2027 02:03:29 +0000
Date: Fri, 01 Jan 2027 03:03:08 +0100
From: kernel test robot <lkp@intel.com>
To: "Piotr =?utf-8?Q?Pi=C3=B3rkowski"?= <piotr.piorkowski@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: drivers/gpu/drm/xe/xe_sriov_pf_provision.c:159:1-20:
 pf_reset_provisioning() asserts xe_sriov_pf_master_mutex(xe) is held but
 lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or
 __must_hold_shared(xe_sriov_pf_master_mutex(xe))
Message-ID: <20270101025904.KruL6akd-lkp@intel.com>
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
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 8b89a8e9b003fce11009009b1a3be677969a6f54 drm/xe/pf: Extract helper to reset VFs provisioning
date:   4 weeks ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20270101/20270101025904.KruL6akd-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 8b89a8e9b003 ("drm/xe/pf: Extract helper to reset VFs provisioning")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101025904.KruL6akd-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:43:1-20: pf_provision_vfs() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:61:1-20: pf_unprovision_vfs() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:123:1-20: pf_reprovision_default() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
>> drivers/gpu/drm/xe/xe_sriov_pf_provision.c:159:1-20: pf_reset_provisioning() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:173:1-20: pf_change_mode() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:417:1-20: pf_bulk_apply_priority() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))

vim +159 drivers/gpu/drm/xe/xe_sriov_pf_provision.c

   156	
   157	static int pf_reset_provisioning(struct xe_device *xe)
   158	{
 > 159		lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
   160	
   161		if (xe_sriov_pf_num_vfs(xe)) {
   162			xe_sriov_dbg(xe, "can't reset provisioning: VFs must be disabled!\n");
   163			return -EBUSY;
   164		}
   165		pf_unprovision_all_vfs(xe);
   166	
   167		/* custom PF EQ/PT/sched_if_idle would block fair VF scheduling */
   168		return pf_reprovision_default(xe);
   169	}
   170	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
