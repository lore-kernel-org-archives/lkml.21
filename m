Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658363;
	b=g5xpHv7RFdKlHhYkbb+oYDjbQ4gxB9hu24Um6+D4vP1plhcO260JetKI9A775x8TQeta
	 Lib5CJ4epKs/cH8Qfm6/pnlV3WJm7ercKHv+YwVPp1J4XcNAZrhW+dQ8X1uRvofZweIYm
	 qkKLv9K/+QNe/0cV7S1lo03yTtB4Lc7pGW6cyaMsEqQDu+3/A9MHv4/XZdlsyw1+cp2EU
	 sMET4byZUeA+A6wM+6yDl5zaa1n+46/HdcRRNrb4lqhukAgTOSQOZoF6sJpD2dvT4hNyQ
	 fxPlczv8chWP/uh09+8u0wp5zdG9k4lzV5gom0o+/be5xb/Uui28FJxslUfLZFUUP6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=3tXAchMTrNNlkqJabR400RdtM8dZ+MXfDypLyaxc9Js=;
	b=mVUspEgd57wM+t8tu7c41gvTAsPezACCO+Zcrvs66J3+igfXzkqGgmiD3BX/R8E5K/Yd
	 WVhVlq/uuk94WRzrwVLWfZoEfsRGyIvdHI/AE5JIYSqgc8K/qmawzaf6Pz91y1+peBcCG
	 OIjcUpSF5+2pKImSXRi/4khQJ8xb4B1H+9gWU2sDh82q2m6EcDxuIHPXsJThXFyAwnBtz
	 ybgm5cCVVoxWwZU7CSCnTarSvTSTymQ9ZTTvU5PbJK+wnVBhpRyiGUCLZfXJRSJxHMcYE
	 +weRQLaZPHkUV/ebhaSskjv52q0e1y9xVex/sRIoZskaLax5xDLt7qFzYr+TIVlk/7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYauAB3A;
	arc=none smtp.remote-ip=74.125.231.73
Received: from mail-oa2-f9.google.com (mail-oa2-f9.google.com [74.125.231.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E4CA606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E4CA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYauAB3A
Received: by mail-oa2-f9.google.com with SMTP id 586e51a60fabf-50ff7cb181eso194310fac.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797658361; x=1798263161; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3tXAchMTrNNlkqJabR400RdtM8dZ+MXfDypLyaxc9Js=;
        b=rYauAB3AMEb4Vw1hITyf9ewlf1cnSmSb7vdAvFXYGDL6N/xHFBK5I+BSzPTlYVQu3i
         o3+uo+P/Pnc48N40pzp8RcjaJZsAzh0UUXuGcBRR+y4hs7YNNAYt+/MMQtVXyIDmL+H2
         spt9xArfgv34dFm1K49ZhrdOzlkRdxx6xSB0IF2qcdJwT2tbCRfCe7XdE1s4gqKbD1W8
         EPAs2mr1A+x8GAcnSVj0tXRU63/+R5c4FMdBk+5DFrZIolirjsHZVRO235o8wWex2OF8
         Mbv4AO8FOfWxffCZ5Q5JaI9hFdae8lP23p4/RD0Ur2RNc9hQDrjRhrTz7SjdkrOI6TOs
         t3Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658361; x=1798263161;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3tXAchMTrNNlkqJabR400RdtM8dZ+MXfDypLyaxc9Js=;
        b=v2DygbRja9Wqa5JNrpc9zgUziTeFDlgoK48N2uwaWMuWFpKCkMkfdP9kwvbwIGYWHe
         T0uc/oR+dHbczwj90QAcrhtU/RABSL/1dJpLj9tcc1sY4rSF5QG7t6n9miH4t1BMSWtZ
         s/ge6hG6aHSy71Kz3fxkRnuhl9FhDZcUXiu0TFEXP/fr8V6dEEf4uwxwqHffQP3sVyIW
         jMUfmcpOrPIxNNJn7HNYLAE3ldd0WRmhcBoHYKS0TmxIDDajOdRONrXl0rPOfy2gWhBa
         GeRF7qglk86FS/Vhd2kH6y9qAw0PXuXctdgQSuEKCSAmao3RHuBIt7+AsJ0PrMR1jNnI
         fc6g==
X-Forwarded-Encrypted: i=1; AL+hErE1KZhvE7idvQjfdYDy8g5QW+GMcA1ToiOfbvw9S+A5HpxuMUrklqrUhWnRYYxfZbyx4155tL04vayx6UY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJO8m3TzsCB8Xr1lZxa6is944J2fmQ7xb70CPijE7AZ2ELdbRV
	0aPAHODxPMco7UCxHkcK8xVMN76xre1lqnNh78ABy0aaoVaP7WKJDlKT
X-Gm-Gg: AZFdTZcBLLnANdD+cVPyBft3vmCNtLT7V0rXkWqwQoMrGPIRrtov3TKCbTYgzWPVdTZ
	0Ie/qzDB4y2/GL5MOMM+06X+NkK+EVvI01WWDQynrbV5+W9Xce3SuWPzx0aid6/PBk7wj6RQ929
	vsaOA/xhI5UTZ/Q9yoI3Jn8IHGqAoct7RE8xJfTm8vqPLLc1zxImDlmeXVWGpEanctNUJIMFCA+
	+4vhX9udEX/+3EKnOBeImU9NLD7uZ6GBuBXx5FaqSEiEciX60r1HaYAOn2sQQ88BWv4dWRfJ6xj
	mEQH5O+J8xlLuXXxuJ6tVcYnsHPY9sCWGL4FlczRTSCVTFk2vLPHWEY1uReGx3VpgaSlSTMM29v
	sr5sAxyflmF0v8aPoJCM2/M9rlr7J2WmePD/c4XHnnvdUacKsOc/i1b1tPtSkGJ/qidl0WQwPGt
	rVfxxMB59P84LOU7fSWvaZet/pqX8VRM0oaKWnUl8tpkDaZn+FT9oS5uKGJDny37T8OIwm9iKuS
	EeW582566U5rJMj0o50feUCb+poi2XNvRPy8yS1vMlRS7DOJU5GakQj1ca9UFjl6Xdbb0bY/HvS
	YcvxvFmdprZIMQRQcWbOg8imeKm2naNuruv92xChNjN3aQ==
X-Received: by 2002:a05:6808:c1d4:b0:574:34da:2992 with SMTP id 5614622812f47-5856b52d136mr380112b6e.27.1797658361358;
        Fri, 18 Dec 2026 21:32:41 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b71c487sm873293fac.15.2026.12.18.21.32.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:32:40 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Subject: [PATCH v2 0/4] drm/imagination: Fix deadlocks in the GPU reset
Date: Fri, 18 Dec 2026 23:32:36 -0600
Message-Id: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/43NQQ6CMBBA0as0s2ZMZwISWXkPwwLLAI1gyRQal
 XB3Iydw+xfvbxBFvUSozAYqyUcfnlAZzgy4oXn2gr6FygBbPhNxgXrXVTCu8sE5Kc4qqBJlwTG
 4Bwq3ZVc2ec5EkBmYVTr/OvxbnRkYfFyCvo9dol/9V06EhJZtyXnhCrKXaz81fjy5MEG97/sXg
 4+kBsoAAAA=
X-Change-ID: 20261125-rbrue-suez-pvr-pre-reset-lock-e2d7f7a44211
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sarah Walker <sarah.walker@imgtec.com>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Donald Robson <donald.robson@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Ryan Brue <ryanbrue.dev@gmail.com>, 
 stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658358; l=2455;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=gNvyWp6uO4bJtAB7YMm6NXDYNwKDIHaBuWMqLgpKsuE=;
 b=1p6+9VHaqgO8uWmtt+uXs2xfuM3GkEHBKKqrTp0g1iulsZH6Kp6b8jZXlvGHOWqKrT/fW2AXH
 IPk9dHnhEkkBFqJPHMkfRp8mGzph/bxNi7PgV3PkJwqOWXIwUfEvZBv
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

A GPU hard reset can deadlock with the IRQ thread, with a job submission
and with the job timeout handler. Patch 1 is preparation: releasing a job
or a free list takes reset_sem, so it must not happen in the IRQ thread or
with reset_sem held. Patches 2 to 4 then fix one case each.

Tested on an Amazon Fire HD 10 (2017, MT8173, GX6250) with 7.4-rc7 and
debug hooks that force the overlaps. A hard reset during a FW restart
request deadlocks without the series, and completed 5 of 5 times with it.
Job timeouts that overlap a hard reset also completed, and compute results
were right after each reset.

Lewis Lakerink's "drm/imagination: quiesce queues before device teardown"
touches the same functions. I can rebase onto it if it lands first.

Losing the GPU for good can still deadlock, in drm_dev_unplug(). I have a
separate fix for that.

This series was developed with the help of an LLM.

Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
Changes in v2:
- Keep queues alive across the reset by taking reset_sem in
  pvr_queue_destroy() instead of context references (Sashiko).
- New patches 1, 2 and 4.
- Link to v1: https://lore.kernel.org/r/20261125-rbrue-suez-pvr-pre-reset-lock-v1-1-0207245c5109@gmail.com

---
Ryan Brue (4):
      drm/imagination: Release jobs and free lists from a work item
      drm/imagination: Serialise the job timeout handler with hard resets
      drm/imagination: Don't hold queues.lock across drm_sched_stop() on reset
      drm/imagination: Do the FW-requested soft reset outside the IRQ thread

 drivers/gpu/drm/imagination/pvr_ccb.c       |  3 +-
 drivers/gpu/drm/imagination/pvr_device.c    | 12 +++++
 drivers/gpu/drm/imagination/pvr_device.h    | 12 +++++
 drivers/gpu/drm/imagination/pvr_drv.c       |  3 ++
 drivers/gpu/drm/imagination/pvr_free_list.c | 26 +++++++++-
 drivers/gpu/drm/imagination/pvr_free_list.h |  4 ++
 drivers/gpu/drm/imagination/pvr_job.c       | 16 ++++++-
 drivers/gpu/drm/imagination/pvr_job.h       |  7 +++
 drivers/gpu/drm/imagination/pvr_power.c     | 11 +----
 drivers/gpu/drm/imagination/pvr_queue.c     | 73 ++++++++++++++++++++++++-----
 drivers/gpu/drm/imagination/pvr_queue.h     |  3 ++
 11 files changed, 143 insertions(+), 27 deletions(-)
---
base-commit: 91c6675cf1b62b61fcdf3f9c245857e1dbb7a135
change-id: 20261125-rbrue-suez-pvr-pre-reset-lock-e2d7f7a44211

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>

