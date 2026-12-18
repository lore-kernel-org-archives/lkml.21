Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587846;
	b=H3U6dA/WHLMXOHntRGLKqWUHpzNTyIAFAOIPkz0IqTGVcb+tb4agtNnBj0Bv8wN3i4dl
	 lGKoDtkPfAHv8A/Ipn+6LzaxmdyDLgDGQejvVqtnm9+RxDG+PIqb+b6vObjN3QsW1CjUl
	 ZxZ/ADWiY14zudy375iG2i7R3HMuod64FfgbhIJfRHWdDbEjdcDKNi1gDxikXlmAuoogD
	 1ybPEiZMsDh8FbT8GE2RZHQpIotwA+Q2wdwHi06WmLqF7uJ2hkImz0HGWel7SLQKtp2Q3
	 lLJPX8gKqpE1ZCTjhDgNkzo9E8TGs5rfj/X+xkjr+eUPPkbjin4ubucb7FkxJI1EMvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587846;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/tkxtr8BkFpJzSgTZJW6UzR34ptBjpn8X8ypItRaHps=;
	b=NNKyHr+DJ0N7Zel7LA9FkYCTnJXsjtOeMFUcYBBvrY7+ANqxQsORX73xeIYngolJfWI+
	 /wBC2Q2X8lOYZZy0xx9KwmoWDzqcfdjXylYX5xiDgeE+2LbF9/QxRcHgf7NlHpdmyTsjv
	 eQ+GfV6FQ1uf9WUHSiTei/9h5hjnMBUHFljP9AN/6f4CfOr6sZ1Vlpv5yo+9XnCVetuxK
	 Tb36EPXwiVb0i6J3fHjyytZIQOMOD03yhDjPceYkB+c7ATZ8fGvcABhxAdIAFc8TjewV8
	 GMxgr6uO1bXFiH3p9ChCSft8ADsqHAGZ/WlLcBVJEh6oCt8DyzQ0z/mfMdAdQ0ketWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m1vc1oMT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CmpbaOyn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E047B606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:57:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E047B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m1vc1oMT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CmpbaOyn
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PtO32852081
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:57:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/tkxtr8BkFpJzSgTZJW6UzR34ptBjpn8X8ypItRaHps=; b=m1vc1oMTn/riV934
	8lGOClja4J/WV2DZ6tvLMtXPRS+myrm3xL9NEXXSOxBpTGqAymy9Y1ofDo4WFdca
	ZPJTVUmKdDJexMBfunP7r2JqTN2RqRd7HNR0KBYmfO4VwXeqji41q9HReRTTRUab
	diG21/aYgov+n4FPEyDxblL7s+2gXuni0ApCxxNgiK2VumGL0MJw1gktGT/blNTQ
	zC20dUkmk7DEWY2VDxJbw6eXxGMbR4FPWEZeXAJu3yM1IeuyM++hUnZrWmLKhlpi
	k1rtw2ZQwjobSwDpAcqrB0r17dZArb7JZgnboxz4XA8onDwe5nTyT/NscFcWKYVD
	FxkMZg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8u9b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:57:23 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b99151950fso749955a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:57:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587843; x=1798192643; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/tkxtr8BkFpJzSgTZJW6UzR34ptBjpn8X8ypItRaHps=;
        b=CmpbaOynL3cNqJflMD67abscqWWCZXfLFJxOxtL5rdGqcYrDqQQ6mCHCQiro5VhFJE
         A7MI5GTwoeimqVT9QnaZepTL0WbI42iyzEiM/YAz55G6U+cQnOkwAZUMQLQIkLQBxjXO
         nYt5rT6F2kabTrsNYXXlrPRJEXqdCcJ9aQU19xRgEIZZEy+L/PRfcR1nmVfuCBrbRWYe
         GrE0qFc8ZsIZcapZN3QtDLvbvFQG1/lVNznravpVyr5hrXG9Q41t2B4WiSEGPiax8rMe
         7DjSZPKrIdb1n81x+oGTjTAZvgzNqscpIy4tyxe7nWJmc215rALVL8uRwPSimJkRYa5N
         0JKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587843; x=1798192643;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/tkxtr8BkFpJzSgTZJW6UzR34ptBjpn8X8ypItRaHps=;
        b=v6e0CUbCTWIYFqvuokPLDKVe+9tmY7hr9WHrZJm/9NoHE0SbxecuCsTTK1fy45P0Ps
         sAx8Gnl1qp0g57NX3vqvJR0lRE/h3RKDNIBklxbFRIfPeQcB4xQYL46hY3Yp4IelXi1k
         GTmVTCJEWj4UHdOXOpcu6QonJcaXaHX9UIwF0qGRSVZh2+Osz6+xpDNaq3spjfGpR4nH
         D98yFwKEqUZTNpho3pAeoekbUyUMOdMcUlqZ225bk8rogITZj4KhRSv30sinjKsp8vK6
         HO7AuJBrMgY22wOIiAAFVtfaaIbgSuxj9qp8jvFawMBEQDyTSdJAeH0h+cAsR9on9Kjk
         t49g==
X-Forwarded-Encrypted: i=1; AL+hErE9KjxbKtigQ3g5sr+1mvrRnT3aW0AVV29xhJ6apdQy3HgHFQNY81Iu9NAT/MlWzgQHuUUtnrMd4GlKJx4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFd+E7FbHdUvXcBxuFyfXgE+cWJZkbesQEpCu49ujpfut5QYmPW
	T6htzplCHAxBtHMTzc9ciHGAA1awJlL98vOOKaa7PCxqfTmWUrBUPmkIUWZ31htusIAKd/5Nagz
	W46AJVxqPt8YuO0DLjcz+RNwk1OxnYj/c6PFhYec+1BfdmpnHcp01u9d+1p61Ppf1Okc=
X-Gm-Gg: AZFdTZdVyNXXDEqpg24X+rgf8Vw+60hVYFWLp5/zo/2RnPExbOH8eyMiaBjWlTxnJMF
	9ctZcEtiYNTih5f9mMt+slNYuZ1eJ6ox3POqQMvfozI9ulyJV9qwDKIIpk4V3QoFOehXRnCGHYi
	gucG+3thMn7cIgsugCV+J64qroav2j2X/L0YKIYJdBqwz6nfNqR4Hr3acb2ywzPQoAFsny0A8At
	eD2ptyiWmDzQolu5MuyBH3381lHFGIn5W7f5Rl60WHNZmmUYxeUMdgcMFzAMtf9Gz+LlSZZ70uN
	NvWJSb7lrIqe94pY5QQ17oPIdM7EWOi3CZUB2B1AznXcAL7F69SsMSgum5CHQ5mTQ39QxMeJfkf
	qy0qp1BaIkKc2gNu7Q/lTHfiNttIouK65VVNLtO0ivP42x1wdbTIesjYhZBIlN1Cm7si96Lb9oD
	yzAiV+DD+TXmE3
X-Received: by 2002:a17:90b:4c05:b0:3b9:568f:61b8 with SMTP id 98e67ed59e1d1-3b98f6aa1c1mr1444648a91.43.1797587842849;
        Fri, 18 Dec 2026 01:57:22 -0800 (PST)
X-Received: by 2002:a17:90b:4c05:b0:3b9:568f:61b8 with SMTP id 98e67ed59e1d1-3b98f6aa1c1mr1444624a91.43.1797587842323;
        Fri, 18 Dec 2026 01:57:22 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.57.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:57:22 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:52 +0530
Subject: [PATCH net-next v6 09/10] net: stmmac: qcom-ethqos: add Shikra
 EMAC support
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
Message-Id: <20261218-shikra_ethernet-v6-9-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
In-Reply-To: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=2994;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=fRMA7iVlyE0Aotl1z4iO20EyPbXqJjmmTJuBaMIflUc=;
 b=bYVQnG+kkq3iwostH3mgNrXyT70G6wdheN9wkhZLaOIbwoM50uWIFG3iHY0DRwbrAIRJ7bJpp
 4DxEkM6KIVIBSEu2OUZ9zNwfrcZ4D5vylfq/5CnxUsqsHahQlUKO9vz
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: jwt6l8jA_MUuRoPUzlOg6dTGT0rkyE44
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX8nmPkSURBe1v
 u1Jw+eNqkmb0t0VQVgV29PdoAAGPRE3V6JHJ6T8yS9WpPJTQgLHzf6OFkBgaQccs/9ljXK5jnGd
 9E/Pm8+cwu89Te+lAw6fnfRFsxXtin8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXzZf2rFvMjaNM
 QPidltaPet+qEbCpHnBv1lQ44oKihR6A3rBl6qsukvhxo7NWWwGHZsWK/nWj1ye4nbNTRSmbVj/
 zoEjX6zh1RuFgWjkJr2Ike4qum7Lah5nkjkDT3yCotjiVdtMcWsYyF4YpfbJO029ADjrW6mjBAr
 ToyN6bnzYEirHVh3R1xE26uyeZ78CRwy+i1UUhTXSxMlzs2Ue6EBAVCPlGWOCO1g7ouO/XUJTan
 1bAz8ugJ6fyFBi76ZNCaeuX4+aXoTojd9nfbr+uvmiIeNcPt7V3gw+meC0NVQau1gbEdYfm1Ugt
 Ba83MET8ExnhB7lS/rmcPY3h+GQfyrf0vbJ0h3RVVGqknHUtmjfmWYdYkkAZzHirC6fbCeLcxZT
 brRagqtQsyuda5/P5Uxs1A/C9cl7t97j0gQ9uhfmbQwnpXWKlSdVF6QrXb6mpppEp8gNtyAi7bB
 r1xfSutI7NU30hWhLOQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b250383 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=vJG1We8OY9V4yim2nlIA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: jwt6l8jA_MUuRoPUzlOg6dTGT0rkyE44
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

Shikra integrates two Qualcomm ETHQOS controllers based on the Synopsys
GMAC IP, similar to previous platforms. Register qcom,shikra-ethqos
backed by a new shikra_data descriptor that enables the three NOC clocks
required for DMA memory access (stmmaceth, axi-noc, pcie-tile-axi-noc),
and the 36-bit DMA address width.

Set the NOC clock rates through an OPP table to ensure proper voting of
the VDD_CX power domain. The stmmac core enables stmmaceth before the
glue driver applies the OPP vote, both at probe and on resume. The
glue driver selects the OPP before enabling its link and NOC clocks,
and releases it after disabling those clocks.

Shikra's rgmii-id configuration supplies both TX and RX delays in the
PHY. Therefore, enable phy_managed_delays to select the DLL-bypass
sequence. This descriptor supports RGMII_ID; no POR table is needed
for that bypass operation. Other RGMII modes produce the shared probe
warning and are not supported by this descriptor.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: describe the OPP sequence in detail in the commit message and clarify
the implemented RGMII_ID support to address queries raised by Sashiko.

v4: set phy_managed_delays to true for Shikra and reworded the commit
message to clarify concerns raised by Sashiko.
---
 .../net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c   | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index f3c5090a470d..73ae0797ada6 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -331,6 +331,24 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data = {
 	.setup = ethqos_scmi_setup,
 };
 
+static const char * const shikra_noc_clk_names[] = {
+	"stmmaceth",
+	"axi-noc",
+	"pcie-tile-axi-noc",
+	NULL,
+};
+
+static const struct ethqos_emac_driver_data shikra_data = {
+	.dma_addr_width = 36,
+	.has_emac_ge_3 = true,
+	.noc_clk_names = shikra_noc_clk_names,
+	.num_noc_clks = ARRAY_SIZE(shikra_noc_clk_names) - 1,
+	.rgmii_config_loopback_en = false,
+	.phy_managed_delays = true,
+	.dwmac4_addrs = &ethqos_dwmac4_addrs,
+	.setup = ethqos_hlos_setup,
+};
+
 static int ethqos_dll_configure(struct qcom_ethqos *ethqos)
 {
 	struct device *dev = &ethqos->pdev->dev;
@@ -1102,6 +1120,7 @@ static const struct of_device_id qcom_ethqos_match[] = {
 	{ .compatible = "qcom,sa8255p-ethqos", .data = &emac_v4_0_0_scmi_data},
 	{ .compatible = "qcom,sa8775p-ethqos", .data = &emac_v4_0_0_data},
 	{ .compatible = "qcom,sc8280xp-ethqos", .data = &emac_v3_0_0_data},
+	{ .compatible = "qcom,shikra-ethqos", .data = &shikra_data},
 	{ .compatible = "qcom,sm8150-ethqos", .data = &emac_v2_1_0_data},
 	{ }
 };

-- 
2.34.1

