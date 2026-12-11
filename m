Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951117;
	b=T0NL1l5K6xhrTj4ZRIX1Zkp8RzyYjxDQlx/76Aj548PoOZdPmylZCC8Bam2XtAdlvP5x
	 zrAoKslhOnZFsSffZSuh2HPIOa7dxvFuyDT73LfXfX3X7azyiyOwOUfaCmYmUSiZ/t3nS
	 xbp225u4v1f4TLBQ4OpQsTy7l2qJ9ijfOnsu0JiwV3O+da3h9gPgejRetRVFVKCOcOPNR
	 04NqjDF65MuUKFvCytPOsHQeOc4gjkNlsfHMck1nHe66Lize0hc9Iz5nJ6m/uRMVqwbEY
	 WOjEsZftRqfjfKrdzVkqr0fSMMrCKHUGcroSQTWqRXbap+eM85nwhkjojvn4Axk7JwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+oyq9nO7soiapw2Q/N9V+TuWxFFA4c4jPnCrocIS2qE=;
	b=C4I9WF2XnNuFH20Ml9sF4MwZaZJmMi6KvDjdkXNNv4ykEe29bBHUXGKMghjDIF0GOMm9
	 vsva2Q47sTwoG28OsjViO0VNTYhtyN5meTIe/clgIF+WFaebtVAzYAv/ee+yJtuXVV+oj
	 ifRMpp7zRa4ghUETQ31LQJsqiY4YgNLKbOSTHG2xpJ2hZYaXGPa/29i4wZCtnsx1j0VBZ
	 q6FR0RaQhh4uElxDlfSPUhjuX8n21b7mUzSc26am1GOJXfiIXzn8ZuuihfNINqc8U+rwF
	 jIvaBBhNo7TAEuEGyk1pBFIYQw9KJcDsTI4qkwKHAd7F7jS8g10YKgLW7TEi4+67qVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTCwSgbW;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 711C0606A693
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 711C0606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTCwSgbW
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce17949ca90so335785a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:05:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951117; x=1797555917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+oyq9nO7soiapw2Q/N9V+TuWxFFA4c4jPnCrocIS2qE=;
        b=mTCwSgbW4ulwSvm30vUSIThNXf79opsSvTQIV73afSY0biWeSjfTRtbCwPikThEEga
         4v+tn/rNUaMDcg1+4XLVUi29v2L1Ytyy7LBQKMECS7Fn8fFxV5GSNhdHKjQS199bT9Il
         4awLrFKaLKlGSWpKW8l/Ud9ZeTI3koqYxNFY3xOXWNunHRS7TbwB+vP49RjXL/mFn7W2
         /vAaw9Qs7+ZFq/dHIFXiSQC/QObMeT9Fciy/OjsanZLTDw82ONKVYj0Lb+wk316HfLjm
         vCjEjaHrWdMBMUvWq8PF903m4tj/3K2sgPOrV2ToQg8ko5CDQdcngUau2OzYuFmX1hDn
         C5Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951117; x=1797555917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+oyq9nO7soiapw2Q/N9V+TuWxFFA4c4jPnCrocIS2qE=;
        b=kS8QSmG9IxMy2gE0y9XgR7mV9a1rSrTSpy2zVVc0lq3ceRELNdzAXvYT99FGg13AQk
         mEbzEhESRMNH2XXMhpA87xoK+sh8snHfAdM45tjY0cdkRSk9Tm7vMr8lUCsGE9q6xiLQ
         vrdYbduTfUPwdq5DoOs/uAdNpFxW8Sm+OGRNY4K0p5o1X2m2bW3IN4uTKG4YqP+/MG8c
         YNj4XYSH+d80Db7tem/19lp/GOU25L7fRN230++mj43ADAApnCN1sU2oluITE84VZuCq
         KnZ8W5AZFI1TlifU0BwcRZ72TnlQ916oYYEfknMb1xmGbqF7MQJDLKvHhmG9t9BjQ8fN
         G92A==
X-Forwarded-Encrypted: i=1; AL+hErHY+X8Y6V+ME+ja3mfGMXlOjUqpCNxPAxTV+UyJD2/BI9SxJ285xHWzean1AVLfOB4Rr8QaxWClrekGpZw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sQNXizKN3BAxKmkSKhHFqtPssldSNeir+3L1W93S+L3lNl6TF
	7+hfAUZfBMfQXkSpXhoswlngtYG10eJMpRpbFG7vFydqfZ/MqJ8aRIOs
X-Gm-Gg: AZFdTZcYTa58lgO0hcasrLmyTYH63+mh1HDHibVSLOPyrP5iqqewKdFvRiNCRhL45vS
	XPDiCAnYuK46HiRQkux3LiWLx0p3EZ3Lvk6HrHUeRxj4x1/qBo/Gp+98hqAEe3Uv6gFss2qhU7T
	pNLL6IE7dMt8lOPwYf6hYAwbJdTW6kL2LvMdbkCqBSNDS0Ue3QcUr/k/dPv00MVa3ZQx+FfGQ6N
	m+ikhjyHFq+a//vt1ho/vD5CyUln0Wk1jAQV7dDB7sqUBkiXDIixdkfZGcVc5R67PrGoXYMq/wK
	IQyxcHBSRsVMJ99LLGLiWlnvlwW1247fDigDlfEH/+ZgbN8tS5rcaWHizla0gUpLf3h99QnD7Xd
	pc/fe/dVL7GcHjCOLdsYdvVUM4+1VHpjdE/R2ZHdyEJvCroilX6S3zhKwN0QK2N4V/zyNSVB53m
	7LeISGmwz1ldUcEbP1uNNVRkCE03OR7n67DltuJ1DSVDgRiGhv+Xr2q5zf0tpT7bewUMPDuwSTr
	S1Jg1ilLyk75PK1MTbgMXwLOMQUlPs4SMwcHujZhb0pM0FvQk8uy0BvJjwO19r/q4YPMXCsbvL0
	veqvUL/VGihu2JjXs6ZbY+268BFAXTlbNo8DkBzMW7+VgMZxdT5Hu0ZTfBOaozbnii8Af79aXgu
	Ty7wdcNGxT0GMV/Eb0qniGIn2ti99h042PcSwWYY0VDjyrcW5U4y2gVXRtnCZpx9J6gGgY8UTN9
	pJK6eIQjCGhhTlGOTsHEGp1uJWpmicSraxAmw4XjJ0GFDFTT/adZQuFJUtJ1k=
X-Received: by 2002:a05:6a21:e113:b0:3fa:ab6:3879 with SMTP id adf61e73a8af0-41f3299cb5cmr1002153637.49.1796951116690;
        Thu, 10 Dec 2026 17:05:16 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm331872a12.23.2026.12.10.17.05.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:05:16 -0800 (PST)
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
Subject: [PATCH mt76-fixes v2 4/8] wifi: mt76: keep skipped txqs scheduled while off-channel
Date: Thu, 10 Dec 2026 17:05:01 -0800
Message-ID: <20261211010505.625785-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211010505.625785-1-rosenp@gmail.com>
References: <20261211010505.625785-1-rosenp@gmail.com>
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
reached.

With this, over six off-channel scans with a 10 Hz ping, the longest
gap went from 27.3 s to under 0.9 s.

Fixes: 716cc146d580 ("wifi: mt76: add multi-radio support to tx scheduling")
Link: https://github.com/openwrt/mt76/issues/1144
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76.h |  1 +
 drivers/net/wireless/mediatek/mt76/tx.c   | 33 ++++++++++++++++++-----
 2 files changed, 27 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76.h b/drivers/net/wireless/mediatek/mt76/mt76.h
index f52a0e2246be..a6c0ffbbea45 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76.h
@@ -424,6 +424,7 @@ struct mt76_wcid {
 };
 
 struct mt76_txq {
+	struct list_head skip_list;
 	u16 wcid;
 
 	u16 agg_ssn;
diff --git a/drivers/net/wireless/mediatek/mt76/tx.c b/drivers/net/wireless/mediatek/mt76/tx.c
index b022d3843473..2fed74fdfb57 100644
--- a/drivers/net/wireless/mediatek/mt76/tx.c
+++ b/drivers/net/wireless/mediatek/mt76/tx.c
@@ -572,17 +572,19 @@ mt76_txq_send_burst(struct mt76_phy *phy, struct mt76_queue *q,
 static int
 mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 {
+	struct ieee80211_hw *hw = phy->hw;
 	struct mt76_dev *dev = phy->dev;
 	struct ieee80211_txq *txq;
-	struct mt76_txq *mtxq;
+	struct mt76_txq *mtxq, *tmp;
 	struct mt76_wcid *wcid;
 	struct mt76_queue *q;
+	LIST_HEAD(skipped);
 	int ret = 0;
 
 	while (1) {
 		int n_frames = 0;
 
-		txq = ieee80211_next_txq(phy->hw, qid);
+		txq = ieee80211_next_txq(hw, qid);
 		if (!txq)
 			break;
 
@@ -592,8 +594,16 @@ mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 			continue;
 
 		phy = mt76_dev_phy(dev, wcid->phy_idx);
-		if (test_bit(MT76_RESET, &phy->state) || phy->offchannel)
+		if (test_bit(MT76_RESET, &phy->state) || phy->offchannel) {
+			/* ieee80211_next_txq() took the txq off the schedule,
+			 * and only returning it or a new frame for it puts it
+			 * back. Return it once the round is over: returned
+			 * now, it could go back to the head of the schedule
+			 * and end the round before the txqs of other radios.
+			 */
+			list_add_tail(&mtxq->skip_list, &skipped);
 			continue;
+		}
 
 		q = phy->q_tx[qid];
 
@@ -606,8 +616,10 @@ mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 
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
@@ -636,12 +648,19 @@ mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 
 		ieee80211_return_txq(phy->hw, txq, false);
 
-		if (unlikely(n_frames < 0))
-			return n_frames;
+		if (unlikely(n_frames < 0)) {
+			ret = n_frames;
+			break;
+		}
 
 		ret += n_frames;
 	}
 
+	list_for_each_entry_safe(mtxq, tmp, &skipped, skip_list) {
+		list_del(&mtxq->skip_list);
+		ieee80211_return_txq(hw, mtxq_to_txq(mtxq), false);
+	}
+
 	return ret;
 }
 
-- 
2.56.1

