Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216119;
	b=aeWWleMgP8vlaxYCNIflKjLlhFdl0gZaxv4soV9xLvB77gj9+LVE2aIJb+t4p9qGPfR5
	 RxUbV2y3O67MQaMFN01iiDoW3+NH98P4P12kNHXtm40sD3G5a1WyJSMxPD0naW8hPeZ09
	 CFElsJJPhaaXbgtyipX9Ta54K/hisvydgex/Jg+OQ2Fi/e+hNry/C8uBjnzWwrRz+2plL
	 rrcpLOpoC4kN4XOsPzcM8gNz662FcWtKqVAltNjs24NuRvVEM+wdlPu5A/Iz9TZtHOI0j
	 Tr83oC98j0+BPtt+jakddb6rOjPJPPnfEkSvS/TNzfXyfFE3m3ByJUp/DdUfkg//hgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216119;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uTRYqS1IIilmzohjcrbrFH9Yjm7xJANoS0z7NpJmt78=;
	b=fOh/WJ9E4jFduthEfFcIV6pmb6DObMbl1nfWQR1HeFqLZcSiA9wX4ezJ5rlawqH2SDaH
	 mvwvBMZVytR1F0vyIdAQWY3xEJBc7lKqjHzCYXO3pCr0cOmHql8qOV00h1R8U9rSUrMhB
	 f4mV16fhvYNw/trHz/XpAK/FtwxHzOGOD8ZjB/mNFI097kP6yAGjc12B7DLgjvky4NiEJ
	 auuraBnEUTl1nnu0kj4m61uhprNX/0aSD8Naqz9XGuSjCf6+EyTV0kLFZb56EtXOkUL8n
	 c1Wf4fsGaoHb8ObtPhZJcWiuSDF5UYvDYX6ZZuYaPv65KReXAza/7gcL/mgV9c/p0aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ntPBMVoG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V163Ea01;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48404606A326
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:28:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48404606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ntPBMVoG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V163Ea01
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG11to1939503
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:28:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uTRYqS1IIilmzohjcrbrFH9Yjm7xJANoS0z7NpJmt78=; b=ntPBMVoGQ6/B7fg3
	UCS5OPDxxkdQuOp55BponGZVgTuDKhw6nK0nobsasPk3r1lvvC5m7TTI/3//zVzM
	/OSOdcH2GeitWbMv1npu715qyCkUQ7iT/H0A3TN7ouLjiHidGNR7hZ3iOgZgZjIq
	EmAeKqwC6GpoBGj1MtEj/LVFGFj1RSSTOGiONRoBpPclDKImwWGiItuL4f8Jrip1
	BU8IZN/CcgdvT/rYZgsUmbHMlOGj4uY54bS/qYsgVlI0cg6C27zqdrLPsjLfF+a6
	RbPTTNPzb+FJNVxDPWubxIRRVXT7fjt67EiY6tN7mvItMcD38janoWt8eaTuyuzu
	4EIPwg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1ndkquj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:28:35 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so1822122eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 08:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798216115; x=1798820915; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uTRYqS1IIilmzohjcrbrFH9Yjm7xJANoS0z7NpJmt78=;
        b=V163Ea01GryIBd6K62c9i3pG9SHvq4ZbqMuFY9wYNVmGRpGsBhZJQuT8tLGaNlyAg9
         RaJjwGbZ03dLfvQT0SQ7f5WAtkBAvO2qZCEU1FiWFGh/Kz8zScm0lhPcB0ZRzLg/vQdR
         zjb5M4HM0MhSt7q577DDqrv37UMA9YGOQmL8MZUgAXXVSlWchkk8hqJrh/kEyhrnN9C3
         BKOCl0IMqyyh8w5jmP4ACKzf6TpXqo2QfKZvhdcwc1vubElHSxQkkn7g3RACzDyvtiPn
         UXQueuIpXPVdQQXDajLW5KFK08qXGMIJ1nWLlP4W1/DXqSP2+zMFlbMt8f/pzQJrBxVl
         0/gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216115; x=1798820915;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uTRYqS1IIilmzohjcrbrFH9Yjm7xJANoS0z7NpJmt78=;
        b=2aisK6FhZq6jc+hC5gxhO4UOBVk555zIiKftcjzXwlnfB+FQaY3GD5kZhMm5v8QYhC
         frFWXSbewG7zPK/vbVW0dbSwvps6X+en7ZZrCNLJqXW3TQr4nH02iDOTeLePwRcZ4KTv
         wWou22KkEwymPa0mdqH7OjOgtALVQodbzLa+7H62eACZLDpMvBcNsyXO8ON7U0eK8DE+
         E5ToikOGVznNRCSotrVf6tSRxoUgWc6TGvGU13eSquRyHKmXut5sbwfKYg7A43ptolhf
         1t1DKYjNjscAO/F5WKl5EPcELjXs7n0nVCPQ/qKaNbDCNvgTrInwOV666HdixStXsd+1
         nrrw==
X-Forwarded-Encrypted: i=1; AL+hErE2aRUqUBLfkRj9Rs46MFjUpJ8QX7OOBfA4kIll7CCBBkxYaY56ECaiqwju8Yo5KjSA7FX7e3n9LaoTBaY=@vger.kernel.org
X-Gm-Message-State: AB4q+uErxL3HAS4H5wB604Iw08tp4hlK57vPR9U8GsCxig+XWPU+aZVr
	ThQpAvRCp8Dibx7xdEgF8lQUz5p+cvNe6spJYs3quXFE8h3nacAgTd7RYkb93cxXsJV54UgQQQ1
	02cXPAMgoHv7jt5kjq5DQ4tDt36e6RnXs521uiai4VoyN3c3GNkdgG/OT56Rf7fp1Iuo=
X-Gm-Gg: AZFdTZf1wUffCZuY/OHJVakIihdCeea7s+eEJ29DQwgA04gN+o5iKlsIapFGPlpTdp6
	fCC99rurk99amxBa74HfrT1Wr4yF9ieS2sZFoHDLOQjH91OjGJ4tCJIa8dbhfz4/fLJSwjs8w82
	iZLSVeGZh/EjcdwHmZEcI08p3relWcM3lQvKbf0OSMbEkeUkLV9TZdcfU+dG5FOEA4PGyMG4KkK
	IoYCGabJRezIznFr0B3oGSSvvnqNmbUlvnZSZqWd2mK2D3gYm1nY5G+LVFdW+gMcZzxSMOz56k9
	CGVJcDikEWg8hM6p635aDESxN88o82O7n+xZ/w6bNy8uiPQnCvzIWok8XBGlJrGwkLAeUT7hH2z
	wR6Vj11c1oa4aXTKR1IWpVzH/w9xi+0NND8tsjRNTIQ969Al/vW4X2hWk5IDIRul3VsorvjDKbH
	gOj7yR+XwBbKyVF7Y=
X-Received: by 2002:a05:701b:4660:10b0:1c1:506b:6f60 with SMTP id a92af1059eb24-1c9b94deeccmr10247641c88.28.1798216114730;
        Fri, 25 Dec 2026 08:28:34 -0800 (PST)
X-Received: by 2002:a05:701b:4660:10b0:1c1:506b:6f60 with SMTP id a92af1059eb24-1c9b94deeccmr10247608c88.28.1798216113989;
        Fri, 25 Dec 2026 08:28:33 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm59840220c88.1.2026.12.25.08.28.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:28:33 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 21:57:41 +0530
Subject: [PATCH v2 05/11] clk: qcom: clk-alpha-pll: Add support for CRM
 based PLL ops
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
Message-Id: <20261225-cesta-sm870-dispcc-v2-5-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX1Nmtb8MiLD4k
 xBEgroBbQi3WBq5NQinPlFe5xblhJi2J/gQePio2eU5hsx93SjTRUxz4Iv4qHZ0M9qonuel+Gp/
 gJqIuz5lSeyrwVG1JX4vYpLy/d4edRU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX5vrY7zmFvdzi
 lTGba6+gmV0beBieW2+iwjfASafCoGYiDUXdmC83QnmqEIsCXHCSH7tLJ7gijek0MAiD5SITmr/
 bmDJFrpnfaKQEhc1HFKJKnRoBg+zSgrRvNFdhq5W1DKu7zn5OlMUZAE68uaJYphvok4OQuHd+Md
 1IMyyWvGXFPQ47UQ5PpCuhqjdK1bJYpoEjuIINtbHyIg3Pj12rgxyoK4oSgqfHXKk8mdJv+bhUt
 HejLumJpFPc0jTBMX+y+qkOSUfH+Z3pj8u6I1tW6yX/uJ+NEQ01Os+6pi+M8Oi8tcuUmZ9aDDk7
 AxFORVLEMug9uw5Svt+fKNpf7w2mP5UUkDm9QAOzEqberU7v6603qVyI8Reekk/ee41LtRrf5dQ
 8atADUN/dO0up/SfmVMRVPid63uQ71OKmDPI3JHa6PcOFNZ3BZqkdK+kOu1yrRU17D1sPw22Ahc
 CZvGb0+jT86PYA1vylQ==
X-Proofpoint-GUID: 8_AN--XgMnnbfE1OSpktxKHuik0qKFx4
X-Authority-Analysis: v=2.4 cv=ePqGH3p1 c=1 sm=1 tr=0 ts=6b2e99b3 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=iwuYTDIbXIfiucFFzfsA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: 8_AN--XgMnnbfE1OSpktxKHuik0qKFx4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250065

Add clock ops for PLLs that are controlled by the CESTA Resource
Manager(CRM). For these PLLs, CRM programs the hardware based on
aggregated votes, so the clock driver does not need to program the
PLL registers directly, but can still model the PLLs and expose
them as parents to RCGs in the common clock framework.

Co-developed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/clk-alpha-pll.c | 7 +++++++
 drivers/clk/qcom/clk-alpha-pll.h | 3 +++
 2 files changed, 10 insertions(+)

diff --git a/drivers/clk/qcom/clk-alpha-pll.c b/drivers/clk/qcom/clk-alpha-pll.c
index 7e8c19218a955660ee88a549d1e05a3e4f65f8af..4843855ca66d7c34b6fa3e7cba8cfc5ee3597cfb 100644
--- a/drivers/clk/qcom/clk-alpha-pll.c
+++ b/drivers/clk/qcom/clk-alpha-pll.c
@@ -2,6 +2,7 @@
 /*
  * Copyright (c) 2015, 2018, The Linux Foundation. All rights reserved.
  * Copyright (c) 2021, 2023-2024, Qualcomm Innovation Center, Inc. All rights reserved.
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
 #include <linux/kernel.h>
@@ -2610,6 +2611,12 @@ const struct clk_ops clk_alpha_pll_reset_lucid_evo_ops = {
 };
 EXPORT_SYMBOL_GPL(clk_alpha_pll_reset_lucid_evo_ops);
 
+const struct clk_ops clk_alpha_pll_crm_ops = {
+	.recalc_rate = alpha_pll_lucid_evo_recalc_rate,
+	.determine_rate = clk_alpha_pll_determine_rate,
+};
+EXPORT_SYMBOL_GPL(clk_alpha_pll_crm_ops);
+
 static int alpha_pll_pongo_elu_prepare(struct clk_hw *hw)
 {
 	struct clk_alpha_pll *pll = to_clk_alpha_pll(hw);
diff --git a/drivers/clk/qcom/clk-alpha-pll.h b/drivers/clk/qcom/clk-alpha-pll.h
index 3be0a708a3add9a31defbacd3427bb14b0f23ad9..8701e992a209e7eac3900c596b8bf1f3b7c25c3c 100644
--- a/drivers/clk/qcom/clk-alpha-pll.h
+++ b/drivers/clk/qcom/clk-alpha-pll.h
@@ -2,6 +2,7 @@
 /*
  * Copyright (c) 2015, 2018, 2021 The Linux Foundation. All rights reserved.
  * Copyright (c) 2023 Qualcomm Innovation Center, Inc. All rights reserved.
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
 
@@ -227,6 +228,8 @@ extern const struct clk_ops clk_alpha_pll_rivian_evo_ops;
 extern const struct clk_ops clk_alpha_pll_regera_ops;
 extern const struct clk_ops clk_alpha_pll_slew_ops;
 
+extern const struct clk_ops clk_alpha_pll_crm_ops;
+
 void clk_alpha_pll_configure(struct clk_alpha_pll *pll, struct regmap *regmap,
 			     const struct alpha_pll_config *config);
 void clk_huayra_2290_pll_configure(struct clk_alpha_pll *pll, struct regmap *regmap,

-- 
2.56.1

