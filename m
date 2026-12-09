Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806839;
	b=qX/JU/YqPJQqsWXX081h0JYZE6Ik9GSTKKV82GF2faX3+6BbVyo6FeORPIZL1MTn8c0p
	 8xXE+Zp7Hn0TlYYP8T8LOR6RcqWk5cTfmZio3UMQJzhJHMKYj1ZOt4GM/Za+JHfL0PELA
	 ZakiZKZFSdFkLA3UAbcK6herpZPxoI/LWhLAJb+ycrQkZXu6v2l56kEeaMO/D7eZg2ENB
	 jteqxxIEAq3Cq+6UOGb9wzun84fymmWP0C/5NKNu9ITe8Yxraym/JUtrk4QVQmfuVTn9x
	 JjLXNa0d732HX8haRE05C2Mx6zNUhbWTRwKfdnNXz+Bazw/x04a45FfxnqoUVB5HR6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806839;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oRFZoiyIqOJ1Zt+5XNOczqDPAcAB4gOLNugQyW46yT8=;
	b=VKn1gOolsY+pZsNu2A1iZ/D9Y90oVR1hU+k+3aTJmDREIC9W0VBuMHdeidX9e02sJsZT
	 TZhHipyT7aql7bE8qlYYtR3kx+VC2H93RzW2/jG4tEVvMzVpSqr/xIMW+Qs8nDsF84RPd
	 CyCaJKJ3E4+CBx9pTwG/2smErX2o9Iyr4KMV/fAV1gAAZk19iToC/z7wljVdhS1iSKUOd
	 Gmea3gsQ6cBupaYptTsANJm/CmrLpJUYzXrbg0cz7Pu66V270425WKbFmf5B77nbz0Nmj
	 9/wvqyKi/b4LognXDZs1QlwVbZgOP83bTJIH78KeqW3DSnUQgc7fQZ1BA29UKBXBu1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O1BDiEcq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UXFLSqzX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E2F9606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E2F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O1BDiEcq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UXFLSqzX
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a40B030791
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 09:00:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oRFZoiyIqOJ1Zt+5XNOczqDPAcAB4gOLNugQyW46yT8=; b=O1BDiEcqwH1Nm45J
	fMpBd/ilN/hQlZCyXb1C2kry2l38GNW0r5g+YZ2KANy2mpfqIMzQaNBb2VdxO75D
	FEfJ1Z77ZFLV2nUbdHVMrav4Jm5hzBDmACiRhhcJyj06f6CyW77iBncZAn7DEXk/
	NObEMzv74DrE3wu6RI0p/Ez8FswMFkd+zhiAkGW8ptbl67N+vB4uSHxQBg7SkYRj
	AOtooSzEjoJa5KQjOWiS0i30GKU6K+9Ta2cz4a1JxF7BfqI8XDaViei1mnPtTkOa
	GXZe8v5bbKDTxoZgcOhvr/qM8OrigLNI/WY60P6YZ56tTu9rzbHqbcC+rjft3PI0
	g1IsCQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv2t72-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:00:37 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f3fd180b58so7955415ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806837; x=1797411637; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oRFZoiyIqOJ1Zt+5XNOczqDPAcAB4gOLNugQyW46yT8=;
        b=UXFLSqzXhBemttpPuowBr3OpR9zCtOPd22dYfCd1ZhQOYcNMc+r0gBGtOedvK9gnGy
         PmkJaUn3vTlN3C8kg5sUfu5KdqAomrxY0wWAOqeVcaQXvP8Fv/cxfc+II6FqogtT5xVi
         M4mlOswnSz7g20rm2kevRizbBIJiJZiDtkmDjHWDWbeXDGdYGxsIy0jUg4VWs403FcuW
         P5pnmbsSK4kF17U1Y/u7XHZ40bNidYavHjKrhpyPrv8fuXem4YRrwLIU3Ubir227SyY7
         EI3oXMN+vKiLM3+w/5J1D0Fe/jqLvmQmsTaWO5jum4dc2nvY82CLEXiNopLQyCfn6Jei
         IK3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806837; x=1797411637;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oRFZoiyIqOJ1Zt+5XNOczqDPAcAB4gOLNugQyW46yT8=;
        b=RwuoazGb3yTyY2MyyfskII98NmL8mC7BqqXbaSGg87WUzdj+4o8lTC4Py8GMVpg1wg
         rRntHEUxUID0i26QefjY9h5nERh2mPsyPX+UbsAlOfwJsLUzfgF40ZqcE4wyRYKQWVag
         uWAhygI2Q6dBV29LuDA9tpHwnjgicoc2/WoNGSivbNcqGwFAEkoM3hTppxS4lDhjD+cN
         5V877ctTnAeeeN1WitRw60AtOzPvcWvs8soPnRuHzFK9VvGAOSvRWisLbWvfrgmocs4C
         yOKFugH4TLqdNvw3Uws9GfC9xxV3Gqxp2dLuj4N8TQtFKBVyT6/SAsdemGs/KbtL3bJx
         emSw==
X-Forwarded-Encrypted: i=1; AL+hErGGGYJamc13TlX9jLmNIe2bIW/4Jc7i3Oc5LKZk43YQzZ21XJn3rboaPdNdNagCd0BPmf9/2N/M3mRItEE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXQk+3UFVzjZTpnDP87BrAJM/V9yoTTEVqpbU9IQSGZDLJorod
	8KnC1rWmxh0Tcu2hgUco+6wAe+rWuiCLZBpn977TetDpz2R/RJtnS7EcZmPVkzFiNTRDgHAez69
	2g+NWJVFyGqYvXSTcRh/Kc6IfhdK91UDD7pMvxy9TlNcVcqoNCChrys6VbDpW/a/HbkY=
X-Gm-Gg: AZFdTZcnfVRxTEf4jcuokYZWkPGimUa7nDcw1TZO2iyGiJrny+T5kopGAE1yy9+t+Zf
	fCmGBaYVPNbdcN7Z07rbGtgNnbIefCGrLs6xg1Y1B+ZmzsG6AXUP9qB8rA93Jev2raG7dMg62ri
	wQ7y/0yOg4T3gt7DbZNynog9gYtanvPrIH87ABvaFwy4Oto2JyLaN6ah+ROOuabTtl9RkTark7x
	XoK5sR4A/WhrockLzMENha/jIDm70eETBT0OizVDybyZpkN+vdVxJeNEDKzuOE2Ph7MG6c7SMzb
	kBIJSYRevh839PdiTW3HjeKCmE1KgHsOmmqg1nAguj9UzRiNsFkQd7dRRhOzGXtYqXtQc+lIwiJ
	Ut2LkAzDcunQTzwPef0ssO4ZjpxHnNt4IqKxXIjWT/magSIT87rrfpH2eB8RmOXZMW2ajqbXABc
	NH
X-Received: by 2002:a17:903:3c2f:b0:2f1:7129:3222 with SMTP id d9443c01a7336-2f42c550aacmr20834595ad.62.1796806837331;
        Wed, 09 Dec 2026 01:00:37 -0800 (PST)
X-Received: by 2002:a17:903:3c2f:b0:2f1:7129:3222 with SMTP id d9443c01a7336-2f42c550aacmr20834195ad.62.1796806836918;
        Wed, 09 Dec 2026 01:00:36 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5932sm11963775ad.12.2026.12.09.01.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:36 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:30 +0530
Subject: [PATCH v7 07/11] phy: qualcomm: qmp-combo: Extract common DP PHY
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
Message-Id: <20261209-glymur-phy-v3-v7-7-f4fbde8755a0@oss.qualcomm.com>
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
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796806791; l=5180;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=ITkj96tgPnewAX6big/b0CDeN8fjfKLqlPr9zhPNSKc=;
 b=VRPZWuy7TSjjIYQnYSjObTSicHAiUiVHhvq/Yyud+K/pF7GCFP0Fw/c923Ky9jGmg1DLnCd/z
 AlPRcNZ7vLeAMVdcD+SRlr4kU/bhoiTF23rmCDTHY+xMnqivpKnyW1S
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: eTqEXUp8lu-7oTlD-KofJWcT4CY6nIFR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX43jFGifKOSTk
 oVx0o3RkOlyRG5r909Emn0zR9TonJ6g15tgGvj4ZUPwXK5Av9W7TdoFDc89w9Cd185K1XYTRcyD
 9r4f4X8DSyK+9XU6DCyNPrdB53DNJ+V0nZviaSS7BOURNFPwFozapdconNuMCmR7W8g9eE7BlHC
 mbzCGVANveNqzGMg9JPpLN4DK/zUaBIUeFx4FdByvcDFGgYzWnxpr3cq/rbqlMVeCl1i/GoyqiG
 owEeBl4fKRU9CGf9xTfXS1Tv405HEKOMp3KZnbYQVhEozyF6ciBj8zzVnGnJKeqRr3+sjLGUREH
 ePjRKsT/5OSihl7Ki1HZ5PRuI4q4e/aftcC9L1rVi/IETjYOoYVkZ/cS/7LQLBY67BMKNVEcjjW
 ELfY0Ni2jjEXRg3o2J0dxinLZRLPZ3+9V2h+Ihqta9I6Tkh8N5DuahAKXDahhp44Y9Oy8N6ZZK0
 gh0+9cH30W7Xy9hygLg==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b1918b6 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=WQ39YxX6NF7xrdOXP0YA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-ORIG-GUID: eTqEXUp8lu-7oTlD-KofJWcT4CY6nIFR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfXzJ99jP1qh4Lz
 A58sSpiEtkAZqUbvQ0qzPqEbO7pyp6gI8avRX0OycpuaBwAnuLNR7g4tTsV4jR22z21UXuayP/Q
 qs3cCQ9PCHV3iOJlnQwnDxBzdFGadXc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090032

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
index 2e109b59f009..8d6d1f6a1440 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -3849,6 +3849,62 @@ static void qmp_v4_dp_aux_init(struct qmp_combo *qmp)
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
@@ -3949,48 +4005,10 @@ static int qmp_v456_configure_dp_phy(struct qmp_combo *qmp)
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
@@ -4019,7 +4037,7 @@ static int qmp_v4_configure_dp_phy(struct qmp_combo *qmp)
 	u32 status;
 	int ret;
 
-	ret = qmp_v456_configure_dp_phy(qmp);
+	ret = qmp_combo_configure_dp_phy_common(qmp);
 	if (ret < 0)
 		return ret;
 

-- 
2.34.1

