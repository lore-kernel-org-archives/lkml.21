Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745994;
	b=XaU6+lUph4VjEDHPlIPCixs6FBMwgcV7SERrkr6P4SQG+UhifvgGCeVXsXLzH1WkcMaT
	 OuNF0w/2XNry0i4axlJeBWDc7MdWTH+T7nlmjHy+5vd7Edr/wczu9gEIvz4iUe0NZqGfi
	 UD/NwRdZk/0AQ+Y2/5iV0mHf76rzxMEGKuxzJzE74VUf0yWXbfFNjE9yAUg/Ku+JP10Dv
	 x2lI+uNkkUNNn+/bXzDVeL6G9ojeQB1PZCtKEKotPj1AwWyPZQ2CZ0ZwDsSGUXs+bey0R
	 1pZLLKqw8AmMAM0tv4nEvRpaEmQVxe5u5Hlf6pAKwGa1mn9MUI96+PPbKWdrS6tUv3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PlSPA/yPUDiEICTP6xcKxmwI6A2Yz9jtUIgp+GSizfo=;
	b=uFjD35s9jn7KiaGisXzetPTIXRiOtLU8y/jiWL4JAeUNHR7zG3ahI7FHTfIkYhkGJw5D
	 nSCvtKO4LDde21j2ER1mEJnmplyG8IOtE9F+3k+TA3taJzKPQ8IgfrZZMjyg32CXa/HPR
	 YP4XiYOXLnRgbQHf+81NH8SsrJtgOlSMJyc8xAGl3NVLdsYv45l4YvwnCxblh71zUruWT
	 Lso0f3C1DU75zDc8yDZTgErs7e15QHRR/cTp6hvXIycOjfv76DAkKqgIZDFd2Jj3wbJm0
	 z2AacVpYYWxrHQ7H3DFpDotOurB5R+8d86dPumkGLX+I/km9uDM/wXRmyJLgTgkWMLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWElUowE;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D659060A2605
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:06:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D659060A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWElUowE
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so11121f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:06:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796745992; x=1797350792; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PlSPA/yPUDiEICTP6xcKxmwI6A2Yz9jtUIgp+GSizfo=;
        b=iWElUowEAxG+xF/EaS9f9vUAebyc2/AqfsLYOmVRiW0Va3Agm4VdJYQmmM2G1uiD53
         uV08USKeMsiFoVrimwDmZaCxw/4eCKy2V+omzIaqDWCoAGjfhH9beUt8Ozfa4Dpx0rfe
         4ey09dVtFNLpcFclfzt4pE6IiiFsordFWeMkT0f3EDen+QAT115eIvBM0Z9PTwarQIxd
         w6DSdy6hgNSx6EFqmZxWLuzBIRUM6xNd14j4+fb0M5mGBywLknzaQ2lKl19aDqZDYvFS
         6IlIit+PgoRg5oG+07gp7DWZiGhjfx7Z7weNcG/Ew92xHZag3XcnKYe8y1LLET69DOhs
         /PsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745992; x=1797350792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PlSPA/yPUDiEICTP6xcKxmwI6A2Yz9jtUIgp+GSizfo=;
        b=W+OFxm5B+iCzTdGOGa9dyeVNH2LyvCLHm9yrw1G1DCHadeeB9LS/7aRss9zAdfq2wn
         irioyhqDzwbTm/bga/lLFWh7c/N6BBzBjxXmBKpiLGZBtIF4fwqMuIHAT5r/f4EjkkwD
         o1VYVCJdlZuR9BE4RaKzYa6KCGla9CbLeQuDT+D9Vwpe3BAapGj4YRzjNjC5Re2gAwfu
         rN7qiHs4dkYL6PUKmhIP8ekuR3CYiMk4P+SWBosU+C5PVRP9VcEWwKjH8/6BWI+c2qEG
         gEE6qwXFEwchMkAKz3OfT7O9HsMwiHkB63E9caoSIuYg4OjvVSobp0mvTeDGqOScGyHN
         NhFw==
X-Forwarded-Encrypted: i=1; AL+hErEP6cJnVwzyVJG0tje+A/WQJz4ViIcX3aqUrkorQVVpEzrsX0nzgEsAFqND70CkZ3n2taBpZ/w13qSaaqI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoPXvV2lz6P2wqJTs8j4xB5t8rttKc1LnXfPkhaxw6alWdNySc
	CQkkvJbymuaGSgUUuo9fhkmll0MdUdlxGGZMW/T7J6zb0PZGRqbTtQGf
X-Gm-Gg: AZFdTZfbkaHSrm4bFa74ptwYYwMFjK3FjpIi0xOa8lGG0kZQi1i044Vwp/jBUhGI0ST
	tNlqhgivWUhT+Umo11/GXNghg7eeIcF9/UKnM5k77IDoFmN6uTuMZTxYv08GM5wR7gv9wDgdkyS
	8xG9huUk0gwT5/aNb8Xp+6o6Swp6mIJ5HPDGMKnRDpSjkAdlX4csEvHajy2B0PyRHmKoGhih3/n
	XzVSUhcmX4CyM4A0xGB5wXs10+ObKlJ6GuK4G+xAJk0imYAtDG8rW0fI9SB9O9muWTqBh8LC6S0
	IV+4wph+6Jqn9DUvpclGeujHtNWEUuPyos3XIMhSdKD5qWLd4rqbo4n6lujKMexb4F0weINfkG7
	J0CoGwc/3a1AEyg5W1c/a+RdfE8/WOC6Lxm3XYARUFYXF53mpvw6DLRLFTY4vObOIKlVpUumDRe
	kjxuSvbkJFKBoxfgwtDSELMOC9s7CfQD5C/+DHkz90En+fOXozYJ8heE/+ehMmXGP0oLLMjXa8a
	7lr0o6WRzSacSXUVmhWuGTsJNIGIpAi1GXGPpUpmJn9/60I8/LwMtitLq2GV5r9sP1qW8qwqf+K
	sFb+lUft07ebHs048fqeZiMC9mDda0Kv2AFQhsF1vYa75XkpG0g1YpSdgZ46fAyYS1+Aj/ipICp
	5AzWPq0anVYkMcwRjDaqY2pvOwvtvX2cfLs8s4E7ZRasJfQvxBxsDPTow9Bqj+mfnt76euXvPxA
	ap55lMwZUMJKBX5LidgWuF1NDJgIRJEb+BHyf77b0=
X-Received: by 2002:a5d:6f13:0:b0:4be:385b:afde with SMTP id ffacd0b85a97d-4d1ebe8a7bfmr26052835f8f.46.1796745992199;
        Tue, 08 Dec 2026 08:06:32 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3c0sm32739960f8f.11.2026.12.08.08.06.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 08:06:31 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v3 4/5] USB: serial: allow drivers to use more read urbs
Date: Tue,  8 Dec 2026 17:06:25 +0100
Message-ID: <20261208160626.17200-5-ms1qaz@gmail.com>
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

