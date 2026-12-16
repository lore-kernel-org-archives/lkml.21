Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388018;
	b=YiI3sW7e0iMQ8SWXvYyw2XcfrM2yLebq0QqUpphYBkI7wSLCy3pJHiK98HBaPFGzD+0e
	 Oyry5UlwvtB4l0ne8yKlUHeUz6qC44DiltpFKWfCIs8shXh+xQpTjokSPXjqUi70AVYVd
	 YzWowD7U7t4zP126vfAvbiHC0gZ6w/w+bmX09qolMSwis/gfU1gf7jVHCJmOEkapRj2tI
	 wxysVqo6RFa9A2fY0hz89R24xO/+pbwcd8jRipqFHaVnhZrRmyQ9WG8H1HHnN66L9cRpu
	 fbl9DjkK1+VeG7iQPjiCm9QQ5gqrFFkFTl/i8a4vHI4wc4PvOVv6LPu5Glx+3O88UTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=gRfQUPUIDU0MY1+O6e4iKNWtXV6o2RVcyZemAVJibGw=;
	b=pTVn8xuc0L3bbstAicviExNKqHLbIZ+38cY3qOSQoHQGJWYE1d8LVaLNQTM1u20hZCiY
	 RrRJtvxEwnH8y2Sq7YCbpuh1ddzZDvOBi0n5YVeYLb8ZNHHdftnLpXoJ0kH7IPXyi053v
	 8/Hv7M6Ht6fg63JvanWaAgcLa4uSq53cXPATo56SF6iwzefP9b844s8uTmY7bGIXiN7oz
	 6g+IBg3DKVsYe6rE9qjRwKHATT5g+6V9kNYTYZyfs+md3cv+GhzWHnkOb3jB6MWeKTJQC
	 0QKdj8ysQqleXsMMMVXsZozjsop47wJ9CO0hu3CreW/XrJR/Nd30r2L8+HeRYNmkkdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=myWh9FB7;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F844606A6A5
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:26:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F844606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=myWh9FB7
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-8652e4a214bso1195163a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:26:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388017; x=1797992817; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gRfQUPUIDU0MY1+O6e4iKNWtXV6o2RVcyZemAVJibGw=;
        b=myWh9FB7iD0ykSQqEOlu0yIo7XhNhZUNCSXzGA6+M9fEHsXm8bvLS6rJ6BEYA78MB8
         y+Czt3Kc6HUnp5A2IXJCBfdTW7NifKzPk+C3KlmwLAJAg4oN2H1+Oz4QenLVAVyA5NLk
         UFa19uQeYAlAiOZDhzCSEGyqz3x47y2CdpkeEoCV+F7dz3+jZkliMDOlCvFMDfsAenLy
         P7hcZRSF6JlFwjGjrdFmakJZ8OoREIc2I109wxSnL1G5H6U6XsTOGiKKGjKbP7By8Q5L
         PYrwwhk1/Bl8yPpMaMHA9iJsOiW2OHastHr5v2wZYQxtqd3Bv0HuC+mAytY8QOd2Imo0
         y+DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388017; x=1797992817;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gRfQUPUIDU0MY1+O6e4iKNWtXV6o2RVcyZemAVJibGw=;
        b=XMiVymLCAfjtVtQt8e+258SMFeJulHYoyH6YvjWsx8EdPy1r6lF4pNDXoeSUKIjk//
         RAxIYs0yNRND6oQGz/Uyzcq2Rci3juqxmZcxaVS0yyw9R8s8IvIW+UX8Q4/eMBxr4a0A
         KVj7sh2sQEgs49AGOPaxJ74RGYx98EhO/jMywjzYsqt0byLAewnFwdT4hrSvOOoWqN2y
         AqCjd+vYFRuZg6FNqzjjiNEOfCdPeY2hs3PVTo0vYOQ35iSpQQFkTwerODPEBlFyrFmT
         ureX8wCoLYWBKY3oHOkcrVJXyOti1Win/b1PzpAoaAl9w73/nDnPwL61LPzrw+GSK2i2
         UXkQ==
X-Forwarded-Encrypted: i=1; AL+hErH+AGpFpCEVoN8lRsWJ5sj3PVo2bOOxyhHxvYQV+kKus6nXXZpTf39GmvDoJxOOvwEYoYX8paj4QhTvjCM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHG+Dk6Dgr9Tzu/nJFlTCGvvfNqyBig5cAENQ6EVt8R4mvTLqF1
	iHjZKIrVCnfI6DYCIkJyj0hlbjNvwi1if19xdbHHJYJY9tZCmHidETir
X-Gm-Gg: AZFdTZe6Flxa+xLb288lKJURn5Vh98ojans3fi0uy8v/F3Y8dAXG49zuENwlwxxoT6V
	b0PztZqycTViMrOYReNgq7y3jZyAKUDGozjBFPBBe1hhceYCTiBjYD7uFcW5OaRbxsZpwxdCNpq
	lGlT7ZHITeTBO0WsPtKbUi09pnjNSVwHG15WrY+9UqYF74XGXyZgtMB4/A6nkJGyS83iPRsr3kw
	0pBoCDsOGqtJu6+oaNlRURGQym3AjYQfV6QGvdMZSQYizvA2MS1JVkNkqkLxfEK3uvQklTRQjOy
	jRj0UL8oLTZrCvigxt9d+cpqyu8gDHCYP8zeuEOpe3sWpuOY/iiMKN8fdYCyIhr9/CnRy5b6MBw
	54f/6H/Xab65lzIyK9+2oxBM4CEGYYiR8L1y76Vjab93TouCgSOxqNIwxf37D6y3aBfiqfYhoSC
	jzfjz3OeHmWaXCQAlzSSnjQWIKR5BAbmgG+tiTk2JJGWcM1hbOXDK1J/aLOegDzy+NbgbSqf6+v
	y8Lj/Gj0SglFU9pgKKCjcfGIe1IAY2CDgwHnOilbW41h1NlvogdBSxoN1WNYfhCnOVHDm0OIBCT
	Sz3qyVkFgKYiKo29T674S9ntY541eV1iYzB1juNCFzaijkrHxSyHVOqnF5GtEKOdPnsNIBn0IZm
	9hLcFbq7Ua9oggtGPzTXux+aIhz+rtyzK+AuvlP7lVl4r4ewTLxR+of1EAsUaNHutY0/CjnE0Ru
	Ia1L0PLtM18DOv3IDz0fYmlKejCvYjRJjzdaD9quVSodelTF+AuA6iJyDm8yD694thbUCC5Xu+x
	dM=
X-Received: by 2002:a05:6830:a8b:b0:866:14ff:2619 with SMTP id 46e09a7af769-8661d618b97mr390912a34.17.1797388016985;
        Tue, 15 Dec 2026 18:26:56 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:46 -0700
Subject: [PATCH v2 09/16] serial: 8250: calculate TX length before
 preparing DMA flow control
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-9-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Ferry Toth <ftoth@exalondelft.nl>
X-Mailer: b4 0.17-dev

The Renesas RZ/N1 preparation hook programs the UART DMA block size from
dma->tx_size. The generic TX path calls that hook before calculating the
length of the new transfer, so it programs zero on the first transfer and
the previous length on subsequent transfers.

Calculate the scatterlist length before calling the preparation hook so
the UART flow controller and DMA descriptor use the same transfer size.

Fixes: 1788cf6a91d9 ("tty: serial: switch from circ_buf to kfifo")
Cc: stable@vger.kernel.org
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Raul E Rangel <rrangel@chromium.org>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Ferry Toth <ftoth@exalondelft.nl>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index ac2b430320e5..f05742bc007c 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -111,8 +111,6 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 		return 0;
 	}
 
-	serial8250_do_prepare_tx_dma(p);
-
 	sg_init_table(sgl, ARRAY_SIZE(sgl));
 
 	ret = kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, sgl, ARRAY_SIZE(sgl),
@@ -123,6 +121,8 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	for_each_sg(sgl, sg, ret, i)
 		dma->tx_size += sg_dma_len(sg);
 
+	serial8250_do_prepare_tx_dma(p);
+
 	desc = dmaengine_prep_slave_sg(dma->txchan, sgl, ret,
 				       DMA_MEM_TO_DEV,
 				       DMA_PREP_INTERRUPT | DMA_CTRL_ACK);

-- 
2.53.0

