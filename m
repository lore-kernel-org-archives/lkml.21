Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273526;
	b=SIYLTcyS7mMSA3UQfUt4sxLaEV4JQA614Ec0OlL5oxglwTKRTl2yMK3QIaaEHJhs2emp
	 m/TNLUAPkbLbioSQ0BY9FWHyw1/9GweM0rWohjuvPk3vT/nYnCz2/C4rNT9I1UF6hJlFp
	 GI/VZ2Z1GjK25TRsYg2kuFoKTx2Quik/bpJAKWYQQ3UbTnY1xvCIuIyojxD3ChRZ2zLWx
	 LuYgO/l9haEd9HdFEJpw/7nIR2hojUEOMNbIc+0mywwEtkK9RH0BJkdCo+4z+FIb8u1c3
	 boSpy+RQ7Y1+Z+Np4qkGDsrqCc8kNKbO0Et5dTyBCNrcuzIRyf4wWkTjoi2zbCe4kGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Bl1L3RvSCoCYb3X6v82uW0db/gBQCkxTkqmPYKMBvpk=;
	b=Xr3XKpeBdofFvFBKylbcElYMPLZHnWwY0lcjyTK7196RfA7GFUGjw87CKCIGUFK+BUUz
	 9YJng38D0I7CcrxvihmD82va1Ggbn7Rk+MYRIeUKkxeIfe/+s0mPf5votcLTP1DKD3HyT
	 l+f43m2bWDPyuHMaxsRdqVzs8fp5xHZEFd2X+9T7dfMYD7n8qDsGUagdNw730eIhcMo+o
	 sQZto4RPy+X5cg6Aw5fjNJXIkkubmCssQvaiHoOAaAT/omwAgaPfjoGEF4zc+bENjN7VP
	 ea9xgcvF+aCT4Ch1TU8DCK6XYE16tBVEoMsRdUFwsQF1sL4p/tlTUQmmNQJ6P6gOjuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jyrhA1Xk;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58787606A682
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:25:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58787606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jyrhA1Xk
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c599178442fso589972466b.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:25:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273525; x=1798878325; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bl1L3RvSCoCYb3X6v82uW0db/gBQCkxTkqmPYKMBvpk=;
        b=jyrhA1XkvOTBrlwF7kk6ZOUBuFSv9L5DwjrcO2IZOzd6Wf8xPiBkTknSEqm8IV9vCP
         5Oxb1KOmDjjyUsFov9Qu/1xtiJ8t+jYpdvpkTq/CSU4GwJH0z46ZFnA9PNl2tLb+hjoc
         0u4Sr6Iij8pdtL2+/98hwgxSe1cD756UTYBh6UXwwsAf88pUEhjNTkg/JGTyWU/5PkQi
         ovg+0BOOqQwt35PZ0GZrLG2KiMM/kKCmoJCNMjL7F2lZoT/4NboyBrh0R29xkjf4nhQA
         h8bbRUou0FNygX0XohbKxtRCxw3C+z2x+CAkNztlOLStkravhjPmJTmYPRylNKjHz64y
         BAVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273525; x=1798878325;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bl1L3RvSCoCYb3X6v82uW0db/gBQCkxTkqmPYKMBvpk=;
        b=1g6F1Yo3oCowxZPsk1Frx50Hv6U4Bfw0XMQSoReR/2erCgtE7Gi0hmcME352lGN46l
         nETtmAXl7Z636qzvcF7PSMB8AG8YodAlWxdmV/1siMJY8EduVz3GWwRlKYUyVZIDjdhI
         MOLdF+88+d9DoxAb4uGZGMY8FVDw9B2iSA3IPyMxoZo5dGPc4txsIOIdjRNRnQPIk3H9
         BQl+JBUrcldlItOxZTEduzCqPig/ElOKwkWH9TtuZ+afx3eYl+SmStCkhntFfgwudKJi
         Hbgb3b5cyfqFZaqbYcHZ43bV0zBrSWtUdTvVwUpGCqwAkE8uQnWqXkaqu06KDxMO5lPZ
         pRcA==
X-Forwarded-Encrypted: i=1; AL+hErGgXwLIFPdrhHcEZlWU+hYuEzWn/32tMFP/e/w84kO3/4kke2YB0jpaIQ4in6WwerUDXaTWi977ORKUjpc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzyWIt9eSbIRHEkC6Xd1XZW+cMNG5hexBVuLkYjAvgwy1TgV0v
	B3H5TZ0KFod10BC87eKIKL6oznsTQCM+yuUeFomWoVG+8h727dPhQ5wiqcwYu3t2f1M=
X-Gm-Gg: AZFdTZdDktFbnCI4uDWOxbJh0cuNdBnYB2gklgyJutEyKXITTg2hV+muifigvecQoAH
	O2Ij+6VfEx8QHIxH81DZAIfTPVk31fcD/pAVEXh9ip0hMVRCWF02PtOiSRjFm46ilrqUmGQ2pGQ
	2OQ+XoAMpObmk7fF3zlSHDEEADCnplclKgwtVGLcrlfPKIebEwB73AklGuAEHXRfDpXJ6jCIpsx
	N63l0riCEX050YkPFFJhXSgCZQuUmeo6EUrLstU0XP72x8oGHIVclN7aRjkYtTUJHUzr5FYfiIm
	wWKefH1t6WfqjUceFH9z5jjyrb5UljhV7R+2OawbHK5PHQSK1hT9LUIR4DKnKo1memmlJrSxXgm
	vpNYWGENjf1krvjSsPoLiwuRldEIVfw4FYU2zcli5JQ7B/1s/sJMWzlGOXShgYTthhXGvwUhVHM
	LKllaJNWli9pXDXX2vstJAL3vPAo30uvYuJOrEqcgr1h21OTU7UvK+ZJs7PE+cXr7uhVfbxSKlB
	8YAa/XOKhDKFXpxkOfnwfV1X7aDARTpJ5ou2ZdD/2ZP8q1ClCXx97CGFCTX58LLdNanL2GX/x3h
	KDv4giFrui4cw6iZ/ZfkDlP1G2hX2DgumwgYr+MZPAGX3zcN4ny6xiXqTGC2t7X1h+BKZpQ8mO0
	jAgjr0DO9tF3GvDQYkEAa+yOc+UEc0ZqAEFeVeBM=
X-Received: by 2002:a17:907:daa:b0:c51:f492:3396 with SMTP id a640c23a62f3a-c59ea8193c2mr872200666b.19.1798273524813;
        Sat, 26 Dec 2026 00:25:24 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ddd0sm579293966b.71.2026.12.26.00.25.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:25:23 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:25:12 +0000
Subject: [PATCH v9 3/3] dt-bindings: soc: google: gs101-pmu: allow power
 domains as children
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-b4-gs101-pmu-bindings-v9-3-838d7d490cd5@linaro.org>
References: <20261226-b4-gs101-pmu-bindings-v9-0-838d7d490cd5@linaro.org>
In-Reply-To: <20261226-b4-gs101-pmu-bindings-v9-0-838d7d490cd5@linaro.org>
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, Ulf Hansson <ulfh@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Power domains on Google GS101 are implemented in the PMU and should be
modelled as child nodes of the PMU.

Allow power-domain@ child nodes (requiring compatible) and the
corresponding ranges, #address-cells, and #size-cells properties.
Conditionally require ranges, #address-cells, and #size-cells when any
power-domain@ child node is present, and link them via dependentRequired
so partial bus properties without children are also caught while
existing GS101 DTS files without power-domain children continue to
validate cleanly.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/soc/google/google,gs101-pmu.yaml      | 63 ++++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml b/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml
index 9974941af439..ecc64b5932f6 100644
--- a/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml
+++ b/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml
@@ -16,6 +16,14 @@ properties:
   reg:
     maxItems: 1
 
+  ranges: true
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
   reboot-mode:
     $ref: /schemas/power/reset/syscon-reboot-mode.yaml#
     description:
@@ -45,11 +53,47 @@ properties:
     description:
       Phandle to PMU interrupt generation interface.
 
+patternProperties:
+  "^power-domain@[0-9a-f]+$":
+    type: object
+    description: Child node describing one power domain within the PMU
+
+    additionalProperties: true
+
+    properties:
+      compatible:
+        const: google,gs101-pd
+
+    required:
+      - compatible
+
 required:
   - compatible
   - reg
   - google,pmu-intr-gen-syscon
 
+dependentRequired:
+  ranges:
+    - "#address-cells"
+    - "#size-cells"
+  "#address-cells":
+    - ranges
+    - "#size-cells"
+  "#size-cells":
+    - ranges
+    - "#address-cells"
+
+allOf:
+  - if:
+      not:
+        patternProperties:
+          "^power-domain@[0-9a-f]+$": false
+    then:
+      required:
+        - ranges
+        - "#address-cells"
+        - "#size-cells"
+
 additionalProperties: false
 
 examples:
@@ -57,6 +101,9 @@ examples:
     system-controller@17460000 {
         compatible = "google,gs101-pmu";
         reg = <0x17460000 0x10000>;
+        ranges = <0x0 0x17460000 0x10000>;
+        #address-cells = <1>;
+        #size-cells = <1>;
 
         google,pmu-intr-gen-syscon = <&pmu_intr_gen>;
 
@@ -70,4 +117,20 @@ examples:
         syscon-reboot {
             compatible = "google,gs101-reboot";
         };
+
+        pd_g3d: power-domain@1e00 {
+            compatible = "google,gs101-pd";
+            reg = <0x1e00 0x80>;
+            #power-domain-cells = <0>;
+            label = "g3d";
+            samsung,dtzpc = <&dtzpc_g3d>;
+        };
+
+        power-domain@2000 {
+            compatible = "google,gs101-pd";
+            reg = <0x2000 0x80>;
+            #power-domain-cells = <0>;
+            power-domains = <&pd_g3d>;
+            label = "embedded_g3d";
+        };
     };

-- 
2.98.0.rc2.307.g244b56dba8-goog

