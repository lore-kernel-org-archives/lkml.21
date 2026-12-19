Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665954;
	b=tub1j8gKSoZvVhOHXDEdlMtt8QOMQ3aml5T4aQDVOI9x5nN7U5M5Ek3UAFeflJMIj+ja
	 GPwFNfiD/VU+0kwU4OkctlwdlRmBbZw2JiOOqdl25jkyc7vlKhkIAlqoxCUi7Kh/VohjU
	 fwhYwmffCPIEyxaPnQ3bGqo4OQjk6TP1rBffb0DM7HxkijgZig3PeEAeOuWH8S2gAU/Dm
	 oD1yxezw1zypYKvCnwWnqBt2J5E8+AjMq9C+rqZIiTsAvAYH7moLBcpWteSzV16ibZLGJ
	 UyLUusy2dBIgymyRZeJt3d9gDUr3QdUQ+Nm3wk71A1YdeZ7FRvxuD4etroX27PrSTwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=kKnKwhRyYEXf2GNlyo+miRXcwUirSBDvwIXN9ln2Sks=;
	b=4zoMGMz2mUJ6rj9qyXk0oRurwhKyGu0r48rsFGNghd5fYQgcskkfebNp1vHfUygLyZMp
	 924y8Ch1wzApyFP3Sx13SiM8Z4d/7AvYCsNgLr/6rHTdsCHh7eh9H0NakGL0ruZvTHbT5
	 DZ34mMzzE64fRqZc1nRq+/sNDsQ7rQyaimDvHFBCWEfdbqEcjQebvdV8aHL5ikAS4aKhU
	 StqRNLGTiQOy6mg+EiUmABH0y92RXzBkib2CIgVCWSUodD7WWSrfauseInlEkFoXtwVrj
	 lMyHqKdkjNAmVB7O5CtrI6ldaPU3QqGOjbsOjfbjK3NVLLVdcAlwRL2PWjWSkgWwc0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MS7yiQ6J;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF993606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF993606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MS7yiQ6J
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f05bc71e01so15963105ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:39:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665953; x=1798270753; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kKnKwhRyYEXf2GNlyo+miRXcwUirSBDvwIXN9ln2Sks=;
        b=MS7yiQ6J3n/8y+q/4gwOcYXJ//p8K7kkJPupySe2W2t++q+quKbQOUezD3rHcgxGB9
         7eRyjVorFBHQfu0ilxM/kkitV/YkOsi+/mEXS89x01l03+27CBQ1X3Vlr4XbAImwTovW
         AC92oiTCubz/SG+ZoMHmKjQ9mg0HSP0TnqVHFs2XyWhVaw30kso+8uvTttktus4zwpZ/
         EmwL0O9MgMBl25tFhrPa6NUcWaEx/gavvgLxkxGKxkpTnNZPW2/sVIdKTxgVTYB5WnzX
         T9F5QVcK56giMZI806Qu9Rts+mI3sUyiXrWX51d2iPuSU2XN8PAnW1B1N7uVxzaPA2Lp
         xvCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665953; x=1798270753;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kKnKwhRyYEXf2GNlyo+miRXcwUirSBDvwIXN9ln2Sks=;
        b=b9oAPm+OZ5UDofPS/5P6rcPNmwXkLNXvWS/YAoZWUaKtLf4ZDMIymIK1eU/24VwRBe
         2JikRD6W87Fgp6pKvt9Sopn+LqVsVfV5UYA2ZKkX4ctMTF4ODFzgs5FV5vzXeObm15hT
         NTP11nyqCfhuXZllubC2CNF3sv/jwYYvUNcGxUMtXykyGMLfn6DHn++72X1W/zkUSKVf
         36p3veLT5SgzhBcNw8rpjbadbLaVAItJeo5etSlZCfLSG3c8thZ7Ij5e7gTLGBzUklWQ
         GtT2AGeXDrfzqzc/OAPMcvuKLZat61oECWEAfJUZp1Pf0S9hK743eO+n+ZKi/Z9LkHgv
         BS3g==
X-Forwarded-Encrypted: i=1; AL+hErF/r0Xxum1R+qCW4WAgUMtiZDeHb2nAOE97yOQKXcF4r+r/NCixDyV8H0RR9bfVy0R8a2cT4TzQhMDibSc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8z7hwlZ2zxxU2MrEhSxTIahwUY2tbhSvAOselQTGZKisAASv6
	inqRaiQ8CklJ51pTJ2ae8QSXRNVcQE/i6JxVKAccWw7upipqIlr92Zdc
X-Gm-Gg: AZFdTZcRItL2Yv8kfA1OpvDrDPRjV+x3x19T9r5fda0+TtFubnxaUIdx3U31xNIu5gc
	2SZJlXYx98QsVMFafQK7xPv/hVAxdvngZdJhBi0ibJHQbMEWB/87OL0MCOYPr+gjiTjjOuNssOL
	vOGABa3OssZAja+h/NzjcN7l11v0YGlC4GHN2jz5EZKXPtNl4m/POYgS4UfpzQDPOytfwumYwpP
	K1Q8BlCAtoqoncZTn9bO43icVSZgnfaCMzm189q0Smzdr6UurYnzYNqEbH/ajrhXxg6l1rP94PJ
	6cU+EWwFP37JVDEqvEaBYskG+ddfk7dT1tGF4IF4gSlkha8MSwTQhCPH8Uwfa+B4Bl3M5fo8XN4
	pMuQs4qqAqW4itlHDURdxskX+af4cD2RbdVZ4prvGtmidNhpBNAmjbJJBTm1OrH+cfaVB9hOLlr
	0VPfGKH3hKA4WuYef4HDO5WqwMLKmq7B3jrsRfXOpS9DZz8iJesjhOfjsoad9f2QAfH4KDgZn63
	j+LsyN3C3xx6X6/DAuWljfLMb4t4vbbpZ2GflRhe3wgP7or14ju5/EI2NX4tZrMskYbgc8LfXdd
	J3F46Gxz+WlSve7z/2REbqlz3OOCe61UiUYOy4ovRN5o0Uk=
X-Received: by 2002:a17:902:ecca:b0:2f5:96ef:d09 with SMTP id d9443c01a7336-2f596ef0e16mr4208685ad.4.1797665953254;
        Fri, 18 Dec 2026 23:39:13 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm4256515ad.30.2026.12.18.23.39.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:39:12 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Subject: [PATCH 0/7] drm/imagination: Fix and consolidate the VM bind paths
Date: Sat, 19 Dec 2026 16:36:05 +0900
Message-Id: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOUzJmsC/zWMwQrCMBBEf6Xs2UWTQor+injIJlu7QmJJ2lAo/
 XcTxdu8YebtkDkJZ7h1OyQukuUdK6hTB26y8ckovjLoizZKqyvOJWEJSBI9lh7nxDPSYMiPgzK
 98lCftRxl+1rvjx/nlV7slqZqC7KZkZKNbmqVTwGDZHf+B4y8LXAcHxpSP4WgAAAA
X-Change-ID: 20261219-pvr-vm-bind-v3-prep-b76bdf71631d
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Matt Coster <opensource@mtcoster.net>, 
 Sarah Walker <sarah.walker@imgtec.com>, 
 Donald Robson <donald.robson@imgtec.com>, Sumit Semwal <sumits@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Brendan King <Brendan.King@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Sashiko <sashiko-bot@kernel.org>, 
 Gyeyoung Baek <gye976@gmail.com>, Jiwoo Kim <arpe1618@gmail.com>
X-Mailer: b4 0.15.1

The current bind paths do not separate allocation, application and
release; the three are mixed together. This causes the following
problems:

- Bugs:
  - pvr_vm_unmap_all() endless loop (hang): it allocates on a path that
    cannot fail, so an allocation failure makes the unmap fail. The same
    VA is then found again, and the loop never terminates.
  - Three UAFs: a page table sync outside the lock, an MMU flush after
    release, and a VA unlink before the flush. The GPU can reach freed
    pages through its TLB.
  - Others: a missing flush for maps that overwrite existing mappings,
    and an unlocked GPUVA list update when a map fails.
- No asynchronous VM_BIND: its upcoming run_job() is in the fence
  signalling path, so it cannot allocate, release or take a dma_resv,
  but the current apply stage is mixed with all of these.

This series moves allocation to the front and release to the end,
leaving only the application itself in the apply stage:
- create: does all the allocation up front.
- apply: only updates the page tables, syncs them and flushes the MMU.
- fini: only releases, after the flush.

Patches 1-6 separate the mixed parts on each path, fixing the bugs
above, and patch 7 routes every path through a single pvr_vm_bind()
with these three stages.

- Patch 1 separates the sync and the flush from the release and moves
  them under the lock. (two UAFs)
- Patches 2-3 switch the GPUVM to immediate mode, so that map and unmap
  no longer take a dma_resv. This also fixes the unlocked GPUVA list
  update. They are taken unchanged from [2].
- Patch 4 defers unlinking removed VAs until after the flush (UAF), and
  flushes maps that overwrite existing mappings right away as well.
- Patch 5 splits MMU op context init and fini from allocation.
  (no functional change)
- Patch 6 turns pvr_vm_unmap_all() into a single op that does not
  allocate. (endless loop; supersedes [3])
- Patch 7 routes every bind path through pvr_vm_bind().
  The only userspace-visible change: VM_UNMAP returns -EINVAL instead
  of -ENOENT for an invalid address or size.

The VM_BIND ioctl, the asynchronous mode and sparse mappings will be
sent separately on top.

[1] https://lore.kernel.org/r/20261108-pvr-vm-bind-v2-0-730103d2cc9a@gmail.com
[2] https://lore.kernel.org/r/20261011-pvr-gpuvm-immediate-v2-0-744ddc6644c3@gmail.com
[3] https://lore.kernel.org/r/20261212-pvr-unmap-all-loop-v2-1-e1a86e3d491e@gmail.com

---
Changes since VM_BIND v2 [1]:
- Drop the VM_BIND ioctl, async and sparse patches (v2 4-6/6); keep
  only the preparatory patches.
- New patches 1 and 4: fix the bugs Sashiko reported on v2.
- New patches 5-6: fix the pvr_vm_unmap_all() endless loop (5 is
  preparation); supersede [3].
- Patch 7 (v2 3/6):
  - Move the sync and the flush into the apply stage, under the lock.
  - Route pvr_vm_unmap_all() through the same apply and fini too.
  - Drop cond_resched() from the op creation loop.
- Patches 2-3: rebased only; no logic changes; Reviewed-by tags kept.

---
Gyeyoung Baek (7):
      drm/imagination: Sync and flush the MMU before releasing bind resources
      drm/imagination: Switch the GPUVM to immediate mode
      drm/imagination: Stop locking reservations around map and unmap
      drm/imagination: Fix UAF of removed VAs before the MMU flush
      drm/imagination: Split MMU op context init and fini from allocation
      drm/imagination: Fix pvr_vm_unmap_all() hang on unmap failure
      drm/imagination: Route map and unmap through pvr_vm_bind()

 drivers/gpu/drm/imagination/pvr_fw_meta.c  |   6 +-
 drivers/gpu/drm/imagination/pvr_fw_riscv.c |   6 +-
 drivers/gpu/drm/imagination/pvr_mmu.c      | 165 +++--------
 drivers/gpu/drm/imagination/pvr_mmu.h      | 123 +++++++-
 drivers/gpu/drm/imagination/pvr_vm.c       | 447 ++++++++++++++++-------------
 drivers/gpu/drm/imagination/pvr_vm.h       |  46 ++-
 6 files changed, 455 insertions(+), 338 deletions(-)
---
base-commit: 3e35b724b6b352cc8c251014306ed73a968f38f4
change-id: 20261219-pvr-vm-bind-v3-prep-b76bdf71631d

Best regards,
--  
Gyeyoung Baek <gye976@gmail.com>

