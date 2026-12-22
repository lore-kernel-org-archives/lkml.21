Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955710;
	b=YN4gZOx4r7bcO4YBG4JmnuH7NIEhGZ38+DCY2Ob8/huDP3pj/mInJjX6G+7Ng7pwqtRJ
	 RJ7BMiU8/O/7najks4frTHo8zuf6Mn5IOk4+tM7F368dwDOIFTGPCoG/1F5pJhlZs9Txe
	 OfAYPLNnrn/dQBdrcIByjMbwjqFAIxd7gmXk08HSOLgox9EO6QyfcwY9VYJmJORnKMNLt
	 U+PnausqdG65ZhdCYM/UgHqD0lZM7+mKsHS1M4wFfIyqZW+DeqE6t47YXc+3TCNU9NX3q
	 EDE5bqI5ZxXbKQoWCEhI3HY6IhceItKvmRKVBLes5CPvCNyTE4eBmC2kMujBm2bxRAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tBENCp42/b4sgp2+uTvGrvQZw8vObrDwhfp60X/HzBo=;
	b=zN1dugWF1EQ5yvosR0GpS+ROnUb5PIjyI1NkHYn0UTRpv+NGPGuTmPj9tgKNGtge2tqX
	 EsDb4wr6ce2cqOygiB/yK42va8LJxzoIw4P7u2lN5zFb/V4TkXv0NSymHVsz750ZTlerV
	 p8fY8ieB4Qa8ubdon8arpO20VxUNxLKehLtFyd7COWMlQFj0PAEIOgxLyutFTEVBbuEu9
	 c0yvP8rWDtLXbU52zXldGBe+rnQdG2zvpg5MYFCSKdYoA1mUgiKD6X6IXBCe4Og3J9lgw
	 dJzlfzHtN7ZiC4dOKVxpxJ7jDfzFIikBBPU3yWvBNpcgKzySVtciyFIVhn33r130E8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0WHORmbO;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C909560A3802
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C909560A3802
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0WHORmbO
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6d3aed79e43so667190a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955708; x=1798560508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tBENCp42/b4sgp2+uTvGrvQZw8vObrDwhfp60X/HzBo=;
        b=0WHORmbONnvIE9s0BWUfVqeFG72ikVerzl8X4BRpFSqJJqSZFnxt9tqohnNmTUQ49x
         M5ev1dnyWL/qknDT6k5nIhY6z4AnujZhFZNYD9KO1aVRHx8K98/Vo0k0Y9WXg2REvgfE
         t5igVidYN4TfH1Mp0IebaR8JQ+gSA39NQC9rtatnvKLUbOfFw9havawUQJnn+IBu5c9Q
         GslQNHPBstYWCEiA5RyWKz0lyJnk2wrymjbP1s2jjE5xqVYRuQ5ff/XZiWBQsKEWBY6C
         2B9KITJykI3fc7ekEpaibf+suRxg4kiB9dLS/alM5sLf/v4m+rrmCC3tnt29xOwN+bTN
         Y+6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955708; x=1798560508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tBENCp42/b4sgp2+uTvGrvQZw8vObrDwhfp60X/HzBo=;
        b=KvIaO85etgXu9h6R+029ApEiZ9spIdB8Jxs3r3Hu6IimElNW64C4zKcQx2522ryvbN
         nsbx4wP1GSquCIKvH+fg9SPXRxF+pLOIgj0DaAIog8iQUGe3+vwQCBv4BK1NwBjAfVP5
         Az0q0JvOvcN4qyAsxeYG5aCYz235L8CN6RbGzWSODb8h0VL1mgCdvxnFCj8YuZl4KXBg
         rdHmIQcJ5ugPP6DVIgLyvGU5UIpv47v3Fs4Qo5VT6QYsmIE15jUobfV88V4KfxZEM3Cn
         gBHxxWZ7Ou8mnX1zfqul2T22uXOdzfO84hwIh6LYYrfVd6X6xvL8+tUKF1vBPL1fAXce
         3xeg==
X-Forwarded-Encrypted: i=1; AL+hErGUtq2l6kl7elaI2KkUU5TLBfIAXvbiYx2TaC++dWlhaoaYUNscBT/2Mq1MvdGHFMuWZucFwKMmK5I1UlU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4WXMJwjug3imdk2Fl47QH9RS8fR/lewZ6fHMRElRNehMoszfP
	H1SgRn4hCylNbcaa1xEuWy+t8BHxOHKe2KeIruHuehUXcI7FweT26KP15Gp/aUVDwyM=
X-Gm-Gg: AZFdTZeD96iyu2SGjRSXsfNr21yDTi5T5KXMcY4Rqu1VKB4RH1rc34eUtbLymUnFpIm
	uBhmgSIxYby9zy+54cyw61xUPYoqsgov7KZa5NbvDAJgmmumeFNsYX9pulgdB52vIis8V8/Nkd3
	9ejawC56hP+rg9PpfLBy/0y7I+tXS88lZmg7+MHAqQKyfGTDDPhmVs5pVutSA9wejNAec8+mVca
	CmJCitXIc/jz46rnMlEDMynmmBZqH7+9VcPKWD76ZTIkhB9yXItSj6FnixzGIjT6Zz+nBMuEtm2
	sD0BjOho0VYdeWGcECTbDc+psC1d1XcE5TkmmhTrqA9I51iIabZ6kFaAd2czNaaknuf9jit0Igb
	/d2mnkhffNsGM0B7S3zFYD7K8+/X0I+TkWRsj9FnPk+2Owa/ZWeCsgq7hxMf0fXy7gmn3PRCckc
	RnJaweuuQ0gk9u9xsPVHcXzJJQoVzZd4j7zk/WL/7gANcFuZq74cbZVcyYKZavOfbKnLKbdsrAU
	m/+HL4XBadBbMb6j5ndG79UPk3DMDLhwho7sNXlFDAg4apodQ7/AlC1YUI1xnThfsk0JSqjIPZi
	6EYcMjEqMDU4JrhlkiSOIBKsjxosoSdMJQdgCbbAatAmZD2QpfwcLPBSjENcugfSy5mzUdMj/SX
	h
X-Received: by 2002:a05:6402:5d5:b0:6d0:6dbe:d960 with SMTP id 4fb4d7f45d1cf-6d2ff7d46bbmr1381429a12.17.1797955708130;
        Tue, 22 Dec 2026 08:08:28 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:27 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 09/13] wifi: brcmfmac: flowring: use one flowring per TID with PCIe-IPC firmware
Date: Tue, 22 Dec 2026 17:08:12 +0100
Message-ID: <20261222160816.946121-10-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222160816.946121-1-kudzo51@gmail.com>
References: <20261222160816.946121-1-kudzo51@gmail.com>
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

The driver has a flowring for each access category of a station, and tells
the firmware the number of the access category as the TID of the flowring.
PCIe-IPC firmware has a capability bit that asks for a flowring for each
TID. The driver acknowledges it, so use the real TID there. A station can
have eight flowrings then, instead of four.

In a short test, I did not see anything fail without this.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c | 4 ++--
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.h | 1 +
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c   | 2 +-
 3 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
index 35cbcea0abc9..fdffbf930618 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
@@ -67,7 +67,7 @@ u32 brcmf_flowring_lookup(struct brcmf_flowring *flow, u8 da[ETH_ALEN],
 	u8 fifo;
 	u8 *mac;
 
-	fifo = brcmf_flowring_prio2fifo[prio];
+	fifo = flow->per_tid ? prio : brcmf_flowring_prio2fifo[prio];
 	sta = (flow->addr_mode[ifidx] == ADDR_INDIRECT);
 	mac = da;
 	if ((!sta) && (is_multicast_ether_addr(da))) {
@@ -112,7 +112,7 @@ u32 brcmf_flowring_create(struct brcmf_flowring *flow, u8 da[ETH_ALEN],
 	bool sta;
 	u8 *mac;
 
-	fifo = brcmf_flowring_prio2fifo[prio];
+	fifo = flow->per_tid ? prio : brcmf_flowring_prio2fifo[prio];
 	sta = (flow->addr_mode[ifidx] == ADDR_INDIRECT);
 	mac = da;
 	if ((!sta) && (is_multicast_ether_addr(da))) {
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.h
index f3d511f9a3c9..08d3b401ce41 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.h
@@ -41,6 +41,7 @@ struct brcmf_flowring {
 	spinlock_t block_lock;
 	enum proto_addr_mode addr_mode[BRCMF_MAX_IFS];
 	u16 nrofrings;
+	bool per_tid;
 	bool tdls_active;
 	struct brcmf_flowring_tdls_entry *tdls_entry;
 	struct brcmf_flowring_ring *rings[] __counted_by(nrofrings);
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
index 9cb8a8b71879..0e1cdb039775 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
@@ -1926,7 +1926,7 @@ int brcmf_proto_msgbuf_attach(struct brcmf_pub *drvr)
 					     if_msgbuf->max_flowrings);
 	if (!msgbuf->flow)
 		goto fail;
-
+	msgbuf->flow->per_tid = msgbuf->ipc;
 
 	brcmf_dbg(MSGBUF, "Feeding buffers, rx data %d, rx event %d, rx ioctl resp %d\n",
 		  msgbuf->max_rxbufpost, msgbuf->max_eventbuf,
-- 
2.56.1

