Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954941;
	b=wVODgcM1TJMBbKwT6uoum0im7nG/xGsf/dAuXzxLRu4bjsMYV141V1Uhbodarw+gdrvM
	 1oUu/LLY7zA63m7kuWRf7GN7Z4mlU5xYWRifrA5Cf9Mo4lIUGG4S7vAfRlnp1TWtt0qpO
	 FhOMgMViEiOCKIbDT8CH2lgLVrPZcPr0zXi6MTmaxdye31X+uEDlTcyzWfql14Y1qkR53
	 olif6MklVZ+YqRTMSSCp1ef0k/gLIzpNjs70J0sckvqECp0Uz7pIhxDXR7JtoebF1ival
	 limZlwmhNwynCKwbmQ+0xfqTLruymZ84gmVGv21QQjhc5/JuRePWNPMeA84bissvSug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/fP78aflyyImgF4JF6HRwIvDwb57OkZdOsQRzDz4KOE=;
	b=bCNzJ+WIqaV8yNpq7q2h7bcujJydlBFbzhsblWNvkfB082vW0i9PYPV531VOgWU7MyWc
	 n37QPJck33n9mgMyN6ST8pc9vcLRcfCDLwubmkZkPhFDA8rxrPmTrY1XK0TeTezCvrzRJ
	 g23dl1YfIBP8odZ2e0Je4iQX4BToHbf47doPkgqU4I3s5IoALAWs2Qj9Ixo/Ieq4qXyPk
	 6y50TsAGRMn/V7I3PyA3gGJAqW/GonuM2LQmhU69mV2Kx5aiZSeh52LluJAJM3k/P7J1U
	 lCz7wgrqVm2T8rZpe+EJecScP2eAUt3KhjlOG+wHbPzSPFU4INTLWs5iyOyulrHlNXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ubKHogpB;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8A7606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD8A7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ubKHogpB
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso644513f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797954939; x=1798559739; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/fP78aflyyImgF4JF6HRwIvDwb57OkZdOsQRzDz4KOE=;
        b=ubKHogpBLVSW6MlR+DgVww3bUAacHQF/RF1rHGF5bRPKnXVWVWB9Ij1TP3bKWz31Lo
         +n2sfTH2QIrkJMri3NNX9DA5yH0zcfitOHtdRNvUGgMM09woya6eTceFID7b4/o6dgtY
         +q7CLgqSuPBDu2FirtlgxgCbymNP53rtCxpzCeJZgVoHZxsKHvSxWhjcLd57O2GyqZ1Q
         BBQrhYxB6CoaEOc0sf6e2OU81E0fJLjbINJM3moHbpB7X8J40n6nMTkPNJRqCaUgbY0m
         Aajzzsgt5o1uOPMTIjjl0G10t4ZKEX0r899HDqB5NKGaACn+ThGG2EVZQ+3d0lvtkSnX
         xfGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954939; x=1798559739;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/fP78aflyyImgF4JF6HRwIvDwb57OkZdOsQRzDz4KOE=;
        b=Pk444VPyesCu9gJAFxmkZON42XhNE1wYvtFHbJMOi/SAkNUXpyFeXu3G5J56NGyIYZ
         pqh9WFmsthvIfcxcjvU5boJSGkbHhxJdtjWrDVbRtRO5H/OzeurJd3pznLlSff16+dje
         Gh2CZAFUvWoT0CeYAwDd1HqxYKZqCbQx06yyQssqaIF2hVlRmJFMg8fridRXF2peXAf9
         vfED6iSRoTrd0FFVjt9N/dhgAXxyc1KMSuJpZbHjrS7OzrLqmJQ81zmoMQSvBQaqfLm5
         pxSIw1sBtLEWiYr2eKpo7mb2+7alg8DpoFd707rcKwCJH0YsEARD5C4t3PgIJnsk/2iw
         Kr6Q==
X-Forwarded-Encrypted: i=1; AL+hErEwoQS9HNW10KBdhhT/11ukPxYm329gptjtfPHff+qmzheb6iqNZ9gXqzhzYDPDkZxHgNv7VzvtyxI1EpA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLJjgDPd9kkdS4MK2krwE8xbohBWsBFD2mp8iCk5tl9gpRWoog
	u3GtX1/5DhaObTMKE1W2gpHNVSfjwhyud8tUc12N45dpiKMRYB+pT2I+4HiLAOzD
X-Gm-Gg: AZFdTZfxdpAns4UWpWBJCswSNyfkfV+7pRRrpVAeREp74ZEtcP5I/jXghsLVcrueApY
	n+mHkbrrNM2324i8IbMcvBWHdPKwS4w/9Rt2sR385WDzT5iQ+OlEX2XORh7GtAECSKOqF+D6FMZ
	95s9lqTFnpN7+uuN2/fYBOWwfphK5rKp6i/U+F2p3PYHm2+m9lfPVCayeLeNkty7HI2UKsVKkio
	joqGxE+uxn74i4hHUWy8E0H6EKJP7R7TtqBlWFAsEBpOkow+BaAPva5YbSBIUkx7zkY0Zg8PC+6
	Ag7fIe3w/zT3+t24DVEl0nHMbEKmQlXk8jnZmCdkBAxQc2Do7uR3rGuloNmB82zg5Ytj3lS3WIr
	Clp7K3HGo41Rg52eitdX0gRLMuQI9qa6Kr6CYV87y7lADdLFZO3A1crlVgRevdBnNSeNalDx/D/
	Y6Kk3mHP4Ofj4b8z8SDJAkhSJ6lq2YDq/5M6r1NB3yGeROpUAuaiCQisbJow9qjvjc59Xa5LfFY
	nz8txyP3Ss4zwvJOSa0a0RGQ6WjvNs8OCP9upL2v1BTdZgqid1+eLQzMVvEf7K0nL3ZTFkNbLGn
	CkCCZ2FOvglCFTEfsjz74UQ1qs8nZkNLKn7Cv2KsjOaxOlocMvqqmhVYoKUHW/wx6wSqya+k0U5
	zP9mDzawoDEUZSYlC907Lx6/49NB97xU8QtjH9OC5Q/h2/tQXe7e/ootwKvvm
X-Received: by 2002:a05:6000:471c:b0:4a7:b365:19df with SMTP id ffacd0b85a97d-4f00e0e021bmr5612280f8f.35.1797954938920;
        Tue, 22 Dec 2026 07:55:38 -0800 (PST)
Received: from salem.tailf58dcc.ts.net ([2a02:2f0d:d408:6400:2cfe:4331:e987:f2e4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19de514sm24022684f8f.35.2026.12.22.07.55.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:55:38 -0800 (PST)
From: Lorena Tanase <tanaselorena3@gmail.com>
To: sre@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	daniel.baluta@nxp.com,
	Lorena Tanase <tanaselorena3@gmail.com>
Subject: [PATCH] dt-bindings: power: reset: Convert Axxia reset to DT schema
Date: Tue, 22 Dec 2026 17:57:56 +0200
Message-ID: <20261222155756.17593-1-tanaselorena3@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Convert the LSI Axxia AXM55xx reset binding from txt to
DT schema.

Signed-off-by: Lorena Tanase <tanaselorena3@gmail.com>
---
 .../bindings/power/reset/axxia-reset.txt      | 20 -----------
 .../power/reset/lsi,axm55xx-reset.yaml        | 33 +++++++++++++++++++
 2 files changed, 33 insertions(+), 20 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/power/reset/axxia-reset.txt
 create mode 100644 Documentation/devicetree/bindings/power/reset/lsi,axm55xx-reset.yaml

diff --git a/Documentation/devicetree/bindings/power/reset/axxia-reset.txt b/Documentation/devicetree/bindings/power/reset/axxia-reset.txt
deleted file mode 100644
index 47e720d249d2..000000000000
--- a/Documentation/devicetree/bindings/power/reset/axxia-reset.txt
+++ /dev/null
@@ -1,20 +0,0 @@
-Axxia Restart Driver
-
-This driver can do reset of the Axxia SoC. It uses the registers in the syscon
-block to initiate a chip reset.
-
-Required Properties:
-  -compatible: "lsi,axm55xx-reset"
-  -syscon: phandle to the syscon node.
-
-Example:
-
-	syscon: syscon@2010030000 {
-		compatible = "lsi,axxia-syscon", "syscon";
-		reg = <0x20 0x10030000 0 0x2000>;
-	};
-
-	reset: reset@2010031000 {
-		compatible = "lsi,axm55xx-reset";
-		syscon = <&syscon>;
-	};
diff --git a/Documentation/devicetree/bindings/power/reset/lsi,axm55xx-reset.yaml b/Documentation/devicetree/bindings/power/reset/lsi,axm55xx-reset.yaml
new file mode 100644
index 000000000000..93851b6bd313
--- /dev/null
+++ b/Documentation/devicetree/bindings/power/reset/lsi,axm55xx-reset.yaml
@@ -0,0 +1,33 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/power/reset/lsi,axm55xx-reset.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: LSI Axxia AXM55xx SoC Reset
+
+description: Reset controller for the Axxia SoC.
+
+maintainers:
+  - Lorena Tanase <tanaselorena3@gmail.com>
+
+properties:
+  compatible:
+    const: lsi,axm55xx-reset
+
+  syscon:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: Phandle to the syscon node.
+
+required:
+  - compatible
+  - syscon
+
+additionalProperties: false
+
+examples:
+  - |
+    reset {
+        compatible = "lsi,axm55xx-reset";
+        syscon = <&syscon>;
+    };
-- 
2.43.0

