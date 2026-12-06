Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565799;
	b=GdWW3HSSZ7l74HnvXytgK0YxuM/WRCXQQMfWy7I4r0msBdfFjIE/P2YZRMY99QzI7J8f
	 0hfrFVVRZaNIbqO21IN3QzF0qXwNmlEwPLxqglxoMaz4WGTkg8Dp8JAusvmXN00hp3Vb4
	 j5T1n17AkmO7gi7nu08A3lLYbb2WDelbrCSDCD5dXmVvOpi65TmU1JnOYqPIqB7ScJNaE
	 4TdkbL0lOvQWLXNKyeemd3i6hEOjgl9Rg+LIis4CQPuiDGuinYKR+XTTq6dBi04caGNSw
	 gbmUn9ozfbslRBqz9qZdRSi52H53uenX+txUUGBLZEkhd3atrqsLw6V1py8xMXGU67g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+L5cwe5zuQzYp3CQKYOb/odTV8d0xbJ58brTROge0iM=;
	b=LiZp0gVCz5u64ud5jMPhCoWYAAv8BPIsaeHzvRDI71y4VPVpbmIeTJ2vplnoP+LxwogN
	 BusdD9YC7rwZwD8cPQwjyQ17spQ9y8IBdEvvetAi1AqbAbkLUKufkQbJogskoYjVZYf67
	 iBQLdKK4m99DXSdjk047q30TqO+7wPbfGv45R3Yw+5wHJgaSOD13M3YJKqMaLOZK+ZFp5
	 3QcvefimdCfSEyCPLrD39Hc6IRNdWRCljdL2Q9yUpIxaM6ORP5QqD81uecEJMhbPsCNq4
	 y95RPMLyqpls1Ll584jvG8mXLqkrge5TI+SEo2ch1PLOTMEXmEXh8VqTj1zNstqHvoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XEElthAh;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 051B9606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 14:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 051B9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XEElthAh
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8a07b5f2795so164730b3a.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 06:03:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565798; x=1797170598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+L5cwe5zuQzYp3CQKYOb/odTV8d0xbJ58brTROge0iM=;
        b=XEElthAh5gu5P+XgsuQeI/xQPPBmbmnHzNECyyvPUjK5RRUJsxJo/Lr2XAfVHV0yW2
         CJ534PX6TTULFxswUwCFG9EYklcSUfRb5OWqYeSaWerGA3OJ0XqiaZmXn8CJH/4jt0g0
         o7AaJLiC3gHZEEBGEdljvyzeSPljHISSueW5ARLoiUd2mx2wR+Bw2vpkrjZojOtSm/Fi
         M9+pHcMr6kiw8wRcWNuTanBHWTvdSEPKasswYMoEnPzQ0QSWnlRGgd/nGpxTx6LjwjKP
         az/IB7QCYwcQQm2h/fqAch6w/afHLQYUYIUWOsPPw40rS/7JAjRzG3/qcDeCoOqJzpEp
         iDQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565798; x=1797170598;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+L5cwe5zuQzYp3CQKYOb/odTV8d0xbJ58brTROge0iM=;
        b=cNMXNGdkJE5aF5x42gZGFS5Xe9IR++skhY+TstvDVSJjfXbFgbv02KX9p8Veq8au9k
         woeIjvvfWAG0SmeYccZOWUpvU6VvG5gP6Fsz8amESeMS6GjyhkKYlqlQS49UbpnFgLhT
         pX36pwLG+ccPeRV2fFEndaMdCFCerPlGCCfpXzjwW0Yaegx8t6lAoz1vBkq2nw36pH8E
         sF35ihUD7e4b5tq/Pi6W4mYkYU8kTlpl5/IbeYhstH5zS62BRxMJPjM2HREkfClCt7o5
         AocLZEppC3Dy3OkfDUVqc2MQ63J7RVUacYqbM8IvlFnUTGtB9N9GTv2DOd02iH3eLUvS
         td6g==
X-Forwarded-Encrypted: i=1; AL+hErHtdtdayXP5ZNfjaEvw2DNYQkMWt9gz0PhiG9gqRp4+OU8PfRLvv1Z2z7sITqYsYtyKM80hjtX5iMdbBN0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nZf6uWb00W3HDw7twzHqa7lkn9qH/xzoiYhsbcHqCZoCILMKI
	tNJFZc/PFJkyzs4wA/mcpTVDbqRshYHK6NdTxCulPwSL3q+uV4olrQPenvt34YuXEmE=
X-Gm-Gg: AZFdTZcaMW7MwcSlEz7hHk0fQuhY2U0LGcTpIIordpjx4ozSK4+2fWlpZ0Gc5+cVhhj
	wezt8L8GqA9D7Q53O9rvBPvmRqXBwy/FsiRFbmx/fAm1Pd9SUyiVQAjHKOZJSwsHaUhWeUz385S
	Cn0ryIkOSZQUFSwokQ1x+xlp91NaSNeYsoPjkLJvxfkb9jtWisR5CvvCl4KCbO6ok+ph9JRIYYs
	NhavbdDgqP3FSNkarpbmaltu3j0GOkHcPHhXsD770CuoAcBIto7vMTk4pBjuQS+yKvS+EfzmAy7
	rEsAooaltL4naFmWqOCbM+PBMJ3I0SQLhYec0sskQlvNd6uFiA8dbKqZqXOjxLN+5kjIoFJ/Gmg
	VinRsSVQpqAXs3PchrANhl5mq/uAQf71FLa+fGKzpiRrEPX9dJTObAcWCXR2+hlijrsP+WUstXi
	FTcglOk5JsamJC/pdCKa+nxPndH6ICSAJK1B19A0ywde3f7CbB5O4a/VHnBJ1x4SkS7mqVYciQ2
	MoK7bv5wB8kxVwln2sQffptqHnp0SOfq+u6zAgGmUDjEePQvH4lYailIxWSiq/Pw57CEtDjzg2K
	RNvGXHz1b7IULDyLvDE+lFdNKX4AV5H0JQRLkJV14lNwYOU=
X-Received: by 2002:a05:6a00:2e9b:b0:8b1:a8cd:2495 with SMTP id d2e1a72fcca58-8df5b191815mr7552925b3a.2.1796565798254;
        Sun, 06 Dec 2026 06:03:18 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm4352349b3a.7.2026.12.06.06.03.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:03:17 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: Philipp Stanner <phasta@kernel.org>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Danilo Krummrich <dakr@kernel.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] drm/sched: Preserve entity->rq when no schedulers are ready
Date: Sun,  6 Dec 2026 22:03:11 +0800
Message-ID: <20261206140311.1028513-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Commit 6d602e031103 ("drm/sched: move calling
drm_sched_entity_select_rq") moved drm_sched_entity_select_rq() into
drm_sched_job_arm() immediately before dereferencing entity->rq->sched.
Later, commit 2df5efb45425 ("drm/sched: Remove redundant entity->rq
initialization and checks") also removed the !entity->rq checks from
drm_sched_entity_kill(), drm_sched_entity_flush(), and
drm_sched_job_init() under the assumption that entity->rq can never be
NULL once an entity is initialized.

However, when drm_sched_entity_select_rq() is called and all
schedulers in entity->sched_list have !sched->ready (for example when
amdgpu marks rings not ready during reset or teardown),
drm_sched_pick_best() returns NULL and drm_sched_entity_select_rq()
overwrites entity->rq with NULL. Immediately afterwards,
drm_sched_job_arm() dereferences entity->rq->sched unconditionally, and
drm_sched_entity_push_job(), drm_sched_entity_kill(),
drm_sched_entity_flush(), and drm_sched_entity_wakeup() likewise assume
entity->rq is non-NULL.

When drm_sched_pick_best() returns NULL, select entity->rq->sched if it
is still in entity->sched_list with a valid sched_rq, or otherwise fall
back to the first entry in entity->sched_list with a non-NULL sched_rq
(handling drm_sched_entity_modify_sched()). Passing that scheduler
through the normal run-queue update path preserves entity->rq != NULL
while also handling priority changes and num_sched_list == 1 cleanup
consistently.

Fixes: 6d602e031103 ("drm/sched: move calling drm_sched_entity_select_rq")
Fixes: 2df5efb45425 ("drm/sched: Remove redundant entity->rq initialization and checks")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
Changes in v3:
- Assign sched = entity->rq->sched when the current scheduler is still
  in entity->sched_list (with non-NULL sched_rq) so FIFO/RR priority
  run-queue updates and num_sched_list == 1 sched_list cleanup still run.
- Fall back to the first entry in entity->sched_list with a non-NULL
  sched_rq (rather than only sched_list[0]), and guard entity->rq before
  drm_sched_rq_remove_entity().

Changes in v2:
- Handle the case where entity->rq->sched is no longer in
  entity->sched_list after drm_sched_entity_modify_sched().
- Add Fixes: 6d602e031103 ("drm/sched: move calling
  drm_sched_entity_select_rq") for older stable trees.
- Drop the drm_sched_job_init() kernel-doc removal so the fix
  backports cleanly to stable kernels that still return -ENOENT.

 drivers/gpu/drm/scheduler/sched_entity.c | 36 ++++++++++++++++++++----
 1 file changed, 30 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
index 03e68b410..f3e1d01f9 100644
--- a/drivers/gpu/drm/scheduler/sched_entity.c
+++ b/drivers/gpu/drm/scheduler/sched_entity.c
@@ -595,14 +595,38 @@ void drm_sched_entity_select_rq(struct drm_sched_entity *entity)
 	}
 
 	sched = drm_sched_pick_best(entity->sched_list, entity->num_sched_list);
-	rq = sched ? sched->sched_rq[entity->rq_priority] : NULL;
-	if (rq != entity->rq) {
-		drm_sched_rq_remove_entity(entity->rq, entity);
-		entity->rq = rq;
+	if (!sched) {
+		struct drm_gpu_scheduler *fallback = NULL;
+		unsigned int i;
+
+		for (i = 0; i < entity->num_sched_list; ++i) {
+			struct drm_gpu_scheduler *s = entity->sched_list[i];
+
+			if (!s || !s->sched_rq)
+				continue;
+			if (entity->rq && s == entity->rq->sched) {
+				sched = s;
+				break;
+			}
+			if (!fallback)
+				fallback = s;
+		}
+
+		if (!sched)
+			sched = fallback;
 	}
 
-	if (entity->num_sched_list == 1)
-		entity->sched_list = NULL;
+	if (sched) {
+		rq = sched->sched_rq[entity->rq_priority];
+		if (rq != entity->rq) {
+			if (entity->rq)
+				drm_sched_rq_remove_entity(entity->rq, entity);
+			entity->rq = rq;
+		}
+
+		if (entity->num_sched_list == 1)
+			entity->sched_list = NULL;
+	}
 
 	spin_unlock(&entity->lock);
 }
-- 
2.56.1

