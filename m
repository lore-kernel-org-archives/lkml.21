Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161119;
	b=VPw7fKBCkC5wlLSnfiotTrPiW9lP7kU5gTiWcX96Mqy3dQX/zv9j/TPBGX2No380m2AG
	 NiizDNvkdiT72rXkZsvVWWIYVO73bkQ2TzuGgyS8q1iGB+IPSVtKObamiPVKnDtmhcXzo
	 y29xh3snQIMi5PiMgk49+EU/jfeIPQrtx2EKQ7sxBIr9WfItANinE5wjgt9aaUGuzzX+t
	 7sNjgOuRqW32H5Kq+vnbOIpTKERTDiHl1n3jjpN9OCAfFaA1/gpv50yJuqE9IEwOzrGzQ
	 GDvRMUiRfVVi8liw3Of8Cg8lSIVEI7eulwYaPhknveo2ax2AFH+IuyKKY/HjRI4AHNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161119;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gs/MgbM1SJtgy9oQWt07dKNf5OIHm9IRntWxOlqmLxA=;
	b=1Bst1I9x6ksU17wtVvV4fQRMUdyXumTOXmUso561f0BkCp5Dm+us9aK6NWSKob+TUL8z
	 MP4Tdo/vZyYNHroTYH+lcJg8fLpYYmMqtMTPryEkVYrfO0Xp3oqsKaKG1VH19AnYtYwbn
	 oLBxb7sRFDVxVPgVNl6g+4r1ucm6otOzC6FpcwIOKXWYYx6JSDjZoDPTMcouRzbaRZegM
	 /0Pm9yHzzvPenx/Z1m5XBILxR7swMShIw2jiwqJuLiiDqMYZHcFNIBnmkIyXrZSp3To8W
	 JjBRJS1Cfgyd0qiTsLOSpKhaY7RvbjVeDaFXybiqmj+FckFDWpJSTw9xqLunidvR6IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD8460A262A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBD8460A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1697344f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:25:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161117; x=1797765917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gs/MgbM1SJtgy9oQWt07dKNf5OIHm9IRntWxOlqmLxA=;
        b=KmptZkf/QFZS9hsPl4ZbEO3gb59YpsV7u61ewUrUcbPnakVJ2FV095SOMrnC62Rojj
         Yq5+ZQ3I1muCm2+fv1mGn/xUFjzitVrkgRteogW926mkq/49CpVju2Mt/OvAMUvfeBD+
         0aiI3h6Bg6GwBDhHwuV86z6S5V2l+ZdqcuERCr4UALP/MwWnTgkac6Hvq3T5RoEj40zO
         oO/sg9Bp5tZG11spV1bD6ucMmWOYHCyl8zuXZ1DTTyd1sNzp0o7X3vUYppZXhuOGeKAt
         HhjoVodPFlk9hwp7/taoXSjBPKClboop4puLkSaQqj8esEiv9WyULwtHlAMtzhEt+18W
         awMA==
X-Forwarded-Encrypted: i=1; AL+hErGW6kCyc1Lc+MLXXE1tv9P6D2vFETRDtIe6alI+qA1iOs0HSR32JBEOlLmQIP89PcpjdxBhPJxjYlfAi+8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgcnvoNDGzYTf0M9CxpxQoAghqG5KKIk24Fz2klPBUIiIfRBRO
	YK4lN9RORlJ/ngBm4vMFmBymXLE2wKqn/qytH4yKfVImTKvucpcWKlrF
X-Gm-Gg: AZFdTZfmWyp9sv4f5JvSAdtiYIysppe/BgckzozIVCLd7CAPFJHtLHGpEc1pJrLLhIp
	JfPpR7rzzWOfIaFcCsT8InhYl/FrC6NzWfM2IKeHxcrlXIC7GP755h70pUiixMM9T+8tbEOqrFv
	wa6fycitx8dchuVWu7XqPQ2meGIUc7fBSd93zzlBcnq31cTSINOVbUVYh2/Yg9ojNS0j6ZH5TV6
	ME++TdiLz9hmzTdtLqytxUQxX5pPGMJ78Ogydeduh9azW9KVQRYgWivW/gGgpJxkPkzz6h7FblD
	yi991/XQmkona/WGcKaMKkzDTSEGqVXcrgbG1B4wWxU8yBw9CTBjrS3b0v+Ni8KAI4t8C8EWrX4
	pLn5GrJ2VCVX4Si5JuyHXQs7iHCJUEcrinkxvFJBonCz5RVEiu+kwTlv+fw+HRL7SLPj87LH6mW
	vJzw+m5fh2FYZuh/Zu4C+Fo/86zxNXk9/oGVfr9cTlpxKlMvYCnG5ICUeoAG22nOyM0lUjTeL6h
	CpsGOQM0koiPiulARCVqNXVGT91p4CaoYrY1027zfLr2AvnFuYiTjmNBScba887RwwgJBzGlr1p
	2bFvefICRhrxLN0kzlupcw7i0LUoW/wuY8u6gqTfLWJWMxgl02tmPSB4MTmQBxpoRg86TT/mIVI
	gbgMde5ouET4DxB8kcEcIRrfu
X-Received: by 2002:a5d:5e90:0:b0:4a5:ba8b:e00e with SMTP id ffacd0b85a97d-4e4e6d753a7mr6179558f8f.45.1797161117117;
        Sun, 13 Dec 2026 03:25:17 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:16 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 07/10] dt-bindings: phy: amlogic,g12a-usb3-pcie-phy: add the T7 compatible
Date: Sun, 13 Dec 2026 11:25:06 +0000
Message-ID: <20261213112510.961141-8-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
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

