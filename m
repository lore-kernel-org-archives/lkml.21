Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077632;
	b=3ocMj+4AWPpZGJ+RcsTctKouZMeJ6PvkdC1BWJGEOemXtEfAMEEpjo1o1yuagS+q2F4+
	 d+Za/ZEPBs58YgrXaX82YyGM5Bo6jRLPoyi5sOT9KeuLXg6Gicm9vRDk5D87OpUeCwuLB
	 J0JYuDSMf7nSkitol6Kh82XvOyBBIFL9jNE+LrSBZAnqkBdyNyiBw5Q5OQjztF5rxygi6
	 Pf6QsABYIuJMiB30+jr3PryEsnn4JEwaRW75jzGoifuVgFFyTK+sQ8COuztrhkA3UXruQ
	 DIbJQFFzqdLhNL4Qq2AY+WuG7apOX6qZvDwcPERJre2l1j/502Fe99m5pI+HRbtQxRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ntm5TDBxpW5OJX+NWfbmlz7vOs769k0j+areQHO6ODE=;
	b=3qtQrVKyBZ8cIN8CqNi+zDNc1imt8QEBerPO7oYEBHorLypFDlcfh+U7dPwQuDVa81z2
	 BFt/kIIn2ZaWshj1kUvfg/VK96DTiHxQi4ngLWwTzDWKXTFSJML5sVZEtSG9bUgaxwfbW
	 R/RG7dJ9jQVvDeWW3hSPXaP0O6V8dRyw9SeJObOw6PeWin42a82zL8SuToD4EfGpXxpdo
	 m2pe0bXwRXpybeYExhHrffDa84Q0EmSjcPUqV5cPLA5vLXGWx+RiekykL7xHIjlvRnMgB
	 b40ngQCsKB7aNFD2nO5OlLDFPPSaWD90/GaaQAPwGvfDjDXApWMTAlHFr26+jevyGvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQ59CedZ;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D5E5606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D5E5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQ59CedZ
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48dee593f18so10552599f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796077630; x=1796682430; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ntm5TDBxpW5OJX+NWfbmlz7vOs769k0j+areQHO6ODE=;
        b=ZQ59CedZyeNtFgHnG7o5nvvQ9QtsBQ30v3VnKpJRklZNuepr9EmZkmsj23EshQ+SJ7
         2YItlaAcoetxCn6gonXzObFpUNRFwpxIqsnVnWozwFrqqhdjHIg3OXyWEl8Z/hHWGoWo
         t4z8UWIZG8sBmSqWkaMoRzdwD5cU2ARijkkdzL3h67M39j5aX/L4spPV0ivsbf7u7YcF
         RQuWmnCxz/2IoTCir7A8+67JiJv3nBpp1j9UiDhaZDV+MpTHtKe2CNSoubPhUYJ3fvdM
         jlZLz7r3QkLpBjTLzN50NthVJpt4YFZPm2LDuqd1traYUnJpqZZMBh8l9xomyixp8pcT
         wvYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077630; x=1796682430;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ntm5TDBxpW5OJX+NWfbmlz7vOs769k0j+areQHO6ODE=;
        b=fbkqgkcemHu9AiXsi7mutXP/XstJxMkHkYMg+2bwBqjwyvWGNefILES3NMosxKFFLW
         jHpZMX2DhF0IJGh5h/ZZ+mbEvEri4A1R6TDsMD8B+eyNgK9mHQGbY3JpqwKE2YznMjv7
         wbFI3OP1O4VgpjiX4XQ9N2xh1aA7+5koClZ/ks7y4MDp3EevW4hVqOqoODRkdjTdxC+z
         3i80unizlJSI1WSAaPJnMKUFHPZNogeJMMOWPpnAJ3vwr0pQ7mE9j7SmNKNRNccKVUJe
         BpWmsbB2uU6FNMPjT7CEbQgO9+pZrSTpSnubdYPp1kCRCX7M2u8VhuNhY56TU8V1Cb59
         jPzw==
X-Forwarded-Encrypted: i=1; AL+hErHeD5imP87iNWEJql1E+QWpusYHsmBrqtVQRB8YtwP1OfJ1Fu+N8UsNjH4ONRclahH+YF4IfvJJOcK7ETs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Pz73BVvp1K8OGQtPn6ELT/Qb6wNoXeQStmqPVJeKfxOOS9J1F
	iFPgfCDhniUVDXyn0IaezFQsFYkhmzQ6NHBYMT0lq7XsOKLMA8eSolZV
X-Gm-Gg: AZFdTZfZrohsSN7V5+7N3m7D5gFRMV+Hxj+NlZasdotarcvXoRYzLm6XwBRcKYCn8bX
	GjMtk1R63iAUvO0reGaoG4+UsWOn+fFShk254/UZFO7M2ALL5jgEHi+MBgF2T0URygBqz78FUoG
	5YrxEeFvVQNxdFxBT0BgTAQJADDsvTz+1/8FBpGoivrl5v/B8JJROH2+kH9uCAt/3246VAfsauU
	LRpkgox/f3fR8LwcZ/emRGJCYj+ClkM6Nu4IA1AR0DH1PQyiONvpTWa9QWJ5/Htm/IMjGX6gCzH
	Iy3fFGkuWWufetYo94BZjb8q1xaVpU7qSIDzo984Qra1uxR5uybbihc7LR+ADMK4eyh6vXQ1VbO
	vlg393bXNTY0FpPWMCtQlhKfhpqRjdrs6n9SK/VvKxuE7X4rpqStazisAAOfj5arEYLfg2O9DYD
	CCSNe8b0LM9MxeSZDd6HQ+NFDggpSPRkx2RUcWoI7/h55ISJPgQgED7uI2SSEAGRw8HP0oXMutc
	bRG/xLC0g4sOzX+89vQ736JfNovTsCY7du8c7uOQPLraqYcBlfS5REQhxshddUiFk7x9lNL5wN6
	UhFJy+kymUxs/udFScM=
X-Received: by 2002:a05:6000:1847:b0:4ad:d65:ab13 with SMTP id ffacd0b85a97d-4ad0d65aed2mr66151066f8f.51.1796077630287;
        Mon, 30 Nov 2026 14:27:10 -0800 (PST)
Received: from x1 ([2a01:e0a:12fb:32a0:a63b:c9c2:dc71:80b7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4bef07f9e0dsm19541661f8f.53.2026.11.30.14.27.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:27:09 -0800 (PST)
From: Pierre MORVAN <ryarnyah@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Pierre MORVAN <ryarnyah@gmail.com>
Subject: [PATCH v3] media: gspca: sonixj: Add illuminator control to the webcam 06f8:3008
Date: Mon, 30 Nov 2026 23:26:47 +0100
Message-ID: <20261130222706.28783-1-ryarnyah@gmail.com>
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

