Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006842;
	b=c+8cWg+llGQU9TsIUyzOXQhz+KBmbgkhueiy47INhBWTyIAXfgkbFP1s/F2D3N5yTwf7
	 nNGvyUlasf1LoheNtJcCJtPRO0AHwAMXf62zMuuR+6InbAE7JeQLEb98psiAY9QKCAR3R
	 aw2dmJ1YoNhsDyNTV3UzWWrVXTSgCoeBXLqyEqf9o8q4RPGpbDSn2y9fXC2Xd8Gk0Kyam
	 63cXV3l+xqOVBVy0+n2Vm4G3Nij/3ypw+n1E98t1OB3o3wJmJUpSroPOuh09BajH7fWhq
	 FjTq6d70muAPd5lprFv+ZwaW+EXfitWnzF43tK+E6HNVSywTm1znM+3CrUJcIuEQ2LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yDmP5FsbnlCHt/SNXAYvLntKHpvdhxP1BmoYtc5AkGA=;
	b=A47ncbT/20+z9wn6y/9AG9wQb9UuTejKRQo/KhxACF1+dGsqfV9ALhVt3gqW9l8X1FWD
	 EmzGqUXPqUZO3HL6KuwMPSxC59z6Tbrr1a7yWtrocmUeMxfc+BrDtu1zhxRaUm1poSI6p
	 Srx9dxL3K6hfb/OjptQFEBI46altWpzmXNoGXgRDj3Xyfs5uUwdz8DH3NX119aHPJBC6S
	 vXtsbL6lMLYXt5C95x2ixbpApHrkdPZAHlrKaXTOS0bXq5x9mTXisFnIOH83NtLhK92J4
	 UuXr7MgvwISIXLY8zACqChB1hv6ssER5EMAXdQw8L0QYj7DMpHDD3ZDY+Ttv+rD+pLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftNEsZbG;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA40D60A2622
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA40D60A2622
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftNEsZbG
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so8511245e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006840; x=1797611640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yDmP5FsbnlCHt/SNXAYvLntKHpvdhxP1BmoYtc5AkGA=;
        b=ftNEsZbGp0wWZu0Kei1Fi0k7Nh4WbdDSLZMch5ONG0UDfe/LdnX97UkXa4bCiJ3wKK
         lTqZ581Mrov4UMgcOn8rkn30xr4/Bp+f1uKkLo4gfjEfMbcjb5YsqImWTD/hL9SQQZji
         F7PNd11uRbqqL20KwCyTlpXcqlpxPACgVXAMlfwJPZagpjjTzgFL1c7LMKolxlfkYq/G
         j3RGVq11e3v0wyendzi5ZPvVVvo312lqYYxSltWOlo0XFDWM0Mr3p//yqX7kP+YElSuh
         JCm0h2NPhMynjj54T4HIzpvF8wRhXBQLRMsrw3NFuO0kqwIOrei3KieLnDRLH7aOiFxR
         t+bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006840; x=1797611640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yDmP5FsbnlCHt/SNXAYvLntKHpvdhxP1BmoYtc5AkGA=;
        b=TO5SrlD+7nGZ0qyhj0VuQoT2X/+5Rglv28rXfD87H6PP24O/jF6zRymQY14fEqcUF6
         hlKr8ZHoOA0OrSg45ZFVTXasq+j8kKeR0rv0RmTVZY5AN4/HZEa2ZBdVmXxc2U/AQfXP
         +d7/goo/GC56uyDGCnfcZso+LjZVgPbN+LcZTGYQi5wI1v3AecJA4XMeARpnyIxJhxj6
         ALFzNeA8qbzwQQeIAtxv6o8Ch9QHRwQ4SwCalfhNoHz/qvjMVEjaUbW3KL82x3UxNwah
         rYw9sOZpKnpEm6jRHC3YtzQxXstFCVLm/3POicDBFyYlb+kGmZaNJaBSq3AotPdSWTGG
         Vakg==
X-Forwarded-Encrypted: i=1; AL+hErGRGeI2ZPFoB4sRR6y9yEAya18Nuc0o10N87NX+loQ6co35eNnYYde50aCZYXGnIDkyrYc0JoOi1UAOlAA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SICbKFr8gaDW6kF0gvdK0eC+s/buQmqZO9HZjakEIStEWNiVF
	IYcZhZPk2ORDGS3q64zfaW69XrS1p/qr/x0mRYFvf8YGQ45JiqcLzjEq
X-Gm-Gg: AZFdTZczv5IYW1nFpDWVwPLiuOnroNg8HkHF3QH+SIuzbblZTssb7NEGF9O4uIJClKR
	u+5I56kZ+1OXIx3y7r7dMBdBJGYzn4IHU1n5c7MTV1CmvIzoMIWuHDVuXYXuJ3VtkS5jCtrLDcZ
	qqYvHAcgy2smxzVfSg9N6u0XPlDgSbiLfglN9yhNxKJ84lmV5DtY50PGcvSo883Vi9j7MakAJV8
	l5MTrDuGU9rSTVXGqoXoFxhaqmBB5ivrBzKIXKxPB0pfgf/A3/Rqz2ITbqv/Mg6C67dDDEGpfTu
	YDzeJK9Puf9zbbpihvCiow06BE2WbrG0xznHs26v2LzkjXPEhTdFtaBtMqE9LND2C2qTOZs675q
	5RJ5PzhsbkcGkJd8Ir2xkXD/KWkrGw3gjpqpWwYaz/9kslMZ5ZbOnbm3MDZgS/6tPHtGSw2CD8u
	OqyRGFkgMXHsN+9v7wwQVao3jQj0Iv/V9ox3F2mi2ecyvAumnPacfFcEHhKWr434J47KSRH9ssZ
	CZBGej0wpUNoIuRKZz2apJyiHgNaUvVDednfcMncpQy1Zfxy+RmRPzJjBQ7C9O1QXLXvGMj75T+
	39IjmUiByhzkE6g30J911Hzo8GdqfqB+WDwyWZkrhM+L/KBXJhOh1xlGcEXjjaDp6jAnbGuZ8Iu
	qkVv+zhLcaYYHrpVZLkEx4VJDp8cckoOOMlIZOPAXr8EmAvDAJoublpeHeyXEymfy13bAe+1f0I
	OIGYfswkfOZDcIuQOX3r3o9CvfMjyWPl+WAS7E6DUEySXZkqh/lymnx51gnmDV
X-Received: by 2002:a05:600c:470a:b0:4bc:29f5:f2d3 with SMTP id 5b1f17b1804b1-4bc29f604b1mr51258445e9.11.1797006840124;
        Fri, 11 Dec 2026 08:34:00 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ab67bsm47186445e9.13.2026.12.11.08.33.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 08:33:59 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>,
	Willy Tarreau <w@1wt.eu>
Subject: [PATCH v4 6/6] USB: serial: ch341: use more read urbs
Date: Fri, 11 Dec 2026 17:33:51 +0100
Message-ID: <20261211163351.63686-7-ms1qaz@gmail.com>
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

The CH340 has 32-byte bulk endpoints so with two read urbs only 64
bytes can be in flight, which is less than 0.7 ms worth of data at
921600 baud. Characters are lost whenever the completion of a read urb
is delayed for longer than that.

This was first observed on a Raspberry Pi 4 where heavy network traffic
through a Docker bridge delayed the softirq that gives back completed
bulk-in urbs, on the CPU handling the xHCI interrupt, by up to 1.1 ms.
With six devices receiving at 921600 baud while Docker networks and
containers were created and removed in a loop for 150 seconds, the two
CH340 devices lost 392 and 398 lines of output in about 220 seconds of
recording, while a CH343 (cdc-acm) and three USB-Serial/JTAG devices on
the same hub lost nothing.

It can also be reproduced on x86 (Intel Sunrise Point xHCI) with the
same kind of load during 135 seconds of a 180 second recording. A CH340
receiving 24-byte lines then lost 335 to 436 lines per run at 921600
baud, and 681 to 703 lines at 1500000 baud. The largest gaps there
correspond to about 7 ms of data.

Using 512-byte buffers instead also avoids the loss but had to be
reverted as these devices do not send a zero-length packet when a
transfer is a multiple of the endpoint size, which could leave received
data stuck until more data arrived. See commit df7b16d1c00e ("Revert
"USB: serial: ch341: fix character loss at high transfer rates"").

Use 32 endpoint-sized read urbs instead, which gives 1 KiB of buffering
(about 11 ms at 921600 baud and 7 ms at 1500000 baud) without waiting
for short packets. This is what cdc-acm keeps queued for a device with
32-byte endpoints, 16 urbs of twice the endpoint size.

With bursts of 32 to 128 bytes followed by a pause, 512-byte buffers
held the data back for 200 to 800 ms, until a burst ended with a short
packet, while endpoint-sized urbs delivered every burst as quickly as
the stock driver.

With this, nothing was lost in the setups above, in two runs on the
Raspberry Pi and in five runs on x86 (two at 921600 baud and three at
1500000 baud), nor in three x86 runs with continuous traffic through the
bridge at 1500000 baud. With 16 urbs the x86 setup still lost 6 to 13
lines at 921600 baud and 237 to 279 lines at 1500000 baud. Note that at
1500000 baud the buffering is about the same as the largest gaps seen,
so there is little margin left at that rate.

On OHCI the host controller gives back completed urbs once per 1 ms
frame, so two 32-byte urbs limit the stock driver to 64 kB/s, less than
a continuous stream at 921600 baud. Reading such a stream from an ESP32
on an idle Allwinner A20 for 0.3 s at a time, the stock driver received
19.3 kB and this patch 27.0 kB, close to the 27.6 kB sent at that rate.

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Cc: Willy Tarreau <w@1wt.eu>
Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 drivers/usb/serial/ch341.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/serial/ch341.c b/drivers/usb/serial/ch341.c
index 569f4aede..c9ac114b8 100644
--- a/drivers/usb/serial/ch341.c
+++ b/drivers/usb/serial/ch341.c
@@ -868,6 +868,7 @@ static struct usb_serial_driver ch341_device = {
 	},
 	.id_table          = id_table,
 	.num_ports         = 1,
+	.num_read_urbs     = 32,
 	.open              = ch341_open,
 	.dtr_rts	   = ch341_dtr_rts,
 	.carrier_raised	   = ch341_carrier_raised,
-- 
2.54.0 (Apple Git-157)

