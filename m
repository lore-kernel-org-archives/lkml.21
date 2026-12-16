Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391756;
	b=mzlzHdtoITAZPKATf30VkntphwHSNnw1TEtKCE1f4v/wJ9YeYsTqa3GXdAewTdOTrg+b
	 yQLZHMoDz4gBrhlY9PRB+6C07nhtD4g69tCE3jnLw0+szoT8/Y38hHiBCujBNaLNWXRf8
	 L3loYu5c9eCIr16iKVxVVmsQe0cnW03YGP3x+kFTUHdym59SguFuC+MXMHNy445NZJIqj
	 BCaNBXyxIYf0ebGqUNEsEyqCFUPYyBV8t8l3iyRaD9OxogME4gik5O+gur77pMuoZEgcR
	 TXOeJm0Km4YZKlCEmiOFeSYlcRp7HxTFltaFvQQeXGxDvtSb/01PGmJHzlYkBfi2Ckw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ECjmxlE9Ar95gxib0tLXdF8AlHXSCsDT87wB0r09olM=;
	b=p6xHXt1DoqVdvtvQqfSK7SnaX+68fjbS8ynUHK6qh+m8CAs51bTEW2de8fg3UGVW4NP1
	 KxcZ8Z/0gIirVbmWJiJluG7Uzxv29M/CYCl7UJ46H7PlG0i8jywzCLN2u6cDExu9Ed4cO
	 IGrh0VwrIImhGpG2HndhfCjZgEM6SRgu30Nm/HQikeZ9+twWjMOZZZMnRymiHRS8sRqjw
	 AIUhsxbFqj7P7obR8gkFhNz3hPcu2sOOweYcCPnMPQYcgoahPaDvoFOIxNv8WoYPOxqCA
	 fgzmUukqoijPnMjqdwAiNam6MVfBUAMB4DWKCMJNsPFXQf1KmGqQYLh4/AM3T3AsIhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMyjr46W;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0170606A68F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0170606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMyjr46W
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4adf4431ca0so420518fac.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391754; x=1797996554; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ECjmxlE9Ar95gxib0tLXdF8AlHXSCsDT87wB0r09olM=;
        b=oMyjr46WG3PIZpK0XJ0CHd4ECOBQ433p22nmZ2gOjvUVGIQM/IvGSb9JSqSgdgtZoE
         L+6bvkI7E+LvUxJ53cBdQUHEUfeUHG9QIvBoXITzgyd9rR6sFbrDx9nThx23oloG4Dw8
         DjLHAF5CnjK+rcBWZRkbS2KHabUlevnXZYP3tzcHCbgaGpWm2vnmd6LGS6Amaw+req6h
         uAf1CfL7nC9yDuirnef/Dw8c5b6Axf4+DUJMo67sTI6kk4jHsKu0CZpAsh2Huw2Stl9i
         ZhCEiAqadeQBFrn1qY9xRAX72mBAXeZ9MwZ94KMy5QFi0Fv6tm8uah/5X4Wj0Auk9BtZ
         6EaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391754; x=1797996554;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ECjmxlE9Ar95gxib0tLXdF8AlHXSCsDT87wB0r09olM=;
        b=p0ptTrIs8PLyUpqoAqFAZbuXYQjHDRA+BsPc1sn78i+bVJGCwYQF0dvFu2R1HGcd2/
         SL+QWzKgWVMYbQM/Jspi1LWrGESKBsehqOrTEXMHW04SLDids3ZGLaALjamGW1u/DXPN
         A5ZCXfYbEylyWQWDFKk3kMeI3nI9/iZRBcmm1+XhTfPZsgc4ccvhhgD2d79Ck0JeHsAp
         u+f+87xCcn7oJOxQw5s6ZKVuPP7WRLDuF1yNQt7VQ/5kqvm/uhpBEtJkAUXgjcHvT9Gq
         xUP3bCFzFQUyxjTSSfTGY2Dl4tahad2ASzDyzG85fJZK9vhxEQRmGdL16FFzF7FUIDME
         vD3g==
X-Forwarded-Encrypted: i=1; AL+hErHnCjyd6doIbiUj3gdlkVeWBX+ynfY/0kBN/AhxBpM+HTL+PVrbM8FPZolwQgRMGYyM1wBThFa652EJDQ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uENW5zfHRJbcmCszPj1O6dBq8rzL08KrrR6dZRtopURbS6z0gQR
	vGlYajfweLur9l4XiTyHd3dY9JmzmywbLkTfcwYos6KhIBOeSVRdEpwm
X-Gm-Gg: AZFdTZeC3aasZT8nijdvRT2vgW16jIo7ZprXibuXsLa1qWK9d5IB4RpWqREz6s8COW/
	GTIoVb+RU8j5IDdNToHDV3AqzS4HskQ2oztpGQYhf9Gz4DzRhy8pslHv/RmmwJEA7PfIFEFnVAF
	upnhFcEBn0XtK4/WDiMAeWG4AtnLsFSK6r5oXFfVDYnvzH7hS0Lt2PAyusNNVgSS8s+6sOyBH8G
	9dzVndUb+V3JNlcSS0Alct/rp+wNSia0cTqPezDRp6UJFpWQUtEWq52l7FqsH5LfXWw7hiwRxek
	YRuyqx6belNkd/fWiVnXrjQ4BAmCj7V1Y6l+WTa2mD91HTlOsBdQ241EdDA7Q09Dcwh1oLc+nm8
	Mn5+lZAkKeRYN1M7bygkSQ7S6B8PSep5EZrgYDP++Qb/BhDj2Ys0BGwFDNig2RJ4rqdBF+XXJuj
	n96WuCJ7UKgZ4Yw6y3RNEM/u7oCV/gIG0SPl7CZNE90TCxFl3ez9vHNyBh9ozFMYnqetD+bPF8E
	A8DB76yFGHZQ+cRrGgtidGD6TpOY5zYKZAAno7hL5zh5HzO3TxEp3jPeRzeB4EDwvW6XcBXAZej
	BFopFqQjaVv8afh5Yy9PvxPhvsSy9Qn1zW32zkMcnMME7Z4DfPVQqbVipnDJNwvrc+A9P3BzhPC
	Pd6FUyUCJeUL/3RGqo0iuSRQliYR5TGu0owbyDGcJMPptQrGR3o/sK2mPVuJy14fAU+so22RuNi
	lIKq6OCjtmGrpro3zUYR7v3Bh9QNKNMUha1fVdylefeyQz5FxpebrWqm1O+abcDAwEx28h79yXt
	3I=
X-Received: by 2002:a05:6820:4a14:b0:71d:ffa0:b7da with SMTP id 006d021491bc7-71ff1e307f5mr585245eaf.30.1797391753926;
        Tue, 15 Dec 2026 19:29:13 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:03 -0700
Subject: [PATCH v14 06/13] serial: 8250: share the RX trigger conversion
 helper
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-6-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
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
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Drivers can supply receive-trigger thresholds through the RX trigger
callbacks without adding a legacy port type to uart_config[]. Extract the
threshold search into serial8250_bytes_to_fcr() so those drivers can use
the same conversion as the generic 8250 implementation.

Keep the implementation in 8250_port.c and share it within 8250_base.
Include the unsupported-table check and preserve the existing nearest-lower
selection and highest-encoding fallback.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  2 ++
 drivers/tty/serial/8250/8250_port.c | 15 ++++++++++-----
 2 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 1da89dece800..a546c2c09807 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -74,6 +74,8 @@ struct serial8250_config {
 	unsigned int	flags;
 };
 
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes);
+
 enum uart_port_type {
 	/* Internal 8250 only */
 	UART_PORT_AIROHA		= 124,
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 39e86b3d6eb2..9aefdd227251 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2984,17 +2984,15 @@ static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
 	return bytes ? bytes : -EOPNOTSUPP;
 }
 
-static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes)
 {
-	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 	int i;
 
-	if (!conf_type->rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
+	if (!rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
 		return -EOPNOTSUPP;
 
 	for (i = 1; i < UART_FCR_R_TRIG_MAX_STATE; i++) {
-		if (!conf_type->rxtrig_bytes[i] ||
-		    bytes < conf_type->rxtrig_bytes[i])
+		if (!rxtrig_bytes[i] || bytes < rxtrig_bytes[i])
 			/* Use the nearest lower value */
 			return (--i) << UART_FCR_R_TRIG_SHIFT;
 	}
@@ -3002,6 +3000,13 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
 	return UART_FCR_R_TRIG_11;
 }
 
+static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+{
+	const struct serial8250_config *conf_type = &uart_config[up->port.type];
+
+	return serial8250_bytes_to_fcr(conf_type->rxtrig_bytes, bytes);
+}
+
 static int do_get_rxtrig(struct tty_port *port)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);

-- 
2.53.0

