Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323015;
	b=ieTHXKwes2qgM5OfCC9leZQo1I5SA5a1H/sdiaTqSo5GcJ+fG6SZi3wSgHRY9SMxdkc3
	 X57ZNEel/Tf4+JuHwbhLCgd7gaWR+Xy6MPxStP/pQGxdHTc5vNqQA7hMWOgJmXTc5v3r2
	 HmSAA1SiY/5/YkvxuOolpnFnxCaCZEm9o9qa4gncdU055RPIDXDz5jjXHw3v/Oig0uWnv
	 Yap5DqDc2zONbvJy4UU90181oZzSyjoE+terEpWcEq2Vwo9+lZv7ItJWTE4uSUQO2mUY5
	 /g1cDlejVUtr2ue5z/lCiRyCMfTWRBDbxuBcs1pa3EM9d6cDELt/pI4Yljlk7D4rktg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323015;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=PKpu/15W1mW5KHTT8617woUoEsX1A8RsQLw5vf2hsN8=;
	b=Ei6nRLsOdii9P9Pp0o/HxhZsrSehbvViPBTU48kw4dwVkbK9rl7Muk6Z+i7YeNfZnjeN
	 aj1TNWVOYYbv1KnwtEj5Brle+PDx5TxqbewNQb7qgXGqz+4vt755sGeHh1ev+0hP00zdG
	 NMLuKxqC3ele5J9kepTCXoagRys22N+JVppqOuC/K5ejE0tz56FVdwmT+9jgQDbCjVh+G
	 zcmYgMc696TJ5ft20/DHzIYdsQPeDJhMTDMFQCD4rg0x9mH0/h+YQLEi5btcC6dbQt2Bg
	 xvIX0UtQ7J+XFuK/56RlSUhM6S+e7YWN6nGrZOj1e9okBnjtbsMaL3IsB9Z5N1rqYfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yt53E0Fs;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7858A606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7858A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yt53E0Fs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796323015; x=1827859015;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=PKpu/15W1mW5KHTT8617woUoEsX1A8RsQLw5vf2hsN8=;
  b=Yt53E0FsWTYrBM+IXqejxGVeZzoAWC6qxS95EVxBIN9tSdBKPZ/ZwPUx
   AZKrqNdoSoDm9FeAMhgTeXm5/PsGMM5S0NzZAWBgkhLFsUzIAHFY9QPZz
   fCWkrvuUx8Zf0CFhbaEmuEaAMVgfbCJSuLm3bzqSKmhA2edEZunGd35Xb
   aB7dtIhasWJhIiHt72iHgsnQ1SjzUM8sKzxRyfOBQh+BmK3Fa29G1c8HR
   hPr8lHyvJEmgii3xUxiX/iPvBNfd6dsW8JZhkmJdzH1h8l5wKD8/mKm+K
   aaJVIZgPWvFNGpd8ei3yUl63lD+de3FMR/hTGUlDAX7GIlpIExw13wJrL
   w==;
X-CSE-ConnectionGUID: 0s5lAXepSASI+/FOwqVv9A==
X-CSE-MsgGUID: qyc/IxG/TYS2XguvH5dL3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5214940"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5214940"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 10:36:54 -0800
X-CSE-ConnectionGUID: z5RDHmaqQq6GbVvBDuRexw==
X-CSE-MsgGUID: U3NtC08jS42cfR7zzVGmyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15641597"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 03 Dec 2026 10:36:51 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZBfl-00000001iQ5-0q5A;
	Thu, 03 Dec 2026 18:36:49 +0000
Date: Fri, 04 Dec 2026 02:36:15 +0800
From: kernel test robot <lkp@intel.com>
To: Ivan Lipski <ivan.lipski@amd.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Alex Deucher <alexander.deucher@amd.com>, Jerry Zuo <jerry.zuo@amd.com>,
 Roman Li <roman.li@amd.com>
Subject: 
 =?us-ascii?Q?drivers/gpu/drm/amd/amdgpu/../display/amdgpu=5Fdm/tests/amdg?=
 =?us-ascii?Q?pu=5Fdm=5Ffreesync=5Ftest.c:826:1:?= warning: the frame size
 of 1288 bytes is larger than 1280 bytes
Message-ID: <20261204022808.dUPje71f-lkp@intel.com>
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
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 123e9515f7e05c694d8abc6f786aecd457aab2f3 drm/amd/display: Send HDMI VRR metadata in VTEM info packet slot
date:   8 weeks ago
config: arm-allyesconfig (https://download.01.org/0day-ci/archive/20261204/20261204022808.dUPje71f-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204022808.dUPje71f-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 123e9515f7e0 ("drm/amd/display: Send HDMI VRR metadata in VTEM info packet slot")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204022808.dUPje71f-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_freesync_test.c: In function 'dm_test_handle_vrr_transition_round_trip':
>> drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_freesync_test.c:826:1: warning: the frame size of 1288 bytes is larger than 1280 bytes [-Wframe-larger-than=]
     826 | }
         | ^


vim +826 drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/tests/amdgpu_dm_freesync_test.c

7f50f13108a4de6 Alex Hung 2026-07-29  783  
7f50f13108a4de6 Alex Hung 2026-07-29  784  /**
7f50f13108a4de6 Alex Hung 2026-07-29  785   * dm_test_handle_vrr_transition_round_trip - Test VRR on and off transitions
7f50f13108a4de6 Alex Hung 2026-07-29  786   * @test: The KUnit test context
7f50f13108a4de6 Alex Hung 2026-07-29  787   */
7f50f13108a4de6 Alex Hung 2026-07-29  788  static void dm_test_handle_vrr_transition_round_trip(struct kunit *test)
7f50f13108a4de6 Alex Hung 2026-07-29  789  {
7f50f13108a4de6 Alex Hung 2026-07-29  790  	struct amdgpu_device *adev = dm_kunit_alloc_adev(test);
7f50f13108a4de6 Alex Hung 2026-07-29  791  	struct dc_link *link = dm_kunit_alloc_link(test);
7f50f13108a4de6 Alex Hung 2026-07-29  792  	struct dc_stream_state *stream = dm_kunit_alloc_stream(test, link);
7f50f13108a4de6 Alex Hung 2026-07-29  793  	struct drm_vblank_crtc *vblank;
7f50f13108a4de6 Alex Hung 2026-07-29  794  	struct amdgpu_crtc *acrtc;
7f50f13108a4de6 Alex Hung 2026-07-29  795  	struct dm_crtc_state old_state = { 0 };
7f50f13108a4de6 Alex Hung 2026-07-29  796  	struct dm_crtc_state new_state = { 0 };
7f50f13108a4de6 Alex Hung 2026-07-29  797  
7f50f13108a4de6 Alex Hung 2026-07-29  798  	KUNIT_ASSERT_EQ(test, drm_vblank_init(&adev->ddev, 1), 0);
7f50f13108a4de6 Alex Hung 2026-07-29  799  	acrtc = kunit_kzalloc(test, sizeof(*acrtc), GFP_KERNEL);
7f50f13108a4de6 Alex Hung 2026-07-29  800  	KUNIT_ASSERT_NOT_NULL(test, acrtc);
7f50f13108a4de6 Alex Hung 2026-07-29  801  	acrtc->base.dev = &adev->ddev;
20f1647b4c3af9a Alex Hung 2026-09-10  802  	acrtc->base.funcs = &dm_test_freesync_crtc_funcs;
20f1647b4c3af9a Alex Hung 2026-09-10  803  	INIT_LIST_HEAD(&acrtc->base.head);
20f1647b4c3af9a Alex Hung 2026-09-10  804  	list_add_tail(&acrtc->base.head, &adev->ddev.mode_config.crtc_list);
20f1647b4c3af9a Alex Hung 2026-09-10  805  	KUNIT_ASSERT_EQ(test,
20f1647b4c3af9a Alex Hung 2026-09-10  806  			kunit_add_action_or_reset(test, dm_test_freesync_crtc_cleanup, acrtc), 0);
7f50f13108a4de6 Alex Hung 2026-07-29  807  	acrtc->otg_inst = -1;
7f50f13108a4de6 Alex Hung 2026-07-29  808  	vblank = drm_crtc_vblank_crtc(&acrtc->base);
7f50f13108a4de6 Alex Hung 2026-07-29  809  	adev->ddev.vblank[0].enabled = true;
7f50f13108a4de6 Alex Hung 2026-07-29  810  	adev->dm.adev = adev;
7f50f13108a4de6 Alex Hung 2026-07-29  811  	adev->dm.dc = kunit_kzalloc(test, sizeof(*adev->dm.dc), GFP_KERNEL);
7f50f13108a4de6 Alex Hung 2026-07-29  812  	KUNIT_ASSERT_NOT_NULL(test, adev->dm.dc);
7f50f13108a4de6 Alex Hung 2026-07-29  813  	mutex_init(&adev->dm.dc_lock);
7f50f13108a4de6 Alex Hung 2026-07-29  814  
7f50f13108a4de6 Alex Hung 2026-07-29  815  	old_state.base.crtc = &acrtc->base;
7f50f13108a4de6 Alex Hung 2026-07-29  816  	old_state.stream = stream;
7f50f13108a4de6 Alex Hung 2026-07-29  817  	new_state.base.crtc = &acrtc->base;
7f50f13108a4de6 Alex Hung 2026-07-29  818  	new_state.stream = stream;
7f50f13108a4de6 Alex Hung 2026-07-29  819  	new_state.freesync_config.state = VRR_STATE_ACTIVE_VARIABLE;
7f50f13108a4de6 Alex Hung 2026-07-29  820  
7f50f13108a4de6 Alex Hung 2026-07-29  821  	amdgpu_dm_handle_vrr_transition(&adev->dm, &old_state, &new_state);
7f50f13108a4de6 Alex Hung 2026-07-29  822  	KUNIT_EXPECT_EQ(test, atomic_read(&vblank->refcount), 1);
7f50f13108a4de6 Alex Hung 2026-07-29  823  
7f50f13108a4de6 Alex Hung 2026-07-29  824  	amdgpu_dm_handle_vrr_transition(&adev->dm, &new_state, &old_state);
7f50f13108a4de6 Alex Hung 2026-07-29  825  	KUNIT_EXPECT_EQ(test, atomic_read(&vblank->refcount), 0);
7f50f13108a4de6 Alex Hung 2026-07-29 @826  }
7f50f13108a4de6 Alex Hung 2026-07-29  827  

:::::: The code at line 826 was first introduced by commit
:::::: 7f50f13108a4de6ea69b6b45910ca9e5d455865b drm/amd/display: test VRR transitions

:::::: TO: Alex Hung <alex.hung@amd.com>
:::::: CC: Alex Deucher <alexander.deucher@amd.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
