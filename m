Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963347;
	b=Q7cDaYYxc+Nlk2ZIHesAz/OXODfYGe6cT0HNuN45+JBoz3imuOZsGLbGuMH0FOV1Vm82
	 pGPtFUcTh+xhqSbshWX7m8he1KKZ2aiN/l3XrmP1Lwv1SWYLolRqANjXhaeeb2K1nQPPC
	 W+PPh3dNbIIbbgdsYFpo8c8m+b9z7nCTF7pLvitAn+rVBk0inRyauqAJN1vrxjf5GXojO
	 xchMbxh/P2CpGvrHbp0T4VD7Y08L9E6Vd42SyUbaQUATXPl0I3bRD9l9dKzXMhUQkVmVg
	 lmgQT7ZIal14LF72ccUSNin33wuZnToJL3WN87/XHTD4Q0fmaWjcr9sNm4P+NFUSa3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4V2GNtlw0iIXxL+4d0Qw64XkFdVUsewT3zAPi9W9wcg=;
	b=q5fcgkirw7vEtwCOK3QVPLMdhZGFks5LASkTgCGez4D2ZHoCOls0P6kL3msqx8x0Purx
	 e8lV4sNaL49vBoUBLK+ydej4wCbPAahrDVtmmwMWlferO6eYg2/h2uh0BNoDDetO3b68g
	 HT8eJzAhyhk34ftlHRMzVdBupAGQBqpaSdAwK6ln4heLEy1QGt/1VxPigCrqgo5ZsWYAk
	 gIVHOCSzJWMx7iStCDHzySrgMLn23/8s4HdhpN2f9Rfnp3mZoPx5B8kOTgEJGdtTP2oz2
	 flO5nGvNWOp6S3wQdzR187do6vS/tO2x73K48rJzZZIEXiPnDN0kgQ9YPfzwC0pIiVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zGaSz3gH;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF8BF606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 14:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF8BF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zGaSz3gH
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c516a192844so1069109866b.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 06:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795963345; x=1796568145; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4V2GNtlw0iIXxL+4d0Qw64XkFdVUsewT3zAPi9W9wcg=;
        b=zGaSz3gH5dSDl+pr70vj++fDAmKIaYiNC0yfTRW/4K9ZmcFibOE3kJmhsz2OdIQqqI
         Qpb9SRyJL3Jn3eRyQMrrfPu3HEPhexQGFbDNYad1bXjTc244YtnZ5nTrnd5lBU1FP2fq
         /liuRCBLONMCmkzIAjQ3aBhSDqZ0Jri8SW+cvVCTtPIHtQJwG/C4cusSyAK8HjOQ8+NM
         gm+/stDcS/DVai3trJWoJD9XL0X0zHoJQvU8pTojSBjTHe00IYrsF+V4dcIzc6dT3EeT
         nEDrHtmJQQdQXvm3aEnUAungfrhlayMFItqveOXHNj6p6H4QkwXAeN7z4Xp+qnnoLFpL
         5PyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963345; x=1796568145;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4V2GNtlw0iIXxL+4d0Qw64XkFdVUsewT3zAPi9W9wcg=;
        b=FKXv8EfJKavxjYcIzIY7ZMyQKgZBvd7tfy+zPTXxD6exQbKN0Qbq06Rl1y1R5T6hHL
         TfxuEPcQjtpzbdrnGq1nYcg8iJdRnBZGvdZRzmQD07My0MCpAbfzicTtcVtHn+yyPbjy
         0xSiwBkQZoCM18yP2zugW/X5UDyBMP1RW8re1zrQS/rWSdMTGNQ+Frai3sCE8qVMw5yj
         L1Yd1y2TgsoXB1nXFDFTnFlOdOZPKeosnw1dxRTdNg/fFrqc8s6ma3PmeUsrbZyK2Ae0
         byZ0teCoAqRFhprYNw7h2UQOY8+pXxxYTGXbvsftS3x1bs4PrNWL1rLFG701zxhbzXjt
         4XfQ==
X-Forwarded-Encrypted: i=1; AL+hErGnLWN9tAAeKJXKA0+rwSSsH69y1cFe1XGjsvlgGSoVNCW2lCgQ3kVXIiUsW6WtcCXgwFf/BuPgMnEnoHM=@vger.kernel.org
X-Gm-Message-State: APuU4Z//1Nf5KGcBRWQGp0+VY8zjt5t8C0OhYLVg3b9SQ40PIiWuOQ3H
	pKrjpvlhVWz45rc9yQhIm6heGBtBcGInqZaS0epBH92+tUYDcdLfRfmozEb6yA7TGw==
X-Gm-Gg: AZFdTZcvDqskFGJ66ehjqwn1BmwQppBvRMb7IJaqHx5IvY9anNdj3Q3SpO4E8EGkKfi
	j7HoZ5leldmLLwtbfscqnFGriCJE/fFp8GGEf9LBv206lGbI07jYeSJxSqsJctXIbutfJMDWODb
	TK+VoHPCtFMcdQGAtji6NLF4y9ZoTXhW4WJBB8rLBib7lRyhBkOwfh1DiYkJk4LuSvaX8I0qBzO
	HZ3xoy1KSGEpI8qUjR7SaCbg0SMMjZlKKX66zfrhyisHrOZOsXW9SKPplQqA6DYiBh0czxxZxNa
	nL2LenBqs/huMHmcFWYEZFZM2XaF8trkzP1cF4+2uyzYHB43OZ90xYTCqUTHJ5MMJM0W59OL+9G
	6yt3a71KzufiUqiG3EeBMh4nAcZyx+YeYF54Fq1dUwvqQWuQOtWJecJ/5yli8ZbBM9HZ2zFppKm
	TmEH4uC+bmJouI8BX6rRiXxtzaYwFcoHq5k9oK23I0ym99QgaMXJjM7OMP9G5NFbdq2ADVYbvCf
	w7TGEy3pm+blqTmxXronaavcHgq8wpQfSJVx93UoSEYYitidaW4hRV31yrg0GB/j9ceYq2e602i
	a3Hf0GjdYc7TBfGJ+HmF4yBXPd6QzAYKmb/lImMMOtOdOvEpxwt/O6jsK2Gp6G95lIRXur4ILYg
	SAGnrEW/WDIuM18sWUhfjLRZLUme5QtDEqH0d8Dq8xENcH5b3Zn/B4wscYzJifz5K5Somc/VeEP
	0M7lNJfJrMxR8BOrCDCXAfwqq7D6sLr9/ncabN3EJ3B2q/Rko/7uZ8hzrfBtVEyy3vNJH1wF71G
	3Kp8xmtdrMDR0impRjRQ6YnmLzCRTuvgBjbWQI56t6pLsEE18gmSPuIam2IIzUJxAJTusGGmf5L
	vD9CcwPbhRnO
X-Received: by 2002:a17:907:6c17:b0:c51:3cb6:5b11 with SMTP id a640c23a62f3a-c513cb65d73mr2470233066b.49.1795963345283;
        Sun, 29 Nov 2026 06:42:25 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01ae8sm1114653966b.9.2026.11.29.06.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:42:24 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Felix Fietkau <nbd@nbd.name>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
Subject: [PATCH ath-next 1/3] wifi: mac80211: let a driver set the AQL limits of a station
Date: Sun, 29 Nov 2026 15:42:17 +0100
Message-ID: <20261129144219.1443259-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129144219.1443259-1-julius@bairaktaris.de>
References: <20261129144219.1443259-1-julius@bairaktaris.de>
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

Every station starts with the AQL limits of the radio, 5 ms low and
12 ms high, and only debugfs changes them. The driver can know better
how much airtime its hardware needs queued for one station. ath11k sees
how long each station's PPDUs are and when their completions come back:
a station that gets a 1 ms PPDU every 2 ms needs a few milliseconds
queued, and every frame queued above that waits in the hardware.

Add ieee80211_sta_set_aql_limits(). The limits are capped at the
radio's, so a station cannot get past the AQL threshold any more than
before, also after a write to the radio's aql_txq_limit file. Limits
written to the station's aql file take precedence over the driver's.
The writers take active_txq_lock; ieee80211_txq_airtime_check() reads
the limits with READ_ONCE().

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 include/net/mac80211.h     | 21 +++++++++++++++++++++
 net/mac80211/debugfs.c     | 19 +++++++++++++++----
 net/mac80211/debugfs_sta.c |  8 ++++++--
 net/mac80211/sta_info.c    | 37 +++++++++++++++++++++++++++++++++++++
 net/mac80211/sta_info.h    |  7 +++++++
 net/mac80211/tx.c          |  4 ++--
 6 files changed, 88 insertions(+), 8 deletions(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index f768ef9184eba..a224e74b7ac2e 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -6954,6 +6954,27 @@ ieee80211_txq_airtime_check(struct ieee80211_hw *hw, struct ieee80211_txq *txq);
 u32 ieee80211_txq_aql_pending(struct ieee80211_hw *hw,
 			      struct ieee80211_txq *txq);
 
+/**
+ * ieee80211_sta_set_aql_limits - set the AQL limits of a station
+ *
+ * A station starts with the AQL limits of the radio. A driver that knows
+ * how much airtime its hardware needs queued for a station sets the
+ * station's own limits for an access category here. They are capped at the
+ * radio's limits for @ac, and @low_us at @high_us, so the radio's AQL
+ * threshold keeps its meaning, also when the radio's limits are changed
+ * through debugfs. Limits written to the station's aql debugfs file take
+ * precedence over these.
+ *
+ * Context: May be called in atomic context.
+ *
+ * @pubsta: the station
+ * @ac: the access category, IEEE80211_AC_*
+ * @low_us: the low limit, in usec
+ * @high_us: the high limit, in usec, not 0
+ */
+void ieee80211_sta_set_aql_limits(struct ieee80211_sta *pubsta, u8 ac,
+				  u32 low_us, u32 high_us);
+
 /**
  * ieee80211_iter_keys - iterate keys programmed into the device
  * @hw: pointer obtained from ieee80211_alloc_hw()
diff --git a/net/mac80211/debugfs.c b/net/mac80211/debugfs.c
index 1a472e9d8cc90..7b28e2a893da9 100644
--- a/net/mac80211/debugfs.c
+++ b/net/mac80211/debugfs.c
@@ -285,17 +285,28 @@ static ssize_t aql_txq_limit_write(struct file *file,
 
 	guard(wiphy)(local->hw.wiphy);
 
+	spin_lock_bh(&local->active_txq_lock[ac]);
 	local->aql_txq_limit_low[ac] = q_limit_low;
 	local->aql_txq_limit_high[ac] = q_limit_high;
 
 	list_for_each_entry(sta, &local->sta_list, list) {
+		struct airtime_info *air_info = &sta->airtime[ac];
+
+		/* the driver's limits stay within the radio's */
+		if (air_info->aql_limit_drv) {
+			ieee80211_sta_apply_drv_aql_limits(local, air_info, ac);
+			continue;
+		}
+
 		/* If a sta has customized queue limits, keep it */
-		if (sta->airtime[ac].aql_limit_low == q_limit_low_old &&
-		    sta->airtime[ac].aql_limit_high == q_limit_high_old) {
-			sta->airtime[ac].aql_limit_low = q_limit_low;
-			sta->airtime[ac].aql_limit_high = q_limit_high;
+		if (!air_info->aql_limit_user &&
+		    air_info->aql_limit_low == q_limit_low_old &&
+		    air_info->aql_limit_high == q_limit_high_old) {
+			WRITE_ONCE(air_info->aql_limit_low, q_limit_low);
+			WRITE_ONCE(air_info->aql_limit_high, q_limit_high);
 		}
 	}
+	spin_unlock_bh(&local->active_txq_lock[ac]);
 
 	return count;
 }
diff --git a/net/mac80211/debugfs_sta.c b/net/mac80211/debugfs_sta.c
index 8d6b4a1bb8d66..5c4b39fe178c2 100644
--- a/net/mac80211/debugfs_sta.c
+++ b/net/mac80211/debugfs_sta.c
@@ -294,8 +294,12 @@ static ssize_t sta_aql_write(struct file *file, const char __user *userbuf,
 	if (ac >= IEEE80211_NUM_ACS)
 		return -EINVAL;
 
-	sta->airtime[ac].aql_limit_low = q_limit_l;
-	sta->airtime[ac].aql_limit_high = q_limit_h;
+	spin_lock_bh(&sta->local->active_txq_lock[ac]);
+	WRITE_ONCE(sta->airtime[ac].aql_limit_low, q_limit_l);
+	WRITE_ONCE(sta->airtime[ac].aql_limit_high, q_limit_h);
+	sta->airtime[ac].aql_limit_user = true;
+	sta->airtime[ac].aql_limit_drv = false;
+	spin_unlock_bh(&sta->local->active_txq_lock[ac]);
 
 	return count;
 }
diff --git a/net/mac80211/sta_info.c b/net/mac80211/sta_info.c
index e2ff3a242bb31..91c1ef0ded8f8 100644
--- a/net/mac80211/sta_info.c
+++ b/net/mac80211/sta_info.c
@@ -2625,6 +2625,43 @@ void ieee80211_sta_register_airtime(struct ieee80211_sta *pubsta, u8 tid,
 }
 EXPORT_SYMBOL(ieee80211_sta_register_airtime);
 
+/* the limits the driver asked for, within the radio's; under active_txq_lock */
+void ieee80211_sta_apply_drv_aql_limits(struct ieee80211_local *local,
+					struct airtime_info *air_info, u8 ac)
+{
+	u32 high = min(air_info->aql_drv_high, local->aql_txq_limit_high[ac]);
+	u32 low = min3(air_info->aql_drv_low, high,
+		       local->aql_txq_limit_low[ac]);
+
+	lockdep_assert_held(&local->active_txq_lock[ac]);
+
+	WRITE_ONCE(air_info->aql_limit_low, low);
+	WRITE_ONCE(air_info->aql_limit_high, high);
+}
+
+void ieee80211_sta_set_aql_limits(struct ieee80211_sta *pubsta, u8 ac,
+				  u32 low_us, u32 high_us)
+{
+	struct sta_info *sta = sta_from_pub(pubsta);
+	struct ieee80211_local *local = sta->local;
+	struct airtime_info *air_info;
+
+	if (WARN_ON_ONCE(ac >= IEEE80211_NUM_ACS || !high_us))
+		return;
+
+	air_info = &sta->airtime[ac];
+
+	spin_lock_bh(&local->active_txq_lock[ac]);
+	if (!air_info->aql_limit_user) {
+		air_info->aql_drv_low = low_us;
+		air_info->aql_drv_high = high_us;
+		air_info->aql_limit_drv = true;
+		ieee80211_sta_apply_drv_aql_limits(local, air_info, ac);
+	}
+	spin_unlock_bh(&local->active_txq_lock[ac]);
+}
+EXPORT_SYMBOL(ieee80211_sta_set_aql_limits);
+
 void __ieee80211_sta_recalc_aggregates(struct sta_info *sta, u16 active_links)
 {
 	bool first = true;
diff --git a/net/mac80211/sta_info.h b/net/mac80211/sta_info.h
index 5fda4771eee33..1e20b95e2ba49 100644
--- a/net/mac80211/sta_info.h
+++ b/net/mac80211/sta_info.h
@@ -147,8 +147,15 @@ struct airtime_info {
 	atomic_t aql_tx_pending; /* Estimated airtime for frames pending */
 	u32 aql_limit_low;
 	u32 aql_limit_high;
+	u32 aql_drv_low;
+	u32 aql_drv_high;
+	bool aql_limit_drv;
+	bool aql_limit_user;
 };
 
+void ieee80211_sta_apply_drv_aql_limits(struct ieee80211_local *local,
+					struct airtime_info *air_info, u8 ac);
+
 void ieee80211_sta_update_pending_airtime(struct ieee80211_local *local,
 					  struct sta_info *sta, u8 ac,
 					  u16 tx_airtime, bool tx_completed,
diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index cb9ecac25a9cf..671149eaca788 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -4329,13 +4329,13 @@ bool ieee80211_txq_airtime_check(struct ieee80211_hw *hw,
 
 	sta = sta_from_pub(txq->sta);
 	if (atomic_read(&sta->airtime[txq->ac].aql_tx_pending) <
-	    sta->airtime[txq->ac].aql_limit_low)
+	    READ_ONCE(sta->airtime[txq->ac].aql_limit_low))
 		return true;
 
 	if (atomic_read(&local->aql_total_pending_airtime) <
 	    local->aql_threshold &&
 	    atomic_read(&sta->airtime[txq->ac].aql_tx_pending) <
-	    sta->airtime[txq->ac].aql_limit_high)
+	    READ_ONCE(sta->airtime[txq->ac].aql_limit_high))
 		return true;
 
 	return false;
-- 
2.53.0

