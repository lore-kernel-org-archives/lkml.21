Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326887;
	b=KhJs7/DaP9dugbyrEp3ooFBtW9IvVwv4A6RlnebgCOtIhFsRIN13F+NvVnJKSmrRODno
	 05nQNAL8ld8TStLzs7BF2Ecb23aR6R7FM9FN8Fhh+0nIWX12n1W8jWEsocUNFWGb36l9J
	 bYxtYVkhLAPpLY0eADIqx7GjOxmhC9nQeTtCaVnFDhm1QDCZWuJPW5RWv+hwafjnHR5LF
	 eBhLpJKjEgGKYu1zv1q2/ABn9k/KKE+2LaRWE1YPEa88UaDz2Icr96xQWYRAA8dBaHb2P
	 9tpH5v1gn3yJIC5JZw0GJnUcDiuzSQ3hfnVtDI8d/9Y6iaEeYDc3XqUQ6xZXbAcaRvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qAFgHU9udfOVK+BcCV6rDUisMRBpUSAAexiunlx8Veg=;
	b=mbN0+Za1lXvQhUxXLsScpZp9trK0cfT31BKcbvjrLgzio6CGhMJY//E6pYKtda2BNR+m
	 6d0Fgjd/dBXIO2XEBe2O1Or7YxZbK14jSfOCcm6HUhDAuRhRX9S0L3l0+TgsQl8COYPSY
	 wWDZVNwd6+DYmsOxlaZ/YxnEqCgkTD7OyvTKWPCfHxOiuWGWdn9tTp6vii2mQ8H38d/b6
	 OJcNPrkVGrtppqqjJHoYYwJKSgVccxDz9KCdvgBnIqiy5rxjfthKpImxM7xgineIPdElc
	 mjVTNv6Z8/txVsrMxQR9Z1pATCEnMivjZftRL85vQpPtin17en3VoB0RTBiB5bKiP8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U+qz+Mkj;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0EE460A2600
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 23:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0EE460A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U+qz+Mkj
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab58f2d41so10074833eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 15:14:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326886; x=1798931686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qAFgHU9udfOVK+BcCV6rDUisMRBpUSAAexiunlx8Veg=;
        b=U+qz+Mkj41tW1lZVMHZZ3uPHtJ214lXzj385aUHd8CrXWD0tHkfRmD8+2ddtk4MXzK
         /HZV1a2Bbg3SEJyoGkPYtARUDmL5bepENrwCqbBGQSFsfl8gZs+LOPY63I1v4TOG/kSx
         MFaosLfy+7THjJ2/gFEO7j7TPNd3zadsmP1I1FVBSxgqjtA0g9hFIPxqpyTLi2LPhOhy
         03lqDvafUfX6PC4xoFLQlY0/XD36e/ABIN2dUcDhfqLUIGibdjIXuic4uhV8MAY6L1f3
         kEKYs9NWP8KLJRKqZY0sQiNdQgzpBtCdHlFOpk5ZKSWZa1UY7K0hSOfmT98ZN4mHWhdm
         AZvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326886; x=1798931686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qAFgHU9udfOVK+BcCV6rDUisMRBpUSAAexiunlx8Veg=;
        b=fXuAktCNgJ7p3sV3gp7mmRLAsVYy1vbqwIqLYIHH4GA5Q6+rkDvFocmSVZnccnZX/b
         hf0y1fsiq/cNBNWriD1hhj/nQwZamcOMDleiXMjMOj013SUx2NGJcX18Luouh9SXKyPz
         z6wEZWUA3XZFfmHSbQ76vnUcRO7+qAOPPCQ9gnBUFeuYiBgKX3RoAboVjqwha+jC36zF
         cJHrarK0XAbkqaISrZP83uQ8BwF1sCLkTVO8UP77m1Y7eMgfrkPZDRyuHTJWij8QxpGp
         zK5N3ehjTQ3AdRAL5TfYfoMbAIgXULDPD8MPKGwr0vFAM9InviQ4Zmaew+0IHQxaTN6z
         T43A==
X-Forwarded-Encrypted: i=1; AL+hErFOWIdR7PSVXE6N281jngv6kscJLbOIpWnP5PtytwqonaD3BdfC/L4xLWDzwGt8T50OhPyOi/NZxawGLfo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpUdm0j3TGsgVUyDK/a6HWB6cvkUE9ZIg2kRI6aRIpljd/LfTx
	WauB7imHOiYv0tRMxe973tFioT813119IDkIDrJug6TDdHH5Pw5ZprQE
X-Gm-Gg: AZFdTZe2Ch7UE6QONoUjqfclZ/YskIdXOCaD18BrPErkY4U2chagZjTujvf2Mi3iNxd
	aTwyLMOd3kcaqaCK4Ix4yjwDlqgkyAjpsGQ0OgfPMD8QIHazo6gUIWQuov5MB9DF6ghsx9KX9Ul
	Vkcg0rsFoZu3mdf3wwbop3Jhn4bfN56VnQgj5ksMTPKWidnBnlwgGSf2cXdKNnJXuqM2eIEonrB
	AeGC9Ed6ylRGlExj9FZD4CAtkHB/C+f7Z9AMVzPisDr6pXWTx1UWC9BGMGJ2mi47QZzpSBXgO90
	zItfUzg4jQQmwcvI7m9fgEAm8ymB5PzNR4lKuvaZnZPOzY0SXe0ylXHEbRv13O52bUh0C9YeO52
	7KGzy/Z+3AL8vwCMJIv2vcC1d/KKPauUMqIwy7yj5O6GW+uMe/k7TaAONTUzjUTZLa16r8KDDUo
	tFbnYZqvq6wsPSsOEj/XzbuLOjJwqRTfak+nlWTJyaS9TORk0DqOluYE/135IV8H8OCJ+vAHD01
	aRIIEqkSm7ktrAfh0SJSNIVdcnH/sa+fYMVVTO8eMopxGVOsLM392CVJlUEd+zqkBjikH0P/QXo
	yvb1jN2fa3/GYz5w36RFhrA8q8gckObsq8kJycZCOc0PZvXVW5G+I38bpPhVDif02cZWd/xOJXU
	B5iL9WQBMtvzRqQv51tZILQTaEGbeYJrzqXQWvTbH7YvnScHctva4g3Gp/CkgFdAV9ftd/KfP8a
	iZjQ==
X-Received: by 2002:a05:7300:541:b0:38a:b962:e631 with SMTP id 5a478bee46e88-38b2796e5c4mr22183853eec.28.1798326885983;
        Sat, 26 Dec 2026 15:14:45 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm10252859eec.19.2026.12.26.15.14.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:14:45 -0800 (PST)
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
Subject: [PATCH net v3 05/10] sctp: only start partial delivery when the message can finish
Date: Sat, 26 Dec 2026 15:14:32 -0800
Message-ID: <20261226231437.304988-6-austin.linux@gmail.com>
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
Tested-by: Minghui Zhang <zhangminghui01@kylinos.cn>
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

