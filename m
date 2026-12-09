Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815118;
	b=x5R2tJMhF383tY7ciJxM4KCmj+l2ECmnynl999hMFuQrWrWYthM+Qb5LLA4gBJTKeqsA
	 3BVNjrpN2aveDLgLgewnAm2zCkp7VgcpE7eD+E65apmHJT66ytZ1XkfBT5tpKUwJDdKWF
	 2D0F509TdTd6h2T9/G+otlOFAZMaPUWk3c2fxO/v8/7F3b6ODsiYU7m1owuJB7rhebhwX
	 /1BIyP0baaWm5K4RBdjnMbzbcGPgCxnNF46WocRLyfqZsv1iIKScyrtG3CUthGCt9O0t5
	 W/B7q2YXdGWNWLYyXKvg/G1WNOa3QQfBH7+9/aXy2oZyHeA9Hp6oOL1wwZqNwoYHkvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815118;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=U9FBaWilqJGDsRXiMuFGl/M/YNkGrWXmBQlI9TP1+7Q=;
	b=EGyJIaRNOUbrUTVzVW8jX0VbPxAMUWuG4chgT5TldX8S0YS6oUirsfXnNe2oCXq0euUj
	 byMLq+MINAGV074SW5mFQj52wVMmzufcZPsXiNzWzwyWLwHEvajFHtOjJ/l/g7G7QmrNJ
	 HRdm6TYIbXnigusXgkjtG1JJIBw4FlnioujhT92+lJjdeQdAe/dsiZSzOUegzJdxq0GJe
	 xREFsh5TY6SV0Jp71JS6Y6dMMkVY4iJf10aTNqviU+Ro76bx5ERD7x/pSjrF7NRkCIvli
	 lrtc5KIRMO0IWsSzkemzevKfBIMs5/tmoX0xKGs8/tvGIS52Sk8PFvcCieR8SJrCuSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ImS0hR7j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kPO291di;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3873606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3873606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ImS0hR7j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kPO291di
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASR0v3665740
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 11:18:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=U9FBaWilqJGDsRXiMuFGl/M/YNkGrWXmBQl
	I9TP1+7Q=; b=ImS0hR7j3NhBDdlDJvWkfHWtX0rirBEx6SSVWjLOt0tt3jRYypQ
	GLCtTLglddHHEBpeTndBJ0khzT4yLTpFg4AV3f6nU1RzIKN+w64S9b0uVlK+PjMz
	vy2CHnhPlYbK/9hxr++nTaPccyBmxgS6mV9650hZDeaCs95C7qMsZPX8N4qcSji+
	fQeTlBuJgEmCfpP4IXeSfYFUZtlYqgxltdxp9EfCBQ5vvokaDvWwY6GpyNH7x6ne
	SG0HQWBARqbwuD7Be/UAPq84Ab2s8KovAEsRfXSmN5WqlW77ejTFygvtxrotYZjy
	XjB6E1hJKI1UrlvV1db+mAbKPuG6DKVmINg==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9aa7rb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:18:36 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4eb0b989f0eso979603b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:18:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815116; x=1797419916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U9FBaWilqJGDsRXiMuFGl/M/YNkGrWXmBQlI9TP1+7Q=;
        b=kPO291dit2bSxMaKEr7B+CaJu6CJiWbM+ckIQPpbsUFWhA/w9cFwY8ytvH+5znZjrm
         nbZFL1zDGUKhEYrP5iMsd6dLwg4N4ktD9SFxsMCstdxakgGKndvJE3KcRWBZIlJJnDaZ
         o1PyHY2js9yYNEF8nxgfl4dR9n6gl3fskU85qVsY3OgI6bhdJNyq9sYNqruQJv6ZpVIl
         iBBza8EDWfJAQGmPk3GR9DYh9erajxIXG00/BLSQ46eQLFZDcdpiRes1Nac+RwDIDFNt
         donJVV4wzd9cGF4N7m1Do6wn+oxRCXITyxT9HgIfIOZ0HtV2t4v5Q7y5v6HGwynHUzWD
         k0zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815116; x=1797419916;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U9FBaWilqJGDsRXiMuFGl/M/YNkGrWXmBQlI9TP1+7Q=;
        b=NU+NxDkA41YF3B3MwjkLT+xABeKdbKHJIaHmDKcRWiI9wLsImOsKIyXM9PIW3Lie0D
         pQ5WNiQoXnlyHFf5KKvUkctmvAH0Pn2SWfV84NG0yQ0TAuQ14uq13mOE9ZLOvCVeyf7p
         nbhy2E2yxJD+qB3wZwiYmyabhMPHz8QHnkZz+3JEoJh3jsFkcn1S/P8xwAZ4Je/WzAp6
         wXLqtbIScMMrm8Dk4Jcz4a7RdWZl1hpF84rdSfr3ZZTVcDcXoC8JfYAtnUNWFqNh5c0h
         qkfCfDWe07QVn+M3elRHJsaxO1JAjPq3PPAvoeEJpNd9RkJ51Amfh2FgzHfnXCKOFSeS
         YHew==
X-Forwarded-Encrypted: i=1; AL+hErGQY8dFx/qE2uYS8JXJDru5x94v6A4Ul6DPgJ6/N0nVVRd1nOq9JpJkbVrAXvMR/duZlN4nxXBq40OnmLs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2vTs6OcxHSdDrFjvf4x2CE8NTisxaC90gVgTmkv4Ryx7lzN7j
	3A2qlQLtqefA7H6gsu5uFYxqUJtnE4ZKR173RqGAGIrGqMIlctTKQQd5F5mhh3gi8tsMei6AsFZ
	+2uIuIOe0HSbnA6bfiRt/POFPErgZacXO6YY/hyKK7Drt0mC/iu4yrnmzi5ix7GAQvB8=
X-Gm-Gg: AZFdTZfAMTr/eXh5m7hZ0fNUjaPVRn8YIirPv3axea/QdGi8tuakGpiSntCh4OV7kXo
	L0eVayvECUGjTDSZTeUDqE6SU3qICApq1m0S8IesUyiFig2AyDMdA1zdKsPO/VKcwZb7pNIpvTl
	M/K+8hR68r8dQjl1Ih4Irsq2ZjlikK1L6nVQhzTH4Ecv0Z2JzexeUQ51gTcWCKV5iGm0HkMD1Ai
	dbCKZBheOUphlOdbskmJ69/3IJd/5TQ5GAxaKS0E1pfvGWp0lxcsUno6TnGe+nL2LNRBE8yiU8x
	3DhyMznwaeOhak9/NeT7tuItlwAJX7Xg0rftqJeA+phi+s8S8zZ0dAkV4Zym9vfgmyxmiL2cz7i
	7gzkcPnBPyajtv/auif52KFN2yLYtHgfYCVHyj3kqRH3U/+yQL7KlxzpmokcycG6WEANdEYVIIh
	ohezQq+0ypYoqSPJ6fa/n75Zqqr/Y39eRL4OvVRQ==
X-Received: by 2002:a05:6808:199f:b0:4f1:5068:b93b with SMTP id 5614622812f47-57f7ade736dmr4309200b6e.14.1796815115896;
        Wed, 09 Dec 2026 03:18:35 -0800 (PST)
X-Received: by 2002:a05:6808:199f:b0:4f1:5068:b93b with SMTP id 5614622812f47-57f7ade736dmr4309180b6e.14.1796815115462;
        Wed, 09 Dec 2026 03:18:35 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f96097180sm1368324b6e.13.2026.12.09.03.18.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:18:35 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: thierry.reding@kernel.org, will@kernel.org, joro@8bytes.org,
        robin.clark@oss.qualcomm.com, konrad.dybcio@oss.qualcomm.com,
        dmitry.baryshkov@oss.qualcomm.com
Cc: vdumpa@nvidia.com, robin.murphy@arm.com, m.szyprowski@samsung.com,
        sibi.sankar@oss.qualcomm.com, linux-tegra@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH] iommu/arm-smmu: Zero the extended implementation structure
Date: Wed,  9 Dec 2026 03:18:24 -0800
Message-Id: <20261209111824.3059787-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b19390c cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=MvQxESXISQyttu3FnhAA:9 a=efpaJB4zofY2dbm2aIRb:22
X-Proofpoint-ORIG-GUID: ui6v7FBCCCKoYG65eE9z8QhNd2gXCVHR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfXwKrPaAq8VJJ4
 Q7ut+8j6Wbe0tlQZ0ao9VGr+dBOqulEQK6LUy8XCI5boYUZmUU0lEPTcbXxTJF0E8jzaL/eNfiT
 oCnxaS4kC72ENqi02En0myxFJoWJHr8tWFsJoYX8euwq0Ttc6Nn93of5awG3CRFx/isuQr9qt53
 NqF1PRUcbbOtGfmx1gLQJodILrzvDeQ1tNTa4pwAqL7ifwTRxNS/Ok2jnBNE3t7L+hRyYW3iZSy
 65o2WPD0vPDlV1EL8tiRtX01WPacORQ5ZiJuWZ2kFvGBsXn86P4TbdLX2ZpOE59q+PyFzxQkNtZ
 E02ciRVMl9TRqc4/uBmUnErkbcMAhaNXH9Sj+eNkADV8roWXK4SNaAEY1gFJjCmt166+6Eso+GA
 MXmCly7aThZ0o4YVululX8Dj0TZTf9+vBEXEOqMSn4z4wZEbv4PaN+OuYInXEkpixPSsX4+fUID
 xtdWLD0bYq3OTI3ofNQ==
X-Proofpoint-GUID: ui6v7FBCCCKoYG65eE9z8QhNd2gXCVHR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX+sS3/2JpA012
 ij9suNY75eNFSZVACjEJgI2MXyhHPKuWNb0hXxUMgoF4fMe5tEoSC7kuwle28qMm5DgcMY7aiET
 FXpfSN+SYOiqa3ZCipj+pd8GW1ks16g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090041

arm_smmu_impl_init() implementations grow the arm_smmu_device that the
core driver allocated with devm_kzalloc() into a larger private
structure with devm_krealloc(dev, smmu, sizeof(*priv), GFP_KERNEL).
krealloc() semantics only preserve the old contents, the added bytes
are not cleared unless __GFP_ZERO is passed.

For the Qualcomm implementation this leaves bypass_quirk, bypass_cbndx
and stall_enabled uninitialised. bypass_quirk is only ever set, never
cleared, so stale slab contents can enable the S2CR bypass quirk on a
SoC that doesn't need it and rewrite every bypass/fault S2CR entry.
Garbage in stall_enabled can set CFCFG on arbitrary context banks.
Whether it triggers depends on the slab contents and size class slack,
and init_on_alloc=1 hides it.

Pass __GFP_ZERO so the new part of the structure starts zeroed. Do the
same for the NVIDIA implementation, which follows the same pattern.

Fixes: af9da91493e5 ("iommu/arm-smmu: Use new devm_krealloc()")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c | 3 ++-
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c   | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c b/drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c
index 2fce4f6d4e1b..818807e46cf1 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c
@@ -310,7 +310,8 @@ struct arm_smmu_device *nvidia_smmu_impl_init(struct arm_smmu_device *smmu)
 	struct platform_device *pdev = to_platform_device(dev);
 	unsigned int i;
 
-	nvidia_smmu = devm_krealloc(dev, smmu, sizeof(*nvidia_smmu), GFP_KERNEL);
+	nvidia_smmu = devm_krealloc(dev, smmu, sizeof(*nvidia_smmu),
+				    GFP_KERNEL | __GFP_ZERO);
 	if (!nvidia_smmu)
 		return ERR_PTR(-ENOMEM);
 
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 795e8ec7e8fa..a369d0a1578a 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -685,7 +685,8 @@ static struct arm_smmu_device *qcom_smmu_create(struct arm_smmu_device *smmu,
 		return ERR_PTR(dev_err_probe(smmu->dev, -EPROBE_DEFER,
 			"qcom_scm not ready\n"));
 
-	qsmmu = devm_krealloc(smmu->dev, smmu, sizeof(*qsmmu), GFP_KERNEL);
+	qsmmu = devm_krealloc(smmu->dev, smmu, sizeof(*qsmmu),
+			      GFP_KERNEL | __GFP_ZERO);
 	if (!qsmmu)
 		return ERR_PTR(-ENOMEM);
 
-- 
2.34.1

