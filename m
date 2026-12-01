Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139235;
	b=P7B30B4OOPdzAoEyb1rkG+RdjECDzMYXyoe223f2LlzTAtvUl/9z2EGTez66Qen85kzp
	 HCZXo/gKAvpj6a/PWa4l+U37qn1iLPfhQuNdb9VB7Ckjm+prHsCArz/L2XiAOdihElAna
	 Yd6Kdm01aEvqx4Ta+hWuUJJLDRXsCQ4I1xLW+ws+DnIY+G9Fi9BqC9Cyr87tK4eO4IrbT
	 JW/Z3sRuPUjpKsyxEnqCR3QLoq5F1gnM+Z9F+5p1e7gzPjFWakS4JtzB30u47SqzawJsM
	 BmMmmWAaMTCEtEYn9cf/SGekM6N/H4hIg0IQ7vOZYbiicX/biKE8XzlxnPmdQbucu3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139235;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nFJJzUEQSxNWtafGtn/cDnNTY3KaCOUmSSXZ24XOS5M=;
	b=wJkclc6qSmTbENi+EjNFyijxQIoV9r5X7svXzsO5xcQBXYYHqqBov1rz+OwhmP75OE/F
	 a0IvfkuvnrP57M08DknA97WAs2aFibC/ostM8KHuMe9Tc7UZp2EO1uILWpywRvrjeVoA8
	 EE+kDHDh3I1hs2KGOJ+zy4Pt5WL8C2/lhMh5jMihpQ8aQ/PQmBd751HSYfjMXxL9dl4xJ
	 FKNIOHdWy+TKX4E+QP8yAFn1HVPqm/5xGjtlj/f2Xguo41gOXDeGBOtrE0pfkZXoyESDq
	 oQOQNBjt2rmQagMU/yezon2+wk0WxdO/PlkGzP8sJ+4wROhQuUmu9u97gDcTEiKWGTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UUIOb9PE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GFBxsF+i;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FBCF606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FBCF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UUIOb9PE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GFBxsF+i
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F78L72749451
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 15:33:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nFJJzUEQSxNWtafGtn/cDnNTY3KaCOUmSSXZ24XOS5M=; b=UUIOb9PEjBFR0Htt
	0QJ3a1Sz3lYw7rOaMO56KpIu+BzknDL+bG5nTDQsAyngmCTjM2wHnt22F7OzmPA/
	KKgcTQehBokZgwipVJCY9T9QMOZ2RKdQkR0cyPYN8qW0XkYAZ6Hhvfz1/xkjDOMb
	ibWNSyVw53jjiNHojYIy49u6WB0d28u9zj/Q9imE42wDc0S13c9Eccv81Wmiwn6/
	O9iYXtRLkGBWCXDgLbYG2Lwo78gpOh+ZvR90hdJlAVo9jLrpHMY/UEvJhZ0ssWlz
	H2SBY2KXyOh/YWa+9ban0HGbs2gHySlOLyIgo4PmigfP/myhgYITQ0xJAsTZvLah
	6V7J7g==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke33evw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:33:54 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-139b62317d0so16191007c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139233; x=1796744033; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nFJJzUEQSxNWtafGtn/cDnNTY3KaCOUmSSXZ24XOS5M=;
        b=GFBxsF+i8iUSEhVQF3qSwn4mn09dE0NGFQ/ZUh7jC3oUhss7bEQcm/1wSwZhPGUBoE
         Z5cUnOl6qGELDwuuVDB7Hv1D3dnEr9RtjiyLAO42xbXYM0QuCcnVrlHgx5QKkbxljNOI
         95Dxh0CPKkAGOvvpFw1phYtb/6d2MYgu8VAM4mupH3NbuySunw67g4cck/tQq+tOf3TE
         P6frvaRjpcBbxdR1ZPGjDH3fxHAteN9jBoC1kfvsu+EWXcPiiiy91XhWAugbD7CZUnbD
         UvzzSXFFEw+KdsVEVUer7MIFKpqwWZVeYEtgn9NC4cRBe5ZJdLEy0ERRvPiy3jpfHn0/
         rguw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139233; x=1796744033;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nFJJzUEQSxNWtafGtn/cDnNTY3KaCOUmSSXZ24XOS5M=;
        b=pu7dIMBdUv7JIfqk+yLU9L17WtE1T8Txzp1eA3vdoGwlX+eMLcq4scH4oPCu/nMSbv
         LpTeHvQqKdovxCaHbaH35un1nd0uTbYCyLeldsiHP6xb2OkrFuCS2rnrv3iEcmYjJFKS
         sZXPRZwK51Bt+1v/R0/8aNcI0DQXbeeSR+v0npqh2CKTOOl3sdy9RoQXZhA7uBUbtPdb
         M0LVBtxVgmvhGwGLp25BNpAddoBuTkt0IX+5J5juBQt8NbhKe8ABYeb51M6tWqLUmxL0
         EjUlscLypj4sWSjBAyPCXwCJD2UodKvHO7B2ycBB7dilQmLFvPlK+tpBDrBbtq5ODdTB
         EBdg==
X-Forwarded-Encrypted: i=1; AL+hErF6BuPvrOViSXDhqKAtyXF16xuymKeecdsTZ7RqiJoLvWiT5R/AM1EEJZWWkEcF1pwQbw9Ul4MfqKdFhLA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LLQE0w8Lv+gs36phKTGBuM5693+JNhxSe4kRvYzIu7CLgX+YX
	bgfsvyFQp1XMvCT/sMbSLwQWZ5hX7E6scakZCxzZpimphZu7CnvhOKIw/TsbbUQopwa6dSVNcFG
	htYl5qkcnddJkrDpe8CJ9z6Js7mAbet4c4ygy5GzZ+QCv5UcCOT2cg3ZVFTJZQjK0PJQ=
X-Gm-Gg: AZFdTZcoFPJ6iY8x6PwtuyI09zuylv4vgXkeX1M5S7fYf4cQuwUBccQ4FU3FfPZ73Nb
	hKZArijd1OIG5TbfljVGgnnYfzo8OT02NI/sHhUbiDQpxW0ldE3fjHiu1vPPJbjl78RUg6XHA4I
	U/2pgK6H9r3drKP82bnBCG1h4NqAGyNdDPAj9Yo1EwrCtGPMnir43Gn8IdYcaNIvddO5E06LbGU
	cpX2Z+3xzZtuog7nal6NQNi9j8y/cuvbdT7kBzVu1HAuMEwTJ7u8kkcmbZvO2ctVi6w4GuscYdv
	qpHnIntkJJtp/+Io5K1d0IvxLeM+HPWjQRhVorPJeoXgDOSMVbUkEUzpTXGOxtKMI9lkKYF5PGS
	ry9bG7ug4Hrly7cxN4iMKW1hChwWRKm2ax3HPD8YNa2cMiee/+qz1ipb/sIjQhnB2V8GuZSkkZE
	DIunkn
X-Received: by 2002:a05:7300:c695:b0:37f:73f9:aee7 with SMTP id 5a478bee46e88-3856c9a6408mr39102551eec.5.1796139233214;
        Tue, 01 Dec 2026 07:33:53 -0800 (PST)
X-Received: by 2002:a05:7300:c695:b0:37f:73f9:aee7 with SMTP id 5a478bee46e88-3856c9a6408mr39102519eec.5.1796139232574;
        Tue, 01 Dec 2026 07:33:52 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:52 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:47 +0530
Subject: [PATCH v5 17/21] arm64: dts: qcom: glymur: Add HSC_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-17-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1168;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=MH67vGYtZeDG4vbmozWQuzLgZKpDjlsggFoLfYwvIrM=;
 b=4khh46gv4+cAPCguP5E1f6V8IhBIenffTHQzt4XBFCPKnsfkPPt84G4LQ5Vp0Wa6mY/hPpwjM
 AX2Z0zTDPYhAVIt+BksK4zsHt3bvj3bl0Mf6OUVOiyD8L5n5bdZp1I/
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: n1QCkiiRQ8XgD-HpViN4PrQAaz22zD_w
X-Proofpoint-GUID: n1QCkiiRQ8XgD-HpViN4PrQAaz22zD_w
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX5OLNkb7AmrxZ
 X7R275eR/epUjTAM3pFpSEIiAhF2y3qxfO0ztRbi6UwvBXYgpU9nZSacL+6UkhZuPDRPkJY2yT1
 X6vsg5sNktnZGMrbDhxihRIRZAy+fQiKPm7my/O5LGkLgB76Q8wubfiGn5zG71GuTg6fS5kA3Ar
 +aad89AS6lXh11LzoufT93qP2HX7HpaqF3O4QJo3Y53/5h8/kRzf33gZgS+YgoZ6yEsnFSM1eLm
 LpcRL7cRnZv/go6MmBaMXYRBYvBwKrhGkjeTIyZJu2LJYtNhJAiN58OauMGUBSHb25OXHxXMrFV
 NleRW6EsWFiObUr+IwJ7yHZdMoTNFZk6hRG7Mpks4qQ/OGlqCpe+c8PxExJSKwEUL9NXD9UYXYl
 WLjGqn/aiIOTBCXnQGcuQvBjBZWbGlpM6Q6leUeMTl1LBy/YIs/2swJm7Up/gxML54vJvzj2jEh
 C6LKx8mWRF/MC+EyrPQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXyi0mxzshevFp
 35cR2IjtY5M/5u+8Ecq2THctLuRM/aVQQBaGncX6PDyMYP8CU7QMWTXCIrFOtq86lW3Nzzs6ckm
 1L3jjAFbCk6+ynbVRKuPHdrWXV8yMIM=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0ee8e2 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=a6KFA2mGowSrcUvabvcA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Glymur the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on HSC_NOC. Without an explicit
interconnect bandwidth vote, the HSC_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 165dfa11f17f..eef46433f674 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -4497,6 +4497,8 @@ adreno_smmu: iommu@3da0000 {
 			clock-names = "hlos";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&hsc_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		ipcc: mailbox@3e04000 {

-- 
2.34.1

