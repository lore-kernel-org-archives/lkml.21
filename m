Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969297;
	b=dGbI40xhIqhPL9yK3eSeC/IV6e3nT75qYZJpYqCy2BhUz5j4hCl7erhqz3HH4PwQnAGA
	 eZZi0AZkK/fTJ+Op1ghFN18zDoVn7vexkZIb+ZYdjbhTaoOS8N6eBZlqPAh0JVWi6vhGz
	 DF1eL0ryWmDEohsL3u4mm1fMczIXPYQJj3a9AIXAjKPH5GxsaA8YLimFAQE9f4zJ5aX+h
	 iUWMd5b9blugyUHHqqOmA5L9eXWAfez/ztQOuHyhEv/RDJenho0jdAN+r3C/V8dUtPE7O
	 ifB2JMRFOoAe9iuw5ASXcDSE04Gls0xOr80X5n6y/H81Fa6vtuwWHoLXJxm3oqcCqVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CkoFsCVOv+AkNvYvsUu1UAEVmfetl0BTfqSFjF8gu68=;
	b=dLXmHxasIAGz11qY793TKmnE5u1/ER0z8zcBiROqW6QM0yx6C240+ChHurC0R1eqb/ua
	 ltKLtJlRhfNQmPD6LgOABGpziZs+ZQFm7keiTeRm0Xf4ewWQhx9jHXQ9c1702ddJXfdvW
	 ANeWkUsX+LhF9u2jJavTbo+AZNURu139g/BrmgEJxJtrqew5jN6YVWzny77tfybxAwh+h
	 rkEacuKAvryHTzgo/w/UaYUfChIeLixMPlZdezpSgxx+73hzPvd4cQytjVBmUQxh7bEkP
	 qF9XqZS/aeaQTsCBGoyxiLXJG7QFiKOno1ybVAwYRZSskT/pcAFkrXH+UCRn1ZYAJNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=embeddedlinux.blog;
	spf=pass smtp.mailfrom=embeddedlinux.blog;
	dkim=pass header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=eyuIEtXH;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C959606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 16:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C959606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=eyuIEtXH
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f045b921caso54656965ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 08:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=embeddedlinux.blog; s=google; t=1795969295; x=1796574095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CkoFsCVOv+AkNvYvsUu1UAEVmfetl0BTfqSFjF8gu68=;
        b=eyuIEtXHB9ry9SuPRoYKti4EIuBzh9pMLWwwUEglglVlnCivQOG6jxtKUUKeaTzGwJ
         SX6J1Ur+7E6cr+SJUOEPPwIXG6XIsx+yQl9iuWtYFGK4QkTvuX+fYLjn9+ekaGIepfDO
         7MXAx8AV2mqolTpc/4WOAQ/MiA36NjG1zAF1Yg6NZHzOt1zZ51e5fMULrrtcqnihvSp5
         ZqQYuBwLliJ4iSqi+qZA1zNUXEvr7oqcHWhP3ldcUUf5qzAiO043I6r6Wy1qMhZMTJmj
         jDzeYjkWEeQOCvywbEDZj+cU7+aC21ujsXhdViSJ3+fYTHq59k1Sk7BgdD+iPvBGWuGF
         kyyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795969295; x=1796574095;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CkoFsCVOv+AkNvYvsUu1UAEVmfetl0BTfqSFjF8gu68=;
        b=zpWEOGAbqwqXAL+1lZTr39nrQFyoCmm3oNw5XRfvjhXGY7R9Ng73vY/v4jOVoq2Jju
         GcFetyARubr3JcntUbYtnxLKOlZ9pBZAZBMfFyKbgg+2mWgHPSKgI+HI9VIR50qf9kKo
         lnyvCT/40lJicD7+iCjx+OEzMKQII8w0jrgNYjUVVG8dAIe28SPKTMn79gI4Gn5MWGuZ
         jlV2+u2bJBEJX8yKO7BsxbJQzCzbYLmWtWxMfqK4Bzb/ZO4ZC0ACanOKXh/rEuCA3luC
         2iIP5robm8GWWHEgYEXfNoRQzCJvMppSy5lBt2waV5ktPNPIzhvBS5Q60Fw0kOO/7sVp
         LTmw==
X-Forwarded-Encrypted: i=1; AL+hErFcf6csVFKHgfWeT1NiuaBAE4nTpDIQ7ooVpGt9Pb5zOmexQ63Ct93+GP2SZx0NNWpRzpW7KnA0JOK1Yog=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zIvTORJZZm5o0DOyJyje/tqMT0lpGrr1U8v/YQQ8u9j0MPYX/
	C6ocNhqIpHHbdec+DOuYm6j7PHNIvkkQHFb+rQgYAwwZWU6IaVKeXKhnFVprW8wqLphq
X-Gm-Gg: AZFdTZdONafmYoqD42L385KGlbO/hXvgJoAXr+D/vU4xH7DjddmmjpyIXRgHZx7UWyY
	bv7iM9YTihGO4mgiMvuLQUCzUUzxfZC2wF/vF8FtNmjhk00hxVGyN5PBJvEAamd1UcAq32gGA1M
	lQES1G4oIavOJPJqtrkU/vFD4AyC5Qs2Fn3EY03GqDFLxZM7/mKLv6T9SFeOT5gvqVRCVzkNWD9
	YsSt3qMZHRdBqsZyz8dnqw1V8y7qgGwFb0KkSzibZPrpAgtWQrCcwhegLL8WavaS9+AHA0s78n0
	yqxZL67vlFeOSXhEzN8uHdbV90+6kA6dZ3vZ4cpB8qmuF4+DLpIuuRyDSKcKJGlN84loh/jo4O5
	KvGO4VwsbwfYR6Yf8yN7mGRq/BeQUMuMMWfvuHPj4TkzFX6sAzpwAe66i8n7aTYgpNS8lfiq8TC
	GoZ1uzaxj8mQxc+cy7HpbcstPpRu/FDMR5QMes17yhy40eHjNbpgAhvHfgmG9fWyBzj4yr1CwE5
	aoQUhAIq/XFhWnLR7vkqRq6khoZTb91SJKM5vZ3P8YWE+26V4l/+0gzkTa1XjQ3yNfMSH/nOjch
	yvh4id7gLdgTQWGVFbBmxBWLOY6xqsM4jI6TBFO/2A==
X-Received: by 2002:a17:902:ea0c:b0:2ef:f3fc:e610 with SMTP id d9443c01a7336-2f03f1cf406mr361997835ad.57.1795969295496;
        Sun, 29 Nov 2026 08:21:35 -0800 (PST)
Received: from ltu.. ([171.245.23.133])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c6e50sm151622885ad.13.2026.11.29.08.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:21:33 -0800 (PST)
From: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-watchdog@vger.kernel.org,
	Maxime Ripard <mripard@kernel.org>,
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
Subject: [PATCH] dt-bindings: watchdog: sunxi: add Allwinner A733 compatible string
Date: Sun, 29 Nov 2026 23:21:18 +0700
Message-Id: <20261129162118.4157045-1-tien.nguyenminh@embeddedlinux.blog>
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

The Allwinner A733 SoC has a watchdog compatible with the one in the
A523: the control, configuration and mode registers sit at the same
offsets, with the same key fields and timeout encoding, and the same
choice between a clock derived from the high-frequency oscillator and
the 32 kHz one.

Add the A733 compatible string, with the A523 one as a fallback. The
A523 entry is already in the list of IPs with two clock inputs, which
the A733 watchdog has as well.

Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
---

Notes:
    Tested on an Orange Pi Zero 3W (A733). The sunxi_wdt driver from
    next-20261127, built as a module for the board's vendor 6.6 kernel,
    bound to the watchdog at 0x02050000 through this compatible pair, and
    keep-alive, magic close and the expiry reset all worked.
    
    WDT_CFG bit 8 was measured on the same board, in interrupt-only mode
    with a 4 s interval: it fired after 3.906 s with bit 8 = 1 (the
    32.768 kHz clock) and after 4.094 s with bit 8 = 0 (about 31.25 kHz,
    from the 26 MHz DCXO side). That is the A523's assignment; the A733
    user manual (V1.00) describes this bit the other way around.
    
    The node will follow on top of the A733 .dtsi under review:
    https://lore.kernel.org/all/20261126-a733-cubie-a7s-dt-v6-0@gmail.com/

 .../devicetree/bindings/watchdog/allwinner,sun4i-a10-wdt.yaml  | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/watchdog/allwinner,sun4i-a10-wdt.yaml b/Documentation/devicetree/bindings/watchdog/allwinner,sun4i-a10-wdt.yaml
index b70a6b45a..c49abea74 100644
--- a/Documentation/devicetree/bindings/watchdog/allwinner,sun4i-a10-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/allwinner,sun4i-a10-wdt.yaml
@@ -34,6 +34,9 @@ properties:
           - const: allwinner,sun20i-d1-wdt-reset
           - const: allwinner,sun20i-d1-wdt
       - const: allwinner,sun55i-a523-wdt
+      - items:
+          - const: allwinner,sun60i-a733-wdt
+          - const: allwinner,sun55i-a523-wdt
 
   reg:
     maxItems: 1

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.34.1

