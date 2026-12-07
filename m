Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619638;
	b=wD+1H6b5jd2IMYD4/db1W3o8//IQB1ftvVRr+ph/HfGSeGj0LYHHZo+oP4FCptwFWCWA
	 Pjqt36C5FEhpIYhGGkgwuTUHMgtvAZETXn+3dbDHVF8d2Z29LQFHPDTjsjXf1wUboLglt
	 ZoESTbi9t+bFEW0dWTjEL+/tXvqmC4/yRYY/PyL2I/ua95X5C4qGboS9Vy11VFQinZ83N
	 xRaHUxqr1nqfiaIJ6JimOzTW7iAz6D3Ndx3cWQBRzJqon/PZBikxE5A1emF14mAh3Gl0C
	 JlWHaDvIiPertEv+KfIKhtV7cQ0DsrlWsawe3ps2Io9kj7J5z2qc35BXKbvhe//zBYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619638;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=;
	b=bk0+xm0GrSdpcZuqfEmSPrWQnUsngq1lJ/ZVejiguaIkg1f19S8FIL/RMAKoBnkQPrCY
	 8eILTW6kD/D13ZxNnk5aLiYyULAuy3d+Zw7nEzMl2Ure7N/8wQgo6Y4BHjFd1BjR5CqB7
	 VrMFoCzjPnt0KXDG8eg8YcKwGcPiM3lW3faWRDnK+sZwWn7ITfiWU0RbFUfbzXQA8JJoN
	 hNYPouI6CVVjV9PfPTRv6nEd93xogzb8Fb5I7ZChKyMmGhwDRjH5IGd4DuhJhoPmTAcvz
	 +LjOkmaobabqJgyJ4Zv5RQfG33nDkwcgNkwcR9Cc0oCoE+rV7kzbAk+We6txtGsM13w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lR6iHcKg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fc6Kack4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E7F606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9E7F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lR6iHcKg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fc6Kack4
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746Uli671573
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 05:00:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=; b=lR6iHcKgun9U/pQm
	NX0/a2eDppQ3bT+t0VFXrud6dQy5rqvSyO+1BDO8DSzJgHaUPRXEkw+zi+qsv5Ag
	OT1dzjMrj4cUosLyrumsvQSyhaKPLprDskvQtEfQ3R0aAv5K5c5UHYQ/PavZngeC
	lG4Mca6EBYuo215FAA1FKsZgUaMdtrfxkWkpwcbuAc55MNpTGx05VpZLhQI3b0PO
	7glVN77FNd4NkRWKv8nJf9JQyrUEB1JnFK970cyQTr5sz2JvyDLTMBTVKG+SsUvx
	F8Z/4i37c0xF4/G+wjifvMs78OcubLsSuBhlxtKJAILahfaH+rxDshqmeW4Hfpfw
	G0I9vQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshnjd7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:00:36 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so25209775ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796619636; x=1797224436; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=;
        b=fc6Kack4vBd244mNOGHLLk1cnSSxx3e7b6XfzikVDYpTEfx5r4igDRgZcLzFdeNOJ0
         FSF6NLvvnV+R+eEvMVaoFX/P3NeWwVddsPLJqjLYE1BVWTn9b9yJ/w3o8kfCr2ux44yK
         cuTEH4wMV233Qv66vwnA8Q6YxrHt6boBvGBVmGfi/fn17oAZXrNGLEeFt0p9ZIdjuqbo
         EzUD9HRcbWyOgqIjU+hprptyhjInDbii8znY4cZAHjdMYhdVM932+MmsHf0Qy6gEZgAf
         6HfUbheLfYEkcUSWAkCgSP2ojMPlms/dqLBUnSoMdCdL8Ki/5NZdx1NzFG170yOiaork
         SWaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619636; x=1797224436;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=;
        b=OJkaQRgUvUmH4cJi7dJ/F+j1XqiqTSMqjNZgSVJg8or4+qJ71RQuoeL4HP3AFK1/S4
         bSepIWbPmaOD+3zBdsiGxN1vl2uI0y8UCJLXTlXMXuv6ADjNYb+N/JZf92ihtEgXMFLA
         +WmmsLsCNRVcv5TOseN2vsni0DJGMzd+rPkSaxyh3DKZroB2KX8Ztku1iVAirW4QRgod
         6er+JeqygPZSvrWjqjUBF/fJrF7mah9IJtvb3xjN7sQRfdwBTarwwGQwViiHHFMGM04p
         nltEjJBJxn8ZbmJfOfRaishWunvByCcWKAr0HDwkDpWhm/IMEVY/Ohgg8MKjyJGFPtd8
         RKHA==
X-Forwarded-Encrypted: i=1; AL+hErEOLo1vVkdeLJ9myB/NnPutWA4YinqR+sla4TSdKCosW8YcI9thP57wvNWR6e2J7hDb22hlpkz/yXRIWPY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfw7HrgbTyA8wq8DvSTEI+7fCeGXCVa5+I0SmKZPXDTV7D2UnA
	Es1oqkdvWq42zpQWIiFzxlsErnZZ5LTdc3xfJc+zBuIhh9GI159Z7FsU5+S2U3Ltvz4vAT5gN64
	QIKRUF0MmLLos5fBAJ8jkXzD1MUXxxI+75TvkQ6aEFzGeK4L0mYkqOFgHg+zLlyROTPQ=
X-Gm-Gg: AZFdTZcGVmxrYUcHHJ1VulE6zcZFJwTJLSNYL35zQMbdaUGCIAQgvc8qzk6rNhPXF3X
	yyVbubdM4i+njhm9C1Ii2W2X376tFCi2xEUae9J0qLqqhL34/aw+qzAJeTnbaauRBGQMoAx0BA2
	igF/Kf/tD9OkisJtCazJWWmlirJwjfujm7qzhNc4YIUo1SB8WGsTTt2hJXTnlA+JiXfAdzZtqXl
	cw8tW0wu1msDb6M/K4MdnkBw54AiJP6dJfeKWL/sPWJWywqm5nsytCP7myEHhkVHA7X7I5TCb1D
	NZ2lte5xUPfFye/o3NkmcPktiu9va5zn/U4IZyd32iy8lbLBwduXPMjPNC43ImYkPtjnqlbmSwN
	EQC5hW5i/vQBr14wKieSJ3kAxlaJ4ZWlzdKA0wsBiojr3vktPWXEhxVCIIHxtoeSQmcnXnwlRX8
	+MigtW0P6/I7ZzPBd5Fdqwex7feGWh
X-Received: by 2002:a17:90b:4404:b0:3b4:192c:a4d8 with SMTP id 98e67ed59e1d1-3b5e0680dfamr8753319a91.32.1796619636214;
        Sun, 06 Dec 2026 21:00:36 -0800 (PST)
X-Received: by 2002:a17:90b:4404:b0:3b4:192c:a4d8 with SMTP id 98e67ed59e1d1-3b5e0680dfamr8753281a91.32.1796619635696;
        Sun, 06 Dec 2026 21:00:35 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c254asm5099509b3a.23.2026.12.06.21.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:00:34 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 06:00:25 +0100
Subject: [PATCH v2 8/8] arm64: dts: qcom: eliza-evk: Add native HDMI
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
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-8-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3266;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=toSudAqPceXP/FrLYK9rMDL/o7I8z9+YmJ8HrDCGs0I=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1vrnTTtfgUMV6zz2BaXUHQcFIyctVF5cUDK
 H/6g9MRQDmJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9bwAKCRDBN2bmhouD
 167gEACJc5JMmWGOlf9619aPlIaBZWGF9RMFvZMLP9A3w/zFod4PHbPBXrvls0bEadpGNrTAeMW
 /ogVv0S/Ch0du36wFl9TY/nZGxVoLo/J2r2ciOhINgWbt8p4y3I1XrNi5a8+vtywYrTxIzYTQhQ
 9FDT7x+hcpmbzozH8f97BYJ0dSorcgTD4SXOehbTwdo4vzWoZ/836z7cCIv5DIhY4F9CdBcO3RC
 3udZOE/6j2Uim3auSXre1co9ED74MDJlA4+VU27J6P0K1mgzjyLadYM43H//tr8CScaG7dEhu57
 ae8SNAbIRo4YMDeG50cBTihUwEa2cjRz6n9+t4TXMhISrOIX+LHOlepyUYLNaLapiSN1Bno0Alr
 g5zfUAmIUPYmnY0w/3x53OQ2nnGWTXmHdvxsiHZoZud0ae/KNUN5dPl42j9k9dxGv1svrzrHExa
 AYsd6+Ij2FerYr6xDDSH/cwYKrEnAorNrBpWrbMEHXTHe/OgqiRcaiBqxAPE4VtQU1OcB4c8Jo7
 lL1UIqwYw57Z7GiJOm6TsixoD538MV0cWwtejyJyr81wAoekcJ8tl/so50L0AOGqd19UqmBf4Ep
 3Th5Ol8BrtHn42vqTTCyCoOUPdxIV5JCBDvSvO/jWt2urlebhFuSbViQ3NZiYFJFYp4W68vYi+9
 vBEkMjF3ev1kNew==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX8dA2Cv7sGj7X
 SmFWKMGNjvr0w8FPz9Md5wpZLfFMJmzizPjKEBcQEdQ5DJdJm5TbKExeXx5ZyQlL5Z8RIgfugoC
 8rZLTbPmwXdJByzvAoPUamFY3pTDJpQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfXx7NrN4nhQunG
 TKwDvu6RR2nggisrDwh6t9Je/jqfX8ug1PEt7F8oanclTeOXmvlSvi65bKw7CoZS4BPrxBKBPgD
 kDvnsTY1KZ52yMtECZAe+0z/CvwZESrfrBTbaloU4WSc1+wT+2L4ARPdUgNGF4mKQgBLdbE4TW0
 GCdaT88+UEifLZ7qO32zI/6vVTfYzoWWe1bsFiRi8ojV+/tfc9wht4kfHE+7StD6kcR9xXE1LRx
 Ir2sttgxvKZb5TOAEYYfkW9qAclLxMln4vOXpIvKB7NIofmbUa3Spq0Mi0xkcLZycO5Ir7fz+lv
 s0Pzah0oedwqG813gFmFioVzaIU9oJp5Q9yJJoofFsbAB2/A86SFOKfzM0Tuir/dFzuD9cmMO7d
 ywWCDmXugTmZHzL/9zdAbsvKOXYw4DLOv2HAC4AcMM7uT0I7JaNkIjRXE5cX2ynkThgf+M6xfxH
 C79JO5Ys5DXVss1ZqJQ==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b163d74 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=zC-t_P1c5xh5SWU2YfsA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: fFEkQTSbcPP2JIT-3GiDPyAH6W-YGd3o
X-Proofpoint-GUID: fFEkQTSbcPP2JIT-3GiDPyAH6W-YGd3o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070011

Eliza EVK comes with two HDMI outputs: native eARC and via Lontium
DSI2HDMI converter.  Add the first one, with the 5V power supply.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza-evk.dtsi | 103 ++++++++++++++++++++++++++++++++
 1 file changed, 103 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza-evk.dtsi b/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
index 02e58a4bc91d..5807402147be 100644
--- a/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
@@ -27,6 +27,29 @@ key-volume-up {
 		};
 	};
 
+	hdmi_5p0_reg: regulator-hdmi-5v0 {
+		compatible = "regulator-fixed";
+		regulator-name = "hdmi_5p0";
+
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		gpio = <&tlmm 184 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		pinctrl-0 = <&hdmi_5p0_state>;
+		pinctrl-names = "default";
+	};
+
+	hdmi-0-connector {
+		compatible = "hdmi-connector";
+		type = "a";
+
+		port {
+			hdmi_0_connector_in: endpoint {
+				remote-endpoint = <&mdss_hdmi_out>;
+			};
+		};
+	};
+
 	pmic-glink {
 		compatible = "qcom,eliza-pmic-glink",
 			     "qcom,sm8550-pmic-glink",
@@ -249,6 +272,34 @@ &pon_resin {
 	status = "okay";
 };
 
+&mdss {
+	status = "okay";
+};
+
+&mdss_hdmi {
+	pinctrl-0 = <&hdmi_ddc_default>,
+		    <&hdmi_cec_active>,
+		    <&hdmi_hpd_active>;
+	pinctrl-1 = <&hdmi_ddc_default>,
+		    <&hdmi_cec_sleep>,
+		    <&hdmi_hpd_sleep>;
+	pinctrl-names = "default", "sleep";
+
+	core-vcc-supply = <&vreg_l2b>;
+	core-vdda-supply = <&vreg_l4b>;
+	vddio-supply = <&hdmi_5p0_reg>;
+
+	status = "okay";
+};
+
+&mdss_hdmi_out {
+	remote-endpoint = <&hdmi_0_connector_in>;
+};
+
+&mdss_hdmi_phy {
+	status = "okay";
+};
+
 &pm7550ba_eusb2_repeater {
 	vdd18-supply = <&vreg_l7b>;
 	vdd3-supply = <&vreg_l17b>;
@@ -323,6 +374,50 @@ right_spkr: speaker@0,1 {
 };
 
 &tlmm {
+	hdmi_ddc_default: hdmi-ddc-state {
+		hdmi-ddc-scl-pins {
+			pins = "gpio6";
+			function = "hdmi_ddc_scl";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+
+		hdmi-ddc-sda-pins {
+			pins = "gpio7";
+			function = "hdmi_ddc_sda";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+	};
+
+	hdmi_cec_active: hdmi-cec-active-state {
+		pins = "gpio46";
+		function = "hdmi_tx_cec";
+		drive-strength = <16>;
+		bias-pull-up;
+	};
+
+	hdmi_cec_sleep: hdmi-cec-sleep-state {
+		pins = "gpio46";
+		function = "hdmi_tx_cec";
+		drive-strength = <2>;
+		bias-pull-up;
+	};
+
+	hdmi_hpd_active: hdmi-hpd-active-state {
+		pins = "gpio47";
+		function = "hdmi_hot_plug";
+		drive-strength = <16>;
+		bias-pull-down;
+	};
+
+	hdmi_hpd_sleep: hdmi-hpd-sleep-state {
+		pins = "gpio47";
+		function = "hdmi_hot_plug";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
 	sd_cd: sd-cd-state {
 		pins = "gpio58";
 		function = "gpio";
@@ -342,6 +437,14 @@ spkr_2_sd_n_active: spkr-2-sd-n-active-state {
 		drive-strength = <16>;
 		bias-disable;
 	};
+
+	hdmi_5p0_state: hdmi-5p0-state {
+		pins = "gpio184";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+		output-low;
+	};
 };
 
 &pcie1 {

-- 
2.53.0

