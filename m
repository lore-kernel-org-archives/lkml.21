Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343727;
	b=KLhjmvQvr+2nhoN2yANymEDgW286pWNPrFebcpWeSEQsjGxGhI2XD7Xib6+JCGy8rw0K
	 ttoYk6RS1SW/Ht1oOg9kNMbWoJ4XlAhWYHL0FXfOqgh6i8wfuCK43/TY1wMYyD3Y7/NXU
	 qZ0zmi9HaMy7jlZy9e6mQB9JPRM1l1BlzM7Xz5N1vxgdlS1PMEluU+3zh8X57/FVRg6YY
	 CsgqFMWZyKvBANdsYvc79QxXGZkqhA1P2hKniPbKeVtEu5jp4v/rkN6C5GjiD0i5cI0MG
	 2tyEuPA3yUoL44qHMll0Fsrwd+n6yuwZ5uaU4DK9KblfT2kOvoHo4j0WXcXp4icTt2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343727;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:
	 X-Flowmailer-Platform:Feedback-ID;
	bh=vd+PfWOokR22up0BMFXgoE1M1CHDb4GpKtf2/KuPHJM=;
	b=Hb1n1LAyggegi41YJbVfINRWx83RzRn401Xmf9oJAVWcBHaR6wX65b5DzQIkZrBFcEHU
	 zzGJuYvKRmrrXhf74UVT4uDkLmM/JTdynkJZCZtDe/01OJVAOrCjZNUtBgzbFxrM/c+X+
	 bgSPKigODEW3anpcV82RhEJE2LjP3zlPmeaD0SXpTrmIThH1vo3vhyWnd70IWl+kIHUII
	 1XWLQeUJql+J8HO2k1SKmXQkXfGW5xekuTjMn08MukgdPtVUrV2lCnoTiuSCQFnOkExLv
	 LmcZhnF4hNeddu1nqeEPs5I/bjebfMJt+eTwyxhxeEvF1/xL8m9pz9TNYNFk0BrRA8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=kR8jdUaQ;
	arc=none smtp.remote-ip=185.136.64.228
Received: from mta-64-228.siemens.flowmailer.net (mta-64-228.siemens.flowmailer.net [185.136.64.228])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED6F5606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 00:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED6F5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=kR8jdUaQ
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id 202612040022028f5869eae8000207fb
        for <linux-kernel@vger.kernel.org>;
        Fri, 04 Dec 2026 01:22:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=vd+PfWOokR22up0BMFXgoE1M1CHDb4GpKtf2/KuPHJM=;
 b=kR8jdUaQAxN4BGjCbIPpgc+97iOlmAsF0IuvHMEvvRHK423YSt+acRwz85QfvdrcVcH8be
 BT+hPiBS3Ca6yVI1kP3ctcIYhyG2CVeaHVtiPT4W6L/Sj/1AwZtKGlX+Xa0cwaf33UZwJBgE
 Q4nnm4PjGeGXUoY1tVGA9tlUMfOypSWLmRYZCYP8C/II06viDh4q7NDDnX7EHFLD9zJt8vwX
 WdDJeiorDBKy46Zq3S61XCkYiyAZhn6HzMrOsMWpmYzMBZ8BYTYWY+nR+GGD7QR7BgYCOSZJ
 t4tHZG3uiik1aCBeFD7Xfr+iY513ROpQfEUua+NuwtWBkpSRbmVoNw4w==;
From: "A. Sverdlin" <alexander.sverdlin@siemens.com>
To: linux-wireless@vger.kernel.org
Cc: Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	linux-kernel@vger.kernel.org (open list),
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: mac80211: fix virtual monitor for real chanctx drivers
Date: Fri,  4 Dec 2026 01:21:58 +0100
Message-ID: <20261204002200.652922-1-alexander.sverdlin@siemens.com>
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
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-456497:519-21489:flowmailer

From: Alexander Sverdlin <alexander.sverdlin@siemens.com>

Since commit 0d9c2beed116 ("wifi: mac80211: fix monitor channel with
chanctx emulation"), the virtual monitor is always allocated, but the
driver is only told about it with WANT_MONITOR_VIF. That works for
drivers using chanctx emulation, as drv_assign_vif_chanctx() skips such
a monitor for them. A driver with real chanctx ops but without
WANT_MONITOR_VIF however gets asked to bind a chanctx to a vif it has
never seen. check_sdata_in_driver() fails with -EIO, and the error path
then removes the never-added interface from the driver:

  phy0-monitor: Failed check-sdata-in-driver check, flags: 0x0
  WARNING: ... at net/mac80211/driver-ops.c:334 drv_assign_vif_chanctx+0x314/0x340
   drv_assign_vif_chanctx+0x314/0x340
   ieee80211_assign_link_chanctx+0x90/0x480
   _ieee80211_link_use_channel+0x310/0x3d0
   ieee80211_add_virtual_monitor+0x154/0x2c8
   ieee80211_do_stop+0x864/0x898
   ieee80211_stop+0x6c/0x100
  WARNING: ... at net/mac80211/driver-ops.c:114 drv_remove_interface+0x10c/0x290

The first comes from stopping the last non-monitor interface while a
monitor interface is up. A monitor interface also can no longer be
brought up on its own, as ieee80211_do_open() fails with -EIO.

Such a monitor has nothing to offer these drivers anyway, so don't
create it, as was the case before that commit. Also only remove it from
the driver on the error path if it was added there. Affected are wfx and
wlcore.

Fixes: 0d9c2beed116 ("wifi: mac80211: fix monitor channel with chanctx emulation")
Cc: stable@vger.kernel.org
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
 net/mac80211/iface.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/mac80211/iface.c b/net/mac80211/iface.c
index 588f26611a101..971e7cee4939b 100644
--- a/net/mac80211/iface.c
+++ b/net/mac80211/iface.c
@@ -1306,6 +1306,11 @@ int ieee80211_add_virtual_monitor(struct ieee80211_local *local,
 	if (ieee80211_hw_check(&local->hw, NO_VIRTUAL_MONITOR))
 		return 0;
 
+	/* a real chanctx can only be bound to a vif the driver knows */
+	if (!local->emulate_chanctx &&
+	    !ieee80211_hw_check(&local->hw, WANT_MONITOR_VIF))
+		return 0;
+
 	/* Already have a monitor set up, configure it */
 	sdata = wiphy_dereference(local->hw.wiphy, local->monitor_sdata);
 	if (sdata)
@@ -1354,7 +1359,8 @@ int ieee80211_add_virtual_monitor(struct ieee80211_local *local,
 		RCU_INIT_POINTER(local->monitor_sdata, NULL);
 		mutex_unlock(&local->iflist_mtx);
 		synchronize_net();
-		drv_remove_interface(local, sdata);
+		if (ieee80211_hw_check(&local->hw, WANT_MONITOR_VIF))
+			drv_remove_interface(local, sdata);
 		clear_bit(SDATA_STATE_RUNNING, &sdata->state);
 		kfree(sdata);
 		return ret;
-- 
2.56.1

