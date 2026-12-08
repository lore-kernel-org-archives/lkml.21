Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725491;
	b=cSsfLFa9aodcVaTeKRd5nb8Rfw9AMVhwkzrt8f0UYz54TQYUKVU+3wWBW6rIRQ2dEC5d
	 CKSCcp8PEMaQuboZeK9FCfK6H5/9REuYO53m339m/hkhlVT12y8Kst2fXvhYVJIMGflKe
	 4KAdzgjngOwPdrsvI2dfRpgPD1ZvOof6dT7SZ5GYdG0IM/O9ZFX8UYfqYnJTs7dV8ZZpt
	 qEeZU+4jnhowixVRHoMlEEYK6s5sgJ1tY1br2skeCuhXpP3yuZwrM9xQnC/bE6sqXNKVv
	 dOMWf3WVdndBp4htCCTV0K7Ex5krgOeCaRwia7GX+gpWWuwWhwXot8Zq3Vscrc5VdQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725491;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=M5/x6tDHQEWvcxQHQtgapaqhEiEc/wvpDkc/O9aTQvM=;
	b=HowoR9/mTTNkC9OMHarDC6CFOksVSiTdOPomlzmcDn1M6fzoLHcymTvTJy1lZAl4wGiD
	 vy6dwsc6vOWe1FhsiCtY9DvKYfhDBmqtiLqQfjkxrTGt+d9dqL3A1Y6afkNmyT23mc1XW
	 JJy5CJe0jlwkMqUJfj0QAc2fuaAU2ZQADFkntb+zCcBFAH3ksp7PETglPZpSY7dftql62
	 RRM4k00PDo1ZkP+PmCFoyCaYIvMDDA6giBLTvnIjGiVyqlPHaF2ZwOy2UdEFhLDRcRWGo
	 Bfmj1iAMTD0JUcCpj/7d/s0Y01dS+rMGeTSAj7+LWMCUAgmvwG55w1oAZp9e9qo3p7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qni9xavW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aqoQ9Whr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF95D606A33A
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:24:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF95D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qni9xavW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aqoQ9Whr
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8AMFYt1189723
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 10:24:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	M5/x6tDHQEWvcxQHQtgapaqhEiEc/wvpDkc/O9aTQvM=; b=Qni9xavWWPFjuFWI
	Eawd6qX0C+RLOgSBHjAURwCrXFC5h8tdC0+5TLnnSIinw/V/63+8vrXWk36wKVlY
	u03gbQ4Glcfqekq0qtdMNBqPh3TsBWKOZ9J3vLzJf7fauwCyv7S8s3kear1BcvPP
	nRSnwFTBuiCOR9ajqs1niGCljadI+K8xp3p81+ceKJ+lLL/QJERR/zAJQeVk6ktz
	Ssevaqj7MD0FJ5xWppItl95vDF1ji2CiAOS8MSDFowoF2Czv6XpYmgvkCZQa5XZB
	u1qVbUm+yAL7JJO1sS3tan/B3JBQb7FbhTFyUbamCGEajk7IvR0u6eC3PoiH0OFi
	aEmXzQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebea95kb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:24:49 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55daa76673aso13601701cf.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:24:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725489; x=1797330289; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M5/x6tDHQEWvcxQHQtgapaqhEiEc/wvpDkc/O9aTQvM=;
        b=aqoQ9WhrryQuEdR5DACZbHmJLukn2E+HkMvq33huh9jiOTxe1Q0ycVNbqcScFFzoAm
         0bxf6bsWmi/xs6t4CrHK/083W+1zTw9oWPdZRAvFiD5Vf++/bkiiJ/4NfAIugJBYP0/Z
         wC00lV1Nd87TIkPDpnX/L4rXGmE/2aBk7cUXwhFJbWowJY7UIWL+kVYbV7vXS+tWKEkc
         oViUIvzX+IacTzpJqfpEF8SmbRfNCoAvxyadaRumuSGZkCePc5wmd+gLmHw3RKRft5bf
         gOT1sz/ZArCB466qeC6JtZJOMucUuEfNkAN62V7BWDjhNbHqG/Os0uT617fTd+kmvyWN
         KGBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725489; x=1797330289;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M5/x6tDHQEWvcxQHQtgapaqhEiEc/wvpDkc/O9aTQvM=;
        b=fRUdu4IDpsGCPJUAkeAYZr7jwgaC+pOBaY7KoHxD6KQnyy9GccPQ/+KEk/OwN/UeUe
         DyebkbqqeDRxouw19rKCNdxQ/R2L4uiO1BjJZz/j8biEdiOEZCEogjWeiwDDAqqgiXNi
         C9LGnH2CXER00RZ1ok4+0kKyLp/IptADOAoNA3+1G7ot+G6jeCLl1topgoqMcJ9uZw+l
         LmU8G4kbnFrSTFb6qPhS+LKVwOhxGPVCGvRMUj2f2NuPUdCPQIPsXjJKe1uhyVRju5L5
         o7K2N0CktLm56Lk5JOeZY0gUl0fOi1BCqNXrcscxe79Fy++BhGSXEqgM8ikVquaxGgtv
         QMhw==
X-Forwarded-Encrypted: i=1; AL+hErFw4dN+l5JT8xmRa1OJ207eiHEJ8bBj76q9hYBMUR0zdRXDquzzjLOCXUoQboI765hBr6pWaa4L5Ywk1to=@vger.kernel.org
X-Gm-Message-State: APuU4Z8n0NONh4Bopcty7clH/tCO2/Mzhk4KyuQ0AYlmazK3ZivvS3zd
	P+tLVdkkpGHcPs7gAg69AxNPRvF1qhoMmyVhKq6oZndDE1tKuVF9wnJ5gJ/HkWQhaLyCqhqraQC
	CEzLT81cJqIB5pyDbwtIEcTSqgSPFYAu0l3y2J2zWz40e0h70TLVnrRta1MlBGPqqy5amgVxH7/
	Q14Q==
X-Gm-Gg: AZFdTZcQa0CFbtYgowLyn7/sDUYycL5xXseE67gJgsQfoy+KEYd6JUG+mfpiCh8wTMI
	F7ctwzI4D3yQiogdwapgcVHvGwEND7/KGlTkQxxn9c+46MnzzKAmf9SjdB9bj3rhd+soTmqZMu7
	ZXYmzxZoISOSNzdeHOvOEd7Kq7/eB1m/kVwjvtdwaleJnn8okXKvhNBAmRLVMWYy1sS20QBhWpk
	IcIOXIJZWxPB6uygVfTLIs1kpCBHO6xlD7G8ty50POYkuSXV0Sv8mlLe2uzsFveGKxb0tRYBCNw
	DQ+WCR2nSn7Jo29Iq7vU7Af21WuwVEa9vJCQXQiWv8YLM4LKAL9F4SnPr+h//OgiSy5TBjVSuFh
	CGtNXiTjz4bMHY2pshvc7XdutyHcAgxasjnlnN+VOubIUnhv8TFP9ihQloTScpUWfIhXI6aKJE8
	PG2PQ3hNP7SwlfxMuAtuHFNwCd7cwG8eIuD9g/NiDygA==
X-Received: by 2002:a05:622a:4209:b0:55d:137a:244 with SMTP id d75a77b69052e-55e38957c64mr193746531cf.12.1796725489050;
        Tue, 08 Dec 2026 02:24:49 -0800 (PST)
X-Received: by 2002:a05:622a:4209:b0:55d:137a:244 with SMTP id d75a77b69052e-55e38957c64mr193746411cf.12.1796725488629;
        Tue, 08 Dec 2026 02:24:48 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e056386fsm111389676d6.12.2026.12.08.02.24.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:48 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 18:23:57 +0800
Subject: [PATCH v4 07/10] arm64: dts: qcom: purwa: Add camss node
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
Message-Id: <20261208-hamoa_evk-v4-7-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796725451; l=4138;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=KtKYszEZUir1OFFtx4AkYo/afW+HAPbbrM5dUHu3xuY=;
 b=pjjbI4ohwVY34cde3uwySQBQPqpiW8aalTLo40ar3hJaqja6fvIkheUXrXBXUj5MNm1CJk8sE
 /3pDmXy9MpdD2/N4I31w1NpvxYeReGvKA9DGcYMMlx3nS1GKeicOCzf
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXw/fGhbVm/VkN
 Xk/K9iyH2kyEuM07ZgzApoVsA7aK+E2c/JqGRmckp4rFtN0aa46/oS3iy8t9Tm8XXZ2fxbI66oB
 d8pNFHZ7iH++ZeUcv2eZPgxD42E7NWXqD2h1OU8MhQ9JQNk0Bri6TNbzA6gz758ZrChb+a2XQFA
 5nwAC5u43sAtA0KI0uYYyGaDi5S7IJf1GOCvE3+jKp+iU88yew+/BKXM0T76s4kzKDNKk7K8bKR
 Kr8yOuXQ8fVVhKPG/mNJVkQ3EwfylCC2CZS4sqJg+tCqFUmCZm+r8FWJGrWpTBf6nIfpyE7oiAO
 VZrJ9PAVXw/1pyl97krIDsTBamVTJuY6AUlYGQKqHNqF85dCP17Ty7JL5/stfNTnEa4vxOQC2nS
 l8wlUN7Iu6+iy4w27EM9D48uY2cG58OpMVT6eY8QqMsYTsY4ppEZIUqwMkQZGKnLpP1+xGu6kly
 YOqTU4iXYH+X3q/qlvw==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b17daf1 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=enEnQwnD4QrxiUUDMyEA:9 a=V8yvMeUrOIq6HSHK:21
 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX7NfDndjfPxt4
 AWxoX14ImD+ENZP++IjiWiniydhPg7QPhgTS3srGgZD/m+vXmUCiiOfKnUuM0u10mx3CYOkXxpw
 2Q3foiQ6eLcjH/ch8zTWlwEdrwxjdFE=
X-Proofpoint-ORIG-GUID: 1UbLCTTasBJasOD8LHSfqTREwNkXvoFZ
X-Proofpoint-GUID: 1UbLCTTasBJasOD8LHSfqTREwNkXvoFZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

Add node for the X1P42100 camera subsystem.

The X1P42100 CAMSS is a cut-down variant of the X1E80100 (Hamoa)
CAMSS. Compared to X1E80100 it has:
- 2 x CSIPHY (CSIPHY0 and CSIPHY4) instead of 4
- 1 x IFE instead of 2

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/purwa.dtsi | 103 ++++++++++++++++++++++++++++++++++++
 1 file changed, 103 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/purwa.dtsi b/arch/arm64/boot/dts/qcom/purwa.dtsi
index 4348dd3d1dc5909ed16fc8963c2ecdf90f9f05a3..1f37512cef5cef0b1dd94350a42a11481e40cc89 100644
--- a/arch/arm64/boot/dts/qcom/purwa.dtsi
+++ b/arch/arm64/boot/dts/qcom/purwa.dtsi
@@ -9,6 +9,9 @@
 #include <dt-bindings/clock/qcom,x1p42100-videocc.h>
 
 /delete-node/ &bwmon_cluster0;
+/delete-node/ &camss_csiphy1_in_port;
+/delete-node/ &camss_csiphy2_in_port;
+/delete-node/ &camss_csiphy4_in_port;
 /delete-node/ &cluster_pd2;
 /delete-node/ &cpu_map_cluster2;
 /delete-node/ &cpu8;
@@ -19,6 +22,8 @@
 /delete-node/ &cpu_pd9;
 /delete-node/ &cpu_pd10;
 /delete-node/ &cpu_pd11;
+/delete-node/ &csiphy1;
+/delete-node/ &csiphy2;
 /delete-node/ &gpu_opp_table;
 /delete-node/ &gpu_speed_bin;
 /delete-node/ &iris_opp_table;
@@ -39,6 +44,104 @@
 /delete-node/ &thermal_gpuss_6;
 /delete-node/ &thermal_gpuss_7;
 
+&camss {
+	compatible = "qcom,x1p42100-camss";
+
+	reg = <0 0x0acb7000 0 0x2000>,
+	      <0 0x0acb9000 0 0x2000>,
+	      <0 0x0acbb000 0 0x2000>,
+	      <0 0x0acc6000 0 0x1000>,
+	      <0 0x0acca000 0 0x1000>,
+	      <0 0x0acb6000 0 0x1000>,
+	      <0 0x0acf6000 0 0x1000>,
+	      <0 0x0acf7000 0 0x1000>,
+	      <0 0x0acf8000 0 0x1000>,
+	      <0 0x0ac62000 0 0xf000>,
+	      <0 0x0acc7000 0 0x1000>,
+	      <0 0x0accb000 0 0x1000>;
+	reg-names = "csid0",
+		    "csid1",
+		    "csid2",
+		    "csid_lite0",
+		    "csid_lite1",
+		    "csid_wrapper",
+		    "csitpg0",
+		    "csitpg1",
+		    "csitpg2",
+		    "vfe0",
+		    "vfe_lite0",
+		    "vfe_lite1";
+
+	interrupts = <GIC_SPI 464 IRQ_TYPE_EDGE_RISING>,
+		     <GIC_SPI 466 IRQ_TYPE_EDGE_RISING>,
+		     <GIC_SPI 431 IRQ_TYPE_EDGE_RISING>,
+		     <GIC_SPI 468 IRQ_TYPE_EDGE_RISING>,
+		     <GIC_SPI 359 IRQ_TYPE_EDGE_RISING>,
+		     <GIC_SPI 465 IRQ_TYPE_EDGE_RISING>,
+		     <GIC_SPI 469 IRQ_TYPE_EDGE_RISING>,
+		     <GIC_SPI 360 IRQ_TYPE_EDGE_RISING>;
+	interrupt-names = "csid0",
+			  "csid1",
+			  "csid2",
+			  "csid_lite0",
+			  "csid_lite1",
+			  "vfe0",
+			  "vfe_lite0",
+			  "vfe_lite1";
+
+	clocks = <&camcc CAM_CC_CAMNOC_AXI_RT_CLK>,
+		 <&camcc CAM_CC_CPAS_AHB_CLK>,
+		 <&camcc CAM_CC_CPAS_FAST_AHB_CLK>,
+		 <&camcc CAM_CC_CPAS_IFE_0_CLK>,
+		 <&camcc CAM_CC_CPAS_IFE_LITE_CLK>,
+		 <&camcc CAM_CC_CSID_CLK>,
+		 <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
+		 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+		 <&camcc CAM_CC_IFE_0_CLK>,
+		 <&camcc CAM_CC_IFE_0_FAST_AHB_CLK>,
+		 <&camcc CAM_CC_IFE_LITE_CLK>,
+		 <&camcc CAM_CC_IFE_LITE_AHB_CLK>,
+		 <&camcc CAM_CC_IFE_LITE_CPHY_RX_CLK>,
+		 <&camcc CAM_CC_IFE_LITE_CSID_CLK>;
+	clock-names = "camnoc_rt_axi",
+		      "cpas_ahb",
+		      "cpas_fast_ahb",
+		      "cpas_vfe0",
+		      "cpas_vfe_lite",
+		      "csid",
+		      "csid_csiphy_rx",
+		      "gcc_axi_hf",
+		      "vfe0",
+		      "vfe0_fast_ahb",
+		      "vfe_lite",
+		      "vfe_lite_ahb",
+		      "vfe_lite_cphy_rx",
+		      "vfe_lite_csid";
+
+	interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
+			 &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ACTIVE_ONLY>,
+			<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+	interconnect-names = "ahb",
+			     "hf_mnoc";
+
+	iommus = <&apps_smmu 0x800 0x60>,
+		 <&apps_smmu 0x820 0x60>;
+
+	power-domains = <&camcc CAM_CC_IFE_0_GDSC>,
+			<&camcc CAM_CC_TITAN_TOP_GDSC>;
+	power-domain-names = "ife0",
+			     "top";
+
+	status = "disabled";
+
+	ports {
+		camss_csiphy4_in_port: port@1 {
+			reg = <1>;
+		};
+	};
+};
+
 &camcc {
 	compatible = "qcom,x1p42100-camcc";
 };

-- 
2.34.1

