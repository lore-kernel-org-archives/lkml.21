Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937128;
	b=eM/yPl7JoQxeE3hS0tUevCNnCZVCaCuQAy5xZPfdhTLOR1kYXOfVbbxP67NoFOhd1Uxy
	 DUtemiOuEhhggito0mTSS7cfAnmrd4eCKhjxve09uT/mQ/QDRxGrhpJsd/wQLWwuLGhKm
	 71rYF0P4M6Jp3o2kyEnbBVayzzTY0TLIrCZq2MxLp8siAOxubCwr1wlNywK/txKJIkViF
	 XtL2zMDN+AkT9H19cRwB6Jlm73L8IqWZgWRp6JwY4XfByX8BONPtUW+T6YRe8OLeYdNb3
	 ChreQBvFqmlKoda6EVyKfZQRV6LqYVIMBieatj7ierNp43TV+Uk1fKSMVAjaelh6gbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937128;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TyEIfz2r3Ug19+AicBghYBveXpWOXb13guoeCjrSIpA=;
	b=PMWV+o5PmLnyjYl0/onVMP7L7v/pBLonI0oZQzuDJiNmOTa06TkpwMk4xc3RhTJ+pYUn
	 Iq/DnDT8DQjToHb/a0JWQwpc3jWe2vSevO2xQ9NUjsXWro8I9YX0FdDP301BLzJ1geLMM
	 qzueEngay3esz9qyO6+bEo4uSxdXYu5++BKA+JkBc/h8j7jrCayHV2SNPHaF2GIK1w+k/
	 u9FLb4HGAuoAa7RRzUtWrOlX3b2b4/qGtZEJTyrGBi/BuJ00O3v5tc7lofpzyMp40TJNx
	 J4EyqD+JNTOYimqm4ET7HyW6m9p9xbUzO1Df+YXKqlrlfEhBALd7kHs+MVNOsFNpo/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YKNl7Lwo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OAGDV49r;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F5E606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F5E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YKNl7Lwo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OAGDV49r
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BIIY609704
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:58:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TyEIfz2r3Ug19+AicBghYBveXpWOXb13guoeCjrSIpA=; b=YKNl7LwomLmcHfux
	sH7LwrFlg0hpZP6IGwSOqLgzvEk20jFwwGTv2nWgwh6UGnzhpe7A3DmIAY51b3zG
	CT4+9xN9KEaRweHI9Cyvz7Z8dAg6vOQmmYtCz24vSr0cTsYjHswzBQbjrExENHOH
	QAKVu08lWp6HgVX7KiKwe2ot5he+2cpN0E6pshIvVEVNRiZ9H0Klf7zYPJpYGtnw
	aPDQ/8u3HcEbXBFMhH1GnnkOONjMI0ca40hjNSNzbfwyFgIsiTX4FycVewLenrOn
	1d0sWNmMtYo4zWMX4hQPBmWXShloce+XarhKKcvhvEdOzpi/h5fhgUS3vUVFQ1Bc
	eVtMgA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5t9avk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:58:46 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f4d184de76so6979775ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:58:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797937125; x=1798541925; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TyEIfz2r3Ug19+AicBghYBveXpWOXb13guoeCjrSIpA=;
        b=OAGDV49rchMoGYGT3sWVlbh/2aR6QL2pZosKr60w5pGp0vq/qYy73yTdp2xMJ/OlAV
         RlDZ6xCvwuPL1ZK0HywPgQ6sQVFoGaMwOWubssUShOu2kT4yiTGe4Quzhl8EwzFNcnFP
         337097WWLn2Nt1S3/Y+Lw42MipQHav3195jyA8UJAFUEXMhIc3c71Fgcxb6vkyEgrDdu
         5ku3nkRmBZGeU0aH4WeV4viEXfKQPWd1MRdj+B5RYWYOBDg2aYENf1BCfW+obg9kYiV/
         +ywVbf9otLkLLyezA9g9Ka1756mYoMeDNEZA1kOdyXSkqS+/DYTPiH4lnQzmh8Dl4oM7
         cC1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937125; x=1798541925;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TyEIfz2r3Ug19+AicBghYBveXpWOXb13guoeCjrSIpA=;
        b=CjtXWovIUmuxlIJGoekiR9GeQ+sKkb5j8PFeNkhlwiCQqrU+xk1DqDRdu9EP27mRNl
         c/78NRhDE0LYoxexP+rmk3qffOaa4zaL7xluDgB4FHr77vP9qzz3jK/IwYa4s6UBIK99
         fquWJ+Xh+Wn2mhfZ/gNFnbDTXaXDWgy+sCbHtc54Uw68IyYOUi/c9NuBtDrm/45Pw1l4
         x0SsAmrpWBlZZXVb1PkD+INlbE8v+RCIvMbnF9zM9XvN5QaVLKoGvxJF/gvs7eDbrS9M
         /y7qYzvG1f/qrrYiPc/VhfUza7obIGuG1IS8usqY4ZDS/xP7MugcWPFP84DqVQ/Wt2i7
         //QQ==
X-Forwarded-Encrypted: i=1; AL+hErEESagTEa7vx/cfS5aVJLqaeLCiDFUYWCA7eZu18Px0zraqcMLC1c2xJ6CT15LQk08WZhbPObW63U9VXAU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2CflW7Ieci6OXB5HdNwzWbANQatyuYxmIcXXQdJ3/5nLBFoZf
	u8ROUbh1AYmL5g1qsbsbfHWPsUcPOLitBrO+4GuxofXUvEfjCt04PMv9pHWSY5r0nKGcnANYug7
	PM/Y52FyvZkTvzdzH8HpMOZmlK3NEmgG3xacq8E0ydp334z5SIeMdP4ZD+Mibzh06vIQ=
X-Gm-Gg: AZFdTZdTM0NhI+TKZfcvyRlK7qnAePOQ+sKYhTeQXdIqowyQdwARQ0ZkR8oGo99fltS
	EoK7ewwHZ4vMRILi1l/3KEBSxDPAg21kyA6hBYTKo04NRY2j2z17JRVgksOT9sm836ESf+tomrI
	UeJZjdKPbIj2nCRnEX5ZljjbgMEtbTyzVbG24qHpFlx6UMiEb3Xin4SKiWRJuw5JFC68CqR6Wsx
	ZfxWAQSRP7JYcZ5s33EcsTWnS4d36SfNBe3JBHtpiJ6rCxQskdl/M11YLwlAJHjrynCxEmx44rr
	ZuVljH7NXjN/UCxIKEhltOvEipGJSjnmlEI8VF6C1FOu0IgT3SO9RBVPlSbGv5+Tw0VGA1HfJK8
	5sUhZl09gf1eAB2jfdkJrdM9CJLcblAVk+8RcIge1oSDA+jMF0F3QglMttMt97vy0dS4jJ0fiHl
	QqDkaYMLrFgEnWyD2R
X-Received: by 2002:a17:902:f70f:b0:2f5:3d8a:63ea with SMTP id d9443c01a7336-2f77237b4b9mr13099505ad.11.1797937125266;
        Tue, 22 Dec 2026 02:58:45 -0800 (PST)
X-Received: by 2002:a17:902:f70f:b0:2f5:3d8a:63ea with SMTP id d9443c01a7336-2f77237b4b9mr13099385ad.11.1797937124727;
        Tue, 22 Dec 2026 02:58:44 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e6667esm36723925ad.62.2026.12.22.02.58.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:58:44 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 18:58:17 +0800
Subject: [PATCH v3 2/3] phy: qcom: sgmii-eth-scmi: switch from OPP to
 performance domains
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
Message-Id: <20261222-qcom-sgmii-scmi-sa8797p-v3-2-eed7fbaed20a@oss.qualcomm.com>
References: <20261222-qcom-sgmii-scmi-sa8797p-v3-0-eed7fbaed20a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom-sgmii-scmi-sa8797p-v3-0-eed7fbaed20a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797937110; l=10906;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=lCr/eAe/+Q/F/xy7QFzCWcQzflvWCbANFm7dMj10q0E=;
 b=LZVYTEFoyDEiYVo1MdocTUP2pEaG+KTOPLpRMuoBecucx5uQd7WJnvrqpZgK3MaHjcvSHIEcq
 p6olyaHrrMFDjyKvgpxrU9l9IdLlRxuhJgoQdf1nIgY2ali87+73uk2
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a57e6 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=1U2UZAi2kaSxY6wGtI0A:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: V1UkpCmPcRqjQF8bng89Vhyy9siQd2N8
X-Proofpoint-ORIG-GUID: V1UkpCmPcRqjQF8bng89Vhyy9siQd2N8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfX5/RzEtuhjzlH
 1fTOzRHmD542jz8mhll16wfK1Y5nGKQk7V66JYxhoa8l3fPoZSALtRV0pacjlMDnEMkS7Omj0eN
 mQ8zcn1pFbFktAVhcI474ytgawouErE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfX2kb4BhXM3RdK
 n3se5kZWC5dP0917HPdyyWVO6zSIiJ1ngmjhJphHqfiv/m+tAhbWmxWw6F/RvD5dQ61hmCStZDN
 htMqtS7tYA01Wr1KAHbHQmDub51aPTZI2CaTlj6PpkNDKU3ZcvWyClO9MvAt5oPxiZ1R5A33vOF
 3kafw0Dt23MRo/wRAeG4twevjfM0GFTM/6przB1ESaYQ5aRZMeQSJXJ7WcFlNVWr1ImJcFH1WjW
 0MoIzDDoQ6wq8Vn7OQ5P+gmH7/sqNwv+JU1APZcAZGTLXwXhTB7NOYi7u1rL9Jhyt8SeJH8+6S1
 r7ljJTlQD48T5Mnbw6Eii1S0rO+JjEaCGPKoPmiM0MgYcrXq0QVFgVbKLD3MNdCsBbH1kTul0l1
 MVsl2kG1MHnPtVkw4lmqAy3z6/6Lyl3+9Jb5THML4aMcht5KYKN2L0V6VIqPVWMiGxwh72/CITQ
 PJygyYW8Gm+zu02TsFQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220027

The driver sets the SerDes level through the OPP API, which only
handles a single performance domain. SA8797P has two, so switch to the
genpd API: attach the domains with dev_pm_domain_attach_list() and set
the level with dev_pm_genpd_set_performance_state().

SA8255P has a single domain, which the driver core attaches to the
device before probe, so the device itself is used for that domain.
A small helper returns the device of the active domain in both cases.

The two SoCs also support different interface modes. Describe the
supported modes of each SoC in a table that gives the domain and level
of each mode. validate() and set_mode() both look the mode up in this
table.

This changes when the level is voted on SA8255P:

  Before: set_mode() requests the level directly. The request is
          dropped only when the driver is unbound.

  After:  set_mode() stores the level. New power_on() and power_off()
          ops apply it and lower it to 10, the lowest level the
          firmware accepts, then clear the genpd vote so runtime
          resume doesn't restore it. If set_mode() is called while
          the PHY is powered on, the new level is applied right away,
          so power_on() doesn't vote until a mode has been set.

The OPP count check in probe is replaced by checking that the
performance domain is attached.

PM_OPP is no longer used, so drop it from Kconfig.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 drivers/phy/qualcomm/Kconfig                   |   1 -
 drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c | 229 +++++++++++++++++++++----
 2 files changed, 195 insertions(+), 35 deletions(-)

diff --git a/drivers/phy/qualcomm/Kconfig b/drivers/phy/qualcomm/Kconfig
index 7885e98c904e..f704fb737aaf 100644
--- a/drivers/phy/qualcomm/Kconfig
+++ b/drivers/phy/qualcomm/Kconfig
@@ -265,7 +265,6 @@ config PHY_QCOM_SGMII_ETH_SCMI
 	tristate "Qualcomm DWMAC SGMII SerDes/PHY driver (firmware managed)"
 	depends on OF && (ARCH_QCOM || COMPILE_TEST)
 	depends on PM_GENERIC_DOMAINS
-	depends on PM_OPP
 	select GENERIC_PHY
 	help
 	  Enable this to support the internal SerDes/SGMII PHY on Qualcomm
diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
index 81bed5702bc1..28eb55e0af56 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
@@ -12,72 +12,231 @@
 #include <linux/phy.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
-#include <linux/pm_opp.h>
+#include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
 
+/* Lowest performance level accepted by the firmware */
+#define QCOM_SGMII_PHY_SCMI_MIN_PERF_LEVEL	SPEED_10
+
+/* Index into pds->pd_devs[], in power-domain-names order */
+#define PD_IDX_SERDES		0
+
+struct qcom_dwmac_sgmii_phy_scmi_mode {
+	phy_interface_t submode;
+	unsigned int pd_idx;
+	unsigned int level;
+};
+
+struct qcom_dwmac_sgmii_phy_scmi_cfg {
+	const char * const *pd_names;
+	unsigned int num_pds;
+	const struct qcom_dwmac_sgmii_phy_scmi_mode *modes;
+	unsigned int num_modes;
+};
+
+struct qcom_dwmac_sgmii_phy_scmi {
+	const struct qcom_dwmac_sgmii_phy_scmi_cfg *cfg;
+	struct dev_pm_domain_list *pds;
+	unsigned int active_pd_idx;
+	unsigned int perf_state;	/* 0 until set_mode() is called */
+};
+
+static const struct qcom_dwmac_sgmii_phy_scmi_mode sa8255p_modes[] = {
+	{ PHY_INTERFACE_MODE_SGMII,	PD_IDX_SERDES,	SPEED_1000 },
+	{ PHY_INTERFACE_MODE_1000BASEX,	PD_IDX_SERDES,	SPEED_1000 },
+	{ PHY_INTERFACE_MODE_2500BASEX,	PD_IDX_SERDES,	SPEED_2500 },
+};
+
+static const struct qcom_dwmac_sgmii_phy_scmi_cfg sa8255p_cfg = {
+	.num_pds	= 1,
+	.modes		= sa8255p_modes,
+	.num_modes	= ARRAY_SIZE(sa8255p_modes),
+};
+
+static struct device *qcom_dwmac_sgmii_phy_scmi_pd_dev(struct phy *phy)
+{
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
+
+	/* A single domain is attached to the PHY device itself */
+	if (!priv->pds)
+		return phy->dev.parent;
+
+	return priv->pds->pd_devs[priv->active_pd_idx];
+}
+
+static int qcom_dwmac_sgmii_phy_scmi_power_on(struct phy *phy)
+{
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
+	struct device *pd_dev = qcom_dwmac_sgmii_phy_scmi_pd_dev(phy);
+	struct device *dev = phy->dev.parent;
+	int ret;
+
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0) {
+		dev_err(dev, "failed to power on SerDes domain: %d\n", ret);
+		return ret;
+	}
+
+	/* No mode set yet, set_mode() applies the level when it's called */
+	if (!priv->perf_state)
+		return 0;
+
+	ret = dev_pm_genpd_set_performance_state(pd_dev, priv->perf_state);
+	if (ret) {
+		dev_err(dev, "failed to set state %u on domain %u: %d\n",
+			priv->perf_state, priv->active_pd_idx, ret);
+		pm_runtime_put(dev);
+		return ret;
+	}
+
+	return 0;
+}
+
+static int qcom_dwmac_sgmii_phy_scmi_power_off(struct phy *phy)
+{
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
+	struct device *pd_dev = qcom_dwmac_sgmii_phy_scmi_pd_dev(phy);
+	struct device *dev = phy->dev.parent;
+	int ret;
+
+	if (priv->perf_state) {
+		/* Level 0 is never sent to the firmware, so request the lowest level */
+		ret = dev_pm_genpd_set_performance_state(pd_dev,
+							 QCOM_SGMII_PHY_SCMI_MIN_PERF_LEVEL);
+		if (ret)
+			dev_err(dev, "failed to drop vote on domain %u: %d\n",
+				priv->active_pd_idx, ret);
+
+		/* Clear the genpd vote so runtime resume doesn't restore that level */
+		dev_pm_genpd_set_performance_state(pd_dev, 0);
+	}
+
+	pm_runtime_put_sync(dev);
+
+	return 0;
+}
+
+static int qcom_dwmac_sgmii_phy_scmi_apply_state(struct phy *phy, unsigned int state)
+{
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
+	struct device *pd_dev = qcom_dwmac_sgmii_phy_scmi_pd_dev(phy);
+	struct device *dev = phy->dev.parent;
+	unsigned int old_state = priv->perf_state;
+	int ret;
+
+	if (state == old_state)
+		return 0;
+
+	priv->perf_state = state;
+
+	if (!phy->power_count)
+		return 0;
+
+	ret = dev_pm_genpd_set_performance_state(pd_dev, state);
+	if (ret) {
+		priv->perf_state = old_state;
+		dev_err(dev, "failed to set state %u on domain %u: %d\n",
+			state, priv->active_pd_idx, ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static const struct qcom_dwmac_sgmii_phy_scmi_mode *
+qcom_dwmac_sgmii_phy_scmi_find_mode(const struct qcom_dwmac_sgmii_phy_scmi_cfg *cfg,
+				    int submode)
+{
+	unsigned int i;
+
+	for (i = 0; i < cfg->num_modes; i++)
+		if (cfg->modes[i].submode == submode)
+			return &cfg->modes[i];
+
+	return NULL;
+}
+
 static int qcom_dwmac_sgmii_phy_scmi_validate(struct phy *phy, enum phy_mode mode,
 					      int submode,
 					      union phy_configure_opts *opts)
 {
-	if (mode != PHY_MODE_ETHERNET)
-		return -EINVAL;
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
 
-	switch (submode) {
-	case PHY_INTERFACE_MODE_SGMII:
-	case PHY_INTERFACE_MODE_1000BASEX:
-	case PHY_INTERFACE_MODE_2500BASEX:
-		return 0;
-	default:
+	if (mode != PHY_MODE_ETHERNET ||
+	    !qcom_dwmac_sgmii_phy_scmi_find_mode(priv->cfg, submode))
 		return -EINVAL;
-	}
+
+	return 0;
 }
 
 static int qcom_dwmac_sgmii_phy_scmi_set_mode(struct phy *phy, enum phy_mode mode,
 					      int submode)
 {
-	struct device *dev = phy->dev.parent;
-	unsigned int level;
-	int ret;
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
+	const struct qcom_dwmac_sgmii_phy_scmi_mode *m;
 
-	ret = qcom_dwmac_sgmii_phy_scmi_validate(phy, mode, submode, NULL);
-	if (ret)
-		return ret;
+	if (mode != PHY_MODE_ETHERNET)
+		return -EINVAL;
+
+	m = qcom_dwmac_sgmii_phy_scmi_find_mode(priv->cfg, submode);
+	if (!m)
+		return -EINVAL;
 
-	level = (submode == PHY_INTERFACE_MODE_2500BASEX) ? SPEED_2500 : SPEED_1000;
+	priv->active_pd_idx = m->pd_idx;
 
-	return dev_pm_opp_set_level(dev, level);
+	return qcom_dwmac_sgmii_phy_scmi_apply_state(phy, m->level);
 }
 
 static const struct phy_ops qcom_dwmac_sgmii_phy_scmi_ops = {
+	.power_on	= qcom_dwmac_sgmii_phy_scmi_power_on,
+	.power_off	= qcom_dwmac_sgmii_phy_scmi_power_off,
 	.set_mode	= qcom_dwmac_sgmii_phy_scmi_set_mode,
 	.validate	= qcom_dwmac_sgmii_phy_scmi_validate,
 	.owner		= THIS_MODULE,
 };
 
-static void qcom_dwmac_sgmii_phy_scmi_drop_level(void *data)
-{
-	struct device *dev = data;
-
-	dev_pm_opp_set_opp(dev, NULL);
-}
-
 static int qcom_dwmac_sgmii_phy_scmi_probe(struct platform_device *pdev)
 {
+	const struct qcom_dwmac_sgmii_phy_scmi_cfg *cfg;
+	struct qcom_dwmac_sgmii_phy_scmi *priv;
 	struct device *dev = &pdev->dev;
 	struct phy_provider *provider;
 	struct phy *phy;
 	int ret;
 
-	ret = dev_pm_opp_get_opp_count(dev);
-	if (ret <= 0)
-		return dev_err_probe(dev, ret ?: -ENODEV,
-				     "no performance levels available\n");
+	cfg = device_get_match_data(dev);
+	if (!cfg)
+		return -ENODEV;
 
-	ret = devm_pm_runtime_enable(dev);
-	if (ret)
-		return ret;
+	if (cfg->num_pds == 0)
+		return dev_err_probe(dev, -EINVAL, "no performance domains configured\n");
+
+	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return -ENOMEM;
+
+	priv->cfg = cfg;
 
-	ret = devm_add_action_or_reset(dev, qcom_dwmac_sgmii_phy_scmi_drop_level, dev);
+	if (cfg->num_pds == 1) {
+		/* The device core attaches a single domain before probe */
+		if (!dev->pm_domain)
+			return dev_err_probe(dev, -ENODEV,
+					     "no performance domain attached\n");
+	} else {
+		const struct dev_pm_domain_attach_data pd_data = {
+			.pd_names	= cfg->pd_names,
+			.num_pd_names	= cfg->num_pds,
+		};
+
+		ret = devm_pm_domain_attach_list(dev, &pd_data, &priv->pds);
+		if (ret < 0)
+			return dev_err_probe(dev, ret, "failed to attach perf domains\n");
+		if (ret != cfg->num_pds)
+			return dev_err_probe(dev, -EINVAL,
+					     "unexpected number of perf domains\n");
+	}
+
+	ret = devm_pm_runtime_enable(dev);
 	if (ret)
 		return ret;
 
@@ -85,6 +244,8 @@ static int qcom_dwmac_sgmii_phy_scmi_probe(struct platform_device *pdev)
 	if (IS_ERR(phy))
 		return dev_err_probe(dev, PTR_ERR(phy), "failed to create the phy\n");
 
+	phy_set_drvdata(phy, priv);
+
 	provider = devm_of_phy_provider_register(dev, of_phy_simple_xlate);
 	if (IS_ERR(provider))
 		return dev_err_probe(dev, PTR_ERR(provider),
@@ -94,7 +255,7 @@ static int qcom_dwmac_sgmii_phy_scmi_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id qcom_dwmac_sgmii_phy_scmi_of_match[] = {
-	{ .compatible = "qcom,sa8255p-dwmac-sgmii-phy" },
+	{ .compatible = "qcom,sa8255p-dwmac-sgmii-phy", .data = &sa8255p_cfg },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, qcom_dwmac_sgmii_phy_scmi_of_match);

-- 
2.34.1

