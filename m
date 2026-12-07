Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628488;
	b=ft9qmNhHgmbcQmsLRUFyfnUtXMOexTrvJNiPUkK+MgtZCn8/UjUOm0UkDpTvfwPjxsZ+
	 DWjsWsVlgiojn3rFiE7urjtPMrEnF0o4ZbdNukUgJpVxE48XE+1eRS+GFcILzgCtqdvTP
	 IwQnssKhPmME4CGkw2jpJyFxWUCGcdTIJwmRVNsC4OZqwXLQ1BAre+T70N9d+OJoowqHl
	 tWSXhMbJ1XkX05/Y0/UUOxv80EXjri5e7GHABzNodemQOn18D8ury1HTjhgrqo70kudBn
	 YE8nSGUwdvI1WZpobKGScS/Uau2BpG79jjgsJii5QRfxZ5yLXvmf170i81G7N2QzpZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VgdFYWvexpQVr+32wKLQEIIWSeBW2AqO5fIqBX3twco=;
	b=1Q8wvlcUCP3mNV+xuazT8Vf3nW9d0v6JfF2zp/2Oebqj/89oUhyx6N5BpzT1ItAJuc9V
	 bIzyEM4MDD3IiJZ7TOR5n7p5eX4s2m09J5rCuVnCCD7omPWYlhd2WLkKkGgndBN8nQ8bt
	 8O3YKSpdgOGCY/JZuq6SIXlOK5Vr2zaRGBppYEYcOW9kb/c/LZKDBPNrdHZ5b/hJXm8tX
	 XFdJeSHUp7meYkzdae22nlvnJh8S+MFz5FShW4iveTp7bHzl8BRBMODwwjPUsfuW+b76o
	 VfULbZ31TKoO+XIkyTIHrNpDzP5LX52vBV3aGaVH/59Q/rUfBOWEco2zqFL5QTc3sDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nuDwCvHa;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D16606A695
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D16606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nuDwCvHa
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5552e47aa3so94360666b.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 23:28:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796628487; x=1797233287; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VgdFYWvexpQVr+32wKLQEIIWSeBW2AqO5fIqBX3twco=;
        b=nuDwCvHaFsUQZBIf7+3qrDWcZlGiw/zw1wFLEeg2uUbzgjZBjZK9xYvnBxDC6piPCz
         2aTFZv+TtMRKLl4lCse/9BKlV2GhGQ6CFEb7Zq/aOWrwNq95WqoHhrgiIgNBYU7TCsnY
         Kl2fLZBpLtYt6VM5pop8GWUABcpFSo91MKGpOGS3kp9feh4darRvwQofOSdiRo+8hfgK
         vHgwRdfOuo0fcOhYEnDrwVUP/WQixMmd3+jdAIIaNr1ikKGlgf/i85GKoI2aAdXmBnI1
         99GqLMYWMA084StqUrwa4ezunZqhNVEH3Jp9SCSFFtLazkJ9hyqzceVR1U91P/+Ez0nN
         WypA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628487; x=1797233287;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VgdFYWvexpQVr+32wKLQEIIWSeBW2AqO5fIqBX3twco=;
        b=TnzkjxWaSN2qSlizoLSjfSJ2MH6MbYU6NI58dcA3DRummkjT0jK3HG0qBjtcDARCml
         MvdHjBsxNyJCrutiI4RJzvDJsUMFEg8ESjhIgg1CcMg8x98r5qvAvLsmk29L5JmyX5ly
         0/+IAC1cTXOm1TGSqJrkmcCQfWTKoA1aNP3zPz/krsNVEv163zy6UuYQA5Ca/uc5zLMQ
         ZEc08gVpUT31opmlM5WVvXR8ZhJn7f1bjfuCyq4w15SxWGwn3hhuG4o4tzk75gDn775t
         /U7equ+oz9aBjtxddKaf3okkRmWZCaYzVPTe/3NQaUpaBafkbIKQRahq7wWPvsmvaSRP
         2VLg==
X-Forwarded-Encrypted: i=1; AL+hErF9dt2pK6htIuLm0EFEV86GDNVdqHs/SSuZxs+1ap8IR4NzCT7zzl5FjAALbBCSIztLiJqAuv7Wzjzq/34=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Te4oZfv+jzI+CALXA+G4cll6rX4u2cVO6ywDDUxmTZ+SFnowS
	Q5+jOCus7sPwJmrmkoptEUP3gUs1tX/ZWcbRkldW9t/n47no/8kUoqwQyXCV2bJM6ddj5LqLL9/
	ddpxUGr/f
X-Gm-Gg: AZFdTZdz+fokTbGuBsw8ThHBF7Lack4xhKacIaHy6l46HfU05XFBJYGvlM+BpX7h67a
	43JuUh/28DgIwCTkPmlKb5A3meMDUXtkTpXO4wwwZv9pt6zLebV8mwaCumjXEx/UUfRoHwECPEQ
	IawruszrK+BZhnPR4k5nnKEG1yAmscDC3JOGL6rFM/HMCVxDtwHb5Fs71nBBaunDH3wzlx4tzxi
	OJ7LSnF8IdfOO7RoxCaR421bDDpUgyBXviB90I82+wAcuV5R9Lfht+3mdX9jh1DlFabFNe5wCLL
	1XGt7dsAuxSdpUSxNsRiuAf/yXaW2cW48tSi8ySndzbm88wcHWxKiU618izhGcAVa8vgrIo8+Dk
	v84yMSgPymMFWd5PRKzo1GBjS26/ba9LjLf/t1vLgAf6fdOBk4i7Gnf6zQk8zzLv4xjCkvmvZmD
	dSQS96PtB0VKLcnnflrqmuNYkFU3jgYl4Oxw9w6laCRJ6ImJSn2G984dZggtsadEP/iKvjMgatp
	qW/yqY08iNNN/0W3qGaTgIj5lD71gAYcHyliNJkN4aiJVFcgKUZ6ZT9w+2iFI/sU8MYhWU+tpci
	sQiI1kiT+tOQ6iGGl8PsfE9tbiF0M26T23LFqej6DVYelg/WslbSvaA4KfWnVKg9TkVPC+JUGid
	JI+Vxnehp9+52Y3TnTauQOe3G8bK0rqTqjmdygbjuGak3jl9WQdPkhlBCjlNRTkw9rNWYnB0tfD
	x5/IQ/gUVNgWfiR30LsAqaNfaiCBdf34sGODG+UKC5H3X+V8os/Jgd43uSw7lBEvgulgRfGwt1Y
	9xEcXxirYqqyAJ+nSJd6EI8R7GmgQz8Njzc2/cWAcKuaMB/8xcOdxPOPbsPnh7GsKsGbVui6WTF
	yjPxrk4E923nFz92s/ydtYN6hrcQi0Ck1E/Vfqzt1lw=
X-Received: by 2002:a17:907:3e1a:b0:c52:1ac1:9cbb with SMTP id a640c23a62f3a-c526185ac21mr547389766b.0.1796628486671;
        Sun, 06 Dec 2026 23:28:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff0c6.dip0.t-ipconnect.de. [84.175.240.198])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm400830366b.6.2026.12.06.23.28.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:28:06 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Praneesh P <praneesh.p@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Mark Ruvald Pedersen <wabsie@gmail.com>,
	Rosen Penev <rosenp@gmail.com>
Subject: [PATCH ath-next v2 07/10] wifi: ath11k: look the peer of a received MSDU up once
Date: Mon,  7 Dec 2026 08:27:48 +0100
Message-ID: <20261207072751.1536114-8-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207072751.1536114-1-julius@bairaktaris.de>
References: <20261207072751.1536114-1-julius@bairaktaris.de>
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

ath11k_dp_rx_h_mpdu() looks up the peer of each MSDU by its peer id in the
rhashtable, under base_lock, for the cipher, and
ath11k_dp_rx_deliver_msdu() looks it up again for the station it hands to
mac80211, under a second hold of the lock. In a profile of bridged uplink
at 900 Mbit/s (IPQ8074, one run) the lookup and its hash take 1.7 % of
all samples (ath11k_peer_find_by_id() 1.12 %, rhashtable_jhash2()
0.62 %).

Keep the station ath11k_dp_rx_h_mpdu() found in the frame's control
block, and have ath11k_dp_rx_deliver_msdu() take it from there. mac80211
then gets the station of the peer whose cipher the frame was handled
with, where two lookups could find different peers if the peer table
changed between them. The station is used after the lock and in the same
NAPI poll, as ath11k_dp_rx_deliver_msdu() used the station of its own
lookup after the lock. A frame that does not pass ath11k_dp_rx_h_mpdu(),
from the monitor and error paths, still looks its peer up; the mark is
cleared where those frames are reaped and when it is read. For a
frame that takes the station from its control block, the debug message
prints the station's address.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: rebased on the RX fixes v4 12/14: a frame whose peer is still looked
up here prints the peer address copied under base_lock.

 drivers/net/wireless/ath/ath11k/core.h  |  3 ++
 drivers/net/wireless/ath/ath11k/dp_rx.c | 41 +++++++++++++++++++------
 2 files changed, 35 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..4eb40e674c14d 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -131,6 +131,8 @@ struct ath11k_skb_rxcb {
 	bool is_continuation;
 	bool is_mcbc;
 	bool is_eapol;
+	/* sta holds the station of the peer ath11k_dp_rx_h_mpdu() found */
+	bool sta_valid;
 	struct hal_rx_desc *rx_desc;
 	u8 err_rel_src;
 	u8 err_code;
@@ -140,6 +142,7 @@ struct ath11k_skb_rxcb {
 	u8 tid;
 	u16 peer_id;
 	u16 seq_no;
+	struct ieee80211_sta *sta;
 };
 
 enum ath11k_hw_rev {
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 06d6bfe15f784..f112a6613081c 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2583,6 +2583,14 @@ static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 
 	spin_lock_bh(&ar->ab->base_lock);
 	peer = ath11k_dp_rx_h_find_peer(ar->ab, msdu);
+	/*
+	 * For ath11k_dp_rx_deliver_msdu(): the station of the peer whose
+	 * cipher the frame is handled with, from the same hold of the lock.
+	 */
+	BUILD_BUG_ON(sizeof(struct ath11k_skb_rxcb) >
+		     sizeof_field(struct sk_buff, cb));
+	rxcb->sta = peer ? peer->sta : NULL;
+	rxcb->sta_valid = true;
 	if (peer) {
 		if (rxcb->is_mcbc)
 			enctype = peer->sec_type_grp;
@@ -2796,17 +2804,29 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 	if (!(status->flag & RX_FLAG_ONLY_MONITOR))
 		decap = ath11k_dp_rx_h_msdu_start_decap_type(ar->ab, rxcb->rx_desc);
 
-	spin_lock_bh(&ar->ab->base_lock);
-	peer = ath11k_dp_rx_h_find_peer(ar->ab, msdu);
-	if (peer) {
-		pubsta = peer->sta;
-		/* the peer may be freed once base_lock is dropped */
-		if (IS_ENABLED(CONFIG_ATH11K_DEBUG)) {
-			memcpy(peer_addr, peer->addr, ETH_ALEN);
-			addr = peer_addr;
+	/*
+	 * The station ath11k_dp_rx_h_mpdu() found for the frame, if it ran,
+	 * so that mac80211 gets the station whose cipher the frame was
+	 * handled with.
+	 */
+	if (rxcb->sta_valid) {
+		rxcb->sta_valid = false;
+		pubsta = rxcb->sta;
+		if (pubsta)
+			addr = pubsta->addr;
+	} else {
+		spin_lock_bh(&ar->ab->base_lock);
+		peer = ath11k_dp_rx_h_find_peer(ar->ab, msdu);
+		if (peer) {
+			pubsta = peer->sta;
+			/* the peer may be freed once base_lock is dropped */
+			if (IS_ENABLED(CONFIG_ATH11K_DEBUG)) {
+				memcpy(peer_addr, peer->addr, ETH_ALEN);
+				addr = peer_addr;
+			}
 		}
+		spin_unlock_bh(&ar->ab->base_lock);
 	}
-	spin_unlock_bh(&ar->ab->base_lock);
 
 	ath11k_dbg(ar->ab, ATH11K_DBG_DATA,
 		   "rx skb %p len %u peer %pM %d %s sn %u %s%s%s%s%s%s%s %srate_idx %u vht_nss %u freq %u band %u flag 0x%x fcs-err %i mic-err %i amsdu-more %i\n",
@@ -3168,6 +3188,7 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 			continue;
 		}
 
+		rxcb->sta_valid = false;
 		rxcb->is_first_msdu = !!(desc->rx_msdu_info.info0 &
 					 RX_MSDU_DESC_INFO0_FIRST_MSDU_IN_MPDU);
 		rxcb->is_last_msdu = !!(desc->rx_msdu_info.info0 &
@@ -4664,6 +4685,7 @@ int ath11k_dp_rx_process_wbm_err(struct ath11k_base *ab,
 			continue;
 		}
 
+		rxcb->sta_valid = false;
 		rxcb->err_rel_src = err_info.err_rel_src;
 		rxcb->err_code = err_info.err_code;
 		rxcb->rx_desc = (struct hal_rx_desc *)msdu->data;
@@ -5574,6 +5596,7 @@ static int ath11k_dp_rx_mon_deliver(struct ath11k *ar, u32 mac_id,
 		rxs->flag |= RX_FLAG_ONLY_MONITOR;
 		ath11k_update_radiotap(ar, ppduinfo, mon_skb, rxs);
 
+		ATH11K_SKB_RXCB(mon_skb)->sta_valid = false;
 		ath11k_dp_rx_deliver_msdu(ar, napi, mon_skb, rxs);
 		mon_skb = skb_next;
 	} while (mon_skb);
-- 
2.53.0

