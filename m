Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798660281;
	b=YAX2RtAHYHoH7LglCEvqtNkSYKQzP1U3G0ZaDO/kCSZn7D8oF95hjpdWyJuh2KIWvyfM
	 i47z2Qq1q5JSHJxaqkCfoJFG24jwGWBWzni0uETjfW3YcmIDJm1L3wLvlvVpSbN5/KMpf
	 R8MVi5uNs4/32eWimj05G9CklagR0VoAHF4Nu4Y7KSiKFE216wImqdaHZFdOpsA32PnVI
	 lAFezRizKM0NxDkIFg7kpXUiIyNCE5gnybLlyusxa3UpaxWLBKaO2hmARkOu1B2N1+9Ci
	 Jm9oQF6g/AmaBRqVjyxDF8ciGKM1kg9ImgXvguqk+e3asK29qRNKIWNPdYLpoXZG66A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660281;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xZhFL7ORFer+S8A9UlIOydKcd864NUjboW82to1u8K0=;
	b=jXpdEU0k4MjpPPLZTtJ+DvyR9rD4j8ZJ9fJgtiJNQn/qbIcjP3AqXUX5z1y4eY2Q6sJs
	 VEoXKdGlBFV+ZuajEq+QefrECF4AOokbcQgMeG0IVMdtycIrJ7Y1CGelUOi0QSNLfBaPP
	 hrC7AcBfqsXbOf7FboX2VEzcx8vc1b9TsB6ea/NEn5VbpBV/WI5AzeYU8opIYUSsMfOcz
	 McMJr20ZU0vvuROB/H1Tj036+ELr2/fF9/QHCPU/9jDAA1zIcvG4H5lZRyQ1hley3gr0K
	 B1esw70GLAL/QIbj5bUwPZCSp1A/eBVGUr5pHZplOdjUEKwYT0/EZIvY8fuOXS70ZxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OxhqnWEf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985A5606A68A;
	Wed, 30 Dec 2026 19:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OxhqnWEf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798660281;
	b=Dr95pY9+sfdMtRKyjP/CyMIB+Ic9I27sbLd84/inK3TxbRnbFfbeg4XK07MFXP7wTf0C
	 69vic9/RJOX7kp6b9RvN8EAPEafdNo7l6DluisRAUK+TUWj7iIiUqpXWRXVGFsOAGUR4q
	 6CoxoUK4jxWhPFK9Oocr8zMoT4XLcB2bIxbXXNaKuXG1BF14oQZUvZQXEbacQt3aeVCna
	 0Wv4ocmFd9VPhYyqP33SvvAgqXfuCcikN7cCN6r2n6hGZSi+5Ijhn1zsW6t8ii3duczZR
	 GgMpeICSbmCRgUTz0O7CrxZVoLwxFFTvf6Obf6fFbKzzdgAz8Dhe/pHzXG4sU9RoGnw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798660281;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xZhFL7ORFer+S8A9UlIOydKcd864NUjboW82to1u8K0=;
	b=sSo9PXezvYnROMUzeZQKBo89fJsow9KyfIfzEUU8ppc8u5VehHEJj8sjCaoNAwHdmeTw
	 VxF6tA0AAQ4ioBz4X7qQpovcYx2bqvNcopBL8eNUsSyoNiBZxUlAwUtKMU+ffpM3UC+qN
	 mUB096jratMoUgp4sCkrl6Ypz3rEuc7IK+qw9APb/g5y1YaqkPp8xcGNz+ttNu0MjkFJF
	 NRSSmbm1C/5IxqM4o6eOhTqvXg6V7UpUJuu+WM6miqgPEA36DYdEsZK0L3hxS6ytGMn8b
	 RM0gFw2G4UaJ/rdQa4RUus/7FXEOMTEp1+sdme+gE3Ev/1VnVm1TL2+gQgBzVsqNaCQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A920A1F000DA;
	Wed, 30 Dec 2026 19:51:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660281;
	bh=xZhFL7ORFer+S8A9UlIOydKcd864NUjboW82to1u8K0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OxhqnWEfPLI0nu3PMJEhfU5Fkc3+BdJf/7QTPHB9kMKj6/qG5bdSueMldpHqaNt8l
	 PT29l8QtTYikSHIWIRUYV1NbTtAv2Jwmd+4BYCj9it0a5XLhvxj5lp9zYdIFQNH52H
	 tKht0Pp5aCvSBq0H7TuNJs6uYesMjfoJbhh98VyKl4xJKtzOO14JuFh9JDuzXtAYCH
	 W5gKc56P/Y2HsG0kQD5PM4WlvarJMWbEjAgBqSk7GRlET0meJDJfrjSrpMhBUXAQaB
	 YYKz886YGlp28W/4m4NcihIjwYcLDEZjluuSfZTKXzOyULeHbO7rc2BmrVonRN/mem
	 DGwM3Afnw/seA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 31BAB58C44;
	Wed, 30 Dec 2026 19:51:20 +0000 (UTC)
From: Vladlen Grachev via B4 Relay <devnull+webholt.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 19:50:17 +0000
Subject: [PATCH 1/4] dt-bindings: display: panel: Add Samsung S6E3FA3 and
 S6E3FA5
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
Message-Id: <20261230-op3t-panel-v1-1-86800fa5ea80@gmail.com>
References: <20261230-op3t-panel-v1-0-86800fa5ea80@gmail.com>
In-Reply-To: <20261230-op3t-panel-v1-0-86800fa5ea80@gmail.com>
To: Vladlen Grachev <webholt@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798660278; l=2572;
 i=webholt@gmail.com; s=20261029; h=from:subject:message-id;
 bh=DueptHAY6iHQKuEmoazh3pNaanoECPj1DqNxtelsXfs=;
 b=nYMstxzxnu3rspDP7ADFUrpYJ2/rb+TKcNwqHY1JSGD8vkyWEqj/WnpaZm5B7Z7u5RI/Fr5ug
 3A4/kJsjtyDA611I5/3H4In4NuLNEBfGvaeJDKGsBOJMC3FjJvei7eK
X-Developer-Key: i=webholt@gmail.com; a=ed25519;
 pk=8kq937AiLEx3pRQ9J+BUXm28cQqT4RyMTPY5dyb04kc=
X-Endpoint-Received: by B4 Relay for webholt@gmail.com/20261029 with
 auth_id=1356
X-Original-From: Vladlen Grachev <webholt@gmail.com>
Reply-To: webholt@gmail.com
Content-Transfer-Encoding: 7bit

From: Vladlen Grachev <webholt@gmail.com>

Add a binding for the 1080x1920 AMOLED command mode DSI panels with the
Samsung S6E3FA3 and S6E3FA5 display controllers. The OnePlus 3 uses the
S6E3FA3, the OnePlus 3T was made with either of them, and the OnePlus 5
uses the S6E3FA5. In the vendor device tree of the OnePlus 3 and 3T,
both panels use the same supplies, GPIOs and timings. Only the init
sequence is different.

The model names of the panels themselves are not known, so the
compatibles name the controllers.

Signed-off-by: Vladlen Grachev <webholt@gmail.com>
---
 .../bindings/display/panel/samsung,s6e3fa5.yaml    | 72 ++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/samsung,s6e3fa5.yaml b/Documentation/devicetree/bindings/display/panel/samsung,s6e3fa5.yaml
new file mode 100644
index 000000000000..fa0fc77205ef
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/panel/samsung,s6e3fa5.yaml
@@ -0,0 +1,72 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/panel/samsung,s6e3fa5.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Samsung S6E3FA3 and S6E3FA5 AMOLED DSI panels
+
+maintainers:
+  - Vladlen Grachev <webholt@gmail.com>
+
+description:
+  1080x1920 AMOLED command mode DSI panels driven by the Samsung S6E3FA3
+  or S6E3FA5 display driver IC, as used in the OnePlus 3, OnePlus 3T and
+  OnePlus 5.
+
+allOf:
+  - $ref: panel-common.yaml#
+
+properties:
+  compatible:
+    enum:
+      - samsung,s6e3fa3
+      - samsung,s6e3fa5
+
+  reg:
+    maxItems: 1
+
+  vddio-supply:
+    description: I/O supply
+
+  vdda-supply:
+    description: Analog supply
+
+required:
+  - compatible
+  - reg
+  - vddio-supply
+  - vdda-supply
+  - enable-gpios
+  - reset-gpios
+  - port
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    dsi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        panel@0 {
+            compatible = "samsung,s6e3fa5";
+            reg = <0>;
+
+            vddio-supply = <&vreg_l18a_3p3>;
+            vdda-supply = <&vreg_s5a_2p15>;
+
+            enable-gpios = <&tlmm 26 GPIO_ACTIVE_HIGH>;
+            reset-gpios = <&tlmm 8 GPIO_ACTIVE_LOW>;
+
+            port {
+                panel_in: endpoint {
+                    remote-endpoint = <&mdss_dsi0_out>;
+                };
+            };
+        };
+    };
+
+...

-- 
2.56.1


