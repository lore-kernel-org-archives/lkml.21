Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719871;
	b=kYIkTFHoIewH9Z++Pq0xSsp/WW7NlEqtyduIS0fjKLehlcOly+WXZHwkCVzsf6etcE32
	 q73PQRQuAuZOebGISIAXCFuqAN7rI0M3gnjwITnOFzkj38WFgAQuczcbjxt56PxmFQsp9
	 rs4j3kw3y4diSXfkRhG+XxS1PhPCGh6Lq49/T5U5EjIQc3g81JwVU6QptdJ3+6fZC9ODm
	 sj1g8ARUzeXAqYVwQ51QY+K821gN2+vJJBGYetm0CH49rc1qU+cQzuL8k/gfYceMd6a+T
	 +Zd0Vt0jyY6SSeCfMdD/oxba9CIxeWcU7VNCsvDpDgXJLnTiNYuIksto7p7koLRC/cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pdpgAJ7QE1JnXkHZObPFibnchB/IFrJ/sdSDhNF3tg4=;
	b=uP+pBEpQsXGaNnG76wIO+P70FlvlBhxxMh2bo21taoD4/+uvANgKaFX1nF5K4kKKN1At
	 ZWovgtSPyZDxuW9v6znDnPKHOO1BQr2KWpztVuWgOD682IO4qkvoHQFzJ5fYcFLTpitcm
	 3v9XgFkiJU960WmZobpcj3x6OUwbwJjihmRzwvxyHAhS3Yv71WIoyJPNxAUmH5S4dlsY9
	 EIHzk9XIaKVtCcuO018hbibzBlUqu9w1+gG1o4Pln5xlpvW0rIIjbiTMdBcgDweGcNj08
	 JlI1vdhTAN5dnHv9+/ATtWFzcmSlD7nppSx+AFG8bMh147IHeFRveaIYYT6KaMbOs+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYg4pOFL;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1BA1606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1BA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYg4pOFL
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f1713db53aso5740945ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 00:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796719870; x=1797324670; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pdpgAJ7QE1JnXkHZObPFibnchB/IFrJ/sdSDhNF3tg4=;
        b=SYg4pOFLe/uIKdCcxAJVQeascsy/7uPYDgNDzQpzmRBAzePgPJz2Pu55UvEUTEcJ22
         PSI67NuIVVls8K0nFHaGspDW0vYX9esbU7AikTlR/foLOEFTmXyD3hnmTzh2rDsbWTW5
         hz1fDJJ70MoWjcT1W9tmOgTJeahGWLWfqIw2gcz524ja2gyu5U3yzkIQn9denS8xh/j6
         Fog6eN2+OQ4WLA4tBLlqA7wUenn/5pPA0CB2F7a86OfWStQ+ytxTlsOX0wDXG7btdlbg
         mZBUP4vmMqg8TeZwyJGAr3VkpS1gHI5MNHVTFQfSdGVBxCooG7cHmX5GSdnhrNFOMe8d
         qAQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796719870; x=1797324670;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pdpgAJ7QE1JnXkHZObPFibnchB/IFrJ/sdSDhNF3tg4=;
        b=F9Oh2jUsuOL6NBYkYAPuLOlXAQ37MN1FgSkoUS4O9nA8jqsojSCme/tQ96F7LrlsBy
         lRgVLm6zZQkF8+54CEWBGgLCJl7AZdLZOnlb9FSQbYXTFkLQKSbUVEoETGM/xKQ1rCF9
         Dsso+1i/yRULT/tRnUR0KzIFD9juW7sOn4SBSnEnOBQ/qc+OPl1JDN6QQ7qvPfWPARrG
         dqG0pwCTqzgxQI4j9JQNL+BrrrgPnRQFk6UnreZtHzl3UZ2/5pu4U6vh9gUiA9g010yv
         8K+33cKs0y7JPKX/s7g9Rm2WfASbI0YUILT955Jbp9HKa1iYM6fWxFxm2CmUUu2tpQQs
         GZ+Q==
X-Forwarded-Encrypted: i=1; AL+hErFtmQTXmuMQNDjTiBXyHlHO0aS89cFhWQPRGL9n0h+z6bczYeditGK4MDP6a78hL2RC6EHacmwM5eNEGvI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG22Stmf9LXQDOt5alDmVnadSFGfB40JGXJKo6bhXMYAN8DqYN0
	HVO+s8xbv5P3jNdwO3Q7ZH/kblL0CaJgiZzA/J4H0U/UUOlI4dgG1ICA
X-Gm-Gg: AZFdTZcBsbGE7ZVNUWtGjw08MyKyUaqgycYRXEzBGBh6WmgKpGAzea3sWA/pI3O+/5t
	+0wDueCg6GK4NqL9oWsF05Vlh4Fh1Ujq3Hxf3vhrEaarA2XKo+kvzVDOPB+HsVHbfN2FEbD5k4+
	jcbpdfOUWYjEPs+mNpNdtuvzsysEBOcS/YbZq+LkJMfURkPEIjSGMp4ux/Ux6OFg8iwU1gGGEPI
	A3b3+SqSzBi0JZFw0gnIRLzAE68o9sZQ14N0Vr/k6MXaYqMimMIzPpIxi/LhXxSyM2UiVMDKaYI
	P6RF2P/f+iNUAahH/YislATCNAjnOubeahpJSZhqkiJU884AN4Np/u6r96MrvlTWGj3Iv7bDFRu
	F79FLeZcFmAMFrzCdsAxUVLUEZ+gW/DJTfGJiWyMxnrkNtm8d3HG3GorNcuobJMA4rmzq3RMml8
	5Bo+Eci0Lez0AtSSO6YnVdrZBDBnfCIhD2LhUMouns0iu36Saguz+2gMbj/7plNur3A1ZPUE57V
	IE0hKOLfeN3XiRM7ItZUwtoeKC5SJcjQX27txw7o7J3PBuj7RdGGl0yDm4CG3+8pvmCoAjWLA3O
	QkTDbpd1+JpM6Tw+Ny0zJ/GvGQ==
X-Received: by 2002:a17:90b:2711:b0:3b4:22d:e072 with SMTP id 98e67ed59e1d1-3b612489f37mr15681976a91.5.1796719870071;
        Tue, 08 Dec 2026 00:51:10 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bda893fsm3218292a91.7.2026.12.08.00.51.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:51:09 -0800 (PST)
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
Subject: [PATCH] drm/lima: fix integer overflow in error task dump
Date: Tue,  8 Dec 2026 16:51:04 +0800
Message-ID: <20261208085104.2881023-1-wirsbf@gmail.com>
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

lima_sched_build_error_task_list() accumulates the error dump buffer size
(size, task_size, and mem_size) using u32 arithmetic. Because
lima_gem_submit() allows large BOs and duplicate BO handles in
submit->bos[], the u32 accumulation can wrap around before kvmalloc(),
resulting in an undersized allocation and a heap buffer overflow during
the subsequent memcpy() calls.

Similarly, dev->dump.size += et->size can wrap around u32 when multiple
large error tasks are saved.

Check all u32 size additions with check_add_overflow() and skip saving the
error task if any addition overflows.

Fixes: b78edd46f6a9 ("drm/lima: save task info dump when task fail")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 drivers/gpu/drm/lima/lima_sched.c | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/lima/lima_sched.c b/drivers/gpu/drm/lima/lima_sched.c
index 9a1e6b9ec..f5063f7fe 100644
--- a/drivers/gpu/drm/lima/lima_sched.c
+++ b/drivers/gpu/drm/lima/lima_sched.c
@@ -4,6 +4,7 @@
 #include <linux/hardirq.h>
 #include <linux/iosys-map.h>
 #include <linux/kthread.h>
+#include <linux/overflow.h>
 #include <linux/slab.h>
 #include <linux/vmalloc.h>
 #include <linux/pm_runtime.h>
@@ -286,7 +287,7 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 	struct lima_dump_chunk *chunk;
 	struct lima_dump_chunk_pid *pid_chunk;
 	struct lima_dump_chunk_buffer *buffer_chunk;
-	u32 size, task_size, mem_size;
+	u32 size, task_size, mem_size, total_size;
 	int i;
 	struct iosys_map map;
 	int ret;
@@ -308,13 +309,18 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 	/* buffer chunks */
 	for (i = 0; i < task->num_bos; i++) {
 		struct lima_bo *bo = task->bos[i];
+		size_t bo_size = bo->heap_size ? bo->heap_size : lima_bo_size(bo);
 
-		size += sizeof(struct lima_dump_chunk);
-		size += bo->heap_size ? bo->heap_size : lima_bo_size(bo);
+		if (check_add_overflow(size, sizeof(struct lima_dump_chunk), &size) ||
+		    check_add_overflow(size, bo_size, &size))
+			goto err_overflow;
 	}
 
-	task_size = size + sizeof(struct lima_dump_task);
-	mem_size = task_size + sizeof(*et);
+	if (check_add_overflow(size, sizeof(struct lima_dump_task), &task_size) ||
+	    check_add_overflow(task_size, sizeof(*et), &mem_size) ||
+	    check_add_overflow(dev->dump.size, task_size, &total_size))
+		goto err_overflow;
+
 	et = kvmalloc(mem_size, GFP_KERNEL);
 	if (!et) {
 		dev_err(dev->dev, "fail to alloc task dump buffer of size %x\n",
@@ -391,11 +397,16 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 	}
 
 	list_add(&et->list, &dev->error_task_list);
-	dev->dump.size += et->size;
+	dev->dump.size = total_size;
 	dev->dump.num_tasks++;
 
 	dev_info(dev->dev, "save error task state success\n");
+	goto out;
 
+err_overflow:
+	dev_err(dev->dev,
+		"fail to save task state from %s pid %d: dump size overflow\n",
+		ctx->pname, ctx->pid);
 out:
 	mutex_unlock(&dev->error_task_list_lock);
 }
-- 
2.56.1

