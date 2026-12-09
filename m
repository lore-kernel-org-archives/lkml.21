Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811866;
	b=YLv7eMtvqsCjid4Vo43t6a3kjRd2Rj4Mopyw5VQHxDdcpjCe+87toguSm4l68ysigy3C
	 fDL9rW9nwfSF4lXA9kcgPUmgR+XPvnavgSUEEyg+0hjx09Uy/FIkHjdGFCqF0BtmuVfc7
	 9DSUfscPzJPOAz+DHXZaG7mPYH9S0lo0sS5M6no8PK1F9aEBmrd9zV1sWFnTkc1Pg4SyT
	 7JQQBaBfT89quTDEDmCAqTzMhdpY1d3oLidcXcT+ZXpcsONIaA9NrfSO/y0tz9I3Kp1Q6
	 mHmC+J+uo7RVGMRxIPO63SFF9U07WGXrf8QutpsQqxHld61VHePoeSTX3zQ9NDHlm1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=L4t1kL+nrzEFBU/oH696g8EC5b6boXauscpF82w/ytY=;
	b=xx2CUEpRKwJhlsB2clLzHwWivNvAzVuCZ6iGyyw91THlDWJRWGaOKPSX7iHSyMj92DPd
	 2YyoF4JbeRMjYEyK+vGNXYGD0cknhrUTXJejjZ8VYuDjLbESrxHHRXAUB2/YCNG0IiTix
	 qw2OwqvpZo7XTLePv9xDStQ/4GKJvLPBNyDqp/CJ28XD9y2ZV6ggRxmWQX4V4OtDevMEH
	 DN2mmmVT8YnTerNAzTnahz+dkRelEfJWq/MByrt99NmRo7LBjoFAFYynh6dIgPDOVPIeg
	 loM18+if9nHycr+MCro5fNMkF245m0KVMlTaEdmAIh36c4zsWMTM4S0SsuFjnc7otZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cWMAo9aB;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D7B2606A696
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:24:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D7B2606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cWMAo9aB
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1088729f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:24:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811864; x=1797416664; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L4t1kL+nrzEFBU/oH696g8EC5b6boXauscpF82w/ytY=;
        b=cWMAo9aBSpuAfpcg9n+9VzN9aCPrDtNqB/qT88UtiR3CSQISTk3sfVRX1caarJlxhm
         H95cKHjL1gZ453ll7d8ysi2TMf+ZYqihYcU+coWFYGr6OnqGgtqI4RP+Rix2dL6j/gDR
         Vvsk0Z+L7iN6rq85w6o/bs+5sSeY688IEaIRJoJkMpHmPcwXwzUWJnvo3104HhXpIyJA
         BEDk2TJ374Q79GlCxjJYEPySb5UkyY3O2ICSiZ49aAKDf80cKFlOUXmRYuKlX7cqyOdj
         2I19FaEhJhcurp3Fz+d4BKfDRrnn141nUMkNPFSKZb5S0ku5Rqv8fCzZMP4zN77/oeqS
         /DyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811864; x=1797416664;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L4t1kL+nrzEFBU/oH696g8EC5b6boXauscpF82w/ytY=;
        b=m80ZNZhgCeCWGOrhejHvIREYIQzO5QozqSor+S1+vjgJEmqDRm/QMVneHPqKtXHPCR
         bEw/Vo4xxMg9tlqXkYmV7pYeeqZz6bhmw4wSgE6IN5c3IQSA8t57h+99p+TdqS+iJqIo
         uxMHFuv6WYx159Z6evWrts8TA8bJxaI/PlNA3rQH9PVXITshKwaGYFEkENbcQVSE05O7
         TfPfb1Gakxyn/Xrtn6JleYjD7q/2lIS//K6NNNxw0w04EeLlauhFypLKiREWaR1hsaTe
         FW2f6iy9MV4lN5HZNljImCzg5ZawWWwp4wrhcUIJ36TDTM6d5E8fHdzVpJ8/HswEYZDd
         UrCQ==
X-Forwarded-Encrypted: i=1; AL+hErHw8/ufZLYgr9/2hMHOkJpyuNp4BBuz0Y9ZSbIpcJ4VSQrbKV342vDS70/SkMBxKq6lom7NyUOgwbN9L6w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbSRQ9DwX6t4cFlqtnpCcEr3cykwXCT6mpqtO5MILUzoiQZudl
	CsZflLQnqHidv4fXGF0EFjpf5v3HSCH8PxBARjSx+bcYBaWl64xxyT17
X-Gm-Gg: AZFdTZcZ4UiyDHswwuypVWogs8j+YpzY5Sl+7nzmWq6gi1n1Rij/bp8Imv5Fx5deyPP
	aB9E8vn9A+Uft8NkPS8C0Ak3+znMrEP2ZGMI2MSPxiqMPM8gOETrTVyUgyqJqBo0KfE6YDT7m+y
	/n6kIkUWZeYOuguYPLC5NqkyKLcyKtytnOmX5zZLfoSc8RuATJA4A56GDnn9O074A1UTD3sqK7g
	z4FKpg+p0IQBnYJwodT8tDnXuZdVkDe20Lq6Y9wh1mSOGEnbRu6uja/9NmYSFG88RAWIvf94+FI
	sq5MwNfXyEmtWcDGw7uuM37i12CHAVmFYOtIMTquo0s/4Ql6JrqCdEUBe+gI1rW/x+5xOQ28uWz
	qOYDk5XoxYHQMX0McZMrELW4HJJR/5GFevFufN1CXB4CQAEFTSuu6ToVZ6CIbpmkninx5h4Hcjf
	UzBTRugxyyz1DZesnAGEw7cSUpHHhfB8JBqB3DJQQ+XiQmKL0bwiOw6xLdF5gXufqMVyOYLlPDH
	PcXQqCQ+fjTRbwX8M1Drs3Z+kOMuBKv7OSSOdb0d+GpZgD3ZviGMmbblwq1CJZOZAhRkBNH8z7b
	aN4E79gjwNGQ4Ja/pJ8bHhYVuMNG3yOhxdlGYQwzcjHwEUg9HYewcJTJYszw7fnErMwmXgNZJIY
	HdU9pzFAK9BEVACPhJUu7O3zWrudA
X-Received: by 2002:a05:6000:40e1:b0:498:364d:7509 with SMTP id ffacd0b85a97d-4dd8325a840mr11503938f8f.24.1796811863889;
        Wed, 09 Dec 2026 02:24:23 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm5275704f8f.48.2026.12.09.02.24.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:24:23 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Wed, 09 Dec 2026 11:24:17 +0100
Subject: [PATCH v4 2/8] of: property: fw_devlink: Follow GPIO nexus maps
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
Message-Id: <20261209-fw-devlink-nexus-ready-v4-2-f3b591e01f1e@toradex.com>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
To: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: "Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>, 
 Frank Li <Frank.li@oss.nxp.com>, 
 Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Geert Uytterhoeven <geert@linux-m68k.org>, 
 Leonardo Costa <leonardo.costa@toradex.com>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 linux-pwm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, stable@vger.kernel.org, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.16.0

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

GPIO consumers use of_parse_phandle_with_args_map() to resolve
specifiers through gpio-map properties. fw_devlink instead parses GPIO
properties as direct phandle references, so it records the nexus node as
the supplier rather than the mapped GPIO provider.

A nexus is a translation node, not the GPIO provider, and need not be
populated as a device. The resulting fwnode link can therefore remain
unresolved and indefinitely defer the consumer while
device_links_check_suppliers() waits for the nexus.

Use the map-aware parser for all supported GPIO property spellings. This
makes fw_devlink resolve the same provider as the GPIO consumer API.
Direct GPIO references continue to work because the map-aware parser
returns the original provider when no gpio-map property is present.

Fixes: 7f00be96f125 ("of: property: Add device link support for interrupt-parent, dmas and -gpio(s)")
Reported-by: Leonardo Costa <leonardo.costa@toradex.com>
Link: https://lore.kernel.org/all/juuc4af7ndbajcl7gzf4tg5qz2q2j5tt3rvql4jbauradujrre@gc5nbdhhixaf/
Tested-by: Leonardo Costa <leonardo.costa@toradex.com>
Cc: stable@vger.kernel.org
Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Herve Codina <herve.codina@bootlin.com>
Reviewed-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
v4: Rename the helpers to DEFINE_SUFFIX_MAP_PROP() and parse_map_prop()
    (Saravana)
---
 drivers/of/property.c | 38 ++++++++++++++++++++++++++++----------
 1 file changed, 28 insertions(+), 10 deletions(-)

diff --git a/drivers/of/property.c b/drivers/of/property.c
index 51db25cbcd4e..3237361704d6 100644
--- a/drivers/of/property.c
+++ b/drivers/of/property.c
@@ -1311,6 +1311,19 @@ static struct device_node *parse_prop_cells(struct device_node *np,
 	return sup_args.np;
 }
 
+static struct device_node *parse_map_prop(struct device_node *np,
+					  const char *prop_name, int index,
+					  const char *stem_name)
+{
+	struct of_phandle_args sup_args;
+
+	if (of_parse_phandle_with_args_map(np, prop_name, stem_name, index,
+					   &sup_args))
+		return NULL;
+
+	return sup_args.np;
+}
+
 #define DEFINE_SIMPLE_PROP(fname, name, cells)				  \
 static struct device_node *parse_##fname(struct device_node *np,	  \
 					const char *prop_name, int index) \
@@ -1361,6 +1374,15 @@ static struct device_node *parse_##fname(struct device_node *np,	     \
 	return parse_suffix_prop_cells(np, prop_name, index, suffix, cells); \
 }
 
+#define DEFINE_SUFFIX_MAP_PROP(fname, suffix, stem)			     \
+static struct device_node *parse_##fname(struct device_node *np,	     \
+					const char *prop_name, int index)    \
+{									     \
+	if (!strends(prop_name, suffix))				     \
+		return NULL;						     \
+	return parse_map_prop(np, prop_name, index, stem);		     \
+}
+
 /**
  * struct supplier_bindings - Property parsing functions for suppliers
  *
@@ -1416,7 +1438,7 @@ DEFINE_SIMPLE_PROP(pses, "pses", "#pse-cells")
 DEFINE_SIMPLE_PROP(power_supplies, "power-supplies", NULL)
 DEFINE_SIMPLE_PROP(mmc_pwrseq, "mmc-pwrseq", NULL)
 DEFINE_SUFFIX_PROP(regulators, "-supply", NULL)
-DEFINE_SUFFIX_PROP(gpio, "-gpio", "#gpio-cells")
+DEFINE_SUFFIX_MAP_PROP(gpio, "-gpio", "gpio")
 
 static struct device_node *parse_pinctrl_n(struct device_node *np,
 					   const char *prop_name, int index)
@@ -1436,8 +1458,10 @@ static struct device_node *parse_gpios(struct device_node *np,
 	if (strends(prop_name, ",nr-gpios"))
 		return NULL;
 
-	return parse_suffix_prop_cells(np, prop_name, index, "-gpios",
-				       "#gpio-cells");
+	if (!strends(prop_name, "-gpios"))
+		return NULL;
+
+	return parse_map_prop(np, prop_name, index, "gpio");
 }
 
 static struct device_node *parse_iommu_maps(struct device_node *np,
@@ -1452,8 +1476,6 @@ static struct device_node *parse_iommu_maps(struct device_node *np,
 static struct device_node *parse_gpio_compat(struct device_node *np,
 					     const char *prop_name, int index)
 {
-	struct of_phandle_args sup_args;
-
 	if (strcmp(prop_name, "gpio") && strcmp(prop_name, "gpios"))
 		return NULL;
 
@@ -1464,11 +1486,7 @@ static struct device_node *parse_gpio_compat(struct device_node *np,
 	if (of_property_read_bool(np, "gpio-hog"))
 		return NULL;
 
-	if (of_parse_phandle_with_args(np, prop_name, "#gpio-cells", index,
-				       &sup_args))
-		return NULL;
-
-	return sup_args.np;
+	return parse_map_prop(np, prop_name, index, "gpio");
 }
 
 static struct device_node *parse_i2c_parent(struct device_node *np,

-- 
2.43.0

