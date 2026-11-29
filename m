Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982054;
	b=dcxuELZAiiiBWN66PdWOwyMztt7hslR/NWEAXT+VYeGal0ys8hd5FWwOn6AJQocsXZrQ
	 df12xKwPilKV2iDfPFUxeL4prfEaOwKOsVrfVGICsuDWY0Y4uHgysJ56BgNkdqOeZGImZ
	 b6Z/QB2g3IQw6ntQfidF3XtfksqbbJ9TcDeWYPv0OpUYrEvUe7gIbQ8Vg4I0u9MUpJT5C
	 A5kBZkq/k1vfZYNd2V3K19PohzLGR22mBi6I01qIFGDBQsqHKtYSEJ1qS4wk5ujxZNL4e
	 vNLVTJ7NEMr5cQKGHZ4In6SWVFB0MffogxOv8aIgl0ifJdNbNIp/F2YC8CT0Tj76cXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ntm5TDBxpW5OJX+NWfbmlz7vOs769k0j+areQHO6ODE=;
	b=PaCA6dMfHWHzAN9x4gwKEUYNEU55a0yWrS/vUtV8fffDB+whLZDH6wueJP6dspgp59Tm
	 4IYbEvKxHDKos0I3Bir1Z4imwX5GzNaANTZpEGuVA0u9hxUDfNwZEtYuATTbzZrQXUt19
	 tiLnPhM/V7kmpzhUVVScEtvYnzofmwrb6jB6PLmMdFZjl+R5M4NF1MXuVIe5nJFAYku1n
	 auVpnjHDfa8ZOxStc/iPmZJDwL4yXgtGLxKt5j4bW4oHX4XNasl4vn1c7uP0Qu1LqoaQy
	 3JDmN829+zfEc4uAId0GYU57TYABUh4hN4AealJ/Mgt/DxLEjfmMjNX64/1OZeB9VwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lUlQubUW;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEAD5606A329
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEAD5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lUlQubUW
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so5759316f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795982052; x=1796586852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ntm5TDBxpW5OJX+NWfbmlz7vOs769k0j+areQHO6ODE=;
        b=lUlQubUWjXmxVavVOeeUhC65VEQyCDNb0sGgmOaXjrVY6M2ZeKxth28sRTzIU5fPbm
         FYEW0x0mitMLRNjxW9PG3lkNVnHycBXVT1sSMqm5lHocaYCapA6Hi8bhSQRGNA7i0Xrh
         I+dURsScQIpAtlIrcs2opmZABRuFVIsOfdkiEke88DTV4tjdRNzp5S65KisIjHC2H9rI
         lR8DyJd8CjGyBALJSCH4bG75K6Lv1Xw7i06dCYtcQHczE/GrUZ1KE3SN34kB0r/Y7hvx
         ZXphIH2qciBc1RVYImCLwVntdUoTnbRKLriF5pcG8/RH7PEyTlnavf2PNOgigrPo2nng
         e2+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982052; x=1796586852;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ntm5TDBxpW5OJX+NWfbmlz7vOs769k0j+areQHO6ODE=;
        b=N9GWjnokCnH80BnKO6NobAlErKk2wGMG4fEdRqZiwHuxLgaCY+CS32Y9Iz0NUBnXDl
         3NFS3NoiYGsfpqoQJ46YnQzLlTv+DReWyCQOpnd8EYrWG0BGby9IH2jl02+rFxbPPUTC
         y5FhpW83gK18ousc7LlTIHSmg2F6GCfj+uDJ6O6HTyFVWHMMrN4Mm907zrdsgmYAjXpp
         Pqk7ReLFWtioEtlXFIlc8fJSSkcHPXikZQMNzpsN7mXPKupw7hMsZWRUP7j1rxNWJbIx
         zxTp00cjFA+kfOdzy0FuLHb/ooG3upT850mVqyz9v/x78/grUz4E74i90TMuilVHZs7i
         083Q==
X-Forwarded-Encrypted: i=1; AL+hErGHuBxMt1mj2/C3RKHiqZhcpKu00IFGyhnDkNJcrMsJVho94lZOFOLtH/lSsUMba74hhO7wLAmxkEOQ9lc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FYnuKpg/tph6igJ4P0WeC+0qL+V/AxmE0W6C1lTP78cCOGNXC
	RdIXHacfMDLyQ2Dqttl+8JBG3mkKW5V7BlKO71nNdPoMLDwWYz11+2OR
X-Gm-Gg: AZFdTZdFtgLgeS7Zsp8JX1ikBZzzVEkFFtR8VWwGuBNq/OlumirhCCnb5hq52FFwjJR
	N1uAlCchzgxb2b3iUfrUfUSv78pFxLKzspfByzt7bV/LtREJTdJwjI1U9TAbOCaypv9opji0SOn
	DJxvfI6j5RD80s0a0pFw4eWgQtvb3dcYMoZ2c8p6qmQtPZA/Jv/c6v5C140fQdUs56nXr77BHR/
	pEeM6qhzmnyoUmASD/3WeNMrK8asUIEU4sNc3LMwKbHW1UZFNPgwmFYFtfuyhDISYSswRLjIbxJ
	BBD4yTrc0ySkMVRqxL7ihdOWqIWGo36ouodLgcxYIg/8V14Jb9XJKEsC1YDYqm0h6dFZDQMVBvc
	zBkf9iY1gt3jfQ9DbUHPFCbYTPtFmPhxilKVblxSOEUGEE/BpaPKml1njeRTxeHfn6wCDIv/Bx/
	3C7VkwDLES+Yg40+fv/IoDNJpz6CYuyjDuNs/ZfL5JKAffigrK6cJ4LjVtAlJEvD+0NvjgN6zkQ
	qgNm9Rt9QJAXJwbVMkiCCslb+8wn3F3UIzXDjPI3DeunvpnvI3VYWHhJD4P3WjvISeWIsaKCGhq
	W0k+NcjZuf2WdbOi2Q==
X-Received: by 2002:a05:6000:27c1:b0:4a5:26ff:13d0 with SMTP id ffacd0b85a97d-4abb0f3b5bdmr39565999f8f.14.1795982051785;
        Sun, 29 Nov 2026 11:54:11 -0800 (PST)
Received: from x1 ([2a01:e0a:12fb:32a0:b607:e72c:7e12:89d8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2050f1sm58778026f8f.38.2026.11.29.11.54.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:54:11 -0800 (PST)
From: Pierre MORVAN <ryarnyah@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Pierre MORVAN <ryarnyah@gmail.com>
Subject: [PATCH v2] gspca: sonixj: Add illuminator control to the webcam 06f8:3008
Date: Sun, 29 Nov 2026 20:53:15 +0100
Message-ID: <20261129195340.15142-1-ryarnyah@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Add hercules deluxe optical glass illuminator support.

Signed-off-by: Pierre MORVAN <ryarnyah@gmail.com>
---
 drivers/media/usb/gspca/sonixj.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/usb/gspca/sonixj.c b/drivers/media/usb/gspca/sonixj.c
index 2e1bd2df8304..83dd99114ab8 100644
--- a/drivers/media/usb/gspca/sonixj.c
+++ b/drivers/media/usb/gspca/sonixj.c
@@ -2057,6 +2057,7 @@ static void setillum(struct gspca_dev *gspca_dev)
 		reg_w1(gspca_dev, 0x02,				/* gpio */
 			sd->illum->val ? 0x64 : 0x60);
 		break;
+	case SENSOR_OV7660:
 	case SENSOR_MT9V111:
 		reg_w1(gspca_dev, 0x02,
 			sd->illum->val ? 0x77 : 0x74);
@@ -2903,7 +2904,7 @@ static const struct usb_device_id device_table[] = {
 	{USB_DEVICE(0x0471, 0x0328), BS(SN9C105, MI0360)},
 	{USB_DEVICE(0x0471, 0x0330), BS(SN9C105, MI0360)},
 	{USB_DEVICE(0x06f8, 0x3004), BS(SN9C105, OV7660)},
-	{USB_DEVICE(0x06f8, 0x3008), BS(SN9C105, OV7660)},
+	{USB_DEVICE(0x06f8, 0x3008), BSF(SN9C105, OV7660, F_ILLUM)},
 /*	{USB_DEVICE(0x0c45, 0x603a), BS(SN9C102P, OV7648)}, */
 	{USB_DEVICE(0x0c45, 0x6040), BS(SN9C102P, HV7131R)},
 /*	{USB_DEVICE(0x0c45, 0x607a), BS(SN9C102P, OV7648)}, */
-- 
2.53.0

