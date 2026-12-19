Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674201;
	b=I0JKabGLxC/NMAW7gQC9nk2qe1wwUjQdlFxSq0xAgey8U8u0NTbtjvndHDh1GafqZTJ0
	 SG2OO0N6mgzNYismF7pIpW41pIV2QYQgnBOhPyOQ9eTidt4qylXnwKoUDi7lmnU01TGOx
	 FpRFYd35eDaL/AAv2mtKVyYyOuBMG1TVtlCz48yhC+OlG72VkNuErF+uVjQR1YYXSfKkw
	 YsAvFsEeEL4eK0pmrznSI4q7nG+AmW6Hw5vEB12bMIha3T8BxwYGSYz3JpCr9jXGNZb6N
	 LsXlbIfpHijPjEFK8V+3xwniOAxtd3NAp2s+nDWuKBXlDCHg2Ln9gp1mWfMQgR55Wag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YPWB/dLhfQBR2mdb0mK4z+K0+2/lCTUmakc7p39cE6Y=;
	b=JnPOG3Fu/jIgp2+mizvlWj/9Z3lUsjyXmxVuVODXB0oXGpvVgPNf/o6zrbWxZ8YNHROz
	 tukyhuXQ6Z8YdisYIALa4JPEonrcowT+aj/eOJGY4hwdJGh19t8s+FVbebZ46zBdemIe7
	 Y/IIeCwCzBL3u9Ah9S6mJXRAKfSB0dxyp/4BhGh5+PqrWqzsFhF7H4ydmODWoSH/CU//v
	 dXYPXCeDAJfs+4foPAdpqjNB9tkB9EjHaMWaD+u7S3dahd6nX/bG/jqT5jTy44fmAfr7q
	 Ki4JvmH3/+4iZJFjSjlCv6IvZ62I8PX9KdWVGZGFmPCIYvgTP9qCQrDD3AXY9LAHT4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cKwsgPU3;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF49E606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF49E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cKwsgPU3
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f5a03b2257so111865ad.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797674200; x=1798279000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YPWB/dLhfQBR2mdb0mK4z+K0+2/lCTUmakc7p39cE6Y=;
        b=cKwsgPU3+icTz1LV3tdamMUEEnQufs3X2U86efPLM1nhDT/b3s74K9AHZ1unEEoBDe
         W5NkmJ47xDlmM0wUt9Vb2NdaWLJsMA0is0HRYJhBLVieltJvfVWbdQDtLblyU9GPPQt1
         CClkpwWfG3Io8rdll8cRA6E+IEsGaHvw8+VdyKCLfo0SOFbn0OQwnhPekbn9lqZENk9f
         buBJLEKpkgawHsPm6ibIBHHXEVDpY57BUdp337NrG3rFflcVJ/NOnoWpuR/MHf1txL/3
         wg9/AMYenBUfXhx3sL0ddsHAK+I6GYoudm7IPJVhCToHa0WloRE8xfeopdEC8GqH0OBa
         eQNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797674200; x=1798279000;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YPWB/dLhfQBR2mdb0mK4z+K0+2/lCTUmakc7p39cE6Y=;
        b=maKvRhZkEUXy9ofEdfGV4Sfjq9AMYpOQ6iVeh1UGGuXh8TpyFMKUgoUJI5kYIkfpJK
         /RtLuVX2UXzL6xERXEeNjdzrRwx5SATJb7SLJtYjJRDTHZsHnYr5FRwO/Pp81RNTr6T+
         4So3YpDLG//NdIwXmPZWdTRwV0BTwJJA+UFjrSXVooVHE3kkx9aMuRAAzyEm/5UvP1M3
         ZFpfH785IjIbzU8co2bj6a3S1xz0vuoJynk6keijw8iRixnZxUBVpoNPJl2Ud14rAp+1
         49ybuD0M3D9sO+ONH55lKWqh86gmlDVvsWvKJqp4ttThqjMmVYBZDe9y7O+kQ9vRYbZm
         FvpA==
X-Forwarded-Encrypted: i=1; AL+hErHtmO8Sl+NetYb7bcAL87pssblpB0OwXimM7nb7fkvIfqM4rTNdsaLFy/hU5aXAZdM6XRdhsKOluF1iBPQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7ya3wdXn2CrBiBv3GsEzfzXw6GF49Tfk92R05X4pL3WPoBd0S
	e/570ZmNsShJJ/a7tqIWyvb0qc/wqFCaGEEFPax07DITtO/E9EKwLt0h
X-Gm-Gg: AZFdTZe3IFJZzIafzbsC1yLEvO2KJbA3Iinl0EbOt3s3sq5lLQZXnZGaa0lWP4YPJqU
	X7YshhVscAnRlG2+XbRr2eJ/xbtQVYkTFwSKzj5D6SftfLZJ8mANaLQRDabJCihDwCf1dpvwgTa
	OSiL5SnYJYlLOmt1jBwk2cTLQnyhKV0WynK9kUeOCSGt8aKpm3i1eJc9QBL0NbYZEv8inb7hBz2
	xyMceeJtjJ3B6PwiTkgcYBs6IYXGT/3u518Y6/yUkCOFPlNtz+aXg+M6xhishyG1Qd4l7l1vkqc
	HpnwQ8SAaDB+8ab6YW/Xk6D9gJZfnmsc9TfIO7URd10Fv3WalUw6rNCv4UptoV9DwV6zMOFMpL4
	MkmBDOk6ZFSF5QsXUtZvqK5PNFJ/7o4xKa1CAU5FHW4gcVUhlF1TMyPi/FPdR0Pm5w94kN06HBL
	XFaMzMfmKbz/YWG3Q28eb2u6D3zKsnSOKHkbzM/gkv47CPIe8MIMNpwf8r+0cblRgnv109ZKH4W
	TVnEINW2YNXhZM71P2/6idpovoVp70f8af2BY8AofGTUtypOKMPqF2MjvWfy9Awxu96ee1A6Pmy
	83h1PzJRKJYHqKByWLpnz9/da2Sidr6JijArkySqVhoKnwzfsMIrzRCOYU+OGoQLJOIeE01SkBv
	6tT8tTkJjECjkrWhk/KFPN+zQd9mpvXb+h0Lx0oO0Ai2HCdtwoHYrz2cjjzDtF2vWVAOPRyJozb
	c=
X-Received: by 2002:a17:902:d511:b0:2f5:3ada:3bab with SMTP id d9443c01a7336-2f58d001dd6mr10308795ad.40.1797674199948;
        Sat, 19 Dec 2026 01:56:39 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21245fsm8357745ad.26.2026.12.19.01.56.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:56:39 -0800 (PST)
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
	Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Subject: [PATCH 2/2] dt-bindings: leds: issi,is31fl32xx: add support for is31fl3236a
Date: Sat, 19 Dec 2026 17:56:22 +0800
Message-ID: <20261219095622.112833-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219095622.112833-1-jerrysteve1101@gmail.com>
References: <20261219095622.112833-1-jerrysteve1101@gmail.com>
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

