Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574415;
	b=Iun3SidkGfo1XmRv7nMewkLPIa3Le0Ub89HRDU+Dh1DEvDIcLPNhhF2ZTfA6jXt+7t79
	 C7fOUcUgny/Z5YPVet2h9RmsCEs78jngiIJI639EDrKFrbWzhMFhWAx6gkXyEq2PbjZiu
	 H9Hxma7DHhjBR040dGBSQ15Dv5gzcj0EjJHEPjZECOmZE4tSWevOO0agI3KqJwhVNC2o0
	 i/+so3QofH5mn2TzYYHjHxMYdhExO/90xM879GZlmk/NjwX90y8TX5SEA1g7Qpi4nvgOM
	 TvLGdf7YO9hT/mNNOayPg40tLk254YFZtwljEEjtvqALUWT1aLUcNDZJwMbbBnZEWEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qrVeirFV3R6f/80520Pfevn0kZxThQ8Aeakj1tiG8vM=;
	b=MK59ByxT9hxnJTOrSULdlbpx9b+qG2EmqMtU9QPP1+7j91oY0tko0CdfzoZivahXl0h8
	 9tfjwfuEaFB1YEojtx3RxabkUelg83wGTZZAh+1vg1PJSlJ/xL6+gjvGCM3dCcZcr4YYs
	 xNZ0vbK2W00jQuka1wEXykl3h3JzSOoXGQFm6MgoQ2GDHpbDhw/3NX9sqglRFbLQkawcf
	 A0KgKM63P9DRcEJ04/UJ3r8NoFKwDB80LPMWnPZKW5IvENn7WEunsCZALow+6hv9fnHri
	 P4w/arKnIQi1XE3N7rIOkIUKTaCR5h4/O2pZjEADqn4EDWNy320HFIvKs0Ljajm7UoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H96Oy2Yh;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 612EE606A684
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 612EE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H96Oy2Yh
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f776e574d7so62945245ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798574415; x=1799179215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qrVeirFV3R6f/80520Pfevn0kZxThQ8Aeakj1tiG8vM=;
        b=H96Oy2YhwznsfMOAQnLGAYkDL+j3el4cTMU5euGZgaRTKoDRGsvISeaVbwpICSLzSV
         /ADcoBghUt/qH99QooJnZNpzeq5VZWM0eeIQLF4n9dtWsAHZfo/U9K4HoJy7IHTnr3Xp
         jBnJRkj3k+B5A0fP06gjA4OMH+2H/ilyd0xp/02LZsVzkvUgxMWxdFEGpr6cS2nLbXX6
         fr/PN0lxUS6L0JmXICIhoz1Ms1k+AGNRh0ykPL2rbFCtRborZf6GFW3wB2mjlxJ07q+9
         H3BDW3OZSB0z8gI6H4ki2f043eJkZZxK+enWA+lN4clHVGyUfk7tgDNd9nS2kTo8p3rb
         I5xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798574415; x=1799179215;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qrVeirFV3R6f/80520Pfevn0kZxThQ8Aeakj1tiG8vM=;
        b=s5bh611j8NMax6Bz5CsqNI/JrVTlglA76baKKT4fBR/vfVRfkPPV1wdlsyiGDKGsIz
         unQ/ia+Ezlcf781FthTq4m+4O5BG9BpqZN9FgKwfTSYSAff4lfr65gtCjMpqFw7w8Uni
         eC8werHJT0xKbcOLtwWlhZjkHIQ6am+Il5vQIvgfRVg0V6msHVB2n4NVRcFW6NydIzgb
         otqsiziJxUNmzhhcZa+OBYdaOWtTQiUGFc9grrgt5HNg+e9ZkkYXqDSfDF/jgRnvdgXd
         s2UTkQd8IyUSiIOX597rAfXuqOSx0AaYDcJkigk53wQ7bXnJzfPhUnGwpuTdSmLPrT1L
         XMmQ==
X-Forwarded-Encrypted: i=1; AL+hErEROeiEnLVjAglaIyzT9AKvVrSCf6033H+e31RW0L5snmr7QbRiHFua1EgTA/E/U/RRKUkdG+NATIKxDZ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPWhDdfz9fYuH89TeVizJ5NGcIpRtJlqAanCI9+fVCidyHUXL8
	dqRzyBTwMHiTFvrAAiwKrNcUfqurAzk/E3cHC3hDzlybpmtQttlnjqQt
X-Gm-Gg: AZFdTZdXslS3+aJAomSvNBv633wKnwuyPooM8AZ+n3jyum3CgubAhJ370Am0ztOUPqo
	PG2yCjvMUWXMEPUsp6Ppofg9bIKKJmlYQfDR6A2UsVj7nnpckFtQg3nZwQqpWCkXJ4tNb39Dx3e
	4kWhv2nWJVJ2dMjWF4pu1BCWQXC7dmW4V/aC6L75YntkMxOZNTN0RweydvjnonuSYAuCMFpx6Sq
	mB6Ign/6/FNOEiOPiTFRGJix025ePW/3Rx92ZFQY6roEXNWvNnQEKclZEC7tCdxUkc225g6Bn9N
	7P/NjYWUe4vcO6KXoAUlXOIkA/mYk3eBBtfqh9VanTnFPQNrY5qJg0JBwyvoOGcUad8EFBJtR2D
	NuYOCibRliZuVGlYsP6ryDky0xaT+vhxld2xXpFJrH+4qfVPiKPg0znf77h6GRTfZzJ9EhZiQUo
	flynsqYhz1hNnU4Rj6P2hmt19r6xMUDQSVVOqnoxd5YV2lkdA9IAsif19ZO18YBNeTetNtlpHu+
	pJoTQ8AfSMnamcp7Ocp3f7pTS+ksS1AIuPoSKAnxIv3t7aBca/BIQEXpMyeMd7Q1/zlcAGRtn/i
	9rxU1Ka4rAB9134Y1raXUwlWShdKgESTBpr1r4XjtokbxPX+Cu++OacPki9FyNsCEUEqZGxVCUx
	cZa9OyK7eLHOGIhkg
X-Received: by 2002:a17:902:f70d:b0:2f7:67dd:b533 with SMTP id d9443c01a7336-2f77215fcb9mr187224935ad.47.1798574414632;
        Tue, 29 Dec 2026 12:00:14 -0800 (PST)
Received: from localhost ([2401:4900:1c70:74bf:43cd:5a20:384d:3b08])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21246asm212121815ad.21.2026.12.29.12.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:00:14 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: hansg@kernel.org,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Ike Panhc <ikepanhc@gmail.com>
Cc: Punnay Sharma <punnaysharma805@gmail.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Artem <temmi556@mail.ru>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] platform/x86: ideapad-laptop: Do not warn about KBLC type 0
Date: Wed, 30 Dec 2026 01:29:39 +0530
Message-ID: <20261229195939.14109-1-punnaysharma805@gmail.com>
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

At probe the driver asks KBLC for the keyboard backlight type, and warns
if the answer is not type 2 or 3. But some laptops answer with type 0, so
they log this on every boot, for example the LOQ 15IRX10:

  ideapad_acpi VPC2004:00: Unknown keyboard type: 0

This is a normal answer. The LOQ 15IRX10 firmware picks type 2 or 0 from
a bit in the EC, and in the firmware of the LOQ 15ARP10E and Legion 5
15AHP11 it is always type 0. Type 0 means there is no backlight to
control through KBLC.

So treat type 0 like a stubbed KBLC and do not warn. Other unknown types
still warn.

Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---
Rong suggested to also add a quirk for the ThinkBook 16 G6+ IMH [1], but
I don't think it needs one. In all eight BIOS packages I checked, its
KBLC returns type 3 if the EC bit KLEX is set and type 0 if not. The logs
of two real units [2][3] have neither this warning nor "Keyboard
backlight control not available", so it looks like they already get the
backlight LED.

The unit from bug 221198 [4] returns type 0. It probably has a backlight
too, and I don't know why its EC bit is 0. It has no LED with or without
this patch, only the warning goes away there. I don't have this laptop.

Tested on my LOQ 15IRX10 with v7.4 plus the pdx86 changes for 7.5
(platform-drivers-x86-v7.5-1): the warning is gone. Also tested in QEMU
with a fake VPC2004: types 1 and 4 still warn, types 2 and 3 still get
the LED.

This replaces my patch from November [5].

[1] https://lore.kernel.org/all/00a57def60bd172cb2f3a90ade1b1a34bacb95c5.camel@rong.moe/
[2] https://linux-hardware.org/?probe=c80dde07d0&log=dmesg
[3] https://linux-hardware.org/?probe=cd74e6b753&log=dmesg
[4] https://bugzilla.kernel.org/show_bug.cgi?id=221198
[5] https://lore.kernel.org/all/20261107140700.16036-1-punnaysharma805@gmail.com/

 drivers/platform/x86/lenovo/ideapad-laptop.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/platform/x86/lenovo/ideapad-laptop.c b/drivers/platform/x86/lenovo/ideapad-laptop.c
index 882d0e83dd6c..7afedad30544 100644
--- a/drivers/platform/x86/lenovo/ideapad-laptop.c
+++ b/drivers/platform/x86/lenovo/ideapad-laptop.c
@@ -2724,10 +2724,11 @@ static int ideapad_check_features(struct ideapad_private *priv)
 		/* KBLC does not define KBD_BL_STANDARD. */
 		default:
 			/*
-			 * Stubbed method. The device either has no keyboard
-			 * backlight or exposes it via a non-ACPI interface.
+			 * Stubbed method or type 0. The device either has no
+			 * keyboard backlight or exposes it via a non-ACPI
+			 * interface.
 			 */
-			if (ret < 0)
+			if (ret <= 0)
 				break;
 
 			dev_warn(&priv->platform_device->dev, "Unknown keyboard type: %d\n", ret);

base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
-- 
2.98.0

