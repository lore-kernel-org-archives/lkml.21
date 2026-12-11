Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980760;
	b=H2/YIWBMxbJUsDOuXENX25pksVsyyzplUjfx6WnYrXPaJTp8ZFzi3h8TpzvPZ6DymtRD
	 nO5sj4G6l0K4EtAALCKizbtFnXGFw8B2gahomsKRngbSOGYs0OT4Q659sdADbvc/0QT5q
	 5WSsXdxd9aVZw8ZcI6K2TCOOZo2y4OsHXz2H5i8HCioEmMD9qIyaCZ7Y3CJHhEEHnGy3K
	 kK4Sr9M3wriAR0UMuygKG/1AzIXfNgwkpI920Fzwu5Va3Ck8n1f4R+07RGKyzoo8o++/A
	 hU/AHhOuvrCs9hhQpb6h+LmZJFOIaycibuC5QGqrYDpon2eUvbw9ZOs1DdccpurQPjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=152vXEMgE3NjfvCTnYkNUX8WNJbjDzqe+hBYyDlL098=;
	b=eduJYMLWsnygDj7JzufnDFQoeSnK7L7mJx1XIB7or6b5lttbB/YkMCMZb0q/EtTAoFMO
	 hP1p2QY5NUpdWkLs5rHepK2LEE6zZk/5+7fdjT9SRW1AHAHH1fQOzxo1SrJ6h7xRqu/Wb
	 GPH3lyhtN8hBPquDuxsnuzPO6LiOr+txXiraGU882DKSCnxROxcD60lO+9W6Wd2AMWu8v
	 nv/idBXMv0Op7qyYpNJQRhToYkAYyXwUcIomD1Um9Db4acXOlWj4yRYo+0c9n8tvx6LDl
	 M98sqZ72Fotsk2JZdyAYq19ys9O2TERIahts2vXWsWJeALSawKBv/H8NCL4qOMPqOmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s7Bi19Fy;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 997E0606A336
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 997E0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s7Bi19Fy
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55abbe80d3so118564266b.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980757; x=1797585557; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=152vXEMgE3NjfvCTnYkNUX8WNJbjDzqe+hBYyDlL098=;
        b=s7Bi19FyIO3ZTgHXGU6qiwOyV540ZsWL78tjKald1HRnJQmW3y74ja0ke6F/rSNhSo
         WN95k8HLZcwlDn4UJKwSPbuzhivzIUQdiagM34vZSV3t7BW8JctW8KuBbhjq/O9jIwZ7
         FJahwr0Y+TKE2kTHRdZktXUs/B8NxfmcKjt0nm9YBMcH0iM0IyTEek+B0VN7O4KOO2fr
         PNKbP4yVeGSYPzX4BwMCbKGQc1FbKPZUqU5Z3vk8mCy9E/E65VZUAkvwq5UziuEMCFIY
         blXRWd0q8P9r6b7dTor/Fsf1KqJzb0YbeU36hYIoayCEeaT1TMU5Dhbr7piXlgTB4M91
         QGOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980757; x=1797585557;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=152vXEMgE3NjfvCTnYkNUX8WNJbjDzqe+hBYyDlL098=;
        b=fxX5ox4ofEXhJy7+DOhJCY+Xpw3vcrbTEiCPjSiga7VNLPdOfUibQwRx9gqsQx8FoU
         nsJg1EWh6HyXCcNOCeBBjm1No2uh0a6ot3sQwJP8hXRYk9vvdMtbEfWa7wUb4OL1xhj6
         BPAdyIWBd+RaVzCN7epBkkFz9qRvtEmkeYowoyCy8ZfcqL55UiK9kX2rxjTGp7EAK3cy
         CA4RttCMu3ySNX/XpX3RZOcBWwLB2mzVdeoWJJXU3lSdNl/ciH75X/C2oUsTPkGbC/jj
         sK9cnuOyJHF8dJA96qc11QPJc2A7Gw1+/Ql/jLfRSn+9cFqCrKMvF39SjYN0Q4BPADno
         bfNA==
X-Forwarded-Encrypted: i=1; AL+hErFxvxx7R5H7kNgSKXx2lWJQp+bETjPKbF+pxnxwJZG+YqtLNdXV4syZ83vAXo5cQzlUFdKdRYi73seN7i4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QC8eSqJivvY59gjMPRwOaRYjKo1tsP7c3LPaen2aPOAHHWXhG
	D1VeDo+t3e7xnBjdNMtS60LBwW8at7W31/KMrCBkwhnFo6UC3YQQwDMw
X-Gm-Gg: AZFdTZeX//sUzL2eC2eLKhRsaIcD3s8CxoxiBNzCMa4q+hyhB44016+OE4GVifI8asa
	KQuFsmm7UbsmPre5SA0507DStRE+m+kDuQAJBKU740rMtNsBa4psmILC1OOGFhLsQExewg1kw11
	n0TmcqEXT0gEl6t9n/eEYAhrDujGZkavq/2Z0qRhbr86yH+ytca6Zwss15cBwseYsfLv4YTjV6H
	22z+9HSNRlYu6T1Vq9DFCQsvyb8DPZgPVo+lh8ap9r3jnbLfaF0llhB90JFKAv3mtqVY26mSCE9
	yRg2e9zK5PjsjNR48mapWIL+Ul8n3GiVWiaVYuvfu26n8XutzYCMvk/rMzw60t6OZamjqVfeQSV
	xDuaSoCfccarjRzcfG1BdDfhWLv8d05H1fCjEFHZqGzkbLYWbvmIZADV+lpjTS95eLSrW+l1oEn
	rkHkslGZN/UlLZ3n6TRoLbyXDT7ezmRfsT5tso1zUYqN+Vg0EQvZZNrsRsPAjh5uluwUsXTDBzw
	iZuRepD0NJ8Ct8NhkGv3XLhy5ZXXdCJCsBt+/8HpC5nnrn2d2K9aJmcpW5CByzbba/qp/d23bCi
	hYo4gI0SapRdV5DGZp6Sn6aEpjIbeuGbrWBmGHfGRutWEjvZ
X-Received: by 2002:a17:906:9c89:b0:c55:4ffb:cd96 with SMTP id a640c23a62f3a-c55d10fabcbmr147064266b.10.1796980756637;
        Fri, 11 Dec 2026 01:19:16 -0800 (PST)
Received: from Air-pasichndev ([188.163.8.107])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc812dsm60074866b.77.2026.12.11.01.19.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 01:19:16 -0800 (PST)
From: Andrii Pasichnyk <apasichnik9@gmail.com>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>
Cc: wireguard@lists.zx2c4.com,
	netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v4 1/3] wireguard: peer: free packets left on the receive queue on removal
Date: Fri, 11 Dec 2026 11:19:12 +0200
Message-ID: <20261211091914.20358-2-apasichnik9@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211091914.20358-1-apasichnik9@gmail.com>
References: <20261211091914.20358-1-apasichnik9@gmail.com>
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

peer_remove_after_dead() flushes the crypt workqueue and then disables
the peer's NAPI. Once a disable is pending, __napi_poll() completes the
instance after the poll returns even if it used its whole budget, so a
peer removed while more than one budget of decrypted packets waits on
rx_queue keeps the rest there. Each entry holds a keypair and a peer
reference, so neither is ever released; the WARN_ON in rcu_release()
that checks for leftovers is never reached either.

This is more than lost memory. rcu_release() is what zeroes the peer,
and with it the preshared key and the precomputed static-static secret,
and keypair_free_rcu() is what frees the session keys, so that key
material stays in memory. kref_release() is also what takes the peer's
handshake entry out of index_hashtable, so the removed peer stays
reachable through it.

Free what is left on rx_queue once the NAPI is gone and nothing reads
the queue any more.

Found by an LLM review of the peer removal path (Claude). I checked it
by hand against __napi_poll() and on a single-CPU MIPS router (Realtek
RTL8196E), and reproduced it with the WireGuard selftest VM (x86 KVM):
remove a peer while a UDP flood keeps its receive queue busy, re-add it,
bring the session back up, repeat, then run the selftest's
created/destroyed object check. With 1 vCPU the unpatched kernel leaks a
peer and its keypair in 25-40% of such removals ("wg0: Peer 11: merely
created"); with this patch, 0 in 210. Patch 3 adds the loop to
netns.sh.

Fixes: e7096c131e51 ("net: WireGuard secure network tunnel")
Signed-off-by: Andrii Pasichnyk <apasichnik9@gmail.com>
---
 drivers/net/wireguard/peer.c | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireguard/peer.c b/drivers/net/wireguard/peer.c
index 1cb502a93..a1eb33b07 100644
--- a/drivers/net/wireguard/peer.c
+++ b/drivers/net/wireguard/peer.c
@@ -91,6 +91,19 @@ static void peer_make_dead(struct wg_peer *peer)
 	/* The caller must now synchronize_net() for this to take effect. */
 }
 
+/* Each receive queue entry holds a keypair and a peer reference. */
+static void peer_purge_rx_queue(struct wg_peer *peer)
+{
+	struct sk_buff *skb;
+
+	while ((skb = wg_prev_queue_peek(&peer->rx_queue)) != NULL) {
+		wg_prev_queue_drop_peeked(&peer->rx_queue);
+		wg_noise_keypair_put(PACKET_CB(skb)->keypair, false);
+		wg_peer_put(peer);
+		dev_kfree_skb(skb);
+	}
+}
+
 static void peer_remove_after_dead(struct wg_peer *peer)
 {
 	WARN_ON(!peer->is_dead);
@@ -108,8 +121,9 @@ static void peer_remove_after_dead(struct wg_peer *peer)
 	/* The transition between packet encryption/decryption queues isn't
 	 * guarded by is_dead, but each reference's life is strictly bounded by
 	 * two generations: once for parallel crypto and once for serial
-	 * ingestion, so we can simply flush twice, and be sure that we no
-	 * longer have references inside these queues.
+	 * ingestion, so we can simply flush twice, and be sure that no crypto
+	 * worker still holds a packet of this peer. rx_queue may still hold
+	 * packets after that; see below.
 	 */
 
 	/* a) For encrypt/decrypt. */
@@ -122,6 +136,11 @@ static void peer_remove_after_dead(struct wg_peer *peer)
 	 * here from process context.
 	 */
 	netif_napi_del(&peer->napi);
+	/* A NAPI that is being disabled completes after the poll in progress,
+	 * even if that poll used its whole budget, so rx_queue may still hold
+	 * packets, and nothing reads it any more.
+	 */
+	peer_purge_rx_queue(peer);
 
 	/* Ensure any workstructs we own (like transmit_handshake_work or
 	 * clear_peer_work) no longer are in use.

base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
-- 
2.43.0

