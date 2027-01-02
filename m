Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896236;
	b=vwXB+9ajaEYMcHj62vSVh70du/U0HnV1lMiRP1rMw0Usi0oYbiy9Kg4FP5SEWA/OMod+
	 bp+DD1zfiLd8BKmLH0/OKDohqM8HUDqhbfhE4N/2OV1DHqPCIhuGkXjsM3oKORk/gEKCA
	 M5e4QKwlfKhl8VwKf6j9yNJjx46D6ONEcUeTBLgrxG4HVz6Hry/RRmcneMiQy3MbABL5L
	 uDgACMejaUL+pEMzzzZg5AeD6/f8YjvjnH4Tts4dlRl1u3VqqcJ4gAkd5PPpksdgHux48
	 kU1qLzP5jU3v2pOK1R+/UaS3/say/8sqe3GzrJp4yxdKUstLZjrba0vFtQ6GmsB0wfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yt70biLpwHVONe9kNfS/0d855YO5cHGF9bHt926+mz0=;
	b=zIYP5N53gY9KklDo4n2/sA+8SfAyN0cU7AOgMp3oVaLN5yO+LJBYU6Sk13hY+YO2oGeQ
	 jpW8l7iihsiA7Q6tU0KRBYzbIOO+XyhLcDq6/Iqh3/w9lT49966CQnjATzkTLk57jtZ0C
	 1jtHKFKgS9wJrkL7lhBk2ldN7LsjvDOaLaRIvub9IbBNNQlfHscrDr4Ewz+yqVs5rzWGW
	 OFLA8/3QafYwlEtD/0Nh456HvMC1C0sH9JFBK7/FKaLYwZI+ThNPvenVRwssqx9YkHlft
	 nfFOB/jNnfWrgZiDTmv3V7/g6UeK5bKkDD6KcKiYJW1pnm7jfg+zI5ki9U3TBrNAcig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4BQCku7;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6787606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 13:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6787606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4BQCku7
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso3945032a91.3
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 05:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896230; x=1799501030; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yt70biLpwHVONe9kNfS/0d855YO5cHGF9bHt926+mz0=;
        b=K4BQCku7SHbpAf5Fg8Vv4Ja0BXJshzRtLdd3o6ozdaEO8vFdRnrcm7o23rgF2eMry0
         ghS3mi7Pn9WIZZPlEh6k1J6a/jfosgeLA7IExg/pct147aL8v4sCN+kQ8cj2cwnEceNa
         T/FYUQQogJ6ZapS2OGK5UTos2FNH/iIZH9djR8/j7+DC0EI/Z2Ec0ABB+q/P/qfz8a8A
         h6iouqVRDR/Z3HfX9yfGYb/aCbpVfEdf92ni3crVFcIrDkj9FffsPKiWGthhNJsuUSCR
         VXXGbDKn1M1/HNly6TQivjTOy4Wqk0JFVRWI2BggtQ0drUZAzSfYt2m9qBoLY5X+jCvK
         7GGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896230; x=1799501030;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yt70biLpwHVONe9kNfS/0d855YO5cHGF9bHt926+mz0=;
        b=RolHGVGdZ9RDQoEL0v0EyAj94OwQyd3QiQMbARvcyg1fzyDVCmo+myf2JT6ohlrKlk
         ShWtctXt3SSMRbxz9D9QhRSh4dzJRL6/XheKx+4KhXsSnB80wgBzBQQwaSo++n7BTquR
         9cXzPwCr2FjoEzQ3gaUPMZo0NY3Pg1yUx0i3pY1FiePnHmi8oxdzgpa1m3aV/tP9U9yP
         yf9jReaQxEr3aS9/lfykDtszZqpG7V/trPwsj+PrwR94S91eKTHj3rqmq7DAy1/e3/TV
         GN7nCNuOOLdMzOQrsPwidUxVXcgcLCQhVXDgYpHy+TjqIEZ/dqW6194M3XxvGbhG0BV2
         E6fA==
X-Forwarded-Encrypted: i=1; AL+hErEERKcSdDrgXhdoOZEwBxqtnIB3CZRtZ8qmednXA/3+YSrYmP80OTXC6boFL+pQRnukwBdCps5XOr35DVg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc5sr+PMP44Ga3vozdUyjoZZ1m9AmBIlbcB4Cnf+jqNjIV3aJZ
	ZkYaGSqR03tFJ9j37iav+KQ2NmVeTJY5r8i/DQnB7Y81Id4QMCX/q0t4
X-Gm-Gg: AZFdTZceGS4EwpPqNUL/YfrE/+t2+EZGLWcdLA2mBVw0XtSBUHpW7HEZb+V8QhBCt6Q
	KkNEQ9FJ9pNhAWzhqjq2F+PZfw3xGAIBCweaD7EPBzraBp89tEpJ6gT87c7ZJqGknSZOmL75VT3
	gXJxbkVPyNKfaibpt7WhrrbO/AyTFdT0mJNgCaNWqweMaf2ywq6866MD9nHr8e8qGJ9MlsQLBg9
	M9zXklLO/zOdANiJkV8GeTbqQzGwt2eDXupQas8D+Qfs7c57Av77h1VORSe6odiMMjcW36cWmyP
	Iz14Lq5tb9zVtGfHJqBgtadIuwMWryDkMfKjiHiw4PbqaQY4vVwklw82iKdCXdMT3BbNDCFrfyq
	GQ3PZTr8rSe/Rs9DJ+KIfJrKPIW02Na21AS9meQEAgK6US1NskEZIAkktOVty6CfEV1aevMj2O1
	/hIvbdVLJH6FRYnJf1Bk7OytwpuxVhoeh/5LIPO7IyaLDkvvIVaz6PkLTrDS6mFckT1rpLm9YAh
	8Y56jqZKEfF8FQ9KB2gT4CXKtpqpn3ljb8zwUitL3QjY03By6nYjVRWLCW4UTTS0FdTuHchFWgQ
	x1BBC74TLs1FRdbAIin6tD2EZfPetw3AEzlxHPY0EDw8XiA=
X-Received: by 2002:a17:90b:3d84:b0:3bd:19b1:3057 with SMTP id 98e67ed59e1d1-3bd19b13111mr4669797a91.39.1798896230135;
        Sat, 02 Jan 2027 05:23:50 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm68065061a91.5.2027.01.02.05.23.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:23:49 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 02 Jan 2027 22:22:59 +0900
Subject: [PATCH 1/5] drm/sched: Read the scheduler of an armed job from
 job->sched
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
Message-Id: <20270102-drm-sched-rq-v1-1-b38c5ba4db6c@gmail.com>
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

entity->rq is protected by entity->lock, but many places read it without
the lock, and it has been unclear whether that is safe:

- Commit 087913e0ba2b ("drm/sched: Always increment correct scheduler
  score") changed the read in drm_sched_entity_push_job() on the grounds
  that rq can change during the call. Commit abf201f6ce14 ("drm/sched:
  revert "Always increment correct scheduler score"") reverted it on the
  grounds that rq cannot change while there is an armed job.
- gpu_scheduler.h has a FIXME saying that the locking is unclear.

Some of these places read the scheduler while handling an armed job. They
can read job->sched instead. It is set in drm_sched_job_arm() and does not
change afterwards, so no lock is needed.

entity->rq does not change either while there is an armed job, so the
value read is the same and there is no functional change. But it is now
obvious that the read is safe, and there are fewer places where the need
for the lock has to be considered.

Make drm_sched_entity_push_job() and drm_sched_entity_add_dependency_cb(),
which meet this condition, read job->sched. Also recommend this in the
comments.

Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
 drivers/gpu/drm/scheduler/sched_entity.c | 4 ++--
 include/drm/gpu_scheduler.h              | 8 ++++++--
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
index 1f06201a7b94..fbd3a6ffbe55 100644
--- a/drivers/gpu/drm/scheduler/sched_entity.c
+++ b/drivers/gpu/drm/scheduler/sched_entity.c
@@ -502,7 +502,7 @@ EXPORT_SYMBOL(drm_sched_entity_set_priority);
 static bool drm_sched_entity_add_dependency_cb(struct drm_sched_entity *entity,
 					       struct drm_sched_job *sched_job)
 {
-	struct drm_gpu_scheduler *sched = entity->rq->sched;
+	struct drm_gpu_scheduler *sched = sched_job->sched;
 	struct dma_fence *fence = entity->dependency;
 	struct drm_sched_fence *s_fence;
 
@@ -677,7 +677,7 @@ void drm_sched_entity_push_job(struct drm_sched_job *sched_job)
 		xa_for_each(&sched_job->dependencies, index, entry)
 			trace_drm_sched_job_add_dep(sched_job, entry);
 	}
-	atomic_inc(entity->rq->sched->score);
+	atomic_inc(sched_job->sched->score);
 	WRITE_ONCE(entity->last_user, current->group_leader);
 
 	sched_job->submit_ts = ktime_get();
diff --git a/include/drm/gpu_scheduler.h b/include/drm/gpu_scheduler.h
index 68192bfd3cf9..ef16cf6042c9 100644
--- a/include/drm/gpu_scheduler.h
+++ b/include/drm/gpu_scheduler.h
@@ -109,6 +109,10 @@ struct drm_sched_entity {
 	 *
 	 * Runqueue on which this entity is currently scheduled.
 	 *
+	 * When handling an armed job, read the scheduler from
+	 * &drm_sched_job.sched instead of going through @rq. It does not
+	 * change after the job is armed, so no lock is needed.
+	 *
 	 * FIXME: Locking is very unclear for this. Writers are protected by
 	 * @lock, but readers are generally lockless and seem to just race with
 	 * not even a READ_ONCE.
@@ -388,8 +392,8 @@ struct drm_sched_job {
 	 * @sched:
 	 *
 	 * The scheduler this job is or will be scheduled on. Gets set by
-	 * drm_sched_job_arm(). Valid until drm_sched_backend_ops.free_job()
-	 * has finished.
+	 * drm_sched_job_arm() and does not change afterwards. Valid until
+	 * drm_sched_backend_ops.free_job() has finished.
 	 */
 	struct drm_gpu_scheduler	*sched;
 

-- 
2.43.0

