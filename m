Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962364;
	b=coePjz4Q/Rgvp2msdjL02kP4nCX+5RlP8yz2RWBi7OUp4eopp5IwdGtlMmw2ToC4n+wx
	 JObT05NvpKnSSO9GuTOlxny8MFbz1li9WlK2Nb4+ntYsHYKsAdGAt1I8Tn7Czzy8ghvnA
	 guY5faOpHiG4Bs7LQUjvWHsOuyCBt2wDiseFY4GLXkJrsY3tfxWdbA4ch0pngYn+FVnIU
	 5oUd7Zf+kZqn+Na0KPrddFRMaIVVVFUYqU2TyHwWGZdE8Z0WOxWw04I7VoapxuR3OPQS6
	 uppFEk95kdJnMkF3N8+2Ja6TrUKaAIIt5vmMDCo3ATupuQCf9ODWX0ijz6CoJj3mgww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962364;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MpwOjC9SSUz6ZrSgQQ5i3lvfuhIiIUK1VzUQV5iV+cc=;
	b=dOHHqGqO4T+9T6DiXcVQXd02p/5V5aJHiUZC6yj4UJypGRrwD3AUXtzxJ7wDTSOCqG8c
	 4oZ5dpbrabjnStypH+Wn7g9aJJlbohrCgQnJ9Jr9Di9nXhm5WK4xnkiuY5ORAClgxIF+h
	 p/Ntj+hvR2y99mjjmfxExPysalLihHWV4EbGHIOUb7T70fIyv1C73wRMW5SAVVqeeNXlV
	 o+JVVL4wnLOqqhs+VTe7RyYwTql09cpWtJ9aQZD4ZgY2uJ0r3WrolxDvWJ9CXgjhXX2Qf
	 0+mrYnIo/1ooXz8o0Or11W/dXHPa1MSbChxSxwxGiIebecMO6MS6mpYrHNv+LBNnEWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XUR9Zovj;
	arc=none smtp.remote-ip=95.215.58.220
Received: from mta1.migadu.com (out-220.mta1.migadu.com [95.215.58.220])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D97606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85D97606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XUR9Zovj
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PTXvNexmXR2LULLL6kn29zqAoFHmhdB3a5Hn+zHr4p4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796962360; v=1; x=1797567160;
 b=XUR9ZovjtjvV/3XGs8wB1TYB5IsrdBwVVUnzZgRGNh+IJmOxayzG7JPwetm+kBLSuEz52oVW
 VqiQ0MluUsWdY0LocfywVwzlmBHioWME0MMlmeWSTUp6YQ+QV6C27KfuAvO2amYMcGMnRDZ1M82
 pkaeu0pEN6T2KOQZXEw99g8w=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c1ef477e848f9c91;
	Fri, 11 Dec 2026 04:12:39 +0000
X-Mizu-Trace-ID: c1ef477e848f9c91
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 04:12:31 +0000
From: Akhilesh Patil <akhilesh.patil@linux.dev>
To: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, siratul.islam@linux.dev,
	maxwell@maxwelld.cc, u.kleine-koenig@baylibre.com
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, akhileshpatilvnit@gmail.com,
	akhilesh@ee.iitb.ac.in
Subject: [PATCH v3 1/2] dt-bindings: iio: chemical: Add aosong acd10
Message-ID: <aacf4b0bcbf9aa91dc6b7348dead329503052c6b.1796958812.git.akhilesh.patil@linux.dev>
References: <cover.1796958811.git.akhilesh.patil@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1796958811.git.akhilesh.patil@linux.dev>

Add bindings for acd10 CO2 sensor. This sensor has UART serial interface
with 1200 baudrate and can measure CO2 concentrations in the range of 400
to 5000 ppm.

Signed-off-by: Akhilesh Patil <akhilesh.patil@linux.dev>
---
 .../bindings/iio/chemical/aosong,acd10.yaml   | 36 +++++++++++++++++++
 MAINTAINERS                                   |  6 ++++
 2 files changed, 42 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml

diff --git a/Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml b/Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
new file mode 100644
index 000000000000..fd7b762cbb0d
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
@@ -0,0 +1,36 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/chemical/aosong,acd10.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: aosong acd10 carbon dioxide sensor
+
+maintainers:
+  - Akhilesh Patil <akhilesh.patil@linux.dev>
+
+description:
+  aosong acd10 is NDIR CO2 sensor with measurement range of 400 to 5000 ppm.
+  It provides serial interface over UART communication with fixed baud rate of 1200.
+
+properties:
+  compatible:
+    const: aosong,acd10
+
+  vcc-supply: true
+
+required:
+  - compatible
+  - vcc-supply
+
+additionalProperties: false
+
+examples:
+  - |
+    serial {
+        co2-sensor {
+            compatible = "aosong,acd10";
+            vcc-supply = <&vcc_5v0>;
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index e8f06145fb54..18da72d2064b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3743,6 +3743,12 @@ S:	Supported
 W:	http://www.akm.com/
 F:	drivers/iio/magnetometer/ak8974.c
 
+AOSONG ACD10 CARBON DIOXIDE SENSOR DRIVER
+M:	Akhilesh Patil <akhilesh.patil@linux.dev>
+L:	linux-iio@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
+
 AOSONG AGS02MA TVOC SENSOR DRIVER
 M:	Anshul Dalal <anshulusr@gmail.com>
 L:	linux-iio@vger.kernel.org
-- 
2.47.3

