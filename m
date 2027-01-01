Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792240;
	b=Q97kqWE169NvxXPZZg6zCyiOb+NTh6woqazWQgnb4+mSPF8dX4sYJL/f02c9c0viH/0Q
	 4Cza051NM+duHC1LWl7c4RYFuKW+j7sJdczuS+o8iQDZEQbfOeMngm07oJ/1hTcXOf9Fw
	 A99JePtYmB+elTP/tNAeGBBgRcNHmCBkGpvPvtCkn0GS5Hh3dAIQtk/wxjlPJd06AmIAj
	 OPs0Svt7CNLKK5njEHRwk58AabewTOOWdkjh79TY8s/I+4KyuzSwM5hnVt7ob/Ttv4W5r
	 egD7TKzWcwrSAVve6N0bEYljaJiK5exxhvID3xAdHHMnhzVuPAUdsuebjhHHbMnuClg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792240;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ACoVyIAcP//ue5AsrXugHNufzwq7AajsTV48gEUhmJI=;
	b=5mSi3Jet1tOC5/nshkK3LL6/x90AaM2oHm7PAhtqR/OxuXHrlNzz49Ukfp/+kFsQ5pIh
	 45zYUdZaUDHDcx+WeeqPhT+nTH8QL+LkUdMk786bYn1DiUfmKvyKTI3gW5oqYQGeD6m+f
	 xwoY2xrHtLRXWVWWo9+ufU9+FLFmLWgyhVXoTl5zszburq1v9ZCZskqZoqS5vHeasXd5x
	 HXGhG/pb184Li80R2tTT/cPRFSLbSu0say7msGBYeZ23V1qeKDLJFSrP+G+sxgd537FBY
	 kbHZHAmxkMCbZNKp8Oi0MpIyqatJsOFXXdjwvSaynpHsKZW8CmlH+AMNnxSUSp9IQww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SaGIfqUq;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D41606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 08:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D41606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SaGIfqUq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798792240; x=1830328240;
  h=date:from:to:cc:subject:message-id;
  bh=ACoVyIAcP//ue5AsrXugHNufzwq7AajsTV48gEUhmJI=;
  b=SaGIfqUqv8ehDSk/kAmxETWufPXWIktPB/UfO1oloK+bOWTjn1v0umrw
   WqD+U7EEDra7y4dtOzxmSqOLB3aeiSFQ+zpYSnftW5ZfeuU46LTp2u7dA
   1Qeq8bYFPh8Cw0NeavC/fC7nus4AX9b5iP5t96puwARS9bH8klEaVT0nl
   XOGkdqNaA1agjSzg17FMzUYWS0/XFCZSUOQxVImoQ2IxtAF9V3OQfPfAi
   eSkOBb1Ul15S/4B06xYmD9orR+X5jKhBFBXUh2/abGxZbZAcpZJy97bUK
   pXlpw5t/I/DGk9Yv8HGe/sNRnYeHa6tarXMNuBdFlSC8fM6XKVPKQy8+j
   A==;
X-CSE-ConnectionGUID: pFqQ7fVrRy6Y5/SdpY13mQ==
X-CSE-MsgGUID: J82TXlt5Tz2XZem6ozEU9g==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7603478"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7603478"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 00:30:39 -0800
X-CSE-ConnectionGUID: lwD2MSS7TpuHJEQ1mc8RpQ==
X-CSE-MsgGUID: nLahN7JHS/22kqYgbB0FIg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="21367993"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 01 Jan 2027 00:30:37 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjY1z-000000000rn-2YkW;
	Fri, 01 Jan 2027 08:30:35 +0000
Date: Fri, 01 Jan 2027 09:30:06 +0100
From: kernel test robot <lkp@intel.com>
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Paolo Abeni <pabeni@redhat.com>, Ido Schimmel <idosch@nvidia.com>
Subject: net/core/fib_rules.c:396:1-20: call_fib_rule_notifiers()
 asserts &ops->lock is held but lacks __must_hold(&ops->lock) or
 __must_hold_shared(&ops->lock)
Message-ID: <20270101092437.Y7vHGjmh-lkp@intel.com>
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
config: hexagon-randconfig-r2105-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101092437.Y7vHGjmh-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 98b2966e5ed3f91141d9dae4ebde87cb32d12a89)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 8e133ba99cd8 ("net: fib_rules: Add fib_rules_ops.lock.")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101092437.Y7vHGjmh-lkp@intel.com/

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
