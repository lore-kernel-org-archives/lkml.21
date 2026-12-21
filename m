Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839633;
	b=Tavm1LG46A0UBzTnUFrrfp9MZMoB089pS10iJwW/QQgQVvIVGscTXHAhh1qtMBO/pW5l
	 ds/wp1JDsso6R23bkI1dJjJu3zbykg5o/bk3YbyXnFzsbWNCO1OJpN1FPZVDt7QlFXEZY
	 4NY3vZ9rGmRYIac9Y0tC25Pol8AoozntZrOYTm9d2iSIa++9PiiRQYfqq22ctu+RoOTpD
	 e5qhiv9ZAb8A66S+Od7BSE1RCe9IMccof/pAZ13ssQu8/Kuf5wfA/37yrgCTsWQCuiuom
	 qrKoxJzvDfLvY+5YuDd2Pke3BnLjHzXGnhUUx9+xsPgF/yV8YmeY1P8Oa74OgFgW+RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839633;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hWfzSYLJc8006hm8bHgOPh1z3Gd1C9u54XLWBQ5h3Lo=;
	b=cn1xqSTDnY8y9NZdv/jh5znwUFmJX/D6gy5KOeUYO1fXeyff/SCQdQVZT/936ZzL531I
	 kp5LcLyYqf2VZtfObhAy4Y4/yKnKqAH+6TVLwbFym783SN5yHI5RegWAr9MpSOn9HvLjW
	 /Xksbr7MaTYfvyxdCBY/8Jri2yPr7GzdIAn4HO67mQx7OtTO5U+6v1oX7EuQy4R47/+xo
	 fauqz8w+aYgMVxOLLgaSa5HEDWqM70VLf3xOwYn1bg9/vnvxjv3quh8TZ2UTsJ2k+AKCE
	 4XNKRLxujF1ZvX0HR4kzLR/62Sfd2uf27JzhObezk7WyD3igHw6QRcDpmk2pbio493A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UzbIreFP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DM6EJFdh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 624E8606C842
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 624E8606C842
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UzbIreFP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DM6EJFdh
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pFNX1846868
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hWfzSYLJc8006hm8bHgOPh1z3Gd1C9u54XLWBQ5h3Lo=; b=UzbIreFPWOndGHCM
	z67SWTxSuiSsRW9ccnZy5RPET6b4Pe4gXLkyauxW1Nu3oZDFXdRuAzkNyfk2Gk1G
	ffyUzQ0t4in0bIEV6eDGDiQjrboU7QYMuCVynRc4oQ6BWqB4oBB6zUTzeNZJQApP
	4z1K/FpBKsI4FX3Ak4Yw2e+OnGiC0qixwcxaQ6e0Ee2fcHo6f61eWX82Bn6PFM8s
	M25DN98Q7VNYODtVVJhPQ/YTjr27rM1uDWH7nZQsxlmHvVn59BjM626GxouirB6I
	7biWR50zK8PMu4RH7gb7dw6H4OIiISCpPCXIfIy46jw4t1UmcfTN+zwX2dJu1K4E
	1hApFQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j87cn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:51 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b9abe6f07fso1408766a91.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797839631; x=1798444431; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hWfzSYLJc8006hm8bHgOPh1z3Gd1C9u54XLWBQ5h3Lo=;
        b=DM6EJFdh7+XjiaaUfngaHbhBFUg7O7ZXf43TdrBFXOgOIHFAd1TYIDeSf+L+FBhx6j
         HD9ApPpvhTZkeM0wKL7k5fjnusJRQzKVs88UrbYrTUbce6DlimocBPLLnW8K3iWZvq3e
         DS8zLS7ZMaYa9td27ZQVHgYsCjUNGFPBm2hzmBED7fLV0bSkMnRDVqCD94btZy5HOuis
         JrKwPWRmWpSsCPDNB9UI6WCa8TdU5gl1MPlSZcJHLoJ7jmjoMYEkM2Vl/CjRBQvzdGzE
         qt6i3/clifLpbSyAzK7zAMncW+rEV/Sgo/fsWkFeUI6OyXUkg5aYUElNPkaENsX6S7ey
         sPiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839631; x=1798444431;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hWfzSYLJc8006hm8bHgOPh1z3Gd1C9u54XLWBQ5h3Lo=;
        b=EsFK3GCqbfeh52uaLjB+X44/TPOfxKtpzJmlp2/Jnww4EfzKjn1aPJSuNDX5Plt1aO
         dF8aDBOyWVABqgU3kVaAxTJxosHgMy8FRQo8tKvf0UcbwJbTOS7ASQ5+g7S+t/uqh1jD
         r0jDq7H5EVhOCqtVU2H+f4IOkHniFn7pCXVvn5HmEt0GWC1H5bLSInQwugbZ5A+DZyF2
         TXzqrDPTk22Snh1FezYtp2Qppk0FCnc0IuKfRePQnLj5XWLduq3wyJWjIBFz3o0QoPl5
         j0UmcE5SQgwvJgAsmlC9ArQlEO7nJhecIvQRSGWZCOUlkU4b3CE/HVCF4V99l5In9NCP
         lNgQ==
X-Forwarded-Encrypted: i=1; AL+hErHDlb+XGNv9AT6oLM4y9diuvAXtcMaShZCq5gir3hWLjNtAndEUwjBmUzG9oCxn09gno2EHNKNuPIQZML4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSmfhZj+AmMLVFQCn0MSyB+oUp/9AQHCi50L7vkAZbQtS3DeJb
	F3a9Or5Ot0rQSjUGhvZu55X/lyh7q4gCk1+iIH/TR3ajeajKtZOKDxTchpdPvZXsJPxUaUAas0W
	3C1OpbvQxMhkj1j8ldH1Uq/EPpK592YS7jpisjKykwH2gQSHymr+t8kGRFcbSGyqQtgA=
X-Gm-Gg: AZFdTZc6NgGXFYaO8frgr/eAhaSzF1eTqeS1khb/pN4y2KKKGWGGT3QMR6dErUb6Gqw
	jfJWlCVKXAYZlfXROWnWuOZAqBwJT09oLxqhBniMD/Wq/DwOztdAKvjcCkqJrZSG05Y2SGGJbZd
	KC1DEzzAW5hqDzGq3OxQCo+R6k+NzcpavQn9D9nbj83vB57yWxalB32KeiXuoNpDLjhxfO5EuJ/
	DfZqTbX6RizXpMNSyVtHDBNoQEqh4aaOV7VClhyOmPNOpsOsZAOq1XV5egmI2QATbTGgMpWF/3p
	xik1BBbZ9kqLWJzeU7GBuJUiXFis5MlOa7Jq4UXULp2KP7jM2J2gbAJpkiifGSWsmjON05zJobH
	bhrjeNFD5Wj5nZlPd+2BWdBUy2fzISNmv50bpVBaWDQZmRGwEdtOAdMmilEmX84OnDa3vOLkxFM
	WNP2rmFciHEdYdxbqI
X-Received: by 2002:a17:90b:2d90:b0:3bb:8a5a:f7dd with SMTP id 98e67ed59e1d1-3bb8a5af8ccmr1417942a91.64.1797839630747;
        Sun, 20 Dec 2026 23:53:50 -0800 (PST)
X-Received: by 2002:a17:90b:2d90:b0:3bb:8a5a:f7dd with SMTP id 98e67ed59e1d1-3bb8a5af8ccmr1417928a91.64.1797839630220;
        Sun, 20 Dec 2026 23:53:50 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm10137486a91.16.2026.12.20.23.53.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:49 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:53:15 +0800
Subject: [PATCH v2 2/3] phy: qcom: sgmii-eth-scmi: switch from OPP to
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
Message-Id: <20261221-qcom-sgmii-scmi-sa8797p-v2-2-f018169fd1ae@oss.qualcomm.com>
References: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
In-Reply-To: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839616; l=10815;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=q2LCjOmBoBfVmGAFSJqcsFCWFRsqTrrTPQsHqnmZQdc=;
 b=CNkmOPXINHpil4yZLCfruGw3/Z0iLly45feuBT9JyiQpY4Tbw1Qjs1J3bHRTQeQ8xdIo7V6j0
 05aXvIzB7PSC2LY5j7J3KED8vrzuAQJ3doOtWtm/mcXubJ1yKJogUwj
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX6JhSkP3Y5SZ0
 DnCYydYJ38kfFreR6hsmVJm+RNsji0hYMgzfSPXT+/sF4kc7pipucr8Zwdp8/U4wMQh2KJQK8w7
 HLgIYrBqiXJ5QCYeyOUxm+qa21eha6U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfXzNYOS4euPgeE
 Nfyxgj9l2a7SDWyG0y1e+NblMIx9sS3tOQxoCtKGM7egz4k6cxwPR9fWE0v1K4OJrWj19DtnJ/x
 nfVFE9iBaLXpR/T0Tt+qv/f7td3zqLWUqn+RtcyiymxJss19YWx7BgfqCHBPi8uQPZ44dtJ7gWy
 /suDYVfzDVl37oYoyvMXZrNz8cF8KEvCM2Pj1O9bfqvb/CBhhWDk8uc7cTwhkJGeSyX7huS3Z5m
 DuOc53oSQxFMD3p0AMMIlIZFu+G+zZDJqhqu2QTxV0+Jfes5SQl3mTnbARDZOY4bk0qoD2q6a7w
 kO9SbvdiSJizfbMyQwsF6T0Mz/i5ds2Tkg7YzEGzUA2sy6pd5Et8u8j18oLIKP4jRYLi430hjnX
 FoBPzyl4iXGVAZxQNAB0tjnI1/ynn65He/G2pM1gnmdvjteYLJJYiHkwW6eS3FACea3yMKQoKQx
 roCpfJkJbOE65ZNwutQ==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28db0f cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=1U2UZAi2kaSxY6wGtI0A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: -vLwf_6PTxZNEAlD6pe9J9LG04uO0C-p
X-Proofpoint-GUID: -vLwf_6PTxZNEAlD6pe9J9LG04uO0C-p
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210022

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
          firmware accepts, then clear the genpd vote so runtime
          resume doesn't restore it. If set_mode() is called while
          the PHY is powered on, the new level is applied right away.

The OPP count check in probe is replaced by checking that the
performance domain is attached.

PM_OPP is no longer used, so drop it from Kconfig.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 drivers/phy/qualcomm/Kconfig                   |   1 -
 drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c | 230 +++++++++++++++++++++----
 2 files changed, 196 insertions(+), 35 deletions(-)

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
index 81bed5702bc1..bd4ed0f896c6 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
@@ -12,72 +12,232 @@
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
+	struct device *pd_dev = priv->pds->pd_devs[priv->active_pd_idx];
+	struct device *dev = phy->dev.parent;
+	int ret;
+
+	/* Level 0 is never sent to the firmware, so request the lowest level */
+	ret = dev_pm_genpd_set_performance_state(pd_dev,
+						 QCOM_SGMII_PHY_SCMI_MIN_PERF_LEVEL);
+	if (ret)
+		dev_err(dev, "failed to drop vote on domain %u: %d\n",
+			priv->active_pd_idx, ret);
+
+	/* Clear the genpd vote so runtime resume doesn't restore that level */
+	dev_pm_genpd_set_performance_state(pd_dev, 0);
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
+		if (!dev->pm_domain)
+			return dev_err_probe(dev, -ENODEV,
+					     "no performance domain attached\n");
+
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
 
@@ -85,6 +245,8 @@ static int qcom_dwmac_sgmii_phy_scmi_probe(struct platform_device *pdev)
 	if (IS_ERR(phy))
 		return dev_err_probe(dev, PTR_ERR(phy), "failed to create the phy\n");
 
+	phy_set_drvdata(phy, priv);
+
 	provider = devm_of_phy_provider_register(dev, of_phy_simple_xlate);
 	if (IS_ERR(provider))
 		return dev_err_probe(dev, PTR_ERR(provider),
@@ -94,7 +256,7 @@ static int qcom_dwmac_sgmii_phy_scmi_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id qcom_dwmac_sgmii_phy_scmi_of_match[] = {
-	{ .compatible = "qcom,sa8255p-dwmac-sgmii-phy" },
+	{ .compatible = "qcom,sa8255p-dwmac-sgmii-phy", .data = &sa8255p_cfg },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, qcom_dwmac_sgmii_phy_scmi_of_match);

-- 
2.34.1

