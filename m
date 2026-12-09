Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812872;
	b=RVc2ROOCzJu0xw07wBuWerFiwQg2J0cKeCRvPx/knKeu8+YP2ozf+cHzJh85T1gITKqG
	 C6gBQBf1DYZiKPG10TN8epT3fEy+eCiDmg2ldq1rUB6cnqHFk4LIkH4u9VASCQAzmNxnm
	 2zlCBuHBEOJouxNfXqL3Alm3SahxUjq4Pcf9S9aMMMUtcN3aBGQZUPcwhNuHL+fi3G5On
	 n0QG+QdtdvIN9FqnTLPNl6pchlb02Z/yfadhVhyya0FdC0fnxgdXOVwZ/8Wh6wzC9qPTb
	 gLVTmTebAc6iE4IJ8BqmS1/z39oslJtJ/a4s16KVVB/urr+uXkKwz8pKXPsRs+zgvyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z81jA77xPq1Ncv3zScLSgyUFv8GlhtvZ3vIi4d+LEMs=;
	b=aoXQiwQCoKIYIcMOGQl/e1jhylkVtOogy/9irV+Mbtb4G8Due9QmAYK+rX2UGZ0tkXj4
	 pqj6IkFbmmW9Y+/SLPV1s+GWiUKwzb/QYJBnNiMN/gVpktHygCrIeZwylco4xVkE80x0E
	 Sc/XHA7iCXaBiHU8NH4TbfWOe2/k0+TWwXzXHBRN6x8kc1tqoW0aoOtSsw7t+WDJWWsm/
	 rL4gywwybOFzDOyyZveUwWZsNGrlaPDP4hmrpUipFOxZ4gSx7NZzktZ/gc5ytvvk7oC5Q
	 /ZhvBSPW/EKvTDKmsj01sKyH29zj9KRoOeLsuY9aiHVENZheXOCOEDym3Uo559EGG+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWwtAPP4;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E810606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E810606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWwtAPP4
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5cd9b3131so353457c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796812871; x=1797417671; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z81jA77xPq1Ncv3zScLSgyUFv8GlhtvZ3vIi4d+LEMs=;
        b=NWwtAPP4R9p1mkVrXU5/y0QomwcCPhCEq7k7cekeBSmmNfi7UuTvhc1AW+MepR7vF5
         BhXaDu/XEMoUg6YZqDigXv6mcwlXvCJeZ8/u3tpXnhSuQ+zO46w+WgJSYYcqwJXNVjml
         T1/6KX3D17R9cM40dfJgUrMNnZyZvmDdn1uKdVYw3yTtVenIga5IUxV/5g8hYxp1O3rK
         QMbYGIyQ4WY55A2WD9OyWaP4WsBTG+EYbAFuU9ZkWue9gYYj2A5+YSGQbAGF2i+3xHO/
         mIQCclB7zp6yljXR6WIgKISZN6NJFfX15ko4paeI4oAND/EC0GXM4hFXMvum1Ujm3sLA
         o0ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812871; x=1797417671;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z81jA77xPq1Ncv3zScLSgyUFv8GlhtvZ3vIi4d+LEMs=;
        b=GXmMRTUpnD+R9kSPYhXK7JR1CxTW0OvGfXgiXqxEKinkE0yKrEmMfPdbn9REOTJ/AN
         Ns8Z63G8k3UmnfjpRbpbgJPCDl1SzCWD26gXlGcz+RtxmlcUXtxIYWxlIakvrfXZaBwL
         THAonyxKdsF48uhnCFwWUlulykVTFrOQ+Ncvii+rAVJf4zJvsmAngkaCMiy8dnP2onXQ
         Vyj0GRgzAhxW3kH9r7gPAmiZhGkc41Abnkb8Fzhzw6eaq784Ji99sn7tubAatpWzCqKv
         w2i++7ZliIMu/m46EEGSJkOH6QeiJ0nIjecF1l73U4pcNFQyA3ExD3SmbRbjQ8C+Fgtk
         qtaQ==
X-Forwarded-Encrypted: i=1; AL+hErG6SdSUmH0cGqyFvsDC2RmRMlfxunoifVZVAzoyimyl55SnkrRMDNdXLLogsuQhK+HudLaN9KgKFAYjjmU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rYemdRO3poOYSb9NWTEKpMy5D9x6p9u9MXhxlXEcTFBgpQggR
	w2wPHtuICtyYAr/uxvgTwRd7ZufWOwOk6yju9x3mfBKC/8KpKoNdnjz9
X-Gm-Gg: AZFdTZcDrGiIzTb/HBGy8WuOs9d2wUz+9dA7SjLp2c+m4Utx+xdhKPBFR3ATTBE9Dbn
	Utrusbp7svRsuOHW1i/mL0BInMPb6MFpY4CAYPUuML0zfAYNEMqy7o6aRhWrUto4vL8LKzVg095
	/Itde2qknRZN+zFvveU5kHM+4O5WcaXCuLJuxsI8e5Fbzr/v0Mezpa+LftRBVJ7ND9CSJDUoL5B
	OyKqcSv3RRjfLk8JPapy195C9UMklxWgclMhRYrxo00CvHiE250/ZUB/2GRdqrdJy8co2kP9KHu
	ltKcfY3n5jz31kzhlAOigsUpzL08Hc7xuuWqh1jOUJwjq93wn+SY7vKXYK5sBx0BdQirguvI8gR
	TmHGJi8Ln7+0ZQxorB2CYB7nJzbeBX8pRbrte5j/okDDpEr4uyhE7qTQl6x2/MY+WOrVakhuyNs
	2FLFqgNwH50HCGEvPxcChoigOK1Be0lvczWGeyiUoPSejfvrTPS9zbtQmLsStbBYPD1KdMce7ov
	JndaOc2OzaoazwEdIi4pEWrDtvRvB7wRMFyVbQ7ZwIx4t7I9lAadfkUNKqqTj8FD+u2s5nnlilZ
	KpJjFN3uB0Y3FoBw9wRyZqdTMC6pbquItaAhNFG+3tEGa10c2QXuyxokOHhqalPA0owLRWDsrGp
	EoXRUdf0w6q1oVtedsC7ZZU3dPAeR5EycrFaNqac/Vt3vCFPIJJXcWE/Z1vT0/BE3NGeb
X-Received: by 2002:a05:701b:4246:10b0:1b4:4284:8258 with SMTP id a92af1059eb24-1b5f3840602mr4662696c88.15.1796812871434;
        Wed, 09 Dec 2026 02:41:11 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:423a:731:7698:85bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6b4e7bsm6933158c88.15.2026.12.09.02.41.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:41:11 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/3] dt-bindings: phy: document Allwinner A733 USB-2.0 PHY
Date: Wed,  9 Dec 2026 07:40:23 -0300
Message-ID: <20261209104025.84201-2-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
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

The Allwinner A733 USB 2.0 PHY uses the same configuration as the D1,
so add its compatible with the D1 fallback. The A733-specific
compatible lets the driver clear SIDDQ before releasing the PHY reset,
without changing the PHY configuration.

The PHY control registers (phy_ctrl) are in the USB0 (OTG) register
block. With the OTG bus gate off they read as zero and writes are
dropped. Add that gate as a third, "bus" clock, required on the A733.
The other SoCs keep their two clocks.

Co-developed-by: Alastair D'Silva <alastair@d-silva.org>
Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
---
 .../phy/allwinner,sun50i-a64-usb-phy.yaml     | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml b/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
index 580c3296a18d..d9e4484c2a3b 100644
--- a/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
@@ -23,6 +23,7 @@ properties:
           - enum:
               - allwinner,sun50i-a100-usb-phy
               - allwinner,sun55i-a523-usb-phy
+              - allwinner,sun60i-a733-usb-phy
           - const: allwinner,sun20i-d1-usb-phy
 
   reg:
@@ -38,14 +39,18 @@ properties:
       - const: pmu1
 
   clocks:
+    minItems: 2
     items:
       - description: USB OTG PHY bus clock
       - description: USB Host 0 PHY bus clock
+      - description: USB OTG register bus clock, gating the PHY control registers
 
   clock-names:
+    minItems: 2
     items:
       - const: usb0_phy
       - const: usb1_phy
+      - const: bus
 
   resets:
     items:
@@ -84,6 +89,25 @@ required:
   - resets
   - reset-names
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: allwinner,sun60i-a733-usb-phy
+    then:
+      properties:
+        clocks:
+          minItems: 3
+        clock-names:
+          minItems: 3
+    else:
+      properties:
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+
 additionalProperties: false
 
 examples:

base-commit: 6bdfbe223ed4735073c299a6645ebd3faac3f51f
-- 
2.43.0

