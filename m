Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318815;
	b=gpD7dvvDVIbDWTNbOH58JxCG6/ArLXnbHmmbXL6Hw9X4OIHGoRCeqdowIl5Njyks+81Y
	 VbHi9Eh8SgspahVBcSYaTnDotS0Fxm+yZJcmOC0GRKEfHhXWUaMsyVSMM99wUzWg/5yoE
	 t7Lg5iq7bAPZWyUDaJbyTFz2PINa0LnxAS6Yf2p0rdAa+h8/NxgS42EbEFTlrRZ3Nj9+e
	 EaUcZFXWF70l4Hb5CmiJZMgqNvregD5ImYIdIcRC+pSbJm+mRePM5mUP0rGbh6mGOoqjw
	 iOhRwcDqtyQJhqC8ci2q7CjkXSBQr37ZqeuVNi9V9EjCpNin6gvvk9ysI1j20BEnxBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318815;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BlirIxSZf6bmxGq7YpyQGQCf/+GhsuDBl3EyEkecXdk=;
	b=VIXFALDpRX5YIP21Z3/vjbKkKb8Sa1ziuJVqROxjWgh7xcHnoC4HSuegi4scHyyVH1pZ
	 krIFaLrm3gimbyIf8Q1n/c1XlTL3LnGknZLL3fFk2Ix8mf8BkE0/CNI89PklW+ehPpDpN
	 5vU2bjCaetTSBSKIaL3MdkQSdZoewbwBNgdxoVSAaV7088urFaiCPKDqclH68Qy/evS3w
	 wI831idbk3DoR51xPAnuYft+08OBLlYuZOdAJkB8zg9rMLQRkOXjX66dt89O+07MtYIB+
	 qaHkNurkUCk6EIbu018L8mFF4sOAC7kbbg79IIXulXSvo0zk9TG8JwNQbIQP65fgDtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="n7kYr0/2";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T4+iu4w0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C22F606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C22F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n7kYr0/2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T4+iu4w0
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GKZq3215674
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:13:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BlirIxSZf6bmxGq7YpyQGQCf/+GhsuDBl3EyEkecXdk=; b=n7kYr0/2Tb/pS9nO
	P4mSWSCFjSw801b6hx00sBmXn8RD6aLWhPPsg/kClJ3W/Kk3Pff2P4lSzqWBGaxK
	kaPyAlAevw4dEOcFgOp782EGM0vG1VNa40TjjFTh4klDCm8q1uSPs3egjFp6LYWT
	v349L++TdWN7k5tZqEQLff/c87VCb5dKQUC7UUDOsOL/THh/2Tcw7Tkimd3nY6CC
	T7HtWyC9T9cWk5ue87V9PqWFIUK8eNund1NaTs+8pv6jstVapW/YjXBj4t9YYd2N
	AAXQYGkYTbb0/Dj/O8GG97o21KwxryVLm6FYjIkkL/z8TOT3Q/t8GHiZ/GpP47GV
	ngzoNg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gsv36-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:13:34 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so523747a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797318814; x=1797923614; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BlirIxSZf6bmxGq7YpyQGQCf/+GhsuDBl3EyEkecXdk=;
        b=T4+iu4w0BHRqWe7Gp3MbAr79UZ063OeTtW4iosBmNGu844J+T113/4VkzVUBlz4HMb
         3jQaYHKNXqPfhJeOgLBCRn92rv6IDYQCYyWukMVt9Z0utj9KJTxYP1Np+9U8xLDrvTV5
         2Jy0sGNh7MenQTwnIyS0XMI8Lsv5FoRRqNDnP7ubH9Vpy/pnpHNgEmsmf1wIto/sUh9U
         KV+s0cqFFd7aE/gsRB8UYNMFe6mloKTI/uG8CNRdjtFdERT+AVZhSJlCLhOODLLZ26Uo
         bLHezx/+7Gf+tnfr7NaxfubRzSg4VBZwR/alcpwGq/gHsWj57KsTc9B7SKqjsUUQFBcF
         HByA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797318814; x=1797923614;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BlirIxSZf6bmxGq7YpyQGQCf/+GhsuDBl3EyEkecXdk=;
        b=JGIlHgcQxgtUvP1VaKHLPPxnvk/Zx8Tf6UnNgiE0x/nn4sqbO35v3H96z8tZBrfdFC
         WFHXnB0LmVDv02+xmHJ9AwyGgu5PT6f/TWBj39SZgWCG3hsA5vc2Wn3oLk3Q+QT93rzi
         qMKmPoyi6v1pyhc1Lf03JLWSyzvPGkYc59WTpYyt6Rv8rRp5u/ck0xll0Um5R9AJKBHe
         SXW5ZmTH3K430axAbRfwf9IlAAttxczDASs/xy6duqQurIqlMjWrnU99QCnE1a4S6Xwf
         99qsLwCKuyxcCfo+JvZpjI+uL99DFsaQOLCwD86JI6VHqv6u9SdS7Vl57ynGfiqeW6AR
         GTuA==
X-Forwarded-Encrypted: i=1; AL+hErGzxUvgkddTtfYDk3ROfrA88msOSQOSOZdKhb8hWf1woGWs7gNY66h+JJ9T8Kokc0bunjq1yZ3JYb17fLI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9RZA1qIIcUaF4aL88T+PypvQyWgZ2JXuDBivOLVzfvETKYWC4
	zyLeOYMd8KURpJcAgybQBRu0zT2vrRvDxY3UjVIgivGKl75eiAUWsxRYkXMXcVJcTTfXW+QIqEj
	KSHsc34NYnTC+nga+sTWVK8slBbd9/ShBcxWTESVrOqSY/uSD4x9SLfT5LgNfbHHqaLE=
X-Gm-Gg: AZFdTZdvNUtVrmNAG1cJbojWh9xG934TiMMz3CoF/3122ZL7XK46UeCWrZUEEw3RJ8E
	AR/XQ/q7D6PoQZr8Sd/JBL6NT3XMjZfZ7Oak3CDdylPjyjqsgBJSoPJAG7XY6fVUvywWbQtKQEd
	TJrbBzp9xpK9xEcAQY+v0CzOLjYnFGklytvsYuqOtOCFSSBhFX8EDDwAuvZRvtF50m+0zatCIDf
	uB80Tas5468OD/LjkzK8l0ygvGLFCHjQJcyCFmzs8wegpaFHiTPhQfN+lOcNW9zsUlj+OMjag4G
	7gNLxhUrMHdkUBBa5rpJJj+mTeYcMW386gmVc10v1qUXT0lECC5mMlc1Dkw3K1DupCJog73TBSp
	Yc7sbjT59Htj9+PxdY6MntRTb2MHMLRjuZ8V2BRcwQbZBv+N+FAY4twkqU54GVD+4zcAmcXrpL4
	Gw
X-Received: by 2002:a17:90b:4aca:b0:3b5:728d:2d22 with SMTP id 98e67ed59e1d1-3b931499134mr1202228a91.31.1797318813952;
        Mon, 14 Dec 2026 23:13:33 -0800 (PST)
X-Received: by 2002:a17:90b:4aca:b0:3b5:728d:2d22 with SMTP id 98e67ed59e1d1-3b931499134mr1202206a91.31.1797318813441;
        Mon, 14 Dec 2026 23:13:33 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm1995588a91.16.2026.12.14.23.13.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:13:33 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:42:46 +0530
Subject: [PATCH v3 4/4] arm64: dts: qcom: glymur-crd: Enable HDMI output
 via PS195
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
Message-Id: <20261215-mahua-hdmi-v3-4-be6111fdcc8e@oss.qualcomm.com>
References: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
In-Reply-To: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Andrzej Hajda <andrzej.hajda@intel.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jonas Karlman <jonas@kwiboo.se>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Nabige Aala <nabige.aala@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797318777; l=5462;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=37UsKuIwaKWHcFBVzJZRBAMRKKeqrpomz2ljS87crks=;
 b=s5x4/sEVXBwCqtIMqmzzdBhwvVnpH+j/LxoeoLTObXCyTYABVQ0BvuggDRRDGUsFVO6rB22Kt
 eM9WCXF1tjbAnTRCDJ9FlJMod/4TVEqaqbH5r62F18dnUGwUioeytNK
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX8rYakBzrDzTh
 KiUFb62TYw/nYU4rX47KSfIgT+FigZiATitL/syiuWpB7ZurT8okyG5GlnQhEpvDy2g3cJDhsFL
 4yGoGF13EMlhx6zCGvjgSXHIyVsQvBM=
X-Proofpoint-ORIG-GUID: fGj2OcED-98WarPDmYFEeHUKQwFI9-lC
X-Proofpoint-GUID: fGj2OcED-98WarPDmYFEeHUKQwFI9-lC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX/xAbJTkbM+n1
 uVd7Elzv5PLhR0vE/um5eeMQG1dsla25dOL/mr1cgcYW9KCpJMe6jKwn2zGA/oOu2/ZQjv6q9yg
 9WRu4t46aptzj9HwNqJd5t2ytY5wXu7vvX6nlDfqQX0UZ0g+JTgvbUsJdJ1FOPMjtN09SdCwKe+
 x5b80Junt1gajUAQkL2jG2z2XEIorFI7KwYWlwA6Jbj6dqpLA1vinsnDKqr45tvGsGZ179vxkM7
 4LxgQxWQgFCckppzE6L9ny5lRe7Ly3PYICtmm5HD4oeZ8ccaQ+6MbefGoZsy01f1X+bxv3hassG
 v3MGK9y++55lgLeIUPNpjf1hMf4I77NNzPPdZ9ef1N3fQeT1WnRcktEmiL/hARd3A+MJ8g/X7o4
 b9TOH3BET534Z0778tD+oluAsAE5V6TgTawX+jxw5y6CqeJqq0sGUsKTjAILvdzrFNuK8P82H58
 oQ7ivgS9Zv/7me9z6qw==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b20e89e cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=4OHBDxuNJHQT2aTpCosA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150028

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Enable HDMI output on Glymur CoB/SiP, Mahua and Kalambo CRDs through
their shared glymur-crd.dtsi.

Describe the PS195 on i2c13 (qup1_se5, GPIO52=SDA GPIO53=SCL). The
PS195 GPIO11 is pulled high on this board, selecting I2C slave address
0x48. Add the three HDMI power supplies with their regulator-enable
GPIOs and pinctrl states.

Connect the four-lane DP2 path through the USB2 QMP combo PHY to the
PS195 DisplayPort input, and wire the PS195 HDMI output to the HDMI
connector. Add the GPIO126 HPD pinctrl state to glymur.dtsi.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 147 +++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/glymur.dtsi     |   6 ++
 2 files changed, 153 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 5960980a67dc..1b3f36a050b4 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -63,6 +63,17 @@ switch-lid {
 		};
 	};
 
+	hdmi-connector {
+		compatible = "hdmi-connector";
+		type = "a";
+
+		port {
+			hdmi_con: endpoint {
+				remote-endpoint = <&hdmi_bridge_out>;
+			};
+		};
+	};
+
 	pmic-glink {
 		compatible = "qcom,glymur-pmic-glink",
 			     "qcom,pmic-glink";
@@ -142,6 +153,53 @@ vreg_edp_3p3: regulator-edp-3p3 {
 		regulator-boot-on;
 	};
 
+	vreg_hdmi_0p95: regulator-hdmi-0p95 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_HDMI_0P95";
+		regulator-min-microvolt = <950000>;
+		regulator-max-microvolt = <950000>;
+
+		gpio = <&tlmm 55 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		startup-delay-us = <1000>;
+
+		pinctrl-0 = <&hdmi_0p95_reg_en>;
+		pinctrl-names = "default";
+	};
+
+	vreg_hdmi_1p2: regulator-hdmi-1p2 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_HDMI_1P2";
+		regulator-min-microvolt = <1200000>;
+		regulator-max-microvolt = <1200000>;
+
+		vin-supply = <&vreg_l18b0>;
+
+		gpio = <&tlmm 54 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		startup-delay-us = <2000>;
+
+		pinctrl-0 = <&hdmi_1p2_reg_en>;
+		pinctrl-names = "default";
+	};
+
+	vreg_hdmi_3p3: regulator-hdmi-3p3 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_HDMI_3P3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+
+		gpio = <&tlmm 170 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		startup-delay-us = <2000>;
+
+		pinctrl-0 = <&hdmi_3p3_reg_en>;
+		pinctrl-names = "default";
+	};
+
 	vreg_misc_3p3: regulator-misc-3p3 {
 		compatible = "regulator-fixed";
 
@@ -558,6 +616,40 @@ touchscreen@38 {
 	};
 };
 
+&i2c13 {
+	status = "okay";
+
+	hdmi-bridge@48 {
+		compatible = "parade,ps195";
+		reg = <0x48>;
+
+		vdd09-supply = <&vreg_hdmi_0p95>;
+		vdd12-supply = <&vreg_hdmi_1p2>;
+		vdd33-supply = <&vreg_hdmi_3p3>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				hdmi_bridge_in: endpoint {
+					remote-endpoint = <&usb_2_qmpphy_out_dp>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				hdmi_bridge_out: endpoint {
+					remote-endpoint = <&hdmi_con>;
+				};
+			};
+		};
+	};
+};
+
 &lpass_vamacro {
 	pinctrl-0 = <&dmic01_default>, <&dmic23_default>, <&dmic45_default>;
 	pinctrl-names = "default";
@@ -584,6 +676,17 @@ &mdss_dp1_out {
 	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
 };
 
+&mdss_dp2 {
+	pinctrl-0 = <&usb2_dp_hot_plug_detect>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&mdss_dp2_out {
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+};
+
 &mdss_dp3 {
 	/delete-property/ #sound-dai-cells;
 
@@ -895,6 +998,27 @@ ec_int_n_default: ec-int-n-state {
 		bias-disable;
 	};
 
+	hdmi_0p95_reg_en: hdmi-0p95-reg-en-state {
+		pins = "gpio55";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	hdmi_1p2_reg_en: hdmi-1p2-reg-en-state {
+		pins = "gpio54";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	hdmi_3p3_reg_en: hdmi-3p3-reg-en-state {
+		pins = "gpio170";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	kybd_default: kybd-default-state {
 		pins = "gpio67";
 		function = "gpio";
@@ -1105,6 +1229,29 @@ &usb_1_qmpphy_out {
 	remote-endpoint = <&pmic_glink_ss_in1>;
 };
 
+&usb_2_qmpphy {
+	/delete-property/ mode-switch;
+	/delete-property/ orientation-switch;
+
+	status = "okay";
+
+	ports {
+		port@0 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			/delete-node/ endpoint;
+
+			usb_2_qmpphy_out_dp: endpoint@0 {
+				reg = <0>;
+
+				data-lanes = <3 2 1 0>;
+				remote-endpoint = <&hdmi_bridge_in>;
+			};
+		};
+	};
+};
+
 &usb_hs {
 	dr_mode = "host";
 
diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 2e347c7e8f43..76c48d939ba7 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -7012,6 +7012,12 @@ data-pins {
 					bias-pull-up;
 				};
 			};
+
+			usb2_dp_hot_plug_detect: usb2-dp-hot-plug-detect-state {
+				pins = "gpio126";
+				function = "usb2_dp";
+				bias-disable;
+			};
 		};
 
 		ctcu@10001000 {

-- 
2.34.1

