Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196296;
	b=FM3TXUxfDoKlvhXHsZdQhejjcTkx3CEJ0mv86viUz1HNFK6v8qPZqZ1QUMmNlWLOL8IB
	 xxwPRf7BlobToIv/rL2K9+AKltSHOc9ZomONuvCPNJWQXIDVDA5Q6hKNOEmJqUmZTnhuz
	 qfGQOsh4tizI7rB2t16gtVCz6n0mRTtiTlo9kfUKPu3J1XJ1xutyf2bO3t1y4TKFZZwEm
	 rh1qWvU4HAvFE94T0wPNWQUDs0BjJLMF+jJI3t4EGjWrQyp3YmEV4NQm0J7+z5coZfYeX
	 29ECybATJw5BoLyWpzE/ek1rK/5IkDLcgBFcJ+qQeMPfsDtiXUn2Q3ncZ33GJhWw4cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gZRS8pzRZ3WPkii2fMKD74K75DUl7DtR1FruklDd/u4=;
	b=v3dLFHsQnzdEWucp0DcCDOHhZ9EC/ABecSL1x+g2sOhzxtIHB/PAuYQN6Nl9OydB0aBj
	 P48Yh1AUjkke+hjZndNaQdtBF6sCKaTmqlasFJ1LHUBj10Q4z1alc1AkjJ7imSkT416Hy
	 IoQr70YxEp46GppQUWwiCHgVV1LBWS1y3oH9TECC+VuB2bn6PtvOtuphHK2ampcY2thGB
	 pFbXE4wHtN0wglQn7C9ya7geTSmra5LrdZxwxKu6ttp9z2CrzrnS2LxXMUE0kYQh9u1oQ
	 57VK2EQai8n++jO/6jfGrEeMheIi22OmXsjrTOTIu9FZhQ5mCNk6T0ESHyNy5eHhZ4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSmEn2pC;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25480606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25480606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSmEn2pC
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38747f42472so4167035eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196294; x=1797801094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gZRS8pzRZ3WPkii2fMKD74K75DUl7DtR1FruklDd/u4=;
        b=pSmEn2pCCWwZjmg6wi4MstiFlC08A/OqoL62pB4C//JMjbvU3QEonmSQ6cChlJpzqb
         mRSB8l7/PAeW76h/fxBUAGcJBEKqctcY0yGFs1KGTtk7+vxfOtGjzWr1WTiSj+xvQ6hs
         uzY0cL+z4A5MJEDo11RAS+os14ymR8S2nqGMp8Do8i6H6Kwn4ow6V5x3EASD7mOwu2Jh
         PQKlROyuTyOPVenhzoNV+nrDt4hekzAI50/3KgbXPLt1dTLEI1fvlnmrWC/xOMjpv2XA
         1mowgsiyjl+HcbLBFPVeCRvJ5KUfp5z6Tt8Y5UFJuBKtVOwvr7tySy847yTSfORjIEjS
         1gFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196294; x=1797801094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gZRS8pzRZ3WPkii2fMKD74K75DUl7DtR1FruklDd/u4=;
        b=cKyNHia86oMtSPGwXK+i+O2kbfXjWB7WcwK7kilaRbJaQ3WNQ9gUe4Y6p+w7zIyrKT
         3rfFbzxXkHp9gyj4995Qlha69PBvDqQMRgIH4f/qcUxSxl/eKWKon2FlTn0Q8tXzG+xI
         VywBawSI2Ham4D1/WPvut058pJj6op462xwsyrWIybycfeR5CGl6R5kb67imG2oor17x
         6ZWgYhuwKCwr9iVQ4RsBw5kqf0NfcYbnSiwNKXoqGEmoZgYNt2sFyTVzbWK75RkfVlu8
         gSDyQ7v3m15zKRDup8z26PFZSf3RISBBXQjJAxjB+Qz0405sbcs4HEjtUkdbFI4ecXhO
         fKVQ==
X-Forwarded-Encrypted: i=1; AL+hErHtTz8lHkrgFxB2ft6f6JV7HQrTxkBopnbVrpcj4XKSS8FKb0Tsy0Q2B7JmRAJD8G85GTX8SoGazJ17LF0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmsNi7hlyUtSbRraq8kMjG2UTk1gQWKmbc2A/s18WuKO9NStBB
	o5g7MNIGPviD5VX256Pnu0WxAaPTt5Vcw3m5rMJlSPSUicxG9S3Fc4va
X-Gm-Gg: AZFdTZef+zQG88C//5n2pH6P19CCKTFFJHBcfvUtF8IJrJOZyPruRRZSFquQTnhNUeH
	cMqEtjktjB8ZmoH2En9yqpqH31j9CH5iQMEIF8sqFjrV42/m/zdivdzJPF1eAkR+JmUlsq8kOyB
	Jp0ANug1J1E7XLAyDzcUtEaBJxPt4lA5T30bif8DXHKUKvBiyLJKe3O3za5Rpi+SZR11GItuxMf
	/DyLO56eiquzJmUq/SPRo+XstqkgFrXnIGkpCLculvCHPBUPWbU4t2SH8SKaEiM4Myt+J2/te7b
	n7cFwVoMmAF9+gYWhq8ZKQvYYYVZ3DXqX/0TKtZzN8kka5AdFj+mkJKi3v3FMzbn5/aLe9tkbpG
	c8Ydl3nDCaTXk65g0KDJ+FcZW/gpmPM5mVCvm7/HYh0nlctQcWxyJF5N3Boj+vxnE9hdVMic5kA
	HEJ7xaatUQ1vk5hkuN3cwTFgDirx69Xdm/QP5WcWgZTDyLgSImYh5dkndaa69pkImKN1i11ZE8Z
	cggJjwffirqVlWQA3u7JWorbLS74j8oFuo1Ft0T+a+rjpxzzZF9k89FIQizF7L27tvrpO/eQj1s
	xTcO7D4KQsOj8sPC8abkr+ye18C/XLgy80CFErqp1TF7QHIzgzvUIukpQyrD9bWLTSSqVHyfPcY
	YOYCdF5rPiSV/oO4tmAN57ZH2rVKEwj2Cutwb4yk+aPTBLEkSXhiEtGaT
X-Received: by 2002:a05:7300:4305:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-389fc92e725mr4784677eec.6.1797196294192;
        Sun, 13 Dec 2026 13:11:34 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm23146750eec.3.2026.12.13.13.11.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:11:33 -0800 (PST)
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
Subject: [PATCH net 1/9] sctp: send a FORWARD TSN for the unsent rest of an abandoned message
Date: Sun, 13 Dec 2026 13:11:13 -0800
Message-ID: <20261213211121.1036527-2-austin.linux@gmail.com>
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

When a partly sent message expires before its sent fragments are
acknowledged, the SACK that acknowledges them abandons them, as
sctp_check_transmitted() checks for that before the ack.  Their TSNs
are at or below the cumulative TSN, so they don't move the
Advanced.Peer.Ack.Point and no FORWARD TSN is sent.
sctp_outq_flush_data() then frees the rest of the message without TSNs.
The peer waits for the rest forever, holding up the stream, and then
the rest of the association once later messages fill the receive
window.

RFC 3758, Section 3.5, A3 says all fragments of a message are abandoned
at the same time.  Do that in sctp_check_transmitted(): give the unsent
fragments TSNs and put them on the abandoned list, so that the FORWARD
TSN generated right after skips the whole message.  The other places
that abandon sent chunks only see ones above the cumulative TSN, so a
FORWARD TSN is sent for those already.

The unsent rest can be longer than the peer's TSN map, and the peer
drops a FORWARD TSN beyond that, so skip at most that far at a time.
And since these fragments now have TSNs, report them as unsent in
SCTP_SEND_FAILED events by whether they were sent rather than by their
TSN.

Found by a unit test for the I-DATA support in our userspace SCTP
message bridge application, which hung.  Over loopback, it sends a
512 KiB message with a 400 ms PR-SCTP lifetime to a receiver with a
128 KiB receive buffer that doesn't read for 1.2 s, then a second
message on the same stream.  The receive window holds back the end of
the first message while everything that was sent gets acknowledged, so
when the lifetime runs out the rest is freed unsent.  A packet capture
showed no FORWARD TSN, and the reader blocked forever on the partly
delivered message.  That was on an unmodified distribution 7.1.3
kernel with no packet loss or other fault injection, and a stock
6.12.121 kernel fails the same test every run.

The same happened with the bridge itself between two ARM64 boards: 1 MB
messages at 30 Hz with their real 50 ms lifetime, a 128 KiB receive
buffer, and netem delay 3 ms +/- 3 ms and 1% loss on the sender.  With
the sender on a 6.12.121 vendor kernel, a message stopped partway and
the receiving bridge timed out and reset the association 7 or 8 times a
minute, in 6 of 6 runs; with this patch, in none of 3.

The unsent_tail cases added to sctp_ifwdtsn.sh later in this series
reproduce this on net/main.  Without this patch, no FORWARD TSN is sent
and the next message on the stream is never delivered.  With it, they
pass in 10 of 10 runs.  The other two changes have tests too: the
unsent_tail_long cases, whose unsent rest is longer than the TSN map,
fail without the limit in sctp_generate_fwdtsn() and
sctp_generate_iftsn(), and the unsent_tail cases fail if
SCTP_SEND_FAILED events go by the TSN.

Fixes: e5f612969c6f ("sctp: abandon the whole msg if one part of a fragmented message is abandoned")
Cc: stable@vger.kernel.org
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 net/sctp/chunk.c             |  3 ++-
 net/sctp/outqueue.c          | 37 ++++++++++++++++++++++++++++++++++++
 net/sctp/stream_interleave.c |  3 +++
 3 files changed, 42 insertions(+), 1 deletion(-)

diff --git a/net/sctp/chunk.c b/net/sctp/chunk.c
index 0ed251421cda..c69c4a15393f 100644
--- a/net/sctp/chunk.c
+++ b/net/sctp/chunk.c
@@ -89,7 +89,8 @@ static void sctp_datamsg_destroy(struct sctp_datamsg *msg)
 
 		asoc = chunk->asoc;
 		error = msg->send_error ?: asoc->outqueue.error;
-		sent = chunk->has_tsn ? SCTP_DATA_SENT : SCTP_DATA_UNSENT;
+		/* Abandoned fragments can get a TSN without being sent. */
+		sent = chunk->sent_count ? SCTP_DATA_SENT : SCTP_DATA_UNSENT;
 
 		if (sctp_ulpevent_type_enabled(asoc->subscribe,
 					       SCTP_SEND_FAILED)) {
diff --git a/net/sctp/outqueue.c b/net/sctp/outqueue.c
index 3dafa6e6cab3..8523b6663e0a 100644
--- a/net/sctp/outqueue.c
+++ b/net/sctp/outqueue.c
@@ -342,6 +342,39 @@ static void sctp_insert_list(struct list_head *head, struct list_head *new)
 		list_add_tail(new, head);
 }
 
+/* RFC 3758 A3: abandon the unsent rest of a message along with what was
+ * sent, giving it TSNs so that a FORWARD TSN can skip the whole message.
+ */
+static void sctp_outq_abandon_unsent(struct sctp_outq *q,
+				     struct sctp_datamsg *msg)
+{
+	struct sctp_stream *stream = &q->asoc->stream;
+	struct sctp_chunk *chunk;
+
+	/* Fragments are sent in order: nothing to do if the last one has a
+	 * TSN, or was already freed unsent by another path.
+	 */
+	chunk = list_last_entry(&msg->chunks, struct sctp_chunk, frag_list);
+	if (chunk->has_tsn || list_empty(&chunk->list))
+		return;
+
+	if (stream->out_curr == SCTP_SO(stream, sctp_chunk_stream_no(chunk)))
+		stream->out_curr = NULL;
+
+	q->sched->unsched_all(stream);
+	list_for_each_entry(chunk, &msg->chunks, frag_list) {
+		if (chunk->has_tsn || list_empty(&chunk->list))
+			continue;
+
+		sctp_sched_dequeue_common(q, chunk);
+		sctp_chunk_fail(chunk, 0);
+		sctp_chunk_assign_tsn(chunk);
+		/* Newest TSN, so it goes last. */
+		list_add_tail(&chunk->transmitted_list, &q->abandoned);
+	}
+	q->sched->sched_all(stream);
+}
+
 static int sctp_prsctp_prune_sent(struct sctp_association *asoc,
 				  struct sctp_sndrcvinfo *sinfo,
 				  struct list_head *queue, int msg_len)
@@ -1466,6 +1499,7 @@ static void sctp_check_transmitted(struct sctp_outq *q,
 		if (sctp_chunk_abandoned(tchunk)) {
 			/* Move the chunk to abandoned list. */
 			sctp_insert_list(&q->abandoned, lchunk);
+			sctp_outq_abandon_unsent(q, tchunk->msg);
 
 			/* If this chunk has not been acked, stop
 			 * considering it as 'outstanding'.
@@ -1878,6 +1912,9 @@ void sctp_generate_fwdtsn(struct sctp_outq *q, __u32 ctsn)
 			list_del_init(lchunk);
 			sctp_chunk_free(chunk);
 		} else {
+			/* The peer drops a FORWARD TSN past its TSN map. */
+			if (TSN_lte(ctsn + SCTP_TSN_MAP_SIZE, tsn))
+				break;
 			if (TSN_lte(tsn, asoc->adv_peer_ack_point+1)) {
 				asoc->adv_peer_ack_point = tsn;
 				if (chunk->chunk_hdr->flags &
diff --git a/net/sctp/stream_interleave.c b/net/sctp/stream_interleave.c
index 1113b3455369..b0e3baa80369 100644
--- a/net/sctp/stream_interleave.c
+++ b/net/sctp/stream_interleave.c
@@ -1118,6 +1118,9 @@ static void sctp_generate_iftsn(struct sctp_outq *q, __u32 ctsn)
 		if (TSN_lte(tsn, ctsn)) {
 			list_del_init(lchunk);
 			sctp_chunk_free(chunk);
+		} else if (TSN_lte(ctsn + SCTP_TSN_MAP_SIZE, tsn)) {
+			/* The peer drops an I-FORWARD-TSN past its TSN map. */
+			break;
 		} else if (TSN_lte(tsn, asoc->adv_peer_ack_point + 1)) {
 			__be16 sid = chunk->subh.idata_hdr->stream;
 			__be32 mid = chunk->subh.idata_hdr->mid;
-- 
2.47.3

