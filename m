Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273745;
	b=1ErV7QMK3cSH51Hc//OX05tpb4gNVeUfmAWcgElBskl+Tkj0NYe/Sf8Bd4gEDf3g2GTc
	 0pWr+Hpuf57ekt9bb7+eMH5iMxdInM91DIlhzFcRC9sSPzsz9Zdl921FaVm5KkVkGa2L7
	 V22biEf5V3F562NQiqeH2dH23t9oMWVGPEGAobUsJEZ3teejTJTtokF1z35p3bRl3D0jS
	 MUJFB0tnhvzcLrAQxHCv5QGtP82/Ro3Qze/Kl2t8byzEdsGGgUxOOWNwksOmSeOw13Hv7
	 vgLkpBqmWQtxI8lzNkz/b3VXpWtj/vUGVQFOOrQr8qjpMSF2HGB+SQ6Vd5GIh93srAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=PkDP/50EXhJzGT6VKEvH6jwSjkpbOQ/E9unL2oyvPio=;
	b=jgtqCqgxVaUmdUmeSMmaj72DSQQCKfV/6c0n6SN7piZQg3Rmoa2LrTDP9qxVH8uzUXU1
	 ZyJmWyyzPZ7zsh0Isb3HdyK1yqHNmtFOXpvLVFBsvzaSZ7wbfr/RdaV+zotiLMMRGghPq
	 6qkLeqKNTQi8VpHhetw9/s9B+1x1F4mgbC2brSJwG15EIv4742t2qhiBkwM5PwVeLWYmC
	 nzhvRGvKSSfOIwfj1uRp2ip6mpzroLw6OnCZVc3W4aHzNN/lPDaHUIrV3hDN73ROoHQXu
	 Tz9rgTB2VqzG7HKR4txHLxvRsQXeMgsT1SlJxktbksLU5mtGUpcNw1/LG3ngI57AAbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OIMcytNV;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C22606A338
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13C22606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OIMcytNV
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6d0388e5a53so6215743a12.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:29:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273743; x=1798878543; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PkDP/50EXhJzGT6VKEvH6jwSjkpbOQ/E9unL2oyvPio=;
        b=OIMcytNVtc9/tj9D2rI2DzLvocROINELGyW6at3ryiQOPk9Prek26s3xc2ByPeow4L
         CA7IKW+vo5JAeACiAQGxU9lsgfPMJ+SV2/1xSGOxGP+i2SZrii7a/m+nvlBp8eu315Vw
         O4Y3e9wRk8cde0psjdV1Ml/WaYkDDxN5fAOtlLqxuCBHRT71+H8rF7GC10ZS3xypQxED
         KgiqYzTZazYkhdEdUKCAGK3ASbPmmWz4LkfBRmGoIlm6v8ZK+ARB1TK95SG2ypiKChou
         YTJNAsxn7VXGntvIA7uH3eXxdCsHChHdC5yF2u1yFofRq5vioIklGXpJK6pyI0sbLVM2
         pMtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273743; x=1798878543;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PkDP/50EXhJzGT6VKEvH6jwSjkpbOQ/E9unL2oyvPio=;
        b=RIlXhs6g3+q85RtCKmFJf5HLUUFyz5TVo2BlQ0nCLGZQjbSmHJ2Nm3ptscKYZnyHU4
         euGZ2n0CkELeiK72kbhoutcXD9Yk90A7etez/z5aPSmgMBexlHT9+DBKR2aCEknHho4c
         SkXM5+8Cu3wpyA004r/42IGXD5m/SgNVd3mFjIGUaaeN1YA6vIUTMfuLEQQqQVkHrg7Y
         SNr7g4VLDxDw2Wgw+jChxdmDK/BujXm4zMY9DMFcw3+k/RnRIUV2O8f5kJ/banFbUCAW
         q/t3KZ5Pmk5hYPSt785Lf5xMo4Yj3AcXe7pHYoHHzJ6aYtP/OHsCqe4BaQ0oU4xyg4gS
         Jzzg==
X-Forwarded-Encrypted: i=1; AL+hErE8SUY+NPHZicBMFqkN2Ln5zQmN5R8MALbvIJ/fmOuHVsOn2cVXGrkPNn6kfm0Zfmlq2mOKylGXJ67tYCg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCqCXWJzy4mVpPuQVZPTK+fbpX3jBbIn2PrH7a1mfJfogbrIER
	jVXLhhc5kuDGxK9/PSxPaOFLQrZlbSfHJoQJF2fWA40LKnrXZqYZueT0pg9oAgT7W0Y=
X-Gm-Gg: AZFdTZfKV1ncntVUqzn+SnZYIjpWx3XaYsKk6hyPxBu4fMJF7KDnzWA+nIQ8MtRrnHl
	3s291MP/2+cihsdQBfVQJUGh1x7TIKhKV+Xzr42BaEePYLOK8H1RHYwzsJw6Zt27NjSWeABvzDR
	39JDaPJcpEjW6WjA/0JvjCbF0iXGHed77TRHeAl9312cUZPgfhv63RXtE6R0wWB0HHQjUdhkW4u
	jFthHO2BEgZdqugtxXlc5hgAV69GMSQTs1Td8m3EyBqQ+qSUTY2wxtueFVT5S8q/Y4CM9fZJBNa
	ZctftQyNkhcIKR31sp3NaQKgVIsHSgE3ccaNdFkbyiY2Rft3V7py2c6HE7ptpW/8+7BMIL3HKuB
	ICfJPiq7oGHmOMXMfAUIZ9R7lJQSb0AHJviM5on5vNs1r6pPgVCR7IFmMTPdXUPTN4CYBOtm1B3
	5S65Nm7C+l2bqtPp6Owk3zhEj1KSuxNSmoKjzCIdofBLTlvBTJorWxAI1aaHEw6CbitpnRtavYh
	7rr9AnkYeEOWh1s/6IVX5nxwh4ztlfGP+2tOtiEn3TPjyVbGSpqCeMJ8iQsEklpqFUUcHUd0oAh
	7zItTeAytKuveOYyx0EW+IFNhnGeKxOEj6nHx/Qig0MvbyaITLGdPkhksaMxt1BRhhgHjAITKh/
	8fvkT46f1wSRwsDhgOoP8zNrXDyaU5oE1SL6TA30=
X-Received: by 2002:a05:6402:3552:b0:6c6:547a:1393 with SMTP id 4fb4d7f45d1cf-6d2fed37cabmr8739129a12.14.1798273743646;
        Sat, 26 Dec 2026 00:29:03 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:02 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:28:54 +0000
Subject: [PATCH v9 1/9] dt-bindings: power: samsung: add google,gs101-pd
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
Message-Id: <20261226-gs101-pd-v9-1-82aed26e3e52@linaro.org>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
In-Reply-To: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
To: Ulf Hansson <ulfh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Add support for the Google GS101 version of the Exynos power domains. A
new compatible is needed because register fields have changed and
because power domain operations involve interfacing with the TrustZone
protection control on newer Exynos SoCs.

Power domains can also have a power supply linked to them, so add
optional support for that as well. It is believed that all (existing)
platforms could benefit from this, so it is not limited to
google,gs101-pd.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../devicetree/bindings/power/pd-samsung.yaml      | 37 ++++++++++++++++++++--
 1 file changed, 34 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/power/pd-samsung.yaml b/Documentation/devicetree/bindings/power/pd-samsung.yaml
index 9c2c51133457..f0f018d8602d 100644
--- a/Documentation/devicetree/bindings/power/pd-samsung.yaml
+++ b/Documentation/devicetree/bindings/power/pd-samsung.yaml
@@ -13,12 +13,10 @@ description: |+
   Exynos processors include support for multiple power domains which are used
   to gate power to one or more peripherals on the processor.
 
-allOf:
-  - $ref: power-domain.yaml#
-
 properties:
   compatible:
     enum:
+      - google,gs101-pd
       - samsung,exynos4210-pd
       - samsung,exynos5433-pd
 
@@ -33,6 +31,9 @@ properties:
     deprecated: true
     maxItems: 1
 
+  domain-supply:
+    description: domain regulator supply.
+
   label:
     description:
       Human readable string with domain name. Will be visible in userspace
@@ -44,11 +45,31 @@ properties:
   power-domains:
     maxItems: 1
 
+  samsung,dtzpc:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the Distributed TrustZone Protection Control (DTZPC) node
+      associated with this power domain. TrustZone configuration is lost across
+      power domain off/on cycles, so EL3 firmware must be informed of the
+      associated DTZPC instance to save and restore its state.
+
 required:
   - compatible
   - "#power-domain-cells"
   - reg
 
+allOf:
+  - $ref: power-domain.yaml#
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: google,gs101-pd
+    then:
+      properties:
+        samsung,dtzpc: false
+
 unevaluatedProperties: false
 
 examples:
@@ -66,3 +87,13 @@ examples:
         #power-domain-cells = <0>;
         label = "MFC";
     };
+
+  - |
+    power-domain@2080 {
+        compatible = "google,gs101-pd";
+        reg = <0x2080 0x80>;
+        #power-domain-cells = <0>;
+        label = "hsi0";
+        domain-supply = <&ldo7m>;
+        samsung,dtzpc = <&dtzpc_hsi0>;
+    };

-- 
2.98.0.rc2.307.g244b56dba8-goog

