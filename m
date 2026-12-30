Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798629897;
	b=OFV8L0UX/tZFt7QNkOLpQRWS5YKBv5kf0aqztQ+KNFBsJp0oYTXIU0mONg9WnYR6Mm/x
	 iH+52LUU6enM4LK7ZK3c7D1YaShstu36EGkdRPSheM8XRg9X/31yxrQejT6c7ROB3oxKN
	 w4X2ln99/x4IU6PPkPv4uDj/NrvtbPEUNUp/bVmXuUeKFUqWTy5fbAsL+uqY8r4jTZ0Lo
	 Bg0Dm/HE7daaC8W2PNTF8ue/nx6Ni4HxpJ6Xail8K6flLRs3rnXsIKfzzixxnJNlw96dF
	 k6V6DRKbufq9YgzFR2fvHiLDNmgyZ56aZXK6TUZd/y5P4uxLxvhaq5cmimdhSpPo/Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629897;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=mL2RutEa6knMQmP4G2Nl5zZTDZ378w7ljRdUOOMmrlM=;
	b=j1BVkV3xTzQgcoub9mtbgE+Ry8lJYygDDSJlsxK2RYJrhZUk6bPzPD5eoDgt8ubXlb2D
	 lyU6h7+mrpDoWYHs9R8543modT2gxrdogkUSN1AeB/MA8mBUBGHOYbTsaevKDMSL4hGQo
	 M0JEAD/wlrcUhDi4FeSqYCxqicQTI3OZFpuz1MD99Xxaa6hEvTqQyWS+1ZM/Vq8AR5q7o
	 Yd3W1QswUaSG8Ic1Mml5rPTNHc510Q5Gmts/TACbpr5Eok2P752uMHI8jj6Z2zorhYZZn
	 mQ5nO8TefGXXPkHMshr3p6E50qROLT52/rMZMNP3LpQreiZ0dVpoaXuwXKNLxgN9ZIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nW6LeieN;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79ACB606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79ACB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nW6LeieN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798629897; x=1830165897;
  h=date:from:to:cc:subject:message-id;
  bh=mL2RutEa6knMQmP4G2Nl5zZTDZ378w7ljRdUOOMmrlM=;
  b=nW6LeieNbr6deZbM78kjptBd0vY1eyWBPqOw/K3lAgJi9dT3At6QjNwO
   4/BRfGUSZjxkaC8m+uwozVKg2c+2hAw5ckJNc3m740bFNDaK9fMMyjMzp
   8YKvKZ458JPYZilqzQZqQHMyQ0dMox2b1aafTIXKAPHervpKRiIkOQSFw
   /n5i5Ssol+s0Sw6jQWG9oX3N/4OQOmo3qtvbFhLBN4ZDw8cJTZN4s407g
   Ze8au/XsZboD492wYvAhkYnX/lTBf0lcmCshoWxbJ833zbJK3ZY0ZFtIu
   o77P3FwO0RnzztdQp2O0JHkXbLMKWM8/BWO8C4R/hr1z1+Kr0ZZmb8p42
   Q==;
X-CSE-ConnectionGUID: HwEcB9k5RAufXWerQReIJA==
X-CSE-MsgGUID: MKxNPFAbS7KB9jl54rPidw==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7430015"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7430015"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 03:24:56 -0800
X-CSE-ConnectionGUID: yvv5FQtwTUmPTfXZ3Z2Sgw==
X-CSE-MsgGUID: 1y0W3rcYRj6L+8MTuR8P7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="17331424"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 30 Dec 2026 03:24:54 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xirnY-000000004b7-0B2M;
	Wed, 30 Dec 2026 11:24:52 +0000
Date: Wed, 30 Dec 2026 12:23:55 +0100
From: kernel test robot <lkp@intel.com>
To: Matthew Brost <matthew.brost@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Stuart Summers <stuart.summers@intel.com>
Subject: drivers/gpu/drm/xe/xe_guc_tlb_inval.c:229:1-20:
 send_tlb_inval_ctx_ppgtt() asserts &tlb_inval->seqno_lock is held but lacks
 __must_hold(&tlb_inval->seqno_lock) or
 __must_hold_shared(&tlb_inval->seqno_lock)
Message-ID: <20261230121657.vYLYSyTK-lkp@intel.com>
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
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: 6cdaa5346d6f3f6116e607e49c92c2401390c267 drm/xe: Add context-based invalidation to GuC TLB invalidation backend
date:   12 months ago
config: parisc-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261230/20261230121657.vYLYSyTK-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 6cdaa5346d6f ("drm/xe: Add context-based invalidation to GuC TLB invalidation backend")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230121657.vYLYSyTK-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_guc_tlb_inval.c:209:1-20: send_tlb_inval_asid_ppgtt() asserts &tlb_inval->seqno_lock is held but lacks __must_hold(&tlb_inval->seqno_lock) or __must_hold_shared(&tlb_inval->seqno_lock)
>> drivers/gpu/drm/xe/xe_guc_tlb_inval.c:229:1-20: send_tlb_inval_ctx_ppgtt() asserts &tlb_inval->seqno_lock is held but lacks __must_hold(&tlb_inval->seqno_lock) or __must_hold_shared(&tlb_inval->seqno_lock)

vim +229 drivers/gpu/drm/xe/xe_guc_tlb_inval.c

   217	
   218	static int send_tlb_inval_ctx_ppgtt(struct xe_tlb_inval *tlb_inval, u32 seqno,
   219					    u64 start, u64 end, u32 asid,
   220					    struct drm_suballoc *prl_sa)
   221	{
   222		struct xe_guc *guc = tlb_inval->private;
   223		struct xe_device *xe = guc_to_xe(guc);
   224		struct xe_exec_queue *q, *next, *last_q = NULL;
   225		struct xe_vm *vm;
   226		LIST_HEAD(tlb_inval_list);
   227		int err = 0, id = guc_to_gt(guc)->info.id;
   228	
 > 229		lockdep_assert_held(&tlb_inval->seqno_lock);
   230	
   231		if (xe->info.force_execlist)
   232			return -ECANCELED;
   233	
   234		vm = xe_device_asid_to_vm(xe, asid);
   235		if (IS_ERR(vm))
   236			return PTR_ERR(vm);
   237	
   238		down_read(&vm->exec_queues.lock);
   239	
   240		/*
   241		 * XXX: Randomly picking a threshold for now. This will need to be
   242		 * tuned based on expected UMD queue counts and performance profiling.
   243		 */
   244	#define EXEC_QUEUE_COUNT_FULL_THRESHOLD	8
   245		if (vm->exec_queues.count[id] >= EXEC_QUEUE_COUNT_FULL_THRESHOLD) {
   246			u32 action[] = {
   247				XE_GUC_ACTION_TLB_INVALIDATION,
   248				seqno,
   249				MAKE_INVAL_OP(XE_GUC_TLB_INVAL_FULL),
   250			};
   251	
   252			err = send_tlb_inval(guc, action, ARRAY_SIZE(action));
   253			goto err_unlock;
   254		}
   255	#undef EXEC_QUEUE_COUNT_FULL_THRESHOLD
   256	
   257		/*
   258		 * Move exec queues to a temporary list to issue invalidations. The exec
   259		 * queue must active and a reference must be taken to prevent concurrent
   260		 * deregistrations.
   261		 *
   262		 * List modification is safe because we hold 'vm->exec_queues.lock' for
   263		 * reading, which prevents external modifications. Using a per-GT list
   264		 * is also safe since 'tlb_inval->seqno_lock' ensures no other GT users
   265		 * can enter this code path.
   266		 */
   267		list_for_each_entry_safe(q, next, &vm->exec_queues.list[id],
   268					 vm_exec_queue_link) {
   269			if (q->ops->active(q) && xe_exec_queue_get_unless_zero(q)) {
   270				last_q = q;
   271				list_move_tail(&q->vm_exec_queue_link, &tlb_inval_list);
   272			}
   273		}
   274	
   275		if (!last_q) {
   276			/*
   277			 * We can't break fence ordering for TLB invalidation jobs, if
   278			 * TLB invalidations are inflight issue a dummy invalidation to
   279			 * maintain ordering. Nor can we move safely the seqno_recv when
   280			 * returning -ECANCELED if TLB invalidations are in flight. Use
   281			 * GGTT invalidation as dummy invalidation given ASID
   282			 * invalidations are unsupported here.
   283			 */
   284			if (xe_tlb_inval_idle(tlb_inval))
   285				err = -ECANCELED;
   286			else
   287				err = send_tlb_inval_ggtt(tlb_inval, seqno);
   288			goto err_unlock;
   289		}
   290	
   291		list_for_each_entry_safe(q, next, &tlb_inval_list, vm_exec_queue_link) {
   292			struct drm_suballoc *__prl_sa = NULL;
   293			int __seqno = TLB_INVALIDATION_SEQNO_INVALID;
   294			u32 type = XE_GUC_TLB_INVAL_PAGE_SELECTIVE_CTX;
   295	
   296			xe_assert(xe, q->vm == vm);
   297	
   298			if (err)
   299				goto unref;
   300	
   301			if (last_q == q) {
   302				__prl_sa = prl_sa;
   303				__seqno = seqno;
   304			}
   305	
   306			err = send_tlb_inval_ppgtt(guc, __seqno, start, end,
   307						   q->guc->id, type, __prl_sa);
   308	
   309	unref:
   310			/*
   311			 * Must always return exec queue to original list / drop
   312			 * reference
   313			 */
   314			list_move_tail(&q->vm_exec_queue_link,
   315				       &vm->exec_queues.list[id]);
   316			xe_exec_queue_put(q);
   317		}
   318	
   319	err_unlock:
   320		up_read(&vm->exec_queues.lock);
   321		xe_vm_put(vm);
   322	
   323		return err;
   324	}
   325	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
