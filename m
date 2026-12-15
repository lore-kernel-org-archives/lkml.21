Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345858;
	b=UMRz8S+B2XuNtOQkcdxg/jqB4YqMrDi1qaP9C8WfjMTgG5iyArsb//1JV3F8GlQEOo7c
	 GgM5BG6mqQxF6R8VxbDzB5D3owa0gWDkSPWqDR05oFU61W8E3ZoT+1k9nCcQoKdRAzcYK
	 zZ6s/AF2kCXxnruDKTSkjHT59nmh3jGUx0FxIm51ItzdqpBvW0PwFW+cr/W70dEgjU2wU
	 bMZhSgY2U/7ejteQsBELhSyzEPFxgg2x0ZCwYWY8N5TJHPIl0+dX7NXmlDSrHPv8QPc0K
	 0P1zrFy7znon9KtfAvbOsmUWZFHXsUojfdA+0YPykvccNxrY8vIllTkz0kJqSW/XN1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PizJcYltJKCtxUYrn8oifBiGCcFQeqqdDwmUclQ7OFM=;
	b=0zwzIWfXwvmyK8t1UGaxfloVrQ/ecUpfv5usHFouYgOppiS9ZbVNmMM3WsBRpz5/kRbX
	 u7pWdNckfqlCTq726zZymZ4CK5z151+YeBlszaOtF73esbvUdhuVaoN20eQp240RC5Z2B
	 4wd7TNCe9aGE2Ebk3xHbJzjWQmAG8O5QqOaVs8waqnY1el0EJT3Cd+07+Lx6MM4yu4PJh
	 EwmFEEiRgAWaBU3NgFjeRr3htNXDzLyODGgHYFsVPf+iHqVP5pZLGdHrxc/EaCC7sZNti
	 rZn/k/G8NdT2bweGd+2HqPrx4syn4tsuppFR+g8h3XamvUtfvM9qqX/euqtIcFzGe/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PzVVTEjh;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 635CC606A326
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 635CC606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PzVVTEjh
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c36a47e20fso1550199a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797345857; x=1797950657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PizJcYltJKCtxUYrn8oifBiGCcFQeqqdDwmUclQ7OFM=;
        b=PzVVTEjhOn3xuEWUsd7VqY0m1VoXeQrnqtG13LKWEurB2bq48ycNpDfPSbBXV3frPS
         9bJ98jqlL4TUnaX0fpt61G4W5NiJnMtn53fcggS+Ad8FENh/5nhzm/WPgoHuXMQuBkjB
         PHAUzq6NvsxkMtYN3NS0iWeZfkkbJCRDOb9rn6NKogWJz3F8WuITuNh+GTk/UgkQtQ4K
         +tKgEERdX+XJaag/cOoZ9eqd0kXSf6OQD3xPBk8hyHSLK0OCrxAlPuE7oKsfNhHCwn5P
         RTrtayeZrIsRknD6oRzoq2FPpodirJRtA0BpGaJwFjLn2S2pBLKDrPNsdEAm2lvPKdr/
         GeQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345857; x=1797950657;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PizJcYltJKCtxUYrn8oifBiGCcFQeqqdDwmUclQ7OFM=;
        b=ytkkyNtyeeJdMQ9GpdqEx9QJ/Mra771SLWeD0zXrTUly3eRNBi2sAk1JVz8HXW9mWz
         JsmK978liMyZSU9pWPh089qA3hFzb2ubHGes+mgyPLD5GBheQ+y7HTe2AnFnFU0SuijG
         icXTL9FzR5vYcCJNe49c7mTGFCtJaNa/GShHlyv2pZ7z1msUlwLOPHw9qUlHs4BGa+me
         FUUSOSli36WgHexfS/lXExTOPV4m7g/STQz3ePu7SzlXnKW61o/Bwlt/+5IVz9va60rF
         nbjYQulviMBOfd+L+fFaW3cr71aDhcW+pLUPkYwJRr6GncX6yAThzVmUCckyMVaO23b3
         +E+w==
X-Forwarded-Encrypted: i=1; AL+hErEFtMkYLlKRHK9xk2D7h91MYafXB9VT/0x6hg1JoLLMOfAAmnx2lWsd66eyk49df9tudaOemfQ5QcylBdc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbQNNabD/vHNnaxkaMJrjlkmA90JZ35kcz5c4sJ/8gLqkpGdnf
	40tIFFIilRAvHw6sLhLNkES24C4PHoZvgGf61hHSghEjeejCii0ZVcKMJkMt2bLG
X-Gm-Gg: AZFdTZfUDfJ2Kw56aJbb6uQDWQ0D7I6/2SFS/PFd79EyqgkpzHgiYupUf5mOiK0Ai00
	f+uAF658hr7F5Kuv7X4BX+g0u8C6uefL6bAjoAfDsxtl9n71JTwVE22/sCEOgVI8Aegwdb1m5BP
	oY1Hcb0fTCdFk2ejbE8dRz1ESD+feIlhSRtPjy8S8Kt7Rv1m8eQg6yUPkYu4NEZtxDX0FVmVR4+
	BRJuXvSTsqcpGDRyQBHf0CwqR7zRWx7f5gRxPPWbkcqVKgXyU0cRAXUPW+9gJaRD4pAaE+Npd8h
	sKTW+TqDcVfI2hC9//82Hi2PuhDgfjWmcNJvZgxnPQ5Cn25advRX8UXnyEVVFjgI5y7S8Au4MvK
	V0iVkI7Qt0kfp9CfFZ3LIjq/cL2f6YmJpofqcX/UJS6ikgGSaQz46ejSGG8oiGPC6RfwzOwLeXL
	DW8TLJMcyptzplwzT/4GtaZYerQAmJN1J8oeNlL2dci41xWmXh6IusSqkaL+81ZDVdNsB+YSaou
	arocKfPPmZd0qCBqlQp8VdYurGIElF0tr7NDXivthDh6PEEx5nFX98vCW1AHbah89WwXsiTJ+37
	UUoHC/EQNcFPaHeOruT5odClGqOGeIiEsA+ixPkmMo3bnMSpvfLOW64Zr+bXEHi5njEXLS2tuM0
	S
X-Received: by 2002:a05:6402:d09:b0:6ba:be00:b9b2 with SMTP id 4fb4d7f45d1cf-6c7c6793187mr1993008a12.10.1797345856570;
        Tue, 15 Dec 2026 06:44:16 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8060f8c32sm782772a12.28.2026.12.15.06.44.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:44:16 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v3 1/2] wifi: brcmfmac: let only one caller delete a flowring
Date: Tue, 15 Dec 2026 15:44:11 +0100
Message-ID: <20261215144412.31778-2-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215144412.31778-1-kudzo51@gmail.com>
References: <20261215144412.31778-1-kudzo51@gmail.com>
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

brcmf_flowring_delete_peer() and brcmf_flowring_configure_addr_mode()
check that a ring is open, and brcmf_msgbuf_delete_flowring() then
marks it RING_CLOSING and submits a delete for it. The first runs from
the firmware event worker, which does not hold the wiphy lock, and the
second from cfg80211 operations, so the two can run at the same time.
Both can find the ring open before either marks it, and both submit a
delete. If both deletes complete successfully,
brcmf_msgbuf_remove_flowring() runs twice for the flowid: it frees the
DMA buffer of the ring again or, if the flowid has gone to a new ring
in between, frees the buffer of that ring and deletes it; if the second
fails, brcmf_flowring_delete() still takes away the ring that has the
flowid by then. The callers also read hash[] and rings[] while a delete
response, handled in the IRQ thread, can free the ring they look at.

Add a lock for hash[] and rings[]. A ring is added and taken away under
it, and the callers that delete rings find an open ring and claim it
under it in one step, with a new flag. Only the caller that claims a
ring submits its delete, and the ring stays valid until then: a delete
response, or brcmf_msgbuf_delete_flowring() when it cannot submit the
delete, frees a ring only after it was claimed, and a creation that
fails or is refused frees a ring that was never open.
brcmf_flowring_detach() still deletes every ring at teardown without a
claim; the bus is down by then, so it submits no delete, and the event
worker and the interfaces that use flowrings are gone. A ring is still
marked RING_CLOSING only in brcmf_msgbuf_delete_flowring(), under the
lock of the commonring, which txflow holds while it reads the status
and posts from the ring.

Other readers of rings[], the TX path and txflow among them, still go
without the lock; this patch is only about deleting rings.

Fixes: 9a1bb60250d2 ("brcmfmac: Adding msgbuf protocol.")
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 .../broadcom/brcm80211/brcmfmac/flowring.c    | 75 +++++++++++++++----
 .../broadcom/brcm80211/brcmfmac/flowring.h    |  5 ++
 2 files changed, 64 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
index 35cbcea0abc9..f03d0c68d67e 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
@@ -100,8 +100,8 @@ u32 brcmf_flowring_lookup(struct brcmf_flowring *flow, u8 da[ETH_ALEN],
 }
 
 
-u32 brcmf_flowring_create(struct brcmf_flowring *flow, u8 da[ETH_ALEN],
-			  u8 prio, u8 ifidx)
+static u32 __brcmf_flowring_create(struct brcmf_flowring *flow, u8 da[ETH_ALEN],
+				   u8 prio, u8 ifidx)
 {
 	struct brcmf_flowring_ring *ring;
 	struct brcmf_flowring_hash *hash;
@@ -165,6 +165,21 @@ u32 brcmf_flowring_create(struct brcmf_flowring *flow, u8 da[ETH_ALEN],
 }
 
 
+u32 brcmf_flowring_create(struct brcmf_flowring *flow, u8 da[ETH_ALEN],
+			  u8 prio, u8 ifidx)
+{
+	unsigned long flags;
+	u32 flowid;
+
+	/* the new ring goes into hash[] and rings[] as a whole */
+	spin_lock_irqsave(&flow->table_lock, flags);
+	flowid = __brcmf_flowring_create(flow, da, prio, ifidx);
+	spin_unlock_irqrestore(&flow->table_lock, flags);
+
+	return flowid;
+}
+
+
 u8 brcmf_flowring_tid(struct brcmf_flowring *flow, u16 flowid)
 {
 	struct brcmf_flowring_ring *ring;
@@ -229,13 +244,17 @@ void brcmf_flowring_delete(struct brcmf_flowring *flow, u16 flowid)
 	struct brcmf_bus *bus_if = dev_get_drvdata(flow->dev);
 	struct brcmf_flowring_ring *ring;
 	struct brcmf_if *ifp;
+	unsigned long flags;
 	u16 hash_idx;
 	u8 ifidx;
 	struct sk_buff *skb;
 
+	spin_lock_irqsave(&flow->table_lock, flags);
 	ring = flow->rings[flowid];
-	if (!ring)
+	if (!ring) {
+		spin_unlock_irqrestore(&flow->table_lock, flags);
 		return;
+	}
 
 	ifidx = brcmf_flowring_ifidx_get(flow, flowid);
 	ifp = brcmf_get_ifp(bus_if->drvr, ifidx);
@@ -245,6 +264,7 @@ void brcmf_flowring_delete(struct brcmf_flowring *flow, u16 flowid)
 	flow->hash[hash_idx].ifidx = BRCMF_FLOWRING_INVALID_IFIDX;
 	eth_zero_addr(flow->hash[hash_idx].mac);
 	flow->rings[flowid] = NULL;
+	spin_unlock_irqrestore(&flow->table_lock, flags);
 
 	skb = skb_dequeue(&ring->skblist);
 	while (skb) {
@@ -365,6 +385,7 @@ struct brcmf_flowring *brcmf_flowring_attach(struct device *dev, u16 nrofrings)
 		flow->nrofrings = nrofrings;
 		flow->dev = dev;
 		spin_lock_init(&flow->block_lock);
+		spin_lock_init(&flow->table_lock);
 		for (i = 0; i < ARRAY_SIZE(flow->addr_mode); i++)
 			flow->addr_mode[i] = ADDR_INDIRECT;
 		for (i = 0; i < ARRAY_SIZE(flow->hash); i++)
@@ -398,6 +419,36 @@ void brcmf_flowring_detach(struct brcmf_flowring *flow)
 }
 
 
+/* If hash entry i is an open ring of ifidx, and of peer unless that is NULL,
+ * that no caller deletes yet, claim it and return true with its flowid. This
+ * is done under table_lock, so only one caller claims a ring and goes on to
+ * delete it, and the ring is not freed while it is looked at. Its status is
+ * left to brcmf_msgbuf_delete_flowring(), which changes it under the lock of
+ * the commonring that txflow holds.
+ */
+static bool brcmf_flowring_claim_entry(struct brcmf_flowring *flow, u32 i,
+				       int ifidx, const u8 *peer, u16 *flowid)
+{
+	struct brcmf_flowring_ring *ring;
+	unsigned long flags;
+	bool claimed = false;
+
+	spin_lock_irqsave(&flow->table_lock, flags);
+	if (flow->hash[i].ifidx == ifidx &&
+	    (!peer || memcmp(flow->hash[i].mac, peer, ETH_ALEN) == 0)) {
+		*flowid = flow->hash[i].flowid;
+		ring = flow->rings[*flowid];
+		if (ring->status == RING_OPEN && !ring->deleting) {
+			ring->deleting = true;
+			claimed = true;
+		}
+	}
+	spin_unlock_irqrestore(&flow->table_lock, flags);
+
+	return claimed;
+}
+
+
 void brcmf_flowring_configure_addr_mode(struct brcmf_flowring *flow, int ifidx,
 					enum proto_addr_mode addr_mode)
 {
@@ -408,12 +459,9 @@ void brcmf_flowring_configure_addr_mode(struct brcmf_flowring *flow, int ifidx,
 
 	if (flow->addr_mode[ifidx] != addr_mode) {
 		for (i = 0; i < ARRAY_SIZE(flow->hash); i++) {
-			if (flow->hash[i].ifidx == ifidx) {
-				flowid = flow->hash[i].flowid;
-				if (flow->rings[flowid]->status != RING_OPEN)
-					continue;
+			if (brcmf_flowring_claim_entry(flow, i, ifidx, NULL,
+						       &flowid))
 				brcmf_msgbuf_delete_flowring(drvr, flowid);
-			}
 		}
 		flow->addr_mode[ifidx] = addr_mode;
 	}
@@ -425,7 +473,6 @@ void brcmf_flowring_delete_peer(struct brcmf_flowring *flow, int ifidx,
 {
 	struct brcmf_bus *bus_if = dev_get_drvdata(flow->dev);
 	struct brcmf_pub *drvr = bus_if->drvr;
-	struct brcmf_flowring_hash *hash;
 	struct brcmf_flowring_tdls_entry *prev;
 	struct brcmf_flowring_tdls_entry *search;
 	u32 i;
@@ -445,14 +492,10 @@ void brcmf_flowring_delete_peer(struct brcmf_flowring *flow, int ifidx,
 		search = search->next;
 	}
 
-	hash = flow->hash;
 	for (i = 0; i < BRCMF_FLOWRING_HASHSIZE; i++) {
-		if ((sta || (memcmp(hash[i].mac, peer, ETH_ALEN) == 0)) &&
-		    (hash[i].ifidx == ifidx)) {
-			flowid = flow->hash[i].flowid;
-			if (flow->rings[flowid]->status == RING_OPEN)
-				brcmf_msgbuf_delete_flowring(drvr, flowid);
-		}
+		if (brcmf_flowring_claim_entry(flow, i, ifidx,
+					       sta ? NULL : peer, &flowid))
+			brcmf_msgbuf_delete_flowring(drvr, flowid);
 	}
 
 	if (search) {
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.h
index f3d511f9a3c9..b6ee5899d43e 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.h
@@ -26,6 +26,7 @@ enum ring_status {
 struct brcmf_flowring_ring {
 	u16 hash_id;
 	bool blocked;
+	bool deleting;	/* claimed for deletion, under table_lock */
 	enum ring_status status;
 	struct sk_buff_head skblist;
 };
@@ -39,6 +40,10 @@ struct brcmf_flowring {
 	struct device *dev;
 	struct brcmf_flowring_hash hash[BRCMF_FLOWRING_HASHSIZE];
 	spinlock_t block_lock;
+	/* held to add a ring to hash[] and rings[] or to take it away, and to
+	 * claim a ring to delete
+	 */
+	spinlock_t table_lock;
 	enum proto_addr_mode addr_mode[BRCMF_MAX_IFS];
 	u16 nrofrings;
 	bool tdls_active;
-- 
2.56.1

