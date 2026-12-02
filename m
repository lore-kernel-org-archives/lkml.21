Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214257;
	b=O4fLMF7eryvk3qYshmfJyXxmi69fKECq0IK4RmVucqcE4pW264IAvqBof/utc0J8icaP
	 vrqzUnyEijOEg4Nasrb1y51xeAjLHoyDgijAm4g85pKBaue6WgkoulaCNIcOB8PWheqet
	 4V/auco/o5Y3sDF1mvvyGjVezOszDfLu+tDWYkf9EiXc+7I2tsHc/4aYT7vtmKou4aNnP
	 DMpFhl6A41+WWwaWRTSgHK7jyStJHVl3pCNX9GjkZCSWag7ns0KUtavqTCnO5/q0znJtv
	 GReqvkXyRmDxjxIRtiju8mGoUUHFo4JEiE7D+1urHzlTbsmfIIeRi2viQ6m30cYacLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214257;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Wsg3BjglTLTmRLGyC57EsYH3YV9hlJeE0KAaIAYSe7U=;
	b=LR3V8Wwy92GMOVOPlcl7nhU1YgRoIEnrxAc4xaB/ImFyaAxfXMxa3uTEN04JSWf+ofY5
	 vvdCh/q+k6w86cEftOrbKMiwV/+xAojVp1Z14sCr0GF8fx5ALWDG1a84a2mQaqBpTaEwR
	 dQqh9ETrJwlzvOLWwP4ijIl1amc/RF2qZNYq5oI1FIC+5woxWS0Ox9veq+INcOCU/w20m
	 aWjqjR93aT3bthqmmixbI/CI3QZIxrqVnTfmkkh6lRuxsJYmOFk4Lj5OzX/8HIfdZVBOI
	 5fFVuPqalT7MllGysVe4Wz+e7jzThzTIXStXI4hCNidIEVYCqqHKJpfNjrnI+GvXHKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lQ1dnw4s;
	arc=none smtp.remote-ip=91.218.175.236
Received: from mta0.migadu.com (out-236.mta0.migadu.com [91.218.175.236])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA3E606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:24:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CA3E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lQ1dnw4s
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fy4214U4nEGoGa3smWlKi7CUDB4S9Rd1+HeWfT3oEV4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796214255; v=1; x=1796819055;
 b=lQ1dnw4svLCRPxJO7ObCM3/rN08ilrEXCOsJ7KIzKAcmIWzGj+cSDPPXHcpOobrMqmaihmbE
 Yicbjy4BMSZ26Ol5q9WBQmBW2nvp03zb8Ljdwp/4pzPfpmrziKb6/2krPtxhlHR2/XN3d2LPyQB
 Fa0A+S4oWTqe5lRA6sY6pKXw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3fe4dc39515dca09;
	Wed, 02 Dec 2026 12:24:14 +0000
X-Mizu-Trace-ID: 3fe4dc39515dca09
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 12:24:09 +0000
From: Akhilesh Patil <akhilesh.patil@linux.dev>
To: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, maxwell@maxwelld.cc,
	u.kleine-koenig@baylibre.com
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, akhileshpatilvnit@gmail.com,
	akhilesh@ee.iitb.ac.in
Subject: [PATCH v2 1/2] dt-bindings: iio: chemical: Add aosong acd10
Message-ID: <45372cd111b6f23539227e6b568fd807a0b7cd91.1796211342.git.akhilesh.patil@linux.dev>
References: <cover.1796211342.git.akhilesh.patil@linux.dev>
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
In-Reply-To: <cover.1796211342.git.akhilesh.patil@linux.dev>

Add bindings for acd10 CO2 sensor. This sensor has UART serial interface
with 1200 baudrate and can measure CO2 concentrations in the range of 400
to 5000 ppm.

Signed-off-by: Akhilesh Patil <akhilesh.patil@linux.dev>
---
 .../bindings/iio/chemical/aosong,acd10.yaml   | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml

diff --git a/Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml b/Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
new file mode 100644
index 000000000000..bd6bad01550f
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
@@ -0,0 +1,34 @@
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
+
+additionalProperties: false
+
+examples:
+  - |
+    serial {
+        co2-sensor {
+            compatible = "aosong,acd10";
+        };
+    };
+...
-- 
2.47.3

