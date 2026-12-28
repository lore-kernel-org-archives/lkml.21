Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465201;
	b=Cs9c/X3TWDSEqbhDOQz/oOKOv7tid0xY3Gb+o+G9ka0vAHvq5z4Pg2Ifj0DkWo+aQdIJ
	 5yqUB7IlI89VY6j1JeiCJtFl+TXzFOqR4sIPUiGlOTwVwDcNEbqziJjV232oUBCLLY5FB
	 Q5ZTfDestna9ARRrReft56c1dumwPZrZs2V4XtJ1ctlSXhHPN/dN4LvNnf10Z5gYHU0lF
	 cYb50XnTq04fcHcdDvyauWUbYbP+OJZSeRToEmjdLZJwyyEr7MrAiqAvxgYcXo7s+MPbM
	 0j4XJUuOyImfoG6ofYJryTJt3MKpKoP7Y218SoDA7+pUyQeZwaq+CF7t3u366Hq6E0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jw7v9RghUj7vOFd/adYiJCfvHLOZWgbIPaNXhIaWEVw=;
	b=CYusf49nA+wYPabL6SIDi8u5Cq5ZoJ4fgikMY8U5XrCv2iyqcEwxwqGWHVSTr2hxOdCs
	 N4PAs/fpiuLgPYvnru19BlfLv5ci8G6CYmjLAy+CIHzlOefWC/JMqGmrdZLt8ZPz6ZUhv
	 PhbyMRgu1H4sIMKz1K77Y8V5cKzvIjtqC8BWRNSxrtToBfKSEpl+JVtZzCpjekRbglbkN
	 mUG6nQBcyPF8yDbH/pjZPCur91xLpc1sczGK7UfimbuRSKv7o3l7xpxRRKetzSH8RwYR6
	 Z6u4682kqs16doEsqms8IbdQ7Yq/qs+I5mbYjOOUjVQmv/HHTEB/5VvccmgyuGhpJ3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=tuYvsGju;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D51D606A68B
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:40:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D51D606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=tuYvsGju
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6d0388e5a53so8411535a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798465199; x=1799069999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jw7v9RghUj7vOFd/adYiJCfvHLOZWgbIPaNXhIaWEVw=;
        b=tuYvsGjuWm5NqwNZ7FxOH3ZFac7arlgN9xnneE/UQz1Xs/f3kEnidrnssFmF5smfTl
         X87IWlxPiXpVupuFxrovJC4eev/iH/VHC2NSoQ61rg+NI3LHvn9qTEzPEutebVculQHP
         ZzZmTFcwWOBgl2NP61WNiP7CfKV6NC0Dz+a0rBMlRqKDtw5zkCrRI4ZhcHGRGaR+eZCS
         f5SA+E7o5rLB3zKtBzHPNr0SFpE+9/feahpPrM4QuqgJeMj/LcnAKA8fVYVYowv2bzU+
         WrvudsmyJbUHXxKgjhTmLzss0tll56Ip+d4N6AmSFnWsdllUFYFxO1Uo+aX8gE9wggxL
         ffvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465199; x=1799069999;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jw7v9RghUj7vOFd/adYiJCfvHLOZWgbIPaNXhIaWEVw=;
        b=JPBzjPQV3cocERgJZpXhYBBfKGak0unFhejkr+GL6pxQINsbKVwV+HJ7pukcWpCHjg
         OJWNXwcrR3+eOQI6cF4CB6HQ0E5TIsctlwf7G/z3MiYPbad/BkptCrmDrFizZTCEmoCG
         WeMYoANn8hrkHBw4OHoqZL69xAoJyGsgPGkyUXMXN7fw+k9dPggd427h7BoDyfHlhmJu
         RJyK57AOMBjwdvf+/odZymVDLp8YbVyTBA4Ggh6z9ENnQLpyM4Z57FCHBaHK29c0TNp/
         3SVSCSitFk3nDv+FBR12yTkPE4SQJWRmEvoM0R49USZ9hIFN52AXbaTbhgj0gFnZAoR3
         b/Eg==
X-Forwarded-Encrypted: i=1; AL+hErE9AbjEMK/AyP9gCmXI90gp3TM7FuhyJFHrQDSbLqVwSGq7PZ9M3DkOPrrHb56QlumGXFXfKsZyPuNsW9s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHghdtTzmFO6KH3yN5lMYgQ4dcn+qzwnZ00HcDw6zDfTjgvp0xs
	kfTeBlm50Hl7i2Ebohx0WZ+Ha5e2AXJZgt4cSru2dzF+N8hdyQ5je0WBw3mw1XKk0w==
X-Gm-Gg: AZFdTZfXBqU/9esHUEbv7rt3thj2jSo5auZHkLdfewygCJ9fh9NOwJxs0M/jSTCWcLJ
	SGUJh7BtR8XnH2blM4S9bww+IgjY1t7QxT+X9EfuX7lKybKU3lDi0HhDro66gpIYonar+wwJor0
	NZUfB8C/fDk10//g6xH38sbKrHSurXpR/R4oDjDTrDi6bjE+2FDXxGjMr1NjHkBtxUnL+umQJYf
	fMyidYJOR3bxO30fYiRCMz5UuUyvQdZ9WKkF86qJxvVL5gwCp7cnCpnG3iTnyaMyKfAYrmRRJUQ
	DxDhBKT1GJbp6xkD/Ld4WofkPez9FoqIwK4dqGXO6XwC3SudfiUjePoCWfc2YH8eYKpfV47MEVX
	TiE9ppP4thehcEucyN6x5vez02obsYrTpMkKQvRW+RnpgnQGAldEtHHu68Srm5opuS6nOO9FLnd
	AW4fxVTWHRq2A3Ey4fKXsrUgNYv/cViXOLPHDpELGOBo+vPl+ZmrHj796L7kOugjbRpPB+D9uvz
	b9MFjQEE/g88WYjVczDf0qyQaxOG3AEuizcFPz6BJY2ASF2PcdTr20eIvNFcyc86CIOkUJpo10+
	bymJhqM8gV/j4Aw7eozGVM90xRET9vUb/AOOBsZBN2WArXB99JTOEg+/sfiPTAPe3f1C7Poi3lq
	LeSVVHprltGsLK7XG+q5VM8oOVBY9AHUZe7yXrtm2juJAQ/qO7wdmmCY/fnYwXjFgA9FnzlxTWH
	dqqrqHV4/H0nOG54MdD3tGi8ViMvRx3noQAh1zrUv18JSAK0ZTraCqFimg7Gk0OCXjmvTLRyM3s
	6pOO8zuO+PLF0+sOz71QJlIhLBmcGBxuFZnSWmufaG1ciF9vcrBOwltIrdLQ0SCBU25VKLXUMrQ
	kBmskjrGfms+AIOmph72Rbvp+o7bm2Vzk1Fu9Qhak+6UlaWNKw7lwGvpMvrSd4A=
X-Received: by 2002:a05:6402:270e:b0:6cf:2d47:587 with SMTP id 4fb4d7f45d1cf-6d2fed382a4mr10607657a12.15.1798465199547;
        Mon, 28 Dec 2026 05:39:59 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2bf3afd00sm6115023a12.4.2026.12.28.05.39.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:39:58 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Benjamin Berg <benjamin.berg@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Ben Greear <greearb@candelatech.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v2 2/2] wifi: mac80211: fix debugfs use-after-free after interface removal
Date: Mon, 28 Dec 2026 14:39:51 +0100
Message-ID: <b995d4c4db66baf7cee2a124c4c988a9edac030a.1798465182.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798465182.git.julius@bairaktaris.de>
References: <cover.1798465182.git.julius@bairaktaris.de>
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

drv_remove_interface() recreates the debugfs directory of the interface
to get rid of the driver's files. The links, stations and default keys
have entries in there too, and mac80211 keeps its pointers to them. If
the interface is only removed for suspend, or because a restart failed,
they still exist, and removing one of them later removes its freed
directory again, e.g. for a link of an AP MLD after resume:

 BUG: KASAN: slab-use-after-free in _raw_spin_lock+0x2c/0x40
 Call Trace:
  debugfs_remove+0x3f/0x60
  ieee80211_link_debugfs_remove+0x99/0x160
  ieee80211_vif_update_links+0x103a/0x2280
  ieee80211_vif_set_links+0x8e/0x110
  cfg80211_remove_link+0x146/0x4f0

Clear the pointers when the directory is removed, and add the link
directories and the default key symlinks again. A station has no
directory until it reconnects, don't warn about that. An MLD doesn't use
deflink, so don't add debugfs files for it when an MLD is added to the
driver again on resume.

Fixes: 0a3d898ee9a8 ("wifi: mac80211: add/remove driver debugfs entries as appropriate")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/mac80211/debugfs_netdev.c | 41 +++++++++++++++++++++++++++++++----
 net/mac80211/debugfs_sta.c    |  4 ++--
 net/mac80211/driver-ops.c     |  5 +++--
 3 files changed, 42 insertions(+), 8 deletions(-)

diff --git a/net/mac80211/debugfs_netdev.c b/net/mac80211/debugfs_netdev.c
index 81d18ab835435..a309ee9eeccc2 100644
--- a/net/mac80211/debugfs_netdev.c
+++ b/net/mac80211/debugfs_netdev.c
@@ -21,6 +21,7 @@
 #include "rate.h"
 #include "debugfs.h"
 #include "debugfs_netdev.h"
+#include "debugfs_key.h"
 #include "driver-ops.h"
 
 struct ieee80211_if_read_sdata_data {
@@ -1012,23 +1013,48 @@ static void ieee80211_debugfs_add_netdev(struct ieee80211_sub_if_data *sdata,
 	sprintf(buf, "netdev:%s", sdata->name);
 	sdata->vif.debugfs_dir = debugfs_create_dir(buf,
 		sdata->local->hw.wiphy->debugfsdir);
-	/* deflink also has this */
-	sdata->deflink.debugfs_dir = sdata->vif.debugfs_dir;
 	sdata->debugfs.subdir_stations = debugfs_create_dir("stations",
 							sdata->vif.debugfs_dir);
 	add_files(sdata);
-	if (!mld_vif)
+	if (!mld_vif) {
+		/* deflink also has this */
+		sdata->deflink.debugfs_dir = sdata->vif.debugfs_dir;
 		add_link_files(&sdata->deflink, sdata->vif.debugfs_dir);
+	}
 }
 
 void ieee80211_debugfs_remove_netdev(struct ieee80211_sub_if_data *sdata)
 {
+	struct ieee80211_link_data *link;
+	struct link_sta_info *link_sta;
+	struct sta_info *sta;
+
 	if (!sdata->vif.debugfs_dir)
 		return;
 
+	/* these are all below vif.debugfs_dir */
+	sdata->deflink.debugfs_dir = NULL;
+	for_each_link_data(sdata, link)
+		link->debugfs_dir = NULL;
+
+	list_for_each_entry(sta, &sdata->local->sta_list, list) {
+		/* it doesn't follow a station that moves to a VLAN */
+		if (IS_ERR_OR_NULL(sta->debugfs_dir) ||
+		    sta->debugfs_dir->d_parent != sdata->debugfs.subdir_stations)
+			continue;
+
+		for (int i = 0; i < ARRAY_SIZE(sta->link); i++) {
+			link_sta = wiphy_dereference(sdata->local->hw.wiphy,
+						     sta->link[i]);
+			if (link_sta)
+				link_sta->debugfs_dir = NULL;
+		}
+		sta->debugfs_dir = NULL;
+	}
+
 	debugfs_remove_recursive(sdata->vif.debugfs_dir);
 	sdata->vif.debugfs_dir = NULL;
-	sdata->debugfs.subdir_stations = NULL;
+	memset(&sdata->debugfs, 0, sizeof(sdata->debugfs));
 }
 
 void ieee80211_debugfs_rename_netdev(struct ieee80211_sub_if_data *sdata)
@@ -1045,8 +1071,15 @@ void ieee80211_debugfs_rename_netdev(struct ieee80211_sub_if_data *sdata)
 void ieee80211_debugfs_recreate_netdev(struct ieee80211_sub_if_data *sdata,
 				       bool mld_vif)
 {
+	struct ieee80211_link_data *link;
+
 	ieee80211_debugfs_remove_netdev(sdata);
 	ieee80211_debugfs_add_netdev(sdata, mld_vif);
+	ieee80211_debugfs_key_update_default(sdata);
+
+	for_each_link_data(sdata, link)
+		if (link != &sdata->deflink)
+			ieee80211_link_debugfs_add(link);
 
 	if (sdata->flags & IEEE80211_SDATA_IN_DRIVER) {
 		drv_vif_add_debugfs(sdata->local, sdata);
diff --git a/net/mac80211/debugfs_sta.c b/net/mac80211/debugfs_sta.c
index 8d6b4a1bb8d66..bf89b077a2fcf 100644
--- a/net/mac80211/debugfs_sta.c
+++ b/net/mac80211/debugfs_sta.c
@@ -1328,7 +1328,7 @@ void ieee80211_sta_debugfs_remove(struct sta_info *sta)
 
 void ieee80211_link_sta_debugfs_add(struct link_sta_info *link_sta)
 {
-	if (WARN_ON(!link_sta->sta->debugfs_dir))
+	if (!link_sta->sta->debugfs_dir)
 		return;
 
 	/* For non-MLO, leave the files in the main directory. */
@@ -1379,7 +1379,7 @@ void ieee80211_link_sta_debugfs_remove(struct link_sta_info *link_sta)
 
 void ieee80211_link_sta_debugfs_drv_add(struct link_sta_info *link_sta)
 {
-	if (WARN_ON(!link_sta->debugfs_dir))
+	if (!link_sta->debugfs_dir)
 		return;
 
 	drv_link_sta_add_debugfs(link_sta->sta->local, link_sta->sta->sdata,
diff --git a/net/mac80211/driver-ops.c b/net/mac80211/driver-ops.c
index f810df400f6b3..573928efb4e9a 100644
--- a/net/mac80211/driver-ops.c
+++ b/net/mac80211/driver-ops.c
@@ -80,8 +80,9 @@ int drv_add_interface(struct ieee80211_local *local,
 		sdata->flags |= IEEE80211_SDATA_IN_DRIVER;
 
 		drv_vif_add_debugfs(local, sdata);
-		/* initially vif is not MLD */
-		ieee80211_link_debugfs_drv_add(&sdata->deflink);
+		/* initially vif is not MLD, but it can be on resume */
+		if (!sdata->vif.valid_links)
+			ieee80211_link_debugfs_drv_add(&sdata->deflink);
 	}
 
 	return 0;
-- 
2.53.0

