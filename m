Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196301;
	b=r/rVmhLAepGixnIQFA3X53BF/kQKjwoTkQFTyDeHpG9KYyjC4HaPOwkp48ju4ujHSWDW
	 zTEQrFquXg1fNQ/LLC14oC18AtYJlvRy1IWkaR/Zk68VMcJF6/glH7C8cNKQZFWxaFebi
	 IMeq9TAr0sVK26hwix3pshfqdqIakJ6Ty9uwxaiH/VGHshQX/k1A1s0Of3Tpd6y22BZkw
	 d7D4d9N2h/TBuRui7GdWE6S4+jbz/JdDYofBJcV125lOoNh+gmm9TeGrURUP83jHAvF71
	 QR2uRJ93MyWi2bApnt9PQV5l5p4ixv3x+0i+P1rAkd8GNRWopCHsykrb8aYanYegfNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XyKLnvCEW96h3gZ3CrAV22si5vut0OEKcr9MPLN58GA=;
	b=ReJF9Fw+dXM5pMyvRYeSAfAEfmwbEEizNlOnylhAM8JM+Wpxc0n8NcAq/Z9o6M05RMHN
	 ujLpjWjA+vqDQZ3waNauvb10paOaPq1u8qkf+J5D/8S9S0y9tCm1Wta/K1IpHURZbJgvB
	 Dsg4wmPtW38vtZB3x2/Iifedjxc6V+7qV/9Bv2G04J3jKxn/w8rl6/5rOe9EG6ciN1bEL
	 Cxv0GJavk+gY1/6k2HwCbhGd1aDa3d+hjmX78q8/X6IW8E9lRV40uao66VzzZBLlBvasW
	 Ab/lmZ/f0+4q1/etZCJtavYcHwcqC5R0GEgUMB/a7KczOM7f5001H7XwekjqvhflplQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=il4KiKvs;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27896606A68B
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:11:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27896606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=il4KiKvs
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3866a784546so3493895eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:11:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196300; x=1797801100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XyKLnvCEW96h3gZ3CrAV22si5vut0OEKcr9MPLN58GA=;
        b=il4KiKvsazOhrqA+NKMNR5lOurU1a6AWgZbZbksd/RPtMX8W+2cXwOPMt4n7OFrsZW
         xx7H2zQVdY84NUlwfMxd4Xp3ArFghqkyXzKtW8njR2Pv6L0g4D5Tmr8eSgq2jaOHnXrR
         depTbtXEY0JY9CKTsMcc7oZfdsiSGC+xvUvXmt+0eSzGcplbO0szzHpjZ9HGomWC2YX3
         J6owRDx/2mS+ikQrZYzd/isMWPPD7Y5G5Ph5QxOpJiOuj4y833VVuNY/ToxkElSQfxis
         t2F+vQ1MQiNk1YEtdDkvOi32kg+4/b92sGI4Ic+9LwWJddz5YiFAkJ1IxDlMWixB7cLu
         n5Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196300; x=1797801100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XyKLnvCEW96h3gZ3CrAV22si5vut0OEKcr9MPLN58GA=;
        b=n9bKpZ5/bcIMINjdgqKK/HLvgrghE1qzVlMWLNo0OR9SRLnF+kGQA6lbskzT0UYnGt
         9B133iIH7o1+f4piyaBCPXUOvtuLqdXgvadKmXnOSySU61gmNgrN2DsAGwFuZPRq+rsJ
         RyLKyYGkH7UH/zJ+bYCBaRiua2qJH+gJfGhm07ID1WqMGXTLXk4orhof53NFArcgtTna
         nWzsIp4EO6BmX+f5A3EhIe13obOucNfx6BvXRIwNpOtS9JYLcQ9Z1HWI/WVDCYnCmvuI
         iF2SDhpOnIbq0SnyR/KxLMhNp5a1PVtEI/654xC6Jv4BdLsJ1W5kxmJ0N7nFu8JiXYOs
         IXxg==
X-Forwarded-Encrypted: i=1; AL+hErHn6j7ATy/UtScPoezK7iL7bMOq4Th3Petw1sEGzTh3S4AMGPf3zghSkNHNh1sY/b7LjGNfHi6a9rM9Lns=@vger.kernel.org
X-Gm-Message-State: AB4q+uHi4Yrf1RJ9lMJ72HtqS8Ub6I6AIH5S8XVQKDNRE2Ou3+bnNhx7
	2YgNOecY1D7hGZAdXqM71HZsNQ99BhElHFMrzm+gfdr4b7lc8TKUW+JF
X-Gm-Gg: AZFdTZcKbhAFMT1jGzp+eoJt9yMradAoarcJwWffrKxIuDaYovigEHnHTxMNidFj5IM
	1r7GHW5L1ugoN2BYGzaVJVATnc6cUfhTRbx2NkSzd1628iTmMsUtTRNLvOis5pi7dNBqeLKLGfl
	8XfN0LVh59C4jE9C/zjuPEnBAIynYHw6nmQLHa5X6VlhRUoDn1IkY7PlPKzwITADPJ3qeSlzMbt
	o6BK//hsl2vF8Mi+y3MnhqXysOiYBi6TXMAcpDibsKqw1sJ3ERseWMiwsDaMs9/OxNlGrjgq4B4
	Fr/ckcyC8wi8Kw1YvbM6jiA5/AUjITPYv7308/Ks5yqJChtkCYwoPSD3oaTKw9LBa2s0DSR0YPG
	JdN/tAJKMh1s30nHP6V5WRakIKjoqHr3hqUqJO/CdsfM9TxL2tP/kdIYAA+mHc27M2iw/HSuuTx
	ZDEucNkvy3Kv5iTYnomhqBbQI5n2RztFqOKdB982U+gX/RzqaB7UoLRSTEW5zD8tFeuYaCaRdtn
	0cP3+hkBhcFMFpAQbq7dWZq3aRtRMKxkGK7/XC0DrjmqhqnwcrS6KUTJrRhDi+x3RAjnvAZcB6X
	X9UWldqLACCZ+zvEdSuTAAiEMb3rIFwervkeU6r8auqFzx98ddSU+34snv+BE0o3YX9Iz2vR4E9
	KszXiYFhc4A9M+eBtWoKAU4NR00rrXF117dkMWQ2sfNWqRyTmUBcXNJgt
X-Received: by 2002:a05:7300:1486:b0:384:6487:b155 with SMTP id 5a478bee46e88-389f63ca50cmr6650518eec.29.1797196300263;
        Sun, 13 Dec 2026 13:11:40 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm23146750eec.3.2026.12.13.13.11.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:11:39 -0800 (PST)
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
Subject: [PATCH net 4/9] sctp: deliver the lobby first when partial delivery ends
Date: Sun, 13 Dec 2026 13:11:16 -0800
Message-ID: <20261213211121.1036527-5-austin.linux@gmail.com>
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
through the lobby.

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
index b3f9bf3d4c02..96ac3490065e 100644
--- a/net/sctp/ulpqueue.c
+++ b/net/sctp/ulpqueue.c
@@ -119,6 +119,28 @@ int sctp_ulpq_tail_data(struct sctp_ulpq *ulpq, struct sctp_chunk *chunk,
 }
 
 /* Add a new event for propagation to the ULP.  */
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
 /* Clear the partial delivery mode for this socket.   Note: This
  * assumes that no association is currently in partial delivery mode.
  */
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
+			sctp_pd_lobby_flush(sk, asoc);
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

