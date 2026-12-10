Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894637;
	b=u6i5s8gX8xOgDKTu5HmeMUL+QTVaP+oNKXeeIg9zLA3jeNBs7iUL/XoXMBGWAyXwzAMr
	 V0ht3/JoiRFYp8njWfrJiqJtHNZC/wlqwnEkC+qws5kO8knSoxEu2EAlOdBRFsl1cOPaS
	 1A1eOvmv7aWx2yd2mdZyTcs0SmVHiXKIopCoNKJQkrfrMMHIZ/QK1z0KHTMeXPsClwkFu
	 /WxpzCknBJj0fdcJy4QSp/HOTqRw+6vL7E4s2DCGVrO+DgeUsvmZhhS90JoLuoSqfp4E1
	 nDalsxXwWvEMIVkbdcr/98gVipKgd4/hpe0YGLs7iBHUi6odmz6DgO3lh8l+NrCsNUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
	b=k4eCN7mjVM5Cmac4YVm9I0GgATODOHDFu6IuJT1k2IUzyC4fsj1cVjlRpPw+8aFIGHYP
	 +Ttvuqkjs9kDUF9xfPMkFiOU2mS/TmazwFkweBkzwOR/vwzGnyo8MDw1WxiZooDJZ4Hxq
	 z1B8FCFYDvyRbdbuu5nJ+NezQwwYnHI3uf2AN2Rajb2nACwUHvOaCc0jkMN/ySBrtI3K2
	 ChKkQ0WYHXf9nj6c8HFaeGboRAbsNIkpGqc5x83c65I1IMIg1mVs9JrrztDkSFrq7nXBJ
	 BGhrA1zh99OnUcS3o59DllxWUz51cio9AXALST2kO+Rmp6tO0KUGBr0jTN4dVod/gAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lb6RpI4i;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B920606A698
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B920606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lb6RpI4i
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-6d68de53053so1434249eaf.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894635; x=1797499435; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
        b=Lb6RpI4iB3tDSMSKk2cPm4jdb7mWIhrMZfKTPRRKUJtZKUHtRAHk0wtCRuYUoKhLku
         ab7a/09DVYEONhQkFiye5rQDGqfzJqf86U71elF7GGbnUgaH3KI8bsQqo12Sh+FRyt99
         56RqEzwnaHyACySm027NxoC2lRYSqICRqbVBHChSmu81x/XKN4X+fZ9kcWWm5Wtk5+r/
         A5hzx+NO2rXcvL5j8qhoRGw/Ic7jO8UmjcnXeEIJGTNC1tbB8Oqj3FV6Ip1Eb+RIygBD
         eW3loSNWCMJXBxUaCTqXdALLTpH73Q9S6xVaXslqsYfivLoWGNfspeuRmvU44jc2OiKV
         CiCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894635; x=1797499435;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
        b=P2WIKgzvOyst9keli3l+BIBf9WkN/D3iWdkY16Q+WtjiN5frtSA9JiyV3U7QuCwSKR
         bKmbtI0KU5zwceVfFCEWwiUAz0R2o1unNz8i/sY0d6XzGpWCsB314ZV+EVPUcxqtE4tf
         16DdJ7IN1hW6uYAgC4i+pk/4e+9xEz2l/YMZXc545kAff8GGTrQBg5nS8AxoIcUDCkXB
         AI/CVDekXKML3A7pXZExUxe4TNKoMHZ0TFf3UyT0LvYGhAkBTkL+CBQAHUvWxiiKe2te
         bpmMqeicj75ZdmL6QQnIiQh2E5q4XVBl12jNgsECmh8NDZfuffCm4t4GKbKVnSJGZSmy
         ZxQw==
X-Gm-Message-State: APuU4Z8AGU+nxE3saL4bZvLM2vj38fUxjVH3Cm6R9c8X4RTK9LDgFLSM
	brXnqk2I3YGjKlpSPUx2jwlwwugWWlyEZAb34+N3MbJ14L4gVGfnaxkj
X-Gm-Gg: AZFdTZe7otxAembFJ3hLi3wGsVq8OiULd7+GGP5lri+A8ULC2hoDMgAlXAq1QbByeMK
	b2Io8P43igiWpeJ4WGIUZlkjlG2+M2QoiF1EwTOBq49Ocl1nDyygCY9md4KwumEHsAfuR0aCbab
	rcX2Dh/YWHBeXHDUQfagt+aUGo3X8x0aqWnezeGAVgy/XaXX7RMDv6JPImc5OvtP/OA5z9HNCM3
	l3TZaE2B0ZKGUGAzz8HsV0mVNFSUox9P+w1bAn6PnVtoG5JQc7iVbXKtQkD56AbxxE2QVC9qhxk
	ELOuiOy3LbjZ4KpxlYIaG1v4lf87RFKq2dZAE2QKd0iMfV2K1Y6+ibX5LTWRvgYVKEutstp+aUD
	uQysa9c0HFFuFaMHpMkKG+cSdXblxN6V9JcyGH7lxaAVSjmukZswMGwofgSYR7ZPZ/5d8u8a2HA
	V4r09sL5O29/hpRE0is5TEGNxrpj04OGoTfrFdGoqE2ZowQFY9iMMjaust8/nosDwCz1kGaPXbL
	cm1qtzfnI9NN0md+t9HNCZB4+wV7J5o1Hm0UqYPJUmoZQQbkEv0oJEK5uzBJXfBPSRMQVR5jGPM
	ZAZYM7QE5ElzMktjIz62u5WYYMZSlS6A96QhCL2glxMQpZoa1amVoATltbr8Bd+lsRfmCngjCra
	QWTHYOX1jUPH/E5kOk61G7Pr95LMDUhuRiicxjNCXVm7rW4Z6vNrijlolKH4yQi3QAGZzBkojYR
	7QZ9ssQkaFBaeLScRMhWvfKvUiJffOjT5dNtzVVhNiDEFxveGKjcM/dnohWsMGL1t0qyK8hd0ej
	Dc=
X-Received: by 2002:a05:6820:5709:10b0:71b:d1db:4af6 with SMTP id 006d021491bc7-71c29cacf87mr2766038eaf.83.1796894635704;
        Thu, 10 Dec 2026 01:23:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:04 -0700
Subject: [PATCH v11 05/11] serial: 8250: expose RX trigger controls for
 custom callbacks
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-5-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The rx_trig_bytes attribute dispatches to a port's get_rxtrig and
set_rxtrig callbacks when present, but the attribute group is registered
only when the port type has a static receive-trigger table.

Allow a port that supplies both callbacks to expose the attribute without
a static table. This lets integrations such as Octeon provide their
FIFO-relative thresholds through callbacks while retaining their existing
port type. Require both callbacks because the attribute is read/write;
ports with a static table continue to use the existing fallback handlers.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_port.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index cb882a388e02..15fd4647bb6f 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3121,7 +3121,8 @@ static void register_dev_spec_attr_grp(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 
-	if (conf_type->rxtrig_bytes[0])
+	if (conf_type->rxtrig_bytes[0] ||
+	    (up->port.get_rxtrig && up->port.set_rxtrig))
 		up->port.attr_group = &serial8250_dev_attr_group;
 }
 

-- 
2.53.0

