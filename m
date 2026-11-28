Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795893450;
	b=wO5GaLLbyTN9upbGw9l2v8kMGjOtW2rDomZTh002TbHra4sOC/XlQAVglNkUb0EkKMTL
	 xEfuw4cb9a6P8/coHYGlX6vptztXTy3fu5TPWTyeZocHRksk7ubWeRFn6z7IAakeitLLg
	 fjE32RKIatncLHQ/HfCQbjWXtpR35GYryma6Z0E9ztnEe4ZfaBbIvgUn+Di4D0wsJD56A
	 7FVnrr7IDZTejExuncXGxnyq8LsRf59NHBHNtTH3/wjGWUWFeLsoR1t7f7P8IGkVWqp+P
	 8fyaeOjX3GdH6g9uLbdhpGBZJ4yqPgRz8Bsx6VZUKRyeOap88Ap5ChxjHZlzSzqr8Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795893450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QUK5tpsjHfYjC2Y9d3DM84RlQZnppo45FapEyhdYzmc=;
	b=ROfo+c9qQ1zqLqdSuHDbB9ZcAZ9rWYBG9lmigXCJcj7fCxQYPIRE+HIO1z2v2CgboIha
	 C422lsh6ffR1D8w7jDNlzSJ6x1+J3pRDittXGGH1BGwreV4oeX2oQNo7IE1fNbHx7FKAx
	 Bb8hQMntwfmLElWof10ZBFrszbCE9rsfn1fl6f/T3iHfnSPiztjw5+pDRjJ4YTOm6Ma0Z
	 l2OuEqNOCEr0Rq+oSOMQWVHYj5FtfL4JFrhxtD3jL5k/g+utBQaItdYZv5/3FAqgXlBVm
	 zIBAjqUfWZDUxqJcwtTbLDfGgESd4sQk9+QRhs+By8ssy6s31wYuu5R87OVi5RV7iXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CLCzjipH;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83248606A31C
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 19:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83248606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CLCzjipH
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-91f0274f88cso121473186d6.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 11:17:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1795893449; x=1796498249; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QUK5tpsjHfYjC2Y9d3DM84RlQZnppo45FapEyhdYzmc=;
        b=CLCzjipHCDNy2sQTPEgf//VHUlP9n3mADsYmvEZQpba1MB/kzL7ebfIEtw6IVHcPTc
         GnzJYvcY4xB+Komy+HbVGQfeK2gHndCkdJDUA1FsqEi7r+7CPqPZRdyGdnhgU0hWS7e4
         La36W5KeWubPhNS5UDx2fgIVI5kD/FPdNMzj5tTgVs5cG9BO/F5FdYmVWgJxDFA3SUC0
         i7pGY7QKIb/rKVr/Ou6vUi/ChNdqppiZsa21wkA+Fx83JQbUd9WmkutZtUW9vWV8tmsI
         8UXKUYdDYVT8/LvEmdffd9poq5VXtpAWDtrnh+VYg33Racjup29wWti70ZhPFcfBLT62
         onCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795893449; x=1796498249;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QUK5tpsjHfYjC2Y9d3DM84RlQZnppo45FapEyhdYzmc=;
        b=WNhxKIj3548+e0F2dDNAV2K3ccuFbzIryi9bjcrryHxoLDmQ1okrx22i6ez637SoBk
         0fwXwGywQjynxKvXXSLO+Iel41JrCFmbbQJEXD3bd556+YOXu1elhavMLrguXgj7pBXi
         9QpkLl0nN+9435JeMOtSo9U+irract8mcBv+DRcKvZTf0snPsSuOLQOBChCEwEE3vuBG
         b2SOYFw3h/p8stYM+p7OypTIwlb0/kxXZnZS1WzDvf7v3B7VYh1xU7qTFwc2iTgVef3v
         FmuDayvdr9iL2/VfxO18WsmsRQV+vA8qyhJccH/l2qmezc5WVO7PjLe87AfNXUVoGlAM
         DWIA==
X-Forwarded-Encrypted: i=1; AL+hErHDipeZyC3YnBO5jk3xp7iiwfO8gNQFt7KGT8RJSGEg9nAhcgmPvhLeewmjI3KGRjvLRZpTReYy3d4JB4w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/I0P4qEtjFqLSdpIhDRg6WkRFW4jOJ4tOMYNd2u7QeGmLdCJW5
	2/GcqqtEdJF3673e5MJr4G3OCoPOKZsTED9CV30lLcnKHcguieOnNcGnfgrzZFNxXj0=
X-Gm-Gg: AZFdTZcbv21/Cfem/sVqkzpvcToeSyg+3ngqRxl7xzRtDTXF7qyAVYAoXYPF5sAmjml
	RC3nQ9KboGnDHUOULOVMJVME5I7rap+EBhS5G2EDQr36u+o0qnYZ2th/TQioHCXzeNAZqVh3bix
	OgiwjwmlIi2SvMeRwPZP6cmkRWOACmGBCx+/OeSZKqfUd3Pc9+Uu4QBC2yZg7VOxeGaW+56+awa
	UePsug5m+pKfzh8oQN+GvF/Gs+iMQzsDt3XRnL499bAIyqL9NdyPqPsCn7y0Jkd55YTjmq8to/P
	AsGpXQ/z8GTlvivSZ/RpwflinA9sfXcN5DF5/oilfqfKQlKKzmNsg/8/Eo6f0z7gDvrihZ2x0SJ
	EPgwIMmiJ21wY2izVp0aBXOyVaYuflwADNjDHogrbZdBWlZoD5GX3ic63Mlv6dFr2Rngx2OldP7
	PHkEyi4Ifrgk7LQrc668zE+vjNgUfNWlSrSA/FdJh6MW69AXM2aorrZB0C+a4Q1wrbLocjXVQZY
	nQbeZsd+zMvn1hJaX+ZQAXvs5JKtlrW8cROCboRWrtKoHg0f0U6q/S/fRC8RQjB/P6YjL9NQd9+
	ySv7i9QyFMilgkm4tRNvTyX9fSGELdk13jKdpriAe8r1DFmvWe+I0MjK1rYLfGkxYwPrwCqbRX/
	s6w==
X-Received: by 2002:a05:6214:5294:b0:91c:9086:ee13 with SMTP id 6a1803df08f44-92134bb76c5mr508660326d6.58.1795893449399;
        Sat, 28 Nov 2026 11:17:29 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:a4e3:fb15:aef5:60c7])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0a454sm246587726d6.35.2026.11.28.11.17.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 11:17:29 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-afs@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] rxrpc: Fix RxGK rekey on a DATA packet that fails verification
Date: Sat, 28 Nov 2026 14:17:28 -0500
Message-ID: <20261128191728.30154-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

rxgk_verify_packet() passes the key number from the DATA header to
rxgk_get_key() before the packet is verified. If it's the next key
number, rxgk_get_key() advances the connection's key window, and the
window stays advanced if AUTH verification or ENCRYPT decryption then
fails.

For AUTH and ENCRYPT, verify a packet with the next key number using a
transport key that isn't installed yet, and advance the window only
after the packet verifies. PLAIN keeps the existing lookup.

Tested with KASAN in an arm64 QEMU guest on mainline at
commit 7cd8495c0f16 ("Merge tag 'io_uring-7.4-20261127' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").
After a forged AUTH DATA packet with the next key number, the call
failed with EPROTO and the next outgoing DATA packet used key 1 without
this patch and key 0 with it. Valid 3,000-byte AUTH and ENCRYPT calls
with a token bytelife of 11 completed with and without it.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Opus 5.5, and both were reviewed by me.

Fixes: 7a7513a3081c ("rxrpc: rxgk: Implement connection rekeying")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
A reproducer is available on request.

Separately, with two concurrent 3,000-byte calls on one connection and
a token bytelife of 11, both calls completed (each got its 36-byte
reply) in 424/1460 AUTH and 518/1460 ENCRYPT runs without this patch
and 390/1460 and 528/1460 with it, over five boots of each kernel.
Most failed runs aborted with RXGK_BADKEYNO. The counts varied widely
between boots and don't establish a regression or an improvement. In
temporary trace logging on both kernels, every RXGK_BADKEYNO reject
was a DATA packet with key 0 after the connection's key number had
reached 2.

 net/rxrpc/rxgk.c | 44 ++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 40 insertions(+), 4 deletions(-)

diff --git a/net/rxrpc/rxgk.c b/net/rxrpc/rxgk.c
index 77a67ace1d2481..9be3ff54f7c75a 100644
--- a/net/rxrpc/rxgk.c
+++ b/net/rxrpc/rxgk.c
@@ -587,13 +587,39 @@ error:
 static int rxgk_verify_packet(struct rxrpc_call *call, struct sk_buff *skb)
 {
 	struct rxrpc_skb_priv *sp = rxrpc_skb(skb);
-	struct rxgk_context *gk;
+	struct rxrpc_connection *conn = call->conn;
+	struct rxgk_context *gk, *cur = NULL;
 	u16 key_number = sp->hdr.cksum;
+	unsigned int current_key;
+	bool commit = false;
+	int ret;
 
 	_enter("{%d{%x}},{#%u}",
 	       call->debug_id, key_serial(call->conn->key), sp->hdr.seq);
 
-	gk = rxgk_get_key(call->conn, &key_number);
+	/* Verify a next-key packet before advancing the key window. */
+	if (conn->security_level == RXRPC_SECURITY_AUTH ||
+	    conn->security_level == RXRPC_SECURITY_ENCRYPT) {
+		read_lock(&conn->security_use_lock);
+		current_key = conn->rxgk.key_number;
+		cur = conn->rxgk.keys[current_key &
+			(ARRAY_SIZE(conn->rxgk.keys) - 1)];
+		if (cur && current_key < UINT_MAX &&
+		    key_number == (u16)(current_key + 1))
+			refcount_inc(&cur->usage);
+		else
+			cur = NULL;
+		read_unlock(&conn->security_use_lock);
+	}
+
+	if (cur) {
+		gk = rxgk_generate_transport_key(conn, cur->key,
+						 current_key + 1, GFP_NOFS);
+		rxgk_put(cur);
+		commit = true;
+	} else {
+		gk = rxgk_get_key(call->conn, &key_number);
+	}
 	if (IS_ERR(gk)) {
 		switch (PTR_ERR(gk)) {
 		case -ESTALE:
@@ -610,13 +636,23 @@ static int rxgk_verify_packet(struct rxrpc_call *call, struct sk_buff *skb)
 		rxgk_put(gk);
 		return 0;
 	case RXRPC_SECURITY_AUTH:
-		return rxgk_verify_packet_integrity(call, gk, skb);
+		ret = rxgk_verify_packet_integrity(call, gk, skb);
+		break;
 	case RXRPC_SECURITY_ENCRYPT:
-		return rxgk_verify_packet_encrypted(call, gk, skb);
+		ret = rxgk_verify_packet_encrypted(call, gk, skb);
+		break;
 	default:
 		rxgk_put(gk);
 		return -ENOANO;
 	}
+
+	if (ret == 0 && commit) {
+		/* A later packet with this key can retry a failed advance. */
+		gk = rxgk_get_key(conn, &key_number);
+		if (!IS_ERR(gk))
+			rxgk_put(gk);
+	}
+	return ret;
 }
 
 /*
-- 
2.53.0

