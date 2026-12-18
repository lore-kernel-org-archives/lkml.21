Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607262;
	b=jC7Ji12ygsklfGpH47z1GWirCXPqnA1LfaUgI2ufFHlLzeAHyu6DyYQi8Nt1ykn6VR14
	 zNPf17QXeqWeTLF+SnJIKlxZgFkwYwej6dkcscf5MMSTSDYN5mLBHndcUkrXceYEN2vVH
	 bs94vAatjHwV4jMbSEYZIMQQzxinrUB64pqfJQ4hLJqKuj8B31+5CnXU+mCe+ifW3KgDM
	 K52o8BRsRhMNQlEeY/AiYNfKp9mpIJ4dAMOxa9NJZHWTQRLrbUvaveMkWbShXnh6qP7S6
	 KdMCPHH5YTCZE2+4cbUqgbCmygVqOBVOn46e0/ncuALtyWDoSv98NZeGpccLB5ToQDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X8bwmSuk+nAEODK0KtpML16rvnocoZ0ZBjGxD8bys9E=;
	b=F+UlADmcVqoFfI/bts9SXTHwjS+DOsObz/y2Dc5ZBZ4Jf/bpqA9m2hKopErokEl8CKbf
	 jhEQsm5HXP7Ryx4TUR2qx2xr48KxNPnhnaKE8304vaMKCo1FCoIlygj+HU0VrDk8lLLu2
	 4IIlNVAKT9PGJmH5Wcaa1W7GzCZRJVZFr/I2u17byZgRCZydTwO18I6DR32GQxe4Xin3k
	 rXOojJp3OoGhufI2Dsu29kE37AzpKDxkzSKvH6IMR4Xs1j1SiXmBkZtNQZAQMiNweZ0iY
	 J+4pZxwgjh2Vcz4BAXdWnKH+UXgugcOHa9QBN5zxFtf1J8BOULeXqfRa5SuLMmgqtBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGZjXdEn;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78EC3606A693
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78EC3606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGZjXdEn
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0213202fdso10446405ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607249; x=1798212049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X8bwmSuk+nAEODK0KtpML16rvnocoZ0ZBjGxD8bys9E=;
        b=GGZjXdEnwqcUU0vOFHGXj7dR8wSEjx37/8UygoCFAAleeWdaYN69m2Wn5tQDH34KXS
         w+ypuyRswZqhBewdPgEQwg0i6XfXfpWEdzdfdf/NSppwsCxFqLHhp9o7pW92t5zq9vnC
         tMhooq/JvjzB4X6WtBAuOe8VeAyiAgPfat/l5eP3up/p/qXLLZC6hkhntuwQzajIe3Qh
         7ZxkSXeP+5d8CrujpFJYRNeVr7leWqWSWLsjPvPbl3EiyK/ustsQ52+osH9zhDBCmdhW
         z8ytZD/Leaf5Rqafoc/ZbF5gLEpHNy/sS4tqwCSugGPElAVC/Sdbjjs0K3FVXM6Q0Uzf
         W81A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607249; x=1798212049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X8bwmSuk+nAEODK0KtpML16rvnocoZ0ZBjGxD8bys9E=;
        b=ewV9DeJ8fMF1Y2JKVmWdmyXI0YwU1G//paxZGvqs59bWCq+/l3nNUuwr9KKD2KuTWh
         8wL6csuWtg3iJE7ql4lsHfZfNYYBxeFp68tObPb4OD8Js/FTkTlZi0oYwT0ZOZ1JMEeu
         SXI5btGoaio0hS+u4Hs5m8lzpKH7WVw9PCHOR3oFhxKUeJ1/FgZfYlchpAGffzqkD0Om
         st+qAf8nRrHXcmVNE2FBJMkMo9n+2DjM8EtO9EmJs6JxvD5KjgmTS0PGN9uscY/rGNKf
         vyPVAcUaePcTFhtQzTMBBOFRSiLC6ff2t/u7QevJN3niMmX2Ij1AHb24FYyTp3HoL7As
         F3Kw==
X-Forwarded-Encrypted: i=1; AL+hErFnKBYQyMM5sMcO/Dd1HXhUcxwcB3kM0zvZzYxgWZL/EqcTrtW2ntnq2+C/bY8oeImWlQHMAQ/JqgllpVU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLH3RLrBdeGYJeZipoYh2UaQKWxmGwvmFsUyYh74Jk+/P0PEVR
	1FvXZ+WXKNtvUeVTc/awdiCHh4ah8jq0siIeRLtGcp/yTk1w+Zu3G+bC
X-Gm-Gg: AZFdTZd6aG94q60FQ2bmFw0BAR92GmGeCT4yaXKBjBUH1s0xxtgs8W1AnkEoozFhTq1
	rvxbTGe0OXyTytOAwN+fwmyEPZUEicENH6dBanvV107ejomX4KBIoJgEy4/DF9d8WHwIzWLDBsA
	pXAbYxmY20TbdypLCqKkxBKrulsT/x3HfiI0vQxymuxn9p4j23+85ZufyHGzvQVOltr8LZHgvdm
	pC5vKX3aHT5DOEDVAeKdsUBS+Te6LB0GbRoU4TFqH3oyMU1alVchu81obKwYb81TXp9gXLwa0nJ
	wB2k2cgVnFLF0Z1pwiLNvMk5p/IowGmpNYWyJTy55yHgTxbq4ABK6BnsRg8SuqcDPWU4YGFnRq6
	qNHmns4hcCTmzHLJ/L/L8brXmCeilC8Cgc5x5lQ9jgvTSZpOocB15ASHJ1ReEpnhL8rSxUM6hS5
	MOGq2oX/EYrhFyR3/oBUQJAUVfV6xAoLV+49xK1EOe7XNo2N7nLOCDhDV4ZxbvAU/MrhXvwN7iA
	J5g9l0Aa273zYk209ZlVo7GtlyOd/qU3Q48YjSG7bs9PivsMWjZQCrq1KK8o7pd8aThccZ3bwOE
	ooP7r88EKFcEc4DWlVoh6AyHz7mFpv7bQx5E6Gp8CRSeKw0RhHT5Ea2n/PLdcEJufkWQ2kGitzY
	OWw0pQ1nnA9h3LG2r3fXe0iFHgA22d/6cdOOgvKA9QyPIv09C6G1OHFNkLseMLGt4IVTPaXfxG8
	E=
X-Received: by 2002:a17:903:3805:b0:2e9:6b5b:3db6 with SMTP id d9443c01a7336-2f548a2ed46mr52526315ad.30.1797607248837;
        Fri, 18 Dec 2026 07:20:48 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.20.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:20:48 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v4 2/8] dt-bindings: mfd: bq25703a: Add Southchip SC8886/SC8886S
Date: Fri, 18 Dec 2026 23:20:16 +0800
Message-ID: <20261218152022.13561-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218152022.13561-1-jerrysteve1101@gmail.com>
References: <20261218152022.13561-1-jerrysteve1101@gmail.com>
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

The SC8886 and SC8886S share the TI BQ25703A register map. Add their
southchip,sc8886 and southchip,sc8886s compatibles and document their
OTG voltage ranges, 3.00-20.80 V and 3.00-24.00 V respectively, which
are wider than the BQ25703A's, with separate const conditions so each
part constrains its own properties.

The generic maximum is raised to cover the wider SC8886S range. This
does not affect the other devices: every supported compatible defines
its own range explicitly in one of the conditions below.

Link: https://www.southchip.com/next/tool-file/0b4d6e2e-4867-4dde-bba7-4eb980a4929f?filename=SC8886S_datasheet_v1.2.0_en.pdf
Link: https://archive.org/details/sc-8886-s-datasheet-v-1.2.0-en/SC8886/
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 .../devicetree/bindings/mfd/ti,bq25703a.yaml  | 58 ++++++++++++++++++-
 1 file changed, 56 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml b/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
index 607873e270b4..fe24d72b0687 100644
--- a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
+++ b/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
@@ -13,6 +13,8 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - southchip,sc8886
+          - southchip,sc8886s
           - ti,bq25703a
           - ti,bq25792
       - items:
@@ -61,10 +63,10 @@ properties:
             maximum: 6350000
           regulator-min-microvolt:
             minimum: 2800000
-            maximum: 22000000
+            maximum: 24000000
           regulator-max-microvolt:
             minimum: 2800000
-            maximum: 22000000
+            maximum: 24000000
           enable-gpios:
             description:
               The BQ25703 may require both a register write and a GPIO
@@ -79,6 +81,58 @@ properties:
 
 allOf:
   - $ref: /schemas/power/supply/power-supply.yaml#
+  - if:
+      properties:
+        compatible:
+          const: southchip,sc8886
+    then:
+      properties:
+        input-current-limit-microamp:
+          minimum: 50000
+          maximum: 6400000
+          default: 3300000
+        regulators:
+          properties:
+            vbus:
+              properties:
+                regulator-min-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-max-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-min-microvolt:
+                  minimum: 3000000
+                  maximum: 20800000
+                regulator-max-microvolt:
+                  minimum: 3000000
+                  maximum: 20800000
+  - if:
+      properties:
+        compatible:
+          const: southchip,sc8886s
+    then:
+      properties:
+        input-current-limit-microamp:
+          minimum: 50000
+          maximum: 6400000
+          default: 3300000
+        regulators:
+          properties:
+            vbus:
+              properties:
+                regulator-min-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-max-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-min-microvolt:
+                  minimum: 3000000
+                  maximum: 24000000
+                regulator-max-microvolt:
+                  minimum: 3000000
+                  maximum: 24000000
   - if:
       properties:
         compatible:
