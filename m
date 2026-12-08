Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725482;
	b=D+gN2DEwwkBK8Q4C2q2MKTtBjcT40hn/WRYVHANe8kcPKqObgc8RYz0dv2/MwOl0fJAQ
	 MboyuuWwvrq1s/yeYv8TFEBPISk0bFaKwe1KdQRuTuFniNlGX1r5vBgDpG6wLEU0IBHj3
	 7n6U5ksEkJhipWDhmphj1Va3g7BpLezmsly8dqFYnGmzUq65viDMA3CCsK8tWyFqr7etG
	 IHy5nJ/e+oASYbxbw3Vx660L83U7VOLCdsDanVyz3mo3SmHFmuOAYKxeIzgnok9VchBaU
	 KZwT3HF7FbEWyCK598li+W3mybi1eZe9dTS7EjQBQIVI33xxie/b2T30Zrk9WReeK9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725482;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CyNfnTSqtU7Nm23A/EjfGw6D8xu2gpUFh2O6lFuV+zY=;
	b=NBtrs5YoDk77XdqLAMU5bdSfkA/vxfk+IEaTu/f9jDKtNHu9at2L5RTQ2t9QmuRXAi0t
	 RaNED7WnjuTKlToU3rzj8axVj9Mmhl0nR6kyQ0tThWg10jIDRkp1+Byx7ZGACQCYpYozQ
	 BWBOUZpejPzCB1qmcHgW1HpNN+pyr/e37cRtSQHE5ClXD0QLLpLE05NkIR618Wnxb6QXO
	 bsBhCvRW9OX4w/pjXmWn9oNMyKniWO/AIHAxiLvXbirX1iySi0WBCg0hFJU9+X9/d+DMk
	 KwY8tY4EX0PeyW6k5MXV9Rvw/F8WPkzAviPFuGK/OgbTXFNrOcvEOyHYOMhWmEpyFWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HbOqf9Bx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T0o+0sbn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C128606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C128606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HbOqf9Bx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T0o+0sbn
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B85vnLg4098349
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 10:24:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CyNfnTSqtU7Nm23A/EjfGw6D8xu2gpUFh2O6lFuV+zY=; b=HbOqf9Bxp5ph5K1P
	7zif6BvXM2nCiz/2xSml///NaCQNaLRM6fCKoOrvKeZ1zD/SS9idM6Hzdd0G/NHT
	RNASuSaLWbPxgA5O/e4N3izvYydW0uYC7a4OwxKmZs8FEWRGFnJ3mbh1Ck3Yyk6G
	wQuy+zfMTvqIn2oEui9nvx23cJkNGnywjvodKBLq2csZ9WNzpKaiouscDtbbL1mw
	Mk3EGQeC+zmycPrashvjLUAR9fc/0oEWRt0aQergspbfhX/tUi/hlm8aXTMtKRgK
	7mFI91qiZGaVFfkcmH8LyOFmOqMPU4Izjh6jHG8RtaNwzvDbIA9HO2j/T18tQwL0
	fkb7Iw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fjfyh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:24:41 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d846fd50aso14480441cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:24:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725481; x=1797330281; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CyNfnTSqtU7Nm23A/EjfGw6D8xu2gpUFh2O6lFuV+zY=;
        b=T0o+0sbnJJeLHFAmASAS5iEPBxUurm/Jwlv8hDv3QDxCOEZuyAqNLTUA9IGTbTyF/D
         oyY+DFt9jzU3Fl2Xpr1L5bLYjuUt5HionqFNbft/wgsEQA+m5XqnWHpwi951QTzmn6Sf
         IasKrEq9O9ANG2hCYMarTOfnayL9GoNc4ljeR7sIsgfYq1/StxKRz5DUPKzI/pqfMCH/
         pjai4b97D0dNJsjmze3z5QYpJ91TElwemd/ALXLPMYO2+bLs/D8dzRfAFxDlOChqaGuR
         tf1xu+XScYyvizjN5ItiPocarU/fmeoRehL0x1uj3l6hFUuHrSfH19XsA0+OeKgJxOm2
         SOMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725481; x=1797330281;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CyNfnTSqtU7Nm23A/EjfGw6D8xu2gpUFh2O6lFuV+zY=;
        b=tbFQyW6dWs7S0jbJOxA8N1KNyHwrwm2GSxCsQ8Bmx4/kdZPrEAl9Mo3n7GZVwyDOJN
         GFk4Z/HRyb758KRQHNMCADUaWLdoC2j0Q01Qa6HpIRjzBslgpzl8R8QWPzdGL/RqzMrq
         9So0cDSpzRIQItSUH0ydtTdOgiz2erj2mWAY673v+aniNY2MUMgok0ZA/iKvltu1MdS6
         VjrX+jVcvD6RRan5Ow2/ZyuRkDXjYIGAwORx4s5TUZ1kmimFtuVQNabDITdb8CDLbNYN
         KbJBHOjXwJlB8xom6HKn2SQffO4wG28av5DanChphwDNoJ1aL14oZZaplb1V/whVR4g7
         8vUg==
X-Forwarded-Encrypted: i=1; AL+hErHn7zv0LiGoCtl1a32/JddC4GWL3zlUmjV5EHzNb2WcRxb3Cj2/9HIlpYWJ/KrT0kdQelclMEVtJT58LMM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4P0xumG4ZblqVHihe1ZXL2gWYBx7v3kY+sRs+mN/Wtky6y2KF
	LJ9SNBHvNxaOY+qqbp6LhxpM0XP51fXeSJHquWHPm2MH6dYViO2mkKBacOJ5O4pLizwXuoIHkvL
	wBKTvHLg638GPA5JFGGTYquTLiz3jzPqZNgqt2iAh5LZs5ml9/C1tkE++h3fTJZb11J0=
X-Gm-Gg: AZFdTZcfrm5S4pM/t+RBHCZ4i+9R+Er0GPSmvvU4Y7q51MhKizyzjKqo6jHahq8YLkf
	Ppk9OL3wzSsBZY9sp9v0DHkxQoVOLNnfGMoziqSHjXd+2DqPc2lTDWT+MAVeMIIF/pLP0hUQCDT
	ldOU/YYxpFADk85itXD0a6J0ucq4/xJVQqEkK1Zs0pS2MUBKosUcrlw0bVs8Ncfj7QgbqgLDCCp
	0DVRlvlTNoQz/LHsGoIT8MR1mGeJLgLe3rxoXv1DW3ChcziWnYzD6OPDzWJTKA4NT2wAC7gh1fl
	f07VvKhzVZkcd+9hY53vrZ0Y5l20eDOA5NEYpCJpGVImdo92NAl2gC5o8X80E5Xn3lJ5qFfNI5G
	BoZrA0+8QBuJHnRkZd27IQLGn0DooN0EHgx7zHlgKpld0rFm/tikYcExzfohyESRqMxXGsD4PnO
	PxojO7+BFU/5SNPnmdqxBUfJenVhPlwrrgKG3OEhvg4w==
X-Received: by 2002:a05:622a:580e:b0:55d:36d3:a949 with SMTP id d75a77b69052e-55e389577a9mr198719691cf.27.1796725480998;
        Tue, 08 Dec 2026 02:24:40 -0800 (PST)
X-Received: by 2002:a05:622a:580e:b0:55d:36d3:a949 with SMTP id d75a77b69052e-55e389577a9mr198719511cf.27.1796725480578;
        Tue, 08 Dec 2026 02:24:40 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e056386fsm111389676d6.12.2026.12.08.02.24.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:40 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 18:23:55 +0800
Subject: [PATCH v4 05/10] arm64: dts: qcom: hamoa-iot-evk: Add camera 3.3V
 regulator and CAM1 pinctrl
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
Message-Id: <20261208-hamoa_evk-v4-5-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796725451; l=1696;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=AZoLtvzWytC6XVSQISqROr6dU3wL6kQxYH4kTBTZ2yY=;
 b=iP8F+5SOc5/Usu3KdThmOlNFFMwTCEtiId1/OQ+WFXZD1UvfWTqE11plbxDV1uJ4xmJSAIGNE
 gjwV7VKrQtCCJ6nHxrzfT7H2QkOHvV1PkyGBe+vM5mPlmJuQb3n6bcI
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-GUID: pCz-TpxHx_92j6SYOxFDpQqYJSyKocBq
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17dae9 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=RSBLeK-T4UO3RqISSHwA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX3g0tDYLspeY+
 0pGHyubpvrHuOnokoLMsGFs6fVSqKIp7rn4zIt/RDVcb4wapLCtVFiO51m6iUxHl1vdkNiH+nX3
 KqkDu2ldshTk6Suh3B2dJu0zmQVF3v4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXzlD3JMye9uL4
 t8/FflWiYm+iAxdTPGMLp/bj8a7l1+uuWOPPV7CpOhKhxturJeugznip0/1+5TXWZ1mobo3hbAp
 GzZvwRYlXgvAOqoqpz3mPsKr2lsga0XwAQg05+1YMzDRFxdSnWqWnfU+Lim6ftcn/ReN5qnn7gQ
 IIPVimdmOXpGJhnVBm4AaKcl/MNPNz+0fs0S2OMwnAcT/gWYIRs/PR7Pys69aHjvQXAvLBv35XL
 r820RMBkJthPGCUsytQtI8hieus1dcH/08o2/zjIDxElJ531deEXm6XkXWNV6vHx2FzQDR9Wrbt
 ajEh4lDb85xoTb+j9xaenZu6WUB/IR0ljEmF6OjEGlm/SVNA/Oc8T3+6mV09UK51Puj0JF4wuHV
 2RaQcVwXHy/5ITTB0yswLTJqwcj5eaANiGVn/ckuIfgmRkExuzBLVFbadKSD36lJlYgkWTM+ReJ
 lqFlhfJRfVXF0jG89sw==
X-Proofpoint-ORIG-GUID: pCz-TpxHx_92j6SYOxFDpQqYJSyKocBq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

The Hamoa IoT EVK provides a 3.3V supply for the CAM1 connector, switched
by TLMM GPIO19. Describe it as a fixed regulator together with its enable
pin state, and add the CAM1 reset pin state, so that camera module
overlays can reference them.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
index 561d16b64213e180a375b1f73a7590a827f60909..86f1f86d633b5d9aba1e0638694c0fd8a88ae50d 100644
--- a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
+++ b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
@@ -221,6 +221,21 @@ pmic_glink_ss2_con_sbu_in: endpoint {
 		};
 	};
 
+	vreg_cam1_3p3: regulator-cam1-3p3 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_CAM1_3P3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		startup-delay-us = <1000>;
+
+		gpio = <&tlmm 19 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		pinctrl-0 = <&cam1_reg_en>;
+		pinctrl-names = "default";
+	};
+
 	vreg_nvme: regulator-nvme {
 		compatible = "regulator-fixed";
 
@@ -1251,6 +1266,20 @@ right_tweeter: speaker@0,1 {
 };
 
 &tlmm {
+	cam_reset1_default: cam-reset1-default-state {
+		pins = "gpio110";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	cam1_reg_en: cam1-reg-en-state {
+		pins = "gpio19";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	ec_int_n_default: ec-int-n-state {
 		pins = "gpio66";
 		function = "gpio";

-- 
2.34.1

