Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797121679;
	b=PKV1fJZmNaa5BF8ZsaUv0M1niRRlkXiwT3oV41AlIv/LSGB47Gbi3lGnTCZJahiHD/Xs
	 THP1MeM3txIXvLU4R9vnQKN1iAHzmWvTep9kSOLpo7vsbXvETdKwrpwPlKcUe1rRv3Vkk
	 b9etuE4S2nBEqzqiiz1tDDfG2XemkDyAEzDgLQ9Y7YtV+Yjevs9TOneJ4lFI6m4BkfYDZ
	 SRoW+Fxxzo+uWr9O4kwY92Xa6sIVYJP6iFQkiYn+AZpiVY5DaSItD4/oFj0NgGRY6Na4S
	 843XTkWuK65QbkEfsqpofJ3XaHpr+5e8DkghCa3Gj2N44HNlkRP0JokiR+x/2vVmd3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KMDjxTHvNRFSfRP431XclU2cxeGemJBJgaMADtT9BLo=;
	b=zBPlYlcFNdqBjqSRnjXusjWcFefbsDjJefMVApMjRZz8ECJGypil4F4uo2K9ON+KAHoN
	 fGQl+ECFkB3iKiBiU7FLcF76Kg0wLTYyW6i46BvNnuWkyTgH217jKQ822yyvzyecDRpBl
	 Ptux1wyBvlD7PZhfALfGgZwhsJUz261BF/ASy+s38HqrKy0fnt2j16pRvrADwSOV3P4pl
	 qQHpip2+mwbJHCL/qE8UU4F1oz1NlWVlU6ZoQRLDo9WVbWxTIYHx+6GL6XFdRd+xI4hrQ
	 57wKx+XKmsZ5CWV3nwjI/Q3IZCLX41XvW0zavOqHIfYMBa3sKBBWNn+H+3RjaHJdlRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pegtcRE0;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B79B606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 00:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B79B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pegtcRE0
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386c336eab8so1931336eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797121678; x=1797726478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KMDjxTHvNRFSfRP431XclU2cxeGemJBJgaMADtT9BLo=;
        b=pegtcRE0RXyIkbu8uZg6flfFSR11WJ5mT7MOX4kXxmXoFBTehETB8x2z2K5nTjHFjJ
         jQg/xzi+F04nKRwVFv2XeqzFdVniu/gegVv+ltyxNkIFYSRCH4OEarjTpVTwch9vwPEF
         jvUtihnsZobPkodeLOTzR/NtFyZb42YvRxxrP6XlOV3h2HglnTjpy4hxOcmRDkKx5zbv
         T6iKqjwq/fIN0cOltiGVDWg2Nb3QlcwSVvyjymNpSzxHrXfQB1rsBGz7wssjRmrxN/WZ
         1Dh+p2BYWDjsXvncqKV1Wtqt5wUgjEnxu9Upm5VCGDbwhFQP5WlUcFcI3SXeG0Gpy5lg
         lpjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797121678; x=1797726478;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KMDjxTHvNRFSfRP431XclU2cxeGemJBJgaMADtT9BLo=;
        b=IM0tgvNricj4epbrfJvaXMJe6mX5ZaX02C4PbJR9FHt/UPaY9ubUtiLlwaBMyGPXx0
         /liYALt2W9RJ2dzBxuLtn3nDPbhWvq+/nefIaIAejcfBmNqdQiYqWWZz6A2qPvJTEV9n
         93THijzlHqDGq9bk/3d29f8t3SpbaJkcL5SOoSB+qcFk2Z60ofY1TdQxN6RYSSl5zv7m
         G0XYfKGszdBoiy/VyCvyLYNZFYy2tnMU5YsLR8tAj8G0zpNK9uQr38szwiXi+YmEpf4W
         JfFH16ibYyN2LcMkMWIPS6sPv6fyzxxN1dETblrOxwPigw2xXXSl9svAmfxmdJVpRQQJ
         J9cQ==
X-Forwarded-Encrypted: i=1; AL+hErHngVnLBC/AUcGu/Z+vmbGORpgYDB2nMnk7RXDFNBlQDC2IGLxq9YOm2dVOlwM1n6CvrrorkHBM/ezk/jU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiuIrah6BCnyhJJkkLexnp3Pi91VBtt00Iv01D/DDtZ8jayQvV
	q1aTyBkbOTG5Bbvacpm9dwbuIy0RcGqzZhvcBzx6ambXHYORkloGRjZi
X-Gm-Gg: AZFdTZcspNTLb1Fbid/npYZXz1zi3SDeP8beaDYDCP9raYduI9ADr45ZBzEqVFcVzVd
	aNkiuDH38Zoli/zfA/MdW2cuYYQIwt4f/VYdFkZr74ev+eV5Utx9dlIWKiqWLOawOXNrJSigyn3
	2n+Gy49B2JvUvUA2+cvmD0bPDmsV/n8wJsRtjnziB+oWj6fyifS2R7Gjv/4NkC7RPRQngrOwUTG
	QmFX1rntOr0IZfsyO2rEpxvu5fjsnOjHNc9hm9iPO38PVwREzdDeIunARIA8Sl37WtlxJfP/vZf
	r+7/0c+msMG+hQs7btHabXpIGnDcfXgqCpKT97X6j48SHZhsI9NWnUKUUkkhtEjVG8riL2vmVQf
	i0LAOf+tEqmhSkxlrLQs18jYxlV4HsOZVS0cwI60coa5StyZ4o069OY0WYcR0w5ztS2Cy+cIeMX
	l0HvCdKiK6mnLmfNCpg6QnsAOkNkcE1gByE5ilxXdkwI0JgyENz54FRSgjR5B6FQT1dyAvmaKat
	k5oZXlo1NpTQH7eq2d/xGhW9+SbTogUk3o/oyuOeJF7XzCFs/R2BGq74BXrNBGos6xGdfD0ndMn
	nWSA0hSpkcMgtgmgPmYGytrxqKi+Q1rOKHsJTBsr1n0vxES46qq9ozj/cdXGjK1UQ/4HI4bMFf9
	Y2R/8YUFnuyPJkUDfqSPAy8ZgY/D1wboZuGSSZVV+1/y1tccNwdzlMKThJrLtJaLalg/irCshBQ
	NUiuVPvspmVj7KoYhhTVQARaD2xlZojKOd/zvDek1nruU=
X-Received: by 2002:a05:7300:190c:b0:385:5ea7:73f with SMTP id 5a478bee46e88-389f4c1c5b2mr4117297eec.7.1797121678373;
        Sat, 12 Dec 2026 16:27:58 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.237])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm21718935eec.14.2026.12.12.16.27.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:27:57 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Ivan Mikhaylov <fr0st61te@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH v2] iio: proximity: vcnl3020: reject invalid threshold values
Date: Sun, 13 Dec 2026 05:57:47 +0530
Message-ID: <20261213002750.224928-1-kapoorarnav43@gmail.com>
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

vcnl3020_write_event() passes the threshold straight to cpu_to_be16(),
which keeps only the low 16 bits. Writing 65536 sets the threshold to
0, 70000 sets it to 4464 and -1 sets it to 65535, and the write still
succeeds. The truncation is the same on 32-bit and 64-bit.

It also ignores val2, so a fractional write such as 100.5 is stored as
100 and -0.5 is taken as 0, although the threshold is read back as an
integer.

Return -EINVAL for values outside the 16-bit range of the threshold
registers and for fractional values.

Fixes: 3363fbbe19e5 ("iio: proximity: vcnl3020: add periodic mode")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
v2:
- Also reject fractional values (val2 != 0), as Jonathan suggested
  after Sashiko flagged it; subject reworded to match.

v1: https://lore.kernel.org/all/20261212214501.20923-1-kapoorarnav43@gmail.com/

Compile-tested only (W=1, checkpatch --strict clean); I don't have
VCNL3020 hardware.

 drivers/iio/proximity/vcnl3020.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/proximity/vcnl3020.c b/drivers/iio/proximity/vcnl3020.c
index 768870127ff8..57412f9c6d8a 100644
--- a/drivers/iio/proximity/vcnl3020.c
+++ b/drivers/iio/proximity/vcnl3020.c
@@ -10,6 +10,7 @@
 #include <linux/delay.h>
 #include <linux/regmap.h>
 #include <linux/interrupt.h>
+#include <linux/limits.h>
 
 #include <linux/iio/iio.h>
 #include <linux/iio/events.h>
@@ -330,6 +331,9 @@ static int vcnl3020_write_event(struct iio_dev *indio_dev,
 	int rc;
 	struct vcnl3020_data *data = iio_priv(indio_dev);
 
+	if (val < 0 || val > U16_MAX || val2 != 0)
+		return -EINVAL;
+
 	mutex_lock(&data->lock);
 
 	switch (info) {

base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
-- 
2.53.0

