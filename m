Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499941;
	b=arGHcp/j3R6AyS8AnBuxHN3zriIlregNmBo+Jg5XyvNaauPZhKNZ5aHAoGvPLq4xVyRq
	 HwlrQMRSNmxgeQQT+rWZLYvBJ+/2jSYLIpwJ1amYkDTJ4N+nk1X9iwXAhjmN/TVvhni5u
	 b8FkjdYkoJPRYEfpJapHcMErDzvhDX6EVD7yDM/haZmln2U6P3IU/ApLbphw4Ght+KrMy
	 b/glVRF8Rrn0sLZ+KnWMz1V5wUSXCo2tu+Jj+bmsZgObrIA0MToxPK1X3YKvSke8AFq59
	 2ai1CTdSwKcTev73gEwx7Tny5G0qnSEyiErS1+dB8bIzIiuDJGhbtrvDynjteYPbyDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=22cfEbJDQy8EVH0O1Buh4nf3oNb8t7eOvLP0gOApXGM=;
	b=hAL1LS0YoUfUsvkKWEGgH/aGvyU0BBVaqIGmD+0ODNCqvVAD1pwoEDsmtYDc6RmDl1Gt
	 4qX5gmZZ1zH5GXFLz+u5dnK+AWDsCFZHW+veISQ2Y9YWIl3/eBbK9FG280Dmla3BWe/We
	 DpvYeGgTmRxSAeGwbNlNlgDSX64RF/8lfB8cKivuL/1Gqlj84fFgIm5F3yJt+Fxlo6zF0
	 hvmi4YbEPsI8/aj7Qri/x1ZGrImIL2KaDi4VivC+wevBVNWK0+YLcOK7zAWCjL7JVypkJ
	 Lqv9b82won8cIhvxGLbsNAHBUmtAdXy6zAfjWOC8q0+mTDITm8yybJsnu9AbJRO7WIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=XhqWYAmq;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 295B9606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 295B9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=XhqWYAmq
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f4f5bf835dso4567045ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:32:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1797499940; x=1798104740; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=22cfEbJDQy8EVH0O1Buh4nf3oNb8t7eOvLP0gOApXGM=;
        b=XhqWYAmqkjJb+ei5O+kjARLU62FTlb4wcySlCDE2fm+arKEXmFKmnuwVagFsa73qUQ
         ccrIHKkeYeN6qyJFN7cqSqwm4KC3VYFtFUYcUWdrc/ulzcgAM0rhQPNotDMK6A5EN/O5
         edE5e5naGWxBU0tRZYYkGkf7hJJIcw9lz3Gxwec4DhpP5RSQKtrKn/8FV24AyuIHMlA7
         N3GMoJK5fcZZh63Yie8LyX8RVtuVSuqySSDVHwxQX+5FbNOR0awX7xOBLP4y5EFKDcaG
         6PfVdgA3sCEIE8/DAbQXEZ4r2yLF1Q0JKmlbIw5haPYQPV7VSDaNbSmvzQvZobymHF8t
         pWSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499940; x=1798104740;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=22cfEbJDQy8EVH0O1Buh4nf3oNb8t7eOvLP0gOApXGM=;
        b=AtyCKNhMBLvgk1yFecMMHTNBeTWtJCF1E+qPAy22QtljYWB+K4kwJBDKvk4SOHw0It
         l0kOV99wK5V0c9myXkppVr2RvZipF03nwDUMLNCZ2acLrFp807/RSwPF8hY/T2zvICuU
         n7et3VvEDmFLBSfrHAQ3PArtc/2f3Og8CAudhNZTEfC09lsZYmlZXySa42h7Otb9Rf0J
         axxnh9F7Gmf6RFJiagLXWbmuMxogmQK7BOhGypq68XduLAJUlHJMXobW4tx6IJA8gVXQ
         /NcxATJgkKPOWgOolypqbg9kF/ahoAGtlRhKOjaiwRvToaLlUnkNCPYUHZRg1ZsIcrnB
         mSWg==
X-Forwarded-Encrypted: i=1; AL+hErF4kpsMeiRDc2hagWCkmgDXgU2M8lZpU66lAgfykMTOAaMi1+gIzkRIUg9ytbOWVHElMVdCWsqgyGuq7eE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHp14YeVs6B+awbb3ZD8WJKBL4L0mNlKS4Yu8uPnIMv71X9syyT
	d9yRg02xAbXCC+VOhMtUFnLR52lgVAUDeLodhQRvs1BzsiaKo78u4f3J19Bh2gCEsz11
X-Gm-Gg: AZFdTZcWwpgMAmUkYpv3B3BOVbHb5l4lirPFcYOFznYQPTxC72z4T/UAw+X750NOOi0
	wm7qX1gFqFTQDuzitifXJ9+kuuCDnMiV0V7plyODQL9ax7gqIEFPlmvcUg/zXga2BCg1f0qlg4G
	5pf0IGleC8F52GTluHzQVFiWdz/7EB5OBNNzPT5IKzMzS6Uj+TbXUmbW1AsHXfF5MW1OnEhT880
	w84UoyWyOTOQqgA8Wh9BRXUVBthv/gok3+xL75xxpt+JMHqDXLTIrnTrA+RoeU9IkxLSkwrnqYZ
	hm/v9GCZlS2zoLW2GhQ5RpxFRmNmkiX4jAzUO4F/4G3KESGc8ao0AsZjT24iw3MxJoO42xZN4Vo
	z5vxYNQ/OYgToKzHod2D66maXRu+f1mIr5N9SOokfu56jUFfgrXtIIE76SsF/Yxh53/CzjMGFAQ
	5bnDijjDh8xUo1lMq1fSGBbtTquxCdMWcG4Smi9magO4cdJH7xk0ZqIICu3EBtpxCRVQNczG5mS
	QotLmEZgTUAhdCPKSwYVdEzp5TOE/RiEOi4XksSxn2d2Ljt2h1HX1IqsIf848inm89XwjOuq3Zn
	EWfANObeVETAFyo4Be8j8wnHk8kK4M3Hwh50OiWJDwNm4g==
X-Received: by 2002:a17:902:dad0:b0:2ef:d46a:aa2b with SMTP id d9443c01a7336-2f548b4fc24mr11578215ad.38.1797499940440;
        Thu, 17 Dec 2026 01:32:20 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5339e13e1sm31688705ad.25.2026.12.17.01.32.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:32:20 -0800 (PST)
From: Piyus Kedia <piyus@presceralabs.ai>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Sabrina Dubroca <sd@queasysnail.net>
Subject: [PATCH net] net: fix KASAN out-of-bounds read of alloc_skb_for_msg() headers
Date: Thu, 17 Dec 2026 09:32:04 +0000
Message-ID: <20261217093204.1095823-1-piyus@presceralabs.ai>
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

When a stream message starts in an skb that has a frag_list, such as a
TCP segment reassembled from IP fragments, strparser wraps that skb in
a new empty one from alloc_skb_for_msg().  __copy_skb_header() gives
the wrapper the header offsets of the first skb, but they are offsets
from skb->head, and the wrapper's head does not hold those headers.

espintcp then pulls the message into the wrapper and hands it to
xfrm4_rcv_encap(), so the "IPv4 header" that xfrm finds there is
stream data from the TCP peer.  It is used for the SA lookup, and when
its ihl is larger than the room before skb->data, esp_input_done2()
wraps the transport header and xfrm4_transport_input() calls memmove()
with a length of -65476:

  BUG: KASAN: out-of-bounds in xfrm_input+0x3035/0x4090
  Read of size 18446744073709486140 at addr ff1100004c414d10
   xfrm4_transport_input (net/xfrm/xfrm_input.c:401)
   xfrm_input (net/xfrm/xfrm_input.c:705)
   xfrm4_rcv_encap (net/ipv4/xfrm4_protocol.c:84)
   handle_esp (net/xfrm/espintcp.c:56)
   strp_recv (net/strparser/strparser.c:301)

A user in a user namespace can trigger this over loopback.  Without
KASAN the memmove() overwrites the memory after the skb until it
faults, and the machine goes down.

Copy the first skb's headroom into the wrapper, so that the copied offsets
lead to the same headers.  ESP-in-TCP messages that start in such an skb
are then also decrypted with their real addresses; today they are dropped.

Fix it here rather than in espintcp, which cannot tell the wrapper from
strparser's usual clone of the first skb.  The other strparser users,
KCM, sockmap and ovpn, do not read these headers; for them the copy is
a small cost, paid only when a message starts in such an skb.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: e27cca96cd68 ("xfrm: add espintcp (RFC 8229)")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@presceralabs.ai>
---
Tested with KASAN on net/main 57f37cc793dc and Linus' master
db76e4b3b62c: our fuzzer's program (IP-fragmented TCP over loopback, a
fake IPv4 header with ihl 15 in an IKE message ahead of the ESP one)
reported in 14 of 14 runs before the fix, 4 as uid 65534 with no
capabilities, and in none of 22 after.  A message that fits in one
segment is decrypted on both kernels.  Reproducer available on request.

 net/core/skbuff.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8ac7ad1378a1..9891b22769d0 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -1642,12 +1642,20 @@ static struct sk_buff *__skb_clone(struct sk_buff *n, struct sk_buff *skb)
  */
 struct sk_buff *alloc_skb_for_msg(struct sk_buff *first)
 {
+	unsigned int headroom = skb_headroom(first);
 	struct sk_buff *n;
 
-	n = alloc_skb(0, GFP_ATOMIC);
+	n = alloc_skb(headroom, GFP_ATOMIC);
 	if (!n)
 		return NULL;
 
+	/* __copy_skb_header() copies the header offsets of @first, which
+	 * point into its headroom.  Copy the headroom as well, so that the
+	 * offsets still lead to its headers.
+	 */
+	skb_reserve(n, headroom);
+	memcpy(n->head, first->head, headroom);
+
 	n->len = first->len;
 	n->data_len = first->len;
 	n->truesize = first->truesize;
-- 
2.53.0

