Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006841;
	b=m48T7aEOU9CGeZhrdv9zc6woa8/xH5qcLQMO2B51oP9kvrQkww3bhS85LixZXZhspMWm
	 6sR4V+DzB2E/di6xLBK+xDKOLkH0aT5uSsA3bQRcLf0cRa5uDSc3k4ZbqhUAwSIeNMiD0
	 7LUxGEm2aAGl+BscboC9w6qxbUooPedqO+KTO70lNF6BJWpdAv9OyCvfo7TG07ybWEfVA
	 WAzBqtxP73WxJsnAvvu9iasXnko8CitRJtpncIu12Yy7h9lVOxXIspbYzVhBg/YHk8OIY
	 rOUNys11GFgUAOMxWk2A7Dpqj/fkG/w+6A4RCB+jbRjA3qOx+uXksBOYMGmRrW/mF5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PlSPA/yPUDiEICTP6xcKxmwI6A2Yz9jtUIgp+GSizfo=;
	b=zBlZdPsl/k5Nqo4H+b4TyoGnqmnzawsTMWp1R1ytTOpZUv1P2p10WdR44DFkCwNZDcy4
	 Bfr4m+vHBan/0RGk5WWO1DnAvXfgHF5CBEfbBtR8SIndbPdvAg97f6PDsem8t4Nyr70ki
	 Bx2+AFyXMk9qDPBIAI+onVOx4yDeDXOgynAPDE9T9NMQB005won375hCUPfSJFJqc2Dhf
	 Cvq/lCvrrWgYEWaAE2FH/aV0IjaV9xrmQL8p+686Zbpv+KV6GEKTJ4cRpQaXpfjVM6jz7
	 UqU4unBdOidU4mBhtM0NdL3mGBYTnlnE+YJZNn7iolrqfe+QZywAdMpKfK2Ih9riMhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GtRvleZ+;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A467560A2609
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A467560A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GtRvleZ+
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so8333215e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:34:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006839; x=1797611639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PlSPA/yPUDiEICTP6xcKxmwI6A2Yz9jtUIgp+GSizfo=;
        b=GtRvleZ+mCAjrUXsfYU0/Op/4sNA/RHRLt6NzosJLRb5TXwwcPsUmcZEYsc7lMjcu3
         x23X2QI9Bw+HFUA5bU3iHSJ0bSlwDklOr9vxD3I0HZc3oItOjV/MZY98ohibOiFD0j23
         KFIH/bEfRCFw0vFPWC0voVYoCAgvcGLAYSMEyTyB5YGKKST71wOcXKPNzSFSc0TDgM+x
         1zNfo4k7kBlxr0qrz6pyd92u18EBLQ9KxYjMLcbf5OP3QAQFCmVzo6tl0pIw2nINJgc7
         XpRuLXkwp9sB04z2KEkzbprIKc58cXdxteOjYn9g1XzZW4R+TRETDAoKvujlBnuAKJnW
         hJPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006839; x=1797611639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PlSPA/yPUDiEICTP6xcKxmwI6A2Yz9jtUIgp+GSizfo=;
        b=xenRyiZsFVFk/DjPgzt244Z4wJIvuaE8/ZQtlnVq00bYhzqczQtKjJcaqR5P0eFaj5
         90WUkukakxVgIBUg4vlk8yKaDZhmtu4qbTqZZw+VhlSWniwskMT/vPkftD+mDD/no1o7
         F/tncV5s6FJkomRTjfLK+Zt5mGV7099nNpgpM+VkP7fuW6Wl16NBh6SpwpljaFkLu4IP
         tFZDxYdeE6x1QEOmP4Vn5JdMM+tKOjXCLbmi+uTxcoURJl98Or8J7iKDOZ7Y+1bbgn9S
         +Z17lxdkQ0Ex4I8A7Lcl8f8C0hfVcz4gzr8q7k3bAcpwZUZGj5rCkJMudTpXcRNXx7sL
         t4uw==
X-Forwarded-Encrypted: i=1; AL+hErFJsW4RU8ZRq4Bgs960qKBg036jwiUrTL/RiZi8YvweRjY91YlUaNiGH7ftH+A43WBNtSMxY+m+3jHCDdQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pKakN0Cowzu7dDpn8XSe9xXYt9w96KclrUirD1J/Lu7Fxrlfa
	PZne2zwZh3oI9sKFx4w7GO9yQdyvr3pwqFgTwePyAZQNjGHltgIei7mT
X-Gm-Gg: AZFdTZe39yObvCOoi9DjNbZLVS+wdildqnGRxbqybh4iVoaABucj+omWvUNWMv5eZsY
	6vMgBPIcnDcy3/DnqoaUHZKKrk9O0D7SwyPU7B5nEe4bLeMBuB3Kcv2/o0TRL3U775KI4ww/ncg
	MhZ+dg3KhrFkDXfV84eOWv8/tSMZhIUgbNen+ZeWm4g82/Bkeh332aWZr0Ow+gSye8gdWpj8HPN
	C9VY2X0IJVCsuPs9y/8KVYPFCOBxg81tpCJBfbCuVwT87n3iX9bONxT4hMAW3U0bq6sJFydUWox
	vyTyHKS3H7wnDSSKYfCdObepGaI9wpr9+olomvaxldVIrvew1Hz37SmzbgyYwoyhHRlyHYAI/Rl
	kz9hxRD08ufncCXfaCW7ydWBcTSVL14tj86j+sGCYAQYVRZOnPuzq/GzqqoK9b3/HjXYgKXf7sd
	ma40Fd/lQaYGP+lkhqFfu+AT0FrH0pA0Ja/BDphquGCb9tpayq/fsK8f78KKOENi8TVNyCHrY6g
	lOdZYxY+lKVKJ0onuPY8J+wgJjNDOwgxEqwIED+JhBzCW1g7A0CNYp/Bwg7lrUmXAvGA55jNXGZ
	MEZCQM4m/6pKi42zaZJ9lHH+j443Sk1eUef/ePyNOyweSHsakkVF4IZAogwu9iNyOVTeU1+AI4C
	k6gldCg3Z6sYc9iVYhiINu+8LHASQYGIiThsKsGX+9fpxhgvXIfYIDQBw4sODDybnuWlghXwIyb
	8re5TERqga1zKzawyiDlEfmhXvRfwt1dB8Vnz8gR4=
X-Received: by 2002:a05:600c:4f45:b0:4bb:b796:66f5 with SMTP id 5b1f17b1804b1-4bc2c80dd18mr41878485e9.6.1797006839061;
        Fri, 11 Dec 2026 08:33:59 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ab67bsm47186445e9.13.2026.12.11.08.33.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 08:33:58 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v4 5/6] USB: serial: allow drivers to use more read urbs
Date: Fri, 11 Dec 2026 17:33:50 +0100
Message-ID: <20261211163351.63686-6-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211163351.63686-1-ms1qaz@gmail.com>
References: <20261211163351.63686-1-ms1qaz@gmail.com>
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
two.

The remaining loops over the read urbs already handle unused (NULL)
entries.

Note that this grows struct usb_serial_port by 480 bytes on 64-bit.

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 drivers/usb/serial/usb-serial.c | 13 ++++++++++++-
 include/linux/usb/serial.h      | 10 ++++++++--
 2 files changed, 20 insertions(+), 3 deletions(-)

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
index 5866f19d3..7df729a44 100644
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
@@ -194,6 +198,7 @@ struct usb_serial_endpoints {
  * @num_bulk_out: minimum number of bulk-out endpoints
  * @num_interrupt_in: minimum number of interrupt-in endpoints
  * @num_interrupt_out: minimum number of interrupt-out endpoints
+ * @num_read_urbs: number of bulk-in urbs to allocate per port (0 = 2)
  * @bulk_in_size: minimum number of bytes to allocate for bulk-in buffer
  *	(0 = end-point size)
  * @bulk_out_size: bytes to allocate for bulk-out buffer (0 = end-point size)
@@ -246,6 +251,7 @@ struct usb_serial_driver {
 	unsigned char		num_bulk_out;
 	unsigned char		num_interrupt_in;
 	unsigned char		num_interrupt_out;
+	unsigned char		num_read_urbs;
 
 	size_t			bulk_in_size;
 	size_t			bulk_out_size;
-- 
2.54.0 (Apple Git-157)

