Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798610181;
	b=gghP4m6k1WqjwxdyEODsAuw60PYYDITzp1s13uXeTUdvA3v/KvN0BzPvbn/numGCGQKi
	 kBYoO8U72aKptjZJnHbIOm3W7z7/8FRaUhwy9c7VAouWacpHu96nd2ZXB6Xp13Fyq5PqL
	 Hz6282QUyzpV3jsat6Z50zBx4TBC/D8oNlzo90Egdd73GMJBZIB1WYQKSL2u/NQHrAzo0
	 9yhXQq3JC+YUNHzSpDU0Ef/BhTA6HweH/3NeQcXfPPUbar1hENl+5cbRLuX4p2ktLDeXS
	 sh65sDqxRnnpHTHobZvZdnV6Vz8D6sESEviJ0V2wWitquYLtRaIJRNIlDUwj0guBvXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798610181;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=yHfDsctSzLo0dQZCWpC4ioeCoeimCcZQAfmfSTgVfY4=;
	b=jIW5T6MCOds8XtCGxFuC4skYmDk0xT3Gvgf8Ko2ZQ8vRGCQehtR5FmPj3PQ3eEtULp6K
	 UOljnrZ0eb5KqAMCHU6eCutlSenUn9w35KHPnOdZb3986bp4Z/zeKjQdwA7QKqnOLTqId
	 /jWd3QhiT8keE5NpNq7TGIcxL2JZVGvMrYBNqf788jWkvauKPA6UHlkmvQJLOxjBbir+E
	 NPv6a1E/HGDEgsshv+V6TrHesCuBL5tFe3CoT5hGB26ej8U4k6OeTFIT376gxzAk1pYY/
	 GSvpUUxtKhxExZR2adsfbZTUrFdyYzhTdH4istt+1BnEHZtgYDUJMzxuYzADOz7m02A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=puso20ms;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81B5C606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81B5C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=puso20ms
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=yHfDsctSzLo0dQZCWpC4ioeCoeimCcZQAfmfSTgVfY4=;
  b=puso20mss1oWapR51Re3uHUfVw6e8laxhdyySdGTN8gSGokLnVQ3RZ5N
   /+/Cy+9hTCMLS/KBJKSjqi+2b8q7M2iQDPGez9FOiWAJXxqSiWFP8yF0C
   RAqxgFphNrhkVYogi4pwGC5ht9jTpKigmfDtJ1mSx42d2EtxSEgyT7nv2
   A=;
X-CSE-ConnectionGUID: N/J2pQlUQ1CWI98AcLr/+A==
X-CSE-MsgGUID: w72XCRatSUigMkDtet0uyw==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,135,1794870000"; 
   d="scan'208";a="166713512"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 06:56:19 +0100
Date: Wed, 30 Dec 2026 06:56:18 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Matthew Brost <matthew.brost@intel.com>, 
    Stuart Summers <stuart.summers@intel.com>
cc: linux-kernel@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: drivers/gpu/drm/xe/xe_guc_tlb_inval.c:195:1-20: send_tlb_inval_asid_ppgtt()
 asserts &tlb_inval->seqno_lock is held but lacks __must_hold(&tlb_inval->seqno_lock)
 or __must_hold_shared(&tlb_inval->seqno_lock) (fwd)
Message-ID: <a8f69d45-c630-78f2-ee20-966a6ab59175@inria.fr>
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

Using __must_hold allows clang to check callers.

julia

---------- Forwarded message ----------
Date: Wed, 30 Dec 2026 01:06:50 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_guc_tlb_inval.c:195:1-20:
    send_tlb_inval_asid_ppgtt() asserts &tlb_inval->seqno_lock is held but lacks
     __must_hold(&tlb_inval->seqno_lock) or
    __must_hold_shared(&tlb_inval->seqno_lock)

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Matthew Brost <matthew.brost@intel.com>
CC: Stuart Summers <stuart.summers@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 2d93d5d53024257e686b3aa839e148cde776e35e drm/xe: Add send_tlb_inval_ppgtt helper
date:   12 months ago
:::::: branch date: 30 hours ago
:::::: commit date: 12 months ago
config: parisc-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261230/20261230010214.UjiDlTgl-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 2d93d5d53024 ("drm/xe: Add send_tlb_inval_ppgtt helper")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261230010214.UjiDlTgl-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/xe/xe_guc_tlb_inval.c:195:1-20: send_tlb_inval_asid_ppgtt() asserts &tlb_inval->seqno_lock is held but lacks __must_hold(&tlb_inval->seqno_lock) or __must_hold_shared(&tlb_inval->seqno_lock)

vim +195 drivers/gpu/drm/xe/xe_guc_tlb_inval.c

db16f9d90c1d97a Matthew Brost 2025-08-26  188
2d93d5d53024257 Matthew Brost 2026-01-16  189  static int send_tlb_inval_asid_ppgtt(struct xe_tlb_inval *tlb_inval, u32 seqno,
2d93d5d53024257 Matthew Brost 2026-01-16  190  				     u64 start, u64 end, u32 asid,
2d93d5d53024257 Matthew Brost 2026-01-16  191  				     struct drm_suballoc *prl_sa)
2d93d5d53024257 Matthew Brost 2026-01-16  192  {
2d93d5d53024257 Matthew Brost 2026-01-16  193  	struct xe_guc *guc = tlb_inval->private;
2d93d5d53024257 Matthew Brost 2026-01-16  194
2d93d5d53024257 Matthew Brost 2026-01-16 @195  	lockdep_assert_held(&tlb_inval->seqno_lock);
2d93d5d53024257 Matthew Brost 2026-01-16  196
2d93d5d53024257 Matthew Brost 2026-01-16  197  	if (guc_to_xe(guc)->info.force_execlist)
2d93d5d53024257 Matthew Brost 2026-01-16  198  		return -ECANCELED;
2d93d5d53024257 Matthew Brost 2026-01-16  199
2d93d5d53024257 Matthew Brost 2026-01-16  200  	return send_tlb_inval_ppgtt(guc, seqno, start, end, asid,
2d93d5d53024257 Matthew Brost 2026-01-16  201  				    XE_GUC_TLB_INVAL_PAGE_SELECTIVE, prl_sa);
2d93d5d53024257 Matthew Brost 2026-01-16  202  }
2d93d5d53024257 Matthew Brost 2026-01-16  203

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
