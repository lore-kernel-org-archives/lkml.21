Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267957;
	b=BxlkVnIOkJiJHgBjwPkJpOy7BZe6KXpo2YO4c85p+wpPUP55uXNa4rtz2MGnAue/s9ZT
	 vbv4RieZ6UVOCF/4IKZclASxyBgsrHiOJEvgEwgKyTwD3fo8FyTU+U86YL+dqdlQXNb7r
	 4Lj6JCz9zms/2Tf6UH4XUDneGQMqG1wrUYNhERDXf9WR9I8zbRQYrUygPl/hKN7h2YUQT
	 T3SvJtuxrK60kSfZLIZbIFKR1T6LWWFFR99h7EYO7EgAwmI1DEJLkXbrHpQxOjtygjGet
	 dPTLjqOpVdhpzk+FMT/DetWZBt4kCjD4XWVWaR6qUW+od2A3WLMPR7VHWZeMSOh2bfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=QR7I13hvU8Nd2d5Rd/KqAfGYCEDOcMpU6tGA736aPg4=;
	b=f2nH8Vau2EI1Mxz63uMkMPIXhuBZxiCZaUZJ6kmgRSycAsKptYWZ+3xM16ASI24a5qYY
	 corW142qWYdF9MSSzjEdDAmdRJHmDvZo10PIGYfArx/1U11ceHDN9odt4b0cgoGVjf9xH
	 k5AEJA1OnuKYAR/ogTMGxm0IvqjCur2az69Nh3m4VL4BxgOIP/Ta87Y104Ta6BOtOZG3/
	 3SvCVCQLVPTJY3+qnvL82AncUlS/RQidwlykDscqsolCW1/LNH9ZV0eP0qblcAXzgspm2
	 MCMQnvRodmn8iQ6UkZlihVYYMto6MBwB+hIjpUaoHtmnoz2bVl8QO3IEqdV1O9IbG8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oDZlEhz8;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CFE606A339
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82CFE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oDZlEhz8
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4e04eda5aso22689507b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267956; x=1797872756; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QR7I13hvU8Nd2d5Rd/KqAfGYCEDOcMpU6tGA736aPg4=;
        b=oDZlEhz8ifVjVy0Srt65BlV3COxn0+k+Pa49D7ttL4+0+W/p6JsxxRXOqj8liiZl4D
         PaB5UdyUHnDhjOh7Qoa5HTWewcXotBGJPgXSG7pjyAUESfL7UYf7bccPC90TZA5H+6is
         8wO+tqUlCXtyH2GPkkcbUdW7zGyNGd2y3csAYiPF8lNfvG2RQL5c9ONTBrPDWNFdy4Wa
         BkRFVYiLRCefqj9CXO7sm6M8qAfKse2/VzskSaYR6TDzRDxxq0qUBtmngudnGf5dEaKW
         AdduzDDcvwSmnxuVEym1KUcoiIPPgm0iWoj9pqrty4kgJtIcMtyyaJceXnBzgBqw1maC
         Lx0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267956; x=1797872756;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QR7I13hvU8Nd2d5Rd/KqAfGYCEDOcMpU6tGA736aPg4=;
        b=l65eug7TUyZljYNwu/HP/T+CrpTARYMraIf7cxlx4qANhzyZBjMGC7P19LZsZhFpat
         8uN5dz8tGLo0+lkvgS0SJVKuyI08bxEFLUI1F9iP3T9/hti+SbnG7ckPPo+yEwNJK+o1
         qrdiMl5X6gqT6Viv1enT+EB3bGIfOjcuScEMgfkkyqWLChpdXb9hNEblnKhJ4fx/NtdT
         /iKa0Wku/x7x+faYAiWQede7ccoQbo3Atb/pC0ZdyeopiU/7GGKXIfbKMB5H2Y5HsUQW
         38AZdl3HoO/x0nX9W+7GIKVWnmboUDglTeTsJLDXGxs8388gDQhuxSn0XTcXGRHLmeZp
         44Fg==
X-Forwarded-Encrypted: i=1; AL+hErFcH8cPFrL6LFGfql+Ss61l+StSONJjFRVqDubQPuSdVX48HBbQE+nPtwuH51G+JUJppRcUVO/DGb+NYyA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdn2EJ7CYueXEpG+JW7+yiPY+4PtTPqqw0Eoz/CtHf33mkY9v/
	vgwao+ki/bmJ4ZiX32sbwvgdqIvE09QiIQEvVFbj/OS9/Xc7vfGSjiOi
X-Gm-Gg: AZFdTZewGQyawUbRmxjFeIdBrBv7s4+U11dWz4DS++ORkI+scJVS9A/p6xvp8fgHEuW
	2p+P2AN8ik/6z7jr8xLsmNfRS9Z0XxRlYtdWYwYnGfFzY74alUpYnCIyY382sxtoawopeRa5lZH
	OdQTbRqp4hy5TLNggRVXW+Y+nkjaIRoMp9J2bnQcHX2TDKUK0rSGqsYkA4x8eK/tDE9v+2/h3uH
	NFCuRvtfGpWjUrLLmHCxOwbb9k4PgBJyClWrh27QWL86Y/AN8zASga9Bwo5l7HXPJ9w4kbEfdWQ
	X23EKQYsr73ZTgoT2IucYOBIPES3fVuQstPhQgN1uO62h+vxphw0ipLTX80sTbjMtDgGIsBqiBs
	7t6cmsbBkddmCx+NZfNKYU1fRNepFsH6acIHX0vCcKH0znplVT1tgB32mVMJxYY/CfmBvR8/56t
	JWGnWS0qHCn8kTZfBFz7CmTHfFtm3kcWtv7USLHad7OCMpp/oVtIk61VW8CciUQoJuZXqtXx+CL
	4qc0Yx2SLSMnx3J0zUfZDQy3WfrOyFFYAP+88ia7xTxibThG5TotTFQBGrExGZAAfXhXiauizuM
	N8DZNk3fI4Zu6YNTvYKK8vJzKCz4bKX1WfXdIkLtIN77kKSktbkhJsphjeqb1wKXgyH76yhlgy9
	s1XY94RU98msoEnQbn/LhHvuh5b2b618X9xyVzDJrTA==
X-Received: by 2002:a05:690c:9990:b0:8b4:c1ef:79a3 with SMTP id 00721157ae682-8b7727e34b8mr40545677b3.54.1797267956218;
        Mon, 14 Dec 2026 09:05:56 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b81a3b3sm27846707b3.20.2026.12.14.09.05.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:05:55 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 12:05:46 -0500
Subject: [PATCH v4 2/3] drm/amdgpu: don't read VRAM for the devcoredump
 during a reset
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
Message-Id: <20261214-amdgpu-devcoredump-fixes-v4-2-e9f6e2f55a06@gmail.com>
References: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4219; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=d4aKSA6+NXdM1UuPBZomlBBy6pBVvTPJHVE4EN1dcYc=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVFF/MKg59Ihm9v8Tk0bVV26Z5B7fbLfr76pWQdgNvU
 PDJmUwfOz6yMIhxMcwUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDxygeIqfHoJFZXFyaWqSbVlDkkJdfkliSmZ9XrJdfkJpXkF6gl5aZVpKRkV9UnAo0Qi8vtcT
 U1dHNyNDAxNLRwszJwtHUxNnZydDJzdHR2dXJyNLcxMDZ0tHE1dKcgYtTAOaaADOG/3V+t2yP/2
 y/Jp6pcezV6Z5og8fTj74W/RzoktVbZvf99QeGv9L/Ks4pWDe2uCZVLVxf96rC9uTB35JSrS8q1
 /DdaXg+mRcA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

amdgpu_coredump() queues the coredump worker right before
amdgpu_device_gpu_recover() takes the reset domain lock, so the worker
reads the IBs from VRAM while the GPU is being reset. Through the CPU
visible aperture that reads the BAR, and writes the HDP invalidate
register, in the middle of the reset, and through MM_INDEX/MM_DATA it
programs registers of a GPU that is being reset. Both trip the lockdep
assertion in amdgpu_device_skip_hw_access(), and a reset that loses
VRAM leaves nothing worth dumping anyway.

Wait for the reset to finish before reading. This has to happen before
the reservations of the VM and the IB BOs are taken, since the reset
can need those, so take and drop the reset domain lock first, and then
only trylock it around the VRAM read, skipping the read if another
reset has started since. Skip it as well if a reset lost VRAM since the
hang, which the VRAM lost counter recorded in amdgpu_coredump() tells.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 35 ++++++++++++++++++++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |  1 +
 2 files changed, 34 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index ae8cc076b635..02e1b6e2ea6f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -254,6 +254,15 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 		return;
 	}
 
+	/*
+	 * amdgpu_coredump() queues this worker right before the recovery from
+	 * the hang starts, so wait for the reset to finish before reading the
+	 * GPU. Do it before locking anything, since the reset can need the
+	 * reservation locks taken below.
+	 */
+	down_read(&adev->reset_domain->sem);
+	up_read(&adev->reset_domain->sem);
+
 	/*
 	 * Lock the VM root PD and every IB BO together in a single drm_exec
 	 * ticket. Reserving the IB BOs one by one while the root PD is held
@@ -323,10 +332,30 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			struct amdgpu_res_cursor cursor;
 			int idx;
 
-			/* The aperture path doesn't check for unplug itself. */
-			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx))
+			/*
+			 * Don't wait for a reset that started since, as it can
+			 * need the reservations held here.
+			 */
+			if (!down_read_trylock(&bo_adev->reset_domain->sem))
 				break;
 
+			/*
+			 * The IB is gone if a reset lost VRAM since the hang.
+			 * The devices of an XGMI hive are reset together, so
+			 * this covers the VRAM of a peer as well.
+			 */
+			if (atomic_read(&adev->vram_lost_counter) !=
+			    coredump->vram_lost_counter) {
+				up_read(&bo_adev->reset_domain->sem);
+				break;
+			}
+
+			/* The aperture path doesn't check for unplug itself. */
+			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx)) {
+				up_read(&bo_adev->reset_domain->sem);
+				break;
+			}
+
 			off = 0;
 			amdgpu_res_first(abo->tbo.resource, offset, size,
 					 &cursor);
@@ -346,6 +375,7 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 				cond_resched();
 			}
 			drm_dev_exit(idx);
+			up_read(&bo_adev->reset_domain->sem);
 			emit_content = true;
 			break;
 		}
@@ -632,6 +662,7 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 
 	coredump->skip_vram_check = skip_vram_check;
 	coredump->reset_vram_lost = vram_lost;
+	coredump->vram_lost_counter = atomic_read(&adev->vram_lost_counter);
 
 	if (job && job->pasid) {
 		struct amdgpu_task_info *ti;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
index cb874d8c3394..93271434d301 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
@@ -50,6 +50,7 @@ struct amdgpu_coredump_info {
 
 	bool                            skip_vram_check;
 	bool                            reset_vram_lost;
+	int				vram_lost_counter;
 	struct amdgpu_ring              *ring;
 
 	struct amdgpu_coredump_ring	*rings;

-- 
2.56.1

