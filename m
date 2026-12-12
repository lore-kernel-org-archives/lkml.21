Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071467;
	b=1isLRsdqC/Zgc9yPB3fh7bmgOvxZjhiDqaGYSE5nnkBla4Evnv02AsizG6jBQELiQlFB
	 ZYi/Ppdh2RCKxDHQXXOTN06XoujBvARGN6/eaEbydG4Y2/cEIXFOxm2Nxg9shsOn/QlW0
	 gLsYuwYBzb2VI6bvj8+J+Sh4IHZlYptiI/acb6gs71amPVquCKrGpXeNvmYkZgAHPEnmq
	 9hUwjjUZOWHO690AkoPx77Dk8/nQBHg2GtfK+QcE3iak1VcYxJmQqSkpqqZhFXuCktQ1F
	 fuVNgp/H5bG76cmQ9IgYkoEyu4B+fxhQAq6zdhoem9EpR+yS0RfQDHWaJfYRPZqHJMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071467;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gs/MgbM1SJtgy9oQWt07dKNf5OIHm9IRntWxOlqmLxA=;
	b=I6fpZ2GBE7H1NbmxIqPP57n098t4OVLfLnRIjIv20It7nAU27x/tfrmUEQdqeA2u2EkH
	 yCFCjePHLGiOcjoEJB47s21uoIJIkqICU5ehvtDyLVkNaI0il9TxAoqMR/BzgRQNC3K4k
	 yqvEYh/gsVEVELaide052LrF2+DpYTUbiOs9Im+Po2foP3UMpH6eHVegIlv5Bm9AMOsrA
	 9GdxBxGgCs0bdPkAZXHinRkmaNusPtWhC1CcOsJBX9E8uZFp+bLE7mhoYGkt5QWoBYYBU
	 b1QQqSN6TpWWiVoEKzd9o6hvByztswLUQ4esMJM2SCOuwnveIFevRmj7esivHsSbT0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E18760A3802
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E18760A3802
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso454545e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:31:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071466; x=1797676266;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gs/MgbM1SJtgy9oQWt07dKNf5OIHm9IRntWxOlqmLxA=;
        b=F0Q6PBahHjxdkkmXEyZLmvJYL4h4ZQYWMipfvPvvJTHFTyJuNKCVax8yiCdtvK3JGM
         EhXBJQy60Ss5r9ipaTXArcA7XuBN+j5hLRXuJoWHe3uIQe00O8AcIP3CEN3mA1uFWmMX
         K4V07kSIfyfm6vwDJpkj7rM8NXcbj13InJkitpiaeXQFvy7m3cT2xm+W2GLhviEITRXF
         6QNy97xztMPLjwjhN5WxO82ztGn1Y+XsFrv+3ugnI3QVhrvmMIdFpUr+tHmhD6l372O2
         9O9VwCCFCK+AysetMgnj+Bjga1qyYgw4aZVRetB6+wB2YsLDhmsPhXiNy68kZFLKXrM4
         qxag==
X-Forwarded-Encrypted: i=1; AL+hErHbcbtLbWZUEH08dRS7ujwUSoZ+r88tzpXkR5oj4zmFKrjdXI3u2LVPs/en3C2IIv0FZthkoMFNc6FxrTQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Grl6q1rE4TylzBNiASqTn7oP7wOnvk5rColdXlFI4f+y8qDH4
	yzjD9vyUdZOhoPKyz2vpNANdxYuXDxEDzjvP7s6OFm5pnnRs0SBQzm5l
X-Gm-Gg: AZFdTZermEuBK6J3JhLoqTcLtsyW1//MK8Ku5o0UAJZh8e00ukgMuwy1TppeDEslGpl
	NUxXJmCVpjMIjdPC8YKwIeE0ww5bimCt2e1DXns5zZx88xFrxyQB8dENLHsxhRG2o0XeSpEgj/h
	uCXCaCrfEpAiIxLMC/Qst1qDVZTGrfYyVD7w0It5ycgqrwAjrSWaodVvuh0cbeLCN/m+TvHBb/W
	PAyWy/ZlBYda7pIgQkLJA1mTdV/67TDQz63HF3L/z2Z4KrARAqMmcepy9wOflCsyEfl2e9Llc2f
	2ju5iwrtqVFD5qNYQ9FzFFBf01qynky2nfRGH0tdsg7v/Lvso8FawqnbkG88JTS7teGPXZYsWgu
	L3lbpjrWoel5Fxld5XToahe3tIQltG//18uVYVdUfGO3jF4mM6OV2DtggwIrrkRt6tZjRRO3504
	pcaCit91w4L+ssbE6h5Bj4JsrYI4YQaQ4wdXJF6kDjvZTHd7tn+BDaDfXu0P9L4WlJZh5SFZLrs
	ePQiuEX71xvnIZzjbcQuLvsCiZATaZA95oLwz9EOgWFvCdhrK8eKkpiE1ftPnpzIF0/SLAZIzpL
	zkuzLcKvsBaHZqeUXbx5mu/ttqRLQe9AN1b/6oukFEQFPPQmcIpMvWeXJc2olG2kaYyyvlfjcLj
	HNk0AnI3YbwK/Ga8enuWAUVKd
X-Received: by 2002:a05:600c:4e8f:b0:49f:e8bf:8f9b with SMTP id 5b1f17b1804b1-4bc34ce126amr23453745e9.4.1797071465827;
        Sat, 12 Dec 2026 02:31:05 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:05 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 7/9] dt-bindings: phy: amlogic,g12a-usb3-pcie-phy: add the T7 compatible
Date: Sat, 12 Dec 2026 10:30:53 +0000
Message-ID: <20261212103055.170862-8-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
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

The Amlogic T7 has the G12A USB3 + PCIe combo PHY, but it is not
described, so its USB ports cannot run at SuperSpeed.

The T7 PHY needs different settings, so it needs its own compatible. It
also has a second reset, for its register interface. Its USB 3 lane is
tuned through USB control registers outside the PHY range, so it takes
them as a second register range.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../phy/amlogic,g12a-usb3-pcie-phy.yaml       | 46 ++++++++++++++++++-
 1 file changed, 44 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml
index 1a5a12adb72b..63ac68fe0efe 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml
@@ -14,9 +14,13 @@ properties:
   compatible:
     enum:
       - amlogic,g12a-usb3-pcie-phy
+      - amlogic,t7-usb3-pcie-phy
 
   reg:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: PHY registers
+      - description: USB control registers
 
   clocks:
     maxItems: 1
@@ -26,11 +30,16 @@ properties:
       - const: ref_clk
 
   resets:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: PHY reset
+      - description: PHY register interface reset
 
   reset-names:
+    minItems: 1
     items:
       - const: phy
+      - const: apb
 
   "#phy-cells":
     const: 1
@@ -49,6 +58,29 @@ required:
   - reset-names
   - "#phy-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,t7-usb3-pcie-phy
+    then:
+      properties:
+        reg:
+          minItems: 2
+        resets:
+          minItems: 2
+        reset-names:
+          minItems: 2
+    else:
+      properties:
+        reg:
+          maxItems: 1
+        resets:
+          maxItems: 1
+        reset-names:
+          maxItems: 1
+
 additionalProperties: false
 
 examples:
@@ -62,3 +94,13 @@ examples:
           reset-names = "phy";
           #phy-cells = <1>;
     };
+  - |
+    phy@62000 {
+          compatible = "amlogic,t7-usb3-pcie-phy";
+          reg = <0x62000 0x2000>, <0x3a080 0x20>;
+          clocks = <&ref_clk>;
+          clock-names = "ref_clk";
+          resets = <&phy_reset>, <&apb_reset>;
+          reset-names = "phy", "apb";
+          #phy-cells = <1>;
+    };
-- 
2.56.1

