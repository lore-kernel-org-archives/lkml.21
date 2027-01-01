Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798819494;
	b=Zh26FFM700evCAgcVikcKzF086C7ejatN8u5DrZdU9VRAqMu1Crz0sEuyi2yIOWK4Vnq
	 Hvn/8NbCXHyC0azaFSDryrkPvenNIGe1bmnA8bCGCbfyIonLCbZ/ZU/X7OuoEqbicu7sV
	 BA15LuMIH1DrAFrMksdo3zPIlxe4YSj4ldzbJZrEYiIW5edJLhIXgDap6nf9d59H2xhXm
	 ppzo5ApgbvYBdw5O7mzk6zDU5CngfCdLggcId6n5sBppWtfhHG2qJuZAxVE/xt01uXNKb
	 TPyhcOEfDSGPjUl8n6Z3XhLngqKDw6+Sx2Px0AaVeWcPSoA6zZv8z7SH1uzkLhF38rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798819494;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=F2DvmeWjilMzfmRJPLS7icGPyzcrGbI+4KvrpN5kQnc=;
	b=NGBQFmseabYMshWaT4bgwjbwmgQmEN4Mzebr1j4v3zlLxdCJD9K/LpJ5IPQz4W/eVard
	 DVAknlB01UNDTUyidkDqfhGfNUV5uiepAPJEBdIORPs9TadREkraFzGksdDk1Yxjuf0gV
	 BLRoNd55BVuGAU2PQUyGLvPhuc3tYHkaCdLS4EUGB2AKiGGxaeFqbklPZJV2MS5q2JP+N
	 v3tKwWtN8cDVwmrv/m90XQxHaBnUKMcv2GfPR6TJM9jL/4zyuTVUoKYNm9AtCSqzMgV+u
	 V2n3FwCPckTT7sUg2LBjCIayybidx5FZxP2KBDue5P3dqbkLWNt45ajBaXcUwvTns7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Pc7gjN+s;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 829D9606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 16:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 829D9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Pc7gjN+s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798819492; x=1830355492;
  h=date:from:to:cc:subject:message-id;
  bh=F2DvmeWjilMzfmRJPLS7icGPyzcrGbI+4KvrpN5kQnc=;
  b=Pc7gjN+sqTVL7aOK/OL32/aUkND7DfCCm2HNrHf9rU/EMFRf6R2a+aeB
   D/e5BKwNAwY8/dSFEcIw5CVf/0USsLVzMNY5EGkaUZz12L40xNYHATDO1
   HO4OAJ+F8K4a3F8xofak2/Q4Gqn6PTNkWe5h/UjpFALREcVjaBA2gIqlI
   InWE16CmVP3gqPjuq4PyHH8Y31ep7sF7+b452QaxvpqKVn88T/SXP8ntS
   sZVp3FlJ3HPHJXFgL1deG2Knwn9QFuE5n90fcuYYYDPlGRgFqDo91AjLM
   Gou2q7YvKrS9WhrZmKMV0XndYmyKg9fupLtaurCUfc/nH81wGK/q6j7Dy
   w==;
X-CSE-ConnectionGUID: mHQAO4hYQL6uKgivxnwyxA==
X-CSE-MsgGUID: pbW+964BTEWLF6wNIFoGXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7613693"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7613693"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 08:04:52 -0800
X-CSE-ConnectionGUID: tcvFnb3HSRGHu1ENxZWctg==
X-CSE-MsgGUID: T4GnYbzqTGGnGiUJ/fKa7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="20747116"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 01 Jan 2027 08:04:51 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjf7Y-000000000yV-0qz2;
	Fri, 01 Jan 2027 16:04:48 +0000
Date: Fri, 01 Jan 2027 17:04:01 +0100
From: kernel test robot <lkp@intel.com>
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Paolo Abeni <pabeni@redhat.com>, Ido Schimmel <idosch@nvidia.com>
Subject: net/core/fib_rules.c:396:1-20: call_fib_rule_notifiers()
 asserts &ops->lock is held but lacks __must_hold(&ops->lock) or
 __must_hold_shared(&ops->lock)
Message-ID: <20270101170221.arBKD9qD-lkp@intel.com>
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
commit: 8e133ba99cd83e70495554f5e51b8062ffe5ba6b net: fib_rules: Add fib_rules_ops.lock.
date:   6 months ago
config: hexagon-randconfig-r2105-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101170221.arBKD9qD-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 98b2966e5ed3f91141d9dae4ebde87cb32d12a89)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 8e133ba99cd8 ("net: fib_rules: Add fib_rules_ops.lock.")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101170221.arBKD9qD-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> net/core/fib_rules.c:396:1-20: call_fib_rule_notifiers() asserts &ops->lock is held but lacks __must_hold(&ops->lock) or __must_hold_shared(&ops->lock)

vim +396 net/core/fib_rules.c

   382	
   383	static int call_fib_rule_notifiers(struct net *net,
   384					   enum fib_event_type event_type,
   385					   struct fib_rule *rule,
   386					   struct fib_rules_ops *ops,
   387					   struct netlink_ext_ack *extack)
   388	{
   389		struct fib_rule_notifier_info info = {
   390			.info.family = ops->family,
   391			.info.extack = extack,
   392			.rule = rule,
   393		};
   394	
   395		ASSERT_RTNL_NET(net);
 > 396		lockdep_assert_held(&ops->lock);
   397	
   398		/* Paired with READ_ONCE() in fib_rules_seq() */
   399		WRITE_ONCE(ops->fib_rules_seq, ops->fib_rules_seq + 1);
   400		return call_fib_notifiers(net, event_type, &info.info);
   401	}
   402	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
