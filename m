Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839637;
	b=3vA+Cyn0V6QkAfkuverdRvlD+715np89F2QOnMYYbe0D6mZwZReYTH1M5VM4W/PCqYPp
	 Z/iEM4lCT9zvhT+9OGG4kfFVoDDg1jGQ8LaFDsituhrD3pNe1oF1jX7JlHlb7uSBsEsL1
	 XVLCIk1Ahq/JnXB9VIwRp3ke8eSj4wiwOtkSMIYXUJEkj2fM65D6sR5cFM36ciPl6va5G
	 CDkpuhbNGAyfbzxvkhExCmNKCXF1lXi4s28srj/cPrutEdlNnfyg5OjAdMaZN9HVWU3dy
	 ZL6BCGMWlOvJq5cLhDDQs987UpjzNfZJVkJNUrFISOqBEXa0+RBEogZPc74ajO7TuQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839637;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0xDYdAd7wcd2ARbZuTMsQfcIA0MurKbuzgWEpZibykg=;
	b=OrxTAYjKXoVDQ3YnqhYuPtgIwRLvAzb/gRr+o0MGPQZ3Lo2UmgxTtqSxMINU+qzez7Li
	 ICwtfozvvkiaZIe48nbg1Pv23FscPye6ZVF6gb7R3lqpBdCvUsZWK5rBtxr3gEZ1lXpWF
	 WGGO7Z/Bs6/q7wg2JqL9xzHUBIoj435rglpMf7ao6s4DzVKW1ehnUv3TMVgDalRT35K9g
	 d6bIccpFokPGsXyT6Jk5hVV5tQezthNusF/kCLC+Hu+FpzTnKpKZE5cffxaRFxXW3MTVm
	 rS3ImuWInWLH/BoVy8vIZ6sJCNo5bQFwZnfWpd8ILrgdbH1xS+kL+XSZfbD4lgqoDKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tk6Drg1G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SkoxrO9K;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD94E606A68C
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD94E606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tk6Drg1G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SkoxrO9K
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pgG9530500
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0xDYdAd7wcd2ARbZuTMsQfcIA0MurKbuzgWEpZibykg=; b=Tk6Drg1GN1PxVczd
	27dsMboQs4M0qWHc0ohQsY1M/pbBL44i3hbwor7pPKWdXbVP3EITUQRkwb4KB6wx
	Qx3tsYNbS7btq5KyqHWfE9ezzWHU7QcMYBWd4E8om5ER0Ze3KDPSbFtqKgCljNsa
	ocwby2KN9AVoko49xXFgHzjXCJUc9H65K9aLWcx7y9jeJWg7R/XyPM2xLiERvo/M
	oSFrtgSw2RXW85RwGz4Xqs9KK9nhjXdb5NeHYRKJJc7HEzQ7147h8TJ148hyuPIR
	dSM3xKRpoe3z7gyX9DHWlEKR4P9v0P3OFQwfMnRii89xXaAvQPKpQvONExj3PE/x
	TxxWKA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rg76e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:56 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so2981778a91.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797839635; x=1798444435; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0xDYdAd7wcd2ARbZuTMsQfcIA0MurKbuzgWEpZibykg=;
        b=SkoxrO9K1lkf964IyIEG9HxG/Qps5ut05XfD+/Fo2Rj6mueMPYv3I6ta5QKyYi0doF
         oIeh9yVFszc+wxarnwnCDHm4cPrvvuMaX4oNBPVLplzuwuiqeESZAIHeesvy68W8XWOD
         blSHYUtrcSdWH4f1UZSFqJd13cl8xEzOPggeT+iPH9fpyACNn+31A80M9e7nHXLxpkyq
         B8C+HzTL3apbH1fS1YyeZBOuwSBqXGf0yVhuLIPpGIViUnKOdsyKfuOrIRZvaJoQBgAL
         UIpkEj5m0k9B2n82CNomO4ZtxNv+s/n5oqbXYu/kbkxaNSqrDq3Xrbqkw5tsCvybvTWn
         HrpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839635; x=1798444435;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0xDYdAd7wcd2ARbZuTMsQfcIA0MurKbuzgWEpZibykg=;
        b=yGGfsEcBKvrniQjY065gTjQORiZr19qpFvO+AXNmiFVd05EQiLacBFPA2kpKxC7d+7
         afwriMsnuoRYFxi1nEg42Bi0EsAc9rtfriszIpiX4wJEWfKF6fv0Vl+E3baQvB6z9jDA
         Jtvs76b2slufCE2C2CGfVkbfoEMgTsofJeYGYocOjDDNFdjVHBgi0cE/3+I1rTv9GjUZ
         mA6aNV1IZQu+YKFnxOduUFmjsJbcZC/0fu8Q+Ha26orHcm3tRL47BmnEtyHXupfyCkvS
         2WJkpj0/KukY56wOGbCGKfLalldbqksuRmMP+4Mk4SOTRwD0tw+KNA/9jfOp8LO4WuC1
         lsjg==
X-Forwarded-Encrypted: i=1; AL+hErGr+F9NLH2FZk+f3mwQTN+hCSqhKKeKvohSMF20TJ0MmIoS0nL1uNm+PvusL5CwyOz2Uw8rSqsmQQYvM1E=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/h2Ze2dJjoiP9MKZrkmT9t2khcANc5tBqdBLMvBjwfCMXCFa9
	8PGVkPeAR7zSANRvacBtFDk5tDOEyUXMYTLrFYDn5J0fGrO849Ath8qeDmXMBzXZVJylD730fPA
	iqmhrGDZJi3btRhPQjpejeInY+pnBQtxW/RuRq5EEENR1H7xb8La7zbKgcBaq7NjCy/E1VOuffw
	gx5Q==
X-Gm-Gg: AZFdTZdUmuIzZAcWSUx5G8txFL92yqI2hCrwPnBeu4H1HBAlXRdRciizFGsJ9LA9y/5
	0Pz1zPwTuoDNDpputSp1zApTUiQuPUAC7hz6Tj3+ohbFGS94WLaiW7Xqgr/UuHDXgzy/jX1P0Uh
	Z12Gushy7LQa/zU6eeAevavqcEu3iVUIXuYKTc53BpRncv3sCXHrRRLH1a/tdpFuQHieOyCwqlu
	xwWqQ8dgLXoj8LcNaqj+UaPBFbxwOaj/uF33PUbkFt4dRIAbBOWiDDFfBj8sg+7nMGJQi88gVH4
	7RTV/q6B+YyX3VUb7P9lyGIEQ+e/b6Y7H6ZKQAT0yPycjID12Q4X/UiwfEfWJLhfkGhc5NnN/Oi
	Tp8EhnXwBZoPBt/UIXmsN2kCrm3Qm/ZES2/mM35S+kyYA6lLd6S109+1AvG3NEuY2K5iX00yCmP
	vj1DkldkAOSBQ7t2Sj
X-Received: by 2002:a17:90a:e7c5:b0:3b0:9cc6:62c1 with SMTP id 98e67ed59e1d1-3b9b6a7afdemr5150917a91.63.1797839635290;
        Sun, 20 Dec 2026 23:53:55 -0800 (PST)
X-Received: by 2002:a17:90a:e7c5:b0:3b0:9cc6:62c1 with SMTP id 98e67ed59e1d1-3b9b6a7afdemr5150896a91.63.1797839634805;
        Sun, 20 Dec 2026 23:53:54 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm10137486a91.16.2026.12.20.23.53.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:54 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:53:16 +0800
Subject: [PATCH v2 3/3] phy: qcom: sgmii-eth-scmi: add SA8797P support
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
Message-Id: <20261221-qcom-sgmii-scmi-sa8797p-v2-3-f018169fd1ae@oss.qualcomm.com>
References: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
In-Reply-To: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        bartosz.golaszewski@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, Jichao Zhu <jichao.zhu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839616; l=5356;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=v+lEA6KgQCVoYbbLgJj1NXDIRzrvZIyoktOYnGgnumI=;
 b=a8jsgyCJNUozU821v0A+DaUSXBAcG55cdRhpobFBpevIhzGLzNzM9LI4t8gY+IU+R89yOcVUd
 KzVDUr3tN/aBTQU87E9LNIAo6YePUchxGg7pGoWSxQigUwkF/LO9ed8
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX0ddnnG3KYpER
 2nf7KrKgIuQKVQ1fAvvuIt78S8dG8WWt6F7RDWV08Nt2gTRkuYxbdWxcYGsYcOfnVRLRxxTwLuP
 Wz4D3XMzttLC7nCLIAZaTqkeHU0yiLpwvnjurzB3PUZre7wR37EnxN+cNTvazn5uMWQNJX2H/mA
 czNZSGyh9de3QMRAvdWyH7B5EnDLxWTOiB7vNELHJNHpggZxvKf5oRLI7+V571aYzJ+2Sm7Uh2c
 iCl8uMIa7HZMQzFilLFAW85fVGp2d3EoUzT8jBOUY0AE8RjA5x5bT/Z2f20hogoj42KlhwlnC8m
 wTMJJqap/aFVK038wk0PZShQWQFF+QOf714vC8Gc3ae/ojX9B5mgBsc9SwbByYXPt0FT+YXKkxr
 X6NIlREbX1i0UHSP+Sf6x7H3vxGrEUBs+8L1hLRt3xD32AI4M2XHMU2ZboMR9knXs5Sh7m6i8Oo
 i5lBmQkSOIFRuAVK0+g==
X-Proofpoint-GUID: bVThESCrALiug4wCvymaNbAPCsaZlYLc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX10J28lpbw5dh
 uUof1Cpb0UiXQrzZRlWCsJ+KpDtYmtHE4VprOG8UJYay2bMzvAe7Y9DLTfwUdu3G9KViFV7z8hJ
 5SAHspvauPUoz0lOFRkV3XgfeadnI3Q=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b28db14 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=q3DNzBO8ZRoM_QPTYHkA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: bVThESCrALiug4wCvymaNbAPCsaZlYLc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210022

SA8797P supports only 5GBASE-R, USXGMII and 10GBASE-R. It has two
SerDes performance domains: "serdes-5g" for 5GBASE-R and "serdes" for
USXGMII and 10GBASE-R. Add an SA8797P config with the two domain names
and its mode table.

set_mode() takes the domain from the mode table. Switching domains
while powered on is not supported and returns -EBUSY: on SA8797P the
SerDes connects to a fixed-link switch port or to a PHY with a single
host interface, so the mode does not cross domains at runtime.

USXGMII carries 10M to 10G over the same interface. The lane rate does
not change with the link speed, but the firmware scales its
interconnect bandwidth vote with the level, so the level has to follow
the link speed. set_mode() sets USXGMII to the highest level, 10000,
and the new set_speed() op then sets the level from the link speed in
Mbps. For other modes, set_speed() does nothing.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c | 72 +++++++++++++++++++++++++-
 1 file changed, 71 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
index bd4ed0f896c6..d1263a2ad89e 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
@@ -20,6 +20,7 @@
 
 /* Index into pds->pd_devs[], in power-domain-names order */
 #define PD_IDX_SERDES		0
+#define PD_IDX_5G_SERDES	1
 
 struct qcom_dwmac_sgmii_phy_scmi_mode {
 	phy_interface_t submode;
@@ -39,6 +40,7 @@ struct qcom_dwmac_sgmii_phy_scmi {
 	struct dev_pm_domain_list *pds;
 	unsigned int active_pd_idx;
 	unsigned int perf_state;
+	int submode;
 };
 
 static const struct qcom_dwmac_sgmii_phy_scmi_mode sa8255p_modes[] = {
@@ -53,6 +55,25 @@ static const struct qcom_dwmac_sgmii_phy_scmi_cfg sa8255p_cfg = {
 	.num_modes	= ARRAY_SIZE(sa8255p_modes),
 };
 
+static const char * const sa8797p_pd_names[] = {
+	"serdes",
+	"serdes-5g",
+};
+
+static const struct qcom_dwmac_sgmii_phy_scmi_mode sa8797p_modes[] = {
+	{ PHY_INTERFACE_MODE_5GBASER,	PD_IDX_5G_SERDES, SPEED_5000 },
+	/* Initial level, then set by set_speed() */
+	{ PHY_INTERFACE_MODE_USXGMII,	PD_IDX_SERDES,	  SPEED_10000 },
+	{ PHY_INTERFACE_MODE_10GBASER,	PD_IDX_SERDES,	  SPEED_10000 },
+};
+
+static const struct qcom_dwmac_sgmii_phy_scmi_cfg sa8797p_cfg = {
+	.pd_names	= sa8797p_pd_names,
+	.num_pds	= ARRAY_SIZE(sa8797p_pd_names),
+	.modes		= sa8797p_modes,
+	.num_modes	= ARRAY_SIZE(sa8797p_modes),
+};
+
 static int qcom_dwmac_sgmii_phy_scmi_power_on(struct phy *phy)
 {
 	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
@@ -157,6 +178,8 @@ static int qcom_dwmac_sgmii_phy_scmi_set_mode(struct phy *phy, enum phy_mode mod
 {
 	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
 	const struct qcom_dwmac_sgmii_phy_scmi_mode *m;
+	struct device *dev = phy->dev.parent;
+	int ret;
 
 	if (mode != PHY_MODE_ETHERNET)
 		return -EINVAL;
@@ -165,15 +188,61 @@ static int qcom_dwmac_sgmii_phy_scmi_set_mode(struct phy *phy, enum phy_mode mod
 	if (!m)
 		return -EINVAL;
 
+	/*
+	 * The SerDes is connected to a fixed-link switch port or to a PHY
+	 * using a single host interface, so the mode never has to move to
+	 * the other domain while powered on. Changing the mode within the
+	 * same domain is still allowed.
+	 */
+	if (m->pd_idx != priv->active_pd_idx && phy->power_count) {
+		dev_err(dev, "cannot change performance domain while powered on\n");
+		return -EBUSY;
+	}
+
 	priv->active_pd_idx = m->pd_idx;
 
-	return qcom_dwmac_sgmii_phy_scmi_apply_state(phy, m->level);
+	ret = qcom_dwmac_sgmii_phy_scmi_apply_state(phy, m->level);
+	if (ret)
+		return ret;
+
+	priv->submode = submode;
+
+	return 0;
+}
+
+static int qcom_dwmac_sgmii_phy_scmi_set_speed(struct phy *phy, int speed)
+{
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
+
+	/*
+	 * The USXGMII lane rate is the same for every link speed, but the
+	 * firmware scales its bandwidth vote with the level, so the level
+	 * follows the link speed. Other submodes keep the fixed level set
+	 * by set_mode().
+	 */
+	if (priv->submode != PHY_INTERFACE_MODE_USXGMII)
+		return 0;
+
+	switch (speed) {
+	case SPEED_10:
+	case SPEED_100:
+	case SPEED_1000:
+	case SPEED_2500:
+	case SPEED_5000:
+	case SPEED_10000:
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return qcom_dwmac_sgmii_phy_scmi_apply_state(phy, speed);
 }
 
 static const struct phy_ops qcom_dwmac_sgmii_phy_scmi_ops = {
 	.power_on	= qcom_dwmac_sgmii_phy_scmi_power_on,
 	.power_off	= qcom_dwmac_sgmii_phy_scmi_power_off,
 	.set_mode	= qcom_dwmac_sgmii_phy_scmi_set_mode,
+	.set_speed	= qcom_dwmac_sgmii_phy_scmi_set_speed,
 	.validate	= qcom_dwmac_sgmii_phy_scmi_validate,
 	.owner		= THIS_MODULE,
 };
@@ -257,6 +326,7 @@ static int qcom_dwmac_sgmii_phy_scmi_probe(struct platform_device *pdev)
 
 static const struct of_device_id qcom_dwmac_sgmii_phy_scmi_of_match[] = {
 	{ .compatible = "qcom,sa8255p-dwmac-sgmii-phy", .data = &sa8255p_cfg },
+	{ .compatible = "qcom,sa8797p-dwmac-sgmii-phy", .data = &sa8797p_cfg },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, qcom_dwmac_sgmii_phy_scmi_of_match);

-- 
2.34.1

