Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762097;
	b=UBPsJdf1w3CP71bLwAgh+TYWD6VBmb1riMqUTT5g3Q/kEUHIBZU53OGIr9zcHWkrFBAS
	 NlvCwCfdILWFi4CP4LFYKu9oVg588lqXyVjBT2ui6jNSXCBFvs+STHbbW1JyuzN3uyvHs
	 Agpzpu6D+W1D0nRr7CftJdBzl4oLZ/hxtii2WGW6zasqqlCntYO2nBsHlTnzH3HGmf22f
	 9MuomqsA71RlSjmCvi0KJh7w++C48+zpIm+GJIyarUgCukagF33euNm9Q9SW9zdNePbhy
	 fbuZE82w/ZRvOT8MFPmhKjvtVmYl3kZZJrzvRgpO3eWnfNykcQig9nf2l06kMFu1eZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t38fEUc0XLLdUh/sGVfnau76AVnXO5zjspXew+ic1xc=;
	b=cc24gf7koec602smxL5aPKczB7nTBVHoD72ShdQVNECsVBG73zbQGuNBqtGbWHyN5aGI
	 ZGMaqboLwDTl+ekPt7WDrYFMWND5DYHQDtQFelch49GF2/nKKAMiXml6IdhYey89YUhld
	 UMB6WeLWWn3id7rwBhMFxKWzYXLtsN9ASRD9UrEt/8+c5UBJbM/rrf2yjHVaeoIlCjmbY
	 p4bDSuSNmr7YnWVZtmJGR6ZpEYXQ3jn/MIZ1qm4Oxm9mH+rqLy8WJZDlVXqo65nHLJUvQ
	 SbZolYA04cJRGC5PakkXrWBALqoo4XjixONzbj93K0DFVDVe8BW97VKQyBga4s5tRTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ipmNTDWr;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89532606A681
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89532606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ipmNTDWr
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f71ffb62ffso136865ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 02:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797762097; x=1798366897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t38fEUc0XLLdUh/sGVfnau76AVnXO5zjspXew+ic1xc=;
        b=ipmNTDWr17xnNZ5ewIhptZzCGn+ZgSd2DPPvzfBi+58JP/Rw3yeaPZNUgL/9bQFI1y
         HYbbDOYyRDZW4mW+NGbOjiqKOX/M8krNqiwpMtbkPLHLkXst0Rt+AIQ7QLfH1c2Lw+hI
         s+XoQz2FmkMczwgcf22/67PxDTfabMpkL28lDwDc/l4LNyJoKZuqWNfKW791UGq4IePf
         VxLr/941loF7wLxwW6WVr2kZOzEkZml1dC8BAl6UMrMaoVmYKbHLAb7HZXasPRxS2iCA
         gWdUNPfxjWQP6VEn1kZeq9K9PgFuL3OBxhsQVa9xG9UHeEDR7O84mZC+aMsDWPm3mJW1
         m0AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797762097; x=1798366897;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t38fEUc0XLLdUh/sGVfnau76AVnXO5zjspXew+ic1xc=;
        b=x4Jr94FMbFNgms/Y5oStCLQUxEb8V40miLz35ubMxgwpteR+PG6wGj4xYOw3QpGnz+
         nIxyg+s5sLmy+ADpqxjv2u4mI3koq79nc8LtThvO7ChuAXLzy2BAniXm1wQLsSOEyuUL
         uyBQ0j0c31uV2gfzKoP+tymADbnQo4tndAHxIsUyEFFjC7WcdZ0Gq4EdlJxTc34Us8If
         WTSpzT8ltjtwifgZghnO2stZG7scU2ffbqasAjND7ukWaTvuXqFs83S2tftLgbk0eHLo
         /2FPAkUA0JQbkZGFbmxNSymyzJzpfh4t6LOo6xVhcTqQX9w67VAaSNL0Z5mn0Eh1PMLf
         QPqw==
X-Forwarded-Encrypted: i=1; AL+hErGTnLAw8VE/EAvSI5qqYenm7eDgZrAFYxW7wFg152dxmsv6j257hRG6xFSQvuVJDC68YraLwgAIqf7O3CA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGh49xYTVwKgypHuh823T3ahJO9naHr9DOp/yl8OcFqa9E5qPML
	PY++D0T+aLAFg2OVvTJItr7U2ALL9xsLZ9YEl2dldlOo9PH84bDfX/hE
X-Gm-Gg: AZFdTZe3EOHASoMNw2FfNo6l+N6XncvAYjn0ayBX7wkfZyi/tdq0SOHyQ6zKg8OVw1Z
	1Lm5sdz6QFCWsKqw5GMHsSdSBu1qLL1zTjibE4RWULnhgwLxiZ9lZ32JFZqlBzElN1alpWLaey5
	i/tSsLGwZmFb4V2KMn6FPxTV+AhxgiIrIatYf3uKyQ+bwwDgbnP9WCA9EV4y4//O62HPH5pfTzh
	dHmExOmzpl+BymUFzlFIbHvJpMEHvYAc4GyIISZJzu+N+vHz066hG55U2yRyGmWalj+KNuVohZk
	63qxZcDeqYgeiLw6abmc1RgB2eMTOjB/empauRMyf2DlQozHNS1g0j7CxYaZpspbu+4sgjMjJH5
	F0wklizGCYGHage67xtxVmdjD0ofKqppOJVNkIsapzg3aWm74BWBjxbA406OzgSl3HUw6mvdO9l
	gJj6/LQO7hXEO/bY3TXGntzWH96Mpx447mKAoQltEBHoxR1RlLlNmgFt1eLzbZEXtCHPQGwU5PP
	DBoWaRbJ7oxLgMwp6vuhYRn1xVuNfLSxNgnl0tn/NlqDbAcG5Kswyo6wJA8+eqFtfUS9GDhQtiU
	c01NOl1QlcxE6dM3yCMkcwvRXkxZBPS3YPeJQHA9BhGcrR4=
X-Received: by 2002:a17:90a:1009:b0:3ba:7d5c:bd40 with SMTP id 98e67ed59e1d1-3ba7d5cc914mr2112493a91.6.1797762096827;
        Sun, 20 Dec 2026 02:21:36 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm6485706a91.0.2026.12.20.02.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:21:36 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	lima@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] drm/lima: fix NULL entity dereference in error task dump
Date: Sun, 20 Dec 2026 18:21:27 +0800
Message-ID: <20261220102128.1492541-2-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220102128.1492541-1-wirsbf@gmail.com>
References: <20261220102128.1492541-1-wirsbf@gmail.com>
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

lima_sched_build_error_task_list() derives the lima_ctx from
task->base.entity, but since commit 96c7c2f4d5bd ("drm/scheduler: set
entity to NULL in drm_sched_entity_pop_job()") the entity is cleared
before the job runs, so a timed-out job oopses when error task dumping
is enabled. Before that commit the ctx could already be freed, as
lima_ioctl_gem_submit() drops its reference right after queuing.

Record pname and pid in lima_sched_task at submit time and use them
instead.

Fixes: b78edd46f6a9 ("drm/lima: save task info dump when task fail")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 drivers/gpu/drm/lima/lima_drv.c   |  3 +++
 drivers/gpu/drm/lima/lima_sched.c | 17 ++++++-----------
 drivers/gpu/drm/lima/lima_sched.h |  5 +++++
 3 files changed, 14 insertions(+), 11 deletions(-)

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
index 9a1e6b9ec..5e418ed39 100644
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
@@ -294,15 +289,15 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 	mutex_lock(&dev->error_task_list_lock);
 
 	if (dev->dump.num_tasks >= lima_max_error_tasks) {
-		dev_info(dev->dev, "fail to save task state from %s pid %d: "
-			 "error task list is full\n", ctx->pname, ctx->pid);
+		dev_info(dev->dev, "fail to save task state from %s pid %d: error task list is full\n",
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
@@ -340,14 +335,14 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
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

