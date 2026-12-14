Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260082;
	b=jtoPV+EjRdMBlRnXt4d+g9IvjfaivdwTH7Q3SGcPsoqcb+lLnStUBGONtsfWrSwx/cdX
	 iOb/9rQW7pcWLGsQECW1PlwVQ+z/pCkJtGlptJwGJjd35wG28C5xLdkPuvXuElSAW0xPI
	 BmuH00P4WcMTV8W3oIaRswMhFE2ohfiTZh2DmSy0zT/UPGo1oyVxqpgc27xbI409mZjlh
	 HwT8Y5HoE4AiLEYAZS8k3Q3LOYNUUvlZ8fnMQrdy3MIMlbhg23ZgEoarHyOtT9IF2y4If
	 1luRIFnDa65AA/bnPAvWU5h3gW9nj3e4uF713g3zSbIYDWnHIbM1kvfeAv6mneG/MUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260082;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d2PrnLrnRhP3mTGhU3wpkStIGmQ8rQ+oRWpLy9EY0bE=;
	b=Spz6gGeuhRDcG2waT4kibRL8J85uKnArxBGil8/bt2VYeFa1vBLHuwpH3jZVeXOYlGbk
	 rBIFakQxtPSGTBOXP5FD91r3qCCK1t/kPAPTVrl57+SvIs4s6qfcDTl803C1e3vBF4Csl
	 fol1M9rHrG4dRNfy1Xwy6eXgfAZVuz+NnL5Tj9bXNtl6sCWfpS1qiOWv/EyRrQrieKOWu
	 PUd5UTq3tvR7wIsSz15dHSvH2RpoE9tVPF9AIGzK4H0tUCoIg4wo/Az0p0Zalb5EjxIRP
	 vXXxnJL1xWkCp4uzKp1GdPi3fUDHiHIy46+7eo/n05hVrMhh/XXSnBoyLklb5P7MK1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gZgalRBj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GUCiju3U;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0206606A682
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0206606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gZgalRBj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GUCiju3U
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk3gW963780
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:54:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d2PrnLrnRhP3mTGhU3wpkStIGmQ8rQ+oRWpLy9EY0bE=; b=gZgalRBjIfjMRzCb
	2mf24R3F72rt48xYj1Ki7gdYvZaRzFG8tNqej3E0zVS9QHGEU7w9EbfM3roogWNd
	BvWtCfwh9DzUsDvikmNO+GbJ7y1e0opIMEr/9xNiC/ciYZWJmWJC4Cl1iV+K1RAf
	4KGFh23XAl6LA+Cv2Mnb9IoipLcYU7SusGuSXUTTgBfdEbsrhu7Xfn8v9BWFpndG
	RoWzlkqzclSzzBpe57ptBwVHfeYXS/uS0RFTC50aap0LpulG+S7x0YKbTpTXcYwJ
	YmDnKfZP7tt1XOiYOY8H3OmHXI6qrySgHHXgrYI7zmMwMPZ+zuwrijpONRmY3IZg
	wVy22w==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjqcn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:54:40 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so2182074a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:54:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260080; x=1797864880; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d2PrnLrnRhP3mTGhU3wpkStIGmQ8rQ+oRWpLy9EY0bE=;
        b=GUCiju3U8jQuJkYD52ykm9aAEzfOXV9ACjVbUK7Gfs7uUHlPQKrJ6B8zii1kVBNwpy
         Y2eccfRZqukpIdwkgR65iRDO7bW5rLXzmRpyuMeFfWDDM4T845cNKgZGAkqCB3it2Gvn
         o0zuZeuQ/ou37MppO8eGUQKF35w0N0Tz+ogIkek08ftH7OD1na7/UYoeRXGff3QbyBK5
         IKXDlgwrG+v8gCv1ZcfY3MJ5jGUtDedSu6BODo3/aOjc0+hCWjZGihOGwZSz29+ub0at
         GBO+sAa9jVhHq7XlgJ2DL28TP1Mn62o6cjDPU4BquogoQaL4t+yj0Td7lde09RtVnkov
         9XEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260080; x=1797864880;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d2PrnLrnRhP3mTGhU3wpkStIGmQ8rQ+oRWpLy9EY0bE=;
        b=VBoddxdrAS3KRrZMY7iWNjswGNGf3Khe+Cy3W1JDg2Gy+/ioaADTVRD+5mPzXj9iA3
         kbMHqUCWbBGrZFyJ7854i8m2T1GHfLQCUKdtlMxD/0q9hCQpWO9cyhDvXEZzGeWK68OB
         dI5r7kl1cBMvLwJGWH6h7+09aRLxQWB241RR0SmAeYZaY8dya8Foq1zTJQObZ/N8LR0j
         EU5gyngEoYD5xXV1nd5fZ4gR7iWysTY6rXZMdoXA4Cgo45ONBKWf2J8PsyjqYdZUq/Mr
         AU+YHNKG25Ap7PVzk/HTmSNTzNX8Eklbf49+8BnnG20UW3gIK+8MfIeLm8lm0AxhfLwG
         NoZQ==
X-Forwarded-Encrypted: i=1; AL+hErHNNVd2ZMhS6XzdmhUvLt0toUkOk7dyAJuaG/HNmAeuVdZOe8W8ZktcszExmwbEgTwcgIisAir3zBG4OQ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8kke1mjBb+oH+UJUz+AOsGR+llxs5ZjXRXbILJwHinb5aLa/v
	jdTqpPNNUEg6P+wk/hR3fUT59p7fVd22JNwdLGTXLV+z3p2glRN2XaDx/en7sfubQsj4FPDD4dk
	GsPhCTomaXFb/3uHH6XoKJyw/bm/ywqQXRSaNBLgjJqBoTKaKaOZ+8V4YGhNuFj7EUOU=
X-Gm-Gg: AZFdTZcSLwxJ+4n1qVVym236r3wspGYmBc0nGvAHyeCc0N/K75qoVy9imJDc61xfq2z
	q6qTjpbGF585fz8CQ2R1HiwpuSK2x5btfXMI1ukz1/ZIPRVx1jx45NdjM33NT/xXtS35KiOj0mz
	387efdHue3JuBaMDETCks1TK53PqAiqA6lguzhRP4FjxH2KRxlxi1Fxnct5CIfv35pdEa2DLOCE
	lNEpVi+jL6dLRTPbopzr/7jH/l1h3YElf5EclhlQmYVtpLp1UejF8lIM7g53KVpR5BEPR18PWw8
	HLSj6nuZ8HdE4DUd14s2kHTp1FscuylbxtCI2BJzGiM7EVhaTCgNDxwOogAo9PTZH1t2P8MrxnC
	+6n++mYIFsvJKrWcTNvSVUSHqX/ZMm0hIaNQQb0NhTxuBNzsW/mHriCbHFhnMVsXoiBjSp907DY
	7TXrQ=
X-Received: by 2002:a17:90b:5788:b0:3b4:97f:8fc7 with SMTP id 98e67ed59e1d1-3b8ea010227mr5287627a91.12.1797260079496;
        Mon, 14 Dec 2026 06:54:39 -0800 (PST)
X-Received: by 2002:a17:90b:5788:b0:3b4:97f:8fc7 with SMTP id 98e67ed59e1d1-3b8ea010227mr5287593a91.12.1797260078910;
        Mon, 14 Dec 2026 06:54:38 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.54.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:54:38 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:16 +0530
Subject: [PATCH net-next v5 09/10] net: stmmac: qcom-ethqos: add Shikra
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
Message-Id: <20261214-shikra_ethernet-v5-9-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
In-Reply-To: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=2927;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=+j6tfZ7EAHoRCVu41rJua9cKtiL7rQjTy3QLwBuFbdU=;
 b=QjoKw2EDYU5uHehzjDflJsiMfFTx5l4hQK8EPFP4TloNwEnFDh9yB0ppk8GJsmbIAh2FWzP4Z
 c3Oq1LBMlK1CckHZ17j0G8XyGUD8k09ljBKEXZFD2HS+Hmuj1New2n9
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX2d/BDp71WMea
 1/dQc48sUFXFPur8jEFTtqWKAH7LOsRhwv3oF9l4+Tgiau06kXX4jq4iuTQZzrygun11tKj0iUC
 sMWLER7CiIvMzDHc0xgfM49SWE/RGDQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX5QFmALB7feJS
 ZIA5xYjREhxJXxnJcnJj/wI3sLaBfAXfJlRR9RUCee+rehX52QXEoABDHz+K6gAOUPtioMW4QUw
 iu5WBfWEl5eKEG9MofiT3LV07Dvqg7+sVdxzu0COwWvwbQz0mxLQYpFMTZBh+wH5X1yqKPxgVkF
 hJRGWMU3Pw3cSI0djiYJOCh5hR9AT13GPDOC+ULOteEZKbfxQ016iPBIhmqdVvZ8eT6OeqHtyyM
 8xnIWRoskodeSIxw82ehetiYiUAGHRbZ/NQe03Ez84b2Vi3Fu0YHkNQwAXpJoSLt4sUeNo8ojgx
 rR4jOIfksWQzp2tUFH2fXy9j7hf0RFg08QbDuiZPQ8gy4o0Zzi3DGtftFchgGhHINwr51CglDxv
 DmJKaY8DwNEsbwZbz8H99f3xdxMKxzwuTohr2aAtD6XzEHIZpOp8iXgwILPnWJ+EwtoLfvLXHTa
 om3g43lLcwUI8ecuD3w==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b200330 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=vJG1We8OY9V4yim2nlIA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: GplcqdVTD4YCRxrqc_4b1OxLQAR68HpI
X-Proofpoint-GUID: GplcqdVTD4YCRxrqc_4b1OxLQAR68HpI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140059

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
index 1da727fb8c59..0201ba2e3158 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -333,6 +333,24 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data = {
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
@@ -1109,6 +1127,7 @@ static const struct of_device_id qcom_ethqos_match[] = {
 	{ .compatible = "qcom,sa8255p-ethqos", .data = &emac_v4_0_0_scmi_data},
 	{ .compatible = "qcom,sa8775p-ethqos", .data = &emac_v4_0_0_data},
 	{ .compatible = "qcom,sc8280xp-ethqos", .data = &emac_v3_0_0_data},
+	{ .compatible = "qcom,shikra-ethqos", .data = &shikra_data},
 	{ .compatible = "qcom,sm8150-ethqos", .data = &emac_v2_1_0_data},
 	{ }
 };

-- 
2.34.1

