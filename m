Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070430;
	b=WTzXaG0iugzPkBfDsXoXGxrI098uFPz8ewuf1PaQhZqGvVDa5qW99LE8HcJMcIPrAffe
	 qWq9ROwhMu3NCt97SQJZlRdB82FXQiE8lnJQ5JYQ3GTN/DdNukbxQZhpOR6sTv8PEANrP
	 Eh+UhAjca3nJtLdKGyxh3oJaX75Z/PRwZ7cSXEPALc8Ytjr+8lFE/pY81UUiEqqv77C23
	 Ala7ENbRyUVqoQmkJ+aMuH/df1G/luUbXPzTZhX6mMjjiGNlo+7SDMOvHOCRs6vIlEk0i
	 98dhL1FpimltbXD73tFqU1mXz2uCyQ3Ec6yc/C9I7YCwawyYdjZXbpdn80wYxPcpRJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070430;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fBj6Y5wn1/dO2pjz96REw5g7Tpegx+iG3w+SMhvX4aY=;
	b=NTz80VZipe7dgksJ7pd2IeVxaaBpRovFcgHCXcy17oQPZjoccMdXaJ0W5pC/KScUGZvl
	 rnObobjg8l/M5J4uC1V4t+agPCCNfdZyAf35r2j2L8Jk3vAWbHP3W+12g6mWEP5N9QU+T
	 e7qHHl8P63s+RMGvyjmJXMo097Ikd3+Qu432Xvw/VhiCrRkAfkL1HDZ1vbtg9M9O773uj
	 dF976BPXqL9Qmn6OiAxokc7jo2qb/xmD75UXxEhrJ18ZeaDu2TyWleiPw0s8tgIJ1wOZ6
	 qF9ei2ubWrfgqkA8AB5CltuZaqMzqXCssQgcdiNhk0q5cWQUig7pYqAjiZ16ZlUVRzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oLksUr4v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="GhYW/CMP";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD22606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AD22606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oLksUr4v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GhYW/CMP
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58XEt2602795
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:13:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fBj6Y5wn1/dO2pjz96REw5g7Tpegx+iG3w+SMhvX4aY=; b=oLksUr4vKP/beRNZ
	Mb1MUZj9hxnd+rH9PfOSV/Cvpjmml+ElTfWH+q9sImZjutnCNSjcrvFxLw4LNNAu
	HFORkH2cxyHE42vDtw/5eepLpXSkgQWb6lCFyHDrIBDsleffmQjUW8n+nJ2Co6Zw
	oAq9a5qhFjLYtyDWh5nOJstm9HwqMmChfkmwGh2c83io8QYCdCs2+XGMyTOAPCxP
	Abz3otRq04o2yo2Su0L3bJWg3yRpsO+9K/NIX60p3JEnXEmc8Z9ZMPY0Pymsd3ID
	N2IPBb7DxzC/Sb/Hte2+u2xCqbl3z2XAmyBRMSuUf3c02iAAg1Mp3uEC68ut/UvQ
	Q+6vdg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt0fkj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:13:49 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso1652632a91.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:13:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797070429; x=1797675229; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fBj6Y5wn1/dO2pjz96REw5g7Tpegx+iG3w+SMhvX4aY=;
        b=GhYW/CMPkqzf96vU+9YKXdcjitB9P4f+j3IoXv6LeFI77L2/whtAvOj2Pp45qrro+R
         MqOUzPba5Ox689wAdX/ve5HxILxcFOLBPesOgrFZSZ4PsH++HKjenwzjsOXxaI+RgD6p
         HBQYj/4h7HQ2QKKv/UE4NIqbG98hL8Vs/cmzO1xzaP1SnxxX13d8Ko1ncWSfJhr39Ia0
         LlIdPz1s1v8Grw7hhyOv+W1eW15g03lk0ry7dWQhmNvsl1L7HXk6n0xc0GZuCj8rwxVP
         lcOkJlTcbg1GU5wP6LHeudqeqeX0RGsrU7R3c5vMN6s1WB54LAxX0mx7XuUQlQJuLrqU
         af5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070429; x=1797675229;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fBj6Y5wn1/dO2pjz96REw5g7Tpegx+iG3w+SMhvX4aY=;
        b=CtWYIZbRfu1oBQRq/aCxxCswZlx1SHu/ecgwV3IJV6qHGegoWQ3rDJTzRIv6pJnLBr
         VQoEpueiGwVkgFy+sk8y1kMhK6dygWc7x9cE9DUgKXcY2wGBNKbHZHljQzojhjAFXFeO
         cz4YySWBBHEdBuD/3XZkI1t6DUcWghr5Zr3Hlec3x03hEas1YA36y/cbV9Sw4ZEKwG7G
         q0xJY2udt+Q9oSKCg1qYZx6eiuaFo0OTV5bT3s7913Sl4KzDy4zJJG2Fj4MIJhjEJKcU
         GNqVYz1cs+Bn1KZaw9u24CNYvRNmxQh2HKSUf/1UoDV2gmohujT24+TEYCt5Ldc4NSv7
         eXqA==
X-Forwarded-Encrypted: i=1; AL+hErE82Ilx5Kbpxz4w+b+k/FLZXdNnb16VQgd4G/uvTCAf9qlUwcqeuu15407XigDRmh2zlTCn9bGkFA+veYo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHXn95v4F8Ry2tnTtcM8GKwPUan1uBKy5pHRN8CfREV36MXPop
	7oYzcCVHpB20IRKYSqt35ge0mqxiwjbwn7HVbqVWN0GzXczD6E98jVVRGyJAv2q//waSkxFeSuU
	YHiThvzmd4ZoQ6ZoGVQMDf+gfgTZ0uossNc8m30M1M46nSY9EPwcTsxFZIVxzmGaYucM=
X-Gm-Gg: AZFdTZe/ttuNoxL71pyYYp0NCu1DyGFn70MU+Exw9bHrW9nwPgJ0vxMUdQLsJYGzRJo
	GV8qYAG991gDbbuaaN5TUhT1PAm9jo7yThROBH0qmp0KNXMGC/LW7COEIARF92vG2AtV++8ekvs
	LBEmFDdFCNVbe0dUkJftwF+1YlfzhnsaobW/VQxEcky58DoQW0/Yv2k6FiF1yOS7g8UpMrUCQCX
	P9P9uYUMCHlRygOL71622nZtKH0XutzoeR9DU2SWne/mIHSbBvPWTliD92FDRmxESVTnFoQaZt2
	22erpRdw2FOYmiAegC5s+VD4WAqUU+oVf1pnrNc1nDxw3BdLhSikyBIGin652gDwRrJLP9zcBU3
	SvXd7U+aextuqLqwb1m4W8aiUpvOzeBN9+F1RZHPKg3TVm0FFWAv+Y6dXd3MvyRrJ39CerdHjGz
	PbPaAC22MzUkaUfU8nyVqf
X-Received: by 2002:a17:90b:39a5:b0:3b4:192c:a4d8 with SMTP id 98e67ed59e1d1-3b8e9fef2e1mr319960a91.32.1797070428650;
        Sat, 12 Dec 2026 02:13:48 -0800 (PST)
X-Received: by 2002:a17:90b:39a5:b0:3b4:192c:a4d8 with SMTP id 98e67ed59e1d1-3b8e9fef2e1mr319947a91.32.1797070428175;
        Sat, 12 Dec 2026 02:13:48 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm6415564a91.2.2026.12.12.02.13.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:13:47 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 15:43:20 +0530
Subject: [PATCH v5 3/5] arm64: dts: qcom: shikra-cqs-evk: Enable sound card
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
Message-Id: <20261212-shikra_audio_dts-v5-3-169069ec1cd7@oss.qualcomm.com>
References: <20261212-shikra_audio_dts-v5-0-169069ec1cd7@oss.qualcomm.com>
In-Reply-To: <20261212-shikra_audio_dts-v5-0-169069ec1cd7@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797070410; l=6013;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=4ZI+YSCzvjv++jhM8nvBa1TZc6jMAMisKL/GMPNJS5E=;
 b=iaEDldkimVyMe0UqVbYHlwWlYLOkCXu/ra3iTps4dSNt0q8+t0Je9rXs58lNOot1pdx3knuDK
 dB7pNY69UjKCPnxN+y8rUao3BqCKaZzPU83p2avjYvTGw3SIRyAE982
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1d1e5d cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=b47BQBP9tYAaRHXfgqsA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MCBTYWx0ZWRfX7GS6z8QT8AXa
 t1W1MUxl2oPvGG8RiMa6+7mwYivNidzfJMI+3A40v3Uok69VHzQYPTCNpLQWl7I6pmJmY1aMe5Z
 gQLRS/YkMs6Gtln4TiZTjtdod3+WXaY3EWVTxrU+SVEEI1lqDLimv1BZI1nRJYmOb6VJAzF0MJN
 dU6lgNmFuyw8bjgt2aFSSVV5A25GEbkUThAh7fCmjpwoW6dZuGJEAVoxwZ8h4eBcwD+fdu2z5Or
 /W7QaIdF12YXAzst5SeismnEh900BdLGdcG006h2hqrITe6a/wEd+/jfXfFkWmkAvfS5zxDtoio
 Jblm0nbS/AWlenN2IAvu9Y7ePO4BKhHANC0atWbgG6Wf70ALE1JIEU9Y6mUjBtoR1e5peoTmHZp
 E6gtz6IGxCDRUGrhVQ6vzuNd9jiYGu3w5KBm0gjpkcSfMcV83uOLOEIox/LTatIiTgR6GbCEH5b
 0dFfo5bfkvTz04lnNCw==
X-Proofpoint-GUID: r8MHOVaUsK5Wx-4GMzGpPqKa_x-rHVLe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MCBTYWx0ZWRfX5Dr8u5YlDU1Z
 pY5RSB9YxjRSmUxvd+EIo2rLyhwnwUf+s4bOdQFwnSWoMjqVbphY3PM/jHx79upG0QAx6jIP7+D
 9rXFSotikm5Ab28cu4MODj3FreUD+zg=
X-Proofpoint-ORIG-GUID: r8MHOVaUsK5Wx-4GMzGpPqKa_x-rHVLe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120040

Enable the sound card on the shikra-cqs-evk platform,  including
the PM4125 (Rouleur) headset codec, WSA885x speaker amp.

Also enable the required LPASS macro and SoundWire nodes, along with
the necessary pinctrl configurations for DMIC and I2S interfaces.

Also enable the required LPASS macro along with the necessary
pinctrl configurations for DMIC and I2S interfaces.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts | 224 ++++++++++++++++++++++++++++
 1 file changed, 224 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts b/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
index 2ded25c4304e..1eb722264152 100644
--- a/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
+++ b/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
@@ -23,6 +23,125 @@ aliases {
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
+
+	sound {
+		compatible = "qcom,shikra-cqs-sndcard";
+		model = "shikra-cqs-evk";
+
+		pinctrl-0 = <&i2s2_default>, <&dmic_eldo_en_default>;
+		pinctrl-names = "default";
+
+		audio-routing = "IN1_HPHL", "HPHL_OUT",
+				"IN2_HPHR", "HPHR_OUT",
+				"AMIC1", "MIC BIAS1",
+				"AMIC2", "MIC BIAS2",
+				"AMIC3", "MIC BIAS3",
+				"VA SWR_ADC0", "ADC1_OUTPUT",
+				"VA SWR_ADC1", "ADC2_OUTPUT",
+				"VA DMIC0", "vdd-micb",
+				"VA DMIC1", "vdd-micb",
+				"VA DMIC2", "vdd-micb",
+				"VA DMIC3", "vdd-micb";
+
+		wcd-playback-dai-link {
+			link-name = "Headphones Playback";
+
+			codec {
+				sound-dai = <&pmic4125_codec 0>,
+					<&swr0 0>,
+					<&rxmacro 0>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai RX_CODEC_DMA_RX_1>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		wcd-capture-dai-link {
+			link-name = "Headphones capture";
+
+			codec {
+				sound-dai = <&pmic4125_codec 1>,
+					<&swr1 0>,
+					<&vamacro 0>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai VA_CODEC_DMA_TX_1>;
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
+
+		wsa-playback-dai-link {
+			link-name = "WSA Playback";
+
+			codec {
+				sound-dai = <&wsa8855>;
+				dai-tdm-slot-num = <2>;
+				dai-tdm-slot-width = <32>;
+				dai-tdm-slot-rx-mask = <1 1>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai AIF_TDM_RX_2>;
+				dai-tdm-slot-num = <2>;
+				dai-tdm-slot-width = <32>;
+				dai-tdm-slot-rx-mask = <1 1>;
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
+	wsa8855: speaker@c {
+		compatible = "qcom,wsa8855";
+		reg = <0x0c>;
+
+		pinctrl-0 = <&wsa8855_spkr_sd_n>;
+		pinctrl-names = "default";
+
+		powerdown-gpios = <&tlmm 2 GPIO_ACTIVE_LOW>;
+		interrupt-parent = <&tlmm>;
+		interrupts = <77 IRQ_TYPE_EDGE_FALLING>;
+		vdd-1p8-supply = <&pm4125_l15>;
+		vdd-io-supply = <&pm4125_l15>;
+		qcom,battery-config = "1s";
+
+		#sound-dai-cells = <0>;
+	};
 };
 
 &pm4125_hs_in {
@@ -33,6 +152,16 @@ &pm4125_ss_in {
 	remote-endpoint = <&usb_qmpphy_out>;
 };
 
+&q6apmbedai {
+	#address-cells = <1>;
+	#size-cells = <0>;
+	dai@183 {
+		reg = <AIF_TDM_RX_2>;
+		clocks = <&q6prmcc LPASS_CLK_ID_QAIF_IF2_IBIT LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+		clock-names = "bclk";
+	};
+};
+
 &remoteproc_cdsp {
 	firmware-name = "qcom/shikra/cdsp.mbn";
 
@@ -52,6 +181,18 @@ &remoteproc_mpss {
 	status = "okay";
 };
 
+&rxmacro {
+	clocks = <&q6prmcc LPASS_CLK_ID_RX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&q6prmcc LPASS_CLK_ID_RX_CORE_NPL_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&vamacro>;
+
+	clock-names = "mclk",
+		      "npl",
+		      "fsgen";
+
+	status = "okay";
+};
+
 &sdhc_1 {
 	vmmc-supply = <&pm4125_l20>;
 	vqmmc-supply = <&pm4125_l14>;
@@ -109,3 +250,86 @@ &usb_2_hsphy {
 
 	status = "okay";
 };
+
+&spmi_bus {
+	pmic@0 {
+		pmic4125_codec: audio-codec@f000 {
+			compatible = "qcom,pm4125-codec";
+			reg = <0xf000>;
+			vdd-io-supply = <&pm4125_l15>;
+			vdd-cp-supply = <&pm4125_s1>;
+			vdd-pa-vpos-supply = <&pm4125_s1>;
+
+			vdd-mic-bias-supply = <&pm4125_l22>;
+			qcom,micbias1-microvolt = <1800000>;
+			qcom,micbias2-microvolt = <1800000>;
+			qcom,micbias3-microvolt = <1800000>;
+
+			qcom,rx-device = <&pm4125_rx>;
+			qcom,tx-device = <&pm4125_tx>;
+			#sound-dai-cells = <1>;
+
+			status = "okay";
+		};
+	};
+};
+
+&swr0 {
+	status = "okay";
+
+	pm4125_rx: codec@0,4 {
+		compatible = "sdw20217010c00";
+		reg = <0 4>;
+		qcom,rx-port-mapping = <1 2 3 4 5 >;
+	};
+};
+
+&swr1 {
+	status = "okay";
+
+	pm4125_tx: codec@0,3 {
+		compatible = "sdw20217010c00";
+		reg = <0 3>;
+		qcom,tx-port-mapping = <2 3>;
+	};
+};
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
+	i2s2_default: i2s2-default-active-state {
+		pins = "gpio100", "gpio101", "gpio102", "gpio103";
+		function = "i2s2";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	wsa8855_spkr_sd_n: wsa8855-spkr-sd-n-active-state {
+		pins = "gpio2";
+		function = "gpio";
+		drive-strength = <8>;
+		input-disable;
+		output-enable;
+	};
+};
+
+&vamacro {
+	pinctrl-0 = <&dmic01_default>, <&dmic23_default>;
+	pinctrl-names = "default";
+
+	clocks = <&q6prmcc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&q6prmcc LPASS_CLK_ID_TX_CORE_NPL_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+	clock-names = "mclk",
+		      "npl";
+
+	qcom,dmic-sample-rate = <4800000>;
+
+	status = "okay";
+};
+

-- 
2.34.1

