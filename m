Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796516330;
	b=e334eIOQoFa4PJu1SQCdDD212NaPvpUcIenlDeJ3nSblsSCyF3U1XeTrvGA1ncr2KApg
	 zHCT56Jx4twIpRwszfbl1iIq6DX5b5meew0x7YQoqGePogFyEHIA1JWoZNfVIwnFjxMyD
	 kT/b+oIeUw39MpL1gaFvzOQZz5JZwnUn8GTvIqCqSrK0JJLrOlrRJ/N/JjKzVAVTJDabT
	 17wYgDLcrUeymgoJ7/I89SEjuc3XnFPl3/C41aTiofx/e/NywsewmVdJINBelY06orQG2
	 2wuB/LSxoEz1JFq+nIazoroV4iDbWkgqSAbBXlGmnHsvnmOUf/3YzgCtavS6RRCfDlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796516330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F5q4UFLl62/4qvXKyn3v5I6BFW1mfp/dIpAHqxe190s=;
	b=h7sAp146IlPgO2V7CxvE/xI0ar0t5dtjtmvdbyT0h2zaOjFbRQPHaZ/4LdOGyUMZixR/
	 LuLp9YXN7XdZUYmD/EnfbE7NIunEkiKUikCL2678VnR0LDq1Q0Vb+Sem5MvloiB1lMrNI
	 YC9YoDQwlMhvklUsUWkwT6Xc5oGQWVfg4+6bXQFAYLSCx2kZeMaO73NkfWNp4OkLShwA5
	 Z4XEtT07HuizqcUw91QjsHSQ2FC+oM3CS5IVUg2V5IBlyyAxx4spIL+6hmi8eg90O4ACG
	 gxlC+dDNyVlU4Qf+yds5qdsrEgSZKuvY4po1W9pLvJclIWgfq72Vp+yfGHTgDC63/QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyBZ0wBs;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A657606A338
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 00:18:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A657606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyBZ0wBs
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso5195444a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 16:18:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796516328; x=1797121128; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F5q4UFLl62/4qvXKyn3v5I6BFW1mfp/dIpAHqxe190s=;
        b=IyBZ0wBslE8cKpI6n+jQGzHPw4erRg9RIPaCtC6qwPdxyYwUq6p4bRkhWzUXxRthGB
         sgJBEiTMDqkvP0vV4PYPDgkKiSoerPGkKPK9R0Yz9cllzzb19/LeOGMhJkoPb6M3hFj4
         DuSOA4boW+17/he9wZ3DeN9kdkqeSAXWwrh9enAyeSWTzRjG5jD+zFSVlnJgpaon9Lew
         dDrDRH40oheSPHFq2Orv2tS4KEBWxDMjnUO9gd1giZQeui37kueBoelqhR7q2Rwx58ho
         ytIPFm5Xtm1db+zS+XnjHlNhQ7SXYyWhwEmLjjKHsXCgK8zfKk5mQkgJhAB8C/g3EiFY
         +sJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796516328; x=1797121128;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F5q4UFLl62/4qvXKyn3v5I6BFW1mfp/dIpAHqxe190s=;
        b=mAss5wQUx+ClZTFrHaggl25a1bJW9IhKN6dd0s8LJkdYcazYgmsyk+clVr9wUbatqY
         YKNRAz3zUaPg9PVFXisCUdt2CfNWKWVRrGDRORetY/LnH/QKGJNU4i9aF981PowmHvg3
         GG/RiWu6ZDFoSmg/5r6TQhSfq68Btj7zWYVwMO7SvbFCvZHLQgJLkfh6S6EQjJoRVmCY
         82eFI3Nm8DmPTSyhQ0+BHTjsrhDhUB/46KzFQiLKfuh6Aunos4mbKXqE/ocxmW4vBg+1
         5WDgsF0C5olBkeurv89NytGYKK/TXhwV9glfm7ATesstFAup8pUVxUrmcibVJyGgQJFk
         pJ5w==
X-Forwarded-Encrypted: i=1; AL+hErGEC7vw6rClZo11MNeza/ozh7RrEYkB6Gj1V6AZvXr0UldRH5kEUopw/CnGeppxBkjlJnhrZ2okM7TZWVA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NN5LDclMJHopVjakUYP8hKcUoGZg1jUHkc30DjsOR1b1VYl/v
	N5b3bkH1NKAG2q5hHQ5RpBmPCC39zi75uXK+8jzJ8NHiKKPsN9HOoWam
X-Gm-Gg: AZFdTZd6+bPA5rbM6unbA52ZG1gaIqE3xNIlbwSGBjfDftBjX0I0VO0hPmXUPChRo3v
	c+U9RsNtDjEzr0RwHA9tbNX2sZj7bmyvcdqbjMhnhd4uOMirFAXOXJZEfH0LK2vosgQpyvVSsFG
	FyV9rmVS1dxSnkUzFDsD5xbrtUurd9Q7ljxluGJnXNYU0WlnWSu/GhvPCCIcit4rWLwijhffE9o
	0ubdzKtLhuqlCoRmVmoerXmbrnNvpH8wSKImsHWjQ4C6OuXnsFj1l8/nQsUhBlWGEBxea4+VtaV
	GV2/atB1YFE37Xmfno7m/2xljOql/eBP9Vj9BC0bkJjT+eq2er4h3yUbqDajUfmnFvhfheYTiSa
	JtLUDYCOouzwYVGJNDd1o5gAtwO00xey94Me+3VRzAEpR2zeW325XTVLoHcEiUocxFJHHt5fOnT
	89Vb0bxu6YfNoOMuccP2c3mXCPYQYIICbUxWqh62ZYjFrHIbC1T/otIfY2tcZdd181XaXhrG4lb
	7/Ig9ZnQ2QVw+V4MGWlDZM+qPDGr1lGGaTRFVfZcWcCI8Z9QwvtKSV3tBxq7NTFs1V1ckJJjLZ4
	Yu0JQ9VwYQ7TpNDDm9a4MzlezzDRlEsdzuu1+6MQuFlQjY521QKkaG1QurZJLBXzM+Wad+gjZMO
	jzdvPb2JPzwT+2Zw2dEpale2KqbO+lVMF42PVUMpZat61RaiYkFYTsdOEZIGzWFsxNuITq6ZcUj
	D23Bg5iWnOrRKTE/DD3GBIEYKgO51Y2FxyIdhwmBY0Lrdr
X-Received: by 2002:a17:906:9f87:b0:c2e:7fe7:2898 with SMTP id a640c23a62f3a-c5262203fb1mr415489166b.12.1796516328479;
        Sat, 05 Dec 2026 16:18:48 -0800 (PST)
Received: from Mac.localdomain ([188.146.22.246])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b724esm290077766b.42.2026.12.05.16.18.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 16:18:48 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH 1/2] USB: serial: allow drivers to use more read urbs
Date: Sun,  6 Dec 2026 01:18:43 +0100
Message-ID: <20261206001844.14858-2-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206001844.14858-1-ms1qaz@gmail.com>
References: <20261206001844.14858-1-ms1qaz@gmail.com>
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
index 4a19621f0..6de1823e1 100644
--- a/drivers/usb/serial/usb-serial.c
+++ b/drivers/usb/serial/usb-serial.c
@@ -889,19 +889,25 @@ static void find_endpoints(struct usb_serial *serial,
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
@@ -1476,6 +1482,11 @@ static int usb_serial_register(struct usb_serial_driver *driver)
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

