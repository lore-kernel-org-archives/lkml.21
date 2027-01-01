Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798784079;
	b=Ov/d8C30vny4Ew5KwyJSAG+VaPvgeKCFYgHfs9nAiT4j7iYtqTAII8HjPg37byZtnqbp
	 8cEISyxnkqUsJzKR10c5AjCSkp24+I6bFRNPqoLXET0p08BhRCgCiJ51KKllQOC11LIY/
	 LaYPZGcVq8Hteu5PzCNASZVWBSBVofcLrf8qwoxRI+fKxZ4w70vwQt1gj8oFhtNH3yUB+
	 Rofh5mjmaX5RzoCva0IeGkcErKqSFZsUh3BDFEe+Ru0eF6y8UqM2bGM3lQCyzOnKdWcTC
	 KCdD1hYbRtD1Z+I9zb/gr0yb5Jfgn7XsLV5iUzGEVHlvDaY1tN3vcYpn1OJnBRWjMHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798784079;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Ab6nTWYQDhTSkxRPKteHYw+k+4zvpDQo5oUo+idJpTo=;
	b=4xHuWh61yvsErHU89HET7faaVhkTMia5WzdgdYRIAYdDNKPxzAUqhdEWpj6YTNClFNRI
	 GrMIWKs212Dvxh0kraNXBz5S6pizT2w2XWrcV7QrZfX3teP5TkSja/NaB1PGOJgClFo3U
	 2YW0cnFbrtRsiePPYDJnTTWX8PfV0vXevN21L/xat8FS1x/srDriWtj2gaKcH0bCfyRwL
	 03NZ0FCaej26x1quTJb1dKubFW71P85CdXhPssvBXNmtYxK1UkXDlV1DkVu+e8ezK98Mf
	 kp2KsuSXgZ2V7lm6UlIO9BqDcNZSQTySWPn9tETeh9caJLLPf7i5dOQQ5Nwb8s59Enw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Muqj+W/9";
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86898606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 06:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86898606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Muqj+W/9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798784079; x=1830320079;
  h=date:from:to:cc:subject:message-id;
  bh=CMiBnwbRXhHaDzD5QsFK8PPHoiqpAeH06Z9UzW1IsSM=;
  b=Muqj+W/9RZ8Ye11OXJk6SKkq3CkJtq88kXWhedrzH8jjgAu0CS9i9gpE
   v8vH9pJKcypJ8PMjHpeWyBxdeRcSm//+FkNUPlnXlwTd74XFSwCeC7pYs
   VwCusXMZ+OCkrYRudU6dC+v+OlXqFrjqvvbBNoTRU1N6bsX3CkupNZiwb
   /HwAACAX5y2DYAzenSGJl/HXVLH0HUJFwCcqZgl/Ig9GjKX4qwkYkGfT1
   26tBnsZysjJyOe26hRBXWB2PQLqK7RlYnwExVjSoux7ICMcreUcinSHtf
   fWF0scyCBJLB5Yp1yktwVlEYuut5N78W6yor/RNNdrgHX5UGnQik8B2R5
   g==;
X-CSE-ConnectionGUID: WkQuquWMS6eP+tL/ql0wMw==
X-CSE-MsgGUID: s25u0Z5vT0GoSaXBhsNLgg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="2414852"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="2414852"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 22:14:38 -0800
X-CSE-ConnectionGUID: R783Jl2XQF+AHtuqoCa+Cw==
X-CSE-MsgGUID: 09R2YrgqSwm9OLseVwXq8w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="17704355"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 31 Dec 2026 22:14:36 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjVuL-000000000pT-2czh;
	Fri, 01 Jan 2027 06:14:33 +0000
Date: Fri, 01 Jan 2027 07:13:50 +0100
From: kernel test robot <lkp@intel.com>
To: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 mptcp@lists.linux.dev, matthieu.baerts@tessares.net,
 Jakub Kicinski <kuba@kernel.org>, Mat Martineau <martineau@kernel.org>
Subject: net/mptcp/pm.c:235:1-20: mptcp_pm_addr_send_ack_avoid_list()
 asserts &msk->pm.lock is held but lacks __must_hold(&msk->pm.lock) or
 __must_hold_shared(&msk->pm.lock)
Message-ID: <20270101070437.M7ncKQlv-lkp@intel.com>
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
commit: fb8d0bccb221080630efcd9660c9f9349e53cc9e mptcp: pm: avoid sending RM_ADDR over same subflow
date:   10 months ago
config: m68k-randconfig-r2111-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101070437.M7ncKQlv-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 13.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: fb8d0bccb221 ("mptcp: pm: avoid sending RM_ADDR over same subflow")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101070437.M7ncKQlv-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   net/mptcp/pm.c:141:1-20: mptcp_lookup_anno_list_by_saddr() asserts &msk->pm.lock is held but lacks __must_hold(&msk->pm.lock) or __must_hold_shared(&msk->pm.lock)
>> net/mptcp/pm.c:235:1-20: mptcp_pm_addr_send_ack_avoid_list() asserts &msk->pm.lock is held but lacks __must_hold(&msk->pm.lock) or __must_hold_shared(&msk->pm.lock)
   net/mptcp/pm.c:411:1-20: mptcp_pm_alloc_anno_list() asserts &msk->pm.lock is held but lacks __must_hold(&msk->pm.lock) or __must_hold_shared(&msk->pm.lock); check prototype
   net/mptcp/pm.c:469:1-20: mptcp_pm_announce_addr() asserts &msk->pm.lock is held but lacks __must_hold(&msk->pm.lock) or __must_hold_shared(&msk->pm.lock); check prototype

vim +235 net/mptcp/pm.c

fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  227) 
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  228) static void
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  229) mptcp_pm_addr_send_ack_avoid_list(struct mptcp_sock *msk,
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  230) 				  const struct mptcp_rm_list *rm_list)
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  231) {
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  232) 	struct mptcp_subflow_context *subflow, *stale = NULL, *same_id = NULL;
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  233) 
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  234) 	msk_owned_by_me(msk);
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07 @235) 	lockdep_assert_held(&msk->pm.lock);
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  236) 
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  237) 	if (!mptcp_pm_should_add_signal(msk) &&
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  238) 	    !mptcp_pm_should_rm_signal(msk))
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  239) 		return;
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  240) 
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  241) 	mptcp_for_each_subflow(msk, subflow) {
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  242) 		if (!__mptcp_subflow_active(subflow))
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  243) 			continue;
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  244) 
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  245) 		if (unlikely(subflow->stale)) {
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  246) 			if (!stale)
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  247) 				stale = subflow;
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  248) 		} else if (unlikely(rm_list &&
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  249) 				    subflow_in_rm_list(subflow, rm_list))) {
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  250) 			if (!same_id)
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  251) 				same_id = subflow;
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  252) 		} else {
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  253) 			goto send_ack;
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  254) 		}
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  255) 	}
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  256) 
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  257) 	if (same_id)
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  258) 		subflow = same_id;
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  259) 	else if (stale)
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  260) 		subflow = stale;
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  261) 	else
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  262) 		return;
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  263) 
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  264) send_ack:
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  265) 	mptcp_pm_send_ack(msk, subflow, false, false);
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  266) }
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  267) 

:::::: The code at line 235 was first introduced by commit
:::::: e4c28e3d5c09097b5ca7bc5690e01f48adb33811 mptcp: pm: move generic PM helpers to pm.c

:::::: TO: Matthieu Baerts (NGI0) <matttbe@kernel.org>
:::::: CC: Jakub Kicinski <kuba@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
