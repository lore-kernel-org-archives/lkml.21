Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582050;
	b=QQZKGm55jW/UBjbNUDxTYZkvh7OnNpK8SaLOOFn+nWHkVXicjvF0jmaPgA2EJ3LDVTC9
	 6X2iVJEt7CiCi9YFCD62rfiIYEtBpNZuuU5UYf9B8lrpiN4rOVAh1Wu7jvJAULl5pgQM3
	 W6I2TYPHLeR0d94ejIFyz7lOZC1apG87RgtPdzseDuJm3j8kBwSf+QYtJZ5SCj9RZivjP
	 J7S/BThxHFTXlYXiMOBzNAuedf8d3RiQ2BCkJRlf1N8p4FM6bZ83Sp5C5i102P+Rec4Vt
	 D7uWhc7MQ7pjoou6bMvAhBHB9yULp2gjnfzC5rox/g5xQD1bX7vfK6EmvaA/ri8yDDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582050;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Cz4cVIyWW/jTQNUtEbyfhbBEfHe8Srjz2iOack7x9FU=;
	b=PkmK1I+JnB62vknOmIrC/+l7J63Z9zGesLdtbKF9hROpka3k6KqFLCTh3Jtb+EIZsCbj
	 oyld63bI5NOWthfIjcWYBpiTN2ryz7ccwPAy4v8uv9h1lEaLGbdUZBTj7WgljO8Rfuw5K
	 gtxXC/s9xQwYvggye1e1QE9au6x+IReNF8XeiyA1fNlgEgUOoa1o3QSE8qF/XQZWGn3gf
	 zi0mNP3wAVSGzMpOV7TAoGVTOA5u338Gobmlz/epuzNDsIPbNqhw+LtcUfZm95qlt6yvc
	 frxvG/pCiK50iZ+SGdqyC4XvDlnB5bD0py6O7Tf7CRP7e6GgOXR277O8h84LzaijIoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j8Hz4oy0;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0FBC606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 18:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0FBC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j8Hz4oy0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796582048; x=1828118048;
  h=date:from:to:cc:subject:message-id;
  bh=Cz4cVIyWW/jTQNUtEbyfhbBEfHe8Srjz2iOack7x9FU=;
  b=j8Hz4oy0OlbPwPS7bOE33tvX+KouJGsGXKkikol4R4yyThObgAxt8JLL
   Og/J+ME2EOi0DN23ASQ4jEqV8yAeDFGOJ1+0ruUbB3wsYepYFJjnb/c1t
   S1UW6X4dNYINmelLEDjhh3wo0lZVXa1tQ7zz2esFQeo+bFtSMciLvGA+o
   JyacQzbg4G4h+fWLGZfjZFWnHFyuCYJ5WSP5eDDRm9yTMGewShX5D5Xxl
   RQShjD5k/TWez432rQhwD7YBCscZyea8BG5QjRWGWi44emf0U6BStvibV
   uXw2rNWn/FzeQ58ARI8g8udtRAP36sGVW4V4okQiMWUci2N8dEkr8/xeE
   g==;
X-CSE-ConnectionGUID: J1FXKa++TKupinDbi9m4vQ==
X-CSE-MsgGUID: oCmWrxeZTgWuxd9j6jnFfw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5540333"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5540333"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 10:34:08 -0800
X-CSE-ConnectionGUID: TeEpwpSESsW++Jn7F7Y5jg==
X-CSE-MsgGUID: tFwGxJjxSK2mzUfwdSMUsw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14783847"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 06 Dec 2026 10:34:07 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaH3k-0000000055a-0SmK;
	Sun, 06 Dec 2026 18:34:04 +0000
Date: Sun, 06 Dec 2026 19:33:56 +0100
From: kernel test robot <lkp@intel.com>
To: Yuqi Xu <xuyuqiabc@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Jakub Kicinski <kuba@kernel.org>, Nan Li <tonanli66@gmail.com>,
 Ren Wei <enjou1224z@gmail.com>, Ilya Maximets <i.maximets@ovn.org>
Subject: net/openvswitch/conntrack.c:1619:16: sparse: sparse:
 incorrect type in initializer (different base types)
Message-ID: <20261206192628.ueMIjtzc-lkp@intel.com>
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
head:   d14d00a5fea1ee2540be6a2238314b7ba1e41f86
commit: 403f96c32c9e24600093d7d0c61c17daeedca957 openvswitch: Fix CT limit teardown use-after-free
date:   3 months ago
config: arc-randconfig-r2309-20261203 (https://download.01.org/0day-ci/archive/20261206/20261206192628.ueMIjtzc-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 15.3.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206192628.ueMIjtzc-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 403f96c32c9e ("openvswitch: Fix CT limit teardown use-after-free")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261206192628.ueMIjtzc-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> net/openvswitch/conntrack.c:1619:16: sparse: sparse: incorrect type in initializer (different base types) @@     expected void *__tmp @@     got struct ovs_ct_limit_info * @@
   net/openvswitch/conntrack.c:1619:16: sparse:     expected void *__tmp
   net/openvswitch/conntrack.c:1619:16: sparse:     got struct ovs_ct_limit_info *

vim +1619 net/openvswitch/conntrack.c

  1616	
  1617	static void *ovs_ct_limit_exit_start(struct ovs_net *ovs_net)
  1618	{
> 1619		return rcu_replace_pointer(ovs_net->ct_limit_info, NULL,
  1620					   lockdep_ovsl_is_held());
  1621	}
  1622	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
