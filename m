Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916626;
	b=GGxpb4IWY/yUrPAL261ZB3pnc5ah3i9WDrZlz3UW2CckD+5pGKykNKoH81WL9w150FB2
	 lofImIkh05GwYAghm0F0rGaKz6N76kbSx1CDbHZ6rG8S1zdLdKeQaEoZuUmqGks3SoqMq
	 gcY6o3tFn3vF63ebSOr7xyeuv40HPFAvRyLF7r0N13S7nSiqavNnqIAs+GRUba6vqcn9r
	 VYXavSL+bG6YB899yoFqRh3GVVaiTujpbNn7gfCRYwkHJZ9vPfWdU8oy9VdBAO9lcglh7
	 GG8twodDRoGglpxDL80VIpUf6P79SnQyKvQR+mjAReQ5On/sVseVUWaMTs72esgUwyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916626;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ny8h8kvOsKkLPL2JV38LVb5MzyE/c6QS0yvfjjwlypY=;
	b=os1JoPyAsOglEDYvY66qTxXd3dWup6cQEwQcDWC5mhvftvkmAQicFZjmVT+8jdf3tX79
	 v9Moyheq06c9Tm9YUFKEjzeYXNeYkVvYM/BvDRKKUTK7945Xc1Fv1q4i4eI270/StR+/u
	 qDiJa5QvSpv/ayhknIwuTrvwK2Uwb563zGWuWJPxaqfLAzTT7KtSxcHly0AU17Ay99FcY
	 XE/58T/cb/36E/Fa9q2Fm3qaY7r34WaqaLrbasQLRvqFj/DESKwd0JhGW2fou+WFireIn
	 psD1jGAJOtsQwTWDvCeqmj8ZA6arOYWQ+3N3l5z//Fy62cG7gOlfj5r1DOtYs0lTcZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DJALn29H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZBKqAm2z;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B3EF606A682
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B3EF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DJALn29H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZBKqAm2z
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAJHcO2667640
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:30:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ny8h8kvOsKkLPL2JV38LVb5MzyE/c6QS0yvfjjwlypY=; b=DJALn29HNx8pHt4j
	V5kTEk11rm0HEaslfYz/64Ok3MR32MTT1nWFtIFy4SOkhJsNNLv/FvSOtvSXM7o2
	fPpy0ox4zq5lCCyTmR93soUIeNjoHmkxIPjL47yPWBnMuUYlKMxJ8hi2EFH3x2+G
	JspsmirPlUcOi6Clblf2vYAu/RY4n+r38h/8ZfCywSmGluVQTKGDfYYDro0efmov
	o5zS/r/9dDUQDf7usxGUynFFionylTdtfWdhkN7Lr8wKGVrpgHvB68mThqDuI26Y
	ugec1za0u3AbD+7JxmUZtMmHGNS2IL7MXoW9yWg1+J+13bhKlCwTqbESGEk9g5Nt
	3v7cjQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s165q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:30:24 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2dffa1186so407748137.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916624; x=1797521424; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ny8h8kvOsKkLPL2JV38LVb5MzyE/c6QS0yvfjjwlypY=;
        b=ZBKqAm2ziQlrCPSv2lW699pobrEA18L5/D1AixEDfFr11w5tok151BrmVsQVEsMyuD
         HTvwjg/gm7TXf38vWKUG+C3NSr5Zis7CXzuk+15TqMKucuOr4Oz03bM/N1jaMqZl5NeD
         lMOgWlOfUUNQOJFQo/JaDr/vtQUc/LwxpXRn2tUM1y9h3QD5cIdcwlq1og0OZ/Q6tJfJ
         d1MaDXBAexiFTqlSY3fi2unPdoPkwrPOUoJG8+62mwBM2DjEpQDpZmqCO9Gv0mWi5jBO
         /1zL5Vc6TMQX4Oxu2xw6OyU6XXs0o0ga4Rt2Jh219EtZBSf9H4SLC3Jyr07/KvQv1KrM
         JZ/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916624; x=1797521424;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ny8h8kvOsKkLPL2JV38LVb5MzyE/c6QS0yvfjjwlypY=;
        b=jYj664hKWw5VEYy8XSd0GhFVKGP20EIiI57x/88+3gBRs8OA3W2cPpXP5Kjd1lL23H
         qv+vRNihaEbPgk9KjMYtcixLa4nzJDJEhGuWDShb0sDyJCVAfEAfqr4iVkTkAXa3lkgX
         F4binuWmXIJjpsa1M/nGN3O1/wRP9PXfp5nQg2Px8zPRw8P3wgn+285Fw9huoKn2lQI1
         ILvU/Tk0G4EgP0h3q+GUzPiRj5RMr1CSUuXqtmqDf6vTyfZ4qng/NiPlsRV8EYd09V/i
         txc5ie/PkTbXUmSOFeC4bciK5vJlFq9KR574CMoWf8p9i/11HM2P/B7FhhunYKFTCRFA
         fROQ==
X-Forwarded-Encrypted: i=1; AL+hErEs6wamLuH68vKNxsEaSgr+l2BSYAXsism3Xpcc6tWZ15ltscJ6GTS9Acv6ltCol2tbUc4slrAQlvy1Hjk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlrVxjegfL3Zred9Ca1ahYZ8P0fwE7ubgkndAX4+KaYTOfTMWK
	oRv5zfW59G4oZ1vKFS19hcyDI4wKACCLtTngINLuVWDEZDWPJK0f4U/O+l5iG5Vv7S/6vpFzsjQ
	DptCPu4FXRTsJ5DAvisF7ax/Q/QSNLLM7KkZsPf9emlxM9OtZ1v28fSuHhmzMI6qJmDc=
X-Gm-Gg: AZFdTZeOa41Dg6uvvy58GJNgCyIi3i5CCv+eSqh6UQi+4T1e3mGJSxf6o/WvOWcimmq
	0W2qhy7Tn8OJwTrhSzJJ4XGnHH7aecyPL8EuaQ6DiH8ZQQtCzLgIyNLd30oLb3lLQwhuFTBuIso
	jv7XvZfQM4JttWMnUUJnp5q5CVIV6Rt77lghSQZ2uDtqj4rz5lF11pMX1aGfN8BqQ6uaLMN5Gvt
	W7W5AB99kKvX67burUgJxg87UBrAzdacBChBqgtcg9mtCCA272Z8wOv+o4/OjHNUZUoTvM3FomS
	HZkdmQNNyIKjouekOyDFie8kjKQyTLH9+B1FZGTR4tpUfIH4sasqi8LtoY5XtVgAshC/TmJvt7n
	hPwLE9Q6pi/dJe25zfoCY/YKxW6+wIy5nxFFXFo/RPMdAit1lDK2vHhgg
X-Received: by 2002:a05:6102:4191:b0:7b5:4700:3a6a with SMTP id ada2fe7eead31-7db49030c30mr3575988137.26.1796916623652;
        Thu, 10 Dec 2026 07:30:23 -0800 (PST)
X-Received: by 2002:a05:6102:4191:b0:7b5:4700:3a6a with SMTP id ada2fe7eead31-7db49030c30mr3575899137.26.1796916622903;
        Thu, 10 Dec 2026 07:30:22 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm8656755f8f.15.2026.12.10.07.30.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:30:22 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 17:30:10 +0200
Subject: [PATCH v2 1/2] iommu/arm-smmu-qcom: Program the GPU PRR again
 after a reset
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
Message-Id: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-1-8926bd171780@oss.qualcomm.com>
References: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-0-8926bd171780@oss.qualcomm.com>
In-Reply-To: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-0-8926bd171780@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5879;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=M2XCSLlhBeD2oBbJANNxj2KBxtXe/+vhC8/MMafVEW0=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGsWJUMMaSHXMmGz6RY72IDIVvRj2HEKFurfYi
 1NsU6C9VH6JAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxrFiQAKCRAbX0TJAJUV
 VrsfD/4r9eYXmF6HY2/MXLzeCUzXmkqXJwmBa/lUZu/qVocTJJoQL6iqAiWmPt7EZtRlYTU49K1
 RqlSKV4TdOWVxkMhwTRDnJg72d91QGo+7DKYo02yjzbka1abY7yHxMzPtJ+34GpMEC3PBOS6kt8
 HvimN+xHKceyV1s9cyi7FueJvBYfGOLs8Wwd7mxvIDc4Lghc1DMqp/PhbTAPgrJK6b9/AmIv/i4
 kdVU5rsn4cy/slgD9yKFx47yBS8V1dJaTRFpc2f5qPzFvcRVVj76gQBkI1xDVnaPH6lJPMkSSu6
 otyacJC6Mipjr5tMFKdWRer2bd9le4KqNqNO0j+HPOWyAW2yrpA0wR4lQpj3G9MNgpDumXmSj/f
 LAKwDP0o/J9RDm013XbMEz+odOMkTqzEaAHt1X6h6fC1VLrWqow3OEUZsgVObgKOMJujKdhhepF
 39MGP64gg3u8s3tG8hzMfPgn6TWdtTTOJC+5LNlUe1x17tVRqj43wpQ2tj2aOWAKbUb0rIkaOtY
 zAhjdSZn8jsembjW5ZmIa4GEegF4yfQLtr9FGnL24XxkWSKWoUsZxq6YH57RWogxAyFhWoTw1s0
 7MAIX/U3ybjxwcwGphuwJiRG32h9qztbHVlj9nAeNvymHPpQZbhT0j2nHudilu5hlLECHrxMP6j
 F36e8uTtkaDAb8Q==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfXx+FC68rEnAtB
 Sktvz9xTMS1QibDJ5RuF2ry1dkRfb6Ql+aOk/H77ex2h3s+jhtmtk4rF5ERE8YB3R8Da+I1a902
 /n9HvvVNNlUy/ZOP9mdbQYFOjcaXgvlfOiWG/ttvryvUYFnDY41ze8r3eT13N1veh4FwazynryG
 si1AvsnftabO0nukypFy7xMwP4CcI9eiX6/n8nKiOx1rm9b7oA+roUDdl411ogOOEso8+RRiGA8
 e1zbVruwkMGFl6hxf1DXFE5Ydi3vQq+Hgm7uRTF2qAAkc5A4oPmuzIhvuSthPG2uQM+ka8iV/zl
 aW9xdIGDevSaGMUZgZo0ECEPB0rPnv+mHrLujEFE38uMGG2NyVmqC0EYLFDtd1RiSVoiFp9RlEj
 hGuFZpsu5fZTafwSTQVownjcbp9NiyxXxbT6WVPq+UvjzMS6U0R7ewDlXV8tA9Vp23EACEYvYin
 2A6tHFnBu3HAjSSpAYg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX1leF/DMXvpmQ
 CXzW9ZqyPLzYU5GSG+fzW8IzBoZtdSNDdCvi6rq8MiXGHDBPqU3AtsXtS9xSsoLA0bvw2/rI3B2
 voNnsaPN7aWjYt0bA5Db5TLabP+sXe0=
X-Proofpoint-ORIG-GUID: BxS7Xn9pxvWpK94fIim3zZtJe2f57s81
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1ac591 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=gYX0rVpIFdY8DSuIfjUA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: BxS7Xn9pxvWpK94fIim3zZtJe2f57s81
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

The GPU driver sets the PRR (partially resident region) page address and
enables PRR for its context bank once, when it creates its first
pagetable. Both live in SMMU registers, which are lost whenever the SMMU
loses its state, such as when a hibernation image is restored after a
power cycle. arm_smmu_device_reset() then programs the context banks
again, but not the PRR configuration, so the GPU accesses to PRR mapped
pages fault from then on.

Remember the PRR address and context bank, and program them again from
the Adreno SMMU reset hook.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 93 +++++++++++++++++++++---------
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h |  3 +
 2 files changed, 69 insertions(+), 27 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 795e8ec7e8fa..10b13767310d 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -177,44 +177,59 @@ static void qcom_adreno_smmu_set_stall(const void *cookie, bool enabled)
 	}
 }
 
-static void qcom_adreno_smmu_set_prr_bit(const void *cookie, bool set)
+static void qcom_adreno_smmu_write_prr_bit(struct arm_smmu_device *smmu, int cbndx, bool set)
 {
-	struct arm_smmu_domain *smmu_domain = (void *)cookie;
-	struct arm_smmu_device *smmu = smmu_domain->smmu;
-	struct arm_smmu_cfg *cfg = &smmu_domain->cfg;
-	u32 reg = 0;
-	int ret;
+	u32 reg;
 
-	ret = pm_runtime_resume_and_get(smmu->dev);
-	if (ret < 0) {
-		dev_err(smmu->dev, "failed to get runtime PM: %d\n", ret);
-		return;
-	}
-
-	reg =  arm_smmu_cb_read(smmu, cfg->cbndx, ARM_SMMU_CB_ACTLR);
+	reg =  arm_smmu_cb_read(smmu, cbndx, ARM_SMMU_CB_ACTLR);
 	reg &= ~GFX_ACTLR_PRR;
 	if (set)
 		reg |= FIELD_PREP(GFX_ACTLR_PRR, 1);
-	arm_smmu_cb_write(smmu, cfg->cbndx, ARM_SMMU_CB_ACTLR, reg);
-	pm_runtime_put_autosuspend(smmu->dev);
+	arm_smmu_cb_write(smmu, cbndx, ARM_SMMU_CB_ACTLR, reg);
 }
 
-static void qcom_adreno_smmu_set_prr_addr(const void *cookie, phys_addr_t page_addr)
+static void qcom_adreno_smmu_write_prr_addr(struct arm_smmu_device *smmu, phys_addr_t page_addr)
 {
-	struct arm_smmu_domain *smmu_domain = (void *)cookie;
-	struct arm_smmu_device *smmu = smmu_domain->smmu;
-	int ret;
-
-	ret = pm_runtime_resume_and_get(smmu->dev);
-	if (ret < 0) {
-		dev_err(smmu->dev, "failed to get runtime PM: %d\n", ret);
-		return;
-	}
-
 	writel_relaxed(lower_32_bits(page_addr),
 				smmu->base + ARM_SMMU_GFX_PRR_CFG_LADDR);
 	writel_relaxed(upper_32_bits(page_addr),
 				smmu->base + ARM_SMMU_GFX_PRR_CFG_UADDR);
+}
+
+static void qcom_adreno_smmu_set_prr_bit(const void *cookie, bool set)
+{
+	struct arm_smmu_domain *smmu_domain = (void *)cookie;
+	struct arm_smmu_device *smmu = smmu_domain->smmu;
+	struct arm_smmu_cfg *cfg = &smmu_domain->cfg;
+	struct qcom_smmu *qsmmu = to_qcom_smmu(smmu);
+	int ret;
+
+	ret = pm_runtime_resume_and_get(smmu->dev);
+	if (ret < 0) {
+		dev_err(smmu->dev, "failed to get runtime PM: %d\n", ret);
+		return;
+	}
+
+	qsmmu->prr_cbndx = set ? cfg->cbndx : -1;
+	qcom_adreno_smmu_write_prr_bit(smmu, cfg->cbndx, set);
+	pm_runtime_put_autosuspend(smmu->dev);
+}
+
+static void qcom_adreno_smmu_set_prr_addr(const void *cookie, phys_addr_t page_addr)
+{
+	struct arm_smmu_domain *smmu_domain = (void *)cookie;
+	struct arm_smmu_device *smmu = smmu_domain->smmu;
+	struct qcom_smmu *qsmmu = to_qcom_smmu(smmu);
+	int ret;
+
+	ret = pm_runtime_resume_and_get(smmu->dev);
+	if (ret < 0) {
+		dev_err(smmu->dev, "failed to get runtime PM: %d\n", ret);
+		return;
+	}
+
+	qsmmu->prr_addr = page_addr;
+	qcom_adreno_smmu_write_prr_addr(smmu, page_addr);
 	pm_runtime_put_autosuspend(smmu->dev);
 }
 
@@ -608,6 +623,28 @@ static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)
 	return ret;
 }
 
+/*
+ * The PRR configuration is lost whenever the SMMU loses its state, such as
+ * across hibernation, so program it again along with the rest.
+ */
+static int qcom_adreno_smmu500_reset(struct arm_smmu_device *smmu)
+{
+	struct qcom_smmu *qsmmu = to_qcom_smmu(smmu);
+	int ret;
+
+	ret = arm_mmu500_reset(smmu);
+	if (ret)
+		return ret;
+
+	if (qsmmu->prr_addr)
+		qcom_adreno_smmu_write_prr_addr(smmu, qsmmu->prr_addr);
+
+	if (qsmmu->prr_cbndx >= 0)
+		qcom_adreno_smmu_write_prr_bit(smmu, qsmmu->prr_cbndx, true);
+
+	return 0;
+}
+
 static const struct arm_smmu_impl qcom_smmu_v2_impl = {
 	.init_context = qcom_smmu_init_context,
 	.cfg_probe = qcom_smmu_cfg_probe,
@@ -655,7 +692,7 @@ static const struct arm_smmu_impl qcom_adreno_smmu_v2_impl = {
 static const struct arm_smmu_impl qcom_adreno_smmu_500_impl = {
 	.init_context = qcom_adreno_smmu_init_context,
 	.def_domain_type = qcom_smmu_def_domain_type,
-	.reset = arm_mmu500_reset,
+	.reset = qcom_adreno_smmu500_reset,
 	.alloc_context_bank = qcom_adreno_smmu_alloc_context_bank,
 	.write_sctlr = qcom_adreno_smmu_write_sctlr,
 	.tlb_sync = qcom_smmu_tlb_sync,
@@ -691,6 +728,8 @@ static struct arm_smmu_device *qcom_smmu_create(struct arm_smmu_device *smmu,
 
 	qsmmu->smmu.impl = impl;
 	qsmmu->data = data;
+	qsmmu->prr_addr = 0;
+	qsmmu->prr_cbndx = -1;
 
 	return &qsmmu->smmu;
 }
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
index 8addd453f5f1..c4b6944eaf0e 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
@@ -12,6 +12,9 @@ struct qcom_smmu {
 	bool bypass_quirk;
 	u8 bypass_cbndx;
 	u32 stall_enabled;
+	/* GPU PRR configuration, to program it again after a reset */
+	phys_addr_t prr_addr;
+	int prr_cbndx;
 };
 
 enum qcom_smmu_impl_reg_offset {

-- 
2.54.0

