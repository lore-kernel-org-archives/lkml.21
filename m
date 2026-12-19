Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715805;
	b=ehjVwcniGpTZhK/G9TQF2Qo4QzlcdTni/h4mL6nDow3rkEFv0R8aYdgH/H85scEpZB/X
	 YRPSzQFgGzfkPgqZBTc9Kqp/wE8Y99Lt6vz9BkpIPFazAhFcH951q+leMvew2o4FdPruK
	 Vw+LEQej0CxZhjH8YjIMb0sBwu9IXKhkuroI6vlqO0L6VG/3IizhOYzv9boNIgocCB9/S
	 6qmMHNiTLnNcqotnJYmtiTEpn/S7ycOJXO2kAdq9Pp4Ahu2FW63M1OSABC81FG+zExO8n
	 0+o8ZYYHwOMrZfKDHUGgSqWVOTRKGQ/0Uw8aHNnodLcPakNym8YkNqOSy/dzqyxZk7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=clC8UTiCuP3YLY61ls6j93BF9Jrt06Wdul7UlpZCT6E=;
	b=iIE5Fa5aaBT+f8HwiVe1gNt8CY5+i/diDsEvP1XN+FNb78MwQ6EXdo6wzXA242eBcZvU
	 mOVa8VyooZXqEIxmqrN7crMr4XjCNFVKdn/6LD6LOW43MRATuRgaSKHxTaloqsjiFcaOS
	 JEnIX8pK7UVWEJ9IqMfUuGcRFBYwvoMgcpcympQ71FpyZhnNWjgP65NMYut+C69W3p6Bm
	 /zbA9t4rLdViBJl9Zh62pf10BTU9NjN3+pPaJXHj2ug5RypkHyg312lu4VAHV7tbFGBJp
	 w96hG48K6lL1PYqn7ACiM/PT3X6qfcl2sLC9pykFTMbnqtbMOWH7pmLpLKD04bV8NvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXqGygX5;
	arc=none smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 108EF606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 108EF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXqGygX5
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7dd7e1487c8so533636137.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797715803; x=1798320603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=clC8UTiCuP3YLY61ls6j93BF9Jrt06Wdul7UlpZCT6E=;
        b=jXqGygX5ENcSkgGTVQOcHdoBqqM2VytvFF88giPLAHFE6VbBVK0ZrxtlfNktNynxcC
         hURRB21sUdn8SdtBjv7hsv7jCn5PQ6VX4BJtKQmmIKQXgd4rn9NUAfbpLBdk27EyjrgE
         PH1JiT8ibSQVpBTJFQc3/FBZpRLrwevU4C/w9WuKkG7NkUCLNocE0z+/AFk54ocRTyyw
         kgBR86tfPY4AK1HtV9jycNwm4jPNXE40NgAqUOsmRdh3MPfNoje10DR2pWMHU7Lk3s+Z
         sH0SXoJ/AJlyrYx+IBC8rqht+SKbBEsOW3nyOM2SVidy77OAsFx1qsyUu2gXoB/U3aJn
         zLNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715803; x=1798320603;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=clC8UTiCuP3YLY61ls6j93BF9Jrt06Wdul7UlpZCT6E=;
        b=v0NKKT8zT+RWkqQDoltSXE5jQSiBrVJwjs4Nbl0DmeuXyrVHlxkoMaNB7DvqGZzPF8
         U5YNaEuuA6SSlF2kZOM0dGZIlmfdqBWUBK7Qv/fjIBCFi8DtiZpJ9OHFH8OwmSQAdA3B
         d5yIcwa+ubxnFjlO4F1aQokv9tJJQsYRiDj7AH1u8/wywswFlqVN5/UkBn8cWKOoxO+Z
         y8mity3rh2IarbceBwJ+v+QY8te1rr2si/T0bQerPA6gctPMHReRGOpphf2mIE6iyXrd
         +y3Njt1wK31MNwPmD1cq2v9dJ08u/w+wOrCHDVLxD/VWRQQgAMgvXNCA8LWYY2e/pyLB
         9sCA==
X-Forwarded-Encrypted: i=1; AL+hErH3+e31eDloUSAKBBH8+aGL2iorHM10l+GAdIva62ZyDMbff7SqDUOruD8vmgo8Y7E3s4hG6lRkZb0PDUI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFbd7vsu3s10Y5AqGG6DKY5sO0LvicH2FvQ86aorPcikv7oASz
	qXEb17OrDjQY6MxgOSUgViDZNGqRWpmCsOja+9AT1kq9ybkOs/mgibae
X-Gm-Gg: AZFdTZfco5PxgNZxe8qbHygvYbcoh6U6Gr55G0nDkcbTga9eeQty303i12/j/hiRLR+
	Uc2y+4BfjB4y5wL7pUJlIsbgJmOo47Da0jSaH+uivkZoOrg44+rHSoPMgRR83ctZJHI0hmfuYSh
	aFBeie04gL2aAQ1YEEIl36wlLYeMQJs0jHZ1Hn/LRew/LRKvXog1NKs0wwLqA2Q94vj3yFz2lTZ
	RF8HxaTOYxgX6gZrN/d4+OH+FtOoJyo5a0XRM/auDsMhknrYXvdBkrbu/+hZurCpWUwFX3bW9VV
	xov00EKq+GkN9C8a4x4KoKtJp6qgaELnG0CTS+1ojAUVHo62DUyZRqxKlBCmLOJmGEki0rdV4c9
	kq/rkqKaqVnHrIgwlLrpvkRaLe6CHC/nCkAySMW6j7DF0ueoTH/PGwVOsLFyv71nADChMtA1g0V
	Occj3HsWN3cOG3+WzxpkwGZ9Alm6pOIYoLzeD/QpnkZdFQKdLgwUGIk15ITzMc+g/Ke8/svxnvE
	W+uhPwD0kfSaQI7GvyDhOzyJdPd+A7ew4iZObaRjV1NozvEOxORLgKtq6oDqX4zzew+jAYHujyS
	S17mpSAVP97Lwvnl/T7AI4dVOs0jn0tCl7bz5yGD/iICw1J4787fvinyfQfvcyTIHMF7yBaai5Y
	mf0R4otFIetpsS6LpOqVuMakcUiY73pysxXLiCZVHgR3h6X0LkZHm5uAt5WJjslYZul28k/bnnQ
	KcTw==
X-Received: by 2002:a05:6102:5124:b0:779:5049:87b2 with SMTP id ada2fe7eead31-7dd92d3ec31mr543976137.0.1797715802844;
        Sat, 19 Dec 2026 13:30:02 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a364fde9eesm243892241.3.2026.12.19.13.30.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:30:02 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Srinivasan Raju <srini.raju@purelifi.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] wifi: plfxlc: check send_vendor_request() return values
Date: Sat, 19 Dec 2026 21:29:50 +0000
Message-ID: <20261219212950.21858-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In plfxlc_upload_mac_and_serial() and plfxlc_download_fpga(), DMA buffers
are allocated with kmalloc() and passed to send_vendor_request() (which
wraps usb_control_msg()) without checking the return value or verifying
that the full requested length was received.

If a USB control transfer fails or returns a short read, subsequent
memcpy() calls copy uninitialized kernel heap bytes into hw_address
(later registered as the device MAC address via plfxlc_mac_preinit_hw()
and ieee80211_register_hw()), serial_number, and firmware_version, and
plfxlc_download_fpga() inspects uninitialized bytes in fpga_dmabuff.

Make send_vendor_request() reject negative errors and short reads by
returning 0 only when the full buffer_size bytes are transferred (and
-EIO on short reads), allocate the transfer buffers with kzalloc(), and
propagate errors from all call sites in firmware.c.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 drivers/net/wireless/purelifi/plfxlc/firmware.c | 49 ++++++++++++++++++-------
 1 file changed, 35 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/purelifi/plfxlc/firmware.c b/drivers/net/wireless/purelifi/plfxlc/firmware.c
index 8a3529d..3fa0a43 100644
--- a/drivers/net/wireless/purelifi/plfxlc/firmware.c
+++ b/drivers/net/wireless/purelifi/plfxlc/firmware.c
@@ -12,10 +12,18 @@
 static int send_vendor_request(struct usb_device *udev, int request,
 			       unsigned char *buffer, int buffer_size)
 {
-	return usb_control_msg(udev,
-			       usb_rcvctrlpipe(udev, 0),
-			       request, 0xC0, 0, 0,
-			       buffer, buffer_size, PLF_USB_TIMEOUT);
+	int r;
+
+	r = usb_control_msg(udev,
+			    usb_rcvctrlpipe(udev, 0),
+			    request, 0xC0, 0, 0,
+			    buffer, buffer_size, PLF_USB_TIMEOUT);
+	if (r < 0)
+		return r;
+	if (r != buffer_size)
+		return -EIO;
+
+	return 0;
 }
 
 static int send_vendor_command(struct usb_device *udev, int request,
@@ -62,14 +70,16 @@ int plfxlc_download_fpga(struct usb_interface *intf)
 		dev_err(&intf->dev, "request_firmware failed (%d)\n", r);
 		goto error;
 	}
-	fpga_dmabuff = kmalloc(PLF_FPGA_STATUS_LEN, GFP_KERNEL);
+	fpga_dmabuff = kzalloc(PLF_FPGA_STATUS_LEN, GFP_KERNEL);
 
 	if (!fpga_dmabuff) {
 		r = -ENOMEM;
 		goto error_free_fw;
 	}
-	send_vendor_request(udev, PLF_VNDR_FPGA_SET_REQ,
-			    fpga_dmabuff, PLF_FPGA_STATUS_LEN);
+	r = send_vendor_request(udev, PLF_VNDR_FPGA_SET_REQ,
+				fpga_dmabuff, PLF_FPGA_STATUS_LEN);
+	if (r)
+		goto error_free_fw;
 
 	send_vendor_command(udev, PLF_VNDR_FPGA_SET_CMD, NULL, 0);
 
@@ -119,8 +129,10 @@ int plfxlc_download_fpga(struct usb_interface *intf)
 	}
 	memset(fpga_dmabuff, 0xff, PLF_FPGA_STATE_LEN);
 
-	send_vendor_request(udev, PLF_VNDR_FPGA_STATE_REQ, fpga_dmabuff,
-			    PLF_FPGA_STATE_LEN);
+	r = send_vendor_request(udev, PLF_VNDR_FPGA_STATE_REQ, fpga_dmabuff,
+				PLF_FPGA_STATE_LEN);
+	if (r)
+		goto error_free_fw;
 
 	dev_dbg(&intf->dev, "%*ph\n", 8, fpga_dmabuff);
 
@@ -238,39 +250,48 @@ int plfxlc_upload_mac_and_serial(struct usb_interface *intf,
 	struct usb_device *udev = interface_to_usbdev(intf);
 	unsigned long long firmware_version;
 	unsigned char *dma_buffer = NULL;
+	int r;
 
-	dma_buffer = kmalloc(PLF_SERIAL_LEN, GFP_KERNEL);
+	dma_buffer = kzalloc(PLF_SERIAL_LEN, GFP_KERNEL);
 	if (!dma_buffer)
 		return -ENOMEM;
 
 	BUILD_BUG_ON(ETH_ALEN > PLF_SERIAL_LEN);
 	BUILD_BUG_ON(PLF_FW_VER_LEN > PLF_SERIAL_LEN);
 
-	send_vendor_request(udev, PLF_MAC_VENDOR_REQUEST, dma_buffer,
-			    ETH_ALEN);
+	r = send_vendor_request(udev, PLF_MAC_VENDOR_REQUEST, dma_buffer,
+				ETH_ALEN);
+	if (r)
+		goto out;
 
 	memcpy(hw_address, dma_buffer, ETH_ALEN);
 
-	send_vendor_request(udev, PLF_SERIAL_NUMBER_VENDOR_REQUEST,
-			    dma_buffer, PLF_SERIAL_LEN);
+	r = send_vendor_request(udev, PLF_SERIAL_NUMBER_VENDOR_REQUEST,
+				dma_buffer, PLF_SERIAL_LEN);
+	if (r)
+		goto out;
 
-	send_vendor_request(udev, PLF_SERIAL_NUMBER_VENDOR_REQUEST,
-			    dma_buffer, PLF_SERIAL_LEN);
+	r = send_vendor_request(udev, PLF_SERIAL_NUMBER_VENDOR_REQUEST,
+				dma_buffer, PLF_SERIAL_LEN);
+	if (r)
+		goto out;
 
 	memcpy(serial_number, dma_buffer, PLF_SERIAL_LEN);
 
 	memset(dma_buffer, 0x00, PLF_SERIAL_LEN);
 
-	send_vendor_request(udev, PLF_FIRMWARE_VERSION_VENDOR_REQUEST,
-			    (unsigned char *)dma_buffer, PLF_FW_VER_LEN);
+	r = send_vendor_request(udev, PLF_FIRMWARE_VERSION_VENDOR_REQUEST,
+				dma_buffer, PLF_FW_VER_LEN);
+	if (r)
+		goto out;
 
 	memcpy(&firmware_version, dma_buffer, PLF_FW_VER_LEN);
 
 	dev_info(&intf->dev, "Firmware Version: %llu\n", firmware_version);
-	kfree(dma_buffer);
-
 	dev_dbg(&intf->dev, "Mac: %pM\n", hw_address);
 
-	return 0;
+out:
+	kfree(dma_buffer);
+	return r;
 }
 
-- 
2.39.5
