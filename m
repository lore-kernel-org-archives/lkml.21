Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512258;
	b=l7RMYqkbCf9YtdJlVGTcRmZYS2B+NxHtnIXT/92YnDzODZULbqHKBnnNeEMt6PHdBOor
	 Dm/SQoSwU4hStRyxMOqUY0scjfQv0JJg/4Zm6jfmT8K4jihUvZ4spV8M3FCMHl0ZRTr1u
	 K5aZZHBCLyZP2NOC2umpF3EDBQ43OBemydgvzIrjytDUSKcGq9QQLQj7lPfeO8gtDCwxL
	 iHWz/cOerxInb2T+JPxmfPcdhymUoTVOqUj+BQO67mnw8NParNFm1He7pK6kUYtQNwJEV
	 vCR8YtANNImq971mEMWop81VdAO0FeOxSTm/wMXZdcvBD56kPB3gpy6hNJkJ0VaJ+qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512258;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZYN+Oihrijo9JWzaSdPm6IywLhZTI5M9mtM7VKk3Ycc=;
	b=ODLerEOgd/OwjkgdEfkwJaUdP2DhTvvCYVC1UHQg87kFhWUPPJJSPvw+r0+6/FDdL4hw
	 PcSzwn1cIfuSJPSaxEgPvTSU1KY1d7Q9aCXeUyPRs/FekSxVdBM+qVLE5rkMp0jaUCeIL
	 71dVUvgzRRA+MahQ8jYT/O/ALD/7U0tHtdOZP72xs5Vsw1Bakdlwi20B2PDbPX49rngl9
	 qIQAX+Lsu+TI+/gZxPCT7dBFCKZ+gDH/8eh7BqZXcbaSatt879bsVqDYKh1wiQMRM8RVq
	 qsP+z7nLy6Crcz0flI0RcGEt2FMmMuUa1ibrN+99VqXxTOHT4X5ZrtROjLyoHGeXLzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SlaFEiJL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UYRbQdqO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE40606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FE40606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SlaFEiJL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UYRbQdqO
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQYvx3289467
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:57:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZYN+Oihrijo9JWzaSdPm6IywLhZTI5M9mtM7VKk3Ycc=; b=SlaFEiJL/PIJPT6C
	tbDUORogrJZbqYjrzkd/CDxdamnNYb62EUVaozBgkQ/tUfbz0L5jJbSLjuW0Xl9h
	is5ihdSabvl5QLXQk/mLoiamjrQAROM5QHo/kzoGNgJ/vSxgGIGBeAPfevmR6wPy
	4y498P7TyxKkWKCc/jYyTbZHKm8mIgub8KSOmHVlNsCKtcrQgQrZ5Z3yBtalO2bY
	TQPzizx1upENAUJ9qKfcsFswSR81g5yEY9fqWW/fDd9shHFNXI0FBX2HVgL5CjI9
	wgYHLbrLGYsOLCtaa8MQus0cDhgP2bgpK9Xf0UYYAquL6fr7ql1TpWTUiGeJkuYr
	OL6qXQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yh8df-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:57:37 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so1029338a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:57:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797512257; x=1798117057; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZYN+Oihrijo9JWzaSdPm6IywLhZTI5M9mtM7VKk3Ycc=;
        b=UYRbQdqOr45vJuXiHsInHos9i6sEWiSBOx17F94FQu6rlcHwhpk7GedkDKAlJUH+Nx
         zuZhiryWikTXQAvAQw3qkQTZc2iaW/F+dnC3xnZVvMNgZngETk8EgC1JEQ33bOH90Lkj
         cqTQBWgi8LiupqePkC1LPA//BMs9xuzhycdz/Y20CblWVpqw6fElMnDneDV777ICNs6u
         ut7vrxk1nz7G+GTBzmDgQvSUj7epioipE9zoBtRQoXktg87ZT2NU72ETJ163laev6ewA
         tqCKbRSBqX5DZNuwGQcifzRNqTaE5UMTTcOFypUZgGxtDQHQK1eMRhS0umnKHJlkxyr+
         lVcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512257; x=1798117057;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZYN+Oihrijo9JWzaSdPm6IywLhZTI5M9mtM7VKk3Ycc=;
        b=BxXhfgyzdDYbwR54DYFL+iUgy87k9boTZmW6dPNMaIyf2xCPI3R2BX05+b5cg2+t2p
         vGEH0TDZgx4c4K+ykylEb7PqJBrRMEyEeG41umsQRCar+qlcG0awBe9xa2IZaTdAoAL4
         HqtjQEkpzXy35A27+Mywy/46Kb+iPYtXaUco5Upe7C3eRXsvFba4DqhPAJxn+2oGQ82m
         XbuOL3rrI3VLx+nXJmqSojupaDW2Pnddbk3bwAe6+2ZCtXgOLgIaDhjzcm+IyzSvFLhJ
         7RVW9DjlgagaHtnj9S5amrzKznawFdBobKSpPw52M5Dek7xHr3sYU3gi56oAVJvBoAO/
         Cu0w==
X-Forwarded-Encrypted: i=1; AL+hErH8lc73eSySx6TAJx/KT0dJ5+7yoH3pURfC1/kETScoN48A4NiNpXfl6l8eMr56zwktEqLAF2dLTORBwO0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtY3TOSLqG/EFy6F0P/6WAd63xNDPXdOfDiz4S4jvT6Py7Qh2X
	i6637cWfOE3JLJHW2ruQggqL5ll/0qbOYXEz5W9Av59w0+865G0k2ZveSRimbWb44Ep69HwkXOT
	KzgLdUAqsHBewSw/2bWfMvPXio2qh+bbgQDrxdjjhsBJiT6rAQ0S1bvQmVVyNkvpgpU4=
X-Gm-Gg: AZFdTZccOZUDATh/R9Nuc8NXyBpOiAlTQQYV5P4vmzB0SgUSQlwIs1vH9wrHq2POONL
	o5WZzlAX9eZVu1lzlVlHcZ/vo+UB1N6YBM0UFQFsxSuAXnpXnrbdrujWcVIcn1HfQYVgPg/Ux87
	6ZXrPG2qO7ahE0I2UVqGZK8WGwvgdDJewxA6x4A9MyI3FIk8m6i9l65nGViKjMoQdF1X3IsFkdK
	stNJKQrXsTBTJRdFoWcZhPR4hXZe9ZnZ+9goTTQekwnoKt4gGDB3qZsJpbkWcl/lOSVg/vIxwPb
	L1Y9r1H7AEFHLxVAN68ygQHR5A/nTjNg3AacXn3Nf1kuXn2gZcVMSLfbfTYXsZPPz1ale5l8sRQ
	dx0myDJkqnjLUboOe3qXIdrHZHrGTrufAL9+5YGt32+ZBAlTyKvpJ+3Y5pgp1NezGNeRv2SLSKx
	jxn+y6N7YWNfs=
X-Received: by 2002:a05:6300:2786:10b0:41d:e6f9:1d5c with SMTP id adf61e73a8af0-429e9aaad85mr1345113637.64.1797512256839;
        Thu, 17 Dec 2026 04:57:36 -0800 (PST)
X-Received: by 2002:a05:6300:2786:10b0:41d:e6f9:1d5c with SMTP id adf61e73a8af0-429e9aaad85mr1345081637.64.1797512256345;
        Thu, 17 Dec 2026 04:57:36 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf68d5esm6009495a12.12.2026.12.17.04.57.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:57:36 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:27:05 +0530
Subject: [PATCH v9 02/10] phy: qualcomm: qmp-combo: Update DP PHY common
 init tables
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
Message-Id: <20261217-glymur-phy-v3-v9-2-d3562462dfc1@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512239; l=5025;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=xYzEP7lrDkhKkySH+TmZBEI3lqMEMtKjXKsXYFc9al8=;
 b=SXRaQBcYFLFlisDeOwB3baRBig0WF8DYwiUQLVoV91IZFUxxyGo9+aq8LjMTGp7MJXgFSVKoO
 pBYhlYsIbhhDgRGKROCiiTsi9KHBHu9yCe1wwa/Qj5rlq25Pfl91cuk
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23dc41 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=gdyAoERjSoe6FnXwYpwA:9
 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX6DbLTfGXL4NG
 5Q+x01Ssq+Ng6bXR510vbs4Mn1up9HiJbpYJA5zhdx+H1mzQYQ/u78p4KY80BjCp4CrtLMHiDpE
 dye4bWEBbTDTHvUr8k48JnI5DLn0NnU=
X-Proofpoint-ORIG-GUID: ZVigc9EppBvDRwZPq-wGrODeDw3Jjyds
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX2QKRT8IKHeBL
 9O6fEaklWBzpB7Q4mlSLKBoRgEGW8Qb+Vf88spBaR1RrpNOahdD9yksmvoxodv6+VIS+6IjiQda
 NDRB1dedmCxJCb0NSXcfY0X58HUeMnMTsH/EJHrVdCJkauQKk2MaU5dRsa8g5X4TNhg9SyTpCSm
 LSY24M8LrcpAG7yTyUA5/ZEv/5V8yr4GytotquVwrqFuIg2wMKRwJnSss5LMT7JzxU30gA6aouQ
 w7iL7R/hXOTSChpAJY3UV5vuDd4kON8u6eTfzzEeDoLADc+w2Ddgdu1TcWzW7yv9dCi8lJuEqsK
 xyiCC+Y80b8eH0q3GRdEyXvbmDTlVieA1JdLemYcUvC+xWKPsjsfwF/Ew9nk8+eM51OeDfHeK9k
 GY8o+UZIImc/wUU4qA38xOTv5mrj7WsfHpg/TQvtXgDA+ac+Ad0SCB6TPeYarlkEI6Qj67J8nk2
 ZzhLSPBVwDMvQ/cRuVg==
X-Proofpoint-GUID: ZVigc9EppBvDRwZPq-wGrODeDw3Jjyds
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170051

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Update common DP PHY serdes and TX initialization tables with
corrected PLL control values (MODE0 instead of MODE1), updated
SSC step size, reset control, and various TX lane configuration
parameters including emphasis levels and driver enable settings.

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 80a909fcef8e..e531d3dbf3a6 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -1504,10 +1504,10 @@ static const struct qmp_phy_init_tbl qmp_v6_n4_dp_serdes_tbl[] = {
 };
 
 static const struct qmp_phy_init_tbl qmp_v8_dp_serdes_tbl[] = {
-	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SSC_STEP_SIZE2_MODE0, 0x00),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SSC_STEP_SIZE2_MODE0, 0x02),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CP_CTRL_MODE0, 0x06),
-	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_RCTRL_MODE1, 0x10),
-	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_CCTRL_MODE1, 0x01),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_RCTRL_MODE0, 0x16),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_CCTRL_MODE0, 0x36),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CORECLK_DIV_MODE0, 0x0a),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_DIV_FRAC_START1_MODE0, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_INTEGLOOP_GAIN0_MODE0, 0x3f),
@@ -1522,12 +1522,13 @@ static const struct qmp_phy_init_tbl qmp_v8_dp_serdes_tbl[] = {
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SYSCLK_BUF_ENABLE, 0x06),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_IVCO, 0x07),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SYSCLK_EN_SEL, 0x3b),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_RESETSM_CNTRL, 0x20),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_LOCK_CMP_EN, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_VCO_TUNE_CTRL, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_VCO_TUNE_MAP, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CLK_SELECT, 0x30),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CORE_CLK_EN, 0x00),
-	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_CONFIG_1, 0x56),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_CONFIG_1, 0x16),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SVS_MODE_CLK_SEL, 0x15),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_MODE_CONTD1, 0x24),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_DCC_CAL_1, 0x40),
@@ -1563,26 +1564,26 @@ static const struct qmp_phy_init_tbl qmp_v6_n4_dp_tx_tbl[] = {
 };
 
 static const struct qmp_phy_init_tbl qmp_v8_n3p_dp_tx_tbl[] = {
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TRANSMITTER_EN_CTRL, 0x3f),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TRANSMITTER_EN_CTRL, 0x1a),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_VMODE_CTRL1, 0x40),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_ANA_INTERFACE_SELECT1, 0x07),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_ANA_INTERFACE_SELECT2, 0x18),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_PCS_INTERFACE_SELECT1, 0x50),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_LANE_MODE_1, 0x0d),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_CLKBUF_ENABLE, 0x07),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL, 0x0a),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_CLKBUF_ENABLE, 0x87),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL, 0x0f),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX_LVL_UPDATE_CTRL, 0x0f),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TRAN_DRVR_EMP_EN, 0x5f),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_EMP_POST1_LVL, 0x20),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_EMP_POST1_LVL, 0x20),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_EMP_POST1_LVL, 0x2b),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_EMP_POST1_LVL, 0x2b),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_PRE1_EMPH, 0x20),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_PRE1_EMPH, 0x20),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_DRV_LVL, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_DRV_LVL, 0x00),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_HIGHZ_DRVR_EN, 0x30),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_HIGHZ_DRVR_EN, 0x3f),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_LANE_MODE_2, 0x50),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_LANE_MODE_3, 0x51),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX_DCC_ANA_CTRL2, 0x00),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX_DCC_ANA_CTRL2, 0x0c),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_RESTRIM_CAL_CTRL, 0x20),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_RESTRIM_CAL_CTRL, 0x02),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_RESTRIM_POST_CAL_OFFSET, 0x10),

-- 
2.34.1

