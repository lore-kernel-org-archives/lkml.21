Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205716;
	b=MZb9jrLpNRV1ipA9ySpd43UisonQdab2JM4tsjbz6unvhU1AgeNdyBFTHMEwuWa6rezP
	 eLztZuEsIrgByeKO9Ekijn8/z4vIO4gIs30OqxD6E4ztfD/BGubMl924jSh2aKl+P12H1
	 oGRVLiR3x4NLKgf/uApAPcg1C9lTsGnh7dgKs15X23JA3gWJ/ePhaaWy99WadhFJjxA5/
	 mnT6+OkVaJgNzV/S4qxfuJI9GVeJbSgwdlY2oF/Vx1Y6X2ZvCzhKi4sEP8J1kvPr48zWh
	 uzjdBVi75UY6twuER1Lbt5+MgamGFfzKe05eDcf5VsBJ0d9FYLKzmqO/FwXvP7D8BAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205716;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TG/g5D3WKd1t1OsZdnOKJH4Iko1nvoR7i3wnrpHSCNg=;
	b=NdVVj6qq6pnh3syI3xJ/IHxBLguJJOzQwIk8mPEVTxNApDaW7gjonMOvE4L2GOW1ZN6c
	 UyKp3WNtfGfo5JXiZo2R/O6ziQPleHtbqaj5JRzUn0bXLc0VB60QXYLzXfr3OTsnNpIMH
	 foo5trdTQoOVz4jGHBfP2zfXoMmBPdYXGq+SpQU65ZWzHsm4AFi5yBlDx6bhTDuTswME9
	 JjP91YeiMrLe7Vf/jqGJ58/1B/sq+0SlyCXQwdf6/LugezbMbQKRJ0JjLd0ljf91NSpvS
	 jUe9dOCWJ1sYVfM6xZqIV52uistZzNVWoWckxKp2EHxqyjt87LT9BO+RnVfiiIoHqPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="m2/bymdp";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WzvwtkTd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC0AC606A687
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC0AC606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m2/bymdp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WzvwtkTd
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pKVg3193146
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:01:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TG/g5D3WKd1t1OsZdnOKJH4Iko1nvoR7i3wnrpHSCNg=; b=m2/bymdpo+l7mf1Q
	Z8FZs5ERpWKtysvKXer2lY3wTq4/1l1oaTMJtIbsL0pdAiloFgAZVd6A0ZjQKDj8
	hmwcP5sHrXF82Mh+jcEjQo4JRITlhEn9WosJOh/BEin3ANj7XpHSKCDfQNkbF5PW
	3v2w/qGiNSrkfNXI5uI9n3UbiEfi7yXQVIy2JbzDmxmSmA5TNVlmVc5CXxDiKqYg
	bqvljbQcXLZM6org5rJf+1gi4Qvfj6xhKW5wDZwphn19FVEaGYSDkfHSyY4/prLe
	tBZXcVcbLhFz6mrHAfkU2PCjrYeYSS9mGecuKkhdjG2u4oq6GzENf7shXvAD8G/6
	ASzy8Q==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m93116-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:01:55 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5eac74b0596so8400934e0c.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205714; x=1796810514; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TG/g5D3WKd1t1OsZdnOKJH4Iko1nvoR7i3wnrpHSCNg=;
        b=WzvwtkTdQlinYJ7dg2ZMnhEfKnMgBR7bg+mnFpvuK0IbOfSdkcolwyT9QwsyirM2Um
         5FwS+FgpcToW4Ldh24AoqduvfKZFkrhwpumTo10OTYmb4Gekj8WI3F5LZXj1SsShUEMn
         nk4ybcZUagATXTyEwF9+Cn0syo0cQHvxOn0LbX7yaGsHrEv0m/jb1xNgNsYd81vCBA7c
         RtJ5GD78uvYAwDi10lKQ1XVIpCz8gB69iTCGc/N5CamOWPRTFNz1r/NJVDz50EKLXxlg
         ui1v7SNCS24lwrUu84r0YQFRYNea8MzsWzJPqdL9lOOWAvxF/WlIlqeXu9118Zmj+kNY
         E+ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205714; x=1796810514;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TG/g5D3WKd1t1OsZdnOKJH4Iko1nvoR7i3wnrpHSCNg=;
        b=R4D164lXfv2g3W9W5MXCsP29bxPxoIqvdtDzpcvD6m1H5aU6Bv2ReeVyrdx6q871JW
         C9pJG1SHoSxNXnA86Tl46V4SP7WUThGBZmNRLlpN2wwRfWsLXoovlNlQYdgvMQ8FpuaS
         lFrTkOh28aDpilBZvo1hnQtjYvUXZ/M2BSx0fwCNIMJLXm59grvurACuDNxC3qgplJdq
         ITPX+Xwq+L13Tyfy2sMS/4eSKoNRV6BzLHPbYQyRMWp9nPV1o8lewWzWZ336ej66j7GG
         TpqtZ15ZVNArfCh/xX326ClGb4Pw+GI/QUZS43AsxCiJYjTd6e6s5B/BYElzf00xDZGc
         W0vA==
X-Forwarded-Encrypted: i=1; AL+hErE4B96Lkr9s3PTGBmQlOr0CebXWAr30HKC6KGcRBSO0Os9NH/7//q/ZYlANZiurbE5Bm5eRMxehdzUTNVc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/is6l/UPg8P+gemTNoSbM2vCSHyJP1o0J8ty3b2fn6rEnz8+5R
	vaXCXJ6Zn+MNqNMokgN3xBs4VN2T4wK09hebpwW1zJIgKiNfmB9+SrQLRFKtGweOmGx9UhD1BXl
	vDvqs6vCRAOM7wpBS4b8sYa8uo2gCdgYaQO1BK8+28sQoBIV9m6SI8Pb/lmhrCdMmH14=
X-Gm-Gg: AZFdTZedfaM7tUIEmFZX5z3GCwKjgarmLiAKtER1l0kYUHwJ/0taqyFbBZRX5MB56Vy
	agRtZ24zypUrHKbTdGjD3y7kLF1PJkuJM4kUJLKl3rEyT+1KdQ39iaaitEtmS6VNN8g8oTvdNHF
	ZoCtJB4Pj7SDj5cH8wobVEGYeJYyq5vRyiXwdgATOmBw+pmkIPk1deZP1da3NVzz/BU2ykIofOV
	9/8QfyQ0TZa4WylgkNNwwgMO8qhjtwowEph22RVBT13qJ+Ydr1964VVgCOB5LXN6S7XyvIgEEj4
	52rxQn5hqomBo5+AJZFd66te6iQdJdyOK8LZ0HhErT+6Lj11iwnPL5QGvCGt98v9sS/Ym0MpHjG
	XYh2d2KsvI5M/txRRQ6p3q2EIb5s31eqCACJoR9ZGYwI03weAoPBLdjbApVD0YIxYVF3WqWqQaj
	P6XXEkFkQXGNHEHxDNX6oSoOFrjsJRt1Kx8Wf4i9g3+g==
X-Received: by 2002:a05:6122:4307:b0:5c9:a60b:e5a2 with SMTP id 71dfb90a1353d-5ee8af4fbdfmr24936640e0c.13.1796205714096;
        Wed, 02 Dec 2026 02:01:54 -0800 (PST)
X-Received: by 2002:a05:6122:4307:b0:5c9:a60b:e5a2 with SMTP id 71dfb90a1353d-5ee8af4fbdfmr24936574e0c.13.1796205713333;
        Wed, 02 Dec 2026 02:01:53 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.01.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:01:52 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:46 +0800
Subject: [PATCH v8 14/23] arm64: dts: qcom: sm8750: Add CCI definitions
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-14-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=7737;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=u2qOSW/HlokMmjimTqLkLdjUGEQyiJIrEHfuzMCubsc=;
 b=1GOhVfP0bY5Y6K92Nt8w2Tb4OMD91EQ6Hy8jG/dkDwKOJZMSJDEttmCQO1sQCDDAjC7kWK+UM
 FwdUcSn3J47CTyMJ8eZZJaW6MueBfufxQFdmkuQRj9d02NwTiMADQgK
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXz94eCb4JrVOo
 KYD0s5B7QR0W7oVrtWr+N8QQjMEzH2PXzEhYtqMNfmqv67Gx6PI1iWEbwPy+87qW+yBCc0DqCic
 FbK+70FHriAYF0Z3tEtoZlCNT57kJM/je3BK7Q00lgKY14NYoN8lov1C2goH2wVyDibUhQUIYL7
 XmmNAwPGcF4fmUDimq7Dg7U0tAgP2QsZrVcuhq+vLF03kyuDntTRpgLF2am+YNX/+DJ5zBDaqrB
 da09zhTHASlamg/uz25xjMiKzwPhWFcS8wR3z7dWg9OCQyDVVF+BU9xzqY5tpJATRV2jOCp4bNp
 b0lIrp0JY+SSEyezKmptS+YplzHaj8dwOQ4HP39ghms1on+skiXM96luaytrpyR0AdYNRs26wcl
 wEwHtcX4glDMGlnZaetMH9uwVsIb5yMjdoufLQQx3KCKo8HzsHzSYGxb5jQb16uHsUL9+Qeq2rw
 yKTzFLd+fudCmU4EuRA==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fec93 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=mNor4viNe7XhxCYyJL4A:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX+2aEtmJV4eOe
 QZJax9d4IfPXRIUndq2ooRJWa/PILYdwXT1adyHFoOK6gOvcHZ0v5B2jCXQ9ZB3WfbLVlIdR47e
 ccT51nmirat6ie+l8z8fRibcJCp482U=
X-Proofpoint-ORIG-GUID: alboHjUYYQ1-4IRKxsjFrAoDksFQn1mt
X-Proofpoint-GUID: alboHjUYYQ1-4IRKxsjFrAoDksFQn1mt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

SM8750 has three Camera Control Interface (CCI) controllers, each with two
I2C hosts. Add the CCI nodes and their pinctrl states.

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Co-developed-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 303 +++++++++++++++++++++++++++++++++++
 1 file changed, 303 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index c89407efa814afb4516ce352a34752ee46249c0b..91358e5d1406144b762176e584d14ab56bddc8a4 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -3517,6 +3517,117 @@ camss_csiphy5_in_port: port@5 {
 			};
 		};
 
+		cci0: cci@ac7b000 {
+			compatible = "qcom,sm8750-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0ac7b000 0x0 0x1000>;
+
+			interrupts = <GIC_SPI 426 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_0_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci0_0_default &cci0_1_default>;
+			pinctrl-1 = <&cci0_0_sleep &cci0_1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci0_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci0_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
+		cci1: cci@ac7c000 {
+			compatible = "qcom,sm8750-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0ac7c000 0x0 0x1000>;
+
+			interrupts = <GIC_SPI 427 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_1_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci1_0_default &cci1_1_default>;
+			pinctrl-1 = <&cci1_0_sleep &cci1_1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci1_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci1_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
+		cci2: cci@ac7d000 {
+			compatible = "qcom,sm8750-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0ac7d000 0x0 0x1000>;
+
+			interrupts = <GIC_SPI 428 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_2_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci2_0_default &cci2_1_default>;
+			pinctrl-1 = <&cci2_0_sleep &cci2_1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci2_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci2_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
 		csiphy0: phy@ada9000 {
 			compatible = "qcom,sm8750-csi2-phy", "qcom,kaanapali-csi2-phy";
 			reg = <0x0 0x0ada9000 0x0 0x2000>;
@@ -4317,6 +4428,198 @@ tlmm: pinctrl@f100000 {
 			gpio-ranges = <&tlmm 0 0 216>;
 			wakeup-parent = <&pdc>;
 
+			cci0_0_default: cci0-0-default-state {
+				sda-pins {
+					pins = "gpio113";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio114";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci0_0_sleep: cci0-0-sleep-state {
+				sda-pins {
+					pins = "gpio113";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio114";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci0_1_default: cci0-1-default-state {
+				sda-pins {
+					pins = "gpio115";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio116";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci0_1_sleep: cci0-1-sleep-state {
+				sda-pins {
+					pins = "gpio115";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio116";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci1_0_default: cci1-0-default-state {
+				sda-pins {
+					pins = "gpio117";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio118";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci1_0_sleep: cci1-0-sleep-state {
+				sda-pins {
+					pins = "gpio117";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio118";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci1_1_default: cci1-1-default-state {
+				sda-pins {
+					pins = "gpio111";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio164";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci1_1_sleep: cci1-1-sleep-state {
+				sda-pins {
+					pins = "gpio111";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio164";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci2_0_default: cci2-0-default-state {
+				sda-pins {
+					pins = "gpio112";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio153";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci2_0_sleep: cci2-0-sleep-state {
+				sda-pins {
+					pins = "gpio112";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio153";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci2_1_default: cci2-1-default-state {
+				sda-pins {
+					pins = "gpio119";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio120";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci2_1_sleep: cci2-1-sleep-state {
+				sda-pins {
+					pins = "gpio119";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio120";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
 			hub_i2c0_data_clk: hub-i2c0-data-clk-state {
 				/* SDA, SCL */
 				pins = "gpio64", "gpio65";

-- 
2.34.1

