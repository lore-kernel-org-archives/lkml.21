Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958016;
	b=cWLxgPDLUmb5NHsEtAkKG6g2Hp9sTp/K3vxkhwbHOOD9IWdfdLEQWBryTYzkEDCGTOLs
	 nmSkcpaR3EzSztQIPCse/GQhkR6iikXT0mqMuR6x7Hh2Ll9djThzppD4YSyaNB7hRhAcj
	 Hg41HnZHpLvk3X/QbZydKn3gu1df/HHsVOCGO13TttIapYUROfBLmu5Ne2cCyV/KtELaY
	 v2AmdhE3VXvacRthF62o22vjQhL2P1AS9wGePbXVgxOCaf79CwTZflIHSyNHCDf+OgQ1U
	 2jfNLUGVZMhC0QVjg4bHSeD4yIX0RIVkoXVoB3BWFgUuGnMsNgxwDJxWvS4MkchJ33A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ncpitOdF1FJp256rV2S+5ekpjuBWjJwVwpIgTKeNLxs=;
	b=cqhDiUn6+kYyiZ9q5FOL19ocQsy0PXHMXVvKoF5FSSoJkFSJgMGMstNXxI6oVlTFNanY
	 NuoX3y84QQFVPzq8leq/FjwhSiD+rHu2q0QM29ArjN9iC2x8PK9ti/Eyct5NPqf4F+Xf3
	 j05YLqCYNutt0bdTJSmxwr0tTfsGZdO2LvbeIs5RZGWHeiTR2AqJV22U48qQiudEPxO5g
	 ZeslQIrcQnONR2hmRKY4WBwXIFiHjH2L93nscCAtIGVCgkCLMqLpGJPDK7eGiRfmbBZoR
	 XqOcNQLjuPEwoBGoGBctW4r8H0ppo6YQ0hJ3C58B3xUYjxiR6YB2D9bZYSiiJn5JRHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2CQ1TWU;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B1E260A262D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B1E260A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2CQ1TWU
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5572e41ef7so5850166b.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958014; x=1797562814; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ncpitOdF1FJp256rV2S+5ekpjuBWjJwVwpIgTKeNLxs=;
        b=d2CQ1TWUE8GeHk2s1UHoVPI7hJWSccqjmispkf+aJhaWhE3gkzHIUOMOqLOVRnOlMI
         Q169hYRmm77vgEWjwRxD5R3C3Uc60rx/zmVGSyhywZFR5Obnx53M5vQlrHmwEVhu5a3K
         NltVqfplhrF1pO2GRalHXX4n8Kjqx/1nkbcmSrvsTEXFMXnLAzwKIJowdASYSIxEUeel
         rpMzl1HdnclPbbnto4r3VzuQBa0wbBNll1y0EghOa/vgJfHwzoAW7JHwsLJkLeZcFnSs
         4dciHDTes1Xkl95OTUT6spLTlAjeKeUPdTwaBUcsQ1j77e65VMDmFzVOoRV+Y/VuM1xH
         STVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958014; x=1797562814;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ncpitOdF1FJp256rV2S+5ekpjuBWjJwVwpIgTKeNLxs=;
        b=wR/g2kZbS74womjdam/ZfvrZsInSLrtOYGXxaGl4ivS7VNmFSVyHVap0vfZspMQ3Ee
         KreQ1Hbj4zPoQ9LKSEJoMkYie/9Uqeun3zQ0tjKAOpjWv9x26FlB4TE6ZW1jsGz+xvCF
         S/61Fj8+doT8ulDhGT94A0r29SGz7khLao0rlEZoSvhBKtJ8ROs4gPQT+d2v2LlG0AUJ
         UPEOU89OdglhrML7vY50AZ2ijYmZITj9amQxkzlQq2T7ztWqnAdbSfduuFAj6x/F2gMx
         AdZlCxftObQiQtQkbjQq/dbr+3tGCqoPUg8uyA6iBrVz4lTMaEEWKHlF75fkwHxm6lFB
         4VeQ==
X-Forwarded-Encrypted: i=1; AL+hErFwveGW5M8V4X9GVkxW4xQxddaElTTl8y6myGL+f/J0aBAutdmDlviUixtiIOPgScJXOZXUpC64rzoegfk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGe+aUXK+srk39Mcdw/kwcL+uV67nBx97AIONlOpW1NMqKlVWLG
	97b1fArA9zlaFH0K7W2ntTf5XuTGa1rJZNX8C3PuDPrINW59YMCm5VZfLnvh5Q==
X-Gm-Gg: AZFdTZdmz2ylNX1Ll6bvX2CJsLA+a3OZJqL4gDCBoDj+Y+Gx9T05bBYGd/TPCkdskIE
	4Q8oMTfLstMO62O6Om9POtbSocnLhVMDUWh2hM1Wqy25Ba/YcUYHV048vVbEmge1FI+N0cNTZEt
	y3Tx6M3VWzTFM8K9XDhCRAqmWvEtqx2eIsqNa/IXfFlVekvoxiIy6gbaQ02JkVH38kTOpBZWrEg
	6MfFIMyvEi3LRlQsKWd699HQn5jSsMHqf7iPRcVZ+z7EW/WlXl8YU9lS5irPwzEx/+MpUcC6d8N
	79mjPmMA+xBgRe1V4JOjpszVXXa0NExugcGn+sxP0Ca6VohOAWcY3EwQrE5gRYWXWkKKH+US4Fe
	KLvQPmI4OXyUsJF0uAgQz3GeNj0gQHwmpBgWNdHXNntmFt61hkx5DWFNcm+S4FXWgttILIKuqe1
	xSQtS1HNnqLD5wUishQdop7udUdS6Oao8Cvg6T+vIzN0uQHIpUke5DuNPYkFZwC2GV2HjwjNDdi
	ZMjDdRcerjoJQ3hoV6s8bjCK4D3UC0xWE9MkBbR+U+g1UlnPOikC8MXeWfYYSG2MLR5yBXFJiFW
	xj5lA9qCvsFZI6/Qv/f2EMn2iv3Rs8a3SbxqjqdNECLhdSw5ISg8u7vOXt3YytMQvP5aLshwVt/
	/vOYsNnq92v3BCRsq4tBTcGa4wzg8
X-Received: by 2002:a17:907:edcc:b0:c55:791f:fe45 with SMTP id a640c23a62f3a-c55d21c13a9mr63979866b.2.1796958013915;
        Thu, 10 Dec 2026 19:00:13 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:13 -0800 (PST)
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
Subject: [PATCH 42/44] HID: universal-pidff: Add VNM Elite wheelbase
Date: Fri, 11 Dec 2026 03:59:15 +0100
Message-ID: <20261211025917.2662277-43-tomasz.pakula.oficjalny@gmail.com>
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

From: William Valzelli <info@w-valzelli.dev>

VNM Elite (0483:a3d5, STMicroelectronics VID) needs:
- FIX_BLOCK_LOAD_REPORT_ID
- MISSING_PBO

Signed-off-by: William Valzelli <info@w-valzelli.dev>
Reviewed-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/hid-ids.h             | 1 +
 drivers/hid/hid-universal-pidff.c | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 85902527f3cd..62f6003e8152 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -740,6 +740,7 @@
 #define USB_VENDOR_ID_STM_0             0x0483
 #define USB_DEVICE_ID_STM_HID_SENSOR    0x91d1
 #define USB_DEVICE_ID_STM_HID_SENSOR_1  0x9100
+#define USB_DEVICE_ID_VNM_ELITE		0xa3d5
 
 #define USB_VENDOR_ID_ION		0x15e4
 #define USB_DEVICE_ID_ICADE		0x0132
diff --git a/drivers/hid/hid-universal-pidff.c b/drivers/hid/hid-universal-pidff.c
index e77e72ca4d67..a829de6cac05 100644
--- a/drivers/hid/hid-universal-pidff.c
+++ b/drivers/hid/hid-universal-pidff.c
@@ -178,6 +178,8 @@ static const struct hid_device_id universal_pidff_devices[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASETEK, USB_DEVICE_ID_ASETEK_LA_PRIMA) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASETEK, USB_DEVICE_ID_ASETEK_TONY_KANAAN) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_TURTLE_BEACH, USB_DEVICE_ID_TB_VELOCITYONE_RACE)},
+	{ HID_USB_DEVICE(USB_VENDOR_ID_STM_0, USB_DEVICE_ID_VNM_ELITE),
+	  .driver_data = HID_PIDFF_QUIRK_FIX_BLOCK_LOAD_ID | HID_PIDFF_QUIRK_MISSING_PBO },
 	{}
 };
 MODULE_DEVICE_TABLE(hid, universal_pidff_devices);
-- 
2.56.1

