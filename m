Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165101;
	b=0pAo4cAj89SRigPH042tXZ+d9nbG6jNGKTS9ihlirN+/SAc6cc2/MRBTlcRDwN6Bx3Q+
	 RPRorFUZz6I1M/3W8hO5pCFBSYPsxK0ydLwyF5kDzsY0PNvBuGZsqV2H8tm6aJNyY89Zp
	 gBJsdwVEj3DUGIfTFgn/dPl9P9SahyHqmfY0p518zaOiqWvY2itn2wnUKh4T3UIR9Dm1p
	 BxPp3S1keRY880mf7ycOTQht0KcxI69Z5dIEiKSfAHEve1UM/2aN7Op2Od1DBXkMGNdOP
	 yMsBMmwyko286OKreUgRE/SuSZdTDOuleKsHVCrkIsi1iUbMnZgwOc/oZd4/Z7VU6rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kI2hISZyAMwffMiqYrT+ccelTRxAHQeqSoGXd77cbfg=;
	b=TFlIk0ncgoAqbZHnhyb9yC8NJDrDb+/1Pf2LWFtVJz6T05O/AZy60rnku+oHW1OffYjw
	 b6oQDFaGhRLuktISvpZkcMXErtrXhLW++jCIPlHro1a1/4+J9xW+n33OKRWbdCt6NAusJ
	 lYBKDihaIpFmdpa1SVz3GGTYqun8+Gkbexne7Ni4tG0lSGRL3udPDo6I3xjvB4/S4c7Ss
	 MK9J7/s4Cr8QhO9Nf2/EX6JG/7ueRkbQdbp81ctUMLgVtKON60AHGueNaM0uCxGu3Vdhr
	 a2ff5i5MXs/L17L7QCW8RTJ8sBLaXZ3Ke/WwcU1XE4vPtvhfAq7lGblDNq0u3yk597Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nu+31UWg;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03634606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03634606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nu+31UWg
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8bddb1172a4so407221b3a.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165099; x=1797769899; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kI2hISZyAMwffMiqYrT+ccelTRxAHQeqSoGXd77cbfg=;
        b=nu+31UWgcLGYZONffgbeLU+3pJictiDUYeHbApNUYfN+5DQ12UocWIifoPQZrsFV7a
         ZHriB6GL7T81STgoFR+NmUeSB750m6/L72EKWRcBE2A3f1bxoCtySb2L3ag0jeFQG8Ky
         IssCQdyNCelNZmUWUQwk+zJVWeZfKcxOB+5VgtJiJq4ydtaHVFbiyXwo9EpYFDErk9FF
         nPwnMBG+lJ9XkF6sclL4HYDaapnM010XUoZ3/EHB6Z3rY7dVe9iq8HEUX23odkeNzrue
         9+o6AifbyVonh5+Te84lQlJ4SLDOKILu9WK1umfXnSHBRUBSlm2Z3vKgGSEwQFHSlKDr
         rrng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165099; x=1797769899;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kI2hISZyAMwffMiqYrT+ccelTRxAHQeqSoGXd77cbfg=;
        b=GRRzmef8yg4qCq3qwV5OQDto8QJEhotWBe9YF5pNDaPGTqqxWk1gNftWnzAqHtWOAQ
         59xsxmZCOACPbW6YHPUrXoylRkXVWxq0YKU5MRxRub5POM2IHlu8dySO9+1M412pedi7
         UbS7558qVXeWVcZ4rvHx6Dl+B+GvuwpqIdXfD3AUHbO5qaZbSKjmSvOkjM9UgUyT/L3j
         rFY2eaq/A0lDFWkrNeU7DrF9weInn2/uyaGy0m7kPEENmAwNr7iOar7c21UebV3jxa/H
         0MYfKEeuJf3QLjNV/aGZydDtRtcYx7hOhjfqZZwsgdIqF5AnzhUSRt/6IgMcueymNP4D
         sTYg==
X-Forwarded-Encrypted: i=1; AL+hErE8XxlbG0YLq6ksahj5hjXtmNt8Zw0RvJ1xnC6e27/c7hN9u8O4VccSAkigixqvCpgDC+q95YxSOL/M914=@vger.kernel.org
X-Gm-Message-State: AB4q+uEq4kPWPruluh8OkmzVEDz9fWI25f205cPbkJ/pCqxaBWbhygeQ
	ABZZ/ObSZxiH2JW989Q4Yuf13kDCuhcYmb2Nhu2584B90AXy4R1+dssOrP1/cw==
X-Gm-Gg: AZFdTZc6cF0dYmIae3skibEP35td7eYQcLpf1zq+u6vOwB4e237WmKjQzrLTgBHDx1k
	OvERsPJ5iXVSgJx6y1Y2VqkDMo9JVpAgZoU2xWTNlVTCPfzawYsXb47d0blWkoM02tMpebnrRW5
	vrJNkGD21LRAiwEUVzxrIQEjTBPEnxpAVrSJZXKcKAxBBYaoxJXtfRGfWUR0CAWVBqiOwXtTxvS
	HcZN0H51q/9XnOmxdCFbe7c8RnZyesP8+V2RiK3GGrjkhyvXqxLCXbxF+C75SF8vO74sKexs18D
	tMn4xnmNaP/OBEsUALlKg/hRFYal4LYYijZZBD1aJNSN3Q4hj1Ryua4Scx5fNdBuAykBTleIXk5
	+coqlqTb4UPMPXOiNKT+m0rFO7fddIOkCcqguQS2qoK3+zdgawz3+kw82w+pN7NfuB5F/s7smqW
	MKLKHwRTL80vL8YXd2fiY0eHAGQlw0bbLK5BkN11EFQADlrvTgoBnXOhG2bgjtAb129dMgEqkpg
	mZrqP5YAVTxc/0IMUKU3GDbYFeACNxXQWBQX9bBy/Eutpp7G98XAoRzoyviDUx3s7YFpMDxr5Fl
	9EPFmYdmKTCTmU1hirahceRMi4TsfM/nUcgGQfsNGv3AE+Q1ReGsHVrMsC9ZdYn4rNia6CRTGue
	3vrE=
X-Received: by 2002:aa7:8203:0:b0:8a0:8282:6462 with SMTP id d2e1a72fcca58-8e93ff81fedmr4174878b3a.3.1797165099176;
        Sun, 13 Dec 2026 04:31:39 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4536098esm1385671b3a.43.2026.12.13.04.31.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:31:38 -0800 (PST)
From: Jiwoo Kim <arpe1618@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Anna Maniscalco <anna.maniscalco2000@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v9 0/7] drm/msm: Fix VM_BIND job, queue and entity lifetimes
Date: Sun, 13 Dec 2026 21:31:23 +0900
Message-ID: <20261213123131.1149-1-arpe1618@gmail.com>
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

These fix what happens to VM_BIND jobs, queues and entities when the
file is closed while jobs are still pending, and make the VM unusable
when a VM_BIND unmap finds part of its range not mapped, e.g. because
VM_BIND jobs of different queues ran out of order.

Rob applied patches 1 and 5 of v4 to msm-next, so this is based on
msm-next and carries the rest.

Patch 1 handles an unmap error like a failed map, and checks and sets
vm->unusable under mmu_lock, so that the maps of all the jobs that run
after the VM was marked unusable are skipped. Patch 2 makes a VM_BIND
job that the scheduler kills before it runs apply its queued unmaps
before it drops its references to the unmapped objects, release its BO
pins, and mark the VM unusable. Patch 3 rejects VM_BIND maps of
_NO_SHARE objects of other VMs before the VM is changed, and patch 4
creates the fence fd only once the job is pushed, so that the ioctl no
longer fails once vm_bind_job_prepare() has succeeded. Patch 5 keeps
the objects of queued unmaps pinned until their unmaps are applied, as
the fence of a killed job no longer keeps them busy by then. Patch 6
has msm_gem_vm_close() destroy the entities of the VM_BIND queues,
closed or not, before it tears down their scheduler, as the final put
of a queue can come after that. Patch 7 has a VM_BIND job take a queue
reference of its own, so that the ioctl can hold its reference until it
no longer uses the queue.

Changes in v9:
- Patch 3 no longer prints op->handle when it rejects a map, as Sashiko
  pointed out in its review of v8 [7]: op->obj, which shares a union
  with it, has overwritten it by then.
- New patch 4, for the first issue in Sashiko's review of v8 patch 4
  [8]: when userspace asked for a fence fd, msm_ioctl_vm_bind() created
  it after vm_bind_job_prepare() and drm_sched_job_arm(), and if that
  failed, which also happens at the system-wide file limit, it freed
  the armed job without pushing it or applying its queued updates, and
  left the VM usable. With the pins of patch 5, the objects of the
  queued unmaps then stayed pinned for good. The fence fd is now created
  once the job is pushed.
- Patch 5 (v8 patch 4): only the commit message changed, for patch 4.
  The second issue in the same review suggests pinning the BOs of the
  job and the objects of the unmaps under a single gem_lru_mutex
  section. That would move the pins that vm_bind_job_pin_objects()
  takes after vm_bind_job_prepare(), which I would rather leave to a
  separate cleanup. Patch 5 only takes the lock a second time when an
  unmap of an object was queued.
- New patch 7: msm_ioctl_vm_bind() handed its queue reference over to
  the job, and unlocked queue->lock after pushing it. If userspace
  closed the queue meanwhile, the free of the job could drop the last
  reference before that. The job now takes a reference of its own. This
  is older than this series, but patch 4 and the vm->last_fence update
  from v4 made that window longer.
- Patches 1, 2 and 6 (v8 patch 5): unchanged.

Changes in v8:
- New patch 3, for the first issue in Sashiko's review of v7 patch 3
  [6]: a VM_BIND map of a _NO_SHARE object of another VM, which another
  file can open through a flink name, only failed in msm_gem_vma_new(),
  after the VMAs that it replaces had been removed from the VM and their
  unmaps queued. With the pins of patch 4, each such failed ioctl left
  the objects of those unmaps pinned for good. Such maps are now
  rejected before the VM is changed, so the ioctl only fails after
  queuing unmaps when a memory allocation fails.
- Patch 4 (v7 patch 3) no longer takes gem_lru_mutex when the job
  queued no unmap of an object, the second issue in the same review.
- Patches 1, 2 and 5 (v7 patch 4): unchanged.

Changes in v7:
- Patch 2 no longer calls msm_gem_vm_unusable() for a killed job, as
  Sashiko pointed out in its review of v6 [4]: vm_bind_job_apply_ops()
  already marks the VM unusable under mmu_lock when given an error, and
  the extra call took mmu_lock again and, with the VM log enabled,
  dumped the log once per killed job.
- Patch 3 pins the objects of the queued unmaps in one go under
  gem_lru_mutex once vm_bind_job_prepare() has returned, while they are
  still locked, instead of taking gem_lru_mutex for each queued unmap
  in vm_op_enqueue(), as Sashiko suggested [5].
- Patches 1 and 4: unchanged.

Changes in v6:
- New patch 3, for what Sashiko pointed out in its review of v5 patch
  3 [3]: between the signalling of a killed job's fence and the free of
  the job, which applies its unmaps, the shrinker could purge or evict
  the unmapped objects while their pages were still mapped.
- Patch 4 (v5 patch 3) reworked after the same review. v5 destroyed the
  entity when userspace closed the queue, so that
  DRM_IOCTL_MSM_SUBMITQUEUE_CLOSE waited for the jobs of the queue, in a
  wait that the freezer cannot interrupt, took queue->lock
  uninterruptibly while msm_ioctl_vm_bind() can hold it across the
  prealloc throttle, and cancelled the remaining jobs on a fatal signal
  while the VM was still in use. Now the VM_BIND queues of a VM are on
  a list, and msm_gem_vm_close() destroys their entities once it has
  waited for the VM_BIND jobs. Closing a queue behaves as in msm-next
  again, and the vm_bind_closed flag is gone.
- Patches 1 and 2: unchanged.

Changes in v5:
- Rebased on msm-next, which has v4 patches 1 and 5.
- Patch 1 (v4 patch 2) reworked as Rob suggested [1]: the tracking of
  whether the map that an unmap undoes has been applied is gone. An
  unmap error now marks the VM unusable, and vm->unusable is checked
  and set under mmu_lock, also in msm_gem_vm_unusable(), which Sashiko
  pointed out in its review of v4 [2]. The ioctl error path is left as
  it is in msm-next.
- Patch 2 (v4 patch 3): rebased on patch 1.
- Patch 3 (v4 patch 4): unchanged.

Not addressed here, and older than this series:
- With three queues, an unmap can run while its range still holds the
  pages of an older mapping whose own unmap is queued on the third
  queue. For example, with R mapped by V0: J1 on queue 1 unmaps V0 and
  waits for a fence, J2 on queue 2 then maps V2 at R, and J3 on queue 3
  unmaps V2. If J3, J2 and J1 run in that order, J3 removes the pages
  of V0 and J2 maps those of V2, both without error, so the pages of V2
  stay mapped with no VMA until J1 runs, and nothing keeps them busy
  after J2 has run: the pin that patch 5 takes for the unmap of V2 is
  released when J3 runs. v4 caught this by tracking whether a map had
  been applied. Attaching the job fence to the VMA, as Rob mentioned,
  would let J3 catch it. I can send that as a follow-up if you want it
  covered.
- From Sashiko's review of v4 [2]: when msm_ioctl_vm_bind() fails after
  queuing an unmap, which with patches 3 and 4 takes a failed memory
  allocation in vm_bind_job_prepare(), the job is freed without
  applying it while its VMA is already closed. With patch 5, the object
  stays pinned along with the
  reference that the op keeps, so the shrinker no longer frees those
  pages, but they stay mapped until the VM is destroyed, and the object
  is leaked. When the ioctl fails after changing job->vm with
  nothing queued, e.g. when vm_op_enqueue() fails for the first op, the
  VM stays usable.
- A signal during the throttle wait in vm_bind_prealloc_count() makes
  it return before job->prealloc.count is added to
  prealloc_throttle.in_flight, but freeing the job still subtracts it.
I can follow up on these separately.

[1] https://lore.kernel.org/r/CACSVV02UtgTT_rySN+pHMF9-U_d2cgD6q-WkUxxGsLJBkwkmNA@mail.gmail.com
[2] https://lore.kernel.org/r/sashiko-outbox-219981@kernel.org
[3] https://lore.kernel.org/r/sashiko-outbox-263197@kernel.org
[4] https://lore.kernel.org/r/sashiko-outbox-263917@kernel.org
[5] https://lore.kernel.org/r/sashiko-outbox-263948@kernel.org
[6] https://lore.kernel.org/r/sashiko-outbox-264827@kernel.org
[7] https://lore.kernel.org/r/sashiko-outbox-265471@kernel.org
[8] https://lore.kernel.org/r/sashiko-outbox-265481@kernel.org

v8: https://lore.kernel.org/r/20261212101152.1472-1-arpe1618@gmail.com
v7: https://lore.kernel.org/r/20261212003423.999-1-arpe1618@gmail.com
v6: https://lore.kernel.org/r/20261211154649.1780-1-arpe1618@gmail.com
v5: https://lore.kernel.org/r/20261211092939.789-1-arpe1618@gmail.com
v4: https://lore.kernel.org/r/20261118020716.1698-1-arpe1618@gmail.com
v3: https://lore.kernel.org/r/20261114141851.134290-1-arpe1618@gmail.com
v2: https://lore.kernel.org/r/20261114081902.1669-1-arpe1618@gmail.com
v1: https://lore.kernel.org/r/20261114062541.2001-1-arpe1618@gmail.com

Jiwoo Kim (7):
  drm/msm: Mark the VM unusable on VM_BIND unmap errors
  drm/msm: Release the pins and ops of a killed VM_BIND job
  drm/msm: Reject VM_BIND maps of _NO_SHARE objects of other VMs early
  drm/msm: Create the VM_BIND fence fd after pushing the job
  drm/msm: Keep the objects of queued VM_BIND unmaps pinned
  drm/msm: Destroy the VM_BIND entities before their scheduler
  drm/msm: Hold the VM_BIND queue until the end of the ioctl

 drivers/gpu/drm/msm/msm_gem.h         |  12 ++
 drivers/gpu/drm/msm/msm_gem_vma.c     | 275 ++++++++++++++++++++++----
 drivers/gpu/drm/msm/msm_gpu.h         |   4 +
 drivers/gpu/drm/msm/msm_submitqueue.c |  58 +++++-
 4 files changed, 307 insertions(+), 42 deletions(-)


base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
-- 
2.43.0

