Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959545;
	b=bpMbOGin+kPNWh7yfMQJyCKZHvQV8sXKGQluBvV0pCzagByO3muiRulEryHtCa557BWM
	 WR0swIRZVSMn4QOYI4haD6qQ48e5JyijNnZRdRv169N8wVtD2w/njNzisJvftGE95uPsI
	 4tPI2dQlJPzjRjgT93H8iOiddZ0xGa1FXDgxACkVau0LvPu0Wy1Hp/lNapfMBRIa9kD71
	 Sj0OYeVeG/KmBvRs9OzqKYTi/+3ghfGYid/L4siNeCZOhOX/A2BMKrZ5PzO7gln1NlQty
	 HpcPIRAPUdlWRZln5SxqrsYpHkiuriCVc1u+ZPTsz6erg9IA/bi/8F75p3095jNGBPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959545;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+/8HX8XqJ+x2qfZuFZNEjyL6SDoiwXJNm2JnSPhOKhY=;
	b=iuU9VJl56iXMS8iC6pN3x+EHNFYzOpgAhwV2yuxMcGyxwRK0/MNrXIpujMrB+J5UL10B
	 zQTeK2yBhbsAG90XNNePacTyePYqctSajQQWNLZkDTzWwonoaZhczlfMqaNlzBBqt2Zun
	 P4IgwQTzWrbu6hYzHCK74POE9dGkLawoiAtTIVsICvapXfoDkBVrgDLnaiXhTg/SlbgPF
	 qkWrr1FzcaI203QwKRfvd47HfsJe+/sKdU5UFcHPPTRcvclQ9vv58WcwFEAsgxsJDhet/
	 UPDY0fVdNYbzwF5Sx0k1xZhRMJOoefGFLwmHWQWJz60YACVyCzm13bRkL5rZL+V1T6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cm3KBaGL;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5390606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5390606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cm3KBaGL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796959545; x=1828495545;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=32dQyxGmbYYsPMPDXeefcmUPvy3oeBMJ66M4GEEwAOY=;
  b=cm3KBaGL3kgz995Sa7tTJKYU0D809kizhg1GWZ7FvxfguwQTSOcCee8q
   d0mEEd68xOEEYp/5WIiaTD9S58Xb3SbAeoLCnyugFRzmWVqP8JJz9kfzT
   IbxWaT7ZsC4rCydeK+5Ftwxwkxsjuc/w3jJLOl0OqXsrwl0M5Sq6RSpVI
   q6W8UVW28m9BdJBwxUck47ipchV/L+MK+YGSEcYZbpX1cLVf1la4Ya6mO
   Lm73bWhm6tqnIJHdANeX64hIo7Az5Xv2T0SLCwIY5DSvEX4A9k1MqFyzY
   0VJPMaOZFt7fGCT4n2/w7kNNWjozwyzZKGJ2YQQoanr/LcVdRP+qnYRZB
   Q==;
X-CSE-ConnectionGUID: rc7XGX9oQTqbywZtA/smqQ==
X-CSE-MsgGUID: 1q9ia6TCSnS0BXcNgFHESw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="415141"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="415141"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:25:44 -0800
X-CSE-ConnectionGUID: BM1Fx6DKT4+How9k4IySog==
X-CSE-MsgGUID: T1IMKM4gRBax+VJWSzLA3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15912938"
Received: from emr-371.sh.intel.com ([10.112.106.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:25:40 -0800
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
	Baoli Zhang <baoli.zhang@linux.intel.com>
Subject: [PATCH 0/4] drm/xe: Fix issues found by syzkaller in VM bind
Date: Fri, 11 Dec 2026 11:25:32 +0800
Message-ID: <20261211032536.115470-1-baoli.zhang@linux.intel.com>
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
(8086:d742), on an internal instance. It found four issues in the VM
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

The traces in the commit messages come from the syzkaller instance,
which runs a v7.3-based kernel. The patches are on drm-xe-next.

Testing, on the NVL-S machine, drm-xe-next 7f95ee3475af with KASAN and
PROVE_LOCKING, with and without the series:

- A small reproducer for each issue (raw xe uAPI): without the series
  each one gives the warnings above, and the private BO bind into the
  other VM succeeds. With it there are no warnings, that bind fails
  with -EINVAL and the huge userptr bind with -ENOMEM.
- IGT (be3d4e258) xe_vm and xe_waitfence, and the userptr and basic
  subtests of xe_exec_basic, xe_exec_fault_mode, xe_exec_compute_mode
  and xe_exec_threads, 408 subtests: the same results with and without
  the series (340 pass, 66 skip for multi-GPU or multi-queue, and
  bind-array-enobufs and bind-array-conflict-error-inject fail in both,
  as the kernel has no xe error injection).

No i915 code is touched. I can send the reproducers as IGT tests if
that helps.

Thanks,
Baoli

Baoli Zhang (4):
  drm/xe: Reject binding a VM-private BO into another VM
  drm/xe/sync: Do not WARN when a user fence address is not writable
  drm/gpusvm: Do not WARN when a user-sized pages array cannot be
    allocated
  drm/xe: Fix notifier_lock assert when unbinding a never bound userptr

 drivers/gpu/drm/drm_gpusvm.c |  5 +++--
 drivers/gpu/drm/xe/xe_pt.c   | 10 +++++++++-
 drivers/gpu/drm/xe/xe_sync.c |  2 +-
 drivers/gpu/drm/xe/xe_vm.c   |  6 ++++++
 4 files changed, 19 insertions(+), 4 deletions(-)


base-commit: 7f95ee3475af00d483be128a238e737e251dc446
-- 
2.43.0

