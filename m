Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006840;
	b=gBl4zRqqC6s5DBOVKOzLNEk25CCaLzDnAgpK7lGdaFfvfm41Z8r/Rx6PoqVSi7cryfb1
	 Nj6SpCNpvfGIbgZiveOmQWX2mOkPIxNDh9g7/uH0yt5PCE6uZIZyPAwWTpUj8iETp1PZs
	 SxjRldUQZ1euLrLnwHRA+TKcQ64JZMe382YyErkcZ+RIonwg/cigXf97/0mRf4WDff1X0
	 OuIBN6lChkucY26+Q6zcNB/fNi+2FoHbEBwahq1SYCPF6qDTfIr8nbKBty6eSMZKbgNgk
	 GZhtIYSQnKQcllOK22guzU+4ItoCvWY2GeADbKZ3IAg4r+Ioka7U+Id/AOaouYXAc2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BjQyFkqqBXEEUWUZ1wOgwpPZeBdzh/gAOoTd/4jN/V4=;
	b=qcmZd67W5T3WzSyHK+KnNTqAnoNBkzcBfsCGQmSAYjPxtZ/cf8FwGk8zCLxzPCGoQhBQ
	 ou5Id7Eq5sFZH3KB16ke1fIHF9rd4x+8RY8ytKK9uqxXo1hT8ANGVej8jQaUcuwAOcN9y
	 s6AnW87Pbpg9MriT6zyHVj6NniXN0vP7bkzG+i5eY+eHPY0xvLePqAg500Gm6QPjOB5mG
	 bVB8ftObLwl9YQdw6oYACDRlC2NweJyA5eE0WUTvlorF0pyw6StN9pBjItUvWyIxc2eTo
	 hAfbyQW27FXNZqddppgU+h7LkW3yden9gs0eMBizKxZ44baHkACZWybZ1mhaGj3jG9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vu+XC1HZ;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E03606A6BA
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6E03606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vu+XC1HZ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2d6c2339so6325265e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:33:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006838; x=1797611638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BjQyFkqqBXEEUWUZ1wOgwpPZeBdzh/gAOoTd/4jN/V4=;
        b=Vu+XC1HZ81OQtXRGO8bfU0LnYjMak1buKox7bQPHC84clHWYzLRoSOtM/A6PL0PRh5
         DSR4tc60KgGYAv9DCz2DeZUnsd3kja6PszJ0sgohPOTvGycdhlpFvKUbICtELgHpOCYn
         F/As2eP+QLKYuVUT1s+F+4HWQMoKBhycnjdomeNiBlLnZszzVBYCAFWg9lrjI0cmJUlV
         qkjTSKvtGkIAGccJqW+/cp42QHq/VGLbCP/9Fe9B0vCsDgXUCTRqwBZ8qki5BbgIV1+O
         7fePRwgARQbRcIvUwkTNpDesRidsvkSyjAIl4Oolq80oYmQkPkw5rWu6NjwenAZH7OzZ
         SzkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006838; x=1797611638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BjQyFkqqBXEEUWUZ1wOgwpPZeBdzh/gAOoTd/4jN/V4=;
        b=Pp+VHVwpctF9PjbHq2hDEHBzD9Dl2LaFNY/CaywM1yJlY01OTUhPwpm2ovqd/qITqn
         r/5v8WK0Nq6Quwaw2+HK+O1w9rybXbDROgdvobLA9VH5e0vO2JnJ0mUGtSLpRNYuOIQV
         SNGF41tXm1mO4wvQv8iTCPj8fDrX8+NDGq7NtSUHGTzuc8197j4ckH6ddGSYYQ4lQdK8
         0gtHKrypQHidappYntozXQbqvpOyosY/jBEBCrCoNqiN35Ax6ku+iAuXtdm135VR/4vc
         +st7Ak9EASNeHd0e6kzFuGgWsJu2eEY4udIBOvi+Szv/h6/QlBGgEB1ShuQdlTEUN0ea
         fTng==
X-Forwarded-Encrypted: i=1; AL+hErFuyI9zjESgprCQ0yignuwXpkM4eO4GRJmFy6iFLUudU8b/o86knSyrJaWpWFgLYFEdj4gMzl4gxWjRneo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ceFbImh6uRFefD3a0+cF0RqyV6/wcOa3GCqppUDCbDfAKE3u8
	J6gBPfn4/bddqhht2Y60NuKEy3q8lVGXtbO1sBZzK+kIZhbG/BER7F1B
X-Gm-Gg: AZFdTZfaQa1i+QEFXCec3WkbrE20M2C4vgJ14rvG6jn0vLdPhJpsMdq1IVB7c8z7vG1
	/At+gspXg7pqV0Ijqvk/IAYaFQRBA3PqwpksubrFD0++bK6vWLOV06TRn44NCHIjx7mlsAUe2Wx
	u2CKcgyjuXUOn5iygsOMhK/cJtAKEWmwA3puz0Nf9jeC9TCbORXxTQORbFlQewuv1OUH4bs5TXg
	ovEQpBb1HlKPlJOkphTrJFFfWfKLbDXvhnLNs6gcXjsccmLQNKGia8/kJIAgszY/k+5BnteiG2V
	gd3cWtY5m66UxfKQ+1LG8WCKm2kx46pUOzJfoGSNzIZcZIJAXDj8xFOka3vJ3mTMxF/HM2SPGPh
	VQ3O+qOj2K0jzQ37W7nY8fK5zBqmdVuzooYmqGuEkeleCgzzqCEwMQPWvl4HMrEFb7628z/q0yb
	kws544FuOoeeORcZFNANyQMzZW9OzCcGEQ69SvbE+SzoWjZyIJLXdYJk8UGmKNgaB3N3iYy0jvQ
	JV+l9CQow22/3l2ej0JBGFHbs/kq+TZ3Qip5YL4vm9VOqRySHfAhaOyc5uA6XdB8VuYi10DYmyt
	FWi2pn83ok1GVrlV4skTmhBB08bOogr7Y005z8xNQf2Z0pjXLz+GX132qhub2er3j6SYvNjihOA
	CHDP4O44xPtTlq9OkHWIQUGjAKs9kBsHt6RSW4Gz4DmV12bc/U9bu7Q9tGv2tW8wpnz+9xbsGoA
	oCaKnn39hi1lGr/NHCiDrF+QnfRu1GqT5cexyLmfw=
X-Received: by 2002:a05:600d:8:b0:4b7:6942:39bd with SMTP id 5b1f17b1804b1-4bc27a34050mr48536785e9.26.1797006838048;
        Fri, 11 Dec 2026 08:33:58 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ab67bsm47186445e9.13.2026.12.11.08.33.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 08:33:57 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v4 4/6] USB: serial: kill and poison the read urbs together
Date: Fri, 11 Dec 2026 17:33:49 +0100
Message-ID: <20261211163351.63686-5-ms1qaz@gmail.com>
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

