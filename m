Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876277;
	b=rpweOXN8IS6lNJLqsiGZKoYupapAxFALESadLL6euCAEvDqirpHXdpaJObHcv8eF2MS4
	 npOh6utZJ2qASsZaP3raaS8mNFwHoQYiQcZl3Q2fhLMdlsTf+Oj7v+ziK+FBG17rI3Sk7
	 dEmOJPu2/tGhiznaHjXQiLpdL89HO3hUNIegivMZGNewdqfUWosbSzkJ2afmPUsRIfL8H
	 oi8+z0xUyJJpcaD2w2ZD1w4eb+Mg/FFO2mZe5zxOnTztBFCXccHnH9UGkv73f04Y+moDk
	 92JyWypnRSZKK/p7z8SJP+S5EGnyntAOqdiqJL/ATq5+Gu1CLZrF1XzoqnOC8USr5xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876277;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VMbdgGkZQrF88mQxXteKiFGCnv6iHWOYAhVHV4qekpM=;
	b=fWryuaym6gpR/av+hw4zbDGgovSq4ItT1JqChhWP4gOwwOMKJaRak47EvY2NBV3w2P4i
	 nH/O69W0KWxx2xf4Pbt3/vZfRI3RG8QbHS7JHpiUgR4FKH5Q+ZhOFqSFK4mzQ3m6mGwG+
	 bToUFZblSZZ8Ns12zwfWtEIWcVAMCq4IqhWAZY0AKKTXP5sMwfuUvcvEg28ntug33681d
	 Txgjot/L2crfs+/DwY7AgdUjqReEFSeJMJauWMUdWl7hPRUP+chGE1QCfP2uZ/6am4dOS
	 FduK7Rf0ZUTKUeVNJ7TJghp9XlMlbhSTzlthi4jth19uzfPp2IxbuCRdewa0MbfEIvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LvSQBGbv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h5AeHsvY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F62F606E103
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F62F606E103
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LvSQBGbv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h5AeHsvY
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQqDf877542
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:04:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VMbdgGkZQrF88mQxXteKiFGCnv6iHWOYAhVHV4qekpM=; b=LvSQBGbvTLnhtXU0
	ptXAHBd4gGFqlNyAnu+UA0tMCWq0kDSpuaa1k8x7S7Q0VpL6j+7zuyfCIDgNsMG3
	Z7zxej2/38oHkkp0d54ple3PKhaE1JzrOOQkL1lvLv81MHBOwBvHcxSQ1miq4skN
	1PvkdM94iBZdN6/i6YnFCCTjUxoCgB9+NW1Gl1Wu6N91NuXYhAy0y4TOhNOHYACZ
	kTwdzSWT2Si78yHdjVX7WpBRq6ZUhqWSUxRj6dyYB5v9H7NYbATZjWCaJHApqVLK
	pUy5t4LyTmhFfeCZRpfem1o4wcwwnX5v8rCjbptdtNWwhxhXVC6UvMJvbWqBICDY
	QIJ6og==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu1h8t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:04:36 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0a5868265so330975ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797876276; x=1798481076; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VMbdgGkZQrF88mQxXteKiFGCnv6iHWOYAhVHV4qekpM=;
        b=h5AeHsvYhYDBCkJ061cHawnbbHQjvcXLpU6RFo8n2VM8rO1HG1mevf9/TH5amIBOZN
         WIgeR6alECrIqwdoUm9dLVRVJ3oqTQFoBnt9XaZdPYHsS48mRoRje91adtdIgckQymRY
         cvsZbIzbqOTfQLie+AjeFT6arFBF8CPafC/FkNsE5uyIJTOIfrQf8u/jPbYKTCx/Gf4W
         Tmgv4Inx5oAzFwWOZrJ19We3fPVLnDdTaG8ICoqNJfK8FgYro5CnBd98BqwCQgf7jZPH
         0a1DWifluUk0AtrxnvPSTwo16k0zGIIUobAblGQgaNcrM0+xyWnPQ0Ziccapg53QdGPa
         yMmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876276; x=1798481076;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VMbdgGkZQrF88mQxXteKiFGCnv6iHWOYAhVHV4qekpM=;
        b=vRq2CmOQWwQjVhhN2TYQCetYvJ/oC3RsqcEOrS7DibTmwgqfaUJDBYS0xPZBDGdkqx
         eVwDUwvVdUuxY35HJVKXC+cu9NuVv0Lu0rsc+cTU2hka5AvXYgrSuDrFbzQT6DIJd5Y+
         ZLML25OjA3pRArEBqb+Z/O4KBs4nzP8/1n/CC8yPbG9wvoOMq3DM0woVHZF6zgtMKzln
         FvXK5S7DCsN++y5j9tDpsDu2XnmhQxp9jOmFoXPo5mp5hKbLQ8+sbvlpAP8fUUMKHGS4
         gZG4Z6bF8H5qH+wmfvsMccKTVfLwrKsLNxWZ2pQY/A/wUxJkrWcVP/o/Q09hzgfEXTdF
         rxSQ==
X-Forwarded-Encrypted: i=1; AL+hErHn0G8JuBF7YuXUTW9/F9b2+e6RUQqPax/5WkccGen28oivTyApNUCIi7pIGtmPzxWUORFgIuQXgVIMtl8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVkEZqataFwfu2yZBilXP7cPoRXT5yVu1CkjpWq+QaIwz93kE6
	kJJUbSqYULu52BXyBuiLyLlJ0JLoihmo4J9pI/B+sAbHH6ED05LbUBg90hFmTV+J/qg2ymmuOfv
	9xpZXQdknZTXMTnSyDVIf8FiZWwU9w8jdglpFglx+/Sw8/obtgutlaFFQgIo2PJdh/Jw=
X-Gm-Gg: AZFdTZfTSAT9k6C1O5JbXQEU/gO6H2WWelrpr/ssVF2IWHtZzCsF5qxAprDY2Gr1cTc
	Zf2doHOc0r5gWimrNR7U9ZCGTM/v35RN2qwKQpLy1S2UsRK+OiPqkU03cc3cZ/dmGjpZtBhvoP9
	gFKLVLsgQ9WolvXJAnJobvmH8/4uz3gfqkWfQKeW27luFqNr5ZQ93VhCh+/Nh/aZa963pD5+mGV
	5ohIh5o3w5JqX2K0VazzSW5BK9JkcaD0fM71LlY3RckoMCIAdhhGXrwW0xhoZnsrLa1cllJdX9G
	7MS4+pIzA2gQZzaYLNC9vdhyaxnm1KM1rrEmvNjeqLfFk5bmU80I7KQwxB7e08x642s2498sKf1
	nCrb3LZ54xmN0aWrGtjcpaA2jw/iTvWGyC+v9gONJ0lGrLau7c2KVgj9jvVz75aRvewS3dHvPZR
	xzI4l5DuIh
X-Received: by 2002:a17:902:cecb:b0:2f7:41d6:798f with SMTP id d9443c01a7336-2f741d67a2fmr25176925ad.10.1797876275648;
        Mon, 21 Dec 2026 10:04:35 -0800 (PST)
X-Received: by 2002:a17:902:cecb:b0:2f7:41d6:798f with SMTP id d9443c01a7336-2f741d67a2fmr25176565ad.10.1797876275143;
        Mon, 21 Dec 2026 10:04:35 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21246asm50245655ad.21.2026.12.21.10.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:04:34 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 23:34:13 +0530
Subject: [PATCH v2 3/4] arm64: dts: qcom: shikra: Add PWM controller node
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
Message-Id: <20261221-pwm_qcom_shikra-v2-3-128cf98b2ad6@oss.qualcomm.com>
References: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
In-Reply-To: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX2mUrQu6XtQtz
 xrq9BI1j+33kom8FQ4FBXIQ94mPCVEyE783ztC4XL/dWXlZyNlezObVwPxvTetQfuy1idbNWr9H
 WIXGOdeH9IoV4eUDZORPeH6gP9VYbylI+XeIlW2FkDyUPkGA9VvjySAWGiAsUAdpjYFwO64zrpm
 3hxxWjqjMq+uVc594/ikxfsOaenszE5A6UG9r+YFrJs2Xdmz3pUXiJyWvxIQl6h/DcjdUB3363o
 9hdweoTL+/Mj+YLg5FUA6nypZH2KEXNfnbz7VjGRyfHlv9hAfiTQcs5FXJ3+45luGUmxgpTaxzv
 F+4dDGhkq/j3s95qRMf5nrsMaTgLkLn0bpB8n9Tq+JEzPBytN2yO1VGApH+Ig/vV2WvheLBQN5l
 rEAcNoiP2qqKkIMULFgX9L5ceQuxQZmxyheCQ4gt1+XGHiQEIUXPQduYP273xe6sMF/l4skjonR
 wLHZhUU+GTuccAZQxsA==
X-Proofpoint-ORIG-GUID: 0fsKASXXPLcadapdBowaSeOb3O6aKraZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX2MHW/FvFNPTU
 ihB+WOHCsQy92FHHlxCKIJqYN8ThGZWTyFFwAjqpvkT0nBQU+HLD2l8quADeOJ4E+AwUudcFHTA
 fbKYOy8v9dnE9z4+12TCQIcZfijiLEU=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b296a34 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=NBgptWoPGZhDPHLgi5UA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: 0fsKASXXPLcadapdBowaSeOb3O6aKraZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210041

Add the Shikra PWM controller node with a single MMIO range covering
the shared control registers and all ten channels. Specify the AHB
and core clocks and request a 9.6 MHz core clock rate.

Leave the node disabled by default so boards can enable it as needed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 6860db1756982328b33a54e43de339377536954f..272c4149f55293b13a4b1f9c5cd8d64846620990 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -1306,6 +1306,18 @@ sram@4690000 {
 			reg = <0x0 0x04690000 0x0 0x14000>;
 		};
 
+		pwm: pwm@4700000 {
+			compatible = "qcom,shikra-pwm";
+			reg = <0x0 0x04700000 0x0 0xa01c>;
+			clocks = <&gcc GCC_PDM_AHB_CLK>, <&gcc GCC_PWM0_XO512_CLK>;
+			clock-names = "ahb", "core";
+			assigned-clocks = <&gcc GCC_PWM0_XO512_CLK>;
+			assigned-clock-rates = <9600000>;
+			#pwm-cells = <3>;
+
+			status = "disabled";
+		};
+
 		sdhc_1: mmc@4744000 {
 			compatible = "qcom,shikra-sdhci", "qcom,sdhci-msm-v5";
 

-- 
2.34.1

