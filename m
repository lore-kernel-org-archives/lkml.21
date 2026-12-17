Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528246;
	b=4HB3L6Tg7CR/BsI9L7tQnD15wZUkSLkyNBdZ9A4UBcD0x/zThwlZ1n9B5kY5XcA3bGNZ
	 2rDsCpUQwsxf0p/KUUGFrAd3yGpXMpVNXtoYXmQveHzuGOn/gqi4KRI2p+X4e76YD6QWX
	 oZjWSO+CISlrHvL6KSXbZSpsbcRt+GQrtHmVHX0Uz9BKMW+Eab1hiJUtAsj7wjSPaQzEK
	 wCnpZE44XM7Yo0s4Sded/rUNRV+jx1cTMS3zSzB8gfonCYu4++6qvUgxBjG+hr+NGcMEm
	 MsHBd9co6VFoH/ZOrknbEYmy561XCsi3llHQW/yXlpl0VvNzo6J/wIbzuJFdKgCwBZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=IMFdCe5KUFwcbMq+2r/UDZ6yoFY8EkHdgZ2lsD3umW8=;
	b=AMVipBnXH2AUl97ZBxiAIbVu3J+tB05z7u/mhxhUesdnHETJ6+UQyubEyYt+IG13BSqJ
	 S+HKdYa6c8MS0QwprUFrr0gB86BSe4UTbCv2Lt5+fR3L5ziDPWGiI0zqv5/SzVonn9yPQ
	 F7VuybKENGS8y+QJgP+oVRqz3BXA7N9H4dOnFpnPz8yD0IPXl+GY6yn1hzWqn1HlvoANJ
	 6bHwHmXvg+5cxMVi8rY6Csy8BoZzPdpPd9mpf/r6jGWImFKIouF2pXb1YMfkUgaNsfZ+x
	 Ggy60yIG3S32Fn06l2gX13F/FJG+4/1n6+KYelb6aIqn+Et+mliK//v8Uey6Xe3dQog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Nublv0g9;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6427606A68F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6427606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Nublv0g9
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso790574f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:24:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797528243; x=1798133043; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IMFdCe5KUFwcbMq+2r/UDZ6yoFY8EkHdgZ2lsD3umW8=;
        b=Nublv0g9b8wg8lhoIZE1zkkD4mdRnHWvPT0dvZ6uJN9icTqQGybamT0uBuctkYZA3S
         DhSWi/AfmhJ8VIcFUMUBEjkYxIbgY94nykQpzr69z4I7lNaGsn+3twfukZ7JfetR37pb
         blLHns2RyrZKHtVeCo0CA/sW5gwmqfRN6isZKudhUdXpk0ZT31w4LRq8cnjHgPeYoj03
         +LD3ReSATEuCWIbcd1fyxtAgkpSYduuR0H6ZsuKjTLn8G8t46TOIYMb/766zH0KIqI0Z
         zWM5Uf8SPkvkoNjfZYaNcElkotGgaTIlrep1OBM+0KYeroSfYR0RkY5/P6UBG59gTGpl
         46aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528243; x=1798133043;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IMFdCe5KUFwcbMq+2r/UDZ6yoFY8EkHdgZ2lsD3umW8=;
        b=2v+Q1OIHMUUW9eU8nt+eDHqYDfxBz8ot12cSzSL909zsNGhsYFekyZ0UzyXRDhqdwQ
         RF3GtAFGF3cVWRHbegI622GfZpWzUEaBGDsVzinbbjcah2mThSrwhRT5DIZ6sEe6nbi8
         8gSiQcySKO9f6ONsDXVUS2XG4YjSqeUtllXlBZmaK5yCO49JBxz/TQJbhcAan0qDlT+l
         8zaDoM8HqAr5LQmbSLppsE6fkE5opkk77CWd1Z4CpZeSIuZcCodFrqYkEBOX4JbFvVxc
         yakdkzPTZcR0G+xxLgic8zS/i9QqxwJe703uzI/DnVLVOGhA+5t+M7Ug6ikZ4bXZ16l+
         Cf6Q==
X-Forwarded-Encrypted: i=1; AL+hErGm+NMpJ3oWe4mICf1NW3gojlrCnqcQn93GcWtfQRtCyJrdBqBBkh0v/HHn1SWW+aPPCiALcIekEaogB1g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgo3WeWaCkCmDPste9umhrH0EQhotYt/KaN8hBeeYVOEvm9k66
	BP7FN3QUCA4s19w/aWpxPidfsB72n9dV0mdPINqxYvJ69TmfYHhsCNh/2IJXd7WinsIINgZ9+WR
	eWt5u9g==
X-Gm-Gg: AZFdTZewwER7aTZGvSOabP69+U1Dx6nCAcPAYnhOJ7SxfIieG1lgvt1cH3+SnGO8XwW
	YaLhqcGVtdNUEIJ9drolegLpy0kReCGLCF5URo4IIl10wCJQhgIqhElFkVfYZhnawygr8Jcu7ik
	MgtFJkdhp6sF+r4SkMtLY1FE3IEjS5g1fiDHG2B0sMOpkNGlruSZLuuneYMq1LVrV6eZcwWEPnU
	/PmVLp9eTRyyp89AfVLwOy+nVfD5KNc96e1IhUVp0NozUBAk8tT/MLB8tV3NG/JlcqTXwiVDX1n
	sWVuq75F5hUrp8LBXTQRCCMAgFSXdClNqEuEOvw4XToCXiD19xbb92uOnFX0zi3awE6bxjWU1HI
	ec9KJdkC4B0RgnvelZ6Evu/b4rKFK/cCWfI/5KXfbCQpXwDUBRAwtZGrXW23dSTnFnyKXkddtvF
	PPH88W1loEpmFA35oPaSzJpdlBzMZ8poR5eLOsy2qVQeR/clXewqp2ZpYe6EJ2vbJqzTIRgrB8f
	5oVT2Lx3RVhkaMpEO/BYYcUxgfk5lcRXkMsCbKoDeJ7yTTwpfto2Vk4DKJ4D8c2bS1l5JEcx3JD
	GmuvKu4sqTkQueyTiYd3WRKfvIyXKcTbLjE4fBPEmmqzMEsnhB6UFmaGvLvC
X-Received: by 2002:a05:600c:5397:b0:4bd:980f:53c0 with SMTP id 5b1f17b1804b1-4bd9e0d589fmr42681735e9.26.1797528243335;
        Thu, 17 Dec 2026 09:24:03 -0800 (PST)
Received: from [127.0.0.2] ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3712e39sm3531625e9.5.2026.12.17.09.24.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:24:03 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Thu, 17 Dec 2026 18:23:36 +0100
Subject: [PATCH net-next v4 1/6] dt-bindings: reset: add HPE GXP reset
 controller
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-umac-v4-1-5b09ed224277@9elements.com>
References: <20261217-umac-v4-0-5b09ed224277@9elements.com>
In-Reply-To: <20261217-umac-v4-0-5b09ed224277@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Po-Yu Chuang <ratbert@faraday-tech.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1617;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=2vymrweYYqssmaWrZsZxGrsTkR13twRcRwSpxxa1oHQ=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrJBqkeLE1xjFB1kd2tYZZSShFWTx1vkeZdQCSx
 UB8U6D61KGJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCayQapAAKCRBimpLMgN6T
 yzWbD/4+dRW8dlAIIZgFZQqeDJ/v4+QlCwfrh8cevPNgGQcyP97oIjFcxZJSLX/Qa2vCA/hM27a
 XB8XLcUbfgoDq9wwECx6DKM+eGh5HsnH+9QeaauOv0s4irBtl22CgNwic4BxnN2Uy0INuaRvG0d
 7ioWS1BKnt5tYnjhcQdOpbH4oKli0ezPNdL7dDwi9gmOFZV2FGDQnoZNLJ5PDBC9BWhaj8xOC11
 smDZsFrWZRB/0YkuP112gn2I5DEeBdVojBkDOkKmmhSqohzXUloM6kGmMbc9a1GySM/RTNbYX4v
 ATs38whu6m3dESD3rANbUEgzQFVsZ1STr3Z1n1Ojooz+5Croa4XQlAwHa1rubG50wlOmJFVsaGE
 Jfr4Pf70PcgOjIj0eP2yABK8+MY6jwMX3nkWYWGHaerYARagbVeNQA+h/X6MXiDbC1NTC/1kfJU
 nuBvi/NSZKzonmJxXsLNIyG/fRBdKKuOLFwtOyzzN5hrpcRtvQ4pMgh1bNhl8QCm1vpoWFR4GKi
 ocJ0YzBtGYwMZeiI0LN8ZhLOi/KfIwP+0VygEs19kBz5MW5r4cOFLlOK5XxFObxA1/Fb0YxfYqP
 s5VwSQSrrcpNFdQfzzAR1AzWG+cZnCUlzDoKFvXNpi4lhH87pyPgFqyEnmSZro8mzNaZsztg13E
 rvf0HtnqODtdgHQ==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Add bindings for the HPE GXP SoC reset controller. Consists
of a single register which holds one reset line per bit. A
line is asserted while its bit is set. The reset controller
is a standalone device on AHB bus of the GXP SoC.

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 .../devicetree/bindings/reset/hpe,gxp-reset.yaml   | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
new file mode 100644
index 000000000000..715e26f8fe41
--- /dev/null
+++ b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
@@ -0,0 +1,40 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/reset/hpe,gxp-reset.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: HPE GXP Reset controller
+
+maintainers:
+  - Michal Gorlas <michal.gorlas@9elements.com>
+
+description: |
+  Reset controller of the HPE GXP SoC. The register holds one reset
+  line per bit. A line is asserted while the bit is set.
+
+properties:
+  compatible:
+    const: hpe,gxp-reset
+
+  reg:
+    maxItems: 1
+
+  '#reset-cells':
+    const: 1
+    description: Bit number of the reset line.
+
+required:
+  - compatible
+  - reg
+  - '#reset-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    reset-controller@c00000c0 {
+        compatible = "hpe,gxp-reset";
+        reg = <0xc00000c0 0x4>;
+        #reset-cells = <1>;
+    };

-- 
2.56.1

