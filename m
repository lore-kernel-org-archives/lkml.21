Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798406907;
	b=vNl8bEJImzzDdz5blY3Mvio+6HmfftldUINpnLgMJqtdFMwBbKqshA1n287MpBDn2iLl
	 NH05U6bV4RVA4JBRXwgCjv7BrVkr6k2lSKRfzNgg8nvAFdYFTf1zCRR8OgG8haZU6AA04
	 s35hA7kGtgEtg+RPPq2OQ4w4gfd8VRKD+0uZWnB3EEzF4QgF2sRl0KpXSYhbcpgMJtFp1
	 GYcxbwCRksnW9Nr6LTMPTjfR5ABOtq+7HrgAOmTC+or+nH/cZ3keOKQai6Quvm+W3MT57
	 u0TVgdR6mVWN3j7n/+uzDRwsAwzHF3yZ8t2LzyU+Pbk0S/ARyP7YtGvilnx/NU4YJPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798406907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tia4EOa9yctKAVq+YfoaDAqGFYb807RlUMe+goDYy7Q=;
	b=EP3GaLmqCXYEl47/iWwPbe5k4H42cI3Mkd8UnbDlyy3TVBNb6lYnYtXGqlHM4faEgayS
	 zRe4+8BcmkjLYLnnGYVlk+xyMAOOscN581fiBIvjIGiyTj/ZlJeXcwkcrZFeL+SA/zTS/
	 5EE6N/OWlVhnmv/i4D74H1/4VY1WqN4pRwbeffMCizrngPNWFaUEUMijMwqm7AndJYFlD
	 cz//B3zntj6DTy8Bid1+wGzThgRNuT+1Ezys5VRGp8wvia+MXJkMKON3ky094tOpdseIg
	 gtly2QOUD4ZfGnA6ln6PLYYeLukLhIKB/k/NFSvxdylOccwQBnw62Jo2F1ikhDcJ+ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhjbtGyp;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53AD0606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 21:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53AD0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhjbtGyp
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso8848808eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 13:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798406906; x=1799011706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tia4EOa9yctKAVq+YfoaDAqGFYb807RlUMe+goDYy7Q=;
        b=GhjbtGypEZAUgpGIY0n/gHSEHbn52UVfk2EVv4nCpsnnA9GvbDc1V5PvdrUxJcXI0q
         WvIAfe81WUI5a0PyUizfD8IwxRupEyiAkhMqlD/qSwdbb4/9chLJ/OlvvbmntiU4IYD1
         SqRa13mS5uJmES9tpfOV7/0Zs2K3HL+VwtYT5zvD6f++Zd/W7iXSVltav1U037cJmtDn
         72HGagFNgJ6DyyrIS+xDQsFRKc+Tfyds22dW4Zpd84caoEYJ/POryQAtmocyODtG2Gjq
         n76nLSbkydbU3zsVdab97bQKiLZCM0U9Z6ZibkOO5BqbsgoSeHE2wyl+xrx/Dzif2kM9
         L6Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798406906; x=1799011706;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tia4EOa9yctKAVq+YfoaDAqGFYb807RlUMe+goDYy7Q=;
        b=QNmlSImqSq+5sBIjVdkgalaO14Midzwii2ISr+ouAoRtzQUm+Hi493zGF7GM8tXYKF
         DTFZan+/WvM1ZW5N0F5NJ8H7YpHxdx83IKm6bW/I9GKGQbIn/XQehOrhDjUey6+bo2vo
         0z7LZp4JcRFQifwcBDrmwIb3OdZsl1VloReNLgrd0VSNU6zRknzvAS44yox7u2JbrvRy
         32OGJpu5KaVfkitAC0Qj0GrPpbMbxw4Ehkk9Pk+MBBCGTP+5dNfB1T0ABIB+WyjmBoU7
         Xs/5zGg19ul1NJq5nYZSfmaLsWcTqEq6fyb66/tSYnKDJafiryTxBvdqJ3lrWfWE6DQG
         jS9Q==
X-Forwarded-Encrypted: i=1; AL+hErHeinGT9Ww2Jjc/G7rGDYVJ+LbyHGIjLgfZN75oL919uyXX/1TaeEZGuk2KN7K/M1MprYUUwE/vBH3SPNk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSml3K0e0X5t7M2FOuul/ug9qDQ5zj0LxwE/+W/iRZRSLWMhx+
	bLKc8NAJ1yviDYsecKJNFR6fe7y65rIV/rUJz5WVKRZYv9tfTMr/OPlnQ7vyFcfITrU=
X-Gm-Gg: AZFdTZdYoVOmooBmDtEijM3S7TV3+IpqP13FUFpje3qhCRE9f7C1ndCE7/uHrqTPQQd
	bTCNAuiZdD+GR9dsNENN2Xvf+MMwuE50MmEtv+koGq/3fKEHwNBMoyATgrXzUzYe+GZFW2xeQ8/
	WbUr9uxc5GmMvEYWMxHm4k99ofPDaOJ6gs7JLSKOTryBbNOqCKpKqazYwJM5DjPJy4ucmutQKT2
	yQwlrgYhgMjrAWo5olb3p0hn0dUPobPPZdjC7OgOhUiu3Fux6NyfiowH/iw6AxvJIaqsGtCEeyr
	iPkZSoCTUbdDCuAQZTDgm7jejKcgMY7dFvrEhPbmk548oxhC3+vma02/gpyMagrSkgXnGbW/CQK
	PV3r/iaaLZ4JiV4gVEAt0P9Zcmmi4uZ1QunmPx8QOGtaYT0S84k5y9HLdRTHTBVJSAcP4GPyhvd
	NYKIWAWnOfAnfJmkyBEM9u8GU95+KR6zt9bMtfTbyq4SM1oQUdYvALEi2yFYcnvr30LmVzuVlxg
	OVqk1Gr8TyA2qCqpWrq5v0hznYnjYf8ZTULnRichFZU8BUvXAYvCYTOtx5JtIE+2bvG7CVZ1KFq
	5odmV/8ho1OTkAiYMC4Qh7+DL0Qr5JtVl0d9CpT58+Uacmk+p6CqTA8jgbaJ4AuagilMyg4+F4p
	dex7mJ9MuXINcb87IYNIkHlRsMx5oBQ==
X-Received: by 2002:a05:7300:30c7:b0:387:2fe5:907b with SMTP id 5a478bee46e88-38b2783196amr26468434eec.21.1798406906234;
        Sun, 27 Dec 2026 13:28:26 -0800 (PST)
Received: from tofu.. ([2407:8700:0:53ab:228a:43c4:3cad:b7aa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm34097897eec.22.2026.12.27.13.28.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 13:28:25 -0800 (PST)
From: Alan Almeida <alan241093@gmail.com>
To: Oliver Neukum <oneukum@suse.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] USB: cdc-acm: send ZLP to Uno R3 clones with a fake 16U2
Date: Mon, 28 Dec 2026 02:58:08 +0530
Message-ID: <20261227212808.836130-1-alan241093@gmail.com>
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

Some Arduino Uno R3 clones have a USB chip that is marked ATmega16U2 but
is a different part with its own firmware. It uses the VID and PID of the
genuine board (2341:0043).

Its firmware passes data from the host on only after a short packet or
after 1024 bytes. A write whose length is a multiple of 64 bytes gets
stuck until a shorter one follows.

Set SEND_ZERO_PACKET for it, so that such writes end with a zero-length
packet. Match on bcdDevice, which is 1.00 on the clone and 0.01 in the
genuine firmware. The entry has to be above the generic ACM entries,
because the first match is used.

This does not help with another bug of the chip: it stops accepting data
when a single write is longer than 1024 bytes by a full packet or more.

Tested with v7.0 on such a clone (marked MEGA16U2 2248 PH M3E28Q): 64 byte
writes to the Uno bootloader get 32 of 32 replies in three runs, and none
without this change until a shorter write follows.

Link: https://github.com/iwtga/uno-r3-fake-16u2
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Alan Almeida <alan241093@gmail.com>
---
 drivers/usb/class/cdc-acm.c | 5 +++++
 1 file changed, 5 insertions(+)

--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -2093,6 +2093,11 @@
 	{ USB_DEVICE_INTERFACE_CLASS(0x17ef, 0x6161, USB_CLASS_COMM),
 	  .driver_info = VENDOR_CLASS_DATA_IFACE | ALWAYS_POLL_CTRL },
 
+	/* Arduino Uno R3 clones with a fake ATmega16U2 (genuine: bcdDevice 0.01) */
+	{ USB_DEVICE_VER(0x2341, 0x0043, 0x0100, 0x0100),
+	.driver_info = SEND_ZERO_PACKET,
+	},
+
 	/* control interfaces without any protocol set */
 	{ USB_INTERFACE_INFO(USB_CLASS_COMM, USB_CDC_SUBCLASS_ACM,
 		USB_CDC_PROTO_NONE) },
