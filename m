Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489441;
	b=VOQWPl0joMcJvo04f7Ruwe1WTm1TcHZV5Pxr0UlgmCEGqhzNhOcUR8pOJmVNzZpW5pAM
	 I54ak01vsncZJ1J335TetPRFoFxRyLQ2X7SyrkkxUNvDOKK9YABErkDpfRyeD0UVCpMtT
	 nV9eye0R9PARN4osL/eZwS8VCd3Bs7kP8DvS/Z6irWmmqryEZeiar75ckb1jfbDp2noEf
	 ta/aZrLu6Ckc4D8eKEtCzmI6ykUX1PUqmV8OQwybUl5ExKGWKXRfRtCGpKpmVRDGWAXpU
	 Vwuz6Kdv2aSeJLSxp/Y6QC/vPuBHw0NaxPs0HVDrwKl96IULJ5O53e5DWSszcG8hS4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489441;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qwG6MQdW0C+jSSrKno5GXTjhkxe0xnm9WVF+CoeM/tc=;
	b=EfeftyFnVv77QbsHpBC2ux7xEov4/tYGTq2h1Fg5DhEvrDDQENhDLCE/8qGh3oO8Fhcn
	 spg5Du8fPT1kgnKv0YH5tTQnvTohJkg5RxVQbXjbpcmqDV/BE3RdnJF2TAJOqkGkQsBSK
	 xTz6IO8kFepcaq9KvjP6RVfIvO5eBtQa698HqTeoFlyB/tEeOyf2WnZSgqEEMgzGWXCp6
	 zd+4R8A8XnBSZXeCeY1sqkskCGmm7zcVUHGc3/FzNNVEWaHjcolZQ2CmI/5acS97sNC3u
	 IH4wWHhj/sGjRqj1dHlcgTp6vMgHP3l9Nijixwbldm1rhWAkPKrWywL04pXltf/FaKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RFMP1KiX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QaYyf6Qt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A24606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A24606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RFMP1KiX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QaYyf6Qt
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bm5r1850812
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:37:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qwG6MQdW0C+jSSrKno5GXTjhkxe0xnm9WVF+CoeM/tc=; b=RFMP1KiXy9s5Wr6/
	cz/T9Ipgo1tuzWlodLgg4n+aVcvBgZ92YjhzTRSPooazFyLrcSiTpo4s5v/jFpIP
	k9sbQ+hSwZTbRj2YKwLY65gkprXMDVATCUvjtxs58pWXwJe1tsr86pNcOFmDK8TA
	qkD0WZDIzHfFDeM3I47e6Gieewbav9Eo/pxLel3uxZPalDomwY3qT9X9BMFT4dXh
	ndceyXXxabmDYPiePsYSivQH04RWfeQIx3JtltXEAF1WlZ2yup2a2oI0hLefen/8
	UXo1akq/OcCYtGXWm1RtvHUkzKuSYyyL6EYDtH1xGpd9eGHos1ocxihOhqrlaFwJ
	65O4Jg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxjx13-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:37:20 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f53a47041bso3992085ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489440; x=1798094240; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qwG6MQdW0C+jSSrKno5GXTjhkxe0xnm9WVF+CoeM/tc=;
        b=QaYyf6Qtuo/QzWKdQLZIXxx1B9iqGecGIQPvptIhnk7UFw/wiZiL96L2o+YXoc8ijt
         A5HebjuntB5MZXzUVYn2ohzTBuEZCqDVIU0BMiPnHxaFyRZ0J1Gc2RMaJB5Wgo2V0cUO
         OSq3hPxOHRQdVlZB07M+HjzgC5SlsLfIJP/tfbeCQgKXgg4W60LPpObHyNQGo47QHKEN
         HUB+E5CaO79wnDD1CptLIseNnw2s4AUhIAW5SEIBxbkPEWNIkpBut+H0mOG+l95rmiIU
         +kGY9Cj465i08pdUXIoLqxt87QIjUER+jd/NAAN8clv7pdIGTMi/KQaC8pzQDKX9GU45
         uDPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489440; x=1798094240;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qwG6MQdW0C+jSSrKno5GXTjhkxe0xnm9WVF+CoeM/tc=;
        b=oB84XPufelEZM2WpGRZzbYmCZSERf1neRimQK39kJ0IA0tKprI/njPIBnkUGrKhtJy
         4IpCc6BjPszyDR5VpAz4ZwEYl3N1HYmQHYJ+I5EmR+r4ZKHN8pwkp0DQJ2uJtg20+RoP
         MUdxmspCWgc6qkHxEHY8eLajFH0e5auWRIwJ6vlokbDbVKvpDG0HsMFpsQt+qI5z+E3o
         wjb1j2Q+ngxnStWjWx+7cAzxyeg0FAwmXRurn2FaDINl/lFlG/RaTje4oXvDWwGEzc57
         jKJcXs3IhkY0WZrdF3eKpUOz+9PAycnyoh07B/nQjoCF/YFc/I/URk4f5E26hLrBlPtO
         HBZA==
X-Forwarded-Encrypted: i=1; AL+hErHC9Wb387K0HfsiMXYPS6b0kGJCOWchNukg0uIx23uoesD6lA/CSRsUGQ6iaZtXJ91ZnMm8x996k5rzlk0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGV+wFrXH8/DDff7UxHQkrl9zik0Hc0balT+tRIdWsZA9dq/IFr
	PuiWi+CNGFnOuw+sx6OOfXsh5FzL7b3xdipOvCPoOru+3gdVixr0OWBf7cqsVYW/gliikeP8kmh
	x0V85ng5GQVn9J/k1/6sIkscQRcg70FhSbp+EuZPXV/PvaHAoAvrAXdAW84i8lQg/2/8=
X-Gm-Gg: AZFdTZdhDg0s0RMNQO5bn6DdAerwvl91CF+pqJDpgnOJ/pCAgrvAXqPCeCbOi7tFy5f
	0285k2cbvyWaKm2K1QX0hYKse9u76z/w/rnYvtpD1iUkOHgvv8OCC5z1j/Wsizu3wYYF1Tq9vd1
	p7a5hB1zohdYlZx8QxIQ6a+cgS79R46bqn0dad+nVAbEgy24acqqQTi/c6qJ1dkDieDPQjgGlLy
	gqYE1olkDT9W3VnjB04G6RVCUM1uxd0vVbpcnlxD0oXsTEeg9zcp2dngS2Q8J2eZk4jb4N5gY7e
	hgEjX+6prk275/EZhkMlQ4ugpnuxss2i165wcXz7rgwcp7cnxDjvlmn+qm2qKCLn2Ieagf8zXez
	e5hZ5E7NKTKjqpTeSH0IyAjQm2FpDOJUphtuTcoPe9naeQ+FoJSj31e3ZBwULLyToYYa5Rqi5ba
	2r3oHg3S9SJxY=
X-Received: by 2002:a17:902:d50b:b0:2ef:ed25:514a with SMTP id d9443c01a7336-2f548c9d747mr9066565ad.44.1797489439576;
        Wed, 16 Dec 2026 22:37:19 -0800 (PST)
X-Received: by 2002:a17:902:d50b:b0:2ef:ed25:514a with SMTP id d9443c01a7336-2f548c9d747mr9066275ad.44.1797489439094;
        Wed, 16 Dec 2026 22:37:19 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm65771695ad.13.2026.12.16.22.37.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:37:18 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:06:24 +0530
Subject: [PATCH v8 08/10] phy: qualcomm: qmp-combo: Remove VCO_DIV
 programming from qmp_v8_configure_dp_clocks()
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
Message-Id: <20261217-glymur-phy-v3-v8-8-404b959b4d03@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
In-Reply-To: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797489389; l=1791;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=Jm082EUGxjb35Mi2C4/Ug1uiqIQrn2mXhESQU2+GZBA=;
 b=Lk1aH/iosDcRtwldvmgVZuu6jFZ6Wky72Oggs9jlh0vQNHriMbAyG0yVrYGDzNWkuXDWG5g98
 rqM21fiA/2QCHVbxzWvykJOs8hVGiDyZji4FAdSImJV5VlMCwUeOyND
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: MRCOknuOSVeYv5jWMTH3iiHBKjsQiWZj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfXxlLBgOB3XPAQ
 YcQ1vvAFvR3ItV247O55tFrzCGuHsKQUiOcowkMNZyXnAY265cpbLuA38DvU+jQPgacNjMOSL/2
 TiqdW0ljbL8t470DkRgRukJvEDQB9zQ=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b238320 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=VniZYPIeq2n4UU9-3AgA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX7Qk4KTflt31N
 CXb1Cm+a8ufn65K8UmZdOq63nrSvBIQROEbW9hNy027rnYukB/rn4NrpOPhiYKj60VT1gcYk+FL
 vqR6rzjkRWK47zlQ0gSwCu1tUxZTPW283V6WCIOQJjtBBxcDqMML4Q8Tbd7Ykbx1/cjgBkv3iaN
 L10BmzTLrKlyOwTft0kMhIN56fSAW0ApNpZDFmrWHddOdRMH3aclG/Mo90ZW2S4BIjq+tlKU/0E
 7KFB+2DwZrNee7WNClpdAmuJJtRSeubq9xtFjiw3hRCdMQHTUsFKOh2aDrWffNzAzgIJNyRuEx2
 sttoTgoB90KwmMSAW+H4jJqh4e7J7hHjHdPIqB0Jdu1zSECubM268qYdxe/bD96cbk33/OmKZGX
 DLObuRLcFpalpexzmiHdN/jwM6DQ6taL3jow+gcIzjdtV+I2uoMeMUoL3QEvzmMPxFTK0bMmf8d
 FtfsvCvJ77Jxc5l0Syg==
X-Proofpoint-ORIG-GUID: MRCOknuOSVeYv5jWMTH3iiHBKjsQiWZj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

QPHY_DP_PHY_VCO_DIV register does not participate in the
divider of vco_divided_clk, it can be left as it is- No impact

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 5604aba71144..f7473765f016 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -3929,32 +3929,25 @@ static void qmp_v4_configure_dp_tx(struct qmp_combo *qmp)
 static int qmp_v8_configure_dp_clocks(struct qmp_combo *qmp)
 {
 	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
-	u32 phy_vco_div;
 	unsigned long pixel_freq;
-	const struct qmp_phy_cfg *cfg = qmp->cfg;
 
 	switch (dp_opts->link_rate) {
 	case 1620:
-		phy_vco_div = 0x4;
 		pixel_freq = 1620000000UL / 2;
 		break;
 	case 2700:
-		phy_vco_div = 0x2;
 		pixel_freq = 2700000000UL / 2;
 		break;
 	case 5400:
-		phy_vco_div = 0x4;
 		pixel_freq = 5400000000UL / 4;
 		break;
 	case 8100:
-		phy_vco_div = 0x3;
 		pixel_freq = 8100000000UL / 6;
 		break;
 	default:
 		/* Other link rates aren't supported */
 		return -EINVAL;
 	}
-	writel(phy_vco_div, qmp->dp_dp_phy + cfg->regs[QPHY_DP_PHY_VCO_DIV]);
 
 	/* disable core reset tsync */
 	writel(0x09, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);

-- 
2.34.1

