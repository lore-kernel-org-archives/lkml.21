Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133163;
	b=uGYvzGhyFvNHol2f42TrF43YbgzKJ5CBjmPGLakpkFiBUWUQPM00MBkIVG5BQs0ywpj8
	 utV0VRoPrQ2p/+o/qSdm0gao+fllOs68ZgTHWyQLRtS6riXHRYL+MHnkSicTqA8+2cw6h
	 IQJ9M50wf7ku/odK3cesMum7tEtB12MOeiDO9qPLVkiwGmgQevmzD1g46GKZeCBmLP017
	 Veu73KmNLk79ag/Im85oi7wMxUpHnmB31Btm4kagdzye+13r88rtI/W5mR+x3mWFlAPzI
	 dTePTtZjFn1h6Xt2TFYw4HJ8ZODfldK2N9AbbWTw05oGqT48Zwg3n+Y5ZzKd9XkMtOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=XObErFfR4vgnTB/Ly1Kan18trRNI6N8fod8ZjUSAm3Q=;
	b=0eV/tvFLpihRVtXq+9EJ/2Y1W1SVcHTfMiLnIohdJbsaqwGsSEOeFrIO3EHYIRtRVOFR
	 59rritZ2sd3zh6AL9TXr6nqqcL0rxEQTMdLHs/thA0ZJQ52SHmP66Z2ZA5XxbgBO6Lr8/
	 crhu0DjfUkFbnzR0tvBPKzM9git/vJqn9RGNYIsNuv/M3jUHLqDnkuv9wCJWV+dcF74s9
	 v3ZXZxFu3TbMxFCl7gRi6tf19E6wsRHC2rpYnyDurpZ1HGcvtSTBqyvDWp5DBOQb6U4dR
	 NfJFdlDXb1E2M0w9TONpOrKGTKer34ANJRmXpVHVu9TGVCdjh2BwKM6+XDzoAWM/Z5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDNhMBq4;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D9E606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:52:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40D9E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDNhMBq4
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33fb4680717so880841eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133161; x=1796737961; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XObErFfR4vgnTB/Ly1Kan18trRNI6N8fod8ZjUSAm3Q=;
        b=GDNhMBq4grzgWr3fTxJyIk0VWXp/4GZc7AIxMoomg7MPdHHPHWwwaAcbiASzM2mmst
         Lt8ckkvzxTWD3pmXF0xRMfu6lFNhYrIzzuCQcx+/OxyszOpoB9w7pk3s8/nYwArsgTkA
         b7NMcnHzmGqquNMyF4sMqu0C2iMVUTs8rVoPMaaIxacgwnOR6ezCPTxO+tuOAewkWEmw
         eNQ5LOc2Gu7Xrl8ztskRtKhwrnNrZLopeMHrqjIjQWlpKlFLDwS/DOL8dpvjOMiUwTHZ
         +Z9a5ZR0QvAhI7ytEXIvDnvvhs5FXUfjieK2jF18acdQHnPuoEaZgqbot65vadEUC4D+
         de/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133161; x=1796737961;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XObErFfR4vgnTB/Ly1Kan18trRNI6N8fod8ZjUSAm3Q=;
        b=zYlMoCgp1tnlLYtnDkHCgGdOhNOwe4lZQCY0O2fBQpMiQ5hlLcmKkf6TghX1Ne4mkA
         qSIHr/Rt+WFNA3lzPwT6QZggqfMrm6Cl9/DS1bZOiBLNW8vk9CP4DfgvSPbKqrDXAPxE
         9PpnQTCaMiE4sRdis1CoAZI3WfuPyA63kVUImAwKTOOQM/b4fjR2WfwgMjn3opXABmKI
         xv5JyGSIjwOIMtd08aFcCf+gugBEyQLurVB8PEdVOR3AosYiOst71j5EJfLFF7zVgtFO
         1KmWmEDcATW+qkrst4hyJmhjoUB7U6PxGLlt8AGFleADBYq/GK/BVzhqQ6xq/IXTG2Xn
         3yVQ==
X-Forwarded-Encrypted: i=1; AL+hErGciS57ads1q29jWx8SXbblZ38yja/d3yZEYlzk1PbBLm4hbuM7Y/ayLYnWO8wYTqJ3NT1eDmnvXywvinc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ASAWlMrgb3UMUbmZ6usf0lhmOenNUsRsHmWJ+mNiEP51ifBd1
	9SNNPg+Gvthn9RH7lFTw2zUbAXFMTr/ROGnZ+V0EetJmzW5ztM5yawzt
X-Gm-Gg: AZFdTZelhtAcehJyFxoVOfh9qdDaD6kemGlLQCPOPmA2FbJhdyjdlkn1xFddSVQttns
	JB8GMyLEi1M5DrxmqJ35MHiOhSCM6f25vwl6hdanJvPVy1/UwKc33848Gth80brduX8Lnc3t7JS
	Dd2CJk1Fp4gmfk/v8NHNzxtW2NATdP8hhU1pgQh5buqkPqWB4KP+rlZ4MhBUP8AFuS1jj+OP9fB
	HVstzuC4T9iD9h0lj6jKyPB3JjfaIkTwwwLcCHvxMBlztLaKpUWJtsxfTztcPrvDYcnTsWEA1Jz
	kx21oWlDCS6HKe3azjTXkPH2xRJI//6oHtHBwD7UYyvaa/bmYUuESM7Xn6I7JIdd3eDsYOmpMmQ
	UQ6vxXg3dD7L2upOSF95vXbw4VSMZ6uiJxA0yQieckre/z/kjlX0Tkqw1h3diSqe9zQr7mF582u
	OVeM/Z2GZSgU82Z0jhuW3LGJXocfUeYrRcsG4LGCJjGgJofpkIopZzbD9LFlZBLLj2yhaacB4UT
	Z5Lj/NUwLXgdqSGQK0qtQMtYNCMh9dt0rIDj9MStt9R2iuD/N+L1GBAC4AWcj4Rt6ZdfxbMYm4n
	NUVVMp5NSeOOJT2b1YKKjOKzDNUIhQebmTpIzW8hAiz/YxgPdE3/7LLYWn1ESrfbMrwDtyciaX4
	5blgGnAg0PSilsh+kHRNNYTkDXMMP
X-Received: by 2002:a05:7300:7f21:b0:386:9a67:3be with SMTP id 5a478bee46e88-3869a670d85mr33190427eec.23.1796133161299;
        Tue, 01 Dec 2026 05:52:41 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm187307359eec.3.2026.12.01.05.52.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:52:40 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 13:51:41 +0000
Subject: [PATCH v17 5/8] thermal/qcom/lmh: Add support for Qualcomm SM7250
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
Message-Id: <20261201-sm7250-v17-5-1477c54422e1@gmail.com>
References: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
In-Reply-To: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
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
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796133099; l=1969;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=zjDRfGONawL8smSExqOjqGx7Ve+lyWf8uFkSISqyuAA=;
 b=RDxZtCqDQrh3P4ku67lcYIsk8N3aZm0xj3frk7okVT6r+wrvCKKOiGQOHUSKbMA9rfGwHgxAO
 wTOJuIHKK30BrAymq6ApkXkxBxOSc08b9sSULOT5Jy7tgTeM/ZsS2qB
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Qualcomm SM7250 features an asymmetric 6+2 core topology where the
Silver cluster consists of CPU 0 to CPU 5 and the Gold/Prime cluster
starts at logical CPU 6.

Add the SoC match data defining the CPU-to-node mapping (CPU 0 to
LMH_CLUSTER0_NODE_ID, and CPU 6 to LMH_CLUSTER1_NODE_ID), and register
the "qcom,sm7250-lmh" compatible string so both LMh cluster instances
can probe and register their respective DCVSh interrupt domains.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 drivers/thermal/qcom/lmh.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/thermal/qcom/lmh.c b/drivers/thermal/qcom/lmh.c
index d796fbeae..037f7bc8f 100644
--- a/drivers/thermal/qcom/lmh.c
+++ b/drivers/thermal/qcom/lmh.c
@@ -110,12 +110,22 @@ static const struct lmh_cluster_map cluster_cpu04_map[] = {
 	{ .cpu_id = 4, .node_id = LMH_CLUSTER1_NODE_ID },
 };
 
+static const struct lmh_cluster_map cluster_cpu06_map[] = {
+	{ .cpu_id = 0, .node_id = LMH_CLUSTER0_NODE_ID },
+	{ .cpu_id = 6, .node_id = LMH_CLUSTER1_NODE_ID },
+};
+
 static const struct lmh_soc_data sdm845_data = {
 	.map = cluster_cpu04_map,
 	.num_nodes = ARRAY_SIZE(cluster_cpu04_map),
 	.flags = LMH_ENABLE_ALGOS,
 };
 
+static const struct lmh_soc_data sm7250_data = {
+	.map = cluster_cpu06_map,
+	.num_nodes = ARRAY_SIZE(cluster_cpu06_map),
+};
+
 static const struct lmh_soc_data sm8150_data = {
 	.map = cluster_cpu04_map,
 	.num_nodes = ARRAY_SIZE(cluster_cpu04_map),
@@ -266,6 +276,7 @@ static int lmh_probe(struct platform_device *pdev)
 static const struct of_device_id lmh_table[] = {
 	{ .compatible = "qcom,sc8180x-lmh", .data = &sm8150_data },
 	{ .compatible = "qcom,sdm845-lmh", .data = &sdm845_data },
+	{ .compatible = "qcom,sm7250-lmh", .data = &sm7250_data },
 	{ .compatible = "qcom,sm8150-lmh", .data = &sm8150_data },
 	{}
 };

-- 
2.43.0

