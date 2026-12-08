Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796743911;
	b=0UpeWYym4Pr/X4FvSQdea+qF15q/fuVW6QINZD9GHHuQuaDdZu/KqIMPbOU/6tR8AZC+
	 6hunY8CudGOdzl+vdoRxXpKtRm6tbCgV7nZzpDYagJMZ+yQRXltMDQ91j8MsBOqdakmph
	 ts+Zl5kO2BH9cBjucI5i8vnRubmd3fBHRcvuwW7VbmZo/vCaAeTPRW9U5ncANXnyZbbxL
	 xKBg2SaEc9cjWzJHxA341PF/p4/+v7vpzPumf2OoIYUvWyD+8UuyFQ2btgP7LMPzon/zV
	 grSzl1oP3uneC8StG0cFv5wVy/bY9PEvm7WVmAt8ww7wSqIAw9EcNIx1Ef4xExb1qjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743911;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fpCRdzNFKLDHSHu/v1VZ+3QMJMcrceDXteCVvWQx+BI=;
	b=geP58YrCvLUQZVNgazIZ6FlYdCsA3VlZiShNY4+Sbw2vHqCDcIrljWRRqar1WZAoJ+1h
	 Jyo4B6J7pYriD8jQlibjau+WhHRlKhLRUEGh/ddgAo2Gy0hfOI2gRop6jzjhaXX5MRHzn
	 UUmnRhFO+H2PReHp8JFutprurRHQWJAYGL3OxkYxRD15rAnewy0+836XaQH7rULGnB21+
	 UdQBobJz0bQr5s8CZIRj+V6tapRT6Wp1WpmPoQJV3SnVhXEteD0HmW6uSKIgzY+cYT+qz
	 iqfwogcM9sAitF9fjcmnhP2oyL5MfHdHTKTuCA2DDquTuoMndESAJ5a6Bh3XJe9DU4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OX2nBxk1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E23606A32D;
	Tue,  8 Dec 2026 15:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OX2nBxk1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796743911;
	b=o8b7yEh730rW+RWrX9NA3P6vpJMqUVt5m2NhEokj1mPvzLiFb/UjUukxCVvpqWeJQ38Y
	 jhU4+Tc9OK7E7cNWmeG3gcFcd1K5/Y3XJV6u1WOQa54ioIxcfBxqF0R8bOo9aYVozGZK0
	 SmpOG1UGcldH/rfPp2Y0MgK66H6MJcNUS3/R8N/ElXV3MHh/ds4/9Qsj898DFzm3UwQ1K
	 lFhi0NDyiQ03/eHxVpvpm4AQm8L4ZMvubILAEkCf7R5Z+yuhNN/qQ5PNQfZk1Jir3U/hL
	 +uZ06nX2Lozi/J7/Om0Mqjn72wgjPop37uVqKUO7SgRkHDSprVuhdtFUKPhRw6T1ScQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796743911;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fpCRdzNFKLDHSHu/v1VZ+3QMJMcrceDXteCVvWQx+BI=;
	b=llqjgv+zQ/jxCdp/2sB1q4Cjjc/tU32y6AMg/WftnXBv9Iqti9WgnX2RCBabpz9MbSFH
	 y+Y09sptKYKQiIX3wNz0q1tqmOsd4BpYrlvdibPcNs1hrwM19uXBkujAVD7bfeZFUbBRV
	 8jR4LUChob5YSvsqjY0yZcS2/G4FvMB+oPbP/frwNjnfTGSmRsdo3NalzI9dxHYlACM3H
	 V+XfMwvY3jpH1n3G8coMCUt2lk4IeqQf9ZrjjVRQ98mduwauUcuOv0BA/N8o3/9qJqWfZ
	 Kub83ywJm5lc4Tiwg6KFJnPtGnpcdkp0/cq+vazN9z5fSHLGc/EbHw2vBmeQ1my8McA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0B24B1F00936;
	Tue,  8 Dec 2026 15:31:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743911;
	bh=fpCRdzNFKLDHSHu/v1VZ+3QMJMcrceDXteCVvWQx+BI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=OX2nBxk1Ej+h8oyHjvByPn/5dlLYQtOx01ovrWdq8zXAA2pPLBVlLxgbap9TFVQjt
	 DOt6iKphSyV7I5k7dR5Gj4fezfga7qJkA2WYuQbwTwYftX5fwVLRrcND+uYKKWK2SY
	 Zx+8pFKkPdgC2XtvymE98tWcsuyEAkAlgQFZNYDglvb107ftjuGBFsR9Q00g8bc+F4
	 WWzkgAeY+fWZ/yfzD+g1Z6O9ZnY9RPpFWlx4FO+f7LD5fTmLJsEZfJiToyTLJHm72I
	 CXCrFhOz8bG4p9OOF7oWxHsLH8wh3y6m4ijOGr8qdvBODu8qYK1Mk3DRX7vQsq2zWn
	 1VtnkrsNmIOAQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 900D1513A0;
	Tue,  8 Dec 2026 15:31:50 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 16:31:50 +0100
Subject: [PATCH] drm/msm: propagate deferred probe from GPU regulator
 lookups
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-msm-gpu-defer-v1-1-682b8e922b1a@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwML3dziXN30glLdlNS01CJdSyMzCwvTtBRjEwNzJaCegqLUtMwKsHn
 RsRB+cWlSVmpyCcgQpdpaACnEun9xAAAA
X-Change-ID: 20261208-msm-gpu-defer-926885fd3407
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796743909; l=2147;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=7jdX34RCb6r+V1dyjN+1NmQa0UmrG0XNL/mmCvyknac=;
 b=oNWnaEqs6Ek2ODN4Nycu+bASR0bVj/2N5aet3rieR8gBmNEiGqS46tlM9VR3gkzhp19g7IDuj
 k8K9Y2WCRi2CmeKxXLaYW73pcLUeTThSsIJzKsYCV8tQrnfjvN6XdBQ
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

msm_gpu_init() treats every regulator lookup failure as "supply not
described" and clears the pointer. This also hides -EPROBE_DEFER, so a
GPU whose regulator provider has not probed yet never retries and runs
without its supplies.

Look the regulators up with devm_regulator_get_optional(), which returns
-ENODEV when the supply is genuinely absent, and only clear the pointer
for that case; propagate any other error. Both supplies are optional in
the binding. This also avoids the dummy regulator that
devm_regulator_get() installs for a missing supply.

On motorola-montana (MSM8937, Adreno 505) neither vdd nor vddcx is
described in the GPU node: the GPU now probes without dummy regulator
warnings, and devfreq still scales between 192 MHz and 450 MHz.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 drivers/gpu/drm/msm/msm_gpu.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gpu.c b/drivers/gpu/drm/msm/msm_gpu.c
index 831911904..a8b80c6e7 100644
--- a/drivers/gpu/drm/msm/msm_gpu.c
+++ b/drivers/gpu/drm/msm/msm_gpu.c
@@ -956,15 +956,23 @@ int msm_gpu_init(struct drm_device *drm, struct platform_device *pdev,
 		gpu->ebi1_clk = NULL;
 
 	/* Acquire regulators: */
-	gpu->gpu_reg = devm_regulator_get(&pdev->dev, "vdd");
+	gpu->gpu_reg = devm_regulator_get_optional(&pdev->dev, "vdd");
 	DBG("gpu_reg: %p", gpu->gpu_reg);
-	if (IS_ERR(gpu->gpu_reg))
+	if (IS_ERR(gpu->gpu_reg)) {
+		ret = PTR_ERR(gpu->gpu_reg);
 		gpu->gpu_reg = NULL;
+		if (ret != -ENODEV)
+			goto fail;
+	}
 
-	gpu->gpu_cx = devm_regulator_get(&pdev->dev, "vddcx");
+	gpu->gpu_cx = devm_regulator_get_optional(&pdev->dev, "vddcx");
 	DBG("gpu_cx: %p", gpu->gpu_cx);
-	if (IS_ERR(gpu->gpu_cx))
+	if (IS_ERR(gpu->gpu_cx)) {
+		ret = PTR_ERR(gpu->gpu_cx);
 		gpu->gpu_cx = NULL;
+		if (ret != -ENODEV)
+			goto fail;
+	}
 
 	platform_set_drvdata(pdev, &gpu->adreno_smmu);
 

---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261208-msm-gpu-defer-926885fd3407

Best regards,
--  
Devon Openheim <devopenm@proton.me>


