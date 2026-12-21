Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828257;
	b=ST1qXVzGptsPZSP7wHpiL8sNLzmZT8q133atF80zsfvlOlJe7KKzqH4OYBQnWYXobfiV
	 92IiNTNobWV0cU5gxANjfC5Zh2JyrbmPkhq0+IKrcVk/BpK0ksLeSQwIRb+TLOtfY5IHJ
	 MgCQP2eGOqM19wweqo4DTTLeiuy6539mwOU0LUy008jPAwy2UMRPyMLZatawDc2NIdnj0
	 x0v5914+ThgA/NdvNcVOQ1eWJsdCVPrdw1MolFKjpMD7sTYCUftWBimfeEuxwrMBquBQy
	 OMP+2/Bv6cxbGXmEtyCaIKFlWOAEy9noALk2/XzgRiVWsDZY81vFpDN8Yv482TxKpIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7g6SrpYK5MTwvSvMr6JTIYCpmoup24aLswtYlSWnEp0=;
	b=ss0AQREDJvKmbBghQU8XKW/8wL6Pl0fjb5A8K31DJt4mn78LhH0nzoZli8xpwGidaa6U
	 YL65BBdnCtZwGpLlFG/AbYqb/v0gPo5le0FJyEKxvTynEpN8ub99rxWynTLXE9bpH4vkl
	 kkjQ5Miy4V756HMI1DAD8HjqUdlYomQwT1J8vb4k9lfWaCylPooRv7Hydj/8wL3hKXfR1
	 EXNK+/CFXxe0VhCh2R51r6GeXQbxs+6wDKh+/D5UTajASdH8ZGSZ7/lYboDj0P0EM5t0C
	 Osgupw34++hgQ/aUmhGEGQFamcnZARW/OfW019U4anz2aqiwGcB3eIFrwMabDSNoAVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d3tC8jvg;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC176606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:44:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC176606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d3tC8jvg
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38ac3fbf066so41751eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 20:44:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797828256; x=1798433056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7g6SrpYK5MTwvSvMr6JTIYCpmoup24aLswtYlSWnEp0=;
        b=d3tC8jvgPYF6jovBsgOU9DfJpWepnGWkzsuYa8imxTYCnV4jKr/SKmLyFfj3RqUUYU
         w4YQiLMp9i/gETwAUJL3Awef5ckcw4L0/k52cqBI6fPXBSD7sAdzXPKv9Y8nTi7lGBlf
         UxUexpsC8LLhzbH6EITYvluimjQ/t5Me7bFjqqiibibfbguixmiAaeiMKSC9LzGZqzNL
         8eh7SLwi9kbMFpeOdeG+yRbppqOk9e2n1pPzjo8k577llE+xo98mGu51OP7n7XSGvUIZ
         8+L+/J0DSnCeXHIrkmDtUyTuc9yBdUIp/TdZc5m20RlB5PRz+Pk2Plw2TV6jj9wn5G4g
         WfRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797828256; x=1798433056;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7g6SrpYK5MTwvSvMr6JTIYCpmoup24aLswtYlSWnEp0=;
        b=GeV7HdpGEf3PDd40TocjNk6VPN5EtQ3O/Sutac+Y7+/02d4cLUQDPF12ycCVONppL0
         qKhgIyVXDmjvLn78Z7jazqyJ7NUxCfdRtLQuhcxlOOSAaGuJhiM2VHnsQVJB6lk9zzIT
         LauugrBRf+PE8Cwi7B5DMmJJQtgvc2/dj9BFAKrAcXpY4r/zTkh7lbpGxjP/Y4hQn/Sk
         ZIHPSaNPvfOl7b042f2bppG4l1vYFL7ZWMaenfTFaAoWG1+XZ3FdBS1PRHpH7aawkzAo
         +Z3EkUZIONHWvuY+V+1KF2aS1w8R71eLlpTkt1bNVV0XXGTiWiFUGO0ieq316F+kvPtt
         ULxg==
X-Forwarded-Encrypted: i=1; AL+hErEJFAckNRdldP1rY5/OC6ZYjbLn1RyWNkI4m3Bv/0OwTtnbEm5ckkkaszdVFFbAaTnNZzBnrZBZG7ccjXw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEX9L041ujU0VmVN8fsIsq8UujX4ZCqY1g883beDN0l9i7AxM5A
	zhQOoYTQJNP4xfOyTDW3gkWpU1C8akZJG0syHUsYFDdgGT1m+cgc7ByO
X-Gm-Gg: AZFdTZdATa5B2uYS6lCtx/cRIUIBcFYIJsSApGPYNj1F/vyZTY9uQvVvPGDzybA2oxc
	eG8FIl7vYt1Ym9A2kdLOw9WeVP7+YOmD2RKBBcnL11+oScB0pWX6utbumOjmlCRzZcBvgSqpXqe
	wdpJv3RG8oZbba/0jwdL91x3B/MH8LU2dQ5wdXunkCcFh4YA1+lwr686r9RyzyLfKImwEB3dnrx
	B4d6e4UhRBfUrE3H/jsbh+KJuFv5G9RNa0/L3GUN4yVRHdpmhZ4J5zjW+l8GZxcl4N27gBJ2Zr2
	j2EbOOhmRrpPJYTpOLw1iQaRXsgG4CgDEcBNohCDIbHXBvpNC3DGCOroXvaBeB+jrlLvIP+c/09
	P+y9pCVMaXQGSNfDx6WFONnu1kGLWQ9SRbxUUUb9DWsNx6pJtlXSthR1j4GHeZS4tOKnlRUe6Ro
	M78dEuyVkRwyETkkf63OkmOjo6OusBcJwGuds9nwQMXmLnUxOVp95ZhAfkZGsaePTNQurIOCfPr
	SwKAPYcFwqcapyLU4T8y6kItwWJvNu+Vz3aNotMC7w24d5JzkzDtYDKMq3YclPleXEO1VUSXqwd
	Ci9J7ZZrkVsxNFt+hP2nYe7gcgCKl171IefgR/cQ+oWEWg==
X-Received: by 2002:a05:7301:78d:b0:38a:b527:8597 with SMTP id 5a478bee46e88-38ab5278725mr3848677eec.2.1797828255837;
        Sun, 20 Dec 2026 20:44:15 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30051csm20673152eec.5.2026.12.20.20.44.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:44:15 -0800 (PST)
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
Subject: [PATCH v4 1/2] drm/lima: fix NULL entity dereference in error task dump
Date: Mon, 21 Dec 2026 12:44:05 +0800
Message-ID: <20261221044404.1858030-2-wirsbf@gmail.com>
In-Reply-To: <20261221044404.1858030-1-wirsbf@gmail.com>
References: <20261221044404.1858030-1-wirsbf@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lima_sched_build_error_task_list() derives the lima_ctx from
task->base.entity, but since commit 96c7c2f4d5bd ("drm/scheduler: set
entity to NULL in drm_sched_entity_pop_job()") the entity is cleared
before the job runs, so a timed-out job oopses when error task dumping
is enabled. Before that commit the ctx could already be freed, as
lima_ioctl_gem_submit() drops its reference right after queuing.

Move the pname and pid debug info from lima_ctx to lima_vm, which is
already referenced for the lifetime of each task, and read them from
task->vm in lima_sched_build_error_task_list(). This avoids any
per-task submission overhead and initializes the fields before the VM
is exposed to userspace.

Fixes: b78edd46f6a9 ("drm/lima: save task info dump when task fail")
Cc: stable@vger.kernel.org
Suggested-by: Qiang Yu <yuq825@gmail.com>
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
v3 -> v4:
- Move pname and pid from lima_ctx to lima_vm (and initialize in
  lima_vm_create()) instead of copying them into lima_sched_task on
  submit, as suggested by Qiang Yu. This also fixes the data race on
  lima_ctx_create() initialization reported by Sashiko.

 drivers/gpu/drm/lima/lima_ctx.c   |  4 ----
 drivers/gpu/drm/lima/lima_ctx.h   |  5 -----
 drivers/gpu/drm/lima/lima_sched.c | 18 +++++++-----------
 drivers/gpu/drm/lima/lima_vm.c    |  4 ++++
 drivers/gpu/drm/lima/lima_vm.h    |  5 +++++
 5 files changed, 16 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/lima/lima_ctx.c b/drivers/gpu/drm/lima/lima_ctx.c
index 68ede7a72..c3f993378 100644
--- a/drivers/gpu/drm/lima/lima_ctx.c
+++ b/drivers/gpu/drm/lima/lima_ctx.c
@@ -1,7 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0 OR MIT
 /* Copyright 2018-2019 Qiang Yu <yuq825@gmail.com> */
 
-#include <linux/pid.h>
 #include <linux/slab.h>
 
 #include "lima_device.h"
@@ -28,9 +27,6 @@ int lima_ctx_create(struct lima_device *dev, struct lima_ctx_mgr *mgr, u32 *id)
 	if (err < 0)
 		goto err_out0;
 
-	ctx->pid = task_pid_nr(current);
-	get_task_comm(ctx->pname, current);
-
 	return 0;
 
 err_out0:
diff --git a/drivers/gpu/drm/lima/lima_ctx.h b/drivers/gpu/drm/lima/lima_ctx.h
index 5b1063ce9..95cdb305f 100644
--- a/drivers/gpu/drm/lima/lima_ctx.h
+++ b/drivers/gpu/drm/lima/lima_ctx.h
@@ -5,7 +5,6 @@
 #define __LIMA_CTX_H__
 
 #include <linux/xarray.h>
-#include <linux/sched.h>
 
 #include "lima_device.h"
 
@@ -13,10 +12,6 @@ struct lima_ctx {
 	struct kref refcnt;
 	struct lima_device *dev;
 	struct lima_sched_context context[lima_pipe_num];
-
-	/* debug info */
-	char pname[TASK_COMM_LEN];
-	pid_t pid;
 };
 
 struct lima_ctx_mgr {
diff --git a/drivers/gpu/drm/lima/lima_sched.c b/drivers/gpu/drm/lima/lima_sched.c
index 9a1e6b9ec..2457286f1 100644
--- a/drivers/gpu/drm/lima/lima_sched.c
+++ b/drivers/gpu/drm/lima/lima_sched.c
@@ -277,11 +277,7 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 	struct lima_ip *ip = pipe->processor[0];
 	int pipe_id = ip->id == lima_ip_gp ? lima_pipe_gp : lima_pipe_pp;
 	struct lima_device *dev = ip->dev;
-	struct lima_sched_context *sched_ctx =
-		container_of(task->base.entity,
-			     struct lima_sched_context, base);
-	struct lima_ctx *ctx =
-		container_of(sched_ctx, struct lima_ctx, context[pipe_id]);
+	struct lima_vm *vm = task->vm;
 	struct lima_dump_task *dt;
 	struct lima_dump_chunk *chunk;
 	struct lima_dump_chunk_pid *pid_chunk;
@@ -294,15 +290,15 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 	mutex_lock(&dev->error_task_list_lock);
 
 	if (dev->dump.num_tasks >= lima_max_error_tasks) {
-		dev_info(dev->dev, "fail to save task state from %s pid %d: "
-			 "error task list is full\n", ctx->pname, ctx->pid);
+		dev_info(dev->dev, "fail to save task state from %s pid %d: error task list is full\n",
+			 vm->pname, vm->pid);
 		goto out;
 	}
 
 	/* frame chunk */
 	size = sizeof(struct lima_dump_chunk) + pipe->frame_size;
 	/* process name chunk */
-	size += sizeof(struct lima_dump_chunk) + sizeof(ctx->pname);
+	size += sizeof(struct lima_dump_chunk) + sizeof(vm->pname);
 	/* pid chunk */
 	size += sizeof(struct lima_dump_chunk);
 	/* buffer chunks */
@@ -340,14 +336,14 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 	chunk = (void *)(chunk + 1) + chunk->size;
 	memset(chunk, 0, sizeof(*chunk));
 	chunk->id = LIMA_DUMP_CHUNK_PROCESS_NAME;
-	chunk->size = sizeof(ctx->pname);
-	memcpy(chunk + 1, ctx->pname, sizeof(ctx->pname));
+	chunk->size = sizeof(vm->pname);
+	memcpy(chunk + 1, vm->pname, sizeof(vm->pname));
 	dt->num_chunks++;
 
 	pid_chunk = (void *)(chunk + 1) + chunk->size;
 	memset(pid_chunk, 0, sizeof(*pid_chunk));
 	pid_chunk->id = LIMA_DUMP_CHUNK_PROCESS_ID;
-	pid_chunk->pid = ctx->pid;
+	pid_chunk->pid = vm->pid;
 	dt->num_chunks++;
 
 	buffer_chunk = (void *)(pid_chunk + 1) + pid_chunk->size;
diff --git a/drivers/gpu/drm/lima/lima_vm.c b/drivers/gpu/drm/lima/lima_vm.c
index c1b75b15c..c6058ba32 100644
--- a/drivers/gpu/drm/lima/lima_vm.c
+++ b/drivers/gpu/drm/lima/lima_vm.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0 OR MIT
 /* Copyright 2017-2019 Qiang Yu <yuq825@gmail.com> */
 
+#include <linux/pid.h>
 #include <linux/slab.h>
 #include <linux/dma-mapping.h>
 
@@ -223,6 +224,9 @@ struct lima_vm *lima_vm_create(struct lima_device *dev)
 
 	drm_mm_init(&vm->mm, dev->va_start, dev->va_end - dev->va_start);
 
+	vm->pid = task_pid_nr(current);
+	get_task_comm(vm->pname, current);
+
 	return vm;
 
 err_out1:
diff --git a/drivers/gpu/drm/lima/lima_vm.h b/drivers/gpu/drm/lima/lima_vm.h
index 3a7c74822..e0d237022 100644
--- a/drivers/gpu/drm/lima/lima_vm.h
+++ b/drivers/gpu/drm/lima/lima_vm.h
@@ -6,6 +6,7 @@
 
 #include <drm/drm_mm.h>
 #include <linux/kref.h>
+#include <linux/sched.h>
 
 #define LIMA_PAGE_SIZE    4096
 #define LIMA_PAGE_MASK    (LIMA_PAGE_SIZE - 1)
@@ -36,6 +37,10 @@ struct lima_vm {
 
 	struct lima_vm_page pd;
 	struct lima_vm_page bts[LIMA_VM_NUM_BT];
+
+	/* debug info */
+	char pname[TASK_COMM_LEN];
+	pid_t pid;
 };
 
 int lima_vm_bo_add(struct lima_vm *vm, struct lima_bo *bo, bool create);
-- 
2.56.1
