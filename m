Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940806;
	b=JAJn4In39nhFFjp0/ULbJr8WT3IsGA9BUrr/1wHCi5DyMvhnzNt56D5DbyBI8ZzLdC+/
	 SHpJQdSsYfVdmXGnWUsgqVERb8ZV/LGhusw1cTOJHQu2QSMC1piJG5Op+CEkxa8Nk41Bu
	 w1cP1JaUYgBSHqyuh0PXu8a1V9V+vJab+yvdugP5BYbn4gkA3VFa47riVFTrlAvK5r148
	 q7I1WYKiM2e/CjswZFTRxBkE6BScxiZBMBPKvFjQWLPbaGorT1ORbYTaRTynrEI7y8JHP
	 TxtAMleih87fY2p/Ldf/i9h9icEjTD4UCkA3ZezrTyAVx36Q7N+SvduFA9XA6Z2MFRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C9Q6qHpQpDdL46Asd6OXI/OexDDOidPSHUk0MZEAR6Q=;
	b=IiGdRcszYRZqfQpkrw2kN7pD+MS7XjZ6t7Suu2ozxqd7AJBzBDGU1g3rwiPcnyp3NcwD
	 HO3sjgAlPCEmgUbhpdepuvZA9qfENjRLzMa9dP35CVWX5Q2nZDxlfszMbZ7WwTBj7l4lI
	 /baCbsCy9jciTLhgDnXCjXrLlbQ6UcBxz0gZCJJfIOlGZjSaDU3mp5ccy5h35fwo4Bb0i
	 kpr7MOPo6eP1aUHa+kol1mHJ6KVSErvafSlYLG9pWSy5kIHQWStiAFawA99kJe0RWNFnq
	 D0NY0cS48G8HR+MT1k3huy5amaKa2oKLpMD7HI3LE5CxEZSOC4qqZ4OxON2NE0XR3Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=esTbuRG2;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20682606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20682606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=esTbuRG2
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f554371927so6722905ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797940805; x=1798545605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C9Q6qHpQpDdL46Asd6OXI/OexDDOidPSHUk0MZEAR6Q=;
        b=esTbuRG2mWYbNKUjcVXh3/q+0Hk8A/o/HJ4p2vQQsPLsgK1UyS7TdFMgG/N0z4KnEt
         iATIvgbYDKzp64wo+VA6ges7sI2uqJP/7RrAB/WMtf6P5oOBVnM20Cxjcpf+EgUgDK0L
         VSkxS7MhslAia9xAciJos2/z+RiKIV+eqkTXFQlT21cSo6tNVHazLoGZyJDUZAwyeHaq
         ej9NqHn9B4GCvh4sXbQbN8RKFtNKZah6bSm66PFV1Aj4JdkdNtrOG8aJxk/6Nwey51oW
         Wb0kKrx587ap+XEXfvLlcMn/g3WcX0hSRv8gp4uvE1kxd9fA6XD8cElUoSP3YK9oA4D+
         31Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797940805; x=1798545605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C9Q6qHpQpDdL46Asd6OXI/OexDDOidPSHUk0MZEAR6Q=;
        b=FWxzLLm3k4mxMboT07a81EWR4emxxlI+Dh8BB9FZ9q8GATvJppthIMWzxCvruFCB4k
         rnZEhqSKbaxU63R9vR36rNnm2xGgfMie04ucFttE7NO1YzXLkgfdggw26FLC24blNmuo
         tgfCQ/wYT/bvZTXK1MoxOQyNqX/gjc6tRRRTA5hvJBFosVw8gVhUTxcODmf128ouUDgo
         gBnmMxWiFpVKm6ggaOeHaZ4tXDsvow04XaRWyEmjTiSMiO42WNRkZNRp3Pwe/W2SczQr
         fB0+GrQomm6+qnFwOkEYdehHAS5v6GzutkUXgGTW9yT0eIQTh3H2GF9ha6R2ZWt/b884
         Lcpw==
X-Forwarded-Encrypted: i=1; AL+hErFQQBuQrpqcpqKLtuOU1jt96owJiH13SWw5fDEfHUMHR0rCHmHLIWwVW4aypn2EYd04sgPhHSwu3UUNsYQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTbLqMomIhifxf0nmssPwcvz0zGBqBmW7XOTVdXTvIiDTdBIXA
	ljwaWjkxpWMJi2GaHbMa+VWl05ZM7q/AGTub5xy7VjZfSizChcTdVLNt
X-Gm-Gg: AZFdTZcjurNujjDRVgM3XyFPvfLm0evcnEkvLPiM2bZU3ecHlfP6h6FcpigvqRuZDIa
	8PxXMzLmAmA8GdzUKjhgSC96ovXwAWA7KKFLQN4cfEXrA9EdmL/ZKAArwDBPKS2BUW9DymSjyuJ
	f++TS/Dmti2iwil0TpP1xYzOSMLxm4aGItOTtnaF8v6trJFD0R+F46esjfUX4ozyEC9/XzQwx3J
	aGkeZzCkIt9x2dpEbrH9jUkpFx93nHl2FehXU2e4Hq0cgTbS4t38shc+j+BDVvAq8OBvge7MYwR
	6R/srzLsdLGPt78nVtoFV4fFuXBLmwDLxeMDkYptgqyhx4Sr9P3Tar3nrSuFUmnaYqRWUlHSHuQ
	QsqCiDw5OPRd5Z7ZV0LGMRILHPtJ/DMqfeOiowX6ii3Z018pA+lIOcXIQCL6feS8vCQlOccpIlA
	xCPZjOtHM4ZIBltr/WFfJsOjuVnwxlXkZIdODcueH3M7p+i0XAVWj59Td1CBUo1QUm7WLr/+5MM
	AY1FMczTpEfLxONDh6o5/7Xxgon6GwmSKNp3MPnsqjbz5qugPhBGEBzwZc9yaApcrcP+1xcqGFq
	FBABx6QqC2Ne/QuBmaqdgxfbQJdoCVVgtKiqSa6dSE1RX6DSsy6YoQLWqaKvRwKMfjtvZRE95Mv
	J6XBk1YUp0OIH0VIHlCf9ZjeQJXo/Dl5tyaxoHtxpTQIfpBtxsafrXxZh8BpE03g+eGKNBF8LlY
	/vDiJsP8GE/SMnbhJY2SQCOg==
X-Received: by 2002:a17:903:41c1:b0:2e6:f3ed:a551 with SMTP id d9443c01a7336-2f77213cc78mr11317055ad.8.1797940805300;
        Tue, 22 Dec 2026 04:00:05 -0800 (PST)
Received: from localhost.itotolink.net ([1.53.115.97])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm67334215ad.60.2026.12.22.04.00.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:00:04 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: netdev@vger.kernel.org,
	linux-afs@lists.infradead.org
Cc: dhowells@redhat.com,
	marc.dionne@auristor.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	linux-kernel@vger.kernel.org,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2 3/4] rxrpc: Fix leak of conn ref if a CHALLENGE is queued for an aborted conn
Date: Tue, 22 Dec 2026 18:58:06 +0700
Message-ID: <20261222115807.289718-4-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222115807.289718-1-ihopenre@gmail.com>
References: <20261222115807.289718-1-ihopenre@gmail.com>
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

rxrpc_post_challenge() takes a ref on the connection for the CHALLENGE
packet that it queues and rxrpc_process_event() drops that ref after
responding.  However, if the connection has been aborted by the time the
work item runs, rxrpc_process_event() returns early without dropping the
ref and the connection is never freed.

For a connection without security this always happens:
none_validate_challenge() aborts the connection and the packet is then
queued anyway, so a peer can leak a client connection by sending a single
CHALLENGE packet.  The leaked connection keeps its ID, so if the bundle
subsequently replaces it with a new connection, destroying the local
endpoint hits:

  rxrpc: AF_RXRPC: Leaked client conn ffff888002ce3800 {1}
  kernel BUG at net/rxrpc/conn_client.c:64!
  RIP: rxrpc_purge_client_connections
  Call Trace:
   rxrpc_destroy_local
   rxrpc_io_thread

The ref is leaked in the same way if the last socket using the local
endpoint is closed before the work item runs. __rxrpc_use_local() then
fails, rxrpc_process_connection() does nothing and the packet stays on
conn->rx_queue, which is otherwise only purged once the connection has no
refs left.

Fix this by dropping the ref in the aborted case too and by discarding
the queued packets if the local endpoint is no longer in use.

The bug was found and this fix was written and tested with the help of an
AI coding assistant (Claude).

Fixes: 5800b1cf3fd8 ("rxrpc: Allow CHALLENGEs to the passed to the app for a RESPONSE")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 net/rxrpc/conn_event.c | 34 +++++++++++++++++++++++++++++-----
 1 file changed, 29 insertions(+), 5 deletions(-)

diff --git a/net/rxrpc/conn_event.c b/net/rxrpc/conn_event.c
index 474db9952b11..8f20bd487c35 100644
--- a/net/rxrpc/conn_event.c
+++ b/net/rxrpc/conn_event.c
@@ -262,6 +262,16 @@ static int rxrpc_verify_response(struct rxrpc_connection *conn,
 	return ret;
 }
 
+/*
+ * Drop the connection ref that rxrpc_post_challenge() gave to a CHALLENGE.
+ */
+static void rxrpc_put_challenge_conn(struct rxrpc_connection *conn,
+				     struct sk_buff *skb)
+{
+	rxrpc_skb(skb)->chall.conn = NULL;
+	rxrpc_put_connection(conn, rxrpc_conn_put_challenge_input);
+}
+
 /*
  * connection-level Rx packet processor
  */
@@ -272,16 +282,18 @@ static int rxrpc_process_event(struct rxrpc_connection *conn,
 	bool secured = false;
 	int ret;
 
-	if (conn->state == RXRPC_CONN_ABORTED)
+	if (conn->state == RXRPC_CONN_ABORTED) {
+		if (sp->hdr.type == RXRPC_PACKET_TYPE_CHALLENGE)
+			rxrpc_put_challenge_conn(conn, skb);
 		return -ECONNABORTED;
+	}
 
 	_enter("{%d},{%u,%%%u},", conn->debug_id, sp->hdr.type, sp->hdr.serial);
 
 	switch (sp->hdr.type) {
 	case RXRPC_PACKET_TYPE_CHALLENGE:
 		ret = conn->security->respond_to_challenge(conn, skb);
-		sp->chall.conn = NULL;
-		rxrpc_put_connection(conn, rxrpc_conn_put_challenge_input);
+		rxrpc_put_challenge_conn(conn, skb);
 		return ret;
 
 	case RXRPC_PACKET_TYPE_RESPONSE:
@@ -388,8 +400,9 @@ static void rxrpc_do_process_connection(struct rxrpc_connection *conn)
 	if (test_and_clear_bit(RXRPC_CONN_EV_CHALLENGE, &conn->events))
 		rxrpc_secure_connection(conn);
 
-	/* go through the conn-level event packets, releasing the ref on this
-	 * connection that each one has when we've finished with it */
+	/* Go through the conn-level event packets.  A CHALLENGE also holds a
+	 * ref on this connection, which rxrpc_process_event() drops.
+	 */
 	while ((skb = skb_dequeue(&conn->rx_queue))) {
 		rxrpc_see_skb(skb, rxrpc_skb_see_conn_work);
 		rxrpc_process_event(conn, skb);
@@ -407,6 +420,17 @@ void rxrpc_process_connection(struct work_struct *work)
 	if (__rxrpc_use_local(conn->local, rxrpc_local_use_conn_work)) {
 		rxrpc_do_process_connection(conn);
 		rxrpc_unuse_local(conn->local, rxrpc_local_unuse_conn_work);
+	} else {
+		struct sk_buff *skb;
+
+		/* The local endpoint is going away, so nothing will process
+		 * these packets.  Drop them or a CHALLENGE would pin the conn.
+		 */
+		while ((skb = skb_dequeue(&conn->rx_queue))) {
+			if (rxrpc_skb(skb)->hdr.type == RXRPC_PACKET_TYPE_CHALLENGE)
+				rxrpc_put_challenge_conn(conn, skb);
+			rxrpc_free_skb(skb, rxrpc_skb_put_conn_work);
+		}
 	}
 }
 
-- 
2.53.0

