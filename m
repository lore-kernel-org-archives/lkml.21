Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205778;
	b=Z58HpPnwGmiV77a5xOATDwaa7fZ8xBJF+dEAsNluKBof+0Z7N+S93MSDGn+nxGn2/WKp
	 jGhaX7XPW2B5YJaX8/JuOsIz0NoIXPaDZdiQ1EyLQ1TN6tLsNR6kyT6Djxb3Rlnal3dRn
	 0Rxb17HZDQ1U4gdIlxf6RxTZKFJldMDuSrZLg6vS0XK4R3Bx25VKDv5CYXGAFxhcdSYKq
	 1ndjtxb0vEMK6vq85blcdNb31TpsOV+MPBHPhP1wzIEAYBiEd3ZNozyE3Ob92Wizbezj7
	 eBL9bYmpCAIHdJRQAZbq+AzJQ1Ruc/AUjAfh7FR7yee+psiRugKow0XMdn6oyAZJWyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205778;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mC/AJY8vhXIytRvbpqLTjmUc4zWCQsXQ8k4kdgGEMjE=;
	b=2n8cwKGhTmmngbsHs9W08V5QZZLv/bkjn+HwUYVDFZn91BSap2Lt/I+APp9olHqQkQFj
	 HIZKVCuhp+7vnHMbtOuJBCKo2LSqzJFkRxvaO+vQdKDF3eFnaZJ100HrpeJyArz0+XZhv
	 kQKcm2dtKifXa4WMEn6FPV1LcjWRBUXkNT7AaoKnz2hbgi13kbfZPv2aAoLUIlilgkQb6
	 WNSmab/MeR1hOelEdAJWn/AgWQfWBqyxjxOqXOVGaGBqcJKwSySkEPdHrZhJXf+hDlLk6
	 PiTWHLMNx9MlvDBX9klHKHtsFZ0rnfOqFZos1UQY2E0yMqF6Z+TYuECKWEvA58XqMHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cld+nF9R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I5NSJCs+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D3E1606A333
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D3E1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cld+nF9R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I5NSJCs+
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pG6f3829938
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:02:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mC/AJY8vhXIytRvbpqLTjmUc4zWCQsXQ8k4kdgGEMjE=; b=Cld+nF9RiP+V2yGY
	WTohoLFeljf0hl1qePqgsJ3tjM7WcZq/9Isp987G6bFymakpfjjg3Mao46hK4eQC
	0tyFEznrrk/Na4IZ/zlTvYFknG1FD2YVjblmSdhEJooKHogkaIIT/U3m7xudmIl+
	GnsAk55jXgOg1Z3JZLpvmOt4McKEgEbB+9XK72cP9UF7b2EMR/OT9mu6R8zhnawQ
	i1e3p47/7oQA9znySWVB+3jo7wgmVxpaMbfDLHPUsWZfcArLu8Cjpfgj652JxbJV
	HTkPu+vu6wvgsKWWewnWuAfzAEvn3PNeF6284DK3VFlEKabGr9BuM0MOeEeVeIY+
	u09xpg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9jxgm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:02:56 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ca6405c20so230172771cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205776; x=1796810576; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mC/AJY8vhXIytRvbpqLTjmUc4zWCQsXQ8k4kdgGEMjE=;
        b=I5NSJCs+nW3n3eXCVp5kHzZA8Jldtsv8Smmm7Alby9PWOsOkhhIFxPNIbFcpueVxRP
         BUDTNbWxTcX1+i+69ZqosPhPnFD5kcwMl6wh/2xjd5LE8u8f1XnDpEdBnff77lxPogSS
         V5klomfqw6la70k7WSQa+zA61Wymmg4IAnT7D2RW1K5kaQbVTz+sWrie2WDi5+ebXpJy
         PV1DcwPKHZueO9ItGHUei1pgkvUXkuDPbQxVAyqdOAIFN66VTPKn55BnF/Bh/3JfTNmb
         gbqrbXqMAhBh4roQt84c48gt9qT09Mglpe4pArEZzxtr+neMMtvGjzc6HZpp+vX42la2
         +F4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205776; x=1796810576;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mC/AJY8vhXIytRvbpqLTjmUc4zWCQsXQ8k4kdgGEMjE=;
        b=m40rUVt0WN4F+fkXqSwB/QL3pnxaDgeu08AWZ3fEUM62qb+QkDbm/bUH3hl3l7Idy5
         0RVm5Il0/7x8GVJSjgnzl+HBxXtOSiDprMA3ku5Rz3dI5Rz6+vzgcAkQ46b2hJM9psKA
         c4sVwfLj3plkl6aDQGqCp9oocTFD7zsJFM50UV8UX7lVvy3sPQAOT4CXyP10+XWxoEuq
         hNrrzU5fRoEn3oijG/MoGz3ZI6ZuXtbGbWvo6ku0HmGIOkzzZt8IfNhb7JmQZM7Oj6mO
         lxNAU4dNzseMlESL2Y/zYhJ48DHWWXHPcKl73MUzny/T9Xvh1En5sMw445sQ/08/lP3w
         JL9w==
X-Forwarded-Encrypted: i=1; AL+hErE4xNTJenD8LHFaoUeXT7/5n6/1aT8EkGpOdbHm3RyDtlj29HNW9vudo78CHrSSRffKNmNZ6+9wGOhS8VE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tkUtPSZB5UaIj38jFCtyhd2wr1RsTv2zJK2iZra0RmUAtO1IT
	ftzp1KF+FT1Eiv+wHs+/OnLC6pKEoeaGcleanDddYb/auWdwlGsLcExmTDbsjICvWT1Noyoj54L
	S4wEw8h0atWhSwNGh0KSPkXCEZRRsNtL1G0b/RLAVzphpgrG8vtzcRnUjVjMMBrI96f8=
X-Gm-Gg: AZFdTZfwfNA0NE5jliybfp25rHyj0sVQsfLNaXTE3Y4Imm/OK7XJnOXc1f4QRjyLpfe
	IfEfQE0Tw2eklrz4T70xarHn6XJI8IIrkn+VeKcacUUuzSr2RL3vP5LrtB1lKozZT/bo6GHqNil
	58lD4ng5td3mYnoq9oZb6wcT8U73cesHo+qfTwGfHCxAtKm2rFe/WkREIYzFkHiu1HIL4oSmeVs
	sFgaJygPy5Csk+z6Y0GOhFZcgKXcK+A6BR+yGVX1VEN8GDhlJJZP4rNpROlbWTW1mafYvfvqKDQ
	Zs3ZiRGhkkkpZp1Una021SEyJnBXAm8ZCxYqPzyVp4FKl7mp5QKlxorAjc9K/rX/4TiOv+ajacB
	hVszgiWnvFGZWPDmO4UMgyDQ10UQoxLPMR8SU8gmrFP+xAamsI5Obh8rjBZGNmy/dSCQcI26Ls5
	f6BI3yhtxFr7IxAq2ii32FQb/QK7hN5hh1BuCd2kk1tQ==
X-Received: by 2002:a05:622a:2517:b0:536:723f:5de7 with SMTP id d75a77b69052e-55d6fbfd50emr732179651cf.4.1796205776189;
        Wed, 02 Dec 2026 02:02:56 -0800 (PST)
X-Received: by 2002:a05:622a:2517:b0:536:723f:5de7 with SMTP id d75a77b69052e-55d6fbfd50emr732179011cf.4.1796205775728;
        Wed, 02 Dec 2026 02:02:55 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.02.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:02:55 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:54 +0800
Subject: [PATCH v8 22/23] arm64: dts: qcom: eliza-mtp: Enable rear camera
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-22-a07210023c55@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=2839;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=v0r4w79UTrWWZ3URSgJ94qWQwvSxzLTnBL5gAJl9zu4=;
 b=Pm9r3iVjLcVs92+LVRyuWZ12ox6E1eHL4BZMC6bvcqCesMKSYmWcN6Nzgsf1X7uXMnyb46dkJ
 OIA8XB3rGgLD9/UVxJYTlWJo6Ou3jNoevel5OwFkGla5OoMdoet0cF9
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-GUID: lsSpOre1QvW1pBeVZWzCeCYuxx3u4D3x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX95gdUET770cv
 Ag3D6nUXWJsX5LFty2DKFMKpiQqNFZP11XszkvH5C4I/jwMjdb/xnjEyQ5JgwKxRoao2+ZNqTx5
 m+mK8f1jazhhH9rCDQPJ7MDNLuGLFH4=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fecd0 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=BJzQFPqsjXKbumD06ycA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: lsSpOre1QvW1pBeVZWzCeCYuxx3u4D3x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXyfcCHJShBqrc
 Q8BOloZ1Rms1ru8/JewoFusSxa9kho91XsZpRn+TaugcJhtt9Zlt6n1VoLOdRvM5DnqNSnr6C13
 LG14ofvp/v9CgEPpGnJ/ipQvEkvGSqBEGRQD+73EB9aJIxEOvuqQlwbGLiDkhilhaFV5gwjyoQ7
 iZI29/gJbgxMhEqU5wcB57d3HuaVA5F9zjfzVypHbb2N2WtvTvSry1u1BSS5ZKWUZte+oc4pUBM
 mfVGH6PaoiH+VsL1LNItMC5HDVQG1b4QrHwoweEe+OskThJ2w2LFqTWjEWTaYKBQ+tPXMMSM3T7
 WhjORQjWIt1MrAo2UoqrODml07pRp057BzdcL11vA4WAFpIGvRZnsYDGJ6WHnTZy8AGLil1KnyC
 9fhdYcn1hCQGf+NO1oGQCpexx4iqdrFC4jJsLUlFJXw2MdpdDkJBFmTusPqgHHVpXAPXmarW483
 WWfZ4zsvtFr3FkZbC4Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

Enable the rear camera on the Eliza MTP: a Samsung S5KJN1 on CCI1 I2C
bus 0, connected to CSIPHY2 over four data lanes. The sensor takes MCLK2
at 24 MHz, is powered from the PM8010 regulators added in the previous
patch and is reset through GPIO125.

Also enable CAMSS, CSIPHY2 and CCI1.

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza-mtp.dts | 71 ++++++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza-mtp.dts b/arch/arm64/boot/dts/qcom/eliza-mtp.dts
index af7450fa2020d29a4ce98eb958dabd0cd8c61860..c0d3e67b66a75200b7b390fe7a2457a42573d3a6 100644
--- a/arch/arm64/boot/dts/qcom/eliza-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/eliza-mtp.dts
@@ -6,6 +6,7 @@
 /dts-v1/;
 
 #include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/media/video-interfaces.h>
 #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "eliza.dtsi"
@@ -538,6 +539,69 @@ vreg_l7n: ldo7 {
 	};
 };
 
+&camss {
+	status = "okay";
+};
+
+&camss_csiphy2_in_port {
+	camss_csiphy2_in_ep: endpoint {
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&csiphy2_out_ep>;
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
+		reset-gpios = <&tlmm 125 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&cam_mclk2_default &cam2_reset_default>;
+		pinctrl-names = "default";
+
+		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
+		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
+		assigned-clock-rates = <24000000>;
+
+		vdda-supply = <&vreg_l4m>;
+		vddd-supply = <&vreg_l2m>;
+		vddio-supply = <&vreg_l5n>;
+
+		port {
+			s5kjn1_out_ep: endpoint {
+				data-lanes = <1 2 3 4>;
+				link-frequencies = /bits/ 64 <700000000>;
+				remote-endpoint = <&csiphy2_in_ep>;
+			};
+		};
+	};
+};
+
+&csiphy2 {
+	vdda-0p9-supply = <&vreg_l2b>;
+	vdda-1p2-supply = <&vreg_l4b>;
+
+	status = "okay";
+};
+
+&csiphy2_in_port {
+	csiphy2_in_ep: endpoint {
+		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&s5kjn1_out_ep>;
+	};
+};
+
+&csiphy2_out_port {
+	csiphy2_out_ep: endpoint {
+		remote-endpoint = <&camss_csiphy2_in_ep>;
+	};
+};
+
 &gpu {
 	status = "okay";
 };
@@ -657,6 +721,13 @@ &tlmm {
 			       <111 2>,  /* WCN UART1 */
 			       <118 1>;  /* NFC Secure I/O */
 
+	cam2_reset_default: cam2-reset-default-state {
+		pins = "gpio125";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	disp0_reset_n_active: disp0-reset-n-active-state {
 		pins = "gpio12";
 		function = "gpio";

-- 
2.34.1

