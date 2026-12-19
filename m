Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716362;
	b=YXKgoQ4qT1m715uIJAw6+MY1PLIHVIaseSr9cAj6h09VHhGBrcdCvxs0Ltw7LRmNOaBp
	 AZz+BQsaT0alRSdM3lDN9G7moSygkIPCSNfSbG2b8J8JrgLwB8MiMS0dhsicC6TwBXo5n
	 9aTWcYoIZK3MouUU5qlzyOrWTFwIMvdKL8GQn15agxlosEi+MW88jCcsSUxFhQSeA0POr
	 RW+pa9Hw/afINkBU70wCL73jwmQckSfRMiLIYWMovSuMnQV1p+PRTmRAF+6+WvHdYRwjv
	 5zgTAJdLNu4i4IZK/xSNxhvvx+Nij5NLvDn/cqjnG0MyX2lZBz122MGNg0fcFGuwdUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=ke60B+Z5PQ9xJByI3lLUY1nAbLDVeLRL20I+y3KPsCA=;
	b=hkcaXmv1gUWXDq19bAwkKovSsLNECuiIQQZVWUEiq30RHccjtVq6fgkW+3NXEnBoV/E8
	 L1G6jS87CZXTWYSNsrElc2LDegMrNXgfKgwESRBbnE+sVTbgXYHI6pKW+00cFH+9rbrdk
	 XLcmn/N0XdJLRX2/f2g/wJ9imAWto70yxcbP4N2cq7iMFDF4FF0Nk3NKXAO9/LYd8fgIp
	 oKJHGQ+dtDdULcwzbCoPDSUU0O592/DcT1pAO5ynFK7tc9C5Ft4BVSZX+5qDxa2SHfL51
	 AvhBO7o/CrtQFbVQBvgqN8s2Z7vzBtcQMiklZNBP6A8Pbd08SFMWGGHaz8ga1HHKr8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nh+Dhnsc;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7BC606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D7BC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nh+Dhnsc
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so17081095e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797716360; x=1798321160; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ke60B+Z5PQ9xJByI3lLUY1nAbLDVeLRL20I+y3KPsCA=;
        b=nh+Dhnschj4hJ18gLuns3ZurSEsJV/tYhQucsqGTwDIvHzohPt8swmgGOMBg6X6J7q
         qZ07ZlsBOu0N46Od1jtUvbmIqIJxm+VUqAd7o5keJNX8txd1uFpJ4syKYl9iLPcEKYKR
         edXWWx69D8jSVWfVjr7LHHRM2p8jtrcYAi5uK/Tm0zUxNQThV0+mcqiWsRhocWwYbosO
         Dzm5b8pESgE4KjeD3VzZidcp9AViz/N8EzTPODsjLGwggVjuoT6E2u3mr+DT3fV8NgB5
         5XC4g9j9CcR8CGAQLNVsLDn6LSo32uN8bRDggXcExXhb/cXnySW/KdUbEBMqa6QnwLNi
         l8Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797716360; x=1798321160;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ke60B+Z5PQ9xJByI3lLUY1nAbLDVeLRL20I+y3KPsCA=;
        b=ucw7l3XegREQj8ckOWVINp85KHXkGBxJoMtO2sWxKM8pRD15gzlT3cbDlAZ2RIz9aN
         jZDT91VQVlZqEkHV9UuHGN6MCjvfRK6vsN3qnNDZ8nzcpuxLfy885wZtCpP+gkTA49vg
         B2HczkFqn2pMCboCP/KEmdU8x7xSQ049bYb1ypl5nN9Dzt/4nZXmJqqTt15CHX068lsb
         07IN2w3lXqZdUh6ebgCuhADYcmewOngWM9Rx8HJklDwMUVnD+OH0obEzflqy6/n7YwbP
         By8XhOZTM88c5kfWclgw/DvFtnJHXPwUFkwbWA4hyf2ttWo6TycuIlG/Uem2c62J9DWj
         vElQ==
X-Forwarded-Encrypted: i=1; AL+hErG2I5hbd/DJoeUTvXf3S76EVHddVNGK/4itNO42l3e8Jb8p3TKlKIS0KuYSVIcnQ9lHwh8j4yuh/KLZmD8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbDMvLsPqe67kdMh0K+gIGUjT0Eo40/5JDj1DkPhOftxel9AAQ
	7TQmB9Pl9j81imyRaHHdzCPC7SpsQ7spBYJZEbPHG58fr1F/LAQojtAiDdD85WGb
X-Gm-Gg: AZFdTZeELnTMchgKwLw7yDxaPczz6bONfTj5fl+dE0SIsuGfThADenK8g3P49uN0PR5
	fJQ4dO5XNO/+xDDrLpVjIJhcc+gZL54iFhY/Rqw6k1hZdJQG+8gNZ8Gn9R0KLmQP+r0AFAiQNw9
	OAZZTinAr9Xofp5DnWbZyjVqHWZ6AuKkFNvqoVnbHKU62lPbIJHzR/4dYo8fZxBjYT8HW1/zNof
	mDJujUM1FHsneqHh+d1Fvh1/hfOm+0XzS8bBkjnjVxSONeyR5M2AcQWxAHfvSPkK3OZ73XKwHfw
	Xv/oMFhx6yj1xCF9nyH0dPFgtmpL1azyG8zn7uAJXo1RibI4C1ebb3d34pZnrrf64BHYX5Lt2fO
	RWzv2sfBJvTJfmIfXVKK8p/OPU53Zo1d3BZqD0k3WsSbyXbOWJNwCfz8VeShS2mfyNWEmGiNrFR
	/AFQx16+V+V3cwYCrLDb9KlP+mj58IWj+w8UTkaXadJ/LKiDTiBzjozkwkiRPTYfZ1sOWWxmuCR
	B2uVqKLp2WQRQtWyCQAM7NIFFwRyg4QZ/dpf+Rt9XjMb5YYAdLkYqByivXV9SeN7GsMTiC2rwxN
	eGesltQ8NXvJ809vcvAMOa+SIjuXM4VABJQWV+13y0f9i3V0Zwwe0a9RIeaZDsdkc4i+d6e0eFk
	FcdhyaLvCggLyxnuRYcXFzetDx8ZXscFAPmkEzMqSA9XrckCL15ORrmMGU3eC9NulbiXhxYWx
X-Received: by 2002:a05:600c:34cc:b0:4bc:6f51:e8cd with SMTP id 5b1f17b1804b1-4bdb24eeea0mr43854965e9.1.1797716360312;
        Sat, 19 Dec 2026 13:39:20 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at. [80.108.121.211])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed232sm85790225e9.10.2026.12.19.13.39.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:39:19 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Subject: [PATCH v2 0/7] drm/etnaviv: Report GPU clock changes to userspace
Date: Sat, 19 Dec 2026 22:39:11 +0100
Message-Id: <20261219-etnaviv-gpu-freq-trace-v2-0-3cbae1b35172@igalia.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNwQ6CMBBEf4Xs2TV0BUw8+R+GQ223sImCtqXRE
 P7diiaePL7JzLwZAnvhAIdiBs9JgoxDBtoUYHo9dIxiMwOV1CilGuQ46CQJu9uEzvMdo9eGsSa
 uSJ13bk8W8vjm2cljPT61H87lKf/HX9hLiKN/rvKk3unXQ+U/T1JYYlXVzjSsjbXuKJ2+iN6a8
 QrtsiwvMqid6NIAAAA=
X-Change-ID: 20261116-etnaviv-gpu-freq-trace-52e421b3f72d
To: Lucas Stach <l.stach@pengutronix.de>, 
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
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
patches fix the cooling device:

- Patch 1 fixes the GPU state after a failed init and after unbind.
  Patch 4 uses this state to decide if the clock can be changed.
- Patches 2-4 change the order of the cooling device registration,
  skip requests that keep the clock and close a race with runtime
  suspend.
- Patch 5 changes the clock of a running GPU in a sync point between
  jobs.
- Patch 6 adds the trace event.
- Patch 7 keeps the last 256 jobs of a file and pipe in a ring buffer
  and adds the ioctl to read them.

Tested on GC7000 rev 6214 (i.MX8MQ), and with backports to 6.6 on
GC7000 rev 6009 (i.MX8QM) and to 6.12 on GC2000 rev 5108 (i.MX6Q,
FSCALE path).

Link to the Mesa MR implementing the userspace side:
https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/46538

Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
---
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
Christian Gmeiner (7):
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
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c          | 183 ++++++++++++++++++++-----
 drivers/gpu/drm/etnaviv/etnaviv_gpu.h          |   5 +
 drivers/gpu/drm/etnaviv/etnaviv_job_history.c  | 152 ++++++++++++++++++++
 drivers/gpu/drm/etnaviv/etnaviv_job_history.h  |  24 ++++
 drivers/gpu/drm/etnaviv/etnaviv_trace.h        |  67 +++++++++
 drivers/gpu/drm/etnaviv/etnaviv_trace_points.c |   9 ++
 include/uapi/drm/etnaviv_drm.h                 |  48 ++++++-
 12 files changed, 486 insertions(+), 36 deletions(-)
---
base-commit: 078561e859fc2ad49dd792a5e8a96606664dd236
change-id: 20261116-etnaviv-gpu-freq-trace-52e421b3f72d

Best regards,
-- 
Christian Gmeiner <cgmeiner@igalia.com>

