Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797111911;
	b=q56hcTBEBg87pwqceZRHSPwj7tMrmITcqwAYMMafDqUJT7DQTvcWsqRMy459DBnFZCjT
	 HrzHVt9KIWRHsPVI+F2NwneuU85jiItsHy2nsqSmCX0jwV9SVktp4bZwSstw6crJ1kCY9
	 jLLGCrI/xSxG8zifSKpQnpHb4Y8Qo3C2yHF96iRIaP7gQBT2EZAg6MwTszn7DotaSBjDg
	 CJUOpY9GLnuCsLlYaKiGlGLm0PnmksWD83WoOfVohTPPAWC29TtZWmnwEm+7SvqITgAfe
	 2j5jVAD17Ahw+0yx+uJ069JurwyMlT3TojJgomcTw+/W++Yon/WUrWeRWBSRAXu/rPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HsLqrR5hX9/mIMiNvSZ97n3iQWq1/JK9MT1uDtDT9lU=;
	b=01jSQPlirqsvi8KD+pGtS/lyPBAdv4Kyrb/gXzYOk6k0ycQXgtSdy5YFumWGw1r3W3oY
	 eplAz8Vjo6iRcAHolJemWu1Lz3psVemkAZFF5L8dpk5b9fM6GSrnhpWpJz5X15MZSelHU
	 Xwk66lGX3bX5W5LaLOg0Vt02XXK2/okYQ6sFxBBdGTn/N4gv1nhbEnpC1nnV0+w4IMxIX
	 L+jIeJWPlIoa6TVQG6t+FZguNJpvJdE3F1TBZ2MUdVLp1nahpMdh9en318tVP72/tFFG3
	 A1c6m7HvkIelXmnmPYRw6/n0rtho+ijyf33LZBWDbK3aTf+AB0ASfq3n/G6NnKqXZUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XdLA6xwM;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14BF8606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:45:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14BF8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XdLA6xwM
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5df1f13so1437668c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 13:45:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797111910; x=1797716710; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HsLqrR5hX9/mIMiNvSZ97n3iQWq1/JK9MT1uDtDT9lU=;
        b=XdLA6xwMkisHIgZzFI3k20gGg/E+hwXZ+9VPyH9t0HeS3m9xZNKKaVZNVn5CNECgrd
         HqTJTrVdjKiUdLQRNmsC+zY9ojfeOholSX89QlasyL0jF8KPeRp2jjpD0Ialpkt1gEpk
         00+c+8QvkXLFYBgjJmSS/6BQx+ARQlXn/GtoxsDvYIUKQbtfGh2EjYIMRrjsTMU32JNb
         BIkyV7uh7ThPFtIiKwBO9Z73gnZafvXLnvVIyISECKQvj2natg2lmKezCr4ellrGFwA+
         dkVqtRk9nRJzOGE4yzauFr8ypMVNGTyHNFfXOE2gYYoTGsg4o3JFfM9oyRmdVomqsalL
         SoCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797111910; x=1797716710;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HsLqrR5hX9/mIMiNvSZ97n3iQWq1/JK9MT1uDtDT9lU=;
        b=jJujQ3jgxe551MAY7QizZcIe6G3kAeTlQ4LEQhTJBb2WT5OU1Jt1F+Mn7tgqWi0yE+
         +Q2x3itjvaoyoiE/x9Oegk73m/p1MB7c7JmQGSsm26y5ODu3BLv4oXeAggrS+/RfRHy/
         qSUIV1bUTQ9fn+ntrHfbtFM35tHog0JlHECEhAITAzMW5Z6AK4IbT+tfSnkwcJoibRZ2
         w45/Yb4MfHuDaaRUvln56w/eTX4DWoXBVTi9JJWuZ0OzINYf0yOQYyw8rn8gJC+IMGIH
         jZ1pBylSy+eVma69h7i+KEOev+Cnx87BQKgFGuwlMuKiW6m4LRtU85/s6TF4Ohw+0R01
         tJkQ==
X-Forwarded-Encrypted: i=1; AL+hErHUpWTrlZtpT/c6SKLi2CR/y+WKJRG1P5QBCgMLpe7PtIBMUJXCjE5wW6mQnr9r+mhnj8CYnCcQgJTaGMI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HGflXUjxbixy1b1FO1ha0jvY1ldIJcc++vrG4WZYmXcBtRJui
	mrClm4QV0ztRrai3o7GktS+rgjYRBdtE3je0g1dfQWMZ+wVfwFSPAwId
X-Gm-Gg: AZFdTZdjfeKxK4TcDXmdvKoKUwbQT10UlYKnWKJ+Gf/KjWP20HW/ztWRP0AxQC9TbiG
	aRfTOb2/tla7V8Kko2Ma7VML4wy0el63b1lnoQ7kdx/NF9vvrMW5CRNYREJVOzf397zXUW+kLaM
	45kZKpmnCl/qrF6tIKzl1wqDkdww32Q7TUF8sHZt/LIHC/rWmTyDIXV+jfyj44p2b1wklCnewAs
	zVYhl+GfuFJmUaKkQeLuwXoKSY6fmha0NURpQ2ksEeZUtA2otRBU9Ta2Surj/LLGMM9yUOpx3mA
	52DSiJmetcb5p/5HJ+3EagvNveNnj9UJigs7ywWUOb8sGWKrMKYkw5u5AeM3HWhPS+XiTTy2R6o
	Tmwu6e7qJVQQfwOdBj5QWeNwKgP6RWNZhIQdVe/wk+RM7dku+spXJXYTV0DDfZG9umBx1rAuL1q
	t9Rcu3T0xOriQkK9zsNX1NOh63z6P/edk5g/QuHvyFNA5LXDj1kZ4/SGVKPokn9P6I/NiJIP93j
	nOQtAG+Dpd+ojH05The//f1YpBc0yvB1d4d9+xe2B32V783gpw7EODdccEyipaf9Uv9+M9PkRtW
	jq+wBjFp0AoVWsL2TdvVB4VtrmB1pxXmt4QgT7suLBjwcDAcE95cFMK48Cv+3KzHGgLsfNYuB1Z
	suL7lvRLxa4PjA1B3wwiTHZFVWb4w9ilYQxZWWX9fkC9FVatv3qKiWEmD+9TRian//peC1OB+eL
	CJqZMpRwxyBI1iDxnOx6ceCo+tr43wEXU3CTSsMh5x4Q==
X-Received: by 2002:a05:701a:cc09:20b0:1b3:beea:eee5 with SMTP id a92af1059eb24-1b621ab1909mr1759989c88.1.1797111910020;
        Sat, 12 Dec 2026 13:45:10 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.237])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62db581e7sm1325804c88.11.2026.12.12.13.45.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 13:45:09 -0800 (PST)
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
Subject: [PATCH] iio: proximity: vcnl3020: reject out-of-range threshold values
Date: Sun, 13 Dec 2026 03:14:59 +0530
Message-ID: <20261212214501.20923-1-kapoorarnav43@gmail.com>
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

Return -EINVAL for values outside the 16-bit range of the threshold
registers.

Fixes: 3363fbbe19e5 ("iio: proximity: vcnl3020: add periodic mode")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
Compile-tested only (W=1, checkpatch --strict clean); I don't have
VCNL3020 hardware.

 drivers/iio/proximity/vcnl3020.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/proximity/vcnl3020.c b/drivers/iio/proximity/vcnl3020.c
index 768870127ff8..8cdea357e1da 100644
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
 
+	if (val < 0 || val > U16_MAX)
+		return -EINVAL;
+
 	mutex_lock(&data->lock);
 
 	switch (info) {

base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
-- 
2.53.0

