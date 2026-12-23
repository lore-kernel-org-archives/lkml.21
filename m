Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023631;
	b=GvNTCVsTDSVyNDH+ztO2j8GKS2RxNDBMQCo0eSHIxuFnPwP0ZbAUsUb0AcUlj2YAzWR0
	 gIYFijlRbIhM1ql0PpIh3slttfz6d/QZ9Ch2gh8EXAttGtxLOI+ZUx+briA81RosDcEBT
	 caZgv4Jxuup5W0ZK43lN33RHNV+0UWMfTDg7UprVtzi4xZ0kfagpSlG8GeSBR5Pe1meDT
	 g3W5vj/lpjAZpqwBPoN1bd9u0iDeVzp/GNz/1LcN5GsaHmTpzYZDVw54+MGqWtOPo3Hxn
	 gv/tZCUYkjBjXfQwei06t1GEHw1DIxR4wZbRYdu2SeC19x8eP2ebZCj2iBqwWZui02Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023631;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PvLyza/ZiSP+IjZ3bQCsh+QlcQnrCvy/kTI691CieSE=;
	b=MRg4Mp5+VnyuKoG+TWZR7dA3YMzbqwilVp/Q1Gc503jFrwiyCuYXbglBub6WphZ2YqcO
	 Wdkb0XTlWhC9TUqOYL3xLFMrhDcUWQXnjDhbs7SVF/GyUX49ZLYe5Kvd/06b2d580DIqf
	 BW+k0lC43sXYyq/63hxal/Wuu+Kt6f5MZo/SVLicPBRCzNaed4nbDxoOJ5gWbXDS4Cqkg
	 BprKizziBX/YbCwbWyP6XxrZmIC+rTvzIcttokfu6BxMRr8il0X05fqiNSarlp7zn6p0T
	 BXN1RNo10SoCyxrrDB9pNTqOLHR/m8wkenBpSi3t983rHBQ0AlYjiZRVG5WlxgFoGiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RQ3e8BUk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ieHAx1ms;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00BF9606A337
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00BF9606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RQ3e8BUk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ieHAx1ms
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7p1AB2160184
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:00:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PvLyza/ZiSP+IjZ3bQCsh+QlcQnrCvy/kTI691CieSE=; b=RQ3e8BUkM8QmuQut
	spzOT50HVXVs6oaxD9wp4D5yqT+hiDu53Ycne+U0F8equCD+l8tHvSevOYt3xYtc
	vUPLn4zkYW6sAvQvE9/K0CseMYk5vN7UG6WkJYQ2sUxvmFcrhMr6bTq9xMz/Sd6t
	EhaaIhODTPmlX2jSiaG22hLbx+WXOPsMXLYyF8fLozA4+ZuSG4OLlTVNjED2dBfs
	zsQ1gqx9Pza/35HgZCMmh45Nu6xW4MsfwJPvrthtNdoxbkNORaAKtCjijeRPQwru
	nP/zhwaP84CjQ/Lln11LxU9oSj/QsDwkHTGtpczfMvMEdn1LcxjU9/C51MOmMS6+
	GiP1xg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9st8qx2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:00:28 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso1114592a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798023628; x=1798628428; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PvLyza/ZiSP+IjZ3bQCsh+QlcQnrCvy/kTI691CieSE=;
        b=ieHAx1msx0bCNP4mTyLmKEibH+TzksqbybuJOKZb+QxFCL5HuxYaBBbKrC4LhtwoFz
         AiKbUBupgPgY3jl/xK1p12/rq1TBA1ofcYe8xJfeQIweUQdfT7VLEJd/rlN/Zbe0Sxpp
         xcpPkUd9sITWVTsemb+eJ2h9cihJ6rG626/aDOnrZ+nMNRz4XlTPfgXbgCM1vxOPeRfg
         8ka/ixX695f7zZ9QqC5aDDfJ66xwA30V60CWjU7HvT00T5g9FWcMybI8Jl3OruEC+i/Q
         D3pnKj36HmZY8TTGMmc++iWb36Wycc6vju057sfyaATBky5aSlWMxkB2aSlR/wjlboNc
         crpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023628; x=1798628428;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PvLyza/ZiSP+IjZ3bQCsh+QlcQnrCvy/kTI691CieSE=;
        b=T1VeGtj/AizpJO6mTgcRhCAkNvGIbduM5uVDBfgEQx3GsXl/ZheCSK5BeRi4yziRPN
         Ii8/zNYxIghyWoaC7qfJcrFWIY0pzX2QYOeeDwrlYYWtQoN1aXyQmAhw1Jzc21cKRzIA
         sFtJjzkhfm+ICTyckR3hE84/CUehaS23V+tRdjL+0xMFuMCMYhO7wz1tkL9Y+yHboBt1
         cv4MB/5xsg48DGcd2r6ZkH6j0bUVzmluqSfBS1CjayX+d6i7uwvvEFP5yxUB/k8jpgeQ
         lz24uhnPfg1dbwe2f/bjgyXBZmkxrYZWz9z0/XA+JUij6RXFJZbWpXIN+ui4niLrrwpE
         Nbow==
X-Forwarded-Encrypted: i=1; AL+hErGr259wE7Nl/RbyA1q51Wk366jO+RSRxCjooXldXwvU71pFLfCgxVPqRXsbFil7d9pOY5cNVLJBm9skDlY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqI6tOrF/Ii1hd/loaf1IzE2cI+EfJwfHsvwiKWmgVJ22q/loX
	DNfpmlUI7cNOVLIlNpjwkAVxhb09jwEXdkM0Afp5eXBR2VuwuNmA4objMi8wkqKFQX9VSHJdWeG
	JzDqzacHltwx3O9BgkMlZClrDILnxP3Zm7KLVSUMEfLeDCwcfrtzZw6GBFJEduGzCCzM=
X-Gm-Gg: AZFdTZd9WuDTc550y4uO7CNB/sy7NSfC/B11ULbqaXI1dIxWMKF+mstE86hknP4TCE4
	6umewdLmDa4mFPWYeyksZ7WZGXZD3g4HI+SnqNxLeGY2l9QqyS186hQpSeVUA/Bt0+u8LpX2lLy
	ra46bV558TtcyN0uhTWPvGia7Mo+0NJL29yh3d5AMn9+PPl3VevfHpOeXmpaKh5NjC7teWGzqLp
	G43fLrGwYaOxgWi3jPRXVTi6H3GFgZ8dItMHrBhqa+uPp/55KhORY+KqgpSjMTBITAo1dl9AMGu
	4FlZyIaFPk0OVKxGrIEnlauhjE79WNOja5RqrczVYV2qf1xMt+OaZs6grBqHfiraWzE5DC8ipod
	3WfVM0C1BT9VHeb5FLvB6oSrdV9ureTpdu5St0gmDIt+2t3ww2mijFp49aZNU/u+eGfiKwi9Q1I
	A6/DIw3zr7XFPbb2A=
X-Received: by 2002:a17:90b:268a:b0:3b0:9a1b:b708 with SMTP id 98e67ed59e1d1-3bbbb7c6913mr4730495a91.62.1798023627560;
        Wed, 23 Dec 2026 03:00:27 -0800 (PST)
X-Received: by 2002:a17:90b:268a:b0:3b0:9a1b:b708 with SMTP id 98e67ed59e1d1-3bbbb7c6913mr4730445a91.62.1798023626761;
        Wed, 23 Dec 2026 03:00:26 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm3296897a91.1.2026.12.23.03.00.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:00:26 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:30:04 +0530
Subject: [PATCH v2 2/3] arm64: dts: qcom: monaco-arduino-monza: Add camera
 reset pinctrl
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
Message-Id: <20261223-monza_sensor-v2-2-b1abc59269db@oss.qualcomm.com>
References: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
In-Reply-To: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798023605; l=1557;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=a1cp8dwXc4aQuVQkH9jR5AAqHV3DEtVG2DRZbT6vaYo=;
 b=O5vsTVZ4Ek2i4ZY2HsUVXmc5wNlp5dhXXGwfyTm2zOJybL1BFTgABPLBOw08RihMRHmSJmuz0
 J/bg//NZDGFDWH8ObKlddBcWFshl2AwYF50/s0D01xS3QDG9fJYyenl
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfXykXD3WjV7JZv
 6ZC+r2Ui5ht6uvDsgB0nwYoujC1ZFskUFUjStE//BwIMoX8PWNXgzbXcnEwO3L0D7lZxuUL8NGX
 fPCjwXszxZBQ0tLaE1ODT716IilbkS0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfXwquyPHhs2wa1
 49NdRqiwyeiJLLzrlERf15YjalZxGLeEfvpL3Y4YjbPSCT0IQqKewC98I5ZkxhCgfvOHSW4xcv3
 YK/s5BgzMnpIFElqqGq01T9S8U/Kb6sHTAwWo3OQJoYcoVraQ/c6ZRumZcFZ5s4e8yGnWGk8fbs
 xDVabsa2rOXgszYaEecdWOf80xs0sH+vVp21BbKA8PT9AZ9BvCvMQ0nCu3gfolAnJRJPJPzkMxB
 E1bMZOSQ2kbIPzZNYi3dFtuCGB44RL5P7gTNUaKeJ7fL99P0uFwjfKzE6ULns49UsgrhvyACyI2
 2Kfhe/XQRKdVPbxENZt5a45TeOQNzKcJTCtJ4dE4uPR2hdLOcPgG4+tWnmmWKtQfE80CEYrGLpx
 dlErUiporP/1dXN90iM2t1xbUj6EUxMMQvowzXF9419GQA2CEA2cRqtDRgltnjBuH6a8dnl606I
 HZq/IiWR/ws4+ShAbag==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2ba9cc cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=eIGfae2yBcxxGB5RXN8A:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: bXo_X1hm7PeHsIlg_n1QDudZSTyIrCme
X-Proofpoint-GUID: bXo_X1hm7PeHsIlg_n1QDudZSTyIrCme
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230041

Monaco Arduino Monza exposes three flat camera connectors, each with a
dedicated camera reset line.

Add pinctrl states for the three camera reset GPIOs so camera sensor
overlays can reference the board-level reset pins.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
index 70df8f9e66129574c62ec7060742733898d26ad9..94c85b60115e84ea1d9f7e8473e791c38567fefd 100644
--- a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
@@ -729,6 +729,13 @@ perst-pins {
 		};
 	};
 
+	cam0_reset_default: cam0-reset-default-state {
+		pins = "gpio64";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	gpio_keys_default: gpio-keys-default-state {
 		horizontal-button-pins {
 			pins = "gpio69";
@@ -743,6 +750,20 @@ vertical-button-pins {
 		};
 	};
 
+	cam1_reset_default: cam1-reset-default-state {
+		pins = "gpio75";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	cam2_reset_default: cam2-reset-default-state {
+		pins = "gpio82";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	adv7535_default: adv7535-default-state {
 		pins = "gpio93";
 		function = "gpio";

-- 
2.34.1

