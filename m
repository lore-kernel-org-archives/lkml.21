Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148542;
	b=0tUM41c2TwWMvZMFtegZOne5C+Xuzl78X98mahZaYOb1eZre1sh0pzYavbIq/N2hptVp
	 ibjU+W6tccRNZyHC5aTqI65CBFcBQv305dTl6LiG7j1vviczs/Sz28VOzQs6O0EbXSdDs
	 Cp04mN4Duqb0AGrUACv9AU+k37x5d+DmMkAPo6oo4+j7mvI0YiL64IsFU2rtUaeDBUg+1
	 wm45LPYA81DCouzmpT5rvEw3ZK7VEnLot4835W1bS6wOz7+zSRoSPNpcISYNlkj24wLSf
	 WWzyxtSASfyfbPBkMakjFG4+g73qk6NQBn8MDRjyYjY3d20RcFoZZrTiHmdeHnVSgPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148542;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KHby/7mQIoszakV1isYcNMFr5Z2RcBmnagCQmJUjFd8=;
	b=x7C+/F4CN6YAxJWJWqkY1aXM3F3PZYu22fFRI4MbWWnPToAoN1IvM5/+V3cJytPtea09
	 p3TBXF3oVDO/ZiBCq6wfXyrDSLcKXtnl/fSmz4lHTxKeCWZKPA19G9XA9tsFoN3XE7Xx3
	 wnS4RoTWPIBVSdBdGxh/pwWe0ntsNW3MBMFOc6CVqVyh7W2JRgSg7DeGT+Dpjs5/vbkeY
	 68UvFMv5iF/FaC1hXqiVt7bCwcAV3obD5BdLme5TEkIm6YJf7sNjKdfU5aI6Ptbzx2EOl
	 5OHBMocPcaFDwrWX/1QQOvsgVVdrD2Z1uKPR/QauLtKiqrnIivP/HlleI9rGCGZquVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dlCddOQ6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="kgUvU/35";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4EF7606A692
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4EF7606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dlCddOQ6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kgUvU/35
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCKVwWR734213
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KHby/7mQIos
	zakV1isYcNMFr5Z2RcBmnagCQmJUjFd8=; b=dlCddOQ61Lzv99dhruwC7Swqln+
	EzGLwy8GMh32WNmotHlDdj8PUY4L1Vb09fEk+nMV2oX4iewA7i9BbfMC/BC73FyY
	r3qhgBl+CFSN5BubRfbyrlYACxs7k9SxETuf94DOzAZLBmp9zY/4YQYs7J5c2KYS
	MJ2R7tKZWgLdKKK6+eOy+L/BOkLax2wzUlJCHz4dhv+vRCiA4jT6seEgqJ2luTN5
	i1b1yaXhwgAQlkAeRr95NysQ3n0eBYIAHM7LJ4/vEFaNHjWhBgG10RuQ0c+b2wcf
	AWu3WIVN5JRAhZFGfEJ907Cw34ZDbYmu7M8jsP+pMoNNsUB8w9b0m8WNvxA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt28by-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:41 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so1129831eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:55:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148541; x=1797753341; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KHby/7mQIoszakV1isYcNMFr5Z2RcBmnagCQmJUjFd8=;
        b=kgUvU/35dVc3B0r0yGVa0vDSo6a6aPfTpcf0PNo7t2YunYUBiR83P3nqhqRnrS3uvB
         gdwwcFeTukC9OgYPyjNL1DPiijxTTZwu2YA7JVOsH9H4ZFLY6BRgi4vHaaccTIE8hw4d
         kPzTZ+wYo6hsjzYB7cHgLBHpRWr3E4Y54jtsh5pzcWN/AD0QNL6vYS4xA49LTZtKnFYB
         LzzyqR+CXcKSKlUkzRPo2dCQJ5cNKBfrfA2IFKy+vsH0vx0wqmXKxUuLI6E1fZP0Jiqw
         89Yml3mT3g0KExo0UDwbKojNr4IJRe40oFBgyF8wp4d/ps3sB2lYWyvx1Q5BJE5Lftun
         enzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148541; x=1797753341;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KHby/7mQIoszakV1isYcNMFr5Z2RcBmnagCQmJUjFd8=;
        b=J52TTKzlD344tauenPXa5gY8yx9LeVrboTezj6rqPLg5W4j/HebFoA98lyeOtaABqY
         IVXgECH/ev3yR73PmUd47ABZDgWkxFdkCHnr2n+HNb9T8+xc+4si+L/tvg4m14/5ZQ4r
         o4vu3P0zOciMLOGAlGh+lJn8Em9T6AMh5ZcICZHK+QAYJHyocPKbBkWhAwh5puVyXrss
         qvCQVduXLdfFuhJ1o/GZhs8gUluphmM1fBR/htHHS32mN2LDUNO/zlBTt6jXFVCEKoXi
         ciehkE5MadgTtzgXYxaUpbG6qylG8Cfs0yOKn5Eol0kzlypu/d72sxKbb3xDBx0n0mDx
         YZsQ==
X-Forwarded-Encrypted: i=1; AL+hErG4BPDOjOfEpmRfkzlLUMDCGrxKFyc77g9duedt/CpsbuRRzbjPxvF0ujnfUldjTpO+70ooKlbGrjYx0Dg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHM4QgNF9vF5muu48WpuPSOkuoF75TVnRal/0mxxIk9WtBMYGLc
	RnIQcgXqpclNt/IvkFHHjzTu8pimpFhMpB3qGrBNqvpvltH75Tefa/EMHU+CH2jU6OT5Lvrrv02
	v4heLXRRkofeqXIGXXUDzxPLN0cO+KtDXCTgs1KYCLq+cDXb7BHBTNa/2jbjMLcXAcsc=
X-Gm-Gg: AZFdTZfyaqJmcQEwItGvxkmx/kbGoyqyjMc8nuRAPQ9M53GhFEo/a/QO2Wtm0WHeXfz
	FIIFiKJA7DWfBiRWcqzCatWqpaPU12nWt+IdhamF2cogz2DK1xj42s67IlZk8VUP8INftci9N09
	CZhrq7vFRFUrqdkpaRGFevrzecrZIXScCSEKYscMNGEGASyH7lQL4b7W+vkKYDTohWE9R4ROVIo
	oOjM9/1KXqczI3t4LNWBDebiVz1akN3qI3eryM/8xoUdiH3ccux8CJGt1L6Y6ZWtlVk/iZR3pmU
	dmI+Mj+5REdPFA2Jl2O1Byt1e3M9phqK3ZNJ4Da6A0yPwrMRaK9DdlWCdSw1JnlMgeefv4n90gm
	ymsBePZXtNQLB8SeZpfLDWk5nT06u5JhbyrZzh9YjxkddNWMowYIPgz2VvOq4QeqSf0jRv2dlI2
	bMYg+DWwLpaX03laUOSk7oszbI9+bLqLmS70ol5AWr0vQ=
X-Received: by 2002:a05:7300:6da0:b0:389:abd8:9f74 with SMTP id 5a478bee46e88-389fc946b20mr3852960eec.21.1797148540639;
        Sat, 12 Dec 2026 23:55:40 -0800 (PST)
X-Received: by 2002:a05:7300:6da0:b0:389:abd8:9f74 with SMTP id 5a478bee46e88-389fc946b20mr3852926eec.21.1797148540162;
        Sat, 12 Dec 2026 23:55:40 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:39 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 10/14] arm64: dts: qcom: nord: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:37 +0800
Message-ID: <20261213075441.37369-11-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1e4f7d cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=jHUApavneTHbR7v2qAwA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfXwUQNDoXWMm3i
 qvIbQ89V8gEviBQLe+D63IbA3t6Lo8GDp2tYF0B2GWANdmQFdYcp1EcGJRm98vmvNpeHwJSxNNq
 AmbZe0HAphdSDHuAWp7TLEzJXD+GQ3Ny7JZBaKh5hCyJBSkRDk8n/OscDW9r37aEUu4l9G4Gd6t
 ijmBKIkciDvhvcWtfyu+IFWdD+fIR7XB2MR3Ng9JjXYJdxgOSwJ5FCeVt+UuKbJ0VspEShGqSHG
 ihlbz0kTBnSMSybE1eWce8pVoZeMrg0ERBRDWkfGh+JAaLq/RApfj3HI4IWTp6YborSTpLB6LNS
 xBf2BjmKJ7CiSBjWobprH85XcPdx9HQjTpjm9Y1jxd0jy1X/5/um4+jsYV6h/Z1c5NwiZrCAfa3
 6bGzdaqv8DAScky0TtuC9Ku6KSdrvW9Kq/ysWQ6hPOHOS/Yn1iVsphbuD0d9fitAmNx4j0g+AtF
 kkHz+OnmWszxkjQiQeQ==
X-Proofpoint-GUID: f8rr-SKeJH_QQilOH3u5qJjjOroNM11R
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX6s8JgX+pJUUz
 YV2OLpMrdr/TkacxWmhcW3rSUj9P/zMtVNo21J2ufoB3mcoH2Yj1drkjhzAZ0WG4FuHnnhzcouS
 c1NgSq3TWBXkQkC2Nmi68MS8gS59ATQ=
X-Proofpoint-ORIG-GUID: f8rr-SKeJH_QQilOH3u5qJjjOroNM11R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: dca3e74978c4 ("arm64: dts: qcom: nord: Add support for ADSP and CDSPs")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord.dtsi | 64 +++++++++++++++---------------
 1 file changed, 32 insertions(+), 32 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc496..3bae5438ba0c 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -3155,36 +3155,36 @@ compute-cb@9 {
 						dma-coherent;
 					};
 
-					compute-cb@10 {
+					compute-cb@a {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
+						reg = <0xa>;
 						iommus = <&apps_smmu_2 0x030a 0x0040>,
 							 <&apps_smmu_2 0x034a 0x0040>,
 							 <&apps_smmu_2 0x036a 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@11 {
+					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xb>;
 						iommus = <&apps_smmu_2 0x030b 0x0040>,
 							 <&apps_smmu_2 0x034b 0x0040>,
 							 <&apps_smmu_2 0x036b 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu_2 0x030c 0x0040>,
 							 <&apps_smmu_2 0x034c 0x0040>,
 							 <&apps_smmu_2 0x036c 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu_2 0x030d 0x0000>,
 							 <&apps_smmu_2 0x034d 0x0020>,
 							 <&apps_smmu_2 0x036d 0x0020>;
@@ -3319,36 +3319,36 @@ compute-cb@9 {
 						dma-coherent;
 					};
 
-					compute-cb@10 {
+					compute-cb@a {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
+						reg = <0xa>;
 						iommus = <&apps_smmu_2 0x070a 0x0040>,
 							 <&apps_smmu_2 0x074a 0x0040>,
 							 <&apps_smmu_2 0x076a 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@11 {
+					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xb>;
 						iommus = <&apps_smmu_2 0x070b 0x0040>,
 							 <&apps_smmu_2 0x074b 0x0040>,
 							 <&apps_smmu_2 0x076b 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu_2 0x070c 0x0040>,
 							 <&apps_smmu_2 0x074c 0x0040>,
 							 <&apps_smmu_2 0x076c 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu_2 0x070d 0x0000>,
 							 <&apps_smmu_2 0x074d 0x0020>,
 							 <&apps_smmu_2 0x076d 0x0020>;
@@ -3483,36 +3483,36 @@ compute-cb@9 {
 						dma-coherent;
 					};
 
-					compute-cb@10 {
+					compute-cb@a {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
+						reg = <0xa>;
 						iommus = <&apps_smmu_2 0x0b0a 0x0040>,
 							 <&apps_smmu_2 0x0b4a 0x0040>,
 							 <&apps_smmu_2 0x0b6a 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@11 {
+					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xb>;
 						iommus = <&apps_smmu_2 0x0b0b 0x0040>,
 							 <&apps_smmu_2 0x0b4b 0x0040>,
 							 <&apps_smmu_2 0x0b6b 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu_2 0x0b0c 0x0040>,
 							 <&apps_smmu_2 0x0b4c 0x0040>,
 							 <&apps_smmu_2 0x0b6c 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu_2 0x0b0d 0x0000>,
 							 <&apps_smmu_2 0x0b4d 0x0020>,
 							 <&apps_smmu_2 0x0b6d 0x0020>;
@@ -3647,36 +3647,36 @@ compute-cb@9 {
 						dma-coherent;
 					};
 
-					compute-cb@10 {
+					compute-cb@a {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
+						reg = <0xa>;
 						iommus = <&apps_smmu_2 0x0f0a 0x0040>,
 							 <&apps_smmu_2 0x0f4a 0x0040>,
 							 <&apps_smmu_2 0x0f6a 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@11 {
+					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xb>;
 						iommus = <&apps_smmu_2 0x0f0b 0x0040>,
 							 <&apps_smmu_2 0x0f4b 0x0040>,
 							 <&apps_smmu_2 0x0f6b 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu_2 0x0f0c 0x0040>,
 							 <&apps_smmu_2 0x0f4c 0x0040>,
 							 <&apps_smmu_2 0x0f6c 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu_2 0x0f0d 0x0000>,
 							 <&apps_smmu_2 0x0f4d 0x0020>,
 							 <&apps_smmu_2 0x0f6d 0x0020>;
-- 
2.43.0

