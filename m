Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796705352;
	b=Gxa6I+bMBH3kgwNd6XZZFbIA1gQ5iz9Y39vmdOtwjo5ds/zAVqgJW8Gn1GVUIGJmw8KQ
	 Y3BtYn7MjPDZO1WBPGTNXJ1NVQLuMIV+4xtjaIHCOROObyFQm2BO4rTgchsSUOhUyRdrk
	 AbCU+yFtWfvcARNM6R+fwT7XQI3EKZBVzC7ShEwEyNJ+OND2+5VvdEbchyecLvrEKKmfF
	 aiRAi8r9ESq07qC64TpH3spQNeBHouPAOmVmInBbI3F2uK8BAjBMddR5HNPJk/444/2Ta
	 s3rfHL0JcmKm7BemgIW6zHgtWyu/NjdKdijEVjNy8Jpt1DZJrgaQC0QWRvJmBf45osQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705352;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=szfvk/Rb5IRTiUjCVcYNxMSMjS51cEv+arId+4wHrJg=;
	b=oStNEiMSjUVzwZxEHKvopffmN0Ml8N3nNF//W4RsOqm0gqlWxVGSs5ZHXSVdXJCfIQuK
	 Qew0mlNpgewK8lmE/7Xr3MSBOUiNgoRvJVnEJQUV5DEoxlkKXGHcmmCiF6N0e7/MauF1E
	 yktfunwhFQTFx2y4boPA9yurDOew014T+dzgZvFnFiCTC418Ue5//yI1+Zs4j8coQFnpa
	 g78bZkbtWD6T2zMjmEih2RI7m/KUBtZchwvNVzcEi/lcBqfVYqciVALjUJHZUIEUrUsL1
	 xaIG5+V80ggF0SGMziK1yg8vAwUncfvHlKTbcWGdw+ek3xNgljKO9ah0N2Y8t0awWjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nz7BVjjK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVUvCA2i;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA96D606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA96D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nz7BVjjK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVUvCA2i
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDU2a344830
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 04:49:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	szfvk/Rb5IRTiUjCVcYNxMSMjS51cEv+arId+4wHrJg=; b=nz7BVjjKSuGmc6tQ
	QJpI45BVa+1heKrNN+TaqeZFqTMXv30T9Z+HH/N9UGw6oCoLY2QGJSX3e3hMOZVr
	XNvFXFceflHCxb3mKFZV3e0S+RYax8DY85RY2fvJl4yliFDlsvQakJaaiwlRFxJT
	3CBpYbBbUXwjbsG+oBcWwuIKYlw24rZUS5HcRrmWRq8Z8xWMvTO3j32Rp2iXcAiO
	R+xA2Tvt0de3Dl6/NmFf8ePi970xLZRXptzzxPF7o8xSCyAK9IeWNiJVrz1qj6lm
	GocEwlFq3RKCiqyw8kBs5BNoRI48hsD1sW3sn1tamo4hR6EHIeXJ8eN5fcwHQyiF
	apIpbw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf440mc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 04:49:11 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so8056994eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 20:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796705350; x=1797310150; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=szfvk/Rb5IRTiUjCVcYNxMSMjS51cEv+arId+4wHrJg=;
        b=HVUvCA2igDUNZYBeDh8of+vkFXuv227KrYI5n2EqxV5JFSVBP5FQiWhrDKfWolRjbS
         dzeLpAUMhLKqZy5BoLwDUETk06zskzV3Q5z6GzxBz7cjq/2qU88jJV4gI4ycvRKNGoiy
         t0thMXvH7Vk1mOxjLXcgFp1wSaYEd1FbBr6zW9lLeUoI5NUjXCCtq/4+NN7NALJO2kyn
         agl3GAgaHQN3k3PVb7cFRtS718YUs+Mv8Q0oNNJqqOqfccrnln8Nl44EESR+PLTMHZQr
         x3sALPiLFiCuIltZC+pLQcg/cUTd3haHa5qa6DXTjiZkl9EdrcGk3tszrvrmPa5MDZt7
         aqDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796705350; x=1797310150;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=szfvk/Rb5IRTiUjCVcYNxMSMjS51cEv+arId+4wHrJg=;
        b=kpXT/oask5CmgANkai73f5SK0rZtLoulEpzCVwZoM2tlH+PNQeSAcIbEn/Q5tl7p5w
         A37ldT59osfy4765AmVBltcPE2/BDAuKI6fVMUv4nu/W4HjuYeO9xks+h24gS6DZbbYV
         NWdV0EdGM0m7h6USpaaiCBM/Gp9AgW1vyW8GAyO1G7tYl4fbPDXM+CoGUBBbRTX008SZ
         tv5ywwRxmm9C50DxUeofys7dq/MaTSkhVWHWO/KPmpVbDYe6co/7zsL119K+ISeKZQ7i
         hgp2v3dllXj6nV9B+MV9G9UQERX7AKLTznnvu0GxU0DbO/P6dUdVQV5wVtpC+4fEJnYC
         g/EA==
X-Forwarded-Encrypted: i=1; AL+hErF43OY+8r3qylMs42gJqEOtJOkdeB3OicTDZgqcJ9AYj6fUg8UQj8f5TiLsgZbpaFikzsvTaZ5VpJFV0vg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZDGbAxnBrGn7tu4DL2NIyWBUzXu8bVOYz/PV8K2Pqn+VwZDz7
	3CucPnR9sVE8PSrPANWedzLJhuloXA4QFbZZNi+PGYY0t7WyvJb3hbbDeM30jKa2JbEc78566aB
	q4jFooEExglKJy1ThRMrI7/PpvFI/5ZO8Rwk2n+jF7ij1RVstz7ZOJRiL4g5J2wIMkmA=
X-Gm-Gg: AZFdTZe4qMsm1Onhjone+KhSZ5UgTv4yfThAJCIgxHU6VhEXrxHobiwc5um7/mnId5R
	MMQ/6/FfURc/msQugfNBoByfvAnOyQ580ZDlnCTIWx9tasTe4tOCpelzHyjB9xrc5MOh2YEmvlG
	dklyFVghGG4Yzmfas56HjxVrbCQABn+9HLsSxmrSAlmPpnnD+t9e6bhvil8vLEyBuYAX/RHfpOC
	9Ylriv9pCGxtobyZz2E8htzZfqMbh5i6inA/4OjTICAevhSyBHleNvLsLTKMOfH9MdRPJ8Df4qj
	9pm5Et+jBFet7y8zUfbOxpEgth9auuW17iED6XcZwYES2iSnHmjBrwnpXt1/h+aDGNtFTOXdnOD
	v/8NNH/1zTv87kH3tZHrp/+E0i7LyijivZkEQacXhNxlJHVrUyGZfHB9FDMBEbatSGzTBhrm3pq
	3o8XL3IOKDqJir6O9oRiFbW6ACf8gx/CZgwXX2e4M/JElZmOKJIkerElM99U5ZZzl3bhJ+vFjKk
	LAoeNY1UGOo
X-Received: by 2002:a05:693c:42d9:b0:386:b08e:4b7b with SMTP id 5a478bee46e88-387521cb325mr12648001eec.29.1796705350434;
        Mon, 07 Dec 2026 20:49:10 -0800 (PST)
X-Received: by 2002:a05:693c:42d9:b0:386:b08e:4b7b with SMTP id 5a478bee46e88-387521cb325mr12647977eec.29.1796705349948;
        Mon, 07 Dec 2026 20:49:09 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm49525446eec.8.2026.12.07.20.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:49:09 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 10:18:43 +0530
Subject: [PATCH v2 2/2] clk: qcom: apss-ipq5424: fix 'ipa' typos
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
Message-Id: <20261208-ipq_clk_changes-v2-2-0af7caf96086@oss.qualcomm.com>
References: <20261208-ipq_clk_changes-v2-0-0af7caf96086@oss.qualcomm.com>
In-Reply-To: <20261208-ipq_clk_changes-v2-0-0af7caf96086@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Varadarajan Narayanan <quic_varada@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Gokul Sriram Palanisamy <quic_gokulsri@quicinc.com>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Kathiravan T <quic_kathirav@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: ob3qc9_JNPcGlWxQB8pfb75JI5OPCdS0
X-Proofpoint-GUID: ob3qc9_JNPcGlWxQB8pfb75JI5OPCdS0
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b178c47 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=G9kK3WARaQJXF0m7GhYA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxOCBTYWx0ZWRfX/qL2U1rIMJrI
 C01Jmu+H+ojt9WM8QDIeteMjSplTsVYRo2oMQwPvCzJvP3Vdv223NiB1De/MZDZAJNgjRQR+ktq
 GYsEttFFrljdQbZh5Uy7FERY68cG0pI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxOCBTYWx0ZWRfX1AoQAlaTUpBW
 b8vpC7VoNk8/btPqXx6BsD4pQ7AS/WtISfjm3LyHsosMJqyh9JlDFqh2YcoITxeZYELobEfkvEi
 P08IVTvNK+Of6oyRDfdPMDmjb9e+F68WbekA5R5PCA0P91JBoqNw44naVTEU5T0XsmcuEW4s9jb
 PzmmGk89rCumgoJmHaWBsQioeKcoTre4WQxSozQMcGGh15EZW8CciiEmRmJ4Ykv6TR0dyqCDESS
 nKvwpmszo5AxUHbx755AWTtW9rFwQSrKT17JvNIcTY0nEFsv40Ltd0wX8Z3qQAQffVeCnvN+ahM
 oboKSKRT2H0+jAbKgI1P5AMV2JpaA41LrcnZ2O5GbcxRwRbzseBlleVLoTx+Kaqc6AwtOjJvhKj
 qtDW+3u6UPGjoCrPAIrpIrIMuhBNHuWTePtVFqTADhtM+O9tkRWXawwEsddNo4Knwdj7awbj2zC
 84N6zPHm7UJeYARcaiQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080018

Replace incorrect occurrences of "ipa" with "ipq".

Compile-tested only.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
 drivers/clk/qcom/apss-ipq5424.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/clk/qcom/apss-ipq5424.c b/drivers/clk/qcom/apss-ipq5424.c
index efc9e08614b3..403ecd91981f 100644
--- a/drivers/clk/qcom/apss-ipq5424.c
+++ b/drivers/clk/qcom/apss-ipq5424.c
@@ -205,14 +205,14 @@ static struct clk_regmap *apss_ipq5424_clks[] = {
 	[L3_CORE_CLK] = &l3_core_clk.clkr,
 };
 
-static struct clk_alpha_pll *ipa5424_apss_plls[] = {
+static struct clk_alpha_pll *ipq5424_apss_plls[] = {
 	&ipq5424_l3_pll,
 	&ipq5424_apss_pll,
 };
 
-static const struct qcom_cc_driver_data ipa5424_apss_driver_data = {
-	.alpha_plls = ipa5424_apss_plls,
-	.num_alpha_plls = ARRAY_SIZE(ipa5424_apss_plls),
+static const struct qcom_cc_driver_data ipq5424_apss_driver_data = {
+	.alpha_plls = ipq5424_apss_plls,
+	.num_alpha_plls = ARRAY_SIZE(ipq5424_apss_plls),
 };
 
 #define IPQ_APPS_PLL_ID			(5424 * 3)	/* some unique value */
@@ -228,7 +228,7 @@ static const struct qcom_cc_desc apss_ipq5424_desc = {
 	.icc_hws = icc_ipq5424_cpu_l3,
 	.num_icc_hws = ARRAY_SIZE(icc_ipq5424_cpu_l3),
 	.icc_first_node_id = IPQ_APPS_PLL_ID,
-	.driver_data = &ipa5424_apss_driver_data,
+	.driver_data = &ipq5424_apss_driver_data,
 };
 
 static int apss_ipq5424_probe(struct platform_device *pdev)

-- 
2.34.1

