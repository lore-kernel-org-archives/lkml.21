Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206169;
	b=mc7iQO1NxzPJGAF3GD8pTz+EkdeFi2RSK9a7kVhdw21aT0Sen3F3WzYxhCXCZ5igsf/E
	 aOSF2QyX2CZWSaX9uXdJzjNQ30GAgo5R/IU6ivL4sWNQ7Ji6TITOAWnYOUP7IByEFUvUZ
	 VH2KXFowsJm4aiilIUcED5WkzlF8oxjwdDJSW3PahWBeWxNoImiHfd8AJIwJu0AhBnRFC
	 05VllMaAwn8Xcas1lNHNlpPFd5zsdm7cNSO99uZ9bweOx3V7dwgnu1qd5hdQ5+wLRU9JB
	 ZfI4fGmPxivEbWqLI0Vqk7N6PULBm7zVacC1UlROoVORGYtmOoKWVjF6mcsddqLKnzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hdb7J5XpANZI3Hf577QxYOADMzrX38iyArlFvJgFF60=;
	b=CQEeBJmv4qYB8o9HfhFvmH5zFJuktptFWPkHYwX3+ib/aPl06hXbSBL3r7HV5yaVNB5G
	 UgLeQVa68Em8xrHX+r0FU/jDQV95rAc/DJYomaDbUnkoq35KMx8E+IT04MvBFklZV8b+M
	 i71qwO6VvFejuWpgHgBoz0p+pY9D1LCwnyCiy6r6eUlqh+qUFruNBYvlExH13/upmXj2N
	 bmRLN8fAUoxwzogOgwK+x+GRshxQNHdtg4F4f0weAe3Yo6+eXDLbpdJXzM+dTYiwzXlky
	 uj2peTNYAImtMiIs9yd+iHtodMyWfetPi2QKwvhpryzcy94eCcgPbDMbycNoorw1rSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zLiew/tb";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FCA2606A680
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FCA2606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zLiew/tb
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38692f62b22so2449933eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:09:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206169; x=1796810969; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hdb7J5XpANZI3Hf577QxYOADMzrX38iyArlFvJgFF60=;
        b=zLiew/tbFnwl/lhoDa+l+S+zSJ0hzt9jtUjxVM8hV+vvCHsCZeo4jYm1FM/8wytN9g
         GVsXjIiY6zoktNOid8ZIbH90DYzVQPtOfE3s4e6ZIP4fovL62Q9F726o2nhQawiWMvJN
         wZJhFLQ78hLNsglRLxl3i5NiL3QunD9wcLLKQJyrIapTyx4/fOPFN7Qf2ukb2Zatl9o0
         wxcLcDixoU6UtC420bQMqPVGXhPq7t/QT5VVccuu8PxrKgDojzzW8EIbxtqWUWKJjJIf
         JDk2c6vx0VQn8BLJFg248/U/+q4YUViP0cP95WeXl5GWAkWD4ndhy29q27nb3XMpHQSx
         bxwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206169; x=1796810969;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hdb7J5XpANZI3Hf577QxYOADMzrX38iyArlFvJgFF60=;
        b=DIxmC7GPs1F2oHzCRNYUNpfgcbcJjPNzbcWhJrMr8Hs8apKd0snXCubCIjBt38xIih
         Dhx7Sbp+RVOu25H121lzW5bustw1P1p0NKt+m1PDAVJ7rkFaBzfZ01/ppKdtO7+5lvy4
         2MjX4SK6WUZAVvZ4KGebZH1w2iixUXcbmVYPVfDBc0579oagNEJo7QWMga95Zp9r/YxT
         oxObQ5aO/IXdDRSOidsdGxH38CJZZ6FEOZzG24J/O1mkjCXEOspYQJ0AF4/tFWmKzVrm
         2UrvC+U/A+E+pFL3hcvnnG3cdr00PkW/M+OT654+89yWzo2y0M8vqIkknLYxi0FkYqTZ
         Dr2Q==
X-Forwarded-Encrypted: i=1; AL+hErHJr+QdC7srn47+8+AQgquQ82PbtWjTsAWMWojV5Ab7GQ/pIx30LglBOVbaeKeKS4OiznScBihe5snTOSE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/EphB6tDC7jjCz8hUWviY+oAcBnFo4wF9YDtPMKzl7yAUgn3Pu
	NhXMgaKTN/GXHnGtRK/mqYnhYNHpMmKJB+hCYofck3OHvcm424PR710=
X-Gm-Gg: AZFdTZe7syK3AtbIlHBoFOtFDonwYq64ZyH+t6vOMSX64NUODDUnzo8rDHruFrOpq5s
	+XcmMigSc1BKgiMtwDRarcSzILdXQNZv76iD1iGamizvH1KCKXu9EN9idTaB7H6rAZpQYFBl+sC
	R7kpU4UcDnoyz60v1T5e0AbQcmkzH1BLShXteMzjj2UQgjWFlqsVqWgkb7KMzsNfO+cgkEfkBVC
	5UBR1n9u6FkEvJYag59GHS/7kptVc7TtdRXkfOuN7+M0bGjW1juN8onHUXatgCBedPfFxFyrS29
	aBgwY6kBt+SCrq3XLwLZEED4Rjw6d4j0kBUAkrkBF7cjDX1DfN6VQqpJlMwU/vNeDu6fThx0faN
	RLkjMLwxog33Ooiw6VgCJLEMlRuHpYWXKno67YxPdMSE2ATb7eq3cXcbmMkS3d4H0yDUqY0j22u
	ojtqjMTf8ZDDqIpnXiYQyq87MwpurbctPuem0vLIahWw62/SJ03GcD1zE7MeURzMm8bl7vSKp/R
	cx57Pm735gUi69tGrB8NPCqyKfKZxRyg2EiOJb8lZ2FEVaDsf+iJh5BA5lLswrp2JadhDkAFAn2
	mei6cgvGF5I6j7Slby2rAw+XadFGFeXmgvUZOlnB95y/v8So5XmiXmSYTqCkEvW/bYg5
X-Received: by 2002:a05:7300:1899:b0:386:b6e2:9fa1 with SMTP id 5a478bee46e88-386b6e2a02fmr42510463eec.34.1796206168621;
        Wed, 02 Dec 2026 02:09:28 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:cd04:33e8:ca6f:ad5e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e99fdsm134764015eec.5.2026.12.02.02.09.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 02:09:28 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>,
	Leo Yan <leo.yan@arm.com>,
	coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/3] coresight: tnoc: Fix fwnode reference leak on probe failure
Date: Wed,  2 Dec 2026 18:09:19 +0800
Message-ID: <20261202-coresight-fwnode-v3-2-0a96d911fa55@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202-coresight-fwnode-v3-0-0a96d911fa55@gmail.com>
References: <20261202-coresight-fwnode-v3-0-0a96d911fa55@gmail.com>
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

_tnoc_probe() parses the output connections before allocating driver
data, enabling clocks, mapping registers and setting up the trace ID.
If any of these steps fails, probe returns before coresight_register()
can take ownership of the destination fwnode references.

Get the platform data after trace ID setup. On either lookup or
registration failure, return the ID if the AMBA device acquired one.
The platform-device variant does not allocate a trace ID.

Fixes: e54a52a28a36 ("coresight: add coresight Trace Network On Chip driver")
Suggested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
 drivers/hwtracing/coresight/coresight-tnoc.c | 22 +++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tnoc.c b/drivers/hwtracing/coresight/coresight-tnoc.c
index ec28b439d73d083ffa0de52ef454a9cd54b88175..2f3e2044676358925233c59ff3977fa36555c2c3 100644
--- a/drivers/hwtracing/coresight/coresight-tnoc.c
+++ b/drivers/hwtracing/coresight/coresight-tnoc.c
@@ -191,11 +191,6 @@ static int _tnoc_probe(struct device *dev, struct resource *res)
 	if (!desc.name)
 		return -ENOMEM;
 
-	pdata = coresight_get_platform_data(dev);
-	if (IS_ERR(pdata))
-		return PTR_ERR(pdata);
-	dev->platform_data = pdata;
-
 	drvdata = devm_kzalloc(dev, sizeof(*drvdata), GFP_KERNEL);
 	if (!drvdata)
 		return -ENOMEM;
@@ -217,6 +212,13 @@ static int _tnoc_probe(struct device *dev, struct resource *res)
 	if (ret)
 		return ret;
 
+	pdata = coresight_get_platform_data(dev);
+	if (IS_ERR(pdata)) {
+		ret = PTR_ERR(pdata);
+		goto err_put_id;
+	}
+	dev->platform_data = pdata;
+
 	desc.ops = &trace_noc_cs_ops;
 	desc.type = CORESIGHT_DEV_TYPE_LINK;
 	desc.subtype.link_subtype = CORESIGHT_DEV_SUBTYPE_LINK_MERG;
@@ -226,12 +228,16 @@ static int _tnoc_probe(struct device *dev, struct resource *res)
 	desc.groups = coresight_tnoc_groups;
 	drvdata->csdev = coresight_register(&desc);
 	if (IS_ERR(drvdata->csdev)) {
-		if (drvdata->atid > 0)
-			coresight_trace_id_put_system_id(drvdata->atid);
-		return PTR_ERR(drvdata->csdev);
+		ret = PTR_ERR(drvdata->csdev);
+		goto err_put_id;
 	}
 
 	return 0;
+
+err_put_id:
+	if (drvdata->atid > 0)
+		coresight_trace_id_put_system_id(drvdata->atid);
+	return ret;
 }
 
 static int trace_noc_probe(struct amba_device *adev, const struct amba_id *id)

base-commit: b7d7462c7f973b65de511db6bebb99fb29946ed8
