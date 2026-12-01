Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128728;
	b=sWsvdQm0hTWRwltSbFH7v2OJPJ3Ios6ghCdQuvnBayaJ+lEJ02HQS4jWrXXqsNS7xzZa
	 kLvmhW/VMjhbc2AZHZZJE+Lqyjrr55NX2TbScyeX8Ju90XpU2tEA9wOmlnAXVDRx8vdjX
	 hyV0Vc+Wz4CoV1FWbItpxfiaGXuHOC/82dNriuSQHxcHL/hpKVJc0P8cXfwcgJgKZ/2Sl
	 E9OK2t4ZQ2zzsbp7jlnJfAnbEN+CJSYBJXUsNBv6z1ANRMbfzS5QU2E7HCWhJRdNrTODm
	 pmF9pGrDBj0caM219jFbgmYx/GhgomqZteKZTf8kRzsBx9mh+fJ7hEY3utjcCTJKqbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=zYwsA6fELlUOLKSWE0Cigfr8Is+/vOEX5UpPIHSB48M=;
	b=SSur/Y01WNWabhPAoDjUtP+TswPu3XotukpAfsn1nPKIrQxVMQtYWuAQDi9Gjw+GrtBW
	 zuUp4my88CL75HpJoHX8jjON2aZ6cMrPYJcPH1WjsN+1I7LkxEZyRm/ixrUdTAzmu4ZTn
	 975i2g5n84rCZzhXdEItPf7vT8CeoUxYFMlhOMnyFRiNqzp4Gw7XEyfPSJy4AtQv7/zHe
	 LTVER3vd6PW7Z3CfCMF85WmO+EagD+HM1rKSWfZUWU0HIyxP64fIygmLHg5CBYaIcpc79
	 qbr12Q0IqbVH4DL7ImMUZk6X9MXfRVrMNNT1T0TRHLEAWsdlIc7lWGuoo0CbAQu/+lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UY6GsI3l;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D12606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57D12606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UY6GsI3l
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso11574450eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128726; x=1796733526; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zYwsA6fELlUOLKSWE0Cigfr8Is+/vOEX5UpPIHSB48M=;
        b=UY6GsI3l8/Qym+CX8QLKP4sR/SwNqCCIvvmecCDYWpOFGbsbMKGGrkaPNEZysdwPwv
         h8GEQqK0Fgk+SVrQqUsJFqDs/eNPEkmRlI7aTmozAdz30QGzNT9fVEE8GySzi6VnWCAl
         TYRANbHbP0Vl5v5XUAiTb9TM5xcBbXrS88eDnxZKgwFAT0sRtQ1pMTBK4JmmkiqlOg19
         eCHp9Na3geaxsWmrLKnHC/3bvBCrGFOLDTv7Cyy2aJ5Y3QNSHhWTnqKVNJ38pqI+xioZ
         3CH1ihD0eaWW47F86u+9WHOKWaueIQx4dzPQa2xLlGEzXUpsiZT975FpIg6wPfiRVd7B
         Kwaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128726; x=1796733526;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zYwsA6fELlUOLKSWE0Cigfr8Is+/vOEX5UpPIHSB48M=;
        b=vA2ukZ2NTGuVVW0eBgGfysrpj9Wna0KpqQd7TQmDP2ojN5ioXyyQM8Nspq7NKRk8/Y
         7XGyMwPxu3DlxmBaDuByeK32Cl5GCzPTma85OPh/AqpoDpBLprvj33/HbdFRsigtG5p7
         xUR2IXpNPXMHXg3J4WqW0EiFLflWqWyC6Yf8BoL185EWuHc5siS3Y5EaJGrVfQhy8FmZ
         OwdrkbkbagaIAXMh2dGhGD07g36K8tYKvQO/Xp5kbHCtGMmcSs9Xd8/f/6M/QT9VEuGk
         n51u4RzH8yE7fl6RbjRLZMH1kTPvag1n2KM/19cJjeWl3J++TSV32pg91XBbsinP+k30
         iwBA==
X-Forwarded-Encrypted: i=1; AL+hErFxl3POWHdVqBJPtLT0NB1Kq0EoEXMlWcybiX1u7YlQ3ddxoSfYcuj5J7bVkzpxFO5vO8Mxyz0LPg4P/4o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3ICRWGyqxtBEVkoZ1IxS3QTWWZA7e9rPyQd0IyIiPP5DiCDnO
	sdTK/01nvpZ5mCTJOpVW87CXe0nqrs46SaR56vkEjIusF4c8H7N+tPrT
X-Gm-Gg: AZFdTZdsKv1p0vsAQ+pKfzDSxlYl5Ol6wOV06BLdrnYF95EvJpYkTd5cQI7XVv8xh/F
	w5J/mBXyMBraRQdJz8Z1kQVPKsi1ACLSxl/jSoCXoDC9V50kwNHai7bK7X27XdFSV2Cnmbno3he
	G+BQyILyJnTgWjaAUBGuhCwJ+yYUKXpmL08PZL+N/IHUD5c2iHl/mTQVgVZHzlC4Ull+y3TqrEi
	EyPNvRKW+1vrsLlakQ82KBCMyFnuxO9ls9piLyWwCXT6qPSwL3kjtcTaNfJe3LPqlbgaVCChwMd
	w/KyeSfj/uS/gqOMOIFBFwDOLA6TgZ037+bsjvq92j83wi91aBaqaIcn587BrHovPyBDoKvNStQ
	g2dzI9HVzBHmp7RzCU1qyvMcBYN6oM/oavgcF4eoRo81kSlPH2sRE1L9JrbOGC1a/DQwn5Ab1eX
	pANxNkpVI6FRoF+uuRn/J+y6kssX0ljXa4Bu6gG43+/MS0OoPEK5EAdafAUDmIL2SOUCRt7ZtoD
	Lh+hKMdAl4d/hXRaaKCk8HIdGpD1iWYBuYMrvlI6f2QG55vELQvnxmQwFKzBIhnPI5FPU9yuck5
	syFNE4FjO/oiNoTxwee9PsmkBS0wAvU2EYtfSS9X6+QV2MYH1qQCcfcsQs5UdfFKERDEWhboVA2
	/BeYxAZQjtaNa84FwjZGnMzqvMtqj
X-Received: by 2002:a05:7301:6192:10b0:386:a7f2:88e2 with SMTP id 5a478bee46e88-386a7f28967mr28896245eec.23.1796128726418;
        Tue, 01 Dec 2026 04:38:46 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm91419865eec.25.2026.12.01.04.38.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:38:45 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 12:37:55 +0000
Subject: [PATCH v16 3/8] thermal/qcom/lmh: Switch to match data for SoC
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
Message-Id: <20261201-sm7250-v16-3-ff2a373e16d3@gmail.com>
References: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
In-Reply-To: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
 Robert Marko <robimarko@gmail.com>, Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796128685; l=4222;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=D9Zi/v3kI5W5G/fthcWJLknUlwztbMGcE2KwtySxJuU=;
 b=XOjlaID/Cp/WJXR2kpuHq0tuKZhbXKnt6mOR1EGf1WPtHrx6KmbQsm8QY3FNQiPqiMP0VyUMe
 11Yq4bOy7OFASYwRZ/ZeUTY9P6s6omT5PqHKC11h6AnDI3A3tUgg3LM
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
lmh_soc_data) and an explicit mapping table (struct lmh_soc_map)
associated with of_device_id match data. This encapsulates both the
algorithm enable flags and the CPU-to-node mappings per compatible
string.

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

