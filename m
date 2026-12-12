Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070422;
	b=VC3uCIRp4vWEpmakrx4u/nfQfNpyy2G9rwydhMnc4R7tIsS//XqRemSuABS9SSVKNmZq
	 DqOdUtyTmyYkrW+IZqkxE1BTxbZqcZ9DyIWs2Yf8uoYLSGyrMC9JaDwAw43yu9Ub+qiUk
	 qxYQIXvD6HNT2AuathKo7E+fG1miPWsGhpsGWU7apRt1so9ETXWvFQtiqAUKueKgv4JEc
	 F+ITXQ1uIO91VoCx1x84U7zFjLUODjk1Xza88pk85mfvn31rv12BkpyDemPMQgvZCJW6G
	 XlzXaxEuzNUseb87g+P7n1/w3TH0cye9D67bpcHmUl9WRLxGkMalylrjGTeEmz09tGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070422;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iyIejLx42jtHrTGMWMsv0wvTXx4dmtogRYCUSXI9Nvw=;
	b=e9NQOSdCdOise+qavDhz9A9EdUrMIZHcIvIMai3txE+bXz4OcX8ph1QK7w5QgGhPGcuf
	 07MCcVRsmQnFeYn4YxsD6+85qEq4UAJRU9KjMP3POa8JGam/5YTTtlg1A3d4ADvU1DQXf
	 +0Xwn068vkg4KA2Sofo+GuzTOjOCYVnBCPUeJlp9XjT7iAcMvSJdvMzrb4TD4iFIIsW/8
	 cEVQGuGoXEZcnluL1QZozc9yj28sj5epE5DOkUdi99JSySIm8F5OnqPVpoLiW7XPEGhBf
	 tKuwX/rmTXVZda6lWseTpHrDVbSNoIGQzuppm8w8MQWsRFc06Zt9DS3pkPI5cPe+dWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZNEnbPcX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GL3WA+o6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7352606A336
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:13:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7352606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZNEnbPcX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GL3WA+o6
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58eoX734320
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:13:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iyIejLx42jtHrTGMWMsv0wvTXx4dmtogRYCUSXI9Nvw=; b=ZNEnbPcXjA+Txhmz
	mm57Hu8V5SnKjPrlhtc0krJc97iEGutsNDn68VKMnzscymHAs6VDsRynQ6CNMrRF
	BmNA39rz9QFZS7fXiLaQ3fdwh8LMnr7WQPTjqjpcmgbfbqV7Uo46Yd8lqeVzzusU
	EkLXEJU9KozMYZMrXeSssF8IVBgSWeaCYJemfLsLNubMuRL0XDj5M7mrokJfzz1r
	S4ntZwI8C/E9sN5y2kxOgCu1n5ju3QlePxBurfz6httQ79jc6GMgHK/aUkgxW7PB
	iSYi07cjn/pOAVWaInmo+hkDGDhVBJEvelILhyGeEWgywb+11C+/sCfXAXl7c7Sh
	OBPz9A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqrgfb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:13:40 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso1208018a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:13:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797070420; x=1797675220; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iyIejLx42jtHrTGMWMsv0wvTXx4dmtogRYCUSXI9Nvw=;
        b=GL3WA+o6hcvuh39hNXKEE/tY4hCIsdzwQV5FckPVI/QM3/j7UM/sFexbhz9nZPZql8
         epXM54i1e5tM8+hiO1SJUBZDLys0TbfBgjEtj7Pl+DHXMNPFQqXb8pJfELrPpvbw+IP9
         BouU3bo6GQmAt8UeLbTifIJZHsu3LoXmchBfWcnFY2h9KQDE1gbJZ3gjaG/oNYb5+VHP
         SQxu3wozArz0ykBvNggx4Q2LV21fIK+wMrtRwlyI/IQYzmUQ1WuAd6CKww67ffU7xdea
         pKYzSWoBKA0Gr/tsJveEd//gOw6ZuFHptnYib7DX0IX0r0PVYJeIS9tbY9M2B6oXwo2/
         sFWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070420; x=1797675220;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iyIejLx42jtHrTGMWMsv0wvTXx4dmtogRYCUSXI9Nvw=;
        b=jRCItByU8aphVvpi+C4ngF+ZsvkkfFRTs8e971Yq9v1DdL73/iLnRWTW0H7cjroq+4
         tHSYkWBmfiva2TWInxdnmSgo/tqWBc/H1szDZ49wt+XZeTc13IfI7gV6KbIIQQcfDJVx
         Mia2pH7hv3IbMLZ13FWAq0RjW2ga6VBjJx8fBIUfUoqi6E+wI3dpApzCd3Qv61eWUb1c
         lsvWJBAXJp+yjTMG5QCHvunG2wPjbrHJ4BvtkbvD8q3GpPIekZmBkE85DCuHIoK7gD7J
         jnzOC0egf5SQE8EVRmO8Va+PtUYfP8gv4vqfYwDPPpZAdLEb9WXm5FnMqfsyElyGHtQL
         ctDg==
X-Forwarded-Encrypted: i=1; AL+hErHci+Aww9nL1++Nh45nkCdrQ5yJx3bZvqYHyCX4N/jMrYXAl7urrvw3Y5b3rwbz3bGcepMKq2YO9E/Ywvk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7UAe5wcPrJxOp9r171IEh3SXfhadblc8OexXwtMI/RDjl4W2z
	8XjokPBgyKvBEKY3LNKgLmFl0uTP0PM3oEAArTYKr7lg4dQvSUaksk7nqxnzdijxHnSXLv1Ifmy
	G7TGLSTTLNHKjpLSsy3JYo5x75HUk4GMMUP8SI+ZJ691VpZxMpaHy15RiScRsOTZKURM=
X-Gm-Gg: AZFdTZcGDftIxr1brsK/qHiflLegBdbtfhkzrwaazxyadR27XmQFXlNBEk73XNoGdx4
	qccDUYqwY1ve9YSZhgfF6iQhbOKDIqIE7Cd7HFqFGdQZQBNn5cJDawnueI2lx3T2HSQLn7fPRka
	R4LGbwyWTgm5r6u9Kv32iCpJmfJg9m9cMioK8ln7BMGouSK/aR0g0TutfPw9N2s4evOfQnSSpIY
	I5e0pofVFei1sMcvEQLICA+/g9TwhkQ5hvXl7BExkXtZI00QKwZwQjwP0GP+OlaeXn5P3VmLC9a
	GtwoXjlvIwejioND3aS0vQHS/mt22ypKc1e6ZaAJ8ng3DZlMtNEwsc5WPQkLu6tzohTw0junMT2
	0C399mxR8AF43de6IbQVR/5AEMwJ/Lx0AJQSaSWmwT+fMpGXrSD9eFFLcwMCT//MAEDgMlluH1y
	Tq5zz8t7EFOQh2ifwJGJLG
X-Received: by 2002:a17:90b:3944:b0:3b4:1926:9eb5 with SMTP id 98e67ed59e1d1-3b8e064f30fmr897118a91.10.1797070420055;
        Sat, 12 Dec 2026 02:13:40 -0800 (PST)
X-Received: by 2002:a17:90b:3944:b0:3b4:1926:9eb5 with SMTP id 98e67ed59e1d1-3b8e064f30fmr897099a91.10.1797070419593;
        Sat, 12 Dec 2026 02:13:39 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm6415564a91.2.2026.12.12.02.13.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:13:39 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 15:43:18 +0530
Subject: [PATCH v5 1/5] arm64: dts: qcom: shikra: Add soundwire and macro
 nodes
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
Message-Id: <20261212-shikra_audio_dts-v5-1-169069ec1cd7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797070410; l=5549;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=/BjyauGsiZRo6WG8KHVyk00eGaLQs7FPrFW1yvoZOUU=;
 b=+Khlq3Gy9HHH5y51Rqr9ssFnImkTkTXQY0y6tXl5Peb9Ob2e9DVM2MRMy+qiYf4cBgg+B37J4
 uHjErFomYvRBNSYJxZkTdxNCTGy0cvYeUBGV9heweR8PWXSWAp64Ui7
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-GUID: crO91_JY4ThG6BonhV69XAP-ocVaHM2F
X-Proofpoint-ORIG-GUID: crO91_JY4ThG6BonhV69XAP-ocVaHM2F
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1d1e54 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=SBFx_aHcOOkmsUdThYYA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MCBTYWx0ZWRfX9oXxTsOxeX1Q
 lofEVEV9TKxwANQRrj5+7JGO+Qq1f1EcLjLTc0ExLra0F3St0CVHjz9zEAWywnaOk/qYH/OG3I3
 RqXoPBD9SZ9NLEz562IaUbaIdfohBNE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MCBTYWx0ZWRfX9JtCiMwEnHYa
 7YEenVe+qc1vZm6YdI6hl+cyD/4/qb0cps+OZG/ydRG3avCnkJTrEvYIPxDHRVdzaqqnwO+kUnP
 VNnkBmH/GtGScaDz+NZRG6Dn0EeYHutEzBaj7AZ3qOc6AmTOo7zgsDV9mcun4oiBCy5Nol2SZws
 4jcgX00cjP2r4ZOIKHc+Zh+YhCSSLPZhDZSdbJYwfIROUiRq+s+dJuSBKfbzZojE7bNyK5MJJtE
 nh5E6kA+94CXcnunYyBOqVlUdl4UDoKPmRGdCQOvTg6+4fIRI3x0TmYfth6kxTO3h/zyFFjjghC
 rkByDHYzVMQjVp5e8CLk0ZFx078rKHS+ZMyijzPOeJ0Q9pokKqQymRIBGE4YnB1v6faXT0Gq77S
 Kxc/uFDXFT4xvNxvW21uqQkBXyHE/TOByH/AY4yyFujsyKNdwnD4MGgHoFPZitIhj4GxkxKsesL
 l6Ks9Q00NfuQiHd+0Mw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120040

Add SoC-level SoundWire masters and LPASS RX/VA macro nodes, along with
DMIC and SWR pinctrl states required by the audio data path.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 172 +++++++++++++++++++++++++++++++++++
 1 file changed, 172 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 80357fe494da..f6b99dfd049d 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -993,6 +993,70 @@ sdc2_card_det_n: sd-card-det-n-state {
 				drive-strength = <2>;
 				bias-pull-up;
 			};
+
+			dmic01_default: dmic01-default-state {
+				clk-pins {
+					pins = "gpio96";
+					function = "dmic";
+					drive-strength = <8>;
+					output-high;
+				};
+
+				data-pins {
+					pins = "gpio97";
+					function = "dmic";
+					drive-strength = <8>;
+					bias-disable;
+				};
+			};
+
+			dmic23_default: dmic23-default-state {
+				clk-pins {
+					pins = "gpio98";
+					function = "dmic";
+					drive-strength = <8>;
+					output-high;
+				};
+
+				data-pins {
+					pins = "gpio99";
+					function = "dmic";
+					drive-strength = <8>;
+					bias-disable;
+				};
+			};
+
+			tx_swr_active: tx-swr-active-state {
+				clk-pins {
+					pins = "gpio105";
+					function = "swr0_tx";
+					drive-strength = <8>;
+					bias-disable;
+				};
+
+				data-pins {
+					pins = "gpio106";
+					function = "swr0_tx";
+					drive-strength = <8>;
+					bias-bus-hold;
+				};
+			};
+
+			rx_swr_active: rx-swr-active-state {
+				clk-pins {
+					pins = "gpio107";
+					function = "swr0_rx";
+					drive-strength = <8>;
+					bias-disable;
+				};
+
+				data-pins {
+					pins = "gpio108", "gpio109";
+					function = "swr0_rx";
+					drive-strength = <8>;
+					bias-bus-hold;
+				};
+			};
 		};
 
 		pmu@c91000 {
@@ -4172,6 +4236,114 @@ qaif_cpu: audio@a000000 {
 			status = "disabled";
 		};
 
+		rxmacro: codec@a040000 {
+			compatible = "qcom,shikra-lpass-rx-macro";
+			reg = <0x0 0x0a040000 0x0 0x1000>;
+
+			clocks = <&audiocorecc AUDIO_CORE_CC_RX_MCLK_CLK>,
+				 <&audiocorecc AUDIO_CORE_CC_RX_MCLK_2X_CLK>,
+				 <&vamacro>;
+			clock-names = "mclk",
+				      "npl",
+				      "fsgen";
+
+			#clock-cells = <0>;
+			clock-output-names = "mclk";
+			#sound-dai-cells = <1>;
+
+			status = "disabled";
+		};
+
+		swr0: soundwire@a060000 {
+			compatible = "qcom,shikra-soundwire";
+			reg = <0x0 0x0a060000 0x0 0x10000>;
+
+			interrupts = <GIC_SPI 330 IRQ_TYPE_LEVEL_HIGH 0>;
+
+			clocks = <&rxmacro>;
+			clock-names = "iface";
+			label = "RX";
+
+			pinctrl-0 = <&rx_swr_active>;
+			pinctrl-names = "default";
+
+			qcom,din-ports = <0>;
+			qcom,dout-ports = <5>;
+
+			resets = <&audiocore_csr AUDIO_CORE_CSR_RX_SWR_CGCR>;
+			reset-names = "swr_audio_cgcr";
+
+			qcom,ports-sinterval-low =	/bits/ 8 <0x03 0x1f 0x1f 0x07 0x00>;
+			qcom,ports-offset1 =		/bits/ 8 <0x00 0x00 0x0b 0x01 0x00>;
+			qcom,ports-offset2 =		/bits/ 8 <0x00 0x00 0x0b 0x00 0x00>;
+			qcom,ports-hstart =		/bits/ 8 <0xff 0x03 0xff 0xff 0xff>;
+			qcom,ports-hstop =		/bits/ 8 <0xff 0x06 0xff 0xff 0xff>;
+			qcom,ports-word-length =	/bits/ 8 <0x01 0x07 0x04 0xff 0xff>;
+			qcom,ports-block-pack-mode =	/bits/ 8 <0xff 0x00 0x01 0xff 0xff>;
+			qcom,ports-block-group-count =	/bits/ 8 <0xff 0xff 0xff 0xff 0x00>;
+			qcom,ports-lane-control =	/bits/ 8 <0x01 0x00 0x00 0x00 0x00>;
+
+			#sound-dai-cells = <1>;
+			#address-cells = <2>;
+			#size-cells = <0>;
+
+			status = "disabled";
+		};
+
+		vamacro: codec@a078000 {
+			compatible = "qcom,shikra-lpass-va-macro";
+			reg = <0x0 0x0a078000 0x0 0x2000>;
+
+			clocks = <&audiocorecc AUDIO_CORE_CC_TX_MCLK_CLK>,
+				 <&audiocorecc AUDIO_CORE_CC_TX_MCLK_2X_CLK>;
+			clock-names = "mclk",
+				      "npl";
+
+			#clock-cells = <0>;
+			clock-output-names = "fsgen";
+			#sound-dai-cells = <1>;
+
+			status = "disabled";
+		};
+
+		swr1: soundwire@a080000 {
+			compatible = "qcom,shikra-soundwire";
+			reg = <0x0 0x0a080000 0x0 0x10000>;
+
+			interrupts = <GIC_SPI 328 IRQ_TYPE_LEVEL_HIGH 0>,
+				     <GIC_SPI 406 IRQ_TYPE_LEVEL_HIGH 0>;
+			interrupt-names = "core", "wakeup";
+
+			clocks = <&vamacro>;
+			clock-names = "iface";
+			label = "VA_TX";
+
+			pinctrl-0 = <&tx_swr_active>;
+			pinctrl-names = "default";
+
+			qcom,din-ports = <4>;
+			qcom,dout-ports = <0>;
+
+			resets = <&audiocore_csr AUDIO_CORE_CSR_TX_SWR_CGCR>;
+			reset-names = "swr_audio_cgcr";
+
+			qcom,ports-sinterval-low =	/bits/ 8 <0x01 0x03 0x03 0x03>;
+			qcom,ports-offset1 =		/bits/ 8 <0x00 0x01 0x01 0x01>;
+			qcom,ports-offset2 =		/bits/ 8 <0x00 0x00 0x00 0x00>;
+			qcom,ports-hstart =		/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-hstop =		/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-word-length =	/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-block-pack-mode =	/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-block-group-count =	/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-lane-control =	/bits/ 8 <0x01 0x00 0x00 0x00>;
+
+			#sound-dai-cells = <1>;
+			#address-cells = <2>;
+			#size-cells = <0>;
+
+			status = "disabled";
+		};
+
 		audiocorecc: clock-controller@a0a0000 {
 			compatible = "qcom,shikra-audiocorecc";
 			reg = <0x0 0x0a0a0000 0x0 0x10000>;

-- 
2.34.1

