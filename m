Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260049;
	b=vcUWkSSaMdqcl6YbIlWYOYLTQTL2tDHwi6+pa7FTv6d2syT5CXCRVKOr1c33DrfnmCmD
	 8EBFq7EuizdSHweUEWhhK2fDWwDBNHcqDMsSPP8Pj/j2lrbpRVnE/V2VEaBVyIzRqAuWM
	 ERSH9GHBfNiprf/q/iyjogbc1ySspVyzv/HTO3pPmBh63yLJw5dqfboRY8yECFBy+vkyq
	 hbpXYJtgPiGqs12aC2fa5oUkavJ+taYCchaJsSKDL0Q8mmPebEV2uZf+H+6LpTpCe39ST
	 AX2QDm6PV7HTzkOqTfnnRS97t0OafOmLFwA/AkupBBq/wv1vZ0J4+5tXCTyQnu3ojxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260049;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EkO/kKZasOVAbZVI39IletYQD3/9UJxiOwvs7HIylwk=;
	b=zljv2HLYsn/2JXRKgZ16pNV+lti+E6KLrtjX8uMfZruGBVOLBrBnHLX9ocG1a+CXE4/z
	 sZe8a8ZtYhcETMs4ZSEY3aI24dscoqA0UOVVQ8fUTktqyvSAMwPtJ98sJXblvL/rm3+zz
	 OvMMJATMFgFEMhvfeSC5FpP7CWoIdTyaL5KToJQ67sjNtW42ZohGGOFlKFTX0vpMS3/bs
	 YMUqbTCikeHnpSGghfpsqFFCVOh8rS5yicPAOCCTpPHn+ooDd5l510LUllVjfvqHVfY9m
	 HqPrcPykV5cda1kyd7rGQs6VKZWeR+2eYCY1mUFELpX2gKqe8IUbyW5z+Q9n9/aYPSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SziHvl92;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BQ+nUNcF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9238A606A689
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9238A606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SziHvl92;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BQ+nUNcF
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk3Za2297937
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:54:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EkO/kKZasOVAbZVI39IletYQD3/9UJxiOwvs7HIylwk=; b=SziHvl929jhptyVd
	BANLN2xtr5gsKqNBhXkXpv/bHIq5KCDFx7/p5oy96CMWnQyP6CUdI5HVCcQ0IX1p
	vN3pktE3M/oEjYFh3Xp+CSxQ2EtSrH88HZ/7PQF9idpzUMe7PTr/LkdV+GJ3SAj5
	6Jg2eSd9XFLdM31kO7BwGC0XVLmNmBIzm4g16TZAr+gO6Vz7HBGSPy1vM4x9yylo
	fzkC/LqfLn5J3uwkrW756p3iyohqS6HL3FXO3pkfCqUlTdXPys0KKZtJq3J+Ep9K
	fKd5mhj9EeWWplxfIbNwgPxXp6FGoc6uKCATYwdNiESPs/H51R1IzwLWUs0c4ZiR
	ElyMfg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu97hs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:54:07 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b930598cf0so6548000b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260046; x=1797864846; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EkO/kKZasOVAbZVI39IletYQD3/9UJxiOwvs7HIylwk=;
        b=BQ+nUNcF8oKrcOTv+ONHj6LvQRTJyIZLd8t5Oz3wuhxoqgJzxujREmTtjJKogaA3fh
         DQLIZP2yla4Ds92d4ZZ8XwUBz8fgEpTPYy5lukr8ObTI305u+0lNMGvjQNRv68MTt8LF
         uE2J6qgxx54CHfF4San6fhaGhunZ4TLdAQtt/eUYnlXYM6No7FCE0NTMtw3ZXcNEbZGx
         TR/8XESVV1cpRo0/W/0E9OMd62QjBhmNRnouKiSeAtdBBNXgJVRAkI2BYUfVCy2yl/21
         cW067s1DHGVFdH9yzJRode+ztfBUx6BOtOqQLclv2ijjvKKVZomuHSShHXAz48ECqp4a
         Rq8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260046; x=1797864846;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EkO/kKZasOVAbZVI39IletYQD3/9UJxiOwvs7HIylwk=;
        b=UqX6hxTBl0bqQOa4v0BZgwd8niOmB9wzgnN+5+96N6Y4cKvxb8dmi6QVGFIyT78ei6
         uoqWcBoXW3NwWxBh7rQ6XJCOmCzF5xpKTiJaN0+n16RC8z37usqX3J7zKrrL7wKOUihy
         PxV15VkWTw0WAL2TNP+1vvXwIf6e9pj4UcYQi4H/X22TgPqNy5KQCh+e/BPzbMm7zc7i
         vE05CV53VQqWTmNcjlFw4C/egc/Hjm4oj4wMCNnB8rT0uq8v+/7WoiqM7kQo7NIH2WUJ
         nTQZ/HNzKAoLrg5E2VdmSvUO+yKntFTEQHBB1sdnlggLuKqYLUMzYwAG/lxeX1dX09AN
         sNaA==
X-Forwarded-Encrypted: i=1; AL+hErF8pKnGonkyirv4MI6pb12t6Uy9Z9IyQpGfP+plMzTblsi41W3mqMVyxnoQdv6CedQjoZnsPLoln+mCaL0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEveG0jiph+ZMjp5K2pW2EDOtgnO8qTz5CXBgec4x46HvVcgw1u
	6TTqCEttr18nOKJflHffM0VrQj7xpfWYYN1I91GDs9LPNm8DkHstRpQKo6WTxTqeTysSCKJKsJB
	IepcHDJL+Pd48LZLoGfM6+Ju73ZCoupHRPc01lktAl4Y+RxhJ79RKw3/DhJoVOpGTOvs=
X-Gm-Gg: AZFdTZf/oYUpAYELBUHwAPVocZA+/6I1FmGTfxIWDEPxeYCHL7BxM3FMb6WjyjOw2nv
	r7s3coCVLnbXLqReiHhlm7gcqA2C73vlOHTDV6e39d1ZqEEoyOclIO1oz1+RprWmLs55N9vWqIh
	1O9hDOzavagNtOQ1uE8kSg4by/uK7PPL/HHYXTXYGsVCiSriMwcv6hof+RDfaaLJ1X6cSjP+L7d
	j5h0b71MwJms7Gs562skmLG7+Ej2BndIZecLm8f9r/LBzSGyo8f48+pJ38Q+F8OkD6ujMw1WsqS
	mXJRT+jmshmmPiCrLt+0ci/9q0+hjU8jU6PPvppzGBY+DQ+9a29eyiCl9TJqbloNUUiZY+3BUxo
	s/L2X4XFrj8NqjEHuKTy4ZVndzzA1JiWEqyxVzB6BT6PGZ2+UHgdm3G+12xhR+8YiXsPEdPf7yk
	/vCQs=
X-Received: by 2002:a17:90b:51cf:b0:3b4:f92:ade7 with SMTP id 98e67ed59e1d1-3b8ea027c4dmr5118101a91.52.1797260046222;
        Mon, 14 Dec 2026 06:54:06 -0800 (PST)
X-Received: by 2002:a17:90b:51cf:b0:3b4:f92:ade7 with SMTP id 98e67ed59e1d1-3b8ea027c4dmr5118042a91.52.1797260045608;
        Mon, 14 Dec 2026 06:54:05 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.53.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:54:05 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:12 +0530
Subject: [PATCH net-next v5 05/10] net: stmmac: qcom-ethqos: add DLL-bypass
 for PHY-managed RGMII delays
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
Message-Id: <20261214-shikra_ethernet-v5-5-ea0221089a80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=6167;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=M+h8o4yMHPwzOgXm2MLysBZvHeq+CUeqTnzgJduTtzQ=;
 b=XjfDUzqt6a77WYQE6wYz/jPn1XZFySkI62WB713eaxH6ZVZamG/BGhHEpd+TTt7Ibds800Juw
 XjeddSv51k9B0UmhJx/3Duby5OeK6mF+SNEAemiOc+ZpETpCplmEZMA
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXwTTCIUYkVQa7
 /LChsbsaFue4sYqPwvvjZ5DKox9sYYcGULGDJ7Enw4tFhQh463BD86cgibMJAaj5k+LxSl+AX5R
 Z4kIvTpNru7pDcHRukBJfXp39Mns59s/3Tduf0KAm9rpNNudxDbsHsVO6qizRzlv6iKBe69xa4d
 DMDhw5fuCWfvlnD0VMFeqTyJx4JDIIWaPsTQrBbd4Yby6OH2P/ajPYv1oRq9kyCTDkcw2QC3LIV
 NOJU1Qne1nLLtatMADAamYiazx3MVLWWTf3ONZlal8W8afZ377KK/V6id26r0941vpwWVNp6cTr
 B3QhxSSWZ6Gav15HU/zQqdGmpZBg5FkScwSp0kmtT3/N941Y+Mpd1dTgBAtV5J5lSrFdaPFni/a
 Jj6NQLmf3QWWA9bHQ0u0/XuA1zTXyHppNJ88GvQHVdwkZ6mH8tLVXWRz5Tv859mES7jcwRWqzc8
 zFzluPEYWVYy/uFUU6A==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b20030f cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=mTjhol29f0GPCsxqinEA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: tV7YaVz0kwfgDTPxbvVqeWmkwait3vS0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX5+pFdeNNDOSy
 58GzPqiNrMHip+ry9NPrwuT2zpnPxEoxrsc9XCCBaQLgAdZ6iiIWBvGhSQCmDjLwlu9+lupaFc3
 /h15E4yn/2NVgPpJyMYCAzpaTl8hvco=
X-Proofpoint-GUID: tV7YaVz0kwfgDTPxbvVqeWmkwait3vS0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059

When "rgmii-id" is selected the PHY supplies both TX and RX delays, so
the MAC must not add its own. The driver currently falls through to the
generic DLL initialisation path which programs it to add a delay.

Power down the DLL and set DDR bypass mode for RGMII_ID, then program
the IO_MACRO via a new ethqos_rgmii_id_macro_init() helper. Also fix
ethqos_set_clk_tx_rate() to not double the clock rate in bypass mode at
100M/10M.

This new programming and the reduced 100M/10M clock rates are guarded
by phy_managed_delays in the platform descriptors. Platforms without
the flag retain the existing 250/50/5 MHz clock requests.

The retained DLL and DDR delay fields are outside the active timing
path while the DLL is powered down and DDR bypass is selected. The
bypass sequence does not rely on these fields being reset.

Only RGMII_ID is supported by this PHY-managed-delay configuration.
Warn once during probe if a flagged platform uses another RGMII mode.
No change intended on platforms without the flag.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: guard the reduced clock rates with phy_managed_delays, add a probe
warning for other RGMII modes on flagged platforms and clarify the
bypass fields. All these changes are to answer concerns raised in v4's
AI review.

v4: protect this programming sequence by a boolean flag and reword the
commit message.
---
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 79 +++++++++++++++++++++-
 1 file changed, 78 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index f2428f0467bb..d14bfbcabbdf 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -68,6 +68,9 @@
 /* SDC4_STATUS bits */
 #define SDC4_STATUS_DLL_LOCK			BIT(7)
 
+/* SDCC_USR_CTL bits */
+#define SDCC_USR_CTL_DDR_BYPASS			BIT(30)
+
 /* RGMII_IO_MACRO_CONFIG2 fields */
 #define RGMII_CONFIG2_RSVD_CONFIG15		GENMASK(31, 17)
 #define RGMII_CONFIG2_RGMII_CLK_SEL_CFG		BIT(16)
@@ -93,6 +96,7 @@ struct ethqos_emac_driver_data {
 	const struct ethqos_emac_por *rgmii_por;
 	unsigned int num_rgmii_por;
 	bool rgmii_config_loopback_en;
+	bool phy_managed_delays;
 	bool has_emac_ge_3;
 	u8 dma_addr_width;
 	const char *link_clk_name;
@@ -189,7 +193,16 @@ static int ethqos_set_clk_tx_rate(void *bsp_priv, struct clk *clk_tx_i,
 	if (rate < 0)
 		return rate;
 
-	return clk_set_rate(ethqos->link_clk, rate * 2);
+	/* Clock Rate Requirements:
+	 * MAC added delay: 250/50/5 MHz for 1G/100M/10M
+	 * No MAC delay (DLL bypass): 250/25/2.5 MHz for 1G/100M/10M
+	 */
+	if (!ethqos->data->phy_managed_delays ||
+	    ethqos->phy_mode != PHY_INTERFACE_MODE_RGMII_ID ||
+	    speed == SPEED_1000)
+		rate *= 2;
+
+	return clk_set_rate(ethqos->link_clk, rate);
 }
 
 static void
@@ -515,6 +528,58 @@ static void ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
 		      RGMII_IO_MACRO_CONFIG);
 }
 
+static void ethqos_rgmii_id_macro_init(struct qcom_ethqos *ethqos, int speed)
+{
+	rgmii_clrmask(ethqos, RGMII_CONFIG2_TX_TO_RX_LOOPBACK_EN,
+		      RGMII_IO_MACRO_CONFIG2);
+
+	if (speed == SPEED_1000)
+		rgmii_setmask(ethqos, RGMII_CONFIG_DDR_MODE, RGMII_IO_MACRO_CONFIG);
+	else
+		rgmii_clrmask(ethqos, RGMII_CONFIG_DDR_MODE, RGMII_IO_MACRO_CONFIG);
+	rgmii_setmask(ethqos, RGMII_CONFIG_BYPASS_TX_ID_EN, RGMII_IO_MACRO_CONFIG);
+	rgmii_clrmask(ethqos, RGMII_CONFIG_POS_NEG_DATA_SEL, RGMII_IO_MACRO_CONFIG);
+	rgmii_clrmask(ethqos, RGMII_CONFIG_PROG_SWAP, RGMII_IO_MACRO_CONFIG);
+
+	if (ethqos->data->has_emac_ge_3)
+		rgmii_clrmask(ethqos, RGMII_CONFIG2_DATA_DIVIDE_CLK_SEL,
+			      RGMII_IO_MACRO_CONFIG2);
+	else
+		rgmii_setmask(ethqos, RGMII_CONFIG2_DATA_DIVIDE_CLK_SEL,
+			      RGMII_IO_MACRO_CONFIG2);
+
+	rgmii_clrmask(ethqos, RGMII_CONFIG2_TX_CLK_PHASE_SHIFT_EN,
+		      RGMII_IO_MACRO_CONFIG2);
+
+	if (speed == SPEED_1000)
+		rgmii_clrmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15, RGMII_IO_MACRO_CONFIG2);
+	else
+		rgmii_setmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15, RGMII_IO_MACRO_CONFIG2);
+
+	if (ethqos->data->rgmii_config_loopback_en)
+		rgmii_setmask(ethqos, RGMII_CONFIG_LOOPBACK_EN, RGMII_IO_MACRO_CONFIG);
+	else
+		rgmii_clrmask(ethqos, RGMII_CONFIG_LOOPBACK_EN, RGMII_IO_MACRO_CONFIG);
+
+	rgmii_setmask(ethqos, RGMII_CONFIG2_RX_PROG_SWAP, RGMII_IO_MACRO_CONFIG2);
+}
+
+static void ethqos_configure_rgmii_id(struct qcom_ethqos *ethqos, int speed)
+{
+	ethqos_set_func_clk_en(ethqos);
+
+	/* For rgmii-id mode, the PHY should add the required delays.
+	 * Therefore, power down the DLL and program it in bypass mode.
+	 * Program the IO_MACRO as per the settings recommended by the
+	 * programming guide for bypass mode. This will ensure that the
+	 * MAC core doesn't add any additional delays.
+	 */
+	rgmii_setmask(ethqos, SDCC_DLL_CONFIG_PDN, SDCC_HC_REG_DLL_CONFIG);
+	rgmii_setmask(ethqos, SDCC_USR_CTL_DDR_BYPASS, SDCC_USR_CTL);
+
+	ethqos_rgmii_id_macro_init(ethqos, speed);
+}
+
 static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
 				       phy_interface_t interface, int speed,
 				       unsigned int mode)
@@ -524,6 +589,12 @@ static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
 	unsigned int i;
 	u32 val;
 
+	if (ethqos->data->phy_managed_delays &&
+	    ethqos->phy_mode == PHY_INTERFACE_MODE_RGMII_ID) {
+		ethqos_configure_rgmii_id(ethqos, speed);
+		return;
+	}
+
 	dev = &ethqos->pdev->dev;
 
 	/* Reset to POR values and enable clk */
@@ -908,6 +979,12 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 	data = of_device_get_match_data(dev);
 	ethqos->data = data;
 
+	if (data->phy_managed_delays &&
+	    phy_interface_mode_is_rgmii(ethqos->phy_mode) &&
+	    ethqos->phy_mode != PHY_INTERFACE_MODE_RGMII_ID)
+		dev_warn(dev, "Only rgmii-id is supported with PHY-managed delays; configured %s\n",
+			 phy_modes(ethqos->phy_mode));
+
 	if (WARN_ON(!data->setup))
 		return -EINVAL;
 

-- 
2.34.1

