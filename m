Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618995;
	b=H6h2WFni5dQ1UVgBBm0oaoaUl1+MPr2v3gpnli2cCV9tEByqTVU5kYjO5aBPPN5+bfW8
	 xkvuM/Ts3gQJ6ASnJT6Fi8nHBi5FU8pFBHMXuUKhHc26Tlf2BreZxUa1vhHcTkmu++vnw
	 wA+7TUidMAzVxJnwvBxoDT9ycyIJu0BNDJI5JaV9PliGZdqsdSuVD8Zr27zB/jPaJAUjL
	 NZhtINJqcNdejfefrcemm9I5QC/SjK+qXbMixx/DwTUBMQCKSmuYtK3hT6OUa5247TXQr
	 mXEoQRs0ejvEWL63Zn87DkkZlYYpeF5Y6zxeCj/+W33smstxLSX8NvpPmKN4irXgPdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618995;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=DKgqo9/OYg76XsHnIRO+XuoW2x9EbIoBvQ9kRWlXNCc=;
	b=jvasQP5kJNTm6DaDH1jpf0cULHoYZ83nImitaRT4LvN0245DnqdNd1zNR3NvgL+VKvAT
	 diyR56L6mMt0/IDLOV7bhng40pCE4J6tXpWYM2KsxdAQu3A1mBi6uPJcQPpR8yZ69dCh7
	 f4/smGyfPNUeh7B4bvhDn7pQ62gNBevlVVdX+Co0gKkSv+pij8XgakKqifkuxiD7iLsW3
	 dO/047v5dJfP6WyHjSu7F0AEeqY0VIblGS9J+wUA07MqWXZMlOdH/Oraku5R4tbCSEhPa
	 DtXiihB10Z3zq2/PVHiyKBeuiM/vRsYHi488HWQWJewh5tZcVQbNSxf4NaEBABFurwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=GjqaBwTJ;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A45606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2A45606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=GjqaBwTJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=DKgqo9/OYg76XsHnIRO+XuoW2x9EbIoBvQ9kRWlXNCc=;
  b=GjqaBwTJsGpg0/jG+R+lkv9iK7ROrNL0Q+YurukCTkof5qD5/yeRf9MU
   GNgUvuyQcRUDeDdeDI71VllkO6vNf3ytt7ZVQFhZvqDxWlQx9txyrbTUE
   9pAJepCX0j/W7zgItiHI8vvXTCe8QE3Ab9lk/soHnxvxra/d35Y4xgU00
   4=;
X-CSE-ConnectionGUID: FODIYqYhQ3at5zK9NeRwLw==
X-CSE-MsgGUID: WlHqfflXQZmNYF46Kmy2aQ==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,135,1794870000"; 
   d="scan'208";a="166719846"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 09:23:13 +0100
Date: Wed, 30 Dec 2026 09:23:12 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: =?ISO-8859-15?Q?Piotr_Pi=F3rkowski?= <piotr.piorkowski@intel.com>, 
    Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: drivers/gpu/drm/xe/xe_sriov_pf_provision.c:387:1-20: pf_bulk_apply_priority()
 asserts xe_sriov_pf_master_mutex(xe) is held but lacks
 __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
 (fwd)
Message-ID: <aebd154a-ef4-cf55-4f41-87b99ac878a5@inria.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1814237846-1798618992=:4147"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1814237846-1798618992=:4147
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8BIT

Using __must_hold allows clang to check the callers.

julia

---------- Forwarded message ----------
Date: Tue, 29 Dec 2026 22:53:10 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_sriov_pf_provision.c:387:1-20:
    pf_bulk_apply_priority() asserts xe_sriov_pf_master_mutex(xe) is held but
    lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or
    __must_hold_shared(xe_sriov_pf_master_mutex(xe))

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
CC: "Piotr Piórkowski" <piotr.piorkowski@intel.com>
CC: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 86753d67f43b53806c823a17bfd599f5e102916b drm/xe/pf: Split the bulk priority provisioning function
date:   7 weeks ago
:::::: branch date: 28 hours ago
:::::: commit date: 7 weeks ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20261229/20261229224301.VVghQj37-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 86753d67f43b ("drm/xe/pf: Split the bulk priority provisioning function")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229224301.VVghQj37-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:115:1-20: pf_reprovision_default() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
>> drivers/gpu/drm/xe/xe_sriov_pf_provision.c:387:1-20: pf_bulk_apply_priority() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))

vim +387 drivers/gpu/drm/xe/xe_sriov_pf_provision.c

23ceec1e037b70c Michal Wajdeczko 2025-10-30  378
86753d67f43b538 Michal Wajdeczko 2026-10-27  379  static int pf_bulk_apply_priority(struct xe_device *xe, u32 prio)
23ceec1e037b70c Michal Wajdeczko 2025-10-30  380  {
23ceec1e037b70c Michal Wajdeczko 2025-10-30  381  	bool sched_if_idle;
23ceec1e037b70c Michal Wajdeczko 2025-10-30  382  	struct xe_gt *gt;
23ceec1e037b70c Michal Wajdeczko 2025-10-30  383  	unsigned int id;
23ceec1e037b70c Michal Wajdeczko 2025-10-30  384  	int result = 0;
23ceec1e037b70c Michal Wajdeczko 2025-10-30  385  	int err;
23ceec1e037b70c Michal Wajdeczko 2025-10-30  386
86753d67f43b538 Michal Wajdeczko 2026-10-27 @387  	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
86753d67f43b538 Michal Wajdeczko 2026-10-27  388
23ceec1e037b70c Michal Wajdeczko 2025-10-30  389  	/*
23ceec1e037b70c Michal Wajdeczko 2025-10-30  390  	 * Currently, priority changes that involves VFs are only allowed using
23ceec1e037b70c Michal Wajdeczko 2025-10-30  391  	 * the 'sched_if_idle' policy KLV, so only LOW and NORMAL are supported.
23ceec1e037b70c Michal Wajdeczko 2025-10-30  392  	 */
23ceec1e037b70c Michal Wajdeczko 2025-10-30  393  	xe_assert(xe, prio < GUC_SCHED_PRIORITY_HIGH);
23ceec1e037b70c Michal Wajdeczko 2025-10-30  394  	sched_if_idle = prio == GUC_SCHED_PRIORITY_NORMAL;
23ceec1e037b70c Michal Wajdeczko 2025-10-30  395
23ceec1e037b70c Michal Wajdeczko 2025-10-30  396  	for_each_gt(gt, xe, id) {
86753d67f43b538 Michal Wajdeczko 2026-10-27  397  		err = xe_gt_sriov_pf_policy_set_sched_if_idle_locked(gt, sched_if_idle);
23ceec1e037b70c Michal Wajdeczko 2025-10-30  398  		result = result ?: err;
23ceec1e037b70c Michal Wajdeczko 2025-10-30  399  	}
23ceec1e037b70c Michal Wajdeczko 2025-10-30  400
23ceec1e037b70c Michal Wajdeczko 2025-10-30  401  	return result;
23ceec1e037b70c Michal Wajdeczko 2025-10-30  402  }
23ceec1e037b70c Michal Wajdeczko 2025-10-30  403

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
--8323329-1814237846-1798618992=:4147--
