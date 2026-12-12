Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797035672;
	b=dUle0ydeX2FoYeqeUSNXiPyiLrKP1DYzrAGOK9q6L2x7h8cwCGp/YTZ7gdtj99r471jf
	 qnjdGBI2Iehswzw8DGvFC/scVQJzA+JV+1qB/9bh+LRcwxRkZkUu2rjy5NUIgkT1knoTa
	 k2pdnDxJpBPGOsdT/oPImI5mXUh2Es66sjaIE4bHbOgRt5/NLRg4Ai2gNoB4nh/RHivny
	 hlZCvCtfsenqtrv0TCPz/u5dkIYraCZ9vTjGkEHKs02QtchWeWYARcYSP00dJ3Afz6m9N
	 dASno01x0sA+copsPIZe2AyVY+M946zWVvlzsfVDa5S8GS0Uy2lVevfKL2nnlm0WCzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797035672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YTFtxgKpNnuA9qtzEuuWQs7N+EHQdBCxQkWqH/fvev0=;
	b=pHJ4S01q6MmEgX277U/N5K45UmqQcq5x03YPjVNYbcy2m+3WdqDAvI74IYA+FP+X6HY1
	 WRx8UldHuzUHX52vWXcjF89hNP7mpZov6wVjpktmI/6PLZGpAVSRPuxZ2MXfw125y7Q9g
	 ime7n9CejWeUoXRmZhxrLas3J8mLST02dbd53nSi9B0odd00bX3BAYv++qyxdG3DpJZEG
	 y1y0kD6/yKMP6OoWXwv4ONEegLuENdryAxk0dL9/3jYqQPlwF7zeE1phODb5+jdHNkNWa
	 yCI4e7+rchRc6Xws9cFk0qfPWHQVQhMF55fFBp8+r0eIHFnCyXD7Wz1FigeSL51uKPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kjAf6vTY;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B6B606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23B6B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kjAf6vTY
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0aa5aba4aso1871175ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797035671; x=1797640471; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YTFtxgKpNnuA9qtzEuuWQs7N+EHQdBCxQkWqH/fvev0=;
        b=kjAf6vTYLLpF/jNV7TzO4lQr/LJbyA9v31UilZWFyQE5KfI0pGFRizi2qUbKYoraSp
         ka65h5eqH/D1BRiAjyQin0KESsMbVv2XB1gki4qAFAQvl2uj/iKdrRUklzNwcPb9bOLg
         urvH3gqHauQOpZwp0SFtc0nzT3uN6IpDrfYKTSYlIGGxlBuQi8Sgz0+UwdI7qyi2G0ff
         xpGTd6uw4WESNfplsz+qdBcHIS9vOJKpVQmDiz2E9BdFQk5qxfNTk3VsidKee/84zsod
         gz1b6iQ9yqTOfSZfwGMi8HGFdpfcApPVB2viFG07WhR3R0HCFlsTwXa2z28VceXxb0nr
         UPuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797035671; x=1797640471;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YTFtxgKpNnuA9qtzEuuWQs7N+EHQdBCxQkWqH/fvev0=;
        b=oc9I2jq4ZW58KZPnoe0q9xZOAvYrHioQpPcoWFDXRvwWXfE3IWU4g7nfNtnPAkPNMS
         XP1LdMTWTaRAz6p7+Ape6bIeOzNWdnPRcdLV/7dTwmjLxaK2ibhmKj9xbL73MTcsf1j0
         LBuhMdJmF+gp47uExRCfepyKwTmADN5cUlMvq4tRTetquwWrHXImIixt1OzXuCthAB8O
         zoXG39UfvUBXtMG9T+1XOM2AxXaqneYhi5hby4URVu7CEmlmV9pip5VjrFpag9o8YIRW
         Lalar1SYJM8rYaxoGhJmqJeKYRNQOlogLGBBESPKXYvvzW5dldEHL3ej6cv7qOCAlLoK
         06Pw==
X-Forwarded-Encrypted: i=1; AL+hErErgUPHRz6ClmQ316QZ8z0xhIddhicgYhieQVtcOhKzxF+N0m/ATx3U4LRlFnbN3DcCwS4FClcVrDf9D70=@vger.kernel.org
X-Gm-Message-State: AB4q+uELr6GrqyQJBok7kzrKfiuCON3onhYDThcY/DwzONJE5r5LUPe3
	sBb156nc5FBRDbbshfFpVnM0Gd3gxwzJN/2UzAdbpFin1oRRn16b8iYE
X-Gm-Gg: AZFdTZfMD3V72ED3ggItWAlC8tNw3Djti+ArkBj5UQyrGrwbCXpaIMlYRpkeZ9VnjYt
	ju/5/7Ng1Wpze3Vc1WLb/cULsaLd6P4R6UZ7WjhuTkKVCtKBM3yIyb0uKUVYdL4EF1Ld2dFHJU7
	lkhrdKUz8z39G1DnwYE1VOcNj2PMX/46eaV9hwtQeHpHA/cX4HNg7+4bcGP+lbkpkOxyhQwTbr3
	g2nJs99JNOnovxW/D+D1XU0AFvwGL8Q8CaQC4QGfq1tucE3hwjLQbQgGdFmpP7ONWxd3T36N+oE
	TQkYvO2iJSoU6vJBCKysXEI28Ix5NHJy2Cle54gtDArdatgsirEf6LWNK34YQ4cUm1q3mvSaOns
	KAcEKeU26f4cmd2lXq8smUtR4O2ITCdPMOJEyG24YKB3R18joNDsoW4rMh240kY9WwxZzEYsIVe
	EP4DXWsCTkk0oEtPxUA6g6pvrTCXba5Y1sOFaeWd853RTouKhGuuUweObUJ83YuGbkVUTfI4Xj6
	xNwmXm/Oq5qs5/X39XoCc5DhUvqmKPNcVfgXT3AaBUvFWgCsxeJgZ+sgi5gaMBfl0KLd9w4jI1P
	SXNs9uSxmc+nJTlKgf8/IYughYVj+MUrG4gllQ/z7XN6+vpIhvwBBI4EYKyyAhAfGTyWbWmAEhw
	/8Qg=
X-Received: by 2002:a17:90b:3c09:b0:3ab:a188:b898 with SMTP id 98e67ed59e1d1-3b8c939a39amr4739522a91.2.1797035671313;
        Fri, 11 Dec 2026 16:34:31 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2a3606dsm2714396b3a.54.2026.12.11.16.34.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:34:30 -0800 (PST)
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
Subject: [PATCH v7 0/4] drm/msm: Fix VM_BIND job, queue and entity lifetimes
Date: Sat, 12 Dec 2026 09:34:19 +0900
Message-ID: <20261212003423.999-1-arpe1618@gmail.com>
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
pins, and mark the VM unusable. Patch 3 keeps the objects of queued
unmaps pinned until their unmaps are applied, as the fence of a killed
job no longer keeps them busy by then. Patch 4 has msm_gem_vm_close()
destroy the entities of the VM_BIND queues, closed or not, before it
tears down their scheduler, as the final put of a queue can come after
that.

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
  after J2 has run: the pin that patch 3 takes for the unmap of V2 is
  released when J3 runs. v4 caught this by tracking whether a map had
  been applied. Attaching the job fence to the VMA, as Rob mentioned,
  would let J3 catch it. I can send that as a follow-up if you want it
  covered.
- From Sashiko's review of v4 [2]: when msm_ioctl_vm_bind() fails after
  queuing an unmap, the job is freed without applying it while its VMA
  is already closed. With patch 3, the object stays pinned along with
  the reference that the op keeps, so the shrinker no longer frees
  those pages, but they stay mapped until the VM is destroyed, and the
  object is leaked. When the ioctl fails after changing job->vm with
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

v6: https://lore.kernel.org/r/20261211154649.1780-1-arpe1618@gmail.com
v5: https://lore.kernel.org/r/20261211092939.789-1-arpe1618@gmail.com
v4: https://lore.kernel.org/r/20261118020716.1698-1-arpe1618@gmail.com
v3: https://lore.kernel.org/r/20261114141851.134290-1-arpe1618@gmail.com
v2: https://lore.kernel.org/r/20261114081902.1669-1-arpe1618@gmail.com
v1: https://lore.kernel.org/r/20261114062541.2001-1-arpe1618@gmail.com

Jiwoo Kim (4):
  drm/msm: Mark the VM unusable on VM_BIND unmap errors
  drm/msm: Release the pins and ops of a killed VM_BIND job
  drm/msm: Keep the objects of queued VM_BIND unmaps pinned
  drm/msm: Destroy the VM_BIND entities before their scheduler

 drivers/gpu/drm/msm/msm_gem.h         |  12 ++
 drivers/gpu/drm/msm/msm_gem_vma.c     | 218 +++++++++++++++++++++++---
 drivers/gpu/drm/msm/msm_gpu.h         |   4 +
 drivers/gpu/drm/msm/msm_submitqueue.c |  58 ++++++-
 4 files changed, 267 insertions(+), 25 deletions(-)


base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
-- 
2.43.0

