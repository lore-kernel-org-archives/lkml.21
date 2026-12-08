Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749056;
	b=rRNOBuugEnSgrkRJwODHXoqtEr5Ub8aYn4vn0iY5FuqLx01Q3B45GBHV9Bj5K3euv/f1
	 cK+3O+SGqm8h+M/K2smTXcSk3YiyDqaVLV7CFEj8qA5AGYoZhX5DE88o1THYjJWlQpTmV
	 0e92SXjlyEf+Pe5843RujShQjB3XmF4UcxGC3HAueFJT2dy+lhITaiqSbeXb+n2LDEeTz
	 nZIWuAylhfTPsfiI/FDP0Sf1vPqCuwvp4oDCOmTnMPhg7t3HcbbnJYKfCEZr1JWSxYYrp
	 xRWEl3DDQ9MM5u288kPLyrPPmWfWacfI79pxM2Rw/1u/4rGQ5jIjMUKXsxgU5rgMD5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vBN8iuddt+4ZhqdDPgoY3OQ1uvfS4G9KU9qCaUPKLcM=;
	b=HVlEahJxido/JzDA7TrWaywpZeer492CZf4zUsMiodForozOYx4IZZiO2nYEZ0WBwNo0
	 DKgXiYa94LLq0fdqod/fRnaFkcPed/fcNUtfoNfdRBu6kMRJhg5a3i1d2MtMm9L/VgI3S
	 kbZXUbHviaafxI/aOLLQ8UNufYdzPHR/bD/5D4gQWT+ZIXZD3LjrTCcCbgXuCPpH+XGJf
	 bC5KsyECz4WjGKFeD++xvL3vUFGJne08H2c3DapYEaDfYF8Je4unN88UcHft5Jg6t06gQ
	 QR8/as4GO83wUagCs1p5qCpMxB1Y6Ap+qW4SsRNXUwPDDljJmBh/WsH4vwaLKCSgTWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tlREFqZj;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5344B606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5344B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tlREFqZj
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ccca948203aso2345342a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:57:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749055; x=1797353855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vBN8iuddt+4ZhqdDPgoY3OQ1uvfS4G9KU9qCaUPKLcM=;
        b=tlREFqZjTjDyLnI0/J9dyLK2+MHKrDs90Ln+ywiBcUO6hvdrFEvXRSlhNC7MmlXnfJ
         Q2DAF/pkywzYp5d3aMrtbicpLk47wF0k6t9ca4U9eZihQxpCYqFP6vIqonKO2CfH/iyS
         hOSwNmhnJXv87Xt7PeBgtpkWY8iRYyRJ8xuQTgY4463J4nP/Udzv7SOdFLWKZSBW+Q16
         oIIAIvZ94VQk8uEcap/ROxLp4KM3RIMaExAO5AX1p3ZUHfJtcX7rLybbK0x6B4vlDfxt
         A3Tns9VP3PK+Zd+UfEbTQSH0qDFzMB7kldPR1K7yJaAbBRi747RVhOInggEC7y4/VPBm
         8Hlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749055; x=1797353855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vBN8iuddt+4ZhqdDPgoY3OQ1uvfS4G9KU9qCaUPKLcM=;
        b=LyK0g02mYDn4J0OIcFiOpaESXw+LqcsFWvcUISfg9yc0OZGyEtJv25i3UEILpomzJc
         9QMltlfc2p6dgZJ4udEim8nHLX2PI/07NRul3TGZb8JDBeJKNaaBc2F3qcgs89+Xxeyb
         v4oWxK3AbmzZZSl1Y2aqBtH4fx/pO/RMsHsEoHhO8sCjYz2F0GtLKQUXo3ulQIt3FLkX
         qp6TaC9eUmcPtiXG4PJLU25vXKIboQLxyBa7tzV6hXiYkLDoYsDlYoKKkOITrcMlJamz
         ZGqxetH01aY27tvOkrYO9TjUMTQO8aDgtXxoXuWW88MgYiRMKxmd6mnPqMkMbl/zUE21
         4jGw==
X-Forwarded-Encrypted: i=1; AL+hErFqghc7To8TzEflrX7Cq9dKfxK7NNm/z6ycAbIZ7YLwiysveAfO7Bm5IxqaD58njH3uYXJktJ9NaDr3P+s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8I85yXM3o/83k1m6Io441RlKODfKsusJbIEuL1eL7nwHqfKj1b
	dAVSZSHpmJckfogbJ4QJcTDHLpjaWc1f7n5ezLOnnE289MRXRIMZgCljLzwsMg==
X-Gm-Gg: AZFdTZeJnojE6ulsTq2Ce504UpczcTu7A/PneX/anzi7V2KRhCxecq0l/FD/0kxXD4u
	SbORtSjewTrCWtvjhJN4B8abuv1dzaO+HaqxnXNU0qfg+fZ9nNqLY+hn5YSBfBtKbG0axPiGkTD
	5B9+qRNo4HbP0y2OLgV+LKSRomC5LMfTmAPopnjr017jE6+70XmoINgF0EyudWL7e4jc9IDYTLL
	jDLzbM/xKlygYz8gHRHTzcssw4gI7B9fbGvWsH8fnT7ql9RHYv3alCrClLJpkHF2hzWY9YRnMG+
	o1CuUOcOeVJSSukjkXiCBQiv0/Ieos0UUwLcEUY7PBTg4znl5eFMypVrH9GnVNa4gkQRAz/QXDw
	3VJV6dEfyHXB72fzmWCkfwDq3e5/qmrrhzdPSyogCV+eoOyqxH9TzgD4T3S1mIfHYNaYQ9gdWKR
	ZfBaLrT64Wzzo9t2rIYIQ6TUZYb8D1jLqHDX4UMOVWvS+OYz2gBjois59kZzIwCS1uvpo2clh6R
	e95FCv4fNrdOEgJmMyMmFaFurMY8Idv5RGDuqBluggdYDIWasJgzVw6PZ8L6kD8Xu4bk8xsAlNY
	edOhcWgIRJcXNFWN9qg=
X-Received: by 2002:a05:6a21:38f:b0:3e2:8b7b:ba77 with SMTP id adf61e73a8af0-41561939f88mr14790534637.21.1796749054581;
        Tue, 08 Dec 2026 08:57:34 -0800 (PST)
Received: from evangelion-g ([2a09:bac1:36e0:58c0::2a8:1d])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce16644060fsm1734772a12.30.2026.12.08.08.57.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:57:34 -0800 (PST)
From: Ayush Yaduvanshi <ayush37735@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Michal Pecio <michal.pecio@gmail.com>,
	Thomas Winischhofer <thomas@winischhofer.net>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+3bc656a9271e7c8a5c6b@syzkaller.appspotmail.com,
	Ayush Yaduvanshi <ayush37735@gmail.com>
Subject: [PATCH v3 1/2] USB: sisusbvga: stop initialization after first failed request
Date: Tue,  8 Dec 2026 22:25:49 +0530
Message-ID: <20261208165550.446651-2-ayush37735@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208165550.446651-1-ayush37735@gmail.com>
References: <20260907074308.109603-1-ayush37735@gmail.com>
 <20261208165550.446651-1-ayush37735@gmail.com>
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

Stop sisusb_do_init_gfxdevice() immediately after the first failed USB
bridge packet or PCI configuration access. Continuing initialization after
a failed request causes additional synchronous transfers and retries
against an unresponsive device.

Reported-by: syzbot+3bc656a9271e7c8a5c6b@syzkaller.appspotmail.com
Link: https://syzkaller.appspot.com/bug?extid=3bc656a9271e7c8a5c6b
Tested-by: syzbot+3bc656a9271e7c8a5c6b@syzkaller.appspotmail.com
Signed-off-by: Ayush Yaduvanshi <ayush37735@gmail.com>
---
 drivers/usb/misc/sisusbvga/sisusbvga.c | 104 ++++++++++++++++++-------
 1 file changed, 76 insertions(+), 28 deletions(-)

diff --git a/drivers/usb/misc/sisusbvga/sisusbvga.c b/drivers/usb/misc/sisusbvga/sisusbvga.c
index 3e75a7c24828..9e9443b52c27 100644
--- a/drivers/usb/misc/sisusbvga/sisusbvga.c
+++ b/drivers/usb/misc/sisusbvga/sisusbvga.c
@@ -2075,66 +2075,114 @@ static int sisusb_do_init_gfxdevice(struct sisusb_usb_data *sisusb)
 	packet.address = 0x00000324;
 	packet.data    = 0x00000004;
 	ret = sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
+	if (ret)
+		return ret;
 
 	packet.header  = 0x001f;
 	packet.address = 0x00000364;
 	packet.data    = 0x00000004;
-	ret |= sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
+	ret = sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
+	if (ret)
+		return ret;
 
 	packet.header  = 0x001f;
 	packet.address = 0x00000384;
 	packet.data    = 0x00000004;
-	ret |= sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
+	ret = sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
+	if (ret)
+		return ret;
 
 	packet.header  = 0x001f;
 	packet.address = 0x00000100;
 	packet.data    = 0x00000700;
-	ret |= sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
+	ret = sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
+	if (ret)
+		return ret;
 
 	packet.header  = 0x000f;
 	packet.address = 0x00000004;
-	ret |= sisusb_send_bridge_packet(sisusb, 6, &packet, 0);
+	ret = sisusb_send_bridge_packet(sisusb, 6, &packet, 0);
+	if (ret)
+		return ret;
+
 	packet.data |= 0x17;
-	ret |= sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
+	ret = sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
+	if (ret)
+		return ret;
 
 	/* Init BAR 0 (VRAM) */
-	ret |= sisusb_read_pci_config(sisusb, 0x10, &tmp32);
-	ret |= sisusb_write_pci_config(sisusb, 0x10, 0xfffffff0);
-	ret |= sisusb_read_pci_config(sisusb, 0x10, &tmp32);
+	ret = sisusb_read_pci_config(sisusb, 0x10, &tmp32);
+	if (ret)
+		return ret;
+
+	ret = sisusb_write_pci_config(sisusb, 0x10, 0xfffffff0);
+	if (ret)
+		return ret;
+
+	ret = sisusb_read_pci_config(sisusb, 0x10, &tmp32);
+	if (ret)
+		return ret;
+
 	tmp32 &= 0x0f;
 	tmp32 |= SISUSB_PCI_MEMBASE;
-	ret |= sisusb_write_pci_config(sisusb, 0x10, tmp32);
+	ret = sisusb_write_pci_config(sisusb, 0x10, tmp32);
+	if (ret)
+		return ret;
 
 	/* Init BAR 1 (MMIO) */
-	ret |= sisusb_read_pci_config(sisusb, 0x14, &tmp32);
-	ret |= sisusb_write_pci_config(sisusb, 0x14, 0xfffffff0);
-	ret |= sisusb_read_pci_config(sisusb, 0x14, &tmp32);
+	ret = sisusb_read_pci_config(sisusb, 0x14, &tmp32);
+	if (ret)
+		return ret;
+
+	ret = sisusb_write_pci_config(sisusb, 0x14, 0xfffffff0);
+	if (ret)
+		return ret;
+
+	ret = sisusb_read_pci_config(sisusb, 0x14, &tmp32);
+	if (ret)
+		return ret;
+
 	tmp32 &= 0x0f;
 	tmp32 |= SISUSB_PCI_MMIOBASE;
-	ret |= sisusb_write_pci_config(sisusb, 0x14, tmp32);
+	ret = sisusb_write_pci_config(sisusb, 0x14, tmp32);
+	if (ret)
+		return ret;
 
 	/* Init BAR 2 (i/o ports) */
-	ret |= sisusb_read_pci_config(sisusb, 0x18, &tmp32);
-	ret |= sisusb_write_pci_config(sisusb, 0x18, 0xfffffff0);
-	ret |= sisusb_read_pci_config(sisusb, 0x18, &tmp32);
+	ret = sisusb_read_pci_config(sisusb, 0x18, &tmp32);
+	if (ret)
+		return ret;
+
+	ret = sisusb_write_pci_config(sisusb, 0x18, 0xfffffff0);
+	if (ret)
+		return ret;
+
+	ret = sisusb_read_pci_config(sisusb, 0x18, &tmp32);
+	if (ret)
+		return ret;
+
 	tmp32 &= 0x0f;
 	tmp32 |= SISUSB_PCI_IOPORTBASE;
-	ret |= sisusb_write_pci_config(sisusb, 0x18, tmp32);
+	ret = sisusb_write_pci_config(sisusb, 0x18, tmp32);
+	if (ret)
+		return ret;
 
 	/* Enable memory and i/o access */
-	ret |= sisusb_read_pci_config(sisusb, 0x04, &tmp32);
+	ret = sisusb_read_pci_config(sisusb, 0x04, &tmp32);
+	if (ret)
+		return ret;
+
 	tmp32 |= 0x3;
-	ret |= sisusb_write_pci_config(sisusb, 0x04, tmp32);
-
-	if (ret == 0) {
-		/* Some further magic */
-		packet.header  = 0x001f;
-		packet.address = 0x00000050;
-		packet.data    = 0x000000ff;
-		ret |= sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
-	}
+	ret = sisusb_write_pci_config(sisusb, 0x04, tmp32);
+	if (ret)
+		return ret;
 
-	return ret;
+	/* Some further magic */
+	packet.header  = 0x001f;
+	packet.address = 0x00000050;
+	packet.data    = 0x000000ff;
+
+	return sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
 }
 
 /* Initialize the graphics device (return 0 on success)
-- 
2.53.0

