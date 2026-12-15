Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355400;
	b=hpDZGKw0gv+vY7wMxY4ZNOSzxHFjT7CaY92Wxd74nT26CUk23BBsaflJXcG7qpAn4GFH
	 WCUyq0rpzjefIeQ5o+DQYneTa3lLxQkPh4ubxp2vknFb1DUtn7gjsLC5fRHdhgld6oGyc
	 SlAYf12IGupZZhl2yJ1no9J1ZMt1AwueJuokVh4YSG58Umc3XzXs5NLYztqIGGDEpVAt+
	 yEPr9Ckv46Lzn5tvyej97xwUyndww0VoFmUlglMYq7IJNHS9ozEJSEFl/xSsSUIyaVsqU
	 gpo45I+np6VNAHXuIPLGLGke5aY3PYiGKmnIS1D2B8A9o4wKE4eORoN7tkTCgJ4O08Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lq3oj/XMpL8QeBPmzrgtZWsvWw3fJ+nNN2LsxY87sqM=;
	b=SXlpK7Ftr6VprOzMOUNe6Xx3Inx5n+f9WhAWrJOMycQFAZOcEe98wT3dpIjk8rQ18QlV
	 dm3Z1NleC31vLj26lDoUA8sw482gkCVSVc2eqdD0SjPjrLkULae2uLUNKbRF3+aBhsrwM
	 j21sDhgB+HgZjXjcDYQQuAE60MiCBU6e54oWv1Lp2LgsCwshIK/OfRo+Q9F1fkMAw1pxO
	 2x5KGzsw4n48T2bNInBrAFS+5W1U12M67Cp3klM5Hv4d4o0tYzKHH2B0Say56sKgQm2CL
	 O/wjj9AIlDUzntYkUM8YR3nYjv4YSjgU8qB909QvNwVdU0V14aPTxzf8K210sXYUmjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kGwajX4X;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E00E3606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E00E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kGwajX4X
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94965745d92so91316885a.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797355399; x=1797960199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lq3oj/XMpL8QeBPmzrgtZWsvWw3fJ+nNN2LsxY87sqM=;
        b=kGwajX4X9sQWxhb9GdQDTc2YvlDReHuvh0KKjA99AV1AvgthvhCP3W3qR1sg4OH45y
         NY27jg/qFoPbeGr2sfQ9u3rtykJaqrWI9Qymq/XmPdXopyNwr9+2/mVORaV+3IvWR4VW
         lgmUhWv6hY0wBWz27LfY082idyU0BPILu3L56Em0DjzOgz4bqkdfTIoahaqSQ/wxTSRt
         rcxM7GYYWW0ccIes+m+9Vx/HvfAHDHrZQD0z9/0ljCQZteegpzTEvMZNmuQxwilS5xCx
         dVjXLXFAr0Rub3lnRkGWEUG0SBXkVPCOjDc/2saG76o6K3/wIUQcpPBakx/AXFi4IiWI
         T0fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355399; x=1797960199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lq3oj/XMpL8QeBPmzrgtZWsvWw3fJ+nNN2LsxY87sqM=;
        b=uZjJF+x2poSSmI5jjWy4XeOMi8SEmI+IOnWOZGBu5jkNpeDA5UWSm2xvPq50JhzVry
         iwCfJifgRBt1UH9Bc351jM8AMXIODfuFdAxtBSbMRjN9PvN3jqg7FwgxXyhOBuxH9Tpr
         1kYEWE0B9uQfpItTkOSjdOfg+dCeyQbEEUQOlgbXyMG1QYU5bQs3SGq49E/5AhduPqlU
         Onr/n7RyOx0238HL8b3OO5IEDpX+5oPAKYKjIOFbQhlJKHhhCioaonxO1m21SlNXdhcQ
         5tubvMhHZL9/YrvQ/OYS2Ieht6JjQmspHG5wZlD3pWDKxEJ8+c2KSpulqp80rQMSKW3C
         OB8Q==
X-Forwarded-Encrypted: i=1; AL+hErHx9pS6rdsX3O3TEZf1XlCjtlTulNrb8tQaX1SlZDXg5ShNjlHyaP0VR+tm8fl4QZ01U/E5ZWRWj9COB5g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFUS0wk471OUk2Bw+1cTziCm0gy7YL5aXjV+WSwD/dSS7J8HZ/
	I0VxrQS0lU+sLnF/HuSzXM6Lqc8xFfk3IyQTHue7XtfLUJ9CoCzsxN9J
X-Gm-Gg: AZFdTZe68LD+cFwu46o6Bp7CCwnX3bLcjEqXhnd309augql5VwdLFVgDXRpJPmjLCr/
	qQJMf88hRYNT43eSEhsek+/J9+rKATGnJT/EUVoc/viinJ9TE9TtqQnces0XRUypSUDb7lIQ7Un
	wrSVIQwnVPgqJxOQ6WGYzH3KX+yEMSgnJdc9dlPC/sSD3ogX11vDEqiAmbwgWKzChL25PRpmOC1
	61139o6+Gersbj0IUSot4bRJSKJXyggbItSJgP1Ijp0+N23KgFDAQRwLdPdlhYemkmW2K9/rHjr
	J5ReiLWX+ec+UV3pMEkbMidLLivVWAFG32AE1hnLeHi+7bmxCFFkf+KLnn5k6YJDQL3gmFphVSi
	voOEIl2N5jQ0CqIzvw2goIRvSxiEb2zMK4zRUbQshJ3NnVTm7SdYGB2Oa4LxvkLxI60r2Kgs8Bk
	igy0Xnk3ik5ZFRZitx5e2QgPNcwUqZpkT7c2ZEEIYrp5JP7s+XNfvoa+1/gGdgJQimGDxNEmLMe
	3roYL5SZ+OaY/aKggBknjfvLkisLGw/KW+1igzKGYEs8dy1h7RZqzeSMveAhZLUsrETBolHZ2P2
	UzOeErsQT/r31PilVDMec9lToGX8SVc+u/iF9cyn2Dofyvc8cGdsr1Py6dDaqizlFuoLzBTPCz1
	OuGcYQ7RAjfIPNUKfEsvwbHZy+P3fVPtedeReCfgrDCFGSNA2iBI=
X-Received: by 2002:a05:620a:a71b:b0:94c:9a22:7339 with SMTP id af79cd13be357-94caec21581mr452056585a.82.1797355398868;
        Tue, 15 Dec 2026 09:23:18 -0800 (PST)
Received: from localhost (drmons0552w-134-41-85-211.dhcp-dynamic.fibreop.ns.bellaliant.net. [134.41.85.211])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2f22707sm161920685a.30.2026.12.15.09.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:23:18 -0800 (PST)
From: J Sangster <jdsangster24@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Connor McAdams <conmanx360@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	J Sangster <jdsangster24@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH] ALSA: hda/ca0132: Don't unblock a jack report for a newer plug event
Date: Tue, 15 Dec 2026 13:23:08 -0400
Message-ID: <20261215172308.3319961-1-jdsangster24@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <87zeu63g4o.wl-tiwai@suse.de>
References: <87zeu63g4o.wl-tiwai@suse.de>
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

hp_callback() runs from the unsol work, blocks the report of the jack
that had the event and queues unsol_hp_work for 500 ms later.
ca0132_unsol_hp_delayed() then selects the output and unblocks both
headphone jacks.  The two are separate work items that can run at the
same time, and nothing orders them.

If a plug event on either headphone jack comes in while the delayed
work is still selecting the output, hp_callback() sets block_report
and queues the work again, and the running work then clears
block_report right away.  The new jack state reaches user space about
500 ms early, before the output for it has been selected.

Make the two sides agree under a spinlock: hp_callback() sets
block_report and queues the work under it, and the delayed work only
clears block_report if the work hasn't been queued again.  The queued
run then selects the output and unblocks the reports.

The rear jack alone has had this race since commit 15c2b3cc09a3
("ALSA: hda/ca0132 - Fix possible workqueue stall") stopped
hp_callback() from waiting for a running work.  Now that the commit
in the Fixes tag unblocks both jacks there, a front event can also be
cut short by a rear one and vice versa.

Found by the Sashiko AI review, not seen on a real machine.

Fixes: e346c6ba7017 ("ALSA: hda/ca0132: Report the front headphone jack after a plug event")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/all/sashiko-outbox-268451@kernel.org/
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: J Sangster <jdsangster24@gmail.com>
---
Two things this doesn't cover, both older than this change:
snd_hda_jack_unsol_event() marks the jack dirty before it calls
hp_callback(), so a report_sync() of the delayed work that runs exactly
in between can still report the new state early (a window of a few
microseconds in the core). And ca0132_codec_suspend() cancels a queued
run without clearing block_report, so the jack stays quiet until the
next plug event; I can send a separate patch for that.

 sound/hda/codecs/ca0132.c | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/sound/hda/codecs/ca0132.c b/sound/hda/codecs/ca0132.c
index 252e2c14dff4..25be0e1c36ec 100644
--- a/sound/hda/codecs/ca0132.c
+++ b/sound/hda/codecs/ca0132.c
@@ -1141,6 +1141,8 @@ struct ca0132_spec {
 
 	struct hda_codec *codec;
 	struct delayed_work unsol_hp_work;
+	/* hp_callback() vs ca0132_unsol_hp_delayed() on block_report */
+	spinlock_t unsol_hp_lock;
 
 #ifdef ENABLE_TUNING_CONTROLS
 	long cur_ctl_vals[TUNING_CTLS_COUNT];
@@ -4914,13 +4916,22 @@ static void ca0132_unsol_hp_delayed(struct work_struct *work)
 	else
 		ca0132_select_out(spec->codec);
 
-	/* hp_callback() blocked the report of the jack that had the event */
-	jack = snd_hda_jack_tbl_get(spec->codec, spec->unsol_tag_hp);
-	if (jack)
-		jack->block_report = 0;
-	jack = snd_hda_jack_tbl_get(spec->codec, spec->unsol_tag_front_hp);
-	if (jack)
-		jack->block_report = 0;
+	/*
+	 * hp_callback() blocked the report of the jack that had the event.
+	 * If a newer event queued this work again meanwhile, keep the reports
+	 * blocked: the next run selects the output for it and unblocks them.
+	 */
+	spin_lock(&spec->unsol_hp_lock);
+	if (!delayed_work_pending(&spec->unsol_hp_work)) {
+		jack = snd_hda_jack_tbl_get(spec->codec, spec->unsol_tag_hp);
+		if (jack)
+			jack->block_report = 0;
+		jack = snd_hda_jack_tbl_get(spec->codec,
+					    spec->unsol_tag_front_hp);
+		if (jack)
+			jack->block_report = 0;
+	}
+	spin_unlock(&spec->unsol_hp_lock);
 	snd_hda_jack_report_sync(spec->codec);
 }
 
@@ -9133,10 +9144,12 @@ static void hp_callback(struct hda_codec *codec, struct hda_jack_callback *cb)
 	/* Delay enabling the HP amp, to let the mic-detection
 	 * state machine run.
 	 */
+	spin_lock(&spec->unsol_hp_lock);
 	tbl = snd_hda_jack_tbl_get(codec, cb->nid);
 	if (tbl)
 		tbl->block_report = 1;
 	schedule_delayed_work(&spec->unsol_hp_work, msecs_to_jiffies(500));
+	spin_unlock(&spec->unsol_hp_lock);
 }
 
 static void amic_callback(struct hda_codec *codec, struct hda_jack_callback *cb)
@@ -10582,6 +10595,7 @@ static int ca0132_codec_probe(struct hda_codec *codec,
 	spec->base_exit_verbs = ca0132_base_exit_verbs;
 
 	INIT_DELAYED_WORK(&spec->unsol_hp_work, ca0132_unsol_hp_delayed);
+	spin_lock_init(&spec->unsol_hp_lock);
 
 	ca0132_init_chip(codec);
 
-- 
2.56.1

