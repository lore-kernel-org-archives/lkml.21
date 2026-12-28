Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468519;
	b=zYP1U48F87bybOQjOLwzPaT42ZzjBvgeeKRtr/CC278Lsvm/UhpD92BAJX+fyzvSFg7a
	 FJiGjOQEu+Kbqb/Sl5OqgnvQpzOfv4jm2mLb7EX/thMbzTpbfcIQBGMFIkXkTGI1Jkg73
	 QLBBCXwhes0hmNqUDqItbyi6M1dl19P1oE/R12qmhaUdbeTIQShLQpNl9/pjI0WU4vl+3
	 7vM6B4Txt94Rh+qHUU9TIazVujdmw0uVvTzDoaFpsVcg5Sh3Y12SCBkf9Tnqe0UaldVG2
	 2Tg0IREh5eLOj5Ie9oKLnPbLIM447VZrEkPTgI9t1BWDjskC4x8F80EyTlK6sXwcs+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i74iYvy3n7tigCKoZQTiH5NhZ1XPfDZhKxg/FungeL0=;
	b=EiGUb4l7r1l+EbFI+Oyb3J6bvuplfHqWPVG+3lMfMWmFAFwY1+Ezt0Dzdzj8kPyZNIpd
	 duy37qaHujCtiLBo73dygaR8zpW3dVZ1DQNpuQBSOQ6S81Mzym33gTuE71i0BNp6pK5mZ
	 su0BTmi5Qzuab8l8yoruePVu/jIYUvy1LUF5Ribqyo6NsmtXDXeBGQzHUie1xCQd2F3hS
	 u6GGD2Wq9fQy8w/qzTS7VEoRSZKf7rftNGoO+2/Rf4YIQSAQZHJtP1XlWeh0ivl0J7Unu
	 1qWKFqkFhiqU4tULJdjNNIaBYLYvhmnd53khYEyZgb7IXFycWJ9LICAHA8MUmCZWkDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qnuSbmg3;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A43606A68E
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42A43606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qnuSbmg3
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c56c646b924so730099866b.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:35:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798468518; x=1799073318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i74iYvy3n7tigCKoZQTiH5NhZ1XPfDZhKxg/FungeL0=;
        b=qnuSbmg3shUvXLNGWCrc58BEMOX17n8MXLXfxcABwfaH3dgEQ2qJgkisQZ8EvI4Ir3
         dHZPgFN4nW/mkqcqFtS8qmcP/hraMJL4er08LK+E0ZPLZr26jsvl65AAJZBvpWkNd25a
         GlEHBv1AdiFc5Fosr6Kr07XyY3Gd9oxjJyzrrc95I/zv+MPeooBWQJt89f8OMfFAWJF+
         P0vW3HaqfjywTncQJEnNt1UfewvB3bFBkqbM3POAV+qe0Cys8oYdXdf3S+ipZ2UIYSxF
         K37mVbwFhm6+xwFGJ/2Y80MO6F4PXCs1lNBpZrL9QKEDxKZc2Y1wPKe3d5q71MxpCQXD
         m0sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798468518; x=1799073318;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i74iYvy3n7tigCKoZQTiH5NhZ1XPfDZhKxg/FungeL0=;
        b=MFegVIHtxBcym7p+ls2jU97YEagplAc/jf/rUYiVdk3uchxVdXI6uWoyHei1VmBRUJ
         2MXR/Ew+TISdggWAWKWrwtzVrFuGu93un1TzUM0RMrbTN7FU9ph0CpdGSSlVczgrFdWx
         5FNIGcbFmYf7O/hkBhN3urWovW8TctAQnkBPWBaQVNc3wEuadjR8TEszgRVFwUajl+g6
         ahWgNa/2OL2BtzTNBnr3LqLbUB1fUUQDVvPWCh3VcUK4vftBRrCQ1emxIqwku1coUh+Z
         IjxII6XlYI0jwQLmHglB1sOnCnbj60zA7EOAkil9VMWdOHcWLVmEHL+vyEL830Lgz/xC
         8hRQ==
X-Forwarded-Encrypted: i=1; AL+hErEYGK8ffssSoYkO9cKVXpYguqxo2jCtG/3cQuNtRl0hK8dFiCweCW7KkGOdrYBlNPprOdWOF3H/EHxZcq4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFy2h/WwkZr2AoPBPMPCpKPU9dGkrcoDJBVncJw+E+7umgbiqm8
	LvdmyfVSx/pbyZMLONopCD+VpUveIQrT20ujHUxYYU0oErB440QWfxH5qs0oy0he7A==
X-Gm-Gg: AZFdTZd8au+oefOosdi/ZpN6LIZ7qR5dbj20+q9S3ye+txEmPhSXVdV1dEmTCD86HeF
	YkQwMq6FQxUuSGRfGzZoU5U3m5P/D5gDznsvvI7bWDTDf+APk6RiZzpIn3UhROLRUnLYSe5wCcd
	LZcRzcK7pNRs8B1nmeFwnOoxY2D7AroK/0EDhDXtAM8Xzr8sD8aZFc0sT/xnf8+Vmhz0DV+4Vvb
	oruPEls3IUwUMLTCyj9eSH5BPSihkhqBLV7nFlYo321ypnXSuIhMZqgDUtXxq+0cPp2+nrORNHy
	YJn1N9y/e20OGTq6+bexp/GXggRObm89XWx2dt0hIiyT9viBzqvKqLfG0sNLRVcpUW+bxeo22/c
	8HdnB/dph/QONawkCVs0sSUjamxJz2a8iG7O4fHxhH5lI4SV7/wN08pBPmZ9Js4hw6TLWz/9LhB
	mbkOPleTwmOTib4qM11ISZKKYSLQjZA2FFcf5kmWWFRI8poq6yJlY0hupfENM7LX5uy0P8U5w+r
	0ss1ItI6LhbDR5+b8ywxbUHC5kUvA1oQMI5thDaohj8mGCOEsPjt35XTv/+sm+h29Bhrv7YSHOK
	bZigO3EjOdWBYL2r6bpa5mceGtdqNb7Cgdb+J963grb52zmOWjd9qg7q5ojBq2ugW0msv6P8fWr
	iyrLd/P8oLD8AYWScfWQbfDvyoIexBiKY9j1IsCnrcNIFByBKZTdTJcSVXMvUYqrgPIbXyMHHzP
	U5PaCjjEh8d5gcjjkWhoj5XbuiTM1418M9c4cafnmKxDqlZDP2HHH+loVHEBO7Nd2l6fSJmmSnl
	1WklbJV/SXGn5xmKr4ejCl4xg2Xm4lQYL/CE9c5b36s0MM+ONpNDlWOFWDdRSPM6cj0Q2he32ss
	HJ5kluxapp0Qlt4oRCCuXe43dz0zRPp5WxQLhPom0zdw68+FjTda/kNdWzSSiViQ
X-Received: by 2002:a17:907:2d08:b0:c55:8c17:378c with SMTP id a640c23a62f3a-c59ea811475mr1126891166b.20.1798468517679;
        Mon, 28 Dec 2026 06:35:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff347.dip0.t-ipconnect.de. [84.175.243.71])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cbe8asm774592266b.13.2026.12.28.06.35.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:35:17 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jacek Anaszewski <jacek.anaszewski@gmail.com>,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dt-bindings: leds: lp55xx: allow chan-name in a multi-led
Date: Mon, 28 Dec 2026 15:35:16 +0100
Message-ID: <183ee9a2e82c6dd35a7cab3fdfa045e6d636b143.1798035621.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

The driver reads chan-name from the channels of a multi-led too and names
the multicolor LED after it. Without the property the LED is called
<label>:channel<n>, with the name of the I2C device in place of a missing
label. The binding knows chan-name only for a single LED, so dtbs_check
rejects a board that names its multicolor LEDs.

Allow it in the channels of a multi-led.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---

Notes:
    OpenWrt's device tree of the Zyxel NBG7815 names its nine multicolor LEDs
    this way.
    
    I used Claude (Anthropic) to help write these patches.

 Documentation/devicetree/bindings/leds/leds-lp55xx.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/leds/leds-lp55xx.yaml b/Documentation/devicetree/bindings/leds/leds-lp55xx.yaml
index 67637efac3783..0a447badba635 100644
--- a/Documentation/devicetree/bindings/leds/leds-lp55xx.yaml
+++ b/Documentation/devicetree/bindings/leds/leds-lp55xx.yaml
@@ -112,6 +112,10 @@ patternProperties:
           reg:
             maximum: 8
 
+          chan-name:
+            $ref: /schemas/types.yaml#/definitions/string
+            description: name of channel
+
         required:
           - reg
 

base-commit: 811324a0480318c72c662f66b2f895998ded4be7
-- 
2.53.0

