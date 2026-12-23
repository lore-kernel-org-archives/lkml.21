Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018699;
	b=TvN4fmFWufyrcSiBczbAXOPvTztU3fuSi/dfg5abTtii3iPN3nfWlYMKYwmXpOtFRAKB
	 OGicCR+d1HCTckVewyn6iSL+K9Tm1Tz4PZtiLOr1W9SCYs9cW6lEyGfrBzXSEVIJL/SM8
	 fstlC8f+oGGoeonZqcJRdNReKmuK5yUVRoRu20s5o+wxLPOqLnMJaIvCN9WZQ6/nnsCa1
	 qBMx2vGW0Th7puQ4bzAA8oZBGdJ4PFM8U6oHwwGRpmhvSaOhEHhWHh12GbAdefKsUVYnA
	 JZsla0N7J+K3U18K8v5n60F4mwB2TdMEIbVSfEmWFVotEwvAadn8CvHKC6vN0LRbQ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018699;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pBMuMKqwIrZoDUiEMejyK96y91C8nHAdxH5MUFR20mc=;
	b=kKVIwKMx3vJhg9scoR9p0p9xeNToNJUSRqRPfUPbCnkb6BfohL5yqM9mTnKCFIIWu/dm
	 uQAnBw+bAMLnLYYJOw9OoQ9sqE7K8O1CMVYFSe1ZQvW0bfVhc/29mTbbI0z2uLgsDktlV
	 pZIECXSm1Z9ADY4xaJ+3ZbFux2nAhbKBc0FrsnyO4T+kEXfExS0ZdKiBNBbnEb1i4P0Yy
	 K3FrwyaQmPA61lZFk42P6wmCXYExKVe2vapQb2tJgIdsJoybkdV8cPr1D2VH0/IInW3bg
	 k7+9FdmF6mbK9SiQv3W6TgV7XasPVROmbp9RqxHEq4U5wktaJ7JNNW3QzjMjTyQfx9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QVx2gkLc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NgPfMh18;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA0A606A338
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AA0A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QVx2gkLc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NgPfMh18
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pQRu1864520
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:38:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=pBMuMKqwIrZ
	oDUiEMejyK96y91C8nHAdxH5MUFR20mc=; b=QVx2gkLcHYJaVvSv+TbN5FuB5A/
	g3InVQTW/67XHwJqrjOBiMwZAxWCP76DXptZcrbVzw48A6b6yEkjlBmes7WqpXFm
	BIKL8BtUvKQM7HxZKrW0KZjRdgt1SsoA1W1WUdHAKrC9Bvafv3wkgDHitDS8XTaE
	OhxsWEQfScxckPO+71NsTNY4RzWWN6vP9aq9lTScDas8BXXtCt1YdtFJpwg88He5
	x5caZFvFV2VYhwvP1fq3tgOPAA4bze18ziFXqROGRZfAc1KSbstdF0nnQ7Sa9MVr
	Zy3HajA3wqIXIitIKqMdIftcqrGLCK6qrApXxYJW8HlKYIOz5AnuQtlsojA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bgacv6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:38:16 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-383ec96a7deso3111391eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 01:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798018696; x=1798623496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pBMuMKqwIrZoDUiEMejyK96y91C8nHAdxH5MUFR20mc=;
        b=NgPfMh18IN1ihTd3nw0CpyYXEXnpMK6iHE5sCqjjrbVZ4Gelnf9jdpbXRSWEESumIA
         xkZHYII/l2XFCIACrsqKdNZnDDRuEf70XujJj3fSWJ3PctFU95sKD/LWPHS/Fekvnmg4
         EXPb7ZtfABez6CH5LvfOF344ZqenlEg/RgzeLCoMYrp6Cnl+T+JwqzLyEiUuIt0jhsDm
         QsX1ZbvKeVzBSwsLxrwydMrMfeS4+o7E8F01T2MQkrk4k3UgxIylmxqX56KyivuWBEIm
         bHG08AIFENjg8p5LnH3RXdDn06S7PewC9+Xk9ifro84A8lYO+Aigd/e1z5lhFCDbc/E7
         zFWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018696; x=1798623496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pBMuMKqwIrZoDUiEMejyK96y91C8nHAdxH5MUFR20mc=;
        b=mMXKuRr2/5txAp+HqkNJegZwzSYk4QbajxJ9oTDq4lqbN0p5wathVmEkyDGphO/RsA
         a9zrpKdK3xB5bApXwDL6skrJx/B5Z7xFv9LQdoevVQw9TrZc+1iQBSmdv/WQQObDcMAg
         Va2ViYoNkdq+39pq0+ePoYtyMQpjgUqksXe/7F6q6UV2TkBX1buUuHcvMID//spHLqsW
         vbiHriPRJPs841M1RHXklDhxBPKT0sh7Mlg4BP7XJG0valMzDCa7b9UglKC6TnrjaO6B
         Y0YDSrzLaQrsqvgVhx5oBfD3WIw/eWV19K4bNlreeiEHoi1BQAhyhnLH6GhsdzcPMtN/
         2xBQ==
X-Forwarded-Encrypted: i=1; AL+hErHZpxx8nxMKKjwYuAxCu1175hwhRm9bvzJic5O0i64R7Q4P+eEDDckfR293Nr9TdOXWgPJKVUYHq2rnyZI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHM22eWUF66zFBEz2/nrlCkpf17LBEgIUxi/tfsvJexj0W4/KQP
	6qMvEI06QiYBWpf02HRgcAv2a9idq4jl10Zd+71iP0DnjusuY3RTBGij3XfRUTLw+U9CKQk4Aby
	VjZcUGKe81G5f6fIJN4F5+aPZARUWTREOkJkwQ1HBiHy2XCXMqXR0S8avqwzFYNLeEi8=
X-Gm-Gg: AZFdTZeioN0ePb3/2FtAF5rmBSTyejcu9VH1BiJhf09E1T9UZ7tAbZW1a8khGFlrSNC
	8/iKG8Mbbp7TpoIDS1F8BIfg7+SGkHjKxfLqzvJYQWhfTc8x0x77evf6gVbCw+sTZs/8ao3cUFn
	mb8bYCSE0j5pOgivfv0rsa8oKZSu5wwKYZq9LMvTyQd8OvrRL5sWw4eUkejS2xOF5NWG/tbS6xe
	PqictFiJED3mx9vDWZmZja1L8PZnhP0uBXURpLM5bAAqyrkrd6RAQedwxgzNLLX84AjarUxYD5L
	leNr8BKKsKrFuxYnEXtLb5hEqJE4uXvWfdKOR5sFi/Qlxq8NDIWDsbYhSxEGGxM5UJL5i3btDZi
	0A+QzAMLmyCJLGB1R6+OoHdV1ASkodW7OTzGsi4EPPAGyZlZ55b2DJCWiBQQHDVORTfEnOijnzC
	gpBcbunMp4jwthajwKP++ypzrdE8YyGzeTqwLGsatVbec=
X-Received: by 2002:a05:7300:fe0b:b0:38a:a795:b881 with SMTP id 5a478bee46e88-38b278b2660mr6333148eec.14.1798018695708;
        Wed, 23 Dec 2026 01:38:15 -0800 (PST)
X-Received: by 2002:a05:7300:fe0b:b0:38a:a795:b881 with SMTP id 5a478bee46e88-38b278b2660mr6333114eec.14.1798018695067;
        Wed, 23 Dec 2026 01:38:15 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm2902617eec.8.2026.12.23.01.38.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:38:14 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v2 1/3] arm64: dts: qcom: nord: Add Ethernet support
Date: Wed, 23 Dec 2026 17:37:40 +0800
Message-ID: <20261223093742.1029267-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223093742.1029267-1-shengchao.guo@oss.qualcomm.com>
References: <20261223093742.1029267-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: S7hC8BWwQS_HvqplK69htPZ6g_NWnJqF
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2b9688 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=bJs3Ilj82-A7u6fHOY4A:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: S7hC8BWwQS_HvqplK69htPZ6g_NWnJqF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX3pBoXsAw56CY
 V5RHFrwfNFu2L9yFftkx27ZYIDIxdYZ4274oq328PlE74HDf8BLKIZkwsYk3ORJzICUf7mB3n6R
 Tau1m/aNYGSPrUPXWvFy7/je3Zk10uQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX/eHb4wax9bN8
 3YrT2uHN4ZMMVDlAkx2TJBtIa75DoQzcUz9uokEQKcUy56tqwkwXFTsCFS9mrL4MvYb5yrJ3PTk
 J7stSAMX44L8fWUGkeA+P9cMNoMdrDx0jhudXpeFKP62IYiJ938Snax7Kz+UAMABHkaMzOOiaLN
 JZJkF4CsYA9B8j8U49+L0VTD4ZXY4iy32dvXoC4Cv8bQeTgg+fwHjRBGx49n4KAdRiPF+USHwYM
 qhuY0QsZ9t6EQMGr6UVmmFVIEH79h2MStN77skIXv+8hvrHdz9vdMfhlni3eIjS2oIc+in98mTv
 XrnypLu7Vx3Nxk/DBMdkPeDu5aQK1KnJoB+3pV0LeiiaRdpmT7DI/w2spvNFBwjkzho1DfyORwE
 v13g0pkEfU+wuWRxMyBDTrPQtj3xhx1+LxefndFbLFajNCz9YcA2o/vMDDpGx/XwcuoMrBkc02g
 9tHGrCPbKcngxB3e02g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230036

From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Describe both Nord 10-Gbps Ethernet controllers, including their XPCS and
SerDes blocks, clocks, resets, power domains, interconnects, SMMU streams
and DMA queues.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi | 108 +++++++
 arch/arm64/boot/dts/qcom/nord.dtsi          | 302 ++++++++++++++++++++
 2 files changed, 410 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
index bedbdac1dbde..429c4af3afac 100644
--- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
@@ -76,6 +76,50 @@ &crypto {
 	status = "okay";
 };
 
+&ethernet0 {
+	clocks = <&segcc SE_GCC_EMAC0_AXI_CLK>,
+		 <&segcc SE_GCC_EMAC0_CNOC_APB_CLK>,
+		 <&segcc SE_GCC_EMAC0_PTP_CLK>,
+		 <&segcc SE_GCC_EMAC0_PHY_AUX_CLK>;
+	clock-names = "stmmaceth",
+		      "pclk",
+		      "ptp_ref",
+		      "phyaux";
+
+	resets = <&segcc SE_GCC_EMAC0_BCR>;
+
+	power-domains = <&segcc SE_GCC_EMAC0_GDSC>;
+
+	interconnects = <&hscnoc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+			 &config_noc SLAVE_PS_ETH_0 QCOM_ICC_TAG_ALWAYS>,
+			<&aggre2_noc_tile MASTER_EMAC_0 QCOM_ICC_TAG_ALWAYS
+			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+	interconnect-names = "cpu-mac",
+			     "mac-mem";
+};
+
+&ethernet1 {
+	clocks = <&segcc SE_GCC_EMAC1_AXI_CLK>,
+		 <&segcc SE_GCC_EMAC1_CNOC_APB_CLK>,
+		 <&segcc SE_GCC_EMAC1_PTP_CLK>,
+		 <&segcc SE_GCC_EMAC1_PHY_AUX_CLK>;
+	clock-names = "stmmaceth",
+		      "pclk",
+		      "ptp_ref",
+		      "phyaux";
+
+	resets = <&segcc SE_GCC_EMAC1_BCR>;
+
+	power-domains = <&segcc SE_GCC_EMAC1_GDSC>;
+
+	interconnects = <&hscnoc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+			 &config_noc SLAVE_PS_ETH_1 QCOM_ICC_TAG_ALWAYS>,
+			<&aggre2_noc_tile MASTER_EMAC_1 QCOM_ICC_TAG_ALWAYS
+			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+	interconnect-names = "cpu-mac",
+			     "mac-mem";
+};
+
 &i2c0 {
 	clocks = <&segcc SE_GCC_QUPV3_WRAP0_S0_CLK>;
 	clock-names = "se";
@@ -1196,6 +1240,16 @@ &remoteproc_cdsp3 {
 			     "nsp";
 };
 
+&serdes0 {
+	clocks = <&tcsrcc TCSR_UX_SGMII_0_CLKREF_EN>;
+	clock-names = "sgmi_ref";
+};
+
+&serdes1 {
+	clocks = <&tcsrcc TCSR_UX_SGMII_1_CLKREF_EN>;
+	clock-names = "sgmi_ref";
+};
+
 &spi0 {
 	clocks = <&segcc SE_GCC_QUPV3_WRAP0_S0_CLK>;
 	clock-names = "se";
@@ -2089,6 +2143,38 @@ aud_mclk0_mira_active: aud-mclk0-mira-active-state {
 		bias-disable;
 	};
 
+	ethernet0_default: ethernet0-default-state {
+		mdc-pins {
+			pins = "gpio47";
+			function = "emac0_mdc";
+			drive-strength = <16>;
+			bias-pull-up;
+		};
+
+		mdio-pins {
+			pins = "gpio48";
+			function = "emac0_mdio";
+			drive-strength = <16>;
+			bias-pull-up;
+		};
+	};
+
+	ethernet1_default: ethernet1-default-state {
+		mdc-pins {
+			pins = "gpio49";
+			function = "emac1_mdc";
+			drive-strength = <16>;
+			bias-pull-up;
+		};
+
+		mdio-pins {
+			pins = "gpio50";
+			function = "emac1_mdio";
+			drive-strength = <16>;
+			bias-pull-up;
+		};
+	};
+
 	qup_i2c0_default: qup-i2c0-default-state {
 		pins = "gpio111", "gpio112";
 		function = "qup0_se0";
@@ -2972,3 +3058,25 @@ opp-403000000 {
 		};
 	};
 };
+
+&xpcs0 {
+	clocks = <&segcc SE_GCC_EMAC0_CNOC_APB_CLK>,
+		 <&segcc SE_GCC_EEE_EMAC0_CLK>;
+	clock-names = "csr",
+		      "eee";
+
+	power-domains = <&segcc SE_GCC_EMAC0_GDSC>;
+
+	status = "okay";
+};
+
+&xpcs1 {
+	clocks = <&segcc SE_GCC_EMAC1_CNOC_APB_CLK>,
+		 <&segcc SE_GCC_EEE_EMAC1_CLK>;
+	clock-names = "csr",
+		      "eee";
+
+	power-domains = <&segcc SE_GCC_EMAC1_GDSC>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc496..ccce8a02b61d 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -1877,6 +1877,290 @@ rng: rng@10c3000 {
 			reg = <0x0 0x010c3000 0x0 0x1000>;
 		};
 
+		ethernet0: ethernet@1a00000 {
+			compatible = "qcom,nord-ethqos";
+
+			reg = <0x0 0x01a00000 0x0 0x14000>,
+			      <0x0 0x01a7f000 0x0 0x1000>;
+			reg-names = "stmmaceth",
+				    "rgmii";
+
+			interrupts = <GIC_SPI 821 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 704 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "macirq",
+					  "eth_lpi";
+
+			iommus = <&apps_smmu_2 0x1201 0x2>,
+				 <&apps_smmu_2 0x1202 0x0>,
+				 <&apps_smmu_2 0x1203 0x2>,
+				 <&apps_smmu_2 0x1204 0x0>,
+				 <&apps_smmu_2 0x1205 0x2>,
+				 <&apps_smmu_2 0x1206 0x0>,
+				 <&apps_smmu_2 0x1207 0x2>,
+				 <&apps_smmu_2 0x1208 0x0>,
+				 <&apps_smmu_2 0x1209 0x0>,
+				 <&apps_smmu_2 0x120a 0x0>;
+
+			pcs-handle = <&xpcs0>;
+
+			phys = <&serdes0>;
+			phy-names = "serdes";
+
+			dma-coherent;
+
+			rx-fifo-depth = <98304>;
+			tx-fifo-depth = <98304>;
+
+			snps,tso;
+			snps,pbl = <16>;
+			snps,axi-config = <&emac0_axi_setup>;
+			snps,mtl-rx-config = <&emac0_mtl_rx>;
+			snps,mtl-tx-config = <&emac0_mtl_tx>;
+
+			status = "disabled";
+
+			emac0_axi_setup: stmmac-axi-config {
+				snps,wr_osr_lmt = <16>;
+				snps,rd_osr_lmt = <16>;
+				snps,blen = <0 0 0 0 16 0 0>;
+			};
+
+			emac0_mtl_rx: rx-queues-config {
+				snps,rx-queues-to-use = <8>;
+				snps,rx-sched-sp;
+
+				queue0 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x0>;
+					snps,route-up;
+				};
+
+				queue1 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x1>;
+					snps,route-ptp;
+				};
+
+				queue2 {
+					snps,avb-algorithm;
+					snps,map-to-dma-channel = <0x2>;
+					snps,route-avcp;
+				};
+
+				queue3 {
+					snps,avb-algorithm;
+					snps,map-to-dma-channel = <0x3>;
+					snps,priority = <0xc>;
+				};
+
+				queue4 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x4>;
+				};
+
+				queue5 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x5>;
+				};
+
+				queue6 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x6>;
+				};
+
+				queue7 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x7>;
+				};
+			};
+
+			emac0_mtl_tx: tx-queues-config {
+				snps,tx-queues-to-use = <8>;
+
+				queue0 {
+					snps,dcb-algorithm;
+				};
+
+				queue1 {
+					snps,dcb-algorithm;
+				};
+
+				queue2 {
+					snps,dcb-algorithm;
+				};
+
+				queue3 {
+					snps,dcb-algorithm;
+				};
+
+				queue4 {
+					snps,dcb-algorithm;
+				};
+
+				queue5 {
+					snps,dcb-algorithm;
+				};
+
+				queue6 {
+					snps,dcb-algorithm;
+				};
+
+				queue7 {
+					snps,dcb-algorithm;
+				};
+			};
+		};
+
+		xpcs0: xpcs@1a14000 {
+			compatible = "qcom,nord-dw-xpcs";
+
+			reg = <0x0 0x01a14000 0x0 0x5100>;
+
+			status = "disabled";
+		};
+
+		ethernet1: ethernet@1a80000 {
+			compatible = "qcom,nord-ethqos";
+
+			reg = <0x0 0x01a80000 0x0 0x14000>,
+			      <0x0 0x01aff000 0x0 0x1000>;
+			reg-names = "stmmaceth",
+				    "rgmii";
+
+			interrupts = <GIC_SPI 820 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 512 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "macirq",
+					  "eth_lpi";
+
+			iommus = <&apps_smmu_2 0x11c1 0x8>,
+				 <&apps_smmu_2 0x11c2 0x1>,
+				 <&apps_smmu_2 0x11c3 0x1>,
+				 <&apps_smmu_2 0x11c4 0x3>,
+				 <&apps_smmu_2 0x11c5 0x3>,
+				 <&apps_smmu_2 0x11c6 0x3>,
+				 <&apps_smmu_2 0x11c7 0x3>,
+				 <&apps_smmu_2 0x11c8 0x2>,
+				 <&apps_smmu_2 0x11c9 0x8>,
+				 <&apps_smmu_2 0x11ca 0x2>;
+
+			pcs-handle = <&xpcs1>;
+
+			phys = <&serdes1>;
+			phy-names = "serdes";
+
+			dma-coherent;
+
+			rx-fifo-depth = <98304>;
+			tx-fifo-depth = <98304>;
+
+			snps,tso;
+			snps,pbl = <16>;
+			snps,axi-config = <&emac1_axi_setup>;
+			snps,mtl-rx-config = <&emac1_mtl_rx>;
+			snps,mtl-tx-config = <&emac1_mtl_tx>;
+
+			status = "disabled";
+
+			emac1_axi_setup: stmmac-axi-config {
+				snps,wr_osr_lmt = <16>;
+				snps,rd_osr_lmt = <16>;
+				snps,blen = <0 0 0 0 16 0 0>;
+			};
+
+			emac1_mtl_rx: rx-queues-config {
+				snps,rx-queues-to-use = <8>;
+				snps,rx-sched-sp;
+
+				queue0 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x0>;
+					snps,route-up;
+				};
+
+				queue1 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x1>;
+					snps,route-ptp;
+				};
+
+				queue2 {
+					snps,avb-algorithm;
+					snps,map-to-dma-channel = <0x2>;
+					snps,route-avcp;
+				};
+
+				queue3 {
+					snps,avb-algorithm;
+					snps,map-to-dma-channel = <0x3>;
+					snps,priority = <0xc>;
+				};
+
+				queue4 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x4>;
+				};
+
+				queue5 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x5>;
+				};
+
+				queue6 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x6>;
+				};
+
+				queue7 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x7>;
+				};
+			};
+
+			emac1_mtl_tx: tx-queues-config {
+				snps,tx-queues-to-use = <8>;
+
+				queue0 {
+					snps,dcb-algorithm;
+				};
+
+				queue1 {
+					snps,dcb-algorithm;
+				};
+
+				queue2 {
+					snps,dcb-algorithm;
+				};
+
+				queue3 {
+					snps,dcb-algorithm;
+				};
+
+				queue4 {
+					snps,dcb-algorithm;
+				};
+
+				queue5 {
+					snps,dcb-algorithm;
+				};
+
+				queue6 {
+					snps,dcb-algorithm;
+				};
+
+				queue7 {
+					snps,dcb-algorithm;
+				};
+			};
+		};
+
+		xpcs1: xpcs@1a94000 {
+			compatible = "qcom,nord-dw-xpcs";
+
+			reg = <0x0 0x01a94000 0x0 0x5100>;
+
+			status = "disabled";
+		};
+
 		pcie0: pci@1b80000 {
 			compatible = "qcom,nord-pcie", "qcom,pcie-sa8775p";
 
@@ -2379,6 +2663,24 @@ q6prmcc: clock-controller {
 			};
 		};
 
+		serdes0: phy@88f8000 {
+			compatible = "qcom,nord-dwmac-sgmii-phy";
+			reg = <0x0 0x088f8000 0x0 0x4000>;
+
+			#phy-cells = <0>;
+
+			status = "disabled";
+		};
+
+		serdes1: phy@88fc000 {
+			compatible = "qcom,nord-dwmac-sgmii-phy";
+			reg = <0x0 0x088fc000 0x0 0x4000>;
+
+			#phy-cells = <0>;
+
+			status = "disabled";
+		};
+
 		ipcc0: mailbox@9007000 {
 			compatible = "qcom,nord-ipcc",
 				     "qcom,ipcc";
-- 
2.43.0

