Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336565;
	b=mV5pk2ynX6SCeAHdJzgkcN1LoOdABXaFkdJgg7LCKaHikqkCE9awljz0dNbsfYbu7Zxm
	 0Y3iZ5rOdCGLGvzZ9fKefSwqeNVnO4C6TlGIMYNHcHWSaxDyo/OwE/OBq0ScsDmOgpoo8
	 DJPCCecUWQcQEVHG+REfbGw5/vlMu5EZWpKKCHa9SjcZpty5tpBn4mBRXxeLrWb2ujHU+
	 36/S45Pcnbfo/PVXJs1YGr8nxZ3dtkuroY7NUHMvg4R0lq53lkP3UzyBUZyDZJ+XZnseF
	 Nxiu4lZwhVQovEC8Jb+ZteO1RWN8xPbbioXaaXEXnwbIHBFsMTzlOLu8dxgqaawSdjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336565;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NEYD/L5D4cBrA0R8xTMH3lpZKVwWSEMqyYShqM8DUMw=;
	b=HbW1uhI8HpzWahomYfoV2LJH8kCsbotOyYjGJpkWelQ3NUkNtwa4ndVyhZ5Kp/PNYRII
	 8Zb3uVaGgYeadvP86woSnCGQXA2zZyHTyNuRbaj6F43AyZKAnrkQ7yDtlq3XnfKEDvXi1
	 HK8ypPpQLb/ap6enf/uESQ96WLPkR4Z7xc9rOC/2odXfFs2Yotms29GbIUbsltHAYHGFC
	 iKnSuS2/MgJEZmSoxZ7TMFScVEMzYpx6TTfZMxknUHtJcbDN2l2DvvAcI3C242i+seOJp
	 ymPXfULLe+39a361Li9cDkae+pnsKL8T09dwk0eMAcHIfxZjonQ/1B5Xxn7EFUFkZuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TB56umjl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U0d1GRuU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D876606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D876606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TB56umjl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U0d1GRuU
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8t0HH2763027
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:09:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NEYD/L5D4cBrA0R8xTMH3lpZKVwWSEMqyYShqM8DUMw=; b=TB56umjl3R+DeB38
	Lp2CBZF1blDM+suV7TEFR7Kd/P+8bYrvRhOXoqAglEFZa4lrwcwNAEFElMix8UpK
	RNaKRlvOnKvZNqYztMHUCy6JaOkIsd/8F0oXqZjLEdcsWMZx4JWg1L5l6wQ/p06+
	DmLqEj2ABhF8xE+ZU25RuJq5/Q7tJuAK5Jwjx5Fc3uR8r4gFcVdrxzXqyCCQvftz
	A77uiy++0APgBXZ25wa5h/hGIkfQcFwPMo7dJRVgwGvVbR6M2BiLpmeUTfUF8xtw
	FsG0uIadGG02dsSPIx47ryZxMnAX/BpKqxeQh2MQpnBY9R+8l5V8Fw3zPwIVA8ff
	LpkPDA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sb9b7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:09:23 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso702698a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:09:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336562; x=1797941362; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NEYD/L5D4cBrA0R8xTMH3lpZKVwWSEMqyYShqM8DUMw=;
        b=U0d1GRuUYiy8Ft6L33fEdkDz80kn7LgrvrPFqA2jluJAHdi/iQI8GUZvacaXoFgPGY
         Sa0UwoQan0cSLN7DQ81fjl+BMwbvdQt1XqtIYhyKapoW0B4oONxLnM+h9S0UmRZjoXw0
         7jZxkGvRD63NdaWx4zzuWN1YZp5JO9J2bhCevD31kchpWlyV+WWJngBUfm8cKsmHDFcM
         DrTIAteXA3V2Pa9kRBcm9Jr1GdHOIfftmetHew/Lhux+91QfSxUdw7wuaam+Um/HBAPq
         4kdbai9KaqchAtROfcwXum7LLg0sSEgSBlV2IRIFYC2wEDqrFdRojY4bTwzwqNuuJ1zG
         25XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336562; x=1797941362;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NEYD/L5D4cBrA0R8xTMH3lpZKVwWSEMqyYShqM8DUMw=;
        b=Vdbsv89mOeHrV++kte7ajxSJFAsdVHn1l5Ff7zBz4MobAXttLmIn0v8l87kvyxJFTf
         ipI5PJiRpv46KKelkwjpQvlAink0lJUjdXCSNlj7ljAUQlXbx7JbHEXaAQh/WZJ9uLXS
         6KJvRoOKZ/8FaULzFc5hy9H+PLmC3h0OcbED3V0WGg+C9wEQ57I6aMhZDCMOzEAKfQf0
         L2eDa4xYj2S4j7Dli1mCrdQxcpPQOvtF5AryrQY3xsjO93Ko+cPL/qhXQDHYJThtJKvw
         xRpXeHSJaMlXzbaZZ5A6nkYqVynSEZpM/UC4Zplr8mi/UKQmb+jdTYrUN7OFNu2GsLti
         DQqQ==
X-Forwarded-Encrypted: i=1; AL+hErH3MyCNFc9iI9fB0AoBaZ4L/swmONVTBIDt15vsaS8CIjrEYBqHE9mji1BdOpj7kbo6RGNLfmgs+U3EqFs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6ILIdXAo3eSfSkRr2RRgb1Rbt7L+f052e6yazWPQbN9LJbNnk
	cG4f04oXDwc/moKttWjJUEChXQXsrLzBWlbSOPW7da4KE3EcxvvGsJ+8v12e1zeSgHE1ZUfNIcK
	O9d2GXg7HxIvs8QGYP7dV/OCidZJ0r+tY1chDzdSw5/6maZanw4onoQjU+N5qZL2xTu0=
X-Gm-Gg: AZFdTZfl0cYk3B/2pIIQcFk/lLB5Fr8nY6jHusI9Sbzw9McL/dN3cEyQmf/R+pvUFMP
	DwZPug3qdLuovmnLQRHrQ5r35sEKFZhk2odvFtdSkELQ57cNjsDfE5YJ059+KWfSYz/+MeC2FNx
	SbKCuN4cIgrZfLWMnWM9sPcvD4MrtPq/ixQ03EaZrGiEB8j7sZT4KNQQ7wv3BKeVKCHCSGcdfVG
	eex209dOdDYiohB0gfx/p+6hJ/4Uoxar8rekQD6v6icXN/efpb+eELPU0cal1PeicmbGnABkQNq
	G0e3jlIVf5JUGffdPi4TLf0ZTTV+DtiQd8PHOKbVkwvnZPb+YR1MhXOmimsRtYCXphf0WQCiZJE
	kW00B6p+G0XBVMCGy9aP4fU9FQ/8pFUAuw7zfUpM/pK1D84ysWzM/mMtEX+O6UVfVuL6PpLS81g
	Jg+u4=
X-Received: by 2002:a17:90b:5390:b0:3b5:b5f3:5305 with SMTP id 98e67ed59e1d1-3b931af3652mr1829849a91.16.1797336562445;
        Tue, 15 Dec 2026 04:09:22 -0800 (PST)
X-Received: by 2002:a17:90b:5390:b0:3b5:b5f3:5305 with SMTP id 98e67ed59e1d1-3b931af3652mr1829810a91.16.1797336561878;
        Tue, 15 Dec 2026 04:09:21 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4acesm3716665a91.7.2026.12.15.04.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:09:21 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:38:51 +0530
Subject: [PATCH 4/9] arm64: dts: qcom: hawi-mtp: Enable camera subsystem
 for Hawi MTP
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
Message-Id: <20261215-hawi-maili-camss-dts-v1-4-7ab989575adb@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797336537; l=2900;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=cKFQMSflPTpqQzTXqc9ijMrkw7kTt2XIjLq6hv90TM4=;
 b=jNyAYESqiXymTYntmL5uuyW31tTTLvkg77Xz8/nawkNUN//O8fg2xUg73SaaV3CTrEFvbLujZ
 +2XWtsBn6L8DZMr17qwzc6pEJ5T2mvgAjJhrLqO5vPf/zXuLWZgYgSm
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX80bmA+nRCZub
 YT++wu4QLeC6FQRBTt4b6lcJaveLT5KcCSL6pk5op6CJvSbVCZk76EPP49hNAkVQAmTZUJ32KFC
 F9AEkYqtug0+hvpsP8QPAIMB/00PK+s=
X-Proofpoint-GUID: DCC7xpL1_KVZN6UcLzSL_-Od3TF7WpHe
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b212df3 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=2OLIcDlHICjy9cVqpt0A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: DCC7xpL1_KVZN6UcLzSL_-Od3TF7WpHe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfXwVA4kcKWt0ol
 r9TK5ibtHRDPwvQcc2+rKGlT/U0MalATWTFxev7rKFHmu//jceTshahJlADtsGMaq54pAld+b7R
 VIcKHAjv6zpnzvREN5JUOJRYtOh3mPHG2l7I3/7NNkre/lIx/H+51fZ6cDYojsOHgSUVte2bYww
 rStYdDMCrH+EMkNenCF5BL0VeiRgIqj7aghNpoCsgE0IB/kehoq03TwcykyJLqyDAsiccqqsDHB
 GiokwJOH7odQukSA5YTdqPPIlv+9fxO1tYF5eA/Z3++CTqYMrsr1TqF+x0TXcvev23kSXfzZAP2
 t/s5FZjpKHhvoUKP7GQZuaeWtQts8neNFVXuBRoKn8YWOcOud2i3LIDUBpJow91pAF7TKSutLzJ
 N2Jgiibom9ks6k74LXvtBgVzRwQtOpy8LkOTwsxfELsa7OOU95fS5skiAfEzg2kflbLlmBs/aV4
 nm3dmRiBOaVh8vjLK0Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150048

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

Enable the camera subsystem on the Hawi MTP along with the S5KJN5 sensor
connected to CSIPHY2 through I2C0 CCI1. Add the camera master clock and
sensor reset pin states on the TLMM GPIOs.

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Co-developed-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi-mtp.dts | 73 +++++++++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi-mtp.dts b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
index c38e5fab7a2cb29e9237c634d75c6a687a988ac1..af41044aa9cb2f7e9ef0b5393f62e1a9fd8ab1c9 100644
--- a/arch/arm64/boot/dts/qcom/hawi-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
@@ -7,6 +7,7 @@
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/linux-event-codes.h>
 #include <dt-bindings/leds/common.h>
+#include <dt-bindings/media/video-interfaces.h>
 #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 
@@ -780,6 +781,71 @@ vreg_l7n_3p3: ldo7 {
 	};
 };
 
+&camss {
+	status = "okay";
+};
+
+&camss_csiphy2_in_port {
+	camss_csiphy2_inep: endpoint {
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&csiphy2_out_ep>;
+	};
+};
+
+&cci0 {
+	status = "okay";
+};
+
+&cci0_i2c1 {
+	camera@10 {
+		compatible = "samsung,s5kjn5";
+		reg = <0x10>;
+
+		reset-gpios = <&tlmm 3 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&cam2_default &cam2_reset>;
+		pinctrl-names = "default";
+
+		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
+		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
+		assigned-clock-rates = <19200000>;
+
+		afvdd-supply = <&vreg_l5m_2p8>;
+		vdda-supply = <&vreg_l7m_2p2>;
+		vddd-supply = <&vreg_l1m_1p0>;
+		vddio-supply = <&vreg_l4n_1p8>;
+		vddio1p2-supply = <&vreg_l2n_1p2>;
+
+		port {
+			s5kjn5_ep: endpoint {
+				link-frequencies = /bits/ 64 <1248000000>;
+				data-lanes = <1 2 3 4>;
+				remote-endpoint = <&csiphy2_in_ep>;
+			};
+		};
+	};
+};
+
+&csiphy2 {
+	vdda-0p9-supply = <&vreg_l1i_0p8>;
+	vdda-1p2-supply = <&vreg_l3d_1p2>;
+
+	status = "okay";
+};
+
+&csiphy2_in_port {
+	csiphy2_in_ep: endpoint {
+		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&s5kjn5_ep>;
+	};
+};
+
+&csiphy2_out_port {
+	csiphy2_out_ep: endpoint {
+		remote-endpoint = <&camss_csiphy2_inep>;
+	};
+};
+
 &pcie0 {
 	status = "okay";
 };
@@ -934,6 +1000,13 @@ &tlmm {
 			       <119 2>, /* SoCCP */
 			       <144 2>; /* CXM UART */
 
+	cam2_reset: cam2-reset-state {
+		pins = "gpio3";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	key_vol_up_default: key-vol-up-default-state {
 		pins = "gpio101";
 		function = "gpio";

-- 
2.34.1

