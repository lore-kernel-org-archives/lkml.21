Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736582;
	b=tzjeveQVcS5P58Cvx1zZb4NaGO6a/70Cbuv8nA/K0ONpPQOtwchokWqxMfzsQY+Geqfk
	 +yfReQ1r4YnCc8S5sT8s3mKzigHiMs7w3/6Xct9i5TrM7ZCg7UcS+mZOK1CG40zzrDJpY
	 0E3UUbyIOUA6mA9j8q9AsZW09WyygTLDhmKBQ2vSz0sq4QnF8sS3wm1O7CTbv1pm7/WvZ
	 Lol6cN2S8ExzOTlCuLjyLUBQWB1LFU01CMQbzWOt24HcHyIAqt0Xb0MXvnZHIzYLzh/A7
	 JFpFAjDCiJlCZKoaklN+cTEGe/NHAEltNfDf/Y2BeS0I7XJw5UN49Y5J/jdujJzvl5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=biEUFO9KjHO4C6HUuDDxbc3eHNUrfJfIa/ro37uH9T8=;
	b=SLZRKGNHTg28gjLw+5RMMgkadAEoiaj4d+DbVLvq+OpVnf3k8VpH648yQSlD0LdUeLi2
	 YSHTxBE8t5kPl0hmmUhOKFTudHPfLjyiNGc3QVYRz6e27GeMJfC5+8Gur80UA5Ybv9OYN
	 BAd/Q3oUbos8BEZ6Ov6/0K3ty4M4a3Qbo/vFTsxluCFVBFL3V56qr41KIJAxfPSwaNwWl
	 9Li857jYRG7r64TIqk3sBYtAsMYw5HxUTMEt9NcA2HaWR6RkBVSvKsCGUAUh4RGaF943E
	 LO2WdYQcHniHuk67+elnkeb3dYzaFDqsXj85zWjDAOCfqwwmcEsaZiBpFYUbCi3NDgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAwxqoKI;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34354606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 17:03:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34354606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAwxqoKI
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bf48982fa0so5213705e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798736580; x=1799341380; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=biEUFO9KjHO4C6HUuDDxbc3eHNUrfJfIa/ro37uH9T8=;
        b=gAwxqoKIbQnPySokhvvPPO66BsrXJtR62eqPK33rnb+6i0vvJ2O2mQ6qdWhxZpfRUz
         nCi6FLUga5/+WUoGQkL2bC3jHsholvXKwgD1cUHvemniGBu+rQCmtcbUc48qYn8BsRqp
         B/QC8T1wSEB7AJI2ZY4EnSWozZ1gTmTXLtBhcPYLsczjO9+jPr31PRt+v2pnJ0N0CKDr
         fjca7mS0C+42esIX3HsUHLntkid9UjZPEKBEtlxZ+ds3ACHIL7Jj9JwwOWW8k52CBwhX
         NqI/wGsZ6H70aSsTKd+i9pgMFHcwGjidPWIgJ30OT9LgM4dGq2wfk3pMQw2EwnLJSiKG
         kjqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798736580; x=1799341380;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=biEUFO9KjHO4C6HUuDDxbc3eHNUrfJfIa/ro37uH9T8=;
        b=aSDE2IvQ4ppgNHbejOA/8JBAQw1zjovRIkD8Dhlc/75fl1kWmuzHV6VP1yUE/n4fUO
         ggfn1GxZKEexfToOP/Sly8KexwXbVB6aNanPgSy3hvFuU/tIaEIVXw01jLBrsBK7o79v
         8kLlS3RgNr1nC7utmvTPc2E/wEC5+iBo2kOROmeA+bAdGERLRDq5yHlEZInSwQRYjRsN
         oW3Cc3nwdH0IVWuleI6RSqzWdLJvrUv/RzIKljavZLMIZDTNqVHVWf8G4YAv3669KmBh
         jnM3D2Qyax6cg+l3wf1NFploOd3SxZvLOTAdrcu5NnHr+aLlQDRY3rzKsUzluhfTxhpc
         wriA==
X-Forwarded-Encrypted: i=1; AL+hErE/mAjrOKcibVz0gGFj3QWtUaLamq3wkCbm4/OZEBBiDotRkZQ1BjdlxK1uafrZ5IvxkuAfWO1hRzlqpP0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMPa2Ml03+EzPBpqurMjMrc+NufIQYB4G3nksWkT58RiCJTvN4
	Lx4pSlKZHJ37pi1jXzqyvzIslFhIk6j5alYp+uSJDgYPWGDPhbz2s++3W4OvvnrH
X-Gm-Gg: AZFdTZfL+qoaRJqISaeq6LtrFFtKM7FODr5CY2Q1cAgSa4NDTVFng/jqHqgsCc73Yzt
	IoF3VuVgMym/mEUpgSNWRiJJKeij3PuPJi32hxDNlnaKZ7VzEJnsE0BBzcYpD63j2vhz49Bx4uo
	8sl3rVrHlcA4yLxUpiJCoLZqNqFJUKXDEHJ60HCH95uaxQJ+EEDlRZxrPdApNcWgq5unzjjk2R/
	Mgvoi6vl/Wqf2gIULdRTpDWvBakzlnxhswMEcLV5do0zIyFZLwlfLitdxSxDsfFPvbOdsEreVlf
	qwixlQcLVQB4rL/Y4TLnXmwhj9mo45PPYFQUPwXZwi0QxBOJUSGleMNMP0Mc9eaJ/RfD3NiypgE
	NMgbIyGlpStvzOmIQwFPyD37xdf0wkV7MBmK/DwRKMOtqwv3JA7P8i2h0ZwORGGTQ0CQmep9zAO
	bffvmRrk/i6bBPpbXpdiDwW2VzEesUuyX0bZv2QEj2jyjhJoQRAAOTKbZQXWDu2TNiImozfDjWm
	u5gtTtjWdBvfo8fURGza6ox8VUTotGvxYexFBFTcbyz7f3lSStXnAr4GtWUNiUuDAmY9O0xFlak
	+r5ssLO0MWaGnsFqZsDMvSwga4TqJvwv6GZH97m9IUo3Q/o3b4RJ2y1t3TzSTEKTmgZhw0ysS1N
	z+SK5lSx9XtuybybXIz7edUBAydG+yS1XVvqAf1qRPG9q15Jlul/E5dsc5qsySSJB3WhohYJtLn
	pAJfjGKeVuQkAkVNLY91LdsHQ=
X-Received: by 2002:a05:600c:3b9d:b0:4bd:ca55:7184 with SMTP id 5b1f17b1804b1-4bdcf85be56mr467399425e9.3.1798736580265;
        Thu, 31 Dec 2026 09:03:00 -0800 (PST)
Received: from lentagoniste ([2a01:e0a:d30:80d0:d4d7:dcd6:d4aa:c385])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm587134295e9.0.2026.12.31.09.02.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:03:00 -0800 (PST)
From: Julien Barbot <julien.barbot@gmail.com>
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vi@endrift.com,
	Julien Barbot <julien.barbot@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] Input: xpad - add support for SCUF Valor Wired Controller
Date: Thu, 31 Dec 2026 18:02:06 +0100
Message-ID: <20261231170206.3133-1-julien.barbot@gmail.com>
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

The SCUF Valor Wired Controller (1b1c:3a35) uses the Xbox One protocol,
but xpad only matches Corsair's vendor ID for Xbox 360 interfaces, so
no gamepad device is created.

Add the device ID, including its Share button, and add Corsair's vendor
ID to the Xbox One match list.

Tested on Fedora 44 (7.3.11): all buttons, sticks, triggers, rumble and
replug work. After suspend/resume the controller needs a replug or a USB
reset.

This patch was drafted with the help of an AI assistant (Claude). I
reviewed it and tested it on the hardware.

Cc: stable@vger.kernel.org
Signed-off-by: Julien Barbot <julien.barbot@gmail.com>
---

Notes:
    Vicki: the xbox_gip v7 device table also lacks Corsair's vendor ID
    (0x1b1c), so this controller would stop working if Xbox One support moves
    out of xpad.

 drivers/input/joystick/xpad.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 06a68f7a9..c945530ad 100644
--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -313,6 +313,7 @@ static const struct xpad_device {
 	{ 0x1a86, 0xe310, "Legion Go S", 0, XTYPE_XBOX360 },
 	{ 0x1b1c, 0x2b1f, "Corsair Novablade Pro (Wired)", 0, XTYPE_XBOX360 },
 	{ 0x1b1c, 0x2b2b, "Corsair Novablade Pro (2.4 GHz Receiver)", 0, XTYPE_XBOX360 },
+	{ 0x1b1c, 0x3a35, "SCUF Valor Wired Controller", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x1bad, 0x0002, "Harmonix Rock Band Guitar", 0, XTYPE_XBOX360 },
 	{ 0x1bad, 0x0003, "Harmonix Rock Band Drumkit", MAP_DPAD_TO_BUTTONS, XTYPE_XBOX360 },
 	{ 0x1bad, 0x0130, "Ion Drum Rocker", MAP_DPAD_TO_BUTTONS, XTYPE_XBOX360 },
@@ -567,6 +568,7 @@ static const struct usb_device_id xpad_table[] = {
 	XPAD_XBOX360_VENDOR(0x1949),		/* Amazon controllers */
 	XPAD_XBOX360_VENDOR(0x1a86),		/* Nanjing Qinheng Microelectronics (WCH) */
 	XPAD_XBOX360_VENDOR(0x1b1c),		/* Corsair controllers */
+	XPAD_XBOXONE_VENDOR(0x1b1c),		/* Corsair controllers */
 	XPAD_XBOX360_VENDOR(0x1bad),		/* Harmonix Rock Band guitar and drums */
 	XPAD_XBOX360_VENDOR(0x1ee9),		/* ZOTAC Technology Limited */
 	XPAD_XBOX360_VENDOR(0x20bc),		/* BETOP wireless dongles */

base-commit: 66636b9305904d97a0bb8ef9bbee2a8619f80947
-- 
2.56.1

