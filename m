Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028816;
	b=1Z8NEBniVfTQ+wmN6BzGeg9uCUYwha30N1bmVARZx7+E1pBFhNFGaXJsTdsmRPtszHRL
	 czE1Cc6TLeNTbsPYCLopa55kajw6TP3ouVbfRcSr0Arpw2styXy4ubI465j2KVa6XOTdL
	 v+zB4E2chGK27zhP4SwHD3EtxZUTCJqNF3bgRlq4fabqEp4/kbGk6Q2rG5VPn0N5cRSzz
	 0hUkQTgl+sk7qTMOY7i7WEmInMAe89sc2esO+mSau/c3xigXDrDBc1zriQvSboaluzHVP
	 w2FYt8gexXnij0fxmpCrm3Ik/FegjXpQCD/3nBlXmsP+Sl0TilVX1GSJYhWlsgg/2Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028816;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=NgJfQ+wUoXENtZVhmy3Zpo0l0I+VRPGxXQjc10qrNAA=;
	b=ek19atPaIbZle32GB/rFOSM5hiw5Lw44KGIR77n+hx3/NNLgNUQLfi5j0i3/cRvdxOfj
	 0PDj/tFlXgQBrQf+Xb0SGcVAXPJsl/hEUeF3pnhqa2LBb1IvUPK4PrjSUoFCqhNoOqKXF
	 uAHURl1Ula68wbVwpdrffWmqTBnP61jsZZRfejPJIGFWKp1ZxUGoq89PSG2yrJNLmqySQ
	 QEa3S8fDlp1uPJrGFUa5tC98dFQaG+fBnOfSRREaA0jjW97ek6II2VZm8ARz3jsC4rFXm
	 YRqlXLUYydNtSLu+1RCrXYEMW1K3iEKryCYO02XveDSxsEpoQVy39CBSergX7d4Mtww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=N4dWdKuc;
	arc=none smtp.remote-ip=117.135.210.9
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 080B1606A320;
	Mon, 30 Nov 2026 08:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 080B1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=N4dWdKuc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=NgJfQ+wUoXENtZVhmy3Zpo0l0I+VRPGxXQjc10qrNAA=;
	b=N4dWdKuclOPRlBACfW+xUysoA3/mp9dc4AnbCXBZhdC6p7D+dOkVoIavmc4VPJ
	J49Pv//2pU0kNmPutrXrlNUrSy73xKWPxxIKvcuAf896++/ECOqTTaF9soFe/bge
	GOqFDrQFXQcSxANLCr/Q/ULd6b8PzIcQrJaZ/6lrJeQsA=
From: Bilal Hashim <AeeSec@126.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH net] xfrm: do not move state_cache_input across CPUs without
 RCU grace period
Date: Mon, 30 Nov 2026 16:52:10 +0800
Message-ID: <179602873084.13688.6020955771339996047@126.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wD3B108OQ1rlPogEA--.13700S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF4kWFyxCw15Gw4Dur4fAFb_yoW5JF43pr
	ZxGry7Kr48Zw40kr17tr1Uurn8C3s3CF1aqrWDCr43AFy5ZryrurnxAFZ0vFW8J3yxJa1U
	Zw4UGrZ8ur45AFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UJxhLUUUUU=
X-CM-SenderInfo: 5dhh2vbf6rjloofrz/xtbBrAF8F2sNOUHiewAA3B

In xfrm_input_state_lookup(), each CPU traverses its per-CPU
net->xfrm.state_cache_input hlist locklessly under RCU via
hlist_for_each_entry_rcu().

When a lookup misses on one CPU and finds an xfrm_state that is already
cached on another CPU's state_cache_input list, xfrm_input_state_lookup()
acquires xfrm_state_lock and immediately executes:

    hlist_del_rcu(&x->state_cache_input);
    hlist_add_head_rcu(&x->state_cache_input, state_cache_input);

Re-inserting an hlist_node right after hlist_del_rcu() without waiting
for an RCU grace period overwrites x->state_cache_input.next while
concurrent softirq RCU readers on the previous CPU may still be
traversing that list. This can cause readers to jump onto another CPU's
list, miss valid states, or loop indefinitely in NET_RX_SOFTIRQ (RCU CPU
stall / soft lockup) when two states bounce between per-CPU lists.

Since xfrm_input_state_lookup() runs in softirq context and cannot wait
for an RCU grace period, match the outbound state_cache behavior and only
insert the state into state_cache_input if it is currently unhashed.
Also use hlist_unhashed_lockless() as a fast pre-check to avoid taking
the global xfrm_state_lock on cross-CPU cache misses.

Found by manual code inspection.

Fixes: 81a331a0e72d ("xfrm: Add an inbound percpu state cache.")
Cc: stable@vger.kernel.org
Signed-off-by: Bilal Hashim <AeeSec@126.com>
---
 net/xfrm/xfrm_state.c | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

--- a/net/xfrm/xfrm_state.c
+++ b/net/xfrm/xfrm_state.c
@@ -1253,21 +1253,11 @@ struct xfrm_state *xfrm_input_state_look
 	xfrm_hash_ptrs_get(net, &state_ptrs);
 
 	x = __xfrm_state_lookup(&state_ptrs, mark, 0, false, daddr, spi, proto, family);
-	if (x) {
+	if (x && hlist_unhashed_lockless(&x->state_cache_input)) {
 		spin_lock(&net->xfrm.xfrm_state_lock);
-		if (x->km.state != XFRM_STATE_VALID) {
-			/*
-			 * The state is about to be destroyed.
-			 *
-			 * Don't add it to the cache but still
-			 * return it to the caller.
-			 */
-		} else if (hlist_unhashed(&x->state_cache_input)) {
+		if (x->km.state == XFRM_STATE_VALID &&
+		    hlist_unhashed(&x->state_cache_input))
 			hlist_add_head_rcu(&x->state_cache_input, state_cache_input);
-		} else {
-			hlist_del_rcu(&x->state_cache_input);
-			hlist_add_head_rcu(&x->state_cache_input, state_cache_input);
-		}
 		spin_unlock(&net->xfrm.xfrm_state_lock);
 	}
 

