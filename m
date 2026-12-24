Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089507;
	b=NI1i3kOCzRq69XlU0qpN4Qi7GPC7rLc970ZCPlNM3ptigEooErwRj5cq+iiFH9Z0FH8i
	 Y0diduDbRG4p+Fmb2GYbcwspXS6fpYJnkMf6NYeQ9QPbe2MBfbkHoqwvAuNR392Or1oA+
	 ySGNQ6ZK8WG1KAKi6pR+LDBTbU+QAsRDJ5EV+thIkWTpPnB9qT/gzEKs0nL2Ai7TkRwav
	 bJF9MUt+6I/JOT14A5FT3ELDFWbCX+xyHvZ/9z+7h4azGQIzJdQFyaB4RcJzJr6d895cr
	 ULwGTupgFxAw+Wbjtbyk3wOOC5dsfU095H1AgJGOzLv52/gjBLJph0WZZI3evIMX/2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vUyvsaIwQjRVuhnWyLuhJRYT3rl64i8DRrAXNQmaSPM=;
	b=fyejEt5HuqjgpDtVmGLFNMI5y1MSD0hUqmi8y3fYU64/EKO3XGdUtlZiUAnnSTYPp+Jg
	 pPXNQ2Ch+oCkh7PYZ4FJUD/FlgJLGbnvYix2IaOzeGEZT0ZzLkHEOlvDd10BAe7200xa7
	 VENDjkO18KIK+9GxNB4q2ap4ckTJp/NBjuszDbeK6oZqraa3EmQ7qer6hXoOC88opKbUQ
	 KAlOgopQQEnooAFwhMnHFJhhI3aOInGvg7pEbDe8rvhZ7gHdjIbjvR0d9cwjhc9Sb+dL3
	 +VRNGgLMQJXa/8khs9+QQiG5A9XdSzkh4vyZwAhRIv2H0RAlOk9XVb1s9/c4PWmJwnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GSsVUkJa;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19882606A33C
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19882606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GSsVUkJa
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a3a7cb097so4931246eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 21:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798089506; x=1798694306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vUyvsaIwQjRVuhnWyLuhJRYT3rl64i8DRrAXNQmaSPM=;
        b=GSsVUkJaHq/TEPhqNtNa3MLDA6GczdaK9mKflcqAJoFIL7CmGjHl1RuMIjqXERrB9r
         w43u99kXkoKY5CalhUFcMhgsVQ6FGXS2JyU6/Q91V8xDYtaUVDVlgfW+knjNNVvSr65W
         hPF9kju7F8psu0ivcJGwJERHEETqRqYma8qUG7v9djAsuwMI1yY6AFjcN15p63pCVyvp
         qrrWOmdA0khLc901BFTJppIaw02otiik0p2lgGe/+nIYtjmVg2hPK9u7wiIlTOE9FucG
         JqHeYVTCMWdd9Mq4138lge7uzTVZzEhiQI4zpKoXNyq9na94UMMIi+/DX73v5n/+slil
         jD+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798089506; x=1798694306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vUyvsaIwQjRVuhnWyLuhJRYT3rl64i8DRrAXNQmaSPM=;
        b=cPRqmBf0K5IM+WMCaf93Qc4mTWPFkjXPnLsGxCU9U2uBzI7gp2YORwvwDXXAkHsvhs
         etSzrV8A7tEcUdcfNoIk+HcfMr70h5QSwX6Lp87zAJlYftBz59y0Nz3zBwBubvZTqonC
         ylL78YVmnD4rf1NJBuKOLHYed0hNs7/+j1dwzIKRTvQHGSjTVmIne1h/Zgr1QeVKcaKF
         sbfvQPX3FJaY3s8h1g7XT0aaepHWQk0HEtU3Ye86LpgQ7/a5oDmUhXaXGyH1ynaiI6HJ
         hOZqo01J/wuscvGy4+FUiumFbIPuz5joE44qveaF4yqXWRVdoVuj+6DXMarG02pUeIJn
         pFJQ==
X-Forwarded-Encrypted: i=1; AL+hErHAmIxMuTh+OIv2QP5JQEh8n13CNLzCB1sBCFdIbS5lU/5lGsvXp1o+yaTzMBTjhjqvTttynXcQC2CoyHI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkfoOjR2O1iH9qWTHAM18bJkI2+XRoUu7uHyEoXswwBUpEtDii
	mynFV0y6riayD6aIrT2ux1CTC8DrJwCSKYPr2/GNPENs9xc4ohd/TEqV
X-Gm-Gg: AZFdTZfGkg9DRxT1pWxoKI8ePJ5803BIM8j2XblpMnn4WlLmBAqclaaZmA3vdwXeBsk
	sl/4iZR0xWVgLKUzdxqKCq4VtC+IhSUVM9HzHC5aKMylQsZY+7SR2XQ1jxupK19xbZ7Dr5IhV5s
	Zbx7nAJ1/cVQq77dTOUwkz5SpCuLenoo/mYXtR6xLptZoAeqz3YwyCFbLlmJBrDyi6u42KhQLLu
	rDsDXbcWj40ROe0YrqrArwS47VQkmMFqHjg7jJHZh0EIUePQiGQb/+16+F86IsA1Cd9W/NwS9ok
	Zu1mqtUe9CGOE/mNOBWaV6fWj+nqb5mOWREzmHD8pLgQaTF6zR7M55oaSzL3DE19b91kmoI2POF
	g49iAnw8qrpLot05nu61HSFr03okb/4MnYu1ae0xBr3HUocdViDprws8qApfqr6/sc8dAkplrPc
	6FFngAAk5n7P19m2SwIIR8CquR3SJubpb7GW83B5u4JBEdQaXj4RYxVCOLPRdqyj80r3QUjcoet
	jx6yOkA8rNC4kyX2utNOdiCwI/0HaYkq/qQM68Ra84cNr0AWC0NyTHn4i5erTgJKmx10oNIYVSJ
	/GfoFKZUVFNi8/4Hw7TUAlZvnMpwFMbE+Gd7UEGS5A7VhFo76QgpFY5tp7dijpkC2Dua8Fi7p6x
	a0OBEyk+I+OwPD7grHJu/S5MgnoMX5UXEu7MdSw==
X-Received: by 2002:a05:701a:cc92:10b0:1b7:7637:2543 with SMTP id a92af1059eb24-1c9b3738816mr6649327c88.4.1798089506168;
        Wed, 23 Dec 2026 21:18:26 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:7dbd:9648:a47:5f94])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm54417223c88.11.2026.12.23.21.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:18:25 -0800 (PST)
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
Subject: [PATCH 1/3] Input: ff-memless - fix live updates of started effects
Date: Wed, 23 Dec 2026 21:18:18 -0800
Message-ID: <20261224051820.3549373-2-dmitry.torokhov@gmail.com>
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

input_ff_upload() invokes ff->upload() before copying the new effect
into ff->effects[id]. Inside ml_ff_upload(), state->effect still holds
the old effect, so replay timing is recalculated from stale delay and
length values. Calling only ml_schedule_timer() also leaves hardware
running with the old parameters until a future timer tick, and dropping
dev->event_lock before input_ff_upload() updates ff->effects[id] lets a
racing timer or playback pass read stale data.

Copy the new effect into *state->effect under dev->event_lock, compute
the replay timestamps from the incoming effect, and call
ml_play_effects() so live updates to a started effect apply immediately.

Fixes: 7d928a2b14ee ("Input: unified force feedback support for memoryless devices")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/ff-memless.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/input/ff-memless.c b/drivers/input/ff-memless.c
index 64d7e670abd9..b772be6e5de2 100644
--- a/drivers/input/ff-memless.c
+++ b/drivers/input/ff-memless.c
@@ -467,13 +467,14 @@ static int ml_ff_upload(struct input_dev *dev,
 	guard(spinlock_irq)(&dev->event_lock);
 
 	if (test_bit(FF_EFFECT_STARTED, &state->flags)) {
+		*state->effect = *effect;
 		__clear_bit(FF_EFFECT_PLAYING, &state->flags);
 		state->play_at = jiffies +
-				 msecs_to_jiffies(state->effect->replay.delay);
+				 msecs_to_jiffies(effect->replay.delay);
 		state->stop_at = state->play_at +
-				 msecs_to_jiffies(state->effect->replay.length);
+				 msecs_to_jiffies(effect->replay.length);
 		state->adj_at = state->play_at;
-		ml_schedule_timer(ml);
+		ml_play_effects(ml);
 	}
 
 	return 0;
-- 
2.98.0.rc2.307.g244b56dba8-goog

