Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574972;
	b=advkm1BtdUaNqkBXNz31XtB+5xyx/go3DP4AyIztWmYeE3KL9E2baFEs+tBb5pLu9RLx
	 Qpcd8+vPmcUDHZf1lTLadwtbe0vmCMh1+4LfiC+Dt9+fCXC6Mli6xW1fffN6Z36HHnF/2
	 GsCEUet/jVVfUH/cWHTPaLhC0jNwKdcGQwQ9meH68xwnQwiyJ67L9iP+TjOIK+eeiUvif
	 6FNJ2ds3spFX2/X2+WjPmmpauN8d2WM+NyXSoize/MCCQjjPK6ZdMcKwstiGEN+r0EvvT
	 ueE/j4bi4Q8U0Y6oy6Um5/+GhCFanh2ZCvzfzdd/czzCoC5F+RaoTKNMB6pBSelwhlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574972;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Fn0HYvjl3QMNDB0B9TxrNYsK+BTTRi+XDpFXJ0estL0=;
	b=S23vIR3rSzNz3r6o0ARmcVwjkVT5AxG1us/IfAWX0Da3izS+64XW5qPQdQJV6iJDTXco
	 hR3a0k6ymlybz6G07ok963LyoC93YQnh5hM0i+0kswMpYJyXvl28ct+bgBCp1EF5Yo5+C
	 yojXDwFePqoSON9QzVYkeDI03/Y6N4MVapQ09Z3lnyfTKCOA41Zam5ioOgMc6kD+bk01R
	 7FqQw7HwISfj6JoBexbVZ57UbWv591UalWE4rNI+kPAHiv7Dm7qyAQAffY2uO/F/z7Xoj
	 Hcwyf8lkk0EXxuU7xb1bIqfvEhIaSvm3MdRB2dgPxWkRlTPGpbPd5KJQivdwBA5qiWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BPzKtAY4;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E48F606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E48F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BPzKtAY4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797574972; x=1829110972;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Fn0HYvjl3QMNDB0B9TxrNYsK+BTTRi+XDpFXJ0estL0=;
  b=BPzKtAY4ChPbFLLF/vxiTtKd2Zx+ULfBzqqv68etQfRAmhCer5wNfkXi
   7LRWzX9XXafgs/4B+xX0qXYZHhuKGbdKsozvFxtFknWHWjQ6DBPRFCdRv
   pNQCi+muTO8yDHziIXC+pASKHsMQOAFRWFOCVHM8C16V9aIn3wfRWXVjQ
   H3i892FY7QL/KkNCezrSxue9tDAhBbdkiBCBtVQX/vacpv5/AgUsIuvIe
   Je2u0AOQ0BMrEwdgej/4RDv+a/urP7QOYrxKZZ7YJaDBvA7lScdkjdJBf
   /+SfZR4FPAiVGrTPDA6Bu0klzPyMO9kl5sGAGcU0L6ijBTeKZTL+R+nBB
   Q==;
X-CSE-ConnectionGUID: ZtPlXIrKSJ6o67uJTzMW7w==
X-CSE-MsgGUID: wf13NyO7QAWljCUkIODb5w==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6629281"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6629281"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 22:22:51 -0800
X-CSE-ConnectionGUID: xwH+qCVXTqm51Xd39gwMdQ==
X-CSE-MsgGUID: gr05TWqGTker7HlAub+fkA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18066512"
Received: from emr-371.sh.intel.com ([10.112.106.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 22:22:47 -0800
From: Baoli Zhang <baoli.zhang@linux.intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	matthew.brost@intel.com,
	thomas.hellstrom@linux.intel.com,
	matthew.auld@intel.com,
	rodrigo.vivi@intel.com,
	himal.prasad.ghimiray@intel.com,
	honghuan@amd.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	baoli.zhang@linux.intel.com
Subject: [PATCH v2 0/5] drm/xe: Fix issues found by syzkaller in VM bind
Date: Fri, 18 Dec 2026 14:22:38 +0800
Message-ID: <20261218062243.106482-1-baoli.zhang@linux.intel.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

We have been running syzkaller against xe on an NVL-S machine
(8086:d742), on an internal instance. It found five issues in the VM
bind paths. Each one can be triggered by any process that can open the
render node:

1. A BO created with a vm_id can be bound into another VM of the same
   file, although the uAPI says it must only ever be bound to its VM.
   Closing the file then destroys the VMA without holding the BO's
   dma-resv, which warns in xe_vma_destroy(), drm_gpuva_unlink() and
   drm_gpuvm_bo_destroy() and can race with other users of the BO.
   Patch 1 rejects such a bind with -EINVAL. Cc stable.

2. user_fence_worker() warns when it cannot write the fence value, but
   the address comes from user space and may be read-only or unmapped
   by then. Patch 2 prints a debug message instead.

3. The size of a userptr bind is only checked against the size of the
   VM, so a large one makes drm_gpusvm_get_pages() allocate more than
   INT_MAX bytes, and kvmalloc() warns. Patch 3 adds
   __GFP_NOWARN, the bind still fails with -ENOMEM.

4. Unbinding a userptr that was never bound, in the same bind ioctl as
   an operation that does update the page tables, hits the lockdep
   assert in unbind_op_commit(), because unbind_op_prepare() skipped the
   VMA and did not ask for the svm notifier_lock. Patch 4 only touches
   the userptr state when the VMA was bound.

5. The same case with an external BO: unbind_op_commit() adds the bind
   fences to the BO although unbind_op_prepare() reserved no slots for
   them, and when the BO's dma-resv has no free slot this hits the
   BUG_ON() in dma_resv_add_fence(). Patch 5 adds the fences only when
   the VMA was bound. It depends on patch 4. Cc stable.

The traces in the commit messages come from the syzkaller instance,
which runs a v7.3-based kernel. The patches are on drm-xe-next.

Testing, on the NVL-S machine, drm-xe-next 7f95ee3475af with KASAN and
PROVE_LOCKING, without the series, with patches 1-4 and with all five:

- A small reproducer for each issue (raw xe uAPI): without the series
  each one gives the warnings above, and the private BO bind into the
  other VM succeeds. With it there are no warnings, that bind fails
  with -EINVAL and the huge userptr bind with -ENOMEM. The reproducer
  for patch 5 fills the BO's dma-resv with vgem fences first: with
  patches 1-4 it hits the BUG_ON(), with patch 5 it passes.
- IGT (be3d4e258) xe_vm and xe_waitfence, and the userptr and basic
  subtests of xe_exec_basic, xe_exec_fault_mode, xe_exec_compute_mode
  and xe_exec_threads, 408 subtests: the same results in all three
  cases (340 pass, 66 skip for multi-GPU or multi-queue, and
  bind-array-enobufs and bind-array-conflict-error-inject fail in all,
  as the kernel has no xe error injection).

v2 is rebased on the current drm-xe-next (10281e97a95c), which doesn't
touch any of the patches. I only build tested it there.

No i915 code is touched. I can send the reproducers as IGT tests if
that helps.

Changes in v2:
- Add patch 5.
- Add Matthew's Reviewed-by to patches 1-4.
- Rebase on the current drm-xe-next.

v1: https://lore.kernel.org/intel-xe/20261211032536.115470-1-baoli.zhang@linux.intel.com/

Thanks,
Baoli

Baoli Zhang (5):
  drm/xe: Reject binding a VM-private BO into another VM
  drm/xe/sync: Do not WARN when a user fence address is not writable
  drm/gpusvm: Do not WARN when a user-sized pages array cannot be
    allocated
  drm/xe: Fix notifier_lock assert when unbinding a never bound userptr
  drm/xe: Don't add fences to the BO of a never bound VMA on unbind

 drivers/gpu/drm/drm_gpusvm.c |  5 +++--
 drivers/gpu/drm/xe/xe_pt.c   | 17 +++++++++++++++--
 drivers/gpu/drm/xe/xe_sync.c |  2 +-
 drivers/gpu/drm/xe/xe_vm.c   |  6 ++++++
 4 files changed, 25 insertions(+), 5 deletions(-)


base-commit: 10281e97a95c8b2a345327e97541c82481686dc4
-- 
2.43.0

