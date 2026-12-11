Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028762;
	b=3du1F/3mfJpS+eZxujno/MXtwL6YoKHnm8czOsmaRJiscBv553jzqqEitlEMLiGfBbNQ
	 T2xw5II2taJfiz7G26ZRO5HwZ4/QVi4GIh/BbVay0jGEcxptARB8QWSckrXdx0219fNuH
	 syyI6zmo5rFGyiSGTnMHG4+tp0ofe+AeNi0gUl0umiONqD0UGwfI2Vbue+Bxq85Ds/vYw
	 4IiK79m3N7jWIw9kkvk+ZWg9YuZH+Zv7sNKjgNOp7jMmqJOl7oZ8tq6Tk6NaPqK1+3CnZ
	 AdMbbg4NNlit721hRT3wDfZLjzlzjQpMB4Cqn3Cy+AKZTJzr85Tn8V0lz0TNcd63+lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5KAp+jYu1hf9EvixZ0XvVv2oxsUAAfAyKWYBGqYylpg=;
	b=0DbnCfNvod4Bs4R3mytoYl9xtV56XXAwLKjnpiXH3Y4EiQKF34mdXi7G+/maFMNaBI44
	 Cb6XTOKIBAXueGeRWbF7QEH4Add0p+FgoqrRai1OcVl4QuABF7gIYRMPoyY7My9L3JkET
	 PgJdBGl7FSVAN0mTPz+c3L1WMY7ahZ9JXnQ4ipCljJdmPKLd67j99XXaxCJXUyZlvXKFI
	 21aZFgWE0SDioC02QGxrgpdAyFgNDvbxz6VcSv+B5F8nJn4bIgMRbhhY/WV/Ja+vBC8vw
	 FSsE1RAbp0IuhxFM7RcHoA1Rq5tdcEoNrFQlxc41IM/Gctkk4H2GsuVA1tYuDNxC+rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UNbbBXnQ;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F6A606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F6A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UNbbBXnQ
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f49818eabfso3922265ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028761; x=1797633561; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5KAp+jYu1hf9EvixZ0XvVv2oxsUAAfAyKWYBGqYylpg=;
        b=UNbbBXnQzo8nwgR1BY11DgGK+0tjVJx6I29djCOlXC3g/bk9dnJgQfq15Figzlm+UP
         IQfIefBnrlEaIZlNsC/s3aSBPAgHMPM2AcKzs16BhLCA86GEIZBclNk7NzijkH3uZL53
         O+Ah+zosdgZp2O0Wj3RFU8AHRnqaO4etD/hrYdFrr8DbGsWoRZQGiCwBip2lzHh2zVQK
         q3yKvXU4Q3Lub3YakdK40PprfFzQAt3dyyO12pNIfztBygsuHmQXdAf+0PxdQMslx3yS
         pULhDIBfOvSDijhJ6adTWXIh2bC4JyuPJN7i6WP9w1G99kRm8EAAichLWYaSajOHHN8j
         tTSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028761; x=1797633561;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5KAp+jYu1hf9EvixZ0XvVv2oxsUAAfAyKWYBGqYylpg=;
        b=1mS9aj8fQA8/iA80WBuuhgdOuM70jvIFd3NM9d4cJ6cyWhqt/du6evbvJ0H3gpmlkw
         RK30MnPsozAaw09Prp6Jx27MJyIlkla1iogOniD0k0L5WP8Zl388lE0FARgWo8bWh/Jj
         y6EwIKYQin01iZOmjiIHyrbUJzzdK1XtRICeSZGWt81s39yGvKk9IWHNejpwgx958s0e
         vz0iATgZK4L1EXz42OSpVkI6HjUZCHMJfZAbybXfM0BFZrHSyAdN8ol51kjf5VSEYNfZ
         sHTj7P+LEdcID7Aw7lfuUiArPXLzzONPe7KNcGWcbAR8TdDEUhoYwtVPLzxKzZ0TU2Qn
         iVKw==
X-Forwarded-Encrypted: i=1; AL+hErGHzU38QJCepoqE8rRjpwMT0g6VSYqTK/MaBBni7v/1pKJb2NbWd5tMCJhvm6geo23u58vNyeC80P7+6Js=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXDLbQUkq7n6r0Uq9ELdBDR/WJzvd2LxNKm+oTfDi/hTd3Qhkh
	WaBXCtGrjxOc1V8eSDwZkIFZwUppiDxmOBTb+Fmqa+wmIONIMcFI2ww2
X-Gm-Gg: AZFdTZftmLYglDF49X1ZvaF5aHGad9FG70dzZMmQSKspWv8pBd17y84uvtLe+Htjp8H
	H4BTg3GSHT7NEdLzIfTeIjg0Ltes8n0EJLtMn4cyBdyQ7hTAaUFBvKnOJDNu9hTubACmWHoum/5
	CnRAZuixQJIONpU8zEKNmAmtuz6/FuUHXRbxzBx5grOEg1xMfhPYg91Am+fF3IIF3DngEm+SycJ
	GdmCLgtuXlICpB7r/VNySugzknhvcWZz4G91yjZwkbkHW+iY2lQeWqP4b043En7vSrishFVqBxF
	mwEG4TuDfCgkJaT419gjVzCBAiftVZLCK1+jSXMMmc4Uwa1J0phl6doDOHo+M9bc50FDQDv2viA
	EYpeE/aviy7pO3DdeqpUqzZPxPcKPXUj7dvpm99T5+vE96P3SSU8xf73d9wSrPmGyuMVIr9DGoS
	h9e05YtJsibNJ40ABLiXvWfeAB/CUpvoWq8O/nQFrKZgc8XyjzPkx86njEysn65A3zpz+RSzU+x
	e5ZOInPIAMRr/qC0uyQGdnQIz6Qco5FPyUFr5m287w75/gcUFKQ9rd90tP/yaw0iWPGPp/0kpc5
	QBiQiEstAzDFJ+yda4a2eJo3rLzKf/XaeSaQ8fr1G4Tp3Cg78kv3JIG0
X-Received: by 2002:a17:90b:57eb:b0:3b4:d4a3:3a47 with SMTP id 98e67ed59e1d1-3b8ba695635mr3679152a91.13.1797028761100;
        Fri, 11 Dec 2026 14:39:21 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm5537475a91.2.2026.12.11.14.39.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:39:20 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: linux-watchdog@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 1/4] dt-bindings: watchdog: hisilicon,hi3798cv200-wdt: Add HiSilicon STB watchdog
Date: Sat, 12 Dec 2026 06:38:44 +0800
Message-ID: <20261211223853.1543818-2-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211223853.1543818-1-mmyangfl@gmail.com>
References: <20261211223853.1543818-1-mmyangfl@gmail.com>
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

Add Device Tree binding schema for the watchdog controller found on
HiSilicon STB SoCs.

Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 .../watchdog/hisilicon,hi3798cv200-wdt.yaml   | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml

diff --git a/Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml b/Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml
new file mode 100644
index 000000000000..189eeeff9328
--- /dev/null
+++ b/Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml
@@ -0,0 +1,52 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/watchdog/hisilicon,hi3798cv200-wdt.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: HiSilicon STB SoC Watchdog
+
+maintainers:
+  - David Yang <mmyangfl@gmail.com>
+
+description:
+  HiSilicon STB SoCs integrate a watchdog device, which triggers an interrupt
+  after a configurable time period. If that interrupt has not been serviced when
+  the next interrupt would be triggered, the reset signal is asserted.
+
+allOf:
+  - $ref: watchdog.yaml#
+
+properties:
+  compatible:
+    const: hisilicon,hi3798cv200-wdt
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  clock-frequency:
+    description: Frequency of clock in Hz
+
+  interrupts:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/histb-clock.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    watchdog@8a2c000 {
+        compatible = "hisilicon,hi3798cv200-wdt";
+        reg = <0x8a2c000 0x1000>;
+        clocks = <&crg HISTB_OSC_CLK>;
+        interrupts = <GIC_SPI 29 IRQ_TYPE_LEVEL_HIGH>;
+    };
-- 
2.53.0

