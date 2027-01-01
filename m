Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764413;
	b=CffX0zat38d9Ribr8Lq8rCSvefNlBT9u8tilfMYfYoQAVd74yO4QpzBfma7v+0wp+QP/
	 867tjLXfDMW+3HS1cLu5u4vpLhvaYygJrrKU62XuQ+7clRobNNx/2oy7Wfg+TCGbwiUIy
	 K7ZpULosfJln+hoXWOKfl1WmdrwLa4Rsd6nMs5mrfUS/TF3sIW7H8UgE7EVF0t9Hse0Km
	 yuorVt0ELD2D83q55YWQLlIKlsP7RF+o8ScKT0KfvOLmEUuJY9HxMrURWJ1kRZ/lLy6DX
	 orpzouPOK5dF1Fgo9v0UlbyBem43ufIEUVSGV5mDnIF0NNYP6m5kIstKC5gKHgTFgmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764413;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=H733ugAthjmd5dZ6tlEsviEUV3Vn0me6pwsjzWP7KPc=;
	b=F5IPT4K6uwCGA00akoC6qLNPViqJDM93YXaV7X00PLqMhIjLWU4VEvBMUr1Vy4j6TzKG
	 25lKGz8OlSrotlZp2JpRuR4XkhxNw9FOV5cQVVrWXbQPEQoKEYEo4TA0mAiIJf+JNvzHP
	 sv3BOFds6/kkaaOtkRgNFjSlYq5ujMCt+q5qH/IDccOWkwhkdnB1ZPyn+LFKxbjvB4vHi
	 ttwfPPcrWKb/DTiHlQ84V+qEEgyOl0r3Uu+pT1gyN1hK+nlNU1FaQ6AC49GKQdtlkkRSo
	 k+TiUSc2Q6gaFoY8mHakqzqnv50inT+q9BhITHgl48cM8e89h07ILH978jaiSWN/zeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ctD5r5Vs;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0121606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0121606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ctD5r5Vs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798764412;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=H733ugAthjmd5dZ6tlEsviEUV3Vn0me6pwsjzWP7KPc=;
	b=ctD5r5Vs/rjXgYK/pdFCj6ArVr/CVAo7R9tgMBci96iaVVARI8wTGdBdzyegvrlR9rMgqP
	oBTyNVWD9eVfcEw8e9tV1KonGsfQsHBbaj3U15Nk9jLngdYZCTvJra5GW0cGh9V6He8IHI
	7a4xXC1Mcv34xhYAylhZxvvsqu4IX4c=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-145-CzAG2feBNSCCz7dONxB45Q-1; Fri,
 1 Jan 2027 00:46:48 +0000
X-MC-Unique: CzAG2feBNSCCz7dONxB45Q-1
X-Mimecast-MFC-AGG-ID: CzAG2feBNSCCz7dONxB45Q_1798764407
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 0E386195608D;
	Fri,  1 Jan 2027 00:46:47 +0000 (UTC)
Received: from dhowells-thinkpadp1gen8.rmtgb.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 514C11956088;
	Fri,  1 Jan 2027 00:46:44 +0000 (UTC)
From: David Howells <dhowells@redhat.com>
To: netdev@vger.kernel.org
Cc: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>,
	Jeffrey Altman <jaltman@auristor.com>,
	Jakub Kicinski <kuba@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-afs@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net 3/7] rxrpc: Fix time unit conversion truncation
Date: Fri,  1 Jan 2027 00:46:13 +0000
Message-ID: <20270101004623.2197878-4-dhowells@redhat.com>
In-Reply-To: <20270101004623.2197878-1-dhowells@redhat.com>
References: <20270101004623.2197878-1-dhowells@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

Fix three integer truncations on 32-bit arches in which a time unit
conversion is performed that multiplies a 32-bit microsecond value by a
largish number without first casting it to a 64-bit number.

One of these bugs was found by Sashiko and the other two by Claude-opus-5-5
run locally.

Fixes: 5086d9a9dfec ("rxrpc: Move the cwnd degradation after transmitting packets")
Fixes: 153f90a066dd ("rxrpc: Use ktimes for call timeout tracking and set the timer lazily")
Fixes: 7c482665931b ("rxrpc: Implement RACK/TLP to deal with transmission stalls [RFC8985]")
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261020201258.290827-1-dhowells%40redhat.com
Signed-off-by: David Howells <dhowells@redhat.com>
cc: Marc Dionne <marc.dionne@auristor.com>
cc: Jeffrey Altman <jaltman@auristor.com>
cc: Eric Dumazet <edumazet@google.com>
cc: "David S. Miller" <davem@davemloft.net>
cc: Jakub Kicinski <kuba@kernel.org>
cc: Paolo Abeni <pabeni@redhat.com>
cc: Simon Horman <horms@kernel.org>
cc: linux-afs@lists.infradead.org
cc: stable@vger.kernel.org
---
 net/rxrpc/call_event.c | 2 +-
 net/rxrpc/input.c      | 2 +-
 net/rxrpc/input_rack.c | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/rxrpc/call_event.c b/net/rxrpc/call_event.c
index d97df4dd7995..4def732352e9 100644
--- a/net/rxrpc/call_event.c
+++ b/net/rxrpc/call_event.c
@@ -45,7 +45,7 @@ void rxrpc_propose_delay_ACK(struct rxrpc_call *call, rxrpc_serial_t serial,
 	trace_rxrpc_propose_ack(call, why, RXRPC_ACK_DELAY, serial);
 
 	if (call->srtt_us)
-		delay = (call->srtt_us >> 3) * NSEC_PER_USEC;
+		delay = ns_to_ktime((u64)call->srtt_us * (NSEC_PER_USEC / 8));
 	else
 		delay = ms_to_ktime(READ_ONCE(rxrpc_soft_ack_delay));
 	ktime_add_ms(delay, call->tx_backoff);
diff --git a/net/rxrpc/input.c b/net/rxrpc/input.c
index 776fb96c79f2..cb34b428336e 100644
--- a/net/rxrpc/input.c
+++ b/net/rxrpc/input.c
@@ -185,7 +185,7 @@ void rxrpc_congestion_degrade(struct rxrpc_call *call)
 	    __rxrpc_call_state(call) == RXRPC_CALL_CLIENT_AWAIT_REPLY)
 		return;
 
-	rtt = ns_to_ktime(call->srtt_us * (NSEC_PER_USEC / 8));
+	rtt = ns_to_ktime((u64)call->srtt_us * (NSEC_PER_USEC / 8));
 	now = ktime_get_real();
 	time_since = ktime_sub(now, call->tx_last_sent);
 	if (ktime_before(time_since, rtt))
diff --git a/net/rxrpc/input_rack.c b/net/rxrpc/input_rack.c
index 072e1d9ecb2e..bd29c53af04a 100644
--- a/net/rxrpc/input_rack.c
+++ b/net/rxrpc/input_rack.c
@@ -296,7 +296,7 @@ ktime_t rxrpc_tlp_calc_pto(struct rxrpc_call *call, ktime_t now)
 
 	if (call->rtt_count > 0) {
 		/* Use 2*SRTT as the timeout. */
-		pto = ns_to_ktime(call->srtt_us * NSEC_PER_USEC / 4);
+		pto = ns_to_ktime((u64)call->srtt_us * (NSEC_PER_USEC / 4));
 		if (flight_size)
 			pto = ktime_add(pto, call->tlp_max_ack_delay);
 	} else {

