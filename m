Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762832;
	b=Jxk63Us5mvDmk5E3d8e070VAvTMgaorrcOhlXoV2T+6SfgwePa4+lkM03evpxzfFzh5H
	 lEMDxUhkIsigZ5ClytkLMKLyYDHXgK8fLA1nq8PrpauWUWrGll67lOSqJunE7nH/qqj0B
	 z4qLcW9S6P2kAehPLOFYAyXt83voWmFL1Cp27mmEtSuHA2/1zn7FlNdYQHpnxq8JfhZTI
	 PAEITHC3BUMe5BS5Fafiv+GCPTvRP0WFS3HFta+Cs87xsmVYQmqosbVaWgbuu4PBtugvf
	 KLaRYbZUbQk02XFyAAbhaKRZZfuM3VrvUXY7OaMUReeSKx4b/MWoDDZ0GnN6B0SfjSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762832;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=kDVxQ3qatxhwZoqXcy0EXpeqbGJ7r6F3+yeeGkBmOuA=;
	b=nqmujipu2LWz+G6k4SoLpwLgKpzxu55psib81ver1eJ1cTLR2B4tRq36sIn8TNH+dTGf
	 h4jpJZjLxNSlfpqKysEvT/snAy1JnH4NAslSp4YIIaApR3za8pCq63K1mpMpxO1zxB1Rw
	 ltH9GxPsWQVCFLqn8YE/MOcbjpxpflRbmLMhamra1xw2vTBWVU41BFHT6Ym59j4Ely6+g
	 tzboY5LcKTx9SUALQ8Zu6vWK8fEr8sckrSgF1q/6ETlbUgihAwMqH4KpJrAGHqpbaQNpL
	 hCX27qFk2+67HigUfKuw3G5cerOzk7wQqs67RyWKkvKi+CfC3cdS9e96iTzCNZh2LxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z7A4JQEm;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C22606A688
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:20:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95C22606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z7A4JQEm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798762832; x=1830298832;
  h=date:from:to:cc:subject:message-id;
  bh=kDVxQ3qatxhwZoqXcy0EXpeqbGJ7r6F3+yeeGkBmOuA=;
  b=Z7A4JQEmhzl6tLQi/aKk6OSeOUOiSBAlbmL2fEsmpGKutK1tySnlpJGQ
   wO+oo/fU8QB3mj/EgSiPdzKRl5XFx/K8pFVJPWVmXT616ZasMbSZ55cUM
   h3h+M+xZnYVvqPIWeW2gxk9h0RdWNz499f6ZOJvgW8TBIFp2i58CzB3h5
   4Llif+WKUK6/seCKO0eofKbc1B1tvoulNTp0qbYtTLTyvQa+kVzdb52C7
   jgPrBOXqTAHMTXXr/e2eZra9FK7w12t1m408SHNXTo9MrHriQzLONUy8M
   nV1LtmAU2JY5Cls45A/j4n3r629gMxEDIVheHaCnp2ZoX6aSn8gpnjSWn
   A==;
X-CSE-ConnectionGUID: GJJA322TR2mMykrukRk4eA==
X-CSE-MsgGUID: A/DbJgIAQMCmfZrrcloNDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7726244"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7726244"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 16:20:32 -0800
X-CSE-ConnectionGUID: okETb9iNSX6NJ04zvX+ylA==
X-CSE-MsgGUID: gN5AxCSVQr6TzwP3qlZ4oA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21677952"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 31 Dec 2026 16:20:30 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjQNf-000000000ix-28hw;
	Fri, 01 Jan 2027 00:20:27 +0000
Date: Fri, 01 Jan 2027 01:19:50 +0100
From: kernel test robot <lkp@intel.com>
To: Daejun Park <daejun7.park@samsung.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Chuck Lever <cel@kernel.org>,
 Benjamin Coddington <bcodding@hammerspace.com>
Subject: fs/nfsd/nfs4layouts.c:1068:1-20: nfsd4_fence_backoff()
 asserts &ls->ls_lock is held but lacks __must_hold(&ls->ls_lock) or
 __must_hold_shared(&ls->ls_lock)
Message-ID: <20270101011652.OSE59Yrz-lkp@intel.com>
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
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: ce46c3c3a2c91b7a4bfced04c18978b926031cd8 nfsd: run the fence script when a block layout lease break times out
date:   3 weeks ago
config: x86_64-randconfig-2105-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101011652.OSE59Yrz-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: ce46c3c3a2c9 ("nfsd: run the fence script when a block layout lease break times out")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101011652.OSE59Yrz-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   fs/nfsd/nfs4layouts.c:424:1-20: nfsd4_recall_file_layout_locked() asserts &ls->ls_lock is held but lacks __must_hold(&ls->ls_lock) or __must_hold_shared(&ls->ls_lock)
>> fs/nfsd/nfs4layouts.c:1068:1-20: nfsd4_fence_backoff() asserts &ls->ls_lock is held but lacks __must_hold(&ls->ls_lock) or __must_hold_shared(&ls->ls_lock)

vim +1068 fs/nfsd/nfs4layouts.c

  1065	
  1066	static unsigned int nfsd4_fence_backoff(struct nfs4_layout_stateid *ls)
  1067	{
> 1068		lockdep_assert_held(&ls->ls_lock);
  1069		if (!ls->ls_fence_delay)
  1070			ls->ls_fence_delay = HZ;
  1071		else
  1072			ls->ls_fence_delay = min(ls->ls_fence_delay << 1,
  1073						 MAX_FENCE_DELAY);
  1074		return ls->ls_fence_delay;
  1075	}
  1076	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
