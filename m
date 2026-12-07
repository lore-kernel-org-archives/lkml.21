Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619651;
	b=OSHre97OIqoZx6PnBLM7RKhqTlYcWWH1o8VE5bV3puEVbMzJEhMvrzLlJWpP7ZfXLz67
	 QND4+heL3pqGSTwOV80AoTZE6/l9JaTPHLZDbbTdKsohwGwD27Kr2nYVLTGrZ6vKHWbW/
	 j5EMsXKfj8S5ZpwtmIDjmB+tgHSP/qK810zQKPkE5rqZKACxhpj7jI7rAlwp8m4gJKVmY
	 K6qeZqOheO2AYn+aTspRoiY46a1SG4i+MZcF+4ZAuhgE+VjNX2lEoxwNMns/EFesNmCvm
	 2T4DT5SiJDvFVE2dqmBXNWPG5jZkKQkfmI0vMoBfRRfykDeuclCtLXCu76+KLHgr0KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619651;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QxjuBHW5cRqN17pZYarRFncS1vqVJ8iaOjyvyS2LMek=;
	b=m+UnjCEH1ZV8ZgJxeLdNuHViBW77NEnBfv6l8G0S+XwGH3k2TGfZjS+IrT13nbeXD3w6
	 ODpJCrbq3GDJp42gioBDrmyuZRbOKa4RHfE7ugJUCoBOtX1scwhDC9Rs4FuUXaMCXm0FS
	 +uNuGTjulVh+QoZXbT/lJcVNiZMxadlFOB5cjeVCJtsBuGbG9nsHIh/GWKgt7DT+ZN3mb
	 XDwqkP4B+mRjcCN0z06ZtrcjNR+rMDB5QyeRRM8j5VTdPq2FWk8eTeiZK/BFibTuDndjn
	 mKbOSpF5ZPDIuiM00TnY56bfmjBO4XN+LWNgUjXtxZAqC9lqgeTMjempHrFHdiJgGaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XH1ym6c0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OjN8vzJG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A62C9606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A62C9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XH1ym6c0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OjN8vzJG
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746Dch546165
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 05:00:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QxjuBHW5cRqN17pZYarRFncS1vqVJ8iaOjyvyS2LMek=; b=XH1ym6c0e+CMgZLN
	6LyHxtARFBZit2my2uSpKlhKCTMf9ZiDin/MGfjC4bq5Kpf7DUn91Auktz8gU5us
	25Pb2otxHn3suY5fFOqZn4rKmTovHPJnw+2xa6I1DN8H4lI8lSyti5G7pjYj0f4h
	IoNhJmySN5zQ/XeRNrUFCmW9zOfIXKW6EmBO1qVUwBOrX8xCpFoaRk/BmeJ4xGye
	ZbKSKeVxg+guj0SZb9YYH+4igk2/O0Fzr1uNzk1w5c/Cw8YTlpmzpc0irccjGK78
	75mrtJ+MaIcHd0yRJ4tL/p35C2N5l9IkSeyqb641+Wp5bTZ5fimlKnlYDQAlfIhp
	4f1tKA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvwk9j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:00:49 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1405fb451so599823a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796619648; x=1797224448; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QxjuBHW5cRqN17pZYarRFncS1vqVJ8iaOjyvyS2LMek=;
        b=OjN8vzJGz/NlgeCiCZMgt7SzFDj+IfVifeToZTd2YwX0UjnQakUYAXi7mjFgAC8pQm
         GKyVqF1eExskQnzqcuN5zWVWs39sY/9vWXW9Fg6N7/4d4xqGmb6F2nUsQkVkOwCmBYiP
         c/7CQniS5OkkIk1TdRgNADHfW4A+LiYVzof48fIcRybCcWPnDd6cEZtUUA2SPn6MEzVH
         3YeYh36Zr8ZOrVjKdWtaGpsg4ko3yPkEw4Cx5O1GyKqskvMsIbr9SusegQXnWtyeiv7q
         ag5vPAIS0CNIffGSvPkryE4P8sxd+DaeyDTl+b32X4DbRlwaWQJ4qDV/9tOZCUa8QHv+
         nmbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619648; x=1797224448;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QxjuBHW5cRqN17pZYarRFncS1vqVJ8iaOjyvyS2LMek=;
        b=r/noKHVu9Hjgp2CnN9h/ggosweQvxyoldCYUK5PA5dcPj8k5eiIlB3qZ41ouXPfFA/
         RtE9RPxvyopZjflqDjVZTHNV+nmVUAyqDk4qGKe/GdfI9exW2wIvmTeQzdsRxAQAD1ft
         NFa/wmXUZo7Q7w8w+1lsunEx1djJZJoZo2qHT8k0D8zmd9Vx6zTDvFiK7wc4gmiECHrp
         dyus7sdbeeZl/K71uVqUNbrlR9uL7BZhowmtJwsNjMPk/zDFcMqy4XUtzjxaVi/dp99v
         ysKghEgSwQrl5Mbt+QxI2ORCjQNT/JTflZCQ+tQUtz/1l/S4uVQurvsZ/Z/ciAIwPMja
         AhXQ==
X-Forwarded-Encrypted: i=1; AL+hErG0XI+LyiEFnmzfAJuEZDOCQt+ncQR7Gv43CuMrCCU07p5+sfzomoX12CFVP1NrPzuUrSchLXQRFtoTuZo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6nBxRp3l7UZeJn5qCG5771f7ZsNyOEjJLEn5iqWzAP4eO+oUx
	8SgxWKzgnxmgxfXfkPi+D82mxFupMueTkpegX6Ngzn+081ha2L3p6/4ExfwozL2lhxPrH5qKN26
	Efc+YYU9WSEMwetoOeJxsagetC631Syo0N8MSTX7QQIPj0a5G2OppNCakKKc5ReWT/kY=
X-Gm-Gg: AZFdTZc2sqjW+BNuMtt/JWrO8pEhvPAQFHvaK6WJPX9eKOLCSfTVytSR75ZQ+1NCCAo
	m7JI6WmaMHF6gWjglaqFgcM+7Tuvd2VxoGdwn+75xggLuSG4JFxnn9N930/856ortsyb4SXl5Vw
	zspPeeV4L1cet3Ps5fcsKYJLNZvJ3+vk3YiMWs/GcNhJ2yGaLnV7ez86bH428SnBVE+VCcQOXfV
	9P0DxdcsqDL1MtpJDaguWPCtjRf7/9KxyGwIbGgW8Nty12dRPc+2qPwd9+L2wJHbLGl8oIKqCsp
	KDzAa7EydG9pq8vlZrbSaZHDQ1hxwtWwj46sLJpRHU3ZaIQ9+J/dXomjlxbcOsMVStOa7az/6RB
	FWEUMA1UzWqS8ElhdylD8fY48Hpr58aH+/p/SuWHoMALIOMs92ALpHRNVzVHFhnNzg5Rxuw/UWP
	c0vccWW4nD+gUULCdb83qaFnpVKVYZ
X-Received: by 2002:a05:6372:4584:b0:3e2:200b:dc24 with SMTP id adf61e73a8af0-41562f12b9bmr9074901637.90.1796619647546;
        Sun, 06 Dec 2026 21:00:47 -0800 (PST)
X-Received: by 2002:a05:6372:4584:b0:3e2:200b:dc24 with SMTP id adf61e73a8af0-41562f12b9bmr9074862637.90.1796619647100;
        Sun, 06 Dec 2026 21:00:47 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e1730sm4472712a12.23.2026.12.06.21.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:00:35 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 06:00:24 +0100
Subject: [PATCH v2 7/8] arm64: dts: qcom: eliza: Add HDMI display with HDMI
 PHY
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
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-7-844fad3d958d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3332;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=IFZtLQLs5IB7h1w+V1APHiwq7KmE/OB3bEl3yPHbyF8=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1uTlcqdLfXeU4jTTbYWZRJvn3JQ5YWqevs8
 IHw08F15hWJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9bgAKCRDBN2bmhouD
 1wtwD/9mI4adxHqPhwp2i1frRfekVGC7QJgcaLlMG2eJIaFovKjrTMU0x9FoAOiRTRQMPVFXDAH
 HoQT0wai/+AGRnfeVTmKsG8vPMJXqzOESBAhYTd7NF/xwwGxJpHc7CZnzGQRU+g9s4gxwPRf+Py
 bezNn1FJROmkljMGp1U7gIktQGLrrldLOkpkjEe7m/2f00JG3tSv1laZXQJhMKGoNZ8116dfl4L
 470nUSohXyJhKMUnmBzPjOWmSrxQ30f3AlnxV6fd94E+/B+PhYYO/wOn3XCzCBWMisvJgXtKciP
 Cr4ZFJJhS3HQwSbcvYQFmiJy6U6tm9LnNFB3qcXxRga9cN1FoLTUp1Ezvah3ANN7eM8K40RBeAP
 QCFbmvg4k7v/atTM11fFAdrDCh5LFMMcUuGN0BoUUz7RfHNYGJUFedSIJQeIHSVffLEdXpKpkE8
 p9zP0AQQ0dV0YGAMhZz3fxAWtHobOqDM/yy2xBA+ApmE5VEUy/ngsQOk1Qg4kSFOdxh+kZDQ4C5
 F+YQqydyN5syDbuE95xUxFvSUxonydokLfGlRyEz3WOGeQH/b6ARTd50A1dErSTb0wLNxCCJWac
 LP9vpQEAtlNrxJHHoR7w3WcZrL/3cHyNBpVZiWUgMi3vLXATV4c/jW0EPWpD9/9Xru6nhq5EYhc
 YOadqVYtZ+oU9rg==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-GUID: xGZnHwSHeFNqRCBYabmwbwVum_FBVBvn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX/A9fVGv3U8xb
 OW3HsmnIovlGLG9GWADwOQE/Vhz0XQp8Pg9Cxhi05XKo9pGpy94pD7uT65XW4a4rzGqDnPVqgS5
 huZNoozwpSOkWETZ0gtJImY/w8JsvoqoKbidJ2o8ZHC8N+fl64NtUbXGQbgo8XwCuNGxgHuP9Qb
 J4RoyVkC0T4eHeki3Bn4gOxYDju5fy12eBas0VdR2WS8mSMuKT+L0guT/pJs9tfQgHS9dJiJFme
 +ZX+6/xJ76njAHlIHhe9UYa9xM+JFKWHskxjCJrKxrSZi+f9q40akTfKIbsTKt2oPVpTThTrgzQ
 rIkcB+sXa8gDWzYS/rRHNiGzsmpl9+AXT/wcm7GUxR0wUdJ0bmBAyw0shXlm90ikl5O730QTOze
 UbY3idHyaW5tPFXJzbwcK9s8+mrFvUlXDJcwFjKIanwN0d3ylrCY5S35rpFf3ePv1WrmE696T1V
 oWAJLEAd5/4ud4ug4Zw==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b163d81 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=BhlsTWrtbvULCAht3EwA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: xGZnHwSHeFNqRCBYabmwbwVum_FBVBvn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfXw/M7EJeOoioc
 wfplzUV4C7koKuxtko3eRhvQPgBtMO9lugW7kocwnyXhiFVb2vq735L1o52fHajvf0nu1b0hwKs
 XyaNN11wZeZZDjtK7NP6zOHVtxAWvPo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070011

Add device nodes for HDMI (similar to previous one in MSM8998) and HDMI
PHY (new Synopsys-based block).

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 94 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 92 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 4a125ef386c0..289212c01c01 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -3051,7 +3051,14 @@ dpu_intf0_out: endpoint {
 							remote-endpoint = <&mdss_dp0_in>;
 						};
 					};
-					/* TODO: HDMI */
+
+					port@3 {
+						reg = <3>;
+
+						dpu_intf4_out: endpoint {
+							remote-endpoint = <&mdss_hdmi_in>;
+						};
+					};
 				};
 
 				mdp_opp_table: opp-table {
@@ -3286,6 +3293,89 @@ mdss_dsi1_phy: phy@ae97000 {
 				status = "disabled";
 			};
 
+			mdss_hdmi: hdmi@aea0000 {
+				compatible = "qcom,eliza-hdmi-tx";
+				reg = <0x0 0x0aea0000 0x0 0x1000>,
+				      <0x0 0x0aee0000 0x0 0x1000>;
+				reg-names = "core_physical",
+					    "hdcp_physical";
+
+				interrupts-extended = <&mdss 8>;
+
+				clocks = <&dispcc DISP_CC_MDSS_HDMI_AHBM_CLK>,
+					 <&dispcc DISP_CC_MDSS_HDMI_APP_CLK>,
+					 <&dispcc DISP_CC_MDSS_HDMI_PCLK_CLK>,
+					 <&dispcc DISP_CC_MDSS_HDMI_INTF_CLK>,
+					 <&mdss_hdmi_phy>,
+					 <&dispcc DISP_CC_MDSS_HDMI_PCLK_CLK_SRC>;
+				clock-names = "iface",
+					      "core",
+					      "extp",
+					      "phy_iface",
+					      "pll",
+					      "pixel_src";
+
+				operating-points-v2 = <&mdss_hdmi_opp_table>;
+
+				phys = <&mdss_hdmi_phy>;
+				power-domains = <&rpmhpd RPMHPD_CX>;
+				#sound-dai-cells = <1>;
+
+				status = "disabled";
+
+				ports {
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					port@0 {
+						reg = <0>;
+
+						mdss_hdmi_in: endpoint {
+							remote-endpoint = <&dpu_intf4_out>;
+						};
+					};
+
+					port@1 {
+						reg = <1>;
+
+						mdss_hdmi_out: endpoint {
+						};
+					};
+				};
+
+				mdss_hdmi_opp_table: opp-table {
+					compatible = "operating-points-v2";
+
+					opp-150000000 {
+						opp-hz = /bits/ 64 <150000000>;
+						required-opps = <&rpmhpd_opp_low_svs_d1>;
+					};
+
+					opp-300000000 {
+						opp-hz = /bits/ 64 <300000000>;
+						required-opps = <&rpmhpd_opp_svs>;
+					};
+				};
+			};
+
+			mdss_hdmi_phy: phy@aea1000 {
+				compatible = "qcom,eliza-hdmi-phy";
+				reg = <0x0 0x0aea1000 0x0 0x1000>;
+
+				#clock-cells = <0>;
+				clocks = <&dispcc DISP_CC_MDSS_AHB_CLK>,
+					 <&tcsr TCSR_HDMI_CLKREF_EN>,
+					 <&bi_tcxo_div2>;
+				clock-names = "iface",
+					      "ref",
+					      "xo";
+
+				#phy-cells = <0>;
+				power-domains = <&rpmhpd RPMHPD_CX>;
+
+				status = "disabled";
+			};
+
 			mdss_dp0: displayport-controller@af54000 {
 				compatible = "qcom,eliza-dp", "qcom,sm8650-dp";
 				reg = <0x0 0x0af54000 0x0 0x200>,
@@ -3486,7 +3576,7 @@ dispcc: clock-controller@af00000 {
 				 <0>,
 				 <0>, /* dp3 */
 				 <0>,
-				 <0>; /* HDMI phy */
+				 <&mdss_hdmi_phy>; /* HDMI phy */
 
 			power-domains = <&rpmhpd RPMHPD_MX>;
 			required-opps = <&rpmhpd_opp_low_svs>;

-- 
2.53.0

