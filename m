Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139160;
	b=KGRjXLNODpkgrxc7jX9N2nYYq7i1kFbBVn7bQdb/8CiOkJ6QWAeuuNULgAg9HlwfLU1w
	 SCc3/OSycXtZSs/nh5QOh9IGBftPLnmoXDGP5rz2AY2gg0stYR1NkU+WFKJGgamwXGRKq
	 alvsfljjiVc9AdMqEYT+O51DK5H2uIjXveZnIwAafcC2S7RQx2BefbibzyurXcwzLs/UX
	 iLnvwExUef/+IApX0UESL5XbTEytTvVF8t+QgXDNRv2imzexxzbrsxtuVqz+hCX2ufLsz
	 J1dcZrw1kLIRRPxHVgwzO/7+covzITJ7eG0OpUcY59uXZgGFfGT0bG57HoRiJ0d/kmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139160;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=thraGU+7EiwsHeiSt0Puz7hXWAQGczu1N7k2JNiWnAI=;
	b=FyQv9Yt+ljKfLjwP9GtJYhELT2gh57Qo5X1Qz3q/xmCnmKrZBmTXruXpSr5G3cDW55ZH
	 4H3/Da/ykuxxBQvFAYsSQwmx6/fNNEnbyAvgWRBM+FkmcX93Uox08SudByQq+8m4bwLkn
	 CfMEyxg1O4+oy+jQ7VM+uZdIEOpHwCafkilLBBtkVmle9JOW3qB4OPEIgh2dmCGJa4wWj
	 VF2NtIeXV2CNP0jOd0dEO7dzQaetXn3ncUynuS++3RTLzjL0F42yIMEIYeyeac84sh2iq
	 2eTjsDI3KvIGTZRy/5T5HEi+R4gARG4y+KqpEmhvB649cacuJApV6TDc7d35ig2Vzsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VtLm8mmd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="D7JMLE/9";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF6B606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BF6B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VtLm8mmd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D7JMLE/9
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F78Es2749490
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 15:32:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	thraGU+7EiwsHeiSt0Puz7hXWAQGczu1N7k2JNiWnAI=; b=VtLm8mmd/yZXl8xW
	l+vIXQd1mQl/m7ziMc3VA8ZXv8IjzvOt0K3Dtzm1wltjxa9939AHYtwQJMIoc3ns
	xLbujzZdpSb7vFGfzzmB2DXjBypQKUu02aUEW9PiceeKbilvlG/xWE3TPUJpzxXr
	DrrS84npmm81LtNqiTWl4IJa3wk3Tq34BUgs7ABNY0Xd5MSloYsPIsfokkS0hZpy
	pgmnsecgG5UPv9Fq0XnPlDHWJVOcmdBMmONqBJi/OVrl1aI4gQ++0M3GTWUkPAiL
	WSV9dp4TMu/qMC/O47PgsmvvbKhdTB990a/TYwfJTzUpH3J9n3giqrpOtaKQJ6ce
	yoXRtA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke33ekv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:32:39 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so17342528eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139158; x=1796743958; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thraGU+7EiwsHeiSt0Puz7hXWAQGczu1N7k2JNiWnAI=;
        b=D7JMLE/988OvR17quojqPotgY9UybirGpDqsLSqTCg9zTcYJGJZF481ElfNXB5fg3W
         J5JlGqHV7QKY4yiZENCukaFKni/RjJ6I+WM88u+CJi/uTa04ZK44jzfE9m/aA603gkR/
         sSA5rQj9eN7yqX1UQhKfGDgrLjvgXdGDFZJZeb9N2ckVnicGKAt/bUV/a0eK2ESV0q5t
         bE1NsjAmKOJ3hidgfLhIsJbfpr5BZAGmuz13Rhi2vS1+6soVZKHMvL1ZwdMHHBvYU1LP
         DvF6MNIb0AoNRYys8U6vv6eANGlRKVbGxsasSn7hYokRg++fDNVNJ3mnxJ1SaJ9anL9u
         RHjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139158; x=1796743958;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=thraGU+7EiwsHeiSt0Puz7hXWAQGczu1N7k2JNiWnAI=;
        b=HBG8aQB3W6MdBm1x1qwBfj/Hi5a45+FsPpJGWB+I08x/yVVvHkAovc2ZJF+JLXCcMJ
         xL/rQu3IUQKzjdmU27gAoFQ9ctzNydjOA/mAVQAuM1JFjGecFxIYBefBDva3ZNu7q/ga
         18uIkNMvGgpVSkqGpU+Fp/eK4rFpuzqgApeTBd4dcbHrmEDlCsJcFkupBDWGXdGXx3qN
         sI0+xBnzoqvXBHKk5Jf0i92uf728I81yRmkov2aV8wTDgR2pI1NJ87J6zTMyb92Q+MUb
         /805F7sMk07iymr4BDHTz8di1u/4662+LzJU1StIemU3LLCHm3O9Yssi9fXmDGurzJbJ
         fhng==
X-Forwarded-Encrypted: i=1; AL+hErG6G38DSyyrKK00sEkUXK02C3GFiUbLBo8RuVTveJpIdOBz8Mnp5XSX2Km7TsUTCSUJvdIU9cqt3cWNAeo=@vger.kernel.org
X-Gm-Message-State: APuU4Z99D9ylfrF3akbOv8tY4fd41apL+oGldEPNbh+a/OajALUdjSO3
	xaJawNyc9ldfn7Kv8/LgQ2xCmcurZk06LBZY5dyJGrusGFNZc7A0Wn91gwAAyUo2oYT1OrXRysv
	b1VxyM1ZSMcqi9gX8swYIH1VPHQmNn7qRwtIkOXpkZWkcHrWH/bOFUQUROAQEdKAAXvA=
X-Gm-Gg: AZFdTZc8RoDktbecYhRb4pVOkQArW1kL39vY4RkmCc57Wd6qQJT0YoWrBtVCq4rmRSE
	dZlaNHtDEDsyz+FUPTPJ9fLHzMTit5nkVVdwjr4DPfEEMKkCuSAvty2BhwOl11O4kssPQpFR5OZ
	3w8hwZQ7SCoiflxgzy2enxt14yjpzakXVy9/SnXpymxJJolGGfxDqp9EK3ZCovqWfyAXkYNVpSB
	vZmusb7YtEiA3CRBr+D4wxmTrz42n9JlmvMdmO4gcysqHTgLVT96IyAvI94sS21x59lGS0aWWfS
	qlOz0FwlFFDfft4iRItmBXJZzQ6kHUVq6kSOGwZVjWGFOn60xnYBkU5UN6QAqpIj3uk6sgKKv8z
	OsmwbtbZD5Sx1jAYm/a6HeIak1Ibj2OYXwGfRhDxvr3TF+oWURzWTK7yLBUcfentza738cokzFt
	R3gkgQ
X-Received: by 2002:a05:693c:42d1:b0:386:b0ea:327d with SMTP id 5a478bee46e88-386b0ea3549mr24609966eec.5.1796139158098;
        Tue, 01 Dec 2026 07:32:38 -0800 (PST)
X-Received: by 2002:a05:693c:42d1:b0:386:b0ea:327d with SMTP id 5a478bee46e88-386b0ea3549mr24609921eec.5.1796139157305;
        Tue, 01 Dec 2026 07:32:37 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:36 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:36 +0530
Subject: [PATCH v5 06/21] arm64: dts: qcom: talos: Add GEM_NOC interconnect
 for adreno SMMU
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
Message-Id: <20261201-smmu_interconnect_addition-v5-6-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1106;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=HByyKfcaaRXBSAVBtt2SOKU60GUFkd8eClhCxo7H5eU=;
 b=gPA1BWGMZu/jYVVr2zFLmsMNj7d3OYmM27nXVf6RocvR2XN1MkTZ82ojtfTzyFDox3mft8pcq
 SA0gX9g9KdwAY+vzj18scRVpE6pVGerhvaaAUpyS+6HAFwle4+37DCo
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: 80HHqkBZ3Q-qptPPUXU57Lc88Qy1LehT
X-Proofpoint-GUID: 80HHqkBZ3Q-qptPPUXU57Lc88Qy1LehT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX/+ZuFPMml8oU
 p/V/yyJIb1evUTuO40YtZYiZy0jlOz2yzJI7fCMeUsLlcnOhxmNOgnjKadSB+EjNqslqlyCWJ0E
 cCQOUpRCFxvVyPMKIJ57oH8raBFZBhiIMybjT7oUJi2/4M66k2zkR4rdNaiUTEEcH1G2jYz2ZjW
 jCzMPPsmYjzwjatQ5U1ZShb05Cfcs9kdwrvu9hBQfI8xlBiqJvMUKBhFazzZ4C/sxsaSBXq1zm6
 mcUI7/sDtJ0aQV52lrPKZBmKF3oFcx+ZLdPXo6LLj4Ijfn3fKiavfnUpd3qD+ITfdhikZKzxkZ0
 K95ScLHQja0Vw/y5GwJlwsAjXaUBocUIPrh/0VUQEx1VwJBIR/rVHMmEKcH5MLvMsbIlOsoswLS
 dEBWuj2qRgJVfDwVtgeTsnr1yqCnj0xzSQHr0oNBHUELlipz8HxV/XxItk5Q3HDfkdNUDsTN/lU
 xh5XgaMh2KPDy0lMxmg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX37XScs8ND2Y8
 bxeHLH9Y6TwiUJG37B6OMv6vUQSVlkQmIplrDhaJFOr3NNn2eQ1/9QQT+Uo+TWwaJ+Yfc4I77NK
 8oE1YvENt70g+SLvkRTU73nD6t3Vxqw=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0ee897 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=55tFDwK73Rs-p4iooc0A:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Talos platforms, the Adreno SMMU requires a bandwidth vote on
the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
are accessible. Without this vote, the SMMU may become unreachable,
leading to intermittent probe failures and runtime issues.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index 1d74e459f892..f022a44ae5c8 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -2102,6 +2102,8 @@ adreno_smmu: iommu@50a0000 {
 				      "iface";
 			power-domains = <&gpucc CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		stm@6002000 {

-- 
2.34.1

