Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355751;
	b=LdcALTjeZENyp0GumBYvCqioeuZQNugR71v7W5kom++/RO1+AoApLNNvP0IX6wtuuikn
	 PYOCtczYvHMBw7Moa3YWi9/CzAxpOtPT7gA2wDqL5xq3h8MUgJyy8qlX0bASi3fUObOIZ
	 +JL7JQ0US24DwaOh5gVHIBv63+ZCbIec8aNrSQiwgrZrwQqBAO9ZZ7E575aSdndnAUEld
	 sEFpzQpeO3XDZsXXTGFx3nldBCz9r+4yeovcAc6ducVDMeOEw9B2lVo9AfpIAV5ZhDn9z
	 8mc/KfMO4nWIBOK7OV2VsJoMnryNR6AdnJ39UHbzDHzc8SIU1tUkmzVns/22s7cZUIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
	b=xvdrxF5NNqFGUbuTiEk+eA6zeCY5SBTs/AwWPCIoTQDGFNWl6jR+ilAfbFMsco04t5S9
	 mK4VRfRd2Vpww3FkxLZL38+x6Ibm4baOGm6m8SBVuUC7zNdbF4+4f/FA3/Oj3llLAkyoH
	 IybK3whLDrkBqi4iOZTVKA403wSceg+eP6uvB7X+0Sx9Qo45U/9+GbMiiWZJjB6DbpfEl
	 W3Fbb1KtRirSYXC+gx2aXLNH62Hq1YPqpSt9p0J4DH6XKZx+P/0A9AYx+svhssEHdXxj9
	 TbsK4pfRDIJszimkPXpOqd/xWUZZDHj5rzd3CqdxbwQ6Cyz6RfPFCgmFWYvXlMgY07g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lch004ES;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5EA8606A68A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 07:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5EA8606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lch004ES
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so31883735e9.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 23:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798355749; x=1798960549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=lch004ESHOk1IRZHRgEpX+CME1y0aGz91k5Se6soph+sGTtmzRVvLU1B6Gdatk24KN
         SP1DKC79oQVaoJBZWc7WePe+lUmNC9jEgyG4Amw1PzlXZPm7BJeUAedEG8Rn+zKLCPf8
         +ndogKsRkdUiKtdK/GCO+MRDI9Kjb0haTht4+9pQPz48UQH+SiCJPB/Ebx1VzpybNb9e
         153EidGttL9KStdnkBXLbDgZxU5hRki047diSa7Mzoi1PtOA3rxnjAJQvw/d2bYmR/eC
         tcK6yZzs1DY+y6AsgM7Vd8P7w+rV5/jpgtKFYvVrgYqnyUgjreYJvcRapTlF/NRz8s2C
         iYSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798355749; x=1798960549;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=enXgJ+TWKFr/t/PnkRy3ZgzKKaU0fMBapQ+qnS+y2g+bveYyssyFpWNyX1mo8L13M5
         lGUKRJKWFOcO65l/oHIOVxtPil9bfWmGyxxlDHyUzJO1aI8mLOMFPas/IIDPYmNsAUw0
         MiJxeg6tDiwWlNbOpDfdn9i1SHhgzsRaVGbDeVHG/RQc/aNMSPBBqzf5hkIALv/dab7m
         C5WEwbOteiEh58fqTveGcP6pxIGvmezDJ8VLSgG0lnIczejCcAQ2j5oFfTCxdgpBdkWi
         Z1qKfgUMdsKdJ70MRW+pPkq5LQVMh6nrXja+Igizaxg+KJAzWkEa24DGusZdlnLnTMKu
         pDXg==
X-Forwarded-Encrypted: i=1; AL+hErGWhZ9C7gD8bO06aaD4XHVLo9oOyIlpcLmTJZMTzMjcwrQvfAPl2TUep+FfiJUeLqx592KtxXueJD2BSBU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+NG0naTFq22KfgMlBDrSEOvKGavyfbU95DQHH20nzat+k1W9v
	dluv+eO7VaTZlemTAR8U4bDJvWsU1YqknIUqF+GR8iugoGhZNzU/sAc6fyJBAlbS
X-Gm-Gg: AZFdTZfvhnoSOT6zqvLL9RWl326sjwzM8QRRZmmC3Cn0OoOITrdm+UUGhIn3yWj3bwC
	zS45ytyWE3erN0Ye9zPfsln2O4Y3jOnrZmqKrI+s3PVlVKYrBl7IG/1y+Z+nP6caR9dnLMulh31
	hB20uB61wrRioR4cdba9/rJ1FLngKZ5aq4IZ0HzP2QUWKWuhkl2OiAlwd/oWbwXl725B2AXZ2J2
	4GmRv0xMmrb9bFD0OG5okNv+37Z6HGnjHYK43WJwmiPMLtLPN9vuexg2DIJZGwQ8bn6VgALmTuf
	pQJtpRQB8Y0INN9uRQKk0z63oIxOCZzOQrQ3iQuSX6OjHYkQEw5oohUHFGYYgQyhcX3zJ736yYL
	z//IHxQFvcjnGQrbxkqK3otW4HXOxECJo0E/45UvouMlZANI/4vDE9Ot5kI7Yts2qDriSujuUN7
	NR59TQap/yGD6SxKac2wmJ+6zAhXBvOCmES1cfioc1BFVekNUbuW/Kj2in2GyWphrbeM3rBOHnz
	Z04OonHQNzZS7vb4Uk98sHipCHmEwC8l9h/u1rCL5cJbAJ5TUTuViUKslAkXUBsLge61SchPLsu
	kkJs+OyPXQrr0Msm5QBhp35B/ll9xVGH6peeP2LVcr6kzVTV1zwFSn3T/i67piml1We1WwXc0gQ
	GkIMj/gQq+a3nxICqoiEeY+f768IxjhgC8OB0B+MVj/2K
X-Received: by 2002:a05:600c:4747:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bdcf8c089emr267157965e9.34.1798355749130;
        Sat, 26 Dec 2026 23:15:49 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm346374725e9.0.2026.12.26.23.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:15:48 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v10 2/7] dt-bindings: display: panel: add LG SW43103
Date: Sun, 27 Dec 2026 08:15:39 +0100
Message-Id: <20261227071544.11513-3-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227071544.11513-1-rofikcoga@gmail.com>
References: <20261227071544.11513-1-rofikcoga@gmail.com>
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

Document the SW43103 FHD+ AMOLED panel used by the LG V60. The panel
uses DSI command mode with DSC and DCS backlight control.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
---
 .../bindings/display/panel/lg,sw43103.yaml    | 67 +++++++++++++++++++
 MAINTAINERS                                   |  5 ++
 2 files changed, 72 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml

diff --git a/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml b/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
new file mode 100644
index 0000000000000..971547c48bd6f
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
@@ -0,0 +1,67 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/panel/lg,sw43103.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: LG SW43103 1080x2460 DSI cmd mode panel
+
+maintainers:
+  - Abdur Rofik <rofikcoga@gmail.com>
+
+description:
+  The SW43103 is a 1080x2460 command-mode AMOLED panel used by LG V60 (timelm).
+  It uses Display Stream Compression (DSC) over a 4-lane MIPI DSI interface.
+
+allOf:
+  - $ref: panel-common.yaml#
+
+properties:
+  compatible:
+    const: lg,sw43103
+
+  reg:
+    maxItems: 1
+
+  port: true
+  vddi-supply: true
+  vpnl-supply: true
+  reset-gpios: true
+  enable-gpios: true
+
+required:
+  - compatible
+  - reg
+  - vddi-supply
+  - vpnl-supply
+  - reset-gpios
+  - port
+
+additionalProperties: false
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
+            compatible = "lg,sw43103";
+            reg = <0>;
+
+            vddi-supply = <&vreg_l14a_1p8>;
+            vpnl-supply = <&vreg_l11c_3p0>;
+
+            reset-gpios = <&tlmm 75 GPIO_ACTIVE_LOW>;
+            enable-gpios = <&pm8150l_gpios 4 GPIO_ACTIVE_HIGH>;
+
+            port {
+                endpoint {
+                    remote-endpoint = <&mdss_dsi0_out>;
+                };
+            };
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa26..3b8ba73aa2bca 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15209,6 +15209,11 @@ F:	Documentation/ABI/testing/sysfs-platform-lg-laptop
 F:	Documentation/admin-guide/laptops/lg-laptop.rst
 F:	drivers/platform/x86/lg-laptop.c
 
+LG SW43103 PANEL DRIVER
+M:	Abdur Rofik <rofikcoga@gmail.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
+
 LG2160 MEDIA DRIVER
 M:	Michael Krufky <mkrufky@linuxtv.org>
 L:	linux-media@vger.kernel.org
-- 
2.39.5

