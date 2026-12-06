Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796550030;
	b=MFA4s5+Eg5L/8hrJeqyz6KoHvBiCTGnCm1nu05aP3t0joBETxl2C8FBBQ/gnBV60/pPx
	 mzbwEE1K1i3N+fmVqrM09+hFvLXq9uPcasLc4AUrs7K6zfmcklJf/wHp/Q3DDuNu9gmh8
	 ugLuS4vpcgJbrQP7w4/H5TS1oj8QmDqhwYxgZGpwaYwUkAUgzd/vR4KiTQI8xVNv9ihei
	 KWjeALUFq+EVrY42/tXmChv0dOvSnyKGMjgzCow4zpO33UbxlDoQtiBsjKuZVL+MZGk+F
	 ObDi8GTV6BzGAMjVNP3DIOmTtysd0L7DgdlmUDrGkzRJyKQQWA8nvr8xgpL8l4WGjKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796550030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ts4FgVTp6OBZ/mq4vnGeSltO6cF6qQ5yBhft1sm8oUs=;
	b=QLAPpxeQ3e0l4koG0NWBU0AXN9lJtjjw/lPw9E4cAvTJPY8AHjRAW4ykcur2Zi5T+P+l
	 Vm7Y7T75ade4CzeEN91tZyydy3W36Wml+UX9EqsA8jUeOO3suQHUqOGnmjCeQcgqX0sZT
	 /Lf3WMx4fIEdyV+YrZqpyV+iPlC+Ykyc2r/D7dzkgy2zibFjNMRB0TtLTo87yMDCJElB2
	 IZuUsL/jPUaMzzGOP/pJImNl/QGedXu6ienESF8Drr34Gl+eeOxaTGtVOHzsGQbJ8pvue
	 Od6t6sZf2WlBymnmChYWEec806IsFmZskxqI837s54Irl7khOndfuTAJri0N2h2kR5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rd81yvQS;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B86606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 09:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39B86606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rd81yvQS
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b40a522c00so283655a91.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 01:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796550029; x=1797154829; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ts4FgVTp6OBZ/mq4vnGeSltO6cF6qQ5yBhft1sm8oUs=;
        b=Rd81yvQS/Vp3OqVgKSTs1pfszmyt0g/a7uwEpzuXoEWZZiGCTlGcxxpcUbCfHFcepS
         ZXBScNQ/olohEqFBkzQ6ndWb0as1U6MzTRpT1snaPH6euJjBX0Rte7f9314ckTTUzbD8
         XgsXGh5QfJYX4p1cJu0nXOcMUZVhBhumU9B54SIC2mXqJ9Gli3Nx4hpAHUuaP59/31an
         dTf2hqGR9RHUtztHFP3icmLWHN17P3Hs04b6ix1uSf2gd8i6eUYZK4MSdVTQuWUq9XDr
         mNX6d/IQ/as/n4qI2s6nq5VFRRu1nzRz/eucuyTh+hUd0Bc+pQQVaOMOlbDJhIUTmeDi
         rzjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796550029; x=1797154829;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ts4FgVTp6OBZ/mq4vnGeSltO6cF6qQ5yBhft1sm8oUs=;
        b=JGxNibyOGCnNEvWoolY+elh9mzvb9+Z6pxaLXY6ohhNN778n/x5qMPpXTS9TGwxmrN
         M5w49FIZkBtrG6293+0OJkCgq2fFIUoFoGn8ht0EBc4f354kN/gW2MttHVfX5wHfBy+i
         37+zubg8L5Sk+Q4AlY1/iLTeBT0cmULRTwBarF1pfPCkBPNBdn5+Gs2af8CNbI55ju8R
         q+G55M2TU1DuV6JtWabhz5EpIFw7GklIE8ZqPRZFR4LXIkpU/VDOkEvXdLVpXi2ixljG
         hn3PDdlSfS9Dg1uxwzruCfnox7wxSwZx7mZ+6x5I2J2rdaHlIt3/yhU58ptEE0AzAzaH
         JWBA==
X-Forwarded-Encrypted: i=1; AL+hErG3QC7sJIoTOCm5/FXm1pqj689PRkurWailYmVNbnNZ72UqIFr8Owmfgh3eDddfLPOOTwu3JZZj+xV5tJQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJcs7S/MRe4ftskSVxP5xgRo5KrKGiNkSzYKB/bt8UnWYnBICJ
	CTdUT+ml+I2gBL67kbdGfOhDtajRdap4rsbkQq3r1nOPQ7oVcCz/Ed/A
X-Gm-Gg: AZFdTZeBaMEd5BRRPKv1KWjNp8hTlnPw6sM618KyvQVy5n3cxB1OLoxgmtS20781bWK
	poiiFpXfA1sOuKwLQE5+uB6OZuFL1s2RaEetP0wtcDy5mc8lEWF7jmYXqcEOoqiDwUaE3m22i/Z
	0cuTfpc+QerU/gTtnnUp81Az4374pLgfWmZAtxBWam+mqDI7+QtLWK6YLVfzAEXYmtqZmGIXiyh
	89SpMQpbMcfTrl8fk0oDJvbP+0MfyC5KP4qcyTiMEt73Hw2gJ545eGY9O7iEl9rB1p3sxVoC3mt
	JfSgkULhL31EbQMqa1cdy8fs+ir5os4FQrgsOhvafHjVnOStW2FGs3Nv4X9ZzrkeWUAc9eXNoQV
	jdYrRyn/xODvjD7a1Od6aCyz2R3XjZ4UlmjYFnnlOpXe2+EBmgtQuczJsT5F6Giy4RKZFEIjVWj
	gQw/RqtkhkP72YsNpp2Z9rrXExXvuuF5KrSEloN885Zbmj3imywxNg/IUBOavzbP+I10a/4dbso
	FlW1b1kXbAegg+Lb462qLsCZrJvXpdziJpw41Y/i4kJTed2RnUy4/FKYpZQ4WQaQuEAu4qjSnTD
	IRE8kPtNWPDUXvU2/SDb/GpF5w==
X-Received: by 2002:a17:90b:4c04:b0:3b3:c107:8458 with SMTP id 98e67ed59e1d1-3b612406271mr7505354a91.5.1796550029514;
        Sun, 06 Dec 2026 01:40:29 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc73566sm12046152a91.17.2026.12.06.01.40.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:40:29 -0800 (PST)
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
Subject: [PATCH] drm/sched: Preserve entity->rq when no schedulers are ready
Date: Sun,  6 Dec 2026 17:40:23 +0800
Message-ID: <20261206094023.852192-1-wirsbf@gmail.com>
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

Commit 2df5efb45425 ("drm/sched: Remove redundant entity->rq
initialization and checks") removed the !entity->rq checks from
drm_sched_entity_kill(), drm_sched_entity_flush(), and
drm_sched_job_init() under the assumption that entity->rq can never be
NULL once an entity is initialized.

However, when a multi-scheduler entity calls
drm_sched_entity_select_rq() and all schedulers in entity->sched_list
have !sched->ready (for example when amdgpu marks rings not ready
during reset or teardown), drm_sched_pick_best() returns NULL and
drm_sched_entity_select_rq() overwrites entity->rq with NULL.
Immediately afterwards, drm_sched_job_arm() dereferences
entity->rq->sched unconditionally, and drm_sched_entity_push_job(),
drm_sched_entity_kill(), drm_sched_entity_flush(), and
drm_sched_entity_wakeup() likewise assume entity->rq is non-NULL.

Keep the existing entity->rq (and entity->sched_list) when
drm_sched_pick_best() returns NULL, matching single-scheduler entities
and preserving the entity->rq != NULL invariant. Also drop the stale
-ENOENT warning from the drm_sched_job_init() kernel-doc comment left
behind by commit 2df5efb45425.

Fixes: 2df5efb45425 ("drm/sched: Remove redundant entity->rq initialization and checks")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 drivers/gpu/drm/scheduler/sched_entity.c | 16 +++++++++-------
 drivers/gpu/drm/scheduler/sched_main.c   |  5 -----
 2 files changed, 9 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
index 03e68b410..2fc6802e7 100644
--- a/drivers/gpu/drm/scheduler/sched_entity.c
+++ b/drivers/gpu/drm/scheduler/sched_entity.c
@@ -595,14 +595,16 @@ void drm_sched_entity_select_rq(struct drm_sched_entity *entity)
 	}
 
 	sched = drm_sched_pick_best(entity->sched_list, entity->num_sched_list);
-	rq = sched ? sched->sched_rq[entity->rq_priority] : NULL;
-	if (rq != entity->rq) {
-		drm_sched_rq_remove_entity(entity->rq, entity);
-		entity->rq = rq;
-	}
+	if (sched) {
+		rq = sched->sched_rq[entity->rq_priority];
+		if (rq != entity->rq) {
+			drm_sched_rq_remove_entity(entity->rq, entity);
+			entity->rq = rq;
+		}
 
-	if (entity->num_sched_list == 1)
-		entity->sched_list = NULL;
+		if (entity->num_sched_list == 1)
+			entity->sched_list = NULL;
+	}
 
 	spin_unlock(&entity->lock);
 }
diff --git a/drivers/gpu/drm/scheduler/sched_main.c b/drivers/gpu/drm/scheduler/sched_main.c
index 1a40a3549..b990a49df 100644
--- a/drivers/gpu/drm/scheduler/sched_main.c
+++ b/drivers/gpu/drm/scheduler/sched_main.c
@@ -584,11 +584,6 @@ EXPORT_SYMBOL(drm_sched_resubmit_jobs);
  * of struct drm_sched_job. Take a look at that struct's documentation to see
  * who sets which struct member with what lifetime.
  *
- * WARNING: amdgpu abuses &drm_sched.ready to signal when the hardware
- * has died, which can mean that there's no valid runqueue for a @entity.
- * This function returns -ENOENT in this case (which probably should be -EIO as
- * a more meanigful return value).
- *
  * Returns 0 for success, negative error code otherwise.
  */
 int drm_sched_job_init(struct drm_sched_job *job,
-- 
2.56.1

