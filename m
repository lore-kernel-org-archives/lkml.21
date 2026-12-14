Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260089;
	b=QIk4ixjk4wZJES6RDQzNVW5/VnAq6UrQpayXno/ipl8jEC/7YlffF93R2n51xZtFifs0
	 E1j0032/E7yFkz6mBzGdiI8q8Kl/OuFok2BM8dAyVc0rXnGr/kEuaa0R3d2vv9b2zX/CK
	 nYQBrSv1Ai/byaVHHCiXLXXpJqC1nlDt6nxinYvd5tI0HmTVAxGuXV32gJUB86Jl3q32p
	 Yk6XdRReVNcUce0GckbYcCa2a7TwSeritJIjUeI4xj/zrEjs8PXcWIZsBrcrcVeG7ny5L
	 Qkmsza07reR/Vba82SRbKppcUm4hFhR/fy2UOqkNMecE4wpLQicJ8beop/RwMV3cxBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260089;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xMpcDczKYzVAmulceJx6HoqviLUuAf+mIxItaPtmGNM=;
	b=NHk/bT4eh8W5gI1qlaXmmLyaGXh5/x1LLTMaqs2qMKpzJ1J6cr3/dowIamX1gs/YglMQ
	 87HdRr/V0TvhbOubN5al6CFfTsQWanHEOzh5aAtK5lUeMYG9Q66MN/zMeSyt1uK3L7aK0
	 GN6m60OC751uCAfMHJ8oKgE1pXkx6SRsnmNrnltJCZznW4Zzy5K31RWxlqMdNaEVp8Brj
	 kyXfkQ6jpdRV6Apv9sDNhLMhH1ndhW7te1s1GdXGM8aeyQIrBFKwyGPL/k4rG0mLOpr59
	 dQjRYo2VJYdET9eeuCrJ6Gx6pjbqxnhc/Eo0RP7FKU3rrjAe0C3L/IHBJ03uuzSW1IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JRr0jioq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cl4A6HQJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D91606A68F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21D91606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JRr0jioq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cl4A6HQJ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjqsk2324215
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:54:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xMpcDczKYzVAmulceJx6HoqviLUuAf+mIxItaPtmGNM=; b=JRr0jioq6WDINneq
	s6ikYQtt4BJ59dI7KI9CxHx4cokA3O1TfCD/LNSCJHolIdzLEOFHv2dciGX6YXY/
	IjA4Mzeu/zHGQ3NTWI9h+CbhZZ+wvanUjVv6l3sCI1dqjsHwU5JfptCCzM7G0VLs
	LCuqCkVNEgBuy47jNCiSByfsnH5TNPvu0bD6jpewsMea+nHmpDcQ0HRHDl/ElJas
	70C7mBIvap3kgkz5PyTOTw8GP+liQr24kD+Af9NXONHsaT+wENQImDJkOsSmGcNE
	qi8A1uYPWCDSXQC/gNQjx7OLvsZ7es93wIJuuxU6XZyWNPcPMFL71mZxXF8JQv8o
	8O8exg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw1fy9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:54:48 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso2822325a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260088; x=1797864888; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xMpcDczKYzVAmulceJx6HoqviLUuAf+mIxItaPtmGNM=;
        b=cl4A6HQJ5SPRc9eIAw9mrP83RhVj4rULd4V/rtz+Jcd0DI8Y+7D844JOHK1aN4N0PT
         iEiLbusN3AsPSRlC/vphNLG4DOJbLVLB810hHfrJb1/uSc5/oQTRtns4tL4DSG3H9G20
         dtRkP80cmoQjWuCeMdGaDpCk5K1nhKORL334LwtfK/jupa1WnD2H4D4anhmGeiv7RLnC
         AkQBSg86qexw04bKWUBmI/KltzvOknSG5HgLZg1cJIR4wNcHLVnNWv1yTXX7KzjDgTjg
         uOvWJ5Qmg28UyPxnhhjYYfOBuyLeqScTUt3CT53qLtKEPHBq9o5Dgv0WSl3tHX9SgI1Y
         iRaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260088; x=1797864888;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xMpcDczKYzVAmulceJx6HoqviLUuAf+mIxItaPtmGNM=;
        b=VnsZNY7tKHthiaN6CniEcDZGxiZ6kdvLiwPIpXAev0L08W9z1mJaR1bPZz9bC+7rht
         kqAhguano5tyQZW6Pt6oLyjSm9GQni+Uw0Xlx0MjyqFe35mvmEnjWbaAWtBAWhd0bxhy
         4sK9JF6S4b2torMwLntqk7bSG7+cTSlAnasKAHaPNfN6lxoPCEwrBH+7hYXYEg5Tp1/b
         eVmKLoHTYs62UhHMXGXmgps5cUNtTLv/hKXC2ApkYPFm1h1D2J3YtIeD6SpjkxFZrPtC
         V3wMems1QBUqzMb/4bKBVxX39ldDKFs0JSbwIbJZ6MBMFuGVt/CbzaYwZf3RqiKdVn2c
         HGSA==
X-Forwarded-Encrypted: i=1; AL+hErF5uxW7lrq5LxjddKISKiC0/lJ1KL+mOYvTNdPO/Mc0y4JmcaPEakFWpOnzfqMszTixeI8ui8HtxIYS9YQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/+421N0Hccdg5de9pECSt7tpSjAA5WXTxP2h7iXrtLkh45mWm
	KuKqwrEeUumlxRl/BB21azYI2ssciv1PWFA9oV+Inn71YbNtuTi1hBP5eKrDyfxrHhTvKquie6J
	ZkAiG4v5DoyzhxWCsCVdHNB62ikNHJG2NR93/nFywcEebo1aQda55nHDyGuyVddka7zutnQ3lIb
	A=
X-Gm-Gg: AZFdTZcYScvAnS5JA1O7pQ1NZCgrgX4KoKdOLqwdOFac1f9IA1COPm1lKGRICJLW7vJ
	m7vy4/JICt0jIhKCpiv0zKMtHADhShiJtalR5Zq1QNETX7xHQE3m9NGDZtcH/hzzOvGRSmZs7hY
	qC028Hq6DdkBvz0vEjOuXkBmAyeUUsffd8iFJVtbWyL/WJheU9MhFnkWy0kZfKW4UxJo0YRItQT
	vZQXgBnqWFMaQ9xY6FgGKRm6sUf4pKRVxESOu24C5Lfes1ALoDpejsQO9McQcNKBKgmr9Xjv8f/
	mVPjkdzmcDgS4dYPEHZiG3QfcAMG3rbRMR5voWqmod3sN8NrRoE8dm7TuBx+G/pTXxdTT5t5kNr
	xybwcoevVym+UgpdWzCYtKQQZCOcvmaCP/l4wuB4mLL8wmnZk5DXbbiaj9FWZAmA4FihXrK7VUW
	BEgPo=
X-Received: by 2002:a17:90b:33d2:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b8e9d2c240mr4574315a91.4.1797260087511;
        Mon, 14 Dec 2026 06:54:47 -0800 (PST)
X-Received: by 2002:a17:90b:33d2:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b8e9d2c240mr4574271a91.4.1797260086968;
        Mon, 14 Dec 2026 06:54:46 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.54.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:54:46 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:17 +0530
Subject: [PATCH net-next v5 10/10] net: stmmac: qcom-ethqos: add QCS615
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
Message-Id: <20261214-shikra_ethernet-v5-10-ea0221089a80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=2581;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=AmQJ8x/iBSbu4fy4rRLJyhI7ZvUK+JhoXfTMdxM0OF0=;
 b=RziZucnilnl7mZfaiLIafu0fSJmsHyaPnQ+Zs4afIxJV7hVoE7dxhCp+VUa304wOrqN+5pVZX
 7uxEUKFyF1JDD9lSYSrJUWRiGyhi09zVs19qpV/D6KWIVr5v6gzimdw
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: Qsj7reS2BF3r3tcNahny8tekwMNp6Vrf
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b200338 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=xWMM28fyptsBQFLFCwEA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: Qsj7reS2BF3r3tcNahny8tekwMNp6Vrf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX/JqLQtm52OVq
 k1L24bELXTK9kUZ0LqgF2y9wZk5aee9DFgUafJ9xWPo4DYiJWzDRxhvKerhiBkkZ556yKNMVfFE
 78spL8bNVYlX1fhMrEGQGYMyGEusFULFmNrGSVBOawD2EiUaJqpXaZWHZZQP1Lsztr3razrjbbO
 23I33s2A4gHxG5W3OMmggsl8sa/M/dfVYVpqZaIO3fd/aEz/cd37MIQFxfYVH6ssGUePRRTYUIK
 41xL+hR2xKn8MOre6YsNTkPo6Kh+R4U08St/PaYxSLzEtM2vimpACD3vy0YZtAjpt1qUyiq7ES2
 E+qYEuGdbvkhSq+eDbql86cODohJ/tmoRm08jOxFhbeh7tANnB4iiidK5s80mq6Ro8pVPQwSehk
 CEPXGTeCpO3sAz5spZQH5sDDtR1XFzFka8T9DPir6IZtSQg9RQ79u4iMbMxi3/ANhH9XMGejOAM
 8g5j2B6abAjiNt/acxA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX5+mRQqOyZiHV
 CiQO50voqHp+y3cZjNU6a7X+RfYueICps9pz+bpwPWUD2u6bjfL9VjSHM237+iDqmvgkQ5KZQTx
 XH3HRfMfjazFkPGJijpcjpRzJrPg1aA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059

QCS615 (Talos) uses an ETHQOS controller which is extremely similar to
the QCS404 version, but unlike QCS404 its RGMII clock source supports
the 25 MHz and 2.5 MHz rates used at 100M and 10M with PHY-managed
delays.

Add a dedicated qcom,qcs615-ethqos match and descriptor and enable
phy_managed_delays so rgmii-id uses the DLL-bypass configuration. The
descriptor supports RGMII_ID and does not use the QCS404 POR table.
Other RGMII modes produce the shared probe warning; their initialisation
is not implemented by this descriptor.

The bypass sequence has been tested on three QCS615 board designs,
two with a Micrel KSZ9031 PHY and one with a TI DP83867 PHY. The
existing compatible binding and qcom,qcs404-ethqos fallback remain
unchanged.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: clarify the dedicated descriptor's RGMII_ID support and POR
omission. Other RGMII modes are covered by the shared probe warning.

v4: this is a new commit which ensures that the phy managed delays only
affect actually tested hardware (Shikra and QCS615).
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index 0201ba2e3158..d6dd0d510f09 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -251,6 +251,13 @@ static const struct ethqos_emac_driver_data emac_v2_3_0_data = {
 	.setup = ethqos_hlos_setup,
 };
 
+static const struct ethqos_emac_driver_data qcs615_data = {
+	.rgmii_config_loopback_en = true,
+	.phy_managed_delays = true,
+	.has_emac_ge_3 = false,
+	.setup = ethqos_hlos_setup,
+};
+
 static const struct ethqos_emac_por emac_v2_1_0_por[] = {
 	{ .offset = RGMII_IO_MACRO_CONFIG,	.value = 0x40C01343 },
 	{ .offset = SDCC_HC_REG_DLL_CONFIG,	.value = 0x2004642C },
@@ -1124,6 +1131,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 
 static const struct of_device_id qcom_ethqos_match[] = {
 	{ .compatible = "qcom,qcs404-ethqos", .data = &emac_v2_3_0_data},
+	{ .compatible = "qcom,qcs615-ethqos", .data = &qcs615_data},
 	{ .compatible = "qcom,sa8255p-ethqos", .data = &emac_v4_0_0_scmi_data},
 	{ .compatible = "qcom,sa8775p-ethqos", .data = &emac_v4_0_0_data},
 	{ .compatible = "qcom,sc8280xp-ethqos", .data = &emac_v3_0_0_data},

-- 
2.34.1

