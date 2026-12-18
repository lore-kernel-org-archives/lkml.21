Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608722;
	b=emyLYsO4W39hkema0FPhQXtW+WyIzIWNw20G+EsyUrMyt5YqfT+fUnPXlGuf3VCqpDQw
	 1zjKdAuyTHb6rnzqqe2gXmIQnvqNLC9pk3z6AGmScQPtggYy/U/knHknWY99YbJ2CEtyn
	 0yrDga6CzVKP5I/NufWoFd3eYuS/cXaXm8Wjy2VqRnvHu8zbxiiB5JOqVXW9ryoXgZDES
	 tzaJ5VOy7EYuV7r2YWTJX3kJhd1UvsenwsVOZIEgWD/IT6nx1v3/TnEqNqR1JnxZy/hlc
	 XUvy7hmqvnlnrmWDsvIoypVG3APKWY31O+4x+VWtnZw2pnUxfu1Jv5G9R1fHkiZrN5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Lt4DUWgtvLZUp0VedWKAAoFf6rZvDUoxEmOESKorp80=;
	b=itkM/VewCaQR7LNJk2SMmPjwqICZXeuusgPTcXADEvZxCXEWYR5XkJtzFiyYsumbMXr4
	 HmFvWfjdLcoQma9hqMPlkzgqo+li1d7vb2uF7zCo6x4cDtVjNIdMS436IXpzpwT7FrCOV
	 9AHzpd2C/2jVbw4LHrIRgB5VzWKe4B509Vuz0sIdCIWt4QwNOkzYx2ebDLAqg/umzYxOQ
	 1xJMrxJtmDS+roPcDCKleYC0hIppbnwNZhpHU0I9nL+YMMXI0lmaFLQyPPSMXUrPxRoWD
	 VCusB99kAMGRcpyXJb7wQfYNFhALA3Ohz8/8DK47jS+gJyM4yrvUlug/biyFpW5IYyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMsxMPq5;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C32606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39C32606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMsxMPq5
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c598d65ffddso47282666b.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797608720; x=1798213520; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lt4DUWgtvLZUp0VedWKAAoFf6rZvDUoxEmOESKorp80=;
        b=DMsxMPq5diJMgG0ro91JYY8g3ij0ZVHVWcfRB7r+1GW0wLS/UvE8emjvf839pzTj7I
         xiU4H6YbRtMlozTQZo04O4SytnEod6yS0jboAKV07OC3hltEp9fEKm2M+MjJNnHPlpLD
         01Nz/rXK6rQOhHARIA5BdPRBEu6axNWNlj0oCfwQZZQNCUVTkB04MWP6235tFkOLB9+X
         Tv663SJMF5S/dc4yvvdsIkdEep4/cxI0qWkbO+DDFitzWgEd3XfC157D2RI+woOtTg+F
         aWebCObSFsbLKZKgZZF3MdLuVNf5UNU7d7F9DCyy/sC4UzU8Voli1eoKQtlKyYmfc+Y3
         N5Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608720; x=1798213520;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lt4DUWgtvLZUp0VedWKAAoFf6rZvDUoxEmOESKorp80=;
        b=TCv/eAZeT8Q/rAKb1RxnNROc9ad8ytQ854zYUuQx45Vpnw6oeQAHpzGFYu/YPHcFXh
         Ih4mXj/+X90NIN1vPQTQUOEgM7RZFc3Rgai71MWXJmJjr1dUFa819SaelSpVM8fYWqaK
         xoz6sTq0EOnld8fiOnko2kHR2O2yfSmAA9z5mmKG5touPqJTW9MLnE9/IB3BnbgMZYoT
         Uz8R7E20JSrioJLs9St5aD2CsYD7088vBwIRadRy7HtnQbTgxAS50TL+ZPQK7KwuVrbB
         QMFRU50YzbY1+o+5ok4wAQkJ/if/n007C80atUz2kKOzJBkYkHIBKgG+zU+7s6MkmJ7h
         TVUw==
X-Forwarded-Encrypted: i=1; AL+hErEhHs2hwJkypFmUNgqkHxtPg4U6RWi2JyQ8C3AFhncW47/XK2GsQAXP7Tsgl52SWQrg6noRJEZSWgeA7Z8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHj59FzI65SvFKqR5rJXKlpOAnf31U7rq3upFmukkcTTM8ve7UA
	FwjMiXjZyRZ+FHIbdxlwgAktTriL7KExhAPWAtc26PTQ3MJGuXQeG5SC
X-Gm-Gg: AZFdTZfxRCBFwWiKaKh1y1A7wwXUviaeuFseCPz1kadAiyK88y/QK2keXi2eSTHXbm1
	NNJYy8r3WNK1hwmWRSOhVr0ajUcnx6BTNb6Zy6K3pBnsoQl9TieSJB0Sl/5Xo1DUueP2hG6e/rR
	D/Zmi0CoTI5w5mfqQGkRwXxbqtC/fr0STIAndH9YKK6g4X/vyK3l3W+Q3BzZqOQlc0BKH9DcTlY
	BUO1kcWGdsheVbN5c0VDfUDIlOoA6au5z5KplP2t94S2rvJibnsaPpJDl4z3fN++LWWeGSiyHWR
	amN9hZWOsa4uCZLB1+B2ul0Y2Ezska5x2sq+RwU4UAnd7VIcwnCiczTSxBzWANKHa0KBqrzDGnh
	6OQvm2JSmvUVfxixDHLR/zYORHU9H6YgGeC6l43mhuYdl3x8PVI3eKmcRnEvY/jD6f0pf0JBMzC
	6j5IM/br7q5smjEP5dFlknovBx5sacNw3L/xMKUAZ4mgaBIdVQWwKH4BH2rLd9dYL2m9pkV9rzE
	0IcXptTDLyC3z6swVQAi+72RlQWUjDOkm7zbNFBq2nD1demiSoubwbiqAAJv12iZNPyvGinKy1C
	x/PjvpC6edKpZYNb5CYU4zAf6eHDXj1qGi1AKU1njG6NSketJp4a0cKWDwWPvO0NY6v8UBXA7NB
	+
X-Received: by 2002:a17:907:8908:b0:c55:410f:73a1 with SMTP id a640c23a62f3a-c56bfbc6ac1mr225244566b.14.1797608720390;
        Fri, 18 Dec 2026 07:45:20 -0800 (PST)
Received: from lfs508-Zenbook (iitdrt.iitd.pan.wroc.pl. [156.17.90.253])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c1cf8386sm62549066b.60.2026.12.18.07.45.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:45:19 -0800 (PST)
From: =?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>
Cc: Ahmed Yaseen <yaseen@ghoul.dev>,
	Corentin Chary <corentin.chary@gmail.com>,
	"Luke D. Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
Subject: [PATCH 2/2] platform/asus: asus-nb-wmi: Map hibernate request event 0x6D to KEY_SLEEP
Date: Fri, 18 Dec 2026 16:44:56 +0100
Message-ID: <20261218154456.1745097-3-lsobala1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218154456.1745097-1-lsobala1@gmail.com>
References: <20261218154456.1745097-1-lsobala1@gmail.com>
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

On the ASUS Zenbook S 14 (UX5406SA), the embedded controller switches
the laptop off when the lid is closed and the CPU stays at or above
75 C (70 C in the silent profile) for about five minutes. Two minutes
in, the firmware sends ATK event 0x6D as a warning. The DSDT sends the
same event on battery over-temperature and on a temperature sensor
alert. ASUS's Windows service handles 0x6D as "Request Hibernate".

asus-nb-wmi has no entry for 0x6D, so Linux only logs "Unknown key
code 0x6d" and keeps running. If the desktop does nothing on lid
close, as is common on AC power, the power is cut three minutes later.
That happened to me. The event was logged about 2 min after the lid was
closed, and afterwards the EC reported its lid-closed overheat code
(0xB3) as the reason for the shutdown.

Map 0x6D to KEY_SLEEP, as asus-laptop already does, so that userspace
suspends the laptop. Suspend is enough to stop the heat and, unlike
hibernation, does not depend on swap being set up.

An AI coding assistant (Claude Code, Claude Opus 5.5) did most of the
firmware analysis (EC firmware, DSDT, and a decompile of the ASUS
service) and wrote the change. I reviewed it and tested it on the
UX5406SA (BIOS 309): injecting the event through the ACPI debugger
logged "Unknown key code 0x6d" without the patch. With it,
systemd-logind reports "Suspend key pressed short." and the laptop
suspends.

Signed-off-by: Łukasz Sobala <lsobala1@gmail.com>
---
 drivers/platform/asus/asus-nb-wmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/asus/asus-nb-wmi.c b/drivers/platform/asus/asus-nb-wmi.c
index 756e3ab23d3a..cdbb4c0fbd17 100644
--- a/drivers/platform/asus/asus-nb-wmi.c
+++ b/drivers/platform/asus/asus-nb-wmi.c
@@ -685,6 +685,7 @@ static const struct key_entry asus_nb_wmi_keymap[] = {
 	{ KE_KEY, 0x66, { KEY_SWITCHVIDEOMODE } }, /* SDSP CRT + TV */
 	{ KE_KEY, 0x67, { KEY_SWITCHVIDEOMODE } }, /* SDSP LCD + CRT + TV */
 	{ KE_KEY, 0x6B, { KEY_TOUCHPAD_TOGGLE } },
+	{ KE_KEY, 0x6D, { KEY_SLEEP } }, /* Hibernate request, e.g. hot with lid closed */
 	{ KE_IGNORE, 0x6E, },  /* Low Battery notification */
 	{ KE_KEY, 0x71, { KEY_F13 } }, /* General-purpose button */
 	{ KE_IGNORE, 0x79, },  /* Charger type dectection notification */
-- 
2.53.0

