Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534175;
	b=tdXV5t9IaCpcUeFtdhrQsU9NF+DYmke1CfOxVT+aNITeB6lXdKBqXIKdUDAJyIFhmpnR
	 CuV7H8QsVt9g8QliR2UUnsjhqXTij1Xx6EBZK/LPqN1+qA/BgNODa0sNGptdLYFeLiIf3
	 I2K/UDw2i+tLT9Q4udoNIj8yFC+0RdNgPbT9PYh4Rev8502hZXrvHeDeitAgxunTO12rQ
	 II2zptqA1PkoZDcGs6K7nhJkRyW+s2y0WOzxdsEkjl3U4J6gr8NadyaNXMywqPZt48LBt
	 DSPpQu5PPu9rS01P+RKgt0EDX+MO4oOEM5aTrl0A0OEGdHScXVwTWRhUKJsTr3/YM/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=e/qdEX0XrS/6/RjHtmA+kgIqhRJN+pvukxpyDjbLp10=;
	b=gzX8vQGSoe8qVOZN+XB18pz+L00wCKozTbxDQ4VR169Hv/zkS7Kn+3ozzyH5mu7a3YaY
	 am8YAD+Bp2077IAk0OcwCRKjmVeNR++xT0n2HQaT6pkfAKox2GpxvwXRL64pRtvQURQTs
	 qyCMxGyefxBqYN1PCI9gH48dyyPSKzqdgMYuBXFJrel3Qk3fgen1iylPBLVVQxd26XDQE
	 o8ehSKhSnKSwMZiFXJm3e/yrMgwbM0XO1gY08qaFfOp8i4//DwWEdKU2E6+fcomti/d8I
	 qSVSp0bR/apCtdtFpQ7gwKehUMNHB9ly65KOeb0ZPxjxIWfk1ZLqI0HSQyX4oA0VSHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mn5VxedL;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDBC7606A32F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 05:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDBC7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mn5VxedL
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387609bc451so997774eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 21:16:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534174; x=1797138974; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e/qdEX0XrS/6/RjHtmA+kgIqhRJN+pvukxpyDjbLp10=;
        b=Mn5VxedLU6AJsL9jlqmyr9RuGlgYxpWiSnOKt8YX54J+XNCUB5vQn/hNiwDXsfE2ro
         NCXtX+J3OjOSoDXPX3TMQVzGu7Edk3rYZpuBJTHr3zWivDLCN5lHzqKb944qvta/MDLf
         Ykb8zdN2rprlQiWYPqGz2wkg8GVyacHyJ2WYEKQItlcdyQKNSGyFP0UBfHYRzJj/x4ci
         iyzXe2lexRFBeUnTKZTvyfcpkgGdhOcHtTgqGszUfX5MNsY7hH066A9nUj2iLvtYzVRo
         RSYLlGMj+6sESAcxhf1uVM5kfyBYSYgLgi0GWI9XxHEzOOFiBoPyOU9hmlt0YnJuOZZp
         BOvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534174; x=1797138974;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e/qdEX0XrS/6/RjHtmA+kgIqhRJN+pvukxpyDjbLp10=;
        b=b9ut8gQS14bjs8pgzZmqPe5OUvR/CNEqPWXCn2x0YJL9/cCsCjqCU9GVG0GZ07U8Mx
         k9dhAXpHfiBcMLUCKTx469K2pnha2Imhk6fAulcjpAkj45RFTovhBu3FoIoYkKYznwnG
         /UCKtM8Cj+BZrl6neszjOTEDI4JcIk7XmXvbhMgpojxc8z6ism+JJAoQPP4gzmnoOozO
         vkEa0yihdsr9fI+ZW4lLFWgB31Gq0EVazy81rW/XE6m8z4IJ4WOkVcwLo4OlNruIF5zJ
         QGEEJ4ROI6vSm7qlvas2ix8G2MXdhgNPECLX9PxFwjTmprK8k/JnPzISspQPhHN0Ih3N
         YeQg==
X-Forwarded-Encrypted: i=1; AL+hErHSQPLScxS/aEJ0us+BEKkSHoRaQhsyBPGDcAGrb1IWX1lDx//QK1tMfHjTX/xVARuRQB/nkCzvgzApXdM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSW/KkLIHTlKaq4XPPkCtYvOaR/ow2w++fM00exRRaZ3CjvCYL
	M0mA1xVZQ5kZxvJmNevS6y1OmZYbOG7AoeTbKzjjDiGXOhHC4oS0dsM0
X-Gm-Gg: AZFdTZeekgFkJhYkd2mb5YqP5NofdNh4Ps5NeHigTN91ivLirLgPFdjGPo8TN4wGq+f
	vfwz4qjIbT2OFoBKqVy6hXG8rmklToUxCOvPUMWVDwnzs9axt6/S5DUx6zcWHRmEQkIysFvDUO0
	e4vqZRYQlIsQBElKUxgVkUs89J2rno/gcMkT0SG/CU3esfwfld60kxpEADNKYcZqjF5FHg/t+PL
	Cv+I4PVQpdBlN05Yc51yOCBJ3rCVv69q821TPWnwiiv7vw2Fox78eyIX8+o2zqixpeR2W0mvXyJ
	z62w2xqpOkQia01jCiM71ZXw2DBPbMgBcqYcYwFwyWv9m97wag1N0tHjz8aNcDsRsi9BltFOkk7
	ZxHayoTQCjgSCeK3txAfR+0zljHUCpWCk5GFklGq3oddfpRctCPI769iy9YugDJkKP2130wsFVW
	2IYNpAfKLR3m0N8ia59+7OQlv5fwSWlMMjY7guiB4LNUhd7ivfvU3fXzTPn8LZcr4xWCWiEmshg
	Ze71chVe4Jpa+y8ymRWIu1yg7uY9AGenuzQsI2IfRPWixK+GyhcTZs75WN4nb6tt3a2uxltY97L
	L9rjuIi0SbH9Ee06PjItBZh6euOwsWEuAJGwwM85W5YuPm/+2TKYf3eRwoVvfBIsZMNuCRdqg7B
	njZi/tjY=
X-Received: by 2002:a05:693c:8212:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-38742d6a693mr10169685eec.15.1796534173821;
        Sat, 05 Dec 2026 21:16:13 -0800 (PST)
Received: from Sobhana.localdomain ([152.59.222.253])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm42643132eec.18.2026.12.05.21.16.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:16:13 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Sun, 06 Dec 2026 05:15:16 +0000
Subject: [PATCH v18 5/8] thermal/qcom/lmh: Add support for Qualcomm SM7250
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
Message-Id: <20261206-sm7250-v18-5-954befb935bb@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796534114; l=2011;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=Lxq3CFJseoO9ilL46Y4nPxsD/4r785eSj45LGGuWSIA=;
 b=CMEfwfHoC6es44S56rrqIbE/lAzEpU++vwM7sfvg8UOY8g2ZWVQIlBYbjzPyLxGrFEfwHoFNI
 YoGfV2RSkOxCafnJiXf5XiQ9VsAqeR9H9JQ/3nr67CYb12jg/neud9Y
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
Reviewed-by: Petr Vorel <pvorel@suse.cz>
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

