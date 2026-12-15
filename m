Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341600;
	b=SLgfZpZaQPklizCPA1dO3210RzbqNbKCAEfi9hIKfmxArfT5+On1niBY9FaaoInTg+DW
	 0OV9AzBPtGtS9K2B6M6KpX+2IE4N8Lr7Xa7t7oKU/I6weuyTW+MJQnJc+GH6OHVrZYDkE
	 1/snWLTca2XNrJ9ac1KEWF7J2ba+uPigYCN2zcGiKXhW68H43wljPoGs8b4uq4/Ga19R/
	 +NyCm/lNiWptk16uyH56UqFSf8xgtPz/N0eaDxXWQCwWkW3vh9Lg3XOc7dVUEeo/k6b8g
	 ZvNs0E9llFg16kUbRd9XkqZ/y9ccSWNOs1AlkRhV7A/qb2D94JK2hi9ZEGtaHOqpVkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341600;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Dx75q12K0H1sUtNvnkbkXIM4C1Lp59RzB23b6mkKKQs=;
	b=o5LGe4plPp3iNx4ZGmOzT7uVvqDdW2RREG/e4foDR6fc2oLiuOC3Vb+MiVm+Ef/Wz9X+
	 P7V6eX/DOxhh4XsjFGDvARQW+ZbPY1HDq9WUIDywzwAaWtPVieK1jNHXUiNE5hO46cgvM
	 3lm4XxxH8MXC7wi6aC7EvHhcUKJtz6tybmkCgmM4rvxTufNSERu+mLphy4yVpddMYZgkd
	 iuH7P9xPeJnoMiPmArl45RNBCosivAYVUbEIPZB3AuDrCNqLuP28EmTXV8Mul24AtaLdb
	 A38I6Z4uCVVKVWbvQm+AgqQEiB3utxqVw06crsY4Z4yjkm2ha3LzEjMZxspBrDbOxzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lr8Y39MT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QhC1164X;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9596E606A692
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9596E606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lr8Y39MT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QhC1164X
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD15Hf3191574
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:33:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Dx75q12K0H1sUtNvnkbkXIM4C1Lp59RzB23b6mkKKQs=; b=Lr8Y39MTLZ9Mdbzr
	c2TFy9zrX8SCDNvnFEYcUqWH2y54o3+4CYyNx26s7/pWtmNHpxpLAer53/CLMKmt
	7JFtL5NwZv6Oblp+rDJRAlqzImwQZITuu7H9qh7ovN64qocb0dv3PCIwqm+ztEgy
	VcRyR4XAtMPsbn0bitXjLkQHK8TIwQ6cCkx+zUQkZZQMFT+SXvLgmr5eLmGt8jq7
	ZizGKZHJK05aCRPZ5im20qzrWgSxNmRJCa8XOAKpKvKXR4Vejraql4LlbhtPK0DV
	tYfcz9o+JTGMSfPq9eYMscAcULiUmBcfLRG6Y6TLjwjmAwI4C7UU05G88BFQ1HZ1
	ySCwSA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e1knt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:33:19 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so718290b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341598; x=1797946398; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dx75q12K0H1sUtNvnkbkXIM4C1Lp59RzB23b6mkKKQs=;
        b=QhC1164Xt/0eACLeVrFC6opw7W5KvwKl2iv6o0gb6jV37sxUo80n2QqCwbIDBLbuks
         b0NDU+/jMkrEuCLgrXV4hUtjQfyYMtE0MN5YrshVz110DssJMNa6dvu79cJeGWhM5N2+
         nRcej39NZiX8jjbvf+d+WTQ2zcHHsfsD8OxFX/BgJu0UMtRvAnQ1kHf9qvbYMjLfZEx6
         on9gr//e3zuIrG7tgIuFTQ4XtsLA+n3I2mvZIk/twARzxEoEkm7/Cv8vEEy4lbVvP51d
         d+DBMbIWxCJ3sjzW6BWol2kbZxnZO2Bb90eM21vwPDe9sTSGKuE5FPe5oYayLw25Jww8
         WQVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341598; x=1797946398;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dx75q12K0H1sUtNvnkbkXIM4C1Lp59RzB23b6mkKKQs=;
        b=yZYz3Wc/OUgbjYU/zh9mVl38D1W5tiFcI5eB5ffs4HeAFLR3Tkp3CvkXYdAsb4dqS4
         y4u8N24JaYoV8HWayjClYoY/aX6CGdfwfbzTJPegHcu6J8TWeI4k8bEdkDaO959kEKmN
         GPoKyJwPRBANLTa2GpQNg0CQsDdoEUq3JXSmD3qgcmS0PRmMS6lJRm4Q0NCx3s3KLbv/
         wXCS//rVu4nBxXZ9ZmRuUsb79T/+OZutkJtldpryxI12w0A4VEk1OKX0pWLn/qsgOFXH
         B2/Uu6/Sd3lYd0IoTzVjdQcZsiwQQuxSPH8aS8qkE2tgSrTgaGIwQ/KxbqwJ+9cUf6+I
         RnYg==
X-Forwarded-Encrypted: i=1; AL+hErHTU/O4XBgqINDyN6qj8c5FY8B5lSSjIMfszQ6pCp99OPj6SXy4/+kZQ8jlI+/WXJkVC1SyQqRzpB8mTsw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeZJb0JJjBt5dLCoDXIaJq9/89jDB/lTCHGmwaC6Ed1fVCfiUb
	CxOP4+XjZlBpxeVHDhPfrLRDhzUT3UQwJo5UOS8DLWn61iB/vVjG8ugfbL7HUQ0bz6v1XYQL7xF
	ClSV6OqkKs6e+NNowxwULPEgvCmfdDSvVSbw4qBNPRcWd9sDg/TSFKlMsi5387A4bDNY=
X-Gm-Gg: AZFdTZcvfdc3QoU//3kx8CHDaLSxw+7X1xlU+ZoQ5lxNo6AhbnUGb4q35GTCwXs7Ohn
	TqaUIHW7807R76HI+/tt1+20GSINzFpl6unnGTXYhPd6EStxt5kkqzR9pHAhH8teYVFWe8xoaHQ
	ddknekhafnpoyLc1mx2xAxTj5TDhtNQsOEK2SOpkp5Mnyc30v0A2niHgV5vqCPzBTDoDuyN8xB7
	rS4xzDGNq7vFBONQMUtggaefoTKHJTkGPgLgltBJWec5Bp5GMCjLozw1jnVuiaYjRbUY2eIVidF
	1hi0ARwFz9LCRQwqHZP8DXQpzNnQJ/CtPDlbmXkxwcAmlyKU8Z9qWgv3fLvsh9KwnB/wX4NRDvX
	h/m5wAHogdpa4zjMVG0VARDVrjOx3j0YgwKH3vJuentnx9GVEhh+aJGe+UZ/3pmBRkJPXQszKzQ
	==
X-Received: by 2002:a05:6a00:1782:b0:8e2:aea0:116b with SMTP id d2e1a72fcca58-8e9eb780a51mr7917824b3a.58.1797341598111;
        Tue, 15 Dec 2026 05:33:18 -0800 (PST)
X-Received: by 2002:a05:6a00:1782:b0:8e2:aea0:116b with SMTP id d2e1a72fcca58-8e9eb780a51mr7917777b3a.58.1797341597586;
        Tue, 15 Dec 2026 05:33:17 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.33.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:33:17 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:30 +0530
Subject: [PATCH v2 05/17] drm/msm/a6xx: Clarify RPMH dependency vote
 variable names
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
Message-Id: <20261215-hawi-gpu-v2-5-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=2494;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=LVXR6kiK3zKzVeRRo7F32Q6QRFe+rbeU04EUN3Smws4=;
 b=Kf/iSoewHt4EKqywHBFkliWYxe8birXferlLgRVg53f5HKjnS/FZ0ug8wiGJsH+g6wrp/c3uh
 9fZh6PCLIq4D4JPh/hgOyEwIi9MN06CgW2d7ayq/N2/KZVmf8LDt3Wa
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXykU25p3erTQM
 Eqfs0onWzdJ7eKbnePTBvs53QLMFZohKoVHk5e1Cd10hSYV6kDEyFNN7WChwoB3PXkKpkVrmrZ4
 ddgLNapEK+WyHmcB+nTOD2CkgqaSa4Y=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b21419f cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=a0VKUS6qsCGvuuptfEYA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: yr9aT_Lx751iKDzFQVbsBfiQ-723ZHCc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX04xRYRmnYm5L
 +QitbHm/4rlltyCml34D232ttKYvkPNRRdV8eatTPRmAyReughC1nR88tL+C+YB6mr5t5h60NAF
 TPFG1+DtZMkeWSSCtUHZZvOwSimK+xBYTGiRZPC8SMpi6MDJiTTVfioRVjINFunFN9btwzMpFbq
 cHWQ64LXPBdPSefUKW2/RheMY18ChRtHAChIJKSeW51k9supD74uKjMMWJjJENwa7NWOVBt0Ouv
 Paq7ySDH1NEITqpWaz0/BpAAyU1ZzFz/sLozAJs0sVJpeBDewdzja0GGKKLt0m2b0CDA7LoYgsM
 zchJmzONE9V7mPfNrwR5qQDiCtngOpl5kWKe9G681M7o/HsuQctcRnrw/X9Jq/GoMxPs/qXqJJz
 MSMIcEWP8qjlSJmtvWQskC6SiFeysg==
X-Proofpoint-GUID: yr9aT_Lx751iKDzFQVbsBfiQ-723ZHCc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0 adultscore=0
 malwarescore=0 phishscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150053

Use mx_count, mx_index, gx_index and bx_index to make each rail's table
entry count and corner index explicit when building dependency votes.
This makes the complex dependency vote logic easier to follow.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 868026558112..f620b7d06578 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1832,9 +1832,9 @@ static int a6xx_gmu_rpmh_dep_votes_init(struct device *dev, u32 *votes,
 		unsigned long *freqs, int freqs_count)
 {
 	const u16 *mx, *gx = NULL, *gbx;
-	size_t count, gx_count = 0, gbx_count = 0;
+	size_t mx_count, gx_count = 0, gbx_count = 0;
 
-	mx = a6xx_gmu_rpmh_read_arc("mx.lvl", &count);
+	mx = a6xx_gmu_rpmh_read_arc("mx.lvl", &mx_count);
 	if (IS_ERR(mx))
 		return PTR_ERR(mx);
 
@@ -1863,31 +1863,31 @@ static int a6xx_gmu_rpmh_dep_votes_init(struct device *dev, u32 *votes,
 	/* Construct a vote for rest of the corners */
 	for (int i = 1; i < freqs_count; i++) {
 		unsigned int level = a6xx_gmu_get_arc_level(dev, freqs[i]);
-		int index = a6xx_gmu_rpmh_arc_index(dev, mx, count, level, true);
-		int bx;
+		int mx_index, gx_index, bx_index;
 
-		if (index < 0)
-			return index;
+		mx_index = a6xx_gmu_rpmh_arc_index(dev, mx, mx_count, level, true);
+		if (mx_index < 0)
+			return mx_index;
 
 		/* Construct the vote */
-		votes[i] = (0x3fff << 14) | (index << 8) | (0xff);
+		votes[i] = (0x3fff << 14) | (mx_index << 8) | (0xff);
 
 		if (!gbx)
 			continue;
 
-		index = a6xx_gmu_rpmh_arc_index(dev, gx, gx_count, level, false);
-		if (index < 0)
-			return index;
+		gx_index = a6xx_gmu_rpmh_arc_index(dev, gx, gx_count, level, false);
+		if (gx_index < 0)
+			return gx_index;
 
 		/*
 		 * Find the BX corner that satisfies that Gx level, falling
 		 * back to the highest BX corner if none is high enough.
 		 */
-		bx = a6xx_gmu_rpmh_arc_index(dev, gbx, gbx_count, gx[index], true);
-		if (bx < 0)
-			return bx;
+		bx_index = a6xx_gmu_rpmh_arc_index(dev, gbx, gbx_count, gx[gx_index], true);
+		if (bx_index < 0)
+			return bx_index;
 
-		FIELD_MODIFY(GMU_BX_MASK, &votes[i], bx);
+		FIELD_MODIFY(GMU_BX_MASK, &votes[i], bx_index);
 	}
 
 	return 0;

-- 
2.55.0

