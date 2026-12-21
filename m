Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833803;
	b=cQ/BjDw8UBOTuH3+MUpBzcDI6GplzdfD0x4toKPADIGIIF1eNmZeg94pZZ1oYqRAjcQN
	 lCFzorpVFLFoy/5V39xWysPYQnhegrZfgXbAf3xlBL9A3LjwqpK4t+eV3WbYmStECYi61
	 Lb3OexaXNYrtaGae1EMOEKPMGoIaZIPmu0ltiBv4Iaum4RHkl6fLF29iwVGtoIDlAfcOa
	 HQ12ezwCX71szOiZDyC1xRB9GinGV+zQiC6XNj4ohA0AALGfge1zEiY0qHHuaKcN7Ti96
	 RjZb+5PPBBgbqKor7d2TB2IUB9JhZvixrSnD/+v47JC6sjuYhRNdVUixrHATAgup3sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833803;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ML9tCq3/n1qFsbS04uPlTWAzQeW8dZ7EFn3dXWXTCpo=;
	b=WMSjlG+BJb6Y1dZkNftfwE7Xw7q5mS+3XTZ7SlfCEI1N0DCz08rKhtVAlzGM4gmSf0mw
	 QHOtIqqZOqJQOlg/it1vMKd/Rlz+n5iv/BoPHh7qq6OvPG3Y028H9ovx5lisLvr2+YbVW
	 lbAYREFXzzW0XoakZjjOQkXBY3o2/x7tzcLt4rbWoCFiKQiYqY5XAZR3CSJDYCH5kI9Qv
	 6bkqCo+fL+eyD8o6dhcbJq62VP+dX5geVm/k7hyhrc+G0hG0pvlKSNvXGlKIAR4Y84I14
	 rV4eYDhamkxRBHk4Aa1NnsuhKJF7bK4FFatodGol7d1j0OWv+8si9hpgd2CuxOGq/ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="GNl/tlrF";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b4ouPFe8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A5A606A33E
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84A5A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GNl/tlrF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b4ouPFe8
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL627Rj3319080
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:16:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ML9tCq3/n1qFsbS04uPlTWAzQeW8dZ7EFn3dXWXTCpo=; b=GNl/tlrFukqYZBDs
	h8Z/xO/hIGsAq0MvkeOirswTIzcgWdvkeHoscsrLHPHcXR449VN2RAgYG9/T0XZ6
	gHWHoM5DLxLXFY8gIkknfCiT3RZn+Ot/oLZblpzD1Oqm0S+nZcoFZM1x6Oo1569O
	Pamprc8B1RjLqn/ynp2C/FxSdyDZAyO3o1JTg/yYGvYiPy8DIuij/w2BKhbkBxpb
	3Fug2wEWOx6tDPeO/Ib/fUxv0FQFbZBVCB7cPh+WTm+sfbY+q1MXNCJwNcffKxi0
	rLZ3tciCrlvx6ItKgsiYhwlHUn1lMdNjkr+QZmGhIfwQ3deugD+QS5CXrqII+kTa
	CZhnCQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6r1nr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:16:41 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f53522770cso30450065ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833800; x=1798438600; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ML9tCq3/n1qFsbS04uPlTWAzQeW8dZ7EFn3dXWXTCpo=;
        b=b4ouPFe8jvw0inP5HFsB3/MZOkNbTDfQWr2BnZPI249tIjPGPB/R7Sh9R90Cj28hu4
         cvWL/GaFD5txaMdzMJBZKdEefXxle6NBrFS+CR4VkHnovpEvuAD7tyHjYGbv449ea7tq
         YELWYm0g6qUdQPkD8sxS5jmQdDisQnaqAOow9g/nsMb99W11kb0hKZQm7CskTVOO3+Uy
         Ekgyqbr+VNQBPqI0Y460nFQGrna+J0JydwgwlK/hCvCPo3RzfOnVcl7dnt8482xCQ88f
         UI4qRJeidPpRzMkGF45knwrsg+kB5PVG5k1E6tFnkGoD2fTOPMOiomOwJaZQUwsyIidy
         ktqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833800; x=1798438600;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ML9tCq3/n1qFsbS04uPlTWAzQeW8dZ7EFn3dXWXTCpo=;
        b=Gwbjrnj4HaKr/MCtEoNzeKJa168BYYmXfhjAOWk7CCx9RMlsBBa1+gu5N/SYy5fQ+8
         d66CwKexjCeHWoJYFPidUikj1nFS/R0XuGOfE56luD7m/P7CUJimhS3smVELwu2/hxnV
         2VLrk2ehUZ1qfg+BBNyBzE+jLiNiPiD2fjI0Bp7fMDURxOxMjOpGT7S+TPqWGMiOAuu1
         mvpQPF8YqA5IoMy2Zq2rqC/nPooqO2wSc9m3aOUFzNSQJbLdYJAgJO75I6N7WbPhbW/a
         KjiEa1Z4fmn7X0AlA8Q9qnQVk4z0jYWP/yMIPTv4WxhWA0vEdF70tyooTF6gMtW3cZRT
         03vg==
X-Forwarded-Encrypted: i=1; AL+hErGL/CYQs9DfTvGNTIo+vrHNKYyAgJLV3cEdwDrL879lARxIKbKVIEWzLEUrNZW4ppQMjPOI3ogEAZowiwQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLdECcIMH7z1dRLB21Mmf1NTK1ijeboPm9sbA4fUcu+UOKnKV9
	F4PwmMEMOOQcShMa/2I4rHqLw5fde9prKugK+RzPY7PuXY1qsFXqkbAobCoIoiAtTLxnziGjbPQ
	iEedx9iNa5WrsZsZTU0jHovfOruBKRSJjT9Emt9UQo930L01U+1M5QzPafv+WcNpjbUU=
X-Gm-Gg: AZFdTZdTlQOWFvrRS1xuxm5hlWTFhbJDMAno3zMPqElYH4O+q5bRQrFp28Hb46ptEsJ
	mK3JEFFaxLvoYk1hOmLqf/jcm47vxM77lifFqUQBT7RHv10M8zdY7erjLVIY+H68mgsFCbut1mc
	d+jTigQ/ZJcP2IeN6hc6Ll+W0P18RxdcVVXftRo29dPe6SHRKbESl4985vxCI1M19McOzmpajdx
	7ihGEvW2H3K7udcUbpWdpKRVdfpa6B8Px6UGMYtz4Clut7dQI16PAiwIZ7nZmgvKxTL0oiaw/SG
	rsZwEbMqesvkfHck2BA1Zj02kZnE1tWDsKyJ4HP+WBRw6A9ifcbERgZ7uV27emjkkQ32LwBmQJo
	YMnLndGp+8cKM1a5i2JyqkGKEkhF+QTdmD1+FUtdJlDkU5B0iNTMWFfxXnSabrWmJJfGRZyC1cV
	oAesKACCyT
X-Received: by 2002:a17:903:110c:b0:2ef:dd60:39c0 with SMTP id d9443c01a7336-2f58cca145bmr50980865ad.9.1797833800274;
        Sun, 20 Dec 2026 22:16:40 -0800 (PST)
X-Received: by 2002:a17:903:110c:b0:2ef:dd60:39c0 with SMTP id d9443c01a7336-2f58cca145bmr50980715ad.9.1797833799842;
        Sun, 20 Dec 2026 22:16:39 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:39 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:12 +0530
Subject: [PATCH v4 14/14] arm64: dts: qcom: hamoa: Add GP M/N clock
 controller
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-14-48b583f54dd6@oss.qualcomm.com>
References: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
In-Reply-To: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX6Qr3xdOFmElf
 k+oGhNVC5QJIkz12G+IzfZ+eWVOXNFInJn7GjZvOFoernyxNohCai6XkVTQgVQtmqv4E9YXx2H2
 cAoQX0cAfAHZZ1OnuaNAgM5gftMj4WU=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b28c449 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=DO2NJgmpt7y3e2KGL1IA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: WcopWJYRXL3z-CbeSWeYWj736ABA6krI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX1FhSPJS5mQ60
 VyqUGVaBSianN1com30TCyDNpjP0y/F6R+FSZwPnY9clA8W8iDyf1cYzg66UEGar3oMoeUfb3wi
 LP2NsVN2QRy8+xRMeha5Y83/Gc7SGSzXcBQigHNRlyQ6awmJzHOWxOs4uNUfQCUum7T18ZfXlju
 Mo6h9/ZAijgI9TQG1Gal6/E1H7DCE/ZNPwzo1Hx47Duni1YgTqGNNBjQcrUoKxS75Kp3bhjL/6t
 mqDavKgMFh/DBO4eb9CovDe6NGMlaPD/pr+pCxcZ+VY40WrTkn829Y9T1pUh4TInyq4vEDhd45v
 PtRVWSNLocCWq9SDAPwHrv9L9LOh2nW+lUhsMfQ4iw8m1qqztOy8yeGiMNMF3uI14osb5kUMRqq
 vOsKMNsfcrkgSKtNGin4qW1nD3hWCTUJcrMhFzrHoilusjpAJKndVVPnfpZCKONgHyYFCuVITgq
 +/tIrfkmYFmJo3vLvCg==
X-Proofpoint-GUID: WcopWJYRXL3z-CbeSWeYWj736ABA6krI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for Hamoa.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio53. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 7d540e8394522471484bfecfd54af05dba036bd2..012f8960f433a900384b2d4c0fa374fe7f051326 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -5126,6 +5126,20 @@ opp-202000000 {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,x1e80100-gp-mnd", "qcom,sc7280-gp-mnd";
+			reg = <0x0 0x088d3000 0x0 0x1000>;
+			clocks = <&gcc GCC_PDM_XO4_CLK>,
+				 <&gcc GCC_PDM_AHB_CLK>;
+			clock-names = "pdm", "ahb";
+			#clock-cells = <0>;
+			pinctrl-0 = <&gp_mn_active>;
+			pinctrl-names = "default";
+			assigned-clocks = <&gcc GCC_PDM_XO4_CLK>;
+			assigned-clock-rates = <4800000>;
+			status = "disabled";
+		};
+
 		usb_2_hsphy: phy@88e0000 {
 			compatible = "qcom,x1e80100-snps-eusb2-phy",
 				     "qcom,sm8550-snps-eusb2-phy";
@@ -6452,6 +6466,13 @@ qup_i2c12_data_clk: qup-i2c12-data-clk-state {
 				bias-pull-up = <2200>;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio53";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			qup_i2c13_data_clk: qup-i2c13-data-clk-state {
 				/* SDA, SCL */
 				pins = "gpio52", "gpio53";

-- 
2.34.1

