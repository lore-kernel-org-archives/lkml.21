Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796511136;
	b=gzou7Yn5w2yeT0ugxBpYVr+NCV7dbLsqCO6PgER0TNaS4ySUz5RBtMeKAHqzO8h8qQKm
	 r5DefyPChLenPTUQGA+3g8Vy2F/S/pv3cB6SfvRuClVDRsiXlyIkvZC2+l2Q/FlWwE3MP
	 lw5NNZbgypJhAs/oQTj11JJls8QTekldzmmxNdCruBe6iLVOuYt0K0s/REIUI6Xak7FNL
	 TEkj0Toy3yQKSZz3pMPrA97QA/S95key0j4/QR2ODY1voDb4jqcjkl1mUiEw2uEIG3XAw
	 xrP9iVqR1Ezyx7MfKnUAsZK74Hw/wFjcrN7dIT2h1Itz78j0hWo4T6v0h9I/n9gxGGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tZ0brOwME/9FQvFniu3UXnbKQM5ig4aBLO/kg03Naso=;
	b=q0lhGX26FKnGoItmWu62Kfh1fxquFt3GE3cmIRJG9RD0lI5IqVjuuS3ECVEcIYWnB9fM
	 rtFkwKO+UnFxTHTgLeQBWotctGqu0sT8H68OK9rs6E5i9+GVbjlOGFl273EYCWDIPUfKF
	 IzbpZgIHizI7AnbqPOLOj3wGfbIXXGYLQp1oiKQZWlm6i3rBlffrLZUVcPH89JBRbqOnX
	 CkYCXGtQEmzrWMo18TFiyuRgx+tIm7KYlL1u/Kkhxu4pb4yr0BlvNhhRQXoudXg8MqRBB
	 z4bntmI2XlY3LxQMe51g8mMK6bJbu+yBVX+PuHDvCwCL9J9jBlJLoQICuWCSHCUgIGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=babYIVZj;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B02D606A330
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 22:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B02D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=babYIVZj
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso878555f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 14:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796511135; x=1797115935; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZ0brOwME/9FQvFniu3UXnbKQM5ig4aBLO/kg03Naso=;
        b=babYIVZjVTr3jztIPqQI2BqKXMTQ2KNn/chorSvv5n4e3lHS76A7B4eZ43TqtyCsSB
         S2EqtpUDbv/G9cAyFsBOnpghfWU2WkC0QNqjfC4brxjfZTuoXX3vqZBPG9LfY4QQ5NKw
         uujwJdNKK8WqCYF1kdTL5l8bhIKO3UPWOCRDzRkfnUgZsmH84lxZ+hEOD0fk8+5XnRdd
         1gA2LJXl/tYvDoqmiKNoPRGVzZR7Aw42bMmDkgGyMEFhjBxO423Luoh9Df4JYLPznZaN
         WZrzrKBYZ9SvlSAstk0wn2UhLxeJXNDQtltPxJoDJBpGToEQnQdNGYvP06LfiX29HKN4
         uQ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796511135; x=1797115935;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tZ0brOwME/9FQvFniu3UXnbKQM5ig4aBLO/kg03Naso=;
        b=EjLcxhYwbm3tH46d9PHWjJSqVebyzWkWNNz1Ow4k3yq1pJbWUq4Jld1Xz6cMM2pCGl
         IFZ4P1a0nuWF8PuuMVOCNH6BX391tB01qHos+j5CE8MdMlbFLsu3GyvvjVbNwu8/J1+8
         00DcLbqFEw6J+IifXVn9bz2H59rs7N9WutWME6xxOqC2lXC6TilyNOVmpmICe5RGkUuV
         DjTVcVV/FZV6lvieXKG/MFj7MSisCxsu7LDUgoHHqbQBr5LAwHc/MpmeX2TqxAaSUNf4
         pbE3oT0dT7D2MpneJqTewPb61zpN1EWprluMGAzKRUr60CBN4r6jL7RJJ8a8KxXbbqmg
         nf6w==
X-Forwarded-Encrypted: i=1; AL+hErEjiyHClcju77SbuBl95NESnVzWRYYN6BHL2XmuDFTRo87aTENEy45y5ReNd3H2PI94CBF604Ekw8NhZlo=@vger.kernel.org
X-Gm-Message-State: APuU4Z89sgjrQOhboll+Vh647H7LKqN8d8SXPNTf4ZMxjOQigIwtuLsR
	M+TgN3a0zJZsFqOxgWQief8bRFKnnj/mv/Em1p7xOqjBqRF15IBaPfW1cF2/7uh+yA==
X-Gm-Gg: AZFdTZd8AqdJ+pJA/aCtBLlW0YBaq9i3JFUCD3Vv72uXU3B9A440D5ecXUja3uKp5+f
	ZpLOEzz3B6WF/OJTPvGqnCP0KNqIg4qKlIxuVUKmMC//W1RttPZVMZ9NKzV8SDgNVjfrP1spyJe
	Ir0JiYz+lzSQCNixsoaYG4lF98aOVG60h2w/VAcYefKY7XtRn0bEWMiW9ctqcH+9c60SDrRO2AS
	Os7WjvOrikgdbnr/usSqhDsgRV9bnFBOOp673CWh18iJ47tsCMbHW57jJ6zJj/1zsW0WTYkRMkn
	bhHI/fOnJzcTqcT/95BJdh8iVhAuPmrJPYn6ie/byNGqE8QkuVncvE99jYO+MSSChENYidwv9JU
	ImretZQ5MKkSC6KMwp7H4PmdOZiDVmusBHjUawFBYqKyHwXGrhARlx8jj49BL7VVUp3onXvTHZ/
	0E3HTsuaz1M+7DQAh7M9NqzSsYcQFuQK61lm2lwijdlkqyaFYxCnP92gtCajGAeyM8A16AF2YH2
	Hh8SWpf+kKzVMk9uR2ZRsb2EfcxkxC5cc4gtjtCVk0iknJyBi/940Cry7VERZ0l1/Gmab3CRpJh
	hniUOYG5klsAolOeUWXBz7uqLjTsCBPD84izuiFWCtIho/sUseWMIjQ9LAkIKTSWkY2G66/9
X-Received: by 2002:a05:600c:3556:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bbeb8cb001mr125428325e9.16.1796511134585;
        Sat, 05 Dec 2026 14:52:14 -0800 (PST)
Received: from [127.0.0.2] (5073F89B.static.ziggozakelijk.nl. [80.115.248.155])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a2e7sm163082845e9.2.2026.12.05.14.52.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:52:14 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Sat, 05 Dec 2026 23:51:38 +0100
Subject: [PATCH net-next 1/5] dt-bindings: reset: add HPE GXP reset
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
Message-Id: <20261205-umac-v1-1-0796aa6e51c7@9elements.com>
References: <20261205-umac-v1-0-0796aa6e51c7@9elements.com>
In-Reply-To: <20261205-umac-v1-0-0796aa6e51c7@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1545;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=VFaa/Xy8B8aRmXvyNvBJnj+osyfLKgrRHbfYJguuQqU=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrFJWU3dR/ui+0otpmPJQINWd6c0FXzr+ziHIGv
 sjl42wlDgOJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCaxSVlAAKCRBimpLMgN6T
 y4JFEACAIeSO6jlqKaXpD/xDgoK2BZlsDh80+n1NZogs1p0BunqS2kqwJ+LCkRIkTTHYRZWCwLi
 py86JovMtvysK4CSfwvR5v3QMAQ4Dw2KMUp+ycQsRrR/ou8/DwhW57PbCdNm+B7cmGRWu5VOtRf
 mf/MF/iGdc2eA1Sjp2DDvoDQhd/VxyEZQ9Yd5FXVuf5fFQr9LBUclv6GHULBtm1UUxGC/473zuz
 CXdZywqknWWWBRNuMge+96w0I+G4wLIlRTgILYxFK/DIBi5k6Me1H8bujsum9f8Qlm7t3/iyUOP
 ks9zLq+0+QnjTraBvvUHcyOX1c+i4T8uHNBgmcdbyWlAROpRyJwhooDeLbGATMciLwOHrAL1dnY
 5sCHqHV2MmRgJX50xnMILwjzoQo/2uuiiL76dgRMlMrMLkYwDuKoQAC3aOJMHBcy4Zam/Uft9SO
 gESdKXbyazLD/F5XkqTYdVkWinQ1mYJKgipZeABZO5gkgFYO5TUn13NysJ7YthTS2lmG3+3og0d
 doghLa0cKKVCizWBRYYNJR49JQWLanszQBBktRaelkgtY3s8lmzLhfyQvHRlRrfzyY8m9tcPF7t
 P8a+HoEPBI1BwtrN0vv4B0BpdW/zLBnfv4L12gdPVh/RmvbYINGzCWdf5TP8zBMgYfrvN4mt25G
 jYFOetpwXh76ZeA==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Add bindings for the HPE GXP SoC reset controller. Consists
of a single register which holds one reset line per bit. A
line is asserted while its bit is set.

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
2.56.0

