Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969314;
	b=t7JeLbUJg8LYVY+xkeXhcUZ9uwIR5fXTfn9Ou3JFM1zg3xFH0iwcZKHCyBK5u3Snd9eU
	 m5VyzPp0wkdYoDKVWW72k1PCDPMEScV4KTqvgdsdZgVZvYQ+4DN6bxh69PLtrXn07QnYz
	 1CCmRObSGzjWIeaHSkEQ/fyi0A1kGu33/3+mbfuMox7YgsdItOfDz+sFkfjLk9XrrUK+I
	 /tRv4gPW/hRSekz9xM98IQFqmFuP825GmAbppWN7As4JGRDIxXFQGe5lvjHt/98t2fZEj
	 oaJ36GmDznWi5VdgJt7yXQAxZUZT7GTFJ+7rVa2hUMgpZK7JsN6EuagneAeiWFNViWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aszhETH5IiMZRHiM/OgpubJ6Qgi/oxnxZFiG3YAg0+M=;
	b=3bzFwKZCH+AvbyTbEcN8JXMzPBhGVsENyWZjBkWCYn+rOUqKnXDThRhbShIr639zMkOG
	 Nc/QNhZGGY3CIUVKki3lOIiM2hsZwUxmzgu5HdTCoXR3SVEvQjHJDZF+2Ks3gHXdYOr20
	 lGoAdUl9drw+G+raDmsgHP2Orgz3gBZsW+9A9rxLJB3NLnPzY58rBzC9wPAL8/p2b0SHn
	 W58DD0aJwtzENSUFueGqSytEdU4o8evE2P8mWSGodkuTv5z1Q7KSr93/UW8+29HJMYQLN
	 TaUFCqdDCW6w38hTcYwIIWv0+V24A4h4tmIyWxnbTTZXxjOyR9FqdscSl9tn8HMHV4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=embeddedlinux.blog;
	spf=pass smtp.mailfrom=embeddedlinux.blog;
	dkim=pass header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b="0uu/k450";
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A32B606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 16:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A32B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=0uu/k450
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b0ae87069dso3933397a91.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 08:21:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=embeddedlinux.blog; s=google; t=1795969313; x=1796574113; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aszhETH5IiMZRHiM/OgpubJ6Qgi/oxnxZFiG3YAg0+M=;
        b=0uu/k450ap0rWQko0cUEmvsP3wvFUt/rUJZFEsLcwjp4gUjtHuVkI0oNbpmjBp4ECC
         4ut+aGzv3v6W84hWVq65z470p7Zv5aIwVGd3nRVIB2EvtKNq8s3mzOBLZfeXsA38grEZ
         WSyNpSfSVa0PtSdt0MJ+e6uZd6ngxxba3hz3stUH+WxDOrbkOtwqKyyvmgKynfQ2IyaZ
         3d4MubClNY6M6Ql0/niFxUvE7PTVVB6HoszAgyiMhDNR195i+/xTbF4xbBjdKJbyrzHg
         NJXSg460nV/IYb978aC7zmaPHBYyJEzSXEOwf1TltUIl8cuJMpEsU/pGJYR2woGqE5Lv
         zS2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795969313; x=1796574113;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aszhETH5IiMZRHiM/OgpubJ6Qgi/oxnxZFiG3YAg0+M=;
        b=U96saPQWsr9OMtE4UgKn3kMSRmYWgMpOSsPVvhdmVgTG3RfHS8NQauJZLWzB1xIWtP
         Ui7O0pG5FyNDbHnKv+dCYHO4tHbOk5NE5+kargCuCWYokzcXOrWEuFsHkXlmzEQEJxnl
         TWRdZXHDnXhBR5ZY8H6dp7ZIMta832ogiIhjvD6RVnxNLES5z3+UFiwC25g9k++lrYG6
         7g6MZEbukeimPadpRZo+Dgcil74w13LCgfOjmDb9xpvWGjCfRpabHjEjubK0rEnC0oua
         OpxZ/MZbDGRLZ/DD2PwycxB3AxsvmSIPwEg7AuCn+UqjMhJ2P7b5tcmUda+S3jffoxPz
         scTQ==
X-Forwarded-Encrypted: i=1; AL+hErGHkkdNOpO2vY6pHsXlVTXV9Q3fUOLnu00JuREaCjnE7dqRCxiijV0gAw+dOpPpc8Fjd6RJ98yyHbXR8x0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1cHkuaIoVRwJotSWBlYSNTg1O02cDRvlT+h4yca5x0gxWXCd/
	XtrObCpZj7n6czKtUj3AQCgoYZd8qRrnjXG1ODnyUf5v6JdNmZ/VZb3lYsQBIoIOIvd2
X-Gm-Gg: AZFdTZfBPaXqjQ6xcxqcAyfYI/RzSa/xhDPbdr5Eem84yAWz/lLTum5z8kR13u9bLik
	tIAFuNBrsKVq9Yo+AWVGFH9cmR+HglHXULW0U1gMMVeSVr/UXlhBRJF1NIht6zwu5tQ19aAJU0D
	dIWLQvUP4p4IejCDOqVRaOJKvneK6a3KUuY5kIM2slzrMtDqDM/ead3BMINw/SbiQ71NvNbGzci
	PN1aDsT8fkDHWAIwaFjv636KWzba4erF0KI1+BUnguuUd7u5Sjn49Z0goS9ANkqxrkFKCoTGqW8
	tSirPCtKSg0FCkQOdTMWUB9twnyq5FbWZKQq3romXtb+t5z9GBbR+A28Z1xlHKS929iOlO/DeDj
	N1wtjjMP3uwxzQDqm4YC5oTnh6CUSpCm1EoRv0k04hJZUoOvsb8P/wY/aazOV2UsbkdJfrDJNEa
	OfA/w/w8G5ai1agO2ADsd8MROMXsm98z+MbuqH/tlWXimPjyJVuT36a6IutPKUa2Y0Ksu9vjU86
	YoihUjR1Kf1SWi1nSfELSP49bHFg4nitgj/zfv8iyWXWdlBWzA6uQg0CcCiiJMM52uqu/pNJh+P
	MhxiwbZux0pUMuxecWepO2ELkOj2r3nBrmiHlU+juGXRkHl1qW/vKPT/TqfntA==
X-Received: by 2002:a17:90b:134e:b0:3ac:9a5e:9ce7 with SMTP id 98e67ed59e1d1-3b41c96764dmr31787118a91.49.1795969313397;
        Sun, 29 Nov 2026 08:21:53 -0800 (PST)
Received: from ltu.. ([171.245.23.133])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b792474sm23367352a91.3.2026.11.29.08.21.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:21:52 -0800 (PST)
From: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Maxime Ripard <mripard@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>
Subject: [PATCH] dt-bindings: nvmem: SID: Add binding for A733 SID controller
Date: Sun, 29 Nov 2026 23:21:36 +0700
Message-Id: <20261129162136.4157306-1-tien.nguyenminh@embeddedlinux.blog>
X-Mailer: git-send-email 2.34.1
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

The SID controller of the Allwinner A733 is compatible with the A64 one:
the eFuse values start at offset 0x200, and the fields in use (the chip
ID, the CPU speed bin and the UFS calibration words) all lie within the
256 bytes the A64 variant exposes.

Add the A733 to the SoCs that use allwinner,sun50i-a64-sid as a fallback.

Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
---

Notes:
    Checked on an Orange Pi Zero 3W (A733): the chip ID read at offset
    0x200 gives the same serial number as the vendor kernel, and every
    non-zero eFuse byte lies between 0x200 and 0x2bf. The vendor's eFuse
    map puts the chip ID (0x200), the speed bin (0x24c) and the UFS
    calibration words (0x260, 0x264) in that range.
    
    The node will follow on top of the A733 .dtsi under review:
    https://lore.kernel.org/all/20261126-a733-cubie-a7s-dt-v6-0@gmail.com/

 .../devicetree/bindings/nvmem/allwinner,sun4i-a10-sid.yaml       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/nvmem/allwinner,sun4i-a10-sid.yaml b/Documentation/devicetree/bindings/nvmem/allwinner,sun4i-a10-sid.yaml
index f67470b8a..52de91285 100644
--- a/Documentation/devicetree/bindings/nvmem/allwinner,sun4i-a10-sid.yaml
+++ b/Documentation/devicetree/bindings/nvmem/allwinner,sun4i-a10-sid.yaml
@@ -28,6 +28,7 @@ properties:
               - allwinner,sun50i-a100-sid
               - allwinner,sun50i-h616-sid
               - allwinner,sun55i-a523-sid
+              - allwinner,sun60i-a733-sid
           - const: allwinner,sun50i-a64-sid
       - const: allwinner,sun50i-h5-sid
       - const: allwinner,sun50i-h6-sid

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.34.1

