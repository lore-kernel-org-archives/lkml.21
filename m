Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097620;
	b=xfCTn3ADiuwmT6sdOOxG6fat71OVkIJeEGpKYs7vYEkJgW0cKM7ShxzyET8i/QIdhOuW
	 SH3KFrewXKOlfvu2OERb35mfatWaiBOIDGCEsfAlGcShtlSUd3GR8NQ+LGa8DAEWBCwXA
	 +BB/SlhGf9Wu28PBhxs3L4AlHiFegVUplfg0BEL8ReLroxbSKG0CHLp2UaWBXo5SZNcT9
	 KzUehxpORo4quBU0VcJHY1hv9sYgUWVP2/QmwjZbq/RL7GUTOoDg+6M5Q57b/Lmuzy1Mn
	 zxwGwmdAP86hRTCxTt90fP2BqvWDiLcG6jt2/5td4VE6XrLwHWJ7zibGnjQ6XcNKWjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GtnmjCXr+Ips6/QfJKCzxlXppa6EL7qT7pYK/Ne1Jr8=;
	b=Zo8U4DPbPxCh/WwYnuFwHnkxqY8Rc4CRWtIO3QMSOiyq0lMB6+nHKU+azlW/wKpJYhg2
	 tu7kw7lYC/X/9EyytIMWOAjo0iiktRY/uKB9LuGdH4GdeITIe+Ku9/bt8T9SL6Q5hbXNu
	 gMluKmhO+RAIzfHe1E/wmpNqns6UQZntwODiP8Dkea6zrfaubcyShJl6aET1VyBSsEvxq
	 e2egqAnrFT/UhuC0q/mefcRA/9FpeIMK5fBVah3xJSCXXzeR/qaEPFkzspy++wy46SgUr
	 f5Z5Sc2zB5lc2b5m7sVLdZdZpzQLR99YpsMrNXOIeF2tAyHum+FraPs9ettVh9wZr+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0OOk1+N;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4968A606A326
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4968A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0OOk1+N
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2894266eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097619; x=1798702419; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GtnmjCXr+Ips6/QfJKCzxlXppa6EL7qT7pYK/Ne1Jr8=;
        b=S0OOk1+NUhqD9O0MCTO3VUzrF9e2jFVHO+79dTNAaTJ3Ki4P8HfRNb4h57knfeaFa/
         X1CvujQunxhj25bYm1oI8CMa2E05ykYlmBagfqA73wow68jgCim5Gwi0iljE3qiS6frg
         kHnwvmWpVbPHkCnMKRoCq7rpsr59uzXX7JkMTaN3aKM1Dh3LPlWmme4jGRaI9q2wuHhr
         PJxcl+OU4jqYyF0firsZYQHxM6ZTLhz3jZuHh35swo54ffs/BgrQROGbpWxXLBKnbK4B
         64obpdAEO4U3t+Mh6jLjH3JwfCKIToJkgih2F76JYjPB/gJRKp8ZtUTD2NDwLGQ57aF1
         z7tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097619; x=1798702419;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GtnmjCXr+Ips6/QfJKCzxlXppa6EL7qT7pYK/Ne1Jr8=;
        b=k1oGNmycnF4nwCoOWnUUV+P3I0+B3fkglX/8F5VhBTIKZQP0/lT1i68CmxikP3eaNr
         t+oSGj4tlburNZFMj0RSr1qJqITLpfsULB7b0NtQKHb88fCaHeDJ3xw2A5s4qK14Y++I
         kL36MHsnZtXq6oVqzO+K6j936BzRzDnvL1mSX6AMAmUHg/eolvEKTQrs7RxHgz8Y3VYu
         YGih/ghhh7C6ywjQZQtVZ2Vbl8MxDLQRfNX/X/Md4gFYYu4BYQMbF0ZBLNPJqipTtLMu
         mBRGyPNmyCvm9j/D0A9U61vuprsJ+n4C3JECudlnRvZyql3rY8tocrrk/HHzJNaKUXNV
         XV+g==
X-Forwarded-Encrypted: i=1; AL+hErGncufJNhUmEeE3VLJrU2Zfdg68SVxcqNvTIJFMZryUeHMtFVz84SlLny8vcvzf/7FAcVF+ETD8/uxh0HQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHop2L9dBUthPAp8KZZQnjVdNfvNI5n9mEOWUMkCeoKONClmrkn
	zC06UfIAgbOiBpvj2jYxESmMyzICl19KW+J4Gp49I4CjIEUBZk/Tgyav
X-Gm-Gg: AZFdTZcu6UaaiBZHvVlNp40R9PaYq1YktF3Vr49NyxlxHTyqNlbUI+2CD+yXXTiqWcT
	WSLxiayI4juURg8xwgzerGNrjNNJplf1EDl3X9VKHO/WlSXo7oRllURm7kX4WViClNPvz+bQJzW
	WzBKCvnarNgMi9Z/6kAmO6ItgO3HkUaDTrK6bJBFJUvwBf3zEoTGswXf2yxWDjmgJIZnJCb1KR9
	5VtPpY9YpXFT7uCA6UWoPYu4OFmEMnOsVHJuekrDuSmSY5LJNtqGm1LzDMghEFRKBTTE3F7m6qB
	kfiIxpLH+YQWHpaFXgSfeO0GlHzVQbZozzGoRI3lGtI2z/rLZmlZX2Y7oqZuV5H/YdmLA9/7M9m
	3eK0wkzhkup2ryQmOVkc29uffIiUrtl3URfGUGOlU1P6y7vGP5SZa0ViF36oLU1c6Uw6JAM0YwJ
	pDRFavEy/SEYeekxAMjVdHYGrUafuzNLIROuxmQVDL8ksHkG5JdDtYnx40ncXk9u3qBObDbL3O2
	/d95lftO6y7mC6eL7cYFF08L82SP7SMcBLeXqEh/+uSaGgx84QgFyKBKPdly7US3SXTA8ISt67N
	pgHMA4TLbmjeHx2V8kgGx54d/cwaHczE2Fo0j6t0CI09al4ZXbe9N9x80ejy1mHAqm0100YEu7Z
	Onb9XD9I0CuQdPhc58oGu9mq3jW+evC4TxkZrY+JhTW1teKdajznfsivPkZqXCJaOHQ==
X-Received: by 2002:a05:7300:8196:b0:38a:5525:9f9b with SMTP id 5a478bee46e88-38b278cf02cmr11379192eec.20.1798097619184;
        Wed, 23 Dec 2026 23:33:39 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.33.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:33:38 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 1/7] dt-bindings: mfd: brcm,bcm6846-pmc: Add BCM47622
Date: Thu, 24 Dec 2026 15:32:53 +0800
Message-ID: <20261224073316.285601-2-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224073316.285601-1-hjf3108@gmail.com>
References: <20261224073316.285601-1-hjf3108@gmail.com>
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

The BCM47622 has the same PMC3 Power Management Bus as the BCM6846.

Add its compatibles, and BCM47622 specific data.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 .../bindings/mfd/brcm,bcm6846-pmc.yaml        | 35 ++++++++++++++-----
 MAINTAINERS                                   |  3 ++
 include/dt-bindings/clock/brcm,bcm47622-pmb.h |  8 +++++
 include/dt-bindings/power/brcm,bcm47622-pmb.h |  8 +++++
 include/dt-bindings/reset/brcm,bcm47622-pmb.h |  8 +++++
 5 files changed, 53 insertions(+), 9 deletions(-)
 create mode 100644 include/dt-bindings/clock/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/power/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/reset/brcm,bcm47622-pmb.h

diff --git a/Documentation/devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml b/Documentation/devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml
index eb01797f8262..fbeea0a01e17 100644
--- a/Documentation/devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml
+++ b/Documentation/devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/mfd/brcm,bcm6846-pmc.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Broadcom BCM6846 Power Management Controller
+title: Broadcom BCM6846 and BCM47622 Power Management Controller
 
 maintainers:
   - Linus Walleij <linusw@kernel.org>
@@ -18,7 +18,9 @@ description:
 properties:
   compatible:
     items:
-      - const: brcm,bcm6846-pmc
+      - enum:
+          - brcm,bcm47622-pmc
+          - brcm,bcm6846-pmc
       - const: simple-mfd
 
   ranges:
@@ -46,7 +48,9 @@ patternProperties:
 
     properties:
       compatible:
-        const: brcm,bcm6846-pmb
+        enum:
+          - brcm,bcm47622-pmb
+          - brcm,bcm6846-pmb
 
       reg:
         maxItems: 1
@@ -74,13 +78,18 @@ patternProperties:
           resources required for system operation. CPU and PLL blocks use different
           register layouts and are outside the scope of this provider.
 
+          BCM47622 domain IDs are in dt-bindings/power/brcm,bcm47622-pmb.h:
+            BCM47622_PD_CRYPTO: SPU crypto engine (bus 0, device 1, one zone)
+
         properties:
           compatible:
-            const: brcm,bcm6846-pmb-power
+            enum:
+              - brcm,bcm47622-pmb-power
+              - brcm,bcm6846-pmb-power
 
           '#power-domain-cells':
             const: 1
-            description: Power domain ID from dt-bindings/power/brcm,bcm6846-pmb.h
+            description: Power domain ID from dt-bindings/power/brcm,<soc>-pmb.h
 
         required:
           - compatible
@@ -97,10 +106,14 @@ patternProperties:
           are defined in dt-bindings/clock/brcm,bcm6846-pmb.h.
           The PLLs and crystal output use a 50 MHz reference clock.
           Zone clocks require their associated blocks to be powered.
+          On BCM47622, only the PVTMON acquisition clock is provided, with
+          its index defined in dt-bindings/clock/brcm,bcm47622-pmb.h.
 
         properties:
           compatible:
-            const: brcm,bcm6846-pmb-clock
+            enum:
+              - brcm,bcm47622-pmb-clock
+              - brcm,bcm6846-pmb-clock
 
           clocks:
             maxItems: 1
@@ -130,11 +143,13 @@ patternProperties:
 
         properties:
           compatible:
-            const: brcm,bcm6846-pmb-reset
+            enum:
+              - brcm,bcm47622-pmb-reset
+              - brcm,bcm6846-pmb-reset
 
           '#reset-cells':
             const: 1
-            description: Reset group ID from dt-bindings/reset/brcm,bcm6846-pmb.h
+            description: Reset group ID from dt-bindings/reset/brcm,<soc>-pmb.h
 
         required:
           - compatible
@@ -155,7 +170,9 @@ patternProperties:
 
         properties:
           compatible:
-            const: brcm,bcm6846-pmb-pvtmon
+            enum:
+              - brcm,bcm47622-pmb-pvtmon
+              - brcm,bcm6846-pmb-pvtmon
 
           clocks:
             maxItems: 1
diff --git a/MAINTAINERS b/MAINTAINERS
index acaf7ac989b7..5c61a65f0645 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5465,8 +5465,11 @@ F:	drivers/hwmon/bcm_pmb_pvtmon.c
 F:	drivers/mfd/bcmbca_pmc3_pmb.c
 F:	drivers/pmdomain/bcm/bcmbca-pmb.c
 F:	drivers/reset/reset-bcmbca-pmb.c
+F:	include/dt-bindings/clock/brcm,bcm47622-pmb.h
 F:	include/dt-bindings/clock/brcm,bcm6846-pmb.h
+F:	include/dt-bindings/power/brcm,bcm47622-pmb.h
 F:	include/dt-bindings/power/brcm,bcm6846-pmb.h
+F:	include/dt-bindings/reset/brcm,bcm47622-pmb.h
 F:	include/dt-bindings/reset/brcm,bcm6846-pmb.h
 F:	include/linux/mfd/bcmbca-pmb.h
 
diff --git a/include/dt-bindings/clock/brcm,bcm47622-pmb.h b/include/dt-bindings/clock/brcm,bcm47622-pmb.h
new file mode 100644
index 000000000000..53eece780500
--- /dev/null
+++ b/include/dt-bindings/clock/brcm,bcm47622-pmb.h
@@ -0,0 +1,8 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+#ifndef _DT_BINDINGS_CLOCK_BRCM_BCM47622_PMB_H
+#define _DT_BINDINGS_CLOCK_BRCM_BCM47622_PMB_H
+
+/* PVTMON acquisition clock */
+#define BCM47622_CLK_PVTMON	0
+
+#endif
diff --git a/include/dt-bindings/power/brcm,bcm47622-pmb.h b/include/dt-bindings/power/brcm,bcm47622-pmb.h
new file mode 100644
index 000000000000..62ca88f27b37
--- /dev/null
+++ b/include/dt-bindings/power/brcm,bcm47622-pmb.h
@@ -0,0 +1,8 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+#ifndef _DT_BINDINGS_POWER_BRCM_BCM47622_PMB_H
+#define _DT_BINDINGS_POWER_BRCM_BCM47622_PMB_H
+
+/* SPU crypto accelerator (bus 0, device 1, one zone) */
+#define BCM47622_PD_CRYPTO	0
+
+#endif
diff --git a/include/dt-bindings/reset/brcm,bcm47622-pmb.h b/include/dt-bindings/reset/brcm,bcm47622-pmb.h
new file mode 100644
index 000000000000..4d53f16b564c
--- /dev/null
+++ b/include/dt-bindings/reset/brcm,bcm47622-pmb.h
@@ -0,0 +1,8 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+#ifndef _DT_BINDINGS_RESET_BRCM_BCM47622_PMB_H
+#define _DT_BINDINGS_RESET_BRCM_BCM47622_PMB_H
+
+/* Process, voltage and temperature monitor analog acquisition reset. */
+#define BCM47622_RESET_PVTMON	0
+
+#endif
-- 
2.53.0

