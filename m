Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512287;
	b=JcgcnWtl6mH0JlBoBz34O768qLNnlKbYSaDDI2fRw7BzGD/xOiYcl1fbaI4DuZtp3NB4
	 ap2xsYFneJHpeF73CCPiBLx+ynzupjshLaD/TwNX6uk6dSKib15KPgiwiofDQ5Kj1X40g
	 4C5n7GbxOfpnpehOUEcwz/U4gPhxwA1nSERF14mUNy+By6oybzYuY1+6sCw7qrRcHBI8v
	 xKbLOVi1KauxBMYJOFZB82qpWWP6Zli6ZDXanb52gmjZG1wubYvkfGT0YDajgvrkEvcFJ
	 Fd5F0xp5xM58p7yczMJwJkg948SYQwzjW5HvJnp5swijSdBIZ++yvJHGC25wWKPcdow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512287;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5h+wxcUdHgpIPtbiMzeEzXB9dHHtRNqzVgG1nLSC5CQ=;
	b=B4p6+bcMYssEHCId6I0MpqwkkohRZkVZ05QUAMsDQw80gsvGAaucBnXuY3s/knmz3jyf
	 IEj0cXtCl0H/Bv8Qyr7ofQOryA4jAqm/mlv1C0MSoZUAq05c3FwpSYR7Lz+pBej8e2ERb
	 lsc9QXw++ZPN38daQuyldmAhC5+Nk2h+KLgbj62RB7eVR+IvyhqeMn5A5jI3qPV2CJJmx
	 XRiVHeenniSnf3R6vl2dAbPbbv2uw4lfY9o+VDGs2BgyubFRxSrE3WSpTnlqdSwy+VptZ
	 +FdbcEI7gTbHOsJGWJZP/4YAZ7RZ2apuDnLt3OOgRkjCV0pUl8H3aAYw+3TmgyxR9IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mu0VDTTL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aA+lNZDs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84EC4606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84EC4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mu0VDTTL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aA+lNZDs
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQbFN3295477
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:58:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5h+wxcUdHgpIPtbiMzeEzXB9dHHtRNqzVgG1nLSC5CQ=; b=Mu0VDTTLiFrcYPah
	ikg1LrZQsYcfDygPczGpmYNE9p+tOakqDOkqSMbfJy626ap234rEjpg2EIKdktYF
	2+khb4NpX4lqllC57RZhhaflCiESLPt1UYiH8xYA6b/Sc6tT2HV3XlK2z3vHFAbn
	7px/SPnT5+v15Agn1pjqzBWztRMIFw/Ffc3QE1XSu4R/mA31PCGARdDpQKNiypRm
	wJ2NZxPj6df9EaJZM0U7RNSXLJWIDhrw+pYgT0sdBQyfEfaEqawQCvAnMhYzhLIq
	0+KmNdoCpv8LzXnCEevz0hbQF/xKqlkfF833Y6VFths5wmdIli/bCzGLZKiVee4/
	F37apw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e3ykb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:58:05 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce3e8479190so768955a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:58:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797512284; x=1798117084; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5h+wxcUdHgpIPtbiMzeEzXB9dHHtRNqzVgG1nLSC5CQ=;
        b=aA+lNZDsmNCqrs/hdDbNasEMYCV9tcS/E/pNagVyXsAZ+G8Fb4Rzrr9AYUpge2nMVL
         zedHSg3KLkWwjK6QLMwKuqEdVWXs4BKQr3VqNFbf2QjT/yqwrN8M2zmaoRMnREraFcBz
         bnslrv0c61vNekdulU7sPKYY+0OGDJOSJN5bVmu5WWQD+G3e67DWQ+J+Rmn0BMckmRNl
         mmhMCjzjXikRgbmgCo3Q4nbP4qksEcyi9W6IDpHRnbcNefamd2kZ3AmpDQc9iCZCXki6
         IF6wdoJ/fZww8biCFUa3qZX2+Tcy8LSTDtnXX8Ugehz0ADGSILPPyXsoErx42DP+4rDP
         47oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512284; x=1798117084;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5h+wxcUdHgpIPtbiMzeEzXB9dHHtRNqzVgG1nLSC5CQ=;
        b=lNFKn8R1qoQ1VP/va29fU6BTEQFnH1im/3ZV5l8VJ9j6r/XZQTLiSjX2rgok/23DdG
         ud1ODDUcVEwFCScvNAHzLzQ31sK/owCZ2sIbGhMumJ4Tl3Vnj8s31CIBY39duwSNhTeN
         PTX9uAfPiGNEXEv2SEdZhzHENzkPbYd5K1B96qcGwY+vjx2Eou9k70Y5g5P1cB5wqJXJ
         f7PhUoDkJ2JQU+Ybw0KRY2G4zpZklLBZjMYhzX9Qto2LAYxC/UMXLtSqR3ElFVfjP17z
         5WB3AR3pe6Sog4pLf12d7lNZcyIrwg/7IS4b+N4zeGowEFwMLCVZUDSZaXhxc0KRO2Fy
         SJaw==
X-Forwarded-Encrypted: i=1; AL+hErELLKKqlD5uFbts3fWmu162f3bLnyXey9t6DkQ+kN8YQWViU7BdWgOQY6J+XSqJUH+nhj7ivQQ8KnZm0vk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOBonAqNbAsYW9hvm6I1B4IwwUemh/R7WDEfYP/AYlhN1V6eHM
	n8431eZAtML2rP55uxPCGvDvu9V78yNz3j8IZGn01lGx5u5+3pR1P890Hc3yVWU5OiQS3vB77VP
	63eF+qbAVlRFLsVsG3qlAygNhKSOUz8WEsTNAaFweAhBYob/5ohe7w0tbT0FTkUiN4uA=
X-Gm-Gg: AZFdTZdL+S7Oiewb4WVSBCOPjE0qXrNOp7vtOy1S5c4FD1T0h5UtJu2pmlwRyye8a3x
	/Erk/xdn14JmD/6ihqpmng1LRTqrml+IWjfCohDdyszRjFOtOyEdrg5ehyF3gzS/oF1nvFDCCBi
	QdHWHDKprPdeEEAGkvEFspP8kb3Xb1RgBupiIIiGfa2NAuUNdPGfI70CGJ7KBfVfRYsQ0TVE0vg
	1lgXdb9BIbCdpalR1112ffLrjgs7PgkpKgUE7VLyZTkht7c24mtjs+yYu8p0zJ7oPWWwULdGZv/
	uQ2FDlWKuW7hI/uwjZZbDNwyTn9MPkBY8WzwOjP/8US7IZvlmugdcoXL1GX0pyhmZB2S9Zrxuls
	iGhXfObUAukMou8TkuUgkg5zujBGpP4+dSBRoAJqgDznEnSnrj70GFObt6Nbxa2ihbAn7AEd1y4
	H0zizzIedTXbk=
X-Received: by 2002:a05:6a20:7f9a:b0:42a:7eb9:a1f1 with SMTP id adf61e73a8af0-42a7eb9a327mr666582637.35.1797512283566;
        Thu, 17 Dec 2026 04:58:03 -0800 (PST)
X-Received: by 2002:a05:6a20:7f9a:b0:42a:7eb9:a1f1 with SMTP id adf61e73a8af0-42a7eb9a327mr666558637.35.1797512283044;
        Thu, 17 Dec 2026 04:58:03 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf68d5esm6009495a12.12.2026.12.17.04.57.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:58:02 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:27:10 +0530
Subject: [PATCH v9 07/10] phy: qualcomm: qmp-combo: Extract common DP PHY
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
Message-Id: <20261217-glymur-phy-v3-v9-7-d3562462dfc1@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
In-Reply-To: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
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
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512239; l=5180;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=46C4WvjSAI5T3Wx5veaRFqesHu9bx7rXqyUPUTqY+3E=;
 b=ci1hIPSYrPv1Jnr+wm/qilXJGIh3PzberI/VZiCyn2ikygfB4u58XBUjaPRI4c+Pyh9dyWiG8
 Gc6BfR2BWj7Cxhy91PzTTzGqd6ds0beFLTgkIacuF/d24EyNXxW4jML
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23dc5d cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=WQ39YxX6NF7xrdOXP0YA:9
 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-GUID: O4PG1bdll1X1oulTSoJ54QOfTgXuzxuy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfXwBkjwysfJxvZ
 Y4sByA8pOfKnET9jyqAgdHJJEt/VYbI9lpfIrL6SQcSmgJzR23GZqq/z077DCbxKXLAHmZF2SjV
 yDSLU6FTMpy6EYMxfroKFL44NVRRzaU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX+0lwH9/yibPF
 65Qnh18TNeSXjnWtE90ywGSD7TW41J/1N31d8+nZnBQQxDpRit043CKndVp5XY25qerAHYr40RL
 OnELIswqPFhjw2gABQso36zwYPP/fdTltf7/u76bWEDk0R4YLGcT8Al7ZV3OfCUudjQAX304PS0
 gAbWdbcJ7WWGykmTv1gacu3Z6d34mBnOXF4sYoMk6PB1ihjUsAjOTybM5kGWCj40MMSRSnVqj3a
 ZIOFs4uvkMHnPHIpQWVYomBYW5GBS9ARLf0dgOmmQSb8CmxX+o/ZOns65/IKbBQ5HXdcf+5HAVb
 4kX97hmSyjwmqMMESj0YQdzJE2JOvzTr28VH3hD4NAy4d6LYIi8eBq4iTZRuY3rOvpyslVvQM4h
 xTgmFPFumqeAnG6sJGB0lMoFrFw9Xj64TonapHXWzJ6+5ptg6qZaGV3J5CBYRn54ZzEhpmQXJ5i
 AB5owqGi+vEIXaW6wLg==
X-Proofpoint-ORIG-GUID: O4PG1bdll1X1oulTSoJ54QOfTgXuzxuy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170051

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

