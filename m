Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798597304;
	b=kWSELBc+8GeUzGMD5hlwSpTyt5AklfkmKNu0YhqyWgQHJo7t8oYBMRu+lm1htadUJ5tD
	 dU5Ag133oYN356KfoCpQU6aT3cLyCy19VJ+1A8tqCCAR6bvtjC95ZRqZ3bddbW8tOXoiB
	 sRKpW+/gAZ540IXYxQwyIgiKZkgnmEZ2yQ+RkocREKi9r6xIhBesYEfxS3VGzPnIzaz5X
	 OV442g0+lgCVSiv3//wCpu6UruB7KKGuVQOeqq04DIWuM6Hti8rPfkAs/rLcvNVHd9PZv
	 H+chw5q37MbohorLQwku+pilGhge2j24EseoWqpxnRavJNQFN4k1PzAo9dalkjAP5UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798597304;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=YjNP9tvXX5TG3/kw23I+LgNQGCBrterro3D1Q009+CQ=;
	b=usAQG9wt0VBPRu0gG4QM0Zpw+5y+LgZT88SsTjT8YPzlZRSwdBewPcOxXRjkb/pl50BN
	 AzMov0C2N/Fg5fanFmpd8VyXmgHlftigkdnfiMk5EpId34RXNHqsluWuGgSiCAH4cHQr9
	 zIN+XJinfdWM5KDDjlf5+Bbal7uJiN+7drQtWgfejcu+b90GTAQuoDOPChytLH9/Fh2SM
	 eBwhpUlQ/np59kUORhT3/MhHRcBf2mQRQFDMu6bCtAONUyoX7xQ/4B0AN1GZZ5Z4LKnKX
	 xaOMW8PkboMRbu5l3zavFSGzE9HDjzU6eXSuK5ItAKNb/5tg/qWabRNLvzPpGsf7eVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="QXMJa/eS";
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A113E606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A113E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QXMJa/eS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798597304; x=1830133304;
  h=date:from:to:cc:subject:message-id;
  bh=YjNP9tvXX5TG3/kw23I+LgNQGCBrterro3D1Q009+CQ=;
  b=QXMJa/eSRHOrSsuDj2sF+oYRRB07U5OnvXYnq5Qjh+9Nv92LCw1i7TCO
   TUf4kIMhiZ2P8AViTbIeIy6CBlnp03KmOKWpeZ76cTm0sOoAOvIQQlloy
   MEDmli1aHE02ZxtjRWwlLZnG19vK3EMPLHIR7PagmdY9kgqWz6MgTtH6o
   RqJ0LEuxnM+9Weg3Ymq3VI8ebI0tfkg2OfBIuCD9Z5jm69gUss3xXhAPn
   X4sLfdSnEZ56zDcKW2p3XKUFEyC18WQ+PeMeLfGX7D1N9pO9G0h3bTff+
   IEuYzOh+6qKOQ3QVhhTn3o2E+HNp4keQRJetnPXNKvG9r9a7WYQ7Cc1GY
   w==;
X-CSE-ConnectionGUID: wclozg4uT0Oe+8v6+TE3SQ==
X-CSE-MsgGUID: Oc89C39kQL+YvEHCFE39jA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7590104"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7590104"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 18:21:44 -0800
X-CSE-ConnectionGUID: pk9kWrc3TAWKJLYHWVy2OQ==
X-CSE-MsgGUID: Dt2P1Z08QtSUuTBcVZxICA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="17238123"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 29 Dec 2026 18:21:41 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xijJr-000000004Td-0EzD;
	Wed, 30 Dec 2026 02:21:39 +0000
Date: Wed, 30 Dec 2026 03:20:52 +0100
From: kernel test robot <lkp@intel.com>
To: Matthew Brost <matthew.brost@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Stuart Summers <stuart.summers@intel.com>
Subject: drivers/gpu/drm/xe/xe_guc_tlb_inval.c:229:1-20:
 send_tlb_inval_ctx_ppgtt() asserts &tlb_inval->seqno_lock is held but lacks
 __must_hold(&tlb_inval->seqno_lock) or
 __must_hold_shared(&tlb_inval->seqno_lock)
Message-ID: <20261230031447.7MOLVjEz-lkp@intel.com>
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
config: parisc-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261230/20261230031447.7MOLVjEz-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 6cdaa5346d6f ("drm/xe: Add context-based invalidation to GuC TLB invalidation backend")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230031447.7MOLVjEz-lkp@intel.com/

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
