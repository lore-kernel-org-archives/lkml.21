Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796236472;
	b=D6Mr4BZwt6j4flsoqFUc82dk772UKI/kTbkcmeHndVmtq/LabBGkblgpkJqwysdV5Fhp
	 mmX7YP5ugT/B59VV0daRpyX2GoV5xnEEZOh9m72u4vBWbr15bskoc4R/VuLzqPCxyTxvu
	 Lx3BXUs0Z8gjbU9v1hJ45Bcjt4Wub33dETfFHBYgtBHY64HuKFmvR/RKeot+V1G+uLlw8
	 V3z1b41FwykYhGPhDwHHzp8kfH/lmsk4jJj8u24gAYb4UpZkNsQiT0yH3vjs+CcORCNoW
	 nd/Zu6eU+6+jVHBelZ45NqFm96ZB2Htsw7EOqY4vt1Nef7OZWX+e4NgZgMeRNDONwhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236472;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pRS/4xMiOFfI9mPd5NRw99o5Qg2W9qImzVn2bHZMuC0=;
	b=pIpPpkRewiR6yBVCfTOFQOsb9qp9ZkpvdCUSwmMcjPI7xIBHVZsAjSR+hzLngYAjpEPD
	 eYw4j+2S3y06vCsi1XgKHMaPwozIS5FnXVXK63qzvX/9GehhUM4ih90lNHfw4vrpoPdMh
	 5U6UVPtbUkQEMjnkMg+/XRb7G0OdPgiCPXYX/159LCB85Yjw6vTbxvI1bNdDt+a5XTssL
	 muT71ILGABhX6QDKA/FZekV2IvGztyJ/wuxM5Wvfzi7IdWD8CZZTr0Z2CSLVW/XEFCRsx
	 tGT7Mr9LwryIva7Uc64AViC6zo/J+HLkt+bqyTW28VzrZn9BfjUkwiLzpHzFvW5pB0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WsjlDI34;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W055qSfu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED13606A689
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ED13606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WsjlDI34;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W055qSfu
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I62EH2206870
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 18:34:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=pRS/4xMiOFfI9mPd5NRw99o5Qg2W9qImzVn
	2bHZMuC0=; b=WsjlDI34Z8rcEYBZiq5x2VGmmqfhQLThk95lgciexi9ZJqe7zVL
	lc1PMt+6+61LJK2IZU78E5qbfCDXFbS4mG6kyMcnvxCr4h9l6F8G/zBYgAfJx1kX
	utIMMDhQbXQpivJyOvsLo2UtAf28CxKH9kuSmh1yzdb52kC+rNwUZFdlNAegIsiG
	RExZnDbGDOHZSLf84xzSRNnFXIGcJE3uEUBVNK9tWPakTUcYBzqwt7z43YaFOBJ2
	0ZYBdn2d5XzdU+lHvPCeeScKqPXTVnUZSdm1NIo0q9b0Xba50Pnl/WB6DDYFIs2z
	oyG65hCy3qGSaSywfN5Ve+ZtudRc9Kk9x/g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4janr70tdk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 18:34:25 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f052777c7cso140010865ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796236464; x=1796841264; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pRS/4xMiOFfI9mPd5NRw99o5Qg2W9qImzVn2bHZMuC0=;
        b=W055qSfuNvBN/9Vy1X72xt82SgZxFzZ6m0rNcjAxm40YNRjzeBEI8mEFuS8gbJpM/0
         Q34Emfj+ukjyDTOtzlbCjIViDFOSY3e/KJ4xVJf2OOU96DyuRHJ2hwGf7r1lc0R76/lF
         ywZivOGhxU7TPFi62IAeErQLrNoYwu9V+jo0PSAh0VHRIFjFtbn7xrHIKTL5AiHnUzpz
         TevOby5oNs2fGtu+YT0UMUw/0DgzzzUTs3IWTaqpyboo8mfne7LluoOatNzn8NzHqW//
         eKlZOMGZaa2NQuqk3iBg2b3bztl0o5En6sn0PKYGII8fFgie3d0wzFIdsvcP2GZWLZPn
         4urQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796236464; x=1796841264;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pRS/4xMiOFfI9mPd5NRw99o5Qg2W9qImzVn2bHZMuC0=;
        b=ZtgoGYJdQQWmw7TugZgt3WDRCn43atB1nSjhGmnf9qw/J+v37EyrwBCKCNe2WWLsZu
         B/HfvugNlCKbp/ajrgBW8HnlylsoC0LzhKa2Gvnu/4QtBJPeSHuXd4Z4bqlXX6+3DHZR
         6E6B+vGmsgefSycdrbqULEcG3dlfvcsNejuouZdK5VopKI6FnLGVo3jIpGyXNY/RuV3j
         A1DfzXcDAfMn8lpO+ar6N6O0t8V4JXp16okWWqMua3jF4kiVlnBejLY2OH49ad3vCkUw
         llUDO8f9iIcsFlOEqu4db3tPoWfPnpVO/Nvk7riKWlznVywX9VigGqI306SfUg18KVqs
         zuKw==
X-Forwarded-Encrypted: i=1; AL+hErGpDXAG0FSEVuAcP7Igy++Bv3pfujJUPeyPuaCkZN+FbQ2Ua6fkIu0zjySyYyS4+VN3Hb+qyq0RZDOy9GU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RwcEdLnyXT/IEGk/+ra3V8D+/T8lrppLHYo8SqPnlw3GTldI6
	zpdRL9jK1XfyZtKZOi4X0ZoMX6bWYmB54ZwwqXkBamvi/HGnj7r+t/zbGM9Gl3azbsoL0OPuExQ
	LRs99Rus1RNQavBQzfvG5+pcVoeIZ7leiCh9y+FZ8DR3gOGiZZsnqttJiZ8EKX0HTvUk=
X-Gm-Gg: AZFdTZei3xozpt3Z7s30KPRfBHsJhSs5ClYiDYqOa/EZCEe5gh5XzWjJdHEzN6fFiEu
	mJRBE1/hrMbYO761AnPAJb818tpeMamWAOiTu4CXDzBB7oDWSbKLdsGfavYkVrs5mkHAB+xv8nd
	dRjg4WLEqDnnc1VfECH2U+kQl4hT2cEuWGZVWwzhFgk+y+p4Hpl7QlcjFRkaD2gmu+7s24KUNNa
	E4ux00b6vgswL3YerRx+MZ+PZfdqfctbcoddFlwgsX3ZMPM8GW3K6/bz/U0vU1I9tCEWATTNpK/
	BPLn7lKbI6kYUZURAzAoadjIh7zxGgYYTTsC2tUngPuHqAqC+EQrjkG/Ad/48CX7qUfwCx7uDyW
	H4i3vLmaG3Cpj3gTJbMnRL2mf5YeWHuN6HzIxIVdArBjhy/Cz4u+I2RXxTPP6EDzb+Wn8MyI2Gr
	iIydfcCR4mFCSK/50xvSqtxgGXmjKO/kO/60HoWt1usEj47jjpeGhtBTa2GlQZtA==
X-Received: by 2002:a17:903:acb:b0:2e9:b7ca:cd5e with SMTP id d9443c01a7336-2f03f270681mr463535975ad.62.1796236464331;
        Wed, 02 Dec 2026 10:34:24 -0800 (PST)
X-Received: by 2002:a17:903:acb:b0:2e9:b7ca:cd5e with SMTP id d9443c01a7336-2f03f270681mr463535715ad.62.1796236463761;
        Wed, 02 Dec 2026 10:34:23 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f099a4d875sm165209515ad.37.2026.12.02.10.34.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:34:23 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        linux-kernel@vger.kernel.org (open list)
Subject: [RFT PATCH] drm/msm: Fix separate_gpu_kms for multi-gpu
Date: Wed,  2 Dec 2026 10:34:12 -0800
Message-ID: <20261202183415.22149-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MyBTYWx0ZWRfX+qHr3BL8zCYV
 MFUDc0rm5VYCELfTqkdG6n/QXXzz86wU6eVLiN+hfvDyEEf1ovrg0fVae3hUVCPCWxczEZYRF6F
 CeYtro8cdWxjI5IgvKfYLyDGlCduh4k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MyBTYWx0ZWRfX7AuUYf9oEv+7
 uNvhyiga5bFrGq3kNE/HOAOhcjesuhb4c58W16pWSz6p/5g07iO5jKPYH84NpEZOqSxm0czTH6s
 K5huovo6klET84IJNIUHPhecxY2sHt3klwfnNaNMzkVFWnUKWpNb3/PfonPJMzwLChYOSNpAvR8
 zVhy0hoLW1Zo+Rc9jfBU6QOf7/p4HegNATP5OXbyKN2V1ffmfe4ATzZR8UfO1W9fxG4QJfWT39C
 A08oRm/M4rQivpg4HvO1wF36YsJlJzD5V7LNCi9wXKdkcCdyu7ZdExuCdAnGrEHqb7esnP31IID
 oBbuzwaoVk3lyDshQPBWmeko3xLCLSqBrS5PF6fDZtrk0vSnCfTQ22oUKtqnS8GO154gdE32Zp0
 kuDBVkMo+nwLkUYf0sc6t0t87cCEv53w1Xoce8XUEYf4RiP/tkc6iW2Int07xUcW3XKvKBObrxE
 W4woTYd7ELxiOr6Cq8A==
X-Proofpoint-ORIG-GUID: maQwdEmcXiQwCqBdRGYdPHrVbrSxmK7U
X-Proofpoint-GUID: maQwdEmcXiQwCqBdRGYdPHrVbrSxmK7U
X-Authority-Analysis: v=2.4 cv=fYY4WEQF c=1 sm=1 tr=0 ts=6b1064b1 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=iCPuYxxTThw-t6DSdD8A:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020073

The default of auto-pick was not handling the case of multiple GPU
devices.  Handle this by matching GPU and DPU devices, so if a SoC
has an equal # of display and GPU devices, they get paired up one-
by-one.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
I don't have such a device at hand.  But this at least works when
there is a single GPU+DPU.  I'd appreciate if someone could test
this on such a device.

 drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c |  7 ++++--
 drivers/gpu/drm/msm/msm_drv.c            | 28 ++++++++++++++++++------
 drivers/gpu/drm/msm/msm_drv.h            |  8 +++----
 drivers/gpu/drm/msm/msm_mdss.c           |  7 ++++--
 4 files changed, 35 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c b/drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c
index ad08a040982f..e3d27e0020a0 100644
--- a/drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c
+++ b/drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c
@@ -16,14 +16,17 @@
 #include "mdp4_kms.h"
 
 static const struct of_device_id mdp4_dt_match[];
-int msm_count_mdp4(void)
+int msm_count_mdp4(struct device_node *target_np)
 {
 	struct device_node *np;
 	int count = 0;
 
 	for_each_matching_node(np, mdp4_dt_match) {
-		if (of_device_is_available(np))
+		if (of_device_is_available(np)) {
 			count++;
+			if (target_np == np)
+				return count;
+		}
 	}
 
 	return count;
diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index cd59daa02bf9..49bac1ec64db 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -98,14 +98,17 @@ static inline bool msm_gpu_node_present(struct device_node *np)
 	return np && of_device_is_available(np) && adreno_has_gpu(np);
 }
 
-static int msm_count_gpus(void)
+static int msm_count_gpus(struct device_node *target_np)
 {
 	struct device_node *np;
 	int count = 0;
 
 	for_each_matching_node(np, msm_gpu_match) {
-		if (msm_gpu_node_present(np))
+		if (msm_gpu_node_present(np)) {
 			count++;
+			if (target_np == np)
+				return count;
+		}
 	}
 
 	return count;
@@ -113,11 +116,10 @@ static int msm_count_gpus(void)
 
 static bool msm_separate_gpu_kms_auto(void)
 {
-	int gpus = msm_count_gpus();
-	int display_subsystems = msm_count_mdss() + msm_count_mdp4();
+	int gpus = msm_count_gpus(NULL);
+	int display_subsystems = msm_count_mdss(NULL) + msm_count_mdp4(NULL);
 
-	/* Single card if there is exactly one GPU and one display subsystem */
-	if (gpus == 1 && display_subsystems == 1)
+	if (gpus != display_subsystems)
 		return false;
 
 	return true;
@@ -125,7 +127,7 @@ static bool msm_separate_gpu_kms_auto(void)
 
 bool msm_separate_gpu_kms_components(void)
 {
-	if (msm_count_gpus() == 0)
+	if (msm_count_gpus(NULL) == 0)
 		return true;
 
 	switch (separate_gpu_kms) {
@@ -1105,6 +1107,18 @@ static int add_gpu_components(struct device *dev,
 	if (!np || !msm_gpu_node_present(np))
 		return 0;
 
+	unsigned disp_idx = msm_count_mdss(dev->of_node) + msm_count_mdp4(dev->of_node);
+	unsigned gpu_idx = msm_count_gpus(gpu_np);
+
+	pr_err("disp_idx=%u, gpu_idx=%u\n", disp_idx, gpu_idx);
+
+	/*
+	 * If we have multiple GPUs, we should match the N'th GPU with the
+	 * N'th DPU.
+	 */
+	if (disp_idx && (disp_idx != gpu_idx))
+		return 0;
+
 	drm_of_component_match_add(dev, matchptr, component_compare_of, np);
 
 	struct device_node *gmu_np __free(device_node) = of_parse_phandle(np, "qcom,gmu", 0);
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index b65702ac0140..63d9ded69bb7 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -394,11 +394,11 @@ static inline bool msm_dp_wide_bus_available(const struct msm_dp *dp_display)
 #ifdef CONFIG_DRM_MSM_MDP4
 void msm_mdp4_register(void);
 void msm_mdp4_unregister(void);
-int msm_count_mdp4(void);
+int msm_count_mdp4(struct device_node *target_np);
 #else
 static inline void msm_mdp4_register(void) {}
 static inline void msm_mdp4_unregister(void) {}
-static inline int msm_count_mdp4(void) { return 0; }
+static inline int msm_count_mdp4(struct device_node *target_np) { return 0; }
 #endif
 
 #ifdef CONFIG_DRM_MSM_MDP5
@@ -420,11 +420,11 @@ static inline void msm_dpu_unregister(void) {}
 #ifdef CONFIG_DRM_MSM_MDSS
 void msm_mdss_register(void);
 void msm_mdss_unregister(void);
-int msm_count_mdss(void);
+int msm_count_mdss(struct device_node *target_np);
 #else
 static inline void msm_mdss_register(void) {}
 static inline void msm_mdss_unregister(void) {}
-static inline int msm_count_mdss(void) { return 0; }
+static inline int msm_count_mdss(struct device_node *target_np) { return 0; }
 #endif
 
 #ifdef CONFIG_DEBUG_FS
diff --git a/drivers/gpu/drm/msm/msm_mdss.c b/drivers/gpu/drm/msm/msm_mdss.c
index fb0261ae9c78..a320345a5736 100644
--- a/drivers/gpu/drm/msm/msm_mdss.c
+++ b/drivers/gpu/drm/msm/msm_mdss.c
@@ -77,14 +77,17 @@ static int msm_mdss_parse_data_bus_icc_path(struct device *dev,
 
 static const struct of_device_id mdss_dt_match[];
 
-int msm_count_mdss(void)
+int msm_count_mdss(struct device_node *target_np)
 {
 	struct device_node *np;
 	int count = 0;
 
 	for_each_matching_node(np, mdss_dt_match) {
-		if (of_device_is_available(np))
+		if (of_device_is_available(np)) {
 			count++;
+			if (target_np == np)
+				return count;
+		}
 	}
 
 	return count;
-- 
2.56.1

