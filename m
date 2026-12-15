Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315850;
	b=xc5hLlaM5yee94A77BdkGRwn6TvFAv53uGUZ7b6YfHdGQb8STwP28ACmJZi879q6LXPg
	 S9cEGyi9QJMiFwT47RNLXrKFXvxfjMwWLIa1sTHKhkc8oz+i+5okzXLjS9s3YecRf+dxs
	 1d1wjF/enfk9ErG0gi2GzLX2Vd+06hTQj2nkz2geaeGTlcTde9FTv2W86KiR7Xzm6Ki5h
	 sC6eDCGc0AtfRhBhpjsRKUVJfeFRVUvoTANFU5tZyL1j7Qk6z+Y50sv3UN0f9waxJAkIo
	 XgdM4V8VFN5Hv1zbwA0kkHPEA5SGMpC3hwhet2g6A9qc6XbiNrQANK3pKy2ASxUTqxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315850;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZrK5PC0cQAOTMsmsjN60VGdcefYcf0h1WkEbHOsnkLk=;
	b=Cff6y37XV3zOCtweDd1t7VQpEHDJQM4ythtrUM0LBjdvzEsb6lrwhsWJFcaZLevEOhO9
	 I7j0iBG8BelfFuCB1T3KFmAp/gTupUOmjihAF7mZX1v9AXbh4Ov3eTkH9ajJsEBVseg6r
	 4D3cai7wjwmTSvhInMI3Y7Q6DvP7yo7F3AbAdSrIpzKakiRQFLYignnbby846FpwHWSX5
	 rvFXcoCBWh5EoOGvDQLx8lQbT4kviTHaB/bGw4OH2K6By3bGIFOgHwWtoR49FkdbpadTl
	 cWLeGj5+BqROxqqlGeRsMnZOrYsfqCX3CVPzUOMILwJdp+jutqJUOJBWxvbN2hJzIDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fEKR3CpN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cxBo1Kex;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B25CF606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B25CF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fEKR3CpN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cxBo1Kex
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GeW6726361
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:24:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZrK5PC0cQAOTMsmsjN60VGdcefYcf0h1WkEbHOsnkLk=; b=fEKR3CpNQSEEP3vU
	szz4UX6kLyQ8l/MVcYUzt747FCRxb147p7/iRhobjlsYX7811wSQgATJqHJthkfg
	82qWEDVDDYcKl2ggrtbUpy8zfBN3g48lg0PsDEg8nRsdJklmNTtEVfPVqJTNZCcQ
	43ogfS4PFi2jeqCDnY3WJfb1QjQBhUBCJN0Qc+kMesBLuaQ2gJVhRMY0PoL1Pvyd
	6n29L3f/6Nh4w1YS4Tc5ug48/kGlM06VaWOfEGY7SFnheV5gN0MLmtnuy1YRpgA3
	3YKn5Vym1ep1j5cnmD9WgDC16xzkbPUZ48VqQGQItunTzIpFZp6sdsqEuABp69Q/
	Mo/RWw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhs3jj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:24:08 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2edd25534afso5700375ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797315848; x=1797920648; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZrK5PC0cQAOTMsmsjN60VGdcefYcf0h1WkEbHOsnkLk=;
        b=cxBo1KexrkblRHlovHQZyma/4EjT8WHhGDo0DfbQMLvNZHRuOF3KA/m/NP9jLN2iP/
         67ecuXzX2S7ygyYgrcwUCE49IjquKQhXR1dEV5P9uyoxWEDS4EAm4DMHkFmsGVpdh2Wn
         Mb7sGzg1phUYIPq+4bFOQX9kvWVsn/urelTjEzIZhZzC2+MYaY5mlsTmmOZ2hcVZ+kua
         BQVyhHOKaXWc7L64ED+Brwo9IWWQIgln5IecFZ+c9ggFSLL+vQBN1U6LmUxn6cioayFd
         VYs3frzO5BPTsZSPC3HTMF+eaYNdn7clLFdeHZNfO4jq0Xkkkn4sMbg/RfGN3vM/a589
         h8Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315848; x=1797920648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZrK5PC0cQAOTMsmsjN60VGdcefYcf0h1WkEbHOsnkLk=;
        b=efBc/TnUCFa1BXc69/m/zvQCdkaQkL7IAdSVOqHbkbDafvARMXdnSbDtmZbrD70QKL
         cnQg7lMZlWjdbq/TIWBYGXtFLutGuBp82/28nBsC4I+n68Wv/7ECMJOzeMl6lNjPggGy
         ewLu+SLHiOH9C1he95XHx0XzACrLvv+qA1NYdJqlJ+FH0RQrEYHFA0T+7WuWE2qZ5jpL
         3U0O+tExY61Ex3kbmv1opGDLTIayAi0/kFHmcfQIUOAus0GFVUipl+vQhDIZnBFeHLlN
         Ln9NZ/ckwj9qJ8H1UIevXp3N0dU7mzIujv/lvSd9JlSoTwCRrRP4LN1o7NT3IvOk7s2P
         J2ig==
X-Forwarded-Encrypted: i=1; AL+hErEHz6aPXwUbECRR2Lye1Gi1uNug0hLZ6cSSYnQ7vgA1YYr6P1taSETUR3AZuhumLkD+soCfcToWh0kxJJk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRXwHDERJ9wWnAVjIrY86d0IKzKI6LZCd//Tt+dtOSdxiNnkqG
	UEt9buLZTf7GvyN6dC++BXqk1NpW+Nl0IrheqkBGmT8KOgyaqTvTvfy5YObr4bpYtJrbAW4FeGn
	h4o3sMIbAPYLSIeW2Od2opCaUcMAmVM8og5QQfMuXlwp8g/H6s3Fyi7BmYdo6Kv7/YYnMr/IPzm
	I=
X-Gm-Gg: AZFdTZdHdr2yxPMVQFKrfA8+VRd3z4tkTQmqp0rxXm14SIlaxdQA3VGkSWfDb6gVZ2+
	Ce4eGwvPfIGFxfVmEHGMts75v5DjXrUfmZLPPDx5gp/Y1P6qxpog+zg21+T3zGIayZC8FHBHGn1
	oe7eBoHN5Y2c61PDaOxCdZv0A+1XLIfO5PxT4rM7JjnKexxldiMBI4NE4Mq2MB/qY8LxTP83aab
	nkgH27A488VMvDySeY8ey/uMawwLkv2BtfP7HjLDheVW8DD+HFSyTBSNLOkNGoirNQA0xwxkU+Y
	/pdj0Zm/zCCShohQ68I2bkAltK+4I8XN/RwdfWitswpJ/mFvTYDcbHCUYuaTdR3Aq4zeE8OF2ck
	2nubCuGz3jEO9q9/XgVXVGn11+Hj8A3QaIx8ub5Ty3tBFVekcVbHbLsEgQkfJ0dYLdIiPl0Nyvi
	FE4zs=
X-Received: by 2002:a17:903:46c8:b0:2f4:9a77:25c8 with SMTP id d9443c01a7336-2f5047affb6mr11367245ad.32.1797315847397;
        Mon, 14 Dec 2026 22:24:07 -0800 (PST)
X-Received: by 2002:a17:903:46c8:b0:2f4:9a77:25c8 with SMTP id d9443c01a7336-2f5047affb6mr11366995ad.32.1797315846879;
        Mon, 14 Dec 2026 22:24:06 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a29f49sm7765865ad.18.2026.12.14.22.24.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:24:06 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:53:38 +0530
Subject: [PATCH v5 2/3] arm64: dts: qcom: qcs615-ride: enable ethernet node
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
Message-Id: <20261215-qcs615_eth-v5-2-9866182bb24d@oss.qualcomm.com>
References: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
In-Reply-To: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797315830; l=2086;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=J7cOI04TaLkJYmUHoB+CZoTTt+0XWnMcL3AOerMF7E4=;
 b=tyelbRG7l+NrE4v2hyo2U2RssCYSE9exnsvM2l7/eWHv+eoegZpM6sqP2NagnTcvxHqlXmmJI
 eOJJPE5uMcLDbxTSLx27HboUEG6xU/BYFZxVJ3Y328XaDoyvtszuTT4
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX5UL16utZUAaq
 gSyqY37BRBTMYzTo87d+RqcqZI2o5KQTSebxLQkM7rMfBzaYfhrqQInuIHWZEv8UtWclbDwTnuW
 aTMdorecm+0XMCNn6HAf0uwqG4i4u/dKxhF7WsNXevoqPBm9H6Pn1Pd5Cos/54EnIAziyIkvPlS
 RlhZh944xEeITOn0pHd7ZWNfnggbAkbbsA5XyHudzPpldyG1q6HQZjCaC045X+EICCYWgN8o2M+
 nsPfApm59e76khZsitSr7ukgTtcPkjeHXJFhqI6uI4I0YepHNBdxuEUVgvZ1raZAdl2X4VbX7bu
 w/Mf9dhACpcxLs+7M57u9UeHHwEifi08kNEnb20WnxZvvWwA5ZVrR3BYoQeRgETxLu9k1dKYTtw
 BpOCntXPr084jBjmLQ8b3TI9BY1/zM1udtEsk6Mz8iBc4bFlSFvhddHqqKcDz/almKPu08gUp1S
 Lf6Lt4BJz63DLYAolyQ==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b20dd08 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=pbGSgNb1Yt2m_JnWwEwA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: zsm9AW1BR6seJWVm0mnk0RFnZD69EG7X
X-Proofpoint-GUID: zsm9AW1BR6seJWVm0mnk0RFnZD69EG7X
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX3bgwRA4Q0+Bg
 zIQFOTNr3fD8+7kSTAVDX+WL7XHrLqMGhDKU4X0YJMczmiOYlQPlda8gsndQkylcZ3/jbVce+S9
 1OWVTC9fmbkzAdkIl+TulPoMuTeLtZI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150025

From: Yijie Yang <quic_yijiyang@quicinc.com>

Enable the Ethernet node on the QCS615 Ride board.
Configure the RGMII PHY and the board-specific interrupt, reset and PPS
pins.

Signed-off-by: Yijie Yang <quic_yijiyang@quicinc.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
Changes since v4:
 - Use level-low PHY interrupt rather than edge-falling.
 - Removed MTL config and pinctrl states already defined by talos.dtsi.
---
 arch/arm64/boot/dts/qcom/qcs615-ride.dts | 48 ++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs615-ride.dts b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
index 142dafb04324..56a226906b6d 100644
--- a/arch/arm64/boot/dts/qcom/qcs615-ride.dts
+++ b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
@@ -346,6 +346,33 @@ vreg_l17a: ldo17 {
 	};
 };
 
+&ethernet {
+	pinctrl-0 = <&ethernet_default>, <&ethernet_phy_intr>,
+		    <&ethernet_phy_reset>, <&ethernet_pps>;
+	pinctrl-names = "default";
+
+	phy-handle = <&rgmii_phy>;
+	phy-mode = "rgmii-id";
+
+	status = "okay";
+
+	mdio {
+		compatible = "snps,dwmac-mdio";
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		rgmii_phy: ethernet-phy@7 {
+			compatible = "ethernet-phy-ieee802.3-c22";
+			reg = <0x7>;
+
+			interrupts-extended = <&tlmm 121 IRQ_TYPE_LEVEL_LOW>;
+			reset-gpios = <&tlmm 104 GPIO_ACTIVE_LOW>;
+			reset-assert-us = <11000>;
+			reset-deassert-us = <70000>;
+		};
+	};
+};
+
 &gpu {
 	status = "okay";
 };
@@ -537,6 +564,27 @@ bt_en_state: bt-en-state {
 		output-low;
 	};
 
+	ethernet_phy_intr: ethernet-phy-intr-state {
+		pins = "gpio121";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	ethernet_phy_reset: ethernet-phy-reset-state {
+		pins = "gpio104";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-pull-up;
+	};
+
+	ethernet_pps: ethernet-pps-state {
+		pins = "gpio91";
+		function = "rgmii";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
 	pcie_default_state: pcie-default-state {
 		clkreq-pins {
 			pins = "gpio90";

-- 
2.34.1

