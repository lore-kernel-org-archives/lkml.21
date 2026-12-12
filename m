Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051343;
	b=CpO1uIoC+g25itcBaeRIuDS878SgHQ+ToPwHTbbteAikBNmVzt3uF2hGOIc+hj11MsYi
	 to1Hdj15pH2Ik2bE1cEC09yyNgXgnwL4ZTFKaFpUW7FBxOZyDTEgEmSauCGQsQC4plheR
	 Rn9tnbesOrEKPPQyZMiDxh4koCYF21Iy+VOlsWpUnpgjSuAClu33dYk3U/V6rp1bVIry6
	 xr7vJzMW4GmT8J7fTCQotCeSFY8stP19Mf9vttlSZupo4I9yjQG0ROKwtwmegkSi0Pkb0
	 iydcdE5ZOPcEaPRRAlTHw35CiUgo1FY5eo8ubCZ8x9crEKHqZFzWvy13/C/wH0HFHKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MU7k/AtFvEx2Dt6vkKlO/Nb7EYwTOLGS7UAyksqsd08=;
	b=Jdhoss2qnSk+UXHDhir5iBvuiwN1zGG0iXPXv++dpeIMt8AWClVWaeLp+6VntCYO/QVw
	 6Ay9O9X2Y/uWfBBVXznUMlPGzy+pcDbj5b/0e8r/xJgA9SOLhCWCBeKesJutXZJs2Lr5a
	 oWkQxBQXaoBC24k9MFPAP0prn+aDefrFo8s9xUc2mh0WGhOxl7c8dzn6+KCyiNrGzxPhm
	 tR7GQdiz9fgPGzsOenwbl15k+5RtHXaGfUPnc23J+xCs+jU3uUJfIF1871jwxXZL/k5LP
	 ZLYqLUDDobYSBXFN1aOzFJzlsDjpPLeBdJyLoFgspEy8gEpR/gxtHD4A4mIgr7fhIqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4NkHw8I;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 281AE606A69A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 281AE606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4NkHw8I
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0464dd6b6so9106125ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:55:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051342; x=1797656142; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MU7k/AtFvEx2Dt6vkKlO/Nb7EYwTOLGS7UAyksqsd08=;
        b=J4NkHw8IHrvrF6hTmWRCb5BvgDq7M+nxirmM0H75kilLOuw5U05BKscUdJ1eWjZsJ4
         eDRVUBpQdoQ8X8sVt0XXj0hEJrJ9vLZS0s8/am2yM/ON0kr89dYlVFjPiono4dlUCRNK
         BkZZAak4EZscEi6GrvEeDWpS/qaAPlk6rZeOrcLUnYHBPAv2sxVnvs924hYPrZv8OxOr
         leDUwd1ylJkzokN5D9prXD4tVM31TwKqHBFGXHsmOpFr54MvRQpowp24auWYXBv4hatD
         HvxtsPlIVvR2IO7HkzjW9oCMSUMiIiXEXRiBxw/XAt8LR2cuA69EZjgFEevBIba7IQj4
         ecwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051342; x=1797656142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MU7k/AtFvEx2Dt6vkKlO/Nb7EYwTOLGS7UAyksqsd08=;
        b=GBgnzueKvVUE5KmNrJnS0Jx7vRLA0SXPIFcrpY9T8yYbNSnkmsiJvZ9mNRzOV3oNET
         u8KVzBJ3UcQrweOgS9OUJ/rGSHOamOx5h40EDv+h6GNqJEhIdqqXll4FgysZI5MaIZbX
         cppcxcqwcqajnjL0kNfaq8zx7vLykEyOujJMezAdtvK/SxurkcHQva1q4rV2PQVpEA+H
         rSswZiwC9UcYouY7MIrZbIxk7Id7LaUXKVcxoh4r9Sq9bjeXkrerC+03DxS+iLKJfA8d
         vQcXs2/HN/yVRJWqshS/XMyaMk6sc1y1gS54QpE+HryfM9tW0PIbwT2tMoIkxxZo3nGV
         zlhQ==
X-Forwarded-Encrypted: i=1; AL+hErG5Uz9eXc/9cNKcPquHfvIbaBpwH83kW8m85HdYy/yjellGvc5+wWqMkmAbGohMNJTaj07ei7Wn3zMZShA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHybTzhdxc7EwMaOjmgL7fjhnsEfrYvcDJasyW+mtmvJ9Tno4WZ
	tzjhZzaF9lj1Y9KDsXJilnQEusyhx6Fow8+KPWtVceVUAQoEpS2IdvqS
X-Gm-Gg: AZFdTZcclkpt6gvx82PxisWdlHavMG8BraJlwQ+SPnK0P1vyH3jVovM+eZDpWp/ckxo
	H35j+Vz1AZahEGdApqIWnIjkB81AGFkI/X+f8dYValdna6lCJ22CT/Ik/7FnKjxO3lzDRImkDcV
	093HZulnSgiqlExKEbiOxhLpVqlK90H+stkaZ2IGm5v9iF4OHNtcPG1km8+FbxOLB07MUO6XYMJ
	7m+ghfbGsic6IcXUQRocXap5LYCnfZ2eKiEzNfu5k9ZEGfGF9qJlZPgnMHYVSNJYGuLeLZH5Yvj
	lK/rsTV6Y4Ui4XMJH3FuFWIgb3hVX9fFTEdygP0XCPGnc5QkXOxbWEI7kR2TvoaMyQ34R7PqItW
	+igwHemOI9PG4pCqrpNpWKC6uSAowO1qbrBYVNzH4cxUJdrYeVTq51Cvl3CWWpGUo/n6Ii+iYdm
	LOboEbP5pXWAoUYKHomOSGdim4ZJofZ0ptybPrIRSobGuc/UjAVzVwZphFhXQA4NeJXTT42wCVm
	staAbUZ87ObXdIa1ZvNU2rAQ9JWEXX6+d4MRoSf1zZ2irK9M6AHzVZgWpMzWMQP68FedF8XL9Q1
	CwOcQ0zXckG22COX+SvqFpHYmSlPS1Fa3bmgFdLPpNizwy7D1ETVSMs1DsBoLmfPj3TLO0ThcYp
	riE0/ZPfN/9urkfvklqoF7czep5vEsrfn7DI1MuZ2LrR3cFR8BkfivpGL9ZAFcImbfjIMzJn3Lu
	/hjhvaY5YX6kLsvNnFs5U8km+SHH1X9uP0AI+j4iwaQxBvKGepBmScUe2X3MdCDB2GUCsFtQeIU
	VIBLCT2
X-Received: by 2002:a17:903:37cc:b0:2ef:fcd8:df75 with SMTP id d9443c01a7336-2f4a92cf805mr58715ad.36.1797051342506;
        Fri, 11 Dec 2026 20:55:42 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:42 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v3 05/10] wifi: mt76: keep skipped txqs scheduled while off-channel
Date: Fri, 11 Dec 2026 20:55:22 -0800
Message-ID: <20261212045527.1437149-6-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212045527.1437149-1-rosenp@gmail.com>
References: <20261212045527.1437149-1-rosenp@gmail.com>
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

mt76_txq_schedule_list() takes a txq from ieee80211_next_txq() before it
checks whether the phy is off-channel or in reset, and skips it if so.
ieee80211_next_txq() has already taken the txq off mac80211's schedule
list at that point, and only ieee80211_return_txq() or a new frame for
the txq puts it back. The txq is never returned, so the frames it holds
stay queued after the phy is back on its channel, until another frame
is queued to the same txq.

On an MT7612U station, any frame queued during the off-channel part of a
software scan was stuck like this. With a single ping running, that took
the link down for 4 to 27 seconds after every off-channel scan: one
frame sat in the TID 0 txq for the whole stall (mac80211 debugfs aqm
backlog 1), no data frame left the radio (air capture), and ping's
sendto() failed with EAGAIN because the stuck frame held its small send
buffer. mac80211's QoS Null probes, which don't go through the txq, kept
going out meanwhile.

Return the skipped txqs once the scheduling round is over, so that the
tx worker that __mt76_set_channel() schedules after the channel switch
finds them again. They are not returned right away: with airtime
fairness, ieee80211_return_txq() puts a station txq with frames back at
the head of the schedule, where ieee80211_next_txq() would find it again
and end the round. On a device with several radios sharing one wiphy,
the txqs of the radios that are on their channel would then never be
reached. Keep the skipped txqs in an array on the stack rather than on a
list through the txq: the reset paths of mt7615, mt7915 and mt7996 run a
scheduling round while the tx worker can be running one, and both can
get the same txq. If more txqs are skipped than the array holds, the
rest are returned right away.

With this, over six off-channel scans with a 10 Hz ping, the longest
gap went from 27.3 s to under 0.9 s.

Fixes: 716cc146d580 ("wifi: mt76: add multi-radio support to tx scheduling")
Link: https://github.com/openwrt/mt76/issues/1144
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/tx.c | 37 +++++++++++++++++++++----
 1 file changed, 31 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/tx.c b/drivers/net/wireless/mediatek/mt76/tx.c
index b022d3843473..3af99475671b 100644
--- a/drivers/net/wireless/mediatek/mt76/tx.c
+++ b/drivers/net/wireless/mediatek/mt76/tx.c
@@ -572,17 +572,21 @@ mt76_txq_send_burst(struct mt76_phy *phy, struct mt76_queue *q,
 static int
 mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 {
+	struct ieee80211_hw *hw = phy->hw;
 	struct mt76_dev *dev = phy->dev;
+	struct ieee80211_txq *skipped[16];
 	struct ieee80211_txq *txq;
 	struct mt76_txq *mtxq;
 	struct mt76_wcid *wcid;
 	struct mt76_queue *q;
+	int n_skipped = 0;
 	int ret = 0;
+	int i;
 
 	while (1) {
 		int n_frames = 0;
 
-		txq = ieee80211_next_txq(phy->hw, qid);
+		txq = ieee80211_next_txq(hw, qid);
 		if (!txq)
 			break;
 
@@ -592,8 +596,22 @@ mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 			continue;
 
 		phy = mt76_dev_phy(dev, wcid->phy_idx);
-		if (test_bit(MT76_RESET, &phy->state) || phy->offchannel)
+		if (test_bit(MT76_RESET, &phy->state) || phy->offchannel) {
+			/* ieee80211_next_txq() took the txq off the schedule,
+			 * and only returning it or a new frame for it puts it
+			 * back. Return it once the round is over: returned
+			 * now, it could go back to the head of the schedule
+			 * and end the round before the txqs of other radios.
+			 * Keep them on the stack: the reset paths of some
+			 * drivers run a round of their own while the tx worker
+			 * may be running one, and both can get the same txq.
+			 */
+			if (n_skipped < ARRAY_SIZE(skipped))
+				skipped[n_skipped++] = txq;
+			else
+				ieee80211_return_txq(hw, txq, false);
 			continue;
+		}
 
 		q = phy->q_tx[qid];
 
@@ -606,8 +624,10 @@ mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 
 			ieee80211_return_txq(phy->hw, txq, false);
 
-			if (unlikely(n_frames < 0))
-				return n_frames;
+			if (unlikely(n_frames < 0)) {
+				ret = n_frames;
+				break;
+			}
 			ret += n_frames;
 			continue;
 		}
@@ -636,12 +656,17 @@ mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 
 		ieee80211_return_txq(phy->hw, txq, false);
 
-		if (unlikely(n_frames < 0))
-			return n_frames;
+		if (unlikely(n_frames < 0)) {
+			ret = n_frames;
+			break;
+		}
 
 		ret += n_frames;
 	}
 
+	for (i = 0; i < n_skipped; i++)
+		ieee80211_return_txq(hw, skipped[i], false);
+
 	return ret;
 }
 
-- 
2.56.1

