Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958019;
	b=SmXdJ2Hixog4Y+FEMDqyr9rz6fjvByvc5cLjnbLS/QuUaMvQ/OZfpb/izA99bZeYwU6+
	 YEQmH2UhHK5iixE3Pd3YSFHReN2cytzi3u06Wg3FsTKDFJTX5YcS9EhJkRU6IT0sbjXUY
	 v/JFYM9L5Wq1nVq7rkntAoS5ww/+nDYmunn9PY8JEW4sptmxmRUWwgONaE5ASA/bL+aIM
	 etvZWQNXS5GT/5bK6i4NZZZGHp0kCFdgfjYcUD4Z6T8YivfCI2H4lkNR0wdY7UulEGw4K
	 KCRFjkUPb8cXTCp9lSbxmqWtdkrI+1gswqmEEDHoEhqVxf2Fpi/veytLm7teriwoSnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VStiZVx/9tjMt/Fk7CrZ1YyrvrjWyKFt4i7mbTCK/ZI=;
	b=DhmxUDBGN52aq4SaLnKQfHg8Z40Hva5sMiD2+yNtSQ/PkSR4RfJ/QqhWgJl2dyFzpQX+
	 tB1Zixyog2zUl6HpcpaZVfnU0PE7b4Yy1FwTdhKI20rptdRUHoXzHvztF+axyKIMBhuD7
	 Hg4JqB9XYHfZ9hXrYTrVCcg6wyzgQjwqJZySxintYou+c2g7yZWKpsKbu8cVn4Bs6d56c
	 Nr8XHG/5Ao2zxwQtx5BjKRtw4EhemMz91IWxuTSYjq1gnXNQqtrHUsG62R83n7jvlabCR
	 b+dCobgqhBXblSK9nI/4yziKZEb7xM6Vx/o4jVowi37FKYoy9FxRUec0rmEdmW36vMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMe+Lrzi;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A4B8606C28B
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A4B8606C28B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMe+Lrzi
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5572e41ef7so5851066b.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958018; x=1797562818; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VStiZVx/9tjMt/Fk7CrZ1YyrvrjWyKFt4i7mbTCK/ZI=;
        b=DMe+LrziwTcG/H3X47izyWrjIF/7M150OcAK2Hl/F4ScjlHFq0B4pogQw7wtH4F1IL
         a1sqOw+WwFijRaPGhHxwaTethb2+ynq22NVpipbhGtqKXOWy2Pm27KiiSCzQJO0kTeL3
         5ARCgxrG4lBqeGg3TPTU2R3cLsqhm11rICYO0/jpl7+dsYXHKR1h5ji2Q3HB1xAZeP3X
         VXdJruu5FNg4ytmvl+f6OU96+ZvkWXBPQwNN2UMY7e8baBpq/zR1U0ns8jW3l+NkhMF6
         fA8a0zEUrO/HHZV9aHicemM6atn57zz0fmrgnNtOugr7Q4sLDefSMzoiVewmaRnrIn5o
         jc5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958018; x=1797562818;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VStiZVx/9tjMt/Fk7CrZ1YyrvrjWyKFt4i7mbTCK/ZI=;
        b=CdRqLh4kDWluEYVNnX6R1Oi+5JGURLFNfyI4E7WZF2rhIEys9kPh8T//Q8OMKX3HvO
         cLkCsuIAZCjxf1yJv9OWam6zEU6TfM4/jDinGA3phtxnh6yl+D+WUzcXBdhZ/6AJKceK
         BMU0cfK23IWmG8irEiBZuK9FP13bLaPTKu4CO+/BiLCCXNaaX1TOyFWaUzZnuFkUWWIl
         AovGbQzxqXVPB5BvT0Qqc8BnbdBmT4QSodcuBNiygcJkCDiYtCQGzPXEn8vTkDsjwDa5
         SomK3FR/ktPFTEpj+LxCw2zgUpHQpTlBplOn3vfwCNcqFGR0KbWnTF6urjbeyreCISFF
         1fmQ==
X-Forwarded-Encrypted: i=1; AL+hErGtTnZ+qKw9bR+pic/jewy6+zehMEzYeZHPuqAXqqBLOXj6tfMvldySek7dvzftH1c55IjwwXMbWUFsFXY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5pzzu+07kni2m/HYtzkt8jGuIZEiMvM2CzBueMK6fI5qSEcPk
	yHhh5VYK6D9J3A8EoLxfVIJ95BGCeE3Mx8VQtRFxO9ZPCZ+vA21wOPMK
X-Gm-Gg: AZFdTZdSoIX2YVKuMKdvFqsHIMkLj4nRurunXSh1CnB6ww+QmFsgGHlKcJffzs6cOiW
	Lmtq+DQnd9S7zSH64N18PLT28EzhqajjxXHGsZkZWbDQ5rTxc7tcenhCGe8Sk4GspKL+q+NRscI
	KGuqXpPCWf5MmVBK/jUzHD7GbVFGvpRsAe0JRNuDRam3U1H56srbWVyGMxgqVvJjHBzEiwjXzx3
	SM9qtTM3WWxIi/kl+GznYyALLnKXK4rsPP36GmQYTl48NnDnqLLs4g5MKyUoZEBw79I7yhWOMkW
	iANiUp5jQzHAgoUHn7cEMSMZJ+jzSRQXbTpl2je5ud5YpGSWa5GMKkqaaqDRZNzxek4Rkb0klCm
	e4vw2cr8s4nHQDrD2Zv80hjnhwQDVTr34OBo4TSwQ89nDoriksK8NpU1ts/D/I99KWZ9vTsxuIo
	BjkkoQEslfZ1jqdVvGAxzobXrkCsbLdB8rF2KAwMrYzYC1yBFlDS7+6mrBThNKImG34Ym0CIorb
	TyfjBXBfY1P9sgPnKkkjsN/uOr3BDPl45atDSNbU+aer8UYuLjJ1a/jwt7lsb62fZ91nK+rGEdg
	Xm6mLqS8MLnqyJ11X19DZJCTK4z4/poDYoAfrNydaxSRbIrZcZqf94zD3HQiuPNL1l2b/x/0X+u
	i9OO2sXdTCTpk0jx5PeSk40xjZwf7
X-Received: by 2002:a17:907:7e66:b0:c51:356c:2657 with SMTP id a640c23a62f3a-c55d21e489bmr65093866b.3.1796958017758;
        Thu, 10 Dec 2026 19:00:17 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:17 -0800 (PST)
From: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: jikos@kernel.org
Cc: oleg@makarenk.ooo,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tomasz.pakula.oficjalny@gmail.com,
	yfzhang23@stu.pku.edu.cn,
	me@cherr.cc,
	info@w-valzelli.dev,
	alessandroturnaturi@libero.it,
	lemon.xah@gmail.com
Subject: [PATCH 44/44] HID: universal-pidff: Add Turtle Beach VelocityOne Race KD3
Date: Fri, 11 Dec 2026 03:59:17 +0100
Message-ID: <20261211025917.2662277-45-tomasz.pakula.oficjalny@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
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

Works like the bigger Turtle Beach brother.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/hid-ids.h             | 1 +
 drivers/hid/hid-universal-pidff.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index d6af14cc1160..7b23be14c11f 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -1544,6 +1544,7 @@
 
 #define USB_VENDOR_ID_TURTLE_BEACH	0x10f5
 #define USB_DEVICE_ID_TB_VELOCITYONE_RACE	0x7077
+#define USB_DEVICE_ID_TB_VELOCITYONE_RACE_KD3	0x7130
 
 #define USB_VENDOR_ID_TWINHAN		0x6253
 #define USB_DEVICE_ID_TWINHAN_IR_REMOTE	0x0100
diff --git a/drivers/hid/hid-universal-pidff.c b/drivers/hid/hid-universal-pidff.c
index 9f2582eaee5f..c6fa953c9b69 100644
--- a/drivers/hid/hid-universal-pidff.c
+++ b/drivers/hid/hid-universal-pidff.c
@@ -182,6 +182,7 @@ static const struct hid_device_id universal_pidff_devices[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASETEK, USB_DEVICE_ID_ASETEK_LA_PRIMA) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASETEK, USB_DEVICE_ID_ASETEK_TONY_KANAAN) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_TURTLE_BEACH, USB_DEVICE_ID_TB_VELOCITYONE_RACE)},
+	{ HID_USB_DEVICE(USB_VENDOR_ID_TURTLE_BEACH, USB_DEVICE_ID_TB_VELOCITYONE_RACE_KD3)},
 	{ HID_USB_DEVICE(USB_VENDOR_ID_STM_0, USB_DEVICE_ID_VNM_ELITE),
 	  .driver_data = HID_PIDFF_QUIRK_FIX_BLOCK_LOAD_ID | HID_PIDFF_QUIRK_MISSING_PBO },
 	{}
-- 
2.56.1

