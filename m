Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764895;
	b=lHzG7TgTWMwnnNJw9rJyyTSf27AZBjq17SgTmBGyVXYv9eN8PD58w0xdylzkkCrSdb3G
	 1//BvxuU1zRtIasYowV/3QS8klMPFGncC/vtMNkBCBKkyK/V23IfsIqpS95XzUlfUurUj
	 f1Ifbju79qn7Jr7Lh89uyG/vgc+8rSoPg8vxs9yZ8DJHcr8QsQnbej1NeYNgNjCKqtGmB
	 g2QINcmmV5xh++FFfAnKQrkWBGYG2WUrz2BmEAZl23Sbtse+Uvq8QyqUrvpLUJhDTHaf2
	 RGH8LjLuFf2vZG8jkSOk52MI8JWkOrcyvbVHrAvmZal25ewc2t7CdquQ1+Zv9+ZC8Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7icNefcRjM+HvBAPBFwgglvvx4WG3/d10TibGWVkD+4=;
	b=mHTdEQhLfIgdyq6rG+uUd2MG08XmE98CrO9v7vgiSzXYMUtPO0CMaj+pOm2YF36OMf5p
	 RMzrKe4Uh1RLSIClMNCeQRMhNFfAj/4KBJwOZ9OyvXtJOrm4O+E2KDIDSQea6Y4zig5fW
	 HfUCIvqx9xH1cLi8tHD1PEdhBUQs7wFvSwFUb1d7p7zy1SrhTjgg4KIoaKhqqqfJD2d7L
	 sCTM3Euijnm/TWeZmt2E1SPYHd7j8w5t0AGkdvmyI0ACKWpX+JmwZvyhUuU6SoeYq3qvU
	 rbsU8jW9AQXQtiIL+NrNxkObiL2Sm6OqOaTilQTfZh6whJpAK3SMkFiFq+tc09ckYNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OS/7glpL";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 504BE606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 11:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 504BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OS/7glpL
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b9ad194012so497029a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 03:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797764894; x=1798369694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7icNefcRjM+HvBAPBFwgglvvx4WG3/d10TibGWVkD+4=;
        b=OS/7glpLGNKhmsONsG5jNsgo9xH2u0sfgEBzmZczEBOSxBTDFG/b9ZJ1K0shOuB1XY
         5gvB6GUwOfvU4IKr+Q4C8OaUZY6m74Voqs7c5sFt/aNVWi1yHDDa/4B2nkFBHso4Plds
         ORwcX7ZCo/E2gSkw5Dg5FY2lxPmUOJhzp6ZWv8bffF6f1m6DF7HWZldfkkXCGMNd+Ptu
         B/pSQg+eUJ5TPDyF9dZNrPghpMRwXInP/inr5SlDfgk6VOoBf8vokpR6Mitoni5LdHGS
         bCsPfN5zpwzIhGJh51BPL0QpFMbh9XeZxWcF3yh52AqO8bXUj1G4qcKDZiOIHw01gDz2
         sa+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797764894; x=1798369694;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7icNefcRjM+HvBAPBFwgglvvx4WG3/d10TibGWVkD+4=;
        b=twcOevtj1LezVFNTlxWZXM6ZjUmCybp4WwZQ8My9pKnV4+zV5PO20+HOjgdgP0eSkR
         NkTDeLDnVs3rCZvxzqI7pCt+tcUZEk5NrWoRtbyEPFNYDOlz6diBpxubZGkSkt4SNUeL
         GOBbSJL+OVMTa/Y1rOJ8bkQ3ZRJ84JvWa2gRK82OJUzdTdXFwOYy8aZ4rQVQ3/520626
         oxfPeLwbXeyi4+1C2WW6P/pEcCi+2vU3g45wf2MWxZhbCw/0mjZBFEmSoy8sbsAu9D9C
         w/7BdPYV0roiN2CCpPqTEHrTROJHw3HPqpnjzpcnhMZnBzlQXdJ/reFacHsWpDUYWQel
         hlOA==
X-Forwarded-Encrypted: i=1; AL+hErFHDnjTNaIBNTl2viRpovZyCeLNUHMiyPm8jOZHzaEihV990HKdcPPGXqiqoufaVRa0itllcTn5ifYM2TM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFu7+MuuuqzsReeqdzladDPIZn7O8m20jdw32ZVgpk5PXhIDZaf
	B0xwbVN6xiCKgHEaUHnztn14kqha3rth0Qtd6AUGJlz8gCM0F86Y1gev
X-Gm-Gg: AZFdTZeiRJtmHSLTWYdMjos652E60CePT5Tf6Pd8ny2ibueVSbguvGiJdYK/9c88HAM
	UWOEZcApIIFi1NVrI2iVlEvdPvqHFQkNQ4h2hq2reSJsnCdW2S8q/2bFWr4G/CfCHb6D+t8VUJG
	cqFdMZuzrA6oFIoGnFkclVjmwqMMkgYSXRlLh3ofvSPHyvXtNaiD48aicV7mT9TPAiiPtzVmvdW
	pwTImnrTFLxgDz7xKexUNsqgYhiBdLnWwWz7mm6RFCLS21/KSJ/64KN1FsIFREoxzAklcEkM4gu
	uSSYmbh1Nahkp/zeyyZtolVqKWquk5dFjYnG2f5CvnqY/jB3vXtnD1gM34Psr54eBOZ6Z0fJqtt
	PRUOVC7YfZqVQllRemZox+9tD84g8DQLgkelT3FjYp4gqOVPu0Yrx35iJq1720ZteuKoyTysiuo
	vdTln/Dn5vUscRPY2CLL6aNYXOmX5bwuMRqGB2sruTZekAWavd3orLT2k8xv71tNWim+2Z/gbge
	1jWwAj5LYR05RBCuNHvs0UKGN3kC4QaiwQsIHfBpum39KXtm679yrOszifTIqUYNxbd9qro+WeA
	s6bQgBkwx58imraMMLzfEr1R2IbWZHSlgTbcVmoNla4gOWbuunrZVKFf7Gjsfw==
X-Received: by 2002:a17:90b:2804:b0:3b9:ba79:fcd0 with SMTP id 98e67ed59e1d1-3b9ba7a017dmr2329503a91.15.1797764893615;
        Sun, 20 Dec 2026 03:08:13 -0800 (PST)
Received: from localhost ([47.82.67.168])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm6482141a91.6.2026.12.20.03.08.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 03:08:13 -0800 (PST)
From: Guangshuo Li <lgs201920130244@gmail.com>
To: nicolas.dufresne@collabora.com,
	tiffany.lin@mediatek.com,
	andrew-ct.chen@mediatek.com,
	yunfei.dong@mediatek.com,
	mchehab@kernel.org
Cc: hverkuil+cisco@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-media@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v2] media: mediatek: vcodec: fix decoder child device leaks
Date: Sun, 20 Dec 2026 19:08:04 +0800
Message-ID: <20261220110804.47045-1-lgs201920130244@gmail.com>
X-Mailer: git-send-email 2.43.0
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

mtk_vcodec_probe() populates decoder hardware child platform devices via
of_platform_populate() when dev->vdec_pdata->is_subdev_supported is set,
but neither the probe error path (err_reg_cont) nor
mtk_vcodec_dec_remove() calls of_platform_depopulate().

If a later probe step such as video_register_device() or media
controller registration fails, or when the parent decoder driver is
removed, the child platform devices remain registered with
subdev_dev->main_dev pointing to the torn-down parent state.

Call of_platform_depopulate() in err_reg_cont after destroying
decode_workqueue, and in mtk_vcodec_dec_remove() after destroying the
workqueues and unregistering the media and V4L2 devices so no queued
decode work or open file handle can access the child subdevices during
teardown.

Fixes: c05bada35f01 ("media: mtk-vcodec: Add to support multi hardware decode")
Cc: stable@vger.kernel.org
Signed-off-by: Guangshuo Li <lgs201920130244@gmail.com>
---
Changes in v2:
  - Rebase onto mainline after commit ceb6e96122e1 ("media: mediatek:
    vcodec: destroy core workqueue on remove").
  - Keep destroy_workqueue() first in mtk_vcodec_dec_remove() (and
    before of_platform_depopulate() in err_reg_cont) as requested by
    Nicolas Dufresne, depopulating the child subdevices after V4L2
    unregistration.
  - Compile-tested with W=1 (CONFIG_VIDEO_MEDIATEK_VCODEC=m); not tested
    on MediaTek hardware.
  - Link to v1: https://lore.kernel.org/linux-media/20260921090808.336112-1-lgs201920130244@gmail.com/

 .../platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c   | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
index 426d060d937c..9ba38ef3982f 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
@@ -520,6 +520,8 @@ static int mtk_vcodec_probe(struct platform_device *pdev)
 	if (dev->vdec_pdata->uses_stateless_api)
 		media_device_cleanup(&dev->mdev_dec);
 	destroy_workqueue(dev->decode_workqueue);
+	if (dev->vdec_pdata->is_subdev_supported)
+		of_platform_depopulate(&pdev->dev);
 err_event_workq:
 	v4l2_m2m_release(dev->m2m_dev_dec);
 err_dec_alloc:
@@ -587,7 +589,9 @@ static void mtk_vcodec_dec_remove(struct platform_device *pdev)
 
 	mtk_vcodec_dbgfs_deinit(&dev->dbgfs);
 	v4l2_device_unregister(&dev->v4l2_dev);
-	if (!dev->vdec_pdata->is_subdev_supported)
+	if (dev->vdec_pdata->is_subdev_supported)
+		of_platform_depopulate(&pdev->dev);
+	else
 		pm_runtime_disable(dev->pm.dev);
 	mtk_vcodec_fw_release(dev->fw_handler);
 }

base-commit: d89e1d186ec9271bf78e62771779e9fc03bf0fc3
-- 
2.43.0

