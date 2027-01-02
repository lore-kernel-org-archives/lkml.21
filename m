Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798867299;
	b=SbC20vb4VX+fZZWoYcXB2s4apCNmT97zy7tlw+FziQ9g5j4oUO65RlRRrG0XePRIuOwq
	 QpXvSD5s1QnVasS0GFNnvGqWsziTChUYFNhiGIlGOn05W1YO/eFOVbvxppjJ0qVYSFq6d
	 16KjrZz6gxq2aIg2m0kfByhXvEj9N7qdHflGvLKpSpunckmxJJloLGV5vM5z7jl05sItz
	 vJYa7j/U4mg67UK1SY1h85I1sJcuyOq6fPT6L2QtpPnH+MLB4yTgyDFTqlNJdSkGXZUir
	 EFlcu2zrqpoJuRgrSIgy+aRMI5lHWbXPLDQp/4Qe49U7hIpZ5O/IQwZ914VrVxTclQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798867299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=34Fo9RDzjylfd5BIcfk2Qyw6Lk7YYpatCJDFzaRU3MI=;
	b=FcOXqGRCsxfaSDHruaJ0Nq3QBbEFzZgh1eMu8CXvSM0mKDgKgyN/MTa6DxJl20JrI4cu
	 981P54LYYGBJgwceI4gLc/JzpyhUb89aVnWs6MNVegGjT6N4k7BIeTSWn1L0/RfQoFjBg
	 9G5h47eN3alGM9C4ii56DwJfZsXWhPWCay54A2hjjncHYpLywBgemR3IIqDoXPXKUnHkH
	 XvGf/8oBsLBergNpLjb7vHjVpNaP0+UYnhuUNLtrE5chRkjX9vAwLZ2MWJCsFHVDhcefe
	 dNQu30oEIazjUaDFlKGEOUuxlpsi8w+K5lX/uEaW+9OpSj0/Tfd3UenYdCt83Q8lZJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kenhou.net;
	spf=none smtp.mailfrom=kenhou.net;
	dkim=pass header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KpV66p9P;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61684606A689
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 05:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61684606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kenhou.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=kenhou.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KpV66p9P
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1430eec0070so278473c88.3
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 21:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kenhou-net.20260707.gappssmtp.com; s=20260707; t=1798867297; x=1799472097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=34Fo9RDzjylfd5BIcfk2Qyw6Lk7YYpatCJDFzaRU3MI=;
        b=KpV66p9PWgfbbfnCyZjl+I+rmDyi80Ebv/uDXYHG2VvlteAEAN6B5s97fRX4Ei0oPa
         TqxPogqVjj7UBUf20D8Hb2yknvaQ6b29ENEowMZJC2D20v0KG9nkuBf+PijpG0rJuk25
         JtvaBkQlr5ogJ8qkSwJ0ZvrjfBSxkokm07be5Jg95LfRxAtajY5jDslj6Xf1NtQ9KaPt
         kiqsYN8mkRhwQqAN6iQ18HdUR+yFnyONtMIvHVY8Qg+4Cu6PFlZrDrjlEpy7NvCF9TPX
         LI6ZV8WecPRtseyzB61JBYcr8kFFFQhL0lX67MN6YqPq6NoK7nYf2unMOJ0sUmthP5Tg
         dSMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798867297; x=1799472097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=34Fo9RDzjylfd5BIcfk2Qyw6Lk7YYpatCJDFzaRU3MI=;
        b=BttayBPG5wQeyNhha71tDrpXuMT9x2pHuwsMv9nakXo9TS/VDgCdxxoZRhiYemzoan
         20tHjFskOSbBcSxR9bZPiCJioXw100MWbqEa6PPGNd66emYe0fGrQOidSCXMYbfL5NCn
         ISLJbUMbhUr1ij77EgA/qdvab7ilUjg/cqQxSUq8+5YjO4wIot6Wk04V3ShvwO6hlZ9X
         fQuXNkPUIT9T9ICWUKjaKzJzXyb3dH8R/cKsvBDf2zGgfqAhHskEQs8zXGt5F5jBLK/t
         Qtd6Z1lXUQdv93p9SOTorR0erRrf2/kdrQcPMPUH0MUFq9QaECdaXSt71ljamqDkfXJR
         l4bQ==
X-Forwarded-Encrypted: i=1; AL+hErFYDvTeJuvX5ok1/G19NeqW3HVctDHzOCun/dXESvdZJXaAEObs5MiWlokFYhp9jTyVPpFIeGpU3w4tu4g=@vger.kernel.org
X-Gm-Message-State: AB4q+uF871SBptzcghLedlxKjEwtciC6Hz26OvA5bt1igGqg9yTiGD+O
	wCUcpWnc6x+wU0V+QwTy08cAkOA7/wqqvNp7zXinVfQyC8XGDFtZ+cTxDIzfCkyrGu0=
X-Gm-Gg: AZFdTZf7oPza/fdw0F3AXpXLJRXn3rnqI48WWzS3ajjO8v+z/8DRejIU02fXkZUFeJ2
	9MBpToh2jBy7qjqdivqtGGjP0JcIRqOULcCgeC4y8Dp4MosWd3eR4jYqUW7MotN/hjczYgyMZgB
	JCAMN9j4HbvlbUJwQKpMXLhpUDCdsY2E4xzR2K6G33jUyjEHgWPDnSebu2+Kc5U026rf6KsGPRy
	o0JpY0qc798OZNcMiUHXykp5RGW+TvIGrzT/Jt3FDyt8AbDaKoPrO4DUdlj0vEbu56yu23qg2ro
	51ct2CehPRDvoNGA2/cOXgGQ2Ne80MQe+3CsMuh7vru7g+0Junla4ZwN2Wpnp3YfDFvkYpdS1k0
	o71BZE3dnoUFMH06+xwIOp4UwveQ6oQFaAV2nmhU+M5SGVdo8jydc/kLGJYFtO+lA3jb/bUfUiB
	9rEM8Kt2gViR55tvacOt4F8fDAnta1SzZ90xaKz8JpBywdRqA4SLWITa/EoauRKrTxYgNI/tMpX
	5u2I9Re/W8oH9nqKqw1Fy6As5GJgbAu0zyTtohl/dGifDFsRoJWEZ8LnXyUgRsHHXcCWw/cLoK8
	xohp+zVwCckPuw4FYvgpzxFoM2/wCBnUtadcsWGRTCvbLHFS/VE9wv08WINtNJCLD5UNpfj0Dof
	LlN8sGM9I1RH1VKAm2neEo7RpB8Gp9TjkV+tqZM3SMb0TZiFifp44m40Z3A==
X-Received: by 2002:a05:701a:814a:10b0:1bb:4ee3:95b7 with SMTP id a92af1059eb24-1c9b6e5020dmr45935861c88.1.1798867297491;
        Fri, 01 Jan 2027 21:21:37 -0800 (PST)
Received: from kenhou-claw.tailf09bb7.ts.net ([2400:4051:e0c3:e700:32c5:79bd:d4c4:da52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm127143911c88.0.2027.01.01.21.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 21:21:37 -0800 (PST)
From: Kenhou Iijima <kenhou@kenhou.net>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: Denis Benato <denis.benato@linux.dev>,
	Zhouwang Huang <honjow311@gmail.com>,
	Ana Veto <green.koala2979@fastmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kenhou Iijima <kenhou@kenhou.net>
Subject: [PATCH v8 2/2] Docs/ABI: hid-msi: Document -EBUSY from delayed-ACK waits
Date: Sat,  2 Jan 2027 14:21:29 +0900
Message-ID: <20270102052129.195389-3-kenhou@kenhou.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270102052129.195389-1-kenhou@kenhou.net>
References: <20270102052129.195389-1-kenhou@kenhou.net>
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

Before sending WRITE_PROFILE_DATA for M-button mappings or rumble
intensities, the delayed 0x06 MCU ACK guard waits for any open ACK
windows from earlier timeout-0 commands to close. While a single commit
window simply expires after its bound, ongoing delayed 0x06 ACKs or
repeated timeout-0 commands (such as back-to-back gamepad_mode or
mkeys_function writes) can keep the sliding quiet window open past the
wait bound and make the write fail with -EBUSY.

Document this -EBUSY condition in the button_m1 (referenced by
button_m2), rumble_intensity_left, and rumble_intensity_right sysfs ABI
entries. Split into a separate commit from the guard fix so the fix
(Cc: stable) applies cleanly without depending on the preceding ABI
documentation patch.

Signed-off-by: Kenhou Iijima <kenhou@kenhou.net>
---
 Documentation/ABI/testing/sysfs-driver-hid-msi | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-driver-hid-msi b/Documentation/ABI/testing/sysfs-driver-hid-msi
index 94162179f2c6..403da74e1f42 100644
--- a/Documentation/ABI/testing/sysfs-driver-hid-msi
+++ b/Documentation/ABI/testing/sysfs-driver-hid-msi
@@ -92,7 +92,10 @@ Description:	This controls the keys and events sent when the M1
 		This attribute is only present on firmware that supports M button
 		mapping. Returns -ENODEV while the gamepad interface is not
 		registered, -EBUSY while the device is suspended, and -EAGAIN
-		while the driver re-reads MCU state after a reset.
+		while the driver re-reads MCU state after a reset. Writes can
+		also return -EBUSY when earlier commands, such as repeated
+		gamepad_mode writes, keep delayed MCU acknowledgements pending
+		for longer than the driver waits.
 
 		Applies to MSI Claw line of handheld devices.
 
@@ -123,7 +126,9 @@ Description:	This controls setting the intensity of the left rumble motor.
 		that supports rumble. Returns -ENODEV while the gamepad
 		interface is not registered, -EBUSY while the device is
 		suspended, and -EAGAIN while the driver re-reads MCU state
-		after a reset.
+		after a reset. Writes can also return -EBUSY when earlier
+		commands, such as repeated gamepad_mode writes, keep delayed
+		MCU acknowledgements pending for longer than the driver waits.
 
 		Applies to MSI Claw line of handheld devices.
 
@@ -139,7 +144,9 @@ Description:	This controls setting the intensity of the right rumble motor.
 		that supports rumble. Returns -ENODEV while the gamepad
 		interface is not registered, -EBUSY while the device is
 		suspended, and -EAGAIN while the driver re-reads MCU state
-		after a reset.
+		after a reset. Writes can also return -EBUSY when earlier
+		commands, such as repeated gamepad_mode writes, keep delayed
+		MCU acknowledgements pending for longer than the driver waits.
 
 		Applies to MSI Claw line of handheld devices.
 
-- 
2.56.1

