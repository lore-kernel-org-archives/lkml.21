Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338040;
	b=OJ4iXHsVVjCQTFi9XyMZOwkpuX8krCYwz+8a35q3g9G00cYOQSLjLuFGDpJfP8cnTYJK
	 cFi4M+JhnUd0Agn4M+5TCSoKWYfYRT69FSsqjutISuKPEE+LIaP3MI0fPDkUwwnZ0wHM6
	 nJjzMm9lNuLYnN07wme90zzM1O8h4IwElCnIfaZi9V5QKq/fWOTB3+xplDLmBAoLDR3bY
	 zU5H3NQ7GO/M1DTZt5zpq7UFd2qvKBjZz/5TlBgU/OE9P73/WVznvcPSiY+Y9KRJRDAMb
	 pz2t23km1b+c9Yqqb5hLsGg7UrgAFIytlurViFs8kJU0gJ6mqLyZBrpjVFviZQ+YAXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338040;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CW6KdBM8ewlcF1hlKaT/2jH+6UoZzRo2C/yhIGs6imE=;
	b=2DACyV8WpKoNMFlb1sjvAsa88y4ZrngLOHVTuANGzLCbp7WVlcExRHhxL7Kdo4NzgZ5i
	 Dzr0C1HDXn1IOuNe10Y93i8RozdgzhQGHOALR2TvyDFZ14Fxy5aeXuWQrKvodQuwt27DU
	 FNY4MHFBuec52651tf2wvGCNtr8xfy80de/uMSSZFO8rYN/0QsKs3+hKTSud8FB7WImXM
	 q2KGtBi2N1SQih/ss/fdJIm9Ft7Oz/a9sq4l/ORu8rkwZNXcUMzgNj5WLm+yfssM5vjYQ
	 Y2iOL6UYcQfNa9zv++JU6oH2LVf0m7RBksldH9pkAfle1iKIrzcrDCCwADuPbOtFQGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=APRGQch5;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66EBE606A329
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66EBE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=APRGQch5
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 9AC843F86D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:33:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797338032;
	bh=CW6KdBM8ewlcF1hlKaT/2jH+6UoZzRo2C/yhIGs6imE=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=APRGQch5O2rapKHRZHAAoEJEz4iVcqT+8JzHKUxOT7GISSAgy4NTqiXKYMamu1Hb7
	 USttGbdtE8ZdijQDzK60vgwkrt9fOTf0W9LwB9XEa505o/R6YKgm1oF8eXzTjsC8qK
	 ZlDMOEYjwt/aPbGO5v8k9l2ix2/RWPvfa/9pJuR4iWXKz/FvhG0Ix1q5nOv1Gi9rjs
	 iHqSP7gfpBQ1Dle6Y7d5K9Ls5Lc2MvJw3HD+SHQhkT7VWQbAH256S3Im3E2rUtLgh1
	 r9qGt3sl6pNo0zZ7G3tGdXBJXINYeokB2Xuz5USQaN9vGIWWnYih0qt3J0vLRe3524
	 ns+7lqEn7qPuBD2v2BIXvvNb3hqzUTd129VClE7IjJQroLLpLbzr5AEoJSuD4s2fS0
	 Eghp+8xk2MxwInyUe3dU6iLurn3IXSUstPtcKVZ3apIPxZOrVAEShnVMt3vYmHp2W9
	 WQjFYcvC8ExZWbXdFp1EZlsyPPqIsWY/OzXCAXgIEyU0tR6YdBXoqDdXcQPvFzJi/S
	 Dtpxj7xgvT2MC/4oZPzk95QX0KWGT51j3s76XwDh990GKB7O0HFK9Gn9obiOJb6WO3
	 YXyjrMU1OI6QHyrw3CQWGwkapMSEiZMQNQxu5KfMPMWhwQy2K0uz5iDdYLdQgGGfYB
	 culiPvcUADplkQ8Dzj0t5DLU=
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b574438300so928909a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:33:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338031; x=1797942831;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CW6KdBM8ewlcF1hlKaT/2jH+6UoZzRo2C/yhIGs6imE=;
        b=t60YBbqRTwxEMiDDp8MC8WJEGNQlQpjWS7XoSJuBIU5BDOF4zNvcOeDJuU6DmyPvLS
         JslHXn0+Sky67gsA+cHDZtWyi3cbdu+Yj/3NIcVymb2oih4qwjzQyjO2NJkv7kNn9lbE
         QKPZMQQcMt1CR22klnO6cjP08CHssl+tyczAPRiF1ImwmWU8gFfoivOoiD/jKz1D2g/H
         DJN+XUCgLocPVayVhKwoiNa1h+fGsNSXfl56//NXn9YQn063dw1wYzC+EXff5M7ZQDLG
         DgcI34ed+E+eTSrou2PMcSIHLyvRyv/0NhDlNxPJw4QVN/UY1I/vrScpAIkxnMkj+vXa
         q9dA==
X-Forwarded-Encrypted: i=1; AL+hErHS43kk5eYxBBelPFab3kDjt+Uuu2/hepJYeh7cj5F3HK/zoWI9Hcjh+dV6tSOXGY6wseSwtAdP/fpIgFs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4mPKMy+Lg2ZHiR2R/BkzcnvrHcAy2bwYkAoHkDTmyVVlWk/XK
	5jNao1YQczLeAD/yAwiC/O6+PsB3TK4Uj6JXyA7gX6N+VSFrC+L41JOL8N/4y5p6wxzeplIPDGV
	Vtd/Ii2K+dQD/IH72qYmlFxBNiDyJ5UIpyWROgU+lvlOTISGArkQDTgIxEEJbFPOYLSjFlY4Cji
	KOvkTaaQ==
X-Gm-Gg: AZFdTZdV8nwXwoqGWvj2DDjHvNmJGtzJD2P+V1ZPVIO0TPh7b/IxTgN71q5iMvhU4WT
	auc6X4T3iSilDGsUIilgcs9rC4vr0YMU8tlDL1JkDrK2VFEfXjLEMOfs6Egj1FD9kx8b1gVwFOr
	/d5bRcY62xqv9KOvxebztCa5BMWOkY5tSiKIZGzDUluE5xHmPN5Sbkitpt2Ku3bSe9MSJJE2XVH
	2RuAtZpDG02rTswd31S50ILcIkA2Xzb8Y0GF8y3HzPDWPJNuWmiTBg1MVc4cIEZ/y+O/xXbCQYm
	8k4NKxPS1n5sKkZ8/KWJoFtdIeKELQzXdwHXj/3GP9d3CjuN3Mn/4cpOY804uUZigCiHGtoXbqz
	1niXf/WVWZ2rjsOlzEYZGnK9C/b6P697ZluPst7RZiDWU+hx8sv/0jc5+Nk0LCqNWX8hwGw==
X-Received: by 2002:a17:90b:44:b0:3b8:b7c8:a863 with SMTP id 98e67ed59e1d1-3b93135911fmr1950895a91.53.1797338030748;
        Tue, 15 Dec 2026 04:33:50 -0800 (PST)
X-Received: by 2002:a17:90b:44:b0:3b8:b7c8:a863 with SMTP id 98e67ed59e1d1-3b93135911fmr1950874a91.53.1797338030302;
        Tue, 15 Dec 2026 04:33:50 -0800 (PST)
Received: from ZBook.gateway ([123.208.39.53])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba5881sm3976608a91.10.2026.12.15.04.33.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:33:50 -0800 (PST)
From: Changwei Zou <changwei.zou@canonical.com>
To: alexandre.belloni@bootlin.com
Cc: linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	nmydeen@mvista.com,
	cminyard@mvista.com,
	changwei.zou@canonical.com,
	stable@vger.kernel.org
Subject: [PATCH v1] rtc: m41t80: Fix the time written when kickstarting the oscillator
Date: Tue, 15 Dec 2026 23:33:42 +1100
Message-ID: <20261215123342.120479-1-changwei.zou@canonical.com>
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

When the OF (oscillator failure) flag is set, setting the time on an
M41T8x gives a wrong result. To reproduce, on an M41T83 with no backup
battery (here rtc1), remove power long enough for the oscillator to
stop, then boot. At boot, the driver reports "Oscillator failure",
which means OF is set. Then set the time, check that the driver took
the OF path, and read the time back:

  $ hwclock --set --date '2026-12-14 12:00:30' -f /dev/rtc1
  $ dmesg | grep -o 'OF bit.*'
  OF bit is still set, kickstarting clock.
  $ hwclock -r -f /dev/rtc1
  2026-12-14 12:00:18.237742+00:00

Why 12:00:18:

On the M41T8x, the seconds register (0x01) holds two things:

  - bit 7:    ST (Stop). 1 stops the oscillator, 0 lets it run.
  - bits 0-6: the seconds, in BCD: each hex digit is one decimal
              digit, e.g. 0x30 = 30 seconds, 0x14 = 14 seconds.

Because they share one register, every write that changes ST also
writes the seconds.

When OF is set, m41t80_rtc_set_time() does:

  time += 4;                   /* add 4 s to the given time     */
  write time registers;        /* RTC = given time + 4 s        */
  write(SEC, 0x80);            /* ST=1, oscillator stopped      */
  write(SEC, flags & ~0x80);   /* ST=0, seconds = flags         */
  msleep(4000);                /* oscillator runs for 4 s       */
  write(FLAGS, flags & ~OF);   /* clear OF                      */

Step by step:

  1. The driver adds 4 s to the time it is given, assuming the clock
     will not count during the 4 s sleep, and writes it to the time
     registers.
  2. To restart the oscillator, it sets ST and then clears it. The
     write that clears ST uses flags, the value of the Flags register
     (0x0f), not the seconds.
  3. With no backup battery, the Flags register holds OF (0x04) and
     BL (battery low, 0x10): 0x04 | 0x10 = 0x14. Reading it after
     boot, before the time is set, confirms this:

       $ i2cget -f -y 2 0x68 0x0f
       0x14

     So the seconds register gets 0x14, which in BCD is 14 seconds.
     The time is now 12:00:14: the seconds that were written in
     step 1 are lost.
  4. The oscillator is running again, and the driver sleeps 4 s.
     By the time it is read back, 12:00:14 has become 12:00:18.

With a good backup battery the oscillator keeps running across power
cycles, OF stays clear and this path is not taken. It is still hit
whenever OF is set: when the time is first set on a new board, or after
the battery was missing, flat or replaced. Without a backup battery it
is hit after every power cycle.

Fix:

  - Don't add 4 s to the time.
  - In the write that clears ST, write the seconds that were written
    to the time registers instead of the Flags value:

      write(SEC, buf[SEC] & ~0x80);  /* ST=0, seconds kept */

With the fix, the same test, with OF set, gives:

  $ hwclock --set --date '2026-12-14 12:00:30' -f /dev/rtc1
  $ dmesg | grep -o 'OF bit.*'
  OF bit is still set, kickstarting clock.
  $ hwclock -r -f /dev/rtc1
  2026-12-14 12:00:35.225771+00:00

This is the expected result: the time read back has advanced by the
time hwclock --set took, about 5 s (time(1) measured 5.1 s in a
separate run). This also shows that the clock counts during the 4 s
sleep, so the 4 s compensation is not needed.

Fixes: 1a7ed2fffbe3 ("rtc: m41t80: kickstart ocillator upon failure")
Cc: stable@vger.kernel.org
Signed-off-by: Changwei Zou <changwei.zou@canonical.com>
---
 drivers/rtc/rtc-m41t80.c | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/drivers/rtc/rtc-m41t80.c b/drivers/rtc/rtc-m41t80.c
index cfab27aaa518..24bf9e87ff74 100644
--- a/drivers/rtc/rtc-m41t80.c
+++ b/drivers/rtc/rtc-m41t80.c
@@ -229,16 +229,10 @@ static int m41t80_rtc_set_time(struct device *dev, struct rtc_time *in_tm)
 	struct rtc_time tm = *in_tm;
 	unsigned char buf[8];
 	int err, flags;
-	time64_t time = 0;
 
 	flags = i2c_smbus_read_byte_data(client, M41T80_REG_FLAGS);
 	if (flags < 0)
 		return flags;
-	if (flags & M41T80_FLAGS_OF) {
-		/* add 4sec of oscillator stablize time otherwise we are behind 4sec */
-		time = rtc_tm_to_time64(&tm);
-		rtc_time64_to_tm(time + 4, &tm);
-	}
 	buf[M41T80_REG_SSEC] = 0;
 	buf[M41T80_REG_SEC] = bin2bcd(tm.tm_sec);
 	buf[M41T80_REG_MIN] = bin2bcd(tm.tm_min);
@@ -273,7 +267,8 @@ static int m41t80_rtc_set_time(struct device *dev, struct rtc_time *in_tm)
 			dev_dbg(&client->dev, "Can't set ST bit\n");
 			return err;
 		}
-		err = i2c_smbus_write_byte_data(client, M41T80_REG_SEC, flags & ~M41T80_SEC_ST);
+		err = i2c_smbus_write_byte_data(client, M41T80_REG_SEC,
+						buf[M41T80_REG_SEC] & ~M41T80_SEC_ST);
 		if (err < 0) {
 			dev_dbg(&client->dev, "Can't clear ST bit\n");
 			return err;
-- 
2.53.0

