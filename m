Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745993;
	b=smqnVePrqXhvJpJWdH6a03UZjvCJsGh1jhaUxQW0rl0hKVMjxQ7rgmKw6eIRzELj8emD
	 NI/GHncGF1rA68cAj+WmgkXgD5Yvqa/wOQXfsLoCwjuxFxUPPxbbEnvdFZTWsEwojXh8M
	 Ju7vx61CCiNuC9OPteEfMYPoi0kQlCJb0kL6kwrBat0M27Fnn5gRiikyM3O8u10Y2ZP7b
	 0NZM9fowUJfl+/tQcho9CwbTu1nrxbvKRFt1qSvlNWLIGXG8tvNmmJ/XfuDOuHUDy4LJc
	 T3WXo8bufsm+yks++GH9RsIi8JjP7V8JRbjE2R4wx9CqIm5o6I/u+A/5QJPhYD/JRUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BjQyFkqqBXEEUWUZ1wOgwpPZeBdzh/gAOoTd/4jN/V4=;
	b=y0QPyEjrVxCjofMArtQBTAhEqCxlyj55Mbsxuu6tCnVHzJHCBdyIOp/fPlXLSUeSzK1W
	 v6CBJKU0bvxfsJux/84IJZ07oJF0Z+fHcEGl/ijFz/NXYlBWZOOFfJ3C51f/+SFVWKVAX
	 YEF//U9xuQ611IDPJt+boKw0qCMb6g6n8XvWD/G3Da3n6igRLRzmxwKgStDDhHsb9n6BE
	 T5xoauH0qF6/8De3UKHns5zbYKz4B07KHnUhOQrx+L54kBUkBkGSSumKiyl2b5Ku6qFpj
	 ksXZKcBMDgol7qCC6KEc/qtEO4c4pNizXYDT+j6PXBGi86LzOBpTszgK2eYK3tSQpcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IuWrWgUm;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C493A606A6AF
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C493A606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IuWrWgUm
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so31182245e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796745991; x=1797350791; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BjQyFkqqBXEEUWUZ1wOgwpPZeBdzh/gAOoTd/4jN/V4=;
        b=IuWrWgUmCJP5xLHAES6QhJ0pMLnNyckH4S2E7BfQLUOFfcN3ZL8f/OxmP+NrbaEM5G
         SHZc2RmZf5tD/Bw9l+XLTF/3jKczotpulrUgazEzomXuu3oWT7g1p734CuiVifC+pq9M
         Hx2bX+9CQKnn+aqGj4iQJieyHqdS0mu8FUPQViuMLDPKW6MmXm7Gi8AKVFlryzFC//T8
         rGDcnc5LDxXUi/rqgdaPo96TjlYsvVX06ojU/0BHsFlSwFxZ6VRG/WS1gtnzMYHLAL57
         ESELcj5g7fJAHyDZOPPEHRlj409vTpvAA/3len9wM7lxKO0nZIH9YJuIl8UQhYG4TOjn
         QUaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745991; x=1797350791;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BjQyFkqqBXEEUWUZ1wOgwpPZeBdzh/gAOoTd/4jN/V4=;
        b=rccpgILuYZ0iRFCdGk2mBTNa1CLp8vJyWgaxKqm7rdheDcXBHGL4smMLGGqt4a4wGI
         wfxSLhnmvQcOm4n6eLXNq1hUDp+WSjEQ7r7t8ROf+1Aql7i6I3FsxxiiULvfQJm2kBdN
         iV30S7s8BJxIF82bB7pgG9UIUQl53uFeZon5AFbE4I2Do5WHv2vtv1FwqtjZbXRruAkj
         QbwQ2D/K3pg3heULGujM4J47ZLX+6StqaGi9DBbu4ckPt3E/9947sFOyTTgUF0c2cqKi
         ym8BXTlHmRlHIk9DScPXqVoXer8fY1cnR72Ps7RK5clO1HDyp5M055akoeYpglSQOyxt
         gy8Q==
X-Forwarded-Encrypted: i=1; AL+hErGIIYha8WdfFhMYLA7OfDmdBjSsOOP0WT1Pmv4m2z2sa5P8B8/y+vTfiMpTdY2MTewEppuze8cIJGntUIA=@vger.kernel.org
X-Gm-Message-State: APuU4Z84AP9J6no18vVkwtH8DXa0jzmEdsw2GkjLGn7yOTb+qqI7hyTH
	txWZKbzkT07kSuSFiGuz58PO4z23t5PPrIOroGyAFGDtqoZihsQOyv5s
X-Gm-Gg: AZFdTZeT+zgeDuvakev1326qJNGBOp5k/5zIy0UFZe8RThxuUjt4MPtnAVAU8QZON41
	gt0DwL1LRumHhHSZOFH4cIctUbhLs3plb+l/JCV2LCa6cAmxUy2jGFtkrcNTz9yiBbRq7SpWhAq
	sbBTi1BwdX4U5UhbooA2xBy6QO1sr/f/pYEAbULccpXLs17ezygcHrrBrkQwgjebsDc94NJFqo1
	HWeIYArO5hx1dS3IHrejWK1XOtYcNKdr5/dOn5ONmHaKPGUbCXyOikLWsFzHpLYfTrw23zGZzLR
	L73FfXV30PlEv1Of74a+Ue43UOpNHyhaUEfjbB66XfYfstJ1JeCuzd1Zg0bVuOp03essODqBTLI
	0XeHQ13y41xMEbOgvF1FVMY40G/7PbYCxXFbpPagce0ggDTXnwsHFTqgVTp5QDEm61TgEjIHxh1
	GxeTmI1lSvcvU8ugJn2H4EaRaSPJKSvywHcY+XKYQT0D5q2lfxDV4te4IXa0RmiIDeE3fUsy9Fb
	lt2+nlYunyXggQpbqSCsLH77AMWXMC5QZ3IyMCu9jEUgSDw6BkDfQWjBt1L6pB/lsxHPZwgafnl
	8k/edW0dVU1o9eoqMqAQnX7oGC9xvLbsMIYB5gGB1hFDDzPgI03nt57yXoITv3uuVjI7N5knDQn
	6uDzwElzBjFMWlAPwxOcRTcmkZBknMxdjk7+FiESkxeKk+R5O1m3Jxl8+/bMU6svpz9gX1SFvkJ
	euxREGjnnHI4QBir85OpyVfA4m+rGFx8qvI2b00po=
X-Received: by 2002:a05:600c:314:b0:4bc:aa2:3088 with SMTP id 5b1f17b1804b1-4bc0aa231damr27821025e9.3.1796745991180;
        Tue, 08 Dec 2026 08:06:31 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3c0sm32739960f8f.11.2026.12.08.08.06.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 08:06:30 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v3 3/5] USB: serial: kill and poison the read urbs together
Date: Tue,  8 Dec 2026 17:06:24 +0100
Message-ID: <20261208160626.17200-4-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208160626.17200-1-ms1qaz@gmail.com>
References: <20261208160626.17200-1-ms1qaz@gmail.com>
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

The read urbs are killed one at a time when a port is closed, and
poisoned one at a time when the device is suspended or disconnected.
usb_kill_urb() and usb_poison_urb() wait for the host controller to
give back each urb before the next one is cancelled. That hardly
matters with two read urbs, but the following patches let drivers use
up to 32.

Use usb_kill_urbs() and usb_poison_urbs() so that the read urbs are
given back together. usb_serial_generic_submit_read_urb() does not log
the -EPERM returned for a blocked urb.

Time in ms for a CH340 with the default two read urbs and with 32 (the
last patch of this series) stopped one at a time and together, median
and maximum. Close is the time spent in usb_serial_generic_close() over
60 closes on xHCI and 30 or 60 on OHCI, idle or while receiving
continuously at 921600 baud, and suspend that of usb_dev_suspend() for
the device over 10 suspends (s2idle) while receiving:

                         2 urbs        32, one by one  32, together
  close, xHCI (Intel)    0.42  0.63    4.9   7.2       1.2   2.4
  close, receiving       0.22  2.0     2.6   5.8       0.50  1.5
  close, OHCI (A20)      2.0   2.0     32    32        1.1   1.2
  close, receiving       1.9   1.9     32    34        1.1   1.1
  suspend, xHCI          0.19  0.49    3.5   4.3       0.25  0.51

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 drivers/usb/serial/generic.c    | 6 ++----
 drivers/usb/serial/usb-serial.c | 3 +--
 2 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/serial/generic.c b/drivers/usb/serial/generic.c
index ba78635b0..2fe6131ae 100644
--- a/drivers/usb/serial/generic.c
+++ b/drivers/usb/serial/generic.c
@@ -127,10 +127,8 @@ void usb_serial_generic_close(struct usb_serial_port *port)
 		kfifo_reset_out(&port->write_fifo);
 		spin_unlock_irqrestore(&port->lock, flags);
 	}
-	if (port->bulk_in_size) {
-		for (i = 0; i < ARRAY_SIZE(port->read_urbs); ++i)
-			usb_kill_urb(port->read_urbs[i]);
-	}
+	if (port->bulk_in_size)
+		usb_kill_urbs(port->read_urbs, ARRAY_SIZE(port->read_urbs));
 }
 EXPORT_SYMBOL_GPL(usb_serial_generic_close);
 
diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-serial.c
index 4a19621f0..60da5fc83 100644
--- a/drivers/usb/serial/usb-serial.c
+++ b/drivers/usb/serial/usb-serial.c
@@ -687,8 +687,7 @@ static void usb_serial_port_poison_urbs(struct usb_serial_port *port)
 {
 	int i;
 
-	for (i = 0; i < ARRAY_SIZE(port->read_urbs); ++i)
-		usb_poison_urb(port->read_urbs[i]);
+	usb_poison_urbs(port->read_urbs, ARRAY_SIZE(port->read_urbs));
 	for (i = 0; i < ARRAY_SIZE(port->write_urbs); ++i)
 		usb_poison_urb(port->write_urbs[i]);
 
-- 
2.54.0 (Apple Git-157)

