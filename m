Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388015;
	b=AgMP4Mq0NC8Gplhr9o/k2joQSQRuSeFcYrJFObzYawnKrEu7K41//5emaaaYRk3znX/i
	 8gZW72m3h7ij+O7lZRSqe4Dbh7cFdfniwaxEp3/ig8q9UNv4OPEHdq56AuIggdYJEMWTe
	 F01v905l11sNySRXJSK39uqSDRPI6zmP4U5+VqB3W/QDp1BTcwWjRgRWyHbPs7wsi8Dy2
	 JgwXspzQh4c9nLfZ2odM2B9kwXCq1/so1FyW5YP670XO/ONVo79ZPGwN6ucehp76uQm/b
	 544AXsEdS6WHV2Dk2PbIsEzIYQ85rGbu5Bo79dXl1ldhldH0Bs3J9lnrkNUFUDm0zvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cvn53v+Ujc+4PTjb+3NTu5OOCZqJHv4nT+oZVuhN9ic=;
	b=X5GldS4Bd6R69QGQ9FivHD2M9J0nbHeD17jurjGUHr5mQNmcqu3+op2d0nnyXFwtmo+2
	 gPMMpYd9Z0Fuxkax+yR4MoYgSgj3/+NBUStsp0UhCYKZ69RkYw7TgyZypT5t8D+jH55JL
	 PEZ0mEN7hTlMMIWnio7vxEKuYH8tEl4rsVksxBXCn+kfaAa50Zojw9V22mLuh0J7U68qG
	 9NGd8IMd/k2MTLsMCVQsKPROHAkcDHpH5tTKaFNHdEYeCoZVlEy/LURATRkBS9lSTLxTG
	 2I+VbwmUAK3FrTACqFJSE895BJkJryqxMbycQA2194e8soZQpUSgK2cpM0S99I2TEMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iDs/E1Ok";
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30ECB606A336
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30ECB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iDs/E1Ok
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71ec031ae62so267537eaf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388014; x=1797992814; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cvn53v+Ujc+4PTjb+3NTu5OOCZqJHv4nT+oZVuhN9ic=;
        b=iDs/E1Okumqzmkc/9XpJe2bDzjWU0s+dteuv6QbE3H5xuTdjHcYs6bMSRAp/Fo+lGS
         d+XZdXLZSZOtiABqutd25UQ5wDGVEr1nDljCxLvAOn9bOC+9pMhIHfGcqqoTSh7yFYih
         Y7/d66s/l5l0J0T5NI/WtnVYezZ1dJUP7xLUsjjrWXmjTRZma6QcHkjCRf68ENMOG335
         m44UN1ls0qiaHbKcMLD3XYmFZz2LFBc9WRAwIo7i7oXO+zPtMbjeY3hGf4LmZwOYNVz/
         YaZ5Cd0Bqb0gZl7E3+7tCaUgKy7Gm7+G7RR8tccxhaHnaiu9tGeFasTzxuLR2ji1o8I/
         yYGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388014; x=1797992814;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cvn53v+Ujc+4PTjb+3NTu5OOCZqJHv4nT+oZVuhN9ic=;
        b=NqauAx507uSWxG9PIoq0G061sFHilNom88RFi9ooCk3jksSpSZyvL3bdgHTItuJhTH
         EFJvZgVs+lopewF8A8pmI9wMHj28Sxo+KVxncJcErT1ucUvaeZMPsVaoKcXzxi68mkiV
         YtTZal12UF+dMeEpnmsbf0t36VBLhImIqdZkmC/GcjTBo4kzqV/RjwWA6ZNXSYx1nkHy
         WQFu0GFWpFKvv09FFbhIM8+pwDwMBUzm77CYzKyQJiLB502pycaU6YkN8SoJ7ZkiKRZi
         OOsjrlTytLE7K/dovQh4newaWdwD8zCF/ibNPQ6h2hw7KuXqLWqJnrqntfo8yIHoe3bE
         Voig==
X-Forwarded-Encrypted: i=1; AL+hErGSuXAHHUrORbAHyUtYyVBzPnXONslPakjA8EkSKdZ3Te43l6U0XC4zBgr1FfuxblD4rDxxFXEn/sHmTtM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4hlSNspuFIwENN2NZ03hS6YOunSRm9BjPgk1B1mb7O8oDgyHM
	dXcWVkzeSOgHyCEVBOwqZRyLFkfnRFm0eAKCy50NtQQ/YGIBp5Tuyzvn
X-Gm-Gg: AZFdTZe3njETga2gdveq3m5ruC3DABga0lWjE8lznC0LneU3smBjTmqVNpPodjzSPvV
	AwMe2zb+CxpijEx0bWrXVC2oshP8YMZUldIGvBOQuIFLBxI6N/tnVly5Hk+K7ysWXBR5i5jJfTO
	5Mhy4X3Z9vL7vx1MEteLxsc7rHEVhTJUClmnT/T/WOMS1fjyJWaZe1t+jaZEAtNn0vch25tXoj7
	KuH9oriM34AYojNnAHc8bn7/YtEV+l/NH4YrGxNqXHJ2vKzgY2uA0/DAbl9KHvXJ2W3rquzJnNF
	qhx9oTfW4tqGa1pVYpSHrUjjKtWoFT/NQKr0s/bCFFWZsvF/zcDevrgY7kNAzvkbKOjq3yN8BQx
	VFmWL57eurfuVwo1ps3MyaXVKXSbvVAj543K0rWMGnpGzikcQucGRQlerBbKUn1mQqtNKJhOglj
	CRshfJlnCQmkPAytBZOcRjWQeo1L3wsQbiy+I20So+Kqrjl0FdA2uCq7wluAe6ccbVqMWa9xdsS
	yiKqpj+4nd0f11oIkLdpT79m0bfa9lxziXJ3TwPXqpKQfLZ9/SonjHhDwqocTJ608yviqxX4UAX
	Rehak1+XdAEf7CX7whTg4U4Bma3O60zDCR7vYMReFvrPouncPi+KuL0LZDFmDI2fDqEd2ww7Pui
	VEf9vTuaVzmQSZ9yxMl2vb7jcEc5R0Rj1CpdAvmTOnKEoxFKr8+Hwbpxj7YQmcNNcCfRWFAQwEW
	UrXPXxNZqnF6c5xIRLqTGYY4h+F9Ur9debLlmevhZ5BeiUVYkVQvdYD97MkRUVMZMHJs1MfvYuq
	Nw=
X-Received: by 2002:a05:6820:629:b0:71d:ff53:21b with SMTP id 006d021491bc7-71f6aac1eacmr1280614eaf.59.1797388014198;
        Tue, 15 Dec 2026 18:26:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:43 -0700
Subject: [PATCH v2 06/16] serial: 8250_mid: lock RX DMA timeout flushing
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-6-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, Vinod Koul <vkoul@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Raul E Rangel <rrangel@chromium.org>
X-Mailer: b4 0.17-dev

The Tangier and Denverton DMA timeout handlers call
serial8250_rx_dma_flush() without holding the UART port lock. The helper
pauses the transfer, copies received data, updates RX state and terminates
the channel. The DMA completion callback accesses the same state under the
port lock, so it can race an unlocked timeout flush. The IRQ-chain lock
held by serial8250_interrupt() does not serialize the completion callback.

Take the port lock around each timeout flush. Release it before handling
the UART interrupt, since serial8250_handle_irq() acquires the port lock
itself.

Fixes: 692aa1905679 ("serial: 8250_mid: Read RX buffer on RX DMA timeout for DNV")
Fixes: 4831e0d9054c ("serial: 8250_mid: handle interrupt correctly in DMA case")
Cc: stable@vger.kernel.org
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>
Cc: Vinod Koul <vkoul@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_mid.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_mid.c b/drivers/tty/serial/8250/8250_mid.c
index b6820fad12bb..4be4eafcaade 100644
--- a/drivers/tty/serial/8250/8250_mid.c
+++ b/drivers/tty/serial/8250/8250_mid.c
@@ -94,7 +94,8 @@ static int tng_handle_irq(struct uart_port *p)
 	/* Rx DMA */
 	err = hsu_dma_get_status(chip, mid->dma_index * 2 + 1, &status);
 	if (err > 0) {
-		serial8250_rx_dma_flush(up);
+		scoped_guard(uart_port_lock_irqsave, p)
+			serial8250_rx_dma_flush(up);
 		ret |= 1;
 	} else if (err == 0)
 		ret |= hsu_dma_do_irq(chip, mid->dma_index * 2 + 1, status);
@@ -148,7 +149,8 @@ static int dnv_handle_irq(struct uart_port *p)
 	if (fisr & BIT(2)) {
 		err = hsu_dma_get_status(&mid->dma_chip, 1, &status);
 		if (err > 0) {
-			serial8250_rx_dma_flush(up);
+			scoped_guard(uart_port_lock_irqsave, p)
+				serial8250_rx_dma_flush(up);
 			ret |= 1;
 		} else if (err == 0)
 			ret |= hsu_dma_do_irq(&mid->dma_chip, 1, status);

-- 
2.53.0

