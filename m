Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812161;
	b=qLeQo0HkcNuiNE3qlJvxa5Ls+8+eirsLl4dVHY744G7DtWI8VNmfFF2QU/UX0SulgySu
	 lM/JUiIp8JKNOoJiQ53ZmNtbDeiomPvCutEwZTOl+e0N70US+Id6HUaJ8Phky6g6s5ZpI
	 rfvL1PVU6enuw6NYTz7kYC56YBGdGDmzSanvCd1tpb6KIa1ASZ9apQBFUQuaurS5VVBBf
	 pZE+2nndfCcFZXrIhrUFnkXqvsnN2s4mh2bOHZuh1muXLkwz6oxc96rMIN3aiwINfqy6O
	 v9cBkZ8fk1lLi3cdlNeZzkNMz3cGF+iEdxMBQBklossHcYyjG7GAM18dwr+riLM3Jfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K+LPb5FMDpTuwWrb2+OXtNubP6JozG8k9kavo8F/qE0=;
	b=jDz+e+utvdyKKQk6IxI4vb4G2WYXlvr8Ral4aRMunYlL8QEq5C6hCkRcfx+ntXFxK+lF
	 lUnCY0lkI75q0lOnOKMt5r2AL3mDMROuHDJTEd4S3HCG/EtnURPkKE3Dgr8NgiltAMS5b
	 v9QX0fn1yu6UyxE/mT1c2rG3fkmqu9PaZOX5zVA3lR89Gqz5H9DLjQEjn9gFF5+8LZN+s
	 D3k5IaXXkY1la/wE+4Nf1waJBM/EXyljWsaBVrcmNEaa9rK+AivTfmNth/zkFbDyU5PZu
	 KW0Nq9fUf+KV0EtyIn5zu3qyoxwSLFtHEMlFqPZa9BhoFo2P+OhACox/PxOiIpkp1Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNuNjYnh;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42BAB60A2610
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42BAB60A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNuNjYnh
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ffcf160dso2831796c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797812160; x=1798416960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K+LPb5FMDpTuwWrb2+OXtNubP6JozG8k9kavo8F/qE0=;
        b=SNuNjYnh61hvzMHflBK1S/rpRoZK90MR3v2oGFc5No0AATipPAgOsLGOe574Rpncfh
         Df64UvBFejLotQpAmRXuIJVUuSFYPD22Y8lbczbDPwscjiiDL2BQEEuzrbwYOtV3+3dw
         u6oeCm+9vBlRCw3fRYJydMLoPQL0qecRxJ1e4bzapCg5w/877ehRMhz+SDGgtSxuiybc
         481P0QMU5VHFuonzSrtSIIiv+SctZ74XWr/5tQmBwHb3I5kWMWYjXDvDkHwKW/yjjXVg
         K4DeKu/MnJFxblAoBo6e9hPHf6lN9IT2V0+p61iILc0C97W5nplFtIRsJkXhuQqYPChL
         L1MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797812160; x=1798416960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K+LPb5FMDpTuwWrb2+OXtNubP6JozG8k9kavo8F/qE0=;
        b=vWumcj5LSKzFKjngdtZ+e+FiERz+AFR41mImLI5z5puTDRZWQBMpHbnd2211pbu7yh
         /bNsxx87hjhEgVVuLmcrWAyCQFzKJ46e3MzMBw9jrZzIYXyabGe1RKaFxYd8wu0dhTxN
         hozPCbpCW2kEg2QEos9crxY4JtNCuU/CBFPFSK2ZuRWcwhZGkyKip6zgoy670HBvwpZi
         rgEpWZHBHOpmj5GogkWambYEq+EboQifgbSisG5eL6e5E35w8KzVrP7Y6rCK4WWdmyC8
         ZWkFGmT9kgtjFmKBuoT1lRUwUWeV6TB+Np2LKR7d1n5dvFGIItxq1Uec0+KEICSt+n0p
         i7vg==
X-Forwarded-Encrypted: i=1; AL+hErGShv3crxkimvhczpTmAQCAtXKDDnAJ/3Smusc5vzIOrQJoVUHDOcCRQprnu6Hu2ICWIQXGY8SZzMZSz+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0vozIhujdmPJCbdhfv1rubxU2uoVYn8SvwPfM1cKdzsTgeJit
	cOAWmCAkjVdjzj+VaRUGBW0yPxYipQgFBEm7k7ZElEo8LjNv80Q80nTUSPFspX3v
X-Gm-Gg: AZFdTZdobACcsNHmlUOoeshu86rmXdYurrMmRMgivXAMoA0Y6TDyecg7NDRrV8zPuGR
	NqTzDah5UiGu4uSdzgImwgYDC9BOMwOhU68QMiXrrUhvjCIkQPOXwDiH+yYkwubSdFkpgj2YETL
	52vS13boS6ZwO39uiqF1oUeaFB5WCJWayLWkgo9pa/zagUMXOuOXLKISUUafQUECJIKLo4Pw889
	V9UTk3lwV4ZtWUd7Z8Zen278OCbmD6/9CnqNG2AAGUeHQv6VBRzweWSvyq8dYA2MoS8WsRGU+SP
	UZsAgOC9FMhPtnW/NvE7O/qMHBH5sLwTF5s2Bu72Y6j7t8eUhWEjKgelnINCzNjlxT5N6bezuma
	siZYDjqAAqE4hNUa4YbrN/nY1tzeHruxVlhtJTydWhNu7ar/SADPHFzhTvj23k+BqBkoG+SLdg3
	uhiqLmUxnGqptXKMLjCChCyxje0M5/fT0Y/plf0QqeMQpGEAVUJ9r5M0cCJtmJQj7qkfxURdnLr
	CcL/wCaV0f5QgdAn+PZ8qkL8VkQCrgVyprQPkFp/Wc0JmwsFES0UyBm24B+UkF9AmxjVXmMWDsF
	f3UHz2fO2abIBfYKiUMAkpyGmsS4UVMStgW9FhSSi6qOY5itcH1tPqOqsiRReXRBFBWpX/+fMEG
	VekUzYC7Mgc/o1/Dh98MDOhl1d7eCwirut47tZq7p4XvSUt2V5UdpVnTsetKMp/4bZ8sjn3pJJZ
	n7Vg==
X-Received: by 2002:a05:7022:b187:20b0:1c6:fb26:839e with SMTP id a92af1059eb24-1c6fb2687dcmr144229c88.9.1797812160371;
        Sun, 20 Dec 2026 16:16:00 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm19239306c88.7.2026.12.20.16.15.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:15:59 -0800 (PST)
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
Subject: [PATCH net v2 5/9] sctp: only start partial delivery when the message can finish
Date: Sun, 20 Dec 2026 16:15:47 -0800
Message-ID: <20261221001551.3139473-6-austin.linux@gmail.com>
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

With SCTP_PARTIAL_DELIVERY_POINT set, the reassembly code starts partial
delivery of the message at the head of the reassembly queue as soon as
enough of it is contiguous, whatever is missing before it.  Two things go
wrong when there is a gap below it.

Partial chunks skip sctp_ulpq_order(), so an ordered message is handed
over ahead of a lower SSN on its stream, which RFC 9260, Section 6.6
forbids.  The message with the lower SSN then waits behind it in the
lobby or the lineup.

Partial delivery also might not finish.  It only continues when a
fragment arrives at or below the cumulative TSN.  A message without
fragments that fills the gap doesn't look at the reassembly queue, so the
fragments already there wait for an unrelated fragment to arrive.  If the
gap was a fragmented message it can't complete during partial delivery,
and partial delivery can't get past it at the head of the queue, so that
stream stops.

Start partial delivery only if the first TSN is at or below the
cumulative TSN, as sctp_ulpq_partial_delivery() already requires, and an
ordered message is the next on its stream.  The next fragment starts it
once that's true.  If no more can be accepted, because the window is
full, the existing call to sctp_ulpq_partial_delivery() on the receive
path starts it instead.

I-DATA isn't affected: it only starts partial delivery for the next MID.

Found with a stress test program we wrote while working on our userspace
SCTP message bridge application.  It sends large ordered messages over a
link with loss and reordering added by netem to a receiver with
SCTP_PARTIAL_DELIVERY_POINT set.  On an ARM64 board running 6.18.39-rt,
with SCTP unmodified, it reported messages delivered out of order on
ordered streams.  Every misorder it captured was a short single-chunk
message delivered after a later message on the same stream, one to nine
SSNs ahead, which is what this partial delivery start does.

The pd_* cases of sctp_inject.sh, added later in this series, reproduce
this on net/main.  Without this patch, messages are delivered ahead of
their SSN, or a stream stalls.  With it, all seven cases pass.

Fixes: d49d91d79a8d ("[SCTP]: Implement SCTP_PARTIAL_DELIVERY_POINT option.")
Cc: stable@vger.kernel.org
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 net/sctp/ulpqueue.c | 30 +++++++++++++++++++++---------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/net/sctp/ulpqueue.c b/net/sctp/ulpqueue.c
index 968d73725cce..6ad23079f654 100644
--- a/net/sctp/ulpqueue.c
+++ b/net/sctp/ulpqueue.c
@@ -407,6 +407,22 @@ struct sctp_ulpevent *sctp_make_reassembled_event(struct net *net,
 }
 
 
+/* Partial delivery bypasses sctp_ulpq_order(), so an ordered message has to
+ * be next on its stream.  Nothing may be missing below it either, or partial
+ * delivery might never continue.
+ */
+static bool sctp_ulpq_pd_can_start(struct sctp_ulpq *ulpq, struct sk_buff *first)
+{
+	struct sctp_association *asoc = ulpq->asoc;
+	struct sctp_ulpevent *event = sctp_skb2event(first);
+
+	if (!TSN_lte(event->tsn, sctp_tsnmap_get_ctsn(&asoc->peer.tsn_map)))
+		return false;
+
+	return (event->msg_flags & SCTP_DATA_UNORDERED) ||
+	       event->ssn == sctp_ssn_peek(&asoc->stream, in, event->stream);
+}
+
 /* Helper function to check if an incoming chunk has filled up the last
  * missing fragment in a SCTP datagram and return the corresponding event.
  */
@@ -497,6 +513,9 @@ static struct sctp_ulpevent *sctp_ulpq_retrieve_reassembled(struct sctp_ulpq *ul
 		    atomic_read(&sctp_sk(asoc->base.sk)->pd_mode))
 			goto done;
 
+		if (!sctp_ulpq_pd_can_start(ulpq, pd_first))
+			goto done;
+
 		cevent = sctp_skb2event(pd_first);
 		pd_point = sctp_sk(asoc->base.sk)->pd_point;
 		if (pd_point && pd_point <= pd_len) {
@@ -1072,7 +1091,6 @@ void sctp_ulpq_partial_delivery(struct sctp_ulpq *ulpq,
 	struct sctp_ulpevent *event;
 	struct sctp_association *asoc;
 	struct sctp_sock *sp;
-	__u32 ctsn;
 	struct sk_buff *skb;
 
 	asoc = ulpq->asoc;
@@ -1084,15 +1102,9 @@ void sctp_ulpq_partial_delivery(struct sctp_ulpq *ulpq,
 	if (ulpq->pd_mode)
 		return;
 
-	/* Data must be at or below the Cumulative TSN ACK Point to
-	 * start partial delivery.
-	 */
 	skb = skb_peek(&asoc->ulpq.reasm);
-	if (skb != NULL) {
-		ctsn = sctp_skb2event(skb)->tsn;
-		if (!TSN_lte(ctsn, sctp_tsnmap_get_ctsn(&asoc->peer.tsn_map)))
-			return;
-	}
+	if (skb && !sctp_ulpq_pd_can_start(ulpq, skb))
+		return;
 
 	/* If the user enabled fragment interleave socket option,
 	 * multiple associations can enter partial delivery.
-- 
2.47.3

