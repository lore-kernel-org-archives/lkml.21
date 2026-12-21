Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833763;
	b=sQ3gOPOyHKCVQnGPW98WrlE0q57nPR/XhRas/40DUCVfCYTWNEPCNrGwEOD73YL4gwQK
	 wKOF+JGmF9zh6HnJQwtfrb6mLcdYiPw1kSJMbhfOp/6iB08yBbruQze03EnPral1gRhLl
	 L+oX61k1RatWuzqD5GUwA+0EiidiYSNBqnLdI52BL0iSvp6lPQL1NEd302hJ6lgQkrM6d
	 ZCyau/1sca8Wo56Kn7FcBw//e7CWVPrjxzglAEJNbtxtWCeZcM23cHW3RG45bFk77Cjpg
	 C3VSXiHOoXHA3WR+MvEE0fvTHQlPA6FA2bQ28tHqzZN3OwDQYqtCp2JS5ZILb/Q1ziQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833763;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8ckrSPVsjExE0zofMEyb/7LGF90QWOS3C9OwQZge+cQ=;
	b=0s95Y3Rjpq/qwqcvnHPXsapFOhTPtX/nhTFHED/efvIUAeKoQ7WLhiaSBu7OrbRrFkH+
	 XCljD3NqWpMtQZet1g72ReVRoBxB7sHdI8VgXwvMCT8myDwwNkOvnKj5YdCASnqefWzUG
	 nV44eCxxopJGLsn6BViEtliXSjQ3MXsr6hEjjlKxcVSxViTQnJRLKQ5I5ssM0CUIDD3qB
	 FTUAdQ272KYaC01y/fzGrkmWx7x8bfVp/O8y51acCDvb570r6DAQSKZM8oC4twvVsAUC3
	 Q/jZ4UWHMWu9z+IoNldZvgg9SbfG1jb/43R00i+GkTd4YMrZJriOkKdNTZ3wbro9Kjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TPBrV1BH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YB02EmQp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF3FF606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF3FF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TPBrV1BH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YB02EmQp
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4afVX350984
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:16:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8ckrSPVsjExE0zofMEyb/7LGF90QWOS3C9OwQZge+cQ=; b=TPBrV1BH3vQuBW9o
	lrc9IklS1b48DL03WePkp0bo1jJc2CoEWbW+xdtOjVoUubC/X8gVz8+jcLw0yC43
	d9GYBp3LJdqvax6KcMP3iCiE8md7U7gVswwnE4hX1Xv//73iyu2zV0TeAleA75Xs
	EeWGa5Rq8wSJab/X5kk/d2J0gNe8JWiLrhkYVkmWtj5XRMc9l6/dLM/PzUV2SMQs
	N0lLC9gPKuvow/xE66Qu1XmMxQCAyorrDHhVeCQ5KpXE98rHFtBku3/mEYGvKncX
	ZzX7VC3nvYQSjRkxbYjVYbhPpUddS+Icj+Wv8aw5iHfh+5ctqulV5kA3g78KD/jY
	gRRYCw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79vq2x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:16:02 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f533b196e9so49398165ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833761; x=1798438561; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ckrSPVsjExE0zofMEyb/7LGF90QWOS3C9OwQZge+cQ=;
        b=YB02EmQpPuHSndhjMMm6SUwBJJYd/UTt1gRscARCDVh6yqpL29URvxYgA93kNs3qQ5
         ltLkHnIuSdWbxlP2tIEJTVb+gBziDXAGVyeBe6KpqkMjio1rn2ppn4aArY8W6ih6x2eF
         ePt38uV2M5A43BoBgPYAwNu6fZZ4QJTHrXIj3E8If/ExAvwqEnFHjr4AROrtmthPVWkf
         lSt+X2VALzvGFJFsGJz8/klyvtUdk8fiEgh2xG6Wv1kWbfH9SC2fQUiCY0MhASANaIbw
         ZjjXMpEfl43m/H1vQtREw8QXE3o+n3rUSH47YZVlQt8tBWbF7xB+FfmcIlRazrc78h87
         BmGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833761; x=1798438561;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ckrSPVsjExE0zofMEyb/7LGF90QWOS3C9OwQZge+cQ=;
        b=Na+Y6vcQjz4yVqgJVXI/gUqf06f/uF71+ttojfvwZ7iWiEbvOLC1Q8sFQP3GKp9tYM
         /0WKgzB2OuP6jfwwSJfHcRdoGFE9XOUUF99KXIFMjSUuYX5VUN9Z4eKVhiRxUDg78ENn
         2ourTb/+OWxNaD7a6OTz2xRSiZHF/RtiflSHoGoc8WctLEs1QrGyeG0v/OVsARiYakiF
         De3ZPFN3bLvxpIM4plFx2FDNOP7+guCLAXBHhfL+ipFLb7d1j7t4iNgDKjy0SzcYuToy
         nz6HiFcUZGgf7kb3FXeEl3hPtY6jaVSzHUbqwwOmboP2lwLc4VBa9kKRvhZJnOuQCiWo
         CGuA==
X-Forwarded-Encrypted: i=1; AL+hErE+XPh+mP5E8EnPRF/2RYddr6CaywJ1pDSG7Cru3AXh01qV94NMzPqo3x2cWUPHifkLsIwqTTWdEpXWNhU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHonyqYD9XO2fL51CUBF0sGQfY0Gh9XvlkwpSQ4oZAuBV/3K9BU
	hPxEPFfnUrN8QKYCWchzInC269Jhg4Gm962ytQSoB8M4C+9NDQfjb6NTdK01nR/L4xVasZ4rTFm
	6kg8wpeVZIQAQ22uet7sChESHNFSBdVbLGF1++/rkshKGRmYzz5k1IiVgmGG6hKr8GsI=
X-Gm-Gg: AZFdTZc5ZsQ9629xnavp9rnw0FPveg8b5OKg6wc0u2lAkcbYrznjdexnC1oAXHT6V+I
	9DFOGW/W+YBzZa6gu7Qquc8/QwdlDBTegvfSmUAyzl+TIcc5Lg7bK6Zn4rkCRYLqQlXQ80qFcbJ
	wMZ9EJM0VyTsbkOa/WQwyUDMrTYQyyTrSTcFlwS6/EVOADr2Z4hsqlQI5CGxdFPQ4riuO7Y/z2n
	w8FkFHZj/tlqzstSUfJb/KAJyRIa8Es97MVWFbgSxTZzLHcpqO6Ecry/XDLZgHW/swiZ5IO6YH0
	QG63PCighiQMjS/chs+JqZEON6KkQ1ej+eh455Y2H6SIlH8mXJ55oLFxhZ5PM7+y5EURmDLD/sQ
	LWdXk2ZRIDXwFpIqe3cgpNxBMrswqWDdyU8h8ojIy86Y+qBOjhESTAQiadROKfplfkKy7i7pqJ3
	FDw1oatsTE
X-Received: by 2002:a17:902:f54e:b0:2dd:b795:9cb6 with SMTP id d9443c01a7336-2f58cfcc617mr54330015ad.21.1797833761517;
        Sun, 20 Dec 2026 22:16:01 -0800 (PST)
X-Received: by 2002:a17:902:f54e:b0:2dd:b795:9cb6 with SMTP id d9443c01a7336-2f58cfcc617mr54329945ad.21.1797833761102;
        Sun, 20 Dec 2026 22:16:01 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:00 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:06 +0530
Subject: [PATCH v4 08/14] arm64: dts: qcom: qcs615: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-8-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX8XSWDLEhM+rU
 DtfCPUHMP0gYoJko1piI8DacLEQi0P6e4zjHLw9UTFZuRVeXaFl3XdcxSm/vETrnQSrRUhqnvvv
 TOfsn1vwd7rDNVzHoeeBVv8bT0qcD7o=
X-Proofpoint-GUID: E_8TdeCum567dP1drBlBW3q_dmpE_Vrn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX7SXbpsJoIX3R
 7kQwzp4kGyN4nsCYKIqiTB7Tg5Z/pLTbfP4asUUZa+abFn2KI2NgGcUhSlEA9rWtwbl24tz7wZM
 CTKm4HEuXhBYILS35GWWEQ5KujPhMy26jD5e88VR4hZcexrIqxrjQfZ2dzezDyYaCYQ9rHfbsZq
 +zVS1VWYPNLpp2YdnUx9eJPJPK/nLXH4kvAzvB++xVUsDSPFyQwO+Zcb1gestzNsmRAYt/ipkvN
 T5d6Z/DYLsMHKA3JpGsr/ddoyNZ14REQQngmm6GZ15aMLR2FUbDGHjBLV3rx6YSI1fxfjVKMfgx
 Mo4nlRl9a7WTM+dkTAxnn7Az3JYNEG35JeAQocvfPHg8huMiO1sDbytGCPdSLTOZQyaYma+PSk+
 bUwURn00YBuG1jiAiff/83lwM1qgvjh6o8xtK+Dqb4swUjQ87ve1dHUorq9hN2hIesK9DlKVnGx
 Yr9/VVyrfS5cQZONs5A==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b28c422 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=pimPiyicOD4MdmKq59kA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: E_8TdeCum567dP1drBlBW3q_dmpE_Vrn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for QCS615.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio29.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index 1d74e459f892e7aa65296850816dc9ebaddbe3af..a6f195509ac2e27a4862e49e82cd9a0fda67d153 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -1626,6 +1626,13 @@ cam_mclk3_default: cam-mclk3-default-state {
 				bias-disable;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio29";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			cci_i2c0_default: cci-i2c0-default-state {
 				/* SDA, SCL */
 				pins = "gpio32", "gpio33";
@@ -4031,6 +4038,20 @@ opp-202000000 {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,qcs615-gp-mnd", "qcom,sc7280-gp-mnd";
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
 		qspi: spi@88df000 {
 			compatible = "qcom,qcs615-qspi",
 				     "qcom,qspi-v1";

-- 
2.34.1

