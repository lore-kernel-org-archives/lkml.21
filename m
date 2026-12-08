Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723802;
	b=DzBqxZplMOaTzNv4kGvtiKScp6cWjLTNBY3R8vKuDmBSRBmnx6E0QmDzhLxzL5J6Ld5c
	 b3iZM3xDyQsAeGbY1jHcvayb0U22tJp2N8fJN03Eqs6dfELio80x0PkqNCLhMq0AKL51N
	 HHkwhhI3U+eaF6mAP2wVWApBUJuflYpXUJwqBPhN3eqBQWj2sVgdoyWoLt4e+YZ2x4JWD
	 +0ays/TwwovKZXcqiSOOdr0AgggRcj5hpRKoncwOt/dDELrAlrDeJPWPf3tHxto0ZbGX4
	 H7Fmkksoftaw50udaplTK5WnCKsO03uy+H1zUfBtCmcYjNr9fXRAAvgw3Kh+rFEELRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jBFGZtMCX2+aff2E8ElQHhKYFpBCSewl7OMy+S0+Xn4=;
	b=uSfAgGaUGgXGcyzk5mNXFhTciYW64IqvdBeecn1kQKWrVXgwaGcGaeBkJXf3QiULw3P9
	 kAlQZLmEguV7y97jxXiWkA6lj+qbz8dHAgsYpEh0mxZIlt4pmfQyfPlFPR+Nzxqv4p91g
	 QnJapitCfoBdgJiy910bQ1k0pEyg/oVS9yfqlXZA98wEOXaoPz9V+dJ6Z2+mM81XMGt80
	 Y+owZLTsHe8rhC4cs264NTpupzEtnrhBb+BCbMOePg4churlTz07UVaLW3abcPVrtOHVZ
	 51ZIoIHH9o2asa7akADiF8NSEMMd7gG4lIJ4G625pYt1B1TWJCx2EK5GWDutZWViIaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NAexX9Ar;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB0D606A684
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DB0D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NAexX9Ar
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2ed3df47bc7so13832825ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:56:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723802; x=1797328602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jBFGZtMCX2+aff2E8ElQHhKYFpBCSewl7OMy+S0+Xn4=;
        b=NAexX9Ar2vzcJ6Oi+8ajpjk9DZK1pOGc+NBq8ZQMAXa4q81xkeQsOiNlxeRnGpuQRP
         Py7m+YSaZHd269QIPeF1BSCoU7KIeHCb5ZLoTOZnOrJPInJJOf0Vi5zvaupMGLWQQEM0
         Nw62QMbFF3d24k0iouTgAkiSKVBQpUz5Zt2LFjqFCGUsFieOD68S2DkNu+60/2PZj3Dh
         GPBW/p1etUCiZwZLGD+OVVgss6y8oJ15c2ZEhaNbV6FauJObOyh8HBjgXxjGaW6iL4zP
         pmPkU2nDyqZSeRGhLuojjCztDyjgo2IqpoWryBZZEWrwSRvehfnkhE6FqvSUTuvXqmrH
         rzcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723802; x=1797328602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jBFGZtMCX2+aff2E8ElQHhKYFpBCSewl7OMy+S0+Xn4=;
        b=n3lATn3X9dFhpYfefy6KFJlEFFA/9jVTPk9C0TkIvgKvH6GF0EXabQDVdI2PKhTPb5
         dgOjHNh67mJSnpFa0CuOS1z3nXmkm5ls72ZxQMkyU55aPvno+Y1bCSyUyt6MNT2B9Zsv
         9eYuRVI9AIGChW3qe11UvEqX/Aw3Qpzh3pKwr0TaGgA7JXXyvozSGgwzkzTtAnauS52q
         7DFnxnI4jPu8kqcQVwR4gbuEmTZ/rTgDaY83YS3r4ZstmRNYWphfT5R4ApAXZGkvx7km
         7JXJBacCCL4kNGg8BaxSCjXy6w6LId9mRIrv3c8Zu4P5CplJgvSzpsKY91FCCkp5qOpE
         dYPw==
X-Forwarded-Encrypted: i=1; AL+hErFOWPi7QYlPJZNGuiIYpvsNmycvyTPYq5YKbMutm7Xz8IayqZO/khBPkIiENmf8x9PiVQvdJrUP8gu+Y8w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHla2TGYGjpn3+QJ6N6Yp6LhMLu0x9MlYt60RIpt9C+MGzcwSRY
	kd90JIeZIomvEuRrDlghjuQ4ngSKsWf5DhZ+T0oEcGSGbhT7VUUGzvIg
X-Gm-Gg: AZFdTZeXSrvnwnd9aUpH7kGLBxrD98febS5/3ljJ5AXOkxEU0Cy2fLqhg/OvudtvbQn
	j8e4v5HvkVKPAfPZvX+zrwnWPFQY9PLZcfhw+C35qVl8b9qYOvoXRUJ/tuQVw7/T7k8i5Fk6CSN
	5hCweweVn/rlhffxJzyifHcfbGwMPJ1wHshoOx/1oaKwKdqHfj2+2TC52fXriGA4Yqf8JTTHIy6
	rnOVN1XgD8h5xp9PciQWC4c6KvKkPHGedSVJiW6IX6XvAAKhmxrhc0QhBKwguTo9e4kh5cYiyJW
	x7OC1p7x5cYIIfAsOs5xb9VEsmLZSkTsKRcNYmsPN4/4vmXkCac+3VA6QoBqUuFLX+1YasVbCPg
	lgM9IrdyJmhNuhRQkp33lBL5r9IPVRCnzw6z1Jor5MTfGVzUEwY+RAbazuFfw0PFynrI88azQOd
	unXq+xG0XYmBFs2N1rFo51TBQSIb1hBRXGDv7149+qiIu5s7CeB29xx2NSxP1X8k764POUvJCLd
	sBBSd83dukxoUu+6SC5+codyq3/Z55QVuRJjqWKn4zdV/sgcLVr7RelneAu5KRMjrom2wrK7Gus
	9Zfl7xG04NbxCH+x+p374/MtJQ==
X-Received: by 2002:a17:903:2acd:b0:2ef:d8ce:83e6 with SMTP id d9443c01a7336-2f1e7fa89famr163194285ad.0.1796723801699;
        Tue, 08 Dec 2026 01:56:41 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793fe6dsm66356265ad.44.2026.12.08.01.56.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:56:41 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	lima@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Li Sheng <wirsbf@gmail.com>
Subject: [PATCH v2 1/2] drm/lima: fix NULL entity dereference in error task dump
Date: Tue,  8 Dec 2026 17:56:32 +0800
Message-ID: <20261208095633.2973963-2-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208095633.2973963-1-wirsbf@gmail.com>
References: <20261208085104.2881023-1-wirsbf@gmail.com>
 <20261208095633.2973963-1-wirsbf@gmail.com>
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

lima_sched_build_error_task_list() obtains struct lima_ctx via
container_of() on task->base.entity. However, drm_sched_entity_pop_job()
clears sched_job->entity to NULL before dispatching the job, since
commit 96c7c2f4d5bd ("drm/scheduler: set entity to NULL in
drm_sched_entity_pop_job()"), making ctx an invalid negative offset from
NULL and causing a kernel oops whenever error task dumping is enabled and
a job times out. On older kernels where entity is not cleared, ctx can
already be freed while the job is running because lima_ioctl_gem_submit()
drops its reference right after queuing.

Copy pname and pid from lima_ctx into lima_sched_task at submission time
and read them from task in lima_sched_build_error_task_list().

Fixes: b78edd46f6a9 ("drm/lima: save task info dump when task fail")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 drivers/gpu/drm/lima/lima_drv.c   |  3 +++
 drivers/gpu/drm/lima/lima_sched.c | 18 +++++++-----------
 drivers/gpu/drm/lima/lima_sched.h |  5 +++++
 3 files changed, 15 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/lima/lima_drv.c b/drivers/gpu/drm/lima/lima_drv.c
index 9a0eb1092..ad6536707 100644
--- a/drivers/gpu/drm/lima/lima_drv.c
+++ b/drivers/gpu/drm/lima/lima_drv.c
@@ -154,6 +154,9 @@ static int lima_ioctl_gem_submit(struct drm_device *dev, void *data, struct drm_
 		goto out1;
 	}
 
+	strscpy(task->pname, ctx->pname, sizeof(task->pname));
+	task->pid = ctx->pid;
+
 	submit.pipe = args->pipe;
 	submit.bos = bos;
 	submit.lbos = (void *)bos + size;
diff --git a/drivers/gpu/drm/lima/lima_sched.c b/drivers/gpu/drm/lima/lima_sched.c
index 9a1e6b9ec..17c39ff7c 100644
--- a/drivers/gpu/drm/lima/lima_sched.c
+++ b/drivers/gpu/drm/lima/lima_sched.c
@@ -277,11 +277,6 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 	struct lima_ip *ip = pipe->processor[0];
 	int pipe_id = ip->id == lima_ip_gp ? lima_pipe_gp : lima_pipe_pp;
 	struct lima_device *dev = ip->dev;
-	struct lima_sched_context *sched_ctx =
-		container_of(task->base.entity,
-			     struct lima_sched_context, base);
-	struct lima_ctx *ctx =
-		container_of(sched_ctx, struct lima_ctx, context[pipe_id]);
 	struct lima_dump_task *dt;
 	struct lima_dump_chunk *chunk;
 	struct lima_dump_chunk_pid *pid_chunk;
@@ -294,15 +289,16 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 	mutex_lock(&dev->error_task_list_lock);
 
 	if (dev->dump.num_tasks >= lima_max_error_tasks) {
-		dev_info(dev->dev, "fail to save task state from %s pid %d: "
-			 "error task list is full\n", ctx->pname, ctx->pid);
+		dev_info(dev->dev,
+			 "fail to save task state from %s pid %d: error task list is full\n",
+			 task->pname, task->pid);
 		goto out;
 	}
 
 	/* frame chunk */
 	size = sizeof(struct lima_dump_chunk) + pipe->frame_size;
 	/* process name chunk */
-	size += sizeof(struct lima_dump_chunk) + sizeof(ctx->pname);
+	size += sizeof(struct lima_dump_chunk) + sizeof(task->pname);
 	/* pid chunk */
 	size += sizeof(struct lima_dump_chunk);
 	/* buffer chunks */
@@ -340,14 +336,14 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 	chunk = (void *)(chunk + 1) + chunk->size;
 	memset(chunk, 0, sizeof(*chunk));
 	chunk->id = LIMA_DUMP_CHUNK_PROCESS_NAME;
-	chunk->size = sizeof(ctx->pname);
-	memcpy(chunk + 1, ctx->pname, sizeof(ctx->pname));
+	chunk->size = sizeof(task->pname);
+	memcpy(chunk + 1, task->pname, sizeof(task->pname));
 	dt->num_chunks++;
 
 	pid_chunk = (void *)(chunk + 1) + chunk->size;
 	memset(pid_chunk, 0, sizeof(*pid_chunk));
 	pid_chunk->id = LIMA_DUMP_CHUNK_PROCESS_ID;
-	pid_chunk->pid = ctx->pid;
+	pid_chunk->pid = task->pid;
 	dt->num_chunks++;
 
 	buffer_chunk = (void *)(pid_chunk + 1) + pid_chunk->size;
diff --git a/drivers/gpu/drm/lima/lima_sched.h b/drivers/gpu/drm/lima/lima_sched.h
index 1a08faf8a..b6ee5294f 100644
--- a/drivers/gpu/drm/lima/lima_sched.h
+++ b/drivers/gpu/drm/lima/lima_sched.h
@@ -6,6 +6,7 @@
 
 #include <drm/gpu_scheduler.h>
 #include <linux/list.h>
+#include <linux/sched.h>
 #include <linux/xarray.h>
 
 struct lima_device;
@@ -31,6 +32,10 @@ struct lima_sched_task {
 
 	/* pipe fence */
 	struct dma_fence *fence;
+
+	/* debug info */
+	char pname[TASK_COMM_LEN];
+	pid_t pid;
 };
 
 struct lima_sched_context {
-- 
2.56.1

