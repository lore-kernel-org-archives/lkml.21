Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528084;
	b=aa3SVzlqO86i+B6iUGqWjR0r6+FXfEoR5wj/u0Un2WvP9XiHFHkXroYFEouNdzNG58v7
	 NsSDUZSz9PJJ7Diz+GSn/5udow8v8yzhDtkFIppaX+VZ8GOPJ3aDmQiwFwHuz+GhcWng1
	 WvH1csvKQPxKWds0Fomz4wKVR+lnjTvWD5IwaxNfReLjg7O9BJj256A72vETFvBusF+TX
	 sVXHRNVMbTKE3oliBOGMxh0tkAZZh4oGkfo7o6n13KUZVRCNIiHY5jALjtuXUng+hxAMB
	 agFZiSLll1WiH+uEK6XSerYC+abOM+JaSadoY1PI+nzzNYohsGsQcZqdlynPTHQ3hpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528084;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+selbLgp7fPhH7/B+AJTCjffuJ7e9obF1o6QEn5O4lU=;
	b=xgf8V+zQTnt3UvID0L3Rg//a8Ssmz8M+gT/VPC+NK4WpSSXjuoOkYp5hIskGc4EwVxQ6
	 5qwrXisBEPXxIUQzt4NkhNL6LVHjajoJsvvceyUN4l/jaiQasVTZET44l3XEvISTLmaZd
	 7GcZyrcAszFhMtfnPNp5lBf/k5QfmeTQSY1gmmhAi1m1dQEdAoO6bdp0ppBtpTmTYxRcs
	 1iRufVOslbQoXrQ4T6ysMOnfMyClblcO44aA831hU+HaGpF0R7CV395DKB1Set6Jodm5V
	 sst7k/xkQh9qV7MxMqARqs/C9UXKUvDPEIGou7cjoKnCxixcZlzxRpdvH75OhqvS0aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=krfK+7OK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DarNkCWl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4482F606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4482F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=krfK+7OK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DarNkCWl
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3mXXQ1645295
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:08:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+selbLgp7fPhH7/B+AJTCjffuJ7e9obF1o6QEn5O4lU=; b=krfK+7OKrixCDGo0
	RDjEy9x+o3PTqWxQ+J0P65w08wdIf47yeo6c36ZLiJQ+IZVydgL0mn+MSi9IrFpN
	MqHRVJcwAhIBfvwNu0M5b/D7pgfK4CGReT16mcLf4yiW06zba9M1xWzTb3QNq9sc
	Pgh6ox7/uOmOR12xacaZPX2sIY5u+7P/RDGgyG2yPMyHCPOuLqPlDPaSg/DJf7Mh
	2N85c+0RlNR3pFfcB5iluO3N7ODu3yJAY3eUaoRZ5FV7ALyW4hqP/rAxHDd6LEnJ
	BQjIoO0/8z8+oQ6jVn8DVRHxv/GXgaHckQaDDDDvG+R8dH0/sh9FZA1pD/2RSdfK
	dgeycQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw3s9t5t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:08:03 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f77b3446ebso76888405ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798528083; x=1799132883; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+selbLgp7fPhH7/B+AJTCjffuJ7e9obF1o6QEn5O4lU=;
        b=DarNkCWlT38Xd588XQ9t2xfuKxbDoUzok7AOIJEKg3/nHcEd8/izhZlW7pp1PiUP4m
         atH0XrgGaqPXli3IfpiRP7xtSG+aVeZ9LR9ie+M4ySXAF8XRzXZP28fIfrbCyRudU5lI
         hB1Ij4PSmE4rQ/ZDy1JV9EPSRh2D5YCkTZpIA1cbKH4EtuCdjyJxKBmhEmp0r4t4JCpz
         DwWVvddLIRyr0c1U8ajIM8HTMc1P35NWkl3z67k2XxuiEjzOQN38kCbcwueBgJVtbFCo
         bNrRp7eG6CftmYB6IFRDVXadCpBGOYTOGELT9DFNIrERj4nomjKOsSZWnqeufX0PBb6+
         A+SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528083; x=1799132883;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+selbLgp7fPhH7/B+AJTCjffuJ7e9obF1o6QEn5O4lU=;
        b=zNxQQg/gs/IU8kzgd0gcf7gZrptszLJV6e4Owzd9dmWbi1sD02xBkfSFao778k39jW
         4jy1/alzzMyvddsiW9VRNAgjgkK51+e4AoTF3d/qSVzY1oV2k0ZBwiCcjyGReDSAY2XW
         5M8OWDe8rDyT05RtIgy0tTtQydjedIuIBYZVx15Hzo01JgIXdmscNi/xZ1ECTD22Tc+j
         qKAy/G3OMsBl5dEGgE0g2mtedeDFCSRn95Mv4/TGZFq3ZHGScukd3G/xF849SKCOa30u
         Qc1HvbWwdMoTMaTp9s/GvU/i2TNGwpU79BfbomLv6XWjKda5BP69otkrxv6i+mo+sWJN
         niXg==
X-Forwarded-Encrypted: i=1; AL+hErHbiCdZdj1GBr8pfDcACGB5Jc4l/nWkNdyO/tE0stOH/B/VI4FybbAtSa3bqU1xhEhp+rh2jtll1/2Wanc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbj539EyqtPxVNe8202quUh8CRMy1+O5DWZDHciOh4OKrIfklj
	eGgjxG6bQ0PWEPs8SKAX8RVkB3pg5x2ld3jmFV/ds3gAHhJBiIQKr4HLlR1CgmcMxWHJULekzX1
	CCky8PJtlptX+75j0Mu0Tdth1otcL0kzLUIW4g0SGKSF0tBpfpTWQR2Zz3zeS1A0aoj0=
X-Gm-Gg: AZFdTZcKDpDo9rbAVUNvsA1OjnaUyetdTI7mVf0VKl2qu3sEeSRvKwz8SCWPOr9iUdi
	d1Qq43S+RWdyqNPFKRe9S4QymJJ0BEeb/FCDhyWOJRquFZKSl2xCUI7yXwjDatwbNUIxy7bQmuF
	x0KWdoG3UuNbBdBGVevHjeqJm0zYkqnn2mVrMLm6D3i5ZmXERDfUGXe9mzd//dj6viQR5AnM7Xo
	W5JuEqMdfjfHuhD04Ui0a69koSlxj2RH/pSTZvtkUGRvl2Ht1uqTvLSRGsUP1wuojB8432EXxxH
	MlBvk1//OQlHkX5j8UZ5IFZ2DJVTv203HSH9J/bJojegFiBgJVr8LXlQJI1cBc8kGKDeWDees5H
	39FJq+VzWJDi1RTE0n+Z+k9qn2gtKJtuYyML5n0NGSjplEzIYhjOU8G8hVqMa645QqzA1eQCalf
	VNaRWcmCXHbc5tGXh7
X-Received: by 2002:a17:90b:5590:b0:3bb:761f:5051 with SMTP id 98e67ed59e1d1-3bbbaeb7afdmr19398263a91.4.1798528082923;
        Mon, 28 Dec 2026 23:08:02 -0800 (PST)
X-Received: by 2002:a17:90b:5590:b0:3bb:761f:5051 with SMTP id 98e67ed59e1d1-3bbbaeb7afdmr19398247a91.4.1798528082442;
        Mon, 28 Dec 2026 23:08:02 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm26890961a91.1.2026.12.28.23.07.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:08:02 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 12:37:21 +0530
Subject: [PATCH RFC v2 3/6] arm64: dts: qcom: glymur: Add TrustZone
 diagnostic log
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
Message-Id: <20261229-qcom_secure_log_rfc-v2-3-e04302779d2d@oss.qualcomm.com>
References: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
In-Reply-To: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX2571xzbJtuxb
 owiHAoGkWXEobGFIorXmCqd2nTrbLo5Ech2+8oETUUSJ5AyFCvsFdX2Uswzjiy0k5UOs9m61POL
 tL29tWc5YczLE9G7IYWaQt2j8PlqnzM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX2J+VjkrMgp9C
 oOEJlm93oUEpi2NsmiEg9r63nJjrD8EtMwvHrFudo+j6KQfFYAYP53h0jKBukbiUe5HXjnkg2Z6
 vvxf0W9DGnb39tC+wdMKm/xelp1zfY2AF9A0t85UZGaDNawgc6wlVf1+zsonayNv/92kYbGvCH6
 oan7kaaM1caNJskgfpe573TA/v5yfT18YCqkFDqNWF/y58LfXiJ+ooSmfaEBjAjkY6QPYaJg3sd
 miN+CvVm3lgFspl3QdJHDClJBMQWiXhr6wbMzutX68NuStM4smQzRC/EyhO1/M/IzCCa9cYqsWG
 4yW/u20mAhidje1w8AH5tBr2Q2VPNy79M+NzoFrv/c/i/bxmsG88qsYlJnDPDw/XsaIjKjibT9w
 GvAl1WHl0iuOZz4ZnXXAKxlDIx9Rn6ZkacBv+9rZcqbuw0ltLmlFvl4l3oNEdlm+GIcs80fm8IC
 t/tktF9m+Qhm8fbtcQA==
X-Authority-Analysis: v=2.4 cv=NLVAaE6g c=1 sm=1 tr=0 ts=6b335c53 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=9iXUuzHNIyRbeRGJxRkA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: aHKjTm5R2E3v7JxNQuzJ0DFa1RcW-57v
X-Proofpoint-ORIG-GUID: aHKjTm5R2E3v7JxNQuzJ0DFa1RcW-57v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290028

Describe the IMEM location containing the TrustZone diagnostic buffer
address on Glymur.

The firmware-owned diagnostic buffer is 16 KiB and its address is
published at IMEM offset 0x720.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 2e347c7e8f43..5f5be369fb8c 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -8224,7 +8224,7 @@ swao_tpdm_out: endpoint {
 		};
 
 		sram@14680000 {
-			compatible = "qcom,glymur-imem", "mmio-sram";
+			compatible = "qcom,glymur-imem", "mmio-sram", "simple-mfd";
 			reg = <0x0 0x14680000 0x0 0x2c000>;
 			ranges = <0 0 0x14680000 0x2c000>;
 
@@ -8233,6 +8233,12 @@ sram@14680000 {
 			#address-cells = <1>;
 			#size-cells = <1>;
 
+			tz-log@720 {
+				compatible = "qcom,tz-log";
+				reg = <0x720 0x8>;
+				qcom,tz-log-size = <0x4000>;
+			};
+
 			pil-sram@94c {
 				compatible = "qcom,pil-reloc-info";
 				reg = <0x94c 0xc8>;

-- 
2.34.1

