Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896235;
	b=mYdXwgBLN/hlYj0XQeyK5Osh9xWOh307zNScDkRsQmYXLDwV/uLlOzAEB1A0UJlb3/Am
	 oo4ehJr1oNr5jkOHHvyuZMU99KRWornUg/7yoSpXakw8Nhg9fDF8znFRiozDECHOLjIWO
	 xg0wK+wAtqQI/svoq+DkQid/FnwR1lPTVHhb/iWfDTk56AcAAqbPXFbCw6SBK7Sr6quG3
	 tN8VFzzWskTu8TS5qqmYb2kJonuQu8RmeAJdP9B6Wh1tGIYUrSDtW19m+Q5DP/aUXedfZ
	 ZF9tvVDjrLKiAVVIAHhWZcBn++OD5iBxRqwqiLd6KgQvD5qkmptUu+MBOGza2AtBsXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=HuCMvIDdNHfvcqyPp851tDj7q7akGsRlkntifLI2yic=;
	b=zeJAW1O+e6VnxD4a1S29j1AkH0/7WKjVSwiFarV1wyuw3h8Ok93aCLfBS1HwgNHxilDs
	 lwcAVPEzvV4/mFYxEb5hIKQ8IpYJ8+vvp29xtSke0GH1UkgzzEYuPg+dqvQAdDo1T3O3V
	 7Cahxm5DlPymx/ufR+n/OM4KGK/5TUR2f8kQ1zY7hoDQerXqJo/RL8ibmStWR1c5Fgu92
	 A9gPWT40NTvFj3nSPrD6WwmYnkfskv3K3AEExlSK+abVmLCdveM1a6JVzp85+wgZx4lCt
	 jS2wIg1wimHoPfjhcSrUyRUSD46x88IsKD3ca5tCK76U3j0vaGKaaOAoStvRgqYQ+xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zsvtb5Ss;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F39606A684
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 13:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7F39606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zsvtb5Ss
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso4773019a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 05:23:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896234; x=1799501034; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HuCMvIDdNHfvcqyPp851tDj7q7akGsRlkntifLI2yic=;
        b=zsvtb5SsbbiaVPtPzXh+DKsuiYwzq3TUZb9MGeWtzpKtRNN0QZ5SPKLCk6ehNHSVkL
         sStD58Ur/JsQTex7rYjGtgxTEQg3TACiQX0s68c53EVIOeUOUa6eZod+YQ4/h8+NcoaX
         Kgh3gAM8KFNRvZ3WkyEjH00Pejx2yuat5ZQVcpvJRfm/RplMKrGNPkgSq1+uVpVDKHod
         HlDY6/muAfOdTqvDe2tU1sIjnhN0f++fBrwcc8VaPoNgriPd3yc/Dy7AdDU0z3iIP/bM
         DcERv50ROexeioW7ZDGmwq/ZBtsMZPfqmiEM6zMHAOPLAGRfJrKN7aTtnNFS0/30jHWZ
         XgWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896234; x=1799501034;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HuCMvIDdNHfvcqyPp851tDj7q7akGsRlkntifLI2yic=;
        b=ltevMY6g1f5MWfToF4exs8yp27pClaCekzdKOBcNh6ijDq5KpjS5mpdM9tjaVEXvsa
         8hVOq08YBtAXCjaD3bvcuUZinJP7QQJVvd1pOv2b08flmY2nzo+beEMn0ifzbbSrOhAP
         xO/up3Q1k7vrkk6PgxygwXn0QmQQd89xpS0PXcTEy/KbemFG6cv45FbA9aP8fognS+8N
         uW5G1AOmUClsVkFu9bsilp/4T8zoeHJlzfvJ/F49lguCzwltZIQLGx+3IdB7LI/21lCY
         GYnga8m9V3QHQdEwv5fzOQSUlgrYkto1NEtxF4QapMw/qNEByCVuGaH8vTTkKZyJ/RWb
         eVDw==
X-Forwarded-Encrypted: i=1; AL+hErHS1Bc/XLVY/VoeBfwCgU+FtBFXwuphwZMgW69Eb3ztwhIS668NTLu1Oy8kc1s4wtIV6f3wM+zZAHguFIg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWMxgGQu9VpmVFlOkmgqGaBSnli/RrcyEznUz3oJHaXIuNH5He
	51RxdsXQ/TgUg3+jMX1+Ln1OOBpjqIiceHHBykjzzkJaWzJAokCi4gVf
X-Gm-Gg: AZFdTZfAyvlaf7sTZAC4ccOPInYvOjx6S4GZ4hSZftsGB18UebokDbIBL8Ac69O1gqi
	mhO0oRxLdgktnb7HOsGkpXt4sKZNHFitPKfzegNKdBqQ5P465bx3RuLs+VA3toOTdcObxBiQsyq
	y8O5Hk/U8dJ5j+60b0HpehTJPbEoHBlxQud1nGpg3qfmdO7kuC6aKCfeDaUFXTIgYr3KShnBeOw
	VZQNGzQ5yWHQN3onOfeDz1C80cJQVgyZVyN6sznoEFyzdUN4s1LJWfn5+q6xlofIMl/ZJMT0phH
	HQoi7sbuI7oOjaGF8wBSp8EoMFNvaTiSJkXN49nb+SunFTpWLLuBclIeJehDJxp6LzkRg9FBrWJ
	C0TQ3FbTsZMHc2wdY20plAKS9S/9mRAn+9AKbVPFpco30Xi8xtq0RK+7cm0ELZUrlYpOVQS9KJ7
	hu+Cn0Js9hCIP7Y0w33DMIR5RJbMH+o6cJgVL52xJRcDPnbTvW1SPRlfXuPmrdrfi+aywhtwSaY
	L4sz/1iwXzKvQVEg2UmK6MI3fOcnwkQ+JLXDS/5RKEbVDsPYiijtdT995Kt9neiHX72DUW1ymrV
	WqS7Dl45vrBATO6cGNIUG/gXSL+8/kJhAvYrkOhR+9FQaqJV
X-Received: by 2002:a17:90a:c2cb:b0:3be:dc5e:ff9a with SMTP id 98e67ed59e1d1-3bedc5f0115mr1652096a91.37.1798896234150;
        Sat, 02 Jan 2027 05:23:54 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm68065061a91.5.2027.01.02.05.23.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:23:53 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 02 Jan 2027 22:23:00 +0900
Subject: [PATCH 2/5] drm/sched: Read rq before clearing the dependency in
 the wakeup callback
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
Message-Id: <20270102-drm-sched-rq-v1-2-b38c5ba4db6c@gmail.com>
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

The scheduler that drm_sched_entity_wakeup() has to wake up is already
determined when it is called: the one of the job that was waiting for the
dependency. However, it reads entity->rq after clearing
entity->dependency, so if rq changes in between, it wakes up a different
scheduler.

This happens if, between clearing the dependency and reading rq, the
scheduler pops and runs the waiting job, the job completes, and a new job
is armed on the same entity, changing rq.
(This was reproduced by adding a 200ms delay right after clearing the
dependency. Without the delay, the window was too short and it did not
reproduce.)

This is not fatal. The waiting job has already completed by then, so the
only effect is one unnecessary wakeup of a different scheduler.

Fix this by reading rq first and then clearing the dependency. The
scheduler does not pop the job while the dependency is set, so rq does not
change during that time. To guarantee this order, clear the dependency
with smp_store_release() and read it in the scheduler with
smp_load_acquire().

Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
 drivers/gpu/drm/scheduler/sched_entity.c | 16 ++++++++++++++--
 drivers/gpu/drm/scheduler/sched_rq.c     |  3 ++-
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
index fbd3a6ffbe55..fc8c4dd654d9 100644
--- a/drivers/gpu/drm/scheduler/sched_entity.c
+++ b/drivers/gpu/drm/scheduler/sched_entity.c
@@ -470,10 +470,22 @@ static void drm_sched_entity_wakeup(struct dma_fence *f,
 {
 	struct drm_sched_entity *entity =
 		container_of(cb, struct drm_sched_entity, cb);
+	struct drm_gpu_scheduler *sched;
 
-	entity->dependency = NULL;
+	/*
+	 * entity->lock is not needed. While the dependency is set, the job
+	 * does not leave the queue, and while the queue has a job, rq does
+	 * not change.
+	 */
+	sched = entity->rq->sched;
+
+	/*
+	 * Once the scheduler sees NULL, rq has already been read. Pairs with
+	 * the smp_load_acquire() in drm_sched_entity_ready_credits().
+	 */
+	smp_store_release(&entity->dependency, NULL);
 	dma_fence_put(f);
-	drm_sched_wakeup(entity->rq->sched);
+	drm_sched_wakeup(sched);
 }
 
 /**
diff --git a/drivers/gpu/drm/scheduler/sched_rq.c b/drivers/gpu/drm/scheduler/sched_rq.c
index c585b58c0e55..f815d3461262 100644
--- a/drivers/gpu/drm/scheduler/sched_rq.c
+++ b/drivers/gpu/drm/scheduler/sched_rq.c
@@ -388,7 +388,8 @@ drm_sched_rq_pop_entity(struct drm_sched_entity *entity,
 static inline u32
 drm_sched_entity_ready_credits(struct drm_sched_entity *entity)
 {
-	if (READ_ONCE(entity->dependency))
+	/* If NULL, drm_sched_entity_wakeup() has already read rq. */
+	if (smp_load_acquire(&entity->dependency))
 		return 0;
 
 	return READ_ONCE(entity->job_credits);

-- 
2.43.0

