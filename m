Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711536;
	b=TZ0HbUsEs5Aa5LC3i1579ZRrlNUetvbb03X0/sdjBZRPPhQ+qg4xmkA1AxB75r+TFj/t
	 ZglwL65zdPBO3NbU5DFNZTpzVji93X/rzORZ5VAPCk4B/H3Yr1eqlLcEDxvOddL5IucjI
	 JMXUXhdfMEvhmqhaO7cPCJwtCeqCOq2pmgGdRiAW/i6tdT+NZqvGNh3rxAkN+uMOkUl8K
	 SRnHoe+kwFkCqxgieIF95pRL0xz6CNowKcCYb9qDJBYekjFVf+dRn8/oSakDbJM2u3NJm
	 0EfaYN/ypWNDnMBIZVBKA+Po3nuO8rai2AigBVd0U+Dw1Xg5SOFLlatyUvLgpve/+CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NwNtpQIK86A1cneqwhoybRcuAeVV8KNFiRSvuwllSNE=;
	b=469IFz7Meai+eXN+thv37Lt0fQF2i35CtBvO9ikAEEMGf+H4B+U75fMAK8Z0haYwPIqR
	 q3DQRiSDVZPocBgCHIjaPDo8nvmDWJOosg6ZEmZMJkbXuRcHiiGn+uGez9rvnUPb8GgjW
	 4HDFHpGIbk4ctgzar95JmwqlNU5oMT1xYAn/CFH6TQ+pVEbUqoSWvslvgOiyiC79B5UrH
	 YAdSU2lS9JixGVA0oLBP5nQdFEdiOid42youI/RGW3ZTAeWDOCXn1CqA77MDa89j+rl7h
	 6MG/8veDxy6OJwbYVrQaAnTVSR+2ZChFdp4gRtVZgz5ef+8wOqi2xZaWuGAFc+mzS4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ajb5zfHJ;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D13606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:32:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D13606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ajb5zfHJ
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso337470b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 22:32:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711536; x=1797316336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NwNtpQIK86A1cneqwhoybRcuAeVV8KNFiRSvuwllSNE=;
        b=ajb5zfHJLVTTwPwGg2Sw3pMhbCwRuqZO5TSzqDBHQeqaRleRgmTQ/ab4hAHICSsOwz
         wU2inu2NJx74J1w9/nYuDApLZ1dHBoZnQoGdkp/17sYXqWCTUbBXUb8mceNy/kVwVi3U
         PjfP3vPfHy0If8WdApDhMhFAn04mIKNWmsRBWSYV/AvfARx8mZcaZOK9y0HSD/KV1M5E
         4tWvEn5gERumeEyx/ie7FUOZMwuhHB/1Aaobz8I4H8uLg7iV/6TRZJbV8pyfy53o3xao
         4FqADLrjNv0IsjTYlr0jV9Q105eZcFNFVl6j1QmdVt2bN+jcGUz5v/BnsHxzC8S9WGE7
         bK0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711536; x=1797316336;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NwNtpQIK86A1cneqwhoybRcuAeVV8KNFiRSvuwllSNE=;
        b=sQdVABnm1PeUFefJfz0315Ov5kqeSXneI/mQY4qNBOC9Jf2cSucQtoqIfAgjdiQlyF
         hTmfeh1WyZ6Ei3vvXVDcmZx5EpPcaJede7kapAL0uzp9HSnq39QsntpCslswbJwUV6Gj
         lW/APtphkR5febYeD0xAcNXXPpv1sJVeRHa33bMRkQfAsGC68yPlTqzrPV+ctX2UUCGq
         UNlg345rvU15Yj4GIPPnoR2BgNiA31aROa3NoRTw1+syK6PGlXIqjTsjFpJFK8V9uwpi
         yTA4XrUmp3RcvYONHrpyTEf7n9frF/k2Px3PoOTV4xwgUjBvc3FN+LK7EdBSivXO1S5s
         2vEg==
X-Forwarded-Encrypted: i=1; AL+hErEelVjUB72fEx31bhMHGFBBvJGVTQCRWn66E0w/OhBiOawGwrIYweaszlI2DzcU9LuYN7NJfivDXB42cLI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBZDFvTgnkzSRNGgruB5V/yms5K163g/6MReBXg+zj2eGkGm3n
	nmBHUXBXArUhHZm0IUL/4jttnjsR/tEQsCbp6nA+hUmLwxS4hrP7o96Y
X-Gm-Gg: AZFdTZcMepJUraAECS5DYjcdX/D4O1xwHZhAE6W5ZI01xraBsB2i9/WR7ZVx7IsDaXQ
	uHrrsr+qQeznFCKcO92PiiKlr3I1LztxMYPCZbFQizsvUHuxqk6/p0HSISfrStWhI+uwM6BRTe3
	jqZT+LrXem2mVfGJfLaiX54FlWPUDiqkLGmvbiODRSm4gx0/3kaxuUeY7KnCQAhYokcehX1n29i
	Pre5mx9mPTfq4d+X5ugLX0qGGNCriXW/VnUVVDLpHX0+EKi8q0XIMLz6ofU8SBf2fV2DyM8hPRc
	BO4cVV1l3mYzHlIF24i8iSGM7a6aYbVwaZLspsI4ZQ13Ki+koKbSSYaBWvBWAXr6Y60r2VJ7tny
	UqUS+MlToStPhhIHLMrEsNgMmWumA0JXpxHbBj88DvvAZL4n9OgRU8a/HeeLoYH1iZ1wwlMgUpV
	MV2hZNpOoJG5ztr+FUbt38DhlYbvDNynuni7d4G6vAxtRbTcVGB3Iw3GwoM7vHUJXCnaUWDCHFs
	p68gB4H0ITHMmqKAl9kizfbcTvX/pan1UvAwcI8vvYYP7tXR7JPOh0hB12hpMYh7m3U44PLPmkt
	cGfnCF7bIsWibpww++Eo/b3wDd443eW8DewrvILd3bl0WdeF8nx7cZxS/0b9iiROdYbRYYo12b1
	Vn8XPc16KAxSY9w==
X-Received: by 2002:a17:90b:384c:b0:3b4:fcba:8c50 with SMTP id 98e67ed59e1d1-3b84bd5b361mr1124402a91.23.1796711535757;
        Mon, 07 Dec 2026 22:32:15 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bcfca7dsm2585574a91.1.2026.12.07.22.32.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 22:32:15 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Mat Martineau <martineau@kernel.org>,
	Gustavo Padovan <gustavo@padovan.org>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhao Li <enderaoelyther@gmail.com>
Subject: [PATCH 2/3] Bluetooth: L2CAP: keep ERTM state when cloning a frame fails
Date: Tue,  8 Dec 2026 14:31:40 +0800
Message-ID: <20261208063141.40033-3-enderaoelyther@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208063141.40033-1-enderaoelyther@gmail.com>
References: <20261208063141.40033-1-enderaoelyther@gmail.com>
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

l2cap_ertm_send() updates the queued skb and the channel before it
clones the skb for transmission. If skb_clone() fails, the loop stops
with tx_send_head still at that skb, but the FCS stays appended, so
the next attempt appends another one, corrupting the frame length and
eventually exhausting the reserved tailroom; CONN_SEND_FBIT is already
cleared, so l2cap_send_i_or_rr_or_rnr() does not send the final bit in
an RR either, while the frame's control block keeps final set for
whichever later attempt succeeds; last_acked_seq already equals
buffer_seq, so l2cap_send_ack() takes the acknowledgment as sent and
neither sends an RR nor arms the ack timer.

The peer then has to recover through its monitor or retransmission
timer.

Build the control field in a local copy, as l2cap_ertm_resend() already
does, and update the skb's control block, CONN_SEND_FBIT and
last_acked_seq only once the clone exists. When the clone fails, remove
the appended FCS, using the per-frame flag that decided the append.

Fixes: 18a48e76640c ("Bluetooth: Refactor l2cap_ertm_send")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
---
Tested in QEMU/vhci with a test hook for allocation failure. The send
path preserved frame length and ERTM state after a failed clone.
No new W=1, sparse or Smatch diagnostics.

AI assistance was used.

 net/bluetooth/l2cap_core.c | 32 ++++++++++++++++++--------------
 1 file changed, 18 insertions(+), 14 deletions(-)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index 1a8926db5ef0..9677c6f76ecc 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -2162,7 +2162,7 @@ static void l2cap_streaming_send(struct l2cap_chan *chan,
 static int l2cap_ertm_send(struct l2cap_chan *chan)
 {
 	struct sk_buff *skb, *tx_skb;
-	struct l2cap_ctrl *control;
+	struct l2cap_ctrl control;
 	int sent = 0;
 
 	BT_DBG("chan %p", chan);
@@ -2179,19 +2179,15 @@ static int l2cap_ertm_send(struct l2cap_chan *chan)
 
 		skb = chan->tx_send_head;
 
-		bt_cb(skb)->l2cap.retries = 1;
-		control = &bt_cb(skb)->l2cap;
-
-		if (test_and_clear_bit(CONN_SEND_FBIT, &chan->conn_state))
-			control->final = 1;
-
-		control->reqseq = chan->buffer_seq;
-		chan->last_acked_seq = chan->buffer_seq;
-		control->txseq = chan->next_tx_seq;
+		control = bt_cb(skb)->l2cap;
+		control.retries = 1;
+		control.final = test_bit(CONN_SEND_FBIT, &chan->conn_state);
+		control.reqseq = chan->buffer_seq;
+		control.txseq = chan->next_tx_seq;
 
-		__pack_control(chan, control, skb);
+		__pack_control(chan, &control, skb);
 
-		if (control->fcs) {
+		if (control.fcs) {
 			u16 fcs = crc16(0, (u8 *) skb->data, skb->len);
 			put_unaligned_le16(fcs, skb_put(skb, L2CAP_FCS_SIZE));
 		}
@@ -2201,8 +2197,16 @@ static int l2cap_ertm_send(struct l2cap_chan *chan)
 		 */
 		tx_skb = skb_clone(skb, GFP_KERNEL);
 
-		if (!tx_skb)
+		if (!tx_skb) {
+			if (control.fcs)
+				skb_trim(skb, skb->len - L2CAP_FCS_SIZE);
 			break;
+		}
+
+		bt_cb(skb)->l2cap = control;
+		if (control.final)
+			clear_bit(CONN_SEND_FBIT, &chan->conn_state);
+		chan->last_acked_seq = chan->buffer_seq;
 
 		__set_retrans_timer(chan);
 
@@ -2217,7 +2221,7 @@ static int l2cap_ertm_send(struct l2cap_chan *chan)
 			chan->tx_send_head = skb_queue_next(&chan->tx_q, skb);
 
 		l2cap_do_send(chan, tx_skb);
-		BT_DBG("Sent txseq %u", control->txseq);
+		BT_DBG("Sent txseq %u", control.txseq);
 	}
 
 	BT_DBG("Sent %d, %u unacked, %u in ERTM queue", sent,
-- 
2.56.1

