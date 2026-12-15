Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336531;
	b=M41aWDVbfyWGCr/hkgx1WP/fX5a52aiaG8tFqvHQx41fWrsqJD3ZCmsvEiAwPrxYJiXx
	 cf82HylLJedV7gLjCx0b564g5vKhhmGwzXhcE/wQf9bLwmedeouyKwf4FBLKibZsZE/SY
	 Fcs9DH2HvME6p62V4gsedfPueSLj/pp8xaTo5jAowaJi8Y1CQtC0GtoFOS/sVaOoas+zr
	 mD49c0Co4Ka0lmWm3XipLWkf9DYEh58nhnFmXQtEtB3toVC6wNiR4Fo0D0LMQ1aJzb/ML
	 osa1QSnMLUYS9rEQ7gjarcIIOjiJ97LVpcq98PMYuqnEhk9NeTLORlEtDFzrRgncSvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=J6ded8Nq2GMWxbG4fHd7WiWYmh6oPW9Lh0Z6EHMv0Fg=;
	b=g4PedE2cJSyv6qfNWKqY8yAfwY7+teBnWMtBzjoW46qG4GV+kAZMg8R7W9wx8mEoWIRQ
	 bIdCtoZMEX4eMLm8UCW5aMd44195dxPPBJPQXiJYS41+qhLt/t0kRmLtoWVvsn4Izu944
	 MmoXgcZN+yG5v8Q9mt5c3elV/dNQTENU2txAs7KKkCopjgvHqFOBSfpJKwca/Nq6yCVSI
	 I8Qv4svEDrPQLB6pHWStcg4IpoeHFTS/054NWjlhrNHBwdwVXpdXZSTG8E4HeEW6AN9bS
	 mEzWj+X0MbKpyLlZ1c/DJuojqVhSCklOEgvw3KeXdk4jxXAHAavFV6E1jQSUuscEdgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YI2RiDa3;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D75606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80D75606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YI2RiDa3
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8a4f9e8dso535055e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797336530; x=1797941330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J6ded8Nq2GMWxbG4fHd7WiWYmh6oPW9Lh0Z6EHMv0Fg=;
        b=YI2RiDa3WnsISrLpsQGx/fpOt/VaE+id4zKtSI3fPfCihQ9noV7rUDAtB+QrKvDyiU
         fzKe5lCWThTNbUcmUoeZAovsDXdsAJIQXJJ/ExKAb1CDIW6iygD23Ln3H1vogv+sAYJF
         GGTXh44VXYQcJrYnlBybhUyuhoEOwlqy8JOqUgRAXhT1xHHeFo9ZlYh/wFi+rnQuVdER
         666VBymcSkiBazQruh68jjepdhz36MmkcrPlw9Ip71VWwIUMjNwNzEJ4eVaWu7mYhd+p
         WR9RakCGw/3cVJnOv4u8TEK3giH/vb8e9Jkn/5r4iLec2AsbVerOYsmimwXiRRuxQEwa
         sfFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336530; x=1797941330;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J6ded8Nq2GMWxbG4fHd7WiWYmh6oPW9Lh0Z6EHMv0Fg=;
        b=jWUTaFEShS1fLX0nRaeE2R5F1KqKHDNzT6RE4roTG/AC+5sDpbFJDoJsLgIeByBFbE
         mEt0RLgiuGGCsH3GqcCcRZsqPcb7EMepFYKl2iUjPGemgK1cG5Q0ZcXKc4rCS56SSgo7
         wgzh67GS8vHRA/t9oLJ4vGR2WAgTAcwLtaRnfx5bR+p02eKr0ntn6jy/qK2b6YXmA8+n
         eCDrEJQIV0QGnNpc9yVV6XCkhqoHYIoXcxd1zikXL5QZG6yUK4KsQnwaFpquinMoXw95
         7/S8ZPDydrsD1mfaZ6/ZmNaIfPeY2yc+PaTx8JlVam0UYZyUr5umxDoc1290/eQ3adj3
         59gQ==
X-Forwarded-Encrypted: i=1; AL+hErG1ZZ/vGC7wMll+y4r+eBJnbPuwgBVjZ8DZ0I/cUx6LAqLScf54vnDL+RTDVio1a7INx6aXAyhc9MVFa2s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVEdouJmNC8R73aYFiRXBaNx40KWybiQGJCFw9blh9yr3DomfC
	ar+T1on7X+zn2Y/IT9SMiavdLvKosz6GMKm9mKMeYUd7g2d5TGY83VRN
X-Gm-Gg: AZFdTZfWy3bp9X6usagffCgWS8hDNfFaSgHqEKCK5jYtEyMa3+i6s3VIvgrRYuqe6zT
	tFuADFWRGw8hQFo9vxCkfJTAd9fMEJP4sar7ixlk/ln03zGxUH2mllcBLcJ6/sUtTi6qmaAEKDC
	/rOz+uzde1ZOsDCMDn0htW0qoQqZa5cs9X3eESkSs/JLgxjECtlYb5teWYHWqOBTPU9imMptVls
	JCSIhsWYGad67d76e/lskgW/iYWE+oqxRITEt8lmT0yCR1sqwlp6Ypkgoq8uXLgapQGiU+aqY62
	w0nePaSxaxap5GjBJvFIdZNbtneN8ozX/QqaxNascQl8A2RNAxHFCKN1iyhJoxkRJMfaXMR8Q1H
	SUKSDbdTsR7eEO1ADRQQwxTgFKJuzgBz3REdO+3U+xbjbmzvGmMzu5fl2V70ccq412Gt9yZ5CHy
	6xU4AbLW17af9mMiizJ3wmaCxeZ96n+zvHNQj25VgXtnMU+VQJKGl3BnfmgtEp9XCEg93hmBd1E
	sy8fH9sftovPVK8ByzsXaVR5BhSkdl6wAm+8/+4nxAG52G9DhemdkoZWTaDTq59C3AWDm9CYzFY
	ScTuJMAXKIsDp1U3zRSk0TLnNPfO7RtOJ0B+rLFU8L3fw9vAx/EHiUSAC1/nt+0dGhcih4my/7u
	HIdc=
X-Received: by 2002:a05:600c:3f14:b0:4bc:3acc:123e with SMTP id 5b1f17b1804b1-4bc3acc12c4mr155671235e9.2.1797336529761;
        Tue, 15 Dec 2026 04:08:49 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:389a:990e:90c6:ae0e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm59243655e9.1.2026.12.15.04.08.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 04:08:49 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: Sean Young <sean@mess.org>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] media: lirc: drop the lirc_dev reference in lirc_unregister()
Date: Tue, 15 Dec 2026 15:08:45 +0300
Message-ID: <20261215120845.56327-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lirc_register() initializes dev->lirc_dev and takes a reference on
dev->dev, which is dropped by lirc_release_device(). However,
lirc_unregister() calls cdev_device_del() without dropping the
reference from device_initialize().

This prevents both lirc_release_device() and rc_dev_release() from
being called, leaking the rc_dev structure, raw event state, device
names and the raw event thread's task_struct.

Restore the put_device() after cdev_device_del(), which was removed by
commit 7e45d660e4d4. Open files keep the lirc device alive through the
cdev, and lirc_open() holds a separate reference on dev->dev, so the
device is not released prematurely.

I found the leak with kmemleak during repeated unbind/bind cycles of an
RTL2832U USB stick (dvb_usb_rtl28xxu), using tests scripted with the
help of Claude Code.

Tested on media-next with KASAN, kmemleak and kprobes. Before the
fix, five unbind/bind cycles resulted in five calls to
lirc_unregister() and rc_free_device(), but no calls to
lirc_release_device(), rc_dev_release() or ir_raw_event_free().
With the fix, all three release functions were called five times.

Also tested unbinding with /dev/lirc0 held open and ir-ctl blocked
in read(). The reader was woken with ENODEV, subsequent read() and
ioctl() calls on the stale fd returned ENODEV, and the release
occurred on close. No KASAN reports were observed.

Fixes: 7e45d660e4d4 ("media: lirc: allow lirc device to be opened more than once")
Cc: stable@vger.kernel.org
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/media/rc/lirc_dev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/rc/lirc_dev.c b/drivers/media/rc/lirc_dev.c
index f7b8f1f66d9b..34f0dfec2ae1 100644
--- a/drivers/media/rc/lirc_dev.c
+++ b/drivers/media/rc/lirc_dev.c
@@ -790,6 +790,7 @@ void lirc_unregister(struct rc_dev *dev)
 
 	cdev_device_del(&dev->lirc_cdev, &dev->lirc_dev);
 	ida_free(&lirc_ida, MINOR(dev->lirc_dev.devt));
+	put_device(&dev->lirc_dev);
 }
 
 int __init lirc_dev_init(void)
-- 
2.56.0

