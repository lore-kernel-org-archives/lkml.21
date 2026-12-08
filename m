Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723805;
	b=EI9ZjlQ3JpKjq5AcsA6kRQWkp5bSwKEYKbss2ThESKwtlxYxUfke4uL314BLlZfP6UUY
	 yElksPWbVxuvUIJBwtZKbggEhGWWr0tYlAjvOqVU67w7z75o4/+mcomEGLHyp1H63V54h
	 wYqBskArCG8eezmtngo93DUf5ZJFqAZ7GgOnIfj+aOxwKTsJ8p4scp2xqTry8IHWY9q/3
	 jkXeNLcVml/ijiemusM+RjcZFUCg5zp1G2ZDcB+Qts83H4+Q+Tw/tmeq4tWdppeRfbmyj
	 097SLrLDAytHnsWbXLEFFM8qzV8xs/z6VRDBIQdYnmcdIIQpox5lsL6dACrdru/5aFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JQRoIxM2MTT0BEHoxkwRvbz8wNqVnafacYgQdDKxJo4=;
	b=DfUu9eIkAGCQAG++gA2Q3BXAWVUfDmrasDztKpjwfiridCzCNzjp2t+wffHXplrCUnx8
	 c3LdVo2KbiMIwBFzpk84pZoJ+TVUGoCK9MbZqgqX8TV/duCADrjz51rKKF3o30i6LW0m9
	 F3RJOzeXbyrWCXWLV/w/sT8IyHELWgNkvZYRM1GawWLgc7/UsNpILFo1QbyFp2TpgTZpS
	 Uj0CmxTnfsVMaIxaijlddG7Xzck1QJbhphzZuSTMCz/v9TGIviCOdySQVW+igQbahhnoS
	 g4+qqJDm3m8BcnbdEKTiHkamBDA/edbrVBadFSF+JvwIs0QbiGlu92d6423fgTTx2yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W9V3UFt9;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AEF2606A684
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:56:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AEF2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W9V3UFt9
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2ed3df47bc7so13832895ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:56:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723805; x=1797328605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JQRoIxM2MTT0BEHoxkwRvbz8wNqVnafacYgQdDKxJo4=;
        b=W9V3UFt9yavWJS8cvS7zW8saDPMGv5Ih01LvDGH7BsuFluqyAmBuMutcA7ntxkQ0Rj
         fYihve9M32SY+IqHM+fJChhn14uwB0kdVPdV1J4S4fIZZwwbsA4p89o+YQHm8+5e5vbk
         8TJ8MsBPu4xdLEIga1mIsEwcDvwXV0e0UBHx98rULJfm9JT5W64GuVw/3/MIaF1qPpYk
         Sc29Z32w89Q3o7BjmM9aZ4jyVa5RNfkGQj1KS2WyaXIMd2/YlzfFWLwxIr8qCYdJkEJ2
         g6DVTScnlr58rjB8EmUmFqclOjzcQLFTOE8B14LqhQkrjURByzW0NioZE/ZlHD2Bo+L4
         +nDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723805; x=1797328605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JQRoIxM2MTT0BEHoxkwRvbz8wNqVnafacYgQdDKxJo4=;
        b=Z5E8psuOxNOUjJKTcQ5E9pa2WZsb6t7HcVrrnuNwiZoz4XUPP0/LqXbtfvuD+oMACr
         S66xf6gNixcCK/SfQ0LDknLVBzovUmUF77H3DUieqDZarfxTStOIEIBXhZFGj+QEsnIF
         2vGLuuaofBaaxPhuWOaru5kHNKl0OszFAQtwcfBBoobTFLN3vgt3Xq5BwMi5Vx/PYyhJ
         pHf8xSnhnbvigSmGdXtoZTcQggk3PUN8WGIX1Exv8QndSGMfJ519U6uMUFvVmqnwReN3
         42AnCcbp0d7PT6H8AbHuZzs2LXvno0BQM4J+6g8Yu+j9Cpd80MCKhgvF6j+la/bGTjCW
         qe4A==
X-Forwarded-Encrypted: i=1; AL+hErGsiYO6S6ZH5tj9ZbbLKmiCKPZN28pDyPc14baHK8J4H5DkTVyLTRzeC7wT+6UwIc+HValqqOWXtWaTNto=@vger.kernel.org
X-Gm-Message-State: AB4q+uENf1d1O1uqE/sY+hPTXojg4V0Md6CiBQY0zTp2PqGRtQhmIGZK
	MF9LfmBXIonC8IPhV4sj4GM3GiaM4yNkAp0Emc7zqUaaI/LcomNZ5N2G
X-Gm-Gg: AZFdTZeo1LQxEVJmlf80bRFsMJ6AYLmIImqy0Y4bhp/Kog3DntTfUDeXWKRLen7bysX
	zLudEn8eSOMHV6QfWhg4HUOAWjdA2CUNE3eZkaoPEJGkTjwhKL39I3mocEDSxO8J6Kf7mlZvDTw
	anQtdLtfrnltycvCzCufaydvUAlWGaKt9wYi3cZyHElkkGJb4nWwM5XceD3yiwRsOxVEbcObmaa
	GNu45fD5ZOCjsdFpjRmA/vIEWdfkUocrq5BLRR7vbVc+N+s6xYcDKLPG39dMnV9kb5L81j+TMRW
	9WMyGWAI4AK3mI91UEGUsAqOBHKXIpRhcFTYwcfcYF0IpqjO/scOxdZseSUtQUrDXCoznrOXq9y
	v/BluY/QgAIK64BwoLH7RpmgHxkxEpEuV/NxR/aVubAjZKJ2E+Ndx3Wuu0KZK2PHI+YRmouxTWi
	i8DXT26xesrelSXtmQNUJy27mgDYf5eBBrho2gGbYx6gmKNpbf7sG22lGfoBaoWihmFaTod3BCN
	GEHnVLV9t6CrPYZMWhzTzszKnhOuRTbqghZ7cjVPQO7rbTEVQgsbFpcD6t0VMfwhQRKllYvaJe9
	EkaqzWkVI8OiWPFjkI3faqMK7g==
X-Received: by 2002:a17:902:e751:b0:2ef:da10:beaa with SMTP id d9443c01a7336-2f1e81bfa93mr188537075ad.1.1796723804857;
        Tue, 08 Dec 2026 01:56:44 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793fe6dsm66356265ad.44.2026.12.08.01.56.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:56:44 -0800 (PST)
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
Subject: [PATCH v2 2/2] drm/lima: fix integer overflow in error task dump
Date: Tue,  8 Dec 2026 17:56:33 +0800
Message-ID: <20261208095633.2973963-3-wirsbf@gmail.com>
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

lima_sched_build_error_task_list() accumulates the error dump buffer size
(size, task_size, and mem_size) using u32 arithmetic. With a large total
BO size and chunk header overhead in submit->bos[], the u32 accumulation
can wrap around before kvmalloc(), resulting in an undersized allocation
and a heap buffer overflow during the subsequent memcpy() calls.

Similarly, dev->dump.size += et->size can wrap around u32 when multiple
large error tasks are saved.

Check all u32 size additions with check_add_overflow(), skip saving the
error task if any addition overflows, and pass __GFP_NOWARN to kvmalloc()
so >INT_MAX dump sizes fail cleanly without triggering a warning.

Fixes: b78edd46f6a9 ("drm/lima: save task info dump when task fail")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 drivers/gpu/drm/lima/lima_sched.c | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/lima/lima_sched.c b/drivers/gpu/drm/lima/lima_sched.c
index 17c39ff7c..03ab6060c 100644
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
@@ -281,7 +282,7 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 	struct lima_dump_chunk *chunk;
 	struct lima_dump_chunk_pid *pid_chunk;
 	struct lima_dump_chunk_buffer *buffer_chunk;
-	u32 size, task_size, mem_size;
+	u32 size, task_size, mem_size, total_size;
 	int i;
 	struct iosys_map map;
 	int ret;
@@ -304,14 +305,19 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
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
-	et = kvmalloc(mem_size, GFP_KERNEL);
+	if (check_add_overflow(size, sizeof(struct lima_dump_task), &task_size) ||
+	    check_add_overflow(task_size, sizeof(*et), &mem_size) ||
+	    check_add_overflow(dev->dump.size, task_size, &total_size))
+		goto err_overflow;
+
+	et = kvmalloc(mem_size, GFP_KERNEL | __GFP_NOWARN);
 	if (!et) {
 		dev_err(dev->dev, "fail to alloc task dump buffer of size %x\n",
 			mem_size);
@@ -387,11 +393,16 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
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
+		task->pname, task->pid);
 out:
 	mutex_unlock(&dev->error_task_list_lock);
 }
-- 
2.56.1

