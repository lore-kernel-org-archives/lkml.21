Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294260;
	b=K0fKJR1WFFilZOrCKgAiJQFRA9L8v6bYG3MmloyerfdXWzcI335XouNjV8R46IEs2F1I
	 UNm5A4yA53Qm32rE6jgEltvgwiB14/k0Qhhtey7U6WYRUhHjpqlmmM6yH/sZS1IJrBxnL
	 9xdIybHYhZPg7iuF1VIBiR7/UpEAne1+3VLB5CQustV10wdaIsIy+2xyJKOF58MMQhAZK
	 vz1z6qT686qSsnTybmjo41LxwvsgDjDdf3ayatxZQlk+oHl3XYHVjyI1csn2WCmyIFF1d
	 HX6CCv1y87qTcf3IsyLRRkXnTxQeZ0NIGx0tqSoRrHNsQ0K4hZQy0rhKUfzM1i1tdOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eiucA+wtjzHIfQz9RvwaXxBQzP8Dhf3ByqiqoY+aurM=;
	b=ugo1MgIq/UtdTturArhCaGdzwKF+bq6va2qECn9Erw9Ae4CRk319/BB2OpMAL/Y/8eV/
	 NQVAAgrRvrDTLU3Ov+x70K8NuYOGsN2xhYJA6Vn+b7xFp3b7Dg+jx/5rf3Wzau2Z20W2b
	 +2r8OO6t/8AHGMDV1m5npKAsX2fEcx4E4FWXIKtFUDohi/oRf96hCitonZTgjPbT/V74P
	 FxHQJq58D1sD5QlsOSWgtr8+OHwq01pQ7Ve2B+1tgtNvH7Huc8TE6qNz/P/fFNtQn9iEW
	 wJvHt1vByaUETjb2WZpYi/HzCRCrg0FCgcRwCZU8tXNQnDOAzg0obhaAOVyKp5SFXsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BwiKMoHR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cwt6lJMK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB28606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BB28606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BwiKMoHR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cwt6lJMK
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG8dx3965853
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 10:37:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eiucA+wtjzHIfQz9RvwaXxBQzP8Dhf3ByqiqoY+aurM=; b=BwiKMoHR6Gw09zrw
	qM60vFB48z2INA9+N4NSIBfoFZiDX+J1VC0WRdfiCkIQray9wHN6Yda1/SuTmaev
	2YXSfAUs4pbB06FGG+mVAUwVJTHurPIExI+JT53YWFV6bEZKddWBpCSolW1SYkCW
	Koy1bJP/XH1HgvJacr8Af5kOQaI3ZuQiXXxnkGO948xdRwTyiXr7Da1fDxMeGCvm
	KEPv1V1kGq6cyUrDirC70TQPHDJ0oGfDbZZv7f0bBFGfK6pNn9ZgdJ4XyDwIDMLq
	Dj+HRMUCUHW9kizBwv2GQRD9XLMX9eEVbqBnx+9lgoSQsheeYZRQ5XG9yZgv697a
	gHmazA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395h1n3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:37:39 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso8173100a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:37:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294259; x=1796899059; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eiucA+wtjzHIfQz9RvwaXxBQzP8Dhf3ByqiqoY+aurM=;
        b=Cwt6lJMKp0XrtX3J0Gy7lS0BJ2mZHaNhBEfYW+QaPEKoRTkqDhdBWrPuMEcSzXYgp/
         lugBx2D6iIg1ENlNCoHZBZoz26YxIl3wxvoWekCEeuOk7bRc8SpE9tLTIBGZDtfECtsc
         jh1IVBOqnDgywDimWfkp39tA1U2hedEBna471msx0LRgcUG5aJwpjDo2zj7quqgcStE6
         3egsnj1PkzmiIzaAc8Xj2I/X55+h4jfg1XK8V+CchZTA9Nc/qt3G63vN1sDxRVVnyvh5
         jvoxmSdYB7TSHJrhMSvm6kUB29dly6IhDBZebvReQ0E8XAr1W5ySSOFAzywa4+ctFLDN
         KfCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294259; x=1796899059;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eiucA+wtjzHIfQz9RvwaXxBQzP8Dhf3ByqiqoY+aurM=;
        b=Qj2pG1FyYhDvL9nBhIbYfFVd6Az+yivTc1ZQsphOL+gmeKguwi9IW5Yjy3iXnOTpfp
         kq+IGf7KFGTLeFonyjIKtIlzdd8chdsU3IOE0tXWlxBFkGwmlpt576MZFdie2XXfHsIq
         Y9/mUFN8VmdTcAGAs1dL6THW7WSzjMEGiAZ01B421nBvs4wm+iEBuxEM/MVmO6j39I1w
         T7LVRZfg+NLPUu288RvdQpLxeb3srh0GXy5pXbJ9cSXE7d+3g0pgbVJBSki1gcEJHg63
         7QuVH839OlJcSJ+GrkDTgoMbzGLohz8F9qOjfHKP0guJqeFDHSBirdjYHycNB4Uwy3O5
         Fzuw==
X-Forwarded-Encrypted: i=1; AL+hErHmQk1X1TJYJyEGkp86yzMG2tIJ4o7Jh650n+n9E6lQMce61Lnr5DeI+Fe7gF0gPtnJi6iyI4Oesk4C/rs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HLJ+5oVIjLxDb0bqf2uvbWw1VuC/cdPOQGR+8q/WRHeqMbi/O
	2v7H6qx5IZ7vUptkY8JNx1vQ8dCXOYqWIQXRsyum3upzqWCwlJ7xSt54NPnz61Rv4Tthl26sIif
	s3j1tIm3/g6t+4ZoOLIPSEXRu/Yt5laAU/eOiFuHizrqNqn14280rJkFpi0TnwuhMeB4=
X-Gm-Gg: AZFdTZel+d+zQfFdoaUdGW634tjF9hQtXHk1HSH5UM9aBXfVxRvKhvpowcHmsTlyxvB
	/HdxXs6FtWCBwMx46I7oVan/hNx7Kmez7ZILRz0A6Q+kcBWEDfwfZmJIJL9g4rwFDBjq4toyRkR
	QvsiGC5WKPV7r4AK/n0I3c+HlKrcbjXLE8e6QD1KmzOFEyAY0gQBF5oNHyCD4aKoZeOQCXKZYRC
	4n9qwWGQuVRIdbOXS7lTcfoMeHp6b363/R5XQoSsH9yLIMBZoZh4K09oiXzepeg3nErpe2nA0uL
	3PmJdZJLZy6UniMA4i3zrY813UtI8VYHSUJtNPfngUtwIDxzq73mSjdjYFSBejPO4v4zJecpvWB
	Em8mkZQhwTV2UOz+D8LpP0UlA8iR3uKGfbePm9bnUTwGvgk1gUi0kaOVv8qe2IfUAUwy39FbAV+
	qr
X-Received: by 2002:a05:6a20:6a08:b0:3f9:3f64:9b9f with SMTP id adf61e73a8af0-4014d2549c0mr51207308637.25.1796294259261;
        Thu, 03 Dec 2026 02:37:39 -0800 (PST)
X-Received: by 2002:a05:6a20:6a08:b0:3f9:3f64:9b9f with SMTP id adf61e73a8af0-4014d2549c0mr51207273637.25.1796294258765;
        Thu, 03 Dec 2026 02:37:38 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:37:38 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 16:06:17 +0530
Subject: [PATCH v4 07/10] drm/msm: mdss: Add support for MDSS on Nord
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
Message-Id: <20261203-nord-drv-dt-v4-7-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
In-Reply-To: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=978;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=cUv9ygkqVGKsKi0AqbVOUesQJiSTwCdwgeTcXPt+zc0=;
 b=NQHFvP1IG1bFL0Vvtib/Hu8YSzOKENdvRKzrL+EiVtZj18pcHaMi82ycIvTfqbKfkczC6nND/
 KOiJcNn4qJiAYydK24cxL4zjbOqvpYVPGAXhfSIUz+Zirf79bXXxmg7
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b114673 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=ikCT10dxFQO67KJDykEA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX9DrLgx8pEtC+
 LmEPYpg1DkA5gUGoDtAHZxxJcrlBgY7+kle3DEO7/I/TvaXrA1lYcJGRdadAKp7ep71fbH50guq
 /E0hmIZq6ZubluWuCXXFkb8Kryg8BymV2sYfL2Gqv/wpapIESVJHpf5wt/Erks3GOAV5aDJRbkI
 xzF+fGFO/iE//TWCI6UQzbSWj0sV0nhAkSZ4/ItMV/sMSVqhg1D5lil9YFB11GplG1UjSkVT5BW
 oVpZT/S0c2rWWRsfg0YGkGBic6ZaQdypHN/yvYZlQYnsaB/lasSYTOlaMyRzBVcZ8PqDaGenEJN
 7FUdsgUmcnsUyDCJhWx7/OJ+tNBgmTFs/pp3GQgeVFxB2XOxpiG3TBc4tmDoF0oJjJjbQ7KfFA6
 2kmiUPhjSRV3vlmIiNLUyWq0xCGm2swmqetCA1WxT/Bu0o4rJEzt/2wc2EOBjYhkBlaNu4aRD71
 nQEAIIPEcyep0Yq7JHQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfXxJ2ziVhtpopb
 zZ7VjDakZGboPULIIjhjJTGtoGAbyOe6jO9nF9CRYNwgAR64OywO9YoPbfU8vNTFii8IGP4XFGb
 RbkXY94Ijz/aC9iJKYjs9/BgQtEnCyE=
X-Proofpoint-ORIG-GUID: B-3Z5JdFbr4OBOD0Te7qqjC-VLv0Zq3e
X-Proofpoint-GUID: B-3Z5JdFbr4OBOD0Te7qqjC-VLv0Zq3e
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030042

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Add Mobile Display Subsystem (MDSS) support for the Nord
platform.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_mdss.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/msm_mdss.c b/drivers/gpu/drm/msm/msm_mdss.c
index 9087c4b290db..90bcc8c28dc2 100644
--- a/drivers/gpu/drm/msm/msm_mdss.c
+++ b/drivers/gpu/drm/msm/msm_mdss.c
@@ -531,6 +531,7 @@ static const struct of_device_id mdss_dt_match[] = {
 	{ .compatible = "qcom,kaanapali-mdss", .data = &data_57k },
 	{ .compatible = "qcom,milos-mdss", .data = &data_14k },
 	{ .compatible = "qcom,msm8998-mdss", .data = &data_76k8 },
+	{ .compatible = "qcom,nord-mdss", .data = &data_57k },
 	{ .compatible = "qcom,qcm2290-mdss", .data = &data_76k8 },
 	{ .compatible = "qcom,qcs8300-mdss", .data = &data_74k },
 	{ .compatible = "qcom,sa8775p-mdss", .data = &data_74k },

-- 
2.34.1

