Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962261;
	b=LWd8cbSJIuxbGmPIPxw4KLnMUbXNnycOx3zdRo71FxMVTKZjHhyOfRvkXFcWUTUBeo3L
	 lgyksHXxEHtB1c6k3yxMMV6P8XVGDEohwq322hBMyBKbNPzOf+DkbdxHKBAzD7+hSuHQ5
	 CoxwXzOjAMSho1nPlsi4CpqzqMElaNjbZDHeTNqsLKNAuy9pHCk9b0sQkS/C+qVxMAayM
	 Mxy0T3sy2q/Cfi/MzdV6GNSNDMjyOH4uvSt89cspxIpW2FxC124RS3lQhStGO+6mj6k0a
	 NjAAT5CLwtyhUgjritj4mqwHtNhReD9//60JWFU6mnlFmvxB4o431Q3RJ+68YauSfQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m2l0N+mrW9KlDS0covMBCw1OF8FHEyhEb7FlBLCe0/0=;
	b=QzFDioqWxpUKPJLIPdUGyt3Cks8j9DgiwNFaCHAo6FMG+fiOtU5oHVxnArXrmJn8dVKL
	 /NIH+Opug4r/Yr9/DMInFdVr+c/oYpLRB1yRomp9s2uMDsARcuc03T282aY356ekfkkrG
	 xlJHoT6e2JZS8gYmiA819OGt6Ta9n1CNUaYpEaKMV9eKARqB9HXlc1SHdnv6zpH1nrfi1
	 Zyc4SWroMz60GHC/CkpUbIeEtoZWifEDD+roFLzvj3j0zEDsIoU4VhnOIjCoRL6fO94dV
	 CjMaDVcevtB+kKvb6VHMMKd0DpAGA3apyY3pucof6Am+1yuhDtQNcbjsNnX4y7hN2Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0Mxj2Rc;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91151606A6A9
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91151606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0Mxj2Rc
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso659675f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:57:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962260; x=1798567060; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m2l0N+mrW9KlDS0covMBCw1OF8FHEyhEb7FlBLCe0/0=;
        b=L0Mxj2RcITZQ4SxBjK3gjSJIezxdJl7KYFJrFih+ciJQ3ufKYSy7UvtyBID3RxM0wR
         mbt+7DssXhv7ILTv3ckIbQgwgOUSL72281TnyKsjr01B8/d9K4IxjuQ/GQMl4DJZkuzM
         alufUYgj5nlx+H9mGJRRklLSCmyGiMdRrCOJ6y9tqq7WQeww8YmenTgkPBxS9I2e3tiv
         cWEX5zCOR1tlUu91/QwvPq04+hL6H6noQrd04wuAbIASvrP6YGY+2UnaTqPezM7dEE5Y
         zOOnZpZEzov13dhAQV11MD3/ZGOM04FjzREyK47Nm1K1KwbJZiqoPMZq8W6mLAw+x/fP
         GSmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962260; x=1798567060;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m2l0N+mrW9KlDS0covMBCw1OF8FHEyhEb7FlBLCe0/0=;
        b=XIiKF+lhPr+j8vscBHCH3D3E2S6LQruK86nX1x9NygjV9qyEyztOLNJX15anp5lSQ1
         0uvtnKuf9A3Xa+E4INH8L130/SLLcArQRL5cf42V2KTAx1CIsmG0K8WRIoilvNcpWq2V
         b2D7WgJuEnMaYUj2B6ItRTPm3GCYDVCtxjKax8rRkAZh/u7cz6kfrU30abPYFAFz9xR3
         d8gsTCMz7ynjlofO98vBHdIMnK7x+4c8825Wy8VGNPpBewCsZ7geX+mDJaOxJ8V/2d52
         eg5bjpUiS9bNEtIHP6QX/nrSGTTPtV2BG+25Xj38Krl8cjIRAJlnD1XTCY1pMVxkZPOy
         LxTQ==
X-Forwarded-Encrypted: i=1; AL+hErEM2mV+FFOvekJv/nRmDJSWtp/kkWvl3jbB6D4F71t+98EeIwfFf6OG24NnF7qA2E1InGNcV7MfYz7yHBk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEU96+s/4vjPAwV/ppkizYTXl3KhPe4QR2C/sLKx+V/e+mbynI/
	WjBIE9HLQrjzI+dwftcuPMHXzQhaMSQ9nvggw8OH2NBi+S/9OfvV3024
X-Gm-Gg: AZFdTZc0qWyWvzg/U0ZGQmYyc2AepMR255wa8AZJhGdVVZNXs3AnUB8x6GFxLT9oAWM
	u8Q0Tdsa1ca1PGa83YWZyCNNlDDHbAQFDtu4cyz0lmdAdDtZP8UXbqQcRkKzeiy+uuOURujK7R0
	XYb06GAAF/jr2ZgrK1E4gQpj2PCCGO8avUihU41dn+XlIeLriQof9Mx81MVvD+cLAnZGoTAFpCU
	fApAofxYltTY4yArrnSASNKWBWl7rA4BZPP/jM3MAyz7BxTNXkMRZ1K+UHoNWciz3btlHN77oVj
	aWo8YUgSmJTytjXn+eShP5nvBq6Wl47cmu46tH22db1zla+ORXJJAbqq6izgB6bDtvWrihnjx23
	L1uO1IXhY0H33O1tJP5qMm6Ckfz8Feuc7fpXHlBGbk6LK92g2WrvmUdYGQOdPrUfAyrfAFTr8bd
	N+Iiy/wt1Iq6UOA0nhjf09+vQHOfUA0zMyvGhRhKJattEApzYomkaUzK9pzvLuBSYhcS8UugKt2
	9uqKyeF6G7XiylQf9orsSviiStea9dQzSQ3CXrjQm4mAWxHO1caD5P7vYTp52B73kY+cctsxlkq
	/sBVDWw/ElXI9GQiLrNK++at7/mqODG+UKUmnznliBcMwWJG2B40kbJf9ZPLopoIfXralD3SD+2
	UB0X9dfDBhoarMszHwc4s7dBQj9mZaeEavNwHMpq5+/rKmNX3x+WkKZpOf3afXRUcS2TXjdk+J2
	GG97g2YIDouP7RxDhF4KomrIrq5QJ6h+CsJ9ihiXDkL/DZ1rR9TyY/q/3eDDgRPxXPYMNxYiqhe
	eu2MBV2QQ==
X-Received: by 2002:adf:e00d:0:10b0:4d8:d2c2:eef9 with SMTP id ffacd0b85a97d-4effb7a611dmr4226766f8f.5.1797962259907;
        Tue, 22 Dec 2026 09:57:39 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm8663347f8f.26.2026.12.22.09.57.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 09:57:39 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	Michal Pecio <michal.pecio@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v5 5/7] USB: serial: allow drivers to use more read urbs
Date: Tue, 22 Dec 2026 18:57:30 +0100
Message-ID: <20261222175732.58496-6-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222175732.58496-1-ms1qaz@gmail.com>
References: <20261222175732.58496-1-ms1qaz@gmail.com>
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

The generic read implementation uses two bulk-in urbs per port. For
devices with small bulk endpoints this means that only two packets can
be in flight, which at higher line speeds leaves little margin for
completion latency on the host before the device runs out of buffer
space and starts dropping characters.

Add a num_read_urbs field to struct usb_serial_driver so that drivers
can request more read urbs (up to 32, the number of bits in the
read_urbs_free bitmap on 32-bit architectures). The default remains
two, and registering a driver that asks for more than 32 fails with a
warning.

The free bits are set only for the allocated urbs, and the remaining
loops over the read urbs already handle unused (NULL) entries.

Note that this grows struct usb_serial_port by 480 bytes on 64-bit.

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 drivers/usb/serial/usb-serial.c | 13 ++++++++++++-
 include/linux/usb/serial.h      | 11 +++++++++--
 2 files changed, 21 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-serial.c
index 60da5fc83..91ea2eae4 100644
--- a/drivers/usb/serial/usb-serial.c
+++ b/drivers/usb/serial/usb-serial.c
@@ -888,19 +888,25 @@ static void find_endpoints(struct usb_serial *serial,
 	}
 }
 
+/* There is a bit for each read urb in read_urbs_free. */
+static_assert(USB_SERIAL_MAX_READ_URBS <= BITS_PER_LONG);
+
 static int setup_port_bulk_in(struct usb_serial_port *port,
 					struct usb_endpoint_descriptor *epd)
 {
 	struct usb_serial_driver *type = port->serial->type;
 	struct usb_device *udev = port->serial->dev;
 	int buffer_size;
+	int num_urbs;
 	int i;
 
 	buffer_size = max_t(int, type->bulk_in_size, usb_endpoint_maxp(epd));
 	port->bulk_in_size = buffer_size;
 	port->bulk_in_endpointAddress = epd->bEndpointAddress;
 
-	for (i = 0; i < ARRAY_SIZE(port->read_urbs); ++i) {
+	num_urbs = type->num_read_urbs ?: USB_SERIAL_DEFAULT_READ_URBS;
+
+	for (i = 0; i < num_urbs; ++i) {
 		set_bit(i, &port->read_urbs_free);
 		port->read_urbs[i] = usb_alloc_urb(0, GFP_KERNEL);
 		if (!port->read_urbs[i])
@@ -1475,6 +1481,11 @@ static int usb_serial_register(struct usb_serial_driver *driver)
 				driver->description);
 		return -EINVAL;
 	}
+	if (driver->num_read_urbs > USB_SERIAL_MAX_READ_URBS) {
+		WARN(1, "Serial driver %s requests too many read urbs\n",
+				driver->description);
+		return -EINVAL;
+	}
 
 	/* Prevent individual ports from being unbound. */
 	driver->driver.suppress_bind_attrs = true;
diff --git a/include/linux/usb/serial.h b/include/linux/usb/serial.h
index 5866f19d3..413551964 100644
--- a/include/linux/usb/serial.h
+++ b/include/linux/usb/serial.h
@@ -18,6 +18,10 @@
 /* The maximum number of ports one device can grab at once */
 #define MAX_NUM_PORTS		16
 
+/* The default and maximum number of bulk-in urbs per port */
+#define USB_SERIAL_DEFAULT_READ_URBS	2
+#define USB_SERIAL_MAX_READ_URBS	32
+
 /* USB serial flags */
 #define USB_SERIAL_WRITE_BUSY	0
 #define USB_SERIAL_THROTTLED	1
@@ -85,8 +89,8 @@ struct usb_serial_port {
 	struct urb		*read_urb;
 	__u8			bulk_in_endpointAddress;
 
-	unsigned char		*bulk_in_buffers[2];
-	struct urb		*read_urbs[2];
+	unsigned char		*bulk_in_buffers[USB_SERIAL_MAX_READ_URBS];
+	struct urb		*read_urbs[USB_SERIAL_MAX_READ_URBS];
 	unsigned long		read_urbs_free;
 
 	unsigned char		*bulk_out_buffer;
@@ -194,6 +198,8 @@ struct usb_serial_endpoints {
  * @num_bulk_out: minimum number of bulk-out endpoints
  * @num_interrupt_in: minimum number of interrupt-in endpoints
  * @num_interrupt_out: minimum number of interrupt-out endpoints
+ * @num_read_urbs: number of bulk-in urbs to allocate per port, at most
+ *	USB_SERIAL_MAX_READ_URBS (0 = 2)
  * @bulk_in_size: minimum number of bytes to allocate for bulk-in buffer
  *	(0 = end-point size)
  * @bulk_out_size: bytes to allocate for bulk-out buffer (0 = end-point size)
@@ -246,6 +252,7 @@ struct usb_serial_driver {
 	unsigned char		num_bulk_out;
 	unsigned char		num_interrupt_in;
 	unsigned char		num_interrupt_out;
+	unsigned char		num_read_urbs;
 
 	size_t			bulk_in_size;
 	size_t			bulk_out_size;
-- 
2.54.0 (Apple Git-157)

