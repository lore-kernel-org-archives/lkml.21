Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979981;
	b=jQaNzy82pKylAPrJ6wJ7Cyq5g7I1zzKDr6+Ie1hCdX6zyDYSzuCkqDlLqbe81H3J8i/O
	 d53DJOal6GoFP/NA7LitN21XU6scSOJqCABqoFhsXHaLkOzrt+Ib/JwS00AzTll51UzMR
	 HDoluZ6sPFaigJdfNEJTGUHPQe4DrJTSO+h16hH6tlz3JUumNjnNFZu5hxiW58Br3nDEy
	 GfDh7U7vFH3FYGk5ag6vgIgJzQ4aoER4suN2ON5XE/07lpWxPibahOtcVHOvHCrDjvZxO
	 u03gxB2iziaVhc+kngeVI6Uf0LFWoaQ2WLor7lgQXOZRKPWO5ABIJkZnoijTQPkuVCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ntPTmhlpMAeowqByJeoGCBGcB2cNllOlVeHABnvlMck=;
	b=zNYd8w/DVAO9dp3HLVVm2kyAYDOZDur6Za7LEvgxNIHODikqLeEZX9dgcRCPQdvGaN8n
	 JfysYPzPvgsYA4F6WMaScnZZjhB04gyustISwkIpGDWXhk3kJosID6UYyq0TQqDsIRU5u
	 ynDOROKuyST0HSluzKFrmbC314/S6pGjHEaL+5YJfrSyNE1sZszXjgYqhzB5n2xjFNB69
	 ikUIpuWqhwarqdFp3/Y09nbLDT1va0cvLr6ZUj0tzGMI6kXbBD0+scDX1lZzSibD2wTbN
	 6u14fc9Qkyx634nse2IZsUMoIaBqYc9Rhp3SdNgiZAs0gIgGpcA6e8cycu0Dga8IQDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=U+QjAywq;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580FD606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 580FD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=U+QjAywq
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso1288042a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797979978; x=1798584778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ntPTmhlpMAeowqByJeoGCBGcB2cNllOlVeHABnvlMck=;
        b=U+QjAywqzWgdHmBgowLs0aO8l9y9ZeKbdK8RlrPXk471IT8o6bvu+HC6iA0Obq5LVZ
         fgqljwHeq/Rv6EAMjYNeJt49HN+VuNRXrGU+L9wJenflCuRt2p7ARX1Xa0xh2MdaM/2A
         05eJ+EET4Nn02aJHNSH1bJV1FZBQJNO3FkKH5GKnBxMh4gGIVLlr5AcTA8dJL4z4lyEg
         UhUZoZaMnD1afzDW/6igvlxDPrPWcY0ZI9VAOReW7S/6D02QQZmLXNbhj6mAElcDb5Jw
         jjDzwJwhDjpcYq9l2bXSoRTntyX19k1tqQutT+aj2/CDPvhoKgQmbDo+WlpGcFGhkiGu
         bhkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797979978; x=1798584778;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ntPTmhlpMAeowqByJeoGCBGcB2cNllOlVeHABnvlMck=;
        b=m5U9imkMBDF8JM1a35EiZdANjTL4efUghBKddYOvqCZnl09sxESooLDK3NFMX+Z/+p
         7wWmFUUwh6YqxHmoy5I1/ZAwEs4uX2L7xVOn16vGoBLGEOPmdnsvcFwQ02hMP5Wckn4b
         RK6pyn0xdo1j5ja/Jgo6GDkDQc8BAYFyLKDBbJ/6h6i8UF3SdfozhR+ShjSgig7VQHQw
         TntGJsyxRSUVx5T28EG6LdGQpk80vXsW2nemymJvFiC1CEKsBPctGw5wUqKs5lpb74CQ
         DdJ+uKO0Xuyc2d4i02kRuX44IcF18MneR4xBGrnOCDgYkysJorDZmcNmu6nCw7X6gOCT
         IUdg==
X-Forwarded-Encrypted: i=1; AL+hErGavWPz8Dc6pzuLcMdPAUbL3Aynm87LcJ08bX8Q8wd37G5YoLs0O+aRzCX2xDAtLnneTZkv4E+CFjYkqtM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+id3j6TNEKw3c1kx1mQdbZBKQqaWa/5H23ZdsqMXS1BEK0poY
	jay0vCaLnFDQ6OeW2Cv7KllMZAS0/271IK64Nnv6ngZy8YlqdbEm9XUseZNK7sA8fQ==
X-Gm-Gg: AZFdTZffUx7VNvbYP2QQ1uRmQVJwmj9+IOHx4UCSCp85IwEfz5ZQ8UVhxuHW0C3mF1Y
	s+H/3B8JBfKkXbL6a9lxlsSjGEcYR0KHUncsZGUTrsKWegBiYU8XKPSSXD+uyXA0WWHifeX7+Ab
	MYmKRHGNaoz/TJ577NTYVPYV2KhO7hgMyqHZbDphVucvF5vXIQVucNbq7aE8DywlZq+Us0mJwMI
	BmLxLmA6InE2ozoKDABXuasI9MGpr8maN+EqI65dVbswnc8cRR3mMT8vhbw4OT8QOSUbSAFBMkF
	Kx36WdpPCHCz0ypliZn1s0RT7Dm8a0ujHlW7YxgOTTOWnX+aUeGQaGX1ZuhAh10NiDMARZgTA4n
	3hunp2NoNglOGBkSFGhLHbxIT3py+M/tru3EXqlnKFm9+xKj8t+/wV0adSJe1VlIdyabWRwRjiJ
	b71GQqvnIfBXD/vGpDS+Juy+nCfzvh0UWS1XGaPIpvbziwJoFaGDHkQJqDZnLBCrY4R5k4g/0Nf
	IU55hqaYxEhttmUU/sxwHgtgiWw0zoFWYJr76VzJtXyo6WUfh6x8gFnIcnQddxz/tkuv63irtKR
	rECsJglU35rPisrv2clwJPP7I6wRDqdwXF6ES4dcM1KylFW2mjistJvoR46SCUOPcMzb/RO3v7X
	yRvP7uIoUcq2KKY1j1xfbwbPA/aA42GldOOINP3cWkSeNavkoNjjpIy9e/5+BpDbJUiumelc8ar
	dTz0Fh7gZFPP/nyqhfqPfUkDfuufvamb/Ei2tkcnm9PvE0JlwE8fQZULdn5udcloUAV86Yy1Z9W
	kqee7v7x5LM6k/RGsJa8EgfisN5e39Zd7i+ddKlRw2jDj5h48BkNihMyTps244Wos3lgVqfZSY7
	+Ad0pQZ/Fn7WtuEBtmWC44oN5Omgf3E=
X-Received: by 2002:a05:6402:4504:b0:6d3:46bb:719a with SMTP id 4fb4d7f45d1cf-6d346cab9c0mr1971076a12.41.1797979978592;
        Tue, 22 Dec 2026 14:52:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d36e358512sm796509a12.13.2026.12.22.14.52.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:52:57 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: "John W . Linville" <linville@tuxdriver.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ath11k@lists.infradead.org
Subject: [PATCH wireless-next v2] wifi: mac80211: fix a restart requested during a reconfig
Date: Tue, 22 Dec 2026 23:52:56 +0100
Message-ID: <20261222225256.1828950-1-julius@bairaktaris.de>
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

A driver can call ieee80211_restart_hw() while ieee80211_reconfig() is
still running, e.g. mt7996 does when an MCU command times out. When the
running reconfig then finishes, it clears in_reconfig and wakes the
queues, so the second restart runs with TX and RX enabled. And if
->add_interface() fails in the first one, all interfaces are shut down
even though another restart is already queued.

Set in_reconfig and stop the queues in ieee80211_restart_work() as well,
under the wiphy lock, and end a reconfig early when another restart is
queued. A request that comes in just before the reconfig finishes can
still have the queues woken until ieee80211_restart_work() runs, but
that is no different from the time before the driver notices a crash.

Fixes: f2753ddbadb0 ("mac80211: add hardware restart function")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
I used Claude (Anthropic) to help write these patches.

Tested with mac80211_hwsim changed to request a restart from inside a
reconfig and to fail from there on, with KASAN and lockdep, 3 runs each:
without the patch the AP goes down when ->add_interface() fails, and 74
to 104 frames of a flood ping are given to the driver during the second
restart. With it the AP stays up and there are none.

v2:
 - rewritten and smaller: return early instead of going on with the
   warnings disabled
 - handle a failing ->start() like any other, local->started was wrong
   otherwise (Sashiko)
 - don't call ->reconfig_complete() if there's another restart (Sashiko)
 - never return early in resume (Sashiko)
 - return before IBSS and NAN are configured, that still warned
   (Sashiko)
 - return before the virtual monitor is freed, which leaked its channel
   context (Sashiko)
 - return before interfaces are rolled back, which broke the debugfs
   directories of MLD links (Sashiko)
 - return before an MLO station is reduced to one active link, the
   others could stay off (Sashiko)
 - not changed: a crash while channel contexts or stations are added can
   still warn, and in the second case leave an MLO station with one
   active link
 - say in the commit message that the queues can be woken for a short
   time (Sashiko)
 - drop the kernel-doc, add Fixes
v1: https://lore.kernel.org/r/20261206230433.619549-1-julius@bairaktaris.de

 net/mac80211/main.c |  7 +++++++
 net/mac80211/util.c | 18 ++++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/net/mac80211/main.c b/net/mac80211/main.c
index e03c2dbf4fb84..cdf51b5a5e065 100644
--- a/net/mac80211/main.c
+++ b/net/mac80211/main.c
@@ -483,6 +483,13 @@ static void ieee80211_restart_work(struct work_struct *work)
 	rtnl_lock();
 	/* we might do interface manipulations, so need both */
 	wiphy_lock(local->hw.wiphy);
+
+	/* an earlier reconfig may have undone this since the request */
+	ieee80211_stop_queues_by_reason(&local->hw, IEEE80211_MAX_QUEUE_MAP,
+					IEEE80211_QUEUE_STOP_REASON_SUSPEND,
+					false);
+	local->in_reconfig = true;
+
 	wiphy_work_flush(local->hw.wiphy, NULL);
 
 	WARN(test_bit(SCAN_HW_SCANNING, &local->scanning),
diff --git a/net/mac80211/util.c b/net/mac80211/util.c
index c8c9ee63c1103..3ba1e705e37d2 100644
--- a/net/mac80211/util.c
+++ b/net/mac80211/util.c
@@ -1927,6 +1927,13 @@ static void ieee80211_reconfig_ap_links(struct ieee80211_local *local,
 	}
 }
 
+/* restart_work is queued again and will redo a reconfig that is not a resume */
+static bool ieee80211_reconfig_superseded(struct ieee80211_local *local,
+					  bool suspended)
+{
+	return !suspended && work_pending(&local->restart_work);
+}
+
 int ieee80211_reconfig(struct ieee80211_local *local)
 {
 	struct ieee80211_hw *hw = &local->hw;
@@ -2037,6 +2044,8 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 		/* in HW restart it exists already */
 		WARN_ON(local->resuming);
 		res = drv_add_interface(local, sdata);
+		if (res && ieee80211_reconfig_superseded(local, suspended))
+			return 0;
 		if (WARN_ON(res)) {
 			RCU_INIT_POINTER(local->monitor_sdata, NULL);
 			synchronize_net();
@@ -2054,6 +2063,9 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 		if (sdata->vif.type != NL80211_IFTYPE_AP_VLAN &&
 		    ieee80211_sdata_running(sdata)) {
 			res = drv_add_interface(local, sdata);
+			if (res &&
+			    ieee80211_reconfig_superseded(local, suspended))
+				return 0;
 			if (WARN_ON(res))
 				break;
 		}
@@ -2096,6 +2108,9 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 
 	ieee80211_configure_filter(local);
 
+	if (ieee80211_reconfig_superseded(local, suspended))
+		return 0;
+
 	/* Finally also reconfigure all the BSS information */
 	list_for_each_entry(sdata, &local->interfaces, list) {
 		/* common change flags for all interface types - link only */
@@ -2366,6 +2381,9 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 		}
 	}
 
+	if (ieee80211_reconfig_superseded(local, suspended))
+		return 0;
+
 	/*
 	 * If this is for hw restart things are still running.
 	 * We may want to change that later, however.

base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
-- 
2.53.0

