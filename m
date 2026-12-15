Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321654;
	b=2KQ56yl6YnZw9K63rGJMWSNzrETZq68vECM1tpxkaZZKpW4vgFmhgaIpbNBXZVNwmK/p
	 i2y59Y0t4u5x0Yv/ARkalP497MCgkRKdGx50V+lo+2EWqoGxEQSmhYGw2bhkSUQ9rDiAe
	 AwmQyMsXKbjK1Ljv/9Shq8E16l6nYh562Qh4RTrmRUwr72UUbvseTdABYFgljNfWImh6o
	 IRNh7gqgQaj4dZ5HYo3bhalCmDZCaBRXPsQFlNzdZQq7tBI+I6JzBjUpfDbrokuUkp2+L
	 OtXtCWDm8PGNiq50qLB1w13gLDEfYibxpaThDlZWRXtUzg3begGdrmI/iKXCvfeTH+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ATEgsdNHUCBJguuS4LQpzLgatOaZ1KEW/J1PbwSCMfk=;
	b=j5sk3LeegaoD1z1UFjcHw1KMlDItopSOcd/LJGFEfX3MoJndfW+W6MEXkaR0p5rmQfQK
	 aoJEtS0sOfJANZEHF/dMdEdyPmU3AJo8vMDW1yCVH+riW9OersWsr7rDD8EH0UcyHhQcL
	 3CfcqlpfHx+XZyM+annrNJpJN6j2nhpRr5iEdWBHn9k6bmJVzRcYGyQFkefXL+PifiBhR
	 rKb/7tYCBmZhVcgkCT/UEoR0zj7BfPXfsdhlRObbOnetGJSZpcPvhK857al4YWoC3YhtS
	 eEg7lpOjIFSq2UDJPMVYDSF3o08hzm60rQrhfBeL3BtiUcNcfsSfcgXxsYV1hORUSQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wnWr4vMy;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE981606A692
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE981606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wnWr4vMy
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86588998470so283894a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321652; x=1797926452; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ATEgsdNHUCBJguuS4LQpzLgatOaZ1KEW/J1PbwSCMfk=;
        b=wnWr4vMyD0yCb1lgrNkZwmJbP4NSvzCHbNf8L+e1DYF4Pn6gdoXo3vu6o4Wmzr1GyD
         vvOmXdsD3zF2wJee/JQDoFRDKGEh/MR5UxOcngqdTfh+J/S76nIsxXwX7e63ShMbnU7k
         peCk375juZhGmZ7uBWH7tJdXy+DgRYcayVUDcRWN0iXgEAeTBRa/0X0H3FyRU8aPdjNn
         f8fAuT8yB+MwlXSJKG8Zjw5tD2ThHNSbOi75fUtI6hAw9UxMpPt5pBdPuiFCEZFv7Z96
         kaGzDmQFzad0+BLwphIj+g8iY0o/BzNRIUL0dyd4yfk4s6RVrvy2k5Eaq7VvmRFahUFB
         d/TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321652; x=1797926452;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ATEgsdNHUCBJguuS4LQpzLgatOaZ1KEW/J1PbwSCMfk=;
        b=Z+YJkdeXPt+TrQMXRIA5GLrS6i5Thrj/PK/+8DdOnpyb7HOPpDiUN3KYLIQzhf2c2y
         eCIEpHrrBXmlR2BK+ekosVKY+/GBtbsRlbNtEjJ95VYwXEQFxJAz64bNDBpelQPyJWF1
         C0u/mWO6mprOfP8JN1WCdKOCV2lOZHCS6nmZsOcWD0UFULQchNw6nxTFzWg9hxtFG5zD
         rL4VkfmOIEiPKQhwNT8XPgrvGWK0awIbCVOyhNou3cLP3bJiwuxtp22OWModZCATq500
         o6otfb+8Syxa2ox4ly+L7vMHC8nxhOP2IBWZnqUKnHNGmZcr/QyAKtSY9E+0Pq+KphGg
         nsFg==
X-Forwarded-Encrypted: i=1; AL+hErHR8OSOa4rzE+PDmQT8M0fZc4IOwQ4YmZpbQvMrq1aPiuCQWTHBII/HKiv+jwbYpBfIkVhS/qbcy1efQhY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yHVpnbwR2weNT/m4dvt85+aLPJiH1n7bodgTKb2x4Olnir4Tw
	gOdSdFdANWBxvBHogrDHLY9BnR9o8zjRVoI7ZuNljvpGww6UlVLT/Cxx
X-Gm-Gg: AZFdTZflehGUloyrPYax+z2dDTfWBz9aPHy6N6ggae/gur0sN0XW/SXskmhsPg/ANKH
	MAnMZnyCoO8ReWfM44QvIW2RREAHe6lPnHzFzgNs67SVLiF9/nPoJMAz4DxHljsipjCQdI4rK2r
	lfUPAUqKDTe1h9MiXp9YYo8yrfHy/nqy8tUPReWAWB4NMjlko8NjsN0AvyuvLT6uTgaf50CSYMK
	NKero+cZqVyIg/PVizfRlue08Ffzs2OF39O/TKggOtwZknW3/IqMadZGly8GoqFHevD4cuma95d
	05cXIUcKIKJV5c4DRF1yFO7ayuIMQ8mS3BWZGD2Mj/Y6NB1q9cQSxR4nrEsz3mFOdPR8VNoaWgt
	WwUwstPDDBZx0bjCi4kqDkUwJ0oyF5pjC7t2Bn1Qnk48exWxmdvWvaNpoSBYfOF3u2thMc1+p2E
	2qE6N090RdrFrvp8ul9mOha0MJs7je0P75Ddvxp2DjS0YYCdctZlbWppe0HnjEVgmSHtvVzDaKL
	qo1/YYsVtFXaQd3x2xmARopNmapVrlhQzQU9fRI4WJmatnk0ASIOYbcOnWyEmXXRZWCmP4g9AsL
	mnJ+3iWAGB6zEKIuP8B2OTTSI2B12qBwloFgxfFN8e9Pbp8jBxKwi+EQkrtinSUY4WzkcSijTiw
	YFsO4A9AD8aP17lA/PT2af5PkTiRU8qwEJ+OQgY78skNJ4HQAgJ6AMvq64Lyc76ow6YRa+lsqAI
	/bmhJHc/NOkM7zL9fwgneaa8mP/mL2AVOSceyOSHkMscaU4OT+47byWc7OoXggJcQOPIT0NeWbN
	7jf
X-Received: by 2002:a05:6820:3307:b0:71a:ef8b:4765 with SMTP id 006d021491bc7-71dfa1d0adamr819405eaf.47.1797321652472;
        Tue, 15 Dec 2026 00:00:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:33 -0700
Subject: [PATCH 08/16] serial: 8250: check DMA channel configuration errors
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-8-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
X-Mailer: b4 0.17-dev

serial8250_request_dma() checks channel capabilities but ignores the
result of configuring either channel. Those checks do not establish
that the provider accepted the requested slave configuration. If it
rejects the configuration, startup still selects DMA and later attempts
transfers on a channel that was not configured successfully.

Return the configuration error after releasing the channels acquired so
far. Both the common and OMAP startup paths already fall back to PIO when
requesting DMA fails. Check configuration before allocating the receive
buffer or mapping the transmit buffer, using the existing unwind paths.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index aadae19f6c1a..711d5e4c0ec8 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -263,7 +263,9 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto release_rx;
 	}
 
-	dmaengine_slave_config(dma->rxchan, &dma->rxconf);
+	ret = dmaengine_slave_config(dma->rxchan, &dma->rxconf);
+	if (ret)
+		goto release_rx;
 
 	/* Get a channel for TX */
 	dma->txchan = dma_request_slave_channel_compat(mask,
@@ -283,7 +285,9 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
-	dmaengine_slave_config(dma->txchan, &dma->txconf);
+	ret = dmaengine_slave_config(dma->txchan, &dma->txconf);
+	if (ret)
+		goto err;
 
 	rx_dev = dmaengine_get_dma_device(dma->rxchan);
 	tx_dev = dmaengine_get_dma_device(dma->txchan);

-- 
2.53.0

