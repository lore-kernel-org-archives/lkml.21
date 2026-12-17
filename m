Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489425;
	b=a7/lR7UoQiPClgbu/eZ/fDzNJm48zOiGVAwG+Bl+5tEyXrasolzsLdUSLmbegmhrFx4q
	 Nd0bBzp1wbq18kxxG3ek/zSbR7S+DN5Uq3Zx9YRzpgFw0bVZ6Zjgz3ErVSr9Yr5bzOIwR
	 ioXSv+QFHNgvdsAWjnpm2+RBQPaUdrP9Mh60WVxHQth8HObQe6wFPfSRhA4WJNhU5XFKQ
	 +5/SHQZkBaDW480w4dW+h5G7UfwfoXkqujtH+uRP6iHUs5fuiCpYda6c3HTt0L6zdehfx
	 DJ0UsNrZglfZaghfseG/WvBPu12HVraeLY8tuXJkDzYvZuNVPp+R3djdZ3xtQjJ6Wgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489425;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2FkyWTKtlIhKyaH/XJv2ivNCPlUkM3sQkaP1OjS3oX8=;
	b=yJLpPrzi0bkZVh81O9gjEyINwg3ITWKUP/q67OK8hRZHDOfLjy9Pvmm/8F4KMOpNHpkQ
	 3FY60xtRJ1CKVki7T99SZH15gc0PmeCQNxLv/ll3gHKVapTl0e09UktRsn9GLjd6sIsb2
	 PQl8VvH3jBQiAwS1Si4c83x+mCVqok/lYv1cjmi/maZecbvDiuR924yG//KYQ2J2rmyEq
	 /ACfHRkKm3XClYyLghlXNcffP0SsgUIDfrsuMc7mjFXlaeJt8GyE0Fscatf+kDizRE3+N
	 IlLu1360qbu1EzFmF5975qWU6vdOe8mj9SN2PyK/QYcWGxZEr2+Kkv8zIB1U9aKckBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CA7yZY9p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZyFDUbQM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C913606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:37:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C913606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CA7yZY9p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZyFDUbQM
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3atpq2231192
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:37:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2FkyWTKtlIhKyaH/XJv2ivNCPlUkM3sQkaP1OjS3oX8=; b=CA7yZY9pE07663M9
	/DXaRHciFEQ+n8i257C78Uha+AuIEW7Xmdvl+CUHPMsjz9ZanSIrbX5oIPsPmUZb
	c2IMOQ9/1D80ELfnnwfb8DFGvtF4t04VulabCe53bPsrDGNRe9eAS2Rv6Unv3LlS
	37aLkpqN3L2y4TpWViOrjh/s4gbSZivgGGyJIXiUvpdWaRdh7ibhkewckxn1A497
	+rcReoF218lOjCY9TLBimUkpVKPF7h0gYhTXjeMJ8SbYNIBlrvro27U1AANfd5Bd
	0tgSoT59pUU7om6jTwomSDg+UdpB4KxTIRUeWSdXkYJ9F6D9YNdgEXmqLiSkLS/Y
	c+L6SQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsvegj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:37:04 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2edd25534afso5300085ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:37:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489424; x=1798094224; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2FkyWTKtlIhKyaH/XJv2ivNCPlUkM3sQkaP1OjS3oX8=;
        b=ZyFDUbQMGVI4mOPzQnc76UjotoUZWsgd8sGg1twUzRXLx1icpBkapIJHXDxtq2QkIH
         1kPbgo0rzSOEG6kfQwLquBrlocNnaEO3cuQdSnxT4R6hZAgvr5U0yv6seUL8MUET10P5
         YC3bdJGeTDsNSKmWaXmW40guSyRWxqkVUAa5jl6v48vTkmtJlkMJ5pEU/WBy3jPgD+Zv
         p6U8PXTDKTkja1wejo1lZ+wZfT2JoqDoYsCVaVru3Uyg/EeBBcM0dskIN9D2CKAXcfdV
         WGebiOk2RburQdNTqMmWeKf/N5S/Dwf1M2VNgSccJupxQDmNxRGaFl5+0TnoLHWx/A22
         ju+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489424; x=1798094224;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2FkyWTKtlIhKyaH/XJv2ivNCPlUkM3sQkaP1OjS3oX8=;
        b=zabSaM9byfrrlUQdgQrflOhoQqzShvLOHd+D9a+KWQq9zzGjKZd9GlFAPrNlprioL9
         yjstk6T0KMOV34iAgdPu939jssH5sgfFsEMQExML2qM1WOEGCwKvQVjwa1ka+aq2w7A4
         TOoxorEJ8jjGBvLlHFdNek/Jofa0DQwvlJxiMg/oocFYbqYXUqTQIvRGByaQeYnNQ6Nu
         9rUJ1Xhc4vZWtqWOehz4qjwE1jxUlk3OvFaTBnusZMsz9ORyJMqTc5eWTYJX6vc5yD80
         vPmbrTY0obbFXXSLMvaaXM34T66Mt/g9jEcZv+Wuz5eXhIR7mOUTA1wr9/bVhK9G8GQl
         5Zqg==
X-Forwarded-Encrypted: i=1; AL+hErEBAGgK6CdHt6MWx8c23haKGYeVKsm3OdZX1jLO5i9IP5sCmXUqAx4xtO10fkIUUpFh9VWgMihDF72Feus=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHQu7lqnniPOBk8QfTmSbwcNwJS1595oUti6ac8aMwgB3rcmyM
	JxH3T1JVkTwiDVWs0yXehXArGO/uNl/uIVaKTRL5bzw4hzvNKtYh2d8gizEKp38bmunVdwDN0pe
	b7RPbH8CzXBVK1EKN5/yR9OSVR/+wuHGNmtL2MS42kc8oGBOffPJM6zw4sh65YlO/Z3A=
X-Gm-Gg: AZFdTZfXPYh6skuqNcmiyGL8DbGC47Cv4KpS4TuGBfAm8RQQrQG2Gg4jZKZAIUa5rdU
	ilZu+GjMvkitUEEw9iVgdOIFdYuipvcHG+Dor1IFzunx/aTPvbpjStVDVG/XzLqzpP2WQ8IGBBj
	iMobBLcv6SRUXdfa9iosC6Sqok/eHHCS5QcOkRl9t7rqJbJgDkDSXxMwebPeSkitgX3mJNvfcKq
	DKo0aN185pnK1kSFERqlWdLdePZAt+N40Wage9q3n6Xe4IUjju4Pn87jwsuWbqpgBXM1SMZm494
	XVqWSdrIoSnTzSVf5B+7DIlJLIQkyN0CRHd3xjXTcH+O9qM4bNYH4mp8TfS7cGATk+c3opo8Ggo
	01j614RrnFRxplRHFpwoOuFzsUDKQ7l0Qhy5zRmydtmFjzCQC/58EYVG559by8mEcSDYiIRx828
	W1lBFyVq/83Wk=
X-Received: by 2002:a17:903:3805:b0:2e9:6b5b:3db6 with SMTP id d9443c01a7336-2f548a2ed46mr9258095ad.30.1797489423927;
        Wed, 16 Dec 2026 22:37:03 -0800 (PST)
X-Received: by 2002:a17:903:3805:b0:2e9:6b5b:3db6 with SMTP id d9443c01a7336-2f548a2ed46mr9257925ad.30.1797489423501;
        Wed, 16 Dec 2026 22:37:03 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm65771695ad.13.2026.12.16.22.36.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:37:03 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:06:21 +0530
Subject: [PATCH v8 05/10] phy: qualcomm: qmp-combo: Add hardware-specific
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
Message-Id: <20261217-glymur-phy-v3-v8-5-404b959b4d03@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797489389; l=7144;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=VpXk7JlDFIjcy0LE2kLwcNYJtTpv9MJW4k3T4S/KQg4=;
 b=Ak5npcGRngIuLujGQ4y5KvNdzrhjZMe8jSk71Piv6t7KUyILb5aY85yw+0Xf1DA4tkpPuK+Xk
 SIV5VAzCCOXCE0F7HAf6vIFpk1PwNxH+yDt6kXKIU+2LqVNlOBB+JDD
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b238310 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=ewTIzfVZd68T06PS6vkA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-GUID: 0ZsR9Ej56Axkhmu1WY0JfPkovBWKfzWd
X-Proofpoint-ORIG-GUID: 0ZsR9Ej56Axkhmu1WY0JfPkovBWKfzWd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX2E3u4n0aMONR
 ePnJchvZqtFxdi62pWrzcjssqqXFILeifo/ugZHb43RGMKvqg7sc76fwsXyFDiT4JtLfAzHuxna
 J0hwhTbjU0tYOGJs8vOzUgGguetXk9yD+ZpoY8mVdAT+h+LIMKCx4qHLbKPd7P2V7Ya/dcCRanu
 TUVvKXG67h+ndNmOntyoHXcPGYf3Yz5/WrX5gUVphKLjE50Nr4R05Go8uNyaw8+Zko0lhayx0Xc
 /Dz585PYM/b8+Sy9RGkDlOhLVzgNKOaeBEvYF7A4wElBl7/i27lTica6BewRgX+em5f2Wbx+D5E
 oi8UKuBUZDhirOxna0uHRT0+5S74cjKO3iVnfn+QhhfzwyfdE1UBezI1kktlpbGeUu/DADWLtvM
 5ktzatVUzYDTOAYii0NH5cUXsejGZBMmSpQ5h7YAn/7JaS3JT4xVJRMEbdCx/9HWXhPSxpr2jXv
 Lpagnqa8nIk8UnhRlCQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfXwpSAFphWUCei
 BSeARRHG8c/cfeIgxFaXdwEpETBDzGgkPHSIL4OK+56fhF8p+t7e+k5yQ/e6f5iXg1ovIyiC44H
 e+Wtyj1lI71et29hvKmuxTCUExtA0/I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026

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

