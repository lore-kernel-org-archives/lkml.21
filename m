Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326886;
	b=oh2iwhPMajc84W6SEY2JJWrW2z7pJ3o89ba7DfGFq1aTRAyerQErX+Dg3+nPBS7tpHMe
	 iPQanI/QPq4Gyp5CyEK1CwLuLAUZQecHCJfaTwU84qZtEeq7adXI4K6yp0EPs+zTnu7LP
	 5RmUQzSWLB99wHfpGB7/wQVxZT8eNSNWsLFvjqBsYz1LhHCsfcltcK2+xRtWUxH5FHIpo
	 5DdwGPJzi1jYl0e7e1DgZottPenrsq/bW+CstY8LBUJ/H/McmOQX7TbQe4e3YvskseTIy
	 EfleBL7xXrrM0C9BNvOiSopBCSe0xbkN6SPkCmVlDWjOeeGFQ9jm1Kz3zW0fujAhXXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X90V02EtulvtEyHDuLwybvIM0+R0pjc0e32wHTrnsUg=;
	b=hqFotmoXyanjZdDz5rvfdMW5rntEOdz5ivwB7wbKGpc9RvPq7y1Cy1jOZ6Uj26emgUUj
	 q+fBtoNxmy9Q1XQ0oFRLh8ltVFk2n3E4xAE2FCPlN9OFF6D5o+8eSgO8Jx5//oqfenYpu
	 6NpOV8UupzNvMbFpPD8TQszBKnN8Y6/8WuPUo7Zj1d/hjJVtDX6WPv5zpis4Z5uzBSD7t
	 9Tp9Y9M6eZc410WC80ltUA3MgdyyNjhE8uBMhQ55N1i79c4GDvHtLDt/nKIjRfmrzsVaH
	 LBdCJdeD87aetdrxEl7re0EuKdHvsKfhjmu4/q6DdqwmacbjkII8yguHbMTIQGlIlWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ng6UWe0J;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7780606A6A6
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 23:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7780606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ng6UWe0J
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38adaf3b69aso4503068eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 15:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326885; x=1798931685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X90V02EtulvtEyHDuLwybvIM0+R0pjc0e32wHTrnsUg=;
        b=ng6UWe0J42Gf2u944ObuCCfy8ufEEtjWgCxwghmyD/GQvXGULOnhh2US8GyCkl1b8F
         F+CW3NdzZ8zMXqFwc4ULbRvCQgzX2i2MAmDeGVXOsVtI6nv+SqU4q1Z9FrfGiiWT7QLy
         JoPgK95+I8Jy6ftjoYVyoaWTEveehqUEEM8KR0b448RD++1Sb8hg/ZYxVk7Y1qhysMHn
         W2RAOi9S9z4NWiOBSjo2ClyRFD6x6pnEiQ+I24O7MbaSGPn/TlBr38a3Z0FgihwIs5jR
         vgaD6d7aESkFcw2d4Zay8tKsNEUF39OLEgRAY2jf0BQhfPcHL31f1JUCddOYdJueQnAm
         rb3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326885; x=1798931685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X90V02EtulvtEyHDuLwybvIM0+R0pjc0e32wHTrnsUg=;
        b=EABjcAMHAz5bRBqh9zYpild+iAI+k7E3ZjejZWNPX8/uRJy2WBqE8JeELgGLUK/v+q
         uwAVQfz13CEwxu8IxOF4WptvoT+ijjMeQQsNdL0teO/nSfK7subioUJRRuUi6chhUHL3
         AUEmAUtXW0jUDAEHAMZWmOeW/cHk6MqVoHdghxzjB+bR45mGIOT5R4AbZC/CAku+OdKF
         2btwTu0RUKVJ2O7DEi9hmz1pI6NRACdONmfRN71ekbNgvcz8oNjKGHPctsK/6Zn20WLF
         ADaJiBxBVFZ67wllMMzspIzBAqxC13mDiCqTw3eja6gBNIgcMXG7LFBCltQ6igeohvuk
         ClCw==
X-Forwarded-Encrypted: i=1; AL+hErGxYLV6oS8vQBd+SCJx/Hbs9uAShdDvGqMQESO6eEdW+yYjrTVNEochoKXaCVMZYAG7SX8+Eyps/htOc7U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMq2nc2LiD+N2sV1p6AolIHLnvP1xfKgaM1hRnrfrZ/EwyIr5C
	CHDhBAsEBOteZw1rxPUXfBYp3bepGq76mz006jHY96yEH1wHcFeBMnZJ
X-Gm-Gg: AZFdTZeBDErJaMZIH54xypJxlywKJBbBtqaeXQiAvx9bTziGzye3GhFzFqF1TZgYPkK
	/+sHd2nCQhUr20PruVPrae7jiTDWi+oQaZRIORqK+DJLCYTfM33ST0bhSBP2KCz1TVcFKZkakqj
	pLCDuQPCIC/F/f1XZfIaXiYFDI4Hg97kb8p9E6MJLvaFngO9pMAXUhb8XvvnDGkut71WmUed87p
	wtG0X9bFW9T/uxfklc995OmdouGo6DyrNwPrqrWvovzZCkoYOesaDASWc3JejikvuGWvp2EO61p
	KKHiftGlNh1jMxkxM5H/HhCzdbeJbc5kc4PdVWUZ/0XwYzc9Qz1Zs3sLLe/goNH4mywamBZq5ch
	FocKTo3MQpg9H1uMNyQsVxqZxbTrm4TdlRqp1qHcnopYuLRdaL++P7BDmLXTyzXrw10GGcfNwtO
	8nDKsgnMKReNt1AaIMySvXbj5dKQt+Pf56pp6oKx6VqEh2PMoGpB6igw1WxeuMqjwfTsibKgA9W
	F9KaWdAIkjO3J0lU699gLD4b+mdizTIXa7SZpXtS8XuG916JF7D++2umeDbGi52VNcRxm7uALOG
	kanqaqL+CGGSZ90YMOI/zh+9EHPtidYf3zI6xDgVDCM3Ebp3ay/2X7UTlL3TO/ZUZVZY3Rz5DCw
	4v1bzCYDXtcsGSx2EkExd/dNm9UUlSkzS0ayRDJkzvZNiBVEx5/ZqIp1vWsPog4G11XStgtcSTu
	2esA==
X-Received: by 2002:a05:7300:80c8:b0:38d:ae9:2fcb with SMTP id 5a478bee46e88-38d0ae936ddmr17367426eec.26.1798326884762;
        Sat, 26 Dec 2026 15:14:44 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm10252859eec.19.2026.12.26.15.14.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:14:44 -0800 (PST)
From: Austin Schuh <austin.linux@gmail.com>
To: Xin Long <lucien.xin@gmail.com>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>
Cc: linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Minghui Zhang <zhangminghui01@kylinos.cn>,
	Austin Schuh <austin.linux@gmail.com>
Subject: [PATCH net v3 04/10] sctp: deliver the lobby first when partial delivery ends
Date: Sat, 26 Dec 2026 15:14:31 -0800
Message-ID: <20261226231437.304988-5-austin.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226231437.304988-1-austin.linux@gmail.com>
References: <20261226231437.304988-1-austin.linux@gmail.com>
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

Messages on a stream with no partial delivery wait in the lobby during
partial delivery, after they've gone through ordering.  Complete messages
wait in the reassembly queue until it ends.

When it ends, sctp_ulpq_clear_pd() drains the reassembly queue before it
empties the lobby.  At that point ulpq->pd_mode is clear and sp->pd_mode
is not, so with fragment interleave on, sctp_ulpq_tail_event() puts the
drained messages directly on the receive queue.  They overtake the lobby:
later SSNs get delivered before earlier ones on the same stream, which
RFC 9260, Section 6.6 forbids.

Move the association's messages out of the lobby first: they all arrived
before what the drain delivers.  sp->pd_mode stays set for the drain as
before, so that it only starts partial delivery again if fragment
interleave allows that, and with it off, the drained messages still go
through the lobby.  And when other associations are still in partial
delivery, have sctp_clear_pd() report the messages it moves out of the
lobby, so that sctp_ulpq_abort_pd() wakes the reader for them.

Found with a stress test program we wrote while working on our userspace
SCTP message bridge application.  It sends large ordered messages over a
link with loss and reordering added by netem to a receiver with
SCTP_PARTIAL_DELIVERY_POINT set.  On an ARM64 board running 6.18.39-rt,
with SCTP unmodified, it reported messages delivered out of order on
ordered streams.  Some of that was the partial delivery start fixed
later in this series, but one stress case only stopped misordering with
this patch; a stock 6.12.121 kernel misorders 4 messages in each pass of
it.

The pd_lobby_first case of sctp_inject.sh, added later in this series,
reproduces this on net/main.  It fails without this patch and passes
with it.

Fixes: ef5d4cf2f9aa ("[SCTP]: Flush fragment queue when exiting partial delivery.")
Cc: stable@vger.kernel.org
Tested-by: Minghui Zhang <zhangminghui01@kylinos.cn>
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 net/sctp/ulpqueue.c | 48 ++++++++++++++++++++++++++++++++-------------
 1 file changed, 34 insertions(+), 14 deletions(-)

diff --git a/net/sctp/ulpqueue.c b/net/sctp/ulpqueue.c
index 04c2c56fcd98..968d73725cce 100644
--- a/net/sctp/ulpqueue.c
+++ b/net/sctp/ulpqueue.c
@@ -118,6 +118,28 @@ int sctp_ulpq_tail_data(struct sctp_ulpq *ulpq, struct sctp_chunk *chunk,
 	return event_eor;
 }
 
+/* Move @asoc's messages from the partial delivery lobby to the receive
+ * queue.  Returns whether there were any.
+ */
+static int sctp_pd_lobby_flush(struct sock *sk,
+			       struct sctp_association *asoc)
+{
+	struct sctp_sock *sp = sctp_sk(sk);
+	struct sctp_ulpevent *event;
+	struct sk_buff *skb, *tmp;
+	int ret = 0;
+
+	sctp_skb_for_each(skb, &sp->pd_lobby, tmp) {
+		event = sctp_skb2event(skb);
+		if (event->asoc == asoc) {
+			__skb_unlink(skb, &sp->pd_lobby);
+			__skb_queue_tail(&sk->sk_receive_queue, skb);
+			ret = 1;
+		}
+	}
+	return ret;
+}
+
 /* Add a new event for propagation to the ULP.  */
 /* Clear the partial delivery mode for this socket.   Note: This
  * assumes that no association is currently in partial delivery mode.
@@ -141,19 +163,8 @@ int sctp_clear_pd(struct sock *sk, struct sctp_association *asoc)
 		 * associations that is exiting PD (all of its notifications
 		 * are posted here).
 		 */
-		if (!skb_queue_empty(&sp->pd_lobby) && asoc) {
-			struct sk_buff *skb, *tmp;
-			struct sctp_ulpevent *event;
-
-			sctp_skb_for_each(skb, &sp->pd_lobby, tmp) {
-				event = sctp_skb2event(skb);
-				if (event->asoc == asoc) {
-					__skb_unlink(skb, &sp->pd_lobby);
-					__skb_queue_tail(&sk->sk_receive_queue,
-							 skb);
-				}
-			}
-		}
+		if (asoc)
+			return sctp_pd_lobby_flush(sk, asoc);
 	}
 
 	return 0;
@@ -171,9 +182,18 @@ static void sctp_ulpq_set_pd(struct sctp_ulpq *ulpq)
 /* Clear the pd_mode and restart any pending messages waiting for delivery. */
 static int sctp_ulpq_clear_pd(struct sctp_ulpq *ulpq)
 {
+	struct sctp_association *asoc = ulpq->asoc;
+	struct sock *sk = asoc->base.sk;
+	int ret;
+
 	ulpq->pd_mode = 0;
+
+	/* The lobby is already ordered and goes ahead of what the drain
+	 * delivers, which with fragment interleave on bypasses it.
+	 */
+	ret = sctp_pd_lobby_flush(sk, asoc);
 	sctp_ulpq_reasm_drain(ulpq);
-	return sctp_clear_pd(ulpq->asoc->base.sk, ulpq->asoc);
+	return sctp_clear_pd(sk, asoc) | ret;
 }
 
 int sctp_ulpq_tail_event(struct sctp_ulpq *ulpq, struct sk_buff_head *skb_list)
-- 
2.47.3

