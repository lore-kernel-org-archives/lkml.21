Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643007;
	b=GQSDi5NPRsp04iWoYPCVlbIoSQz9gAsrWE1XnGSFhjEbKvuSFQLMcoupl19suR0Cthyf
	 lX6k9L3pU+NM5yX1d1se0K6IQaWNeKmQpxKLoFMWf9XsO2QN5cNxrRwZVWx644tZSvmwo
	 myX/IZQlaKe3P1EvHNJIwVDK0pCvoTEDLrl/sMwv5MRWbb7FfJ3Vu+XjNYiABymWjSIMQ
	 Dgh9bv/oPqeqjvFnjhnIVAZBOdPccMcYXmESNR4pBrpAJGrJL+QCgBycutWHEfDA5EP0f
	 PBiHFK9nuYdp1ZltXmGuued1BAtlQHe1uy6d+el69Zjo0sbHS3BMn5dAOf6xZHd14ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AjiD1T1bliGbmVOUEubFHOjQvardh5B5xn1pX7Z+//g=;
	b=cfRi9FIv+0cxdCWpqbW+QlScPNtKK5xXiIr90OneuK/VrjA5EBokFnmTok4gI0ouSC+4
	 K2uJAwkXBThmanCNAEwuaz0iQy6zpB4WfN5RE5BU+A4YbvmDgnTv5gdyzQYxhrHV+Z9iB
	 rjbLnDgj11IjslQksw+yLdF+zxhanyRkMVIdpbxV2RnuZAevQFEQFVm7ob3EHBK1e7WlG
	 ShPo5ivVtM1eZgKdtXnNUaOQUHjUF6nl6Cal/tVDxoVwR/6+iJ3K820wxMreKGtu7x7dz
	 7dB32wBA/k5ZqcQJqQfUPjbYTHiwp+NZeNsX08wbPqzcI4tjZHxpoH6jSdljWZoTmKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X7sey+5Y;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EAC3606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EAC3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X7sey+5Y
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0d23553b1so4752365ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:30:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643006; x=1797247806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AjiD1T1bliGbmVOUEubFHOjQvardh5B5xn1pX7Z+//g=;
        b=X7sey+5YLhLHxHmJwEEaxozA3suG3vU5+U0lzc9YJEGSB3vwgXDbFza6hKzg0NZ2Ys
         0DRFpl+X2171uLa5nIaK40linnEMlB7E+eYM0FRY/Jwc9OnmtLSgXN5sdBvh27sOb9kV
         iN9VdxAIEGmU6NSuvFARGwZQ6B3T/TYbWiQsxO5OaZCKb3HGBiGqRPqAStAO9j1fckwp
         2HheAmYpyLvglPY3Clv4AZW3bj5S40EbWAKnVNTfgxUWKqwlCulHC9ibHVcJp6Z3ZeV2
         +7iFwlAkdGj9qzVOiMMutZtxljFF37wK6BY6OAxletPQn3Zl1e9kM0ZtSM1GilHkA638
         ilIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643006; x=1797247806;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AjiD1T1bliGbmVOUEubFHOjQvardh5B5xn1pX7Z+//g=;
        b=nrMY8UQBCBmcIMSCVpsftri+e/DZEjo2FnLynxt5Z2mU8Zl+yDJN7ls7VoNqcNBfE+
         rnk0KvoZEp91wNHenI+Arw9gZVKnyx6SF61H5nYWfIrekEDyZ/2e7ewyDC0xYq6TShYV
         gVbQm3tamLnwyOIleZfFggPZ4JWgjbK6se7oT6bBg0ZXDIGleRdUEqkveCmL9pkZArvk
         XIMDpJiLq5Hfge/z6DdtF+a6afawTD/wMwhUtLZOxX/wwyKbMNuLLo4DGpzGncska5sv
         3+Odn+sEVHrHVOvNzCG4eYqDE42A0WUZMN6mEK0Sv7F1SgHNyOlO1gbtrdX5Q8wdmpwL
         hn8Q==
X-Forwarded-Encrypted: i=1; AL+hErFxxAAPd1RzNqFMb0JqHJ4Pc7lEtzpfNBph1Tn3yVQXw/Qd/KIxIyG3Wk3xiikTfeOTC3wCoyIz9G9CfSU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJar4bmk490HeZrO3lNlGHSmNKWgfZ+cHD7ABH/R5OZpiR+sFJ
	jYI7FkJkvLA6d9MmW5uLRvlPy+VVWSkFaxRZEy7AjB8hQ/QexaeiWRUA
X-Gm-Gg: AZFdTZewZ0OekjPYTEki0Lqbye5H3Yk+M6q11vcJA2ol0gOHFvP6PIQ4a5h8AYjDKu1
	vf2oKf4OyeqqBdua6o7aEQNIcd9MWuC7G6wVacn7ivx6ePj2cGnERBzCgVJEci0bxfPNialToDi
	R+NqK0C5oGZpDjly9q5LACCw6+1poqW7GBvs1GFM6n2ZYfIKfDVWh8cp0peGLTWnlbcxMJg9dgF
	aI3ZQ72cIfi/DvlQKXIm+L2YJr2jl/ZM5OcVa/SpZ66HbNyhMrLHX+L2himMJqACGA0vQIpWekb
	gCIkK/J8m266VHRgB4HWQ6pyHmWcJVxnjwHZET33vAOUoWFyoVo75Zfwd4pa6kvb5QMc7LEgUxC
	9/EGqiT6Wc0+fRxnTEo22n0UAMMBBYCknGzA+MZLG88g9SmGz5DXLyIHNh0zOWHIEvdTF2XT0r6
	ayuFphyik/g29rCAJuSfQJfE1ebmUHcStpxn7Z1GlxpJ0g8KytBYFZalhaSTVV34kEvtXdltBjs
	qBiETNlmNdZFdiJt7UgENnHrWjzBI0M2rSSb1QjbPDRMg6FJ+AYtjOd8ui1odcFFzmLz8dL8r5y
	Mcsfq22Uhs8Ln5fxRafkT8+g/w==
X-Received: by 2002:a17:90b:180f:b0:3ac:9c37:9422 with SMTP id 98e67ed59e1d1-3b60e069b35mr11899328a91.2.1796643006289;
        Mon, 07 Dec 2026 03:30:06 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6168ca65bsm7546502a91.4.2026.12.07.03.30.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:30:05 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Philipp Stanner <phasta@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Danilo Krummrich <dakr@kernel.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] drm/sched: Preserve entity->rq when no schedulers are ready
Date: Mon,  7 Dec 2026 19:29:59 +0800
Message-ID: <20261207112959.1981265-1-wirsbf@gmail.com>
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

Keep the existing entity->rq (and entity->sched_list) when
drm_sched_pick_best() returns NULL, preserving the entity->rq != NULL
invariant and ensuring that a pending single-scheduler switch via
drm_sched_entity_modify_sched() can still take effect once the target
scheduler becomes ready.

Fixes: 6d602e031103 ("drm/sched: move calling drm_sched_entity_select_rq")
Fixes: 2df5efb45425 ("drm/sched: Remove redundant entity->rq initialization and checks")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
Changes in v4:
- Simplify drm_sched_entity_select_rq() as suggested by Tvrtko: drop the
  fallback loop and only update entity->rq and clear entity->sched_list
  when rq is non-NULL.

Changes in v3:
- Guard drm_sched_rq_remove_entity() against a NULL entity->rq and scan
  all entries in entity->sched_list for a valid fallback.

Changes in v2:
- Add Fixes: 6d602e031103 ("drm/sched: move calling
  drm_sched_entity_select_rq") for older stable trees.
- Drop the drm_sched_job_init() kernel-doc removal so the fix
  backports cleanly to stable kernels that still return -ENOENT.

 drivers/gpu/drm/scheduler/sched_entity.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
index 03e68b410..326f6a4cd 100644
--- a/drivers/gpu/drm/scheduler/sched_entity.c
+++ b/drivers/gpu/drm/scheduler/sched_entity.c
@@ -596,13 +596,15 @@ void drm_sched_entity_select_rq(struct drm_sched_entity *entity)
 
 	sched = drm_sched_pick_best(entity->sched_list, entity->num_sched_list);
 	rq = sched ? sched->sched_rq[entity->rq_priority] : NULL;
-	if (rq != entity->rq) {
-		drm_sched_rq_remove_entity(entity->rq, entity);
-		entity->rq = rq;
-	}
+	if (rq) {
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
-- 
2.56.1

