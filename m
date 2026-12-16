Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414243;
	b=Hf948OcNBUlRnMRPvIJl2FaLSTF+2khBinbaIebQM2Z3MIIUND0eky61V3/JElY/B0ls
	 Rj01jJSy4xIRWAc3ELSOJ0coR9R5fqnydNVSUPUSFJn8rIFmq70flUngG4ETVHBqrwi5Z
	 7tuz9B3nntKPTOm/o18GGcGFy0qcOfGf86zdjPHtQhRQDWFxkTMRbODbZOOSjO9kZZu8/
	 2GJG73ROpTyxLYvfcdIxjIEvvPQ5l7aIAcmbxK3odJex8B/bD7/QU3/VwVgGNvjGNLMRQ
	 KertDbDOXbBrxO2mv6pdxSLsmA8MP7um2COuEXNg/3oy2yKVu+wu50q3Y/l/ZTq6AVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=lLpbPrw5URDl6NZaYdJcWgbljmCoWOYHnkFLE4kze+o=;
	b=dSffUfIPykVPFzm6cKOMksm+48BR1n92hICcRP3tXWGzyDMD8USyiCgfZYlJn7l7q9dX
	 pKVNW+2C59rfzUUhybw1BXB0W1V+boEKU4FWm/cJGWqQ2L7btykdX+guILv5D9MM5dbH9
	 kCuasmnba87fkMou0obh6oqjEWx5klS+d1u+Dkg8YeFTkcp/PyxAxBKleSqddqn6bBS3k
	 xWgFXgOABEP76cU+Z46CkIxjF/yCOe2whLLyjtvivjY8Nbk3BYyZ8ns7Yzh1NB2cFpJMM
	 gR1NGduoo8OVaUChHbQQhzcucKmLUh/7TP1pv4UQlg8yEtZ4ip13t6x89KtbBor3afw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vamshigajjela.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YIzC7nxY;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF41C606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF41C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vamshigajjela.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YIzC7nxY
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-864cf42b571so1344865a34.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:44:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797414242; x=1798019042; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lLpbPrw5URDl6NZaYdJcWgbljmCoWOYHnkFLE4kze+o=;
        b=YIzC7nxYNKccW5dpf1g6PdSJm9EhKPZYCJWv1RM6/1Maxe9EZZI3ExFC7poEX2RT5Q
         kdcTyjBE2DioHaGHFHToR5t0rwSWGGsgachN/eWG8PEu2hq5ENYmXGpcnAlxQUxt0nQN
         eKsBY6FO0EXL/912l091xRZOwA9fNvURtBE6WmfqNzIs9o7em2v5HntpzlcZ86DtclyV
         atPlYaUPK14eJDSlspvbztPkSBvtHrBjbXncp7Xwy2p5da7+AkIdNbOAim1uj5PERgjT
         Wvs7irGwcHu6K1MIXyw5Z5pruNl/bLdoXEMME+ofyOPVln4+qWhigrKTmCnF/8bCSCz6
         /pjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414242; x=1798019042;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lLpbPrw5URDl6NZaYdJcWgbljmCoWOYHnkFLE4kze+o=;
        b=tZk/YZStVt2vYg4iURpkh3kmLGCN5bR25jKP7VG/P1eldaX+VLfrDj6Um+LuiYtv42
         53/RccElA9fP9vPDnWS48VjQ0Nfm5mbZ+EavT74gxHO4QpczsX1Easp+m02wZ93qyYZC
         AzrdSItXOCqzz6iza95QH4P6ZswBVwBgFvCQJf+UnctCAIcArcnfVUPFTwQk4SOjDmzO
         3sVscF1/pcwK3p3SQGP+TV7v6X6Ut0Gf8TYyvXCLcmvV7xdaeemeyhWjRIERw8DHM4Ep
         wFfa+yU0F5M34ASiF51bHAnVYk7NNyQkSjMlDyRFX5ytj1iDmh+yOkuud5v35lgkjLLK
         4rig==
X-Forwarded-Encrypted: i=1; AL+hErHpHVHL1GRSOj65YV+NuoW/nVntzn9kKpXyT9/9d9VSGwAM0PtDy5lvxO1Tn6II/5eDz6FyVnm3iPW9QU0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxvs1xgmerkHlu31Pg60QBS6pPeEJXqWr2XfUlTWZs8GOdaQjR
	L3DgyBfdHhsXCDyPrE7u96xrhoG6fs6qbIO3cLUsvF5AsZuM0vmPjEme0e9nFGNFg/fRRizY/pd
	9+WL0aSoHIWn75XevvHmU4qjV0GXXBAUcsA==
X-Received: from jabeh26.prod.google.com ([2002:a05:6638:299a:b0:61f:f104:408])
 (user=vamshigajjela job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:a78b:10b0:71b:c012:423a with SMTP id 006d021491bc7-71f6d8563f8mr1182797eaf.84.1797414241539;
 Wed, 16 Dec 2026 01:44:01 -0800 (PST)
Date: Wed, 16 Dec 2026 15:11:42 +0530
In-Reply-To: <20261216094143.440240-1-vamshigajjela@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216094143.440240-1-vamshigajjela@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216094143.440240-2-vamshigajjela@google.com>
Subject: [PATCH v3 1/2] dt-bindings: spmi: Add Google LGA SPMI controller
From: Vamshi Gajjela <vamshigajjela@google.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Doug Anderson <dianders@chromium.org>, 
	"=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?=" <u.kleine-koenig@baylibre.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Peter Griffin <peter.griffin@linaro.org>, 
	"=?UTF-8?q?Andr=C3=A9=20Draszik?=" <andre.draszik@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Jim Wylder <jwylder@google.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	google-soc@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Vamshi Gajjela <vamshigajjela@google.com>
Content-Type: text/plain; charset="UTF-8"

Document the device tree bindings for the SmartDV Technologies MIPI SPMI
master controller integrated in Google Tensor SoCs starting with the G5
generation (codename: laguna, canonically written as "lga").

Signed-off-by: Vamshi Gajjela <vamshigajjela@google.com>
---
Changes in v3 (dropped Krzysztof's Reviewed-by for re-review):
- Make "resets" optional (not required): Tensor G5 has two instances of
  this controller IP: one exposes a reset line to the AP, while the
  other has its reset managed internally by firmware. In v2 I had focused
  on the AP-reset-exposed instance when marking "resets" required.
- Add optional "interrupts" and "power-domains" properties.
- Update example node to spmi@3a1b0000 (reg = <0x3a1b0000 0x200>) and
  include interrupts, clocks, resets, and power-domains.
- Also list google,lga-spmi.yaml under "GOOGLE TENSOR SoC SUPPORT" in
  MAINTAINERS while keeping "SMARTDV SPMI CONTROLLER DRIVER".

 .../bindings/spmi/google,lga-spmi.yaml        | 68 +++++++++++++++++++
 MAINTAINERS                                   |  7 ++
 2 files changed, 75 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml

diff --git a/Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml b/Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml
new file mode 100644
index 000000000000..8098f79eb777
--- /dev/null
+++ b/Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml
@@ -0,0 +1,68 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/spmi/google,lga-spmi.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Google Tensor G5 (Laguna) SmartDV SPMI Controller
+
+maintainers:
+  - Vamshi Gajjela <vamshigajjela@google.com>
+
+description:
+  SmartDV Technologies MIPI System Power Management Interface (SPMI) master
+  controller integrated in Google Tensor SoCs starting with the G5 generation
+  (laguna / lga), supporting MIPI SPMI Specification versions 1.0 and 2.0.
+
+allOf:
+  - $ref: spmi.yaml#
+
+properties:
+  compatible:
+    const: google,lga-spmi
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  resets:
+    description:
+      Controller reset line. Optional for instances whose reset is managed
+      internally by firmware rather than exposed to the AP.
+    maxItems: 1
+
+  power-domains:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/spmi/spmi.h>
+
+    spmi@3a1b0000 {
+        compatible = "google,lga-spmi";
+        reg = <0x3a1b0000 0x200>;
+        interrupts = <GIC_SPI 0 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&spmi_clk>;
+        resets = <&spmi_rst>;
+        power-domains = <&spmi_pd>;
+        #address-cells = <2>;
+        #size-cells = <0>;
+
+        pmic@f {
+            reg = <0xf SPMI_USID>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index eaeb60c1e1c2..68d515a382d0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11161,6 +11161,7 @@ C:	irc://irc.oftc.net/pixel6-kernel-dev
 F:	Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
 F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
 F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu-intr-gen.yaml
+F:	Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml
 F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
 F:	arch/arm64/boot/dts/exynos/google/
 F:	drivers/clk/samsung/clk-gs101.c
@@ -25243,6 +25244,12 @@ T:	git https://github.com/cschaufler/smack-next.git
 F:	Documentation/admin-guide/LSM/Smack.rst
 F:	security/smack/
 
+SMARTDV SPMI CONTROLLER DRIVER
+M:	Vamshi Gajjela <vamshigajjela@google.com>
+L:	linux-kernel@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml
+
 SMBDIRECT (RDMA Stream Transport with Read/Write-Offload, MS-SMBD)
 M:	Steve French <smfrench@gmail.com>
 M:	Steve French <sfrench@samba.org>
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

