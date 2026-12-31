Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798734738;
	b=u2UKrqPZqdhmrm0Rn3du6cv+efsb02HExx0JVrA3I0ZoduxJ0Mp8Ak/f/HdtuGWO3Wvt
	 gGYztuZmHlOYDsvH6xslJnpyMJaxbFL4ZRihqS17vt7YuEf2PmOx8qsJ2NStbTDfsJzgV
	 kHSsqWzlLe9myGeSnDwrJTiKu0aLvt6xLfxGH+p1/slxctx85fsn4AvtleJIDivXBRvRZ
	 pVRYFtGrqShv0DZwXeCCEAVL/ldoWau1emgn+wnYHm4goqNIweJgT20obHote5NMOCbXK
	 Nmxycq9pNLe4BuU3G2S8jayhpQrvZV9HnO7TOhxBEILHkh+MToBSuuqoLIPrb0kZUFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798734738;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:Cc:
	 Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=8C6EpS9SN/0+gsW4OMiYq7M0O9RwbWgtJGFovGZTiCs=;
	b=Rj6lIWhBn03EEGBoZbuDKLuK+4gwOz5umTF3lEQ0fj6+xBRrfOlZ9xFR6u4m20WUE3Re
	 aNWu4LakJvUvxOsispEFLtw+UI/AGwk53/D5fHnxWlxRwr4NaKznYYnSXTJQ0IpdYkApf
	 xn+gEdogggwK9tgvtL1HW4J+SMU4NF97cFfheVZvbmyIOVwqEIumBBVi0OOPdr7Hmvrxu
	 mcE+fyI8kkUybZbR2+zcnB7NHk1zfrQk/bHep6Jtoov+ILwoXoLvVK7ZXBCp+ihZiDrOd
	 NiNI4i9WNb2T7CQjCxTQ2NzwQaQAi0qC5rhStmXtwPY7PDmjzHx3LwpFhxULbtCVoPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ELKDYd6M;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F007606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F007606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ELKDYd6M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798734737; x=1830270737;
  h=date:from:cc:subject:message-id:mime-version;
  bh=8C6EpS9SN/0+gsW4OMiYq7M0O9RwbWgtJGFovGZTiCs=;
  b=ELKDYd6Mp5WFNQ5my6LD0f30gU2u/YP246KNL3j7AB9XqqGzGDkrqD4l
   8Sodh/GEL8B3fkrgNXiVRMBcjEpT+cFPDj0q6ohfxBvN/lu14MsUyC+jz
   z/eYD/FlNW3EJn0zEDabSRwnKxqcRxGBoaEbJu7k7Z8zFLg/Rw3QqEjYq
   g1endOsQ5dD8Y41Mc77gePz5575FIAp/3SvyDS/jMHe5V6NcBv9vRslXd
   9tjuv+qYRHSF/9Vj18CztvUO2oF9imU0wVDXEIPnpKL+Ac2RGXk3dyL2s
   ExmNE1KNINYZMN44WdgPIHspFeuTBR0+zctsLAzulI5Yy5Zcq2ThtqAiF
   g==;
X-CSE-ConnectionGUID: NxOGtnOoQ169sn4I1sEifw==
X-CSE-MsgGUID: 6GdkoN3MTBaS1uAXI/oVwg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7539295"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7539295"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 08:32:16 -0800
X-CSE-ConnectionGUID: i3WD8crGSl+sal6dgCOaZg==
X-CSE-MsgGUID: H3kA/SSFRnimZ3ogQb8Xqw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="22889256"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 31 Dec 2026 08:32:15 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjJ4W-000000000Vb-11PU;
	Thu, 31 Dec 2026 16:32:12 +0000
Date: Thu, 31 Dec 2026 17:31:27 +0100
From: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 "Piotr =?utf-8?Q?Pi=C3=B3rkowski"?= <piotr.piorkowski@intel.com>
Subject: drivers/gpu/drm/xe/xe_sriov_pf_provision.c:115:1-20:
 pf_reprovision_default() asserts xe_sriov_pf_master_mutex(xe) is held but
 lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or
 __must_hold_shared(xe_sriov_pf_master_mutex(xe))
Message-ID: <20261231172141.KoDfIVU6-lkp@intel.com>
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
commit: 0e7ec97519448489a01af4a87453e1e6671aba8f drm/xe/pf: Move locking to xe_sriov_pf_reprovision_default
date:   3 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20261231/20261231172141.KoDfIVU6-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 0e7ec9751944 ("drm/xe/pf: Move locking to xe_sriov_pf_reprovision_default")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231172141.KoDfIVU6-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/xe/xe_sriov_pf_provision.c:115:1-20: pf_reprovision_default() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))

vim +115 drivers/gpu/drm/xe/xe_sriov_pf_provision.c

   107	
   108	static int pf_reprovision_default(struct xe_device *xe)
   109	{
   110		struct xe_gt *gt;
   111		unsigned int id;
   112		int result = 0;
   113		int err;
   114	
 > 115		lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
   116	
   117		for_each_gt(gt, xe, id) {
   118			err = xe_gt_sriov_pf_policy_set_sched_if_idle_locked(gt, false);
   119			result = result ?: err;
   120			err = xe_gt_sriov_pf_config_set_exec_quantum_locked(gt, PFID, 0);
   121			result = result ?: err;
   122			err = xe_gt_sriov_pf_config_set_preempt_timeout_locked(gt, PFID, 0);
   123			result = result ?: err;
   124		}
   125	
   126		return result;
   127	}
   128	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
