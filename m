Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070435;
	b=IxOgpw6TzVcLf3zPSi80Dc0jAfks1RuF6gVEKhXO3BfA3gh6/yyXL5zvhp30jaiutXif
	 D9bUujqGDALmmk/FsCWQqVlejvB8nTO7uy1ZLuNnw6TvE8nruxT/ZNEAgsIfUh3CuCZQd
	 iOXGsurX+6jFOuY4TtKYV1wylOm3RjWcu/N5xRZmUf1WDSm/1ePPCh47eZNX5ttWX758l
	 ZOl/tPYSxLzBm7qDkA9M5PvLUEpO1VyszFnwu2LVRaeXhu6rvRtrEF8WqH7ymn0dcxqz5
	 GGpsY4BvCad8cx+edLe5q8Fdyg3WnyjAWPB4ZxYzPCxXnq/UYXoZUTujjbTc5W8iDcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070435;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=o3Fl+P0QS95hk2xA5WljBvgWmOUqb2X5phBQDzzbKgQ=;
	b=UqAOIJ+rndJTl8th/k+1gPCgAIM3F9TXT4aNuogOvQPqAamCPREfICSXZfuaRfyV0TGt
	 qWMcrS17X9h31R1Jx3Ea+QvVN8CX1gSAtR01avsSCrzIU9J+W/5MN1ReHDeBWeTytzqhk
	 hyf+a017FJiAPvG8TeWYJhQ19aeacdddletubs53HeQLqJ0aqDsi5wAzkTUx27+cQJBFR
	 3iCCSrbMju8pE4dS0yeJ06R74ixQ4PlqTav7byiZovsu2AeT0UdYeGMyNhZWtBzskjJTi
	 9nz+XdA4JgNHEuCbYY6hzi/ukVlViCWxDJY/eaDA9kk/1Nfbr3+Y96oXLD3vI+XEzYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G4LYA36o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=huX3x03f;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C95606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:13:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30C95606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G4LYA36o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=huX3x03f
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58ZQm2983391
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:13:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o3Fl+P0QS95hk2xA5WljBvgWmOUqb2X5phBQDzzbKgQ=; b=G4LYA36o3maUgU6A
	VAHeeVHs2XNGc3Zag6OVV5nbSre74yxCYRyi6tK5LZvIiK1I7T1RapeLKqnmh9OE
	/nX8hQcO+7QJZanrPQkHcgbuJ8fhkG8PcAMxktHW7Nt33gbeRJB3ZDKbso9+Mudb
	inrgbCnxdW3rU/4rUUCNcguVll6IyxyYGZ3/2QJqD1X69+BWDicx+vcovudRrKAS
	WN317ivlOZQH4+9v9mKkGr1eWAQ4VXTI2skzX9a7MTL3xaMAAcVhmCWuUv1OVEMi
	HcayXUrGrUlPSxJZHw0jK0hNtiTGhYvNLiCyRDmh7o//NnoYO24xnwmX1IkSGQyn
	fGEkAQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfh8ggs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:13:54 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b930598cf0so3638373b3a.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:13:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797070433; x=1797675233; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o3Fl+P0QS95hk2xA5WljBvgWmOUqb2X5phBQDzzbKgQ=;
        b=huX3x03fKbgAt8bbmWEkiKvU7j6KCu6T7RP4gb2288h4JxLMPUKFbcguoBIMYViIfA
         1jRPlamoCIDi5BE2s2gHLgrHnsMNvITMoP6ME2TsGK3fzs3HE2o7p5hj/8m3teTHEXML
         fkj56nX7HVB+JaZoh6H/IKOSnjIm4vlw+NEanjXZhZyjR7JgiNl+ORCvELSBV872iHp/
         N28fw5QCL6G2QOdZPXHVUcOto10hzikHv2ii/nYz77YRhNuqlmR50BwmNn7oxeu/v1aV
         nc1sHNAOOYmUiHOfa1gVuOJPhONeqmA/UzzS4Y85W0/97uZO1qGKDpKkeZtLSAqnVGNR
         GdrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070433; x=1797675233;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o3Fl+P0QS95hk2xA5WljBvgWmOUqb2X5phBQDzzbKgQ=;
        b=K5M3lSajTdSShs/TlHGa7hyQEfpQ/0VfWjBtsQXMs2V5vLnl9XriTNBY8ymVvuWtxd
         faGlP/Uu2ityjpB5/cFUih+Tui/ZTKNQFU6SkuPxc9XSF2H2TL4R8hMdP8Ckn7hAQY+u
         Hf9uRt49w0IrRKasr8og0Dv6OxPutG6q/s9TYYiUJ+608HmRF2AVpIQco5qdDRlU9IOD
         nceiCU3JkHvS+ifDDBQCddasuH0axFXsW31rQBr/Mk2jDRN0JdXpiaOsvj9iwN8fiqxJ
         N66JkFQXXG3BWDTE5qecKkoL3M/Gxu6P99iB3lzlrZQgcfmW700aCiDXNexWXtlWCXJV
         8XFw==
X-Forwarded-Encrypted: i=1; AL+hErGuBvYKoyiH49gvFcwHhKEEofhPEz3Z3iOPFCI/z9oOQyfDJBdk38jLaQ9GziOSmANK1JOxSGzHhLtpoIg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDhkHU2LGYLsVF3BkdvVYTUl/2zaiGw6CkqlNT9XiWHzQJD3CP
	Mh0p+RdJCHpiYLZ5L2xy/0bUWgCAspBRhaP08oleJJqeT9+Iy8FK7K9PXeHjOtJTUKki4+RMC8p
	6oIIrxwucVdsVx7lu6GA8LONoS71o3Q8XdtETI9nrTVkosSVVm+XY1qFcqZs/zIGF7oY=
X-Gm-Gg: AZFdTZe9fyfGZt2LMG/sYeyVT3rT8rEbHkPCblSGkRjjm5d0ujON5WE/92AJgYNofta
	Mo3gdSwpCKzAOHEAI/yEuo51zK7EV137hPe6h4tu+6KyCMNA9aCCQZEqA4LOC8zHZnSnkmjcKM+
	gvWoD2Q8cWiFlT/RWyhZlQ8h6wmsZMhTAkTrmJF6yfPQ2QXlGelNDnv8+191olcxkCU3zOYv5ED
	56vpLkwymzKXbYZPf1mtv1RqEwdgMeqLvI++aIZ69l+Ipk8ZpM75F5R+K/Vc4GbgdpgGdpBpAKe
	AvrVI9ZUNlKxiWYZQpweBrscRTVlpngfwFuLcqXH2LTFSXD5YS88PT3V7nrMPFfAsSUvJ9eUOvy
	WpO12ZzPY16jJe85vxZwa4qcoGs0u1XplyQzx31xHqNxHcWS1nLWS4gI3pVP2/UKpkk8cZpB4Gf
	eKXSO9GG+fQ+MLEwXqbGd/
X-Received: by 2002:a17:90b:2604:b0:3b5:9a2:c8ab with SMTP id 98e67ed59e1d1-3b8ea032813mr304874a91.67.1797070433170;
        Sat, 12 Dec 2026 02:13:53 -0800 (PST)
X-Received: by 2002:a17:90b:2604:b0:3b5:9a2:c8ab with SMTP id 98e67ed59e1d1-3b8ea032813mr304864a91.67.1797070432685;
        Sat, 12 Dec 2026 02:13:52 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm6415564a91.2.2026.12.12.02.13.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:13:52 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 15:43:21 +0530
Subject: [PATCH v5 4/5] arm64: dts: qcom: shikra-iqs-evk: Enable sound card
 support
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
Message-Id: <20261212-shikra_audio_dts-v5-4-169069ec1cd7@oss.qualcomm.com>
References: <20261212-shikra_audio_dts-v5-0-169069ec1cd7@oss.qualcomm.com>
In-Reply-To: <20261212-shikra_audio_dts-v5-0-169069ec1cd7@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797070410; l=4535;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=mQ66L4ie9rEHIh+rxd2DyMRK9AOE2f/qekEsxN0n9Ro=;
 b=+ZlVmHLbfEVvBCHaKlEO54Cd7tX7cj2/348H5R6Awa7T0oq//fnY2ISXHmXcGhsbtF5TPjbyT
 gC632T/QDzuAzXd8hS7WZECfg/dOWumVNbv3AQA7ZGWn+btlMpXlQuw
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MCBTYWx0ZWRfX24W+fWHPgcOq
 pJnjkSy09Y3uowRdxOt/NsHtbrI5qozos9mOkHgqrNBy0jpBDBH+pYiRMHU9yAwX+8KgxeiPQoR
 fj8PDd0iXKT32RcdWEqk4ykCjYUAxcyD4W6rkcgQUSCcqTL3Btu43c9MLSVIQ2XP5cqT8awqWmT
 yjYixx6hCJRWUedrYsS+jKdQ9JEWUCqt3k3nGk/74jQWy01gd2/COdkFJ+cVs33Nd6R+YD3etsD
 uUoKkT83f8XajpW3LjVPsuXKfe3CS48QLslnIGhUQdNZbqvJUxsJME609E2mJFUzgTmvBgnpjlA
 zQ1HaRtNwl7v3zOBxaWR1scHBEvmK+tyvj9uEXHPIH+NzOdEFQkpguGcAxXK52wFCty8ZdWtmeV
 eYhmfnyJZaYjcGHGz/4UxEWokIlP9/iQMt9D9ZH7QvS51td/Ah1sOSzluyqky4fjchxd2+dbWIu
 HaE3aE3Gs/APnua9fyg==
X-Proofpoint-GUID: f13NoLcxvFiyp4s1jcduS9OTNYsOnbLM
X-Proofpoint-ORIG-GUID: f13NoLcxvFiyp4s1jcduS9OTNYsOnbLM
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1d1e62 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=gAFAZ2oFMDLOpEcE9BkA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MCBTYWx0ZWRfX40cDxDTg/oT6
 6dfkqDTu7Wt+43FeLKMMh5FLN8CLpvOIHgxg7L3yZZbuosR3ImMOrl7/Jbg9cjIv95xSCx+XvuS
 2L49oVf1/kpcgaYhUXNbsqFVUFuY9cE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120040

Enable the IQS EVK audio card using MAX98091 on I2S0 for primary
playback/capture and VA DMIC capture through q6apm backend links.

Add board clock and pinctrl states required for codec IRQ, external
mclk and digital mic routing.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Co-developed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts | 163 ++++++++++++++++++++++++++++
 1 file changed, 163 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts b/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts
index 5df30ad8211f..a993ff7687fb 100644
--- a/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts
+++ b/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts
@@ -23,6 +23,124 @@ aliases {
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
+
+	sound {
+		compatible = "qcom,shikra-iqs-sndcard";
+		model = "shikra-iqs-evk";
+
+		pinctrl-0 = <&i2s0_default>, <&ext_mclk2_active>;
+		pinctrl-names = "default";
+
+		audio-routing = "IN12", "Headset Mic12",
+				"Headset Mic12", "MICBIAS",
+				"IN34", "Headset Mic34",
+				"Headset Mic34", "MICBIAS",
+				"IN56", "Headset Mic56",
+				"Headset Mic56", "MICBIAS",
+				"DMICL", "Int Mic",
+				"Int Mic", "MICBIAS",
+				"Headphone", "HPL",
+				"Headphone", "HPR",
+				"Speaker", "SPKL",
+				"Speaker", "SPKR",
+				"VA DMIC0", "vdd-micb",
+				"VA DMIC1", "vdd-micb",
+				"VA DMIC2", "vdd-micb",
+				"VA DMIC3", "vdd-micb";
+
+		pri-i2s-playback-dai-link {
+			link-name = "Analog Playback";
+
+			codec {
+				sound-dai = <&max98091>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai AIF_MI2S_RX_0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		pri-i2s-capture-dai-link {
+			link-name = "Analog Capture";
+
+			codec {
+				sound-dai = <&max98091>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai AIF_MI2S_TX_0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		va-dmic-dai-link {
+			link-name = "VA DMIC Capture";
+
+			codec {
+				sound-dai = <&vamacro 0>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai VA_CODEC_DMA_TX_0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+	};
+};
+
+&gpr {
+	status = "okay";
+};
+
+&i2c3 {
+	status = "okay";
+
+	max98091: audio-codec@10 {
+		compatible = "maxim,max98091";
+		reg = <0x10>;
+
+		pinctrl-0 = <&max98091_default>;
+		pinctrl-names = "default";
+
+		interrupts-extended = <&tlmm 28 IRQ_TYPE_LEVEL_HIGH>;
+		clocks = <&q6prmcc LPASS_CLK_ID_MCLK_2 LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+		clock-names = "mclk";
+		assigned-clocks = <&q6prmcc LPASS_CLK_ID_MCLK_2 LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+		assigned-clock-rates = <12288000>;
+		#sound-dai-cells = <0>;
+	};
+};
+
+&q6apmbedai {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	dai@153 {
+		reg = <AIF_MI2S_RX_0>;
+		clocks = <&q6prmcc LPASS_CLK_ID_QAIF_IF0_IBIT LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+		clock-names = "bclk";
+	};
+};
+
+&q6apmbedai {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	dai@154 {
+		reg = <AIF_MI2S_TX_0>;
+		clocks = <&q6prmcc LPASS_CLK_ID_QAIF_IF0_IBIT LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+		clock-names = "bclk";
+	};
 };
 
 &remoteproc_cdsp {
@@ -89,3 +207,48 @@ &usb_2_hsphy {
 
 	status = "okay";
 };
+
+&tlmm {
+	dmic_eldo_en_default: dmic-eldo-default-active-state {
+		pins = "gpio71";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+		output-high;
+	};
+
+	ext_mclk2_active: ext-mclk2-state {
+		pins = "gpio110";
+		function = "ext_mclk";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	i2s0_default: i2s0-default-active-state {
+		pins = "gpio105", "gpio106", "gpio107", "gpio108", "gpio109";
+		function = "i2s0";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	max98091_default: max98091-default-state {
+		pins = "gpio28";
+		function = "gpio";
+		bias-pull-up;
+	};
+};
+
+&vamacro {
+	clocks = <&q6prmcc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&q6prmcc LPASS_CLK_ID_TX_CORE_NPL_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+	clock-names = "mclk",
+		      "npl";
+
+	pinctrl-0 = <&dmic01_default>, <&dmic23_default>, <&dmic_eldo_en_default>;
+	pinctrl-names = "default";
+
+	qcom,dmic-sample-rate = <4800000>;
+
+	status = "okay";
+};
+

-- 
2.34.1

