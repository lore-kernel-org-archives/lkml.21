Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409785;
	b=CQGuyOAMpcESLOk0gucNc0ByKiLIvLPj52MXPdx59BsX4wLo9zXKAwtbI9L3zMhtX6Ec
	 k2aHWd0ShFJGza2bRVI+fyO39OG2I1haIzlLux2fHy525ULR8O45cQdQS2wBgJ58sxS5t
	 onvYiu1YgZa1RHGhVNS9viX4CGC1WTK9pSNEa4QRceDmJv88WW9yfH/WQC0u8MT2EsybS
	 yPO19RebgUNxmoHhR9wEKDVki/vEyxAoERh3RvN1jl2RqEAk/pzLnj6qqkEV05tpejl28
	 8adKhAk33DfdPvHpvZotS2Kq+h7hQPDgpAto582Dbt8wmbGm7qNg6hURmTbVvK2vN7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yl9NdLQ4WiWq3UHqLJuqH6oea88he00CabNlFVYEVXI=;
	b=UKr3GtU254K9I5DAsbVGeoY+rakTFcKrmoak3aV6vHgHJ57NMQ/zqIoOzfqOq1NNiD4g
	 vNG6jgpAladQQFiqwYSVibPs5y8Q6wSRMyA1kcPdPDiFbr/VEWMga6c4Sdf99FBHNbyJo
	 2J5fU+U23HjD/K/ra744y4XivLiNXpMBkv0dbAkF5ZhmiobXbp33xaLG9ajbpl9YNEIre
	 KsSh2aomdkDkK1LqOq9nQe1PND1YajvDEjQEGkXHcx3cXlGNZ4q87D5C8Ln7Wx0bU4FV0
	 M1AhOmieytErRGlO5wI0vzsM9EqO1yHilMf+dRshH7b0t1CfAYMBn7sCbPYvicXTjOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=peVNkRZH;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAED5606A6A7
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAED5606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=peVNkRZH
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55c48582654so10775671cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796409784; x=1797014584; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yl9NdLQ4WiWq3UHqLJuqH6oea88he00CabNlFVYEVXI=;
        b=peVNkRZHbHvtaiF2fZu+iAIj5Ok4Fr4QlAJjfP0rFoyhPcGl1u2RZ2JP8i/DoLF0aS
         ltuAY4XdrvYjEVLdSMza3KEc/W0ukISfEFhY030UtlWxL9qgDAOk+4TpV5EjcU7ywcMo
         Row8RHc6Vby6NgxZvvZRu2AYcdRtHnUb3QIC1u1aulixRy0I9VnCD7HOC7r++73aiFZY
         /xWs/drD5Fr+28FpKbI85lpGzvig9O0Fk6AL8iLXd3AqPu1o4of22bMnQkvElmLffi0J
         sl2f8z8+abB1Zm6hXctmyOMOHgYhG/h10pMfbaap38qTs4mVqdrmFvx8ifLvzHz9YPnZ
         LOsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409784; x=1797014584;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yl9NdLQ4WiWq3UHqLJuqH6oea88he00CabNlFVYEVXI=;
        b=IgqcDWb1Cp1t1rSmEOBQ9upuDHhU1i6AY+6Iu/nY9a7UcAY8wDyEY3w8o+jKNkDKJF
         xQsz1VqmTaEQJobSHH8CpIQ2me/VMACc27pJxBnWnhDMKr81VCEB791TgbOmDng0B4A3
         SAgtASVolS7LzhdOC7zRGPcYNvAcXrbHsdnQRw41ymiWDrzp+2lq8kEvEcJ8sBWjgQVI
         o4CADwRqCP4EFj48x90wXMt8Owx12NiJnOVNNz5Gh7vDhq6Hb3+kbl0Z2LE1LrkHgy38
         tJdPa1OE3LASCGiEE8KvYiclUoG43H3FXWtBTqR3Vda7KXEtbtENatNd6KsHJWd/0gDe
         viGg==
X-Forwarded-Encrypted: i=1; AL+hErHYupL9p/XXNpm4OdW+1G808CMOXwPzJwSYUYlIKFRIBfzFgEeOY+4VbGHASAxDhWkJok7lZtrlivr8lnw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/T5A2atFLa24se8tFs5CZ/wIKdABlESj0ceeW0Niq11ICVSDwQ
	dqNNafi+C35+j1CTCc+Jzq+m+LI9y63QbmiJOpoSXeF0NDuGuZn+o3AZLakHVynwlwjPX9cozR+
	6DqJ4ILM=
X-Gm-Gg: AZFdTZemqK1AKwtOWhy0c71tvrI1HquIoB4HvwR2MNkdOMCDmEA8d4Y6di69xuVAPbP
	EAHLCa1ZQ95lX/zhnH4baZNo2yumUs6baJSZAz7NOivpdlZygUqKK4BYr3Z13zp5w8cMKxzoI4a
	29BeaOYM0znrDy7KaKEgfgw9fQS2LJAxROxxQA6rpQpaZoWN2yKaOr77b5tGbhRQSKXwTb2BhBz
	/gU3kShpMYfJ3Z2gibZY9CDNPcJU/UUhMSWkgWzfizUnLwExkjnR+cqD2tG+OXOi6p99vZpywNZ
	6RoztJtVbfElh3I1/eTVzwZ0KH7LEBcH/rK0Z67Aib7C2ajk22GSPKAwGexnHJS3nFt17AuhzjD
	RpNyLUq3jR2kHY/oEaVDVvPcG7RlVIiF7yoJr/N+lfNbnFEtEDHXtfPjE+n0G9kqb9koQGdAwXd
	/v6uDe2KUY5Nwacvsjq7mAgro+BzkOP5gPZQrTILDWuVjh9sNYzLvOmlk8LOD/UL64CWg10GkDa
	0JTM+QRFuand+K8QTfXdL4BaBHyOb0SmBvz5z324LpyxbGKgWDyTuJEhjw0HcV1KbDYqTcQ+0jA
	/89NG0AtALxxxjlqZbvyLZ61q4eK9FkZOMOQqL6x4ureGVBJnahUp9FgGAVaqZvYqx0QpccT7kw
	=
X-Received: by 2002:ac8:59cc:0:b0:542:d089:7b11 with SMTP id d75a77b69052e-55e38fa7ba3mr45622491cf.77.1796409783811;
        Fri, 04 Dec 2026 10:43:03 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05627a5sm28540906d6.10.2026.12.04.10.43.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 10:43:03 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2] net: mctp: Reject duplicate wildcard-peer binds
Date: Fri,  4 Dec 2026 13:43:02 -0500
Message-ID: <20261204184302.70865-1-bugs@stellman-greene.com>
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

mctp_sk_hash() hashes an unconnected socket and one connected to
MCTP_ADDR_ANY into the same bucket, and mctp_lookup_bind_details()
matches both against any source EID. The duplicate check treats them
as different peers, so a second bind() with the same net, local EID
and type succeeds when only one socket is connected to ANY.

Compare effective peers (MCTP_ADDR_ANY if bind_peer_set is clear). A
duplicate bind() now fails with -EADDRINUSE when only one of the two
sockets is connected to ANY; it previously succeeded.

The issue was found by Claude Opus 5.5 and Claude Fable 5.2 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix and this changelog were drafted with OpenAI GPT-6 (Codex) and
reviewed by me.

Fixes: 3549eb08e550 ("net: mctp: Allow limiting binds to a peer address")
Suggested-by: Jeremy Kerr <jk@codeconstruct.com.au>
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v2: Restructure the check as Jeremy Kerr suggested.
v1: https://lore.kernel.org/netdev/20261202165000.49967-1-bugs@stellman-greene.com/

Tested on net 3c8881ee9806 (7.4.0-rc5) in arm64 QEMU with KASAN: a
duplicate bind() succeeded in both orders before the fix and returned
EADDRINUSE with it.
A reproducer is available on request.

 net/mctp/af_mctp.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/net/mctp/af_mctp.c b/net/mctp/af_mctp.c
index aa22c0860712..ff4adcc12967 100644
--- a/net/mctp/af_mctp.c
+++ b/net/mctp/af_mctp.c
@@ -728,13 +728,12 @@ static int mctp_sk_hash(struct sock *sk)
 	sk_for_each(existing, &net->mctp.binds[hash]) {
 		struct mctp_sock *mex =
 			container_of(existing, struct mctp_sock, sk);
-
-		bool same_peer = (mex->bind_peer_set && msk->bind_peer_set &&
-				  mex->bind_peer_addr == msk->bind_peer_addr) ||
-				 (!mex->bind_peer_set && !msk->bind_peer_set);
+		mctp_eid_t ex_remote = mex->bind_peer_set ?
+				       mex->bind_peer_addr : MCTP_ADDR_ANY;
 
 		if (mex->bind_type == msk->bind_type &&
-		    mex->bind_local_addr == msk->bind_local_addr && same_peer &&
+		    mex->bind_local_addr == msk->bind_local_addr &&
+		    remote == ex_remote &&
 		    mex->bind_net == msk->bind_net) {
 			rc = -EADDRINUSE;
 			goto out;
-- 
2.53.0

