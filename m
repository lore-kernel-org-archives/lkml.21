Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612100;
	b=h+FZfgYY1ffjD7dZc6jysy4dZj2BQvw8JZeqAec8MG+O437lR62bLPhoWwVP5XVbO+xS
	 JS/9EpGfuDGTfbbyaQMT6yrKT2QBjpg9KeVJC+cjzSvVeUdH/bhRfrwbU8AvWudAx0oVr
	 qPK5qwKnZAAxcePtyGcY32X6ap6J7GPKrhOoX0BB/aCGTiKHU7LYSd9hEwrU2MQUwfBqG
	 pDWI/lPLSjwBlsOKdbwt/o0eXbQjbCwDtI+tsSiTR90C089rzAJDxdb/roeR9Hl0L1jKk
	 vtal8zD+BTTG6PtupGKpiRTlv1pOicw4PP98Ngj9Xl++Y0SzrKL54MsvrHEMypXwhfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RDl16WB/q7RJLUztWqdBbm8xHBJcv9gW+Bt8xK+5l58=;
	b=tKUKZ7vXHIu/xf0C63L6ipZy6QsZKs7KA0lE1PqV5KiihNu0H+duD/ltLRaK6pxAKXvs
	 HppqiP6sznaPwQ9uPY8JsUcFpHsIY2KgjtTEIVHXpa9y/V6gqXceNByiiZY5jbYJg6ndZ
	 GwHB8z0gJx9Uv4dj1mwv3vbCwPbmNW1uDwzAnS+Vt+kt3G2PTrZIxbpsSZpKvOJWkGbeu
	 uFtDQCsFez0F3+xzLI7OAJMxupempoyUOYKo9Hu4eN1pdnp30vLlOEFHeyWnLn8AtdfTQ
	 WGxd0KMX1HFHQE6NnkG4EC9QdoSuwlYJx7LdXT1rHN2VB9u64Wt0bWS/zdTj4G50wrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4atkbMz;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E25A606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E25A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4atkbMz
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f47db694b9so8887665ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797612098; x=1798216898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RDl16WB/q7RJLUztWqdBbm8xHBJcv9gW+Bt8xK+5l58=;
        b=r4atkbMz6S+JXQkxxIc7uSlEo2qRYP1MAd4EDtQXjD7+O0A0dPtx4p41Ga2MmgpJio
         tGgAnOc2Qq0KtRiqvxHWB54DXAq8RCbwc/og+8nolsmeW5HvYEpKZjRAqOH83qXnk7qf
         UZuzs4vKFL/U6nlwthePNscEI+55xPGPFRMF1W2pmpvsTIdtBfO5LQvMjy8eEnVqKc6G
         xCukmCU1+5YyaSTSeX0ulmUnJz33Fh2vrjUcZh0PbgonIYK5zHe3QkyqvaS+ys9aTyhg
         vBoV1QKGr7N3R/tIM92TySn91Wpkhop+UVFkziflIXqEn3hse/qh/0bq0qRp+vEE4Z16
         jdpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612098; x=1798216898;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RDl16WB/q7RJLUztWqdBbm8xHBJcv9gW+Bt8xK+5l58=;
        b=A7qPmkih5Vsh0YuG7F6iyI7jSHJpqG6tsG/MvuZ7QuRlFY547lkum0mW17e2wUng+x
         J/FHZ2NR/PxHvrz+zY9z5ouP5MrZNHttKAgGOhsMw99g7U9x77kwsJdNMWo9LjR2Jom4
         JXDWhrpuDzPn7GwmWejhecCPNHwfzV1kyOiYyk6mohnaOfyyy8AgOQiShVOBYpNfRpTP
         Wr1+uixjKcF+kEeiJLLmEv9qwrC9/TsrSmFYwUsBINCL948LfIb9LalhLO3o2WRia0mt
         swa2I8xeZgosxnF96n1AfAkjhQja5MF2Cfb8HNm/YA+ZO1D14FnWs4OGJtSy+bT3lBod
         nBAA==
X-Forwarded-Encrypted: i=1; AL+hErFLifUQVzWLXCPOln9Jfn366DcUA406pfQRn7BnsqoH7aDZz5zmTLSvQhJFgOvrALAuOH+xPaJm2BCrcAk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlnoo8wVcL5ANaWXpTliB+1eA6wiI2hV627OHIdqxgtclzdYl9
	rgaFnAeGv+TTJzrWjtDI63OE32oFGCoKrbxzBo3GMXIPu5LH7JoFO6tP
X-Gm-Gg: AZFdTZdtQ1fYo/lSyxC5iQxppzv5NG+jriCOv3I3O/Xx2i9d3HL7DMeKI+ga0kiiHoL
	zEfVsojIzN9OaPYuQTL8i8FF6TiZkZV/MiRZTSbzUhcxqaqT7KxedUgw9YE2qnXzajxU1qWqjlV
	mrfWaIerXR6a095VbNdzJ1IJfiGsCLsL4gGbV/o9QbXAZsOZLFV1TxXUr77EZYcAu0bwX7F4jCr
	foqYs9zjUNfVXnPPn0NBLP6fHIWPZx0yCYOzxX94eI50+pGfWMFXiy9z+B2FsH8LDnyL+2jW+Kf
	VTy2qy+L7mF4OQAvnp0ASWfzJ6eAeONcEfd7CZjVcOJit4FD2OwlE2WqFCHVtWm9PQU16uO2oRz
	v5nceij/XAuVZh/w5lD9fhHWznAZS/ySIZeCf+4/K/qjeFoJv9fevTfM+XyHyr1SUTMfCjjf7K6
	ETz8s8wx6K6jvV7BGs4pijJCesRRZs3HB/2LKYcV4lc8CMXFcFKbAFx66wyv6K6vxahqNd/1wD/
	eiugxgtSM2lasDmwhvxzwCLeCMfx7khF5/0QPEiy6wZL6ablu5gtKpk+WHFpXRa1ts7CaSWtO3T
	OUFkfC7+Eo5QVDbk54FCwEGII5K1aZ+CMcHOvkJ15BahdMtlA5HJYG1o3pT+rRYQNcQXbbluV0y
	xg1MU
X-Received: by 2002:a17:902:ccc2:b0:2f0:6055:33e8 with SMTP id d9443c01a7336-2f56b6c08aamr25094485ad.64.1797612097561;
        Fri, 18 Dec 2026 08:41:37 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f525716aa9sm73442825ad.40.2026.12.18.08.41.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:41:37 -0800 (PST)
From: l1za0.sec@gmail.com
To: s.nawrocki@samsung.com,
	a.swigon@samsung.com,
	djakov@kernel.org,
	krzk@kernel.org,
	peter.griffin@linaro.org
Cc: alim.akhtar@samsung.com,
	johan+linaro@kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] interconnect: exynos: register QoS request before adding node
Date: Sat, 19 Dec 2026 00:41:28 +0800
Message-Id: <20261218164128.4065204-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Haocheng Yu <l1za0.sec@gmail.com>

icc_node_add() can invoke the provider's set callback to synchronize the
initial bandwidth. The Exynos callback updates priv->qos_req, but the
request is currently registered only after the node is added. This makes
the update fail and triggers a warning about an inactive PM QoS request
when the provider is probed.

Register the request before adding the node. If registration fails,
destroy the newly created node directly, since it has not yet been added
to the provider. Keep the existing cleanup for failures after node
registration.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 3aab264875bf ("interconnect: exynos: fix node leak in probe PM QoS error path")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/interconnect/samsung/exynos.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/interconnect/samsung/exynos.c b/drivers/interconnect/samsung/exynos.c
index 00c81b7..107f5a9 100644
--- a/drivers/interconnect/samsung/exynos.c
+++ b/drivers/interconnect/samsung/exynos.c
@@ -145,7 +145,6 @@ static int exynos_generic_icc_probe(struct platform_device *pdev)
 		priv->bus_clk_ratio = EXYNOS_ICC_DEFAULT_BUS_CLK_RATIO;
 
 	icc_node->data = priv;
-	icc_node_add(icc_node, provider);
 
 	/*
 	 * Register a PM QoS request for the parent (devfreq) device.
@@ -153,7 +152,9 @@ static int exynos_generic_icc_probe(struct platform_device *pdev)
 	ret = dev_pm_qos_add_request(bus_dev, &priv->qos_req,
 				     DEV_PM_QOS_MIN_FREQUENCY, 0);
 	if (ret < 0)
-		goto err_node_del;
+		goto err_node_destroy;
+
+	icc_node_add(icc_node, provider);
 
 	icc_parent_node = exynos_icc_get_parent(bus_dev->of_node);
 	if (IS_ERR(icc_parent_node)) {
@@ -174,9 +175,11 @@ static int exynos_generic_icc_probe(struct platform_device *pdev)
 
 err_pmqos_del:
 	dev_pm_qos_remove_request(&priv->qos_req);
-err_node_del:
 	icc_nodes_remove(provider);
+	return ret;
 
+err_node_destroy:
+	icc_node_destroy(pdev->id);
 	return ret;
 }
 
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
