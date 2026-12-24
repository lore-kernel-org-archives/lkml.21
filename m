Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089508;
	b=Z6vj0Gm2e9UO4nAR3Pc99lL0Y/4XEY7O0tmH4cGbwJ0jF+abs5shTh26nCdokwz5I8P+
	 3TGWPK0PftpJMf3dEB8Yh0W2jkDZTtpZUJZj5QaAgZB/WnZRqYH/DcLJUwhQ48naZmMVL
	 hmU5ATkbIRfWtwDKF2fzJ3Ao1G8Vf/yiivnJolKG+iu3G5/REDpcTqbjFBN4R9/WlPkD1
	 aRE+OdtzW9ycKkwxLbVMPUYplPBm+iw+mc2xTbfOYhK7/flWNDzgIVpPjcaYhLm0LdmAr
	 7Zehn5nliLVrFHS+A6IHckkCtnZGZ2HWtIV0BI72wZN2g/aM3T5hWGJMmvxaIFMIeHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VwB1DWO840IXz4iPfstW6femXUYlYvynfeU9KfvWwec=;
	b=DhXimnek1Psz/qzxRqWP9j0Z1U81FBVRMjxDajB8H+UID05DXHGrlmxAM7SQSYvRvb+y
	 41zzoT1Jwg+KNCOnoxx3GrStpw3WreERTXXa4okfvA7bdMNY1hBkXXA767sjvangjULAn
	 JhaHwO3xPiH/3+mpjt1zuI5JPvfO6YNg1FpXVMvpIaNEi/0e/E0v1eSc6GmB/rGrPurHw
	 SXBzTTx4trEilaxBKo3bXC173DswZfbWkbMAO5Ctspi0qfaR6Gjd17h+od4JrBhJuTjdB
	 FkDFfqWS32St6kk1LNdLWREbzVmdvU4Yxhjq7VJ4AKMVa4UDUTPcZp0mAKm73XySxrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zYxlag71;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAEA606A33A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BAEA606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zYxlag71
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38af265f23cso5010382eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 21:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798089507; x=1798694307; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VwB1DWO840IXz4iPfstW6femXUYlYvynfeU9KfvWwec=;
        b=zYxlag71FCIXygVpfS6jnYg5YSh2E6DXLc3QstTUpEkrC1dABy01Uo6+JFzKuu5XQc
         /uXYJAuy5S5pohd8a6fWxBDcnqgIHwH5r02sK1be+z9ruUGBh34FT7hv//FqPDK3X0Za
         8a/GjUQVyWy8pkSYqZSYrjIueAxYz4WTBKnNjSIiEb4QxX7w+pRVterqFArbgAMHF7of
         1gXmZYH68NyIp33eNz6s8IfE7tYqZjJncaMqxwZp/ts8klitf4y6c2oTNS0M9y6cBkYq
         l34VbWVmGtcnt0U37UorZCq/RJju7O0IBGSCn57lC+0Z7rH7MtTzRu2TTCyjUTfcnu1B
         xZ2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798089507; x=1798694307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VwB1DWO840IXz4iPfstW6femXUYlYvynfeU9KfvWwec=;
        b=fzL/5J+miXf83jutWHhj1cotktynCFbFdbqka9E8908Fh76w4kjTW7b7wt3+UHIUOH
         3Nk9VDyIGQjEwOJadzVFPYK2ZsIvZPQW/RHm13bp8xTj4VApbs5dkCapoaYVkJNN4M+M
         tajg7urUntR+eZ5ZA71QOp2Igsd84K7MX5aUoeS+LeduOt9VSOrSTQoOZUZcIBL+z4LF
         9eDPRTBXP98xPhdwIztdJ+8x9tb5IqFQ0R1pKBpuTSg91gFAm1E3kU5xvp08JGiIt+bZ
         rkcxd4fqJuEge5aNA97Rr7VqJ5UxMCcHz+VFom2zhfqf8ixQsjGeVTyIZfec4HTHVtU6
         obvg==
X-Forwarded-Encrypted: i=1; AL+hErGyiGgnbG3RMej6spCFG2/MUKrojTVY+bTkamLXGipYMsDqu3hbhgCuzUghxZKRBc91OBTjcH5bRTnTxYI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHVl93WzdIRAiqboDWTezO5a6eql04Zrlu2K+0CjhjxZcsjIwN
	Fg7C8wWg90XAVPUmsq3qGYlQ/8owKJjbRexpHBiyQqUX2sLADHZbkeWQ
X-Gm-Gg: AZFdTZd1DaBboqwPaLstawnFxHDu1vPQQESrzVgSkZXjAvxAJZP/s+qOtSeKN8t8y8f
	USAPrghthtwN3LTKSiWbcYAbMFPBqCcG9WOJoR7AyAk9wT7JMFpu2iiitwBz8RBw6yE7pm6sr5+
	B3CYwg9P3YIJOM+DUnxAGHVdhyYHAp+PSNI++0u7/RFZ6bJA5HVWgMYONuAngrLDjUxMA6HQTFz
	xKNvMqDJMYUw650zv5IGq7ntpXYC7YJFa8sGiAtU1LHjgUyJ9EjKXxbOvb+w9ggfoPN/aGziQu6
	TxNeSL0gt5+rifvDEkAJpJvEVQb0rtpZarvWfIbVe6aMRe7RuOhj+eeqBmxjwda8rFOvC8m3E92
	ZNRc0x3BmWTTSnRC4fy0yEfTVR7sNYJ8Qfg2BwP3JYI6tXIvs5j9kWkE26w7IDSzBxhcNgQ+OFm
	7ZSZUAiZpeFqX8gvslEPsTiq3greOZm40YXDTYGWco4eeQakBWk43YaYJP3Vl9jWaaerdJhAqlQ
	m/B1zClIj+8JJs9GXJkSj5IZvxqBFkA5jk3QX17J+GTZ1L2ExgRCzy7aueqGKVZ/taH4AqbSDmB
	lv2kxInxWeOUOLK8IRzuMGpzmKLAxuuLgR6LOQExFuNPNfMI+dm+n9/tVWAjTo6A+sl+szMcbBW
	4ZNpbtA7WMv8xseOqusedY1h7CckT8CyYnXp11g==
X-Received: by 2002:a05:701a:cb8d:10b0:1c4:2ae0:8ee8 with SMTP id a92af1059eb24-1c9b94df814mr7171638c88.26.1798089507368;
        Wed, 23 Dec 2026 21:18:27 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:7dbd:9648:a47:5f94])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm54417223c88.11.2026.12.23.21.18.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:18:26 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Vicki Pfau <vi@endrift.com>,
	Denis Benato <denis.benato@linux.dev>,
	Roderick Colenbrander <thunderbird2k@gmail.com>,
	Sanjay Govind <sanjay.govind9@gmail.com>,
	Griffin Kroah-Hartman <griffin.kroah@fairphone.com>,
	David Heidelberg <david@ixit.cz>,
	Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
	Linus Walleij <linusw@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] Input: ff-memless - preserve FF_EFFECT_PLAYING invariant across updates
Date: Wed, 23 Dec 2026 21:18:19 -0800
Message-ID: <20261224051820.3549373-3-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261224051820.3549373-1-dmitry.torokhov@gmail.com>
References: <20261224051820.3549373-1-dmitry.torokhov@gmail.com>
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

FF_EFFECT_PLAYING tracks whether hardware is currently outputting force
for an effect slot, and stopping an effect relies on it to decide
whether a zero-magnitude update is needed. Clearing FF_EFFECT_PLAYING
prematurely on effect upload or gain changes breaks that invariant: if a
playing effect is updated or restarted with a delay,
ml_get_combo_effect() skips it while state->play_at is in the future,
leaving the actuator running during the delay and causing a later stop
to skip the zero-force command. Similarly, restarting an effect without
clearing a pending FF_EFFECT_ABORTING bit can let the stale abort cancel
the new playback.

Keep FF_EFFECT_PLAYING intact until ml_get_combo_effect() actually stops
or emits zero force for the slot, including when a playing effect moves
into a future delay window. Clear FF_EFFECT_ABORTING when starting
playback, and skip triggering a playback pass on gain changes when no
effect is started.

Fixes: 7d928a2b14ee ("Input: unified force feedback support for memoryless devices")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/ff-memless.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/input/ff-memless.c b/drivers/input/ff-memless.c
index b772be6e5de2..afb7e745d884 100644
--- a/drivers/input/ff-memless.c
+++ b/drivers/input/ff-memless.c
@@ -29,9 +29,9 @@ MODULE_DESCRIPTION("Force feedback support for memoryless devices");
 /* Envelope update interval in ms */
 #define FF_ENVELOPE_INTERVAL	50
 
-#define FF_EFFECT_STARTED	0
-#define FF_EFFECT_PLAYING	1
-#define FF_EFFECT_ABORTING	2
+#define FF_EFFECT_STARTED	0	/* scheduled to play (may be delayed) */
+#define FF_EFFECT_PLAYING	1	/* hardware is playing the effect */
+#define FF_EFFECT_ABORTING	2	/* stopping, needs zero-force update */
 
 struct ml_effect_state {
 	struct ff_effect *effect;
@@ -342,7 +342,8 @@ static int ml_get_combo_effect(struct ml_device *ml,
 		if (!test_bit(FF_EFFECT_STARTED, &state->flags))
 			continue;
 
-		if (time_before(jiffies, state->play_at))
+		if (time_before(jiffies, state->play_at) &&
+		    !test_bit(FF_EFFECT_PLAYING, &state->flags))
 			continue;
 
 		/*
@@ -362,6 +363,8 @@ static int ml_get_combo_effect(struct ml_device *ml,
 		if (__test_and_clear_bit(FF_EFFECT_ABORTING, &state->flags)) {
 			__clear_bit(FF_EFFECT_PLAYING, &state->flags);
 			__clear_bit(FF_EFFECT_STARTED, &state->flags);
+		} else if (time_before(jiffies, state->play_at)) {
+			__clear_bit(FF_EFFECT_PLAYING, &state->flags);
 		} else if (effect->replay.length &&
 			   time_after_eq(jiffies, state->stop_at)) {
 
@@ -419,10 +422,12 @@ static void ml_ff_set_gain(struct input_dev *dev, u16 gain)
 
 	ml->gain = gain;
 
-	for (i = 0; i < FF_MEMLESS_EFFECTS; i++)
-		__clear_bit(FF_EFFECT_PLAYING, &ml->states[i].flags);
-
-	ml_play_effects(ml);
+	for (i = 0; i < FF_MEMLESS_EFFECTS; i++) {
+		if (test_bit(FF_EFFECT_STARTED, &ml->states[i].flags)) {
+			ml_play_effects(ml);
+			break;
+		}
+	}
 }
 
 /*
@@ -436,6 +441,7 @@ static int ml_ff_playback(struct input_dev *dev, int effect_id, int value)
 	if (value > 0) {
 		pr_debug("initiated play\n");
 
+		__clear_bit(FF_EFFECT_ABORTING, &state->flags);
 		__set_bit(FF_EFFECT_STARTED, &state->flags);
 		state->count = value;
 		state->play_at = jiffies +
@@ -468,7 +474,6 @@ static int ml_ff_upload(struct input_dev *dev,
 
 	if (test_bit(FF_EFFECT_STARTED, &state->flags)) {
 		*state->effect = *effect;
-		__clear_bit(FF_EFFECT_PLAYING, &state->flags);
 		state->play_at = jiffies +
 				 msecs_to_jiffies(effect->replay.delay);
 		state->stop_at = state->play_at +
-- 
2.98.0.rc2.307.g244b56dba8-goog

