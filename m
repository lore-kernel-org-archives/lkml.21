Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237753;
	b=noc9Sim4kcZYqZAghHLNBQAU1rrDFKEFPTNlJjBSo4K/xsyh/EHjt19BAVcDhk0CYFX4
	 NdisQsuImHb/Q7np8tssYYnW7s7817XEyZlwNf3G3K0bw/wzq98HSBKMGI9ZBI2kDwUlb
	 wwS3WjZSV9mBFoU2L/QsM79mT5+X2YQN9o/PJcBoIdKklTT/zCvM/BmkQTwg2HvXN/EwQ
	 qCxvbOjmmkb0+zLOoQqevOBRPtDmYO0g5c4C5QlDtEkum6hE17Kfn97YsfVaLXWPb0Ysm
	 pEeETOz3HNnJYz6/aXnox/zycA494D7MV8bAkzxY9pqS8Pce4kr29vmwP9XHXZDokNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=7jdLI3D3Q4w8XT8lV7/2SuSSXiq7rLKv+3hZHRDG3rs=;
	b=E5BGz7zX86aNd8Y1VFSkn50NxKOy1t4QU5biU0572QYmhgxGppqYalwneHWC/5X4ybqi
	 0tgP6uiozUufCZ8T0oC2DDCvLZ7DUqgYZGc77mr5aMXsI6/owKVO18KWD2s4SNNcx70H2
	 Cv9Fk8SIN2N27Ld3+usXmDQ/Bnw95ZG+6cn8b2ZNiDsSEO62RLQrrENyraWYHCYdeyrH2
	 w77XRTnVAKZSnuC7m8kdpKjjZS28N5IcmdCgL0lBa7+zstd/XArpN0a+e8ktz4Ohd9wYY
	 D4HJ/S33dVluzU7bVUXFSwvR+kA3rhfHMwFseEQQcsQew1A44BmyS0BRxEDWSwaOyHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ucgma1tx;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D66B606A684
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D66B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ucgma1tx
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-86448194350so1728698a34.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237751; x=1797842551; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7jdLI3D3Q4w8XT8lV7/2SuSSXiq7rLKv+3hZHRDG3rs=;
        b=Ucgma1txTu9qaqf5EaD/OZgFBYkg7bmNGlzkhpJrmYvYaW6oXckhgoJhXoBCRzAL4r
         Ary2pW9MdiOpsqZplzFXFPBZMzWEs36mGs7dUh39T32/6GO4vO1zWsZXSNA+B3gpKTBX
         /HFt3p7jJ7xk/c/I6iXNB3RM8ipnSERQL1uYn7+hIaMeaOPFS9/6KYgC9V6fWhDhrD0J
         c33ZRNQGpC0Pq8DviE3S0v3Nm0PuQO2nKQTy3ArFW0P81SCo77M1Ni8GK5Ewbopjbhho
         lhj4cyHteMb6JDm7cpPZr0b3FCEsi7V55kuGYtl23Dnxm3Zf7y6peq2u5kfs0k/pN3gX
         W95w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237751; x=1797842551;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7jdLI3D3Q4w8XT8lV7/2SuSSXiq7rLKv+3hZHRDG3rs=;
        b=d0fsKYVMrE206jOWRvxtLEMEU1QqdKlOxmvy05fJvAanLiQZ6EOF2mwXVtIXNXA5nQ
         oe009FooFTmDNu+nDzdKEcGCEGyJsIoy2YRedSj+ANvtCmyyCzwUmo1L3wOOWWTNSK5G
         QLBVxk/GqBmbl6k1VFyFyFVdK6UfC7aqwRhPhnUZIH59YTwyUGcGVyVf8HYLPQ8Cu4wK
         +98RVlw6FX+Do98dR23ddvEHuXONhyy0ITt6fA+JzYWq0qSUIgzqj+D9bbfS43QqcR3P
         o5hIivZzv3PejqltzpaSZbhokUU3PRg+RpfZShCSWxSsmkEDA6wguJ6vhqds2APQl3p3
         aPSg==
X-Gm-Message-State: APuU4Z88Rm4iCWUYYghQG1edZDxDgU8vbwaNv+OsQXB6QaNh0iH1f+FT
	AOroXIhhOQ29bCjRVPRoIpkQcOYyHReyXBCbekYQOYaq5P8NPGfnp7jx
X-Gm-Gg: AZFdTZfzCvu4NQW4T9j3BntgZ1TIP9BQiuX77ae5bjEYwtHwfs0Klm5A6RUEvEt5r08
	x88TRYtLfAGchHvnNYSasskiBxjIg01ZK4IexI7TybHdLWtsl8Rk4Fu+jCAMvdM3RvH6OmMBGVB
	FEjfdeYjooOFVeiuxpksLhldUgfMGk/8tOEjyYXEsuDtj0XYM0Xyxn5gg3dshfJbgZ24anUsvgB
	b895SeDbF03cY4Zs9mtHO3DbCIAOS8W8oc/E+YVM1Iu6kk6lHZirKezSnpVxDcofFf1KexrZltT
	aiPpjZuMMbVwQSJneIcd7/Im9Ad7bZicQvS83ffGxY15qZCXuXGwqhRfimZst8gDSneP4gUYZ7o
	DNBBVsXBv9bkKKH4BJcu3Qij9A0uDB2SdKgWXkDkifCHNzP7fr6tBrV+Cseb1Y1HlEhBL/0uhhj
	UYBqBKP1S7xvHQ+1xSp0uzXrMIU5Mu3Bx1jZBzVDnqhc2of+zTwU3FogVpS9q9MVTqi/1kxEIby
	TcpnB22xgXb4W8I/8tGFmSlHpDg9IAqWmh3PQg1sb2Xk7E0lZ2CxqdR2AGj50BidhXJ9P+pqcm4
	3TzBxVMJVzCzpQvzRg6GV61zZ0Tr6vP4SoqcEhMnleHuuIeJz+o+CbESt2D8w/EpJKj7xdExmr0
	N4+0BNBzWCnU6DrqY8zJlD8vfv5+dixRKdsz7M1mkj8tvpJmDWynDgeGvKQ5mXZMrMaediVJK4m
	hDhPB3L1oN8zTtE7eywFDjIFjlgSRCB1rK/zslMEk2I0CbuyoEa7t2eYrGJF75VBZMIfDhtviW/
	BUz
X-Received: by 2002:a05:6820:60a:b0:71b:89ce:baea with SMTP id 006d021491bc7-71c623c1f33mr5510069eaf.38.1797237751149;
        Mon, 14 Dec 2026 00:42:31 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:30 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:21 -0700
Subject: [PATCH v13 06/12] serial: 8250: expose RX trigger controls for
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-6-e5ffcdff34d8@gmail.com>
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
index 9aefdd227251..d01e756cb521 100644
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

