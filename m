Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112975;
	b=eG+ndlUw9ADLSAlC8gorDIsGEQh0GXqRLGGcMgsAfGq5xLOrzVemlXXDugCvAFr+sW2y
	 ckSJabuXO+Abe1fnFikwicYaLRH2z+Ujyu7eIdwk0vEpK4iZRCkpXDFdcZCpZJiXHx+Zg
	 /FNUBBkNo87unk+ynz9Fs3senjU1iWv2VgsEtJKdhbJrOIDZRKg2HSLiHOVdIGUjZ1Dv+
	 Etm9sKcgrOsynibDcgOKuwV2Yt2/WEjyFqhF40juoM+8XAiEvgVouxEoqhic309aG9oAs
	 DWQ6n0fd4pD6sa9E7kCns1RgSf3p8FW4KkvHfqGlUyNjeZGxgPz3X81URNusVM4byfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=my2ehhxRKDNaL/LFx4xo4dWSGn18Y1GdnYcpFtTJdCY=;
	b=xwJDRe7G4ra9+kcLB6Jyyc9s2kewvnthDkPOXRpYBdT3AK7AA0kWnAob7Ufx9d4ULKH/
	 8t6ThlOJBxjW0ADtHWSYVviYuBslAXdGoCky62Xr4JqdlJj1kzp8NMzq//LUwfYS3Ffzy
	 mGo6DmKGzi+ODs6AR/3ZN0Y5kENWpMQF3/tFGZg9HkICbpUXpGFV+C7YnUj3PtRIRRZqn
	 8Ux0CEscIPUpNHRRCRtfFRvNGq5A6Nn1S8NYmQfBe4h+YeLa11bRS+GTsbz2W8eTTWWCf
	 vicKF9ibUNG1HdG/jW7zpl66VwZV8PoMqzVOVf/Qejz/lFB89PY3wyHBw9pn7WIM7CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ApJ/BnI6";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE77606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BE77606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ApJ/BnI6
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1575098f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112972; x=1797717772; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=my2ehhxRKDNaL/LFx4xo4dWSGn18Y1GdnYcpFtTJdCY=;
        b=ApJ/BnI6mrt7Il0ukdACfhvaFEvxVmZ2/GnQnTSSKSIiIEceQD/686lIDhF9vsea0G
         UeXjofKC01tVv79L5miZn4rctXarsXqM6s+qoC28l1IRM3+1ehBY1H8W4rFHhX8llCh2
         Eb6SnEgMtfQ8EDAbn3ZzuVfonNHKMZjN7aBUzYdLR1bHDW/tFx5EPisxweiib5XrvRQo
         FHQGjidoZQmJyBUqGL3gWTcxM5ePHw81ZgzeYjnG+yToc9boug4Up05ihQcfLhmEO37H
         NtCS5QekLM3xN3RU7KHS6rjRWYt4qGErXhENeqnjsQNZlPJlxbnwUg7X50FF+Hk4PE2z
         Fs9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112972; x=1797717772;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=my2ehhxRKDNaL/LFx4xo4dWSGn18Y1GdnYcpFtTJdCY=;
        b=vPkcL9O2TLTI71gSOPB552cLSN6Y9SxossGprtJXr/uQf6FqRwLbewOP/dJjCjwT5p
         +rJnvFzpJixk2GzTXTjzfywOhTLKe1kGMwND7Hz5FcMOpeOLrvbD1k+IXsgisgzB+Rv0
         oXU7nNCM0Oj+0OnrUYX7QvMpQNxjFAsb/aR//ec4y/M3PaXRhpqdHoTOD0g3L5rmmSpJ
         tPlqRJZTuOxOxfIkj5F+rfWW3a6Dwnq8LX7iH58F/KbJNrXK/MipGxy+0GIObBhZRwTh
         GPZLAvuI7HB/eFejHsJokc5TAMHSrn8euSsgCwNCQpdp3OJ5yPZ4fTYibB1iZwBLR7kF
         8R/g==
X-Forwarded-Encrypted: i=1; AL+hErF85iinon6i3c9EVNeR3UoBZGsK3uEjxcpx8IiZ+CZha8Kuf/0ur4hB/rQARCP3M+Qhw7En2HxpIfI2r4E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvpl/pF4qwnoHjmrEKHMLRgVe/5vX2Z7i9uvoOy1wZQJ7R+4xG
	MO5ltB2ob0HkT5u2zmtpL1SVjhjU+UCgM6UaJlYsS3Jh9TPQqWi0Tv70
X-Gm-Gg: AZFdTZd5RrYfuMA7Uax4egCkNpKx4nlaVGvlHfDKs0hCmDkgiBlsIWRPJULwCR4+mWa
	orQUkbLaXrpN8YgQOpoYqL6NZqiljD0z1KECLRUw/QzylreXJpZBZbIyOwhsAZpkyMy7il6vol+
	ELyZU0/Tm1CKsoeOW1gjUgjtlsBmHNy43h7Li/eOG9x6LnfokgyOgASuDLOCuspT4785u1d6g+U
	ZYtgeS3Kl9kgtVGUVVQFvc2ppQm2XhiKZujxjqik12uR3jWZo6uqNrwuIAiu3I2X3CztM1Iw02I
	etvA96u4NHgOfqIPNjh0GnOZ73qZeVO0Ueb7l7x8AUq8Fya5ySXd4kr9Ltla/L4LauBkQ0WlPTr
	L6e0bc6fHPQAQrpt3u35/863JtfAd9DZb14yQnCt8OL/tW0hgPOGSaXixhqx+V5SMFW0+aois/X
	x5bU89tbJKKYVGy1cmhDPutgQvFFQlqjnCNi1/Xj+Ojf2l2vQ4J6VwTCqg8yjKao2zman+jTrwD
	spXzdiaHrNq2+C5wVrAKy9WxBejjZq+3keXx2C/x0fY2it3fimR8K0G2dwNhuOKdhjwswaSiv+e
	z/F4DPIWWq2XsjEFnkXKouY0r9zybccYZkDceW1s74B5XJRSjw==
X-Received: by 2002:a05:6000:2002:b0:4d1:90cd:c422 with SMTP id ffacd0b85a97d-4e557100a8bmr3120108f8f.3.1797112972592;
        Sat, 12 Dec 2026 14:02:52 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:52 -0800 (PST)
From: Michael Zaidman <michael.zaidman@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Raman Varabets <kernel-linux-20260610-80b7ab08@raman.v1.sg>,
	Germain Hebert <germain.hebert@ca.abb.com>,
	Christina Quast <contact@christina-quast.de>,
	Rio Liu <rio@r26.me>,
	Bruno Giacomazzi <brunoceg1@gmail.com>,
	linux-input@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Zaidman <michael.zaidman@gmail.com>,
	Chris Keeser <chriskeeser@meta.com>
Subject: [PATCH v5 10/16] HID: ft260: i2c: fix large write transaction failure
Date: Sun, 13 Dec 2026 00:02:16 +0200
Message-ID: <20261212220222.26874-11-michael.zaidman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212220222.26874-1-michael.zaidman@gmail.com>
References: <20261212220222.26874-1-michael.zaidman@gmail.com>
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

Fixes a regression from commit 5afac727defa ("HID: ft260: missed NACK
from busy device"), which waited for bus-idle after every HID write
report except when the report flag was exactly FT260_FLAG_START.

Multi-report I2C writes keep the bus busy between chunks for atomicity.
Treating those middle reports like a final STOP caused ft260_xfer_status()
to spin on -EAGAIN after the second HID report and fail large writes.
Write-then-read combined transfers still worked.

Pass the bus-busy check policy from the caller: ft260_i2c_write() and
ft260_smbus_write() wait for idle only when the report they send carries
STOP; intermediate chunks and the command phase of a combined transfer
do not.

The SMBus side matters for register reads. The command phase is written
with FT260_FLAG_START and no STOP, because a repeated START read follows
and the controller deliberately keeps the bus busy to keep the
transaction atomic. Checking the busy bit there makes
ft260_xfer_status() return -EAGAIN on every retry and the command write
fail with -EIO, which breaks probing of clients that read registers:

  ads1x19 6-0040: Failed to read config register: -5
  leds-pca963x: probe of 6-0008 failed with error -5

Fixes: 5afac727defa ("HID: ft260: missed NACK from busy device")
Reported-by: Chris Keeser <chriskeeser@meta.com>
Closes: https://github.com/MichaelZaidman/hid-ft260/issues/35
Tested-by: Chris Keeser <chriskeeser@meta.com>
Reported-by: Bruno Giacomazzi <brunoceg1@gmail.com>
Closes: https://github.com/MichaelZaidman/hid-ft260/issues/42
Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>
---
 drivers/hid/hid-ft260.c | 35 ++++++++++++++++-------------------
 1 file changed, 16 insertions(+), 19 deletions(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index 4c6b37452860..6a16221c0b4a 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -555,9 +555,14 @@ static int ft260_xfer_status(struct ft260_device *dev, u8 bus_busy)
 	}
 
 	dev->clock = le16_to_cpu(report.clock);
-	ft260_dbg("bus_status %#02x, clock %u\n", report.bus_status,
-		  dev->clock);
+	ft260_dbg("bus_status %#02x, clock %u, bus_busy %#02x\n",
+		  report.bus_status, dev->clock, bus_busy);
 
+	/*
+	 * Do not check the busy bit for combined transactions
+	 * since the controller keeps the bus busy between writing
+	 * and reading IOs to ensure an atomic operation.
+	 */
 	if (report.bus_status & (FT260_I2C_STATUS_CTRL_BUSY | bus_busy))
 		return -EAGAIN;
 
@@ -591,13 +596,10 @@ static int ft260_hid_output_report(struct hid_device *hdev, u8 *data,
 }
 
 static int ft260_hid_output_report_check_status(struct ft260_device *dev,
-						u8 *data, int len)
+						u8 *data, int len, u8 bus_busy)
 {
-	u8 bus_busy;
 	int ret, usec, try = 100;
 	struct hid_device *hdev = dev->hdev;
-	struct ft260_i2c_write_request_report *rep =
-		(struct ft260_i2c_write_request_report *)data;
 
 	ret = ft260_hid_output_report(hdev, data, len);
 	if (ret < 0) {
@@ -614,16 +616,6 @@ static int ft260_hid_output_report_check_status(struct ft260_device *dev,
 		ft260_dbg("wait %d usec, len %d\n", usec, len);
 	}
 
-	/*
-	 * Do not check the busy bit for combined transactions
-	 * since the controller keeps the bus busy between writing
-	 * and reading IOs to ensure an atomic operation.
-	 */
-	if (rep->flag == FT260_FLAG_START)
-		bus_busy = 0;
-	else
-		bus_busy = FT260_I2C_STATUS_BUS_BUSY;
-
 	do {
 		ret = ft260_xfer_status(dev, bus_busy);
 		if (ret != -EAGAIN)
@@ -640,6 +632,7 @@ static int ft260_hid_output_report_check_status(struct ft260_device *dev,
 static int ft260_i2c_write(struct ft260_device *dev, u8 addr, u8 *data,
 			   int len, u8 flag)
 {
+	u8 bus_busy = 0;
 	int ret, wr_len, idx = 0;
 	struct ft260_i2c_write_request_report *rep =
 		(struct ft260_i2c_write_request_report *)dev->i2c_wr_buf;
@@ -652,8 +645,10 @@ static int ft260_i2c_write(struct ft260_device *dev, u8 addr, u8 *data,
 	do {
 		if (len <= FT260_WR_I2C_DATA_MAX) {
 			wr_len = len;
-			if (flag == FT260_FLAG_START_STOP)
+			if (flag == FT260_FLAG_START_STOP) {
 				rep->flag |= FT260_FLAG_STOP;
+				bus_busy = FT260_I2C_STATUS_BUS_BUSY;
+			}
 		} else {
 			wr_len = FT260_WR_I2C_DATA_MAX;
 		}
@@ -669,7 +664,7 @@ static int ft260_i2c_write(struct ft260_device *dev, u8 addr, u8 *data,
 			  rep->flag, data[0]);
 
 		ret = ft260_hid_output_report_check_status(dev, (u8 *)rep,
-							   wr_len + 4);
+							   wr_len + 4, bus_busy);
 		if (ret < 0) {
 			ft260_dbg("failed with %d\n", ret);
 			return ret;
@@ -710,7 +705,9 @@ static int ft260_smbus_write(struct ft260_device *dev, u8 addr, u8 cmd,
 	ft260_dbg("rep %#02x addr %#02x cmd %#02x datlen %d replen %d\n",
 		  rep->report, addr, cmd, rep->length, len);
 
-	ret = ft260_hid_output_report_check_status(dev, (u8 *)rep, len);
+	ret = ft260_hid_output_report_check_status(dev, (u8 *)rep, len,
+						   (flag & FT260_FLAG_STOP) ?
+						   FT260_I2C_STATUS_BUS_BUSY : 0);
 	if (ret < 0)
 		ft260_dbg("failed with %d\n", ret);
 
-- 
2.43.0

