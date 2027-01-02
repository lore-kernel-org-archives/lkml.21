Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896239;
	b=gd23/GeiCmNjAeHrfYv4zxDazAm03NDvvrkgddUYoLf1+JC2rRNkssfEl7ap+GGPnbDQ
	 yAV3zclMW3MW2vCbwlaUSEpV6Qrqciif0bcOKduo/WBc6VlJbMvxK1g108tsqtNVSgZpE
	 1/43VIz3V7QhLiJsyOiUiAG6RIXW2XOA4vxiSP2Ka8/1dogLE2mZ9OgYZjjHKgSLLHMQ3
	 oMixJx+Oi1lrvr03glu40bQNzxyPzK3E3odIa2BRS/F0BELxwND8EfUmptnoXCiyej/Ed
	 Nqk1SKKjtB7FKpQTgZA0xsNXAuCjuC4unIWttmydJGcRCsRl8Pl6qwiXiFO7/5gpCTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RGZWWeg9EhXaDKssSLdJwVBUHr7zV50SsDemrrEZJE0=;
	b=JhfsTqrD8peMIHCMWrv66Yd7jfBvJSTE6FKnm4Uoo5aqfHvUTvWXxPFlv2sEaGoqyGdW
	 npbvOnm0/m+SEnIlUFLzjRcVfD8aJxDocbeM5kY9MtZDdZ978Oi/ONUtFyVE2Sc4+ddWY
	 rQvQXWvhluPo/N78Dbso43jgKCxi+yzB+iiGmMnGUujyR8qRh2B+c+96MGswkeP8GlU/2
	 X/3qV8R8pTL7oGL/tjqzafGpsZRqPb7pdzSt3q7a8BR2rP91ae9dNnVnhSdMSeWnxl2m0
	 Z0zKHkyYh/lb4/7Jn1xdddVv4sOy75H0QtQBX646hFKeaJNe8CRZxaoWwiv5rfpyM/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5Xktz9s;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46BA3606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 13:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46BA3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5Xktz9s
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so10003520b3a.0
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 05:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896238; x=1799501038; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RGZWWeg9EhXaDKssSLdJwVBUHr7zV50SsDemrrEZJE0=;
        b=S5Xktz9sGjQrh+jx/LvE15+mlbFsMD5lXe0wyunOnLqqmtSzwSej7bIpO6DsMB/0/I
         QWYcIm4nzc0nimRCTKgBRBCvEz0tBJVEV0Vw7sXlUDtH/2xRPFd+ia03aU9IAmO7/5as
         Niov/VmHYCIEcS3akqTzmZmanKiVeW57XmewLvQlUzt3/v13e9SS24cQe2PdZqhNGmrk
         UaVY9Y6z4aKHctVBTSiNLoLJJloX8dbm80QCWi3NhD6iWhNA2LpEuJ1wI1H9hiQNp7cO
         YwV0P1ro4+IHiSd2DPNhiVAK5UKpVIdK/veqq7ZWjvNAlAARx0pP4lwhCQI/fRh/6Cep
         xk0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896238; x=1799501038;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RGZWWeg9EhXaDKssSLdJwVBUHr7zV50SsDemrrEZJE0=;
        b=c+KRJT881PhLIVIpfSgNqX5Jhi/f0fcaScsmiRbDqVJO1VPlSTuHOmB9Ncf2cMH94n
         euO1r/yFOWU2PDCrpbnTHT0onG+y9jmHWwvmM9tJdzD38Fdxk16bFpPphbGIf2/hK/6y
         1dBp4r55NnCY63AOTbF23docLJDal7lKD+tSzd96zq0CkL34R10Vn18E9TtUc7vy09Fv
         3fTDo8enQY/XMz93dJAPDdFqcu/oaMBKIoWXTVVhsfyowDwh0nCNZ5KPWxZq4evi5l2O
         b8HDJGpuc5ATIAkW37l9mYdzvHj3EQrKztmwu/qBFn+FlEYD73MwsDzV3vHM2nbrzckg
         ourQ==
X-Forwarded-Encrypted: i=1; AL+hErEhs+9/qhB6cxsTboiNK7SIxz0M/JOxvcRY9l3ctnLyyGjjzpOcggJVvxyKyYqR+PCuNXt6tk7Zs9aR36U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWon77V09T8arXSN26i17j/VxQFpdv29jvCF2xHxGDhNITRoHz
	sfRJ6XBRIvDLXgGa6/r3Wf9xC1vhDOwhLgLKdHx+9tdWOI5avife6WN+
X-Gm-Gg: AZFdTZezS2qVu6y2eWCDsvAqF8JKKB3xnkkeR9zdwxzFUrwroLrE+62WcDyqqLE7Vdm
	bdxIX82gwe7vLcIyTU0kyggTBKOcocaPs0Ve4fejZod6kO/K27PiN7mWgiZynHaPgr1Nsh5s4ay
	TOfRYWrXcYpL7rOdhx4XRkCyR4pfJcT685RAVBiEYTfASAVZPqemVvOlg6rXG8r48LjfK6Hejll
	MPOn9H8LaI3yDPflnkxzKHRd0L9+jQxUD0fzMGxHO/jnhI7eq9bYRgUonkyRgF4TLhl+g6nnxr6
	2D41m1bOkV5UP85QY2qTueICjIbgLr7XE5pobYqBD0MfxGBZBMoWpJzdDufmWrvw9Iz94oj/Smj
	65P5GkA41wBOGFRuHKM9RGPetJ1omSt3H12O10Gf/YRWJsT6Jf/MVimBnDxp+ntkBpOsOo4pEEn
	8fnstzGKGCqawtsJllHDgGSx9ZiS4/MpwDdyXVF00B/F1RXDJvZJEs/bz3RIN4puNId89BJzPm5
	hQnvi3C8Dz1PPbgzHzk85zE1QShMvN0m5C8XIlYfaDveOATljci0bTRdT7XGz7Uuhu8VNq3kz4H
	ffxVAIE6HCfYwT84Nf8rHYZNenhtFEL5ciasIPQAKJFtvmc=
X-Received: by 2002:a17:90b:3a43:b0:3bb:9f9d:e6af with SMTP id 98e67ed59e1d1-3bbbb4515f5mr26377468a91.19.1798896238143;
        Sat, 02 Jan 2027 05:23:58 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm68065061a91.5.2027.01.02.05.23.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:23:57 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 02 Jan 2027 22:23:01 +0900
Subject: [PATCH 3/5] drm/sched: Remove leftover wake_up_all() from
 drm_sched_fini()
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
Message-Id: <20270102-drm-sched-rq-v1-3-b38c5ba4db6c@gmail.com>
References: <20270102-drm-sched-rq-v1-0-b38c5ba4db6c@gmail.com>
In-Reply-To: <20270102-drm-sched-rq-v1-0-b38c5ba4db6c@gmail.com>
To: Matthew Brost <matthew.brost@intel.com>, 
 Danilo Krummrich <dakr@kernel.org>, Philipp Stanner <phasta@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Nayan Deshmukh <nayan26deshmukh@gmail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 amd-gfx@lists.freedesktop.org, linux-doc@vger.kernel.org, 
 Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1

Commit 4827d6d83f07 ("drm/sched: Remove racy hack from drm_sched_fini()")
removed the code that set entity->stopped. The wake_up_all() was paired
with that code, but was left behind.

Entities must be torn down before the scheduler, so nobody should be
waiting in drm_sched_entity_flush() at this point. (Even if a driver
violates this, entity->stopped is not set, so the waiter goes back to
sleep after being woken up.)

It no longer serves any purpose, so remove it.

Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
 drivers/gpu/drm/scheduler/sched_main.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/gpu/drm/scheduler/sched_main.c b/drivers/gpu/drm/scheduler/sched_main.c
index 4214df2bbbc4..93e90566ab03 100644
--- a/drivers/gpu/drm/scheduler/sched_main.c
+++ b/drivers/gpu/drm/scheduler/sched_main.c
@@ -1187,9 +1187,6 @@ void drm_sched_fini(struct drm_gpu_scheduler *sched)
 
 	drm_sched_wqueue_stop(sched);
 
-	/* Wakeup everyone stuck in drm_sched_entity_flush for this scheduler */
-	wake_up_all(&sched->job_scheduled);
-
 	/* Confirm no work left behind accessing device structures */
 	cancel_delayed_work_sync(&sched->work_tdr);
 

-- 
2.43.0

