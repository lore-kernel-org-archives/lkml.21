Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613547;
	b=342Ge/qdo1omjI/cV56P7Fh5Geji/q3FI8ERxcRF8WzLQKqRL206GmYaCR+cevv2w8XR
	 G2gWJkkk1ypW6yc0tvaK+ay8Q7ZayxmyLQhXsquofb5x6P1DMa3xv7pYkxaKfHW6QgaBp
	 7q97+hsRNjvTV2xV1sTlGn6l1eKmSxnIFWizetSM4RNloATsTWvONcUp4c4TrXmv3v7RE
	 w1mOL0oTd8MkAyrXoLiHhDPY0vFlG1wVtEnMnEkHriZoxFoYwzXemePajwLlxeUk9mJR4
	 XDEOvNX12l1ZA5jSVG6AjohhSzh6fSTqh2SZORI8cbaP+MjvH/CuNpUAnKixCWAEw7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613547;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/HRFOZKW3UhFv6MXr/0qrj84NIHp76MSCbMKR/WXapk=;
	b=LgMuDlzq/wu05SxO1ekcdNBKuJ78+utr96nW8QE8iUe7WIxa1LUzOadgyJsdckJSW2+7
	 urbwMRj16sPr6yUmWNwWf59pLJ9DtqTraVGmPUkoq5NRqiy5LhVJf9BYc9WBcK8Ey4Pcb
	 51xxsxfMxKteFrb3JOQ5ub8ep7dMJZdDE0KLse0lN9N4/S/ALGs3kX9d1j1HGOm/YlOlF
	 gjU1iefASPB7xsoQKLhtwY0EgPAyC8BxFlvb8t8cdC0JhNBzXjvMTVwyDjbvfRGHS5hZb
	 1+QkALsVY9WPVaL0C9sRbEMXR4PfYxaz3dRrc/zfZ9PU+yja+Vv4ph229I6dWAWI5mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lPpmpsFC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LGJMvZ2a;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827BE606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 827BE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lPpmpsFC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LGJMvZ2a
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a7DI339895
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:52:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/HRFOZKW3UhFv6MXr/0qrj84NIHp76MSCbMKR/WXapk=; b=lPpmpsFCY0mgkuBn
	ZtnpTKdz8oJADGK4MykngHrBaXtI9kJEXmg+G3AUqH86CjPY98EgreVqZBWs3oBA
	dkG/p01DkQJYaqv8prNCDtC2l1Q6HBmiIGFfuJjfYMt1Vs28TtYS82VXIqcwv2Nx
	vPQalwSMWshubpt+dL/vhFRljCmjxSjS/pjUAf2HnUf3W7xG/LUOys73nS8RI0OC
	viXHhOoXwU0NUX3kwxTyxUf0GI5gqshYhhDc5oNEjE+aiboe7V6CW+z8pHgC9fBY
	qn1cJROGYmwk8m7RWiDjAcqOAKLBCPQpd/6pEKrmX/6rLFSVsUZ1QcvOlp+mZhxN
	NUQm+A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnp9s3b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:52:26 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so4779005a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798613546; x=1799218346; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/HRFOZKW3UhFv6MXr/0qrj84NIHp76MSCbMKR/WXapk=;
        b=LGJMvZ2a43Vnj+w/ZMMISHn8mAtRslp9kdIzVFWJvEWPsPtTj0sJTOoeCqx1cx/6+K
         kTA9SoJQEWp56dpF0wXOS1mblvdkfEgxNt+eg4YnmaXP4dZGTCiz8JMTq7KiZJzM+Q88
         lobqdhsYupfSmT/X16VJDLzvXYAfqdrV88Zy7QabZAxm/X7DLhPeDOMiZ/To/C2XAiDd
         kWFq9p1AXbhRMGgH2eejOwLD6L+BE9yKV5VOCIASzY4+yH9LR2ogn1fEEl1B01F7pRBC
         ZBfS+d5zUhrSjm3EI0kfet4dZ1XCr5qUmOCqybnjJCiS2FTpWv34RCpPCnaqYl3YcX3/
         Au4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613546; x=1799218346;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/HRFOZKW3UhFv6MXr/0qrj84NIHp76MSCbMKR/WXapk=;
        b=iMX3vAdpe4hh+NExE+jgw8q0MVZIuOYREDAHq/cKFkzc6nJOS5unR5rYthh2y6aAZj
         VzeVWx2uzv/zCSHbFLKYaJbr33KjUR7SZY733K/lAUBrsmiRe8kQcjXYLNcuDDnfcxW9
         5vr3QsiU9Fx3qTgdOye+UXaU3E30iMRTa7h2yEvPOpt8TyUStJxOSQllDI885JaBokPE
         jKZdoS1p+kE9e2iCoSkWEtIWTijhXrSAVvQB2w5rxhCgqAkfXyOvNZpJDRPRVmDvJ+mh
         BajTvvcKkLex6eLoiWn9VDuRBYqCUPqxDAb+zC12kH65jEw1MdwDOf6GTo/hduMykAE1
         QU7Q==
X-Forwarded-Encrypted: i=1; AL+hErFtSFh+h3AOxrCtyXQof8cqn1hOAMioP6NufYe++B56LmvGFVwpZFSuAIBH2d+6gWTRRlKPItA7lTJEx4Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOvAR/+QxLcnInmjctfm0EndHql2/zN0mD+OMN6pu2sIdYWJMH
	SEEvLq/33LEqA2OgJANmzhKS7uYU7+ajoYCZmxTOzdegBojGNgGPjmtyd+Qg86CaIr++lgvVdVf
	9baxvIIPSInNUlH2ta3mv5Lcxh0KlRgSvFGItFprgsU+vHWlC9ahXQ3ueolMkEUVCn9s=
X-Gm-Gg: AZFdTZfDPuQeBXPYaSU0pxg2k1VODhK5vNROFEVl2SDDKH6Zl8sSjRNrJbH09QkoxN7
	gpqSqLaDtEa7fXlBlXQRizJ/oeeTlTHtC27X9FcN23c9nYI2Agy4WwRd7X8Aoyh7gJH76YXLoRD
	uZB4LcW8A1nHQ8j/wDgbN+GI5aHIra0v/avoEoPreTla4Gr1uy3/Hp/Y76TpC5uWPcuZeOcz2zb
	DkAc19Sayc8yWhgz4pR7PRJVw9IglOaBrMltNcVo1GTQGRICzdjmP55mNrhTQHM2hXsF5DcdTuM
	KrAlMRCtY15VQ5hh2pbUIATEAWQK0H8EJ04XUw5yweogBivH7LaO4xMJMkntAZGSmN/hdlIYDGC
	LXzdJZlvNBnOJQ8G9UdWP6uoVQgdeWZKFzBVg+g44AGHK+WdgScPR/ifyNM++Gsj14ejf2TZ7NR
	6rN5lIyc1hhfYe2NUDDw==
X-Received: by 2002:a17:90b:3c02:b0:3b9:736f:d6ed with SMTP id 98e67ed59e1d1-3bbbaed25acmr16615932a91.2.1798613546044;
        Tue, 29 Dec 2026 22:52:26 -0800 (PST)
X-Received: by 2002:a17:90b:3c02:b0:3b9:736f:d6ed with SMTP id 98e67ed59e1d1-3bbbaed25acmr16615924a91.2.1798613545542;
        Tue, 29 Dec 2026 22:52:25 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm51135838a91.14.2026.12.29.22.52.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:52:25 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 12:22:12 +0530
Subject: [PATCH v3 2/2] arm64: dts: qcom: maili: Add DCP support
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
Message-Id: <20261230-b4-jshekhar-maili-dcp-enable-v3-2-eef0f904c981@oss.qualcomm.com>
References: <20261230-b4-jshekhar-maili-dcp-enable-v3-0-eef0f904c981@oss.qualcomm.com>
In-Reply-To: <20261230-b4-jshekhar-maili-dcp-enable-v3-0-eef0f904c981@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798613534; l=5911;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=75YKihCDEY3eplRllwwQeMOyjMy3adBBa9uo+yiY/iY=;
 b=/GUGyWiO/rax2kMmSn8DFQWCHaJvlt9AI7abJHcGNF0HAJuJbt9cXKGyez8+lhLOghvGS2ewC
 +Lbx098IYXADHkek4y9zJTfMLrGYNwVbDVYw76pD42lrXN7i6UyShKz
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNyBTYWx0ZWRfX2Xm3FcJCo5of
 IQFvf64NvN2XFqwRiyMzasNrJ9+GCRzD1kI7dHUafr+tBItdT2e0yPfZzWO2yCX3FkPyNqR3Yz7
 XO6NxwLPzUID2Uo0uKVNwoN73/eKJ94=
X-Proofpoint-ORIG-GUID: lWGCb5Vp0J7cM8_t0xs9TMQC3x2AuH7d
X-Authority-Analysis: v=2.4 cv=a/SlZkSF c=1 sm=1 tr=0 ts=6b34aa2a cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=cp69EZODLtjo7xmYzNYA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNyBTYWx0ZWRfX5nEwj9TyJc8/
 HWwLQLvXfywJ9mKN9LmEnirFAs9ypatyHxk6YCcNXfzD5mtOlPJ3NpnkGJ9boS+FbPYw1nc2nsS
 CGfd2MuVRgFhU04WkcqFGBrZkVU3u+QDX3JfospcV/9GSSwh2JZ74OBsT30Av/05mBgjRHkiPls
 7Jgv5zLKP1zdqU/RMdaKnd964EsL64CsEd8jAB8MZqxlfawXWhY6fHnV78xvJ/QSZaaRux+eY7K
 HSnXvksf3R8gGt2yZn0NzG192nTlI1DeK95NxajYNB6tplIL/KhYGQ72uzwoVh/Trd4SaTB8TdG
 fLP0+TWfKPQcNc1lg7WLB2QhoigoFZOjboWmfaurccKnI7pWdUbSt/6N9kQ8TSzE8oc/3qMwmRC
 jhNCCp2C5IAUvGB+TmO+AjgVeCSsOh0c4bkhEuWtu3bnrKVtTA1zHQWRg2McjlVb1PZLi+ccJO7
 ACuS99F2bVsyVQ5i4ZQ==
X-Proofpoint-GUID: lWGCb5Vp0J7cM8_t0xs9TMQC3x2AuH7d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 phishscore=0 spamscore=0
 priorityscore=1501 lowpriorityscore=0 malwarescore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300027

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
 arch/arm64/boot/dts/qcom/maili.dtsi    |  54 ++++++++++++++
 2 files changed, 184 insertions(+)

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
index 081cf052c77a..238634efc913 100644
--- a/arch/arm64/boot/dts/qcom/maili.dtsi
+++ b/arch/arm64/boot/dts/qcom/maili.dtsi
@@ -6939,4 +6939,58 @@ timer {
 			     <GIC_PPI 11 IRQ_TYPE_LEVEL_LOW>,
 			     <GIC_PPI 10 IRQ_TYPE_LEVEL_LOW>;
 	};
+
+	dcp-power {
+		compatible = "qcom,dcp-power";
+		#address-cells = <2>;
+		#size-cells = <2>;
+		ranges;
+
+		mboxes = <&ipcc IPCC_MPROC_DCP 5>;
+		interrupt-parent = <&ipcc>;
+		interrupts = <IPCC_MPROC_DCP 5 IRQ_TYPE_EDGE_RISING>;
+
+		dcp_virtio: virtio@9be8000 {
+			compatible = "virtio,mmio";
+			reg = <0x0 0x09be8000 0x0 0x1000>;
+			interrupt-parent = <&intc>;
+			interrupts = <GIC_ESPI 956 IRQ_TYPE_LEVEL_HIGH>;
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

