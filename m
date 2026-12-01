Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133015;
	b=m6eTLlQfiU1jruKsQErlOoPGXT8NGbmkXboOQXsXXg++emfRU2Fmc2IRooh07N5IoiA7
	 pox7WG4w6Klo16A9ETUpk1W9momrKLnNjmR7pTshQmI79l/IgRUoPx+JqwCIUTDCBlTT+
	 5GDSCl/Ksx85oX+o2qc/ITSHUeCI71G49PAdlEOEC1paCDpyJ9f7FbdzxKOzLP+hkVP15
	 kyNWhwd15AR+r8Gb8oXG91P+CIGm2dGOTXYOhxLhSX/OqY/diRj/CEHez6cq+DuWLr0TB
	 Y5uQg1HOzMx9Y2qjbZCV/ZgUqOv1o14B1EmhYyoOP8rjb+KyT9BXTUF02c9v1bTNrCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Pgy/LqViivjz+vBeamFRAxJjrlPLa2NnrUA8TY0Ipuo=;
	b=ixk/1xPSX5+oVD2csqyaI8IdSSV2rwT3DcvSacbwpxE9F8iL8SMnEDW8kY7g1vCWJ9vx
	 k8v2bdKwyBC72QTyY+8Z6thI9LQ945ZjTeclx6UO2skIIY5Y548pqQ3220PHc/nJEowaX
	 pU9eALzGPqhJc7oRrHTOGtbwpegzjts+5AO7qAlHIlduRwrRIk3DJ7Yh/mCAb+yDt59sG
	 Y2i/HiVlDIC+RoLYbDTpqMnPlJmI3J1TVnmm2Gis8fLa6my7l5zHPRbAUD4HTVnuMa5PF
	 CfWs1iXTpvPdVNiukkeI5aaaVAT/gls0TBUMYr5aPBfDIWzEFVi2G6PxiuZDdfNvuIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RV4PCj4D;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F23606A32A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3F23606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RV4PCj4D
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so82535555e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133013; x=1796737813; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pgy/LqViivjz+vBeamFRAxJjrlPLa2NnrUA8TY0Ipuo=;
        b=RV4PCj4DDydmoRF4wfHOC13tcPciegPztjOu9pwDI7gY+np03JqIbP9HVjLNlxt9nr
         xyfhNvvEL0Fiko+K6CQOmTc5d9xgGoJpEvaSpfF0zxsguV13hBeEH398yvikdrfLuJX9
         XSgMJqd6q+Pb7ZwB/DbA2gR6P1db8Fa7nHqAi3JaRGx9m80xwVOPgMF/y55+heFMdk3F
         nl2jeis5jadl6eDQB7IYxoEZGvZs74SpZD/Ile09vuKLsHsQGNFrUoZszc5XFIqNEfcd
         0mOErTaoB0S+LvzrFzkCF+Gr7XiRWNE/omVfSQ16TwJ1+3bPgXpeQUrlWnChdlpPRCY7
         V2FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133013; x=1796737813;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pgy/LqViivjz+vBeamFRAxJjrlPLa2NnrUA8TY0Ipuo=;
        b=qKJ/ocfnMrajj2fTjT/JGdeCCH3Acqww66QZYzk5fs/hHnByW9jdj10fP+c2Al6ynA
         XxwpHq7Qqu6ea+tJ72wzolNiLGFZihS3Gg0s2JDZINkoAwqHvPlYKZ94UqXTbFfRS/it
         vv9Y4yd82T2egLXqv9PRKwyVhtctX2jd0uIImsNw4ZY4KWcZ/Vf7wpB6XF6SgJc5nddh
         pqaUlSOOPgJyBsO4uwDgwzFEZhrj/hYFnaiuTh9R7ozaBMnUFWHlInC9YPMfuRE7Q9sA
         sI8WvV4dZFIXFdv30VUn3Z5SoMRLB3RwNiB7zzet6cr8xZ0BpGAmIUGqbhBF1cBjs8kD
         jemQ==
X-Gm-Message-State: APuU4Z89ne+1m41YheFDPV91C5Zuk9P13A1i41oJdeQMdW42rz3a03Sb
	TyNhiBFASEjGF5XtgiVHUZ0HHYVLluLHYymLTGXWi5QwB9CKlJW0CAY6
X-Gm-Gg: AZFdTZdQ8aTgIlcPiqXi3RI6jmyILU7KT3FDOjNabRDzpknb3Lf57J+eNXMge494W8O
	pBMEXucOEeYtQAoUrslDnDwqEpo+CT8anXlvWNUOI9gU+JnpNjEJ/VqNUGzE+FcxvZQCRb9UZLV
	ESCF1vo0GJSB92cIlJ4B7QOfDCn9X5feaqS/T4VsrucpVBw+7rmXxvI7cFMjLAgRZyxrNbWpPrA
	pjwn8aS/7Fo5gE+/05CVNBmfPDFzf16/1rFpxve3N2Bn48hNwDmx1H45Hd1iIn1qpe6m0HmW+tU
	wZ6fcHB7tUUJC9wepvWjqSD/fUdmr+vVBX0sHVw+jR5MjLQKgrKoC5W/tkJEzB4RXcgJVKc/NhT
	tovvx4CXig/lPkYwVzr7jhJtSWvEVjULvCcirMoF6sb72CBx5ILqqY3gaInyXNgKwwQAou/MUqD
	/alNoJdjFFQT8CW0bvQXC8hvKSwNgk0vHUe2RtcgMpy6F1Qv4QHZT0gI5x4hEu5fG5mMW6S39B3
	5egv99uCVfUB40KweoLBGG4aq7zH+zj/GZSUWFSYRoS8PyWPmpUc4LWKeyKpsIXrJ9LQ1Kq64x/
	b6XxvPFTvegGy7fnW/59w9rmqjOOmeg7ZscnYCcNPEzLVK3IcZK65Y/G4O9SOK5kNPEySW+2OAF
	pPKfgv6KYjy18VWw=
X-Received: by 2002:a05:600c:3b8c:b0:4b7:6c16:7b43 with SMTP id 5b1f17b1804b1-4bb8881d019mr725763685e9.10.1796133013112;
        Tue, 01 Dec 2026 05:50:13 -0800 (PST)
Received: from zeus.unificl3slsbnxe8mz.com (212.71.14.70.adsl.dyn.edpnet.net. [212.71.14.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm861351085e9.2.2026.12.01.05.50.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:50:12 -0800 (PST)
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Tue, 01 Dec 2026 14:49:42 +0100
Subject: [PATCH v6 1/3] soc: bcm2835: raspberrypi-firmware: Add PMIC ADC
 property tag
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-hwmon-da9091-v6-1-3e08054ea066@gmail.com>
References: <20261201-hwmon-da9091-v6-0-3e08054ea066@gmail.com>
In-Reply-To: <20261201-hwmon-da9091-v6-0-3e08054ea066@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Stefan Wahren <wahrenst@gmx.net>, Guenter Roeck <linux@roeck-us.net>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org, 
 linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>, 
 Sander Speetjens <sander.speetjens@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1334;
 i=sander.speetjens@gmail.com; h=from:subject:message-id;
 bh=/iUxca9FTu0bgiQQeq8SBVCAGFP6lu621MvCErbuE0Y=;
 b=owEBbQKS/ZANAwAKAXjNeEUMBchnAcsmYgBrDtCTjuXQYkrdHQI/p22EFTBWgGKTDftpUYN2T
 OQxMafNrjSJAjMEAAEKAB0WIQRWUkqLABoRw+7JUQF4zXhFDAXIZwUCaw7QkwAKCRB4zXhFDAXI
 Z+m0D/4tbCj4pqAWfTiX2/MYZZaqJyG8C+LcHy5by8e8ny2DFVuRh+DlKfZ00dUhM7GBd5iGMeH
 vW0sv0w2VIhWcL00vryyULTkGvm5P+3Ck1KoFSkYugUZBFaLvG+w9YIGZzAgc14tQz0cPbXLufV
 xWGLtXE5Geo34Q35ryTNAfd2W7Y0RR+fMtL0xcxDbOhTfvdrYCI0OM4Kx6IjUpu4jlq7Imq3kuj
 2V/UXJEx3fTM7KGPK8z8uEHEmdYib69ZWr+uHmbyk+k4cOJ37aDf6AelxpGaQNe5jJyV9Rtq3CF
 4mbBIxcED3iZTUzP9uapH4gUGVvCrQdht9UzgmtK7+hEWbc72NfZ01OYwCEDVoIdT0Uf9QTmvSS
 txGANtkgN3BfASintJmkZg0W6He1UzUqOsHk4MQahk7UPrHeNm44LqpAD7MPDnx1ltIyMPF0PCf
 TYtYGPYKcuKEn7YrEWr6I4wnZt6oKn+YShZNi2MMOG+7qPOtotkThY1dov+M8pxcBee9iwiTC5m
 UXgBbrhZJdwUIASiNBNxMY2mFOLq2pPqGn1+ddRjDhPTDGTXYe3zwniPVUSwdN0R5JK/XQXalPS
 na5/sKmIg3tKQCZHxm7uoqYY/1FVe03go0y9ZEaJdlIUMZmHIPxHrPFKipKUGf3/ujPKqXyvPsF
 53UjEB+NXf4uxPQ==
X-Developer-Key: i=sander.speetjens@gmail.com; a=openpgp;
 fpr=56524A8B001A11C3EEC9510178CD78450C05C867

Add RPI_FIRMWARE_GET_PMIC_ADC (0x0003009f) to the firmware property
tag enum.

Recent Raspberry Pi firmware exposes a structured mailbox property
that returns PMIC ADC readings (voltages, currents and temperatures)
in binary form[1]. This is required by the upcoming hwmon driver for the
DA9091 PMIC on Raspberry Pi 5.

[1] https://forums.raspberrypi.com/viewtopic.php?p=2391319
Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
---
 include/soc/bcm2835/raspberrypi-firmware.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/soc/bcm2835/raspberrypi-firmware.h b/include/soc/bcm2835/raspberrypi-firmware.h
index 20141eb2cb67..90d7b66b96e3 100644
--- a/include/soc/bcm2835/raspberrypi-firmware.h
+++ b/include/soc/bcm2835/raspberrypi-firmware.h
@@ -84,6 +84,7 @@ enum rpi_firmware_property_tag {
 	RPI_FIRMWARE_GET_REBOOT_FLAGS =                       0x00030064,
 	RPI_FIRMWARE_NOTIFY_DISPLAY_DONE =                    0x00030066,
 	RPI_FIRMWARE_GET_RTC_REG =                            0x00030087,
+	RPI_FIRMWARE_GET_PMIC_ADC =                           0x0003009f,
 	RPI_FIRMWARE_SET_CLOCK_STATE =                        0x00038001,
 	RPI_FIRMWARE_SET_CLOCK_RATE =                         0x00038002,
 	RPI_FIRMWARE_SET_VOLTAGE =                            0x00038003,

-- 
2.56.1

