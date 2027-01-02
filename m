Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798855070;
	b=oN3y+xhQeESKYhpkLiEMomAAJxdp8rxnLpkJxwyNGUfNCd8ID46wVkYwncwJVWbSkueR
	 MMPRPKHOwWMR6PCbgnOb0qwKGPoss9jdPS74L/e43z/muDWFMESU7KXhYyAKSIHR2uJOe
	 5DA2sLZBtHVWZGN84PmgPeVAbcJA0wuPMiX6Iw+a6YTwBxrXzw6TYphSkpUxYeP0yKoqP
	 7edMx7yqsrF2APUffzMJu9OCnbJ0lxT8V5r5BsmMe1GgW4cBKzCLxmtn0RemGt/FTxJMG
	 6RR4Z8gIeSZZxFhS8G6Ox73qnJBQdvY+zfYWkg4t835qvHh+Yd2SZCRiMWJo7uguzXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798855070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject;
	bh=EthmNFO+YW8Q46GtTk6YmVR21JbbL8nmfvNz7lObSck=;
	b=k4hNh5Y2XVxL7NsMXBMK2qMeIltmOErhOCpiOm7qb+Xipf9tZIFFV5NyltugJNOvcRD5
	 JOoJYu7glF4B5rbKXwPUTVPEXxsTCWuVgbwmzmaep5ndrHNZYPT4pgkL8tVpxUEHkwX1l
	 85QfSEUTAQuE0EXh1Yk8Ymn8BDdG1+Z2b/Q7yB/UmSjZ6763/ETA5YcglJl5ZSGw7btIo
	 e6wHmB0LnX5SkDrPRiTzYu61zv7WMGmlAe7P3h/KYy8Ryz5VjGzdOw6pz5x8vr6+m13ZI
	 Q2GqR9bv8iAixTjqCXuJVvJRKWBsOVxr+zFCN+NN07TIPyZw38JD1/OlRK+hXuhBOQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=axCnBnJq;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E64606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 01:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28E64606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=axCnBnJq
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-95302c86c24so1151148185a.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 17:57:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798855068; x=1799459868; darn=vger.kernel.org;
        h=subject:content-transfer-encoding:content-type:mime-version
         :references:in-reply-to:message-id:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EthmNFO+YW8Q46GtTk6YmVR21JbbL8nmfvNz7lObSck=;
        b=axCnBnJqlB3bLbhDxZStavgeGo6z+ZjalM6VTCpoajbr4hJgTmRn/05tgEj72T2Lq1
         IuimjGOTf3ZMQxEsVNaOKY7aPCjWdeyQ8gGV0nNLkKbRswnZxfklJ6IZAVyCLKGPAmhE
         uUyia0CDK46fyMR+0G5A8fN5r8FZ46br61neRC9vQZuM0vCwElxHKjonMYXVUkrhxYQG
         u8PgHUvv0cTRNNJX54mBvGrRaSXYOS7VTEvgZv90EFlatjZ4iw+iXYQWJUthnGh08tgN
         ERvH2u+uV7fg7a8J21ea2jg9PCY2N7OkLX2Yx0OmMVsqfximCfPxCGiidQg+9s5fxF/V
         qbVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798855068; x=1799459868;
        h=subject:content-transfer-encoding:content-type:mime-version
         :references:in-reply-to:message-id:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EthmNFO+YW8Q46GtTk6YmVR21JbbL8nmfvNz7lObSck=;
        b=UvdStRhm72NjzbROV718WpQVfvq/4lJKIo6jlPIxG9V9xMW6i8sUiVtpI11hjp5Jra
         gjPm+Tlb9CeIDVDeCklJxecfuseu4dGymlexYvRE0d3d8kIi7Uadu8hhsDtsB1uiljnm
         EI1DfSW9Pt9JwcKBZNc3+K1yczmLtcSz1hun0vf2j0Ey8THWorncrWLISsAiiOohzaGF
         Rq+6Tq1hBeABMTOIN+9OW0ekmEozE8NcJaa3+DoUZzzPYMJDldpS7w8PcCb1hqyag0F5
         Slx0BHLKrUgaCPGWrEnQyjHZmOyhbJICaYNjB/oI42ssmsxVhNA9gDHB3nI56bdPHSWm
         ryOQ==
X-Forwarded-Encrypted: i=1; AL+hErFjG1Ppik1VMpDYsJh3C95wXtE9zzDt6d+56CfuiFlKY9y5gJzLmDkLIZHZd+ynzNBgW+9P0q/ShvaxizY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUXR+yZMl4KLdhyOzcZPuCW8ljI3btp0PLtgSULmHobMbrLxkl
	qwHTta9q85ZQ06Z3SrDEC2fT0MmUiJKpa1+deApTY7SXmThOzH5oBI6xdyE6OvKkDgg=
X-Gm-Gg: AZFdTZcdeCOD/7mIp4HYmoUzMRyUXrJBkIrGF5sFg427PTj3yJ1C0M0/7KTFmuUQ2NX
	l5tsAWBTbe8DJbzDInnyq8xsNZ9J2RgZtk/sGLQ7fPRin3iMSnpIcu0XWoJImDv24quVjUo/EDQ
	oPFvEjgjkblmZBcbcdki9p9cpg6ILTE37bOF0jjGk9m1nlvL0jZ2RSkh7LQRXeCa9wAbNJPgeZ3
	HbP22IHgKeXo9DCqEvxQlZqjYtqPM7xoT6u2WeNG8/1FKU4YLgL/GY/WYr/bwFuuiHynHckb+Wn
	6FwiJ6J2e+SD96OCc7mWNLy6k0N2D0VY3o98jWhYLLWNy0JWp7dNjeFR/lNf9OQSoiVDtGCGwp2
	lY/oFienawG38wJKsZvl/voE1Xx2tXsJ2ArTOHTsxvtityxa7MFVxh6ClbLii4ouXssOhbvN8od
	rvcFSPMKexG/hQNEMQ59aSq2z4e8xgv2KI72Q/LKTyiURZ7hlo6AcOFmdpOeIhbDA1BCkHt5L7x
	S45Ijs36a46GdqapBSB2vbA8ULYvXwroWdKjq+nMOJms8RxQK5XmFbEkQBgP7AS2lNbd41RmbE6
	dpn2wbhnhi0JxmtYmxVCJ/lBDNOutR8ipyRGa5wj4Q==
X-Received: by 2002:a05:620a:2556:b0:93c:2c15:e510 with SMTP id af79cd13be357-9562c5d1a30mr6295111285a.37.1798855068043;
        Fri, 01 Jan 2027 17:57:48 -0800 (PST)
Received: from fedora ([74.72.148.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4ca31sm3116844485a.15.2027.01.01.17.57.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 17:57:47 -0800 (PST)
Date: Fri, 01 Jan 2027 20:57:45 -0500
From: Chase Fiore <chasefiore@gmail.com>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Message-ID: <20270101205639-aloop-period-9a6685ce811f-1@mail.gmail.com>
In-Reply-To: <20270101205639-aloop-period-9a6685ce811f-0@mail.gmail.com>
References: <20270101205639-aloop-period-9a6685ce811f-0@mail.gmail.com>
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
Subject: [PATCH 1/2] ALSA: docs: Fix the resolution formula for snd-aloop
 utimers

The document tells to calculate the resolution of a userspace-driven timer
for snd-aloop as 1000000000ULL / frame_rate * period_size. In C that
truncates before multiplying: 48 frames at 48000 Hz give 999984 ns and not
1000000 ns. snd-aloop compares the resolution with the period time of the
PCM for equality, so it stops the stream with an xrun at every tick, and
logs:

  Period size (48 frames) of loopback device is not corresponding to timer
  resolution (999984 nsec = 48 frames) of card timer -1,4,0. Use period
  size of 48 frames for loopback device.

Multiply first, and say that the value has to be exact.

Tested on 7.4 under KVM: with the old formula 48 and 480 frames at 48000 Hz
and 441 frames at 44100 Hz get nothing but xruns, with the new one none.

Fixes: 8fad71b6771a ("Docs/sound: Add documentation for userspace-driven ALSA timers")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Chase Fiore <chasefiore@gmail.com>
---
 Documentation/sound/utimers.rst | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/sound/utimers.rst b/Documentation/sound/utimers.rst
index ec21567d3..a11d44064 100644
--- a/Documentation/sound/utimers.rst
+++ b/Documentation/sound/utimers.rst
@@ -118,8 +118,10 @@ Where ``utimer_id`` is the id of the timer you created with
 userspace-driven timers device (``SNDRV_TIMER_GLOBAL_UDRIVEN``).
 
 ``resolution`` for the userspace-driven ALSA timer used with snd-aloop
-should be calculated as ``1000000000ULL / frame_rate * period_size`` as
+should be calculated as ``1000000000ULL * period_size / frame_rate`` as
 the timer is going to tick every time a new period of frames is ready.
+Multiply before dividing: snd-aloop stops the stream if the resolution is
+not exactly the period time in nanoseconds, rounded down.
 
 After that, each time you trigger the timer with
 ``SNDRV_TIMER_IOCTL_TRIGGER`` the new period of data will be transferred
-- 
2.56.1

