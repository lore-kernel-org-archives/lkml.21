Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798855075;
	b=Aqqfh/KNbSGyrTJd5ygyIYOVAyyg5zWAmxLj2p657MA/a8pNrwg2Fo+G1uMU24RnBRa+
	 aPU+NZEA2vdaIxeQ82ce4DAFHM1P72pK+xH5aRhuDxvNvAvtGK1uv0wXP4IFLay9dYZjI
	 ozNDGOpVfPV4CWrJuQqG9g4okuJVfBFXaYVVEhmG3F+SUwNQp7zk+RVUwa+1qRVLS32Q3
	 AJthe/v3BYG3IQ7T8/KwrgH4q2JyNMsTf14pSqZKGJ6zvIggNpsiLTFSTDODlLugi4gnf
	 K0k/0iP8PwxF0cZPPMbPWGFlUKwriOQp7+AEXKxEsxpiMXKEGuM7cqb1FZKIwnWfdkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798855075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject;
	bh=IFioQnlC4O/ld8QK10aNH2/J3rZlbFqDJ3o1gmeJ7Xs=;
	b=tz6i7MXQPfGxctTVXfblxsArwQR/tYYj6yftRmG1QSBM4fRI7Jqblt3VIGLafmHal1x3
	 DhNhxmjxPvAftKEba2TLjiOlyMxBRKkzz8Cxj4MhKPBMzOvEFlWXcbEDdoswrhsnXYCeQ
	 wzIDYsY8658YHsSpcOxzRUTOCFihHHa0itRL7dv79B7XcEbHb65JtK8JiRAr521c5XGpX
	 xfPeIiT5UK98eMDU9LhNZfeWIcGQqITYEOkj3rb42OQbsWNwvpkYmiHrRlfsHYMIw8uIS
	 5aIV+HSpq3tRC348cb4fSd22EjK4A9s+gZQaurapGrQuFqymIstv4zPeZiAbVjS6xfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X+H/O99u";
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 345E0606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 01:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 345E0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+H/O99u
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5607be82928so152026861cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 17:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798855073; x=1799459873; darn=vger.kernel.org;
        h=subject:content-transfer-encoding:content-type:mime-version
         :references:in-reply-to:message-id:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IFioQnlC4O/ld8QK10aNH2/J3rZlbFqDJ3o1gmeJ7Xs=;
        b=X+H/O99uuHGQF1dD/oXckgehec8u20fgUW/18ueh5MJ1X5Xmtpnbcjw9O8DrzBSnnf
         GD5NsAFG6029mRKB9WDcbVcy4NW2y8L4VHWx9VfPtZCx7ry95TEqSl7ZEA2dyLsMCVPu
         IvW9pm/gCU7eKjhGnrs1aNlSFPJJRyztmW0MDXkwzyUTUWi7RxGalfB926d7ZiQcDR65
         QfYBEcwFubwML5mF7TqdFi1w9dowO1QNf+QbTM2AUsYtYy4642sL0SqFadaFrB0Q1n0W
         xJVmoWKAVPYrJrOXKEvirUqv6+nuO9WQC8od5iA+g3UT8AsKfeDzK/R4Qwxkaqfa+uRI
         LudA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798855073; x=1799459873;
        h=subject:content-transfer-encoding:content-type:mime-version
         :references:in-reply-to:message-id:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IFioQnlC4O/ld8QK10aNH2/J3rZlbFqDJ3o1gmeJ7Xs=;
        b=h3bMoyoO5Fh8/E4mPKg1RhTbP+F4cMh5mN9HLKGvraNfcexoODQLXjci3BMbHTOUSx
         MwuGtJyq1xBrlHDYJzso6izFRUH7JwMY2e9aGgeM/zEdKP2p1bEQWmjNAxg/eu+riBWl
         j4oND8h1TAr32KLl5Qu6caGwrZrqIMwTBgKQG23/mY5/wqaSa9Cko3ellCWPZPbgbg1Q
         ZMmThuDp5ghjPnE2lvtVILQBuOA02j3AMC+g99+bbRTDyMqocTN4aKR/xwrwSRCpTyNf
         g7SSieLRFqcPvrUzM+0VTj5U0MWIa0qnKTq6k+mCLzJIeJnuWAxJX5Oscs9GKT0YkqAe
         qFRQ==
X-Forwarded-Encrypted: i=1; AL+hErHYkYng4DDrI3tZvFcPeK4awmoTppcMkafz9etc4DT7WYBeHBUdGWuBAlOSxZJsGu/5EBFlKrFRqf3Q5Jg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/LZZJ0S1uiBcJWJ2i7k8cbPnFR/8k/NroqKJGajQwx6QOEUH3
	LtII8rTjHTsWLw8kWpXPHsXb4Nq0TCar0dNdCs55ixuTlJf+Y6X4rnS3
X-Gm-Gg: AZFdTZcKnPKKr7qkC22EF50RUccBLdG0Lv+7d7cj57iySHIENa1YPT6rSsZ0bVspCxe
	L+3dDgU2g+29UfNZIpUadC6ixJUxcBHOhC7Y8B2W+hUMvoFyYKXFOW9H6lXV+ax2xSwW+1N9aDc
	pyRzj9DIzRHT/QFVNMwNv6HBRexVOdViSC9YmUUJFIr4P/c5tK/2CCqtNrid4DaVeB89FobiHn/
	uzWgooBqZIZLb5xqvEWTYon+Yag656pV/AfaV6C50l+yZjgYam/INA8sHP8Ot/N6P9t3dZAAk2c
	3r1WaxO1fPo0H13/Wbvw7fsJDvriKM3gvTkhTrjZ0cC1HtwSkxwxvm6+EacaUlvtKyvSEZHHWlv
	oZwawK3HkiqqjFJKnVZc/PAUE7JT3cyONU4ojxjxhIECntKIxesbEXqr4ImlLQk/MoM0SN85lnz
	Z80idsVT+nkvHYUsqPSKpSlFPgojgme66Ow5rUWIr2lcS9zvqWXYIsDPEOWF+uwi8mjp+PKjqZH
	VSh2E81XJ3qka3RPa3oxDOU1KidEEypQygmpwAweHcjGzmc76pkUyBEGksi2+BuKME0eOoVVpHj
	4ilJfXBrNmdPITXUKJ+o5Mjg/1g/CaD3gd7DoeF9QtaFDt1uZFxgNZG30xVWpMlg
X-Received: by 2002:ac8:5984:0:b0:560:288f:bac9 with SMTP id d75a77b69052e-5608f4c3902mr503815761cf.20.1798855072991;
        Fri, 01 Jan 2027 17:57:52 -0800 (PST)
Received: from fedora ([74.72.148.79])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56077113824sm315570991cf.15.2027.01.01.17.57.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 17:57:51 -0800 (PST)
Date: Fri, 01 Jan 2027 20:57:49 -0500
From: Chase Fiore <chasefiore@gmail.com>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Message-ID: <20270101205639-aloop-period-9a6685ce811f-2@mail.gmail.com>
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
Subject: [PATCH 2/2] ALSA: aloop: Constrain the period to the tick of a global
 timer

With a sound timer as timer_source, each tick of the timer moves one
period, and loopback_snd_timer_check_resolution() stops the stream with an
xrun if the period time is not the resolution of the timer. Nothing tells
user space so beforehand: rule_period_bytes() only makes the second end of
the cable follow the first one, and the first one is offered any period.

With a userspace-driven timer of 1 ms at 48000 Hz, hw_params offers 16 to
262144 frames where only 48 can work. aplay and arecord choose 6000, get an
xrun at every tick and fill the log with "Period size ... is not
corresponding to timer resolution".

Constrain the period time to the resolution when the cable is opened, and
the period size to whole frames. Applications that leave the period open,
or ask for the nearest one, then get the right one. Those that insist on
another one get an error from hw_params instead of endless xruns, and so do
rates at which the timer's period is not a whole number of frames.

Do this for global timers only. The resolution of a PCM timer is the period
time of its stream, which may not be set up yet or may still change before
the loopback is started.

The period time is in microseconds, so a range of one microsecond is
allowed. At up to 768 kHz that is less than one frame, so at a given rate
only one period size fits. A resolution that is wrong by less than that is
still only caught at the first tick.

Tested on 7.4 under KVM, also with KASAN and lockdep: aplay into arecord
with timers of 1 ms, 10 ms and 21.3 ms loses no frame and has no xrun; all
558 combinations of rate and period tried, each with its matching timer,
are still accepted at both ends; a PCM timer of snd-dummy behaves as
before; the aloop and utimer selftests pass. Not tested on real hardware.

Fixes: e949df0b021c ("ALSA: aloop: Allow using global timers")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Chase Fiore <chasefiore@gmail.com>
---
 sound/drivers/aloop.c | 36 ++++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/sound/drivers/aloop.c b/sound/drivers/aloop.c
index 824d320b6..1ef1222e3 100644
--- a/sound/drivers/aloop.c
+++ b/sound/drivers/aloop.c
@@ -1372,6 +1372,39 @@ static int loopback_snd_timer_open(struct loopback_pcm *dpcm)
 	return err;
 }
 
+/* One tick of the sound timer is one period, see
+ * loopback_snd_timer_check_resolution(). Let hw_params know that.
+ * call in loopback->cable_lock
+ */
+static int loopback_snd_timer_constrain_period(struct loopback_pcm *dpcm)
+{
+	struct snd_pcm_runtime *runtime = dpcm->substream->runtime;
+	struct loopback_cable *cable = dpcm->cable;
+	unsigned long usecs;
+	int err;
+
+	/* The resolution of a PCM timer is the period time of its stream,
+	 * which may still change before this one is started.
+	 */
+	if (cable->snd_timer.id.dev_class != SNDRV_TIMER_CLASS_GLOBAL)
+		return 0;
+
+	usecs = snd_timer_resolution(cable->snd_timer.instance) / 1000;
+	if (!usecs || usecs >= UINT_MAX)
+		return 0;
+
+	/* The resolution is rounded down to nsecs. The range of one usec holds
+	 * the exact period time and is shorter than one frame.
+	 */
+	err = snd_pcm_hw_constraint_minmax(runtime,
+					   SNDRV_PCM_HW_PARAM_PERIOD_TIME,
+					   usecs, usecs + 1);
+	if (err < 0)
+		return err;
+	return snd_pcm_hw_constraint_integer(runtime,
+					     SNDRV_PCM_HW_PARAM_PERIOD_SIZE);
+}
+
 /* stop_sync() is not required for sound timer because it does not need to be
  * restarted in loopback_prepare() on Xrun recovery
  */
@@ -1463,6 +1496,9 @@ static int __loopback_open(struct snd_pcm_substream *substream)
 					  SNDRV_PCM_HW_PARAM_PERIOD_BYTES, -1);
 		if (err < 0)
 			goto unlock;
+		err = loopback_snd_timer_constrain_period(dpcm);
+		if (err < 0)
+			goto unlock;
 	}
 
 	/* loopback_runtime_free() has not to be called if kfree(dpcm) was
-- 
2.56.1

