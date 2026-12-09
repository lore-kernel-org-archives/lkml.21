Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843941;
	b=ti1N4cz2KmE+7hEAUXsA6S1W6H6y2PEovPTygtR2BTh40PCCU5Jm76iRDXGQE2jLADJT
	 0mu+jv2AFwnCbDwhyRlAxkxxqexTHJtZmdv4xYWS6gdVv4YQpiL5taNhT1WBgpwQifg00
	 n6tXCcRbJvGg1BJLZnYL+qN659NDqSB1XmJ0jMal1mxYvwMTooEfktwCB3a2ba+AuCkvj
	 b7wjaTLPfqWtSPD3ihmLY06Y+gQVGEigAIgmC0rIk5D4RzSJ9eDW3/1aUCGaUkU4uY98A
	 RSjnU2FGVp+LraG1ZNCDuekdqzzEbR55dq790R/jDnruEi2GQAbzV4t0Na7Sf/vpzHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=fPdXSsZPu2GJyKGW5Oulsi1SFPtWXt7r0XX9ZALhdss=;
	b=o9q4DohZQw88NaLAjLhY10J4SVBo3dNz/dJ9+RZga0X5btPuuhSN4m6XLPfweLpylXQg
	 6Bcs49ixmPl5qJg9NyMGWBnckjVbQm+smBMM3R3CdeQli3WZy10iSu/rqHuaAvwuqZ5Kx
	 6agfbclswmRZGA85J3MrLwquXsgZnvfeCEGribt1sWMqjtTdHj3rvj/ggTDwdq6U1YVMn
	 F0zBOIcJ3oQY3cnEX0RBGwd73JirfgwEbPFBx9gisk7IMMCAzky5Esa7OWtRE50aHTcS7
	 bB6gr5n/bARb+RW0pCDZ91r5XOyThGIqpXfB7EqMD1AC6moPLwAHuiADMk1KjDrdlDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="HA/NrYcD";
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F5C606A697
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F5C606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HA/NrYcD
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c37939f91fso176924e87.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843939; x=1797448739; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fPdXSsZPu2GJyKGW5Oulsi1SFPtWXt7r0XX9ZALhdss=;
        b=HA/NrYcDHH2JpMF7rF5UeMj4VxIwU9bJWNvnRB6F4Fqq1TQvXblsGv4cUgYMOjpEuS
         zfL95YwtPl1SZ6XG/WrApBqaDf13pUecDGDLzFO0WwqP8kKxm3xIx4vJJUTBM2zvdb9O
         87D/3lTIpSRgsuKYA/meBN+ttA+aakGlTtRkZioDTdch+6IYKfCTqCYRhQAvPY8vbTVg
         D9Rh50JYs22ukPoqNx2WhMgPlDfb9AWCV2lKODCrvk3dJYxA0IaXzdnC33cfO40MKPrI
         FoPTGbnIVALFCkupE8aHoXYeGxMTBpcpYd7ZjzBLaIv6aiXzM3TLIcEaIm7gnUhuwPWi
         aodw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843939; x=1797448739;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fPdXSsZPu2GJyKGW5Oulsi1SFPtWXt7r0XX9ZALhdss=;
        b=Jx3JYJy3rEMtbnHaaLb/Evn//JjZgfYIa6nu4Wzn6G4rBhFQOdrCarnEmCbLchN57h
         XOsPnNqODDZZRtTvXEs0oIk6nkv11AeK1cZ0rU/SRe49ADH0DvVYo/5VmRTovkO+Xbw9
         hjFJTo3JIf4nd/c+40T+D3B58Dwe5KS+M2H3xCOuo89ZRKFOqfi/EmXbMj1n6ebBtLRX
         o/aAZAxFSvziuJaiztxQRWSrFhfBxqaAJ6dGFHmIRcDCAfZ3VPx2CWyXZd7xtVpg5Tz/
         2SLfIX4pYswwaBLeVmcMZs4Cm3jtISKWwN9CbK6z07nAU/i4U6bqeIv9fIU2Bypb2wsS
         TkDA==
X-Forwarded-Encrypted: i=1; AL+hErEiWflFFyYISEcYobXLWN3hOefodRnjENxwENV5nRxEhMk0a27gxH5BEzC4oNkWt38yZaNbFYAtRFw5NT8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfXbLlHGDfqvoUnkbj66uw+Oyuhj8/ezVm82TZDOTFh4AU0Z/w
	BIHOvA4XDeWsnRpoNAPd21YCZvdAtQnmt2evBJODXXaaviWQPV7aCE/u
X-Gm-Gg: AZFdTZcQNCc7yD8JMRgHYs4VfZHOwXUOFnwonYs0I9/XBtCDtmW0Xb2m4ACFPZY+esz
	oo4MAh+d+R3f3GVhOpVbunI/9Qkh4eyRZA2Nw5aFskxGo3GWcU00EMdsBLAH/+2BYic4kd3Vy5Q
	1DF6pBMKvvPcOzvXT19hMam5sL8oeBcz5luLscC2WgmsTC+ne0LACeiHxWei2XIsEENoGhn+Ml0
	8OFeAWeYFdhsZ+ZfHJZPKPoU8atmmOsYddMwAuwS4TKxDqYsfp5S6dETGHODfikXMiI0N9V5olA
	t05rbr7KkoFnxJC1jhhIZ1p5rXrEkiVxLpohOFiYUsi5TALLSPnpQryVg+IQcI1nNk0b2K4uHur
	qDmYZwnSFKo6Z+IhT/J31cHlxsW4pLMthvU6vHMqMBAmCkICMOn4Dk2kGgN5pDI0boz1cCxalIQ
	bVrfdq9u6dh/cqaXvoPyUhCX5jQWvQcaQo9qwJQpvK57GPHkqENqslAe1o2uZz9MriacdnI6H4U
	jHcfuHWaY6PO0Ow5hU5jjQZfJHSVvO2iHOsYZbP3gRjclJFnv7eqMZYZPILYP/0CHkHS8W/DnJW
	hXAYFLW6iAhIxpDRlafkjYFkYiPZJ17hAzvPWJjoiLOxEaTAMMlWqe4=
X-Received: by 2002:a05:6512:2526:b0:5c3:a5d9:de6b with SMTP id 2adb3069b0e04-5c4218d25f5mr83671e87.10.1796843939132;
        Wed, 09 Dec 2026 11:18:59 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b46192f9sm734435e87.65.2026.12.09.11.18.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:58 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Olivia Mackall <olivia@selenic.com>,
 Herbert Xu <herbert@gondor.apana.org.au>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 linux-crypto@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 22:16:11 +0300
Subject: [PATCH v3 1/3] dt-bindings: rng: Add Cortina Systems CS7542 TRNG
Message-ID: <20261209-cs75xx-trng-v3-1-e53888ee6ed0@gmail.com>
In-Reply-To: <20261209-cs75xx-trng-v3-0-e53888ee6ed0@gmail.com>
References: <20261209-cs75xx-trng-v3-0-e53888ee6ed0@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Describe the Elliptic TRNG register block and its reference to the
shared global control syscon.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
 .../bindings/rng/cortina,cs7542-trng.yaml     | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/rng/cortina,cs7542-trng.yaml

diff --git a/Documentation/devicetree/bindings/rng/cortina,cs7542-trng.yaml b/Documentation/devicetree/bindings/rng/cortina,cs7542-trng.yaml
new file mode 100644
index 000000000000..2a3890650eab
--- /dev/null
+++ b/Documentation/devicetree/bindings/rng/cortina,cs7542-trng.yaml
@@ -0,0 +1,43 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/rng/cortina,cs7542-trng.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS7542 true random number generator
+
+description: |
+  The CS7542 A0 revision is affected by reseeding erratum 28891.
+  Hardware entropy reseeding requires the CS7542 A1 revision.
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+properties:
+  compatible:
+    const: cortina,cs7542-trng
+
+  reg:
+    maxItems: 1
+
+  cortina,syscon:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Global control syscon containing the SoC identification register at
+      offset 0x00 and the scratch register at offset 0xc0.
+      Bit 5 is set before initializing the random number generator.
+
+required:
+  - compatible
+  - reg
+  - cortina,syscon
+
+additionalProperties: false
+
+examples:
+  - |
+    rng@f0600000 {
+        compatible = "cortina,cs7542-trng";
+        reg = <0xf0600000 0x20>;
+        cortina,syscon = <&global_control>;
+    };
