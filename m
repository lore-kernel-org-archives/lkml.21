Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797707764;
	b=lZFW5gg97O7suvlPLJUYuNbZ/jEt9UiQdWleKjn9JvIaj15hyDj2IKlJYBbsVfG1/Mjp
	 a3/EYT9iRhv2aDDCRQ3LSfX8Rx/i1KWZ/z2AFDREohrjKmr/zUAHDmpVSAgjXl9e3R8vD
	 vqe+yejozLTcPadGxuZwomAiVRA9ixQ9L87Z+7db0BiXCU1zNf+FHXifHHadaUID2lFFa
	 x+XSvcSdhKcAWKDe3Xw52KbJPQ4bZQliDM1PMfIgIVHjEskSuf6XJkKxuV/u7o82Dta7x
	 7wvObnQiSWZeUrowRCLqoD9A/W2uCxDI8uaWRvYfIjw6I7dVWr8cbpT4uIubSkcUA4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797707764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X6Wi8s9Rspyv4xzdNc5Tgzi970MH0QKBDi48zMJGVEE=;
	b=k4P9k0oUR1kdnmTlUBPt4nPR7vBFs679RpheLE+R5taybMzmLyocQZpKN1b2cJh6fe0z
	 ei9QfGlKzaJWhtAS1+hLTtHcUOML0gbiv3thcrgbE4Jgt3IsA9aL2x60/5SdN3UjanO48
	 QCvkKQSNI3vkAlJRCMFgZ47Kl9NQIPhnu1Jll/4eSMIewpCiDUU8AnUo3P8vpRu2ljIDz
	 IttUM9nq9RIfmh85MHK5fLBP0/Lm7fJmabsY6LN/L5+JMU0gaYJpvDej2AzjmhvtA+dCk
	 ucTzG0oVJiCqdzy10gqXDCCPb494LYw+G6iAv3dP0jjohveaX/X85+W2YOv+SW2SsOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=heapracer.io;
	spf=pass smtp.mailfrom=heapracer.io;
	dkim=pass header.d=heapracer-io.20260707.gappssmtp.com header.i=@heapracer-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pnn2Us2K;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E38606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 19:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E38606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=heapracer.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=heapracer.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=heapracer-io.20260707.gappssmtp.com header.i=@heapracer-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pnn2Us2K
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-9247fef930aso172926d6.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=heapracer-io.20260707.gappssmtp.com; s=20260707; t=1797707762; x=1798312562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X6Wi8s9Rspyv4xzdNc5Tgzi970MH0QKBDi48zMJGVEE=;
        b=pnn2Us2K4QxsatPO7wTBGxcR4rsiFQQ9w94l1goYnRhc98R5SC3mUBl36iPajpar8e
         tMZlmKb7E0UNWGNiAfFMsdhUXBvrQJmwExJx5iolZJNuxC+ijW9YIG4ksQGnqxlnRTCS
         7f6JkJkMbUnD+o2m1eqlnLwLnCEsT0HiKhYJOR4XoCvabJtPHUATLXvPV9mgaq151Uue
         8mHGx28rzDH2q7VY9a9/GhzPbT5gQfRF5FY5IgWq3JCWcU4yBODpp4EpeVnHuJZKBRW0
         ZjLBAe4w0OtVSi3w+1RNrKqGqNtwfeLExF23QMEWgYYG+mfIqGKMgIFMBh0UjVn0nNjf
         6xvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797707762; x=1798312562;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X6Wi8s9Rspyv4xzdNc5Tgzi970MH0QKBDi48zMJGVEE=;
        b=Hr5jgep+VWGUJ0VJJdiOR3wj5aRaAnaKOAuBns3n+KIa5Tfi8bRqReb++ag3nMtbJr
         Ty8xUyLYpH905AZY+Ctk2m/QASY8zKE8yG+EQzN0+bl+eOf5jOo6SnsGt3B0QG92uDKq
         l0UnprraKmhMBYzCrLGOsizgAvM+lN+olgIxub8FrUo7uKHB/rZ2ecLW1/k9QpZH1pJi
         xgJ1q86hsKKwYE8p2QD4/yUEa6crCfDpBhcvWn32wXgGFTp5Q0/BCXqloAHZ0HSMysBp
         CNY6o6x79fhMYa1/rlXjjl92g6G4UWlBtm7eqirxs1NJTrOYx2sl3ShAlRPzS9++eQGJ
         w3oA==
X-Forwarded-Encrypted: i=1; AL+hErG9AZ5D0Qh47kmDJvt56xxuh7efuxdLomX6r8DTU7OcHkJ1ImA3WK981lRCGoOlOzTJdhOeQegK3kNagR0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwFSzBrz+mjS+8xXnT3pald89uebFFmxasrMiG+l1s5lh+VOIQ
	xQSGOHHgnTXDs6xVjkO/vOdLPefafFXD/va6S2cXyJm5v9gm+zevPpSd3Gz8hXLuOt7+
X-Gm-Gg: AZFdTZeWmHnulpL00Iyw82pB8Z7IKEk9QSyvUwGzCzJu/8A7dKAMzxHXo8M7YYTvFIJ
	ez4taZ30yV6QBeNlKToedgyuUTPvp0OOK7CEivmoqueFr+HurIvREE+d5utTTtSJxmnj/cRdnUn
	tXQtUbXlDy7aFIuke9PPHTUkz21L0G729QvfNN6rriptedTVuIZaJdnI9sWIBylCwNEFg4/L8U5
	BwL/7FGulLguWivNgcQXQG/lZgMDNbWcxUSKRvw+FM9bmMYsMj6THMYCj6+I7KaXT6rh5fpcBAR
	TnjvrseHQXlRknoOD4Hc+JtLnNCxrQQNc8JqeeQEdwqZdxBhVDd+r7qtS+pNcJXo2n4BMkkSDxS
	EGrUm5aLWSeVFXtelBCGP3v3KY2vPjyzz7edZgdL1GHmByfD+Kiqr6krnmdLg9LMHZxlboMvNTn
	7QW8SxJAL+Ded482GOELVxsSKJ0SAQwhaj6bPnGtMiLXrMKCVtjx1D1/j+H3/HAtDF2PiDJ5V5a
	y6O/2C3juR127G055hiEVnjp+LP7V+uzWiGctvuzwb0J1THKnoviPnQzmVsVsL2rm4vaWlntOPj
	9GzXtQIszCvJggfNJ7fpHtrT87+1yYO1usCdVRmO1XLm438T/xrydw==
X-Received: by 2002:a05:620a:a883:20b0:94b:7909:b201 with SMTP id af79cd13be357-951e0a9d427mr403687585a.4.1797707762137;
        Sat, 19 Dec 2026 11:16:02 -0800 (PST)
Received: from heapracer.io ([152.232.133.162])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95262f128dasm110981985a.31.2026.12.19.11.16.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:16:01 -0800 (PST)
From: Xin Yi Hsu <xy@heapracer.io>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	Kent Overstreet <kent.overstreet@gmail.com>,
	Wyatt Feng <bronzed_45_vested@icloud.com>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] sctp: clear stale outbound stream state on shrink
Date: Sat, 19 Dec 2026 19:16:00 +0000
Message-ID: <20261219191600.90451-1-xy@heapracer.io>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

When outbound streams are shrunk in sctp_stream_outq_migrate() -- either
when INIT-ACK clamps the negotiated stream count in sctp_stream_init()
or when a denied ADD_OUT_STREAMS request is rolled back in
sctp_process_strreset_resp() -- two pieces of stale per-stream state
remain behind:

1. Since commit 2075e50caf5e ("sctp: convert to genradix"), shrinking
   stream->outcnt no longer frees or zeroes the removed struct
   sctp_stream_out slots.  Slots previously marked SCTP_STREAM_OPEN
   during initial setup retain state == SCTP_STREAM_OPEN as well as any
   mid/mid_uo sequence numbers (affecting both standard DATA and
   interleaved I-DATA streams).  A subsequent ADD_OUT_STREAMS re-exposes
   those slots as already open before the peer confirms the request,
   allowing DATA chunks to be transmitted on unconfirmed streams and,
   for non-interleaved associations (!peer.intl_capable), setting
   stream->out_curr to one of those streams when a fragmented message
   is partially transmitted.

2. sctp_stream_outq_migrate() drops unsent DATA chunks for sid >= outcnt
   via sctp_stream_shrink_out() (without calling sctp_sched_dequeue_done())
   and frees/clears their per-stream ext via sctp_stream_free_ext(), but
   never clears stream->out_curr.  If stream->out_curr pointed to a
   removed stream, the next outbound dequeue with a non-empty
   out_chunk_list on any stream scheduler (FCFS, RR, PRIO, FC, WFQ)
   dereferences the stale stream->out_curr->ext, leading to a NULL
   pointer dereference or, if a fresh empty ext is later allocated for
   that sid, treating the empty ext->outq list head as a struct
   sctp_chunk (list_del corruption).

Fix both as a single logical teardown step in sctp_stream_outq_migrate()
for removed streams (sid >= outcnt): clear stream->out_curr if it points
to the removed stream, free its ext, and zero the struct sctp_stream_out
entry so it returns to SCTP_STREAM_CLOSED with zeroed sequence numbers.
Surviving streams (sid < outcnt) keep stream->out_curr intact.
sctp_stream_update(), which replaces the genradix, only runs in
COOKIE_WAIT, where stream->out_curr is always NULL: no DATA is
dequeued before COOKIE_ECHOED, and the stale-cookie fallback from
COOKIE_ECHOED purges the outqueue before returning to COOKIE_WAIT.

Note on tooling and testing: AI-assisted analysis was used to identify
the root cause and draft this patch, which was reviewed by the author.
The bug was reproduced by an unprivileged user on an unmodified v7.4-rc7
KASAN kernel (no kernel modifications or fault injection).  Built with
W=1 (0 warnings) on v7.4-rc7 with KASAN, PROVE_LOCKING,
DEBUG_MUTEXES, and DEBUG_ATOMIC_SLEEP enabled, and verified in QEMU/KVM
against the private unprivileged loopback SCTP reproducer with no KASAN,
lockdep, or list-debug warnings (kernel selftests were not run).  The
standalone reproducer is available privately to maintainers upon request
(omitted from the public post per
Documentation/process/security-bugs.rst).

Fixes: 2075e50caf5e ("sctp: convert to genradix")
Fixes: a5f8a90ac9f7 ("sctp: stream: fully roll back denied add-stream state")
Cc: stable@vger.kernel.org
Signed-off-by: Xin Yi Hsu <xy@heapracer.io>
---
 net/sctp/stream.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/sctp/stream.c b/net/sctp/stream.c
index 30037d0ca160..49d8bda80b3f 100644
--- a/net/sctp/stream.c
+++ b/net/sctp/stream.c
@@ -98,8 +98,14 @@ static void sctp_stream_outq_migrate(struct sctp_stream *stream,
 		}
 	}
 
-	for (i = outcnt; i < stream->outcnt; i++)
+	for (i = outcnt; i < stream->outcnt; i++) {
+		struct sctp_stream_out *sout = SCTP_SO(stream, i);
+
+		if (stream->out_curr == sout)
+			stream->out_curr = NULL;
 		sctp_stream_free_ext(stream, i);
+		memset(sout, 0, sizeof(*sout));
+	}
 }
 
 static int sctp_stream_alloc_out(struct sctp_stream *stream, __u16 outcnt,
-- 
2.43.0
