Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089510;
	b=lB8TUmcWjGM0MBKsXwtjS8K/0uywPg3bKFUgACMVGNJZdYw1suVl4pJBZ1/eTtin8jHE
	 RAd9yBTz3uOC4CpblLpa3k2Ms+Ri2WHr1kf1rO3s6/xWQijHPy3SMWGv+Io4lxAdma9o6
	 ZU5O153tzqcvsLCaBmVZ1I1xjXR554pdC/hVZ586uO+7un+GrXLZOXaL757gsPIi7mL3B
	 TaSbgzpDM0lxMcpjZtwee+WAmNM62RryO4WQfUt/ib8agP0a83kk12SFyyu0Htxcv5jGJ
	 jUbDEyMhFqRoqlJzUD4BOan1g6S8ahTEPBy2mgTquZeeSxB8+JBFQTaeWpaubG+PXVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qmWvwDL2mx+4HSEnDtr4ufbeKx36EBtG63ShhC5mrHo=;
	b=HkRjoA23PgopAGzsZ0Faoc6WaO6lzzh+zKkFiN3PX0pB49m0PebcIUde4+XJTD1YGuWm
	 7WKJcoyJv56qk5hEU6GpT1KQQExQI73c7dO63bBOxG3+P/kzFccplSgkAvxaepZqT8Aw+
	 XEh+cm7Beas9MnISt28NNfzEYnvgqVuOgnluXiiSSrSo9URBfWkIfrrC6oo7U/4sUd1Qc
	 7+3RV9HbeiEGalDx5sdomjv8sX1kpnT7aIOzpnovl3c9a4qrAXdMxcy2GleZ4LBLL6vxA
	 Yja9kvFbN3sbaCVibcM8Gv50fop3nxn6Fn+RXTPfyocOwWTHA/VutlI/mCINz+MoZ1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fluCROTB;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B25DE606A69B
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B25DE606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fluCROTB
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a456f1491so3649820eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 21:18:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798089509; x=1798694309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qmWvwDL2mx+4HSEnDtr4ufbeKx36EBtG63ShhC5mrHo=;
        b=fluCROTBPIjiD3UiUjw9wd2xZZmuqF74QJFwVw3ZqBF7SiyEK45jG5vruyPlB69fFx
         ORWzy3VYWOcb74KcElXLhvaxxP0O5gTZL2k/HLzqQNqMJrIJ7tUsnJ9u5x6reRzWRYve
         lrLbcxIoRI2/5UdPOH2Qd4Nd+f0Nvm3ExNzK8WcRzCitBo+EtcpyBYgYFMardRJyW2X4
         df9o231itdnjTDjHFqnSqBwH4lL963iJJ+LeHsTKfKHJfSLs7PMMXTPMQdtNIfkmC+WH
         WkKxU8xsgf1SIRiTGdvz2Qo0a2fF681v7SflPOY1HMxaqZyOoLuNstLjIYbx1xWZNK0p
         UFuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798089509; x=1798694309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qmWvwDL2mx+4HSEnDtr4ufbeKx36EBtG63ShhC5mrHo=;
        b=WSr5FABAHXs+SDo7AYsQwEb6u3j+s+OAnHCcZb6GVMF2yoIcOysBwN3RCKC5HoGhOI
         dnuIGEJnLqMOvnvX5L192Zo+52cYD3eLkomJsQNYwa4+9ZBaGPmEiMBycR4WZlMfOliZ
         0YdcnUhuXdPbg2l7gDpvPg8X7rJ6N8dd9e6xo0pPPDrp32/mI1yBbZAMIE1TY34retDN
         9aKo2gzh0P1VQy1AVh9g5m3fWFlZWN+d/lrR8IBIiIBBEvfpHhfNio6DpfSKCp6Yfsp/
         95WjYGyUQmKzXOGgwyhQpfUaqK1hyXi25Juh7YCWY2iPwYIHWugG0K0wI+mFpb1Dt+t9
         Spyg==
X-Forwarded-Encrypted: i=1; AL+hErEQ3jHtn2xTXHq90tN7ZFdGozKhhDqugZap9+1Nr7k6HUytjkrpqaZEqnzw6sYYe7pcKxMyqL0pOtDDRvs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1dSJy4zdxvpkysrnjal+5OtqmrP8ib6FobrAIGGucim24YuaK
	M+AdPOEegIUB8S7neBjF/mfaotZWyl211piIzVwDRphhiwffL/hfroj+
X-Gm-Gg: AZFdTZcap3Kmc6VEXmdxWPjsbBlvZLwmZsXH50L27unjlm/gQoN9YDaYYLy4+tcdQ7n
	ZDvAJlhqF4C6D7lVsL9uGtoYloavNonPil/kuFzDfZYdmQXepLBkots3f2bj1l5NB2LxTCcyRUr
	hnw7BgU+laylWVUVc6UaGzxowrahNIl/l+0j2kxrTT1RSvTnc4f+meX2gNhO4KBA3FGO2TVHQD8
	gRqN674BCzgEiCgf8qINK3tRSXKBsNsyxSIthEEhyikIRHdeC73EYQaMe/2SQfREL9ydmnlIDi9
	RBuCJH4N9e17Mt/TMnWMnkTO8xSm5nx+Rkgbi5g9KsgQ5gem75/sOwYceEu7eWnfroevMkms6gv
	KnHPfpd2kwyM+JMtFaeYrJVbkA/lna2HwSR+R52s6mHyIIY0SYX3PF/sMG+8NB69lyjWlDP3w9O
	Byx32zSyR4BpU1v6ywBd9GAtG7qMEqbK/3QP6e7K/WCRWwyZaZ3mDajWvYLfGoqfnbn+i2DgzhD
	iJVVRfszAOY7o2n7jWCHC1bm5sTPfWy98ypvMcsr2a2x0RD/OdJRZC6UaWL3uu+XIbjqALikDz8
	ZnHHC0raANnhrd81EaBNOGs+D8q9zhi1iaJr0l35Ejuv2XJV1u/wgvYXSqorbA+9JWbIg7zgZar
	FZIXG3jHtHFPVWnFJJDX6ywBhbiiz708mhJUl+10=
X-Received: by 2002:a05:7300:546:b0:389:c26b:7cd2 with SMTP id 5a478bee46e88-38b27827efemr10766232eec.28.1798089508738;
        Wed, 23 Dec 2026 21:18:28 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:7dbd:9648:a47:5f94])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm54417223c88.11.2026.12.23.21.18.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:18:28 -0800 (PST)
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
Subject: [PATCH 3/3] Input: ff-memless - fix infinite and overdue effect timer scheduling
Date: Wed, 23 Dec 2026 21:18:20 -0800
Message-ID: <20261224051820.3549373-4-dmitry.torokhov@gmail.com>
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

calculate_next_time() returns state->play_at as a fallback for
infinite-duration effects once any attack envelope finishes. When
ml_schedule_timer() runs on the same jiffy that playback starts,
time_before_eq(now, next_at) returns true and arms the timer for now,
firing a jiffy later and sending a duplicate playback call to hardware.

When a finite-duration or envelope effect has a next transition
timestamp that already passed before ml_schedule_timer() runs,
time_before_eq(now, next_at) ignores it and skips arming the timer,
which can leave the actuator running indefinitely.

Replace calculate_next_time() with ml_get_next_event_time() so effects
with no remaining transitions are skipped explicitly, and clamp overdue
timestamps to now in ml_schedule_timer().

Fixes: 7d928a2b14ee ("Input: unified force feedback support for memoryless devices")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/ff-memless.c | 51 ++++++++++++++++++++++++--------------
 1 file changed, 33 insertions(+), 18 deletions(-)

diff --git a/drivers/input/ff-memless.c b/drivers/input/ff-memless.c
index afb7e745d884..ebea2719f1f7 100644
--- a/drivers/input/ff-memless.c
+++ b/drivers/input/ff-memless.c
@@ -70,19 +70,30 @@ static const struct ff_envelope *get_envelope(const struct ff_effect *effect)
 }
 
 /*
- * Check for the next time envelope requires an update on memoryless devices
+ * Determine whether a started effect has a future transition and calculate
+ * its next event timestamp.
  */
-static unsigned long calculate_next_time(struct ml_effect_state *state)
+static bool ml_get_next_event_time(const struct ml_effect_state *state,
+				   unsigned long *next_at)
 {
-	const struct ff_envelope *envelope = get_envelope(state->effect);
+	const struct ff_envelope *envelope;
 	unsigned long attack_stop, fade_start, next_fade;
 
+	if (!test_bit(FF_EFFECT_PLAYING, &state->flags)) {
+		*next_at = state->play_at;
+		return true;
+	}
+
+	envelope = get_envelope(state->effect);
+
 	if (envelope->attack_length) {
 		attack_stop = state->play_at +
 			msecs_to_jiffies(envelope->attack_length);
-		if (time_before(state->adj_at, attack_stop))
-			return state->adj_at +
+		if (time_before(state->adj_at, attack_stop)) {
+			*next_at = state->adj_at +
 					msecs_to_jiffies(FF_ENVELOPE_INTERVAL);
+			return true;
+		}
 	}
 
 	if (state->effect->replay.length) {
@@ -91,20 +102,25 @@ static unsigned long calculate_next_time(struct ml_effect_state *state)
 			fade_start = state->stop_at -
 					msecs_to_jiffies(envelope->fade_length);
 
-			if (time_before(state->adj_at, fade_start))
-				return fade_start;
+			if (time_before(state->adj_at, fade_start)) {
+				*next_at = fade_start;
+				return true;
+			}
 
 			/* already fading, advance to next checkpoint */
 			next_fade = state->adj_at +
 					msecs_to_jiffies(FF_ENVELOPE_INTERVAL);
-			if (time_before(next_fade, state->stop_at))
-				return next_fade;
+			if (time_before(next_fade, state->stop_at)) {
+				*next_at = next_fade;
+				return true;
+			}
 		}
 
-		return state->stop_at;
+		*next_at = state->stop_at;
+		return true;
 	}
 
-	return state->play_at;
+	return false;
 }
 
 static void ml_schedule_timer(struct ml_device *ml)
@@ -119,19 +135,18 @@ static void ml_schedule_timer(struct ml_device *ml)
 	pr_debug("calculating next timer\n");
 
 	for (i = 0; i < FF_MEMLESS_EFFECTS; i++) {
-
 		state = &ml->states[i];
 
 		if (!test_bit(FF_EFFECT_STARTED, &state->flags))
 			continue;
 
-		if (test_bit(FF_EFFECT_PLAYING, &state->flags))
-			next_at = calculate_next_time(state);
-		else
-			next_at = state->play_at;
+		if (!ml_get_next_event_time(state, &next_at))
+			continue;
+
+		if (time_before(next_at, now))
+			next_at = now;
 
-		if (time_before_eq(now, next_at) &&
-		    (++events == 1 || time_before(next_at, earliest)))
+		if (++events == 1 || time_before(next_at, earliest))
 			earliest = next_at;
 	}
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

