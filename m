Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626920;
	b=ww5dq7GwHxSeaUH+Hcvyeo5QsGsyFmwhYoXG99SBIqVaai23TpNTlu0doRQoQRmEsTzV
	 Qw7qDWm8khxITRtG76JCwgNn4B05AxAZ/g3tzZIixNo7eFkN2fExOULa2HA28M3lcgNUt
	 B5zyYLnEZuOjX+qojqM4MnCcMsC/BjjHTjBSjNaPNkywHDzYDr1zm9GYM1biG60VszMI+
	 1S/l6SIzKtXAGpUkcko6MLewsBqUO0n+FPCxKXNsZ6GxO/MA/K5bQVdxbmVMbnmtNLGkQ
	 jr4M4FfdXa0ACNpbUkfU7jTxTzIflfCnRANoc5SzzFVKQDfAZ7E2urn19yIWxWgQNgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626920;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=29dxL4QdLEV54eDvD8MUS52sQ2A6fc1zlrCuTG7s1r8=;
	b=Dh7lwAm6YN9WgH/h3XjzANlgds/1HXEJvXHSInOx4kmVr0hIIHABvrnouOB7oBsIp/vx
	 fzVSdgfdhFXbvK2koIfTOuKfHVMQZUX8/c1KVXcBojaYTG59qrvThJzNuuvXIXhWnDe3Y
	 YKUQ6M2H1AWjYKpj0bGFQWkc/I5m822Xdv3mhWuSmev37BxI/3nxeaJ0+5R2FUz0RD0qa
	 C6l380VYvNYya12cXM1I3C+5BVgmYY0y+H1STpafM48SZl7R8vZ54h66173/YacQOMZIF
	 UivvgKtzGpdPhpfKVCHbqj6EvcIGEesYupeQu3D8UHqZdqQUjpxCfhwhgQE5+Ixk1wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=IVYi7ptw;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56955606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56955606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=IVYi7ptw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=29dxL4QdLEV54eDvD8MUS52sQ2A6fc1zlrCuTG7s1r8=;
  b=IVYi7ptwqLGZj1Ggf+JFfSMd5Qv8WrTZmwFJO3uMFlc5w79d048Ydsig
   jF+8k8VlbcmtoZyrcTMpUKt7CS0B5o4IFMNtZVZilAfIdItzqSk+o3hlt
   OiqWKN1QXVSTR0FbBSCYl1ukXti69PBoRlqbnfoOqoNw3KYcp4H2732ZK
   c=;
X-CSE-ConnectionGUID: CEzp6jkfRoWT6nkGe7z+sg==
X-CSE-MsgGUID: 1ZFXMWdkRPi9Hbj5eZ3Ykw==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,136,1794870000"; 
   d="scan'208";a="166725772"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 11:35:17 +0100
Date: Wed, 30 Dec 2026 11:35:16 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Matthew Brost <matthew.brost@intel.com>
cc: Stuart Summers <stuart.summers@intel.com>, linux-kernel@vger.kernel.org, 
    oe-kbuild-all@lists.linux.dev
Subject: drivers/gpu/drm/xe/xe_tlb_inval.c:484:1-20: xe_tlb_inval_idle()
 asserts &tlb_inval->seqno_lock is held but lacks __must_hold(&tlb_inval->seqno_lock)
 or __must_hold_shared(&tlb_inval->seqno_lock); check prototype (fwd)
Message-ID: <44fde48-315a-a430-33dc-370533083d8@inria.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Using __must_hold allows clang to check the callers.

julia

---------- Forwarded message ----------
Date: Wed, 30 Dec 2026 10:50:52 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_tlb_inval.c:484:1-20: xe_tlb_inval_idle() asserts
     &tlb_inval->seqno_lock is held but lacks
    __must_hold(&tlb_inval->seqno_lock) or
    __must_hold_shared(&tlb_inval->seqno_lock); check prototype

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Matthew Brost <matthew.brost@intel.com>
CC: Stuart Summers <stuart.summers@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: 6b42b635d6a20fd418ecc7c4c3ad52ef99fe7227 drm/xe: Add xe_tlb_inval_idle helper
date:   12 months ago
:::::: branch date: 9 hours ago
:::::: commit date: 12 months ago
config: parisc-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261230/20261230104944.A9KqKHnl-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 6b42b635d6a2 ("drm/xe: Add xe_tlb_inval_idle helper")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261230104944.A9KqKHnl-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_tlb_inval.c:226:1-20: xe_tlb_inval_reset_timeout() asserts &tlb_inval->pending_lock is held but lacks __must_hold(&tlb_inval->pending_lock) or __must_hold_shared(&tlb_inval->pending_lock)
   drivers/gpu/drm/xe/xe_tlb_inval.c:236:1-20: xe_tlb_inval_seqno_past() asserts &tlb_inval->pending_lock is held but lacks __must_hold(&tlb_inval->pending_lock) or __must_hold_shared(&tlb_inval->pending_lock)
>> drivers/gpu/drm/xe/xe_tlb_inval.c:484:1-20: xe_tlb_inval_idle() asserts &tlb_inval->seqno_lock is held but lacks __must_hold(&tlb_inval->seqno_lock) or __must_hold_shared(&tlb_inval->seqno_lock); check prototype
   drivers/gpu/drm/xe/xe_tlb_inval.c:47:1-20: xe_tlb_inval_fence_signal() asserts &fence->tlb_inval->pending_lock is held but lacks __must_hold(&fence->tlb_inval->pending_lock) or __must_hold_shared(&fence->tlb_inval->pending_lock)

vim +484 drivers/gpu/drm/xe/xe_tlb_inval.c

6b42b635d6a20fd Matthew Brost 2026-01-16  471
6b42b635d6a20fd Matthew Brost 2026-01-16  472  /**
6b42b635d6a20fd Matthew Brost 2026-01-16  473   * xe_tlb_inval_idle() - Initialize TLB invalidation is idle
6b42b635d6a20fd Matthew Brost 2026-01-16  474   * @tlb_inval: TLB invalidation client
6b42b635d6a20fd Matthew Brost 2026-01-16  475   *
6b42b635d6a20fd Matthew Brost 2026-01-16  476   * Check the TLB invalidation seqno to determine if it is idle (i.e., no TLB
6b42b635d6a20fd Matthew Brost 2026-01-16  477   * invalidations are in flight). Expected to be called in the backend after the
6b42b635d6a20fd Matthew Brost 2026-01-16  478   * fence has been added to the pending list, and takes this into account.
6b42b635d6a20fd Matthew Brost 2026-01-16  479   *
6b42b635d6a20fd Matthew Brost 2026-01-16  480   * Return: True if TLB invalidation client is idle, False otherwise
6b42b635d6a20fd Matthew Brost 2026-01-16  481   */
6b42b635d6a20fd Matthew Brost 2026-01-16  482  bool xe_tlb_inval_idle(struct xe_tlb_inval *tlb_inval)
6b42b635d6a20fd Matthew Brost 2026-01-16  483  {
6b42b635d6a20fd Matthew Brost 2026-01-16 @484  	lockdep_assert_held(&tlb_inval->seqno_lock);

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
