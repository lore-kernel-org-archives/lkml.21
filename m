Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683213;
	b=gC5H7rMZzMqboC3ZFYWfLY9UZdg46OjZbMpQxXiQDYEnYWbLADcBI6EuFzASUzS314Zf
	 ePsFGACMJqavrPeyZxghe8s02PbuFj9A/rL+P9C2QwcTNjsc5o/RA+cFSFQHbqifWhs3b
	 eiAf1bc9gOIreT9pMWjeE6pVScJA70x5JrfW6Q8hHWw7iRyaXHkcRlTxqoSkBHYOi1tV0
	 wQEDidTSJB9gqTMD9rnJQLqKuD8kGzh0NYAw6ruk5JPdEfaZX/m6O4+74u3M7kkv5wNAW
	 JKPwcyl1lDP2aEdqKsXR303+Z5g+7GufRCLfXK7F5j4ve/oXp0kdtS+qjsf5ZVSHpVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pU4zeR9E8rnO0jm3Sj2NXvnZs4UuZlkBkC+lOHmhSrQ=;
	b=sz0ebUWtBUK/OXxpgDyL3+t/MjW1xiOa8o8nRkZZSOfZb2xLgbEtLTwZitzPpDNXL9pb
	 B5jsKKF7r52+G/QlFQEP1ulR8kjBXJ3IVhE7+cLxl7DdC2hYbF44npAfkrTGADMuts5he
	 ZB8UckkO5LAf8ftH2xhYVRg5POgcu9y0GWP1EzdXYpR1Hp2UfxFlTZtZz4/lJ7ZsOajfT
	 qLTDJWYYZlghyBbuJLJj8YKDThWz87dGr6aLSPFMeiA+cDNIn3/NOFocXHMIK58kUTpo7
	 XyE2Sq6HOH1z0pmFGi51ANsBw8CybEAUQ0QyAR5EMB7Rm+vwIncMspnsL/m+IqWC7OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zwiSMfFJ;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE800606A699
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:13:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE800606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zwiSMfFJ
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-95275a6db79so774122685a.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:13:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683211; x=1799288011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pU4zeR9E8rnO0jm3Sj2NXvnZs4UuZlkBkC+lOHmhSrQ=;
        b=zwiSMfFJbdlwzypc76l5LuVXqPv+Uo2NfVHf2CXc/BXp/Ay5RQWJSXDn7j+ZsetT4W
         NY5QbQ15v3ta80YonsuyMvCXnLfnvD0x2oB0pDa5EUX7CdnmqwB05z9AuxFRp8GYejMb
         YKNpHkEIfJYIwS+O5ZfqzeoESb/ehqeWHpaeiBtDvdGEChUqLd14y/krkOdh0fmsMS0N
         E0PiLp781awNFVuwcXH8kFtDMqYTfLd+QsNm4G7TeJHse4pdq7sMo0N0Zr4VCXscuivs
         Eyo1cYaxq2+tCKlx7fBIkkgpK9KB1LJER6VIX5sIOgZ/nf50Y2d8up7ATFdh+/lYXKvQ
         x8WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683211; x=1799288011;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pU4zeR9E8rnO0jm3Sj2NXvnZs4UuZlkBkC+lOHmhSrQ=;
        b=0T1VzSMP210FsKPjuo3wUf0yqL577kbvzRseeNqpmy2/Wt66BPZZ8llR6RQM6Hpde6
         lMG2CxIam4WIllOvEJZWfxamqaadpfpFUfONQvQjYnF2HRO477j8rnUgKXhpUHbL5Ijm
         m9WZEXq0ADw+1PMOUvkRzXEE7e2vrNJNHIw0qHfJNznHUsRIen0rQ+0iZ9jl6DpCBxCB
         wQEjizK4NjI5b445Ld7hoiTPhRTRkKbDj8BLjeBt8SbqgvcSgc1jOeqpLZJhTsgbm9KW
         TM0bynVKW5IjGfAIofC3Tdsvr9rfWo41UEDPOkMIxA7ksjvDDSwXGgVYXqYzhVOzDzpV
         SxCQ==
X-Forwarded-Encrypted: i=1; AL+hErFPA8qy0rhVE2gousPF6CxFZ3TVaHBAc1z7bVJjzaKUh8nQ8lHxFbegi6+pJVUzvdNT1p4r9+MQeL2jmeA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxeZij3XHWVcnmh1hjFzfsEv6+5XVSWM22v2e6FInCLle5LlLN
	6VfTyxR+Wst/E4L53mI5HO+tQRMFdSJYPlY3jaYJRLZDGhQI6Szbnq38
X-Gm-Gg: AZFdTZfdMAjjwpvFPjYJGx8R4a3XYp9BaE9MrVvUjaiRBZawKRPwk6dcMoWBwugcVKN
	ZNRCjfKe9nsmYAP+5iVtlOV3F1YDzyRcjucahT5IPIfEstoLzzgQgKYRoAUV9dYH/O2Y/HVhIvI
	Xj2HVvW0L5Z99Pwg4pJP6GMf8RndjY9gv0eyV2JLHxzNaDKPvz6XEnafWJAFfZPIbgml96FenHV
	J/7adCTnFtWvd+pgv0slIafiPwWJFJkieiSlUToiOaf7oVEzWDh9h3Hl2QjUmYC325LTHMpsj9M
	u8G+ul8KmiZg/ZwCgfSmweZBub0msdceuwViWV2glB16rFCZPrwPuSUVr72rzfekDuECFVPHL7q
	qj1hCO7ymNWBoIQ/dcG4X1rB5N0Ss0e0XA2FC3qTDiGXe2dTkNRhtYm8ApjHAZMKwHg6c3BKs4C
	XqlO94sATWXj0FLszPEnPK4qLE5KFTSsU4bgiRHYacjkiQOQsg0VonXOmiBvsyi3Sm+EBt+ppQK
	t8HX2t+jx7hm9nYXJAqa++Y+B5rU6qV1o5DGXqkS77zcq3TK5RD1XIWWK4aHIDmQ3Ve7+67oTWu
	xZpk0W/BjZpxleF0DTbxlIjl+GCVJtIcS0G6wu2z1OhepPbn5vX1rAOiF45dv738shNXJ3fRoH6
	3swsWPfz+lqG4fdUi4FXUY6ldVxKJMY7GcXVAF6dLCPDt32OQc5MeCwmdLeRUow==
X-Received: by 2002:a05:620a:1729:b0:964:5f62:3943 with SMTP id af79cd13be357-9645f623a76mr2178240585a.66.1798683210776;
        Wed, 30 Dec 2026 18:13:30 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42b27csm2681632085a.20.2026.12.30.18.13.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:13:30 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: sboyd@kernel.org,
	abelvesa@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	luka.gejak@linux.dev,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: spmi: Describe an SPMI bus on GPIOs
Date: Wed, 30 Dec 2026 21:13:23 -0500
Message-ID: <20261231021325.365078-2-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231021325.365078-1-trijalsaha2012@gmail.com>
References: <20261231021325.365078-1-trijalsaha2012@gmail.com>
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

On some Google Pixel phones, the host talks to the clock buffer of the
cellular modem over an SPMI bus that is wired to GPIOs. Add a binding
for such a bus.

The host cannot detect other masters, so the bus must not be shared
during a transfer.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../devicetree/bindings/spmi/spmi-gpio.yaml   | 76 +++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/spmi/spmi-gpio.yaml

diff --git a/Documentation/devicetree/bindings/spmi/spmi-gpio.yaml b/Documentation/devicetree/bindings/spmi/spmi-gpio.yaml
new file mode 100644
index 000000000000..77e8c75269a1
--- /dev/null
+++ b/Documentation/devicetree/bindings/spmi/spmi-gpio.yaml
@@ -0,0 +1,76 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/spmi/spmi-gpio.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SPMI bus on GPIOs
+
+maintainers:
+  - Luka Gejak <luka.gejak@linux.dev>
+  - Trijal Saha <trijalsaha2012@gmail.com>
+
+description:
+  An SPMI bus whose two lines are GPIOs of the host. The host does not check
+  whether another master uses the bus, so it needs exclusive access during a
+  transfer. If the bus is shared with a modem that uses it while it runs, only
+  use the bus while the modem is held in reset.
+
+properties:
+  $nodename:
+    pattern: "^spmi(-[0-9]+)?$"
+
+  compatible:
+    const: spmi-gpio
+
+  "#address-cells":
+    const: 2
+
+  "#size-cells":
+    const: 0
+
+  sclk-gpios:
+    maxItems: 1
+    description: Bidirectional clock line, released between transfers
+
+  sdata-gpios:
+    maxItems: 1
+    description: Bidirectional data line, released between transfers
+
+patternProperties:
+  "@[0-9a-f]$":
+    type: object
+    properties:
+      reg:
+        items:
+          - items:
+              - maximum: 15
+              - const: 0
+    required:
+      - reg
+
+required:
+  - compatible
+  - "#address-cells"
+  - "#size-cells"
+  - sclk-gpios
+  - sdata-gpios
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/spmi/spmi.h>
+
+    spmi {
+        compatible = "spmi-gpio";
+        #address-cells = <2>;
+        #size-cells = <0>;
+        sclk-gpios = <&gpa3 2 GPIO_ACTIVE_HIGH>;
+        sdata-gpios = <&gpa3 3 GPIO_ACTIVE_HIGH>;
+
+        child@5 {
+            reg = <5 SPMI_USID>;
+        };
+    };
-- 
2.98.0

