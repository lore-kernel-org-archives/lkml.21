Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398856;
	b=HXIfcWHfWhfwJlhrHm25pPN9KRWubjJ+Wmiq7wIyvva2REKtm0kiN95e5ws1EVOjjJ5I
	 Q3wieihtxMpfeSUYF02GL2ACoF0YVELv7S8Qdi9SXOXTLY4Hy/e5OfcsvNXfgnW9Eg0RY
	 yGs9ZrNDiZXwuMM11qkrWt4ntdyFXXCHcHiSnkUH9WXSsi8vX+Y2iCRgYkLYetlXJQ2I0
	 dD2aZc0b58np4DBxrCi0Jk4fu2XKxDfNohPfWqev1PoBrLeUt0IbIjKNoWJf9Di5Gaqtl
	 P1xac+L0wpWCiR5gPQPKlLVqVG5SfIHe1EOcFkZCkV0/QBRY7PAjfVEuZyxwHCr18JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=evcOy5OGC/Zmi5HMGUCMNm8YHd2X3Mb3O3cDMTFtWO4=;
	b=CGrOMzpHLvX1I1VxT6zYe91HJcujGAlhm6EKtRb/IkL318gK+QrDmDXyh6WRjXTJDCct
	 8lbtcM2xFX2bRwk2XNMD2aiCTvsQKTSExrl8XP8gnyF3IhEpTE7oR7U3njdn6fyTiUINl
	 anAtW2m/evTQnUJQzJXy3yoBFdCdfeXh4mP8b537uVD+S5rElC527N5U5MKxhtGOBDb2L
	 A8jHOZLGOxzXjpFMkTxNKz3V8X3RgHAJDukTvtHF5rToycgCSuYilwuUu/VLpjcNjZP6C
	 SD4kYf3B5YvUs47MgMr5PmJMWF/CYdrgdoJr1fQxjbFH1/XWsCEWc/tyYZQANrlOfRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yfLWatP+;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B322606A33A
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B322606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yfLWatP+
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so494274a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797398855; x=1798003655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=evcOy5OGC/Zmi5HMGUCMNm8YHd2X3Mb3O3cDMTFtWO4=;
        b=yfLWatP+nsEjjagvSfRFSX0KUbS7zguS97PjjERD6C2QS6NbBDMYGJGih3yotfI3UM
         DP2wzEcJl4tcoGDZMpeBbqXK0nMP9/9ldMap3KNkQUk1kj05DgtyngGxha0wSSkV3gZZ
         T21SpEX2IryC/PvWngVxpBj/Ry4g7vFWWA0x41PbW2rGHXKjPPj81y70uSQU7V1VjslK
         6aRHof+cOSDPINFCggHmajiv0WSkIHgWgR0Jd8swBMK4cmz06VoxXw75AFMzPHd5ms6H
         OoFx7/WyNAjra0YyQmtaW42ksl+3nK9FYI/NCoojru1+YKoE82qaEbeMWQ5QLTh/zJIJ
         OzNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398855; x=1798003655;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=evcOy5OGC/Zmi5HMGUCMNm8YHd2X3Mb3O3cDMTFtWO4=;
        b=wOJn1DnvgEk9gTr/papWVPvmsOZHaz+WU1c1p8Acuy8PMP4rQSxM9FM1GSwVs6PmKS
         rkFbpXkwXAvdgIihuz7latlHYjMMScQjLZWkt6zsEnmdYbrYrTCbQFLXpog+BuGFza+w
         ofID0kuAqpRcu28G9n4cT9iH1KXrdDUaLVqBxD3i27HwmWCkbu9cNVs1D+3ad/gGenGA
         UGkpF4vKBzCQsoMI9afQ5XfnxEZ+px7h/8ljOYSqT7kRxAPqNxGX8MrISFflocqA5R3S
         1XnOwyH/WzioALMOW3lNZuYrtTJzpwTDStfWP2r83cidVK2QVyIqybM/WpO+0ntuYHb8
         9M8w==
X-Forwarded-Encrypted: i=1; AL+hErH72SdXO2tq1dDwmhSm06/kvOoCGb1lmNbPOqchuqVF59/je3b+2WqjcDD4Nio65JJOq9FtpdOiITbdWfE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGKSYdbPvID7FzeUKeeOFTu5D55xx3BwlWeWTCxLnMq3OODazJ
	6fifGSm3SIhjPXDj74czIGN1m323IiUQKFav6imJMLrPMRROTm2bGjqrOSuuYw==
X-Gm-Gg: AZFdTZdZX8FjGryByOt50WNRmnBQYr6NRaYozqQ3XyiKjFL8qQhEWU+oTdEgPasYNGk
	KrjVVoobO68OXi5p3HdtEcpWNIq6EtS5nD9/BkLpxo9gn0L36zwhmqZPlKda7fJQ60GZZlTyM0A
	VmJ5qk+7CjicIxVDDizEI8mYubfZcuPCUq7Vgc9PrSgfh9LKhGZCcRPSYnHwbjsmlcv+Uf3XIyE
	XHi09rKHQs/lseF44mmgoXzuhUKpO5waaOsmRFaSk0ICBWA1IuTd7NqmSASY1YUKwDmqRYeCo/Y
	u483kdj9OYFj7kdfQPbKlc9jDEt6uhZd97mKsuBCNdtV0M06SFScPADWn7JkPPZ4X0ywKdgAvgI
	s9e3H2HDN/YxffJZuDN87efMo5nx5LkKpYv/qYMdCoraLuyTzKdnaH9WuE+9lLxCnBhq4EGGrmH
	Bb2uhnWIJo94/EABi8Fifr3T05JoEh6i19ZuFl2A7tFYdHkmKA6M7NqnhilSuXQzfQhe1Wv+R+m
	x7OQ4g661HdSiMWPtzYzaqdAezIpIdxdd6K3oymk3EjPk5vxC8d3Pn8Ha6q05G7lXyIV/VoY4hk
	d4TP7ZuoWPJgvmLj/0JUPMri5hl3LsgGqOA2AuAe55RyOOPsAUIHxklqepQ05wZfG0bz7G32fwK
	2nsWGYC2RX7FFFPi/
X-Received: by 2002:a05:6a20:98a3:b0:3f9:b55e:10bb with SMTP id adf61e73a8af0-42831bce0f5mr945147637.87.1797398855226;
        Tue, 15 Dec 2026 21:27:35 -0800 (PST)
Received: from localhost.localdomain ([2402:1980:c2e1:5b12:1c5c:aa80:12b8:7870])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm1159236a12.26.2026.12.15.21.27.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 21:27:34 -0800 (PST)
From: Dracen W <dracen1111@gmail.com>
To: Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	=?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
	Rob Herring <robh@kernel.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Dracen W <dracen1111@gmail.com>
Subject: [RFC PATCH 0/2] drm/panfrost: add SUBMIT2 ioctl with timeline syncobj support
Date: Wed, 16 Dec 2026 13:27:00 +0800
Message-ID: <20261216052702.79263-1-dracen1111@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Panfrost's existing DRM_IOCTL_PANFROST_SUBMIT interface only takes an
array of binary wait syncobj handles and a single binary out_sync
handle, so userspace cannot submit jobs with 64-bit timeline syncobj
wait or signal points directly.  As a result, panfrost has remained
without DRIVER_SYNCOBJ_TIMELINE and Mesa panvk on JM GPUs (arch < 10)
currently masks out VK_SYNC_FEATURE_TIMELINE and emulates timeline
semaphores in userspace, while Wayland explicit sync
(wp_linux_drm_syncobj_v1) also benefits from native kernel timeline
syncobj support.

This RFC proposes a minimal, incremental DRM_IOCTL_PANFROST_SUBMIT2
UAPI modeled after drm/panthor's extensible sync_op design:

- Patch 1 factors out BO lookup (panfrost_lookup_bos()) and job
  allocation/initialization (panfrost_job_create()) from
  panfrost_ioctl_submit() with no functional change to legacy SUBMIT.
- Patch 2 adds DRM_IOCTL_PANFROST_SUBMIT2 (0x0e), struct
  drm_panfrost_sync_op (16 bytes, stride-extensible via
  copy_struct_from_user()), and struct drm_panfrost_submit2 (48 bytes,
  reusing panfrost 1.5's jm_ctx_handle), unwraps container wait fences
  via dma_fence_unwrap_for_each() to preserve drm_sched deduplication
  and pipelining, pre-allocates dma_fence_chain nodes before
  panfrost_job_push(), bumps driver minor 1.7 -> 1.8, and advertises
  DRIVER_SYNCOBJ_TIMELINE.

Relationship to the 2021 batch-submit series & RFC questions
------------------------------------------------------------

This builds on the motivation of Boris Brezillon's earlier 2021 series
[1], where submit queues (4/7) have since been superseded upstream by
panfrost 1.5's JM_CTX_{CREATE,DESTROY} ioctls.  Rather than bundling
multiple large UAPI changes at once, this RFC intentionally keeps the
scope focused on timeline syncobj submission while keeping the struct
extensible (sync_op_stride + reserved flags).

Before sending a non-RFC v1, feedback on two UAPI questions would be
very welcome:

1. Is a minimal single-job SUBMIT2 ioctl (reusing jm_ctx_handle and
   panfrost's existing BO handle list) preferred for JM panfrost, or
   would maintainers prefer per-BO access flags (READ / WRITE /
   NO_IMPLICIT_SYNC) and/or multi-job batching folded into SUBMIT2 so
   we do not need another submit ioctl later?
2. Is bumping minor 1.7 -> 1.8 and gating Mesa panvk native timeline
   support on driver version >= 1.8 the preferred discovery mechanism?
   (Note: if another pending series claims 1.8 first, this can rebase
   to 1.9.)

Userspace (Mesa panvk)
----------------------

Companion Draft Mesa MR (2 patches: drm-uapi sync + panvk/jm SUBMIT2
and threaded QueueWaitIdle support, preserving legacy SUBMIT on
kernels < 1.8):
  https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47491
  Branch: https://gitlab.freedesktop.org/Dracen-W/mesa (main)

Testing
-------

Tested on Xiaomi Redmi Note 9 (merlinx, MT6768, Mali-G52 r1 MC2 /
Bifrost v7), Arch Linux ARM aarch64, Linux 7.4 (base verified
byte-for-byte identical to current drm-misc-next):

- Standalone DRM_IOCTL_PANFROST_SUBMIT2 UAPI test: 30/30 passed
  (driver 1.8, DRM_CAP_SYNCOBJ_TIMELINE == 1, 16 negative validation
  cases covering EINVAL/E2BIG/EFAULT/ENOENT, and 7 hardware Bifrost v7
  NULL job submissions covering stride=32 forward-compat, duplicate/
  out-of-order signal dedup, timeline chaining, and HW DONE status).
- Standalone Vulkan 1.2 timeline test on debugoptimized panvk
  (assertions enabled): 11/11 passed, including wait-before-signal
  triggering VK_QUEUE_SUBMIT_MODE_THREADED + vkQueueWaitIdle(), 0-job
  multi-wait merge + point-0 skip, mixed binary+timeline+fence,
  VkEvent trailing empty cmdbuf, and 50-iteration stress loop.
- Wayland explicit sync rendering (vkcube, vkmark, 1080x1080 fifo,
  glmark2) verified SUBMIT2 (0x4030644e) + SYNCOBJ_TIMELINE_* active
  via strace with zero dmesg errors; unpatched Arch vulkan-panfrost
  26.3.2 verified backward-compatible on the 1.8 kernel.

Note: Patches were prepared with AI assistance and manually audited
and hardware-tested on Mali-G52.

[1] https://lore.kernel.org/all/20210701091224.3209803-1-boris.brezillon@collabora.com/

Dracen W (2):
  drm/panfrost: factor out BO lookup and job creation helpers
  drm/panfrost: add SUBMIT2 ioctl and advertise DRIVER_SYNCOBJ_TIMELINE

 drivers/gpu/drm/panfrost/panfrost_drv.c | 461 +++++++++++++++++++++---
 include/uapi/drm/panfrost_drm.h         |  98 +++++
 2 files changed, 514 insertions(+), 45 deletions(-)

-- 
2.54.0 (Apple Git-157)

