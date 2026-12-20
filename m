Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797804799;
	b=epc6DxSAAdIhJYvTxa+aFOmJTtp3+JDyGKcX0GxIcTzPZGyRmxJAuGmnGbZPwSiSFotE
	 yv7eARR38z2N+16veQmdIWk3TBLX3i9Qow0aGlnXX1XfRGg00lk94bT/3bvCyM8Xgu+pd
	 HjF64qx6BmStrcr4arSqU3nBJTAOIemuuRh75YGy60d6NBkHfWYJlz9id+ecSrFFnljxM
	 CrOqBVVduxZu4VFaC72nth0F6D03Xu0O0UoB37BH20HyizYvRrivHmJ0clZ2HvRDEmb3N
	 I7Qhigr+LlfEE3J76ak9KxFFSUm9+aAUrJgY1I+Im8TwgyQbrG7tbME7EhbUlKZ2O2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797804799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=UnwQBKiQdf7/UGFKhmnkgglEtEfRsUHrVtRohgERBdQ=;
	b=CBAL1gv3sCE9Ge4BqGqDMVWWl3x9ZESEzVGqTdxKGYUzimVsyKtLHKT4h0sYV7Rx1XU4
	 WmeKfx5EIU+FSwrn7Gz/76J4mSenYmSNpa+NUHl3sAj1U5KHK8sxUzHRFouZ6ZUjyPU45
	 lZw0lxKzhaJd9UrI0xKW+fvL6W7ZdfCwb1JVy22BGWeTqQ+0Sk7wdPreQC8adJWLrZMEx
	 PZaCH2VmKWttyK/gs3kwswDCIGeNl2xopofYDpPr7DCthBO1oV0s4t0nWPl7sC9OZntjl
	 QflxhYKw0haxneBUHLe40w/UGVjjt3KmCsmGOfV3vW9cDbgeFrtonptvlmEyrRFRXEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6MHVjCe;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD859606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD859606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6MHVjCe
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so1556146f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797804797; x=1798409597; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UnwQBKiQdf7/UGFKhmnkgglEtEfRsUHrVtRohgERBdQ=;
        b=x6MHVjCe9tBHa95oqYRHMBP+RLP+xo0SkyEhxjOizgL8KSYEVnDVFK2vu26rlQClHc
         BDnB15lElM2d2RSK7iayrJi15pwymIKIbSIYNFEDzQSQemY08jRggUNq/4ObufImcosD
         43pk/sSyJTi47ilDgEazWnb2zgqep+n/ZC20g+/ebXnnHTPg99MDXgaLBkLb42lyWMbT
         cLWrrmn4Jv/iSUzsTcSXsUWUOD6QkZ9my/qcHrDmqbfSoBvssjrOotN841ob4muWoIsO
         MLjodVS66YuRIGVAW+ZhKogItibu2Xuh65cZUvetze22KXkmbxUL0jA9EsgSHFbQvSb0
         vceA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797804797; x=1798409597;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UnwQBKiQdf7/UGFKhmnkgglEtEfRsUHrVtRohgERBdQ=;
        b=iTvrqoZRYow443UQQv1DqST8DRF8cK6mSpJXBpk71U6ZhvStKVSb2iUhQ46Vv9hMeS
         w0ZK43SlnU/M2Y0vmHsG1D9NuW+wM+Eh0GKitrgK2z6JJ3INYpZgZYnnl8ohcTRWpeJ1
         vHYEluzNaBdaaShdPz5cKUwHM2YX9+mYWAcBwzyirTyyjay0QLLNsHyMr9lf9aMzcGbF
         zGRmvpWOJ8YqGzpv6xTS7OUqj5YJKBNSUrBot5orNEu+wbBi0OzlsuJnMwophDhHu6ph
         i9VYEn9dDyknsifwv1cRwvwFCSo/0bE6fTi6NKK4m/v5IB4xypBzJP6/ltUYBzCX7KlE
         C7gg==
X-Forwarded-Encrypted: i=1; AL+hErH23SDJFlaHPVGQF0YG3qeoqNT/NOxZbC6DJM7Rt3A/lQDrdkGRdMLCgdxlFtyTzUAHhwBu+RPyQUzxA0o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPHZxZ22CRY1JSRvjQgAvL/QsGzbimmuzfmKwT0NxVK03Y50o1
	JlRqxlsQb2Sr2gPUOJ4yoOpgoIRMauYfcnF/tAmy1/7BwiIjIjhtLPMg
X-Gm-Gg: AZFdTZefnhU9hAXF4qrSI3z4yMJ9PnrI+1ZYulMGPKVWlRi6DOQnRENOiAzpeR6DO8H
	Cg26ZwTSlyrjq80XlvqvEbWMbjVIsB8V5Cu3+R94nP7gJ2QmOBl531nGHRJGEVVscklK4BfXaHL
	74Mor7BBO1HU+OvCQMlYHGaFQ2N1oNh6OznEwYpEeTmEd/SjvRNY9/Q82rkpCtrE2xZXxaEAnHi
	+rCulvtsxtk0QXtI0QBOI8ItaRnB9mgMI6wftyvi0B0Oow1sR6e32tYd0X6nOFlp5I4qhI9sDlp
	kkBTxHjwT1j2QIBhaR3rAtb8svHNEkKeRi7A3U6D1YeRK2nHW6pdF75RlgzmbdJOXUZqEwuh1ky
	HAit40APXX4XzLX8Xm1IQHEZw0juLvwdM+rzfHOyakESFmCVA2KOxEtDmhw1Q/pYP9scQQuS2Q/
	gFxQ85WFwcqoTBoMWlgPSJBWCK+FvYo0xEwljLCm05IgZ2evMSrVj0Qihyj67mEZrETZr8mZhMg
	MKoXc0/8vkPR5wdLQ8YZEMY02mSJuv/spQqU+mwufSg6DHSzxlexRGr5QFrEt/xVgMS1FvBBiDQ
	7ieGhfDLjZj3zHaQbuwD8SEw2GWYWXA7iQmcmBwVOCAAbjPG1bqSQq/3a6wC8CgR1WdeSE+YBRt
	idsbAGtBqT6tsRyC9ifzkUkkklK277PQeGZMBpictaCIbTG4H2QgUSPGtLPRnqJb8uKJg2OUB
X-Received: by 2002:a05:6000:4509:b0:4ef:d34c:b815 with SMTP id ffacd0b85a97d-4efd34cb9f3mr1265891f8f.31.1797804796945;
        Sun, 20 Dec 2026 14:13:16 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at. [80.108.121.211])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm13305442f8f.23.2026.12.20.14.13.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:13:14 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Subject: [PATCH v3 0/9] drm/etnaviv: Report GPU clock changes to userspace
Date: Sun, 20 Dec 2026 23:13:10 +0100
Message-Id: <20261220-etnaviv-gpu-freq-trace-v3-0-87db5bb351af@igalia.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XOTQ6CMBAF4KuQrq2hw1905T2Mi9JOYRIFbEujI
 dzdgibEBcs3mfneTMyhJXTsnEzMYiBHfRdDdkiYamXXICcdM4MUSiFEydF3MlDgzTByY/HJvZU
 KeQGYg6gzU4Fm8XiwaOi1wtfbN8flMfp+G7bkfG/fa3kQy/TXA+leTxA85XleGFWiVFqbCzXyT
 vKo+gdbzACbA+K060B0MlVLjE8XooI/Z57nD3+bLjkaAQAA
X-Change-ID: 20261116-etnaviv-gpu-freq-trace-52e421b3f72d
To: Lucas Stach <l.stach@pengutronix.de>, 
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Christian Gmeiner <cgmeiner@igalia.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3

Userspace that converts GPU cycle counts to time, like Mesa, needs the
core clock rate a job ran at. The thermal cooling device can change
this rate at any time, and userspace has no way to learn about it.

This series adds a JOB_HISTORY ioctl that returns the last jobs of a
file that are done, each with its fence and the core clock rate it ran
at. A trace event reports the clock changes.

For this a job must run at a single rate. Today the cooling device
changes the clock while a job is running, which can also hang the GPU.
On a GC7000 rev 6009 I toggled the cooling state every 200 ms during
glmark2 runs and got 25 hang recoveries in 24 runs. So the first
patches fix the event handling and the cooling device:

- Patches 1 and 2 fix the error path of the event allocation and stop
  the IRQ handler and the sync point worker during hang recovery.
- Patch 3 fixes the GPU state after a failed init and after unbind.
  Patch 6 uses this state to decide if the clock can be changed.
- Patches 4-6 change the order of the cooling device registration,
  skip requests that keep the clock and close a race with runtime
  suspend.
- Patch 7 changes the clock of a running GPU in a sync point between
  jobs.
- Patch 8 adds the trace event.
- Patch 9 keeps the last 256 jobs of a file and pipe in a ring buffer
  and adds the ioctl to read them.

Tested on GC7000 rev 6214 (i.MX8MQ), and with backports to 6.6 on
GC7000 rev 6009 (i.MX8QM) and to 6.12 on GC2000 rev 5108 (i.MX6Q,
FSCALE path).

Link to the Mesa MR implementing the userspace side:
https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/46538

Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
---
Changes in v3:
- New patches 1, 2: fix the error path of the event allocation, stop
  the IRQ handler and the sync point worker during hang recovery
  (Sashiko)
- Patch 7: the cooling device only stores the new scale, the next submit
  queues the sync point (Sashiko)
- Patch 8: compute the FSCALE rate without rounding (Sashiko)
- Patch 9: limit record_size to 4096, always return the oldest record to
  a reader that fell behind, document the order of jobs done in one
  interrupt (Sashiko)
- Link to v2: https://lore.kernel.org/r/20261219-etnaviv-gpu-freq-trace-v2-0-3cbae1b35172@igalia.com

Changes in v2:
- Patch 1: treat the GPU as in an unknown state after a failed init,
  compare the states with > (Lucas)
- Patches 2, 3: add the R-b of Lucas
- Patch 4: take gpu->lock for the whole init, for the hardware suspend
  in the runtime suspend and for the unbind after the runtime suspend
  (Lucas)
- Patch 5: change the clock in a sync point instead of holding back
  submits (Lucas)
- Patch 5: the perfmon sync points drop their own submit reference
- Patch 6: drop ETNA_CLOCK_BUSY, move the flags out of the uAPI header
- Patch 7: replace the clock history with a per-file job history
  (Lucas)
- Link to v1: https://lore.kernel.org/r/20261120-etnaviv-gpu-freq-trace-v1-0-445fc6eacddf@igalia.com

---
Christian Gmeiner (9):
      drm/etnaviv: Fix the event_alloc(..) error path on a failed runtime resume
      drm/etnaviv: Stop the IRQ handler and the sync point worker for hang recovery
      drm/etnaviv: Don't set up a GPU on resume that is not initialized
      drm/etnaviv: Register the cooling device last and unregister it first
      drm/etnaviv: Skip cooling requests that keep the clock
      drm/etnaviv: Don't change the clock of a suspended GPU
      drm/etnaviv: Change the GPU clock between jobs
      drm/etnaviv: Add a GPU clock change trace event
      drm/etnaviv: Add an ioctl to read back the clock rate of jobs

 drivers/gpu/drm/etnaviv/Makefile               |   6 +-
 drivers/gpu/drm/etnaviv/etnaviv_drv.c          |  21 ++-
 drivers/gpu/drm/etnaviv/etnaviv_drv.h          |   2 +
 drivers/gpu/drm/etnaviv/etnaviv_gem.h          |   1 +
 drivers/gpu/drm/etnaviv/etnaviv_gem_submit.c   |   4 +
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c          | 209 ++++++++++++++++++++-----
 drivers/gpu/drm/etnaviv/etnaviv_gpu.h          |   6 +
 drivers/gpu/drm/etnaviv/etnaviv_job_history.c  | 158 +++++++++++++++++++
 drivers/gpu/drm/etnaviv/etnaviv_job_history.h  |  24 +++
 drivers/gpu/drm/etnaviv/etnaviv_trace.h        |  67 ++++++++
 drivers/gpu/drm/etnaviv/etnaviv_trace_points.c |   9 ++
 include/uapi/drm/etnaviv_drm.h                 |  49 +++++-
 12 files changed, 511 insertions(+), 45 deletions(-)
---
base-commit: 078561e859fc2ad49dd792a5e8a96606664dd236
change-id: 20261116-etnaviv-gpu-freq-trace-52e421b3f72d

Best regards,
-- 
Christian Gmeiner <cgmeiner@igalia.com>

