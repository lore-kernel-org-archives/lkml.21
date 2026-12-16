Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457970;
	b=GfJ4E5ybzHqMF0jj9anJUywjIguO+uGWNksYzKepaNa9lciSaEDX33PaTxbWqu1RRaXM
	 OR6Xiwu57c4gMUaLf7uoDvGuNXBJKBeiYSyZp1Gd/i+tBsanIdjWFTB8OP1YE4v9TMtNG
	 0BKcsGowhqo3pu6nxb4lC6r793DNQhbrCBBW5u0eJtylu9jxtuKkIqbGQq0Y8CuIxjMO7
	 sy+UIRKtwD2MZXGU5k7IMhGI5Qc9o4VexOFAKImJGpRQfvtx6LQgb8GlyDuWJoNEh0YDJ
	 X7h0Rsn1IrOpHzzSGqa38cCTlpAEpLw57vEQQJ3ijPb5v9grODUkDqEfulMlTMq70Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6K+DhHxn36KVaZYvwCUaM4+7vn2iTkIkQ6C2ID4QMtE=;
	b=tuDy4CZJ1yBjjoIXeqrxTVJrI+X3Kp0yx42yuI89rBklxUxpM5QyQrXj+5XhK1vbmiTk
	 Na8rSfTCChDFT7WiC96yORjNgcxTrelLWwRVxWm2Q7Ev1CAn+k8pAo7JwI+dkpnmVIdFS
	 Ci41xL2dhUJQvb44HImCAbZk1tXfZDqELINWzzqyfBbWMRod2hY1QszpiIcQtweuSKidS
	 7FL5KaE+cujiaeLLzfDYm6WXvKEk1zGyU6+gWbQgLtB5fq9VDEqgctIFceJLqQ760CGYJ
	 6Q7G++24oar9y9EdvXunLu+tWblyOQEQJS8TG5zw9hvIpLXlJNZevsj6CtPN1csAheQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwBSoKCr;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DEBA606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DEBA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwBSoKCr
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f06ff94acfso623405ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457969; x=1798062769; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6K+DhHxn36KVaZYvwCUaM4+7vn2iTkIkQ6C2ID4QMtE=;
        b=pwBSoKCrQlMpx5GSaTn2r4YF0aTTuJU4IRseYxRk+6izGarme2Fx4IVCJxWv1A4PGR
         Tq5/SCmbzgf+nuG9KQsSEsueSXDQdpW+il50uBKAVovVx/68goj7QN/3zeDdf2fE4gTz
         G8BnNoU5oLV+f/VAX4LQ2PBjkvReEJ8snzGWg+jsuP84vyt5XUwYnjmMBJZLVvJ6ogHv
         Tooyj/iRfr5CH7a8w4V6MQNfyx+I/36iq7KrqUhDJXUX0kBinRrRunmSO/Qtp6rbrAu7
         VwCjD2vYpigCJ4/ipy/laFz2zMaKHnjmrTKpeDMUFPNKsvhUQ+2M2GknEBTNlwadx8aW
         jyNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457969; x=1798062769;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6K+DhHxn36KVaZYvwCUaM4+7vn2iTkIkQ6C2ID4QMtE=;
        b=YzTAMFo84tSErFlbludz3Tn41AjjtlvJkipoj2TbfGT/FRow52b33isAFXFP1Oaflr
         nx4uvrLmB34MtIVNWrbdf4doY/ZlGr6TG/Vd1kOED8ntiTu/efb3lxTaTDotn+N8rb9U
         L5/cNXgEjYWSZ0whhD8iDYNodO3EKdSz0FuJtLdXDpfTAvFZrtc/cVdQvVhGpmoT16db
         Cl2K4UvNRIpPLGVPGlVMN75iKSW5mS1IM1cFCq+5vLvCVUIUNEn0TChSznzLloT7j0rs
         r0n8ZUdtumo9Zgkol2kK3eVRip6VnbHaHAJF/0wE4LKQ0JQEfhUYAWfR7yz3H0fQlqo4
         XRmQ==
X-Forwarded-Encrypted: i=1; AL+hErF3rcAlvelgpVa9xCRnCYaw09mSf7b+KmSFvUcN7VoPsC4V6LOQ+E8nWi5Zt8oKAFEyo0HuF0E8YiU7YHo=@vger.kernel.org
X-Gm-Message-State: AB4q+uELz7imv6uG/NNK3lel2H3OGh+uIOc88vwW/p5KgxsgyFjY2POV
	IlscRPKdo/aUmYAeRPPudULDoOlxiBm7Bm1I+rDZuZvpyvkkGW6h8Wnw
X-Gm-Gg: AZFdTZeM4agVV09Svshm3e/GBX6BxrZywZZmQi18TfR+H02zV3rlREdX989UTpRGGN4
	eTTrmTA7ictYGynDDRiP9RdDS5Wi5kqXwKBsz/mCkZ9+OPa1M42EnUv7ipJwXQYGMsucsYHcfVJ
	VUfOoF2USXizSdgJadVAmJDjRXJzHnHGLfjxg2l56u/Ak4CditPnvXc4SM0SSIQ8feSykD4mKC9
	C9+XMX9pJlWPMxJuQs76MpmvkfRBxK+D/7YpZpeywj3J13pl+t3iwNiD9C8TijwIN3Jd3Kh6M+y
	YowfMO/xVCiyN9+zd23xDE9n1zXZUZIeKcCXRy3EAIVaiEPu7D7iQKgQ5VpxTordbCz/4KRbI1K
	0rPFdTdO5yLv4RgZ4y3Crzup/nqaopxXSzJCgF7bOeWEGVPJ0WdXyzkRxzeubxwxlCECGtCcB5d
	mSbaIuHLi7FMfle4/NtHV6chDzPEkgFfLiXIXrzTlSvHYWPGkeqBHYMzw4FAVl4GFRw/L9WcKdc
	BsA38PLMLobKVsiHtVcvjDxoacbjIgX0hT3wW7+DN/i/Pk4PsvZfy8jCbyhEWnHPtG2rdyRLXC/
	FbWkLl6R636Y72ajdpgUoDPqG7RezhLGsC/8M3yIelH6d0g0NCcBTr97niGp7//MOAb8eW0ced4
	o+AgqkftIMG+tSUtJExHuewvYkDH4G6LU8fmlcCiZ73QSaZmOjgM/PlUTsDHUAC7z5pc0jA7Clw
	LQfPjGy6xo
X-Received: by 2002:a17:903:41c8:b0:2ea:19bc:2fe2 with SMTP id d9443c01a7336-2f545d6b3f4mr583505ad.10.1797457968940;
        Wed, 16 Dec 2026 13:52:48 -0800 (PST)
Received: from rahuls-x2elite ([14.139.157.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cfc028sm56060085ad.74.2026.12.16.13.52.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:52:48 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: embedded-controller: Add HP OmniBook 5 16 EC
Date: Thu, 17 Dec 2026 03:22:32 +0530
Message-ID: <20261216215233.1962-2-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <20261216215233.1962-1-theflyingrahul@gmail.com>
References: <20261216215233.1962-1-theflyingrahul@gmail.com>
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

The HP OmniBook 5 16 (Snapdragon X2) has an embedded controller on I2C
at address 0x76. It runs the fan and the keyboard backlight, reports the
fan speed and its thermistor temperatures, and signals hotkeys and
backlight changes on an interrupt line.

Signed-off-by: Rahul Pon <theflyingrahul@gmail.com>
---
 .../hp,omnibook-5-16-bf1xxx-ec.yaml           | 54 +++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml

diff --git a/Documentation/devicetree/bindings/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml b/Documentation/devicetree/bindings/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml
new file mode 100644
index 0000000000..c87a378126
--- /dev/null
+++ b/Documentation/devicetree/bindings/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml
@@ -0,0 +1,54 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: HP OmniBook 5 16 Embedded Controller
+
+maintainers:
+  - Rahul Pon <theflyingrahul@gmail.com>
+
+description:
+  The embedded controller of the HP OmniBook 5 16 (Snapdragon X2), on an
+  I2C bus. It runs the fan and the keyboard backlight and reports the fan
+  speed and its thermistor temperatures. Its four thermistors can serve
+  as thermal sensors, indexed 0 to 3.
+
+properties:
+  compatible:
+    const: hp,omnibook-5-16-bf1xxx-ec
+
+  reg:
+    const: 0x76
+
+  interrupts:
+    description: The EC's event line, signalling hotkeys and backlight changes.
+    maxItems: 1
+
+  "#thermal-sensor-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - interrupts
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        embedded-controller@76 {
+            compatible = "hp,omnibook-5-16-bf1xxx-ec";
+            reg = <0x76>;
+            interrupts-extended = <&tlmm 66 IRQ_TYPE_EDGE_FALLING>;
+            #thermal-sensor-cells = <1>;
+        };
+    };
+...
-- 
2.53.0

