Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828449;
	b=ghs/9FwF+8RvumskjbDXJliysljgn7tGElzyoFYbp+OCF7bmocFVpIsWJOutf49VnQwj
	 njJdfjMSQTt/FLTVN3xH9a0YHXSHrqYNkWGms3EZVwzNmalnJsIl4adFZilSbUL4dTE4d
	 hNeGMuAoi3z9tq0ayU5TnhHxGhXlKk0DGqOQB+j1F46yMDwkwGnicYSjjWKr7FG37wxbV
	 siOaYJ2xgx2m8wOUimIeQoYRytKbVEYHpdAIWDls5WGv1bShmIH6Q5E2hgTACfo3qFGHS
	 zYz+AqmnsgzRiBrMmHR0BYbS2WJ8OgUPFb8sn6hyIXJ7ER7LfAuNXBpxKm6tWgjzIMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828449;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZL7bax4bUckBskAyCiNSd5nbVAlE7q0I8dAyhXIpJbA=;
	b=AlXJKMq4Jv9O3ko3PVGHKRKgJ+L5VYCnJf0/UT7YkBUogm8P/nFKG34Mt005hjWvtYT1
	 TiTOlqe2ilcFT3ypbr9ph9cHcEddBlaq7cse+tvYhFCsWdIDrqEWiqD5IJIBN7kN33plU
	 bK3E1Zw1H1eJn8Lqrk3q96nNOhPR5myr+nrv/pO1OreHN9p3DT3DXqjU0qqWXzHmD9AT/
	 KaFPrd+CkohSaiFvUzVnVVq85IhCo4vlNuc5drNkDRUcmpM+HhfEWv1e7vmgGDlsVoSf7
	 chTV0wKM8wPfJpf1A21oBqguHiq6Sgy4Z2pC0KVnf+O7ppSp+Mp+a3pn8L1k/rWOZpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FiIRc4ze;
	arc=none smtp.remote-ip=95.215.58.197
Received: from mta1.migadu.com (out-197.mta1.migadu.com [95.215.58.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D149A606A33D
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D149A606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FiIRc4ze
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=srLFlQAIz9LqrxsYAwaAw1U6yXNIjyK1ngAiUf0d4UM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797828446; v=1; x=1798433246;
 b=FiIRc4zevMKTMhNgYfdGIQKReB3yj2qcGulLfhMqHOmB5XBXikPAZ4Qi/3hq6Y/J3eRZHfyK
 k356QqXalEDg1CsT9PVkReUn4JuL6nGPemvSD0bX6iNi1OVeDCaiLq2NAhPS1zak5uN5FvJBktT
 yvvF3Vgx8Gk+QDiqXI1CYlWE=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4e0ff85ea7ecd91e;
	Mon, 21 Dec 2026 04:47:26 +0000
X-Mizu-Trace-ID: 4e0ff85ea7ecd91e
X-Migadu-Flow: FLOW_OUT
Date: Mon, 21 Dec 2026 04:47:17 +0000
From: Akhilesh Patil <akhilesh.patil@linux.dev>
To: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, u.kleine-koenig@baylibre.com,
	siratul.islam@linux.dev, maxwell@maxwelld.cc
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, akhileshpatilvnit@gmail.com,
	akhilesh@ee.iitb.ac.in
Subject: [PATCH v5 1/2] dt-bindings: iio: chemical: Add aosong acd10
Message-ID: <7a740caba51bce5a6015d679829b993fe5ed047c.1797825470.git.akhilesh.patil@linux.dev>
References: <cover.1797825470.git.akhilesh.patil@linux.dev>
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
In-Reply-To: <cover.1797825470.git.akhilesh.patil@linux.dev>

Add bindings for acd10 CO2 sensor. This sensor has UART serial interface
with 1200 baudrate and can measure CO2 concentrations in the range of 400
to 5000 ppm.

Signed-off-by: Akhilesh Patil <akhilesh.patil@linux.dev>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 .../bindings/iio/chemical/aosong,acd10.yaml   | 37 +++++++++++++++++++
 MAINTAINERS                                   |  5 +++
 2 files changed, 42 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml

diff --git a/Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml b/Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
new file mode 100644
index 000000000000..ae80ef1ee3c8
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
@@ -0,0 +1,37 @@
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
+  It provides serial interface over UART communication with fixed baud rate
+  of 1200.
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
index e8f06145fb54..3c8018002a72 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3743,6 +3743,11 @@ S:	Supported
 W:	http://www.akm.com/
 F:	drivers/iio/magnetometer/ak8974.c
 
+AOSONG ACD10 CARBON DIOXIDE SENSOR DRIVER
+M:	Akhilesh Patil <akhilesh.patil@linux.dev>
+S:	Maintained
+F:	Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
+
 AOSONG AGS02MA TVOC SENSOR DRIVER
 M:	Anshul Dalal <anshulusr@gmail.com>
 L:	linux-iio@vger.kernel.org
-- 
2.47.3

