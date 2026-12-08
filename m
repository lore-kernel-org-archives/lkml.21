Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711543;
	b=q4LPlZw83oZYQN4eCJBmiiHz7JGxUKoBvTC/GFF/yQyWZow8Hi/9+DzC3xgANnD6kXZ5
	 fr1TxjR57+KTc9giDw/QRwCA4vcECnyn3EypZ+BIYK7p8MAjm/rSfiNEgVMerHXP82N52
	 ddYcxi9/+ImFGwc3ZdjBavpoNYJw0fKxQSQ6gNA2oB8PM8iXp12/Ib01Y8DEMswPWzmCQ
	 FWptRCwz6IWKc+MtFu9nLefz9yJZI8Utes/bA/VgUua66s2nMxZ7YeIJ3+JeDtYVx0FUA
	 +AdE+HHpsIgXGlYXyQb+SCjGedLkQ+DTmVBozGSMEYkq2y6DpRkSNlzc5rLScPjz1KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kmh92suz5vEjPc8TbvTHc08sWmlPn6CnbmLT5habT/E=;
	b=JXfz+jxv1V+e2yQee3gpUY5qkRjGFYLJ+trasWQBsgsF4Sk5PK65Xz1cqMyiukTgH8VW
	 lMykJAuObQ3B8rXP0AqsnFfZUM/C2OEbEaoFRHlit98pSuTJE7odygWYhvQekBXWDz0UW
	 fGz29IhsGaPKgNVEblkRu5hY7iDbwMygDBcD4B84WJhsOZ2nGspDsLH6TpDg92kE4yRMg
	 jIx42LkMq7+ANOQPjW4CoQFxtm9uNy1fwQmIYrFtIvSjH1gL5e5SqFb2yfM/PV1KrGH0M
	 yYTdF/bsEpCqwx6/AB5ay8GU12hVAVfEh0IT3vpqyH7Vtph8xYWR6BHE2otrpKNBhGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05ikQ81L;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA5EC606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA5EC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05ikQ81L
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cdb1199bfd8so1997309a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 22:32:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711542; x=1797316342; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kmh92suz5vEjPc8TbvTHc08sWmlPn6CnbmLT5habT/E=;
        b=05ikQ81LJg/Hoapvw2ox9g+Z2ZM/1irPAZvDUhbmVxWzmHNA25rx86f54+KdXfD+0s
         5kRwPXh6AwlqD+HAGDufc4e4kJKJapunBg62IB+cW3jSpIA/TBbltvWDzA+XqiQ0hKid
         OaQ2R/NFiDmIqBkBXBOmgH4XVKpHElY1O7Ag8AGxOJEs0vJug3+CvbGJpeaNW+2gFLfd
         ZAW8nbw4kOveSOd0G+Vh85r+lOPeuFB5MoRP5LhML29G/dBecXxhNw0sgUDvH6tZnXcN
         hQoDQRklgzMWrmd9zdNlfmyfhbTbmAzu6RfNRvSsYTNQqjAf3zpXoLY/U4PBaJn3UucI
         9BmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711542; x=1797316342;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kmh92suz5vEjPc8TbvTHc08sWmlPn6CnbmLT5habT/E=;
        b=dz3NsayHL4SJRNuGTWWK73Lx1LDS9M6XItyLk0DzDM4D0UsF9ot/r9PCpCbtHcJVlI
         r5UszZr4YTszy1xGeABYv5lv2otQ56m5Wa/AxnjE9CWwty6MEk5xAjpKhvBi0YD317Yb
         UeOdbe77Dwh0FvswxLP2AZpfwmIR9TeB5xGEqDFZPQ57GAtZamEpdBdDLEIGLPQm5o5y
         zj40k/eJJv7NT2IPYjxma+0yducNA+CFSbH9ZEA2rxXVlyyhxnBAg4kVsLfU9LUT0rrh
         QwRaEki8vUep/o459N4zmqGhzvz2At8w+cGPy6CxWh6xSYqJGPzomzgBlSwUQLOML+SB
         Ny/w==
X-Forwarded-Encrypted: i=1; AL+hErFaOH4jmFfu8KdbWuvmwUnpCDFfpHBnW48Gf5/jE24jh0Z822xX+/QyUu58I+S8MucqWJtVR1U4Ptz7de4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjx8wkj+82xHtOma8PSzNQ3aT0e2i94YwsZAgSVYk1+kLC8jKm
	cFZRoaSqHvOs3m+zDyEGT+wuJA9qoSHNAqusSFng0Z5ybFyMipJEWdsr
X-Gm-Gg: AZFdTZdvsgFBO11G10grpd+JIWm4CUYbR6IArOdk7aX+owwOEgVli9TlYpAgABocGf3
	GiCGdI5uGPS4KUohu5L4LfhPcPzueeZ96128KMWSV6AY3mnmPkYvmsZp3G/iNh10tipEA7FRO/2
	lEHxgeXDIfESQbNIceXRp8/CA9GZdvSmIcVj3B8J3YO4ewrLKeoMQREczJfZKMlz9IYWxaZkXnz
	aeh1HgerdX6b1c3qONROP3Oxpq4TDzrI5B0076pfqYJGLWkbUxblyNbHi1V9uBaxex2EevbKlrC
	425O1pzGzWsJeZmj0BadjxdCX1CqWwT7mm512G/yTmIfRwHHilZgKtPIRiLVRDGMiqZnY6fDS5p
	Qwk7iytUpCaqBVBRRz2amk32eg4Nbzzf5v3+NZ2D9E0RITJgUDwPvgCYPBzYC20k2M8FEAJIa85
	MmQJ/Lr5mz7x8TMLX9qk04VezuTBhotcn8P317sGgknT2ucnOjn4fBUZ4Mw49kIm5UZn5tL6ll4
	lemE+70oO3GNLaGKRa/g8r2SwW+hRS7iOcJN8ChzCOikdA7a6WBtWH6I6+4p680j42saNweniQr
	PmbA97uhvwty6eNcz1w3FaTEoRalFHJvpO6FiqI6wtaLkTmnzlxIN6xIidVFgpthNQkZnUyinAR
	My3w7JKp/869Asg==
X-Received: by 2002:a17:90b:3807:b0:3b3:cab4:5060 with SMTP id 98e67ed59e1d1-3b5e0657961mr12592951a91.17.1796711542034;
        Mon, 07 Dec 2026 22:32:22 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bcfca7dsm2585574a91.1.2026.12.07.22.32.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 22:32:21 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Mat Martineau <martineau@kernel.org>,
	Gustavo Padovan <gustavo@padovan.org>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhao Li <enderaoelyther@gmail.com>
Subject: [PATCH 3/3] Bluetooth: L2CAP: keep ERTM state when resending a frame fails
Date: Tue,  8 Dec 2026 14:31:41 +0800
Message-ID: <20261208063141.40033-4-enderaoelyther@gmail.com>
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

l2cap_ertm_resend() counts the retry in the queued skb and clears
CONN_SEND_FBIT before it copies or clones the skb for retransmission.
If that allocation fails, the function clears the retransmission list
and returns, but the retry stays counted, so the frame has spent one of
its max_tx attempts without being sent; CONN_SEND_FBIT is already
cleared, so the final bit that answers the peer's poll is lost, and the
peer has to poll again when its monitor timer expires.

Count the retry in the local control copy, which the function already
uses, and update the skb's control block and CONN_SEND_FBIT only once
the copy or clone exists.

Fixes: e1fbd4c19a5c ("Bluetooth: Add implementation for retransmitting all unacked frames")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
---
Tested in QEMU/vhci with a test hook for allocation failure, with
patch 1 applied but not patch 2. The resend path preserved the final
bit and retry count.
No new W=1, sparse or Smatch diagnostics.

AI assistance was used.

 net/bluetooth/l2cap_core.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index 9677c6f76ecc..319ee3d382b3 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -2252,11 +2252,11 @@ static void l2cap_ertm_resend(struct l2cap_chan *chan)
 			continue;
 		}
 
-		bt_cb(skb)->l2cap.retries++;
 		control = bt_cb(skb)->l2cap;
+		control.retries++;
 
 		if (chan->max_tx != 0 &&
-		    bt_cb(skb)->l2cap.retries > chan->max_tx) {
+		    control.retries > chan->max_tx) {
 			BT_DBG("Retry limit exceeded (%d)", chan->max_tx);
 			l2cap_send_disconn_req(chan, ECONNRESET);
 			l2cap_seq_list_clear(&chan->retrans_list);
@@ -2264,10 +2264,7 @@ static void l2cap_ertm_resend(struct l2cap_chan *chan)
 		}
 
 		control.reqseq = chan->buffer_seq;
-		if (test_and_clear_bit(CONN_SEND_FBIT, &chan->conn_state))
-			control.final = 1;
-		else
-			control.final = 0;
+		control.final = test_bit(CONN_SEND_FBIT, &chan->conn_state);
 
 		if (skb_cloned(skb)) {
 			/* Cloned sk_buffs are read-only, so we need a
@@ -2283,6 +2280,10 @@ static void l2cap_ertm_resend(struct l2cap_chan *chan)
 			break;
 		}
 
+		bt_cb(skb)->l2cap.retries = control.retries;
+		if (control.final)
+			clear_bit(CONN_SEND_FBIT, &chan->conn_state);
+
 		/* Update skb contents */
 		if (test_bit(FLAG_EXT_CTRL, &chan->flags)) {
 			put_unaligned_le32(__pack_extended_control(&control),
-- 
2.56.1

