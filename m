Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206049;
	b=imbpEz9pvtc0lhdQq1tYtGB1P6sPCMP04WPdGEZtbUv03JBcDkmI2n67MP0llhE+G9kY
	 qRUWGEyq/5RB6L0RNoJn4rXH38YNNi4l2KdMpsA61eCbzgWlrbegV53hw+R/g41b6D2+V
	 xFNs5rV3eDaboMgOCKdHY3/uB2cmQO6DJGz0lr+MIpvaCadCNzAMHOS5p6rmWHfGqftbr
	 CBObhEiWYjJsmOw5Lw7CQvEeOAmZsOjNmB1IlkFrrUYZSIq8Cps+Mb7eTNTfgbb16KdLN
	 UyT594aUVdfSMD8BOR5+sR9XVX6EdliFY/92joKV+UR1tRBguMc6Qa/JdOz8AgZIxgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xnIclJCg1dODuaL5Rb9LtavMvY/G7TkpSjjLxXARS/8=;
	b=ayT57iFAx+AO/KwSYZBZG/82uwJhqeKQA5kA/GIm2ClDGeC3R2tAiJW2Wf0iSidylAoL
	 CpmaZfWA9hA4kBj61eDCWN76iwVTAMhW0cuLAH2r4xXDO1P6tOk9pDjCn06+pmKU+4Sam
	 eE5b3XvFlFqs5r5dZBRBHy9NZ1GQ6EWsPOs4oGaM48HA/eujSKLwfv+t6Anov4xO4wVuq
	 n1vjjga0WkMpkDR6a0sOK55TTj1Y+TGfYjJKZ3IL0bLgMP3A+fs7OL2nVOdKknHHc7heY
	 UEQ0tRUH0Zy7e09txD/i/iJ/CoW389UyV3jKUcCbW5hVcvPsfiLZ7D1ddmnR53gCmEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zGEFdZvH;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340D2606A687
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 340D2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zGEFdZvH
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo2472612f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:07:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206047; x=1796810847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xnIclJCg1dODuaL5Rb9LtavMvY/G7TkpSjjLxXARS/8=;
        b=zGEFdZvHMg6H1PA0VzzOXfkUpImmBlHqyOQ/lzstSd89QK+tojy2wa5gpw3P5Q6Ghl
         Kxe/PJOlAqjKVpDJUJPXDA8HxIVNgFZJ/1STyDfJRdY8DoomXfT4l3znc49moLDhGnw+
         vkC9skOpI3GvKIS4MLp+7ouQYdffZ24xfWexjCrCoZBKOX+yaId61h1mgl2y2Vg8JJID
         Lf+kkUfMDGi6XxOP5SfVW72tjAhnpdXx3iINggLMZwiWiFHu6jG+RgM3ENkkpNacYgEp
         u4ff9U2ZpHUCtKpY5BdegH82wzfAc+AIyaSgnW3/KDCN7Sdy9ehl5zZpepJT/xT+y9Qj
         uURw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206047; x=1796810847;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xnIclJCg1dODuaL5Rb9LtavMvY/G7TkpSjjLxXARS/8=;
        b=D3TG/fwqPKbUad4iyeoYZbqobqypvGXVrQA6+dG9XR9smvtinKBJGl2ui7B7gFRz90
         uvF6nKgw0qhfV12/821NaMuqCjBgnC5iY4+nt6rfDYcAWK94IUNxfko4Mb47FaJ/t/97
         98CLCsP8gCXhGZz3tXY0d6tGcLEoG2IuS8B1CeawUr2m2VhFyIujg12JbE48//WMY9kH
         QmHXS3icmWk39u5duBnUILenJ9rHqiZ71xPjnY5uolAQmyXCmOEoRFVVpUloQGd3WJyk
         ehxXCKt9AifHCSE36mBWHjZXYuprCapPasF52beYKfGf8pkcXIa+Skyn9vl5qcB/VrlA
         bOww==
X-Forwarded-Encrypted: i=1; AL+hErE+vIfUBxVzCW5DxDXvmg80TEms0WUvElreObWC8PXNzCiP5t+0AmV91bg+yhSK/U9BVznTtxQmCidOxeI=@vger.kernel.org
X-Gm-Message-State: APuU4Z91KQNJugS1B0SXxMfrl+Q9WmRyc6E+DZNwg41CooPRiFR2U0bf
	9gFcuLFppFb/EgYH/gU9xNo7pPJn32Y+H86UXNrycY5rR06e+X5+pldY
X-Gm-Gg: AZFdTZejZdN7LyeIENtqVYdFdgYbcBAsABF4Xzk0HGSRnDkg/7yumT7koaA5OlU8clk
	KZSXe2QVzf2gmPPyX7tllj+1pdjNxGAd83wVwneztegWF7kcoaVK5mfTK80Gdzf5eH6DIWtKI4o
	mGS9WiTaZkTeQ4fA+aYasUyk4zBCSBGtojW1Om9dQ5Xeu8Kt0Vb+Cm9mE1kbkJy2hSYUXehvthA
	Qn3Jc6CW0WGDjkZe8WWs7q7XFWTVYvsQJpb0nrpJolpYouMvUO1SSJKwPP7pGpO0GgcuR6M3DRc
	HeERSponwuXiqZ+Gu4cL9RVa0HZG0ldWCdkdy+AfE7Fw9t80upGmNg3D7fJqd3zLabYW/lRx9WJ
	31hwYv/InNNiI/U7n69o1qz6fJuJKCfDF/KtO0Ca3ILf6MklsVM/IZCh7qsLKM4by384JquS86Q
	c77vTIBtNOepMLFabIVmm8FZLCgtvBmcTwOzlf6uAtBmic39gE2A2Arx/LwBU8b28urORTu2NLI
	UBn/hSHARZ//R854lytv7DC2Tftj96DNlDXr87s7EIEtPeo9FBj2kvsp/eLbAv/uts+nZ7k2Mz/
	oWTZ1xwRxtgfeqdoT9BFz7oJn6nEwpJuCdkxEuiDJ6/KdId1E+RmEfvDBxUTv0bZZM0=
X-Received: by 2002:a5d:5f92:0:b0:498:364d:7509 with SMTP id ffacd0b85a97d-4aa590a4fd2mr88592864f8f.24.1796206046574;
        Wed, 02 Dec 2026 02:07:26 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:25 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 02/35] dt-bindings: crypto: amlogic,gxl-crypto: support new SoC's
Date: Wed,  2 Dec 2026 11:06:41 +0100
Message-ID: <20261202100714.115460-3-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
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

From: Alexey Romanov <romanov.alexey2000@gmail.com>

Now crypto module available at G12A/G12B/S4/A1/SM1/AXG.

1. Add new compatibles:
  - amlogic,g12a-crypto
  - amlogic,axg-crypto
  - amlogic,a1-crypto
  - amlogic,s4-crypto (uses a1-crypto as fallback)

Difference between this compatibles:
 * Different registers offset and the number of setup descriptors.
 * GXL doesn't support hashing like the others.
 * G12A/B and A1/S4 crypto HW don't support 192 AES key.
 * GXL, G12A/B and AXG require a reverse IV key before processing.

2. Add power-domains in schema, which is required only for A1.
This is specific vendor design: in old SoC's power domain for
crypto HW was not configurable, but in A1-series it is configurable.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 .../bindings/crypto/amlogic,gxl-crypto.yaml   | 24 +++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml b/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
index fdc39797a2a9..106a9d1fed69 100644
--- a/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
+++ b/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
@@ -11,8 +11,16 @@ maintainers:
 
 properties:
   compatible:
-    items:
-      - const: amlogic,gxl-crypto
+    oneOf:
+      - items:
+          - enum:
+              - amlogic,s4-crypto
+          - const: amlogic,a1-crypto
+      - enum:
+          - amlogic,gxl-crypto
+          - amlogic,axg-crypto
+          - amlogic,g12a-crypto
+          - amlogic,a1-crypto
 
   reg:
     maxItems: 1
@@ -24,12 +32,24 @@ properties:
   clocks:
     maxItems: 1
 
+  power-domains:
+    maxItems: 1
+
 required:
   - compatible
   - reg
   - interrupts
   - clocks
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: amlogic,a1-crypto
+    then:
+      required:
+        - power-domains
+
 additionalProperties: false
 
 examples:
-- 
2.47.3

