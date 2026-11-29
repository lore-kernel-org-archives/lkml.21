Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912241;
	b=SVAZKUyeF+uXawWhdJ2ah51q+2txWFuo6y+O4KF7+Fv/Fcs6fez9WGcuxAYHz3oWoEGp
	 ir+Qh/u7cqWk3dmy7CWSBRlzVp+LPJLHfUrWayg6do8JJWekoZDHeetgaC4dF2iaH2+0Q
	 WidKIUNznGgax/Yyy06HQYprmyLur069jhs2VEdkLTc2puAd0ksJeF0MHxA7jLTyMiwRf
	 mpfxd4LJBoz8zN6q7nWqIKRfExc9p16MLGgOQviNirStu4/Lk+6EgVwz9npsYXNe4j/i3
	 DMVU7r1JzvlGtmEulrRFvsWVa8/8urPg43T2RwWEQPhMV6PieD6cgVEDOQ6QWM+8SJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CXWg/PTn+w0Yaj3BLRRIgN4Ltnucv/fTM5t3wX4zHSg=;
	b=V0fISHd/P8VpZn7KFXuE/IWBDR5NoggT3SoWqHIO2++mR9W8GurRGlskuK31pMjfkEQ+
	 QIDXeCHlo2z4nnVa4GPnF0S97txlCphSoyrBHvALuJsqdPKwq7hWsZq6S9pIvzQUpx2QO
	 lxTg8cprP4TxxzsEsIEfHleY2GNm8ktMoeLM2qKu8to3tdE/deLACvj6y0xqSeJQ5X+hR
	 RZte7M/wfu8+6PQeNDNdy3Z8fL5+lOd6IfKTsfxGVRDgTFbJSh70jVlRyF1QFawn7SFOK
	 OsUlePygXaF10RlGTha3CKVvDyRH8S6Ytve3qpKSyaRPIg7lCovcmg75tIDosV8G0+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Ux7VAXga;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0519606A332
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0519606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Ux7VAXga
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5118deebcfso1387219566b.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 16:30:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795912239; x=1796517039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CXWg/PTn+w0Yaj3BLRRIgN4Ltnucv/fTM5t3wX4zHSg=;
        b=Ux7VAXgapX+h5UH7rstbEmGFYEBOkCQXcj27M4gVMwxsS4E6bWdgkC89Sg7e9GPeNE
         6JVJ20M2iaB/VIHhPZJUqs5KLv6zK1eQQGLpkVvLAgCadErxTc6U8bhnBZIvu+s+V+TY
         3xtK74uRGh1UQcdo7eYhLvI3L5aLLScA4G1WLT07xx27CDGGbx5IIlMXdjuc4Eiqbey+
         VtKOGE+yjJSy9tjEQtJaFnCht5CLd9CFhJPNNnI1189KQ8FN573djUtaypuOGzQHI9F+
         A9XgRDpnDfaLYv59fU/54bdiRxFvNGvblWGVwMR7MgRVXOe4egpqSRXKp49i83JtTX5b
         lhWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795912239; x=1796517039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CXWg/PTn+w0Yaj3BLRRIgN4Ltnucv/fTM5t3wX4zHSg=;
        b=s5rTLPUrlSeLc6EjoEwA+9eMvBzUsKDKXCh5uLzT3IQDJn55cI4Ac6jZHuIIVF4o8n
         IWmbOlCiPy4r3jw4PfFB99RlwsbAw7IqFNnuc1JMg05WbB8g0IPbPpJFkZtiXmIqfeNc
         8pvBLTUkqcveUdfONdsSrVVqiuHQhcmPPY69REzA0+yAXZ/xMXTqZQYt6IkknUG8L29w
         2jzfHocfnYqLIOWQWWaeoCXYzblFMcIqUfjk7cI2cWOrq6W6UFP/QVovOXCqZA9s67Xw
         VSeoJTIHoMtGMnI1GL78IcsKLtmNWBQB2rjJOINajouVcIziSAFjt7k8VNlWVSqHSd0/
         VMaQ==
X-Forwarded-Encrypted: i=1; AL+hErFp5DMu/gqO/ivbRpTV1rGw8nhOTSzLl7Dkny8kWFaksL038vAjeNi873JyE6Qomkk8WyfZa89gnsqPu2k=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wz5Qr97z8aN82WHOsaQPX4qiiWGJPop1bBzgPfXrNCh4h/vYk
	61WJ5or9abKcmEDycUYjfAwJSkyRwdfs70DpKDpICluhw5JlrvFDjmeGICkBJBzlsQ==
X-Gm-Gg: AZFdTZe75VGLWyfYMnt9AAiBRIr8r8Kfm5rUCHlyR+zWGhL8ZMkGoNDMHzVyFnuXzNF
	DEu2tYBx/ImwjXgqtKN0RQy+hN37F9892VFPubvWlYKe9Iv7KnEVTVpPvdRwv14zTCyQncPGUQJ
	uRymKB/1/gwav3936L1hu3h0ssIhD2/7ZBtOh8DzvCPoEbxhny/g7y2TvYQpzJLnIi2Cyp52bbd
	dALoyfhg4UzzrzbOac8xGR4lCHWKkk1MBOroNWFtDX9k9JUte3iycxp7CUHd2tHwF74zcloyEaa
	h856LyjCVpycwj/XdgXZRbNj0LN+n6N9M5CsB4932eoxxNQjXL3DziZMldPsEdT7eYohNn0OQ1Q
	1XDeyd7obkD8QTanJ+WR6LXESlXd7AmSlhq3M5HhxPj9ewvGzy3bOli+boIgESMjeh9dWxBPWko
	qSC+bLesVM5fLcNVAHswPjMdHtXqxwIucO7dOW/H32ldeTvoZ+bE8YIeUN0pLzpTFAkJIIcHVFF
	4HYI96VHWKZzcfoYRlYWBw9P/ivS/9Fb7jjNiE7jrlic1QEyPLrLlD0UZENNCy0m5aor7kzGNsm
	sXigajyYCfo16cwDh3CE74IXEaIy5DG5X3mCmuQmkwqtC6I7s2Ifle3tho+Zo9/fDiiQIPYPtPB
	b3NrPck8YJAYmc9Cm/Qv3La4h1JXszKSuojuXMVVLc+wHLpqI6KWFg9EaKU/nPW101XdlHSbM7E
	f/loum3mo4ZivMQP8vJ5m66fTnFyJsh1sNxPk6NdHlrYr87/wkZsQn28U6tP+NlkfYoC82Ols5w
	YLiMGFOl1pPN8icbMQF+bsewA8WT1+hEW7VTGgBJ3xC1FQ4fYnqjAvG++k+CLcrk+8Ks9jEpYwW
	S6/Ct2Ssc/4B
X-Received: by 2002:a05:6402:1953:b0:6ba:ad05:3fec with SMTP id 4fb4d7f45d1cf-6baad054b87mr15615806a12.29.1795912239267;
        Sat, 28 Nov 2026 16:30:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1ca4ff7bsm5891713a12.8.2026.11.28.16.30.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:30:38 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Felix Fietkau <nbd@nbd.name>,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com,
	mr.nuke.me@gmail.com,
	rosenp@gmail.com,
	quic_vnaralas@quicinc.com,
	yaojiale02@163.com
Subject: [PATCH ath-next v2 3/9] wifi: ath11k: push TXQs from BH work
Date: Sun, 29 Nov 2026 01:30:29 +0100
Message-ID: <20261129003035.214349-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129003035.214349-1-julius@bairaktaris.de>
References: <20261129003035.214349-1-julius@bairaktaris.de>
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

Each frame that the network stack queues from a receive poll wakes its
TXQ on its own, and the wake ran a scheduling round at once, so a round
handed the hardware a single frame and paid for the ring access, the
locks and the scheduler per frame. Record the woken access categories
and run their rounds from BH work, which runs after the poll and takes
every frame it queued in one round.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change.

 drivers/net/wireless/ath/ath11k/core.h |  3 +++
 drivers/net/wireless/ath/ath11k/mac.c  | 24 +++++++++++++++++++++++-
 2 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index d28e0c043f5ed..078ae8448cf08 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -717,6 +717,9 @@ struct ath11k {
 	spinlock_t txq_lock[IEEE80211_NUM_ACS];
 	/* access categories whose round ended for lack of room */
 	unsigned long txq_starved;
+	/* access categories woken since txq_work last ran */
+	unsigned long txq_woken;
+	struct work_struct txq_work;
 
 	struct list_head arvifs;
 	/* should never be NULL; needed for regular htt rx */
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index a908d6afaecc1..cfbd80edeee42 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6794,6 +6794,7 @@ static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 	cancel_work_sync(&ar->channel_update_work);
 	cancel_work_sync(&ar->regd_update_work);
 	cancel_work_sync(&ar->ab->update_11d_work);
+	cancel_work_sync(&ar->txq_work);
 
 	if (ar->state_11d == ATH11K_11D_PREPARING) {
 		ar->state_11d = ATH11K_11D_IDLE;
@@ -10214,10 +10215,30 @@ static void ath11k_mac_schedule_txq(struct ath11k *ar, u8 ac)
 	spin_unlock_bh(&ar->txq_lock[ac]);
 }
 
+/*
+ * A frame queued from a receive poll wakes its TXQ on its own, so pushing
+ * from the wake would hand the hardware one frame per round. The rounds run
+ * from BH work instead, after the poll, and take every frame it queued.
+ */
+static void ath11k_mac_txq_work(struct work_struct *work)
+{
+	struct ath11k *ar = container_of(work, struct ath11k, txq_work);
+	unsigned long woken = xchg(&ar->txq_woken, 0);
+	u8 ac;
+
+	rcu_read_lock();
+	for_each_set_bit(ac, &woken, IEEE80211_NUM_ACS)
+		ath11k_mac_schedule_txq(ar, ac);
+	rcu_read_unlock();
+}
+
 static void ath11k_mac_op_wake_tx_queue(struct ieee80211_hw *hw,
 					struct ieee80211_txq *txq)
 {
-	ath11k_mac_schedule_txq(hw->priv, txq->ac);
+	struct ath11k *ar = hw->priv;
+
+	set_bit(txq->ac, &ar->txq_woken);
+	queue_work(system_bh_wq, &ar->txq_work);
 }
 
 void ath11k_mac_tx_push_pending(struct ath11k *ar, u8 ac)
@@ -10956,6 +10977,7 @@ int ath11k_mac_allocate(struct ath11k_base *ab)
 
 		for (j = 0; j < IEEE80211_NUM_ACS; j++)
 			spin_lock_init(&ar->txq_lock[j]);
+		INIT_WORK(&ar->txq_work, ath11k_mac_txq_work);
 		INIT_LIST_HEAD(&ar->arvifs);
 		INIT_LIST_HEAD(&ar->ppdu_stats_info);
 		mutex_init(&ar->conf_mutex);
-- 
2.53.0

