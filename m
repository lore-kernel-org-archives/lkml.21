Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310775;
	b=KgK2QcwZ6IUndC7A0QL107hDfQ04e2cIzeUVacP+voMuE0yqUjjNGJDw6p0Kx4YEnqnI
	 4F+AmUMsXVMyaPROfsdQ1NeG1AUIpQX248Jd6R9eIIK4Vtoyr4IZv9cWWHBxK5zql+oNP
	 CcBPkq5Y0iayAJxwjoc3uKc22APY2V9uC4qzNjAvxIs4sZ022fIPSMayEBc1QNu8GpmjU
	 JPmUF1T9gCYiVsv2Rr5g+j3P7p5q41B8cCUmeDyjBTHF9ZXvkw4RzmAj+8Zh1Aoz/4rx2
	 ISOWi41KAL0y3x8PMhuzy/LNvClf42C9mhjrw9M9Cv0kWfFoqeJOjxbOYYo3fKhn1oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310775;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0lKymM5c0cJ/8bpvG4VSpnSpPdnGwEhzUluhouaOojE=;
	b=2JG1XORVO+53Mg1ACsoxpXK5O8Q9D+WkKQEV6F862Yi9mbtgQaxiL0jrRiUD9N0BOuPQ
	 cCEs7GfrJhJoi7tRf/ly82SStghMjSDXZJVLOyz0fjGIVqXb4vBgJmxExrTIaYtxU90Kz
	 5WKdpsHlWYbP/J4AbIpG/Q1ZUrATcGoXPUxiKI/Zcn2yCBL4+/rWCkr8ErxWuymqvoPSI
	 +Dv1vWuQMPamg6/DkigyFaPisF6ZW5p0yhUUz8XNzpIHO5PkbnvAFsVmD83e54CmR1kk3
	 rPjlYpFbk1MLRZ5HYTOOsVyY+SdBw2sIU9OWTghjTsDSJyHEUw9S7DrzYyuUGxURlDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I7wEpPko;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iSv3YIOg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6769A606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6769A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I7wEpPko;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iSv3YIOg
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EtuUq3799727
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 15:12:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=0lKymM5c0cJ/8bpvG4VSpnSpPdnGwEhzUlu
	houaOojE=; b=I7wEpPkou79fOcsLWeh/zHhT/iNRuZ034UsMibHKh9c/2l1xdFi
	3vYCGnMErz7qpm7Dc+qfK3SAPvujIa8WXfh+Fx3He9sjMDeg0xn5FYT0gGjdO1/i
	Ak3gtMZdjO9/70qVmB+P8sVAsCYgrX5QwyqTUOREJIO6cVfxPdVd9kN4tT4xvJ32
	tVVRKh0IXaDcZlhkzuyj9VodxbkZoW8KA6zQgOqicqmgAAcss4NmABIogs3jx/Q1
	mu/TgoZtBtmaAmTl7ZF3NplsINVuBMv/29DMie/fKzUoAyPh4bcpr/dZPxyBR06P
	4A9jGLqjdwCS+NCw9h/TSrIccFDMrrE6KFg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb7xq0s0v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 15:12:52 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f17b9759d2so27661445ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796310772; x=1796915572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0lKymM5c0cJ/8bpvG4VSpnSpPdnGwEhzUluhouaOojE=;
        b=iSv3YIOgDk4xup2Soh3TzmAZGjxTqiUHhvxpiB+iaAkIrjFjjaCeKt1pf/7lC2gq+F
         gk7g+IvJG2mBCQGBEN6OR3afJgIXYvJ2/pi1Kar+BXnfZfemNsq5hEKurZwQrWie+aNt
         caasLP6+dnAEHEBR70eChHGO4UFU07lCPMLUuavHB24jxKiauwaVzlkHaZjR3jLpVozZ
         +5NpHBTtJGL0Ckl+9vviAalqAVQh/pJcBmrOy2/eEC4ZXjbeQmWf7gWXCrIqUO5xBbuK
         BzWlI6FmiwYJiI50XXd2VH24UJlCXSnLzIXWi7rqgZU6lsUNYupGHFhtph97d/+CDHzf
         5o/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310772; x=1796915572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0lKymM5c0cJ/8bpvG4VSpnSpPdnGwEhzUluhouaOojE=;
        b=C0IgtFx6ihgj6c0cj4Awn8G62Jxw3Y39s8AtJoQFaG8yEgqrcRtN22+dqy/2hMBX8B
         8mrGLBXtqcTxzT8D2YRhmuI54GP/5mR6mcr5X1mAxbH3YKuJKLdIg38f/qjvTUzC9ElY
         XQD67IYKbquwkDr5RLhimeHledcedXX9Gr5a/aIgEX92jOvjcH/N2qbOSALAG/FG+TRJ
         +tAdS2g7lqiddC4uv9GTfz4kgR2VWtLYef9bqgHB5mmREcfRC7f3swV1ufDv+oGyG13E
         u/znjCLD4jtWFQ+fMvb0gnRs68JrxWwnkcOkMneQrvQBgBR9Qs3bAxMsvoXbvc+hvW8b
         Dznw==
X-Forwarded-Encrypted: i=1; AL+hErFdkU/QVq9Z4QdFcgfXbCVsPw4KOB74koJhPO0fGBeniubsrGpjslQYHOE0tK7+9BOoL3D0CkeZy0LBBKo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mgbkcvkeZiA4FAVzfQMMZqcGecMTHiVXzT2TnqjdlhNmzoi3A
	OaXu14gz2LFhF+CFPExdgtPeSKBWFczvWFUdaoy0/zCFKUMf6ipw9rtBOb/9hWPgbK9YyChNvt5
	W+DX3dlV++q0yzywx/lPjJq8RkPiO6+hWhAC6GZ6UnXGJ285X8TLo+li0WEDZoO8QmqA=
X-Gm-Gg: AZFdTZfuEX5kJoDHQ60RtyLg45SdPRwm/LxUa4UI+U6XlAOVOotiDV3aeyS/XBgTqux
	Vks+WkRhYPg37aZs6i83KGparh8l6NKotCYgsZZB8P22jOvkyMq+48Rp4QqwALKyh6D9rKV1Zu5
	eFndXIX3WwCFqZcEUtdyYjo9TOWU/7I4F7ULON0hJM4UK6KQAv5DqvAMVwaauTGkyziLIXRvcAW
	MRCmzKOG7mHk16yt+YscB2njo8YhcVwO5m1Rcqw38UoLp8oWznMxMeNCRVGDeioYSmxM/hAoOo3
	SMAhn7jAgedw5Q833Vxu/q1GuSLXj4C1O0KEjiPqo8f3vSK7p5McCDet1yN5DBHjL9kfrZgK7aR
	qWXy1UA1xac2cjc5HCSp50hd5ck608Odv8eFP8Aj/A1p9G6yLS3JRyNufwQIbzQyngfZ3C+IU3q
	SWDAzc/wVzJENqXhX+5gyS8nqU8YwHYYtBBOjv
X-Received: by 2002:a17:902:ec81:b0:2f0:44b2:648a with SMTP id d9443c01a7336-2f161981dcemr110789205ad.42.1796310771436;
        Thu, 03 Dec 2026 07:12:51 -0800 (PST)
X-Received: by 2002:a17:902:ec81:b0:2f0:44b2:648a with SMTP id d9443c01a7336-2f161981dcemr110788935ad.42.1796310770881;
        Thu, 03 Dec 2026 07:12:50 -0800 (PST)
Received: from ap-kernel-sh04-lnx.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f07d6d4bddsm193437255ad.62.2026.12.03.07.12.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:12:50 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH RESEND] arm64: dts: qcom: nord: Fix GPI DMA wiring of QUP SPI engines
Date: Thu,  3 Dec 2026 23:12:26 +0800
Message-ID: <20261203151226.4108394-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MCBTYWx0ZWRfX4/EhlYYqhhkE
 TD/sE+4Evh7HK8dry2LQeqIRo98IcCrbBYJYkfGo8/idVifNHEHqAaX1636BxhQV/UY8a2h8brS
 EQeloL3vhGOWB6TfeLsDwFbE5dhfa0c=
X-Proofpoint-ORIG-GUID: VmKAOoY79bOsHkM06KRICt-SGvXwKUmB
X-Proofpoint-GUID: VmKAOoY79bOsHkM06KRICt-SGvXwKUmB
X-Authority-Analysis: v=2.4 cv=cMh1IVeN c=1 sm=1 tr=0 ts=6b1186f4 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=if-8UaqqpKS-Wo8cnIYA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MCBTYWx0ZWRfX+ezwrXQ+OcfT
 VkWe6d3m+t/F87OXdwrG25I9qc4PbQoBaBEHHZ7sWXKf8zgUOAtZokrJHSckIsKiuX7pYzjUmi3
 hv2sWQR9lBnGwOxkYjU5HUQY6EI0m+nlJU8Y/S/taBfkf0cDzXQVLbDb+dCgihou8DCGtM7x4K+
 YRUoNAp51QMyaIP4tK13gY30kZLQTPn16nGBVXVMOMGCk2VWDKrMCs+EU8mWUsHtjIXtghQKyHU
 DIhG6cXXUX1SLCQGgR0JwPG1k6IrbaplvSbA2H0sga8NKuoMxXUFENdArV1v6hefdtWBXalJ7C0
 KNCEmpo8fyqUDXuWeyJAOeghamyGA33dIOywrceKn+30ZbW+A0Gm9dxIy7TrxNYtffaGojIUl5j
 C05AyW+5dZK12wIeFecVR2r7iTRTRejAqEOmRG+Q++roRItvUgpBENCHvh4Akp1uXdoSKWSMHfR
 YpbX3pD12T5tqjlNfRQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030060

Commit d8005dd04efc ("arm64: dts: qcom: nord: wire up GPI DMA for QUP
I2C/SPI engines") put the QCOM_GPI_SPI channels of SE 0-3, 7, 8, 11
and 12 into the uartN nodes instead of their spiN siblings, and left
spi4 and spi14..spi19 without any. The UART nodes now carry dmas
properties the GENI UART binding doesn't allow, and 15 of 18 SPI
engines can't use GPI DMA.

Move the channels from the UART nodes to the SPI nodes, and add the
missing ones for spi4 and spi14..spi19.

Fixes: d8005dd04efc ("arm64: dts: qcom: nord: wire up GPI DMA for QUP I2C/SPI engines")
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
Rebase on Bjorn's arm64-for-7.5 branch to avoid applying issue.

 arch/arm64/boot/dts/qcom/nord.dtsi | 92 +++++++++++++++++++-----------
 1 file changed, 60 insertions(+), 32 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index 5e3fa74a1fee..ced5319ef26b 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -1086,6 +1086,10 @@ spi14: spi@880000 {
 				reg = <0x0 0x00880000 0x0 0x4000>;
 				interrupts = <GIC_SPI 373 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma2 0 0 QCOM_GPI_SPI>,
+				       <&gpi_dma2 1 0 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1117,6 +1121,10 @@ spi15: spi@884000 {
 				reg = <0x0 0x00884000 0x0 0x4000>;
 				interrupts = <GIC_SPI 583 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma2 0 1 QCOM_GPI_SPI>,
+				       <&gpi_dma2 1 1 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1148,6 +1156,10 @@ spi16: spi@888000 {
 				reg = <0x0 0x00888000 0x0 0x4000>;
 				interrupts = <GIC_SPI 584 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma2 0 2 QCOM_GPI_SPI>,
+				       <&gpi_dma2 1 2 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1179,6 +1191,10 @@ spi17: spi@88c000 {
 				reg = <0x0 0x0088c000 0x0 0x4000>;
 				interrupts = <GIC_SPI 585 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma2 0 3 QCOM_GPI_SPI>,
+				       <&gpi_dma2 1 3 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1210,6 +1226,10 @@ spi18: spi@890000 {
 				reg = <0x0 0x00890000 0x0 0x4000>;
 				interrupts = <GIC_SPI 586 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma2 0 4 QCOM_GPI_SPI>,
+				       <&gpi_dma2 1 4 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1241,6 +1261,10 @@ spi19: spi@894000 {
 				reg = <0x0 0x00894000 0x0 0x4000>;
 				interrupts = <GIC_SPI 587 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma2 0 5 QCOM_GPI_SPI>,
+				       <&gpi_dma2 1 5 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1337,6 +1361,10 @@ spi0: spi@980000 {
 				reg = <0x0 0x00980000 0x0 0x4000>;
 				interrupts = <GIC_SPI 314 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma0 0 0 QCOM_GPI_SPI>,
+				       <&gpi_dma0 1 0 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1345,10 +1373,6 @@ uart0: serial@980000 {
 				reg = <0x0 0x00980000 0x0 0x4000>;
 				interrupts = <GIC_SPI 314 IRQ_TYPE_LEVEL_HIGH>;
 
-				dmas = <&gpi_dma0 0 0 QCOM_GPI_SPI>,
-				       <&gpi_dma0 1 0 QCOM_GPI_SPI>;
-				dma-names = "tx", "rx";
-
 				status = "disabled";
 			};
 
@@ -1372,6 +1396,10 @@ spi1: spi@984000 {
 				reg = <0x0 0x00984000 0x0 0x4000>;
 				interrupts = <GIC_SPI 513 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma0 0 1 QCOM_GPI_SPI>,
+				       <&gpi_dma0 1 1 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1380,10 +1408,6 @@ uart1: serial@984000 {
 				reg = <0x0 0x00984000 0x0 0x4000>;
 				interrupts = <GIC_SPI 513 IRQ_TYPE_LEVEL_HIGH>;
 
-				dmas = <&gpi_dma0 0 1 QCOM_GPI_SPI>,
-				       <&gpi_dma0 1 1 QCOM_GPI_SPI>;
-				dma-names = "tx", "rx";
-
 				status = "disabled";
 			};
 
@@ -1407,6 +1431,10 @@ spi2: spi@988000 {
 				reg = <0x0 0x00988000 0x0 0x4000>;
 				interrupts = <GIC_SPI 514 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma0 0 2 QCOM_GPI_SPI>,
+				       <&gpi_dma0 1 2 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1415,10 +1443,6 @@ uart2: serial@988000 {
 				reg = <0x0 0x00988000 0x0 0x4000>;
 				interrupts = <GIC_SPI 514 IRQ_TYPE_LEVEL_HIGH>;
 
-				dmas = <&gpi_dma0 0 2 QCOM_GPI_SPI>,
-				       <&gpi_dma0 1 2 QCOM_GPI_SPI>;
-				dma-names = "tx", "rx";
-
 				status = "disabled";
 			};
 
@@ -1442,6 +1466,10 @@ spi3: spi@98c000 {
 				reg = <0x0 0x0098c000 0x0 0x4000>;
 				interrupts = <GIC_SPI 515 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma0 0 3 QCOM_GPI_SPI>,
+				       <&gpi_dma0 1 3 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1450,10 +1478,6 @@ uart3: serial@98c000 {
 				reg = <0x0 0x0098c000 0x0 0x4000>;
 				interrupts = <GIC_SPI 515 IRQ_TYPE_LEVEL_HIGH>;
 
-				dmas = <&gpi_dma0 0 3 QCOM_GPI_SPI>,
-				       <&gpi_dma0 1 3 QCOM_GPI_SPI>;
-				dma-names = "tx", "rx";
-
 				status = "disabled";
 			};
 
@@ -1477,6 +1501,10 @@ spi4: spi@990000 {
 				reg = <0x0 0x00990000 0x0 0x4000>;
 				interrupts = <GIC_SPI 516 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma0 0 4 QCOM_GPI_SPI>,
+				       <&gpi_dma0 1 4 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1573,6 +1601,10 @@ spi7: spi@a80000 {
 				reg = <0x0 0x00a80000 0x0 0x4000>;
 				interrupts = <GIC_SPI 353 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma1 0 0 QCOM_GPI_SPI>,
+				       <&gpi_dma1 1 0 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1581,10 +1613,6 @@ uart7: serial@a80000 {
 				reg = <0x0 0x00a80000 0x0 0x4000>;
 				interrupts = <GIC_SPI 353 IRQ_TYPE_LEVEL_HIGH>;
 
-				dmas = <&gpi_dma1 0 0 QCOM_GPI_SPI>,
-				       <&gpi_dma1 1 0 QCOM_GPI_SPI>;
-				dma-names = "tx", "rx";
-
 				status = "disabled";
 			};
 
@@ -1608,6 +1636,10 @@ spi8: spi@a84000 {
 				reg = <0x0 0x00a84000 0x0 0x4000>;
 				interrupts = <GIC_SPI 354 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma1 0 1 QCOM_GPI_SPI>,
+				       <&gpi_dma1 1 1 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1616,10 +1648,6 @@ uart8: serial@a84000 {
 				reg = <0x0 0x00a84000 0x0 0x4000>;
 				interrupts = <GIC_SPI 354 IRQ_TYPE_LEVEL_HIGH>;
 
-				dmas = <&gpi_dma1 0 1 QCOM_GPI_SPI>,
-				       <&gpi_dma1 1 1 QCOM_GPI_SPI>;
-				dma-names = "tx", "rx";
-
 				status = "disabled";
 			};
 
@@ -1689,6 +1717,10 @@ spi11: spi@a90000 {
 				reg = <0x0 0x00a90000 0x0 0x4000>;
 				interrupts = <GIC_SPI 357 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma1 0 4 QCOM_GPI_SPI>,
+				       <&gpi_dma1 1 4 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1697,10 +1729,6 @@ uart11: serial@a90000 {
 				reg = <0x0 0x00a90000 0x0 0x4000>;
 				interrupts = <GIC_SPI 357 IRQ_TYPE_LEVEL_HIGH>;
 
-				dmas = <&gpi_dma1 0 4 QCOM_GPI_SPI>,
-				       <&gpi_dma1 1 4 QCOM_GPI_SPI>;
-				dma-names = "tx", "rx";
-
 				status = "disabled";
 			};
 
@@ -1724,6 +1752,10 @@ spi12: spi@a94000 {
 				reg = <0x0 0x00a94000 0x0 0x4000>;
 				interrupts = <GIC_SPI 358 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma1 0 5 QCOM_GPI_SPI>,
+				       <&gpi_dma1 1 5 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1732,10 +1764,6 @@ uart12: serial@a94000 {
 				reg = <0x0 0x00a94000 0x0 0x4000>;
 				interrupts = <GIC_SPI 358 IRQ_TYPE_LEVEL_HIGH>;
 
-				dmas = <&gpi_dma1 0 5 QCOM_GPI_SPI>,
-				       <&gpi_dma1 1 5 QCOM_GPI_SPI>;
-				dma-names = "tx", "rx";
-
 				status = "disabled";
 			};
 
-- 
2.43.0

