Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848216;
	b=ExhSEHO1Y0YVGnyzY4fxmG9q2zGhmgJIj/UGkLKnKn7bAkqm2r2L1YpZEMJqSwEFY/OI
	 Vx1+DOhjO1CoTNr53BYZ2D9sLpoE0OqL+zAnlogLVbHLeNvKt+sKrdlOHlVuHUUtteENl
	 EFH7o1mK+p93pNalTTZlMHPZBFebHW0Wmix2v9NZej3AjMh/6X0tQXVAxDk0Q2eCS+M5R
	 n8VaPQRzCTc87ICO7xJEkvu+uLcYTezQV13e11kzXt8VGOKabCmaKS3+mTjwdAfDuc9uE
	 QHEPdCkSPW8UHCO4fm/zS9xv70suPthWSeSQ0qZN3m+3Ervr2IU98ko0iVIw/7q9DLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6xgvRPNgQqjFYliGc54F7qskEhJuMRyNKpgqa/esfYE=;
	b=jpPEJcHfE8j9nK0/q9wDyGfH/92bigLEHfEKFZftQcHbuGczlxw+zvQ7EJuWmnHYh0L/
	 VzFKrenViH1Q7AwBJ4Ccd1WTnrgkLx49x8Zby3ClYzmjOAYAuZQdmXnc+0S3oW3bXtVnz
	 u7Sb8AU+NqTe0uc7v/hwonGZNbRVBXt3SGXRWHTG+fER2rSdPLbdad1rxnYWv7XrHWVfI
	 6x6eeOtGnGD518f5lpA9MSgB8WULmtCAOBtpoH19h7YgNPzbVyLfLNdU97yE51nXldyMz
	 F9mD78SMIK0oLgzN70pE/wbqrno+j/wiiAUFwWi9IxzzPXMi9a+phKsCV+pD8FMw/nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S4T4Ezwm;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F78E606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F78E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S4T4Ezwm
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b53c453402so401325a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848216; x=1798453016; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6xgvRPNgQqjFYliGc54F7qskEhJuMRyNKpgqa/esfYE=;
        b=S4T4EzwmXZ0umvhHRotkgb7IHvG7Jj1KFFeB28VnNG75IGQCsVxXvW9WURFlxpbGJ7
         KOmpfkk8LhUYgI1MNhmvZkdIoj4syrpsii+e9CPPqB5h++5JHNYXh0roSJSK3rr/13Aw
         Umq3pa6SV9WaDgroNn65p/or0bdS/QSb35Z7mK+IUhm9ePwz19p9eTgk7WQv3UKI2X4p
         /cZw3tubS+yvCz/Qwi1DWSVX0InAVuOk2WixDJJtyxgD7b/FIbulqYs7DtmrCjGZBawJ
         Q/4n6gt0esJqlFgvzUcOiYPzQf71ms8R+zUA258MRc34CbKwO8lkQ1hXqDaN5ESnnEcJ
         M+IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848216; x=1798453016;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6xgvRPNgQqjFYliGc54F7qskEhJuMRyNKpgqa/esfYE=;
        b=cVIfrXqq2WL46Wa1ksIMkOJ5HcEEOx8rm5vnrtVpD6uNDok4+iNCk+T6dzxycEZIy/
         PjGfbPoo+ZOEhk304fUbO4WXkdr54m9CyTIuA55IPfx8nJ0n2oFyMYzD2BVzGtuI6ru+
         HPQzLbnoMM4kpZFn/58LwfsdAiD9vFNSUhHbaXysAqPEceQrry2XWifxpB6/ggvZPKHw
         wtrj+DPVgnEmmV1xm8JSmt5o5GfZO44uBZc8nLOH6DsxivNzC3nO7XtZQBvn4UHSYtj2
         tu9OjEn1M8QA4eprhT5qfV0hXjDJvSdH8A6jAHlXwiNVa+3tDfJ7MnJAK/xRjoygkaW1
         acQw==
X-Forwarded-Encrypted: i=1; AL+hErEXKOzxqHRL3F/MsaTJt6eU2E5BV4Pg9VmGyC9r78+JwD3/VwoOAUQHY4Nwir+eNwW4SnJOH4BGxL5YKfg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYrZd9kw8e+2G8JCb2voA2/xWNX0ucVVZ1UOIblrbk84nSXyOp
	pEhct7kYOpW2aZnXqAmlkgkWZoi7Yj+PEDu00GWMW6ReD+k0NtsGZngy
X-Gm-Gg: AZFdTZeSTZuFk7DQ1jS9IQ6F0Rc8mSZ1pUP2m85RwZVQRhl63uDw33xmI2pv663tVas
	WGD8dKf83okFZFpjuTQWo4uiZ8KnX/WRWOv38J/T6lGvs22/O7DKrIyuumOi1Zi7f3KCx5bRMsM
	s3eGqmr53npNWDO8v8RqEXI13qT7X6Xxc+6grvPTPI8lcVESQRg90pq2lsVge3Wr17VBInmPHn8
	ogjjsreMj2Xu7GXexIgRqS3HQjjqI/WbudOWMeMlTR9UznDj/rKAF7e9i1PT3aSPBuBaoAQzjWk
	PH6an2f8356PJR2h5YKXVJvvG5af8cFYk03kbLqG099HX2IV1+yIsX+WwclKSaPq0gkFhkuN6Gc
	Zo6oHYiR68lEg002nC2E0h6oG4XOSZTV+1s5nKso7kl3TuvoWdqkNJOomoskZN+rk7n/VIaDWPU
	WmvyoddxfasVlYnx5scJbIJNYDPI6L0aq/cHG3Bq0Wpzftym3oCUM9hZfdqacq8mFWg3rnOD6xt
	zA/fLpI5xFHlyEWInDK9iaEFdP2lHmt8NHyvxjGPMVDBcF2WW30ayZW8FVX5R2vpqmPIIEviSSF
	ame4AB7KPDx6tCAvmJTaMyZf6D0A1WYItxojpTWGIez8Iw==
X-Received: by 2002:a17:90b:5805:b0:3b8:adae:e1d2 with SMTP id 98e67ed59e1d1-3b9b3ef1c1bmr8245898a91.4.1797848215686;
        Mon, 21 Dec 2026 02:16:55 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d361551sm5542198a12.30.2026.12.21.02.16.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:16:55 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v5 1/2] drm/lima: fix NULL entity dereference in error task dump
Date: Mon, 21 Dec 2026 18:16:37 +0800
Message-ID: <20261221101637.2175315-2-wirsbf@gmail.com>
In-Reply-To: <20261221101637.2175315-1-wirsbf@gmail.com>
References: <20261221101637.2175315-1-wirsbf@gmail.com>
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
already referenced for the lifetime of each task, initialize them in
lima_drm_driver_open() before exposing the VM to userspace, and read
them from task->vm in lima_sched_build_error_task_list(). This avoids
per-task submission overhead and leaves the driver-load empty_vm
untouched.

Fixes: b78edd46f6a9 ("drm/lima: save task info dump when task fail")
Cc: stable@vger.kernel.org
Suggested-by: Qiang Yu <yuq825@gmail.com>
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
v4 -> v5:
- Move vm->pid and vm->pname initialization from lima_vm_create() to
  lima_drm_driver_open() so it does not run for empty_vm at driver load
  time (Qiang Yu).

v3 -> v4:
- Move pname and pid from lima_ctx to lima_vm (and initialize in
  lima_vm_create()) instead of copying them into lima_sched_task on
  submit, as suggested by Qiang Yu. This also fixes the data race on
  lima_ctx_create() initialization reported by Sashiko.

 drivers/gpu/drm/lima/lima_ctx.c   |  4 ----
 drivers/gpu/drm/lima/lima_ctx.h   |  5 -----
 drivers/gpu/drm/lima/lima_drv.c   |  4 ++++
 drivers/gpu/drm/lima/lima_sched.c | 18 +++++++-----------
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
diff --git a/drivers/gpu/drm/lima/lima_drv.c b/drivers/gpu/drm/lima/lima_drv.c
index 9a0eb1092..99f533fd8 100644
--- a/drivers/gpu/drm/lima/lima_drv.c
+++ b/drivers/gpu/drm/lima/lima_drv.c
@@ -3,6 +3,7 @@
 
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/pid.h>
 #include <linux/platform_device.h>
 #include <linux/uaccess.h>
 #include <linux/slab.h>
@@ -225,6 +226,9 @@ static int lima_drm_driver_open(struct drm_device *dev, struct drm_file *file)
 		goto err_out0;
 	}
 
+	priv->vm->pid = task_pid_nr(current);
+	get_task_comm(priv->vm->pname, current);
+
 	lima_ctx_mgr_init(&priv->ctx_mgr);
 
 	file->driver_priv = priv;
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
