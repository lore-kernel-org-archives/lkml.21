Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579887;
	b=g+reWzpYBUlYFBsk1tzlZoLhDqg1hlOp2ZNnLOgZQllV5QYQXEc79UVDm9BSXVpgWtFZ
	 1i8MqHVUaYWac/mx1lTulhD02RevDlCXPTZsGPGrwsu/eDEESM6v4P+N9f3DyOOwD4Uat
	 IC6+gSItJvAEu18lkZeAsLtkR0UF8msmEy+QfkhH+2cTFnbGdh9ElBXj59EoRJN1s7wB5
	 TlcQF5QLookRLAv8zzFIaw6z5pmn7SzRKF8s6eYrS9+/rUVsC2ap6+Mtt9SvIGskfh8q+
	 DY0s2I0ZnZku+4IeOgRTSYRPRdeonAxhrfFFWK6RaJzHDRgRSE+HTF8bawCGTLmfNEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579887;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CwRQlaLMetSK79ZOvGp74LuRX7Xl5YbK7YtuZjpz4jc=;
	b=MPXMIaspNPguTOBYCNATib4Qkj/r7JlOQJ7JDz4Z9wxQMpVqphHhxWzYnmIMrQ26AWFW
	 EqGe67Ucx3x5ys178ofxIWW3FByjjLo88Ec2ulM/BSwHJSGw1MUq4TILSqLfAYvEZZ9+M
	 ZqL66HPWktulJC2STDki5iofcGgYWs0SKuLVChpe5wb+ebrBYO93p5jdCkKQp2j/RQ4b8
	 fMqw7ZxUXU9Y+mIur44/jBxRT9FFE2SvftBrWpDxSPkB//NV9UFLeU1lNCx4Yub8nu1NY
	 UQUQXZpSs/QrIOm8R6/0nAfFwA/iTs0PIz4NSTGIeV1CDbZMKS1CCi+2IdYGwem/gOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fk8Je+vh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Kxip/e98";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90564606A337
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90564606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fk8Je+vh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kxip/e98
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QX8B2638261
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:44:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CwRQlaLMetSK79ZOvGp74LuRX7Xl5YbK7YtuZjpz4jc=; b=Fk8Je+vhJmCEgh2a
	+qZyW1uXgRIwQM0LfPXFyA28ioUmORmfGHaXeCMuGetAyyTPW9BpMFXu1t3eViky
	dXevtPm8wzycDnQjOb2rOuVFfhISORzOchrgeZ1hmgjerk5A8T/Z79B/mOi4cVOm
	ea/uXaP1xjVozFCjNXjEAUZSMTXjiR/5IClX/olQzXXFMkSOnSSQhNFMiKvALVxt
	foEr+kO0Kf69S3T4gkCi80A0CHur9oUAtJGnOEvCaLW5x4ObQd2BfQtKqnjXeYn3
	yDJLUPw1MrV6/5bbZVgRtA8LLpRQ9k5juBgG5FPn9V6A6lMmW+FwQzmOcPM0fzz+
	yZsuYg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp882ft4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:44:45 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f53522770cso14098825ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797579884; x=1798184684; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CwRQlaLMetSK79ZOvGp74LuRX7Xl5YbK7YtuZjpz4jc=;
        b=Kxip/e98M/znAJYJYAYjRsuCZWTW+YXTJe6CntJxlr9TmeGJJNDHDZ+4d7J8oOdIlG
         r2l6mLKSMhH3GG0SoFCq5uafSQQzkB+b+FjoTqyNrXYuWZIOYyAgroJ8/B7VKR4gBeKP
         ILsQiEYPHkLv3m61WV0A9ryoskTseLMI5fawhAoqLEBE8kV751G1a8e1si4lzRd1bGVG
         gVKtLC73SUjqrMRl9TcbK4WyBjxlLKrPWaap8znvKBmTgz3aa2RzOm5XZ5ZLuZNi01u+
         KMnBbuZn+ImCkteHFAQJGd9bmCDDUtB6qdMEMbwzpNZHkzzp9yXle7xbNERC/v+tI9n6
         +vwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579884; x=1798184684;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CwRQlaLMetSK79ZOvGp74LuRX7Xl5YbK7YtuZjpz4jc=;
        b=1uMBLncu/jWoImGtCb0yhkDZ+A3MicwBBHbHHchWmV3bA5eazolomU4Cdt9UxlO6th
         3P9IVIxBHV9or9olYRmXIKWnxjKD5POeuRLzm2yqvxUQJR92neYf8lG5Rk6EyX8KE075
         baRnncakg8ZtinYmI8nXyxNv5Irnd/LrQFSLztZl0aTfHFDD8Q4qNb8FDMwaBw0G/P2N
         9QYXSdFxIG9XhYSCKy8yWPY+zVRpenQSyAYLXTlY8QbIPtcNWfOR6e/zx71+zp/PjpiX
         jOusaowhM4OFiM8hCK99Utfq1gb2oSWoQquBZglAc5RrQGiWuAKA2/ZJeqbvuHKNtqD/
         4B5w==
X-Forwarded-Encrypted: i=1; AL+hErFmX/7jYTvou5okrmfFcxJB+HY20deTOQyLK4j8q7IlYfaNCYzWKyX32LEuRJTpkfkr5lcYvZ4GI/tHe8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbBhi59I8NSrK/busHL4wBq1T3YACfDfl9IdUHF5IjYHVhZ7iq
	JejSvIICHmc4qbf786aOreenqGSkXZ9mLZbljhD0p7th1Sw5sdzUBCfEdtlUo+M3vRiP88QERkQ
	s2H7uv35GLWNgTUKtMmIti9ffvmAapjt1KKlyesBRysaIituMyI3YRQ5tutN/1cisxLs=
X-Gm-Gg: AZFdTZfntt9TDG+kQH1fRut5wS/zpJSMIc8MFp8VqAigPg3eRBDywaY1rgYUakgeqSU
	t2nTAC3TzIVAzZbk5CzpAOed1ilBdR/UlkKVMXspgWaYxY8o/FAs5hhDYzD1bwzYpCfapxQyYCH
	xmqf0mENt1Og21TExt6+I3on+hmgSxKuD9jy4KHbN5llYGBaPU0rGl5Uun/CVbbhvPtof/A2MSH
	jJ+mexaEdA6jQHuinHXW6JObh4c4N8a3bp2tlGrQ2nyQEQzHWZGMkdpfhP0S3kFa3cgBFNZn/7v
	lF9CO8m2bjegTPIT2BMiX6iAKP3cBi4QgElu+2W9ze5YRj543C46O85ie3mH7up6xQV/Vh+kcW4
	45U80Yu6P6r4qU+6+01uVdk3/aZxI6eutATE2JV5x5pqs8Umf21RC0ka+Q5j0fAiJ6rxd3H5jLj
	QBdiYoPhHuIfaE1d+b
X-Received: by 2002:a17:902:e551:b0:2f0:4e5d:ff9a with SMTP id d9443c01a7336-2f5492c0588mr38161745ad.55.1797579884305;
        Thu, 17 Dec 2026 23:44:44 -0800 (PST)
X-Received: by 2002:a17:902:e551:b0:2f0:4e5d:ff9a with SMTP id d9443c01a7336-2f5492c0588mr38161305ad.55.1797579883642;
        Thu, 17 Dec 2026 23:44:43 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54d44129esm33757075ad.59.2026.12.17.23.44.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:44:43 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:43:53 +0800
Subject: [PATCH 3/3] phy: qcom: sgmii-eth-scmi: add SA8797P support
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
Message-Id: <20261218-qcom-sgmii-scmi-sa8797p-v1-3-c16e2ca405b7@oss.qualcomm.com>
References: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
In-Reply-To: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797579865; l=5356;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=z26haLN2lza2KgdBv5X80RJIV+R6FV34DBCvTAQdqb4=;
 b=WtJJEk43wUOJ82RoP6CtOdBDlqkx0d2kIB2PYeXiDX9ZicArOsP/x1YRJwmXTyhOLi/DDOZl0
 J/kle+40XBnCGUj8nsQyPWRzg3nG+fLXXawgAgujhABdrMUzYaVCVGP
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-ORIG-GUID: zJd7RXdpGllJxNGADcqgoxyDaNAq1m7z
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b24e46d cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=q3DNzBO8ZRoM_QPTYHkA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfX+iRpHNiDIXvT
 b5aCD6yeoKd7vteYtCrIUp+mM7PUkG1BQQwoyHKp/XhTbhyMJSm/TLANJJCuOCyl8c/HN3ZnLIL
 CW8wjexDQmwLr6GjmnWXEqdAOLmjPr67T4QX8sDXTKHYW6KZejlmRgSac8HUeND8wiF7jtS/lJf
 QIvqx/+4DD0Sb2695edrN7uKQf0H4TKXyw6KWKs2ezDARkWpgma7CPEC/qF6RUXbt3oy9oO5Fhj
 cvq170jn+eDWTANiOXdM3CffwNyAIxYTps25gtEmAPfYLV/uVTCqOa9This9XlbbEQ/pIgUux1o
 ctAOGkOb6A3VeAw2/gKlLNmD0oTEQmLeO0KvyNN2/6j7En7KM7b1O6aUlKWq4+cb0LkhZ/C6h1J
 a5vR//YSk1uS6FqsjPz+yFf+eCBeFqjl7J8dWSmN/M0TRNShveg4UgLBfE1kig99F/2i8Anf0ER
 BXLssmmTUcERLq7YMbw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfX9ZPS20jP4UYI
 C8UeepXW/P85RtplYBWW7E48Ee3x9FcC5hoChcFTwH5LDFLX+TyfYGqmlinjTUhXCSRSzgVkeuh
 mw3OUs7g5mGUuNa7bWpVJuMwKFYwKi4=
X-Proofpoint-GUID: zJd7RXdpGllJxNGADcqgoxyDaNAq1m7z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1011
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180030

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
index 8d9218d9568d..e4e16f740c76 100644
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
@@ -152,6 +173,8 @@ static int qcom_dwmac_sgmii_phy_scmi_set_mode(struct phy *phy, enum phy_mode mod
 {
 	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
 	const struct qcom_dwmac_sgmii_phy_scmi_mode *m;
+	struct device *dev = phy->dev.parent;
+	int ret;
 
 	if (mode != PHY_MODE_ETHERNET)
 		return -EINVAL;
@@ -160,15 +183,61 @@ static int qcom_dwmac_sgmii_phy_scmi_set_mode(struct phy *phy, enum phy_mode mod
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
@@ -248,6 +317,7 @@ static int qcom_dwmac_sgmii_phy_scmi_probe(struct platform_device *pdev)
 
 static const struct of_device_id qcom_dwmac_sgmii_phy_scmi_of_match[] = {
 	{ .compatible = "qcom,sa8255p-dwmac-sgmii-phy", .data = &sa8255p_cfg },
+	{ .compatible = "qcom,sa8797p-dwmac-sgmii-phy", .data = &sa8797p_cfg },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, qcom_dwmac_sgmii_phy_scmi_of_match);

-- 
2.34.1

