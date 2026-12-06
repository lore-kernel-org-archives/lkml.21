Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796526998;
	b=wUuXm6fTiFrsg4QTBWtBfQUYcM3l0G7G9uS0Z+ql3O03M7qZeG46v2AE1EsNeHG+w54P
	 qMchCj7ZC2hK7qjx3Wf2FHhwuOlrxEcSO/As2pm38WI63EGMxxrMv28DVDuwKn7zv2Fs/
	 PaqjlA2l5gVWsxSpOpGoNJMy/nMFA3zbbpn/NHAgKkiEupqrfiBu9vEYzW9Su0NcgEbZ+
	 u4uaUbvjSEoL9zAbmJryE8t0kfYjYDuCgOSSoN9lY4ivT+cbSoKL1hgQzAHRIadbu/GtF
	 pvUYqkYE65IY38quU4CfmCXxva50FNkQYnZZLJm2Ej88Mx6+Mu3rQd1mxPkjYVEvirA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796526998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2Z49ct6mG3zzLrKIrSKl3DSWB2cbtY7iOt7siLiUhuc=;
	b=OzvnLOd1Br3iOEk6fbeX3uTrBPqYaSt+DI0ZfFNjVorYzT2v5FzeeNOdHOkoLZmJbYiJ
	 dGMmQLfRP2FCuHDBsPTruIjb0tFQK8H6+NFGqxAn53NNlow+UG6uWJLiK0MhzvXu9rLok
	 shj7qjg7bGE56LgsQW7p31NriOvoKSKlU3lljTSuIO6MymCLN0A8SSHVJtG2uZqqPEQcK
	 wo/8cLdPzJYXrzHpLOMvtVH6efXGyic+nZfslI9hYSN0OPWwBqtVpI5OOZaMiUZzUDW71
	 v0VsbphgI2sBJzkA0saAtGlYJa5q21galrNtU151dgf+xmKaEP77p0TnnmA7orA5Wbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKf1Af8n;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C6F9606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 03:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C6F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKf1Af8n
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b48847e58bso365930a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 19:16:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796526998; x=1797131798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Z49ct6mG3zzLrKIrSKl3DSWB2cbtY7iOt7siLiUhuc=;
        b=fKf1Af8nJIzyuu5YQz5PqghCd9Wq1VGUNPJ2iZdWq5wuS1JlP318YLY6vwmIdQVlHq
         1WAeKCxlLYxhMAHxTm0LVC57AEIcPRheC+uoxDvG+Rzev2u2xeaZM9/FdfLHaqLG+gU7
         kvJBh4NeoJKzPu+A+YKx9amiWviUH2iUxSlLz6SG8BN32M+cDMjBBdmugXHFupiqlbm5
         NQMCeN8cKfSKrWLQcY3XWQTES2KqHwb2Wnz/ycsk6Np3jrhXf4ZE7g9Pu/itgdgVhoVP
         ZGd7xHzziiyDOJYjIua4T8hbO6mEgBurAcGNHwetMvk53hIOXofF+vxhosqJFTkIkvQq
         OpkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796526998; x=1797131798;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Z49ct6mG3zzLrKIrSKl3DSWB2cbtY7iOt7siLiUhuc=;
        b=SHio5+L/1ixJ7jeLavnNPomuZvw+WnbplvpLiluzRP+5O/DjEW0j9uWXd8ASx6wWU/
         dhNR+1sbHdrVA36cwspicGSHZ/cntfXnXIDkhLxLk8YBHV/CZuFi9MronZ4u6Npywwsf
         a7gUdYHR8Fl2NR0xcg0YPo2eGu4m0dooHvdHY5h+ALFdUTOh/vHRQjUhXI8tvKNyEk3s
         QYATGK6yXOJpC7oPc8D4q7FOatX6BpLRS1jJW2xgY2qiXVzZvAMfT0hZ6uvZkyrY5CHn
         +hnYKlmLwKjouLfCPaTUjhv08pvcmwl9JgYsaP1dTK6Ml2Km5/IQWIMm2FoH5qtI752E
         QndQ==
X-Forwarded-Encrypted: i=1; AL+hErEYUDXw1dfhdvEy2I5TrAzqIXPvF62i+ff9NY2OXVsjnDtff+AZaoemQ7V2+yaKPZ0wHGWZkwP/dOecEUc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEEditHf2JrsiA3rbAM0kkH6THmVLmA1qCDaiOqGlCTviZaBxO
	A+VzcC2ff4TFPFqETa5uQ4DUMCMB0/9fU2JcqghVxuyf84WVGsVMBDjV
X-Gm-Gg: AZFdTZf7wqMAQPFoNWlWUuzE7GcKEShPG5bCx2djsPV0kMUSEm+yrtaGO/vZc3bxAaV
	ojs/wvTCCyUWYmsY/lEfvckS9hXGcpjgLawwMTaIxxddBWMB4ScI6Pp74Rlvz68v24guS2uzYyk
	jDfq5td163oNHp/1vtltmr7wTNQcFLPeey7rgEPDJ86GEqZ1vs/c5PTIDOZ/VqCA6e2Sd6Pdq0z
	hlskVURFYGhVnoiGmiTEzADzrIlReUnqImHaelHReEtSRmU4edL+W68Uj9uw/HnHVlMm4WPCfgF
	hhgJFpUwKNXsZ3Dv6J76lmcL72Co2vDSAkAGUw8Dlzvcz1eGDHnC3je9Td0jSvCuURLBc90P7e5
	sWlMoSeXc+C/oGT3svdAFzC5ChJ1q/NVIqg1nzAJ2mQdWg0gLL4C18ZLTzVy3JOiJ1lSrT7W8xO
	Q1PBxSM3dbaMugMO3+InRTYAJtxvcHnIy4Gq9KfliM8e8ypfMwTPETJlWHir4L8cex3wdyJvKLF
	+WJbQ8UCSVk0FbapGf9DNKmycxD438JiI9R9ZGrJg9mq6AT2+wFNC05ulopi/6V5IG8NAFEBlUP
	FmmhGLOgM3pNUONOpVv2b0ygzQ==
X-Received: by 2002:a17:90b:1cc5:b0:3b0:9e2c:9b55 with SMTP id 98e67ed59e1d1-3b60e055076mr7160397a91.2.1796526997771;
        Sat, 05 Dec 2026 19:16:37 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122ea4d8sm3983913b3a.14.2026.12.05.19.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:16:36 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: jeff.hugo@oss.qualcomm.com,
	carl.vanderlip@oss.qualcomm.com,
	ogabbay@kernel.org
Cc: dri-devel@lists.freedesktop.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Li Sheng <wirsbf@gmail.com>
Subject: [PATCH drm-misc-fixes] accel/qaic: Use dma_buf_{map,unmap}_attachment_unlocked()
Date: Sun,  6 Dec 2026 11:16:32 +0800
Message-ID: <20261206031632.531961-1-wirsbf@gmail.com>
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

qaic_prepare_import_bo() and qaic_unprepare_import_bo() call
dma_buf_map_attachment() and dma_buf_unmap_attachment() without holding
the dma_buf reservation lock. Since commit 47e982d5195d ("dma-buf: Move
dma_buf_map_attachment() to dynamic locking specification"), both helpers
assert dma_resv_assert_held(attach->dmabuf->resv). Calling them unlocked
triggers lockdep warnings and risks racing with dynamic dma-buf exporters
during buffer migration or teardown.

All callers (qaic_attach_slice_bo_ioctl(), qaic_detach_slice_bo_ioctl(),
and release_dbc()) execute in sleepable context without holding spinlocks
or the dma_buf reservation lock. Switch both call sites to
dma_buf_map_attachment_unlocked() and dma_buf_unmap_attachment_unlocked().

Compile-tested only (no QAIC hardware available).

Fixes: ff13be830333 ("accel/qaic: Add datapath")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
Note: commit 77e0b2d2f4f3 in drm-misc-next renamed these helpers to
dma_buf_{map,unmap}_sgt_unlocked(); please adjust accordingly when
merging drm-misc-fixes into drm-misc-next.

 drivers/accel/qaic/qaic_data.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/qaic/qaic_data.c b/drivers/accel/qaic/qaic_data.c
index be3ceb8c5..988b8464e 100644
--- a/drivers/accel/qaic/qaic_data.c
+++ b/drivers/accel/qaic/qaic_data.c
@@ -895,7 +895,7 @@ static int qaic_prepare_import_bo(struct qaic_bo *bo, struct qaic_attach_slice_h
 	struct sg_table *sgt;
 	int ret;
 
-	sgt = dma_buf_map_attachment(obj->import_attach, hdr->dir);
+	sgt = dma_buf_map_attachment_unlocked(obj->import_attach, hdr->dir);
 	if (IS_ERR(sgt)) {
 		ret = PTR_ERR(sgt);
 		return ret;
@@ -936,7 +936,7 @@ static int qaic_prepare_bo(struct qaic_device *qdev, struct qaic_bo *bo,
 
 static void qaic_unprepare_import_bo(struct qaic_bo *bo)
 {
-	dma_buf_unmap_attachment(bo->base.import_attach, bo->sgt, bo->dir);
+	dma_buf_unmap_attachment_unlocked(bo->base.import_attach, bo->sgt, bo->dir);
 	bo->sgt = NULL;
 }
 
-- 
2.56.1

