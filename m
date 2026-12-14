Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237755;
	b=q94ehKfbzssJ0ejvEPHevOez5tKewgiHXG+v1dZZs/4+6C6s83DAARHQgVpCjHyDU9eM
	 OhLfsi3ahl4PBoJ4STOAD730wR6N6XjguaiqeN1LdKPQ4W8e90R0Cy0Pft8MtRy78APbp
	 AmVHM9Wca61jWmedvKcTvxwWu0UDcZi3NAKhHJ1PO9O22UFOkyztZ3NTj3AWblhnCiqHv
	 E/C7z2QBiZ6pN0rbux0G21hnfF5oRheJNE2X1pYy+GZDYkhYGjWcwf9vvaC4toOXTibUk
	 uXEOSd5d3fnQ1nukOzBZ0qd215x3u1lmgAKnEyYmGY2HZ3kAsu+RA0rwNw0Z0R3Xe1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
	b=WoMXEO3mfNuUwuhZoQ0hhypVdz1nblf7ZAMyDi+oRILk1RgyE3kC7AqPHlyRhC2AlIvg
	 stuEhtg4CCV4TZXDIWvwnbnFfBGkoLPbkdULY1H2Ogojt7tgacrz7GgWfCdPR+a5Nx5dX
	 6puLSMdfDXm4FIui+Kek4Hk9qk4Dr/eHnZJFlEnPr2QfZRTWwLP8Q5DKEuhhDOWf3aGgy
	 1t95bqvCcnpTHYxXJvtGKQgahifl15gTQ3hrbLXgJ9y9kdoV82qUw0hXlIn/9FFmD4io8
	 6h0Txu4M4XOyabjv4ejGtay9RdhIMVhy27o077v5Z7KmM2QcurAVZ4sMfIIW+bOFNVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uA3/upRV";
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52289606A6B4
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52289606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uA3/upRV
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4932b13c4ccso1828907fac.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237754; x=1797842554; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=uA3/upRVwdBHwKM8YfPpYqW9vAyC9iO2i3lEx+3WRSK4+W0j8TkbXRZFyNrOuDuL2c
         2zzYRlwNxFQm6Efe1Tu9NidjXnSVNUGk1fB6bQw9qbcwk0yVmDRS5RdLWhixk1651qD4
         pKK6gdng7rO+9K2i7xBPq+v1YN8pKnucwBw0xJAQqojEMKIpip0pp/POfzXdmxYLIYum
         rfSA/madHs2MhCk2WIQo8SyniTjm2T0Olh1eV5FFN+9dfsQOrWsbYMvpek3eZRmUqbJ4
         hKwa3UGemz2y7NyMvPzG3OUo0fgGlUZtrBEQBGQLsIyeQi/dNz2Yf4PQxAzVOwaHjpe7
         l2dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237754; x=1797842554;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=YmdzE5UhO740wDws8f59GVLRKQlSK7Ia0HGInXpV4G7zhmgqg09YBKyXMOdhT2YN/o
         +KEMf+dIX/hInvIhMVR4Olkcu+/0vmylpIRAq3Pw7a+ZW0Zrn9XqDLAuMH7hbhmiD14k
         Sl5ifGZIg64UUFNskQPoeV3DAYk1Az7i/0fYFLYlNCw+sk/jZS8FvhEBo372NJPTuMYL
         3cd+lGKPZpLlxqXOrzLPjofV1uEtWohsq7PX5CxK4kAAn8asyZPesAfvTWBq5i7JBglF
         ipYIUEzEyyJUfQOj2P878h0d0K6r05YQ5nrRAgEa0O/ElAfiA9lTqyMbjEUO3OZudBxh
         TZ5w==
X-Gm-Message-State: APuU4Z/BtU95soQLSkwotskaFzgGGgH1bwR3ib7JM5N1Ml5p9FrSCTDD
	k+fxSE51kWhaDUk5XXRjIK8ZCRx8pY2ARgjSGK5DoigR0tBmObY8Mjvn
X-Gm-Gg: AZFdTZeBslWPpewC7eIqjB1SjpQR26lUgBJJ30MzTztg/RL52ueVSHWGrIpUIbOYrPn
	gNhiFfWEcG7U/78Nx6xzI1J6R5FGRO2i3bTcZunH5GTiDoqjDDV0u9oIK8CsYY8k/1aefOOad/1
	mFqBSCsSDJ4nd+vKGjvTxs/PhL0hun3MphC4Gmg83uzT+XkS8TRYY1u4KAt+E3yZkK3PAIAtwhb
	MeDcZqs/LphnaIZFlC9igZWgJRXI+ifLC/eWZEXgA6pRby7h8W6mTo37O4WaFqVAFVmfdF6v7OB
	G6qQ4B/P48hU6ulY1CBYhJ1CqcG+g2TazZS6D2ATW464zER3hlCHeO7+6f1Ab5KHrd+vwD7Q87F
	EazDLi+vnMpzZnXFHpWu5j81LvxwZMdbUXLpq5ZrHbsUGwfpZ4HVmM3AUCdGjGExY/ov7crO/e/
	TR190U5dlxievWtKjPvJ80VqOre7LRoyadqDyETOodqqxTwZdMHt+NyJ98hA4645lTZN1Q4dhcz
	+PjIIbo/XfuBBwRcBjpMWZ+3ilQeeVBrp4lAg9khhNAy7XMoiPpl5ijwBROnMexwN/SfrFZCFWL
	Gtb+H8wz1yki9RxHuQIvPXY70/AfsXwPauMFt5ZWsXJOYfqzfAo2soQQIT2fSbZ0K1iz4uyW8fC
	+tGAPcH/YUvU97D0PLP/iE8RqVG574SOaETjUrcFE+YWc8aStkuGauOgpY3tG0ULfQF3U9/RCpl
	HaZjiqP1mnU8rEnc0ThmqAjqsv35TC/olQEx5pNveo+5SS6s8D/9HStE4eRTPO/i3QElTwg61RD
	Nd1/QULz6B8ZtRTOelG+5QtAA==
X-Received: by 2002:a4a:e90b:0:b0:71b:cd75:ea0b with SMTP id 006d021491bc7-71c621cda7fmr5855503eaf.5.1797237754312;
        Mon, 14 Dec 2026 00:42:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:23 -0700
Subject: [PATCH v13 08/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-8-e5ffcdff34d8@gmail.com>
References: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
In-Reply-To: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

The H616 UART has 256-byte transmit and receive FIFOs, but its DesignWare
component parameter register does not report the FIFO depth. Its optional
register layout also differs from the generic DesignWare integration.

Add a specific compatible to identify this fixed configuration, retaining
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index e2ca126d58ba..fc1289073241 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -60,6 +60,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun50i-h616-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart

-- 
2.53.0

