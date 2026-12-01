Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139203;
	b=aboeSsjjxv6AHM7tzlKxoR093se9KpjV7LiaA3Pqius6ESuhHiU95kzahl2ag7o0sQFB
	 axRdFzRIae2Tczo3GFHw2OSd1t4xHSfiyX0U0mAm1dv2h7g3xj4WVrIwKOfMKYe/kD91L
	 25TGv5oJ5W+ylNmX3M1nVV6oF+Y209R3CUVqMTHIi8uocAqS5MtujDsInPIDirvW5vouF
	 NUopSe74AiY/lbWkoU3jwD1fgTuQ8fkRBVnv/2xkLYzlyuhq72To66vSWut2lFzA+lKqe
	 jXUq4mMzrDbB+znEJ/ip+dnoB1kHpZPMfannewhhOsxhDZEj9v2hkR9MhY4OJ6zDTyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139203;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+08biIobzjL5O7gy++ggj3egS0WWjhzu9EmpfzwblKo=;
	b=OT/M28JRX9RFxr0dIauH7xO1Z8E0Pcmapz0tuN6t9GtJqAg18VE4RW+3IawJv7VUKx25
	 Ix+09NsitpSL0aNj4r/8lpA0iDpfurVk8QvV4wmClEcLYRaQ3C19yJVQU4kb41CPnWrXP
	 6QUBQeHoWTCgBlAHTHvCwLHeYWzYdTVSM4OVy4va2Q3OmwwyfhfKyqtKjbWMJMPvhnIJZ
	 3UGPVox70u+Ea+qD1QXe/yfxNOyRCD75DAKca7lVdfMg4irAUAXtCGFZgkbYwKyv+peDz
	 BTerkA4UaZ/omWU7tvZT9lN+b2D54izlfO6dtywiINuCNl90pIAqw44LC2LXS3+hXcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yt6uAlfB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BepuuCsc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9EA9606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9EA9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yt6uAlfB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BepuuCsc
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6mdL1996736
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 15:33:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+08biIobzjL5O7gy++ggj3egS0WWjhzu9EmpfzwblKo=; b=Yt6uAlfBbclejbaD
	5U5qJI4wgWiDiIOSm154UaRdp4WX7dL7YcIGeW+1c9cy0VFj8ti+Md5ZuY9xwi/X
	3bHU1Z+NNzWVMwIHsFAJdJ/hjU9WanwZOQC9Nw3tWzk4xaVCy//+X9BghsGeg6HM
	/mnL30rU+yVw5suvNCKNiF+GwKqG2n7tdpVCzxGBcCJ73+tCUCmsy9v65cJXXqEG
	v8eJMwxCVSKkcP0jrDwH8iAl9acgnLf3Y6qZD/hmHnmBU/sVDHecp91zm7RkXM91
	maLoJxEOhWA87VCZYxFH4mf4ULqVAjtr+ZoYLipSI7sfQ0auFWwXNfYiTZ84kZqP
	cUtGsw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbm05b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:33:21 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-383ec96a7deso13882979eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139201; x=1796744001; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+08biIobzjL5O7gy++ggj3egS0WWjhzu9EmpfzwblKo=;
        b=BepuuCscvIa/Dg9uS7hyhuYcv4GMRVtmmSmXBJgJAb2jUsIBmegvKByqQI0m2kqHvi
         H6deLxVlVmH+cw8Uppbv2N0PLf4TMz5Ng/9LXObP6Oc8HIX4W6oO4+3XRyB+bSBzMjy5
         9uled8b446OejxxmWKwOdI7AGIPJHqdbItvOrc7vDl4HmnkMxUMzr7byGk7j7wYC0xvi
         lzWCLpschVuGn4Ebdk9hDcj6IVuPspupVRcV11GhpFBJEPVN4quHyPeIgaW/yyZfB10s
         /T7MYHO/cLBuYbGbg2ZNTt3lT1g0N7DJLEm3Cu7swUYhR59Na1foKcutK1VeNqEj6fFP
         ITVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139201; x=1796744001;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+08biIobzjL5O7gy++ggj3egS0WWjhzu9EmpfzwblKo=;
        b=tazSIJscgRf53kJwSSUWlfSfJhpcw5TTQQwU/ARZwTS/DAqvEBkEBsdWAFZyju+Y87
         WLEodO/jrBEq7CdaQYjvMcNQpI8Pc3enhBI3e6iOp9114LMSd1A2Mj0xx9mbvCuAutMi
         d4enThSJB82bdXqSNDwJcXwZzRCHPVzHGmDpo7o3FMKaUKkjZ1o6giCKcb94tQtQ4fKE
         mEEWoySyrQQwriFcV9PYzJaBArKtTo6t8ntuIMa4t/XYMhaYVnx5ytLGU2hTEFEY/Vgs
         8ReB98maKvToUA7MkW5qzF5qHULPHhvQSmLKw2P1dZdhHQyNGPM8s4lhIXWdvmBNdvD7
         bzcA==
X-Forwarded-Encrypted: i=1; AL+hErFCqP9q9d5TfSRtcjEbnd5ObCeG9P7G8bMU1f5qwnmqp8iAChuJla5WckEVgWFOai1BbVpE2u91lD+41wk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PyZWXevdfdzPLIuObXttJdHuT0UJ4T6qJaeRtUHVnQoG3i2oH
	/peFjqh5QeHoxtf1j5695tZUrcozL/7zZ/MdyjB/wkSAo/QQ7xAuoDMjDQiJvQjM5fIpPJQhNbi
	jICvG2nnRQWS4QycGnapaNFkPbR+WzXaLbR5OB+sQlEc9plYlMGPa3FSSe3qOLsrSq5c=
X-Gm-Gg: AZFdTZf/ZVc1jTOqmM42inoAxgKkS+A75QJj1rQIIEjLVbPn+FQm7dJeTIq6+YEfba0
	mzzy9Xu5b1ZJ0BBqQvWAsapsr8i0hRkw2wySq3EOOVhWQPW30nrIoEhpRD+1e3IXilmzy99vuLh
	2uThVQ5/yq1Hv8efxjPGW7aI1hYFYdenhupNebvEzYSPYIlNsvFvWQ1rcNYxmLP0jP2yegYzMoo
	2qAH6xIPozDGubT//Ymet7ynF87TXYZdTLV5DJJiRXw2T+OmkgABtSCdle+PZWEcU10viQReFVd
	A07rlDILKIT9gn58peYuTQGU4qTL5oKbyvPC7z3oUsq8ENaAiB0baUk/v4Ics7xkyWqzWYPoXoY
	MF9IJ+ZISfp7wLFCszTqP0TfTcZLGxIQsO30mhSFsIUrzb58ZoxKCA78dRR+DzL6qeAbwpTWNnV
	GooAs6
X-Received: by 2002:a05:7301:391c:b0:384:df31:69fd with SMTP id 5a478bee46e88-3856fb6a672mr41528887eec.14.1796139200775;
        Tue, 01 Dec 2026 07:33:20 -0800 (PST)
X-Received: by 2002:a05:7301:391c:b0:384:df31:69fd with SMTP id 5a478bee46e88-3856fb6a672mr41528859eec.14.1796139200170;
        Tue, 01 Dec 2026 07:33:20 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:19 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:42 +0530
Subject: [PATCH v5 12/21] arm64: dts: qcom: sm8450: Add GEM_NOC
 interconnect for adreno SMMU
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
Message-Id: <20261201-smmu_interconnect_addition-v5-12-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1160;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=+WRYxc+6EkGOgAYxMa4V8qcIFDHlHQNmK3ntCNNeI9U=;
 b=GA4Nl8++lUGz0+ECswr5WDxHvxhI58RaN9zVnGc9+tpnXxduBdcQ+oKPDtKPNTUiZyII0iYpG
 vEaLL+kh2amCRJMPEcByJxm72ORREgKEnTfOphAXGfXQ87CpWGTyOy3
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ee8c1 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=fzENmhSgVi5qTvzIpAsA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXx/kmQS1ngQEa
 WDawIcwvLLoPU/XMNPUwHqxVjCYMHkXl6VxI5/zLEGl9eqyqnXp1D5f0IhbOo9wXAQHlgrY9hdd
 E22CNhO1xAEpzI39VPJlQNzVCjjr5LA=
X-Proofpoint-GUID: ek90ziFX48eeAC44ZC1RZPOOi837e3eT
X-Proofpoint-ORIG-GUID: ek90ziFX48eeAC44ZC1RZPOOi837e3eT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX0No0I5aB8mah
 gSyWBom40B0YXstRY3T8K4awfiysPmZcjfVWkUMlKltswm3Npvb4ohUbLSjKHWjtZ72wznB1hj5
 IKq0nXxxdBEEDBLMl+Wy3xRn1Ftnkl66PDsAL4c6IZAGYcBhCuW6O8sIP4saXbih3RV2Ddp2Eoc
 2VKThmbeQ+T3n+jJrQKYzbs8xlI4IcBbJ8hQXT0mUUYTHBf7CJj49h+ED5rIkKzmCjYFI+1Ctl8
 Q3g1p3DetdG86BZ5zUWMVtJU6WZyXet4emzdl0GEU4c71/5/xzApJGMoNymNXnMnG7McE00DWVe
 U7M0mNavGoHDN1pkwBuneAWbkmdZnREN418CNVRuPHknUya/yVfGt4asa9QrRiE2CAHMkUAqtvm
 jGhlK7q2EUpeJhd/0E4h1okgwKnbO5+HP5BJdqgMGdOVvkKaQX0dpimzzs+cfYTVBG3A+9PY6FT
 GnnrJILcGoZEtLCrEzA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061

On SM8450 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8450.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8450.dtsi b/arch/arm64/boot/dts/qcom/sm8450.dtsi
index 8f84668169fd..f7dab346cc70 100644
--- a/arch/arm64/boot/dts/qcom/sm8450.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8450.dtsi
@@ -2619,6 +2619,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		usb_1_hsphy: phy@88e3000 {

-- 
2.34.1

