Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196299;
	b=Z04BmhyyHAJXPx2GoFKsq6VVkeIrL7stxm3gKDkUoCumFZSuUXdpP9UDDHLDR6cL9S3N
	 TrrN8YSCgzv4ihVHvfpF55VstQEgHg3sm63gBCfEWx3bEHHmryu4ztjUFuT+gQ6cjMSy9
	 RapL3n+e5sUc08Fl+TH3eiTBqDFajP+MmvqDKsQiL9QMVD0Ifzrq6rxDipHHIAzmW1wSn
	 eSXif7NLqvCT28gEdA3oXKQfxQtwE7BSjfOBAhAFvST8Gam5qS87IVbTxwmvillBzpgIZ
	 ikYeXZOwREwMBJWvDPEombYWUmkUKjvI5BmMLa7QesABeIlEvn7EGRgjIClaE6fjx5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ReYhObs+g0L5xYSxOBgKku4ybJ7G8pcMZBbMnonpuFo=;
	b=o8B+M2GuCD6XI/4P3OMCAcdsl0JORCvys0x80VB7h9zZnscdgDo1Ly8bYLr6ky20heGm
	 JLCme8GvxXs9ZWxdQ+sKlakY/yQGx1fkhfG9LefAU59T2lhziFEhS9E6+TtL/sCqc+hxC
	 4YlYG/4VkMf5tirewgbgWexsg7TtCmxIACojuBsrvupS3lQt6zHJrxQsKE+N2JXkfH1+G
	 y4IX1QDcTxz7KcF3mWZrG91st4zFh3Gzk/P6QVPzSmrMpjx/FLNPPUKXUX/joOcQvujYD
	 aygU7l7UhbC/IhosTSiks15aEC+sM6TgU5fdtJ1+nJucV5+iFbxV/R5I9Sl9bTzJWcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=takUwiYQ;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C27606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64C27606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=takUwiYQ
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-389b2887035so2992447eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:11:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196299; x=1797801099; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ReYhObs+g0L5xYSxOBgKku4ybJ7G8pcMZBbMnonpuFo=;
        b=takUwiYQ1TVmT28p69x8zD5U/b3FVlvWM5S0U7AUx2pfmrT0eSeSN9lLMT8gkrBI5F
         txrGVnIVnmzIoHHBmAEigtHVOLlLMNmZfk6sD8WgnqhVTfJRTL19z1Z/qFfeAIEcXNml
         +SNLCwpJ062bC0JdEVrvaOB4dqPDqWcHzUDwUB7ptb62Y5IdEfP1GGl0wf2+FisPk9iZ
         uJea/iNNMNyQ+kGP3EWhQ3xVjkfRhaVPohGv5/1mR1eStU3+tm6O03rETO4ZBqj8DwTh
         Hs8A3YEMYpIBl/NcHMv3ZAk2ESzp3/EvF0GuxSXG7/49IN86udfBTdLyYorAPDuNSbHz
         nQBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196299; x=1797801099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ReYhObs+g0L5xYSxOBgKku4ybJ7G8pcMZBbMnonpuFo=;
        b=m28zIF7UvXMdkKd2NQnvPAAZUM8AJIGdgt7/bN+oI/cjh+22zM++fOsi52jp1Mpca4
         Q1LBpOs9eKevZSDRZ2cC8UHg4rY5PuirrLS5ojuk02IdC7HSi+4rFswESVa9WABPactY
         ASdlWM55/zTzaGPcWHNb1zY2uKaEgLVU0IQLJrKVHUTEK6V/lxwHOkVNBY2v+QaJc6nT
         gQ5xkXpUDv/RC40+aS5pOgi0bF79Zd8Gj5JscrJmFNlIqpDzdpTlB5hJC4X/UIk1HdvC
         l+BbsCak7E81x4RJtqtQ0UlDAO+ucMAKpXF1rcUDI9Jcqgnu7rCL47HhgpjOLYi33LbZ
         99Pw==
X-Forwarded-Encrypted: i=1; AL+hErHaDKtUWJJ9EgD7qr3+OPcCkfJY+N8hLNcPJqqYh9sWgcOg6KGZMjiSrb7LsO+UIW4TV4DLlQdbXEfUQK4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsG5s6r0sKI4qlDVzVzNd2Liz5C501PbDLazhCH4IXYwEwdP6q
	lEfLcC+Kr7FO5gZ2EjetZKaxnE2R+tiekZPENVPHun5HzPhPeu+1bTzj
X-Gm-Gg: AZFdTZdYLbL+J3/ngQZCrt0r6td5K6fzmh3Cik+Mvwz2nqjjZY+2wUZUxSCJ3ozrwCa
	sUh8A6pzv/FiqxOkq4TP9kc0wSCFCzJ/1AAr9fnDD/wWuiRaaEC8AUVyF2+y8tOkh8M8eoJZJuf
	ehQ2dZNp7luXLQq3NEYWe6DC4t4Gqulo+d2WBzFomq1j5XXEEmy8I462kFWxw7ODXAu0Je7ldHu
	A4jsI2wKetJ79twDgd90yP7auAdim/fcadA1mY69Z17PZJRJ4Vz/aMIXKPXo9B6YQLTqCzFo+j5
	0SPPpa7HkqjQf/4jwbd0vubN6s4Pbxwcmbz4cVRM/1jZ7YCAjurVBG/tkkjJHP1CH8jueo1Z1Nv
	NdDjPEMCWi5aPkcquaSq3zuIZLrn7CUy/q8pP1/lz+COnLWhK67WHO+mcXuXzq/5CqompcE0iR+
	oT2atvOKhp5UmgQflZNzULFXd7x5Vd78jYC+kQ7FSgp5Ll6kYsQNgeiLHD2xB8zrY7G6BaLE9nc
	8sDLAPsNhtT/98Cq27l6LYMmQ6aPo0S2kdYoDOQd0M3Bx3MQJGi3pk27BWntN7OhPppoRy8vbrC
	+XFxImw2ypzc+rFatdK1F8YywTCN8SXfl1mxUpoSMjIJMN85aC3yd060bbxPsJBkzPlTMvcCxqa
	lBtOKxZhbwdMRK61K5MsY7LrgAMUU9G2Gr6YxY3xYPd6v9KRUJ44xomzG
X-Received: by 2002:a05:7300:5b83:b0:389:9f1e:2354 with SMTP id 5a478bee46e88-389fc98443amr4849877eec.34.1797196298558;
        Sun, 13 Dec 2026 13:11:38 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm23146750eec.3.2026.12.13.13.11.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:11:38 -0800 (PST)
From: Austin Schuh <austin.linux@gmail.com>
To: Xin Long <lucien.xin@gmail.com>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Austin Schuh <austin.linux@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net 2/9] sctp: restart RTT measurement when the timed chunk is abandoned
Date: Sun, 13 Dec 2026 13:11:14 -0800
Message-ID: <20261213211121.1036527-3-austin.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213211121.1036527-1-austin.linux@gmail.com>
References: <20261213211121.1036527-1-austin.linux@gmail.com>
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

A transport times one DATA chunk at a time for RTT: rto_pending says a
measurement is running and the chunk carries rtt_in_progress.  The
measurement ends when that chunk is acked, or is cleared when the chunk is
retransmitted.  If PR-SCTP abandons the chunk instead, neither happens:
it's never acked, so rto_pending stays set and no later chunk is timed.

RTT sampling from data then stops on that transport, so RTO stays where it
was, including after a T3-rtx doubled it.  Heartbeats are deferred while
data is flowing, so on a busy association nothing clears it.  RFC 9260
6.3.1 C4 requires a new measurement each round trip while data is in
flight.

Clear the measurement wherever a timed chunk can be abandoned, the same
way the retransmit path does.  Only a chunk's first transmission is
timed, while it is on its transport's transmitted list.  It can leave
that list abandoned in three places: when a SACK finds it expired
(sctp_check_transmitted()), when T3-rtx or fast retransmit does
(sctp_retransmit_mark()), and when it is pruned to make room in the
send buffer (sctp_prsctp_prune_sent()).  __sctp_outq_flush_rtx() also
abandons chunks, but only from the retransmit queue, and
sctp_retransmit_mark() has already cleared the measurement for those.

Found on an ARM64 board while testing an RTO.Min of 20 ms for our
userspace SCTP message bridge application, with 1% loss added by netem
and PR-SCTP messages sharing the association with a reliable stream.
One run's worst message latency was 674 ms, with the RTO backed off
from 20 ms to 640 ms by T3-rtx.  Traces showed RTT sampling stopping
early on the association in 11 of 18 runs, and in none of 28 with this
patch.

The rtt_abandon cases added to sctp_ifwdtsn.sh later in this series
reproduce this on an unmodified net/main.  After the timed chunk is
abandoned, the link's round trip goes from 100 ms to 300 ms.  Without
this patch, the smoothed RTT stays at 100 ms.  With it, it reaches about
225 ms, in 10 of 10 runs each.  There is a case for each of the three
places, and each fails with only its own call taken out.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 net/sctp/outqueue.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/net/sctp/outqueue.c b/net/sctp/outqueue.c
index 8523b6663e0a..4da0da2ca5d6 100644
--- a/net/sctp/outqueue.c
+++ b/net/sctp/outqueue.c
@@ -375,6 +375,16 @@ static void sctp_outq_abandon_unsent(struct sctp_outq *q,
 	q->sched->sched_all(stream);
 }
 
+/* An abandoned chunk never gets acked, so it can't finish an RTT measurement. */
+static void sctp_chunk_stop_rtt(struct sctp_chunk *chunk)
+{
+	if (chunk->rtt_in_progress) {
+		chunk->rtt_in_progress = 0;
+		if (chunk->transport)
+			chunk->transport->rto_pending = 0;
+	}
+}
+
 static int sctp_prsctp_prune_sent(struct sctp_association *asoc,
 				  struct sctp_sndrcvinfo *sinfo,
 				  struct list_head *queue, int msg_len)
@@ -390,6 +400,7 @@ static int sctp_prsctp_prune_sent(struct sctp_association *asoc,
 			continue;
 
 		chk->msg->abandoned = 1;
+		sctp_chunk_stop_rtt(chk);
 		list_del_init(&chk->transmitted_list);
 		sctp_insert_list(&asoc->outqueue.abandoned,
 				 &chk->transmitted_list);
@@ -497,6 +508,7 @@ void sctp_retransmit_mark(struct sctp_outq *q,
 
 		/* If the chunk is abandoned, move it to abandoned list. */
 		if (sctp_chunk_abandoned(chunk)) {
+			sctp_chunk_stop_rtt(chunk);
 			list_del_init(lchunk);
 			sctp_insert_list(&q->abandoned, lchunk);
 
@@ -1497,6 +1509,7 @@ static void sctp_check_transmitted(struct sctp_outq *q,
 				    transmitted_list);
 
 		if (sctp_chunk_abandoned(tchunk)) {
+			sctp_chunk_stop_rtt(tchunk);
 			/* Move the chunk to abandoned list. */
 			sctp_insert_list(&q->abandoned, lchunk);
 			sctp_outq_abandon_unsent(q, tchunk->msg);
-- 
2.47.3

