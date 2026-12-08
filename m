Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711530;
	b=q4mmpOkf6VY1C25bQHEghk2V0Dr/gx4jea0oTTxxHlY1tTEVUfc4wlxY1YSwN6Fd3DiE
	 BXTGS7pBKnxOvNQexZCfA7lKoG+m/aqiJWL4XQHlnWkDMslC5ZYXLPy1faCaUuBK5xMxQ
	 SxR2bjlckRqdduGQuGAHhYzC6km6LK5azJ0lGxeHJswuazhIh5LM6hGhzXCmgJuyj2YHd
	 lCcUpRORPwt0y6WeX4gaQAquzn+KjKy9EDIHrgVYm3WSowseQAEvELHPJUjwNjRehDc5C
	 lwRHDkg55aAfl44Tla/oJf4PVCWNT86VId2D8kv6hJQ7m2H4jAkm1rkczOQnkVmqJKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/eRy9W8yJkRAoxg+L4nz9IR854GO2maEnjHd0AESylI=;
	b=5mvVBQ50dgYY/fgY/Ea0eRWdpYBVVqLpdvSeypoDET9BgVCNaNBMM+kaUOjQfI2rlAN5
	 NtsJtZTlLBMKP7DWiT474WDgwqhdh5OBY7Gxrlbu2mjEc7nRuzFI+4bfc6Boeu9Aw3V7W
	 p9dkrmndjS7dP/691uYg60RBoDr8mC0Y78L3iX2wc5U4W7v2WCt9GRWUWKRoHw5dj2D+0
	 B+Uw6QU5YQglaIZcwJnt8b0lw1ZLol3LHS2+A63hAgF+1b9EV7eF9DZZXCEOfmX/F5Nhn
	 NEdvucE3/JLt/XBTI1qlGmHF1ne2gBXJW8ysDinhKGquLrtEeEVsnwKDe3VzKtZrqDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGXIc6R7;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61324606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61324606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGXIc6R7
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso2538816a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 22:32:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711529; x=1797316329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/eRy9W8yJkRAoxg+L4nz9IR854GO2maEnjHd0AESylI=;
        b=JGXIc6R70A06ZagX9DGcKOsQyWrwBEFvpYqo3v6+1zNckxLfqCQDrgHJk9yTiOi9ab
         ztD1EfPEtNEchgGJbvznACWy5yTRy1rEBlFkTQJwzEua552kmWwpEKwbgd7oD056kp+J
         SZGe6eIMi0Z9mlW0/5mv+mjXWRAbuoNNTQjyJ17sH5ASnvV1O24AFn8l2t08rXa1J+Y5
         4RtNhZcBbjNdqRh4btSu5m/tKrhRRZxHVR/DwyjBkfHTIEkCCUhZogj/PUiCNcJ4kqUU
         07VslC2xQGSlNqvOyjYbhr+9ok18S0lD9pEQREeiw5Ds3pp5EAQn/6aXgSimRNFoBEBM
         TcbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711529; x=1797316329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/eRy9W8yJkRAoxg+L4nz9IR854GO2maEnjHd0AESylI=;
        b=z6Zb5IQhCj2xm9j6KY8pYg8lxp7vUSuTKDF3SKqiDjVr+QJhu/1GBckjxtn42X4m5q
         Ot0+boiAFzGnetOwQcgDFBL1YkKsx5otugWJIrt+rM9qhuImscWbWB8Jhsv0kZcbighY
         CRteaRUsPy8krd4OJsHWVgiH6trJ9/3h60qH0RT6wl57AYqp6jkIv8uPrdtOf9bL6Xjv
         qCBDlPyb4L0jQ9DEV1rqkXhPIB38JXYT410zgOr6kv7nRRN7ZjOzmerjwDyqbn5Qv1NR
         F13cDrsBHKWcBgg4RWS+vM2hgiBPDPP9TL229qGDQ4bsctOClguXsEIk66tsYbXs9e+B
         uMmA==
X-Forwarded-Encrypted: i=1; AL+hErG0Qm6kOr926s5NyWAaWvhdgk4TdLzDWOapLXPwYsY87ew1Htqs+9xTGKjnRnhTUhvHwgxn+laRUiTEiqw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG87idz04i2vovI8KD2CWQRuEhsSqnnGV7EPA2JULCpA3gPI7Gg
	S/2qCed5PeQ/rITzcy+US3Kaln/CnEXVCkjmZ0ScBpzI1gogWKEzYRTF
X-Gm-Gg: AZFdTZeI8iAttWs90du+P/bsKKpyL535HQEwqgQ6cFZ9C5zs/Kj72HgnzgHqTpcUw6m
	pGOA7SaAn92AemLWxLigRWcesEzCOgRIQtP7KeKHXeiLmGocoy0wpQ+3a1TK32N9nMltaGDG0kk
	+f6wnCGF3VbiYM9GGKQOZXkPUUPm+e1vUxmjq8jgzAJhi+b4zXECYgCQfZXYwXNQbcLrpS6HVEm
	xyv1ckrQfdFy3q0mNDfSSq8sBDpzW3FErMDxZSzOF2j34Y2PF7O63JTNln2WLd+OZGhnID2KTWQ
	thj/af2yjG0owu0lZ8QtDmh/mxWxLNpx1domZfOUBOt3MLF9GK4J0jKBMV+uHlFyF+Wc5lPv64K
	Xp9xq5tNxs/hD7ztAT2hWDxdZvSWyl2WFlV8D2VlM8BXQVVvVtonfllCLGl1tK829Po9hZAJ60I
	IH6rjM1HwSZ+IMJLEVTk1UoG4W9/eSTrSz2mphHKK/cixmjukSVOuVUnU9UQjjOX64wgNFX4Gc/
	kbXejFY9I/SWlE31hexpGq1TKqjWN4/rP8wNi944Y7Y1asQtVjyUzDsMrUrZM3wF+s7pFZB9J0d
	qd2TY7/+FQMX5CIdDE60yPdLaaNOyGRWIdjXAs4GGIxlQd97lrzd/VkRI7eTW5cjA7fA
X-Received: by 2002:a17:90b:3807:b0:3b5:32db:11b with SMTP id 98e67ed59e1d1-3b5e0658b61mr12563802a91.22.1796711529529;
        Mon, 07 Dec 2026 22:32:09 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bcfca7dsm2585574a91.1.2026.12.07.22.32.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 22:32:09 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Mat Martineau <martineau@kernel.org>,
	Gustavo Padovan <gustavo@padovan.org>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhao Li <enderaoelyther@gmail.com>
Subject: [PATCH 1/3] Bluetooth: L2CAP: preserve queued frame FCS format
Date: Tue,  8 Dec 2026 14:31:39 +0800
Message-ID: <20261208063141.40033-2-enderaoelyther@gmail.com>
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

l2cap_segment_sdu() sizes the PDUs of an SDU from chan->fcs, and
l2cap_create_iframe_pdu() reads chan->fcs again for each frame: before
the allocation to reserve room for the FCS, and after it to record the
format in the skb control block. The allocation drops the channel lock.
A reconfiguration of the connected channel can change chan->fcs in that
window: l2cap_build_conf_req() and l2cap_parse_conf_rsp() can clear it
while the exchange is in progress, and set_default_fcs() recomputes it
when the exchange completes. The channel stays connected throughout, so
the state check after the allocation passes. Any frame, even the only
frame of an SDU, can then be sized for one format and recorded with the
other.

The ERTM and Streaming send paths and the ERTM resend path also consult
the live channel setting instead of the format recorded for the queued
frame. A change while data is queued can therefore append past the
reserved tailroom or rewrite payload bytes as an FCS.

The other parameters a reconfiguration can change do not alter a frame
this way: the outgoing MTU and the MPS are read once per SDU, and the
mode and the header format cannot change on a connected channel. Read
the FCS setting once per SDU as well: snapshot it before segmenting, use
it to size and construct every frame, store it in the skb control block,
and consult the stored setting for every send.

Fixes: 18a48e76640c ("Bluetooth: Refactor l2cap_ertm_send")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
---
Tested in QEMU with a test hook (ERTM FCS switch before resend); no new
W=1, sparse or smatch warnings.

5.10.y and 5.15.y still wrap the BR/EDR payload clamp in
l2cap_segment_sdu() in "if (!chan->hs_hcon)", which e7b02296fb40
("Bluetooth: Remove BT_HS", v6.9-rc1) removed, so the context of that
hunk differs there; 6.1.y and newer take the patch as is.

AI assistance was used.

 net/bluetooth/l2cap_core.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index 09ff323943e8..1a8926db5ef0 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -2145,7 +2145,7 @@ static void l2cap_streaming_send(struct l2cap_chan *chan,
 
 		__pack_control(chan, control, skb);
 
-		if (chan->fcs == L2CAP_FCS_CRC16) {
+		if (control->fcs) {
 			u16 fcs = crc16(0, (u8 *) skb->data, skb->len);
 			put_unaligned_le16(fcs, skb_put(skb, L2CAP_FCS_SIZE));
 		}
@@ -2191,7 +2191,7 @@ static int l2cap_ertm_send(struct l2cap_chan *chan)
 
 		__pack_control(chan, control, skb);
 
-		if (chan->fcs == L2CAP_FCS_CRC16) {
+		if (control->fcs) {
 			u16 fcs = crc16(0, (u8 *) skb->data, skb->len);
 			put_unaligned_le16(fcs, skb_put(skb, L2CAP_FCS_SIZE));
 		}
@@ -2289,7 +2289,7 @@ static void l2cap_ertm_resend(struct l2cap_chan *chan)
 		}
 
 		/* Update FCS */
-		if (chan->fcs == L2CAP_FCS_CRC16) {
+		if (control.fcs) {
 			u16 fcs = crc16(0, (u8 *) tx_skb->data,
 					tx_skb->len - L2CAP_FCS_SIZE);
 			put_unaligned_le16(fcs, skb_tail_pointer(tx_skb) -
@@ -2505,7 +2505,7 @@ static struct sk_buff *l2cap_create_basic_pdu(struct l2cap_chan *chan,
 
 static struct sk_buff *l2cap_create_iframe_pdu(struct l2cap_chan *chan,
 					       struct msghdr *msg, size_t len,
-					       u16 sdulen)
+					       u16 sdulen, bool fcs)
 {
 	struct l2cap_conn *conn = chan->conn;
 	struct sk_buff *skb;
@@ -2522,7 +2522,7 @@ static struct sk_buff *l2cap_create_iframe_pdu(struct l2cap_chan *chan,
 	if (sdulen)
 		hlen += L2CAP_SDULEN_SIZE;
 
-	if (chan->fcs == L2CAP_FCS_CRC16)
+	if (fcs)
 		hlen += L2CAP_FCS_SIZE;
 
 	count = min_t(unsigned int, (conn->mtu - hlen), len);
@@ -2552,7 +2552,7 @@ static struct sk_buff *l2cap_create_iframe_pdu(struct l2cap_chan *chan,
 		return ERR_PTR(err);
 	}
 
-	bt_cb(skb)->l2cap.fcs = chan->fcs;
+	bt_cb(skb)->l2cap.fcs = fcs;
 	bt_cb(skb)->l2cap.retries = 0;
 	return skb;
 }
@@ -2564,6 +2564,7 @@ static int l2cap_segment_sdu(struct l2cap_chan *chan,
 	struct sk_buff *skb;
 	u16 sdu_len;
 	size_t pdu_len;
+	bool fcs = chan->fcs == L2CAP_FCS_CRC16;
 	u8 sar;
 
 	BT_DBG("chan %p, msg %p, len %zu", chan, msg, len);
@@ -2580,7 +2581,7 @@ static int l2cap_segment_sdu(struct l2cap_chan *chan,
 	pdu_len = min_t(size_t, pdu_len, L2CAP_BREDR_MAX_PAYLOAD);
 
 	/* Adjust for largest possible L2CAP overhead. */
-	if (chan->fcs)
+	if (fcs)
 		pdu_len -= L2CAP_FCS_SIZE;
 
 	pdu_len -= __ertm_hdr_size(chan);
@@ -2601,7 +2602,7 @@ static int l2cap_segment_sdu(struct l2cap_chan *chan,
 	}
 
 	while (len > 0) {
-		skb = l2cap_create_iframe_pdu(chan, msg, pdu_len, sdu_len);
+		skb = l2cap_create_iframe_pdu(chan, msg, pdu_len, sdu_len, fcs);
 
 		if (IS_ERR(skb)) {
 			__skb_queue_purge(seg_queue);
-- 
2.56.1

