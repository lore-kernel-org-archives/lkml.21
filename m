Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916591;
	b=PZXtNu+bNv+Ffoo+WQGu+5R9bV0M2wGghxWAsoS+uOWTyVBWCVoLpd5XT6AoYLunTbc5
	 WTHrfCZPVJmNSTD6+KBnPWjLgE1uz0sOVTsGSiYeIHJmcHVkx5tRkXsSG5Xh4Ua1Q0JIO
	 Rx+i73shh5nGEG0gTYIas1vN6zOC0/iqwKD/McEoKO1TfUEroZW3Nt35IV1CiNCwZJMQb
	 WIpywCugHzfPWot9sKq6uro0Ur488UJd9CrgoPGXVZCoaMDu5QD4HaLN8jEAHnlpq5B5a
	 4Ne8D/ab232h9ByeJMLxal6Tq7gahz+M/LBhJ5DWiNRQtY1sH8NJGz5Yj3kfEn8tBzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PeqGRlTa6kFl30bB8ZwYsek8E8ODpTJznR/SwUdHOyU=;
	b=2TrU+3nEAHdqsJIewgBxfH9gknCuWjfZXobxNXbaPKDL7pEPtlrZp/LHeylOKeYbEwBZ
	 uPn/JPCSUHoMNcXdDp9PLl2B4xKBkepezoE8nQfrf3qKZWZHbfM/yXELgIbTUX9qpCAVX
	 V0an3AefGtvGxL+EWi4+uNmwPA6L3beoEMbaqk2PWRwPKCVz2UY1FRYKkHAMV9+UZ0PBD
	 jAxmfUaGjuZ3WKT2EEEO9dCxNZc/TzdenVj6sL2w009tKqKkMG67cNSHzotGK2wDkkWNL
	 6u85uO4UK6kPCZden/qoiM6494VN6GF4rlz6WDwcksbAFJ8mmTg9U14MHXmY6xeO6Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=okqG5s5V;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B69606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08B69606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=okqG5s5V
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso7311595e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916589; x=1797521389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PeqGRlTa6kFl30bB8ZwYsek8E8ODpTJznR/SwUdHOyU=;
        b=okqG5s5V9oI1P476TQxZp2yLvWKHagtoeHa+eqYvl8RKIwbgKa8zzfp+OZNnS4Ag5A
         W8U91/QHJKBpkBZHfBszlRRvsl4RljvgYZlU9qcyS/Nlhs4gbbUhoCOVqcsOLtpvvsaL
         sbkVGU+yT3Ba2d+dmxsPQ2p5k/XhJlI/TAo1w6dUFyFxvWuq9lyBBmah8oc1lYK07uK/
         EZKsf/eifT9mPyxFEVEKPzLRcOE7L72v3mf3wRyVNsme5SxoGb0A4BglEktYKH/rWyGS
         Fkjq/1hFxs17cM7URzu+smHGF9aJFK4C2mfEbAkzKkqxC9Y6VzGvKNK8oEvwfoiHatRB
         Rrug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916589; x=1797521389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PeqGRlTa6kFl30bB8ZwYsek8E8ODpTJznR/SwUdHOyU=;
        b=dk5WC9c3+nIkBPt18C8DsqjqqghttpyHlSh8wcD41FPrR7WPJrpwWiZjTu7W7PKdB5
         nkoKveSkOaJe2oxJdADTTZgUAz23jaLWbwfky8vwHrQCWqw7Vtm64Jf3+CKTlllHHA5W
         VIiuAHsiHagMgm+LGmFR0YpsnMM3Zg5ulYTXrCiXUHDRvab2/re3QsFKy/xn+uXQeGjH
         2fU57WPBl+Id8j3uxDB/yy7Z13cgeK5jdGiLJy3KE8T72kGPyZmWLryhfNhMdNTKRObN
         zPzDmTh5nV09xo8kDBPQpSsuUm8ZLufiO9FjSRm0/iF/2x243mF4E/Q/M4G0t9XKm8Jy
         bSSQ==
X-Forwarded-Encrypted: i=1; AL+hErHyLpDBYRH2bcimBjXbnU2mDuvILjmk0UyeeHF+htK+xO0QpdeaxCYhh/85DzNP5ZaV8sJea8j5cm5yKVs=@vger.kernel.org
X-Gm-Message-State: APuU4Z88p60/I/i+nivQjBCezFSMNKoEwPSvetCbLopypRyK/7Q4U8sz
	w+vUJWUMYgsg69Ne1nnkihz/WzfC0+OZL8skt3+SGTNqzqGf1miDGVTL
X-Gm-Gg: AZFdTZdPRIGK0d947DKcEKbGYQO5fhHDPhqnGG7tbltZRyZL+2lQlnnJzYTWyte5ppw
	v5Ma+9ly01Zh4K+B7Vagy/3LKk0gSK6b0x5f37T2JxeKIl9P9hmo8borqWHWf1JLJwYol9O8J2E
	O8MquGfPTUF9AHLNTilnLq5UEuJ1/1OuhZpm2DnebCImA/G0QpRKlX4qN38dlnfxBjl+h80GVg5
	ZpHCI/4QCUAiPTTNACEVjDjGwdZ6FQcawW3E8F6nWWpL7XX2ngJimOVFaqBYpayLDkHg+7o6AEm
	NxC1t41gssUeX8CzMWc9vInsT1fEt3/13K9DcHqYFJsWCKiO37yLsv8x7YUJYpn0ykbgAKwfSKl
	hGQAakBDoKMZc0yVqDPNySeru9u6LyvAUfEc5qkT0R6DvsYTb2AU05QKJgRWm2fjOi9ftsSJwUs
	SG1YIGiYVUvLMMQB2zwoMXv7AEifRbdv2scGkjIiQOfLrKhjbp9d6K3rj6AiipLtmLubG1nOrQi
	1xqg+OpCe4LlK89W7+s+OFhuHHhB0y68deqp2qM8G+w57UmLOBQpNksmKjUhIr/c6Ls41IYOG5X
	DNCQNBTHX9pbltUlOZRinNuC0LVKOLQHiSykhkB8rGNj4v4ohoUPTA==
X-Received: by 2002:a05:600c:1390:b0:4bc:4e6:6a6a with SMTP id 5b1f17b1804b1-4bc0ecc486amr120985325e9.3.1796916589417;
        Thu, 10 Dec 2026 07:29:49 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm53997405e9.3.2026.12.10.07.29.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:29:48 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH v5 2/3] dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
Date: Thu, 10 Dec 2026 15:29:25 +0000
Message-ID: <20261210152926.355111-3-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210152926.355111-1-pmazzini@gmail.com>
References: <20261210152926.355111-1-pmazzini@gmail.com>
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

The A523 and A733 have no PA pins, the A523's PA IRQ bank is not
implemented, and the driver no longer counts it. Go back to one
interrupt, and one debounce period, per implemented bank: 10 for both.

Fixes: 11f25ac56372 ("dt-bindings: pinctrl: sun55i-a523: increase IRQ banks number")
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
---
 .../bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
index 40fd54af871f..651c11de1447 100644
--- a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
@@ -38,7 +38,7 @@ properties:
 
   interrupts:
     minItems: 1
-    maxItems: 11
+    maxItems: 10
     description:
       One interrupt per external interrupt bank supported on the
       controller, sorted by bank number ascending order.
@@ -65,7 +65,7 @@ properties:
       bank found in the controller
     $ref: /schemas/types.yaml#/definitions/uint32-array
     minItems: 1
-    maxItems: 11
+    maxItems: 10
 
 patternProperties:
   # It's pretty scary, but the basic idea is that:
@@ -135,8 +135,8 @@ allOf:
     then:
       properties:
         interrupts:
-          minItems: 11
-          maxItems: 11
+          minItems: 10
+          maxItems: 10
         input-debounce:
           minItems: 2
 
-- 
2.53.1

