Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512275;
	b=vJ/e0fUpOflQCEw0khHVYF/GHDrDC9Ztl1VRwsAf9PApLOwO8b9PYh3pVFNLpqYMFBLX
	 ivNROzdQsSDNDn0ldj4AUkZ7xGc8jRmYLXFsFwdfuXbPI0XgBWPS3ykLtOISyRK13H0Jj
	 d2Aq68thS7YXRXyMNDjpHzEkW9d80/SvFaoZBxP6bZBOcUZhrC7GmPCPzz4WlawTCiK8f
	 NRaWsardxx9BjZZgglW1jTNwVBGFrkHGEh9taeawdi7cGckxXmmOMSAYr8Yjl1jQKV+PN
	 CKbT5ycYmwL2MeGzUrYUOmsGdXDB2CeR43i0LvBBIKryXdcktdPCniXOji0ZT86gJUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2FkyWTKtlIhKyaH/XJv2ivNCPlUkM3sQkaP1OjS3oX8=;
	b=gD2Dk8Wmv4CQHblPbZ/E8ZUOck1WWehgjClXwuw/LgBLKhcE29BdnTQOeb5x29OT4Ej/
	 ZA3yl3j3IZpFrPp1JtU3mlCexumeSNmw4mGf9INHxeFbgg0yh8HtytUaPiCGguzPrHOzK
	 ad0ZHbYta3JH5VLu6tPezo0BDzn6s1ECCzP9+07XeBJn6yq1dEF1eDyTkYabE6wELuhtV
	 dQU0tzJiIRgZgncXj17zwLf3Qnn9cVgpNS3DlHY02uVw3nWa68a+OqpyJLp1oHSnWt/tQ
	 4A7I/e3/8SSTfUTIL9XqhQjl2IPOGL7GF+rWJgx9gjLR53u46MG5c+o7e+YD5f0q/aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WXrKk2PO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="K/2ooVrf";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C93C0606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C93C0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WXrKk2PO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K/2ooVrf
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQVLk392380
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:57:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2FkyWTKtlIhKyaH/XJv2ivNCPlUkM3sQkaP1OjS3oX8=; b=WXrKk2POVdxXeoda
	byX20CG2V+zbJYQHwRUj08IdD/fGMy4w4VnWm8oh9DTpiqFUr68hl/jfuG7TxPOH
	FoHLwlgtTVB4WVXTXdmKN3X/jDVYeqz+Sg4KR02mBXMU8q2FLnsAOwO7c4e4yJ6p
	vtYLv6fNQrJcJk7Qq3DmOAB9vH6H3xySCg+b/NTqieVezDTwrZdMXo3Sc1eHDKJA
	VC4cotXbBGfYpaZZFJGvA5E+j1pSdf0ZH2A+nCedSJaG21U5ldLzGHK3hDE1Y8bE
	MRfGatC53L91hMIyXQoj4ByTr49OVjUknhl/m2lRkOTyUyafGJb9qknfZC67yCvZ
	AuAiJA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunrhct-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:57:54 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso727925a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797512273; x=1798117073; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2FkyWTKtlIhKyaH/XJv2ivNCPlUkM3sQkaP1OjS3oX8=;
        b=K/2ooVrf3OeYOL70QtsQ1rG5nKGri/IO56caNPxyjFaiJdeeKF94ypLnFpHlQZfIIF
         l6FQRjxMv281CF9CTrWSptFB1u8zqqHF7c8yoXwDNj55v/A1MDHLbaxqs3KNrkWtylRE
         1NonTa3qik0p3o6ITw6oH8Au2FElwLdqFE5ypiriOeq2V5Jaj4uDsUd//lEL2SwBJcWj
         ubsDkAnJ983C4A2IHppZttZZFNsz5/4kDqn84V200zpPp0P3RTfsUDHPvkcXemN/Jbys
         ofAm5xSs8/lFhIVJG/LQ3dhIDwf3VqF/tJDHofICPkIjYljngd6DMnNTQaIymOebiLkl
         A84g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512273; x=1798117073;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2FkyWTKtlIhKyaH/XJv2ivNCPlUkM3sQkaP1OjS3oX8=;
        b=YkRu55JOC6jhljZksj+lmX+3uwxEUn/w10VL/+1fyxnb7yaBnWoBLdkpkmAlPfAnd4
         has2vlYilCInvxMUc5vjoa7vlhQSm5xA1hunqoMwKzRbPJLKT52MeMSDAjBRfNBQ6h6F
         OCvu3k2xe6mcNZpsviqROSagSGOJZXMbNStEjMqRuqbYfE5iqoMdRwNKkJ38kc7K/Vje
         c1ntDjihMS7XGr3sVIAMOExfNiL4doOQwtfc3zzC1hzTrWbIZ0e3QuF+2gf8jY9UGZeK
         fGFNMEzlJ9sNVyMcW8h5A518sSHN/m7dMXxRRyJMakZCzo7Z59Hcj8QhxwVzfu2UpZA5
         bt/Q==
X-Forwarded-Encrypted: i=1; AL+hErG9+x6TqB34FTZ6KZv3ibPrpj1jPtm3PayirUW2rZBI14ZEUq8JJAZvVLr+OT/TGWLm78NlKXtaH+UpnFc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHk4xHoh04DGXNXeb+czpcPAULBqqWr+POi4Ddzacxms0pisv1S
	0KXc+3NaHPMPGg49DoNlHzLMYZ6/ecxpRBZGX4AMmJh3qPMewMF0eSkfT/sQ3q7sTvC+ELrkkJs
	/nAzly2+4uI6pbFCKd4iXpKKlK4qsdxL/VD4daJCpIe73KzriGN8omIRTnTyXM3qN3r8=
X-Gm-Gg: AZFdTZd55FN65tEETQYxHkT6KR4j1rncomBXnS+YTEEXM92w9EBcHXl6d/tMihN9Hse
	DQn6sus1hlkiRwhtaoWi+QtewSNzLjp82b6A7///SKRzLEZSKgUzbx2RHhx5sy2RAby04X8ghhh
	4x4YLArrMm0elJEw7Qb0/9aD+9UQjKqZw0i8G1WD5wITjdK4NF6S7qMgpr5wfo+csEsqgwbyKLX
	lUxCPY/CqIkmUjY0TtihJVzyZZpm7VJzIG/fumx/0xPj2EOw5knaUJTAPed/NI8pGvZblnfqIYY
	puarXms3TJyPFJ3OvBcD/XSQASxUhu7VRprridlFXk8vuhKrfCaZG+ne+cF4pqnJgdu79gkYw6S
	CkMfqwwW3vAOPh2AYd7gqLpSqXqMpgExhvhIpidsB/Iq+7n/jXgsR/Qxxruy+8AeNsocG6NOia1
	xd5pauz8mUgXA=
X-Received: by 2002:a17:90b:4410:b0:3a2:b16d:928b with SMTP id 98e67ed59e1d1-3b97029e51amr1377885a91.46.1797512273178;
        Thu, 17 Dec 2026 04:57:53 -0800 (PST)
X-Received: by 2002:a17:90b:4410:b0:3a2:b16d:928b with SMTP id 98e67ed59e1d1-3b97029e51amr1377869a91.46.1797512272665;
        Thu, 17 Dec 2026 04:57:52 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf68d5esm6009495a12.12.2026.12.17.04.57.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:57:52 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:27:08 +0530
Subject: [PATCH v9 05/10] phy: qualcomm: qmp-combo: Add hardware-specific
 dp_aux_cfg2 and dp_phy_cfg1 fields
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
Message-Id: <20261217-glymur-phy-v3-v9-5-d3562462dfc1@oss.qualcomm.com>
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
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512239; l=7144;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=VpXk7JlDFIjcy0LE2kLwcNYJtTpv9MJW4k3T4S/KQg4=;
 b=A4l19G0dpypXf2ZzWMc9qv6DXInflZ1dRW8fDxLcNN/mZcTK4R9yTetmhDKs0OUzOsT4aAE62
 pYHkPizmVoQCDSsFsxS0sG0w6kwnh69cR5wZVd4owMZV76f+u7PwkaP
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX3ddgrmTETr2s
 29BtP+5FVAeVPiLXnIfKy8jNg9K17Pbevy8OhUab2PqNtw1x0EgLmwfEWZD2TccWWokZ8Rw7vrw
 FInokFFJnQQf2+vY7q/ZFxDgFPbY3rY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfXyUSE1eQrpSx5
 pgHMPx1va+xlsCMH0y2MFH9hxHSlbW851MM8bCPIPlHpdOiiD1YFopawHix8cHZr1wPhHZ01+v/
 tlx4Uby1kGOP8BI4ja8GbDv3za1ps6iSFPqqLP+l8vdkCiVPmkM0Ip7fVmY8vqXjVoeHuLJleam
 d52sWv2wPKP9MM/lXnUSKFmZxDeN7osCAgo8vq/InunxA1ODO57gJ7tsN8R/KN0GR1Y3q3puzSD
 PCHfLKE8Wk7MzdiScjtwa7IBG3UVPanaAAo90loGwhD9yjKShZ5mZZpRI4WsJD+JLuqk8XLW23G
 H8Ux4L7NhvteYPkrEFNkhZM54dscsW44EBR5hnQD8z9pUHNMtgo7A1GqrAXAx8YrXAQCNbt/A61
 b+sHWuSpvZKg6BuLDWn4iPwvhhGX4H9j9RMEr0y6o6vnYd9gksYYVt6HH2uVUAJv+uVgdMPMLls
 FkgsKmTwD8jsX/7BZ9g==
X-Proofpoint-GUID: Uq0NWmNlhhQw5kth2h9a3B96RBTEV7Hn
X-Proofpoint-ORIG-GUID: Uq0NWmNlhhQw5kth2h9a3B96RBTEV7Hn
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23dc52 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=ewTIzfVZd68T06PS6vkA:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170051

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Add dp_aux_cfg2 and dp_phy_cfg1 fields to qmp_phy_cfg to allow
hardware-specific DP PHY register values to be specified per-platform
rather than hardcoded in the configure functions.

Define named constants QSERDES_DP_PHY_AUX_CFG2_V456/V8 and
QSERDES_DP_PHY_CFG1_V456/V8 for better readability and maintainability.

Populate the new fields in all existing DP PHY cfg structures:
- V456-based platforms (sar2130p, sc8180x, sc8280xp, x1e80100, sm8250,
  sm8350, sm8475, sm8550, sm8650, sm8750, nord) use V456 constants
- Glymur (V8) uses V8 constants

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 39 ++++++++++++++++++++++++++++++-
 1 file changed, 38 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 916bf07e9aa8..56c5a7022bc0 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2503,6 +2503,14 @@ static const struct qmp_combo_lane_mapping dp_data_lanes[] = {
 
 struct qmp_combo;
 
+/* DP PHY AUX_CFG2 register values for different hardware versions */
+#define QSERDES_DP_PHY_AUX_CFG2_V456		0xa4
+#define QSERDES_DP_PHY_AUX_CFG2_V8		0x06
+
+/* DP PHY CFG_1 register values for different hardware versions */
+#define QSERDES_DP_PHY_CFG1_V456		0x0f
+#define QSERDES_DP_PHY_CFG1_V8			0x2f
+
 struct qmp_combo_offsets {
 	u16 com;
 	u16 txa;
@@ -2568,6 +2576,12 @@ struct qmp_phy_cfg {
 	int (*calibrate_dp_phy)(struct qmp_combo *qmp);
 	void (*dp_aux_init)(struct qmp_combo *qmp);
 
+	/* DP PHY AUX_CFG2 register value (hardware-specific) */
+	unsigned int dp_aux_cfg2;
+
+	/* DP PHY CFG_1 register value (hardware-specific) */
+	unsigned int dp_phy_cfg1;
+
 	/* Set if DP mode configuration should ignore TypeC orientation */
 	bool dp_mode_ignore_reverse;
 
@@ -2823,6 +2837,8 @@ static const struct qmp_phy_cfg sar2130p_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v6_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
@@ -2959,6 +2975,8 @@ static const struct qmp_phy_cfg sc8180x_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3005,6 +3023,8 @@ static const struct qmp_phy_cfg sc8280xp_usb43dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3050,6 +3070,8 @@ static const struct qmp_phy_cfg x1e80100_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3159,6 +3181,8 @@ static const struct qmp_phy_cfg sm8250_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3207,6 +3231,8 @@ static const struct qmp_phy_cfg sm8350_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3254,6 +3280,8 @@ static const struct qmp_phy_cfg sm8475_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v6_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
@@ -3299,6 +3327,8 @@ static const struct qmp_phy_cfg sm8550_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v6_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
@@ -3344,6 +3374,8 @@ static const struct qmp_phy_cfg sm8650_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v6_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
@@ -3389,6 +3421,8 @@ static const struct qmp_phy_cfg sm8750_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v8_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
@@ -3434,7 +3468,8 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v8_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v8_configure_dp_phy,
-
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V8,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V8,
 	.dp_mode_ignore_reverse	= true,
 
 	.regs			= qmp_v8_n3_usb43dpphy_regs_layout,
@@ -3481,6 +3516,8 @@ static const struct qmp_phy_cfg nord_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v6_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,

-- 
2.34.1

