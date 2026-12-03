Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317019;
	b=Zql3pifUYcZn/qOEP+t6k7vWlpUAI8R9KOxCOTCJktMr4PU/WCO3X1Bgjj2LhPpoULrW
	 ayqKNIbSHcaiwSOO/r5GuDRYu5OatiZvx97BdcR52J1V7GAQTFe25bi3uQK3+KxrgO3u5
	 1fUk8bK4en4VAZUlV0cpvJz1+spFp+NV9G6djfpOR7hsQPEo2O6Mi3dj8sZHE8SpnTDpb
	 qjxr25prXcbFyRY2dBncHcrNPg/bFOINmbVkxtv/GoJ3JNldEA1hU0tcmNH0m5b0RLIea
	 XvmvjS7bfBQLJrvGRs7HzPxYvRj3WStprzr8ycPnnlGQZtyr0lK4OH+q4X4/Bnr3eoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VqtHjJ/5mT8Jjnp7/Ht95u6mbWnT1xISQtMg3fhDueQ=;
	b=EQkYovJCgKKYyuCJ3oEgXToGRRu4P0pgTp9f0PROgzSmysBhPjwNQdZXdDUZNPo8Sh1e
	 NFMIRnCMVhSCHgvwiqlXmVN72xznIdJvBo+qvwjT6LqBwR3yANCH/7XhO7loIjoFxfh6w
	 Q++4i/1RDmCNUZTXSxwoFgoIsgJjcGbxelbdvrUVhtUvvsOzXwrTU1/qK8cOQsPcKE32h
	 w1ljwrhmGVnEW1TjsWuEwxnrkbD0LG/ex70N3/VyI5yPTrP51P4OhTtt6etQU5TiyzlU6
	 A23UEkNhuQFD3chU+kigWGnZthlKhKa/mxqJD99zff/dVmFEp8EV7avO2XQ331JOD6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=teslabs.com;
	spf=fail smtp.mailfrom=teslabs.com;
	dkim=pass header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sfzZrIja;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D87B606A33D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:56:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D87B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=teslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=teslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sfzZrIja
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so116241245e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:56:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=teslabs-com.20260707.gappssmtp.com; s=20260707; t=1796317018; x=1796921818; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VqtHjJ/5mT8Jjnp7/Ht95u6mbWnT1xISQtMg3fhDueQ=;
        b=sfzZrIjaAkYEZy0XqybpoqiBmctnL/3JanG9jxViXC4NWTxn9KX73AcntXynPRmA45
         wKvwofBbaDpNZQ8RPCSo085+5Eea0VTGL4EbZ1mQxtNK5wk1YGhbmTXV3c+QhkUIOCqQ
         0SP3RBZdKV7ZmDBSsja8vmQK+2cxBNVf9qJ8v17Xo7UHgxdqL/Yu4Keutoe8gT0I/lnT
         urx2duW6npMoWiC9FlDqvcQp3d9sk0XU8DDyM9jdxRZuOsqTLiVaCmM3FKgDdg0BfyTk
         MfDjvEEhSWmH/maIuKG1058lhPbsGSBt6rg8br0PQwavhtK3cE1atzoWEiSysZxeZSv5
         vYKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317018; x=1796921818;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VqtHjJ/5mT8Jjnp7/Ht95u6mbWnT1xISQtMg3fhDueQ=;
        b=H4yeEWgDXErYQA44lyY2G627InSB9XRiNV9amvBeBYMf8wHSSMAq/8DTPWV/oBNo3G
         KlIIkPpH4grp8HHah75Av5OIwDDSICTFhxVS6F6vd09S5bKl1kNrcRRei2zjgtJvQuB5
         3BDCTIvX6hv40vKl7xzW5N7cjrHQzS+2A0fLMryLrad0kO/e+CRVNEbaTxwSDLq4TF1x
         G+Pu5wcjTWim5saFHmr9X7KewYZCdrsK15OgY2eOuvlyg7DqVz/XTQiF1M71fc9DJF92
         nPttjX7tLBDjqlaohGjwhCBdPIaOMM9YMLnavrjqbgtW1gV3Pm0AkNTxp2fu/W3ZCVzy
         VLcQ==
X-Forwarded-Encrypted: i=1; AL+hErGOFlh4QfYuBypULN3QNcj4nO2vxlWhuXI4fulUHdYCIyKpSU2mMHOWZGjtX7gEroMEWIBdINeS40sqYFY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rS6loyhxGkA6q/52tYom1iw29PVQc1/oQowY7mJ6EPWRDiiIA
	8IzuHlfq1vqNSG2+EJdHSrNNJYexuws516hrGiTDIV+fIb/qDEKyEXWUEImXygWODeg=
X-Gm-Gg: AZFdTZe7/aB5KJA/dNyjLrul4ozmXDiwVPhNzL7WOO/iqJLNXX17HJ5+qgC1WhkNmdl
	mYM2fmjj5QfcV0uumjG4qku+FooU4xOeliHcFFH/i90r9tOf9ooE1ns9YRaxQwYbKeXrTCiyc/p
	m5rOb48u+zHwbKTHyz6mmfn5HKEgsUWeiMdoUcswYusEmrq3q/V4cFhcH+oRF230tDUYEJnR6O/
	X4mHILshFMfknia7U5mGppwebL9wUfaZStCWKuUjg0jeQ9rjqEKx2CdbvKGkBjsdBz3CYNhT+Sb
	NJ9ndLiu2j5Unl9HSbMB9AWIvr/GsIOyfw0dXyuOTfAvE4gWXhwoGcMmOsW0NgK2Ol0Y559kUUl
	pRLRUYbcv3zlqCfYDC7wxoFmf7M7v00WjpHQlA8mE+VybPL7rafyCxPZi5UPUd5rdUOUVv4NvR3
	gjQZAFuIu5O03R/ozYL1pVKUrki7Myr/0I0tBq7LdUdG9Xn45LDkecgRe+cET0lMDDr5dJEnzO6
	abTEqJUipxaKySB55HeNuO5MbI0o3TwZFOe8sDvywQoYqFzZmPSCkAXviWvXcUYJjPnatRm7f0l
	sjv6IDAGS+4qHtMo6gR3gEbEB3oea4AaFk62g+syWmIitR9fu2QCmx5+nVK4GwZVfau/rl+jMMz
	4/c+k9vp6mL8=
X-Received: by 2002:a05:600c:3508:b0:4b2:3c81:d1 with SMTP id 5b1f17b1804b1-4bb88826921mr901463165e9.5.1796317017543;
        Thu, 03 Dec 2026 08:56:57 -0800 (PST)
Received: from localhost.localdomain ([139.47.121.129])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff50723sm135425405e9.0.2026.12.03.08.56.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 08:56:57 -0800 (PST)
From: Gerard Marull-Paretas <gerard@teslabs.com>
To: jic23@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	Frank.li@nxp.com,
	andriy.shevchenko@intel.com,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 1/4] dt-bindings: iio: magnetometer: Add MEMSIC MMC5603 and MMC5633
Date: Thu,  3 Dec 2026 17:56:51 +0100
Message-ID: <20261203165654.54866-2-gerard@teslabs.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261203165654.54866-1-gerard@teslabs.com>
References: <20261203165654.54866-1-gerard@teslabs.com>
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

The MMC5603NJ and MMC5633NJL are listed in trivial-devices.yaml, which
allows no properties besides the register address and interrupts.
Boards need to describe how the sensor is oriented, and the supply it
runs from, which is often switched on wearables.

Give them a binding of their own, covering both the I2C and I3C
connections of the MMC5633NJL.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
---
 .../iio/magnetometer/memsic,mmc5633.yaml      | 61 +++++++++++++++++++
 .../devicetree/bindings/trivial-devices.yaml  |  4 --
 2 files changed, 61 insertions(+), 4 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/iio/magnetometer/memsic,mmc5633.yaml

diff --git a/Documentation/devicetree/bindings/iio/magnetometer/memsic,mmc5633.yaml b/Documentation/devicetree/bindings/iio/magnetometer/memsic,mmc5633.yaml
new file mode 100644
index 000000000000..423b8ecbb9e5
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/magnetometer/memsic,mmc5633.yaml
@@ -0,0 +1,61 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/magnetometer/memsic,mmc5633.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MEMSIC MMC5603 and MMC5633 3-axis magnetic sensors
+
+maintainers:
+  - Gerard Marull-Paretas <gerard@teslabs.com>
+
+description:
+  The MMC5603NJ is connected over I2C, the MMC5633NJL over I2C or I3C.
+
+properties:
+  compatible:
+    enum:
+      - memsic,mmc5603
+      - memsic,mmc5633
+
+  reg:
+    maxItems: 1
+
+  vdd-supply: true
+
+  mount-matrix:
+    description: An optional 3x3 mounting rotation matrix.
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        magnetometer@30 {
+            compatible = "memsic,mmc5603";
+            reg = <0x30>;
+            vdd-supply = <&vdd_1v8>;
+            mount-matrix = "-1", "0", "0",
+                           "0", "1", "0",
+                           "0", "0", "-1";
+        };
+    };
+
+  - |
+    i3c {
+        #address-cells = <3>;
+        #size-cells = <0>;
+
+        magnetometer@30,4a20000f000 {
+            compatible = "memsic,mmc5633";
+            reg = <0x30 0x4a2 0xf000>;
+            vdd-supply = <&vdd_1v8>;
+        };
+    };
diff --git a/Documentation/devicetree/bindings/trivial-devices.yaml b/Documentation/devicetree/bindings/trivial-devices.yaml
index a8b2b9deade4..523c205c0880 100644
--- a/Documentation/devicetree/bindings/trivial-devices.yaml
+++ b/Documentation/devicetree/bindings/trivial-devices.yaml
@@ -261,10 +261,6 @@ properties:
           - meas,tsys01
             # MEMSIC magnetometer
           - memsic,mmc35240
-            # MEMSIC 3-axis magnetometer
-          - memsic,mmc5603
-            # MEMSIC 3-axis magnetometer (Support I3C HDR)
-          - memsic,mmc5633
             # MEMSIC 3-axis accelerometer
           - memsic,mxc4005
             # MEMSIC 2-axis 8-bit digital accelerometer
-- 
2.45.2

