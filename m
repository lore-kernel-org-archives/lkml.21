Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979987;
	b=cKS1HOze7CFH0+gLvMVZkedj1mw4OcoChSJF3cKAbz27o72XQ68UUAmpI/LXw77lUYk1
	 F7hoUvEBOygldoQkPi73+D2VO30baOlnfUdF91bzdsdUfK+B3jqdXgKl1ImQdl7RqS+ir
	 Xp0Pse7ZYBDW+vyYkLmrAdcE2L5PFSS2drMufe8Cnk0Sub8nLc4JS2yPMr+74geD6c3+d
	 ijZCVX7nTwusQF57VG/M5jdBTdKNKvcOcrsm5flTm5aqvSX0Og9vO96g8R8/wRfSmVVou
	 SaWnwZG5bmTzGcNTFAk5Hr9D1Yfy45Me9k2F4YFSnJPBDWaW4WUm71+Qu3/PrK2tyrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J63VKKHr5ObEC9W75VCvhFV5U82usPf8nGe5+1Xbl1U=;
	b=jE3r/VdVXQVy0V3p18qjZqHdHa5h+BQZ0VwY/vWASGlgjfbdKfKw3j2/BXITp5hzXGN6
	 g7yRT3ariH1fX0QFipmc9aXQnVUQ2/ohLE4+M5N5BYNtfOzO+fzbUidDG6sosIpZTJvWv
	 441dqJlUD+F0898YA3TTV5MRw8Vb/OHwWZyHdGUNRDURzDhpbfcwVpuRwSP9NIT6z4sqL
	 qCWlcLNo0XDcUabj79pCiybYDU8g6EuXuPpV8AjzJmHKZZKTDH3UrmyyjKQofd694KuyC
	 KKdJgOR1XwPtnaPuIMmgzAOCDueRGH4u/ZowDVgdeYmnPF7nrDuoAWyDNlbMP9YaUbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=I0yNkSNh;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7DFB606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7DFB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=I0yNkSNh
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c566b9e2899so212053766b.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797979985; x=1798584785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=J63VKKHr5ObEC9W75VCvhFV5U82usPf8nGe5+1Xbl1U=;
        b=I0yNkSNhqv0L6cupyn6rOgMp6Mmd28ctLfxeda0SyvEruGkCp7OZLecm68+07vFFHc
         4lamwHmm+V+/3A6U8nlquccttUsr7tB/31qzzfLszWLuPgSGDpkJCuWRLrY49p4bu9I3
         /WK04MxVXChWFWICuauVMW+4RLKTnZxpWjm30fVyrg3LHMG4uPyStrtI33lfAGDCzmOO
         pbGA2/bmmJ3/HKEssvseQcJqHVxtyP0NppwNzDImc8DJGpGdg+R0Rv8IYUcEuG2HePBY
         TRAUOfCHxCD8VsH9ZsjhnzeYPpMCitOIhTZvIgdYGRoY8Kdw1iEZNh4L/SzwX6HaA+P6
         vazg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797979985; x=1798584785;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J63VKKHr5ObEC9W75VCvhFV5U82usPf8nGe5+1Xbl1U=;
        b=exkz3zlUZhwS9wI13msECSHomHqOGjmTt+WtZT+Vcw3avXupedKgrIZPNBdP4b9zfG
         b9oZ5QySryDE5J3rd4nVdf62nXf7jkz1H0kWUB6qUG4kFSg/lHHKHKZvpG3fEtOh78yK
         bCB141ov3kDzJFHwLO0QjejDVxVa4lblIgewyX5q8ujixpZh4/aLVWNUtB4iI9DOZxpv
         izcVakOXbK02UV+P7lMAaOZpGvrBAOA8680YlFf+bXmDgNIlkdt2zOyx5JzNmxlzvHd5
         hfZCt0QatoF/O1KZL3VWZZhwCbTDO/xRTD9ZzrvEl6bYiToglTQLSfZ7a9MLBdzf93kY
         72jw==
X-Forwarded-Encrypted: i=1; AL+hErE4qTqILcroMYLHtuhzeffrftfquhUb7nWpo8qUJyS9MA55103IAZ5T5rAUpUZKXdNxsWGnTeZ9KKAjvKA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+oLN3AYUYAl7Nw62qHGeO/exedKBTh/es4NC4oHFzfM2MY3Xm
	4E1HcAq9PIkJ0CsjKDW/Zv90QVGoDn3nPt6j5f+JuqvIn7SPrJ2DlZJTgqxyCPKygg==
X-Gm-Gg: AZFdTZeshza39vJSSuQgBHkCqA88zUi6qXtlKcuSLLRgMEs9VqgWAAn4p5wUoFzAEsJ
	MTBjjS4USREvs5FJoTliWd8EQhZ4sFRdp0ggTnu/owgXOptKl7HXEB89SjK15u6GXfijXb5vAq6
	Lgh2au8IcBlq1xkoLq5u7joMBZAkBhlH/Pjngava4LUPQvqxBXk61AJ7Glz7S14FON71YoJ9e5b
	WGOeoV9dE6k9otzGwCVIx/6CXR3UQYiMQ/8QxAP0Tn6+SU2rH9Rheh4BfxXMpMBMuvcx7rtJA0v
	TogVCMd/XNbO+loIJqZxW2gaILEPhhHzFGfhY8/AvZlkUQJBhaI9/eYaly+ozz8saA976VP6N6Z
	4iBnU/aEm/ff4pBFjIu0QNz1TPOuzg1bYM8PejMT9tDVSpGLOyKJF3TEIrqgNTugBtBJpv+XcT7
	IwQyoXXyd6LUsuBMH0O9reRKNsPTr1xsXS5ETw1D/vp71pXkAK/yfOKE6PX6C4VXT047xUQ9DzC
	gXJCVSkqwLEwui6GSv1l9g1HDE9LsJMjalpnT47EFan+OEP8aXD7YpRCicpp/JWtOIccSm1sI9n
	GTfzBCrMYIeVyldJ3kbi+y0TlKfWFiE6I5IkHDOrpncjHzP+N7j+0aHWC5wklDBTVKS/7toxXtc
	5Qln8qzJqNnV3l+AMr9D1rJD/jc/AsbjESRurqmaoZh/AvB11hUQFIkgpsZ1ounDEwXFkHe62YL
	go999zm+lizOexuxJee1N/XMfGcIuRYL0ov0KqTub1Mh01ypPihP6HntKzZ2LJ4j85yLlVSIOUK
	Xn/3MylcDFT8NCfQuMrCru3ZklgViICDY/zhGcQ3niDxSBfWcN0kslYuyN0ZFsLChOMC1AHNjEr
	yV+51yY4n03tdSC9yQW4J6rM7BuqCyw=
X-Received: by 2002:a17:907:cb88:b0:c51:9ab1:d1e8 with SMTP id a640c23a62f3a-c59ea954b51mr250381366b.47.1797979985193;
        Tue, 22 Dec 2026 14:53:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a637566sm279154866b.61.2026.12.22.14.53.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:53:04 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Benjamin Berg <benjamin.berg@intel.com>,
	Gregory Greenman <gregory.greenman@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Ben Greear <greearb@candelatech.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next] wifi: mac80211: fix debugfs use-after-free after interface removal
Date: Tue, 22 Dec 2026 23:53:02 +0100
Message-ID: <20261222225302.1830374-1-julius@bairaktaris.de>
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

drv_remove_interface() recreates the debugfs directory of the interface
to get rid of the driver's files. That also removes what the links,
stations and default keys have in there, but not the pointers to it. If
the interface is only removed for suspend, or because a restart failed,
they can still exist, and removing one of them then removes its freed
directory again, e.g. for a link of an AP MLD after resume:

 BUG: KASAN: slab-use-after-free in _raw_spin_lock+0x2c/0x40
 Call Trace:
  debugfs_remove+0x3f/0x60
  ieee80211_link_debugfs_remove+0x99/0x160
  ieee80211_vif_update_links+0x103a/0x2280
  ieee80211_vif_set_links+0x8e/0x110
  cfg80211_remove_link+0x146/0x4f0

Clear the pointers when the directory is removed, and add the link
directories again. A station can then be without a directory, don't warn
about that. An MLD doesn't use deflink, so don't add debugfs files for
it when an MLD is added to the driver again on resume.

Fixes: 0a3d898ee9a8 ("wifi: mac80211: add/remove driver debugfs entries as appropriate")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
I used Claude (Anthropic) to help write these patches.

I found this while testing hardware restarts with mac80211_hwsim and
KASAN. These crash without the patch and are fine with it: suspend with
an AP MLD and then remove a link; a restart that fails (I made hwsim do
that) with a station connected; and the debugfs "reset" file with a WPA2
AP, for the group key.

Ben Greear posted patches that clear the link and station pointers [1],
[2]. This also covers the keys and stations that moved to a VLAN, and
the link directories are still there after resume.

[1] https://lore.kernel.org/r/20260312170026.285494-8-greearb@candelatech.com
[2] https://lore.kernel.org/r/20260312170026.285494-11-greearb@candelatech.com

 net/mac80211/debugfs_netdev.c | 39 +++++++++++++++++++++++++++++++----
 net/mac80211/debugfs_sta.c    |  4 ++--
 net/mac80211/driver-ops.c     |  5 +++--
 3 files changed, 40 insertions(+), 8 deletions(-)

diff --git a/net/mac80211/debugfs_netdev.c b/net/mac80211/debugfs_netdev.c
index 81d18ab835435..c27f7308452a6 100644
--- a/net/mac80211/debugfs_netdev.c
+++ b/net/mac80211/debugfs_netdev.c
@@ -1012,23 +1012,48 @@ static void ieee80211_debugfs_add_netdev(struct ieee80211_sub_if_data *sdata,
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
@@ -1045,9 +1070,15 @@ void ieee80211_debugfs_rename_netdev(struct ieee80211_sub_if_data *sdata)
 void ieee80211_debugfs_recreate_netdev(struct ieee80211_sub_if_data *sdata,
 				       bool mld_vif)
 {
+	struct ieee80211_link_data *link;
+
 	ieee80211_debugfs_remove_netdev(sdata);
 	ieee80211_debugfs_add_netdev(sdata, mld_vif);
 
+	for_each_link_data(sdata, link)
+		if (link != &sdata->deflink)
+			ieee80211_link_debugfs_add(link);
+
 	if (sdata->flags & IEEE80211_SDATA_IN_DRIVER) {
 		drv_vif_add_debugfs(sdata->local, sdata);
 		if (!mld_vif)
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

base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
-- 
2.53.0

