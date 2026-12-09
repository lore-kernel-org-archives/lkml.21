Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806823;
	b=Cu/tgInLnKBaqTAacauAZqO0qL8BrR1EbsfDXRvPoUb2IdnrppF9LWMosBYhcEF1bHia
	 Mk2H1RvMXcRyeIOsA8pUOWHq4nlGbsnSPGiJm1LjOSS54+a5VQoMN6Bfeu6sUp5K6FowV
	 Wi5+nnXoONCxRLqFt5rnCZYambJ1fy/2rlZLlNl+hvUEvoSPSl6/S5bvIX2ZBFvzOBoDL
	 2p0Hc6FpGtolc/cARYsv9ddV2/RsmZHbb09zv9nffPIpgmRpldCCGFnePnwdWMa+gudcE
	 sWCci5DiNLpccDHlRva6dPo+Bo0S9G6kZav3oxJRZfCaNOSqiJqCHDPGEe6xju7Z+tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806823;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EpH0imNsXpoX7MtsGsiOXTMOKN93zma+1W6qiOOOUDQ=;
	b=wquJMUHzuwMiV5SP4YsPiu6AD0GOclTUbSAUQlAS4xiRkgzjDqTCka+j3Wm9YrQZZeyc
	 VD3JrphH3ajwH9gcPjOBDwvu1whYfax1U1723bgIYkkwlUIQkxqpGLbqCzRGJfKdBtNyk
	 ySMKzAnVVOvjwibz1QGV9I1NKHIW8skAWo+sQb/ezEk5g/t6H+zjjwLoOcsMuvMu/90mC
	 /j1POR8C5DS6+6GhLV5qqTyotLqEYpUjJQOibcVWFOG1T47zJPV4D4uDkK9mFxmUEcbc4
	 Hu4kndy5IwayRrnG+J83XXlHcpePtoht5MivE6ARBifHHz1fbGxD2Ot+CUyOpsqfgzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="jyrR/DWL";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AAsvbmUI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 735E4606A33E
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 735E4606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jyrR/DWL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AAsvbmUI
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aYcG709063
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 09:00:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EpH0imNsXpoX7MtsGsiOXTMOKN93zma+1W6qiOOOUDQ=; b=jyrR/DWLAuBr/jFm
	cj3SORw/uR0Mq36gk4eOgGarufNarHAnhACrsRsb438jBpBHLjB9VeHAs6RY09xB
	nk90LJgaVjL7mhSn+nW3SoI8AOQN62LaNNZBxrrNDnEv00fXwnwQOmZK8z5KQsb6
	uP4/J/vKwsCMfMaV56B0leXUuzk0eQsvh7u5OZcUU+ZHv8ivugs6dv4QeTK+8EP3
	WVIApbRh9TBMP5uYX40/H0p3D8w+bJZdWqYqzs2vQZZWI9uPK3iKSQbQlsPIqpma
	pH90qk3b3MwX0OnYW4jafgaC6Xalfo4/MQ7EwaGRdFDK7RvfmXTSfQg3oozcGRpt
	y+nBVQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh92h1w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:00:22 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f20dc236b7so7616615ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806821; x=1797411621; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EpH0imNsXpoX7MtsGsiOXTMOKN93zma+1W6qiOOOUDQ=;
        b=AAsvbmUIH350Ln4emHfQ0yhRgOw2N7G/n8v4/2h4VD9jflHkIdyt9gpg/h8hhpoyWf
         6y7XHPQzyx4w/0Y31Ax1q4FDWMbUw0EIhNLj43Yc3vT1kONWLz/Cx6aeP3pNbqfa52lr
         /qRpz2tTiBubmDpjBotkGALaRPkg44ZiA1mSWqQNhbo566+h0HcPQYBlmB38MZpi46hr
         6KOiIxSlqP5mCj5vlZmaygQ8tdlZNH//avO25nxvzZg9M4NM+NDwN1RMkbKO1qvEpsaU
         1FeZsgQNlWrXRc6XuM9w0DAfZsYah4aV1uZU/BoWa8O/mlsg4wJvbYFGP/SynC5RrO8j
         myXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806821; x=1797411621;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EpH0imNsXpoX7MtsGsiOXTMOKN93zma+1W6qiOOOUDQ=;
        b=AsKDI7Fi6QNSJpWltYav3g06vrlVnsfTJH+LSpF5CoZ2GQv9xx7VdhyWPZTKZ1ZVIT
         fgAOifV+Q2V0UiSSnasCr7NG/w9i1keCRRxtVGaQ9mEPkReitceujoXAZ7EwP9+RKpzm
         KpjIxeNiEOeN7mPO0tOrWkdAQYVYYdAkrh3fvmjai0TmPaUqLHyLReEmIyK8fNw+3z6i
         8QbKrS5XYw2PEch3xcGfkQ3DgCs055WBPrFoC9tmnkMcqUks9LhB1jrLI+SYWuj5KxOt
         D+Q0jI1JDS2WQ8465SnRft85/LBaCSeui667Ttx82hEDexOsO1hIOWnEh3MUrBWbThd5
         6nYw==
X-Forwarded-Encrypted: i=1; AL+hErEU2rhWNSXZnzNx3kico7ipVacONHmCpH8QGZqyfkPaJDIQNmCj2Gf07FksrrEIrCHWFySasiFvG4kqDJQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhbWDLatZdgguD0Sh/i5nleT3FHLu0RDtmrhLcsKzNDrC5W7ka
	1hyEYQZ30zwouPI+nRR+Jp0r1GQm+kmbsGrv4aCsLKtpO/cVHJOgEKGVIOdEYv1s57JGEERpoz+
	ZhWakpi2lNpI5HdEUqEk9J/1BgSWduG5tI/dA1XJa7D6C1isRH8RSNkv3I4yeg1mZG/Q=
X-Gm-Gg: AZFdTZc6/V8ZTU3WtNi0Og2+ueKGo0YknZ6Y53vtysijgZfTjS3KIrgw6c9yENTRwkI
	eJj4uOuJm9686vCZNNeh42jvs3u5PhBIY0gM06aEK/+bswgtQra/UNlq1a0Rf0IehXJvaxqMSDK
	DJ4KPFkgOTWzUXk2BW5d4+2hhPOnLCt+/5W6NZ3w+czH3c4s+KayETwWHEk01xT/sd54OHJ/u/Z
	Ic4vJjUKhS6APLsy4D0SRqoxBtv1XFhoacLxFd29uSat0zxlauocB9RbVG7/tX9jOWYPbVg1oax
	Tnzax48croAvUT8HDwdeoLtw42sX/Y7Bbf4MxK/p6VCyGwqBJPiBbGfwkMceIqu/VXv1SSehE2r
	rUNoldnhLVWHR0QWDOk2YcNJzFy3B7r0bhCf54cp0kgt0adtYBDBL26qc7hq+cqQHscvyV5+d59
	CA
X-Received: by 2002:a17:902:ce86:b0:2ed:c9bf:9570 with SMTP id d9443c01a7336-2f42c43a35cmr23318045ad.26.1796806821096;
        Wed, 09 Dec 2026 01:00:21 -0800 (PST)
X-Received: by 2002:a17:902:ce86:b0:2ed:c9bf:9570 with SMTP id d9443c01a7336-2f42c43a35cmr23317755ad.26.1796806820593;
        Wed, 09 Dec 2026 01:00:20 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5932sm11963775ad.12.2026.12.09.01.00.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:20 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:27 +0530
Subject: [PATCH v7 04/11] phy: qualcomm: qmp-combo: Ignore Type-C
 orientation for Glymur DP mode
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
Message-Id: <20261209-glymur-phy-v3-v7-4-f4fbde8755a0@oss.qualcomm.com>
References: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
In-Reply-To: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796806791; l=2505;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=R8brfovPGpx1Xpq724feifXDBkA9Y95u6kTZ7rv2cyY=;
 b=/RYZXGV4t/NmF3M8UC1eJ7lSMAi5FR2znIxtjbbwWYqarTK/2zOMoSsS6UPJfeKhBIP8+LrLN
 uvcm0nvedBMAcj0OQYwz5MYd9P3acrSo02v2RaOIxX74NBVHNAVILEr
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b1918a6 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=I9iHhWb_IStLGF-kurEA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX43H/Wa1hMlY7
 zU/7TjBTwZzkcwHnXbwrt2mBB5vO+Dx9QZwB40qjwSJhxu6Paro5J9OHO0jFcu/xmnicXIrmY5X
 jFU6FyL+tLrCMtQVnmRoFDKR1Ocksya+LpJr4z/VAnLqxROU5hY0fZBnN3ONrIPMf97N4RlNxAJ
 Eqvcm2cPkYM1nQJFK5mciiW3LiaDF4Rf7RsitsEpgbuoF4uN1UJ2MEczPq0VInF/qtR/p5GsPV9
 oZoL+L3rZKger2b9lByQF31uSAtj8jncYYw5papy5+uVYKklvcBQXKTqeCV0jhchaxPs+kc9aWk
 jxuynfiME/QFm4qOPhbahaxyy94Ru49DgkO8ND+pJLB5P81txf5i98RJmfJV+FbYCKuEATIXUmY
 i/s+vaeP8slcq3S9WQPcAqtnak5fMXUR5pYbyqYoIIlQV3BvMdAZEG09frt8dgGtGnrHj932iJ0
 93BIsSwxpRdDi5e8unQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX/FPrzXmU7dwh
 w3LZcoitB7WgEiyihs2RD7G0chZbAVJjltczd9Mr/5jNAN6Awt5wYttYuiIFFwWn1ZNskRQKW4M
 AiWH9V1hMcGDHxJscPSUX7enPWJUJO0=
X-Proofpoint-ORIG-GUID: 5gpoqhL-eIRPrtbZChA3IzWV7xSWgtAt
X-Proofpoint-GUID: 5gpoqhL-eIRPrtbZChA3IzWV7xSWgtAt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090032

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Glymur platforms use a fixed DP lane mapping and do not support DP PHY
mode reversal based on Type-C orientation. Add a configuration flag to
ignore reverse orientation during DP mode setup and enable it for Glymur,
ensuring that QSERDES_DP_PHY_MODE is always programmed with the
fix mode value (0x5c).

Fixes: 815891eee6687 ("phy: qcom-qmp-combo: Introduce orientation variable")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index a51e5d6fe832..916bf07e9aa8 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2568,6 +2568,9 @@ struct qmp_phy_cfg {
 	int (*calibrate_dp_phy)(struct qmp_combo *qmp);
 	void (*dp_aux_init)(struct qmp_combo *qmp);
 
+	/* Set if DP mode configuration should ignore TypeC orientation */
+	bool dp_mode_ignore_reverse;
+
 	/* USB4 specifics */
 	const struct qmp_phy_init_tbl *usb4_serdes_tbl;
 	int usb4_serdes_tbl_num;
@@ -3432,6 +3435,8 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.configure_dp_clocks	= qmp_v8_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v8_configure_dp_phy,
 
+	.dp_mode_ignore_reverse	= true,
+
 	.regs			= qmp_v8_n3_usb43dpphy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3625,6 +3630,7 @@ static void qmp_v3_configure_dp_tx(struct qmp_combo *qmp)
 static bool qmp_combo_configure_dp_mode(struct qmp_combo *qmp)
 {
 	bool reverse = (qmp->orientation == TYPEC_ORIENTATION_REVERSE);
+	const struct qmp_phy_cfg *cfg = qmp->cfg;
 	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
 	u32 val;
 
@@ -3638,7 +3644,7 @@ static bool qmp_combo_configure_dp_mode(struct qmp_combo *qmp)
 
 	writel(val, qmp->dp_dp_phy + QSERDES_DP_PHY_PD_CTL);
 
-	if (reverse)
+	if (reverse && !cfg->dp_mode_ignore_reverse)
 		writel(0x4c, qmp->dp_dp_phy + QSERDES_DP_PHY_MODE);
 	else
 		writel(0x5c, qmp->dp_dp_phy + QSERDES_DP_PHY_MODE);

-- 
2.34.1

