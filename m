Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556605;
	b=w9NpB+tC3J9U2V/bfayIHedcxKrIU0i5cxxejof0elGevObnqbeON3s7res2972g2F9Z
	 jXfwrhbQMaRjxD8tevBK0wjXIhkmlbtVnwhSGZGL4kjkFWMqMVsIN25tDkLELyklDWzJZ
	 ISRLHnG8ai+v2Yqe0JBDZ5UbiESTk85/5MvCtCB5ZXRZ1RS5WBioWH6r1/g+EbacsU5bm
	 gF+TKO1ukaoYGsjDOqYzw27uo6P7n3608ag3MI0j7zPxi7dlwAGRa3Bey/pYds7zKVS7b
	 SJEPk9DlMnsTJ/H7gYUCs5o3MKjDxjlX6tb4QKsb8uJrTwk3lwwhe1mT6Gg34Y3wR0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HYYeW2s00XFOkV2/vxyRNjLWlf84HTR/AfFkjc5yFfU=;
	b=bNuNWANChrW7LPGNO0Zcv95OXHIPa6z9hDAs1IT4ykW4orBnF8BB9uspro2kjtducnpN
	 zaPIOvMXtoKhgWOtGP1A2PT8Fc+2rtz4niXu/tSK7TEkkfYEGhr9+ed/EDUMicJYPseaQ
	 xPhKb41bgb0sLeTarhyYbN4M9qqlWc0JDuyuVqv1GTqgKjGHdyxqhMOb5k0q/YwP0d5PZ
	 TJJppV/VZa9z/y7OV0bxZCYkr3ficO+zRWY78LfiG8Uqqur1OFFel2YzGU5naNXvleecb
	 nxEnfk5sfQTGBAAdHUSbV3vjWNRxhZTxPxC7F0jDKs94OUP0A7oI2i/IXI4K/Yi2cBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pk6v1ZNe;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB25606A326
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 11:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BB25606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pk6v1ZNe
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f18f7d27d9so1267195ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 03:30:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796556605; x=1797161405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HYYeW2s00XFOkV2/vxyRNjLWlf84HTR/AfFkjc5yFfU=;
        b=Pk6v1ZNepZTKqI/ODhwLA+7nuvB+xMFDa7H6g4ZIBfXzvMlFp/Bu6Td6T/GOeU5isn
         Lr3FEKlsiSPCukXJT1HReE1ihRhupbgDbyR+tNYoWJw/h87rkZSbSufP5OCAXL9+cQqL
         Lct0NnMczF/3KiXanoALr8qeOTFrzD6TleC3ThwuGIs4SZqAvREcoLcFPGQ5Od3iFt8g
         Vm75UFkoKuFv2S7+EDSIjLXIq1I2qU5jrZyCf+jWeiB/ceT4XTWFB3/tDCnhmlXBFdTr
         aOiEqMCvZAMCrdgUjpaEbUesFytPm8OXC8v3EKfGtcyVdZPCPn48OHiqHLnniBKrBij8
         PjYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796556605; x=1797161405;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HYYeW2s00XFOkV2/vxyRNjLWlf84HTR/AfFkjc5yFfU=;
        b=r6QW9Q9W8jTtX0jDCZFDfWjK9yQJMRd0rllzqr2pU6enhdivEyTTYJjOR4CDImL1yA
         iiBZhmuqFuxqbEbcCsWEusss6+ckaWSfjmbqeJ4xtt0dZoJ5icekv1nb35CSxJRIroYy
         d/tqci4+asxJsqxw6F5P+ocBt8eYK8x4koO6DRwZdd18tDlC/jIEi9PXBGmJ2g4iHqym
         44VAcpWVZy99XAe6aXP8NLraNJEKEtKkiqSG01BnN8HND/BmlkgeyN8pAxeZ5pjyej0O
         BhFqr4vJC6ltkj7Efx+N8LCC6HQMXppAQ2LwCwI0R4U6lZv2YRJgDZF8wYbXOuW3YGFm
         l6Zg==
X-Forwarded-Encrypted: i=1; AL+hErE42NMc+dvYr97VuJ73TxMePKRIZNuYn98zY7BMJ/gvsAAUT+0BTkOzCcxpqYN+X1dYEDA9F6LLZqL9oo4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEx0QZsweNn0AgZVUGUcWhTuQYRXbLdFQJlOHxmkQpmQzrYr8ol
	Efh5H2Chj/7knE8Ydpqm8+V4D9V48g3YgdaWWeZ9OfBP8Qq/IoGgi12e
X-Gm-Gg: AZFdTZfdOHgYYxi4S+Q2o348Jzp5dTs3n2NChsxRv0wUkVaMviP+/E8FXRguAryvzJm
	ucFOl9y4L68SVwsxiWsHaS13wggBIdihp2yOITL4QDqvoLby6TH8H9wqKhqinDm/km0FetBPSEA
	3OQ7v3paFOmBbzQmBS3xh/frpv/9QDXYNzzJpDQ9FqzwZwiYZb5cunDQVN423M0nt9E82g3OA4F
	uDFqtFAyfHkbn093C4t/T4iep+qjCLr3xgO3rQQ9PElEVtUpZ0aRnc6Gogmkwz6ZQn2Tru4HQ+n
	nZCh5FzL9s6FzZyy2AUV9hoiGz+ezER3oXNdgbn4+SHqP9BeAejws55G7mtSvjC/qA02MIKi0xh
	f9Y3SgfGzJP9c0Y0UQ4LE3tzhY8Iox1CNSprhTQ/i51sSab0TLayMglGUKfv2Tgdgk6AOEOaVCk
	rDCNXcqy/2BHjPmsc3NVBbpdgy2Xj3UhDU1U/GAdYHKJ766/20YIt0g0yPFoBQK+AKoDdujF2nm
	guVCKXrRA766h2501zzBgj6+M86NRDlvYcjeM6LXyC3ryfsQkoSBXDlC32ql/ZkAw/Mw2OCxXgz
	loRkTvMy/07p9SMu/liobmWN0ezMJK79eSfscraJvFcYLaM=
X-Received: by 2002:a17:902:db06:b0:2e9:5714:607b with SMTP id d9443c01a7336-2f1e7fb4c75mr85272245ad.0.1796556604707;
        Sun, 06 Dec 2026 03:30:04 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791ac5bsm35979985ad.27.2026.12.06.03.30.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:30:04 -0800 (PST)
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
Subject: [PATCH v2] drm/sched: Preserve entity->rq when no schedulers are ready
Date: Sun,  6 Dec 2026 19:29:58 +0800
Message-ID: <20261206112958.929358-1-wirsbf@gmail.com>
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

When drm_sched_pick_best() returns NULL, preserve the existing
entity->rq if entity->rq->sched is still in entity->sched_list.
Otherwise (for example after drm_sched_entity_modify_sched() replaces
entity->sched_list to restrict jobs to a subset of engines), fall back
to entity->sched_list[0]->sched_rq[entity->rq_priority] when sched_rq
is non-NULL, matching drm_sched_entity_init().

Fixes: 6d602e031103 ("drm/sched: move calling drm_sched_entity_select_rq")
Fixes: 2df5efb45425 ("drm/sched: Remove redundant entity->rq initialization and checks")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
Changes in v2:
- Handle the case where entity->rq->sched is no longer in
  entity->sched_list after drm_sched_entity_modify_sched() by falling
  back to entity->sched_list[0]->sched_rq[entity->rq_priority].
- Add Fixes: 6d602e031103 ("drm/sched: move calling
  drm_sched_entity_select_rq") for older stable trees.
- Drop the drm_sched_job_init() kernel-doc removal so the fix
  backports cleanly to stable kernels that still return -ENOENT.

 drivers/gpu/drm/scheduler/sched_entity.c | 31 +++++++++++++++++++-----
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
index 03e68b410..de9e1e75f 100644
--- a/drivers/gpu/drm/scheduler/sched_entity.c
+++ b/drivers/gpu/drm/scheduler/sched_entity.c
@@ -595,14 +595,33 @@ void drm_sched_entity_select_rq(struct drm_sched_entity *entity)
 	}
 
 	sched = drm_sched_pick_best(entity->sched_list, entity->num_sched_list);
-	rq = sched ? sched->sched_rq[entity->rq_priority] : NULL;
-	if (rq != entity->rq) {
-		drm_sched_rq_remove_entity(entity->rq, entity);
-		entity->rq = rq;
+	if (!sched) {
+		bool in_list = false;
+		unsigned int i;
+
+		for (i = 0; i < entity->num_sched_list; ++i) {
+			if (entity->rq &&
+			    entity->sched_list[i] == entity->rq->sched) {
+				in_list = true;
+				break;
+			}
+		}
+
+		if (!in_list && entity->num_sched_list &&
+		    entity->sched_list[0] && entity->sched_list[0]->sched_rq)
+			sched = entity->sched_list[0];
 	}
 
-	if (entity->num_sched_list == 1)
-		entity->sched_list = NULL;
+	if (sched) {
+		rq = sched->sched_rq[entity->rq_priority];
+		if (rq != entity->rq) {
+			drm_sched_rq_remove_entity(entity->rq, entity);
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

