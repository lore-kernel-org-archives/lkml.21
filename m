Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835556;
	b=U6lPYNOk9CjDivWN06hdADvV0Ccmx2euOGj7V2eXSFaqdlrhA9Z5n64urIl5tDMNAjaR
	 KuusbnRlWeBG1Albmm8slSJzngLH/ew21eMY8vqEhnjjJadDcUvUTIEm0/d8o46iWiJ4b
	 RDbwS/BreMqAvtc7+1oMIBXtKbDYs5hrLGxS8FHLeFVIq+s0JgP+9MF5N7DHV4uacuCQ8
	 IAEmum2+F8KcgDqzbOndbh9WSzKYAlq8ApnVmL1nfHNl5T5Dy/N0gP8qKZMlNRvo2fjzU
	 lUwoV1zKY9Vr8FKCrpialrQffFddTKbIV/ZkzdnTwrTFkSCWuFl+7PERcOMQ2ckjgrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835556;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3Zgp1mDzl0ZrVJpxjCYjKy5SFhnfflHtPAUeLh6b8LU=;
	b=IYcrZc4V30TXYvR2tZYWwncSPvbl8WaWdqdYT8R57sJ6YPXjbSjumGcaM10ck5IdZI1x
	 gCFuUanYO84hiRd9DNjyCQxQjAkJXQ5tf+Bf5p8NzNTt2hTM2q1Bk+BvLSjbRikdh+2Wv
	 bNBUdP1ZUJoxhpYU7Ejvl7PBqAbeonBwS+ZInZU2NAVZW3b/yMmfzad0KxjUxyk2Tp91J
	 rGMMnbeGFpiQf7Mu0w/Mu/V7nrepabYf6Boae3C9aVGedQf5fsjkbisajEe64xNmzwpea
	 TtLsnI+OBk8LD0sq1FkFlQwKPvqf+XEoB+GfN7LfAAjNxm2tZTnF2Ns23yUPYjK3/GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lk524u29;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NzORp9rf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF9D4606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF9D4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lk524u29;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NzORp9rf
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL6eiQK3625198
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:45:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3Zgp1mDzl0ZrVJpxjCYjKy5SFhnfflHtPAUeLh6b8LU=; b=lk524u29A6g1fr6X
	1Uqg4vn9l/UCSwuovasrnpGaNMrTt9pywxvCCx8gHyKa2Av9zAHNWYe65ZTP7W51
	1cDibXbByjDbtgpPR//Azww1xfdTyrk0A5vIAJyo5i0m9rs/0nldD/V7Mdi+GtpS
	DSYF3RXXkXVa+rwu4Zn+gvBm8pOUUtZwqC00ru3Kl5/VwmW5Quezoo/vZgpZ6HH1
	GyMCRspbIgc2IztOSRCbWE7Eu8WaSkIaBLIkjqGpd68bUM+ILtpJa4z0ycp+ytrl
	t/vqZYo6WNd5CQJuzuw58GfwlrVF0oqOKXGugXMwRrzPeq7TAtHkgqaW+wy9ZFSJ
	0ZwXWw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2ag0h8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:45:54 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aa164ef9bso5923354eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797835554; x=1798440354; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Zgp1mDzl0ZrVJpxjCYjKy5SFhnfflHtPAUeLh6b8LU=;
        b=NzORp9rfM18JnGNi8CcefTe50mH/lPLg9W1Mgj4kwns0SrVqJy2N6RstMRqpmUjOaZ
         kyB5oxZo/XGAFGFUV9FRFuFApgzw3MN6wEIKIAK/6AMaV6Gu9iAKRkxe0/mzK/WWY0LF
         waYVHe55jCshgiwcJdhsu8zTGpdaYmSeP94Ey9ABW20RyPN5Qz8LEefxcLEQ/DYQZyc0
         tLFi9L8emW52sgydytZTwVmU2PDaMibWlU8jdG+7RC4F5XDrmUbAzI0rrdlffVH7atp2
         0rFjXBz8v8PrQQVvSrN5rUVssBtRHLU17/tkkA93shG4/ZXllRk1sbEQNp2HwCgkhnPq
         D1qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835554; x=1798440354;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Zgp1mDzl0ZrVJpxjCYjKy5SFhnfflHtPAUeLh6b8LU=;
        b=IOzQApMGzyHO0Sh6uX4yr8cbNX/r/rjjjp9vfVjRRziMtj4eIOxBf277rMfH5mWPOD
         Zk07yssn3KAbVm+NFlBfP+1nFOQly5lO3HTi6l6S/R4eYC+oNhKJC92CvGjLKZx0Bc7D
         jI6vD7pxZJTKQoiI188ckya0qUdJSB0iCQe25owKT+3pU22zHZVQicxGFA4X0KFJ3Em/
         b+1JvkFdwU5lKsDfarTgoQtfV1sbQqyHcdTSI4NHdvUNjsf8cJzktItnS6pGoXr7KQif
         cC1+oOdjYduSNeRjYQWgPpoPldqXf285AI8PXuvAR5DrdfcpHfAF/4og2MpWqdhaO89X
         s8ZQ==
X-Gm-Message-State: AB4q+uE+RtvxkQ5Z+3r4BFOmvWhb0bnuUvnpaI/avHPO5Axn3S+q8miS
	Fj7Q3EvxJafTvLLMOZR8E407ae/OrpBXtWKoRqrKEmCRlN0KDxXbRWuMVWCaXC9rWldcdSa4pyI
	KvFde38wm/yg40k1dvgv4/uiiLMy8LrG0bI1Bvj73aWMFKuhRi2OWS9E82Nybmw+RgEk=
X-Gm-Gg: AZFdTZfWQJDa7kX1TszJwPjxbjqJOHF8yWDQ6LRXRcOMs4K6uizomFfOGOZmhUUTwSA
	m8fJcXmcLEE4jPO7otgZj/SNaco1HDi1mapMCy7aBKFqb5Y/NhTq0o4pVbjOljcTr7Hp0BE9anM
	hsYvlTnm4WgfZnISz2GOAyMQzGOyQMmf6hrvObZKXOv2dIlVnyZVPZLK66Qbe1ZKHjRcGRc7k6G
	zOVzovwdVY+DmF6gR590Csv/Z4fLKkhancUBcOJrNocee+dxFugaP2JfH05LbQcWpVIkvqZ8xGk
	YpwZfEdRONoH+XahAJS5VfEMURoz1vtCgJzBB9WgbCGuHCn+m0wVLuHVCdSrmjrYjj539mWdD29
	F7sxC8SzqzR+DsiP/LbEQDMi48MGWiW3eVAoUg7XCu0ikkzPJT4lyewHb9+E69D1zHWOckCZJs3
	O1zE3glgFKV/i7SzQN42UU0ZLC08I8KJjSUfGbmNYXRdt2hUBqzMepmAnq1JjszkE5AOFsHEN43
	x9sWPgxjs9eXIg4PA==
X-Received: by 2002:a05:7300:7c10:b0:38a:65f0:2bc with SMTP id 5a478bee46e88-38a9cfd8fd5mr9589983eec.30.1797835553758;
        Sun, 20 Dec 2026 22:45:53 -0800 (PST)
X-Received: by 2002:a05:7300:7c10:b0:38a:65f0:2bc with SMTP id 5a478bee46e88-38a9cfd8fd5mr9589956eec.30.1797835553317;
        Sun, 20 Dec 2026 22:45:53 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm22860092eec.13.2026.12.20.22.45.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:45:53 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:15:30 +0530
Subject: [PATCH v4 2/3] clk: qcom: ipq5210: Use icc-clk for enabling NoC
 related clocks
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
Message-Id: <20261221-icc-v4-2-51f95f1f668a@oss.qualcomm.com>
References: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
In-Reply-To: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX7+3bpcuH3hqX
 Mr93AVwQNTl0hLaoiJSpKTCXDuDAAA4OES7d8uNsgdM8v2VGCkufaCQAuho5edOXhZwry/mU6gn
 Ih2LBIha/zkZgKB11Jhiw5w72lUlyAQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfXyx/Z+hLbGpC/
 JsXmnS0nJwc+AgBIeUZ4bPja00p8PsNP43B/YhyxC5CUcEaKMg8+2a4Fu0WeviCQPQqSycBB8bo
 cBEonn5wgra7EtI7Iof6BEf6axr8dbRvk8a8F6FdcCIm6dDaFKLDvZISafuBNoiRpeCDpj9wevF
 A89hoSNEWOCOUbBHQooB7Jdo8Ce1JFAgw0vH60P3m3iN4lUQG01YiEO9c8fvrcdXojXt260JN15
 mCJFSNLNIXngir6xmVX/ApAiHjnyC4mVKNKw+CsItC8uMO8wvLLs8GhHIAIy80DTjlMDE+XvG5/
 grEdq79fWeCNkQNCcDBffCRRiwYjAjjZefBKfsMJXcyQrrcGMQVq0qJBGxTkjGB1BLriAp5E4S7
 U2ns92m1b83DeKnlBV4QY/GPQ8gDeZpNjxWrb7gvLVJD48FjbeZxOX9cH2w5CojNlP0B67I/atV
 MaemzpuIPFqcynBhyKg==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b28cb22 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=2vMkRBvVivtXAe3DWLoA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: 2PIMRPZnabSpxc-4ndoeqVq1DEtFWeoM
X-Proofpoint-ORIG-GUID: 2PIMRPZnabSpxc-4ndoeqVq1DEtFWeoM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210018

Use the icc-clk framework to enable few clocks to be able to
create paths and use the peripherals connected on those NoCs.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-ipq5210.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/clk/qcom/gcc-ipq5210.c b/drivers/clk/qcom/gcc-ipq5210.c
index d15bcfff1759..a89fec2b565d 100644
--- a/drivers/clk/qcom/gcc-ipq5210.c
+++ b/drivers/clk/qcom/gcc-ipq5210.c
@@ -4,11 +4,13 @@
  */
 
 #include <linux/clk-provider.h>
+#include <linux/interconnect-provider.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/regmap.h>
 
 #include <dt-bindings/clock/qcom,ipq5210-gcc.h>
+#include <dt-bindings/interconnect/qcom,ipq5210.h>
 #include <dt-bindings/reset/qcom,ipq5210-gcc.h>
 
 #include "clk-alpha-pll.h"
@@ -2606,6 +2608,16 @@ static const struct qcom_reset_map gcc_ipq5210_resets[] = {
 	[GCC_UNIPHY2_XPCS_ARES] = { 0x17070, 2 },
 };
 
+#define IPQ_APPS_ID			5210	/* some unique value */
+
+static const struct qcom_icc_hws_data icc_ipq5210_hws[] = {
+	{ MASTER_CNOC_PCIE0, SLAVE_CNOC_PCIE0, GCC_CNOC_PCIE0_1LANE_S_CLK },
+	{ MASTER_CNOC_PCIE1, SLAVE_CNOC_PCIE1, GCC_CNOC_PCIE1_2LANE_S_CLK },
+	{ MASTER_SNOC_PCIE0, SLAVE_SNOC_PCIE0, GCC_SNOC_PCIE0_AXI_M_CLK },
+	{ MASTER_SNOC_PCIE1, SLAVE_SNOC_PCIE1, GCC_SNOC_PCIE1_AXI_M_CLK },
+	{ MASTER_USB, SLAVE_USB, GCC_CNOC_USB_CLK },
+};
+
 static const struct of_device_id gcc_ipq5210_match_table[] = {
 	{ .compatible = "qcom,ipq5210-gcc" },
 	{ }
@@ -2634,6 +2646,9 @@ static const struct qcom_cc_desc gcc_ipq5210_desc = {
 	.num_resets = ARRAY_SIZE(gcc_ipq5210_resets),
 	.clk_hws = gcc_ipq5210_hws,
 	.num_clk_hws = ARRAY_SIZE(gcc_ipq5210_hws),
+	.icc_hws = icc_ipq5210_hws,
+	.num_icc_hws = ARRAY_SIZE(icc_ipq5210_hws),
+	.icc_first_node_id = IPQ_APPS_ID,
 };
 
 static int gcc_ipq5210_probe(struct platform_device *pdev)
@@ -2646,6 +2661,7 @@ static struct platform_driver gcc_ipq5210_driver = {
 	.driver = {
 		.name   = "qcom,gcc-ipq5210",
 		.of_match_table = gcc_ipq5210_match_table,
+		.sync_state = icc_sync_state,
 	},
 };
 

-- 
2.34.1

