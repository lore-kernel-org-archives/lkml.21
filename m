Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525217;
	b=SIKFmFc+pTfhyJxLoWoY9WcXPdCcrQxuixYSVPp9tGz69NjLks+/CMXZZGI+ks8nqp3E
	 jfYS5Wwl2GxaKSprDN+ZSOAUNRowRGvwzVEAn5oSeDWvHe4kBh36WgdOlJoIM6Hvv8NYz
	 tyKqanO2m6fpvVgKHQn2mbIZW5csFTwJrmgptVVqFtyAS3iISQAJ79O5HGHPmxMRjFa/u
	 Vqh+pKslGZBJzXspqV9z00scfzge0sSI6A1XG3aXgmyV/TIZr1PzaMxJx53aEdxLRASTE
	 R/F8/JO1kOkDv8o1g9zP4YzbuUwYIqU6n9dHoQLyztlsrUaiy+WuEMcvpvIxLvcGNDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525217;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4DWaivb5R1MktimTTyCSbwqHxGguFoCECWh2utnbxzM=;
	b=KF53ZAzeVc332teqHPKeRYHUBOHRoGlxKk7djCDpttL1py9OKDKOQ1/zgqRLDQIuSzyp
	 Sjbkvsr5PMTMFus9yR+E/JZ8pbvlFOwfQGl5wfxCoJZMaLCwifQVrpq/r18m/StwR7yp6
	 MrZqGUVchQxkCc/2FGE2mWJUIjHeAE05pR0PqHnvHe4EeqFdG9oGvhv53ciQqQJ4VeZIx
	 VOSDeMmo/mJgvjdNAAhSSoq9XWznfH4RCCPsZp//3g4ND65beM/mN+7oKTgZEOqWSxXnf
	 U5SVfo8XaIOOatbcWy0G18NwOBiW1ppGqf63ZLODOBW/GFFiycX+e8b/Jo12lkdCkXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J5KNsS80;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OpcrrSmq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13014606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13014606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J5KNsS80;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OpcrrSmq
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFchFs2503889
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:33:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4DWaivb5R1MktimTTyCSbwqHxGguFoCECWh2utnbxzM=; b=J5KNsS80oW6sb19H
	rHqzeVRREev5hUIJftwhbUhp8re0mpmvutVIx1t6ONOy2aX5YhNmULPhK8M/acq5
	4jq7zaiWEw9V9klUr+vL3ovruFOJCCWpFb+E6ZAm0dDzHHN1HHNFmtGtCFGiJi/X
	QhI0n5iISCciJj23pyh9JCQeNpTIEm8SpoVOzvRSxs8pJL8T7e4mBYXxT/LttfzQ
	G5/smspQ02qhrK9UA7IjJNwXrPFV628zNtc4VRt//vv2K/rVw/k0fNlWo6SF/1f3
	wpUGatS8a55WH/SiKirLOVlxZSW0kgwT547TlVYyCycIK3Zabv+PVPS2ul/rzoEG
	9oMZqg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxtjud-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:33:35 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b959e3574aso762719a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797525214; x=1798130014; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4DWaivb5R1MktimTTyCSbwqHxGguFoCECWh2utnbxzM=;
        b=OpcrrSmqLtowzP/VV+2pD5p8GVvXFnvXZQjtIsOPXhWqqSSu3TdekL/neGi/G6oZ7d
         L9cOwI+jBA1wNlvb6zjFiuA07k5xhPov6Dfq6o+sT8+enDPd+4QTVe4k47luT3dUcs1M
         aYhKmk5yVYs9S56sQ5CMOBzMNnTxr15425B2k9vjWD1SfzAL86gkDKEIZSehkcCdQheR
         N1WtB4FWhJ8iv6wclVj0EqUT4Vj975EXxtbSU+9HoOwgbRUQRxDFb+g6A4USZIXzO1tP
         e840hQzjRDOQCyNMI0HaGsG6nUsxMUEsNbIheaLws2i9M8LCj8jtRMhG9uGYmjsfbYfo
         Lgug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525214; x=1798130014;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4DWaivb5R1MktimTTyCSbwqHxGguFoCECWh2utnbxzM=;
        b=zA3x8UojfvB39mNHLzCWvCuD8+fKjGq++6zIx6I5JZoTXEGXwu0c6Sf1tbhZBlIbG3
         kUEzCR8GoeAbjCItN4UVw20TjBNLdACFQlfTV6Ab5ShEVmrgCUe/OpBBJ+No1gquItsD
         E4j0/25PGJsr1CaFI0MVMz8DiyCMISDQ1MBSpcZ0QpmHkMhOmnWChi1BduQ8HanMEW2E
         AYJ2yvC3aj4+qJHPpe96ygFbA98deDqGbHR6lA5CPhBZaEwgtRbSAmyiD/ZjCliiXEjx
         6Yokm6iPw+14+C2qDWwP8Bb+MgHUlXhz5FUfYEuw3zIUW7IOzhzxFay7gcH6poiOB3wB
         62lQ==
X-Forwarded-Encrypted: i=1; AL+hErE6T6V6Rty+6+jiyMhZp+rCXYpUkbx1rW9ClWkoQu/UbNI3FkH1kH0vAoGPJ42aCg7ZteDr8xdzRhI5BkM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNlr3kigBA0NAKByo+U+eaiH12M5Q/VO1hBLZeCkMBBiQhG3C4
	vqU6Qv80cgF9T/tLtivKTQDJAVac63Sk4llE1KKzjymBHKoiaTMhsPEVeY+BCIdlBzBqDQ2r3ux
	2AkyNDUp0PiuCefX3jnNRxTvLFBEhDC9cIIT0nooQPsLaQ8rEA+z5h5agIVSEfWwXdLc=
X-Gm-Gg: AZFdTZd8WY6p9kmUD4P0/UjBM9O48nQ3Hvt3oweCdn/aVPPlCVYxiUW5rwdVq9f/iM8
	AM9WikqlK2pGJykLRb2gJNAQMI7ZcmG+UInRLMA/geLUyveIfGx1P9nftf8o1cDYHEP7HOl5X8s
	OpdWsY70vLcUeQfSfLo0JubH3HN0EZf4rvVM3MJq0cf4ZefktvMKWTQrFGik7nj+29PT/uBE2rs
	dsDGhogYUhv/Kaw1+9gVx/tupiwjs8/tRxmZbhfg0Nfgpqb6vTMNc7hGxguLE95wo9rLrkMSZZr
	pIfSKopqImrUQlc3LDM7XVzZc/1FdeTKc2OzUyUsFN1qYOPUdPv2JfCQ7QcD1CyM+jWefWV+0PV
	F6sjyBgrWLisq3eBIypOBvWVvoc2EmiaZbfq1Su/saKdj/MN1Y6trMfRhE+717bm9qZQ32KzDnj
	28qLcb4OvIyCNyfmtQCvES
X-Received: by 2002:a17:90a:910:b0:3b9:7033:7df1 with SMTP id 98e67ed59e1d1-3b970337f84mr1329242a91.57.1797525213685;
        Thu, 17 Dec 2026 08:33:33 -0800 (PST)
X-Received: by 2002:a17:90a:910:b0:3b9:7033:7df1 with SMTP id 98e67ed59e1d1-3b970337f84mr1329215a91.57.1797525213066;
        Thu, 17 Dec 2026 08:33:33 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2f7dsm8976692b3a.29.2026.12.17.08.33.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:33:32 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 22:02:53 +0530
Subject: [PATCH v6 2/5] arm64: dts: qcom: shikra-cqm-evk: Enable sound card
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
Message-Id: <20261217-shikra_audio_dts-v6-2-d316a60a2e4e@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797525201; l=6460;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=pab2kyL5gkgro0RsS+TytGE0fzyAd5vV6yhxPnlOu/c=;
 b=mG+E8PAHPBZxBny4RLOTpjh9TOkIAplqL4wnNBDSEAuWTg1z3miSLY3g8fovjTfNblNMH6UJa
 u9qvD3L5PeLDkuZCYi9ge5orV2adrgcM714QfCR+3p5exCJflNYXZUz
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b240edf cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=n6i4yWad4xoEpaPAKHgA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: -KtUFHI99HIRcrscuGSKU2eUSjYae-nS
X-Proofpoint-GUID: -KtUFHI99HIRcrscuGSKU2eUSjYae-nS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX+v5BOalbAhug
 880GDJyHaln3lxmkRVe+14+JNQQ6grRIMc6EpTKEqu8u+9/qP/G9S3C9QB5FwJLJMgP0Wtzehow
 nhVcgom5IeLTPT/smAbOYzd1kqpzE6nSto5TewrKU+JCfkFvRqUu+8r/mUuZ2+8FmAqUOQCINNl
 rluBijhwl2VaOSzUwnoLeFxehgrX1GwyWKFSPX23Wtbq4hpEzQsdMIJ3QyftkzKOkkxJrt0M8qo
 DH79yVUOXeuhMm35bwp4TJJA4JoJ4lM0XUOkWHARCAZ82HN4uvzixqUQ7QDUSgibgNVvVY1umF8
 GY+AD4w1Q9g4+se/ABSvXcnUX3ZZGaQ7w6vguEILwK8N0dT7sqpavMHErK0M9HlgqpTYI8KYxR0
 plBe3yajvyuxgW/9sz8DezuFikbu3PQ7xHHegyw4/QpnZ61q97IO3vYF5/EdAhAtVYdCTb4icp7
 zNHyM43tg07DT1tfn9w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfXzmO/YJCyvXwS
 LVTvm3uVXnePQFlYmpKNe8V66kpXMatgWWhrYoNQifDkUfi7E/d662d/7FflNsVLoqd4rHb6mDW
 ib5ROp2npAYyEE7C1naM3u6NQj4+ICI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170065

Enable the sound card on the shikra-cqm-evk platform, including
the PM4125 (Rouleur) headset codec, WSA885x external speaker path,
and QAIF backend links.

Also enable the required LPASS macro and SoundWire nodes, along with
the necessary pinctrl configurations for DMIC and I2S interfaces.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts  | 206 +++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi |   5 +
 2 files changed, 211 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts b/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
index bde3b7d81ace..b76f4283e89b 100644
--- a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
+++ b/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
@@ -23,12 +23,125 @@ aliases {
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
+		pinctrl-0 = <&i2s2_default>;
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
@@ -37,6 +150,36 @@ &pm4125_ss_in {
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
+&qaif_cpu {
+	status = "okay";
+
+	aif@b7 {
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
 
@@ -56,6 +199,10 @@ &remoteproc_mpss {
 	status = "okay";
 };
 
+&rxmacro {
+	status = "okay";
+};
+
 &sdhc_1 {
 	vmmc-supply = <&pm4125_l20>;
 	vqmmc-supply = <&pm4125_l14>;
@@ -79,6 +226,55 @@ &sdhc_2 {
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
+		output-high;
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
@@ -113,3 +309,13 @@ &usb_2_hsphy {
 
 	status = "okay";
 };
+
+&vamacro {
+	pinctrl-0 = <&dmic01_default>, <&dmic23_default>;
+	pinctrl-names = "default";
+
+	vdd-micb-supply = <&dmic_eldo>;
+	qcom,dmic-sample-rate = <4800000>;
+
+	status = "okay";
+};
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

