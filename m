Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534155;
	b=D2RxTTkwAp0bep19ahoZcPUZ9Icj1/OuJAxCDaiB/sTlxcqDYEYyGv8N4EvNvnJtNGSG
	 qn/avzWerL0SMQ9aqSOzWHP98P6PcxeKSLyaYvaSB4YM7dqYKlhRXx/hLmTzsI95617Vz
	 hrqSp8CIDw32TR4opyOy/MIs1WXmF/IjafLDs9xqs8y1OpFdywtc3Of2VC0ouiPRfebLe
	 DvKaNSSQJCqK2NOfuKxpJzQlGEmJ7Q6DxSQPZfPHMYfxUyDPI6L3KPmVasLw7rwuq1m6C
	 v2qyx9oula2hGNq5CtKA7CUai9hg5ruz4sTzKMWrDCN/T7mhX4OTx2jiQU51uFZukzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=mE46eg++iQnLcHnQJonZypAHeeGuI8kZOyWItr9fyVQ=;
	b=HtaI73K0eLb3LzK3mESMpkZ+41HjlD7mOGDR8euhv84eUYpsxpPc87p3tBOtbaj40ZnN
	 5gBI0oKTJoDc8ssJreNK6PMjTIAKUYGrORJ7UBpkqDPb4QXPFzusoRi+0Y3xCY5HldNXG
	 webnF9Luugu1TF9+mB7Q0CQy8unaFYbFNsHJyPx16iw92cfMHcf2CKmnKXNW68Q/vNnDn
	 O/5QJV3GJZnOcivfmO+2u4QdEaoiGviMbMeRfWMRHkrqyamA5nABFAIJTBZcqn37jV6YJ
	 pWXo4X6L8y6TzMOVQ3u9+xmTnOpfqMlaFnLdB4s/XN0J3ZuWhtZpp9eh7ClYNNPWmJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pIF7v4HX;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B13606A339
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 05:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83B13606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pIF7v4HX
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3866414c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 21:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534155; x=1797138955; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mE46eg++iQnLcHnQJonZypAHeeGuI8kZOyWItr9fyVQ=;
        b=pIF7v4HX1hbsG+cSjrj30EZ227A8adRvCttMKCaOibQqG/OgGM2lQog2k7OiUrcxg9
         9M0/VHn1JGLQ1wBBuUZ8Jc+/5HtLqw3K7KYAvG1w1oRq41HP48AMgTZ+Uh8FzRKUKAKG
         XzhTOs6Frcpg1KS0M4JBXYsk35c2TEYDUxDxRfXY7edlKyb1OrrpMC2Z2D6vlP2sN2wq
         MYpjODn47i66+1lH8NYpuySmQdCPrz7y9uGvel+lWljHOD3TxeYBJcFvRjbsnvQkQM9+
         2goT3zseGPUKCsa56q3Flzg6zJ/Fzu3WwHU8cYagnp+hNbszMQCBsY5vziG0Xwm0ETxl
         tIsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534155; x=1797138955;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mE46eg++iQnLcHnQJonZypAHeeGuI8kZOyWItr9fyVQ=;
        b=iJw5C3FJ7qarXQsmzkLUQNObNQ1Af5jN57VEif2vp374psxomQEuiKLk+tClTED1ND
         3YU01jLghXFQ9ric13u8YE1lBt0Ef9nIkR+OIzvlnoPZrPg7CxQnh9Bpxr5qoV1aYtFj
         NoHA0INbH5wDA9ZKQFmKx8p+cNopj/f4RRBPz8ozJqWRvlq/P8v5Hl2yOFU28xXdPYRI
         YBJvlq61Fy+aJvxuNNqDQzC+U58+cBnvIRzddDbeoWXPEE+CsJlxSEFWZHiThK2r5hZa
         Qy7I1gMU0eMPr85yR/9MW9v/6Gz24lVvNoz/LZ36jhEwVUHV5bJVVAUDAc/odpuNXz5a
         b02w==
X-Forwarded-Encrypted: i=1; AL+hErEuf8hA6L8ucSA+WwQQ2AJyGkG7fr4u4bqHa6FbzSjhEQJedS41Gd1KWM698NNn+4HZYxMkLdmIwYiu7jY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+G9RANWpCy8a1kKCaP5TsqNE6jOnkbiGca1Uan8JZT4iS1orfK
	2YR08Er765nHSZzoK4Fv1aNQ5+a10LuQ8gWhszpCLboEqAs41hHmE8OC
X-Gm-Gg: AZFdTZdOx/d+CKvZnotFvHQ23U5oulgG7qgrncQW0Pq3L0IFBwZG+Bt534RBuoGgl4I
	s0/WMC+HlW5pGBlySyRPuOaBUjpK/M7iBDdFysTDKr0Goi8euC6DGasPxl/aXt6a2qiuWkaSXfy
	CglpG+UW6UYqTb9bcc096M/rRm+KSudzq2KDszmbgzwEdPeNgBVOz1E36GeuiV1zTF3TzLTfGcQ
	LfbTUXajmVTsYr8Jk0meweUb4CXXY0YR7aWeHXyzPAcHZttlpbXqM1mabec33vL5IOGScbO5kWv
	gICtsCsEsodapdr4Frv3X7ORQDvLwXsQA+MR9VFCkxcwM55llJ0qdyHnigltoxviymrIRDfhhx7
	seS67mX2Wv9gsEf+GWbkWnsnFXt+CTZazUxXBp5pzF6Bs76D5RUBQXAlGSUKsxuv8z0XWiv8Ii1
	Ie+c14Mnkyr/QWIflUioZRtXmMMxqK8IMOeSRlxQV3ZQ21+KF8iOW95oWdISMCbGI7OIF9wwFp7
	dW1sYalLXYkgGscpG5QTNxxiFnW96I/1rHTLYACebPhXJtynFdIWBuq7VFOT+RSKK9z/oB8q+6V
	1K9K4hwDNQvLoAoFbaBHvEazAl17qvX6HeS+/RY0wkrBMZ2S7wIICvMMRXjEGbFrM2GsLrOGN5g
	OruDTYfe/ArsI7Eunwi5fkKC7Vb6P
X-Received: by 2002:a05:7300:ed85:b0:386:a728:6c12 with SMTP id 5a478bee46e88-3875212ba66mr9206953eec.8.1796534154666;
        Sat, 05 Dec 2026 21:15:54 -0800 (PST)
Received: from Sobhana.localdomain ([152.59.222.253])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm42643132eec.18.2026.12.05.21.15.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:15:54 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Sun, 06 Dec 2026 05:15:14 +0000
Subject: [PATCH v18 3/8] thermal/qcom/lmh: Switch to match data for SoC
 CPU-to-node mappings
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
Message-Id: <20261206-sm7250-v18-3-954befb935bb@gmail.com>
References: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
In-Reply-To: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Petr Vorel <pvorel@suse.cz>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796534114; l=4329;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=pYgGrTQtJgfjDRctlnLDyUAM9H/s6UZqCsbmoJo8YDs=;
 b=+oqzL0TTZzK78Oc2SDHfnsq1srWXlN9cD/idDhx/GynSIgmgnw4fSqpshbF/t8T+J0+GV9Is/
 AE+TEGsbazdD/gBX+Ik43whx9h3glbPQmNsj8NDLYsQkVuBi8dkFZut
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

lmh_probe() hardcodes the mapping of logical CPU IDs to LMh hardware
cluster node IDs: CPU 0 maps to LMH_CLUSTER0_NODE_ID, and CPU 4 maps to
LMH_CLUSTER1_NODE_ID.

This assumption only holds true for 4+4 big.LITTLE architectures like
SDM845 and SM8150. On platforms with asymmetric cluster layouts, such
as the 6+2 topology on SM7250 where the big cluster starts at CPU 6,
lmh_probe() fails with -EINVAL. Consequently, the second LMh node does
not register its interrupt domain, which in turn causes dependent
drivers like qcom-cpufreq-hw to fail or indefinitely defer probing via
fw_devlink.

Address this by introducing an SoC descriptor structure (struct
lmh_soc_data) and an explicit mapping table (struct lmh_cluster_map)
associated with of_device_id match data. This encapsulates both the
algorithm enable flags and the CPU-to-node mappings per compatible
string.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Petr Vorel <pvorel@suse.cz>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 drivers/thermal/qcom/lmh.c | 63 +++++++++++++++++++++++++++++++++++-----------
 1 file changed, 48 insertions(+), 15 deletions(-)

diff --git a/drivers/thermal/qcom/lmh.c b/drivers/thermal/qcom/lmh.c
index 6bfe25021..d796fbeae 100644
--- a/drivers/thermal/qcom/lmh.c
+++ b/drivers/thermal/qcom/lmh.c
@@ -94,19 +94,53 @@ static const struct irq_domain_ops lmh_irq_ops = {
 	.xlate = irq_domain_xlate_onecell,
 };
 
+struct lmh_cluster_map {
+	int cpu_id;
+	u32 node_id;
+};
+
+struct lmh_soc_data {
+	unsigned int flags;
+	const struct lmh_cluster_map *map;
+	size_t num_nodes;
+};
+
+static const struct lmh_cluster_map cluster_cpu04_map[] = {
+	{ .cpu_id = 0, .node_id = LMH_CLUSTER0_NODE_ID },
+	{ .cpu_id = 4, .node_id = LMH_CLUSTER1_NODE_ID },
+};
+
+static const struct lmh_soc_data sdm845_data = {
+	.map = cluster_cpu04_map,
+	.num_nodes = ARRAY_SIZE(cluster_cpu04_map),
+	.flags = LMH_ENABLE_ALGOS,
+};
+
+static const struct lmh_soc_data sm8150_data = {
+	.map = cluster_cpu04_map,
+	.num_nodes = ARRAY_SIZE(cluster_cpu04_map),
+};
+
 static int lmh_probe(struct platform_device *pdev)
 {
+	const struct lmh_soc_data *soc_data;
 	struct device *dev = &pdev->dev;
 	struct device_node *np = dev->of_node;
 	struct device_node *cpu_node;
 	struct lmh_hw_data *lmh_data;
 	int temp_low, temp_high, temp_arm, cpu_id, ret;
 	unsigned int enable_alg;
+	bool found = false;
 	u32 node_id;
+	int i;
 
 	if (!qcom_scm_is_available())
 		return -EPROBE_DEFER;
 
+	soc_data = of_device_get_match_data(dev);
+	if (!soc_data)
+		return -EINVAL;
+
 	lmh_data = devm_kzalloc_obj(dev, *lmh_data);
 	if (!lmh_data)
 		return -ENOMEM;
@@ -139,24 +173,23 @@ static int lmh_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	/*
-	 * Only sdm845 has lmh hardware currently enabled from hlos. If this is needed
-	 * for other platforms, revisit this to check if the <cpu-id, node-id> should be part
-	 * of a dt match table.
-	 */
-	if (cpu_id == 0) {
-		node_id = LMH_CLUSTER0_NODE_ID;
-	} else if (cpu_id == 4) {
-		node_id = LMH_CLUSTER1_NODE_ID;
-	} else {
-		dev_err(dev, "Wrong CPU id associated with LMh node\n");
+	for (i = 0; i < soc_data->num_nodes; i++) {
+		if (cpu_id == soc_data->map[i].cpu_id) {
+			node_id = soc_data->map[i].node_id;
+			found = true;
+			break;
+		}
+	}
+
+	if (!found) {
+		dev_err(dev, "Wrong CPU id %d associated with LMh node\n", cpu_id);
 		return -EINVAL;
 	}
 
 	if (!qcom_scm_lmh_dcvsh_available())
 		return -EINVAL;
 
-	enable_alg = (uintptr_t)of_device_get_match_data(dev);
+	enable_alg = soc_data->flags;
 
 	if (enable_alg) {
 		ret = qcom_scm_lmh_dcvsh(LMH_SUB_FN_CRNT, LMH_ALGO_MODE_ENABLE, 1,
@@ -231,9 +264,9 @@ static int lmh_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id lmh_table[] = {
-	{ .compatible = "qcom,sc8180x-lmh", },
-	{ .compatible = "qcom,sdm845-lmh", .data = (void *)LMH_ENABLE_ALGOS},
-	{ .compatible = "qcom,sm8150-lmh", },
+	{ .compatible = "qcom,sc8180x-lmh", .data = &sm8150_data },
+	{ .compatible = "qcom,sdm845-lmh", .data = &sdm845_data },
+	{ .compatible = "qcom,sm8150-lmh", .data = &sm8150_data },
 	{}
 };
 MODULE_DEVICE_TABLE(of, lmh_table);

-- 
2.43.0

