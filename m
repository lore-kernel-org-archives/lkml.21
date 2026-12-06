Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598276;
	b=JxSY09Nwsm3s77W2i1IM6ld6nftkJcIu8INZVRHp3Q2tyrcyyJW5d9pWryOKNPT4WNe/
	 b2BOcTmOQMLej0GcHjI/N26VLUmUZ5rhWDzjuYXMh4ST6wInQqxmLm8oyw+nxkM4RHVS5
	 PNpfeu+zTE/4UEwbzujofdRitwqCskSNuV1ef94x2AJ9q0ML3BlQX96QKdh3Qg5xc4UXd
	 wa/a17mVnY95nBZLV+ueA1Li7Lj9i7Vguj5pMxnA2EpXn6Sk3SD5AKcDh1qWo2tcgMHN8
	 3zqUVQAgoJdGNamyZYB9SMYIDF8m6dOTSqQY+mKWInX+LiCnKH8PJUBee35g8H4Eo4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cG01X/EVm3hrIb5WQAw4OG6nUQExNWcwYlOdPJSSZeA=;
	b=JBzrCont61D7nfdggB99tIMO8UAWuHWsHJMog+I7Ieq8QXv7jeze6Q+EmebtgLQLCTn3
	 P7fDO/TeoC0SDj4+sT2DP+DV3jFtCHt+ogQ8lQy1v2X0ZuueRmHhRDrkm9zlFAgBe+/YK
	 Y7uKq5chwgKXfZJn9aL58ZTiL1EOlJkTJuPNEuxg8EerwTiZSj34FpOpXUqhbv7Y6bGp0
	 zYsPSC6xVPz7XzOalaJNfzLSsytUpl1laIH93zkppzkX/lq6gBkRe8LyR1A2rP4OuNVCX
	 MstzZt8rWroUOQ3oYBhn37jrCwOmlHVAZ5vVjzBTLk0MtvZmiwmGHmgE+Dgz7bB9LuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ji0TGjVU;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C571606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C571606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ji0TGjVU
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c516a574bffso426479566b.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598274; x=1797203074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cG01X/EVm3hrIb5WQAw4OG6nUQExNWcwYlOdPJSSZeA=;
        b=ji0TGjVUcjOKdsQwy8bNH01HgH5iZYiVbGXr7ku8l6G+FrBoU4xZjmDyWEvvfxATtU
         i6YZvp5zUrRlfZpg+0dL/Sr9jYq5mnsYqyJ1t/PazX0Q2O5d9jLjb/uGacLNCIqzD7yG
         ySD7gi9iyawnZ21kfEw3GgGTKc0bbqU06J5lj0GsbZa8d0qzm0NwPJZQYMVPX/QJ+EHM
         edw1DVswQLEgqNY0RJ5yEoeGpBX80USARov9mh9VX43AyhB+Yx460AYd2k95qhAtDHFh
         8TEqwD1vNyR33M4lBa1sdQgGoVMLUh3batDXFmgeaVxK799ti0zAK6r6kaMHzk0hUCbw
         WCvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598274; x=1797203074;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cG01X/EVm3hrIb5WQAw4OG6nUQExNWcwYlOdPJSSZeA=;
        b=vu2buaUepzeKj3MlzWUlR+bywft7RjkSPTnDL/Dh6X3tEw9DJzqgsF9Xgs4xCtb/lq
         51JyPbIhHD9xBleFgXBF3QVQO31lXaXm9QqVl8C8xm4GkouLncNVwKV5+xZo7Ody+xxc
         hyCHS7wRdpyS7QiGGIiepz8bGGkXdTb978W6hJhgso0oIXiFL4HspllpCKUdIkDRB6aN
         GFrzicObX0TRFKpeabEnCDXUrnV1dtK7iYKLaAWDj3CTPtz/PJrhvsQK1iVIcOEFYBaE
         nybTi7YgDgpMHmUPSzavPsEh1wEq37zlf/WkKVMBkJSdUAupMJq+28BZ2iIwI5OrewyB
         +rfQ==
X-Forwarded-Encrypted: i=1; AL+hErGYOpXGm0q7CNY30kIBqQthS2DxPW6z7p0f05fVmjucs29VgvWHLsGnE5rcK9udLaA2tc/9tWFYjxsYsP8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pVFWlDljwwX8KDd239X4F2WShPxfP41xwzEwU2BPbVkDp3i1+
	FS9fn+EqPYNZYU5uI+UxSN0orpQiCqEnrHd2LQap1zLjsSyG3SKUJ2MoK8dvv+Z6BQ==
X-Gm-Gg: AZFdTZekeSYUW0aa6FXy2PrfV3dNFIVbQsptscfkytZAD5yq0rdwa6jpN849zLI89zV
	+jPJzaEKyFegTK9H4eOiyBQNHDrTwn6IgENVG/HXzjVcay5dnpbFvAHPgEpokN5CpT/lSfx88Eq
	AZVNXmYU11GHwRZ5Gu0ra/DY6V/ytqvJgdi+XrAn3H6zRIxB8JDexmuO4STb2GdXh2v6wrSp3o+
	1NWIMWGOwDay0dn8QTFLJBOLRNS43pMnchOvyuX068/rRxk9x3k3b2msG/AMvcy8ZDAkQZcLFdl
	ykLrnZ/xvNeNsOk8a/Z1rt1HRJBRniyAp1o9zQ5FIdjFuQDnrkEijSR0PpQtNYkx33ErOBj+4Zu
	YU0AfnGCtmbid8n6FPosmMdRRgn/EdA0Wn3C1NSxlse7UgvnnbhTEG6ZB1nPfFLP1fm/K5/hMwV
	Cktr712olEox+2TDW4fHANqNPUFYP9INe5IPiKBwPHv50oj8bf75sqJxQC6BYvgCd85/d+g7dN5
	PCpszVAfoPtW2jVOSuHUprTOSWfij0F0QfLXJI70OnOdIWUTMyCd8Q/9OhVlq1y8ZDRKI1T5Llt
	jfzRsBOBAscfv+I3WtZl1UfP+WYb78Uglsj/sWEgha+WiuJSXTDxpy54Q2so19egh17MzqjU8EY
	pLwfROvQNNiBA2nyA3kUvDujvTnEELPmYQIqzMYylis4/jZQAl/gnhbLY233yEmeMJwBG9BUjzg
	mjhY33gFtFGOnOmczhN85tNr9DpcMxRYPu0cvWnMZkC0kYc2TbOPAurtYFWlJfI4fnblt2ksSWg
	NSIEpHykQ8lrLHeDVTAqWEAzK8kKUabNhJk2Fq6nIxrXZCiSeYoJVQ50rOku+DQiTCj2nUYFaCZ
	bSm3qz+iQrZQkEfAwOf02iMaMzSos98ar2vezDxvC7A=
X-Received: by 2002:a17:907:8e08:b0:c55:5db6:a65d with SMTP id a640c23a62f3a-c555db6a796mr91024166b.41.1796598274592;
        Sun, 06 Dec 2026 15:04:34 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b4013a8sm371375666b.56.2026.12.06.15.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:34 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ath11k@lists.infradead.org
Subject: [PATCH wireless-next] wifi: mac80211: let a restart supersede a running reconfig
Date: Mon,  7 Dec 2026 00:04:33 +0100
Message-ID: <20261206230433.619549-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

A driver whose firmware crashes again while ieee80211_reconfig() runs
calls ieee80211_restart_hw(), which stops the queues, sets in_reconfig
and queues restart_work again. The running reconfig carries on: driver
calls fail on the dead firmware, ieee80211_reconfig_stations() warns for
every station state it cannot restore, a failing ->start() or
->add_interface() makes mac80211 shut all interfaces down although a
restart is already queued, and the end of the reconfig clears
in_reconfig and wakes the queues that the new request stopped. Until
the queued restart_work runs, frames are transmitted to the dead
firmware, and ieee80211_rx_list() no longer drops received frames.

wlcore, for one, gets there: wl12xx_init_fw() sets its state back to on
when the reconfig adds the first interface again, a firmware error after
that queues its recovery work, and that work calls ieee80211_restart_hw()
holding only the driver's own mutex while the reconfig still runs.

Treat a reconfig as superseded when restart_work is pending again, and
document that a driver may request a restart this way. A failing
->start() or ->add_interface() then ends the reconfig without the
failure handling and without a warning; the interfaces rolled back after
a failing ->add_interface() are not warned about until the queued
restart adds them again. A station that cannot be restored is not warned
about either, and at its end the reconfig keeps in_reconfig set and the
queues stopped for the queued restart. ieee80211_restart_work() sets
in_reconfig and stops the queues itself as well, since a reconfig that
ends between the two steps of ieee80211_restart_hw() still clears what
the first step set. A resume keeps its failure handling, which also ends
the resume.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
I used Claude (Anthropic) to help write these patches.

 include/net/mac80211.h |  9 +++++++
 net/mac80211/main.c    | 10 ++++++++
 net/mac80211/util.c    | 56 +++++++++++++++++++++++++++++++++++-------
 3 files changed, 66 insertions(+), 9 deletions(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index f768ef9184eba..30f4aa13f9869 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -5421,6 +5421,15 @@ void ieee80211_free_hw(struct ieee80211_hw *hw);
  * calling the ->start() operation. The driver will need to reset all
  * internal state that it has prior to calling this function.
  *
+ * The driver may also call this function while mac80211 reconfigures the
+ * device for an earlier restart, for example from an operation of that
+ * restart that found the hardware gone again. That reconfiguration is
+ * then superseded: a failing ->start() or ->add_interface() ends it
+ * without shutting the interfaces down and without a warning, a station
+ * that cannot be restored is not warned about, the queues stay stopped
+ * when it ends, and mac80211 starts over with the ->start() operation of
+ * the new restart. This does not apply to the reconfiguration on resume.
+ *
  * @hw: the hardware to restart
  */
 void ieee80211_restart_hw(struct ieee80211_hw *hw);
diff --git a/net/mac80211/main.c b/net/mac80211/main.c
index e03c2dbf4fb84..24bcc08a32272 100644
--- a/net/mac80211/main.c
+++ b/net/mac80211/main.c
@@ -483,6 +483,16 @@ static void ieee80211_restart_work(struct work_struct *work)
 	rtnl_lock();
 	/* we might do interface manipulations, so need both */
 	wiphy_lock(local->hw.wiphy);
+
+	/*
+	 * ieee80211_restart_hw() set these, but a reconfig that ended after
+	 * it ran and before it queued this work cleared them again.
+	 */
+	ieee80211_stop_queues_by_reason(&local->hw, IEEE80211_MAX_QUEUE_MAP,
+					IEEE80211_QUEUE_STOP_REASON_SUSPEND,
+					false);
+	local->in_reconfig = true;
+
 	wiphy_work_flush(local->hw.wiphy, NULL);
 
 	WARN(test_bit(SCAN_HW_SCANNING, &local->scanning),
diff --git a/net/mac80211/util.c b/net/mac80211/util.c
index 155c4b66cfac1..070299fb50230 100644
--- a/net/mac80211/util.c
+++ b/net/mac80211/util.c
@@ -1747,6 +1747,16 @@ static void ieee80211_assign_chanctx(struct ieee80211_local *local,
 	}
 }
 
+/*
+ * The driver requested another restart while this reconfig ran, see
+ * ieee80211_restart_hw(): its calls may fail, and the queued restart_work
+ * reconfigures the device again.
+ */
+static bool ieee80211_reconfig_superseded(struct ieee80211_local *local)
+{
+	return work_pending(&local->restart_work);
+}
+
 static void ieee80211_reconfig_stations(struct ieee80211_sub_if_data *sdata)
 {
 	struct ieee80211_local *local = sdata->local;
@@ -1757,14 +1767,17 @@ static void ieee80211_reconfig_stations(struct ieee80211_sub_if_data *sdata)
 	/* add STAs back */
 	list_for_each_entry(sta, &local->sta_list, list) {
 		enum ieee80211_sta_state state;
+		int err;
 
 		if (!sta->uploaded || sta->sdata != sdata)
 			continue;
 
 		for (state = IEEE80211_STA_NOTEXIST;
-		     state < sta->sta_state; state++)
-			WARN_ON(drv_sta_state(local, sta->sdata, sta, state,
-					      state + 1));
+		     state < sta->sta_state; state++) {
+			err = drv_sta_state(local, sta->sdata, sta, state,
+					    state + 1);
+			WARN_ON(err && !ieee80211_reconfig_superseded(local));
+		}
 	}
 }
 
@@ -1916,6 +1929,7 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 	bool sched_scan_stopped = false;
 	bool suspended = local->suspended;
 	bool in_reconfig = false;
+	bool superseded;
 
 	lockdep_assert_wiphy(local->hw.wiphy);
 
@@ -1973,6 +1987,8 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 	 * the error.
 	 */
 	res = drv_start(local);
+	if (res && !suspended && ieee80211_reconfig_superseded(local))
+		return 0;
 	if (res) {
 		if (suspended)
 			WARN(1, "Hardware became unavailable upon resume. This could be a software issue prior to suspend or a hardware issue.\n");
@@ -2013,7 +2029,8 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 		/* in HW restart it exists already */
 		WARN_ON(local->resuming);
 		res = drv_add_interface(local, sdata);
-		if (WARN_ON(res)) {
+		if (res) {
+			WARN_ON(!ieee80211_reconfig_superseded(local));
 			RCU_INIT_POINTER(local->monitor_sdata, NULL);
 			synchronize_net();
 			kfree(sdata);
@@ -2030,8 +2047,10 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 		if (sdata->vif.type != NL80211_IFTYPE_AP_VLAN &&
 		    ieee80211_sdata_running(sdata)) {
 			res = drv_add_interface(local, sdata);
-			if (WARN_ON(res))
+			if (res) {
+				WARN_ON(!ieee80211_reconfig_superseded(local));
 				break;
+			}
 		}
 	}
 
@@ -2050,10 +2069,22 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 			    ieee80211_sdata_running(sdata))
 				drv_remove_interface(local, sdata);
 		}
+		/*
+		 * The interfaces rolled back are no longer in the driver, the
+		 * others are as after a restart request; operations on them
+		 * until the queued restart runs must not warn.
+		 */
+		if (!suspended && ieee80211_reconfig_superseded(local)) {
+			local->reconfig_failure = true;
+			return 0;
+		}
 		ieee80211_handle_reconfig_failure(local);
 		return res;
 	}
 
+	/* all running interfaces are in the driver again */
+	local->reconfig_failure = false;
+
 	/* add channel contexts */
 	list_for_each_entry(ctx, &local->chanctx_list, list)
 		if (ctx->replace_state != IEEE80211_CHANCTX_REPLACES_OTHER)
@@ -2349,7 +2380,13 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 	if (local->open_count && (!suspended || reconfig_due_to_wowlan))
 		drv_reconfig_complete(local, IEEE80211_RECONFIG_TYPE_RESTART);
 
-	if (local->in_reconfig) {
+	/*
+	 * A restart requested meanwhile stopped the queues and needs RX kept
+	 * off until its own reconfig has run.
+	 */
+	superseded = ieee80211_reconfig_superseded(local);
+
+	if (local->in_reconfig && !superseded) {
 		in_reconfig = local->in_reconfig;
 		local->in_reconfig = false;
 		barrier();
@@ -2363,9 +2400,10 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 		}
 	}
 
-	ieee80211_wake_queues_by_reason(hw, IEEE80211_MAX_QUEUE_MAP,
-					IEEE80211_QUEUE_STOP_REASON_SUSPEND,
-					false);
+	if (!superseded)
+		ieee80211_wake_queues_by_reason(hw, IEEE80211_MAX_QUEUE_MAP,
+						IEEE80211_QUEUE_STOP_REASON_SUSPEND,
+						false);
 
 	if (in_reconfig) {
 		list_for_each_entry(sdata, &local->interfaces, list) {

base-commit: 59b2054f5e1d7f845a07df1504977a05a0c34e8a
-- 
2.53.0
