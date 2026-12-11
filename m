Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957986;
	b=dzIY80tLR50vTZBrpeFPq08yBjuY4ZHBfXKviwsgztvV8umsKZW9y0gm746ITkmMrtxD
	 sMbxt+QNIBhJ7s4JyOmUgw46UuOGKxk6XTjv1x7jRFDZ+9zeNKbcjYqbsgsuQYqe+lBPG
	 Z5tRwEua+KcEr6ePMNbh9aMcJCR5XW1kr+NpgHVRHad3NwNDnSHY04s1Jtx5vNTp87jj9
	 M0vAg2FcCz4sTALFzyKQgC1tZ/2acYIwhcf/iieLYYCza2SvTe2tfQzk7T1ZL+1ZlFBST
	 yMdGapWECHjpkmpzBMjkcrmvowNXBy2RkPiZ1CyXNERB4slsa3lOMazkYt8+7VnHc2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dZ41QfijTCWV+qOrpremCoBqH1N88kPKZi8LmzJy9fQ=;
	b=XTURNbJK0YS4bMyvdfUQ1nH3EnhBRT/+lzdfK1RheSpYc4co9uh6ox7q0hxt/FAPNaxj
	 EkQI1FzvAZNrd0l3BC7kT2kFi+GmTuOTOcCquUcZBxegLCqXHG4ATMUikMpRnO7L+6PoL
	 wYggsmZZHXrADitV8v7qzzsKJhDTzoWmhc4vc9bxenqPpEYxGdFK0mkVnHmAJQHGfk0b/
	 7O2QN4W5LDh01WEZA3qHTdCz3oxFJQAyt6NBWp/AidJE32wnoZOtqMfchNdH5rxrmnzxh
	 2Zgfk5+Ns398Gw05lgcAeZJgnVh39g1bLKn2R62a46Vs6DULOJdNxMWrYSX1SV6yRJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x2jHrqWq;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E7D606A6B6
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0E7D606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x2jHrqWq
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b86bbbe954so50864a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:59:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957984; x=1797562784; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dZ41QfijTCWV+qOrpremCoBqH1N88kPKZi8LmzJy9fQ=;
        b=x2jHrqWq4gjtTy6i9h8pZ63D2CNA1tvOr9lPRmDo7aTmgOEid4C/rs2w+mLxPECP8R
         rOgB2n/ooFI7yh/eGKAQ2EVTrpZAkpCAV3UYxK9S3MHgZwb7w1HezL7is8a5PLv4PXZK
         a00L+8Q+9ieRPzcNzpXBp6EAXJtZ7sm1WimGVPWoseEpbcwKF7MVGWp3kxa/YMq449KA
         9AlkaUAB0jF5t+nLTeL7TZknss535c4U9VE7HBWFTTwiGKGAP9oTUi55nfzneQI54FuA
         8Cm3RZWrz5VPthZkrX1STCUcNs6H4MYsGIgEUGOvSqh10n+UsDW2YIri7ByA7vgCi5S2
         mxHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957984; x=1797562784;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dZ41QfijTCWV+qOrpremCoBqH1N88kPKZi8LmzJy9fQ=;
        b=GG05R4nEjFo5s7a7bWe46sNtkMmC+A5qG7P4uCzy0G+Kyf5H/8aYJKFRzTWOJQSyJl
         PZ5ZxmqZvb3mLv3/CnhpWftZ028yMa8E5to6nfg2dbxrE23sojZ8fz3KeH8ucQ3ItO5n
         ECM4r6V48mkAO4U5Rva45AMEtnN+0o+Xi6cpYpondL9zFOBbPndZYxwdd2EgriI0yAVo
         FQRyKUAZ/Di9ou2LqALuy6Sew712y+vOCk7lpnZt3Px4bRNbPEEIg3QckHrjrg9Jeoh8
         tknE/lt2Bx0LGtVhXbfZ0904iSDuOedL4we1z6Lkf4QEAb5a91tNJ0plpWfpZgcqaTse
         UFBA==
X-Forwarded-Encrypted: i=1; AL+hErGiZeGOMfB/a2+ulruG3Ry/4HB9Fspzk+4y6XFaTKYjjvEuP4U4l3uYrOsJ3A1JbSgIThsGSAWt57y7of0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9scXIWS//HvkipNOZYCmfgLAaikvDtPRE1XG1uq0t/1zJhcyq
	pefqw6tAk/JWImR7wThO5SiW3shPRoX6uSV2kT2/1NaO3zwC+plrsE3b
X-Gm-Gg: AZFdTZf4YATOv0Dic6pv+bshcSqibOzdVP4VW7DD6syVZWZHhWphDaQwm3gLF82TXHF
	uqu0TKjJzjRPYE66JyNZwF7yRi6wu00qMMso4DDgn5mNTWZSrOBbse1xHezKsFVIw9tzJ4Zv2aC
	A8pctZW44seZ7kkFRWGROGh1SZrxcVyvX6+X4g7eMUWXz6wL4uFfX5AofQwF7tChzpEQCtsLRDr
	x42EoeYHhlKpXB5hXDfxfaxP50lXJWYo5jxetLWWYqGC1LrMCm6hbq2T8pXXgtvDEkZ6JaaETju
	PDynpz/bi/ve5Od/Y+mA0f4tGAOM8Vr9XAXlsNj3zo//gNdaySJh/Fdr3hchgrP7xJ3eLv8+yZt
	hy7ZqOH9k9qI3U3RzfXcF7JuX3ho1jAQtH+zU6/na6eDCB250V+8+qmxpigbZ9PYwDLe3tL1au8
	SXhJuIAz5W5aLhcLafwuMzUFrZC2SBzXBRV07zsMg0nTKCurAuTzyiPTjoxzBCZ10JQcB1wTsJ5
	47F1YSt3dOWTC6+LsWGF15ludiPkSDi6mOSIVaQNXOAOx8tfWyKQzY1rjMoCHU+ZU+qYgf2mju3
	EmyIRCh9SiS4JKB7B2/KOKJccD+cnKQAbYBL0GJGzrEZItjV7mba3VetKN2cXCVyxZZ78k5chA1
	CIJXStFw=
X-Received: by 2002:a17:907:ec0e:b0:c51:f757:12ee with SMTP id a640c23a62f3a-c55d1121f73mr79869466b.3.1796957984105;
        Thu, 10 Dec 2026 18:59:44 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:43 -0800 (PST)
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
Subject: [PATCH 16/44] HID: pidff: Add quirk helpers
Date: Fri, 11 Dec 2026 03:58:49 +0100
Message-ID: <20261211025917.2662277-17-tomasz.pakula.oficjalny@gmail.com>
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

Standardize quirk setting/checking operations. Again, this will allow
a bit of a leaner code.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index f5a83d492a2d..218162c1e4b0 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -249,6 +249,12 @@ struct pidff_device {
 	u8 axis_count;
 };
 
+/* Set HID_PIDFF_QUIRK_@quirk */
+#define PIDFF_SET_QUIRK(quirk) ({ pidff->quirks |= HID_PIDFF_QUIRK_ ## quirk; })
+
+/* Check if HID_PIDFF_QUIRK_@quirk is set */
+#define PIDFF_QUIRK(quirk) (pidff->quirks & HID_PIDFF_QUIRK_ ## quirk)
+
 /* PID helpers */
 
 static bool pidff_is_effect_conditional(struct ff_effect *effect)
@@ -318,8 +324,7 @@ static int pidff_get_effect_type_id(struct pidff_device *pidff,
 	if (id < 0)
 		return 0;
 
-	if (effect->type == FF_PERIODIC &&
-	    pidff->quirks & HID_PIDFF_QUIRK_PERIODIC_SINE_ONLY)
+	if (effect->type == FF_PERIODIC && PIDFF_QUIRK(PERIODIC_SINE_ONLY))
 		id = PID_SINE;
 
 	return pidff->type_id[id];
@@ -374,6 +379,14 @@ static u32 pidff_rescale_time(u16 time, struct hid_field *field)
 	return scaled_time;
 }
 
+/*
+ * Set the value only if HID_PIDFF_QUIRK_MISSING_@quirk is not set,
+ * using the provided @helper function (eg pidff_set).
+ */
+#define PIDFF_SET_IF_EXISTS(quirk, helper, usage, value) \
+	({ if (!PIDFF_QUIRK(MISSING_ ## quirk)) \
+		helper(usage, value); })
+
 static bool pidff_check(struct pidff_usage *usage)
 {
 	if (usage->field && usage->value)
-- 
2.56.1

