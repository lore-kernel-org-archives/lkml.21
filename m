Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525220;
	b=QXSc0mfnv+ez4ul6m9ySz+ywde7G5bIqjlVDcCIhv3fQvV3G0CGxDa6dgqrtmhUnMQa1
	 JJLq3VokP3YSEPG8E3/i4lhzINiNyzqXMSUtcIyxc7NRXapzGui1Jq6tZygYl4vTrRYXE
	 FcVDI29siBYyEPYIousMhEgNCnqlO3K79IS3ruUo1QRqhITH5vk54zYigkrsTBsAyFqCm
	 vNKFBvJTvBg1oSq+fyHot3UV0GSCtG1H6jM/9S7PxeiQVO7AkHeMe7OwFQSMsfw2r3CD9
	 ChB+y7LxB3DN00qWt4188GkaTWyLi4j1ldCdmyVTbspaYVirUvaFCjuPSDl5mNU20Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525220;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=x/eGzOb/AochZpMu73LXwE00+ShDmHxK9xvVhWxNtVs=;
	b=z099Q1Ki8sY2IVYztyY5Fq28YRzOhovri55XxOsFFs9+czglvLE2ZNBXXcSLIQpyJ+TV
	 0H4iZgP25mEbnx7cC36Q8EmJzi/3RNfizAh9qyiGTWzz8NW3Q4txonaa4gXIXIjM5mRss
	 9nXNJTc78iVzM8esQdPg15T3Uy62SJieGqixaK9pGSAg2nFPnA5f03r8YWit0WB5qswNz
	 udNd6oHHBkgLTK3560y5yFbrQXE70mv4JeE562+LZ8BApibWQcizLfSkm6xG8gj1toYeW
	 6z0Wv+TDMVks2RTIqhxt577m9WMhg3mO6hO6mKKARP7FFdDhZiE5jO6kkxu/NzMLwCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NysixreF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gndnPYl3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C5B606A336
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1C5B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NysixreF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gndnPYl3
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFciZR463757
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:33:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x/eGzOb/AochZpMu73LXwE00+ShDmHxK9xvVhWxNtVs=; b=NysixreFPbW6B9ML
	q6stCEwpSiKCK1dcaO1XfhmzuO0DaN0aJdaaMt96/K1YMLsi6kBAqVE8iKbL1gDG
	9YzlaqtRJfBnVnBIt4yaLWPf8fmsYVsx2sqlu1YlQ1gT0gwq20qdKaveU3fRx+2b
	qXOWtJO7BevajS6Ae84q6G9bORBiImvCizKHeMmT7jLtt4dw1H3wXy+GncjQO/4s
	cKtXPAtUl+g3tO33VvnZMdAimTZmUSQ4cdaUGIVrmEGDMxVNHUvyJxP3Q+3otdch
	Uj0fT9IKG7Cj5XR/Mi8I/2D1hDGlCysIy5SggcojeJB0lcTnB69cKJlwrJojOm13
	NCAY0Q==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce9kw9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:33:38 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso888935a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797525218; x=1798130018; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x/eGzOb/AochZpMu73LXwE00+ShDmHxK9xvVhWxNtVs=;
        b=gndnPYl3v1v3BYoTqP/ExFGNqFHXHjdbQCDvkpdBJAAWjcmF+HlJeaWKLWGMCuJUdH
         ka2byRAGHCAifzjsybJLCP54vfIs7gBOqo6RkOijKmXNWZZceQ6XKWpUL96CzOBMc9jj
         kyU0M4Oi71jvXm9PI5Uv+g4Hkv8v+fK+Nl7At4Qti0b+AFesKpJCI9BbwcIVDtYSVhTz
         O8WoFr8eJHK6B9I4ocZ/PJXCcztJikv37keJLJAlQ3qOrgGGq8bc+K85QtJ3vRQsqFeo
         9uuGeOe2Y0lzJQgkJu/FiIVyHgz6pil0y10lU8u3ATpGLy2VFdo8H6SQw1e31t5uMKk5
         7l3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525218; x=1798130018;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x/eGzOb/AochZpMu73LXwE00+ShDmHxK9xvVhWxNtVs=;
        b=H7LZLxObUeeqaRZDILQXE0gIOSulrISrh0Ha9rT8WExEzwxg077OwqrFQw7VBA1Y2O
         jNkRoj6ryj7oCu+33VfBdS2xbtJmU0/xmyxUT8IUJkyW73mdtPd/4WJ6u6XstVHexeLS
         gVtytZJEzrG/Fe+n7f3dA3Cw+anaT+g1r70gXpbZqQsyUHB/rmfRRz5c3Oe8C1232p2G
         G+zbThhkoR/zaPtiHNqpmkVE+n3oudurp5LN3uWONYU4HmazgM/mEjWoiO+kR8BCMrKO
         pLk43yKa8WiWSzuR0MAvj13Z6VwxFY3eMGp1XB28/0u8wkdbsx56PKISVuBl8UvPowzK
         /4MA==
X-Forwarded-Encrypted: i=1; AL+hErFqxsr1xB+DTiJychaAKF9IKk6pc2Nz6TKsexk1ERmXkLNRfNqXoK1VCe9CDruLVVEBJPlfIZbRRO4YuXg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyXBgDI+o62s7AueQY/nx4nVaXqTlTqeH0ewuLZjSUSSgLSm2S
	QFamPtOJeZUsL9xQdYhC3vBN+wX0k9we/CM0dCR0N7i+N64jrpQRPuydijs86eC2698yUmjunFF
	U1w6YOPwKp8N6MfPQjK3jC1TFyh9FXalcckNPHEtsV9bEnq5sRTqx4OYmVnjSkLi24uo=
X-Gm-Gg: AZFdTZe2sGrfh6fnEt6rFst/CzGTsgg8im37tzqZIl7iKCSl+M8SH/kdNRujLpWa1iZ
	N9WiW9QGGINFtBkZlQZyQDpSFVQBHPnCgwvsiCepzT2FHSwdlVIu2WgLbscr8Hk0xgmebN6Jh+s
	uFQ/qx1FLi14pv7Q9E/rIlsDLPJxDnG5UpYVLAk5cfjMvxRkE4t8mY3esJirNMxPy4jDrp2wxYt
	ILN+Z3G2K5vPvUANHgODH4ulfZUG/S0yyQzpf8rLZkm3zLmgIUlx0YbE5kzZte0+U4PW1pJ+KXq
	EcOwMi9dJjU4Hv8ztIO3a8YGU5/ogVBM+bJXcXgimWv8249O97anhQWjza0LzzQDBOUGOUu0Zaf
	36BB0KDPS8ojeXNN8bFOAHtQoThQEpWH6Bq404VJNk31u4Nrjgd073qlQzNszAMlMrlKC1jzi3P
	+eO0Ti5Y8nVImfQsOhd5kC
X-Received: by 2002:a17:90a:d2c8:b0:3b9:4632:acb4 with SMTP id 98e67ed59e1d1-3b970174349mr1779540a91.27.1797525217525;
        Thu, 17 Dec 2026 08:33:37 -0800 (PST)
X-Received: by 2002:a17:90a:d2c8:b0:3b9:4632:acb4 with SMTP id 98e67ed59e1d1-3b970174349mr1779508a91.27.1797525216828;
        Thu, 17 Dec 2026 08:33:36 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2f7dsm8976692b3a.29.2026.12.17.08.33.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:33:36 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 22:02:54 +0530
Subject: [PATCH v6 3/5] arm64: dts: qcom: shikra-cqs-evk: Enable sound card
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
Message-Id: <20261217-shikra_audio_dts-v6-3-d316a60a2e4e@oss.qualcomm.com>
References: <20261217-shikra_audio_dts-v6-0-d316a60a2e4e@oss.qualcomm.com>
In-Reply-To: <20261217-shikra_audio_dts-v6-0-d316a60a2e4e@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797525201; l=6434;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=WMhduKFiwUJ0wjfX7I5JPFSCIyueRvIRzWhvbFSSDZA=;
 b=i+TbbXnSkxAeGK5fCQufHV4TlbbfITdXz54aYsWOhnO19YjYSNagKrGsRJ7+TTtZA0i8Ihyrd
 prq99ean1VfDdmtY5g7zk6MXbYzVr9OlZ2O3wSkFYrxWlsaQn2Izsyd
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b240ee2 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=iETtpjqIYf2pE8itLM8A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: YPNxpxITWX4vEjd32bM56xwWlOZfzoUT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX++d/cInYouCv
 hQlcrf1zv3WGfuVNiRGlAbL8oi7pKMQ6LrZZljEusX26zOMFWwGfmBWZAa9NDwreTWhksYJayBx
 UghVr9JhTeNQgQY19+BYxB2OT4s2P8Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX6pTKMQkCE5FC
 c8YAZqMUn0SKzuBXO+ifWYrQGluio7CF5UCgAaeer0VeKeSBbl2xH5AUt9cSS6sFfuJqqNCkykw
 rXP/SK7Y5VxYDgf+ZfDY3UO6DZM4AjOMNODvbrvtQLRUaiweBU90fBRG32SGokLCxWLuy+mOpou
 GM1ivutlWMPOBsJwpt65SmWkoe9KcUUz5lrHYUWYy0LGWzKiHCItPAw6OqQokIcmC1LzyocYadn
 h+ByILhXG0RqYD5Tqe/kBdTo9ehXGT6TUcEW8oUP5hJ6B5wPifUqUk/mJIUrI7xhJ9rvfJpF/oa
 Ro60qwkxI7RQttVM4MemdUc4FK3yjQOXTs5Ln30TbntsE3b8s2VBwdvLpMAaMb5U8NSQLEFyZG6
 znUEwdIaJvY74vPY7Y7rSDun8pbaQI7nPnqgPsqxx82QGT1GIC+RUZJQFSplTKyW1e54lCgcoEJ
 yTQ4N1GzwrxFlenY+rQ==
X-Proofpoint-GUID: YPNxpxITWX4vEjd32bM56xwWlOZfzoUT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170065

Enable the sound card on the shikra-cqs-evk platform,  including
the PM4125 (Rouleur) headset codec, WSA885x speaker amp.

Also enable the required LPASS macro and SoundWire nodes, along with
the necessary pinctrl configurations for DMIC and I2S interfaces.

Also enable the required LPASS macro along with the necessary
pinctrl configurations for DMIC and I2S interfaces.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts | 235 ++++++++++++++++++++++++++++
 1 file changed, 235 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts b/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
index 2ded25c4304e..0d43901155eb 100644
--- a/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
+++ b/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
@@ -23,6 +23,139 @@ aliases {
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
+
+	dmic_eldo: regulator-dmic-eldo {
+		compatible = "regulator-fixed";
+		regulator-name = "dmic-eldo";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+
+		gpio = <&tlmm 71 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		pinctrl-0 = <&dmic_eldo_en_default>;
+		pinctrl-names = "default";
+	};
+
+	sound {
+		compatible = "qcom,shikra-cqs-sndcard";
+		model = "shikra-cqs-evk";
+
+		pinctrl-0 = <&i2s2_default>;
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
+		headset-capture-dai-link {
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
+		headset-playback-dai-link {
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
+				dai-tdm-slot-tx-mask = <1 1>;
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
@@ -33,6 +166,33 @@ &pm4125_ss_in {
 	remote-endpoint = <&usb_qmpphy_out>;
 };
 
+&pmic4125_codec {
+	vdd-io-supply = <&pm4125_l15>;
+	vdd-cp-supply = <&pm4125_s1>;
+	vdd-pa-vpos-supply = <&pm4125_s1>;
+
+	vdd-mic-bias-supply = <&pm4125_l22>;
+	qcom,micbias1-microvolt = <1800000>;
+	qcom,micbias2-microvolt = <1800000>;
+	qcom,micbias3-microvolt = <1800000>;
+
+	qcom,rx-device = <&pm4125_rx>;
+	qcom,tx-device = <&pm4125_tx>;
+
+	status = "okay";
+};
+
+&q6apmbedai {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	dai@b7 {
+		reg = <AIF_TDM_RX_2>;
+		clocks = <&q6prmcc LPASS_CLK_ID_QAIF_IF2_IBIT LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+		clock-names = "bclk";
+	};
+};
+
 &remoteproc_cdsp {
 	firmware-name = "qcom/shikra/cdsp.mbn";
 
@@ -52,6 +212,18 @@ &remoteproc_mpss {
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
@@ -75,6 +247,54 @@ &sdhc_2 {
 	status = "okay";
 };
 
+&swr0 {
+	status = "okay";
+
+	/*
+	 * PM4125 RX Port 1 (HPH_L/R)    <=> SWR0 Port 1 (HPH_L/R)
+	 * PM4125 RX Port 2 (COMP_L/R)   <=> SWR0 Port 3 (COMP_L/R)
+	 */
+	pm4125_rx: codec@0,4 {
+		compatible = "sdw20217010c00";
+		reg = <0 4>;
+		qcom,rx-port-mapping = <1 3>;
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
+	dmic_eldo_en_default: dmic-eldo-en-state {
+		pins = "gpio71";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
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
+		bias-disable;
+		output-enable;
+	};
+};
+
 &usb_1 {
 	dr_mode = "otg";
 };
@@ -109,3 +329,18 @@ &usb_2_hsphy {
 
 	status = "okay";
 };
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
+	vdd-micb-supply = <&dmic_eldo>;
+	qcom,dmic-sample-rate = <4800000>;
+
+	status = "okay";
+};

-- 
2.34.1

