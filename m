Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334632;
	b=GYh6MJOngz2En4GT8dL1V6IIvl7V+aU4BF2BWETDPnYDLsjhGo8ZKSbVTM+dNwLtUpfR
	 0XeHAssVy1j0VofgpmjcMc6rtjQr6T17WNTy9BQ8l4GMDqqVGRmZHwi5UvikVCduoPoll
	 KpXESlkFHNgzC8uojy7Ty7Bs6kbc3fV4DhtwbTGhA28r4DrhiSmXUMB6N6kE+cpN6u1m0
	 3vBVULaNQWl0GII6Opb+nTsY6FrzrDPIAmbdZ8wPI7yXDnPLob/DZdoRBy7WEtR2nJY2d
	 xTH+NUrGgLs6N8XFZ1RZrbXo4s2QsMTnsRL9UGWyTuQa++uUY364GXrhkX5nKj3kqOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xg0Uem4hJv6VNvBi/bHCtvmtl0S7+/GzLGSNEc7ilX0=;
	b=ZcJ98Lyu62GKU4bvZ/FyHB2qjcbyaASjn7H8a4zKnzs9zJz3JBX3trubxuh24CRWMDf1
	 ORBjQO+OwUaaMBnl+VzoLTiVx7CJ+9xZ/24NpDdvEfexMshEmucJqoCnAcFK3zm0FUMcl
	 hQ3sxubZQEssF6MhZm6WcBCM1ey3LyomPETSSs8tr9SW4MxYgLsc6hCRNKwi0z0wFvGmv
	 Qhq7pXlg3ZJIm1ZQtsJ3PhvmEiFyWb1D3M1/9EHq+3+gFHfYkflSVDIXAXHBLOyh4TFma
	 FT5Mo1gWoZLlhZUVyQr9b6AoU7fTLikyzxM6YWVXnoYmv/cU3iTTtO8bGnfozbvlqJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZHr5xTiP;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5CC2606A338
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 21:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5CC2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZHr5xTiP
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-9495c633eb5so12726185a.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:50:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796334631; x=1796939431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xg0Uem4hJv6VNvBi/bHCtvmtl0S7+/GzLGSNEc7ilX0=;
        b=ZHr5xTiPnceYC5PtaTh7hkqIIeu8DtRT4k8rwvfDg1Ic5+eoLSPqkCOoIfT9EWdtD9
         ihPW8VZs2RBQK0bYBk++WESM7Suw14shQ/fN7yEBK/PIa+U0umkwO7Inqao3v50+Kg8Q
         hDsxTAo1TBWM88Usn2M/JqcKIo6+dOMTJgqjpEO1sIOvzkprBbqP1RCwCeiQbf5l7ykk
         cAgzGZDBayLL6N68Ki75SfRsXUVD35dqabR64ZRrrUDhKOcQW4DFlDal1WnuK9rB0BuQ
         Rqsn947+94/AIOJXAm2qgh/wNvV8Pr4zUU2qdSWZypItnzNli5p5sk+WiXaZIuT7Jlo5
         INmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334631; x=1796939431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xg0Uem4hJv6VNvBi/bHCtvmtl0S7+/GzLGSNEc7ilX0=;
        b=W6hUio/U/zYUUBGHdQegFgyBzDENCmnklQ1MiS0C7enSCnw0T6I6D3bj98ZXK+Izop
         NPkH4a0h8xvql2iE8MJD4RDRRaSrl8PeJzP5oRVnWGQWhCqJik0a6XbgjEzyjLYcd8oT
         7OSpqTna8KpzLNynAg6kYO8dUqbSYJPBFI0BcaVA+E7KS8jcgeh+/mDomRgfrkWFKt/E
         pKw1se4HJGE7DwKNaBnmWP1SC4AVi4tr+70gQl1ML3HFK4pXRgmaAuNP9QK+75qfCTfZ
         B0Ni9dowZ/2egJIsxVonpWiNPJIZHFfYVDeJlXVXAz+Fs1Ueg7qabK/0IoNNIKUoQqIt
         sZTg==
X-Forwarded-Encrypted: i=1; AL+hErH1ZGGcsKnlAvpnRIlZKSZiVwyEZRYXTNeW0yNOTIBwrVzzmgTRYyAKh80mBW4u6wCZGqCgdm2tPIEq7Go=@vger.kernel.org
X-Gm-Message-State: APuU4Z8j36ZrZqPrmY6WWSZHOBI5CMUGF50k2QMqg6oB6RNRGfxleNpJ
	DGpny+KSWZgxhqVyM0I3axhA4LMKUqvsesJa9MdGA30DuSprMslUegVr/udZhT+oFFI=
X-Gm-Gg: AZFdTZcLHkXqBjvDpNE5/MJwLMtbqCg+08veuQxwkkgbJC6r1u/cwh+e4C0Rv55ajg1
	BjYUUjISb6GFA88wXFjOF64pq7996mawEqPQwc5h6zvZj1YFETMp9shX9TfPVOOkzatJIumWY36
	UWNI28Ksl6cc5JyL3Qt2B+WSHiz+WiVXjZb6DqPiiEudeHHVQpxAS1IM+Jkii90CF37gaSD+jUl
	aUBfFAHPaU7/Nai792mQCLP+/ELDu63BeuMpg4Kkzm1uxEC7cCXdEM+KoLKka6vkzmhtDxqooBW
	qVDNJmQCtdZ3zBGKFUrf4libKjQYyR4Gs6ukAi+yQkre9LGZ/2OFopdTWru+bZVsWRV2DvcU7hh
	z1LusgCEeJSZdJbqMxKvzjdiPixzK3R7Pz3hR+t+cvc3byk5+xQpfuP6OGvRvx2qfWrCtnm8bIq
	tCdDtjkXGxdfxsYCuSG6IiCT8SmBvsXhEdCZMNqSRHzBUG55Qfaax/FryIQgFD4cRdobm7GOe6G
	lCySPS1yYwoL5rG5H5jcNQkfjXtS9orYAdntzcQTTHGFgpUt/aKAhlNEtbaEVw/j7hDpljbNy3x
	QcMAac087Dy+IZUfzHbOhF/bP4iQ9I1CF2OlsaT1G7jlEIJSLoSE6JN76ikhW8tS0HzQb3tg7tR
	7hw0=
X-Received: by 2002:a05:620a:440c:b0:948:e2fb:c00a with SMTP id af79cd13be357-94a82792788mr3527585a.28.1796334630563;
        Thu, 03 Dec 2026 13:50:30 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:c810:be07:df67:ac94])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05b5644sm4909236d6.42.2026.12.03.13.50.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 13:50:30 -0800 (PST)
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
Subject: [PATCH net v2] rxrpc: Fix max_data reduction on an oversized ICMPv6 PTB
Date: Thu,  3 Dec 2026 16:50:29 -0500
Message-ID: <20261203215029.26096-1-bugs@stellman-greene.com>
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

rxrpc_adjust_mtu() computes max_data with max_t(int, mtu - peer->hdrsize,
500), so an oversized MTU in an ICMPv6 PTB makes mtu - peer->hdrsize
negative and reduces max_data to 500. Comparing as unsigned exposes a
second wrap: when the ICMP gives no MTU and if_mtu is below 100,
mtu -= 100 wraps and the 500-byte floor is skipped. Compare as unsigned
and check the estimate before subtracting 100.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), this changelog with
OpenAI GPT-6 (Codex) and Claude Opus 5.5, and both were reviewed by me.

Fixes: eeaedc5449d9 ("rxrpc: Implement path-MTU probing using padded PING ACKs (RFC8899)")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v1: https://lore.kernel.org/netdev/20261202181319.74045-1-bugs@stellman-greene.com/
v2: Also guard the MTU estimate when the ICMP gives no MTU, as
Sashiko's review of v1 pointed out.

Tested on net 90ae4042bd9f in arm64 QEMU with KASAN: an oversized PTB
changed max_data from 1440 to 500 on base and left it at 1440 on v2;
with a test-only if_mtu=80 hook, a zero-MTU PTB left it at 1440 on v1
and reduced it to 500 on v2.
A reproducer is available on request.

 net/rxrpc/peer_event.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/net/rxrpc/peer_event.c b/net/rxrpc/peer_event.c
index 9d02448ac062..3b1ee4f6aa5a 100644
--- a/net/rxrpc/peer_event.c
+++ b/net/rxrpc/peer_event.c
@@ -116,13 +116,17 @@ static void rxrpc_adjust_mtu(struct rxrpc_peer *peer, unsigned int mtu)
 			if (mtu < 1500)
 				mtu = 1500;
 		} else {
-			mtu -= 100;
-			if (mtu < peer->hdrsize)
+			if (mtu < peer->hdrsize + 100)
 				mtu = peer->hdrsize + 4;
+			else
+				mtu -= 100;
 		}
 	}
 
-	max_data = max_t(int, mtu - peer->hdrsize, 500);
+	if (mtu <= peer->hdrsize)
+		max_data = 500;
+	else
+		max_data = max(mtu - peer->hdrsize, 500U);
 	if (max_data < peer->max_data) {
 		if (peer->pmtud_good > max_data)
 			peer->pmtud_good = max_data;
-- 
2.53.0

