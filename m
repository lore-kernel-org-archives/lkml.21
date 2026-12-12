Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071460;
	b=xc851l6NX4Zy4d2giYWJZ6GbeEjv2s/Tg+VeTBm9+qtAg5y0vJ4xSpuXGqF+cF/2P1Sp
	 s+sXhZA9Sb6kiMdrpziFAWsoHXIRVocuOwrd3L0RgqkcvgkVrj9+ABabKgGgVQNdJMLgB
	 szAt2SIwgwmRcIOTqzoW8XrXhaHRo89D96fhzhZUQHsOxZvPkmx6yhcjKWdVGLNof4/hR
	 Fz05nXxUv8TAbaFwr/wkWVADto1FJAK/cNXz0le7izZHH8koZ2vul71C3pqYVYX83K1UA
	 GckDxTf5kqphriXEMZvUNacXz4Ef5h95raBHAOWObOzIa2144lnEhUuFd1pcucwVTkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071460;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nGIeRZpY7Ph8f2PfZhuxV+fR7VSIHUelo4zIKWG4gOQ=;
	b=pCsKqmP4qTupnGPbtFt/d8LtRre3Nv4Rdk7vEz5XytY7RGiCuUI5yXSCEH8tig3kH7H/
	 nO6lwX1mkwd17+kwW+sywJj6C2JZ+/TtuYT3oCAENzU7P36xXV9hK9fgENB61p4+MNtAc
	 49ORJwY5Je8a0UeIHD0tv6GKj8oDXyNtq53NjtJM7hqv6nJ/sLNpNpFY6mzbt1sMv9YOC
	 QhmR7+pnYIZDKGG7tnj+9CskXwT7xdkjnSuNmues+l4IPeVHaQ5XUqWJVDUYMmTdNWsbq
	 5gA0SwAF85k1VP2ZvZ58ZRVTlz28HqYvFVstGuW66sMJb3dn/7nZjVqqJQ1cs3+/45w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D93606A33B
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3D93606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso453905e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:31:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071459; x=1797676259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nGIeRZpY7Ph8f2PfZhuxV+fR7VSIHUelo4zIKWG4gOQ=;
        b=udDHaB/+9rocQXcujNd12YHMuJm50IO/hoNO0Z7ricmp1xqWfU6+SiSfzuskg55IdJ
         3/m/GeFBu6lIq7Nz3dBAbiL9oTMNyaQO8cxjgg7F0aPGtnF+eYkIRKTDbDIQIUG4W7D9
         71Jl6kJcJSZhE23u0aT5A1ZaMTR/eVuYJMzl16baNoG/OPnBzGTKdcIH5qHlE5NCYIC2
         vdJgEMfXWOoPrTVlEd1aoOYaDIiasx0GcHUoHMOaogLYKvziQQ4CBNhK97gnHa0ueBLG
         Gm1faPaQhjfCIy5xvVxdFkQvarJ72JyZOovwdKwLvL8026aFGRIAzLDcMOFkB16/sGll
         C4Iw==
X-Forwarded-Encrypted: i=1; AL+hErFjZF3CfIoz0Nv6eB+daOqAUF64eoODy3GMMEUFJHKnMVgEVWhxQQmiZc4oPtKTS+a5p9yyEQy/w2LWsh4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/nlKtNP9gdIkyCe9kUsHRq8xGSzXA5YyFTpi9PVIIE5F9dg70
	YawjNo5l5og6WGByI65GJL/eRAP5JmRuM4seF0rBHF4sIhW1GB6Bc1Cq
X-Gm-Gg: AZFdTZfwgshPJpRgWEpcZN8AjyvsAQBw8Okv0F/NjKd57PBNpmnDXv9/8xXbxsFB5Cg
	FUunH6MMzNMW8/JefFjDvzAnyYuNtPHNxsJE/Cj+lBssoZm+Gbqlr8GnWIBv+piceWWXudWeQTA
	VOU1gVOzdich2iL+zUbTAGtnI9mpQFRv4N3J8F8HROyqIjEIuTKBSgErXCXTKmUVu//NrqY9OK8
	1gnFyv01lxSwM29eX1o9caTXif3lnctNV9N7xssLlULVwU+pstfPqHoWayPo9vpr1NWIIoBaKrS
	XO1NTGJjYc4gt7bC4UyBG1+gFVUd2itpyNw5irdYuuxQAfdgwD6Cfe+0NTEA2INH2PZjC1ucbbE
	FVAnQZp9cxby0v3bPyZ2b2bPrf6C0xqIVcUsdYlgFCisFeX4DW89O4cc0778HpA1KHtttAmZE9v
	5RKoRaFjWk1wi7aSywaLhDqmrLLpu3gcEek/RSgoWEDR5H7fP+nkz6NSj6xNJhBJVtfATxKmx+R
	aWtxohQk1f64lMtE5KaXg4f148FgIhpkFvTJmjVYNDwK81usM+f7oFRwsVVKla5H9p+DPst4FZk
	pQ5gcJQ54q//1UlK/iZfK8sJMzR0K8+yuzKnI1iUwuTu8ZJBpS5mETKr3HLwjNswTgGq70cXuls
	nuH/b+TVo5gvRwT6VxHpCZgCT
X-Received: by 2002:a05:600d:82d0:b0:4bb:d924:fc00 with SMTP id 5b1f17b1804b1-4bc34d95228mr27131395e9.33.1797071458935;
        Sat, 12 Dec 2026 02:30:58 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.30.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:30:58 -0800 (PST)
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
Subject: [PATCH v2 1/9] dt-bindings: phy: amlogic,g12a-usb2-phy: add the T7 compatible
Date: Sat, 12 Dec 2026 10:30:47 +0000
Message-ID: <20261212103055.170862-2-tanure@linux.com>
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

The Amlogic T7 carries the G12A USB 2 PHY with different tuning values,
so it needs its own compatible.

On the T7 each port also has a small block of control registers that
take the port out of reset and select host mode. They are per port and
sit outside the PHY register range, so the T7 PHY takes them as a second
register range.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/phy/amlogic,g12a-usb2-phy.yaml   | 53 ++++++++++++++-----
 1 file changed, 40 insertions(+), 13 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
index 54058d2e6053..d80821ab8eab 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
@@ -16,9 +16,13 @@ properties:
       - amlogic,g12a-usb2-phy
       - amlogic,a1-usb2-phy
       - amlogic,s4-usb2-phy
+      - amlogic,t7-usb2-phy
 
   reg:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: PHY registers
+      - description: port control registers
 
   clocks:
     maxItems: 1
@@ -54,18 +58,31 @@ required:
   - reset-names
   - "#phy-cells"
 
-if:
-  properties:
-    compatible:
-      enum:
-        - amlogic,meson-a1-usb-ctrl
-
-then:
-  properties:
-    power-domains:
-      maxItems: 1
-  required:
-    - power-domains
+allOf:
+  - if:
+      properties:
+        compatible:
+          enum:
+            - amlogic,meson-a1-usb-ctrl
+    then:
+      properties:
+        power-domains:
+          maxItems: 1
+      required:
+        - power-domains
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,t7-usb2-phy
+    then:
+      properties:
+        reg:
+          minItems: 2
+    else:
+      properties:
+        reg:
+          maxItems: 1
 
 additionalProperties: false
 
@@ -80,3 +97,13 @@ examples:
           reset-names = "phy";
           #phy-cells = <0>;
     };
+  - |
+    phy@3c000 {
+          compatible = "amlogic,t7-usb2-phy";
+          reg = <0x3c000 0x2000>, <0x3a000 0x20>;
+          clocks = <&xtal>;
+          clock-names = "xtal";
+          resets = <&phy_reset>;
+          reset-names = "phy";
+          #phy-cells = <0>;
+    };
-- 
2.56.1

