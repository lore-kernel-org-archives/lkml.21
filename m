Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599391;
	b=JggD85Q3iymkPnTNG+LvJpbDkYH2fCX6Sapk/sD4aVLcZqF/9OaU7pq/cBSDEA8Y1e/6
	 g6a3aDhm7DZdKn9Qwr8c6RYYFta7NWQRt3B4eYndj6gzo478HgF1nEe2tMhVKi6G+m0fw
	 FGPlSIFLC4dj7iLiMqNCo5d0OxhRG6Q64PSGkQiqBp+TkV2ts8i3Ztoc/h0WmELzA/o0L
	 p2yDLH/UOZ01x3M89z9nZ/Lisbhe/6Iu/ZliU78TIrkZcxQ/zvlWodi9zIpxwFgfWLUl7
	 2FdXeXKgW+m5GFJDC228/CYBIj0rkanHVKzd4mec4it+l7aX5cGyKohIaHyoPaICDFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599391;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=;
	b=azRmqh119XZRDQEOyGol/I3uZiu/fkJq/kcVHLKgZ6NV1EjyX5dLGtVIui+6CIulkiUx
	 y2tiuIGABMkrnc3ElJChyQNSRjqFMtSzlqZhta5jyTXNPUhnNde4hlipU8FMkM8NqJkiU
	 0bNqql/cl2ZcKjCunWh7sSh9rf/4QIuDLt/8vwDmIJIx/ap90jCVq9NpQOm3U3Rou/pOu
	 S0QwfxSmZp+lp5uoPb4refd+LwngF5WHWkZ2lk1BVVuEZSGUR4+j84HteZ+FveeJ2X26C
	 u2+qpRzBIu7w43njFTvLkIRJ4nZWDUzwd50zv2zNYTYGIgmlPXRz7RkvRaK/Ept3TDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nTxOuAzm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ijrmsm3e;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DEDF606A688
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DEDF606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nTxOuAzm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ijrmsm3e
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfmei3460788
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:09:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=; b=nTxOuAzmBhwP3msm
	z9ebQIPTpdZbJE0M3vzREKazflgLl3SVXqBZnshsyw2ewigIpk6qgSEH7RV7iqrt
	r1Pv91ndHZa+jVynJ591uxoAXGxllw1qzt+L/mKFXZLv0SkFQTI79bIg3bEm4phE
	Te5w25qJEf/LdWK4J8k/0QTFeHXVu0FE2aXICkpfiHJkRMlBSUD2v+mOGqk5ikSU
	A+X89nrbDjB6LrmUw65w7y7vEuYtHjfVDsjYdhDOFCINORRCS1aboYx6+KtUGIa9
	Kd66izjnqkyn88mUezyWHseSSSdzTMJVXrJtpKDYSfCqzl15PfQqndvpHqwRZtyx
	a1SyJQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb9m9h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:09:47 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so2343155a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:09:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599387; x=1798204187; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=;
        b=Ijrmsm3e7C6JczHq9FBv0kJT9BTeDLkLzVTJWqKXmqnpa56tbtq/oo5LQOHMeve6Lz
         UYjjgcCRXXH8skcowG4pCStmL6OxcUmbnolCDhZcdUSI0UbiQxez82x/IlzT8j3YGeQ4
         7w4UzT0zcZxCOZl1zAslL+0hMUO9V3PiyCqY26IBFEGW7GEPegy2qrtxtSoL9RwefJCw
         wWlqMdUUzOnDm1AeTDwcvcXU75mCcgdzasrc9f9gQzg9M8JbfKd1Aq0v7Ivpt2BW5eQc
         cGAaPCQDFFIugt5Eda5FCa1ODdBFsrqMtgobwKo8ezHQnpoG7vBv5117Yt6amUwKbD81
         SOEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599387; x=1798204187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=;
        b=XKwwkcdlqLeEnkOvjUikoiMpf5k+Lh3FN/SzFcXJlM1kJ/wJjKy1GlIhHQOtOMNG6P
         AhefgStp6VhJ6dyAfJci4ykHiM3GfPX+9UtOfIdpuE5TzNNlq3pr8lb6YjGoOOvDZPEj
         Vq99bMLsnzx/LMPg1mDwznEMCwE4GJAhs/7AW69FTLR8VAM/5l0qQVS8KctURmQJzCTQ
         2DgizN/QX1sMmrK2Fy4irv2QTww8u+WCuT43Tw46siRoCB1oupWrFfCV1hWvAl/XORbo
         doZVB+rGKyxNiCfqMEcZLDD+6nvkfd6s5spKiZx+HrCB9q2dTsecjs5Emw5MoRjfZR1m
         okjQ==
X-Forwarded-Encrypted: i=1; AL+hErEIi/GGCgOF1im5Q2har9f9if+hYriQy/NkMOHEIYPoV/ukAo/0yaPdH04gc7az+SswCWi1ZQC3pIMnUl8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBjg6Ue1NNf11ZTnQB+9yO/MUct26738B6q/GQgC2aKiG3yLP7
	wh6aMjhgbEnbAvXB2l2l3tIwlJTjUZmIskaqBdAgpg1HgSEbS1t737mblc+vIXO1SXpXYJO+de5
	17degdjzOLLs8Kp4vUFvckhYjV1OxQ+yPzUPmIoyJW50eMv35+/Ajziqz7nAUVWZrkMo=
X-Gm-Gg: AZFdTZf8dYFA3qhkHbqeYz+UajDanZN3T5AuUOortCz/rM6iqajHMuFFO9FsXhlIia6
	DchkcXNH13KUYVA3CmzxHZlBf6Xxi7bJBTWO/7ZmhNuh1FWlgWpkYEPeXI9sVXRGLP54M2WmxF4
	5QaSesh38VZwhMwSmQAom9goARny17cGVVOrTaS8t8Sxuprjd0y28HpuhK2kAs95IL5C1RnnSos
	1PdlYCr0Foxa4F1kg65NZLXsaDWCaExqRdxIGhFiQn+w/NkoGUlBCpCnm9Id2YS6kq0UzzfCnCc
	dmGVjLXKwtJWmp5rM2rzuiKm/edJMNe6bBQlAPJfs3JZcucT74oOu/GF2vNXVUYiK9IbpB3g8Cf
	uQwcTU+w1uJI+Y+octfFK2U1buBjHvGpDR2j8sp1nYtZonZp8VGX2XQ0kAQuMFixvgG/nAOfHP1
	glB0ll1tVTz/4=
X-Received: by 2002:a17:90b:3e87:b0:3b9:5cdf:e7ce with SMTP id 98e67ed59e1d1-3b9702e051bmr4137974a91.64.1797599386590;
        Fri, 18 Dec 2026 05:09:46 -0800 (PST)
X-Received: by 2002:a17:90b:3e87:b0:3b9:5cdf:e7ce with SMTP id 98e67ed59e1d1-3b9702e051bmr4137946a91.64.1797599386063;
        Fri, 18 Dec 2026 05:09:46 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.09.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:09:45 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:38 +0530
Subject: [PATCH v7 07/10] drm/msm: mdss: Add support for MDSS on Nord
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
Message-Id: <20261218-nord-drv-dt-v7-7-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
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
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=1045;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=S2IQev/pwLj8ujwj5XozVkaYXQb5Pez+20V6ymVyKiY=;
 b=CrdCTINmJ7GhVO7PvJdC7OZeJSFAW/r2eJz3zFQh6jOREDarg2KPdIKJhPMfd3ZgKktm+RAmh
 QQK7oYWwNupDwW79SU7PS5l5rOzdWoLUV+dh9Wb6RSqhF8MAQyxTUou
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: ysq3-3Mu-lZV7w-M9GS8r_URlO6yI5Ex
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX1xt8gpBGPPDU
 BiaceyMWU57tChODzpK9coHRH3xKtYUnD2zgqgSF2It7upLiYA19ZaRP5nmGmxKGQw3RhZMX4jf
 KnlW4LBvilqvAs/umrOM2n5YW2KVGIc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX2O8zM9goIAcd
 6qoOsAerVX7abGSPsibE2IyOD6LExhjhW+FjJn9Pb78/kapu9VlnbxFEWSEkwWA/Df38nN8YGVt
 HB5YhLFogQN+Y8LdJILW8P1UOHS0+nJYdd05Ww5tF43PlxH3EJw34lB5Rl4N4eCwtfuhvEB3dLq
 ZIHpNuteWnaUDyp4AHuMvxrt5KhlQfBNPSgdHGQKCCoPqU4oG/BKE/Ojtna/qRCN2jNFl5/HMkR
 KJ7gXkJPbU1hsQE5dRhuGws/gFOh33bg2R8uUhmk98oSqAU6roMkGZw5Z5yWpCUDBDHE0PLtz+P
 9bWxaPeDMZoo/Nf0FIjgJvxC26B/ZkIlJXrua4GNADdxTDpg9hlpvywsTX8Ztk2Oen3zrciT0sr
 d524E9fxcCxN//unXmnOV0qfUcgpBMo1T+GSyKEnXnwoDb4Lh2PoSnRwb5GW46qScPwHH0ExACQ
 vDG7OiAT6f96U/g9cjQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25309b cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=ikCT10dxFQO67KJDykEA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: ysq3-3Mu-lZV7w-M9GS8r_URlO6yI5Ex
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180052

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Add Mobile Display Subsystem (MDSS) support for the Nord
platform.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_mdss.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/msm_mdss.c b/drivers/gpu/drm/msm/msm_mdss.c
index 8097e8f9144e..9d8a274f7556 100644
--- a/drivers/gpu/drm/msm/msm_mdss.c
+++ b/drivers/gpu/drm/msm/msm_mdss.c
@@ -547,6 +547,7 @@ static const struct of_device_id mdss_dt_match[] = {
 	{ .compatible = "qcom,kaanapali-mdss", .data = &data_57k },
 	{ .compatible = "qcom,milos-mdss", .data = &data_14k },
 	{ .compatible = "qcom,msm8998-mdss", .data = &data_76k8 },
+	{ .compatible = "qcom,nord-mdss", .data = &data_57k },
 	{ .compatible = "qcom,qcm2290-mdss", .data = &data_76k8 },
 	{ .compatible = "qcom,qcs8300-mdss", .data = &data_74k },
 	{ .compatible = "qcom,sa8775p-mdss", .data = &data_74k },

-- 
2.34.1

