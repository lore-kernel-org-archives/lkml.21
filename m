Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489437;
	b=4r0k4Z0xOJmHx/hEvLIFgdMNzzkseJHCu4MI2Y8C0ZANBawsqMVCxYrj2km/jhMVWRI4
	 jDel+4BSDSpFvHdeZmqLCD8bbLV95ojez6Ddf8sj30j4o48QXP7/oDj5NwUsEJ+6s6tAq
	 QRI1f5KkPDhWdvlqdbCn4gqSy9h8hcCgOa6knfFiB0t7/TCdu813eq9roS62hV+vU4sS4
	 Y90KfQBrFzswH8yRyp8+zSvBwM6A3hitkOSHLdxqLq+XCF4T51p60ka5hDBkhsWfa9wKG
	 RmytRr6WcyBaX1RiPpVxW0OCr5YIfVaXshcBCdYes1dBLPvoT/9g/9iE08BvbVGynGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489437;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5h+wxcUdHgpIPtbiMzeEzXB9dHHtRNqzVgG1nLSC5CQ=;
	b=OPk4d+gYD5eOkl9aLq3Kq1TVhWsd+TNx66cUhHNXj3+tcXeXLvnVp/wonZWxcR7npd1c
	 pLczY3hZq3dBR33o99ZwoA0NTdOrO9uB62mutYQsvBpZ+mNmP1dWdRPD2GCcAdA+NTw3c
	 VLy6iKrz/AkjiByjnUbVK3Zwbwa2rgPJggZiUb6LJrEN0iN45lJIYbT34YBgoDT6pGKl/
	 hp5cD1zc17LyjI7RdeFbI03Sl7774fpCpJpZdv1/HmA9+JuJ6HfkTcdUzAFUHWruufMYO
	 kck893s4tVryxoM2ZxEyqyQ1dueRRL1xKsGsyjSv/NAlsgMVlHYOPX8NRvq+KOY1YYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ByVhCIqW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QN4K9uyV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C37606A324
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2C37606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ByVhCIqW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QN4K9uyV
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bXT73029146
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:37:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5h+wxcUdHgpIPtbiMzeEzXB9dHHtRNqzVgG1nLSC5CQ=; b=ByVhCIqW/+wJ4z60
	928vaz405Zeu6mERgkaXhKuxx8k0BWWnK4w0lRO7frwSolQiGCYfjHh/5kOX8lxI
	LLdtblYSoJBnNFyKaTfcvfM+VzF7rJ+xVMFzbcyldupzndKCUvcgBl43WtkGRWmH
	W9Khi6HX/EG378cp8ObO/3pnTXdra2HL5ZJ3AWwCNHtvSjQrBO6UW6EOZtGMq+Rk
	7NzuY2Vgbc2MyNafpP6x0nX0Sc7T226otZzIy/8O/rR7cuW+HkGTydzc1ZDhLHec
	8nYodINW6UZ6FXS9uiESxRM9x4uQLuZ5x+R3Wq+KdfphLQfehgAf8W7spKSYyetH
	NVCC7A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01cahay-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:37:15 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b966ac19f5so453682a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:37:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489435; x=1798094235; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5h+wxcUdHgpIPtbiMzeEzXB9dHHtRNqzVgG1nLSC5CQ=;
        b=QN4K9uyVNCs5mrZQEkQCCS9cunjiWMRrfvK1bA/B5q04s3hzsWgDU4/sP0MdtqSvCj
         xazYlAMhWeVj4HV3wp5PSXiX135GJ0Oc+HRo734dlZEG+d87AMdsx6hEtAa6AU7n5pOX
         BUGyMXsMPtASzOgurE6YrN5RXCLUjmvmbubLJopubwtTEPNU5cwAxx+NSHG6Wqlhg/Wt
         E4H+arbb8c9jADLhzR6LMFymHwmVKUSkaxrbenW1sR1W+6gpS7ae3W7D/lyqKBVnaADh
         cWzBeAzNHgMQuySWy75b/63MnZzPD+wTg5n8OtvV+u15zm2e2c6mqvpojzBe0lFS/YTg
         39GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489435; x=1798094235;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5h+wxcUdHgpIPtbiMzeEzXB9dHHtRNqzVgG1nLSC5CQ=;
        b=ouuO62A/uDBKzORAlfQQcUrOaiWAg1QJXFMQEswsvZ5zrwWtgSuHRZOB3Gt9OJ20E9
         4FdxsczuecyPFiaIVJcDB0TIH3uxXp3fXHfGKtDHMt+1GAOgWqn585NucK0c75XkVI00
         qFICaYJQDu+B0YrqIku4o8d55p9iFSVSeliq6D26QKfTYJTCqvg3MvrLVQfalCxAb720
         4wF64E6Cth8AJBsevCa0ww1vXEAd3loKNRagAv2fWtUYEYiLOl6ERJ2UngOCxRgmFtnG
         udfkzoztRtpsBfvrXZPy5Ffg5boMK49ci4jvHDBO+yZMMNhTqEqdmksJeupu6nrug4fZ
         Hr+Q==
X-Forwarded-Encrypted: i=1; AL+hErF6RzJ9q6HzUrKgGIYpUS/If4SLV1+TBGUN5+qywEsth4ZxpHxbWfHMnTKqAlzX5BHSUfVza5o0lJXq/Rc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgkd4kRYHDXXx3JfB0Tb6r5n7DKlYOn5ueMWwdGlRzegNsCloz
	pcN454ts65Fzpnqh4uqHqSGN/kPWu0nmTymq02ITSnzlqtOMzD24AotJbEL/ai9hyAQ72BUb9hk
	RCbBj45rTGb97BpR52dX+5DxMunK0x4NtPXV3WPMjJAg85fLDkcV8hWoS/DaCZmNUIRo=
X-Gm-Gg: AZFdTZdkabaGZ2UWuzxoNQX+unsEalP6CVR4/2Qqsu7+NcEvTwQM1E6enR2VNjfXhZ9
	5huKSHLsKKNInS9vKIPrSWv4bnz+2aabHwC0Qxcg8evO4T4J+lnRywPOhiFwBfPWpTEjIvYvl7X
	t9pfyPpYqluhjCpPJwzPwDCevN2ZZJtayBmGRM5LxfvSPL31f0l47nv/VZjmHGg0ArrJ02Ixf75
	hVJbapmVfjoSlmLzhGQ1dGYGsi0Q9OCS1wSFlvgFd4xqTiv6oSonZ/TuTGhx3VQ0aTBbWC4P+EE
	Afqfpy0FNDoUmwirUJQ/uGmuT5qCX2xYrRvr09TDN87SVp/Wavd1SHTFcS7qS4KaqY5kcK7F9ba
	VOiLojkXZvaSfNICGVi5KPxW3w215M+RHiVJU5gQ0uGEwv7t8FeMevHlVZ2ygIL1C3MlnDWhMIY
	MbhBmJQ5zX5rM=
X-Received: by 2002:a17:90a:e7c5:b0:3b3:b636:5644 with SMTP id 98e67ed59e1d1-3b95e47e0bcmr1714616a91.12.1797489434455;
        Wed, 16 Dec 2026 22:37:14 -0800 (PST)
X-Received: by 2002:a17:90a:e7c5:b0:3b3:b636:5644 with SMTP id 98e67ed59e1d1-3b95e47e0bcmr1714602a91.12.1797489433966;
        Wed, 16 Dec 2026 22:37:13 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm65771695ad.13.2026.12.16.22.37.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:37:13 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:06:23 +0530
Subject: [PATCH v8 07/10] phy: qualcomm: qmp-combo: Extract common DP PHY
 init sequence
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
Message-Id: <20261217-glymur-phy-v3-v8-7-404b959b4d03@oss.qualcomm.com>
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
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797489389; l=5180;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=46C4WvjSAI5T3Wx5veaRFqesHu9bx7rXqyUPUTqY+3E=;
 b=zdtW4U01vjXExCDnvCNOIhy3W6hfCQ2ufyjb3Va7WX8iulhK2IeF36FNvTk6YHr/gMSJ0b9ml
 wxBh0ostCwpCur6N7R/s0gGMoJHJz6shkDPZaDydNPKejRskem+4rB/
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: CH2yxgNRb_kACJURSRzvP2egC9_hlrT5
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b23831b cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=WQ39YxX6NF7xrdOXP0YA:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX1Nh4lPk1eTob
 JoEnjK7Rj3DuWb8TA2v7BxtYXQf04eVYHtqqPGXcEyrvW5QWifcM/kMt5grz+z0NZGJTC7QBWcb
 So//8rWCOzHS/UOmrKiQ857echns450=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX8V5mq+8LbmX3
 NWx1e1GMh+vN2MhPZ4pFa1XErHcaCjWt3dn0gnGsk91eSY+fovxdKOezYtb4YD5uEWvTx5MZ2dM
 TIMZKyU4nLBVUtKJ36yLL6h+75rMAE/hgxIhi2hvmKBIJIeeghWYxm73mGmamwXyVoykBbTviRI
 u8jFYJsxxEOOFms2J5FohOpfREb3ULXjquFx1WivkFsYivtNQZocmaudfx8n2Sj5Z0v0YxD4N8t
 0Hj/glvYNc/L0Fe38PhVOMJ+AN39unR1dxMf4kbQTLV8I/2xuXsSihH/BPITQNL1pboQRCm2w0v
 LRI/ZWTqefCqQFtRx+SIrAe+5djlN+t9PMSMY2cY7K+edfdao6SFt968oFGwt8bSvHjxN5mkQ8c
 w+1CtzRsmG6nkat4isMI/JC1oeCuP6/yr3XPcR0/a/NWWavCOx7GiicpiGeP29ay+0AppZ+VATL
 vwiFJZ+Az5I828u659A==
X-Proofpoint-ORIG-GUID: CH2yxgNRb_kACJURSRzvP2egC9_hlrT5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Extract the common DP PHY initialization sequence shared between
qmp_v456_configure_dp_phy() and qmp_v8_configure_dp_phy() into a new
qmp_combo_configure_dp_phy_common() function.

The common sequence covers:
- Validation that dp_aux_cfg2 is configured for the platform
- Writing dp_phy_cfg1 and dp_aux_cfg2 hardware-specific register values
- Calling configure_dp_mode() for TypeC lane orientation
- Programming AUX_CFG1, TX lane control registers
- Invoking configure_dp_clocks() callback
- PHY_CFG reset/enable sequence
- Polling COM_C_READY_STATUS and COM_CMN_STATUS for PLL lock

Refactor qmp_v456_configure_dp_phy() to call the common function,
removing the duplicated initialization code. Update
qmp_v8_configure_dp_phy() to call qmp_combo_configure_dp_phy_common()
directly instead of going through qmp_v456_configure_dp_phy().

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 98 ++++++++++++++++++-------------
 1 file changed, 58 insertions(+), 40 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 954272a59808..5604aba71144 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -3828,6 +3828,62 @@ static void qmp_v4_dp_aux_init(struct qmp_combo *qmp)
 	       qmp->dp_dp_phy + QSERDES_V4_DP_PHY_AUX_INTERRUPT_MASK);
 }
 
+static int qmp_combo_configure_dp_phy_common(struct qmp_combo *qmp)
+{
+	const struct qmp_phy_cfg *cfg = qmp->cfg;
+	u32 status;
+	int ret;
+
+	if (!cfg->dp_aux_cfg2) {
+		dev_err(qmp->dev, "DP AUX CFG2 value not configured\n");
+		return -EINVAL;
+	}
+
+	writel(cfg->dp_phy_cfg1, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG_1);
+
+	qmp_combo_configure_dp_mode(qmp);
+
+	writel(0x13, qmp->dp_dp_phy + QSERDES_DP_PHY_AUX_CFG1);
+	writel(cfg->dp_aux_cfg2, qmp->dp_dp_phy + QSERDES_DP_PHY_AUX_CFG2);
+
+	writel(0x05, qmp->dp_dp_phy + QSERDES_V4_DP_PHY_TX0_TX1_LANE_CTL);
+	writel(0x05, qmp->dp_dp_phy + QSERDES_V4_DP_PHY_TX2_TX3_LANE_CTL);
+
+	ret = qmp->cfg->configure_dp_clocks(qmp);
+	if (ret)
+		return ret;
+
+	writel(0x01, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
+	writel(0x05, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
+	writel(0x01, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
+	writel(0x09, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
+
+	writel(0x20, qmp->dp_serdes + cfg->regs[QPHY_COM_RESETSM_CNTRL]);
+
+	ret = readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_C_READY_STATUS],
+			status,
+			((status & BIT(0)) > 0),
+			500,
+			10000);
+	if (ret)
+		return ret;
+
+	ret = readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_CMN_STATUS],
+			status,
+			((status & BIT(0)) > 0),
+			500,
+			10000);
+	if (ret)
+		return ret;
+
+	ret = readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_CMN_STATUS],
+			status,
+			((status & BIT(1)) > 0),
+			500,
+			10000);
+	return ret;
+}
+
 static void qmp_v8_dp_aux_init(struct qmp_combo *qmp)
 {
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
@@ -3928,48 +3984,10 @@ static int qmp_v456_configure_dp_phy(struct qmp_combo *qmp)
 	u32 status;
 	int ret;
 
-	writel(0x0f, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG_1);
-
-	qmp_combo_configure_dp_mode(qmp);
-
-	writel(0x13, qmp->dp_dp_phy + QSERDES_DP_PHY_AUX_CFG1);
-	writel(0xa4, qmp->dp_dp_phy + QSERDES_DP_PHY_AUX_CFG2);
-
-	writel(0x05, qmp->dp_dp_phy + QSERDES_V4_DP_PHY_TX0_TX1_LANE_CTL);
-	writel(0x05, qmp->dp_dp_phy + QSERDES_V4_DP_PHY_TX2_TX3_LANE_CTL);
-
-	ret = qmp->cfg->configure_dp_clocks(qmp);
+	ret = qmp_combo_configure_dp_phy_common(qmp);
 	if (ret)
 		return ret;
 
-	writel(0x01, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
-	writel(0x05, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
-	writel(0x01, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
-	writel(0x09, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
-
-	writel(0x20, qmp->dp_serdes + cfg->regs[QPHY_COM_RESETSM_CNTRL]);
-
-	if (readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_C_READY_STATUS],
-			status,
-			((status & BIT(0)) > 0),
-			500,
-			10000))
-		return -ETIMEDOUT;
-
-	if (readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_CMN_STATUS],
-			status,
-			((status & BIT(0)) > 0),
-			500,
-			10000))
-		return -ETIMEDOUT;
-
-	if (readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_CMN_STATUS],
-			status,
-			((status & BIT(1)) > 0),
-			500,
-			10000))
-		return -ETIMEDOUT;
-
 	writel(0x19, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
 
 	if (readl_poll_timeout(qmp->dp_dp_phy + cfg->regs[QPHY_DP_PHY_STATUS],
@@ -3998,7 +4016,7 @@ static int qmp_v4_configure_dp_phy(struct qmp_combo *qmp)
 	u32 status;
 	int ret;
 
-	ret = qmp_v456_configure_dp_phy(qmp);
+	ret = qmp_combo_configure_dp_phy_common(qmp);
 	if (ret < 0)
 		return ret;
 

-- 
2.34.1

