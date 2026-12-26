Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304162;
	b=dCPDyVYCqBYZsdIAuZpyZSU/H+eQlD5ruKTKrWiRhUOgOofW0BYU3idH9dizIk7YzpQK
	 VRjucrfbvosvfQWFjfEG4sWoPZ318VAbCxrJ4/wFkjahrSoCUIZEz5wEIkj8wFK1NrCKW
	 TCeCbDG+DwPbKksHexK32wq1cunR8EvFVOEkiv63R/dd+3A2TRFI7/2TTpJbvtu0UEZjX
	 A2uWzkiyr7tOAz/3b4KRA9Q7FZCaUQVmKWC6CkROcmyrTk0qAoW5PN7vZTh6t+uFzMAyA
	 tHN6Vii31eoP7TSBy1R4dUlvkyeqG0W9rTWr61XSNf5YtnpIOs0RKzHwJjqDnSriW1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1h09fDXgNTEoP2drdxlcxr1WV2BQkC5vOcOCBipJNjQ=;
	b=rzcrYACZtEqC4dsS22YcfguNHeJzZuFRR4wwOet5JLRZ22bqQldM6HoFmUPQPopOA3Iv
	 a5zjaG0xdAhgQiRNx34yl4yQdEPDagkrgAIeLWyiAF8k7AfowNOMM5F4ljPFhbZGgFIr9
	 9rjHmckmkdXooIHh6rwWaY4741yXUk6d8T0zEtG0/VCxkV40PGkTp+HA+malpiwCN915j
	 plc0esQW5ZC//sZgiIJ62w80I/iSlWjE0/K9Vgt8qguZmdx6LyR+kcP6/hXBBsIl/7ByX
	 gRiDZwoALJAtag8N8lSf9ke7jLHOuTXvr9jk8SuiAZrta+eIgzu90IQDJYSqYXtqJLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L555gWYI;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B20606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 16:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1B20606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L555gWYI
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso888041f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304160; x=1798908960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1h09fDXgNTEoP2drdxlcxr1WV2BQkC5vOcOCBipJNjQ=;
        b=L555gWYI9Uaw6neYpBfo9GRq6lrEkHK4ex2n5qRsS/DzWM+kvP5uwpkhVp6fCfhWtc
         Aiqa6alBR5pLa8HthHuO5JMJXa0hY2HILAAUQmQt+O7sSvtGqW2MGM1NM4SgVF+WYbvu
         tNtEYwnYfefXmCfXDxLmU27J11laiXhhrrgaWUeu47lXK9CAfeBcdBePziizb9eZipV7
         ncpScBq9OGq+jyKSvTkzbNBvXWMCaQGZV7Bgf/XvGYMZ4PQKPRlCQKpnBu5uC3i5wS+d
         6MiJVBRyLEIY/SGV1lfhWg1WkvPC9aK0X3NUR3hY9+KzlCtX5GheMO64ke6cl1poI7B8
         PtCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304160; x=1798908960;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1h09fDXgNTEoP2drdxlcxr1WV2BQkC5vOcOCBipJNjQ=;
        b=vGs5MALr/w/a1is757LaaSyV2PyYqMXlUJ1BnBN8c5fQCnpDRL0Mnp2X0bSlBTS1Cc
         dDp1LBUj7ktEqf7KdWlMLHQoDeuIHGjPmAwJCKsR6BVPdPr/CJWRuwCV2EKO0s95kCOk
         YrO/XAya9XXu47rYrSCUeN5hl7qYOhnsz+abikZBohCd2fu7HBNudfppN4NP9lPpfYbs
         Ilu/AA+PKzYLMTVL5c2iWq0zAp22oAUfDeo193TwDMvFH//p/k7ssyYWbe2j73stg7j/
         gWP7h5Y3hUzJKFsuhhnWDST/axWyCQOJcI4dE7iKpSzls/+TUXzHHWOsC9ddKxTGI0+M
         Xa0A==
X-Forwarded-Encrypted: i=1; AL+hErHGafCWLF0XMwrdk0jXRkljKbofbJhJrWB1kzu1hCzi60cBayrHRTgTgAHPbfv2g36WGNNzModExaHPD0Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5UrLwjGMAnfiqqn9mgdWkvJcR7KE1IITw8chVBwrt/pesupi5
	65Ux/AJ6uxt31nmRqQzr1vHYw7MosH2JNJjVFYKLe+oxmCp5fPdMH7XB
X-Gm-Gg: AZFdTZcE94jOfjrr3qEhARXe5baS9JVwSAlE7tKNrmEJFfPx+noKGlPAiRKms8yyIDj
	kqTncOkX0fBMmhq8Qgq5dNXB2NRozapR9n5FC4uPEOfWmsRkkD4/83POqibTbIGRms5oGLHqaf1
	ZgbuAcujnasaxST6Ja5MPSFYkCmC9LGIsGHx+QmJgLnJbO4rFbVCiOZfUiysj7OLab/e+ZyXzad
	PTXqzJQ3Om9ps0L2T+8nIisfJqVo1t5GfHrL7S9+tm8SdbhS6tX4r7E5nWejqAvOul9xB2th+I6
	WRTrbrY92ORPHfVVpJwsoyVTDLloNtv7zQc1JLqtrFhqlQ2L60+EZlM76VlsxWxD8ufkrav2c3r
	NmFHuOV/L+Q5luW6otqjY+F7yVCSn+645M8HXQku1bzRK7yKxZSkxRX5HlSZfwUSRdMykw+fQ6g
	Z+LzPd5ktDxLb+Z2aUHMyg0TrknR3XETB3nTd4VLUi1nXTWbZeT6yXIq8yKLQGfA9Ix82CxDV1f
	83ICv37f5u+NS6gQmH0+jMbnSlLcmwnF6ECcXXDiQR/PuEgyu/FhgbX91ciZP1BiOlgV6KtAc3x
	SJE6ADNqyfV/wN8SJlyggiQwI/50cnxvN9SLgt7ofeak64r5k3EETRzakhMKHOA7vuChcQo8Ght
	Ewa8yzhvJCISxtpn1u0nXtF6iPYqVd17ovIs=
X-Received: by 2002:a05:600c:34d6:b0:4bd:b775:74e8 with SMTP id 5b1f17b1804b1-4bdcf8bec9bmr245187695e9.12.1798304159591;
        Sat, 26 Dec 2026 08:55:59 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm564548005e9.14.2026.12.26.08.55.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:55:59 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracing: Fix NULL deref in cond_snapshot_update()
Date: Sat, 26 Dec 2026 16:55:56 +0000
Message-ID: <20261226165557.673095-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

A plain snapshot trigger passes no context. If the instance also has a hist
snapshot() action, cond_snapshot_update() dereferences it and oopses.

Fixes: a3785b7eca8f ("tracing: Add hist trigger snapshot() action")
Cc: stable@vger.kernel.org
Signed-off-by: David Carlier <devnexen@gmail.com>
---
 kernel/trace/trace_events_hist.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index 33d4292b4b6f..4f463c2cbf45 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -3472,7 +3472,7 @@ static bool cond_snapshot_update(struct trace_array *tr, void *cond_data)
 	struct action_data *action;
 	u64 track_val;
 
-	if (!track_data)
+	if (!context || !track_data)
 		return false;
 
 	action = track_data->action_data;
-- 
2.55.0

