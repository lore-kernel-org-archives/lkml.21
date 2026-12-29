Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798512647;
	b=XsbHz/xOoaKILtAsSwgpSxpDm3DXmLcO+U+fPYxadv726KQlR6vl4tOOH08Fv+dJWzwS
	 I/VWYbPo2lBWSAyNBJc5LbQ9WRKQzb/2FmrVV9/Fvzg/DPCS+W9tArg/1/4toHjxWlrz1
	 hDAAPDlKH+Ow127cU6MXU1iQERUtI4P8pOzeEVRui3jURWXulSnJnD6X1IqfrwinnR6Ex
	 qJPr5LJ6UrPxhPadMRBQ2+mRXc9fHVpfv/5OpbDtMs1oDur/UcTXKrqr0NP4its6aJsxg
	 FLwyEGP18hgRZnZNbU54a6EXGeulFzp9YS+gpUfZ/ekoHkP+oJjzJeO+ECnuN8lpjMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bD6YgHK8Qd2mq/KyJc9xovpetbDGozvcDJf6K6+ggKI=;
	b=TvrtqlS1FDwSKIP+mKOLDa0QcYbw7qAThDAAa88XbtWMuQ3s0lzjs3qmT9T4JPXB72Vd
	 EZGLHrbwpUhREOsgyNZeNxcP+pLh853cukkZ1bVolUn+IvKsGlQlM5hWFM0SbjtQqyLGr
	 bsUIQIzko7ToM9sh2mkOnJNjqUL14eiyMDeWkudy0/U+a+V50no9uhGf3nMU+XGkuWPfW
	 k5pKa9Ad7JEHsadcCjAhKDF2/dFympWplYCXpMuiKUZbbBPD8K4ko8loemxPVICNfN96U
	 bWQKUjooAXzF4LeOSLoUskl5GvdLDvpGVNeSXSRhMgzj0bU020cKZ5jXCHI6dMD7UOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDo1yGXG;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D1C4606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 02:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D1C4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDo1yGXG
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8dfd7870927so3415951b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 18:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798512647; x=1799117447; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bD6YgHK8Qd2mq/KyJc9xovpetbDGozvcDJf6K6+ggKI=;
        b=vDo1yGXGc3ZMta3bpfgU1KjLgPW0J4TI/GTm046x0ZVWnnna9QHsLLn0fXHgJIRf0Y
         /3ZGYm/T3pB1WcRlQ7N8nM/M1XNuIcZ/yvdBuw5DgTc3P91Bz3shTVcAhjqnzDOysTJ6
         9ECia2GvLVKRoTVA04zrFcLlyQ3Jq8f1Isv+WE8vqC3KmcP08lpCNYQdCJAuwa7xUURC
         ug8Ey/zfJ20sB6sFNXXdDyCtQylDhdgQqQ3lUQZ7guAQZ4XqJNps0GcMyr84P2xmrk2n
         wBhXWPLpmlzvpZTxyz+/TpI6rA7FcPWD0piV8Ad/QRLnNQg0YzNQjntjGxE7ziZm54lO
         c7Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798512647; x=1799117447;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bD6YgHK8Qd2mq/KyJc9xovpetbDGozvcDJf6K6+ggKI=;
        b=lt0KzFG1eGL71DWyZLmjKWACRMRxG63Bo68Ls8ig3ZLanB7/5zhXXr6I/obED7P1zC
         waFsb0h1aqTtCSQfADJZ1WHrO6dRk4JOpL8ruvOSUduYugR3RCEM0aAaZuVLnUidkLY9
         kcCX9bP36CGaeCRyfUcllEkQ/krcCqChHkzjxuKRlDUv6cYO11Sw+N9dMrW+PRC1dZFm
         slcQPMHlnWY4lWdIRpRK1P4Q3S4vj/XNmN9IOIzvuYYWbwcvg8JONaN9lsguUK73uPiG
         c2sb4jdbPB7zPtqxhKNKn8Q0hAdG3Xd+jlubvO3dlbbnxzga/9OesztH8O0jgWS6Ptn0
         pr0w==
X-Forwarded-Encrypted: i=1; AL+hErGeysVnvGitB4w+wpO1xdFeiIPULqg3OsiDN2h4vkEfdE/4p7E9kIcW6oqayNzA+tE0WBlDLDY1aLefnXA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/N+qSKW8NPxyKOP0tu8Gt/KOWUlnZpy4BLE04Jmx6p9BcglfF
	lgio39m0/Wm1obJTgjL5nHp00WoFvjFCsL+2bvit0d7ozt0SFWrh8vrY5wb5a0VaQa2BIA==
X-Gm-Gg: AZFdTZcxWAM+ntozF1G4vL3aYpZ3z7ILcBqYm1PRpl2pF118lQrXsXTh4qMEKInVNFO
	VpHNdeVs9/JEQ6SFZnjPqIpQksNxAFi0Ea4HR8edzwKlxkmtDU3wh1ipqlhoew9d0rT7wiJBqXw
	NQDqT/TzGJWlrhPwVh9lDYcZGde8PeTlX0twcQifohe4x9ieew4ju4ZI76cyCZlEpoMafhgZ+ne
	dXY2c9Qc7F93eJ167wDY1UnMS+AoHRFyop2Zz3dvCyRMtt4F3/46V5ArESDFjsTokp6zw8KHgI8
	PO+UYwGN0VCK+TEYfKIuhuralFmcbMrTfqeYEeWnl4q6YRtKJTXgvtxR2+T6GdZEBjgDbnu7j7F
	2W1/FWeIqvvjdou7GR6LwzofmwBeEesSU7kOOQcLjLGxvjrocL0JS199hrdFy7rwsLw4YVhS6m4
	KBYgVNZiNONZViZy2m+5pVLSN1yuzR5FlpYFnFKsV0l4lwPXo8ojWJyziQEcFHAeoQRJHaePVow
	rUUZaTop9NZS8rgkkzvpJzTN6vc22MY6zK0xSJPgl8XCmHT5/rMzxuH/BEVn0NhEc8t3tXb4avj
	wxqCFvLHDFRGELSMiLCPMimxiP8YJ8Olq95WF1Yp1tzpOTWIC/TVE9/+
X-Received: by 2002:a05:6a00:1704:b0:899:21db:3f6c with SMTP id d2e1a72fcca58-8f274c09440mr16666498b3a.1.1798512646638;
        Mon, 28 Dec 2026 18:50:46 -0800 (PST)
Received: from [192.168.1.10] ([129.225.209.75])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460987basm20982607b3a.3.2026.12.28.18.50.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:50:46 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] wifi: mac80211: reject unusable rate mask when starting
 AP, mesh, IBSS, or OCB
Date: Tue, 29 Dec 2026 10:50:31 +0800
Message-ID: <179851263148.33968.3480872303772565333@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit e8e4f5280ddd ("mac80211: reject/clear user rate mask if not
usable") added ieee80211_check_rate_mask() to reset an unusable user
bitrate mask when associating as a station or updating basic rates via
NL80211_CMD_SET_BSS, and validated active interfaces in
ieee80211_set_bitrate_mask().

However, an interface that is UP before starting operation (without a
chanctx yet) accepts NL80211_CMD_SET_TX_BITRATE_MASK with an empty
legacy rate mask (for example when HT/VHT/HE/EHT are supported). When
the interface subsequently starts AP, mesh, IBSS, or OCB, the unusable
mask is never rejected. For AP beacons, ieee80211_beacon_get_finish()
falls back to sdata->rc_rateidx_mask[band] == 0 and triggers WARN_ONCE()
in __rate_control_send_low() ("no supported rates ... in rate_mask 0x0").

Moreover, ieee80211_set_bitrate_mask() only checks sdata->vif.bss_conf,
misses pending IBSS configurations without a chanctx yet, and fails to
fall back to all supported legacy rates when basic_rates is zero.

Add ieee80211_rate_mask_usable() to check that a proposed or configured
legacy rate mask overlaps basic_rates (or all supported legacy rates on
the band when basic_rates is zero), skipping NL80211_BAND_S1GHZ since
it does not use the legacy rate mask in __rate_control_send_low().

Reject unusable configurations with -EINVAL instead of silently clearing
the user mask:
- validate before mutating state or acquiring a chanctx in
  ieee80211_start_ap(), ieee80211_join_mesh(), ieee80211_ibss_join(),
  and ieee80211_ocb_join();
- skip discovered IBSS peers in ieee80211_sta_join_ibss() when their
  band or basic rates are incompatible with the configured mask;
- validate all active links and pending IBSS configurations in
  ieee80211_set_bitrate_mask();
- reset stale link_conf->basic_rates on AP start and OCB join.

Leave ieee80211_check_rate_mask() unchanged for station association and
NL80211_CMD_SET_BSS where the peer or BSS changes basic rates after the
interface is already active.

Fixes: e8e4f5280ddd ("mac80211: reject/clear user rate mask if not usable")
Reported-by: syzbot+c08a37bdf16a0f4e0e39@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6b2c25dc.17e21be8.380889.0512.GAE@google.com/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
Changes in v2:
- Reject unusable user rate masks with -EINVAL before mutating state or
  acquiring a chanctx instead of silently clearing them in
  ieee80211_check_rate_mask(), as suggested by Johannes Berg.
- Keep ieee80211_check_rate_mask() unchanged for station association and
  NL80211_CMD_SET_BSS.
- Validate all active links and pending IBSS configurations in
  ieee80211_set_bitrate_mask(), and fall back to all supported legacy
  rates when basic_rates is zero.
- Skip incompatible discovered IBSS peers in ieee80211_sta_join_ibss()
  (returning bool) and clear stale basic_rates on AP start and OCB join.

AI assistance: Antigravity/Gemini assisted with reviewing the v1
feedback, refining and validating the v2 patch (including QEMU x86_64
mac80211_hwsim tests and the syzbot C reproducer), and drafting the
changelog.

 net/mac80211/cfg.c  | 37 +++++++++++++++++++++++++------------
 net/mac80211/ibss.c | 21 +++++++++++++++++----
 net/mac80211/ocb.c  |  4 ++++
 net/mac80211/rate.c | 24 ++++++++++++++++++++++++
 net/mac80211/rate.h |  4 ++++
 5 files changed, 74 insertions(+), 16 deletions(-)

diff --git a/net/mac80211/cfg.c b/net/mac80211/cfg.c
index 9d7c03b6a..a8528c1ba 100644
--- a/net/mac80211/cfg.c
+++ b/net/mac80211/cfg.c
@@ -1803,6 +1803,9 @@ static int ieee80211_start_ap(struct wiphy *wiphy, struct net_device *dev,
 	if (old)
 		return -EALREADY;
 
+	if (!ieee80211_rate_mask_usable(sdata, params->chandef.chan, 0, NULL))
+		return -EINVAL;
+
 	link->smps_mode = IEEE80211_SMPS_OFF;
 
 	link->needed_rx_chains = sdata->local->rx_chains;
@@ -1976,6 +1979,8 @@ static int ieee80211_start_ap(struct wiphy *wiphy, struct net_device *dev,
 			params->crypto.control_port_no_preauth;
 	}
 
+	/* SET_BSS supplies the basic rates for the new BSS. */
+	link_conf->basic_rates = 0;
 	link_conf->dtim_period = params->dtim_period;
 	link_conf->enable_beacon = true;
 	link_conf->allow_p2p_go_ps = sdata->vif.p2p;
@@ -3632,6 +3637,10 @@ static int ieee80211_join_mesh(struct wiphy *wiphy, struct net_device *dev,
 
 	lockdep_assert_wiphy(sdata->local->hw.wiphy);
 
+	if (!ieee80211_rate_mask_usable(sdata, setup->chandef.chan,
+					setup->basic_rates, NULL))
+		return -EINVAL;
+
 	memcpy(&ifmsh->mshcfg, conf, sizeof(struct mesh_config));
 	err = copy_mesh_setup(ifmsh, setup);
 	if (err)
@@ -4440,6 +4449,7 @@ static int ieee80211_set_bitrate_mask(struct wiphy *wiphy,
 {
 	struct ieee80211_sub_if_data *sdata = IEEE80211_DEV_TO_SUB_IF(dev);
 	struct ieee80211_local *local = wdev_priv(dev->ieee80211_ptr);
+	struct ieee80211_link_data *link;
 	int i, ret;
 
 	if (!ieee80211_sdata_running(sdata))
@@ -4448,23 +4458,26 @@ static int ieee80211_set_bitrate_mask(struct wiphy *wiphy,
 	if (!(sdata->flags & IEEE80211_SDATA_IN_DRIVER))
 		return -ENETDOWN;
 
-	/*
-	 * If active validate the setting and reject it if it doesn't leave
-	 * at least one basic rate usable, since we really have to be able
-	 * to send something, and if we're an AP we have to be able to do
-	 * so at a basic rate so that all clients can receive it.
-	 */
-	if (rcu_access_pointer(sdata->vif.bss_conf.chanctx_conf) &&
-	    sdata->vif.bss_conf.chanreq.oper.chan) {
-		u32 basic_rates = sdata->vif.bss_conf.basic_rates;
-		enum nl80211_band band;
+	/* The per-band masks are shared by all links. */
+	for_each_link_data(sdata, link) {
+		struct ieee80211_bss_conf *conf = link->conf;
 
-		band = sdata->vif.bss_conf.chanreq.oper.chan->band;
+		if (!rcu_access_pointer(conf->chanctx_conf) ||
+		    !conf->chanreq.oper.chan)
+			continue;
 
-		if (!(mask->control[band].legacy & basic_rates))
+		if (!ieee80211_rate_mask_usable(sdata, conf->chanreq.oper.chan,
+						conf->basic_rates, mask))
 			return -EINVAL;
 	}
 
+	/* IBSS creation is asynchronous and may not have a chanctx yet. */
+	if (sdata->vif.type == NL80211_IFTYPE_ADHOC && sdata->u.ibss.ssid_len &&
+	    sdata->u.ibss.chandef.chan &&
+	    !ieee80211_rate_mask_usable(sdata, sdata->u.ibss.chandef.chan,
+					sdata->u.ibss.basic_rates, mask))
+		return -EINVAL;
+
 	if (ieee80211_hw_check(&local->hw, HAS_RATE_CONTROL)) {
 		ret = drv_set_bitrate_mask(local, sdata, mask);
 		if (ret)
diff --git a/net/mac80211/ibss.c b/net/mac80211/ibss.c
index 69c462c71..079c32afa 100644
--- a/net/mac80211/ibss.c
+++ b/net/mac80211/ibss.c
@@ -375,7 +375,7 @@ static void __ieee80211_sta_join_ibss(struct ieee80211_sub_if_data *sdata,
 	cfg80211_ibss_joined(sdata->dev, ifibss->bssid, chan, GFP_KERNEL);
 }
 
-static void ieee80211_sta_join_ibss(struct ieee80211_sub_if_data *sdata,
+static bool ieee80211_sta_join_ibss(struct ieee80211_sub_if_data *sdata,
 				    struct ieee80211_bss *bss)
 {
 	struct cfg80211_bss *cbss =
@@ -434,6 +434,10 @@ static void ieee80211_sta_join_ibss(struct ieee80211_sub_if_data *sdata,
 		}
 	}
 
+	/* A discovered IBSS can use a different band or basic rate set. */
+	if (!ieee80211_rate_mask_usable(sdata, cbss->channel, basic_rates, NULL))
+		return false;
+
 	rcu_read_lock();
 	ies = rcu_dereference(cbss->ies);
 	tsf = ies->tsf;
@@ -445,6 +449,7 @@ static void ieee80211_sta_join_ibss(struct ieee80211_sub_if_data *sdata,
 				  basic_rates,
 				  cbss->capability,
 				  tsf, false);
+	return true;
 }
 
 int ieee80211_ibss_csa_beacon(struct ieee80211_sub_if_data *sdata,
@@ -1131,7 +1136,9 @@ static void ieee80211_rx_bss_info(struct ieee80211_sub_if_data *sdata,
 		ibss_dbg(sdata,
 			 "beacon TSF higher than local TSF - IBSS merge with BSSID %pM\n",
 			 mgmt->bssid);
-		ieee80211_sta_join_ibss(sdata, bss);
+		if (!ieee80211_sta_join_ibss(sdata, bss))
+			goto put_bss;
+
 		supp_rates = ieee80211_sta_get_rates(sdata, elems, band, NULL);
 		ieee80211_ibss_add_sta(sdata, mgmt->bssid, mgmt->sa,
 				       supp_rates);
@@ -1407,6 +1414,7 @@ static void ieee80211_sta_find_ibss(struct ieee80211_sub_if_data *sdata)
 
 	if (cbss) {
 		struct ieee80211_bss *bss;
+		bool joining;
 
 		bss = (void *)cbss->priv;
 		ibss_dbg(sdata,
@@ -1416,9 +1424,10 @@ static void ieee80211_sta_find_ibss(struct ieee80211_sub_if_data *sdata)
 			   "Selected IBSS BSSID %pM based on configured SSID\n",
 			   cbss->bssid);
 
-		ieee80211_sta_join_ibss(sdata, bss);
+		joining = ieee80211_sta_join_ibss(sdata, bss);
 		ieee80211_rx_bss_put(local, bss);
-		return;
+		if (joining)
+			return;
 	}
 
 	/* if a fixed bssid and a fixed freq have been provided create the IBSS
@@ -1735,6 +1744,10 @@ int ieee80211_ibss_join(struct ieee80211_sub_if_data *sdata,
 	if (ret < 0)
 		return ret;
 
+	if (!ieee80211_rate_mask_usable(sdata, params->chandef.chan,
+					params->basic_rates, NULL))
+		return -EINVAL;
+
 	if (params->bssid) {
 		memcpy(sdata->u.ibss.bssid, params->bssid, ETH_ALEN);
 		sdata->u.ibss.fixed_bssid = true;
diff --git a/net/mac80211/ocb.c b/net/mac80211/ocb.c
index 90c43eec6..a37b3e998 100644
--- a/net/mac80211/ocb.c
+++ b/net/mac80211/ocb.c
@@ -199,6 +199,9 @@ int ieee80211_ocb_join(struct ieee80211_sub_if_data *sdata,
 	if (ifocb->joined == true)
 		return -EINVAL;
 
+	if (!ieee80211_rate_mask_usable(sdata, setup->chandef.chan, 0, NULL))
+		return -EINVAL;
+
 	sdata->deflink.operating_11g_mode = true;
 	sdata->deflink.smps_mode = IEEE80211_SMPS_OFF;
 	sdata->deflink.needed_rx_chains = sdata->local->rx_chains;
@@ -208,6 +211,7 @@ int ieee80211_ocb_join(struct ieee80211_sub_if_data *sdata,
 	if (err)
 		return err;
 
+	sdata->vif.bss_conf.basic_rates = 0;
 	ieee80211_bss_info_change_notify(sdata, changed);
 
 	ifocb->joined = true;
diff --git a/net/mac80211/rate.c b/net/mac80211/rate.c
index 10e6ad537..85a2bf9d6 100644
--- a/net/mac80211/rate.c
+++ b/net/mac80211/rate.c
@@ -290,6 +290,30 @@ static void rate_control_free(struct ieee80211_local *local,
 	kfree(ctrl_ref);
 }
 
+/* Check a proposed mask, or the configured one if mask is NULL. */
+bool ieee80211_rate_mask_usable(struct ieee80211_sub_if_data *sdata,
+				const struct ieee80211_channel *chan,
+				u32 basic_rates,
+				const struct cfg80211_bitrate_mask *mask)
+{
+	enum nl80211_band band = chan->band;
+	struct ieee80211_supported_band *sband;
+	u32 legacy;
+
+	if (band == NL80211_BAND_S1GHZ)
+		return true;
+
+	sband = sdata->local->hw.wiphy->bands[band];
+	if (WARN_ON_ONCE(!sband || !sband->n_bitrates))
+		return false;
+
+	legacy = mask ? mask->control[band].legacy : sdata->rc_rateidx_mask[band];
+	if (!basic_rates)
+		basic_rates = BIT_ULL(sband->n_bitrates) - 1;
+
+	return legacy & basic_rates;
+}
+
 void ieee80211_check_rate_mask(struct ieee80211_link_data *link)
 {
 	struct ieee80211_sub_if_data *sdata = link->sdata;
diff --git a/net/mac80211/rate.h b/net/mac80211/rate.h
index 5e4bde598..d96bb789f 100644
--- a/net/mac80211/rate.h
+++ b/net/mac80211/rate.h
@@ -85,6 +85,10 @@ static inline void rate_control_add_debugfs(struct ieee80211_local *local)
 #endif
 }
 
+bool ieee80211_rate_mask_usable(struct ieee80211_sub_if_data *sdata,
+				const struct ieee80211_channel *chan,
+				u32 basic_rates,
+				const struct cfg80211_bitrate_mask *mask);
 void ieee80211_check_rate_mask(struct ieee80211_link_data *link);
 
 /* Get a reference to the rate control algorithm. If `name' is NULL, get the

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

