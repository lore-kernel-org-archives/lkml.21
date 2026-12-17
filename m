Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489431;
	b=jEKQk5O+9fYp5y2ULNWbvqL4Pkl6GJhAJbisNRFWDWEh4YHYeMO0n+LrWaiRUr5/1NbA
	 yTz2tvrCIhGqf0MzASwHPvElAOUTW7XWEYlWUbSQGZiMy6p0NrRUIOk9RH+/tQTgbgrj0
	 fqw0ydIB14GZpTXu2VNZX4M86qTS7Ma9KdxHBGshuQ3DPtpBZBfpfc82ESPbA1XnzNnwr
	 9ecDbUkq6VLVWGhUT/KFTVS6Tu5zUvt9BWrrGAQWsGZaB5WodzsbEAzT5pZThWtJId3k/
	 2Bcr73YicltsLQUpn2QpVdanItPWtMM05k55A5GXnJaY09xorW7ajw/K7EgwFBDJPUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489431;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZOJ2FsQIcxGYPKHVlAcoEDaBpNEkkyZN9CueiFUGLfw=;
	b=oZ50RIeulxuQJiyl8jdlIqPWk/YZa4QQ/48oCISp7yEI4GbO5yhIand7UdnXvifnYxHx
	 EeT2ro0GCCysk7b0LppoP0/n2LL0oqPKJ3kvV9b1/agK9DO1LJJIE8vMW/VnU+X4Fo5yF
	 FCegJnGU7k9hzEDKLSv6w1v9H8DJzaSJfWDeJUWSSlmJJcDlzzVhy6IRaegh91J1fSN0i
	 19O4TNrGY36R/Y5w4MZkLdcZj9Uux7PCFWEwa5pzh9g7MIzNQXAPfXvw9bLNnpslTi9JJ
	 igmubc02LosgeGlzvpLCOh/eI/1+9Uclt46jShhhiV6JyHsmWaXUqKC8+fy9BY0SIyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=azaCFw5A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A1GNz1KD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CB4606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10CB4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=azaCFw5A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A1GNz1KD
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bNME1452030
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:37:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZOJ2FsQIcxGYPKHVlAcoEDaBpNEkkyZN9CueiFUGLfw=; b=azaCFw5A5l5OCYnq
	kpBbWbXpcIBd3dYGskHZIjMtzMrng+bvgcE1ITv2XtAVvfDabc95Zer3c5Wr5H9+
	FAO2BvDM3neTOGbzB41g65EZ6YXdXMdJ59hGXUxTh74gVYCa0fQu8iC4vraWPkmD
	2RLOhk8Y2cq+Y1IGkZNcFUhmw5wBIfOejdnAdvZYdngM0STTYapoDNewklw7YpCE
	nEFjcDJ2+daFPdSADz/W8So7v/2T/ZgiPC2+1qW/hKhYH0sieac6xcfQwN+k+hOh
	WNO9FTw2bAmXl8Aumnzz0kHPjZBchE/nEiBV5WdNBe4N0cLUsqKoq1P81IcUaEe6
	tFgYFg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbjw6a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:37:10 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f53a47041bso3991385ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:37:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489429; x=1798094229; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZOJ2FsQIcxGYPKHVlAcoEDaBpNEkkyZN9CueiFUGLfw=;
        b=A1GNz1KDEOqNKd26qtxQhkDBsTJsETXAzeo4HRbvWhcTOMOlAlCibJ6V8t5p8paaJs
         /JyzGbUDJ5KWk6gIP6fEOo94HVoIcFirabSxRJWhUeqJr0xuJwfhA9BLviPt3zc0JAuM
         PBIF2dxiJqXXq1M/whLhDvU6ltXZjzTR74sMPG5Nud6K7JoGQdYMmuuG8w29nNrIaOTD
         ba+KlORGgCnVsTvqeqRH1kGFP/AshTrz0FIx8PWT7cUcrWP/aFa+1tDmdWwf9qNb2jgX
         ZNxbwSSUTQ/jNjeo+O06Cz45+N3ZBt3dGWVfNd2SJZtrB96z3x0Ii6Y1Bf5RLZJgkUWF
         IxuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489429; x=1798094229;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZOJ2FsQIcxGYPKHVlAcoEDaBpNEkkyZN9CueiFUGLfw=;
        b=OjTkXB/Y7HAfAZGEE6lyWAc2dssKG8MEvGYqCHkTDq9vM6hrYzXjV5MiZqEAXz1lTW
         lnXncYz6WTeTWAMhKIsatZTM19yrLEb0GhinsdwKgL/wHakX3/tTaSBDPAa/DYgtgIfR
         Q3T7CLflhZUE0cispO3vUZIeFlv1OPapw71KrkSLbSd3c1GoVyp3Ybij4bGkGNfivpt/
         SNmT8UZHcOjgbtWMrh0rJDAfsWLo+Tt18SXRbqwWrrtAKVVEkfjVHGiCelUEIJ/4qpMM
         SUE4UxNmyfsIebiB9u7h3T0b0JRnrJFW2AfQb/9EFULTXxe6KAYrA7IGdAQKqtsPu86N
         lIOA==
X-Forwarded-Encrypted: i=1; AL+hErGBNHYgn93FTcv5TcQn7EKCdm/PZgnBrhDfHKIx5vwgI/RNz7d9He2rxUWvTqWbA0nDDhgpz73TGt7/BmU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc8nl8/hpBadrowOpDdlxgaL+KbEDso4yunR3C8JDjOdoLRm2B
	Sif+G3Qs4DsEdBWRps/1GL3v9qBrH8lOt4+5EOV4Z90hISD5XQTnYE/ntTOclldrWvolMytr7Lg
	dbFvMLgfCefMBDI8WoDttaHR5UyOQUWuIi3ogP+csSHrUQwzoYQg/O1G15o9NPO2wbLE=
X-Gm-Gg: AZFdTZdmHaNazaMTOKy+v7sd+F7V1+IujjZgbkQ2bmcEg6tI5uQh5VacJzU7r8uMqNf
	9IVnpBjr7Kv8pCujBOAUoJCuPYBXwXMRy1FaCCVwtQSDChQX9nDvhdizb8JFPGabhMJnQGPu3iE
	UuXT68EKuAoZu+PX8gBFqOmvIrd+v4hR6Hux0cyIkD2LI/9/xAbqVwk2/vzId3uU9xfnQl6rImh
	FwYFHW0utCBM86wH/wLtMvXA2kSe9NIvBj4FLGh4SPTM5Xmnvpn6AVLNWIJVH5GqnkL9vguW6Qz
	SeSAtcZqZX+ovnq5mjjfCAHIfvkPVZ3/5pdIAyr604AmTXXQM1age9IQ+72+rdXYqQb9YnPix4g
	Xkz52QseWvnNLPOhXMsA4Ni4MtLoG0iPqspU9peh9mMfgZGYhA0PxkzRCmgN/T2lYBBf7LG/pvM
	YwKOjWkReKP0Q=
X-Received: by 2002:a17:902:ce08:b0:2ef:ddd6:7176 with SMTP id d9443c01a7336-2f548fd5f68mr7351595ad.70.1797489429107;
        Wed, 16 Dec 2026 22:37:09 -0800 (PST)
X-Received: by 2002:a17:902:ce08:b0:2ef:ddd6:7176 with SMTP id d9443c01a7336-2f548fd5f68mr7351375ad.70.1797489428619;
        Wed, 16 Dec 2026 22:37:08 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm65771695ad.13.2026.12.16.22.37.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:37:08 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:06:22 +0530
Subject: [PATCH v8 06/10] phy: qualcomm: qmp-combo: Add v8 pre-emphasis
 table for Glymur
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
Message-Id: <20261217-glymur-phy-v3-v8-6-404b959b4d03@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797489389; l=2225;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=TAfLmMqNe5RkPooSB2dMvOxRCUQTaVYXzounaJJCseY=;
 b=4WrZJvi/k5QVdwSMqThn1tdH0zZI6Q/vZ/Sn5mokkkdw8Awa/rydVRFHvl5WE5hJ5KgZOLSLt
 UFVx3oX2q6OCrjxE+4RkBxQcK1CUhcHTXaCisoIJPyXo5BWy2fwcxWV
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: saDss0RvgUMctjIkTPfmWI04je4Brhfk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX5HRB/HRKL16Q
 /i2s8K6dH7FRLTSqzclYkTvmbYSEvS4szKfYvDkfA8Cw4D4UGlhjnyhdachQjYIXyuFGRzxWSht
 5tnqghCsDhcvx4CYk1+VKe9pNR8pd+M=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b238316 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=8NPMywkJlYXOCH8jTggA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-ORIG-GUID: saDss0RvgUMctjIkTPfmWI04je4Brhfk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX2WSztY5VAFSy
 tMAkWlDscZv5MWhlMKMqQCdRqMra0dG26RYbtW015m8gdMGSmgzvY5I1DGjjPZ+c431/DR5oiwn
 rBDsaTQ6MaWXYp9EY6qYDQd9csgbxabM0K9RFVxhf1bZ4VgVYMEHKtzA0vN9IY3LXhM3Bp/NC3Q
 x0L+J+4QuFDFqPAKuGB3wBRRwPZ4yFx35dk51B22sO+OdEHKvB+IAFBmxZ9LQnav+0Q9TeNc1nx
 LehC9bJIkqSSpS1TPCmVknzjcnbqUhwc/P8Ad148cNCcK2tP28sQs6zJ+53O3Kf8pLOa109rOSE
 /kIIc+34q+6ZLfixhETGx2XjSCRc8VEKt3CZjABrJ0UEIaSSyVAxByyhoBTa9p9L+Pu4BpNfjMK
 Ei9CjoeS3L+VSh1z7VII/rOm9zed16/9aFvY2tDqM03rZj3YwUu5m1wiVGII59+1oHnwLbxhetw
 fzRdBZY4yOwtQ7uMV3w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170026

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

The Glymur (V8) DP PHY was using qmp_dp_v6_pre_emphasis_hbr_rbr as its
pre_emphasis_hbr_rbr table, which was designed for the V6 PHY and carries
different values for the V8 silicon.

Add a new qmp_dp_v8_pre_emphasis_hbr_rbr table with the correct V8
pre-emphasis coefficients and wire it into glymur_usb3dpphy_cfg, replacing
qmp_dp_v6_pre_emphasis_hbr_rbr.

Without the correct v8 pre-emphasis table the following issues can occur:
- Link training failures or instability at higher rates (HBR2/HBR3)
- Incorrect LFPS signaling timing, potentially breaking USB3+DP combo
  mode entry/exit

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 56c5a7022bc0..954272a59808 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2481,6 +2481,13 @@ static const u8 qmp_dp_v6_pre_emphasis_hbr_rbr[4][4] = {
 	{ 0x22, 0xff, 0xff, 0xff }
 };
 
+static const u8 qmp_dp_v8_pre_emphasis_hbr_rbr[4][4] = {
+	{ 0x20, 0x2d, 0x34, 0x3b },
+	{ 0x20, 0x2e, 0x35, 0xff },
+	{ 0x20, 0x2e, 0xff, 0xff },
+	{ 0x22, 0xff, 0xff, 0xff }
+};
+
 struct qmp_combo_lane_mapping {
 	unsigned int lanes_count;
 	enum typec_orientation orientation;
@@ -3460,7 +3467,7 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.serdes_tbl_hbr3_num	= ARRAY_SIZE(qmp_v8_dp_serdes_tbl_hbr3),
 
 	.swing_hbr_rbr		= &qmp_dp_v6_voltage_swing_hbr_rbr,
-	.pre_emphasis_hbr_rbr	= &qmp_dp_v6_pre_emphasis_hbr_rbr,
+	.pre_emphasis_hbr_rbr	= &qmp_dp_v8_pre_emphasis_hbr_rbr,
 	.swing_hbr3_hbr2	= &qmp_dp_v5_voltage_swing_hbr3_hbr2,
 	.pre_emphasis_hbr3_hbr2	= &qmp_dp_v5_pre_emphasis_hbr3_hbr2,
 

-- 
2.34.1

