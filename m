Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908579;
	b=WV17P7zu0f26yQe7rCvKUisA8muDbDu28l6vBsuUmXQvCixUrvzZhoK4oRFD7Hg7i81N
	 RyCKzwiVIRGGt4cHx2ZLoPVOvVXt1KKCerSev/MITILdvL9AKziD5B1iO+ebYpQyz+U2P
	 DXbFCjPqG27nL7mS9+xQCS9PQCX0Jg+EuxK7kzaTGGQ8Brhz5RXJEp5lKUp/pPPtYqGgS
	 CH6r3Yj6XLlbRstPFjs3zO1rBa6Me+1Ibv8bMX+uulUXB0M9yneQCWw9N79geenugI9sK
	 miZvurjAml22IEGlbG8U8lYqIht1Jwd/AXexM+Ir7nH90EOxmN994rMI3HSe7u06Ecg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dcemvIzBmf05qhwlL5XBujQYgoZoIyL2CAIRuIHBBEM=;
	b=EvR0RGFihxca35OLLOa8LbwaybpAWCoCtlyn55JsPCyqaiGu2PZ/DEYvtwYVZNqDUnyL
	 uFEBc34BwAbsHtEUq5Yv7Fb5LQD9rgQVCNZeZOejAo6IMr3nKkNwOwgowEIywziEfvVEK
	 xqSQbLeoicTk9jtsciIaa16mqnMZGBHOLp+Y2x8KoDTQr+rVPszulMpHaeynDF+0krYyJ
	 jOWzA2vRODPFeQLeWOq8ijSWfKBlVM/87z1boMwhnHCKp7Jm/kMSQi6PIddkslpSf3ZAW
	 BJCPg7CX2S+CDxHdt02M/5l90kItNq8DbBEglXh9/RMHaVAMGKL4Q7W1qi4xF+bLQhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=SyLNGJTV;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1B7606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A1B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=SyLNGJTV
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so268719a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:02:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1797908579; x=1798513379; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dcemvIzBmf05qhwlL5XBujQYgoZoIyL2CAIRuIHBBEM=;
        b=SyLNGJTVSC9lhlylrrzUcWdwhfmsAXlJuvzjiVZ5f65shrnTPePXlRA1sv9G31mtGf
         AGQPWtS2EDr3G320UySlEpU89PvkDuQJUmw0uuJJCv0hLmRnVFb0Hj7eqn6WCtVuGoJL
         XZQdPUFLamM+xkBHGnaRMM0LWBwntQSsbuH2x4/TN5d5o20oQYHb4v2I8W2+NjWWnpIo
         GubdmkifBRBt2uN2bNjPYMJ30Hz80n+r1pxXkNwNVAMytVHGWwrQrIHQHMOvVSE1mDug
         vYnPm2nbzM21ZHZlXU0NsWEN9N2nUBAxsw0dxqH/g5yPmlU1pr3Orj7g3hWAoB5sNZi+
         rglg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797908579; x=1798513379;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dcemvIzBmf05qhwlL5XBujQYgoZoIyL2CAIRuIHBBEM=;
        b=SIY0Ww20ahCN+uAwU6TGQyMQtzll7Eb0f08MYCjrs87BfPKlt3+rkURBvQqbMz1gyz
         WGb9JTFFR2/06+m4dafYK/YnRHH1oWRSIDvnjwVSXeoGs98DLuR0/XRumGnLXbETVGvi
         DtOKTxVLgh7EhuBDEgq9d3S1DljD7M4qTLm7e45GXRzTjo2EkpdPj5W2/LWbACBxltfE
         PWbO7a3QLdsmpbep8o2vZisE2dPT6ohQukRsUuv+SpLV2SIOEllmLgIMJYdDb8sV+v5L
         gsp+JL6g3oMmHSgvIbM8aYXUlGAvMRTn+bzB2DJ96bPL6v62D+qHphTjuaDlZ++n+O1Y
         /lBA==
X-Forwarded-Encrypted: i=1; AL+hErGKR/REI8fJiyxA06JklK6077RNRuQgmD+XbZdhDP14r83lSEBaNtt6uo6+mLCIK44IpJlb4X7JHD1sYwE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFruiP6U8rUKwx2ue4b58Oncq87oldlOdt69L01DwYG776/sT6S
	3GEeUbOCopSJiurcuRCvf+VTloqOTFddM7d/zBIeWIz3BFQiwKHioUWfi3wfXTwQVdfO
X-Gm-Gg: AZFdTZdRz5x67KKmz3+0QY8aD4NcJmd4IZinMd2vQQGWr/hXZAgBYcT72h32sG1Oj4U
	VLRdrjSsk+RhQyJvayySHI2Tyz0qxir3tX8ScxudxMsiw2rRG/bX65H9pfDB4y9lC60oVQAVyuJ
	dmeBQ3KfAI6A3yXOVqIYsJ3Qa04Ff6D2r4NuFRBk/5q7Kwm1SdSgRee28WlXxy1RMPZNgcjnECq
	0mCwlZPj4xb7TbdU3ql+uBbkDBks/LAd7zcQ7Df/Hz9YSdzLzzqSBt2Yzt8uhqlsKsQJJTwI5ya
	i+8EhXBS6M3DjsWR1hPXytKx7m5JjvZ1d5BbHUe4ztaxt6lm8WAnBbQ7U4r/2EOouaZY/k0Jru/
	FuuAa/4Qizy6xsa8ppgSUYzyOTP+Vc6cBXjUOUTAkKvaaDQgc95Hl8jYwi48xu7vETHdREeUkq6
	7hLfIWrHMmNjF+LYLEuQVOxOxdKzJKgUAovH3QDPvo5CxaTJuK/lD+04aG3qpabCRuJgTJlgRjX
	GCglShYIXo8lRYNd+lwIKY1MCN+Y+XdqM4gE+sEa0erDgtewESFw0CvDlullWIKWtLIUgF8G6ER
	1yfVoW6xmQlJptSwv0RTuH1GgrISiCcHt1KJ8BlpAG78nAg=
X-Received: by 2002:a05:6a21:4eb2:b0:42e:cbae:8569 with SMTP id adf61e73a8af0-430ddd0b834mr747954637.53.1797908578670;
        Mon, 21 Dec 2026 19:02:58 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535a5sm7016595a12.18.2026.12.21.19.02.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:02:58 -0800 (PST)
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
Subject: [PATCH net v2] net: fix KASAN out-of-bounds read of alloc_skb_for_msg() headers
Date: Tue, 22 Dec 2026 03:02:52 +0000
Message-ID: <20261222030252.588102-1-piyus@presceralabs.ai>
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

Copy the first skb's headroom into the wrapper, so that the copied
offsets lead to the same headers, and its mac_len, as __skb_clone()
does; count the new head in the wrapper's truesize.  ESP-in-TCP
messages that start in such an skb are then also decrypted with their
real addresses; today they are dropped.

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
v2: copy mac_len too, which xfrm uses to rebuild the mac header, so IP-TFS
needs no change; add to truesize instead of replacing it (Sashiko review).
v1: https://lore.kernel.org/r/20261217093204.1095823-1-piyus@presceralabs.ai/

Tested with KASAN on net/main 8092f60a2062: our fuzzer's program reported
in 3 of 3 runs before and none of 6 after.  With v1, tunnel-mode and
IP-TFS decap of such a message lost its Ethernet header, and IP-TFS
wrote ETH_P_IP over the inner source address; v2 keeps both intact.
Reproducer available on request.

 net/core/skbuff.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 81d101efb8ce..17be88856a33 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -1642,19 +1642,28 @@ static struct sk_buff *__skb_clone(struct sk_buff *n, struct sk_buff *skb)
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
-	n->truesize = first->truesize;
+	n->truesize += first->truesize;
 
 	skb_shinfo(n)->frag_list = first;
 
 	__copy_skb_header(n, first);
+	n->mac_len = first->mac_len;
 	n->destructor = NULL;
 
 	return n;
-- 
2.53.0

