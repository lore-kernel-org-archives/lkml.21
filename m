Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307360;
	b=AJFxfJIPguhRsBt/5qIkQELuTz2ePSEenIB+4jLOjl6JAEIito9O61hgt7hUHd9qsNoF
	 Ji5mRs8I0cS8Xjx0RlL4cyWvXpBWfZYlMYwQukQvtSpYGsRH5KHWE2iAAJo+7Pxq8Ww/3
	 Yoog2s5ywR+G2r9XNG0GNr5+xjnJBLJ1PLkS+zJ7yN2brko2gVtEgkMkqtq5s5exkfoYK
	 FYcR7N2r4O2WjTZO7clhYqSr+5QsyDOljFeHY/rn32IeMx1d0sJFfGR7HMi4uP67RKURC
	 AE8kQruZIsgOQSN7R+lWuN9YSmT2CkIndOLuXVd3LJm5Gq0+ZLAx1YZK3JjdAzlBjPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aMz8scuMc7S2q1BpE41kYsZnAQvGT1dMKDJ3Ed4729k=;
	b=QXvC5CSHGH4HhX8stdr7XegZxUuLVVndoOYL1V3tJFjY4OSLgT1/30FGV4TLKnSy0Khd
	 1v7BwupFVBPuP+/5xc2frEthsQtlCXvAUtomHDmLpnUECnDRGO0iLK9tLWa+h4ABcjzsk
	 F0feh69zH5jYL7EqkH52PvfCZgNcfD7CK7PzLJt+CsAt/q8sjpW73AFPD4HcF7ooCLBwY
	 Ht+nF2cvX/r03D6uYQJ8Z4Fg5R/dsvSzWVi76x83gECKHtyXQB/fNgLQ1aGgJ4vRZSGnl
	 dHbxgBFBVPcbL4DzGi6ltJ1L0B9ew7yL5Fdyh3W1WpIXIOzpnx7kPTFFQIAB+Jjjcew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeyT4Jeo;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E56606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E56606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeyT4Jeo
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b3402105b9so2765177b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:02:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307359; x=1797912159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aMz8scuMc7S2q1BpE41kYsZnAQvGT1dMKDJ3Ed4729k=;
        b=jeyT4JeoXiT0ZwWVmNCIK3hNJLjnc3wWdXQl+p+6U0VJiDCvEWvTaR3JlZxwXdvSzz
         b2ig8LE1HeaNVhv2xVwT8AiZqiiIMcXRh+lq6uYEG7xMZYuGXF87eUIgVsXLAh+QK5xN
         4YLAXO0MQXhrQWCk92Eu2uL6GJDJKmL4aTc1mSmTnpT5deGboQU8fpOW+WtNLKQDTM6J
         HBec/VfQhY23T/dn9drXNWUke8R/ZUbuFmoztjNiKKSameffmLcAehwJKz98huddwlvg
         7Qj7r2e9SO5dnS8o6oIaAd3sSV59ACUnRkNpQBX8o7csslTuaMKh5ReGMpav6OLnOMIQ
         kebg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307359; x=1797912159;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aMz8scuMc7S2q1BpE41kYsZnAQvGT1dMKDJ3Ed4729k=;
        b=fHMsl1iwuY8ahCEk1P/rxQelf6WgO2fPSpiwfTFWlMG+AW4KHYTEjDe1Qn5UuGxuSO
         MtPzL2T5Y5iONKQDpst+ZMKJKThhj3nWkt6Sj6LV/SPefjJkQWqsOj26upFdUYF+inOA
         TzMGoGLvXZtd8cZ6DBxSQR/nd4VuanDt2OoX+Zmk1+mheuOk9UZJUmtp3vg8kStodrUA
         HyUnw2cn4Qc3FyrERuXf+iDxywEZEUTC3Znj7vxVtlEICiOESZKG8B2FBWR5yOIEhMPI
         zrwZxcKUrAkEGoCqvh23Som01htEuArVdsjAGh4M25hxXfBuJGeEXlbE1bhGB66ZmHb1
         GWfA==
X-Forwarded-Encrypted: i=1; AL+hErHWzX+a1L5lSeZX41XxXWcpsa07iQvZsXgVyHhX/vlLSj4yQcgEHRToECQuauvB0r8F6RI++0GzsuL9XtE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcdX+0DKMpNfVo3CDxiZOZc/87jSVMhzn7o8x2n2hnceuLat3G
	smuvFHT46Yrtt/t7qc06kPlcPD+HNAgi+MqPskiTUMfiPf1d0mZUtIPX8Z39TFjsEjM=
X-Gm-Gg: AZFdTZdrPjUOI1RitQG/cacUu5tdLrjM05gD4IZzR1cotNVxmGPq34Y+wSPBEGJOW3f
	FOO1r5SXx4tlPzUwomVjozmUbOwujISOhcrVmEW/timmHcGGC+wa+TnZHGcs1IPrCzgbVEp9U7o
	hk3uFJVTMu+AiEQ6/vQi9USecwr4XSuyf0IzzeRfwt/Wrresz2+3klHiiPg6oF13RjeWUf6UzU3
	6FWujTDjRNMJ73woUldQuFEWWZFhx7JV8vZNZuPN0hYSAxOQbASiCJNZMRG2EGErSwpmMNCVq0d
	lYp/N3kxsMPO3dZxJqm1aL+IYAyKEsyDKPEHVG23sXPxlwQmRR6vGhICY5kUYcHtsN9WARa1NpZ
	Ra6/EHrnvcgVyZFTuvB0/hcqVxkWQhPHwchvGTMqEdPR7ynTdnhPLPIT1G9w/uFB1i0qj3DLrNe
	qYntKMNl2BXSnvhbienHU11LJeTI6kJFKpJ7gcDcIjG83Xt76f52DUb1QEG731BayeA3TUBxDaQ
	KtOF5z1TbSiJiyQCQixihe0EW0rJiahP2je15Zrl2CU1DcOwhxSyUqfSDmQyq3Yx4M2LuAkpeRL
	HxRcdRDX/U2RuadOKx1dkc1tmmwfzmru96ejrSsTTyU/rJY6eLFhl0roBI7qMnBpgG/tutRX9UF
	665dLabUEbDFISVag7SeqAyvV5hh6VuMXPgNtdzu64KC7wLOtN3zlH2yNZJ9M4YvZBIh2A1RGSa
	mQB/pkrUWcGOqLVDdIotbCCJlRmMRwmkK6PnTk56B7po7SG+t1W0vNc9Twz4fQjiF1DG1agxCHu
	VbgkM1cysAwgzaaSBtgAwNGMbd1fT/sHAJ+Lw==
X-Received: by 2002:a05:690c:86:b0:8b4:f6c0:c80a with SMTP id 00721157ae682-8b7775ffff7mr37507517b3.79.1797307358687;
        Mon, 14 Dec 2026 20:02:38 -0800 (PST)
Received: from tokyo ([2601:c2:b00:663::c746])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8482d70sm3361167b3.36.2026.12.14.20.02.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:02:37 -0800 (PST)
From: 0xAtharv <atharva.a.vartak@gmail.com>
To: perex@perex.cz,
	tiwai@suse.com
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Atharva Vartak <atharva.a.vartak@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: timer: re-evaluate read unit size after sleeping
Date: Mon, 14 Dec 2026 23:02:02 -0500
Message-ID: <20261215040202.165948-1-atharva.a.vartak@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: Atharva Vartak <atharva.a.vartak@gmail.com>

snd_timer_user_read() computes the record size from tu->tread once,
before taking any lock, and keeps using it after dropping ioctl_lock to
sleep.  A TREAD ioctl issued in that window switches the record format,
so the reader wakes up and copies a record larger than the size its
buffer was checked against, writing past the end of the user buffer.

Compute the unit under the locks and re-evaluate it every time they
are re-taken.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Atharva Vartak <atharva.a.vartak@gmail.com>
---
 sound/core/timer.c | 44 +++++++++++++++++++++++++++-----------------
 1 file changed, 27 insertions(+), 17 deletions(-)

diff --git a/sound/core/timer.c b/sound/core/timer.c
index 50e31827d9ff..3357a020b81e 100644
--- a/sound/core/timer.c
+++ b/sound/core/timer.c
@@ -2434,6 +2434,21 @@ static int snd_timer_user_fasync(int fd, struct file * file, int on)
 	return snd_fasync_helper(fd, file, on, &tu->fasync);
 }
 
+static long snd_timer_user_read_unit(struct snd_timer_user *tu)
+{
+	switch (tu->tread) {
+	case TREAD_FORMAT_TIME64:
+		return sizeof(struct snd_timer_tread64);
+	case TREAD_FORMAT_TIME32:
+		return sizeof(struct snd_timer_tread32);
+	case TREAD_FORMAT_NONE:
+		return sizeof(struct snd_timer_read);
+	default:
+		WARN_ONCE(1, "Corrupt snd_timer_user\n");
+		return -ENOTSUPP;
+	}
+}
+
 static ssize_t snd_timer_user_read(struct file *file, char __user *buffer,
 				   size_t count, loff_t *offset)
 {
@@ -2445,25 +2460,19 @@ static ssize_t snd_timer_user_read(struct file *file, char __user *buffer,
 	int err = 0;
 
 	tu = file->private_data;
-	switch (tu->tread) {
-	case TREAD_FORMAT_TIME64:
-		unit = sizeof(struct snd_timer_tread64);
-		break;
-	case TREAD_FORMAT_TIME32:
-		unit = sizeof(struct snd_timer_tread32);
-		break;
-	case TREAD_FORMAT_NONE:
-		unit = sizeof(struct snd_timer_read);
-		break;
-	default:
-		WARN_ONCE(1, "Corrupt snd_timer_user\n");
-		return -ENOTSUPP;
-	}
-
 	mutex_lock(&tu->ioctl_lock);
 	spin_lock_irq(&tu->qlock);
-	while ((long)count - result >= unit) {
-		while (!tu->qused) {
+	for (;;) {
+		/* tu->tread can change whenever ioctl_lock is dropped below */
+		unit = snd_timer_user_read_unit(tu);
+		if (unit < 0) {
+			err = unit;
+			break;
+		}
+		if ((long)count - result < unit)
+			break;
+
+		if (!tu->qused) {
 			wait_queue_entry_t wait;
 
 			if ((file->f_flags & O_NONBLOCK) != 0 || result > 0) {
@@ -2491,6 +2500,7 @@ static ssize_t snd_timer_user_read(struct file *file, char __user *buffer,
 				err = -ERESTARTSYS;
 				goto _error;
 			}
+			continue;
 		}
 
 		qhead = tu->qhead++;

base-commit: c283b6cbdd9cc1c8e658d629297abf7a8a309273
-- 
2.56.1

