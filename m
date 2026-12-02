Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205739;
	b=WUgAinm5TZiVvvBQLjrIQPAGFlZzn7Sanwpbg/jwCE5LDL3mENQthxhdNn40ZnIjIxJe
	 SPpgGGt2fQh0wxEFb23QOncsdi5mPU96WE2oIeflTxSPlPk03bVH59TXzo7B9GBJsslpq
	 Edar0dDPX25+CDy7C1QdhnCdzt83USliQy9tAZci1olfkBgavQ1N2zQMnIfMs0DKaqTat
	 ymbJ1+l5DvW43LeySYTvaKvwjE5P7/aqxpAk9Gp4vw/DSmpAZnDESKjlzcdsm2z35aqdq
	 eiT6e4ru7uyb5HicFG0lbadhcJ0FPQjlCoGfxIiC8C29tYwnhoHa1N6aSk0cjmPLtCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205739;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pcq/kMJROlh9gJT2mT/rWA+q5uT3WgcffAd4N8JnEOU=;
	b=iF0k7vybFbUWATfwXjj74c/6uLxdPTCssM7Ho5s/w3dNiDR3U3KAgJIUxxQ0ZcEpjKde
	 unBBugDsah92eyfMNto/rHVpdArhTFNrjifYCGCkE71Imz4GGFoIlSCpieXaDGfK6yPdF
	 i9eK/SS9XwW479ytXLoQjEa2BrpKe1Hz/EE+DrQBHWrI1NXyGDI931dwQM5KqE4chpXv7
	 73ySEkjvivRc51h6utujMU/BZIifWcAYhM0uGKL8PQF92U74SZ1+RbTrzvfD1ex2ntOhW
	 +Fpi34a57Dp6HYYTVDlUM4JDXTVTQ3Yho4uE6fAsgBDnqWPGEBxDXx2nrv8iN4RZGJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YTxSPn79;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y3045LBe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FBA9606A690
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FBA9606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YTxSPn79;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y3045LBe
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pLcf3193169
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:02:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pcq/kMJROlh9gJT2mT/rWA+q5uT3WgcffAd4N8JnEOU=; b=YTxSPn79CArjX/9e
	RnGjB5qiMLVkkgsFfDxrww5GeLGczu7D/G8w7SZs39CZKcizizCmEhShrivB1Dae
	nYVGRu4ogXTxsvx8J2Sot5vg1cGagAeCDiDZVGqURGnRZycsZLOd12hoqXRyRvYk
	2FV1a9DTowGSkKHc9udLQiJoMpEVyoxP1pJrRRBijukZuFnxDeAaYYrGLheNWHk7
	7jfYTtQClyZ3eBqL2EsP1fCW7kIjhIAfnxzizGflXkJ+b+09k3SxR0/M3+3nZws6
	ccW1+yew+ZJNNSmZ8j9lD/n/iHVg7wfEWTL2aYTWnPxc8B2RaSCCxSTaZNFOR6vX
	9wQPKQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m93143-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:02:18 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92134f1eb00so171835496d6.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205737; x=1796810537; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pcq/kMJROlh9gJT2mT/rWA+q5uT3WgcffAd4N8JnEOU=;
        b=Y3045LBemxnfqLvJcfL31+Ja1naSkhPPNBHRiLe0sOEjrp3T9EDCmeDi3AzJycC6Kd
         3gKFxWFvN9XstJfEiRR9eRIUQjk/r16dmyZsv3NNY87RN5rjUYzGhZahXK57EYAElcXn
         pCggKJFWZmRnk9gNuDCb1WmBtJCEmtPhLRXe9xaRVcwO3Xy3qsQwEgEJmW3bzTXXI+F2
         7aFJnR8BzZN2ihQxYislE+IGgEY+GZ4ZIdlZgfY+30vU+KyXHkPlacGX5LnO+ZOhBVEU
         9U+t5QBVwmg3Dfy1kVeWH7l5QgrUVAGn5zMc7SAXM7m66GJKy+bjT5Fw7VwIKmKSDPsf
         YpMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205737; x=1796810537;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pcq/kMJROlh9gJT2mT/rWA+q5uT3WgcffAd4N8JnEOU=;
        b=cWu3fBC5ENz8friLoJEh/yBACInTCaep3Nx1v/2kNxn3Eg7XSv6jl+eGYZ0k17vdCb
         hlvxkauOQuQVZKbER72z/BdOhjVyJTHdoa/+O3vCA0wWWE3S6Wms9U3DlBsCB5uXjM9i
         j6vg6i4nY2bQCArUQPXJUI6PyLlitBoD+ENE1dFZmiI33WLakV2/Lbsnt6EPCxKvc/o3
         Z0EC1LmBqQI+GVK7HM/pB8AjI0wznpAeWaIhIhESxSt7vXKc4vSfoJFlrKHoO8v8Qydm
         lUsk5RC5q2klgwHbwf1rkAqoN6WoR4n2/AG2KIXCrAphYrxtF+/tLNRaibNaZIM+d5qD
         FCOA==
X-Forwarded-Encrypted: i=1; AL+hErEf72FujgmCgXCiUuS978B0oU5+y+zHXS0A5zZp8hotmfyUaUkuSs5MkvYsmzmhic51CMNUMFwORiNK+2E=@vger.kernel.org
X-Gm-Message-State: APuU4Z8SRowoeeijbPLjIgcRpPjIbkJBZMm7Dyz8wjR1SPKZRkzJhU12
	+YjGBcEb9DEnaVqF4koYshKqhWbzhefphLhvsRFIaw2kZzM3sIjJj3R4KvhhzEOAlvKxuc5Bc9A
	a+Sh3hLWvHLZXDCal7etz26iyQ+W6ovuwkgYEzB7LhFQXMUABnOo6n2vlVmJ01okZqtM=
X-Gm-Gg: AZFdTZflpZ7W4UgahKlJoGo1Gsi96veWtpC3cash767GwYAryFEA6lahiVRLkQMJKpw
	maOtNQIKnjRmW5uOn11aNXexkbHOYraTkte9oNG43GpzX1xoxMDbOQbywTmUGjyx8LR4e8lGgY6
	Nc2Tk5ep1GCB5+MR8A9YYMhBwwEm4nADT7iBucaIuutwmhR7xUsm75+bQiI/tgNpyHhrotZ0cTA
	l+sz3OT+AkmQmepWM73qJhD6VHsMR5BYm+S9Paz6DI6xEDMNSJjnhpBKvrelIlLLH59Da1taTgd
	OibKlXhiwPgA4LiWBS3b35CJZge9ioVhOlzxe/84zXTjNEkSpxU76e/e0Ij/NAxjrNrV2FkToOU
	LLopapy9SJys2lkwfdAlVED+jzBrNcAcO9EhMf95GtN0z/NzIcCwZ5N+4BeXLyMtCUmx+ZOn+M4
	nYibdiz1TBQY9unVCAUBOjNgocWEeOsqHqXz9PxR7LRg==
X-Received: by 2002:a05:6214:1c0c:b0:921:21c4:1d53 with SMTP id 6a1803df08f44-92134b9cd13mr768868316d6.50.1796205737436;
        Wed, 02 Dec 2026 02:02:17 -0800 (PST)
X-Received: by 2002:a05:6214:1c0c:b0:921:21c4:1d53 with SMTP id 6a1803df08f44-92134b9cd13mr768867566d6.50.1796205736878;
        Wed, 02 Dec 2026 02:02:16 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.02.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:02:16 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:49 +0800
Subject: [PATCH v8 17/23] arm64: dts: qcom: sm8750-mtp: Enable S5KJN1
 camera sensor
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-17-a07210023c55@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=2630;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=ydDbbVc2OcV3d79MHnzt/4TrRY/6XS54que98UReiFM=;
 b=4uPs46QF9+8W4LsmOIrRmQoCYM9uy1JifIBh+o2/I3lkGVaA+xPh2ItRNHB/xjgtwy9PEiDyS
 rSrUcl1UXANBMzlB62LsMhZC62RuxVsd0r7MqmG/858FXUnvAXNr3TQ
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX6WCctVP0ZlgO
 n90T8squobA/g7pnl3SQJo14Yh41xtPQYW1Duvao+oA15PpVgqlRKd+GAU1xPzTaziYYKTAww5Y
 H53+EA3Elysd9menpB9iw/pBIFnGQi/8aI3t+eQ1V5qYZ1pHzzB+5gmtuO9rUQNf0K19LwJEm2e
 +xsMMO+3f6fpyZM3oY039GB/p/2L9eF2dtHDXVoaUhwr4MAyl+MzRmX3dNTEHrtw4FTB9ZIElh7
 3H78b+VkE8qN44LmAa3EYfgW+7X42C+dTJhPmkJu4YhpMRZgs2q4WWaJqYOY12/xUZc7wORS55x
 HReR7VxVlWhg91LokEJyEhiHg6DNrb31AG7LHLaJiKEh9vuHMwQ7iiqeFC327XPmS5eGQ4F2VKg
 BBmlLvlJVF1DFoba2Jb5iMQXBQKs6dD+f0w/o5kjSJq3hbOO0Er0Yu2GzOqSHX1yfyFDTyXvleF
 jD2m2w6raSOnW8fSIeQ==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fecaa cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=2P3Xd4wR9g5NvcxdGpwA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX1pwONeKDXJPU
 bpg8ryLlKA7h3WiVGYvw6VOP9j+PXTlwRBCKtJIoz5z9WuRgJouBKA8Pik9CYY3rQ0zg4GY1xSW
 a78OePsmdaUbjLa64ljFU9S0uLwZQYo=
X-Proofpoint-ORIG-GUID: _zQNCQeUdRGfdxnUdTyMEHSwMzgzfc7s
X-Proofpoint-GUID: _zQNCQeUdRGfdxnUdTyMEHSwMzgzfc7s
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039

Enable CAMSS, CCI1 and CSIPHY3 on the SM8750 MTP board. The S5KJN1
camera sensor is connected to CCI1 I2C bus 0, uses MCLK3 at 24 MHz and
connects to CSIPHY3 over a 4-lane D-PHY link.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750-mtp.dts | 71 +++++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750-mtp.dts b/arch/arm64/boot/dts/qcom/sm8750-mtp.dts
index 64bc1cec612efaef39ae1f567cc92fae12217233..9934c6510eb217417663600fe1862ba755b0800a 100644
--- a/arch/arm64/boot/dts/qcom/sm8750-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/sm8750-mtp.dts
@@ -7,6 +7,7 @@
 
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/leds/common.h>
+#include <dt-bindings/media/video-interfaces.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "sm8750.dtsi"
 #include "pm8010.dtsi"
@@ -935,6 +936,69 @@ vreg_l7n_3p3: ldo7 {
 	};
 };
 
+&camss {
+	status = "okay";
+};
+
+&camss_csiphy3_in_port {
+	camss_csiphy3_in_ep: endpoint {
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&csiphy3_out_ep>;
+	};
+};
+
+&cci1 {
+	status = "okay";
+};
+
+&cci1_i2c0 {
+	camera@56 {
+		compatible = "samsung,s5kjn1";
+		reg = <0x56>;
+
+		reset-gpios = <&tlmm 109 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&cam_mclk3_default &cam3_reset_default>;
+		pinctrl-names = "default";
+
+		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK3_CLK>;
+		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK3_CLK>;
+		assigned-clock-rates = <24000000>;
+
+		vdda-supply = <&vreg_l4m_2p8>;
+		vddd-supply = <&vreg_l2m_1p056>;
+		vddio-supply = <&vreg_l5m_1p8>;
+
+		port {
+			s5kjn1_out_ep: endpoint {
+				data-lanes = <1 2 3 4>;
+				link-frequencies = /bits/ 64 <700000000>;
+				remote-endpoint = <&csiphy3_in_ep>;
+			};
+		};
+	};
+};
+
+&csiphy3 {
+	vdda-0p9-supply = <&vreg_l1f_0p88>;
+	vdda-1p2-supply = <&vreg_l3g_1p2>;
+
+	status = "okay";
+};
+
+&csiphy3_in_port {
+	csiphy3_in_ep: endpoint {
+		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&s5kjn1_out_ep>;
+	};
+};
+
+&csiphy3_out_port {
+	csiphy3_out_ep: endpoint {
+		remote-endpoint = <&camss_csiphy3_in_ep>;
+	};
+};
+
 &gpu {
 	status = "okay";
 };
@@ -1327,6 +1391,13 @@ sw-ctrl-pins {
 		};
 	};
 
+	cam3_reset_default: cam3-reset-default-state {
+		pins = "gpio109";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	sdc2_card_det_n: sd-card-det-n-state {
 		pins = "gpio55";
 		function = "gpio";

-- 
2.34.1

