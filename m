Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833777;
	b=o4wMQrij0VQsydL5FtcXg9r4ZYVZS/5Vy5agVpuldHs33/JcQOuR5uMzBzTaXI62dznr
	 n0v4LptRhtfS8HFFiR3HySD1CKcpJbYNaHdo5eWOYXZtoXx3yK8TC8jhljO/r687jEg4K
	 hAyl4cHNnrzWIdsGLvWbxJiq0VsZN2DGUuSxu9ycMmpMgSrgCr0yZlO/lHT+UjOsToDHm
	 izCV3UiYjk05CYAnseny/KS+FFK3DnoVQayvuQFKF+iYNiTMy1blWjhXSi1+i5FU9CZ2p
	 FIZM0HI3QrgI3NoLuE8UWynkJf7MoYj5ifNPe4gclKvCLc3oqeySkZ7vj37fFsEbZnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833777;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ViGYy8g8+pl0NrLDw6q3K0ozvnNO9NmmJs8fhO97TN0=;
	b=ot2F5eOUgMaa5Ufx2GgrPt6+Cnl6pNIAZUhZm7FYCl1nqWwpnFbzckjKc6RfHZMMGsyL
	 2YthIMKTEWu5annbhuhiB9ZO2UeueNH0kRSR5SYopqAn5U9ZX7Bo6xsQWYst1AS5/4NKk
	 mmrstsv397q446d22/ASplM4CBKXuxh5Ls+FVPesXFgRD4h606Klg/XiF/G0eFuiWka8j
	 9q/bd2ztA/Foq9zlw4aqqyTVCP7mJIOFxUcdhtXm7LQZYJGhtAdiEv8mxltmsBobLgEA1
	 p+6llnaSw65Km4ou6v15GJBneB98KlzLLyQRUC2IE654i0e4akcXUjF7ts/0zIcP0bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Aqw1lhKw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bTU92GGO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5A4606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E5A4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Aqw1lhKw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bTU92GGO
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4bcp63668789
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:16:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ViGYy8g8+pl0NrLDw6q3K0ozvnNO9NmmJs8fhO97TN0=; b=Aqw1lhKwRfBEW6Yo
	Shv7x1C2XAdnvoN3NxiC8naT+ZqwglAvjCIsuhW/s60XvTQbKJ4cf8/cPWuXVZI8
	QVkei03kDPHywGs/pSeVIAQTQzg8EMdlHeYFkxPOGgJVWnGmXaGbXxAM8xEEmy8S
	PTabcb1FDZhSclidkJYGhRPLwzHcbJ6FsVVbAF4KgNhRgtRoCYwOGi3qwCxdrPsW
	xTJ8fhefFs8AqEzqJGjjAzxtV5C1IFEC+QJ1GtDkHoEIEJcziVJaxZD5d8FwvQsT
	nrxhavSDEWxvdl8NhF1yHADybZpmxYH7FwEE+oL5uPGYEWMnrM2oIQ6I0kxSUTVI
	SZv5xA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nw8ma-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:16:15 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f7316bfdd6so4211575ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:16:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833774; x=1798438574; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ViGYy8g8+pl0NrLDw6q3K0ozvnNO9NmmJs8fhO97TN0=;
        b=bTU92GGO3VCao3SIEcDyCqRdR32zhL0rV+JsPyLJ1OF5FdStQkLU8f2+HQI0Qvj7Bp
         0w0RbEgd/BsvNWvPngzytzZoS4vu1Zv9gmRcKNwuqQSDbQwMgV2Sfa4ROqC02fHIHkzG
         YLA12FahFZzjsbSyxXfYfpvS8ywHtzgrhGYfqV3nIy6oPWV3WSICsSX3GWL3TDNG7Fyn
         JVELlL+wJloWSotZco/aQJx2L3ayCa1k0+JXVuLbL2/TVnwv3OtSNI/6AgzWwok2CRjV
         BsdbRMsnuJAegYclQY0SGPkAAEv1SNepFrnAHouZcc4YAqux2GV982/G8YWS/sBh3o1p
         kSGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833774; x=1798438574;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ViGYy8g8+pl0NrLDw6q3K0ozvnNO9NmmJs8fhO97TN0=;
        b=fZN3ttGFeXN+1R6pWETv8DwkG3Qs6Al6HQi0Os/Mj9WqANgmjKbTs9lUk2kHHCRZ4O
         IY5c2rlRGyRuTbKIYWWeqdWaqNqZxqFZ+g4UOm66Osu633TuGSY6RqK4gu1X13gsRfgq
         s+V0oFY2LxCqDdUNfkxjZ5dvQqnhAuFCa1spQZWqVDJFgDLaYSDaEAYdlstjh9Dq3Jp+
         JJxaiZjPTClfi1dB+xGixxsIvBPoz691KPCEgM22RwISc+GldWp69UtarPVSqNMIVnda
         GORQK9uDq2d3hyMs7HTHaNgtwi3rgilsBRQrTi+NsB7oj3UVVfySSCpb12gfXe8w3QK2
         THIw==
X-Forwarded-Encrypted: i=1; AL+hErFjbwNDEFfpAur8R2S5FZv0Dgd9UTs6A7ivklvvEPOPUBoXLk3z3nm2YiB2Dh6zblJi8LU9lfH0qK0e3eM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGt5p9K9W6FCPdGSADCqCgAyqAHznt9wDsVts7a8XNsUTPx3yxN
	Gw3NxVpRPOq6ZVAHRh30gKabaazVeEWwZ7KgDKI5VZB9CL5cLOkDORNnkZaA3Q1bCoDh1jDLm+b
	+xs8BbKhvCmuethA6Qeoya0EMcTJ9iMahtsmrS+FabhrRNzQT/DX2d0K6SqORRJOlyxU=
X-Gm-Gg: AZFdTZcvQT4dIFuKk4yhwQmkon6UHJ5gkWNXq1n5iysPzNFkKhmLaJA91KzfhvnQGSh
	UkrBQvhnc0yGZogOjT6//a8Yo1ibQqU9ek1ANCIHImPkPRIpdeTDxJu04QRSl6pZCOHV8zLKvYB
	Tpt7sBr23k78YUXPvOXvfi3J4EJno/d4HmSuZ/qH2TEYn4nUKJqKBHAbhMB8zBTh6+3Tpw7pYSP
	4/QMhBVQm1qwS0wa6PC32PyLtpkoGW9Lle44UJaa8jVeZYIzaeFveM7gloObFEeI7mCrTyukN3R
	nzX0H3Qh0Yh6siPUTTL/4Cs74QvjJBOE3l/ZM4Hr2c2OUct/RTxgJosBnoZbltIX59pf/koiW92
	nbzv8D0sbBJllBFRnsE3agRawRwLx+FxTfMmMmAIPTcw+Jl45EQ1e5QaDKSMdBZ5nubqJQP7LKx
	vt6Czv+7v/
X-Received: by 2002:a17:902:d2c5:b0:2f5:961a:4f22 with SMTP id d9443c01a7336-2f5961a526cmr47106115ad.18.1797833774472;
        Sun, 20 Dec 2026 22:16:14 -0800 (PST)
X-Received: by 2002:a17:902:d2c5:b0:2f5:961a:4f22 with SMTP id d9443c01a7336-2f5961a526cmr47105905ad.18.1797833774013;
        Sun, 20 Dec 2026 22:16:14 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:13 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:08 +0530
Subject: [PATCH v4 10/14] arm64: dts: qcom: shikra: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-10-48b583f54dd6@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b28c42f cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=tsJniCoxF0iYytplHVkA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: fM68d28XjZR1Ex2H71YjrAUy5CRAq4_i
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX5LyWygJ+b0Dl
 hO5YDjTYBU8jAVRDkqPHpFJa+GPxZv8EfLoA22SIHSrTw0AhcmiJokVchPOCoO8ZPL6FNod6ws6
 Zz6gbL3BXgMfe36I/tBmG02HkywAiXAs7actnazHWjzm2Bn7T2msfUGPj9QGsV+jx45jn9/cYgd
 R7nY729H9fkB/nVx02j8lANiSAEAw9iLJKgs3GIk7Gc+rRU2RnDqbpS3TrYRqS/6nZh3iUADRCd
 7jNAvkop5724kbC4NMK/TJC64cwjkPR2vSrVn6AglABVzTIX1tojQceR639AQBiw993QdLQkyXo
 DnPOnIlA1t1Fmo1wsNPNTbjeq+JO+srJAdwvLTw3ipKJjGk40GfdWNH4/gOA6KjrnztvnBaBQXB
 n8QqUguy8wQgsAEiR1Mm6cF5n36TWaPGjJCbo9mHwaoOvqF1PsqARDQKYKWzpS0aLdErBO0ncz9
 FR8g9yjLf5To8f/02jw==
X-Proofpoint-ORIG-GUID: fM68d28XjZR1Ex2H71YjrAUy5CRAq4_i
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX14wUlVNoVVsE
 SIwg6KD+c4vjO2QXPmskpyBEKr/x+IWTUW265FSOwy/UtUYxaWf0V3prvr3Uj/y52MjhtU6Eqpi
 lBhzL8fArKIja5rOhLhRGlPqs36DaEY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for Shikra.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio87. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 6860db1756982328b33a54e43de339377536954f..ba44059d4073c48d6b73e650c60b44d927317c17 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -993,6 +993,13 @@ sdc2_card_det_n: sd-card-det-n-state {
 				drive-strength = <2>;
 				bias-pull-up;
 			};
+
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio87";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
 		};
 
 		pmu@c91000 {
@@ -1306,6 +1313,20 @@ sram@4690000 {
 			reg = <0x0 0x04690000 0x0 0x14000>;
 		};
 
+		gp_mn: clock-controller@4713000 {
+			compatible = "qcom,shikra-gp-mnd", "qcom,sc7280-gp-mnd";
+			reg = <0x0 0x04713000 0x0 0x1000>;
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
 		sdhc_1: mmc@4744000 {
 			compatible = "qcom,shikra-sdhci", "qcom,sdhci-msm-v5";
 

-- 
2.34.1

