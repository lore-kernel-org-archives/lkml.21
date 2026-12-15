Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318809;
	b=JlRABivqkcK8rOugxggtpUZdD1EbAXt90oJBoOSKKYziBXRTtGYklHXnFXM6gEIaKZPz
	 04NTJRXsoAycUi8vlZKtojQVzZxYVX/fSddRQHZZ4Yi7Z4NRfgptmEM0HEnGsz9aeG06g
	 b8FuM8CjCs59htAkUVTYowXHhkrWZlCbRh/lhdk9Y2pdqER2YLm6X7aUHwa8khvWxZcHU
	 S7Y014uHZZTsVCI7mt8PGw6D58N42k7WrrRoTcgg5xWp7wxCAlpHX5qHx+lj5FVqsnXlI
	 zzF97xbu1YZG+zZ+nXhFn5Je4721TBOie5LaeUDzGQTCC18KZBDJ/fIENXVFTGPRUuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318809;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tZgNQrMrzCr0IqPxlfvOmWtDB2DDmjzbFtkr3CkmWDA=;
	b=amSZ5KyJ4oCJnzJh8y9BIVm4p5Eo96hG0tD38EzBMghwdEqgLt9QUhdIgieJTudvPl+u
	 D809ar55yE0xb7Hecsy9ifyi+CCVIdjx9EBrKejNTEfbTIV8R+5qfv25ctkShsUwjwKuP
	 M62ENmtQvMwi5F14wcduoF6cfyVZoOg4nTodFZ3yoR2KukAUfOOXg4oVXf7SiFzCvTcbG
	 yyDSx1hpbCOXgT+7EJPLBhGGFapMY8xVMO+mctBiopgaHYqoXRBOYw4HE9Or+mjxs7T5g
	 I+dzqEdZctgfXZgfOhcbwgmgAXKF+Q6Rtpv4Qth1eTqBt4cMoX/ktEAuWYZnoNAlGyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dLE0E8JA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UsdBg3xn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A48606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:13:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8A48606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dLE0E8JA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UsdBg3xn
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4tl4S1465253
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:13:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tZgNQrMrzCr0IqPxlfvOmWtDB2DDmjzbFtkr3CkmWDA=; b=dLE0E8JAomKFSc6E
	mnIPCaoNWjZ6vKPyDSI10jl0bttxeDj/5xQTVskLnFnEMm1rvcUon4148c2Xek1y
	J2UM75yGl7wCPyTDdrfItetJ4Aevt2FJJg3LCj/l63YkbjkqxkrbF03PXLzYmT05
	wuqec4NPQ/wDJNEzfFKQ83JEK3CXknws/o3sfR5Jr2JjH5LSm/+l/f7U5viv9IIA
	y9zAXOJ2HVgheHPNXDzF48r7puhKRoJ0jA8bniwGND9NoIY9lSrJKJThQodWrWN7
	jnlP5rg8QygsMHVg4QX1wTb+yUtWB9e9JTA6inKzLSNk/ocf65Uy2guonyw5Rh9C
	21LJpQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy40f6x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:13:27 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2edd25534afso6201255ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:13:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797318807; x=1797923607; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZgNQrMrzCr0IqPxlfvOmWtDB2DDmjzbFtkr3CkmWDA=;
        b=UsdBg3xnHDiOw8MPTBfJf/Wcq4C21HyMyvkqB5+KMKuvXnu7tmh2WNWUk3n/8x9jQx
         kLMFpmfW9b49R+ca9lS4N8lVBNhGed2GWqsry5bD7UxNffMR5kQmy7VDIHWR35zzXnck
         SVqMcigHqxrXmf5FATl20VAScpU197DEzx773NZLZUNYZCs64AOtBr4j0XZrwKmVh1Fr
         L4PFlGmCd+usMY317S6Q1jk0odQrDwkkYFAIGtjrciQAi/1p6u14R3HNKoqShIn+LszY
         ionxJurHsKxfGLMWwesXLHtRTczdQc2xgT07VH4dfMrFN3X9VHt/h0aM/peODeW8j4jN
         7FwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797318807; x=1797923607;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tZgNQrMrzCr0IqPxlfvOmWtDB2DDmjzbFtkr3CkmWDA=;
        b=SYCZGemqlSkAHi6Jb5dQ9GJwwr6kJKSNvaMAi9n8zzeIt/Jq08UkaIQmp2EzCHhK79
         jwy5bZNeEitSkmhxFd9P9hLbpzxyhjBf4qSyE8SvgQ8yvmV8UNo63wz6xNtjHqqtESio
         id1gZ9RXVGixqSnDpV3ZWbD2Wh7Yz3Q/JWsaBE378hhbrpsU3+3xq2RpaLQVLIdRrlae
         WuJtvAXmel2ajWdjqW0gSgB5WCAwIKKnu5uybR+tn/rp7DOY0ixsT2E8CgdTYRCfpbnC
         RyWbkwOA85euQElGx+NbriuRJeuvqGaTICvmb6AyV7sJw2GkJu73ddOfK/aCtxgdAjrE
         R6Ng==
X-Forwarded-Encrypted: i=1; AL+hErGKIoGWm+lyWWL83XdRz1LweiPCswgjy2hDX3P1mkRedOcC/GziWRHxkJq5Gs2nsbdJ9tU7RrRud5G+ZkI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9/2qhCdNnjoJmp6RBBTotCV/T27AlbU32YZkwcqp5udKSj3rE
	IvY4EA4bS74v/LHqC0hzw5+XPWXtekFB5TzdXJr+vyr35th3g7tIqUwO4Y5frZSkGF3/cugpq7b
	Q3tIDxb822ny7jKlp9bl+HD58Cq9mC5sDuy/HmTt1PxNXCM/ISPwKMILYq6rENxkHAx4=
X-Gm-Gg: AZFdTZe3eWjZ52P1qUcWJUuVa2D7mUBzckggcDaUehdjyx5ITvtsMr7Xjxvr1zxRLUB
	4W42t7ZbIvN/mPS4Zs5V0ye9sNNaSSp4Jrx4QbtZqyqpjOKi2kQcgIczYzhnUcta++Ag9bJw5DN
	8vu18L3mO01CKv3uuoqvO5yH/yspTfr0DSAeBf07dflYRq3TyXtp8/HfEAvdAGnizFzUDXxGy8j
	U8fA2hsvuDiRo2dr5Rs5aPFlV16aiCSKnE3rUggtF5pgNkgx9asB1TBOTT76b/KIuphi5jkJjZ5
	e4QBCdsJgGHFDsuGmekS8o9oNUIryjN++1CET33d2U9jDlIGj+yP3oG98rzaybiCAkoHz/wvF3P
	DR7wDM+mVek2A+QrNv97D4JZ3QYWqbV4DW0ZB4LS+Ijqt7k/wyHxk4/C7MmUva2bO/d2fc0KOir
	eD
X-Received: by 2002:a17:90a:c093:b0:3b9:3abb:291e with SMTP id 98e67ed59e1d1-3b93abb2a9bmr230180a91.53.1797318806819;
        Mon, 14 Dec 2026 23:13:26 -0800 (PST)
X-Received: by 2002:a17:90a:c093:b0:3b9:3abb:291e with SMTP id 98e67ed59e1d1-3b93abb2a9bmr230154a91.53.1797318806314;
        Mon, 14 Dec 2026 23:13:26 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm1995588a91.16.2026.12.14.23.13.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:13:25 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:42:45 +0530
Subject: [PATCH v3 3/4] arm64: defconfig: Enable the Parade PS195 bridge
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
Message-Id: <20261215-mahua-hdmi-v3-3-be6111fdcc8e@oss.qualcomm.com>
References: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
In-Reply-To: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Andrzej Hajda <andrzej.hajda@intel.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jonas Karlman <jonas@kwiboo.se>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797318777; l=836;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=FKxQX7UeDzLha6qL3jpfzYSb6NRxwfKHXYHCtkutfMY=;
 b=ZOmfNTUecfnbHHl0i4tpCFvGZ3FicM6Of+Q9yQ/jdFi7r19tiD1WUnkc3XsX/zFttJhQoGNBV
 pZJB1HeA9jeB9KNV7lacKU3x2xcTmj4DpDg2mVWnk74zpbeGTPd+kNf
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b20e897 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=9THlnupo0N1hDek0eNUA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: _T0yCjjGvgC25YXJgrWpd5swixIVZ7rr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX4v++tmXnolBQ
 b2gBRrkWfhOHdpe7zAkq75zVwLT/s96FT/bZZ57fMgwZ4zrFXsz+t4Hjdiw2XkgfXuWO7yahrfI
 7etUSrmslhB8KLlExN/DJ5dLNG2BRwPXBKIq+abl6FQ45FkNDWvuuehXuGeuW1VF1bRjtjPzulR
 moAiww1fT/4+pz+eKlS3kUHKtGC2Vo8VVBUcJlqjgGKu/vnTMmzanlz5G5ZpXIrSMOJx990bJZC
 qFffUomHxdxbJ19kiCk0hTHMlBx18weJZ5XWJY9kb+FRzzr6pqRHLr3zQcZIkjvSxP+RAnpHdxO
 7vdVR8cDULKd41UXpH6megll1P4HxvmvHJoFufte8YoJPZ2YxFwyAs5kPf3mfcJgeCN9DpFNSmJ
 Iz56M96dGS7i4L6Dep7pZ5ydoA0FKEzSdx+PzniVXOtFzRPNP5JMw/WOLoXEP6YN1s3QljYZFjo
 uOvfwK4sbk25PuGfyBw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX9fwW+vK6uOAa
 GTNr9aaVonja9oqmhxsU3aYHwMvH6btB3SYV9SwhsMP/zPqrEemOrIvMzv9DtKIbb4gKJlfdZWh
 +a9Y5RHl8xBhqEQgp/qXL8z5bp52WYY=
X-Proofpoint-GUID: _T0yCjjGvgC25YXJgrWpd5swixIVZ7rr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150028

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Enable the PS195 bridge driver as a module for HDMI output on
Qualcomm Glymur CRDs family (Glymur/Mahua/Kalambo).

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..45c82b7d59f2 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -994,6 +994,7 @@ CONFIG_DRM_LONTIUM_LT9611UXC=m
 CONFIG_DRM_LONTIUM_LT8713SX=m
 CONFIG_DRM_ITE_IT66121=m
 CONFIG_DRM_NWL_MIPI_DSI=m
+CONFIG_DRM_PARADE_PS195=m
 CONFIG_DRM_PARADE_PS8640=m
 CONFIG_DRM_SII902X=m
 CONFIG_DRM_SIMPLE_BRIDGE=m

-- 
2.34.1

