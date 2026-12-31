Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750403;
	b=NKyiXlwrDlkr0iIBcKyxxlCEv3yXv65O5v7DZaGxUMVAeP1SJYW0bentnWrJ7O+nwG9V
	 jVvmr8zD3/JaeNld2BcZeBBpAP1Q+Gv4ELMCBkgm9fC+BOITiyuLRz1sW3NGIJoidTwiV
	 edu7Cwu7KiQbN+lp9A+DCCDX1Hy17xxVS2gjjRI6TA9u5oFbo8fm6rfg5214nqiDYVWgs
	 gCSJ0rhA1CXE+Us/eBqC7DrM4zKFnIMbjgylR8NXWuUMSyYONaHNtDPwP+OFNHkuHQqId
	 zP2q5GEi0KGgySVvSmqpmFiHHRuCsnCUFVineMvHF8+IC2jEZ2v9XOOaK46EaWaoyYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750403;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=iApRWtKQVshmwTXT6GrA8XiIXP74supkirWOnalzoQA=;
	b=sKe10GtkKxELwdwAog51bhaEVWK3FtrsbzV6UzbcKCwd9pHhDJpmKiozO25lq/JR6FDP
	 g3yT8XxYmqDeUxGv757i0lQMtWmj3p5lfnqfSr8ANnJ1EaKsH5w2uvUE/SaozfasSfeVT
	 zO5Xix7XQnwfw/zsactWf+oIwS+FNZS/EC6o1+hfKtgcPTZ9cwXMoEYKPWyb4u/TqYNuS
	 e9n7wr9Jjkog97SZCQth2qfRhYQeKRX4fksBsfOQy3o3zshtt2N1p2RRQ1hxW6dNROAYe
	 KD7qI6NMjbPwB2YgqkrjiQQ0SYDs0xLNK5t6Dhxsz3yd9Ez4h48WGwGRded6D0sx5zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BsSS3cay;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B272F606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 20:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B272F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BsSS3cay
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798750403; x=1830286403;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=YstMPARvOPKioZAptZWpJ2JwdeAUATu38XW/5ys7he0=;
  b=BsSS3cayHbWLztgf3a6zwrRU0ptMTyF9KF6vSsyT16lnDe442SLgEbo4
   RwRxjuhCehu8VQfknAedkS30XoCjHbiES63PB7glExC6yIeC5iYyE87ZT
   Cx1ju7vMQ9J05UpJHUVy87eIlSKRJjq9GgserSTznYfjBYLtjVILOlGDY
   8dPnMBHYlFLMLqwNiYV/oyNUxNxujQasdAX5NNsO5NpSAZNFNMUm/r+WX
   ms0xnrjClf5FaLqnNc7HoA3zE/4frMNzDNiro+c16NoNcDn+aVtBOiaKp
   SU/zuwCxR62XZLV/ApRsEFa9NA2JMWmmFQ6Z7IcpN9vDHjjUm0154Cq/B
   Q==;
X-CSE-ConnectionGUID: fs46XTZIRUG4VAE7X8rwOw==
X-CSE-MsgGUID: E7VfpD65TISxJ/ltX5hVyw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="2399325"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="2399325"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 12:53:22 -0800
X-CSE-ConnectionGUID: 06lTmbeTRo2nSZs1CqB9BA==
X-CSE-MsgGUID: jcrBf6TdQ4uEgEFaSrCUMg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="18794751"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 31 Dec 2026 12:53:21 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjN9C-000000000bj-1IRs;
	Thu, 31 Dec 2026 20:53:18 +0000
Date: Thu, 31 Dec 2026 21:52:38 +0100
From: kernel test robot <lkp@intel.com>
To: =?utf-8?Q?"Micha=C5=82?= Winiarski" <michal.winiarski@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: drivers/gpu/drm/xe/xe_sriov_packet.c:27:1-20:
 pf_pick_pending() asserts pf_migration_mutex(xe,vfid) is held but lacks
 __must_hold(pf_migration_mutex(xe,vfid)) or
 __must_hold_shared(pf_migration_mutex(xe,vfid))
Message-ID: <20261231214259.yX8h7wj1-lkp@intel.com>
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
commit: 1ed30397c0b92b97381dbd11362fdbbf93e046d2 drm/xe/pf: Add support for encap/decap of bitstream to/from packet
date:   1 year, 2 months ago
config: s390-randconfig-r2101-20261230 (https://download.01.org/0day-ci/archive/20261231/20261231214259.yX8h7wj1-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 1ed30397c0b9 ("drm/xe/pf: Add support for encap/decap of bitstream to/from packet")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231214259.yX8h7wj1-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/xe/xe_sriov_packet.c:27:1-20: pf_pick_pending() asserts pf_migration_mutex(xe,vfid) is held but lacks __must_hold(pf_migration_mutex(xe,vfid)) or __must_hold_shared(pf_migration_mutex(xe,vfid))
>> drivers/gpu/drm/xe/xe_sriov_packet.c:37:1-20: pf_pick_descriptor() asserts pf_migration_mutex(xe,vfid) is held but lacks __must_hold(pf_migration_mutex(xe,vfid)) or __must_hold_shared(pf_migration_mutex(xe,vfid))
>> drivers/gpu/drm/xe/xe_sriov_packet.c:46:1-20: pf_pick_trailer() asserts pf_migration_mutex(xe,vfid) is held but lacks __must_hold(pf_migration_mutex(xe,vfid)) or __must_hold_shared(pf_migration_mutex(xe,vfid))

vim +27 drivers/gpu/drm/xe/xe_sriov_packet.c

    22	
    23	static struct xe_sriov_packet **pf_pick_pending(struct xe_device *xe, unsigned int vfid)
    24	{
    25		xe_assert(xe, IS_SRIOV_PF(xe));
    26		xe_assert(xe, vfid <= xe_sriov_pf_get_totalvfs(xe));
  > 27		lockdep_assert_held(pf_migration_mutex(xe, vfid));
    28	
    29		return &xe->sriov.pf.vfs[vfid].migration.pending;
    30	}
    31	
    32	static struct xe_sriov_packet **
    33	pf_pick_descriptor(struct xe_device *xe, unsigned int vfid)
    34	{
    35		xe_assert(xe, IS_SRIOV_PF(xe));
    36		xe_assert(xe, vfid <= xe_sriov_pf_get_totalvfs(xe));
  > 37		lockdep_assert_held(pf_migration_mutex(xe, vfid));
    38	
    39		return &xe->sriov.pf.vfs[vfid].migration.descriptor;
    40	}
    41	
    42	static struct xe_sriov_packet **pf_pick_trailer(struct xe_device *xe, unsigned int vfid)
    43	{
    44		xe_assert(xe, IS_SRIOV_PF(xe));
    45		xe_assert(xe, vfid <= xe_sriov_pf_get_totalvfs(xe));
  > 46		lockdep_assert_held(pf_migration_mutex(xe, vfid));
    47	
    48		return &xe->sriov.pf.vfs[vfid].migration.trailer;
    49	}
    50	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
