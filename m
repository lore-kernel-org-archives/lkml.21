Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798781557;
	b=WhtCumvWxMgOT37PUCFS6J4NeQ1YrEsqu6WcLVpqR0IILJ0jh6mKqmWqR0nLMquHJwUO
	 rrFjWXQnUF4480WZPU8snYaDWBwju0DboPP/ZWyTab2ASPtDwNuGKKlGZayN1nnE8Hg1w
	 uN2n5FIistErOpxVEwcB7pMMzyBgCZkojsjWZ6Q7VqTFrCJgusvGtMgo4rkNL3oIt9QWO
	 DyOELIlN4f5mU0NgdJ7nwuPeg6REaxJHszQ3haVeem8VfDnM9UvzHbRfTRdT8kvlahYjg
	 +6pMdpFWD70VM2NDvJCwrQmxW5yAXQkVD2ff/1VxkUHFgo9O+5V69qLJEUnlTjWA8kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798781557;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Rmb2SVtkCe5nLgAnw14yUQkYtx9Z0l/6EPbM1ojL654=;
	b=cAqxIRhK31Uwt1CJqOC8azUkoy1czez8h+i9bue8rniYVgZFbLov0ju3VALoHMcUXb2+
	 rpv+tP3q7OqfFbusFi3pGkL7AsOtqxBEhwzJohG/VaLsFeIxYemg80XXRDETRr+2D5o7D
	 j9iRnK2KrxKPHvXH89i0uFbIqNwAq+n+Dz90Dviw+YvtoHDT/ShZDqmdx9VTRUFHjds7G
	 Tx4VdPWSaJay8uBZUIlR0m03YPqRqt+9LCT2hk96mWQPVnZtILXRKgl9kFfbnHT7SNPPD
	 520T64XcNUBAB0LNDYroAJIdsRYHD1NMnCPXTV7tfekuh5pw1gUCNlRRPP49VlgXiGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="KRcQv/Nz";
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73CCE606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 05:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73CCE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KRcQv/Nz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798781557; x=1830317557;
  h=date:from:to:cc:subject:message-id;
  bh=Rmb2SVtkCe5nLgAnw14yUQkYtx9Z0l/6EPbM1ojL654=;
  b=KRcQv/NzlW/+MP8Efc1t+Haoi7hD5yjWLzX2Kuf7sU0GhgdEc013QS1s
   v4jePfRNq38ty7GJWtuvt1C91/hJ7UttrAbuiyhZb7BQXbZtlGSruOgny
   FnxK6bTwcsnrrqAa1r6BDviOg8k2Qxn0wwtimWNjVBfjfySu3YNWg1OFK
   9mU1VKzcjBg5uTYkJFNkTVyp9qMmKz6CYFZ8QI/adwb0/D5f3W6AWRcBN
   RGK9hblwIj0uEprKFj8y1gpqBTr9/D9fdcqWMCN4Z7FLkq04PLwq1rkh1
   /5qm3Z+dKNAhI+yYS2AH8HQ/1yuHP/AvoezjAhCbJ4y3XSCUZ7xS76vrs
   Q==;
X-CSE-ConnectionGUID: RLl7rRuUTa2ESMIDrEu5Hg==
X-CSE-MsgGUID: 7vIXrwPNQzS1FV1KySk6AA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7666384"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7666384"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 21:32:37 -0800
X-CSE-ConnectionGUID: BnEOh8uZSs2wx8lxVYhbLg==
X-CSE-MsgGUID: 3XOOGxX3QT2fpmS7GRGu+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21714739"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 31 Dec 2026 21:32:35 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjVFh-000000000oq-0jTF;
	Fri, 01 Jan 2027 05:32:33 +0000
Date: Fri, 01 Jan 2027 06:31:40 +0100
From: kernel test robot <lkp@intel.com>
To: Maoyi Xie <maoyi.xie@ntu.edu.sg>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Jakub Kicinski <kuba@kernel.org>, Willem de Bruijn <willemb@google.com>
Subject: net/ipv6/ip6_flowlabel.c:213:1-20: fl_intern() asserts
 &ip6_fl_lock is held but lacks __must_hold(&ip6_fl_lock) or
 __must_hold_shared(&ip6_fl_lock)
Message-ID: <20270101062443.jPAyjTZL-lkp@intel.com>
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
commit: 7ce5556f255a680d80daa31b1cedecf7f89e2c22 ipv6: flowlabel: take ip6_fl_lock across mem_check and fl_intern
date:   8 months ago
config: hexagon-randconfig-r2105-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101062443.jPAyjTZL-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 98b2966e5ed3f91141d9dae4ebde87cb32d12a89)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 7ce5556f255a ("ipv6: flowlabel: take ip6_fl_lock across mem_check and fl_intern")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101062443.jPAyjTZL-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> net/ipv6/ip6_flowlabel.c:213:1-20: fl_intern() asserts &ip6_fl_lock is held but lacks __must_hold(&ip6_fl_lock) or __must_hold_shared(&ip6_fl_lock)
>> net/ipv6/ip6_flowlabel.c:467:1-20: mem_check() asserts &ip6_fl_lock is held but lacks __must_hold(&ip6_fl_lock) or __must_hold_shared(&ip6_fl_lock)

vim +213 net/ipv6/ip6_flowlabel.c

   207	
   208	static struct ip6_flowlabel *fl_intern(struct net *net,
   209					       struct ip6_flowlabel *fl, __be32 label)
   210	{
   211		struct ip6_flowlabel *lfl;
   212	
 > 213		lockdep_assert_held(&ip6_fl_lock);
   214	
   215		fl->label = label & IPV6_FLOWLABEL_MASK;
   216	
   217		if (label == 0) {
   218			for (;;) {
   219				fl->label = htonl(get_random_u32())&IPV6_FLOWLABEL_MASK;
   220				if (fl->label) {
   221					lfl = __fl_lookup(net, fl->label);
   222					if (!lfl)
   223						break;
   224				}
   225			}
   226		} else {
   227			/*
   228			 * we dropper the ip6_fl_lock, so this entry could reappear
   229			 * and we need to recheck with it.
   230			 *
   231			 * OTOH no need to search the active socket first, like it is
   232			 * done in ipv6_flowlabel_opt - sock is locked, so new entry
   233			 * with the same label can only appear on another sock
   234			 */
   235			lfl = __fl_lookup(net, fl->label);
   236			if (lfl) {
   237				atomic_inc(&lfl->users);
   238				return lfl;
   239			}
   240		}
   241	
   242		fl->lastuse = jiffies;
   243		fl->next = fl_ht[FL_HASH(fl->label)];
   244		rcu_assign_pointer(fl_ht[FL_HASH(fl->label)], fl);
   245		fl_size++;
   246		return NULL;
   247	}
   248	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
