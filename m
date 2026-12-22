Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945945;
	b=wjdlbwQIEqkxKQ3vhfxHbTZWMZD8CWDudVMAaP/BW7b83b4SwAEsh/X0znmAD9JL+qVv
	 wFHu1N8mAOLA1gig/LSU7cwDti0ssZRVjY8zf/twGyAKPquOoGYxvgHfgmjVMo1zwrgkG
	 wdsRWo4ffBCjd6aQxrVPGcQaOVGXmkRCd2fHYiEMX0v5ifgnyMtUnVRcPDpJ97dlrs8Zr
	 Yo51Y7nIFYu/ET3q2XAKasnYuZhC0b0RQWUXti3XoW6QjS4JxjHpe5dd0YRHY+LBAYXfU
	 QOMM02tIPpACvhfFlmHTG34dsbXd2wcknYxCB/J2UmlkFlflY82yunjjpkUrMoGIWcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jua+qmz62WOAN0XgatVWf5/flkiNka5f25XrZajvR/c=;
	b=NSS7NNEDeDV31Bxc/fKjphMuOkTJqXsCB4Q+pbDl0Oma6xDNvRANRPHAi058myJUpuug
	 csDE5diw7wvnrCDESPeaA5CKvEPzoIDrGhiLmGHDTEWFS8zw6EPKtvpqROQqMGgGRW53W
	 D4OZwZbVsGsbyr2eubQTSm/sOBWmoaoLRTtZPw8S3S+/P7i0yPVAT6hysMOICggd0dyix
	 HJ/e0MSLV70cqMA9IVL6ny8I2x4JzVsOxDswjFhNgDJ7uXpSAwHy94Cd1Kl1Lj2ikwvyV
	 ZJyxMFgydud22p144C4rqKR9RFe3p9ncSt8aq5RnO9RjmQ9pW4JPPMLeY4pknbvB4FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hpw9+c2v;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD23606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACD23606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hpw9+c2v
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso370624a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:25:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945944; x=1798550744; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jua+qmz62WOAN0XgatVWf5/flkiNka5f25XrZajvR/c=;
        b=hpw9+c2vjxy407+1pNtqxCGRoufmEZUQFfXkGgtbCE06tQkywimob8NWK+UoCFSype
         s/+tYFH06vW8coZruS8G2EogMdN9jK7PNF4+LmZFPxRyZloPQFZPqd02bxa62divL9Rn
         6YPuX3MB+CJJJxiO7Bk7JHCuQfyuq108H76+Mn8gOBlnrOCKnEWk8yLIyg8uJOGHVsTi
         rKpy/b6me/OKckG2quMj6Q52VifBjgIOc3Y43S3Z6H3Fmu5Kvi5+qyJcZPk7SakzyAIP
         n9JiT2rOYxq/6di86aHpY8I6TTAYg4yoCRBabhWNrcwbnbhzuYrrYLy14/aUpWyHRUBu
         4XXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945944; x=1798550744;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jua+qmz62WOAN0XgatVWf5/flkiNka5f25XrZajvR/c=;
        b=PDyLtOlPnRpM7NwhGO3I/XUnR560+/NAhFUoKWOVPw6QwpmPDcEXAxCrj+Vq2vZb0i
         kWgG+TD0aYjvfWB2ytvdCbTLBwy2BXlvBA80EDqRVOVFi+1ImBRB3ktCvBa+xdOWUern
         wchCp4iS+jA+yWUvRLEMkaaXKnGOLwoNoN6NDzs8Ql+xB6WbPIFWDXjrfvD2PrQ9Sf4f
         CoRl034mHKHwlWy8crags/iDL1a9x4sWcIN51BU9E+5zj19Kv92tMxlvRgsN7YzeTzSB
         EdMRVE2lQNg6NEn5pW/fb0a0mjT1HnpbOV881UMiXscPwy1ggZjp2WQSg0ZQsN4KvIjL
         4KFA==
X-Forwarded-Encrypted: i=1; AL+hErEqwbMxuVXVrXtu9LYN1kqauIz4WYg1WB2RRmm2vhT6ZzmxCohSE9YnvcIXVqHHkkaEuUflocPbhocsK1c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFK8suyZRWOxasazYV3cUufkMtOwOsSOhQLuQOON0nFYFfGErS+
	nFbWwecrM+rMzkviIqMEooF9qJt3JJZLVDqAWQTU3T7KNjRjcx2eZrV9
X-Gm-Gg: AZFdTZf9fIFtyZKJf595UIB5FwQmpSD00DUc7XRbECPqV+ZZQBgzrrz6OR/0vvPQLkH
	5wpzM/GKIXjJx+U+/bs4A8N0vC+I9FS58sTFASmKBLMeUP/Yo0Yf2WLRePnVOFYsmLxm2dbUAB6
	J8vgAETJLbGQZAMevfoo8ihs8ps1BBkKzL3rkJaKtV6XFjuB5KVf2L07puEP7KEWQqBNkNI4T8w
	Ul6dXD2AU9fxDc3TBP4qf8eG3iTdOaUgtDYQ4tnoR8czOD5DpCmnOcIN+g4KDrbFPI9m75LwQLR
	7xlGxKqXQ1v59r3bsJF7i3/28FxdiBl0+ELsTgqEQZCi9R+9KvWgJqAgs/38jbtjs3E854QYZJb
	9AzLLgw0jOgp892NooR3bMwZppCGoEpit1zPLbWTNc95lwb4GfUKRPX76bCz+e+Tc/UMVRZj9GW
	KpHWb50MxwslMGqhEmnj3sn/SU1TG36wlFSy/Y60Pl5SgqxJlgwBb88+b+YJDHPggGDS7/1bh/b
	bYCe8Nd+J1FooSMFATUqVaWZ3dMIblcyh8L7si5/MyCQ0eRYTjPPlIySWsZ/+49Qrb0Rd+80Ru4
	dXXXUa556lgSJaD8QXYU7KmkiSqCy2jDfya86jnyDEsAHFw09x8JOZGjA2gWY+AQcmFlCWkirWr
	HbceBy3w1QCS0RNoQFBz1PIch+sGUHRkh5bMwPxQ4WWzFkJETYxc3yxAoX4ufxYVCTwhKCf5Btz
	9/
X-Received: by 2002:a17:90b:1a8b:b0:3bb:a838:3e3c with SMTP id 98e67ed59e1d1-3bbbae4f788mr1982337a91.0.1797945944073;
        Tue, 22 Dec 2026 05:25:44 -0800 (PST)
Received: from arch.localdomain (ec2-18-166-215-70.ap-east-1.compute.amazonaws.com. [18.166.215.70])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm9091501a91.3.2026.12.22.05.25.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:25:43 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v2 2/2] dt-bindings: leds: issi,is31fl32xx: add support for is31fl3236a
Date: Tue, 22 Dec 2026 21:25:06 +0800
Message-ID: <20261222132506.337248-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222132506.337248-1-jerrysteve1101@gmail.com>
References: <20261222132506.337248-1-jerrysteve1101@gmail.com>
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

Add the compatible string and datasheet link for the IS31FL3236A, along
with the optional issi,22khz-pwm property for setting the output PWM
frequency to 22kHz instead of the default 3kHz. The property is supported
only by the IS31FL3236A.

The driver already supports the chip and the property since commit
758e743362cd ("leds: leds-is31fl32xx: Add support for is31fl3236a").

Co-developed-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/leds/issi,is31fl32xx.yaml        | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml b/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
index 79b3f73c84e1..e02c284af7dc 100644
--- a/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
+++ b/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
@@ -24,6 +24,7 @@ description: |
     https://www.lumissil.com/assets/pdf/core/IS31FL3218_DS.pdf
     https://www.lumissil.com/assets/pdf/core/IS31FL3235_DS.pdf
     https://www.lumissil.com/assets/pdf/core/IS31FL3236_DS.pdf
+    https://www.lumissil.com/assets/pdf/core/IS31FL3236A_DS.pdf
     https://www.lumissil.com/assets/pdf/core/IS31FL3293_DS.pdf
 
 properties:
@@ -34,6 +35,7 @@ properties:
       - issi,is31fl3218
       - issi,is31fl3235
       - issi,is31fl3236
+      - issi,is31fl3236a
       - issi,is31fl3293
       - si-en,sn3216
       - si-en,sn3218
@@ -41,6 +43,12 @@ properties:
   reg:
     maxItems: 1
 
+  issi,22khz-pwm:
+    type: boolean
+    description:
+      When present, the chip's PWM will operate at ~22kHz as opposed
+      to ~3kHz to move the operating frequency out of the audible range.
+
   "#address-cells":
     const: 1
 
@@ -64,6 +72,17 @@ patternProperties:
       - reg
 
 allOf:
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              enum:
+                - issi,is31fl3236a
+    then:
+      properties:
+        issi,22khz-pwm: false
+
   - if:
       properties:
         compatible:
-- 
2.56.1

