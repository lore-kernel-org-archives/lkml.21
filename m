Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812160;
	b=KOQmAWbajXuFxWJ9qTDcht45fyfJ01X7RI7YoUyEoERCufP7/R2aCC1C+tzvZxSmQJh/
	 kK0VVuE5eXx7/2QroFbYk1RG8fSAJkPbgX+ktBI5kH86dRC+n5sKSmAGGuOQ/gi+X3/fG
	 TNJMWPxRYKZ0Rua/e60ibnMYygLI6l73TlkqGNdWDrCiBppTpKIzr5cmNfCQKd9aVMdo/
	 nDc5drxg7OrtYafJxyOQe5lZJ2OP/Qh8lm0EOP4HWZfuh1A4UN1UcYeHvFA3GqQwe9ZaA
	 tZr258lvGxOJB0a33Q17kZ7juq6Slxv71jbvgrDrDzE+/ArzYFmJ3gp6mtW2NSQTESA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mpXzadzTzUoGG4TAtWc1aVPSALlAJE4TQrcVdU18HHI=;
	b=paTnzkZl2uWhPS16A0ADFukrQmclMDBZ3DHzlA1Q35u9T3K2Ua4tvjKt4cQTfbLNi7aa
	 JZtU1OJ4eP47yz7X0zVXlwbttAUo4XNhsPDg801fk9T3luiX7OIw3FE6O689UzVwsqPqD
	 /b3OaasGPxidh33+r8BbaOR2PpykNUdN5uN+vBvxL/Jy63mfKKXTvNYK/wBts+HmwetpL
	 wMRlQnXLcP5XIBM+3pbEe2/G7wNrKhHFFdqfCDSwgKU9QGIlGjuV9/17BZfKaBh7TQRtn
	 dI+Be79iywbrydJfKz6UROVbon69574En1/aPoq8Bq3NFfdPmHgSnB3l/o1HgwC2dCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKZlWdnW;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A48606A6B0
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45A48606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKZlWdnW
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a3c08d6928so5508083c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:16:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797812159; x=1798416959; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mpXzadzTzUoGG4TAtWc1aVPSALlAJE4TQrcVdU18HHI=;
        b=JKZlWdnW8DxXcal0GWnvLTxvW9FUik9wvLx6vmUdVN754pRYOlkopBFUCaTpl/iC4u
         FdeJczUw5kzbaL7ko98JcURhALpb8ozkpT9wFdNdZTkIhpUgjYF/pD7h0BUzrQ96n0AF
         JZxNjdxQvmpek0Qg35hdB0/arTz5abADg724lp7aT01ogsY4RZ53JvudcwxTlnHj6vX9
         YFNOlKoaSiNigFAvDDvbsbiHiCBbjEcOkdMdb5E68hXz1WMQ/oME3kn83jacynoHojxN
         7wc/2QY/A1HsGHxf+KAJocPwStwxHCJpXedRT3/kU+/P1jvpsppx3obST6DtgGg16ApH
         l/YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797812159; x=1798416959;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mpXzadzTzUoGG4TAtWc1aVPSALlAJE4TQrcVdU18HHI=;
        b=tBeF3MOU2wgfvWFCMqegOv7Rt/1Ofx+mi+kbUr6VYmPiZ4vPM6Fb4XeP83y9NQlhb1
         9FSdV0ITHVo1GfE04cWK56EKocWoXWs6wXZ44zMvQQdcfc4CAjjf3I396yuaZpO9MPUS
         t1DdD1uXe1uu1ExmrnESdjH+7gQ/ey97tZvnb895M8g4FOEVbz17XxERs2cD9hTOP69b
         1hIiZm6bMbde6utf24wnXzWCEZCVFqDS3hLEv499peccEj/mLgStvh0G4QIQR/JZYmrg
         3+Q09A3MWR67U/6oC+A/koWz1qUhPjR4x3XFY7R9SKLcfgj6EoMZ8C6JQpdn7dE52H7g
         +yrQ==
X-Forwarded-Encrypted: i=1; AL+hErGNRiCa3nJREhamwLMLGcZTdunU9S+RqlqHodqqRBto2trYFl46Z60SU7hRChGKMk33WmnlAMHChK6dXoQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhe1BSyab5zyjRws4iWT3NkS2GaQjfMCvgi/AggwvexuDwuQt1
	swXd6P267A36sMHhhciAAn5AG/Sc9OLNJXxc0HPsj9eu6E++mWAA+Aat
X-Gm-Gg: AZFdTZcdbYX9SifBhS3fZet2xeXJK7lQSI1LTYbdYcXIjFhCnLsp4v08fcInZOJiYwv
	mhdaIB6/nvGTMIZc3Vc7XatZ2wC5riQDLKKbu94awQVmWB0H07YXICf7vsZ4M470L3W6nSPShQ3
	HLCtns2A7Qi7dFJBFIIXuQAdRITUCFLmP+Va/wrcBw75RhblUHZUbIjG2iX+rpgKHtTN1daPcM2
	L22vGubqFRdAX+Ce3feRXe7dAcPIdHYsrLA4iGVJEzj8PdrFNKk4k1t4RF6MpCbU4iEivv7TYpX
	vb7yO6lwrwt3NOAHk+qukgDMMQ4pnVypPyYSQL0pfIa029pBH3tti/VlmQDB5pCcRuqWlsqWMl2
	bMeMWF+lX+oDwwWNoQhLNI9a+O00FaI57BLRK8dL0tJwmDPqogoAlhmWeCVh4kX4/7YFqurajwz
	XDzsf+MbMwQAw1t/Yg2MhuA5SgiAKSxybiybRo8UtK6HJiXFK8lDge2b/mn2u6i0yID5L01vP5i
	6YQazz64tN+9oX+o3ZaFXlpynSjHOVM0s340nhBqokUrvQCzo2PKCbkM0lygdMC1mHZ+KxC4/CP
	viB59Y/g1TKWRYmbhGW59iCf1Wr+3DQ8wQoHuQRK2qOOuTsRmCH8qgTa1bCumrCWmyo2MDFzUD3
	B9/3PWhaVSE9WrpnQftkdGot/XKGOs84x3TbPpAj5UJev+hVFKweBJqFoSpv+b3ykwNtIIazZZN
	iqoFCt/UNRELmG6NZg31GS/YI=
X-Received: by 2002:a05:701b:4184:20b0:14a:5284:1bf5 with SMTP id a92af1059eb24-1c14fc1eb88mr5423366c88.13.1797812159351;
        Sun, 20 Dec 2026 16:15:59 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm19239306c88.7.2026.12.20.16.15.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:15:58 -0800 (PST)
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
	Austin Schuh <austin.linux@gmail.com>
Subject: [PATCH net v2 4/9] sctp: deliver the lobby first when partial delivery ends
Date: Sun, 20 Dec 2026 16:15:46 -0800
Message-ID: <20261221001551.3139473-5-austin.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221001551.3139473-1-austin.linux@gmail.com>
References: <20261221001551.3139473-1-austin.linux@gmail.com>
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

