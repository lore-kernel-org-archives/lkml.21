Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782328;
	b=R6djRdim2KevtCRXDftjwXgyelq31GXiYlmxIP+xQwRp6tMpHH9/5tZssd6OgR7v6GYR
	 yIBZY8/TZg4OtAKVNWMnWeznMictEMBj8gZvwgAfoCFRHLikaydf1A/PdGTbkDI2xHKaY
	 1NFVrpipnxVolN19DBRPZ4AnU06tgNBYdltddZX57+W4Kih8m7F5fK+LiQvfTNEaV9L6C
	 dYBVo4D+OSGoEqkeuViyYU+u7lxHvJ2BBqykE8HoPCxJTN9uajP5ILPNTCPto97JQPn+c
	 EcgfgUGHOVrzQ9jrGGyZXYk7EYLAG+KwO17jTPo6avu9qQziFeRkrD+Trf3pBkeRJTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782328;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wATT8F+uznhrjUCOx/jIAhib5m9brSgu5rGZx+uZzTk=;
	b=cAAm8LZwVtZgBu8xCy8/RG8sEL9VNDXz/Pl537aNw+bMHDCnVSklqnlEMSzUdp4yT5Vy
	 +MQx4WTw6rXBRQIIdRf5b+wQlbdURMCFVsCeozWUuMcrvBLnoMHhm+wpljls50IztUkJn
	 YvC0hJoHZNcK5ryiVdINyiB5lQAdgD523rQkpLwajMV+eHp7p+jqyfKINhlTfa5HzzAda
	 iCojQ3Mf8P6tV/Q8+WxNi/v5gbrHMOvGBnX1iIQCV/8FPFBLqR2TDqNyGca7ExSus08Up
	 /K4cpQ7Z4q1JsgulFirEyyIcPUSMZ7eyrpyEAvKukWZgeK8VtN2xIJ7N8XYoTGMPA8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oD2jHNBU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE81606A31D;
	Wed,  9 Dec 2026 02:12:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oD2jHNBU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3FD71F00A07;
	Wed,  9 Dec 2026 02:12:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796782327;
	bh=wATT8F+uznhrjUCOx/jIAhib5m9brSgu5rGZx+uZzTk=;
	h=From:To:Cc:Subject:Date;
	b=oD2jHNBUXEvrPxbfTeDj4ErFCftRrdiTBkoFXIeBF+qYFQJLg+b+xGUPt/ZAZnTMp
	 +CgprX+MtMVQPBiLFBUo+fCGJr8jWe0YYl45Zv4bsRPo1oAt1f1mQMkmnSqVDYwggm
	 vVQGtEia1ReYzo/PYGbBv2HUEFtfXW4l/F2zWeyo5npVgJSInlBHgplFdys8e/peDb
	 0dw++EET+me1y/kW+AkBd4vHi4q8rfCX8k0x88kgvqSeK3T7E8kGphEE72PK1DPw5Y
	 fC8HAeuJOeESgArS1zE42N0AnY1m3Ik4B+7ZwdlMshVjTQp5oHAShUb/EhzMs45KFu
	 JUzVkNEU4T8QA==
From: Sasha Levin <sashal@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/msm: clean up GPU devfreq when msm_drm_init() fails
Date: Tue,  8 Dec 2026 21:12:04 -0500
Message-ID: <20261209021204.3741704-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

Commit 0d5461dd40f0 ("drm/msm: Attach a driver to the GMU") moved the GPU
devfreq setup from msm_gpu_init() to msm_drm_init() and its teardown from
msm_gpu_cleanup() to msm_drm_uninit(). At that time msm_drm_init() called
msm_drm_uninit() when it failed after binding the components. Commit
cb59a53567c8 ("drm/msm: unwind msm_drm_kms_init() on failure") made
msm_drm_init() unwind its own error paths instead, and they do not undo
msm_devfreq_init().

If msm_drm_init() fails after msm_devfreq_init() has registered a
devfreq device, for example because msm_drm_kms_init() fails,
component_unbind_all() frees the GPU while that devfreq device and its
boost QoS request are still registered. So is the cooling device, if one
was registered. The QoS request is embedded in the struct msm_gpu that
was just freed.

Suspend the GPU and call msm_devfreq_cleanup() before unbinding the
components, as msm_drm_uninit() does. Move that code into a helper that
both paths use.

Fixes: cb59a53567c8 ("drm/msm: unwind msm_drm_kms_init() on failure")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
cb59a53567c8 is only in msm-next so far, so this can be folded into it.
Build tested only (arm64 defconfig); I have no board to make
msm_drm_init() fail on.

 drivers/gpu/drm/msm/msm_drv.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index 42cf102e9fd5b..3da67d974b3ba 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -148,6 +148,20 @@ struct msm_drm_private *msm_drm_get_priv(struct device *dev)
 	return devres_find(dev, msm_drm_priv_release, NULL, NULL);
 }
 
+static void msm_drm_devfreq_cleanup(struct msm_drm_private *priv)
+{
+	struct device *gpu_dev;
+
+	if (!priv->gpu_pdev)
+		return;
+
+	gpu_dev = &priv->gpu_pdev->dev;
+
+	if (pm_runtime_enabled(gpu_dev))
+		WARN_ON_ONCE(adreno_system_suspend(gpu_dev));
+	msm_devfreq_cleanup(dev_to_gpu(gpu_dev));
+}
+
 static int msm_drm_uninit(struct device *dev)
 {
 	struct msm_drm_private *priv = msm_drm_get_priv(dev);
@@ -173,13 +187,7 @@ static int msm_drm_uninit(struct device *dev)
 	if (priv->kms)
 		msm_drm_kms_uninit(dev);
 
-	if (priv->gpu_pdev) {
-		struct device *gpu_dev = &priv->gpu_pdev->dev;
-
-		if (pm_runtime_enabled(gpu_dev))
-			WARN_ON_ONCE(adreno_system_suspend(gpu_dev));
-		msm_devfreq_cleanup(dev_to_gpu(gpu_dev));
-	}
+	msm_drm_devfreq_cleanup(priv);
 
 	component_unbind_all(dev, ddev);
 
@@ -279,6 +287,7 @@ static int msm_drm_init(struct device *dev, const struct drm_driver *drv)
 err_shrinker_cleanup:
 	msm_gem_shrinker_cleanup(ddev);
 err_unbind:
+	msm_drm_devfreq_cleanup(priv);
 	component_unbind_all(dev, ddev);
 err_put_dev:
 	ddev->dev_private = NULL;

base-commit: 5bdd4ddf756506d0837c6db2f46dee625775bf1e
-- 
2.53.0

