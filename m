Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833796;
	b=sClOiscA/b/KdHnfssZFta8Y7C+znp8u0dZHCimIhMJGlTBV7QaTOEeOPppHfcYTq6CE
	 KsU+0ppPYoZcxtS4eH8fSkC3uoUnOaofGrtjrO5zcWc8PnQbTDPZTC9cytNIPZ/e+JZVk
	 9F6c9UGrKF2vjSMkcrbbzz59qL/klz491jJS8HoPghnVL5Q5jXjmmjYQa/z6dbxjNRzz+
	 c5EFTKlWpaeE85q4IJ4X/JQ/4PYNV1i8tZXv1biEXbTGfDVe+dEzfotrXZ+TEHTN42pxD
	 lAhyHcuRhJp4b8xtUsIAvVVWR0Lfj5ueOgb3Z89h3/lYZCxAiH/Qco8jXJAcw5rIozQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833796;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hdK2wAheGfcuJqLlzTSAS32QAwCeZiG6m8Jxt+gIafg=;
	b=u5gaRl/kzfm9WkxElEUHKvs5yU24OVNolGftS/kPZ+/AOGENoej1q35U6J+wXXKE5Q1e
	 kKKjkHZzdvyahW2ng/LCsiSB0c+w1uosR3+C/vwK111ZC81w6X5e80SpyOPNXRGWYw9YA
	 BJqCkB3844ISPpC5+LviP7yTXm/8AzyfA4k6Q42GSj0DAi2bm3tq78vpZwK5+8OHfn/PJ
	 Y/0KMEeksSDIbxtsS4hwlzEn+Fh/GQZ9YbejHnFxnw/bnaiia1YjV+d0vq617pAOtBqVq
	 0iz9YVHC8kjVUzy69mhYsN76klOpVby9ebWg/i6VhqLpeB6DdEOlKyjuXMn3TibYwWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VcQmSQxC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H9oU8q08;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13280606A33C
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13280606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VcQmSQxC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H9oU8q08
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4agJj2525054
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:16:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hdK2wAheGfcuJqLlzTSAS32QAwCeZiG6m8Jxt+gIafg=; b=VcQmSQxCqkd4Z5Kd
	WS7FR/k3DnNxz+6deUqC3OWNJKtlNUkSsxpwLT7mX2Z1oOZwoNi/OMqUVVCa/coq
	kxBBzZ2sXL6XCtGhPPxZu7kCHFH8R8Q7uenINANEJkFMOuf51JYReIH4O0AfITgg
	eQb55kR7ysk9s1bj43p8nkOznEeIplD3EQg5MiJ8u7CK/XQ3xnwqo4AoPVjs33eH
	4GCAJmXpcrc7uFPKAPMwFULt80aIwrpHp0VfAjEv/RAVMG0AGJ0uc2HvSTA55A1K
	apX1AL3QG7wJ444+RzzjocFN8F6e12ULHlmJEIQN+G5laxTwoWH9yMSefVoNLXsM
	mj0TuQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hvygh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:16:34 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f02c63901aso36228945ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833794; x=1798438594; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hdK2wAheGfcuJqLlzTSAS32QAwCeZiG6m8Jxt+gIafg=;
        b=H9oU8q08AzKaTScjwjG7so41r+sEVJ9hJ9oyhPE0ECHE59TMVQhs1HavooHri5V087
         h30XBIpoy0AgK7WqxZxnFPBLhf15a/sMxXoUnTS3c2BIdbKr5iIOq9dyBX4znCAYpcet
         M0yFamzWDiv+YX7abto/xrYW0xVf1HPkSCA2N4mhXtEGuotVNumpPQvvXyUdkNLBF4Z9
         DtGM5/CSobpUo3y9l853JmRJWKUt9QwamKhbqEYq5J2z1T4SXctWVFB5zbPGP8gfJPX2
         n7d8Al1HxSdZrhs2WPs4g4jJLQjbce6qOVrnYRkRnB06BSxTxyI6T0n4iR39+7WSOUmC
         7n1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833794; x=1798438594;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hdK2wAheGfcuJqLlzTSAS32QAwCeZiG6m8Jxt+gIafg=;
        b=SQudTGz46+oRwHLhWbFgAiLrn29bZs5Wzhu8DMSD8nxVaOGKMUrEufayuSpFai+Eu4
         lu6LGzBkAIJt7N5WjolDPcPlSek1YMHh2yMwXMDMU0bPl7jHCWeGNDDgI2JjzH21UM8g
         cPUH9oYjDBHO+Z8P4gJD2u90x/wom56hwBOKfr5e2ih27nsCRad4hmv+eN/hl+U/CIE6
         p5W1MFlafYRgtLQU+dALEnKH9O7sfCenr6RHodRj9Q5bIcxIal8IHl/iyr/xzoteO8Mt
         Pbj0+otJRwbs7lF8EmTAiH1aiHD2TJm4YWvJIGQ1cn/Ky3pm3ypObFJUdWomktGKWfNc
         nnCA==
X-Forwarded-Encrypted: i=1; AL+hErFhaAVOnKbG10SizZnzUtf/MM6buAB034Cz+evAV4qxlcGBNfLSwT0D+uB8xVe4coptrhrKHwVV5OHtUEM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTzqK7KLX7eq7YPZDi94B9RKc/0BUvjsB5HkCBx3peN0ew3aIr
	Ta36XwTG5Nfr15KFNNL195gZHNLZyDVplpWsJy1Otc8/EFS0FOdmRwUqTo5IDXbcfJhEW5Xj2HD
	9ok9bgjzZmT8fUy+TZG2xzz1tudkEVyAodvqQkf6qQOcBC53bZdXUkgQjVlIuuyCzltw=
X-Gm-Gg: AZFdTZeD1WVfy/7w/uB/UQwYX6AqUBX0PN48MSOf1VawGnYwYeBePdHNzx2LR9ghRne
	DyiZWc4QskBvgBwm2H9eByyNq+NfXlS7YtS+UARIFcgIs9c7KmMLr68F+cLzy3TlLrOs2hE/a6W
	+cK/tfh/0WriNPdt8Z6Rq9yO1u5w48UMHZxzv+FcBNn2gkpZQXDb72f3JW4moaAM2Tpm94nHYsw
	yPZtucPnIsDvt7mgEFPJQ4uaJdBpn0lSb5wwR4ZBVvwZDY1JWJOJpN67kFmrTCR0K8qPfIHyKa7
	eXB1cwV/9Uu+l/9hCXzPYDl2Xddx7OV7kCsGMVqLVXRK2y4dS4fQC7ukbpopvJ+MQ83rqjwR0Ud
	GeYrgVhZESlX5esaA/BfoZ5y3dOJbbyW9f4GTl0wwh8zCoszB9YubbQwZ5PxL5ia8ndJkjE+c+0
	EGoG/a7PkA
X-Received: by 2002:a17:902:f687:b0:2f5:a183:fab4 with SMTP id d9443c01a7336-2f5a183fbbbmr45082375ad.60.1797833793843;
        Sun, 20 Dec 2026 22:16:33 -0800 (PST)
X-Received: by 2002:a17:902:f687:b0:2f5:a183:fab4 with SMTP id d9443c01a7336-2f5a183fbbbmr45082095ad.60.1797833793354;
        Sun, 20 Dec 2026 22:16:33 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:33 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:11 +0530
Subject: [PATCH v4 13/14] arm64: dts: qcom: glymur: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-13-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-GUID: fSPWWiODsBFu4BXzqlZ1x7MtjOOaci-C
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX4C5Q1cb8+uGn
 DHJMmxawjSh40RCZr/Jsn+jEOwUZpFQBVtmm5/iVbtT9oA/Y577vdSO+Y2BEOduz3+sjqonHj//
 Opk+gLMyqrN6btd+uRMSlAZ21h3r/Us=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX+udtCpvLiwRm
 QTewvaMVm4eXvZ2Yc3EHkUoRa4Y1yyCw2Ziz5/DbE+ffMIiVxqdtMbpT+KyHpkRM6FwdU96GJvU
 IHnrs9XIOA+ss5RW1TlaQ7eogEYiv/dgV+6PGYfZbLhfyczADyo8peQzqrU4Z0cJoXHU7rp86Ca
 AS6j2U3Ko0cgmcC9t7xEoPvwkoeHwNfNkAscAIqZIwlZh5jn8MAEqEadd9Kq/K/exD6j4Q0DwIp
 X/er/lw5t1f79x0JOJ+h2h8CjgobZoKpIZtAbFDWbiPHnCoEQMHrH1FJAIYSoe3mnVyifpmxA6A
 Gs6tm1y3dbdiskj45RC0srW4tXHi9VilU3n4So3qXMzINnY5k8xXieXhEPy1u/+uQ+ijEuwrzYv
 JqhaR2fIiceSELIFXvTTt8Zf/g+fjpQ+hHMplXCcDSTdyiRk3NG3NTY2zB0Yp41aWfi9suPIxxg
 iBJTSAHvExrrNObk22A==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b28c442 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=pimPiyicOD4MdmKq59kA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: fSPWWiODsBFu4BXzqlZ1x7MtjOOaci-C
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for Glymur.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio53. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 2e347c7e8f4326912f89fc24dfb151675aab07e8..bd12b98eb0a7445a33c043adf982da0df882c7e2 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -5077,6 +5077,20 @@ opp-202000000 {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,glymur-gp-mnd", "qcom,sc7280-gp-mnd";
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
 			compatible = "qcom,glymur-m31-eusb2-phy",
 				     "qcom,sm8750-m31-eusb2-phy";
@@ -6418,6 +6432,13 @@ qup_i2c12_data_clk: qup-i2c12-data-clk-state {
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

