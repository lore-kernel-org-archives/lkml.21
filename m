Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434293;
	b=bqpBiFfdfJ5FeRWPU4fpxAghuDfWBW9G3Dwhlphw4WJ5ctWQg/yyDCU6XiEXy1z1rNuj
	 TixWjngn6SiU7c3wvSzZN2cRQVytSenPN6Ot3lPwMrhrlg7SAJYtND60sVBofNp5/cShu
	 k6gtAtXTtLQMFflmh+PZlTILjs5QF/lcxNqfUp1SMYXOcwdMsxh00pJDuWfH3RpgOt2g4
	 h93zJb/3aKH1WVC780jO8PwH6vKgLi3OSCr300ywUTscJD0f/y+Xqtu6hyNhlCoVUEDt8
	 LGgQVUEPI3/mLhXE2MbYDqKCJB1uYA+cqrE2nbVrC+vH4o3mvULUiP01YscYC8CHM7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J3RxVLj4QkOpwvNrj+sntnGmOLlSyDZoxHltaUpkWGM=;
	b=e450lWe2O2IEgeBLTvd14J7IUvVpf21UkasbXOdVz1rNcKusqCeCfsAgyJDpoxjDuZSa
	 BxmoNACifKdLyhrYAFYaniUmeY+M//LrfU0+23T+jnL3uJ/UE28w4e0p4vGIzfP6UT6i3
	 0o0CRpbHIUrgYcXjwezPm9KlFFhddRsTjDQP8+10IfbXJcg6MHggi5VQ48JGunPVZZus+
	 L0bNM8ckNh1Fy/t4zrLJ10VYS6IR78GQE82/sxUqtsTVHKMUKjhnAa7Fmpj7DeZYGGPfK
	 S6Nv16yLXM+LX/u7nABuTK+HEj0Sm068B9j0uBbzr05Mm0hFbkrtEvKvtltpuejmBKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0pGndckN;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB20B606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:18:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB20B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0pGndckN
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce23d98e37cso1174099a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:18:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434292; x=1798039092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J3RxVLj4QkOpwvNrj+sntnGmOLlSyDZoxHltaUpkWGM=;
        b=0pGndckNrdR2EEG3vn73I3R16/2CncOzJFTp/iHaw5v64n4LApCjsMxrjq0wQtq4nj
         MuSM2mxd3kzDvAhq1nBSYoWG9PN42PpI43cPrLtKC2XY6eGFqD2AGG3bhBYs62Us+Jev
         hnp8EL7mNUH+ygBGuG2ZtbkSgJ5l9TabzMIrZ47DwzCaFXjKL986r703IhhdnR8waQoW
         1ts8/cFju4bc5Y19AdzU9PkqnaJOLd+uqpGvrPzn0TCWVOzcuE/N7/0wxHcCrVQ92zUc
         VkfKQPzMtMHychuUrQ4RhJ5ceG9zA0bC22k59pSykNZEalBK7Cy7mTcUD/nfAqomcgEI
         B/4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434292; x=1798039092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J3RxVLj4QkOpwvNrj+sntnGmOLlSyDZoxHltaUpkWGM=;
        b=qIwnnAxqbph2yvH+FXle6p9maRYC3alQ/4jHVRHHzOSkJgxo3GsWTw2rMY0A0fSoRS
         YP+OCRjPPHIwWBQc8UqmhYo9hyjG1Z3vvSTEw3vO83X4HiI/FngqbcgKIlyBRfQdDsRj
         FdIWqyfRDEvBllfhffNyId4Nb4HJb4SjjpRvumamBA845nPAHWc/NH6VS9N8ZBfZnuTm
         Pzlk2SBpVJkHj5yqaWDXeC/ZBYBuh//pQBSweVNSKJjYNu5J2ZlWPFie9y2T4ZFLmcBJ
         Ga3PN0QDY+zVKu/PKc/EEwomAP43+XEsgmxGXYnqE/mCtbjT5Z+K81soHeNmzmsprt26
         nXgg==
X-Forwarded-Encrypted: i=1; AL+hErHJOUA7f8Bhl9jbCS2USVFjVaKjvHdreAikN85lZuTvVUh2mQWrLMsusZ6yuGH+dJZd1MeR/2U3b962rS4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaHujHPO+rtIEs4gKqZbb6saS02ueN3IfolMm8RlR6EVRh05SA
	k8dIuJ+oyvOkAVRlwjVPdKuTyflnbHdwHpLr9zdB+OficwDcxXUf2oKk
X-Gm-Gg: AZFdTZfYBX9R5e7mCV2qfkungkmEi98hhPaBEeiwEQ+PWXs953IbtrRhdgcr8ZdB0dL
	g10eClKMceyEPBYtjHGV+TC8u7QNcedEg9g0D97AGNX8hQfZbCJxyLOlAca6mT7o8wI4RL1QpI4
	BYuVCt01eycuK3fIb9fFTy+o1XoIaMzNHTjFfLx0Qw+zzzWqVuPK2O1YY54mr27DafbbyPkiQ/z
	TSoR+06l/RoHdQX8qV+HNaaYHCk9EVo9adn0D01ci6exGgXI5CkCNnBJiQ/Xd8OrzTlgZrSVfAa
	kxSLTpMzy5rVM3C1nBjmlYXJuapkGuxYvoM/wKyFkXoUdpYvUriD86Lhohmlh6bMPgdoPv39fZi
	VHwkI7AianNMQt8Vh67sYXCZMMGjZrgGQye9SRqCrTw6WmW+/0CzK0ie+CAgTmwEaWJquA82p47
	lKtHWnsD+WWiQt8wq8t46agpRGrCL/v9/hGt8B6ucxkPKKEi9a4LDrpw+VDrHvOkaRfK7IB1tst
	lnW6mBMy10IGgy7hV+uyzkfrHnzsYsa1EiHuwa9FkscMYUmsIv83xSWgM+X94BB3/HhJ38ZGIqU
	V3oDYEkjKNDOMq4bllG/0glKv8tSaoBFx4/QPLcQT9/RkQ/7tWWQ9/9rqksuTGvqgbiRLwME0rI
	L2hTtPi+u0kHg5+l5WR8ZwYsiAMzk0jmKiqs=
X-Received: by 2002:a05:6a20:a10c:b0:425:32e2:3572 with SMTP id adf61e73a8af0-4282fb04ac3mr3403969637.21.1797434291971;
        Wed, 16 Dec 2026 07:18:11 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d66eabsm1609663a12.15.2026.12.16.07.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:18:11 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	David Airlie <airlied@gmail.com>,
	Felix Kuehling <Felix.Kuehling@amd.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] drm/amdgpu: remove unused doorbell_ida
Date: Thu, 17 Dec 2026 00:17:57 +0900
Message-ID: <20261216151801.418652-2-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216151801.418652-1-ekffu200098@gmail.com>
References: <20261216151801.418652-1-ekffu200098@gmail.com>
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

Since commit 664c3b03f9ca ("drm/amdgpu: cleanup MES process level
doorbells") and commit 2105a15a2046 ("drm/amdgpu: use doorbell mgr for kfd
process doorbells"), doorbell_ida and max_doorbell_slices in struct
amdgpu_mes and struct kfd_dev are unused.

So remove them.

No functional change.

Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c | 3 ---
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h | 3 ---
 drivers/gpu/drm/amd/amdkfd/kfd_device.c | 2 --
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h   | 3 ---
 4 files changed, 11 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
index 9ff3c1dd4842..f9379029d9a1 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
@@ -144,7 +144,6 @@ int amdgpu_mes_init(struct amdgpu_device *adev)
 
 	adev->mes.adev = adev;
 
-	ida_init(&adev->mes.doorbell_ida);
 	spin_lock_init(&adev->mes.queue_id_lock);
 	mutex_init(&adev->mes.mutex_hidden);
 	mutex_init(&adev->mes.dbgext_lock);
@@ -302,7 +301,6 @@ int amdgpu_mes_init(struct amdgpu_device *adev)
 				      &adev->mes.hung_queue_db_array_gpu_addr,
 				      &adev->mes.hung_queue_db_array_cpu_addr);
 
-	ida_destroy(&adev->mes.doorbell_ida);
 	mutex_destroy(&adev->mes.mutex_hidden);
 	return r;
 }
@@ -338,7 +336,6 @@ void amdgpu_mes_fini(struct amdgpu_device *adev)
 	if (adev->mes.use_rs64mem)
 		amdgpu_mes_rs64mem_fini(&adev->mes);
 
-	ida_destroy(&adev->mes.doorbell_ida);
 	mutex_destroy(&adev->mes.mutex_hidden);
 	mutex_destroy(&adev->mes.dbgext_lock);
 	mutex_destroy(&adev->mes.dbgext_drain_lock);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
index b29633ede051..d87315f6a153 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
@@ -79,8 +79,6 @@ struct amdgpu_mes {
 
 	struct mutex                    mutex_hidden;
 
-	struct ida                      doorbell_ida;
-
 	spinlock_t                      queue_id_lock;
 
 	uint32_t			sched_version;
@@ -89,7 +87,6 @@ struct amdgpu_mes {
 	bool                            enable_legacy_queue_map;
 
 	uint32_t                        total_max_queue;
-	uint32_t                        max_doorbell_slices;
 
 	/* GFX11 usermode queue oversubscription notify timer */
 	atomic_t                        userq_hw_queue_count;
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
index 2200f5c7c38d..b418c2f3c65c 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
@@ -515,7 +515,6 @@ struct kfd_dev *kgd2kfd_probe(struct amdgpu_device *adev, bool vf)
 
 	mutex_init(&kfd->doorbell_mutex);
 
-	ida_init(&kfd->doorbell_ida);
 	atomic_set(&kfd->kfd_processes_count, 0);
 
 	return kfd;
@@ -1008,7 +1007,6 @@ void kgd2kfd_device_fini(struct kfd_dev *kfd)
 		kfd_cleanup_nodes(kfd, kfd->num_nodes);
 		/* Cleanup common/shared resources */
 		kfd_doorbell_fini(kfd);
-		ida_destroy(&kfd->doorbell_ida);
 		kfd_gtt_sa_fini(kfd);
 		amdgpu_amdkfd_free_kernel_mem(kfd->adev, &kfd->gtt_mem);
 		mutex_destroy(&kfd->profiler_lock);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 4950a8b9d162..59a67a35870f 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -371,9 +371,6 @@ struct kfd_dev {
 	/* Compute Profile ref. count */
 	atomic_t compute_profile;
 
-	struct ida doorbell_ida;
-	unsigned int max_doorbell_slices;
-
 	int noretry;
 
 	struct kfd_node *nodes[MAX_KFD_NODES];
-- 
2.53.0

