Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798684432;
	b=DyNE/Lvj5eFoLZl7DImrofaPwuD32IsLUc0xWDkbJPm1COvJZ9XAyTyCVSLoxYocLP1r
	 HsmwQt/B0a3SUwI3NyDTvj1rGy/z3dXNs+IJ3BgqWb2vXNy7v+FYIQhrCE1wujdWD6Jph
	 PANFWyDiQ1oq3Q9RodiTEOJj0ag6JCbZbAyReMEpPh/sbiKgbV0dsODcPUJcp4PJOIpl5
	 IZRqX/L60WUlbe6DE7JO9u4rNMnRPzNE02vpZg3h/XXHUhRTPXBlprrHArlJkZbgN48Gx
	 nrXA1JcQ79l8FH8qtXTfLh67ZgUZF1JCDbviB6BX+kv+nj+cb6a0MRCbqOsIOm+FXTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798684432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pjluYBZcqkkHn7q+oF5iQKu8okaxL28PhaY9AYkMoQM=;
	b=5VfQ/R19DypAXupcz6ey+zrtkU8VjgJ0Avr/l7yPmfOE1pPOcteiOeFBrk4SF0vZaOfC
	 IW+PSkmuSBU2aqk5Sfo0eclbNraHztJiVX4IlArV9NNReTFMAwLAV8gpjTLlsHOSiwWjh
	 HsHJKQE35A6p0PUuFmirSqBcDH/Mm/9Jp2CRbzIAliBD+YmrsNE320dmYmz52WtMr8QF1
	 yMcajb3BIYzvYn9nNyE4MjGMxpeJ6vpUBCJAJd7g7vIn6WPvtuzj2Nr2u4nRxPYKky6cU
	 9b+cOO4ypw4NOYIOvPQ5nPjzZH2hF8bGK0d2FUFiHduhltRxJq7mMPb2azqweq6Kkkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qbur1Rtr;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 906EC606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 906EC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qbur1Rtr
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38ab487eddaso2382805eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:33:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798684431; x=1799289231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pjluYBZcqkkHn7q+oF5iQKu8okaxL28PhaY9AYkMoQM=;
        b=Qbur1Rtrr3d8ulCs2DWJH1CLWnHGbRWHQ3X6I0DK80p2aU1J8hkchrbDc0x0aYlolY
         vE5+h60/dpgFiqvEvegmh9ErHc1gx9mndY4x8CGWesVnn4mwu/cTU0LiIVc9kwsGGmfX
         tLUCTt4xufRBvC0/Q2P68Z+8+YmNvLlsW9uHEygL+mWRJwqOMedBgEWuydAHfVP9A+jr
         xrZgp1oHv5epwxh57LZvGQZB3bTHHHTKf22mpjwaSVO6aZ3Wp29pqZLPbvHNNdGwlQ8d
         TxRStjZyq0cP3zinKRNDPZZQXQyF2ESmi0b1WQH989QwIu+NuTBc/LL11gklMqgQpelL
         HmBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798684431; x=1799289231;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pjluYBZcqkkHn7q+oF5iQKu8okaxL28PhaY9AYkMoQM=;
        b=xfSFYYahX1h0dfAvpxC8W0M6QWxbsfb9wKFrQmFhdn8Q9YG3kWauXwfrlZ0wB9TFHH
         y4iW3P3WBlwl9pj9QxQFGDcHgQ5Cuj3QiW2kS3jP1AYOIFljTRxeenUePbmQ7jlKEzNK
         hjbsiYJyrU5oZxg6DaOtk1mVeBrgumivvu2xGSR4u65WbJ+HUjmt881H80vOmY2LIZq9
         lkmTsdppE0fooCpZHWrX/WFkGAPnTnKuoEdDeqarULJcO38cwRHhsIHk9xs/GeNZysAp
         7Q4x/ipTHdyRbRnYKdn58G4kbEcung8gbbIvCZNOAgzUIsxoY463u2kO/5fybzha/gdJ
         Xntw==
X-Forwarded-Encrypted: i=1; AL+hErExT7DWHWWbMJIXnV4dhLqjqAfwvG2cbB6RI8ovPNxtEWOjY4qzcuZFdm4q2npZMeKI2cdGt4TrEagCGMU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGz/mu67o3Y15DkM9aa1nRaa8OFxGlrrycKKUQag5a60BUGtraD
	nGxdaYhiJPEXh4/zTalPkV/tAXjSVMyGhDqClN+nmJeRvMpzqZErmOHu
X-Gm-Gg: AZFdTZekMIWhBFGHH1SSmUBPQmPgNxBXzBFnMS0jmi/W9u8JNGWafs3HK4xfsg+Xqd1
	qocVZ9EIPLKLzEheS7o9w08lc19PCf61nxPHTcmtAC1F8gXg7R1TguF84JVhQe4cr0YbEliJO0X
	nVDTVZOE8gPxMjQcYNDpWmOm3Kt/ymHBXVa6/BndhCxAG24HtSgMpW7TuDWofsyXagau9ZV/Jz8
	4RXacrZVMIB31U68zg3lerMQPv4fkYi+JLO3Pg9NwOzMqOzjnd03mDi0FdZFJtH4WUokrBF2/3w
	mhvPBY3f386fAaDo82apESzLZY7Rcd3a49lVmY5y37d1LycxQfa1H2Y9CyJMvfqNA8BL+Nro6MS
	N9l/zTmcPqDLZMI0YE9WY16U1vhn+wHBMRQfiDtM8b5QoW9ZHZroDYe7dOt2JjgPfJkseqDgo9r
	bL5li6ToL1H7LMMFnhO7ZB3peAKxDMnwqKeJzvaC+MrdMS4umonkK/vAZwPxNimJxIDd/I/kOGo
	qSOnDBAKx3hr3Al1FqhCZfwYpcFAO9HT5qdyZR1HNtjLf6vSzLjbpiOJLd+7jZ2yl7NqH7ZTsIz
	75XGHZNyYM4iZZEEKdKuJzWuLPpIAKT5meFkA3k/qaEEADKUMYd0nk7skdMaSmMUVjTAxYJwRTa
	iBj3rOToG4zPqd6+ICslPmhIKSJ4Sog==
X-Received: by 2002:a05:7300:7486:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-38b182d1fc9mr39547519eec.6.1798684430488;
        Wed, 30 Dec 2026 18:33:50 -0800 (PST)
Received: from localhost.localdomain (c-24-5-74-208.hsd1.ca.comcast.net. [24.5.74.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm33087491eec.5.2026.12.30.18.33.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:33:50 -0800 (PST)
From: "R. A. Yin" <ryingp@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Hui Peng <benquike@gmail.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"R. A. Yin" <ryingp@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] ppp: pptp: fix out-of-bounds read on short payload_len in pptp_rcv_core()
Date: Wed, 30 Dec 2026 18:31:45 -0800
Message-ID: <20261230-pptp-short-payload-v2-1-ryingp@gmail.com>
X-Mailer: git-send-email 2.46.0.windows.1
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

From: Hui Peng <benquike@gmail.com>

payload_len is the payload size that the sender wrote in the packet.
pptp_rcv_core() pulls headersize + payload_len bytes into the linear
data, and then looks at the payload without checking that it is long
enough:

 - If the sequence number is old, it reads payload[0] to payload[4], to
   let LCP echo packets through.
 - If the packet is accepted, it reads payload[0] and payload[1], and
   removes them if they are the PPP address and control fields.

If payload_len is smaller than that, the bytes were never pulled.  The
code then reads whatever is in the buffer after the linear data.

The second case can also panic.  If the stale bytes look like the address
and control fields, the code calls skb_pull(skb, 2).  The skb->len < 3
check before it does not help: skb->len also counts data in fragments,
while skb_pull() can only remove linear data and otherwise hits the BUG()
in __skb_pull().  This can be triggered from another machine:

  kernel BUG at ./include/linux/skbuff.h:2840!
  RIP: 0010:skb_pull+0x32/0x40
  Call Trace:
   pptp_rcv_core
   __sk_receive_skb
   gre_rcv
   ip_protocol_deliver_rcu

Do the first test only if payload_len is at least 5, and the second only
if it is at least 2.  The bytes are then known to be linear, both for
reading and for skb_pull().  A shorter payload cannot contain what the
tests look for.  Do not drop it, because a single byte can be a valid
frame with a compressed protocol field.

Check payload_len and not skb->len, because only payload_len bytes of the
payload are known to be linear.

The panic was found by an AI code review (Claude), which also prepared
this version of the patch.  It was triggered on an unmodified v7.4
kernel, in User Mode Linux with a tap device and between QEMU machines
(e1000, e1000e, virtio-net and pcnet32; not on real hardware).  With the
patch the reproducers no longer have any effect (checked with the tap
device, e1000 and e1000e), and 24 test packets (IP and LCP, with and
without ack, compressed protocol field, fragments, old sequence numbers)
are delivered to PPP exactly as before.  pptp.c is the same in v7.4 and in
current mainline (f69035c81d74).  The selftests were not run; none of
them covers PPTP.

Fixes: 00959ade36ac ("PPTP: PPP over IPv4 (Point-to-Point Tunneling Protocol)")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Hui Peng <benquike@gmail.com>
[R. A. Yin: keep one-byte payloads, rewrite the changelog, test]
Signed-off-by: R. A. Yin <ryingp@gmail.com>
---
v2:
  - do not drop one-byte payloads, a compressed protocol field alone is a
    valid frame (Sashiko review of v1)
  - check payload_len >= 2 at the address/control test instead
  - describe the panic, add Cc: stable
v1: https://lore.kernel.org/netdev/20260919212856.3241262-1-benquike@gmail.com/

Sent with Hui's agreement. Hui is still the author.

I will send the reproducer to the maintainers privately.

 drivers/net/ppp/pptp.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ppp/pptp.c b/drivers/net/ppp/pptp.c
index a797a0606f6b..7aca03ef737a 100644
--- a/drivers/net/ppp/pptp.c
+++ b/drivers/net/ppp/pptp.c
@@ -317,16 +317,19 @@ static int pptp_rcv_core(struct sock *sk, struct sk_buff *skb)
 	payload = skb->data + headersize;
 	/* check for expected sequence number */
 	if (seq < opt->seq_recv + 1 || WRAPPED(opt->seq_recv, seq)) {
-		if ((payload[0] == PPP_ALLSTATIONS) && (payload[1] == PPP_UI) &&
-				(PPP_PROTOCOL(payload) == PPP_LCP) &&
-				((payload[4] == PPP_LCP_ECHOREQ) || (payload[4] == PPP_LCP_ECHOREP)))
+		if (payload_len >= 5 &&
+		    payload[0] == PPP_ALLSTATIONS && payload[1] == PPP_UI &&
+		    PPP_PROTOCOL(payload) == PPP_LCP &&
+		    (payload[4] == PPP_LCP_ECHOREQ ||
+		     payload[4] == PPP_LCP_ECHOREP))
 			goto allow_packet;
 	} else {
 		opt->seq_recv = seq;
 allow_packet:
 		skb_pull(skb, headersize);
 
-		if (payload[0] == PPP_ALLSTATIONS && payload[1] == PPP_UI) {
+		if (payload_len >= 2 &&
+		    payload[0] == PPP_ALLSTATIONS && payload[1] == PPP_UI) {
 			/* chop off address/control */
 			if (skb->len < 3)
 				goto drop;
-- 
2.34.1

