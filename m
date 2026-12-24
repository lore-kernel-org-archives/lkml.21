Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798153003;
	b=BzfWKRmJ1Y/i4lk0Tv2+resv8OPltRKB2i3jqW1gEX1lfo2Pm8wGgUvcEhPsV3SCmokp
	 MLIQm8HrI33vjWWcJk6FdP+OPlVpfCygRa7Hyg0npHEdiov8omQ9X3Rn4wFqalyDH103i
	 KSLLAF6U9RWFVuqZDoEpJ/0OVyIPRAhIJHxJGaS1lodELnc7vv8waYHT4Of6+SDCL8AtC
	 WOZbO/cypMTpPaWnaeW07jrrTonUzQLkKz0FvTB6cA7g7K+u6y797aE2hlss65zHG00zk
	 pzwKZu4sreTqpiofU9qF+18pu3zmk5jSYYm8JHIi2UB8xqQ8ec2ieNb9AC1zVy31QGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798153003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GRD4/BgZM3kFn/eLTIFUCOxdbzBjXYxUOmMJcCk/D0c=;
	b=E4SeenHGVN28AsNNpthYmpQOFko3+neeMAdLTju3hfLf2oGMALMRif8WsZ06BI7GSCda
	 Cv914W2k/X06yu0UVmrRE1mRbEo8ozp11CATQWSCGG0ikshL9AnS1KjDKdswA1rfUPDm+
	 CanprZFqL8fTa3ZbhrAQwdgOptvXwcaM9JEYbB+0E7qLFdAh/iwAsIlVwTy0vHld2L0j2
	 KXIqTF8n8ahqI11PjTYzbNHthD5SRk9wVaQapxpNiZfT2zr7ri0GWDAc0SbEemEvMZbMh
	 0QxlnBzndCsb8+UwPRzt01GtYpCXPKx/8NAmGuQDtCeQcbFMQyjoI+b+9byxeiyx1Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbzJtTuX;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B423B606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 22:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B423B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbzJtTuX
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so30329605e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:56:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798153001; x=1798757801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GRD4/BgZM3kFn/eLTIFUCOxdbzBjXYxUOmMJcCk/D0c=;
        b=QbzJtTuXlk0rqwCZTfujtatll/f59hMyA5euJuA+LfQ7RppB6DWGF6ARR9/WGuoObq
         PhEwKmkA0EVAlPu93GT3ovHwxKfSZ2O4uyaw0GuETdu5vdbIRWgi98HtOe80+iRQfNin
         MP7/AYpMTuR4DxV8JflTa3HnsaSyYJBQljlqmX1ZcG1sWn4e81UcCjksLvnv04v8PChA
         7k+azE2YaYHELR35dsqHyALPHZTxHq++dJrzRo4btVUy6X8qYwcJsWvQ3T63oWkXcLSh
         UZJvfpXcT3LAOtKdmPxi7qAYX627Qlpl41v+N70SwZpAwu7HXTN/evLj9rBjmdPCI/CZ
         na4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798153001; x=1798757801;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GRD4/BgZM3kFn/eLTIFUCOxdbzBjXYxUOmMJcCk/D0c=;
        b=w3i32E/lRKSamg6lrJ2s9MHMjbPmLiyCnCuqnbNqTYO620J7gdG2/+Pv1DIZA5PmCS
         cJdtuqI8PyM37y72oFZce/yfG9Mn1FEnIMmKL212OjDo/DsGrIC1kyOvBuBwddQPSfS3
         8U5F8yzIpjFrxx0GXzJouP9OyLFX/vTESVJzvSS3Etjj91m1sECJ7Y8PX5ef8VY6GWxi
         jWtZTVM1NEA/LJiEMdz92M3CImSZkCgmpIX4biINvJETXCELxB4fXtbxoHInOy48gMIF
         YNR2obNNBmOG5RhtYgrNaNV12xRtPeLVcPkaI9a7F8GQ3Y+kDgdL7n0j64BZm4SdxU8x
         gb+A==
X-Forwarded-Encrypted: i=1; AL+hErHcAbJKkqzMcJVCI1jOux8ijeJNsn+m7Mdsy9I8/nk/EmZvCGKMWzkYIAx4747KOqtWu3BtD7rl9mSQ6XA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfRkdW60th+hbuXjqRvAN2Gm4qrlXuXvhhh11vKI6VyIpfFaTE
	admjdQ2qE9GRFVJNO6Blc9EARVXYfB4b7flEpZzgNj2SntCoCcx0kaee
X-Gm-Gg: AZFdTZdk3+O9ZtMQT7ELLFBg3lhQKN/pK0m1zu4bUSDjo9tDLDSM0Hr8kwXPW9TrbKo
	UmREPtPU8RyBDCt0da1aa1We+1Y1bfptM006Gp69w5jcE0NB66cJNKjs4JE6x+0Fz0GRfLWqObP
	ocdLS9rf17SUUNjSsqkfos80bO/jf1DbredW/Zabou52fI0oijs+YY0a57QLFrNgE2nXNsVc+r+
	iGb4SWtcgiGiPbVTSOo42aPusZCmNkUcq/hbOpoY5kyGpYfuyI761eW82Skd0ZKujFXEdHQEOLM
	FnXPajd1y4yZs+izcVoZZRwe92qSWMszuO0fITGokZC4ljdt9WPqDheQjMP/Qi2nOCPiqMqOZE8
	Fk6Yz8GHDmSKIHqXg4RaqUoLw+Bl2KUREw4WvEweksw6q3SIskpqlPm46Tl1UHwkOQ/CrZBSUwU
	EkiJ2CUUUq4bcNb661x1D5iuVl1x6grXaIMSJuAm9MGLmcWvLPAIlKr7W9xiTqKhs8juRL+Og/w
	8nFdMlQ7Sface0ZT++YXWlQhlbtlqHjhrtw+htjAxFtTcvdSHkbWIuk7rL2yhJ8ZahTFSWzI/QW
	CFPtdF2N/y1vlJxFzIHLSnQaFdigyINBmv6xyK4HWh+2pGTyG/UikDg23Yb+RQ==
X-Received: by 2002:a05:600c:4e86:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bdcf8aa528mr184963835e9.17.1798153000732;
        Thu, 24 Dec 2026 14:56:40 -0800 (PST)
Received: from localhost.localdomain ([2a02:587:d809:df00:be24:11ff:feb8:d61])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm35355887f8f.58.2026.12.24.14.56.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 14:56:39 -0800 (PST)
From: Miltiadis Xynopoulos <miltos211@gmail.com>
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org,
	linux-kernel@vger.kernel.org,
	Miltiadis Xynopoulos <miltos211@gmail.com>
Subject: [PATCH] media: cx231xx: send the register address with long I2C reads
Date: Fri, 25 Dec 2026 00:56:34 +0200
Message-ID: <20261224225634.86754-1-miltos211@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The bridge can only read 4 bytes at a time over I2C, so
cx231xx_send_vendor_cmd() splits longer reads. Before the first piece it
masks wValue with 0xFFFB. That clears bit 2, which tells the bridge that
there is a one byte register address in wIndex. The address is never
sent, and the read continues wherever the previous one stopped, without
any error. I found this with the EEPROM of an unsupported stick. I don't
know of a supported device where it causes visible trouble.

With a two byte address bit 3 is set instead and stays set for all the
pieces, so the address should be sent again with each of them. I have no
device to test that.

Keep the address length for the first piece, and clear both bits for the
others.

Writes do not change. Only those on bus 2 are split, and they never carry
a register address.

Tested on 6.12.122 with an AVerMedia H830 (07ca:0830) and a minimal board
entry, because the H830 is not supported yet. 5 of 5 EEPROM reads of 5 to
16 bytes were wrong before and are right now. Only build tested on the
media tree.

I found and fixed this together with Claude while working on H830 support.

Fixes: 64fbf4445526 ("[media] cx231xx: Added support for Carraera, Shelby, RDx_253S and VIDEO_GRABBER")
Signed-off-by: Miltiadis Xynopoulos <miltos211@gmail.com>
---
The test script, it only reads the EEPROM:
https://github.com/miltos211/avermedia-h830-linux/blob/f626d8654ab4/tests/kernel-bugs/long-i2c-read.py

The minimal board entry:
https://github.com/miltos211/avermedia-h830-linux/blob/9dc702b7f972/tests/kernel-bugs/h830-entry.patch

They are part of my out-of-tree driver for the H830, with DVB-T and FM radio:
https://github.com/miltos211/avermedia-h830-linux

I would like to send H830 support later. Advice on that is welcome.

 drivers/media/usb/cx231xx/cx231xx-core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/usb/cx231xx/cx231xx-core.c b/drivers/media/usb/cx231xx/cx231xx-core.c
index d83122016..b0da233d9 100644
--- a/drivers/media/usb/cx231xx/cx231xx-core.c
+++ b/drivers/media/usb/cx231xx/cx231xx-core.c
@@ -351,8 +351,7 @@ int cx231xx_send_vendor_cmd(struct cx231xx *dev,
 
 		unsend_size = ven_req->wLength;
 
-		/* the first package */
-		ven_req->wValue = ven_req->wValue & 0xFFFB;
+		/* the first package, the only one that sends the sub address */
 		ven_req->wValue = (ven_req->wValue & 0xFFBD) | 0x2;
 		ret = __usb_control_msg(dev, pipe, ven_req->bRequest,
 			ven_req->direction | USB_TYPE_VENDOR | USB_RECIP_DEVICE,
@@ -361,6 +360,7 @@ int cx231xx_send_vendor_cmd(struct cx231xx *dev,
 		unsend_size = unsend_size - 4;
 
 		/* the middle package */
+		ven_req->wValue = ven_req->wValue & 0xFFF3;
 		ven_req->wValue = (ven_req->wValue & 0xFFBD) | 0x42;
 		while (unsend_size - 4 > 0) {
 			pdata = pdata + 4;

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.47.3

