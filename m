Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095808;
	b=r4klqAA9qQvwCqf7n0+oy7VjV/nSyqmSBuR97wL8xCDi6mi6h97qT3xp+OPoo6Fnu2oK
	 p+e4hc2qUhIljjS1t4swARoWNGqPZAGXSIoIb+1ULzlR0ihIZ8QL/3StGU1KsbjkGAQO4
	 z3awPaMNXvY2uRvc9LC1ajjKa1TFGEQOFZQ0INSfVIO/7kTYRVmI/1q67e+Wm8h52JZP0
	 uu+OwyYSkXeKafVqqTLOyu4k1KEclYoCq1Rp0+GqfOGYaBThDy4k5j1rbo1fl77HL/c0/
	 n2RHrrShbrzbM11XL2ywW7rslZ4xJQ0K9rLDJ5RKu+Yrho8SpFrJLvCUwh8z/gmn2JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095808;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=seZAJP9p+YnCq0FrbgSVwoe4uLjmCLDaBYKK1Ugia4E=;
	b=Odas1/E1fhWWyJNIu1Mvak9ATKqJfhXWnZIWiOCUJrBMhQag9phQFwpe/uL5Hp/sT1Jq
	 V3g52L35JzxssI1/hLn9xvlzTTUMm83SXDc2QO6DKjVLxG6G1UGn46i0a61VZce8XpOIU
	 ThsWwWfYoJfo85BeAek+9Xha7gceeTvds6q6VN+nfmONK/Qbjsuvmw+vp/dDeDi8N8RJc
	 jQIX8tRfwDwmhNmb88Xtcan62KudKdc6RIH5Yd+9g1VbfRcRL7JTWfrlKfMTyHocM7m11
	 SlEQ1Ew65BoLb2HbXPB26wK++ErOjmX8Zfxu74VZcIaXzzSPFgwyVdqYpmUUAIrnPZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TYMui063;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=asSSReQi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E0FC606A333
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E0FC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TYMui063;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=asSSReQi
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SMr93660403
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:03:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	seZAJP9p+YnCq0FrbgSVwoe4uLjmCLDaBYKK1Ugia4E=; b=TYMui063CHnEw97i
	QeTx0astfOlBSLuUY9DTqFE3dkBXwAtgyOxNy9Wr1MXVIBLebRr8Ghl3m/R6uUax
	Sp7aY8aFHYcs4UhNt5QzkEgu4sBigKlYlI+mO05+5+GtGk6GGQcGjP78i/4vv+DE
	YmT5BZPgsYz0wAbnkzBPnJDSV99OB9Wv3K33T7CR+2igFxvXSdtu0nOwu0tkrphR
	ewF5KdjJ5faYnG9D68FwErYwC5pkDkoR6pFqWys48CFQnzV+dBfhgYY7kj5CgrdN
	X83tldmFQtXrgzt2+uKj7/tojs1yKKfbC8MU+LA/2sspU7Mw2AdIJGfUqODWMrYw
	dJgArw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbcekmuw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:03:26 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so1762987b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:03:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798095806; x=1798700606; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=seZAJP9p+YnCq0FrbgSVwoe4uLjmCLDaBYKK1Ugia4E=;
        b=asSSReQi4yWoxIX9IC7hmuLy2AZZVxDufDmlKHYRW+aXvh6kQF1hPTGv8L1jwDGTL5
         WdZE69mpBQwTpFzrxWsBYkLhWMMtqvzShYC4RFQMnv+9AYzURgyT7LedtQu57VjnCbqF
         molMfUVCNTFBT6nxfPFA8vQLpu7RCzRbw7t47l3R06Ri/lphNtIiCxnxxVuF7FcrEy3Q
         h8IhLpU7Fniqqr4gKyf+fsjA8VwvGZv8AKhezDXoPsX18z+bpftrW/C1XmI8HauHr7mX
         E0kE+KTzNLDwdnbw9ZkwEdjq4HO6zYjoor5sLIfvXDuiVoWwvul21SAI+jE+OURU83Zm
         Gtdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095806; x=1798700606;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=seZAJP9p+YnCq0FrbgSVwoe4uLjmCLDaBYKK1Ugia4E=;
        b=lDH4+829F9BATrP+PwPg0hay5Psc2jNzqBos/fTsvFPq5p7Zpk+2cLxjMqIIHyU7Qs
         +DeJ51FimnnMK2lZRezeacYx0JemqvEWSx/F6WA0XbTKjaLD54Mz1vz6IanwgTdjcrLI
         Gf8yF/xQGpEbwMZjsk4tx842FQ2HcIeOACvAGbip8EjjSYXeOoGGVAmc+rIT1rG8zWjL
         xlmN0PGKxwTSqzoC6LDku0Kn2DdyW/AHjn1EoCid4qpM1k1EOt9UVyQjfagYe4ZYC71t
         Q7p1MI2gD79V1v4vYKR+B2TDikxMyzIvgp69sZa6uwQwsijqmU4ZZ3Rhr4pS+oE/wLdC
         +aRA==
X-Forwarded-Encrypted: i=1; AL+hErG6hpnhp4vrSOX5QQo8/XdwD9kn1NK/nmfgiWSOnOB92koNSHpwcvA5RC6IdXi3liZigyqZ5X1kRZCCgno=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8JTDc0LkZc7X4JHjIRwuOYfDh0BdzMscJn2XpF4cwu7UN1+Dy
	zsNsCktODnhb2seH3v/Hobo8ZFSXfqiDjI4nRsc1df/qzR8w2HX59oR3WrZMI8Xd6jJ/wMoNoG4
	gxkP/xhKFbgo5Fcwk4lDjOAr60+Wm/kHPAc06PtP0K6ut5Qic9aFW3vOP6guKzj9qn8C7KkGH0U
	U=
X-Gm-Gg: AZFdTZexUV3AHDwBZl8SCjIPLJiw+SPfAOMWOPF4FpqVXCGit+e+f573zE4Gaxdp1Or
	dQ9d9MtovpQo/DxSQ5hAbaIcZ+20djcEnVZUOfLsgkUzFaL9KNiMuMUWavAFhAEhcCkhGZS7ksm
	NzWUEuICzj/eEgJLRIIwTR5xxZZTzd/BDxt/behYsl31woTvC+PYmsgFZ5oZzg4HcGw7QJ0fimi
	lk87N7bE0IBPuOJs+N6JsoEtkOnW6MijiSulNux0iX6tFWMYJMRBhe+4OavUnfY0KHerILetGQ+
	frQ9ObMHV90cZ3kJjJtoX8mxev9POJs40uuA+yYQTqyKXLZ9uRl1O3FOvRTOPAod6TF+ZyLZhju
	JxdgR2QgO9xCog726jMIQmxlRiz3BPYu0wEcA5cZ8Aq57Du8vRB87EGzJz6AsE+J5NtS4IYE9PX
	obCNr99qlInQMVZW8sJ/Q=
X-Received: by 2002:a17:902:ccc2:b0:2f7:2a25:633a with SMTP id d9443c01a7336-2f77239dd97mr66841655ad.60.1798095806046;
        Wed, 23 Dec 2026 23:03:26 -0800 (PST)
X-Received: by 2002:a17:902:ccc2:b0:2f7:2a25:633a with SMTP id d9443c01a7336-2f77239dd97mr66841415ad.60.1798095805468;
        Wed, 23 Dec 2026 23:03:25 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5963a6ff9sm105701325ad.23.2026.12.23.23.03.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:03:25 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 12:33:05 +0530
Subject: [PATCH v2 2/2] arm64: dts: qcom: maili: Add DCP support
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
Message-Id: <20261224-b4-jshekhar-maili-dcp-enable-v2-2-f984855a485d@oss.qualcomm.com>
References: <20261224-b4-jshekhar-maili-dcp-enable-v2-0-f984855a485d@oss.qualcomm.com>
In-Reply-To: <20261224-b4-jshekhar-maili-dcp-enable-v2-0-f984855a485d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798095794; l=5997;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=UkwCLlnN8Oy4PF80JG5Fg2VgNiD88rI8BiC+LetnM90=;
 b=gYlaPjzmUhTCh3OnOgC3RSEQMxINJlzW7/P3dOh7nLYrHZEf4+WLt57H1TMP5NgwEpJXFcdYM
 vh2G5weLrdsD5Hr5fmYzTYUwjOv72x5CCsF6mDKLLpT9r5maFeRdbNB
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2cc3be cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=cp69EZODLtjo7xmYzNYA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: ISvTaE4SIfYldLJy85_1ZEjydXD6bTeF
X-Proofpoint-GUID: ISvTaE4SIfYldLJy85_1ZEjydXD6bTeF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX7YO5flIFD8RJ
 3z9wTKTyTeO/RXy19GaEIII+cCDiquqyYEykn//JjwvRARGEbwdQLIjbM757/ekuuAx45RlzAxE
 Ob7kL9lKueNEHvU5URAEMnyGrwrksEA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX8v8F6ZJcJQhR
 bXMKwAhHb8NZrHW6I5+N3USeZtc1hhRhelrg7YSHf93pfH8TnJ2OwJ10TEDUYJ3OJwEZ11+jXIt
 uc9enMjRPyPhLF3tlfqfQ4hHYIYnCQLYPoOZpTlPQM4eWMlZhJcBabZucEEwaZD94tmihAidiLd
 ES4cmnacEpTNo6dL7DSXvWVqSj1m8aORamyW+cZs+pSlE92cXrvHCwcwIpNTIyXN0o/Xlz39/7H
 04bEH6bRaRKIZwOXsXCzvouzk0s/+GdtGQcLaA6cFj/plcfVgNsBK3ujU6wK8qBNCoep67fQhVo
 4An1f3LjzJVrjBbVWkQolWbNMZ5+BJuP4pFAsqIUDtpeIv9/eDCjZteExwEtxVcDDLs8IQIoGJX
 Pz4sHPXpd0b2xFzCJNS/dy18flot/yjibpLUedu4xeVBcc0A/XJKW2mcRyNW/i48U7qWqywNGev
 flswHYVQT63OSt45ceQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240027

Maili display hardware is owned by DCP firmware, so the platform device
tree must describe the Qualcomm transport wrapper, firmware display
subsystem, power-notify channel, IOMMU contexts, and display graph used by
the MSM DRM driver.

Describe the Qualcomm DCP transport and its VirtIO-MMIO child, the IPCC
power-notify channel, IOMMU assignments, firmware-visible IOVA range, and
DSI display endpoints on Maili. Add the Novatek NT37802 panel, panel
regulator, and display pinctrl states on the Maili MTP platform.

Assisted-by: LLM
Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili-mtp.dts | 130 +++++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/maili.dtsi    |  56 ++++++++++++++
 2 files changed, 186 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/maili-mtp.dts b/arch/arm64/boot/dts/qcom/maili-mtp.dts
index a5d6f4107290..be890f28a63a 100644
--- a/arch/arm64/boot/dts/qcom/maili-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/maili-mtp.dts
@@ -34,6 +34,19 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
+	display_panel_vdd: regulator-display-panel-vdd {
+		compatible = "regulator-fixed";
+		regulator-name = "display-panel-vdd";
+		regulator-min-microvolt = <1100000>;
+		regulator-max-microvolt = <1100000>;
+		startup-delay-us = <233>;
+		gpio = <&pmd8028_e1_gpios 2 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		regulator-boot-on;
+		pinctrl-0 = <&sde_disp0_vdd_active>;
+		pinctrl-names = "default";
+	};
+
 	clocks {
 		bi_tcxo_ao_div2: bi-tcxo-ao-div2-clk {
 			compatible = "fixed-factor-clock";
@@ -1077,3 +1090,120 @@ &usb_hsphy {
 
 	status = "okay";
 };
+
+&dcp_dsi0 {
+	panel@0 {
+		compatible = "novatek,nt37802";
+		reg = <0>;
+
+		pinctrl-0 = <&sde_dsi_active &sde_te_active &sde_esync0_suspend
+			     &sde_mdp_vsync_p_1p2_active &sde_mdp_vsync_p_1p8_active
+			     &sde_disp0_rst_1p2_active &sde_disp0_rst_1p8_active>;
+		pinctrl-1 = <&sde_dsi_suspend &sde_te_suspend &sde_esync0_suspend
+			     &sde_mdp_vsync_p_1p2_active &sde_mdp_vsync_p_1p8_active
+			     &sde_disp0_rst_1p2_active &sde_disp0_rst_1p8_active>;
+		pinctrl-names = "default", "sleep";
+
+		vddio-supply = <&vreg_l12b_1p8>;
+		vdd-supply = <&vreg_l11b_1p2>;
+		vci-supply = <&vreg_l13b_3p0>;
+		exvdd-supply = <&display_panel_vdd>;
+
+		reset-gpios = <&tlmm 210 GPIO_ACTIVE_LOW>;
+
+		port {
+			panel_dcp_in: endpoint {
+				remote-endpoint = <&dcp_intf1_out>;
+			};
+		};
+	};
+};
+
+&dcp_intf1_out {
+	remote-endpoint = <&panel_dcp_in>;
+};
+
+&pmd8028_e1_gpios {
+	sde_disp0_vdd_active: sde-disp0-vdd-active-state {
+		pins = "gpio2";
+		function = "normal";
+		input-disable;
+		output-enable;
+		bias-disable;
+		power-source = <2>;
+		qcom,drive-strength = <2>;
+	};
+};
+
+&pmh0110_d_e0_gpios {
+	sde_mdp_vsync_p_1p2_active: sde-mdp-vsync-p-1p2-active-state {
+		pins = "gpio9";
+		function = "paired";
+		input-disable;
+		output-enable;
+		power-source = <2>; /* 1.2v */
+	};
+
+	sde_mdp_vsync_p_1p8_active: sde-mdp-vsync-p-1p8-active-state {
+		pins = "gpio10";
+		function = "paired";
+		input-enable;
+		output-disable;
+		power-source = <1>; /* 1.8v */
+	};
+};
+
+&pmh0110_f_e0_gpios {
+	sde_disp0_rst_1p2_active: sde-disp0-rst-1p2-active-state {
+		pins = "gpio9";
+		function = "paired";
+		input-enable;
+		output-disable;
+		power-source = <2>; /* 1.2v */
+	};
+
+	sde_disp0_rst_1p8_active: sde-disp0-rst-1p8-active-state {
+		pins = "gpio10";
+		function = "paired";
+		input-disable;
+		output-enable;
+		power-source = <1>; /* 1.8v */
+	};
+};
+
+&tlmm {
+	sde_te_active: sde-te-active-state {
+		pins = "gpio86";
+		function = "mdp_vsync";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
+	sde_te_suspend: sde-te-suspend-state {
+		pins = "gpio86";
+		function = "mdp_vsync";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
+	sde_esync0_suspend: sde-esync0-suspend-state {
+		pins = "gpio88";
+		function = "mdp_esync0";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
+	sde_dsi_active: sde-dsi-active-state {
+		pins = "gpio210", "gpio209";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	sde_dsi_suspend: sde-dsi-suspend-state {
+		pins = "gpio210", "gpio209";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+};
diff --git a/arch/arm64/boot/dts/qcom/maili.dtsi b/arch/arm64/boot/dts/qcom/maili.dtsi
index 081cf052c77a..bbceb90d208a 100644
--- a/arch/arm64/boot/dts/qcom/maili.dtsi
+++ b/arch/arm64/boot/dts/qcom/maili.dtsi
@@ -6939,4 +6939,60 @@ timer {
 			     <GIC_PPI 11 IRQ_TYPE_LEVEL_LOW>,
 			     <GIC_PPI 10 IRQ_TYPE_LEVEL_LOW>;
 	};
+
+	dcp: dcp-power {
+		compatible = "qcom,dcp-power";
+		#power-domain-cells = <0>;
+		#address-cells = <2>;
+		#size-cells = <2>;
+		ranges;
+
+		mboxes = <&ipcc IPCC_MPROC_DCP 5>;
+		mbox-names = "dcp-power-tx";
+		interrupts-extended = <&ipcc IPCC_MPROC_DCP 5 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "dcp-power-rx";
+
+		dcp_virtio: virtio@9be8000 {
+			compatible = "virtio,mmio";
+			reg = <0x0 0x09be8000 0x0 0x1000>;
+			interrupts = <GIC_ESPI 956 IRQ_TYPE_LEVEL_HIGH>;
+			power-domains = <&dcp>;
+			iommus = <&apps_smmu 0x15a3 0x0>;
+			iommu-ranges = <0x0 0x84000000 0x0 0x04000000>;
+			dma-coherent;
+
+			display-subsystem {
+				compatible = "virtio,device34";
+
+				iommus = <&apps_smmu 0x400 0x2>;
+
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				ports {
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					port@1 {
+						reg = <1>;
+
+						dcp_intf1_out: endpoint {
+						};
+					};
+				};
+
+				interface@1 {
+					reg = <1>;
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					dcp_dsi0: dsi@0 {
+						reg = <0>;
+						#address-cells = <1>;
+						#size-cells = <0>;
+					};
+				};
+			};
+		};
+	};
 };

-- 
2.43.0

