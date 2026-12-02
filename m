Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235202;
	b=PRTGLR2iqIjYfQkIS+LyvOhn3mPyS/Qio6RgHQm9ORZ1uiUmtZvCzahQu8tonJX1++fY
	 1RlMCOm6cSGn3mYfg9wTx1GVujo6hxfd5lqmrUk0xd0rT+pdkB+vsdks0CoZ2QCi/Pkyt
	 Dgx7ovcD+GlftmuYYz1PMF4JB603LlrRvh75VDqEdWl1W2Fun8hZ2Ed0PctAd/9+r309S
	 rbNSsWlUIpjDIjPfNNRQYP1LxsW+PbTfDMqxkmB6KDYoBv0etmEJDYDSw5TKwcdKzs86G
	 ugsmiWLUsrB8+Prlj9TEEFfy/aHPJwxdd/3iX+LgJXLYdh3YUy0xbl7hYSg9L1ESpAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Zh11rN7xYNsGazS99A+0v5++JghdwdvB6RRDp2NPvNY=;
	b=k1Tr4wAT9K/46ApuzpCJjmB7B5KnFzIPtwbHX8XtQtHzOhI2aPlyOMgH3B6OvHg3sAC8
	 FRQC8tE3Ig+uOTOGYA+jUugWgSii6MKXfSvmWhiUDrHfLCa2MBc2jtViodqk8lXhIj/W0
	 ZJFp/KqDbOR5RzxxRu7+bvzwC+SYZiVlvrcfDA+B0VLD4bqZeF6pVMhHg+rabKsQ2ViP6
	 xvwZzwGS1NWS71kli6KTbH4nLbZJvLWHl74Hzzqf77j73cKMvA0b/0dhXwAm28e9Dg1Xr
	 FPh9CRhexT79OxXQ6Jnl6Wy87N1xXgFbTXMBlfzfmnprXzUjrxAhfKRiXdnuDPjdYUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="mH/kXZkc";
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0833C606A332
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0833C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mH/kXZkc
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94960131b30so1201276785a.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796235200; x=1796840000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zh11rN7xYNsGazS99A+0v5++JghdwdvB6RRDp2NPvNY=;
        b=mH/kXZkcoNrF2LcBI4pqCYsbUR/BwwgiG6kPRIimxKVe6KBk4BYRCKQVqt8Udh8hIp
         0evbMSMW/A0yemSvZhmV81frqab3vzcUqRJHOJ7kvO94oeYraLjENv/2uQoXh22Q5t1R
         XWuwtjMve3xztWeWHc0zfylelkUFG5w7Zb3MzxedgUknUPS9kDpaFBtArlJxqTM1C4jf
         GwcxKBvVbDi8GuM9Y/MiwQfQzBvlNkXc5+Mi5S5t5vXmfLx5nzaircWQhBLf8HnKuo8i
         iAWPJEXNqUJa8qI3zQWCCrcxxGrSPrh3GJmiNli4FOcnkL8carR39BfYJ9x5NwAT6aQl
         q8gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235200; x=1796840000;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zh11rN7xYNsGazS99A+0v5++JghdwdvB6RRDp2NPvNY=;
        b=N58rqKKJFoQbBoxhwO+Xz6GRKDyO0i8LbA7sX/ElEKYGFxCZ+ofyPr1Q8lUnNHmZxi
         tGg0fVq6fHrrLokJz01nnMz/zGjh7fZ7E9BUj0VqK6GuKKhfzIXJ0NGVFHfxGlstM+7a
         td+yoyN9UOfsMhjPKOcAytQgNQHi5d7VQKQs16YOhkbAI54yOhuONMI7K+KLMf/tjH0D
         R0UrNIgJdQmJDfRBH4D34XzXIpEJ41ZoiE+fMwxOarwDOEOpw7a9y8ASHxnCaifU9Wwo
         F7GzkivYluPeKzXED0cuyeFWNghK0PUrty4ROUFHM8fUuUeqMqdJtru8o8tZ0tmQbLXd
         b+Mw==
X-Forwarded-Encrypted: i=1; AL+hErEUy995+JlLmcnmUNo3j7lUxfw3S6/kSyL/RP69gsph0xboG+t3H7RuSAUgaLlUUjDy8TmBdHiFEEoYceo=@vger.kernel.org
X-Gm-Message-State: APuU4Z87PoXLD23XHUM1en/ccMv6D0wLMlN7j6Htn5FHduAFpFaZl4I+
	9VtlBXT+R16nFzlbROH0B0Lz8eIhy0g7+iZVOMBERGxkx+wxHtPne48rdZUJpbnaEm8=
X-Gm-Gg: AZFdTZdJsQRR4BRo8zDuipDH2hP7CKJS0ifFepwk4OILu4qeveLynlZt8hQGa1RczL1
	KD/17lMOeFqnx9ax56+ba1Z7oQQZOfdhOju99iNWjioElwtb4m99lY9/FQSyX+ozNYHZDWnQDAG
	3Fr4XHxPXzDDWU/iamOThHm6vqJfQxij746hYgfHmucE9Fa9hWk0ymTSJgEDnYUaTksjB0+KCMI
	KHgth5PhvYmwtFmdeITUStzWOwse36ACQY5G8inFGaA2d7CCTnnPT2pmhIyKjf79llTZwIWZ/dZ
	++khxsbiCMtlNRRzuHb7HtM0PiSM+UGNrqtt+ZeTV5Ic7Xqalqtoy3DRtzxmbf10bwLpMNCWs5X
	VXDklcQxACCJZb9htO63ignLAazLr0D8YeN04OoVXEuk2yJRJGT4ZBsOBqFRNJljiie1PJUG+Xp
	LGtGCe6i0vXwfvNcb4Y9GtPPnN2sEnkfspp7kcOf7fUfmPvfT4dvNbE5s9NvKwsXjGYCXyJ6CQG
	FARKk53B22o1gK48ycFfyR9ITcMXXhMy5E5SkFnu265cgyu9oO4lPTpc1qAcgsqgLYFQasVGjWS
	TEyyv6SDrF8RBBczcydekjrZEH7o4TGIUqUpXmgSCJopTTYfS6WAkGiKiZFTkFYhls1XnQMf0Hi
	E
X-Received: by 2002:a05:620a:46a9:b0:949:730b:53e9 with SMTP id af79cd13be357-949ba98d292mr7465304685a.31.1796235199981;
        Wed, 02 Dec 2026 10:13:19 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb40efc4sm3143577185a.36.2026.12.02.10.13.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 10:13:19 -0800 (PST)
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
Subject: [PATCH net] rxrpc: Fix max_data reduction on an oversized ICMPv6 PTB
Date: Wed,  2 Dec 2026 13:13:19 -0500
Message-ID: <20261202181319.74045-1-bugs@stellman-greene.com>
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

rxrpc_adjust_mtu() computes max_t(int, mtu - peer->hdrsize, 500) on
unsigned values, so a difference of 2^31 or more turns negative and is
floored to 500. An ICMPv6 Packet Too Big with MTU 0xfffffff0 cut a
peer's max_data from 1440 to 500. Compare the payload size as unsigned
and keep the 500 floor for MTUs at or below the header size. Oversized
PTBs no longer reduce max_data.

Fixes: eeaedc5449d9 ("rxrpc: Implement path-MTU probing using padded PING ACKs (RFC8899)")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline 693c2e04e3f1 in arm64 QEMU with KASAN: an ICMPv6 PTB
with MTU 0xfffffff0 cut max_data from 1440 to 500 before the patch and
left it at 1440 after.

Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook) running Claude
Opus 5.5; the fix was drafted with OpenAI GPT-6 (Codex).

A reproducer is available on request.

 net/rxrpc/peer_event.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/rxrpc/peer_event.c b/net/rxrpc/peer_event.c
index 9d02448ac062..5e9cd4adc478 100644
--- a/net/rxrpc/peer_event.c
+++ b/net/rxrpc/peer_event.c
@@ -122,7 +122,10 @@ static void rxrpc_adjust_mtu(struct rxrpc_peer *peer, unsigned int mtu)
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

