Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014466;
	b=q3Uq/zFD+0buqKiUmgTaiHwhQp/aygc75Rfw4nIAqcAeSksjd5yD42xzD6Ae7uaxKm44
	 D0V9M9pkQJCDix2o5RmNUZtUD1SwTFZi4fH4hhyDBdjR6yq6NuaTP1C30bR75pVQ6y4CE
	 B6wJGpLvCshENB5P4iNiV+9Jrkz18wZveHEtrRScf9f+UOifZTUqfCn5rHF5bzkFznVeM
	 dgpBmyd7ZGzf2KvHvdT3fqvpRYOiKWChbXgloGeBYZOOPy/ayTsR0ij5erWRBJEnuDa5e
	 2ZIMlDhIHktonCWFaL6HP4cFjWTkklvXA0HW6KPKRY1ijhE0R/Wqn3PgOtYsTKz8h9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ko+GtTSlbsUeciBfHXf5tbFKJk50XNmBNuNb19OkmZo=;
	b=kELAOXmLOM63l+6BUp9kSYdq3g5yTfoSucSbdsvjGCzVsxB3oARde6v3/W4AXseIFa67
	 imlBcxNwUkQKoZLiXbWZpPTRaSj6J4jY57YJcuKlQJ9PId49js7cAuXiYqGT5qFnWrvvv
	 FWjJWVT5OfPaqTB7eKGDsZOexNvtwvpemVbFWZ6Fahk2MnuLKhbrPpCZiO/2jHlOpiEtu
	 f9svfuEZMQxdLKz+fjb/6uKVsmcxVboZQBFtG2ncp9nOkCL4S7dd8tuSnVtS3PU5sEVGe
	 vgnSItjeYTfXzUWNgEIc9IoPhmaYwO9CB9cPdcXnnUS0Nef/ShU5hNTnJ52lVVzuoyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=oF7HSete;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F037606A334
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F037606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=oF7HSete
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so3177630a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:54:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796014465; x=1796619265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ko+GtTSlbsUeciBfHXf5tbFKJk50XNmBNuNb19OkmZo=;
        b=oF7HSetesrNWsMs6kyMCddUB46VM8Za9OxyhOPkfw8+m5WlrRdF7tnLIwIhmN+Vlxf
         jUdLog6OZSdkJUhRqjJI47FVcWC70UOpT1Kz+WI+ky9QYttmO3mfc5NXAA1qO14DvbHT
         sJQkQooZeits2hLrpyTBKXJ3zPN3f7lzgF9MI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014465; x=1796619265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ko+GtTSlbsUeciBfHXf5tbFKJk50XNmBNuNb19OkmZo=;
        b=Q5+VQ9vqkFWgWbQIghJHvPNqRAwd6e5fNB97ihzQ6iK3uUIJDa6L8Pj35DWFBqdzwW
         xcmfddkXId2gJTFz7RoR7pkSfD9PP0lE3wqeF1IMTh0PDHf9e9xdjfBXU3lRo31nvOrm
         SC0oW5B8WvNtMz0uIG5DW4vd+5Ox/ZKmExwzrvV0Ao8iimq+MEuJnPpluQwCGt9EmN7P
         XeCSULfuq1/U6jd7PPelnP4IKSwudkk0FgifGbA9EP3bIxa5KFvqcl6Sd3CrfR6KZ0wL
         x5WRZWf/Nu7VcQbxIG5CumnuD+Os17dhvQzYBLo5BZqWMjmWkNo2KZOub/7FN1vxRuTj
         g20Q==
X-Forwarded-Encrypted: i=1; AL+hErEiooPYk5yuGpG9Go15hzpPIHzroZEkO1r4ZITpNer9TezK0jCebVPzkmO0fAiFsaz1hPagi77S+s2T/6M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+JkBTyTcZBS5TyzSO3d4k9/zMR2/cHxFciwAPJWtVlUVeYJymz
	FR3xJWeC3vpSksgD94QtjkEcHWgrrKTfRmwa5lM4XTENZ9OpDwg+oVtVRUwyNZoVgg==
X-Gm-Gg: AZFdTZeJ6lidiujEdQFvV6E0SV/7GC1t1OOPXixp98TBeta99moXwzLuuGpJVCNT55q
	rs0JKgMkj212c4QJqg2rfsCztfekeBymBpPaTTA0mb2pVf63fsNwVwLVxsCgZgY6idkeXSb31Nr
	21kJ5w4CL+vic5mjOqRo5nGEVOqBSAkqsGYs+Nzt+OcOLot94v0Mo6ruzSXPuO0qJaWQT0n6uFL
	Ch/QjIiYHyx9dA5O1XovM//SPJ/D2x6mi8w+wvXGoyAtK+crOwbF6aMZmVWo2XWP6vdnI4TCnRK
	wZ8q5M/1lLSevzb1JF3eQCPAtVEJq6jdKLG+T0zpdSM96vah3VCzqc7/mLNHGX9YtwTtsT8dvJJ
	VxBBxA2s2bIjehYsb89vuDv2mIDqEOSmkrLkd9rSoTlt09iS4+FJypwnUmeW/LhJOAvD/T4LLGh
	MiEo7BAhSDjnlUE8N/9AlDSL2UdJJeemIY30H3cizCpr8g/ke4DDrZyMc1jVIwt+Q2e1mdiIpNZ
	Fi/5p7urNzM3ElJ/UcPnNuqbgsCwWuuZoTiB/nBMAaQWe+x8FoXKlQ4z3gP40djbF4lY/11DC0m
	ZM5yWAFQOw9rvYrZOiG6fy0OSuVRvjofwES6VBaFL2lexNQOjsBeGwFUFUFNfrU7Rix0OoG5uBp
	qWYVuAIyAsXGsBy9Br1g2Mb7ZDGK2q3GrIUUW51o=
X-Received: by 2002:a17:90b:4c0b:b0:3b4:12a9:2e1 with SMTP id 98e67ed59e1d1-3b41c931d36mr33067197a91.33.1796014464706;
        Sun, 29 Nov 2026 20:54:24 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:e1cb:bd66:877f:94c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm53558632a91.7.2026.11.29.20.54.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:54:24 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>,
	Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	stable+noautosel@kernel.org
Subject: [PATCH 1/2] zram: avoid rollback UAF in zcomp_cpu_up_prepare()
Date: Mon, 30 Nov 2026 13:43:38 +0900
Message-ID: <20261130045410.68479-2-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261130045410.68479-1-senozhatsky@chromium.org>
References: <20261130045410.68479-1-senozhatsky@chromium.org>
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

A task on CPU1 can grab CPU1's per-CPU compression stream pointer via
raw_cpu_ptr() and get preempted before taking cstrm->lock.  If CPU1 goes
offline, the task is migrated to another CPU while still holding its
pointer to CPU1's cstrm, and zcomp_cpu_dead() destroys that stream under
its lock.  When CPU1 starts coming back online, the task can resume on
that other CPU and acquire CPU1's cstrm->lock while
zcomp_cpu_up_prepare() is still rebuilding CPU1's streams.

Currently zcomp_cpu_up_prepare() sets cstrm->buffer before calling
zcomp_dstrm_init().  If the resumed writer acquires cstrm->lock, sees
cstrm->buffer != NULL and starts compressing, and zcomp_dstrm_init()
then fails, the rollback calls zcomp_cstrm_free() without cstrm->lock,
freeing ->ctx and ->buffer under the active writer.

Splitting zcomp into separate R/W streams widened this window: before
that, the rollback could only follow a failed ->local_copy allocation in
zcomp_strm_init().

Move the buffer vzalloc() calls out of zcomp_{c,d}strm_init() (renamed
to zcomp_{c,d}strm_ctx_init(), paired with zcomp_{c,d}strm_ctx_free())
into zcomp_cpu_up_prepare() and zcomp_init().  Because ->buffer and
->local_copy remain NULL and untouched on the error paths, nothing reads
->ctx and rollback never races with a resumed writer.

Fixes: 2efa9e9eb4db ("zram: permit preemption with active compression stream")
Cc: <stable+noautosel@kernel.org> # depends on the zram R/W stream split, not in stable trees
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/zcomp.c | 83 +++++++++++++++++++++++++-------------
 1 file changed, 56 insertions(+), 27 deletions(-)

diff --git a/drivers/block/zram/zcomp.c b/drivers/block/zram/zcomp.c
index ad8c7dc73922..365845af465f 100644
--- a/drivers/block/zram/zcomp.c
+++ b/drivers/block/zram/zcomp.c
@@ -45,16 +45,21 @@ static const struct zcomp_ops *backends[] = {
 	NULL
 };
 
-static void zcomp_cstrm_free(struct zcomp *comp, struct zcomp_cstrm *zstrm)
+static void zcomp_cstrm_ctx_free(struct zcomp *comp, struct zcomp_cstrm *zstrm)
 {
 	if (comp->ops->destroy_cctx)
 		comp->ops->destroy_cctx(&zstrm->ctx);
+	zstrm->ctx.context = NULL;
+}
+
+static void zcomp_cstrm_free(struct zcomp *comp, struct zcomp_cstrm *zstrm)
+{
+	zcomp_cstrm_ctx_free(comp, zstrm);
 	vfree(zstrm->buffer);
 	zstrm->buffer = NULL;
-	zstrm->ctx.context = NULL;
 }
 
-static int zcomp_cstrm_init(struct zcomp *comp, struct zcomp_cstrm *zstrm)
+static int zcomp_cstrm_ctx_init(struct zcomp *comp, struct zcomp_cstrm *zstrm)
 {
 	int ret;
 
@@ -67,28 +72,24 @@ static int zcomp_cstrm_init(struct zcomp *comp, struct zcomp_cstrm *zstrm)
 		}
 	}
 
-	/*
-	 * allocate 2 pages. 1 for compressed data, plus 1 extra for the
-	 * case when compressed size is larger than the original one
-	 */
-	zstrm->buffer = vzalloc(2 * PAGE_SIZE);
-	if (!zstrm->buffer) {
-		zcomp_cstrm_free(comp, zstrm);
-		return -ENOMEM;
-	}
 	return 0;
 }
 
-static void zcomp_dstrm_free(struct zcomp *comp, struct zcomp_dstrm *zstrm)
+static void zcomp_dstrm_ctx_free(struct zcomp *comp, struct zcomp_dstrm *zstrm)
 {
 	if (comp->ops->destroy_dctx)
 		comp->ops->destroy_dctx(&zstrm->ctx);
+	zstrm->ctx.context = NULL;
+}
+
+static void zcomp_dstrm_free(struct zcomp *comp, struct zcomp_dstrm *zstrm)
+{
+	zcomp_dstrm_ctx_free(comp, zstrm);
 	vfree(zstrm->local_copy);
 	zstrm->local_copy = NULL;
-	zstrm->ctx.context = NULL;
 }
 
-static int zcomp_dstrm_init(struct zcomp *comp, struct zcomp_dstrm *zstrm)
+static int zcomp_dstrm_ctx_init(struct zcomp *comp, struct zcomp_dstrm *zstrm)
 {
 	int ret;
 
@@ -101,11 +102,6 @@ static int zcomp_dstrm_init(struct zcomp *comp, struct zcomp_dstrm *zstrm)
 		}
 	}
 
-	zstrm->local_copy = vzalloc(PAGE_SIZE);
-	if (!zstrm->local_copy) {
-		zcomp_dstrm_free(comp, zstrm);
-		return -ENOMEM;
-	}
 	return 0;
 }
 
@@ -333,27 +329,55 @@ int zcomp_cpu_up_prepare(unsigned int cpu, struct hlist_node *node)
 	struct zcomp *comp = hlist_entry(node, struct zcomp, node);
 	struct zcomp_cstrm *cstrm = NULL;
 	struct zcomp_dstrm *dstrm;
+	void *buffer = NULL, *local_copy;
 	int ret;
 
 	if (comp->cstream) {
 		cstrm = per_cpu_ptr(comp->cstream, cpu);
-		ret = zcomp_cstrm_init(comp, cstrm);
+		ret = zcomp_cstrm_ctx_init(comp, cstrm);
 		if (ret) {
 			pr_err("Can't allocate a compression stream\n");
 			return ret;
 		}
+
+		/*
+		 * allocate 2 pages. 1 for compressed data, plus 1 extra for
+		 * the case when compressed size is larger than the original
+		 * one
+		 */
+		buffer = vzalloc(2 * PAGE_SIZE);
+		if (!buffer) {
+			zcomp_cstrm_ctx_free(comp, cstrm);
+			return -ENOMEM;
+		}
 	}
 
 	dstrm = per_cpu_ptr(comp->dstream, cpu);
-	ret = zcomp_dstrm_init(comp, dstrm);
+	ret = zcomp_dstrm_ctx_init(comp, dstrm);
 	if (ret) {
 		pr_err("Can't allocate a decompression stream\n");
-		if (cstrm)
-			zcomp_cstrm_free(comp, cstrm);
-		return ret;
+		goto err;
+	}
+
+	local_copy = vzalloc(PAGE_SIZE);
+	if (!local_copy) {
+		zcomp_dstrm_ctx_free(comp, dstrm);
+		ret = -ENOMEM;
+		goto err;
 	}
 
+	if (cstrm)
+		cstrm->buffer = buffer;
+	dstrm->local_copy = local_copy;
+
 	return 0;
+
+err:
+	if (cstrm) {
+		vfree(buffer);
+		zcomp_cstrm_ctx_free(comp, cstrm);
+	}
+	return ret;
 }
 
 int zcomp_cpu_dead(unsigned int cpu, struct hlist_node *node)
@@ -394,13 +418,18 @@ static int zcomp_init(struct zcomp *comp, struct zcomp_params *params,
 			goto cleanup;
 		}
 		mutex_init(&comp->recomp_cstream->lock);
-		ret = zcomp_cstrm_init(comp, comp->recomp_cstream);
+		ret = zcomp_cstrm_ctx_init(comp, comp->recomp_cstream);
 		if (ret) {
-			/* zcomp_cstrm_init() cleans up after itself */
+			/* zcomp_cstrm_ctx_init() cleans up after itself */
 			kfree(comp->recomp_cstream);
 			comp->recomp_cstream = NULL;
 			goto cleanup;
 		}
+		comp->recomp_cstream->buffer = vzalloc(2 * PAGE_SIZE);
+		if (!comp->recomp_cstream->buffer) {
+			ret = -ENOMEM;
+			goto cleanup;
+		}
 	} else {
 		comp->cstream = alloc_percpu(struct zcomp_cstrm);
 		if (!comp->cstream) {
-- 
2.56.1.839.g22a8290db9-goog

