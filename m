Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092050;
	b=e0YwcBQwoOzi2qQ/mL7NTq/LLHHCq3phRfy0k86au3iqmqwAtNS95up2jR0vNuSt+QAq
	 NeAmT6j2IhkfkQ60FZgyjNbWqArNKyR3dEBPtu3B1beJfJfk3usye2VMl0yPcYQB6lF88
	 wjc0CWdgyAi2GIlcEjPwEUQJZjtYUlQay5fHkoXb7ctCwsq75o2tL5UsyAU6lPgvxtSRL
	 hy5RWLP1rdaDOuDXFDS8+Sd1yi1hfO5302H3LkomAepzJD/otsFw2d8G9QT//qSQ4I9a/
	 FZPJKO6reHlyPYXsaYSzLtKFfIYCHREvNGesDTxbyLlDEILUW0t7D1jERLUcFYgeniQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092050;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
	b=tEs5n9zHLmvglRZcGOmwgozvhjzK9Jnr8Idc9H2tjOdDgJ9aukZ4+6hfMKdMQut/pPga
	 ePI3a1lYgIVHpKmlHxdZrgpO0PxoV+K4LXdWMg5ASzldhIXYiMch4R6DRCbKu2wouEf8L
	 fg/QJRypARN8F0x1jcIWetlZI1oM4+zlNKp6LrWi6MWYn01HVsIsIBcsk8kg/4+eOAFva
	 Ky3d8KaEopbxGWWTYY4eip3c55bc9w8rVH25nEt+9KmFdCy1qHFDassOztZTPlnOHvEvI
	 4bnINU4Nd0AIaZGvzWK3ecS0fEIfgBeBhneqnLvWREpuFus0Vdk4h80Vhc3ZrtUrLqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="WB/8WdXd";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OyZUNcY6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C4F606A683
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C4F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WB/8WdXd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OyZUNcY6
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SOUF3860140
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:00:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=; b=WB/8WdXdSACfpqRu
	fe4riDzHaz12S8lnyloFWHhudl1Shm1VKV+QSdAqEA1BuQ699ZPRo3wYiWCFgvm+
	NCboWVt+3f/Fc1RQvyRL4rwzg9hF4QX88UXTtnMlR+S1m3tsiURTBurOgMNxp6Ge
	SuuUATpVm3wucSWX+uerLQ+XTwf8wUTrPMD4QEAAgzNCNRlLd4JM8IWzRZ2zfrP0
	xzy5Hl9B9RaRZsCCXV6E0YBeIgR+d2Pxefd6jR/+sjpqaOLKDq9s49wAS1S8J8R8
	/RCKij6G1BIFbg+MllAPsmId7BiKXb6ajBW/0pGFAc/qeewYqTncs8QyMFqUS6JR
	NXhe+A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2hfpw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:00:49 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bb8581b2f8so2224425a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798092048; x=1798696848; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
        b=OyZUNcY6WBtuhhF6GZsXs6vpF2vuiMplfsg/8XSnSHT/eWI6duSoJGxlPxcHHLDYeu
         1XHWLqr+kuhZ0b9rgxQj/ch2j5s2EIygcgWUmbvKjaaeChTorJXqvdATCeAxKGunyQQK
         aiLzUZcsxRv6H205nJRN+7i6AWxZZHBet6bReQ2QMAXxQHWVfRMmOG6J3c7NvnpqBypA
         yx3ZuaHbUZxt/gvh5EYyAG3IxyjpdpAqkU1vJXd9Ia+uUTletx4tuRS0iP+gdUEh9Y41
         WA+vwqQnV40FFUqBUm30S9lbqC92db/vqcQo/z/fx8oNWq2cCi6+lDhZOgDBXvezBlAH
         WA3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092048; x=1798696848;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
        b=0vgw7GI/1dtCku09kcY4wcqSqd1hEANrTF6fRFOJj/lypa6vGA2xBlhFvpa5CC6iXM
         fzGgk3dw1bgB84+IfMCrc68psTbNxbF6Mis1/+9ApD1QqJdwkXtAoXgcpQzcl3KbMzR2
         M2f7tJ9l6FM7GAJdTGOPpPAGFaXSwcNnM6WxQlafb2Lo7AiGg1tfu1dSsk5GUkW9YcQ6
         CDExO9bcG19O0D368XjwIgZNXdKn41P9YAMzdk9lFn1wtHlSZNeZXj1NyQ3zdFgCHUUB
         CdV0whJ18wV9Wc3Phe1ZmrUzkyu5ndKOBSyXR6iTW+cQOkYP42d8w5va64IuhSGC5O2o
         9SaQ==
X-Forwarded-Encrypted: i=1; AL+hErFrB7ZEvu8TzW4nehAUPusPa2V6YA2qJAokEbnYQ7//hMxn8oLzs8f4xQCdQP6tzWSMnx0uweiJE/UVZgQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFweHHC/Gs3xRM92QYtOtZs+Oap48b3zx/AxR+D43ni/oUOl5z7
	UkfXpBWrAaXPM7hA5s7i5X8f64W/zQjwLIYnnspcdxxDq0oHCeFnEtx7vqEhaO7TPCfsc1b3pjQ
	mix7QH6IwMZlHuBcSRMZa5adP9xs1hcU6x9VigJLuJNngvMriiLO+w2iA1nN0YBjFgfA=
X-Gm-Gg: AZFdTZdhyrRpJKdAdcUH8PXycu6d3YfyxCnWtN7yN0iORjD1THe9j44Txz8m/puCXm1
	cEV5NyTg8VNjr9DJwaeWCy6REj06quObfJeuLSeXeaeJuStnvfzynzV/aqc0mAlm9cfpV+S+cDa
	BCTGXChw0BPToiPGpyWj3Lm3B7RLr1sX3kzdqPYZi9tGTNkgqayYyuw2f24QENDbneuZOt2O9pb
	AUs9N9+m47snmV9sOxkwSTQpWGLAzCM+XBDBX532VPhPgSfCYbztZGFEVdpe02Lyy/1XrqEgjuK
	a88jnaUaBUsnSyH9fBKVqMSQC3jvBPL2Vh/oxisLow8CJ/xA2V2frT49Wt3fZtJnKVfdznwZKuQ
	4WQ8bIM7rlGo6iQVpd86zIYfAxTotriWL4eGfUDykAGeV5/oLc67/N/QIeEjHOzG8GqSvECqRAo
	TYKcwnhph1GUy+TJg+jhQ=
X-Received: by 2002:a17:90b:c05:b0:3b8:dac9:d328 with SMTP id 98e67ed59e1d1-3bbadd467f2mr4680369a91.53.1798092048223;
        Wed, 23 Dec 2026 22:00:48 -0800 (PST)
X-Received: by 2002:a17:90b:c05:b0:3b8:dac9:d328 with SMTP id 98e67ed59e1d1-3bbadd467f2mr4680328a91.53.1798092047685;
        Wed, 23 Dec 2026 22:00:47 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.00.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:00:47 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:19 +0530
Subject: [PATCH v4 19/25] drm/msm: Export GPU component matching helper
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-jshekhar-dcp-v4-v4-19-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=1828;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=AjlG6R+6ThUxOIMtim8G8y03J9b8sk//ac0hM7AwAno=;
 b=tUkO+apGqiC1YM2ZVA/Ba/r6hLEKjaYWmSKC97zBCq1u/M6ZlZ9gP2niaSKQiJfYCuLJ42nGy
 Tp1NH2nZGZvCbo+IEIUeYEyGHu0eluIn1/xoO9qCBJX2PpeMnth4jlN
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXz3CepVSmAkDH
 /Pp+Di5/3NfK8B51VI4Ue+SsR2wBlCyjj2mYASuBKtytBKVEOwHsl0GKrEVheQz6fluAG6WLONO
 ZHuNWTD5T8JmWXr+rKoNUKEoOJVnxsK+zZFsHblwAcpj8QCG4dz1wqkuDZFYzt+wf96cnGNtPyV
 qFKe0VKtXBAZB7M8NFFE7bD218m1mD42aOFBTTfu3+Sy05sgdcM100IN4iOxPACOWC0gBURUNYQ
 P4zYusU3xSg77rAwJ1oU3sHXyoWoZlaS7ggzIFrHAxHB0lIn2yrOhhv/4Qu96wLlXMIROpmIQ4p
 9AOvN1Q6o8jU1fqvD6BxCHdENlMS6xycOvyoooJT8ct3r3qv0Vc/v3PrIC/QD2hE3Z0qnaeYk2J
 C3haKtdXh7iX9UN6fP9e31G3mzXDlK4C+KT3DggHQ71muzhe6txpuhRaZlMjYvvungmLSNlTrVj
 MNEizp+n8QkSwtTs8NA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXzU/7v2NcV8kj
 TtDPjqcyhibe8xuuBE4ho0mM0Dn2ALWGJoArrLA3sLdebHpoumYl8u6GttYRjEzsr94FPUPtnyx
 BAwdR4fUq2yfhbdlbyvXH6QfQbBX7QA=
X-Proofpoint-GUID: XqRWJZywtr0T5F82fOeBAx457iudZg97
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2cb511 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=mz8N674Hdxlc7ZGPZMMA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: XqRWJZywtr0T5F82fOeBAx457iudZg97
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

The DCP DRM master needs to reuse MSM's GPU-component matching logic.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_drv.c | 8 ++++----
 drivers/gpu/drm/msm/msm_drv.h | 3 +++
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index 42cf102e9fd5..be00e72bc624 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -1103,9 +1103,9 @@ static const struct of_device_id msm_gpu_match[] = {
 	{ },
 };
 
-static int add_gpu_components(struct device *dev,
-			      struct device_node *gpu_np,
-			      struct component_match **matchptr)
+int msm_add_gpu_components(struct device *dev,
+			   struct device_node *gpu_np,
+			   struct component_match **matchptr)
 {
 	struct device_node *np __free(device_node) = gpu_np ?
 		of_node_get(gpu_np) : of_find_matching_node(NULL, msm_gpu_match);
@@ -1173,7 +1173,7 @@ int msm_drv_probe(struct device *master_dev,
 	}
 
 	if (!kms_init || !msm_separate_gpu_kms_components()) {
-		ret = add_gpu_components(master_dev, gpu_np, &match);
+		ret = msm_add_gpu_components(master_dev, gpu_np, &match);
 		if (ret)
 			return ret;
 	}
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 3357c32ffd21..102b855129cf 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -526,6 +526,9 @@ static inline unsigned long timeout_to_jiffies(const ktime_t *timeout)
 /* Driver helpers */
 
 extern const struct component_master_ops msm_drm_ops;
+int msm_add_gpu_components(struct device *dev,
+			   struct device_node *gpu_np,
+			   struct component_match **matchptr);
 
 struct msm_drm_private *msm_drm_get_priv(struct device *dev);
 

-- 
2.43.0

