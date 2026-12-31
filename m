Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798756122;
	b=qDHnKWsk2B8i65L2Usg9Kzb2eaGRwePcnG9EJ6aIy6N+WMWqM46ACkOav2Y3Luqev38F
	 4crGoXWtgngpMgFIcuf8wCmhH/tDYM6qHAya5ucHgd+/MS3oxBhZDoFGGjOfXy4Tcc5tt
	 rOQ0HX78cqPB4uXiF1mdRK3iGfGZj6+h2Um3xvmbDgiCk0GmBksHsy13m+ulheF/wm41i
	 f31h0isv3gjS7D4kzXAayaIZHTTPtg2FYGZeXqRRYTu4oy4pFZxEO1CtySQ1NLSDiBWJb
	 ROoTgZ90+fNo/8kmdt7zOgQW4X1aGYyCM9h6ZMyjwHJqlyYsYBfxJoYo4NEV1HA8vpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798756122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rmAJhXS2PJV8lLAXa9d38h+AQq2Ff2/fOEDelcG6jYE=;
	b=fjOUP53NkPrBWqNXe47e2sQu82uGf7U0UPIrJY8Iun3BTwJUPdfEmkadBlcttts2U16I
	 FajOjeUhwDqkr6Z6vPxdTGCLEvFN0NTWmI8MgD6z2Cs8BHersEXzPwAEkHQ07Rd2WxFAI
	 BWKhGuvlJI1XOnbTq7EBlYvy8zgKyDO4raXo9lb3rsazOnltCTdVbhMotS9gt6T/w+PsQ
	 ASGe+URIZSwoAUxtuzI5uCJ8ytu8iUPX6uvssoiKBs0gKryrsKTyWZckLCczyIf/x0KXc
	 sCyjB78bFHxzvCSvB2MNjGpZvURfDTSI/9Wjl3iOqlLMbP1/T+KgVD4PX6v3Dt4McmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OFH7bF4f;
	arc=none smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74072606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 22:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74072606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OFH7bF4f
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-680956596cbso5544408d50.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 14:28:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798756120; x=1799360920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rmAJhXS2PJV8lLAXa9d38h+AQq2Ff2/fOEDelcG6jYE=;
        b=OFH7bF4fbkYFtnudXU5rNKb8HyDia/v1BD2dxQmHAAkz/b1LA8QmGG0Mdas22ppDXI
         F70Re2lGBeH0VrX+qzgLHj5nVN25yfKdljtU3/8AzusDBh0zWlapTzAAS7C7nG41X/ac
         mEZoJzp+lWg+1QUdNYFl9kSISU6OGTRCCs6eFmybl91p83bXjXVUbKHSvkjLUmPvxBm6
         CpfjOyIdwPW56PWPX6gXlWMg3e/64FVE1sYk1CsBk9EdjNQCsHEIukWEfWvDkqAnmUs8
         j09aTSagO/buuleKp5YZ8zyJ58siO7uW7Kq4CvI1XWYJMo2L+EEVgkxwXrUoSOjd27kY
         LkWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798756120; x=1799360920;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rmAJhXS2PJV8lLAXa9d38h+AQq2Ff2/fOEDelcG6jYE=;
        b=dP0khR8AT4g+bj2Z6Qm/SOvs3RdLXG2huxSnJm7A5GszaV8vlzw2D1FedbvuJ6cnhJ
         C/KNv7CAgOjwbKQVrjjR4WxdgPx0sIVGJdcUlpoy+uZZI6hBg1e9Y/wepJCtgfQtGsg0
         PAU1OIGX2tbgomKA/tk8YYm48GTn2uc1ZAxDbXjii8KXBr7orR2cK+zbtn9oto8WlTWE
         UpW3lCykLBMDucyZnqzuZFHQxZNrkHXFKPwga5j9wWok8Bpqef3/qyyoTHIT6yWioISt
         VNKottJK40Equv1PCnoftTH1QLRbf0cZQQ25Fd2GZvjvpYjl+CgiT/4BTbtuLQ+V+Dyk
         ujjw==
X-Forwarded-Encrypted: i=1; AL+hErGJHD2Q5J0bO5/1PNj7B2J1ErzMHhZQI4TSGpFktgdwZb2DYbo9Y1L9MvJCIPr83wT+Bof3anZsLXYtEMc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEehq3dqxtNrYv9USmHzKls/tkIuzIB/YUQNm+XZSk02LC5FUZ1
	868Oq5hI35Gqa0GcobizFq20DIGJV1f4KZyutWHQ4NK6bud9qeM5P9TS
X-Gm-Gg: AZFdTZdCcVwC5Lk2AhABgY5vlRPtrLMH628gjA+uMGeNJYYhRXjScNiQ6nHkMWiszpm
	TqOixqsOONIKz+rcbJ9ZxKvNyK928SAIxNXE3hmcJV9eUSGQmFVP8uzbI+HWHIfR2q3o+W1XGSG
	kQXRbXzu3msqzwHA7FRWG+7TDm3F7l+rYWA3RCe1cDO0gplk3fYEgocUp932W/3tywCK/FthC66
	pYKab7sMi3cwQ19Pvpr+6abECVK5Vb/eR8EcFZYwxGtu1ZtJJevXB18/sHteCPZYMInOgBUISqA
	vhMYdcyfj5uc5AAvj0wRFJH1r26e877aKBhNAyVCNhO0Hu9IFY7yhAHhlh+mGw77u9r4BGWYoa2
	jcMBXfUzD7jJQ1uv1qVdXZ9n9z+Xc8Wr0TRQAg8s3KhE9mKmSdn5/EPuLzr0vxIj34rOjaYx9y0
	WQTifIhcWpcjmTTILz5T1ogGsBrihcolVe7M0yozFx4VM9xvWdYgp0JK9pTshz8x5ehGKVbyDr+
	VgZ4UaEtP/KhWbSboBL+HCzdXhoyROgd+X7qU4VMrgBUO7qFWCbxv2agqT9MddLO/FJej1REwNb
	o+R1Pbvirt6WD8Qem453rO8167vbjWuz8HCc+V07ziX9ba0=
X-Received: by 2002:a05:690e:1183:b0:682:77e3:cb70 with SMTP id 956f58d0204a3-68277e3cdc2mr3236459d50.93.1798756120482;
        Thu, 31 Dec 2026 14:28:40 -0800 (PST)
Received: from enso.attlocal.net ([2600:1700:77a0:7c80::43])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm16790472d50.13.2026.12.31.14.28.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:28:40 -0800 (PST)
From: Anthony Picos <anthony15picos@gmail.com>
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Anthony Picos <anthony15picos@gmail.com>
Subject: [PATCH] Input: xpad - add support for LeadJoy controllers
Date: Thu, 31 Dec 2026 17:28:11 -0500
Message-ID: <20261231222811.180522-1-anthony15picos@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Add the USB ID 4131:3519 used by LeadJoy controllers. The device
exposes a standard Xbox 360 interface (ff/5d/01) but is not bound
by xpad because the vendor ID is missing from the table.

Tested on a LeadJoy Saber Plus by binding the ID to xpad through new_id.

Claude (claude-opus-5-6) was used to diagnose the problem and to
help write this patch and changelog.

Signed-off-by: Anthony Picos <anthony15picos@gmail.com>
---
 drivers/input/joystick/xpad.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 13a584893..2c38d265d 100644
--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -419,6 +419,7 @@ static const struct xpad_device {
 	{ 0x366c, 0x0005, "ByoWave Proteus Controller", MAP_SHARE_BUTTON, XTYPE_XBOXONE, FLAG_DELAY_INIT },
 	{ 0x3767, 0x0101, "Fanatec Speedster 3 Forceshock Wheel", 0, XTYPE_XBOX },
 	{ 0x37d7, 0x2501, "Flydigi Apex 5", 0, XTYPE_XBOX360 },
+	{ 0x4131, 0x3519, "LeadJoy Controller", 0, XTYPE_XBOX360 },
 	{ 0x413d, 0x2104, "Black Shark Green Ghost Gamepad", 0, XTYPE_XBOX360 },
 	{ 0xffff, 0xffff, "Chinese-made Xbox Controller", 0, XTYPE_XBOX },
 	{ 0x0000, 0x0000, "Generic X-Box pad", 0, XTYPE_UNKNOWN }
@@ -584,6 +585,7 @@ static const struct usb_device_id xpad_table[] = {
 	XPAD_XBOXONE_VENDOR(0x366c),		/* ByoWave controllers */
 	XPAD_XBOX360_VENDOR(0x37d7),		/* Flydigi Controllers */
 	XPAD_XBOX360_VENDOR(0x3958),		/* RedOctane Games Controllers */
+	XPAD_XBOX360_VENDOR(0x4131),		/* LeadJoy Controllers */
 	XPAD_XBOX360_VENDOR(0x413d),		/* Black Shark Green Ghost Controller */
 	{ }
 };
-- 
2.98.0

