Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909249;
	b=CxCX7ghIVW7jgWZnvzRL4bbr21D/KQoJp5Eln3sSUWIy8o4s4Is/b5PoBkhqbHOsoOAa
	 YkUv8Tb89VQbs+FjIduIO5dFYuewwHxs4Qr14lQJliCvNDa2WEtmuvN3/HqHXhUovYAZh
	 MEMZOSfiWl5r/VIjqjSceJKOOHLFQ4wW24ofVzRHSFCDRNCQRFUMZzt/oOanHLOaQZMwk
	 sjVxj96c5X2O9/q7JAQn45NeGr8SgQ+krlQSZtg/yNMPkDPwrR+cfn+RPbra4X29dP4Fo
	 nksWBB4L1lunYTHm6MeoozloEHYWrCbbBKe25yuvDM9qlbMJ9gDD1jjL8SUDavAvGKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SJjOGPN0lNv5QXjpYmNCa5RdoiNVEERQYE+3CTIr9zI=;
	b=Qcd0ccJQ7iutQ1hbLVZVB34F5ge0i3HVD8y2FAoth4MiLga9vbcjyaVCROjw8AJXRkFv
	 0x3chnbHOSt8Ie4AC0yH87yGfg+A7HR4Nr6X23wZnOU9Y+EUQ/qO1zZfgP1o2607ZAYsi
	 Czvx/1fRyPgmKBDaBIuk08eBuYvASNlQav/z16zexRTWTGlwetzQ93Q1/551G4kS1RQfT
	 UhrwNcZkt0pU5CDN0uxpoOkhWbtBS/jYUI6WO4t/9u5Lzoyy/90j+Xfw2oWK+2ke8ia+X
	 do/dGOMUhZ0mkA+5/B4PbuBdikXQWMBfB0GDWubx2xo9LJvbuQ1oO9AEbN2TlsFR7tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sUkN9DBK;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5BD260A262F
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 23:40:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5BD260A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sUkN9DBK
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c50933bdf4bso1736754266b.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 15:40:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909247; x=1796514047; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SJjOGPN0lNv5QXjpYmNCa5RdoiNVEERQYE+3CTIr9zI=;
        b=sUkN9DBKEhhP6MgPrKb4AevMPz19rnhXLO6/wMnwtNwXhAVflVyFrI7kJgbV0uIFdh
         FF5wvkZv+/7GFOBeNC0uCd1dMeGVMQmSBSIN7nJ5NKidWmuviuNwNSKkMBrfOxeV9DB2
         KJPsSJETyBaqOjFX45jcKg4A1keFJzbOPea8Zy7H+G+fIE3Y8grCaDSNKPDhSkT2vB/q
         9EnkxawZlq5pgpE0Jg8wdhEPSbj42VPqnXmdHLWjIx1yyRdcDAyu9xfTevGT/n1l8KLS
         87lx6D3wigblixISm+3rZGfx4uUz9uZtscGtzPHgO1haNFDaw3RUkDoSoFOUSaxqok0/
         ndwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909247; x=1796514047;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SJjOGPN0lNv5QXjpYmNCa5RdoiNVEERQYE+3CTIr9zI=;
        b=cvvyWUDK+fuRvHeaNOJ7DAuO1JvGbh/iQ+F6hq+woGEPm5RuswCPG/iDOn6arJ23aL
         dnhrvksU6yzuoL6E2GfkhbLuumBi1Ev7rci5NtnMqmoITPMbeTWbLxR3oWKo21B29C3J
         ERv3xDdnHcbaDQBfkjhuDkkryfjAMtr89oeXBGvGikeAr6t95q4pMwTb1AkA3r8Vg8co
         W81BHX5Ed77ysFHBYbJ3Yn0/lIx+zaavrElyg60KfO2T3peviIqzxePKbxQ4/fUnUAgX
         6jWeQZBbp1xsEtRlBAYiLg8AqdT6IO4tu9zbiJJUTfkPmWBjjHfi2Th3UntjLU2YNSAM
         /EVA==
X-Forwarded-Encrypted: i=1; AL+hErGkeRJuL23k381qtdXA9xJCQrio29dUhHGAxLMURMLTHaCYSKyHxXb4fX2kkSrnNEqNABvVckwkwD8Q6BA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TU1C8K9BMJ5g8jiP6vpqCpw13eU1fqDak8h9Ef170ZT7emwf4
	OjwVgP5Hu9OLnjAcqOSMhnGgCBbDNSRVDrkTzSo2f7YMHZoXUqxOi2JYm1lHyT0qJA==
X-Gm-Gg: AZFdTZdd7x6HZ32la/cZ7aUGsPVCVYPWjfFUilBLNeZ2L9WSHw6KaVu8VDpx8+rLBX6
	bUwZbnUWPPVatgKv9gTML0LOxxErBmCmXqhe42yz3CJFa0rGZr7MHevVajJO6DeSKWY1w4+mNR4
	Z4/XEdG/0dV7h1SCQDFxdhJDhusf0D4tS7Fgubm+P71495DWujqeTZsZQqB2bFdIcWtX6kESg6C
	/GNsLwqtKVzLeRsvSnrZ+94ZWD1Xrf2W7bH2pyQBrs6EM5fapXA43+bj1okBQ6F7vSp2SuUtV9Q
	2GG8LpZQuQ8JMBcD63KoCd2ztL3SDX7+/G6f854D6Ceof0Tr86ocgOOxlcOCVW/mctUnXzHILjn
	IfGJ3CkVrCfzx7Tx6NYNBl/56lZJ+ycS/rv0WA3PVSHa1lPdodOAXanm8kfmCaG7XmEa433JVXC
	4uL6twe0xs/xmUwDXZ3YHQPZ/TQT46alL8EyBp4LuV6kBfIMSatpOC8UN4Vf0IfMByVE8dhYMUf
	4P882DrCn3pio3/zfVtypCpmVkw4GlCl7Mc5kKHaJRPl9HTfc0Cb8G5DgC9k6IkPivrp+anOWiv
	bSnYR6asLjsa8plVLACJ5DK2ZUtRG0ynp8uYuzzNEX39A2j0OlqjLYI165/ZwN67YtLc0zB5RvL
	76NB5UWnW6QbMrlJSKmEAqG4Ls/vcfBDT4B2Mh/wNVa7lbJtLxrZMe8sNxj03+Tn1WNr4RIMSlG
	ydyExfLViS88nM50OfaW71rXjyMN677GsLEtVxiDgy/v9KMJeWPBBZqu0O5jmM1lQuZ65sjBGnI
	xXPnm+PETnO2jX8gnvmG4aBQSK/c35aafg6jwC2GiAZHGKXKv4QMK7zBREi5wnFFVdC/euaWYSv
	trSNuZOlGKf/TQ==
X-Received: by 2002:a17:907:1c8f:b0:c50:9412:93f0 with SMTP id a640c23a62f3a-c51317e3208mr2392295266b.8.1795909247297;
        Sat, 28 Nov 2026 15:40:47 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:46 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Felix Fietkau <nbd@nbd.name>,
	tamizh.raja@oss.qualcomm.com,
	jtornosm@redhat.com,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	sriram.ramachandran@oss.qualcomm.com,
	yaojiale02@163.com,
	quic_pradeepc@quicinc.com,
	quic_msinada@quicinc.com,
	quic_vnaralas@quicinc.com,
	slakkavalli@datto.com,
	kvalo@kernel.org,
	sven@narfation.org,
	john@phrozen.org,
	toke@toke.dk,
	Christopher Griffin <christophergriffin05@gmail.com>
Subject: [PATCH ath-next v7 06/10] wifi: ath11k: schedule TXQs from the driver
Date: Sun, 29 Nov 2026 00:40:35 +0100
Message-ID: <20261128234039.2255455-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128234039.2255455-1-julius@bairaktaris.de>
References: <20261128234039.2255455-1-julius@bairaktaris.de>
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

The wake_tx_queue handler serves only the txq mac80211 passes it, so
there is no deficit round robin between stations. Run the round in the
driver: walk the access category's active txqs with
ieee80211_next_txq() and drain each through the TCL ring check until the
airtime queue limit binds or the queue empties. A full ring ends the
round, since all txqs of a round share it. Each round holds a
per-category lock, as in ath10k, because mac80211 forbids concurrent
rounds on one category and the next patch also starts rounds from tx
completion. The design was proposed for ath11k in [1].

Link: https://lore.kernel.org/all/20230501130725.7171-1-quic_tamizhr@quicinc.com/ [1]

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7: no change

 drivers/net/wireless/ath/ath11k/core.h |  5 +++
 drivers/net/wireless/ath/ath11k/mac.c  | 44 +++++++++++++++++++++++---
 2 files changed, 44 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 7fa93df81a41d..9e81709b98099 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -711,6 +711,11 @@ struct ath11k {
 	 */
 	spinlock_t data_lock;
 
+	/* serialises one scheduling round per access category against the
+	 * other contexts that drive it
+	 */
+	spinlock_t txq_lock[IEEE80211_NUM_ACS];
+
 	struct list_head arvifs;
 	/* should never be NULL; needed for regular htt rx */
 	struct ieee80211_channel *rx_channel;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 244e2a5b27b1d..0744d02b8dc84 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10081,13 +10081,12 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 	return ret;
 }
 
-static void ath11k_mac_op_wake_tx_queue(struct ieee80211_hw *hw,
-					struct ieee80211_txq *txq)
+static int ath11k_mac_tx_push_txq(struct ath11k *ar, struct ieee80211_txq *txq)
 {
 	struct ieee80211_tx_control control = {
 		.sta = txq->sta,
 	};
-	struct ath11k *ar = hw->priv;
+	struct ieee80211_hw *hw = ar->hw;
 	struct dp_tx_ring *tx_ring;
 	struct hal_srng *tcl_ring;
 	struct sk_buff *skb;
@@ -10100,6 +10099,10 @@ static void ath11k_mac_op_wake_tx_queue(struct ieee80211_hw *hw,
 	tx_ring = &ar->ab->dp.tx_ring[ring_id];
 	tcl_ring = &ar->ab->hal.srng_list[tx_ring->tcl_data_ring.ring_id];
 
+	/* ieee80211_tx_dequeue() applies the airtime queue limit, so a
+	 * selection ends where that limit binds or the queue empties. A full
+	 * TCL ring ends the whole round.
+	 */
 	while (1) {
 		if (unlikely(test_bit(ATH11K_FLAG_CRASH_FLUSH,
 				      &ar->ab->dev_flags)))
@@ -10113,7 +10116,7 @@ static void ath11k_mac_op_wake_tx_queue(struct ieee80211_hw *hw,
 
 		if (num_free == 0) {
 			spin_unlock_bh(&tx_ring->wake_tx_lock);
-			break;
+			return -ENOSPC;
 		}
 
 		skb = ieee80211_tx_dequeue(hw, txq);
@@ -10126,6 +10129,34 @@ static void ath11k_mac_op_wake_tx_queue(struct ieee80211_hw *hw,
 
 		spin_unlock_bh(&tx_ring->wake_tx_lock);
 	}
+
+	return 0;
+}
+
+static void ath11k_mac_schedule_txq(struct ath11k *ar, u8 ac)
+{
+	struct ieee80211_hw *hw = ar->hw;
+	struct ieee80211_txq *txq;
+
+	spin_lock_bh(&ar->txq_lock[ac]);
+
+	ieee80211_txq_schedule_start(hw, ac);
+	while ((txq = ieee80211_next_txq(hw, ac))) {
+		int ret = ath11k_mac_tx_push_txq(ar, txq);
+
+		ieee80211_return_txq(hw, txq, false);
+		if (unlikely(ret))
+			break;
+	}
+	ieee80211_txq_schedule_end(hw, ac);
+
+	spin_unlock_bh(&ar->txq_lock[ac]);
+}
+
+static void ath11k_mac_op_wake_tx_queue(struct ieee80211_hw *hw,
+					struct ieee80211_txq *txq)
+{
+	ath11k_mac_schedule_txq(hw->priv, txq->ac);
 }
 
 static const struct ieee80211_ops ath11k_ops = {
@@ -10820,7 +10851,7 @@ int ath11k_mac_allocate(struct ath11k_base *ab)
 	struct ath11k *ar;
 	struct ath11k_pdev *pdev;
 	int ret;
-	int i;
+	int i, j;
 
 	if (test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags))
 		return 0;
@@ -10854,6 +10885,9 @@ int ath11k_mac_allocate(struct ath11k_base *ab)
 
 		pdev->ar = ar;
 		spin_lock_init(&ar->data_lock);
+
+		for (j = 0; j < IEEE80211_NUM_ACS; j++)
+			spin_lock_init(&ar->txq_lock[j]);
 		INIT_LIST_HEAD(&ar->arvifs);
 		INIT_LIST_HEAD(&ar->ppdu_stats_info);
 		mutex_init(&ar->conf_mutex);
-- 
2.53.0

