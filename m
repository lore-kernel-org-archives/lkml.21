Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070426;
	b=ZeUVSc2QMdfbpEMkQhEPM//Hf1weGvudahUG4PRizuHNd0iimuDG/b89Nk80EtizzGlj
	 Dqhxwb8bhp42zzdUr3d3CypB3yQO56LSsvkU2TFzcFSB0adrSzUtsAxRi122+wfVhyb7g
	 5kg2H+YNqk4sXzB0a596INXk//KTKRyLANLFB+mgyxkIeFE6W6qZJkTMeLpqwdyKNVzkw
	 6WMXcjwuF6xqXrkefancSHnWeLqjNjmGa32bxMTXz3i65cPDa5h/78quRdBxcbiSqgDiP
	 A4M4xZhrIEDFyY1YLQcKEApY97XjFIV1U7awxkSEM/7Uebt2enacmJPe8Y8xIjksiQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070426;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zKciRBG8vMB8TjrrOCArhZoM1ZxwjdFnPvheNg5F2i0=;
	b=TS6+CLbKzKNXGuRt7FNoz3o5XSYEO6oIRBEx12L2L8f1eb+eZ12uOM+GAasNKknEkChd
	 XXf5ltvJ0hoEuNh3rq/ZCmmeQl5FBrcwHyVN3Sr3EWxWm5VRCjUK39AbpS4SntVltA4Ol
	 b+HZG3hXEZTT8owxddeylGz+ns41vf4n/RawXdJxs08YAifjhdrwjiPiO4GSixWfg67Wu
	 IJQYbjSXgQl51aoIjjdjHu7YYp5Np7YJG3rdYHV/dYDqiMM4VrtVxz4qJ5YUjFLahpkyL
	 mESLI8FiziYAS/zKInDyGaMkmGikg+VzPu/7LE8li1FmQAv9TmbILRrpikxXd/SBBzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="mnyeh/9/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bJP0+1Wj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C16F606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C16F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mnyeh/9/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bJP0+1Wj
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58gYV3807191
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:13:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zKciRBG8vMB8TjrrOCArhZoM1ZxwjdFnPvheNg5F2i0=; b=mnyeh/9/03rtTALR
	ayWjlHfj+o++OJFCOVTTg0OiNEihVZaFY7u9hfNTWIaC8vn8TlZwrPD76OjPRlB3
	pNqzOR1DsLbXnuDewjOFKb8aMTZrI5VywB8iLCSfOoDKT//ndkRuYXQdg57ZYj9Z
	tTmkIBnsep6e07oNnG1mVEC/e1wG8tpxTQIJlRhlFeMITxBB3b1ygPMMJOQFWWUJ
	XUXIqLs5gTZtMvsV0NZzjzRE9xr11ieE+88O3tJpXB5U5Bfc4lR1oH7vUyckSgni
	3y8FQHQAIfarNb56pAKQuu/Gk0PR4TEBr31p/0STLUzQNyRumxEwCw9LZnCeZSMy
	uRGAPw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk60fq3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:13:45 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b930598cf0so3638267b3a.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:13:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797070424; x=1797675224; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zKciRBG8vMB8TjrrOCArhZoM1ZxwjdFnPvheNg5F2i0=;
        b=bJP0+1Wjm7MgNNI00YP4bVmA6jpDaxVRQLBMGll4t9IqMvg9scaFH6gP65YLAfkEQK
         l+ZuoxKSLp4bE9FmkW/sp3a0sBSurpul6jvV0XDCyaYDMj+U2CNH7K2qDyJXLP0dOI0N
         H3r83LdEC1wpaqDga7YWHbqD1kKw2AvK3qa3HyjfL4FtDkFlWZQLk9mK1N6I2b+4x8+M
         nj/t09TKv0MRnzPeO4028VnJlIJpKABGY2GxcYKCIGymwRrsf9vZL9GPEfoc5K3bxzyA
         jg4UhuouCa35Vb8EZf+wezzhYLOvAL1zzAgThXA9/vyNhOqso2ANQOL9h5zOb9ARSDe4
         HH0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070424; x=1797675224;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zKciRBG8vMB8TjrrOCArhZoM1ZxwjdFnPvheNg5F2i0=;
        b=ov/xRNLNxJwP94IZuVaQzYbqhbtD1WeifIp4N3uCuhrK3ibFvml0L15KgGf0eshtwc
         JfwV/dTNinw4TAUiSOVyRZLMqkQP1YOwj19kROQzGm2GeShC/xlm5LqB261DrWDh979s
         0j2nA9HPJ9QOAO+hkBdLhZFRXeMJiHctRWMmnVniKJI9gpEjP8TJ3xEpXy1SmKFEphoD
         IhxTGnGHcHHHkwcj3lCS8FtjJ65Qx7ar/dUl+qwtZbD38VpLOqah/U1WrJG/D4io1N7c
         z+YWshmfYiKQSP9qv/ezfRE9bAnKFRDlLdLMegYSV7PG9OFBt1geZ/c3QIlAcggkVQxC
         T9jw==
X-Forwarded-Encrypted: i=1; AL+hErHmV9DukJtHCSYrkJEhQa61kSYTDD9WlubwLWaUAidJCdzKb6lkDEi0xKykktpWDS4pxyIS+1GyreVqKUA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHY6x+FpK2xjZBlNvD9mo+BF2ZKPCcqqILGKY5hWO1pMafvGD7b
	vc9WwiJkw+t40GCm/MJxT9aB2CCqi4UCgK6kmGfO/SBPfIXylSiNQ8vGMv2CX+SnVi6a3fafbxv
	V1lWoVgP1VtGSC0GN1cFir2f0aPYPRnXXIc64Dutg7zO+LgXvW0GeSdrKIR8UK0KQcHjLtv4OE+
	8=
X-Gm-Gg: AZFdTZeNKeyizl9Hnt0l50QymGTO+Zut7AY/p8/21Omb7ocUHM0mzx0h5En85hOEuQ/
	Ws0uh5p0LUzJ9BTF2QLckZxfLf1QzwGW+68Z0OzCK82ELt/FzHpU8u2xckWz/Ewn7iBR/5fIkRP
	0aziWbJPCPJNl8pkXg/sc1tkTKYq/tzPEODwRo6N9vSSo6eUkMNr1vxehoarJjK3VzHGIJcvYsj
	cPzTj86KIuq/XKR5NUDL7/TwjoXK98S//jnB9ommnNZeowq8jF6FLnh/9rjuSwo+8E8hZpN2aKD
	V7XMYgfPGgXi6t0JY5SghpoZpuu4hPT+yFwhMyc8o24lgC6PWQzKjRCqtBxy2T3hLsvZAZdB7Nq
	GMvofLVGp/52kFkhb0vcO5c++DPZIqnoF7oOqiN5NRuVX/OoTWQpQvyCrM5s2MhPZILSqgX5V+c
	62M01Q7xXz/Un4FFjLHC3c
X-Received: by 2002:a17:90b:442d:b0:3b3:b632:7f1b with SMTP id 98e67ed59e1d1-3b8e9fe1ddemr316127a91.12.1797070424304;
        Sat, 12 Dec 2026 02:13:44 -0800 (PST)
X-Received: by 2002:a17:90b:442d:b0:3b3:b632:7f1b with SMTP id 98e67ed59e1d1-3b8e9fe1ddemr316116a91.12.1797070423871;
        Sat, 12 Dec 2026 02:13:43 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm6415564a91.2.2026.12.12.02.13.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:13:43 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 15:43:19 +0530
Subject: [PATCH v5 2/5] arm64: dts: qcom: shikra-cqm-evk: Enable sound card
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
Message-Id: <20261212-shikra_audio_dts-v5-2-169069ec1cd7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797070410; l=6058;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=NwG2hflS4cpposrCE8f470wM7L2rop5uSTahje1wXFc=;
 b=4+7xgKlzJXgyZgvf6f3v53kijouiCTmYDPg36IgGmNDXD9ODABqRbT8IFgOUYAhgMa96Hx75V
 3HPzXIk3XS6DhS1h6kJWaQBjOLDVQSwvaqJ9ocMtHRtc9IJeFWn9+Lb
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MCBTYWx0ZWRfX7+WoP5sZXAUG
 mR9/hDnA7wghadWdt1xoppztSyyy9nZYbFxFjkj0ykMCINBCAjPpTTxAP4LvbTT7BrMqjaxXrJ7
 aG3eU3IRl690aQhrXWrVHA3Sr9RQPq462x72yGErpZlKVLRQTpCbG0kAHhE3Kpj2cOVCZKp1dkb
 CDAQ044wFTXTBT/7MGdB+X1HnvILnanQCnaw07b+o28ID74qrOufQVz/OtPulHoAy1BD9oUgQPj
 CofRQyyT/DktYRcW0pVDPuiRCRmd5zVjR6f3RRSNuV/Rm/6Pj7sBb0+L+E+TQIlsEsYzcWWHJEt
 +wXibLIDtbh4LFxmkt6dfgp63XQFzbPWalzmHlD/cR2hRx+U+lFltuuoGx1W3+QcOwb/RBypQSn
 OcT2U3S4qhnyFCXyKd6nmmeX5/4x9DGG0bl4j25+eWuOaDaaY9gKsRqayZ9Xw5ACZZMDTUXtboU
 MZksud2CK9VYNs1ecIg==
X-Proofpoint-GUID: 2sr5cmhgO-lwvsjco5_hBxN9JWALdvJP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MCBTYWx0ZWRfX51SoicFVLMxG
 Ofw6ojoefOHK61sbuybKhhF8EmQZm0adSGydhRRAHNS1EjAUcCNnFmEIPI2nykSbzE9qE/BM203
 b9x4tKEG+HjKi4WWPI5BGToXAOQtuBg=
X-Proofpoint-ORIG-GUID: 2sr5cmhgO-lwvsjco5_hBxN9JWALdvJP
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1d1e59 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=fe-sOyn2LSJR1eIrEhIA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120040

Enable the sound card on the shikra-cqm-evk platform, including
the PM4125 (Rouleur) headset codec, WSA885x external speaker path,
and QAIF backend links.

Also enable the required LPASS macro and SoundWire nodes, along with
the necessary pinctrl configurations for DMIC and I2S interfaces.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts  | 196 +++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi |   5 +
 2 files changed, 201 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts b/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
index bde3b7d81ace..aaac14f43649 100644
--- a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
+++ b/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
@@ -23,12 +23,112 @@ aliases {
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
+
+	sound: sound {
+		compatible = "qcom,shikra-cqm-sndcard";
+		model = "shikra-cqm-evk";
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
+		pinctrl-0 = <&i2s2_default>, <&dmic_eldo_en_default>;
+		pinctrl-names = "default";
+
+		headset-capture-dai-link {
+			link-name = "Headphones Capture";
+
+			codec {
+				sound-dai = <&pmic4125_codec 1>,
+					    <&swr1 0>,
+					    <&vamacro 0>;
+			};
+
+			cpu {
+				sound-dai = <&qaif_cpu VA_CODEC_DMA_TX_1>;
+			};
+		};
+
+		headset-playback-dai-link {
+			link-name = "Headphones Playback";
+
+			codec {
+				sound-dai = <&pmic4125_codec 0>,
+					    <&swr0 0>,
+					    <&rxmacro 0>;
+			};
+
+			cpu {
+				sound-dai = <&qaif_cpu RX_CODEC_DMA_RX_1>;
+			};
+		};
+
+		wsa-speaker-dai-link {
+			link-name = "WSA Speaker Playback";
+
+			codec {
+				sound-dai = <&wsa8855>;
+				dai-tdm-slot-num = <2>;
+				dai-tdm-slot-width = <32>;
+				dai-tdm-slot-rx-mask = <1 1>;
+			};
+
+			cpu {
+				sound-dai = <&qaif_cpu AIF_TDM_RX_2>;
+				dai-tdm-slot-num = <2>;
+				dai-tdm-slot-width = <32>;
+				dai-tdm-slot-rx-mask = <1 1>;
+				dai-tdm-slot-tx-mask = <1 1>;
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
+				sound-dai = <&qaif_cpu VA_CODEC_DMA_TX_0>;
+			};
+		};
+	};
 };
 
 &audiocorecc {
 	status = "okay";
 };
 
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
+};
+
 &pm4125_hs_in {
 	remote-endpoint = <&usb_1_dwc3_hs>;
 };
@@ -37,6 +137,20 @@ &pm4125_ss_in {
 	remote-endpoint = <&usb_qmpphy_out>;
 };
 
+&qaif_cpu {
+	status = "okay";
+
+	aif@b5 {
+		reg = <AIF_TDM_RX_2>;
+		dai-format = "dsp_a";
+		dai-tdm-slot-width = <32>;
+		dai-tdm-slot-num = <2>;
+		dai-tdm-slot-rx-mask = <1 1>;
+		dai-tdm-slot-tx-mask = <1 1>;
+		qcom,qaif-aif-lane-map = <1 0>;
+	};
+};
+
 &remoteproc_cdsp {
 	firmware-name = "qcom/shikra/cdsp.mbn";
 
@@ -56,6 +170,10 @@ &remoteproc_mpss {
 	status = "okay";
 };
 
+&rxmacro {
+	status = "okay";
+};
+
 &sdhc_1 {
 	vmmc-supply = <&pm4125_l20>;
 	vqmmc-supply = <&pm4125_l14>;
@@ -113,3 +231,81 @@ &usb_2_hsphy {
 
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
+		qcom,rx-port-mapping = <1 2 3 4 5>;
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
+		output-high;
+		bias-disable;
+	};
+
+	wsa8855_spkr_sd_n: wsa8855-spkr-sd-n-active-state {
+		pins = "gpio2";
+		function = "gpio";
+		input-disable;
+		output-enable;
+	};
+};
+
+&vamacro {
+	pinctrl-0 = <&dmic01_default>, <&dmic23_default>;
+	pinctrl-names = "default";
+
+	qcom,dmic-sample-rate = <4800000>;
+
+	status = "okay";
+};
+
diff --git a/arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi b/arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi
index 5668018c9312..0123aa88c901 100644
--- a/arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi
@@ -256,6 +256,11 @@ &rpm_requests {
 	regulators {
 		compatible = "qcom,rpm-pm2250-regulators";
 
+		pm4125_s1: s1 {
+			regulator-min-microvolt = <1396000>;
+			regulator-max-microvolt = <1396000>;
+		};
+
 		pm4125_s2: s2 {
 			regulator-min-microvolt = <1000000>;
 			regulator-max-microvolt = <1200000>;

-- 
2.34.1

