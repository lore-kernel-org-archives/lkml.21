Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403354;
	b=SmA6efrJm/T9gjdeIxvBm1PV8MalMuKbV7ZuoiLm1ro18EwAwTeGA+cZVUHBu7iqpF2o
	 P1cfBH6hC2patuGHR9Kr6PqDCToWTEsAPPEgAmcBgZQZ3QSRusAWHacvA/o6zrivHEeeB
	 8AfYQsb0Y/yO8VHtX/LMj9TvPsHhQ5OoR0Szd8zgvljthlQ7AmK0ONOVF4MAm0Icg2mq8
	 Qy6DQvMUHodcclLnXOtVH66vipF8IlJ4vGjUkZM00gveweI0qX3Ks+IjyX4QJRdhAZbiF
	 0fyc4TgoqSYlxvhxdZBjuqT13JxwSvWM7n1r1QaF5QGdKdqjjY2yC1ld1/UfuYkYH2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403354;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=UI0dxVWZJsWG4Jqx+U/A2bnCJCKAIt9TFtGAzyoYJiQ=;
	b=J8RGD400pqhP8bD72PnEWYH6q2uTUxwFdaoKKo9knT7H6j+kC26rE9v7CVE3jWyF6fw/
	 40W3FqSk8eIVPRRw6K1JANhRek0M96FSM8eOyRdrRqeK6gnwa+MZdzjb6WW/RFqGlvV21
	 uQWWzKvyJKHn+2VdkQXIA4gAdQEl7eM5Tpo71Obeu0XOEstDEbv8Y9mx0PUuEgFvRmiK0
	 wHGDS/LsDTw7T5PKowV4GRH7X5YJ0z+umhRL/joV0KyRtI2/A6s//QcLJzQTmUWj3gt2Z
	 w2U/RhvLMZHKoDu1qLsLJ9Q/AD1Pb1VpKYcoiRnaEPczqkcVQ2dK7HbBXDdn/i1rIww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=UaxSBl1f;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50619606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50619606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=UaxSBl1f
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 7C68F3F1BE
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:42:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797403350;
	bh=UI0dxVWZJsWG4Jqx+U/A2bnCJCKAIt9TFtGAzyoYJiQ=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=UaxSBl1f8cOF/Johc2RnMi4DHF/jfvIuFGAnjXe3Nysr98vu7L+7+NcMVRBd6gpIF
	 fJVw7QE9mdg7gRsyNOHHezAt7VSvWfWjU7EmHxdG7a6yp64wQHgv/y41sUyfe96vjo
	 geMQL5La+DJRldKx7wxKi5lh171NXreZnOVHWr86hTvBJGToMm9mvcuRLQ/b2Rd603
	 7YzkAkFeqXQWqJC6wZQRTsXTEizVvRMcNO1/HaafpRMkE2tL4brfXqE1uDPezkiYE6
	 aqTE+VbdIiBWQxlwq6IV0CsVGNaA2XEpodMPqKKv5MSiHk16mwt3/8t/gg2a1Z0xsS
	 qkit5AOawiHawMjJrtw2dkE1xYsphcGrXWJFudadts2xOi9xN9wgABnz0BiuHN/yH7
	 /RZLfb5HRu2Ebx0NSvc594vtXYSNxUAaRL4C1Bf04UPc/SvhaT/5x22vchue/XubB5
	 8InZBWuJfDfbKZNCRgqb7JIoHzFVr5zTnoKvp++2SaihDQf14Q++HV/JCP7uisiYbv
	 u5lTGlbRFPR+rKLpLAS/K822FtSuyE+HkGmaD64djwTQxoY6nv9VeTtfUhf5ztvFBP
	 TPLBJI6Sh7P6gTWqu4MVKMcIyVEsUzpHNeYz7LYJithovfWfYNAyWy0HHX1NKtP6ZN
	 Qs9Khnkuo2NxHkTqhnVJSuo4=
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so1401775a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:42:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403349; x=1798008149;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UI0dxVWZJsWG4Jqx+U/A2bnCJCKAIt9TFtGAzyoYJiQ=;
        b=R/05/OV2PG8fN2HjBebf0j6oxb1+HpfDBGWHC14qFO98SNV9NDruzME2yLQTtQ19gd
         78dDzNUzX181FklGPh6584QUxCD8Oa5IXjSY+h39FT2AXGKZ1VUvEsJ0gUgVvoCITbZe
         9uoWzgLglePEec6YVwuErCL2poVBAZcNWQxY8J+NnkYIAkCeB67CU5puPoKpyuunTQ9k
         uBgK9GledYTztTlfcmy3DtWcKLDCCmOYiEWRFX1yOTI+aXLiPibQPqNj4nkCVbuvYqPR
         Kdzca8Z/gn2uStwhUoBP+AFJMg+TKkYVXwtmLSYL4+eyV1Vh61Ol52wuWc8X/u7AgPXI
         ENpg==
X-Forwarded-Encrypted: i=1; AL+hErEWEVQGea1V5BK6KSlj7NPK4/sLgedXKmBbsb4owSHYy86eD4Rfxqgx4DQYlOtsdSapEKyN86ZDVobgxNs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWs1mbqsKzwCH0teJNlvN+B+QurCzQPuW/mqhTC/hr/Igm6nGg
	698i6NpUq6kzcoxyurJrNdpv1N6mRnXQHD1HXsdRtZoeBRlXnn65aGuWsl8ab8nRWlcuA23XCDl
	ZqqEMhTDu2cEu+LB7LIWd/HAAy6OZEy50n7vUFrZB1QvpAFLF3yQEljPzvI2QRvIsc99w1v26ll
	5W1II+aVvYWj+rng==
X-Gm-Gg: AZFdTZfdMIx/VnlxnIBGjHltJoSKx9TaGhJDQPmucjKRyLSXvz8h+nSuwHfkA01IQQP
	N6uRMh+8XX1wSwxnL188MYy4IwoOwxuw6fQeMd1N8RY7uPjyMCf9fSJVBNn8Juz52JmjaFfod1A
	QJKRxHqO9GNA7lIxG+6WkBtY3dpDzDCJ8nZSpCnWBf17tRVLO22ZfijIlxkOJLVZqHuzcz4kpWX
	waUfaGXp8wM3cwuIqxjnuZRLBCYbr6FsdO8J4f4VG4iqQ44URvYdEDCJ6bjVgrUwgJ0Fz/fkUIU
	19ocmFo6N0yCuIO+TIGlDRzpmIEHjYZ/WH9lBpAl3ihq9ZyF00MPAxZqOBqHzd7TmUhSeOcVCVw
	hC3kiHyjwBmb29KvkID+RX88WEDLC0cACTbGPLFQ1jLBC7QtJv9dTOPQBMR2GseDIPF4eLg==
X-Received: by 2002:a05:6a20:e212:b0:41d:6ec4:cfc8 with SMTP id adf61e73a8af0-42860194c21mr1345948637.60.1797403348952;
        Tue, 15 Dec 2026 22:42:28 -0800 (PST)
X-Received: by 2002:a05:6a20:e212:b0:41d:6ec4:cfc8 with SMTP id adf61e73a8af0-42860194c21mr1345931637.60.1797403348488;
        Tue, 15 Dec 2026 22:42:28 -0800 (PST)
Received: from ZBook.gateway ([123.208.39.53])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm1404372a12.26.2026.12.15.22.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:42:28 -0800 (PST)
From: Changwei Zou <changwei.zou@canonical.com>
To: alexandre.belloni@bootlin.com,
	cminyard@mvista.com
Cc: linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	nmydeen@mvista.com,
	changwei.zou@canonical.com,
	stable@vger.kernel.org
Subject: [PATCH v2] rtc: m41t80: Write the time after kickstarting the oscillator
Date: Wed, 16 Dec 2026 17:42:20 +1100
Message-ID: <20261216064220.1777049-1-changwei.zou@canonical.com>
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
M41T8x gives a wrong result on some chips. To reproduce, on an M41T83
with no backup battery (here rtc1), remove power long enough for the
oscillator to stop, then boot. At boot, the driver reports
"Oscillator failure", which means OF is set. Then set the time, check
that the driver took the OF path, and read the time back:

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
  msleep(4000);                /* let the oscillator settle     */
  write(FLAGS, flags & ~OF);   /* clear OF                      */

The write that clears ST uses flags, the value of the Flags register
(0x0f), not the seconds. With no backup battery, the Flags register
holds OF (0x04) and BL (battery low, 0x10). Reading it after boot,
before the time is set, confirms this:

  $ i2cget -f -y 2 0x68 0x0f
  0x14

So the seconds register gets 0x14, which in BCD is 14 seconds, and
the seconds that were just written are lost. By the time the RTC is
read back, 12:00:14 has become 12:00:18.

However, there is no guarantee that the oscillator is running until
OF has been cleared, and how it behaves before then can differ between
chips and situations.

Fix this by writing the time registers only after the oscillator has
been restarted and OF has been cleared. The ST writes then no longer
affect the seconds, because the time registers are written after
them, and the 4 s added to the time accounts for the 4 s sleep before
the time is written.

Fixes: 1a7ed2fffbe3 ("rtc: m41t80: kickstart ocillator upon failure")
Cc: stable@vger.kernel.org
Suggested-by: Corey Minyard <cminyard@mvista.com>
Signed-off-by: Changwei Zou <changwei.zou@canonical.com>
---
Changes in v2:
- Write the time after the oscillator has been restarted and OF has
  been cleared, instead of before (suggested by Corey Minyard). The
  rest of the code is unchanged, apart from dropping a redundant
  return.
- Reword the subject and description.

Link to v1:
https://lore.kernel.org/all/20261215123342.120479-1-changwei.zou@canonical.com/

 drivers/rtc/rtc-m41t80.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/rtc/rtc-m41t80.c b/drivers/rtc/rtc-m41t80.c
index cfab27aaa518..ba023fdfb0d6 100644
--- a/drivers/rtc/rtc-m41t80.c
+++ b/drivers/rtc/rtc-m41t80.c
@@ -259,12 +259,6 @@ static int m41t80_rtc_set_time(struct device *dev, struct rtc_time *in_tm)
 		buf[M41T80_REG_WDAY] |= (val & 0xf0);
 	}
 
-	err = i2c_smbus_write_i2c_block_data(client, M41T80_REG_SSEC,
-					     sizeof(buf), buf);
-	if (err < 0) {
-		dev_dbg(&client->dev, "Unable to write to date registers\n");
-		return err;
-	}
 	if (flags & M41T80_FLAGS_OF) {
 		/* OF cannot be immediately reset: oscillator has to be restarted. */
 		dev_warn(&client->dev, "OF bit is still set, kickstarting clock.\n");
@@ -295,6 +289,11 @@ static int m41t80_rtc_set_time(struct device *dev, struct rtc_time *in_tm)
 		}
 	}
 
+	err = i2c_smbus_write_i2c_block_data(client, M41T80_REG_SSEC,
+					     sizeof(buf), buf);
+	if (err < 0)
+		dev_dbg(&client->dev, "Unable to write to date registers\n");
+
 	return err;
 }
 
-- 
2.53.0

