Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148515;
	b=U1lC3rHHE7bLDxeO8XgwliLPvshER8qiSNOV1kRPSX88ncLjjtCtjxgOk4r3T64hJS/7
	 kn15O8KpLNRpUpTOppHpHAWlVPPLh4mpZpRSVqj1U38vupXStGvY9ucxY2BZ9eC/xHTkT
	 /QY47/9E24F0EWV4y8xixBtv3GrMTEx0DqkRdjEorDTyf8R3QMKE0OrxDta5MnMjehXnH
	 DM39v9YgV86i97GhjZzdcRoVoZairot80+lZ3ScbvgwtPBNKjNXHFeMGm/jWwuyrqT9nJ
	 83+tMwGrjLnotoDyL98f6OLq5ycy309ZfNSmo/vZTXWeb1XkEi0oN2+F9uaiQqD4BFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148515;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=N/Yclf98wz81d72aTVc9bLi7tZABV/qA5OAGmXMYLzs=;
	b=b6DUWh8drbFNSXQ5Y97M3XFZ8tpTNt5+wtbeKJVDHDrKNWqrstWKI8NdsFv5ewUZTh5B
	 UhqwYp0kJz6nhVy/sS51Pi65xORpk0RQku9b7LfOY3dLGHWreUT5xt9ujL46+ClLRxV3k
	 u2/GXdluB1IfAhAaVnHG6wT9/Id14Z5b3NMExf9UNhN9XJftW/rjWh4v1d2unz9d/1KoS
	 7B/84OYlffSgkJVHDVpPUgk2pSTn4okUeU15LOITqp5aDyvtbVhJCwTYka4yHzGgRGwGW
	 tHZfUOSI/QLmDhSWONw0F5Npn4YRWFKBJrx4/ePTgj4AHkO7iiGknUkWA+pBYSXFZ3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XJL+Oomg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=czsHdgWs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE33D606A33A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE33D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XJL+Oomg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=czsHdgWs
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbDjk072890
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=N/Yclf98wz8
	1d72aTVc9bLi7tZABV/qA5OAGmXMYLzs=; b=XJL+OomgEa5imPd994mF+h0qnhF
	uEXBPKhnRWemfHddMxFdksIoc9YvXu0wqbFNTVjFA8orAc6REkdde+NCTkHKzdQw
	erIQUfkDezXLD4AjxR3Jr2oWrBkpgn5WIwGkTDYg12pzoZXYViK64M/TdKjH8wJ5
	GGRAHTuI5Q4nOQrz8Fa/F5MVQygYcm8TiMyHE0719CMxzlnD1IL0XxrHiGB3Jjtv
	vVJa9KT4fVKQiVip8jhF4FUe9dZ79u44dkCxAnXXjnEz31UoXZyGud9KN7OtRWG7
	O3qSXCZJRwwe5aUZaXwMzaU5cUO44wNu9IORy+6B5P4nk93qz+HjSAtWMdA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkt87n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:13 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38355b03cb8so2895655eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148513; x=1797753313; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N/Yclf98wz81d72aTVc9bLi7tZABV/qA5OAGmXMYLzs=;
        b=czsHdgWsLFe+tN2lSVf0Nn/m9KcThBmKOwh9eS/rEnpvakcU717tuTHMFQT1SrA15D
         rGYt/Jw+fV95RPAxunrEYUHnpIqZVHyD6uGv/MjFP90lmyNUwOxcgxuc884qMZ9Mgbo+
         gUPRHHsnADR96YfZwBtLcea3z7xw8vQguuHWh6x6q5HKFfgsmGa74XOuWplEMtF9X97C
         mu01vUnmMZ6RlyCGyt+lL3S3beMo/FrnBtlVO9cfSKbcaZj75Iz3DvaZy0tWrzgIC8YS
         jwSvsoM7J2YR4SQ57iv87ffp/AEMMFJ3zhAUD38KIR3pxT0iS33CQJS0WVfos87YvW2z
         fRcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148513; x=1797753313;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N/Yclf98wz81d72aTVc9bLi7tZABV/qA5OAGmXMYLzs=;
        b=SjMMIwNlwYKPVDFU4tt2uDnmvc/HnehT5MEfob+SfE159C+tHNKwyjM+ZML7jq+o0p
         IRt/vRz7nfD5wQ9jeykPdvs37E0x+6SE7W7EH4ZurUohNoGslMlUX0QQeKv7Ei6Czb5n
         bfXISOu6KhpHBQpLrGb0E417+J4hw69MFdEBdIqxPXzmATk3Gg+45j0K6WApMAvS2qrm
         +eXYs2xZBOPD5/g2h+akOBSEGQJ9rdyXEJrq57LXXM/YzLN9p65wRe57eSbHx/zwUfaZ
         YcvNsUOxBykkY2Fp95PyS1mw8LbApIrsBrZg6ur843mV6i8E1yJxJRPbyqmkO9+AZjjh
         ALiw==
X-Forwarded-Encrypted: i=1; AL+hErEJm7ChKpwrLyyX54R9TcEVB0o5rBXF2MgYEMH04ylTNZ+kxzv75UoXQ1yyfxKRe9kKBDm/5BGG7Sp74f0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/KWSGQa/zHSHmlPSrpXosvYd3onmy0TkuD7ZUW0hGpvIe1Vqw
	ds9X4oHE2m5VkfNQrHNGgEdg5qAV/pezj39xW0ZVGG80TGpsCu7b+PDb1AU1f1hZiBnLpZpsVSm
	m3MJhnSjTNUMIcjMOtnJpW9yPpYGu309jveu6+Kjv+qY+4PkLnGCqpevqpmv3VILS0i4=
X-Gm-Gg: AZFdTZcmvUU3IMQKIabqjNhzyKa6xop+xo/GfZFfY8cMo7wnsTpQLq9NZGZ/WD4Dh6u
	fYHG6zx8fNBWMlgKTrNt93VKwPzUdbmiK5Knh+wfGK+muaxY4L4cmBzQfrQjyN4xyDvlZEMkP9w
	WsEC0ePttn7dX1fBJSlIY0BxUsw10/W0NRWzvNqQOoHXHR/uvfVyQ+EyZE9svPFlhS/ZM6aMHC9
	XWkKvbsCL/Z6MDmtReYSDiHKpktGMA87BV4kUHYhDME4V1Xvk7eGpWxMdy9fExDEJst+2wkjhb0
	42jnb4MIo8/korobVGPz9EsDM7GbBjxf2FtvowICVzkGwGrxytWzoRoiG786LnH/zozu7EvcHDa
	RaOhL1cJs9iyvZ6D7AtBkoAoxS3YQuSOAzjdoQc4WBcXnMFpz+8XzxkzRVSnVVw4zDab8t2bNn+
	XP+W2UKoxhheGW1HiRqDPS9wnoR0rfJKgFnp7Xz+1RqDI=
X-Received: by 2002:a05:7300:2d07:b0:387:db0:ed7d with SMTP id 5a478bee46e88-389fc9487bbmr3545986eec.15.1797148512707;
        Sat, 12 Dec 2026 23:55:12 -0800 (PST)
X-Received: by 2002:a05:7300:2d07:b0:387:db0:ed7d with SMTP id 5a478bee46e88-389fc9487bbmr3545952eec.15.1797148512224;
        Sat, 12 Dec 2026 23:55:12 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:12 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH 02/14] arm64: dts: qcom: hamoa: Fix fastrpc compute-cb reg values for cdsp
Date: Sun, 13 Dec 2026 15:54:29 +0800
Message-ID: <20261213075441.37369-3-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX+yf8uNQI+zcD
 FKD5qwIo9OPcFeeQei/sWSmCHpVaxJFz9slYXSqeQN7BLdhEWWiGaYoXJvG/VlICtNanVjtp2MX
 CcCsyfG3qk6HgVpj5eJ7PDQJreGKaFA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfXyqY0Qb9zG6FB
 mekPpR19o2tkhbWG/0EEhxImFL5u3O1QYZPFOLjHFg14+mLaP6Yw8widiUCCc4QFFvsWBIFj/Kp
 c/B4+tUVgKP5/91Di4Hgl+oL0T0ayCmxDj86nv78+jABTMdENYKCEL3OTp2NRipDT7Tfi32c2/1
 xHiOjzZG/JZrEE4e4etwBEgkaudwc6ytioc5IgVKkgregijska5D5Hrx/FzrFItJtHys5u9xDFV
 rjwPGrvKkq4a1Xk8BNAZfRNIx3jJCns67zEvXSllK/DmK0ikAD6rckNa91d3djTaRPJqCskC9qc
 BJi1eOi4JYGgEfLKqj0yvTqCqVMkLVHGSjYaoGWXEQG5IC+sCUFhAIydPPqPVPa2vzNduwi4jNH
 ZoIx1QBjPV0DIeqnuhBAIhNzXbW00uDBzjvWpcoIv7VTCgDZ/MaizVcYIU0Ad1cgunzEhHfJC2O
 OgErsPfUU5z4NkAltaA==
X-Proofpoint-GUID: DoLlC8LFLKtKBGzqk3vXWQDtahCG6jKo
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1e4f61 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=y7_o24euCNJqdBkyqwIA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: DoLlC8LFLKtKBGzqk3vXWQDtahCG6jKo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

The reg value of a compute-cb node is used by the fastrpc driver as the
session SID and must match the context bank (the lower nibble of the
IOMMU stream ID) it is associated with. In the cdsp fastrpc node,
compute-cb@10 to compute-cb@13 were given reg values of 10 to 13, while
their stream IDs 0x0c0c to 0x0c0f belong to context banks 0xc to 0xf.

Fix the reg values to match the context banks and rename the nodes
accordingly.

Fixes: 653f0a1e7d61 ("arm64: dts: qcom: x1e80100: Add fastrpc nodes")
Cc: stable@vger.kernel.org
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 7d540e839452..c8b754831f56 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -9292,30 +9292,30 @@ compute-cb@8 {
 
 					/* note: compute-cb@9 is secure */
 
-					compute-cb@10 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
+						reg = <0xc>;
 						iommus = <&apps_smmu 0x0c0c 0x20>;
 						dma-coherent;
 					};
 
-					compute-cb@11 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xd>;
 						iommus = <&apps_smmu 0x0c0d 0x20>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@e {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xe>;
 						iommus = <&apps_smmu 0x0c0e 0x20>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@f {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xf>;
 						iommus = <&apps_smmu 0x0c0f 0x20>;
 						dma-coherent;
 					};
-- 
2.43.0

