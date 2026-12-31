Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683359;
	b=ezBIjGXmvEyktJlQ2LrRnVs4aOTNS/FpjrMpQ4qu4nmeQTepW8TrCtyybaBpXt9yj0sF
	 zxY5VMBdLmA+rxs/Ckg2zdnhBTeETOrOdw6NjGta38kChVmb8IvlBY6Sko9oXRnStKEZW
	 e7KVhvhUYfTCSCgS8XW3FS2/M/4jU/1hPA2n0I2pAh9qbBx8laBkhZxCG3Aug3L9fvPIW
	 JdTpV/VG5H+mBgrWFsLlaEozpUo0Fs8uccOlB+oyOKUbSIuj/nfgETUhQb0y8xSOtiAk5
	 KeDBkkWFTaWrSY0zs64/pPFDpAy7T7TVktPGqZdgMxfGgBPS2wlJdK9nnhN6FdWcIAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o6fC23j9nu3jYiz/uQiY8a6Mqa6PC0hPozQLdOiRcxk=;
	b=SCnLDo3UbJEEq3wSYGlfTxTS1ptr55g9FbYvOVTF5yPkw/qRIYKF8D5Qkw2yEiA8siNm
	 DiE/KRpZc9JUYxbnDLNHhR1wc7D8EVplz0S33d9iZ4jPCIuqKlrKhzTjarHGPfNu9kaFG
	 hAYhq1l/kUiLSP4t5LwJDftjdp51MO4pZq9wigJuKFX7Zs7NMwzM5vdksn6YXR90TuRx2
	 t5oD6rKaNDZl+g66JM+FLfRnT4qb+9YTwj0KJH6xUzDYuGV/r0ISUCMv8ZaCT32zA4LHk
	 /k8By3Jy+QEJnSiAzCU1qnliVLlnsw47KxDimBxlek9KA2AEjcVFB2wEWex7eynDu2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SOXsOI/L";
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B566606A693
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B566606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOXsOI/L
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-560203069c7so89721781cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683358; x=1799288158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o6fC23j9nu3jYiz/uQiY8a6Mqa6PC0hPozQLdOiRcxk=;
        b=SOXsOI/Ly4TODDQ4YZRaBaAWd3qi7uYFn3uNimGtU0ZE8cfW/Hm9Lsty2tgsoX/7WR
         azKsUpqs2sRsNmCrjteaV8i601ccfKXrrXyxfJF8+sm7TtAZ8qn14Hc1wAIFsr7uVIg3
         RMZPgOCj9V8WtnYo/PRdvaKWb8ayUOPc2+5qvgnOsZGW5hDo3cCGggGbzzmFNxCPIpYJ
         Rc+iosxKqm4uLEIz/BIz/MlZq+eD3kuCMlgKJe6Q+jADaJjq/MaHrs97N8qDneV/KkYY
         Ja8wdHV5lz+0Se28pdPuczzojVZ99pPjEbgCXbvYndLzaUQgjaUlzZ9t3ceqKpgmbtkZ
         RNJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683358; x=1799288158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o6fC23j9nu3jYiz/uQiY8a6Mqa6PC0hPozQLdOiRcxk=;
        b=WpBElyenCN7yCgA/8gIhkwTKf8+kdAT1cglZueAeD895fzD+U4oOO1PVtyj2xznz5Q
         yZ4LrGbNaVaKssl3eKcFc/ZBURBFH5knfrW0B7uqyYcvigD/5GDnhQ2qgoH9Nfvz/Q0t
         aATUzcqZKwRc8gwCEQi+gPr/eP5QPBYhE64CiWa0hAUVFA0skM8qFOmIqhBtL4lvClTI
         r+GdoyIIaflvEw3tx/k+dxpoE2CDJK1jXEjz4uq6G5XugNzeWq/1JY3OOixbhVqWJL9P
         9cd3nupuxNFB271nd+ouZ0eTLOtyn4a/X6Z8HwQasf53i2Iju6itorn0f49m+fJfkSe4
         Jh1Q==
X-Forwarded-Encrypted: i=1; AL+hErFE3UW39dQpvr4G8V06wUGPJm8JFOmEbNIj1YvGpEw1IyKHL90aymN2/3Cf4/puL3W/ExOA9aj9z+9CYfs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP714/oWOrkWb2LEpo846jUXc3enw66UT0+mjGoFmgFW4ArnB2
	agEdtUjApb2C9TSckQDbtcLCdjbMKR3iNPcN3bDfHYp6gtOuU7NbHD0u
X-Gm-Gg: AZFdTZdHl/YyKtAxpJrW2j9nZ/2fARHBhKEOIh15/0rD9XtQJ/TMknDvvcwHmTTLxbR
	nrSyJyHjLDDmeNHjT8tD4qB8Qp8CDXfY4gSwkrgK5O0ccOcUcwJka14ZL2f3ywOXTDZQRCLAOPD
	i09ex/RAYiVTdFHZPqS3DalcWKuoBlCJ2pwHm4+A+DzPFC2Bi/XpnzTmP38xhEo3vTSOWJDkcrE
	7fp/ciGLYa5rjfoyqNGrcQWThkRdJJ49FGoc8+nL4yZuH6VdKskOePeFq58QgO885KTPqyNIOlb
	c/TefR60Lyp9a68o8SmNq/2rVH6eHX/V/LgHEqVxpxH2Q13i14XnHO7OpvO1PJf9q6TyQVLZG6X
	ArCCO6vZOEOoto2piSuCm4dMMwYnIms+rj0wKY+88XS7w8edrdgeOZH3O8hF64ECesCS7q0HsAd
	eBvHD74O5HdZlKdDPIQM3ThT073+LxPvuWDfTBlyxLcp691JsbZgtRrP25kCVRcww9Nx3WefYLb
	rQ5izxd2y2blLXNj2I9txi86IioZChzLWh3tpNsxvg+HM3iAcWXDj7CuMVFS2I7dD1dX2Fc3T9u
	ikKRvA11EmRhM/bbEqw7dOfDGMTAPvR05KWzJrazzuD/8DfC8p/6IdCqyTkfiNsQkKwSudv8u46
	BRITh+8x+LeXoXMripUrulk2G1u8FGy7Pp6XP/jVpz2eM2i/GYy//x4L4aFEu
X-Received: by 2002:ac8:5d09:0:b0:560:7d48:a58b with SMTP id d75a77b69052e-5608f3d4bd3mr508545851cf.4.1798683358191;
        Wed, 30 Dec 2026 18:15:58 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5609110ba1esm208872751cf.26.2026.12.30.18.15.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:15:57 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: brgl@kernel.org
Cc: krzk@kernel.org,
	s.nawrocki@samsung.com,
	cw00.choi@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	luka.gejak@linux.dev,
	linux-pm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] dt-bindings: clock: Describe the Samsung S5910 clock buffer
Date: Wed, 30 Dec 2026 21:15:47 -0500
Message-ID: <20261231021553.365721-2-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231021553.365721-1-trijalsaha2012@gmail.com>
References: <20261231021553.365721-1-trijalsaha2012@gmail.com>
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

The S5910 buffers the reference clock of the Exynos modem, and draws
power from the battery even when the modem is off. Describe it, so that
the host can put it into low power mode at shutdown and take it out of
this mode before the modem starts.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/clock/samsung,s5910.yaml         | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/samsung,s5910.yaml

diff --git a/Documentation/devicetree/bindings/clock/samsung,s5910.yaml b/Documentation/devicetree/bindings/clock/samsung,s5910.yaml
new file mode 100644
index 000000000000..48ecea5c54eb
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/samsung,s5910.yaml
@@ -0,0 +1,45 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/samsung,s5910.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Samsung S5910 clock buffer
+
+maintainers:
+  - Luka Gejak <luka.gejak@linux.dev>
+  - Trijal Saha <trijalsaha2012@gmail.com>
+
+description:
+  The S5910 is an SPMI device that buffers the reference clock of a Samsung
+  Exynos modem. The host configures the buffer while the modem is in reset. It
+  puts the buffer of a modem 5300 or 5400 into a low power mode at shutdown, and
+  that of a modem 5400 has to leave this mode before the resets of the modem
+  are released.
+
+properties:
+  compatible:
+    const: samsung,s5910
+
+  reg:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/spmi/spmi.h>
+
+    spmi {
+        #address-cells = <2>;
+        #size-cells = <0>;
+
+        clock-buffer@5 {
+            compatible = "samsung,s5910";
+            reg = <5 SPMI_USID>;
+        };
+    };
-- 
2.98.0

