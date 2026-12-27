Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383119;
	b=HBStAQ65rT6s3q0S15zuavtiaYiTn7w5B1xJCNpa5Mzb6lDCPwd3QVMwXlLpitOJ5wmL
	 fbnVWR9+9O9kbBXW404Ba/xGCqqSu+uT4KBKRAoflyN+vfC0LiasMs6UWVyTeEGBfLPnO
	 yn4DKp4+uaEqtfvdkBxuKeaQf6LVrVgjt/2/cemoIMn/GOajaQZp8AXtfxvuoVJFesrzA
	 ZlZ0cb3RKPfYnXbcKQjhRMRkbSjWdnFySzK6oWe6rJqmUAzqPHbvNPablzrbgXsp1fjRH
	 y9PG+2uowGhbQju+N8bU3iiAxQDnp6B5nlAYDFJf/jrznDzxwiS1G+7KyceTbQjoKXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4vN8703GMSvi48Yby2tUR1e2Jxj7bCCBsArb2abJFJs=;
	b=q76Pn6olCQ34opE0ctANpL6xHDeOrA5NlxKy/U+k89B5mGcjDyMXfMZbhQ7MS30SQoxN
	 pKxOXIuVSnkGokSCVbVPTzugUQYbvE0afnGizX9hER83dpP77AWMP+A8Bye2mGcqnhW6C
	 +f36cOzwq4xPMwjlU+Z5BxK/sLhapvDXST2935bp6N21hyx0YkNw5o4OKdJqRcWPwIyd2
	 JKGsB/uqFXWiOBJyJ7hwA8H7TY4QM1oSEqDGbjlxWKO1mr+dBtKCF2FWDFWcrUcPv4Ovl
	 kIyxk3KppnlgeoL2EjOQsOMNUjNQxNKjVgT+4+HOKJUgPwJ6BzEasKZm/0TODwSiftw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0uKCAdFq;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFFE3606A322
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 14:51:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFFE3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0uKCAdFq
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-926556efd5eso51157306d6.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:51:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383118; x=1798987918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4vN8703GMSvi48Yby2tUR1e2Jxj7bCCBsArb2abJFJs=;
        b=0uKCAdFqO+q+ODZffjnlWJBVjSslvL9KgR61ccIJuDRxrSVXJ++aKqYDs9oTDgf1P8
         sPxFgAHm58hn5wuP63dqWEEZqWiAyduw2qHQdFPlOz7zWQDvMIlctHpvenC5Hd7X7FyE
         8Psywta/pEqjNvffU/BImpn5qgRBMHdjhhEVelxQ4uZoqzlnEX8xGEktlBBG0GTkjkmC
         fnj5bJ6S6gCJYm+tnq1TTYnxrf56l+OOGAJZV8k1QEfaZ85YBUo39AjKnlV0eg8KjQOw
         kEeZyEXEhlaWg7K+79lgEO3ctXZuU1yqWsDG9CFty0iZEoXoPQ7TVzyxd1rhddIVuuHu
         q3Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383118; x=1798987918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4vN8703GMSvi48Yby2tUR1e2Jxj7bCCBsArb2abJFJs=;
        b=bu2zwb0c88sQV9yxegyFovvjf62lJdjGGDQLl5G8WK/7ogt9RTJsqUpohbMClynZ9Q
         5pmrXgUv3BeEZgd3oMMyTtc/ZqmUtdb5YEoDLIF6E+0jTNntbLUMqMysQa9/kzV9Pxs5
         WeR8T1+VlSOGCg7liWCQGwfi0jkdJOZ2m/rsWi6f1kusO2QBq3uqzTgo/93bsLwQUwYz
         z0ZO35OYDjofGVApiMWzz58y63cWauf+y/fO1g7nngBlM8q3U1l+8FC6dA0wPzWJgyAS
         tQCKOlgospvi1XidEux5b9HUbLWNS7WfpsMPl8V9lvRW3G1SE9GMnQ/JDE9ggZBrnkVZ
         8eOw==
X-Forwarded-Encrypted: i=1; AL+hErFZM+xSGRsqHCpuGi6NEiIfCrT/LUWz7QkDRPiIlfKX4UGlBfWy/nfflQjeumIwMXhY0cjFMryawFFH6T4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2eiPsOrzs2u/wF4Z7H0S2Ixnazej6Uc3asBoSQ+fNVkn4UOBh
	LC6J9ULD0cka326yYYbaO5WvMC5xl+jtmS5QHzJKCFmbhzUaAASC9o6G
X-Gm-Gg: AZFdTZdjFSS2/yqjqNyW12eDANiK3IFXYt2L9/zXA80LG+MmeiJt1Xm7g+caqKC0YgR
	2kGMqUC4/IlNyQKrTFK9DvHUCQ1eSjaOymX3tiYs0llfaexY2nahbuddo4GhynORdBE6VqrHRbs
	/RVZFLCF8ZyxZ8zBE9wye0ge4SqdWLaPzRPa41z6ii02K8inywZJ4Sd++WUZNKhiCZotjXl6dfg
	5U9jxexauR7WVB3b/DOLLoaFIwEGdaPRkmWgFjEbN52T63p3oxf0pufHhHeSz54dDhEL1YRiP4f
	W7WCB41kJb1RDuE/dybFy8l7Fk14azSN+fidG7h35YeP6euv4mDTApZIansbhpdrmHbj+YnW4PV
	Vmypdx5PxHGLPGNmG7qyIx2qyohhxy4dY2EeCq98RnrXEHD1uUH4n9Q93cUqxVesNbTwcbOO/Y5
	WwIAGXhe6Y96MKW545UciWZ4AVd76lhEP4emq3N0E4Jj4EJVcGGQy7OLIgxKAMfqyDhnjk8sZg1
	4MamWNxr1H41OkvU12Om99W69ZgXoBzYj2wUAB6nFRFH1eOxdTZaGjPjyM8bGbDFqkINsg98OpD
	ofUKP32LFIvSwTZ7KS0HlIChAGW9bav/CNnrh9/HDcmHWXtVv76q+b2l3/ZMLQxF5aD/iNGoTYd
	ISsRlhZaXhz3yP1hyArBqeVewmzVWJA8RCLrXPNMaFp2j+pCXyP4=
X-Received: by 2002:ad4:5ece:0:b0:924:9c9e:24d4 with SMTP id 6a1803df08f44-9249fe2f9b4mr303840066d6.21.1798383117878;
        Sun, 27 Dec 2026 06:51:57 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247ca269d3sm199071306d6.19.2026.12.27.06.51.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:51:57 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [PATCH 1/6] of: Fix use after free in __of_update_property_sysfs()
Date: Sun, 27 Dec 2026 09:51:50 -0500
Message-ID: <20261227145155.70808-2-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261227145155.70808-1-zhangfeionline@gmail.com>
References: <20261227145155.70808-1-zhangfeionline@gmail.com>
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

__of_update_property_sysfs() removes the sysfs file of the old property
and adds one for the new property without checking that the node is
attached, unlike __of_add_property_sysfs() and
__of_remove_property_sysfs().

When the node was detached, __of_detach_node_sysfs() has removed the
files and freed their names, but the pointers to the names are still
set. Updating a property then passes a freed name to kernfs, which
prints it in a warning because the directory is gone, and the name is
freed a second time:

  BUG: KASAN: slab-use-after-free in string+0x370/0x3d0
  Read of size 1 at addr ffff0000c0d8f3e0 by task bash/361
  ...
   __warn_printk+0x244/0x338
   kernfs_remove_by_name_ns+0xd4/0xe0
   sysfs_remove_bin_file+0x54/0x88
   __of_update_property_sysfs+0x58/0xb8
   __of_update_property+0x1c8/0x308
   of_update_property+0xb4/0x128
  ...
  Freed by task 361:
  ...
   kfree+0x270/0x564
   __of_detach_node_sysfs+0xc4/0x13c
   __of_detach_node+0x164/0x214
   of_detach_node+0xa8/0x108

This was seen on v7.4 on arm64 with a test module that calls
of_detach_node() and then of_update_property() on a node. No in-tree
caller does that: the overlay and changeset code attach a node before
they change its properties.

Return early if the node is not attached, like the other two functions
do.

Fixes: 75b57ecf9d1d ("of: Make device nodes kobjects so they show up in sysfs")
Fixes: d9fc88072332 ("of: fix memory leak related to safe_name()")
Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
---
 drivers/of/kobj.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/of/kobj.c b/drivers/of/kobj.c
index 9f17305f1..0eec394e0 100644
--- a/drivers/of/kobj.c
+++ b/drivers/of/kobj.c
@@ -107,7 +107,7 @@ void __of_update_property_sysfs(struct device_node *np, struct property *newprop
 		const struct property *oldprop)
 {
 	/* At early boot, bail out and defer setup to of_init() */
-	if (!of_kset)
+	if (!of_kset || !of_node_is_attached(np))
 		return;
 
 	if (oldprop)
-- 
2.47.3

