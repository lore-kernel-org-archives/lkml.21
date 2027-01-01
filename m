Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798772914;
	b=3jdEyUSMXKlr+5DVqfMvKS6peUqeVEU7+M3AAo9CBitAcV2uQ0Ib6hA7YFIE2vRztZjt
	 tPKF91ALMamZbG9O8IqUa50sjGqqi3EkwQ/o7pSQwutNIV+nfqaJ02baeDro0+fDgVNb9
	 aNUuVRrOJKgbnDkQQq4YwOV1BkOkpBJhzX0Wnn4ZS05U3fDm4p5vlV3ozhEPdySr67s2t
	 zcfoVUVX1e99wPsrDL/VYABytJRQWYvCiVYNfmkeNr5q0r4+D2MsXoAlQtiSmpZpHSmOC
	 NmyIa6hEN6GZJNIPNVQ4EPuweO3K1D308jJYPfJbPW0nJF7a4azMa3kRBWgsb08e7Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798772914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XTWE59WOK2ivFhWvtOi3AAvITxQqexYJAQ43z57UXP4=;
	b=Wzhk4rmI8Mr1fmVdA+//+pYpquBO0V5N0yQyUR1KSRqGm3igNwsNh2urKxhRip5PvvZ4
	 W3//CkSSS6x7VNU4T981ZPlbxrV0zKkdgEnSBLSUIIHAgILc5GS/H6irmiEMgH5+nc+Nh
	 5tlOU/EJMINZHazNVw7jy7m0xkRQ0ZBLOI2Z1UhxjY6dwhWYM+4jZhE4vKRLqwOa3Sr0r
	 VtIxxT7BFTcHZhxN0ANYkZfuPJPWjq0NBaYQUEoamKXnS6qLY5ku6dFFz31ZlfzGA56Ah
	 19npaMqZ3YQ6dKBecDSCYL8lG1VArwtblzwlVfP5Frrko+ebZCO3nf+OvVu+rePhzBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jRtkm2Tr;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F011606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 03:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F011606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jRtkm2Tr
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6e37784cd88so624248a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 19:08:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798772912; x=1799377712; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XTWE59WOK2ivFhWvtOi3AAvITxQqexYJAQ43z57UXP4=;
        b=jRtkm2Tr3F3nrhxFYsfcmK+FMy36Es+Tcp1yY8k7bo3UdRIHDWkbBrkorYnW+9p7Ww
         t0yG7T2hs7PUJL8ay2Ya6YSRnfzs9wR2olONTUB267GGOQlk7fCmULO7vnEVesxOpot3
         d6UxDGBHhp+7Y6WQ4x0i5dMISODK7W1bN7nPiWtckTkNNvIyrAptaphsBKEmaXrBmXYj
         pn0cOYSUPCkEm3idZEozxX/YhaLRqnUWDnMbn04UWpxjgsf9aNUAw0Yjuw3e1oxib6Lg
         WthDGDPZFDHm9+wGvM1l9HLliyJirGAxyj3nU2EgdgkbWepqIF29r8QtUDdDfelkMo1e
         413g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798772912; x=1799377712;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XTWE59WOK2ivFhWvtOi3AAvITxQqexYJAQ43z57UXP4=;
        b=C4L0a3I8YrfzFzlM77sqWZzWQi+k7TNOtE3pSlmCBfMMxpmHDmI2/2FyRAJwSgP3jr
         r73CdnNEABvy9dYZPAbY6866gfnzSzs+IPkZKdKJqyW9dW9p4HaxrKgj2SQEbSN4VIMd
         wikCeNQFmWCYIuzGcMqD3EMh3vNPzUGRdFJsM0Z4Yz0NLe8g8MBwza33hzwLG6FLdTN5
         MqKwpJj7HLfXzT2mBSFcQ1pXCw5109Df/u9oKF1XX3UmmGzXKXDJO5Bt3VYfDhlkiCaj
         N0ESafqwHNz4PmD5nQHe4DHJVKTm0+WUzX4qBoUXsKAO1Nn26v9j9rAXebSV0pwMv4rp
         c5fA==
X-Forwarded-Encrypted: i=1; AL+hErEoUnneT9jwX74qM74+xtNe79t9yjqNKmLPRJIGSaRlttNS7UdQ3p/A+nLGkUZJ43FqK2uZJz6RVZKVHGU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbUpvNHKmH+uDPvFMhElaazp83VQEuiMrfZWLqwcIerAEeFqaL
	+jS93wQgxdBcMU2gKLWUmNITjOB8dhl9z2AdnC96ZQcTFEPWRWqhmLVs4/59+Q==
X-Gm-Gg: AZFdTZfiJv13vgVBlMiAGZofMw99oGpwLiStWNDqs5ReyIxKuOQSr0YqGAtwVe05Uhp
	c+S6luy7tP6wXi9AeZ+xIAlsZAaOzY+Vc/O+RU6jf+j8o3wsszDbuwCiQQLOH2kr4SoXagNf0pE
	SRvNThq39ILL/VbN77yzf34RXsA3CmRhdJNOkxa8UNu83RL67Bd1PXdRxu/+HT7s9frzX7PVP1o
	fzFQekmTjxj0UK0/qP5SUGZX6xZEJCZeKXcTiCKrzOTvk9wcZ7xkaK10Zbc+xJh1b4ondHcN1wd
	gOuitlCVn1QlFaW7epCvaue7d7l7xuHLjGVkOgi6BAQJD0p542uM5GxFVq42mB1Nj7CS6a8bgSV
	BSZzkEKAaU0nZclbatea0A6VGcqWccpwMhOckCWNzCZ/cHjX7Z8DoT46wGsXKqUVPCN/ToJCYPp
	Yxqt44eRGZeQS4z5AXOt0fPSB33fURDPMxIdzAsdAe0gsjDCzf3lL0Cd5SgncunhpT85YNjhQLA
	ZBWLVLCTTF8vd8Ilwqmt3ARJf3MvVu5TKLjkhI4G2/qgzWcmGjsIZu0gRtw5oqGkcxD+QTStex9
	+qDc3W80+od48gWgSqF7AksMoMfXJnXwtPuf5XwrySjxXaimLYvFC24=
X-Received: by 2002:a05:6402:42c2:b0:6d6:47d9:40fb with SMTP id 4fb4d7f45d1cf-6d647d9435amr12626420a12.38.1798772912447;
        Thu, 31 Dec 2026 19:08:32 -0800 (PST)
Received: from [127.0.1.1] ([195.155.170.199])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d36e358512sm8866636a12.13.2026.12.31.19.08.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 19:08:30 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Date: Fri, 01 Jan 2027 06:08:23 +0300
Subject: [PATCH v6 1/2] dt-bindings: iio: proximity: add Imagis ISG5320A
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-isg5320a-v6-1-1b6733222110@gmail.com>
References: <20270101-isg5320a-v6-0-1b6733222110@gmail.com>
In-Reply-To: <20270101-isg5320a-v6-0-1b6733222110@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 Joshua Crofts <crofts@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
X-Mailer: b4 0.16.0

Add a binding for the Imagis ISG5320A capacitive SAR/grip proximity
sensor (I2C), as fitted on the Samsung Galaxy XCover5.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Adil Hüsrev Tepe <tadilhusrev@gmail.com>
---
v4:
- vdd-supply is now required; the chip does not work unpowered. On the
  XCover5 it is a PMIC LDO.
- Krzysztof's Reviewed-by on v3 is dropped because of this change.
- The example uses IRQ_TYPE_EDGE_FALLING: the chip pulls INT low on an
  event and releases it when IRQSRC is read, and the vendor kernel
  requests the interrupt as a falling edge.
- The example no longer sets wakeup-source. The property stays allowed
  as hardware description (the vendor kernel uses the INT line as a
  wake-up interrupt); the driver has no wakeup support yet.
- Drop the sentence about the phone from the description (Sashiko AI
  on v1).
---
 .../bindings/iio/proximity/imagis,isg5320a.yaml    | 54 ++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/proximity/imagis,isg5320a.yaml b/Documentation/devicetree/bindings/iio/proximity/imagis,isg5320a.yaml
new file mode 100644
index 00000000000..4671557ba58
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/proximity/imagis,isg5320a.yaml
@@ -0,0 +1,54 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/proximity/imagis,isg5320a.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Imagis ISG5320A SAR proximity (grip) sensor
+
+maintainers:
+  - Adil Hüsrev Tepe <tadilhusrev@gmail.com>
+
+description:
+  Imagis ISG5320A capacitive SAR/grip proximity sensor, connected over I2C.
+
+properties:
+  compatible:
+    const: imagis,isg5320a
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+    description: active-low data-ready / proximity interrupt
+
+  vdd-supply: true
+
+  wakeup-source: true
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - vdd-supply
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
+        proximity@28 {
+            compatible = "imagis,isg5320a";
+            reg = <0x28>;
+            interrupt-parent = <&gpa2>;
+            interrupts = <0 IRQ_TYPE_EDGE_FALLING>;
+            vdd-supply = <&grip_vdd>;
+        };
+    };
+...

-- 
2.53.0

