Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579882;
	b=ZEwN57RxQTnO5EYpWSmS2l6YX1w2Zbz/Fhoylq7VP2OkO3UZ3i6wsHQkGOFfLyAi/6AO
	 ZROX/JW14tsxrq38kbBcJF++/2iQKudwMbu3C84ti1hHuAlkysT/gR2BP5ZCQeGWntT8u
	 78zKb3HdAKkzZOlDlwkMoN8M9N6ilNPS09/0TLSp/xR3j0ku2/QOwG+w+6Gd298Rbbz+7
	 BIIOneXb/eCf9Jovh+JKlbB8f2E38yi2T8Mrq8l6u0wjZYkVgzQ86RJouboebSrA+kpzb
	 j+farrDbN52Mpu6FGkK7cMmC5oAsTzw3KhWPd7e1OFhNFBG1mWvrjuoQZt2OJoyfyAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579882;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dkZknBEl2VEV+DGHvAls/rz3vEj66gDlp2zM5dwDmrA=;
	b=jX3vssmfR+omVDV4wxWcAnr2SBi/l9Fqo4rHKCAWg0Fa9/QREW/9tJTaImj1KVoITNHy
	 JQ+grn1CD9mq8sPBVc8+m3f2andnUpT8LlA2WvJZ9fSXOIwDymYkPM28DkVcSAO3VvAax
	 zees1X/KDdmEzkr9v/4X4cnVKiCaQrAfF+yyypXbFsc9+s4TSLevSPZujy/kY5SbW+pbZ
	 4id/Jg37qb3RG43kkpF9vaqY2xW2VBLYmX5JyV0sJQMFN6sDLu4Q4t7XY01zcAcdRCugL
	 ZDUDl1g1hFJo1sqceLLPoprB0/qcT5R5Xoak11LS9gDsrbvr2FmckibT2FjluLaQDqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K+2lfufH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T8rtd3pf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDCBF606A334
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDCBF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K+2lfufH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T8rtd3pf
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PvWm1844570
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:44:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dkZknBEl2VEV+DGHvAls/rz3vEj66gDlp2zM5dwDmrA=; b=K+2lfufHWpZubvHq
	SojnPWrWKo42TqeJUqUHeiCPtmMERrcGTZq1Se+QrDwg10yvu/6Y7OjeZLuivQFr
	Qj+xNMHLf1ev9jhxGMnkS6Jo+MgOyc/1WYNcU3656+maP2F44EEELiCoGD/hXMzu
	ShQjTZ8riOlxlNN50MIRGdZYrYY2hwlvhEiSdP25FZJWbjArCuJI84C4IWFJVoLE
	1yXehjqpASEcuzuwZV+WLAF+qZrwHUCCHQCAS98uZdrx/vndPCYMvTT5/ciS7yjP
	mEnDX5iM6LjBRM0ES5mdRY9hUf2t4/AeQiQvzCl4C2DwsPYxCuNnbOl7d69RiXqF
	Am2fZA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0aaq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:44:40 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2edd25534afso18685295ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:44:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797579880; x=1798184680; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dkZknBEl2VEV+DGHvAls/rz3vEj66gDlp2zM5dwDmrA=;
        b=T8rtd3pf7MBQRWQlPRpTHMBFzSKpRGbwpBnTyHTATwCX6JF1Wr2kH70c0Gemo/Tr/s
         N9hYK/JBzS7RcrgJ6JKmDP/cMfHRWqYyDNIlaNEIRcK9Im7a0Mag68E/F4zn1gqmKdr0
         JsaR5XRQhmIheTp/t30Ot5kdG3KvG7o3KOYiZB1LRtUtz9pzfZuSwlBoeH20ihQMUgHE
         t/fbSKHXdCxGBISIkLSFdCVyLTNIHcSclUapbNSazp6zy+zmEGQaaxf+Qft+s2XXSmvj
         tH8ZAOFAMX0/mBbAnPTLaKQhiqhTpLz+ypMVL8ZxjK7L/ohNvA+CN22j6F3mEhlXa9fu
         586A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579880; x=1798184680;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dkZknBEl2VEV+DGHvAls/rz3vEj66gDlp2zM5dwDmrA=;
        b=urTUVgOBDQXt3Nss9DmE84cyrB1AkcGXYxtxBrIy4ysOH9OZVKIhz3hLABZI4qEZY7
         KHQ//aqqMNQuNu7CtXxgvIGYfVC16Qoe5aLwEprLBMdZI7/Zc3LJ/34h9x5wWFb7rKJJ
         /pVv8Rmtro34+Qq2phSPGuGyXHfo4HQ3Pzjyv+dRou7MbC2PzWzALRurYPKujWAukBXv
         9b7rr06e/VNIn9m7pTd4ICKilhhJUD1umFIV3fAIGoWTRcXqO6ytMfFGSmOGR5BetRTu
         Zo5ZLmfdNRuxG3ZWQTIFjge5XfUsRsBlKWADhE2YqhFz417M9XQNo4veOCxbTpB3CZcC
         sALQ==
X-Forwarded-Encrypted: i=1; AL+hErEqmNCct2qCDQ8wylelJoklF1GdRHLEB3A57sPma+LMIxDZ8ZvHBLB+FDGp7/2H7cZTSlp4kaSC51TVRSY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuytzM3ilAQwlU9EH/rXyBrkcmxC2ukWEEi+6nmcXXLZeC2Vyv
	qtzmxtxcufMmA30cyQQvjK8TMUN+EEw8j4Hxj+Hx8gk7k4u5C+4lEXwL3h+MQjIsM0MfWHYDVVJ
	TDrTcXxQkWLc18a86T7tAhV95ewFZKyGkrPqwld0pGwrVmc2QaEcPNoxOlDNOk0spVQdnhnlnFB
	4=
X-Gm-Gg: AZFdTZdKXj172h8JkNdZv5TDbdPpqBFqO2cQc93ItaNIKHWoQ/2h8CrmQABprTFHVSb
	uPZJhWMG69QKcaspzx0pCwZWqnxMqepj8AvVG4cQhKWLyf2jBsRAK9fhRV3QQeh8rLZSpEffwdL
	+XR9F+5/JkEyrafkHnsvdfaqbU2c3dwlORtcT82kifAS400KV4Xe4z3spvAsosMXxHJQhz7BbFe
	JjcGuVqLb0ekMsW3a2kQBiDIBBh5CKNjJy7MzpXsBUJLYOybbKdhenIJlUggU8W9sJoKxfoww5C
	2r72WTHtoNGngxluYer7815GZCQ0tSPa6Qj68rDX3jsZQvDDjBRa6hvpaZhb244hN9rpfnjXQTH
	pSLA23g91U/DBq5xiRLeDvz6fS80v2Z5MXLiD5cvjxchF0R09nAFZeUCHdHyZKhOiWvJidLNVyN
	OUaeXi1flXp7Rrbmq3
X-Received: by 2002:a17:903:3805:b0:2e9:6b5b:3db6 with SMTP id d9443c01a7336-2f548a2ed46mr40160935ad.30.1797579879611;
        Thu, 17 Dec 2026 23:44:39 -0800 (PST)
X-Received: by 2002:a17:903:3805:b0:2e9:6b5b:3db6 with SMTP id d9443c01a7336-2f548a2ed46mr40160635ad.30.1797579879055;
        Thu, 17 Dec 2026 23:44:39 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54d44129esm33757075ad.59.2026.12.17.23.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:44:38 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:43:52 +0800
Subject: [PATCH 2/3] phy: qcom: sgmii-eth-scmi: switch from OPP to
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
Message-Id: <20261218-qcom-sgmii-scmi-sa8797p-v1-2-c16e2ca405b7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797579865; l=10286;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=PQYVflpjbo05uxSbpHLxqiRNutBMpGmnkMXyclWbur0=;
 b=1PgYldOrMnGnD/Y0Hm3EbSQDjTurzzGxDF3Cx4VQ4Xe4ktUK8E7i1TOkNFrVSxZYkglaINmXC
 TobUOIWqJGHBTH/RYLlCoCzij7EBMXhbCYrBSt1Aa2g9LfJvYLJ5w16
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-GUID: yuT0x4o4qwmIgbPIzq_vvvj1QyY7mvZC
X-Proofpoint-ORIG-GUID: yuT0x4o4qwmIgbPIzq_vvvj1QyY7mvZC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfX8HEqTo0LWszd
 oZ1ntAWn5b1Ads02H3P/fCvPv5fQ2lVaZEWCguZX4cW7kZ/udRJzfJEASj0R4AtAeFutoXAkB2p
 bqxWrFQtAv9OlHjis4wZTNOKr9ey1cSrvf7tKA841v1uxp/wYWu4VDAoMwAfRyl9oDoF3T6fBXY
 n2l4lguFEIRZqXnel7TLb9bgxV73o9DZ9suniVIW5ny89+OCW47auwRRwaJeSBr+1OTXEIdmvl1
 81wrRea0KovKacKqMO9bK38lVj7h/gR0qRws9jnHXvZC6ooXI9v+x+NVhecDKG2o/LwiWkPMS3/
 5uJeKVVvyEWNuz8m7IdgS/TXhvEKADP2WsE5AJzt6z6epMuZt3UOqjIFocWEp+Z5ZwB3Jv9MHHd
 lDeKRmQ+quDgqg/l6NrFYyPIXL9qDu+s31W1WWeHf+6qSmL8nna1kBhkOK5Ce+D39w+6XNs0s0p
 Jx2pkuS1Loia2EDkziw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfX4XohTNc3wnpX
 05ZuJIHb6+wKmUTkVeC080imXZYtwt9wjsJjITU0WvALH+/EUnOOQGBHlpMbzx1xB8ww2g2rLaQ
 Z80q6M53pg6rC190Gfaatfbb8hB6ew0=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24e468 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=-GrjfI8S4teY205YB_kA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180030

The driver sets the SerDes level through the OPP API, which only
handles a single performance domain. SA8797P has two, so switch to the
genpd API: attach the domains with dev_pm_domain_attach_list() and set
the level with dev_pm_genpd_set_performance_state().

SA8255P has a single domain, which the driver core attaches before
probe. Put that device into a one-entry dev_pm_domain_list, so the rest
of the driver handles one and two domains the same way.

The two SoCs also support different interface modes. Describe the
supported modes of each SoC in a table that gives the domain and level
of each mode. validate() and set_mode() both look the mode up in this
table.

This changes when the level is voted on SA8255P:

  Before: set_mode() requests the level directly. The request is
          dropped only when the driver is unbound.

  After:  set_mode() stores the level. New power_on() and power_off()
          ops apply it and lower it to 10, the lowest level the
          firmware accepts. If set_mode() is called while the PHY is
          powered on, the new level is applied right away.

PM_OPP is no longer used, so drop it from Kconfig.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 drivers/phy/qualcomm/Kconfig                   |   1 -
 drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c | 221 +++++++++++++++++++++----
 2 files changed, 187 insertions(+), 35 deletions(-)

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
index 81bed5702bc1..8d9218d9568d 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
@@ -12,72 +12,223 @@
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
+	unsigned int perf_state;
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
+static int qcom_dwmac_sgmii_phy_scmi_power_on(struct phy *phy)
+{
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
+	struct device *dev = phy->dev.parent;
+	int ret;
+
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0) {
+		dev_err(dev, "failed to power on SerDes domain: %d\n", ret);
+		return ret;
+	}
+
+	ret = dev_pm_genpd_set_performance_state(priv->pds->pd_devs[priv->active_pd_idx],
+						 priv->perf_state);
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
+	struct device *dev = phy->dev.parent;
+	int ret;
+
+	ret = dev_pm_genpd_set_performance_state(priv->pds->pd_devs[priv->active_pd_idx],
+						 QCOM_SGMII_PHY_SCMI_MIN_PERF_LEVEL);
+	if (ret)
+		dev_err(dev, "failed to drop vote on domain %u: %d\n",
+			priv->active_pd_idx, ret);
+
+	pm_runtime_put_sync(dev);
+
+	return 0;
+}
+
+static int qcom_dwmac_sgmii_phy_scmi_apply_state(struct phy *phy, unsigned int state)
+{
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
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
+	ret = dev_pm_genpd_set_performance_state(priv->pds->pd_devs[priv->active_pd_idx],
+						 state);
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
 
-	level = (submode == PHY_INTERFACE_MODE_2500BASEX) ? SPEED_2500 : SPEED_1000;
+	m = qcom_dwmac_sgmii_phy_scmi_find_mode(priv->cfg, submode);
+	if (!m)
+		return -EINVAL;
+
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
+	priv->active_pd_idx = 0;
+	priv->perf_state = SPEED_1000;
+
+	if (cfg->num_pds == 1) {
+		/*
+		 * The device core has already attached the single performance
+		 * domain before probe. Wrap it so the rest of the driver can
+		 * always address the active domain through pds->pd_devs[].
+		 */
+		priv->pds = devm_kzalloc(dev, sizeof(*priv->pds), GFP_KERNEL);
+		if (!priv->pds)
+			return -ENOMEM;
+
+		priv->pds->pd_devs = devm_kcalloc(dev, 1, sizeof(*priv->pds->pd_devs),
+						  GFP_KERNEL);
+		if (!priv->pds->pd_devs)
+			return -ENOMEM;
 
-	ret = devm_add_action_or_reset(dev, qcom_dwmac_sgmii_phy_scmi_drop_level, dev);
+		priv->pds->pd_devs[0] = dev;
+		priv->pds->num_pds = 1;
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
 
@@ -85,6 +236,8 @@ static int qcom_dwmac_sgmii_phy_scmi_probe(struct platform_device *pdev)
 	if (IS_ERR(phy))
 		return dev_err_probe(dev, PTR_ERR(phy), "failed to create the phy\n");
 
+	phy_set_drvdata(phy, priv);
+
 	provider = devm_of_phy_provider_register(dev, of_phy_simple_xlate);
 	if (IS_ERR(provider))
 		return dev_err_probe(dev, PTR_ERR(provider),
@@ -94,7 +247,7 @@ static int qcom_dwmac_sgmii_phy_scmi_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id qcom_dwmac_sgmii_phy_scmi_of_match[] = {
-	{ .compatible = "qcom,sa8255p-dwmac-sgmii-phy" },
+	{ .compatible = "qcom,sa8255p-dwmac-sgmii-phy", .data = &sa8255p_cfg },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, qcom_dwmac_sgmii_phy_scmi_of_match);

-- 
2.34.1

